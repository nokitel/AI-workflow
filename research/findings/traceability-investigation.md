# Traceability Investigation Report

> Analysis of current traceability mechanisms and gaps in the AI Workflow System.

**Date**: 2026-01-18
**Investigator**: Claude (Opus 4.5)
**Request**: User requested full traceability — every assumption, decision, action tracked with audit capability

---

## Executive Summary

The current system has **strong foundations** for traceability but lacks a **unified audit layer**. We have scattered tracking mechanisms (ISC for requirements, decisions.md for choices, memory for learnings) but no centralized way to:

1. Trace a decision back to its reasoning chain
2. Link skills/rules to the research that created them
3. Track what failed and why
4. Attribute actions to specific sessions/agents
5. Query history by topic

**Confidence**: Confident (85%)
**Basis**: Comprehensive review of all skills, agents, and documentation in the system

---

## Part 1: Current Traceability Mechanisms

### 1.1 Requirements Tracking (ISC Tracker)

**Location**: `.claude/skills/isc-tracker/SKILL.md`

**What It Tracks**:
- Requirements with source attribution (Inferred/Stated/Clarified)
- Confidence levels per requirement
- Verification status (Pending/In Progress/Complete/Blocked/Dropped)
- Evidence links for verification

**Traceability Strength**: **Strong**

**Format Example**:
```markdown
| ID | Requirement | Source | Confidence | Status | Notes |
|----|-------------|--------|------------|--------|-------|
| S1 | User can reset password | Stated | Certain | Complete | User request |
| I1 | Rate limit requests | Inferred | Confident | Pending | Security practice |
| C1 | Use existing service | Clarified | Certain | Complete | Confirmed with user |
```

**Gap**: ISC tables are per-task, not aggregated. No way to query "all requirements we've ever inferred" or "all clarifications from user."

---

### 1.2 Decision Log

**Location**: `agent_docs/decisions.md`

**What It Tracks**:
- Significant decisions with template
- Options considered
- Rationale for choice
- Impact and revisit conditions

**Traceability Strength**: **Medium**

**Format Example**:
```markdown
## 2026-01-17: Skill Structure

**Decision**: Follow Anthropic's official Agent Skills format
**Context**: Multiple skill formats exist
**Options Considered**: PAI format, HumanLayer pattern, Anthropic official
**Rationale**: Anthropic's format is the emerging standard
**Impact**: All skills use YAML frontmatter
**Revisit If**: PAI or another format becomes community standard
```

**Gaps**:
- Only captures "significant" decisions (no threshold defined)
- No link to the research that informed the decision
- No session/agent attribution
- Pending decisions not systematically updated

---

### 1.3 Memory System (Hot/Warm/Cold)

**Location**: `.claude/skills/memory/SKILL.md`, `memory/` directory

**What It Tracks**:
- **Hot** (session.md): Active context, scratch space, cleared at session start
- **Warm** (*.md per phase): Per-phase learnings, patterns, anti-patterns
- **Cold** (archive.md): Validated insights, permanent reference

**Traceability Strength**: **Medium**

**Features**:
- Promotion criteria (hot→warm→cold)
- Session retrospective template
- Pattern emergence tracking

**Gaps**:
- No structured format for entries (freeform markdown)
- No timestamps on individual learnings
- No link to source tasks that generated learnings
- Promotion is manual, easy to forget
- No querying capability beyond text search

---

### 1.4 Research Tracking

**Location**: `.claude/skills/research-tracker/SKILL.md`, `research/` directory

**What It Tracks**:
- Sources with status (Exploring/Complete/Partial/Queued)
- Verification badges (HTTP 200 confirmed)
- Key insights with file:line references
- Novel patterns vs. existing knowledge
- Follow-up items

**Traceability Strength**: **Strong**

**Format Example**:
```markdown
## [Source Title](URL)
- **Status**: Complete
- **Verified**: 2026-01-17 (HTTP 200)
- **Key Insights**:
  - ISC tracking (src/algorithm.ts:45-80)
- **Novel Patterns**: What's new vs existing
- **Adopted Patterns**: [x] ISC tracking in planner skill
```

**Gaps**:
- "Adopted Patterns" links are one-way (source→skill, not skill→source)
- No tracking of patterns that were *rejected* and why
- No structured way to query "all patterns from source X"

---

### 1.5 Verification Skill

**Location**: `.claude/skills/verify/SKILL.md`

