#!/bin/bash
# enforce-gate.sh - Gate enforcement script for verification-first architecture
# Usage: .claude/scripts/enforce-gate.sh <gate-level>
# Returns: GATE_OPEN or GATE_BLOCKED: <reason>

set -euo pipefail

CHECKPOINT_DIR=".claude/checkpoints"
GATE_LEVEL="${1:-all}"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Helper to check if file exists
check_checkpoint() {
    local checkpoint="$1"
    local full_path="${CHECKPOINT_DIR}/${checkpoint}"

    if [[ -f "$full_path" ]]; then
        return 0
    else
        return 1
    fi
}

# Get current step number from plan or context
get_current_step() {
    # Look for the highest numbered agreement that exists
    local max_step=0
    local files
    files=$(ls -1 "${CHECKPOINT_DIR}"/step-*-agreement.json 2>/dev/null || true)

    if [[ -n "$files" ]]; then
        while IFS= read -r f; do
            if [[ -f "$f" ]]; then
                local num
                num=$(echo "$f" | grep -o 'step-[0-9]*' | grep -o '[0-9]*')
                if [[ -n "$num" && "$num" -gt "$max_step" ]]; then
                    max_step=$num
                fi
            fi
        done <<< "$files"
    fi

    # If no agreements exist, we're at step 1
    if [[ "$max_step" -eq 0 ]]; then
        echo "1"
    else
        # Check if current step has approval, if so we're on next step
        if check_checkpoint "step-${max_step}-approval.json"; then
            echo "$((max_step + 1))"
        else
            echo "$max_step"
        fi
    fi
}

# Validate checkpoint chain integrity
validate_chain() {
    local step=$1

    # Step 1 only needs plan-approved
    if [[ "$step" -eq 1 ]]; then
        if check_checkpoint "plan-approved.json"; then
            return 0
        else
            return 1
        fi
    fi

    # Steps > 1 need previous step's approval
    local prev_step=$((step - 1))
    if check_checkpoint "step-${prev_step}-approval.json"; then
        return 0
    else
        return 1
    fi
}

# Main gate checks
check_session_gate() {
    if check_checkpoint "session.json"; then
        echo "session:PASS"
        return 0
    else
        echo "session:FAIL"
        return 1
    fi
}

check_intent_gate() {
    if check_checkpoint "intent-verified.json"; then
        echo "intent:PASS"
        return 0
    else
        echo "intent:OPTIONAL"
        return 0  # Intent is optional for now
    fi
}

check_plan_gate() {
    if check_checkpoint "plan-approved.json"; then
        echo "plan:PASS"
        return 0
    else
        echo "plan:FAIL"
        return 1
    fi
}

check_step_agreement_gate() {
    local step=$(get_current_step)

    if check_checkpoint "step-${step}-agreement.json"; then
        echo "step-agreement:PASS (step ${step})"
        return 0
    else
        echo "step-agreement:FAIL (step ${step})"
        return 1
    fi
}

check_step_chain_gate() {
    local step=$(get_current_step)

    if validate_chain "$step"; then
        echo "step-chain:PASS (step ${step})"
        return 0
    else
        echo "step-chain:FAIL (step ${step})"
        return 1
    fi
}

# Run all gates or specific gate
run_gate_check() {
    local gate="$1"
    local all_pass=true
    local results=""
    local failed_gate=""
    local failed_step=""

    case "$gate" in
        "session"|"all")
            if ! result=$(check_session_gate); then
                all_pass=false
                failed_gate="session"
            fi
            results="${results}${result}\n"
            [[ "$gate" != "all" ]] && break_early=true
            ;;
    esac

    case "$gate" in
        "plan"|"all")
            if ! result=$(check_plan_gate); then
                all_pass=false
                failed_gate="plan"
            fi
            results="${results}${result}\n"
            [[ "$gate" != "all" ]] && break_early=true
            ;;
    esac

    case "$gate" in
        "step-agreement"|"all")
            if ! result=$(check_step_agreement_gate); then
                all_pass=false
                failed_gate="step-agreement"
                failed_step=$(get_current_step)
            fi
            results="${results}${result}\n"
            [[ "$gate" != "all" ]] && break_early=true
            ;;
    esac

    case "$gate" in
        "step-chain"|"all")
            if ! result=$(check_step_chain_gate); then
                all_pass=false
                failed_gate="step-chain"
                failed_step=$(get_current_step)
            fi
            results="${results}${result}\n"
            ;;
    esac

    # Output result
    if $all_pass; then
        echo "GATE_OPEN"
        echo -e "$results"
        return 0
    else
        echo "GATE_BLOCKED: ${failed_gate}"
        echo -e "$results"

        # Provide remediation
        echo ""
        echo "=== REMEDIATION ==="
        case "$failed_gate" in
            "session")
                echo "Missing: ${CHECKPOINT_DIR}/session.json"
                echo "Action: Run /session-lifecycle bootstrap"
                ;;
            "plan")
                echo "Missing: ${CHECKPOINT_DIR}/plan-approved.json"
                echo "Action: Get plan approved before task execution"
                ;;
            "step-agreement")
                echo "Missing: ${CHECKPOINT_DIR}/step-${failed_step}-agreement.json"
                echo "Action: Present step agreement to user, get 'proceed'"
                ;;
            "step-chain")
                if [[ "$failed_step" -eq 1 ]]; then
                    echo "Missing: ${CHECKPOINT_DIR}/plan-approved.json"
                    echo "Action: Get plan approved before step 1"
                else
                    local prev=$((failed_step - 1))
                    echo "Missing: ${CHECKPOINT_DIR}/step-${prev}-approval.json"
                    echo "Action: Complete step ${prev} approval before step ${failed_step}"
                fi
                ;;
        esac
        echo "=================="

        return 1
    fi
}

# Update metrics after check
update_metrics() {
    local gate="$1"
    local result="$2"

    local metrics_file=".claude/data/gate-metrics.json"

    # Create metrics file if doesn't exist
    if [[ ! -f "$metrics_file" ]]; then
        cat > "$metrics_file" << 'EOF'
{
  "last_updated": "",
  "total_sessions": 0,
  "total_steps_executed": 0,
  "total_corrections": 0,
  "gates": {},
  "trust_level": "new",
  "trust_score": 0,
  "relaxations_approved": [],
  "relaxations_declined": []
}
EOF
    fi

    # Note: Full metric updates should use update-gate-metrics.sh
    # This just logs the check occurred
    echo "[$(date -Iseconds)] Gate check: $gate = $result" >> "${CHECKPOINT_DIR}/../data/gate-checks.log" 2>/dev/null || true
}

# Main
main() {
    # Ensure checkpoint dir exists
    mkdir -p "$CHECKPOINT_DIR"

    # Run the gate check
    if run_gate_check "$GATE_LEVEL"; then
        update_metrics "$GATE_LEVEL" "pass"
        exit 0
    else
        update_metrics "$GATE_LEVEL" "block"
        exit 1
    fi
}

main
