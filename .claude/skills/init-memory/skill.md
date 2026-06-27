---
name: init-memory
description: Initialise crash-resilient AI memory in a project — creates .claude/memory/ structure, adds the Memory & crash resilience section to CLAUDE.md, installs the /save-session skill, and commits. Safe to run on projects that already have partial setup (idempotent). Also call this as a step inside bootstrap-project.
---

# Init Memory

Set up crash-resilient AI memory for a project running on a transient container or a machine
that may blue-screen. Everything created is committed to git so it survives across machines.

## What this installs

| Path | Purpose |
|------|---------|
| `CLAUDE.md` § Memory | Rules for where to write, how to journal, when to explore |
| `.claude/memory/MEMORY.md` | Index of all memory files — read at session start |
| `.claude/memory/journal/README.md` | Journal convention docs |
| `.claude/memory/crash-resilience-workflow.md` | Feedback memory: workspace-only persistence rules |
| `.claude/skills/save-session/skill.md` | `/save-session` skill for checkpointing conversations |

## Process

### 1. Check existing state

Before doing anything, check:
- Does `CLAUDE.md` exist? Does it already contain a "Memory & crash resilience" section?
- Does `.claude/memory/MEMORY.md` exist?
- Does `.claude/memory/journal/README.md` exist?
- Does `.claude/memory/crash-resilience-workflow.md` exist?
- Does `.claude/skills/save-session/skill.md` exist?

Note what already exists — skip those steps rather than overwriting.

### 2. Create directory structure

```bash
mkdir -p .claude/memory/journal
mkdir -p .claude/skills/save-session
```

### 3. Update CLAUDE.md

**If `CLAUDE.md` does not exist:** create a minimal file with a project header placeholder and
the memory section.

**If it exists but lacks a "Memory & crash resilience" section:** append the section below.

**If the section already exists:** skip.

Section content to add:

```markdown
## Memory & crash resilience

This project may run on a **transient container where only the workspace survives** a stop or
crash (the host may also blue-screen, losing unsaved work). Therefore:

- **Write everything durable under the project root.** Never rely on `/root` or other paths
  outside the workspace — they evaporate on crash.
- **Persistent memory** lives in `.claude/memory/` (committed to git). At the **start of
  every session, read `.claude/memory/MEMORY.md`** — the harness auto-recall path starts
  empty here, so this is how prior context is restored.
- **During any multi-step task** (writing a plan, PRD, ADR, large change), keep a running
  **journal** in `.claude/memory/journal/<task-slug>.md`, updated *as you go, before*
  producing the final artifact. Capture decisions, open questions, and the next step so work
  can be resumed after a crash. **Delete the journal once the durable artifact exists**
  (committed) and it is no longer useful.
- **During any exploratory conversation** (drilling into domain knowledge, reasoning through a
  design, the user explaining context or intent), open
  `.claude/memory/journal/explore-<topic-slug>.md` and capture key insights as the
  conversation unfolds. Don't wait to be asked — if the conversation is teaching you something
  a future session would benefit from knowing, write it down. These accumulate and are reviewed
  via `/save-session`. The user runs `/save-session` when they want to promote, archive, or
  discard them.
```

### 4. Create `.claude/memory/MEMORY.md`

If it does not exist, create:

```markdown
# Memory Index

> Canonical memory store (committed to git). The harness auto-recall path is transient and
> starts empty — **read this file at session start**. Durable writes go in the project root.

- [Crash-resilience workflow](crash-resilience-workflow.md) — workspace-only persistence; journal tasks and explorations as you go
```

If it exists but does not contain a link to `crash-resilience-workflow.md`, append that line
under the existing entries.

### 5. Create `.claude/memory/journal/README.md`

If it does not exist, create:

