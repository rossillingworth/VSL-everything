# ADR Template

Use this template when generating Architecture Decision Records.

```markdown
# NNN. Title of Decision

**Date:** YYYY-MM-DD

**Status:** accepted | proposed | deprecated | superseded by [NNN](NNN-slug.md)

## Context

Describe the forces at play — the technical, business, or organizational situation that
makes this decision necessary. Include any constraints, requirements, or goals that
influenced the decision. Link to relevant PRDs, issues, or prior ADRs if applicable.

## Options Considered

### Option A — Name

Brief description of the option, its approach, and key characteristics.

- **Pros:** what makes this attractive
- **Cons:** what makes this risky or costly

### Option B — Name

Brief description of the option, its approach, and key characteristics.

- **Pros:** what makes this attractive
- **Cons:** what makes this risky or costly

(Add more options as needed.)

## Decision

State the decision clearly: "We will use Option X because …"

Explain the rationale — which pros were decisive, which cons were acceptable, and
how this aligns with project goals or constraints.

## Consequences

### Positive

- Expected benefits of this decision.

### Negative

- Known trade-offs, risks, or costs accepted.

### Follow-up actions

- Any tasks, migration steps, or future decisions that result from this choice.
```

## Guidelines

- **Keep it concise.** One to two paragraphs per section is ideal. The goal is to
  capture *why* a decision was made, not to exhaustively document the implementation.
- **Write for future readers.** Someone joining the project in six months should
  understand the context and rationale without needing to read the original conversation.
- **Use plain language.** Avoid jargon unless it is defined in the project's
  ubiquitous language (`_project/architecture/ubiquitous-language.md`).
- **Number sequentially.** Never reuse a number, even if an ADR is deprecated.
- **Link superseding ADRs.** When a new ADR replaces an old one, update the old
  ADR's status to "superseded by [NNN](NNN-slug.md)".
