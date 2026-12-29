# Rule 4 — service: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, “Rule 4 — Service” (the complete transcribed Rule 4 text immediately preceding Rule 4A).  
**Source boundary:** This audit uses only the Rule 4 text and amendment annotations printed directly beneath its clauses in that file. It introduces no external authority. An amendment annotation is a source lead, not proof of the Gazette page or the full historical wording.

## Disposition

**Status: Partial.** The repository has a substantial typed model for the nine domestic service modes, the attorney-of-record route, Sunday/time controls, explanation of process, and selected proof routes. That model is not an exhaustive implementation of Rule 4(1)–(15). In particular, the foreign-service and incoming-request pathways are not yet represented with sufficient clause-level fidelity. No completion claim is made.

## Clause-by-clause closure register

| Source clause | Requirements visible in the controlling transcription | Formalisation / proof work still required |
|---|---|---|
| 4(1)(a)(i) | Personal delivery; for a minor/person under legal disability, delivery to guardian, tutor, curator or like representative | Preserve the recipient classes separately; verify that the model does not treat a generic guardian/curator flag as proof of the relevant capacity. |
| 4(1)(a)(ii) | Delivery at residence/business to person apparently in charge and apparently at least 16; special meaning of the occupied portion of multi-occupant buildings, excluding the listed residential-building types | Model the building-type exception and occupied-portion boundary. Verify the 12 April 2024 substitution against the cited Gazette page and preserve the pre-amendment version. |
| 4(1)(a)(iii) | Delivery at employment to a person apparently at least 16 and apparently in authority over the person served | Keep age and authority conjunctive; add negative witnesses for each missing condition. |
| 4(1)(a)(iv) | Chosen domicilium; delivery to a person apparently at least 16; if nobody is present, sheriff may leave a copy there | Model the no-person-present branch as a permission, not a duty; verify the 2024 and 2025 amendment sequence and the operative wording of each version. |
| 4(1)(a)(v) | Company/corporation: responsible employee at registered office or principal place of business within jurisdiction; if no employee is willing to accept, affix to main door; or another manner provided by law | Model employee willingness, the conditional affixing branch, and the alternative-law branch without importing the content of an unlisted law. |
| 4(1)(a)(vi) | Delivery to agent duly authorised in writing | Preserve written authority as a necessary condition and distinguish agent identity from proof of authority. |
| 4(1)(a)(vii) | Partnership/firm/voluntary association: business-place route; absent business place, service on specified office-holder/person in one of the Rule's permitted manners | Model each entity type and each fallback recipient; do not allow the no-business-place fallback to bypass the prescribed service manner. |
| 4(1)(a)(viii) | Local authority/statutory body: delivery to the municipal manager or a person in attendance at that office, or to the secretary/similar officer/board or committee member; alternatively a manner provided by law | Distinguish local authority from statutory body recipient classes. External-law content remains outside scope unless already in source documentation. |
| 4(1)(a)(ix) | Where two or more persons are sued jointly in representative capacity, each must be served | Add a cardinality-sensitive witness: service on one but not all is invalid. |
| 4(1) proviso | For service under (ii), (iii), (iv), (v) and (vii), return must state details of manner and circumstances | Make the return-detail duty conditional on precisely these modes; test that it is not imposed by this proviso on the other modes. |
| 4(1)(aA) | Initiating application document may be served by initiating party on an already represented attorney of record | Keep this as a permission and confine it to the stated initiating-document/represented-party conditions. |
| 4(1)(b) | Service as near as possible between 07:00 and 19:00 | Existing time model needs source-faithful treatment of “as near as possible”; do not turn this into an unqualified permission to serve at any other hour. |
| 4(1)(c) | Sunday civil summons/order/notice and civil-action proceedings/acts invalid unless court/judge otherwise directs; warrant of arrest excepted | Add a complete decision table for civil/non-civil, warrant/non-warrant and judicial direction. |
| 4(1)(d) | Server must explain nature and contents; explanation must be stated in return, affidavit or signed receipt | Bind explanation and its recorded proof to the actual service event and accepted proof instrument. |
| 4(2) | If none of the listed methods is possible, court may direct service; where person is known/believed in Republic but whereabouts cannot be ascertained, Rule 5(2) applies mutatis mutandis | Model the impossibility trigger, court discretion, domestic-location condition and cross-reference. Do not import additional Rule 5 content beyond the Rule 5 source text in this repository. |
| 4(3)(a) | Foreign service by person certified by one of four enumerated diplomatic/consular/justice-department official classes to be authorised under foreign law | Enumerate all four certifier classes and model the certification/foreign-law-authorisation predicate. |
| 4(3)(b) | Alternative foreign service by the persons in (a)(i) or (ii), if foreign law permits, or no prohibiting law exists and foreign authorities have not objected | Keep the two alternative legal conditions distinct; do not collapse absence of prohibition and absence of objection into one vague authorisation flag. |
| 4(4) | Additional practitioner route for the expressly listed countries/states, by locally authorised attorney/solicitor/notary/legal practitioner | Encode the exact list as it appears in the versioned source; do not silently modernise country names or add countries. Verify the 1976/1980 amendments and version history. |
| 4(5)(a) | Foreign process/document accompanied by sworn translation into an official language of the country/part and certified copies of both original and translation | Model language/territorial destination and the two-copy requirements separately. |
| 4(5)(b)–(c) | Process under (3) delivered to registrar; registrar transmits it and translation to the named Director-General for the indicated destination; registrar must be satisfied there is sufficient time for service | Preserve the (3)-only delivery trigger, transmission actor/recipient and sufficient-time judgment. Version-proof the 2019 substitution. |
| 4(6)(a)–(b) | Sheriff return; otherwise affidavit, subject to signed-receipt route for the enumerated attorney/staff and State/official recipients | Model proof type and recipient-specific signed-receipt alternative. Avoid treating all non-sheriff service as affidavit-only. |
| 4(6A)(a) | Proof document and served process/document furnished without delay to requester | Model recipient and “without delay” duty as its own obligation. |
| 4(6A)(b)(i)–(iv) | Requester files each proof document when setting down, learning matter defended, registrar requests filing, or legal-practitioner mandate terminates | Model four independent triggers and filing duty; verify that one trigger does not erase another. |
| 4(7)(a) | Foreign proof certificate for (3)(a)/(4): identity, foreign-law authority, compliance with foreign law, manner/date; (4) certificate duly authenticated | Distinguish (3)(a) from (4), and make authentication conditional on the (4) route. |
| 4(7)(b) | Foreign proof certificate for (3)(b): service, manner/date, and affirmation of permission/no prohibition plus no foreign-authority objection | Model every affirmation independently and tie it to the (3)(b) route. |
| 4(8) | No sheriff authentication required for domestic service by a sheriff outside issuing court jurisdiction | Explicit negative exception: do not demand authentication in this case. |
| 4(9) | State/organ/official defendant or respondent: initiating summons/notice served under any law regulating such proceedings/service | Represent the referral to the governing law without importing that law's content unless it is already in the source documentation. |
| 4(10) | If court not satisfied service effective, it may order further steps as it deems fit | Model dissatisfaction as trigger and further steps as discretion, not automatic invalidity or mandatory re-service. |
| 4(11) | On qualifying incoming foreign request transmitted to registrar under the stated Act provision, registrar sends two process copies and, if needed, two English translation copies to sheriff/person appointed by judge | Model incoming request, transmission trigger, recipient alternatives and exact copy counts. The cross-referenced Act remains an identity/cross-reference only under the source boundary. |
| 4(12) | Server delivers one process/citation copy and one translation copy if any to person served, in accordance with Rule 4 | Tie delivery to the Rule 4 service modes and conditional translation. |
| 4(13)(a)–(b) | Return to registrar of one process/citation copy, proof affidavit before specified officer with route-specific verification, and cost particulars | Distinguish sheriff seal/certificate from registrar seal/certificate for judge-appointed server; preserve the affidavit attestation requirement. |
| 4(14) | Charges submitted to taxing master, who certifies correctness/amount payable | Model submission and certification as sequential duties; do not invent tariff amounts. |
| 4(15)(a)–(c) | Registrar returns request, proof plus sealed Form J certificate, and cost particulars plus taxing-master certificate/copy to named Director-General | Model the full return bundle, destination, seal and cost-certificate dependencies. Form J must be checked against its Schedule source before any form-level completion claim. |

