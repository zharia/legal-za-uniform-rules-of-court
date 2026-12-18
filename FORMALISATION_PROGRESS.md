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

The executable model is split across `lean/SouthAfricanUniformRules.lean`, `lean/ProceduralFramework.lean`, `lean/RuleSpecificModels.lean` and `lean/CivilActionSequenceModels.lean` and `lean/TrialAndRemedialModels.lean`.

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
- [x] Rule 3A has a partial six-week notice and supporting-material model; remaining subrules are outstanding.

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

### Additional source-specific formal models

- [x] Rule 3A: six-week advance notice and supporting affidavit/document predicates.
- [x] Rule 7: authority-to-act challenge routes and the late-challenge leave/good-cause/pre-judgment conditions.
- [x] Rule 10: plaintiff joinder predicates, including common substantial questions of law or fact.
- [x] Rule 15: proceedings do not terminate solely because of death, marriage or another change of party status.
- [x] Rule 8: added selected provisional-sentence summons, defence and principal-case entry conditions.\n- [x] Rules 11–14: added selected consolidation, intervention, third-party notice and partnership/firm/association procedure models.\n- [x] Rules 16 and 16A: added selected attorney representation/withdrawal and amicus curiae notice/admission gates.\n- [x] Rules 17–18: selected combined-summons response timing and material-facts/numbered-paragraph pleading constraints.\n- [x] Rules 19–29: added source-specific partial models for notice to defend (including the stated recess exclusion and State-defendant extension), declarations, further particulars, pleas/deemed admissions, exceptions, reconvention, replication, barring, Rule 27 relief, amendments, closure of pleadings and trial set-down. These models do not yet cover every subrule or exception.\n- [x] Rules 31–32: added selected models for non-liquidated default judgment/rescission and the enumerated summary-judgment claim classes.\n- [x] Rules 33–34A: added partial models for agreed special cases/separate issues, settlement offers and tenders, acceptance/default enforcement, without-prejudice protection, and interim-payment thresholds/discretion.\n- [x] Rules 37B and 38A: added selected administrative-archiving triggers/extensions and referee-referral consent/particulars.\n- [x] Rules 42–44: added selected rescission/variation grounds, Rule 43 application/reply gates and the personal-service default for divorce/nullity process.\n- [x] Rule 36: added partial medical-examination notice and expert-evidence notice models.\n- [x] Rule 39: added selected trial non-appearance and proof/burden gates.\n- [x] Rule 41: added withdrawal and written-settlement enforcement gates.\n- [x] Rule 50: added selected civil-appeal prosecution and hearing-date timing constraints.\n- [x] Rule 10A: added the mandatory joinder and notice requirements for law and Rules Board validity challenges.\n- [x] Rule 45: added selected writ, movable attachment, inventory and sale requirements.\n- [x] Rules 49, 49A, 51 and 52: added selected High Court civil appeal deadlines, criminal full-court and magistrates’ appeal requirements, and Supreme Court of Appeal record requirements.\n- [x] Rule 58: added selected interpleader notice, minimum claim periods and applicant affidavit requirements.\n- [x] Rule 53: added selected review notice, supporting-affidavit and record-dispatch/availability constraints.\n- [x] Rules 45A and 47: added selected order-suspension and security-for-costs demand/application gates.\n- [x] Rules 59–66: added selected sworn-translator admission, certified/alternative translation, interpretation, hearing-bundle, foreign-document authentication, document-destruction, commissioner-enrolment and writ-duration models.\n- [x] Rule 67: encoded the two extant court-fee entries in cents, exactly as stated in the supplied consolidation.\n- [x] Rule 67A: added selected costs-scale default and taxation predicates.\n- [x] Rule 38: added selected subpoena, document-production, affidavit-evidence and audiovisual-link predicates.\n- [x] Rule 40: added the source-stated indigent-litigant eligibility and supporting-document gates.\n- [x] Rule 37A: added selected judicial-case-management designation, trial-readiness certification, conference-preparation and judicial-separation gates.\n- [x] Rules 47A and 64A: added the legal-aid security exemption and 30-year criminal-record archival-transfer requirements.\n- [x] Rule 71: represented repeal subject to the appended Schedule preservation exception.
- [x] Rules 26–27: five-day bar notice, default condition, extension and good-cause condonation model.
- [x] Rules 30/30A: irregular-step challenge windows and ten-day non-compliance notice.
- [x] Rule 35: discovery demand and twenty-day discovery-on-oath period.
- [x] Rule 37: selected discovery, pre-trial conference and minutes timing requirements.
- [x] Rule 41A: mediation notice, without-prejudice/non-filing properties and leave after trial/opposed hearing has commenced.
- [x] Rules 46/46A: ordinary immovable execution gate and residential-property court-consideration predicates.
- [x] Rule 48: taxation-review time sequence represented as a typed timetable.
- [x] Added a complete identifier catalogue for the 71 base rules and lettered rules, with conservative coverage statuses.
- [x] Added typed cross-cutting models for normative modality, actors, procedural artefacts, procedural stages, source-backed transitions, deadline conventions, source version and Schedule-qualified form identities.
- [x] Added a source-line coverage index for operative rule headings and all First/Second Schedule form identifiers.

