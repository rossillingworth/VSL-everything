# Document Architecture — Reference

Templates, aspect lists, and agent prompts for architecture documentation.

---

## Root README Template

```markdown
# [Project Name] Architecture

[One-line description of the system.]

## System Map

| Component | Type | Tech | Location | Status |
|-----------|------|------|----------|--------|
| [Name] | [Backend API / Frontend App / Library / ...] | [Tech stack] | `path/` | Active |

## How It Fits Together

[ASCII diagram showing how components interact. Example:]

```
Frontend (:3000) --\
                    +--> API (:8000) --> Database
Mobile App -------/
      \          /
       +-- UI --+
```

## Section Summaries

### [System 1](system-1/)
[2–3 sentence summary of purpose and tech.]

### [System 2](system-2/)
[2–3 sentence summary of purpose and tech.]
```

---

## System README Template

```markdown
# [System Name]

[One paragraph: what this system does, its tech stack, and its role in the project.]

## Detail Files

| File | Covers |
|------|--------|
| [aspect-name.md](aspect-name.md) | Brief description |
```

---

## Detail File Template

```markdown
# [Aspect Name]

## Overview

[What this aspect covers and why it matters — 2-3 sentences.]

## [Named Section 1]

[Facts about the system. Code patterns, conventions, data flow.]

## [Named Section 2]

[More facts. Keep sections focused on one sub-topic.]

## Key Files

- `path/to/file.ts` — what it does
- `path/to/other.ts` — what it does
```

---

## Aspect Lists by System Type

### Backend API
- `api-structure.md` — route organization, handler patterns, middleware
- `database.md` — ORM/data layer, schemas, migrations, access patterns
- `authentication.md` — auth flow, middleware, token management
- `integrations.md` — external services, APIs, SDKs
- `testing.md` — test runner, patterns, test infrastructure

### Frontend App
- `state-management.md` — global vs server vs local state
- `ui-components.md` — design system, component hierarchy, styling
- `routing.md` — route structure, protected routes, navigation
- `data-fetching.md` — API client, caching, error handling
- `build-and-config.md` — bundler, env vars, dev server setup

### Mobile App
- `navigation.md` — screen structure, navigation patterns
- `state-and-data.md` — state management, persistence, sync
- `native-integrations.md` — platform APIs, permissions, plugins
- `build-and-deploy.md` — build variants, signing, distribution

### Library / Shared Package
- `api-surface.md` — public exports, entry points, versioning
- `internals.md` — internal architecture, key abstractions
- `build-and-publish.md` — build tool, output formats, publishing

### Monorepo Root
- `workspace-structure.md` — packages, apps, dependency graph
- `build-orchestration.md` — task runner, pipeline, caching strategy
- `code-quality.md` — linting, formatting, git hooks, CI
- `environment.md` — runtime requirements, env vars, secrets

### Infrastructure
- `overview.md` — IaC tool, cloud provider, deployment topology
- `ci-cd.md` — pipeline stages, triggers, environments
- `monitoring.md` — observability, alerting, logging

### CLI
- `commands.md` — command structure, argument parsing, help system
- `internals.md` — plugin architecture, configuration, I/O patterns

---

## System Type Classification

| Signal | Classified As |
|--------|--------------|
| Express, Fastify, Koa, Hono, Flask, Django, Rails, Spring | Backend API |
| React, Vue, Angular, Svelte, Next.js, Nuxt, CRA | Frontend App |
| React Native, Expo, Flutter, Swift UI, Kotlin/Android | Mobile App |
| Published to npm/PyPI/crates.io, consumed by other packages | Library |
| turbo.json, nx.json, lerna.json, pnpm-workspace.yaml | Monorepo Root |
| Terraform, Pulumi, CDK, Docker, Kubernetes, CI configs | Infrastructure |
| bin field in package.json, CLI framework (commander, clap, cobra) | CLI |

When a system matches multiple types (e.g. Next.js = Frontend + API), pick the dominant role or document both aspects within the same system directory.

---

## Explore Agent Prompt Template

Use this as the prompt when spawning an Explore agent for each system:

```
Explore the system at `{path}` and report on the following aspects.
Be thorough — check source files, configs, and directory structure.

1. **Tech stack** — languages, frameworks, major libraries
2. **Entry points** — main files, startup scripts, exported modules
3. **Directory structure** — top-level layout and what each dir contains
4. **Key patterns** — architectural patterns (MVC, hooks, middleware, etc.)
5. **Data flow** — how data enters, transforms, and exits this system
6. **External dependencies** — APIs, databases, services it connects to
7. **Notable decisions** — anything unusual or non-obvious in the design
8. **Key files** — the 5-10 most important files and what each does

Keep your response factual and specific. Include file paths.
```

For the monorepo root agent, add:

```
Also document:
9. **Workspace layout** — how packages/apps are organized
10. **Build orchestration** — task runner config, dependency graph, caching
11. **Shared configuration** — ESLint, TypeScript, formatting configs
```

---

## Naming Conventions

- **Directory names**: lowercase hyphenated, matching the system's identity
  - Use `name` from package.json if available (e.g. `@repo/ui` → `ui`)
  - Use directory name otherwise (e.g. `apps/admin` → `admin`)
- **File names**: lowercase hyphenated `.md` (e.g. `api-structure.md`, `state-management.md`)
- **Small packages**: group under a single directory (e.g. `shared-packages/`) if they don't warrant individual architecture docs (configs, tsconfig, etc.)
