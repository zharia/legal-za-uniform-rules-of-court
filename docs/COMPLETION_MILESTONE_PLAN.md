# Completion milestone plan: full Rules, Schedules and independent audit

**Baseline:** 30 December 2026  
**Scope:** all 91 canonical Rule identifiers (including lettered Rules), all Schedules and active/historical forms, the 1965–2026 amendment history, all nine High Court Divisions and applicable seats, ontology, Lean models, public guide and release evidence.

This plan separates the **initial completion work** from a later, comprehensive audit of **everything already in the repository and everything completed during the initial phase**. The audit starts only after the initial completion candidate is frozen. It is not satisfied by rerunning CI or reviewing only recent commits. All phases are subject to `docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md`: only source materials already included directly in the repository's Uniform Rules source documentation may support Rule semantics or source proof. Do not retrieve, cite or rely on outside judgments, commentary, legislation, directives or web material to fill a gap; record the gap and proceed with unaffected Rules.

## Completion principles

- Primary legal sources control; secondary consolidations are discovery aids and must be labelled.
- Publication, commencement and supersession are separate facts.
- A model's existence is not semantic completeness. Every subrule, exception, discretion, remedy, actor, trigger, proviso and cross-reference needs a disposition.
- Lean proves consequences of the encoded model, not the correctness of legal interpretation.
- Historical versions must remain distinct from current text.
- A milestone closes only on committed evidence and passing acceptance checks. Unavailable sources and unresolved legal questions remain explicit blockers.

## Quantitative milestone dashboard — 2 January 2027

### Measurement rule

A milestone percentage is the proportion of its **acceptance units fully accepted against that milestone's exit criteria**. Partial implementation does not count as a completed unit. Every percentage therefore has an explicit numerator and denominator. Supporting coverage indicators are shown separately and are never averaged into the milestone percentage. A Rule is accepted only when its source-backed clause disposition, semantic model, relevant tests, version treatment and cross-rule obligations meet the applicable exit gate. A form or amendment instrument is accepted only when every required source/schema/traceability condition is met.

