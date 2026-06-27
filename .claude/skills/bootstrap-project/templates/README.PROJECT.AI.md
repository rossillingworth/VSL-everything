# How to Work With Claude on This Project

This document explains the way-of-working between you and Claude Code. It covers project setup, planning, execution, and maintenance.

## Project Structure

Every project using this workflow has a `_project/` folder:

```
_project/
  PRD.md                    Product requirements (source of truth)
  ubiquitous-language.md    Formalized domain terminology
  architecture/             Design documentation
  work/
    backlog.json            Active issues (pending work only)
    backlog.md              Human-readable version of active issues
    plan.*.md               Implementation plans
    completed/              One file per completed issue
      YYYY-MM-DD_NNN_slug.md
  archive/                  Historical material, superseded docs
```

Supporting files at the project root:

```
CLAUDE.md                   Claude's entry point (reads this first every conversation)
STATUS.md                   Current project state (20-30 lines, always up to date)
```

## Starting a New Project from Scratch

### 1. Create the project and initialise git

```bash
mkdir my-project && cd my-project
git init
```

### 2. Start a Claude conversation and run the planning pipeline

```
/grill-me
```

Describe your idea. Claude will interview you relentlessly until you've resolved all ambiguities. Don't rush this — the quality of everything downstream depends on clarity here.

```
/write-a-prd
```

Claude interviews you further, explores the codebase (if any), and writes `_project/PRD.md`. This is the source of truth for what you're building.

```
/ubiquitous-language
```

Extracts domain terms from the conversation into `_project/architecture/ubiquitous-language.md`. Run this after any conversation that introduces new concepts.

```
/prd-to-plan
```

Breaks the PRD into phased vertical slices. Output goes to `_project/work/plan.*.md`. Each phase is a thin end-to-end slice, not a horizontal layer.

```
/prd-to-issues
```

Converts the plan into structured issues in `_project/work/backlog.json`. Each issue has an ID, title, type (AFK/HITL), dependencies, acceptance criteria.

### 3. Create CLAUDE.md and STATUS.md

Ask Claude to create these files. `CLAUDE.md` should point to all the `_project/` files and document your commands, conventions, and workflow. `STATUS.md` should summarize what's done and what's next.

### 4. Start working

See "Executing Work" below.

## Initialising an Existing Project

If you have code but no `_project/` structure:

### 1. Start a conversation and explain the project

Give Claude an overview. Let it explore the codebase.

### 2. Run the planning pipeline

Same as above: `/grill-me` → `/write-a-prd` → `/ubiquitous-language` → `/prd-to-plan` → `/prd-to-issues`

The PRD should capture what exists AND what's planned. Mark existing functionality in the issue steps or note it in the PRD.

### 3. Mark completed work

For issues that are already implemented, either:
- Don't create them in the backlog (just reference them in the PRD as done)
- Or create them and immediately move them to `_project/work/completed/` with a brief result note

### 4. Create CLAUDE.md and STATUS.md

Same as new project setup.

## Adding New Work

### New feature or milestone (big)

Use the full planning pipeline:

1. `/grill-me` — stress-test the idea
2. `/write-a-prd` — update `_project/PRD.md` with new user stories and decisions
3. `/ubiquitous-language` — update terminology if new concepts introduced
4. `/prd-to-plan` — create or update the implementation plan
5. `/prd-to-issues` — add new issues to `_project/work/backlog.json`

### Mid-project gap (medium)

When you identify work that wasn't planned but is needed now (e.g. "we need X before we can build Y"):

1. Describe the gap to Claude
2. Ask Claude to update `_project/PRD.md` with any new user stories
3. Run `/prd-to-plan` or manually update the existing plan
4. Run `/prd-to-issues` or ask Claude to add issues directly to `backlog.json`
5. Update `STATUS.md`

### Bug fix or small tweak (small)

Skip the PRD. Just ask Claude to add an issue to `_project/work/backlog.json` with a description and acceptance criteria. Or just fix it in conversation and create the completed task file directly.

## Executing Work

### Interactive mode (you're at the keyboard)

For design work, integration, debugging, or anything that needs your input:

1. Tell Claude what to work on (or ask "what's next?" — it will check `STATUS.md` and `backlog.json`)
2. Claude uses plan mode for non-trivial changes
3. You test as you go, report bugs, give feedback
4. Claude updates docs at the end

