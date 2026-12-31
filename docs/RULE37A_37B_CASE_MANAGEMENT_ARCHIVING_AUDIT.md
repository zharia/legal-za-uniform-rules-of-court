# Rules 37A–37B — judicial case management and administrative archiving audit

**Audit date:** 31 December 2026  
**Source boundary:** supplied Uniform Rules transcription, Rules 37A and 37B. The models use no external cases, commentary or legislation.

## Rule 37A coverage

The existing model represents the post-notice-of-intention-to-defend management trigger; designated categories and other proceedings selected by the Judge President; primary party/representative responsibility; registrar compliance letters and referral after non-adherence; trial-readiness certification and its Rule 35 / Rule 36(9) gates; discovery directions; electronic registrar notice and address routing; pre-trial meeting and two-day file/minute delivery; conference minutes and binding timetables; statement of disputed and undisputed issues; agenda matters; judicial engagement; available conference outcomes; excluded settlement material; the record placed before the trial judge; and the trial judge's entitlement to have regard to that record.

Two semantic refinements were made in the latest batch:
- Rule 37A(11)(a): settlement exploration remains a duty, while the enquiry about voluntary mediation is conditional on mediation being appropriate. The former model exposed the conditional field but did not enforce it.
- Rule 37A(15): a new judge-separation predicate requires distinct case-management and trial judges unless the parties agree in writing that the same judge may perform both roles.

The regression batch contains four positive/negative mediation cases, three judge-separation cases, and four sanction witnesses. The sanction predicates distinguish the discretionary adverse-costs power for non-compliance from the stricter factual basis for a de bonis propriis order: the relevant person's conduct must have unreasonably frustrated the case-management objectives. New witnesses cover the permitted penalty trigger, rejection of an adverse-costs order without the non-compliance premise, and both positive and negative de bonis propriis conditions.

## Rule 37B coverage

The existing model uses calendar-month arithmetic for the 24-month trigger and the Rule 1 court-day engine for the 30-court-day written notice period. It distinguishes the two independent archiving triggers (no written trial-set-down application within 24 months, or the matter not ready for Rule 37A referral after that period), the registrar's notice and archive conditions, an extension application in chambers by a notified party who has not taken the specified steps, the terms/timetable/trial-set-down deadline required in an extension order, and referral to a Rule 37A case-management judge after extension.

The Rule 37B 24-month boundary and 30-court-day notice boundary already have executable calendar witnesses. The integrated batch now also tests both independent trigger routes (no timely application; or not ready for Rule 37A referral despite a timely application), compliant notice/archive, archive before expiry, archive blocked by a granted extension, and extension application/order requirements including referral to Rule 37A. Eight positive/negative Rule 37B sequence witnesses were added using a reusable fixture. The model remains subject to broader negative and source/version audit; no Rule is promoted to Complete.

## Validation and remaining work

Rule 35–36 implementation is committed in `fc48b32aeed7bb0e88837cfc7b4ab54514dd74aa` and passed full Lean validation in run #52990843807. Rule 37A mediation and judge-separation regressions are committed in `c2c580d6c7b9a3b3a56c5864a0608d92bb89cfec`; the Rule 37B integrated sequence batch is committed in `f7b4344c2ef573215fa30883f771ddded057c598`; the Rule 37A costs-sanction constraints are committed in `d699275295fc8b9649f4e8d76f7a314f827c3505`. Integrated validation is pending. Remaining Rule 37A/37B work includes broader adversarial combinations across the registrar, conference, certification, extension and archive pathways, invalid-date and public-holiday boundaries for all relevant clocks, and source/version reconciliation. This audit does not assert legal completeness.


## Rule 40 and Rule 41A integrated regression expansion — 31 December 2026

The Rule 40 model now has executable witnesses for natural-person/non-legal-aid eligibility, continuation of existing proceedings with changed circumstances and notice, formal court application after opposition, the strict below-R640,000 non-exempt property boundary, and the separate inability-to-provide-the-threshold-from-earnings condition. The additional Rule 40(6)–(7) batch covers opponent applications on notice, court consideration/well-foundedness, sheriff-first costs priority and full-fee versus pro-rata practitioner distribution. A further batch tests attorney inquiry and referral to an advocate, gratuitous service, replacement practitioner nomination, and the requirement for judicial leave before practitioners withdraw, settle, compromise or discontinue.

Rule 41A tests now cover ordinary Form 27 notice service/reasons and the urgent-application dispensation, including rejection of non-urgent dispensation; pre-judgment referral and leave after trial/opposed hearing commencement; joint minute/agreement preconditions; willing-party mediation despite another party's refusal; unresolved issues returning to litigation; confidentiality and its express exceptions; without-prejudice offers; settlement treatment and mediator fee allocation. The initial implementation commit `8c888634e8c38d84f0ed9f2ff4884edfc3a85533` contained two invalid Rule 40 fixture field names; that failed build was corrected in `7adc7b5f9fcc4f118057665d9075067293eac17c`, which passed run #52996576855. The expanded Rule 41A lifecycle suite was first committed in `5e3f7b4762b77edaffe0ff19aba75736d89fb40b`; it initially failed because its examples preceded the model declarations. The examples were moved after the Rule 41A model in `f0dca110101d9e6d2585a4f2cd0a8e4797760d43`. Corrected Lean run #52997129987 and Pages/provenance run #52997176751 passed. The additional Rule 40(6)–(7) batch in `6dd40d6c59617acdefc4961135afe51e953e51ef` passed Lean run #52997508127. Provenance was regenerated to 4,132 declarations in `47cf5af1fc0f1b33027e21ba8d09a3299969ead3`; fresh Pages validation pending.


## Rule 37B calendar follow-up — 31 December 2026

The 24-month summons-to-set-down clock now has positive month-end and leap-day expiry witnesses, with the leap-day anniversary clamped to the last day of February in the non-leap expiry year. Invalid Gregorian dates are rejected by both the 24-month and registrar-notice expiry functions. The existing 30-court-day notice boundary remains tested. Batch commit `7ea3917d9e923e5556b5a48892c54c4ba2fbfe8b` passed Lean run #52997975217. Pages/provenance/source/browser run #52998015029 passed for the refreshed 4,132-entry line map.
