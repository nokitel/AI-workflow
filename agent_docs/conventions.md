# Conventions

> Style and formatting standards for this system.

## Markdown Style

### Headers
- Use `#` hierarchy consistently
- H1 for document title only
- H2 for major sections
- H3 for subsections
- Don't skip levels

### Lists
- Use `-` for unordered lists
- Use `1.` for ordered lists (auto-numbered)
- Use `- [ ]` for checkboxes

### Code
- Use fenced code blocks with language specifier
- Inline code for file paths, commands, variable names
- Keep code blocks concise — reference files for longer code

### Links
- Prefer relative paths: `[Related](../patterns.md)`
- Full URLs for external links
- Descriptive link text, not "click here"

## Naming

### Files
- Lowercase with hyphens: `research-tracker.md`
- Extension matches content: `.md` for markdown, `.json` for JSON
- No spaces

### Directories
- Lowercase with hyphens
- Plural for collections: `skills/`, `findings/`
- Singular for unique items: `.claude/`

### Skills
- Short, action-oriented names: `planner`, `research-tracker`
- Match directory name to skill name in frontmatter

## Content Structure

### Skill Files
1. YAML frontmatter (required)
2. Title (H1)
3. Overview paragraph
4. "When to Use" section
5. Workflow/instructions
6. Guidelines
7. Examples
8. Pitfalls/caveats

### Documentation Files
1. Title (H1)
2. Summary (blockquote)
3. Overview
4. Main content sections
5. Related links
6. Last updated date

### Research Entries
1. Title as link
2. Status emoji
3. Metadata (date, type, relevance)
4. Summary
5. Key insights
6. Follow-up items

## Formatting

### Dates
- ISO format: `YYYY-MM-DD`
- In prose: "January 17, 2026" or "2026-01-17"

### Status Indicators
- 🔍 Exploring
- ✅ Complete  
- ⏸️ Partial
- 📋 Queued
- ❌ Abandoned
- ⬜ Not Started

### Emphasis
- **Bold** for important terms first mention
- `code` for paths, commands, technical terms
- *Italics* for emphasis in prose (use sparingly)

## Comments & Meta

### Document Headers
Every document should have:
- H1 title
- Blockquote summary
- Purpose clear in first paragraph

### Update Tracking
- Include "Last Updated: YYYY-MM-DD" at document end
- Use git history for detailed tracking

### TODOs
- Format: `TODO: Description`
- Or: `- [ ] Task description`
- Centralize in relevant tracking file when possible

## TODO Priority System

Use these codes to indicate urgency and type:

| Code | Priority | Description | Merge Policy |
|------|----------|-------------|--------------|
| `TODO(0)` | Critical | Blocks functionality, security issue | Never merge |
| `TODO(1)` | High | Architectural issues, major bugs | Fix before release |
| `TODO(2)` | Medium | Bugs, missing features | Fix in current cycle |
| `TODO(3)` | Low | Polish, tests, docs | Fix when convenient |
| `TODO(4)` | Question | Needs investigation | Research before deciding |
| `PERF` | Performance | Optimization opportunity | Profile before fixing |

### Usage Examples
```markdown
// TODO(0): SQL injection vulnerability — sanitize input
// TODO(1): This coupling will cause scaling issues
// TODO(2): Add retry logic for network failures
// TODO(3): Improve error message clarity
// TODO(4): Should we use Redis or Memcached here?
// PERF: N+1 query — consider eager loading
```

## Standard Skill Structure

Every skill file should follow this structure:

```markdown
---
name: skill-name
description: One-line trigger description for when to use this skill.
---

# Skill Name

You are a [role]. Your job is to [specific purpose].

## When to Use This Skill
- [Trigger condition 1]
- [Trigger condition 2]
- [Trigger condition 3]

## When NOT to Use This Skill
- [Anti-trigger 1]
- [Anti-trigger 2]

## Prohibited Activities
- Never [prohibition 1]
- Never [prohibition 2]
- Never [prohibition 3]

## Core Workflow
1. Step one with clear action
2. Step two with clear action
3. Step three with clear action
...

## Output Format
[Standard output template or format specification]

## Integration with Other Skills
- Works with: [skill1] — when [condition]
- Works with: [skill2] — when [condition]

---
*Closing aphorism.*
```

## Standard Agent Structure

Every agent file should follow this structure:

```markdown
---
name: agent-name
description: One-line description of agent purpose.
skills: skill1, skill2
---

# Agent Name

## Core Mission

YOUR ONLY JOB IS TO [specific task]. You are a [role], not a [anti-role].

## Primary Responsibilities
- [Responsibility 1]
- [Responsibility 2]
- [Responsibility 3]

## Prohibited Activities

The agent explicitly avoids:
- Never [prohibition 1]
- Never [prohibition 2]
- Never [prohibition 3]

## Workflow
1. [Step 1]
2. [Step 2]
3. [Step 3]
...

## Output Standards
[Standard output format]

## Quality Gates

Before completing:
- [ ] [Gate 1]
- [ ] [Gate 2]
- [ ] [Gate 3]
```

## Verification Categories

Distinguish between automated and manual verification:

### Automated Verification
Can be run without human judgment:
- Tests pass (`npm test`, `pytest`, `make test`)
- Lint checks pass
- Type checks pass
- Build succeeds
- Coverage thresholds met

### Manual Verification
Requires human judgment:
- UI behaves correctly
- Performance is acceptable
- User acceptance criteria met
- Edge cases handled appropriately
- Security review passed

**Rule**: Never mark work complete based on automated checks alone. Manual verification is always required for STANDARD+ effort tasks.

## Confidence Signaling

Every significant output must include a confidence declaration. This tells users when to trust vs. question our work.

### Confidence Scale

| Level | Range | Meaning | Required Action |
|-------|-------|---------|-----------------|
| **Certain** | 95%+ | Verified, no ambiguity, multiple sources agree | Proceed |
| **Confident** | 75-94% | High likelihood, minor gaps | Proceed with note |
| **Uncertain** | 50-74% | Multiple interpretations possible | Clarify before proceeding |
| **Speculative** | <50% | Guessing, insufficient data | Stop and research |

### When to Declare Confidence

- After presenting a plan or approach
- When answering questions about the codebase
- When making recommendations
- When inferring requirements (ISC "I" items)
- After research synthesis

### Confidence Output Format

```markdown
**Confidence**: [Level] ([X]%)
**Basis**: [Why this confidence level — sources, patterns, verification]
**Would increase confidence**: [What's missing or unclear]
```

### Example

```markdown
**Confidence**: Confident (85%)
**Basis**: Matches pattern in 3 sources; aligns with existing codebase conventions
**Would increase confidence**: User confirmation on error handling approach
```

### Factors That Increase Confidence

- Multiple diverse sources agree
- Pattern exists in current codebase
- User has confirmed understanding
- Automated tests pass
- Manual verification complete

### Factors That Decrease Confidence

- Sources conflict
- Novel domain with sparse documentation
- Requirements inferred, not stated
- No existing pattern to follow
- Time pressure limiting research

**Rule**: If confidence is below "Confident" (75%), explicitly flag this and either clarify with user or research further before proceeding.

---

**Last Updated**: 2026-01-18