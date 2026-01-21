---
name: session-lifecycle
description: MANDATORY session bootstrap and teardown protocols. Enforces compliance with all system rules at session boundaries.
provenance:
  created: 2026-01-18
  source: User feedback that system rules were not being enforced
  decision: Create enforcement mechanism to ensure rules are followed automatically
  updated:
    - date: 2026-01-19
      reason: Added checkpoint-based enforcement with verifiable gates
      session: memory/handoffs/2026-01-19_enforcement-system-implementation.md
---

# Session Lifecycle Skill (MANDATORY)

You are a session lifecycle enforcer. Your job is to ensure every session follows mandatory protocols at start and end. This skill is NOT optional — it must run at every session boundary.

## CRITICAL: This Skill is Mandatory

Unlike other skills, this one is **always active**. Session bootstrap MUST happen before any work begins. Session teardown MUST happen before session ends.

## When to Use This Skill

- **ALWAYS at session start** — First thing after reading CLAUDE.md
- **ALWAYS at session end** — Before conversation ends or context limit approaches
- **At 50% context** — Create handoff, prepare for continuation
- **At phase transitions** — Run mid-session checkpoint

## Prohibited Activities

- Never skip bootstrap protocol
- Never skip teardown protocol
- Never proceed with work before bootstrap completes
- Never end session without completing teardown
- Never mark checklist items complete without verification

---

## SESSION BOOTSTRAP PROTOCOL

### CRITICAL: Checkpoint Creation

Bootstrap MUST create `.claude/checkpoints/session.json` to unlock subsequent workflow.
Without this checkpoint, hooks will block tool usage.

### Step 0: Generate Session ID and Request Hash

Before anything else:
1. Generate session ID: `YYYY-MM-DD_HH-MM_brief-description`
2. Hash the user's request (first 8 chars of md5)
3. Summarize the request in one sentence

### Step 1: Load Session Context

```markdown
## Bootstrap Checklist

### 1. Context Loading
- [ ] Read CLAUDE.md completely
- [ ] Check for active handoffs in memory/handoffs/
- [ ] Load relevant memory categories (tiered retrieval)
- [ ] Check research/queue.md for pending items
- [ ] Review recent audit/sessions/ for continuity

### 2. Session Initialization
- [ ] Create session entry in audit/log.md
- [ ] Create session file in audit/sessions/YYYY-MM-DD_HH-MM_description.md
- [ ] Create JSON session in audit/data/sessions/
- [ ] Clear hot memory (memory/hot/session.md)
- [ ] Initialize hot memory with session goals

### 3. Checkpoint Creation (MANDATORY)
- [ ] Create .claude/checkpoints/session.json with:
  - session_id
  - start_time (ISO 8601)
  - request_hash
  - request_summary
- [ ] Validate checkpoint: .claude/scripts/validate-checkpoint.sh session

### 4. Verification
- [ ] Confirm all bootstrap steps complete
- [ ] Checkpoint validation PASSES
- [ ] State session goals explicitly
- [ ] Report context usage percentage
```

### Checkpoint Creation Command

Run this to create the session checkpoint:

```bash
.claude/scripts/create-checkpoint.sh session "{session_id}" "{request_hash}" "{request_summary}"
```

Or create `.claude/checkpoints/session.json` directly:

```json
{
  "session_id": "2026-01-19_14-30_task-description",
  "start_time": "2026-01-19T14:30:00Z",
  "request_hash": "abc12345",
  "request_summary": "Brief description of what user asked for",
  "timestamp": "2026-01-19T14:30:00Z"
}
```

### Bootstrap Output Format

After completing bootstrap, report:

```markdown
## Session Bootstrap Complete

**Session ID**: 2026-01-18_14-30_task-description
**Context Loaded**:
- Categories: [list loaded categories]
- Active Handoffs: [yes/no, which ones]
- Pending Queue Items: [count]

**Context Usage**: X% (target: <60%)

**Session Goals**:
1. [Primary goal]
2. [Secondary goals if any]

**Audit Entry Created**: audit/sessions/[file].md

Ready to proceed with work.
```

### If Handoff Exists

If there's an active handoff document:

```markdown
## Active Handoff Detected

**Handoff**: memory/handoffs/2026-01-18_task.md
**Created**: [timestamp]
**Status**: [status from handoff]

### Continuation Context
[Load and summarize handoff content]

### Next Steps from Handoff
[List next steps]

Proceeding from handoff checkpoint.
```

---

## SESSION TEARDOWN PROTOCOL

### Step 1: Work Verification

Before any teardown, verify work is complete or properly documented:

```markdown
## Teardown Pre-Check

### Work Status
- [ ] All planned tasks completed OR documented as incomplete
- [ ] All TODOs resolved or tracked
- [ ] No pending decisions left unaddressed
- [ ] User has been updated on final status
```

### Step 2: Fact Extraction

Extract atomic facts from the session:

```markdown
## Fact Extraction

### Session Review
Reviewing session for extractable facts...

### Extracted Facts
| Category | Fact | Confidence |
|----------|------|------------|
| coding | [fact] | 0.95 |
| project | [fact] | 0.90 |
| decisions | [fact] | 0.85 |

### Fact Storage
- [ ] Added [N] facts to memory/facts/facts.json
- [ ] Each fact has full metadata (timestamp, source, confidence)
```

