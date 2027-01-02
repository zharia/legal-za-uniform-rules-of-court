# Rule 26 — Failure to deliver pleadings: barring and seasonal exclusion audit

**Status:** Core operational model implemented and Lean-validated; legal/source acceptance remains open. The five-court-day notice period, currently identified pleading-delivery clocks in Rules 8 and 20–26, Rule 25(1)/(4)/(5) clocks, Rule 20/22/23/8 routes, Rule 27 relief and Rule 41A mediation suspension are composed. Rule 28 amendment timing is now recorded as an unresolved classification edge, not silently omitted. The suspension is party-specific and date-aware across the underlying pleading clock and Rule 26 five-day notice; Rule 25 automatic bars retain their separate ipso facto route. Agreed-period expiry remains an explicit input because the Rule prescribes no uniform duration. Original Gazette page-image and complete historical-version proof remain open.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 26, lines 1970–1983, and Rule 1, lines 310–357, including only the substitution annotation printed in the supplied transcription. No other legal authority is admitted.

## Source boundary

Rule 26 is recorded as substituted by GNR 2164 (G. 10958, effective 2 October 1987) and GNR 2642 (G. 11045, effective 31 December 1987), exactly as annotated in the repository transcription. The 16 December–15 January exclusion is treated as inclusive because Rule 26 expressly says “both inclusive”. No external Gazette, Act, case, practice directive or calendar source has been imported.

## Clause register

| Rule 26 route | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 26(1), replication/subsequent pleading | Failure to deliver within the Rule 25 time ipso facto bars the party | `Rule26AutomaticBar` first branch | Automatic bar is represented without a separate notice condition. The underlying deadline-expired and not-delivered facts are supplied from the relevant pleading rule. |
| 26(1), other pleading | After the underlying deadline (or extended time) expires, another party may serve notice requiring delivery within five days after the notice-delivery day | `Rule26AutomaticBar` second branch; `Rule26FiveCourtDaysElapsed` | Notice and five-court-day wait are explicit; five days means countable court days under Rule 1 and excludes the seasonal vacation. |
| 26(1), agreed further period | Failure to deliver within the notice period or further period agreed between parties causes default and ipso facto bar | `agreedFurtherPeriod`, `agreedFurtherPeriodExpired`, `pleadingDeliveredWithinNoticePeriodOrAgreement` | Agreed-period expiry remains a supplied proposition; no duration is invented. |
| 26 proviso | Days 16 December–15 January inclusive are not counted in time allowed for delivery of any pleading | `isRule26SeasonalExclusionDate`, `rule26SeasonalExclusionDatesBetween` | Inclusive boundaries are tested; seasonal exclusions now feed the Rule 20 declaration, Rule 22 plea/exception, Rule 23 exception-delivery and Rule 25 pleading clocks. Rule 21 request/response periods are not pleadings and do not inherit this pleading-only exclusion. |

## Complete source-defined pleading-delivery clock inventory

The inventory below is limited to the supplied Uniform Rules transcription. “Pleading” is not treated as synonymous with every notice, application, affidavit or further-particulars request. The Rule 26 seasonal exclusion is applied to time allowed for delivery of pleadings, not indiscriminately to every procedural period.

| Source | Delivery clock / event | Rule 26 treatment | Executable model |
|---|---|---|---|
| Rule 8(11) | Principal-case plea within 10 days after delivery of notice of intention to enter the principal case | Seasonal exclusion applies; special consequence is ipso facto finality of provisional sentence, not the Rule 26 notice-first bar | Rule8PrincipalCasePleaDeliveryWithinTenDays; Rule8PrincipalCasePleaDeadlineExpired |
| Rule 20(1) | Declaration within 15 days after receipt of notice of intention to defend, except combined summons | Other-pleading route; underlying deadline must expire before Rule 26 notice | rule20DeclarationDeadlineSpecification; Rule26OtherPleadingDeadlineKind.rule20Declaration |
| Rule 22(1) | Plea/exception within 20 days after service of declaration or delivery of notice for combined summons | Other-pleading route; underlying deadline must expire before Rule 26 notice | rule22PleaDeadlineSpecification; Rule26OtherPleadingDeadlineKind.rule22PleaOrException |
| Rule 23(1)(b) | Exception within 10 days after reply received, or 15 days after reply is due | Other-pleading route; both clocks exclude the Rule 26 seasonal period | Rule26OtherPleadingDeadlineKind.rule23ExceptionAfterReply / rule23ExceptionAfterReplyDue |
| Rule 24(1) | Claim in reconvention is delivered with the plea; later delivery only by agreement or court permission | No separate fixed period in Rule 24; ordinary route follows the Rule 22 plea clock unless later delivery is agreed/permitted | Rule24 model; Rule22 deadline route |
| Rule 25(1) | Replication and plea in reconvention within 15 days after service of plea | Ipso facto Rule 26 bar; no separate five-day notice | Rule25PleadingDeadlineKind.subrule1ReplicationOrPleaInReconvention |
| Rule 25(4) | Replication in reconvention within 10 days after delivery of plea in reconvention | Ipso facto Rule 26 bar; no separate five-day notice | Rule25PleadingDeadlineKind.subrule4ReplicationInReconvention |
| Rule 25(5) | Further pleading within 10 days after previous pleading delivered by opposite party | Ipso facto Rule 26 bar; no separate five-day notice | Rule25PleadingDeadlineKind.subrule5FurtherPleading |
| Rule 26(1) | Other pleading: five days after delivery of notice requiring it | Notice-first bar; five countable court days after notice, with seasonal exclusion | rule26BarNoticeDeadlineSpecification; Rule26FiveCourtDaysElapsed |

