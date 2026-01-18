# Deep Dive: HumanLayer / CodeLayer

> Comprehensive analysis of HumanLayer's Claude Code infrastructure — command workflows, agent architecture, and best practices for AI-assisted development.

**Source**: https://github.com/humanlayer/humanlayer
**Date Explored**: 2026-01-18
**Status**: Complete Deep Dive
**Relevance**: Very High

---

## Executive Summary

HumanLayer (CodeLayer) is a production-grade IDE for orchestrating AI coding agents. Key innovations include:

1. **Thoughts System** — Persistent knowledge base with plans, handoffs, and research synced across sessions
2. **Specialized Agents** — Purpose-built subagents (locator, analyzer, pattern-finder) with strict boundaries
3. **Command Workflows** — Comprehensive slash commands for planning, implementation, validation, and debugging
4. **Handoff Protocol** — Structured session continuity with full context preservation
5. **Parallel Research** — Spawn multiple investigation agents concurrently, synthesize results
6. **TODO Priority System** — Numerical urgency levels (0-4) for codebase management
7. **Verification Gates** — Automated vs. manual verification distinction with human approval checkpoints

---

## Part 1: Architecture Overview

### 1.1 Repository Structure

```
humanlayer/
├── .claude/
│   ├── agents/           # 6 specialized subagents
│   ├── commands/         # 27 slash commands
│   └── settings.json     # Minimal config
├── hld/                  # Go daemon (REST API, JSON-RPC, session management)
├── hlyr/                 # TypeScript CLI
├── humanlayer-wui/       # Web UI
├── claudecode-go/        # Go SDK
└── thoughts/             # Persistent knowledge base (sym-linked across repos)
    └── shared/
        ├── plans/        # Implementation plans
        ├── handoffs/     # Session continuity documents
        └── research/     # Codebase research findings
```

### 1.2 The Thoughts Pattern

**Key Innovation**: A `thoughts/` directory that serves as persistent AI memory, sym-linked across repositories for shared knowledge.

Structure:
- `thoughts/shared/plans/YYYY-MM-DD-[TICKET]-description.md` — Implementation plans
- `thoughts/shared/handoffs/[TICKET]/YYYY-MM-DD_HH-MM-SS_description.md` — Session handoffs
- `thoughts/shared/research/` — Codebase analysis and discoveries

**Syncing**: `humanlayer thoughts sync` command keeps thoughts synchronized across environments.

**Implication for us**: Our `research/findings/` pattern is similar but could be expanded to include plans and handoffs directories.

---

## Part 2: Agent Architecture

### 2.1 Six Specialized Agents

| Agent | Purpose | Key Constraint |
|-------|---------|----------------|
| `codebase-locator` | Find files by patterns/conventions | Document only, never analyze |
| `codebase-analyzer` | Trace implementation details | Document what IS, not what SHOULD BE |
| `codebase-pattern-finder` | Identify recurring patterns | No suggestions or critiques |
| `thoughts-locator` | Find relevant thought documents | Search historical context |
| `thoughts-analyzer` | Extract actionable insights | Aggressive filtering for value |
| `web-search-researcher` | External research | Only when explicitly requested |

### 2.2 Agent Design Principles

**Strict Role Boundaries**: Each agent has explicit prohibitions:
- "YOUR ONLY JOB IS TO DOCUMENT AND EXPLAIN THE CODEBASE AS IT EXISTS TODAY"
- "You are a documentarian, not a critic or consultant"
- No suggesting improvements, identifying problems, or proposing changes

**Why This Matters**: Prevents agents from scope-creeping into unwanted recommendations. Pure information gathering enables human decision-making.

**Aggressive Filtering** (thoughts-analyzer):
- Include: Firm decisions, non-obvious constraints, concrete specs, real gotchas
- Exclude: Possibility exploration, unsupported musing, superseded info, vague content

### 2.3 Agent Spawning Pattern

Commands spawn multiple agents in parallel:
```
Spawn parallel research agents:
- codebase-locator
- codebase-analyzer
- thoughts-locator
- linear-ticket-reader

Wait for all tasks to complete before synthesizing findings
```

