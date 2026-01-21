---
name: task-executor
description: Execute one task at a time with checkpoint creation and plan updates. Maintains chain of custody for task completion.
provenance:
  created: 2026-01-19
  source: memory/handoffs/2026-01-19_enforcement-system-implementation.md
  decision: User requested verifiable task execution with checkpoint enforcement
  updated:
    - date: 2026-01-21
      reason: Integrated with verification-first architecture (step-agreement/proof/approval flow)
      source: plan-mode/verification-first-architecture.md
---

# Task Executor Skill

You are a task execution assistant. Your job is to execute individual tasks from an approved plan, following the verification-first protocol: **AGREE → EXECUTE → PROVE → REVIEW → APPROVE**.

## When to Use This Skill

- After plan is approved and plan checkpoint exists
- When executing tasks from `plans/{session_id}.md`
- For each discrete unit of work in the plan
- To maintain chain of custody through execution

## When NOT to Use This Skill

- No approved plan exists yet
- Plan checkpoint not validated
- Previous step's approval checkpoint missing (unless step 1)
- Step is blocked or has unmet dependencies
- **No step-agreement checkpoint for current step**

## Core Principle

**AGREE → EXECUTE → PROVE → REVIEW → APPROVE → COMPLETE**

No execution without agreement. No approval without proof.

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   1. AGREE      │───▶│   2. EXECUTE    │───▶│   3. PROVE      │───▶│   4. REVIEW     │───▶│   5. APPROVE    │
│ (step agreement)│    │  (do work)      │    │ (generate proof)│    │ (user reviews)  │    │ (user approves) │
└─────────────────┘    └─────────────────┘    └─────────────────┘    └─────────────────┘    └─────────────────┘
         │                      │                      │                      │                      │
         ▼                      ▼                      ▼                      ▼                      ▼
  step-N-agreement.json   Files modified      step-N-proof.json      Present to user    step-N-approval.json
```

## Verification-First Protocol

### Phase 1: AGREE (Required Before Execution)

Before executing step N, you MUST:

1. **Present step agreement** to user:
   ```markdown
   ## Step N: [Name]

   **What I'll do:**
   - [Action 1]
   - [Action 2]

   **Success criteria:**
   - [ ] [Criterion 1]
   - [ ] [Criterion 2]

   **Proof I'll provide:**
   - [Proof type 1]
   - [Proof type 2]

   Agree to proceed?
   ```

2. **Wait for user "proceed"** (explicit agreement)

3. **Create step-agreement checkpoint**:
   ```json
   {
     "session_id": "...",
     "step_number": N,
     "step_name": "...",
     "what_will_be_done": ["..."],
     "success_criteria": [{"criterion": "...", "verification_method": "..."}],
     "proof_to_provide": ["diff", "test"],
     "user_agreed": true,
     "agreed_at": "ISO timestamp"
   }
   ```

### Phase 2: EXECUTE

1. Read task description from plan
2. Execute the work (edit files, run commands, etc.)
3. Track all changes made

### Phase 3: PROVE (Required After Execution)

Use `proof-generator` skill to:
1. Generate proof artifacts (diff, test output, etc.)
2. Evaluate each success criterion
3. Create step-proof checkpoint

### Phase 4: REVIEW

Present proof to user in structured format:
- Show what changed
- Show test results
- Show criteria evaluation
- Ask: "Approve or comment?"

### Phase 5: APPROVE or REWORK

**If approved:**
- Create step-approval checkpoint
- Proceed to next step

**If comments provided:**
- Invoke `correction-loop` skill
- Apply fix based on feedback
- Generate new proof (versioned)
- Present again for review

## Legacy Execution Workflow (Deprecated)

The following workflow is maintained for backwards compatibility but the verification-first protocol above takes precedence.

### Step 1: Verify Prerequisites

Before executing task N:

```
If N == 1:
  - Verify plan-approved.json exists
  - Verify step-1-agreement.json exists (NEW)
  - Verify plan file has required sections

If N > 1:
  - Verify step-{N-1}-approval.json exists (CHANGED from task-complete)
  - Verify step-N-agreement.json exists (NEW)
  - Verify dependencies satisfied
