# Rule 7 — power of attorney: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, “Rule 7 — Power of attorney” (lines 1019–1060).  
**Source boundary:** this audit uses only the Rule 7 text and amendment annotations in the supplied Uniform Rules source document. It does not import the contents of the State Attorney Act, 1957, or any other instrument.

## Disposition

**Status: Partial.** A typed model exists for authority disputes, appeal powers, execution and the State Attorney exemption. Direct inspection found a material semantic error: the existing Rule 7(1) predicate makes an authority dispute compulsory whenever anyone acts for a party. The source instead permits a party to dispute authority within the stated period (or with leave on good cause before judgment). The model also applies execution conditions without an explicit filed-power trigger and does not integrate the State Attorney exemption into the appeal filing gate.

## Clause-by-clause closure register

| Clause | Requirements in the supplied text | Formalisation / proof work |
|---|---|---|
| 7(1) | A power need not ordinarily be filed; authority of a person acting for a party may be disputed within 10 days after notice, or later with leave on good cause before judgment; after a valid dispute the person may no longer act unless the court is satisfied of authority; court may postpone hearing to determine authority | Correct the model so a dispute is optional, but if made must satisfy the timely/leave gateway; consequences apply only after a valid dispute; preserve the court's postponement as a power. |
| 7(2) | Registrar may not set down an appeal at an attorney's instance unless the attorney files a power authorising the appeal together with the application for a hearing date | Existing field; add an explicit State Attorney exemption-aware filing gate and positive/negative witnesses. |
| 7(3) | Attorney instructing an advocate for a party other than the party who caused the appeal to be set down must file a power before the hearing | Existing field; test party distinction and before-hearing trigger. |
| 7(4) | Every power filed by an attorney must be signed by/on behalf of the party and duly executed; where signed on behalf, proof of signing authority must be produced and noted by registrar | Existing fields; tie execution requirements to an actual power filed and preserve both proof and registrar notation. |
| 7(5)(a) | Filing exemption for State Attorney/deputy/professional assistant acting in official capacity and attorneys instructed by/on behalf of State Attorney/deputy in such a matter | Existing exemption is partial. The transcription contains the phrase “by telegramended by or on behalf”; this wording is unresolved and must not be silently corrected or interpreted. The named State Attorney Act is retained as a reference identity only; its contents are not imported. |
| 7(5)(b) | Repealed | Historical tombstone only. |

## Source/version proof boundary

The inline amendment annotations identify the 1987 and 1971 instruments for the relevant subrules. They are leads, not Gazette page-image proof. The unusual Rule 7(5)(a) wording “telegramended” is preserved as a transcription issue. No external statute or Gazette page has been introduced to resolve it. The State Attorney Act, 1957 is named by the Rule text; its substantive provisions are outside this audit unless they are already included directly in the repository's source documentation.

## Acceptance gates

1. Correct optional-dispute semantics and consequences after a valid dispute.
2. Explicit appeal filing gate, including the State Attorney exemption.
3. Execution requirements apply only to a power actually filed.
4. Positive, negative and boundary witnesses for the ten-day dispute period, late leave, before-judgment limit, appeal set-down, before-hearing filing, signature/execution and State Attorney routes.
5. Exact declaration-to-clause provenance and amendment/version reconciliation within the repository source corpus.
6. Integrated Lean build and all source/provenance/site guards.
7. Rule 7 remains **Partial** until every gate is evidenced.

## Outstanding tasks

- Repair the optional-dispute semantic defect and the execution/filed-power trigger.
- Integrate the State Attorney exemption into the appeal filing gate while leaving the ambiguous telegram wording unresolved.
- Add negative/boundary tests and an explicit court-postponement permission predicate.
- Verify all Rule 7(5)(a) source text against only the repository's documented source material; if the source documentation does not resolve “telegramended”, retain the gap.
- Complete source-page/version proof and independent review.


## Executable correction — 29 December 2026

The existing Rule 7 model has been corrected in `lean/RuleSpecificModels.lean`:

- Authority dispute is now optional. If a dispute is made, it must be within 10 days after notice or supported by leave on good cause before judgment.
- The cessation/authority-satisfaction consequence is triggered only by a valid dispute.
- The court's ability to postpone the hearing to establish authority is exposed as a separate permission.
- Appeal power filing is combined with the State Attorney exemption, so the filing route is not applied to an exempt actor.
- Signature and execution requirements are conditional on a power actually having been filed.
- Positive and negative theorems cover no-dispute optionality, State Attorney exemption and the filing/execution conditions.

The corrected Rule 7 model passed the integrated Lean build and unfinished-proof/axiom guard in [run #52602638603](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52602638603). The expanded provenance inventory now includes the four new declarations; final 3,588-declaration Pages/provenance validation is pending.

**Still unresolved:** the supplied Rule 7(5)(a) transcription contains the literal phrase “telegramended”. No correction or legal meaning is inferred. The State Attorney Act, 1957 is recorded only as a reference identity; its provisions are not imported.


### Additional actor and instruction refinement — 29 December 2026

The dispute gateway now also requires that the challenged person is acting for a party. The State Attorney exemption's written-instruction branch now expressly preserves instruction by or on behalf of the State Attorney or deputy. The ambiguous “telegramended” wording remains unresolved and is not treated as a verified telegram route. The updated model passed the integrated Lean build in [run #52603636569](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52603636569). The 3,594-declaration provenance/Pages validation passed in [run #52604783062](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52604783062).