```markdown
# Journal

Scratchpad for in-progress work. Two types:

**Task journals** (`<task-slug>.md`) — for multi-step implementation tasks. Capture decisions,
open questions, and next step as you go. Delete once the durable artifact is committed.

**Exploration journals** (`explore-<topic-slug>.md`) — for discovery conversations where the
user explains domain knowledge, design intent, or context. Opened automatically when a
conversation shifts into exploration mode. Accumulate until reviewed via `/save-session`.
```

### 6. Create `.claude/memory/crash-resilience-workflow.md`

If it does not exist, create:

```markdown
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
```

### 7. Install `/save-session` skill

If `.claude/skills/save-session/skill.md` does not exist, create the directory and write the
file with this content:

```markdown
---
name: save-session
description: Checkpoint the current conversation into durable memory. Reviews open exploration journals, extracts key insights from this conversation, and lets the user decide what to promote (memory file, ADR, backlog issue) or discard. Run at the end of any exploratory session, or any time you want to secure what's been discussed before context is lost.
---

# Save Session

Capture what this conversation taught us before the context window closes.

## Process

### 1. Survey open exploration journals

List all files in `.claude/memory/journal/` whose name starts with `explore-`. For each, show:
- filename
- topic (from the file header)
- date
- a one-line summary of the key insight

If none exist, note that and move on.

### 2. Extract from this conversation

Review the current conversation and pull out:
- **Key insights** — domain knowledge, design conclusions, things the user explained
- **Decisions made** — explicit choices and their rationale
- **Open questions** — unresolved things worth tracking
- **Potential next steps** — issues, plans, or docs that might follow

### 3. Present a compact summary to the user

Show:
1. Open journals (topic, date, one-line summary each)
2. What this conversation produced (the extraction above)

Then ask the user to decide for each journal and for this conversation:
- **Keep as journal** — leave as-is, or update with new insights from this conversation
- **Promote to memory file** — write a `.claude/memory/<slug>.md` and add to `MEMORY.md`
- **Promote to ADR** — invoke `/write-adr` with the relevant content
- **Promote to backlog issue** — add to the project backlog
- **Discard** — delete the journal file (exploration ran its course, nothing to keep)

Default assumption: if the user doesn't give explicit direction on a journal, leave it open.

### 4. Act on decisions

**Keep / update as journal:**
Update `.claude/memory/journal/explore-<slug>.md` with new insights. If the file doesn't exist,
create it:

\`\`\`markdown
# Exploration: <topic>

_Started: YYYY-MM-DD | Status: open_

## Key insights
-

## Decisions / conclusions
-

## Open questions
-

## Potential next steps
-
\`\`\`

**Promote to memory file:**
Create `.claude/memory/<slug>.md` with standard frontmatter (name, description,
metadata.type). Add a one-line entry to `MEMORY.md`. Delete the journal if it was the source.

**Promote to ADR:**
Invoke `/write-adr` with the relevant content as context.

**Promote to backlog issue:**
Add to the project backlog following the project's issue format.

**Discard:**
Delete the journal file.

### 5. Commit

\`\`\`bash
git add .claude/memory/
git commit -m "chore: checkpoint session memory"
\`\`\`

Skip the commit if nothing changed.

## Notes

- This skill is the user's control point. Don't review or prune journals unprompted outside of this skill.
- If there are many open journals (5+), flag it — the user may want a batch review.
- Exploration journals are intentionally low-fidelity. Quick bullets are fine.
```

### 8. Commit

```bash
git add .claude/ CLAUDE.md
git commit -m "chore: initialise crash-resilient AI memory"
```

If nothing changed (all steps were skipped because everything already existed), report that
setup is already complete and skip the commit.

### 9. Report to user

Summarise what was created vs skipped. Remind them:
1. Read `.claude/memory/MEMORY.md` at the start of each new session
2. Run `/save-session` periodically to review accumulated exploration journals
3. Task journals: open one whenever starting multi-step work; delete when done
4. Exploration journals: Claude opens these automatically — no action needed until `/save-session`
