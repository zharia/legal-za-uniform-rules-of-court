# Rules 35–36 — discovery, medical examinations and expert evidence audit

**Audit date:** 31 December 2026
**Source boundary:** supplied Uniform Rules transcription, Rule 35 at source lines 2556–2722 and Rule 36 at lines 2725–2904. The formalisation uses no external cases, commentary or legislation.

## Rule 35 coverage

The existing models represent the initial discovery demand and 20-day period; discovery on oath in Form 11; separate schedules for documents in possession, validly objected to, and formerly held; bundle-description conventions; omitted witness statements, privileged communications and pleadings/notices; further discovery and sworn non-possession/location statements; Road Accident Fund/vehicle-owner/driver/insurer/employer and cedent routes using Form 12; Form 13/Form 14 inspection procedure and five-day windows; exclusion of undisclosed material absent leave; court-ordered compliance and dismissal/strike-out consequences; trial-document particulars; admission notices and the silence/express-refusal distinction; production of originals; court-ordered production under oath; Form 15 pleading-reference routes; application discovery; pleading-stage inspection; and Rule 35/38 document definitions.

The regression batch adds positive/negative examples for the discovery affidavit, further-discovery non-possession/location route, Form 13/14 inspection, continuing default after court order, trial-document particulars, original-document production, Form 15 reference notices and pleading-stage inspection.

## Rule 36 coverage and semantic corrections

The existing models cover medical-examination notice and expenses, five-day objections and alternatives, deemed agreement, judge determination of disputes, second/final examination, death-claimant examination, property inspection and ten-day availability, medical reports and records, expert notice/summary timing, joint expert minutes, and plan/photograph admission.

Two gaps have been corrected in the canonical predicates:
- Rule 36(8)(b): a complete copy of a medical report must be furnished immediately when another party requests it. The model now has a request trigger and a conditional furnishing duty.
- Rule 36(4): medical records are to be made available within ten days only insofar as the claimant is able to do so. The model now makes ability an explicit condition instead of imposing an unconditional duty.
- Rule 36(10)(a): the plan/diagram/model/photograph route now requires the notice within 60 days after close of pleadings, an offer of inspection and a ten-day admission request before the failure-to-admit consequence can make the item receivable on mere production.

The new Rule 36 witnesses exercise copy-on-request, ability-conditioned medical records, the corrected plan/photograph gateway, second/final examination, death-claimant examination, property-inspection ten-day cap, and separate plaintiff/defendant expert disclosure periods even when both parties intend to call experts.

## Validation and remaining closure

The Rule 35–36 batch is committed in lean/RuleSpecificModels.lean and is awaiting integrated Lean build. The Rule 36 semantic corrections are in the same batch. Rules 35–36 remain Partial.

Remaining work includes exhaustive clause-by-clause negative witnesses for every Rule 35/36 route, complete Rule 35(5) RAF/cessionary route coverage, Rule 36 expense/treatment and single-joint-expert exceptions, all calendar boundary and invalid-date cases, source/version proof and independent review. No Rule is promoted to Complete.