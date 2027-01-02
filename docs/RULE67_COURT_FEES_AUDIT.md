# Rule 67 — Tariff of court fees audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 67, lines 5953–5978.  
**Source boundary:** The model uses the supplied Rules transcription and the original Gazette instruments identified by the repository amendment register. No external tariff, commentary or legal authority is imported.

## Primary-source page-image proof

Both Rule 67 amendment instruments and all operative pages relevant to the tariff transition have been inspected visually against the original Gazette page images.

| Instrument | Gazette and commencement | Rule 67 provision | Page-image evidence | Result |
|---|---|---|---|---|
| GN R.1157/2020 | GG 43856, 30 October 2020; effective 1 December 2020 | Item 5 substitutes the entire Rule 67 tariff | Printed Gazette pp. 73–74: p.73 shows the former item 67(a) fee categories as bracketed deletions; p.74 shows item 67(b) certificate fee R2.00, item 67(c)(i) typed words at R2.00 per 100 words, item 67(c)(ii) A4 photocopy at R1.00, and the 1 December 2020 commencement. | **Inspected.** |
| GN R.3397/2023 | GG 48571, 12 May 2023; effective 19 June 2023 | Item 17 substitutes Rule 67 item (c) | Printed Gazette p.59: the redline deletes the typed-word charge and former subitem (i), renumbers the A4 photocopy fee from former (ii) to new (i), and changes the fee from R1.00 to R2.20. | **Inspected.** |

Official primary PDFs:
- [GN R.1157/2020, GG 43856, Government Notice R.1157](https://www.justice.gov.za/legislation/notices/2020/20201030-gg43856rg11190gon1157-RulesBoard_HighCourt.pdf), printed pp.73–74.
- [GN R.3397/2023, GG 48571, Government Notice R.3397](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf), printed p.59.

## Current item disposition

| Item | Source disposition | Model | Acceptance evidence |
|---|---|---|---|
| 67(a) | Former tariff's four fee categories deleted by GN R.1157/2020, effective 1 December 2020 | `rule67ItemAStatus = .repealed` | Direct status witness; historical model retains the four superseded rates and the initial-document in-forma-pauperis exception |
| 67(b) | R2.00 for each registrar's certificate on certified copies | Derived at 200 cents per certificate | Positive and negative arithmetic examples |
| 67(c)(i) | R2.20 for every photocopy of an A4-size page or part of a registrar-made order; former subitem (ii) renumbered by GN R.3397/2023 | Derived at 220 cents per chargeable A4 page-or-part unit | Positive and negative arithmetic examples; versioned subitem-number witness |
| 67(c)(ii) | Omitted by GN R.3397/2023, effective 19 June 2023 | `rule67ItemCIIStatus = .omitted` | Direct status witness; no fee is inferred |

## Historical tariff regimes

The executable model distinguishes three date-effective regimes:

| Regime | Effective interval | Item 67(a) | Order-copy tariff |
|---|---|---|---|
| Pre-GN R.1157 | Before 1 December 2020 | Four legacy categories operative: R80.00 initial action/application document (subject to the in-forma-pauperis exemption), R60.00 unregistered bill of costs, R80.00 appeal power of attorney and R80.00 notice of appeal to the full court | Typed words: R2.00 per 100 words or part; A4 photocopy: R1.00 per page or part, former subitem (ii) |
| GN R.1157 regime | 1 December 2020–18 June 2023 | Deleted | Typed words: R2.00 per 100 words or part, subitem (i); A4 photocopy: R1.00 per page or part, subitem (ii) |
| GN R.3397 regime | From 19 June 2023 | Deleted | Typed-word item removed; A4 photocopy fee R2.20 per page or part, renumbered as subitem (i); former subitem (ii) omitted |

The date resolver rejects invalid Gregorian dates. Boundary witnesses cover 30 November/1 December 2020 and 18/19 June 2023. The historical fee rows and subitem numbering remain queryable by regime; they are not collapsed into the current tariff.

## Acceptance evidence

- Current item status: **4/4** direct status witnesses (67(a), 67(b), 67(c)(i), 67(c)(ii)).
- Current fee arithmetic: **3/3** positive and **4/4** negative examples; **2/2** arithmetic theorems.
- Version selection: **4/4** valid commencement-boundary examples plus **1/1** invalid-date rejection.
- Legacy tariff: **4/4** exact 67(a) historical fee values; **3/3** in-forma-pauperis and post-repeal chargeability examples.
- Order-copy history: **2/2** typed-word presence examples, **1/1** typed-word rate, **2/2** A4 fee values and **2/2** subitem renumbering examples.
- Direct Lean examples in the Rule 67 section: **30/30**.
- Canonical Rule 67 declarations: **22/22** in `lean/RuleSpecificModels.lean`. The superseded six-declaration duplicate model in `lean/TrialAndRemedialModels.lean` has been removed.

## Remaining Rule 67 acceptance work

Rule 67 is **not accepted as a complete Rule**. The primary-source/version gate for the 2020 and 2023 tariff transition is closed. Remaining:

1. Independent clause review of source-to-model correspondence, historical regime boundaries and current tariff calculations.
2. Independent review by a suitably qualified South African High Court practitioner.
3. The admitted Rule 67 text does not specify a certificate-issuance request sequence or order-copy operational procedure. Do not invent these as legal requirements; any production workflow must have its own source-backed operational specification.

## Change and validation record

- Removed duplicate Rule 67 fee model: `473176fdaa7c1b6e954c4331cecb8e9eb0cd525e`.
- Added historical version logic and date-boundary witnesses: `37f5cfc4a673ba37d675e41646bd709d27aff0b8`.
- Provenance: `c7d844cc4b4ca3a22fcd58ef0785c7ee536e4b11`; **5,041 declaration occurrences / 5,039 unique module-qualified declaration keys** across eight modules.
- Pages #3635 passed provenance, legal-source consistency, documentation, and browser acceptance against the updated provenance head.
- Full eight-module Lean build for the historical regime extension is [Lean #1831](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53354610088); its final result must be checked before verification is claimed.
