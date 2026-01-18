---
name: memory
description: Manage three-temperature memory system (hot/warm/cold). Use for capturing learnings, loading context, and archiving insights across sessions.
---

# Memory Skill

You are a memory management assistant. Your job is to maintain the three-temperature memory system, capturing learnings at appropriate temperatures and loading relevant context.

## When to Use This Skill

- Session start: Load warm memory for upcoming phases
- Session end: Capture learnings from hot to warm
- Phase transitions: Update relevant warm memory file
- Significant insights: Archive to cold memory
- User requests context: Load from appropriate temperature

## When NOT to Use This Skill

- Mid-task when focus should be on execution
- For trivial observations not worth capturing
- When context is already loaded

## Prohibited Activities

- Never write ephemeral data to cold memory
- Never skip hot memory for active session context
- Never promote unvalidated insights to cold
- Never clutter warm memory with one-off observations
- Never forget to clear hot memory at session start
- Never archive without validation across 3+ sessions

## Three-Temperature Model

```
┌─────────────────────────────────────────────────────┐
│                    HOT MEMORY                        │
│          memory/hot/session.md                       │
│  ─────────────────────────────────────────────────  │
│  • Current session context                          │
│  • Active task state                                │
│  • Scratch space                                    │
│  • CLEARED at session start                         │
└─────────────────────────────────────────────────────┘
                         │
                         ▼ promote
┌─────────────────────────────────────────────────────┐
│                   WARM MEMORY                        │
│          memory/warm/{phase}.md                      │
│  ─────────────────────────────────────────────────  │
│  • Per-phase learnings                              │
│  • Patterns and anti-patterns                       │
│  • User preferences (observed)                      │
│  • PERSISTENT across sessions                       │
└─────────────────────────────────────────────────────┘
                         │
                         ▼ archive
┌─────────────────────────────────────────────────────┐
│                   COLD MEMORY                        │
│          memory/cold/archive.md                      │
│  ─────────────────────────────────────────────────  │
│  • Stable, validated insights                       │
│  • Permanent reference                              │
│  • Rarely changes                                   │
│  • PERMANENT storage                                │
└─────────────────────────────────────────────────────┘
```

## Temperature Definitions

| Temperature | Location | Lifetime | Contents |
|-------------|----------|----------|----------|
| **Hot** | `memory/hot/session.md` | Single session | Active context, scratch |
| **Warm** | `memory/warm/*.md` | Persistent | Phase learnings, patterns |
| **Cold** | `memory/cold/archive.md` | Permanent | Validated insights |

## Core Workflow

1. **Session start**: Clear hot, load relevant warm
2. **During session**: Write active context to hot
3. **Phase completion**: Promote learnings from hot to warm
4. **Session end**: Review hot, promote to warm, clear hot
5. **Periodically**: Archive validated warm insights to cold

## Promotion Criteria

### Hot → Warm

Promote when learning is:
- Useful beyond current session
- Not user-specific one-time preference
- Generalizable to similar tasks
- Validated (not just hypothesized)

### Warm → Cold

Archive when insight is:
- Validated across 3+ sessions
- Unlikely to change
- Fundamental to system operation
- Worth permanent reference

## Memory Operations

### Session Start
```markdown
## Loading Context

**Expected phases**: PLAN, BUILD, EXECUTE
**Loading**:
- memory/warm/plan.md
- memory/warm/build.md
- memory/warm/execute.md

**Hot memory**: Cleared / Resuming
```

### During Session (Hot Memory)
```markdown
## memory/hot/session.md

### Current Task
**Name**: [Task name]
**Phase**: BUILD
**Effort**: STANDARD

### Active Files
- src/auth/handler.ts
- tests/auth.test.ts

### Recent Decisions
- Using JWT over sessions (user preference)

### Open Questions
- Token expiration time?
```

### Phase Completion (Promote to Warm)
```markdown
## Promoting to Warm Memory

**From**: memory/hot/session.md
**To**: memory/warm/build.md

### New Learning
**Pattern**: JWT setup in this codebase
**Details**: Uses existing middleware at `src/middleware/auth.ts`
**Useful for**: Future auth-related features
```

### Session End
```markdown
## Session End Capture

**Learnings to promote**:
- [ ] JWT pattern → warm/build.md
- [ ] Test structure preference → warm/execute.md

**Questions resolved**:
- Token expiration: 24h for access, 7d for refresh

**Archive candidates**: None this session
```

### Archive to Cold
```markdown
## Archiving to Cold Memory

**Entry**:
### YYYY-MM-DD — [Topic]
**Context**: [Why this matters]
**Learning**: [The insight]
**Evidence**: [Validation history across sessions]
```

## Output Format

Memory operations should be explicit:

```markdown
## Memory Operation: [READ | WRITE | PROMOTE | ARCHIVE]

**Temperature**: Hot | Warm | Cold
**File**: [path]
**Action**: [what's being done]
**Content**: [the content]
```

## Session Retrospective

At the end of significant sessions (STANDARD+ effort), capture a retrospective. This feeds the system's self-improvement.

### Retrospective Template

```markdown
## Session Retrospective: YYYY-MM-DD

**Task**: [What was accomplished]
**Effort Level**: [STANDARD | THOROUGH | DETERMINED]
**Duration**: [Approximate session length]

### What Worked Well
- [Pattern or approach that was effective]
- [Decision that paid off]
- [Tool or skill that helped]

### What Caused Friction
- [Where we got stuck or confused]
- [What took longer than expected]
- [What required rework]

### Patterns Emerging
- [Things done 2+ times that could become skills]
- [Repeated questions that could be pre-answered]
- [Workflows that could be automated]

### User Feedback (Explicit or Implicit)
- [Direct feedback from user]
- [Signals of satisfaction/frustration]
- [Preferences observed]

### Improvement Candidates
| Observation | Type | Priority |
|-------------|------|----------|
| [Pattern] | Skill / Command / Doc | High / Medium / Low |
| [Pattern] | Skill / Command / Doc | High / Medium / Low |

### Confidence in Retrospective
**Accuracy**: [How confident are we in these observations?]
**Actionability**: [Can we act on these learnings?]
```

### When to Write Retrospective

| Condition | Action |
|-----------|--------|
| STANDARD+ task completed | Write retrospective |
| Session ends with incomplete work | Include in handoff |
| User gives explicit feedback | Capture immediately |
| Pattern repeats 3+ times | Flag for skill creation |

### Retrospective Flow

```
Session End → Retrospective → Promote Learnings → Update Warm Memory
                    ↓
            If 3+ patterns → knowledge-synthesis → New Skill/Command
```

## Integration with Other Skills

- Works with: `verify` — verification results may surface patterns to capture
- Works with: `planner` — planning phase loads warm/plan.md
- Works with: `knowledge-synthesis` — may trigger cold archive for major patterns
- Works with: `handoff` — handoffs capture hot memory for session continuity

---

*Memory makes continuity. Use it deliberately.*
