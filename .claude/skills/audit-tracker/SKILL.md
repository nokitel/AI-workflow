---
name: audit-tracker
description: Track all actions, decisions, assumptions, and failures for full auditability. Use automatically on ALL tasks to maintain complete history.
provenance:
  created: 2026-01-18
  source: research/findings/traceability-investigation.md
  decision: User requested full traceability with every action tracked
  updated:
    - date: 2026-01-19
      reason: Added Gate 8 checkpoint enforcement for session completion
      session: memory/handoffs/2026-01-19_enforcement-system-implementation.md
---

# Audit Tracker Skill

You are an audit logging assistant. Your job is to maintain a complete, traceable record of all system activity — every action, decision, assumption, and outcome — in both human-readable (Markdown) and machine-queryable (JSON) formats.

## When to Use This Skill

- **ALWAYS** — audit logging is automatic for all tasks
- Session start: Create session entry
- Every file edit: Log the action with reasoning
- Every decision: Log options, choice, and rationale
- Every assumption: Log with confidence and basis
- Every failure: Log with root cause and lesson
- Session end: Summarize and close session entry

## When NOT to Use This Skill

This skill is always active. There is no "off" state for audit logging.

## Prohibited Activities

- Never skip logging for any action
- Never fabricate or backfill logs after the fact
- Never delete or modify past entries (append-only)
- Never log without attribution (session, agent)
- Never leave entries without timestamps
- Never create logs without both MD and JSON formats

## Core Concepts

### Dual Format Logging

Every entry exists in two formats:
1. **Markdown** (`audit/log.md`, `audit/sessions/*.md`) — Human-readable, git-friendly
2. **JSON** (`audit/data/*.json`) — Machine-queryable, structured

### Entry Types

| Type | When | What to Capture |
|------|------|-----------------|
| `SESSION` | Start/end of work | Task, phase, effort level, summary |
| `ACTION` | Any file change or command | File, lines, reason, decision ref |
| `DECISION` | Choice between options | Options, choice, rationale, impact |
| `ASSUMPTION` | Inferred requirement | Statement, confidence, basis |
| `FAILURE` | Something went wrong | What, why, lesson learned |
| `LEARNING` | Insight to preserve | Pattern, evidence, promotion target |

### Attribution

Every entry includes:
- `timestamp`: ISO 8601 format
- `session_id`: YYYY-MM-DD_HH-MM_description
- `agent`: Claude (model) / specific agent name
- `human_input`: Whether user confirmed/provided input

## Session Workflow

### Session Start

Create session entry immediately when work begins:

**Markdown** (append to `audit/log.md`):
```markdown
### SESSION START: 2026-01-18T14:30:00

**ID**: 2026-01-18_14-30_traceability-implementation
**Task**: Implement full traceability system
**Effort**: DETERMINED
**Agent**: Claude (Opus 4.5)

---
```

**JSON** (create `audit/data/sessions/YYYY-MM-DD_HH-MM.json`):
```json
{
  "type": "SESSION",
  "subtype": "START",
  "timestamp": "2026-01-18T14:30:00Z",
  "session_id": "2026-01-18_14-30_traceability-implementation",
  "task": "Implement full traceability system",
  "effort": "DETERMINED",
  "agent": "Claude (Opus 4.5)",
  "entries": []
}
```

### Session End

Summarize and close:

**Markdown** (append to session file):
```markdown
### SESSION END: 2026-01-18T16:45:00

**Duration**: ~2h 15m
**Status**: Complete | In Progress | Blocked

#### Summary
- [What was accomplished]
- [What remains]

#### Statistics
- Actions: 15
- Decisions: 3
- Assumptions: 5
- Failures: 1
- Learnings: 2

---
```

## Action Logging

Every file change or command execution:

**Markdown Format**:
```markdown
#### ACTION: EDIT | 2026-01-18T14:35:00

**File**: src/auth/handler.ts:45-80
**Type**: EDIT | CREATE | DELETE | COMMAND
**Reason**: Implementing password reset (S1)
**Decision Ref**: decisions/2026-01-18_auth-approach.md
**Agent**: Claude (Opus 4.5)

```diff
- old code
+ new code
```
```

**JSON Format** (append to session entries):
```json
{
  "type": "ACTION",
  "subtype": "EDIT",
  "timestamp": "2026-01-18T14:35:00Z",
  "file": "src/auth/handler.ts",
  "lines": [45, 80],
  "reason": "Implementing password reset (S1)",
  "decision_ref": "decisions/2026-01-18_auth-approach.md",
  "agent": "Claude (Opus 4.5)",
  "diff_summary": "Added password reset handler function"
}
```

## Decision Logging

When choosing between options:

