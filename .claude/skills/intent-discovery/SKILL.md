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
    - date: 2026-01-19
      reason: Added checkpoint-based enforcement (Gate 3)
      session: memory/handoffs/2026-01-19_enforcement-system-implementation.md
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

## Pre-Action Verification Loop (MANDATORY)

Before executing any task — including research — perform this self-check:

```
┌─────────────────────────────────────────────────────────┐
│  VERIFICATION LOOP                                       │
│                                                          │
│  1. Have I checked for existing work on this topic?     │
│     → Search research/sources.md for URLs               │
│     → Run .claude/scripts/check-source-exists.sh <url>  │
│                                                          │
│  2. Am I about to duplicate something?                  │
│     → Check research/findings/ for related analysis     │
│     → Check memory/categories/ for prior insights       │
│                                                          │
│  3. What verification step am I skipping?               │
│     → Review mandatory gates in session-lifecycle       │
│     → Check if relevant checkpoint exists               │
│                                                          │
│  IF UNSURE → STOP and verify before proceeding          │
└─────────────────────────────────────────────────────────┘
```

This loop prevents the most common enforcement failure: acting before verifying.

## Core Workflow

1. **Run verification loop**: Execute pre-action checks above
2. **Capture Layer 1 (Said)**: Extract literal request
3. **Check existing knowledge**: What do we already know from memory/codebase?
4. **Probe Layer 2 (Meant)**: Ask why, understand the problem
5. **Assess Layer 3 (Need)**: Does the request actually solve the problem?
6. **Identify gaps**: What's unclear? What's assumed?
7. **Choose path**: Questions needed OR confidence >= 80%
8. **If questions**: Ask using AskUserQuestion tool (log all questions)
9. **If confident**: Document reasoning for high confidence
10. **Create checkpoint**: Create `.claude/checkpoints/intent-verified.json` (Gate 3)

## MANDATORY: Intent Verification Checkpoint (Gate 3)

Intent MUST be verified before planning. Two valid paths:

### Path A: Questions Asked

If confidence < 80%, ask questions using AskUserQuestion tool:

```json
{
  "session_id": "2026-01-19_14-30_task-description",
  "method": "questions_asked",
  "questions_asked": [
    {
      "question": "What does 'done' look like for this feature?",
      "user_response": "Users can see their profile and edit it",
      "asked_at": "2026-01-19T14:35:00Z"
    },
    {
      "question": "Are there any non-negotiables for the implementation?",
      "user_response": "Must work on mobile",
      "asked_at": "2026-01-19T14:36:00Z"
    }
  ],
  "confidence_after": 85,
  "intent_summary": {
    "said": "Add user profile page",
    "meant": "Users need to view and manage their account",
    "need": "Profile view, edit form, mobile-responsive design"
  },
  "timestamp": "2026-01-19T14:40:00Z"
}
```

### Path B: Confidence Declared (>= 80%)

If confidence >= 80% without needing questions:

```json
{
  "session_id": "2026-01-19_14-30_simple-fix",
  "method": "confidence_declared",
  "confidence_declaration": {
    "level": 90,
    "reasoning": "User explicitly stated the bug location and expected behavior. Previous similar fixes in codebase follow clear pattern. No architectural decisions needed.",
    "what_is_known": [
      "Bug is in src/auth/handler.ts line 45",
      "Expected: should return 401, actual: returns 500",
      "Similar pattern fixed in PR #123"
    ],
    "what_was_inferred": [
      "User wants same fix pattern as PR #123",
      "No changes needed to error messages"
    ]
  },
  "intent_summary": {
    "said": "Fix the 500 error on login failure",
    "meant": "Authentication errors should return proper HTTP codes",
    "need": "Change error response from 500 to 401 at handler.ts:45"
  },
  "timestamp": "2026-01-19T14:40:00Z"
}
```

### Validation

Run: `.claude/scripts/validate-checkpoint.sh intent_verified`

**Required**: Either `questions_asked` has entries OR `confidence_declaration.level >= 80`

### If Clarification Reveals Need for More Research

If user response reveals new information requiring research:

1. Update research file: `research/active/{session_id}.md`
2. Update research checkpoint: `.claude/checkpoints/research.json`
3. Return to intent discovery with new context
4. Update intent checkpoint with new understanding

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

- **Depends on**: `research-tracker` (research.json must exist)
- **Required by**: `planner` (intent-verified.json must exist for Gate 5)
- Works with: `isc-tracker` — intent feeds into requirements
- Works with: `decision-checkpoint` — surfaces decision points
- Works with: `red-team` — validates intent understanding

## Gate Enforcement

This skill creates the **Gate 3 checkpoint** required for workflow progression:

```
research.json → intent-verified.json → context-trimmed.json → plan-created.json
      ↑                 ↑                      ↑                     ↑
   Gate 2            Gate 3                 Gate 4                Gate 5
```

Planning cannot proceed without valid `intent-verified.json` checkpoint.

---

*Understand the need, not just the ask.*
