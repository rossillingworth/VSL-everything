---
name: dashboard-research
description: Standalone dashboard research doc for Pipe Dreams (the "present" stage) — also earmarked for the Vocalista project's dashboard needs
metadata:
  type: project
---

`pipe-dreams/_research/dashboard.research.html` is a long standalone (file://-safe, zero-dep,
includes a live demo) research summary on **dashboards as the final pipeline stage**. Written
2026-06-21 from three parallel research streams. Covers:

- **Common abstract model** across 9 platforms (Splunk/Grafana/Kibana/Azure/CloudWatch/OpenSearch/
  Sumo/Datadog): a dashboard = list of panels, each a `{layout rectangle, viz type, query}` triple,
  + top-level variables/time/refresh. Query is inline in 7 of 9 (only Kibana/OpenSearch use by-ID).
- **Reusable tooling** (file://-first filter): datasette-dashboards (YAML+SQL→Vega-Lite), Evidence,
  Observable Framework; charting ECharts/Vega-Lite/Chart.js/uPlot; Go via html/template+embed.FS+go-echarts.
- **Snapshot-per-layer caching** (the "docker build" idea): use Bazel/Docker/Nix recursive
  content-addressing, NOT Make/Observable mtime. Under-exploited in BI.
- **Commercial take**: "dashboards as code" is funded but no breakout winner (Evidence/Rill/Lightdash);
  money is hosting/sharing/refresh/RBAC, never the format. Open lane = "verifiable, cached,
  offline-first dashboards as code" (snapshot/test angle vs the agentic black box). Recommend building
  as shared internal infra for both projects first, productise only on proof.
- **§7 Consultancy angle** (added 2026-06-21): own-the-OSS-sell-services is the lowest-leverage COSS
  model (Percona is the lone pure-services exemplar, ~$35M after 20yrs; ~40% margins, ~1x valuation).
  Viable only as a boutique/lifestyle business (~£70-150k solo). "Free undermines Tableau/PowerBI" is
  the WEAKEST plank (PowerBI already free-in-bundle; moats are governance/switching-costs not price).
  The genuine wedge = containerised pipelines → static HTML, run in the CLIENT'S perimeter, NO running
  server to attack ("regulated-grade isolation without Tableau Server's operational weight"). Buyer =
  regulated/security-conscious orgs needing periodic auditable point-in-time reporting, NOT live
  self-service. Same build as the product side, seen services-side. Add a recurring layer only if proven.
- **§8 Other commercialisation models** (added 2026-06-21, triggered by the "named filter functions"
  reframe — `awk '{print $1}'` → `cols 1`, making it a dev data-wrangling DSL like jq/mlr/nushell).
  Anchor fact: NO beloved standalone CLI is itself a business (jq/ripgrep/curl/Starship unpaid; Charm/
  Warp are VC betting on future SaaS). Money is always ADJACENT. Best fits for this solo operator:
  (1) **education/content flywheel** — tool free, courses/cohorts/corporate-training paid, book =
  credibility; the whole "From Zero to Dangerous" repo IS the funnel (Orosz $612k self-pub, Comeau
  ~$550k, but sober base rate); (2) **vertical batteries-included packs** (ADR 0016 as a SKU — one
  pipeline+dashboard bundle per chapter, sold direct). Enabling structure: **Fair Source (FSL) licence
  from day 1** + Sidekiq-style commercial exception (avoids the relicensing backlash). Plumbing:
  GitHub Sponsors + Polar.sh (Merchant-of-Record, handles VAT). Traps: connector-marketplace breadth,
  private registry, donations-as-business, hosted commodity compute. Throughline: **the book is the
  main monetisable asset; the CLI is its best teaching aid.**
- **Section 7 = the open questions** (Q1–Q13) that must be decided. Q1 (inline pipelines vs named
  references) and Q12 (backend-agnostic spec + Resolver interface) are the gating decisions.

**Cross-project intent:** the user plans to reuse this for **Vocalista** (MongoDB + Node/REST + React
stack). The reusable asset is a backend-agnostic dashboard config spec + conformance tests, with
per-project resolvers (shell pipeline here, REST/Mongo there) and renderers (Go static HTML vs React).

Relates to [[pipe-dreams-status]]; the dashboard topic is the natural expansion of chapter
`0011-presentation.html` (currently a stub covering only CLI-end rendering). No ADR written yet — the
Q1–Q13 decisions would become ADRs (next would be 0020+).
