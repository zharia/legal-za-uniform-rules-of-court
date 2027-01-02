# Rule 48 — review of taxation: semantic reconciliation

**Status:** Targeted semantic refinement; Rule 48 remains Partial.  
**Audit date:** 19 December 2026.  
**Source text:** [Rule 48, current supplied consolidation, lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [Department of Justice consolidated Rules PDF, Rule 48 at PDF p. 120](https://www.justice.gov.za/legislation/rules/Uniform-Rules-of-Court-GG999-GNR48-19650112-SAFLII.pdf#page=120). Rule 1 defines a court day and directs that only court days are counted for time expressed in days: [official PDF, Rule 1 at PDF p. 3](https://www.justice.gov.za/legislation/rules/Uniform-Rules-of-Court-GG999-GNR48-19650112-SAFLII.pdf#page=3).  
**Substitution instrument:** [GN R.849, Government Gazette 21499, 25 August 2000](https://media.lawlibrary.org.za/media/legislation/295255/source_file/9f7a2298be7583f4/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf), Rule 48 substitution at Gazette pp. 7–10; commencement 25 September 2000.  
**Related rule:** Rule 70 governs taxation and the taxing master's assessment; this model addresses only the review procedure in Rule 48.

## Clause-by-clause treatment

| Provision | Operative requirement or discretion | Model treatment |
|---|---|---|
| 48(1) | A party dissatisfied with a taxing-master ruling on an item or part objected to, or disallowed mero motu, may within 15 days after allocatur require a stated case by notice. | The review notice requires dissatisfaction, an eligible objected-to/mero-motu item, delivery to the taxing master and the 15-court-day deadline. |
| 48(2)(a)–(b) | Notice identifies each item/part and alleges that it was objected to at taxation or disallowed mero motu. | Separate item-identification and eligibility-allegation predicates. |
| 48(2)(c) | Notice states grounds of objection relied on at taxation, but not argument. | Separate predicate for the taxation grounds, excluding argument. |
| 48(2)(d) | If a finding of fact is challenged, notice identifies the finding and states the ground of challenge, but not argument. | Conditional factual-challenge fields; no such particulars are demanded where no factual finding is challenged. |
| 48(3)(a)–(b) | Taxing master supplies the stated case to each party within 20 days after receiving notice and sets out any finding of fact in it. | 20-court-day stated-case duty, supply to each party, plus a conditional requirement to record any finding of fact actually made. |
| 48(4) | No case is stated, absent taxing-master consent, where the amount or total of amounts sought to be reversed is less than R100. | Threshold is represented as the aggregate amount sought to be reversed, or taxing-master consent for a smaller amount. |
| 48(5)(a) | Parties may, within 15 days after receiving the stated case, make written submissions. Those submissions may include grounds not raised at taxation, but concern items/parts objected to or disallowed mero motu. | Submission is optional, not a mandatory stage. If elected, written submissions must be in time and confined to eligible items; new grounds are permitted within that scope. |
| 48(5)(b) | If submissions are received, taxing master supplies a report to each party within 20 days after receipt. | Report deadline and supply-to-each-party duty are conditional on the taxing master receiving written submissions. |
| 48(5)(c) | Parties may, within 10 days after receiving the report, make further written submissions; taxing master then lays the case and submissions before a judge forthwith. | Further submissions are optional. If elected, the 10-day period and forthwith referral apply. |
| 48(6)(a) | Judge may decide on the papers, require further information, hear parties/legal representatives in chambers if deemed fit, or refer the case to court. | The four powers are separately represented as available judicial discretions, not compulsory steps. |
| 48(6)(b) | Further information supplied to the judge must also be supplied to the parties. Parties may make written submissions within 10 days after receipt; taxing master then lays the information and any submissions before the judge forthwith. | Conditional further-information route; party submissions remain optional and the information/any submissions must be returned to the judge forthwith. |
| 48(7) | Judge or court deciding the matter may make an appropriate costs order, including fixing review costs as a sum. | Costs-order discretion and the specific power to fix review costs as a sum are separately represented. |

## Corrections made

- Replaced the vague “R100 amount at issue” with the aggregate amount the party seeks to have allowed or disallowed, as applicable.
- Added the taxing master's duty to set out any finding of fact in the stated case.
- Separated the original taxation grounds from the ground for challenging a factual finding.
- Preserved the optional character of written submissions under subrules (5)(a), (5)(c) and (6)(b), with a negative Lean boundary theorem proving that no party submissions need not trigger the report stage. The earlier model incorrectly treated the 15-day submissions, 20-day report and 10-day further submissions as mandatory in every review.
- Made the taxing master's 20-day report duty conditional on receipt of written submissions and required the report to be supplied to each party.
- Made delivery of the review notice to the taxing master and supply of the stated case to each party explicit.
- Restricted new written-submission grounds to items/parts objected to or disallowed mero motu.
- Added the four distinct judicial powers in subrule (6)(a), and the information-circulation / optional-submissions / forthwith-referral route in (6)(b).
- Separated the general costs discretion from the power to fix review costs as a sum.

## Proof boundary and open work

The supplied consolidation records earlier amendments by GN R.235/1966, GN R.2004/1967, GN R.2164/1987 and GN R.2642/1987; the precise earlier amendment pages and their transitional/version effects have not yet been independently page-image verified. Case law, practitioner commentary, external legislation and secondary legal analysis are outside the permitted source corpus for this Rule-by-Rule formalisation and are not used as premises, supporting authority, validation evidence or completion criteria. Any earlier case-law review leads have therefore been quarantined from the formalisation record. Cross-rule interaction with Rule 70 is limited to the express Rule 48 cross-reference and the Rule 70 text already included in the repository; costs practice, complete deadline exceptions and independent practitioner review remain open. Rule 48 is therefore **Partial**; a successful Lean build is not a legal-completeness finding.


## Validation evidence

- Seven-module Lean build and unfinished-proof/axiom guard passed (19 Lake jobs): [workflow #50531817075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50531817075). The only warning is the pre-existing unused `hrefused` binder at `RuleSpecificModels.lean:6772`.
- Pages JavaScript, Rule/Form index, navigation, public-guide, legal-source consistency, exact 3,017-declaration provenance and Chromium desktop/mobile acceptance passed: [workflow #50532041138](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50532041138).


## 1 January 2027 — Rule 1 date-linked timeline

The Rule 48 date model is now joined into a single executable timeline. It uses the existing Rule 1 court-day deadline specifications and checks actual Gregorian dates for the 15-court-day review notice after allocatur; 20-court-day stated case after notice; optional 15-court-day written submissions after receipt; conditional 20-court-day taxing-master report after receiving submissions; optional 10-court-day further submissions after report receipt; and, where the judge requests further information, circulation to the judge and parties plus an optional 10-court-day party response. The contract rejects a late notice, late stated case, late report, late further submissions, late response to further information and a further-information delivery missing one recipient. Positive witnesses preserve the no-submissions route and the full optional stages.

**Implementation:** \`Rule48DeadlineTimeline\`, \`Rule48DeadlineTimelineCompliant\` and the \`rule48DeadlineWindowSatisfied\` date predicate in \`lean/RuleSpecificModels.lean\`, committed in \`1949857005d968a7cf86489464c495f43618317b\`. Rule 48 remains **Partial**; the timeline does not close all cross-event permutations, historic Gazette page proof, Rule 70 interaction, or independent review.


## 1 January 2027 — actual-date timeline validation boundary

The Rule48 timeline is included in the full eight-module code head 24df0e5465f58f1ff648b7d2feb5c02373339d6f, passed in run #1667. It binds the 15/20/15/20/10 court-day stages and optional further-information response to actual trigger dates. Rule48 remains **Partial** pending all optional/report receipt permutations, year-end/public-holiday boundaries, historic Gazette page proof, Rule70 scope and independent review.


## Rule 48 calendar boundary matrix — 2 January 2027

The five Rule 48 time functions now have month-end, year-rollover, leap-day and Easter/public-holiday boundary pairs: 15 days for the review notice, 20 days for the stated case, 15 days for party submissions, 20 days for the taxing-master report and 10 days for further submissions. Each rejects an invalid 30 February 2027 trigger. These tests exercise the court-day calendar only; conditional optional submissions, report delivery, judicial discretion, amendment/version proof and independent review remain separate closure gates. Code commit: `f4a6226ae09506d3898ffe1709a099c52137fc3d`; integrated Lean validation pending.
