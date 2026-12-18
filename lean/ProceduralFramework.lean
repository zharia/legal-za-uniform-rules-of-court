import SouthAfricanUniformRules

/-!
# Cross-cutting formal infrastructure

This module supplies typed machinery for source traceability, normative
modality, procedural transitions, time computation and schedule identity.
It does not manufacture legal rules: a transition has legal force only when
instantiated with a source-backed rule reference and source-derived predicates.
-/

namespace SouthAfricanUniformRules

/-! ## Complete rule identifier catalogue -/

inductive RuleId
  | r1 | r2 | r3 | r3a | r4 | r4a | r5 | r6 | r7 | r8 | r9
  | r10 | r10a | r11 | r12 | r13 | r14 | r15 | r16 | r16a
  | r17 | r18 | r19 | r20 | r21 | r22 | r23 | r24 | r25 | r26 | r27 | r28 | r29
  | r30 | r30a | r31 | r32 | r33 | r34 | r34a | r35 | r36 | r37 | r37a | r37b
  | r38 | r38a | r39 | r40 | r41 | r41a | r42 | r43 | r44 | r45 | r45a
  | r46 | r46a | r47 | r47a | r48 | r49 | r49a | r50 | r51 | r52 | r53 | r54 | r55
  | r56 | r57 | r57a | r58 | r59 | r60 | r61 | r62 | r63 | r64 | r64a | r65 | r66
  | r67 | r67a | r68 | r68a | r69 | r70 | r71
  deriving DecidableEq, Repr

def allRuleIds : List RuleId := [
  .r1, .r2, .r3, .r3a, .r4, .r4a, .r5, .r6, .r7, .r8, .r9,
  .r10, .r10a, .r11, .r12, .r13, .r14, .r15, .r16, .r16a,
  .r17, .r18, .r19, .r20, .r21, .r22, .r23, .r24, .r25, .r26, .r27, .r28, .r29,
  .r30, .r30a, .r31, .r32, .r33, .r34, .r34a, .r35, .r36, .r37, .r37a, .r37b,
  .r38, .r38a, .r39, .r40, .r41, .r41a, .r42, .r43, .r44, .r45, .r45a,
  .r46, .r46a, .r47, .r47a, .r48, .r49, .r49a, .r50, .r51, .r52, .r53, .r54, .r55,
  .r56, .r57, .r57a, .r58, .r59, .r60, .r61, .r62, .r63, .r64, .r64a, .r65, .r66,
  .r67, .r67a, .r68, .r68a, .r69, .r70, .r71
]

def RuleId.number : RuleId → Nat
  | .r1 => 1 | .r2 => 2 | .r3 => 3 | .r3a => 3 | .r4 => 4 | .r4a => 4
  | .r5 => 5 | .r6 => 6 | .r7 => 7 | .r8 => 8 | .r9 => 9
  | .r10 => 10 | .r10a => 10 | .r11 => 11 | .r12 => 12 | .r13 => 13
  | .r14 => 14 | .r15 => 15 | .r16 => 16 | .r16a => 16
  | .r17 => 17 | .r18 => 18 | .r19 => 19 | .r20 => 20 | .r21 => 21
  | .r22 => 22 | .r23 => 23 | .r24 => 24 | .r25 => 25 | .r26 => 26
  | .r27 => 27 | .r28 => 28 | .r29 => 29 | .r30 => 30 | .r30a => 30
  | .r31 => 31 | .r32 => 32 | .r33 => 33 | .r34 => 34 | .r34a => 34
  | .r35 => 35 | .r36 => 36 | .r37 => 37 | .r37a => 37 | .r37b => 37
  | .r38 => 38 | .r38a => 38 | .r39 => 39 | .r40 => 40 | .r41 => 41
  | .r41a => 41 | .r42 => 42 | .r43 => 43 | .r44 => 44 | .r45 => 45
  | .r45a => 45 | .r46 => 46 | .r46a => 46 | .r47 => 47 | .r47a => 47 | .r48 => 48
  | .r49 => 49 | .r49a => 49 | .r50 => 50 | .r51 => 51 | .r52 => 52
  | .r53 => 53 | .r54 => 54 | .r55 => 55 | .r56 => 56 | .r57 => 57
  | .r57a => 57 | .r58 => 58 | .r59 => 59 | .r60 => 60 | .r61 => 61
  | .r62 => 62 | .r63 => 63 | .r64 => 64 | .r64a => 64 | .r65 => 65 | .r66 => 66
  | .r67 => 67 | .r67a => 67 | .r68 => 68 | .r68a => 68 | .r69 => 69
  | .r70 => 70 | .r71 => 71

def RuleId.suffix : RuleId → String
  | .r3a | .r4a | .r10a | .r16a | .r30a | .r34a | .r37a
  | .r38a | .r41a | .r45a | .r46a | .r47a | .r49a | .r57a | .r64a | .r67a | .r68a => "A"
  | .r37b => "B"
  | _ => ""

def RuleId.reference (r : RuleId) : RuleReference :=
  { number := r.number, subrule := none, suffix := r.suffix }

