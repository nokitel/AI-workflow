# Research Sources

> Master list of all sources explored for the AI Workflow System project.

## Legend
- 🔍 Exploring — Currently being analyzed
- ✅ Complete — Fully explored, insights captured
- ⏸️ Partial — Some insights captured, more to explore
- 📋 Queued — In queue, not yet explored

---

## GitHub Repositories

### [Personal_AI_Infrastructure](https://github.com/danielmiessler/Personal_AI_Infrastructure)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-17
- **Date Completed**: 2026-01-18
- **Type**: GitHub Repo
- **Relevance**: Very High
- **Author**: Daniel Miessler
- **Summary**: Production-grade personal AI system with 23 packs, 15 hooks, 7-phase Algorithm, and sophisticated goal/memory management.
- **Detailed Findings**: See `research/findings/personal-ai-infrastructure.md`
- **Key Insights**:
  - **The Algorithm**: 7-phase execution (OBSERVE→THINK→PLAN→BUILD→EXECUTE→VERIFY→LEARN)
  - **Ideal State Criteria (ISC)**: Dynamic specifications with source classification (EXPLICIT/INFERRED/IMPLICIT)
  - **Effort Classification**: TRIVIAL→QUICK→STANDARD→THOROUGH→DETERMINED capability scaling
  - **TELOS**: Life operating system for goals, beliefs, lessons, and context management
  - **Hook System**: 15 hooks at 7 lifecycle events for event-driven automation
  - **Three-Temperature Memory**: Hot (session) / Warm (phase-based) / Cold (archive)
  - **Pack Architecture**: Modular, AI-installable capability bundles
  - **Meta-Prompting**: Handlebars templates achieving 65% token reduction
  - **Council/RedTeam**: Multi-agent debate and adversarial analysis patterns
- **Novel Patterns**:
  - ISC tracking with source attribution and verification
  - Effort-based automatic capability scaling
  - Phase-organized warm memory for pattern recognition
  - "Euphoric Surprise" as quality metric
  - URL verification before citation inclusion
  - Extract Alpha methodology (information density over comprehensiveness)
