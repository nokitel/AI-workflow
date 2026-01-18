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

*(None captured yet)*

---

## Meta

**Total Sources**: 11
- ✅ Complete: 6
- ⏸️ Partial: 3
- 📋 Queued: 2

**Last Updated**: 2026-01-18