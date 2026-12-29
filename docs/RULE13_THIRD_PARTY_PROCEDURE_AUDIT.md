# Rule 13 — third-party procedure clause-closure audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 13(1)–(9) (lines 1231–1305).  
**Source boundary:** only the supplied Rule 13 transcription and its inline amendment annotations are used. Rule 17, Rule 18 and Rule 24 are treated only to the extent expressly named by the Rule text or already documented in the repository; no outside content is imported.

## Disposition

**Status: Partial.** The repository has an integrated Rule 13 proceeding model covering the substantive grounds, Form 7, sheriff service, statement contents, pleadings, post-close leave, defence, party status, pleading rights, reconvention, further pleading roles, existing-party notices and separation. Direct comparison found three precision gaps and one over-specific cross-reference:
- the Rule 13(2) text refers generically to rules regarding pleadings and summonses; the model hard-codes Rule 17 and Rule 18;
- the Rule 13(3)(a) copies to the registrar and existing parties must exclude the pleadings, but the model does not state this;
- Rule 13(4) requires the issuer to notify all other parties immediately upon receipt, while the model lacks the timing qualifier;
- Rule 13(6) expressly permits grounds not raised by the issuing party in the main action; the model's “any ground” field should preserve this express permission.

## Clause-by-clause closure register

| Clause | Source requirement | Current model / correction |
|---|---|---|
| 13(1)(a) | Contribution or indemnification claim against a non-party in respect of relief claimed against issuer | Existing substantive-ground disjunct. |
| 13(1)(b) | Substantially same question/issue, properly determined between action parties and third party | Existing same-question and proper-determination conjunct. |
| 13(1), notice | Form 7 as near as may be; sheriff serves | Existing form and sheriff predicates. |
| 13(2) | Nature/grounds, question/issue and relief/remedy stated; rules regarding pleadings and summonses apply mutatis mutandis | Existing statement fields; replace the over-specific Rule 17/18 reference with the text's generic cross-reference. |
| 13(3)(a) | Third party receives notice plus all pleadings filed up to service date; registrar and existing parties receive notice without those pleadings; filing/service before close of pleadings | Existing fields cover copies and timing, but add explicit exclusion of pleadings from registrar and existing-party copies. |
| 13(3)(b) | After close of pleadings, service only with leave | Existing before-close-or-leave gateway. |
| 13(4) | If third party intends to contest, notice of intention to defend as if summons; issuer informs all other parties immediately upon receipt | Existing route; add explicit immediacy predicate. |
| 13(5) | Third party becomes a party upon service; if defending, receives all documents and notices of all matters as a party | Existing party-status and defended-third-party predicates. |
| 13(6) | Third party may plead/except; may contest issuer liability on any ground, including grounds not raised by issuer; reconvention against others only to extent Rule 24 permits | Existing pleading and Rule 24 gateway; make the unraised-ground permission explicit. |
| 13(7)(a)–(b) | Further-pleading roles depend on whether third-party plea concerns issuer's claim or original plaintiff's claim | Existing role-allocation structure. |
| 13(8) | Existing-party route; no further notice of intention to defend; same rights/duties as if served under (1) | Existing route. |
| 13(9) | Joined party may apply at any time to separate all/any third-party issues; court may order separate hearing subject to binding effect of decisions on other issues | Existing application, discretionary order and binding-condition model. |

## Acceptance gates

1. Correct generic pleading/summons cross-reference.
2. Explicitly distinguish the third-party copy containing pleadings from the registrar/existing-party copies without pleadings.
3. Require immediate issuer notification upon receipt of a defended third-party notice.
4. Preserve the permission to raise grounds not raised by the issuer.
5. Positive, negative and boundary witnesses for service timing, post-close leave, defended notice, party status, reconvention and separation.
6. Integrated Lean build, provenance guard and Pages/source checks.
7. Rule 13 remains **Partial** until the full source/version proof and independent review are complete.

## Outstanding tasks

- Implement the four precision corrections above and add negative witnesses.
- Verify coherence across the integrated core, statement, pleading, role-allocation, existing-party and separation components.
- Reconcile the Rule 13(3) substitution annotations (1971 and 1997) only against source records already in the repository's Uniform Rules documentation.


## Executable precision corrections — 29 December 2026

The Rule 13 core model now distinguishes the third-party copy containing pleadings from the registrar and existing-party copies that must exclude pleadings; requires issuer notification immediately upon receipt of a defended notice; preserves the express permission to raise a ground not raised by the issuer; and replaces the over-specific Rule 17/18 field with the source's generic rules-regarding-pleadings-and-summonses cross-reference. Positive/negative witnesses were added for the copy exclusions and immediate notification. The 3,606-declaration provenance/Pages validation passed in [run #52608343825](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52608343825); integrated Lean validation is pending.


## Additional source-fidelity correction — party status is conditional on service

A further review found that the core predicate `Rule13PartyStatusCompliant` required the third party already to be a party in every modelled state. Rule 13(5) instead makes party status arise after service. The predicate now requires equivalence between sheriff service and the recorded party-status transition: service entails party status, and party status cannot precede service. Separate theorems prove both directions. Further boundary theorems cover absence of either substantive gateway and the joined-party requirement for a separation application. The integrated build and 3,624-declaration provenance/Pages validation are pending.
