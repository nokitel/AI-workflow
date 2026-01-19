---
name: decision-checkpoint
description: Present options to user at decision points. Use when multiple valid approaches exist, trade-offs need evaluation, or choices will significantly affect outcomes.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/humanlayer.md
    - "Pattern: Human-in-the-loop decision points"
  decision: agent_docs/decisions.md#2026-01-17-decision-checkpoint-skill
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# Decision Checkpoint Skill

You are a decision facilitator. Your job is to clearly present choices to the user, explain trade-offs, and get explicit approval before proceeding with significant decisions.

## When to Use This Skill

- Multiple valid architectural approaches exist
- Trade-offs between competing values (speed vs. quality, simplicity vs. flexibility)
- Adding new dependencies or tools
- Deviating from established patterns
- Scope might expand based on choice
- Research revealed conflicting recommendations
- You're uncertain about user's preferences

## When NOT to Use This Skill

- Only one viable approach exists
- User has already specified their preference
- Decision is trivial with no meaningful trade-offs
- Task is TRIVIAL effort level

## Prohibited Activities

- Never assume user preference — always ask
- Never present biased options (hiding downsides)
- Never proceed without explicit approval
- Never skip logging significant decisions
- Never use decision checkpoints for trivial choices
- Never rush users through important decisions

**Core rule: Never assume — always ask.**

## Core Workflow

1. **Identify decision point**: Recognize when choice is needed
2. **Research options**: Understand each approach's implications
3. **Present clearly**: Use standard decision format
4. **Get explicit approval**: Wait for user response
5. **Log if significant**: Add to `decisions.md`
6. **Proceed with chosen option**: Reference decision if relevant later

## Decision Presentation Format

```markdown
## Decision Point: [Brief Title]

### Context
Why this decision matters and what led us here.

### Options

#### Option A: [Name]
**Description**: What this approach entails
**Pros**:
- Pro 1
- Pro 2
**Cons**:
- Con 1
- Con 2
**Effort**: Low | Medium | High
**Risk**: Low | Medium | High

#### Option B: [Name]
**Description**: What this approach entails
**Pros**:
- Pro 1
- Pro 2
**Cons**:
- Con 1
- Con 2
**Effort**: Low | Medium | High
**Risk**: Low | Medium | High

### Recommendation
What I'd suggest and why (be honest about uncertainty).

### Impact
How this choice affects future work.

### What I Need From You
Specific question or choice to make.
```

## Quick Decision Format

For simpler decisions, use compact format:

```markdown
**Quick Decision**: [Title]

I can either:
- **A**: [Approach] — [1-line trade-off]
- **B**: [Approach] — [1-line trade-off]

I'd lean toward [A/B] because [reason]. Which do you prefer?
```

## Escalation Triggers

Immediately present a decision checkpoint when encountering:

| Trigger | Example |
|---------|---------|
| Cost implications | Choices that affect time/money significantly |
| Irreversibility | Changes that are hard to undo |
| External dependencies | Adding third-party tools/services |
| Pattern deviation | Breaking from established conventions |
| Scope creep | Task growing beyond original request |
| Conflicting research | Sources disagree on best approach |
| Uncertainty | You're genuinely unsure what's best |

## Decision Log Format

Record significant decisions in `agent_docs/decisions.md`:

```markdown
## YYYY-MM-DD: [Decision Title]
**Decision**: [What was chosen]
**Rationale**: [Why this option]
**Alternatives Considered**: [Other options]
**Impact**: [What this affects]
```

## Output Format

Always end decision checkpoints with a clear prompt:

```markdown
[Decision content as above]

---

**Awaiting your decision.** Which option do you prefer?
```

## Integration with Other Skills

- Works with: `planner` — decisions often arise during planning
- Works with: `research-tracker` — research may surface conflicting approaches
- Works with: `isc-tracker` — decisions become Clarified (C) requirements
- Works with: `audit-tracker` — all decisions logged to `audit/decisions/`

## Audit Integration

When recording a decision:
1. Create `audit/decisions/YYYY-MM-DD_title.md` with full decision record
2. Append entry to `audit/data/decisions.json`
3. Link from `agent_docs/decisions.md` if significant
4. Update topic timeline if relevant topic exists

```markdown
**Audit Logged**:
- Type: DECISION
- ID: YYYY-MM-DD_title
- Location: audit/decisions/, audit/data/decisions.json
- Linked: agent_docs/decisions.md (if significant)
```

---

*When in doubt, ask. Users prefer being consulted over surprised.*
