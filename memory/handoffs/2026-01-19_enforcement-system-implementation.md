---
date: 2026-01-19
status: COMPLETE
git_commit: ccb1f18
branch: main
priority: HIGH
estimated_chunks: 12
completed_chunks: 12
last_updated: 2026-01-19T13:00:00Z
---

# Enforcement System Implementation Plan

> Making workflow compliance verifiable, not just documented.

## Problem Statement

Current system has 100% documentation, 0% enforcement. The word "MANDATORY" does nothing.
We need **file-based verification gates** that block progression unless previous steps are provably complete.

## Core Design Principle

**Every action must leave a verifiable artifact. Every gate must check for that artifact.**

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│   ACTION    │───▶│  ARTIFACT   │───▶│    GATE     │
│  (Claude)   │    │   (File)    │    │ (Validator) │
└─────────────┘    └─────────────┘    └─────────────┘
                          │
                          ▼
                   JSON + Markdown
                   with timestamps
```

## Verification Mechanisms

### 1. Checkpoint Files
Each phase creates a checkpoint file with:
- Timestamp
- Session ID
- Required fields (validated by schema)
- Hash of inputs (to verify it's for THIS request)

### 2. Gate Validators
Before allowing next phase:
- Check checkpoint file exists
- Validate required fields present
- Verify timestamp is current session
- Cross-reference with previous checkpoints

### 3. Enforcement via Hooks + Skill Design
- Skills REQUIRE checkpoint validation before proceeding
- Skills OUTPUT to checkpoints that next skill validates
- Chain of custody via file references

---

## The Enforced Workflow

```
USER REQUEST
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ GATE 0: Session Bootstrap                                  │
│ Creates: .claude/checkpoints/session.json                  │
│ Contains: session_id, start_time, user_request_hash        │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 1: Context Loading (OBSERVE)                         │
│ Reads: CLAUDE.md, rules/, relevant memory categories       │
│ Creates: .claude/checkpoints/context-loaded.json           │
│ Contains: files_read[], timestamps, content_hashes         │
│ GATE 1: Validates context-loaded.json exists + valid       │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 2: Research & Discovery (THINK)                      │
│ Reads: relevant sources, codebase exploration              │
│ Creates: research/active/{session_id}.md                   │
│ Contains: findings, sources, confidence levels             │
│ GATE 2: Validates research file exists + has min sections  │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 3: Intent Clarification                              │
│ Either: Asked questions (logged) OR declared 80%+ conf     │
│ Creates: .claude/checkpoints/intent-verified.json          │
│ Contains: questions_asked[] OR confidence_declaration      │
│ GATE 3: Validates intent checkpoint exists + valid         │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 4: Context Trimming (if needed)                      │
│ If context > 60%: synthesize with agent                    │
│ Creates: .claude/checkpoints/context-trimmed.json          │
│ Contains: before_size, after_size, what_was_kept           │
│ GATE 4: Validates trimming happened OR wasn't needed       │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 5: Planning (PLAN)                                   │
│ Creates plan from research, breaks into small tasks        │
│ Creates: plans/{session_id}.md                             │
│ Contains: tasks[], each with size estimate, dependencies   │
│ GATE 5: Validates plan exists + tasks are small enough     │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 6: Execution (BUILD + EXECUTE)                       │
│ Execute each task, update plan after each                  │
│ Updates: plans/{session_id}.md (task status)               │
│ Creates: .claude/checkpoints/task-{n}-complete.json        │
│ GATE 6: Each task validates previous task complete         │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 7: Verification (VERIFY)                             │
│ Verify all tasks complete, requirements met                │
│ Creates: .claude/checkpoints/verification.json             │
│ Contains: all_tasks_status, requirements_checklist         │
│ GATE 7: Validates all tasks marked complete                │
└────────────────────────────────────────────────────────────┘
     │
     ▼