**What It Tracks**:
- Row-by-row ISC verification
- Automated vs. manual verification split
- Evidence links (implementation file:line, test file)
- Failure traces with root cause analysis
- Quality assessment (Correctness, Completeness, Consistency, Clarity, Economy)

**Traceability Strength**: **Strong**

**Gap**: Verification reports are per-task, not aggregated. No history of past verifications.

---

### 1.6 Handoff Documents

**Location**: `.claude/skills/handoff/SKILL.md`, `memory/handoffs/`

**What It Tracks**:
- Session state at handoff
- Critical file references with line numbers
- Recent changes
- Learnings discovered
- Action items and open questions

**Traceability Strength**: **Medium-Strong**

**Gap**: Handoffs are point-in-time snapshots, not linked to outcomes. No way to trace "did the next session complete these action items?"

---

### 1.7 Intent Discovery

**Location**: `.claude/skills/intent-discovery/SKILL.md`

**What It Tracks**:
- Three-layer intent model (Said/Meant/Need)
- Confidence per layer
- Questions asked and answers received

**Traceability Strength**: **Conceptual**

**Gap**: Intent analysis is ephemeral — happens in conversation but not persisted. We don't record "what the user actually meant" for future reference.

---

### 1.8 Confidence Signaling

**Location**: `agent_docs/conventions.md`

**What It Tracks**:
- Confidence level (Certain/Confident/Uncertain/Speculative)
- Basis for confidence
- What would increase confidence

**Traceability Strength**: **Weak**

**Gap**: Confidence declarations are inline in outputs, not logged anywhere. Cannot query "all outputs with Uncertain confidence."

---

## Part 2: Identified Gaps

### Gap 1: No Centralized Audit Log

**Problem**: Tracking is scattered across files (decisions.md, memory/, ISC tables, handoffs). No unified view.

**Impact**:
- Cannot answer "what happened in session X?"
- Cannot trace evolution of a topic over time
- Auditing requires manual file-by-file search

**Proposed Solution**: Create `audit/` directory with structured logs:
```
audit/
├── sessions/           # Per-session activity logs
│   └── YYYY-MM-DD_HH-MM_description.md
├── decisions/          # Structured decision entries (linked)
├── assumptions/        # Assumption registry with outcomes
└── actions/            # Action log with outcomes
```

---

### Gap 2: No Action Log

**Problem**: Individual actions (file edits, commands run, tool invocations) aren't tracked beyond git history.

**Impact**:
- Cannot answer "what files were modified for task X?"
- Cannot trace "why was this line changed?"
- No connection between actions and decisions

**Proposed Solution**: Session log with action entries:
```markdown
## Action: EDIT
**Time**: 2026-01-18T14:32:00
**File**: src/auth/handler.ts:45-80
**Reason**: Implementing S1 (password reset)
**Decision Ref**: decisions/2026-01-18_auth-approach.md
```

---

### Gap 3: No Assumption Registry

**Problem**: Assumptions are implicit in ISC (Inferred items) but not separately tracked with outcomes.

**Impact**:
- Cannot answer "did our assumption X prove correct?"
- Cannot learn from wrong assumptions
- Assumptions vanish after task completion

**Proposed Solution**: Persistent assumption tracking:
```markdown
## Assumption: Rate Limiting Needed
**Date**: 2026-01-18
**Context**: Password reset endpoint
**Status**: Validated | Invalidated | Pending
**Outcome**: User confirmed needed, implemented
**Lesson**: Always assume rate limiting for auth endpoints
```

---

### Gap 4: No Failure/Learning Registry

**Problem**: Memory captures what worked, but failures aren't systematically tracked.

**Impact**:
- Repeat the same mistakes
- Cannot answer "what approaches failed for problem type X?"
- No institutional learning from failures

**Proposed Solution**: Failure registry with pattern extraction:
```markdown
## Failure: Regex-Based Email Validation
**Date**: 2026-01-18
**Task**: Email validation for password reset
**What Failed**: Regex missed valid edge cases
**Root Cause**: Over-reliance on Stack Overflow patterns
**Lesson**: Use library validation, not custom regex
**Pattern**: Never roll custom validation for standards
```

---

### Gap 5: No Provenance Linking (Skill → Source)

**Problem**: Skills don't reference the research that created them.

**Impact**:
- Cannot answer "where did this skill pattern come from?"
- Cannot revisit original source when updating
- No credit trail

