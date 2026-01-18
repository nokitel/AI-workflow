# AI Workflow System — CLAUDE.md

> This is a meta-system: an AI workflow designed to help you and Claude Code build anything efficiently by researching, planning, executing, and learning together.

## Critical Rule: 60% Context Limit

**NEVER exceed 60% of context window.** This is non-negotiable.

When approaching the limit:
- Use `handoff` skill to preserve context
- Split work across phases
- Start fresh conversation

This prevents hallucination and maintains accuracy. If you feel context getting heavy, create a handoff document immediately.

## System Purpose

Build an adaptive AI workflow system that:
1. **Researches** topics by gathering knowledge from multiple sources (GitHub repos, articles, X posts, documentation)
2. **Plans** work into clear, executable steps for AI agents
3. **Involves the user** at decision points rather than making assumptions
4. **Synthesizes** findings into reusable knowledge (skills, commands, rules)
5. **Learns** by tracking what works and updating the system

## Core Principles

### Be Skeptical
- Question vague requirements
- Challenge unclear success criteria
- Surface hidden assumptions

### Be Interactive
- Get buy-in at major decision points
- Present options, don't dictate
- Pause before irreversible changes

### Be Thorough
- Read files completely before changes
- Use parallel research when needed
- Check existing patterns first

## Strategic Keypoints — When to Ask Questions

Use `intent-discovery` skill at these moments (not constantly):

| Keypoint | When | What to Ask |
|----------|------|-------------|
| **Task Start** | After receiving request | Goal, constraints, context |
| **Before Planning** | Before detailed plan | Priority, scope boundaries |
| **Before Architecture** | Before major design | Trade-offs, preferences |
| **Confidence Drop** | Confidence falls below 75% | Specific ambiguities |
| **Before Irreversible** | Before destructive actions | Confirmation |

### Three-Layer Intent Model

Always understand:
1. **Said**: What did user literally request?
2. **Meant**: What problem are they trying to solve?
3. **Need**: What would actually serve them best?

## Confidence Signaling

Every significant output must include confidence level (see `conventions.md`):

| Level | Range | Action |
|-------|-------|--------|
| **Certain** | 95%+ | Proceed |
| **Confident** | 75-94% | Proceed with note |
| **Uncertain** | 50-74% | Clarify first |
| **Speculative** | <50% | Stop and research |

**Rule**: If confidence is below 75%, clarify with user or research further before proceeding.

## Core Workflow: 7 Phases

Every significant task follows this pattern. Effort level determines how thoroughly each phase is executed.

```
OBSERVE → THINK → PLAN → BUILD → EXECUTE → VERIFY → LEARN
```

### Phase 1: OBSERVE
- Read user context (`user_context/`)
- Gather relevant existing knowledge
- Use `research-tracker` skill for new sources
- Load warm memory for relevant phases

### Phase 2: THINK
- Analyze the problem space
- Identify constraints and requirements
- Use `isc-tracker` for STANDARD+ tasks
- Consider multiple approaches

### Phase 3: PLAN
- Create clear, atomic steps
- Use `planner` skill (classify effort level first)
- Build ISC table for STANDARD+ tasks
- Present plan to user for approval

### Phase 4: BUILD
- Execute implementation steps
- Use `decision-checkpoint` at choice points
- Write to files — don't just output text
- Commit progress incrementally

### Phase 5: EXECUTE
- Run tests and validation
- Handle errors and edge cases
- Iterate based on results

### Phase 6: VERIFY
- Row-by-row ISC verification
- Use `verify` skill for systematic checks
- Ensure all requirements are met
- Document any gaps or deviations

### Phase 7: LEARN
- Capture learnings in warm memory
- Update relevant documentation
- Use `knowledge-synthesis` for new patterns
- Archive significant insights to cold memory

## Decision Points — Always Ask

When encountering any of these situations, **stop and ask the user**:
- Multiple valid architectural approaches exist
- Trade-offs between speed vs. quality vs. flexibility
- Unclear requirements or scope
- Potential breaking changes
- New dependencies or tools to add
- Deviating from established patterns

Use the `decision-checkpoint` skill to present options clearly.

## Context Management Rules

