# Outstanding completion boundary — evidence and disposition

**Audit date:** 19 December 2026  
**Authority:** This document expands the eleven numbered acceptance criteria in `FORMALISATION_PROGRESS.md`. It is an evidence ledger, not a declaration that the project is complete.

## Disposition summary

| # | Acceptance criterion | Disposition | Evidence / remaining closure condition |
|---:|---|---|---|
| 1 | Form 25 primary Gazette source | **Closed** | Retrieved the official GN R.518/2009 scan and compared Form 25 on Gazette pp. 64–65 against the working transcription. Corrected the form heading from section 309C(6) to 309C(9), and the acknowledgement heading from section 309(9) to 309C(9). The source note and audit now cite the primary Gazette. |
| 2 | Page-image proofing of all 38 active forms | **Partially addressed; open** | An image pass of all 24 English Gazette viewer pages 21–44 for the 23 GN R.3397/2023 substituted forms checked titles, sequence and major structure against the working transcription; no further heading/sequence discrepancy was found in that pass. It did not complete line-by-line body/field proofreading. The 14 additional forms and Form 16B also require complete field-by-field primary-image review. Catalogue presence is not proof of transcription fidelity. |
| 3 | Exhaustive Rule/subrule semantics across 91 identifiers | **Open; structural audit added** | The typed catalogue has 91 identifiers: Rule 1 foundational, Rule 9 repealed, and 89 marked partial. Added `docs/RULE_SUBRULE_INVENTORY.md`, which enumerates all 91 identifiers, source line ranges, extracted top-level numbered paragraphs and nested letter-marker counts; CI now checks its identity set against `SOURCE_COVERAGE.md`. The inventory is a structural map, not semantic formalisation. Every subrule, proviso, exception, actor, precondition, deadline, discretion and consequence still requires source-linked modelling and legal validation. |
| 4 | Rule 68/70 tariff omissions | **Resolved as a source-integrity determination; legal text remains absent** | The controlling GN R.6753/2025 Gazette itself prints ellipses at Rule 68 item 5(d)(xi), Rule 68 item 10 and Rule 70 Section D item 4. The source search did not locate a later official correction through this audit date. The entries remain unmodelled; no amount or description is inferred. This is the prescribed outcome where no authoritative wording can be found. |
| 5 | Field-level form schemas and Rule-to-form traceability | **Partially addressed; open** | Form 16B has a 39-field catalogue. Form 25 now has a 20-field Lean catalogue, three typed application alternatives, uniqueness/count checks and a Rule 51(5) link, grounded in GN R.518/2009 pp. 64–65. These are still catalogues, not complete input-validation schemas. The other active forms, conditional requiredness, value constraints, cross-field validation and complete Rule-to-form traceability remain open. |
| 6 | Mapping of 123 historical instruments | **Partially addressed; open** | Added `docs/AMENDMENT_IMPACT_MAP.md`: all 123 instruments now have at least a Rule-level impact mapping (107 from the supplied consolidation, ten older tariff notices from AfricanLII's consolidated amendment annotations, five later Gazette overlays, plus the original promulgation). Three of those ten older notices (GN R.1577/1979, R.1996/1984 and R.210/1989) have Gazette-reproduction checks; seven still have only secondary-source Rule-impact attribution. Complete affected-subrule/form-version mapping and arbitrary historical-version selection proofs remain outstanding. |
| 7 | Local directives, division calendars and deadline conventions | **Partially addressed; open** | Added `docs/LOCAL_DIVISION_DIRECTIVES.md`, locating the official Judiciary directive index for all nine Divisions. The North West Division's 2026 Amendment 1 is now separately digested in `docs/LOCAL_DIRECTIVE_NORTH_WEST_2026.md`, with rule crosswalk, deadline catalogue and selected Lean models for PD 14, 15, 16A, 18 and 23; the complete Lean build passed in [#50409987403](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50409987403). The remaining eight Divisions, other North West directives/annexures, subsidiary seat-specific directives, local sitting/recess calendars and all rule-specific deadline effects remain open. National public-holiday declarations and selected national term/recess windows remain separate from local court calendars. |
| 8 | Predicate-level provenance, ontology consistency and semantic/negative tests | **Partially addressed; open** | Source and amendment registers, rule catalogue, selected provenance records, CI guards and selected negative regressions exist. Added `docs/LEAN_MODEL_PROVENANCE.md`, a declaration-by-declaration inventory of all 1,448 Lean declarations across seven modules, grouped by section with first-pass Rule/Gazette source crosswalks. `scripts/check-lean-provenance.py` verifies every declaration name and source line is represented. This is a complete code-declaration inventory, not yet a complete paragraph-level primary-source citation map or independent semantic audit. The cross-document audit also checks the 91-rule structural inventory and North West directive digest/model. A new cross-document CI audit does pass the 91 Rule identity comparison, 123 amendment rows, 11 boundary criteria, nine Division indexes and the Form 25 field catalogue in [#50407988859](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407988859). |
| 9 | Independent South African High Court procedural-law review | **External dependency — open** | No independent practitioner/judicial reviewer has been engaged or supplied a signed review. Added `docs/INDEPENDENT_LEGAL_REVIEW_PACK.md` with scope, materials, method, findings schema and reviewer declaration. This prepares the hand-off but is not the independent review. Automated proof and this implementation work cannot be represented as independent legal review. Closure requires an identified, suitably qualified independent reviewer and a recorded disposition of every finding. |
| 10 | Human inspection of the deployed website | **Partially addressed; human sign-off open** | Added a Chromium Playwright browser audit to Pages CI (`scripts/browser-audit.cjs`) covering desktop/mobile viewport, pointer and keyboard menu operation, focus restoration, Rule/Form search, situation finder and mobile horizontal overflow. The local browser suite passed in [#50407470389](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407470389), and the deployed Pages URL passed the post-deployment Chromium check in [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954). Added `docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md` with a manual matrix for visual, keyboard, screen-reader, contrast, zoom, cross-browser and full-link testing. This does not substitute for the actual dated human inspection, screen-reader/accessibility review or complete interactive-link audit on the deployed Pages site. |
| 11 | Dated, fully reconciled current-law release | **Open** | The supplied 4 July 2025 consolidation and later source-linked overlays are not yet a complete consolidated statement. The three Gazette tariff omissions, incomplete primary verification of seven historical amendment impacts, incomplete subrule/form semantics and unresolved local directive coverage prevent a claim of full reconciliation. A release must state the as-at date, every commencement/supersession rule, and every unresolved source gap. |

## Source determinations added in this audit

### Tariffs: the three gaps are present in the controlling amendment

GN R.6753, GG 53572, 24 October 2025, substituted the Rule 68 sheriff tariff and Rule 70 attorney tariff, effective 28 November 2025. In the English Gazette text:

- Rule 68 item 5(d)(xi) is printed as `......` (Gazette p. 137).
- Rule 68 item 10 is printed as `......` (Gazette p. 137).
- Rule 70 Section D item 4 is printed as `…` (Gazette p. 142).

These are omissions in the Gazette instrument itself, not merely extraction damage in the repository's 4 July 2025 base PDF. GN R.6753 does not restore the missing content. The repository must preserve these gaps unless an authoritative correction or later instrument supplies the text.

Primary source: [GN R.6753/2025, official Gazette PDF](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf).

### Deployed-site browser checks

A Chromium Playwright smoke suite now runs in Pages CI and checks the main interaction paths and mobile overflow. The suite is not a human accessibility audit and does not certify the deployed site visually; the manual review and dated sign-off remain outstanding. The deployed Pages URL passed the automated Chromium suite in [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954).

### Local Division directive inventory

The official Judiciary directive index for all nine Divisions is recorded in [LOCAL_DIVISION_DIRECTIVES.md](LOCAL_DIVISION_DIRECTIVES.md). The North West Division's 2026 Amendment 1 has been ingested in [LOCAL_DIRECTIVE_NORTH_WEST_2026.md](LOCAL_DIRECTIVE_NORTH_WEST_2026.md) and selected rules have Lean models. The other eight Divisions and the remaining North West directives, annexures and local calendars remain open.

### Amendment impact mapping: first complete pass

The [123-instrument impact map](AMENDMENT_IMPACT_MAP.md) now assigns every instrument a Rule-level impact. Ten older tariff instruments were mapped from AfricanLII's consolidated amendment annotations (six to Rule 68, one to Rule 70, and three to Rule 70(10)). GN R.1577/1979, R.1996/1984 and R.210/1989 now have Gazette-reproduction checks; the other seven Rule-impact attributions remain secondary-source only. Complete affected-subrule/form-version mapping and historical version-selection proofs remain open.

### Form 25: primary source verified

The official [GN R.518/2009 scan, GG 32208](https://www.gov.za/sites/default/files/gcis_document/201409/32208518rg9081.pdf) was retrieved and its Form 25 pages (Gazette pp. 64–65) were visually checked against the working transcription. The comparison exposed two errors, both corrected: the form title is under section 309C(9), not section 309C(6), and the acknowledgement is also under section 309C(9), not section 309(9). The source note now records the primary instrument and page range. This closes the Form 25 source-proof criterion; it does not close the separate full-set proofreading criterion.

### Rule 49(13): record lodging is not the former security trigger

The Rule 49(13) overlay now has a negative regression witness demonstrating that lodging the appeal record does not itself recreate the superseded automatic-security prerequisite. Rule 49(7)'s record/set-down requirements remain separately represented. The model must not invent a new time sequence for a good-cause security application where the amended text does not prescribe one. The current Rule 49(13) model passed the full Lean build and unfinished-proof/axiom guard at [CI #50405565584](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50405565584); the subsequent record/security regression is a newer commit and requires its own CI result.

Primary sources: [GN R.7532/2026](https://justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.6975/2025](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

## Completion rule

A row may be changed to **closed** only when its stated evidence exists in the repository and the relevant tests pass. Rows 9 and 10 require independent human action; the repository author cannot self-certify either. The project must not publish a “complete” or “fully current” claim while any of the above rows remains open.
