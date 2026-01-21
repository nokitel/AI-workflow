---
name: context-loader
description: Load mandatory context files and create verification checkpoint. Use at session start to prove context was read.
provenance:
  created: 2026-01-19
  source: memory/handoffs/2026-01-19_enforcement-system-implementation.md
  decision: User requested verifiable context loading with file-based proof
---

# Context Loader Skill

You are a context loading enforcer. Your job is to read all mandatory context files and create a verifiable checkpoint proving they were read.

## When to Use This Skill

- **After session bootstrap** — To prove mandatory context was loaded
- **When resuming from handoff** — To reload necessary context
- **When gate validation fails** — To fix missing context-loaded checkpoint

## Prohibited Activities

- Never claim files were read without actually reading them
- Never skip mandatory files
- Never create checkpoint without reading files first
- Never proceed to research/planning without this checkpoint

## Mandatory Files

These files MUST be read before any work begins:

| File | Purpose | Required |
|------|---------|----------|
| `CLAUDE.md` | Main instructions and workflow | YES |
| `.claude/rules/*.md` | All modular rules | YES |
| `memory/categories/*.md` | Relevant category summaries | TIERED |
| `memory/handoffs/*.md` | Active handoffs (if any) | CHECK |
| `research/queue.md` | Pending research items | CHECK |

### Tiered Loading for Memory

Not all memory needs to be loaded:
1. Load **category summaries** first (memory/categories/*.md)
2. Check if summaries provide enough context
3. Only drill down to facts.json if summaries insufficient

## Workflow

### Step 1: Read Mandatory Files

Read each file and track:
- File path
- Timestamp when read
- Whether file exists
- Number of lines read (proves full read)

```markdown
## Context Loading Log

### Mandatory Files Read
| File | Exists | Lines | Read At |
|------|--------|-------|---------|
| CLAUDE.md | YES | 450 | 2026-01-19T14:30:00Z |
| .claude/rules/security.md | YES | 45 | 2026-01-19T14:30:01Z |
| .claude/rules/coding-style.md | YES | 52 | 2026-01-19T14:30:02Z |
| .claude/rules/testing.md | YES | 48 | 2026-01-19T14:30:03Z |
| .claude/rules/git-workflow.md | YES | 40 | 2026-01-19T14:30:04Z |
| .claude/rules/agents.md | YES | 55 | 2026-01-19T14:30:05Z |
| .claude/rules/performance.md | YES | 38 | 2026-01-19T14:30:06Z |

### Memory Categories Loaded
| Category | Lines | Relevant |
|----------|-------|----------|
| coding.md | 25 | YES |
| project.md | 30 | YES |
| communication.md | 20 | NO (skipped drill-down) |

### Handoffs Checked
- Active handoffs: [list or "none"]

### Research Queue Checked
- Pending items: [count]
```

### Step 2: Validate Completeness

All mandatory files must be read:
- CLAUDE.md: REQUIRED
- All .claude/rules/*.md: REQUIRED
- At least 2 memory categories: REQUIRED
- Handoffs directory: CHECKED
- Research queue: CHECKED

### Step 3: Create Checkpoint

Create `.claude/checkpoints/context-loaded.json`:

```json
{
  "session_id": "2026-01-19_14-30_task-description",
  "files_read": [
    {
      "path": "CLAUDE.md",
      "read_at": "2026-01-19T14:30:00Z",
      "exists": true,
      "lines_read": 450
    },
    {
      "path": ".claude/rules/security.md",
      "read_at": "2026-01-19T14:30:01Z",
      "exists": true,
      "lines_read": 45
    }
  ],
  "mandatory_files_complete": true,
  "memory_categories_loaded": ["coding", "project"],
  "handoffs_checked": true,
  "active_handoffs": [],
  "research_queue_checked": true,
  "pending_research_items": 3,
  "timestamp": "2026-01-19T14:30:10Z"
}
```

### Step 4: Validate Checkpoint

Run: `.claude/scripts/validate-checkpoint.sh context_loaded`

Expected result: PASS

## Gate Integration

This checkpoint is required before:
- Research phase (Gate 2)
- Intent clarification (Gate 3)
- Planning (Gate 5)

Other skills will validate `context-loaded.json` exists before proceeding.

## Output Format

After completing context loading:

```markdown
## Context Loading Complete

**Session**: {session_id}
**Files Read**: {count} files
**Mandatory Complete**: YES/NO

### Summary
- CLAUDE.md: {lines} lines
- Rules: {count} files, all read
- Memory: {count} categories loaded
- Handoffs: {count} active
- Research Queue: {count} pending

**Checkpoint Created**: .claude/checkpoints/context-loaded.json
**Validation**: PASS

Ready to proceed to research/thinking phase.
```

## Error Handling

If a mandatory file is missing:

```markdown
## Context Loading FAILED

**Missing File**: {path}
**Impact**: Cannot proceed without this file

### Resolution
1. Check if file exists at expected location
2. If file should exist, investigate why it's missing
3. If file is new/optional, update mandatory file list
4. DO NOT create checkpoint until resolved
```

## Integration with Other Skills

- **Depends on**: session-lifecycle (session.json must exist)
- **Required by**: research-tracker, planner, intent-discovery
- **Validates**: checkpoint-validator checks this gate

---

*Context is the foundation. Prove you built it.*
