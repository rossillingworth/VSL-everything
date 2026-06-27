# Pipeline Architect — Reference

Templates, schemas, and methodology for the pipeline-architect skill.

---

## A. Decomposition Methodology

### Backwards decomposition

1. Start at the final deliverable
2. Ask: "What must exist for this to be produced?"
3. For each answer, ask the same question recursively
4. Stop when you reach **inception inputs** — raw materials that must exist before anything can begin (a brief, a concept, source data, a creative vision)
5. The result is a directed acyclic graph (DAG) of dependencies

### Ordering the tree

Number nodes hierarchically to reflect phases and depth:

```
1       Phase 1 (top-level grouping)
1.1     First step in Phase 1
1.1.1   Sub-step
1.1.2   Sub-step
1.2     Second step in Phase 1
2       Phase 2
2.1     ...
```

The numbering becomes the folder name: node `2.3.1` maps to folder `2.3.1_<name>/`.

### Agent type classification

Classify each node as one of:

| Type | Meaning | Example |
|------|---------|---------|
| `automated` | Fully executable by an AI agent without human input | Text formatting, file conversion, boilerplate generation |
| `HITL` | Requires human input, review, or creative judgment | Character design approval, story direction, quality sign-off |
| `external` | Requires tooling outside the agent's capabilities | Video rendering, 3D modelling, audio recording |

---

## B. Hierarchical Outline Template

The first output section. A nested numbered list showing the full tree:

```markdown
## Hierarchical Outline

1. Pre-production
   1.1 Concept Development
      1.1.1 Story Bible Creation
      1.1.2 World-building Reference
   1.2 Script Development
      1.2.1 Treatment Draft
      1.2.2 Screenplay (iterative)
2. Production
   2.1 Asset Creation
      2.1.1 Character Sheets
      2.1.2 Location Reference Art
   2.2 Scene Assembly
      2.2.1 Storyboard Generation
      2.2.2 Shot Specification
3. Post-production
   3.1 Assembly Edit
   3.2 Final Export
```

Each line is a node. Indentation shows depth. The outline is a scannable overview — detail lives in the step table.

---

## C. Step Table Schema

The second output section. One row per node:

```markdown
## Step Table

| Node ID | Name | Folder Path | Inputs | Process | Outputs | Consumers | Agent Type | Decision Point |
|---------|------|-------------|--------|---------|---------|-----------|------------|----------------|
| 1.1.1 | Story Bible Creation | `pipeline/film/1.1.1_story-bible/` | Concept brief (inception) | Develop characters, world rules, tone | `story-bible.md` | 1.2.1, 2.1.1 | HITL | No |
| 1.2.1 | Treatment Draft | `pipeline/film/1.2.1_treatment/` | `story-bible.md` from 1.1.1 | Write narrative treatment | `treatment.md` | 1.2.2 | HITL | No |
| 2.1.1 | Character Sheets | `pipeline/film/2.1.1_character-sheets/` | `story-bible.md` from 1.1.1 | Generate visual reference for each character | `*.png`, `character-specs.md` | 2.2.1, 2.2.2 | automated | Yes |
```

### Decision point sub-rows

When "Decision Point" is "Yes", add a detail block below the table (or as a footnote):

```markdown
**Decision: 2.1.1 — Character Sheets**
- Option A: Photorealistic style — *Recommended*. Rationale: matches target audience expectations for this genre
- Option B: Stylised illustration — suits younger audiences, faster to generate
- Option C: Mixed media — high creative impact but harder to maintain consistency
- Option D: (free text) — describe your preferred approach
- **Impact**: downstream nodes 2.2.1 and 2.2.2 inherit the chosen style
```

For large pipelines, split the table by top-level phase (one table per phase).

---

## D. Skill Prompt Templates

The third output section. Skill prompts are categorised into three types. Each is a /skill-creator-compatible stub — ready to be built into a real skill.

### D.1 Init skill (one per pipeline)

Creates the runtime folder structure and validates prerequisites. This is the first skill a user runs.

```markdown
---
name: <pipeline>-init
description: Initialise the <pipeline> pipeline — create folder structure, validate prerequisites, set up config. Use when starting a new <pipeline> project.
---

# <Pipeline> — Initialisation

## Prerequisites
- <List of inception inputs that must exist before running>

## Process
1. Prompt the user for a project name and root directory
2. Create the folder tree:
   <exact folder structure from the blueprint, with numbered directories>
3. Validate that all prerequisite inputs are available (prompt user for any missing)
4. Write a `pipeline.md` manifest in the root with:
   - Project name and creation date
   - Pipeline version (from blueprint)
   - Status of each prerequisite (available / missing)
   - Execution order reference

## Outputs
- Complete folder tree ready for onboarding and processing skills
- `pipeline.md` manifest in the project root

## Quality Criteria
- All directories from the blueprint exist
- All prerequisites are accounted for (available or flagged as missing)
```

### D.2 Onboarding skills (one per inception input or decision gate)

Gather inputs from the user — interviews, creative briefs, source material, decisions.

