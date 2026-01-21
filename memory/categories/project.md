# Project Context

> Evolving summary of current project state and key patterns.

**Last Updated**: 2026-01-18
**Confidence**: Certain (95%)
**Source Facts**: fact-2026-01-18-001 through fact-2026-01-18-034

## Current Project

**Name**: AI Workflow System
**Purpose**: Meta-system for AI-assisted development that researches, plans, executes, and learns. Self-improving through pattern extraction and skill creation.

## Core Architecture Principles

### System Over Model
System architecture matters more than model choice — good scaffolding makes any model better. The right context, clear instructions, and good examples enable even smaller models to outperform larger ones on many tasks.

### 7-Phase Workflow
Adopted from PAI's Algorithm:
```
OBSERVE → THINK → PLAN → BUILD → EXECUTE → VERIFY → LEARN
```
Verification is essential, not optional. Every phase produces artifacts that feed the next.

### Hierarchical Structure
Skills → Commands → Agents hierarchy:
- **Skills**: Domain expertise, loaded on invoke
- **Commands**: Nested in skills where they belong
- **Agents**: Standalone, invoke skills as needed

### Progressive Disclosure
Load information in layers to preserve context:
1. Name + description (always loaded)
2. SKILL.md (loaded on invoke)
3. Referenced files (on-demand)
4. Scripts (executed, not loaded — only output enters context)

## Key Patterns

### Memory Architecture
Three-temperature memory system:
- **Hot**: Current session (cleared at start)
- **Warm**: Days/weeks (phase-based learnings, evolving summaries)
- **Cold**: Permanent (validated insights, archive)

Memory is infrastructure, not a feature. Evolving summaries (rewrite, don't append), tiered retrieval (summaries first), and time-decay scoring for relevance.

### Requirements Tracking (ISC)
Ideal State Criteria with source attribution:
- **EXPLICIT**: User stated directly
- **INFERRED**: Derived from context
- **IMPLICIT**: Best practices require it

Track every requirement, verify row-by-row.

### Effort Classification
Scales capabilities to task complexity:
TRIVIAL → QUICK → STANDARD → THOROUGH → DETERMINED

Higher levels unlock more research, parallel agents, and adversarial review.

### Quality Evaluation
Five dimensions:
1. **Correctness**: Does it work?
2. **Completeness**: Covers all requirements?
3. **Consistency**: Follows established patterns?
4. **Clarity**: Is it understandable?
5. **Economy**: Not over-engineered?

## Recent Focus Areas

1. **Enforcement Implementation** (2026-01-18)
   - Session lifecycle enforcement (bootstrap/teardown protocols)
   - Fact extraction automation
   - Memory population from research findings

2. **Traceability System** (2026-01-18)
   - Full audit logging with dual MD+JSON format
   - Provenance tracking on all skills
   - Assumption and failure registries

3. **Context Engineering** (2026-01-18)
   - Evolving summaries (rewrite, not append)
   - Tiered retrieval (summaries first)
   - Memory decay and reflection patterns

## Infrastructure Patterns

- **Dual format logging**: Markdown (human-readable) + JSON (machine-queryable)
- **Provenance standard**: Every skill includes source, decision ref, update history
- **Codemap pattern**: Auto-generate navigation maps to reduce context burn
- **Hook system**: Event-driven automation at lifecycle points
- **Parallel research**: Breadth first (parallel agents), then synthesis (sequential)

---

*This summary evolves as facts are extracted from sessions. Last evolved 2026-01-18 from backfill-from-research.*
