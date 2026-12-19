# Lean formalisation — South African Uniform Rules of Court

This project formalises source-derived procedural concepts from
[`Uniform-Rules-of-Court.md`](../Uniform-Rules-of-Court.md).

## Modules

- [`SouthAfricanUniformRules.lean`](SouthAfricanUniformRules.lean) — Rule 1
  vocabulary and foundational definitions/propositions; selected Rules 2–6.
- [`ProceduralFramework.lean`](ProceduralFramework.lean) — complete 2026 numbered
  rule identifier catalogue (including Rules 1A and 1B), coverage states, normative modalities, actors,
  procedural artefacts/stages, source-backed transitions, deadline vocabulary,
  source-version provenance and Schedule-qualified form identities.
- [`RuleSpecificModels.lean`](RuleSpecificModels.lean) — selected operative
  predicates from Rules 2, 3A, 7–18, 26–27, 30/30A, 35, 37, 41A, 46/46A and 48.
  Rule 2 models the 2019 substituted text (all five subrules) while leaving
  Rule 1 court-day calculation and the pre-2019 amendment chain explicit.
- [`CivilActionSequenceModels.lean`](CivilActionSequenceModels.lean) — selected
  pleadings, default, amendment, closure and summary-judgment procedures in
  Rules 19–29 and 31–32.
- [`TrialAndRemedialModels.lean`](TrialAndRemedialModels.lean) — selected
  trial, evidence, settlement, review, execution, appeal, interpleader and
  costs provisions across Rules 33–53 and 58–67A.
- [`CriminalAndTariffModels.lean`](CriminalAndTariffModels.lean) — selected
  criminal process, curatorship and tariff provisions in Rules 54–57A and
  68–70.
- [`LocalDivisionDirectiveModels.lean`](LocalDivisionDirectiveModels.lean) — selected North West Division Practice Directives Amendment 1 of 2026 requirements for urgency, trial-date allocation, mandatory mediation, judicial case management and e-justice filing.
- [`ScheduleFormCatalogue.lean`](ScheduleFormCatalogue.lean) — Schedule
  form/instrument titles, express repeal states, Department portal currency audit,
  Form 16B field catalogue and source-backed transcription-availability records.
  Transcription availability is not the same as legal currency or a complete schema. The combined catalogue proves that all 38 active Schedule identifiers appear exactly once. The 14 identifiers outside GN R.3397/2023 are not labelled as “unsourced”; they have separate Gazette/official/secondary source qualifications. The 19 Department portal PDFs are classified as 14 superseded by GN R.3397/2023, three superseded by earlier Gazette instruments, one repealed, and one current Gazette-backed Form 21.

The module coverage is intentionally conservative. A catalogue entry is not a
formalisation of its operative subrules. See
[`FORMALISATION_PROGRESS.md`](../FORMALISATION_PROGRESS.md) for the completed
work, limitations and outstanding rule-by-rule tasks, and
[`SOURCE_COVERAGE.md`](../SOURCE_COVERAGE.md) for source-line traceability.

## Build

Requires the Lean 4 toolchain specified in the repository's `lean-toolchain`.

```sh
lake update
lake build
```

The root Lake configuration explicitly sets the default target and all seven
Lean module roots. The CI build therefore compiles the formalisation modules;
it does not merely resolve the package.

## Source authority

The supplied consolidation states that it is updated to 4 July 2025 and was
last reviewed for updates on 30 May 2025. The Lean model represents that
supplied source version; it does not silently incorporate later amendments,
external statutes or case law.

A successful build verifies Lean elaboration only. It does not, by itself,
establish legal correctness or completeness.