## Source/version proof still required

The inline annotations identify amendment instruments for Rule 4(1), (1)(a)(ii), (1)(a)(iv), (3), (3)(a)(i), (3)(a)(iii), (3)(b), (4), (5)(b)–(c), (6)(b), (6A), (7)(a)–(b), (8), (9), (10), and (11)–(15). The repository must reconcile each annotated instrument to its existing source documentation, effective date and affected clause. The annotations alone do not prove the full Gazette text, page image, commencement or transitional treatment.

No country-specific foreign-law conclusion, State-service statute content, or other external legal proposition is admitted by this audit. Where the Rule itself refers outward, the model records the cross-reference and leaves the referred instrument's substantive content unresolved.

## Acceptance gates

1. One canonical Rule 4 model with explicit typed routes for every clause above.
2. Positive, negative and boundary witnesses for every conditional branch, exception and discretion.
3. Clause-level provenance for every legal predicate, including historical/current versions.
4. Primary-page proof for each source instrument already named by the source documentation, or an explicit unresolved source blocker.
5. Integrated proof-flow tests from service event through proof delivery, filing triggers, incoming request returns and Form J.
6. Lean build, unfinished-proof/axiom guard, exact provenance guard and source-consistency checks passing.
7. Rule 4 remains **Partial** until all gates are evidenced.


