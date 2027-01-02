# Rules 28–30A — amendments, closure and irregular proceedings: rule-by-rule formalisation audit

**Status:** Partial. Canonical models now exist for Rules 28, 29, 30 and 30A. Rule 28 amendment periods, Rule 29 trial-notice period, Rule 30 irregular-step notice/cure/application periods and Rule 30A default-notice period are date-computed through the Rule 1 court-day engine. Court powers are distinguished from mandatory consequences.

**Permitted sources only:** Uniform-Rules-of-Court.md, Rules 28–30A, lines 2006–2134, and Rule 1, lines 310–357. Rule 23 and Rule 37A remain internal cross-references unless their operative text is directly in the same source documentation. No outside legal authority is admitted.

## Rule 28 — Amendment of pleadings and documents (source lines 2006–2049)

| Subrule | Formalisation now present | Outstanding work |
|---|---|---|
| 28(1) | Amendment limited to documents filed in connection with proceedings, other than sworn statements; notice to all other parties and particulars | Add negative witnesses for unfiled document, sworn-statement exclusion, omitted recipients and incomplete particulars |
| 28(2) | Notice states that absent written objection within 10 court days amendment will be effected; objection clock date-computed | Add 10/11-day and notice-content negative witnesses |
| 28(3) | Objection grounds must be clear and concise | Add separate clarity and concision counterexamples |
| 28(4) | Objection within 10 court days; if notifier wishes to proceed, leave application within 10 court days after objection | Add second 10/11-day boundary and no-application/late-application tests |
| 28(5) | No objection plus expiry deems consent; unopposed amendment effected within 10 court days after objection period expiry | Add explicit consent theorem tests and 10/11-day effect boundary |
| 28(6) | Court-authorised amendment effected within 10 court days after authorisation unless court directs otherwise | Add 10/11-day and court-override negative witnesses |
| 28(7) | Each relevant page delivered in amended form unless court directs otherwise | Add page-by-page completeness and court-direction alternatives |
| 28(8) | Affected party may, but need not, make consequential adjustment within 15 court days or court-determined period; Rule 23/30 steps remain available as opaque cross-references | Optionality is now explicit; Rule 23/30 route availability is separately represented. Add 15/16-day and cross-reference negative witnesses. |
| 28(9) | Notifying party is liable for costs occasioned unless court directs otherwise | `Rule28CostsLiabilityCompliant` models default liability and compliance with a court costs direction; theorem witnesses both branches. Add further cost-scope counterexamples. |
| 28(10) | Court may grant leave at any stage before judgment on such terms as to costs or other matters as it deems fit | `Rule28GeneralLeaveCompliant` retains the pre-judgment and terms conditions; discretionary normative force is now explicit. Add before/after-judgment and terms boundary tests |

## Rule 29 — Close of pleadings and notice of set down of trials (source lines 2050–2075)

- Rule 29(1)(a): closure requires joined issue, no new matter and no further pleading; these are now three separately represented conditions.
- Rule 29(1)(b): closure requires the last day allowed for a replication/subsequent pleading to have elapsed and the pleading not to have been filed; these are now separate conditions.
- Rule 29(1)(c): written closure agreement must be filed with registrar.
- Rule 29(1)(d): where parties cannot agree, a party applies and the court declares pleadings closed.
- Rule 29(2)(a): registrar informs all parties of allocated trial dates.
- Rule 29(2)(b): party who applied for the trial date delivers notice to all other parties within 10 court days after registrar notification; the date clock is executable.
- Existing positive theorems prove each of the four closure routes and the trial-notice duties.
- New negative witnesses reject closure where any one of the joined-issue conditions is absent; the last day has elapsed but the pleading was filed; the written agreement was not filed; or the disagreement route lacks the application or court declaration. Further witnesses reject registrar failure, applicant failure to notify and invalid trial-notice dates.
- Rule 29's 10/11-day boundary now has explicit timely/late witnesses, including month-end, cross-year, leap-day and public-holiday expiry functions. Remaining: positive fixture coverage for each closure route and broader calendar continuity.

## Rule 30 — Irregular proceedings (source lines 2076–2113)

