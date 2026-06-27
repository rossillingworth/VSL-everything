# `requirements.md` template

Fill this in **before** building any POC. It is the single source of truth every POC implements, so the
demos are comparable. Replace every `<…>`. Drop the sales sections entirely for non-commercial products.

```markdown
# <Product name> — UI/UX Concept POCs

> The brief: explore radically different UIs/UXs for <product>. This file is the single source of truth
> every POC implements. Each POC: `_POCs/<run-slug>/poc.<slug>.html` — a complete, single-file, standalone,
> no-external-dependencies HTML/CSS/JS demo (inline only; opens from file://; vanilla JS; mock data).
> Goal: radical variance in UI and UX, same product and data.

## 1. The product
<2–4 sentences: what it is, what it's for, the brand name(s)/tagline, any thematic framing in play.>

## 2. Personas
- **<Primary persona>** — <who, context, what they want from this in one line>.
- **<Secondary persona(s)>** — <…>.

## 3. Required screens (every POC implements these, reachable from a persistent "screens ▾" switcher)
<Use the archetype screen set below. Merge where natural, but every state must be reachable.>

## 4. Canonical seed data (use verbatim so POCs are comparable)
- **Demo user:** <name · handle · key state: progress / level / streak / plan / etc.>
- **Core inventory/catalog:** <the real list the product is about — items, with the few fields that matter>
- **A real piece of core content to render:** <the actual thing a "detail/reader/player" screen shows,
  so every POC renders the same real content, plus one interactive element (e.g. a graded question).>
- **Today / core-loop state:** <what the "now / what-to-do" screen shows>
- **Pricing — subscriptions** (if commercial): <Free / Pro / Team / Lifetime with real numbers>
- **Pricing — pay-as-you-go** (if commercial): <single / credits / day-pass / etc.>

## 5. Technical constraints (all POCs)
- One file, `_POCs/<run-slug>/poc.<slug>.html`. Inline `<style>` + inline `<script>`, vanilla JS only.
- No external dependencies (no CDN/web-fonts/frameworks/remote images). Visuals via CSS/SVG/Unicode/
  emoji/system fonts. Works from `file://` offline. Mock/local data only.
- Interactions must work (the core loop grades/flips/routes/drags). Responsive enough for a laptop.
- Footer badge: `POC · <concept name> · local demo, no server`. Persistent "screens ▾" switcher.

## 6. The concept catalog (build these)
<List the chosen concepts: slug — one-line metaphor. Cover all four buckets within the tone ceiling.>

## 7. How each concept reshapes the sales offering   <!-- omit if non-commercial -->
| Concept | Subscription framed as | PAYG framed as | What it nudges |
|---|---|---|---|
| <slug> | <…> | <…> | <…> |
<Cross-cutting takeaway: which metaphors unlock which monetisation framings.>

## 8. Deliverables checklist
- [ ] `_POCs/<run-slug>/requirements.md` (this file)
- [ ] N × `_POCs/<run-slug>/poc.<slug>.html`
- [ ] `_POCs/<run-slug>/index.html` — run gallery
- [ ] `_POCs/index.html` — top-level runs index (updated to list this run)
```

## Required-screens, by archetype

Pick the row matching the intake **archetype**; trim/add per the product. Always include auth + a core
loop + (if commercial) pricing + checkout + account.

- **Learning / content platform:** landing · catalog · item-detail/sales · pricing · checkout · signup ·
  login · onboarding/placement · dashboard · today/now · reader/player · review/practice · quiz/test ·
  progress · profile · account/billing.
- **Marketing + commerce site:** landing · product catalog · product detail · pricing/plans · cart ·
  checkout · signup · login · account dashboard · order/usage · profile · billing.
- **SaaS dashboard / tool:** landing/marketing · signup · login · onboarding · main dashboard · the core
  workspace/feature view · a detail/drill view · settings · team/members · pricing · checkout · billing.
- **Internal tool (non-commercial):** login/SSO · home · the primary task view · a detail view · a
  create/edit flow · search/list · settings/admin · profile. (No pricing/checkout.)
- **Mobile app:** onboarding cards · signup · login · home feed · the core action screen · a detail view ·
  the core loop · profile · settings · (paywall + manage-subscription if commercial).
- **Marketplace:** landing · browse/search · listing detail · seller view · buyer dashboard · checkout ·
  signup · login · profile · payouts/billing.

If unsure, use the learning/content set — it is the most complete and trims down cleanly.
