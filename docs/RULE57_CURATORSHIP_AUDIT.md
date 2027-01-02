# Rule 57 — curatorship and release from curatorship

**Status:** Partial  
**Source boundary:** supplied Rule 57 text and its amendment annotations in Uniform-Rules-of-Court.md:5447–5585; no external statutory content is imported.

## Existing integrated workflow

The existing Rule57 model covers the ex parte application and evidence, curator ad litem appointment, Master referral, final hearing and order, separate curator appointments, curator bonis extension, release notice, Master report and decision. Subrules 12 and 16 are treated as repealed under the supplied source annotation.

## Added candidate and professional-qualification controls

The RuleSpecificModels layer adds suggested curator-candidate facts and compliance; proposed curator candidates and compliance; an aggregate initial-application condition requiring ad litem candidate particulars; a theorem that candidate particulars for person/property relief follow the relief sought; positive fixtures for suggested and proposed candidates; and a curator ad litem professional-qualification predicate in which the qualification condition follows practicability rather than becoming an absolute prerequisite.

Twelve declaration-level items have now been reconciled into docs/LEAN_MODEL_PROVENANCE.md, with exact source and line references. Positive/negative examples remain in the Lean module; the provenance inventory records declarations, not example witnesses.

## Remaining work

- Complete clause-to-model mapping for every operative subrule and all provisos, conditions, exceptions, actors and remedies.
- Test every remaining mandatory affidavit/report/notice field and each optional or discretionary candidate/appointment alternative. Rule 57(4) dispensation, (8) set-down, (9) attendance, (10) final order, (11) separate appointments and (14)–(15) release notice/Master report now have direct positive/negative witnesses.
- Reconcile candidate identities and professional-qualification conditions with the Master and curator bonis workflow without importing the text of external legislation.
- Prove amendment/version history and page-image accuracy from admitted source materials.
- Obtain independent South African practitioner review.

**Validation boundary:** the 12 Rule57 declarations were present in Lean but absent from the provenance index; they are now indexed. The integrated Lean and Pages/provenance/source/browser checks for this correction are pending. Rule57 remains Partial.


## Rule 57 hearing, final order and release workflow regression — 2 January 2027

Added 13 direct examples covering: Rule 57(4) dispensation only on cause shown and urgency/special circumstances/other reason; Rule 57(8) Master-report receipt and notice before set-down, while patient notification remains conditional on the curator considering it advisable; Rule 57(9) attendance/information only where the court requires it; Rule 57(10) consideration of the application and both reports, further evidence if adduced, and costs from assets only where deemed fit; Rule 57(11) separate person/property curators each satisfying requirements; and Rule 57(14)–(15) service on curator and Master, at least 15 days' notice and prompt Master report/comment. Negative cases reject missing cause, report receipt, required attendance, consideration of adduced evidence, unfit costs allocation, incomplete separate appointment and 14-day notice.

Code commit `1a9eb314d7f4f4e3f022fb813f9cb7b9b19222c6`; provenance refresh `82b4fafd5e317701247bb66010def9b9cbc81d03`. Lean and Pages validation pending.
