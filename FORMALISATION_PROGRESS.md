# Lean formalisation progress

**Status:** Active formalisation; initial executable core in place  
**Primary source:** `Uniform-Rules-of-Court.md`  
**Source version represented:** text states updated to 4 July 2025; last reviewed for updates 30 May 2025  
**Implementation:** Lean 4 / Lake, built from the repository root  
**Working branch:** `main` (no auxiliary branches)

This file is the authoritative work ledger for the formalisation. A topic is not marked complete merely because it appears in the ontology or has a descriptive note: completion requires a source-linked Lean model, meaningful propositions, and a successful CI build.

## 1. Completed repository groundwork

- [x] Converted the supplied 180-page source PDF into `Uniform-Rules-of-Court.md`, retaining rule numbering, amendment annotations and schedules.
- [x] Recorded the source's stated update/review dates and conversion limitations.
- [x] Created `ONTOLOGY.md`, distinguishing Rule 1 express definitions, rule-established concepts and derived relationships.
- [x] Established the root Lake project and Lean toolchain.
- [x] Added a GitHub Actions workflow for Lean compilation.
- [x] Added this progress ledger.

## 2. Formalisation completed to date

The executable model is `lean/SouthAfricanUniformRules.lean`.

### Rule 1 — foundational vocabulary

- [x] Distinct action and application proceeding constructors, with a proof that the constructors are disjoint.
- [x] Summons and combined summons; combined summons requires particulars of claim.
- [x] Court-day predicate excludes public holidays, Saturdays and Sundays.
- [x] Legal practitioner, advocate and attorney categories.
- [x] Procedural role vocabulary for parties, judicial officers, registrar, sheriff and related statutory inclusions.
- [x] Registrar includes assistant registrar.
- [x] Sheriff includes acting sheriff, deputy sheriff and designated process server.
- [x] Party representation is modelled without identifying representative and represented party.
- [x] “Deliver” is a conjunction: copies served on every party **and** original filed with registrar; omission of either limb defeats delivery.
- [x] Rule and Schedule identifiers; rule-backed values; court-day list counting and a count upper-bound theorem.

### Rules 2–3A — court administration

- [x] Rule 2 term/session boundary direction: commencement moves forward to a court day; conclusion moves backward.
- [x] Rule 2 recess arrangement captures suspension of ordinary business, judicial availability and directed duties.
- [x] Rule 3 registrar office hours and the narrower process/filing window are represented.
- [x] Rule 3A is identified as not yet operationally formalised (see outstanding work).

### Rules 4–5 — service and citation

- [x] Rule 4(1) service-method vocabulary.
- [x] Rule 4 service agent categories.
- [x] Service validity captures the ordinary service-hour window, Sunday restriction/authorisation and explanation of process contents.
- [x] Domestic service proof categories: sheriff return, server affidavit and signed receipt.
- [x] Rule 4A subsequent-document service channels and the restriction on filing originals by fax/email.
- [x] Rule 5 edictal-citation gate: leave required for initiating process served outside the Republic; application must state claim/jurisdiction and requested service method.

### Rule 6 — applications

- [x] Notice of motion and supporting affidavit requirements.
- [x] Ex parte application requirements, including filing before noon on the court day but one preceding hearing.
- [x] Opposed-application timetable minima represented as distinct source intervals (10, 15 and 10 days).

### Build and proof quality