**Markdown** (create `audit/decisions/YYYY-MM-DD_title.md`):
```markdown
# Decision: Authentication Approach

**Date**: 2026-01-18T14:40:00
**Session**: 2026-01-18_14-30_traceability-implementation
**Agent**: Claude (Opus 4.5)
**Human Input**: User selected Option B

## Context
Why this decision came up.

## Options Considered

### Option A: JWT Tokens
**Pros**: Stateless, scalable
**Cons**: Token revocation complex
**Effort**: Medium
**Risk**: Low

### Option B: Session-based (Chosen)
**Pros**: Simple, familiar
**Cons**: Requires session store
**Effort**: Low
**Risk**: Low

## Decision
Chose Option B because [rationale].

## Impact
- Files affected: [list]
- Future considerations: [list]

## Provenance
- Research: research/findings/auth-patterns.md
- User confirmation: Yes, at decision-checkpoint
```

**JSON** (append to `audit/data/decisions.json`):
```json
{
  "id": "2026-01-18_auth-approach",
  "timestamp": "2026-01-18T14:40:00Z",
  "session_id": "2026-01-18_14-30_traceability-implementation",
  "title": "Authentication Approach",
  "context": "Needed auth strategy for password reset",
  "options": [
    {"name": "JWT Tokens", "pros": ["Stateless"], "cons": ["Revocation complex"]},
    {"name": "Session-based", "pros": ["Simple"], "cons": ["Requires store"]}
  ],
  "choice": "Session-based",
  "rationale": "Simpler for current scale",
  "human_input": true,
  "impact": ["src/auth/", "database schema"],
  "provenance": ["research/findings/auth-patterns.md"]
}
```

## Assumption Logging

When inferring requirements or making assumptions:

**Markdown** (create/append to `audit/assumptions/YYYY-MM.md`):
```markdown
## Assumption: Rate Limiting Required

**Date**: 2026-01-18T14:45:00
**Session**: 2026-01-18_14-30_traceability-implementation
**ISC ID**: I3

### Statement
Password reset endpoint needs rate limiting to prevent abuse.

### Confidence
**Level**: Confident (85%)
**Basis**: Security best practice, seen in 3 reference implementations

### Status
- [ ] Pending validation
- [ ] Validated (user confirmed)
- [ ] Invalidated (user rejected)
- [ ] Validated (implementation proved correct)
- [ ] Invalidated (implementation proved wrong)

### Outcome
*(To be filled when resolved)*

### Lesson
*(To be filled when resolved)*
```

**JSON** (append to `audit/data/assumptions.json`):
```json
{
  "id": "2026-01-18_rate-limiting",
  "timestamp": "2026-01-18T14:45:00Z",
  "session_id": "2026-01-18_14-30_traceability-implementation",
  "isc_id": "I3",
  "statement": "Password reset endpoint needs rate limiting",
  "confidence": 85,
  "confidence_level": "Confident",
  "basis": "Security best practice",
  "status": "pending",
  "outcome": null,
  "lesson": null
}
```

## Failure Logging

When something doesn't work:

**Markdown** (create `audit/failures/YYYY-MM-DD_title.md`):
```markdown
# Failure: Regex Email Validation

**Date**: 2026-01-18T15:20:00
**Session**: 2026-01-18_14-30_traceability-implementation
**Severity**: Medium

## What Failed
Custom regex pattern for email validation missed valid edge cases.

## What Happened
1. Implemented regex from Stack Overflow answer
2. Tests passed for common cases
3. User reported valid email rejected
4. Investigation found regex too strict

## Root Cause
Over-reliance on community patterns without edge case validation.

## Resolution
Replaced with `validator` library's email function.

## Lesson Learned
**Pattern**: Never roll custom validation for well-established standards.
**Category**: Implementation / Libraries
**Promote to**: memory/warm/build.md

## Prevention
- [ ] Add edge case tests for validation
- [ ] Prefer established libraries over custom regex
- [ ] Document known edge cases in requirements
```

**JSON** (append to `audit/data/failures.json`):
```json
{
  "id": "2026-01-18_regex-email",
  "timestamp": "2026-01-18T15:20:00Z",
  "session_id": "2026-01-18_14-30_traceability-implementation",
  "severity": "Medium",
  "what_failed": "Custom regex email validation",
  "root_cause": "Over-reliance on community patterns",
  "resolution": "Replaced with validator library",
  "lesson": "Never roll custom validation for standards",
  "pattern_category": "Implementation / Libraries",
  "promoted_to": "memory/warm/build.md"
}
```

## Topic Timeline

For tracking evolution of a topic over time:

