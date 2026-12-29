# Rule 15 — change of parties: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling source:** `Uniform-Rules-of-Court.md`, Rule 15(1)–(4), lines 1406–1443.  
**Source boundary:** only the Rule 15 transcription and its inline amendment annotations are used. Rule 40 is treated as a named cross-reference only; no external content is imported.

## Clause-by-clause closure register

| Clause | Source requirement | Existing model and remaining work |
|---|---|---|
| 15(1) | Death, marriage or other change of status does not alone terminate proceedings unless the cause is thereby extinguished | Existing `Rule15PartyChange` model distinguishes status event from cause extinguishment. Add a direct negative witness for the extinguished-cause exception and confirm every listed event is covered. |
| 15(2), substitution | Where necessary/proper, any party may forthwith by notice to further person, every other party and Registrar add/substitute; proceedings continue as if the person were party from commencement and prior valid steps remain in force | Existing core and integrated models cover necessity/propriety, notice recipients, continuity and preservation of prior steps. Add a negative witness for a missing notice recipient. |
| 15(2), opposed hearing | No notice after commencement of an opposed hearing without court leave on terms the court considers appropriate | Existing notice model conditions post-commencement notice on leave and separately records possible adjournment terms. Add a boundary witness for leave and the commencement trigger. |
| 15(2), document bundle | Joined person receives prior application notices, affidavits and material documents, or trial pleadings/like documents; exception where represented by attorney already in possession; sheriff serves notices other than Registrar notice | Existing typed notice model separates application/trial bundles, representation exception and sheriff service. Add negative witnesses for omitted bundle and improper sheriff service. |
| 15(3) | On death or incapacity, executor/curator/trustee/similar legal representative may notify all other parties and Registrar; unless court otherwise orders, representative deemed substituted for all purposes | Existing representative-succession model covers death/incapacity, legal capacity, notice recipients and court override. Add negative witness for absent notice or court override. |
| 15(4) | Any party may apply by notice of application within 20 days of service under (2)/(3); court may set aside/vary, dismiss or confirm addition/substitution, on terms concerning affidavits/pleadings, postponement/adjournment, costs or otherwise | Existing model records applicant standing, service route, 20-day bound, alternative orders, discretionary force and terms. Add 20-day boundary witnesses and ensure terms are contingent on an available review disposition. |

## Source/version proof boundary

Rule 15(2) is annotated as substituted by GNR 235 in G. 1375, effective 18 February 1966. Rule 15(4) is annotated as amended by GNR 1262 in G. 13283, effective 1 July 1991. These annotations are source leads, not Gazette page-image proof. No Gazette text or historical wording is imported unless directly present in the repository's Uniform Rules source documentation. Rule 40 remains a named cross-reference only.

## Acceptance gates

1. Verify the status-event/non-termination rule and its cause-extinguished exception.
2. Test each notice recipient, sheriff-service exception, post-opposed-hearing leave and document-copy exception.
3. Test representative succession and the court-otherwise-orders override.
4. Test review application at 20 days and reject a 21-day application; preserve the court's discretionary outcomes and terms.
5. Verify the integrated model's coherence between core notice, service, copies, representative succession and review.
6. Integrated Lean build, exact declaration provenance and Pages/source checks.
7. Independent source-to-predicate review and amendment/version proof within the documented corpus.

**Status: Partial.** Existing models are substantial and integrated, but the clause-level negative/boundary matrix and source/version proof remain incomplete.


## Executable fidelity refinements — 29 December 2026

The core Rule 15(2) model previously required both application documents and trial pleadings to be supplied unless the joined person was represented by an attorney already holding them. That was over-restrictive: the source requires the application bundle in application proceedings, or the pleadings bundle in trial matters. The core model now has separate proceeding-kind flags and conditional bundle requirements, aligned with the detailed notice model. A positive trial-only regression demonstrates that the application bundle is not required in that route.

Additional theorems expose the two conditional bundle requirements and prove that a review application on day 20 satisfies the stated maximum period. A 21-day negative regression already exists. The exact 3,628-declaration inventory is refreshed. Integrated Lean build and unfinished-proof/axiom guard passed in [run #52615861367](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52615861367); provenance/source consistency and Pages checks passed in [run #52615904475](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52615904475).