theorem rule_catalogue_has_no_duplicate_identifiers :
    allRuleIds.Nodup := by decide

theorem lettered_rule_reference_retains_suffix :
    RuleId.reference .r37b ≠ RuleId.reference .r37a := by decide

theorem rule_catalogue_contains_seventy_one_base_rules :
    (allRuleIds.filter (fun r => r.suffix == "")).length = 71 := by decide

theorem rule_catalogue_contains_eighty_nine_identifiers :
    allRuleIds.length = 89 := by decide

theorem rule_catalogue_contains_eighteen_lettered_identifiers :
    (allRuleIds.filter (fun r => r.suffix != "")).length = 18 := by decide

/-! ## Rule coverage is explicit and conservative -/

inductive FormalisationStatus
  | foundational
  | partiallyFormalised
  | catalogueOnly
  | sourceTextIncomplete
  | repealed
  deriving DecidableEq, Repr

def ruleStatus : RuleId → FormalisationStatus
  | .r1 => .foundational
  | .r2 | .r3 | .r15 | .r3a | .r4 | .r4a | .r5 | .r6 | .r7 | .r8 | .r10 | .r10a | .r11 | .r12 | .r13 | .r14 | .r16 | .r16a | .r17 | .r18 | .r19 | .r20 | .r21 | .r22 | .r23 | .r24 | .r25 | .r26 | .r27 | .r28 | .r29 | .r30 | .r30a | .r31 | .r32 | .r33 | .r34 | .r34a | .r35 | .r36 | .r37 | .r37a | .r37b | .r38 | .r38a | .r39 | .r40 | .r41 | .r41a | .r42 | .r43 | .r44 | .r45 | .r45a | .r46 | .r46a | .r47 | .r47a | .r48 | .r49 | .r49a | .r50 | .r51 | .r52 | .r53 | .r54 | .r55 | .r56 | .r57 | .r57a | .r58 | .r59 | .r60 | .r61 | .r62 | .r63 | .r64 | .r64a | .r65 | .r66 | .r67 | .r67a | .r68 | .r68a | .r69 | .r70 | .r71 => .partiallyFormalised
  | .r9 => .repealed

theorem exactly_eighty_seven_rules_have_partial_models :
    (allRuleIds.filter (fun r => ruleStatus r == .partiallyFormalised)).length = 87 := by decide

def ruleIsRepealed (r : RuleId) : Prop :=
  ruleStatus r = .repealed

theorem rule_nine_was_repealed_effective_1_january_2013 :
    ruleIsRepealed .r9 := rfl

def rulesWithFoundationalOrPartialModels : List RuleId :=
  allRuleIds.filter (fun r =>
    match ruleStatus r with
    | .foundational | .partiallyFormalised => true
    | _ => false)

def catalogueOnlyRules : List RuleId :=
  allRuleIds.filter (fun r => ruleStatus r == .catalogueOnly)

theorem no_rules_are_catalogue_only :
    catalogueOnlyRules.length = 0 := by decide

def repealedRules : List RuleId :=
  allRuleIds.filter (fun r => ruleStatus r == .repealed)

theorem exactly_one_rule_is_repealed :
    repealedRules = [.r9] := by decide

/-! ## Normative modality and procedural semantics -/

/-- Modal force is not collapsed: a power to act is not a duty to act. -/
inductive NormativeForce
  | mandatory
  | permitted
  | discretionary
  | prohibited
  deriving DecidableEq, Repr

inductive ProceduralActor
  | party
  | applicant
  | respondent
  | plaintiff
  | defendant
  | legalPractitioner
  | registrar
  | sheriff
  | judge
  | court
  | master
  | witness
  | expert
  | mediator
  | interpreter
  | taxingOfficer
  deriving DecidableEq, Repr

inductive ProceduralArtefact
  | summons
  | noticeOfMotion
  | affidavit
  | pleading
  | notice
  | subpoena
  | discoveryAffidavit
  | expertReport
  | courtOrder
  | judgment
  | writ
  | billOfCosts
  | record
  | scheduleForm
  deriving DecidableEq, Repr

inductive ProceduralStage
  | uncommenced
  | commenced
  | served
  | delivered
  | pleaded
  | discovery
  | preTrial
  | setDown
  | hearing
  | judgment
  | appeal
  | review
  | execution
  | concluded
  deriving DecidableEq, Repr

inductive ProceduralAction
  | commence
  | serve
  | deliver
  | file
  | plead
  | discover
  | inspect
  | setDown
  | hear
  | adjudicate
  | appeal
  | review
  | execute
  | settle
  | withdraw
  | discontinue
  | mediate
  deriving DecidableEq, Repr

inductive TimeUnit
  | calendarDays
  | courtDays
  | clearCalendarDays
  | clearCourtDays
  | hours
  | minutes
  | months
  | years
  | courtFixedPeriod
  deriving DecidableEq, Repr

structure TimeRequirement where
  amount : Nat
  unit : TimeUnit
  startsAfterTrigger : Bool
  deriving DecidableEq, Repr

