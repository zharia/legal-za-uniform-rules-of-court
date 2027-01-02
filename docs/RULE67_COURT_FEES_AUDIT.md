# Rule 67 — Tariff of court fees audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 67, lines 5953–5978.  
**Source boundary:** Only the supplied Uniform Rules transcription and its embedded amendment annotations are used for the model. No external tariff, commentary or legal authority is imported.

## Current item disposition

| Item | Source disposition | Model | Acceptance evidence | Remaining qualification |
|---|---|---|---|---|
| 67(a) | Repealed by GN R.1157, GG 43856, effective 1 December 2020 | `rule67ItemAStatus = .repealed` | Definitional equality witness | Original Gazette image/version chain not independently reconciled |
| 67(b) | R2.00 for the registrar's certificate on certified copies of documents, each | Derived at 200 cents per certificate | Positive one-/three-certificate examples; negative under-/overcharge examples | Whether a certificate is required in each operational workflow is not modelled |
| 67(c)(i) | R2.20 for every photocopy of an A4-size page or part of a registrar-made order; former subitem (ii) renumbered and substituted by GN R.3397, effective 19 June 2023 | Derived at 220 cents per chargeable A4 page-or-part unit | Positive one-/two-page-unit examples; negative under-/overcharge examples | Physical page measurement and operational copying workflow are represented as a pre-counted chargeable unit |
| 67(c)(ii) | Omitted by GN R.3397, effective 19 June 2023 | `rule67ItemCIIStatus = .omitted` | Definitional equality witness; no fee is inferred | Original Gazette image/version chain not independently reconciled |

## Formal model

`Rule67CourtFeeClaim` carries the count of registrar certificates on certified copies, the count of A4 photocopy pages or parts of registrar-made orders, and the two claimed totals in cents. The predicate computes the only two operative charges from the supplied tariff: 200 cents per certificate and 220 cents per A4 page or part. It does not allow the claimant to select a tariff rate.

All four positions now have explicit statuses: item 67(a) repealed, item 67(b) operative, item 67(c)(i) operative, and item 67(c)(ii) omitted. Repealed and omitted entries cannot generate charges. Neither repealed nor omitted entries generate an invented charge.

## Acceptance evidence

- Rule item statuses: **4/4** direct definitional witnesses (items 67(a), 67(b), 67(c)(i) and 67(c)(ii)).
- Positive fee arithmetic: **3/3** examples (one certificate/one page unit; three certificates/no page units; no certificates/two page units).
- Negative fee arithmetic: **4/4** examples (certificate undercharge, photocopy undercharge, certificate overcharge and photocopy overcharge).
- Arithmetic theorems: **2/2** (R2.00 per certificate and R2.20 per A4 page or part).
- Rule-specific Lean declarations: **11/11** indexed in the Rule 67 provenance group.

## Remaining Rule 67 acceptance work

Rule 67 is **not accepted as a complete Rule**. Outstanding:

1. **Open:** verify the original GN R.1157 and GN R.3397 Gazette page images and exact repeal/substitution/renumbering/omission chain from material already admitted to the repository. The transcribed current Rule has all four positions expressly modelled; the original Gazette image/version chain is the remaining source proof.
2. **Complete against the current supplied text:** all four positions (67(a), 67(b), 67(c)(i), 67(c)(ii)) are explicitly status-coded and witnessed; both operative fee calculations are derived from chargeable-unit counts. No further operative fee item appears in the supplied current Rule 67 transcription.
3. **No invented workflow:** the current Rule text does not specify a certificate-issuance request sequence or order-copy operational procedure. Those are not added as legal duties without a source. Operational implementation may be documented separately when a source-backed workflow is available.
4. **Open:** independent clause review and independent South African practitioner review.

## Change and validation record

Implementation baseline: `90704af887c160f1c360378b2988b915d51030f1`; status refinement: `76e453779f8cf4b00c5ead6b71b710a49c573bdd`.  
Latest provenance: `ad353f467eca2abc01ca801a10b06a8f2b8b06e5`; inventory **5,034 declaration occurrences / 5,032 unique declaration keys** across eight Lean modules.  
**Final validation:** [Lean #1827](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53352409846) passed the full eight-module build and unfinished-proof/axiom guard on code head `76e453779f8cf4b00c5ead6b71b710a49c573bdd`. [Pages #3622](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53352678107) passed provenance, legal-source consistency, navigation/accessibility, procedural guide and browser checks on documentation head `245bd8db494b5623e699630e409ac8c259093803`. Pages #3618–#3621 were failed attempts caused by the missing Rule 67 photocopy-fee theorem row; the row and duplicate proof-boundary block were corrected before #3622.
