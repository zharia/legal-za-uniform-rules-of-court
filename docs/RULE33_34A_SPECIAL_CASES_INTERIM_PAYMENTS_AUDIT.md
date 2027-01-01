# Rules 33 and 34A — special cases, separate questions and interim payments

**Audit date:** 31 December 2026
**Source boundary:** supplied Uniform Rules transcription, Rule 33 source lines 2354–2390 and Rule 34A source section in the same transcription. The model and tests use no external cases, commentary or legislation.

## Rule 33 — special cases and separate questions

Modelled routes:
- Written agreement after proceedings have been instituted; agreed facts; legal questions and contentions; necessary documents; consecutive paragraphs; and the appropriate signature route (legal representatives or a personally represented party).
- Where a minor or person under disability is a party, the court may require proof of the truth of the relevant statements; the model makes proof conditional on the court requiring it.
- A pending action, question of law or fact, convenience of separate/pre-evidence determination, and a court direction are required. A party-initiated route is unavailable where separate determination cannot conveniently be made; the court's own-motion route is distinct.
- The model records stay of further proceedings, appropriate judgment and directions for remaining issues, and the agreed-facts route for a question of law.

New positive/negative examples cover both signature routes, missing annexures, disability-proof triggers, party and court-initiated separate disposal, inconvenience, judgment/directions and agreed-law facts.

## Rule 34A — interim payments

Existing models cover the personal-injury/death gateway, expiry of the notice-to-defend period, medical-cost/loss-of-income claim, supporting affidavit and documentary proof, written admission/judgment gateway, justness, reasonable proportion, contributory negligence/set-off/counterclaim, defendant means/insurance, confidentiality, withdrawal consent and final adjustment.

New examples cover further applications only after an earlier application was granted or refused and on good cause, the quantified proportional cap, and the need for a court adjustment order before repayment/variation/discharge.

## Validation and remaining work

The new Rule 33/34A witnesses are committed in lean/RuleSpecificModels.lean. The initial Rule 33/34A regression batch passed full Lean build and unfinished-proof/axiom guard in [run #52983373067](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52983373067). A follow-up semantic correction to Rule 33 signatures is committed in `413c7b2c6495a1b761e0ceaf1d2394db30fdadca` and `2472bf93edbfa72cab0b1a2b115d9965d2cf3a76`; the corrected suite passed full Lean build and unfinished-proof/axiom guard in [run #52983788596](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52983788596). Rule 33 and Rule 34A remain Partial; tests do not certify full clause closure.

Remaining work includes exhaustive date/calendar boundaries where a period is specified, full source/version reconciliation and independent review of discretionary court powers. For Rule 34A, verify that each quantified cap and final adjustment route is tied to the precise source wording and that all conditions remain conditional where the Rule makes them discretionary.

### Rule 33 signature correction

The initial model used a disjunction between represented-party signatures and personal signatures. That was too permissive for mixed representation: it could accept a special case where one category of party had not signed by the required route. The predicate now requires both obligations independently, with each category's proposition understood vacuously where no party falls in that category. Regression examples reject either missing category. This is a semantic tightening grounded in the per-party wording of Rule 33(2)(a).


**Validation:** the mixed-representation signature correction passed run #52983788596 for `2472bf93edbfa72cab0b1a2b115d9965d2cf3a76`. The first intermediate commit `413c7b2` failed because two older fixtures still used the removed field names; all fixtures were migrated in the validated commit. The corrected predicate now requires both the represented-party and personally-represented-party signature obligations, preventing a mixed case from passing on one category alone.


### Additional Rule 33(2)(b) set-down choice — 1 January 2027

`lean/TrialAndRemedialModels.lean` now represents the selected procedure as an explicit choice between trial procedure and opposed-application procedure. The choice is valid only when the selected mode is marked convenient; positive fixtures cover both modes and a negative fixture rejects selection of a mode that is not convenient. This complements, but does not replace, judicial evaluation of comparative convenience and the other Rule 33 discretionary powers. Rule 33 remains **Partial**.


**Integrated Lean validation:** Rule 31–33 code and adversarial fixtures are included in the full eight-module Lean build, which passed in [run #1609](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53145871588) for `6b8517bb171bceb5ff13c193ba6e864de82d075d`. This establishes build/proof-guard success, not complete Rule 33/34A legal coverage or independent review.


## 1 January 2027 — Rule 34A application, order and final-adjustment integration

The Rule 34A application gateway is now separated from the court's order decision. The rule's application threshold covers the injury/death damages claim, expiry of the notice-to-defend period, affidavit and documentary proof. The merits/order gate separately represents liability admission or damages judgment, insured/means, justness and reasonable proportion. An actual order implies the complete application/evidence/merits gate; a valid application may result in no order, preserving the court's discretion.

The quantified payment is now joined to the actual order through `Rule34ACompositeOrderFacts`: the order flag must agree with the quantified-payment record, and the interim amount cannot exceed the reasonable-proportion cap, which itself cannot exceed likely recoverable damages. Final adjustment requires prior order/payment, a judicial adjustment order, justness and one of the permitted occasions (final order, discontinuance leave or any-party application). Positive/negative tests reject missing evidence, no order without a compliant threshold, cap excess, order/cap mismatch, unjust adjustment and adjustment without prior payment/order.

The integrated eight-module Lean build and unfinished-proof/axiom guard passed on `614db8b72dac08047bb1601b889721fd3a92090c` in [run #1623](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53152340188). Rule 34A remains **Partial**: all subrule timing, withdrawal/discontinuance edge cases, exact remedial alternatives, source/Gazette proof and independent practitioner review remain open.
