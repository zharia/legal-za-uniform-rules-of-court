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
