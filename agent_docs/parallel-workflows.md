# Parallel Workflows

> Documentation for running multiple Claude instances and parallel execution patterns.

## Provenance

- **Created**: 2026-01-19
- **Sources**:
  - research/findings/affaanmustafa-claude-code-guide.md
  - Claude Code documentation
- **Decision**: User requested parallel workflow documentation from deferred features

## Overview

Parallel workflows allow you to:
- Work on multiple tasks simultaneously
- Reduce total time for complex projects
- Maintain separate contexts for different concerns
- Scale effort across multiple Claude instances

## Method 1: /fork Command

The `/fork` command creates a new conversation branch while preserving context.

### When to Use /fork

- Exploring multiple approaches in parallel
- Non-overlapping tasks with shared context
- A/B testing implementations
- Research + implementation simultaneously

### How /fork Works

```
Original conversation
       │
       ├──► Fork A: Explore approach 1
       │
       └──► Fork B: Explore approach 2
```

Each fork:
- Shares the conversation history up to the fork point
- Has independent context after forking
- Can be merged back manually by reviewing results

### Example Usage

```
# In main conversation
You: Let's explore two approaches to implementing caching

# Fork for approach 1
/fork "Redis implementation"

# In the fork, work on Redis approach
# Return to main conversation when done

# Fork for approach 2
/fork "In-memory implementation"

# Compare results and decide
```

### Fork Best Practices

1. **Clear naming**: Use descriptive fork names
2. **Document decisions**: Each fork should log its findings
3. **Merge consciously**: Review fork results before integrating
4. **Clean up**: Close forks when no longer needed

## Method 2: Git Worktrees

Git worktrees allow multiple Claude instances to work on the same repo without conflicts.

### What Are Worktrees?

A worktree is a linked copy of your repository at a different path, sharing the same Git history but with its own working directory.

```
main-repo/           (main branch)
├── .git/
└── src/

main-repo-worktree-1/   (feature-a branch)
└── src/

main-repo-worktree-2/   (feature-b branch)
└── src/
```

### Setting Up Worktrees

```bash
# Create a new worktree for a feature branch
git worktree add ../project-feature-a feature-a

# Create worktree with new branch
git worktree add ../project-feature-b -b feature-b

# List all worktrees
git worktree list

# Remove a worktree when done
git worktree remove ../project-feature-a
```

### Using Worktrees with Claude

1. **Open separate terminals** for each worktree
2. **Start Claude in each** with `claude`
3. **Work independently** on different features
4. **Merge via git** when features are complete

```bash
# Terminal 1 - Feature A
cd ../project-feature-a
claude

# Terminal 2 - Feature B
cd ../project-feature-b
claude

# Terminal 3 - Main development
cd ../main-repo
claude
```

### Worktree Best Practices

1. **Use feature branches**: One branch per worktree
2. **Coordinate on shared files**: Avoid editing same files
3. **Commit frequently**: Keep changes small and mergeable
4. **Clean up when done**: Remove worktrees after merging

## Method 3: Multiple Claude Sessions

Run multiple independent Claude sessions for completely separate tasks.

### When to Use

- Unrelated projects
- Different repositories
- Research vs. implementation
- Different user contexts

### Setup

```bash
# Terminal 1 - Project A
cd ~/projects/project-a
claude

# Terminal 2 - Project B
cd ~/projects/project-b
claude

# Terminal 3 - Research
cd ~/research
claude
```

### Coordination Strategies

1. **Handoff documents**: Use `/handoff` to create context documents
2. **Shared research folder**: Store findings in common location
3. **Memory system**: Use warm/cold memory for cross-session knowledge
4. **Git worktrees**: For same-repo parallel work

## Method 4: Parallel Task Tool

Use the Task tool to spawn multiple subagents that work in parallel.

### When to Use

- Research tasks that can be parallelized
- Independent file operations
- Multi-file search and analysis

### Example

```markdown
Task 1: Search for authentication patterns
Task 2: Search for database patterns
Task 3: Search for API patterns

# All three run in parallel, results collected
```

### Parallel Agent Pattern

```
Orchestrator
     │
     ├──► Researcher A (source 1)
     │
     ├──► Researcher B (source 2)
     │
     └──► Researcher C (source 3)

     └──► Synthesizer (combines results)
```

## Context Management in Parallel Workflows

### Shared Context

| What | How |
|------|-----|
| Research findings | `research/findings/` |
| Decisions | `agent_docs/decisions.md` |
| Memory | `memory/warm/`, `memory/cold/` |
| Handoffs | `memory/handoffs/` |

### Isolated Context

| What | Why |
|------|-----|
| Current conversation | Prevent context pollution |
| Hot memory | Session-specific |
| Todo lists | Task-specific |

## When to Use Each Method

| Method | Best For | Coordination |
|--------|----------|--------------|
| /fork | Same task, different approaches | Manual review |
| Worktrees | Same repo, different features | Git merge |
| Multiple sessions | Different projects | Handoffs/memory |
| Parallel Task | Subagent work | Automatic |

## Best Practices

### Do
- Use clear naming for forks and worktrees
- Document findings in shared locations
- Coordinate on file changes
- Clean up when done
- Use handoffs for context transfer

### Don't
- Edit same files in multiple sessions
- Forget to merge/sync
- Create too many parallel streams
- Lose track of which session is doing what

## Troubleshooting

### Git Worktree Conflicts

```bash
# If worktree gets stuck
git worktree prune

# Force remove
git worktree remove --force ../worktree-name
```

### Lost Context in Forks

- Use `/handoff` before forking to save context
- Reference shared memory files
- Keep fork names descriptive

### Merge Conflicts

- Commit frequently with small changes
- Communicate changes via memory/handoffs
- Resolve conflicts in main repo, not worktrees

---

*Parallel work multiplies productivity. Coordinate carefully.*
