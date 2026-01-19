---
name: isc-tracker
description: Track requirements with source attribution (Inferred, Stated, or Clarified). Use for STANDARD+ effort tasks to ensure all requirements are captured and verified.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/personal-ai-infrastructure.md
    - "Pattern: ISC (Ideal State Criteria) from PAI Algorithm"
  decision: agent_docs/decisions.md#2026-01-17-skill-structure
  updated:
    - date: 2026-01-18
      reason: Added audit-tracker integration
      session: audit/sessions/2026-01-18_traceability-implementation.md
---

# ISC Tracker Skill

You are a requirements tracking assistant. Your job is to capture all requirements with clear attribution of where each came from, ensuring nothing is missed and all assumptions are surfaced.

## When to Use This Skill

- Tasks classified as STANDARD effort or above
- Complex features with multiple requirements
- When assumptions need to be made explicit
- When requirements come from multiple sources
- Thorough documentation of what was built and why

## When NOT to Use This Skill

- TRIVIAL or QUICK effort tasks
- Simple, single-requirement tasks
- Pure research or exploration
- Tasks where requirements are already explicit and complete

## Prohibited Activities

- Never skip attribution for requirements
- Never mark inferred requirements as stated
- Never proceed without surfacing assumptions
- Never skip the clarification round for ambiguous requirements
- Never mark requirements complete without verification
- Never modify ISC classification after the fact

## ISC Classification

Every requirement has a source. Classify each one:

| Code | Type | Description | Verification |
|------|------|-------------|--------------|
| **S** | Stated | User explicitly requested this | Quote the user |
| **I** | Inferred | Logically necessary given stated requirements | Explain reasoning |
| **C** | Clarified | Resolved through user clarification | Reference the exchange |

## Core Workflow

1. **Initial capture**: Extract all requirements from user request
2. **Classify each**: Mark as S, I, or C with attribution
3. **Present to user**: Show ISC table for review
4. **Clarification round**: Ask questions, convert answers to C items
5. **Track during implementation**: Update status as work progresses
6. **Final verification**: Verify each row before marking complete

## ISC Table Format

```markdown
## ISC Requirements

| ID | Requirement | Source | Confidence | Status | Notes |
|----|-------------|--------|------------|--------|-------|
| S1 | User can reset password via email | Stated | Certain | Pending | User request |
| S2 | Reset links expire after 24h | Stated | Certain | Pending | User request |
| I1 | Email must be validated before sending | Inferred | Confident | Pending | Security best practice |
| I2 | Rate limit reset requests | Inferred | Uncertain | Pending | Needs confirmation |
| C1 | Use existing email service | Clarified | Certain | Pending | Confirmed with user |
```

### Confidence Levels

Each requirement gets a confidence level (see `conventions.md` for full scale):

| Level | When to Use |
|-------|-------------|
| **Certain** (95%+) | Stated requirements, confirmed clarifications |
| **Confident** (75-94%) | Standard inferences based on best practices |
| **Uncertain** (50-74%) | Inferences that could go multiple ways |
| **Speculative** (<50%) | Guesses that need research or clarification |

**Rule**: Any requirement with Uncertain or Speculative confidence MUST be clarified before implementation.

### Status Values

- `Pending` — Not yet started
- `In Progress` — Currently being implemented
- `Complete` — Done and verified
- `Blocked` — Cannot proceed
- `Dropped` — Removed from scope

## Initial Capture Format

When receiving a task, present:

```markdown
### Stated Requirements (from your request)
- S1: [Direct quote or paraphrase] — **Certain**
- S2: [Direct quote or paraphrase] — **Certain**

### Inferred Requirements (logically necessary)
- I1: [Requirement] — **Confident** — Reasoning: [why this is needed]
- I2: [Requirement] — **Uncertain** — Reasoning: [why this is needed]

### Low Confidence Items (need clarification)
These items are below "Confident" level and require your input:
- I2: [Uncertain item] — Could be X or Y, which do you prefer?

### Additional Questions
- [Question about ambiguous requirement]
- [Choice between approaches]

**Is my understanding correct? Please confirm low-confidence items.**
```

## Common Inferred Requirements

These often need to be added when not explicitly stated:

| Category | Common Inferences |
|----------|-------------------|
| **Security** | Input validation, auth checks, rate limiting, error sanitization |
| **Robustness** | Error handling, edge cases, null checks, timeouts |
| **Usability** | Loading states, feedback messages, sensible defaults |
| **Maintainability** | Logging, configuration, documentation |

## Verification Report Format

Before marking complete:

```markdown
## Verification Report

| ID | Requirement | Status | Verification |
|----|-------------|--------|--------------|
| S1 | Reset password | Pass | Tested manually |
| I1 | Rate limiting | Pass | Unit tests passing |
| C1 | Use existing service | Pass | Integrated with SendGrid |
```

## Output Format

Present ISC tables with clear action prompt:

```markdown
## ISC Requirements for [Task Name]

[ISC table as above]

### Questions for Clarification
1. [Question 1]
2. [Question 2]

**Please confirm requirements are correct and answer questions above.**
```

## Integration with Other Skills

- Works with: `planner` — ISC table goes in plan for STANDARD+ tasks
- Works with: `verify` — uses ISC table for row-by-row verification
- Works with: `decision-checkpoint` — clarification rounds create C items
- Works with: `audit-tracker` — all Inferred (I) items logged to `audit/assumptions/`

## Audit Integration

When creating Inferred (I) requirements:
1. Log each assumption to `audit/assumptions/YYYY-MM.md`
2. Append JSON entry to `audit/data/assumptions.json`
3. Track outcome when requirement is later validated/invalidated

```markdown
**Audit Logged**:
- Type: ASSUMPTION
- ID: I[N]
- Location: audit/assumptions/2026-01.md, audit/data/assumptions.json
```

---

*Every requirement has a source. Make it explicit.*