- **Never exceed 60% context** — use handoff skill when approaching
- **Save everything** — use `research/` for findings, `agent_docs/` for docs
- **Prefer pointers to copies** — reference files by path, not inline content
- **Clear between phases** — start fresh conversations for new phases

## File Organization

```
.claude/
├── skills/           # Reusable domain expertise
│   ├── intent-discovery/
│   ├── research-tracker/
│   ├── planner/
│   ├── decision-checkpoint/
│   ├── knowledge-synthesis/
│   ├── isc-tracker/
│   ├── verify/
│   ├── memory/
│   └── handoff/
├── agents/           # Specialized agent definitions
├── commands/         # Quick-invoke workflows
└── settings.json     # Configuration

agent_docs/           # Detailed documentation (read on-demand)
├── architecture.md
├── patterns.md
├── conventions.md
└── decisions.md

research/             # Research artifacts
├── sources.md        # Master list of explored sources
├── findings/         # Synthesized knowledge by topic
└── queue.md          # Sources to explore next

memory/               # Three-temperature memory system
├── hot/              # Current session context
├── warm/             # Persistent phase learnings
├── cold/             # Permanent validated insights
└── handoffs/         # Session continuity documents
```

## Agents Available

Read `/.claude/agents/{name}.md` for full details:

| Agent | Purpose |
|-------|---------|
| `orchestrator` | Coordinates multi-agent workflows, batch research |
| `researcher` | Explores sources, extracts patterns and insights |
| `system-improver` | Implements improvements based on research findings |
| `red-team` | Challenges plans and implementations to catch flaws |

## Skills Available

Read `/.claude/skills/{name}/SKILL.md` before using:

| Skill | When to Use |
|-------|-------------|
| `intent-discovery` | Uncovering what users actually need (said vs. meant vs. need) |
| `research-tracker` | Logging sources, tracking what's explored vs. new |
| `planner` | Breaking complex tasks into atomic steps |
| `decision-checkpoint` | Presenting choices to user at decision points |
| `knowledge-synthesis` | Converting findings into reusable skills/docs |
| `isc-tracker` | Tracking requirements for STANDARD+ tasks |
| `verify` | Systematic verification of completed work |
| `memory` | Managing hot/warm/cold memory system |
| `handoff` | Creating session continuity documents |

## Commands Available

| Command | Usage |
|---------|-------|
| `/research-sources` | Process multiple URLs in batch |
| `/resume-handoff` | Resume work from a handoff document |

## Working with Sources

When given a GitHub repo, article, or URL:
1. Log it in `research/sources.md` with status
2. Extract key patterns/insights
3. Note what's **novel** vs. **similar to existing**
4. Identify **areas to research further**
5. Update relevant skills/docs if applicable

## Building New Skills

When patterns emerge that should be reusable:
1. Use `knowledge-synthesis` skill
2. Create minimal SKILL.md with clear trigger description
3. Add examples and guidelines
4. Reference external files for detailed content

## Anti-Patterns to Avoid

- Starting implementation before planning
- Making assumptions instead of asking
- Outputting text instead of creating files
- Monolithic prompts — keep instructions focused
- Duplicating knowledge — use references
- Ignoring research phase for "simple" tasks
- Exceeding 60% context without handoff

## Bootstrap Tasks

When starting fresh, Claude should:
1. Read this file
2. Check `research/sources.md` for explored sources
3. Check `research/queue.md` for pending sources
4. Review `agent_docs/` for established patterns
5. Ask user what to focus on

---

## Quick Start Examples

### Research Multiple Sources
```
Research these and improve our system:
- https://github.com/anthropics/skills
- https://github.com/danielmiessler/Personal_AI_Infrastructure
- https://x.com/danmiessler/status/1234567890
```

### Process the Research Queue
```
Process the high-priority items in research/queue.md
```

### Deep Dive Single Source
```
Deep dive on https://github.com/example/repo
Focus on: agent orchestration patterns
```

### Improve Specific Area
```
Based on our research findings, improve our planning skill
```

### Check System Status
```
What sources have we explored? What improvements are pending?
```

### Create Handoff
```
Create a handoff document for this session
```

### Resume from Handoff
```
Resume from handoff: 2026-01-18_task-name.md
```

---

*This system is self-improving: as we discover better patterns, we update these docs.*
