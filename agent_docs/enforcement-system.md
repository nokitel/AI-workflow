# Enforcement System Documentation

> Making workflow compliance verifiable, not just documented.

## Overview

The enforcement system uses file-based checkpoints to verify workflow compliance. Every phase creates an artifact, every gate validates that artifact.

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│   ACTION    │───▶│  ARTIFACT   │───▶│    GATE     │
│  (Claude)   │    │   (File)    │ (Validator) │
└─────────────┘    └─────────────┘    └─────────────┘
```

## Gate Sequence

| Gate | Checkpoint | Validates | Blocks |
|------|------------|-----------|--------|
| 0 | session.json | Session started properly | All file edits |
| 1 | context-loaded.json | Required files read | Planning |
| 2 | research/active/*.md | Research conducted | Planning |
| 3 | intent-verified.json | Intent clarified | Execution |
| 4 | context-trimmed.json | Context managed | Large plans |
| 5 | plan-approved.json | Plan approved | Task execution |
| 6 | task-N-complete.json | Each task complete | Next task |
| 7 | verification.json | All verified | Session close |
| 8 | session-complete.json | Session finalized | Clean exit |

## Validation Scripts

All scripts are in `.claude/scripts/`:

| Script | Purpose |
|--------|---------|
| `validate-checkpoint.sh` | Validate single checkpoint |
| `create-checkpoint.sh` | Create checkpoint with validation |
| `validate-plan.sh` | Validate plan checkpoint |
| `validate-task-chain.sh` | Validate task execution chain |
| `validate-verification.sh` | Validate verification checkpoint |
| `validate-session-complete.sh` | Validate session completion |
| `validate-all-gates.sh` | Validate all gates at once |

## Usage

### Check All Gates
```bash
.claude/scripts/validate-all-gates.sh --verbose
```

### Validate Specific Checkpoint
```bash
.claude/scripts/validate-checkpoint.sh session .claude/checkpoints/session.json
```

### Create New Checkpoint
```bash
.claude/scripts/create-checkpoint.sh session
```

## Known Limitations

### 1. Hooks Cannot Truly Block

Claude Code hooks execute and output warnings, but cannot actually prevent tool execution. The hooks serve as reminders, not enforcers.

**Mitigation**:
- Skills are designed to check checkpoints before proceeding
- Documentation emphasizes the workflow
- Next session bootstrap checks for incomplete previous sessions

### 2. Context Measurement is Estimation

There's no direct API to get exact context window usage. The context-trimmer skill estimates based on files read.

**Mitigation**:
- Use conservative 60% target
- Warn at 50%
- Create handoff proactively

### 3. Self-Reporting Risk

Claude creates its own checkpoints, so it could theoretically create false checkpoints.

**Mitigation**:
- Checkpoints include timestamps (from system, not Claude)
- File modification times are externally verifiable
- Checkpoints reference specific file line numbers
- Chain of custody via previous_checkpoint references
- External script validation possible

### 4. No External Validator Process

Ideally, a separate process would validate checkpoints, but Claude Code runs in a single process.

**Mitigation**:
- Validation scripts can be run manually
- Git hooks could validate on commit
- CI/CD could validate before merge

## Best Practices

### For Users

1. **Run bootstrap at session start**: `/session-lifecycle`
2. **Check gates periodically**: `.claude/scripts/validate-all-gates.sh`
3. **Create handoffs proactively**: Before context gets heavy
4. **Review checkpoints**: They're your audit trail

### For Claude

1. **Create checkpoints immediately**: After each phase
2. **Reference previous checkpoints**: Maintain chain of custody
3. **Use validation scripts**: Verify before proceeding
4. **Document blockers**: Don't skip, document and ask

## Integration Points

### With Hooks (settings.json)

- PreToolUse: Gate warnings before edits
- PostToolUse: Audit logging
- Stop: Session completion check
- PreCompact: Handoff reminder

### With Skills

- session-lifecycle: Creates session.json, session-complete.json
- context-loader: Creates context-loaded.json
- research-tracker: Creates research files
- intent-discovery: Creates intent-verified.json
- context-trimmer: Creates context-trimmed.json
- planner: Creates plan-approved.json
- task-executor: Creates task-N-complete.json
- memory: Creates memory-updated.json
- verify: Creates verification.json
- audit-tracker: Compiles all into session audit

## Troubleshooting

### "Gate X failed"

1. Check which checkpoint is missing
2. Run the corresponding skill
3. Validate the checkpoint was created
4. Re-run gate validation

### "Session incomplete"

1. Check for handoff document
2. Resume using `/resume-handoff`
3. Complete remaining checkpoints
4. Close session properly

### "Checkpoint validation failed"

1. Read the checkpoint file
2. Check required fields
3. Verify referenced files exist
4. Re-create if necessary

---

*Enforcement is documentation that verifies itself.*