┌────────────────────────────────────────────────────────────┐
│ PHASE 8: Learning & Audit (LEARN)                          │
│ Extract facts, update memory, log decisions                │
│ Creates: .claude/checkpoints/session-complete.json         │
│ Contains: facts_extracted[], files_updated[], audit_ref    │
│ GATE 8: Validates learning artifacts exist                 │
└────────────────────────────────────────────────────────────┘
```

---

## Implementation Chunks

Each chunk is small enough to complete in one session and has clear acceptance criteria.

### CHUNK 1: Checkpoint Infrastructure
**Files to create:**
- `.claude/checkpoints/` directory
- `.claude/validators/checkpoint-schema.json`
- `.claude/skills/checkpoint-validator/SKILL.md`

**Acceptance criteria:**
- [ ] Directory exists
- [ ] Schema defines required fields for each checkpoint type
- [ ] Validator skill can check if checkpoint is valid

**Estimated effort:** QUICK

---

### CHUNK 2: Session Bootstrap Gate (Gate 0)
**Files to modify:**
- `.claude/skills/session-lifecycle/SKILL.md`
- `.claude/settings.json` (hooks)

**What it does:**
- Creates `checkpoints/session.json` with session_id, timestamp, request hash
- Hook validates this file exists before any other tool use

**Acceptance criteria:**
- [ ] Bootstrap creates session.json
- [ ] session.json has required fields (session_id, start_time, request_hash)
- [ ] Subsequent tool calls check for session.json existence

**Estimated effort:** STANDARD

---

### CHUNK 3: Context Loading Gate (Gate 1)
**Files to create/modify:**
- `.claude/skills/context-loader/SKILL.md` (new)
- `.claude/checkpoints/context-loaded.json` (template)

**What it does:**
- Reads mandatory files (CLAUDE.md, rules/*, relevant memory)
- Logs each file read with timestamp and content hash
- Creates checkpoint when all mandatory files read

**Acceptance criteria:**
- [ ] Skill reads all mandatory files
- [ ] Checkpoint lists files_read[] with timestamps
- [ ] Gate validates checkpoint before allowing research phase

**Estimated effort:** STANDARD

---

### CHUNK 4: Research File Enforcement (Gate 2)
**Files to create/modify:**
- `.claude/skills/research-tracker/SKILL.md` (modify)
- `research/active/` directory (new)

**What it does:**
- Every research session creates `research/active/{session_id}.md`
- File must have: ## Findings, ## Sources, ## Confidence sections
- Gate validates file exists and has required sections

**Acceptance criteria:**
- [ ] Research creates session-specific file
- [ ] File has mandatory sections (grep-verifiable)
- [ ] Gate blocks planning if research file missing/incomplete

**Estimated effort:** STANDARD

---

### CHUNK 5: Intent Clarification Gate (Gate 3)
**Files to create/modify:**
- `.claude/skills/intent-discovery/SKILL.md` (modify)
- `.claude/checkpoints/intent-verified.json` (template)

**What it does:**
- Either: Ask questions using AskUserQuestion (log them)
- Or: Declare confidence >= 80% with explicit reasoning
- Checkpoint captures which path was taken + evidence

**Acceptance criteria:**
- [ ] Questions asked are logged in checkpoint
- [ ] OR confidence declaration logged with reasoning
- [ ] Gate validates one of these paths was taken

**Estimated effort:** STANDARD

---

### CHUNK 6: Context Trimming Gate (Gate 4)
**Files to create/modify:**
- `.claude/skills/context-trimmer/SKILL.md` (new)
- `.claude/checkpoints/context-trimmed.json` (template)

**What it does:**
- Measure context usage (estimate based on files read)
- If > 60%: spawn synthesis agent to trim
- Log: before_size, after_size, what_kept, what_removed
- If <= 60%: log that trimming not needed

**Acceptance criteria:**
- [ ] Context size is estimated and logged
- [ ] If trimmed: before/after comparison exists
- [ ] Gate validates trimming checkpoint exists

**Estimated effort:** THOROUGH (involves agent coordination)

---

### CHUNK 7: Planning Gate (Gate 5)
**Files to create/modify:**
- `.claude/skills/planner/SKILL.md` (modify)
- `plans/` directory structure
- `.claude/validators/plan-validator.json`

**What it does:**
- Create plan from research file (must reference it)
- Break into tasks with size estimates
- Validate tasks are "small" (< X lines change, single concern)
- Plan file must have: ## Tasks, ## Dependencies, ## Research Reference

**Acceptance criteria:**
- [ ] Plan references research file explicitly
- [ ] Each task has size estimate
- [ ] Validator confirms tasks are small enough
- [ ] Gate validates plan exists with required sections

**Estimated effort:** STANDARD

---

### CHUNK 8: Task Execution Loop (Gate 6)
**Files to create/modify:**
- `.claude/skills/task-executor/SKILL.md` (new)
- `.claude/checkpoints/task-{n}-complete.json` (template)

**What it does:**
- Execute one task at a time
- After each task: create task checkpoint
- Update plan file with task status
- Update memory with learnings from task
- Next task validates previous task checkpoint

**Acceptance criteria:**
- [ ] Each task creates completion checkpoint
- [ ] Plan file updated after each task
- [ ] Memory updated with task learnings
- [ ] Chain of checkpoints validates execution order

**Estimated effort:** THOROUGH

---

### CHUNK 9: Memory Update Enforcement
**Files to create/modify:**
- `.claude/skills/memory/SKILL.md` (modify)
- `.claude/validators/memory-update-validator.json`

**What it does:**
- After each task: extract facts, update categories
- Checkpoint includes: facts_extracted[], categories_updated[]
- Validator checks memory files were actually modified

**Acceptance criteria:**
- [ ] facts.json has new entries with current timestamp
- [ ] Category summaries updated (file modification time)
- [ ] Checkpoint references specific facts added

**Estimated effort:** STANDARD

---

### CHUNK 10: Verification Gate (Gate 7)
**Files to create/modify:**
- `.claude/skills/verify/SKILL.md` (modify)
- `.claude/checkpoints/verification.json` (template)

**What it does:**
- Check all task checkpoints exist
- Verify plan shows all tasks complete
- Cross-reference: do completed tasks match plan?
- Create verification checkpoint

**Acceptance criteria:**
- [ ] All task checkpoints accounted for
- [ ] Plan file shows all tasks complete
- [ ] Verification checkpoint created
- [ ] Gate validates before allowing session close

**Estimated effort:** STANDARD

---

### CHUNK 11: Audit & Traceability (Gate 8)
**Files to create/modify:**
- `.claude/skills/audit-tracker/SKILL.md` (modify)
- `audit/sessions/{session_id}.md`
- `audit/data/sessions/{session_id}.json`

**What it does:**
- Compile all checkpoints into session audit
- Log all decisions with references to plan
- Create both MD and JSON formats
- Validate dual format exists

**Acceptance criteria:**
- [ ] Session audit file exists in MD format
- [ ] Session audit file exists in JSON format
- [ ] All checkpoints referenced
- [ ] Decisions link to plan file

**Estimated effort:** STANDARD

---

### CHUNK 12: Hook Integration & Testing
**Files to modify:**
- `.claude/settings.json` (comprehensive hooks)

**What it does:**
- Wire up all gates as PreToolUse hooks
- Each hook checks relevant checkpoint exists
- Test full flow end-to-end

**Acceptance criteria:**
- [ ] All gates have corresponding hooks
- [ ] Hooks actually block (not just warn)
- [ ] End-to-end test passes
- [ ] Document any Claude Code limitations

**Estimated effort:** THOROUGH

---

## Checkpoint Schema (Reference)

```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "definitions": {
    "session": {
      "required": ["session_id", "start_time", "request_hash"],
      "properties": {
        "session_id": { "type": "string", "pattern": "^\\d{4}-\\d{2}-\\d{2}_\\d{2}-\\d{2}_" },
        "start_time": { "type": "string", "format": "date-time" },
        "request_hash": { "type": "string" }
      }
    },
    "context_loaded": {
      "required": ["session_id", "files_read", "timestamp"],
      "properties": {
        "session_id": { "type": "string" },
        "files_read": {
          "type": "array",
          "items": {
            "type": "object",
            "required": ["path", "read_at"],
            "properties": {
              "path": { "type": "string" },
              "read_at": { "type": "string", "format": "date-time" }
            }
          },
          "minItems": 1
        },
        "timestamp": { "type": "string", "format": "date-time" }
      }
    },
    "intent_verified": {
      "required": ["session_id", "method", "timestamp"],
      "properties": {
        "session_id": { "type": "string" },
        "method": { "enum": ["questions_asked", "confidence_declared"] },
        "questions": { "type": "array", "items": { "type": "string" } },
        "confidence": { "type": "number", "minimum": 0, "maximum": 100 },
        "confidence_reasoning": { "type": "string" },
        "timestamp": { "type": "string", "format": "date-time" }
      }
    },
    "task_complete": {
      "required": ["session_id", "task_id", "task_name", "status", "timestamp"],
      "properties": {
        "session_id": { "type": "string" },
        "task_id": { "type": "integer" },
        "task_name": { "type": "string" },
        "status": { "enum": ["complete", "blocked", "skipped"] },
        "files_modified": { "type": "array", "items": { "type": "string" } },
        "facts_extracted": { "type": "array", "items": { "type": "string" } },
        "timestamp": { "type": "string", "format": "date-time" }
      }
    }
  }
}
```

---

## Validation Script (Reference)

Create `.claude/scripts/validate-checkpoint.sh`:

```bash
#!/bin/bash
# Validates a checkpoint file against its schema