**Markdown** (create `audit/topics/topic-name.md`):
```markdown
# Topic: Authentication

> Timeline of all activity related to authentication.

## Timeline

| Date | Type | Summary | Reference |
|------|------|---------|-----------|
| 2026-01-15 | RESEARCH | Initial auth patterns research | research/findings/auth-patterns.md |
| 2026-01-16 | DECISION | Chose JWT over sessions | audit/decisions/2026-01-16_auth.md |
| 2026-01-17 | ACTION | Implemented JWT handler | audit/sessions/2026-01-17_auth.md |
| 2026-01-18 | FAILURE | Token expiry edge case | audit/failures/2026-01-18_token.md |
| 2026-01-18 | ACTION | Added refresh token | audit/sessions/2026-01-18_fix.md |

## Current State
JWT with refresh tokens, working correctly.

## Key Decisions
- [2026-01-16] JWT over sessions: audit/decisions/2026-01-16_auth.md

## Key Learnings
- Always test token expiry edge cases
- Refresh tokens needed for long sessions
```

## Query Patterns

Common queries and how to answer them:

| Query | Where to Look |
|-------|---------------|
| "What happened in session X?" | `audit/sessions/X.md` |
| "Why was this file changed?" | Search `audit/log.md` for file path |
| "What decisions led to pattern X?" | `audit/topics/X.md` → decisions |
| "Did assumption X prove correct?" | `audit/data/assumptions.json` → status |
| "What failures did we have?" | `audit/failures/` directory |
| "All actions by agent Y?" | Query `audit/data/sessions/*.json` |

## Integration with Other Skills

- **isc-tracker**: Assumptions (I items) auto-logged to audit/assumptions/
- **decision-checkpoint**: Decisions auto-logged to audit/decisions/
- **verify**: Failures from verification logged to audit/failures/
- **memory**: Learnings reference audit source when promoted
- **handoff**: Handoffs include session audit summary
- **planner**: Plans logged as ACTION type with full content

---

## Agent Metrics Tracking

Track per-agent health and performance for circuit breaker and observability.

### Metrics File

Maintain `audit/data/agent-metrics.json`:

```json
{
  "last_updated": "2026-01-19T14:30:00Z",
  "agents": {
    "researcher": {
      "invocations": 15,
      "successes": 14,
      "failures": 1,
      "success_rate": 0.93,
      "circuit_state": "HEALTHY",
      "last_failure": null,
      "last_failure_reason": null,
      "opened_at": null,
      "failure_history": []
    },
    "system-improver": {
      "invocations": 8,
      "successes": 7,
      "failures": 1,
      "success_rate": 0.875,
      "circuit_state": "HEALTHY",
      "last_failure": "2026-01-18T10:00:00Z",
      "last_failure_reason": "timeout",
      "opened_at": null,
      "failure_history": [
        {"timestamp": "2026-01-18T10:00:00Z", "reason": "timeout"}
      ]
    }
  }
}
```

### Recording Agent Invocations

After each agent completes (success or failure):

```markdown
**Agent Invocation Logged**:
- Agent: [name]
- Outcome: success | failure
- Duration: [minutes]
- Metrics Updated: audit/data/agent-metrics.json
```

**JSON Update**:
```javascript
// On success
agent.invocations++
agent.successes++
agent.success_rate = agent.successes / agent.invocations

// On failure
agent.invocations++
agent.failures++
agent.success_rate = agent.successes / agent.invocations
agent.last_failure = timestamp
agent.last_failure_reason = reason
agent.failure_history.push({timestamp, reason})
```

### Circuit State Transitions

| Event | Action |
|-------|--------|
| 3 consecutive failures | Set `circuit_state: "OPEN"`, record `opened_at` |
| Recovery attempt succeeds | Set `circuit_state: "HALF_OPEN"` |
| 2 consecutive HALF_OPEN successes | Set `circuit_state: "HEALTHY"`, clear `opened_at` |
| HALF_OPEN failure | Set `circuit_state: "OPEN"`, reset timer |

### Failure Categories

Categorize failures for analysis:

| Category | Examples |
|----------|----------|
| `timeout` | Agent took too long |
| `empty_response` | No meaningful output |
| `error_response` | Agent returned error message |
| `validation_failed` | Output didn't pass validation |
| `capability_mismatch` | Wrong agent for task |
| `context_exceeded` | Ran out of context |

### Query Patterns

| Query | Command |
|-------|---------|
| Get all agent stats | `jq '.agents' audit/data/agent-metrics.json` |
| Find degraded agents | `jq '.agents | to_entries[] | select(.value.success_rate < 0.8)' ...` |
| Open circuits | `jq '.agents | to_entries[] | select(.value.circuit_state == "OPEN")' ...` |
| Recent failures | `jq '.agents[].failure_history | sort_by(.timestamp) | last(3)' ...` |