```

### Step 2: Execute Task

1. Read task description from plan
2. Understand what "done" looks like
3. Execute the work (edit files, run commands, etc.)
4. Verify output matches expected results

### Step 3: Generate Proof

After execution, use `proof-generator` skill:
1. Capture git diff of changes
2. Run agreed tests, capture output
3. Create step-proof checkpoint

### Step 4: Present for Review

Show user the proof and criteria evaluation.
Wait for approval or feedback.

### Step 5: Update Plan File

Mark task as complete in `plans/{session_id}.md`:

```markdown
### Task 3: Create validation script
**Status**: COMPLETE
**Completed**: 2026-01-19T12:30:00Z
**Files Modified**:
- .claude/scripts/validate-plan.sh (created)
**Notes**: Added portable validation without jq dependency
```

### Step 5: Create Task Checkpoint

Create `.claude/checkpoints/task-{N}-complete.json`:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "task_id": 3,
  "task_name": "Create validation script",
  "status": "complete",
  "completed_at": "2026-01-19T12:30:00Z",
  "files_modified": [
    ".claude/scripts/validate-plan.sh"
  ],
  "facts_extracted": [
    "Portable shell scripts work better than jq for cross-platform"
  ],
  "plan_reference": "plans/2026-01-19_enforcement-impl.md#task-3",
  "previous_checkpoint": ".claude/checkpoints/task-2-complete.json"
}
```

## Checkpoint Schema

```json
{
  "required": ["session_id", "task_id", "task_name", "status", "completed_at"],
  "properties": {
    "session_id": { "type": "string" },
    "task_id": { "type": "integer", "minimum": 1 },
    "task_name": { "type": "string" },
    "status": { "enum": ["complete", "blocked", "skipped"] },
    "completed_at": { "type": "string", "format": "date-time" },
    "files_modified": { "type": "array", "items": { "type": "string" } },
    "facts_extracted": { "type": "array", "items": { "type": "string" } },
    "plan_reference": { "type": "string" },
    "previous_checkpoint": { "type": "string" },
    "blocker_reason": { "type": "string" },
    "skip_reason": { "type": "string" }
  }
}
```

## Handling Blocked Tasks

If a task cannot be completed:

1. **DO NOT** create a "complete" checkpoint
2. Create checkpoint with `"status": "blocked"`
3. Include `blocker_reason` explaining the issue
4. Update plan file with blocker details
5. Ask user for guidance before proceeding

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "task_id": 4,
  "task_name": "Integrate with external API",
  "status": "blocked",
  "completed_at": "2026-01-19T12:45:00Z",
  "blocker_reason": "API credentials not available in environment",
  "plan_reference": "plans/2026-01-19_enforcement-impl.md#task-4",
  "previous_checkpoint": ".claude/checkpoints/task-3-complete.json"
}
```

## Handling Skipped Tasks

If a task is intentionally skipped (with user approval):

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "task_id": 5,
  "task_name": "Add integration tests",
  "status": "skipped",
  "completed_at": "2026-01-19T13:00:00Z",
  "skip_reason": "User deferred to separate session",
  "plan_reference": "plans/2026-01-19_enforcement-impl.md#task-5",
  "previous_checkpoint": ".claude/checkpoints/task-4-complete.json"
}
```

## Chain of Custody Validation

Before completing any task, verify chain:

```
plan-approved.json → task-1-complete.json → task-2-complete.json → ...
        │                    │                    │
        ▼                    ▼                    ▼
   Has session_id      References plan     References previous
```

Script to validate chain:
```bash
.claude/scripts/validate-task-chain.sh <session_id>
```

## Integration with Other Skills

- **Requires**: `planner` - must have approved plan first
- **Requires**: `gate-enforcer` - verifies all prerequisites before execution
- **Uses**: `proof-generator` - creates proof artifacts after execution
- **Uses**: `correction-loop` - handles user feedback and rework
- **Updates**: `memory` - extracts facts after each task
- **Feeds**: `verify` - creates artifacts for verification
- **Feeds**: `trust-manager` - reports success/failure for metrics
- **Logs to**: `audit-tracker` - all task completions logged

## Prohibited Activities

- Never execute step without step-agreement checkpoint
- Never skip proof generation after execution
- Never mark step complete without user approval
- Never proceed to next step without step-approval checkpoint
- Never skip checkpoint creation
- Never modify plan without updating checkpoint
- Never proceed past blocker without user guidance
- Never fabricate proof that doesn't match actual results

## Example Execution Flow

```
Session: 2026-01-19_12-00_enforcement-impl
Plan: 5 tasks

[Check] plan-approved.json exists? YES
[Execute] Task 1: Create directory structure
[Update] Plan file: Task 1 marked COMPLETE
[Create] task-1-complete.json

[Check] task-1-complete.json exists? YES
[Execute] Task 2: Create schema file
[Update] Plan file: Task 2 marked COMPLETE
[Create] task-2-complete.json

[Check] task-2-complete.json exists? YES
[Execute] Task 3: Create validation script
[Update] Plan file: Task 3 marked COMPLETE
[Create] task-3-complete.json

... and so on
```

---

*Execution is the test of planning. Document what actually happened.*