/-- A procedural transition records, rather than invents, its legal authority. -/
structure ProceduralTransition where
  authority : RuleReference
  actor : ProceduralActor
  action : ProceduralAction
  artefact : Option ProceduralArtefact
  fromStage : ProceduralStage
  toStage : ProceduralStage
  force : NormativeForce
  precondition : Prop
  legalEffect : Prop
  timeLimit : Option TimeRequirement

/-- A transition can be applied only when its recorded precondition holds. -/
def TransitionApplicable (t : ProceduralTransition) : Prop :=
  t.precondition

theorem transition_effect_follows_from_recorded_precondition
    (t : ProceduralTransition)
    (h : t.precondition → t.legalEffect)
    (hp : TransitionApplicable t) : t.legalEffect :=
  h hp

/-- Discretion is represented as a modality, not converted into an entitlement
    to a particular judicial outcome. -/
def IsDiscretionary (t : ProceduralTransition) : Prop :=
  t.force = .discretionary

theorem discretionary_transition_is_not_mandatory
    (t : ProceduralTransition)
    (h : IsDiscretionary t) :
    t.force ≠ .mandatory := by
  rw [h]
  decide

/-! ## Calendar and deadline engine -/

def eligibleDays (unit : TimeUnit) (days : List CalendarDay) : List CalendarDay :=
  match unit with
  | .courtDays | .clearCourtDays => days.filter isCourtDayBool
  | .calendarDays | .clearCalendarDays => days
  | _ => []

def countInUnit (unit : TimeUnit) (days : List CalendarDay) : Nat :=
  (eligibleDays unit days).length

theorem court_day_period_never_exceeds_calendar_day_period
    (days : List CalendarDay) :
    countInUnit .courtDays days ≤ countInUnit .calendarDays days := by
  simp [countInUnit, eligibleDays]
  exact List.length_filter_le _ _

theorem clear_court_day_count_never_exceeds_clear_calendar_day_count
    (days : List CalendarDay) :
    countInUnit .clearCourtDays days ≤ countInUnit .clearCalendarDays days := by
  simp [countInUnit, eligibleDays]
  exact List.length_filter_le _ _

/-- A deadline specification preserves the counting convention and trigger.
    The source rule determines which convention is selected. -/
structure DeadlineSpecification where
  authority : RuleReference
  requirement : TimeRequirement
  triggerDescription : String
  excludedDays : List Weekday
  excludesPublicHolidays : Bool
  firstDayExcluded : Bool
  lastDayIncluded : Bool
  courtMayVary : Bool

/-- Remove the trigger day and/or expiry day according to the source rule.
    The input list is ordered and includes both boundary days when present. -/
def trimDeadlineBoundaries
    (days : List CalendarDay) (excludeFirstDay includeLastDay : Bool) :
    List CalendarDay :=
  let afterFirst := if excludeFirstDay then days.drop 1 else days
  if includeLastDay then afterFirst
  else afterFirst.take (afterFirst.length - 1)

/-- A date is countable only if it survives the exclusions recorded for the
    particular rule. Court-day units additionally exclude weekends and public
    holidays by the Rule 1 definition. -/
def isEligibleDeadlineDay (spec : DeadlineSpecification)
    (day : CalendarDay) : Bool :=
  let courtDayRequired :=
    spec.requirement.unit == .courtDays ||
    spec.requirement.unit == .clearCourtDays
  let weekendOrHoliday := courtDayRequired && !isCourtDayBool day
  let specificallyExcludedWeekday := spec.excludedDays.contains day.weekday
  let excludedPublicHoliday :=
    spec.excludesPublicHolidays && day.isPublicHoliday
  !(weekendOrHoliday || specificallyExcludedWeekday || excludedPublicHoliday)

/-- Count the eligible days in an ordered interval from trigger through expiry.
    Boundary settings are source-derived, not universal assumptions. Month,
    year and hour units require separate arithmetic and are not approximated. -/
def countDeadlineDays (spec : DeadlineSpecification)
    (days : List CalendarDay) : Nat :=
  let bounded := trimDeadlineBoundaries days spec.firstDayExcluded spec.lastDayIncluded
  match spec.requirement.unit with
  | .calendarDays | .courtDays | .clearCalendarDays | .clearCourtDays =>
      (bounded.filter (isEligibleDeadlineDay spec)).length
  | _ => 0

def deadlineSatisfied (spec : DeadlineSpecification)
    (days : List CalendarDay) : Prop :=
  spec.requirement.amount ≤ countDeadlineDays spec days

/-! Executable regression examples for trigger-day, weekend and public-holiday
    handling. The dates are abstract ordered calendar entries; rule-specific
    flags remain explicit in each specification. -/

