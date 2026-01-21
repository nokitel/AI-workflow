# Topic Timelines

> Track the evolution of specific topics across time.

## Purpose

Topics are cross-cutting concerns that span multiple sessions. This directory:

1. Provides timeline view of topic evolution
2. Links all related decisions, actions, failures
3. Shows current state and key learnings
4. Enables historical analysis

## Structure

Each topic gets its own file: `topic-name.md`

Each entry includes:
- Timeline table (date, type, summary, reference)
- Current state
- Key decisions
- Key learnings

## When to Create a Topic

Create a topic file when:
- Multiple sessions relate to the same concept
- Decisions in one area affect another
- Pattern emerges that spans multiple files
- User explicitly requests topic tracking

## Common Topics

| Topic | Description |
|-------|-------------|
| `authentication.md` | All auth-related activity |
| `database.md` | Schema, queries, migrations |
| `api.md` | Endpoints, versioning, contracts |
| `testing.md` | Test strategy, coverage, tools |
| `performance.md` | Optimizations, benchmarks |

## Updating Topics

When logging activity related to a topic:
1. Add entry to topic timeline table
2. Update "Current State" if changed
3. Link to full entry in appropriate registry

---

*Topics connect the dots. Use them to see the big picture.*
