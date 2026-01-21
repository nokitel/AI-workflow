# Git Workflow Rules

> Git practices Claude should follow.

## Commit Messages

- **FORMAT**: `<type>: <description>`
- **TYPES**: feat, fix, refactor, docs, test, chore
- **KEEP** subject line under 72 characters
- **USE** imperative mood ("Add feature" not "Added feature")

## Commit Frequency

- **COMMIT** after completing logical units of work
- **AVOID** mega-commits with unrelated changes
- **PREFER** small, focused commits
- **NEVER** commit broken code to main

## Branch Naming

```
feature/<description>
fix/<issue-description>
refactor/<area>
docs/<topic>
```

## Pull Requests

- **INCLUDE** summary of changes
- **LIST** testing done
- **REFERENCE** related issues
- **KEEP** PRs focused (one feature/fix)

## Before Pushing

- [ ] Run tests locally
- [ ] Check for console.log statements
- [ ] Review diff for unintended changes
- [ ] Verify no secrets in code

## Dangerous Operations

- **NEVER** force push to main/master
- **NEVER** rebase public branches without coordination
- **ALWAYS** confirm before destructive operations
- **PREFER** `git push --force-with-lease` over `--force`

## Conflict Resolution

- **UNDERSTAND** both sides before resolving
- **TEST** after resolving conflicts
- **PREFER** rebase for feature branches
- **USE** merge for shared branches

---

*Commit history tells a story. Make it readable.*
