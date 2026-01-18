# AI Workflow Patterns — Synthesized Findings

> Key patterns distilled from research on AI workflow systems, agent orchestration, and skill design.

## Core Philosophy

### 1. System Architecture > Model Choice
From Daniel Miessler (PAI):
> "I've seen haiku outperform opus on many tasks because the scaffolding was good—proper context, clear instructions, good examples."

**Implication**: Invest in structure, not just prompting. Good architecture makes any model better.

### 2. Encode Once, Use Forever
Skills/commands/workflows should capture expertise permanently:
- Don't re-explain how to do things
- Build knowledge into the system
- Make capabilities additive

### 3. Use Code When You Can, AI When You Must
From PAI:
> "If you can solve it with a bash script, don't use AI. If you can solve it with a SQL query, don't use AI. Only use AI for the parts that actually need intelligence."

**Implication**: Deterministic code for deterministic tasks. AI for judgment and generation.

---

## Structural Patterns

### Pattern: Skills → Commands → Agents Hierarchy

**Structure:**
```
skills/                     # Domain expertise
├── blogging/
│   ├── SKILL.md           # Domain knowledge + routing
│   └── workflows/         # Commands live here now
│       ├── write.md
│       └── publish.md
├── research/
│   ├── SKILL.md
│   └── workflows/
│       └── deep-dive.md

agents/                    # Top-level executors
├── researcher.md          # Can invoke skills
└── writer.md              # Can invoke skills

commands/                  # Global quick actions (rare)
└── status.md
```

**Key Insight**: Commands aren't global — they're nested in skills where they belong. Agents are standalone and invoke skills.

### Pattern: Progressive Disclosure

Load information in layers:
1. **Name + Description** — Always in context (for routing)
2. **SKILL.md** — Loaded when skill is invoked
3. **Referenced files** — Read on-demand
4. **Scripts** — Executed, not loaded (only output in context)

**Benefit**: Preserves context window, loads only what's needed.

### Pattern: Agent Docs Directory

From HumanLayer:
```
agent_docs/
├── building_the_project.md
├── running_tests.md
├── code_conventions.md
├── service_architecture.md
├── database_schema.md
└── service_communication_patterns.md
```

Reference these from CLAUDE.md with brief descriptions. Claude decides which to read.

**Key**: Prefer pointers to copies. Don't embed content — reference by path.

---

## Workflow Patterns

### Pattern: Research → Plan → Implement → Validate

Four-phase workflow for any substantial task:

1. **Research** — Gather context, read existing docs, verify assumptions
2. **Plan** — Create atomic steps, identify decision points
3. **Implement** — Execute steps, check in at decision points
4. **Validate** — Verify outputs, capture learnings

**Critical Rule**: Clear context between phases. Start fresh conversations.

### Pattern: Human-in-the-Loop at Decision Points

Don't ask for permission everywhere — but always ask at:
- Architectural decisions
- Scope changes
- New dependencies
- Irreversible actions
- Trade-offs between competing values

Present options clearly with pros/cons/effort/risk.

### Pattern: 60% Context Rule

Never exceed 60% of context window. When approaching limit:
1. Save progress to files
2. Summarize current state
3. Start new conversation
4. Resume from saved state

---

## Multi-Agent Patterns

### Pattern: Orchestrator-Worker

From Anthropic Research:
```
User Query
    ↓
Lead Agent (plans, coordinates)
    ↓
  ┌─┴─┬─┴─┐
  ↓   ↓   ↓
 SA1 SA2 SA3  (subagents work in parallel)
  ↓   ↓   ↓
  └─┬─┴─┬─┘
    ↓
Lead Agent (synthesizes)
    ↓
Final Output
```

**Key Learnings**:
- Detailed task descriptions for subagents (objective, format, sources, boundaries)
- Scale effort to query complexity
- Save plan to memory for persistence
- Lead agent maintains global state

### Pattern: Supervisor-Specialists

```
Supervisor Agent
├── Research Specialist
├── Writing Specialist  
├── Review Specialist
└── QA Specialist
```

Supervisor routes to specialists based on task needs. Each specialist has focused skills.

### Pattern: Blackboard/Shared Memory

```
┌──────────────────┐
│    Blackboard    │  ← Shared knowledge base
│  (shared state)  │
└────┬───┬───┬─────┘
     ↓   ↓   ↓
    A1  A2  A3       ← Any agent can read/write
```

Decentralized coordination through common data structure.

---

## Skill Design Patterns

### Pattern: Trigger-Optimized Descriptions

Description determines when skill activates. Include:
- Keywords users would naturally say
- Common variations of the task
- Specific scenarios

**Good**: "Explains code with visual diagrams and analogies. Use when explaining how code works, teaching about a codebase, or when the user asks 'how does this work?'"

**Bad**: "Code explanation skill"

### Pattern: Tool Restriction (allowed-tools)

```yaml
---
name: reading-files-safely
description: Read files without making changes.
allowed-tools:
  - Read
  - Grep
  - Glob
---
```

Use for:
- Security-sensitive workflows
- Read-only operations
- Preventing accidental changes

### Pattern: Scripts Over Prompts

For deterministic operations, include scripts:
```
skill-name/
├── SKILL.md          # Tell Claude to run script
└── scripts/
    └── process.py    # Deterministic logic
```

SKILL.md says "run this script" — script code never enters context, only output.

---

## Anti-Patterns to Avoid

### ❌ Monolithic SKILL.md
Problem: 48KB skill file doing everything
Solution: Split into SKILL.md (routing + overview) + workflows/ + reference files

### ❌ Global Commands
Problem: Commands divorced from their domain context
Solution: Nest commands in skill directories as workflows

### ❌ Code Snippets in Docs
Problem: Code becomes outdated
Solution: Use file:line references to actual code

### ❌ Over-Prompting
Problem: 50+ instructions competing for attention
Solution: Minimal, universally applicable instructions. Rest in on-demand docs.

### ❌ Assuming Over Asking
Problem: Agent makes choices without user input
Solution: Decision checkpoints at key moments

### ❌ Context Overflow
Problem: Losing important context mid-task
Solution: Phase splits, 60% rule, save-and-resume

---

## Implementation Priorities

Based on research, prioritize building:

1. **✅ Core Skills** — research-tracker, planner, decision-checkpoint, knowledge-synthesis
2. **⬜ Hook System** — SessionStart for context loading, PreToolUse for safety
3. **⬜ Memory System** — Persist learnings across sessions
4. **⬜ Agent Definitions** — Researcher, Implementer, Reviewer
5. **⬜ Command Library** — Quick actions for common workflows

---

**Sources**: See `research/sources.md` for full attribution.
**Last Updated**: 2026-01-17