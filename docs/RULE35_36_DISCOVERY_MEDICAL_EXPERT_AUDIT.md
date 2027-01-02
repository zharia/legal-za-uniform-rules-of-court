# Rules 35–36 — discovery, medical examinations and expert evidence audit

**Audit date:** 31 December 2026
**Source boundary:** supplied Uniform Rules transcription, Rule 35 at source lines 2556–2722 and Rule 36 at lines 2725–2904. The formalisation uses no external cases, commentary or legislation.

## Rule 35 coverage

The existing models represent the initial discovery demand and 20-day period; discovery on oath in Form 11; separate schedules for documents in possession, validly objected to, and formerly held; bundle-description conventions; omitted witness statements, privileged communications and pleadings/notices; further discovery and sworn non-possession/location statements; Road Accident Fund/vehicle-owner/driver/insurer/employer and cedent routes using Form 12; Form 13/Form 14 inspection procedure and five-day windows; exclusion of undisclosed material absent leave; court-ordered compliance and dismissal/strike-out consequences; trial-document particulars; admission notices and the silence/express-refusal distinction; production of originals; court-ordered production under oath; Form 15 pleading-reference routes; application discovery; pleading-stage inspection; and Rule 35/38 document definitions.

The regression batch adds positive/negative examples for the discovery affidavit, further-discovery non-possession/location route, Form 13/14 inspection, continuing default after court order, trial-document particulars, original-document production, Form 15 reference notices and pleading-stage inspection. The latest refinement makes the Rule 35(3) response explicitly sworn and due within ten days even when whereabouts are unknown; if whereabouts are known, they must additionally be stated. Rule 35(5) now has separate Form 12 branches for an RAF-party action, a section 21 vehicle action and a plaintiff suing as cessionary against the cedent.

## Rule 36 coverage and semantic corrections

The existing models cover medical-examination notice and expenses, five-day objections and alternatives, deemed agreement, judge determination of disputes, second/final examination, death-claimant examination, property inspection and ten-day availability, medical reports and records, expert notice/summary timing, joint expert minutes, and plan/photograph admission.

Four semantic corrections have now been made in the canonical predicates:
- Rule 36(8)(b): a complete copy of a medical report must be furnished immediately when another party requests it. The model now has a request trigger and a conditional furnishing duty.
- Rule 36(4): medical records are to be made available within ten days only insofar as the claimant is able to do so. The model now makes ability an explicit condition instead of imposing an unconditional duty.
- Rule 36(10)(a): the plan/diagram/model/photograph route now requires the notice within 60 days after close of pleadings, an offer of inspection and a ten-day admission request before the failure-to-admit consequence can make the item receivable on mere production.
- Rule 35(1): the discovery scope now represents the rule's inclusive reach to matters whether or not they arise between the demanding and disclosing parties. A particular demand need not concern a non-party issue; the old field name and mandatory interpretation obscured that distinction.
- Rule 36(9): expert disclosure conditions are now conditional on a party intending to call an expert, with leave of court or consent of all parties represented as an express alternative. The previous predicate incorrectly imposed conference and expert-summary obligations even where no expert was to be called, and failed to model the statutory exception.
- Rule 36(9A): the joint-minute deadline is triggered by experts being in the same area of expertise, not by whether a single joint expert was considered. The endeavour to appoint a single joint expert is represented as a separate party obligation.

The new Rule 36 witnesses exercise copy-on-request, ability-conditioned medical records, the corrected plan/photograph gateway, second/final examination, death-claimant examination, property-inspection ten-day cap, and separate plaintiff/defendant expert disclosure periods even when both parties intend to call experts.

## Validation and remaining closure

The Rule 35–36 batch is committed in lean/RuleSpecificModels.lean and is awaiting integrated Lean build. The Rule 36 semantic corrections are in the same batch. Rules 35–36 remain Partial.

