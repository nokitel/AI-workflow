# Decision Log

> Record of significant decisions made during system development.

## Template

```markdown
## YYYY-MM-DD: [Decision Title]

**Decision**: What was decided
**Context**: Why this decision came up
**Options Considered**:
- Option A: Description
- Option B: Description
**Rationale**: Why we chose what we chose
**Impact**: What this affects going forward
**Revisit If**: Conditions that would trigger reconsideration
```

---

## Decisions

### 2026-01-17: Skill Structure

**Decision**: Follow Anthropic's official Agent Skills format with YAML frontmatter

**Context**: Multiple skill formats exist (PAI's format, HumanLayer patterns, Anthropic official). Needed to choose one.

**Options Considered**:
- PAI format: Mature, comprehensive, includes TELOS and complex routing
- HumanLayer pattern: Minimal, focused on CLAUDE.md + agent_docs
- Anthropic official: Standard YAML frontmatter, compatible with Claude Code

**Rationale**: Anthropic's format is the emerging standard and ensures compatibility with Claude Code features. Can adopt useful patterns from others within this structure.

**Impact**: All skills use `---` YAML frontmatter with `name` and `description` required fields.

**Revisit If**: PAI or another format becomes the community standard.

---

### 2026-01-17: 4-Phase Workflow

**Decision**: Adopt Research → Plan → Implement → Validate as core workflow

**Context**: Needed a structured approach to complex tasks that prevents context overflow and ensures user involvement.

**Options Considered**:
- Single continuous session: Simple but context overflow risk
- 2-phase (Plan + Implement): Misses research and validation
- 4-phase with context clearing: More overhead but sustainable

**Rationale**: HumanLayer's experience shows 4-phase with context clearing at boundaries is more reliable for complex tasks. 60% context rule supports this.

**Impact**: All substantial tasks follow this pattern. Phase boundaries are explicit in planning.

**Revisit If**: Context windows grow significantly larger, or better memory persistence emerges.

---

### 2026-01-17: Decision Checkpoint Skill

**Decision**: Create explicit skill for human-in-the-loop decision points

**Context**: Needed consistent way to involve user at decision points without asking too often or too little.

**Options Considered**:
- Inline prompts: No consistency, varies by situation
- Strict approval for everything: Too slow, annoying
- Explicit checkpoints for defined triggers: Consistent, predictable

**Rationale**: Defined triggers (architecture, scope, dependencies, etc.) create predictable user involvement. Skill provides consistent format for presenting options.

**Impact**: User knows when to expect decisions. Claude knows when to stop and ask.

**Revisit If**: User feedback indicates too many or too few checkpoints.

---

### 2026-01-17: Research Directory Structure

**Decision**: Separate sources.md, queue.md, and findings/ directory

**Context**: Needed way to track what's been explored, what's pending, and synthesized knowledge.

**Options Considered**:
- Single file: Simple but unwieldy as sources grow
- Per-source files: Granular but hard to overview
- Structured separation: More files but clear purposes

**Rationale**: Separation allows quick scanning (sources.md), prioritization (queue.md), and deep reference (findings/). Each file has focused purpose.

**Impact**: Research tracking uses three touch points. Status visible in sources.md.

**Revisit If**: Research volume grows beyond what markdown files handle well.

---

### 2026-01-18: Full Traceability System

**Decision**: Implement comprehensive audit logging with dual MD+JSON format, always-on automation, and full provenance tracking.

**Context**: User requested every assumption, decision, and action to be tracked for auditability, learning, and future agent understanding.

**Options Considered**:
- Granularity: Every edit vs. ISC-linked vs. configurable → **Every edit**
- Format: Markdown vs. JSON vs. both → **Both**
- Automation: STANDARD+ only vs. always vs. manual → **Always**
- Priority: Full now vs. iterative vs. research more → **Full now**

**Rationale**: Maximum traceability enables auditing, learning from history, and institutional memory. The overhead is worth the capability.

**Impact**: All sessions now create audit entries. Every action logged. Provenance required on all skills.

**Full Record**: audit/decisions/2026-01-18_traceability-design.md

**Revisit If**: Audit logs become unmanageably large, or simpler approach proves sufficient.

---

## Pending Decisions

- [ ] **Hook System**: Which hooks to implement first (SessionStart, PreToolUse?)
- [ ] **Memory Persistence**: How to maintain state across sessions
- [ ] **Agent Definitions**: Which specialized agents to create
- [ ] **MCP Integration**: How/whether to integrate MCP servers

---

**Last Updated**: 2026-01-18