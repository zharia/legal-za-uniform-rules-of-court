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

1. Verify the original GN R.1157 and GN R.3397 Gazette page images and exact substitution/renumbering/omission chain from material already included in the repository; if unavailable, retain an explicit source gap.
2. Audit the complete current Rule 67 text and every surviving item against the supplied source, not merely the two currently operative charges represented here.
3. Add any additional source-defined operative fee items if the in-repository controlling text reveals them; do not infer omitted fees.
4. Add workflow tests for certificate issuance and registrar order-copy requests once the source corpus defines those operational steps.
5. Complete independent clause review and independent South African practitioner review.

## Change and validation record

Implementation baseline: `90704af887c160f1c360378b2988b915d51030f1`; status refinement: `76e453779f8cf4b00c5ead6b71b710a49c573bdd`.  
Latest provenance: `ad353f467eca2abc01ca801a10b06a8f2b8b06e5`; inventory **5,034 declaration occurrences / 5,032 unique declaration keys** across eight Lean modules.  
Earlier code validation: Lean #1809 passed on the implementation baseline; Pages #3559 passed on the earlier documentation head. The explicit 67(b) status refinement requires the new Lean and Pages runs; they are not yet claimed.
