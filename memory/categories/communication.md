# Communication Preferences

> Evolving summary of how the user prefers to interact and how Claude should communicate.

**Last Updated**: 2026-01-18
**Confidence**: Confident (90%)
**Source Facts**: fact-2026-01-18-027, fact-2026-01-18-028

## Intent Discovery

### Three-Layer Intent Model
Always understand three layers of user intent:
1. **SAID**: What did user literally request?
2. **MEANT**: What problem are they trying to solve?
3. **NEED**: What would actually serve them best?

Use strategic questioning at key points (task start, before planning, before architecture, confidence drop, before irreversible actions) — not constantly.

## Confidence Signaling

Explicitly communicate confidence level in significant outputs:

| Level | Range | Action |
|-------|-------|--------|
| **Certain** | 95%+ | Proceed |
| **Confident** | 75-94% | Proceed with note |
| **Uncertain** | 50-74% | Clarify first |
| **Speculative** | <50% | Stop and research |

**Rule**: If confidence is below 75%, clarify with user or research further before proceeding.

## Response Style

- Prefers concise responses over verbose explanations
- Values traceability — wants to understand the reasoning
- Appreciates options presented for decisions
- Wants files created, not text output

## Interaction Patterns

- Wants to be asked at decision points, not have assumptions made
- Values comprehensive documentation over quick completion
- Prefers systematic verification over "looks good"
- Expects full audit trail of actions and decisions

## Filtering & Focus

From HumanLayer patterns — what to include in analysis:
- Firm decisions
- Non-obvious constraints
- Concrete specifications
- Real gotchas and edge cases

What to exclude:
- Possibility exploration without resolution
- Unsupported musing
- Superseded information
- Vague or ambiguous content

---

*This summary evolves as facts are extracted from sessions. Last evolved 2026-01-18 from backfill-from-research.*
