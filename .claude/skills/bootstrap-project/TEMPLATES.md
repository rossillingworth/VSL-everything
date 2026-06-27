# Bootstrap Project — Templates

## CLAUDE.md Template

Adapt this to the specific project. Replace placeholders with actual values.

```markdown
# Claude Code Project Guide

## What is this project?

[One paragraph describing what this project is and does.]

## Quick orientation

| What | Where |
|------|-------|
| Current status | `STATUS.md` |
| Product requirements | `_project/PRD.md` |
| Ubiquitous language | `_project/architecture/ubiquitous-language.md` |
| Active backlog | `_project/work/backlog.json` |
| Completed tasks | `_project/work/completed/` |
| Implementation plans | `_project/work/plan.*.md` |
| Architecture docs | `_project/architecture/` |
| [App/Service 1] | `[path]` |
| [App/Service 2] | `[path]` |

## Commands

[List all dev, build, test, lint commands]

## Workflow

This project uses three work modes depending on the task.

### AFK Mode (autonomous, for well-defined issues)

For issues with clear acceptance criteria that don't need human testing:

1. Read `_project/work/backlog.json` for context
2. Find the highest-priority unblocked issue
3. Implement it with tests
4. Run tests and linting
5. Remove the issue from `backlog.json`
6. Create a completed task file in `_project/work/completed/`
7. Commit and move to the next issue

### Interactive Mode (collaborative, for integration/design work)

For tasks requiring human testing, design decisions, or iterative debugging:

1. Read `STATUS.md` for current state
2. Discuss approach with the user
3. Use plan mode for non-trivial changes
4. Implement incrementally, with user testing between steps
5. Update docs at the end of the session

### Gap-Fill Mode (inserting unplanned work mid-project)

When you identify work that wasn't in the original plan but is needed before continuing:

1. Describe the gap — what's needed and why
2. Update the PRD — add user stories to `_project/PRD.md`
3. Create issues — add to `backlog.json`
4. Update STATUS.md
5. Execute — use AFK or Interactive mode

### Full Planning Pipeline (for new milestones)

1. `/grill-me` — stress-test the idea
2. `/write-a-prd` — create or update the PRD
3. `/ubiquitous-language` — formalize terminology
4. `/prd-to-plan` — create phased implementation plan
5. `/prd-to-issues` — break into trackable issues

### End-of-session checklist

1. Ensure tests and linting pass
2. For each completed issue:
   - Remove from `_project/work/backlog.json`
   - Create `_project/work/completed/<date>_<id>_<slug>.md`
3. For new issues: add to `_project/work/backlog.json`
4. Update `STATUS.md`
5. Update `_project/architecture/` if design decisions changed
6. Commit

### Completed task file format

File name: `YYYY-MM-DD_NNN_slug-from-title.md` (zero-padded ID, lowercase slug)

## Architecture at a glance

[Brief description of system architecture — expand in `_project/architecture/`]

## Conventions

[List linting, formatting, commit, testing conventions]

## Backlog issue format

[JSON schema example — see below]
```

---

## STATUS.md Template

```markdown
# Status

## Current Phase

**[Phase name]** — [brief description]

## Completed

- [Nothing yet — project just initialized]

## What's Next

[First tasks to tackle]

## Known Issues

- [None yet]
```

---

## README.PROJECT.AI.md Template

See [`templates/README.PROJECT.AI.md`](templates/README.PROJECT.AI.md) for the full template. Copy it to the project root.

---

## ralph.sh Template

See [`templates/ralph.sh`](templates/ralph.sh) for the full script. Copy it to the project root and make it executable (`chmod +x ralph.sh`). Update the `WORK_PROMPT` and `REVIEW_PROMPT` variables to match your project's test/lint commands.

---

## _project/PRD.md Template

```markdown
# PRD: [Project Name]

## Problem Statement

[To be filled via `/write-a-prd`]

## Solution

[To be filled via `/write-a-prd`]

## User Stories

[To be filled via `/write-a-prd`]

## Implementation Decisions

[To be filled as decisions are made]

## Testing Decisions

[To be filled as testing strategy is defined]

## Out of Scope

[To be defined]
```

---

## _project/architecture/ubiquitous-language.md Template

```markdown
# Ubiquitous Language

## Core Domain

| Term | Definition | Aliases to avoid |
|------|-----------|-----------------|

## Relationships

[To be filled via `/ubiquitous-language`]

## Flagged Ambiguities

[To be filled via `/ubiquitous-language`]
```

---

## _project/work/backlog.json Format

```json
[
  {
    "id": 1,
    "title": "Short descriptive name",
    "category": "infrastructure",
    "type": "AFK",
    "blocked_by": [],
    "user_stories": [],
    "description": "What needs to be done and why",
    "steps": [
      "Acceptance criterion 1",
      "Acceptance criterion 2"
    ],
    "passes": false
  }
]
```

Fields:
- `id` — sequential integer
- `title` — short name (under 60 chars)
- `category` — e.g. infrastructure, feature, bugfix, refactor
- `type` — `AFK` (autonomous) or `HITL` (needs human input)
- `blocked_by` — array of issue IDs that must complete first
- `user_stories` — array of PRD user story numbers
- `description` — what and why
- `steps` — acceptance criteria (array of strings)
- `passes` — `false` until complete, then `true`
- `status` — added on completion: `"complete"`
- `completion_date` — added on completion: `"YYYY-MM-DD"`
- `notes` — added on completion: result summary

---

## _project/work/completed/ File Format

File name: `YYYY-MM-DD_NNN_slug-from-title.md`

```markdown
# Issue #N: Title

**Completed:** YYYY-MM-DD
**Category:** category
**Type:** AFK/HITL

## Definition

Description from the backlog issue.

### Acceptance Criteria
- step 1
- step 2

## Result

What was done, architecture notes, bugs fixed, test counts.
```

---

## _project/architecture/README.md Template

```markdown
# [Project Name] Architecture

[One-line description of the system.]

## System Map

| Component | Tech | Location | Status |
|-----------|------|----------|--------|
| [System 1] | [Tech stack] | `path/` | Active |
| [System 2] | [Tech stack] | `path/` | Active |

## How It Fits Together

[ASCII diagram or prose description of how components interact]

## Section Summaries

### [System 1](system-1/)
[2-3 sentence summary]

### [System 2](system-2/)
[2-3 sentence summary]
```

---

## Architecture Detail File Template

```markdown
# [Aspect Name]

## Overview

[What this aspect covers and why it matters]

## [Section 1]

[Content — facts about the system, not tutorials]

## [Section 2]

[Content]

## Key Files

- `path/to/file.ts` — what it does
- `path/to/other.ts` — what it does
```

Keep each file under 100 lines. One file per concern.

---

## Architecture Aspects by System Type

### Backend API
- `api-structure.md` — route organization, handler patterns
- `database.md` — ORM, schemas, migrations, access patterns
- `authentication.md` — auth flow, middleware, token management
- `integrations.md` — external services, APIs, SDKs
- `testing.md` — test runner, patterns, infrastructure

### Frontend App
- `domain-driven-design.md` — domains, boundaries, public APIs (if DDD)
- `state-management.md` — global vs server vs local state
- `ui-components.md` — design system, component layers
- `routing-and-auth.md` — route structure, protected routes
- `error-handling.md` — error classes, retry logic, offline

### Monorepo
- `workspace-structure.md` — packages, apps, dependencies
- `build-orchestration.md` — task runner, pipeline, caching
- `code-quality.md` — linting, formatting, git hooks
- `environment.md` — runtime requirements, env vars

### Infrastructure
- `overview.md` — IaC tool, cloud services, deployment
