# Multi-Agent Orchestration Patterns Analysis

> Source: [@ghumare64 - Agents 201: Orchestrating Multiple Agents That Actually Work](https://x.com/ghumare64/status/2012136491133145364)

## Summary

Comprehensive guide to multi-agent orchestration covering three patterns, communication strategies, memory architecture, and production considerations. Focus on practical implementation rather than theory.

## Key Concepts

### Why Multiple Agents

Single agents hit limits:
- Context windows fill up
- Decision-making gets muddy
- Debugging becomes impossible

Multi-agent benefits:
- **Specialization**: Each agent masters one domain
- **Parallel processing**: Simultaneous work on independent subtasks
- **Maintainability**: Know exactly which agent to fix
- **Scalability**: Add capabilities by adding agents

**Tradeoff**: Coordination overhead. Agents need to communicate, share state, avoid stepping on each other.

### The Three Orchestration Patterns

#### 1. Supervisor Pattern (Centralized Control)

```
User Request
    ↓
[Supervisor Agent]
    ↓
Decompose → Route → Monitor → Validate → Synthesize
    ↓         ↓         ↓
[Worker 1] [Worker 2] [Worker 3]
```

**When to use:**
- Tasks with clear decomposition
- Need auditability and transparency
- Quality > speed
- 3-8 worker agents max

**Problem**: Supervisor becomes bottleneck. Serial processing for coordination even when work is parallel.

#### 2. Swarm Pattern (Peer-to-Peer)

```
[Agent A] ←→ [Agent B]
    ↕  ↘     ↙  ↕
[Agent C] ←→ [Agent D]
```

**When to use:**
- Multiple perspectives needed
- No clear decomposition into serial steps
- Real-time responsiveness matters
- Agents need to react to each other's work

**Problem**: Emergent behavior hard to predict. Debugging is brutal.

#### 3. Hierarchical Pattern (Multi-Level)

```
[Top-Level Supervisor]
    ↓
┌───┴───┐
↓       ↓
[Mid-A] [Mid-B]
↓       ↓
[Workers] [Workers]
```

**When to use:**
- Tasks too complex for flat supervision
- Different domains need different management
- 10+ agents
- Need strategic AND tactical control

**Problem**: Token costs explode. 50K+ tokens on coordination alone.

### Communication Strategies

| Strategy | Implementation | Pros | Cons | When |
|----------|---------------|------|------|------|
| **Shared State** | All read/write common object | Simple, debuggable | Race conditions, no isolation | Start here |
| **Message Passing** | Event bus/queues | Loose coupling, async | Hard to debug, infrastructure needed | Independent async agents |
| **Handoff** | Explicit control transfer | Clear flow, auditable | Tight coupling, serial | Ordered tasks, context preservation |

### Memory Architecture

| Type | Pattern | Use Case |
|------|---------|----------|
| **Session-Based** | Isolated state merged on completion | Parallel workers needing read access |
| **Window Memory** | Sliding window with compression | Long conversations |
| **Episodic Memory** | Store agent interaction history | Cross-agent learning |

### Production Considerations

#### Token Economics

Multi-agent systems can 10x costs:
- Supervisor decomposition: 1K tokens
- 4 workers @ 3K each: 12K tokens
- Supervisor synthesis: 2K tokens
- **Total: 15K** vs single agent 4K

**Optimization strategies:**
- Cache supervisor instructions
- Compress worker outputs
- Parallel execution (same cost, 4x faster)
- Lazy agent activation

#### Error Propagation

Failure modes:
- **Poison pills**: Garbage output breaks downstream
- **Deadlocks**: Circular waiting
- **Resource exhaustion**: Rate limit contention
- **Cascading failures**: Supervisor fails, orphans workers

**Defense strategies:**
- Timeouts at every layer
- Circuit breakers (N failures → stop calling)
- Graceful degradation (work with subset)
- Isolate state (worker failures don't corrupt shared)

#### Observability

Essential metrics:
- Per-agent success rate
- Coordination overhead (time coordinating vs working)
- Token consumption by agent
- Agent interaction patterns

---

## Comparison to Our System

### What We Already Have ✅

| Article Concept | Our Implementation | Location |
|-----------------|-------------------|----------|
| Supervisor Pattern | Orchestrator agent | `.claude/agents/orchestrator.md` |
| Shared State | research/, memory/ directories | File-based shared state |
| Handoff Mechanism | handoff skill | `.claude/skills/handoff/` |
| Session-Based Memory | Hot memory | `memory/hot/` |
| Window Memory | Context management + 60% rule | CLAUDE.md |
| User Checkpoints | Required in orchestrator | Orchestrator protocol |
| Parallel Research | Orchestrator supports parallel | Phase 2 workflow |

### What's Novel (We Don't Have) 🆕

| Article Concept | Gap | Priority |
|-----------------|-----|----------|
| **Swarm Pattern** | No peer-to-peer agent communication | Medium |
| **Hierarchical Pattern** | No multi-level supervision | Low (we have 10 agents, not 10+) |
| **Circuit Breakers** | No explicit failure isolation | High |
| **Per-Agent Token Tracking** | No cost attribution by agent | Medium |
| **Episodic Memory** | No cross-agent interaction history | Medium |
| **Observable Agent Pattern** | Audit exists but not per-agent metrics | Medium |
| **Poison Pill Detection** | No output validation between agents | High |
| **Explicit Pattern Naming** | We use Supervisor but don't document it | Low |

### What's Similar (Different Implementation)

| Article | Ours | Difference |
|---------|------|------------|
| Coordinator doesn't implement | Orchestrator prohibited activities | Same principle, we have explicit prohibitions |
| Shared state with race condition risk | File-based (naturally serialized) | We avoid race conditions by design |
| Compress oldest context | Handoff documents | We preserve and summarize vs compress |

---

## Adoption Recommendations

### High Priority (Should Implement)

#### 1. Circuit Breaker Pattern for Agents

Add failure tracking and automatic disabling:

```markdown
## Agent Health Tracking

| Agent | Last 10 Runs | Status |
|-------|--------------|--------|
| researcher | 9/10 success | Healthy |
| build-error-resolver | 3/10 success | Degraded |
| e2e-runner | 0/10 success | Circuit Open |
```

**Implementation**: Add to orchestrator.md or create agent-health.md

#### 2. Output Validation Between Agents

Before passing output from one agent to another:
- Validate structure
- Check for empty/garbage responses
- Fallback to degraded mode if invalid

**Implementation**: Add validation section to orchestrator.md

### Medium Priority (Consider Implementing)

#### 3. Per-Agent Token Awareness

Track approximate token usage per agent type:

| Agent | Typical Tokens | When to Use |
|-------|---------------|-------------|
| researcher | 3-5K | Deep source analysis |
| code-reviewer | 2-3K | Code review |
| red-team | 1-2K | Challenge plans |

**Implementation**: Add to `.claude/rules/performance.md`

#### 4. Episodic Memory for Agent Pairs

Track successful coordination patterns:

```json
{
  "agentA": "researcher",
  "agentB": "system-improver",
  "pattern": "Research → Findings → Implementation",
  "successRate": 0.9,
  "learnings": ["system-improver needs explicit file paths"]
}
```

**Implementation**: Add to memory system or new `audit/agent-interactions/`

#### 5. Observable Agent Wrapper

Standardize agent metrics:
- Invocation count
- Success/failure rate
- Average duration
- Token consumption estimate

**Implementation**: Add to agent template or create monitoring doc

### Low Priority (Document for Future)

#### 6. Swarm Pattern Documentation

Document when we might use peer-to-peer:
- Research synthesis with multiple perspectives
- Real-time collaborative editing
- Consensus-building scenarios

#### 7. Hierarchical Pattern

We have 10 agents. If we grow to 15+, consider:
- Domain supervisors (research-supervisor, code-supervisor)
- Top-level orchestrator managing supervisors

---

## Key Insights to Adopt

### Insight 1: "Start Simple, Add Complexity"

> "Build one agent, see where it breaks, add another agent. Repeat."

**Apply to our system**: Don't add agents proactively. Add when existing agents hit clear limits.

### Insight 2: "Coordination Overhead is Real"

> "4 agents coordinating can 10x costs versus single agent"

**Apply to our system**: Document when NOT to use multi-agent (simple tasks, low context). Single Claude is often enough.

### Insight 3: "Parallel by Default"

> "Always parallelize independent work. 4 agents parallel = 3-4s vs 12s serial."

**Apply to our system**: Our orchestrator supports this but we should emphasize it more.

### Insight 4: "Instrument from Day One"

> "You can't debug what you can't see."

**Apply to our system**: Our audit system is good but lacks agent-specific metrics.

---

## Implementation Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Add circuit breakers? | Yes | Prevents cascading failures |
| Add output validation? | Yes | Prevents poison pill propagation |
| Add per-agent token tracking? | Document, don't track | Overhead not worth it at our scale |
| Add episodic memory? | Document for future | Current 10 agents don't need it yet |
| Add swarm pattern? | Document for future | Supervisor pattern working well |

---

## Action Items

1. **Add circuit breaker concept to orchestrator.md** - How to handle agent failures
2. **Add output validation section** - Validate before passing between agents
3. **Document pattern choice in CLAUDE.md** - We use Supervisor pattern, document why
4. **Add agent cost estimates to performance.md** - Help with model selection
5. **Consider agent metrics in audit** - Per-agent success tracking

---

*Multi-agent coordination is about managing complexity, not adding it.*
