# Per-concept subagent brief template

Spawn subagents with the **Agent tool** (`general-purpose`), ~2 concepts each, **all launched in one
message** so they run concurrently. Each agent writes only into the output folder (`_POCs/`), so there
are no file conflicts. Paste the shared block + 2 concept briefs into each agent's prompt.

---

## SHARED BLOCK (identical in every agent prompt)

> You are building standalone UI/UX proof-of-concept demos for **"<product>"**, a <archetype> for
> <audience>. FIRST read `<dir>/requirements.md` IN FULL — it defines the required screens (§3), the
> canonical seed data you MUST use verbatim (§4), the technical constraints (§5), and the per-concept
> sales framing (§7).
>
> Build EACH assigned concept as ONE self-contained file at `<dir>/poc.<slug>.html`:
> - Inline `<style>` + inline `<script>`, vanilla JS only. NO external dependencies (no CDN, web fonts,
>   frameworks, remote images). Visuals via CSS/SVG/Unicode/emoji/system fonts. MUST work from `file://`.
> - Implement ALL required screens (§3) as JS-routed views (show/hide). Include a persistent,
>   unobtrusive **"screens ▾" switcher** (fixed corner button listing every screen) so a reviewer can
>   jump to any state — IN ADDITION to natural in-world navigation.
> - Use the canonical seed data (§4) verbatim. Populated, not lorem ipsum.
> - Commit FULLY to the concept's metaphor: distinctive layout, navigation, and interaction model — not
>   a generic dashboard reskinned. Radical variance is the goal.
> - Working CORE LOOP: <the product's core interaction — e.g. render the real content piece, plus the
>   one interactive element (a graded quiz / a configurator / a player) that actually works on click>.
> - [If commercial] Working SALES layer: catalog, item detail/sales page, pricing (<the tiers>), PAYG
>   (<the options>), and a mock checkout with a confirmation state — framed in this concept's idiom (§7).
> - Mock auth (signup, login — any input works), onboarding, profile, and account/billing.
> - Footer badge on every file: `POC · <concept name> · local demo, no server`.
> - Robust simple JS, no console errors, no external requests, valid self-contained HTML. ~800–1800 lines.
>
> QUALITY BAR: it must look like a real, opinionated product someone designed on purpose — cohesive
> colour/type system, thoughtful microcopy in the concept's voice, genuinely distinctive. Produce BOTH
> files completely — never skip one. Reply with the two file paths and a one-line note on each.

---

## PER-CONCEPT BRIEF (one per concept, appended after the shared block)

> **(A) `poc.<slug>.html` — "<Concept display name>"**
> <3–6 sentences of concrete, opinionated direction: the metaphor; the exact UI signature (palette,
> type, key components, the "screens ▾" placement); the navigation + interaction model; how the core
> loop is reframed in-world; and how the sales layer is framed (per §7). Be specific enough that two
> different agents couldn't produce the same thing — name colours, shapes, motions, microcopy voice.>

---

## Notes that prevent the common failures
- Tell agents to prefer **expression-body arrows inside template literals** (`x => \`...\``); block-body
  arrows (`x => { return \`...\` }`) inside a nested template are the #1 source of broken generated JS.
- Tell agents to escape `<`, `>`, `&` inside any `<pre>`/code blocks.
- Remind them: the only acceptable `http(s)://` strings are SVG/XML namespaces (`www.w3.org`), never
  network requests.
- Pair a "heavy" concept with a "lighter" one per agent so neither file gets starved.