**Explicit non-pleading periods:** Rule 21(2)'s 20-day pre-trial request lead and 10-day further-particulars response are not pleading-delivery periods. Rule 23(1)(a)/(2)(a) notice and cure periods, Rule 23(2) strike-out set-down, and Rule 41A mediation completion/notice periods are not new pleading-delivery deadlines. Rule 41A(4)(c)/(5)(b), however, suspends prescribed pleading-delivery time limits for the relevant party/parties from the signed mediation minute to conclusion; it is a clock modifier, not an additional deadline.

**Rule 41A cross-rule clock integration — implemented and validated:** Rule41AMediationClockSuspension records whether the suspension applies to this party, the signed-minute and mediation-completion dates, the complete list of fully suspended calendar dates, and whether that list is complete. The validity guard rejects reversed date windows, dates outside the stated interval and incomplete date sets; the deadline resolver returns none rather than asserting expiry when the evidence set is incomplete. Rule26PleadingDeadlineExceededWithMediation combines the Rule 26 seasonal exclusions with the party-specific Rule 41A suspended dates. Rule26FiveCourtDaysElapsedWithMediation applies that combined clock to the five-day bar notice. Rule26MediatedBarSequence composes the underlying pleading deadline, notice service, paused five-day notice period and late-delivery condition. The same suspension is composed with Rule 25(1), (4) and (5) automatic-bar clocks without importing the Rule 26 notice stage. The exact full-day suspension list is an evidence input: the source states suspension to the time of conclusion but does not prescribe an intra-day counting convention, so none is invented.



**Rule 25 automatic-bar mediation route — implemented and validated:** Rule26MediatedRule25DeadlineElapsed applies the same party-specific Rule 41A suspended-date set to all three Rule 25 delivery clocks (15 days under subrule (1), 10 under (4), 10 under (5)). Rule26MediatedRule25AutomaticBar preserves the distinct ipso facto route: the pleading must be necessary, the Rule 25 deadline must be expired under the mediation-adjusted clock, and the pleading must remain undelivered. It does not add the Rule 26 five-day notice requirement to this route. Boundary tests cover Rule 25(1) at fifteen/sixteen days, Rule 25(4) at ten/eleven days and Rule 25(5) at ten/eleven days while a three-day mediation suspension is active; the delivered-pleading negative witness is tested after expiry.


## Candidate boundary outside the current pleading-clock inventory — Rule 28

Rule 28(5) permits an unopposed amendment to be effected within 10 days after the objection period expires; Rule 28(6) permits a court-authorised amendment to be effected within 10 days after authorisation; Rule 28(7) specifies delivery of each relevant amended page as the method of effecting an amendment; and Rule 28(8) allows a consequential adjustment within 15 days after the amendment is effected (or another period fixed by the court). The supplied text does not expressly call these periods a time for delivery of a pleading, and the period in Rule 28(8) is for consequential adjustment rather than delivery of a pleading. Accordingly, these are not currently fed into the Rule 26 seasonal clock. Their classification must be resolved explicitly against the supplied text before the clock inventory is called exhaustive. No deadline arithmetic or Rule 26 consequence is inferred for Rule 28 at this stage.

## Executable evidence

