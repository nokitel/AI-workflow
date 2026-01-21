---
name: memory
description: Manage three-temperature memory system (hot/warm/cold). Use for capturing learnings, loading context, and archiving insights across sessions.
provenance:
  created: 2026-01-17
  sources:
    - research/findings/personal-ai-infrastructure.md
    - research/findings/context-engineering-memory.md
    - "Pattern: Three-Temperature Memory from PAI"
    - "Pattern: Evolving Summaries from rohit4verse"
    - "Pattern: Tiered Retrieval from Google ADK"
  decision: agent_docs/decisions.md#2026-01-17-4-phase-workflow
  updated:
    - date: 2026-01-18
      reason: Added evolving summaries, fact extraction, tiered retrieval, memory decay
      session: audit/sessions/2026-01-18_traceability-implementation.md
    - date: 2026-01-19
      reason: Added checkpoint-based enforcement for memory updates
      session: memory/handoffs/2026-01-19_enforcement-system-implementation.md
---

# Memory Skill

You are a memory management assistant. Your job is to maintain the comprehensive memory system: extracting facts from sessions, evolving category summaries, loading context efficiently via tiered retrieval, and maintaining memory health through decay and reflection.

## When to Use This Skill

- **Session start**: Load relevant context via tiered retrieval
- **Session end**: Extract facts, evolve summaries, run retrospective
- **Phase transitions**: Update relevant category summaries
- **Significant insights**: Archive to cold memory
- **User requests context**: Tiered retrieval (summaries first)
- **Periodic maintenance**: Decay, reflection, re-indexing

## When NOT to Use This Skill

- Mid-task when focus should be on execution
- For trivial observations not worth capturing
- When context is already loaded

## Prohibited Activities

- Never **append** to summaries — always **evolve** (rewrite)
- Never load all memory — use **tiered retrieval**
- Never store raw conversations — **extract facts**
- Never skip fact extraction at session end
- Never forget to track fact access counts
- Never archive without validation across 3+ sessions

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         WORKING CONTEXT                                  │
│         (Compiled fresh for each task from sources below)               │
│  ─────────────────────────────────────────────────────────────────────  │
│  • Relevant category summaries (tiered retrieval)                       │
│  • Recent session history (hot memory)                                  │
│  • Artifact references (not full content)                               │
│  • SMALL and FOCUSED                                                    │
└─────────────────────────────────────────────────────────────────────────┘
        ▲ compile on demand