- [x] Removed two vacuous reflexivity theorems from the initial core and replaced them with a meaningful action/application constructor-disjointness theorem.
- [x] CI failure diagnosed: `lean-action` auto-configuration required a Lake manifest that the repository did not contain.
- [x] CI workflow changed to install the declared toolchain, run `lake update`, then run `lake build`.
- [x] Successful end-to-end CI build of the expanded model: GitHub Actions run [#9](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50274668200), commit `014823ae295c346722a4cdcce8a34dde252600b0` (Lean toolchain installation, `lake update` and `lake build` all succeeded).

## 3. Outstanding formalisation work

The source contains Rules 1–71 and two Schedules. The present Lean file is a meaningful but partial formalisation. The following work remains; an ontology entry or a heading catalogue does not count as a formal proof.

### A. Finish the rules already touched

- [ ] Rule 2: model court-term calendars, recess boundaries and Judge President directions without reducing discretionary powers to deterministic legal outcomes.
- [ ] Rule 3: complete boundary behaviour and exceptional registrar acceptance under registrar/judicial direction.
- [ ] Rule 3A: six-week notice, supporting documents, service on the relevant professional body, supplementary filings and admission oath/affirmation.
- [ ] Rule 4: remaining domestic service alternatives, foreign service channels, translations, registrar transmission, proof/certificates, state service and the remaining subrules.
- [ ] Rule 4A: address changes, statutory electronic-service conditions and separation of service from filing.
- [ ] Rule 5: non-instituting documents, requests made at hearings, court-selected service directions and time-to-defend directions.
- [ ] Rule 6: complete ex parte opposition mechanics; ordinary notice of motion; respondent notice; answering/replying affidavits; allocation/set-down sequence; urgent applications; oral evidence/referral; further affidavits; current amendments and exceptions.

### B. Rules 7–29 — authority, parties, actions and pleadings

- [ ] Rule 7 power of attorney and authority to act.
- [ ] Rules 8–9 provisional sentence and related procedure.
- [ ] Rules 10–16A joinder, consolidation, intervention, third-party procedure, partnerships, changes of parties, representation and amicus curiae.
- [ ] Rules 17–24 summons, combined summons, service/notice to defend, pleadings, declarations, further particulars, pleas, exceptions and related pleading responses.
- [ ] Rules 25–29 subsequent pleadings, bars, extension/condonation, amendment, close of pleadings and trial set-down.
- [ ] Preserve each rule's exact preconditions, actor, procedural artefact, time unit, exception, court discretion and legal effect.

### C. Rules 30–47A — compliance, judgment, evidence, trial and execution

- [ ] Rules 30–30A irregular steps and non-compliance.
- [ ] Rules 31–34A confession/default/summary judgment, special cases, settlement offers and interim payments.
- [ ] Rules 35–38A discovery, inspection, production, examination, experts, pre-trial procedure, case management, evidence procurement and referees.
- [ ] Rules 39–41A trial, legal assistance, withdrawal, settlement, discontinuance, postponement, abandonment and mediation.
- [ ] Rules 42–44 variation/rescission, interim matrimonial relief, divorce and annulment.
- [ ] Rules 45–47A execution, residential immovable property safeguards, suspension and security for costs.

### D. Rules 48–71 — appeals, criminal procedure, administration and costs

- [ ] Rules 48–53 taxation review, civil/criminal appeals and review.
- [ ] Rules 54–56 criminal proceedings in the divisions and circuit court.
- [ ] Rules 57–58 curatorship, persons under disability and interpleader.
- [ ] Rules 59–61 translation and interpretation.
- [ ] Rules 62–66 filing, court records, authentication, destruction, commissioners and duration of writs.
- [ ] Rules 67–70 fees, costs, sheriff/intermediary fees and taxation.
- [ ] Rule 71 repeal and its legal effect/version relationship.

### E. Schedules and cross-cutting formal infrastructure

- [ ] Formalise every First Schedule form and its rule references.
- [ ] Formalise every Second Schedule instrument and its rule references.
- [ ] Create source-location metadata for every definition, proposition and theorem (rule, subrule, paragraph, amendment annotation).
- [ ] Represent the source version and amendment effective dates so historical propositions cannot be confused with current consolidated text.
- [ ] Build a typed calendar/deadline engine distinguishing calendar days, court days, excluded seasonal intervals, “clear days”, minimum notice periods and court-fixed periods.
- [ ] Model court discretion explicitly; do not encode “may” as “must” or infer a guaranteed outcome from a power.
- [ ] Add a proposition/test layer for consistency between the ontology, source text and Lean definitions.
- [ ] Add negative tests for omitted requirements and invalid procedural transitions.
- [ ] Review all proofs for vacuity, unintended classical assumptions, hidden axioms and over-strong interpretations.
- [ ] Add a rule coverage index mapping every numbered rule/subrule to its Lean declaration(s), or an explicit “not formalised” marker.

## 4. Formalisation discipline

1. **Source fidelity:** encode the supplied consolidation, not an assumed later version. Any later legal update must be a separately recorded source revision.
2. **No silent legal supplementation:** external statutes, case law and practice directions are outside the present source unless separately supplied and versioned.
3. **Modal precision:** distinguish mandatory language, permissions, discretions, prohibitions and conditions.
4. **Temporal precision:** do not treat every number of “days” as court days. The relevant rule controls the unit and exclusions.
5. **No vacuous theorem inflation:** reflexivity, restatement of a definition, or a theorem whose assumptions already contain its conclusion is not meaningful progress.
6. **Traceability:** every substantive proposition must identify its source rule and subrule in its documentation/comment.
7. **Honest coverage:** only a successful CI build validates compilation. It does not establish that the model is a complete statement of South African law or that every legal interpretation is correct.

## 5. Definition of completion

The source formalisation is complete only when:

- every operative rule and subrule in the supplied consolidation has either a source-linked Lean representation or a documented reason why it is not formalizable;
- every Schedule form/instrument is represented and cross-referenced;
- key preconditions, procedural transitions, time calculations, exceptions and legal effects have machine-checked propositions;
- source-version metadata and traceability are complete;
- the complete project builds in CI; and
- an independent legal/source review has checked the encoding against the supplied text.

**Current completion assessment:** groundwork and a foundational subset are complete, and the current Lean project builds successfully in CI. Full formalisation is not complete. The outstanding work above is substantive, not merely polish.
