# Research Report: Ralphy Verification Patterns

## Source
- **URL**: https://github.com/michaelshimeles/ralphy
- **Type**: GitHub Repo
- **Verified**: 2026-01-21 (HTTP 200)
- **Date Explored**: 2026-01-21
- **Relevance**: Medium-High (task orchestration, but NOT verification-focused)

## Summary

Ralphy is an autonomous AI coding loop that wraps AI CLI tools (Claude Code, OpenCode, Cursor, etc.) to run tasks until completion. It focuses on task orchestration and parallel execution, NOT on the verification/validation patterns the user is seeking. **Critical finding: Ralphy does NOT implement human-in-the-loop patterns, step-by-step verification, or "prove it works" mechanisms.** It operates in full-auto mode with retry logic for failures.

## Key Findings

### What Ralphy DOES (Task Orchestration)

1. **Retry Logic for Transient Failures** (`/tmp/ralphy/cli/src/execution/retry.ts:19-41`)
   - Retries on rate limits, timeouts, network errors
   - Configurable max retries (default: 3) and delay (default: 5s)
   - Pattern matching for retryable errors (429, timeout, connection reset)
   - **NOT verification** - just handles API/network failures

2. **Task Completion Tracking** (`/tmp/ralphy/cli/src/execution/sequential.ts:157-165`)
   - Marks tasks complete based on AI exit code success
   - Updates PRD file or YAML with completion status
   - **No validation** that work is actually correct

3. **Prompt Instructions for Testing** (`/tmp/ralphy/cli/src/execution/prompt.ts:55-70`)
   ```typescript
   // Instructions injected into every prompt:
   instructions.push(`${step}. Run tests and ensure they pass before proceeding`);
   instructions.push(`${step}. Run linting and ensure it passes`);
   instructions.push(`${step}. Ensure the code works correctly`);
   ```
   - **Relies on AI to self-verify** - no external validation
   - No proof that tests actually ran or passed

4. **Browser Automation for Visual Testing** (`/tmp/ralphy/cli/src/execution/browser.ts:44-67`)
   - Provides `agent-browser` commands for UI testing
   - Screenshot capability for visual verification
   - **Optional capability** - not enforced, no gates

5. **Progress Monitoring** (`/tmp/ralphy/ralphy.sh:1387-1448`)
   - Real-time step detection (Reading, Implementing, Testing, Committing)
   - Visual spinner with current step
   - **Informational only** - no gates or verification

### What Ralphy Does NOT Have (Gaps vs. User Requirements)

| User Requirement | Ralphy's Approach | Gap |
|------------------|-------------------|-----|
| Ask questions until confident | Runs with `--dangerously-skip-permissions` full auto | No questioning |
| Prove output works | Trusts AI exit code | No verification |
| Verification after EACH step | Single AI invocation per task | No step gates |
| Traceable proof at every stage | Progress log (optional) | Minimal traceability |
| Handle uncertainty | Retry on failure | No uncertainty handling |
| Checkpoint/gate mechanisms | None | Critical gap |

### Contradictions (Challenges Our Approach)

1. **Full Autonomy vs. Human-in-Loop**
   - Ralphy: `--dangerously-skip-permissions` for all engines
   - Our system: Strategic keypoints for user involvement
   - **Ralphy explicitly avoids user interaction**

2. **Trust-Based vs. Verify-Based**
   - Ralphy: Trusts AI to test and verify its own work
   - User wants: External verification that work is proven
   - **Fundamental philosophical difference**

3. **Task Granularity**
   - Ralphy: One task = one AI invocation (may include multiple steps)
   - User wants: Verification after EACH step within a task
   - **Ralphy has no sub-task verification**

### Novel Patterns Worth Noting

1. **AI-Assisted Merge Conflict Resolution** (`/tmp/ralphy/cli/src/execution/conflict-resolution.ts:8-27`)
   ```typescript
   function buildConflictResolutionPrompt(conflictedFiles: string[], branchName: string): string {
     return `You are resolving a git merge conflict...
     For each conflicted file:
     1. Read the file to see the conflict markers
     2. Understand what both versions are trying to do
     3. Edit the file to resolve the conflict
     4. Remove ALL conflict markers...`;
   }
   ```
   - Has verification check: confirms no conflict markers remain
   - **One of the few actual verification patterns in the codebase**

2. **Step Detection from AI Output** (`/tmp/ralphy/cli/src/engines/base.ts:264-336`)
   - Parses AI tool calls to detect current step
   - Could be extended for verification checkpoints
   - Pattern: Read JSON output, detect tool type, infer step

