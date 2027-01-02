# Rules 31–32 — confession, default judgment, rescission and summary judgment audit

**Audit date:** 31 December 2026  
**Source boundary:** the supplied [Uniform Rules transcription](../Uniform-Rules-of-Court.md), Rules 31–32 at source lines 2135–2351, including only amendment annotations printed there. No external cases, commentary or legislation are used as formalisation premises.

## Current model coverage

### Rule 31 — confession, default judgment and rescission

The existing Lean model distinguishes:

- Confession of the whole or part of a claim, excluding Divorce Act relief and nullity proceedings; personal signature plus either witnessing by the defendant's attorney (not the plaintiff's attorney) or affidavit verification; and the subsequent written application through the registrar to a judge.
- Non-liquidated default judgment following default in notice to defend or plea, set-down and evidence.
- The Rule 31(4) five-day hearing notice and its express exception for a defendant who defaulted in delivery of notice of intention to defend.
- Rescission within 20 days after knowledge of a non-liquidated default judgment, on notice and good cause.
- The defendant's route after the plaintiff is barred from delivering a declaration.
- Registrar default judgment for claims that are all debts/liquidated demands; five-day notice when the default is in delivery of a plea; referral of residential-property specially-executable applications to court; recording of registrar judgments/directions; and reconsideration within 20 days.
- Paid-judgment rescission: payment of debt, judgment interest and costs; Form 2C; reasonable proof; service on the judgment creditor; at least ten days excluding weekends/public holidays; and proof of service.

The current integrated regression batch adds positive and negative examples for both confession verification alternatives, the divorce/nullity exclusion, hearing-notice exception, 20/21-day rescission boundary, residential-property referral, and 10/9-day paid-rescission notice boundary.

### Rule 32 — summary judgment

The model distinguishes the four eligible claim classes: liquid document, liquidated money amount, delivery of specified movable property, and ejectment. Application requirements include a prior plea, notice and affidavit within 15 days, a deponent able to swear positively, verification of cause of action and amount, identification of legal point and supporting facts, explanation why the pleaded defence raises no trial issue, associated interest/costs where claimed, and liquid-document annexure/hearing-notice conditions.

The defendant's two principal response routes are represented separately:
- security to the court's satisfaction; or
- a bona fide defence supported by a positively competent deponent, with either a timely affidavit disclosing its nature/grounds/material facts or court-authorised oral evidence disclosing those matters.

The integrated regression batch adds positive witnesses for security, affidavit and oral-evidence routes, and negative witnesses for missing plea, omitted associated interest/costs, missing liquid-document annexure and incomplete defence evidence.

## Validation

The current batch is in lean/RuleSpecificModels.lean and passed full Lean build and unfinished-proof/axiom guard in [run #52982614936](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52982614936). No Rule status is promoted to Complete on the strength of these examples. The models remain partial until all subrules, exception routes, discretionary powers, form requirements, amendment/version boundaries and source provenance are reconciled.

## Integrated implementation batch — 1 January 2027

The current RuleSpecificModels additions close the registrar-cost and reconsideration branches in Rule 31(5)(d)–(e). The costs model now selects Magistrates' Court Table A plus sheriff fees for claims within magistrates' jurisdiction (excluding consent to jurisdiction), and Rule 70 Section B items 1–2 plus sheriff fees for other cases. The taxation/court-decision exceptions are explicitly represented as not determined by Rule 31(5)(e); no tariff result is inferred. Reconsideration requires a dissatisfied party, knowledge of a registrar judgment/direction, set-down, and no more than 20 days after knowledge.

Rule 32(6)(b)(ii) was corrected: the balance route is mutually exclusive—paid balance without a duplicate judgment, or unpaid balance with judgment. A mixed-defendant/partial-claim theorem proves both dispositions where both triggers apply. Rule 32(9)(a) attorney-and-client costs are linked to the stay and the ground permitting that stay. New positive/negative fixtures test 20/21 days, ordinary costs scales, the unresolved taxation exception, paid/unpaid balances, duplicate-judgment rejection and unsupported attorney-and-client costs.

Rules 31 and 32 remain **Partial**; this batch does not certify the entire Rule or source history.

## Remaining closure work

- Finish Rule 31(5)(b) action-to-outcome and recording tests for every registrar power, and reconcile cost-exception routes against only admitted Rule 70/taxation source material. The fixed scales and exception boundary are now represented; no cost result is inferred where Rule 31 itself defers the matter.
- Complete proposition-level coverage for both Rule 31(6) consent-based and paid-judgment rescission paths, including the Form 2B/2C distinction and hearing/set-down requirements.
- Verify all Rule 31 date predicates against the Rule 1 day-count definition and the explicit Rule 31 exclusion of Saturdays, Sundays and public holidays for the paid-rescission periods. The Form 2C service/hearing interval now has forward and backward date functions with month-end, year-rollover, leap-day, public-holiday and invalid-date witnesses.
- Complete Rule 32(6) source/version and interaction proof beyond the corrected split outcomes; the partial balance now requires leave plus either payment without judgment or judgment where unpaid, and mixed/partial triggers are jointly proved. Rule 32(7) mandatory leave and Rule 32(8) terms still need exhaustive countermodels.
- Complete Rule 32(4) oral-witness questioning discretion and all Rule 32(9) costs/stay/remedy alternatives; the basic evidence prohibitions and Rule 32(9)(a) attorney-and-client/stay relationship now have explicit predicates and witnesses.
- Rule 32's 15-day application deadline, 15-day hearing lead time and five-day defence affidavit cutoff now have computed forward/backward date functions with month-end, year-rollover, leap-day, public-holiday and invalid-date witnesses. The Rule 31 20-day reconsideration remains a calendar-day interval with its 20/21-day elapsed boundary already tested.
- Complete amendment/Gazette page-image proof only where the instruments are already included in the repository's documented source corpus.

**Status:** Rules 31–32 remain Partial. Lean compilation establishes consistency of the encoded propositions, not completeness of the legal model or independent legal correctness.

**Validation:** prior Rule 31–32 regression suites passed runs #52982614936 and #52983175196. The current integrated batch's full eight-module Lean build and proof-placeholder guard passed in [run #1609](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53145871588) for code head `6b8517bb171bceb5ff13c193ba6e864de82d075d`. Intermediate failed runs #1607 and #1608 were caused by a stale positive fixture and are not treated as validation. The remaining work listed above is still open; no completeness claim is made.


The follow-up suite also exercises the Form 2B consent route separately from the Form 2C paid route, 10/9 court-day hearing notice, the full registrar decision gate, Rule 32 liquid-document claim classification, evidence restrictions, partial-defence hearing consequences and both costs/stay branches.


## Rule 31/32 computed court-day deadlines — 2 January 2027

Added Rule 31(6)(c)–(d) Form 2C paid-rescission forward and backward ten-court-day resolvers. Added Rule 32(2)(a) 15-court-day application expiry, Rule 32(2)(c) 15-court-day minimum hearing lead time, and Rule 32(3)(b) latest five-court-day defence-affidavit delivery date. All four date functions now have month-end, cross-year, leap-day, public-holiday and invalid-date witnesses; backward resolution is tested separately for the Rule 31 service interval and Rule 32 affidavit cutoff. The existing Rule31(2)(b)/(5)(d) 20-day reconsideration remains calendar-day counting and is not converted into court days. The new definitions are indexed in the Rule31–34 provenance group; inventory 4,977.