**Proposed Solution**: Add provenance section to skills:
```yaml
---
name: isc-tracker
description: ...
provenance:
  - source: research/findings/personal-ai-infrastructure.md
    pattern: ISC tracking with source attribution
    adopted: 2026-01-17
  - source: agent_docs/decisions.md#2026-01-17-isc-approach
    type: decision
---
```

---

### Gap 6: No Method Log

**Problem**: How conclusions were reached isn't tracked — only the conclusions themselves.

**Impact**:
- Cannot answer "how did we determine X?"
- Cannot reproduce reasoning
- Cannot improve methodology

**Proposed Solution**: Method tracking in research findings:
```markdown
## Method: How We Reached This Conclusion

1. **Sources consulted**: [List with order]
2. **Search queries used**: [What we searched for]
3. **Convergence point**: [When/why we stopped researching]
4. **Confidence evolution**: Started at 40%, reached 85% after 3 sources agreed
5. **Alternatives rejected**: [What we considered but didn't adopt, and why]
```

---

### Gap 7: No Agent/Session Attribution

**Problem**: Decisions and actions aren't attributed to specific sessions or agents.

**Impact**:
- Cannot answer "which session made this decision?"
- Cannot trace accountability
- Cannot differentiate human vs. AI decisions

**Proposed Solution**: Consistent attribution format:
```markdown
**Attribution**:
- Session: 2026-01-18T14:30_traceability-investigation
- Agent: Claude (Opus 4.5) / orchestrator / researcher
- Human Input: Confirmed at decision-checkpoint
```

---

### Gap 8: No Time-Series History

**Problem**: Cannot easily trace evolution of a topic over time.

**Impact**:
- Cannot answer "how has our approach to X evolved?"
- Cannot identify trend patterns
- Cannot do retrospective analysis

**Proposed Solution**: Topic-based timeline view:
```markdown
## Topic: Authentication Approach

### Timeline
| Date | Event | Type | Reference |
|------|-------|------|-----------|
| 2026-01-15 | Initial research | Research | research/findings/auth-patterns.md |
| 2026-01-16 | Decision: JWT over sessions | Decision | decisions.md#2026-01-16-auth |
| 2026-01-17 | Implementation started | Action | audit/sessions/2026-01-17_auth.md |
| 2026-01-18 | Failure: Token expiry issue | Failure | audit/failures/2026-01-18_token.md |
| 2026-01-18 | Fix: Refresh token added | Action | audit/sessions/2026-01-18_fix.md |
```

---

## Part 3: Proposed Traceability Architecture

### 3.1 New Directory Structure

```
audit/
├── log.md              # Append-only session log (summary entries)
├── sessions/           # Detailed per-session activity logs
├── decisions/          # Individual decision entries (linked from decisions.md)
├── assumptions/        # Assumption registry with outcomes
├── failures/           # Failure registry with lessons
└── topics/             # Topic-based timeline views
```

### 3.2 Required Skill Updates

| Skill | Update Needed |
|-------|---------------|
| `planner` | Add session ID, log plan creation to audit |
| `isc-tracker` | Log assumptions separately to audit/assumptions/ |
| `verify` | Log verification results to audit, track failures |
| `decision-checkpoint` | Create linked entries in audit/decisions/ |
| `memory` | Add timestamps, source task links |
| `handoff` | Link to audit/sessions/, track follow-up completion |
| `research-tracker` | Add method log, rejected alternatives |

### 3.3 New Skill: audit-tracker

Purpose: Unified audit logging with structured entries

```yaml
---
name: audit-tracker
description: Track all actions, decisions, and assumptions for auditability. Use automatically on STANDARD+ tasks.
---
```

Core functions:
- `logAction(type, details, reasoning)`
- `logDecision(options, choice, rationale)`
- `logAssumption(statement, confidence, basis)`
- `logFailure(what, why, lesson)`
- `queryHistory(topic, dateRange)`

### 3.4 Provenance Standard

Every skill, rule, and pattern should include:

```yaml
provenance:
  created: 2026-01-17
  source: research/findings/source-name.md
  decision: agent_docs/decisions.md#YYYY-MM-DD-title
  updated:
    - date: 2026-01-18
      reason: Added failure handling
      session: audit/sessions/YYYY-MM-DD_task.md
```

---

## Part 4: Verifiability Framework (from User Input)

The user provided a comprehensive framework for making agent work maximally verifiable. This should be integrated into our system.

### 4.1 Universal "Definition of Done" Questions

