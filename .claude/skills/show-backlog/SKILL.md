---
name: show-backlog
description: Display filtered views of the project backlog. Use when user asks to show backlog, list issues, see what's next, check blocked items, review work queue, or see pending decisions.
---

# Show Backlog

Display formatted, filtered views of `_project/work/backlog.json`.

Items have a `type` of `AFK` (autonomous), `HITL` (needs a human loop), or `DECISION`
(a human judgement that gates work — see ADR 002). A `DECISION` carries a `question` and
optional `options`/`resolution`. A **review gate** is a `DECISION` that is `blocked_by` the
task it reviews (often with a `reviewOf` field) — it can't be answered until that task is done,
and resolving it unblocks the downstream work.

## Process

1. **Read the backlog** — load `_project/work/backlog.json` from the project root.

2. **Apply filters** based on what the user asked for (combine as needed):
   - **By status**: `complete` (passes: true) or `incomplete` (passes: false)
   - **By category**: match the `category` field (e.g., infrastructure, planning)
   - **By type**: `AFK`, `HITL`, or `DECISION`
   - **By blocked state**: `unblocked` (empty blocked_by) or `blocked` (non-empty blocked_by)
   - **Default** (no filter): show all items

3. **Surface Decisions first** — decisions gate everything else, so lead with them. Split open
   (`passes: false`) `DECISION` items into two groups, each sorted by ID ascending:
   - **Decisions to make (ready)** — `blocked_by` is empty → answerable now. Show the `question`
     and what each blocks (its `blocks` array, or reverse-lookup: tasks whose `blocked_by`
     contains this id).
   - **Review gates (waiting on work)** — `blocked_by` is non-empty → waiting on the task(s) it
     reviews. Show the `question` and which task it gates on.
   Note that resolving a decision unblocks its dependents — this is the user's lever for freeing
   work.

4. **Highlight ready-to-work items** — tasks only (`AFK`/`HITL`, NOT decisions) that are
   incomplete (`passes: false`) and **unblocked**, where *unblocked* means every `blocked_by`
   entry points at an item that is already resolved (`passes: true`) — i.e. an empty `blocked_by`,
   or one whose blockers are all done. A resolved DECISION still listed in a task's `blocked_by`
   no longer blocks it. Sort by ID ascending (lowest ID = highest priority).

5. **Format the all-items table** with columns:
   - ID | Title | Category | Type | Priority | Status | Blocked By

6. **Show the dependency graph** — for any item with `blocked_by` entries, list the chain
   (`#310 → #320 → #309`). Mark decisions/review gates in the chain (e.g. `#320 (gate)`). Flag
   circular dependencies if found.

## Output Format

```
## Decisions to Make (ready)
- #<id> [<priority>] <question>  → unblocks #<a>, #<b>

## Review Gates (waiting on work)
- #<id> [<priority>] <question>  → gates on #<task>, unblocks #<a>, #<b>

## Ready to Work (tasks, unblocked, incomplete)
1. #<id> — <title> [<type>]

## All Items (filtered: <active filters>)
| ID | Title | Cat | Type | Pri | Status | Blocked By |
|----|-------|-----|------|-----|--------|------------|
| 1  | ...   | ... | AFK  | ... | ...    | —          |

## Dependency Graph
#310 → #320 (gate) → #309
#28  → #10 → #9 → #312 (decision)
```

## Examples

- "Show me the backlog" → all items, default view (decisions surfaced first)
- "What can I work on?" → ready-to-work tasks (unblocked + incomplete)
- "What decisions do I need to make?" → open DECISION items, ready group
- "Show review gates" → DECISION items blocked_by a task
- "Show blocked issues" → blocked filter
- "Show AFK issues" → type: AFK filter
- "What infrastructure work is left?" → category: infrastructure + incomplete
