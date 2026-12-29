# Rule 12 — intervention of persons as plaintiffs or defendants audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 12 (lines 1225–1230).  
**Source boundary:** only the supplied Rule 12 text is used.

## Disposition

**Status: Partial pending full source/version and independent review.** The current model is close to the complete operative text. It represents eligibility to join as plaintiff or liability to be joined as defendant, notice to all parties, application at any stage, discretionary leave, and discretionary costs/further-procedure orders.

## Clause closure

| Source proposition | Model disposition |
|---|---|
| Applicant is entitled to join as plaintiff or liable to be joined as defendant | `applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant` |
| Application on notice to all parties | `noticeToAllParties` |
| Application may be made at any stage | `applicationAtAnyStage` |
| Court may grant leave | `Rule12CourtMayGrantIntervention`; discretionary, not compulsory |
| Court may make costs orders and further-procedure directions | Separate fields and discretionary ancillary-order predicates |

## Acceptance gates

1. Preserve the conjunctive eligibility, notice and any-stage gateway.
2. Preserve the court's discretionary force; eligibility does not compel leave.
3. Preserve costs and further-procedure directions as independent, optional powers.
4. Add negative witnesses for missing notice, ineligible applicant and out-of-stage application.
5. Complete source/version proof and independent review using only the repository's documented source corpus.

## Outstanding tasks

- Add negative witnesses for each eligibility conjunct and for ancillary orders without an eligible application.
- Reconcile the current version and any source history only from the repository's Uniform Rules source documentation.


## Executable negative witnesses — 29 December 2026

Added Lean theorems proving that absent notice to all parties precludes eligibility and that a person who does not satisfy the Rule's plaintiff/defendant eligibility condition cannot receive intervention leave. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52607576676](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52607576676). The 3,606-declaration provenance/Pages validation passed in [run #52608343825](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52608343825).


## Additional stage and ancillary-order negative witnesses — 29 December 2026

Two further Lean theorems now establish that an application not made at a stage of the proceedings cannot satisfy the Rule 12 eligibility gateway, and that ancillary costs/further-procedure orders cannot be made for a person who fails the Rule's eligibility condition. This closes the specific out-of-stage and ancillary-order negative-test gaps identified above. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52613836811](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52613836811). The 3,621-declaration provenance/source consistency and Pages checks passed in [run #52613898604](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52613898604).
