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

## Express statutory cross-references in the supplied Rules text

The following are **cross-references appearing in the supplied `Uniform-Rules-of-Court.md` text**, not permission to import the contents of the named Acts. Unless the referenced Act text is itself included directly in the permitted Uniform Rules source documentation, its legal content remains opaque. A Rule model may record the reference or use an uninterpreted Boolean/dependency token; it must not encode external statutory tests or assert their effect.

| Supplied-text location | Expressly named instrument/reference | Permitted treatment |
|---|---|---|
| Source lines 148–149 | Rules Board for Courts of Law Act 107 of 1985 | Name/reference only; no Act contents imported. |
| Source lines 234, 5588–5610 | Prevention of Organised Crime Act 121 of 1998 | Opaque statutory dependency. |
| Source lines 287, 4990–4996, 5194–5225, 5335, 5380, 5440 | Criminal Procedure Act 51 of 1977 | Opaque statutory dependency; no criminal-procedure tests imported. |
| Source lines 314, 330, 361, 385, 687, 3149, 3387, 3415, 6365, 6945–6948 | Superior Courts Act 10 of 2013 | Name and express section cross-reference only; no external Act content imported. |
| Source lines 319, 325, 5990–5991, 6758 | Legal Practice Act 28 of 2014 | Opaque dependency; the Rule 70 cross-reference must not be expanded using outside Act text. |
| Source lines 340–341 | Administration of Estates Act 66 of 1965 | Definition/reference only. |
| Source lines 350–352 | Sheriffs Act 90 of 1986 | Definition/reference only. |
| Source line 1054 | State Attorney Act 56 of 1957 | Opaque statutory dependency. |
| Source lines 1067, 1084, 1638, 1812 | Right of Appearance in Courts Act 62 of 1995 | Opaque statutory dependency. |
| Source line 1516 | Constitution of the Republic of South Africa, 1996 (Act 108 of 1996) | Express constitutional reference only; no external constitutional interpretation imported. |
| Source lines 756, 2714–2715 | Electronic Communications and Transactions Act 25 of 2002 | Opaque dependency; electronic-message content is not imported from the Act. |
| Source line 2138 | Divorce Act 70 of 1979 | Opaque statutory dependency. |
| Source lines 2599–2607 | Road Accident Fund Act 56 of 1996 | Opaque statutory dependency. |
| Source lines 4009, 4101, 4287, 4348, 6192 | Consumer Protection Act 68 of 2008 | Opaque statutory dependency. |
| Source line 4449 | Insolvency Act 24 of 1936 | Opaque statutory dependency. |
| Source lines 4967–4969 | Patents Act 57 of 1978 and Trade Marks Act 62 of 1963 | Opaque statutory dependencies. |
| Source line 5854 | Justices of the Peace and Commissioners of Oaths Act 16 of 1963 | Opaque statutory dependency. |
| Source line 5888 | Defence Act 44 of 1957 | Opaque statutory dependency. |
| Source lines 5919, 5926 | Archives Act 6 of 1962 | Opaque statutory dependency. |
| Source line 5947 | Prescription Act 68 of 1969, s 11(a)(ii) (Rule 66) | The Rule 66 model uses an opaque `prescriptionActSection11aIIAllowsExecution` proposition. Do not model the Act's test without its text in the permitted corpus. |
| Source lines 6946–6948 | Supreme Court Amendment Act 85 of 1963 | Historical statutory reference only; no repeal/savings content beyond the supplied Rule 71 text is imported. |

The inventory records all 22 distinct Act-number citations found in the supplied Rules transcription. The Pages legal-coverage check now compares the normalized Act-number set in the transcription with the identifiers in this table, so an omitted or invented Act-number reference fails validation. This is an identity/coverage control only: it does not import, interpret or certify the contents of any referenced Act.

This is an initial cross-reference inventory from the supplied Rule transcription. It does not certify that every cross-reference has been mapped to a Rule predicate. The complete source-to-model disposition remains outstanding.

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