### Build and proof quality

- [x] Removed two vacuous reflexivity theorems from the initial core and replaced them with a meaningful action/application constructor-disjointness theorem.
- [x] CI failure diagnosed: `lean-action` auto-configuration required a Lake manifest that the repository did not contain.
- [x] CI workflow changed to install the declared toolchain, run `lake update`, then run `lake build`.
- [x] Diagnosed that earlier green CI runs were false assurance: Lake reported `Nothing to build` because the package had no default target. The workflow exit code alone did not prove compilation.
- [x] Declared the Lean library with `@[default_target]` and explicitly listed all module roots, including the civil-action sequence and trial/remedial models.\n- [ ] Verify the expanded four-module build in GitHub Actions; earlier successful CI applies only to the three-module state.

## 3. Outstanding formalisation work

The source contains Rules 1–71 and two Schedules. The Lean project now has a source-linked rule catalogue, procedural formalisation infrastructure and selected rule-specific models. The operative subrules of most rules remain unformalised; the catalogue does not count as semantic coverage. The following work remains; an ontology entry or a heading catalogue does not count as a formal proof.

### A. Finish the rules already touched

- [ ] Rule 2: model court-term calendars, recess boundaries and Judge President directions without reducing discretionary powers to deterministic legal outcomes.
- [ ] Rule 3: complete boundary behaviour and exceptional registrar acceptance under registrar/judicial direction.
- [ ] Rule 3A: service on the relevant professional body, supplementary filings, admission oath/affirmation and remaining subrules.
- [ ] Rule 4: remaining domestic service alternatives, foreign service channels, translations, registrar transmission, proof/certificates, state service and the remaining subrules.
- [ ] Rule 4A: address changes, statutory electronic-service conditions and separation of service from filing.
- [ ] Rule 5: non-instituting documents, requests made at hearings, court-selected service directions and time-to-defend directions.
- [ ] Rule 6: complete ex parte opposition mechanics; ordinary notice of motion; respondent notice; answering/replying affidavits; allocation/set-down sequence; urgent applications; oral evidence/referral; further affidavits; current amendments and exceptions.

### B. Rules 7–29 — authority, parties, actions and pleadings

- [ ] Rule 7: remaining power-of-attorney filing/signature/exemption requirements and appeal-specific authority.
- [ ] Rules 8–9 provisional sentence and related procedure.
- [ ] Rules 10–16A: complete remaining joinder exceptions, third-party pleading stages, partnership/association variants, party substitution, representation and amicus-curiae procedure. Selected models now exist for Rule 10A, Rules 11–14, 15, 16 and 16A; Rules 10 and 15 models are partial.
- [ ] Rules 17–24: complete summons fields, notice-to-defend address and service variants, pleading signature/content variants, declarations, further particulars, pleas, exceptions and reconvention. Selected models now exist across Rules 17–24.
- [ ] Rules 25–29: complete subsequent pleading alternatives, full bar/condonation pathways, amendment objections/leave, closure grounds and trial set-down variants. Each of these Rules now has at least a partial predicate.
- [ ] Preserve each rule's exact preconditions, actor, procedural artefact, time unit, exception, court discretion and legal effect.

