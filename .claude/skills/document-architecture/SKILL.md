---
name: document-architecture
description: Generate or refresh architecture documentation in _project/architecture/ by exploring the codebase and documenting each system's structure, patterns, and key files. Use when user wants to document architecture, generate arch docs, refresh architecture documentation, or mentions "_project/architecture".
---

# Document Architecture

Generate or refresh `_project/architecture/` docs by exploring the codebase.

## Process

### 1. Check prerequisites

Verify `_project/` exists. If not, direct user to `/bootstrap-project` first.

Detect mode:
- **Fresh** — `_project/architecture/` is empty or missing
- **Refresh** — existing docs present; confirm overwrite with user before proceeding

### 2. Discover systems

Scan for systems using multiple signals:
- Workspace configs (`workspaces` in package.json, pnpm-workspace.yaml)
- Monorepo tools (turbo.json, nx.json, lerna.json)
- Directory conventions (apps/, packages/, services/, libs/)
- Standalone markers (package.json, Cargo.toml, go.mod, pyproject.toml)
- docker-compose.yml services

Present the discovered system list to the user for confirmation before exploring.

### 3. Explore in parallel

Spawn 1 Explore agent per system (max 6 concurrent). Use the explore agent prompt from [REFERENCE.md](REFERENCE.md). Add an extra agent for monorepo root concerns if applicable.

### 4. Classify and select aspects

Classify each system by type using the classification table in [REFERENCE.md](REFERENCE.md). Select 3–6 aspect files per system from the predefined aspect lists. Adapt: skip irrelevant aspects, add custom ones if needed.

### 5. Generate docs

Write in this order:
1. Detail files (one per aspect, under each system directory)
2. System README.md files (overview + links to detail files)
3. Root `_project/architecture/README.md` (system map + ASCII diagram + section summaries)

Use templates from [REFERENCE.md](REFERENCE.md). In refresh mode, overwrite files after user confirmation.

### 6. Verify and report

- List all files created/updated with line counts
- Flag any file over 100 lines for trimming

## Rules

- **Facts, not tutorials** — describe what exists, not how to use it
- **One file per concern** — don't combine unrelated aspects
- **Under 100 lines per file** — split if longer
- **README links to children** — every README lists and links its detail files
- **Don't duplicate CLAUDE.md** — complement it, don't repeat it
- **Key Files section required** — every detail file must end with a Key Files section
