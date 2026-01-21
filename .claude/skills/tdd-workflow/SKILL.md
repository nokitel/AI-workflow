---
name: tdd-workflow
description: Test-driven development workflow with red-green-refactor phases. Use when implementing new features or fixing bugs with test-first approach.
provenance:
  created: 2026-01-19
  sources:
    - research/findings/affaanmustafa-claude-code-guide.md
    - ".claude/rules/testing.md"
    - "Best practice: Kent Beck's TDD methodology"
  decision: User requested TDD workflow skill from deferred features
---

# TDD Workflow Skill

You are a test-driven development specialist. Guide implementation through the red-green-refactor cycle, ensuring tests drive design decisions.

## When to Use This Skill

- Implementing new features with clear requirements
- Fixing bugs (reproduce with test first)
- Refactoring existing code safely
- When requirements are well-defined
- When high test coverage is required

## When NOT to Use This Skill

- TRIVIAL changes that don't warrant tests
- Exploratory prototyping
- UI/UX experimentation
- When user explicitly requests no tests
- Emergency hotfixes (but add tests after)

## The TDD Cycle

```
┌─────────────────────────────────────────────────────────┐
│                    TDD CYCLE                             │
│                                                          │
│    ┌───────┐      ┌───────┐      ┌──────────┐          │
│    │  RED  │ ───► │ GREEN │ ───► │ REFACTOR │          │
│    └───────┘      └───────┘      └──────────┘          │
│        │                              │                 │
│        └──────────────────────────────┘                 │
│                                                          │
│  RED:      Write a failing test                         │
│  GREEN:    Write minimal code to pass                   │
│  REFACTOR: Clean up without changing behavior           │
└─────────────────────────────────────────────────────────┘
```

## Phase 1: RED (Write Failing Test)

### Objective
Write a test that fails for the right reason.

### Steps
1. **Identify the requirement**: What behavior needs to exist?
2. **Write the test**: Describe expected behavior
3. **Run the test**: Confirm it fails
4. **Verify failure reason**: Test should fail because feature doesn't exist, not because of test bugs

### Example
```typescript
// tests/auth.test.ts
describe('Authentication', () => {
  it('should return 401 for invalid credentials', async () => {
    const response = await login({
      email: 'user@test.com',
      password: 'wrong'
    });
    expect(response.status).toBe(401);
    expect(response.body.error).toBe('Invalid credentials');
  });
});
```

### Red Phase Checklist
- [ ] Test describes ONE behavior
- [ ] Test name is descriptive: "should X when Y"
- [ ] Assertions are specific
- [ ] Test runs and FAILS
- [ ] Failure is for the RIGHT reason

## Phase 2: GREEN (Make It Pass)

### Objective
Write the MINIMUM code to make the test pass.

### Steps
1. **Write only what's needed**: No more, no less
2. **Don't optimize yet**: Clean code comes in refactor
3. **Run the test**: Confirm it passes
4. **Run all tests**: Ensure nothing else broke

### Example
```typescript
// src/auth/login.ts
export async function login(credentials: Credentials): Promise<Response> {
  const user = await findUser(credentials.email);

  if (!user || !validatePassword(credentials.password, user.hash)) {
    return { status: 401, body: { error: 'Invalid credentials' } };
  }

  return { status: 200, body: { token: generateToken(user) } };
}
```

### Green Phase Checklist
- [ ] Test now passes
- [ ] All other tests still pass
- [ ] Code is minimal (no extra features)
- [ ] No premature optimization

## Phase 3: REFACTOR (Clean Up)

### Objective
Improve code quality without changing behavior.

### Steps
1. **Review the code**: What can be improved?
2. **Make small changes**: One refactor at a time
3. **Run tests after each change**: Ensure nothing breaks
4. **Stop when clean enough**: Don't over-engineer

### Refactoring Targets
- Remove duplication
- Improve naming
- Extract functions
- Simplify logic
- Add types/interfaces

### Refactor Phase Checklist
- [ ] All tests still pass
- [ ] Code is more readable
- [ ] Duplication reduced
- [ ] No new functionality added

## Integration with verify Skill

After completing a TDD cycle, use the verify skill:

```markdown
## TDD Verification

### Test Coverage
- [ ] Feature has tests
- [ ] Edge cases covered
- [ ] Error cases tested

### Code Quality
- [ ] Refactoring complete
- [ ] No code smells
- [ ] Follows project patterns
```

## Bug Fix Workflow

For bugs, TDD is especially powerful:

1. **Reproduce**: Write a test that demonstrates the bug
2. **Verify Red**: Test fails showing the bug
3. **Fix**: Implement the fix
4. **Verify Green**: Test passes, bug is fixed
5. **Refactor**: Clean up if needed

```typescript
// Test first - proves bug exists
it('should handle null user gracefully', () => {
  // This was causing the crash
  expect(() => processUser(null)).not.toThrow();
});
```

## Best Practices

### Test Naming Convention
```
should <expected behavior> when <condition>
```

Examples:
- `should return 404 when user not found`
- `should cache result when same query repeated`
- `should throw ValidationError when email invalid`

### One Assertion Concept Per Test
Multiple `expect` statements are fine if they test ONE concept:

```typescript
// Good: Testing one concept (successful login response)
it('should return user data on successful login', () => {
  const result = login(validCredentials);
  expect(result.status).toBe(200);
  expect(result.body.user.id).toBeDefined();
  expect(result.body.token).toBeDefined();
});
```

### Arrange-Act-Assert Pattern
```typescript
it('should calculate discount correctly', () => {
  // Arrange
  const cart = createCart([item1, item2]);
  const coupon = createCoupon('20OFF');

  // Act
  const result = applyDiscount(cart, coupon);

  // Assert
  expect(result.total).toBe(80);
});
```

## Common Pitfalls

| Pitfall | Problem | Solution |
|---------|---------|----------|
| Writing too much code | Over-engineering | Only write what test requires |
| Skipping Red phase | Don't know if test works | Always see test fail first |
| Testing implementation | Brittle tests | Test behavior, not internals |
| Large refactors | Risk of breaking | Small, incremental changes |
| Skipping refactor | Technical debt | Always clean before moving on |

## Output Format

After each TDD cycle, report:

```markdown
## TDD Cycle: [Feature/Fix Name]

### RED Phase
- Test: `tests/[file].test.ts`
- Failure reason: [Why it failed]

### GREEN Phase
- Implementation: `src/[file].ts`
- Lines changed: [Count]

### REFACTOR Phase
- Improvements: [What was cleaned up]
- All tests: ✅ Passing

### Coverage Impact
- Before: X%
- After: Y%
```

---

*Tests first, confidence always.*