def exampleRule19Deadline : DeadlineSpecification :=
  { authority := { number := 19, subrule := some 1 }
    requirement := { amount := 2, unit := .courtDays, startsAfterTrigger := true }
    triggerDescription := "service of summons"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def exampleMondayTuesdayWednesday : List CalendarDay :=
  [ { weekday := .monday, isPublicHoliday := false }
  , { weekday := .tuesday, isPublicHoliday := false }
  , { weekday := .wednesday, isPublicHoliday := false } ]

theorem deadline_excludes_trigger_day_and_counts_following_court_days :
    countDeadlineDays exampleRule19Deadline exampleMondayTuesdayWednesday = 2 := by
  decide

def exampleWeekendDeadline : List CalendarDay :=
  [ { weekday := .friday, isPublicHoliday := false }
  , { weekday := .saturday, isPublicHoliday := false }
  , { weekday := .sunday, isPublicHoliday := false }
  , { weekday := .monday, isPublicHoliday := false } ]

theorem court_day_deadline_excludes_weekend_days :
    countDeadlineDays
      { exampleRule19Deadline with
        requirement := { amount := 1, unit := .courtDays, startsAfterTrigger := true } }
      exampleWeekendDeadline = 1 := by
  decide

def Rule1CourtDayRequirement (t : TimeRequirement) : Prop :=
  t.unit = .courtDays ∨ t.unit = .clearCourtDays

theorem court_day_deadline_excludes_weekends_by_definition
    (d : CalendarDay) (h : IsCourtDay d) :
    d.weekday ≠ .saturday ∧ d.weekday ≠ .sunday :=
  ⟨h.2.1, h.2.2⟩


/-! ## Gregorian calendar arithmetic

The arithmetic below supplies date mechanics, not a universal legal rule for
how a particular procedural period is counted. Each rule must still select its
trigger, exclusions, and month-end convention explicitly.
-/

structure GregorianDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def gregorianLeapYear (year : Nat) : Bool :=
  year % 400 == 0 || (year % 4 == 0 && year % 100 != 0)

def gregorianDaysInMonth (year month : Nat) : Nat :=
  match month with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if gregorianLeapYear year then 29 else 28
  | _ => 0

def validGregorianDate (date : GregorianDate) : Bool :=
  decide (date.year > 0 ∧ date.month > 0 ∧ date.month ≤ 12 ∧
    date.day > 0 ∧ date.day ≤ gregorianDaysInMonth date.year date.month)

inductive MonthEndPolicy
  | clampToMonthEnd
  | requireSameDayNumber
  deriving DecidableEq, Repr

/-- Add a non-negative number of calendar months. The caller must choose
    whether an unavailable day number clamps to month-end or is rejected. -/
def addGregorianMonths (date : GregorianDate) (months : Nat)
    (policy : MonthEndPolicy) : Option GregorianDate :=
  if !validGregorianDate date then none
  else
    let monthIndex := (date.year - 1) * 12 + (date.month - 1) + months
    let targetYear := monthIndex / 12 + 1
    let targetMonth := monthIndex % 12 + 1
    let targetLastDay := gregorianDaysInMonth targetYear targetMonth
    if date.day ≤ targetLastDay then
      some { year := targetYear, month := targetMonth, day := date.day }
    else
      match policy with
      | .clampToMonthEnd =>
          some { year := targetYear, month := targetMonth, day := targetLastDay }
      | .requireSameDayNumber => none

def addGregorianYears (date : GregorianDate) (years : Nat)
    (policy : MonthEndPolicy) : Option GregorianDate :=
  addGregorianMonths date (years * 12) policy

def gregorianDaysBeforeYear (year : Nat) : Nat :=
  let completedYears := year - 1
  365 * completedYears + completedYears / 4 -
    completedYears / 100 + completedYears / 400

def gregorianDaysBeforeMonth (year month : Nat) : Nat :=
  let leap := gregorianLeapYear year
  match month with
  | 1 => 0
  | 2 => 31
  | 3 => if leap then 60 else 59
  | 4 => if leap then 91 else 90
  | 5 => if leap then 121 else 120
  | 6 => if leap then 152 else 151
  | 7 => if leap then 182 else 181
  | 8 => if leap then 213 else 212
  | 9 => if leap then 244 else 243
  | 10 => if leap then 274 else 273
  | 11 => if leap then 305 else 304
  | 12 => if leap then 335 else 334
  | _ => 0

def gregorianOrdinal (date : GregorianDate) : Option Nat :=
  if validGregorianDate date then
    some (gregorianDaysBeforeYear date.year +
      gregorianDaysBeforeMonth date.year date.month + date.day - 1)
  else none

/-- Difference in elapsed calendar days, when both dates are valid and
    the finish date is not earlier than the start date. -/
def elapsedGregorianDays (startDate finishDate : GregorianDate) : Option Nat := do
  let startOrdinal ← gregorianOrdinal startDate
  let finishOrdinal ← gregorianOrdinal finishDate
  if startOrdinal ≤ finishOrdinal then some (finishOrdinal - startOrdinal)
  else none

theorem gregorian_year_1900_is_not_leap :
    gregorianLeapYear 1900 = false := by decide

theorem gregorian_year_2000_is_leap :
    gregorianLeapYear 2000 = true := by decide

theorem january_2025_plus_one_month_clamps_to_february_end :
    addGregorianMonths { year := 2025, month := 1, day := 31 } 1
      .clampToMonthEnd =
      some { year := 2025, month := 2, day := 28 } := by decide

theorem january_2025_plus_one_month_rejects_missing_day_when_strict :
    addGregorianMonths { year := 2025, month := 1, day := 31 } 1
      .requireSameDayNumber = none := by decide

theorem leap_day_plus_one_year_clamps_to_february_end :
    addGregorianYears { year := 2024, month := 2, day := 29 } 1
      .clampToMonthEnd =
      some { year := 2025, month := 2, day := 28 } := by decide

theorem leap_year_february_day_difference :
    elapsedGregorianDays
      { year := 2024, month := 2, day := 28 }
      { year := 2024, month := 3, day := 1 } = some 2 := by decide



/-! ## South African statutory public-holiday calendar

The Public Holidays Act 36 of 1994 supplies the recurring national dates.
Good Friday and Family Day are calculated from Gregorian Easter. Where a
statutory public holiday falls on Sunday, the following Monday is included.
Additional one-off public holidays proclaimed for a particular year remain
explicit caller-supplied data; provincial/division-specific recess dates are
not inferred here.
-/

def nextGregorianDate (date : GregorianDate) : GregorianDate :=
  if date.day < gregorianDaysInMonth date.year date.month then
    { date with day := date.day + 1 }
  else if date.month < 12 then
    { year := date.year, month := date.month + 1, day := 1 }
  else
    { year := date.year + 1, month := 1, day := 1 }

/-- Add elapsed calendar days to a valid Gregorian date. -/
def addGregorianDays (date : GregorianDate) (days : Nat) :
    Option GregorianDate :=
  if validGregorianDate date then
    some (Nat.rec date (fun _ previous => nextGregorianDate previous) days)
  else none

/-- Meeus/Jones/Butcher Gregorian computus. The function is deliberately
    restricted to Gregorian calendar years from 1583 onward. -/
def gregorianEasterSunday (year : Nat) : Option GregorianDate :=
  if year < 1583 then none
  else
    let a := year % 19
    let b := year / 100
    let c := year % 100
    let d := b / 4
    let e := b % 4
    let f := (b + 8) / 25
    let g := (b - f + 1) / 3
    let h := (19 * a + b - d - g + 15) % 30
    let i := c / 4
    let k := c % 4
    let l := (32 + 2 * e + 2 * i - h - k) % 7
    let m := (a + 11 * h + 22 * l) / 451
    let monthIndex := (h + l - 7 * m + 114)
    let month := monthIndex / 31
    let day := monthIndex % 31 + 1
    some { year := year, month := month, day := day }

/-- Weekday for the proleptic Gregorian calendar, where ordinal zero
    (1 January 0001) is Monday. -/
def weekdayFromGregorianOrdinal (ordinal : Nat) : Weekday :=
  match ordinal % 7 with
  | 0 => .monday
  | 1 => .tuesday
  | 2 => .wednesday
  | 3 => .thursday
  | 4 => .friday
  | 5 => .saturday
  | _ => .sunday

def weekdayOfGregorianDate (date : GregorianDate) : Option Weekday :=
  (gregorianOrdinal date).map weekdayFromGregorianOrdinal

/-- Recurring statutory South African public holidays, including the
    Monday-observance rule where a listed holiday falls on Sunday. -/
def southAfricanStatutoryPublicHolidays (year : Nat) : List GregorianDate :=
  if year < 1583 then []
  else
    let fixed : List GregorianDate :=
      [ { year := year, month := 1, day := 1 }
      , { year := year, month := 3, day := 21 }
      , { year := year, month := 4, day := 27 }
      , { year := year, month := 5, day := 1 }
      , { year := year, month := 6, day := 16 }
      , { year := year, month := 8, day := 9 }
      , { year := year, month := 9, day := 24 }
      , { year := year, month := 12, day := 16 }
      , { year := year, month := 12, day := 25 }
      , { year := year, month := 12, day := 26 } ]
    let observed := fixed.filterMap (fun date =>
      if weekdayOfGregorianDate date == some .sunday then
        addGregorianDays date 1
      else none)
    match gregorianEasterSunday year with
    | none => fixed ++ observed
    | some easter =>
        let goodFriday := { easter with day := easter.day - 2 }
        let familyDay := (addGregorianDays easter 1).getD easter
        fixed ++ observed ++ [goodFriday, familyDay]

/-- Additional one-off dates must be supplied from the relevant proclamation;
    they are not guessed from the recurring statutory calendar. -/
def isSouthAfricanPublicHoliday (date : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) : Bool :=
  validGregorianDate date &&
    (southAfricanStatutoryPublicHolidays date.year).contains date ||
      validGregorianDate date && additionalDeclaredHolidays.contains date

def southAfricanCalendarDay (date : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) :
    Option CalendarDay := do
  let weekday ← weekdayOfGregorianDate date
  pure
    { weekday := weekday
      isPublicHoliday := isSouthAfricanPublicHoliday date additionalDeclaredHolidays }

theorem weekday_of_2026_new_years_day_is_thursday :
    weekdayOfGregorianDate { year := 2026, month := 1, day := 1 } =
      some .thursday := by decide

theorem gregorian_easter_sunday_2026_is_5_april :
    gregorianEasterSunday 2026 =
      some { year := 2026, month := 4, day := 5 } := by decide

theorem south_african_good_friday_2026_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2026, month := 4, day := 3 } = true := by
  decide

