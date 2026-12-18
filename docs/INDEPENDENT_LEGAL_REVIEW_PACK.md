# Independent South African procedural-law review pack

**Project:** South African High Court Uniform Rules formalisation  
**Current source cut-off:** 19 December 2026  
**Repository:** https://github.com/zharia/legal-za-uniform-rules-of-court

## Purpose and independence

This pack is intended for a South African legal practitioner with substantial High Court civil-procedure experience, or a suitably qualified academic/judicial reviewer. The reviewer must be independent of the implementation and must not treat successful Lean compilation as proof of legal correctness.

No reviewer has been engaged and no legal sign-off is implied by this document.

## Review scope

1. **Source currency:** confirm the supplied 4 July 2025 consolidation, all later Gazette overlays, commencement dates, supersession, and the stated 19 December 2026 research cut-off.
2. **Rule semantics:** review all 91 Rule identifiers, with particular attention to the 89 entries still classified partial; check every subrule, proviso, exception, discretion, actor, precondition, deadline and consequence.
3. **Amendment history:** review all 123 chronology entries and the Rule-level impact map; independently verify primary Gazette text, affected subrules and Schedule forms.
4. **Tariffs:** confirm the GN R.6753/2025 tariff transcriptions, the three Gazette ellipses, the Rule 70 historical uplift sequence and the decision not to invent missing text.
5. **Forms:** proofread all 38 active Schedule forms against controlling primary sources; review schemas, conditional fields, validation, and Rule-to-form links.
6. **Local directions:** verify all nine Division directive inventories, current instruments, seat/matter scoping, commencement/supersession, local filing channels and deadline effects.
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

The reviewer must distinguish binding text from commentary, local practice directions, secondary sources and implementation assumptions. Where authoritative text is unavailable or internally incomplete, the review must preserve the gap rather than infer a legal rule.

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