These questions should be asked at task start for STANDARD+ tasks:

| Question | Purpose |
|----------|---------|
| "What outcome are you trying to achieve, in one sentence?" | Goal clarity |
| "What exact artifact(s) should I produce?" | Deliverable specification |
| "What would make you say: 'this is correct'?" | Success criteria (3-7 bullets) |
| "What should NOT happen / what's out of scope?" | Non-goals |
| "Hard constraints?" | Constraints |
| "What inputs do I get, what can I assume?" | Inputs & assumptions |
| "How will we verify?" | Evaluation method |
| "What's the acceptable quality bar?" | Tolerance |

### 4.2 Contract + Proof + Playback Framework

Every significant task should produce:

1. **Contract**: What will be delivered + scope + constraints
2. **Proof**: How we will verify (tests/checklist/metrics/examples)
3. **Playback**: How to run/inspect it (steps, commands, rubric)

### 4.3 Acceptance Criteria Checklist

For STANDARD+ tasks, force ranking:
- Must (gate for shipping)
- Should (important but not blocking)
- Nice (if time permits)

### 4.4 Boundary Examples

Request from user:
- 2-5 examples of valid output
- 2-5 examples of invalid output
- Tricky edge cases
- "If wrong, what's the least bad way?"

---

## Part 5: Implementation Recommendations

### Priority 1: Create Audit Infrastructure

1. Create `audit/` directory structure
2. Create `audit-tracker` skill with logging functions
3. Add session ID generation at session start
4. Update CLAUDE.md to reference audit requirements

### Priority 2: Add Provenance to Existing Skills

1. Add `provenance` field to skill frontmatter
2. Backfill existing skills with source references
3. Update research tracker to create provenance links

### Priority 3: Implement Assumption Registry

1. Create assumption logging in isc-tracker
2. Add outcome tracking (validated/invalidated)
3. Create lesson extraction workflow

### Priority 4: Implement Failure Registry

1. Create failure logging format
2. Add failure analysis to verify skill
3. Create lesson extraction and pattern formation

### Priority 5: Integrate Verifiability Framework

1. Add "Definition of Done" questions to intent-discovery skill
2. Create "Contract + Proof + Playback" template in planner skill
3. Add acceptance criteria ranking to isc-tracker

---

## Part 6: Open Questions for User

Before proceeding with implementation, clarification needed:

1. **Granularity**: Should every file edit be logged, or only significant actions?
   - Option A: Every edit (comprehensive but verbose)
   - Option B: Only actions tied to ISC requirements (focused)
   - Option C: User-configurable threshold

2. **Storage format**: How should audit logs be structured?
   - Option A: Markdown files (human-readable, git-friendly)
   - Option B: JSON/YAML (queryable, structured)
   - Option C: Both (markdown for reading, JSON for querying)

3. **Retention**: How long should detailed session logs be kept?
   - Option A: Forever (full history)
   - Option B: Archive to cold after 30 days
   - Option C: Summarize and compress after threshold

4. **Automation**: Should audit logging be automatic or manual?
   - Option A: Automatic (built into tool calls)
   - Option B: Manual (explicit skill invocation)
   - Option C: Automatic for STANDARD+, manual for TRIVIAL/QUICK

---

## Appendix: Files Reviewed

| File | Path | Traceability Role |
|------|------|-------------------|
| ISC Tracker | .claude/skills/isc-tracker/SKILL.md | Requirements tracking |
| Memory | .claude/skills/memory/SKILL.md | Learning persistence |
| Research Tracker | .claude/skills/research-tracker/SKILL.md | Source tracking |
| Verify | .claude/skills/verify/SKILL.md | Verification evidence |
| Handoff | .claude/skills/handoff/SKILL.md | Session continuity |
| Intent Discovery | .claude/skills/intent-discovery/SKILL.md | Intent capture |
| Decision Checkpoint | .claude/skills/decision-checkpoint/SKILL.md | Decision logging |
| Planner | .claude/skills/planner/SKILL.md | Plan structure |
| Decisions | agent_docs/decisions.md | Decision log |
| Conventions | agent_docs/conventions.md | Confidence signaling |
| Sources | research/sources.md | Source registry |

---

**Confidence**: Confident (85%)
**Basis**: Comprehensive file review, pattern analysis, gap identification
**Would increase confidence**: User feedback on priorities and preferences

---

*This investigation itself is an example of traceability: documenting what we examined, what we found, and what we recommend.*
