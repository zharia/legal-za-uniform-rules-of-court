# Public guide workstream — progress ledger

**Research/review cut-off:** 18 December 2026  
**Implementation:** `main`  
**Workstream:** [PUBLIC_GUIDE_WORKSTREAM.md](PUBLIC_GUIDE_WORKSTREAM.md)

## Delivered

- [x] Added a public-facing common-document and procedural-event guide covering summonses, applications, notices to defend, pleadings, discovery, pre-trial conferences, trials, judgments/orders, execution, rescission/appeal and electronic filing.
- [x] Added structured explanatory sections for priority Rules 4, 6, 17, 18, 19, 22, 35, 37, 39, 42, 45 and 49. Each includes purpose/context, broad scope, limits, related Rules, source/version notes and review date.
- [x] Linked priority Rule directory cards to their explanations and exposed the guide through the primary and popup navigation.
- [x] Expanded the existing situation finder with direct routes for the common documents/events. Results distinguish procedural categories and direct users to the relevant Rule index.
- [x] Preserved the static-site architecture and no-JavaScript availability of the explanatory content; no runtime dependencies or backend were introduced.
- [x] Preserved existing `?q=` / `?rule=` handling, Rule and Schedule catalogue, technical material and amendment register.
- [x] Updated `WEBSITE.md` with content architecture, provenance boundaries and maintenance instructions.

## Source-review boundaries

- The base source is the supplied consolidation updated to 4 July 2025. It is not a current consolidated text.
- Amendment notes were checked against the repository's amendment register and the linked official instruments: GN R.3397 (2023), GN R.4477 and GN R.5560 (2024), GN R.6975 (effective 30 January 2026), and GN R.7532 (effective 3 July 2026), as relevant to the explained Rules.
- Rule 4's 10 December 2026 proposed amendment is identified as a consultation proposal only; it is not represented as operative law.
- Rule 6, Rule 37 and Rule 49 explanations deliberately describe GN R.6975 at the level recorded in the register and direct readers to the Gazette for the complete amended wording. The selected explanations are not an exhaustive subrule/exception audit and have not received independent professional legal review.
- The guide does not calculate deadlines, prescribe filings or strategies, or determine the applicability of a procedure to an individual case.

## Verification

- [x] JavaScript syntax and Pages checks — [run #38](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344857436) succeeded after the workflow action upgrades.
- [x] GitHub Pages deployment — [run #24](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344850531) succeeded after the run-scoped artifact-name remediation.
- [ ] Published page retrieval/visual inspection — the deployment action succeeded, but the published URL could not be retrieved through the available inspection channel; visual verification is not claimed.

## Follow-up outside this workstream

- Independent South African High Court procedural-law review of the explanatory content.
- Exhaustive reconciliation of every subrule against the latest Gazette text and relevant division-specific practice directives.


## Visual civil-procedure roadmap (18 December 2026)

- [x] Rebuilt `#court-journey` as a dedicated visual, numbered process map covering orientation/route selection, commencement, service and delivery, response and issue definition, interlocutory/case-management steps, discovery and preparation, hearing/trial, judgment/costs, and post-judgment routes.
- [x] Distinguished action and application routes at the commencement, response and hearing stages rather than presenting one universal linear path.
- [x] Added direct links at each stage to the relevant Rule index entries and, where available, the detailed plain-language Rule explanations.
- [x] Added a cross-cutting reference strip for e-Justice, delivery, filing, authentication and tariff provisions.
- [x] Added responsive visual styling, keyboard-visible link focus inherited from the site design, semantic static HTML and print-friendly behaviour. No runtime dependency or JavaScript was added.
- [x] Preserved the existing `#court-journey` anchor and navigation entry.
- [x] GitHub Actions Pages checks — run [#37](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50343776511) succeeded, including the new stage/link coverage assertions.
- [x] GitHub Pages deployment — the earlier run #22 artifact-collision failure was resolved by run-scoped artifact names; run [#24](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344850531) deployed successfully.
- [ ] Published page retrieval/visual inspection — deployment success is confirmed, but a human visual inspection of the live page is not recorded.

### Content boundary

The roadmap is a navigational model, not a mandatory sequence or complete flowchart. Interlocutory steps and post-judgment options are conditional. Rule links identify useful starting points only; actual applicability depends on the proceeding, current Rule text, legislation, court orders and division-specific practice directives.

## CI remediation — 18 December 2026

- [x] Diagnosed Pages deployment run [#22](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50343705830) from its job log and artifact inventory. The upload succeeded; deployment failed because two artifacts named `github-pages` were attached to the same run (artifact IDs 17248220643 and 17248490278). The earlier note attributing this to zero artifacts was inaccurate and is superseded by this diagnosis.
- [x] Updated `.github/workflows/deploy-pages.yml` to use a run- and attempt-scoped artifact name consistently for upload and deployment. This prevents stale artifacts from a prior attempt from colliding with the current deployment.
- [x] Audited the Lean CI failures. Run [#315](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50342850550) failed on Lean elaboration heartbeat/recursion limits in `RuleSpecificModels.lean`; subsequent Lean changes were validated by runs [#317](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50343836163) and [#318](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50343876347), both successful. No current Lean failure is indicated by the latest completed runs.
- [x] Pages deployment run [#23](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344662272) completed successfully. The run uploaded exactly one artifact, `github-pages-50344662272-1`, and the Deploy to GitHub Pages step succeeded.
- [x] Upgraded workflow actions to Node 24-compatible releases: checkout v7.0.1, configure-pages v6, upload-pages-artifact v5.0.1 and deploy-pages v5.0.1. This removes the Node 20 deprecation warnings from the former action versions.

- [x] Revalidated the upgraded workflows on the current mainline: Pages deployment run [#24](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344850531), site checks run [#38](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344857436), and Lean formalisation run [#319](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50344863147) all completed successfully.

## Twelve-Rule content and regression audit — 18 December 2026

- [x] Counted the actual Rule explanation sections in `index.html`: twelve, not eleven (Rules 4, 6, 17, 18, 19, 22, 35, 37, 39, 42, 45 and 49). Corrected the page eyebrow, workstream scope, acceptance criteria and `WEBSITE.md`.
- [x] Audited each of the twelve explanations for all six required headings, a source/version section and a dated review/coverage boundary; all twelve passed the static audit.
- [x] Strengthened Pages CI to assert the twelve required explanation anchors, their navigation links, all six headings and the review/coverage boundary. Added Rule 37 to the process-map direct-explanation link check.
- [ ] Primary-source traceability remains incomplete for some explanatory statements; source links to the supplied consolidation are not a substitute for independently checking every relevant Gazette and current text.
- [ ] Human visual inspection of the published site, keyboard-only interaction and mobile layout remain unverified. CI checks structural HTML and link presence, not rendered appearance or real assistive-technology behaviour.
- [ ] Independent South African procedural-law review remains outstanding.

