# Failure Registry

> Track what went wrong and the lessons learned.

## Purpose

Failures are valuable learning opportunities. This registry:

1. Documents what failed and why
2. Captures root cause analysis
3. Extracts patterns to avoid
4. Prevents repeating mistakes

## Structure

Each failure gets its own file: `YYYY-MM-DD_short-description.md`

Each entry includes:
- What failed (observable behavior)
- What happened (sequence of events)
- Root cause (why it failed)
- Resolution (how we fixed it)
- Lesson learned (pattern to remember)
- Prevention (how to avoid in future)

## Severity Levels

| Level | Meaning | Action |
|-------|---------|--------|
| `Critical` | Broke production or lost data | Immediate fix, postmortem |
| `High` | Major feature broken | Fix before release |
| `Medium` | Feature partially broken | Fix in current cycle |
| `Low` | Minor issue, workaround exists | Fix when convenient |

## Querying

For machine queries, see `audit/data/failures.json`

## Learning Promotion

Significant lessons should be promoted:
1. Extract pattern from failure
2. Add to `memory/warm/[phase].md`
3. If validated 3+ times, promote to `memory/cold/archive.md`
4. Consider creating skill rule if pattern is common

## Related

- Verify Skill: Verification failures logged here
- Memory: Lessons promote to warm/cold memory
- ISC Tracker: Wrong assumptions become failures

---

*Failure is feedback. Capture and learn from it.*
