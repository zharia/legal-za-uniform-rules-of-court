# Rule 11 — consolidation of actions: clause-closure audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 11 (lines 1209–1224).  
**Source boundary:** only the supplied Rule 11 transcription is used. Rule 10 is treated as a cross-reference by identity; no additional Rule 10 content is imported from outside the repository.

## Disposition

**Status: Partial.** The existing Lean model represents separate actions, party application, notice to interested parties, convenience, the consolidation order, proceeding as one action, Rule 10 mutatis-mutandis application, further-procedure directions and a single judgment. It correctly treats the latter two as discretionary powers. The remaining work is adversarial negative/boundary coverage and source/version proof.

## Clause-by-clause closure register

| Clause | Source requirement | Model disposition |
|---|---|---|
| Main paragraph | Separate actions have been instituted; any party may apply; notice to all interested parties; court must consider consolidation convenient; court may order consolidation | `Rule11ValidConsolidation` requires separate actions, applicant party, notice to all interested parties and (if order made) judicial convenience. |
| Consequence | Consolidated actions proceed as one action | Conditional on the consolidation order in `Rule11ValidConsolidation`. |
| (b) | Rule 10 applies mutatis mutandis to the consolidated action | Explicit cross-reference proposition; substantive Rule 10 content is not imported here. |
| (c), further procedure | Court may make any order it considers appropriate regarding further procedure | Separate discretionary power and validity predicate; actual direction requires consolidation. |
| (c), single judgment | Court may give one judgment disposing of all matters in dispute | Separate discretionary power and validity predicate; actual judgment requires consolidation. |

## Acceptance gates

1. Preserve the separate-actions, party-application, interested-party-notice and convenience conditions.
2. Preserve the “may” force of consolidation, further directions and one-judgment powers.
3. Positive and negative witnesses for missing notice, non-party applicant, lack of convenience, no consolidation, and the Rule 10 carry-over.
4. Exact source provenance and version qualification.
5. Integrated Lean build, provenance guard and Pages/source checks.
6. Rule 11 remains **Partial** until adversarial tests and independent review are complete.

## Outstanding tasks

- Add negative witnesses for absent notice, non-party applicant and lack of convenience.
- Add a witness showing neither further-procedure direction nor one judgment can be treated as an operative order without consolidation.
- Reconcile the source/version state only against the repository's documented Uniform Rules source material.


## Executable witnesses — 29 December 2026

Added negative and positive Lean witnesses for the notice and convenience gates: absent notice to interested parties precludes a valid consolidation application; an actual consolidation order requires the court's convenience condition; and no consolidation order is valid where convenience is absent. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52606436271](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52606436271). The exact 3,600-declaration provenance inventory has been regenerated; Pages/provenance validation passed in [run #52606854829](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52606854829).


## Additional negative boundary witnesses — 29 December 2026

Four Lean theorems now establish that:
- consolidation cannot be valid unless separate actions have been instituted;
- a non-party cannot satisfy the applicant gateway;
- a further-procedure direction cannot stand without a consolidation order; and
- a single judgment disposing of all disputes cannot stand without a consolidation order.

These witnesses supplement the existing notice and convenience tests. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52613365843](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52613365843). The 3,619-declaration provenance/source consistency and Pages checks passed in [run #52613433771](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52613433771). Rule 11 remains Partial pending the full test matrix, source/version proof and independent review.
