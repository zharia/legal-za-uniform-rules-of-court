# Rule 24 — Claim in reconvention: clause-by-clause formalisation and source-proof audit

**Status:** Partial — delivery alternatives, Rules 18/20 particulars, document form, party-name omission, joinder entitlement/leave/terms, title requirements, conditional counterclaim and Rule 30 irregular-step route are represented. Exhaustive negative and mode-specific evidence remains open.  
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

1. The four joinder modes are represented as a finite type; separate positive and negative witnesses for each mode remain to be added.
2. Whether a defendant is legally entitled to sue another person and the plaintiff is a supplied proposition, not independently determined by this model.
3. The Rule 18(2) proviso remains an opaque internal cross-reference; the model does not reconstruct its effect in Rule 24.
4. The conditional counterclaim attribute is optional and does not impose a new trigger or remedy.
5. The Rule 30 consequence is represented as an available route; Rule 30's notice, cure and application requirements remain in its separate model.
6. Inline amendment annotations do not establish original Gazette page-image proof or a complete historical text chain.

## Acceptance evidence still required

- [ ] Add independent positive/negative witnesses for each of the four joinder modes.
- [ ] Add field-specific negatives for no plea delivery, plaintiff refusal without court leave, missing Rules 18/20 particulars, defective document heading, repeated party descriptions, missing title, and omitted subsequent title.
- [ ] Add explicit countermodels for joinder without entitlement, leave or compliance with court terms.
- [ ] Add conditional-counterclaim witness and negative witness for the convention claim/defence condition.
- [ ] Integrate Rule 30 route with its notice/cure/application model without importing external material.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks; record exact successful runs.

**Source-proof disposition:** Rule 24 transcription and inline amendment annotations have been reviewed. Rule 24 remains **Partial** pending the listed adversarial and source/version proof.
