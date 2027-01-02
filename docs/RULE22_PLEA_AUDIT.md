# Rule 22 — Plea: clause-by-clause formalisation and source-proof audit

**Status:** 5/5 numbered subrules have a model disposition and the enumerated adversarial/date test matrix is implemented. Rule 22 remains 0/1 accepted as an M2 Rule pending shared-holiday-source verification, primary Gazette/version proof, final integrated CI and independent review. The model does not parse real pleading text or infer the factual truth of an allegation.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 22, lines 1831–1867, Rule 1, lines 310–357, Rule 26, lines 1970–1983 (for the pleading-only seasonal exclusion), and only amendment annotations printed in the supplied transcriptions. No other legal authority is admitted.

## Source boundary

Rule 22(1) records inline substitutions by GNR 2021, GNR 2164 and GNR 2642. Rule 22(5) records insertion by GNR 2164 and GNR 2642. Those annotations are the only amendment history used here. The express reference to Rule 30 is internal to the permitted Rules corpus; its operative content is not duplicated or imported into this Rule 22 model.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 22(1) | After notice to defend, deliver plea, exception, or exception with strike-out application within 20 days after declaration service; for combined summons, count from delivery of notice to defend | `Rule22PleaDateTimely`, `Rule22PleaDue` | Executable 20-court-day Gregorian clock; model selects declaration-service date for ordinary summons and notice-delivery date for combined summons. |
| 22(2) | Admit, deny, confess and avoid, or identify facts not admitted and extent; clearly and concisely state all material defence facts | `Rule22PleaContentCompliant` | Explicit response and material-fact predicates. The model does not parse actual pleading text. |
| 22(3) | Allegations not stated as admitted or denied are deemed admitted; necessary explanation/qualification of a denial must be stated | `Rule22PleaContentCompliant`, `Rule22UnansweredAllegationsDeemedAdmitted` | Deemed-admission and explanation propositions are explicit; their individual allegation-level derivation remains a supplied input. |
| 22(4) | Where reconvention would extinguish plaintiff's claim, defendant may request postponement; judgment is postponed unless court otherwise orders on interested-person application; court may give judgment on non-extinguished part if no other defence, or make other order on either-party application | `Rule22ReconventionPostponement`, `Rule22PostponementDefaultCompliant`, `Rule22CourtOverrideCompliant`, `Rule22NonExtinguishedPartJudgmentCompliant`, `Rule22OtherOrderCompliant` | Default postponement is distinguished from discretionary court override and alternative orders; interested-person and either-party applications are explicit. |
| 22(5) | Failure to comply with (2) and (3) makes plea an irregular step; other party may act under Rule 30 | `Rule22NonComplianceIsIrregularStep`, `Rule22Rule30ActionAvailable` | Irregularity and other-party Rule 30 route are represented; Rule 30's own requirements remain in its separate model. |

## Executable and theorem evidence

- The shared Gregorian deadline model already contains 20/21-court-day boundary fixtures for a February 2027 trigger.
- The Rule 22 plea/exception clock also applies Rule 26's inclusive 16 December–15 January exclusion; a 10 December 2026 trigger yields a 20th countable day on 9 February 2027, with 10 February outside the period.
- The combined-summons branch selects the notice-to-defend date; the ordinary branch selects service of the declaration.
- Pleading-content theorem derives admission/denial/confession-and-avoidance, identification of facts not admitted, and concise material defence facts.
- Court override requires an application by an interested person.
- Default postponement follows where the reconvention would extinguish the plaintiff's claim, postponement is requested and no contrary court order exists.
- Judgment on the non-extinguished part requires no other defence; an alternative court order requires an application by either party.
- An irregular plea exposes the other party's Rule 30 route.

## Semantic cautions and remaining closure work

1. The deadline is computed in court days using Rule 1 and Rule 26; calendar and holiday correctness depends on the shared Gregorian/public-holiday engine and its documented inputs.
2. The model records whether the reconvention claim would extinguish the plaintiff's claim as a supplied legal/factual proposition; it does not calculate claim overlap or quantum.
3. Individual allegation treatment and the extent of non-admission are represented by aggregate propositions; no natural-language pleading parser or per-allegation proof exists yet.
4. The court's override and alternative-order powers are discretionary; default postponement is not treated as discretionary once the stated conditions are satisfied.
5. Rule 30 is an internal cross-reference. This audit does not add outside sources or import an unprovided interpretation of Rule 30.
6. Amendment annotations have been recorded, but original Gazette page-image proof and a complete historical version chain are not established.

## Acceptance evidence still required

- [x] Add positive/negative witnesses for each Rule 22(1) trigger, both date branches, the plea/exception alternatives and the strike-out-application condition.
- [x] Add per-allegation witnesses for admitted, denied, confessed-and-avoided, not-admitted-with-extent, omission/deemed admission, and necessary qualification/explanation; mixed-list completeness and incomplete-evidence countermodels are present.
- [x] Add negative witnesses for each Rule 22(4) application/override/non-extinguished-part/other-order condition, including missing interested-person application, absent extinguishment, absent postponement, other-defence and missing either-party application.
- [x] Add explicit aggregate and detailed-predicate theorems linking Rule 22(2)/(3) non-compliance to irregular-step status and the other party's Rule 30 route.
- [x] Add month-end (28 January–25/26 February), cross-year pleading-season, leap-year, public-holiday and invalid-date fixtures for the 20-court-day period.
- [ ] Verify shared holiday inputs only against source material already directly indexed in the repository source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks; record exact successful runs.


## 2 January 2027 — Rule 22 adversarial and date-boundary completion batch

The existing Rule 22 model already contained the ordinary/combined summons deadline branches, plea/exception alternatives, strike-out-only-with-exception guard, all Rule 22(4) postponement/override/non-extinguished-part/other-order gateways, per-allegation response inventory and detailed Rule 30 consequence theorem. Added the missing direct month-end and invalid-date regressions (28 January–25/26 February 2027; 30 February 2027 rejected), plus direct confessed-and-avoided and non-deemed-admission witnesses. The full test suite now covers each checklist branch; only shared holiday-source verification, primary Gazette/version proof and final independent review remain.

Code commit: `0101ed5060f8280eafbfe7184148ea3f5cbce232`. Provenance line-map refresh: `b7ddbdbd8d726e67996b7613aea1f2cdb28bbacd`. Inventory remains 4,952 declarations across eight modules. Final Lean and Pages acceptance for the combined Rule 19/20/22 work is pending.

**Source-proof disposition:** Rule 22 and Rule 1 transcriptions and their inline annotations have been reviewed. Implementation coverage is 5/5 numbered subrules; acceptance is 0/1 Rule IDs against the M2 gate. Remaining blockers are the shared-holiday-source audit, primary Gazette/version proof, final CI and independent practitioner review.


## Per-allegation response model — 31 December 2026

Added a typed allegation disposition model covering admitted, denied, confessed-and-avoided, not admitted, and omitted allegations. A non-admission requires its extent to be specified; a denial requires a necessary explanation or qualification to be stated; an omitted allegation is represented as deemed admitted. A list-level completeness proposition records that every material allegation from the originating pleading is represented, rather than pretending the model can infer the summons' allegations. Positive and negative witnesses cover these branches, including the mixed-list case. The core per-allegation layer passed in Lean run #52955648817.

The follow-up implementation connects the detailed list-level compliance predicate to the Rule 22(5) irregular-step consequence and the other party's Rule 30 route. That integration is committed in `7bd4b75f5ecefe333a19d4807b9934ba36911c08` and passed the full Lean build in run #52956145864. Rule 22 remains Partial pending further clause-level negative evidence and source/version proof.