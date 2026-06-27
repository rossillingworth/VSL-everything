---
name: issues-to-json
description: Convert a markdown issues file into structured JSON, using a template JSON file as the base schema and adding fields for issue metadata (id, title, type, dependencies, user stories). Use when user wants to convert issues to JSON, export issues as JSON, or create a machine-readable issue list from markdown.
---

# Issues to JSON

Convert a markdown issues file into a structured JSON array, using a template file to define the base schema shape and extending it with additional fields extracted from the markdown.

## Process

### 1. Locate inputs

You need two files:

- **Issues markdown file**: A markdown file containing issues in the format produced by `/prd-to-issues`. Each issue has a title, type (HITL/AFK), blocked-by list, "What to build" description, acceptance criteria checklist, and user stories list.
- **Template JSON file**: A JSON array with one example object showing the base schema shape (field names, types, and structure).

If the user doesn't specify paths, ask for them. Check common locations:
- `_project/work/issues.md`, `./plans/issues.md`
- `_project/archive/issues.template.json`, `./plans/issues.template.json`

Write the output JSON to `_project/work/backlog.json`.

### 2. Analyse the template

Read the template JSON to understand the base fields. Typical template shape:

```json
[{
  "category": "string",
  "description": "string",
  "steps": ["string"],
  "passes": false
}]
```

### 3. Determine additional fields

The markdown issues contain metadata that the template likely doesn't cover. Add these fields to each JSON object:

| Field | Type | Source | Description |
|-------|------|--------|-------------|
| `id` | number | Issue heading number | Numeric issue identifier |
| `title` | string | Issue heading text | Short descriptive name |
| `type` | string | `**Type**:` line | `"HITL"` or `"AFK"` |
| `blocked_by` | number[] | `**Blocked by**:` line | Array of issue IDs this depends on. Empty array if none. |
| `user_stories` | number[] | User stories section | Array of PRD user story numbers. Empty array if infrastructure. |

### 4. Map markdown fields to template fields

| Template field | Markdown source |
|---------------|----------------|
| `category` | Infer from issue content. Use kebab-case groupings (e.g. `engine-core`, `engine-collision`, `editor`, `engine-subsystem`, `engine-data`, `engine-asset`, `engine-bundle`). Group related issues under the same category. |
| `description` | The full "What to build" section text |
| `steps` | Acceptance criteria items (strip `- [ ] ` prefix) |
| `passes` | Always `false` (nothing implemented yet) |

If the template has fields not listed above, preserve them with sensible defaults.

### 5. Parse each issue

For each `## Issue N: Title` section in the markdown:

1. Extract `id` from the heading number
2. Extract `title` from the heading text after the colon
3. Extract `type` from `**Type**: HITL` or `**Type**: AFK`
4. Extract `blocked_by` from `**Blocked by**: #N, #M` — parse as integer array. "None" = empty array.
5. Extract `description` from the "What to build" section (all text between `### What to build` and the next `###`)
6. Extract `steps` from acceptance criteria (lines matching `- [ ] ...`)
7. Extract `user_stories` from the user stories section (parse numbers from `User story N` or `User story N, M`)
8. Infer `category` from the issue content and grouping

### 6. Write output

Write the JSON array to the output path. Format with 2-space indentation.

## Output format

```json
[
  {
    "id": 1,
    "title": "Short descriptive name",
    "category": "engine-core",
    "type": "HITL",
    "blocked_by": [],
    "user_stories": [1],
    "description": "Full description of what to build...",
    "steps": [
      "First acceptance criterion",
      "Second acceptance criterion"
    ],
    "passes": false
  }
]
```

## Edge cases

- If `**Blocked by**` says "None — can start immediately", set `blocked_by` to `[]`
- If user stories says "(Infrastructure — enables user stories X, Y)", set `user_stories` to `[]` (infrastructure issues don't directly address user stories)
- If the template has extra fields beyond the standard ones, include them with default values
- Preserve the issue ordering from the markdown (by id)
