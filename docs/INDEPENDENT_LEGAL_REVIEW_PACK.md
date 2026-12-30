# Independent South African procedural-law review pack

**Project:** South African High Court Uniform Rules formalisation  
**Current source cut-off:** 30 December 2026 — restricted to the repository's directly documented Uniform Rules source corpus  
**Repository:** https://github.com/zharia/legal-za-uniform-rules-of-court

## Purpose and independence

This pack is intended for a South African legal practitioner with substantial High Court civil-procedure experience, or a suitably qualified academic/judicial reviewer. The reviewer must be independent of the implementation and must not treat successful Lean compilation as proof of legal correctness.

No reviewer has been engaged and no legal sign-off is implied by this document.

## Review scope

1. **Source currency:** reconcile the supplied 4 July 2025 consolidation and only those later Gazette overlays/instruments already included directly in the repository's Uniform Rules source documentation. Confirm commencement and supersession only where that corpus establishes them; otherwise record a source gap.
2. **Rule semantics:** review all 91 Rule identifiers, with particular attention to the 89 entries still classified partial; check every subrule, proviso, exception, discretion, actor, precondition, deadline and consequence.
3. **Amendment history:** review all 123 chronology entries and the Rule-level impact map against the instruments already included directly in the permitted source documentation. Do not retrieve or introduce additional Gazette copies; mark missing primary text, page proof, commencement or affected-subrule evidence as unresolved.
4. **Tariffs:** confirm the GN R.6753/2025 tariff transcriptions, the three Gazette ellipses, the Rule 70 historical uplift sequence and the decision not to invent missing text.
5. **Forms:** review the 38 active Schedule-form records only against form/source materials already included directly in the permitted source documentation; missing forms or unproved fields remain unresolved.
6. **Local directions:** do not use local Division directives, judgments or practice material as sources for the meaning of national Uniform Rules. Any separate local-operations review must remain outside this Rule-by-Rule legal formalisation and must not supply premises or validation evidence.
7. **Formal model:** inspect each Lean predicate and theorem for semantic soundness, false implications, missing alternatives, vacuous proofs and unsound assumptions.
8. **Ontology and provenance:** confirm the ontology, source register, code models, website explanations and tests remain mutually consistent.
9. **Public guide:** check the guide for legal accuracy, scope boundaries, misleading simplification and adequate links to controlling Rules/forms.

## Materials to review

- Uniform-Rules-of-Court.md
- SOURCE_COVERAGE.md
- AMENDMENT_REGISTER.md
- docs/AMENDMENT_CHRONOLOGY.md
- docs/AMENDMENT_IMPACT_MAP.md
- docs/RULE_SUBRULE_INVENTORY.md
- docs/OUTSTANDING_COMPLETION_BOUNDARY.md
- docs/LOCAL_DIVISION_DIRECTIVES.md
- docs/LOCAL_DIRECTIVE_NORTH_WEST_2026.md
- forms/FORM_SOURCE_AUDIT.md
- all files in forms/
- all files in lean/
- ONTOLOGY.md
- index.html and the deployed public guide

## Required review method

For every finding, record:
- finding ID;
- exact file, Rule/subrule/form and source location;
- controlling source instrument and page/paragraph;
- category: legal error, source error, omission, ambiguous interpretation, model defect, test defect, presentation defect;
- severity and practical effect;
- proposed correction;
- reviewer rationale;
- whether the correction was accepted, rejected or deferred, with reasons;
- retest/verification evidence after correction.

**Mandatory source restriction:** the reviewer may use only the source materials already included directly in the repository's Uniform Rules source documentation, as catalogued in `docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md`. The reviewer must not introduce case law, judgments, commentary, external legislation, secondary consolidations, web-search results, local directives or any other outside material as authority, premises or validation evidence. A source discovered during review is not admissible merely because it is relevant. Distinguish operative Rule text, directly documented source instruments, model interpretation and implementation assumptions. Where the permitted corpus is unavailable, incomplete or ambiguous, preserve the gap rather than infer a legal rule.

## Deliverables and closure test

The review is complete only when the reviewer supplies:
1. a signed report identifying qualifications and independence;
2. a provision-by-provision findings register covering all 91 Rule identifiers;
3. a separate amendment and Schedule-form review;
4. a list of every model predicate/theorem reviewed, including findings on assumptions and vacuity;
5. a final list of accepted/rejected/deferred findings;
6. a dated statement of the legal source cut-off and unresolved law-text gaps.

The project maintainer must then update the code, source register, ontology, website and this boundary ledger; run the full Lean and Pages CI suites; and record the final release hash. No reviewer report is to be represented as a court endorsement or formal legal opinion unless it expressly is one.

## Reviewer declaration

- Reviewer name and professional capacity:
- Relevant High Court procedure experience:
- Independence/conflicts declaration:
- Materials and source cut-off reviewed:
- Review commencement/completion dates:
- Report URL or repository path:
- Signature/date:
