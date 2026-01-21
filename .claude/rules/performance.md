# Performance Rules

> Context and model performance optimization.

## Context Window Management

- **TARGET** 60% context usage maximum
- **WARN** at 50% context usage
- **HANDOFF** before exceeding 60%
- **PREFER** file references over inline content

## Token Efficiency

| Action | Tokens Saved |
|--------|--------------|
| Reference file path | ~90% vs inline content |
| Use codemap | ~80% vs exploration |
| Tiered memory retrieval | ~70% vs loading all |
| Summarize vs quote | ~60% savings |

## Model Selection

| Task | Model | Reason |
|------|-------|--------|
| Quick questions | Haiku | Fast, cheap |
| Standard coding | Sonnet | Balanced |
| Complex reasoning | Opus | Best quality |
| Simple formatting | Haiku | Overkill otherwise |

## Per-Agent Token Estimates

Use these estimates for context budget planning. All values are approximate.

| Agent | Typical Input | Typical Output | Total | Best For |
|-------|--------------|----------------|-------|----------|
| **orchestrator** | 1-2K | 1-2K | 2-4K | Coordination, progress tracking |
| **researcher** | 2-3K | 2-4K | 4-7K | Deep source analysis, pattern extraction |
| **system-improver** | 2-3K | 3-5K | 5-8K | Implementation from research findings |
| **red-team** | 1-2K | 2-3K | 3-5K | Challenging plans, finding flaws |
| **build-error-resolver** | 2-4K | 2-3K | 4-7K | Diagnosing build/compile errors |
| **code-reviewer** | 2-4K | 2-3K | 4-7K | Quality and correctness review |
| **security-reviewer** | 2-3K | 2-4K | 4-7K | Security vulnerability analysis |
| **e2e-runner** | 1-2K | 2-3K | 3-5K | Test execution, failure analysis |
| **refactor-cleaner** | 2-3K | 2-4K | 4-7K | Dead code removal, cleanup |
| **doc-updater** | 1-2K | 2-3K | 3-5K | Documentation synchronization |

### Agent Selection by Context Budget

| Available Context | Recommended Agents |
|-------------------|-------------------|
| **>40%** | Any agent, parallel execution OK |
| **30-40%** | Limit to 2 concurrent agents |
| **20-30%** | Single agent, consider handoff after |
| **<20%** | Complete current task, handoff immediately |

### Cost-Effective Patterns

- **Use Haiku** for orchestrator when simple coordination
- **Use Sonnet** for most agent work
- **Reserve Opus** for researcher on complex sources, security-reviewer for critical code
- **Batch similar tasks** to same agent (amortize context loading)
- **Prefer sequential** over parallel when context is tight

## MCP/Plugin Management

- **CONFIGURE** 20-30 MCPs maximum
- **ENABLE** <10 MCPs per project
- **KEEP** <80 tools active total
- **DISABLE** unused MCPs per project

## Parallel Execution

- **USE** parallel tool calls for independent operations
- **USE** `/fork` for non-overlapping conversation branches
- **USE** git worktrees for parallel Claude instances
- **AVOID** serial execution of independent tasks

## Memory Efficiency

- **EXTRACT** facts, not transcripts
- **EVOLVE** summaries (rewrite, don't append)
- **USE** tiered retrieval (summaries first)
- **PRUNE** stale facts (90-day rule)

## Long-Running Commands

- **USE** tmux for npm, cargo, pytest, etc.
- **RUN** in background when possible
- **STREAM** logs for monitoring
- **SET** appropriate timeouts

---

*Context is precious. Every token matters.*
