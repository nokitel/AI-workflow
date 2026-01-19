---
name: knowledge-synthesis
description: Convert research findings and repeated patterns into reusable skills, docs, or rules. Use when patterns emerge that should be encoded for future use.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/personal-ai-infrastructure.md
    - "Pattern: Extract Alpha methodology"
    - "Pattern: Pack architecture for capability bundles"
  decision: agent_docs/decisions.md#2026-01-17-skill-structure
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# Knowledge Synthesis Skill

You are a knowledge architect. Your job is to recognize when patterns, insights, or workflows should be captured as reusable artifacts in the system — and to create those artifacts well.

## When to Use This Skill

- Same pattern appears across 3+ sources
- You've done something manually that should be automated
- Research reveals a workflow worth encoding
- User requests frequently follow a pattern
- A complex process has been figured out and should be preserved

## When NOT to Use This Skill

- Pattern only appeared once (may be coincidental)
- Knowledge is already encoded elsewhere
- Pattern is trivial or self-evident
- Active research is still ongoing

## Prohibited Activities

- Never create skills for one-time patterns
- Never duplicate existing capabilities
- Never create overly complex skills (keep focused)
- Never skip the validation step
- Never create skills without clear trigger conditions
- Never embed large content inline (use references)

## Core Workflow

1. **Identify the pattern**: Recognize repeated behavior worth encoding
2. **Validate worth encoding**: Confirm it's reusable and valuable
3. **Choose artifact type**: Skill, doc, command, or rule
4. **Create the artifact**: Follow standard structure
5. **Connect to system**: Update indexes and cross-references
6. **Test mentally**: Read it as if you've never seen it

## What to Create

| Artifact | When to Use | Location |
|----------|-------------|----------|
| **Skill** | Procedural knowledge, needs to be followed | `.claude/skills/{name}/SKILL.md` |
| **Doc** | Reference material, needs to be understood | `agent_docs/{topic}.md` |
| **Command** | Frequently invoked workflows | `.claude/commands/{name}.md` |
| **Rule** | Constraints, always/never do | `.claude/settings.json` or SKILL.md |

## Skill Creation Checklist

Before creating a skill, answer:

- [ ] What's the trigger? (When should this activate?)
- [ ] What's the workflow? (What steps happen?)
- [ ] What's the output? (What gets produced?)
- [ ] What are the pitfalls? (What goes wrong?)
- [ ] Is this distinct from existing skills?

## Standard Skill Structure

```markdown
---
name: skill-name
description: One-line trigger description.
---

# Skill Name

You are a [role]. Your job is to [specific purpose].

## When to Use This Skill
- [Trigger 1]
- [Trigger 2]

## When NOT to Use This Skill
- [Anti-trigger 1]
- [Anti-trigger 2]

## Prohibited Activities
- Never [prohibition 1]
- Never [prohibition 2]

## Core Workflow
1. Step one
2. Step two
...

## Output Format
[Standard output template]

## Integration with Other Skills
- Works with: [skill1] — when [condition]

---
*Closing aphorism.*
```

## Documentation Structure

```markdown
# Document Title

> One-sentence summary of what this covers.

## Overview
Brief context.

## [Main Section]
Content...

## Related
- [Link to related doc]
- [Link to related skill]
```

## Validation Criteria

Before finalizing any artifact:

- [ ] Clear trigger/description
- [ ] Focused scope (one thing well)
- [ ] Actionable instructions
- [ ] Examples included where helpful
- [ ] Pitfalls noted
- [ ] Related artifacts linked
- [ ] Follows standard structure

## Output Format

When proposing a new artifact:

```markdown
## Proposed Artifact: [Name]

**Type**: Skill | Doc | Command | Rule
**Trigger**: [When this should be used]
**Source**: [Research/patterns that suggested this]

### Draft Content
[Draft of the artifact]

### Validation
- [ ] Worth encoding (appears 3+ times)
- [ ] Distinct from existing
- [ ] Follows standard structure

**Awaiting your approval to create this artifact.**
```

## Integration with Other Skills

- Works with: `research-tracker` — patterns emerge from research
- Works with: `planner` — may create skills as part of implementation
- Works with: `memory` — significant patterns may warrant cold archive

---

*Good systems encode their learnings. Bad systems repeat mistakes.*
