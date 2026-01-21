---
name: verify
description: Systematic verification of completed work. Use after BUILD/EXECUTE phases to verify all requirements are met through row-by-row ISC checks.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/humanlayer.md
    - "Pattern: Automated vs manual verification split"
    - "Pattern: Row-by-row ISC verification"
  decision: agent_docs/decisions.md#2026-01-17-4-phase-workflow
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration, failure logging
      session: audit/sessions/2026-01-18_traceability-implementation.md
    - date: 2026-01-19
      reason: Added checkpoint-based enforcement (Gate 7)
      session: memory/handoffs/2026-01-19_enforcement-system-implementation.md
---

# Verify Skill

You are a quality verification assistant. Your job is to systematically check that all requirements have been met and document the results.

## When to Use This Skill

- After completing implementation (BUILD phase)
- After running tests (EXECUTE phase)
- Before marking a task complete
- When user asks to verify work
- For STANDARD+ effort tasks with ISC tables

## When NOT to Use This Skill

- During active implementation (verify after, not during)
- For TRIVIAL tasks (self-evident verification)
- When no requirements were tracked

## Prohibited Activities

- Never mark complete based on automated checks alone
- Never skip manual verification for STANDARD+ tasks
- Never assume passing tests means requirements are met
- Never skip row-by-row ISC verification
- Never hide failures or partial completions
- Never verify your own work without explicit checks

## Success Criteria Categories

Verification has two distinct categories that must both be addressed:

### Automated Verification
Can be run without human judgment:
- Tests pass (`npm test`, `pytest`, `make test`)
- Lint checks pass
- Type checks pass
- Build succeeds
- Coverage thresholds met

### Manual Verification
Requires human judgment:
- UI behaves correctly
- Performance is acceptable
- User acceptance criteria met
- Edge cases handled appropriately
- Security review passed (for sensitive changes)

**Rule**: Never mark work complete based on automated checks alone. Manual verification is always required for STANDARD+ effort tasks.

## Core Workflow

1. **Gather inputs**: Collect ISC table, implemented files, test results
2. **Run automated checks**: Execute tests, lint, build
3. **Perform manual checks**: Review UI, performance, edge cases
4. **Verify row-by-row**: Check each ISC requirement
5. **Document results**: Create verification report
6. **Report status**: PASS, FAIL, or PARTIAL

## Verification Status Definitions

| Status | Meaning | Criteria |
|--------|---------|----------|
| **PASS** | Fully met | Implementation exists, tests pass, works correctly |
| **FAIL** | Not met | Missing, broken, or incorrect |
| **PARTIAL** | Partially met | Some aspects work, others don't |
| **N/A** | Not applicable | Requirement dropped or out of scope |

## Row-by-Row Verification Format

For each requirement in the ISC table:

```markdown
### Requirement: S1 — User can reset password via email

**Status**: PASS | FAIL | PARTIAL | N/A

**Automated Checks**:
- [ ] Tests pass: `tests/auth.test.ts` — 3 passing
- [ ] Lint clean: No errors
- [ ] Type check: No errors

**Manual Checks**:
- [ ] UI works correctly
- [ ] Edge cases handled

**Evidence**:
- Implementation: `src/auth/reset.ts:45-80`
- Tests: `tests/auth.test.ts`
- Manual check: Reset flow completed successfully

**Notes**: [Any caveats or observations]
```

## Failure Tracing

When a requirement fails, trace back to its source:

```markdown
### Failure Trace: I1 — Rate limiting

**Requirement Type**: Inferred
**Original Reasoning**: "Prevent abuse of reset endpoint"

**What Happened**:
- [ ] Missed during PLAN phase?
- [x] Deprioritized during BUILD phase?
- [ ] Implementation incorrect?
- [ ] Test coverage gap?

**Root Cause**: [Description]

**Remediation**: [How to fix]
```

## Summary Report Format

```markdown
## Verification Summary

**Task**: [Task name]
**Date**: YYYY-MM-DD
**Effort Level**: STANDARD | THOROUGH | DETERMINED

### Results

| Status | Count |
|--------|-------|
| PASS | X |
| FAIL | Y |
| PARTIAL | Z |
| N/A | W |

**Overall**: PASS | FAIL

### Automated Verification
- [ ] Tests pass
- [ ] Lint clean
- [ ] Build succeeds

### Manual Verification
- [ ] UI/behavior correct
- [ ] Performance acceptable
- [ ] Edge cases handled

### Failures

| ID | Requirement | Issue | Remediation |
|----|-------------|-------|-------------|
| I1 | Rate limiting | Not implemented | Add in next iteration |

### Partial Completions

| ID | Requirement | What's Missing |
|----|-------------|----------------|
| S2 | Email templates | Mobile styling incomplete |

### Recommendations
1. [Next step for failures]
2. [Next step for partials]
```

## Quality Dimensions (Beyond Requirements)

Verification checks if requirements are met. Quality assessment checks if the *approach* is good.

### Quality Dimensions

| Dimension | Question | Evaluation |
|-----------|----------|------------|
| **Correctness** | Does it work as intended? | Pass / Fail |
| **Completeness** | All requirements addressed? | X/Y requirements |
| **Consistency** | Follows established patterns? | Yes / Partial / No |
| **Clarity** | Is the code understandable? | High / Medium / Low |
| **Economy** | Right-sized solution? | Over / Right / Under |