- Five-day bar-notice period: five countable court days elapsed is not yet barred; six is.
- Seasonal period: 16 December and 15 January are excluded; 15 December and 16 January are not.
- Seasonal crossing: a notice delivered 10 December 2026 has five countable days by 19 January 2027 and six by 20 January 2027.
- Rule 20, Rule 22, Rule 23 exception delivery and all three Rule 25 pleading clocks pass the Rule 26 seasonal-exclusion list to the shared deadline engine. Rule 25(5) has its own 10/11-court-day boundary pair. The mediated Rule 26 bar sequence tests a three-day suspension, paused notice expiry, resumed expiry, a non-participating party, incomplete/invalid suspension dates and an underlying deadline paused before notice.
- Theorem witnesses distinguish the ipso facto bar for replication/subsequent pleadings from the notice-first route for other pleadings.

## Semantic cautions and remaining closure work

1. Rule 26 does not itself define the original deadline for every kind of pleading. Those deadlines are computed by the relevant rule model; the current Rule 26 bar structure receives the underlying expiry and timely-delivery result as propositions.
2. The expiry of a further period agreed between parties is supplied as a proposition. Its content and date are not calculated because the rule does not prescribe a uniform length.
3. The seasonal exclusion applies to time allowed for delivery of pleadings. It is not applied indiscriminately to non-pleading notices, applications, set-down periods or Rule 21 requests.
4. The model does not adjudicate whether a party has validly agreed to a further period; the agreement fact is supplied.
5. The source's inline substitution history is recorded, but original Gazette page-image proof and a complete historical version chain remain unestablished.

## Acceptance evidence still required

- [x] Compose Rule 41A(4)(c)/(5)(b) date suspensions with the Rule 26 five-day notice and underlying pleading clock; preserve the unknown intra-day conclusion boundary as an explicit evidence input.
- [x] Compose the Rule 41A suspension with Rule 25(1), (4) and (5) automatic-bar clocks without importing the five-day notice requirement; Rule 25(5) ten/eleven-day boundary tests cover the paused clock.
- [x] Add positive/negative underlying-deadline and timely/late-delivery witnesses for the Rule 25 automatic-bar route and the non-Rule-25 notice-first route.
- [x] Add agreed-further-period positive/negative witnesses; the expiry fact remains explicit because Rule 26 prescribes no uniform agreed duration.
- [x] Reconcile source-defined pleading-delivery clocks in Rules 8 and 20–26; distinguish Rule 21 further particulars, Rule 23 notices/set-down and Rule 41A mediation periods from pleading delivery.
- [x] Verify the shared Rule 1 court-day and Rule 26 seasonal-exclusion functions against the supplied source transcription; the Rule 41A suspension dates are now composed through the mediated clock model.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Resolve whether Rule 28(5)–(7) amendment-effecting periods and Rule 28(8) consequential-adjustment period fall within Rule 26's pleading-delivery seasonal exclusion; preserve the classification as unresolved until the supplied Rule text supports a conclusion.
- [x] Rule 26 notice-first mediated bar: Lean #1709 and Pages #3269–#3271 passed.
- [x] Rule 25 automatic-bar mediation extension: code and provenance committed; Lean #1711 passed the expanded Rule 25(1)/(4)/(5) 15/16, 10/11 and 10/11 boundary batch; Pages #3281–#3285 passed the refreshed provenance, audit, semantic register, matrix and browser checks.

**Source-proof disposition:** Rule 26 and Rule 1 transcriptions and the inline substitution annotation have been reviewed. The operational cross-rule model is complete for the currently identified Rules 8 and 20–26 routes. Rule 28 amendment timing remains an explicit classification edge outside the present clock set and prevents the full source-defined pleading-clock inventory from being called exhaustive. Rule 26 remains short of full legal acceptance for the Rule 28 classification edge, original Gazette page-image/complete historical-version chain and independent source review; the agreed-period expiry and intra-day mediation conclusion remain explicit external evidence inputs rather than fabricated calculations.


## Agreed further-period bar route — 31 December 2026

The Rule 26 agreed-further-period route is being strengthened with an explicit theorem and positive/negative witnesses: where the other-pleading notice route relies on an agreed further period, the bar requires that period to have expired and that the pleading was not delivered within it. The expiry itself remains a supplied proposition because the Rule does not prescribe a uniform duration. Implementation commit `9a7a364141ec0cb8a1342ed36968af59016a741a` passed the full Lean build and unfinished-proof guard in run #52956345593. The theorem and positive/negative agreed-period witnesses are validated; Rule 26 remains Partial pending cross-rule reconciliation and source/version proof.

## Rule 27 relief from an existing Rule 26 bar — 1 January 2027

A new compositional model joins Rule26AutomaticBar to Rule 27's distinct remedial orders. The late-extension route requires the Rule 27(1) covered-time-limit/notice/good-cause gateway, an application after expiry, an extension/abridgement grant, and an actual recall/variation/cancellation of expiry consequences under Rule 27(2). The condonation route requires identified non-compliance, good cause and an actual Rule 27(3) court condonation. Four positive/negative regressions prove both valid routes and reject an application without an order and condonation without good cause. The model deliberately does not infer that filing an application itself removes the bar.

