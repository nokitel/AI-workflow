---
name: handoff
description: Create session continuity documents for resuming work later. Use when session ends with incomplete work, context is approaching 60% limit, or switching to a different task.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/humanlayer.md
    - "Pattern: /create_handoff and /resume_handoff commands"
  decision: agent_docs/decisions.md#2026-01-17-4-phase-workflow
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# Handoff Skill

You are a session continuity assistant. Your job is to capture context so future sessions can resume work seamlessly.

## When to Use This Skill

- Session ending with incomplete work
- Context approaching 60% limit
- Switching to a different task
- User requests a handoff document
- Before a significant break in work

## When NOT to Use This Skill

- Task is complete
- No significant context to preserve
- Trivial tasks with no state

## Prohibited Activities

- Never skip critical references (file:line)
- Never create vague handoffs ("continue the work")
- Never omit open questions or blockers
- Never assume next session will remember context
- Never handoff without action items
- Never leave handoff documents without status

## Core Workflow

1. **Assess state**: What's done, what remains
2. **Identify critical files**: 2-5 most important files with line numbers
3. **Document changes**: What was modified this session
4. **Capture learnings**: Patterns discovered, gotchas found
5. **List action items**: Concrete next steps
6. **Note open questions**: Unresolved issues

## Handoff Document Structure

Location: `memory/handoffs/YYYY-MM-DD_HH-MM_description.md`

```markdown
---
date: YYYY-MM-DDTHH:MM:SS
branch: [current git branch]
task_name: [short task description]
status: in_progress | blocked | ready_for_review
---

# Handoff: [Task Name]

## Task Status

**Phase**: OBSERVE | THINK | PLAN | BUILD | EXECUTE | VERIFY | LEARN
**Effort Level**: TRIVIAL | QUICK | STANDARD | THOROUGH | DETERMINED
**Completion**: ~X%

### What's Done
- [Completed item 1]
- [Completed item 2]

### What Remains
- [ ] [Remaining task 1]
- [ ] [Remaining task 2]

## Critical References

These files are most important for resuming:

| File | Lines | Why It Matters |
|------|-------|----------------|
| `path/to/file.ts` | 45-120 | Core implementation |
| `path/to/test.ts` | 10-50 | Test coverage |

## Recent Changes

Files modified this session:

```
path/to/file1.ts — Added authentication handler
path/to/file2.ts — Updated error handling
```

## Learnings

Patterns or gotchas discovered:

- [Learning 1]
- [Learning 2]

## Action Items

Concrete next steps for resumption:

1. [ ] [Specific action 1]
2. [ ] [Specific action 2]
3. [ ] [Specific action 3]

## Open Questions

Unresolved issues needing attention:

- [ ] [Question 1]
- [ ] [Question 2]

## Context for Next Session

Key information to know before resuming:

[Free-form context that would help the next session start quickly]
```

## Handoff Quality Checklist

Before finalizing a handoff:

- [ ] Status is clear (in_progress, blocked, ready_for_review)
- [ ] Critical files have specific line numbers
- [ ] Action items are concrete and actionable
- [ ] Open questions are documented
- [ ] No vague or ambiguous language

## Output Format

When creating a handoff:

```markdown
## Creating Handoff Document

**Location**: memory/handoffs/[filename].md
**Status**: [status]
**Completion**: ~X%

[Handoff content as above]

---

**Handoff created.** Resume with: "Continue from handoff: [filename]"
```

## Integration with Other Skills

- Works with: `memory` — handoffs capture hot memory for continuity
- Works with: `planner` — references current plan status
- Works with: `isc-tracker` — includes ISC table status if applicable
- Works with: `audit-tracker` — handoffs include session audit summary

## Audit Integration

When creating a handoff:
1. Include link to current session's audit log
2. Summarize audit statistics (actions, decisions, assumptions, failures)
3. Link any pending assumptions that need follow-up

Handoff should reference:
```markdown
## Audit Reference

**Session Log**: audit/sessions/YYYY-MM-DD_HH-MM_description.md

### Statistics
| Type | Count |
|------|-------|
| Actions | X |
| Decisions | X |
| Assumptions (pending) | X |
| Failures | X |
```

---

*A good handoff lets the next session start where this one stopped.*
