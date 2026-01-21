# Agent Interactions (Episodic Memory)

> Track cross-agent interaction history to learn from handoff patterns and improve coordination.

## Purpose

This directory captures the "episodic memory" of multi-agent workflows:
- How agents pass work to each other
- What context enables successful handoffs
- Which patterns lead to failures
- Learnings about agent pair dynamics

## Structure

### Interaction Log Format

Each interaction is logged in both Markdown and JSON formats.

**Markdown** (`YYYY-MM-DD_source-to-target.md`):

```markdown
# Agent Interaction: researcher → system-improver

**ID**: 2026-01-19_researcher-to-improver-01
**Timestamp**: 2026-01-19T14:30:00Z
**Session**: 2026-01-19_14-00_multi-agent-workflow

## Context

Why this handoff occurred.

## Handoff Details

| Field | Value |
|-------|-------|
| Source Agent | researcher |
| Target Agent | system-improver |
| Handoff Type | research_complete |
| Validation | PASS |

## Context Passed

- File: research/findings/auth-patterns.md
- Key insights: [list]
- Explicit instructions: [what target should do]

## Outcome

**Status**: success | partial | failed
**Duration**: ~15 minutes
**Target Output Quality**: high | medium | low

## Learnings

- What worked well
- What could improve
- Pattern to remember

## Related

- Session: audit/sessions/2026-01-19_14-00.md
- Decision: audit/decisions/2026-01-19_handoff-format.md
```

**JSON** (append to `audit/data/agent-interactions.json`):

```json
{
  "id": "2026-01-19_researcher-to-improver-01",
  "timestamp": "2026-01-19T14:30:00Z",
  "session_id": "2026-01-19_14-00_multi-agent-workflow",
  "from_agent": "researcher",
  "to_agent": "system-improver",
  "handoff_type": "research_complete",
  "context_passed": {
    "files": ["research/findings/auth-patterns.md"],
    "key_insights": ["Pattern A is preferred", "Avoid approach B"],
    "instructions": "Implement findings in auth module"
  },
  "validation": {
    "passed": true,
    "checks": {
      "non_empty": true,
      "not_error": true,
      "has_structure": true,
      "actionable": true
    }
  },
  "outcome": {
    "status": "success",
    "duration_minutes": 15,
    "output_quality": "high"
  },
  "learnings": [
    "Improver needs explicit file paths, not summaries",
    "Breaking into smaller tasks improved quality"
  ]
}
```

## Handoff Types

| Type | From | To | Purpose |
|------|------|-----|---------|
| `research_complete` | researcher | system-improver | Research done, ready for implementation |
| `review_request` | system-improver | code-reviewer | Implementation done, needs review |
| `security_review` | code-reviewer | security-reviewer | Code approved, security check needed |
| `test_request` | system-improver | e2e-runner | Implementation done, run tests |
| `challenge_plan` | orchestrator | red-team | Plan ready, needs adversarial review |
| `cleanup_request` | system-improver | refactor-cleaner | Feature done, cleanup needed |
| `doc_sync` | system-improver | doc-updater | Code changed, docs need update |
| `error_escalate` | any | build-error-resolver | Build/compile failure |

## Query Patterns

### Find all interactions for an agent pair

```bash
grep -l "researcher.*improver" audit/agent-interactions/*.md
```

### Query by outcome

```bash
jq 'select(.outcome.status == "failed")' audit/data/agent-interactions.json
```

### Find learnings by pattern

```bash
jq '.learnings[]' audit/data/agent-interactions.json | grep -i "file path"
```

## Integration with Other Systems

### Audit Tracker

Agent interactions are a specialized form of audit entry:
- Referenced in session logs
- Linked to decision entries when handoff involved choices
- Failure interactions logged in audit/failures/

### Memory System

Learnings from interactions can be promoted:
- **Warm memory**: Immediate session-relevant patterns
- **Cold memory**: Validated patterns after multiple successes

### Orchestrator

Orchestrator uses interaction history to:
- Choose better agents for tasks
- Improve handoff context based on past learnings
- Detect problematic agent pairs

## Metrics Derived

From interaction logs, we can calculate:

| Metric | Query |
|--------|-------|
| Agent pair success rate | Group by (from, to), calculate success % |
| Average handoff duration | Average of duration_minutes by type |
| Common failure patterns | Group learnings from failed interactions |
| Most effective context | Analyze context_passed for successful handoffs |

## Maintenance

### Weekly

- Review failed interactions for patterns
- Promote recurring learnings to cold memory
- Clean up interactions older than 90 days

### After Major Workflow

- Summarize all interactions in session audit
- Extract generalizable learnings
- Update agent documentation if needed

---

*Every handoff is a learning opportunity. Capture the pattern.*
