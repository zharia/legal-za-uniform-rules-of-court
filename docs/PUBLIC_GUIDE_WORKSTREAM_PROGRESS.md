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

- [x] JavaScript syntax and Pages checks — [run #34](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50342409783) succeeded for the final commit.
- [x] GitHub Pages deployment — [run #20](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50342376345) succeeded for the site-content commit.
- [ ] Published page retrieval/visual inspection — the deployment action succeeded, but the published URL could not be retrieved through the available inspection channel; visual verification is not claimed.

## Follow-up outside this workstream

- Independent South African High Court procedural-law review of the explanatory content.
- Exhaustive reconciliation of every subrule against the latest Gazette text and relevant division-specific practice directives.
