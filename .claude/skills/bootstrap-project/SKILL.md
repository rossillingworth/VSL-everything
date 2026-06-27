---
name: bootstrap-project
description: Initialize a project with the full AI-driven workflow structure — _project/ directory, architecture docs, CLAUDE.md, STATUS.md, and skills scaffolding. Use when user wants to set up a new project, initialize project structure, bootstrap AI workflow, or add _project/ folder to an existing codebase.
---

# Bootstrap Project

Set up the full project structure for AI-driven development: `_project/` directory, architecture docs, `CLAUDE.md`, `STATUS.md`, and optionally the planning pipeline skills.

## Process

### 1. Interview (2-3 questions max)

Ask the user:
- **New or existing?** — Are we bootstrapping a new project or adding structure to existing code?
- **Scope** — Brief description: what does this project do, what tech stack?
- **Monorepo?** — Single app or multiple apps/packages?

If existing code, explore the codebase first to understand the structure before proceeding.

### 2. Create directory structure

```bash
mkdir -p _project/{architecture,work/completed,archive}
```

### 3. Create root files

Create these files (see [TEMPLATES.md](TEMPLATES.md) for short templates and the `templates/` directory for larger files):

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Claude's entry point — project overview, commands, conventions, workflow |
| `STATUS.md` | Current state — 20-30 lines, always kept current |
| `README.PROJECT.AI.md` | How the AI workflow works — copy from template |
| `ralph.sh` | AFK work runner — autonomous issue execution via claude CLI |

**Skip** if these files already exist and are populated. **Update** if they exist but are incomplete.

### 4. Create _project files

| File | Purpose |
|------|---------|
| `_project/PRD.md` | Empty template — user fills via `/write-a-prd` later |
| `_project/architecture/ubiquitous-language.md` | Empty template with section headers |
| `_project/work/backlog.json` | Empty array `[]` |
| `_project/work/backlog.md` | Heading only |

### 5. Generate architecture docs

This is the most valuable step. Explore the codebase and document what exists.

**For each major system** (app, package, service):
1. Create `_project/architecture/{system}/README.md` — overview and links
2. Create detail files for each significant aspect (3-6 files per system)

**For the project root**:
1. Create `_project/architecture/README.md` — system map table, ASCII diagram, section summaries

Use the architecture structure in [TEMPLATES.md](TEMPLATES.md).

> **Tip:** For standalone architecture doc generation or refreshing existing docs later, use `/document-architecture`.

**Architecture doc principles:**
- Facts about the system, not tutorials
- One file per concern (database, auth, routing, etc.)
- Each file under 100 lines
- README.md at each level summarises and links to detail files
- Don't duplicate what's in CLAUDE.md files — complement them

### 6. Install skills (if not present)

Check if `.claude/skills/` exists. If not, offer to set up the core planning pipeline skills. These are separate skills that should already be installed — just verify they're present:

- `write-a-prd`
- `ubiquitous-language`
- `prd-to-plan`
- `prd-to-issues`
- `grill-me`
- `tdd`

If any are missing, inform the user.

### 7. Offer next steps

After bootstrapping, suggest:
1. **`/grill-me`** — stress-test the project idea
2. **`/write-a-prd`** — create the product requirements document
3. **`/ubiquitous-language`** — formalize domain terminology
4. **`/prd-to-plan`** — break PRD into implementation phases
5. **`/prd-to-issues`** — create trackable backlog issues

## Quick Reference

### Directory structure created

```
project-root/
├── CLAUDE.md                           # Claude's entry point
├── STATUS.md                           # Current project state
├── README.PROJECT.AI.md                # AI workflow documentation
├── ralph.sh                            # AFK work runner (autonomous issues)
├── _project/
│   ├── PRD.md                          # Product requirements
│   ├── ubiquitous-language.md          # Domain terminology
│   ├── architecture/
│   │   ├── README.md                   # System map + overview
│   │   ├── {system-1}/
│   │   │   ├── README.md              # System overview
│   │   │   ├── aspect-1.md            # e.g. database.md
│   │   │   └── aspect-2.md            # e.g. authentication.md
│   │   └── {system-2}/
│   │       └── ...
│   ├── work/
│   │   ├── backlog.json               # Active issues
│   │   ├── backlog.md                 # Human-readable backlog
│   │   └── completed/                 # Completed task files
│   └── archive/                       # Historical material
└── .claude/
    └── skills/                        # Agent skills (if not present)
```

See [TEMPLATES.md](TEMPLATES.md) for all file templates.
