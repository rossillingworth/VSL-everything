---
name: prd-to-issues
description: Break a PRD into independently-grabbable issues using tracer-bullet vertical slices, written to _project/work/backlog.json. Use when user wants to convert a PRD to issues, create implementation tickets, or break down a PRD into work items.
---

# PRD to Issues

Break a PRD into independently-grabbable issues using vertical slices (tracer bullets). Output is appended to `_project/work/backlog.json`.

## Process

### 1. Locate the PRD

The PRD should be at `_project/PRD.md`. If it isn't there, ask the user where it is.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code.

### 3. Check existing backlog

Read `_project/work/backlog.json` to understand what issues already exist, their IDs, and dependencies. New issues should use IDs that don't conflict with existing or completed issues (check `_project/work/completed/` for used IDs).

### 4. Draft vertical slices

Break the PRD into **tracer bullet** issues. Each issue is a thin vertical slice that cuts through ALL integration layers end-to-end, NOT a horizontal slice of one layer.

Slices may be 'HITL' or 'AFK'. HITL slices require human interaction, such as an architectural decision or a design review. AFK slices can be implemented and merged without human interaction. Prefer AFK over HITL where possible.

<vertical-slice-rules>
- Each slice delivers a narrow but COMPLETE path through every layer (schema, API, UI, tests)
- A completed slice is demoable or verifiable on its own
- Prefer many thin slices over few thick ones
</vertical-slice-rules>

### 5. Quiz the user

Present the proposed breakdown as a numbered list. For each slice, show:

- **Title**: short descriptive name
- **Type**: HITL / AFK
- **Blocked by**: which other slices (if any) must complete first
- **User stories covered**: which user stories from the PRD this addresses

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the dependency relationships correct?
- Should any slices be merged or split further?
- Are the correct slices marked as HITL and AFK?

Iterate until the user approves the breakdown.

### 6. Write to backlog.json

For each approved slice, add an entry to `_project/work/backlog.json`. Create the file if it doesn't exist. Use the issue format below.

<issue-format>
```json
{
  "id": 40,
  "title": "Short descriptive name",
  "category": "engine-core",
  "type": "AFK",
  "blocked_by": [22],
  "user_stories": [3, 7],
  "description": "Concise description of this vertical slice. Describe end-to-end behavior, not layer-by-layer implementation.",
  "steps": [
    "Acceptance criterion 1",
    "Acceptance criterion 2",
    "Acceptance criterion 3"
  ],
  "passes": false
}
```
</issue-format>

Also update `_project/work/backlog.md` with a human-readable version of the new issues.

### 7. Update STATUS.md

Add any new issues to the "What's Next" section in `STATUS.md`.
