# Agent Delegation Rules

> When and how to delegate to specialized agents.

## Delegation Principles

- **DELEGATE** when task matches agent specialty
- **SCOPE** agent permissions tightly
- **COORDINATE** through orchestrator for multi-agent work
- **VERIFY** agent output before accepting

## When to Delegate

| Task | Agent | Why |
|------|-------|-----|
| Multi-source research | orchestrator | Coordination needed |
| Single source deep dive | researcher | Focused exploration |
| Challenge plan/implementation | red-team | Adversarial perspective |
| Implement from research | system-improver | Focused execution |
| Resolve build errors | build-error-resolver | Specialized debugging |
| Run E2E tests | e2e-runner | Test expertise |
| Clean dead code | refactor-cleaner | Focused cleanup |
| Update documentation | doc-updater | Doc-only focus |

## Agent Boundaries

Each agent has **prohibited activities**:

- **orchestrator**: Never implements, only coordinates
- **researcher**: Never modifies code, only documents
- **red-team**: Never implements fixes, only identifies issues
- **doc-updater**: Never changes code, only documentation

## Scoping Permissions

When spawning agents, limit their tools:

```markdown
Allowed Tools:
- Read, Glob, Grep (read-only agents)
- Read, Edit, Write (implementation agents)
- Bash (with restrictions)

Forbidden:
- Git push (unless explicitly approved)
- File deletion (unless cleanup agent)
- External API calls (unless research agent)
```

## Parallel vs Sequential

| Pattern | When |
|---------|------|
| **Parallel** | Independent tasks, speed matters |
| **Sequential** | Tasks build on each other |
| **Hybrid** | Groups of related parallel tasks |

## Verification

After agent completes:
1. Review output against task requirements
2. Check for scope creep
3. Verify no prohibited activities occurred
4. Validate changes before accepting

## Failure Handling

### Failure Categories

| Category | Examples | Response |
|----------|----------|----------|
| **Transient** | Timeout, rate limit | Retry with backoff |
| **Capability** | Wrong agent for task | Redirect to correct agent |
| **Input** | Bad prompt, missing context | Clarify and retry |
| **Systemic** | Agent consistently failing | Open circuit breaker |

### Response Actions

| Failure Count | Action |
|---------------|--------|
| 1 | Retry immediately |
| 2 | Retry with clarified prompt |
| 3 | Switch to fallback |
| 3+ consecutive | Open circuit breaker |

### Circuit Breaker Rules

- **TRACK** success/failure per agent
- **OPEN** circuit after 3 consecutive failures
- **WAIT** 5 minutes before half-open retry
- **CLOSE** after 2 consecutive successes
- **LOG** all state transitions to audit

### Fallback Hierarchy

When primary agent fails:
1. Try simpler version of same task
2. Use alternative agent if applicable
3. Queue for manual handling
4. Escalate to user

### Mandatory Logging

Every agent failure must be logged:
- Agent name and task
- Failure category
- Error message or indicator
- Recovery action taken
- Circuit breaker state change

---

*Delegate to specialists. Verify their work. Handle failures gracefully.*
