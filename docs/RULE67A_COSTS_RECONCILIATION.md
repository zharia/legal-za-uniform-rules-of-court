# Rule 67A — costs reconciliation

**Source boundary:** this reconciliation uses only Rule 67A as transcribed in `Uniform-Rules-of-Court.md`, lines 5979–6038, and the other Rule provisions expressly cross-referenced within that same supplied Rules text. No external statute, case law, practitioner commentary or web-discovered material is used to interpret the Rule.

**Status:** Partial. The model and regression suite cover the principal category, order, scale and taxation routes. This document is a source-to-model crosswalk, not a declaration of legal completeness.

## Clause-to-model crosswalk

| Source provision | Source requirement / permission | Lean representation | Remaining boundary |
|---|---|---|---|
| 67A(1), opening words | Party-and-party fees/disbursements included in a bill are subject to a court costs order. | `Rule67ACostsTariffCompliant` gates claimed party-and-party fees and disbursements on `courtHasAwardedCosts`. | Distinguish every possible costs-order form and any unmodelled order-specific limitation. |
| 67A(1)(a) | Attorney fees follow Rule 70. | `attorneyFeesClaimed → attorneyFeesUnderRule70`. | Full Rule 70 tariff/version and cross-item proof remains open. |
| 67A(1)(b) | Attorney with right of appearance who appears: Rules 69 and 70, where applicable. | Requires right of appearance, actual appearance and the applicable Rules 69/70 fee route. | The underlying statutory right-of-appearance definition remains an opaque cross-reference unless directly included in the permitted source corpus. |
| 67A(1)(c) | Advocate fees follow Rule 69, subject to the stated section 34(2)(a)(ii) Legal Practice Act exception for work ordinarily performed by an attorney, charged under Rule 70. | Advocate/Rule 69 route and a separate conjunctive exception route. | The Legal Practice Act content is not imported; status is an opaque input. |
| 67A(2)(a)–(f) | Court may have regard to six listed factors when considering relevant factors in awarding costs. | `costsFactorsCourtMayConsider : List Rule67ACostsFactor`; list is optional and may be empty or contain any subset. | Whether any additional factor is relevant in a given case is not encoded as a mandatory checklist. |
| 67A(3)(a) | Costs order shall indicate the Rule 69 scale. | Optional scale in the order, with the default handled by paragraph (c). | Order drafting and scale application are represented, not every procedural form of correction or variation. |
| 67A(3)(b) | Court may have regard to complexity and value of claim or importance of relief in selecting an appropriate scale. | `scaleSelectedByComplexityAndValueOrImportance` records the optional consideration; it is not made a mandatory precondition. | The source says “may”; the model must not convert this into a compulsory two-factor test. |
| 67A(3)(c) | If no scale is indicated, scale A applies. | `Rule67AScaleDeterminationCompliant` defaults an unspecified scale to A. | Rule 69 scale values and amendment/version history require complete cross-rule proof. |
| 67A(4)(a) | A costs order may, upon application by any party, indicate portions deemed urgent. | `urgentPortionsIndicated` requires an application and an existing costs award. | The model does not compel a court to grant the requested indication. |
| 67A(4)(b) | A costs order may, upon application, indicate whether fees for more than one eligible appearing advocate/attorney are allowed and the Rule 69 scale. | `multiplePractitionerFeesAllowed` requires an application, more than one eligible practitioner appearing, a scale indication and an existing costs award. The Rule 67A–69 bridge requires the Rule 69 multiple-practitioner route to be court-authorised and scale-directed. | Every practitioner/scale combination and the full Rule 69/70 consequences remain subject to cross-rule review. |
| 67A(5) | Party-and-party taxation is effected by the taxing master under Rules 69 and 70 and applicable tariffs. | `partyPartyBillSubmittedForTaxation` requires the Rules 69/70 taxation route and taxing-master determination. | Rule 69 and Rule 70 tariff completeness remains open. |
| 67A(6) | For a Rule 69/70 tariff item requiring taxing-master discretion, the taxing master may have regard to Legal Practice Council guidelines. | `taxingMasterMayConsiderLpcGuidelines → tariffItemRequiresDiscretion`. | No guideline content or external Legal Practice Council material is imported. |

## Cross-rule assurance

The integrated predicate `Rule67A69MultiplePractitionerFeesCompliant` ties a multiple-practitioner bill under Rule 69 to the costs-order allowance in Rule 67A(4)(b). The dependency is deliberately **one-way**: where the bill includes more than one appearing practitioner, the costs order must indicate that the fees are allowed, and Rule 69 court authorisation and the directed scale must also be present.

A costs order may nevertheless make the Rule 67A(4)(b) allowance before the bill is drawn, and the eventual bill need not use that allowance. The model therefore does not reject an otherwise valid costs order merely because the bill ultimately includes only one practitioner. Positive and negative witnesses cover both the claimed and unused-allowance states. This bridge is a model-level consistency condition; it does not imply that a court must grant the application.

## Regression and validation evidence

- Rule 67A category and scale regression batch: recorded in the Rule semantic register and Lean provenance inventory.
- Rule 67A(4) costs-order prerequisite correction: commit `82f993c38e8704ca2776ff6a2669ff2068485e62`; integrated Lean build passed in [run #52951783839](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52951783839).
- Exact provenance regeneration: 4,086 declarations across 373 module/section groups.
- Provenance, legal source consistency, static-site and browser acceptance passed in [Pages run #52951913932](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52951913932).
- The initial Rule 67A–69 cross-rule bridge was added in commit `cd9c15c4efebd3a725a1a76598e5580efd598b68`; its full Lean build passed in [run #52952317663](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52952317663), and regenerated provenance/source/browser checks passed in [run #52952472737](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52952472737).
- The follow-up correction at `cbc933b4c0c52c3abf3effb0c82e5cbe64f9f8db` changes the bridge from equivalence to implication and adds a positive regression witness for an authorised costs-order allowance that is not ultimately used in the bill. The integrated Lean run is queued; no validation claim is made yet.

## Outstanding work

- Reconcile the complete insertion/amendment chain for Rule 67A using only the Gazette/source records already directly included in the repository's Uniform Rules source documentation.
- Verify every Rule 69 and Rule 70 tariff route against the full source text and its already-documented amendment overlays.
- Complete all remaining negative, boundary, exception and cross-rule tests, including order variation and multiple-practitioner scale cases.
- Obtain independent legal review under the repository's source-admissibility protocol.
- Do not promote Rule 67A to Complete until the above evidence is present.
