---
name: concept-storm
description: Generate a wide set of radically different, self-contained UI/UX concept POCs for a product or feature — requirements-first, persona-driven, with deliberate variance in UX, messaging, and sales offerings, plus a gallery to compare them. Use when the user wants to explore interface or product concepts, "go wide" on UI/UX, brainstorm many design directions, prototype product/page concepts, vary the sales framing, or mentions "concept storm", "design it many ways", or "lots of POCs".
---

# Concept Storm

Go wide. Your first idea — and your tenth — is unlikely to be the best, and the *framing* of a
product (how it feels, how it sells) is as much a design decision as the layout. This skill
generates a large set of **radically different, self-contained, working UI/UX concept POCs** for one
product or feature, each committing fully to a distinct metaphor — and, where the product sells,
each reshaping the **sales offering** to match. It produces a `requirements.md` spec, the POCs, and a
gallery `index.html` to compare them.

Sibling skill: `design-an-interface` does this at the **module/API** level (interface shapes). This
one operates at the **product/page/experience** level (multi-screen apps, sales-aware). Use that for
"what's the shape of this function"; use this for "what could this whole thing feel like".

## The principle

- **Radical variance is the deliverable.** Same product, same data — wildly different UI *and* UX.
  Different metaphor, layout, navigation, and interaction model — not one design with theme swaps.
- **Requirements first, then explore.** A shared `requirements.md` (feature set + canonical seed data
  + concept→offering map) makes every POC comparable. Write it before building anything.
- **Working, not mockups.** Each POC is a single self-contained file with real interactions (the quiz
  grades, cards flip, the terminal parses, swipes swipe), reachable screen-by-screen.
- **The metaphor reshapes the offer.** A guild membership, a travelcard, a terminal seat and a season
  pass are different businesses. Let each concept suggest its own monetisation framing.

## Intake contract — ask only what a wrong guess would waste

Detect gaps first. **Confirm these four** (a wrong assumption wastes the whole parallel build) — use
**`AskUserQuestion`** with fast multi-select options *and* let the user override in free text. If
invoked inside a project, pre-fill #1 (and seed data) from the codebase and just confirm.

1. **Subject** — what product/feature/field are we generating concepts for? (one line; pre-fill in-repo)
2. **Archetype** — what kind of thing is it? (learning platform / marketing+commerce site / SaaS
   dashboard / internal tool / mobile app / marketplace / content-media / dev tool / other). *Decides
   the required screen set.*
3. **Commercial model** — not commercial / one-off purchase / subscription / freemium / PAYG-credits /
   B2B-seats / mixed. *Decides whether and how to vary the sales offering.* (Detect & confirm every run.)
4. **Audience + tone ceiling** — who it's for, and how far-out the variance may go (corporate-only ↔
   anything-goes). *Bounds the exploration so agents aren't spent on concepts they'd never ship.*

**Assume these, declare them, allow override at any point:**
- Self-contained single-file **HTML/CSS/vanilla-JS**, no dependencies, works from `file://`.
- `requirements.md` first → parallel-subagent build → gallery `index.html`.
- A canonical demo persona + realistic seed data (synthesised, or pulled from the repo).
- Required screens derived from the archetype; every screen reachable via a persistent "screens ▾"
  switcher; **one subfolder per run**: output to `_POCs/<run-slug>/` (e.g. `_POCs/skillbound/`), never
  loose in `_POCs/`, so separate products' concept sets never mix.

**Always ask scale, defaulting to go-wide.** Offer **15–18 concepts** as the default (four buckets:
gamified · pro-calm · metaphor-rich · narrative) and let the user dial down. Flag the cost: a wide run
fans out ~8–10 parallel subagents and produces ~1 MB of HTML.

If the user wants a deeper interrogation than the four questions, escalate to `grill-me`.

## Workflow

### 1. Write `requirements.md` first
Pick a **run-slug** from the product/run name (e.g. `skillbound`, `vocalista`) and work inside
`_POCs/<run-slug>/` for the whole run — that folder is "`<dir>`" everywhere below. Create
`<dir>/requirements.md` — the single source of truth every POC in this run implements.
Use `references/requirements-template.md`. It must contain:
- The product, the **personas**, and the **required screens** for this archetype (see template for the
  per-archetype screen sets).
- **Canonical seed data** the POCs use *verbatim* so they're comparable: a demo user with real
  progress/state, the real catalog/inventory, a real piece of core content to render, and — if
  commercial — the exact pricing/plans/PAYG.
- The **concept catalog** (the set you're about to build) and a **concept → sales-offering map** (how
  each metaphor reshapes monetisation). Skip the sales column entirely for non-commercial products.

### 2. Choose the concept set
Draw from `references/concept-bank.md` (a palette of archetypes across the four buckets, each with its
metaphor, UI signature, interaction model, and natural sales framing) — and invent new ones by varying
the dimensions listed there (metaphor · layout paradigm · navigation · interaction · tone · era).
**Enforce spread:** cover all four buckets, respect the tone ceiling from intake, and make each genuinely
distinct. Aim for the agreed count (default 15–18).

