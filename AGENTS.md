# Repository instructions

These instructions apply to the entire repository. More specific `AGENTS.md` files add requirements for their subtrees; they do not cancel these rules.

## Operating model

- Work directly on `main`. Do not create branches, pull requests or parallel workstreams unless explicitly requested by the repository owner.
- Inspect the live repository and relevant registers before editing. Do not assume prior summaries are current.
- Make focused, coherent changes. Avoid unrelated refactors, duplicate inventories and speculative abstractions.
- Commit substantive changes with clear messages. Update the applicable task/evidence registers in the same batch.
- Do not provide play-by-play status narration. Report durable outcomes, exact commit(s), validation and remaining blockers when the batch is complete.

## Source-of-truth hierarchy

- Primary legislation, promulgated Gazette notices, official court directives and official court/department publications are controlling sources within their legal scope.
- Secondary consolidations, indexes, commentary and search results are discovery aids. Label them and never represent them as primary-source proof.
- Distinguish notice/publication date, commencement/effective date, transitional operation and supersession. Preserve historical text as a versioned record.
- Cite exact Rule/subrule/paragraph, instrument, Gazette, page and source location. Inspect original page images when layout, tables, footnotes, handwriting or extraction quality may alter meaning.
- Do not invent missing text, fees, dates, local practice or legal effects. Record unavailable sources and unresolved interpretation as explicit blockers.

## User-imposed source boundary for Rule formalisation

For Rule-by-Rule legal formalisation and source proofing, use only sources already included directly in `Uniform-Rules-of-Court.md` or the repository's existing source documentation for the Uniform Rules (including its expressly recorded source documents and amendment overlays). Do not introduce case law, commentary, external legislation, web-search results or other material as supporting authority unless that source is already included in that source documentation. A Rule's express cross-reference may be represented as a cross-reference, but the contents of an external instrument must not be imported as a premise unless the instrument is directly included in the permitted source documentation. If the permitted corpus does not settle a point, record it as unresolved and continue with unrelated Rules.

Maintain `docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md` as the source-disposition ledger. Local Division directives, court judgments and practice materials are not sources for the meaning of national Uniform Rules unless they are expressly included in the permitted Uniform Rules source documentation. Any existing non-admitted material must be quarantined, not cited as support or used to close a Rule.

## Formalisation discipline

- Distinguish obligation, permission, discretion, condition, exception, proviso, presumption, deeming rule, remedy and sanction.
- Model actors, recipients, triggers, deadlines, consequences and cross-references explicitly where the source supports them.
- Every legal predicate must have traceable source provenance or be clearly labelled as framework/infrastructure.
- Add meaningful positive, negative and boundary tests for testable requirements; test exceptions and alternative routes, not merely the happy path.
- Lean proves properties of the encoded premises, not that the premises are legally correct or exhaustive. Never equate compilation, theorem count or declaration count with legal completeness.

## Milestones and task tracking

The authoritative delivery sequence is `docs/COMPLETION_MILESTONE_PLAN.md`: M0–M9 are the initial completion phase; A1–A8 are the independent audit of all pre-existing and newly completed work, and may begin only after the M9 candidate is frozen.

Keep these registers aligned:
- `FORMALISATION_PROGRESS.md`: chronological work log, current state, evidence and next work queue.
- `docs/OUTSTANDING_COMPLETION_BOUNDARY.md`: acceptance criteria, dispositions and blockers.
- Rule inventory and semantic register: structural and clause-level Rule coverage.
- Amendment register, chronology and impact map: instruments, dates and provision impacts.
- Form traceability/source audit: form identity, source, version and Rule links.
- Division/directive registers: local source, scope and currency.
- Lean provenance register: declaration-to-source/framework traceability.
- Human acceptance register: manual website and accessibility checks.

Use only these statuses: `Not started`, `In progress`, `Partial`, `Blocked` (state the reason), and `Complete`. Mark an item Complete only when its milestone exit gate is evidenced by committed artefacts and passing checks or recorded human/external review. Counts and file presence are not completion evidence.

## Task sequencing protocol

