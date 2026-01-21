# Category Summaries

> High-level summaries that evolve as new facts are learned.

## Purpose

Categories are **evolving summaries** of related facts. Unlike raw fact storage:
- They are **rewritten**, not appended
- They resolve **contradictions** by keeping only current truth
- They provide **efficient context** (load summary, not all facts)

## Available Categories

| Category | File | Description |
|----------|------|-------------|
| `coding-preferences` | `coding.md` | Languages, tools, patterns |
| `communication` | `communication.md` | How user prefers to interact |
| `project-context` | `project.md` | Current project details |
| `decisions` | `decisions.md` | Key decisions made |
| `constraints` | `constraints.md` | Limitations and rules |

## Evolving Summaries

When new facts are extracted:

1. Load existing category summary
2. LLM rewrites summary incorporating new facts
3. Contradictions are resolved (new wins over old)
4. Save updated summary

**Key principle**: Summaries are coherent narratives, not lists.

### Example Evolution

**Before** (coding.md):
```markdown
## Coding Preferences

User prefers Python for scripting tasks.
```

**New fact extracted**: "User says they switched to Rust"

**After** (coding.md):
```markdown
## Coding Preferences

User prefers Rust for scripting tasks.
Previously used Python but switched in January 2026.
```

The old preference isn't deleted — it's contextualized.

## Tiered Retrieval

When loading context:

1. **First**: Load relevant category summaries only
2. **Check**: Is this enough for the task?
3. **If yes**: Stop (save tokens!)
4. **If no**: Drill down to `facts/facts.json`

---

*Summaries compress knowledge. Facts provide precision.*