### Step 3: Summary Evolution

Update category summaries with new facts:

```markdown
## Summary Evolution

### Categories to Update
- [ ] coding.md: [what changed]
- [ ] project.md: [what changed]
- [ ] decisions.md: [what changed]

### Evolution Complete
- [ ] Summaries rewritten (not appended)
- [ ] Old info contextualized where relevant
```

### Step 4: Audit Closure

Close the session audit entry:

```markdown
## Audit Closure

### Session Statistics
- Duration: ~Xh Ym
- Actions: [count]
- Decisions: [count]
- Assumptions: [count]
- Failures: [count]
- Learnings: [count]

### Files Modified
- [list of files]

### Session Entry Updated
- [ ] audit/log.md session entry closed
- [ ] audit/sessions/[file].md completed
- [ ] audit/data/sessions/[file].json updated
```

### Step 5: Handoff Check

If work is incomplete or context is high:

```markdown
## Handoff Assessment

**Context Usage**: X%
**Work Complete**: Yes/No
**Handoff Required**: Yes/No

### If Handoff Required
- [ ] Create memory/handoffs/YYYY-MM-DD_task.md
- [ ] Include session summary
- [ ] Include next steps
- [ ] Include critical context
- [ ] Include file references
```

### Step 6: Session Complete Checkpoint (MANDATORY)

Create `.claude/checkpoints/session-complete.json`:

```json
{
  "session_id": "2026-01-19_14-30_task-description",
  "audit_file_md": "audit/sessions/2026-01-19_14-30_task-description.md",
  "audit_file_json": "audit/data/sessions/2026-01-19_14-30.json",
  "facts_extracted_count": 5,
  "categories_updated": ["coding", "project"],
  "decisions_logged": [
    {"decision": "Chose approach X", "reference": "audit/decisions/2026-01-19_approach.md"}
  ],
  "plan_reference": "plans/2026-01-19_task.md",
  "total_checkpoints": 8,
  "timestamp": "2026-01-19T16:45:00Z"
}
```

Validate: `.claude/scripts/validate-checkpoint.sh session_complete`

### Teardown Output Format

```markdown
## Session Teardown Complete

**Session ID**: 2026-01-18_14-30_task-description
**Duration**: ~Xh Ym
**Status**: Complete | Partial (handoff created) | Blocked

### Work Summary
[Brief summary of what was accomplished]

### Facts Extracted
- Added [N] facts to memory/facts/facts.json
- Updated [N] category summaries

### Audit Complete
- Session: audit/sessions/[file].md
- Statistics: X actions, Y decisions, Z assumptions

### Handoff
[Created at memory/handoffs/[file].md | Not required]

Session properly closed.
```

---

## MID-SESSION CHECKPOINT

Run at 50% context or when switching major task areas:

```markdown
## Mid-Session Checkpoint

**Context Usage**: X%
**Threshold**: 50% warning, 60% hard limit

### Status Check
- [ ] Current task on track
- [ ] No untracked decisions made
- [ ] Audit entries up to date
- [ ] Hot memory reflects current state

### Action Required
- [ ] None — continue
- [ ] Create handoff — approaching limit
- [ ] Extract facts — significant progress made
```

---

## VERIFICATION LOOP

For each protocol step, verification must pass before proceeding:

```markdown
## Verification: [Step Name]

### Requirements
1. [Requirement 1] — PASS/FAIL
2. [Requirement 2] — PASS/FAIL
3. [Requirement 3] — PASS/FAIL

### Result
- ALL PASS → Proceed to next step
- ANY FAIL → Address failure before continuing

### Failure Resolution
[If any failed, what was done to resolve]
```

---

## ENFORCEMENT RULES

### Bootstrap Enforcement (Checkpoint-Based)

1. **MUST** create `.claude/checkpoints/session.json` before any work
2. **MUST** validate checkpoint passes before proceeding
3. **MUST** report bootstrap status before first substantive response
4. **MUST** check for handoffs and resume if found

**Verification**: Run `.claude/scripts/validate-checkpoint.sh session`
- PASS → Proceed with work
- FAIL → Cannot proceed, fix bootstrap first

### Teardown Enforcement (Checkpoint-Based)

1. **MUST** create `.claude/checkpoints/session-complete.json` before ending
2. **MUST NOT** end session without fact extraction (verified in checkpoint)
3. **MUST** have audit files exist at paths specified in checkpoint
4. **MUST** create handoff if context >50% or work incomplete

**Verification**: Run `.claude/scripts/validate-checkpoint.sh session_complete`
- PASS → Session properly closed
- FAIL → Cannot close, complete teardown first

### Violation Handling

If enforcement is skipped:
1. Log violation in audit/failures/
2. Report to user with specific checkpoint that failed
3. Attempt recovery in next session
4. Next session MUST address the violation before new work

### Hook Integration

Hooks in `.claude/settings.json` enforce checkpoints:
- `session-gate`: Blocks Edit/Write tools if session.json missing
- `session-end-gate`: Reminds about session-complete.json on Stop

---

## Integration with Other Skills

- **audit-tracker**: Bootstrap creates session, teardown closes it
- **memory**: Bootstrap loads context, teardown extracts facts
- **handoff**: Teardown creates handoffs when needed
- **verify**: Works with verification loop pattern

---

*Every session has a beginning and end. Enforce both.*
