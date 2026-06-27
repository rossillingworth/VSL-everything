---
name: end-session
description: Run the end-of-session checklist — verify tests pass, move completed issues to completed task files, update STATUS.md, flag architecture changes, and prepare a commit. Use when wrapping up a session, ending work, doing end-of-session, or running the session checklist.
---

# End Session

Automate the full end-of-session checklist from CLAUDE.md.

## Process

### 1. Run tests and linting

Run all test and lint commands listed in `CLAUDE.md`. If any fail, report the failures and ask the user whether to continue or fix first.

If the project has no test/lint commands, skip this step.

### 2. Detect completed work

- Read `_project/work/backlog.json` for the current issue list
- Run `git diff --name-only` (staged + unstaged) to see what changed this session
- For each backlog issue, check whether its acceptance criteria (`steps`) are satisfied by the changes made
- Present the list of issues you believe are completed and ask the user to confirm

### 3. Create completed task files

For each confirmed completed issue, create a file in `_project/work/completed/`:

**File name:** `YYYY-MM-DD_NNN_slug-from-title.md` (zero-padded 3-digit ID, lowercase kebab-case slug from title)

**Content:**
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

What was done, key decisions, files changed.
```

### 4. Update backlog.json

Remove completed issues from `_project/work/backlog.json`. If new issues were identified during the session, add them using the standard backlog format.

### 5. Update STATUS.md

Rewrite `STATUS.md` to reflect current state:
- **Current Phase** — what phase the project is in now
- **Completed** — add items finished this session
- **What's Next** — highest-priority unblocked items remaining in backlog
- **Known Issues** — any blockers or concerns

Keep it under 30 lines. Overwrite the entire file — STATUS.md is always current state, not a log.

### 6. Flag architecture updates

Review the changes made this session. If any of these occurred, warn the user that `_project/architecture/` may need updating:
- New systems, services, or major modules added
- Database schema changes
- API contract changes
- Authentication or authorization changes
- New integration points or dependencies
- Significant refactors that change system boundaries

Do NOT auto-edit architecture docs — just flag and let the user decide.

### 7. Prepare commit

Stage all changed files:
- `_project/work/backlog.json`
- `_project/work/completed/*.md` (new files)
- `STATUS.md`
- Any other files changed during the session

Create a commit with message: `chore: end-of-session — completed issues #N, #M`

List the issue numbers that were completed. If no issues were completed, use: `chore: end-of-session — update status`
