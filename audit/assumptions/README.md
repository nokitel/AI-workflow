# Assumption Registry

> Track all assumptions made during work with their outcomes.

## Purpose

Assumptions are beliefs we hold that haven't been explicitly verified. This registry:

1. Makes implicit assumptions explicit
2. Tracks whether assumptions proved correct
3. Extracts lessons from incorrect assumptions
4. Prevents repeating false assumptions

## Structure

Assumptions are organized by month: `YYYY-MM.md`

Each entry includes:
- Statement of assumption
- Confidence level and basis
- Status (pending → validated/invalidated)
- Outcome and lesson learned

## Status Values

| Status | Meaning |
|--------|---------|
| `pending` | Not yet validated |
| `validated-user` | User confirmed assumption |
| `validated-impl` | Implementation proved correct |
| `invalidated-user` | User rejected assumption |
| `invalidated-impl` | Implementation proved wrong |

## Querying

For machine queries, see `audit/data/assumptions.json`

## Related

- ISC Tracker: Assumptions become "I" (Inferred) items
- Failure Registry: Wrong assumptions may create failures
- Memory: Lessons from assumptions promote to warm memory

---

*Assumptions are hypotheses. Track and verify them.*