| Milestone | Acceptance units | Accepted | Completion | Supporting measured coverage / outstanding work |
|---|---:|---:|---:|---|
| M0 — baseline inventory | 7 baseline deliverables | 7/7 | **100%** | 91/91 Rule IDs, 38/38 active form IDs, 123/123 amendment records, 9/9 Divisions, 16/16 main/local seats indexed; frozen baseline had 4,910 Lean declarations reconciled; current live provenance inventory is 5,041 declaration occurrences across eight modules (5,039 unique module-qualified declaration keys). Lean #1701 and Pages #3241 passed at the frozen baseline. Frozen code baseline 914bb71f101d7dbb2520f3195585f140285af9b5. |
| M1 — Rules 1–18 | 24 Rule identifiers | 0/24 | **0%** | Rules 1–18: 0/24 identifiers have met the complete M1 source, clause, test, version and integration exit gate. The Rule-by-Rule register and progress ledger record implementation coverage separately; no Rule is credited as accepted on declaration count alone. |
| M2 — Rules 19–37 | 23 Rule identifiers | 0/23 | **0%** | **Rule 19:** 58 canonical declarations; all 5 numbered subrules, 4 Rule 19(3) paragraphs and 7 State-defendant categories represented. The mediated State timing route accepts 20 counted court days, rejects 19, and accepts a court-authorised 10-day period at 10; Gregorian calendar sequence and party-specific suspension evidence are checked. Lean #1741 passed; Pages #3346–#3350 passed provenance, source-consistency and documentation checks. Primary-source/version proof and independent practitioner review remain open. **Rules 20 and 22:** deadline trigger/content negatives, month-end, cross-year, leap-day, invalid-date, holiday, per-allegation and Rule 22(4)/Rule 30 consequence branches are modelled and tested; **Rule 24:** Rules 18 and 20 particulars are now separate predicates with independent negative witnesses; party-name repetition/omission is expressly optional; four joinder modes and delivery/title alternatives are tested; Rule 24(5) now composes with Rule 30(2) application admissibility, including the independent Rule 30 gates. **Rule 27:** recall, variation and cancellation are separate post-expiry outcomes; court terms are optional but binding when imposed, with positive/negative witnesses; full source/version review remains open. **Rules 25–26:** the source-defined pleading clocks across Rules 8 and 20–26 are inventoried; Rule 41A suspension composes with the Rule 26 underlying deadline and five-day notice, and with Rule 25(1)/(4)/(5) automatic bars without importing notice-first procedure. Rule 26 operational audit is now 8/10 (80%): eight operational gates pass; two remain open — original Gazette page-image/historical-version proof and classification of Rule 28 amendment-effecting/consequential-adjustment periods against Rule 26's seasonal exclusion. Rule 28's five deadline functions now have month-end, cross-year, leap-day, public-holiday and invalid-date witnesses; the Rule 26 seasonal classification remains expressly open. Lean #1709/#1711 and Pages #3269–#3271/#3281–#3285 passed. **Rules 29–30:** Rule 29's 10-court-day trial-notice deadline and Rule 30's 10-day awareness notice, 10-day cure and 15-day application sequence have exact boundary and calendar tests. **Rules 31–32:** Rule 31 Form 2C paid-rescission forward/backward 10-court-day windows and Rule 32 15-day application/hearing and five-day affidavit cutoffs have computed date functions and calendar/invalid-date tests. **Rules 33–34A:** Rule 33 special-case signature and separate-question gates, Rule 34 offers/acceptance/performance/enforcement/costs and Rule 34A interim-payment application/order/adjustment are modelled; Rule 34's five date clocks have calendar/invalid-date tests. **Rules 35–37:** discovery, inspection, expert evidence, pre-trial conference and judicial referral/indigent assistance models are present; Rule 35/36 all 16 computed date functions now reject invalid trigger dates; Rule 37's six date functions and Rule37B's two date functions now have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests; Rule35/36 all 16 date functions have 80 calendar/invalid-date examples. Runs #1772 passed the combined Rule35–37/37B suite. Full clause, exception, source/version and independent-review acceptance remains open. **Milestone acceptance remains 0/23 (0%)** because no Rule has yet passed the complete M2 source, clause, version, cross-rule and independent-review exit gate. |
| M3 — Rules 38–54 | 23 Rule identifiers | 0/23 | **0%** | **Rule 38A:** referral prerequisites are separated from the court's discretionary referral decision; written-consent, referee-contract and no-referral branches have witnesses. **Rule 39:** trial sequence, onus changes, witness/advocate limits, record/transcript, transfer, variation and costs are modelled; exhaustive evidentiary/discretionary alternatives remain open. **Rule 40:** indigent eligibility, registrar referral, means/merits, nominated/replacement practitioner actual service, fee-free process and costs distribution are modelled; continuation/objection and fee/shortfall edge coverage remains open. **Rules 41/41A:** settlement/withdrawal/abandonment and mediation election/notice/clock suspension/outcome models exist; party/recipient configurations, amendment history and cross-rule interactions remain open. **Rules 42–54:** Rule43's two 10-day clocks, Rule46/46A's 13 Gregorian date resolvers, Rule47's 10-day security clock, Rule48's five review clocks, Rule49A/51 appeal notice clocks and all five Rule53 current-review clocks have targeted boundary tests. Lean #1773–#1778 passed the Rule43, 47–48, 49A/51, 46/46A and Rule53 tranches. Rule38, 41A and 45 positive date matrices are in #1780. Full clause, source/version, cross-rule, discretion, form and independent-review exit gates remain open. Milestone acceptance remains 0/23 (0%) until every Rule meets the complete M3 exit gate. |
| M4 — Rules 55–71 | 21 Rule identifiers | 0/21 | **0%** | Rule 65: 5/5 textual requirements, 14/14 direct examples and 3/3 theorems; Gazette/version, appointment authentication, operational registrar ledger and independent review remain open. Rule 67: 22 canonical Rule-specific declarations; 4/4 current item-status witnesses; 3/3 positive and 4/4 negative current fee examples; 2/2 arithmetic theorems; 3 source-backed tariff regimes; 30/30 direct examples. Primary page-image proof for GN R.1157/2020 (GG 43856, pp. 73–74) and GN R.3397/2023 (GG 48571, p. 59) is complete. Independent clause and practitioner review remain open; do not invent workflows absent from the admitted Rule text. Rule 68: 3/3 subrules and tariff items 1–17 inventoried; 51-entry fixed tariff catalogue; item 14 phone-charge inclusion has 2/2 direct witnesses; in forma pauperis disbursement recovery now has exact incurred/claimed bounds and 2/2 direct amount witnesses; 5(d)(xi) and 10 are source-confirmed blanks; GN R.6753/2025 overlay applied. Lean #1817 and Pages #3571 passed. Rule 68A: 12/12 clause rows represented; global section 37A(1), non-criminal and non-full-time-State-employment scope applies across appearance, transport and subsistence; 34/34 predicate witnesses (6 appearance, 14 transport, 14 subsistence), 2/2 exact clock-hour boundaries and 4/4 travel-distance arithmetic boundaries. The eight-module Lean build passed in #1824, and Pages #3597 passed the complete provenance/source/browser pipeline. Rule 69: Expanded Rule 69 model: one-practitioner default and court-authorised additional practitioners; court-directed additional-practitioner scale; Scale A/B/C per-quarter-hour maxima; trial and opposed first-day inclusive fees; unopposed minimum four quarter-hour units; subsequent opposed and six item-3 work categories rounded upward by 15-minute block; reservation-fee qualification and amount windows with endpoint-exclusive Rule 1 court-day calculation. New price records bound each claimed amount to the derived units multiplied by its selected scale maximum, and Rule 67A composition enforces the costs-order scale or default Scale A. New pricing evidence: 17/17 direct examples, 2/2 pricing/scale theorems; 3/3 rates, 3/3 at-cap examples, 3/3 over-cap rejections, 1/1 application match, 2/2 application rejections, 2/2 single-practitioner default/general-scale cases and 2/2 additional-practitioner separate-scale acceptance/rejection. Rule 69(3)–(6) remain explicit ellipses in the supplied source and are not reconstructed.  Rule 70(1)–(9) and tariff overlays have broad models, with the July 2025/November 2025 portal-upload item-presence boundary proved in #1821. Rule 68 and 68A Gazette/version, full clause-by-clause source proof, operational workflow and independent-review gates remain open. **M4 acceptance remains 0/21 (0%)**: no Rule has yet passed the complete source/version, clause, cross-rule and independent-review exit gate. |
| M5 — forms | 38 active forms | 0/38 | **0%** | 38/38 have typed field-slot inventories; 37/38 have recorded page-image comparison (97.37%); full schema, Rule traceability and workflow closure remain outstanding. |
| M6 — amendments/history | 123 amendment instruments | 0/123 | **0%** | 123/123 chronology rows indexed; exact impact/version/source disposition is not complete for every instrument. Five older tariff instruments and original Gazette 2543 proof remain gaps. |
| M7 — Divisions/local procedure | 9 Divisions | 0/9 | **0%** | 16/16 main/local seats formally enumerated, mapped to 9 Divisions and Schedule pages; Lean proves 9 main + 7 local + 9 unique Divisions and seat uniqueness. 16/16 Column D boundary summaries transcribed/page-referenced; GN 7648 para 2 trial-roll transition modelled. 9/9 Division indexes and at least one directive record per Division. Circuit-court Gazette inventory (denominator not reconciled), independent boundary proof/geospatial data, complete subsidiary/seat-specific directive archive, per-seat applicability, local calendars and operational Court Online status remain open. |
| M8 — integrated assurance | 1 whole-system acceptance gate | 0/1 | **0%** | Rule-to-Rule, Rule-to-form, source-to-predicate and public-journey reconciliation not yet accepted as a whole. |
| M9 — initial completion candidate | 1 reproducible candidate package | 0/1 | **0%** | Cannot start acceptance until M1–M8 are closed or have explicit approved limitations and all candidate checks pass. |
| A1 — independent source/version audit | 123 instruments | 0/123 | **0%** | Not started; begins after M9 candidate freeze. |
| A2 — independent audit of Rules | 91 Rule identifiers | 0/91 | **0%** | Not started; independent reviewer required. |
| A3 — proof/provenance/adversarial audit | 1 repository-wide audit gate | 0/1 | **0%** | Not started; requires deliberate defect seeding and independent inspection. |
| A4 — forms/workflow audit | 38 active forms | 0/38 | **0%** | Not started; independent source-image/schema/workflow audit required. |
| A5 — local procedure audit | 9 Divisions | 0/9 | **0%** | Not started; segregated from national Rule semantics. |
| A6 — public product/accessibility audit | 1 whole-product audit gate | 0/1 | **0%** | Automated smoke checks pass; required human accessibility and full journey audit not yet accepted. |
| A7 — practitioner review | 1 independent practitioner sign-off | 0/1 | **0%** | Not started; requires a suitably qualified independent South African High Court practitioner. |
| A8 — final release | 1 post-audit release gate | 0/1 | **0%** | Blocked until A1–A7 findings are disposed of and final sign-offs exist. |

