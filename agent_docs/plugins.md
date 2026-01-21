# Plugin Recommendations

> Curated list of Claude Code plugins with context window impact and use cases.

**Last Updated**: 2026-01-18
**Source**: research/findings/affaanmustafa-claude-code-guide.md

---

## Critical Warning: Context Window Impact

Plugins consume context window. The 200k window becomes ~70k effective with too many tools.

**Rules**:
- Install 10-15 plugins maximum
- Enable only 4-5 per session
- Disable unused plugins per project
- Keep total active tools <80

---

## Tier 1: Highly Recommended

These plugins provide significant value with manageable context cost.

### typescript-lsp@claude-plugins-official

**Purpose**: TypeScript language intelligence
**When to Enable**: Any TypeScript/JavaScript project
**Context Cost**: Medium

**Features**:
- Real-time type checking
- Go-to-definition
- Intelligent completions
- Works without IDE open

**Installation**:
```bash
claude plugin install typescript-lsp@claude-plugins-official
```

### hookify@claude-plugins-official

**Purpose**: Create hooks conversationally
**When to Enable**: When modifying hook configuration
**Context Cost**: Low

**Features**:
- Natural language hook creation
- Converts descriptions to JSON
- Validates hook syntax

**Usage**:
```
/hookify "Warn me before any git push to main"
```

### mgrep@Mixedbread-Grep

**Purpose**: Enhanced search (better than ripgrep)
**When to Enable**: Code exploration, debugging
**Context Cost**: Low

**Features**:
- Semantic search
- Web search integration
- Better relevance ranking

**Usage**:
```bash
mgrep "function handleSubmit"  # Local search
mgrep --web "Next.js 15 app router"  # Web search
```

---

## Tier 2: Situationally Useful

Enable based on project needs.

### pyright-lsp@claude-plugins-official

**Purpose**: Python type checking
**When to Enable**: Python projects with type hints
**Context Cost**: Medium

**Features**:
- Static type analysis
- Import resolution
- Error detection

### context7@claude-plugins-official

**Purpose**: Live documentation access
**When to Enable**: Learning new frameworks
**Context Cost**: Medium-High

**Features**:
- Real-time doc fetching
- Version-aware docs
- API reference lookup

**Warning**: Can consume significant context for large doc pages.

### code-simplifier@claude-plugins-official

**Purpose**: Complexity reduction suggestions
**When to Enable**: Refactoring sessions
**Context Cost**: Low

### commit-commands@claude-code-plugins

**Purpose**: Git workflow automation
**When to Enable**: Heavy git usage
**Context Cost**: Low

**Features**:
- Conventional commit formatting
- PR templates
- Branch management

### pr-review-toolkit@claude-code-plugins

**Purpose**: Pull request automation
**When to Enable**: PR review workflows
**Context Cost**: Medium

---

## Tier 3: Specialized Use

Only enable when specifically needed.

### security-guidance@claude-code-plugins

**Purpose**: Security vulnerability detection
**When to Enable**: Security audits
**Context Cost**: Medium

### frontend-design@claude-code-plugins

**Purpose**: UI/UX patterns and guidelines
**When to Enable**: Frontend development
**Context Cost**: Medium

### feature-dev@claude-code-plugins

**Purpose**: Feature development workflow
**When to Enable**: New feature implementation
**Context Cost**: Medium

### ralph-wiggum@claude-code-plugins

**Purpose**: Loop automation
**When to Enable**: Repetitive tasks
**Context Cost**: Low

---

## Installation and Management

### Install Plugin

```bash
# Add marketplace
claude plugin marketplace add https://github.com/marketplace-url

# Install from marketplace
claude plugin install plugin-name@marketplace
```

### View Installed Plugins

```bash
/plugins
```

### Enable/Disable Per Project

In project's `.claude.json`:
```json
{
  "disabledPlugins": [
    "context7@claude-plugins-official",
    "frontend-design@claude-code-plugins"
  ]
}
```

### Check Context Impact

```bash
/statusline  # Shows context % including tool overhead
```

---

## Plugin vs Native Tool Decision

| Need | Use Plugin | Use Native |
|------|------------|------------|
| Type checking | typescript-lsp | -- |
| Code search | mgrep | Grep tool |
| File reading | -- | Read tool |
| Web search | mgrep --web | WebSearch |
| Git operations | commit-commands | Bash |

**Rule**: If native tool does the job, skip the plugin.

---

## Context Budget Template

```markdown
## Session Plugin Budget

**Target**: <80 tools active

### Always Enabled
- typescript-lsp (if TS project)
- hookify

### Enabled for This Session
- [plugin based on task]

### Disabled
- context7 (not learning)
- frontend-design (backend work)
- security-guidance (not auditing)

**Estimated Tool Count**: ~60
```

---

*Plugins are powerful but expensive. Enable only what you need.*
