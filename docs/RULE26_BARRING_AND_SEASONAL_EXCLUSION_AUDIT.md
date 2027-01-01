# Rule 26 — Failure to deliver pleadings: barring and seasonal exclusion audit

**Status:** Partial — the five-court-day notice period is executable, including the inclusive 16 December–15 January exclusion; the bar routes are distinguished; Rule 27(2)/(3) now provides a tested remedial bridge that does not treat an application alone as lifting a bar. Underlying deadlines and agreed-period expiry remain supplied inputs, although the affected pleading deadlines are separately computed in the relevant rule models.  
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

## Executable evidence

- Five-day bar-notice period: five countable court days elapsed is not yet barred; six is.
- Seasonal period: 16 December and 15 January are excluded; 15 December and 16 January are not.
- Seasonal crossing: a notice delivered 10 December 2026 has five countable days by 19 January 2027 and six by 20 January 2027.
- Rule 20, Rule 22, Rule 23 exception delivery and Rule 25 date functions now pass the Rule 26 seasonal-exclusion list to the shared deadline engine.
- Theorem witnesses distinguish the ipso facto bar for replication/subsequent pleadings from the notice-first route for other pleadings.

## Semantic cautions and remaining closure work

1. Rule 26 does not itself define the original deadline for every kind of pleading. Those deadlines are computed by the relevant rule model; the current Rule 26 bar structure receives the underlying expiry and timely-delivery result as propositions.
2. The expiry of a further period agreed between parties is supplied as a proposition. Its content and date are not calculated because the rule does not prescribe a uniform length.
3. The seasonal exclusion applies to time allowed for delivery of pleadings. It is not applied indiscriminately to non-pleading notices, applications, set-down periods or Rule 21 requests.
4. The model does not adjudicate whether a party has validly agreed to a further period; the agreement fact is supplied.
5. The source's inline substitution history is recorded, but original Gazette page-image proof and a complete historical version chain remain unestablished.

## Acceptance evidence still required

- [ ] Add cross-year tests for Rule 20, Rule 22, Rule 23 exception delivery and Rule 25 that prove the seasonal pause at both ends and resumption after 15 January.
- [ ] Add underlying-deadline expiry and timely/late-delivery negative witnesses for both Rule 26 bar routes.
- [ ] Add agreed-further-period positive/negative witnesses, including delivery on the agreed expiry date and after it.
- [ ] Reconcile every pleading deadline in the 91-rule set against the Rule 26 seasonal proviso; ensure non-pleading periods are not accidentally paused.
- [ ] Verify the shared holiday and seasonal-calendar inputs only against source material directly indexed in the repository source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks; record exact successful runs.

**Source-proof disposition:** Rule 26 and Rule 1 transcriptions and the inline substitution annotation have been reviewed. Rule 26 remains **Partial** pending the listed cross-rule, agreement and source/version proof.


## Agreed further-period bar route — 31 December 2026

The Rule 26 agreed-further-period route is being strengthened with an explicit theorem and positive/negative witnesses: where the other-pleading notice route relies on an agreed further period, the bar requires that period to have expired and that the pleading was not delivered within it. The expiry itself remains a supplied proposition because the Rule does not prescribe a uniform duration. Implementation commit `9a7a364141ec0cb8a1342ed36968af59016a741a` passed the full Lean build and unfinished-proof guard in run #52956345593. The theorem and positive/negative agreed-period witnesses are validated; Rule 26 remains Partial pending cross-rule reconciliation and source/version proof.

## Rule 27 relief from an existing Rule 26 bar — 1 January 2027

A new compositional model joins Rule26AutomaticBar to Rule 27's distinct remedial orders. The late-extension route requires the Rule 27(1) covered-time-limit/notice/good-cause gateway, an application after expiry, an extension/abridgement grant, and an actual recall/variation/cancellation of expiry consequences under Rule 27(2). The condonation route requires identified non-compliance, good cause and an actual Rule 27(3) court condonation. Four positive/negative regressions prove both valid routes and reject an application without an order and condonation without good cause. The model deliberately does not infer that filing an application itself removes the bar.

The eight new declarations and source lines are recorded in the Lean provenance inventory. Full eight-module Lean build and unfinished-proof/axiom guard passed in run #1543; Pages provenance, legal-source consistency and browser acceptance passed in run #3144 on implementation code commit 337fcd1e0e2c950230004937c1942d98bf4ae725.

## Rule 8 plea deadline in the Rule 26 other-pleading route — 1 January 2027

The Rule 8(8) court-ordered plea route is now represented in `Rule26OtherPleadingDeadlineElapsed`. It does not infer a generic prescribed period: the court-ordered deadline is an explicit date input, and expiry occurs only when the assessment date is strictly after that order date. The corresponding `Rule26OtherPleadingBarSequence` fixture composes the underlying deadline with service of the Rule 26 notice and the later bar assessment. Positive and negative witnesses reject an absent court-ordered deadline and a bar notice served on the deadline itself; the ordinary five-court-day notice test remains a separate stage.

The Rule 8(11) principal-case plea clock is also date-derived and applies the inclusive 16 December–15 January pleading exclusion. A 10 December 2026 notice gives 26 January 2027 as the last tested compliant day; 27 January is rejected. This correction prevents the seasonal exclusion from being inconsistently applied between Rule 8 and Rule 26.

The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The 4,692-declaration provenance was regenerated in `34950b082401891daecf501de1f5b4b54b04e7fc`. Pages/source-consistency/browser validation against the current documentation head remains pending. Rule 26 remains **Partial**: the complete 91-rule inventory of pleading-delivery periods, all agreed-period cases and independent source/version review remain open.