**Interpretation:** the 0% values for M1–M7 mean no complete Rule/form/instrument/Division unit has yet satisfied its entire milestone exit gate; they do not mean no implementation exists. The measured sub-coverage above records inventory and source-image progress separately. No declaration count is used as a proxy for legal completeness. M0 is now closed; its former circuit, historical-tariff and clause-level checklist items have been reassigned to M7, M6 and M1–M5 respectively.

# Phase I — initial completion

## M0 — Baseline and exhaustive inventory

**Work:** establish a usable scope baseline for the 91 Rule identifiers, Schedules/38 active forms, amendment chronology, nine Divisions and known seats. Give each object a stable inventory row and identify the controlling working text/version, existing model, test location and material blocker. Record source gaps without allowing unrelated Gazette research to stall implementation. GN R.2171 identity and GN R.3553's separate publication/commencement dates have been reconciled; original Gazette 2543 proof and five older tariff impact proofs remain open.

**Deliverables:** [canonical completion matrix](MASTER_COMPLETION_MATRIX.md); [High Court seat register](HIGH_COURT_SEAT_REGISTER.md); [section 7 circuit-court register](CIRCUIT_COURT_REGISTER.md); [older tariff source reconciliation](OLDER_TARIFF_SOURCE_RECONCILIATION.md); source-gap register; stable Rule/form/instrument/Division inventory; baseline SHA. The matrix is the object-level index; specialist registers remain evidence records.

**Exit:** every in-scope Rule, form and amendment record has a stable identity and working-source/model/test disposition; material source/version blockers within the permitted source corpus are visible; live tree and evidence links are reconciled and a baseline SHA is frozen. Seat and circuit registers remain separate administrative inventories and are not authority for national Rule semantics. Exhaustive instrument-impact proof, circuit Gazette research and page-image audits are not M0 gates: they remain scoped work in M6/M7 and the later independent audit.

## Formalisation-first execution rule

The golden path is a complete, executable formalisation of the Rules, not an exhaustive historical fact-check before implementation. Once the minimum M0 inventory identifies the applicable working text and material uncertainties, M1–M4 modelling must proceed on clauses that can be responsibly encoded. A source gap blocks only the affected predicate/version; it does not block unrelated Rules or the rest of a Rule whose text is available. Record uncertain premises as explicit assumptions or unresolved variants, never silently as settled law. Historical Gazette reconstruction and broad local-source research continue as bounded supporting work in M6/M7 and the independent audit. M0 inventory maintenance and formalisation may therefore run concurrently after the baseline is stable.

## M1 — Foundational Rules (Rules 1–18)

The source-boundary Act-reference identity guard in scripts/check-legal-coverage.py enforces that every Act-number citation appearing in the supplied Rules transcription is represented in docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md. It checks identifier coverage only; referenced Acts remain opaque unless their text is directly included in the permitted source documentation.

Includes Rules 1, 1A, 1B and all inserted/lettered provisions. Verify operative text and amendments; formalise definitions, court days, time computation, sittings/recesses, registrar hours, issue/service, appearance, representation, notices and foundational applications. Trace definitions into downstream Rules. Add positive, negative and boundary tests.

**Exit:** clause-by-clause source map and disposition for every provision; exceptions and discretionary powers distinguished; unresolved clauses visibly block completion.

## M2 — Parties, pleadings and interlocutory procedure (Rules 19–37)

