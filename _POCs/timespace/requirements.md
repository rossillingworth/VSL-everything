# Timespace — Variable-Time Relativity Teaching Diagrams (Concept POCs)

> The brief: explore radically different **interactive diagrams** that show how spacetime ("timespace")
> modifies in the presence of mass/energy, under the interpretation that **gravity is not a force but the
> effect of a temporal gradient** — a change in the local speed of causality (≈ speed of light) driven by
> proximal mass/energy density. This file is the single source of truth every POC implements, so the
> diagrams are comparable. Each POC: `_POCs/timespace/poc.<slug>.html` — a complete, single-file,
> standalone, no-dependency HTML/CSS/JS diagram (inline only; opens from `file://`; vanilla JS; real math).
> Goal: radical variance in **representation**, identical underlying physics and numbers.
> NON-COMMERCIAL — no sales layer anywhere.

## 1. The thesis these diagrams teach
Einstein's GR is mathematically untouched, but **epistemologically re-read**: what we call gravity is the
effect of a **temporal gradient**. Clocks (the local rate of causality) run slower nearer mass; worldlines
follow that gradient "uphill in time," which *looks* like a spatial pull. Hence:
- "Spacetime" is badly named — it should be **timespace** (time is the curved dimension, not space).
- The objective speed of light/causality is **variable** with local energy density; locally invisible
  because your own clock and rulers scale with it (`D = S·T`, but if `T` changes, apparent `D` changes too).
- A **black hole** is not a spatial compressor but a **one-way escalator to the future**: infalling clocks
  stretch toward infinity, which is *why* we stop seeing what falls in.
- Every erg of mass/energy emits a field at the speed of causality; each parcel of timespace that receives
  it takes fractionally longer to "process," so local causality speed is set by local mass/energy.

## 2. Audiences (every POC serves both, via a Simple ↔ Annotated toggle)
- **The 100-IQ public** — *Simple mode*: plain words, big visible effects, one analogy, the falling-apple
  number. No jargon on screen by default. "What am I looking at?" is always one click away.
- **The skeptical physicist** — *Annotated mode*: real axes & units, the `√(1−2GM/rc²)` formula, true
  magnitudes, the explicit note that GR's predictions are unchanged — only the interpretation differs.

