---
name: review-pr
description: Review a pull request for correctness, style, security, and convention adherence. Use when asked to review a PR, check a PR, give feedback on a PR, or when given a PR number or URL to review.
---

# Review PR

Review a pull request and produce structured, actionable feedback. Distinguish blocking issues from suggestions.

## Process

### 1. Fetch the PR

Accept a PR number (e.g. `42`) or URL. Use `gh` to fetch the diff and PR metadata:

```
gh pr view <number> --json title,body,files,baseRefName
gh pr diff <number>
```

If the user did not provide a PR number, check if the current branch has an open PR with `gh pr view`.

### 2. Understand the context

- Read the PR title and description to understand intent.
- Identify which files changed and what areas of the codebase are affected.
- Check for a CLAUDE.md, contributing guide, or linter config to learn project conventions.
- Review surrounding code in modified files for context (not just the diff).

### 3. Review the diff

Evaluate every changed file against these criteria:

**Correctness**
- Logic errors, off-by-one mistakes, race conditions
- Missing error handling or edge cases
- Broken contracts with callers or dependencies
- Changes that don't match the stated PR intent

**Style & maintainability**
- Naming clarity, dead code, unnecessary complexity
- Violations of patterns established elsewhere in the codebase
- Missing or misleading comments

**Security (OWASP Top 10)**
- Injection flaws (SQL, command, template)
- Broken authentication or authorization
- Sensitive data exposure (secrets, PII in logs)
- Insecure deserialization, SSRF, path traversal

**Project conventions**
- Patterns from CLAUDE.md, linter configs, or existing code
- Test coverage expectations
- File organization and naming conventions

### 4. Produce the review

Output a structured review using this format:

```
## Summary
One-paragraph assessment: what the PR does, overall quality, and whether it is ready to merge.

## Blocking Issues
Items that MUST be fixed before merging. Each entry:
- **[File:line]** — Description of the problem and why it blocks.
  Suggested fix: concrete recommendation.

## Suggestions
Non-blocking improvements. Each entry:
- **[File:line]** — Description and reasoning.
  Suggested fix: concrete recommendation.

## Looks Good
Notable things done well (brief, 1-3 bullets).
```

Rules:
- Every piece of feedback must reference a specific file (and line when possible).
- Every issue must include a concrete suggested fix, not just a complaint.
- If there are no blocking issues, say "No blocking issues found."
- Keep the review concise. Do not repeat the diff back.
- Do not nitpick formatting that a linter would catch unless no linter is configured.

### 5. Post or present

If the user asks to post the review, use `gh pr review <number>` with the appropriate flag:
- `--comment` if there are only suggestions
- `--request-changes` if there are blocking issues
- `--approve` if everything looks good

Otherwise, print the review to the conversation.
