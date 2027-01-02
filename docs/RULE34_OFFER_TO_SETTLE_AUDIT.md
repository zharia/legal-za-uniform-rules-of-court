# Rule 34 — offers, tenders and extended application

**Audit date:** 1 January 2027  
**Status:** Partial  
**Controlling repository source:** [Uniform-Rules-of-Court.md, Rule 34, lines 2398–2490](../Uniform-Rules-of-Court.md#L2398-L2490).  
**Source boundary:** only the repository's supplied consolidation and amendment annotations are legal premises for this audit.

## Implemented model

Rule 34 is represented across `lean/TrialAndRemedialModels.lean` and `lean/RuleSpecificModels.lean`.

The existing models distinguish money offers, tenders to perform an act, contribution offers or indemnities, offers by another defendant or a third party, notice content, acceptance, registrar handover, default enforcement, alternative notice addresses, costs-only applications, without-prejudice treatment, post-judgment costs reconsideration and the adverse-cost consequence of improper disclosure.

The Rule 34(14) bridge now binds its three enumerated contexts—relief on motion, a claim in reconvention and relief under Rule 13—to the corresponding relief predicate. It also requires the common extended-application marker and the comprehensive Rule 34 safeguards. Positive witnesses exercise each context. Negative witnesses reject a mismatched selected context and a missing extension marker.

Source location for Rule 34(14): `Uniform-Rules-of-Court.md:2484`.

## Remaining closure work

- Audit every phrase and actor in Rule 34(1)–(14) against the individual predicate; ensure the distinction between "may", "shall" and conditions precedent remains exact.
- Reconcile the fairness condition attached to late acceptance with both the written-consent and court-order alternatives in subrule (6), without imposing or removing a condition beyond the supplied text.
- Test the registrar's handover duty only when the power of attorney route is engaged, and distinguish personal acts from acts capable of attorney performance.
- Complete the subrule (8) address and email alternatives for both acceptance notice and enforcement notice, including which address may receive each notice.
- Connect subrules (9)–(13) to all relevant costs outcomes, including preserved judicial discretion and the improper-disclosure sanction.
- Rule 34(6) 15-day acceptance, (7) 10-day performance and 5-day judgment-application notice, (9) 5-day costs-application notice, and (12) 5-day costs reconsideration periods now have explicit date resolvers and month-end, cross-year, leap-day, public-holiday and invalid-date witnesses. Exact source/version proof and independent review remain open.
- Reconcile the Rule 34(8) 2012 and 2023 amendments, commencement and operative wording against the admitted Gazette/source artefacts; do not treat the inline annotation alone as page-image proof.
- Complete cross-rule testing of Rule 34(14) with Rule 6, Rule 13, motion procedure, reconvention, forms and costs routes, then obtain independent practitioner review.

## Validation boundary

The Rule 34(14) code batch is committed at `b1f42a38f55b3027f03bc8189099ecc7d646d669`. The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1610](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53146741422). Pages run #3215 failed at the provenance gate because inserting this block shifted the existing Rule 34A declaration lines; all 401 TrialAndRemedialModels line references have now been regenerated. The refreshed Pages/provenance/legal-source/browser checks remain pending. Rule 34 remains **Partial**; no completeness claim is made.


## Rule 34 date-boundary suite — 2 January 2027

The four existing Rule 34 date functions now have calendar boundary witnesses: 15-day offer acceptance, 10-day performance after acceptance, 5-day judgment-application notice and 5-day costs reconsideration after judgment. Added the missing Rule 34(9) five-day costs-application notice resolver and the same month-end, year-rollover, leap-day, public-holiday and invalid-date suite. The 15-day period ends on 18 February for a 28 January 2027 trigger; the 10-day period on 11 February; five-day periods on 4 February. Corresponding cross-year, leap-day and March public-holiday boundaries are included. The new named declaration is indexed in the Rule31–34 provenance group; total 4,978.