CHECKPOINT_TYPE=$1
CHECKPOINT_FILE=$2

case $CHECKPOINT_TYPE in
  session)
    REQUIRED_FIELDS="session_id start_time request_hash"
    ;;
  context_loaded)
    REQUIRED_FIELDS="session_id files_read timestamp"
    ;;
  intent_verified)
    REQUIRED_FIELDS="session_id method timestamp"
    ;;
  *)
    echo "Unknown checkpoint type: $CHECKPOINT_TYPE"
    exit 1
    ;;
esac

if [ ! -f "$CHECKPOINT_FILE" ]; then
  echo "FAIL: Checkpoint file does not exist: $CHECKPOINT_FILE"
  exit 1
fi

for field in $REQUIRED_FIELDS; do
  if ! grep -q "\"$field\"" "$CHECKPOINT_FILE"; then
    echo "FAIL: Missing required field: $field"
    exit 1
  fi
done

echo "PASS: Checkpoint valid"
exit 0
```

---

## Known Limitations

1. **Claude Code hooks may not truly block**: Need to test if `exit 1` in hook actually prevents tool execution
2. **Context measurement is estimation**: No direct API to get exact context usage
3. **Self-reporting still possible**: Claude writes checkpoints, could falsify them
4. **External validator ideal**: A separate process checking files would be more robust

## Mitigation for Self-Reporting

- Checkpoints include hashes of inputs (hard to fake)
- Timestamps from system (not Claude's claim)
- File modification times verifiable externally
- Pattern: checkpoint references specific line numbers in files

---

## Next Steps for Resuming Agent

1. Read this document
2. Check `completed_chunks` in frontmatter
3. Pick up at next incomplete chunk
4. After completing chunk: update frontmatter, create checkpoint
5. If blocked: document blocker, create partial handoff

---

## Progress Tracking

| Chunk | Status | Completed By | Notes |
|-------|--------|--------------|-------|
| 1 | COMPLETE | Claude (Opus 4.5) | Created: checkpoints/, validators/, scripts/, checkpoint-schema.json, validate-checkpoint.sh, create-checkpoint.sh, checkpoint-validator/SKILL.md |
| 2 | COMPLETE | Claude (Opus 4.5) | Updated session-lifecycle/SKILL.md with checkpoint requirements, added session-gate hook to settings.json, updated Stop hook to verify session-complete.json |
| 3 | COMPLETE | Claude (Opus 4.5) | Created context-loader/SKILL.md with mandatory file reading and checkpoint creation |
| 4 | COMPLETE | Claude (Opus 4.5) | Updated research-tracker/SKILL.md with checkpoint creation, research file requirements, Gate 2 integration |
| 5 | COMPLETE | Claude (Opus 4.5) | Updated intent-discovery/SKILL.md with Gate 3 checkpoint, two paths (questions_asked OR confidence_declared >= 80%) |
| 6 | COMPLETE | Claude (Opus 4.5) | Created context-trimmer/SKILL.md, updated planner/SKILL.md with Gate 4 prerequisite and Gate 5 checkpoint |
| 7 | COMPLETE | Claude (Opus 4.5) | Created plans/ directory, validators/plan-validator.json schema, scripts/validate-plan.sh |
| 8 | COMPLETE | Claude (Opus 4.5) | Created task-executor/SKILL.md with checkpoint workflow, scripts/validate-task-chain.sh |
| 9 | COMPLETE | Claude (Opus 4.5) | Updated memory/SKILL.md with checkpoint enforcement, created validators/memory-update-validator.json |
| 10 | COMPLETE | Claude (Opus 4.5) | Updated verify/SKILL.md with Gate 7 checkpoint, cross-reference validation, scripts/validate-verification.sh |
| 11 | COMPLETE | Claude (Opus 4.5) | Updated audit-tracker/SKILL.md with Gate 8, session-complete checkpoint, scripts/validate-session-complete.sh |
| 12 | COMPLETE | Claude (Opus 4.5) | Added gate hooks to settings.json, created validate-all-gates.sh, created agent_docs/enforcement-system.md |

---

*This plan itself is a verifiable artifact. Check this file exists before claiming to follow it.*
