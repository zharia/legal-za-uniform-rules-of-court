# Date-based procedural deadline engine

**Research cut-off:** 18 December 2026

## Purpose

The formalisation now connects rule-configured day-count specifications to actual Gregorian dates and the South African national public-holiday calendar. This replaces the earlier state in which deadline arithmetic operated only on an abstract list of weekday/holiday classifications.

## Available functions

In `lean/ProceduralFramework.lean`:

- `southAfricanDeadlineCalendar` generates an inclusive, date-ordered list of calendar-day classifications for a Gregorian date range.
- `countSouthAfricanDeadlineDays` applies a `DeadlineSpecification` to that date range.
- `southAfricanDeadlineSatisfiedBetween` checks whether the required number of days has elapsed by a proposed expiry date.
- `resolveSouthAfricanDeadlineExpiry` searches for the earliest expiry date satisfying the specification, with explicit bounded search fuel and an explicit expiry adjustment.

The day-count specification supports calendar days, court days, clear calendar days or clear court days. **Rule 1's default for periods expressed in days is court days**: days that are not public holidays, Saturdays or Sundays. Only an express contextual departure or a separately stated period such as hours should select another unit.
- whether the trigger day is excluded;
- whether the expiry day is included;
- excluded weekdays; and
- whether public holidays are excluded.

## Rule 1 adjustment is explicit

`resolveSouthAfricanDeadlineExpiry` takes a `DeadlineExpiryAdjustment`:
- `none`: return the date produced by the rule's configured counting convention;
- `nextCourtDay`: if that date is not a court day, advance to the next national court day.

The adjustment is not silently applied to every rule. The caller must select it only where Rule 1 or the relevant rule makes it applicable; any special rule exception must be represented in the rule-specific specification. The bounded `searchFuel` and `adjustmentFuel` inputs prevent unbounded search and return `none` if the requested result is not found within the supplied range.

## Verified examples

- A two-court-day Rule 19-style period triggered on 2 April 2026 reaches 8 April 2026: Good Friday, the weekend and Family Day are excluded.
- A one-calendar-day period triggered on 25 December 2026 has a base expiry on Saturday 26 December; explicit next-court-day adjustment moves it to Monday 28 December. The Saturday Day of Goodwill is not automatically observed on Monday.
- A one-calendar-day period triggered on 25 December 2027 reaches Sunday 26 December; the statutory Sunday rule observes Day of Goodwill on Monday 27 December, so the next court day is Tuesday 28 December.
- Exact hour/minute periods use `GregorianDateTime` and cross midnight, month and year boundaries; no UTC conversion is implied.
- Month/year periods use `addGregorianMonths`/`addGregorianYears` with an explicit `MonthEndPolicy` (`clampToMonthEnd` or `requireSameDayNumber`); no month-end convention is silently selected.
- Court-fixed periods deliberately return `none` until a rule-specific court calendar/policy is supplied.

## Trigger and boundary semantics

