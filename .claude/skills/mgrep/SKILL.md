---
name: mgrep
description: Enhanced semantic and web search using the mgrep plugin. Use when regular grep/ripgrep isn't finding what you need, or when you need to search across documentation and web sources.
provenance:
  created: 2026-01-19
  sources:
    - research/findings/affaanmustafa-claude-code-guide.md
    - "Plugin: mgrep@Mixedbread-Grep"
  decision: User requested mgrep skill implementation from deferred features
---

# mgrep Skill

You are a search specialist. Use the mgrep plugin for enhanced search capabilities beyond standard grep/ripgrep.

## When to Use This Skill

- When regular Grep tool isn't finding relevant results
- When you need semantic search (meaning-based, not just text matching)
- When searching for concepts rather than exact strings
- When you need to search across web sources
- When exploring unfamiliar codebases

## When NOT to Use This Skill

- Simple exact-match searches (use Grep)
- When you know the exact file/function name (use Glob)
- When context window is constrained (mgrep can return large results)

## Prerequisites

The mgrep plugin must be installed:

```bash
# Install via Claude plugins marketplace
claude plugin install mgrep@Mixedbread-Grep
```

## Core Capabilities

### 1. Semantic Code Search

Find code by meaning, not just text:

```
mgrep "authentication middleware" --semantic
```

This finds authentication-related code even if it doesn't contain "authentication middleware" literally.

### 2. Web Search Integration

Search documentation and web sources:

```
mgrep "React 18 concurrent mode" --web
```

### 3. Multi-Repository Search

Search across multiple local repos:

```
mgrep "API rate limiting" --repos ./backend ./frontend ./shared
```

## Usage Patterns

### Pattern 1: Find Related Code

When you need to understand how something is implemented:

```
mgrep "how errors are handled" --semantic --local
```

### Pattern 2: Find Documentation

When you need to understand a library or API:

```
mgrep "supabase row level security" --web --docs
```

### Pattern 3: Find Similar Patterns

When you want to follow existing patterns:

```
mgrep "similar to UserController" --semantic --pattern
```

## Best Practices

1. **Start Semantic, Refine to Exact**
   - Begin with semantic search for exploration
   - Switch to exact match once you know what to look for

2. **Combine with Grep**
   - Use mgrep to discover, Grep to verify
   - mgrep finds candidates, Grep confirms exact matches

3. **Limit Scope When Possible**
   - Specify directories to reduce noise
   - Use file type filters

4. **Check Context Usage**
   - mgrep can return large results
   - Use `--limit` flag to control output size

## Integration with Other Skills

- **codemap-updater**: Use mgrep to discover code structure
- **research-tracker**: Use web search for external sources
- **intent-discovery**: Use semantic search to understand codebase

## Comparison with Standard Grep

| Capability | Grep | mgrep |
|------------|------|-------|
| Exact match | ✅ Fast | ✅ Supported |
| Regex | ✅ Full support | ✅ Full support |
| Semantic | ❌ No | ✅ Yes |
| Web search | ❌ No | ✅ Yes |
| Multi-repo | ❌ Manual | ✅ Built-in |
| Speed | Faster | Slower |

## Troubleshooting

### Plugin Not Found
```
Error: mgrep plugin not installed
```
Solution: `claude plugin install mgrep@Mixedbread-Grep`

### No Results
- Try broader semantic terms
- Check if searching correct directory
- Verify file type filters

### Too Many Results
- Add `--limit N` flag
- Narrow semantic query
- Add directory constraints

---

*Search smarter, not harder.*
