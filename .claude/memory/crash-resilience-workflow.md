---
name: crash-resilience-workflow
description: This machine blue-screens / runs on a transient container — keep durable writes in the workspace and journal tasks and explorations as you go
metadata:
  type: feedback
---

The machine running this project may blue-screen, and the container is transient — **only the
workspace survives** a stop or crash. The harness default memory path (`/root/.claude/...`)
evaporates, which is why a crashed session reopens with an empty memory index.

**Why:** unsaved or out-of-workspace work is lost on crash; resuming after a crash requires
enough context to pick up where things left off.

**How to apply:**
- Write **everything durable in the project workspace**, never `/root` or other transient paths.
- Persistent AI memory lives in `.claude/memory/` (committed). Read `.claude/memory/MEMORY.md`
  at session start to restore context — it won't auto-load.
- During any multi-step task (plan, PRD, ADR, large change), keep a running journal in
  `.claude/memory/journal/<task-slug>.md`, updated **as you go**: decisions made, open
  questions, next step. Delete the journal once the durable artifact is committed.
- During any **exploratory conversation** (user explaining domain, drilling into a design,
  sharing context), open `.claude/memory/journal/explore-<topic-slug>.md` and capture key
  insights as you go. Don't wait to be asked. These accumulate until the user runs
  `/save-session` to review, promote, or discard them.
- This convention is documented in `CLAUDE.md` (§"Memory & crash resilience").
