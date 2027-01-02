# Current execution checkpoint and binding instructions — 2 January 2027

## 2 January 2027 — Rule 69 Rule 67A scale split and provenance correction

The initial priced-charge bridge incorrectly treated Rule 67A(3)(a)'s general costs-order scale as the only scale source. Rule 67A(4)(b) separately permits the costs order to state the scale under which additional practitioner fees are allowed. The revised predicate now distinguishes single-practitioner claims (general order scale, default A) from additional-practitioner claims (the scale specifically stated for the additional practitioners). Two new direct examples accept a matching Rule 67A(4)(b) Scale B and reject a mismatch where the order allows Scale A but the claim uses Scale B.

- Final code in this refinement: `1d7e50b17244099ea7fc1e9719470f4d92c1768a`; additional-practitioner test batch `cfccc35128935716a72916b3c69f108a1b57b4d1`.
- Provenance: `2b6ac72053d962e88b0bf08355169b31e5d05bd1`; 5,048 declaration occurrences / 5,046 unique keys; Rule 69 provenance group 24/24.
- The earlier Pages #3645–#3650 failures all traced to the missing final Rule 69 theorem row in the provenance group. The entire Rule 69 group has now been rebuilt with exactly 24 rows and a single proof-boundary statement.
- Lean #1835 and Pages #3651 are the acceptance gates; both must pass before this increment is marked validated.


## 2 January 2027 — Rule 68A evidence-recipient refinement

The Rule 68A audit now separates the two evidence routes stated in the text: parking/toll proof must be produced to the Registrar or Taxing Master; short-absence subsistence documents must follow the Public Service prescribed route or satisfy the Registrar/Taxing Master. The current executable tranche covers **34/34 predicate witnesses** (6 appearance, 14 transport, 14 subsistence), plus **2/2 clock-hour** and **4/4 travel-distance arithmetic** cases. Added code commits `2f62f11afa4d7961a46c1e4303d7c7ea327a0b72`, `a89c8a0a148dc4c12d3670e80bc9f34d5eedc976`; provenance `aa4e71029b1e0e073c859ac5ceb215a373d6d871`. Lean/Pages validation for this refinement is pending.


## Latest validated integrated state — 2 January 2027