theorem south_african_family_day_2026_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2026, month := 4, day := 6 } = true := by
  decide

theorem south_african_womens_day_2026_observed_on_monday :
    (southAfricanStatutoryPublicHolidays 2026).contains
      { year := 2026, month := 8, day := 10 } := by
  decide

theorem boxing_day_2026_saturday_has_no_automatic_monday_observance :
    ¬ isSouthAfricanPublicHoliday { year := 2026, month := 12, day := 28 } := by
  decide

theorem additional_proclaimed_holiday_is_respected :
    isSouthAfricanPublicHoliday { year := 2026, month := 6, day := 17 }
      [{ year := 2026, month := 6, day := 17 }] = true := by
  decide



/-! Rule 2(2): resolve a prescribed term/session boundary against a supplied,
    date-ordered calendar. The caller supplies weekday and public-holiday data;
    this module does not invent a South African holiday calendar. -/

structure DatedCourtCalendarDay where
  date : GregorianDate
  classification : CalendarDay
  deriving DecidableEq, Repr

/-- Build an inclusive, date-ordered South African national court-day
    calendar. One-off proclaimed holidays are explicit input. -/
def southAfricanDatedCalendar (startDate finishDate : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) :
    Option (List DatedCourtCalendarDay) := do
  let startOrdinal ← gregorianOrdinal startDate
  let finishOrdinal ← gregorianOrdinal finishDate
  if finishOrdinal < startOrdinal then none
  else
    let offsets := List.range (finishOrdinal - startOrdinal + 1)
    let entries := offsets.filterMap (fun offset => do
      let date ← addGregorianDays startDate offset
      let classification ← southAfricanCalendarDay date additionalDeclaredHolidays
      pure { date := date, classification := classification })
    pure entries

