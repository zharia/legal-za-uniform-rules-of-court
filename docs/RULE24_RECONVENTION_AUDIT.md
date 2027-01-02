# Rule 24 — Claim in reconvention: clause-by-clause formalisation and source-proof audit

**Status:** Rule 24 implementation evidence expanded; legal/source acceptance remains open. Delivery alternatives, separate Rule 18 and Rule 20 particulars predicates, document form, optional repetition of party descriptions, joinder entitlement/leave/terms, title requirements, conditional counterclaim and the Rule 30 referral are represented. The Rule 24(5) defect now composes with Rule 30(2)'s application-admissibility gate; the combined predicate requires a non-compliant reconvention, the Rule 24 permission to act, an irregular step, and a valid Rule 30 application.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 24, lines 1911–1940, including only amendment annotations printed in the supplied transcription. No other legal authority is admitted.

## Source boundary

Rule 24(1) records inline substitution by GNR 2164 and GNR 2642. Rule 24(5) records inline insertion by the same instruments. The Rule 18(2) proviso and Rule 30 references are internal cross-references to the supplied Rules transcription. Their content is not imported into this Rule 24 audit beyond the explicit dependency predicates.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 24(1) | Defendant counterclaiming delivers claim with plea; later delivery only if plaintiff agrees or, on refusal, court allows; material facts comply with Rules 18/20; separate document or clearly headed portion; do not repeat party names/descriptions | `Rule24DeliveryPermitted`, `Rule24ReconventionCompliant`, `Rule24DocumentFormatCompliant` | Later delivery now distinguishes plaintiff agreement from refusal plus court permission. Material-fact, form and no-repetition requirements are explicit. |
| 24(2) | Join other persons only where defendant is entitled to sue them and plaintiff, with court leave and on court-directed terms; four joinder modes | `Rule24JoinderMode`, `Rule24ReconventionCompliant` | Four modes are an exhaustive inductive type; entitlement, leave and compliance with court terms are required when other persons are joined. |
| 24(3) | Add further title corresponding to action against joined parties; all further pleadings bear title, subject to Rule 18(2) proviso | `Rule24TitleCompliant` | Additional title and subsequent-pleading title are explicit, with the internal Rule 18(2) proviso retained as an opaque exception. |
| 24(4) | Conditional counterclaim may be made if convention claim or defence fails | `conditionalOnConventionClaimOrDefenceFailing` field | Conditional character is represented as an optional claim attribute; no extra condition is invented. |
| 24(5) | Non-compliant claim in reconvention is an irregular step; other party may act under Rule 30 | `Rule24NonComplianceIsIrregularStep`, `Rule24Rule30ActionAvailable` | Irregular-step consequence and other-party Rule 30 route are explicit. |

## Theorem evidence

- A later-delivery route after plaintiff refusal requires court permission.
- The reconvention claim must satisfy the Rules 18 and 20 particulars dependency.
- Document form must be separate or clearly headed, and party names/descriptions are not repeated.
- Joining other persons requires entitlement to sue, court leave and compliance with court terms.
- Joined-party title and subsequent pleading titles are required unless the Rule 18(2) proviso applies.
- An irregular reconvention claim exposes the other party's Rule 30 route.

## Semantic cautions and remaining closure work

1. The four joinder modes are represented as a finite type and each has a positive witness. Missing entitlement, leave and court-term compliance have negative witnesses.
2. Rule 18 and Rule 20 particulars are now separate inputs and have independent negative witnesses. Whether a defendant is legally entitled to sue another person and the plaintiff is a supplied proposition, not independently determined by this model.
3. The Rule 18(2) proviso remains an opaque internal cross-reference; the model does not reconstruct its effect in Rule 24.
4. The conditional counterclaim attribute is optional and does not impose a new trigger or remedy.
5. The Rule 30 consequence is represented as an available route; Rule 30's notice, cure and application requirements remain in its separate model.
6. Inline amendment annotations do not establish original Gazette page-image proof or a complete historical text chain.

## Acceptance evidence still required

- [x] Add independent positive witnesses for each of the four joinder modes; the mode constructor now spells out `jointlyAndSeverally` rather than the narrower `severally`.
- [x] Add field-specific negatives for no plea delivery, plaintiff refusal without court leave, missing Rule 18 particulars, missing Rule 20 particulars, defective document heading, missing title and omitted subsequent title; add positive witnesses for repeated and omitted party descriptions, which are both permitted.
- [x] Add explicit countermodels for joinder without entitlement, leave or compliance with court terms.
- [x] Confirm conditional counterclaim is optional and does not impose an invented condition on the reconvention model.
- [ ] Integrate Rule 30 route with its notice/cure/application model without importing external material.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [x] Integrate the Rule 24 irregular-step condition with the Rule 30 application-admissibility gate; positive and negative combined witnesses are present. Run the integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks against the final code head.

**Source-proof disposition:** Rule 24 transcription and inline amendment annotations have been reviewed. Rule 24 remains **Partial** pending the listed adversarial and source/version proof.


## Batched Rule 24 branch regressions — 31 December 2026

A reusable compliant fixture now exercises all four permitted Rule 24(2) joinder modes: jointly, jointly and severally, separately, and alternatively. The Lean constructor has been corrected to `jointlyAndSeverally`, matching the exact wording of the supplied Rule text. Positive/negative witnesses cover entitlement to sue, leave, court-directed terms, both additional-title requirements, the Rule 18(2) proviso, later delivery by plaintiff agreement or court permission, and refusal without permission. The follow-up test batch adds negative witnesses for no delivery route, missing Rules 18/20 particulars, defective separate-document/heading form, repeated party descriptions, and a conditional counterclaim.

The initial mode/prerequisite batch passed the full Lean build in run #52957116555. The expanded negative batch passed the full Lean build and unfinished-proof guard in [run #52957473175](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52957473175) on `b5d747bced656cbe431cfa1a84405348e548a97d`. The provenance line map was regenerated in `ca9cdf013fe405ae48fd1cad62d78dad852a701b`; fresh Pages/source/browser validation is running as #52957647472.


## Rule 24(5) composition with Rule 30(2) — 2 January 2027

Added Rule24Rule30ApplicationAdmissible, which joins the Rule 24(5) irregular-step condition and permission to act with Rule 30's own application-admissibility predicate. The composition does not presume that a Rule 24 defect automatically satisfies Rule 30: the Rule 30 step, applicant status, notice to all parties, particulars and challenge-date gates must independently pass. A positive witness uses a defective heading as the Rule 24 defect and the fully compliant Rule 30 fixture; a negative witness rejects an otherwise valid Rule 30 fixture when the reconvention itself is compliant. Two declarations added; provenance inventory 4,962.
