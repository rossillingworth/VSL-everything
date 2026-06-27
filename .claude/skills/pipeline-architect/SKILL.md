---
name: pipeline-architect
description: Decompose complex ideas into executable agent-driven pipeline blueprints with dependency trees, folder structures, and per-step skill prompts. Use when user wants to break down a complex workflow, design a production pipeline, create a multi-step process, plan a media production pipeline, reverse-engineer a process, or mentions "pipeline architect", "decompose", "workflow blueprint", or "multi-step".
---

# Pipeline Architect

Decompose any complex idea and desired end result into a fully executable, agent-driven pipeline blueprint. The output is a dependency tree where folders are the data layer, files are the communication protocol, and English is the programming language.

This skill produces blueprints only — it does not execute them.

## Step 0: Guard — check dependencies

Check that `.claude/skills/grill-me/SKILL.md` exists. If it does not:

> "/pipeline-architect requires the /grill-me skill for calibration interviews. Install it before using this skill."

Stop. Do not proceed.

## Step 1: Detect mode

Two modes based on the user's input:

- **New blueprint**: user describes an idea + desired end result. Proceed to Step 2.
- **Iterate on existing**: user provides a path to an existing `definition.*.v*.*.md` file (e.g., via `@path/to/definition.book.v1.0.md`). Read it, ask what they want to change, then apply surgical edits — preserve unchanged nodes, update only affected branches. Bump version per the rules in `references/REFERENCE.md` Section F.

## Step 2: Calibrate via /grill-me

Invoke the /grill-me skill to interview the user. The goal is shared understanding of:

- What the final deliverable looks like (format, quality, audience)
- What raw inputs exist or need to be created
- Domain-specific constraints and terminology
- Which steps require human judgment vs. full automation
- Appropriate decomposition depth for this specific idea

The feature-film pipeline (concept -> treatment -> character design -> storyboard -> screenplay -> shot specs -> generation -> assembly -> export) is an exemplar of depth, not a mandate. Let the interview determine what depth this idea actually needs.

## Step 3: Decompose backwards

Starting from the final deliverable, recursively ask: **"What must exist for this to be produced?"** For each answer, ask the same question until you reach inception inputs — the raw materials that must exist before anything can begin.

Read `references/REFERENCE.md` for the full methodology, templates, and output format.

### Node definition

Every node in the tree has exactly four properties:

| Property | What it captures |
|----------|-----------------|
| **Inputs** | Files, data, decisions, or prior outputs consumed |
| **Process** | The transformation that occurs — what questions need asking/answering |
| **Outputs** | What is produced, its format, and which folder it writes to |
| **Consumers** | Which downstream nodes depend on this output |

### Depth heuristic

A node is atomic when a single agent session could execute it. If a node requires multiple distinct skillsets, tools, or sequential phases, decompose further.

### Dependency types

- **Sequential**: A must complete before B starts
- **Parallel**: A and B can run simultaneously
- **Conditional**: A or B depending on a decision (document as a decision point)

### Human decision points

When decomposition reveals a fork (e.g., 2D vs 3D animation, first-person vs third-person narration):

1. Present 3-5 options (never fewer than 3, never a binary choice)
2. Include a **recommended default** with **rationale**
3. Always allow free-text input as an alternative
4. Document the impact on downstream nodes

### Inception inputs

When you reach an input that doesn't exist yet (e.g., a dataset that hasn't been collected, a story that hasn't been written):

- Flag it as a **prerequisite** in the blueprint
- Include a **stub skill prompt** describing how it could be generated
- The stub is ready to expand into a full sub-pipeline in a future iteration

## Step 4: Present and iterate

Present the blueprint to the user as three sections:

1. **Hierarchical outline** — the full decomposition tree as a nested numbered list
2. **Step table** — every node in a table with: Node ID, Name, Folder Path, Inputs, Process, Outputs, Consumers, Agent Type, Decision Point flag
3. **Skill prompts** — /skill-creator-compatible stubs, categorised into three types:
   - **Init skill** — one per pipeline. Creates the runtime folder tree, validates prerequisites, sets up config. This is the skill that actually builds the folder structure on disk.
   - **Onboarding skills** — gather inception inputs from the user. Interview, collect decisions, write results to the appropriate input folders.
   - **Processing skills** — the actual transformation steps. Read from input folders, process, write to output folders.

Iterate until the user approves.

## Step 5: Write the blueprint

1. Create the blueprint directory: `pipeline/<purpose>/`
2. Write the definition file: `pipeline/<purpose>/definition.<purpose>.v1.0.md`
3. Use the blueprint template from `references/REFERENCE.md` Section E

The blueprint documents the intended folder structure but does **not** create the runtime folders — that is the init skill's responsibility. The blueprint is a spec for skill creation: use `/skill-creator` to build each skill prompt into a real skill.