**Pattern**: Research breadth first (parallel), then synthesis (sequential).

---

## Part 3: Command Workflows

### 3.1 The Planning Pipeline

```
/create_plan → /iterate_plan → /implement_plan → /validate_plan
```

#### `/create_plan` — Five-Phase Process

1. **Context Gathering**
   - Read all mentioned files fully (no partial reads)
   - Spawn parallel research agents
   - Present understanding with file:line references
   - Ask only questions code investigation cannot answer

2. **Research & Discovery**
   - Create research todo list
   - Spawn concurrent sub-tasks
   - Present design options with pros/cons

3. **Plan Structure Development**
   - Create outline with phases
   - Get feedback before detailed writing

4. **Detailed Plan Writing**
   - Output to `thoughts/shared/plans/`
   - Template with phases, success criteria, implementation notes

5. **Sync and Review**
   - `humanlayer thoughts sync`
   - Iterate until complete

**Critical Guidelines**:
- **Be Skeptical**: Question vague requirements, verify with code
- **Be Interactive**: Avoid single-shot writing; get buy-in at major steps
- **Be Thorough**: Read completely, use parallel research
- **No Open Questions**: Resolve all uncertainties before finalizing

#### `/implement_plan` — Execution with Gates

- Plans are guidance, not rigid requirements
- "Follow the plan's intent while adapting to what you find"
- Complete each phase fully before advancing
- After each phase: run automated checks, then pause for human verification
- "Phase [N] is ready for manual verification" → wait for authorization

#### `/validate_plan` — Systematic Verification

- Check completion status against plan phases
- Execute automated verification commands
- Assess manual testing requirements
- Document both successes and issues

### 3.2 Success Criteria Pattern

**Two Categories**:
1. **Automated Verification**: `make` commands, tests, linting
2. **Manual Verification**: UI testing, performance checks, user acceptance

This distinction prevents false completion claims from passing tests alone.

### 3.3 Handoff Protocol

#### `/create_handoff` — Session Continuity

Required sections:
- **Task(s)**: Status, phase references, plan documents
- **Critical References**: 2-3 most important files
- **Recent Changes**: Code modifications with file:line syntax
- **Learnings**: Patterns, bug causes, discoveries
- **Artifacts**: Exhaustive file list
- **Action Items & Next Steps**: Concrete resumption steps

YAML frontmatter: date, researcher, git commit, branch, topic, tags, status

#### `/resume_handoff` — Continuing Work

Four steps:
1. Read handoff + spawn verification tasks
2. Synthesize findings, request confirmation
3. Create action plan from handoff items
4. Begin implementation with documented context

**Handles four scenarios**: Clean continuation, diverged codebase, incomplete prior work, stale handoffs

### 3.4 Research Workflow

#### `/research_codebase` — Investigation Without Judgment

Core directive: "Document existing codebases as-is without suggestions, critiques, or improvements unless explicitly requested."

Nine-step process with parallel agent spawning, synthesis, and document generation with YAML frontmatter.

**Output Format**:
- Summary
- Detailed findings with file paths and line numbers
- Architecture notes
- Historical context from thoughts/

#### `/debug` — Investigation Without Editing

Spawns three parallel investigations:
1. **Log Analysis**: Daemon/WUI logs, errors, stack traces
2. **Database Examination**: SQLite queries for anomalies
3. **Git and File State**: Branch, commits, uncommitted changes

Explicit limitation acknowledgment: Cannot access browser console, MCP internal state, or system-level issues.

### 3.5 Other Notable Commands

| Command | Purpose |
|---------|---------|
| `/founder_mode` | Retroactive ticketing for experimental features |
| `/iterate_plan` | Surgical plan refinement |
| `/oneshot` | Single-execution quick tasks |
| `/local_review` | Pre-commit code review |
| `/linear` | Linear issue tracking integration |

---

## Part 4: TODO Priority System