- **Similar To**: Our 4-phase workflow (their 7-phase is more comprehensive)
- **Adopted Patterns**:
  - [x] ISC tracking in planner skill (integrated with isc-tracker skill)
  - [x] User context directory (user_context/goals.md, constraints.md, preferences.md, projects.md)
  - [x] Effort classification system (TRIVIAL → DETERMINED in planner skill)
  - [x] Verification phase with explicit criteria (verify skill)
  - [ ] Hook system architecture (Claude Code hooks - future)
  - [x] Warm memory layer (memory/warm/*.md per phase)

### [humanlayer](https://github.com/humanlayer/humanlayer)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-17
- **Date Completed**: 2026-01-18
- **Type**: GitHub Repo
- **Relevance**: Very High
- **Author**: HumanLayer team
- **Summary**: Production-grade IDE for orchestrating AI coding agents (CodeLayer). 27 slash commands, 6 specialized agents, comprehensive planning and handoff workflows.
- **Detailed Findings**: See `research/findings/humanlayer.md`
- **Key Insights**:
  - **ALWAYS**: Never exceed 60% context rule 
  - **Thoughts System**: Persistent `thoughts/shared/` with plans, handoffs, research (sym-linked across repos)
  - **Specialized Agents**: 6 agents with strict boundaries (locator, analyzer, pattern-finder for code + thoughts)
  - **Command Pipeline**: `/create_plan` → `/iterate_plan` → `/implement_plan` → `/validate_plan`
  - **Handoff Protocol**: Structured session continuity with YAML frontmatter, git context, action items
  - **Parallel Research**: Spawn multiple agents concurrently, synthesize after all complete
  - **Verification Gates**: Automated vs. manual verification distinction, human approval checkpoints
  - **TODO Priority System**: TODO(0-4) + PERF for urgency classification
  - **Strict Agent Boundaries**: "Document only" agents that never suggest improvements
- **Novel Patterns**:
  - `/create_handoff` and `/resume_handoff` for session continuity
  - "Be Skeptical, Be Interactive, Be Thorough" planning principles
  - Aggressive filtering in thoughts-analyzer (include decisions, exclude musing)
  - Founder mode for retroactive ticketing
  - Debug command with parallel log/database/git investigation
- **Similar To**: Our 7-phase workflow, verify skill, decision-checkpoint
- **Adopted Patterns**:
  - [ ] Handoff skill for session continuity
  - [ ] Strict agent boundaries with prohibition lists
  - [ ] Automated vs. manual verification split in verify skill
  - [ ] TODO priority system (TODO(0-4) + PERF)
  - [ ] Resume handoff capability

### [anthropics/skills](https://github.com/anthropics/skills)
- **Status**: 📋 Queued
- **Date Added**: 2026-01-17
- **Type**: GitHub Repo
- **Relevance**: High
- **Author**: Anthropic
- **Summary**: Official repository for Agent Skills, including document creation skills (pptx, xlsx, docx, pdf).
- **Follow-up**:
  - Study official skill format and frontmatter
  - Review document skills as complex skill examples
  - Check skill-creator skill

### [VoltAgent/awesome-claude-skills](https://github.com/VoltAgent/awesome-claude-skills)
- **Status**: 📋 Queued
- **Date Added**: 2026-01-17
- **Type**: GitHub Repo (Curated List)
- **Relevance**: Medium
- **Summary**: Curated collection of Claude Skills and resources.
- **Follow-up**:
  - Scan for skills relevant to workflow/orchestration
  - Note interesting patterns

### [michaelshimeles/ralphy](https://github.com/michaelshimeles/ralphy)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-21
- **Date Completed**: 2026-01-21
- **Type**: GitHub Repo
- **Relevance**: Medium (task orchestration, NOT verification-focused)
- **Author**: Michael Shimeles
- **Summary**: Autonomous AI coding loop that wraps AI CLI tools to run tasks until completion. Focuses on task orchestration and parallel execution. Does NOT implement human-in-the-loop patterns or step-by-step verification.
- **Detailed Findings**: See `research/findings/ralphy-verification-patterns.md`
- **Key Insights**:
  - **Full Autonomy Mode**: Uses `--dangerously-skip-permissions` for all engines
  - **Trust-Based Verification**: Instructs AI to test its own work, trusts exit code
  - **Retry Logic**: Handles transient API/network failures (rate limits, timeouts)
  - **Parallel Execution**: Git worktrees for isolated parallel agents
  - **AI Merge Conflict Resolution**: One actual verification pattern (checks conflicts remain)
  - **Project Auto-Detection**: Detects language/framework from package.json, pyproject.toml, etc.
- **Critical Gaps vs. User Requirements**:
  - NO human-in-the-loop patterns (full auto only)
  - NO step-by-step verification (atomic task execution)
  - NO checkpoint/gate mechanisms
  - NO uncertainty handling (just retry on failure)
  - NO proof that output works (trusts AI self-verification)
- **Patterns Worth Considering**:
  - Retryable error pattern detection
  - Step detection from AI tool calls (could trigger verification)
  - Project auto-detection for smart defaults
- **NOT Adopted**: Full autonomy mode, trust-based verification, atomic tasks without sub-step gates

---

## Articles & Documentation

### [Writing a good CLAUDE.md](https://www.humanlayer.dev/blog/writing-a-good-claude-md)
- **Status**: ✅ Complete
- **Date Added**: 2026-01-17
- **Type**: Article
- **Relevance**: High
- **Summary**: Best practices for CLAUDE.md files from HumanLayer team.
- **Key Insights**:
  - CLAUDE.md is highest leverage point — affects every phase
  - Keep instructions minimal, universally applicable
  - Use agent_docs/ for detailed documentation that Claude reads on-demand
  - LLMs are in-context learners — let them follow existing patterns
  - Don't include code snippets (they become outdated)
- **Applied**: CLAUDE.md structure, agent_docs/ pattern

### [Agent Skills - Claude Code Docs](https://code.claude.com/docs/en/skills)
- **Status**: ⏸️ Partial
- **Date Added**: 2026-01-17
- **Type**: Documentation
- **Relevance**: High
- **Summary**: Official documentation for Claude Code skills.
- **Key Insights**:
  - YAML frontmatter with name/description required
  - Description is key for routing — include trigger keywords
  - allowed-tools frontmatter for capability restriction
  - Project > Personal > Plugin priority order
  - Nested skill discovery in monorepos
- **Follow-up**: Full documentation review

### [Equipping agents for the real world with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)
- **Status**: ✅ Complete
- **Date Added**: 2026-01-17
- **Type**: Article (Anthropic Engineering)
- **Relevance**: High
- **Summary**: Anthropic's engineering blog on Agent Skills architecture.
- **Key Insights**:
  - Skills = organized folders of instructions, scripts, resources
  - Progressive disclosure: name/description → SKILL.md → referenced files → scripts
  - On-demand loading preserves context window
  - Scripts execute without loading into context
  - "Start with evaluation" — identify gaps before building
- **Applied**: Skill structure, progressive disclosure principle

### [How we built our multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system)
- **Status**: ✅ Complete
- **Date Added**: 2026-01-17
- **Type**: Article (Anthropic Engineering)
- **Relevance**: High
- **Summary**: Anthropic's approach to multi-agent orchestration for research.
- **Key Insights**:
  - Orchestrator-worker pattern with lead agent + subagents
  - Teach orchestrator how to delegate with detailed task descriptions
  - Scale effort to query complexity
  - Save plan to Memory for context persistence
  - CitationAgent for processing documents
  - End-state evaluation > turn-by-turn analysis
- **Applied**: Research agent patterns, delegation principles

### [When to Use Claude Code Skills vs Commands vs Agents](https://danielmiessler.com/blog/when-to-use-skills-vs-commands-vs-agents)
- **Status**: ✅ Complete
- **Date Added**: 2026-01-17
- **Type**: Article
- **Relevance**: High
- **Summary**: Daniel Miessler's framework for organizing Claude Code primitives.
- **Key Insights**:
  - Skills = Domain expertise (blogging, research, security)
  - Commands = Workflows nested inside skills
  - Agents = Standalone executors that invoke skills/commands
  - Commands moved from global to skill-specific
  - Agents aren't nested — they're top-level
- **Applied**: Skill organization, command placement

### [Building a Personal AI Infrastructure (PAI)](https://danielmiessler.com/blog/personal-ai-infrastructure)
- **Status**: ⏸️ Partial
- **Date Added**: 2026-01-17
- **Type**: Article
- **Relevance**: High
- **Summary**: Daniel Miessler's comprehensive guide to PAI philosophy and architecture.
- **Key Insights**:
  - "System architecture matters more than model"
  - Use code instead of prompts when possible
  - Only use AI for parts that need intelligence
  - Skills are "permanent capabilities" — encode once
  - ~/.claude/Skills/YourSkill/ structure
- **Follow-up**: Full article deep dive

---

## X/Twitter Threads

### [affaanmustafa: The Shorthand Guide to Everything Claude Code](https://x.com/affaanmustafa/status/2012378465664745795)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-18
- **Date Completed**: 2026-01-18
- **Type**: X Thread
- **Relevance**: Very High
- **Author**: Affaan Mustafa (@affaanmustafa)
- **Summary**: Comprehensive practitioner's guide after 10 months of daily Claude Code usage. Covers skills, commands, hooks, subagents, MCPs, plugins, rules, and context management.
- **Detailed Findings**: See `research/findings/affaanmustafa-claude-code-guide.md`
- **Key Insights**:
  - **Context Window Reality**: 200k becomes ~70k effective with tools loaded
  - **Hook System**: PreToolUse/PostToolUse/Stop for event-driven automation
  - **MCP Management**: 20-30 configured, <10 enabled, <80 tools active
  - **Codemap Pattern**: Auto-generate navigation maps to reduce context burn
  - **Modular Rules**: Split CLAUDE.md into concern-based rules folder
  - **Parallel Workflows**: /fork and git worktrees for multiple Claude instances
  - **Plugin Ecosystem**: LSP, mgrep, hookify for enhanced functionality
  - **Subagent Scoping**: Limited tools = focused execution
- **Novel Patterns**:
  - Hookify plugin for conversational hook creation
  - Codemap updater skill for codebase navigation
  - Per-project MCP disabling for context preservation
  - tmux integration for long-running commands
  - Git worktrees for parallel Claude instances
- **Similar To**: Our skill structure, context management philosophy
- **Gaps Identified** (All Addressed):
  - [x] Hook system — implemented in settings.json
  - [x] MCP integration — documented in agent_docs/mcp-integration.md
  - [x] Plugin ecosystem — documented in agent_docs/plugins.md
  - [x] Modular rules folder — created .claude/rules/
  - [x] Codemap skill — created codemap-updater skill
- **Adopted Patterns**:
  - [x] Hook system architecture (PreToolUse, PostToolUse, Stop, PreCompact)
  - [x] Codemap updater skill
  - [x] Modular rules folder (6 rule files)
  - [x] MCP/Plugin documentation
  - [x] Additional subagents (4 new: build-error-resolver, e2e-runner, refactor-cleaner, doc-updater)

### [ghumare64: Agents 201 - Orchestrating Multiple Agents](https://x.com/ghumare64/status/2012136491133145364)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-19
- **Date Completed**: 2026-01-19
- **Type**: X Thread
- **Relevance**: High
- **Author**: ghumare64
- **Summary**: Comprehensive guide to multi-agent orchestration covering three patterns (Supervisor, Swarm, Hierarchical), communication strategies, memory architecture, and production considerations.
- **Detailed Findings**: See `research/findings/multi-agent-orchestration-patterns.md`
- **Key Insights**:
  - **Three Orchestration Patterns**: Supervisor (3-8 agents), Swarm (peer-to-peer), Hierarchical (10+)
  - **Communication Strategies**: Shared State (start here), Message Passing, Handoffs
  - **Token Economics**: Multi-agent can 10x costs vs single agent
  - **Circuit Breakers**: Stop calling failing agents after N failures
  - **Poison Pills**: Validate output before passing between agents
- **Novel Patterns**:
  - Circuit breaker pattern for agent failure isolation
  - Output validation to prevent poison pill propagation
  - Per-agent token tracking for cost awareness
  - Episodic memory for cross-agent learning
- **Similar To**: Our orchestrator (Supervisor pattern), handoff skill, shared state via files
- **Adoption Recommendations**:
  - [High] Add circuit breaker concept to orchestrator
  - [High] Add output validation between agents
  - [Medium] Document pattern choice explicitly
  - [Medium] Add agent cost estimates

### [rohit4verse: How to build an agent that never forgets](https://x.com/rohit4verse/status/2012925228159295810)
- **Status**: ✅ Complete (Deep Dive)
- **Date Added**: 2026-01-18
- **Date Completed**: 2026-01-18
- **Type**: X Thread
- **Relevance**: Very High
- **Author**: rohit4verse
- **Summary**: Comprehensive guide to building production memory systems for AI agents. Three-layer architecture, conflict resolution, tiered retrieval, memory decay.
- **Detailed Findings**: See `research/findings/context-engineering-memory.md`
- **Key Insights**:
  - **Memory is infrastructure, not a feature**
  - **Three-Layer File-Based Memory**: Resources (raw) → Items (atomic facts) → Categories (evolving summaries)
  - **Write Path**: Extract facts, batch by category, EVOLVE summaries (don't append)
  - **Read Path**: Tiered retrieval (summaries first, drill down if needed)
  - **Conflict Resolution**: Supersede old facts, preserve both for audit
  - **Time-Decay Scoring**: Recent facts beat older ones
  - **Memory Maintenance**: Nightly consolidation, weekly summarization, monthly reflection
  - **Background Reflection**: Detect patterns, generalize into rules automatically
- **Novel Patterns**:
  - Evolving summaries that rewrite (not append)
  - Time-decay formula: `final_score = relevance * (1 / (1 + age_days/30))`
  - Conflict resolution with supersedes/superseded_by links
  - Background 2 AM reflection jobs
- **Adopted Patterns**:
  - [x] Evolving summaries in memory skill
  - [x] Tiered retrieval workflow
  - [x] Fact extraction at session end
  - [x] JSON + Markdown hybrid storage
  - [x] Memory decay rules
  - [x] Reflection job structure

---

## Meta

**Total Sources**: 15
- ✅ Complete: 10
- ⏸️ Partial: 3
- 📋 Queued: 2

**Last Updated**: 2026-01-21

---

## System Improvements From Research

**Skills Added**: 14 (was 12)
- mgrep (semantic search)
- tdd-workflow (test-driven development)

**Agents Added**: 10 (was 8)
- code-reviewer (quality review)
- security-reviewer (OWASP security analysis)

**Enforcement Improvements**:
- Pre-research verification hook
- check-source-exists.sh script
- Pre-action verification loop in intent-discovery