### C. Rules 30–47A — compliance, judgment, evidence, trial and execution

- [ ] Rules 30–30A: full remedial powers, further steps, application outcomes and all non-compliance variants (selected notice and time gates only).
- [ ] Rules 31–34A confession/default/summary judgment, special cases, settlement offers and interim payments.
- [ ] Rules 35–38A: complete discovery/inspection exceptions, expert evidence, judicial case management, subpoena/evidence procurement and referee procedures. Selected predicates now exist across Rules 35, 36, 37, 37A, 37B, 38 and 38A.
- [ ] Rules 39–41A: complete trial sequence, indigent assistance remedies, withdrawal/settlement/discontinuance/postponement/abandonment and mediation suspension, completion and confidentiality. Selected models exist for Rules 39–41 and 41A.
- [ ] Rules 42–44 variation/rescission, interim matrimonial relief, divorce and annulment.
- [ ] Rules 45–47A: complete execution writ, attachment, sale, distribution, immovable-property and residential safeguards, suspension and security procedures. Selected models exist for Rules 45, 45A, 46, 46A, 47 and 47A.

### D. Rules 48–71 — appeals, criminal procedure, administration and costs

- [ ] Rules 48–53: formalise taxation-review triggers and complete civil/criminal appeal and review procedures. Selected models exist for Rules 49, 49A, 50, 51, 52 and 53; Rule 48 remains catalogue-only.
- [ ] Rules 54–56 criminal proceedings in the divisions and circuit court.
- [ ] Rules 57–57A curatorship and persons under disability. Rule 58 has a partial interpleader model.
- [ ] Rules 59–61 translation and interpretation.
- [ ] Rules 62–66 filing, court records, authentication, destruction, commissioners and duration of writs.
- [ ] Rules 68–70 sheriff/intermediary fees and legal-practitioner tariffs (Rule 67 contains only a partial model).
- [ ] Rule 71: complete repeal exceptions and legal effect/version relationship (the basic scheduled-preservation distinction is modelled).

### E. Schedules and cross-cutting formal infrastructure

- [ ] Formalise the contents, field constraints and rule references of every First Schedule form (identities are catalogued).
- [ ] Formalise the contents, field constraints and rule references of every Second Schedule instrument (identities are catalogued).
- [ ] Extend source-location metadata from rule headings/forms to every definition, proposition and theorem (rule, subrule, paragraph, amendment annotation).
- [ ] Represent the source version and amendment effective dates so historical propositions cannot be confused with current consolidated text.
- [x] Add a typed calendar/deadline vocabulary distinguishing calendar days, court days, clear-day variants, hours, months, years and court-fixed periods.
- [ ] Complete date arithmetic, seasonal exclusions and trigger/expiry semantics.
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

**Current coverage assessment:** the catalogue contains 89 identifiers (71 base rules and 18 lettered rules). Of these, 87 have partial Lean models, Rule 1 has foundational coverage, Rule 9 has an incomplete source heading, and no rule identifiers remain catalogue-only. The source-coverage table and Lean status function are reconciled and checked by a count theorem. The five-module build passed GitHub Actions run [#50280719234](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50280719234) on commit `be3be297856e4f14317437ff23eb521b5e84d4f8`. CI also rejects `sorry`, `admit` and unapproved `axiom` declarations; a source audit found none in the five Lean modules. Full formalisation is not complete: most operative subrules across Rules 1–71 remain unmodelled, the Schedule contents are not formally represented, temporal arithmetic and amendment-effective-date semantics are incomplete, and independent legal review has not occurred. The outstanding work above is substantive, not merely polish.