3. **Project Auto-Detection** (`/tmp/ralphy/cli/src/config/detector.ts:16-57`)
   - Detects language, framework, test/lint commands
   - Smart defaults reduce configuration burden
   - Pattern: Check for package.json/pyproject.toml/go.mod

4. **Parallel Execution with Isolated Worktrees** (`/tmp/ralphy/cli/src/execution/parallel.ts:34-116`)
   - Each agent gets isolated git worktree
   - Branches for each task
   - Merge phase with conflict resolution

## Comparison to Our System

| Aspect | Our Current State | Ralphy's Approach | Gap/Alignment |
|--------|-------------------|-------------------|---------------|
| Human-in-loop | Strategic keypoints, intent discovery | None (full auto) | We're better |
| Verification gates | Checkpoint files required | None | We're better |
| Step-by-step proof | ISC tracker, verify skill | None | We're better |
| Task retry | Not explicit | Well-implemented | Adopt pattern |
| Parallel execution | Mentioned in docs | Full implementation | Could adopt |
| AI output parsing | Not structured | Stream-JSON parsing | Could adopt |
| Project detection | Manual | Auto-detection | Could adopt |

## Observations for Synthesis

### What Ralphy Reveals About the Gap

The user's requirements are MORE ADVANCED than what Ralphy (or most AI task runners) provide:

1. **Ralphy assumes AI output is correct** - The user wants PROOF
2. **Ralphy's "verification" is instruction-based** - Tell AI to test, trust it did
3. **No checkpoint mechanism exists** - Tasks are atomic black boxes
4. **No confidence handling** - Either success or retry

### Patterns to NOT Adopt

- Full autonomy mode (`--dangerously-skip-permissions`)
- Trust-based verification (instructions only)
- Atomic task execution without sub-step gates

### Patterns Worth Considering

1. **Retryable Error Detection** (adopt)
   ```typescript
   const retryablePatterns = [
     /rate limit/i, /too many requests/i, /429/,
     /timeout/i, /network/i, /connection/i
   ];
   ```

2. **Step Detection from Tool Calls** (adapt)
   - Could use to trigger verification at each step
   - Parse AI output, detect step change, require verification

3. **Project Auto-Detection** (adopt)
   - Reduce configuration burden
   - Smart defaults for test/lint commands

4. **Merge Conflict Resolution Pattern** (adopt structure)
   - The ONE place Ralphy actually verifies
   - Check remaining conflicts after AI resolution

## Follow-up Sources

None identified - Ralphy is not a good source for verification patterns.

## Raw Notes

### File Structure
```
cli/src/
  execution/
    sequential.ts    # Main task loop
    parallel.ts      # Worktree-based parallel execution
    retry.ts         # Retry logic (simple)
    prompt.ts        # Prompt building with instructions
    browser.ts       # Browser automation
    conflict-resolution.ts  # AI-assisted merge conflicts
  engines/
    base.ts          # Step detection, output parsing
    claude.ts        # Claude Code wrapper
  config/
    detector.ts      # Project auto-detection
```

### Key Quotes from Code

From `prompt.ts`:
```typescript
instructions.push(`${step}. Ensure the code works correctly`);
```
- Note: "Ensure" is instruction to AI, not verification by system

From `sequential.ts`:
```typescript
if (aiResult.success) {
  spinner.success();
  await taskSource.markComplete(task.id);
}
```
- Note: `success` is just exit code, not validation of work

### Verification Checklist Assessment

- [x] URL verified as accessible
- [x] Source fully explored
- [x] Findings cite specific locations (file:line)
- [x] Facts distinguished from observations
- [x] Comparisons to existing system documented
- [x] Output follows standard format

## Conclusion

**Ralphy is NOT a good source for verification patterns.** It is an orchestration tool that:
- Automates task execution
- Trusts AI to verify its own work
- Has minimal external validation

The user's requirements for "prove it works", "verification after EACH step", and "traceable proof at every stage" are NOT addressed by Ralphy.

**Recommendation**: Look for sources that focus on:
- AI safety and verification frameworks
- Test-driven AI development
- Human-in-the-loop AI systems
- Proof-carrying code patterns

The user's desired system is more advanced than current AI coding assistants - it requires building something novel, not copying existing patterns from tools like Ralphy.

---

*Document what is. Let synthesis determine what should be.*