- Rule 30(1): a party to the cause may apply to set aside an irregular step taken by another party; standing and the other-party step are separately required.
- Rule 30(2): application on notice to all parties with particulars; applicant must not have taken a further step with knowledge; written notice to remove cause within 10 court days of awareness; opponent receives 10 court days; application within 15 court days after expiry of the cure period. All three sequential periods are date-computed.
- Rule 30(3): a remedy follows only after a hearing and a finding that the step is irregular or improper; set-aside scope is represented as whole/part and all/some parties; court power is discretionary.
- Rule 30(4): no further step until compliance with the court order, except an application for extension; the extension application must be the only further step taken before compliance.
- Rule 30(5): source marks the subrule repealed; no operative duty is modelled.
- Executable witnesses accept the last day of the 15-day application window and reject the next day; reject late notice; reject application on the cure-period expiry date; accept application on the following day; reject invalid dates.
- Negative witnesses reject missing other-party step, applicant standing, all-party notice, particulars, hearing, irregularity finding, and a non-exclusive extension application.
- Rule 30 now has explicit 10/11-day awareness and cure boundaries, the exact 15th application day and rejection after the window, plus month-end, cross-year, leap-day, public-holiday and invalid-date expiry witnesses for all three sequential clocks. Remaining: broader no-knowing-step and remedy-scope countermodels, full calendar continuity and source/version proof.

## Rule 30A — Non-compliance with Rules and Court Orders (source lines 2114–2134)

- Rule 30A(1): default classes include failure to comply with Rules, a request/notice under them, a court order/direction, or a Rule 37A judicial case-management process; notice must be given by another party to the defaulting party, and the notice of intention is followed by 10 court days before seeking compliance or strike-out relief. The date clock is executable; a theorem extracts the other-party/recipient requirements.
- Rule 30A(2): if default continues after the 10-day period, application is on notice and court may make an appropriate order; judicial power is classified discretionary.
- Outstanding: 10/9-day boundary, separate witnesses for each default class, continuing-default and cured-default counterexamples, compliance vs strike-out relief alternatives, and court-discretion tests.

## Cross-rule and source-proof constraints

1. Rule 1 supplies the court-day calculation; the date engine must be checked for calendar continuity, leap years, holidays and year transitions.
2. Rule 23 and Rule 37A remain opaque cross-references unless their operative text is directly included in Uniform-Rules-of-Court.md.
3. Rule 30(5) is repealed in the source transcription and must not be given invented operative content.
4. Only amendment annotations printed in Uniform-Rules-of-Court.md are admitted. Primary Gazette page-image proof and full historical/current version reconciliation remain open.

**Acceptance status:** Rules 28, 29, 30 and 30A remain **Partial**. Date-computation is now present for the principal statutory periods; clause-level negatives, boundary witnesses and source/version proof remain incomplete.


### Rule 28 refinement — 30 December 2026

The canonical model now treats a consequential adjustment as optional: the 15-day/court-determined-period condition applies only where the affected party elects to make the adjustment. The Rule 23 and Rule 30 references are retained as opaque availability predicates, not imported procedure.

Rule 28(9) now has a separate costs predicate: notifying-party liability is the default; where the court directs otherwise, compliance with that direction is represented. Rule 28(10) now has an explicit discretionary normative-force declaration.

Additional executable date fixtures cover the 10-day leave-application period after objection, the 10-day unopposed-amendment period after objection-period expiry, the 10-day court-authorised amendment period, and the 15-day consequential-adjustment period. Each has an accepted final day and rejected following day.

**Remaining:** field-level negatives for notice, objection grounds, objection timing, page completeness, optional adjustment, costs and court overrides; broader calendar/holiday fixtures; and Gazette page-image/historical-version proof.


### Rule 28 closure refinements — 30 December 2026

The Rule 28(5) consent trigger is now based on **no valid objection delivered within the objection period**, not merely the absence of any written objection. The model separates (i) a written objection, (ii) a valid objection delivered within the 10-day period with clear and concise grounds, and (iii) expiry of the objection period. Consent is not deemed before expiry. An invalid date cannot satisfy the expiry predicate.

The 10-day unopposed-amendment period is chained from the computed expiry of the original objection period. It is not calculated from an independently supplied expiry date. Rule 28(4) also requires an application for leave to be lodged within 10 days where the party wishes to proceed after a valid objection.