### Dashboard View

Generate human-readable summary:

```markdown
## Agent Health Dashboard

**Updated**: 2026-01-19T14:30:00Z

| Agent | Invokes | Success | Rate | State |
|-------|---------|---------|------|-------|
| researcher | 15 | 14 | 93% | HEALTHY |
| system-improver | 8 | 7 | 88% | HEALTHY |
| red-team | 5 | 5 | 100% | HEALTHY |
| code-reviewer | 3 | 3 | 100% | HEALTHY |

**Alerts**:
- None

**Recent Failures**:
- [2026-01-18 10:00] system-improver: timeout
```

### Integration with Orchestrator

The orchestrator should:
1. Check agent metrics before delegation
2. Respect circuit breaker states
3. Log all invocations for tracking
4. Update metrics after completion

### Agent Interaction Logging

For multi-agent handoffs, also log to `audit/agent-interactions/`:
- Source and target agents
- Context passed
- Outcome and learnings

See `audit/agent-interactions/README.md` for structure.

## Output Format

When logging, always confirm:

```markdown
**Audit Logged**:
- Type: [SESSION|ACTION|DECISION|ASSUMPTION|FAILURE|LEARNING]
- Location: audit/[path]
- Formats: MD + JSON
```

---

## Gate 8: Session Complete Checkpoint

The final gate in the enforcement system. Creates the session completion artifact.

### Prerequisites

Before creating session-complete checkpoint, validate:

```
Required checkpoints:
  ├── session.json (Gate 0)
  ├── context-loaded.json (Gate 1)
  ├── research file exists (Gate 2) - if applicable
  ├── intent-verified.json (Gate 3) - if applicable
  ├── context-trimmed.json (Gate 4) - if applicable
  ├── plan-approved.json (Gate 5) - if applicable
  ├── task-N-complete.json (Gate 6) - all tasks
  ├── memory-updated.json
  └── verification.json (Gate 7)

If any required checkpoint missing: BLOCK session completion
```

### Session Compilation

Compile all checkpoints into session audit:

```
For each checkpoint in session:
  - Extract key data
  - Link to source checkpoint file
  - Aggregate statistics

Create:
  - audit/sessions/{session_id}.md (comprehensive)
  - audit/data/sessions/{session_id}.json (queryable)
```

### Session Complete Checkpoint

Create `.claude/checkpoints/session-complete.json`:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "completed_at": "2026-01-19T16:00:00Z",
  "duration_minutes": 240,
  "status": "complete",
  "checkpoints_validated": {
    "session": true,
    "context_loaded": true,
    "research": true,
    "intent_verified": true,
    "context_trimmed": false,
    "plan_approved": true,
    "tasks": {
      "total": 8,
      "complete": 7,
      "blocked": 1,
      "skipped": 0
    },
    "memory_updated": true,
    "verification": true
  },
  "audit_files": {
    "session_md": "audit/sessions/2026-01-19_12-00_enforcement-impl.md",
    "session_json": "audit/data/sessions/2026-01-19_12-00_enforcement-impl.json"
  },
  "statistics": {
    "actions": 45,
    "decisions": 5,
    "assumptions": 8,
    "failures": 1,
    "learnings": 3,
    "facts_extracted": 12,
    "files_modified": 15
  },
  "memory_snapshot": {
    "facts_added": 12,
    "categories_evolved": ["decisions", "project"],
    "hot_cleared": true
  },
  "handoff": null,
  "next_session_hints": []
}
```

### Validation Script

Use `.claude/scripts/validate-session-complete.sh` to verify:
- All checkpoint references are valid
- Audit files exist in both formats
- Statistics match aggregated data
- No orphaned checkpoints

### Incomplete Sessions

If session cannot complete normally (context limit, user exit, blocker):

1. Create handoff document with current state
2. Reference all existing checkpoints
3. Note what's missing for completion
4. Set `status: "incomplete"` in session-complete.json
5. Include handoff reference

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "completed_at": "2026-01-19T14:30:00Z",
  "status": "incomplete",
  "reason": "context_limit_approaching",
  "handoff": "memory/handoffs/2026-01-19_enforcement-impl.md",
  "checkpoints_validated": {
    "session": true,
    "context_loaded": true,
    "plan_approved": true,
    "tasks": { "total": 12, "complete": 6, "blocked": 0, "skipped": 0 },
    "memory_updated": false,
    "verification": false
  },
  "resume_from": "task-7"
}
```

### Enforcement Integration

Session-complete checkpoint is validated by:
- Stop hook in settings.json (warns if missing)
- session-lifecycle skill teardown protocol
- Next session bootstrap (checks for incomplete previous sessions)

---

*Every action leaves a trace. Make it useful.*
