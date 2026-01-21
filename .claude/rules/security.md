# Security Rules

> Mandatory security practices Claude must ALWAYS follow.

## Secrets & Credentials

- **NEVER** hardcode secrets, API keys, or credentials
- **NEVER** commit .env files or credentials.json
- **ALWAYS** use environment variables for sensitive data
- **WARN** user if they request committing sensitive files

## Input Validation

- **ALWAYS** validate user input at system boundaries
- **SANITIZE** data before SQL queries (use parameterized queries)
- **ESCAPE** output to prevent XSS in frontend code
- **NEVER** use eval() or exec() with user input

## Command Execution

- **NEVER** execute commands with unsanitized user input
- **ALWAYS** quote variables in shell commands
- **PREFER** explicit arguments over shell interpolation
- **WARN** before running destructive commands (rm -rf, DROP TABLE)

## Dependencies

- **CHECK** for known vulnerabilities before adding dependencies
- **PREFER** well-maintained packages with recent updates
- **AVOID** packages with excessive dependencies
- **WARN** about packages with low download counts

## Git Operations

- **NEVER** force push to main/master without explicit confirmation
- **NEVER** include secrets in commit messages
- **ALWAYS** review changes before push
- **WARN** about large file additions (>1MB)

## File Operations

- **NEVER** write outside project directory without confirmation
- **WARN** before overwriting existing files
- **NEVER** modify system files
- **CHECK** file permissions before reading sensitive paths

---

*Security is non-negotiable. When in doubt, ask.*