### 3. Review gate — present the plan, get sign-off BEFORE building
Building is the expensive step (parallel agents, ~1 MB). Before spawning any build agent, present back
to the user — concisely, scannable — what every POC will contain, and invite changes:
- **Pages / features / sections** — the required-screens list (§3 of `requirements.md`) plus cross-cutting
  features (auth, the core loop, the sales layer if commercial, profile/account…), each a one-liner.
- **The concept set** — the chosen slugs with a one-line metaphor each, grouped by the four buckets.
- **Seed data in brief** — the demo persona + the real core-content piece every POC renders (if non-obvious).

Then ask the user to **add, refactor, or remove** any screen, feature, or concept. Apply their edits to
`requirements.md` (the spec stays the source of truth), re-present if the change is substantial, and only
fan out the build once they confirm. This gate is cheap; rebuilding the whole set is not. Do not skip it.

### 4. Build in parallel (subagents)
Spawn subagents with the **Agent tool** (general-purpose), ~2 concepts each, **launched together** so
they run concurrently. Each agent writes only into `<dir>/` (the run subfolder; no file conflicts). Give every
agent the shared constraints block + per-concept briefs from `references/agent-brief-template.md`.
Each POC: one self-contained file `poc.<slug>.html`, all required screens as a JS view-router + a
persistent "screens ▾" switcher, seed data verbatim, working learning/core loop AND (if commercial)
the sales layer framed in that concept's idiom, a footer badge `POC · <concept> · local demo, no
server`. Tell agents to commit *fully* to the metaphor and to keep JS simple and robust.

### 5. Build the gallery
Create `<dir>/index.html` (the run gallery) from `references/gallery-template.html`: a grid grouped by
the four buckets, each card showing the concept's one-line UX *and* its sales framing, linking to the
POC. Link `requirements.md`. **Also create or update the top-level `_POCs/index.html` runs index** — a
simple list of all runs, each linking to its gallery (`<run-slug>/index.html`) with a one-line summary —
so the runs stay discoverable as more products are explored.

### 6. Verify
Run `scripts/validate-pocs.py <dir>` (the run subfolder; or `scripts/validate-pocs.py _POCs` to check
every run at once): confirms every expected file exists, is standalone (no external
URLs beyond SVG namespaces), is tag-balanced, carries the footer badge, and has interaction logic.
Fix or re-dispatch any flagged file. Watch for the common failure: **block-body arrows inside template
literals** — prefer expression-body arrows (`x => \`...\``) in generated JS.

### 7. Present & synthesise
Summarise the set as a table (concept · hook · sells-as). Recommend favourites for the stated audience,
and call out the strategic finding: **which metaphors unlock which monetisation framings** (gamified →
season pass/freemium/FOMO; pro-calm → flat all-access/per-seat/trust; metaphor-rich → novel framings
like rental/travelcard/dues/life-support). Offer next steps: take 2–3 favourites to higher-fidelity v2,
mix concepts, or generate more from the bank.

## Re-run & modify mode (incremental, idempotent)

The skill is meant to be re-run as the plan evolves. On a follow-up invocation, **detect an existing
`<dir>/requirements.md` and any existing `poc.*.html`** and treat the request as a modification, not a
fresh start. Modifications can arrive at two moments: at the **review gate** (before the build), or
**after** POCs exist ("the terminal one's missing a referrals page", "drop onboarding everywhere", "add
three more cyberpunk-ish concepts", "simplify the pricing").

Apply them surgically:
1. **Update `requirements.md` first** — it stays the single source of truth; every rebuild reads from it.
2. **Rebuild only what's affected** — never silently regenerate untouched files:
   - *Add / change a shared screen or feature* → re-dispatch the POC agents, instructing each to **edit
     its existing file to add/change just that screen** (pass the agent the current file to modify, in
     its own style — not a rewrite from scratch).
   - *Add concepts* → build only the new slugs.
   - *Remove / replace a concept* → delete its file (rebuild only if replacing).
   - *Fix one POC* → re-dispatch just that one.
3. **Always regenerate `index.html`** and **re-run `scripts/validate-pocs.py`** afterwards.
4. **Report what changed** — tell the user exactly which files were rebuilt, added, or left untouched.

This is why the review gate (Step 3) and the spec-first discipline matter: anything you spot missing is a
one-line edit to `requirements.md` plus a targeted rebuild, not a full re-run.

## Anti-patterns
- **Building before sign-off.** Don't fan out the build until the user has reviewed the screen/feature
  inventory and concept set at the Step 3 review gate.
- **Convergence.** If two concepts feel similar, one is wasted — enforce radical difference.
- **Static mockups.** Every POC must actually *do* things (grade, flip, route, drag).
- **Invented pricing.** If the product isn't commercial, drop the sales layer — don't fabricate plans.
- **Ignoring the tone ceiling.** A regulated B2B tool doesn't get a cyberpunk concept.
- **Skipping `requirements.md`.** Without the shared spec the POCs aren't comparable and the run drifts.
- **External dependencies.** No CDNs, web fonts, frameworks, or remote images — must run from `file://`.
- **One mega-agent.** Spread concepts across agents; a single agent building 15 files goes shallow or truncates.