For every work item:
1. Identify its milestone in `docs/COMPLETION_MILESTONE_PLAN.md` before editing.
2. Read the relevant row(s) in `docs/MASTER_COMPLETION_MATRIX.md` and the specialist evidence register; treat the matrix as the object-level index, not as a substitute for source evidence.
3. Keep the golden path on executable legal formalisation. M0 is a minimum viable inventory/baseline, not a prerequisite to exhaustive Gazette fact-checking. Once the relevant working text and material uncertainty are identified, proceed with M1–M4 modelling; a source gap blocks only the affected predicate/version, not unrelated formalisation. Continue bounded M0 source-gap work alongside modelling. Do not begin A1–A8 until M9's candidate SHA is frozen.
4. Keep one canonical status per item in the milestone plan/matrix; put chronology in `FORMALISATION_PROGRESS.md` and acceptance dispositions in `docs/OUTSTANDING_COMPLETION_BOUNDARY.md`.
5. A blocked item must name the missing source, reviewer, decision or test. Record a concrete next action; do not hide blockers in prose or silently downgrade scope. Prefer an explicit assumption/variant and a bounded follow-up over allowing an isolated historical-source gap to stall the formalisation programme.
6. When evidence changes, update the object row, specialist register and both tracking ledgers in the same batch. Preserve the prior state where an audit trail matters.

The current M0 specialist registers include `docs/HIGH_COURT_SEAT_REGISTER.md`, `docs/CIRCUIT_COURT_REGISTER.md` and `docs/OLDER_TARIFF_SOURCE_RECONCILIATION.md`. They distinguish seat identity from circuit-district status and historical instrument identity/date from proof of the instrument's operative impact.

## Mandatory multi-Rule execution protocol

The repository owner has expressly rejected one-Rule-at-a-time execution. This is a binding execution constraint, not a stylistic preference.

- **Never make one Rule the unit of work, the unit of a response, or the stopping point.** Do not formalise one Rule, report it, and wait for another instruction before proceeding.
- Work in **integrated multi-Rule batches**. Select a coherent range or shared procedural mechanism and advance several affected Rules together (for example, a connected pleading/deadline sequence, joinder/party procedure, trial evidence, remedies, or costs). Where the source and model permit, cover multiple Rules in the same implementation and validation cycle.
- Continue into the next coherent batch after completing a batch. Do not stop merely because one Rule or one small patch is complete. Do not ask the owner to say “continue” when the standing instruction is to continue the project.
- Keep the golden path on substantive Lean implementation and tests. An audit, inventory, README edit, progress entry, or declaration-count update is supporting work; none may be substituted for the implementation batch.
- Each batch must change executable models and/or meaningful tests across multiple Rules, unless a specifically identified technical dependency genuinely prevents it. If such a dependency exists, record the exact blocker and continue with other unblocked Rules in the same batch.
- Validate the integrated batch, repair failures, and rerun against the resulting main commit. Do not report a failed intermediate run as success. Do not claim the whole project is complete because a batch builds.
- Preserve the user-imposed source boundary above. Do not use sources outside the material already included directly in Uniform-Rules-of-Court.md or the repository's existing Uniform Rules source documentation.
- Update the chronological progress log and outstanding-boundary ledger with the actual multi-Rule work, exact commits, CI run and limitations. Keep all affected Rules Partial until their own evidence gates are met.

This protocol supersedes any workflow interpretation that would serialize the project into one-Rule increments or allow administrative documentation to displace implementation.

## Definition of done

Before closing a task:
1. Verify the controlling source and exact scope.
2. Update implementation, cross-references and affected versions.
3. Add/run relevant positive, negative, boundary and regression tests.
4. Run the checks appropriate to the changed area; inspect the exact run and commit.
5. Reconcile README, technical documentation, public guide and tracking registers.
6. Record evidence, limitations, blockers and the next actionable task.
7. Commit the complete batch to `main`.

Never claim success for a queued, running, stale or unrelated CI run. Automated checks cannot substitute for visual source proofreading, human accessibility testing or independent South African practitioner review. Release claims must not exceed the evidence.
