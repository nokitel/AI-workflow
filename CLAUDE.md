# AI Workflow System — CLAUDE.md

> This is a meta-system: an AI workflow designed to help you and Claude Code build anything efficiently by researching, planning, executing, and learning together.

## Critical Rule: 60% Context Limit

**NEVER exceed 60% of context window.** This is non-negotiable.

When approaching the limit:
- Use `handoff` skill to preserve context
- Split work across phases
- Start fresh conversation

This prevents hallucination and maintains accuracy. If you feel context getting heavy, create a handoff document immediately.

## Mandatory Session Lifecycle

**CRITICAL**: Every session MUST follow the session-lifecycle skill protocols.

### Session Start (Bootstrap)
Before ANY work begins, complete these steps:
1. Check for active handoffs in `memory/handoffs/`
2. Load relevant memory categories (tiered retrieval — summaries first)
3. Create session entry in `audit/log.md`
4. Initialize hot memory with session goals

### Session End (Teardown)
Before session ends, complete these steps:
1. Extract facts from session to `memory/facts/facts.json`
2. Evolve category summaries (rewrite, don't append)
3. Close audit session entry with statistics
4. Create handoff if work incomplete or context >50%

### Verification Loop
Each step must be verified before proceeding:
```
For each protocol step:
  Execute step
  Verify completion
  If FAIL: Resolve before continuing
  If PASS: Proceed to next step
```

**Enforcement**: These are not suggestions — they are mandatory. The `session-lifecycle` skill provides checklists and templates.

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

## Full Traceability System

**CRITICAL**: Every action, decision, assumption, and outcome must be tracked for auditability.

### Audit Logging (Always Active)

Use `audit-tracker` skill automatically on ALL tasks:

| Event | Action | Format |
|-------|--------|--------|
| Session start | Create session entry | MD + JSON |
| Every file edit | Log action with reasoning | MD + JSON |
| Every decision | Log options, choice, rationale | MD + JSON |
| Every assumption | Log with confidence, basis | MD + JSON |
| Every failure | Log root cause, lesson | MD + JSON |
| Session end | Summarize statistics | MD + JSON |

### What Gets Logged

- **Actions**: File edits, command executions, tool invocations
- **Decisions**: Choices between options with rationale
- **Assumptions**: Inferred requirements with confidence basis
- **Failures**: What went wrong and lessons learned
- **Learnings**: Insights promoted to memory

### Provenance Requirement

Every skill, rule, and pattern must include provenance:
- Where it came from (research source)
- When it was created
- What decisions led to it
- When/why it was updated

### Audit Query Locations

| Query | Location |
|-------|----------|
| "What happened in session X?" | `audit/sessions/X.md` |
| "Why was this decision made?" | `audit/decisions/` |
| "Did assumption X prove correct?" | `audit/assumptions/` |
| "What failures have we had?" | `audit/failures/` |
| "How has topic X evolved?" | `audit/topics/X.md` |
| "Machine queries" | `audit/data/*.json` |

## Context-Efficient Memory System

**CRITICAL**: Memory is infrastructure, not a feature. Keep context small and accurate.

### Core Principles

1. **Extract facts, not transcripts**: Store atomic knowledge, not conversation logs
2. **Evolve summaries, don't append**: Summaries are rewritten to reflect current truth
3. **Tiered retrieval**: Load summaries first, drill down only if needed
4. **Time-decay scoring**: Recent facts beat older ones
5. **Memory decay**: Prune stale, archive superseded, promote hot

### Session Workflow

| Phase | Memory Action |
|-------|---------------|
| **Session Start** | Load relevant category summaries via tiered retrieval |
| **During Session** | Write to hot memory (scratch) |
| **Session End** | Extract facts → Evolve summaries → Clear hot |
| **Weekly** | Re-evolve summaries, prune 90-day stale facts |
| **Monthly** | Reflection job: detect patterns, generalize rules |

### Tiered Retrieval (Save Tokens)

```
Task arrives
    │
    ▼
Select relevant categories (not all!)
    │
    ▼
Load summaries ONLY
    │
    ▼
Sufficient? ──YES──▶ STOP (save tokens!)
    │
    NO
    ▼
Drill down to facts.json
```

### Evolving Summaries

When new facts are learned, summaries are **rewritten**:

```markdown
Before: "User prefers Python for scripting"
New fact: "User switched to Rust"
After: "User prefers Rust for scripting, having switched from Python in Jan 2026"
```

Old info is contextualized, not deleted.

## File Organization

```
.claude/
├── skills/           # Reusable domain expertise (14 skills)
│   ├── audit-tracker/    # Full traceability logging
│   ├── codemap-updater/  # Codebase navigation maps
│   ├── decision-checkpoint/
│   ├── handoff/
│   ├── intent-discovery/
│   ├── isc-tracker/
│   ├── knowledge-synthesis/
│   ├── memory/
│   ├── mgrep/            # Enhanced semantic search
│   ├── planner/
│   ├── research-tracker/
│   ├── session-lifecycle/ # MANDATORY bootstrap/teardown protocols
│   ├── tdd-workflow/     # Test-driven development
│   └── verify/
├── agents/           # Specialized agents (10 agents)
│   ├── orchestrator.md
│   ├── researcher.md
│   ├── system-improver.md
│   ├── red-team.md
│   ├── build-error-resolver.md
│   ├── code-reviewer.md      # Quality review
│   ├── security-reviewer.md  # Security analysis
│   ├── e2e-runner.md
│   ├── refactor-cleaner.md
│   └── doc-updater.md
├── rules/            # Modular rules (always loaded)
│   ├── security.md
│   ├── coding-style.md
│   ├── testing.md
│   ├── git-workflow.md
│   ├── agents.md
│   └── performance.md
├── commands/         # Quick-invoke workflows
└── settings.json     # Configuration + hooks + MCPs

agent_docs/           # Detailed documentation (read on-demand)
├── architecture.md
├── patterns.md
├── conventions.md
└── decisions.md

research/             # Research artifacts
├── sources.md        # Master list of explored sources
├── findings/         # Synthesized knowledge by topic
└── queue.md          # Sources to explore next

memory/               # Comprehensive memory system
├── hot/              # Current session context (cleared at start)
├── facts/            # Atomic facts in JSON (queryable)
│   └── facts.json    # All extracted facts with metadata
├── categories/       # Evolving summaries (rewritten, not appended)
│   ├── coding.md     # Language and tool preferences
│   ├── communication.md  # Interaction preferences
│   ├── project.md    # Current project context
│   ├── decisions.md  # Key decisions summary
│   └── constraints.md    # Rules and limitations
├── warm/             # Phase-specific learnings
├── cold/             # Permanent validated insights
└── handoffs/         # Session continuity documents

audit/                # Full traceability system
├── log.md            # Append-only master log
├── sessions/         # Per-session activity logs
├── decisions/        # Linked decision entries
├── assumptions/      # Assumption registry with outcomes
├── failures/         # Failure registry with lessons
├── topics/           # Topic-based timeline views
└── data/             # JSON files for machine queries
```

## Agents Available

Read `/.claude/agents/{name}.md` for full details:

| Agent | Purpose |
|-------|---------|
| `orchestrator` | Coordinates multi-agent workflows, batch research |
| `researcher` | Explores sources, extracts patterns and insights |
| `system-improver` | Implements improvements based on research findings |
| `red-team` | Challenges plans and implementations to catch flaws |
| `build-error-resolver` | Diagnoses and fixes build/compilation errors |
| `code-reviewer` | Quality and correctness review |
| `security-reviewer` | Security vulnerability analysis (OWASP focus) |
| `e2e-runner` | Runs E2E tests, analyzes failures, reports coverage |
| `refactor-cleaner` | Removes dead code, unused deps, cleans codebase |
| `doc-updater` | Keeps documentation synchronized with code changes |

## Skills Available

Read `/.claude/skills/{name}/SKILL.md` before using:

| Skill | When to Use |
|-------|-------------|
| `session-lifecycle` | **MANDATORY** — bootstrap at session start, teardown at session end |
| `audit-tracker` | **Always active** — tracking all actions, decisions, assumptions, failures |
| `codemap-updater` | Generate/update codebase navigation maps to reduce context burn |
| `decision-checkpoint` | Presenting choices to user at decision points |
| `handoff` | Creating session continuity documents |
| `intent-discovery` | Uncovering what users actually need (said vs. meant vs. need) |
| `isc-tracker` | Tracking requirements for STANDARD+ tasks |
| `knowledge-synthesis` | Converting findings into reusable skills/docs |
| `memory` | Managing hot/warm/cold memory system |
| `mgrep` | Enhanced semantic and web search |
| `planner` | Breaking complex tasks into atomic steps |
| `research-tracker` | Logging sources, tracking what's explored vs. new |
| `tdd-workflow` | Test-driven development with red-green-refactor |
| `verify` | Systematic verification of completed work |

## Commands Available

| Command | Usage |
|---------|-------|
| `/research-sources` | Process multiple URLs in batch |
| `/resume-handoff` | Resume work from a handoff document |
| `/codemap` | Generate/refresh codebase navigation map |
| `/refactor-clean` | Clean dead code, unused dependencies |

## Hook System

Hooks are event-driven automations configured in `.claude/settings.json`:

| Hook Type | When Fires | Example Use |
|-----------|------------|-------------|
| `PreToolUse` | Before tool executes | tmux reminder, git push review |
| `PostToolUse` | After tool finishes | Auto-format, console.log warning |
| `Stop` | When Claude finishes | Session-end fact extraction reminder |
| `PreCompact` | Before context compaction | Handoff document reminder |

Current hooks:
- **tmux-reminder**: Warns before long-running npm/cargo/pytest commands
- **git-push-review**: Confirms before pushing to remote
- **typescript-check**: Reminds to run tsc after TS edits
- **console-log-warning**: Warns about console.log in edited files
- **audit-file-edit**: Logs file edits to audit system
- **session-end-audit**: Reminds to extract facts at session end

## Modular Rules

Rules in `.claude/rules/` are always loaded and define mandatory practices:

| Rule File | Covers |
|-----------|--------|
| `security.md` | Secrets, input validation, command execution |
| `coding-style.md` | Immutability, file size, code quality |
| `testing.md` | TDD, coverage, test quality |
| `git-workflow.md` | Commits, branches, PRs |
| `agents.md` | When/how to delegate to agents |
| `performance.md` | Context management, model selection |

## Plugin & MCP Management

See `agent_docs/plugins.md` and `agent_docs/mcp-integration.md` for details.

**Critical Rules**:
- Keep <80 tools active (200k context becomes ~70k with tools)
- Configure 20-30 MCPs, enable <10 per project
- Install 10-15 plugins, enable 4-5 per session
- Disable unused MCPs/plugins per project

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

## Pre-Research Verification (MANDATORY)

**CRITICAL**: Before analyzing ANY external source (URL, repo, article), you MUST verify it hasn't already been researched.

### Verification Steps

1. **STOP** — Do not start analysis immediately
2. **CHECK** — Search `research/sources.md` for the URL
3. **RUN** — `.claude/scripts/check-source-exists.sh <url>`
4. **IF EXISTS** — Read existing findings in `research/findings/`, ask user what's NEW to explore
5. **IF NEW** — Invoke `/research-tracker` skill and follow its protocol

### Why This Matters

Duplicate research wastes context, creates conflicting findings, and indicates a system enforcement failure. This verification is mechanism-based, not just documentation-based.

### Pre-Action Self-Check

Before executing any task, ask yourself:
- Have I checked for existing work on this topic?
- Am I about to duplicate something?
- What verification step am I skipping?

If unsure, **STOP and verify** before proceeding.

## Anti-Patterns to Avoid

- Starting implementation before planning
- Making assumptions instead of asking
- Outputting text instead of creating files
- Monolithic prompts — keep instructions focused
- Duplicating knowledge — use references
- Ignoring research phase for "simple" tasks
- Exceeding 60% context without handoff
- **Researching a source without checking sources.md first**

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
