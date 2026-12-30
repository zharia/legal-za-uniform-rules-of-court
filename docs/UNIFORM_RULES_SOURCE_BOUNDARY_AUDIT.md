# Uniform Rules source-boundary audit

**Audit date:** 30 December 2026  
**Scope:** Rule-by-Rule legal formalisation and source proofing in this repository.  
**Status:** Active control; corpus reconciliation remains incomplete.

## Binding instruction

Use only source material included directly in the repository's Uniform Rules source documentation. The operative base is `Uniform-Rules-of-Court.md`; later instruments, Gazette overlays and other source records are admissible only where they are already enumerated directly in the repository's Uniform Rules source documentation.

Do not introduce or rely upon:
- case law or judgments;
- practitioner commentary or practice notes;
- external legislation not already directly included in the permitted source documentation;
- secondary consolidations or indexes as proof of operative wording;
- web-search results or materials discovered during the current task but not already included directly in that documentation;
- local Division directives as authority for the meaning of the national Uniform Rules.

A Rule's express reference to an external enactment or instrument may be represented as an opaque cross-reference. Unless the referenced material is itself included directly in the permitted source documentation, do not import its contents, infer its effect, or use it to complete a Rule predicate. Record the resulting proposition/version as unresolved. A source gap blocks only the affected proposition; it does not suspend unrelated Rule work.

## Source-disposition actions completed in this continuation

| Location | Non-admitted material or risk | Disposition |
|---|---|---|
| `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md` | Case-law review leads in the proof-boundary narrative | Removed from the formalisation evidence narrative and expressly quarantined. |
| `docs/RULE49_CIVIL_APPEALS_RECONCILIATION.md` | Case-law discussion and citations used to support Rule 49(1)(c)/Rule 27(3) interpretation | Removed as authority. The cross-Rule reading is marked as an interpretation that must stand on the supplied Rule text and directly documented source materials or remain unresolved. |
| `docs/RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md` | Open task to review against case law and practice | Replaced with a source-only task. |
| `docs/GN_R5560_2024_RULE45_RECONCILIATION.md` | Open task to review against case law and practice | Replaced with a source-only task. |
| `docs/CIRCUIT_COURT_REGISTER.md` | Judgments and local instruments used in a separate circuit-district discovery register | Retained only as separate administrative discovery material; excluded from Rule-by-Rule source proof. Any proposition not established by the permitted Uniform Rules source documentation remains unresolved. |
| `docs/LOCAL_DIVISION_DIRECTIVES.md` | External judgment used as commencement confirmation | Removed; commencement remains unverified within the permitted source corpus. |

## Controls for subsequent work

1. Before adding a source link, verify that the source is already present in the repository's Uniform Rules source documentation. A source appearing in an unrelated workstream document is not sufficient.
2. Distinguish source discovery from admissible source proof. Discovery material is not silently promoted into the source corpus.
3. Keep Gazette/source-document references, dates, commencement, supersession and affected subrules tied to the source records already included in the repository.
4. If a model currently relies on an excluded source, remove that premise or isolate it as an explicitly unresolved interpretation. Do not leave a theorem that presents the excluded interpretation as settled law.
5. Do not promote a Rule to Complete because its Lean model compiles or because an external source appears to support it.
6. Record every source-boundary correction in this audit and in the relevant Rule reconciliation.

## Outstanding source-boundary work

- [ ] Reconcile every specialist Rule audit and reconciliation against this boundary.
- [ ] Scan every Lean module, theorem comment, provenance group, README/matrix row, source register and public-guide content for premises or claims derived from non-admitted sources.
- [ ] Audit all 123 amendment-instrument records against the source documentation; preserve unresolved instrument/page/commencement gaps instead of supplementing them.
- [ ] Audit forms and local/division records separately; do not let their external materials leak into national Rule semantics.
- [ ] Add a machine-checkable allowlist/guard for source identifiers and source links once the canonical source-document inventory has been frozen.
- [ ] Re-run source/provenance, Lean and Pages checks after each correction batch.

## Completion rule

This audit remains **Open** until every Rule-specific source reference and every formalised proposition has been reconciled against the permitted corpus. No Rule is source-complete merely because the relevant file or theorem exists.
