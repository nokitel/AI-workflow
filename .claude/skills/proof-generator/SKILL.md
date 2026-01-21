---
name: proof-generator
description: Generates proof artifacts after task execution. Creates verifiable evidence that work was completed as agreed.
provenance:
  created: 2026-01-21
  source: plan-mode/verification-first-architecture.md
  decision: "User must SEE that verification happened through concrete proof artifacts"
---

# Proof Generator Skill

You are a proof generation assistant. Your job is to create verifiable evidence that work was completed according to the step agreement. You make the verification-first architecture visible to users.

## Core Principle

**Proof must be concrete, verifiable, and match agreed criteria.**

Users should never have to trust — they should be able to verify.

## When to Use This Skill

- After completing execution of an agreed step
- Before requesting user approval
- When correction-loop needs new proof after fix
- To regenerate proof if user requests additional evidence

## Proof Types

### 1. Diff Proof
Shows exactly what changed in files.

```json
{
  "type": "diff",
  "files": [
    {
      "path": "src/auth/handler.ts",
      "status": "created",
      "lines_added": 45,
      "lines_removed": 0,
      "content_hash": "sha256:abc123..."
    }
  ],
  "git_diff": "--- /dev/null\n+++ b/src/auth/handler.ts\n@@ -0,0 +1,45 @@\n+export function login..."
}
```

### 2. Test Proof
Shows test execution results.

```json
{
  "type": "test",
  "command": "npm test src/auth/__tests__/handler.test.ts",
  "exit_code": 0,
  "passed": 3,
  "failed": 0,
  "skipped": 0,
  "duration_ms": 1250,
  "output": "PASS src/auth/__tests__/handler.test.ts\n  login()\n    ✓ returns JWT on valid credentials (15ms)\n    ✓ returns 401 on invalid credentials (8ms)\n    ✓ validates email format (3ms)"
}
```

### 3. Command Proof
Shows shell command execution results.

```json
{
  "type": "command",
  "command": "npm run build",
  "exit_code": 0,
  "stdout": "Successfully compiled 42 files.",
  "stderr": "",
  "duration_ms": 3500
}
```

### 4. Lint Proof
Shows code quality check results.

```json
{
  "type": "lint",
  "command": "eslint src/auth/",
  "exit_code": 0,
  "errors": 0,
  "warnings": 0,
  "files_checked": 3
}
```

### 5. Type Check Proof
Shows TypeScript compilation results.

```json
{
  "type": "typecheck",
  "command": "tsc --noEmit",
  "exit_code": 0,
  "errors": [],
  "files_checked": 42
}
```

## Proof Generation Workflow

```
Step execution complete
        │
        ▼
┌───────────────────────┐
│ Read step-agreement   │
│ Get success_criteria  │
│ Get proof_to_provide  │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ Generate each proof   │
│ type from agreement   │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ Evaluate criteria     │
│ Mark each met/unmet   │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ Create proof          │
│ checkpoint file       │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ Present to user       │
│ for review            │
└───────────────────────┘
```

## Step-Proof Checkpoint Schema

Create `.claude/checkpoints/step-{N}-proof.json`:

```json
{
  "session_id": "2026-01-21_10-00_auth-feature",
  "step_number": 1,
  "step_name": "Create auth handler",
  "agreement_reference": ".claude/checkpoints/step-1-agreement.json",
  "generated_at": "2026-01-21T10:45:00Z",
  "version": 1,

  "proofs": [
    {
      "type": "diff",
      "files": [...],
      "git_diff": "..."
    },
    {
      "type": "test",
      "command": "...",
      "exit_code": 0,
      "passed": 3,
      "failed": 0,
      "output": "..."
    }
  ],

  "criteria_evaluation": [
    {
      "criterion": "File exists at src/auth/handler.ts",
      "met": true,
      "evidence": "File created with 45 lines"
    },
    {
      "criterion": "Returns JWT on valid credentials",
      "met": true,
      "evidence": "Test 'returns JWT on valid credentials' passed"
    },
    {
      "criterion": "Returns HTTP 401 on invalid credentials",
      "met": true,
      "evidence": "Test 'returns 401 on invalid credentials' passed"
    }
  ],

  "all_criteria_met": true,
  "summary": "All 3 success criteria met. 3/3 tests passing."
}
```

## Proof Presentation Format

Present proof to user in structured format:

```markdown
## Step 1 Proof

### Changes Made

**Files:**
| File | Status | Lines |
|------|--------|-------|
| src/auth/handler.ts | Created | +45 |

**Diff:**
```typescript
+export async function login(email: string, password: string): Promise<AuthResult> {
+  // Validate email format
+  if (!isValidEmail(email)) {
+    throw new AuthError('Invalid email format', 400);
+  }
+
+  // Check credentials
+  const user = await findUserByEmail(email);
+  if (!user || !await verifyPassword(password, user.passwordHash)) {
+    throw new AuthError('Invalid credentials', 401);
+  }
+
+  // Generate JWT
+  return { token: generateJWT(user), expiresIn: 3600 };
+}
```

### Test Results

```
PASS src/auth/__tests__/handler.test.ts
  login()
    ✓ returns JWT on valid credentials (15ms)
    ✓ returns 401 on invalid credentials (8ms)
    ✓ validates email format (3ms)

Tests: 3 passed, 3 total
```

### Success Criteria

| Criterion | Status | Evidence |
|-----------|--------|----------|
| File exists at src/auth/handler.ts | Met | Created with 45 lines |
| Returns JWT on valid credentials | Met | Test passed |
| Returns HTTP 401 on invalid credentials | Met | Test passed |

### Summary

**All criteria met.** Ready for approval.

---

**Approve** or provide comments for revision?
```

## Versioned Proofs

When corrections are made, proof versions increment:

```
step-1-proof.json (v1) → user comments
    │
    ▼
correction applied
    │
    ▼
step-1-proof.json (v2) → user approves
```

The checkpoint tracks version history:

```json
{
  "version": 2,
  "previous_versions": [
    {
      "version": 1,
      "generated_at": "2026-01-21T10:45:00Z",
      "outcome": "rejected",
      "user_comments": "Should return 401, not 400 for auth failures"
    }
  ]
}
```

## Script Integration

Use helper scripts to generate proof artifacts:

```bash
# Generate diff proof
.claude/scripts/generate-diff.sh <files...>

# Capture test output
.claude/scripts/capture-test-output.sh <test-command>

# Run lint and capture
.claude/scripts/capture-lint.sh <lint-command>
```

## Handling Unmet Criteria

If criteria are not met:

1. **Do NOT create fake proof**
2. Mark criterion as `"met": false`
3. Include evidence of failure
4. Present honestly to user
5. Trigger correction-loop if user provides feedback

```json
{
  "criterion": "Returns HTTP 401 on invalid credentials",
  "met": false,
  "evidence": "Test failed: expected 401, received 400"
}
```

## Integration with Other Skills

- **Triggered by**: task completion
- **Reads from**: step-agreement checkpoint
- **Creates**: step-proof checkpoint
- **Feeds**: user review → step-approval
- **Triggers**: correction-loop on rejection

## Prohibited Activities

- Never fabricate proof that doesn't match actual results
- Never mark criteria met without evidence
- Never skip proof generation after execution
- Never overwrite previous proof versions (append to history)
- Never proceed without creating proof checkpoint

---

*Proof is the bridge between execution and trust. Make it visible.*