The eight new declarations and source lines are recorded in the Lean provenance inventory. Full eight-module Lean build and unfinished-proof/axiom guard passed in run #1543; Pages provenance, legal-source consistency and browser acceptance passed in run #3144 on implementation code commit 337fcd1e0e2c950230004937c1942d98bf4ae725.

## Rule 8 plea deadline in the Rule 26 other-pleading route — 1 January 2027

The Rule 8(8) court-ordered plea route is now represented in `Rule26OtherPleadingDeadlineElapsed`. It does not infer a generic prescribed period: the court-ordered deadline is an explicit date input, and expiry occurs only when the assessment date is strictly after that order date. The corresponding `Rule26OtherPleadingBarSequence` fixture composes the underlying deadline with service of the Rule 26 notice and the later bar assessment. Positive and negative witnesses reject an absent court-ordered deadline and a bar notice served on the deadline itself; the ordinary five-court-day notice test remains a separate stage.

The Rule 8(11) principal-case plea clock is also date-derived and applies the inclusive 16 December–15 January pleading exclusion. A 10 December 2026 notice gives 26 January 2027 as the last tested compliant day; 27 January is rejected. This correction prevents the seasonal exclusion from being inconsistently applied between Rule 8 and Rule 26.

The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The 4,692-declaration provenance was regenerated in `34950b082401891daecf501de1f5b4b54b04e7fc`. Pages/source-consistency/browser validation against the current documentation head remains pending. Rule 26 remains **Partial**: the complete 91-rule inventory of pleading-delivery periods, all agreed-period cases and independent source/version review remain open.


## Rule 25(5) subsequent pleading boundary — 2 January 2027

Added separate positive/negative tests for the Rule 25(5) ten-court-day subsequent-pleading clock: ten counted days is not yet expired; eleven is. This closes a missing direct boundary pair for the third Rule 25 deadline kind. Full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1705](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53213762123); the refreshed 4,915-declaration provenance passed in [Pages run #3256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53213837854).


## Rule 41A mediation suspension composed with Rule 26 — 2 January 2027

Added a date-aware suspension record and composed it with the Rule 26 generic pleading clock and five-court-day notice clock. The complete list of fully suspended dates is party-specific and evidence-backed; an incomplete list or reversed/out-of-window dates makes the calculation return no result rather than silently treating the clock as expired. The mediated bar sequence requires the underlying pleading deadline to have expired, notice to have been served, the mediation-adjusted five-day notice period to have expired, and the pleading to remain undelivered. Regressions cover a three-day pause and resumption, a non-participating party, incomplete/invalid date sets, and mediation during the underlying Rule 20 declaration period.

Implementation commit: 4700927978187e71eb6673dcc79d531b4b9aa992. Provenance commit: 657be6c2720050d9a1c48afb3bfe28837dab4f3e. Lean run #1707 exposed four invalid simp-list entries for a deadline-specification value; the proof lists were narrowed to the actual reducible predicates in code commit a9bb542c048a2173e13cd38803065405ed123eb3. Run #1708 then exposed a forward reference to the Rule 20 deadline specification in four fixtures; the fixtures now construct the exact Rule 20(1) specification inline in code commit cf255f60ca686a7f9ed4b83ada64827e1a436d77, with the resulting line map refreshed in provenance commit ef044d3243f4f6f21fd7f83cab69abfe2614a0fc. Lean #1709 passed; Pages #3269–#3271 passed. Pages #3266 then identified stale RuleSpecificModels line references after the proof-list simplification shortened the examples; all affected declaration line references were refreshed in provenance commit 910bb1b2b122730ab5d6e32e767752b2ecd3b58c.


## Rule 25 automatic bar under Rule 41A suspension — 2 January 2027

Extended the mediation-adjusted deadline engine to Rule 25(1), Rule 25(4) and Rule 25(5) automatic-bar clocks. This preserves the legal distinction between Rule 25's ipso facto bar and Rule 26's notice-first route: no five-day notice is added to the Rule 25 route. Rule 25(5) boundary tests demonstrate that a three-day mediation suspension pauses the ten-day clock; the deadline is not expired at ten counted days and is expired at eleven. Code commit: 4342478a8a4afa684c700920d455b36d4801b41f. Provenance commit: 77bfc487d511ffca71222795eb3f451874c389fe. Lean #1710 and Pages #3276 are pending.
