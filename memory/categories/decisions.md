# Key Decisions Summary

> Evolving summary of significant decisions made in this project.

**Last Updated**: 2026-01-18
**Confidence**: Certain (95%)
**Source Facts**: fact-2026-01-18-035

## Architecture Decisions

| Decision | Choice | Rationale | Source |
|----------|--------|-----------|--------|
| Skill format | Anthropic official | Emerging standard, Claude Code compatible | PAI research |
| Workflow | 7-phase Algorithm | Comprehensive with verification, prevents context overflow | PAI research |
| Memory | Three-temperature | Balances session vs. persistent vs. permanent | PAI + context engineering research |
| Audit | Always-on, dual format | Maximum traceability (MD + JSON) | User requirement |
| Summaries | Evolving (rewrite) | Prevents bloat, maintains coherence | Context engineering research |
| Retrieval | Tiered (summaries first) | Saves tokens, progressive disclosure | ADK + rohit4verse research |

## Recent Decisions

### Session Lifecycle Enforcement (2026-01-18)
- **Problem**: Rules documented but not enforced — system relied on remembering to follow them
- **Decision**: Create mandatory session-lifecycle skill with bootstrap/teardown protocols
- **Rationale**: Design without enforcement is just documentation
- **Impact**: Every session now requires explicit bootstrap and teardown
- **Source**: User feedback during this session

### Traceability Design (2026-01-18)
- **Granularity**: Every file edit logged
- **Format**: Both Markdown (human) and JSON (machine)
- **Automation**: Always automatic, not optional
- **Full record**: `audit/decisions/2026-01-18_traceability-design.md`

### Memory Enhancement (2026-01-18)
- **Scope**: Full memory system with fact extraction
- **Structure**: JSON facts + Markdown summaries hybrid
- **Automation**: Session-end extraction + reflection patterns
- **Evolution**: Summaries rewritten, not appended

### Backfill From Research (2026-01-18)
- **Decision**: Extract 35 facts from 7 existing research findings
- **Rationale**: Memory system existed but was empty — research findings had value not captured
- **Impact**: facts.json now populated, category summaries evolved

## Pending Decisions

- MCP integration approach and which servers to enable
- Plugin evaluation (mgrep, hookify, LSP plugins)
- Whether to implement full background reflection job

---

*This summary evolves as decisions are made and recorded. Last evolved 2026-01-18.*