## Canonical Lean model inspection — 29 December 2026

The existing implementation in `lean/SouthAfricanUniformRules.lean` was inspected directly against the clause table above. This is a source-fidelity review, not a compilation result. It identifies concrete omissions that must be fixed before the existing model can be treated as a faithful Rule 4 implementation:

- `ServiceEvent` represents the 07:00–19:00 requirement as an integer hour and currently accepts any out-of-window hour whenever `circumstancesPreventedPreferredServiceHours` is supplied. The source says “as near as possible”; it does not state this Boolean safe-harbour. Replace the broad exception with a source-faithful representation that records the service time and the facts supporting proximity, without inventing a legal threshold.
- `Rule4ServiceParticulars` collapses the Rule 4(1)(a)(i) guardian, tutor, curator and like-representative alternatives into one field. It also does not distinguish a minor from another person under legal disability. Model the stated recipient alternatives and preserve the source's disjunction.
- The residence/business method does not encode the multi-occupant-building definition or its hotel, boarding-house, hostel and similar-residential-building exception.
- The partnership/association fallback is a single undifferentiated proposition; it does not retain the separate partner, proprietor, chairperson and secretary recipient alternatives or the requirement that the manner be one set forth in Rule 4.
- The local-authority/statutory-body method is one generic officer flag. It does not distinguish the municipal-manager's office route from the secretary/similar-officer/board-or-committee-member route, nor retain the alternative “manner provided by law” branch.
- No predicate in the inspected Rule 4 block models the return-detail proviso's exact five-method scope, the Rule 4(1)(d) proof-instrument alternatives, or the independent Rule 4(6A)(b)(i)–(iv) filing triggers.
- The inspected Rule 4 block contains no clause-level model for Rule 4(2)–(5), (7)–(15). The existing generic foreign-service flags and three-way domestic proof enumeration are not substitutes for the foreign route, certificate, incoming-request, return-bundle and cost-certification structures specified in this audit.

These are implementation defects/omissions established by comparing the current Lean declarations with the transcription in `Uniform-Rules-of-Court.md`; they are not resolved by the existing generic model summary. The next Rule 4 code increment must address them in the canonical model, add meaningful positive/negative/boundary witnesses, and refresh declaration provenance. Until then Rule 4 remains **Partial**.