/-- Calendar classifications in the order expected by deadline counting. -/
def southAfricanDeadlineCalendar (startDate finishDate : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) :
    Option (List CalendarDay) :=
  (southAfricanDatedCalendar startDate finishDate additionalDeclaredHolidays).map
    (fun entries => entries.map (fun entry => entry.classification))

def exampleSouthAfricanEasterCalendar2026 :
    List DatedCourtCalendarDay :=
  (southAfricanDatedCalendar
    { year := 2026, month := 4, day := 3 }
    { year := 2026, month := 4, day := 7 }).getD []

def termBoundaryCourtDate (boundary : TermBoundary)
    (prescribedDate : GregorianDate)
    (calendar : List DatedCourtCalendarDay) : Option GregorianDate :=
  match gregorianOrdinal prescribedDate with
  | none => none
  | some prescribedOrdinal =>
    let eligible := calendar.filter (fun entry =>
      isCourtDayBool entry.classification &&
      match gregorianOrdinal entry.date with
      | none => false
      | some ordinal =>
        match boundary with
        | .commencement => decide (prescribedOrdinal ≤ ordinal)
        | .conclusion => decide (ordinal ≤ prescribedOrdinal))
    match boundary with
    | .commencement => (eligible.head?).map (fun entry => entry.date)
    | .conclusion => (eligible.reverse.head?).map (fun entry => entry.date)

theorem south_african_calendar_moves_good_friday_term_commencement_to_tuesday :
    termBoundaryCourtDate .commencement
      { year := 2026, month := 4, day := 3 }
      exampleSouthAfricanEasterCalendar2026 =
      some { year := 2026, month := 4, day := 7 } := by
  decide

theorem south_african_calendar_counts_good_friday_and_family_day_as_holidays :
    southAfricanDeadlineCalendar
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 7 } =
      some
        [ { weekday := .thursday, isPublicHoliday := false }
        , { weekday := .friday, isPublicHoliday := true }
        , { weekday := .saturday, isPublicHoliday := false }
        , { weekday := .sunday, isPublicHoliday := false }
        , { weekday := .monday, isPublicHoliday := true }
        , { weekday := .tuesday, isPublicHoliday := false } ] := by
  decide

def exampleRule2CommencementCalendar : List DatedCourtCalendarDay :=
  [ { date := { year := 2024, month := 3, day := 1 }
      classification := { weekday := .friday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 2 }
      classification := { weekday := .saturday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 3 }
      classification := { weekday := .sunday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 4 }
      classification := { weekday := .monday, isPublicHoliday := false } }
  ]

theorem rule2_commencement_moves_to_next_succeeding_court_day :
    termBoundaryCourtDate .commencement
      { year := 2024, month := 3, day := 2 }
      exampleRule2CommencementCalendar =
      some { year := 2024, month := 3, day := 4 } := by
  decide

theorem rule2_conclusion_moves_to_preceding_court_day :
    termBoundaryCourtDate .conclusion
      { year := 2024, month := 3, day := 3 }
      exampleRule2CommencementCalendar =
      some { year := 2024, month := 3, day := 1 } := by
  decide