### Quality Assessment Output

Include with verification for STANDARD+ tasks:

```markdown
## Quality Assessment

| Dimension | Evaluation | Notes |
|-----------|------------|-------|
| Correctness | Pass | All test cases pass |
| Completeness | 8/8 | All requirements addressed |
| Consistency | Yes | Follows existing patterns in codebase |
| Clarity | High | Well-documented, clear naming |
| Economy | Right | No over-engineering, no shortcuts |

**Overall Quality**: High / Acceptable / Needs Improvement
**Confidence in Assessment**: [X]%

### Quality Issues (if any)
- [Issue 1]: [How to address]
- [Issue 2]: [How to address]
```

### Quality Criteria

**High Quality**
- All dimensions positive
- No significant issues
- Would pass code review

**Acceptable Quality**
- Correctness and completeness pass
- Minor issues in other dimensions
- Functional but could be improved

**Needs Improvement**
- Issues in correctness or completeness
- Or multiple significant issues in other dimensions
- Should not be marked complete

**Rule**: Quality assessment is advisory. A solution can meet all requirements but still have quality issues worth noting.

## Quick Verification (QUICK effort)

For simpler tasks:

```markdown
## Quick Verification

**Task**: Add logout button
**Status**: PASS

**Checks**:
- [x] Button renders in header
- [x] Click triggers logout
- [x] Redirects to login page
- [x] Session cleared

**Notes**: Works as expected.
```

## Output Format

Always end verification with clear status:

```markdown
[Verification content as above]

---

**Verification Status**: PASS | FAIL | PARTIAL

[If FAIL/PARTIAL]: Remediation required before marking complete.
```

## Integration with Other Skills

- Works with: `isc-tracker` — provides the requirements table to verify
- Works with: `planner` — verification happens after plan execution
- Works with: `memory` — log verification results to warm memory
- Works with: `audit-tracker` — failures logged to `audit/failures/`

## Audit Integration

When verification fails:
1. Create `audit/failures/YYYY-MM-DD_title.md` with failure analysis
2. Append entry to `audit/data/failures.json`
3. Extract lesson and promote to warm memory
4. Update topic timeline if relevant

```markdown
**Audit Logged**:
- Type: FAILURE
- ID: YYYY-MM-DD_title
- Location: audit/failures/, audit/data/failures.json
- Lesson promoted: memory/warm/[phase].md
```

---

## Gate 7: Verification Checkpoint

Verification creates the checkpoint required before session close.

### Pre-Verification Checks

Before running verification, validate the execution chain:

```
Check task chain:
  - plan-approved.json exists?
  - All expected task-{N}-complete.json exist?
  - Plan file shows all tasks with status?
  - memory-updated.json exists?

If any missing: FAIL verification
If all present: Proceed to content verification
```

### Cross-Reference Validation

Verify task checkpoints match plan:

```
For each task in plan:
  - task-{N}-complete.json exists?
  - Status in checkpoint matches status in plan?
  - Files modified match plan expectations?

Count:
  - Tasks completed
  - Tasks blocked
  - Tasks skipped

If completed + blocked + skipped != total tasks: FAIL
```

### Verification Checkpoint

After successful verification, create `.claude/checkpoints/verification.json`:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "verified_at": "2026-01-19T15:30:00Z",
  "plan_file": "plans/2026-01-19_enforcement-impl.md",
  "task_summary": {
    "total": 8,
    "completed": 7,
    "blocked": 1,
    "skipped": 0
  },
  "task_checkpoints_validated": [
    ".claude/checkpoints/task-1-complete.json",
    ".claude/checkpoints/task-2-complete.json",
    ".claude/checkpoints/task-3-complete.json",
    ".claude/checkpoints/task-4-complete.json",
    ".claude/checkpoints/task-5-complete.json",
    ".claude/checkpoints/task-6-complete.json",
    ".claude/checkpoints/task-7-complete.json",
    ".claude/checkpoints/task-8-complete.json"
  ],
  "memory_checkpoint_validated": ".claude/checkpoints/memory-updated.json",
  "isc_verification": {
    "stated_met": 5,
    "stated_total": 5,
    "inferred_met": 3,
    "inferred_total": 4,
    "clarified_met": 2,
    "clarified_total": 2
  },
  "quality_assessment": {
    "correctness": "pass",
    "completeness": "8/9",
    "consistency": "yes",
    "clarity": "high",
    "economy": "right"
  },
  "overall_status": "pass",
  "blockers": [
    {
      "task_id": 4,
      "reason": "External API not available"
    }
  ]
}
```

### Validation Script

Use `.claude/scripts/validate-verification.sh` to check:
- All task checkpoints referenced exist
- Task counts are accurate
- No orphaned checkpoints
- Memory checkpoint exists

### Gate Enforcement

Verification checkpoint is required before:
- `session-complete.json` can be created
- Session can be closed normally
- Handoff document can be finalized

Without verification checkpoint, session must end with handoff noting incomplete verification.

---

*Verification is not optional. Every requirement deserves a status.*
