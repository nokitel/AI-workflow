# Research Findings: The Shorthand Guide to Everything Claude Code

> Deep dive analysis of @affaanmustafa's comprehensive Claude Code setup guide.

**Source**: [X Thread](https://x.com/affaanmustafa/status/2012378465664745795)
**Author**: Affaan Mustafa (@affaanmustafa)
**Date Analyzed**: 2026-01-18
**Relevance**: Very High

---

## Executive Summary

This is a practitioner's guide from 10 months of daily Claude Code usage. It covers the full stack: skills, commands, hooks, subagents, MCPs, plugins, rules, and context management. The author won the Anthropic x Forum Ventures hackathon, demonstrating production-grade usage.

**Key Takeaway**: Context window management is the critical constraint. The 200k window becomes ~70k effective with too many tools. The author's rule: 20-30 MCPs configured, but <10 enabled and <80 tools active.

---

## Core Concepts Extracted

### 1. Skills vs Commands vs Rules

| Primitive | Location | Purpose | Scope |
|-----------|----------|---------|-------|
| **Skills** | `~/.claude/skills/` | Broader workflow definitions | Domain expertise |
| **Commands** | `~/.claude/commands/` | Quick executable prompts | Slash-invokable |
| **Rules** | `~/.claude/rules/` | Best practices ALWAYS followed | Global constraints |

**Key Insight**: Skills and commands can be **chained** in a single prompt.
```
/refactor-clean  # Then
/tdd             # Then
/e2e
```

### 2. Hook System (Event-Driven Automation)

Hooks are trigger-based automations tied to tool calls and lifecycle events.

| Hook Type | When Fires | Example Use |
|-----------|------------|-------------|
| `PreToolUse` | Before tool executes | Validation, reminders |
| `PostToolUse` | After tool finishes | Formatting, feedback |
| `UserPromptSubmit` | When user sends message | Input processing |
| `Stop` | When Claude finishes responding | Final checks |
| `PreCompact` | Before context compaction | State preservation |
| `Notification` | Permission requests | User alerts |

**Production Hooks from Author**:

```json
{
  "PreToolUse": [
    // tmux reminder for long-running commands
    { "matcher": "npm|pnpm|yarn|cargo|pytest", "hooks": ["tmux reminder"] },
    // Block unnecessary .md file creation
    { "matcher": "Write && .md file", "hooks": ["block unless README/CLAUDE"] },
    // Review before git push
    { "matcher": "git push", "hooks": ["open editor for review"] }
  ],
  "PostToolUse": [
    // Auto-format JS/TS with Prettier
    { "matcher": "Edit && .ts/.tsx/.js/.jsx", "hooks": ["prettier --write"] },
    // TypeScript check after edits
    { "matcher": "Edit && .ts/.tsx", "hooks": ["tsc --noEmit"] },
    // Warn about console.log
    { "matcher": "Edit", "hooks": ["grep console.log warning"] }
  ],
  "Stop": [
    // Audit for console.logs before session ends
    { "matcher": "*", "hooks": ["check modified files for console.log"] }
  ]
}
```

**Novel Pattern**: Use `hookify` plugin to create hooks conversationally instead of writing JSON manually.

### 3. Subagent Architecture

Subagents are delegated processes with limited scopes. They can:
- Run in background or foreground
- Free up context for main agent
- Be sandboxed with specific tool permissions
- Execute a subset of skills autonomously

**Author's Subagent Structure**:
```
~/.claude/agents/
  planner.md           # Feature implementation planning
  architect.md         # System design decisions
  tdd-guide.md         # Test-driven development
  code-reviewer.md     # Quality/security review
  security-reviewer.md # Vulnerability analysis
  build-error-resolver.md
  e2e-runner.md        # Playwright tests
  refactor-cleaner.md  # Dead code removal
  doc-updater.md       # Keep docs synced
```

### 4. Context Window Management (CRITICAL)

**The Problem**: 200k context window becomes ~70k effective with too many tools enabled.

**The Solution**:
- Have 20-30 MCPs in config, but keep <10 enabled
- Keep <80 tools active
- Disable unused MCPs per project
- Watch plugins too — they consume context

**Author's Approach**:
```json
// In ~/.claude.json under projects.[path].disabledMcpServers
disabledMcpServers: [
  "playwright",
  "cloudflare-workers-builds",
  "cloudflare-workers-bindings",
  "cloudflare-observability",
  "cloudflare-docs",
  "clickhouse",
  "AbletonMCP",
  "context7",
  "magic"
]
```

Result: 14 MCPs configured, ~5-6 enabled per project.

### 5. MCP Server Configuration

MCPs connect Claude to external services with prompt-driven wrappers.

**Author's MCP Stack**:
| MCP | Purpose |
|-----|---------|
| `github` | GitHub integration |
| `firecrawl` | Web scraping |
| `supabase` | Database access |
| `memory` | Persistent memory |
| `sequential-thinking` | Chain-of-thought |
| `vercel` | Deployment |
| `railway` | Deployment |
| `cloudflare-*` | Edge compute |
| `clickhouse` | Analytics DB |

### 6. Plugin Ecosystem

Plugins package tools for easy installation. Types:
- Skill + MCP combined
- Hooks/tools bundled
- LSP plugins for type checking

**Author's Key Plugins**:
| Plugin | Purpose |
|--------|---------|
| `typescript-lsp` | TS intelligence |
| `pyright-lsp` | Python type checking |
| `hookify` | Create hooks conversationally |
| `mgrep` | Better search than ripgrep |
| `ralph-wiggum` | Loop automation |
| `frontend-design` | UI/UX patterns |
| `commit-commands` | Git workflow |
| `security-guidance` | Security checks |
| `pr-review-toolkit` | PR automation |
| `context7` | Live documentation |

**LSP Plugins**: Particularly useful when running Claude Code outside editors — gives real-time type checking without IDE.

### 7. Rules Structure

Two approaches:
1. **Single CLAUDE.md** — Everything in one file
2. **Rules folder** — Modular `.md` files by concern

**Author's Rules Structure**:
```
~/.claude/rules/
  security.md      # Mandatory security checks
  coding-style.md  # Immutability, file size limits
  testing.md       # TDD, 80% coverage
  git-workflow.md  # Conventional commits
  agents.md        # Subagent delegation rules
  patterns.md      # API response formats
  performance.md   # Model selection (Haiku vs Sonnet vs Opus)
  hooks.md         # Hook documentation
```

**Example Rules**:
- No emojis in codebase
- Refrain from purple hues in frontend
- Always test code before deployment
- Prioritize modular code over mega-files
- Never commit console.logs

### 8. Parallel Workflows

**Techniques**:
| Technique | When to Use |
|-----------|-------------|
| `/fork` | Non-overlapping tasks in parallel |
| Git Worktrees | Overlapping parallel Claudes without conflicts |
| `tmux` | Long-running commands, log streaming |

**Git Worktrees Pattern**:
```bash
git worktree add ../feature-branch feature-branch
# Now run separate Claude instances in each worktree
```

### 9. Codemap Pattern

Skills can update codemaps at checkpoints — a way for Claude to quickly navigate the codebase without burning context on exploration.

```
~/.claude/skills/codemap-updater.md
```

**Novel Pattern**: Auto-generate navigation maps instead of loading full codebase context.

### 10. Useful Commands

| Command | Purpose |
|---------|---------|
| `/rewind` | Go back to previous state |
| `/statusline` | Customize with branch, context %, todos |
| `/checkpoints` | File-level undo points |
| `/compact` | Manually trigger context compaction |
| `/fork` | Fork conversations for parallel work |
| `/plugins` | Navigate to MCPs and plugins |
| `/mcp` | MCP management |
| `/mgrep` | Better search |

### 11. Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+U` | Delete entire line |
| `!` | Quick bash command prefix |
| `@` | Search for files |
| `/` | Initiate slash commands |
| `Shift+Enter` | Multi-line input |
| `Tab` | Toggle thinking display |
| `Esc Esc` | Interrupt Claude / restore code |

---

## Comparison with Our System

### What We Have vs What Article Describes

| Feature | Our System | Article | Gap Analysis |
|---------|------------|---------|--------------|
| **Skills** | 10 skills in `.claude/skills/` | Similar structure | Aligned |
| **Commands** | 2 commands | Multiple slash commands | Could expand |
| **Hooks** | Documented but not implemented | Full hook system | **Gap: Need hooks** |
| **Subagents** | 4 agents (orchestrator, researcher, system-improver, red-team) | 9 specialized agents | Could add more |
| **Rules** | Single CLAUDE.md + agent_docs/ | Modular rules folder | Could modularize |
| **MCPs** | Not implemented | 14 MCPs, ~5-6 active | **Gap: Need MCPs** |
| **Plugins** | Not implemented | 14 plugins | **Gap: Need plugins** |
| **Context Management** | 60% limit rule | 70k effective, <80 tools | Aligned philosophy |
| **Memory** | Three-temperature + facts.json | memory MCP server | We have richer custom memory |
| **Traceability** | Full audit system | Not mentioned | **We're ahead** |

### Novel Patterns Worth Adopting

1. **Codemap Updater Skill**
   - Auto-generate codebase navigation maps
   - Update at checkpoints
   - Reduces context burn on exploration

2. **Hook System Implementation**
   - PreToolUse for validation/reminders
   - PostToolUse for auto-formatting
   - Stop for final audits

3. **Modular Rules Folder**
   - Split CLAUDE.md into concern-based files
   - Easier to maintain and update

4. **MCP for External Services**
   - GitHub integration
   - Database access
   - Deployment platforms

5. **LSP Plugins**
   - Real-time type checking
   - Works without IDE open

6. **Git Worktrees for Parallel Work**
   - Multiple Claude instances
   - No conflict between branches

7. **Custom Statusline**
   - Branch, context %, todos visible
   - Better session awareness

8. **Command Chaining**
   - `/refactor-clean` then `/tdd` then `/e2e`
   - Workflow automation

---

## Patterns to Adopt (Priority Order)

### High Priority

1. **Hook System** (addresses automation gap)
   - Implement PreToolUse for tmux reminders
   - Implement PostToolUse for auto-formatting
   - Implement Stop for session-end audits
   - Use hookify plugin for conversational creation

2. **Codemap Skill** (addresses context burn)
   - Auto-generate navigation maps
   - Update at phase transitions
   - Reference instead of loading full codebase

3. **Modular Rules** (addresses maintainability)
   - Split CLAUDE.md into rules folder
   - security.md, testing.md, git-workflow.md, etc.

### Medium Priority

4. **Additional Subagents**
   - `build-error-resolver.md`
   - `e2e-runner.md`
   - `refactor-cleaner.md`
   - `doc-updater.md`

5. **Plugin Investigation**
   - Evaluate mgrep for better search
   - Evaluate LSP plugins for type checking
   - Evaluate hookify for hook creation

6. **MCP Integration**
   - Start with github MCP
   - Add memory MCP (complement our custom memory)
   - Add sequential-thinking MCP

### Lower Priority

7. **Git Worktrees Documentation**
   - Document parallel Claude workflow
   - Add to conventions.md

8. **Custom Statusline**
   - Configure branch, context %, todos display

9. **Command Expansion**
   - `/refactor-clean`
   - `/tdd`
   - `/e2e`
   - `/test-coverage`

---

## Key Takeaways

1. **Context is precious** — The 200k window is actually ~70k with tools. Aggressive disabling is necessary.

2. **Hooks enable automation** — PreToolUse/PostToolUse/Stop provide trigger-based workflows we lack.

3. **Modular > Monolithic** — Rules folder beats single CLAUDE.md for maintainability.

4. **Codemaps save context** — Generate navigation maps instead of loading full codebase.

5. **Parallel workflows exist** — /fork and git worktrees enable multiple Claude instances.

6. **Plugins are mature** — LSP, search, workflow plugins are production-ready.

7. **MCPs connect external services** — GitHub, databases, deployments via MCP protocol.

---

## Implementation Roadmap

### Phase 1: Hooks (Immediate)
1. Create `.claude/settings.json` with hook configuration
2. Implement PreToolUse hooks for bash command reminders
3. Implement PostToolUse hooks for formatting
4. Implement Stop hooks for session-end audits

### Phase 2: Codemap (Short-term)
1. Create codemap-updater skill
2. Define codemap format
3. Integrate with phase transitions

### Phase 3: Modular Rules (Short-term)
1. Create `.claude/rules/` directory
2. Split CLAUDE.md into concern-based files
3. Test loading behavior

### Phase 4: MCP/Plugin Exploration (Medium-term)
1. Evaluate plugin marketplace
2. Test mgrep, hookify, LSP plugins
3. Configure GitHub MCP
4. Document findings

---

*This guide represents 10 months of production usage. The hook system and context management strategies are the most immediately actionable for our system.*
