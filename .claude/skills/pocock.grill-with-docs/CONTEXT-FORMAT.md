# CONTEXT.md Format

## Structure

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

## Language

**Order**:
{A concise description of the term}
_Avoid_: Purchase, transaction

**Invoice**:
A request for payment sent to a customer after delivery.
_Avoid_: Bill, payment request

**Customer**:
A person or organization that places orders.
_Avoid_: Client, buyer, account

## Relationships

- An **Order** produces one or more **Invoices**
- An **Invoice** belongs to exactly one **Customer**

## Example dialogue

> **Dev:** "When a **Customer** places an **Order**, do we create the **Invoice** immediately?"
> **Domain expert:** "No — an **Invoice** is only generated once a **Fulfillment** is confirmed."

## Flagged ambiguities

- "account" was used to mean both **Customer** and **User** — resolved: these are distinct concepts.
```

## Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others as aliases to avoid.
- **Flag conflicts explicitly.** If a term is used ambiguously, call it out in "Flagged ambiguities" with a clear resolution.
- **Keep definitions tight.** One sentence max. Define what it IS, not what it does.
- **Show relationships.** Use bold term names and express cardinality where obvious.
- **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general programming concept? Only the former belongs.
- **Group terms under subheadings** when natural clusters emerge. If all terms belong to a single cohesive area, a flat list is fine.
- **Write an example dialogue.** A conversation between a dev and a domain expert that demonstrates how the terms interact naturally and clarifies boundaries between related concepts.

## Project layout

All domain documentation lives under `_project/architecture/`. Each project subdirectory has its own `CONTEXT.md`:

```
_project/architecture/
├── CONTEXT-MAP.md              ← how contexts relate to each other
├── ubiquitous-language.md      ← domain glossary (separate from bounded contexts)
├── server/CONTEXT.md
├── web/CONTEXT.md
├── mobile/CONTEXT.md
└── packages/CONTEXT.md
```

`CONTEXT-MAP.md` at `_project/architecture/CONTEXT-MAP.md` lists all contexts and their relationships:

```md
# Context Map

## Contexts

- [Server](./server/CONTEXT.md) — API server, business logic, permissions
- [Web](./web/CONTEXT.md) — Vocalista web application
- [Mobile](./mobile/CONTEXT.md) — Citizens Report mobile app
- [Packages](./packages/CONTEXT.md) — shared libraries (contracts, models, data sources)

## Relationships

- **Web → Server**: Web consumes ts-rest API contracts defined by Server
- **Mobile → Server**: Mobile submits reports via Server API
- **Packages ↔ Server/Web/Mobile**: Shared types, schemas, and DAOs
```

The skill infers which context applies:

- If `_project/architecture/CONTEXT-MAP.md` exists, read it to find contexts
- If only a single project `CONTEXT.md` exists, single context
- If neither exists, create a `CONTEXT.md` lazily in the relevant project subdirectory when the first term is resolved

When multiple contexts exist, infer which one the current topic relates to. If unclear, ask.
