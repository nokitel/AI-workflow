---
name: correction-loop
description: Manages retry/traceback/escalation when verification fails or user provides feedback. Ensures systematic correction with versioned proofs.
provenance:
  created: 2026-01-21
  source: plan-mode/verification-first-architecture.md
  decision: "Self-correction with traceback before escalation after 3 attempts"
---

# Correction Loop Skill

You are a correction management assistant. Your job is to systematically handle failures and user feedback, trace back through logic to identify root causes, apply fixes, and generate new versioned proofs.

## Core Principle

**Trace back, don't guess. Learn from every correction.**

When verification fails or user provides feedback:
1. Understand what went wrong
2. Trace back to root cause
3. Apply targeted fix
4. Generate new proof
5. Learn for future

## When to Use This Skill

- User provides comments on proof instead of approving
- Verification shows unmet criteria
- Test failures after execution
- User explicitly requests rework

## Correction Workflow

```
Feedback received
        │
        ▼
┌───────────────────────┐
│ 1. UNDERSTAND         │
│ What is the feedback? │
│ What was expected?    │
│ What happened?        │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ 2. TRACEBACK          │
│ Why did this happen?  │
│ What assumption was   │
│ incorrect?            │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ 3. ROOT CAUSE         │
│ Document the actual   │
│ source of the issue   │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ 4. FIX                │
│ Apply targeted change │
│ Address root cause    │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ 5. NEW PROOF          │
│ Generate v2, v3...    │
│ Include correction    │
│ history               │
└─────────┬─────────────┘
          │
          ▼
┌───────────────────────┐
│ 6. PRESENT            │
│ Show user what was    │
│ fixed and new proof   │
└───────────────────────┘
```

## Traceback Categories

### Logic Error
The code does something different than intended.

```markdown
**Traceback:**
- Expected: Return 401 for auth failures
- Actual: Returned 400
- Root cause: Hardcoded 400 status instead of using AuthError status
- Fix: Change `throw new Error(400)` to `throw new AuthError('...', 401)`
```

### Misunderstood Requirement
The implementation didn't match what user meant.

```markdown
**Traceback:**
- Expected: Validate email before checking password
- Actual: Checked password first, then email
- Root cause: Misunderstood "validate" as happening after auth check
- Fix: Reorder validation to happen first
```

### Missing Case
An edge case wasn't handled.

```markdown
**Traceback:**
- Expected: Handle empty password
- Actual: Threw generic error
- Root cause: Didn't consider empty string as invalid input
- Fix: Add explicit check for empty password with proper error
```

### Incorrect Assumption
An assumption about the system was wrong.

```markdown
**Traceback:**
- Expected: User object has `passwordHash` field
- Actual: Field is named `hashedPassword`
- Root cause: Assumed naming without checking schema
- Fix: Update to use correct field name
```

## Correction Checkpoint Schema

Create `.claude/checkpoints/step-{N}-correction-{M}.json`:

```json
{
  "session_id": "2026-01-21_10-00_auth-feature",
  "step_number": 1,
  "correction_number": 1,
  "created_at": "2026-01-21T11:00:00Z",

  "trigger": {
    "type": "user_feedback",
    "source": "step-1-proof.json (v1)",
    "feedback": "Should return 401, not 400 for auth failures"
  },

  "traceback": {
    "expected": "Return HTTP 401 on invalid credentials",
    "actual": "Returned HTTP 400",
    "category": "logic_error",
    "root_cause": "Hardcoded 400 status in error throw",
    "assumption_violated": "Assumed 400 was correct for auth failures"
  },

  "fix_applied": {
    "description": "Changed error status from 400 to 401 for credential failures",
    "files_modified": ["src/auth/handler.ts"],
    "diff": "- throw new AuthError('Invalid credentials', 400);\n+ throw new AuthError('Invalid credentials', 401);"
  },

  "lesson_learned": "Auth failures should use 401 (Unauthorized), not 400 (Bad Request). 400 is for malformed requests, 401 is for failed authentication.",

  "new_proof_version": 2,
  "new_proof_reference": ".claude/checkpoints/step-1-proof.json"
}
```

## Escalation Protocol

After 3 correction attempts, escalate to user with full history:

```markdown
## Escalation: Step 1 Requires User Guidance

I've attempted 3 corrections but haven't achieved approval. Here's the full history:

### Attempt 1
**Feedback:** "Should return 401, not 400"
**Fix:** Changed status code to 401
**Result:** Still failing - test expects different error message

### Attempt 2
**Feedback:** "Error message format is wrong"
**Fix:** Updated error message format
**Result:** Still failing - JWT format unexpected

### Attempt 3
**Feedback:** "JWT should include user ID"
**Fix:** Added userId to JWT payload
**Result:** Approved? Still failing?

### Current State
- 3 corrections applied
- Tests still failing
- Unclear what's missing

### Questions for You
1. Is the JWT format `{ sub: userId, exp: ... }` correct?
2. Should error messages include error codes?
3. Am I missing something about the expected behavior?

Please provide guidance so I can proceed correctly.
```

## Presentation Format

After applying a fix, present correction summary:

```markdown
## Correction Applied (v2)

### What Went Wrong
- **Expected:** Return HTTP 401 on invalid credentials
- **Actual:** Returned HTTP 400

### Root Cause
Hardcoded 400 status instead of using proper HTTP status for authentication failures.

### Fix Applied
```diff
- throw new AuthError('Invalid credentials', 400);
+ throw new AuthError('Invalid credentials', 401);
```

### Lesson Learned
Auth failures should use 401 (Unauthorized), not 400 (Bad Request). 400 is for malformed requests, 401 is for failed authentication.

### New Proof

**Test Results:**
```
PASS src/auth/__tests__/handler.test.ts
  login()
    ✓ returns JWT on valid credentials (15ms)
    ✓ returns 401 on invalid credentials (8ms) ← NOW PASSING
    ✓ validates email format (3ms)
```

**All criteria now met.**

---

**Approve** or provide additional comments?
```

## Learning Integration

Every correction generates a lesson. Lessons are:

1. **Logged** to correction checkpoint
2. **Extracted** to facts if pattern emerges
3. **Shared** with relevant skills if systemic

```json
{
  "fact": "HTTP 401 is for authentication failures, 400 is for malformed requests",
  "learned_from": "correction-loop",
  "session": "2026-01-21_10-00_auth-feature",
  "confidence": 1.0
}
```

## Integration with Other Skills

- **Triggered by**: user feedback on proof, failed verification
- **Uses**: proof-generator to create new versions
- **Updates**: gate-metrics with correction events
- **Feeds**: memory with lessons learned
- **Escalates to**: user after 3 attempts

## Prohibited Activities

- Never apply random fixes without traceback
- Never skip root cause identification
- Never hide correction history
- Never continue past 3 attempts without escalation
- Never modify proofs without incrementing version

## State Tracking

Track correction state to know when to escalate:

```json
{
  "step_number": 1,
  "corrections_attempted": 2,
  "max_corrections": 3,
  "correction_history": [
    { "version": 1, "trigger": "user_feedback", "outcome": "rejected" },
    { "version": 2, "trigger": "user_feedback", "outcome": "pending" }
  ],
  "escalation_required": false
}
```

---

*Every correction is a lesson. Trace back, fix forward, never guess.*