Remaining work includes exhaustive clause-by-clause negative witnesses for every Rule 35/36 route, complete Rule 35(5) RAF/cessionary route coverage, Rule 36 expense/treatment and single-joint-expert exceptions, source/version proof and independent review. Invalid trigger-date rejection is tested for all 16 computed Rule 35/36 expiry and backward-cutoff functions. All 16 functions now also have positive month-end, year-rollover, leap-day and Easter/public-holiday boundary witnesses. No Rule is promoted to Complete.

## 31 December 2026 — Rule 35/36 semantic refinement batch

The canonical Rule 35 discovery scope field has been renamed to express the inclusive "whether or not" reach of subrule (1), rather than implying that every discovery demand must concern a matter outside the relationship between the two parties. Rule 36(9) now vacuously passes where neither party intends to call an expert, and permits the express leave/consent exception instead of requiring ordinary notice and summary conditions. The expert deadline theorem now explicitly assumes the exception is absent. Rule 36(9A)'s joint-minute deadline now follows the shared-area-of-expertise trigger; the single-joint-expert endeavour is independently represented. Six positive/negative regression examples cover these semantic boundaries. Code commits: `ada5f62dfac4a2b9ec1139f8d49691705af2f4a1` and `04a3e9ba0dbe019c2c440240a3203ae30eeaa3a8`. Lean validation pending.


The Rule 35(3) and 35(5) extension is in `fb8d0093d3ceb3f140940c1f0cf1644438c32b25`, with four non-possession witnesses and four special-route witnesses. The original-document production predicate was also tightened to make the five-day notice / leave condition a precondition only when a party actually demands production at the hearing; this avoids treating an unused production right as a breach. Both positive and negative fixtures now explicitly activate that demand. See `5d8c026788a7b9b36fbd19b09deed229be9c83ea` and fixture correction `fc48b32aeed7bb0e88837cfc7b4ab54514dd74aa`. The Rule 35–36 integrated batch passed full Lean build and unfinished-proof guard in [run #52990843807](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52990843807) for commit `fc48b32aeed7bb0e88837cfc7b4ab54514dd74aa`. Rules 35–36 remain Partial: source/version reconciliation, remaining exhaustive route negatives and independent audit are still open.


## 1 January 2027 — Rule 35(7) / Rule 36(2)(c) validation

The Rule 35 application gateway and Rule 36 conditional expense/cap/costs model passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1611](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53147605101) for `289c2a70c31789c34b823836506b1056ba483285`. The all-module provenance inventory has been reconciled to 4,722 declarations across eight modules, 412 section groups and 411 source-linked groups. The Pages/provenance/legal-source/browser pipeline is pending on the new documentation head. Rules 35–36 remain **Partial**.


## 2 January 2027 — Rule 35/36 invalid-date acceptance batch

Added invalid Gregorian trigger-date rejection witnesses for all 16 computed Rule 35/36 date functions: the four Rule 35 discovery/trial-document/original-production resolvers and all twelve Rule 36 examination, objection, records, report, expert, joint-minute, plan and admission resolvers. Every function returns `none` for 30 February 2027. The existing 2026 Easter/holiday-crossing fixtures remain in place. Month-end, cross-year and leap-day positive boundaries for every clock, complete clause negatives, source/version proof and independent review remain open. Code commit: `8260556bc5ef363174fe8e27e30c489720e233d0`; integrated Lean acceptance pending.


## Rule 35/36 complete calendar matrix — 2 January 2027

Added 64 positive boundary examples across all 16 computed date functions. Each forward resolver (Rule 35 discovery/additional documents; Rule 36 medical examination, objection, records, report-existence notice, plaintiff/defendant expert notices and summaries, joint expert minute, plan notice/admission and examination report) is tested from four trigger dates: 28 January 2027 (month-end), 17 December 2026 (year rollover), 28 February 2028 (leap-year boundary) and 17 March 2027 (Easter/public-holiday crossing). Both backward Rule 35 cut-offs (trial-document particulars and original-document production) receive the same four trigger-date tests. Together with the 16 invalid-date rejection examples, the calendar layer now has 80 targeted examples. Code commit: `ed0a2b72af67f5fddaf10525fa77012ebea97e84`; full Lean validation pending.
