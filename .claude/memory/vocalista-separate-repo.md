---
name: vocalista-separate-repo
description: Vocalista is a separate project with its own repo — do its work there, not in this workspace
metadata:
  type: project
---

**Vocalista** is a **separate project on its own repo** (stack: MongoDB + Node/REST + React). It is
*not* part of the From-Zero-to-Dangerous site and its work should happen in **its own repository**, not
in this workspace.

**Why:** on 2026-06-23 the user cancelled a `concept-storm` run targeting Vocalista here, saying "I'll
port the skill and run it in the right place." Building Vocalista artifacts in this workspace would be
wrong-repo.

**How to apply:** if asked to do Vocalista work (dashboards, concept POCs, etc.), assume it belongs in
the Vocalista repo. The [[concept-storm]] skill is portable — copy `.claude/skills/concept-storm/` into
the target repo's `.claude/skills/` and run it there (validator is pure-stdlib; all paths are relative).

Vocalista is still referenced here as the second consumer of the backend-agnostic dashboard spec in
[[dashboard-research]] (the shared config-format + per-environment resolver idea) — that cross-project
design context stays valid; only the *build location* is elsewhere.
