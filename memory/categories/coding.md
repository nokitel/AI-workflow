# Coding Preferences

> Evolving summary of coding preferences and patterns for this project.

**Last Updated**: 2026-01-18
**Confidence**: Confident (90%)
**Source Facts**: fact-2026-01-18-002, fact-2026-01-18-015, fact-2026-01-18-033

## Philosophy

**Use code when you can, AI when you must.** Deterministic code for deterministic tasks — AI should only handle judgment and generation. If something can be solved with a bash script, SQL query, or typed function, prefer that over AI inference.

## Languages & Tools

*(Specific language preferences not yet recorded — to be extracted from future sessions)*

## Patterns & Style

### TODO Priority System
Adopted from HumanLayer for codebase management:
- `TODO(0)`: Critical — never merge with this
- `TODO(1)`: High — architectural or major issues
- `TODO(2)`: Medium — minor bugs, missing features
- `TODO(3)`: Low — polish, tests, documentation
- `TODO(4)`: Questions — requiring investigation
- `PERF`: Performance optimization opportunities

### Parallel Work
Git worktrees enable multiple Claude instances working in parallel on different branches without conflicts. Use for non-overlapping tasks.

## Development Environment

*(Specific environment preferences not yet recorded)*

---

*This summary evolves as facts are extracted from sessions. Last evolved from backfill-from-research.*