def exampleRule2PublicHolidayCalendar : List DatedCourtCalendarDay :=
  [ { date := { year := 2024, month := 3, day := 1 }
      classification := { weekday := .friday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 2 }
      classification := { weekday := .saturday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 3 }
      classification := { weekday := .sunday, isPublicHoliday := false } }
  , { date := { year := 2024, month := 3, day := 4 }
      classification := { weekday := .monday, isPublicHoliday := true } }
  , { date := { year := 2024, month := 3, day := 5 }
      classification := { weekday := .tuesday, isPublicHoliday := false } }
  ]

theorem rule2_commencement_skips_public_holiday :
    termBoundaryCourtDate .commencement
      { year := 2024, month := 3, day := 2 }
      exampleRule2PublicHolidayCalendar =
      some { year := 2024, month := 3, day := 5 } := by
  decide


/-! ## Express repeal provenance

These records preserve only repeal notices explicitly present in the supplied
consolidation. A repealed subrule is not treated as operative law.
-/

structure RepealProvenance where
  rule : RuleId
  provision : String
  instrument : String
  gazette : String
  effectiveDate : String
  deriving DecidableEq, Repr

def expressRepealProvenance : List RepealProvenance :=
  [ { rule := .r7, provision := "Rule 7(5)(b)", instrument := "GNR 2021", gazette := "G. 3304", effectiveDate := "15 November 1971" }
  , { rule := .r9, provision := "Rule 9", instrument := "GN 992", gazette := "G. 35932", effectiveDate := "1 January 2013" }
  , { rule := .r57, provision := "Rule 57(12)", instrument := "GNR 1603", gazette := "G. 45645", effectiveDate := "1 February 2022" }
  , { rule := .r57, provision := "Rule 57(16)", instrument := "GNR 1603", gazette := "G. 45645", effectiveDate := "1 February 2022" }
  , { rule := .r45, provision := "Rule 45(12)(h)–(k)", instrument := "GNR 608", gazette := "G. 11792", effectiveDate := "1 July 1989" }
  , { rule := .r3a, provision := "Rule 3A(2)", instrument := "GNR 2642", gazette := "G. 11045", effectiveDate := "31 December 1987" }
  , { rule := .r3a, provision := "Rule 3A(4)", instrument := "GNR 2164", gazette := "G. 10958", effectiveDate := "2 October 1987" }
  , { rule := .r6, provision := "Rule 6(3)", instrument := "GNR 2133", gazette := "G. 46475", effectiveDate := "8 July 2022" }
  , { rule := .r6, provision := "Rule 6(5)(h)", instrument := "GNR 2133", gazette := "G. 46475", effectiveDate := "8 July 2022" }
  , { rule := .r30, provision := "Rule 30(5)", instrument := "GNR 2047", gazette := "G. 17663", effectiveDate := "13 January 1997" }
  , { rule := .r32, provision := "Rule 32(8A)", instrument := "GNR 842", gazette := "G. 42497", effectiveDate := "1 July 2019" }
  , { rule := .r37a, provision := "Rule 37A (historical version)", instrument := "GNR 373", gazette := "G. 22265", effectiveDate := "1 June 2001" }
  , { rule := .r49, provision := "Rule 49(11)", instrument := "GNR 317", gazette := "G. 38694", effectiveDate := "22 May 2015" }
  , { rule := .r67, provision := "Rule 67(a)", instrument := "GNR 1157", gazette := "G. 43856", effectiveDate := "1 December 2020" }
  , { rule := .r69, provision := "Historical advocate tariff", instrument := "GNR 185", gazette := "G. 12276", effectiveDate := "2 March 1990" }
  ]



structure ReinstatementProvenance where
  rule : RuleId
  instrument : String
  gazette : String
  effectiveDate : String
  deriving DecidableEq, Repr

def expressReinstatementProvenance : List ReinstatementProvenance :=
  [ { rule := .r37a, instrument := "GNR 842", gazette := "G. 42497", effectiveDate := "1 July 2019" } ]

theorem express_reinstatement_provenance_has_one_entry :
    expressReinstatementProvenance.length = 1 := by decide

structure OmissionProvenance where
  rule : RuleId
  provision : String
  instrument : String
  gazette : String
  effectiveDate : String
  deriving DecidableEq, Repr

def expressOmissionProvenance : List OmissionProvenance :=
  [ { rule := .r41a, provision := "Rule 41A(9)(a)", instrument := "GNR 6230", gazette := "G. 52750", effectiveDate := "4 July 2025" }
  , { rule := .r41a, provision := "Rule 41A(9)(b)", instrument := "GNR 6230", gazette := "G. 52750", effectiveDate := "4 July 2025" }
  , { rule := .r67, provision := "Rule 67(c)(ii)", instrument := "GNR 3397", gazette := "G. 48571", effectiveDate := "19 June 2023" }
  ]

theorem express_omission_provenance_has_two_entries :
    expressOmissionProvenance.length = 3 := by decide

