**[Explore the public guide and Rules](https://zharia.github.io/legal-za-uniform-rules-of-court/)** — plain-language introductions to High Court procedure, a guided case journey, searchable Rules and forms, amendment references and technical research.

# South African Uniform Rules of Court — formalisation

A source-grounded, machine-checkable model of the South African High Court Uniform Rules of Court, implemented in Lean 4.

This repository brings together the supplied consolidated text, a canonical procedural ontology, a rule-by-rule source index and executable propositions about procedural requirements, deadlines, service, pleadings, evidence, execution, appeals, criminal process, curatorship and tariffs.

> **Source boundary:** the canonical base text is the supplied consolidation updated to **4 July 2025** (last reviewed there for updates on **30 May 2025**). Later High Court amendments through the 2026 Gazette notices are tracked separately in [AMENDMENT_REGISTER.md](AMENDMENT_REGISTER.md). The base snapshot is not represented as a current consolidated version. Selected amendment overlays through **3 July 2026** are separately modelled and indexed, but the overlays are not yet exhaustive or independently legally validated.

## Repository operating procedures (SOPs)

All contributors and coding agents must follow the repository instructions in [`AGENTS.md`](AGENTS.md) and any more specific instructions in the relevant subdirectory. These are working rules, not optional suggestions.

### Work and change control

1. Work directly on `main`. Do not create branches, pull requests, parallel workstreams or speculative refactors unless the repository owner explicitly directs otherwise.
2. Before changing anything, inspect the current source, the applicable milestone, the progress ledger, the outstanding-boundary register and the relevant source/model/test registers. Reconcile the live repository state; do not rely on an old conversation summary.
3. Work in coherent, reviewable batches. Preserve existing architecture and identifiers unless a change is necessary and documented. Avoid unrelated churn.
4. Never report a task as complete because a file exists, a catalogue entry is present, a declaration count increased or code compiles. Completion requires the relevant milestone's evidence and exit gate.
5. Commit substantive changes with descriptive messages. Update the relevant tracking records in the same work batch, including evidence, blockers and the next actionable task.
6. Do not claim a CI run passed until the exact run for the relevant commit has completed successfully. Record the run URL and commit SHA. A prior green run does not validate later changes.

### Legal-source and formalisation standard

- Primary legislation, Gazette notices and official court instruments control. Secondary consolidations and indexes may locate evidence but must be labelled as secondary.
- Record publication, commencement, effective, transitional and supersession dates distinctly. Preserve historical versions; do not silently rewrite past law as current law.
- Cite the precise Rule, subrule, paragraph, Schedule, form, Gazette and page. Inspect page images where extraction, tables, typography, footnotes or layout can affect meaning.
- Preserve the legal distinction between duties, permissions, discretions, presumptions, exceptions, provisos, deeming provisions, remedies and sanctions. Do not infer omitted wording, amounts or legal consequences.
- A Lean theorem proves a consequence of its encoded premises. It does not certify the source, completeness or correctness of the legal interpretation. Every material predicate needs traceable provenance and appropriate positive, negative and boundary tests.
- Keep source gaps and legal uncertainty visible. Do not convert an unavailable source into an assumption or a false statement of absence.

### Task and milestone tracking

The authoritative sequence and acceptance gates are in [`docs/COMPLETION_MILESTONE_PLAN.md`](docs/COMPLETION_MILESTONE_PLAN.md): M0–M9 cover initial completion; A1–A8 are a separate audit of the entire repository after the initial candidate is frozen. Do not start or mark the audit complete ahead of its entry condition.

Use the following records for their defined purposes:

- [`FORMALISATION_PROGRESS.md`](FORMALISATION_PROGRESS.md) — chronological work log, current technical state, evidence and next work queue.
- [`docs/OUTSTANDING_COMPLETION_BOUNDARY.md`](docs/OUTSTANDING_COMPLETION_BOUNDARY.md) — acceptance criteria, evidence, dispositions and unresolved blockers.
- [`docs/RULE_SUBRULE_INVENTORY.md`](docs/RULE_SUBRULE_INVENTORY.md) and [`docs/RULE_SEMANTIC_FORMALISATION_REGISTER.md`](docs/RULE_SEMANTIC_FORMALISATION_REGISTER.md) — structural and semantic Rule coverage.
- [`AMENDMENT_REGISTER.md`](AMENDMENT_REGISTER.md), [`docs/AMENDMENT_CHRONOLOGY.md`](docs/AMENDMENT_CHRONOLOGY.md) and [`docs/AMENDMENT_IMPACT_MAP.md`](docs/AMENDMENT_IMPACT_MAP.md) — instrument identity, dates and affected provisions.
- [`docs/FORM_RULE_TRACEABILITY.md`](docs/FORM_RULE_TRACEABILITY.md) and the form-source audit — form identity, source, version and governing-Rule evidence.
- [`docs/LOCAL_DIVISION_DIRECTIVES.md`](docs/LOCAL_DIVISION_DIRECTIVES.md) and the relevant Division digests — local instruments, scope and currency.
- [`docs/LEAN_MODEL_PROVENANCE.md`](docs/LEAN_MODEL_PROVENANCE.md) — declaration-level source/framework provenance.
- [`docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md`](docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md) — human website and accessibility acceptance.

Use only these milestone states: **Not started**, **In progress**, **Partial**, **Blocked** (with reason), and **Complete**. A completion entry must point to committed artefacts and passing checks or recorded human/external evidence. Keep one authoritative status per tracked item; link supporting registers rather than maintaining competing task lists.

### Definition of done

A change is done only when its source basis and scope are documented; the implementation and relevant cross-references are updated; meaningful positive, negative and boundary tests are added where applicable; relevant automated checks pass; public and technical documentation agree; and the progress/boundary registers record evidence and remaining limitations. Human or practitioner review must be identified as such and cannot be self-certified by an automated test.

## Completion roadmap

The remaining work is sequenced in [docs/COMPLETION_MILESTONE_PLAN.md](docs/COMPLETION_MILESTONE_PLAN.md). It divides initial completion into ten bounded milestones covering all 91 Rule identifiers, all Schedules and forms, the amendment history, all nine Divisions, integrated ontology and a frozen completion candidate. A separate eight-stage audit then re-examines **all existing and newly completed work**, including independent source, semantic, proof, form, local-practice, website/accessibility and practitioner review. The audit phase does not begin until the initial candidate is frozen. See [the evidence-based completion boundary](docs/OUTSTANDING_COMPLETION_BOUNDARY.md) for current dispositions; the plan's milestones are not marked complete merely because existing partial models or inventories exist.

## Why formalise procedural rules?

Procedural rules are interdependent. A deadline may depend on the event that starts it, whether the period is expressed in court days, a recess exclusion, the mode of service, a court direction or a subsequent procedural state. Ordinary prose makes these dependencies difficult to audit systematically.

Formalisation makes selected requirements explicit as typed data and logical predicates. Lean can then check that stated consequences follow from stated premises, expose inconsistent definitions, and provide a reusable foundation for procedural analysis, calendaring, document validation and legal-technology systems.

A successful proof establishes a property of the encoded model. It does not, by itself, establish that the model is a complete or legally correct interpretation of the Rules.

## Repository contents

| Path | Purpose |
| --- | --- |
| `AGENTS.md` and `.github/AGENTS.md` | Repository-wide operating model, source hierarchy, milestone sequence, definition of done and CI workflow SOP |
| `docs/AGENTS.md` | Documentation, evidence-register and status-update SOP |
| `forms/AGENTS.md` | Schedule/form source proof, schema, Rule traceability and workflow-test SOP |
| `lean/AGENTS.md` | Lean modelling, provenance, theorem quality and Rule-milestone SOP |
| `scripts/AGENTS.md` | Deterministic checker, fixtures, diagnostics and milestone-validation SOP |
| `docs/MASTER_COMPLETION_MATRIX.md` | Canonical M0 object-level inventory for 91 Rules, 38 active forms, 123 amendment instruments and nine Division indexes; includes source, model/test evidence and open-work fields |
| `docs/HIGH_COURT_SEAT_REGISTER.md` | Gazette-backed register of 9 main and 7 local High Court seats, GN 7648/2026 jurisdiction transition and the stale OCJ Lephalale directory entry |
| `docs/CIRCUIT_COURT_REGISTER.md` | Section 7 circuit districts by Division, establishing Gazette chains, boundaries and sitting calendars; distinct from main/local seats |
| `docs/OLDER_TARIFF_SOURCE_RECONCILIATION.md` | Five older tariff notices: corroborated identity/date recitals separated from still-unverified primary impact evidence |
| `Uniform-Rules-of-Court-GG999-GNR48-19650112-SAFLII.pdf` | Supplied 180-page source PDF |
| `Uniform-Rules-of-Court.md` | Searchable text conversion of the source |
| `ONTOLOGY.md` | Canonical procedural vocabulary and relationships |
| `AMENDMENT_REGISTER.md` | Gazette amendment register, commencement dates, tariff overlays and unresolved source gaps |
| `docs/AMENDMENT_CHRONOLOGY.md` | 123-instrument chronology from 1965 through July 2026 |
| `docs/AMENDMENT_IMPACT_MAP.md` | Extracted rule/form impact mapping for the 123-instrument chronology, with unmapped notices identified |
| `docs/LOCAL_DIVISION_DIRECTIVES.md` | Official Judiciary directive-index inventory for all nine High Court Divisions |
| `docs/LOCAL_DIRECTIVE_NORTH_WEST_2026.md` | Source-backed North West 2026 directive digest, rule crosswalk and deadline catalogue; selected Lean model passed full build #50409987403 |
| `docs/INDEPENDENT_LEGAL_REVIEW_PACK.md` | Scope, method and sign-off pack for independent South African procedural-law review |
| `docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md` | Manual website visual, keyboard, screen-reader and accessibility acceptance matrix |
| `docs/LEAN_MODEL_PROVENANCE.md` | Declaration-by-declaration inventory and first-pass source crosswalk for all 3,204 Lean declarations |
| `docs/RULE49_CIVIL_APPEALS_RECONCILIATION.md` | Rule 49 clause-by-clause current-version reconciliation, amendment/deletion boundary and formalisation acceptance gates |
| `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md` | Rule 48 clause-by-clause semantic crosswalk and remaining review boundary |
| `docs/FORM_RULE_TRACEABILITY.md` | Explicit Rule-reference and controlling-version crosswalk for all 38 active Schedule forms; CI verified 38 entries in #50412030749 |
| `scripts/check-lean-provenance.py` | CI checker ensuring all 3,204 Lean declarations are represented in the provenance inventory; passed [Pages CI #52522085596](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522085596) |
| `scripts/browser-audit.cjs` | Chromium smoke tests for desktop/mobile and keyboard interaction, run locally in Pages CI and against the deployed Pages URL; local consistency and browser suite passed [#50407988859](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407988859), deployed-site browser suite passed [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954) |
| `scripts/check-legal-coverage.py` | Cross-checks the 91-rule source index and structural inventory, 123-instrument impact map, 11-item boundary, nine Division indexes and Form 25 catalogue |
| `docs/RULE_SUBRULE_INVENTORY.md` | Source-line and numbered-paragraph inventory for all 91 Rule identifiers; structural, not semantic, coverage |
| `docs/OUTSTANDING_COMPLETION_BOUNDARY.md` | Evidence and disposition for each outstanding acceptance criterion |
| `docs/PUBLIC_HOLIDAY_CALENDAR.md` | Public holiday declarations and 2021–2036 court terms |
| `docs/DEADLINE_CALENDAR_MODEL.md` | Gregorian date-based deadline counting and Rule 1 adjustment |
| `forms/FORM_16B_CRIMINAL_SUBPOENA.md` | Accessible working transcription of 2026 Form 16B (not a facsimile) |
| `forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md` | Working transcriptions of 23 First/Second Schedule forms substituted in GN R.3397/2023 |
| `forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md` | Working transcriptions of all 14 active forms outside the GN R.3397/2023 set, with source/currency qualifications |
| `forms/FORM_21_CURRENT_2024.md` | Current First Schedule Form 21 as substituted by GN R.5560/2024 |
| `SOURCE_COVERAGE.md` | Rule and Schedule source-location index |
| `FORMALISATION_PROGRESS.md` | Authoritative completion ledger and known limitations |
| `forms/FORM_SOURCE_AUDIT.md` | Audit of Schedule form source availability, currency and gaps |
| `lean/` | Lean definitions, models, catalogues and theorems |
| `lakefile.lean` | Lake project and explicit compilation roots |
| `.github/workflows/lean.yml` | CI build and unfinished-proof guard |

The Lean project is divided into seven modules:

1. `SouthAfricanUniformRules` — foundational Rule 1 vocabulary.
2. `ProceduralFramework` — identifiers, actors, procedural states, source references and temporal infrastructure.
3. `RuleSpecificModels` — source-specific procedural requirements.
4. `CivilActionSequenceModels` — pleading and civil-action sequences.
5. `TrialAndRemedialModels` — trial, evidence, settlement and remedies.
6. `CriminalAndTariffModels` — criminal procedure, curatorship and tariffs.
7. `ScheduleFormCatalogue` — Schedule form and instrument identities.

## Build

Install the Lean toolchain declared in `lean-toolchain` and Lake, then run:

```sh
lake update
lake build
```

CI performs the same Lake build and rejects `sorry`, `admit` and unapproved axiom declarations in the Lean source.

## Current formalisation status

The latest targeted continuation corrects Rule 50's source-faithful address particulars and Rule 58's conditional stake-security, 25-kilometre claimant-service, discretionary default bar and defendant-issued stay rules, and refines Rule 57's qualified medical-evidence and patient-disclosure safeguards, formalises all eight Rule 55 Circuit Court process subrules, adds Rule 56's optional police-service and criminal-evidence cross-application distinctions, and adds Rule 53 current record-access and return-channel proofs, and links Rule 54's complete GN R.7531/2026 replacement to the 39-field Form 16B catalogue, requires separate DPP and conditional audiovisual-coordinator contact supplements where the Gazette form lacks labelled fields, and adds positive/negative witnesses for indictment actors/costs, service methods, original production, agreed electronic copies, sentence listing, venue-change discretion and contempt-fine execution. The Rule 54 seven-module Lean build passed in [#52521999357](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521999357); exact provenance, legal-source consistency and Pages/browser checks passed in [#52522085596](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522085596). The Rule 53 channel-proof increment passed Lean in [#52522409027](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522409027). Rule 55's all-subrule model passed Lean in [#52523140748](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523140748), with exact provenance and Pages/browser checks in [#52523413110](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523413110). The current provenance inventory is 3,204 declarations. Exact declaration provenance, legal-source consistency, Pages and browser checks passed in [#52526640112](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52526640112). Rule 54 remains Partial pending full Gazette page-by-page source proof, remaining service/return edge cases, Rules Board interpretation of the form mismatch and independent review. The indictment workflow now has a named completeness theorem and negative witnesses for missing trial notice, particulars, sheriff delivery and per-accused copies. Rule 54(10) now separates a valid application from the court's discretionary order; The integrated seven-module Lean build passed #52529452309, with exact provenance/source-consistency/Pages/browser checks passed #52529684965. These are targeted models, not a declaration that the 91 Rule identifiers are semantically complete.

The model currently catalogs 91 rule identifiers: 71 base Rules and 20 lettered Rules. The 4 July 2025 base contains 89; Rules 1A and 1B were inserted by GN R.6975/2025, effective 30 January 2026. Rule 1 has foundational coverage, 89 identifiers have partial source-derived models, and Rule 9 is represented as repealed with its source-stated effective date. The historical Schedule catalogue contains 35 First Schedule and 10 Second Schedule entries; the current 2026 overlay inserts Form 16B after Form 16A, bringing the First Schedule to 36 entries. The Lean catalogue now proves transcription-identifier coverage and uniqueness for all 38 active Schedule forms (29 First Schedule forms including Form 16B, and 9 Second Schedule forms); this does not prove their legal currency or field-level completeness. Rule 68 and Rule 70 include separately versioned tariff overlays effective 28 November 2025. The three previously identified tariff ellipses are source-classified: Rule 68 items 5(d)(xi) and 10 are blank in both GN R.858/2020 and GN R.6753/2025; Rule 70 Section D4 was expressly deleted by GN R.1157/2020. The Lean model records these states without inferring amounts.

Rule 45 Lean and Pages/browser checks passed in [#50526097324](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526097324) and [#50526177927](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526177927). The Rule 46 seven-module Lean build and Pages/provenance/browser checks passed in [#50527002802](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527002802) and [#50527699400](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699400). Rule 47's seven-module Lean build and unfinished-proof/axiom guard passed in [#50528151712](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528151712). Rule 48's final seven-module Lean build and unfinished-proof/axiom guard passed in [#50531817075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50531817075); Pages legal-source consistency, exact 3,017-declaration provenance and Chromium desktop/mobile validation passed in [#50532041138](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50532041138).  public Rule 46 guide deployment and deployed Chromium verification passed in [#50527699363](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699363). The checker verifies declaration names, kinds and counts against the provenance register. Rule 48's taxation-review reconciliation, including GN R.849/2000, court-day computation, recipient safeguards and case-law review leads, is recorded in `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md`. Rule 45 and Rule 46 GN R.5560/2024 crosswalks are recorded in `docs/GN_R5560_2024_RULE45_RECONCILIATION.md` and `docs/GN_R5560_2024_RULE46_RECONCILIATION.md`; Rule 47's semantic correction is recorded in `docs/RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md`. The public guide now includes a dedicated Rule 46 section. Compilation verifies the encoded model, not legal completeness.

Coverage is **partial**, not exhaustive. The outstanding work and exact dispositions are tracked in [FORMALISATION_PROGRESS.md](FORMALISATION_PROGRESS.md) and the item-by-item [completion-boundary evidence ledger](docs/OUTSTANDING_COMPLETION_BOUNDARY.md). These include unmodelled subrules and exceptions, incomplete rule-by-rule mapping of the 123-instrument historical chronology (107 source-annotation mappings, ten older tariff Rule-level mappings and five later Gazette overlays are indexed), division-specific recess and practice-direction calendars beyond the published 2021–2036 national schedule and Easter recess windows, one-off public holiday declarations outside the seventeen verified dates in the 1999–2026 catalogue, the three express Gazette tariff ellipses (confirmed in GN R.6753 itself and deliberately left unmodelled), predicate-level source traceability, semantic/negative-test audits, ontology/source/code consistency checks, and independent South African procedural-law review. All 37 forms in the two Schedule transcription sets have working transcriptions (23 from GN R.3397/2023 and 14 additional forms); Form 16B is separately transcribed from GN R.7531/2026; independent visual proofreading and field-level modelling remain outstanding. Current Gazette-derived working transcriptions for Forms 2 and 2(A) (GN R.3/2016) and Form 17 (GN R.1318/2018) supersede the legacy Department-portal copies; Form D's body is verified against the Department-hosted original Rules PDF. Form 25 has now been checked against the primary GN R.518/2009 Gazette scan (GG 32208, pp. 64–65); the transcription was corrected so both the form and acknowledgement refer to section 309C(9). Form 21 has been reconciled to GN R.5560/2024. The [form-source audit](forms/FORM_SOURCE_AUDIT.md), [23-form Gazette page index](forms/GN_R3397_2023_FORM_SOURCE_INDEX.md), [23-form Gazette transcription](forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md), [additional 14-form transcription](forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md), [current Forms 2, 2(A) and 17](forms/FORM_2_2A_17_CURRENT.md) and [current Form 21 transcription](forms/FORM_21_CURRENT_2024.md) explain the provenance and qualifications; no transcription should be treated as a certified facsimile without source-page proofreading.

## Source and legal-use limitations

- The supplied PDF and its text conversion are the base inputs; later primary Gazette notices control where they amend or substitute the base text. Consult the Gazette PDF where extraction has lost visual layout.
- A source omission or ellipsis is classified against the controlling Gazette and amendment history. Blank tariff positions and expressly deleted items are recorded as such; no missing legal text or tariff amount is inferred.
- The model combines the supplied 4 July 2025 base consolidation with selected 2025–2026 Gazette overlays; it is not a complete consolidated statement of the Rules currently in force.
- The integrated Rule 13 and expanded Rule 14 Lean models passed in [Lean CI #50506814375](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506814375); the refreshed declaration provenance and Pages checks passed in [#50506839049](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506839049). The repository is a research and formal-methods resource, not legal advice, a court-approved rules engine or a substitute for checking current primary legal sources and obtaining qualified legal advice.

Contributions should identify the precise Rule and subrule, cite the supplied source location, preserve mandatory/optional/discretionary distinctions, and include meaningful Lean propositions. Do not mark a provision complete merely because it has a catalogue entry or compiles.

**Current formalisation inventory:** 3,204 Lean declarations across the seven formalisation modules. This measures encoded declarations, not certified legal completeness. The semantic register, master matrix and provenance inventory identify each Rule's current status and remaining work.


The Rules 20–25 models were extended with declaration receipt, further-particulars cost review, reconvention postponement/judgment, no-pleading-over, additional-title and joinder-of-issue consequences. These are partial formal models, not a completeness certification.


Rules 26–30 now also encode the seasonal pleading-time exclusion, discretionary extension/condonation/revival powers, amendment-cost liability and discretionary irregular-step remedies. These remain partial models pending integration and adversarial tests.

Rule 45's current source reconciliation is recorded in [`docs/GN_R5560_2024_RULE45_RECONCILIATION.md`](docs/GN_R5560_2024_RULE45_RECONCILIATION.md). It uses the Department of Justice Gazette PDF and checked the English amendment pages 19–22. Rule 45 Lean and Pages/browser checks passed in [Lean CI #50526097324](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526097324) and [Pages CI #50526177927](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526177927). The model includes separate 15-day/10-day sheriff notices and the CPA-compliant electronic-auction sale-notice condition. The public guide update passed Pages/browser checks in [#50526440923](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440923), and deployment plus deployed Chromium verification passed in [#50526440906](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440906). The implementation remains Partial pending unchanged-text, cross-rule and case-law review.