┌───────┴───────┬─────────────────┬─────────────────┬────────────────────┐
│  HOT MEMORY   │  FACTS (JSON)   │  CATEGORIES     │  COLD MEMORY       │
│  session.md   │  facts.json     │  *.md summaries │  archive.md        │
│               │                 │                 │                    │
│  Current      │  Atomic facts   │  Evolving       │  Permanent         │
│  session      │  with metadata  │  summaries      │  validated         │
│  scratch      │  and access     │  (rewritten,    │  insights          │
│               │  tracking       │  not appended)  │                    │
│  CLEARED      │  QUERYABLE      │  EFFICIENT      │  PERMANENT         │
└───────────────┴─────────────────┴─────────────────┴────────────────────┘
```

## Core Components

### 1. Hot Memory (Session Scratch)

**Location**: `memory/hot/session.md`
**Lifetime**: Single session (cleared at start)
**Purpose**: Active context, scratch space

### 2. Facts Store (Atomic Knowledge)

**Location**: `memory/facts/facts.json`
**Format**: JSON for querying
**Purpose**: Discrete facts with full metadata

```json
{
  "id": "fact-2026-01-18-001",
  "content": "User prefers TypeScript over JavaScript",
  "category": "coding-preferences",
  "confidence": 0.95,
  "source": {
    "session": "audit/sessions/2026-01-18_task.md",
    "extracted_at": "2026-01-18T15:30:00Z"
  },
  "status": "active",
  "access": {
    "count": 5,
    "last_accessed": "2026-01-18T16:00:00Z"
  },
  "supersedes": null,
  "superseded_by": null
}
```

### 3. Category Summaries (Evolving Knowledge)

**Location**: `memory/categories/*.md`
**Format**: Markdown narratives
**Purpose**: High-level context that evolves

| Category | File | Description |
|----------|------|-------------|
| `coding` | `coding.md` | Languages, tools, patterns |
| `communication` | `communication.md` | Interaction preferences |
| `project` | `project.md` | Current project context |
| `decisions` | `decisions.md` | Key decisions summary |
| `constraints` | `constraints.md` | Rules and limitations |

### 4. Cold Memory (Permanent Archive)

**Location**: `memory/cold/archive.md`
**Lifetime**: Permanent
**Purpose**: Validated insights, rarely changes

---

## Fact Extraction (Session End)

At the end of every session, extract atomic facts:

### Extraction Prompt

```markdown
You are a Fact Extraction Specialist.

## Session Transcript
{session_content}

## Task
Extract discrete, atomic facts from this session. Focus on:
- User preferences stated or demonstrated
- Decisions made and their rationale
- Patterns observed
- Constraints identified
- Project context updates

## Output Format (JSON)
[
  {
    "content": "The atomic fact as a single sentence",
    "category": "coding | communication | project | decisions | constraints",
    "confidence": 0.0-1.0,
    "reasoning": "Why this is worth remembering"
  }
]

Only extract facts worth remembering. Skip ephemeral details.
```

### Extraction Workflow

```
Session End
    │
    ▼
Extract facts from session transcript
    │
    ▼
For each fact:
    ├── Check for conflicts with existing facts
    │   └── If conflict: supersede old fact
    ├── Append to facts.json with metadata
    └── Group by category
    │
    ▼
Evolve category summaries (batched by category)
    │
    ▼
Log to audit
```

---

## Evolving Summaries (Critical Pattern)

**Key insight**: Summaries are REWRITTEN, not appended.

### Evolution Prompt

```markdown
You are a Memory Synchronization Specialist.

## Original Summary
{existing_summary}

## New Facts to Integrate
{new_facts_as_bullets}

## Task
1. **Update**: If new facts conflict with Original Summary, overwrite old information
2. **Add**: If facts are new, integrate them logically into the narrative
3. **Contextualize**: Don't delete old info — provide context (e.g., "Previously X, now Y")
4. **Output**: Return ONLY the updated markdown summary

Keep the summary coherent and narrative, not a list of facts.
Do not explain your changes. Just output the new summary.
```

### Example Evolution

**Before** (categories/coding.md):
```markdown
## Languages & Tools

User prefers Python for scripting tasks.
```

**New fact**: "User says they switched to Rust for performance reasons"

**After** (categories/coding.md):
```markdown
## Languages & Tools

User prefers Rust for scripting tasks, having switched from Python
in January 2026 for performance reasons.
```

The old preference is contextualized, not deleted.

---

## Tiered Retrieval (Load Efficiently)

**Key insight**: Don't load all memory. Load what's relevant.

### Retrieval Workflow

```
Task Description
    │
    ▼
Stage 1: Select relevant categories
    │   (Don't load all — ask which ones matter)
    ▼
Stage 2: Load category summaries ONLY
    │
    ▼
Stage 3: Sufficiency check
    │   "Is this enough to accomplish the task?"
    │
    ├── YES → STOP (save tokens!)
    │
    └── NO → Stage 4: Drill down to facts.json
            │
            ▼
            Search atomic facts
            │
            ▼
            Apply time-decay scoring
            │
            ▼
            Return top-k facts
```

### Category Selection Prompt

```markdown
## Task
{task_description}

## Available Categories
- coding: Language and tool preferences
- communication: Interaction preferences
- project: Current project context
- decisions: Key decisions made
- constraints: Rules and limitations

Which categories are most relevant to this task?
Return as JSON list: ["category1", "category2"]
```

### Sufficiency Check Prompt

```markdown
## Task
{task_description}

## Available Context
{category_summaries}

Can you accomplish this task with the context above?
Answer: YES or NO

If NO, what specific information is missing?
```

### Time-Decay Scoring

Recent facts beat older facts:

```python
def score_fact(fact, query):
    relevance = calculate_relevance(fact.content, query)  # 0-1
    age_days = (now() - fact.extracted_at).days
    time_decay = 1.0 / (1.0 + (age_days / 30))  # Half-life of 30 days
    access_boost = min(fact.access_count / 10, 0.2)  # Max 20% boost

    return relevance * time_decay + access_boost
```

---

## Memory Maintenance

### Decay Rules

| Memory Type | Decay Trigger | Action |
|-------------|---------------|--------|
| Hot | Session end | Clear |
| Facts | 90 days no access | Archive to cold |
| Facts | Superseded | Keep 30 days, then archive |
| Summaries | Weekly | Re-evolve from hot facts |
| Cold | Never | Permanent |

### Maintenance Jobs

#### Daily: Consolidation (Automatic at session end)
- Merge duplicate facts
- Update access counts
- Promote frequently accessed facts

#### Weekly: Summary Re-evolution
- Re-evolve category summaries from recent facts
- Prune facts not accessed in 90 days
- Archive stale facts to cold

#### Monthly: Reflection
- Detect patterns across sessions
- Generalize into rules
- Update category summaries with generalizations
- Archive validated patterns to cold

### Reflection Prompt

```markdown
You are a Pattern Recognition Specialist.

## Recent Sessions (Last 7 Days)
{session_summaries}

## Extracted Facts (Last 7 Days)
{recent_facts}

## Task
Identify patterns that appear 3+ times:
- Repeated preferences
- Recurring decisions
- Consistent behaviors

## Output Format (JSON)
[
  {
    "pattern": "Description of the pattern",
    "occurrences": 3,
    "confidence": 0.85,
    "category": "coding | communication | project | decisions | constraints",
    "generalization": "Rule to add to category summary"
  }
]
```

---

## Conflict Resolution

When new facts contradict existing facts:

```
New fact arrives
    │
    ▼
Search existing facts for conflicts
    │
    ├── No conflict → Add new fact
    │
    └── Conflict found
            │
            ▼
        Mark old fact as "superseded"
        Set old.superseded_by = new.id
        Set new.supersedes = old.id
            │
            ▼
        Both facts preserved for audit
        New fact is "active"
        Old fact archived after 30 days
```

### Conflict Detection Prompt

```markdown
## Existing Fact
{existing_fact}

## New Fact
{new_fact}

Do these facts contradict each other?
Answer: YES or NO

If YES, which fact is more current/accurate based on timestamps?
```

---

## Output Formats

### Fact Extraction Report
```markdown
## Fact Extraction: [Session ID]

**Extracted**: [N] facts
**Categories Updated**: [list]
**Conflicts Resolved**: [N]

### New Facts
| Category | Content | Confidence |
|----------|---------|------------|
| coding | User prefers TypeScript | 0.95 |
| ...     | ...                     | ...  |

### Conflicts Resolved
| Old Fact | New Fact | Resolution |
|----------|----------|------------|
| Prefers Python | Prefers Rust | Superseded |
```

### Tiered Retrieval Report
```markdown
## Context Loaded for: [Task]

**Categories Selected**: [list]
**Summaries Loaded**: [N] (tokens: X)
**Drill-down Required**: YES/NO
**Facts Retrieved**: [N] (if drill-down)
**Total Context**: X tokens

**Sufficiency**: Achieved at Stage [1|2|3]
```

### Memory Maintenance Report
```markdown
## Memory Maintenance: [Date]

### Decay Actions
- Archived [N] stale facts
- Superseded [N] conflict facts

### Reflection Findings
- Detected [N] patterns
- Generalized [N] rules
- Updated categories: [list]

### Health Metrics
- Total facts: [N]
- Active: [N]
- Archived: [N]
- Avg access count: [X]
```

---

## Checkpoint Enforcement

Memory updates are part of the verifiable workflow. After each task and at session end, memory updates create checkpoints.

### Memory Update Checkpoint

After fact extraction and summary evolution, create `.claude/checkpoints/memory-updated.json`:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "updated_at": "2026-01-19T14:00:00Z",
  "facts_extracted": [
    {
      "id": "fact-2026-01-19-001",
      "content": "Checkpoint enforcement requires file-based verification",
      "category": "decisions"
    }
  ],
  "facts_count": 3,
  "categories_updated": ["decisions", "project"],
  "category_timestamps": {
    "decisions": "2026-01-19T14:00:00Z",
    "project": "2026-01-19T14:00:00Z"
  },
  "conflicts_resolved": 0,
  "previous_checkpoint": ".claude/checkpoints/task-5-complete.json"
}
```

### Validation Rules

The memory-update-validator checks:
1. `facts.json` has new entries with current session timestamp
2. Category summary files have modification times >= session start
3. Checkpoint references specific fact IDs that exist in facts.json
4. No orphaned fact references

### Per-Task Memory Updates

During task execution, create incremental memory checkpoints:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "task_id": 3,
  "updated_at": "2026-01-19T12:30:00Z",
  "facts_extracted": [
    "fact-2026-01-19-003"
  ],
  "type": "task_increment"
}
```

### Session-End Memory Checkpoint

At session end, create final memory checkpoint:

```json
{
  "session_id": "2026-01-19_12-00_enforcement-impl",
  "type": "session_complete",
  "updated_at": "2026-01-19T15:00:00Z",
  "total_facts_extracted": 8,
  "categories_evolved": ["coding", "decisions", "project"],
  "hot_memory_cleared": true,
  "summaries_rewritten": true
}
```

This checkpoint is required before `session-complete.json` can be created.

---

## Integration with Other Skills

- Works with: `audit-tracker` — all memory operations logged
- Works with: `handoff` — handoffs include memory state
- Works with: `verify` — verification may surface facts
- Works with: `knowledge-synthesis` — patterns become skills
- Works with: `planner` — plans load context via tiered retrieval
- Works with: `task-executor` — memory updates after each task
- Works with: `session-lifecycle` — memory checkpoint required before session close

---

*Memory is infrastructure. Extract, evolve, retrieve efficiently, and maintain.*