## 3. The shared diagram contract (every POC implements all of these, reachable from a persistent "views ▾" switcher)
Diagrams aren't a multi-screen app, so the "required screens" are the **common control + view set** every
POC must expose, so the family is comparable:
1. **The diagram** — the core interactive visualization (the concept's whole reason to exist).
2. **Mode toggle** — `Simple` ↔ `Annotated` (dual audience, §2). Default: Simple.
3. **Mass control** — a slider/presets driving a single local mass from **0 → Earth → Sun → White dwarf →
   Neutron star → Black hole** (see §4 scenarios). Moving it must visibly change the diagram in real time.
4. **Exaggeration control** — a slider that amplifies the (real but tiny) effect from ×1 (true scale) up to
   a cartoon scale, so the invisible becomes visible. Annotated mode shows the true magnitude alongside.
5. **Test object** — a toggle to drop a clock/observer/photon into the field and watch its worldline/path
   respond to the temporal gradient (the "falling" demonstration).
6. **The g-readout** — a small live numeric panel showing THE canonical result (§4): the temporal gradient
   across 1 m × c² ≈ the local `g`. This is the shared punchline; every POC surfaces it.
7. **"What am I looking at?"** — a dismissible plain-language overlay (the IQ-100 hook + the one analogy).

## 4. Canonical seed data & numbers (use VERBATIM so POCs are comparable)
Constants (from `_proof/_calcs`):
- `c` = **299 792 458** m/s · `c²` = **8.98755e16** m²/s² · `G` = **6.6743e-11** · Earth `M` = **5.97219e24** kg ·
  Earth `R` = **6 371 000** m.
- Dilation factor: `dT(r) = √(1 − 2GM / (r·c²))`.

**THE money result (the proof's punchline — every POC's g-readout shows this):**
- `U_surface = GM/(Rc²)` = **6.9613e-10** ; dilation at surface = **0.99999999930387**.
- Raise **1 metre**: fractional change in clock-rate = **1.0926e-16**.
- `c² × 1.0926e-16` = **9.8198 m/s²** ≈ Earth's `g`.
- ⇒ *"The pull of gravity is exactly c² times how fast time's rate changes with height."* No force required.

**Mass scenarios for the slider (name · M · R · surface dilation / note):**
- **Flat** — M=0 — no gradient, light cones upright, clocks synced (the control case).
- **Earth** — 5.97e24 kg — R 6 371 km — dilation 0.99999999930 ; g≈9.82.
- **Sun** — 1.989e30 kg — R 696 340 km — surface dilation ≈ 0.999998 ; g≈274.
- **White dwarf** — ~1.0 M☉ in R≈6 000 km — dilation ≈ 0.9997.
- **Neutron star** — ~1.4 M☉ in R≈12 km — dilation ≈ 0.77 (gradient now blatantly visible).
- **Black hole** — Schwarzschild `r_s = 2GM/c²` — dilation → 0 at the horizon; clocks stop; the escalator.

**The relative-measurement pair (ties to phase 2):** wherever an observer is shown, prefer **two** measuring
points (a pair), since "relative" needs two — a single point can't reveal the gradient. Used literally in the
two-photon equivalence diagram.

## 5. Technical constraints (all POCs)
- One file, `_POCs/timespace/poc.<slug>.html`. Inline `<style>` + inline `<script>`, vanilla JS only.
- No external dependencies (no CDN / web-fonts / frameworks / remote images). Visuals via Canvas 2D / SVG /
  CSS / Unicode. Works from `file://` offline. Real math computed live (no faked frames).
- Interactions must actually work (sliders redraw, the test object falls/orbits, mode toggles relabel).
  Responsive enough for a laptop. 60fps-ish on a single mass.
- Compute the REAL dilation from §4 formulas; the exaggeration slider only scales the *visual*, and Annotated
  mode must always be able to show the true magnitude. Never hardcode a fake gradient.
- Footer badge on every file: `POC · <concept name> · local demo, no server`. Persistent "views ▾" switcher.
- Honesty rule (Annotated): include the one-line disclaimer that *GR's measurable predictions are unchanged;
  this is a re-interpretation of what the same math means.*

## 6. The concept catalog (build these — 20, grouped by representational family)

### A. 1D Minkowski — time (vertical) | 1D space (horizontal) — the rigorous core
- **tipping-cones** — the classic Minkowski diagram, but light cones **tilt toward the mass** because the
  local speed of causality drops near it. A dropped worldline visibly curves toward the mass = "falling" is
  just following tipped cones. The canonical diagram.
- **clock-ladder** — a vertical ladder of identical clocks at increasing height above the mass; each ticks
  at its true local rate, so they drift out of sync — the **temporal gradient made literally visible**.
  Foregrounds the g-readout (per-metre gradient × c² = g).
- **proper-time-grid** — Minkowski graph-paper whose **time gridlines bunch up** near mass (proper time
  compresses); a geodesic is the straightest line through the deforming grid, which bends toward the mass.
- **embedding-flip** — the epistemological core: a single toggle flips the SAME worldlines between the
  standard "**curved space**" reading and the "**curved time**" (timespace) reading — visibly identical
  predictions, opposite intuition. Drives home "the maths is unchanged; only the meaning flips."
- **geodesic-race** — extremal aging: throw a clock up vs leave one resting; the one that arcs through more
  *time* ages more (twin / Hafele–Keating). Objects "fall" because they follow the path of **maximum proper
  time** — gravity as the route that banks the most future.

### B. 2D space + time — fields & landscapes (the "2d spatial diagram" the user asked for)
- **time-well** — the famous rubber-sheet **re-labelled**: the depth axis is NOT space, it's **local clock
  rate**. A ball rolls "downhill" *in time*, not in space. Directly attacks "spacetime is badly named."
- **clockrate-heatmap** — top-down 2D plane, colour = local clock rate (cool=fast/far, hot=slow/near),
  isochrone contour rings, and a free test particle whose path bends along the gradient into an orbit.
- **lightcone-field-2d** — a field of little light cones tiling a 2D plane, each tipping toward the central
  mass; drop a particle and watch it follow the tilt into infall/orbit. The 2D sibling of tipping-cones.
- **clock-vector-field** — toggle between **Newton's force-arrows** and the **gradient-of-clock-rate**
  vector field over the plane — they are the *same field*. The single clearest "force = temporal gradient"
  demonstration; particles flow down the gradient with no force invoked.
- **isochron-shells** — a 3D cutaway of nested **equal-clock-rate shells** (an onion) around the mass;
  falling = crossing shells inward toward slower time. Makes the gradient a stack of surfaces you descend.

### C. Causal field / propagation / quanta — "every erg emits a field at c"
- **causal-ripples** — expanding causal wavefronts emitted by mass; near a mass they **slow and bunch**
  (variable propagation of causality). Two masses → the gradient between them reads as apparent attraction.
- **refraction-medium** — timespace as an optical medium with **variable refractive index n(r)** set by
  mass; light rays bend like a lens/mirage (a straw in water). The cleanest "variable speed of light" pump.
- **processing-lattice** — a cellular automaton: timespace is a grid of cells that each **process incoming
  causal updates**; more local energy = more to process = slower local tick. Visualizes "every parcel of
  timespace takes a little longer." A computational-universe view (causal-set / digital-physics flavour).
- **causal-graph** — events as nodes, causal links as edges; near mass the links take **more hops** so time
  dilation = graph distance. A discrete network rendering that may jog a quantum-gravity intuition.

### D. Observational / measurement — what an instrument actually sees
- **redshift-spectrum** — light climbing out of the well **reddens**; a spectrometer view ties the
  wavelength stretch directly to the clock-rate ratio (Pound–Rebka, gravitational redshift = real evidence).
- **doppler-radar** — bounce a signal between **two** observers (radar echo); the round-trip time reveals
  the gradient. Operational angle — "relative needs two points" — and a direct measurement you can ping.
- **clock-dial-field** — a 2D plane tiled with little **clock faces** all running at their true local rate;
  watch the hands visibly desync as they near the mass. Visceral "time itself is the thing that curves."

### E. Narrative / intuition + the equivalence teaser
- **escalator-to-the-future** — a black hole as a one-way **temporal escalator**: an infalling clock's ticks
  stretch to infinity (redshift), it jumps to the future rather than being crushed — *why we stop seeing it*.
- **river-model** — the waterfall/river model **re-labelled**: a flowing river of **time** that accelerates
  toward the mass; floats are carried in, and at the horizon the river reaches c. Famous, intuitive, on-thesis.
- **two-photon-elevator** *(equivalence teaser, bridges to phase 2)* — side by side: an accelerating rocket
  (two photons stay **parallel**) vs a gravity well (two photons **converge** toward the mass-centre). The
  measurable difference = the equivalence principle's **boundary marker** (the principle is exactly true at a
  single point; tidal curvature is what only pairs can see); "relative needs two points," made visual.

## 7. Deliverables checklist
- [ ] `_POCs/timespace/requirements.md` (this file)
- [ ] 20 × `_POCs/timespace/poc.<slug>.html`
- [ ] `_POCs/timespace/index.html` — run gallery (grouped by family A–D)
- [ ] `_POCs/index.html` — top-level runs index (lists this run)
