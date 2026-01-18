# Approved Patterns

> Patterns approved for use in this system. Follow these when implementing.

## File Patterns

### Skill File Structure
```
.claude/skills/{skill-name}/
├── SKILL.md              # Required: instructions with YAML frontmatter
├── workflows/            # Optional: step-by-step procedures
│   └── {workflow}.md
├── examples/             # Optional: reference examples
│   └── {example}.md
└── scripts/              # Optional: automation scripts
    └── {script}.{ext}
```

### SKILL.md Format
```markdown
---
name: skill-name
description: Keyword-rich description for routing. Include trigger phrases.
allowed-tools: Tool1, Tool2  # Optional: restrict tools
---

# Skill Title

Brief overview.

## When to Use
- Trigger condition 1
- Trigger condition 2

## Workflow
### Step 1
Instructions...

## Guidelines
- Guideline 1
- Guideline 2

## Examples
### Example: Scenario
...

## Common Pitfalls
- Pitfall → Avoidance
```

### Documentation File Format
```markdown
# Document Title

> One-sentence summary.

## Overview
Context and purpose.

## [Main Content Sections]
...

## Related
- [Link to related doc]

---
**Last Updated**: YYYY-MM-DD
```

---

## Workflow Patterns

### Phase-Based Work
```
Phase 1: Research
├── Gather context
├── Check existing knowledge
└── Verify with user

Phase 2: Plan
├── Create atomic steps
├── Identify decision points
└── Get user approval

Phase 3: Implement
├── Execute steps
├── Checkpoint at decisions
└── Commit incrementally

Phase 4: Validate
├── Verify outputs
├── Update knowledge base
└── Capture learnings
```

### Decision Checkpoint Format
```markdown
## 🔀 Decision Point: [Title]

### Context
Why this decision matters.

### Options
#### Option A: [Name]
- **Pros**: ...
- **Cons**: ...
- **Effort**: Low/Medium/High

#### Option B: [Name]
...

### Recommendation
What I'd suggest and why.

### What I Need
Specific question for user.
```

### Source Logging Format
```markdown
## [Source Title](URL)
- **Status**: 🔍 | ✅ | ⏸️ | 📋
- **Date Added**: YYYY-MM-DD
- **Type**: GitHub Repo | Article | Documentation | X Thread
- **Relevance**: High | Medium | Low
- **Summary**: One-line description
- **Key Insights**:
  - Insight 1
  - Insight 2
- **Novel Patterns**: What's new
- **Similar To**: Related sources
- **Follow-up**: Next steps
```

---

## Code Patterns

### File References Over Inline Code
```markdown
# Good: Reference
See implementation at `src/auth/handler.ts:45-60`

# Bad: Inline copy
```typescript
// This will become outdated
function handleAuth() { ... }
```　
```

### Script Execution Pattern
SKILL.md should say:
```markdown
Run the helper script:
```bash
./scripts/process.sh $INPUT
```　
```

Script output enters context, not script code.

### Deterministic Over Probabilistic
```python
# Good: Deterministic validation
def validate_format(data):
    return schema.validate(data)

# Bad: AI-based validation for simple checks
# "Please check if this data looks valid"
```

---

## Naming Patterns

### Skills
- Lowercase with hyphens: `research-tracker`, `decision-checkpoint`
- Descriptive but concise: 1-3 words
- Action-oriented when possible

### Documents
- Lowercase with hyphens for paths: `agent_docs/code-conventions.md`
- Title case in content: `# Code Conventions`

### Directories
- Lowercase with hyphens: `research/findings/`
- Plural for collections: `skills/`, `agents/`, `commands/`

---

## Anti-Patterns (Avoid)

### ❌ Monolithic Skills
Don't put everything in one SKILL.md. Split into:
- SKILL.md: Routing + overview
- workflows/: Detailed procedures
- Reference files: Deep documentation

### ❌ Hardcoded Paths
Don't: `Read /home/user/.claude/skills/...`
Do: `Read the skill file at /.claude/skills/{name}/SKILL.md`

### ❌ Assuming User Intent
Don't: "I'll use approach A because it's better"
Do: "I see two options. Here's the trade-off. Which do you prefer?"

### ❌ Context Stuffing
Don't: Load all skills/docs at start
Do: Load CLAUDE.md + skill descriptions. Read details on demand.

### ❌ Unlogged Decisions
Don't: Make significant choices silently
Do: Log to `agent_docs/decisions.md`

### ❌ Orphaned Knowledge
Don't: Learn something useful and forget it
Do: Use `knowledge-synthesis` to encode patterns

---

**Last Updated**: 2026-01-17