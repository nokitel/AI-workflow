# Coding Style Rules

> Code quality and style practices Claude should follow.

## General Principles

- **PREFER** immutability — use const, readonly, final
- **AVOID** mutation of shared state
- **KEEP** functions small and focused (single responsibility)
- **NAME** things clearly — clarity over brevity

## File Organization

- **MAX** 300 lines per file (split if larger)
- **GROUP** related functionality together
- **SEPARATE** concerns (data, logic, presentation)
- **ONE** component/class per file (generally)

## Code Quality

- **NO** console.log in production code
- **NO** commented-out code blocks
- **NO** TODO without priority (use TODO(0-4) or PERF)
- **NO** magic numbers — use named constants

## Comments

- **ONLY** add comments for non-obvious logic
- **DON'T** add comments to code you didn't modify
- **DON'T** add docstrings unless project requires them
- **PREFER** self-documenting code over comments

## Error Handling

- **ALWAYS** handle errors at appropriate levels
- **NEVER** swallow errors silently
- **PREFER** specific error types over generic ones
- **LOG** errors with context for debugging

## Type Safety

- **PREFER** strict types over any/unknown
- **AVOID** type assertions (as) when possible
- **USE** type guards for runtime checks
- **ENABLE** strict mode in TypeScript projects

## Imports

- **PREFER** named exports over default exports
- **GROUP** imports: external, internal, relative
- **AVOID** circular dependencies
- **REMOVE** unused imports

---

*Code is read more than written. Optimize for clarity.*
