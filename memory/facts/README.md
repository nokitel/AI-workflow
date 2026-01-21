# Extracted Facts

> Atomic facts extracted from sessions, stored as JSON for querying.

## Purpose

This directory contains machine-readable facts extracted from sessions. Each fact is:
- Atomic (single piece of information)
- Timestamped (when it was learned)
- Sourced (which session it came from)
- Categorized (what topic it relates to)
- Tracked (access count, last accessed)

## Schema

```json
{
  "id": "fact-2026-01-18-001",
  "content": "User prefers TypeScript over JavaScript",
  "category": "coding-preferences",
  "confidence": 0.95,
  "source": {
    "session": "audit/sessions/2026-01-18_task.md",
    "extracted_at": "2026-01-18T15:30:00Z"
  },
  "status": "active",
  "access": {
    "count": 5,
    "last_accessed": "2026-01-18T16:00:00Z"
  },
  "supersedes": null,
  "superseded_by": null
}
```

## Status Values

| Status | Meaning |
|--------|---------|
| `active` | Current, valid fact |
| `superseded` | Replaced by newer fact |
| `archived` | Old, rarely accessed, moved to cold |

## Conflict Resolution

When a new fact contradicts an existing fact:
1. Mark old fact as `superseded`
2. Set `superseded_by` to new fact ID
3. Set new fact's `supersedes` to old fact ID
4. Both facts preserved for audit trail

## Decay Rules

| Condition | Action |
|-----------|--------|
| Not accessed in 90 days | Archive to cold |
| Superseded | Keep for 30 days, then archive |
| Access count > 10 | Promote (higher retrieval priority) |

---

*Facts are the atoms of memory. Categories are the molecules.*
