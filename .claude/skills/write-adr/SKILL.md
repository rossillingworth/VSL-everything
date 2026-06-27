---
name: write-adr
description: Record an Architecture Decision Record (ADR) in _project/architecture/decisions/. Use when the user wants to write an ADR, record a decision, document an architecture choice, or capture why a technical decision was made.
---

This skill captures architecture decisions as lightweight ADRs. It can extract context from the current conversation or interview the user.

## Process

1. **Gather decision context.** If the conversation already contains a resolved decision (e.g. after `/design-an-interface` or a technical discussion), extract the context, options, and outcome. Otherwise, interview the user:
   - What is the decision to be made (or that was made)?
   - What is the context or forcing functions?
   - What options were considered?
   - Which option was chosen and why?
   - What are the expected consequences (positive and negative)?

2. **Determine the ADR number.** Read `_project/architecture/decisions/` to find the highest existing ADR number. The new ADR number is `highest + 1`, zero-padded to three digits. If the directory doesn't exist, create it and start at `001`.

3. **Generate a slug** from the decision title — lowercase, words joined with hyphens (e.g., `use-json-file-storage`).

4. **Write the ADR file** at `_project/architecture/decisions/NNN-slug.md` using the template in `REFERENCE.md`. Fill in every section. Keep it concise — aim for one to two paragraphs per section. Set status to `accepted` unless the user specifies otherwise (valid statuses: proposed, accepted, deprecated, superseded).

5. **Update the decisions index.** If `_project/architecture/decisions/README.md` exists, append a row for the new ADR. If it doesn't exist, create one with a Markdown table listing all ADRs in the directory:

   ```
   | Number | Title | Status | Date |
   ```

6. **Present the ADR** to the user for review. Apply any requested changes.
