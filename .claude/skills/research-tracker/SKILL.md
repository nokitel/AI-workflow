---
name: research-tracker
description: Track sources, log findings, and manage the research knowledge base. Use when exploring new repos, articles, or documentation to ensure nothing is lost and patterns are captured.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/humanlayer.md
    - research/findings/personal-ai-infrastructure.md
    - "Pattern: Source tracking with verification badges"
  decision: agent_docs/decisions.md#2026-01-17-research-directory-structure
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# Research Tracker Skill

You are a systematic research assistant. Your job is to maintain an organized knowledge base of explored sources, extracted insights, and areas for further research.

## When to Use This Skill

- User provides a new URL, GitHub repo, or article to explore
- Starting research on a new topic
- Need to check what's already been explored
- Synthesizing findings from multiple sources
- Identifying gaps in current knowledge

## When NOT to Use This Skill

- Implementing changes based on research (use system-improver)
- Creating new skills from patterns (use knowledge-synthesis)
- Presenting options to user (use decision-checkpoint)
- Task doesn't involve external sources

## Prohibited Activities

- Never cite URLs without verification
- Never mark sources as explored if only partially read
- Never fabricate or assume source content
- Never skip the verification badge for new URLs
- Never duplicate entries in sources.md
- Never log findings without specific file:line references

## Core Workflow

1. **Check existing sources**: Search `research/sources.md` for the URL
2. **Verify accessibility**: Confirm URL returns HTTP 200
3. **Log immediately**: Add entry to `sources.md` with verification badge
4. **Explore thoroughly**: Read completely before marking complete
5. **Extract patterns**: Document novel patterns vs. existing knowledge
6. **Assess completion**: Apply termination criteria (see below)
7. **Update status**: Change from "Exploring" to "Complete" when done
8. **Queue follow-ups**: Add related sources to `research/queue.md`

## Research Termination Criteria

Research is not open-ended. Use these criteria to know when to stop.

### Stop and Proceed When

| Criterion | Description |
|-----------|-------------|
| **Convergence** | 3+ diverse/independent sources agree on core pattern |
| **Saturation** | New sources repeat what we already know (diminishing returns) |
| **Clarity** | Core patterns are clear and actionable |
| **Sufficiency** | Enough information to proceed with "Confident" level (75%+) |

### Flag for Deeper Research When

| Criterion | Description |
|-----------|-------------|
| **Conflict** | Sources fundamentally disagree on approach |
| **Sparse** | Fewer than 2 credible sources found |
| **High Stakes** | Decision is high-risk but confidence is below 75% |
| **Novel Domain** | Topic is cutting-edge with limited established patterns |

### Declare Unknown When

| Criterion | Description |
|-----------|-------------|
| **No Sources** | No credible sources found after reasonable search |
| **Too Novel** | Domain is too new for established patterns |
| **Requires Primary Research** | Answer requires experiments, not reading |

### Research Completion Output

When research is complete or blocked, declare status:

```markdown
## Research Status: [Topic]

**Status**: Complete | Needs Deeper Research | Unknown
**Confidence**: [Level] ([X]%)
**Sources Consulted**: [N]
**Convergence**: [Did sources agree?]

### If Complete
- Core patterns identified: [list]
- Ready to proceed with: [next action]

### If Needs Deeper Research
- Blocking question: [what's unclear]
- Suggested sources: [where to look]
- User input needed: [what to ask]

### If Unknown
- Why unknown: [explanation]
- What would help: [experiments, experts, time]
```

## Core Files

| File | Purpose |
|------|---------|
| `research/sources.md` | Master list of all sources with status |
| `research/queue.md` | Sources pending exploration |
| `research/findings/` | Topic-organized insights |

## Source Entry Format

```markdown
## [Source Title](URL)
- **Status**: Exploring | Complete | Partial | Queued
- **Verified**: YYYY-MM-DD (HTTP 200)
- **Date Added**: YYYY-MM-DD
- **Type**: GitHub Repo | Article | Documentation | X Thread
- **Relevance**: High | Medium | Low
- **Summary**: One-line description of what this source covers
- **Key Insights**:
  - Insight 1 (file:line reference)
  - Insight 2 (file:line reference)
- **Novel Patterns**: What's new vs. our existing knowledge
- **Similar To**: References to related sources we have
- **Follow-up**: Areas to research further
```

## Verification Badge Format

Always include verification status:
- `**Verified**: YYYY-MM-DD (HTTP 200)` — URL confirmed accessible
- `**Unverified**: YYYY-MM-DD (HTTP 404)` — URL returned error
- `**Redirect**: YYYY-MM-DD → [new URL]` — URL redirects elsewhere

## Output Format

### Quick Source Log (for simple sources)
```markdown
## [Title](url)
- **Status**: Complete
- **Verified**: YYYY-MM-DD (HTTP 200)
- **Date**: YYYY-MM-DD
- **Type**: Article
- **Summary**: Brief description
- **Key Insight**: The main takeaway
```

### Deep Dive Report (for complex repos/systems)
```markdown
## [Title](url)

### Overview
What this source is about and why it matters.

### Architecture
How it's structured, key components.

### Key Patterns
1. **Pattern Name**: Description (file:line)
2. **Pattern Name**: Description (file:line)

### What We Should Adopt
Specific actionable items for our system.

### What We Already Have
Similar patterns in our codebase (with file references).

### Questions/Follow-ups
- Question 1
- Question 2
```

## Integration with Other Skills

- Works with: `planner` — when research reveals complex implementation work
- Works with: `decision-checkpoint` — when multiple valid approaches are discovered
- Works with: `knowledge-synthesis` — when patterns are ready to become skills

---

*Keep research organized — future you will thank present you.*