- **Current code head:** `76e453779f8cf4b00c5ead6b71b710a49c573bdd`. [Lean #1827](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53352409846) passed the full eight-module build and unfinished-proof/axiom guard, including the explicit Rule 67(b) status declaration.
- **Current documentation/provenance head:** `245bd8db494b5623e699630e409ac8c259093803`. [Pages #3622](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53352678107) passed the complete pipeline: JavaScript syntax, Rule/Schedule indexes, navigation/accessibility hooks, procedural guide, static assets, exact Lean provenance, legal-source consistency and Playwright browser acceptance.
- **Provenance:** exactly **5,034 declaration occurrences / 5,032 unique declaration keys** across eight Lean modules. Module occurrence totals: SouthAfricanUniformRules 254; ProceduralFramework 280; RuleSpecificModels 2,897; CivilActionSequenceModels 226; TrialAndRemedialModels 401; CriminalAndTariffModels 209; ScheduleFormCatalogue 644; LocalDivisionDirectiveModels 123. The two-key difference reflects repeated names within the source module and is retained as multiplicity in the inventory.
- **Rule 65:** 5/5 textual requirements; 14/14 direct examples; 3/3 theorems. Prospective residence restriction from 1 December 2020 is date-bound. Gazette/version, appointment authentication, operational registrar ledger and independent review remain open.
- **Rule 67:** 4/4 current item positions have explicit statuses; 22/22 canonical Rule-specific declarations; 3/3 positive and 4/4 negative current fee examples; 2/2 arithmetic theorems; 3 date-resolved tariff regimes; 30/30 direct examples. Gazette page-image proof is complete for GN R.1157/2020 (GG 43856, printed pp. 73–74) and GN R.3397/2023 (GG 48571, printed p. 59). Lean #1831 and new Pages validation pending. Independent clause and practitioner review remain open.
- **Rule 68:** Rule 68(1)–(3) and tariff items 1–17 inventoried; 51 fixed catalogue entries; source-confirmed blank items 5(d)(xi) and 10; current GN R.6753/2025 rates represented; item 14 includes actual telephone charges with positive and negative witnesses. In forma pauperis disbursement recovery has exact incurred/claimed bounds and positive/negative amount witnesses. Gazette/page-image, full tariff version chain, claim workflow and independent review remain open.
- **Rule 68A:** 12/12 clause rows represented; the global section 37A(1), non-criminal and non-full-time-State-employment scope applies across appearance, transport and subsistence; 28/28 predicate witnesses; 2/2 exact clock-hour boundaries; 4/4 travel-distance arithmetic boundaries. Lean #1824 and Pages #3597 passed. Gazette page-image/version proof, prescribed Public Service rate reconciliation where admitted, claim workflow and independent review remain open.
- **M0:** 7/7 baseline exit deliverables (100%). **M1–M4:** 0/24, 0/23, 0/23 and 0/21 fully accepted Rules respectively. **M5:** 0/38 accepted forms, with 37/38 page-image comparisons. **M6:** 0/123 accepted instruments. **M7:** 0/9 fully accepted Divisions, although 16/16 seats and 16/16 Column D boundary summaries are structured and indexed. **M8/M9:** 0/1 each. **A1–A8:** 0/123, 0/91, 0/1, 0/38, 0/9, 0/1, 0/1 and 0/1 respectively. The quantitative dashboard in `docs/COMPLETION_MILESTONE_PLAN.md` is authoritative for the complete acceptance criteria and outstanding detail.

## Outstanding gates — current

1. **M1–M4 semantic/source completion:** complete clause-to-predicate reconciliation across every operative subrule, paragraph, proviso, exception, discretion, remedy, actor, trigger and cross-reference; add adversarial and boundary witnesses where coverage is incomplete. The Rule 26 pleading-deadline inventory is not exhaustive.
2. **Source/version proof:** reconcile amendments, commencement, supersession and effective text using only the admitted repository source corpus. Keep unavailable external statutory dependencies opaque. Record unresolved Gazette/source gaps rather than infer their contents.
3. **M5 forms:** 37/38 active forms have recorded page-image comparison; Second Schedule Form D remains unresolved. Its authoritative body/current-use status and page-image proof are not established. The Rule 54(8)(d)(iv)–(v)/Form 16B contact-field discrepancy remains unresolved notwithstanding the completed Form 16B image comparison. Form 21 condition 9(a)'s commission formula is blank in the source and must not be invented. Full typed schemas and end-to-end Rule/form assurance remain incomplete.
4. **M6/M7 evidence:** finish permitted-corpus historical source reconciliation, the five older tariff impact proofs, remaining amendment/version mappings, circuit-district Gazette chains and administrative Division/seat/directive inventories. M0 is closed; do not reopen its baseline for work assigned to M6 or M7. Do not use local directives or external sources to support national Rule semantics.
5. **Validation:** run the consolidated Pages provenance, legal-source consistency and browser acceptance pipeline against the final documentation/code head; fix every failure and verify the exact successful commit. Lean success alone is insufficient.
6. **Independent audit and review:** after the M9 completion-candidate SHA is frozen, execute A1–A8 against the entire repository, not merely recent commits. Independent South African practitioner review and manual accessibility review require actual reviewers; they cannot be self-certified.

## Execution constraint

Continue in integrated multi-Rule batches on `main`; do not create branches or pull requests. Prioritise executable model/test work over administrative edits. A blocked source or review item must not stop unrelated Rules. Maintain the progress log, matrix, specialist evidence registers and this boundary ledger together. Never describe the repository as legally complete while the above gates remain open.

---

# Current execution checkpoint and binding instructions — 1 January 2027

## 1 January 2027 — Rules 22, 24 and 26 pleading correction batch

- **Code:** commits `68afb462dab68b678deb44f7eba71d85a2308233`, `a885c89425b2e8b702b3ea9c8a69bdba06a57a60` and `07a636d94411a93fead3108a462542bbe3b6c785` on `main`.
- **Rule 22:** conditional non-admission extent and necessary-denial-explanation requirements are modelled conditionally; the deemed-admission effect is separated from content compliance and follows the omission condition. The declaration-disposition ledger is distinguished from an assertion that every allegation must be answered.
- **Rule 24:** additional-person joinder now uses the defendant's own entitlement to take action against the plaintiff and other person(s); repeated party names/descriptions are allowed, not prohibited, because the text says they need not be repeated. The four express joinder modes remain represented.
- **Rule 26:** computed expiry feeds the other-pleading notice/bar route for selected Rule 20, Rule 22 and Rule 23 exception periods; the inclusive seasonal exclusion is applied to these underlying deadlines and the five-day notice period. The list is deliberately partial pending a whole-Rules pleading-deadline inventory.
- **Evidence:** provenance refreshed to 4,639 declarations across eight modules (`8b2bd3f588bc63ea0dfa1cc217170474db6f132a`); the Rule 20–27 audit, semantic register and master matrix updated.
- **Validation:** Lean run #1549 failed on a Rule 22 theorem projection. That proof was corrected in `07a636d94411a93fead3108a462542bbe3b6c785`; a passing build on the corrected head is not yet recorded. Do not treat this batch as validated until the full build and Pages provenance/source/browser checks pass.
- **Open:** further Rule 20–27 boundary/countermodel coverage, complete Rule 26 deadline inventory, Gazette/current-version reconciliation, Rule 30/opaque cross-reference handling and independent practitioner review. No Rule or milestone is promoted from Partial.


## 1 January 2027 — Form 17/Form 26 Rule 27(3) condonation bridge batch

Implementation commit 35c0a5e21b5c2780e3ccb2245a0cae30aa13b720 adds eight declarations. Form 17 late replies and Form 26 late opposition notices are connected to the Rule 27(3) condonation gateway. The route requires an actual court condonation, identified non-compliance and good cause; a late response is not treated as automatically cured. The positive fixture intentionally omits an application notice because Rule 27(3) does not import Rule 27(1)'s notice requirement. Negative fixtures reject condonation without good cause. This batch passed Lean #1537 and Pages #3126. The separate Rule 26 automatic-bar state is now integrated with Rule 27(2)/(3) in the later eight-declaration batch, validated in Lean #1543 and Pages #3144. Rule 27 and M5 remain Partial for their remaining term/order, source/version and independent-review work.


## 1 January 2027 — Rule 54 / Form 16B typed contact supplement batch

Commit `7495c75059919f356754aa102e456c937c440cb7` adds a separate typed companion contact record and seven positive/negative checks. It requires DPP name/contact values always and audiovisual-coordinator name/contact values when the court authorises audiovisual testimony. The Gazette Form 16B is not modified. A later proof audit corrected the negative theorem statements to assert invalidity, not validity of missing-contact records. The corrected eight-module Lean build passed in #1535 and Pages/source-consistency/browser checks passed in #3123. This does not determine whether the supplement is legally sufficient or whether formal correction is required; the Rule 54 legal discrepancy remains open.


## 1 January 2027 — Form 17 and Form 26 typed schema tranche

Commit `c5cfe5355a93302f4bf195418715e0f3e8268479` adds 22 declarations for typed Form 17 and Form 26 fields. Form 17 validates actual reply dates against the Rule 43 deadline resolver and preserves the no-defence branch; Form 26 validates required case/party/inspection/taxation particulars, bill attachment, printed periods, signature and date. Positive/negative tests cover missing fields, invalid dates, wrong periods and a late reply. The typed Form 17/26 tranche required proof refactoring after CI identified a duplicate shared-date helper and excessive evaluation of the full schema/deadline expression. The final eight-module Lean build passed in [run #1528](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053209913); exact provenance/legal-coverage/site/browser checks passed in [Pages run #3097](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053275652).


## 1 January 2027 — Form 21 auction-to-registration integration batch

Commit `b81e887b51babde5cdad1c356cbddd2bfa68d415` adds a compositional Form 21 workflow across the sale-condition, bid/sheriff, purchaser-default, possession/eviction, conveyancer-replacement, typed financial/occupation and transfer/insurance/title models. It enforces cross-record consistency and tests the valid sale, mismatched deposit/guarantee/possession data, cancellation without reauction, transfer after reauction and conditional occupation/eviction. The blank condition 9(a) commission formula remains unresolved; the completion flag does not purport to supply it. The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1522](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051128720). Exact provenance, legal-coverage, site and browser validation passed in [Pages run #3083](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051453585). Intermediate Pages run #3079 caught the missing new declaration inventory; the provenance register was reconciled and the duplicate group removed before #3083 passed.


## 1 January 2027 — Form 17/26 integrated workflow batch

Implementation commit `381ea76ca3b9ac246136bf1410cf6f8d06466983` adds nine declarations to `lean/ScheduleFormCatalogue.lean`. The Form 17 bridge ties the conditional defended-reply route to the Rule 43 ten-court-day deadline resolver and explicitly preserves the no-defence route. The Form 26 bridge composes the sequential Form 26 periods with Rule 70(3B)–(4) notice requirements and the Rule 70(3C) seasonal set-down exception. Positive/negative fixtures cover a valid opposed route, premature unopposed taxation, an unexcepted seasonal date and written consent in the seasonal period. Lean run #1520 exposed two date proofs that attempted to unfold the shared resolver; these were rewritten to reuse the already-proved Rule 43 date theorem. Pages runs #3073–#3076 exposed stale provenance and declaration-kind coverage assertions; both were corrected. The final eight-module Lean build and unfinished-proof/axiom guard passed in [run #1521](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050687593), and provenance/legal-coverage/site/browser checks passed in [Pages run #3077](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050782571). **This batch is validated; the forms and M5 remain Partial.**

Form 17 and Form 26 remain Partial. Their typed fields, date resolvers, Rule 43/Rule 70 workflow bridges and Rule 27(3) late-response condonation routes are now implemented; full field schemas, court-variation routes, exhaustive governing-Rule traceability, source/version proof and independent review remain. The Form D source/image gap and Form 16B Rule 54 discrepancy remain separate blockers.


**Latest validated Lean code head:** 180c420f234a7febeafc65631211c7649aab109b; the full eight-module build and unfinished-proof/axiom guard passed in [run #1547](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53059176110). The subsequent Form 21 calendar-validity increment is on main at 7c832ec46573284b1d54c7cb7054e9cbf16018b5; validation is running. This includes the Form 17/Rule 43 and Form 26/Rule 70 workflows, Form 17/Form 26 Rule 27(3) condonation and Rule 27(1)–(2) extension bridges, the Rule 26 automatic-bar/Rule 27 remedial bridge, and Form 21's integrated auction-to-registration workflow and expanded Rule 46(11) chronology/evidence-reference audit.

**Latest completed Pages/source-consistency check:** [run #3161 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058339989) for the preceding validated code state. Pages run #3179 on the new Form 21 chronology tranche failed only at the provenance gate because the Rule 53 declaration line was stale (L5594 recorded; actual L5576). The line map has been corrected; legal-source consistency and browser checks await a successful rerun.

**Live declaration inventory:** 4,626 declarations across eight Lean modules and 405 module/section groups, all 405 source-linked. This is traceability metadata, not proof of legal completeness.



## M5 form-source verification — 1 January 2027

Forms 2B and 2C have now received full field-by-field comparison against the English page images in GN R.61/2019, GG 42186: Form 2B, pp. 18–19; Form 2C and its prescribed supporting affidavit, pp. 20–25. The comparison found no transcription discrepancy. The source audit and form matrix record the evidence. The visual-proof queue after that first batch was **29/38 complete, 9 remaining**: First Schedule Forms 2, 2(A), 17, 20A, 21A, 26, 27 and 16B; Second Schedule Form D. This closes only the image-comparison subtask for Forms 2B/2C; their full schemas, Rule/workflow assurance and M5 exit criteria remain open. No Lean validation is claimed for this source-only batch.

## M5 form-source verification — 1 January 2027 (second batch)

Forms 20A and 21A have now received full field-by-field comparison against the English Gazette page images in GN R.1272/2017, GG 41257: Form 20A, pp. 39–40; Form 21A, pp. 40–42. The comparison found no transcription discrepancy; p. 42 also confirms the 22 December 2017 commencement. The source audit, form matrix and master matrix record the evidence. The visual-proof queue is now **31/38 complete, 7 remaining**: First Schedule Forms 2, 2(A), 17, 26 and 27; First Schedule Form 16B; and Second Schedule Form D. This closes only the image-comparison subtask for Forms 20A/21A; their full schemas, Rule/workflow assurance and M5 exit criteria remain open. No Lean validation is claimed for this source-only batch.

## M5 form-source verification — 1 January 2027 (third batch)

Forms 26 and 27 have now received full field-by-field comparison against the English Gazette page images in GN R.107/2020, GG 43000: Form 26, pp. 35–36; Form 27, pp. 36–37. The comparison found no transcription discrepancy; p. 37 confirms commencement on 9 March 2020. The source audit, form matrix and master matrix record the evidence. The visual-proof queue is now **33/38 complete, 5 remaining**: First Schedule Forms 2, 2(A), 17 and 16B; Second Schedule Form D. This closes only the image-comparison subtask for Forms 26/27; their full schemas, Rule/workflow assurance and M5 exit criteria remain open. No Lean validation is claimed for this source-only batch.

## M5 form-source verification — 1 January 2027 (fourth batch)

Forms 2, 2(A) and 17 have now received full field-by-field comparison against the English Gazette page images: GN R.3/2016, GG 39715, pp. 31–33; GN R.1318/2018, GG 42064, pp. 37–38. The comparison found no transcription discrepancy and confirmed the Gazette redline treatment of the former Supreme Court wording. The source audit, form matrix and master matrix record the evidence. The visual-proof queue is now **36/38 complete, 2 remaining**: First Schedule Form 16B and Second Schedule Form D. This closes only the image-comparison subtask for Forms 2, 2(A) and 17; their full schemas, Rule/workflow assurance and M5 exit criteria remain open. No Lean validation is claimed for this source-only batch.

## M5 form-source verification — 1 January 2027 (fifth batch)

Form 16B has now received full five-page field-by-field comparison against GN R.7531/2026, GG 54757, pp. 242–246. The complete printed front and reverse-side return-of-service sections were checked. The transcription's editorial checkbox/qualifier adaptations are explicitly distinguished from Gazette wording. The page-image proof queue is now **37/38 complete, 1 remaining**: Second Schedule Form D. Form 16B's Rule 54(8)(d)(iv)–(v) missing DPP/audiovisual-coordinator contact-field discrepancy remains a separate open legal issue; it is not treated as resolved by completing the image comparison. No Lean validation is claimed for this source-only batch.

**CI reconciliation — 1 January 2027:** Pages run [#3040](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53047757927) executed at intermediate commit `c3d7a60` after the legal-coverage assertion had advanced to 37/38 but before the Form 16B matrix row was updated to the completed page-image status. The assertion therefore observed 36 rather than 37. The Form 16B matrix row is now explicitly recorded as full field-by-field visual comparison complete, while its Rule 54 discrepancy remains open. The matrix count and CI assertions both now resolve to 37/38 complete and one remaining. The reconciled 37/38 matrix, Form 16B proof status and legal-coverage assertion passed in Pages run [#3061](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048658779), including declaration provenance, legal-source consistency and browser acceptance. Run #3040 is an intermediate failure and is superseded by #3061. Subsequent Form D URL/provenance refinements are documentation-only and do not change the 37/38 matrix or CI assertions.

## Form D source-provenance correction — 1 January 2027

The Department-linked 4 July 2025 Rules consolidation is not a body source for Second Schedule Form D. It expressly directs readers to separate form PDFs and supplies only the Form D title in the Schedule. The working text in `ADDITIONAL_FIRST_SCHEDULE_FORMS.md` is from the [SAFLII one-page Form D PDF](https://www.saflii.org/images/uniformrules/59_1959_supreme_court_2_second_schedule_form_d.pdf); its extracted text agrees with the transcription, but the PDF image endpoint is inaccessible. Earlier claims that the body was verified against a Department-hosted original Rules PDF are withdrawn. The amendment-history cross-check found no substitution annotation, but that does not establish current operational suitability. Form D remains the sole open page-image comparison and source/currency qualification; an admitted authoritative body source is still required. The page-image count remains 37/38, not 38/38.

## Current Rule 41 validation batch

- Rule 41(4) now has a typed five-court-day notice timeline using the shared Rule 1 deadline engine. Its regression set includes Christmas/New Year, insufficient notice, failure to serve all interested parties and invalid-date cases.
- The initial run #1427 failed because the service flag was a Prop-valued field and Lean could not synthesize Decidable for executable fixtures. The field was changed to Bool in commit `f57af750351f84582ef0d7eb93b98d669150bbb5`; corrected integrated run #1428 is pending.
- Rule 41 remains Partial. No completion status is promoted before the corrected run and remaining source/semantic gates are closed.

## Rules 41 and 43 — court-day timeline batch (validation pending)

- Rule 41(4): typed five-court-day settlement notice timeline; executable Bool predicate and fixtures cover holiday/year boundary, insufficient notice, all-interested-parties service and invalid date.
- Rule 43(3)(a)/(4): typed 10-court-day reply and hearing-notice timelines; tests cover exact/short periods, respondent default exception and applicant notice.
- Initial CI exposed non-decidable Prop-valued compound predicates. The predicates were converted to executable Bool checks; Rule 43 reuses the existing canonical deadline specifications. Code head for this batch: `c7b6fcf7a6d66465e5f05d114372ebef3b7d4de7`. Lean runs #1429–#1431 are pending; do not treat this batch as validated yet.

## Rule 49(1)(c) — reasons-request optionality correction (validation pending)

- Source-text review found the existing model over-constrained parties by requiring a reasons request whenever the court declared that reasons would be furnished on application. The rule regulates the time limit if a party applies; it does not compel the application.
- Corrected the predicate and theorem to make the ten-court-day limit conditional on an actual request; added date-based positive/negative fixtures for no request, day 10, day 11 and Rule 27(3) condonation.
- Code commit: `4cf3f6a3e9855ddeb88336304df5f67d487e1b67`. The first build failed because the date model preceded shared helpers; moved it after the helpers in `aa1d88698a71e2971af92878fd2f6bc9d3d11a45`. Provenance regenerated to 4,151 declarations in `3b1f33dac37f7d39b08c2fa3020701b070433103`. A second build exposed nested record syntax errors in the Rule 27 condonation fixtures; fixed with explicit field separators in `8dd56efdcef751724e61a0dc65973b29b96bb7ee`. Provenance refreshed to 4,151 declarations in `9223bf6ee9c300a32a772316ae45281d6e034d01`. Corrected Lean #1436 and Pages #2679 both passed. Rule 49 remains Partial.

## Validated integrated implementation batches

- **Rules 34–36:** positive, negative and boundary deadline/notice fixtures for offers, interim payments, discovery, medical examinations and expert evidence; see the validated runs in `FORMALISATION_PROGRESS.md`.
- **Rules 37–39:** nine positive/negative fixtures for pre-trial direction amendment, commissioner/admissibility and audiovisual-order conditions, and trial closing-reply limits; Lean run #52677864102 passed.
- **Rules 42–44:** eight positive/negative fixtures for affected-party notice and limited correction, Rule 43 variation procedure, and matrimonial-process service; Lean run #52678286417 passed.
- **Rules 47 and 58:** twelve positive/negative fixtures for security applications/registrar finality/increase conditions and interpleader stake/claimant prerequisites; Lean run #52678946564 passed.
- **Rules 53 and 57A:** thirteen Rule 53 procedure examples and nine Rule 57A application examples; Rule 57A(3)(e) particulars are now conditional on seeking discharge/variation/rescission; Lean runs #52685582263 and #52685870503 passed.
- **Rules 59–62:** eleven positive/negative fixtures for translator admission, translation routes, interpreter safeguards and hearing-bundle timing/scope; see the validated runs in `FORMALISATION_PROGRESS.md`.
- **Rules 63–66:** six original Rule 63 route/exception witnesses plus nine additional document-definition, scope and override witnesses; Rule 64/64A/65 boundaries expanded; duplicate weaker Rule 66 model removed; Lean runs #52684227033 and #52687729600 passed.
- **Rules 68A and 70:** nine positive/negative fixtures for intermediary allowances and Rule 70 notice; validated in the preceding integrated run recorded in `FORMALISATION_PROGRESS.md`.

All affected Rules remain **Partial**. No Rule is promoted to Complete by these regression batches.

## Binding execution and source constraints

- The owner has prohibited one-Rule-at-a-time execution. Work must proceed in integrated multi-Rule batches, and the next batch must begin without waiting for another instruction.
- Executable Lean models and meaningful positive/negative/boundary tests are the golden path. Documentation supports implementation; it does not replace it.
- The source corpus is restricted to material already included directly in the repository's Uniform Rules source documentation. See [UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md](UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md). Do not introduce or rely on outside judgments, commentary, legislation, directives, search results or other sources. Missing material remains an explicit source gap.
- A source gap blocks only the affected proposition/version. Continue unrelated Rules in the same batch.
- M0–M4 remain In progress; M5–M8 are Partial (substantive work exists but their exit gates remain open); M9 is Not started. A1–A8 remain Blocked until the M9 candidate is frozen. See [COMPLETION_MILESTONE_PLAN.md](COMPLETION_MILESTONE_PLAN.md).

**Next action:** continue with the next coherent multi-Rule Lean implementation batch, update its semantic/source registers, run the integrated build and configured guards, repair any failures, and record the exact validated commit. Do not stop after one Rule or one small patch.

---

# Outstanding completion boundary — evidence and disposition

**Audit date:** 1 January 2027 (live provenance inventory: 4,692 declarations across eight Lean modules and 406 module/section groups; 405 groups have explicit Rule/Gazette/document source links; all 91 Rule identifiers have at least one targeted model; exhaustive semantic completion remains open)
**Authority:** This document expands the eleven numbered acceptance criteria in `FORMALISATION_PROGRESS.md`. It is an evidence ledger, not a declaration that the project is complete.

## Rule 4 service — current clause-closure boundary (29 December 2026)\n\nThe full Rule 4(1)–(15) source transcription has been decomposed into a clause-by-clause acceptance register in [RULE4_SERVICE_COMPLETION_AUDIT.md](RULE4_SERVICE_COMPLETION_AUDIT.md). The Lean model is now clause-specific across the domestic modes, foreign-service authorisation and certificates, Rule 4(5) translation/transmission, Rule 4(6A) delivery/filing triggers, Rule 4(8) authentication exception, Rule 4(9) State-service cross-reference, Rule 4(10) judicial discretion, and the incoming foreign-request/Form J workflow in Rule 4(11)–(15). A first clause-specific Lean tranche is now committed: domestic recipient/building/return distinctions, qualitative time proximity, proof-instrument and filing-trigger structures, foreign service/proof routes, incoming request copy counts and Form J return dependencies. Its integrated Lean build passes in run #52598770484; the expanded 3,548-declaration provenance inventory is committed and its final Pages validation remains pending; the Rule remains Partial. Only the source text and inline amendment annotations already present in `Uniform-Rules-of-Court.md` are admitted; foreign-law and State-service statute contents are not imported.\n\n## Rule 5 edictal citation — current closure boundary

Rule 5 now has a clause-specific model and audit in [RULE5_EDICTAL_CITATION_AUDIT.md](RULE5_EDICTAL_CITATION_AUDIT.md). The model distinguishes instituting process from other documents; exposes the Rule 5(2) claim, grounds, jurisdiction and service-method particulars; conditions whereabouts/inquiry facts on non-personal service; models the court's manner/time order and the Form 1 publication requirements; and distinguishes the Rule 5(3) hearing request without filed papers. The first build found two theorem-proof defects; the corrected model passed the integrated Lean build in run #52600487801 and the 3,558-declaration provenance/Pages checks passed in run #52600608432. Rule 5 remains Partial. Source scope is limited to the Rule 5 text in the supplied Uniform Rules transcription; foreign-law content is not imported.

## Rule 6 applications — current closure boundary

Rule 6 has a clause-by-clause audit in [RULE6_APPLICATIONS_AUDIT.md](RULE6_APPLICATIONS_AUDIT.md) and a new Lean tranche for urgent ex parte supplements, Rule 57/Master submission, affidavit strike-out and State-period scope. The Rule 6 model and boundary-witness build passed in run #52601702788; the 3,584-declaration provenance/Pages checks passed in run #52601938223. The current integrated Rule 4 time-precision code is included in the full eight-module Lean build that passed in run #1599 on 1 January 2027; Pages/source/browser validation of the refreshed documentation remains pending. Material remaining work includes complete source-to-predicate mapping, allocation-trigger branch tests, service/deadline boundaries, deleted-subrule version handling and source/version proof. Rule 6 remains Partial. Only the supplied Rule 6 transcription and inline annotations are admitted.

## Rule 7 power of attorney — current closure boundary

Rule 7 has a clause-closure audit in [RULE7_POWER_OF_ATTORNEY_AUDIT.md](RULE7_POWER_OF_ATTORNEY_AUDIT.md). The Lean model's optional-dispute semantics, dispute consequence, postponement power, State Attorney exemption-aware appeal filing and filed-power execution conditions have been corrected; the integrated build passes. The transcription's “telegramended” phrase remains unresolved and the State Attorney Act is not imported. The 3,594-declaration provenance/Pages check passed in run #52604783062. Rule 7 remains Partial.

## Rule 8 provisional sentence — current closure boundary

Rule 8 has a clause-closure audit in [RULE8_PROVISIONAL_SENTENCE_AUDIT.md](RULE8_PROVISIONAL_SENTENCE_AUDIT.md). The integrated case now includes explicit payment-or-appearance summons instructions and typed personal/counsel/authorised-attorney appearance routes linked to the response. The Rule 8(11) seasonal ten-court-day plea clock and Rule 26 court-ordered plea route are included in the full eight-module Lean build that passed in run #1599. Duplicate legacy structures, remaining deadline/security boundary tests, complete source/version proof and independent review remain open. Rule 8 remains Partial. No content from Rule 17 or the Right of Appearance in Courts Act has been imported.

## Rule 9 repeal tombstone — current boundary

Rule 9 is recorded as repealed by GN 992 in G. 35932 with effect from 1 January 2013, exactly as stated in the supplied transcription. [RULE9_REPEAL_AUDIT.md](RULE9_REPEAL_AUDIT.md) preserves the tombstone and forbids an operative model from being inferred from the ellipsis heading. Pre-repeal text and Gazette page proof remain unresolved unless already in the repository's documented source corpus.

## Rule 10 joinder — current closure boundary

Rule 10 has a clause-level audit in [RULE10_JOINDER_AUDIT.md](RULE10_JOINDER_AUDIT.md). The former plaintiff-joinder condition was too strict; it now follows the text's “any one or more” entitlement wording. Relationship modes, judgment/absolution outcomes and joint/several cost consequences are separately represented. The integrated Lean build and provenance update remain pending. Rule 10 remains Partial.

## Rule 10 joinder — current closure boundary

Rule 10's plaintiff entitlement predicate now follows “any one or more” rather than requiring every plaintiff to sue separately; joint/joint-and-several/separate/alternative modes are typed; trial disposition can award judgment and absolution to different joined parties; and explicit joinder-cost recipient and one-paying-absolves-others conditions are modelled. The integrated Lean build passes. The exact 3,597-declaration provenance inventory is committed; Pages/provenance validation is pending. Rule 10 remains Partial.

## Rule 11 consolidation — current closure boundary

Rule 11's consolidation model has an audit in [RULE11_CONSOLIDATION_AUDIT.md](RULE11_CONSOLIDATION_AUDIT.md) and new negative/positive witnesses for notice and judicial convenience. The integrated Lean build passes; the 3,600-declaration provenance/Pages validation passed in run #52606854829. Rule 11 remains Partial pending the full adversarial test matrix, source/version proof and independent review.

## Rule 12 intervention — current closure boundary

Rule 12's existing model covers eligibility, notice to all parties, application at any stage and discretionary leave/ancillary orders. New negative witnesses cover missing notice and ineligible applicants. The integrated Lean build passes in run #52607576676; the 3,606-declaration provenance/Pages validation passed in run #52608343825. Rule 12 remains Partial pending the any-stage boundary, complete source/version proof and independent review.

## Rule 13 third-party procedure — current closure boundary

Rule 13 has a clause-level audit in [RULE13_THIRD_PARTY_PROCEDURE_AUDIT.md](RULE13_THIRD_PARTY_PROCEDURE_AUDIT.md). The model now distinguishes the third-party pleadings bundle from copies without pleadings, requires immediate issuer notification, preserves unraised-ground rights, and uses the source's generic pleading/summonses cross-reference. The integrated build and provenance validation are pending. Rule 13 remains Partial pending complete branch tests and source/version proof.

## Rule 14 entity proceedings — current closure boundary

Rule 14 has a clause-level audit in [RULE14_ENTITY_PROCEEDINGS_AUDIT.md](RULE14_ENTITY_PROCEEDINGS_AUDIT.md). The model now enforces entity-kind consistency, completed execution against entity assets and an unpaid balance before private execution, identified persons in dissolution/discontinuance continuation, and the precise Rule 21(4) cross-reference scope. The integrated build and provenance validation are pending. Rule 14 remains Partial.

## Formalisation-first execution boundary

The programme's golden path is completion of the executable formalisation. M0 is a minimum viable scope/source baseline, not a requirement to exhaustively fact-check every historical Gazette statement before Lean implementation can advance. Modelling proceeds against the available controlling working text; uncertainty is isolated to the affected predicate or version and expressed explicitly. Historical instrument reconstruction, local-circuit completeness and page-image audits remain bounded supporting tasks and later independent-audit work. They do not hold unrelated Rules hostage.

## Earlier continuation checkpoint — Rule 47

Rule 47 has been corrected so a contested-liability or 10-day non-furnishing trigger permits an on-notice application for security and a stay; it does not create an automatic application or stay. The reasonable-time default remedy is separately discretionary. Registrar direction remains the default for form, amount and manner unless court/parties direct otherwise; an increase requires beneficiary application, notice and insufficiency, and the registrar's decision is final. The duplicate Rule 47A exemption was removed from the Rule 47 model and remains separately represented. The semantic crosswalk is [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md). The inventory at that Rule 47 checkpoint was 3,011 declarations across seven modules; Lean passed in [#50528151712](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528151712), and Pages/provenance/browser validation of that 3,011-declaration inventory passed in [#50528588044](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528588044). Rule 47 remains Partial pending source-only resolution of reasonable-time/entitlement interpretation, historical source chain, costs and practitioner review.
## Latest continuation checkpoint — Rule 46

Rule 46 has been refined against GN R.5560/2024: writ property identifiers now distinguish title deed, erf/sectional unit and relevant exclusive-use area; Rule 46(3)(b) service distinguishes Rule 4 from the registrar's registered-prepaid-post alternative; the preferent-creditor reserve-price gate now models party-specific notices and the 10-day response/proof process; sale timing includes magistrate special leave, forthwith sheriff notice, CPA compliance and sale-notice content; and Form 21 conditions include the 35/25/20/15-day stages, auction-law compliance and the modification route. Purchaser default and transfer conditions were also refined. The Rule 46 crosswalk is [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md). The exact inventory is 3,008 declarations across seven modules. Lean build and unfinished-proof/axiom guard passed in [#50527002802](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527002802); Pages legal-consistency, exact 3,008-declaration provenance and Chromium browser validation passed in [#50527699400](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699400); public Rule 46 guide deployment and deployed Chromium verification passed in [#50527699363](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699363). Rule 46 remains Partial, particularly for GN R.3397 page proof, Rule46A integration, detailed distribution priority and purchaser remedies.

## Latest continuation checkpoint — Rule 45

Rule 45 was reconciled against the Department of Justice-hosted GN R.5560/2024 Gazette PDF (GG 51627, effective 27 December 2024); English pages 19–22 were visually checked. The model now distinguishes the Rule 45(7)(c) 15-day notice from the Rule 45(11)(a)(ii) 10-day notice; corrects the Rule 45(3)(ii) personal-demand trigger; separates ordinary auction from perishable sale; adds the Rule 45(8)(b) debtor-interest route and Rule 45(9) lien route; and refines costs and garnishee procedures. The clause-by-clause crosswalk is in [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md). The exact Lean inventory is 3,005 declarations across seven modules. Rule 45's full seven-module Lean build and unfinished-proof/axiom guard passed in [#50526097324](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526097324). Pages source/provenance checks, exact inventory verification and Chromium desktop/mobile browser acceptance passed in [#50526177927](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526177927). The public Rule 45 guide was also updated; Pages/browser checks passed in [#50526440923](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440923), and deployment plus deployed Chromium verification passed in [#50526440906](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440906). Rule 45 remains Partial, especially for the unchanged text, pre-2024 amendment chain, Rule 46/58 interaction and the apparent tension between immediate perishable sale and the 15-day notice in Rule 45(7)(c).

## M0 inventory baseline

The object-level baseline is now recorded in [MASTER_COMPLETION_MATRIX.md](MASTER_COMPLETION_MATRIX.md): 91 Rule identifiers, 38 active forms, 123 amendment instruments and nine Division indexes are reconciled against their specialist registers. This is an inventory milestone in progress, not a declaration of legal completion. The 16 main/local seat identities are now enumerated from GN 7648/2026. Per-seat registry/directive/calendar mapping, complete circuit-court inventory, remaining primary-source/date reconciliation and complete object-to-evidence/test mapping remain open. The circuit inventory now includes primary section 7 notices for Free State (Proclamation 35/2015), Western Cape Eastern Circuit District (Notice 62/2020) and Mpumalanga (GN 956 / Notice 1 of 2017, GG 41090); Mpumalanga's Gazette schedule is transcribed but page-image proof and later amendment/withdrawal search remain open. The stale Western Cape retrieval note has been corrected; the 21 August 2026 official PDF is retrieved and digested, while page-image proof and prior-text comparison remain outstanding.

## High Court seat jurisdiction — GN 7648/2026

The seat identity baseline is now established from GN 7648/2026, GG 54935, effective 1 July 2026, and recorded in [HIGH_COURT_SEAT_REGISTER.md](HIGH_COURT_SEAT_REGISTER.md): 9 main seats and 7 local seats across all Divisions. The notice withdraws GN 1266/2015, which had established Lephalale as a Limpopo local seat; Thohoyandou is the current local seat. The Office of the Chief Justice's general court-directory page still shows Lephalale and is stale against the later Gazette: [OCJ court directory](https://www.ocj.gov.za/about/sa-courts.html). GN 7648 paragraph 2 preserves the former treatment for already-listed, unconcluded trial matters. The five proposed Phase 2 seats are not promoted to operative local seats without their own establishing Gazette. Seat boundaries, circuits, local directives, registry operations and calendars remain open.

## Historical Gazette identity/date reconciliation

The Gazette 8405 scan reproduction resolves the former GN R.2170/R.2171 ambiguity: R.2170 is the separate Appellate Division notice; R.2171 is the Uniform Rules amendment (Rule 43(8) and Rule 70). The chronology and impact map now use R.2171. GN R.3553's notice/publication date (17 October 1969) and commencement date (1 November 1969) are distinct, not contradictory. Annotated 1965 consolidation now provisionally maps Rule 34(10), Rule 70(11), attorney tariff item 8 and notary tariff paragraph (a) to R.3553; the initial Rule 70(11) uplift and its later R.1546/1978 amendment require original-source verification. Original Gazette 2543 text proof remains open. The five older tariff notices with secondary-only impact attribution also remain open for primary Gazette verification.

## Completion sequencing

The remaining work is governed by [the Completion Milestone Plan](COMPLETION_MILESTONE_PLAN.md). Initial implementation is divided into M0–M9 and covers the entire Rules corpus (all 91 identifiers), all Schedules/forms, the amendment chain, all Divisions and seats, the ontology and release candidate. Only after M9 is frozen does the distinct A1–A8 audit begin. That audit re-examines all pre-existing and newly completed work, including independent primary-source verification, every Rule's semantics, proof/provenance/adversarial testing, every form, local procedure, the deployed product/accessibility and independent practitioner review. Existing entries below remain the current evidence/disposition; no milestone is deemed complete by this plan alone.

## Disposition summary

| # | Acceptance criterion | Disposition | Evidence / remaining closure condition |
|---:|---|---|---|
| 1 | Form 25 primary Gazette source | **Closed** | Retrieved the official GN R.518/2009 scan and compared Form 25 on Gazette pp. 64–65 against the working transcription. Corrected the form heading from section 309C(6) to 309C(9), and the acknowledgement heading from section 309(9) to 309C(9). The source note and audit now cite the primary Gazette. |
| 2 | Page-image proofing of all 38 active forms | **Partially addressed; open** | The 38 active identifiers have typed field-slot inventories; Form 25 has full primary Gazette page proofing, and Form 16B was fully compared against GN R.7531/2026, GG 54757, pp. 242–246. That comparison identified an unresolved Rule 54(8)(d)(iv)–(v) vs Form 16B field mismatch: the Rule requires audiovisual coordinator and DPP contact details, but the printed form does not expressly label those fields. The form transcription preserves the promulgated text and the discrepancy is recorded for legal interpretation. 37 active forms now have full field-by-field visual comparison recorded; one remains open: Second Schedule Form D. Selected form work does not close the 38-form audit. |
| 3 | Exhaustive Rule/subrule semantics across 91 identifiers | **Open overall; 91/91 have at least one targeted model** | The seven Lean modules now contain 3,017 declarations under an exact-count and declaration-to-source provenance guard. Rule 48's notice, stated-case facts, R100 threshold, optional submission sequence, judicial powers and further-information/costs discretion have been refined. Lean #50530831892 and Pages/provenance/browser #50531253659 passed. No Rule is represented as legally complete; historical Gazette chains, full cross-rule procedure, adversarial tests and independent practitioner review remain open. |
| 4 | Rule 68/70 tariff omissions | **Resolved as source-state determinations; no current tariff text gap remains** | GN R.1157/2020, GG 43856, item 8 expressly deleted Rule 70 Section D item 4 effective 1 December 2020; Lean records it as a deleted historical tombstone. Rule 68 items 5(d)(xi) and 10 are blank in both the 7 August 2020 substituted tariff (GN R.858/2020, GG 43592, pp. 22–25) and the 24 October 2025 substituted tariff (GN R.6753/2025, GG 53572, pp. 135–138). The controlling primary sources therefore establish that these positions contain no operative fee wording; they are not missing transcription text. Lean records the two blank positions and proves the unresolved Rule 68 source-gap list is empty. No amount or description is inferred. |
| 5 | Field-level form schemas and Rule-to-form traceability | **Partially addressed; open** | The current Lean catalogue inventories fields for all 38 active Schedule forms, with selected conditional validation models for Forms 2A, 8, 12, 13, 16A, 17, 20A, 21, 26 and 27, plus dedicated Form 16B and Form 25 models. CI enforces field inventory coverage and selected conditions. `docs/FORM_RULE_TRACEABILITY.md` crosswalks all 38 identifiers to source versions and explicit Rule references. Remaining: complete data types, conditional requiredness, allowed-value constraints, cross-field validation, and exhaustive governing-Rule relationships for every form. The 38-form inventory is not a claim that all forms have complete production validation schemas. |
| 6 | Mapping of 123 historical instruments | **Partially addressed; open** | Added `docs/AMENDMENT_IMPACT_MAP.md`: all 123 instruments now have at least a Rule-level impact mapping (107 from the supplied consolidation, ten older tariff notices from AfricanLII's consolidated amendment annotations, five later Gazette overlays, plus the original promulgation). Six older notices have Gazette-reproduction checks: GN R.1546/1978, R.1577/1979, R.1996/1984, R.210/1989, R.810/1986 and R.2164/1987. Five older tariff instruments still have only secondary-source Rule-impact attribution: GN R.639/1975, R.2527/1980, R.500/1982 and R.1077/1983 for Rule 68, and GN R.2094/1985 for Rule 70(10). Separately, the 1982 intermediate consolidation identifies R.773/1982 as inserting Rule 64A and R.775/1982 as substituting Rule 63(2)(a), Rule 68(1) and tariff 5(b)(viii), following R.500/1982's earlier substitution of tariff 5(d)(viii). Original Gazette 8088 and 8169 scans have been located but their operative pages remain unproofed. GN R.1546/1978 is no longer outstanding: its Gazette 6120, p. 14, was inspected and confirms substitution of “100” for “50” in Rule 70(1). The 1989 GN R.210 Gazette and later official GN R.591/2010 Gazette preambles independently confirm the historical notice identities/dates, but do not prove the impact of the five outstanding instruments. GN R.810/1986 has since been checked against the reproduced Gazette text: it substitutes 0.30 with 0.35 in Rule 68 tariff item 3(a). Complete affected-subrule/form-version mapping and arbitrary historical-version selection proofs remain outstanding. |
| 7 | Local directives, division calendars and deadline conventions | **Partially addressed; open** | Source-backed digests and selected models now cover Eastern Cape, Free State, Gauteng, KwaZulu-Natal, Limpopo, Mpumalanga, Northern Cape and North West. The Free State/Limpopo NCA Rule 31(5) routing, Gauteng 2024 Court Online/2025 mandatory mediation, and subsidiary Gauteng directive records have been added; the NW 2024 base and 2026 amendment are separately recorded. The Western Cape 21 August 2026 replacement/additions PDF has now been retrieved from the official Judiciary site and digested in docs/LOCAL_DIRECTIVE_DIGEST_2025_2026.md; full page-image proof, comparison against prior consolidated directions and formal models remain open. Gauteng's 2026 subsidiary directions, page-image proof and prior-text comparison for the ingested Western Cape replacement directions, complete Northern Cape page-image transcription, complete North West base/annexures, remaining Division directives, seat-specific directions, circuit-district Gazette chains and local sitting/recess calendars remain open. In particular, Mpumalanga's GN 956/2017 section 7 circuit-district notice is now primary-source verified; *Mhlongo* invalidated only its clause 1.5 jurisdictional ouster before 1 May 2019, not the whole notice. Its schedule page-image proof, subsequent section 7 amendment/withdrawal search and current circuit calendar remain open. The circuit register now distinguishes Palm Ridge's documented historical/current circuit operation from its still-unverified section 7 Gazette district chain; the 2012 Ministerial opening statement, 2022 rationalisation report and current criminal sittings do not themselves prove a current district boundary; GN 617/2012 and GN 615/2012 are magistrates' and regional-division notices, not the High Court circuit instrument. KwaZulu-Natal's GN 2020/2020 regional-division civil-court venues are expressly excluded from the High Court circuit inventory. See `docs/CIRCUIT_COURT_REGISTER.md`; no complete circuit inventory is claimed. Existing digests are selected extracts, not exhaustive manuals. |
| 8 | Predicate-level provenance, ontology consistency and semantic/negative tests | **Partially addressed; open** | The exact declaration inventory is 3,016 across seven modules; duplicate declaration-name line references were reconciled by occurrence order, Rule 48 provenance expanded to 13 declarations, and the exact-count guard updated. Lean #50530831892 and Pages/provenance/browser #50531253659 passed. This is targeted reconciliation, not exhaustive semantic coverage. Historical source chains, full cross-rule and exception mapping, adversarial tests and independent review remain open. |
| 9 | Independent South African High Court procedural-law review | **External dependency — open** | No independent practitioner/judicial reviewer has been engaged or supplied a signed review. Added `docs/INDEPENDENT_LEGAL_REVIEW_PACK.md` with scope, materials, method, findings schema and reviewer declaration. This prepares the hand-off but is not the independent review. Automated proof and this implementation work cannot be represented as independent legal review. Closure requires an identified, suitably qualified independent reviewer and a recorded disposition of every finding. |
| 10 | Human inspection of the deployed website | **Partially addressed; human sign-off open** | Added a Chromium Playwright browser audit to Pages CI (`scripts/browser-audit.cjs`) covering desktop/mobile viewport, pointer and keyboard menu operation, focus restoration, Rule/Form search, situation finder and mobile horizontal overflow. The local browser suite passed in [#50410744584](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50410744584), and the deployed Pages URL passed the post-deployment Chromium check in [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954). Added `docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md` with a manual matrix for visual, keyboard, screen-reader, contrast, zoom, cross-browser and full-link testing. This does not substitute for the actual dated human inspection, screen-reader/accessibility review or complete interactive-link audit on the deployed Pages site. |
| 11 | Dated, fully reconciled current-law release | **Open** | The supplied 4 July 2025 consolidation and later source-linked overlays are not yet a complete consolidated statement. The unverified 1985–1989 Rule 70(10) rate interval (GN R.2094/1985), incomplete primary verification of five historical tariff-related amendment impacts, incomplete subrule/form semantics and unresolved local directive coverage prevent a claim of full reconciliation. A release must state the as-at date, every commencement/supersession rule, and every unresolved source gap. |

## Rule 2 — current substituted text and semantic model

GN R.1343/2019, GG 42773, substituted Rule 2. The 22 November 2019 commencement date is stated in the consolidated amendment annotation; the official Department of Justice Gazette PDF was checked against the consolidated text for Rule 2(1)–(5), Gazette pp. 30–31. The date was not independently located in the retrieved Gazette PDF text. `lean/RuleSpecificModels.lean` now contains `Rule2CourtSittings`, its validity predicate and theorems for cumulative notice requirements, opposite-direction term-boundary adjustment, recess judicial availability, and the threshold conditions for the Judge President's time/place powers.

The model preserves the distinction between mandatory duties and discretionary powers. It does not independently calculate court days; that remains dependent on Rule 1 and the public-holiday calendar. GN R.235/1966 and the full pre-2019 amendment history have not yet been source-reconciled. Rule 2 is a focused, source-backed partial milestone, not a closed Rule.

Primary source: [GN R.1343/2019, official Department of Justice Gazette PDF, GG 42773, pp. 30–31](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf).

## Source determinations added in this audit

### Tariffs: all three previously identified ellipses are source-classified

GN R.6753, GG 53572, 24 October 2025, substituted the Rule 68 sheriff tariff and Rule 70 attorney tariff, effective 28 November 2025. In the English Gazette text:

- Rule 68 item 5(d)(xi) is printed as `......` (Gazette p. 137).
- Rule 68 item 10 is printed as `......` (Gazette p. 137).
- Rule 70 Section D item 4 is printed as `…` (Gazette p. 142), but this is not an unresolved tariff omission: GN R.1157/2020, GG 43856, item 8, expressly deleted it effective 1 December 2020.

All three positions are now source-classified: the two Rule 68 entries are blank in both 2020 and 2025 substituted tariffs, and Rule 70 D4 was expressly deleted by GN R.1157/2020. The repository preserves the published blanks/deletion without inventing fee text. No current tariff wording or amount is missing at those positions.

Primary source: [GN R.6753/2025, official Gazette PDF](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf).

### Deployed-site browser checks

A Chromium Playwright smoke suite now runs in Pages CI and checks the main interaction paths and mobile overflow. The suite is not a human accessibility audit and does not certify the deployed site visually; the manual review and dated sign-off remain outstanding. The deployed Pages URL passed the automated Chromium suite in [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954).

### Local Division directive inventory

The official Judiciary directive index for all nine Divisions is recorded in [LOCAL_DIVISION_DIRECTIVES.md](LOCAL_DIVISION_DIRECTIVES.md). The North West Division's 2026 Amendment 1 has been digested in [LOCAL_DIRECTIVE_NORTH_WEST_2026.md](LOCAL_DIRECTIVE_NORTH_WEST_2026.md). The 2025–2026 Eastern Cape, Mpumalanga, KwaZulu-Natal and Northern Cape directives now have page-referenced digests and selected Lean models in [LOCAL_DIRECTIVE_DIGEST_2025_2026.md](LOCAL_DIRECTIVE_DIGEST_2025_2026.md). The full Free State, Limpopo and Western Cape directive sets; Gauteng subsidiary directions; full Northern Cape image transcription; remaining North West directions/annexures; seat-specific directions and all local calendars remain open.

### Amendment impact mapping: first complete pass

The [123-instrument impact map](AMENDMENT_IMPACT_MAP.md) now assigns every instrument a Rule-level impact. Ten older tariff instruments were mapped from AfricanLII's consolidated amendment annotations (six to Rule 68, one to Rule 70, and three to Rule 70(10)). GN R.1546/1978, R.1577/1979, R.1996/1984 and R.210/1989 now have Gazette-reproduction checks; five Rule-impact attributions remain secondary-source only. Complete affected-subrule/form-version mapping and historical version-selection proofs remain open.

### Form 25: primary source verified

The official [GN R.518/2009 scan, GG 32208](https://www.gov.za/sites/default/files/gcis_document/201409/32208518rg9081.pdf) was retrieved and its Form 25 pages (Gazette pp. 64–65) were visually checked against the working transcription. The comparison exposed two errors, both corrected: the form title is under section 309C(9), not section 309C(6), and the acknowledgement is also under section 309C(9), not section 309(9). The source note now records the primary instrument and page range. This closes the Form 25 source-proof criterion; it does not close the separate full-set proofreading criterion.

### Rule 49(13): record lodging is not the former security trigger

The Rule 49(13) overlay now has a negative regression witness demonstrating that lodging the appeal record does not itself recreate the superseded automatic-security prerequisite. Rule 49(7)'s record/set-down requirements remain separately represented. The model must not invent a new time sequence for a good-cause security application where the amended text does not prescribe one. The Rule 49(13) model and subsequent record/security regression passed the full Lean build and unfinished-proof/axiom guard in [CI #50409987403](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50409987403).

Primary sources: [GN R.7532/2026](https://justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.6975/2025](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

## Completion rule

A row may be changed to **closed** only when its stated evidence exists in the repository and the relevant tests pass. Rows 9 and 10 require independent human action; the repository author cannot self-certify either. The project must not publish a “complete” or “fully current” claim while any of the above rows remains open.

## Verification checkpoint — 19 December 2026

This checkpoint records the latest independently retrievable CI evidence; it does not change the disposition of any criterion whose closure requires substantive source work or human action.

- **Pages/source consistency and automated browser smoke suite:** run [#50465398028](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465398028), job `validate-site`, completed successfully. The run passed JavaScript syntax, Rule/Schedule index, navigation/anchor/accessibility-hook, public-guide coverage, static-asset/control, legal-source/coverage consistency and Chromium browser-smoke steps.
- **Lean formalisation:** the latest identified full build and unfinished-proof/axiom guard, run [#50433485885](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50433485885), completed successfully. Its job passed toolchain installation, Lake dependency resolution, the unfinished-proof guard and `lake build`.
- The later commit `f10607dbf6e64b5bb0cc8e4f3a538a27371fc647` changes the Western Cape directive inventory evidence only; no Lean source changed in that commit. The Lean result is therefore the latest available code-build evidence, not a claim that a new Lean build ran on that documentation-only commit.
- These automated results do not close criterion 9 (independent practitioner review), criterion 10 (dated human visual/accessibility inspection), criterion 2 (proofing of all 38 forms), criterion 3 (exhaustive 91-Rule semantics), or criterion 11 (fully reconciled current-law release).
- The Western Cape 21 August 2026 replacement/additions instrument is listed by the official Judiciary index and its 5 October 2026 commencement is corroborated by the cited 1 December 2026 judgment. The official linked PDF has not been retrieved and page-proofed. A secondary reproduction was located but is not treated as controlling text; no legal predicates or current consolidated wording are derived from it.

The evidence above is a verification checkpoint only. The project remains **active and incomplete**; no release or legal-completeness claim is authorised by these checks.

## Primary-source link identity defect — GN R.7531/R.7532 (19 December 2026)

A targeted audit found that several High Court source references had been cross-wired to the separate Magistrates' Courts GN R.7530 PDF. This was a substantive provenance defect, not merely a broken hyperlink: it could direct a reader to the wrong amending instrument.

- GN R.7531/2026 (Rule 54 and Form 16B) is now linked to the official High Court Gazette PDF: [GG 54757, GN R.7531](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf). The PDF identifies R.7531 at Gazette p. 236 and contains the substituted Rule 54 and Form 16B at pp. 238–246.
- GN R.7532/2026 (Rule 49(13)) is now linked to its distinct official High Court Gazette PDF: [GG 54757, GN R.7532](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf). The PDF identifies R.7532 at p. 260, contains the Rule 49(13) amendment at p. 262 and states commencement on 3 July 2026.
- Corrected references in `AMENDMENT_REGISTER.md`, `docs/CURRENT_RULE_SOURCE_BASELINE.md`, `forms/FORM_16B_CRIMINAL_SUBPOENA.md` and `docs/LEAN_MODEL_PROVENANCE.md`.
- Added a source-identity assertion to `scripts/check-legal-coverage.py` so the four source-bearing records must use the distinct High Court PDFs and cannot point to the Magistrates' Courts R.7530 PDF.
- The first run of the new guard failed because the provenance correction had not yet reached the commit being tested. The correction was then committed; rerun [#50465622167](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465622167) is queued and its final result remains to be recorded.

This source-link defect is corrected in the current files. The regression guard's successful CI result is pending; no broader legal-coverage criterion is closed by this correction.

## Verification close-out — 19 December 2026, morning SAST

The High Court Gazette source-identity regression guard is now green in Pages run [#50465622167](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465622167). All 11 workflow steps completed successfully, including the corrected legal-source/coverage consistency check and the Chromium browser acceptance smoke tests. This supersedes the earlier queued/in-progress note above.

The source-identity guard now passes against the current four source-bearing records. The previous failure was a transient commit-order mismatch: the run tested the commit before the final provenance URL correction. The follow-up run passed after the correction and guard refinement.

This closes the regression-check item for the R.7531/R.7532 URL crosswire. It does not close primary Gazette page-image proofing of unrelated source records, exhaustive Rule/form formalisation, or the human review dependencies.


## Further official-index delta — 19 December 2026

A fresh web retrieval of the official Judiciary indexes confirms that the directive inventory still has a live currency boundary:

- The Western Cape official Division index continues to list the 21 August 2026 Judge President replacement/additions instrument. The official page is discoverable, but its linked attachment is not exposed in the retrievable page text in this pass. The secondary reproduction located by search is not adopted as primary evidence; its apparent operative content remains quarantined.
- The Gauteng all-pages index lists 2026 material beyond the previously noted 10 September Judge President notice, including the 12 October SIC roll direction, 28 October unopposed-motion direction and 16 November recirculation of the 6 October 2025 arbitration-dispute directive. These are not automatically permanent amendments to the consolidated practice directive; each must be classified by subject, duration, issuing authority and supersession.
- The same Judiciary all-pages index records a 13 November 2026 Mpumalanga Civil Trial Allocation Roll for 23 November 2026. This is a date-specific roll notice, not a general amendment to the Division's practice directions. It must be retained as historical roll/calendar evidence if local calendar reconstruction is in scope, not treated as a current procedural rule.
- The official index results are discovery evidence only. No text from a search snippet or secondary reproduction has been converted into an operative Lean predicate.

The official index retrievals are linked in the research record: [Western Cape](https://www.judiciary.org.za/index.php/judiciary/directives/high-court-of-south-africa/western-cape-division-of-the-high-court), [Gauteng all pages](https://www.judiciary.org.za/index.php/judiciary/directives/high-court-of-south-africa/gauteng-division-of-the-high-court?showall=1), and [Judiciary directive index](https://www.judiciary.org.za/index.php/news-category/73-directives).

## Rule 1B(3)(a)/(c) semantic separation — 19 December 2026

A further source-level review of GN R.6975/2025, GG 53897, p. 25, identified that the model had conflated two distinct provisions: subrule (3)(a)'s matter-scoped agreement to receive documents from other registered users, and subrule (3)(c)'s separate authority for the registrar or court to send documents to a registered user through the system. The model now keeps the party/on-record condition on receipt from another registered user and does not incorrectly impose that same condition on the separate registrar-transmission predicate. The existing registered-user deemed-service predicate remains distinct.

- Lean build and unfinished-proof guard passed after the code change: [#50467509225](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50467509225).
- The first Pages provenance check after this change detected stale declaration line locations caused by the added theorem. The inventory and declaration-count guard were subsequently regenerated; the current exact inventory is 1,799 declarations.
- A new Pages run on the corrected provenance state is required before this source/provenance refinement can be marked fully green.

The first corrected provenance rerun exposed that the appended Rule 6(5)(f) deadline group occurs after the other RuleSpecificModels groups in the declaration inventory. Its 22 line references have now also been refreshed against the source module (commit 92fe3a6caff56b427fd5566d173446420ebec62b). This was an inventory-location defect only; the Lean source itself compiled successfully.

### 19 December 2026 — refined historical tariff amendment chain (secondary consolidation, not Gazette proof)

A fresh check of the AfricanLII current-law history and dated 23 April 1982 intermediate consolidation refines the affected-provision attribution for the historical tariff chain. The five older tariff notices still needing primary impact proof are R.639, R.2527, R.500, R.1077 and R.2094. The dated intermediate consolidation separately records the following 1982 sequence:

- GN R.639/1975 amended Rule 68 (alongside the later notices in the chain).
- GN R.2527/1980 substituted Rule 68.
- GN R.500/1982 substituted Rule 63(2)(a), Rule 68(1) and tariff paragraph 5(d)(viii).
- GN R.773/1982 inserted Rule 64A.
- GN R.775/1982 substituted Rule 63(2)(a), Rule 68(1) and tariff paragraph 5(b)(viii).
- GN R.1077/1983 substituted Rule 68.

For Rule 70(10), GN R.2094/1985 remains the identified historical amendment instrument requiring primary-source inspection. The same consolidated history records GN R.810/1986 and GN R.2164/1987 in the subsequent Rule 68 / Rule 70(10) chain. The 2010 official Gazette recital independently confirms the notice identities and Gazette numbers, but a recital is not proof of the operative amendment text.

This improves the affected-Rule attribution, but **does not close primary-source verification**: the amendment schedule, exact tariff item wording, commencement clauses, and any interaction with intervening tariff substitutions still require the Gazette itself or a verified Gazette reproduction and page-image comparison. The AfricanLII history is used here as a discovery/indexing source only, not as the source of law. In particular, no historical tariff amount, percentage, or operative text has been inferred from the amendment-history list.

Sources: [AfricanLII current-law history for GN R.48/1965](https://africanlii.org/en/akn/za/act/gn/1965/r48/eng@2026-07-03); [23 April 1982 annotated consolidation](https://media.lawlibrary.org.za/media/legislation/301974/source_file/40beefe6fa41b37c/1965-r48.pdf#page=104); [original GG 8169 scan](https://www.lac.org.na/laws/GGsa/rsagg8169.pdf), with index at p. 22 and notices at p. 6. The consolidated history is a discovery source, not Gazette proof; inspect original Gazette 8088/8169 page images before certifying.


### 19 December 2026 — additional Rule models through Rule 67A

Rules 1A, 30A, 49–52, 55–58, 59–61 and 63–67A now have additional Lean semantic models and provenance entries. These are targeted partial models, not declarations of complete Rule coverage. In particular, appeal procedure edge cases, curatorship safeguards, full authentication proof routes, complete costs/tariff treatment and historical amendment chains remain outstanding. The current Lean declaration inventory is 2,277 declarations; this count is an inventory metric, not a measure of legal completeness.


### 19 December 2026 — Rule 71 and inventory reconciliation

Rule 71 now has a small formal model for the repeal scope and appended-Schedule saving. The declaration inventory has increased to 2,280 across seven Lean modules. This is not evidence that all 91 Rule identifiers are semantically complete: multiple Rules remain partial, and the amendment/source verification and independent legal review workstreams remain open.


### 19 December 2026 — Rules 1B and 68

Rule 1B now has a broader semantic model covering user obligations, document formats, links, hard-copy retention, exhibits, existing proceedings, filing/outage routes, rejection, service, service-desk functions and electronic adjudication. Rule 68 now models in-forma-pauperis service fees, least-cost execution method, fee disputes and taxation requests. Both remain partial; operational details and the complete sheriff tariff are not yet formally verified. The seven-module declaration inventory is 2,319.


### Rule 1B e-Justice formalisation expanded — 19 December 2026

The Rule 1B model now explicitly covers the six application domains in subrule (1); registered-user email/contact/24-hour update and legibility duties; receipt restrictions; PDF and non-PDF exhibit handling; hyperlink constraints; hard-copy scanning/retention; file-size segmentation and image resolution; electronic exhibit records; transition of pre-operational cases; Rule 3 closing-time treatment; conventional fallback during outages and Rule 27 relief; notification time; registrar rejection/48-hour notice/one-day resubmission; registered-user service versus conventional service; system adjudication; and the service desk's enumerated assistance duties.

The text is checked against GN R.6975/2025, GG 53897, 24 December 2025, pp. 22–29 (Rules 1A and 1B), effective 30 January 2026. Remaining work is operational: map each court/division's actual activation date and system limits, verify all exceptions against deployment instructions, and add exhaustive positive/negative witnesses. The model must not treat a court as operational merely because the Gazette rule exists.


### Rules 49–53 current appellate and review record overlay — 19 December 2026

GN R.6975/2025, GG 53897, effective 30 January 2026, is now modelled alongside the pre-2026 pathways. The new current models distinguish e-Justice and conventional record routes, current leave/notice and set-down requirements, cross-appeal and lapse treatment, criminal appeal notice and address duties, magistrates' appeal record responsibility, SCA record transmission, and Rule 53 review record dispatch/access.

The pre-2026 models remain explicitly version-labelled rather than being silently overwritten. Remaining work is to model every transitional/late-filing route, judicial extension, record-omission exception, incarcerated litigant edge case, and the live system/deployment conditions. The current 2026 overlay has a passing Lean build; it is not yet an independently practitioner-validated statement of every appeal scenario.


### 19 December 2026 — current appellate amendments (GN R.6975/2025 and GN R.7532/2026)

Rules 49–52 now have explicitly versioned pre-2026 baseline models and a separate operative 2026 layer reflecting the 30 January 2026 e-Justice/appeal amendments. Rule 49(13) reflects the 3 July 2026 security-for-costs change. Rule 53 now has a current record-service/access model. These models cover important current routes but do not complete every appeal/review exception, discretion, condonation pathway or cross-rule interaction. The declaration inventory is now 2,356.


### 19 December 2026 — additional core procedural and tariff Rules

Added targeted models for Rules 3A, 7, 16, 16A, 19, 47A, 68A and 69; Rule 68A incorporates the GN R.6230/2025 fee and allowance structure. The semantic register now describes the concrete model scope for previously generic entries including Rules 1, 4A, 6, 35, 37A, 37B, 38A, 39, 41A, 54, 67 and 70. These remain partial and require full paragraph-level, exception and primary-source review. Seven-module Lean inventory: 2,412 declarations.


### 19 December 2026 — Rules 38A, 39 and 40 procedural depth

Rule 38A now models the written party-consent/referee particulars and referral application. Rule 39 now models trial default, liquidated-demand evidence exception, plaintiff absence, split onus, record/transcript access and transfer. Rule 40 now includes opponent on-notice dismissal/debarment remedies and priority distribution of awarded costs. These remain partial models; the full Rule 39 trial sequence and every exception/discretion require further proof. Inventory: 2,434 Lean declarations.


### 19 December 2026 — Rule 41A mediation lifecycle

Rule 41A now has a current 2025 process model for referral by party agreement, judicial direction to consider mediation, leave after trial commencement, election minute and mediation agreement, time-limit suspension/upliftment, 30-day completion/extension, partial-party and partial-issue mediation, confidentiality, completion notice, five-day joint minute, without-prejudice protection, settlement cross-reference and equal mediator fees. The model is not yet exhaustive for mediator appointment/qualification or every interaction with Rule 37A and Rule 41. Inventory: 2,448 Lean declarations.


### 19 December 2026 — Rule 9 repeal status and 91-identifier inventory

Rule 9 is explicitly represented as repealed, not as current operative procedure. The consolidation annotation identifies GN 992/2012 with effect from 1 January 2013. The Lean model distinguishes recorded repeal status from primary-Gazette proof; the original Gazette notice image and the earlier historical amendment chain remain unverified. Corrected the semantic register's instrument year. The seven-module declaration inventory is 2,452; this is a source/model inventory count, not a measure of legal completeness.


### 19 December 2026 — Rule 45 execution safeguards and distribution

Extended the Rule 45 model to cover the Form 19 security undertaking and sheriff-approved surety, custody/storage costs where no undertaking is furnished, prior hypothec and Rule 46 preference preservation, inter-sheriff notices and attachment certificates, surplus payment and account/taxation, lien procedure, third-party real rights, and the prohibition on sheriff purchases at execution sales. Eleven declarations were added; inventory: 2,463. Remaining sale/consumer-protection and garnishee dispute/cost details remain open.


### 19 December 2026 — Rule 46 immovable execution lifecycle

Expanded the Rule 46 model beyond the writ/notice/deadline skeleton. It now records sheriff access and locksmith constraints, first-attaching sheriff and good-cause venue/sheriff changes, encumbrance investigation and creditor notification, title-document demands, conveyancer replacement authority, purchaser-default cancellation and eviction routes, and post-transfer distribution-plan objections, review and payout conditions. Eight declarations were added; inventory: 2,471. Rule 46A remains partial and independent review is outstanding.


### 19 December 2026 — Rules 59–63 and 65 procedural detail

Expanded sworn-translator admission and registration, certified-translation evidentiary effect, interpreter competence/integrity and cost allocation, Rule 62 filing/inspection standards, Rule 63 no-seal and specified foreign power-of-attorney exceptions, and Rule 65 foreign-commissioner appointment/registrar notification. Eighteen declarations were added; inventory: 2,489. Rule 64/64A and Rule 66 remain at their narrower archival/writ-duration models; amendment-source and independent review remain open.


### 19 December 2026 — Rule 58 interpleader lifecycle

Expanded the model to cover disputed money, deliverable things and immovable property; payment/tender/security with the registrar; title deeds and transfer undertaking; sheriff/execution-creditor role reversal; claimant particulars and contact details; default/non-appearance bar; discretionary court directions; and stay of an existing action unless the court orders otherwise. Eleven declarations were added; inventory: 2,500. Detailed costs discretion and source-chain review remain open.


### 19 December 2026 — Rules 64A and 66 statutory scope

Clarified that Rule 64A's 30-year transfer obligation concerns minutes of evidence and proceedings in criminal cases and transfer to an Archives Act section 5 depot. Clarified Rule 66's continuing writ validity as non-renewal execution until judgment satisfaction, expressly qualified by Prescription Act 1969 section 11(a)(ii). Six declarations were added; inventory: 2,506. Prescription application and archive custody detail remain open.


### 19 December 2026 — Rule 54 current 2026 criminal subpoena overlay

The current Rule 54 model now captures the GN R.7531/2026 replacement effective 3 July 2026: DPP/private-prosecution issuer routes, Form 16B subpoena issue, service methods and 07:00–19:00 service window, return-of-service and filing details, mandatory subpoena particulars, audiovisual contact/link/proof, unpaid contempt-fine warrant execution and section 149 venue-change applications. The legal requirement is modelled, but the Form 16B transcription still needs field-level reconciliation for the audiovisual coordinator and DPP contact details required by Rule 54(8)(d)(iv)–(v). Reconciled the provenance inventory to the canonical Rule 54 implementation already in RuleSpecificModels.lean; no duplicate declarations retained. The Form 16B field-label discrepancy remains open.


### 19 December 2026 — Rule 47 security for costs lifecycle

Expanded the model to cover registrar determination/finality where only amount is disputed; on-notice court applications for liability/default; security and stay orders; discretionary dismissal/striking/other orders after unreasonable non-compliance; default form/amount/manner directions; and registrar increases on application, insufficiency and notice to interested parties. Eight declarations were added; inventory: 2,514. Full costs discretion and source-chain review remain open.


### 19 December 2026 — Rule 1 definition semantics

Added an explicit 16-term Rule 1 definition fact model with proofs for the delivery rule (service of copies plus filing the original), attorney inclusion in party references, assistant-registrar inclusion and court-day exclusions. The existing deadline engine continues to handle court-day counting; the 2025 class-action definition remains separately modelled. Six declarations added; inventory: 2,520. Full later-amendment definition reconciliation remains open.


### 19 December 2026 — Rule 4 cross-border and State service

Extended Rule 4 beyond domestic service methods to cover service on an attorney of record in initiating application proceedings; the subrule 3(a)/3(b) foreign-service authority routes; the named-country legal-practitioner route; sworn translations, certified copies and DIRCO transmission; foreign service proof/authentication; incoming foreign requests and Form J return; State-service statutory routing; proof filing triggers; and cross-jurisdiction sheriff return authentication. Court further-step powers are modelled as discretionary. Seventeen declarations added; inventory: 2,537. Country-specific foreign law and individual State-service statutes remain open.


### 19 December 2026 — Rule 4 domestic return detail

Added the Rule 4(1) proviso requiring the sheriff's return to state the manner and circumstances of service for residence/business, employment, domicilium, corporate and partnership routes. Three declarations added; inventory: 2,540.


### 19 December 2026 — Rules 2 and 3 court administration

Rule 2 now models Gazette/public-board publication of terms and sessions, court-day adjustment of term starts/ends, recess suspension and judge availability, and Judge President special-time/place sittings under section 6(7). Rule 3 now distinguishes ordinary office hours from the shorter process/other-document filing window, treats notice of intention to defend as an exception to the short window, and captures exceptional acceptance and mandatory acceptance on judicial direction. Sixteen declarations added; inventory: 2,556.


## Continuation audit — 19 December 2026, 15:14 SAST

### Repository state and verification

- Default branch: `main`; current head observed before this ledger update: `8116d9cd4705524dc247d02c7b9595e4249813eb`.
- Seven-module Lean declaration inventory: 2,556. All 91 canonical Rule identifiers have at least one targeted model; none is certified exhaustively complete.
- Latest full Lean build and unfinished-proof/axiom guard: [#50488950267](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50488950267), successful.
- Latest Pages legal/source/provenance and Chromium browser suite: [#50489049878](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50489049878), successful.
- The four latest failed Pages runs immediately preceding #50489049878 relate to sequential documentation/source updates; the subsequent successful run is the authoritative green result for the Rules 1–3/source-line-reference batch.
- No open GitHub issues or non-main branches were returned by the repository queries at this checkpoint.

### Next implementation batches, in dependency order

1. **Source authority and amendments:** retrieve and page-proof the five older tariff instruments still attributed only through secondary sources (GN R.639/1975, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985); complete the Rule 70(10) 1985–1989 rate interval; then map each of the 123 instruments to affected subrules, forms, commencement and supersession.
2. **Local practice:** complete page-image proof and prior-text comparison for the ingested 21 August 2026 Western Cape directive; complete the identified Gauteng 2026 subsidiary directions, Northern Cape page-image transcription, North West base/annexures, and the remaining Division/seat-specific directives and calendars. Keep each Division and seat scoped separately.
3. **Rule semantics:** work through the 91 Rules by numbered subrule, proviso, exception, discretion, actor, precondition, deadline, consequence and cross-reference. Every new predicate needs a controlling source pointer and paired boundary/negative witnesses where the text creates a testable boundary. Do not infer absent Gazette wording.
4. **Forms:** page-image proof all 38 active forms against controlling instruments; resolve and legally disposition the Rule 54(8)(d)(iv)–(v)/Form 16B field-label mismatch without altering the promulgated form; complete field types, conditional requiredness, allowed values, cross-field validation and governing-Rule analysis.
5. **Model assurance:** audit predicate-level source links, ontology/code/site consistency, vacuous proofs, missing alternatives and negative tests; run Lean and Pages suites in coherent batches.
6. **Human/external acceptance:** secure independent South African High Court procedural-law review and dated human inspection of the deployed guide (including screen reader, contrast, zoom, keyboard and cross-browser checks). These cannot be self-certified by automated CI.
7. **Release:** publish a dated current-law cut only after source/commencement reconciliation and recorded dispositions; otherwise retain explicit as-at and unresolved-source qualifications.

These are work queues, not assertions of completion. Criteria 2, 3, 5, 6, 7, 8, 9, 10 and 11 remain open or partially open as stated in the disposition table. Criteria 1 and 4 remain closed on their stated, narrow source determinations.


### Western Cape primary-source ingestion — 19 December 2026

- [x] Retrieved the official 16-page 21 August 2026 replacement/additions PDF from the Western Cape Division's Judiciary directives index.
- [x] Verified the instrument's express effective date: 5 October 2026, commencement of the Fourth Term 2026.
- [x] Transcribed its change list and page-referenced digest: PD 24M/24S; deletion PD 40A; revision PD 41(4) and deletion PD 41(5); revision PD 42 and PD 44; deletion PD 43; insertion of PD 51A/51B criminal case-flow and pre-trial conference provisions.
- [x] Updated docs/LOCAL_DIVISION_DIRECTIVES.md and docs/LOCAL_DIRECTIVE_DIGEST_2025_2026.md; the prior claim that the PDF had not been retrieved is superseded.
- [ ] Compare every amended paragraph against the prior consolidated Western Cape directions and page-proof the extracted PDF; retrieve subsequent amendments and model objective scope/deadline/routing predicates with negative tests.
- [ ] Full Division and seat-specific directive/calendar coverage remains open.


### Circuit-jurisdiction source control — SCA authority and targeted search — 19 December 2026

- [x] Added the SCA's Mhlongo v Mokoena [2022] ZASCA 78, paras 9–16, to the circuit register as a controlling interpretation of the distinction between section 6(3) Division jurisdiction, section 7(1) circuit districts and administrative/sitting powers.
- [x] Recorded the SCA's setting aside of clause 1 of Gauteng Division Practice Directive No. 1 of 2015 as null and void ab initio. Do not treat a practice directive, sitting calendar, operational report or court-directory entry as the Gazette instrument establishing or altering a section 7 district.
- [x] Conducted a further targeted search for Palm Ridge, KwaZulu-Natal and Northern Cape section 7 Gazette notices. No new primary instrument was located; missing evidence remains a gap, not a negative legal conclusion.
- [ ] Palm Ridge: retrieve the distinct High Court circuit establishing instrument and determine any section 50(3) continuation/post-2013 section 7 chain; keep GN 617/2012 and GN 615/2012 classified as magistrates/regional-court instruments.
- [ ] KwaZulu-Natal: retrieve and page-proof the Judge President's section 7 notice(s), if any; do not use regional-division civil-court notices or ordinary sittings as substitutes.
- [ ] Northern Cape: enumerate any section 7 districts and their Gazette chain; absence from the current directory is not proof of absence.
- [ ] Complete the page-image and subsequent-instrument audit for Eastern Cape, Free State, Mpumalanga and Western Cape; reconcile current sitting calendars separately from district boundaries.


### Palm Ridge — official operational confirmation versus legal classification — 19 December 2026

- [x] Added the Department of Justice's July 2019 “Justice Today” description of Palm Ridge as a Circuit seat of the High Court.
- [x] Reconciled GN 7648/2026: Palm Ridge is the seat of the Ekurhuleni Magisterial District within the Johannesburg local-seat jurisdiction schedule; it is not thereby a separately designated High Court local seat and the Gazette is not a section 7 circuit-district notice.
- [ ] Retrieve the separate Palm Ridge High Court circuit establishment/continuation instrument and establish its territorial boundary and current status.


### Rule 8 integrated formalisation — 19 December 2026

- [x] The existing Rule 8 clause models are now enclosed in `Rule8IntegratedCase` with explicit coherence equations linking summons/document/set-down facts, defendant affidavit/reply facts, oral-evidence issue/election, and principal-case entry/payment/security/notice/plea/finality state.
- [x] Added projection and consistency theorems; declaration inventory and provenance guard now target 2,595 declarations.
- [ ] Integrated Lean build and refreshed Pages/provenance validation are pending. The prior boundary-test build passed at [#50504199879](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504199879); current integrated builds: [#50504526962](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504526962), [#50504556856](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504556856), [#50504574762](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504574762).
- [ ] Rule 8 remains partial. Continue clause-level exception/remedy semantics and adversarial boundary cases; do not reopen historical Gazette reconstruction as a prerequisite to unrelated Rule implementation.


### Rule 10 semantic expansion — 19 December 2026

- [x] Added separate models for plaintiff joinder, conditional joinder, multiple causes of action, defendant joinder, trial disposition, just costs, discretionary costs consequences and separate-trial applications.
- [x] Kept the mandatory trial disposition distinct from discretionary cost orders; encoded joint/several liability, contribution and shortfall routes as conditional powers.
- [ ] Validate the Rule 10 Lean build and declaration/provenance guard. The 23 new declarations bring the inventory to 2,618.
- [ ] Rule 10 remains partial pending complete exception/remedy review and adversarial tests. This work proceeds on the formalisation golden path; historical amendment reconstruction remains a separate supporting audit.


### Rule 11 discretion correction — 19 December 2026

- [x] Further-procedure directions and a single judgment are represented as discretionary powers available after consolidation, not mandatory consequences of a consolidation order.
- [x] Actual directions and a single judgment each have a separate consistency predicate requiring consolidation.
- [x] Rule 11 Lean build and boundary checks passed in [#50505679978](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505679978); Pages/provenance passed at [#50505593013](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505593013). Declaration inventory at this checkpoint: 2,626.


### Rule 12 discretion correction — 19 December 2026

- [x] Eligibility, notice and stage define an eligible intervention application; they do not compel leave.
- [x] Leave, further-procedure directions and costs are discretionary; actual orders require an eligible application.
- [x] Rule 12 Lean build passed at [#50505809408](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505809408); Pages/provenance passed at [#50505945229](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505945229). Declaration inventory at that checkpoint: 2,634.


### Rule 13 semantic expansion — 19 December 2026

- [x] Added Rule 13(2) statement and incorporated Rule 17/18 requirements.
- [x] Added subrule (6) pleading/reconvention rights and Rule 24 boundary; subrule (7) role allocation; subrule (8) existing-party route; and subrule (9) discretionary separation and binding-condition rule.
- [ ] Validate the 20 new declarations and negative examples in Lean CI and refreshed provenance/site checks. Declaration inventory: 2,654.


### Rule 13 integrated proceeding — 19 December 2026

- [x] Unified the core third-party procedure and supplemental pleading/role/separation models in `Rule13IntegratedProceeding`.
- [x] Added coherence conditions and cross-component theorems/examples.
- [x] Integrated Rule 13 Lean build passed in [#50506814375](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506814375); provenance/Pages passed in [#50506839049](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506839049). Rule 13 remains partial pending exhaustive exceptions/remedies and adversarial boundary coverage.


### Rule 14 interpretation and reciprocal procedure — 19 December 2026

- [x] Added 27 declarations for definitions, particulars notices and deadlines, Form 8 service, status, estoppel-sensitive execution, reciprocal defendant/association routes, Rule 21(4) and continuation.
- [x] Added a negative boundary test preventing private execution before partnership assets are proceeded against.
- [x] Rule 14 Lean build passed in [#50506814375](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506814375); provenance/Pages passed in [#50506839049](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506839049). Global declaration inventory: 2,687.
- [ ] Integrate the supplementary models and complete status/estoppel/execution edge cases. Rule 14 remains partial.


### Rule 14 integrated entity proceeding — 19 December 2026

- [x] Added the integrated entity-proceeding record and cross-model coherence constraints.
- [x] Added the private-execution sequencing theorem and negative boundary example.
- [ ] Validate integrated Rule 14 Lean build and provenance/site checks. Global declaration inventory: 2692.
- [ ] Complete status/estoppel evidence linkage and adversarial execution/reciprocity tests; Rule 14 remains partial.


### Rule 15 substitution and review — 19 December 2026

- [x] Added substitution notice, service, leave, document-copy, relation-back and preservation-of-prior-steps predicates.
- [x] Added representative succession and the 20-day review gateway; review orders require an application, ancillary terms require a review disposition, and relief remains discretionary.
- [x] Added integrated party-change coherence and negative timing examples.
- [x] Rule 15 and the then-current Rule 14 integrated model passed Lean CI at [#50507199637](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50507199637); the 2,711-declaration provenance/site checks passed at [#50507452863](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50507452863). A later addition of the Rule 14 dissolution-continuation obligation is still being revalidated.
- [ ] Complete Rule 40 interaction, costs/adjournment alternatives and adversarial boundary coverage.


### Rule 16 service-address and withdrawal extension — 19 December 2026

- [x] Modelled prior-service preservation after address change, subject to court order.
- [x] Modelled Rule 4A compliance for fax/e-mail withdrawal notices.
- [x] Modelled the ten-day duty to notify the Registrar and all other parties of the former client's new address.
- [x] Added negative boundary examples; global declaration inventory: 2717.
- [ ] Validate the Rule 16 additions and complete Rule 40 interaction.


### Rules 16–19 — 19 December 2026

- [x] Rule 16 termination is linked to the Rule 40 gateway.
- [x] Rule 17(4) party identity and representative-capacity particulars are modelled; court electronic-service consent is application-gated and discretionary.
- [x] Rule 18 clause-specific pleading and damages particulars remain modelled with Rule30 irregular-step consequence.
- [x] Rule 19 reciprocal electronic-service consent is application-gated and discretionary.
- [x] Lean CI passed through [Rule17(4) additions #50508996830](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508996830) and [Rule19 consent integration #50508970974](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508970974).
- [ ] Validate refreshed provenance/site checks. Global declaration inventory: 2740.


### Rules 20–25 supplementary consequences — 19 December 2026

- [x] Rule 20 declaration clock now requires plaintiff receipt of the notice of intention to defend.
- [x] Rule 21 unnecessary-particulars costs and discretionary wasted-cost orders formalised.
- [x] Rule 22 reconvention postponement and discretionary non-extinguished-claim judgment formalised.
- [x] Rule 23 no-pleading-over consequence, Rule 24 additional title, and Rule 25 joinder-of-issue denial consequence formalised.
- [ ] Integrated pleading-sequence model, adversarial boundary tests and independent review remain outstanding. Rules 20–25 remain partial; declaration inventory 2,761.


### Rules 26–30 time and remedial consequences — 19 December 2026

- [x] Rule 26 recess-day arithmetic; Rule 27 extension/condonation/revival discretion; Rule 28 amendment-cost default and discretionary leave; Rule 30 discretionary court remedies.
- [ ] Integrate the recess clock into bar calculation and connect extension relief to bar state; add adversarial boundary tests. Rules 26–30 remain partial; declaration inventory 2,778.
- [x] Lean build passed at [#50509712834](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509712834). [Pages/provenance check](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509825006) remains in progress.


### Continuation checkpoint — Rules 26–30 and next M2 work — 19 December 2026

- [x] Reconciled the latest formalisation record: Rules 26–30 received targeted recess arithmetic, discretionary-relief and remedial-consequence refinements; the Lean build passed in [#50509712834](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509712834). The provenance inventory records 2,778 declarations.
- [ ] Pages/provenance/browser validation for the Rules 26–30 batch completed successfully in [#50509876190](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509876190).
- [ ] Continue M2 at Rule 31: expand the existing partial model across confession formalities, non-liquidated default judgment and notice, registrar powers and mandatory residential-property referral, reconsideration, costs, and the two distinct rescission routes (consent and payment). Keep the 20-day knowledge periods and 10-day service/set-down periods distinct; preserve the express weekend/public-holiday exclusions in Rule 31(6)(c)–(d).
- [ ] After Rule 31, continue sequentially through Rules 32–37, maintaining the ontology and updating the Rule register, matrix, provenance inventory, tests and both tracking ledgers in the same implementation batch.


### Rule 31 formalisation extension — 19 December 2026

- [x] Added 18 Lean declarations covering confession formalities, non-liquidated default-hearing prerequisites, registrar disposition categories and residential-property referral, reconsideration, and separate consent/paid rescission routes.
- [x] Updated the Rule 31 semantic register, master matrix, provenance group and exact declaration-count guard (2,796 declarations).
- [x] Lean compilation and the unfinished-proof guard passed in [run #50510255877](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50510255877).
- [x] Pages/provenance/browser validation passed in [run #50510319079](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50510319079), including source/coverage consistency and Chromium browser acceptance smoke tests.
- [ ] Rule 31 remains Partial. The model does not yet exhaust costs, all registrar recording/decision conditions, exceptions, Gazette history or adversarial boundaries. The Rule 31(1)(c) written application through the registrar to a judge also remains to be represented explicitly.


### Rule 32 formalisation extension — 19 December 2026

- [x] Added 28 declarations beyond the previous Rule 32 skeleton. The model now represents the eligible claim classes; application and liquid-document hearing clocks; affidavit competence/content; security and bona fide-defence routes; oral-evidence leave; evidentiary limits; partial/multiple-defendant dispositions; leave conditions; costs grounds; and the historical repeal of subrule (8A).
- [x] Updated the ontology and Rule 32 semantic register, matrix, declaration provenance and exact-count guard. Inventory: 2,824 declarations.
- [ ] Lean compilation, provenance guard and Pages/browser checks for this Rule 32 change are pending.
- [ ] Rule 32 remains Partial. Do not infer complete legal coverage from the new model: all discretionary factors, exceptions, cross-rule effects, amendment-chain proof and adversarial tests remain open.


### Rule 33 formalisation extension — 19 December 2026

- [x] Added 18 declarations for special-case signatures and set-down, protected-party verification, document/inference powers, separate issue determination, stay discretion, post-decision directions and agreed facts/question of law.
- [x] Corrected the separate-issue model so convenience is the threshold for the court's power, while a party application triggers the mandatory order unless separate determination is inconvenient. Mero motu power remains distinct.
- [x] Preserved discretionary character for court powers expressed as "may"; the model does not convert them into mandatory results.
- [x] Added a negative-boundary theorem demonstrating that convenience of separate determination does not itself compel the court to make the order.
- [x] Updated ontology, semantic register, master matrix and provenance. Inventory: 2,843 declarations.
- [x] Lean compilation and unfinished-proof checks passed in [run #50511038256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511038256).
- [ ] Pages/provenance/browser validation remains pending.
- [ ] Rule 33 remains Partial pending complete discretion, costs, cross-rule, Gazette and adversarial coverage.


### Rule 34 formalisation extension — 19 December 2026

- [x] Added 28 declarations for monetary offers, act tenders and powers of attorney, contribution/indemnity offers, notice contents, acceptance, registrar handover, enforcement, address rules, costs, confidentiality, reconsideration and improper disclosure.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,873 declarations.
- [x] Rule 34 Lean build, including final mixed-party and notice refinements, passed in [run #50511387160](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511387160).
- [x] Two Pages/provenance runs exposed and helped repair six missing Rule 34 rows and one missing Rule 33 row: [#50511336722](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511336722) and [#50511499294](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511499294). Both omissions were repaired; the subsequent [Pages/provenance/browser run #50511867158](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511867158) passed with all 2,883 declaration rows.
- [x] Rule 33 Lean build passed in [run #50511038256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511038256); Pages/browser validation remains outstanding.
- [ ] Rule 34 remains Partial pending exhaustive offeror/offeree combinations, discretion/cost analysis, source/version proof and adversarial tests.


### Rule 35 formalisation extension — 19 December 2026

- [x] Added 10 declarations for discovery scope, other-party use of undisclosed documents, RAF Act section 21 discovery, former-possession whereabouts and judicial production disposition.
- [x] Reconciled the Rule 33 provenance omission exposed by Pages validation and included the Rule 34 declarations. The Rule 35 provenance group now has 40 declarations; total inventory: 2,883.
- [x] Rule 35 Lean build and unfinished-proof checks passed in [run #50511615449](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511615449).
- [ ] Pages/provenance/browser validation is running in [run #50511867158](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511867158).
- [ ] Rule 35 remains Partial pending privilege boundaries, discretionary exceptions, costs, cross-rule/third-party cases, Gazette source verification and adversarial tests.


### Rule 36 formalisation extension — 19 December 2026

- [x] Added eight declarations for medical-expense treatment, expert-calling exceptions, plan/photo non-admission consequences and medical-record copy duties.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,891 declarations.
- [x] Rule 36 Lean build and unfinished-proof checks passed in [run #50511968509](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511968509).
- [ ] Pages/provenance/browser validation is running in [run #50512040140](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512040140).
- [ ] Rule 36 remains Partial pending exhaustive discretion, property prejudice/cost, expert exceptions, case-management and amendment-source coverage.


### Rule 37A formalisation extension — 19 December 2026

- [x] Added 34 declarations for the full case-management lifecycle from designation and registrar compliance through trial readiness, conference, agenda, judicial powers, records, judge separation and costs.
- [x] Preserved discretion in registrar, judge and conference powers; trial certification remains a necessary gate for managed cases.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,925 declarations.
- [x] Rule 37A Lean build passed in [#50512267263](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512267263).
- [x] Pages/provenance/browser validation passed in [#50512356395](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512356395), including browser acceptance.
- [ ] Rule 37A remains Partial pending Division directive integration, complete state-transition coverage and adversarial review.


### Rule 37B refinement — 19 December 2026

- [x] Corrected the archive predicate so that the file is archived after the 24-month trigger and 30-day notice when no extension application is pending and no extension has been granted. Pending/granted extension states expressly prevent archiving.
- [x] Updated the ontology, semantic register and master matrix. Declaration inventory unchanged at 2,925.
- [ ] Lean and Pages/browser validation for this refinement are pending.
- [ ] Full live file-state transitions and extension/cost discretion remain open.


### Rule 37 pre-trial direction amendment — 19 December 2026

- [x] Added explicit representation of the Rule 37(11) amendment power and its pre-trial boundary.
- [x] Updated semantic register, matrix, ontology and provenance. Inventory: 2,928 declarations.
- [x] Rule 37 Lean build passed in [#50512655786](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512655786). The model does not invent a deadline for the amendment itself.
- [x] Pages/provenance/browser validation passed in [#50512771928](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512771928).
- [ ] Remaining Rule 37 minute content and Rule 37A/local-directive integration remain open.


### Rule 38 formalisation extension — 19 December 2026

- [x] Added 20 declarations for thing production, return entitlements, commission application/subpoena/examination/objection/record, and audiovisual orders/definitions; tightened existing affidavit and document-return conditions.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,948 declarations.
- [ ] Lean and Pages/browser validation are pending.
- [ ] Rule 38 remains Partial pending complete commission terms, remedies/costs, privilege disputes and adversarial testing.


### Rule 38 / Rule 38A provenance separation — 19 December 2026

- [x] Corrected a semantic/provenance grouping issue: 14 thing-production and commission-evidence declarations previously listed under Rule 38A are Rule 38 material. Rule 38 now has 42 declarations in the TrialAndRemedial provenance group; Rule 38A has five referee-specific declarations.
- [x] Added the Rule 38A ontology entry. Declaration inventory unchanged at 2,948.
- [ ] Re-run Pages/provenance/browser validation after the grouping correction.


### Rule 39 formalisation extension — 19 December 2026

- [x] Added six declarations for closing-reply advocate limits, third-party/counterclaim evidence order, and record/transcript certification and deemed-correctness safeguards.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,954 declarations.
- [x] Rule 39 Lean build passed in [#50513533908](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513533908), including the final transcript-order refinement.
- [ ] Pages/provenance/browser validation must be rerun for the final transcript-order refinement; the earlier batch passed in [#50513492811](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513492811).
- [ ] Rule 39 remains Partial pending full third-party order, transcript remedies, transfer conditions and adversarial tests.


### Rule 39 transcript application qualification — 19 December 2026

- [x] Corrected the transcript model so a party may apply through the registrar for transcription without assuming that an order already exists; transcript preparation/certification and copy-on-payment follow the court's order.
- [x] Provenance line references refreshed; inventory remains 2,954.


### Rule 40 formalisation extension — 19 December 2026

- [x] Added 20 declarations for continuation applications, registrar referral, attorney merits inquiry, practitioner replacement/rotation, withdrawal leave, opponent challenge, gratuitous representation statement, file headings and costs priority.
- [x] Updated ontology, semantic register, matrix, provenance and exact-count guard. Inventory: 2,974 declarations.
- [x] Rule 40 Lean build passed in [#50513747388](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513747388).
- [ ] Pages/provenance/browser validation is queued in [#50513982539](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513982539).
- [ ] Rule 40 remains Partial pending registrar workflow, judicial discretion, costs and adversarial coverage.


### Rule 41 — remaining formalisation boundary (19 December 2026)

- **Completed in current batch:** withdrawal timing/consent-or-leave gate, notice, separate costs routes, abandonment effect, immediate registrar notification, and written-settlement enforcement notice.
- **Still open:** explicit predicate for the statutory effect of costs consent as a court order; settlement enforcement where proceedings have been withdrawn; postponement/discontinuance consequences; complete amendment-chain verification; negative and boundary tests.
- **Disposition:** Partial. The source text is the 4 July 2025 consolidation at lines 3660–3694. No claim is made that this working consolidation proves the full historical amendment chain.


### Rule 41A — mediation completion timing correction (19 December 2026)

- **Corrected:** early conclusion before 30 days now has its own notice-and-expiry path; absent earlier conclusion, suspension expires at the 30-day deemed-completion point. Extension notice remains due to all parties within five days of the order.
- **Source:** supplied consolidation, Rule 41A(7)(b), (8)(a)–(c), lines 3787–3815; current overlay GN R.6230/2025, effective 4 July 2025.
- **Still open:** mediator/party-role semantics, full primary Gazette page proof, Rule 37A interaction and adversarial tests.
- **Disposition:** Partial.

### Rule 42 application/mero motu notice distinction — 19 December 2026

- **Corrected:** the model now distinguishes an affected-party application under Rule 42(1)–(2) from court-initiated *mero motu* action. The Rule 42(2) application-notice condition is conditional on the affected-party application route.
- **Universal safeguard:** Rule 42(3) remains separately mandatory for either route: before making an order, the court must be satisfied that every party whose interests may be affected has notice of the proposed order.
- **Tests/model:** added route-specific positive witnesses and a negative boundary demonstrating that mero motu action does not acquire the party-application notice predicate. This does not dispense with Rule 42(3).
- **Consistency:** aligned the earlier shared Rule 42 model in `TrialAndRemedialModels.lean`; it now preserves the same conditional application notice, universal proposed-order notice and limited-variation condition.
- **Source:** supplied consolidation, Rule 42(1)–(3), Uniform-Rules-of-Court.md lines 3835–3855. The Rule 42(1)(a) amendment annotation identifies GN R.235/1966; its original Gazette page-image and full historical amendment-chain proof remain open.
- **Validation:** Lean formalisation and unfinished-proof guard passed in [run #50517152719](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517152719). Pages source/coverage checks and Chromium browser smoke tests passed in [run #50517488321](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517488321). The updated public guide was deployed and deployed-site Chromium verification passed in [deployment #50517385779](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517385779).
- **Disposition:** Partial.

### Rule 43 judicial-discretion correction — 19 December 2026

- **Corrected:** Rule 43(5)'s evidence-hearing and dismissal/order powers are represented as discretionary, not as mandatory actions in every matter. Registrar referral and the 10-day hearing notice (subject to respondent default) remain separate procedural requirements.
- **Corrected:** Rule 43(6) makes material change in a party's/child's circumstances or an inadequate costs contribution a ground for discretionary variation on the same procedure; the model no longer states that the court must vary its decision when a trigger exists.
- **Boundary witness:** absence of both stated Rule 43(6) grounds cannot satisfy the variation-permitted predicate.
- **Validation:** Lean and unfinished-proof checks passed in [run #50517676534](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517676534). Pages/provenance/browser validation is running in [run #50517765910](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517765910).
- **Disposition:** Partial. Attorney-service exception, exact registrar timing, complete Gazette chain/page-image review, discretion/remedy boundaries and independent practitioner review remain open.


## Latest continuation checkpoint — Rule 48

Rule 48 now preserves the optional character of written submissions under subrules (5)(a), (5)(c) and (6)(b); the taxing master's 20-day report duty is conditional on receipt of submissions. The model separately represents the aggregate R100 threshold, findings of fact in the stated case, notice delivery to the taxing master, stated-case/report supply to each party, new-ground scope, four judicial powers, further-information circulation and costs discretion. A negative theorem proves that optional party submissions do not force the report stage. GN R.849/2000's substitution pages and commencement were inspected; the earlier 1966/1967/1987 amendment pages remain open. The clause crosswalk is `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md`. Inventory: 3,017 declarations across seven modules. Lean #50531817075 and Pages/provenance/browser #50532041138 passed. Rule 48 remains Partial pending Rule 70 source-text interaction, earlier Gazette page verification and practitioner review.


## Rule 1B(17) sheriff-service exception — 29 December 2026

The service-channel audit found that the non-registered-user branch still imposed conventional service and simultaneous proof even for sheriff service, notwithstanding the express sheriff exception recorded in the Rule 1B(17) source note. Corrected the model by separating sheriff service from court-ordered service. The registered-user route excludes both sheriff and court-ordered methods; the non-registered-user conventional-service/proof obligation excludes sheriff service only. Four Lean regression examples cover both valid exception paths and the missing-proof failure. Source: the existing GN R.6975/2025, GG 53897, pp. 26–27 record in `CURRENT_RULE_SOURCE_BASELINE.md`. The correction is committed in `c56063d7bb7fb50a8d517e97814cf81464c01f6d`; CI validation is pending. Rule 1B remains Partial pending complete clause-level proof, operational rollout and remaining exception tests.


The first Lean build for the Rule 1B(17) change failed only because the four new examples omitted five required, unrelated rejection-state fields in their shared structure literals. The fixtures now explicitly initialise those fields to `False`; the service predicate and its exception semantics are unchanged. Corrected build is pending on commit `e3990257e5294434dd097061a3946c867f1bf379`.


## Rule 4A and Rule 54 regression extension — 29 December 2026

Added Rule 4A examples for multiple selected channels, method-specific address matching and rejection of an empty channel selection. Added Rule 54 examples for the absence of audiovisual obligations without court authorisation and failure when authorisation exists but coordinator contact is omitted. The Form 16B transcription remains unchanged; its documented discrepancy is not silently repaired. Sources are restricted to the existing Rule 4A GN R.6975/2025 and Rule 54 GN R.7531/2026 records in `CURRENT_RULE_SOURCE_BASELINE.md`. Commit `ed49d4e534d53bff94340bab2edde79e122631b3`; validation pending. Both Rules remain Partial pending full clause-level proof, exception coverage and independent review.


The corrected Rule 1B service-channel model and its four regression examples passed the seven-module Lean build and unfinished-proof/axiom guard in run [#52414240705](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414240705), commit `e3990257e5294434dd097061a3946c867f1bf379`. This does not yet validate the subsequent Rule 4A/Rule 54 test additions, whose build is pending.


Rule 4A's multiple-channel/address-boundary regressions and Rule 54's court-authorisation audiovisual regressions passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52414335935](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414335935), commit `ed49d4e534d53bff94340bab2edde79e122631b3`. The test additions introduce no named declarations and leave the 3,017-declaration provenance inventory unchanged. These checks validate the examples, not the legal completeness of either Rule.


Rule 1B registration-state integrity was tightened on 29 December 2026: the model now requires the both-registered fact to be equivalent to the negation of the either-unregistered fact, with a negative regression for contradictory flags. This is a consistency constraint on the two mutually exclusive service branches, grounded in the already-recorded Rule 1B(17)(a)–(b) source note. Commit `0c7317581062a5c02c0e2bb02f6dc4e8990a0cdc`; validation pending. Rule 1B remains Partial.


Rule 1B registration-state consistency passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52414599307](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414599307), commit `0c7317581062a5c02c0e2bb02f6dc4e8990a0cdc`. Pages checks then found stale line references in the RuleSpecificModels provenance ledger (374 affected rows after the two-line predicate/structure expansion). Those offsets were regenerated in `6df0547e1a90eaf4f05f08cea43781df279c7518`; the provenance/site check is pending. This was a documentation-index defect, not a Lean build failure.


## Rule 54(1), (3)–(4) actor and delivery-timing correction — 29 December 2026

The primary-source comparison at GN R.7531/2026, GG 54757, p. 239, showed that the former Rule 54 indictment model conflated the Rule 54(1) writ issuer with the actors separately authorised by Rules 54(3)–(4) to endorse the trial notice and deliver the writ/indictment/notice to the sheriff. These roles are now separate typed fields. The same correction makes the private-prosecution costs condition expressly contemporaneous with delivery; a negative Lean witness rejects payment not made at delivery. Two positive examples cover non-private and private prosecution routes with independently selected notice/delivery actors. One new inductive was added; provenance count is now 3,018. Source remains the already-documented GN R.7531/2026 only. Validation pending. Rule 54 remains Partial pending full clause/exception audit and Form 16B alignment review.


## Rule 1B(4)/(7) oversized-PDF segmentation — 29 December 2026

The Rule 1B(4) PDF model was over-restrictive: it required the original upload to fit the system maximum, despite Rule 1B(7)'s express route for oversized documents divided into compliant segments. Corrected the predicate to accept either an in-limit document or an oversized document whose separate segments each meet the system limit; contradictory size-state facts and missing segmentation are rejected. Added three regression examples. Source is the already-documented GN R.6975/2025, GG 53897, pp. 24–26. No named declarations added; inventory remains 3,018. Provenance line references refreshed. Lean validation passed in run #52997975217; Pages/provenance/source/browser validation passed in run #52998015029. The public landing-page module count was corrected from seven to eight; fresh Pages validation/deployment is in progress.


Rule 54 actor separation and private-prosecution cost timing passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415086624](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415086624), commit `48bec576abc2b9be390124d9beeaed161aac275b`. The declaration inventory is now 3,018; Pages source/provenance/browser checks passed in [run #52415045633](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415045633), commit `449202fbd23fcb936b617b46f5693f87f1d3dd46`. The subsequent Rule 1B oversized-segmentation correction is awaiting its own Lean/Pages validation.


## Rule 1B(13) notification/deemed-delivery model consolidation — 29 December 2026

Removed the weaker duplicate notification implication from the Rule 1B time/outage model. The single `EJusticeFilingReceipt` predicate now carries subrule (13)'s event-triggered semantics. Three Lean examples test event-plus-notification, event-without-notification failure, and no-event/no-notification. Source: GN R.6975/2025, GG 53897, p. 27. No declaration count change (3,018). Provenance offsets refreshed. Validation pending.


Rule 1B(4)/(7) oversized-PDF segmentation passed Lean build and unfinished-proof checks in [run #52415303431](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415303431), commit `98eeb2da5fee7a6c74ebeb841a6723b31ec7accb`. Refreshed provenance/source consistency passed in [run #52415323178](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415323178), and the source-baseline check passed in [run #52415344556](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415344556). The subsequent Rule 1B(13) receipt consolidation remains under validation.


## Rule 1B(9)(b) electronic exhibit retention scope — 29 December 2026

The model now requires electronic court-record retention only where an exhibit is both tendered at a trial/hearing and capable of electronic maintenance. It no longer imposes retention on electronically maintainable material that has not been tendered. Three regression examples cover the trigger, non-trigger and failure. Source: GN R.6975/2025, GG 53897, p. 27. No declaration count change (3,018); provenance offsets refreshed. Validation pending.


Rule 1B(13) receipt-model consolidation passed Lean and unfinished-proof checks in [run #52415465229](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415465229), commit `7aceb035f6cfd2ae1b3fab251ee769731e4c8b1c`. Pages source/provenance checks passed for the receipt cleanup and subsequent source/register/matrix updates in runs #52415483983, #52415505376, #52415509781 and #52415516549. Rule 1B(9)(b) exhibit-scope tests are now pending validation.


Rule 1B(9)(b) exhibit-retention scope passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415621416](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415621416), commit `1e97e3a49e756ef53a10347a9d99843ce972a8f0`. The source/register check passed in [run #52415672525](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415672525), commit `128f0212e7fdb963373bd89b1097e59a73113b3f`; later matrix/boundary Pages checks are still running.


## Rule 54 Form 16B contact/proof boundary tests — 29 December 2026

Added negative Lean witnesses proving that (1) substantial correspondence with Form 16B does not cure omission of the DPP name/contact particulars expressly required by Rule 54(8)(d)(v), and (2) court-authorised audiovisual testimony requires proof of the link and any response. The Form 16B transcription and discrepancy note remain unaltered. Source: GN R.7531/2026, GG 54757, pp. 240–246, already in the source documentation. No declaration count change (3,018). Validation pending.


## Form 16B source/transcription distinctions — 29 December 2026

Expanded the Form 16B discrepancy note without changing the working transcription or adding any missing DPP/coordinator fields. Explicitly documented the form's unqualified audiovisual paragraph versus Rule 54's authorisation trigger; the affixing option's omission of the Rule's closed-premises qualifier; the return section's prior-attempt fields versus the absence of a prior-attempt precondition in Rule 54(6)(b); and agreed electronic-copy transmission as supplemental rather than an alternative Rule 54 service method. Editorial controls in the Markdown working aid are now expressly distinguished from the Gazette's printed wording. Source: GN R.7531/2026, GG 54757, pp. 243–246. Documentation commit `82c8a9a6c8332eace2ca8c7874c6b3adf1af8746`.


## Rule 1B(7) per-segment size invariant — 29 December 2026

Tightened the standalone oversized-document segmentation predicate to require not merely division, but that every segment comply with the e-Justice system maximum. Added positive, negative and non-trigger regressions. This closes the weaker duplicate path left after the Rule 1B(4)/(7) PDF predicate correction. Source: GN R.6975/2025, GG 53897, p. 26. No declaration count change (3,018); provenance offsets refreshed. Validation pending.


Rule 54 Form 16B contact/proof boundary regressions passed Lean and unfinished-proof checks in [run #52415845066](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415845066), commit `1b0d87e4e6a358438503c2195fdbe2f0ba9d406c`. The expanded Form 16B source/transcription distinction note passed Pages in [run #52415918209](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415918209), and source/register checks passed in [run #52415954913](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415954913). Rule 1B(7)'s separate per-segment-size regression remains under validation.


## Rule 1B(6)(a)–(d) hard-copy duty separation — 29 December 2026

The hard-copy model now separates (a) scan/upload when a hard copy is required from (b)–(c) party custody, production, availability and retention, and (d) court-file inclusion without imposing physical-retention duties on the court. Four regressions test the required-upload, party-custody and court-file-inclusion branches. Source: GN R.6975/2025, GG 53897, pp. 25–26. No declaration count change (3,018); provenance offsets refreshed. Validation pending.


Rule 1B(7)'s per-segment size invariant passed Lean in [run #52416015522](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416015522), commit `ce5e8ccb8ef651a5aaea65a58b330bfe7d1ab87c`. Provenance/source consistency and the subsequent source baseline, semantic register, matrix and boundary Pages checks all passed in runs #52416032362, #52416050524, #52416057099, #52416063559 and #52416077191. Rule 1B(6) hard-copy trigger separation remains under validation.


The Rule 1B(6) hard-copy predicate also enforces consistency between the scanned/uploaded state and e-Justice filing state, with a negative test for contradiction. Required hard copies must be uploaded; uploaded copies trigger party custody/production and court-file requirements. No new declaration; inventory remains 3,018. Code commit `ea655d12606d082734181cf06f06bb32ee107e42`; provenance refreshed. Validation pending.


Rule 1B(6)(a)–(d) hard-copy duty separation passed Lean and unfinished-proof checks in [run #52416196611](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416196611), commit `d33c760d462f75c6d5bf3c8a93ebf4e08b7851fe`. Provenance, source baseline and semantic register Pages checks passed in runs #52416214980, #52416238809 and #52416245680. The subsequent scanned/uploaded-state equivalence invariant remains under validation.


## Rule 1B(12) and (15) trigger/modality correction — 29 December 2026

Rule 1B(12) conventional fallback is now triggered only by a technical problem that prevents uploading or delivery. Rule 1B(15) is represented as permission to adjudicate through e-Justice, subject to any court direction otherwise; it is not treated as a mandatory adjudication method, and the court's direction is not restricted to conventional adjudication. Boundary examples cover non-blocking failures and the permission exception. Source: GN R.6975/2025, GG 53897, pp. 26–27. No declaration count change (3,018). Validation pending.


Rule 1B(6) hard-copy state consistency passed Lean in [run #52416353950](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416353950), commit `ea655d12606d082734181cf06f06bb32ee107e42`. Provenance, source baseline, semantic register, matrix and boundary checks passed in runs #52416373913, #52416392038, #52416396897 and #52416411392. The subsequent Rule 1B(12)/(15) changes are pending their own Lean validation.


Rule 1B(12)'s blocking-failure trigger passed Lean in [run #52416519357](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416519357), commit `de90f53658e3fc22fdbfc3dfaa6104f66001fdba`. Source-baseline and semantic-register checks passed in runs #52416601441 and #52416606681. Rule 1B(15)'s permission-modality correction remains pending validation.


Rule 1B(15)'s permission-modality correction passed Lean in [run #52416577488](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416577488), commit `953af678fd35fd6c286d2afc805bf9b3edf8cf0c`. Source baseline, semantic register, matrix and boundary checks all passed in runs #52416601441, #52416606681, #52416614661 and #52416626257. The current Rule 1B changes in this batch are validated; the broader Rule-by-Rule completion boundary remains open.


## Rule 37A(7)(a)(ii) conference-mode notice — 29 December 2026

The notice model now requires the registrar's notice to state whether the case-management conference will use the conventional method or the e-Justice system. The judge's separate subrule (9)(b)(i) discretion to dispense with one or all appearances remains discretionary. Two regression examples cover the notice trigger and missing-mode failure. Source: GN R.6975/2025, GG 53897, p. 29. No declaration count change (3,018); provenance references refreshed. Validation pending.


The Rule 37A conference notice now carries an optional typed mode value, requiring a specified conventional or e-Justice method when the notice is required. Positive/negative tests also demonstrate that the judge may or may not exercise the appearance-dispensation discretion; neither choice is made universally mandatory. Code commit `929a1749754430cc6628bd699e36d526b68e9b5e`; validation pending.


## Rule 37A(9)(b) statement-consideration precondition — 29 December 2026

A judge's exercise of the appearance-dispensation power is now conditional on consideration of the complete statement of issues required by Rule 37A(9)(a). The power remains discretionary; no dispensation is required simply because the judge may grant one. Added a negative test for dispensing without considering the statement. Source: GN R.6975/2025, GG 53897, p. 29. No declaration count change (3,018); provenance refreshed. Validation pending.


Rule 37A notice regression fixtures were corrected after the first build revealed that they omitted the mandatory pre-trial meeting and two-day file/minute requirements under Rule 37A(7)(c)–(d). The corrected notice tests passed in [run #52417201760](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417201760). The typed conference-mode model passed in [run #52417260858](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417260858), and the conventional/e-Justice plus optional-dispensation examples passed in [run #52417319898](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417319898). The statement-consideration precondition remains pending.


## Rule 37B extension validity and archive hold — 29 December 2026

A pending application or granted extension now suspends archiving only when the application satisfies Rule 37B(2) or the order satisfies Rules 37B(3)–(5). Pending and granted states cannot coexist. Added six regressions for valid/invalid application and order states, ordinary archiving and contradictory state. The 24-month trigger from summons issue and 30-day written notice remain. The pending-application hold is explicitly labelled as an interpretation of “subject to subrule (2)”, not an express standalone sentence. Source: `Uniform-Rules-of-Court.md`, Rule 37B(1)–(5). No declaration count change (3,018); provenance refreshed. Validation pending.


## Rule 37B applicant eligibility and in-chambers order — 29 December 2026

The extension route now requires an applicant who is a party, has received the registrar's archive notice, has taken none of the Rule 37B(1) steps, and seeks time to render the matter ready. A granted extension order must be made by a judge in chambers and include the mandatory terms, timetable, trial-setdown date and Rule 37A referral. Costs remain discretionary. Positive/negative application and order regressions added. Source: `Uniform-Rules-of-Court.md`, Rule 37B(2)–(5). No declaration count change (3,018); provenance refreshed. Validation pending.


Rule 37B's 30-day written archive notice is now expressly directed to all parties; a negative regression rejects archiving where that notice has not been given to all parties. No declaration count change (3,018). Code commit `b5e588f2b2cea6d4bac10e9ee68366d5569c3a2a`; validation pending.


Rule 37A's statement-consideration precondition and notice/mode/dispensation regressions passed Lean in [run #52418217693](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418217693), commit `f60f69bcd17bca3d26c6e791a0135d63f1643d95`; the preceding failure was a missing fixture field, corrected before the passing run. Rule 37B's extension eligibility, in-chambers order, archive hold and trigger edge cases passed in [run #52418333791](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418333791), commit `645c4e06bf6e35cc5bf4a1ccd0e770573f3a12dc`. The all-parties notice refinement remains pending validation.


Rule 37B's all-parties archive notice passed Lean in [run #52418411839](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418411839), commit `b5e588f2b2cea6d4bac10e9ee68366d5569c3a2a`. Pages found stale source-line references in the TrialAndRemedialModels provenance after Rule 37B regression examples shifted later declarations; 303 offsets were regenerated in `5bbb8363f99f588f8202c726832e03cff4cf9a00`. The refreshed provenance check is pending.


## Rule 38 subpoena and commission-record corrections — 29 December 2026

Rule 38 witness subpoenas now require registrar issue and 1–4 named witnesses; document and thing production both require Form 16A and trial production particulars; both require return after inspection/copying/photographing. Commission records now permit narrative recording or a transcript/mechanical record certified by both transcriber and commissioner, and require the commissioner to return the record with certificate for inclusion in the case record. Positive/negative regressions added. Source: `Uniform-Rules-of-Court.md:3257–3383`. No declaration count change (3,018); provenance refreshed. Validation pending.


Rule 38 subpoena issuance/count, Form 16A production and return, and commission-record alternatives/mandatory return all passed Lean in runs #52419075749 and #52419045593. The 683-row provenance refresh passed in #52419104319. Source documentation Pages checks are still running.


Rule 38 privilege handling now requires the registrar not to permit inspection/copying/photographing when privilege is claimed, in both document and thing production routes. Positive/negative regressions added. No declaration count change (3,018); provenance refreshed. Code commit `c9b9768ccd48a987da2fea7bdc0d1d9ff8349434`; validation pending.


Rule 38 privilege-protection predicates passed Lean in [run #52419350766](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419350766), and the refreshed provenance check passed in [run #52419373346](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419373346). Source baseline, semantic register, matrix and boundary Pages checks remain in progress.


### Record Rule 38(8) certificate source correction

Rule 38(8) now requires the commissioner-return certificate to be signed by the commissioner and to state that it records the evidence given before the commissioner. Both commission-record models enforce both elements; negative regressions cover missing signature and missing content. Source: `Uniform-Rules-of-Court.md:3257–3383`. No declaration count change (3,018); provenance refreshed. Validation pending.


Rule 38(8) signed-certificate requirements passed Lean in runs #52419599445 and #52419629968; the refreshed provenance passed in #52419656018. Source baseline, semantic register and matrix Pages checks remain in progress.


Rule 38 privilege protections are now distinct by subject: documents prohibit inspection/copying; things prohibit inspection/copying/photographing. The thing route has positive and negative regressions. No declaration count change (3,018); provenance refreshed. Code commit `0e83aaa253c14e23a29e5d6b9bc62348f04a8ada`; validation pending.


Rule 38 return triggers are now method-specific: document return follows inspection/copying; thing return follows inspection/copying/photographing. The shared predicate was removed and thing-return positive/negative tests added. No declaration count change (3,018); provenance refreshed. Code commits `e52fd56fbddf69339c80b7b3bb075d4075c19848` and `73ae273c0f8a97dbedba420be6246ea0eadd3383`; validation pending.


## Rule 39 trial procedure and record audit — 29 December 2026

Rule 39 now distinguishes the liquidated-demand no-evidence default from a court order requiring evidence; limits the pleading-default bar to set-down and proved default; maps counterclaim/third-party roles; encodes opening-outline, absolution-address and one-advocate rights; preserves split-onus cross-examination, re-examination and later recall; and requires recorder oath, record certification/filing, transcript preparation/certification/filing and the deemed-correct default. Magistrates' court transfer now requires consent, written application through the registrar and jurisdiction. Costs penalties require undue prolongation by one of the specified forms of conduct. Source: `Uniform-Rules-of-Court.md:3430–3568`. No declaration count change (3,018); provenance refreshed. Lean validation pending.


## Rule 39 closing addresses and transcript application — 29 December 2026

Closing addresses now follow plaintiff then defendant after both cases close; any plaintiff reply must follow the defendant's address, be limited to matters arising, and involve at most one advocate. A Rule 39(19) party application no longer compels the judge to order transcription; prescribed fees attach only when transcription is ordered and a copy is sought. Positive/negative regressions added. Source: `Uniform-Rules-of-Court.md:3430–3568`. No declaration count change (3,018); provenance refreshed. Lean validation pending.


### 29 December 2026 — Rule 39 deterministic regression fixture

One private `Rule39TrialProcedure` fixture definition was added to support deterministic record-update tests; the provenance inventory now includes it and the guard script expects 3,019 declarations across seven modules. Code commit `5feb2512cf5e1b29978d55d6c44ce745df87e222`; provenance `92bcc2b296eaa7a19c1261b1c8c7fbb5f16417fd`; guard `13023e9b7a1fc8dee314c4d503dfdda64e82956d`. Validation pending.


Rule 39's trial procedure and record regressions passed Lean in [run #52421688628](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52421688628). Earlier failures were due to the derived default fixture not reducing and a theorem projection; an explicit private fixture and corrected projection resolved them. The 3,019-declaration provenance/guard check passed in [run #52421757902](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52421757902). Final Pages boundary check remains in progress.


### 29 December 2026 — Rule 40 model expansion

Added a detailed Rule 40(1)–(5) application/practitioner lifecycle model and refined Rule 40(6)–(7) opponent/cost predicates. Declaration inventory is now 3,030 across seven modules; provenance and guard updated. Source proof and Lean validation pending.


## Rule 40 detailed formalisation — 29 December 2026

Rule 40(1)–(5) now has a detailed eligibility, continuation, referral, practitioner appointment/replacement, financial qualification, fee-free process, indigent-heading, roster and practitioner-conduct model. Rule 40(6) opponent applications are modelled as on-notice procedures with discretionary outcomes; Rule 40(7) costs priority is sheriff first, then taxed practitioner fees, pro rata only when insufficient. The older coarse practitioner-control predicate now requires judicial leave only when withdrawal/settlement/compromise occurs. Source: `Uniform-Rules-of-Court.md:3569–3659`. Inventory 3,030; provenance and guard updated. Lean validation pending.


Rule 40's expanded formalisation passed Lean in [run #52423096451](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52423096451). The 3,030-declaration provenance check passed in [run #52422972116](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52422972116); the count guard is updated. The initial duplicate provenance rows were corrected by restoring the prior section structure and reconciling declarations. Remaining source documentation Pages checks are in progress.


## Rule 41 withdrawal, abandonment and settlement — 29 December 2026

Withdrawal notice is now required in every case; consent or leave applies only after set-down. Costs undertakings have court-order effect, taxation is on request, and absent an undertaking the other party may apply on notice for costs. Abandonment effect is subject to the abandonment and costs provisions apply mutatis mutandis. Settlement judgment requires a written/signed unperformed settlement, proceedings not withdrawn, five days' notice and the court's discretionary power. Source: `Uniform-Rules-of-Court.md:3660–3694`. Inventory remains 3,030; provenance refreshed. Lean validation pending.


Rule 41(4) settlement enforcement is now distinct from the Rule 41(3) notification trigger: an agreement to postpone or withdraw no longer suffices; the model requires a written, signed, unperformed settlement, proceedings not withdrawn and five days' notice to all interested parties. Added a negative regression and refreshed provenance. Source: `Uniform-Rules-of-Court.md`, Rule 41(3)–(4), lines 3680–3694. Lean validation pending.


### 29 December 2026 — Rules 43–44 procedural boundary audit

Rule 43's service model was too permissive: it allowed service on an attorney even where the respondent was unrepresented. It now requires sheriff service, or service on the attorney of record only where the respondent is represented. The hearing model now separates the registrar's prompt referral, the applicant's 10-day notice, and the respondent's 10-day notice unless the respondent is in default. The variation model now requires both the material-change/inadequate-contribution trigger and use of the same procedure. Added positive and negative tests for service, hearing notice and variation. Rule 44's current model was checked against the directly documented text: personal service unless court-authorised alternative, and continuation permission limited to postponed undefended divorce/nullity claims even where evidence has already been given. Refreshed 899 RuleSpecificModels provenance references. Source exclusively `Uniform-Rules-of-Court.md:3856–3927` for Rules 43–44; no outside source introduced. Lean validation pending.


### 29 December 2026 — Rule 45(2), (3) and (7) execution-sequence audit

Found three defects in the Rule 45 model. Rule 45(2) now permits the source's actual exclusion route: specified untaxed costs not taxed and not supported by an allocated bill lodged with the sheriff before sale must be excluded from the sheriff's account and distribution plan, rather than treating taxation/lodgement as an absolute prerequisite to the later distribution model. Rule 45(3) now models the procedural sequence: demand satisfaction first; only on non-satisfaction demand sufficient movable property be pointed out; search if sufficient property is not pointed out; inventory attached property; and give written notice plus inventory where attachment followed a non-personal satisfaction demand unless whereabouts are unknown. Rule 45(7) now rejects an electronic-platform auction that is not simultaneous with a physical auction. Added positive/negative boundary tests. Refreshed 615 RuleSpecificModels provenance offsets. Source exclusively `Uniform-Rules-of-Court.md:3928–4177`; no outside authority used. Lean validation pending.


### 29 December 2026 — Rules 46–48 further source audit

Rule 46: separated a reasonable reserve-price stipulation from a written no-reserve agreement; ensured the notified-creditor failure alternative retains conditional local-authority/body-corporate notice; made electronic auction use conditional on simultaneous physical auction; and corrected the Rule 46(14)(b)(ii) exception so a 15-day inspection period is required unless all writ parties signify written agreement to the plan. Added positive/negative distribution inspection regressions.

Rule 46A: expanded the model to cover respondent opposition/submission alternatives, affidavit content and deadlines, the registrar's roll placement, conditional postal/fax addresses, all Rule 46A(8) powers, good-cause condonation, the no-other-satisfactory-means condition for primary-residence execution, all nine reserve-price factors, and the five-day sheriff report's required contents and subsequent court order. The model now separates powers from actual condonation events. Further boundary tests remain outstanding.

Rule 47A's separate legal-aid exemption predicate was verified against its direct source text. Rule 48's detailed stated-case and submissions lifecycle was checked against the direct source text. Provenance refreshed (614 RuleSpecificModels line references). Source used exclusively: `Uniform-Rules-of-Court.md:4187–4795`. Lean validation pending.


### 29 December 2026 — Rule 49(1)(d)–(e) and (6)(a) audit

Added a distinct leave-application set-down model: the registrar arranges the date and gives written notice; the trial judge hears the application if available, otherwise another judge of the same division. Added positive and negative judge-allocation witnesses. Refined current Rule 49(6)(a) to require a written set-down application to the registrar of the hearing division and to carry the required address and other-party particulars for both the appellant's 60-day route and respondent's 10-day fallback route. The lapse model now explicitly includes both appeal and cross-appeal. Provenance and the declaration guard were updated; total inventory 3,034. Sources restricted to the supplied Uniform Rules transcription and amendment instruments already documented in this repository (GN R.6975/2025; GN R.7532/2026). Lean validation pending.


### 29 December 2026 — Rules 49A–52 current-law source correction

Reconciled the current models to GN R.6975/2025 (GG 53897, effective 30 January 2026), already listed in the repository's source documentation. Rule 49A now requires the 10-day notice, both recipients for represented appellants but either registrar or DPP for unrepresented appellants, registrar set-down notice, and the conditional four-copy offline argument route. Rule 50 now matches the substituted e-Justice one-copy/offline two-copy record branches, removes the superseded 15-day two-copy service requirement deleted by GN R.6975, and makes the three additional heads copies conditional on e-Justice not operating. Rule 51 adds the section 309C 10-day/Form 25 requirement or agreed shorter period and the precise e-Justice/email and incarcerated hard-copy routes. Rule 52 now separates unchanged sections 316/318 six-copy transmission from the amended section 319 one-certified-copy/State-copy/electronic-appellant-copy route, with fee/poverty, incarceration and Circuit Local Division registrar conditions. Positive/negative Rule 52 examples added. Source restricted to the supplied Rules text and GN R.6975/2025 as already listed in `AMENDMENT_REGISTER.md`; no new source introduced. Lean validation pending.


## Integrated Lean validation — Rules 43–52

The latest integrated Lean build passed in [run #52428998758](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52428998758), commit `c34f02e22525ce911c4e46382e96b625f32949e8`. The provenance inventory and declaration guard reconcile at 3,036 declarations. This validates compilation and the included regressions for the recent Rules 43–52 corrections; it does not close the full Rule-by-Rule audit. Rule 46A still needs broader positive/negative boundary examples; Rule 50's newly expanded conditions need dedicated scenario coverage; and all rules remain subject to clause/version/source-chain reconciliation and independent review. Only sources already present in the repository's Uniform Rules source documentation are in scope.


## Rules 59–61 refinement — 29 December 2026

Rule 59 now expressly models language-pair scope, qualified sworn-translator certification, examination in both translation directions, six-month recency, other proof to the court, enrolment, inter-division notification/address, and prescribed oath/affirmation and judicial endorsement. Rule 61(2) is now a discretionary power rather than a mandatory inquiry on a reasonable request. Negative and positive boundary tests added. Exact source: `Uniform-Rules-of-Court.md:5735–5810`. No external source added. Provenance refreshed; Lean validation pending.


Rule 62(4) source-proof refinement: the applicant/plaintiff's hearing bundle must be collated, consecutively numbered and suitably secured, with a complete index prepared and delivered no later than five days before hearing. The Rule 62 model now encodes this trigger and deadline and has negative boundary tests for a four-day interval and a missing index. Source: `Uniform-Rules-of-Court.md:5811–5845` only.


Rule 63 source-proof refinement: the recognised subrule (2)/(2A) routes are now kept distinct from the discretionary subrule (4) actual-signature acceptance power. Recognised authentication requires execution outside the Republic, foreign-place authentication by signature and seal, or a no-seal certificate under signature. The special power-of-attorney exception retains the source's historical place-name “Swaziland” and two competent witnesses. Added a no-seal negative test and a witness that subrule (4) acceptance power is not automatic. Source: `Uniform-Rules-of-Court.md:5846–5915` only.


Rules 64/64A source-proof refinement: the registrar's power to authorise destruction after the specified three-year and undisposed/unwithdrawn conditions is distinct from the registrar actually authorising it; the conditions confer discretion and do not compel destruction. The Rule 64A transfer duty is scoped to minutes of evidence and proceedings in criminal cases and arises 30 years after disposal. Source: `Uniform-Rules-of-Court.md:5916–5930` only.


## Rule 39 trial sequence and record corrections — 29 December 2026

The Rule 39 audit corrected the discretionary onus ruling, split-onus sequence and third-party evidence ordering; made the specific-recording obligation conditional on a court direction; added court-selected recording means and recorder officer/oath status; narrowed judgment after defendant non-appearance to the burden actually discharged; and required undue prolongation by the successful party for a costs penalty. The defendant's reply on an absolution application is constrained to matters arising. Provenance refreshed. Sole source: `Uniform-Rules-of-Court.md:3430–3568`. Validation pending.


Rule 39 source-bound corrections passed Lean in [run #52433462766](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52433462766). The 266-reference provenance refresh passed in Pages run #52433576900. Rule 39 remains partial pending the remaining edge cases and full audit of all subrules; the model is not certified complete.


## Rule 40 indigent-litigant lifecycle and costs waterfall — 29 December 2026

Corrected the mandatory registrar referral, advocate nomination/acting chain, discretionary replacement nomination, roster-rotation qualification, practitioner gratuitous duty and judge-leave restriction, opponent's application right, and optional fee inclusion with sheriff-first/taxed-practitioner/pro-rata payment order. Added the full Rule 40(2) three-document gate for fee-free process. Sole source: `Uniform-Rules-of-Court.md:3569–3659`. Validation pending.


## Rule 41 withdrawal, abandonment and settlement corrections — 29 December 2026

Corrected permissive costs application and request-based taxation, court-order effect of a costs undertaking, the legal effect of partial abandonment, and the requirement to notify all interested parties at least five days before a settlement-judgment application. Added boundary regressions. Sole source: `Uniform-Rules-of-Court.md:3660–3694`. Validation pending.


Rule 42 remains partial. Its source proof and Lean predicate/tests are limited to the direct source text in `Uniform-Rules-of-Court.md:3835–3855`; no external source was added. Outstanding: source-image and full amendment-chain proof within the supplied source documentation, complete adversarial tests, and independent procedural-law review.


Rule 43 remains partial. New Rule 43(5) order-purpose model and positive/negative tests use only `Uniform-Rules-of-Court.md:3856–3914`. Outstanding: complete source-version evidence contained in the repository documentation, adversarial role/deadline tests and independent legal review. No external source may be added.


Rule 45 remains partial. Added source-bound models for the specified untaxed-cost exception, the quantitative disproportionate-cost test for garnishee debt disposal, and incorporeal attachment without prior court application. Source: `Uniform-Rules-of-Court.md:3928–4177` only. The source itself identifies Rule 45(12)(h)–(k) as repealed; no reconstruction is permitted. Outstanding: full clause-level audit and regressions, Rules 46/58 interaction proof, source-version evidence within existing documentation and independent review.


## Latest Rule 41A–45 validation

Rule 41A passed Lean in run #52501813218. Rule 42 and Rule 43 passed Lean in run #52501862309. Rule 45's new subrule (2), (8) and (12)(f) models passed Lean in run #52502283566. Provenance/site validation is pending after reconciling the declaration inventory and checker count to 3,062. All source claims remain bounded to the repository's direct Uniform Rules source documentation; no new external source is used.


Rule 45 additional edge models now cover the conditional sale-day undertaking, Rule 45(9) lien inspection power and the Rule 45(12)(b) creditor show-cause right. Six declarations are provenance-indexed; Lean validation pending. Sole source: `Uniform-Rules-of-Court.md:3928–4177`.


Rule 46A remains partial. New source-bound models cover applicant notice content, additional-party service direction, court-initiated/affected-party conditions of sale and the conditional highest-bid sale after reserve-price failure. Eight declarations are provenance-indexed. Sole source: `Uniform-Rules-of-Court.md:4491–4689`. Outstanding: full integrated Rule 46/46A execution-sale, sale/eviction/transfer interaction and adversarial testing, plus independent review. No external source may be introduced.


## Rule 45 and Rule 46A validation

Rule 45's additional edge models passed Lean in run #52502896641. Rule 46A notice, service, conditions-of-sale and highest-bid models passed in runs #52503203279 and #52503246085. The provenance inventory has been expanded to 59 Rule 45 and 28 Rule 46A declarations; Pages validation is pending on runs #52503375046, #52503386088 and #52503399944.


Rule 46(4)(a) now expressly constrains entry to ascertain improvements and their condition; locksmith use requires the property/building/structure to be locked and reasonable access attempts to have failed. Two declarations are provenance-indexed. Sole source: `Uniform-Rules-of-Court.md:4187–4490`. Rule 46 remains partial pending full subrule and Rule 46A interaction review.


Rule 46 now separately models the good-cause sale-venue exception and Rule 46(8)(d) linkage, written amendments to conditions of sale delivered to the sheriff at least 25 days before sale, transfer's as-if-owner legal effect, and distribution-plan notice/inspection at both offices. Eight declarations are provenance-indexed. Sole source: `Uniform-Rules-of-Court.md:4187–4490`. Lean run #53000989164 and Pages/provenance/source/browser run #53001041079 passed.


Rule 46(4)(a) sheriff-entry/locksmith refinement passed Lean in run #52503595350. The full declaration inventory reconciled to 3,086 and passed Pages/provenance validation in run #52504130534. The further Rule 46 venue, written-condition-amendment, transfer-effect and plan-inspection models are awaiting the next Lean/Pages cycle.


Rule 47 and Rule 47A now have positive/negative regression coverage for each encoded route, including the optional-not-automatic court application, reasonable-time remedy, registrar amount/form/increase powers and legal-aid exemption/court-direction exception. Rule 47 remains partial. Sole source: `Uniform-Rules-of-Court.md:4690–4735`. Provenance total now 3,087; Lean/Pages validation pending.


Rule 48 now has an integrated positive/negative regression matrix for notice, stated case/R100 threshold, optional submissions/report sequence, new-ground scope, further-information circulation, judicial powers and costs discretion. Source: `Uniform-Rules-of-Court.md:4723–4795` only. Rule 48 remains partial pending source-version proof within existing documentation, Rule 70 interaction review and independent legal review. Provenance total 3,088; validation pending.


## Rule 47–48 validation

Rule 47/47A positive and negative regressions passed Lean in run #52504895152. Rule 48 integrated clause regressions passed Lean in run #52505047337. The declaration inventory/checker is reconciled to 3,088; Pages/provenance validation is in progress on runs #52505121659 and #52505138821.


Rule 49(6)(a) now separately requires an actually noted cross-appeal before the respondent uses the 10-day fallback to set down that cross-appeal; the appellant's 60-day default and respondent's 10-day period are also tested. Source boundary remains the existing repository Rule49 documentation only; no new sources added. Rule 49 remains partial.


## Rules 46–49 latest validation

Rule 46 passed Lean for inspection, sale venue, conditions amendments, transfer effect and distribution-plan inspection. Rule 47/47A and Rule 48 regression matrices passed Lean. Rule 49's respondent cross-appeal fallback passed Lean. The current inventory is 3,090 declarations; final provenance validation after correcting the Rule 49 module assignment is running as Pages #52506083823.


Rule 49A(1)(b) record-copy and fee/poverty obligations are now gated to section 315(3) full-court appeals; appellant copy requests require either prescribed-fee payment or a final registrar poverty decision authorising free supply. Two declarations are provenance-indexed. Sole sources: `Uniform-Rules-of-Court.md:4986–5041` and the already documented GN R.6975 current-version summary in `CURRENT_RULE_SOURCE_BASELINE.md`. Rule 49A remains partial.



## Strict source boundary and Rule-by-Rule closure — 29 December 2026

Only sources already included directly in the repository's Uniform Rules source documentation may be used for this continuation. No new external authority is to be introduced. If a question of current wording, commencement, amendment, exception or transition cannot be answered from that documented set, retain it as an explicit unresolved source gap. Do not use general legal knowledge or inference to manufacture a source-backed proposition.

The current matrix remains 90 Partial, one Repealed, zero Complete. All 91 identifiers have a typed model entry, but this is not exhaustive formalisation. Closure requires clause-by-clause traceability, semantic branch coverage, positive/negative/boundary tests, cross-rule consistency, exact provenance, integrated Lean and Pages checks, documented source/version resolution and independent legal review. Every active Schedule form must pass its own source-to-field audit. No Rule is to be promoted solely because Lean compiles.

Rule 49A(1)(b) applicability and appellant-copy fee/poverty conditions have been refined and passed Lean in run #52506427087. Provenance offsets were refreshed in commit 7915d7e8a357fba19bed01dd01b79002033588dc; Pages validation is running in #52508393758. Rule 49A remains Partial. Immediate queue: finish its remaining branches/version reconciliation; close Rule 49; then proceed sequentially through every remaining Rule and active form, updating the code and all evidence registers together.


### Rule 49A(2) — appellant and DPP written-argument duties

The supplied Rule 49A(2)(a)–(c) text imposes written-argument duties on behalf of both the appellant and the Director of Public Prosecutions. The current predicate previously represented these as one undifferentiated set of booleans, which could accept a model where one party's deadline or content obligation was absent. Replaced those fields with separate appellant and DPP deadline, record/authority-reference and list-of-authorities fields. The filing branch now expressly requires e-Justice filing when operational, or four copies filed simultaneously when it is not operational, consistent with the current-version summary already in CURRENT_RULE_SOURCE_BASELINE.md. Added positive, missing-DPP-deadline, missing-DPP-content, valid offline and invalid offline regressions. Sole source set: the supplied Rule 49A(2)(a)–(c) transcription and the already documented Rule 49A current-version note; no new source introduced. Code commit 290443cdcf766538e65856410c0c5eafda05735e; provenance refresh b4185d0165590c8fbe1dc3bb0e60e644933435f1. Lean and Pages validation pending. Rule 49A remains Partial.


Rule 49A(2) now separately models appellant and DPP argument deadlines, record/authority references and authority lists; offline filing requires four copies simultaneously. Lean passed in run #52508863971. Provenance now includes the new fixture declaration; current inventory 3,093. Pages validation is pending.


### Rule 49A(1)(b) — fee or final poverty determination

The current Rule 49A record-and-fee predicate had compressed two legally distinct routes into one boolean ("fee paid or registrar finds unable to pay"). That admitted an under-specified poverty route without separately requiring the registrar's decision to furnish copies without a fee and the finality expressly recorded in the repository's Rule 49A source documentation. Replaced it with an explicit disjunction: prescribed fee paid; or registrar considers the appellant too poor, decides to furnish without fee, and that decision is final. Added positive tests for each route and negative tests for a non-final poverty decision and for neither route being satisfied. The section 315(3) full-court applicability gate remains. Source set is restricted to the Rule 49A(1)(b) text and existing current-version note already in the repository; no new source introduced. Code commits e366d4359c499c33981d3b48d073c10d53e084d3, 08f18f003f053d860b9f97cd0d979c4456c7e9dd and 5da755ffee3e6653ad6ca9375bfa4e69c7b34e68; provenance refresh d31ffe782f1ae74fb9c083d1b336b7748fbd555a. Lean and Pages validation pending.


### Rule 49A(4) — attorney-specific record responsibility

The supplied Rule 49A(4) text places responsibility on the appellant or attorney, but transfers it to the Director of Public Prosecutions where the appellant is not represented by an attorney. The current model had used the broader legalRepresentativeExists fact, which did not faithfully encode the source's attorney-specific trigger. Added appellantRepresentedByAttorney and made that the responsibility branch condition, independently of the representative-existence fact used for the notice route. Added positive and negative tests for both branches, including the case where a legal representative exists but the appellant is not represented by an attorney. Sole source: supplied Rule 49A(4) text in Uniform-Rules-of-Court.md; no external source introduced. Code commits 02ab67a09f5d2e2a84416d60d66e652476ebad31 and a7d44717da85b0bf5d283011b5678d268ec9d914; provenance refresh 625466336c818d567ddcf90aa7bec14c61f20b0b. Validation pending.


### Rule 49A(1)(a) — represented and unrepresented notice regressions

Added direct boundary tests for the current notice predicate: represented-appellant notice to both registrar and DPP; failure when either recipient is omitted; the unrepresented either-recipient route with residential/postal address and email where available; missing-address rejection; and the 10-day maximum. The tests use only the supplied Rule 49A source text and existing current-version note. Lean validation pending in run #52510326784 (commit f5bcca813a29d97480eac3a54fbbdcf278b8399e). The model remains partial pending remaining Rule 49A branch/version reconciliation and legal review.


### Rule 49A(1)(b), (3) — record and set-down regressions

Added further positive/negative boundary coverage for the section 315(3) record route and the registrar's set-down duty: the record/fee predicate is inapplicable outside that route; it rejects omission of registrar preparation or State supply within the route; set-down requires both assignment of a hearing date and written notice to the DPP and appellant/representative. These tests use only the supplied Rule 49A text and the current-version summary already documented in the repository. Lean validation pending in run #52510507100 (commit 25be1145498762fc8410799935de1bfadb0b44eb). Rule 49A remains Partial pending full version reconciliation and review.


- [x] Rule 49A notice, record, set-down, written-argument, fee/poverty and attorney-specific responsibility regression batch passed Lean in [run #52510507100](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52510507100), commit `25be1145498762fc8410799935de1bfadb0b44eb`. The source/legal-consistency and exact provenance Pages check passed in [run #52510567587](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52510567587), commit `214dfde34f89c6df582421b6df2da5e04874f336`. Later documentation-only Pages checks are running; no additional model declarations were added in this test batch. Rule 49A remains Partial.


### Rule 50(4)(a)–(b) — numerical set-down windows and respondent fallback

The current Rule 50 set-down model previously encoded the appellant's 40-day and respondent's pre-expiry 60-day windows as bare propositions. It also applied the notice/address particulars only to the appellant route, despite subrule (4)(b) permitting the respondent to apply “in like manner”. Replaced the boolean timing facts with elapsed-day fields and encoded the appellant's ≤40-day window and respondent's <60-day window. The respondent route now also requires that the appellant has not applied and that the same notice-to-all-parties and representation-sensitive address particulars are satisfied. Added two theorems deriving these exact conditions from the integrated predicate. Sole source: supplied Rule 50(4)(a)–(b) text in Uniform-Rules-of-Court.md; the current-version note already in CURRENT_RULE_SOURCE_BASELINE.md confirms the retained 40-day appellant and optional respondent fallback. No new source introduced. Code commits cd456c5a862f8314746641e1df9a2fb52353e999 and 6ae3507d5c7ead206cffb75c888dd4f14e10a7dd; provenance refresh 21b5770e99ab97c7ec85d8d05505e0b3b5c7d96f; exact-count guard update f4e54536488873405580529f48abfe9a68306605. Validation pending.


- [x] Rule 50(4)(a)–(b) appellant/respondent set-down timing and the respondent's “in like manner” notice/address obligations passed the integrated Lean build in [run #52511102435](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52511102435), commit `6ae3507d5c7ead206cffb75c888dd4f14e10a7dd`. Exact 3,095-declaration provenance and source/legal-consistency checks passed in [run #52511177395](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52511177395), commit `f4e54536488873405580529f48abfe9a68306605`. Rule 50 remains Partial; its remaining prosecution/lapse timing, cross-appeal deadline edges, current/historical source reconciliation, other exceptions and independent review remain open.

## 29 December 2026 — Rule 50 prosecution and hearing allocation checkpoint

**Status: In progress; all new code awaits CI validation.**

Commit 8160d1d2ffea59e717b5cee474fe31d8e4e018d2 adds 13 declarations to lean/RuleSpecificModels.lean. The model now explicitly represents the 60-day appeal prosecution/lapse rule; automatic prosecution of a duly noted cross-appeal; the 20-day post-lapse cross-appeal hearing-date application exception; the Rule 50(7)(a)–(c) precondition to registrar set-down; the 40-day hearing lead time and written-consent exception; the 20-day written notice to parties and originating clerk; and reciprocal set-down effect.

The sole legal text used is Uniform-Rules-of-Court.md:5042–5165, read with the current Rule 50 version summary already in docs/CURRENT_RULE_SOURCE_BASELINE.md. No new source has been introduced.

The provenance index and exact-count guard have been updated to **3,108 declarations**. The new Lean build, unfinished-proof/axiom guard, exact provenance check and Pages validation have not yet been observed; this checkpoint must not be represented as validated until the relevant workflows pass on the exact commits.

Rule 50 remains **Partial**. Open work includes full record-content and current/historical copy-route reconciliation, heads-of-argument deadlines and copies, urgent directions, exception and boundary tests, amendment/version proof and independent practitioner review.

## 29 December 2026 — Rule 50 record delivery and omission checkpoint

**Status: In progress; CI validation pending for commit acf9f235745847ffd05a4e712a76d0f4c0256c41.**

Eleven declarations extend the Rule 50 model to current e-Justice/offline record delivery, additional offline copies on registrar request for appeals heard by more than two judges, record completeness/index/certification/format, formal-document omissions subject to the merits exception, written party agreement for other non-merits portions, the court's power to call for the whole original record, and the point-of-law special-case route. Provenance and exact-count guard are updated to 3,120 declarations.

Only Uniform-Rules-of-Court.md:5042–5165 and GN R.6975/2025 already recorded in the repository source documentation were used. No new source has been introduced. Rule 50 remains Partial pending CI, deeper negative/boundary tests, heads-of-argument/urgent-direction closure, historical source reconciliation and independent review.

## 29 December 2026 — Rule 50 heads and urgent-direction checkpoint

**Status: In progress; CI validation pending for commit 5259976af2dc2a58b68dd8b46022b73c2a3a0d10.**

Eight declarations model the appellant's 15-day and respondent's 10-day heads/authorities deadlines, conditional three additional registrar copies for each party only when e-Justice is unavailable, and the Judge President's discretionary urgent-treatment direction with consultation and disposal time/manner requirements. Provenance and the exact-count guard are updated to 3,128 declarations.

Only the supplied Rule 50 transcription and GN R.6975/2025 already included in the source documentation were used. No new source has been introduced. Rule 50 remains Partial pending CI, negative/boundary tests, historical source reconciliation and independent review.

## 29 December 2026 — Rule 50 semantic precision correction

The Rule 50 heads model now requires at least three additional registrar copies for each party when e-Justice is unavailable, without treating the absence of an electronic-system copy requirement as a prohibition on voluntary copies. The formal-document omission predicate now requires non-merits formal documents to be omitted and retains the merits exception. Added the corresponding theorem. Code commit ab751cc0c188ffad089b6a52249e4dd10e5fae76; provenance/count guard updated to 3,129 declarations; CI pending. Rule 50 remains Partial.

The initial Lean run for the formal-document-presence refinement identified five incomplete test fixtures, not a predicate/proof failure. The fixtures were corrected to initialise formalDocumentPresent consistently with their omission scenarios in commit 9081b032abb9426f0fe267ef76c3d7f9b78bc25f. Revalidation is pending; no success is claimed until it passes.

## 29 December 2026 — Rule 50 final source-fidelity refinements

Record format now states A4 standard paper and double spacing; other omitted record portions require written consent signed by or on behalf of the parties and filed with the incomplete record; urgent directions include appeal prosecution time and manner. Added positive/negative heads deadline and conditional-copy witnesses. The Lean projection/minimum-copy defects were corrected in commits 24f9ba29afd69821714b80c8ab5aa83ab98eaac2, deda78087a874590cdaf020592be4ff4e4bb34f6 and a7396d72d876bbceb8bdd9add70db9429a4feb2f. Exact declaration inventory remains 3,129. Revalidation is pending. Rule 50 remains Partial.

## 29 December 2026 — Rule 50 validation disposition

The Rule 50 extension through current record-format/omission, heads-of-argument, conditional-copy and urgent-direction refinements passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52516223274](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52516223274), commit a7396d72d876bbceb8bdd9add70db9429a4feb2f. Exact declaration provenance, legal-source consistency and Pages/browser checks passed in [run #52516270021](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52516270021), commit dbc283149ac745d182a609a3a7e4aeb20afada63. The exact inventory is 3,129 declarations. Rule 50 remains Partial: the compiler and current targeted regressions do not close full historical source/version reconciliation, all exception and timing edges, or independent practitioner review.

## 29 December 2026 — Rule 49A(1)(c) versioned routing disposition

Six declarations preserve the historical Witwatersrand Local Division routing and its two notification outcomes while excluding that historical route from the current version from 30 January 2026. Positive historical tests and negative current/wrong-division cases are included. Code commit 286bfef23d2736b5692c7daf7a6ff620b86070f2; provenance and exact-count guard updated to 3,135 declarations; CI pending. Rule 49A remains Partial.

## 29 December 2026 — Rule 49A routing proof correction

Initial Lean validation exposed three failed match-reduction proofs in the version-tagged Rule 49A(1)(c) model. Replaced the rewrites with explicit simplification under the version equality and a named historical-route premise. Commit 792bb9c2bbbbc9ecbf79f89d8ae6c63465362945; revalidation pending. No declarations were added or removed; the exact inventory remains 3,135.

## Handover figures not reconciled to the live repository

The prior handover's 720 source-unit / 394 accepted / 326 unresolved counts, 676-row generator input and 93-row ActRule crosswalk / 75 unmapped rows could not be located in the current repository tree or searchable repository text. They are not accepted as verified current inventory. The canonical project plan in this repository is M0–M9 followed by A1–A8; M0's current object index covers 91 Rule identifiers, 38 active forms, 123 amendment rows and nine Division indexes. M0 remains In progress. The handover figures remain an explicit reconciliation blocker until their exact artefacts can be identified; do not fabricate or backfill them from unrelated inventories.

## 29 December 2026 — Rule 49A(1)(b) statutory dependency boundary

Three declarations now preserve the express Criminal Procedure Act s 316(5)(b) condition as an opaque premise for the section 315(3) record route. No contents of that external Act were imported. The GN R.6975/2025 §9(b) deletion of Rule 49A(1)(c) is recorded as the reason the former Witwatersrand routing is historical-only from 30 January 2026. Commit 478ce20cb1a97efedc447a3833d73351b58c4607; provenance/count guard updated to 3,138; CI pending. The external statutory dependency remains an explicit unresolved limitation under the source boundary. Rule 49A remains Partial.

## 29 December 2026 — Rule 51 current-version implementation checkpoint

Eleven declarations extend Rule 51's current-version model across set-down actor/day, record responsibility, both-party arguments, conditional four-copy offline filing, section 309C(9) notice recipients and shorter-period agreement, e-Justice/email delivery and incarcerated hard-copy service. Code commit fd1837fc191cdf0c28816a31fdb6feeff10508af; provenance index commit 72d206382784e0b6a5112b2bc11ce2fbbc2f5a36. The exact inventory is expected to be 3,149 declarations. Lean and Pages validation are pending. Rule 51 remains Partial.

## 29 December 2026 — Rule 51 provenance de-duplication

Removed a redundant Rule 51 provenance block after the exact checker identified duplicate entries already present in the current-appellate/Rule 53 module groups. Existing Rule 51 declaration rows remain indexed. Commit d6b668b42aedc6d85e9659731c59ba06abf0b67e; inventory remains 3,149; Pages revalidation pending.

## 29 December 2026 — Rule 51 section 309C hand-delivery correction

The source preserves Rule 51(5)(b)(i) hand-delivery to both recipients with proof of receipt marked on a copy retained by the registrar; GN R.6975/2025 substitutes only subparagraph (ii) with the e-Justice/email route. The prior model wrongly required electronic/email delivery in every case. Two fields, a proof theorem, hand-delivery positive/negative witnesses and explicit 10-day/shorter-agreement tests now restore the correct alternative. Code commit ea9dd7eeec502d1a5f14b90184067f09a8614786; provenance commit ce6acc0aa7b529c7fd1d94af0459cd7d3d94d1e6; exact-count guard 3,151 in aea806d0f0500fd38afa415d9952894ecd178fa5. Lean/Pages pending. Rule 51 remains Partial.

## 29 December 2026 — Rule 51 integrated and historical compliance gates

The current Rule 51 model now has an integrated predicate spanning set-down, record responsibility, written arguments, general notice service and section 309C notice. The pre-2026 baseline has explicit set-down and representation-sensitive record-responsibility theorems. Code commits 6fee0c5e7517c9765f3808639d6892cc14bd1983 and 9de3217009af59a3e8af46a1fd350d2a92442ba5; provenance commit 242c734bfea52c7a673060699704d8b81422d715; exact-count guard 3,155 in e2765ce49e577f3054b1995862ff676e29f57ac2. Latest hand-delivery correction is still awaiting CI. Rule 51 remains Partial.

## 29 December 2026 — Rule 51 validation disposition

The Rule 51 current/historical model, including the hand-delivery/proof-of-receipt alternative, numeric 10-day notice and shorter-agreement route, passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52518069136](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52518069136). Exact declaration provenance, legal-source consistency and Pages/browser checks passed in [run #52518390270](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52518390270). Current inventory: 3,155 declarations. Rule 51 remains Partial pending full amendment-chain, exceptions, historical branch and independent review.

## 29 December 2026 — Rule 52 section 319 full-record boundary

Four declarations now formalise the full-record default absent appellant/State agreement, the certified sufficient abbreviated-record route, the SCA's retained power to call for the whole record, and the duty to transmit it when called for. Code commit 6d59b887732ff01aeaef6a933b6e98b2553b8d6d; provenance and exact-count guard updated to 3,159; CI pending. Rule 52 remains Partial.

## 29 December 2026 — Rule 52 fixture and validation correction

The first Lean run failed because three Rule 52 record fixtures omitted newly required fields. Commit 3114d06bbc621f94c86f94a36118b166f3a25cc completes those fields and adds positive/negative abbreviated-record and poverty/free-copy tests. Exact provenance and Pages checks passed [#52519079492](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519079492); corrected Lean run #52519279027 is pending. Inventory remains 3,162 declarations. Rule 52 remains Partial.

## 29 December 2026 — Rule 52 copy-fee fixture proof correction

Lean identified two positive fixtures that did not unfold the nested Rule52CurrentAppellantCopyFeeCompliant predicate. Their facts already satisfy the fee-paid route; the simp set now unfolds both predicates. Commit 9a86252b8938ecc32ce400ef93e0885c6b3ecabf; revalidation pending; declaration inventory unchanged at 3,162.

## 29 December 2026 — Rule 52 downstream provenance correction

The exact source checker identified Rule 53 line references shifted by Rule 52's added fields/fixtures. Refreshed 297 RuleSpecificModels declaration line references against the current source. Commit f330fb05f58a9f1b8bfea249390f89a3e7dee91f; no declaration count change; inventory remains 3,162. Pages revalidation pending.

## 29 December 2026 — Rule 52 discretionary poverty-copy boundary

Corrected an overconstraint: inability to pay does not automatically compel a free copy; the rule permits a discretionary no-fee grant. The model now permits fee payment or a free-copy grant, and requires a final registrar determination for the latter. Code commit e10ea035f83e57792e3d39017f1554c5628ecf34; provenance commit 080af713808eda289ab3c84c84da49d8795e95f9; exact count 3,163. Lean/Pages validation pending.

The Rule 52 discretionary poverty-copy predicate and the 3,163-declaration codebase passed Lean in [run #52519932147](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519932147). Exact provenance/Pages validation remains pending.

## 29 December 2026 — Rule 52 validation disposition

The Rule 52 section 319 full-record/default and SCA call-up model, together with the discretionary final registrar poverty-copy route, passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52519932147](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519932147). Exact declaration provenance, legal-source consistency and Pages/browser checks passed in [run #52520125114](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52520125114). Current inventory: 3,163 declarations. Rule 52 remains Partial pending full amendment-chain, exception and independent review.

## 29 December 2026 — Rule 53(5)(a) opposition-notice recipient precision

The supplied operative Rule 53(5)(a) says the opponent must deliver the notice of intention to oppose **to the applicant**. The existing `oppositionNoticeDelivered` field did not encode the recipient and could be satisfied by delivery to an unspecified person. Renamed it to `oppositionNoticeDeliveredToApplicant` and made the validity predicate and the 15-day extraction theorem depend on that exact proposition. No external source was introduced; the sole legal source is `Uniform-Rules-of-Court.md`, Rule 53(5)(a), within the repository's source documentation. Code commit b2c903f6792e356d58d05efd1dfe66d076c21420; provenance index remains exact, no declaration count change. Lean run #52520580845 is in progress. Rule 53 remains Partial: full historical amendment-chain reconciliation, comprehensive exception/boundary tests and independent review remain outstanding.

**Validation disposition:** Lean build and unfinished-proof guard passed in [run #52520580845](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52520580845). Exact source/provenance, legal consistency, Pages and browser checks passed in [run #52520696385](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52520696385). The recipient-specific change is validated; Rule 53 remains Partial for the separately listed legal/source/review gaps.

## 29 December 2026 — Rule 54(5) Circuit Court registrar-office exception

Source-to-model review found that the Rule 54(5) registrar-office issue requirement is expressly limited to superior courts **other than a Circuit Court**. The existing predicate required `issuedFromRegistrarOffice` unconditionally and therefore overconstrained the Circuit Court route. Added `courtIsCircuitCourt` and changed the condition to `courtIsCircuitCourt ∨ issuedFromRegistrarOffice`; existing non-Circuit Court fixtures explicitly set the new field to false. Added a Circuit Court positive witness with no registrar-office issue and a negative non-Circuit Court witness on the same facts. Sole source: GN R.7531/2026 Rule 54(5), already recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; no external source introduced. Code commit 0771ac0db18f07c3faae28a28e36169984d1ed9c; provenance commit e7fa763763459dd347ed771182a3a17a4d45cfe6; exact Lean inventory guard **3,164** in b20c655de565f0801a7383b9b5272db78d7d9bd7. Lean and Pages validation pending. Rule 54 remains Partial; complete service-method/return edge cases, form consistency and independent review remain outstanding.

## 29 December 2026 — Rule 54/Form 16B field-level alignment

Six declarations link the exact 39-field catalogue to the Rule 54 subpoena model, require the DPP contact supplement and conditional audiovisual-coordinator supplement, and constrain child-witness, substitute-service and affixing form details. Ten positive/negative witnesses added. Code commit 91474e891d23081617a38dbe912d0c8f050dfa90; provenance commit ef88dd338657a80c52ea4d4fa4a6627f34334e04; exact-count guard 3,169 in 4c2138b8fee56176b6a9d19840adb357d9dd1659. CI pending. The official Gazette form remains unchanged; the legal/form mismatch remains for independent interpretation.


## Rule 53(3)(c) — conditional transcription-cost allocation

A source-to-predicate audit found that the current 2026 Rule 53 model required the applicant to bear transcription costs and required those costs to be costs in the cause even where no transcription costs had been incurred. The supplied Rule 53(3)(c) text says “The costs of transcription, if any”, making the allocation conditional. Added an explicit `transcriptionCostsIncurred` trigger and made both allocation consequences conditional on that trigger. Added a positive no-cost example, a positive incurred-cost example, and separate negative examples for failure to allocate either consequence. The exact source is only `Uniform-Rules-of-Court.md`, Rule 53(3)(c), within the repository's source documentation; no additional source was used.

Code commit: `4b631333cdc1041cbfc3c734bd1fb8dff19e553b`. Provenance refresh: `bb9ee4c1cec7a7df7d1c278a2bc177995e090e37` (1,181 RuleSpecificModels line references refreshed). Exact declaration guard: `08fdfccfb59a5bc4f5c35ea0d01b19e1c920a95f`, now 3,165 named Lean declarations across seven modules. The preceding 3,163-declaration Lean build passed in [run #52519932147](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519932147); validation of this increment is pending. Rule 53 remains Partial.

## 29 December 2026 — Rule 54 Form 16B proof correction

Lean identified a missing explicit non-Circuit-Court applicability value in the Form 16B fixture and an off-by-one conjunction projection in the DPP supplement theorem. Both corrected in adb2c924fd7cecc9ac5d6b80ffc9daa808c1a5da; declaration inventory unchanged at 3,169; revalidation pending.

## 29 December 2026 — Rule 54 discretionary powers and core regressions

Section 121 sentence listing is now represented as a permissive court power; section 149 venue change is an application on notice by/for DPP or accused, with the court's discretion to make an order, not an automatic order outcome. Thirteen positive/negative tests cover indictment roles/costs, sentence listing, venue-change application, unpaid contempt fine execution, original production, agreed copy transmission and Circuit Court exception. Code commits 87b3d2f49eb66a880b556c518b8091e5e0655b53 and 01deaeb48dba0da7353f0e92f288f4eeefd9f04f; provenance refresh a09b37d2a0003fed2d545bade3c0a8f6729200a. CI pending; inventory unchanged at 3,169.


- [x] Rule 53(3)(c) now conditions the applicant-borne / costs-in-the-cause consequences on transcription costs actually being incurred. Four executable examples cover no costs, compliant incurred costs, and each missing allocation. The 3,172-declaration seven-module Lean build passed [run #52521737359](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521737359); exact provenance and Pages/source checks passed [run #52521908067](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521908067). The next Rule 54 amendment-model increment is in validation runs [#52521946089](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521946089) and [#52521952172](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521952172).

## 29 December 2026 — Rule 54 validation disposition

The Form 16B 39-field alignment model, its DPP/audiovisual contact supplements and the 13 Rule 54 procedural branch witnesses passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52521999357](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521999357). Exact declaration provenance, source consistency and Pages/browser checks passed in [run #52522085596](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522085596). Current inventory: 3,169 declarations. Rule 54 remains Partial pending full Gazette source proof, remaining service/return edge cases, independent interpretation of the Form 16B mismatch and practitioner review.

## 29 December 2026 — Rule 53 current record-access route proofs

Three theorems now extract the current Rule 53(3)(a)–(b) channel conditions: selected-email fallback, paid hard-copy fallback, and the applicant's permitted return channels. Nine positive/negative examples cover e-Justice, email, hard copy, unpaid hard-copy rejection, failed e-Justice availability and applicant return routes. Code commit db2a54b80a56897f527de6674b16736128a3eb46; seven-module Lean build passed [#52522409027](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522409027). Inventory is 3,175 declarations. Exact provenance/Pages validation for this code increment remains pending. Rule 53 remains Partial.


## Rule 56(1)–(2) — optional police service and criminal-evidence cross-application

A source-to-model audit identified that the original Rule 56(1) predicate encoded the police-officer service route as though it were mandatory whenever a Rule 54/55 process or document existed. The source says such process or document `may` be served by a section 329 police officer. Added an explicit `policeOfficerServiceSelected` state and changed the predicate so that only when this optional route is selected must the document be within Rules 54/55 and the server be a qualifying police officer. Added positive and negative examples proving that non-selection remains valid, selection is constrained to eligible process, and an unqualified server is rejected. Added direct examples for Rule 56(2): Rule 39 subrules (16)–(19) and (21) apply to criminal proceedings, while the cross-application predicate is not triggered for non-criminal proceedings. The sole legal source is `Uniform-Rules-of-Court.md`, Rule 56(1)–(2), and the referenced Rule 39 provisions already present in that same source document. The section 329 statutory definition is not expanded or supplemented; it remains an opaque qualification in the model. No external source was introduced.

Code commits: `58b5a0880bf8e52be0d1eb740a32d0073fef45dd` and `ca326017518c8f6ca1149e9b1604fe759b2ca6bd`. No named Lean declarations were added; regression witnesses are examples. The structure gained one explicit route-selection field. The seven-module Lean build passed in [run #52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729). The Pages/provenance check is still blocked by the separate incomplete Rule 55 provenance group; Rule 56's source locations have been refreshed. Rule 56 remains Partial pending the full Rule 39 cross-reference audit, amendment-chain proof and independent review.

## 29 December 2026 — Rule 55 all-eight-subrule coverage

Expanded Rule 55 to cover all eight subrules, including issuer/location constraints, the AG/deputy witness endorsement exception, arrest/bail, common process formalities, closing warrant list, post-deposit Provincial Division execution power, unpaid contempt fines, complete immediate circuit-town fine returns and multi-district clerk duties. Fine-return warrant date is conditional on actual warrant delivery. Twenty-one positive/negative witnesses added. Code commits 0e8fa08285cd9a96645589d3d19e2f6026843d3e, 2c16526b40582908a7973560c533cfde2f1d92d4, cdd6b15b7e2c4cd13e0dac56ba6fc32f5e08de6e and 11b654b621f54926f70867ccde11b17d88b10e2f; provenance 7bdebc465acef08fc1d8cdafd5bfc8795bfafcd4; exact count 3,177. CI pending; source-chain and independent legal review remain open.

## 29 December 2026 — Rule 55 all-eight-subrule validation

The Rule 55 eight-subrule model, common process formalities and conditional warrant-date return passed Lean in [#52523140748](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523140748). Exact provenance, source consistency, Pages and browser checks passed in [#52523413110](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523413110). Current inventory: 3,183 declarations. Rule 55 remains Partial pending historical source-chain reconciliation, circuit practice interactions and independent review.

## 29 December 2026 — Rule 55/56 Lean validation

Rule 55's eight-subrule model and 21 branch witnesses passed Lean [#52523140748](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523140748). Rule 56's optional police-service and Rule 39 criminal-evidence cross-application tests passed Lean [#52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729). Exact inventory: 3,183 declarations. Pages/source/provenance validation remains pending after the exact-count correction.


## Rule 56(1)–(2) — optional police service and criminal-evidence cross-application

The original Rule 56(1) predicate encoded the police-officer service route as though it were mandatory whenever a Rule 54/55 process or document existed. The source says such process or document may be served by a section 329 police officer. Added an explicit `policeOfficerServiceSelected` state and changed the predicate so that only when this optional route is selected must the document be within Rules 54/55 and the server be a qualifying police officer. Positive and negative examples establish that non-selection remains valid, selection is constrained to eligible process, and an unqualified server is rejected. Rule 56(2) tests confirm that Rule 39 subrules (16)–(19) and (21) apply to criminal proceedings and are not triggered for non-criminal proceedings. The section 329 qualification remains opaque; its statutory contents were not imported. Sole source: `Uniform-Rules-of-Court.md`, Rule 56(1)–(2) and the referenced Rule 39 provisions. No external source introduced. Code commits `58b5a0880bf8e52be0d1eb740a32d0073fef45dd` and `ca326017518c8f6ca1149e9b1604fe759b2ca6bd`. Lean passed [run #52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729); refreshed Rule 56 provenance and the combined Rule 55–58 source inventory passed Pages validation in [run #52523729469](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523729469). Rule 56 remains Partial pending the full Rule 39 cross-reference audit, amendment-chain proof and independent review.


## Rule 57(3) and (5) — qualified evidence and patient-disclosure safeguard

The source-to-model audit found two material omissions. First, subrule (3) qualifies supporting affidavits with “as far as possible”; the previous predicate treated familiar-witness and medical-practitioner affidavits as unconditional. The revised model records whether each category of evidence can be obtained, requires the relevant affidavits and report contents when it can, requires disclosure of a familiar witness's relationship or interest where applicable, and requires a psychiatrist/appropriately expert practitioner where one is available and practicable. Medical reports now separately account for recent examinations, observed facts, nature/extent/probable duration and reasons, and the opinion on capacity to manage affairs. Second, subrule (5) permits withholding the purpose and nature of the application only where the curator has consulted a medical practitioner and is satisfied disclosure would be detrimental to the patient's health. The predicate now requires both conditions on the withholding branch. Positive and negative tests cover the evidence-possible and evidence-unavailable branches, relationship/interest disclosure, expert availability, and consultation/detriment before withholding.

Sole source: `Uniform-Rules-of-Court.md`, Rule 57(3) and (5), within the repository's source documentation. No external authority was introduced. Code commit: `23d46c214ce4f711aaa1b67383baff96fec1129e`. Provenance refresh: `bd1f205c4520212459a94094ff0e5a99c41cba39`. Exact declaration guard: `3360ff2ab3807282859530235089a6ce13aee822`, 3,184 declarations across seven modules. Lean passed [run #52523947967](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523947967); provenance and Pages checks passed [run #52524283612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524283612). Rule 57 remains Partial: subrules (4), (8)–(11), (13)–(15) and (17), full court discretion, remaining procedural safeguards, historical source chain and independent review remain open.

## 29 December 2026 — Rule 57 cross-model tests and source boundary

Twenty-five positive/negative witnesses now cover the detailed curator application, evidence, interview/consultation, appointment/dispensation, Master referral, hearing, final order, disability extension and release paths. The supplied Rule 57 source records the GNR 1603/2022 substitution effective 1 February 2022 and repeals subrules 12 and 16. Lean passed [#52523947967](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523947967); provenance/source/Pages passed [#52524283612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524283612). Inventory: 3,184. Gazette page-image/amendment-chain proof and independent legal review remain open.


- [x] Rule 57 initial-application and release-application boundary tests were added after the earlier 3,184-declaration validated state; the seven-module build passed in [run #52524423219](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524423219). Two further named declarations in the criminal/tariff module are now included in the exact source inventory; current count is 3,186. Exact provenance/Pages validation for this count is pending.

## 29 December 2026 — Rule 58 conditional interpleader and defendant-stay correction

A source-to-predicate audit corrected four Rule 58 distinctions. First, the interpleader notice is a permissive power where the applicant faces two or more adverse claims, not a mandatory act. Second, stake security is conditional on the type of claim: money is paid to the registrar; a deliverable thing is tendered or secured; immovable title deeds are lodged if available, together with the transfer-document undertaking. Third, claimant particulars require a service address within 25 kilometres, specified simultaneously, and an email address where available. Fourth, the claimant-default bar and court remedies are powers, not mandatory outcomes, and the stay applies to a defendant-issued notice unless the court orders otherwise on application. Added three named predicates and corresponding proof boundaries. Source limited to `Uniform-Rules-of-Court.md`, Rule 58(1)–(7), and the existing Rule 6 reference in that same source documentation. Code commit `191f663d72c47b6b971c116095a46b36962ca6b8`; Rule 57 release follow-up commits `78df9a8264cc1f13457055ff788e7b1e9fc28d16`, `a08d9d0f67b9262ed376adb07692c8e61536f06`, `21008c330cb36de7143fa24b03bf8dadb6727fc4` and `2d7af3d827e905fb09848a1ca68a5974a1ddb99f`. The integrated seven-module Lean build passed in [run #52525509249](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52525509249). Current inventory: **3,191 declarations**. The Pages checker found a stale Rule 57A source line after the Rule 58 insertions; refreshed 583 RuleSpecificModels provenance references in `bb96f7e973814385dc70af35ede18280ec7b6898`; exact Pages/provenance revalidation is pending in [run #52525852217](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52525852217). Rule 58 remains Partial pending full historical source-chain, cross-rule and independent review.


## 29 December 2026 — Rule 50(4)(a)–(b) address particulars corrected to source

A direct comparison with the supplied Rule 50(4)(a)–(b) text found that the current model had imported an email-address condition not stated in Rule 50, and its represented-appellant branch did not require the appellant's own full residential and postal addresses. The source requires the appellant's full residential and postal addresses in all cases, plus the address of the attorney if represented; subrule (4)(b) allows the respondent to apply “in like manner”, carrying the same particulars. Removed the email-specific model fields from the Rule 50 structure, added explicit facts for the appellant's full residential/postal addresses and conditional attorney address, and applied that exact requirement to both appellant and respondent applications. Added two theorems deriving the required address particulars from each application route. Rule 49A's separate email-address model was not changed.

**Sole source:** `Uniform-Rules-of-Court.md`, Rule 50(4)(a)–(b), lines 5042–5165. The existing source summary was used only as an index; no external source was introduced. Code commit: `5da984e4a012c99589d789518fdc33932cd2aa83`. Provenance refresh: `269f03ae934650d917ee33a287752a6a097def3a`. Exact seven-module declaration inventory: **3,195**; exact-count guard update: `d88f806b6023d7ada08bbaf276d481cb21ec4b8d`. Lean and Pages validation pending. Rule 50 remains Partial; complete clause/version reconciliation, exception coverage, integrated timing tests and independent review remain outstanding.

## 29 December 2026 — Rule 50 / 57 / 58 validation disposition

The Rule 50 address-particulars correction passed the seven-module Lean build in [#52526204867](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52526204867). Rule 57's qualified evidence, patient-disclosure, release and subrule (13) curator-bonis paths, together with Rule 58's conditional stake-security, 25-kilometre claimant service, discretionary default/court remedies and defendant-issued stay, passed the integrated Lean build in [#52525509249](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52525509249). Exact declaration provenance, legal-source consistency, Pages and browser checks passed in [#52526640112](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52526640112). Current inventory: 3,195 declarations. Rules 50, 57 and 58 remain Partial pending remaining exceptions, full historical source chains and independent review.

## 29 December 2026 — Rule 54 indictment workflow increment

The Rule 54(1), (3)–(4) workflow now has a canonical positive fixture, a theorem deriving writ/notice/sheriff-delivery/per-accused-copy obligations, and four negative regression witnesses. The writ issuer remains separately typed from the trial-notice and sheriff-delivery actors. Code commits `efd04edbb1cb0a82504a9aa62aa765aee7d3a33c` and `1f12809bd1898c1146c0ca8d76092de7902ee435`; provenance `4260be826c89dab7bca0b4664cf95303934d979e`; exact count guard `4b2872745a287ec440c9db4bfd513f011c420c18`; inventory 3,197. Pages/count validation passed #52528760036; Lean pending #52528868035. Rule 54 remains Partial.

## 29 December 2026 — Rule 54(10) discretionary order boundary

Corrected the change-of-trial-place model so application validity (notice and authorised applicant) is distinct from the court's optional order. A valid application may be declined; an actual order requires an application and the court's power. Added a declined-application fixture, a named theorem and five positive/negative witnesses. Code `66057a8816a8b8d0d3cccfeac8d17a007e7470a3`; provenance `bf03b295fffa4e9f28673727597528418698bd91`; exact-count guard `5903fc6e09d07313576a1f426edef1c8e7d24123`; inventory 3,199. The integrated seven-module Lean build passed #52529452309; exact 3,199-declaration provenance, source consistency, Pages and browser checks passed #52529684965. Intermediate fixture-field and shifted ScheduleFormCatalogue line-reference failures were corrected before the passing validation. Rule 54 remains Partial.


## 29 December 2026 — Rule 58 clause-level correction and regression expansion

A second Rule 58 source-to-predicate pass found that several existing propositions were encoded in the wrong logical direction: permissive powers were being treated as mandatory exercise rather than permissions whose exercise is confined by statutory conditions. Corrected the interpleader-notice power, claimant-default bar and Rule 58(6) court powers to gate the power itself. Added the applicant's underlying liability and two-or-more adverse-claim facts; registrar-directed security steps for a deliverable thing; registrar custody of money until claims are decided; applicant-available title deeds; the required notice calls/date/purpose and accompanying affidavit; claimant service acceptance at the physical address and email where available; the full default-bar scope; and the existing-action condition for joining a claimant as defendant. Corrected the no-particulars branch so a claimant cannot satisfy the in-time flag without actually delivering particulars.

Sole source boundary: `Uniform-Rules-of-Court.md`, Rule 58(1)–(7) and the Rule 1 “court day” definition in that same document. The source itself says only court days count for periods expressed in days; the 15-day Rule 58 periods remain 15 court days. No outside source was added. Code commits: `d2ee0c59f6d0679424add3eecddb9114778a767a`, `23ca5dd9de1076326c6d827a31693ec3701bb9b5`, `085f9a4425ff8e7cf3f0f3432d3a4232ff22406e`, `76ffe6c830f6f2d1ee561c4f3f017c27b7664b69`, `a76d59f91602aeda4a06ca1a3b00708bec28b48d`, `db7d7cd2b92ad235d40044c2f7a8eadb5870d3fc` and `1097fb25cf1150b8a9a264dde4042e76fe1d92bc`. Provenance refreshed across all seven Lean modules in `4249003e1e3b74e6bf3cc483e074e77fd610ebfe`; exact declaration guard is 3,201 in `c7b452a24664aaafecb7982df4b9794a55821284`.

Validation status: Rule 58 build/regression validation is pending for the latest source commit. Earlier intermediate builds failed on syntax/fixture-field mismatches during this correction; those failures were inspected and the source was corrected. Do not treat an intermediate failure as a passing result. Rule 58 remains Partial until the latest integrated Lean run and source/provenance/Pages checks pass, and the remaining historical source and legal-review tasks are completed.

## 29 December 2026 — Rules 58–59 integrated repair

Rule 59(3) now requires cross-division recognition only within admitted language pairs and the admitting registrar's notice/address circulation to all other registrars; a theorem derives these duties and a negative witness rejects missing recognition. Rule 58's stale fixture fields and invalid negative-test triggers were corrected, and the 15-day particulars theorem now projects the correct source requirement. Seven-module Lean passed #52531774898; exact provenance/source consistency/Pages/browser checks passed #52531750126. Exact inventory: 3,200 declarations. Rules 58–59 remain Partial pending complete clause/version audit, adversarial coverage and independent legal review.


## 29 December 2026 — Rule 59 oath and competency-route refinement

Expanded Rule 59(4)'s oath/affirmation from a single generic undertaking into explicit source components: translator subscription; capacity as translator of the High Court of South Africa; faithful/correct translation to best knowledge and ability; translation into an official language from an admitted language; oath before a judge of the admitting division; and judicial endorsement of fact, date and signature. Preserved the alternative competency route under Rule 59(2) and added a positive witness showing that other proof to the court's satisfaction can satisfy competency without the written certificate/examination route, plus negative witnesses for each oath component.

Sole source: `Uniform-Rules-of-Court.md`, Rule 59(1)–(4), lines 5735–5775. The amendment annotations in that same source identify the stated 1997 and 2023 substitutions; they are recorded as supplied source annotations, not as independently verified Gazette materials. No source outside the repository's Uniform Rules source documentation has been added. Code commits: `dde635a5fb83c2881ae69f11851d02798d6819cd` and `7a28b85a2c9f7f024d36a1af62027bf45a5e1265`. Rule 59 remains Partial pending historical source proof, full registrar-notification timing coverage, cross-rule integration and independent legal review.

Current Lean declaration inventory: **3,204** across seven modules. The provenance index now contains a dedicated Rule 58 group and the Rule 59 translator fixture within the Rules 59–61 group. The exact-count guard is set to 3,204. Latest source/provenance validation is pending; prior Pages failures were caused by the new Rule 58 fixture being placed under the wrong rule-specific provenance group and by the stale exact-count guard. These were corrected; no external source was added.

## 29 December 2026 — Rule 60 discretionary alternative-translation correction

Rule 60(3) now models the alternative route as discretionary: exception grounds do not compel the court to admit an alternative translation. If admitted, the route requires a recognised exception, a competent translator and certification of correctness. Rule 60(1) compliance now accepts either a sworn translation or an actually admitted lawful alternative. The parallel effect model was aligned. Positive/negative witnesses added. Lean passed #52532389445; exact 3,204-declaration provenance/Pages checks remain pending after Rule 58/59 duplicate group cleanup. Rule 60 remains Partial.

## 29 December 2026 — Rules 60–61 discretion and cost corrections validated

Rule 60(3) now constrains an alternative translation only when the court actually admits it; an exception does not compel admission, and the alternative must be certified correct by a competent translator. Rule 61(3) now applies cost allocation only when interpreter services are employed, identifies official-language evidence and the representative's request separately, and preserves a different court order. Rule 61 no-service, party-cost and court-override boundaries have regression witnesses. Seven-module Lean passed #52534525436; exact 3,205-declaration provenance/source consistency/Pages/browser checks passed #52534588612. Rules 60–61 remain Partial pending full source/version and adversarial review.

## 29 December 2026 — Rule 62 repair and full CI recovery

Rule 62's negative witness for unsuitable reproduction paper was moved after the Rule 62 predicate and fixture, eliminating the forward-reference compile failure. The Rule 62 provenance group now has one correct declaration count and an explicit source link to the Rule 62 heading at source line 5813. TrialAndRemedialModels provenance line references were checked against the current source. The exact declaration guard is 3,207. Seven-module Lean passed #52535776161; complete exact-provenance, source-consistency, Pages and browser acceptance passed #52536181606. Rule 62 remains Partial: historical source proof, complete exceptions, electronic-document interaction and independent legal review remain open.

## 29 December 2026 — Rule 54/Form 16B alignment validation

The six-declaration Form 16B alignment model links all 39 catalogue fields to the Rule 54 subpoena predicate and requires separate DPP and conditional audiovisual-coordinator contact supplements, plus conditional child-witness, substitute-service and affixing details. Lean passed #52535776161 and exact provenance/source consistency/Pages/browser checks passed #52536181606. Rule 54 remains Partial: complete historical source/version proof, service and return edge cases, legal interpretation of the Rule/Form mismatch and independent review remain open.

## 29 December 2026 — Rule 62 reproduced-document route validated

Rule 62(2) now models both permanent-ink printing/typewriting and the express clear/legible reproduction-on-suitable-paper route. Non-exhibit/facsimile documents separately require legibility, good-quality paper, A4 and one-sided format. Positive/negative regression witnesses cover reproduced documents, unsuitable paper and the good-quality-paper condition. Seven-module Lean passed #52535776161; exact 3,207-declaration provenance/source consistency/Pages/browser checks passed #52536360411. Rule 62 remains Partial pending full source/version, electronic-document and independent review.


## Rule 64 — destruction of documents — 29 December 2026

The Rule 64 model now separates the statutory conditions for the registrar's power from actual discretionary authorisation. Eligibility requires that the matter has not been adjudicated or withdrawn; three years have elapsed since the last document was filed; the documents were filed in the registrar's office and relate to that matter; and the Archives Act requirements are observed. A separate predicate records the registrar's actual authorisation. A theorem and negative witnesses establish that satisfaction of the eligibility conditions does not compel the registrar to authorise destruction.

- Code: `lean/TrialAndRemedialModels.lean`, Rule 64 block.
- Provenance: `docs/LEAN_MODEL_PROVENANCE.md`, four declarations, source-linked to Rule 64 at source line 5916.
- Exact declaration count: 3,215 across seven modules.
- Current code commit: `5a8d61a`.
- Validation: pending for this commit; the previous Lean failures on the Rule 63 disjunction were corrected in `3458ca1`, but no pass is claimed until the current run completes.
- Disposition: Rule 64 remains Partial. The model's three-year input is an abstract elapsed-full-years measure; exact calendar anniversary handling and the Archives Act's applicable retention/authorisation requirements remain for statutory source review. Rule 64A and the remainder of Rules 65–71 remain in the M4 queue.


## Rule 64A — criminal-record archival transfer — 29 December 2026

The duplicate weaker Rule 64A model has been removed. The canonical trigger now expressly requires (1) a record comprising minutes of evidence or proceedings in a criminal case, (2) disposal of that case, and (3) 30 years elapsed after disposal. The transfer-compliance predicate requires transfer to an Archives Act section 5 archives depot whenever all three trigger conditions are met. Positive and negative witnesses cover the scope and time boundary, including failure to transfer after the trigger.

- Code: lean/TrialAndRemedialModels.lean, Rule 64A block.
- Provenance: docs/LEAN_MODEL_PROVENANCE.md, four declarations, source-linked to Rule 64A at source line 5922.
- Exact declaration count: 3,214 across seven modules.
- Current code commit: d0d19b1.
- Validation: pending for this commit.
- Disposition: Rule 64A remains Partial pending exact calendar calculation, full Archives Act custody/transfer workflow, source/version proof and independent review.


## Rule 65 — remove weak duplicate and complete appointment consequence — 29 December 2026

- [x] Removed the two-declaration ForeignCommissioner / CommissionerEligibleForOtherDivisionEnrolment stub. The detailed Rule65CommissionerAppointmentAndNotice model is now the sole operative Rule 65 model.
- [x] Added the express consequence that a person duly appointed by a Division for taking affidavits outside the Republic thereby becomes a commissioner of the High Court, in addition to the existing cross-Division enrolment entitlement.
- [x] Preserved the prospective bar on newly appointing a person resident within the Republic and the registrar's circulation of each appointee's name and address to registrars of all other Divisions.
- [x] Added a theorem deriving the High Court commissioner status from the appointment and purpose conditions; updated positive/negative fixtures.
- [x] Refreshed Rule 65 declaration provenance and exact inventory guard to 3,213 declarations across seven modules.
- [ ] Validate the complete seven-module Lean build and Pages/source/provenance/browser pipeline; repair any failures before proceeding.
- [ ] Rule 65 remains Partial pending source-version/historical appointment transition reconciliation and independent review. No external source has been added; the sole source remains Rule 65 in Uniform-Rules-of-Court.md.


## Rule 66 — consolidate writ-duration model and test statutory qualification — 29 December 2026

- [x] Removed the duplicate two-declaration generic ExecutionWrit/WritRemainsExecutable stub; retained Rule66WritPrescriptionStatus as the sole source-specific model.
- [x] Preserved all three express conditions: a writ issued for judgment, judgment not satisfied in full, and the condition imposed by the source's express cross-reference to section 11(a)(ii) of the Prescription Act, 1969.
- [x] Added positive and negative witnesses for non-issued writs, satisfied judgments and failure of the incorporated statutory condition.
- [x] Refreshed all TrialAndRemedialModels provenance line references and exact declaration counts; repository inventory now 3,211 declarations across seven modules.
- [ ] Validate the integrated Lean and Pages/source/provenance/browser pipelines; repair any failures before proceeding.
- [ ] Rule 66 remains Partial: the referenced statutory provision is named by the Rule but its text is not included in the Uniform Rules source documentation; its legal content is therefore opaque and is not imported. The exact condition, source/version proof and independent review remain open.


## Rule 68 — permissive disbursements and numeric taxation deadline — 29 December 2026

- [x] Corrected Rule 68(1)'s in forma pauperis service condition. The earlier model incorrectly required necessary service disbursements to be recovered whenever they existed. The source says such disbursements may be recovered, not that they must be recovered. The model now permits non-recovery and rejects recovery where no necessary service disbursement exists; the service fee itself remains prohibited.
- [x] Replaced the opaque boolean for the Rule 68(3)(b) taxation request period with an elapsed court-day count. A request is timely when no more than 90 court days have elapsed after the sheriff's account was rendered.
- [x] The court-day basis is grounded solely in Rule 1's definition within the same Uniform-Rules-of-Court.md source document, which directs that only court days be included in computation of time expressed in days under these Rules.
- [x] Added positive and negative regressions for optional disbursement recovery, recovery without a necessary disbursement, the service-fee prohibition, and the 90/91 court-day boundary.
- [x] Refreshed RuleSpecificModels provenance and exact declaration guard to 3,214 declarations across seven modules.
- [ ] Validate Lean and the full Pages/source/provenance/browser pipeline; repair any failures before proceeding.
- [ ] Rule 68 remains Partial: tariff-item catalogue proof, every conditional tariff charge and exception, historical/current rate transition proof, and independent review remain outstanding. No source beyond the Uniform Rules document and its own annotations has been introduced.


## Rule 69 — scale exclusivity, work categories and permissive reservation fees — 29 December 2026

- [x] Added a claimed-scale trigger and require exactly one of Scale A, B or C, at the source's respective R375, R750 or R1,125 per quarter-hour rates. A claimed scale fee with no selected scale or multiple selected scales is rejected.
- [x] Enumerated all six Rule 69(8) item 3 work categories: preparation before hearing; pre-trial/case-management conferences; drafting/setting affidavits, pleadings, heads and other necessary documents; necessary consultations; necessary perusal; and inspections in loco/in situ/otherwise. Each category triggers quarter-hour charging.
- [x] Made first-day opposed-application fees require the inclusive preparation, consultation and same-day appearance treatment; retained the minimum one-hour rule for unopposed applications.
- [x] Corrected reservation fees from mandatory timing outcomes to a permissive claimed-fee model. A claimed fee now requires the source's cancellation-charge, trial/opposed-application and party-instance conditions; the amount is numerically capped at a full first-day fee for cancellation within two days and two-thirds for three to seven days. Claims beyond seven court days are rejected.
- [x] Added positive/negative regressions for all three scales, absent/multiple scale selection, item 3 work charging, opposed and unopposed appearance conditions, reservation-fee eligibility and the 2/7/8-day boundaries.
- [x] Refreshed Rule 69 provenance and exact declaration inventory to 3,215 declarations across seven modules.
- [ ] Validate the complete Lean and Pages/source/provenance/browser pipelines; repair any failure before proceeding.
- [ ] Rule 69 remains Partial pending full line-item tariff proof, remaining exceptions, historical/current tariff reconciliation and independent review. The source boundary remains the Rule 69 text and inline amendment annotations in Uniform-Rules-of-Court.md; no external authority added.


### Rule 69 — further appearance and multiple-practitioner closure

The Rule 69(8)(1)(a) trial appearance condition is now separately triggered and requires the day fee to include preparation, consultation and appearance on the same day. The unopposed application route now requires both the minimum one-hour charge and quarter-hour charging units. The Rule 69(8)(3) predicate covers all six enumerated work classes. Added a theorem deriving quarter-hour charging from any of those work classes and positive/negative regressions for trial appearance content, unopposed minimum/unit charging, and multiple-practitioner authorisation/directed-scale requirements. Sole source remains Rule 69(1), (2), (7) and (8) in Uniform-Rules-of-Court.md, including its inline amendment annotations. No external source introduced.


## Rule 70(3B)–(4) — inspection, opposition, due notice and hearing notice — 29 December 2026

- [x] Added a structured Rule 70(3B)–(4) model with exact 10-court-day inspection and opposition windows, prior arrangement, normal business hours, availability on one or more days, Form 26 substantial compliance, and objection particulars/reasons.
- [x] Encoded Rule 70(4)'s requirement that due Rule 70(3B) notice must always have been received before taxation proceeds.
- [x] Encoded the distinct exceptions to the additional 10-court-day hearing notice: written consent to taxation in absence, failure to give notice of intention to oppose, and writ/post-writ bills. Where no exception applies, the notice must state date, time, place and the right to be present.
- [x] Constrained proceeding in a party's absence to a party who delivered opposition notice and then failed to appear. Contradictory opposition and failure-to-oppose facts are rejected.
- [x] Added positive/negative tests for inspection length, opposition deadline, due notice, the hearing-notice exception, contradictory opposition status and absence proceeding.
- [x] Added theorems deriving the 10-day inspection and opposition requirements and the hearing-notice rule.
- [x] Updated exact declaration inventory to 3,222 declarations across seven modules.
- [ ] Validate the full Lean and Pages/source/provenance/browser pipelines; repair any failures.
- [ ] Rule 70 remains Partial pending the remaining subrules (1)–(10), all tariff sections A–F and item-specific exceptions, historic transition rules and independent review. Sole source remains Rule 70 and Rule 1 in Uniform-Rules-of-Court.md; no external authority added.


## Rule 70(5)–(5A) — tariff discretion, wasted costs and misconduct — 29 December 2026

- [x] Modelled tariff departure only where the case is extraordinary or exceptional and strict adherence would be inequitable.
- [x] Required the specified time, complexity, nature of subject matter, amount in dispute and other relevant factors to be considered for the Rule 70(5)(b) items.
- [x] Modelled wasted costs as discretionary and conditional on the taxing party or attorney failing to appear or the bill being withdrawn; required consideration of appropriate facts and circumstances.
- [x] Modelled a de bonis propriis order only where wasted costs are granted, the attorney is ordered to pay and appropriate circumstances exist.
- [x] Modelled all three Rule 70(5A)(d) misconduct responses: expulsion with completion in absence; adjournment and referral to a judge in chambers for taxation directions; or adjournment with written report to a judge in chambers. Contempt proceedings require the judge's direction and are held in chambers.
- [x] Added positive/negative regression cases for tariff departure, factor consideration, wasted-cost triggers, personal costs, referral and contempt pathways.
- [x] Updated exact declaration inventory to 3,227 declarations across seven modules.
- [ ] Validate full Lean and Pages/source/provenance/browser checks; repair any failures.
- [ ] Rule 70 remains Partial pending Rules 70(1)–(10) remaining details, copying/printed-form provisions, multi-attorney entitlement, page-count rule, all tariff sections A–F and historic rate transitions, and independent review. Sole source remains the supplied Rule 70 text and its inline annotations in Uniform-Rules-of-Court.md.


## Rule 70(1)–(3A), (6)–(9) — taxation scope, indemnity, VAT, copying and page rules — 29 December 2026

- [x] Formalised the bill jurisdiction gate: attorney services in the attorney's capacity, litigious work, tariff subject to Rule 70(5), and exclusion where another officer is empowered to tax.
- [x] Preserved the pre-promulgation mandate transition: prior taxation provisions continue for work done or to be done pursuant to a mandate accepted before the relevant promulgation.
- [x] Constrained the taxing master's call for books, documents, papers or accounts to material considered necessary to enable proper determination of a taxation issue.
- [x] Formalised the Rule 70(3) necessary/proper indemnity threshold and exclusions for over-caution, negligence, mistake, special advocate fees, special witness/other-person charges and unusual expenses against the opposing party, preserving the source's "save as against the party who incurred the same" qualification.
- [x] Made VAT addition conditional on VAT being chargeable on the relevant item.
- [x] Prohibited allowance of unnecessary duplication in advocate briefs; copying fees under Rule 70(6)(b) require a document reasonably required for proceedings; copying charges must be disallowed to the extent reasonably reducible by printed forms.
- [x] Formalised Rule 70(8): where more than one attorney was necessarily engaged, each is remunerated under the tariff for the work necessarily done by that attorney.
- [x] Formalised Rule 70(9): except First Schedule forms, a page must contain at least 250 words; each four figures count as one word. Added boundary tests at 246 words plus 16 figures (passes) and 246 words plus 15 figures (fails).
- [x] Added seven named Lean declarations, positive/negative regression tests and a provenance section with exact source and line references. Exact declaration inventory updated to 3,234 across seven modules.
- [ ] Validate the integrated Lean build and full Pages/source/provenance/browser pipeline; repair any failures.
- [ ] Rule 70 remains Partial: tariff items and rates, every conditional tariff charge/exception, historical/current rate transition proof, full Rule 70(1) mandate transition interpretation and independent review remain outstanding. Sole source remains Rule 70 and its inline annotations in Uniform-Rules-of-Court.md; no external source introduced.


### Rule 70 integrated-build correction — 29 December 2026

- [x] First build exposed a duplicated field-name suffix in the immediately preceding Rule 70(5A) model; corrected the structure field to match its predicate and fixture references.
- [x] Removed an invalid DecidableEq derivation from the new Rule 70 structure because its fields include propositions.
- [x] Corrected the Rule 70 wasted-cost theorem to project the first component of the conjunction, preserving the additional requirement that appropriate facts and circumstances were considered.
- [ ] Confirm the latest integrated Lean run and repair any remaining build errors before treating this Rule 70 increment as validated.

- [x] Integrated seven-module Lean build passed in [run #52546529784](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52546529784), commit dbe79821386f40c1cbaab69a0f20ecd878a314a3. The Rule 70(5A) field-name and wasted-cost theorem projection corrections are included in that validated build. Rule 70(1)–(3A), (6)–(9) remains Partial pending independent source review and the outstanding tariff/version work.


## Rule 70(10) — historical tariff date transitions — 29 December 2026

- [x] Replaced the unformalised historical rate-transition boundary with a date-indexed classification of tariff treatment by the date the act was performed.
- [x] Encoded the source's 70% increase for acts after the 10 March 1989 commencement date, 100% increase for acts after the 1 November 1991 commencement date, and exclusive R974 tariff treatment for acts after 1 July 1993.
- [x] Added six exact-date and first-day-after boundary theorems, including the 1 July 1993 boundary where the prior 100% period still applies on that date and the R974-only treatment begins after it.
- [x] Updated provenance and the exact declaration guard to 3,242 declarations across seven modules.
- [ ] Validate the integrated Lean build and Pages/source/provenance/browser pipeline.
- [ ] Rule 70 remains Partial: the appended tariff's item-by-item rate and charge proof, source-version reconciliation and independent legal review remain outstanding. No source outside Rule 70 and its inline annotations in Uniform-Rules-of-Court.md has been introduced.


## Rule 70 appended tariff — fixed-rate item catalogue — 29 December 2026

- [x] Added typed item and charging-unit identities for fixed tariff items in Sections A–D and F.
- [x] Recorded all fixed rates in cents, avoiding floating-point representation: R417/R130 quarter-hour units; Section B page rates R168/R417/R168; Section C R84 per page and R417/R130 per quarter-hour; Section D R7 per A4 page, R417/R130 per quarter-hour and R2 per upload page; Section F R828 per warrant and R208 per reissue.
- [x] Added source-exact Lean theorems for all 29 fixed-rate item/role combinations and all 28 charging-unit assignments.
- [x] Did not invent a tariff entry for the source's ellipsis at Section D item 4. Variable, discretionary, percentage, actual-cost and conditional entries are not misrepresented as fixed rates.
- [x] Updated exact declaration inventory to 3,248 across seven modules and indexed exact source line references.
- [ ] Validate the integrated Lean and Pages/source/provenance/browser pipelines.
- [ ] Remaining tariff work: Section A item 10 Rule 69 cross-reference; Section A item 11 travel/waiting and conveyance; Section D item 3 telephone charges and item 5 testimony; Section D item 6 Rule 67A uplift; Section E items 1–3 including percentages, certification, denial and minimum fees; full amendment/current-rate reconciliation; independent review. No external source added.


## Rule 70 appended tariff — variable and bill-of-costs conditions — 29 December 2026

- [x] Formalised Section A item 11 travel/waiting remuneration: necessary time, taxing-officer fairness/reasonableness discretion, attorney/candidate quarter-hour caps, and necessary reasonable conveyance.
- [x] Formalised Section D item 3 telephone charges as actual cost plus attorney R140 or candidate attorney R43 for every five minutes or part; added minute-unit rounding and arithmetic regressions.
- [x] Formalised Section D item 5 testimony expenses as fair, reasonable and duly incurred where witness fees are allowed; preparation fees require a court order or consent of all interested parties.
- [x] Formalised Section D item 6's 15% uplift only where a Rule 67A(4)(a) costs order exists and the increase is allowed at taxation.
- [x] Formalised Section E item 1's 11% bill-drawing fee with the source's taxed/untaxed base distinction and required bill preparation, necessary copies and settlement attendance.
- [x] Formalised Section E item 2's additional progressive 11%/6%/3% taxation-attendance bands and the first/second R10,000 caps.
- [x] Formalised Section E item 3 certificate requirements for third-party bill drafting; conditional refusal to tax; denial of items 1 and 2 only on the source's party-and-party bill defects plus a strictly greater-than-20% item-count or total-amount threshold; and the R322 minimum for each of items 1 and 2.
- [x] Added regression tests for five-minute rounding, attorney/candidate exclusivity, travel caps, phone arithmetic, witness preparation, the 15% uplift, taxation fee conditions, exact 20% boundary and minimum fee.
- [x] Updated exact Lean declaration inventory to 3,253 across seven modules.
- [ ] Validate the integrated Lean build and Pages/source/provenance/browser pipelines; repair any failures.
- [ ] Rule 70 remains Partial: independent item-by-item audit of the complete tariff transcription, Section A item 10 cross-reference and Section B note precedence, amendment/current-rate proof (including the 2025 tariff changes), omitted entries and independent legal review remain outstanding. The source's ellipsis at Section D item 4 is deliberately preserved, not filled by inference. No external source introduced.


## Rule 70 tariff — Rule 69 cross-reference and Section B notes — 29 December 2026

- [x] Formalised Section A item 10: attorney appearances and other advocate functions under the Legal Practice Act use the Rule 69 tariff.
- [x] Formalised Section B Note 2 precedence: where an attorney performs work listed in Section B, the Section B tariff applies and the Rule 69 tariff does not apply to that work.
- [x] Formalised Section B Note 1: the number of dispatched letters and total amount charged must be specified; individual particulars need not be itemised; if correctness is disputed, the underlying papers must be available for inspection by the opposing party and taxing officer.
- [x] Added positive and negative tests for tariff precedence, missing letter totals and disputed-letter inspection.
- [x] Updated exact declaration inventory to 3,257 across seven modules.
- [ ] Confirm the integrated Lean build for this increment and complete Pages/source/provenance checks.
- [ ] Rule 70 remains Partial pending full item-by-item tariff source audit, current-rate amendment reconciliation and independent legal review. No external source introduced.


## GN R.6753/2025 — current Rule 70 tariff overlay — effective 28 November 2025

- [x] Added a separately versioned replacement tariff; the 4 July 2025 base tariff remains preserved for historical analysis.
- [x] Encoded GN R.6753 fixed rates for Sections A, B, C, D and F, the revised D3 telephone rates, and the Section E minimum fee of R350 per item.
- [x] Updated the Rule 70 travel/waiting caps, telephone calculation and E1/E2 minimum-fee checks to use the selected tariff version.
- [x] Added a source-exact theorem for all 29 fixed-rate item/role values, both telephone rates and the E1/E2 minimum fee, plus versioned positive/negative regressions.
- [x] Preserved the source-confirmed Section D4 ellipsis as a deleted/omitted item; no fee or description was invented.
- [x] Updated exact declaration inventory to 3,262 across seven modules and refreshed all affected RuleSpecificModels provenance line references.
- [ ] Validate the integrated Lean build and full Pages/source/provenance/browser pipeline.
- [ ] Rule 70 remains Partial pending independent source-image review of the complete GN R.6753 tariff, exact amendment/version reconciliation for every tariff item, and independent legal review. Only the GN R.6753 source facts already recorded in AMENDMENT_REGISTER.md and CURRENT_RULE_SOURCE_BASELINE.md are used.


## Rule 70 — Section E percentage-fee arithmetic and proof repair — 29 December 2026

- [x] Repaired the versioned July 2025 / November 2025 tariff regression proof strategy. The prior simplification did not consistently reduce the base tariff's fixed-rate helper after introducing the version selector; a first attempt using decide was invalid for structures containing proposition-valued fields. Restored proposition-aware simp proofs with the base-rate helper explicitly unfolded.
- [x] Integrated Lean build passed after the proof repair in [run #52551505248](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52551505248), commit e457f5decb680f424ec7cd94d18996e8e0e522e0.
- [x] Added exact Section E item 1 and item 2 percentage arithmetic. Item 1 is represented as 11% of the source-defined fee base; item 2 is represented as 11% of the first R10,000 or portion, 6% of the next R10,000 or portion, and 3% of the balance.
- [x] Used hundredths of a cent as the exact output unit so the model does not invent a rounding convention absent from the source. Added evaluations at zero, both R10,000 bracket boundaries and immediately after each boundary.
- [x] Integrated Lean build passed with the percentage arithmetic in [run #52551643020](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52551643020), commit ac771884fa84d29a9d6254c62b6ed59600174c19.
- [x] Added all three declarations to docs/LEAN_MODEL_PROVENANCE.md, refreshed RuleSpecificModels line references, and updated the exact seven-module declaration guard to 3,269.
- [ ] Final Pages/source/provenance check for the 3,269-declaration update; a previous Pages run failed only because the new provenance group lacked a Markdown source link. That link has since been corrected; the rerun is pending.
- [ ] Rule 70 remains Partial. Still outstanding: independent source-image review of the complete GN R.6753/2025 tariff, exact amendment/version reconciliation for every item, further negative and boundary tests, integrated cross-rule tariff checks and independent legal review.
- [ ] No source outside the existing source documentation in this repository was added. The Rule 70 calculations rely on Section E of Uniform-Rules-of-Court.md and the already-recorded GN R.6753/2025 source facts in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


## Rule 70 — Section E fee calculations integrated into compliance predicate — 29 December 2026

- [x] Extended the Rule 70 tariff condition record to carry the Section E item 1 attorney-fee base and claimed fee amount, and the Section E item 2 total bill amount and claimed taxation-attendance fee amount.
- [x] The integrated compliance predicate now rejects an item 1 amount unless it equals exactly 11% of the correct base (taxed fees allowed or untaxed fees charged, selected by the source condition).
- [x] The integrated compliance predicate now rejects an item 2 amount unless it equals the exact progressive 11% / 6% / 3% calculation over the first R10,000, next R10,000 and remaining balance.
- [x] Added negative regressions for an item 1 amount one hundredth of a cent above the calculated value and an item 2 amount one hundredth of a cent below the calculated value.
- [x] Refreshed all RuleSpecificModels provenance line references. The seven-module declaration inventory remains 3,269; the exact-count guard remains 3,269.
- [x] Lean validation for the integrated compliance predicate and new negative regressions passed in [run #52553496809](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52553496809), commit 4b3f949594a26345f6f568b1a4be14c6913a892b; and [run #52553683139](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52553683139), commit 5cc298cd1248ff619840953f11b37f6825825096. The later Rule 71 Schedule catalogue also passed in run #52554071811.
- [ ] Rule 70 remains Partial. Complete item-by-item amendment proof, source-image verification, remaining tariff exceptions, cross-rule consistency and independent legal review remain outstanding.
- [ ] The only legal source basis is Rule 70 and its appended tariff in Uniform-Rules-of-Court.md, together with GN R.6753/2025 facts already present in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md. No new authority has been added.


## Rule 71 — separate statutory repeal routes and complete Schedule row inventory — 29 December 2026

- [x] Replaced the compressed single statutory-origin boolean with the two separate source routes: rules made under a law repealed by section 46 of the Act; and rules made under section 43(2)(a), as substituted by section 11 of the Supreme Court Amendment Act, 1963.
- [x] Kept the provincial/local division proceedings scope and the appended-Schedule exception as separate conditions.
- [x] Added positive and negative regression cases for each statutory route, the Schedule exception, rules outside the provincial/local division scope, rules outside both statutory-origin routes, and failure to mark an in-scope unsaved rule as repealed.
- [x] Enumerated all 40 preserved Schedule rows printed in the supplied source across Transvaal, Orange Free State, Cape Province, Natal, Eastern Cape and Griqualand West. Grouped ranges remain single source rows; no historical rule text or missing dates/notices have been inferred.
- [x] Added exact row-count and uniqueness theorems for the 40-entry catalogue.
- [x] Updated Rule 71 source provenance and the exact seven-module Lean declaration inventory to 3,273.
- [x] Integrated Lean build passed in [run #52554071811](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554071811), commit 4e41a554c9f14d332ee1409729ae09b9afdd4b45.
- [ ] Rule 71 remains **Partial**: instrument-by-instrument proof of the historic Schedule entries, reconciliation of the Schedule's 1966/1991 amendments and the 2023 substitution, and independent legal review remain outstanding.
- [ ] Source boundary: Rule 71 and its appended Schedule in Uniform-Rules-of-Court.md and the amendment annotations already present there. No external authority or new source has been introduced.


## Rule 71 — Schedule-backed repeal exception — 29 December 2026

- [x] Replaced the free-standing preservation boolean in the Rule 71 repeal scope with an optional value of the exact 40-constructor appended-Schedule type.
- [x] Added a membership predicate and a theorem establishing that every Schedule constructor occurs in the source-extracted preserved-entry list.
- [x] The repeal trigger now tests absence of an enumerated Schedule entry; a preserved entry is no longer represented by an ungrounded boolean.
- [x] The Schedule catalogue remains 40 source rows and is proved duplicate-free.
- [x] Integrated Lean validation for the Option-backed Schedule exception and exhaustive membership theorem passed in [run #52555448185](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52555448185), commit a4ac2663ff190cd70a83c009772cb8a35eb48d52. The preceding attempt failed because the proof did not unfold list membership; the proof was corrected to simplify against the explicit list.
- [ ] Rule 71 remains Partial pending primary-source proof of every historical Schedule entry and its amendments, plus independent legal review. The typed Schedule catalogue is a transcription index, not a reconstruction of the historical rules.
- [ ] No source beyond Rule 71 and its appended Schedule in Uniform-Rules-of-Court.md has been added.

## Rule 70 — Section E item 1 base-source equality — 29 December 2026

- [x] Added separate numeric values for attorney fees as charged in an untaxed bill and attorney fees allowed on taxation.
- [x] The item 1 fee base must now equal the charged-fee amount when the bill is untaxed, or the allowed-fee amount when taxed, before the exact 11% calculation is accepted.
- [x] Added positive coverage for both taxed and untaxed routes, plus separate negative regressions for an incorrect source base and an incorrect percentage amount.
- [ ] Integrated Lean validation is running in [run #52554806266](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554806266) and [run #52554866428](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554866428). The latter covers the Rule 70 E1 base equality and mismatch regressions.
- [ ] Rule 70 remains Partial; full tariff item/version proof and independent legal review remain outstanding.
- [ ] Source boundary remains Rule 70 and its appended tariff in Uniform-Rules-of-Court.md, with GN R.6753/2025 facts only as already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


## Rule 70 — Section E minimum-fee enforcement and regression repair — 29 December 2026

- [x] Kept the Section E item 1 and item 2 percentage calculations exact in hundredths of a cent, and enforced the GN R.6753/2025 minimum fee of R350.00 separately for each of items 1 and 2 in the final claimed-amount fields.
- [x] Added a current-version positive regression showing both items meet the R350.00 minimum when their percentage bases are zero, and a negative regression rejecting an item 1 claim one cent below the minimum.
- [x] Corrected the Lean regression proofs to unfold the two exact percentage functions as well as the versioned minimum; earlier CI failures exposed stale test field names and incomplete simplification, not a source ambiguity. The stale field names have been removed from the current source.
- [x] Refreshed RuleSpecificModels declaration provenance; exact seven-module inventory remains 3,275 declarations. No new declaration was introduced by the regression correction.
- [ ] Integrated Lean build for the corrected minimum-fee regressions is running after commit 5aaa95421999446f3400c9ded69d4cf94f771b18; provenance refresh is commit eb0fc9b2bf23c647dc7c0737dea1ff06a2308e8d.
- [ ] Rule 70 remains Partial. Outstanding: exhaustive item-by-item review of the full GN R.6753/2025 tariff against its Gazette page images; exact source/version mapping for every item and exception; all remaining negative/boundary tests; cross-rule fee interactions; and independent South African procedural-law review.
- [ ] Source boundary: Section E items 1–3 in Uniform-Rules-of-Court.md and the GN R.6753/2025 tariff facts already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md. No source has been added beyond the repository's existing source documentation.


## Rule 70 — exact item 1 and item 2 charges, including minimums — 29 December 2026

- [x] Replaced whole-cent fee fields with hundredths-of-a-cent amounts, avoiding an unstated rounding rule.
- [x] Enforced the exact item 1 charge as the greater of the 11% calculated fee and the applicable minimum fee (R322 under the base tariff; R350 under the November 2025 overlay).
- [x] Enforced the exact item 2 charge as the greater of the progressive 11%/6%/3% calculation and the applicable minimum fee.
- [x] Coupled the item 1 and item 2 fee-claim flags to the corresponding bill-drawing and taxation-attendance conditions. Item 2 now also requires item 1, as the source says it is charged in addition to item 1.
- [x] Added positive/negative tests for taxed and untaxed item 1 bases, fee-base mismatch, percentage mismatch, item 2 calculation mismatch, and both tariff-version minimums.
- [x] Integrated Lean build passed in [run #52557058213](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557058213), commit 5aaa95421999446f3400c9ded69d4cf94f771b18.
- [ ] Rule 70 remains Partial pending full item-by-item amendment reconciliation, source-image proof of the complete tariff, remaining discretionary/conditional tariff cases, cross-rule checks and independent legal review.
- [ ] Sole source basis: Rule 70 and its appended tariff in Uniform-Rules-of-Court.md; GN R.6753/2025 facts only as already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


### Rule 70 Section E item 3 — certificate, refusal and 20% threshold boundaries

- [x] Added positive and negative tests for the third-party bill-drafter certificate: the attorney's perusal/correctness certification and consistency of descriptions with necessary work, time and figures.
- [x] Added tests constraining the taxing officer's actual refusal-to-tax outcome to a third-party-drafted bill with at least one unsatisfied certificate requirement; refusal is not encoded as mandatory.
- [x] Added positive threshold tests for denial of items 1 and 2 remuneration where a party-and-party bill includes work not done or attorney-and-client work, and either the taxed-off item count or amount exceeds 20% including expenses.
- [x] Added negative boundary test proving exactly 20% is insufficient; the source says “more than 20 per cent”.
- [x] Refreshed RuleSpecificModels provenance line references. The tests add no declarations; the exact declaration count remains 3,275.
- [ ] Integrated Lean validation is pending for commit 7a90f8630df607614ec3295a8025992b306df6b9; provenance refresh is commit c7dd261c1ee89dae49fd8e1120817fce5824b8c3.
- [ ] Rule 70 remains Partial pending full tariff item/version reconciliation, remaining negative and exception cases, cross-rule fee interactions, Gazette page-image audit and independent practitioner review.
- [ ] Source boundary: Rule 70 Section E item 3 in Uniform-Rules-of-Court.md; no new source or external authority.


### Rule 70 Section E item 3 — refusal-to-tax is the permitted response to a defective certificate

A regression exposed a substantive contradiction in the first item 3 encoding: it required every third-party-drafted bill to carry a fully compliant certificate while simultaneously modelling the taxing officer's express power to refuse taxation when that certificate requirement is not met. The integrated predicate now admits either (a) a complete accompanying certificate with both prescribed attorney certifications, or (b) the taxing officer's refusal to tax; the refusal branch is itself gated by a third-party-drafted bill and at least one actual certificate defect. Positive/negative tests cover both compliant certificate and refusal routes, and reject refusal outside the third-party-drafted-bill case. This preserves the source's “shall accompany” duty and “may ... refuse to tax” consequence without forcing the impossible state. The integrated Lean build is pending after code commit 05635c730c96e5843175d27cf950bf9af547d639; provenance refresh commit ecf2ad2d01f51c767c12e6bdd71c03a811c38698. Rule 70 remains Partial. Sole source: Rule 70 Section E item 3(a)–(b) in Uniform-Rules-of-Court.md.


- [x] The Rule 70 Section E item 3 certificate/refusal correction and its positive/negative 20% boundary regression batch passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52557851941](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557851941), commit `05635c730c96e5843175d27cf950bf9af547d639`. The subsequent one-line test-classification correction is separately running in [run #52557959140](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557959140), commit `d95904388b80213447e89329c797f229a93e6cf7`; do not treat that run as passed until it completes.


- [x] CI exposed that the refusal-with-defective-certificate regression had accidentally been classified as a negative example even though Rule 70(3)(b)(i) expressly permits the taxing officer to refuse taxation on that defect. The model's refusal route was already correctly encoded; the test polarity is now corrected to positive in commit `502e4a97f5b36f974eb6113f63f9e18d0517078a`. The non-third-party refusal case remains a negative regression. Provenance was refreshed in `a9cdd98c4e66eb3c72feedf7582a9e77f2269e07`. Integrated validation for this final correction is pending.


- [x] The final Rule 70 item 3 regression polarity correction passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52558593761](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52558593761), commit `502e4a97f5b36f974eb6113f63f9e18d0517078a`. The earlier failure at run #52557959140 was the deliberately over-negative classification; this correction restores the positive refusal route required by the source while retaining the negative test for refusal where no third-party bill was drafted.


- [x] Expanded Rule 70 Section E item 3(b) regression coverage: the “excessively high” fee ground independently supports denial when the amount taxed off exceeds 20%; a denial with the threshold met but none of the three source-listed fee grounds is rejected; and refusal to tax is rejected when the third-party bill certificate is complete (no refusal ground). The tests preserve the distinction between the taxing officer's permissive power and a mandatory outcome. Declaration count remains 3,275; provenance line references refreshed in commit `d6de859da434f5b4d57cf87906de50e0da449927`. Lean validation pending for code commit `8bcc980272017b6d055d22b0d5bd0fa478c98d62`. Sole source: Rule 70 Section E item 3(a)–(b) in Uniform-Rules-of-Court.md.


- [x] The corrected Rule 70 item 3(b) refusal-discretion and “excessively high” ground regressions passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52559358256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52559358256), commit `046aa162dca015514f4d1f227848724271e3a8c6`. This includes the positive refusal outcome for a defective third-party bill certificate, the negative refusal outcome where the certificate is complete, the independent excessive-fee ground, and rejection where the 20% threshold is met without a source-listed ground. The exact provenance register has also been reconciled to the Rule 68 theorem's current name; the Pages rerun is pending.


## Rule 67 — quantity-exact current registrar fee claims — 29 December 2026

- [x] Extended the canonical Rule 67 model in TrialAndRemedialModels.lean rather than creating a duplicate model in RuleSpecificModels.lean.
- [x] The fee-item type now distinguishes the registrar's certificate on a certified copy (R2.00 each) from a photocopy of an A4-size page or part thereof of a registrar-made court order (R2.20 per page or part).
- [x] Added a typed fee claim with a positive unit count and exact amount equality; added positive tests for three certificates and four A4 page/part units, and negative tests for an undercharge and a zero-unit claim.
- [x] Existing Rule 67(a) repealed and Rule 67(c)(ii) omitted positions remain excluded from the operative fee type; no fee is invented for either.
- [x] Updated exact declaration inventory from 3,275 to 3,277 and indexed the two new declarations in the provenance ledger. Source line references refreshed for the affected Lean modules.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit 88bc278709e702daf48c95df706e31760a94fea0, provenance commit b19e49fd3284e27fbc42ff5b759cf6f83445b8ce, and count-guard commit 078931b0c4013a1c3eddd0512e16a042476672ad.
- [ ] Rule 67 remains Partial pending source-image proof for its historical substitutions, complete amendment-chain reconciliation, interactions with actual registrar fee claims, and independent legal review.
- [ ] Sole legal source: Rule 67 and its printed amendment annotations in Uniform-Rules-of-Court.md, lines 5953 onward. No external source has been introduced.


- [x] Rule 67's quantity-exact registrar fee claims passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52561332891](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52561332891), commit `b1b633f2b11105c9d1d57eab392e3245691edd8a`. The exact seven-module inventory is 3,277 declarations; the provenance inventory and count guard agree. The README's displayed count was also refreshed to 3,277 in commit `b08696c7f3a6e12bbb80378c52ceafb5e6e04a9d`.


## Rule 67A — category-specific costs and taxation model — 29 December 2026

- [x] Replaced the former over-broad tariff predicate, which required attorney, advocate and ordinary-attorney-work routes together whenever costs were awarded, with independent claimed-category implications tied to the court costs award and party-and-party bill.
- [x] The appearing-attorney route now separately requires both a right to appear in the Superior Courts and actual appearance, then applies Rules 69 and 70 where applicable.
- [x] Represented Rule 67A(2)'s six factors as a closed optional list. The source says the court may have regard to them; no all-factor checklist is imposed.
- [x] Replaced the loose scale booleans with a typed A/B/C scale. The applied scale must match the scale specified in the order, or default to A when no scale is specified.
- [x] Added application gates for urgent-portion indications and multiple-practitioner fee/scale indications; the latter also requires more than one eligible practitioner actually appearing.
- [x] Party-and-party taxation now requires the taxing-master route under Rules 69 and 70. Legal Practice Council guidelines are available only where the tariff item requires discretion.
- [x] Added positive/negative tests for fee-category routes, appearance qualification, costs-award gate, taxation route, urgency and multiple-practitioner applications, guideline discretion and scale defaults.
- [x] Updated the exact seven-module inventory to 3,280 declarations and refreshed the declaration-by-declaration provenance lines and guard.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit `e9d2799917569103722624694fd174805d916e89`, theorem correction `7f4628f36de1e99329d775b6de226a2454802c06`, provenance `675ee34da7d01e06c5cc6d139f3cd22a287a7baa`, and exact-count guard `596a735e770eb8ed7b9955fa4faeec505cc9d148`.
- [ ] Rule 67A remains Partial: full insertion-instrument/page-image proof is not present in the allowed source documentation; complete Rules 69/70 cross-tariff reconciliation, remaining Rule 67A(4) combinations and independent review remain open.
- [ ] Sole source: Rule 67A(1)–(6) and the insertion annotation reproduced in `Uniform-Rules-of-Court.md`, lines 5979–6038. No external authority added.


### Rule 67A(1)(c) — section 34 advocate qualification and work classification

The section 34(2)(a)(ii) exception is now represented with two independent source conditions: the advocate must fall within the described section 34 category, and the particular work must be work ordinarily performed by an attorney. Only then does the claimed fee route to Rule 70. Added positive and negative regressions, including a negative case where the advocate qualifies but the work does not. Sole source remains Rule 67A(1)(c) and its reproduced section 34 cross-reference in `Uniform-Rules-of-Court.md`; no external source was added. Lean validation is pending in run #52566629936 after code commit `583a674b99abc3f703efbdb2fcf74bda513bb2b2`; provenance line refresh is `26c741e5c996a3f69251dd64f9d507866275edf9`.


## Rule 68 — request-triggered 90-court-day deadline correction — 29 December 2026

- [x] Reconciled Rule 68(3)(b) with Rule 1's directly reproduced definition: the 90-day period is a court-day period, not a calendar-day period.
- [x] Renamed the elapsed-time field from `calendarDaysFromAccountToTaxationRequest` to `courtDaysFromAccountToTaxationRequest`.
- [x] Corrected the trigger: the 90-day constraint applies only if a taxation request is actually made. Merely rendering an account does not require it to be taxed within 90 days.
- [x] The request predicate now requires both a rendered account and no more than 90 elapsed court days. The theorem returns both requirements.
- [x] Retained the separate date-based Rule 68 deadline specification, which already uses the Rule 1 court-day specification, and its explicit 90-court-day expiry witness.
- [x] Added positive/negative tests for a request on day 90, a request on day 91, no request after an account has been rendered, and a purported request without a rendered account.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit `44f1eaf1fd3e0b63eb0204c506ff9e78bfe7ffb1`, court-day field rename commit `79318330c7ae628862718627fe137fdf495ac630`, and provenance refresh `0a1588597f9267a180bc29952bfd3a4ee822dc6c`.
- [ ] Rule 68 remains Partial: complete tariff items 1–17, all sub-item exceptions, amendment-chain proof and independent review remain outstanding.
- [ ] Sole sources: Rule 68(1)–(3) and tariff in `Uniform-Rules-of-Court.md`, plus Rule 1's definition of “court day” in that same file. No outside source introduced.


## Rule 68 tariff items 1–2 — registration, service and attempted service — 29 December 2026

- [x] Added a typed charge-kind enumeration for registration, service, separate-document service and attempted service.
- [x] Formalised item 1 at R16,00 per document and item 2(a) service at R99,00 per process.
- [x] Formalised the separate-document R16,00 charge only where the document is neither mentioned in the process nor annexed to it; the separate-document charge is prohibited for criminal process.
- [x] Formalised item 2(b) attempted service at R74,00 and the same-person rule that multiple documents attempted on one person count as one attempted service.
- [x] Added positive and negative regressions for exact amounts, undercharge, mentioned/annexed documents, criminal-process exemption and same-person aggregation.
- [ ] Integrated Lean and provenance validation pending after model commit 993c4989a1e71b5993454e8ce41fbd688e928f2c. The exact seven-module declaration guard is 3,280; the Rule 68 provenance section is updated to 11 declarations.
- [ ] Rule 68 remains Partial. Items 3–17, their exceptions and calculations, full amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff items 1, 2(a) and 2(b), reproduced in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


- [x] Corrected the Rule 68 tariff item 1–2 model after the first integrated run exposed two implementation issues: a conditional over a proposition lacked a decidability witness, and the first test tactic was not imported by the Lean target. The model now expresses the attempted-service same-person alternative propositionally and uses simplifier-checked regression proofs. The provenance refresh also reconciled all 2,028 declarations in RuleSpecificModels.lean after the inserted block shifted later source lines.
- [ ] Exact declaration count guard and integrated validation updated to 3,283 after the three new declarations (inductive, structure, predicate); run #52570902413 pending.


## Rule 68 tariff items 3–4 — travel and postage — 29 December 2026

- [x] Item 3(a): represented actual and necessary forward/return travel, distance measured in kilometres or parts, and the R7,50 rate.
- [x] Items 3(c)–(d): represented the sheriff-office baseline only when the office is within the allocated jurisdiction and nearer than the closest courthouse; otherwise the closest-courthouse baseline applies.
- [x] Item 3(b): represented fair and equitable apportionment of a shared journey by reference to each party's distance from the sheriff's office, while retaining a service fee for each service made or attempted.
- [x] Item 4: distinguished civil postage at the postal tariff from free criminal postage; represented the optional official-franking route through the registrar or, where no registrar exists in the sheriff's town or city, the magistrate.
- [x] Added positive/negative tests for both distance baselines, unnecessary travel, shared-journey allocation, per-service fees, criminal postage and the franking route.
- [ ] Integrated Lean and source/provenance validation pending after model commit 8db4a6158a0ef81e36d4d5ac46cbbef62afd4acf. Exact declaration inventory is 3,289; Rule 68 provenance now records 17 declarations.
- [ ] Rule 68 remains Partial. Items 5–17, their detailed sub-item conditions and calculations, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff items 3 and 4 in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(a)–(b) — arrest, attachment and ejectment — 29 December 2026

- [x] Item 5(a)(i): personal arrest, including conveyance, is R124,00 per person.
- [x] Item 5(a)(ii): subsequent-day conveyance from custody and court attendance is R148,00 per hour or part thereof.
- [x] Item 5(a)(iii)–(iv): attachment is R124,00; withdrawal or suspension of that attachment is R35,00 and is gated by the prior attachment.
- [x] Item 5(b): ejectment is R342,00 for the first hour or part and R158,00 for each further half-hour or part, plus reasonable expenses necessarily incurred.
- [x] Added positive/negative regressions for all four 5(a) charge routes, the prior-attachment condition, ejectment time arithmetic and the reasonable/necessary expense gate.
- [ ] Integrated Lean and source/provenance validation pending after model commit 7ce29c04122ab3542b09417424fbfa905241edb3. Exact declaration inventory is 3,294; Rule 68 provenance now records 22 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)–(e), items 6–17, detailed exceptions/calculations, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(a)–(b) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(i)–(iii) — immovable-property execution notices — 29 December 2026

- [x] Item 5(c)(i): R293,00 execution fee requires notice to the owner and registrar; where a non-owner occupies the property, notice to that occupier is also required.
- [x] Item 5(c)(ii): R27,00 for a single lessee/occupier notice; R10,50 for each additional identical notice after the first.
- [x] Item 5(c)(iii): R74,00 per half-hour or part for a valuation report.
- [x] Added positive/negative tests for mandatory notice recipients, additional identical notices and valuation-report arithmetic.
- [ ] Integrated Lean and source/provenance validation pending after model commit c60c2f5ad6d91bedfe6103fbf1f183b7feb8a30e. Exact declaration inventory is 3,297; Rule 68 provenance now records 25 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(iv)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(i)–(iii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(iv)–(viii) — immovable-property execution notices and encumbrances — 29 December 2026

- [x] Item 5(c)(iv)(aa)–(bb): R293,00 for the specified notice after an authorised sale is not held because attachment is withdrawn/stayed, and R293,00 for upliftment of judicial attachment.
- [x] Item 5(c)(v): R148,00 for ascertaining/recording bonds and encumbrances, plus only reasonable and necessary expenses.
- [x] Item 5(c)(vi)–(viii): R27,00 for notifying the execution creditor; R16,00 for considering preferent-creditor proof under Rule 46(5)(a); R27,00 for the Rule 46(6) notice.
- [x] Added positive/negative tests for the authorised-sale and withdrawal/stay conditions, judicial upliftment, reasonable-expense gate and each fixed fee.
- [ ] Integrated Lean and source/provenance validation pending after model commit 6117f145398a0c544d49acc5b4c31ca8d40cdeb9. Exact declaration inventory is 3,300; Rule 68 provenance now records 28 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(ix)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(iv)–(viii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(ix)–(xii) — sale notice, copies and affixing — 29 December 2026

- [x] Item 5(c)(ix)–(x): combined R148,00 fee requires creditor-prepared sale notice in consultation with sheriff and verification of publication in the specified newspapers and Gazette.
- [x] Item 5(c)(xi): R27,00 per copy forwarded to each judgment creditor who caused attachment and each mortgagee whose address is known; the model requires all known recipients to be served with a copy.
- [x] Item 5(c)(xii): R62,00 inclusive fee requires affixing at both the magistrates' court notice board and at or near the place of sale, plus item 3-compliant travel costs where claimed.
- [x] Added positive/negative tests for consultation, publication, recipient completeness, both affixing locations and the travel-cost condition.
- [ ] Integrated Lean and source/provenance validation pending after model commit 8fe3a2eb2d6538937599d4711cc76e9ea4b02e78. Exact declaration inventory is 3,303; Rule 68 provenance now records 31 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(xiii)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(ix)–(xii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(xiii)–(xiv) — auction services and immovable-sale commission — 29 December 2026

- [x] Item 5(c)(xiii)(aa)–(cc): R148,00 each for considering original conditions, further/amended conditions and settling conditions of sale.
- [x] Item 5(c)(xiii)(dd): R445,00 for all necessary attendances prescribed by law in relation to auctions.
- [x] Item 5(c)(xiii)(ee): R293,00 for conducting the auction, but not where commission under item (xiv) is claimed.
- [x] Item 5(c)(xiv): exact tier calculation uses 6% on first R100,000, 3.5% on next R300,000 and 1.5% on the balance; floor R3,000, cap R40,000. Calculation uses ten-thousandths of a cent to preserve exact percentage results without imposing an unprovided rounding rule.
- [x] Commission must include sheriff bank charges and expenses of paying proceeds into trust, and is payable by the purchaser; commission and the separate auction-conducting fee cannot both be claimed.
- [x] Added positive/negative tests for fee categories, minimum, percentage tier, maximum, payer, inclusive expenses and no-double-charge rule.
- [ ] Integrated Lean and source/provenance validation pending after model commit 557f4f46bb2b2cfdce001e4d7a33b65aea0da80e and tactic correction 25be3a0a4dcf37224e0a81490ab3f56d16101029. Exact declaration inventory is 3,308; Rule 68 provenance now records 36 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(xv)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(xiii)–(xiv) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(xv)–(xix) — post-sale notices, transfer and distribution — 29 December 2026

- [x] Item 5(c)(xv)(aa)–(dd): purchaser-default notice and Rule 46(11) report at R74,00; specified debtor cancellation notice and Rule 46(11)(c) notice at R27,00.
- [x] Item 5(c)(xvi): transfer to purchaser at R35,00.
- [x] Item 5(c)(xvii)(aa)–(bb): receipt of Rule 46(14)(a) certificate at R27,00; distribution plan including necessary copies and forwarding to registrar at R148,00.
- [x] Item 5(c)(xviii): R27,00 per notice to each party who lodged a writ and the execution debtor that the distribution plan lies for inspection.
- [x] Item 5(c)(xix): Rule 46A(9)(d) report at R74,00.
- [x] Added positive/negative tests for event gates, exact fee rates, plan preparation/forwarding and notice recipient coverage.
- [ ] Integrated Lean and source/provenance validation pending after model commit 13b011a0850a234b31836d78d56041c4feb97f1d. Exact declaration inventory is 3,311; Rule 68 provenance now records 39 declarations.
- [ ] Rule 68 remains Partial. Item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(xv)–(xix) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(d)–(e) — movable execution and possession — 29 December 2026

- [x] Item 5(d)(i), (vii): percentage charge is 9% of the amount paid, with R100 minimum and R974 maximum.
- [x] Item 5(d)(ii)–(iv): R100 abortive attachment attempt; R32 withdrawal/stay before attachment; R223 attachment.
- [x] Item 5(d)(v): R26 for the first attachment notice and R16 for each additional identical notice.
- [x] Item 5(d)(vi): 3% of the lesser of attached-property value and writ amount, capped at R672.
- [x] Item 5(d)(viii)–(x): 9% of money taken in execution capped at R974; R100 sale-advertisement preparation; movable-sale commission of 9% on the first R15,000 or part and 6% thereafter, capped at R634.
- [x] Item 5(d)(xii): third-party claim/release commission protection; written express direction by the judgment creditor shifts liability to that creditor.
- [x] Item 5(d)(xiii): insurance must be necessary and directed in writing; R53 inclusive fee plus the premium actually paid.
- [x] Item 5(e)(i)–(iv): continuous necessary officer presence and employment/purpose definition; reasonable inclusive fee capped at R185 per officer per day; reasonable/necessary removal and storage; reasonable animal stabling/feeding; necessary livestock tending; and R8 per day only with no officer, no security bond and continuing sheriff supervision.
- [x] Added positive/negative regressions for percentage floors and caps, notice count, lesser-value calculation, third-party release, insurance premium, officer definition/cap, expense reasonableness and the no-officer supervision route.
- [ ] Item 5(d)(xi) is printed as an ellipsis in the supplied source. It is intentionally left unmodelled and recorded as a source gap; no missing tariff item is inferred.
- [ ] Integrated Lean and source/provenance validation pending. Declaration inventory after this addition: 3,316 across the seven tracked Lean modules; Rule 68 item 5(d)–(e) contributes five declarations.
- [ ] Rule 68 remains Partial. Items 6–17, full fee exception combinations, amendment/version proof and independent review remain outstanding.
- [ ] Sole source: Rule 68 tariff items 5(d)–(e), Uniform-Rules-of-Court.md, source lines 6039–6435. No external source or authority has been added.


## Rule 68 tariff items 6–17 — remaining sheriff charges — 29 December 2026

- [x] Item 6(a): inventory and stocktaking at R185 per hour or part; item 6(b): necessary assistance at a reasonable inclusive daily fee capped at R185.
- [x] Item 7: R61 per original process return; no more than one person per original; provide the copy when requested.
- [x] Item 8: R36 per bail bond, deed of suretyship or indemnity bond.
- [x] Item 9: necessity and A4 page-count gate modelled; rate deliberately left unresolved because the supplied source text prints “8,.0”. No rate has been inferred.
- [x] Item 11: criminal-session attendance at R148 per hour or part, capped at R672 per day.
- [x] Item 12: R27 per necessary non-formal letter/fax/e-mail; formal letters accompanying process or returns excluded.
- [x] Item 13: R24 per necessary telephone attendance.
- [x] Item 14: R10 per necessary fax/e-mail page, separate from telephone attendance charges.
- [x] Item 15: actual bank charges incurred only.
- [x] Item 16: R937 for interpleaders referred to Rule 58.
- [x] Item 17: R330 additional urgent/after-hours fee on written mandator instruction for item 2 or 5 service/execution, irrespective of success; mandator pays unless court orders otherwise. Model includes same-day/24-hour urgency and weekday/weekend/public-holiday after-hours boundaries.
- [ ] Item 10 is an ellipsis in the supplied text and remains an explicit source gap. Item 9's rate also remains a source-transcription gap. No external source has been consulted to fill either gap.
- [ ] Integrated Lean and provenance validation pending. Declaration inventory target: 3,319 across seven tracked modules.
- [ ] Rule 68 remains Partial pending full tariff interaction tests, historical amendment/version reconciliation, source-image proof where available within the repository's source documentation, and independent review.
- [ ] Sole source: Rule 68 tariff items 6–17, Uniform-Rules-of-Court.md, lines 6039–6435. No external source or authority has been added.


- [x] Rule 68 tariff items 5(d)–(e) and 6–17 integrated build passed in [Lean run #52589706293](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589706293), commit `7c37dfa4979b499f38ede4180b27f889b0e218fb`. Exact provenance/source consistency and site checks passed in [run #52589139655](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589139655), commit `6ccd0679799ec22c84f85710cd3a3cacc70e9445`. The item 5(d)(xi) and item 10 ellipses, and item 9 printed rate “8,.0”, remain explicit source gaps; Rule 68 remains Partial.


## Rule 1 — typed executable definitions — 29 December 2026

- [x] Added typed commencement categories for action (summons) and application (notice of motion or another Rule 6 application).
- [x] Added legal-practitioner status fields and required admitted/enrolled status and the exact Legal Practice Act reference for both advocate and attorney.
- [x] Formalised combined summons as a summons with the Rule 17(2) particulars annexed; civil court as the High Court/section 6 reference; “deliver” as service of copies on all parties plus filing the original with the registrar.
- [x] Formalised judge sitting otherwise than in open court; Master and Administration of Estates Act identity; necessary changes for mutatis mutandis; context-sensitive inclusion of an attorney as a party; registrar/assistant registrar; sheriff appointment routes under sections 2, 5, 6 and 6A; and exclusion of Saturdays, Sundays and public holidays from court-day computation.
- [x] Added twelve positive/negative executable witnesses covering initiation types, practitioner enrolment, combined-summons content, original filing, contextual party inclusion, registrar identity, sheriff category, open-court status, public holidays and day-unit selection.
- [x] External Acts are represented only by exact instrument identity tokens. Their substantive provisions are not imported as premises.
- [ ] Integrated Lean and exact provenance validation pending. Seven declarations added; target inventory 3,326 across seven modules.
- [ ] Rule 1 remains Partial pending full current/historical definition overlay reconciliation, downstream use of each definition across all Rules, remaining exceptions and independent review.
- [ ] Sole source for this batch: Rule 1, Uniform-Rules-of-Court.md, lines 310–357. No new source introduced.


## Rule 3A — current disposition after six-week and identity refinement

**Status: Partial.** The Lean model now represents each subrule (1) step as subject to the six-week chapeau, including the application bundle, conditional prior-attorney certificate and service on the Bar/Society secretary. It also constrains the identity-verification affidavit to an attorney or commissioner of oaths and confines subrule (3) forthwith service to qualifying supplemental material other than the specific documents/affidavit in subrule (1)(b) and (bA). Evidence is in `lean/RuleSpecificModels.lean`, the Rule 3A semantic-register row and the 29 December 2026 progress entry.

**Source boundary:** Rule 3A and its printed amendment annotations in `Uniform-Rules-of-Court.md:401–460` only. No external statute, case law or commentary is used to support the model.

**Validation:** integrated seven-module Lean build and unfinished-proof/axiom guard passed in [run #52592351070](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52592351070), commit `d85cc539f913419ef26d9f636ca61762de7f163a`. The provenance inventory and count guard have been regenerated to 3,331 declarations; Pages/source/provenance validation is pending inspection.\n\n**Acceptance still open:** exact six-week date arithmetic; full source/version proof of the printed amendment chain; remaining exception and negative/boundary tests; confirm the canonical detailed model remains the sole Rule 3A representation; independent South African procedural-law review. The Rule is not complete.


The subsequent Rule 3A refinement separately applies the six-week deadline to both affidavits required by subrule (1)(b) and narrows the subrule (3) exception to the exact documents/affidavit named in subrule (1)(b) and (bA), rather than excluding the entire initial bundle. New theorem and negative regression coverage is committed in `bc2c6c9e6fb1c48e8cd7d57123dbe71ef4a6501e`; integrated validation is pending.


The duplicate compact Rule 3A abstraction has been removed; the detailed Rule3AAdvocateAdmission model is now the sole Rule 3A representation. The declaration provenance group for the obsolete abstraction was removed and the full line map regenerated in the current batch. The consolidated source passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52593594648](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52593594648). The regenerated provenance, exact 3,330-count guard, legal-source consistency and browser acceptance passed in [run #52593715837](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52593715837).


## Rule 4 — service: implementation fidelity boundary (29 December 2026)

**Status: Partial.** The clause-closure audit is now supplemented by a direct inspection of the canonical Rule 4 Lean block. The inspection records concrete fidelity defects and missing models in `docs/RULE4_SERVICE_COMPLETION_AUDIT.md`. In particular, the current service-hours fallback is broader than the source wording “as near as possible”; recipient classes and entity-specific routes are collapsed; and the model does not yet encode the precise return-detail proviso, explanation-proof alternatives, four independent Rule 4(6A) filing triggers, or clause-level Rule 4(2)–(15) pathways.

**Acceptance still open:** complete positive, negative and boundary witnesses for every service route; finish the Rule 4 source-to-predicate table and amendment/page proof; reconcile the historical source versions already identified in the repository documentation; and obtain independent review. The minute-precision service window, recipient distinctions, return-detail scope, four Rule 4(6A)(b) filing triggers, foreign-service/proof routes and incoming Form J workflow now have clause-specific Lean structures. The Rule 4 build passes; the latest full provenance/Pages check is pending.

**Source boundary:** the Rule 4 text and inline amendment annotations in `Uniform-Rules-of-Court.md`, together with source material already included directly in the repository's Uniform Rules source documentation. No additional authority is admitted. Where that corpus does not establish a proposition or historical version, record an explicit unresolved dependency.


## Rule 17 summons — current clause-closure boundary

Rule 17's source-bounded clause register is [RULE17_SUMMONS_AUDIT.md](RULE17_SUMMONS_AUDIT.md), based exclusively on `Uniform-Rules-of-Court.md:1560–1633` and its inline amendment annotations. The existing 19-declaration model covers Form 9/Form 10 selection, material-facts/Rule 18 dependency, conditional address/contact requirements, registrar issue/return, service election and discretionary court consent. The Rule 17(1)(a) intention-to-defend trigger and Rule 17(1)(b) combined-summons 20-day response sequence are not modelled; Rule 17(3)(c) ordering and field-level Rule 17(4) negatives are incomplete. The 25-km condition remains a supplied proposition, not a computed distance. Rule 17 remains Partial. Next: model the defendant response sequence and permitted alternatives; add positive/negative/boundary tests for every clause; update provenance/count guard; run Lean and Pages checks. No external source has been introduced.

## Rule 18 pleading — current clause-closure boundary

Rule 18's source-bounded clause register is [RULE18_PLEADING_AUDIT.md](RULE18_PLEADING_AUDIT.md), based exclusively on `Uniform-Rules-of-Court.md:1634–1720` and its inline amendment annotations. The existing 14-declaration model covers signature, title, paragraphing, material facts, denials, contracts, implied terms, divorce, damages and Rule 30 consequences. A material precision defect remains: the signature disjunction does not enforce the exclusive sole-attorney right-of-appearance route. Contract nature/time/place/parties are compressed into one proposition; Rule 18(11) represents one claimant date-of-birth fact rather than every claimant; and Rule 18(12)'s aggregate breach predicate has not been shown exhaustive across 18(1)–(11). Rule 18 remains Partial. Next: implement mutually exclusive signature routes, field-level contract particulars, multi-claimant birth dates and exhaustive breach-to-irregular-step coverage; add clause-level tests and refresh provenance/CI. No external source has been introduced.


## Rule 18 signature-route correction — 29 December 2026

The Rule 18(1) signature predicate in `lean/RuleSpecificModels.lean` now makes the three encoded signature routes mutually exclusive: joint advocate/attorney; sole qualifying right-of-appearance attorney; or personally acting party. Regression examples reject a joint signature when the sole-attorney route is asserted and accept the exclusive sole-attorney route. The source remains only `Uniform-Rules-of-Court.md:1634–1720` and its printed amendment annotation. Integrated Lean build is pending; no declaration-count change is expected because the predicate was corrected in place and anonymous examples are not included in the named-declaration inventory. Rule 18 remains Partial because contract-field granularity, multiple claimant birth dates, complete 18(12) coverage and clause-level negative/boundary tests remain open.


## Rule 17 defendant notice and combined-summons response — 29 December 2026

The Rule 17 model now represents the defendant's conditional notice-of-intention-to-defend duty and the combined-summons response sequence. A typed response must be a plea (with or without reconvention), exception or strike-out application. The 20-day period is computed as 20 court days under the Rule 1 definition, with the trigger day excluded and expiry day included; regression examples accept 20 and reject 21 court days. The first integrated build [#52619224950](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52619224950) failed on an inverted 21-day rejection assertion. The assertion was corrected in commit `4eb0bd53a1261e72f470dbdeccbd64500e35a17b`; corrected Lean build and unfinished-proof/axiom guard passed in [#52619729706](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52619729706). The exact-count guard was then updated to 3,638; Pages/provenance validation for the refreshed count is pending. Rule 17 remains Partial: the claimant/registrar/sheriff chapeau, remaining address and identity particulars, 25-km calculation, source/version proof and independent review remain open. Source limited to `Uniform-Rules-of-Court.md:1560–1633` and Rule 1 lines 310–357.


## Rule 18 contract and death-claim particulars refinement — 29 December 2026

The Rule 18 model now separates the contract's nature, conclusion time, conclusion place and contracting parties into four distinct propositions; the written-contract true-copy requirement remains a separate conditional duty. Rule 18(11) now uses `allClaimantsDateOfBirthStated` rather than a singular claimant field. This avoids the false implication that one claimant's birth date suffices, but the universal proposition is not yet an enumerated collection of claimant identities. Lean build and Pages/provenance validation for the current commits are pending. Rule 18 remains Partial; field-specific negative witnesses, enumerated claimant testing and complete Rule 18(12) coverage remain open.


## Rule 18 field-level particulars and validation — 29 December 2026

The Rule 18 model now has distinct contract nature/time/place/parties propositions, a separate written-contract copy condition, and an all-claimants birth-date proposition. Its irregular-step aggregate spans the general/signature, contract, divorce and damages/death requirement groups, with the implied-term exception correctly carrying no affirmative pleading duty. Lean build and unfinished-proof/axiom guard passed in [#52620522577](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52620522577); 3,638-declaration provenance/source consistency and browser checks passed in [#52620561136](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52620561136). Rule 18 remains Partial pending negative field tests, enumerated claimant identities, full amendment/version proof and independent review.


## Rule 19 notice-to-defend model — 29 December 2026

The canonical Rule 19 model now computes the ordinary 10-court-day notice period from an ordered calendar-day sequence, excluding the summons-service day and the inclusive 16 December–15 January vacation. It includes exact 10/11 court-day examples and an opaque section 24 guard. The State minimum is numeric (20 court days), subject to separately represented court authorisation for a shorter period. Written fax/e-mail consent and the court route are separated; the court route requires defendant request, plaintiff refusal/failure, defendant application, judicial grant and just/appropriate terms, with discretionary force. Personal-service override and preservation of an existing right to object are also modelled. Calendar continuity, State-office enumeration, 25-km computation, negative/boundary fixtures, source-version proof and independent review remain open. The only sources are Rule 19 and Rule 1 text/annotations within Uniform-Rules-of-Court.md.


## Rule 19 validation — 29 December 2026

Rule 19's current implementation passed the integrated Lean build and unfinished-proof/axiom guard in [#52622741075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622741075). The 3,652-declaration provenance/source consistency checks and public guide browser acceptance passed in [#52622937311](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622937311). Outstanding Rule 19 work remains as recorded above; passing CI does not certify complete legal/source proof.



## Rule 19 — current formalisation boundary (30 December 2026)

The canonical Rule 19 model now includes a supplied ordered calendar interval, an executable count of countable court days excluding the summons-service day and the inclusive 16 December–15 January vacation, a numeric 20-court-day State minimum with a separate shortening-order exception, the service-address/contact and personal-service override conditions, alternative-service election, defendant-requested written fax/e-mail consent, refusal/failure and discretionary court-consent gateway, non-waiver and late-notice costs. The 24 canonical declarations are indexed in the provenance ledger.

**Still open:** weekday/public-holiday/date continuity is not validated from Gregorian dates; the State/executive category and 25-km measurement are supplied propositions; field-specific negatives and all late-notice temporal boundaries are incomplete; primary Gazette page-image and version proof is not established. Rule 19 remains Partial. Its only legal sources are the repository's Rule 19 and Rule 1 transcriptions and inline amendment annotations. The section 24 reference and other cross-references remain opaque; no external authority is imported.


## Rules 20–27 — current completion boundary — 29 December 2026

The canonical RuleSpecificModels module now uses date-based Rule 1 clocks for Rule 20's 15-day declaration and Rule 22's 20-day plea/exception deadlines. Rule 21 has explicit mutually exclusive signature routes, a separate application gateway, discretionary court-order force and mandatory unnecessary-cost disallowance. Rule 26's five-day bar notice is integrated with the 16 December–15 January seasonal exclusion. Rule 27 separates late extension, consequence adjustment, condonation and rule nisi revival, with discretionary judicial powers. Rule 23 and 25 deadlines, and some Rule 21 deadlines, remain proposition inputs; Rule 22(5)/24(5) irregular-step consequences, full Rule 24 joinder modes/terms, Rule 26 underlying deadline integration, field-level negative tests and source/version proof remain outstanding. The only admitted legal sources are the repository's Rule 20–27 and Rule 1 text/annotations in Uniform-Rules-of-Court.md.



## Rule 20 — current formalisation boundary (30 December 2026)

Rule 20(1)–(3) is represented in the canonical model with a debt/liquidated-demand and notice-receipt trigger, combined-summons exclusion, executable 15-court-day Gregorian deadline, required declaration contents and conditional separate statement of distinct claims. Fifteenth/sixteenth court-day and invalid-date regressions now exist. Eight canonical declarations are indexed in the provenance ledger.

**Still open:** negative witnesses for each trigger/content omission; broader weekend, public-holiday, leap-year and cross-year fixtures; source proof for shared holiday inputs; the legacy supplementary model's reconciliation; and Gazette page-image/historical-version proof. Rule 20 remains Partial. Sources are limited to the Rule 20 and Rule 1 transcriptions and the inline amendment annotations in the repository source documentation.


## Rules 22–24 additional closure — 29 December 2026

Rule 22(5) now explicitly treats a delivered plea's failure to comply with subrules (2)–(3) as an irregular step. Rule 24(2) now models entitlement, leave, all four joinder modes and compliance with court-imposed terms, with leave classified as discretionary. Rule 24(5) now explicitly marks non-compliance of a delivered reconvention as an irregular step. Rule 23 strike-out relief is classified as discretionary subject to prejudice. Rule 30 remains an opaque internal cross-reference. Negative witnesses and full source/version proof remain open.


## Rule 21 date-clock update — 29 December 2026

The request lead time is now computed backwards from trial date using 20 Rule 1 court days; the reply period is computed forwards from receipt using 10 Rule 1 court days. Regression fixtures cover 20/19 and 10/11 days. Remaining work is calendar continuity and holiday/month/year transitions, plus negative evidence for signature, remedy and costs branches.



## Rule 21 — current formalisation boundary (30 December 2026)

The canonical Rule 21 model now computes the 20-court-day request lead time before trial and the 10-court-day reply period after receipt. It separates the requesting and replying parties' personal-litigation exceptions and signature routes, constrains the Rule 21(4) remedy gateway to failure plus application, and separates mandatory disallowance of unnecessary costs from discretionary wasted-cost orders. The canonical model has 17 declarations; the older supplementary abstraction has nine and remains a reconciliation target.

**Still open:** expanded calendar edge cases and source proof for public-holiday inputs; field-specific negative witnesses for signature/application/remedy/cost conditions; identification of the party and basis in wasted-cost orders; canonical/legacy reconciliation; and Gazette page-image/historical-version proof. Rule 21 remains Partial. Only Rule 21 and Rule 1 source transcriptions and their inline annotations are admitted; the external statute named in Rule 21(3) remains opaque.



## Rule 22 — current formalisation boundary (30 December 2026)

The canonical Rule 22 model computes the 20-court-day period from the declaration service date, or from notice-to-defend delivery for a combined summons. It models plea/exception/strike-out alternatives, material-fact response duties, reconvention postponement, the interested-person court-override gateway, judgment on the non-extinguished part only where no other defence is raised, alternative orders on either-party application, and the Rule 22(5) irregular-step/Rule 30 route.

**Still open:** per-allegation response and deemed-admission witnesses; exhaustive branch/countermodel tests; broader calendar and holiday fixtures; integration with the separate Rule 30 model; and Gazette page-image/historical-version proof. Rule 22 remains Partial. Only the Rule 22 and Rule 1 transcriptions and their inline annotations are admitted.



## Rule 23 — current formalisation boundary (30 December 2026)

Rule 23 now computes the 10-day notice, 15-day removal opportunity, 10/15-day exception branches, 15-day exception set-down, and 10/15/5-day strike-out sequence using the shared Gregorian court-day engine. Strike-out requires an application and prejudice; an exception or strike-out application suppresses the need for pleading over.

**Still open:** the Rule 6(5)(f) trigger and subsequent-pleading period remain supplied inputs; 15/16-day and full calendar edge fixtures; negative witnesses for grounds, prejudice and procedural triggers; holiday-source validation; and Gazette page-image/historical-version proof. Rule 23 remains Partial. Only the Rule 23 and Rule 1 transcriptions and their inline annotations are admitted.



## Rule 24 — current formalisation boundary (30 December 2026)

The canonical Rule 24 model now requires a claim in reconvention with the plea unless the plaintiff agrees to later delivery or refuses and the court allows it. It encodes Rules 18/20 particulars, separate/clearly headed format, no repeated party descriptions, the four joinder modes and entitlement/leave/terms, additional title and subsequent-pleading title subject to the opaque Rule 18(2) proviso, and the Rule 24(5) irregular-step/Rule 30 route.

**Still open:** independent witnesses for every joinder mode and conditional counterclaim, field-specific negatives for all delivery/title/format/leave conditions, Rule 30 route integration, and Gazette page-image/historical-version proof. Rule 24 remains Partial. Only the Rule 24 transcription, inline annotations and internal cross-references within the repository corpus are admitted.



## Rule 25 — current formalisation boundary (30 December 2026)

The canonical Rule 25 model now computes the 15-court-day initial response period, the 10-court-day period for a replication in reconvention, and the 10-court-day period for further pleadings. It separates necessary replication and plea-to-reconvention duties, makes the latter depend on Rule 22 compliance, records the Rule 29(b) closure condition for bare joinder, applies the denial effect to material allegations not specifically dealt with, and requires customary designation of further pleadings.

**Still open:** full 15/16 and 10/11 boundary tests for every branch; invalid-date and broader calendar fixtures; necessity and Rule 22/Rule 29(b) negative witnesses; per-allegation issue-joinder proofs; holiday-source validation; and Gazette page-image/historical-version proof. Rule 25 remains Partial. Only the Rule 25 and Rule 1 transcriptions, inline annotations and internal cross-references are admitted.



## Rule 26 — current formalisation boundary (30 December 2026)

Rule 26's five-court-day notice period is executable with the inclusive 16 December–15 January exclusion. The same exclusion is now applied to the Rule 20 declaration, Rule 22 plea/exception, Rule 23 exception-delivery and Rule 25 pleading clocks. It is deliberately not applied to Rule 21 request/response periods or non-pleading Rule 23 notice/removal/set-down periods.

**Still open:** underlying expiry and agreed-further-period facts in the bar model remain partly supplied; broader cross-rule vacation fixtures and negative witnesses; a complete inventory of pleading deadlines across all 91 Rules; holiday-source validation; and Gazette page-image/historical-version proof. Rule 26 remains Partial.



## Rule 27 — current formalisation boundary (30 December 2026)

The Rule 27 model distinguishes party agreement from the court route (absence of agreement, application on notice and good cause), supports post-expiry extension, and separately models recall/variation/cancellation of expiry consequences. It also represents condonation on good cause and revival by either court or judge after applicant-default discharge of a rule nisi, with optional no-re-service direction.

**Still open:** order-term alternatives; negative/countermodel evidence for each discretionary gateway; integration with Rule 26 bar state; and Gazette page-image/historical-version proof. Rule 27 remains Partial.



## Rule 27 — current formalisation boundary (30 December 2026)

Rule 27 now distinguishes party agreement from a court application on notice and good cause, constrains court relief to Rules/court-order time limits, permits post-expiry extension, and gates expiry-consequence adjustment on a late extension order. Condonation requires non-compliance and good cause. Revival of a rule nisi requires discharge by the applicant's default; no-reservice direction requires revival.

**Still open:** full negative/positive witnesses, integration with Rule 26 bar states, distinct time-limit source tests, optional judicial terms and remedy outcomes, and Gazette page-image/historical-version proof. Rule 27 remains Partial. Only the supplied Rule 27 transcription and its inline annotations are admitted.



## Rule 27 — current formalisation boundary (30 December 2026)

The Rule 27(1) model now treats party agreement as excluding the court route, not as an independently modelled Rule 27 court order. The court route requires a covered time limit, notice and good cause. Rule 27(2) expiry-consequence adjustment remains tied to a late extension order; Rule 27(3) condonation remains distinct and requires non-compliance plus good cause; Rule 27(4) revival remains tied to applicant-default discharge, with no-reservice dependent on revival. Negative witnesses now cover agreement, out-of-scope time, missing notice, missing good cause and no non-compliance for condonation.

**Still open:** independent expiry-remedy and rule nisi countermodels, Rule 26 bar integration, three time-limit source variants, Gazette page-image/historical-version proof and final integrated validation. Rule 27 remains Partial.



## Rule 28 — current formalisation boundary (30 December 2026)

The Rule 28 model now distinguishes a valid timely objection from a late or defective one, computes objection expiry and the subsequent unopposed amendment window, requires the leave application after a valid objection, handles court-authorised amendments and page delivery, requires leave for sworn-statement amendment, and models consequential adjustment, Rule 23/30 routes, costs liability and general leave.

**Still open:** the Rule 26 seasonal-exclusion interaction for amendment effect/page delivery under Rule 28(5)–(7); full calendar and countermodel coverage; and Gazette page-image/historical-version proof. Rule 28 remains Partial.



## Rule 29 — current formalisation boundary (30 December 2026)

All four Rule 29(1) closure routes now have explicit positive theorems. Rule 29(2)(a) registrar notification and Rule 29(2)(b) applicant delivery to all parties within 10 court days are also extracted by theorem; the 10/11-day date fixtures remain. Negative branch countermodels, broader calendar fixtures and Gazette/version proof remain outstanding. Rule 29 remains Partial.



## Rule 29 — current formalisation boundary (30 December 2026)

Rule 29 now separates the elements of each closure route. Automatic closure by joinder requires joined issue, no new matter and no further pleading. Closure after expiry requires both the last permitted day to have elapsed and the pleading not to have been filed. Written agreement must be filed with the registrar; the disagreement route requires a party application and court declaration. The registrar's trial-date notification and the applicant's 10-court-day set-down notice remain explicit.

**Still open:** positive fixtures for each closure route, integrated 10/11-day and invalid-date confirmation, broader calendar tests, and Gazette page-image/historical-version proof. Rule 29 remains Partial.



## Rules 30 and 30A — current formalisation boundary (30 December 2026)

Rule 30 now distinguishes an irregular step taken by another party, applicant standing, hearing/finding/scope prerequisites, and the narrow extension-only exception to the stay on further steps. Rule 30A now requires the notice to be given by another party and delivered to the defaulting party, with the 10-court-day wait retained.

**Still open:** sequential Rule 30 date-boundary tests, negative applicant/standing/step/hearing/remedy cases, Rule 30(4) non-extension-step countermodel, Rule 30A 10/9-day and default-class/relief alternatives, and Gazette/version proof. Rules 30 and 30A remain Partial.



## Rule 30 — current formalisation boundary (30 December 2026)

Rule 30 now models standing, the other-party step, all-party notice, particulars, the no-knowing-further-step restriction, the 10/10/15-court-day sequence, a hearing and irregularity finding before remedy, whole/part and all/some-party set-aside scope, and the extension-only exception to the post-order stay. Rule 30(5) remains repealed and has no operative model.

**Still open:** complete 10/11 and 15/16 sequential boundary matrices, explicit knowing-step and scope negatives, broader calendar tests, and Gazette page-image/historical-version proof. Rule 30 remains Partial.



## Rule 31 — current formalisation boundary (30 December 2026)

Rule 31 now requires an actual confession before the confession formalities can be used; the barred-declaration route in subrule (3) is explicit; and the registrar route distinguishes plea default from failure to deliver notice to defend so the five-day notice condition applies only to the former.

**Still open:** registrar dispositions/costs and reconsideration; full consent/paid rescission and separate hearing/service clocks; broader 5/10/20-day boundaries and negative tests; Gazette page-image/historical-version proof. Rule 31 remains Partial.



## Rule 32 — current formalisation boundary (30 December 2026)

The defence route now distinguishes security, a timely affidavit with full disclosure, and court-authorised oral evidence with its own full-disclosure conditions. The earlier conflation of affidavit and oral evidence has been removed. Associated interest/costs, evidence limits, leave terms and conditional costs grounds are now explicit.

**Still open:** executable 15-day and five-day clocks with boundary tests; adversarial negative cases for each branch; court questioning discretion; eligible-claim exhaustiveness; Gazette and historical-version proof from the repository's permitted source corpus only. Rule 32 remains Partial.


## Rule 33 — current formalisation boundary (30 December 2026)

Rule 33(4) now distinguishes own-motion from party-application separate-question orders; the latter preserves the mandatory order unless separate decision is inconvenient. Rule 33(5) judgment/directions and Rule 33(6) agreed-facts law-question route are represented.

**Still open:** negative witnesses, stay/disposal discretion, complete source/version proof from the permitted source corpus. Rule 33 remains Partial.


## Rule 34 — current formalisation boundary (30 December 2026)

Rule 34 now has a separate comprehensive safeguard model for notice content, acceptance, performance default, enforcement, alternative notice addresses, costs, without-prejudice confidentiality and disclosure sanctions.

**Still open:** executable 15/10/5-day clocks, 25km and email alternative boundaries, negative witnesses for discretionary/permissive branches, mutatis-mutandis coverage, and source/version proof from the documented corpus only. Rule 34 remains Partial.


## Rule 34A — current formalisation boundary (30 December 2026)

Rule 34A now includes a good-cause condition for further applications, a quantified reasonable-proportion cap bounded by likely recoverable damages, and distinct final adjustment routes.

**Still open:** date and amount boundary tests; judicial discretion and each alternative outcome; mutatis-mutandis reconvention coverage; and permitted-corpus source/version proof. Rule 34A remains Partial.


## Rule 35 — current formalisation boundary (30 December 2026)

Rule 35 now explicitly models sworn discovery and the three distinct Form 15 response routes. The existing model spans subrules (1)–(15), including inspection, production, sanctions and document definitions.

**Still open:** exact deadline arithmetic, negative witnesses for each field/branch, discretion and sanctions, and permitted-source amendment/version proof. Rule 35 remains Partial.


## Rule 36 — current formalisation boundary (30 December 2026)

Rule 36 now expressly represents second/final medical examination, examination of a death-damages claimant where requested and health relevance alleged, and property inspection with a 10-day cap and judge dispute route.

**Still open:** expense arithmetic, property-prejudice discretion, exact deadline boundaries, complete remaining subrules, expert-route adversarial tests and source/version proof from the permitted corpus only. Rule 36 remains Partial.


## Rule 36 — objection/report precision (30 December 2026)

The objection model no longer demands irrelevant alternative-date and increased-expense particulars for every objection; these are conditional on the objection category. Reports expressly require written results and opinions.

**Still open:** adversarial category-specific witnesses, deadline arithmetic, remaining subrules and source/version proof. Rule 36 remains Partial.


## Rule 37 — current formalisation boundary (30 December 2026)

Rule 37 now distinguishes the defendant's fallback conference notice after plaintiff default, the Registrar referral for disagreement, the complete Rule 37(6)(a)–(l) minutes checklist and judge-conference safeguards.

**Still open:** exact deadline arithmetic, costs/discretion tests, full Rule 37A integration and permitted-corpus source/version proof. Rule 37 remains Partial.


## Rules 38 and 38A — current formalisation boundary (30 December 2026)

Rule 38 now distinguishes court-set affidavit terms, commission timing/deposition terms, within-Republic commissioner subpoenas and oral/interrogatory examination routes. Rule 38A's existing model covers written party consent, referee particulars, court-confirmed powers, suitability, referee consent and remuneration.

**Still open:** adversarial tests, exact deadline boundaries, and source/version proof from the permitted source corpus only. Both Rules remain Partial.


## Rule 38 — audiovisual order proof (30 December 2026)

The Rule 38(9) model now has theorem-level extraction of the court-order and directions requirements. **Still open:** negative witnesses and full source/version proof; Rule 38 remains Partial.


## Rule 40 — current formalisation boundary (30 December 2026)

Rule 40 now explicitly separates applicant eligibility from registrar referral, represents replacement-practitioner discretion and signed gratuitous representation, and models opponent challenge and the sheriff-first costs distribution.

**Still open:** adversarial field-level witnesses, pro-rata costs cases, discretion and permitted-source amendment/version proof. Rule 40 remains Partial.


## Continuation audit — repository baseline, source-boundary and register reconciliation — 30 December 2026

- [x] Re-read the live repository instructions, milestone plan, source baseline, source coverage index, amendment register, Rule semantic register, subrule inventory, Lean provenance inventory, progress ledger and outstanding-boundary ledger at the current `main` head.
- [x] Confirmed the live `main` head is `72a7a24e0629568244f92001399d0ed22bacd631`; this matches the supplied checkpoint. No branch or pull request was created.
- [x] Confirmed the formalisation programme is still in Phase I. M0–M4 remain in progress; M5–M9 remain outstanding. The independent A1–A8 audit has a formal entry gate: M9 candidate SHA must first be frozen. Do not describe the current work as having completed the independent audit.
- [x] Reconciled the current provenance header against the live `docs/LEAN_MODEL_PROVENANCE.md`: 3,849 declarations across eight Lean modules and 344 module/section groups, of which 323 groups have explicit Rule/Gazette/document source links at that historical checkpoint; superseded by the current 4,066 / 372 / 351 inventory.
- [x] Reaffirmed the controlling user-imposed source restriction: Rule formalisation may rely only on `Uniform-Rules-of-Court.md` and source material already included directly in the repository's Uniform Rules source documentation. An express external-instrument cross-reference may be recorded as a dependency, but its contents must not be imported unless that instrument is already in the documented source corpus.
- [x] Identified a source-scope contamination risk in `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md`: its “Proof boundary and open work” section lists case-law authorities as review leads. Those authorities are not to be used as premises, validation sources or supporting authority for this Rule-by-Rule formalisation under the present source restriction. The Rule 48 model must be assessed only against the supplied Rule text and the directly documented Uniform Rules source materials. The existing case-law references are not treated as evidence of Rule 48 completion.
- [x] Confirmed the current milestone sequencing remains M0–M9 first, then A1–A8 after candidate freeze. A source gap blocks only the affected proposition/version; it must not stall unrelated formalisation.
- [ ] Reconcile every specialist Rule audit against the same source-boundary rule; identify and quarantine any non-admitted case law, commentary, external legislation, secondary consolidations or web-derived assertions from Rule formalisation evidence.
- [ ] Complete M1–M4 clause-by-clause source-to-predicate closure and adversarial test coverage across all 91 Rule identifiers; all current “Partial” statuses remain unchanged.
- [ ] Complete M5–M8: Schedules/forms, amendment history, Division/seat directives, integrated ontology and cross-rule assurance.
- [ ] Complete M9 and freeze the initial candidate SHA before commencing A1–A8.
- **Disposition:** no Rule or milestone is promoted to Complete by this audit. The audit is a register-integrity and source-boundary correction only; Lean was not built in this GitHub-API-only pass, so no new compilation claim is made.


## Rule 26–29 integrated implementation checkpoint — 31 December 2026

The Rule 25–26 cross-rule proof repair passed full Lean build and unfinished-proof/axiom guard in run #52980511364. The subsequent Rule 27–29 batch is committed in `351e81e5ce28dccb89f55ed8f0c255bd92e79820` and `3083a13fdcf025b4fd00cc03af5397de8d1e358f`; its integrated build and refreshed provenance/site validation are pending. Rule 28's seasonal-exclusion scope remains an explicit interpretive/source-boundary issue.


## Rule 26–29 implementation validation — 31 December 2026

Rule 25–26 cross-rule proof repair passed full Lean build #52980511364. The subsequent Rule 27–29 integrated batch passed full Lean build and unfinished-proof/axiom guard #52981372798. Provenance is reconciled to 4,128 declarations in `29145b69fa2609e8eb70b3337f4db4ce7cf1d0ec`; fresh Pages/source/browser check pending. Rule 28 seasonal-scope and source/version work remain open; all affected Rules remain Partial.


## Rules 30–32 regression checkpoint — 31 December 2026

The integrated Rule 30–32 test batch is committed in `39fd36ef856a82172309012572a848cefcfc8a08`; full Lean build pending. It adds no named declarations, so the provenance inventory remains 4,128. Rule statuses remain Partial.


## Rules 30–32 validation — 31 December 2026

The integrated Rules 30/30A, 31 and 32 regression suite passed run #52982614936. Provenance line references were refreshed in `c9b4db491ee4579677904b00b21c19edf477d77d`; fresh Pages/source/browser validation pending. Rules remain Partial.


**Rule 31–32 follow-up:** the Form 2B/Form 2C, registrar, Rule 32 claim-classification, evidence, partial-defence and costs cross-model tests passed Lean run #52983175196. Remaining closure items are recorded in docs/RULE31_32_DEFAULT_AND_SUMMARY_JUDGMENT_AUDIT.md; no status promotion.


## Rule 33–34A follow-up checkpoint — 31 December 2026

Initial Rule 33/34A regression suite passed #52983373067. Rule 33(2)(a) was then tightened to require the correct signature route for both represented and personally represented parties in mixed cases; the corrected build is pending. No Rule status promotion.


**Rule 33 correction validation:** the corrected per-party signature obligations for mixed representation passed full Lean build in run #52983788596. All Rule 33/34A status remains Partial pending remaining source/version and exhaustive clause gates.


## Latest grouped implementation queue

Rule 37A adverse-cost sanctions, Rule 40 indigent eligibility/continuation/financial threshold, and Rule 41A Form 27 notice/urgent dispensation have been expanded in one integrated regression batch. Positive and negative Lean examples are committed; the integrated build is pending. Continue with Rules 37B/40/41A cross-model and remaining deadline/source-boundary cases, then move to the next coherent multi-Rule group. Do not promote any Rule to Complete on compilation alone.


The expanded Rule 41A lifecycle suite covers referral, leave after commencement, joint-minute prerequisites, multi-party and multi-issue pathways, confidentiality, without-prejudice settlement handling and mediator fees. Its initial test placement failed declaration ordering; it has been relocated after the Rule 41A model definitions. The provenance line map is refreshed to 4,132 declarations in `4f4442d2ee99ac05e1dab37a11ffcc93823ab90f`.


Rule 37B now has an additional calendar-boundary batch for month-end, leap-day and invalid-date cases on the 24-month set-down period and invalid dates on the 30-court-day registrar notice period. The 4,132-entry provenance map has been refreshed in `a49c633e9ba07c5b868e11b2a8ac82fc0059683e`; Lean and Pages validation pending.


Rule 41(1)–(4) now has an additional regression batch for pre-/post-set-down withdrawal, consent/leave gates, costs consequences, abandonment, immediate registrar notification and judgment on an unperformed written settlement after five days' notice. Lean run #52998485477 passed; Pages/provenance/source/browser run #52998545029 passed against the 4,132-entry inventory. Provenance line map refreshed in `07e481abb34064a48f3a541f424d468de663fc5c`.


The Rule 41A(8)(e) to Rule 41(4) cross-rule bridge is Lean-validated in run #52999932639; Pages/provenance/source/browser validation passed in run #53000003941. It is deliberately scoped to an actual application for judgment on an unperformed mediation settlement and does not require enforcement proceedings for every mediated settlement. The named declaration inventory is now 4134; the refreshed provenance/site check is running in #52999699667.


Rule 41A now has additional definition-level tests for voluntary agreement, mediator impartiality and independence, and ordinary/urgent notice routes. The urgent dispensation is expressly tested not to waive without-prejudice or non-filing status. The 4,134-entry provenance map is refreshed in `3ff9ff6fc60020ba9d6b7e71cbdf7a6f7bd73398`; Lean and Pages validation pending.


A further Rule 41A date batch adds cross-year public-holiday, Christmas/New Year, leap-day, month-end and invalid-date tests for its 30-court-day and 5-court-day clocks. Implementation commit `fdce2db4f2c0567845d773b22a844934c9e01a62`; Lean and fresh Pages validation pending. Provenance line references refreshed in `03818eb5411c2fc1f2359a105970155cba12f8e3`.


Rule 41A(3)(b) now has a typed directing-authority model limited to Judge, Rule 37A Case Management Judge and the court, with a before-judgment gate and positive/negative witnesses. The provenance inventory has increased to 4138 declarations in `f8366826a93f3eace267a4f4691ddaf2a68bfa66`; Lean and Pages validation pending.


## M5 — active-form schema/evidence ledger — 31 December 2026

Added [the 38-form schema and evidence matrix](FORM_SCHEMA_COMPLETION_MATRIX.md). It reconciles field-slot catalogue presence, selective executable validation and source-image proof for every active form. This closes the absence of a single per-form evidence dashboard, not the underlying M5 acceptance criteria. Full schemas and full primary-image proofreading remain open; Form 16B's Rule 54 field discrepancy remains expressly unresolved. M5 stays Partial.


## M5 — summons/rescission document checks — 31 December 2026

Forms 2B, 2C, 9 and 10 now have additional source-derived document-completion predicates and positive/negative Lean theorems. Forms 9/10 retain the variable notice-to-defend period and enforce the printed 20-day subsequent pleading period in Form 10. The code batches passed full Lean CI (#1437 and #1438). The provenance size/module count were corrected after Pages CI exposed a one-declaration count error; the latest Pages rerun is pending. This is targeted form validation, not complete schemas or M5 closure.


## M5 — cumulative Schedule-form implementation update — 31 December 2026

The form layer now has additional source-derived document-completion predicates across First Schedule Forms 1, 2, 2(A), 2B, 2C, 3, 7–16, 18–21, 20A and 21A, and Second Schedule Forms A, B, C, D, E, F, H, I and J. Positive and negative Lean theorems are registered in the CI theorem-presence guard, and declaration provenance is updated. The exact per-form scope and limitations are in [FORM_SCHEMA_COMPLETION_MATRIX.md](FORM_SCHEMA_COMPLETION_MATRIX.md).

This does **not** close M5. All 38 active forms have field-slot inventories, but many lack complete types, conditional requiredness, allowed values and cross-field/workflow validation. 37 active forms now have full field-by-field visual comparison recorded; one remains open. Form 16B has full page-image comparison; its separate Rule 54 discrepancy remains open. Form 21 conditions 4–5 are no longer an unmodelled area: `Form21BidAndSheriffSafeguards2024` covers disputed-bid re-auction, non-binding sheriff mistakes and optional rectification, suspicion-gated refusal/provisional acceptance, bidder ability to pay and optional immediate re-auction after refusal. Fourteen positive/negative regressions are recorded. The integrated sale-to-registration workflow composes the conditions 4–5 event model with the six other sale, default, possession, conveyancer, financial and transfer models. A typed Rule 46(11) chronology now checks report/notice before cancellation, re-auction after cancellation and transfer after re-auction; a separate evidence-reference audit checks non-empty record references without making them legal preconditions. Remaining work is calendar-date validity, evidence authenticity/actor provenance, full event-lifecycle chronology beyond the cancellation/bid-dispute/refusal re-auction paths, and complete typed field coverage. Second Schedule Form D now has conditional encumbrance accounting: details are required when encumbrances exist, while an empty exception list is permitted where none exist under the form's standard wording; three positive/negative Lean theorems cover both branches. Its historical currency remains unverified; additional First Schedule forms still need deeper schema validation. M5 remains Partial.


## M5 — Form 21 clause-level gap confirmed — 31 December 2026

The Form 21 schema matrix now records three separate formalisation layers: a document-presence checklist for conditions 1–14 (19 regressions), event workflows for cancellation/re-auction/loss recovery, possession/eviction and conveyancer replacement (12 regressions), and a typed financial-terms schema (six regressions). Full field-by-field visual comparison is recorded against GN R.5560/2024, GG 51627, pp. 24–26. The integrated seven-model auction-to-registration predicate and Rule 46(11) cancellation, bid-dispute and sheriff-refusal re-auction chronologies are now implemented. Remaining work is evidence authenticity/actor provenance, full event-lifecycle chronology, the blank commission in 9(a), complete typed title/insurance/transfer/occupation fields, exact date/currency boundary assurance, and exhaustive Rule 46/46A cross-rule checks. Form 21 remains **Partial**; image proof is met but semantic and end-to-end schema gates remain open.


### Form 21 source-proof distinction — 31 December 2026

The later source-audit pass records full field-by-field visual comparison of current Form 21 against GN R.5560/2024, GG 51627, pp. 24–26. This supersedes the earlier page-level-only status note. Form 21's image-proof gate is met; its schema and workflow gates remain open, so the form and M5 remain Partial.


## M6 — verified amendment-row corrections — 31 December 2026

The impact map's instrument rows now agree with its existing primary-source evidence for GN R.1546/1978 (Rule 70(1), Gazette 6120 p. 14) and GN R.2164/1987 (Rule 70(10), Gazette 10958 p. 34; commencement 2 November 1987). The five older tariff source gaps remain unchanged. GN R.773/R.775 1982 operative-page proof and the original GN R.3553/1969 Gazette remain separate open source limitations. No amendment chain is promoted to Complete by this correction.


### GN R.1546/1978 — distinct Rule 70 effects

The Gazette 6120 p. 14 check verifies the Rule 70(1) “100”/“50” substitution. It does not establish the separate annotated-consolidation attribution that GN R.1546 changed Rule 70(11)'s general uplift from 50% to 100%. The latter remains secondary-source only until the operative clause is verified against the Gazette and reconciled with GN R.3553/1969. Keep the two effects separate in the historical model.


### Rule 70(10) — verified 1987–1989 interval

The historical model now represents 13 September 1985–1 November 1987 as unknown pending GN R.2094/1985, but 2 November 1987–9 March 1989 as a 35% uplift excluding Section I under GN R.2164/1987 clauses 42 and 43(2). The earlier blanket unknown interval has been narrowed; the R.2094 source gap remains open.


## M5 — Form 21, Form 17 and Form 26 workflow batches — 31 December 2026

Form 21 has been advanced with separate models for judicial cancellation/re-auction/loss recovery, purchaser-possession eviction and sheriff conveyancer replacement, plus typed financial inputs. Form 17 now distinguishes the ten-day respondent reply from the no-defence route. Form 26 now enforces the sequential ten-day inspection and ten-day opposition windows, with objection particulars and an unopposed taxation branch.

The eight-module Lean build and unfinished-proof/axiom guard passed in runs #1456–#1459. The provenance inventory, legal coverage, site and browser checks passed in Pages run #2861 at commit 440474615eddb0ab8055a3d8157b6db8dc4820f0. The current declaration inventory is 4,431 across eight Lean modules; this is an engineering inventory, not a legal-completeness metric.

**Remaining M5 boundary:** one active form still lacks full page-image comparison; Form 16B's Rule 54(8)(d)(iv)–(v) source/form discrepancy still requires legal disposition; Form 21's conditions 4–5 now have a separate permissive event model with positive/negative regressions; the remaining gap is integration into the end-to-end auction-to-registration state machine and richer typed event provenance, alongside the source-blank condition 9(a) commission and complete typed transfer/occupation/insurance workflows; Form 17 and Form 26 now have date-resolved deadline models, Rule 27(3) late-response condonation bridges and Rule 27(1)/(2) late-extension/expiry-consequence bridges; remaining forms' complete typed/conditional schemas and workflow coverage remain open; independent practitioner review remains outstanding. M5 is Partial.


## M5 — Form 17 and Form 26 workflow boundaries — 31 December 2026

- **Form 17 / Rule 43:** the predicate requires the applicant notice and annexed statement; where the respondent intends to defend, it requires Registrar filing within the printed ten-day period, a Rule 6(5)(b) address, service on the applicant/attorney, admissions/denials and a concise defence. The no-defence route does not require a reply. It does not calculate the deadline from actual service, model extension/condonation or assess substantive defence sufficiency. Full page-image proof remains open.
- **Form 26:** the event model enforces a ten-day inspection period followed by a distinct ten-day opposition window, requiring item identification and brief reasons; an unopposed route is permitted only after both windows expire. It does not calculate service dates, resolve calendar-day/court-day treatment, weekend extensions or judicial relief. Full page-image proof remains open.
- Both Lean increments passed the eight-module build and unfinished-proof/axiom guard (Form 17 run #1458; Form 26 run #1459). Provenance/site checks passed through Pages run #2861. M5 remains **Partial**.


## Form 26 deadline resolution — 31 December 2026

The earlier boundary statement that Form 26 still lacked date-resolved deadline calculation is superseded. The current model applies Rule 1's default court-day unit to the unqualified ten-day periods and Rule 70(3B)(b)'s 16 December–15 January exclusion to both. The example receipt date 10 December 2026 resolves to inspection expiry 26 January 2027 and opposition expiry 9 February 2027. Weekend/public-holiday counting is delegated to the existing South African calendar engine. Court-ordered variation and condonation remain open. Lean verification of this latest change is pending.


## Form 26 Rule 70(3B) deadline validation — 31 December 2026

The date resolver now passes the eight-module Lean build and unfinished-proof/axiom guard in [run #1464](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53024642083). The example inspection and opposition expiries, Rule 1 court-day unit and Rule 70(3B)(b) year-end exclusion are kernel-checked. The provenance line-map correction passed final provenance, legal-coverage, site and browser validation in [Pages run #2895](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53025085475). The remaining Form 26 limitations are primary page-image proof, independent legal review, and any case-specific variation/condonation.


## M2 — Rules 35–37 adversarial regression update — 31 December 2026

**Evidence:** six positive/negative Lean witnesses added in commit `c8315948e14dba7bd75cb37a876682210c4d787a`; full Lean build and unfinished-proof/axiom guard passed in [run #1466](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53026633277).

- Rule 35: Form 11 discovery affidavit accepts a complete sworn affidavit and rejects the missing-oath case.
- Rule 36: conditional objection particulars are tested by ground; a place/date/time objection with its alternative particulars is valid, while an expense objection without increased-expense particulars is invalid.
- Rule 37: the cumulative minutes checklist accepts the complete record and rejects missing party signatures; judicial disclosure of settlement reaction without consent is invalid.

**Disposition:** these tests strengthen represented predicates; they do not close the Rule clauses, source/version chain, date computation, remedies, or independent review. Rules 35–37 remain **Partial**. No milestone is advanced to Complete.


## M2 — Rule 36–37 deadline boundary evidence — 31 December 2026

Six date-level examples now exercise Rule 36's 15-court-day medical-examination notice and five-court-day objection, plus Rule 37's ten-court-day plaintiff notice and thirty-court-day defendant fallback after the plaintiff period expires. The Easter/April 2026 examples include Good Friday, Family Day and Freedom Day; a one-court-day-short Rule 36 notice is rejected. Exact expected expiries are recorded in `FORMALISATION_PROGRESS.md`.

The initial `decide` evaluations exhausted Lean's deterministic heartbeat limit. Replacing them with `native_decide` resolved the evaluation issue; the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1468](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53027388580), commit `88f8ae45b3fa376f63d1942a758993402cdf57c8`.

**Remaining boundary:** these selected clocks do not close all Rule 36/37 timing. Expert notice/summary, medical-record/report, joint-minute, plan/photo, discovery-after-trial-notice, party-preparation-list, minute-filing and backward conference cut-offs still need dedicated boundary fixtures and source/version reconciliation. Both Rules remain **Partial**.


## M2 — Rule 36/37 date resolver and backward-cut-off update — 31 December 2026

The existing Rule 36 medical-examination earliest-date resolver is now exercised by a date-level example. Rule 37 gains a named 25-court-day backward resolver for the minute-filing cut-off. Four additional regressions verify the Rule 36 medical-examination date and Rule 37's conference, preparation-list and minute latest dates across the April/June 2026 calendar.

The first code attempt duplicated the existing Rule 36 resolver; Lean caught the duplicate declaration. The redundant definition was removed and the existing function reused. The corrected full Lean build passed in [run #1470](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028056422). The provenance inventory now records 4,447 declarations across eight modules and 391 module/section groups; provenance/site validation passed in [Pages run #2911](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028131910).

**Remaining boundary:** exact deadlines not yet covered include Rule 36 medical records/reports, expert notice/summary, joint expert minute and plan/photo admission, and Rule 37 discovery after trial notice plus other minute/conference interactions. Complete source/version, discretion, remedy and independent review gates remain open. Rules 36–37 remain **Partial**.


## M2 — Rule 35–36 discovery and expert-evidence deadlines — 31 December 2026

Twelve date-level regressions now exercise the existing Rule 35 discovery/further-document resolvers and Rule 36 medical-record, report-notification, joint-expert, plaintiff/defendant expert notice/summary, plan/photo and examination-report resolvers. The precise tested dates are recorded in `FORMALISATION_PROGRESS.md`.

The first CI attempt exposed four incorrect expected dates, not a model defect: the hand calculation omitted the observed Monday 10 August 2026 holiday after National Women's Day fell on Sunday 9 August. The expected dates were corrected against the repository's statutory holiday engine. The full Lean build passed in [run #1472](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028790094).

**Remaining boundary:** Rule 35's 15-day-before-trial particulars and five-day-before-hearing original-document notice still need backward date fixtures. Rule 36's full objection, expense, property-prejudice and judicial-variation outcomes remain incomplete. Both Rules remain **Partial**.


## M2 — Rule 35 backward dates and Rule 37(1) discovery date — 31 December 2026

Rule 35 now has named backward resolvers and date fixtures for the 15-court-day trial-document-particulars response and five-court-day original-document production notice. Rule 37(1)'s 15-court-day discovery-after-trial-notice resolver also has a date fixture. The examples resolve a 30 June 2026 trial/hearing to 8 June and 23 June respectively, and a 2 April 2026 trial-date notice to 28 April for Rule 37 discovery.

Lean validation passed in [run #1473](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53029182184). The four new Rule 35 declarations were reconciled in the provenance inventory; the exact 4,451-declaration/site check passed in [Pages run #2918](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53029256233).

**Remaining boundary:** these date resolvers do not close the Rule 35/36 clause semantics, privilege and exception handling, discretionary relief, costs, amendment/version proof or independent review. Rules 35–37 remain **Partial**.


## M2 — Rule 34 and 34A adversarial and trigger-boundary update — 31 December 2026

Rule 34 now has positive/negative witnesses for 15-day acceptance, authorised late acceptance, alternative address constraints, pre-judgment confidentiality and five-day enforcement notice. Rule 34A has adversarial witnesses for the quantified payment cap, good cause and contribution/indemnity adjustment scope.

A substantive Rule 34A overconstraint was corrected: confidentiality under subrule (8) now applies only where an interim-payment order exists; the subrule (9) consent requirement for discontinuance/withdrawal applies only where an interim payment or order has been made. The model now distinguishes an actual interim payment from an order and proves the trigger boundaries. Lean validation passed in [run #1475](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53030182930); provenance/site validation passed in [run #2923](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53030356256).

**Remaining boundary:** Rule 34's exact 15/10/5-day date resolvers, all costs and discretion branches, Rule 34(14) application variants, and Rule 34A's complete adjustment pathways and date/source proof remain open. Both Rules remain **Partial**.


## M2 — Rule 34 date-level boundary update — 31 December 2026

Rule 34 now has date-level regressions for the 15-court-day acceptance period, ten-court-day performance period, five-court-day enforcement notice and five-court-day post-costs-judgment reconsideration notice. The 15-day test also rejects a date one court day short across the April 2026 public-holiday interval. The costs-reconsideration date resolver is new; the existing acceptance/performance/enforcement resolvers were reused.

An initial implementation duplicated existing resolvers and displaced the canonical performance resolver from its proof use. The duplicate definitions were removed and the original resolver restored. The corrected full Lean build passed in [run #1478](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53031282864); exact provenance/site checks passed in [run #2928](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53031351262).

**Remaining boundary:** Rule 34 still needs full costs/discretion and Rule 34(14) application-variant coverage. Rule 34A still needs remaining means/discretion and final-adjustment pathways. Both Rules remain **Partial**.


## Rules 33 and 34A — semantic correction batch (31 December 2026)

- **Rule 33(3):** removed a duplicate hearing model and retained one canonical structure. Document reference and inference are optional powers; the predicate now requires necessary annexures only when either power is exercised, and trial-equivalent proof treatment only when an inference is drawn. Positive/negative examples cover non-exercise, compliant exercise, missing annexures and missing trial-equivalent proof. Lean run #1505 passed.
- **Rule 34A(7)–(9):** court-directed further procedure/early trial is conditional on an application; an interim-payment order must not be pleaded and must not be disclosed before quantum is determined. The corrected witnesses passed in Lean run #1505.
- **Rule 34A(1), (2), (4)–(5):** new Rule34AOrderFullyPermitted composes the qualifying injury/death claim, expiry of the notice-to-defend period, application, Rule 34A(2) affidavit particulars and documentary proof, and the independent liability/judgment, justness, reasonable-proportion and insurance/means requirements. Four witnesses cover the valid route and missing application, affidavit particulars or documentary proof. Code commit 465901d23df245452ae3ae3cb71f80808137b4f8; integrated Lean run #1506 pending at checkpoint time.
- Documentation updated in the Rule semantic register and M2 milestone plan. Rules 33 and 34A remain **Partial**; this batch does not close their source/amendment proof, remaining discretion, complete interaction tests or independent review.


## Form 21 — conditions 4 and 5(a)–(c) bid and sheriff safeguards (31 December 2026)

- Added a separate typed event model rather than folding optional powers into the printed-condition checklist.
- Condition 4: a bid dispute may lead to re-auction, but the model does not compel re-auction merely because a dispute exists.
- Condition 5(a): a sheriff's selling mistake cannot be treated as binding; rectification remains optional and requires an actual mistake.
- Condition 5(b): refusal or provisional acceptance is gated by the sheriff's suspicion that the bidder cannot pay the deposit or balance; the alternatives cannot both occur. Provisional satisfaction is tied to a provisional acceptance.
- Condition 5(c): a re-auction after refusal is gated by refusal under the suspicion pathway; the field now explicitly records that the re-auction is immediate.
- Fourteen positive/negative examples cover optionality and invalid event combinations. Full Lean run #1508 passed before the immediate-field naming refinement; #1509 is pending. The provenance refresh records 17 new declarations and exact line mappings; Pages/source validation #2946 is pending.
- Form 21 remains Partial. This tranche does not close the commission blank in condition 9(a), the fully typed title/insurance/transfer/occupation terms, richer event provenance/chronology and exhaustive Rule 46/46A interaction, or M5's full 38-form/source-proof exit gate.


## Rule 34A — injury/death causal nexus and complete order gateway (31 December 2026)

- Rule 34A(1) now requires that medical costs or loss of income arise from physical disability or death, in addition to an eligible personal-injury/death damages claim, expiry of the notice-to-defend period, and an application.
- The new positive/negative theorem proves the nexus requirement; a regression rejects an otherwise eligible application where the causal link is absent.
- Rule34AOrderFullyPermitted composes the application, Rule 34A(2) affidavit particulars and documentary proof, and the independent subrule (4)–(5) liability/judgment, justness, proportionate-amount and insurance/means gates. Four additional regression witnesses reject missing application, affidavit particulars or supporting proof.
- Intermediate Lean failures were resolved: first, theorem projections were corrected for the added conjunct; second, both fixture records were populated with the new causal-nexus field. Integrated Lean run #1512 passed; provenance and Pages/source validation run #2951 passed.
- Rule 34A remains Partial. Source/amendment proof, the Rule 6 interaction, full means/discretion factors, complete final-adjustment paths and independent review remain open.


## Form 21 — conditions 10–13 occupation, transfer, insurance and title safeguards (31 December 2026)

- Added a typed Gregorian occupation commencement date, required with the occupational rental amount where the purchaser is already in possession; invalid dates are rejected.
- Condition 10(a) gates possession on signed conditions, deposit payment and balance security; condition 10(c) allocates risk/profit on possession; condition 10(d)'s no-personal/vacant-occupation warranty is explicitly acknowledged.
- Condition 11(a) gates transfer on condition 9 and either full purchase-price payment or compliance with conditions 7 and 9.
- Condition 12 models the sheriff's discretionary improvements-insurance demand, a positive full-value amount, purchaser proof and policy continuity through registration of transfer, and optional sheriff insurance after purchaser failure at the purchaser's cost.
- Condition 13 requires a title-deed/diagram or sectional-plan basis, servitudes/conditions of establishment and the no-deficiency disclaimer.
- The new workflow/schema tranche and positive/negative witnesses passed in Lean run #1517. The 4,511-declaration provenance, exact line map and Pages/source checks passed in run #2964.
- This remains partial: no independent improvement valuation, full title-reference/encumbrance schema, Rule 46/46A interaction model, commission formula for condition 9(a), or integrated auction-to-registration state machine has been established. Form 21 and M5 remain Partial.


## M5 — Forms 11 and 12 primary Gazette image reconciliation — 31 December 2026

The previously unavailable Gazette image for printed page 75 is now readable. Form 11 was compared across printed pp. 74–75 (PDF viewer pp. 25–26), and Form 12 across printed pp. 75–76 (PDF viewer pp. 26–27). The comparison covers every operative field and instruction in each form, including Form 11's two First Schedule parts, Second Schedule, conditional objection particulars, former-document chronology/custodian, no-other-documents statement and oath/signature; and Form 12's addressee, 15-day response, four document categories, possession/custodian particulars, compelling-order/costs warning and attorney/address block. Existing Form 11/12 Lean predicates and transcriptions agree with the rendered Gazette pages. forms/FORM_SOURCE_AUDIT.md and docs/FORM_SCHEMA_COMPLETION_MATRIX.md now record the completed proof.

This closes the Form 8, 11 and 12 primary page-image blockers; it does not certify independent practitioner review or close M5. The form matrix now has 11 of 38 active form rows without full field-by-field image proof. Form 16B's source/form discrepancy remains open.


## Form D — conflicting secondary text variant, 1 January 2027

The SAFLII one-page reproduction used for the working transcription agrees with that transcription, but the current-facing SA Court Rules portal shows a different date placeholder (20… rather than 19…) and “This property/ies” rather than “The property/ies”. The Department-hosted consolidation confirms only the title and omits the body. Neither secondary source is a primary Gazette/Rules Board instrument. Do not modernise the transcription or treat either variant as authoritative until the Gazette form body/current prescribed version is obtained. The page-image proof remains outstanding.


## 1 January 2027 — Form 21 calendar-validity validation closed

The implementation commit `7c832ec46573284b1d54c7cb7054e9cbf16018b5` passed the integrated eight-module Lean build and unfinished-proof/axiom guard in [run #1548](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53100732147). The provenance/source-consistency documentation head `6e3c7b8c034ee3777168bdc95713f267761a1469` passed all Pages checks in [run #3192](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53101087639), including Playwright browser acceptance. This supersedes the earlier Pages provenance failure in #3189.

The Form 21 calendar-date increment is validated. The following remain open and must not be inferred complete: (1) event actor identity/provenance and authentication of underlying evidence; (2) full Rule 46(11) event lifecycle and remaining Rule 46/46A cross-rule interactions; (3) the blank condition 9(a) commission formula in the prescribed form, which must remain unfilled absent an authoritative source; (4) Form D authoritative body/version and page-image proof; (5) Form 16B/Rule 54 legal resolution; (6) exhaustive source/version and clause-to-predicate reconciliation; (7) remaining typed form schemas and cross-form workflows; and (8) independent South African practitioner review. M5 remains Partial; no repository-wide completion claim is made.

## Integrated pleading-sequence and Rule 6/23 validation boundary — 1 January 2027

The current integrated Lean head `111d06ec60127affa21e2797ab2ed7ac0477d4f9` passed the full eight-module build and unfinished-proof/axiom guard in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796). The validated changes include Rule 6(5)(c) date-relative opposition selection feeding the Rule 23 no-opposition set-down route; Rule 8(11)'s inclusive 16 December–15 January seasonal pleading exclusion with 26 January 2027 as the last tested date for a 10 December 2026 notice; a Rule 26 other-pleading route for a court-ordered Rule 8(8) plea; Rule 21's legacy/canonical date-model consolidation and further application/costs countermodels; and Rule 20's multiple-distinct-claim positive/non-trigger witnesses.

The exact declaration inventory has been regenerated to 4,692 declarations across eight Lean modules and 406 module/section groups, 405 explicitly source-linked, in commit `34950b082401891daecf501de1f5b4b54b04e7fc`. The current Pages provenance, legal-source-consistency and browser pipeline has not yet been run successfully against the refreshed documentation head. Rules 6, 8 and 20–27 remain **Partial**. The full 91-rule pleading-deadline inventory, complete source/version proof, remaining adversarial branches and independent South African practitioner review remain open. No status is promoted merely by a successful Lean build.


## Integrated Rule 31–33 implementation batch — 1 January 2027

Code head `6b8517bb171bceb5ff13c193ba6e864de82d075d` contains 16 new declarations and adversarial examples across the RuleSpecific and TrialAndRemedial modules. Rule 31(5)(d) reconsideration and (5)(e) costs are modelled with explicit unresolved exception handling; Rule 32(6)(b)(ii) now enforces the paid/unpaid balance alternatives and Rule 32(9)(a) attorney-and-client costs are tied to the stay/grounds; Rule 33(2)(b) checks that the selected set-down mode is convenient. Rules 31–33 remain **Partial**. The Rule 31 calendar convention, Rule 32 five-/15-day date calculations, remaining judicial discretion and complete admitted-source/Gazette reconciliation remain open. The final code-head Lean CI result passed in run #1609. Intermediate runs #1607 and #1608 failed on an obsolete positive fixture and are not treated as validation. The Pages/provenance/legal-source/browser pipeline remains pending on the documentation commit.


## Rule 34(14) cross-context implementation — 1 January 2027

Code head `b1f42a38f55b3027f03bc8189099ecc7d646d669` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1610](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53146741422) and adds a Rule 34(14) bridge in `lean/TrialAndRemedialModels.lean`: the selected motion, reconvention or Rule 13 relief context must match its claim predicate, and the extension requires the shared comprehensive Rule 34 safeguard contract. Three positive and two negative fixtures are included. The updated declaration inventory target is 4,716 across 410 groups, 409 explicitly source-linked. Rule 34 remains **Partial**. Lean validation has passed on this code head; the follow-up Pages provenance/source/browser pipeline must pass against the corrected provenance document before the documentation tranche is validated. Pages run #3215 failed only because the pre-existing Rule 34A declaration line references were stale; the 401 TrialAndRemedialModels line references have now been refreshed.


## Rule 35(7) / Rule 36(2)(c) validation — 1 January 2027

Code head `289c2a70c31789c34b823836506b1056ba483285` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1611](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53147605101). The provenance register has been reconciled to 4,722 declarations across 412 groups, 411 source-linked; all declaration names, multiplicities and line references match the eight modules exactly. Rules 35 and 36 remain **Partial**. The corrected Pages/provenance/legal-source/browser pipeline is pending on the documentation commit.


## Rule 34A / Rules 37–40 validated batch — 1 January 2027

Code head `614db8b72dac08047bb1601b889721fd3a92090c` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1623](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53152340188); the Rule40 service-chain tranche passed separately in run #1622. Rule34A order discretion, evidence and cap coupling, final-adjustment justness; Rule37 personal attendance/consent/confidentiality/no-hearing deviation; Rule38A discretionary referral contract; and Rule40 actual-acting obligations are included. Provenance is reconciled to 4,765 declarations across 412 groups, 411 source-linked, with exact name/count/line agreement. Pages provenance/source/browser validation is pending against the refreshed documentation commit. Rules 34A and 37–40 remain **Partial**.


## Rules 41–47A implementation and validation — 1 January 2027

Code head `96132473621ed53f476959245ca775931b9b48ce` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1653](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53185692339). The Rule41 settlement judgment route now distinguishes application eligibility from the actual discretionary order; Rule41A fee allocation depends on actual mediation commencement and honours an alternative agreement; Rule42 separates application/proposed-order notice and actual decision; Rule43 distinguishes respondent default and non-default hearing notice; Rule45 joins sale and third-party safeguards and fills selected attachment/remedy proof gaps; Rule46A makes reserve-failure reporting/reconsideration mandatory while keeping highest-bid sale discretionary; Rule47 distinguishes actual application/order; Rule47A preserves its separate legal-aid exemption.

The complete eight-module declaration inventory is reconciled exactly: 4,825 declaration rows, 4,823 unique declaration keys, 414 module/section groups and 413 source-linked groups; no missing/extra declarations, multiplicity differences or stale line references. The refreshed Pages provenance/legal-source/browser pipeline must still pass on the documentation commit. All these Rules remain **Partial** pending full operative-version/source image proof, exhaustive exception/remedy work and independent practitioner review.


## Rule 48 / Rule 49 actual-date integration — 1 January 2027

Code head \`1949857005d968a7cf86489464c495f43618317b\` adds a Rule 48 timeline joining the court-day periods for review notice, stated case, optional submissions, conditional report, optional further submissions and optional response to further information, plus a Rule 49 date contract joining 20-court-day appeal notice and 10-court-day cross-appeal notice to real Gregorian dates. Positive and negative witnesses exercise trigger sequence and late boundaries. Provenance inventory target: 4,835 declarations / 4,833 unique keys / 415 groups / 414 source-linked. Rules 48 and 49 remain **Partial** pending full branch/calendar coverage, source/version evidence, all remedies/discretion and independent review. Lean run #1655 and the refreshed Pages/provenance/source/browser pipeline remain pending.


## Rule 48–53 actual-date and record-delivery batch — 1 January 2027

Code head cba560b2225f3bb68c7b961bf0a320219a78cd85 covers Rule50 date boundaries, Rule49 accepted-record/late-acceptance semantics and the actual Gregorian/Rule1 40-court-day lapse contract; Rule51 registered post and Rule48/53 actual-date sequences are also indexed. The Rule49 Boolean-state refactor keeps the legal gateways and makes the tests executable.

Validation: #1667 passed the integrated build for 24df0e5465f58f1ff648b7d2feb5c02373339d6f; #1668 passed Rule50 date examples; #1669 passed the Rule49 accepted-record semantic correction. #1670 exposed missing within-40-day facts; #1671 exposed proposition-valued state that could not be evaluated by the executable tests. Both defects were repaired; run #1672 is pending.

Provenance is exact: 4,860 declarations, 4,858 unique names, 420 groups and 419 explicit source-linked groups, with zero missing/extra names or stale lines. Rules48–53 remain **Partial** pending year/holiday/extension cases, service/remedy alternatives, GN R.2642 and GN R.3397/2023 source/page-image proof, cross-Rule assurance and independent practitioner review.


## Rule 49 current/historical record separation and Rule 57 provenance correction — 1 January 2027

The current Rule49(7)(a) record-acceptance route now has its own contract for e-Justice, offline three/two copies and registrar late acceptance by written agreement or affidavit stating that condonation will be sought. The former 40-court-day lapse condition under Rule49(7)(c)–(d), deleted by GN R.6975/2025 effective 30 January 2026, is retained only as a historical pre-30 January 2026 model with distinct identifiers. The current appeal contract no longer conflates the two versions.

Twelve existing Rule57 candidate/qualification declarations have been added to the provenance ledger, with relief-specific source mapping. Inventory is 4,877 declaration occurrences / 4,875 unique keys / 421 module-section groups / 420 source-linked groups. Code head for this correction is pending CI; Pages/provenance/source/browser validation on the resulting docs commit is pending. Rules49 and 57 remain **Partial**.


## Rule 55(1)/(3) endorsement correction — 1 January 2027

Code head 120cf21ffbefa31bd66e8174f5d3f71e163cf52c corrected a substantive scope defect: the Attorney-General/deputy-witness exception no longer substitutes for the distinct general endorsement required by Rule55(3). All Circuit Court process now passes a shared date/signature/general-endorsement/sheriff-direction condition. A negative regression rejects an AG-witness process lacking the general endorsement. Full eight-module Lean build passed in run #1682 (https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53199059287). The recalculated all-module provenance is committed alongside this boundary update; Pages run #3227 failed before refresh solely at the stale Rule55 line entry and must be rerun on the new docs head. Rule55–56 remain Partial; Rule56's explicit coupling to the shared five-subrule Rule39 criminal extension remains open.


## Rule 56 integrated criminal-service and evidence-extension contract — 1 January 2027

Code head 4e816f7cf53bb464921b9b59fcc5d8f8f471672b integrates the Rule56 optional section329 service route with the Rule39 criminal evidence extension record. Selected police service now also requires criminal-proceeding scope, an eligible Rule54/55 process/document and a qualified officer. Rule56(2)'s exact five subrules (Rule39(16)–(19),(21)) are joined by equivalence to the shared extension record; mismatches are rejected. Six declarations and positive/negative examples are added. Provenance count is 4,884 occurrences / 4,882 unique keys / 420 groups / 419 source-linked, exactly reconciled to eight modules. Full Lean run #1683 and refreshed Pages/source/browser validation are pending. Rule56 remains Partial.


## Rule56 integrated validation — 1 January 2027

Code head 4e816f7cf53bb464921b9b59fcc5d8f8f471672b passed full eight-module Lean build run #1683. Documentation/provenance head fd7c4837538725062343f4d06fd76296d63f08c9 passed Pages run #3229, including browser acceptance. Exact provenance: 4,884 occurrences, 4,882 unique keys, 420 groups, 419 source-linked. Rules55–56 remain Partial; source/version and independent South African practitioner review remain outstanding.


## Rule 58 / Rules 59–61 — current semantic batch — 1 January 2027

Rule58's no-particulars bar now requires duly delivered notice/affidavit and expiry of the stated particulars deadline; the failure-to-appear route requires delivered particulars followed by actual failure to appear in support. Rule59's prescribed oath includes the translator's full name. Rule60's sworn route requires an actually produced accompanying certified translation and a Rule59-admitted translator whose admitted language pair matches the document. The Rule60(3) alternative remains available independently of Rule59 where no sworn translation is used. Rule61's integrated model requires actual employment of a competent, faithfully sworn interpreter when evidence is not sufficiently understood, while preserving discretionary competence inquiry and separate cost-allocation exceptions.

Rule58 code head `cd580023232e184512fd2fd143fc325c6da81e0a` passed full Lean run #1685. Rules59–61 corrected code head `dffa28aaa7b54d6f291bbd0dff483150ee52555d` has full Lean run #1687 in progress after repairing the two errors in failed run #1686. Provenance is reconciled to 4,888 declaration occurrences / 4,886 unique keys / 420 groups / 419 source-linked groups, exact against all eight modules. Pages/source/browser checks remain pending. Rules58–61 remain Partial pending exhaustive source/version, exception, boundary, cross-rule and independent practitioner review.


## Rule62 / Rules64–64A integrated date and exception tranche — 1 January 2027

The Rule62 e-Justice document-quality condition now observes the exhibit/facsimile exception in Rule62(2); positive/negative fixtures cover paper/legibility, multi-judge copies, bundles (PDF/non-PDF, conversion agreement and original retention), respondent affidavit details, access and assistance. Rule64 now computes three elapsed calendar years from last document filed and ties its elapsed Boolean fact to the computed date. Rule64A separately computes 30 years from criminal-case disposal and ties the transfer fact to the computed date. The resolver uses Gregorian arithmetic with explicit MonthEndPolicy rather than inventing a leap-day convention.

Code head a7bb7d3550ce7d7e1c28d75469345ba8d032c2ec; combined Lean run #1690 pending. Provenance is reconciled to 4,900 occurrences / 4,898 unique declaration keys / 420 groups / 419 source-linked groups. Exact month-end interpretation and Archives Act source remain open; Rules62,64,64A remain Partial.


## Rules 69–70 reservation and taxation-calendar correction — 2 January 2027

A source-to-model review found an endpoint defect in the Rule 69(4) reservation-fee calendar: the prior court-day difference counted the set-down date itself, although the tariff measures days **before** set-down. The resolver now excludes both the cancellation date (trigger) and set-down date (endpoint), counting only intervening court days under Rule 1. This prevents same-day and next-court-day cancellations from being misclassified as one/two days before set-down. Four anonymous Lean regressions cover same-day, adjacent-court-day, two intervening court days, and a Friday-to-Monday interval.

The same batch adds Rule 70(3C) inclusive seasonal-boundary regressions: 15 January remains within the restricted period, while 16 January is outside it. Existing Rule 70(3B)–(4) date-window and notice models are unchanged. Controlling text is limited to `Uniform-Rules-of-Court.md` Rule 69(4) and Rule 70(3C), read with the supplied Rule 1 definition of court days; no external authority is used.

Implementation commits: `e2dd8da55f7eb7f1a60554fc640b7629690e134c` (Rule 69 endpoint correction) and `29b1b9b264b1c97123bcedd25e566fe5f1ae3db6` (Rule 70 seasonal boundary regressions). The integrated Lean run triggered by the second commit must be checked before validation is claimed. Rules 69–70 and M4 remain Partial: tariff clause/version reconciliation, source image verification, remaining discretion/exception branches and independent practitioner review are still outstanding.


**Validation repair note — 2 January 2027:** the first integrated Lean attempt (#1696) correctly exposed seven stale Rule 69 calendar expectations that had counted the set-down date; those fixtures and the linked integrated witnesses have been recalculated to exclude the endpoint. The first provenance refresh also exposed that the register's 183 RuleSpecificModels grouping/source-link headings must be retained; the refresh was corrected by changing declaration line references in place rather than rebuilding the module section. The corrected Lean run #1698 and Pages run #3237 are the validation gates; no success is claimed until both finish successfully.


**Follow-up proof repair — 2 January 2027:** Lean run #1698 exposed four integrated reservation-fee witnesses whose local `hcount` proofs still used the pre-correction endpoint-inclusive values. Those witnesses have now been recalculated to match the endpoint-exclusive resolver. The corrected code head is `cc03f03c0334ff6f95b4371739f2885c197e983f`; provenance line references are refreshed at `f22c578a8cd46c20ea1f42f68bbaeba9f5a0e530`. The subsequent Lean and Pages runs are the acceptance gates; earlier failed runs remain failures and are not counted as validation.


## 2 January 2027 — Rule 68A / Rule 70 validation boundary

The Rule 68A scope and clock-hour fee calculation, together with the Rule 70 versioned portal-upload tariff presence model, are included in the passing eight-module Lean build [#1821](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53340114664), code head `68c10828d12a5aae4d1a8b91d2666c8571780f31`. The full Pages pipeline [#3589](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53340189928) passed provenance, source-consistency and browser acceptance on documentation head `b808c887118983ea2710423964318cf26bdf69ce`. Live declaration inventory: **5,016 occurrences / 5,014 unique declaration keys**.

These passing runs close implementation-validation for those increments, not the Rule or M4 acceptance gates. Remaining Rule 68A work: Gazette page-image/version proof, rates only where already present in the permitted source corpus, a claim/verification workflow and independent review. Remaining Rule 70 work: full Gazette/version chain, older tariff gaps, all item/exception interactions, operational taxation workflow and independent review. M4 remains 0/21 fully accepted Rules; implementation coverage and CI success do not satisfy the full source/version/cross-rule/practitioner exit gate.


## 2 January 2027 — Rule 68A global-scope correction validated

The opening paragraph's applicability conditions now govern appearance, transport and subsistence predicates. Transport is restricted to actually and necessarily taken journeys between court and the intermediary's residence/business; subsistence requires obligatory absence for intermediary service and evidence for claimed travel distance. The model has 28/28 predicate witnesses, 2/2 clock-hour boundary witnesses and 4/4 distance arithmetic witnesses.

Code `531be0f64665d233bc222bf43c9d10ca1c66c6c3` passed Lean #1824. Provenance `41a4aa2b0f17f8c84ca7ff97cf2937d8620a3471` passed Pages #3597, including source consistency and browser acceptance. The live declaration inventory remains 5,016 occurrences / 5,014 unique keys. The remaining primary-source, rate, operational and independent-review gates are unchanged.


## 2 January 2027 — GN 7648 seat-boundary and trial-roll transition

Structured Column D summaries for 16/16 main/local seats across all nine Divisions are recorded in `docs/HIGH_COURT_SEAT_BOUNDARIES_2026.md`. The GN 7648 paragraph 2 transition is encoded in Lean and passed the integrated build: [#1825](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53349779124). The 5,019/5,017 declaration provenance inventory and full Pages pipeline passed in [#3607](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53349927606).

Remaining M7 boundary: independent transcription proof and geospatial data, circuit-court Gazette inventory, full directive and subsidiary instrument archive, per-seat applicability, local calendar effects and current operational Court Online channels. M7 is not accepted.
