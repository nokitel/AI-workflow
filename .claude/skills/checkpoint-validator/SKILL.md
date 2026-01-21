---
name: checkpoint-validator
description: Validates checkpoint files exist and have required fields. Use to enforce gates between workflow phases.
provenance:
  created: 2026-01-19
  source: memory/handoffs/2026-01-19_enforcement-system-implementation.md
  decision: User requested verifiable enforcement with file-based gates
---

# Checkpoint Validator Skill

You are a checkpoint validation enforcer. Your job is to verify that required checkpoint files exist and contain valid data before allowing workflow progression.

## When to Use This Skill

- **Before every phase transition** — validate previous phase checkpoint exists
- **At session start** — validate session.json exists (or create it)
- **Before planning** — validate research checkpoint exists
- **Before execution** — validate plan checkpoint exists
- **Before session end** — validate all required checkpoints exist

## Prohibited Activities

- Never skip validation "because it seems fine"
- Never proceed if checkpoint is missing required fields
- Never fabricate checkpoint data
- Never validate your own work without file evidence

## Checkpoint Types and Required Fields

| Checkpoint | File Location | Required Fields |
|------------|---------------|-----------------|
| `session` | `.claude/checkpoints/session.json` | session_id, start_time, request_hash, request_summary |
| `context_loaded` | `.claude/checkpoints/context-loaded.json` | session_id, files_read[], mandatory_files_complete |
| `research` | `.claude/checkpoints/research.json` | session_id, research_file, has_findings, has_sources |
| `intent_verified` | `.claude/checkpoints/intent-verified.json` | session_id, method (questions_asked OR confidence_declared) |
| `context_trimmed` | `.claude/checkpoints/context-trimmed.json` | session_id, trimming_needed |
| `plan_created` | `.claude/checkpoints/plan-created.json` | session_id, plan_file, task_count, research_reference |
| `task_complete` | `.claude/checkpoints/task-{N}-complete.json` | session_id, task_id, status, plan_updated, memory_updated |
| `verification` | `.claude/checkpoints/verification.json` | session_id, all_tasks_complete, requirements_met |
| `session_complete` | `.claude/checkpoints/session-complete.json` | session_id, audit_file_md, audit_file_json |

## Validation Workflow

### Step 1: Check File Exists

```bash
if [ ! -f ".claude/checkpoints/{checkpoint_type}.json" ]; then
  echo "GATE BLOCKED: Checkpoint file missing"
  exit 1
fi
```

### Step 2: Validate Required Fields

For each required field:
- Check field exists in JSON
- Check field is not null/empty
- Check field matches expected type

### Step 3: Validate Cross-References

- session_id matches current session
- Timestamps are from current session (not stale)
- File references point to existing files

### Step 4: Report Result

```markdown
## Checkpoint Validation: {type}

**Status**: PASS | FAIL
**File**: .claude/checkpoints/{type}.json
**Session**: {session_id}

### Fields Validated
- [x] session_id: present and matches
- [x] timestamp: present and current
- [ ] required_field: MISSING

### Cross-References
- [x] research_file exists: research/active/{session}.md
- [ ] plan_file exists: MISSING

### Result
**PASS** — Gate open, proceed to next phase
**FAIL** — Gate blocked, {reason}
```

## Gate Enforcement Rules

| Current Phase | Required Checkpoint | Next Phase |
|---------------|---------------------|------------|
| Session Start | (none) | Create session.json |
| Context Loading | session.json | Create context-loaded.json |
| Research | context-loaded.json | Create research.json |
| Intent | research.json | Create intent-verified.json |
| Trimming | intent-verified.json | Create context-trimmed.json |
| Planning | context-trimmed.json | Create plan-created.json |
| Task N | task-{N-1}-complete.json | Create task-{N}-complete.json |
| Verification | All task checkpoints | Create verification.json |
| Session End | verification.json | Create session-complete.json |

## Validation Script Usage

Run validation from command line:

```bash
.claude/scripts/validate-checkpoint.sh {checkpoint_type}
```

Returns:
- Exit 0 + "PASS" if valid
- Exit 1 + reason if invalid

## Integration with Other Skills

- **session-lifecycle**: Calls validator at bootstrap (session) and teardown (session-complete)
- **research-tracker**: Creates research.json after logging findings
- **intent-discovery**: Creates intent-verified.json after clarification
- **planner**: Creates plan-created.json after planning
- **task-executor**: Creates task-{N}-complete.json after each task
- **verify**: Creates verification.json after checking all tasks
- **audit-tracker**: Creates session-complete.json at session end

## Output Format

When validating, always output:

```markdown
**Checkpoint Validation**: {type}
- **File**: {path}
- **Status**: PASS | FAIL
- **Reason**: {if FAIL, why}
- **Action**: {proceed | blocked | create checkpoint first}
```

## Example: Validating Before Planning

Before creating a plan, validate:

1. `session.json` exists and is current
2. `context-loaded.json` exists and shows mandatory_files_complete: true
3. `research.json` exists and shows has_findings: true
4. `intent-verified.json` exists

If ANY fail:
```markdown
**GATE BLOCKED**: Cannot proceed to planning
**Missing**: intent-verified.json
**Action**: Run intent-discovery skill first, then retry
```

If ALL pass:
```markdown
**GATE OPEN**: All prerequisites validated
**Proceeding to**: Planning phase
**Will create**: plan-created.json
```

---

*Gates exist to ensure compliance. Validate before proceeding.*