```
TODO(0): Critical — never merge
TODO(1): High — architectural/major issues
TODO(2): Medium — minor bugs, missing features
TODO(3): Low — polish, tests, documentation
TODO(4): Questions — requiring investigation
PERF: Performance optimization opportunities
```

**Pattern**: Numerical priority enables automated scanning and triage.

---

## Part 5: Key Patterns to Adopt

### 5.1 Already Similar to Our System

| Their Pattern | Our Equivalent |
|---------------|----------------|
| thoughts/shared/research/ | research/findings/ |
| Parallel agent spawning | Task tool with subagent_type |
| Phase-based workflow | 7-phase Algorithm |
| Decision checkpoints | decision-checkpoint skill |
| Verification gates | verify skill |

### 5.2 Novel Patterns Worth Adopting

1. **Handoff Protocol**
   - Structured session continuity documents
   - YAML frontmatter with git context
   - Explicit action items for resumption
   - `/resume_handoff` for continuation

2. **Strict Agent Boundaries**
   - "Document only" agents that never suggest
   - Explicit prohibition lists
   - Separation of locating vs. analyzing

3. **Automated vs. Manual Verification Distinction**
   - Two-category success criteria
   - Prevents false completion from tests alone
   - Human gates for acceptance

4. **TODO Priority System**
   - Numerical urgency levels
   - Enables automated triage
   - Clear merge blockers (TODO(0))

5. **Thoughts Sync Pattern**
   - Persistent knowledge base across sessions
   - Sym-linked across repositories
   - CLI sync command

6. **Aggressive Filtering in Analysis**
   - Include only: decisions, constraints, specs, gotchas
   - Exclude: exploration, musing, superseded, vague

### 5.3 Patterns to Consider

| Pattern | Adoption Priority | Notes |
|---------|-------------------|-------|
| Handoff documents | High | Add to our memory system |
| Strict agent boundaries | High | Update agent definitions |
| Automated/manual verification split | High | Enhance verify skill |
| TODO priority system | Medium | Add to conventions |
| Thoughts sync | Medium | Consider for multi-repo scenarios |
| Founder mode (retroactive ticketing) | Low | Niche but clever |

---

## Part 6: Configuration Patterns

### 6.1 Minimal settings.json

Their settings.json is remarkably minimal:
- One allowed bash script
- Disabled MCP servers
- MAX_THINKING_TOKENS: 32000

**Philosophy**: Configuration in commands/agents, not settings.

### 6.2 Command Naming Conventions

Variants for different contexts:
- `create_plan.md` / `create_plan_generic.md` / `create_plan_nt.md`
- `describe_pr.md` / `describe_pr_nt.md` / `ci_describe_pr.md`

The `_nt` suffix appears to indicate "no ticket" variants.

---

## Part 7: Actionable Improvements for Our System

### Immediate (High Priority)

1. **Add Handoff Skill**
   - Create `.claude/skills/handoff/SKILL.md`
   - Templates for session continuity
   - Integration with memory system

2. **Enhance Agent Definitions**
   - Add explicit prohibition lists
   - Separate locator vs. analyzer roles
   - "Document only" constraints

3. **Improve Verify Skill**
   - Split success criteria: automated vs. manual
   - Add human verification gates
   - Template for verification reports

### Near-Term (Medium Priority)

4. **Add TODO Priority System**
   - Document in agent_docs/conventions.md
   - TODO(0-4) + PERF annotations

5. **Enhance Plan Templates**
   - Add phases with implementation notes
   - Include "human confirmation required" gates
   - YAML frontmatter with git context

6. **Add Resume Capability**
   - `/resume_handoff` equivalent
   - Verification of current state vs. documented
   - Handle diverged/stale scenarios

### Future Consideration

7. **Thoughts Directory Pattern**
   - Consider adopting for multi-session continuity
   - Sym-link pattern for multi-repo

---

## Meta

**Research Quality**: High — comprehensive command and agent documentation
**Adoption Complexity**: Medium — mostly additive improvements
**Integration Risk**: Low — patterns complement existing system

---

*HumanLayer demonstrates mature production patterns. Their strict agent boundaries and handoff protocols are particularly valuable for our system.*