```markdown
---
name: <pipeline>-<input-name>
description: Gather <input description> for the <pipeline> pipeline. Use when <triggering context>.
---

# <Input Name> — Onboarding

## Context
<Why this input is needed and what depends on it>

## Process
1. <Interview questions or data gathering steps>
2. <Validation of input quality/completeness>
3. Write results to `<folder-path>/`

## Outputs
- `<folder-path>/<filename>` — <format and contents>

## Consumers
- Node <X.Y> (<name>) reads this output

## Human Decision Points
- <Questions to ask, with recommended defaults and rationale>

## Quality Criteria
- <What makes this input complete and usable by downstream steps>
```

### D.3 Processing skills (one per transformation step)

The actual work — read inputs, transform, write outputs.

```markdown
---
name: <pipeline>-<node-name>
description: <What this step does>. Use when <triggering context>.
---

# <Node Name>

## Inputs
- `<folder-path>/<filename>` — <description and expected format>

## Process
1. <Step-by-step instructions for an agent to execute this node>
2. <Include quality checks inline>
3. <Reference upstream outputs by folder path>

## Outputs
- `<output-folder-path>/<filename>` — <description and format>

## Human Decision Points
- <Question to ask the user, if any>
- Options: <list with recommended default and rationale>

## Quality Criteria
- <Measurable acceptance criterion 1>
- <Measurable acceptance criterion 2>
```

### D.4 Inception input stubs

For inputs that don't exist yet and can't be gathered via onboarding (e.g., a dataset that needs its own pipeline), use a lighter stub format:

```markdown
---
name: <pipeline>-<input-name>-stub
description: STUB — generates <input name>. Expand via /pipeline-architect or /skill-creator.
---

# <Input Name> (Stub)

## Purpose
<What this input is and why the pipeline needs it>

## Suggested approach
<Brief description of how this input could be generated or acquired>

## Expected output
- `<folder-path>/<filename>` — <format and contents>
```

These stubs are placeholders — ready to expand into full sub-pipelines or skills in a future iteration.

---

## E. Blueprint Definition File Template

The complete template for `definition.<purpose>.v<major>.<minor>.md`:

```markdown
# Pipeline: <Purpose>

> Version: v<major>.<minor>
> Created: <date>
> Last modified: <date>

## Overview

<1-2 paragraph description of the pipeline's purpose, final deliverable, and target audience. Include the key creative/technical constraints that shaped the decomposition.>

## Inception Inputs (Prerequisites)

Raw inputs required before the pipeline can begin. Items marked with stubs can be expanded into sub-pipelines.

- [ ] **<Input 1>** — <description> — *See stub: Section 3, Node 0.1*
- [ ] **<Input 2>** — <description> — *Available / needs creation*

---

## Section 1: Hierarchical Outline

<Insert outline from Section B template>

---

## Execution Order

Run skills in this order:
1. **Init**: `<pipeline>-init` — creates folder structure and validates prerequisites
2. **Onboarding**: <list onboarding skills in dependency order> — gather all inception inputs
3. **Processing**: <list processing skills in dependency order> — execute the pipeline

---

## Section 2: Step Table

<Insert table(s) from Section C template>

### Decision Points

<Insert decision point details>

---

## Section 3: Skill Prompts

### 3.1 Init
<Insert init skill prompt from Section D.1>

### 3.2 Onboarding
<Insert onboarding skill prompts from Section D.2, one per inception input>

### 3.3 Processing
<Insert processing skill prompts from Section D.3, one per transformation step>

### 3.4 Stubs (future expansion)
<Insert inception input stubs from Section D.4, if any>

---

## Decision Log

Decisions made during calibration, with rationale:

| Decision | Chosen | Rationale | Alternatives considered |
|----------|--------|-----------|------------------------|
| <topic> | <choice> | <why> | <what else was on the table> |

---

## Folder Structure

<Tree view of the generated directory structure>

```
pipeline/<purpose>/
  definition.<purpose>.v<major>.<minor>.md
  1_<phase-name>/
    1.1_<step-name>/
      1.1.1_<substep-name>/
      1.1.2_<substep-name>/
    1.2_<step-name>/
  2_<phase-name>/
    ...
```
```

---

## F. Versioning Rules

### File naming

`definition.<purpose>.v<major>.<minor>.md`

Examples: `definition.illustrated-book.v1.0.md`, `definition.short-film.v2.1.md`

### When to bump

| Change type | Version bump | Examples |
|-------------|-------------|---------|
| Refinement | Minor (v1.0 -> v1.1) | Adding detail to existing nodes, improving descriptions, fixing typos, adjusting quality criteria |
| Structural | Major (v1.1 -> v2.0) | Adding/removing nodes, changing the dependency tree, altering phase boundaries, changing a decision that cascades |

### Iteration rules

- When iterating on an existing blueprint, write the new version **alongside** the old one (do not overwrite)
- The new file name reflects the bumped version
- Apply surgical edits — preserve unchanged nodes, update only affected branches
- If a structural change cascades to downstream nodes, update those too
- Add an entry to the Decision Log for any changed decisions
