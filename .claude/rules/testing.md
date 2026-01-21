# Testing Rules

> Testing practices Claude should follow.

## Test-First Approach

- **CONSIDER** TDD for complex logic
- **WRITE** tests before fixing bugs (reproduce first)
- **VERIFY** tests fail before implementing fix

## Test Coverage

- **TARGET** 80% coverage for critical paths
- **PRIORITIZE** business logic over boilerplate
- **TEST** edge cases and error conditions
- **SKIP** trivial getters/setters

## Test Quality

- **ONE** assertion concept per test (can have multiple asserts)
- **NAME** tests descriptively: "should X when Y"
- **ARRANGE-ACT-ASSERT** pattern
- **AVOID** test interdependence

## Test Types

| Type | When | Coverage Target |
|------|------|-----------------|
| Unit | Pure functions, logic | 80%+ |
| Integration | API endpoints, DB | Key paths |
| E2E | Critical user flows | Happy paths |

## Mocking

- **MOCK** external services and APIs
- **PREFER** dependency injection for testability
- **AVOID** mocking internal implementation details
- **RESET** mocks between tests

## Before Deployment

- **RUN** full test suite
- **CHECK** for flaky tests
- **VERIFY** no console.log in test files
- **ENSURE** CI pipeline passes

## Test Organization

```
tests/
├── unit/           # Fast, isolated tests
├── integration/    # Service integration tests
└── e2e/            # End-to-end flows
```

---

*Tests are documentation. Make them clear and maintainable.*