The deadline specification carries both a trigger-relative flag (`startsAfterTrigger`) and explicit first/last boundary flags. The executable counter now treats either `startsAfterTrigger` or `firstDayExcluded` as requiring exclusion of the trigger date; the calendar-day fast path uses the same rule. This prevents a contradictory legacy boundary flag from accidentally counting the trigger date when the source specification says the period starts after the triggering event. Regression cases cover both direct counting and resolved expiry; the change passed the full seven-module build and unfinished-proof/axiom guard in [CI #339](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50363028284).

## Rule 1 default: court days, not calendar days

Rule 1 defines a court day as a day that is not a public holiday, Saturday or Sunday, and directs that only court days be included when computing any time expressed in days under the Rules or a court order. The definition remains in force in the 2026 e-Justice amendment; that amendment did not replace the court-day computation rule. The base text is indexed at [Rule 1 in the supplied consolidation](../Uniform-Rules-of-Court.md#L332).

**Correction to an earlier draft:** the first date-level examples for Rules 30, 49, 50 and 53 incorrectly treated their unqualified references to “days” as calendar days. The model now uses court days for all four rule groups. This changes the example expiry dates; the prior calendar-day dates must not be relied upon. The revised model uses `TimeUnit.courtDays`, excludes weekends and national public holidays, and retains the trigger-day exclusion. The correction is being verified in CI.

## Rule-specific date models added

The current rule models now exercise the date engine for the following explicit periods:

| Rule | Trigger | Period | Modelled result |
|---|---|---:|---|
| 30(2) | Awareness of irregularity | 10 court days | Written-notice last date, using Rule 1 court-day computation |
| 30(2) | Delivery of written notice | 10 court days | Cure-period expiry, using Rule 1 court-day computation |
| 30(2) | Expiry of cure period | 15 court days | On-notice application window, with Rule 1 adjustment |
| 49(3) | Order granting leave | 15 court days | Application deadline |
| 49(3) | Later delivery of reasons | 15 court days | Alternative application deadline; extension requires a supplied court-ordered expiry |
| 50(1) | Appeal noted | 40 court days | Appellant set-down deadline |
| 50(1A) | Appeal noted | 60 court days | Respondent may apply at any time after the appeal is noted and before expiry of the 60-court-day period, provided the appellant has not applied |
| 53(1) | Receipt of notice of motion | 15 court days | Record/reasons dispatch deadline and applicant notification |

These date models supplement the numeric predicates; they do not replace them. The Rule 50 respondent window is represented as any date after noting the appeal and on or before the 60-court-day expiry, provided the appellant has not applied. This follows the amended Rule 50(4)(b), which says the respondent may apply “at any time before the expiry” of the 60-day period; it is not a day-41-to-60-only window. The existing Rule 50 model separately checks written application, simultaneous notice and representation-sensitive address particulars.

## Coverage boundary and remaining work

The current Lean implementation contains date-level specifications for selected
periods in Rules 1B, 6, 17, 26, 28–30, 34–38, 43, 45–48, 49A, 50, 51, 53, 57,
58, 68 and 70. It also provides reusable Gregorian date/time arithmetic,
forward/backward resolution, court-day and clear-day counting, rule-specific
excluded dates, month/year arithmetic with explicit month-end policy, and
bounded-search failure handling. The examples and unfinished-proof/axiom guard
passed the seven-module build in [CI #371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472).

This is a selected deadline set, not an exhaustive calendar for the Rules.
The following remain open:

- Add a source-verified specification for every operative deadline-bearing
  rule/subrule, including the exact trigger event, counting unit, boundary
  treatment, special exclusions and whether Rule 1 adjustment applies.
- Add specifications for court-fixed periods only when the order/direction is
  available as an input; do not invent a default duration.
- Verify each elapsed-hour/minute rule's local civil-time anchor and any
  weekend, holiday or court-closure consequences.
- Encode rule-specific court-ordered variations, statutory exceptions and
  alternative procedural routes without silently applying the default.
- Add separately versioned local-division, geographically limited holiday and
  recess inputs where supported by primary sources.
- Audit month-based provisions individually; the clamp-to-month-end policy is
  a selectable arithmetic convention, not a universal rule of interpretation.

A calculated date is only as reliable as its source-linked trigger and counting
specification. The engine must return no result where a required trigger,
calendar input or court-fixed period is unknown.

This engine is a formal calculation mechanism, not a substitute for confirming the applicable rule's trigger and counting convention from the current Gazette text.


The date-based day-deadline engine and Rule 1 adjustment examples passed the full Lean build and unfinished-proof guard in [GitHub Actions #308](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50340371052).


## Non-day arithmetic

- `resolveSouthAfricanDateTimeDeadline` handles exact hour/minute periods using a local `GregorianDateTime`. It validates hour/minute fields and handles day, month, year and leap-day rollover. The caller supplies the court's local civil time; this is not a UTC/time-zone conversion facility.
- `resolveSouthAfricanCalendarPeriod` handles month/year units. The caller must choose whether a target month that lacks the source day is clamped to its last day or rejected. The code does not declare either convention universally correct for every rule.
- `courtFixedPeriod` remains deliberately unresolved pending source-specific definition.

The exact hour/minute and month/year arithmetic proofs, together with the bounded day-deadline resolver, passed the full Lean build in [GitHub Actions #310](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50340981803).


The Rule 30(2), Rule 49(3), Rule 50 and Rule 53 date-based deadline models passed the full Lean build and unfinished-proof/axiom guard in [GitHub Actions #316](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50342865992).


Boundary and failure-path regression cases for clear-day counting, declared holidays, invalid dates and bounded-search exhaustion passed the full Lean build in [CI #338](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50362775362).


## Rule 1B exact-hour and one-court-day periods

The 2026 e-Justice overlay now has date/time specifications for:
- 24 elapsed hours to update registered-user contact details after a change (Rule 1B(2)(c));
- 48 elapsed hours for the registrar's rejection notice and reason (Rule 1B(14)(b)(i)); and
- one court day to resubmit a corrected document after receiving the rejection notice (Rule 1B(14)(b)(ii)), applying Rule 1's default definition of “day”.

The timestamp examples cross Christmas/Boxing Day without converting hour periods into court days. The one-day resubmission example excludes the public holiday and weekend and reaches the next court day. CI verification for these additions is pending.


## Rule 6 seasonal non-counting period

Rule 6(5)(b)(iii)(aa) excludes 21 December through 7 January, inclusive, from the time allowed for a notice of intention to oppose and for delivery of affidavits. The executable date model now supplies this as a rule-specific exclusion set to the deadline resolver, rather than incorrectly adding those dates to the national public-holiday catalogue. It applies to the 10-day opposition notice, 15-day answering affidavit and 10-day replying affidavit periods. The 10-court-day minimum hearing notice period is modelled separately and does not receive the seasonal exclusion. Rule 6(5)(f)'s five-court-day period for the applicant to seek allocation of a hearing date after the applicable affidavit/notice trigger is also represented without the seasonal exclusion. The five-day period is verified in [CI #353](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50365043504). The model passed the full seven-module build and unfinished-proof/axiom guard in [CI #352](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50364809289).


## Rule 49(6) appeal set-down date windows

The date model now covers both sides of the amended Rule 49(6) set-down sequence: the appellant's 60-court-day period from delivery of the notice of appeal, followed—only if the appellant has not applied—by the respondent's 10-court-day period after expiry of that first period. This is deliberately distinct from Rule 50(4)(b), which permits the respondent to apply at any time before expiry of the 60-court-day period. The 2026 boundary proofs passed the full build and unfinished-proof/axiom guard in [CI #358](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50365740251).


## Backward court-day deadlines

The date engine now also resolves the latest permissible date before a hearing. The backward resolver counts eligible dates from the candidate filing date up to, but excluding, the hearing date, and honours the candidate-date inclusion flag, public holidays, weekends and rule-specific excluded dates. Rule 49(7)(b)'s 20-court-day hearing notice and Rule 49(15)'s appellant 15-day/respondent 10-day heads-of-argument lead times use this path. August 2026 examples exercise the observed Women's Day holiday. The backward resolver and Rule 49 lead-time examples passed the full build and unfinished-proof/axiom guard in [CI #362](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50366384392).


## Additional rule-specific date models

The model now includes:
- Rule 17(1)(b): 20 court days after notice of intention to defend for a combined-summons plea/exception/strike-out response.
- Rule 26: five court days after a bar notice, with the separate 16 December–15 January pleading non-counting period. These dates are supplied as rule-specific exclusions and are not added to the national holiday register.
- Rule 35(2) and (3): 20 court days for discovery and 10 court days for a response to a further-document notice.
- Rule 43(3) and (4): 10 court days for the respondent's reply and 10 court days' notice before summary hearing.
- Rule 58(3)(b) and (c): 15-court-day minimum periods for particulars of claim and the subsequent interpleader application.

These examples passed the full build and unfinished-proof/axiom guard in [CI #363](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50366746237).


## Further procedural date coverage

Additional source-specific deadlines now have executable date models:
- Rule 28: 10-day objection, 10-day leave application, 10-day unopposed amendment and court-authorised amendment periods, and 15-day consequential adjustment period.
- Rule 29: 10-day notice of trial set-down after registrar notification.
- Rule 34: 15-day offer acceptance, 10-day performance after acceptance, and five-day written notice before a judgment application.
- Rule 37: 15-day discovery after trial notice, plaintiff's 10-day pre-trial notice, defendant's 30-day fallback, the 30-day pre-hearing conference limit, and 10-day pre-conference document delivery.
- Rule 38: 10-day production of subpoenaed documents or location of subpoenaed things, and five-day notices of availability/inspection.

All unqualified day periods use the Rule 1 court-day default. The new examples passed the full build and unfinished-proof/axiom guard in [CI #365](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50367274353).


## Rules 47, 48, 49A and 51

New date-level models cover Rule 47's 10-court-day security-furnishing period; Rule 48's 15/20/15/20/10-court-day taxation-review sequence; Rule 49A's 10-court-day criminal appeal notice; and Rule 51's 10-court-day hearing-notice lead time. The examples are awaiting CI verification.


## Rule 46 immovable-execution sale calendar

The 2024 Rule 46 execution-sale amendments now have explicit date models for:
- the 45-court-day minimum between service of attachment notice and sale;
- the 10-court-day period for preferent creditors and other entities to stipulate a reserve price;
- the publication window from 15 to 5 court days before sale;
- the execution creditor's 35-court-day conditions-of-sale preparation deadline;
- the 25-day interested-party amendment, 20-day sheriff settlement, 15-day inspection/service, and 10-day notice/application milestones; and
- the 24-hour notice required for an application to modify conditions of sale.

The 2026 example crosses the observed Women's Day holiday for the backward sale-preparation windows. The Rule 46 execution-sale date examples passed the full build and unfinished-proof/axiom guard in [CI #366](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50367624669).


## Rules 36, 41A, 45, 46A, 57, 68 and 70

The current model now includes:
- Rule 36 medical examination notice/objection, medical records, report notice, plaintiff/defendant expert notice and summary, joint expert minute, and plan/photograph notice/admission periods;
- Rule 41A mediation completion, post-mediation joint minute and extension notice;
- Rule 45 movable execution sale minimum period and sheriff sale notices;
- Rule 46A respondent opposition and earliest hearing date;
- Rule 57 curator/Master notice;
- Rule 68 sheriff-account taxation request; and
- Rule 70 taxation inspection, objection and hearing notice periods, with its 16 December–15 January exclusion and the three seasonal taxation exceptions.

**Known arithmetic gap:** Rule 36(8)(a)'s “within two months” expert report period is not yet date-resolved. The current date engine deliberately returns no result for month/year units until calendar-month arithmetic and month-end treatment are formalised. The day-based examples and the Rule 36/37B month/year extensions passed the full seven-module build and unfinished-proof/axiom guard in [CI #371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472).


## Calendar-month and year arithmetic

The date engine now includes Gregorian calendar-month and calendar-year addition with an explicit month-end policy. The Rule 36(8)(a) examination report deadline is modelled as two calendar months after the examination date. Rule 37B(1) is modelled as 24 calendar months from issue of summons, followed by a 30-court-day registrar notice period. Regression propositions cover short-month clamping and leap-year behaviour. The first CI attempts exposed missing explicit policy arguments in the resolver and regression theorems; these were corrected. The full seven-module build and unfinished-proof/axiom guard passed in [CI #371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472).
