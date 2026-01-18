# System Architecture

> How the AI Workflow System is structured and why.

## Overview

This system is a **meta-AI workflow** designed to help humans and AI agents collaborate efficiently on building anything. It follows principles from Daniel Miessler's PAI, HumanLayer's practices, and Anthropic's Agent Skills specification.

## Design Principles

1. **Progressive Disclosure** — Load information only when needed
2. **Human in the Loop** — Ask at decision points, not everywhere
3. **Encode Once** — Capture patterns as skills/docs for reuse
4. **7-Phase Workflow** — OBSERVE → THINK → PLAN → BUILD → EXECUTE → VERIFY → LEARN
5. **Context Preservation** — Never exceed 60%, save and resume
6. **Three-Temperature Memory** — Hot (session), Warm (phase), Cold (archive)
7. **Effort Classification** — Scale process depth to task complexity

## Directory Structure

```
project-root/
├── CLAUDE.md                    # Entry point — Claude reads this first
│
├── .claude/                     # Claude Code infrastructure
│   ├── skills/                  # Domain expertise
│   │   ├── research-tracker/    # Source tracking & URL verification
│   │   ├── planner/             # Task planning & effort classification
│   │   ├── decision-checkpoint/ # User decision points
│   │   ├── knowledge-synthesis/ # Pattern encoding
│   │   ├── isc-tracker/         # Requirements tracking (I/S/C)
│   │   ├── verify/              # Systematic verification
│   │   ├── memory/              # Three-temperature memory
│   │   └── perspectives/        # Multi-perspective analysis
│   │
│   ├── hooks/                   # Event-driven behaviors
│   │   ├── session-start/
│   │   ├── pre-tool-use/
│   │   └── stop/
│   │
│   ├── agents/                  # Specialized agent definitions
│   │   └── (future agents)
│   │
│   ├── commands/                # Quick global commands
│   │
│   └── settings.json            # Configuration
│
├── user_context/                # User-specific context
│   ├── goals.md                 # Objectives and priorities
│   ├── constraints.md           # Limits and boundaries
│   ├── preferences.md           # Communication style
│   └── projects.md              # Active work status
│
├── memory/                      # Three-temperature memory system
│   ├── hot/                     # Current session (ephemeral)
│   │   └── session.md
│   ├── warm/                    # Per-phase learnings (persistent)
│   │   ├── observe.md
│   │   ├── think.md
│   │   ├── plan.md
│   │   ├── build.md
│   │   ├── execute.md
│   │   ├── verify.md
│   │   └── learn.md
│   └── cold/                    # Permanent archive
│       └── archive.md
│
├── agent_docs/                  # Reference documentation
│   ├── architecture.md          # This file
│   ├── patterns.md              # Approved patterns
│   ├── conventions.md           # Style/code standards
│   ├── decisions.md             # Decision log
│   └── hooks.md                 # Hook system documentation
│
└── research/                    # Research artifacts
    ├── sources.md               # All explored sources
    ├── queue.md                 # Pending exploration
    └── findings/                # Synthesized knowledge
```

## Component Relationships

```
CLAUDE.md (entry point)
    │
    ├── References: agent_docs/ (read on demand)
    │
    └── Enables: .claude/skills/
                    │
                    ├── research-tracker
                    │     └── Uses: research/sources.md
                    │               research/queue.md
                    │
                    ├── planner
                    │     └── Creates: agent_docs/plans/
                    │
                    ├── decision-checkpoint
                    │     └── Logs: agent_docs/decisions.md
                    │
                    └── knowledge-synthesis
                          └── Creates: skills, docs, commands
```

## Information Flow

### 7-Phase Workflow

```
┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐
│ OBSERVE │ → │  THINK  │ → │  PLAN   │ → │  BUILD  │
└─────────┘   └─────────┘   └─────────┘   └─────────┘
     │             │             │             │
     ▼             ▼             ▼             ▼
  Load user    Analyze &     Create plan   Implement
  context &    identify      with ISC      changes
  warm memory  requirements  table

┌─────────┐   ┌─────────┐   ┌─────────┐
│ EXECUTE │ → │ VERIFY  │ → │  LEARN  │
└─────────┘   └─────────┘   └─────────┘
     │             │             │
     ▼             ▼             ▼
  Run tests    Row-by-row    Capture to
  & validate   ISC check     warm/cold memory
```

### Starting a Task (OBSERVE)
```
1. Claude reads CLAUDE.md
2. Load user_context/preferences.md and projects.md
3. Load relevant warm memory files
4. Classify effort level (TRIVIAL → DETERMINED)
5. User provides task
6. Claude determines relevant skills
```

### During Execution (THINK → BUILD)
```
1. THINK: Identify requirements, build ISC table for STANDARD+
2. PLAN: Create plan, get user approval
3. BUILD: Execute steps, decision-checkpoint at choices
4. Write to files, commit incrementally
```

### Verification & Learning (EXECUTE → LEARN)
```
1. EXECUTE: Run tests, handle errors
2. VERIFY: Row-by-row ISC verification
3. LEARN: Capture learnings to warm memory
4. Archive significant insights to cold memory
5. Update skills/docs if patterns emerged
```

## Skill Lifecycle

```
Discovery     Invocation      Execution       Completion
    │              │               │               │
    v              v               v               v
Description   Read SKILL.md   Follow steps    Update state
in context    into context    Reference files  Log learnings
(~50 tokens)  (~500-2000)     as needed       Create artifacts
```

## Context Window Strategy

Target: **Never exceed 60% of context**

| Content | Strategy |
|---------|----------|
| CLAUDE.md | Always loaded (~2KB) |
| Skill descriptions | Always loaded (~500B each) |
| Active SKILL.md | Loaded when invoked (~2KB each) |
| Referenced files | Read on demand, summarize if large |
| Script outputs | Only outputs, not code |
| Conversation | Split at phase boundaries |

## Extensibility Points

### Adding Skills
1. Create `.claude/skills/{name}/SKILL.md`
2. Follow YAML frontmatter format
3. Reference from CLAUDE.md if core

### Adding Documentation
1. Create file in `agent_docs/`
2. Reference from CLAUDE.md with description
3. Claude reads on demand

### Adding Agents (Future)
1. Create `.claude/agents/{name}.md`
2. Specify skills field for which skills to inject
3. Agent invokes skills during execution

### Adding Commands (Use Sparingly)
1. Create `.claude/commands/{name}.md`
2. Prefer nesting in skill workflows/ instead

## Integration with Claude Code

This system is designed for Claude Code but follows patterns that work with any agent harness:

- Skills follow Anthropic's official format
- Progressive disclosure works with any context window
- Decision checkpoints work in any conversational interface
- Research tracking is file-based, not tool-dependent

---

**Related**: 
- `patterns.md` — Approved implementation patterns
- `conventions.md` — Style and code standards
- `research/findings/ai-workflow-patterns.md` — Source research