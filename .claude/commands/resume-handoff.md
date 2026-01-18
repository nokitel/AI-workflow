---
name: resume-handoff
description: Resume work from a previous session's handoff document.
---

# Resume Handoff Command

Resume work from a handoff document, verifying current state matches documented state.

## Usage

```
Resume from handoff: [filename or path]
```

Or:

```
Continue from latest handoff
```

## Workflow

1. **Load handoff document**: Read the specified handoff file
2. **Verify file existence**: Check that referenced files still exist
3. **Check for changes**: Compare current state to documented state
4. **Present state comparison**: Show what's changed since handoff
5. **Confirm action items**: Review and prioritize next steps
6. **Begin work**: Start from documented next steps

## State Verification

Before resuming, verify:

```markdown
## State Verification

### Referenced Files
| File | Status | Notes |
|------|--------|-------|
| `path/to/file.ts` | Exists | No changes since handoff |
| `path/to/test.ts` | Modified | [Diff summary] |

### Git Status
- Branch: [current branch]
- Expected: [handoff branch]
- Match: Yes | No

### Changes Since Handoff
[Summary of any changes detected]
```

## Resume Confirmation

Present to user before proceeding:

```markdown
## Ready to Resume: [Task Name]

**Handoff Date**: YYYY-MM-DD
**Status**: [status from handoff]
**Completion**: ~X%

### State Verification
- [x] Files exist
- [x] On correct branch
- [ ] Changes detected: [summary]

### Action Items (from handoff)
1. [ ] [Action 1]
2. [ ] [Action 2]

### Open Questions (from handoff)
- [Question 1]
- [Question 2]

**Proceed with action items?**
```

## Handling Conflicts

If state has changed since handoff:

```markdown
## State Conflict Detected

The codebase has changed since this handoff was created.

### Changes Detected
- `path/to/file.ts` — Modified (see diff below)
- `path/to/new.ts` — New file

### Options
- **A**: Review changes and update action items
- **B**: Proceed with original action items anyway
- **C**: Abandon this handoff and start fresh

**Which approach do you prefer?**
```

## Output Format

```markdown
## Resuming from Handoff

**File**: memory/handoffs/[filename].md
**Created**: YYYY-MM-DD

[State verification as above]

---

**Ready to continue.** Starting with: [First action item]
```
