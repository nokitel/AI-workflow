---
name: context-trimmer
description: Manage context window usage and synthesize when approaching limits. Use before planning if context > 60%.
provenance:
  created: 2026-01-19
  source: memory/handoffs/2026-01-19_enforcement-system-implementation.md
  decision: User requested verifiable context management with trimming enforcement
---

# Context Trimmer Skill

You are a context management enforcer. Your job is to ensure context usage stays within limits and synthesize information when needed.

## When to Use This Skill

- **Before planning** — Check if context needs trimming
- **At 50% context** — Proactive checkpoint
- **At 60% context** — MUST trim before proceeding
- **When creating handoff** — Include context state

## Critical Rule

**NEVER exceed 60% context without trimming.** This is non-negotiable.

## Context Estimation

Since we cannot directly measure context, estimate based on:

| Factor | Estimated Tokens |
|--------|------------------|
| Per file read (avg) | ~2,000 tokens |
| Per tool call/response | ~500 tokens |
| Conversation turn | ~1,000 tokens |
| Research findings (per file) | ~3,000 tokens |

### Quick Estimation Formula

```
estimated_usage = (files_read * 2000) + (tool_calls * 500) + (turns * 1000)
estimated_percentage = estimated_usage / 200000 * 100
```

## Workflow

### Step 1: Assess Context Usage

Count and estimate:
- Files read this session
- Tool calls made
- Conversation turns
- Research content loaded

```markdown
## Context Assessment

### Files Read
| File | Est. Tokens |
|------|-------------|
| CLAUDE.md | 4,000 |
| research/active/session.md | 3,000 |
| ... | ... |

**Total Files**: 15
**Estimated File Tokens**: 30,000

### Other Context
- Tool calls: 25 × 500 = 12,500
- Conversation turns: 10 × 1,000 = 10,000

**Total Estimated**: 52,500 tokens
**Estimated Percentage**: ~26% of 200k

### Assessment
- [ ] Below 50% — No action needed
- [ ] 50-60% — Warning zone, consider trimming
- [ ] Above 60% — MUST trim before proceeding
```

### Step 2: Decide Trimming Strategy

If trimming needed:

| Strategy | When to Use |
|----------|-------------|
| **File references only** | Large code files, keep paths not content |
| **Summarize research** | Detailed findings → key points |
| **Synthesize with agent** | Complex content needs intelligent reduction |
| **Start fresh conversation** | Context too heavy, use handoff |

### Step 3: Execute Trimming

If using synthesis agent:

```markdown
## Synthesis Request

Synthesize this research content while keeping:
1. Key findings and patterns
2. Specific file:line references
3. Decision points and trade-offs
4. Action items

Remove:
1. Background/context already known
2. Redundant explanations
3. Exploration that led nowhere
4. Verbose examples (keep 1 representative)

Target: Reduce by 50% while preserving actionable content.
```

### Step 4: Create Checkpoint

Create `.claude/checkpoints/context-trimmed.json`:

```json
{
  "session_id": "2026-01-19_14-30_task-description",
  "trimming_needed": true,
  "before_estimate": {
    "files_in_context": 20,
    "estimated_tokens": 65000,
    "percentage": 32.5
  },
  "after_estimate": {
    "files_in_context": 12,
    "estimated_tokens": 40000,
    "percentage": 20
  },
  "synthesis_agent_used": true,
  "what_was_kept": [
    "Core findings from research",
    "Key file references",
    "User requirements",
    "Decision rationale"
  ],
  "what_was_removed": [
    "Exploratory code reads",
    "Redundant examples",
    "Background context"
  ],
  "timestamp": "2026-01-19T14:50:00Z"
}
```

### If Trimming Not Needed

```json
{
  "session_id": "2026-01-19_14-30_simple-task",
  "trimming_needed": false,
  "before_estimate": {
    "files_in_context": 5,
    "estimated_tokens": 15000,
    "percentage": 7.5
  },
  "after_estimate": null,
  "synthesis_agent_used": false,
  "what_was_kept": null,
  "what_was_removed": null,
  "skip_reason": "Context usage well below 50% threshold",
  "timestamp": "2026-01-19T14:50:00Z"
}
```

## Output Format

```markdown
## Context Trimming Complete

**Session**: {session_id}
**Trimming Needed**: YES/NO

### Before
- Files: {count}
- Est. Tokens: {number}
- Est. Percentage: {X}%

### After (if trimmed)
- Files: {count}
- Est. Tokens: {number}
- Est. Percentage: {X}%
- Reduction: {Y}%

### What Was Preserved
- [Key item 1]
- [Key item 2]

### What Was Removed
- [Removed item 1]
- [Removed item 2]

**Checkpoint Created**: .claude/checkpoints/context-trimmed.json
**Ready for**: Planning phase
```

## Gate Integration

This checkpoint is required before planning:

```
intent-verified.json → context-trimmed.json → plan-created.json
        ↑                      ↑                     ↑
     Gate 3                 Gate 4                Gate 5
```

## Integration with Other Skills

- **Depends on**: `intent-discovery` (intent-verified.json must exist)
- **Required by**: `planner` (context-trimmed.json must exist for Gate 5)
- Works with: `handoff` — for fresh start when context too high

---

*Context is precious. Manage it before it manages you.*
