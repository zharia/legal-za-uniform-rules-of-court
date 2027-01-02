# Rules 41 and 41A — withdrawal, settlement and mediation

**Audit date:** 1 January 2027  
**Status:** Partial  
**Source boundary:** only the current supplied Rule transcription and amendment annotations in \`Uniform-Rules-of-Court.md\` are legal premises.

## Rule 41 — settlement enforcement

The Rule41 model separates the application from the actual court order. A party may apply only where the proceedings have not been withdrawn and the settlement is in writing, signed by the parties or representatives, unperformed, and at least five court days' notice has been given to all interested parties. The actual judgment order is a separate discretionary stage: it must be supported by an eligible application and the court's power to grant the order. An application alone does not compel judgment.

The withdrawal and abandonment models separately preserve pre-set-down withdrawal and post-set-down consent/leave; costs undertakings and their court-order effect; request-triggered taxation; notice-based cost applications; whole/part abandonment; and immediate registrar notification for settlement/postponement/withdrawal agreements.

## Rule 41A — current mediation lifecycle

The current 2025 model covers Form27 election notices, urgent dispensation, voluntary agreement/referral, post-commencement leave, joint signed minute and agreement to mediate, suspension/upliftment, 30-day completion and good-cause extension, five-day extension notice and outcome minute, multiple-party/issue routes, confidentiality, without-prejudice settlement and the Rule41 bridge.

The typed judicial actor for directed consideration is restricted to a Judge, Rule37A Case Management Judge or court and the direction must precede judgment. Court-day deadline functions and regressions cover the 30-day completion and five-day minute/extension-notice periods, including non-working days and year transitions.

Rule41A(9) fees are now fact-dependent: fee allocation applies only where mediation actually commences. Where the parties agree otherwise, that allocation is followed; absent such an alternative, the default is equal sharing. No mediator-fee allocation is imposed merely because the parties considered or agreed to mediation before any mediation took place.

## Remaining closure work

- Exhaustively test which parties and recipients are included in each election notice, joint minute, completion notice, extension order notice and outcome minute, including multiple party/issue configurations.
- Complete the Rule37A case-management and urgent-application exception interactions; audit all "may", "shall" and proviso language at clause level.
- Reconcile the Rule41A 2022 and 2025 amendment chain, omitted subrule (9)(a)–(b) treatment, commencement and current Form27 against admitted Gazette page images.
- Complete Rule41 withdrawal/abandonment costs and postponement/discontinuance edge cases, including dates and cross-rule cost consequences.
- Complete the historical amendment chain and source/version proof for Rule41; obtain independent practitioner review of both Rules.

## Validation boundary

The code head \`96132473621ed53f476959245ca775931b9b48ce\` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1653](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53185692339). Rules41 and 41A remain **Partial**; no completeness claim is made.


## Rule 41A and Rule 45 invalid-date coverage — 2 January 2027

Added invalid trigger-date rejection for all three Rule 41A date functions (mediation completion, post-mediation joint minute and extension notice) and all three Rule 45 movable-execution date functions (earliest sale, ordinary sheriff notice and second-sale notice). Each rejects 30 February 2027. All three Rule41A and all three Rule45 date functions now have month-end, cross-year, leap-day and Easter/public-holiday positive boundary tests in addition to invalid-date rejection. Full source/version and independent review remain open. Code commit: `3d3e1615e8c8e5a633e85eedc36770e113c261c9`; integrated Lean validation pending.


## Rule 41A and Rule 45 complete date matrix — 2 January 2027

Added 24 positive calendar examples across the three Rule 41A functions (30-day mediation completion and both five-day post-mediation/extension notices) and three Rule 45 functions (15-day minimum before movable sale, 15-day sheriff notice and 10-day second-sale notice). Each resolver is tested at month-end, year rollover, leap-day and Easter/public-holiday boundaries. Six invalid-date rejections remain alongside these tests. Code commit: `515eee8b91028871f8db01575d3146bcfde1629a`; integrated Lean validation pending.