### AFK mode (autonomous)

For well-defined issues with clear acceptance criteria:

```bash
./ralph.sh work        # work on one issue
./ralph.sh work 5      # work on 5 issues in a loop
./ralph.sh review      # review recent work for skipped tests
./ralph.sh help        # show usage
```

The script tells Claude to pick the highest-priority unblocked issue, implement it, test it, create a completed task file, and commit. One issue per iteration. Logs are written to `_project/work/logs/`.

### Telling Claude to work on a specific task

Just say: "work on issue #22" or "work on the editor shell". Claude will read `backlog.json`, find the issue, and start.

To work on multiple related issues: "work on issues #22 and #23" or describe the goal: "get a basic editor running with scene preview".

## Reviewing Work

### Check what's been done

```bash
ls _project/work/completed/
```

Each file is named `YYYY-MM-DD_NNN_slug.md` — sortable by date, findable by ID. Open any file to see both the original spec and the result.

### Check what's left

Open `_project/work/backlog.json` or `_project/work/backlog.md` for the human-readable version.

### Check current state

Open `STATUS.md` — it's always kept current.

## Architecture Documentation

Design docs live in `_project/architecture/`. They explain *how* the system works without reading all the code.

When to update:
- New system or subsystem added
- Design decision that would surprise a future reader
- Pattern or convention that isn't obvious from the code

When NOT to update:
- Bug fixes
- Adding a new entity/component that follows existing patterns
- Routine feature work

Ask Claude to update architecture docs if a session involved significant design work.

## Onboarding Someone New

Point them to:

1. `README.md` — project overview, how to run it
2. This file (`README.PROJECT.AI.md`) — how the AI workflow works
3. `CLAUDE.md` — Claude's entry point (also useful for humans to understand the project structure)
4. `STATUS.md` — what's done, what's next
5. `_project/architecture/README.md` — reading order for design docs

## Skills Reference

| Skill | When to use | Output |
|-------|-------------|--------|
| `/grill-me` | Starting a new feature, stress-testing a design | Conversation (resolves ambiguities) |
| `/write-a-prd` | Creating or updating product requirements | `_project/PRD.md` |
| `/ubiquitous-language` | After conversations that introduce new domain concepts | `_project/architecture/ubiquitous-language.md` |
| `/prd-to-plan` | Breaking a PRD into implementation phases | `_project/work/plan.*.md` |
| `/prd-to-issues` | Converting a plan into trackable issues | `_project/work/backlog.json` |
| `/issues-to-json` | Converting markdown issues to structured JSON | `_project/work/backlog.json` |
| `/tdd` | Building features or fixing bugs test-first | Code + tests |
| `/triage-issue` | Investigating a bug, finding root cause | Backlog issue with fix plan |
| `/design-an-interface` | Exploring multiple API designs for a module | Comparison of 3+ approaches |
| `/improve-codebase-architecture` | Finding refactoring opportunities | Architectural recommendations |
| `/request-refactor-plan` | Planning a safe incremental refactor | Backlog issue with commit plan |
| `/pr-description` | Summarising changes for a pull request | PR description |

## Common Scenarios

### "I want to start the next piece of work"

Say: "what's next?" — Claude reads `STATUS.md` and `backlog.json` and recommends the highest-priority unblocked issue.

### "I found a bug while testing"

Describe it. Claude will either fix it immediately (interactive mode) or you can say `/triage-issue` for a more structured investigation that creates a backlog issue with a fix plan.

### "I want to change the plan"

Update the PRD first (`/write-a-prd` or edit `_project/PRD.md` directly), then regenerate issues with `/prd-to-issues`. Old issues in `backlog.json` that are no longer relevant should be removed.

### "I want to understand how something works"

Ask Claude directly — it will read the code and architecture docs. Or browse `_project/architecture/` yourself.

### "Claude seems to have forgotten the project context"

This happens after a context restart. Claude reads `CLAUDE.md` first, which points it to everything it needs. If it still seems lost, say: "read CLAUDE.md and STATUS.md to get oriented."

### "I want to hand this project to someone else"

Everything they need is in the repo:
- `README.md` for the project itself
- This file for the AI workflow
- `_project/` for all planning, architecture, and task history
- `CLAUDE.md` for Claude to self-orient