The model now makes these additional consequences explicit:
- an amendment to a sworn statement requires the general leave route;
- where an amendment is effected, each relevant amended page must be delivered unless the court directs otherwise;
- the notifying party's costs liability is the default under subrule (9), subject to compliance with a court-directed alternative;
- consequential adjustment remains optional, and Rules 23/30 remain opaque cross-references.

Executable fixtures cover the objection expiry, the unopposed amendment period chained from that expiry, and the final-day/next-day boundaries. Remaining work includes invalid-date fixture, per-field negative witnesses, court-directed page/timing/costs alternatives, 15/16-day and broader calendar fixtures, and source-version proof.


### Rule 29 clause-level refinement — 30 December 2026

The first two automatic closure routes now expose their constituent requirements rather than compressing them into supplied propositions. This permits the Lean model to distinguish a missing element from the overall closure outcome. Negative examples cover each constituent, the filing requirement for written agreement, the application and court-order gates, the registrar's notification duty, the applicant's all-party notice, and invalid date handling.

**Remaining:** integrated confirmation of the 10/11-day notice boundary; positive record fixtures for each closure route; month-end, cross-year, leap-year and public-holiday fixtures; and Gazette page-image/historical-version proof.


### Rule 30 hearing and remedy refinement — 30 December 2026

Rule 30(3) now expressly requires a hearing before the court may set aside the step or grant leave/other relief. A set-aside additionally requires a finding of irregularity/impropriety and an explicit whole/part, all/some-party scope. The court's remedy power remains discretionary. The model includes positive and negative hearing/finding witnesses.

Rule 30(4) now treats the extension application as the sole permitted further step before compliance with the court order. The negative countermodel rejects an extension application accompanied by another further step.

**Remaining:** 10/11 and 15/16 sequential boundary matrices, explicit no-knowing-step and scope countermodels, broader calendar fixtures, and Gazette page-image/historical-version proof.


### Rule 30A integrated notice-and-remedy refinement — 31 December 2026

The canonical Rule 30A compliance-notice model now has executable positive witnesses for each independent default source: Rules/requests/notices, court orders/directions, and Rule 37A judicial case management. Negative witnesses reject an unelapsed ten-day period and a default that has been remedied. The court-remedy alternatives are exercised for compliance, striking out, and other fit orders. The Rule 30 challenge model now has positive application admissibility, a negative knowing-further-step case, and positive/negative Rule 30(4) limits on further steps while an order remains uncomplied with.

### Rules 31–32 integrated procedural regressions — 31 December 2026

The Rule 31 test batch covers both confession verification alternatives, the divorce/nullity exclusion, written application through the registrar, non-liquidated default judgment, the Rule 31(4) notice exception for a defendant who defaulted in notice of intention to defend, the 20-day rescission boundary, registrar referral for residential property specially executable, and paid-judgment rescission with the ten-clear-day service condition. Rule 32 tests the eligible-claim application prerequisites, affidavit particulars, associated interest/costs, liquid-document annexure, and both defence routes: security, or a bona fide defence established by affidavit or permitted oral evidence. Negative witnesses exercise missing prerequisites and incomplete defence evidence. Integrated Lean validation is pending.


**Validation:** the Rule 30/30A and Rule 31/32 regression suite passed full Lean build and unfinished-proof/axiom guard in [run #52982614936](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52982614936) for `b6af9f00a57ea86d5faa66442e7d9009f9b46511`. The Rule 30 challenge fixture was corrected to the actual final day of its 15-court-day application window (13 May 2026); the earlier 14 May date was late and could not serve as a positive fixture.


## Rule 29/30 sequential deadline boundary batch — 2 January 2027

Rule 29 now has an explicit last-day/next-day trial-notice pair. Rule 30 now proves rejection of an application on the cure-period expiry date, acceptance on the following day, and acceptance on the exact fifteenth application day (in addition to the existing late-day rejection). The separate Rule 29 and Rule 30 expiry functions have month-end, cross-year, leap-day, public-holiday and invalid-date tests. These tests use the Rule 1 court-day resolver. Lean run #1758 is the integrated acceptance gate; provenance line references were refreshed in the current commit.
