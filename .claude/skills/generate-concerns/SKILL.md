---
name: generate-concerns
description: Generate or refresh concerns.md files in _project/architecture/ by performing a thorough code review covering security, error handling, architectural consistency, dead code, and missing functionality. Use when user wants a code review, security audit, concerns review, consistency check, or asks to find issues in a codebase area.
---

# Generate Concerns

Perform a deep code review of one or more systems and write findings to `_project/architecture/{system}/concerns.md`.

## Process

### 1. Determine scope

Ask the user which systems to review, or infer from context. Valid targets are directories under `apps/` or `packages/`. Multiple systems can be reviewed in parallel.

Detect mode:
- **Fresh** — no existing `concerns.md` for the target system
- **Refresh** — existing concerns.md present; confirm overwrite before proceeding

### 2. Load architecture context

Read the existing architecture docs for the target system(s):
- `_project/architecture/{system}/` — all files
- `CLAUDE.md` — project conventions and patterns
- `_project/architecture/ubiquitous-language.md` — if it exists

This establishes the **expected** patterns against which code will be measured.

### 3. Explore in parallel

Spawn up to 3 Explore agents simultaneously per system. Split by concern area:

**Agent 1 — Architecture & patterns:** Read every source file. Map service structure, inheritance, error handling patterns, module registration, data access patterns. Compare against architecture docs.

**Agent 2 — Security & validation:** Check auth, permissions, input validation, injection risks, secrets handling, CORS, rate limiting, token management, logging of sensitive data.

**Agent 3 — Code quality & completeness:** Find dead code, console.log pollution, `any` types, stub/incomplete implementations, copy-paste errors, inconsistent naming, missing functionality.

For shared packages or smaller codebases, 2 agents may suffice. Provide each agent with the review checklist from [REFERENCE.md](REFERENCE.md).

### 4. Verify critical findings

Read the files flagged by agents directly to confirm issues. Check exact line numbers. Distinguish between:
- Confirmed bugs (code does X, should do Y)
- Confirmed security issues (specific exploit path exists)
- Code smells (inconsistent but not broken)
- Missing features (documented in TODOs or architecture docs)

### 5. Write concerns.md

Write to `_project/architecture/{system}/concerns.md` using the template from [REFERENCE.md](REFERENCE.md). Organize by severity within each category. Include exact file paths and line numbers for every finding.

End with a **Priority Order** section grouping fixes by urgency.

### 6. Report summary

Present a concise summary to the user: total issues by category, top 3 most critical findings, and the file path(s) written.

## Rules

- **Every finding needs a file path and line number** — no vague claims
- **Verify before writing** — read critical files yourself, don't rely solely on agent reports
- **Severity must match impact** — CRITICAL means data loss, auth bypass, or credential exposure
- **Include positive findings** — note what's done well (brief section at the end)
- **Don't propose fixes in detail** — one-line fix suggestions only; this is a review, not a PR
- **Cross-reference architecture docs** — concerns are deviations from documented patterns
