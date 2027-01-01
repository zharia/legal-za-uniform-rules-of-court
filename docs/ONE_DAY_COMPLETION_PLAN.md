# One-day completion plan

**Target:** deliver a coherent, evidence-backed completion candidate within the next 24 hours of execution. This replaces the former multi-month planning horizon. The work is to be completed in integrated batches, not one Rule or clause per cycle.

**Execution branch:** `main` only. Do not create a branch or pull request.  
**Source boundary:** the supplied Rules transcription and source materials already included directly in this repository's Uniform Rules source documentation are the only admissible sources for Rule predicates. Do not import external case law, commentary, legislation or web material. Record unavailable express cross-references as opaque dependencies.  
**Meaning of the target:** the one-day target is a repository completion candidate with explicit evidence and honest exceptions, not a claim that every legal source gap can be cured without source material or that independent practitioner review can be manufactured.

## 1. Definition of done

The project may be marked as a completion candidate only when all of the following are true:

1. **Canonical inventory:** every Rule identifier, active form, amendment instrument and Division/seat entry has one stable row and a truthful status. Historical/repealed provisions are not counted as active incomplete Rules. Resolve the current discrepancy between the eight stated principal milestones and the M0–M9 sequence; publish one canonical milestone taxonomy.
2. **Rule-to-source traceability:** every operative subrule, paragraph, item and proviso in the admitted transcription is mapped to the relevant Lean predicate(s), or explicitly marked as not modelled with a reason and disposition. Declaration counts are not acceptance evidence.
3. **Semantic fidelity:** each mapped provision records its actors, trigger, conditions, exceptions, time limits, discretion, legal consequence/remedy and relevant cross-Rule dependencies. Distinguish mandatory duties from permissions and discretionary powers.
4. **Temporal/version fidelity:** amendment records are linked to affected Rule/subrule/form, commencement, effective version and resulting text where the admitted corpus supports that determination. Unresolved Gazette or commencement evidence is explicitly source-blocked, never silently inferred.
5. **Adversarial coverage:** every material condition has positive and negative witnesses; deadlines have boundary tests; exceptions and discretionary outcomes have tests. Shared procedural paths are tested in integrated multi-Rule batches.
6. **Forms and schedules:** all 38 inventoried active forms are reconciled to the admitted source, linked to their governing provisions, and classified for field, conditionality, signature/authority, filing/service and version requirements. Do not invent a form field unsupported by the source.
7. **Cross-Rule integrity:** key procedural hand-offs, deadline dependencies, service/filing channels, remedies and costs interactions are checked for contradictions and unsupported strengthening.
8. **Executable assurance:** full Lean build passes; unfinished-proof/placeholder and prohibited-axiom guards pass; provenance and source-consistency checks pass; relevant regression suites pass.
9. **Public documentation:** README, progress checkpoint, semantic register, source coverage and milestone ledger agree. The website builds and browser acceptance passes.
10. **Residual risk is explicit:** all unresolved source gaps, opaque dependencies, administrative coverage limits and work requiring an independent practitioner are listed with owners/next action. No blanket completion claim may conceal them.

## 2. One-day execution sequence

| Window | Integrated work package | Required output / exit condition |
|---|---|---|
| 0–2 hours | **A. Reconcile the baseline** | Reconcile the live Lean tree, provenance, Rule/subrule inventory, source register, forms and amendment register. Fix stale counts and the milestone-count inconsistency. Produce the canonical completion ledger and identify blockers by evidence, not declaration volume. |
| 2–5 hours | **B. Close source and temporal mapping in batches** | Batch-map every admitted source provision to the current model and amendment/version record. Resolve all questions answerable from the repository corpus. Mark only genuinely unavailable evidence as source-blocked, with exact instrument/provision and consequence. |
| 5–13 hours | **C. Complete Rule semantics in grouped tranches** | Work across the remaining Rule families in parallel thematic batches (commencement/service; parties/pleadings; evidence/discovery/trial; judgments/remedies; costs/fees; appeals/enforcement/e-Justice). Fill missing predicates, exception/discretion/remedy distinctions and adversarial fixtures. Do not stop after a single Rule. |
| 13–16 hours | **D. Forms and schedules** | Reconcile all active forms as one batch against the repository's admitted form sources. Record exact provision links, required/conditional fields and procedural use. Any missing primary image or source remains a named blocker rather than guessed content. |
| 16–19 hours | **E. Cross-Rule and ontology assurance** | Run grouped consistency checks over the procedural lifecycle, shared deadline/service machinery, order-to-remedy transitions and costs. Add counterexamples where a model is too strong, too weak or permits impossible combinations. |
| 19–22 hours | **F. Build, test and repair** | Run full Lean build, proof/axiom guards, provenance generation/checks, source consistency, website build and browser acceptance. Repair failures in batches and rerun affected plus full gates. |
| 22–24 hours | **G. Freeze candidate and report** | Reconcile all documentation and evidence links; freeze the candidate commit; publish a concise release-readiness report with passed gates, source-blocked exceptions and independent-review requirements. |

