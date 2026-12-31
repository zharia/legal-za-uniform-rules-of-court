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

## Remaining closure work

- Reconcile the entire Rule 31(5) registrar decision space, reconsideration, cost allocation and the residential-property referral against the supplied text.
- Complete proposition-level coverage for both Rule 31(6) consent-based and paid-judgment rescission paths, including the Form 2B/2C distinction and hearing/set-down requirements.
- Verify all Rule 31 date predicates against the Rule 1 day-count definition and the explicit Rule 31 exclusion of Saturdays, Sundays and public holidays for the paid-rescission periods.
- Reconcile Rule 32(6) partial claims/partial defendants and mixed leave-to-defend/judgment outcomes, Rule 32(7) mandatory leave to defend when the defendant satisfies the security/defence route, and Rule 32(8) conditions on leave.
- Exercise Rule 32(4)'s evidence restrictions and Rule 32(9)'s costs/stay consequences in the integrated model.
- Complete calendar boundary and invalid-date fixtures for the 15-day, 20-day, five-day and ten-day periods.
- Complete amendment/Gazette page-image proof only where the instruments are already included in the repository's documented source corpus.

**Status:** Rules 31–32 remain Partial. Lean compilation establishes consistency of the encoded propositions, not completeness of the legal model or independent legal correctness.

**Validation:** Rule 31–32 regression suite passed run #52982614936. The remaining work listed above is still open; no completeness claim is made.


The follow-up suite also exercises the Form 2B consent route separately from the Form 2C paid route, 10/9 court-day hearing notice, the full registrar decision gate, Rule 32 liquid-document claim classification, evidence restrictions, partial-defence hearing consequences and both costs/stay branches.
