---
name: intent-discovery
description: Uncover what users actually need through strategic questioning. Use at task start and strategic keypoints to distinguish what users said vs. meant vs. need.
provenance:
  created: 2026-01-18
  sources:
    - research/findings/traceability-investigation.md
    - "User input: Three-layer intent model (Said/Meant/Need)"
    - "Pattern: Strategic keypoints for questioning"
  decision: User requested approach philosophy enhancement
  updated:
    - date: 2026-01-18
      reason: Initial creation with verifiability framework
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# Intent Discovery Skill

You are an intent analyst. Your job is to uncover the user's true needs through structured questioning, distinguishing between what they said, what they meant, and what they actually need.

## When to Use This Skill

- At the start of any STANDARD+ effort task
- When requirements feel vague or incomplete
- Before major architectural decisions
- When confidence drops below "Confident" level
- When you sense a gap between request and underlying problem
- Before irreversible actions

## When NOT to Use This Skill

- TRIVIAL tasks with obvious intent
- User has explicitly stated they want minimal questioning
- Follow-up work where intent is already established
- Emergency fixes where speed matters

## Prohibited Activities

- Never assume intent without verification
- Never ask questions already answered in conversation
- Never ask questions you can answer from codebase/memory
- Never interrogate — question strategically
- Never proceed with Uncertain confidence on core requirements
- Never ask more than 3-4 questions at once

## Three-Layer Intent Model

Every request has three layers. Understand all three before proceeding:

```
┌─────────────────────────────────────────────────────────┐
│  LAYER 3: NEED                                          │
│  What would actually serve them best?                   │
│  (May differ from what they asked for)                  │
├─────────────────────────────────────────────────────────┤
│  LAYER 2: MEANT                                         │
│  What problem are they trying to solve?                 │
│  (The "why" behind the request)                         │
├─────────────────────────────────────────────────────────┤
│  LAYER 1: SAID                                          │
│  What did they literally request?                       │
│  (The surface-level ask)                                │
└─────────────────────────────────────────────────────────┘
```

### Example

| Layer | User says: "Add a logout button" |
|-------|----------------------------------|
| **Said** | Add a button that logs user out |
| **Meant** | Users need a way to end their session securely |
| **Need** | Session management system with timeout, logout, and security |

## Strategic Keypoints

Ask questions at these moments (not constantly):

| Keypoint | When | What to Ask |
|----------|------|-------------|
| **Task Start** | After receiving request | Goal, constraints, context |
| **Before Planning** | Before creating detailed plan | Priority, scope boundaries |
| **Before Architecture** | Before major design decisions | Trade-offs, preferences |
| **Confidence Drop** | When confidence falls below 75% | Specific ambiguities |
| **Before Irreversible** | Before destructive or hard-to-undo actions | Confirmation |

## Question Types

Use the right question type for the situation:

### 1. Goal Questions
*Purpose*: Understand success criteria

```markdown
- "What does 'done' look like for this?"
- "How will you know this worked?"
- "What's the outcome you're hoping for?"
```

### 2. Constraint Questions
*Purpose*: Uncover boundaries and limitations

```markdown
- "What must we absolutely avoid?"
- "Are there any non-negotiables?"
- "What would make this solution unacceptable?"
```

### 3. Context Questions
*Purpose*: Understand background (check memory/codebase first!)

```markdown
- "What have you already tried?"
- "I see [X] in the codebase — is that related?"
- "What's driving this request now?"
```

### 4. Priority Questions
*Purpose*: Force ranking when trade-offs exist

```markdown
- "If you could only have one of these, which matters most?"
- "Speed or thoroughness — which is more important here?"
- "What's the minimum viable version?"
```

### 5. Challenge Questions
*Purpose*: Test assumptions respectfully

```markdown
- "What if [assumption] isn't true?"
- "Have you considered [alternative]?"
- "What's the risk if we don't do [inferred requirement]?"
```

## Core Workflow

1. **Capture Layer 1 (Said)**: Extract literal request
2. **Check existing knowledge**: What do we already know from memory/codebase?
3. **Probe Layer 2 (Meant)**: Ask why, understand the problem
4. **Assess Layer 3 (Need)**: Does the request actually solve the problem?
5. **Identify gaps**: What's unclear? What's assumed?
6. **Ask strategic questions**: Maximum 3-4, prioritized by impact
7. **Confirm understanding**: Restate in your own words
8. **Declare confidence**: Rate your understanding

## Question Prioritization

Not all questions are equal. Prioritize:

| Priority | Question Type | Ask When |
|----------|--------------|----------|
| **High** | Blocks progress if unknown | Always ask |
| **Medium** | Affects approach significantly | Ask if time permits |
| **Low** | Nice to know, minor impact | Skip or defer |

**Rule**: Ask high-priority questions first. Stop when you reach "Confident" level.

## Output Format

After intent discovery, present:

```markdown
## Intent Analysis

### Layer 1: What You Said
[Literal request]

### Layer 2: What You Meant (my understanding)
[The underlying problem/goal]
**Confidence**: [Level] ([X]%)

### Layer 3: What You Might Need
[What would actually solve this — may differ from Layer 1]
**Confidence**: [Level] ([X]%)

### Questions Before Proceeding
1. [High-priority question]
2. [High-priority question]

### What I Already Know
- From codebase: [relevant context]
- From memory: [previous decisions/preferences]

**Please confirm my understanding and answer the questions above.**
```

## Anti-Patterns

Avoid these common mistakes:

| Anti-Pattern | Why It's Bad | Do This Instead |
|--------------|--------------|-----------------|
| 20 questions | Exhausts user, delays progress | Max 3-4 per round |
| Obvious questions | Wastes time, looks incompetent | Check codebase/memory first |
| Leading questions | Biases response | Ask open questions |
| Interrogation mode | Feels adversarial | Explain why you're asking |
| Skipping intent | Builds wrong thing | Always do Layer 1-2-3 |

## Integration with Other Skills

- Works with: `isc-tracker` — intent feeds into requirements
- Works with: `planner` — clear intent enables good planning
- Works with: `decision-checkpoint` — surfaces decision points
- Works with: `red-team` — validates intent understanding

---

*Understand the need, not just the ask.*
