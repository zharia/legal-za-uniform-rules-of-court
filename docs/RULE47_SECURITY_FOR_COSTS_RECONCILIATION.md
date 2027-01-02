# Rule 47 — security for costs: semantic reconciliation

**Status:** Targeted model correction; Rule 47 remains Partial.  
**Audit date:** 19 December 2026.  
**Source text:** [Rule 47, current supplied consolidation, lines 4690–4720](../Uniform-Rules-of-Court.md#L4690-L4720).  
**Related provision:** Rule 47A, statutory legal-aid security exemption.

## Clause-by-clause reading

| Provision | Procedural effect | Model treatment |
|---|---|---|
| 47(1) | A party entitled and wishing to demand security gives notice as soon as practicable after commencement, stating grounds and amount. | Demand predicate now requires entitlement/desire, commencement, prompt notice, grounds and amount. |
| 47(2) | If only the amount is contested, the registrar determines the amount and the decision is final. | Registrar amount determination and finality remain a separate predicate. |
| 47(3) | If liability is contested, or security is not furnished within 10 days of demand or the registrar's decision, the other party may apply to court on notice for security and a stay until compliance. | The trigger creates an option to apply on notice and seek a security/stay order. It is not encoded as an automatic application or automatic stay. |
| 47(4) | If security is not given within a reasonable time, the court may dismiss proceedings, strike pleadings or make another appropriate order. | A separate conditional discretionary-remedy predicate requires the reasonable-time default before the court's power is available. |
| 47(5) | Unless the court directs otherwise or the parties agree otherwise, security is in the form, amount and manner directed by the registrar. | Court direction, party agreement and registrar direction are separate alternatives. |
| 47(6) | On application by the party in whose favour security is provided, notice to interested parties and satisfaction that the original amount is insufficient, the registrar may increase it; the decision is final. | Added separate application, notice, insufficiency, power-to-increase and finality conditions. |
| 47A | A person receiving legal aid from a statutorily established legal-aid board is not compelled to provide opposing-party costs security unless the court directs otherwise. | Kept in the separate Rule47ALegalAidSecurity model; removed duplicate legal-aid fields and theorem from the Rule 47 structure. |

## Corrections made

- Corrected Rule 47(3) so a contested-liability or 10-day non-payment trigger permits an application; it does not compel an application or automatically stay proceedings.
- Separated the Rule 47(4) reasonable-time default remedy from the Rule 47(3) application route.
- Split court direction and party agreement under Rule 47(5), preserving the registrar's default role.
- Refined Rule 47(6) into its beneficiary-application, interested-party-notice and insufficiency preconditions, with the registrar's decision final.
- Removed the duplicate Rule 47A legal-aid exemption from Rule 47; Rule 47A remains separately modelled.

## Validation evidence

- Full seven-module Lean build and unfinished-proof/axiom guard passed in [workflow #50528151712](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528151712), including all 19 Lake jobs.
- Pages legal-consistency checks, exact 3,011-declaration provenance validation and Chromium desktop/mobile browser acceptance passed in [workflow #50528588044](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528588044).

## Remaining work

- Verify the historical amendment chain and exact Gazette clauses for Rule 47 and Rule 47A.
- Add fuller treatment of the court's discretion under Rule 47(4), what constitutes a reasonable time, and the interaction with stays, pleadings and existing procedural orders.
- Review costs consequences and the registrar's increase decision only against Rule 47 text and source material already included directly in the repository's Uniform Rules source documentation; any remaining uncertainty stays unresolved.
- Add more negative/boundary witnesses and obtain independent practitioner review.

This model is procedural, not substantive: it does not determine when a party is legally entitled to security, which categories of litigant may be exempt, or what amount is reasonable in a particular case.


## 1 January 2027 — actual-application and actual-order proof

The current RuleSpecificModels layer now has separate `Rule47ActualApplicationCompliant` and `Rule47ActualOrderCompliant` predicates. An actual application requires the contested-liability or ten-day non-furnishing trigger and the on-notice application route. An actual court security/stay order additionally requires the exercised application, the court's power and the stay lasting until compliance. The distinct Rule47A exemption now has a negative-boundary theorem confirming that a demand alone does not displace the legal-aid exemption.

The complete eight-module Lean build and unfinished-proof/axiom guard passed in run #1653 for `96132473621ed53f476959245ca775931b9b48ce`. Entitlement and reasonable-time interpretation, the full historical amendment chain, costs/remedy interactions and independent practitioner review remain open. Rules47/47A remain **Partial**.


## Rule 47 security-furnishing deadline matrix — 2 January 2027

The ten-court-day furnishing period under Rule 47(3) now has month-end, year-rollover, leap-day and Easter/public-holiday boundary examples, plus invalid-date rejection. These tests validate only the calendar resolver; entitlement, the registrar's amount decision, reasonable-time default and discretionary court remedies remain separate substantive acceptance gates. Code commit: `f4a6226ae09506d3898ffe1709a099c52137fc3d`; integrated Lean validation pending.
