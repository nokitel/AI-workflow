---
name: verify
description: Systematic verification of completed work. Use after BUILD/EXECUTE phases to verify all requirements are met through row-by-row ISC checks.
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

---

*Verification is not optional. Every requirement deserves a status.*