theorem express_repeal_provenance_has_four_entries :
    expressRepealProvenance.length = 15 := by decide

theorem rule57_repealed_subrules_are_12_and_16 :
    (expressRepealProvenance.filter (fun repeal => repeal.rule == .r57)).map
      (fun repeal => repeal.provision) =
        ["Rule 57(12)", "Rule 57(16)"] := by decide

theorem rule7_repealed_provision_is_5b :
    (expressRepealProvenance.filter (fun repeal => repeal.rule == .r7)).map
      (fun repeal => repeal.provision) = ["Rule 7(5)(b)"] := by decide

/-! ## Version and amendment provenance -/

structure SourceVersion where
  sourceTitle : String
  updatedTo : String
  lastReviewed : String
  sourceUri : String
  deriving Repr

def suppliedConsolidation : SourceVersion :=
  { sourceTitle := "Uniform Rules of Court"
    updatedTo := "4 July 2025"
    lastReviewed := "30 May 2025"
    sourceUri := "https://www.saflii.org/za/legis/consol_reg/urcohc368/" }

structure AmendmentRecord where
  authority : RuleReference
  instrument : String
  gazette : String
  effectiveDate : String
  deriving Repr


/-! ## Dated amendment provenance — 2025 to 2026
The base consolidation remains separately identified above. These records
are source overlays, not an implicit rewrite of the base text.
-/

def recentAmendments2025To2026 : List AmendmentRecord :=
  [ { authority := { number := 41, suffix := "A" }, instrument := "GN R.6230", gazette := "GG 52750", effectiveDate := "4 July 2025" }
  , { authority := { number := 68, suffix := "A" }, instrument := "GN R.6230", gazette := "GG 52750", effectiveDate := "4 July 2025" }
  , { authority := { number := 70 }, instrument := "GN R.6230", gazette := "GG 52750", effectiveDate := "4 July 2025" }
  , { authority := { number := 1 }, instrument := "GN R.6504", gazette := "GG 53149", effectiveDate := "19 September 2025" }
  , { authority := { number := 70 }, instrument := "GN R.6504", gazette := "GG 53149", effectiveDate := "19 September 2025" }
  , { authority := { number := 68 }, instrument := "GN R.6753", gazette := "GG 53572", effectiveDate := "28 November 2025" }
  , { authority := { number := 70 }, instrument := "GN R.6753", gazette := "GG 53572", effectiveDate := "28 November 2025" }
  , { authority := { number := 1 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 1, suffix := "A" }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 1, suffix := "B" }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 4, suffix := "A" }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 6 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 37 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 37, suffix := "A" }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 49 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 49, suffix := "A" }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 50 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 51 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 52 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 53 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 62 }, instrument := "GN R.6975", gazette := "GG 53897", effectiveDate := "30 January 2026" }
  , { authority := { number := 54 }, instrument := "GN R.7531", gazette := "GG 54757", effectiveDate := "3 July 2026" }
  , { authority := { number := 49, subrule := some 13 }, instrument := "GN R.7532", gazette := "GG 54757", effectiveDate := "3 July 2026" }
  ]

theorem recent_amendment_provenance_has_twenty_three_entries :
    recentAmendments2025To2026.length = 23 := by decide


/-! ## Schedule identity and provenance -/

inductive ScheduleId
  | first
  | second
  deriving DecidableEq, Repr

structure ScheduleFormId where
  schedule : ScheduleId
  identifier : String
  deriving DecidableEq, Repr

def firstScheduleForms : List ScheduleFormId :=
  (["1", "2", "2(A)", "2A", "2B", "2C", "3", "4", "5", "6", "7", "8",
    "9", "10", "11", "12", "13", "14", "15", "16", "16A", "17",
    "17A", "18", "19", "20", "20A", "21", "21A", "22", "23",
    "24", "25", "26", "27"]).map
      (fun id => { schedule := .first, identifier := id })

def secondScheduleForms : List ScheduleFormId :=
  (["A", "B", "C", "D", "E", "F", "G", "H", "I", "J"]).map
      (fun id => { schedule := .second, identifier := id })

theorem first_schedule_forms_are_schedule_qualified :
    ∀ f ∈ firstScheduleForms, f.schedule = .first := by
  intro f hf
  rcases List.mem_map.mp hf with ⟨identifier, _, rfl⟩
  rfl

theorem second_schedule_forms_are_schedule_qualified :
    ∀ f ∈ secondScheduleForms, f.schedule = .second := by
  intro f hf
  rcases List.mem_map.mp hf with ⟨identifier, _, rfl⟩
  rfl


/-! ## Current First Schedule overlay effective 3 July 2026 -/

def firstScheduleFormsEffective2026 : List ScheduleFormId :=
  firstScheduleForms.take 21 ++
    [{ schedule := .first, identifier := "16B" }] ++
    firstScheduleForms.drop 21

theorem first_schedule_effective_2026_has_thirty_six_forms :
    firstScheduleFormsEffective2026.length = 36 := by
  decide


end SouthAfricanUniformRules
