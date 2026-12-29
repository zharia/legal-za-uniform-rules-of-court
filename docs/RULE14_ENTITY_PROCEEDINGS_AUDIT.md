# Rule 14 — proceedings by and against partnerships, firms and associations audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 14(1)–(12) (lines 1306–1450).  
**Source boundary:** only the supplied Rule 14 transcription and inline amendment annotations are used. Rule 21(4) is treated as a cross-reference by identity; no outside content is imported.

## Disposition

**Status: Partial.** The repository has extensive Rule 14 models for entity definitions, proceedings in an entity name, partner naming, partner/proprietor particulars, Form 8 service, status/estoppel, execution, reciprocal defendant-side procedure, dissolution/discontinuance, association particulars, association members/agents and the Rule 21(4) cross-reference. Direct comparison identified precision gaps in the execution sequence, continuation-person identity, entity-kind consistency and the exact Rule 14(12) cross-reference scope.

## Clause-by-clause closure register

| Clause | Source requirement | Current model / correction |
|---|---|---|
| 14(1) | Definitions of association, firm, plaintiff/defendant, relevant date, sue/sued | Existing interpretation model; keep the definitions source-faithful and do not import external entity law. |
| 14(2) | Partnership, firm or association may sue/be sued in its own name | Existing entity-name model; ensure entity kind and partnership/firm flag cannot conflict. |
| 14(3)–(4) | Partner names need not be alleged; omission/inclusion error is no defence; apply to firms mutatis mutandis | Existing partner-naming model. |
| 14(5)(a)–(b) | Plaintiff may call for full names and residential addresses of proprietor/each partner at relevant date; defendant responds within 10 days | Existing particulars notice/timing model. |
| 14(5)(c)–(e) | Form 8 and affidavit proof served concurrently; plaintiff gives Form 8 notice to alleged proprietor/partner; served person becomes party | Existing service, proof and deemed-party models. |
| 14(5)(f)–(g) | Any party may plead/aver status or estoppel; disputed status may be decided in limine | Existing status/estoppel and judicial-discretion model. |
| 14(5)(h) | Execution first against partnership assets; only after that excursion against private assets of a person held to be/estopped as partner | Existing sequence does not expressly require completion of entity-asset execution and an unsatisfied balance before private execution. Add both conditions. |
| 14(6) | Subrule (5) applies mutatis mutandis to defendant sued by firm/partnership | Existing reciprocal application model. |
| 14(7)–(8) | After dissolution/discontinuance since relevant date, proceedings continue against persons alleged by plaintiff or stated by entity to have the relevant status, as if sued individually | Existing continuation model; add explicit identification of the persons alleged/stated. |
| 14(9) | Association may be required to provide constitution and list of office-bearers, addresses and offices at relevant date; 10-day response; reciprocal defendant-side application | Existing association particulars and reciprocal model. |
| 14(10)(a)–(b) | Subrules 5(d)–(h) apply where an association member/servant/agent is alleged to be liable for debt or costs | Existing reciprocal application model; preserve the separate debt and costs branches. |
| 14(11) | Subrule 7 applies to continuation against member/servant/agent under 10(a) | Existing association-member continuation model. |
| 14(12) | Rule 21(4) applies in the specific circumstances in 5(a), 5(b) and 9 | Existing cross-reference is too broad if its partnership/firm trigger represents all particulars circumstances; narrow it to 5(a) or 5(b). |

## Acceptance gates

1. Entity-kind/partnership-or-firm consistency.
2. Private execution only after entity-asset execution is completed and a balance remains unsatisfied, and only against a person held to be/estopped as partner.
3. Continuation identifies the persons alleged by plaintiff or stated by entity at the relevant date.
4. Rule 21(4) trigger is exactly Rule 14(5)(a)/(b) or (9).
5. Positive, negative and boundary witnesses for 10-day particulars, Form 8 service, status, dissolution, association member liability and execution sequence.
6. Integrated Lean build, exact provenance, Pages/source checks and source-version proof.
7. Rule 14 remains **Partial** until all gates and independent review are complete.

## Outstanding tasks

- Implement the entity-kind, execution-sequence, continuation-identity and Rule 21(4) scope refinements.
- Complete the source-to-predicate crosswalk and amendment/page proof using only the repository's documented source corpus.
- Add negative/boundary witnesses and independent review.


## Executable refinements — 29 December 2026

The Lean model now requires:
- the partnership/firm flag to agree with the entity kind;
- private-partner execution to follow completed execution against partnership assets and an unsatisfied balance;
- continuation after dissolution/discontinuance to identify the persons alleged by the plaintiff or stated by the entity as partners/proprietor; and
- the Rule 21(4) cross-reference trigger to be limited to Rule 14(5)(a)/(b) or Rule 14(9).

The integrated Lean build and unfinished-proof/axiom guard passed in [run #52612063211](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612063211). The 3,611-declaration provenance/source consistency and Pages checks passed in [run #52612110782](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612110782). The added predicates are not a substitute for the remaining source-to-predicate and version audit.
