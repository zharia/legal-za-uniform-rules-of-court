# Rule 5 — edictal citation: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, “Rule 5 — Edictal citation” (lines 766–790).  
**Source boundary:** this audit uses only the Rule 5 transcription in the supplied Uniform Rules source document. No foreign law, external statute, case law, commentary or other authority is imported.

## Disposition

**Status: Partial.** Rule 5 has an existing generic leave model and a new clause-specific model. The new model separates instituting process from other documents, distinguishes the application and hearing-request routes, and exposes the application particulars and conditional publication requirements. The first Lean run exposed two proof-shape defects in the conditional non-personal-service and publication theorems; these were corrected by replacing equality-to-True/False tests on propositions with explicit negation/disjunction elimination. The corrected model passed the integrated Lean build and unfinished-proof/axiom guard in [run #52600487801](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52600487801), commit `34f0258dc19d2274bcf083ad148c55f6eaf92342`. The source-to-predicate crosswalk and full adversarial test matrix remain open. The 3,558-declaration eight-module provenance inventory and Pages/source-consistency checks passed in [run #52600608432](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52600608432).

## Clause-by-clause closure register

| Clause | Requirements in the supplied text | Formalisation and proof disposition |
|---|---|---|
| 5(1) | Process/document whereby proceedings are instituted may not be served outside the Republic without leave of court | `Rule5LeaveRequired` and `ValidRule5InstitutingProcessApplication` make the instituting-process and foreign-service conditions conjunctive and require an application and court leave. |
| 5(2), application | Concise nature and extent of claim; grounds of claim; grounds of court jurisdiction; manner of service requested | Separate fields in `Rule5InstitutingProcessApplication`; each is required when leave is granted. |
| 5(2), non-personal route | If requested manner is not personal service, state last-known whereabouts and inquiries to ascertain present whereabouts | Conditional pair of fields and theorem `rule5_nonpersonal_service_requires_whereabouts_and_inquiries`. |
| 5(2), order | Court may order manner of service and shall further order time for notice of intention to defend or another step | Separate order predicates; both are required by the validity condition when leave is granted. |
| 5(2), publication | If publication is ordered, form may be as near as possible to First Schedule Form 1 and must be approved and signed by registrar | Three independent predicates and a theorem extracting all three requirements. |
| 5(3), other document | Leave for a document other than instituting process may be sought under subrule (2), or requested at a hearing | `Rule5OtherDocumentLeaveRoute` separates the two routes. |
| 5(3), hearing route | No supporting papers need be filed; court may act on information from the bar or in another manner it requires; court may make an appropriate order | Hearing route requires no filed papers and retains the court's information-taking power and leave/order condition. |

## Source/version boundary

The controlling transcription is the supplied consolidation updated to 4 July 2025. No amendment annotation is printed beneath Rule 5 in that transcription. This is not proof that no historical amendment ever occurred; the complete instrument/version chronology remains an M6 source-proof task. No external amendment source has been introduced in this audit.

## Acceptance gates

1. One canonical clause-level model for Rule 5(1)–(3), preserving the distinct instituting-process and other-document routes.
2. Positive, negative and boundary witnesses for leave, application particulars, non-personal-service inquiries, publication-form conditions and the hearing route.
3. Exact Rule 5 clause provenance for each legal predicate.
4. Integrated Lean build and unfinished-proof/axiom guard.
5. Rule 5 source/version chronology reconciled only against the repository's documented Uniform Rules source corpus.
6. Rule 5 remains **Partial** until every gate is evidenced.

## Outstanding tasks

- Complete the negative and boundary witnesses, including no-leave, incomplete claim/jurisdiction particulars, personal versus non-personal service, publication without registrar approval/signature, and the no-papers hearing route.
- Verify the new Lean model and repair any compilation defects.
- Add the Rule 5 declarations to the complete eight-module provenance inventory.
- Reconcile any Rule 5 source/version references already present in the repository's own source documentation; do not use outside sources to fill gaps.
- Complete cross-reference and integration checks with Rule 4 foreign service and the Rule 6 process.
