# Outstanding completion boundary — evidence and disposition

**Audit date:** 19 December 2026  
**Authority:** This document expands the eleven numbered acceptance criteria in `FORMALISATION_PROGRESS.md`. It is an evidence ledger, not a declaration that the project is complete.

## Disposition summary

| # | Acceptance criterion | Disposition | Evidence / remaining closure condition |
|---:|---|---|---|
| 1 | Form 25 primary Gazette source | **Open** | The official South African Government notices index confirms GN R.518 in GG 32208 (8 May 2009). The official R.516 PDF is a different instrument. The controlling R.518 pages 59–65 have not yet been retrieved and image-compared. The current transcription remains secondary-source-derived. |
| 2 | Page-image proofing of all 38 active forms | **Open** | Working text exists for all 38 active identifiers. The 23 GN R.3397 forms, 14 additional forms and Form 16B have not all been independently checked line-by-line against the controlling Gazette/original page images. Catalogue presence is not proof of transcription fidelity. |
| 3 | Exhaustive Rule/subrule semantics across 91 identifiers | **Open** | The typed catalogue has 91 identifiers: Rule 1 foundational, Rule 9 repealed, and 89 marked partial. The word “partial” is intentional. No assertion is made that every subrule, proviso, exception, actor, precondition, deadline, discretion and consequence has been encoded. |
| 4 | Rule 68/70 tariff omissions | **Resolved as a source-integrity determination; legal text remains absent** | The controlling GN R.6753/2025 Gazette itself prints ellipses at Rule 68 item 5(d)(xi), Rule 68 item 10 and Rule 70 Section D item 4. The source search did not locate a later official correction through this audit date. The entries remain unmodelled; no amount or description is inferred. This is the prescribed outcome where no authoritative wording can be found. |
| 5 | Field-level form schemas and Rule-to-form traceability | **Open** | Form 16B has a 39-field catalogue and uniqueness/count checks. That is not field-level validation for all 38 active forms. Conditional requiredness, value constraints, validation predicates and complete rule-to-form links remain to be built and source-checked. |
| 6 | Mapping of 123 historical instruments | **Open** | The 123-record chronology is instrument-level. Recent overlays have typed records and the amendment register identifies subjects for later instruments, but there is no verified instrument-to-every-affected-rule/subrule/form-version matrix for all 123 instruments, nor a proof of arbitrary historical-version selection across the full chronology. |
| 7 | Local directives, division calendars and deadline conventions | **Open** | National public-holiday declarations, selected national term/recess windows and numerous rule-specific deadline calculations are modelled. This does not establish exhaustive current directives for all nine Divisions and their local seats, nor a complete division-specific court-day and recess calendar. Gauteng's official directive index confirms that subsidiary and time-specific directions continue to be issued. |
| 8 | Predicate-level provenance, ontology consistency and semantic/negative tests | **Partially addressed; open** | Source and amendment registers, rule catalogue, selected provenance records, CI guards and selected negative regressions exist. A complete predicate-to-source citation map and automated ontology/source/code consistency audit covering every model predicate have not been demonstrated. |
| 9 | Independent South African High Court procedural-law review | **External dependency — open** | No independent practitioner/judicial reviewer has been engaged or supplied a signed review. Automated proof and this implementation work cannot be represented as independent legal review. Closure requires an identified, suitably qualified independent reviewer and a recorded disposition of every finding. |
| 10 | Human inspection of the deployed website | **External/manual dependency — open** | CI verifies markup, required anchors and deployment, but does not establish human visual quality, keyboard-only operability, screen-reader behaviour or mobile usability. A dated manual inspection record across desktop/mobile breakpoints and all interactive Rule/form links is still required. |
| 11 | Dated, fully reconciled current-law release | **Open** | The supplied 4 July 2025 consolidation and later source-linked overlays are not yet a complete consolidated statement. The three Gazette tariff omissions, unresolved Form 25 source, incomplete amendment mapping and incomplete subrule/form semantics prevent a claim of full reconciliation. A release must state the as-at date, every commencement/supersession rule, and every unresolved source gap. |

## Source determinations added in this audit

### Tariffs: the three gaps are present in the controlling amendment

GN R.6753, GG 53572, 24 October 2025, substituted the Rule 68 sheriff tariff and Rule 70 attorney tariff, effective 28 November 2025. In the English Gazette text:

- Rule 68 item 5(d)(xi) is printed as `......` (Gazette p. 137).
- Rule 68 item 10 is printed as `......` (Gazette p. 137).
- Rule 70 Section D item 4 is printed as `…` (Gazette p. 142).

These are omissions in the Gazette instrument itself, not merely extraction damage in the repository's 4 July 2025 base PDF. GN R.6753 does not restore the missing content. The repository must preserve these gaps unless an authoritative correction or later instrument supplies the text.

Primary source: [GN R.6753/2025, official Gazette PDF](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf).

### Form 25: locator confirmed, page proof still absent

The official [South African Government notices index](https://www.gov.za/documents/notices) lists GN R.518 dated 8 May 2009 in GG 32208. The secondary form reproduction identifies Form 25 at Gazette pages 59–65 and commencement on 15 June 2009. The official GN R.516 PDF located during the search is a distinct notice and is not evidence of the GN R.518 Form 25 page. Do not use it as a substitute.

Secondary locator: [Form 25 source/version note](https://www.sacourtrules.co.za/blank-16-1-1-1). This is a locator only, not primary page-image verification.

### Rule 49(13): record lodging is not the former security trigger

The Rule 49(13) overlay now has a negative regression witness demonstrating that lodging the appeal record does not itself recreate the superseded automatic-security prerequisite. Rule 49(7)'s record/set-down requirements remain separately represented. The model must not invent a new time sequence for a good-cause security application where the amended text does not prescribe one. The current Rule 49(13) model passed the full Lean build and unfinished-proof/axiom guard at [CI #50405565584](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50405565584); the subsequent record/security regression is a newer commit and requires its own CI result.

Primary sources: [GN R.7532/2026](https://justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.6975/2025](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

## Completion rule

A row may be changed to **closed** only when its stated evidence exists in the repository and the relevant tests pass. Rows 9 and 10 require independent human action; the repository author cannot self-certify either. The project must not publish a “complete” or “fully current” claim while any of the above rows remains open.