**31 December 2026 — Rules 33 and 34A semantic correction batch:** Rule 33(3) document-reference and inference powers are now modelled as optional consequences, not automatic cumulative consequences of annexing documents. Positive/negative Lean witnesses cover non-exercise, compliant exercise, missing annexures and missing trial-equivalent proof for an inference. Rule 34A(7) procedure directions are tested only when the court exercises the power following an application; Rule 34A(8) now explicitly rejects a pleaded interim-payment order. The latest validated Lean build before the current Rule 34A integration is [run #1505](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53035826059). A further Rule 34A(1), (2), (4) and (5) integration now requires the qualifying application, amount/grounds affidavit, documentary proof and independent order merits gates together. A subsequent refinement adds the express causal nexus: claimed medical costs/loss of income must arise from physical disability or death. Initial Lean runs #1510 and #1511 exposed projection/fixture defects; both were corrected and the integrated eight-module build passed in [run #1512](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53039233821). Provenance and Pages/source checks passed in [run #2951](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53039442953). Rules 33 and 34A remain Partial: full source/amendment proof, remaining discretion and procedural interactions, and independent review remain open.

Reconcile joinder, pleadings, amendments, exceptions, counterclaims, discovery, inspection, admissions, expert evidence, subpoenas and interlocutory applications. Model procedural transitions, filing/service, deadlines, discretion, sanctions and relief. Cross-link prescribed forms and test default, waiver, defective notice, late delivery and extension routes.

**Exit:** every clause and cross-reference has a source-backed disposition and executable test coverage appropriate to its legal effect.

## M3 — Trial, remedies, appeal and review (Rules 38–54)

Reconcile trial enrolment/preparation, mediation, trial conduct, evidence, judgment, execution interfaces, appeal and review. Keep historical and current versions of Rules 49–53 distinct. Resolve the Rule 54/Form 16B discrepancy against GN R.7531/2026. Test deadlines, prerequisites, discretion, judicial powers and alternative routes.

**Exit:** every provision is mapped to the correct effective text; source/form discrepancies are resolved or explicitly escalated.

## M4 — Special proceedings and costs (Rules 55–71)

Cover every remaining Rule and lettered provision, including curatorship, interpleader, interpreters/translators, authentication, archives, commissioners, writ duration, criminal subpoena interfaces and tariffs. Reconstruct Rules 68, 68A and 70 source/effective-date chains, including the five older secondary-only impact attributions and the 1985–1989 Rule 70(10) interval. Preserve printed blanks and deleted items without inventing fees.

**Exit:** each clause and operative tariff item has source evidence, date/version status, model disposition and boundary/arithmetic tests. Any irretrievable source gap is a release limitation.

## M5 — All Schedules and forms

**1 January 2027 — Form 21 Rule 46(11) chronology:** the typed event sequence covers cancellation, bid-dispute and sheriff-refusal re-auction branches, with transfer ordered after re-auction where recorded. The calendar-validity extension rejects impossible Gregorian dates, including 30 February 2026. The implementation at `7c832ec46573284b1d54c7cb7054e9cbf16018b5` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1548](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53100732147); provenance, source-consistency and Playwright browser acceptance passed in [Pages run #3192](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53101087639). Event authentication, actor provenance, full event-lifecycle coverage and the blank condition 9(a) commission formula remain open.


**1 January 2027 — Form 17/Form 26 Rule 27(1)–(2) late-extension routes:** nine declarations add separate form-specific late-extension predicates, a no-good-cause fixture and six positive/negative regressions. The route requires a court extension/abridgement grant, application after expiry, the Rule 27(1) notice/good-cause gateway and a Rule 27(2) expiry-consequence order. This is distinct from the Rule 27(3) condonation path. Implementation code commit c7f817ae93a683d70b47df5ad98398b899f410cc; Lean #1546 and Pages #3174 passed.


**1 January 2027 — Form 21 typed chronology/evidence-reference audit:** added a five-event typed record sequence for the Rule 46(11) cancellation route. The chronology checks sheriff report and purchaser notice before cancellation, re-auction after cancellation, and transfer after re-auction; a separate evidence-reference audit rejects empty record references without making them a legal precondition. Positive/negative regressions cover valid chronology, three out-of-order event cases, missing evidence reference, and separation of legal validity from audit metadata. Implementation commits d87831064f88f71303f4f8f90f435a35256bdd78 and 138064e271b1cfad4d3880b7a878d839f5eacdc1; Lean #1545 and Pages #3163 passed.


**1 January 2027 — Rule 26 bar / Rule 27 remedial integration:** eight declarations compose an existing Rule 26 automatic bar with the two distinct Rule 27 routes: late extension plus an actual expiry-consequence order, or actual Rule 27(3) condonation supported by non-compliance and good cause. Four regressions accept both valid routes and reject an application without an order and condonation without good cause. Implementation commit 88f4be7022be99174691558b20e13feb0b0b7b8b; full Lean and Pages validation pending. Rule 26 and Rule 27 remain Partial for remaining calendar, source/version, adversarial and independent-review gates.


**1 January 2027 — Form 17/Form 26 Rule 27(3) condonation bridge:** eight Lean declarations add late-reply and late-opposition routes. Both require identified non-compliance, actual court condonation and good cause; the positive fixture deliberately omits application notice to preserve the distinction between Rule 27(3) condonation and Rule 27(1) extension/abridgement. Positive/negative regressions cover Form 17 and Form 26. Implementation commit 35c0a5e21b5c2780e3ccb2245a0cae30aa13b720; validation pending. Rule 26 automatic-bar integration remains open; M5 remains Partial.


**1 January 2027 — Rule 54/Form 16B typed contact supplement:** a typed companion record now validates actual DPP name/contact details and conditional audiovisual-coordinator name/contact details, composed with the 39-field Form 16B alignment and Rule 54 link/proof predicates. Seven positive/negative checks cover missing required contact values and the authorised/non-authorised audiovisual branches. The promulgated form is unchanged; legal acceptance of a supplement or need for formal Rules Board correction remains open. Code commit `7495c75059919f356754aa102e456c937c440cb7`; validation status is tracked in `FORMALISATION_PROGRESS.md`.


**1 January 2027 — Form 17/26 typed schema tranche:** added 22 Lean declarations for typed requiredness and selected conditional fields in Forms 17 and 26. Form 17 validates actual reply dates against the Rule 43 ten-court-day resolver and preserves the no-defence route; Form 26 validates the case/party/notice-giver, taxing-master and inspection particulars, attached bill, both printed ten-day periods, attorney/recipient, signature and valid date. Positive/negative tests cover missing fields, invalid dates, wrong periods and a late reply. Final code commit `4bfa0ba23ac806721c08f0450a9e8bca4e8ee050`; the full Lean build passed in [run #1528](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053209913), and exact provenance/legal-coverage/site/browser validation passed in [Pages run #3097](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053275652). Free-text legal sufficiency and exhaustive form/Rule relationships remain open; M5 remains Partial.


**1 January 2027 — Form 21 auction-to-registration workflow batch:** added a compositional Lean record and predicate joining seven previously separate models: sale conditions, bid/sheriff safeguards, purchaser-default remedies, possession/eviction, conveyancer replacement, typed financial/occupation terms, and transfer/insurance/title safeguards. Cross-record checks align deposit percentage, guarantee period, possession state, conveyancer appointment, signature/deposit facts, insurance and title terms. Seven regressions cover the complete route, inconsistent deposit/guarantee/possession values, cancellation without reauction, transfer after reauction and conditional occupation/eviction. Code commit `b81e887b51babde5cdad1c356cbddd2bfa68d415`; the full Lean build passed in [run #1522](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051128720), and exact provenance/legal-coverage/site/browser validation passed in [Pages run #3083](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051453585). The blank condition 9(a) commission formula remains a source gap and is not inferred. Form 21 remains Partial.


**1 January 2027 — Form 17/26 integrated workflow batch:** nine Lean declarations now compose Form 17's conditional defended-reply schema with the Rule 43 service-date deadline resolver, and Form 26's sequential inspection/opposition workflow with Rule 70(3B)–(4) taxing-master notice requirements and Rule 70(3C) seasonal set-down exceptions. Regressions cover the correct Form 17 service-date deadline, rejection of an incorrect deadline, the no-defence branch, valid opposed taxation, premature unopposed taxation, unexcepted seasonal set-down and written-consent seasonal set-down. Implementation commit `ee7da9dbe43ae94ccdf0ea17332e90c17abb7b55`; full Lean validation passed in [run #1521](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050687593), and exact provenance/legal-coverage/site/browser validation passed in [Pages run #3077](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050782571). Form 17 and Form 26 remain Partial; this does not close complete schemas, extensions/condonation, source/version proof or independent review.


**1 January 2027 — Form 16B source-image batch:** completed full five-page comparison of Form 16B against GN R.7531/2026, GG 54757, pp. 242–246. The working transcription's editorial checkbox/qualifier adaptations are expressly distinguished from Gazette wording. The source audit and form matrix now record full image proof; the queue moves from 36/38 to 37/38, leaving only Second Schedule Form D. The Rule 54(8)(d)(iv)–(v) DPP/audiovisual-coordinator contact-field discrepancy remains an independent legal issue and release blocker. This is a source-evidence increment only; no Lean run is applicable or claimed.

**1 January 2027 — Forms 2, 2(A) and 17 source-image batch:** completed field-by-field comparison of Forms 2 and 2(A) against GN R.3/2016, GG 39715, pp. 31–33, and Form 17 against GN R.1318/2018, GG 42064, pp. 37–38. The source audit and form matrix now record all three as visually compared; no transcription discrepancy was identified. The Gazette redline deletion of the obsolete Supreme Court reference was preserved correctly. The queue moves from 33/38 to 36/38, leaving only Form 16B and Second Schedule Form D. This is a source-evidence increment only; schema, workflow, Rule crosswalk and overall M5 exit criteria remain Partial. No Lean run is applicable or claimed.

**1 January 2027 — Forms 26 and 27 source-image batch:** completed field-by-field comparison of Form 26 against GN R.107/2020, GG 43000, pp. 35–36, and Form 27 against pp. 36–37. The source audit and form matrix now record both as visually compared; no transcription discrepancy was identified, and p. 37 confirms commencement on 9 March 2020. The queue moves from 31/38 to 33/38, leaving five forms: First Schedule Forms 2, 2(A), 17 and 16B, and Second Schedule Form D. This is a source-evidence increment only; schema, workflow, Rule crosswalk and overall M5 exit criteria remain Partial. No Lean run is applicable or claimed.

**1 January 2027 — Forms 20A and 21A source-image batch:** completed field-by-field comparison of Form 20A against GN R.1272/2017, GG 41257, pp. 39–40, and Form 21A against pp. 40–42. The source audit and form matrix now record both as visually compared; no transcription discrepancy was identified, and p. 42 confirms commencement on 22 December 2017. The queue moves from 29/38 to 31/38, leaving seven forms: First Schedule Forms 2, 2(A), 17, 26, 27 and 16B, and Second Schedule Form D. This is a source-evidence increment only; schema, workflow, Rule crosswalk and overall M5 exit criteria remain Partial. No Lean run is applicable or claimed.

**1 January 2027 — Forms 2B and 2C source-image batch:** completed field-by-field comparison of Form 2B against GN R.61/2019, GG 42186, pp. 18–19, and Form 2C plus its prescribed affidavit against pp. 20–25. The source audit and form matrix now record both as visually compared; no transcription discrepancy was identified. The queue moves from 27/38 to 29/38, leaving nine forms: First Schedule Forms 2, 2(A), 17, 20A, 21A, 26, 27 and 16B, and Second Schedule Form D. This is a source-evidence increment only; schema, workflow, Rule crosswalk and overall M5 exit criteria remain Partial. No Lean run is applicable or claimed for this batch.

**31 December 2026 — Form 21 conditions 4–5 event tranche:** added an executable event model for bid disputes, sheriff selling mistakes, suspected bidder inability to pay, refusal/provisional acceptance, and optional re-auction. Fourteen positive/negative witnesses distinguish the sheriff's permissive powers from mandatory preconditions and reject re-auction without its triggering event, binding treatment of a sheriff's mistake, and refusal/provisional acceptance without the stated suspicion. The tranche is included in the validated eight-module Lean build [#1519](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048658734); the provenance/site validation passed in [#3071](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048951573). M5 remains Partial; the blank commission treatment in condition 9(a), fully integrated title/insurance/transfer/occupation terms and the end-to-end sale-to-transfer workflow remain open.

**31 December 2026 — Form 21 conditions 10–13 event/typed-term tranche:** added a Gregorian occupation commencement date, possession prerequisites, condition 11(a) transfer routes, condition 12 improvements-insurance demand/proof/policy/sheriff replacement logic, and condition 13 title-description/servitude/no-deficiency requirements. The insurance full-value field was refined to a typed positive amount. The final safeguards are included in the validated eight-module Lean build [#1519](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048658734), with provenance/site validation in [#3071](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048951573). The end-to-end sale-to-registration workflow and condition 9(a) commission remain open; M5 remains Partial.


**31 December 2026 batch update:** `docs/FORM_SCHEMA_COMPLETION_MATRIX.md` now records all 38 active forms individually, separating field-slot catalogue presence, existing executable constraints, and source-image proof. The field-slot inventory is present for all 38; this does not satisfy the complete-schema exit criterion. Selected conditional/procedural validation exists for Forms 2A, 8, 12, 13, 16A, 17, 20A, 21, 26 and 27, with dedicated models for Forms 16B and 25. Full field-by-field visual comparison is now recorded for 29 active forms; nine remain open (Forms 2, 2(A), 17, 20A, 21A, 26, 27, 16B and Second Schedule Form D). Form 16B has a targeted comparison and unresolved discrepancy. M5 remains Partial. **31 December 2026 cumulative batch:** source-derived document-completion predicates now cover First Schedule Forms 1, 2, 2(A), 2B, 2C, 3, 7–16, 18–21, 20A and 21A, plus Second Schedule Forms A, B, C, D, E, F, H, I and J. Existing selected predicates also cover Forms 8, 16A, 17, 26 and 27. All 38 active forms have typed field-slot inventories, but the schemas are not complete. Full field-by-field visual comparison is recorded for 29 active forms; nine remain open (Forms 2, 2(A), 17, 20A, 21A, 26, 27, 16B and Second Schedule Form D). Form 16B remains targeted only, with its Rule 54 discrepancy unresolved. Second Schedule Form D now has conditional encumbrance accounting: details are required when encumbrances exist, while an empty exception list is permitted where none exist under the form's standard wording; three positive/negative Lean theorems cover both branches. Its historical currency remains unverified; several First Schedule forms still have only limited constraints. M5 remains Partial; proceed with remaining form families and then perform integrated source/schema/Rule reconciliation. **31 December 2026 Form 21 implementation update:** the formalisation now has three distinct layers: a document-presence checklist for conditions 1–14 (19 positive/negative or conditional regressions); event workflows for cancellation/re-auction/loss recovery (8(a)–(b)), possession/eviction (8(c)) and conveyancer replacement (14) (12 workflow regressions); and a typed financial schema for purchase/deposit/municipal/association/transfer/rent/interest/guarantee terms (six regressions). Full field-by-field visual comparison against GN R.5560/2024, GG 51627, pp. 24–26 is recorded. Remaining work includes event semantics for conditions 4–5, the blank commission treatment in 9(a), fully typed title/insurance/transfer/occupation terms, exact dates/currency and an integrated sale-to-transfer workflow. The guarantee period remains source-filled and variable; no rounding rule or commission formula is invented. Form 21 remains Partial. See [FORM_SCHEMA_COMPLETION_MATRIX.md](FORM_SCHEMA_COMPLETION_MATRIX.md).


Cover every First and Second Schedule provision and all 38 active forms using only form/source materials already included directly in the repository's Uniform Rules source documentation. Compare every available form image/text within that corpus, including footnotes and layout-sensitive fields. Complete schemas (types, requiredness, conditionality, allowed values and cross-field validation), governing-Rule links and historical version selection. If the controlling form or source image is absent from the permitted corpus, record a gap; do not retrieve an outside substitute.

**Exit:** 38/38 active forms have documented primary-source comparison and complete schema/traceability disposition; any legal discrepancy has a named disposition and cannot be concealed by an inventory count.

## M6 — Amendment and historical-law reconstruction

Reconcile every chronology entry and Rule-level impact only against source instruments already included directly in the repository's Uniform Rules source documentation. Do not fetch additional Gazette copies or use secondary-source attribution to prove an operative effect. Prioritise source gaps, including older tariff instruments whose exact impact is not established by the permitted corpus. Record publication separately from commencement where documented; map supported impacts to exact subrules, paragraphs, forms and tariff items. Preserve unknown substitutions, savings, transitions and historical text as unresolved. Add source-to-model fidelity regressions only for supported claims.

**31 December 2026 batch update:** reconciled two stale impact-map source labels with primary-source evidence already recorded in the register: GN R.1546/1978 now records the Rule 70(1) “100”/“50” substitution (Gazette 6120 p. 14), and GN R.2164/1987 records the Rule 70(10) 35% uplift and 2 November 1987 commencement (Gazette 10958 p. 34). The five older tariff source gaps remain unchanged; GN R.773/R.775 1982 page-image/transcription and GN R.3553/1969 original-Gazette gaps also remain open. A further distinction is now explicit: Gazette 6120 p. 14 verifies R.1546's Rule 70(1) 100-for-50 substitution, but the separate Rule 70(11) 50%→100% uplift attribution remains secondary-consolidation evidence only pending primary-clause reconciliation. The Rule 70(10) model now splits the period: 13 September 1985–1 November 1987 remains unknown pending R.2094/1985, while 2 November 1987–9 March 1989 is represented as the verified 35% uplift excluding Section I under R.2164/1987 clauses 42 and 43(2). This is evidence-register and model refinement, not M6 closure.

**Exit:** every instrument has a source-backed impact/date disposition. No historical version is offered for dates the repository cannot substantiate.

## M7 — Division directives and local calendars

This is a separate administrative workstream, not a source authority for national Uniform Rules semantics. Do not use local Division directives, judgments, practice notes or calendars to fill or interpret a Rule. For the present Rule-by-Rule completion, record any local dependency as out-of-scope or opaque unless the relevant source is already included directly in the permitted Uniform Rules source documentation. Local-source collection remains separate and cannot block unaffected national Rule formalisation.

**Exit:** every Division and in-scope seat has an explicit current-source disposition; absence of a located source is recorded as a gap, not as proof no local direction exists.

## M8 — Integrated ontology and cross-system assurance

Reconcile actors, concepts, events, documents, remedies, deadlines and state transitions across all Rules and the forms/amendments already in the permitted source corpus. Complete Rule-to-Rule, Rule-to-form and source-to-predicate traceability. Do not use local directives or outside sources as Rule premises. Find orphaned/duplicated concepts, stale labels, contradictions and missing links. Add positive/negative cross-Rule, service, filing, deadline, discretion and version tests. Ensure public procedural journeys reflect the source model without erasing exceptions.

**Exit:** every concept/reference has a disposition; no unexplained orphan or contradictory operative model remains.

## M9 — Initial completion candidate

Bring README, public guide, source notes, technical docs, formalisation register, progress ledger and acceptance boundary into agreement. Run full Lean build, provenance/axiom/unfinished-proof guards, site checks, browser tests and consistency checks. Publish a dated candidate statement with source cut-off, verified scope, historical interval and known limitations. Freeze the candidate SHA for the independent audit.

**Exit:** M0–M8 are closed or have explicit approved limitations; all required automated checks pass; the evidence bundle is reproducible. This is an initial completion candidate, not yet the post-audit release.

# Phase II — comprehensive audit after initial work

**Entry condition:** M0–M9 have reached their exit gates and the candidate SHA is frozen. The audit examines the entire repository, including pre-existing work and every item marked Complete. Findings are recorded against the frozen SHA. Material corrections return to the relevant implementation milestone and trigger repeat audit of affected areas.

## A1 — Independent primary-source and version audit

Re-open every operative Rule, Schedule, form and amendment record. Independently reconcile text, page images, publication/commencement, supersession, savings, transition and historical version selection using only the source corpus already included directly in the repository's Uniform Rules source documentation. No outside source may be introduced during the audit.

**Pass:** no unsupported operative text/date/source claim; every conflict or unavailable source is explicit.

## A2 — Independent semantic audit of all 91 Rule identifiers

A reviewer other than the original model author compares every clause with its Lean representation. Inspect duties, permissions, discretion, exceptions, provisos, deeming provisions, remedies, sanctions, actors, recipients, triggers and cross-references. Revisit earlier work and all claimed-complete entries.

**Pass:** every clause has independent disposition; discrepancies are corrected or explicitly block completion.

## A3 — Proof, provenance and adversarial test audit

Inspect theorem statements/dependencies for vacuity, over-strong assumptions, circularity, unintended axioms, placeholders and untested branches. Reconcile every declaration to a source or labelled framework role. Run boundary, negative, holiday, recess, leap-year, service and exception tests. Seed deliberate defects to confirm tests detect them.

**Pass:** proofs are non-vacuous, provenance meets the declared standard and adversarial regressions detect seeded defects.

## A4 — Schedule, form and document-workflow audit

Independently compare active and historical forms to source images; verify schemas, conditional requirements, validation, Rule links and version transitions. Walk representative end-to-end document workflows from initiation through filing, service, response, hearing and post-order steps.

**Pass:** every form is source-proved and schema/traceability tested, or a documented exception blocks full-completion claims.

## A5 — Local procedure and calendar audit

This is outside the national Rule source-proof boundary. Do not import local directives or judgments into the Rule audit. Any separate local-procedure audit must be explicitly segregated and cannot alter Rule semantics or source-completion status.

**Pass:** no local rule is applied outside its scope or omitted where an authoritative source establishes applicability.

## A6 — Public product, accessibility and documentation audit

Inspect every public page, navigation path, Rule/form page, search, procedural journey, source link and asset. Conduct human desktop/mobile, keyboard-only, focus, screen-reader, contrast, zoom/reflow and cross-browser checks. Reconcile public explanations, README and technical documentation with the audited legal/source model.

**Pass:** critical journeys and accessibility checks pass; no stale or materially misleading content remains.

## A7 — Independent South African practitioner review

Provide the frozen evidence pack to a suitably qualified independent High Court practitioner. The reviewer is bound by the same source restriction and may use only materials already included directly in the repository's Uniform Rules source documentation. No case law, commentary, outside legislation, directives or web research may be introduced as premises or validation evidence. Record each finding, severity, affected artefact, disposition and correction evidence.

**Pass:** all findings are closed or accepted with documented reasons; any unresolved material finding blocks release. Reviewer identity/qualifications/date are recorded with consent.

## A8 — Final post-audit release

Repeat all relevant validation against the corrected audit candidate. Publish exact source cut-off, verified scope, exclusions, historical coverage and reviewer status. Produce an audit report tied to commit SHA and evidence links.

**Pass:** A1–A7 findings are disposed of; final CI, human sign-off and practitioner sign-off are recorded; release claims do not exceed evidence.

# Tracking table

| Order | Milestone | Acceptance units | Accepted | Completion | Current status |
|---:|---|---:|---:|---:|---|
| 0 | M0 | 7 | 7 | **100%** | Complete |
| 1 | M1 | 24 Rule IDs | 0 | **0%** | 0/24 Rule IDs accepted; implementation underway; full M1 exit gate unmet |
| 2 | M2 | 23 Rule IDs | 0 | **0%** | 0/23 Rule IDs accepted; Rule 19 expanded Lean #1741 and Pages #3346–#3350 passed; full M2 legal/source acceptance remains open at 0/23. |
| 3 | M3 | 23 Rule IDs | 0 | **0%** | 0/23 Rule IDs accepted; implementation work not yet accepted against M3 exit criteria |
| 4 | M4 | 21 Rule IDs | 0 | **0%** | 0/21 Rule IDs accepted; implementation work not yet accepted against M4 exit criteria |
| 5 | M5 | 38 forms | 0 | **0%** | 0/38 forms accepted; schema/image/workflow exit criteria remain open |
| 6 | M6 | 123 instruments | 0 | **0%** | 0/123 instruments accepted; primary-source impact/version proof remains open |
| 7 | M7 | 9 Divisions | 0 | **0%** | 0/9 Divisions accepted; circuit districts and per-seat applicability remain open |
| 8 | M8 | 1 integrated gate | 0 | **0%** | 0/1 integrated gate accepted; blocked by M1–M7 |
| 9 | M9 | 1 candidate | 0 | **0%** | 0/1 candidate accepted; blocked by M1–M8 |
| 10 | A1 | 123 instruments | 0 | **0%** | 0/123 instruments accepted; blocked until M9 candidate freeze |
| 11 | A2 | 91 Rule IDs | 0 | **0%** | 0/91 Rule IDs accepted; blocked until M9 candidate freeze |
| 12 | A3 | 1 repository-wide audit | 0 | **0%** | 0/1 repository-wide audit accepted; blocked until M9 candidate freeze |
| 13 | A4 | 38 forms | 0 | **0%** | 0/38 forms accepted; blocked until M9 candidate freeze |
| 14 | A5 | 9 Divisions | 0 | **0%** | 0/9 Divisions accepted; blocked until M9 candidate freeze |
| 15 | A6 | 1 whole-product audit | 0 | **0%** | 0/1 whole-product audit accepted; blocked until M9 candidate freeze |
| 16 | A7 | 1 practitioner sign-off | 0 | **0%** | 0/1 practitioner sign-off accepted; blocked until M9 candidate freeze |
| 17 | A8 | 1 release gate | 0 | **0%** | 0/1 release gate accepted; blocked until A1–A7 pass |

**Status discipline:** use Not started, In progress, Partial, Blocked (with reason), or Complete. Mark Complete only when the exit gate is evidenced by committed artefacts and passing checks. Do not use declaration counts or percentages as proxies for legal completeness.

**Existing evidence records:** this plan sequences the criteria in [OUTSTANDING_COMPLETION_BOUNDARY.md](OUTSTANDING_COMPLETION_BOUNDARY.md), per-Rule dispositions in [RULE_SEMANTIC_FORMALISATION_REGISTER.md](RULE_SEMANTIC_FORMALISATION_REGISTER.md), [AMENDMENT_IMPACT_MAP.md](AMENDMENT_IMPACT_MAP.md), [FORM_RULE_TRACEABILITY.md](FORM_RULE_TRACEABILITY.md), [LOCAL_DIVISION_DIRECTIVES.md](LOCAL_DIVISION_DIRECTIVES.md) and [DEPLOYED_SITE_HUMAN_ACCEPTANCE.md](DEPLOYED_SITE_HUMAN_ACCEPTANCE.md). Those records remain the evidence; this plan defines sequence and exit gates.


## M5 batch — Form 21 discretionary workflows — 31 December 2026

Added separate Lean event models for the Form 21 condition 8(a)–(c) and condition 14 workflows. The models preserve the distinctions between a sheriff's report, notice to the purchaser/affected parties, a creditor's application, judicial cancellation or eviction, optional re-auction and the sheriff's permissive conveyancer-replacement power. Positive/negative regressions reject missing prerequisites and prevent those discretionary steps from being encoded as automatic consequences.

This advances the M5 executable-schema/workflow subtask only. It does not close M5: one active form still lacks full page-image comparison; Form 16B retains its Rule 54 contact-field discrepancy; the full typed schemas and complete end-to-end workflows remain open; independent legal review is outstanding. The milestone remains **Partial** pending all its exit criteria.


## M5 batch — Form 21 typed financial terms — 31 December 2026

Added a typed integer-cent schema for Form 21's purchase price, deposit, municipal charges, association levies, transfer costs and conditional occupational rental, with basis-point annual delay interest and a populated guarantee-period input. Regression theorems cover the conditional fields and a valid zero municipal balance. The model preserves the source's blank guarantee period as a variable and does not invent either a rounding convention or the blank sheriff-commission formula.

This advances typed field coverage but does not close M5 or establish the correctness of user-entered amounts. Full form-image proof, remaining typed schemas/workflows and independent legal review remain exit requirements.


## M5 batch — First Schedule Form 17 Rule 43 workflow — 31 December 2026

Replaced the deadline-only constant with a conditional Form 17 notice/reply predicate. It distinguishes the applicant's notice and supporting statement from the respondent's reply duties, which apply only when the respondent intends to defend. The model checks the ten-day period, Registrar filing, Rule 6(5)(b) address, service on the applicant/attorney, admissions/denials and concise defence; it also tests the no-defence route.

The ten-day interval is not calculated from a service date, and extension/condonation and substantive defence sufficiency remain open. Form 17 still requires primary page-image proof and independent legal review. The eight-module Lean build passed in [run #1458](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022157123); Pages provenance/site checks passed in [run #2854](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022326716). M5 remains Partial.


## M5 batch — First Schedule Form 26 taxation sequence — 31 December 2026

Added an event-sequence model for the substituted Form 26: ten days to inspect the bill, followed by a separate ten-day period to oppose after inspection expires. An opposition must identify the challenged items and briefly state reasons; an unopposed bill may proceed without further notice only after both periods expire.

The model does not resolve service-date arithmetic, calendar-day/court-day treatment, weekend extensions or judicial relief. Full primary page-image proof and independent review remain outstanding. The eight-module Lean build passed in [run #1459](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022507745); Pages provenance/site checks passed in [run #2860](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022618769). M5 remains Partial.


## M5/M4 correction — Form 26 Rule 70(3B) date resolution — 31 December 2026

The Form 26 model now uses Rule 1's default court-day unit for unqualified "days" and Rule 70(3B)(b)'s express 16 December–15 January exclusion for both the inspection and opposition periods. The explicit Rule 70 year-end date set is combined with the South African court-day/public-holiday calendar. Regression examples resolve a 10 December 2026 notice to an inspection expiry of 26 January 2027 and a subsequent opposition expiry of 9 February 2027. The Form 26 crosswalk now identifies Rule 70(3B); Form 27 remains associated with Rule 41A.

This corrects the earlier milestone note that date computation was open. Court-ordered variation and condonation remain outside this model. The new Lean build is pending.


## Form 26 Rule 70(3B) date-resolver verification

The Rule 1/Rule 70(3B)(b) date resolver passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1464](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53024642083). The 10 December 2026 receipt and sequential expiry examples are kernel-checked. The final provenance, legal-coverage, site and browser rerun after line-map correction passed in [Pages run #2895](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53025085475).


## M5 — Forms 11 and 12 primary Gazette image reconciliation — 31 December 2026

The previously unavailable Gazette image for printed page 75 is now readable. Form 11 was compared across printed pp. 74–75 (PDF viewer pp. 25–26), and Form 12 across printed pp. 75–76 (PDF viewer pp. 26–27). The comparison covers every operative field and instruction in each form, including Form 11's two First Schedule parts, Second Schedule, conditional objection particulars, former-document chronology/custodian, no-other-documents statement and oath/signature; and Form 12's addressee, 15-day response, four document categories, possession/custodian particulars, compelling-order/costs warning and attorney/address block. Existing Form 11/12 Lean predicates and transcriptions agree with the rendered Gazette pages. forms/FORM_SOURCE_AUDIT.md and docs/FORM_SCHEMA_COMPLETION_MATRIX.md now record the completed proof.

This closes the Form 8, 11 and 12 primary page-image blockers; it does not certify independent practitioner review or close M5. The form matrix now has 11 of 38 active form rows without full field-by-field image proof. Form 16B's source/form discrepancy remains open.
