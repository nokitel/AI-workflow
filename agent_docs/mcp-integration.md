# MCP Integration Guide

> Model Context Protocol (MCP) servers connect Claude to external services.

**Last Updated**: 2026-01-18
**Source**: research/findings/affaanmustafa-claude-code-guide.md

---

## What is MCP?

MCP (Model Context Protocol) provides prompt-driven wrappers around external services. Unlike direct API calls, MCP allows Claude to interact with services conversationally.

**Key Difference**:
- **API**: You write code to call endpoints
- **MCP**: Claude calls endpoints through natural language

---

## Critical Warning: Context Cost

Each MCP server adds tools to context. More tools = less effective context.

**Rules**:
- Configure 20-30 MCPs maximum
- Enable <10 MCPs per project
- Keep total tools <80
- Disable per project, not globally

---

## Recommended MCP Servers

### Tier 1: High Value

#### github

**Purpose**: GitHub integration
**Use Cases**: PR management, issue tracking, repo exploration

```json
{
  "github": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-github"]
  }
}
```

**Requirements**: `GITHUB_TOKEN` environment variable

**Capabilities**:
- Read/write issues
- Create/review PRs
- Search repositories
- Read file contents

#### memory

**Purpose**: Persistent memory across sessions
**Use Cases**: Long-running projects, preference persistence

```json
{
  "memory": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-memory"]
  }
}
```

**Note**: Complements (doesn't replace) our custom memory skill.

#### sequential-thinking

**Purpose**: Enhanced chain-of-thought reasoning
**Use Cases**: Complex problem solving, multi-step analysis

```json
{
  "sequential-thinking": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
  }
}
```

### Tier 2: Project-Specific

#### supabase

**Purpose**: Database operations
**Use Cases**: Data queries, schema inspection

```json
{
  "supabase": {
    "command": "npx",
    "args": [
      "-y",
      "@supabase/mcp-server-supabase@latest",
      "--project-ref=YOUR_PROJECT_REF"
    ]
  }
}
```

**Requirements**: Supabase project credentials

#### firecrawl

**Purpose**: Web scraping
**Use Cases**: Research, data extraction

```json
{
  "firecrawl": {
    "command": "npx",
    "args": ["-y", "firecrawl-mcp"]
  }
}
```

**Requirements**: Firecrawl API key

### Tier 3: Deployment/Infrastructure

#### vercel

**Purpose**: Vercel deployment platform
**Use Cases**: Deploy, check deployments, manage projects

```json
{
  "vercel": {
    "type": "http",
    "url": "https://mcp.vercel.com"
  }
}
```

#### railway

**Purpose**: Railway deployment platform

```json
{
  "railway": {
    "command": "npx",
    "args": ["-y", "@railway/mcp-server"]
  }
}
```

#### cloudflare-docs

**Purpose**: Cloudflare documentation access

```json
{
  "cloudflare-docs": {
    "type": "http",
    "url": "https://docs.mcp.cloudflare.com/mcp"
  }
}
```

---

## Configuration

### User-Level Configuration

Location: `~/.claude.json`

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
    },
    "memory": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-memory"]
    }
  }
}
```

### Project-Level Disabling

Location: `project/.claude.json`

```json
{
  "disabledMcpServers": [
    "supabase",
    "cloudflare-docs",
    "railway"
  ]
}
```

### Per-Project Enabling

Only enable what the project needs:

| Project Type | Enable | Disable |
|--------------|--------|---------|
| Frontend | github | supabase, railway |
| Backend | github, supabase | vercel |
| Full-stack | github, supabase, vercel | cloudflare |
| Docs site | github, cloudflare-docs | supabase |

---

## MCP Server Types

### Command-Based

Runs a local process:

```json
{
  "server-name": {
    "command": "npx",
    "args": ["-y", "package-name"]
  }
}
```

### HTTP-Based

Connects to remote endpoint:

```json
{
  "server-name": {
    "type": "http",
    "url": "https://service.example.com/mcp"
  }
}
```

### With Environment Variables

```json
{
  "server-name": {
    "command": "npx",
    "args": ["-y", "package-name"],
    "env": {
      "API_KEY": "${API_KEY}"
    }
  }
}
```

---

## Management Commands

```bash
# View MCPs
/mcp

# Or via plugins menu
/plugins  # Scroll to MCP section

# Check which are enabled
# (shown in /plugins output)
```

---

## Troubleshooting

### MCP Not Loading

1. Check command exists: `npx -y package-name --help`
2. Verify environment variables set
3. Check for typos in configuration
4. Review Claude Code logs

### High Context Usage

1. Check `/statusline` for context %
2. Disable unused MCPs
3. Reduce to <10 active MCPs
4. Consider if MCP is necessary

### Authentication Errors

1. Verify API keys/tokens set
2. Check token permissions
3. Regenerate expired tokens
4. Test authentication outside Claude

---

## Context Budget Template

```markdown
## Session MCP Budget

**Total Configured**: 15
**Enabled This Session**: 5

### Active MCPs
| MCP | Reason | Tool Count |
|-----|--------|------------|
| github | PR work | ~15 |
| memory | Persistence | ~5 |
| sequential-thinking | Complex analysis | ~3 |

### Disabled
| MCP | Reason |
|-----|--------|
| supabase | No DB work |
| vercel | Not deploying |
| cloudflare-* | Not using CF |

**Estimated Tool Count**: ~23 from MCPs
```

---

## Our Configuration

Current settings in `.claude/settings.json`:

```json
{
  "mcpServers": {
    "github": { "disabled": true },
    "memory": { "disabled": true },
    "sequential-thinking": { "disabled": true }
  }
}
```

**Status**: Configured but disabled by default. Enable per-project as needed.

---

## Integration with Workflow

### When to Enable MCPs

| Phase | MCPs to Consider |
|-------|------------------|
| OBSERVE | github (for repo context) |
| THINK | sequential-thinking |
| BUILD | github (PR creation) |
| EXECUTE | supabase (if DB work) |
| VERIFY | github (CI status) |

### MCP vs Native Tool

| Task | MCP | Native Alternative |
|------|-----|-------------------|
| Read GitHub issue | github MCP | WebFetch |
| Query database | supabase MCP | Bash with psql |
| Web scraping | firecrawl MCP | WebFetch |
| Memory persistence | memory MCP | Our memory skill |

**Rule**: Use MCP when it provides significantly better UX. Otherwise, native tools work.

---

*MCPs are powerful integrations. Enable thoughtfully, disable aggressively.*
