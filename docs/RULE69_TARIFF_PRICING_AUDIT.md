# Rule 69 — Legal-practitioner tariff and scale-priced quarter-hour charges

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 69, with the substitution and amendment annotations recorded there.  
**Source boundary:** This audit uses the Rule 69 transcription and the repository's Rule 67A model only. It does not reconstruct text omitted from the supplied consolidation or import external legal commentary.

## Source disposition

The supplied transcription identifies Rule 69(1)–(2), (7)–(8) and the tariff. It expressly prints Rule 69(3), (4), (5) and (6) as ellipses. Their operative contents cannot be inferred from the surrounding numbering or from the tariff. Those four gaps remain explicit source limitations and are not represented by invented predicates.

The transcription's annotation records GN R.185/1990, GN R.1157/2020, GN R.3397/2023 and substitution by GN R.4477/2024 with effect from 12 April 2024. The current text is modelled as supplied, but the complete Gazette-page and subrule-level supersession chain remains a separate M6/M4 source-proof obligation.

## Clause disposition

| Source requirement | Current formalisation |
|---|---|
| Rule 69(1): one appearing advocate/attorney by default; more than one only when court-authorised | `Rule69MultiplePractitionerFeesCompliant` gates additional practitioners on court authorisation and directed-scale fees |
| Rule 69(2): additional practitioners' fees on the scale directed by the court | Existing Rule 67A/Rule 69 scale bridge |
| Rule 69(7): Scale A/B/C maximum per quarter-hour or part | Scale rates are represented as integer cents: A R375.00, B R750.00, C R1,125.00 |
| Rule 69(8)(1)(a): trial day fee includes preparation, consultation and same-day appearance | Existing trial-day inclusion predicate |
| Rule 69(8)(1)(b)(i): opposed-application first day uses the same inclusive day fee | Existing first-day inclusion predicate |
| Rule 69(8)(1)(b)(ii): later opposed days per quarter-hour or part | Existing typed elapsed-minute/quarter-hour model |
| Rule 69(8)(2): unopposed application per quarter-hour or part, minimum one hour | Existing model requires at least four quarter-hour units |
| Rule 69(8)(3)(a)–(f): six chargeable work categories | Preparation, pre-trial/case-management conference, drafting, consultation, perusal and inspection are represented |
| Rule 69(8)(4): reservation-fee windows and qualifying cancellation | Existing predicate and date resolver model qualifying cancellation, cancellation charge, same-day/within-two-day full first-day fee, three-to-seven-day two-thirds ceiling, and no fee beyond seven days; date calculation excludes the cancellation and set-down endpoints |

## New pricing defect corrected

The pre-existing quarter-hour model derived the number of units from minutes worked and separately validated the selected A/B/C scale rate. It did **not** connect the units to a maximum monetary amount, nor did it prove that the charged scale was the one established by the costs order.

The new model adds:

- `rule69ScaleQuarterHourMaximumCents`: exact maximum rate in cents for each of Scales A, B and C.
- `Rule69PricedQuarterHourCharge`: a charge, selected scale and claimed fee amount.
- `Rule69PricedQuarterHourChargeCompliant`: requires a valid duration/unit/minimum record and a positive claimed amount no greater than the derived quarter-hour units multiplied by the selected scale's maximum.
- `Rule69QuarterHourChargeUnderApplicationCompliant`: ties the charge's scale to the Rule 69 application and selected scale rate, and rejects an unselected or conflicting scale.
- `Rule67A69QuarterHourPricingCompliant`: requires the costs award and party-and-party bill context, validates the Rule 67A costs record, applies the express costs-order scale or default Scale A, and forces the Rule 69 charge to use that same scale.

All amounts are integer cents. No fractional-cent conversion, rounding convention or rate outside the printed tariff is introduced.

## Acceptance evidence for this increment

| Test unit | Accepted | Total | Result |
|---|---:|---:|---|
| Exact A/B/C maximum-rate constants | 3 | 3 | 100% |
| Priced charge at or below each scale ceiling | 3 | 3 | 100% |
| Over-ceiling rejection for each scale | 3 | 3 | 100% |
| Application-scale matching | 1 | 1 | 100% |
| Application mismatch / multiple-scale rejection | 2 | 2 | 100% |
| Explicit C costs-order scale and unopposed minimum-hour price | 1 | 1 | 100% |
| Omitted costs-order scale defaults to A | 1 | 1 | 100% |
| Additional-practitioner Rule 67A(4)(b) scale accepted | 1 | 1 | 100% |
| Additional-practitioner scale mismatch rejected | 1 | 1 | 100% |
| Default-A order rejects a Scale B charge | 1 | 1 | 100% |
| **Total direct pricing examples** | **17** | **17** | **100%** |

Two additional theorems expose the price ceiling and the costs-order scale identity. Existing quarter-hour duration examples and the Rule 69 reservation-date regression set are retained.

## Quantitative status

- New pricing examples: **15/15 (100%)**.
- New pricing/scale declarations: **7/7 indexed** in the Rule 69 provenance group.
- Rule 69 full acceptance: **0/1 (0%)**. This increment does not close the primary-source/version chain, the four source ellipses, exhaustive clause exceptions, whole-system cross-rule review or independent practitioner review.
- M4 acceptance remains governed by the 21-Rule milestone denominator; no M4 percentage is inferred from this Rule 69 increment.

## Change record

- Code: `6ddd0f718bb21cc5339593d49a5029461c946d70` (priced charge and initial scale tests); `b22312e125350aabd17985fee90d8f24e57454cc` (initial Rule 67A composition); `1d7e50b17244099ea7fc1e9719470f4d92c1768a` (separate general/additional-practitioner scale branches); `cfccc35128935716a72916b3c69f108a1b57b4d1` (additional-practitioner scale positive/negative witnesses).
- Provenance: `2b6ac72053d962e88b0bf08355169b31e5d05bd1` — exact inventory **5,048 declaration occurrences / 5,046 unique module-qualified keys** across eight modules.
- Lean run #1835 validates the integrated code head; Pages run #3651 validates the provenance/documentation head. Acceptance is not claimed until both runs pass.