The windows are execution allocations, not permission to defer a whole work package. If a task is already satisfied by current evidence, verify it and move on. Parallelise independent Rule families and automated checks; do not duplicate work or re-open validated predicates without a concrete defect.

## 3. Work package rules

### A — Canonical completion ledger

Create/maintain one row per canonical Rule identifier and linked subrule, plus separate rows for forms, amendments and administrative Division/seat material. Each row must carry:

- stable object ID and source location;
- source/version and commencement status;
- Lean module/declaration references;
- semantic disposition;
- positive, negative and boundary test references;
- cross-Rule dependencies;
- status and blocker reason;
- evidence links and last validated commit/run.

Use the repository-wide canonical statuses from `AGENTS.md` consistently:

- `Not started`
- `In progress`
- `Partial`
- `Blocked` (with the exact missing source, reviewer, decision or test)

Use separate disposition fields for historical/repealed provisions and material outside national Rule scope; do not create competing status vocabularies. A Rule is not `Complete` merely because it compiles. Its operative source provisions must all have dispositions and the required tests, source/version traceability, cross-Rule assurance and independent review. `Source blocked` is reserved for a specific missing source fact that cannot be resolved from the admitted repository corpus; it must not be used to disguise unfinished modelling.

### B — Amendment and commencement reconciliation

For each of the 123 inventoried instruments, identify (where supported by admitted evidence): instrument identity/date; affected Rule and subrule; exact change; commencement/effective date; affected form/schedule; and the model/version that represents it. Group instruments by shared amendment batch and process the entire group. Preserve historical states where needed. Do not treat an instrument count as proof that its effects have been fully mapped.

### C — Rule semantics and testing

Use a common checklist across each Rule family: scope and actors; triggering event; mandatory/optional/discretionary character; preconditions; exceptions; deadlines and computation; service/filing; court/registrar/sheriff powers; consequences and remedies; costs; and links to other Rules. Add tests at the family level, including malformed and contradictory states. Keep discretion represented as discretion; do not turn a power into an obligation or an available remedy into an automatic order.

### D — Forms and Division material

Forms are legal/procedural instruments, not merely data schemas. Check their source, version, fields, execution/signature, authority, conditional use and governing Rule. Division/seat directives, calendars and local administrative material are tracked separately from the national Rules. They must not be used as premises for national predicates or allowed to block unrelated national Rule completion. Record their coverage honestly.

## 4. Prioritisation and stop conditions

Priority order:

1. Incorrect or unsupported legal predicates, including over-strong biconditionals and missing exceptions.
2. Operative source provisions with no model or no traceable disposition.
3. Commencement/version errors that change current legal operation.
4. Missing remedies, discretion, actor distinctions and deadline boundaries.
5. Cross-Rule contradictions and impossible/underspecified states.
6. Forms/schedules and evidence gaps.
7. Documentation, public-site and administrative coverage.

Stop adding new declarations when the underlying source mapping is unclear. Resolve the legal model first, then add the smallest adequate executable representation and tests. Avoid cosmetic refactoring and unrelated website changes during the deadline window.

A task is not a blocker if it can be completed from the existing repository corpus. A missing external instrument is not a licence to browse for substitute authority: record the precise gap and continue with all unaffected work.

## 5. Validation and release gates

The candidate must pass, in the same final commit lineage:

- complete Lean build;
- unfinished-proof, placeholder and prohibited-axiom checks;
- declaration/provenance regeneration and exact source-link validation;
- Rule/subrule inventory consistency;
- source-boundary enforcement;
- amendment/version and forms ledger consistency;
- regression suite, including positive, negative and deadline-boundary fixtures;
- website build and source/browser consistency;
- browser acceptance for the public interface.

Record the exact commit SHA and CI run URLs. A previous green run is historical evidence only; it does not validate later changes.

Independent South African practitioner review remains a distinct assurance layer. The one-day engineering target is to make that review tractable by presenting a frozen, navigable evidence pack and a finite exception list. Do not describe an unperformed independent review as passed.

## 6. Deliverables at the 24-hour mark

1. Canonical completion ledger with a status for every in-scope object.
2. Rule/subrule source-to-model crosswalk and linked Lean/test evidence.
3. Amendment/commencement impact matrix.
4. Forms/schedules reconciliation register.
5. Cross-Rule assurance and counterexample register.
6. Reproducible validation report with exact commit and CI evidence.
7. Release-readiness statement listing every remaining source-blocked or independent-review item.

## 7. Reporting protocol

Report progress by completed work package and evidence, not by declaration count. Each update must state: completed batch; files/declarations/tests changed; validation run and result; remaining blockers; next batch. If a batch fails, record the failure and its correction; do not describe the failed run as successful.

**Deadline instruction:** treat the next 24 hours as the completion window. No multi-month schedule is authorised. The objective is to complete all work that can be completed from the repository's admitted corpus, and to isolate only irreducible source or independent-review dependencies.