## Executable model tranche — 29 December 2026

A first clause-specific semantic layer has now been added to `lean/SouthAfricanUniformRules.lean`. It separates the two disability classes and four representative capacities; models the multi-occupant residence boundary; retains employment and domicilium conditions; distinguishes partnership fallback recipient classes and local-authority/statutory-body recipient classes; makes the Rule 4(1) return-detail proviso apply to exactly methods (ii), (iii), (iv), (v) and (vii); records the qualitative “as near as possible” service-time standard without inventing a numeric safe harbour; and separates explanation evidence, all four Rule 4(6A)(b) filing triggers, foreign service (3)(a)/(3)(b), the enumerated practitioner route, translation/transmission, foreign certificates, incoming request copy counts, delivery, proof return, taxation and Form J return dependencies.

This is an implementation increment, not closure. The initial 199-declaration core-module tranche passed the integrated Lean build in [run #52598197505](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598197505). The new predicates still require adversarial positive/negative/boundary witnesses and source-to-declaration provenance. Some fields intentionally represent external-law conditions as unresolved propositions; no external-law content has been imported. The country list in Rule 4(4) follows the supplied transcription exactly and must remain version-qualified; the separate independence-granted-state route is now represented explicitly. Rule 4(9)'s governing-law content remains a cross-reference only.


### Rule 4 implementation refinement — 29 December 2026

The second implementation increment adds explicit models for Rule 4(2)'s impossibility/application/court-direction gateway and its conditional Rule 5(2) mutatis-mutandis cross-reference; Rule 4(9)'s State/organ/official initiating-process referral without importing the referred law; Rule 4(10)'s permissive further-steps power (including a negative theorem showing the power does not compel an order); the independence-granted-state practitioner route in Rule 4(4); and the three attesting-officer classes and route-specific verification in Rule 4(13).

The expanded core module passed the integrated Lean build and unfinished-proof/axiom guard in [run #52598770484](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598770484), commit `440f6e2b21999a63f596bd2663fd92685c7bad56`. The provenance inventory previously omitted the core module; the guard and inventory have now been extended to include it, with 3,542 declarations across eight modules. The 3,529-declaration intermediate state passed the Pages checks in [run #52598665353](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598665353). The final 3,542-declaration provenance check remains pending.

**Still open:** adversarial route tests, the source-to-predicate completeness audit for every new structure, exact primary-page proof of each annotated amendment, and a complete versioned Rule 4 model. The Rule remains Partial.


### Precision corrections to the Rule 4 model — 29 December 2026

The next refinement removes the generic `circumstancesPreventedPreferredServiceHours` field from the earlier service-event predicate and uses the source's qualitative `serviceAsNearAsPossibleToPreferredHours` formulation. The minute-level time model rejects invalid clock values and includes explicit 07:00 and 19:00 boundary theorems. Disability service now carries a typed representative capacity (guardian, tutor, curator or like representative); explanation proof is bound to the selected return, affidavit or signed receipt; and incoming-request proof attestation distinguishes the named attesting officer classes and mutually exclusive sheriff versus judge-appointed-server verification routes.

The core-module provenance group now contains 218 declarations. The full inventory and exact-count guard have been corrected to 3,548 declarations across eight modules. Final validation of this updated state remains pending. This refinement does not close the outstanding need for a complete Rule 4 subrule-to-predicate proof table, adversarial test matrix, amendment-page evidence and independent review.


### Minute-precision service-time boundary refinement — 29 December 2026

The Rule 4 service event now records minutes since midnight rather than only an hour number. The preferred interval is represented at minute precision, including 07:00 and 19:00; times outside it require the explicit source-faithful qualitative “as near as possible” fact, and invalid clock values are rejected. The first build after this refinement exposed a stale projection proof in the existing service-explanation theorem; that proof has been rewritten by explicit conjunction destructuring. The integrated rerun is pending.
