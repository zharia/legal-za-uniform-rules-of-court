# Rule 67 — Tariff of court fees audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 67, lines 5953–5978.  
**Source boundary:** The model uses the supplied Rules transcription and the original Gazette instruments already identified by the repository's amendment register. No external tariff, commentary or legal authority is imported.

## Primary-source page-image proof

<underline>Both Rule 67 amendment instruments and all relevant operative pages have now been inspected visually against the Gazette page images.</underline>

| Instrument | Gazette and commencement | Rule 67 provision | Page-image evidence | Result |
|---|---|---|---|---|
| GN R.1157/2020 | GG 43856, 30 October 2020; effective 1 December 2020 | Item 5 substitutes the entire Rule 67 tariff | Printed Gazette pp. 73–74: p.73 shows the former item 67(a) entries as deletions; p.74 shows item 67(b) certificate fee R2.00, item 67(c)(i) typed words at R2.00 per 100 words, item 67(c)(ii) A4 photocopy at R1.00, and commencement on 1 December 2020. | **Inspected.** Original DoJ Gazette PDF. |
| GN R.3397/2023 | GG 48571, 12 May 2023; effective 19 June 2023 | Item 17 substitutes Rule 67 item (c) | Printed Gazette p.59: the redline deletes the typed-word charge and former subitem (i), renumbers the A4 photocopy fee from former (ii) to new (i), and changes the fee from R1.00 to R2.20. | **Inspected.** Official DoJ Gazette PDF. |

Official primary PDFs:
- [GN R.1157/2020, GG 43856](https://www.justice.gov.za/legislation/notices/2020/20201030-gg43856rg11190gon1157-RulesBoard_HighCourt.pdf), printed pp. 73–74.
- [GN R.3397/2023, GG 48571](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf), printed p. 59.

## Current item disposition

| Item | Source disposition | Model | Acceptance evidence |
|---|---|---|---|
| 67(a) | Former tariff's four fee categories deleted by GN R.1157/2020, effective 1 December 2020 | `rule67ItemAStatus = .repealed` | Direct status witness; historical model retains the four superseded rates and the initial-document in-forma-pauperis exception |
| 67(b) | R2.00 for each registrar's certificate on certified copies of documents | Derived at 200 cents per certificate | Positive and negative arithmetic examples |
| 67(c)(i) | R2.20 for every photocopy of an A4-size page or part of a registrar-made order; former subitem (ii) renumbered by GN R.3397/2023 | Derived at 220 cents per chargeable A4 page-or-part unit | Positive and negative arithmetic examples; versioned subitem-number witness |
| 67(c)(ii) | Omitted by GN R.3397/2023, effective 19 June 2023 | `rule67ItemCIIStatus = .omitted` | Direct status witness; no fee is inferred |

## Historical tariff regimes

The executable model now distinguishes three date-effective regimes:

| Regime | Effective interval | Item 67(a) | Order-copy tariff |
|---|---|---|---|
| Pre-GN R.1157 | Before 1 December 2020 | Four legacy categories operative: R80.00 initial action/application document (subject to the in-forma-pauperis exemption), R60.00 unregistered bill of costs, R80.00 appeal power of attorney and R80.00 notice of appeal to the full court | Typed words: R2.00 per 100 words or part; A4 photocopy: R1.00 per page or part, former subitem (ii) |
| GN R.1157 regime | 1 December 2020–18 June 2023 | Deleted | Typed words: R2.00 per 100 words or part, subitem (i); A4 photocopy: R1.00 per page or part, subitem (ii) |
| GN R.3397 regime | From 19 June 2023 | Deleted | Typed-word item removed; A4 photocopy fee R2.20 per page or part, renumbered as subitem (i); former subitem (ii) omitted |

The date resolver rejects invalid Gregorian dates. Boundary witnesses cover 30 November/1 December 2020 and 18/19 June 2023. The tariff table is not collapsed into a timeless current value: the historical fee items and subitem numbering remain queryable by regime.

## Formal model and acceptance evidence

- Rule item status: **4/4** direct status witnesses (67(a), 67(b), 67(c)(i), 67(c)(ii)).
- Current fee arithmetic: **3/3** positive and **4/4** negative examples; **2/2** arithmetic theorems.
- Version selection: **4/4** valid commencement-boundary examples plus **1/1** invalid-date rejection.
- Legacy tariff: **4/4** exact 67(a) historical fee values; **3/3** in-forma-pauperis and post-repeal chargeability examples.
- Order-copy history: **2/2** typed-word presence examples, **1/1** typed-word rate, **2/2** A4 fee values and **2/2** subitem renumbering examples.
- Direct Lean examples in the Rule 67 section: **30/30**.
- Rule 67-specific declarations: **22/22** indexed in the canonical Rule 67 provenance group. The obsolete duplicate six-declaration Rule 67 model in `TrialAndRemedialModels.lean` was removed; the canonical Rule 67 model remains in `RuleSpecificModels.lean`.

## Remaining Rule 67 acceptance work

Rule 67 is **not accepted as a complete Rule**. The primary-source/version gate is now closed for the Rule 67 tariff transition; independent acceptance remains open:

1. Complete independent clause review of the source-to-model relationship, historical regime boundaries and current tariff calculations.
2. Obtain independent review by a suitably qualified South African High Court practitioner.
3. Do not invent a certificate-issuance request sequence or order-copy operational procedure: the admitted Rule 67 source prescribes the charge but does not define those workflows. A production workflow requires a separate, source-backed operational specification.

## Change and validation record

- Removed the superseded duplicate Rule 67 fee model from `TrialAndRemedialModels.lean` at `473176fdaa7c1b6e954c4331cecb8e9eb0cd525e`.
- Added historical version regime logic and boundary tests at `37f5cfc4a673ba37d675e41646bd709d27aff0b8`.
- Updated provenance at `c7d844cc4b4ca3a22fcd58ef0785c7ee536e4b11`: **5,041 declaration occurrences / 5,039 unique module-qualified declaration keys** across eight modules.
- The full eight-module Lean validation for the historical-version model is running as [Lean #1831](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53354610088); Pages provenance/source/browser acceptance passed in [Pages #3635](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53354702697). Lean is not claimed passed until #1831 completes.
