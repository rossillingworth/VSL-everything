---
name: save-session
description: Checkpoint the current conversation into durable memory. Reviews open exploration journals, extracts key insights from this conversation, and lets the user decide what to promote (memory file, ADR, backlog issue) or discard. Run at the end of any exploratory session, or any time the user wants to secure what's been discussed before context is lost.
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
- **Promote to backlog issue** — add to `_project/work/backlog.json`
- **Discard** — delete the journal file (exploration ran its course, nothing to keep)

Default assumption: if the user doesn't give explicit direction on a journal, leave it open.

### 4. Act on decisions

For each item the user has decided on:

**Keep / update as journal:**
Update `.claude/memory/journal/explore-<slug>.md` with any new insights from this conversation. If the file doesn't exist yet, create it with this structure:

```markdown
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
```

**Promote to memory file:**
Create `.claude/memory/<slug>.md` with the standard frontmatter (name, description, metadata.type). Add a one-line entry to `MEMORY.md`. Delete the journal if it was the source.

**Promote to ADR:**
Invoke `/write-adr` — pass the relevant content as context.

**Promote to backlog issue:**
Add to `_project/work/backlog.json` following the standard issue format from `CLAUDE.md`.

**Discard:**
Delete the journal file.

### 5. Commit

```bash
git add .claude/memory/
git commit -m "chore: checkpoint session memory"
```

Skip the commit if nothing changed.

## Notes

- This skill is the user's control point. Don't review or prune journals unprompted outside of this skill.
- If there are many open journals (5+), flag it — they may want a batch review.
- Exploration journals are intentionally low-fidelity. Don't over-format them; quick bullets are fine.
