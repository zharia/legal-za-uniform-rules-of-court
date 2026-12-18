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

The day-count specification controls:
- calendar days, court days, clear calendar days or clear court days;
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
- Non-day units (hours, minutes, months, years and court-fixed periods) deliberately return `none`; they are not approximated as day counts.

## Remaining work

- Associate each operative rule/subrule with an independently verified `DeadlineSpecification`, including trigger event, unit, clear-day treatment, exclusions and Rule 1 adjustment.
- Implement precise hour/minute arithmetic and court-fixed periods where required.
- Model court-ordered variations and special statutory exceptions without assuming the default Rule 1 adjustment.
- Add local-division or geographically limited holiday inputs where legally applicable.

This engine is a formal calculation mechanism, not a substitute for confirming the applicable rule's trigger and counting convention from the current Gazette text.


The date-based day-deadline engine and Rule 1 adjustment examples passed the full Lean build and unfinished-proof guard in [GitHub Actions #308](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50340371052).
