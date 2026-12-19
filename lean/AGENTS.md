# Lean formalisation instructions

Applies to all files under `lean/`, in addition to the repository-root `AGENTS.md`.

- Read the relevant Rule's controlling text and the current semantic register before adding or changing a model.
- Preserve the distinction between source-derived legal predicates and generic framework/infrastructure declarations. Label framework declarations as such in provenance.
- Give each legal predicate a precise source pointer: Rule/subrule/paragraph, instrument/version and source location. Do not use a broad Rule citation where a narrower clause is available.
- Encode mandatory, permissive and discretionary language distinctly. Represent exceptions, provisos, alternative routes, conditions, actors, recipients and consequences explicitly.
- Do not infer a proposition from silence, a blank tariff entry or an extraction gap. Preserve repeal, deletion and historical status explicitly.
- Avoid vacuous theorems, circular definitions, over-strong assumptions and hidden axioms. A proof must establish the intended legal/model property, not merely restate its assumptions.
- Add positive and negative witnesses and boundary/date regressions for each testable condition. Include leap years, weekends, court days, recesses, service modes and local scope where relevant.
- Update `docs/LEAN_MODEL_PROVENANCE.md`, the Rule semantic register and progress/boundary ledgers in the same batch.
- Before editing, identify the applicable Rule milestone (M1–M4/M8) or independent audit task (A3) in `docs/COMPLETION_MILESTONE_PLAN.md`; work only when its predecessor gate is satisfied and update the Rule object row in `docs/MASTER_COMPLETION_MATRIX.md`.
- Run the Lean build and applicable unfinished-proof/axiom/provenance checks. Record the exact successful run/commit; a build does not certify legal correctness or completeness.
- Do not promote the Rule's status from Partial solely because a model compiles or has positive witnesses; the clause-level source, exception/discretion, negative/boundary and cross-reference closure conditions remain mandatory.
