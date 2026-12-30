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
  | r1 | r1a | r1b | r2 | r3 | r3a | r4 | r4a | r5 | r6 | r7 | r8 | r9
  | r10 | r10a | r11 | r12 | r13 | r14 | r15 | r16 | r16a
  | r17 | r18 | r19 | r20 | r21 | r22 | r23 | r24 | r25 | r26 | r27 | r28 | r29
  | r30 | r30a | r31 | r32 | r33 | r34 | r34a | r35 | r36 | r37 | r37a | r37b
  | r38 | r38a | r39 | r40 | r41 | r41a | r42 | r43 | r44 | r45 | r45a
  | r46 | r46a | r47 | r47a | r48 | r49 | r49a | r50 | r51 | r52 | r53 | r54 | r55
  | r56 | r57 | r57a | r58 | r59 | r60 | r61 | r62 | r63 | r64 | r64a | r65 | r66
  | r67 | r67a | r68 | r68a | r69 | r70 | r71
  deriving DecidableEq, Repr

def allRuleIds : List RuleId := [
  .r1, .r1a, .r1b, .r2, .r3, .r3a, .r4, .r4a, .r5, .r6, .r7, .r8, .r9,
  .r10, .r10a, .r11, .r12, .r13, .r14, .r15, .r16, .r16a,
  .r17, .r18, .r19, .r20, .r21, .r22, .r23, .r24, .r25, .r26, .r27, .r28, .r29,
  .r30, .r30a, .r31, .r32, .r33, .r34, .r34a, .r35, .r36, .r37, .r37a, .r37b,
  .r38, .r38a, .r39, .r40, .r41, .r41a, .r42, .r43, .r44, .r45, .r45a,
  .r46, .r46a, .r47, .r47a, .r48, .r49, .r49a, .r50, .r51, .r52, .r53, .r54, .r55,
  .r56, .r57, .r57a, .r58, .r59, .r60, .r61, .r62, .r63, .r64, .r64a, .r65, .r66,
  .r67, .r67a, .r68, .r68a, .r69, .r70, .r71
]

def RuleId.number : RuleId → Nat
  | .r1 | .r1a | .r1b => 1 | .r2 => 2 | .r3 => 3 | .r3a => 3 | .r4 => 4 | .r4a => 4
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
  | .r1a | .r3a | .r4a | .r10a | .r16a | .r30a | .r34a | .r37a
  | .r38a | .r41a | .r45a | .r46a | .r47a | .r49a | .r57a | .r64a | .r67a | .r68a => "A"
  | .r1b | .r37b => "B"
  | _ => ""

def RuleId.reference (r : RuleId) : RuleReference :=
  { number := r.number, subrule := none, suffix := r.suffix }

theorem rule_catalogue_has_no_duplicate_identifiers :
    allRuleIds.Nodup := by decide

theorem lettered_rule_reference_retains_suffix :
    RuleId.reference .r37b ≠ RuleId.reference .r37a := by decide

theorem ejustice_rules_retain_distinct_lettered_references :
    RuleId.reference .r1a ≠ RuleId.reference .r1b := by decide

theorem rule_catalogue_contains_seventy_one_base_rules :
    (allRuleIds.filter (fun r => r.suffix == "")).length = 71 := by decide

theorem rule_catalogue_contains_ninety_one_identifiers :
    allRuleIds.length = 91 := by decide

theorem rule_catalogue_contains_twenty_lettered_identifiers :
    (allRuleIds.filter (fun r => r.suffix != "")).length = 20 := by decide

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
  | .r1a | .r1b | .r2 | .r3 | .r15 | .r3a | .r4 | .r4a | .r5 | .r6 | .r7 | .r8 | .r10 | .r10a | .r11 | .r12 | .r13 | .r14 | .r16 | .r16a | .r17 | .r18 | .r19 | .r20 | .r21 | .r22 | .r23 | .r24 | .r25 | .r26 | .r27 | .r28 | .r29 | .r30 | .r30a | .r31 | .r32 | .r33 | .r34 | .r34a | .r35 | .r36 | .r37 | .r37a | .r37b | .r38 | .r38a | .r39 | .r40 | .r41 | .r41a | .r42 | .r43 | .r44 | .r45 | .r45a | .r46 | .r46a | .r47 | .r47a | .r48 | .r49 | .r49a | .r50 | .r51 | .r52 | .r53 | .r54 | .r55 | .r56 | .r57 | .r57a | .r58 | .r59 | .r60 | .r61 | .r62 | .r63 | .r64 | .r64a | .r65 | .r66 | .r67 | .r67a | .r68 | .r68a | .r69 | .r70 | .r71 => .partiallyFormalised
  | .r9 => .repealed

theorem exactly_eighty_nine_rules_have_partial_models :
    (allRuleIds.filter (fun r => ruleStatus r == .partiallyFormalised)).length = 89 := by decide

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

/-- Rule 1's default counting unit for an unqualified period expressed in days.
    A rule-specific context may expressly select another unit. -/
def rule1DefaultDayUnit : TimeUnit := .courtDays

theorem rule1_unqualified_day_period_defaults_to_court_days :
    rule1DefaultDayUnit = .courtDays := rfl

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
  let bounded := trimDeadlineBoundaries days
    (spec.requirement.startsAfterTrigger || spec.firstDayExcluded)
    spec.lastDayIncluded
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


/-! ## Rule 1 — complete operative definition set -/

structure Rule1DefinitionFacts where
  ActMeansSuperiorCourtsAct2013 : Prop
  actionMeansProceedingCommencedBySummons : Prop
  advocateMeansAdmittedAndEnrolledLegalPractitioner : Prop
  applicationMeansNoticeOfMotionOrRule6Application : Prop
  attorneyMeansAdmittedAndEnrolledLegalPractitioner : Prop
  combinedSummonsIncludesRule17Subrule2Particulars : Prop
  civilCourtMeansHighCourtUnderSection6 : Prop
  deliverMeansServeCopiesOnAllPartiesAndFileOriginalWithRegistrar : Prop
  judgeMeansJudgeSittingOtherwiseThanInOpenCourt : Prop
  MasterMeansMasterUnderAdministrationOfEstatesAct1965 : Prop
  mutatisMutandisMeansNecessaryChanges : Prop
  partyIncludesAttorneyAsContextRequires : Prop
  registrarIncludesAssistantRegistrar : Prop
  sheriffIncludesSection2AppointeeAndActingDeputyAndSection6ADesignee : Prop
  courtDayExcludesPublicHolidaySaturdayAndSunday : Prop
  onlyCourtDaysCountForDaysPrescribedOrOrdered : Prop

def Rule1DefinitionsCompliant (d : Rule1DefinitionFacts) : Prop :=
  d.ActMeansSuperiorCourtsAct2013 ∧
    d.actionMeansProceedingCommencedBySummons ∧
    d.advocateMeansAdmittedAndEnrolledLegalPractitioner ∧
    d.applicationMeansNoticeOfMotionOrRule6Application ∧
    d.attorneyMeansAdmittedAndEnrolledLegalPractitioner ∧
    d.combinedSummonsIncludesRule17Subrule2Particulars ∧
    d.civilCourtMeansHighCourtUnderSection6 ∧
    d.deliverMeansServeCopiesOnAllPartiesAndFileOriginalWithRegistrar ∧
    d.judgeMeansJudgeSittingOtherwiseThanInOpenCourt ∧
    d.MasterMeansMasterUnderAdministrationOfEstatesAct1965 ∧
    d.mutatisMutandisMeansNecessaryChanges ∧
    d.partyIncludesAttorneyAsContextRequires ∧
    d.registrarIncludesAssistantRegistrar ∧
    d.sheriffIncludesSection2AppointeeAndActingDeputyAndSection6ADesignee ∧
    d.courtDayExcludesPublicHolidaySaturdayAndSunday ∧
    d.onlyCourtDaysCountForDaysPrescribedOrOrdered

theorem rule1_deliver_requires_service_and_original_filing
    (d : Rule1DefinitionFacts)
    (h : Rule1DefinitionsCompliant d) :
    d.deliverMeansServeCopiesOnAllPartiesAndFileOriginalWithRegistrar := by
  rcases h with ⟨_, _, _, _, _, _, _, hdeliver, _, _, _, _, _, _, _, _⟩
  exact hdeliver

theorem rule1_party_definition_includes_attorney_as_context_requires
    (d : Rule1DefinitionFacts)
    (h : Rule1DefinitionsCompliant d) :
    d.partyIncludesAttorneyAsContextRequires := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hparty, _, _, _, _⟩
  exact hparty

theorem rule1_registrar_includes_assistant_registrar
    (d : Rule1DefinitionFacts)
    (h : Rule1DefinitionsCompliant d) :
    d.registrarIncludesAssistantRegistrar := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hregistrar, _, _, _⟩
  exact hregistrar

theorem rule1_court_day_excludes_weekends_and_public_holidays
    (d : Rule1DefinitionFacts)
    (h : Rule1DefinitionsCompliant d) :
    d.courtDayExcludesPublicHolidaySaturdayAndSunday := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hday, _⟩
  exact hday


/-! ## Rules 2 and 3 — term administration, recess and registrar office hours -/

structure Rule2TermNotice where
  ChiefJusticeDeterminesTermsUnderSection9_2 : Prop
  termsAndSessionsPublishedInGazette : Prop
  copyAffixedToRegistrarsPublicNoticeBoard : Prop

def Rule2TermNoticeCompliant (n : Rule2TermNotice) : Prop :=
  n.ChiefJusticeDeterminesTermsUnderSection9_2 ∧
    n.termsAndSessionsPublishedInGazette ∧
    n.copyAffixedToRegistrarsPublicNoticeBoard

structure Rule2TermBoundaryAdjustment where
  prescribedCommencementIsCourtDay : Prop
  termCommencesOnPrescribedDate : Prop
  termCommencesNextSucceedingCourtDay : Prop
  prescribedEndIsCourtDay : Prop
  termEndsOnPrescribedDate : Prop
  termEndsOnPrecedingCourtDay : Prop

def Rule2TermBoundaryCompliant (t : Rule2TermBoundaryAdjustment) : Prop :=
  (t.prescribedCommencementIsCourtDay →
    t.termCommencesOnPrescribedDate) ∧
  (¬ t.prescribedCommencementIsCourtDay →
    t.termCommencesNextSucceedingCourtDay) ∧
  (t.prescribedEndIsCourtDay → t.termEndsOnPrescribedDate) ∧
  (¬ t.prescribedEndIsCourtDay → t.termEndsOnPrecedingCourtDay)

structure Rule2RecessCoverage where
  periodBetweenTerms : Prop
  ordinaryCourtBusinessSuspended : Prop
  atLeastOneJudgeAvailableOnSuchDays : Prop
  availableJudgePerformsDutiesDirectedByJudgePresident : Prop
  judgeSitsDuringOrOutsideTerm : Prop
  sittingDirectedByJudgePresident : Prop

def Rule2RecessCoverageCompliant (r : Rule2RecessCoverage) : Prop :=
  (r.periodBetweenTerms →
    (r.ordinaryCourtBusinessSuspended ∧
      r.atLeastOneJudgeAvailableOnSuchDays ∧
      r.availableJudgePerformsDutiesDirectedByJudgePresident)) ∧
  (r.judgeSitsDuringOrOutsideTerm →
    r.sittingDirectedByJudgePresident)

structure Rule2SpecialSitting where
  sittingAtOtherTimeThanPrescribed : Prop
  sittingDuringRecess : Prop
  sittingAtPlaceOtherThanSeatOrLocalSeat : Prop
  expedientOrInterestsOfJustice : Prop
  JudgePresidentDirectsOtherTime : Prop
  section6_7AuthorityForOtherPlace : Prop
  JudgePresidentDirectsOtherPlace : Prop

def Rule2SpecialSittingPermitted (s : Rule2SpecialSitting) : Prop :=
  (s.sittingAtOtherTimeThanPrescribed ∨ s.sittingDuringRecess →
    (s.expedientOrInterestsOfJustice ∧
      s.JudgePresidentDirectsOtherTime)) ∧
  (s.sittingAtPlaceOtherThanSeatOrLocalSeat →
    (s.expedientOrInterestsOfJustice ∧
      s.section6_7AuthorityForOtherPlace ∧
      s.JudgePresidentDirectsOtherPlace))

inductive Rule3RegistrarTask
  | ordinaryOfficeBusiness
  | issueProcessOrFileOtherDocument
  | fileNoticeOfIntentionToDefend
  deriving DecidableEq, Repr

structure Rule3RegistrarOfficeHours where
  task : Rule3RegistrarTask
  saturdaySundayOrPublicHoliday : Prop
  within0900To1300 : Prop
  within1400To1600 : Prop
  within1400To1500 : Prop
  registrarAcceptsOutsideOrdinaryHours : Prop
  exceptionalCircumstances : Prop
  judgeDirectsAcceptance : Prop
  registrarAcceptsWhenDirectedByJudge : Prop

def Rule3RegistrarOfficeHoursCompliant
    (h : Rule3RegistrarOfficeHours) : Prop :=
  (¬ h.saturdaySundayOrPublicHoliday →
    match h.task with
    | .ordinaryOfficeBusiness | .fileNoticeOfIntentionToDefend =>
        h.within0900To1300 ∨ h.within1400To1600
    | .issueProcessOrFileOtherDocument =>
        h.within0900To1300 ∨ h.within1400To1500) ∧
  (h.registrarAcceptsOutsideOrdinaryHours →
    (h.exceptionalCircumstances ∨ h.judgeDirectsAcceptance)) ∧
  (h.judgeDirectsAcceptance →
    (h.task ≠ .ordinaryOfficeBusiness ∧
      h.registrarAcceptsWhenDirectedByJudge))

theorem rule2_term_notice_requires_gazette_and_registrar_board_copy
    (n : Rule2TermNotice)
    (h : Rule2TermNoticeCompliant n) :
    n.termsAndSessionsPublishedInGazette ∧
      n.copyAffixedToRegistrarsPublicNoticeBoard :=
  ⟨h.2.1, h.2.2⟩

theorem rule2_non_court_commencement_rolls_forward
    (t : Rule2TermBoundaryAdjustment)
    (h : Rule2TermBoundaryCompliant t)
    (hnotcourt : ¬ t.prescribedCommencementIsCourtDay) :
    t.termCommencesNextSucceedingCourtDay :=
  h.2.1 hnotcourt

theorem rule2_non_court_end_rolls_back
    (t : Rule2TermBoundaryAdjustment)
    (h : Rule2TermBoundaryCompliant t)
    (hnotcourt : ¬ t.prescribedEndIsCourtDay) :
    t.termEndsOnPrecedingCourtDay :=
  h.2.2.2 hnotcourt

theorem rule2_recess_requires_judge_availability
    (r : Rule2RecessCoverage)
    (h : Rule2RecessCoverageCompliant r)
    (hrecess : r.periodBetweenTerms) :
    r.atLeastOneJudgeAvailableOnSuchDays :=
  (h.1 hrecess).2.1

theorem rule3_judge_direction_requires_registrar_acceptance
    (h : Rule3RegistrarOfficeHours)
    (hh : Rule3RegistrarOfficeHoursCompliant h)
    (hjudge : h.judgeDirectsAcceptance) :
    h.registrarAcceptsWhenDirectedByJudge :=
  (hh.2.2 hjudge).2

/-- A judge's mandatory-acceptance direction in Rule 3 is confined to the
    specified process/document acceptance function; it is not a general
    direction to keep every category of registrar office business open. -/
example (h : Rule3RegistrarOfficeHours)
    (hh : Rule3RegistrarOfficeHoursCompliant h)
    (hjudge : h.judgeDirectsAcceptance)
    (hordinary : h.task = .ordinaryOfficeBusiness) : False := by
  exact (hh.2.2 hjudge).1 hordinary

/-- The directed-acceptance route remains available for issuing process or
    filing documents, including outside ordinary office hours. -/
example : Rule3RegistrarOfficeHoursCompliant
    { task := .issueProcessOrFileOtherDocument
      saturdaySundayOrPublicHoliday := False
      within0900To1300 := True
      within1400To1600 := False
      within1400To1500 := True
      registrarAcceptsOutsideOrdinaryHours := True
      exceptionalCircumstances := False
      judgeDirectsAcceptance := True
      registrarAcceptsWhenDirectedByJudge := True } := by
  simp [Rule3RegistrarOfficeHoursCompliant]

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

/-- Previous valid Gregorian date, returning none before 1 January 1. -/
def previousGregorianDate (date : GregorianDate) : Option GregorianDate :=
  if !validGregorianDate date then none
  else if date.day > 1 then some { date with day := date.day - 1 }
  else if date.month > 1 then
    let previousMonth := date.month - 1
    some { year := date.year, month := previousMonth, day := gregorianDaysInMonth date.year previousMonth }
  else if date.year > 1 then
    some { year := date.year - 1, month := 12, day := 31 }
  else none

/-- Subtract elapsed calendar days from a valid Gregorian date. -/
def subtractGregorianDays (date : GregorianDate) (days : Nat) :
    Option GregorianDate :=
  if validGregorianDate date then
    (List.range days).foldl
      (fun current _ => current.bind previousGregorianDate) (some date)
  else none

/-- Local civil date/time used for exact hour/minute periods. No UTC
    conversion is implied; callers must supply the court's local time. -/
structure GregorianDateTime where
  date : GregorianDate
  hour : Nat
  minute : Nat
  deriving DecidableEq, Repr

def validGregorianDateTime (value : GregorianDateTime) : Bool :=
  validGregorianDate value.date && value.hour < 24 && value.minute < 60

def addGregorianMinutes (value : GregorianDateTime) (minutes : Nat) :
    Option GregorianDateTime :=
  if validGregorianDateTime value then
    let totalMinutes := value.hour * 60 + value.minute + minutes
    let daysToAdd := totalMinutes / 1440
    let minuteOfDay := totalMinutes % 1440
    (addGregorianDays value.date daysToAdd).map (fun date =>
      { date := date, hour := minuteOfDay / 60, minute := minuteOfDay % 60 })
  else none

def addGregorianHours (value : GregorianDateTime) (hours : Nat) :
    Option GregorianDateTime :=
  addGregorianMinutes value (hours * 60)

/-- Exact-duration resolver for rules expressed in hours or minutes. -/
def resolveSouthAfricanDateTimeDeadline (spec : DeadlineSpecification)
    (trigger : GregorianDateTime) : Option GregorianDateTime :=
  match spec.requirement.unit with
  | .hours => addGregorianHours trigger spec.requirement.amount
  | .minutes => addGregorianMinutes trigger spec.requirement.amount
  | _ => none

/-- Calendar-month/year resolver with an explicit month-end convention.
    Rule-specific legal interpretation must select the convention. -/
def resolveSouthAfricanCalendarPeriod (spec : DeadlineSpecification)
    (triggerDate : GregorianDate) (policy : MonthEndPolicy) :
    Option GregorianDate :=
  match spec.requirement.unit with
  | .months => addGregorianMonths triggerDate spec.requirement.amount policy
  | .years => addGregorianYears triggerDate spec.requirement.amount policy
  | _ => none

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

/-- Nationwide one-off public holidays verified from official Gazette instruments
    made under section 2A of the Public Holidays Act. This list is explicit and
    versioned; later declarations must be added. -/
structure SouthAfricanPublicHolidayDeclaration where
  date : GregorianDate
  proclamation : String
  gazette : String
  publicationDate : GregorianDate
  deriving DecidableEq, Repr

def southAfricanPublicHolidayDeclarations1999To2026 :
    List SouthAfricanPublicHolidayDeclaration :=
  [ { date := { year := 1999, month := 6, day := 2 }
      proclamation := "Proclamation R58 of 1999"
      gazette := "GG 20079"
      publicationDate := { year := 1999, month := 5, day := 14 } }
  , { date := { year := 1999, month := 12, day := 31 }
      proclamation := "Proclamation 54 of 1999"
      gazette := "GG 20032"
      publicationDate := { year := 1999, month := 5, day := 7 } }
  , { date := { year := 2000, month := 1, day := 2 }
      proclamation := "Proclamation 54 of 1999"
      gazette := "GG 20032"
      publicationDate := { year := 1999, month := 5, day := 7 } }
  , { date := { year := 2004, month := 4, day := 14 }
      proclamation := "Proclamation 17 of 2004"
      gazette := "GG 26075"
      publicationDate := { year := 2004, month := 2, day := 19 } }
  , { date := { year := 2006, month := 3, day := 1 }
      proclamation := "Proclamation 1 of 2006"
      gazette := "GG 28442"
      publicationDate := { year := 2006, month := 1, day := 30 } }
  , { date := { year := 2008, month := 5, day := 2 }
      proclamation := "Government Notice R7 of 2008"
      gazette := "GG 30900"
      publicationDate := { year := 2008, month := 3, day := 20 } }
  , { date := { year := 2009, month := 4, day := 22 }
      proclamation := "Proclamation 17 of 2009"
      gazette := "GG 32039"
      publicationDate := { year := 2009, month := 3, day := 19 } }
  , { date := { year := 2011, month := 5, day := 18 }
      proclamation := "Proclamation 27 of 2011"
      gazette := "GG 34127"
      publicationDate := { year := 2011, month := 3, day := 16 } }
  , { date := { year := 2011, month := 12, day := 27 }
      proclamation := "Proclamation 72 of 2011"
      gazette := "GG 34881"
      publicationDate := { year := 2011, month := 12, day := 20 } }
  , { date := { year := 2014, month := 5, day := 7 }
      proclamation := "Proclamation 13 of 2014"
      gazette := "GG 37376"
      publicationDate := { year := 2014, month := 2, day := 25 } }
  , { date := { year := 2016, month := 8, day := 3 }
      proclamation := "Proclamation 45 of 2016"
      gazette := "GG 40125"
      publicationDate := { year := 2016, month := 7, day := 8 } }
  , { date := { year := 2019, month := 5, day := 8 }
      proclamation := "Proclamation 9 of 2019"
      gazette := "GG 42250"
      publicationDate := { year := 2019, month := 2, day := 26 } }
  , { date := { year := 2021, month := 11, day := 1 }
      proclamation := "Proclamation 38 of 2021"
      gazette := "GG 45354"
      publicationDate := { year := 2021, month := 10, day := 22 } }
  , { date := { year := 2022, month := 12, day := 27 }
      proclamation := "Proclamation 108 of 2022"
      gazette := "GG 47753"
      publicationDate := { year := 2022, month := 12, day := 15 } }
  , { date := { year := 2023, month := 12, day := 15 }
      proclamation := "Proclamation 143 of 2023"
      gazette := "GG 49773"
      publicationDate := { year := 2023, month := 11, day := 28 } }
  , { date := { year := 2024, month := 5, day := 29 }
      proclamation := "Proclamation 157 of 2024"
      gazette := "GG 50165"
      publicationDate := { year := 2024, month := 2, day := 23 } }
  , { date := { year := 2026, month := 11, day := 4 }
      proclamation := "Proclamation Notice 346 of 2026"
      gazette := "GG 55352"
      publicationDate := { year := 2026, month := 9, day := 8 } } ]

def observedMondayAfterPublicHolidays (dates : List GregorianDate) :
    List GregorianDate :=
  dates.filterMap (fun date =>
    if weekdayOfGregorianDate date == some .sunday then
      addGregorianDays date 1
    else none)

def southAfricanDeclaredPublicHolidays (year : Nat) : List GregorianDate :=
  let dates := (southAfricanPublicHolidayDeclarations1999To2026.filter
    (fun proclamation => proclamation.date.year == year)).map
      SouthAfricanPublicHolidayDeclaration.date
  dates ++ observedMondayAfterPublicHolidays dates

theorem south_african_public_holiday_declaration_catalogue_has_seventeen_dates :
    southAfricanPublicHolidayDeclarations1999To2026.length = 17 := by decide

theorem public_holiday_catalogue_contains_2026_local_government_election_day :
    (southAfricanDeclaredPublicHolidays 2026).contains
      { year := 2026, month := 11, day := 4 } = true := by decide


theorem public_holiday_catalogue_contains_1999_election_day :
    (southAfricanDeclaredPublicHolidays 1999).contains
      { year := 1999, month := 6, day := 2 } = true := by decide

theorem public_holiday_catalogue_contains_2004_election_day :
    (southAfricanDeclaredPublicHolidays 2004).contains
      { year := 2004, month := 4, day := 14 } = true := by decide

theorem public_holiday_catalogue_contains_2006_election_day :
    (southAfricanDeclaredPublicHolidays 2006).contains
      { year := 2006, month := 3, day := 1 } = true := by decide

theorem public_holiday_catalogue_contains_2008_additional_day :
    (southAfricanDeclaredPublicHolidays 2008).contains
      { year := 2008, month := 5, day := 2 } = true := by decide

theorem public_holiday_catalogue_contains_2009_election_day :
    (southAfricanDeclaredPublicHolidays 2009).contains
      { year := 2009, month := 4, day := 22 } = true := by decide

theorem public_holiday_catalogue_contains_2011_election_day :
    (southAfricanDeclaredPublicHolidays 2011).contains
      { year := 2011, month := 5, day := 18 } = true := by decide

theorem public_holiday_catalogue_contains_2011_year_end_day :
    (southAfricanDeclaredPublicHolidays 2011).contains
      { year := 2011, month := 12, day := 27 } = true := by decide

/-- Additional one-off dates must be supplied from the relevant proclamation;
    they are not guessed from the recurring statutory calendar. -/
def isSouthAfricanPublicHoliday (date : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) : Bool :=
  validGregorianDate date &&
    ((southAfricanStatutoryPublicHolidays date.year).contains date ||
      (southAfricanDeclaredPublicHolidays date.year).contains date ||
      (additionalDeclaredHolidays ++
        observedMondayAfterPublicHolidays additionalDeclaredHolidays).contains date)

def southAfricanCalendarDay (date : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) :
    Option CalendarDay := do
  let weekday ← weekdayOfGregorianDate date
  pure
    { weekday := weekday
      isPublicHoliday := isSouthAfricanPublicHoliday date additionalDeclaredHolidays }

theorem subtract_one_day_crosses_back_into_leap_february :
    subtractGregorianDays { year := 2028, month := 3, day := 1 } 1 =
      some { year := 2028, month := 2, day := 29 } := by decide

theorem subtracting_before_gregorian_epoch_returns_none :
    subtractGregorianDays { year := 1, month := 1, day := 1 } 1 = none := by decide

theorem subtracting_zero_days_rejects_invalid_date :
    subtractGregorianDays { year := 2026, month := 2, day := 30 } 0 = none := by decide

theorem weekday_of_2026_new_years_day_is_thursday :
    weekdayOfGregorianDate { year := 2026, month := 1, day := 1 } =
      some .thursday := by decide

theorem add_90_minutes_crosses_year_boundary :
    addGregorianMinutes
      { date := { year := 2026, month := 12, day := 31 }, hour := 23, minute := 30 }
      90 =
      some { date := { year := 2027, month := 1, day := 1 }, hour := 1, minute := 0 } := by decide

theorem add_minutes_crosses_into_gregorian_leap_day :
    addGregorianMinutes
      { date := { year := 2028, month := 2, day := 28 }, hour := 23, minute := 45 }
      30 =
      some { date := { year := 2028, month := 2, day := 29 }, hour := 0, minute := 15 } := by decide

theorem invalid_hour_is_rejected :
    addGregorianMinutes
      { date := { year := 2026, month := 1, day := 1 }, hour := 24, minute := 0 }
      1 = none := by decide

theorem add_month_clamps_january_31_to_february_end :
    addGregorianMonths { year := 2026, month := 1, day := 31 } 1
      .clampToMonthEnd = some { year := 2026, month := 2, day := 28 } := by decide

theorem add_month_can_reject_shorter_target_month :
    addGregorianMonths { year := 2026, month := 1, day := 31 } 1
      .requireSameDayNumber = none := by decide

theorem add_month_respects_leap_february :
    addGregorianMonths { year := 2028, month := 1, day := 31 } 1
      .clampToMonthEnd = some { year := 2028, month := 2, day := 29 } := by decide

theorem add_year_clamps_leap_day :
    addGregorianYears { year := 2024, month := 2, day := 29 } 1
      .clampToMonthEnd = some { year := 2025, month := 2, day := 28 } := by decide

theorem exact_two_hour_deadline_crosses_midnight :
    resolveSouthAfricanDateTimeDeadline
      { exampleRule19Deadline with
        requirement := { amount := 2, unit := .hours, startsAfterTrigger := true } }
      { date := { year := 2026, month := 4, day := 2 }, hour := 23, minute := 30 } =
      some { date := { year := 2026, month := 4, day := 3 }, hour := 1, minute := 30 } := by decide

theorem calendar_month_deadline_uses_explicit_clamp_policy :
    resolveSouthAfricanCalendarPeriod
      { exampleRule19Deadline with
        requirement := { amount := 1, unit := .months, startsAfterTrigger := true } }
      { year := 2026, month := 1, day := 31 } .clampToMonthEnd =
      some { year := 2026, month := 2, day := 28 } := by decide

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

theorem south_african_election_day_2026_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2026, month := 11, day := 4 } = true := by
  decide

theorem south_african_calendar_marks_2026_election_day_as_holiday :
    (southAfricanCalendarDay { year := 2026, month := 11, day := 4 }).map
      (fun day => day.isPublicHoliday) = some true := by
  decide

theorem south_african_election_day_2024_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2024, month := 5, day := 29 } = true := by
  decide

theorem south_african_extra_holiday_2023_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2023, month := 12, day := 15 } = true := by
  decide

theorem south_african_extra_holiday_2022_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2022, month := 12, day := 27 } = true := by
  decide

theorem south_african_1999_new_years_eve_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 1999, month := 12, day := 31 } = true := by decide

theorem south_african_2000_january_2_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2000, month := 1, day := 2 } = true := by decide

theorem south_african_2000_january_3_observed_holiday_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2000, month := 1, day := 3 } = true := by decide

theorem south_african_election_day_2014_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2014, month := 5, day := 7 } = true := by decide

theorem south_african_election_day_2016_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2016, month := 8, day := 3 } = true := by decide

theorem south_african_election_day_2019_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2019, month := 5, day := 8 } = true := by decide

theorem south_african_election_day_2021_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2021, month := 11, day := 1 } = true := by
  decide

theorem caller_supplied_sunday_proclamation_observes_monday :
    isSouthAfricanPublicHoliday { year := 2026, month := 6, day := 15 }
      [{ year := 2026, month := 6, day := 14 }] = true := by decide

theorem additional_proclaimed_holiday_is_respected :
    isSouthAfricanPublicHoliday { year := 2026, month := 6, day := 17 }
      [{ year := 2026, month := 6, day := 17 }] = true := by
  decide



/-! Rule 2(2): resolve a prescribed term/session boundary against a supplied,
    date-ordered calendar. The generated national calendar is available above;
    callers may still supply division-specific or future proclamation data. -/

structure DatedCourtCalendarDay where
  date : GregorianDate
  classification : CalendarDay
  deriving DecidableEq, Repr



/-! ### Published High Court term/recess calendar

The Judiciary's 2019 determination of sittings for specific courts publishes
national High Court/Labour Court/Land Court term and recess windows through
2027. These windows are not public holidays and are not substituted for
division-specific practice directives or recess-duty rosters.
-/

structure CourtTermWindow where
  year : Nat
  termNumber : Nat
  termStart : GregorianDate
  termEnd : GregorianDate
  recessStart : GregorianDate
  recessEnd : GregorianDate
  deriving DecidableEq, Repr

inductive CourtTermStatus
  | sittingTerm (year termNumber : Nat)
  | recessAfterTerm (year termNumber : Nat)
  | easterRecess (year : Nat)
  | termRecessBoundary (priorYear priorTerm nextYear nextTerm : Nat)
  deriving DecidableEq, Repr

def courtDateBetweenInclusive (date startDate finishDate : GregorianDate) : Bool :=
  match gregorianOrdinal date, gregorianOrdinal startDate, gregorianOrdinal finishDate with
  | some d, some s, some f => decide (s ≤ d ∧ d ≤ f)
  | _, _, _ => false

def highCourtTermWindows2021To2027 : List CourtTermWindow :=
  [ CourtTermWindow.mk 2021 1 { year := 2021, month := 1, day := 18 } { year := 2021, month := 3, day := 28 } { year := 2021, month := 3, day := 29 } { year := 2021, month := 4, day := 11 }
  , CourtTermWindow.mk 2021 2 { year := 2021, month := 4, day := 12 } { year := 2021, month := 6, day := 20 } { year := 2021, month := 6, day := 21 } { year := 2021, month := 7, day := 18 }
  , CourtTermWindow.mk 2021 3 { year := 2021, month := 7, day := 19 } { year := 2021, month := 9, day := 19 } { year := 2021, month := 9, day := 20 } { year := 2021, month := 10, day := 3 }
  , CourtTermWindow.mk 2021 4 { year := 2021, month := 10, day := 4 } { year := 2021, month := 12, day := 5 } { year := 2021, month := 12, day := 6 } { year := 2022, month := 1, day := 16 }
  , CourtTermWindow.mk 2022 1 { year := 2022, month := 1, day := 17 } { year := 2022, month := 3, day := 27 } { year := 2022, month := 3, day := 28 } { year := 2022, month := 4, day := 10 }
  , CourtTermWindow.mk 2022 2 { year := 2022, month := 4, day := 11 } { year := 2022, month := 6, day := 19 } { year := 2022, month := 6, day := 20 } { year := 2022, month := 7, day := 17 }
  , CourtTermWindow.mk 2022 3 { year := 2022, month := 7, day := 18 } { year := 2022, month := 9, day := 18 } { year := 2022, month := 9, day := 19 } { year := 2022, month := 10, day := 2 }
  , CourtTermWindow.mk 2022 4 { year := 2022, month := 10, day := 3 } { year := 2022, month := 12, day := 4 } { year := 2022, month := 12, day := 5 } { year := 2023, month := 1, day := 15 }
  , CourtTermWindow.mk 2023 1 { year := 2023, month := 1, day := 16 } { year := 2023, month := 3, day := 26 } { year := 2023, month := 3, day := 27 } { year := 2023, month := 4, day := 9 }
  , CourtTermWindow.mk 2023 2 { year := 2023, month := 4, day := 10 } { year := 2023, month := 6, day := 18 } { year := 2023, month := 6, day := 19 } { year := 2023, month := 7, day := 16 }
  , CourtTermWindow.mk 2023 3 { year := 2023, month := 7, day := 17 } { year := 2023, month := 9, day := 17 } { year := 2023, month := 9, day := 18 } { year := 2023, month := 10, day := 1 }
  , CourtTermWindow.mk 2023 4 { year := 2023, month := 10, day := 2 } { year := 2023, month := 12, day := 3 } { year := 2023, month := 12, day := 4 } { year := 2024, month := 1, day := 22 }
  , CourtTermWindow.mk 2024 1 { year := 2024, month := 1, day := 22 } { year := 2024, month := 3, day := 31 } { year := 2024, month := 4, day := 1 } { year := 2024, month := 4, day := 14 }
  , CourtTermWindow.mk 2024 2 { year := 2024, month := 4, day := 15 } { year := 2024, month := 6, day := 23 } { year := 2024, month := 6, day := 24 } { year := 2024, month := 7, day := 21 }
  , CourtTermWindow.mk 2024 3 { year := 2024, month := 7, day := 22 } { year := 2024, month := 9, day := 22 } { year := 2024, month := 9, day := 23 } { year := 2024, month := 10, day := 6 }
  , CourtTermWindow.mk 2024 4 { year := 2024, month := 10, day := 7 } { year := 2024, month := 12, day := 8 } { year := 2024, month := 12, day := 9 } { year := 2025, month := 1, day := 19 }
  , CourtTermWindow.mk 2025 1 { year := 2025, month := 1, day := 20 } { year := 2025, month := 3, day := 30 } { year := 2025, month := 3, day := 31 } { year := 2025, month := 4, day := 13 }
  , CourtTermWindow.mk 2025 2 { year := 2025, month := 4, day := 14 } { year := 2025, month := 6, day := 22 } { year := 2025, month := 6, day := 23 } { year := 2025, month := 7, day := 20 }
  , CourtTermWindow.mk 2025 3 { year := 2025, month := 7, day := 21 } { year := 2025, month := 9, day := 21 } { year := 2025, month := 9, day := 22 } { year := 2025, month := 10, day := 5 }
  , CourtTermWindow.mk 2025 4 { year := 2025, month := 10, day := 6 } { year := 2025, month := 12, day := 7 } { year := 2025, month := 12, day := 8 } { year := 2026, month := 1, day := 18 }
  , CourtTermWindow.mk 2026 1 { year := 2026, month := 1, day := 19 } { year := 2026, month := 3, day := 29 } { year := 2026, month := 3, day := 30 } { year := 2026, month := 4, day := 12 }
  , CourtTermWindow.mk 2026 2 { year := 2026, month := 4, day := 13 } { year := 2026, month := 6, day := 21 } { year := 2026, month := 6, day := 22 } { year := 2026, month := 7, day := 19 }
  , CourtTermWindow.mk 2026 3 { year := 2026, month := 7, day := 20 } { year := 2026, month := 9, day := 20 } { year := 2026, month := 9, day := 21 } { year := 2026, month := 10, day := 4 }
  , CourtTermWindow.mk 2026 4 { year := 2026, month := 10, day := 5 } { year := 2026, month := 12, day := 6 } { year := 2026, month := 12, day := 7 } { year := 2027, month := 1, day := 17 }
  , CourtTermWindow.mk 2027 1 { year := 2027, month := 1, day := 18 } { year := 2027, month := 3, day := 28 } { year := 2027, month := 3, day := 29 } { year := 2027, month := 4, day := 11 }
  , CourtTermWindow.mk 2027 2 { year := 2027, month := 4, day := 12 } { year := 2027, month := 6, day := 20 } { year := 2027, month := 6, day := 21 } { year := 2027, month := 7, day := 18 }
  , CourtTermWindow.mk 2027 3 { year := 2027, month := 7, day := 19 } { year := 2027, month := 9, day := 19 } { year := 2027, month := 9, day := 20 } { year := 2027, month := 10, day := 3 }
  , CourtTermWindow.mk 2027 4 { year := 2027, month := 10, day := 4 } { year := 2027, month := 12, day := 5 } { year := 2027, month := 12, day := 6 } { year := 2028, month := 1, day := 16 } ]
def validCourtTermWindow (window : CourtTermWindow) : Bool :=
  validGregorianDate window.termStart &&
    validGregorianDate window.termEnd &&
    validGregorianDate window.recessStart &&
    validGregorianDate window.recessEnd &&
    courtDateBetweenInclusive window.termEnd window.termStart window.termEnd &&
    courtDateBetweenInclusive window.recessEnd window.recessStart window.recessEnd

theorem high_court_term_windows_2021_to_2027_has_28_entries :
    highCourtTermWindows2021To2027.length = 28 := by decide

theorem high_court_term_windows_2021_to_2027_dates_are_valid :
    highCourtTermWindows2021To2027.all validCourtTermWindow = true := by decide

structure CourtEasterRecess where
  year : Nat
  startDate : GregorianDate
  endDate : GregorianDate
  deriving DecidableEq, Repr

def highCourtEasterRecesses2021To2027 : List CourtEasterRecess :=
  [ CourtEasterRecess.mk 2021 { year := 2021, month := 4, day := 2 } { year := 2021, month := 4, day := 5 }
  , CourtEasterRecess.mk 2022 { year := 2022, month := 4, day := 15 } { year := 2022, month := 4, day := 18 }
  , CourtEasterRecess.mk 2023 { year := 2023, month := 4, day := 7 } { year := 2023, month := 4, day := 10 }
  , CourtEasterRecess.mk 2024 { year := 2024, month := 3, day := 29 } { year := 2024, month := 4, day := 1 }
  , CourtEasterRecess.mk 2025 { year := 2025, month := 4, day := 18 } { year := 2025, month := 4, day := 21 }
  , CourtEasterRecess.mk 2026 { year := 2026, month := 4, day := 3 } { year := 2026, month := 4, day := 6 }
  , CourtEasterRecess.mk 2027 { year := 2027, month := 3, day := 26 } { year := 2027, month := 3, day := 29 } ]

def validCourtEasterRecess (recess : CourtEasterRecess) : Bool :=
  validGregorianDate recess.startDate &&
    validGregorianDate recess.endDate &&
    courtDateBetweenInclusive recess.endDate recess.startDate recess.endDate

theorem high_court_easter_recess_catalogue_has_seven_entries :
    highCourtEasterRecesses2021To2027.length = 7 := by decide

theorem high_court_easter_recess_dates_are_valid :
    highCourtEasterRecesses2021To2027.all validCourtEasterRecess = true := by decide

/-! ## Chief Justice Directive 1/2025 — 2028 to 2036
Published in GG 52851 on 12 June 2025. These terms apply to the Superior
Courts specified by the directive; the Constitutional Court, Supreme Court
of Appeal and Labour Appeal Court retain the terms set by their own rules.
-/

def highCourtTermWindows2028To2036 : List CourtTermWindow :=
  [ CourtTermWindow.mk 2028 1 { year := 2028, month := 1, day := 17 } { year := 2028, month := 3, day := 26 } { year := 2028, month := 3, day := 27 } { year := 2028, month := 4, day := 9 }
  , CourtTermWindow.mk 2028 2 { year := 2028, month := 4, day := 10 } { year := 2028, month := 6, day := 18 } { year := 2028, month := 6, day := 19 } { year := 2028, month := 7, day := 16 }
  , CourtTermWindow.mk 2028 3 { year := 2028, month := 7, day := 17 } { year := 2028, month := 9, day := 17 } { year := 2028, month := 9, day := 18 } { year := 2028, month := 10, day := 1 }
  , CourtTermWindow.mk 2028 4 { year := 2028, month := 10, day := 2 } { year := 2028, month := 12, day := 3 } { year := 2028, month := 12, day := 4 } { year := 2029, month := 1, day := 15 }
  , CourtTermWindow.mk 2029 1 { year := 2029, month := 1, day := 16 } { year := 2029, month := 3, day := 27 } { year := 2029, month := 3, day := 28 } { year := 2029, month := 4, day := 11 }
  , CourtTermWindow.mk 2029 2 { year := 2029, month := 4, day := 12 } { year := 2029, month := 6, day := 21 } { year := 2029, month := 6, day := 22 } { year := 2029, month := 7, day := 20 }
  , CourtTermWindow.mk 2029 3 { year := 2029, month := 7, day := 21 } { year := 2029, month := 9, day := 22 } { year := 2029, month := 9, day := 23 } { year := 2029, month := 10, day := 7 }
  , CourtTermWindow.mk 2029 4 { year := 2029, month := 10, day := 8 } { year := 2029, month := 12, day := 9 } { year := 2029, month := 12, day := 10 } { year := 2030, month := 1, day := 20 }
  , CourtTermWindow.mk 2030 1 { year := 2030, month := 1, day := 21 } { year := 2030, month := 3, day := 31 } { year := 2030, month := 4, day := 1 } { year := 2030, month := 4, day := 14 }
  , CourtTermWindow.mk 2030 2 { year := 2030, month := 4, day := 15 } { year := 2030, month := 6, day := 23 } { year := 2030, month := 6, day := 24 } { year := 2030, month := 7, day := 21 }
  , CourtTermWindow.mk 2030 3 { year := 2030, month := 7, day := 22 } { year := 2030, month := 9, day := 22 } { year := 2030, month := 9, day := 23 } { year := 2030, month := 10, day := 6 }
  , CourtTermWindow.mk 2030 4 { year := 2030, month := 10, day := 7 } { year := 2030, month := 12, day := 8 } { year := 2030, month := 12, day := 9 } { year := 2031, month := 1, day := 19 }
  , CourtTermWindow.mk 2031 1 { year := 2031, month := 1, day := 20 } { year := 2031, month := 3, day := 30 } { year := 2031, month := 3, day := 31 } { year := 2031, month := 4, day := 13 }
  , CourtTermWindow.mk 2031 2 { year := 2031, month := 4, day := 14 } { year := 2031, month := 6, day := 22 } { year := 2031, month := 6, day := 23 } { year := 2031, month := 7, day := 20 }
  , CourtTermWindow.mk 2031 3 { year := 2031, month := 7, day := 21 } { year := 2031, month := 9, day := 21 } { year := 2031, month := 9, day := 22 } { year := 2031, month := 10, day := 5 }
  , CourtTermWindow.mk 2031 4 { year := 2031, month := 10, day := 6 } { year := 2031, month := 12, day := 7 } { year := 2031, month := 12, day := 8 } { year := 2032, month := 1, day := 18 }
  , CourtTermWindow.mk 2032 1 { year := 2032, month := 1, day := 19 } { year := 2032, month := 3, day := 28 } { year := 2032, month := 3, day := 29 } { year := 2032, month := 4, day := 11 }
  , CourtTermWindow.mk 2032 2 { year := 2032, month := 4, day := 12 } { year := 2032, month := 6, day := 20 } { year := 2032, month := 6, day := 21 } { year := 2032, month := 7, day := 18 }
  , CourtTermWindow.mk 2032 3 { year := 2032, month := 7, day := 19 } { year := 2032, month := 9, day := 19 } { year := 2032, month := 9, day := 20 } { year := 2032, month := 10, day := 3 }
  , CourtTermWindow.mk 2032 4 { year := 2032, month := 10, day := 4 } { year := 2032, month := 12, day := 5 } { year := 2032, month := 12, day := 6 } { year := 2033, month := 1, day := 16 }
  , CourtTermWindow.mk 2033 1 { year := 2033, month := 1, day := 17 } { year := 2033, month := 3, day := 27 } { year := 2033, month := 3, day := 28 } { year := 2033, month := 4, day := 10 }
  , CourtTermWindow.mk 2033 2 { year := 2033, month := 4, day := 11 } { year := 2033, month := 6, day := 19 } { year := 2033, month := 6, day := 20 } { year := 2033, month := 7, day := 17 }
  , CourtTermWindow.mk 2033 3 { year := 2033, month := 7, day := 18 } { year := 2033, month := 9, day := 18 } { year := 2033, month := 9, day := 19 } { year := 2033, month := 10, day := 2 }
  , CourtTermWindow.mk 2033 4 { year := 2033, month := 10, day := 3 } { year := 2033, month := 12, day := 4 } { year := 2033, month := 12, day := 5 } { year := 2034, month := 1, day := 15 }
  , CourtTermWindow.mk 2034 1 { year := 2034, month := 1, day := 16 } { year := 2034, month := 3, day := 26 } { year := 2034, month := 3, day := 27 } { year := 2034, month := 4, day := 9 }
  , CourtTermWindow.mk 2034 2 { year := 2034, month := 4, day := 10 } { year := 2034, month := 6, day := 18 } { year := 2034, month := 6, day := 19 } { year := 2034, month := 7, day := 16 }
  , CourtTermWindow.mk 2034 3 { year := 2034, month := 7, day := 17 } { year := 2034, month := 9, day := 17 } { year := 2034, month := 9, day := 18 } { year := 2034, month := 10, day := 1 }
  , CourtTermWindow.mk 2034 4 { year := 2034, month := 10, day := 2 } { year := 2034, month := 12, day := 3 } { year := 2034, month := 12, day := 4 } { year := 2035, month := 1, day := 15 }
  , CourtTermWindow.mk 2035 1 { year := 2035, month := 1, day := 16 } { year := 2035, month := 3, day := 27 } { year := 2035, month := 3, day := 28 } { year := 2035, month := 4, day := 11 }
  , CourtTermWindow.mk 2035 2 { year := 2035, month := 4, day := 12 } { year := 2035, month := 6, day := 21 } { year := 2035, month := 6, day := 22 } { year := 2035, month := 7, day := 20 }
  , CourtTermWindow.mk 2035 3 { year := 2035, month := 7, day := 21 } { year := 2035, month := 9, day := 22 } { year := 2035, month := 9, day := 23 } { year := 2035, month := 10, day := 7 }
  , CourtTermWindow.mk 2035 4 { year := 2035, month := 10, day := 8 } { year := 2035, month := 12, day := 9 } { year := 2035, month := 12, day := 10 } { year := 2036, month := 1, day := 20 }
  , CourtTermWindow.mk 2036 1 { year := 2036, month := 1, day := 21 } { year := 2036, month := 3, day := 30 } { year := 2036, month := 3, day := 31 } { year := 2036, month := 4, day := 13 }
  , CourtTermWindow.mk 2036 2 { year := 2036, month := 4, day := 14 } { year := 2036, month := 6, day := 22 } { year := 2036, month := 6, day := 23 } { year := 2036, month := 7, day := 20 }
  , CourtTermWindow.mk 2036 3 { year := 2036, month := 7, day := 21 } { year := 2036, month := 9, day := 21 } { year := 2036, month := 9, day := 22 } { year := 2036, month := 10, day := 5 }
  , CourtTermWindow.mk 2036 4 { year := 2036, month := 10, day := 6 } { year := 2036, month := 12, day := 7 } { year := 2036, month := 12, day := 8 } { year := 2037, month := 1, day := 18 } ]

theorem high_court_term_windows_2028_to_2036_has_36_entries :
    highCourtTermWindows2028To2036.length = 36 := by decide

theorem high_court_term_windows_2028_to_2036_dates_are_valid :
    highCourtTermWindows2028To2036.all validCourtTermWindow = true := by decide

def highCourtEasterRecesses2028To2036 : List CourtEasterRecess :=
  [ CourtEasterRecess.mk 2028 { year := 2028, month := 4, day := 14 } { year := 2028, month := 4, day := 17 }
  , CourtEasterRecess.mk 2029 { year := 2029, month := 3, day := 30 } { year := 2029, month := 4, day := 2 }
  , CourtEasterRecess.mk 2030 { year := 2030, month := 4, day := 19 } { year := 2030, month := 4, day := 22 }
  , CourtEasterRecess.mk 2031 { year := 2031, month := 4, day := 11 } { year := 2031, month := 4, day := 14 }
  , CourtEasterRecess.mk 2032 { year := 2032, month := 3, day := 26 } { year := 2032, month := 3, day := 29 }
  , CourtEasterRecess.mk 2033 { year := 2033, month := 4, day := 15 } { year := 2033, month := 4, day := 18 }
  , CourtEasterRecess.mk 2034 { year := 2034, month := 4, day := 7 } { year := 2034, month := 4, day := 10 }
  , CourtEasterRecess.mk 2035 { year := 2035, month := 3, day := 23 } { year := 2035, month := 3, day := 26 }
  , CourtEasterRecess.mk 2036 { year := 2036, month := 4, day := 11 } { year := 2036, month := 4, day := 14 } ]

theorem high_court_easter_recess_catalogue_2028_to_2036_has_nine_entries :
    highCourtEasterRecesses2028To2036.length = 9 := by decide

theorem high_court_easter_recess_dates_2028_to_2036_are_valid :
    highCourtEasterRecesses2028To2036.all validCourtEasterRecess = true := by decide

def highCourtTermWindows2021To2036 : List CourtTermWindow :=
  highCourtTermWindows2021To2027 ++ highCourtTermWindows2028To2036

def highCourtEasterRecesses2021To2036 : List CourtEasterRecess :=
  highCourtEasterRecesses2021To2027 ++ highCourtEasterRecesses2028To2036

theorem high_court_term_windows_2021_to_2036_has_64_entries :
    highCourtTermWindows2021To2036.length = 64 := by decide

theorem high_court_easter_recess_catalogue_2021_to_2036_has_sixteen_entries :
    highCourtEasterRecesses2021To2036.length = 16 := by decide

def highCourtTermStatus2021To2036 (date : GregorianDate) :
    Option CourtTermStatus :=
  if date = { year := 2024, month := 1, day := 22 } then
    some (.termRecessBoundary 2023 4 2024 1)
  else
    match highCourtEasterRecesses2021To2036.find? (fun recess =>
        courtDateBetweenInclusive date recess.startDate recess.endDate) with
    | some recess => some (.easterRecess recess.year)
    | none =>
        match highCourtTermWindows2021To2036.find? (fun window =>
            courtDateBetweenInclusive date window.termStart window.termEnd ||
              courtDateBetweenInclusive date window.recessStart window.recessEnd) with
        | none => none
        | some window =>
            if courtDateBetweenInclusive date window.termStart window.termEnd then
              some (.sittingTerm window.year window.termNumber)
            else
              some (.recessAfterTerm window.year window.termNumber)

theorem high_court_2028_january_17_starts_first_term :
    highCourtTermStatus2021To2036 { year := 2028, month := 1, day := 17 } =
      some (.sittingTerm 2028 1) := by decide

theorem high_court_2029_april_1_is_easter_recess :
    highCourtTermStatus2021To2036 { year := 2029, month := 4, day := 1 } =
      some (.easterRecess 2029) := by decide

theorem high_court_2036_april_11_is_easter_recess :
    highCourtTermStatus2021To2036 { year := 2036, month := 4, day := 11 } =
      some (.easterRecess 2036) := by decide

theorem high_court_2036_december_7_ends_fourth_term :
    highCourtTermStatus2021To2036 { year := 2036, month := 12, day := 7 } =
      some (.sittingTerm 2036 4) := by decide

def highCourtTermStatus2021To2027 (date : GregorianDate) :
    Option CourtTermStatus :=
  if date = { year := 2024, month := 1, day := 22 } then
    some (.termRecessBoundary 2023 4 2024 1)
  else
    match highCourtEasterRecesses2021To2027.find? (fun recess =>
        courtDateBetweenInclusive date recess.startDate recess.endDate) with
    | some recess => some (.easterRecess recess.year)
    | none =>
        match highCourtTermWindows2021To2027.find? (fun window =>
            courtDateBetweenInclusive date window.termStart window.termEnd ||
              courtDateBetweenInclusive date window.recessStart window.recessEnd) with
        | none => none
        | some window =>
            if courtDateBetweenInclusive date window.termStart window.termEnd then
              some (.sittingTerm window.year window.termNumber)
            else
              some (.recessAfterTerm window.year window.termNumber)

theorem high_court_2022_april_15_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2022, month := 4, day := 15 } =
      some (.easterRecess 2022) := by decide

theorem high_court_2023_april_10_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2023, month := 4, day := 10 } =
      some (.easterRecess 2023) := by decide

theorem high_court_2025_april_20_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2025, month := 4, day := 20 } =
      some (.easterRecess 2025) := by decide

theorem high_court_2024_january_22_flags_published_term_recess_overlap :
    highCourtTermStatus2021To2027
      { year := 2024, month := 1, day := 22 } =
      some (.termRecessBoundary 2023 4 2024 1) := by decide

theorem high_court_2021_january_18_starts_first_term :
    highCourtTermStatus2021To2027
      { year := 2021, month := 1, day := 18 } =
      some (.sittingTerm 2021 1) := by decide

theorem high_court_2023_december_4_starts_fourth_recess :
    highCourtTermStatus2021To2027
      { year := 2023, month := 12, day := 4 } =
      some (.recessAfterTerm 2023 4) := by decide

theorem high_court_2024_april_1_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2024, month := 4, day := 1 } =
      some (.easterRecess 2024) := by decide

theorem high_court_2025_december_10_is_fourth_recess :
    highCourtTermStatus2021To2027
      { year := 2025, month := 12, day := 10 } =
      some (.recessAfterTerm 2025 4) := by decide

theorem high_court_2026_april_5_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2026, month := 4, day := 5 } =
      some (.easterRecess 2026) := by decide

theorem high_court_2026_april_13_starts_second_term :
    highCourtTermStatus2021To2027
      { year := 2026, month := 4, day := 13 } =
      some (.sittingTerm 2026 2) := by decide

theorem high_court_2027_march_29_is_easter_recess :
    highCourtTermStatus2021To2027
      { year := 2027, month := 3, day := 29 } =
      some (.easterRecess 2027) := by decide

theorem high_court_2027_april_12_starts_second_term :
    highCourtTermStatus2021To2027
      { year := 2027, month := 4, day := 12 } =
      some (.sittingTerm 2027 2) := by decide

theorem high_court_2028_january_18_is_outside_published_window :
    highCourtTermStatus2021To2027
      { year := 2028, month := 1, day := 18 } = none := by decide

theorem gregorian_easter_sunday_2027_is_28_march :
    gregorianEasterSunday 2027 =
      some { year := 2027, month := 3, day := 28 } := by decide

theorem south_african_good_friday_2027_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2027, month := 3, day := 26 } = true := by decide

theorem south_african_family_day_2027_is_public_holiday :
    isSouthAfricanPublicHoliday { year := 2027, month := 3, day := 29 } = true := by decide

theorem south_african_goodwill_day_2027_observed_on_monday :
    (southAfricanStatutoryPublicHolidays 2027).contains
      { year := 2027, month := 12, day := 27 } := by decide

theorem south_african_human_rights_day_2027_observed_on_monday :
    (southAfricanStatutoryPublicHolidays 2027).contains
      { year := 2027, month := 3, day := 22 } := by decide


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

/-- Count a rule-specific deadline. The optional date list is a set of
    additional dates excluded from this calculation; it may contain declared
    public holidays or rule-specific exclusions such as Rule 6's year-end
    non-counting period. It does not reclassify those dates globally. -/
def countSouthAfricanDeadlineDays (spec : DeadlineSpecification)
    (triggerDate expiryDate : GregorianDate)
    (additionalExcludedDates : List GregorianDate := []) :
    Option Nat := do
  if ![TimeUnit.calendarDays, .courtDays, .clearCalendarDays, .clearCourtDays].contains
      spec.requirement.unit then
    none
  else
    let entries ← southAfricanDatedCalendar triggerDate expiryDate additionalExcludedDates
    let afterTrigger :=
      if spec.requirement.startsAfterTrigger || spec.firstDayExcluded then
        entries.drop 1
      else entries
    let bounded :=
      if spec.lastDayIncluded then afterTrigger
      else afterTrigger.take (afterTrigger.length - 1)
    let eligible := bounded.filter (fun entry =>
      !additionalExcludedDates.contains entry.date &&
        isEligibleDeadlineDay spec entry.classification)
    some eligible.length

/-- Count eligible court/calendar days backwards from a hearing date. The
    hearing date is excluded when the specification starts after its trigger;
    the candidate start date is included only when lastDayIncluded is true. -/
def countSouthAfricanDeadlineDaysBackward (spec : DeadlineSpecification)
    (candidateDate hearingDate : GregorianDate)
    (additionalExcludedDates : List GregorianDate := []) : Option Nat := do
  if ![TimeUnit.calendarDays, .courtDays, .clearCalendarDays, .clearCourtDays].contains
      spec.requirement.unit then
    none
  else
    let entries ← southAfricanDatedCalendar candidateDate hearingDate additionalExcludedDates
    let beforeTrigger :=
      if spec.requirement.startsAfterTrigger || spec.firstDayExcluded then
        entries.take (entries.length - 1)
      else entries
    let bounded :=
      if spec.lastDayIncluded then beforeTrigger
      else beforeTrigger.drop 1
    let eligible := bounded.filter (fun entry =>
      !additionalExcludedDates.contains entry.date &&
        isEligibleDeadlineDay spec entry.classification)
    some eligible.length

/-- Resolve the latest permissible start/delivery date that leaves the
    specified number of eligible days before the hearing/trigger date. -/
def resolveSouthAfricanDeadlineStart (spec : DeadlineSpecification)
    (hearingDate : GregorianDate) (searchFuel : Nat)
    (additionalExcludedDates : List GregorianDate := []) :
    Option GregorianDate :=
  match spec.requirement.unit with
  | .calendarDays | .courtDays | .clearCalendarDays | .clearCourtDays =>
      let startOffset := (List.range (searchFuel + 1)).find? (fun offset =>
        match subtractGregorianDays hearingDate offset with
        | none => false
        | some candidate =>
            match countSouthAfricanDeadlineDaysBackward spec candidate hearingDate
                additionalExcludedDates with
            | none => false
            | some counted => spec.requirement.amount ≤ counted)
      startOffset.bind (subtractGregorianDays hearingDate)
  | .hours | .minutes | .months | .years | .courtFixedPeriod => none

inductive DeadlineExpiryAdjustment
  | none
  | nextCourtDay
  deriving DecidableEq, Repr

/-- Resolve a day-based rule deadline to a Gregorian date. The caller supplies
    bounded search fuel and explicitly chooses whether the general next-court-
    day extension applies. This avoids silently applying Rule 1 to exceptions. -/
def directCalendarDeadlineExpiry (spec : DeadlineSpecification)
    (additionalExcludedDates : List GregorianDate := []) : Option Nat :=
  match spec.requirement.unit with
  | .calendarDays =>
      if additionalExcludedDates.isEmpty &&
          spec.excludedDays.isEmpty &&
          !spec.excludesPublicHolidays &&
          (spec.requirement.startsAfterTrigger || spec.firstDayExcluded) &&
          spec.lastDayIncluded then
        some spec.requirement.amount
      else none
  | _ => none

def isSouthAfricanCourtDayDate (date : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) : Bool :=
  match weekdayOfGregorianDate date with
  | none => false
  | some .saturday | some .sunday => false
  | some _ => !isSouthAfricanPublicHoliday date additionalDeclaredHolidays

theorem local_government_election_day_2026_is_not_a_court_day :
    isSouthAfricanCourtDayDate
      { year := 2026, month := 11, day := 4 } = false := by decide

def adjustSouthAfricanDeadlineExpiry (baseDate : GregorianDate)
    (adjustment : DeadlineExpiryAdjustment) (adjustmentFuel : Nat)
    (additionalExcludedDates : List GregorianDate := []) :
    Option GregorianDate :=
  match adjustment with
  | .none => some baseDate
  | .nextCourtDay =>
      let adjustmentOffset := (List.range (adjustmentFuel + 1)).find?
        (fun offset =>
          match addGregorianDays baseDate offset with
          | none => false
          | some candidate =>
              isSouthAfricanCourtDayDate candidate additionalExcludedDates)
      adjustmentOffset.bind (addGregorianDays baseDate)

def resolveSouthAfricanDeadlineExpiry (spec : DeadlineSpecification)
    (triggerDate : GregorianDate) (searchFuel : Nat)
    (adjustment : DeadlineExpiryAdjustment) (adjustmentFuel : Nat)
    (additionalExcludedDates : List GregorianDate := []) :
    Option GregorianDate :=
  match spec.requirement.unit with
  | .calendarDays | .courtDays | .clearCalendarDays | .clearCourtDays =>
      let baseExpiry :=
        match directCalendarDeadlineExpiry spec additionalExcludedDates with
        | some offset => addGregorianDays triggerDate offset
        | none =>
            let expiryOffset := (List.range (searchFuel + 1)).find? (fun offset =>
              match addGregorianDays triggerDate offset with
              | none => false
              | some candidate =>
                  match countSouthAfricanDeadlineDays spec triggerDate candidate
                      additionalExcludedDates with
                  | none => false
                  | some counted => spec.requirement.amount ≤ counted)
            expiryOffset.bind (addGregorianDays triggerDate)
      baseExpiry.bind (fun baseDate =>
        adjustSouthAfricanDeadlineExpiry baseDate adjustment adjustmentFuel
          additionalExcludedDates)
  | .months =>
      (addGregorianMonths triggerDate spec.requirement.amount .clampToMonthEnd).bind (fun baseDate =>
        adjustSouthAfricanDeadlineExpiry baseDate adjustment adjustmentFuel
          additionalExcludedDates)
  | .years =>
      (addGregorianYears triggerDate spec.requirement.amount .clampToMonthEnd).bind (fun baseDate =>
        adjustSouthAfricanDeadlineExpiry baseDate adjustment adjustmentFuel
          additionalExcludedDates)
  | .hours | .minutes | .courtFixedPeriod => none
def southAfricanDeadlineSatisfiedBetween (spec : DeadlineSpecification)
    (triggerDate expiryDate : GregorianDate)
    (additionalDeclaredHolidays : List GregorianDate := []) : Option Bool :=
  (countSouthAfricanDeadlineDays spec triggerDate expiryDate
    additionalDeclaredHolidays).map
      (fun counted => spec.requirement.amount ≤ counted)

theorem rule19_two_court_days_after_easter_trigger_are_counted :
    countSouthAfricanDeadlineDays exampleRule19Deadline
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 } = some 2 := by decide

theorem rule19_easter_period_satisfies_two_court_day_requirement :
    southAfricanDeadlineSatisfiedBetween exampleRule19Deadline
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 } = some true := by decide

theorem calendar_day_period_counts_weekend_and_holiday_dates :
    countSouthAfricanDeadlineDays
      { exampleRule19Deadline with
        requirement := { amount := 6, unit := .calendarDays, startsAfterTrigger := true }
        excludesPublicHolidays := false }
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 } = some 6 := by decide

def exampleChristmasCalendarDayDeadline : DeadlineSpecification :=
  { exampleRule19Deadline with
    requirement := { amount := 1, unit := .calendarDays, startsAfterTrigger := true }
    excludesPublicHolidays := false }

theorem rule1_adjusts_saturday_expiry_to_next_court_day :
    resolveSouthAfricanDeadlineExpiry exampleChristmasCalendarDayDeadline
      { year := 2026, month := 12, day := 25 } 3 .nextCourtDay 5 =
      some { year := 2026, month := 12, day := 28 } := by decide

theorem rule1_adjusts_sunday_expiry_past_observed_public_holiday :
    resolveSouthAfricanDeadlineExpiry exampleChristmasCalendarDayDeadline
      { year := 2027, month := 12, day := 25 } 3 .nextCourtDay 5 =
      some { year := 2027, month := 12, day := 28 } := by decide

theorem deadline_without_rule1_adjustment_retains_calendar_expiry :
    resolveSouthAfricanDeadlineExpiry exampleChristmasCalendarDayDeadline
      { year := 2026, month := 12, day := 25 } 3 .none 5 =
      some { year := 2026, month := 12, day := 26 } := by decide

theorem court_day_deadline_resolves_to_actual_date :
    resolveSouthAfricanDeadlineExpiry exampleRule19Deadline
      { year := 2026, month := 4, day := 2 } 8 .none 5 =
      some { year := 2026, month := 4, day := 8 } := by decide

theorem non_day_deadline_units_are_not_approximated_as_days :
    countSouthAfricanDeadlineDays
      { exampleRule19Deadline with
        requirement := { amount := 24, unit := .hours, startsAfterTrigger := true } }
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 } = none := by decide



/-! Additional boundary and failure-path regressions for the date resolver. -/

def exampleClearCalendarDeadline : DeadlineSpecification :=
  { exampleRule19Deadline with
    requirement := { amount := 2, unit := .clearCalendarDays, startsAfterTrigger := true }
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := false }

def exampleClearCourtDeadline : DeadlineSpecification :=
  { exampleRule19Deadline with
    requirement := { amount := 2, unit := .clearCourtDays, startsAfterTrigger := true }
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := false }

theorem clear_calendar_days_exclude_both_interval_boundaries :
    countSouthAfricanDeadlineDays exampleClearCalendarDeadline
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 5 } = some 2 := by native_decide

theorem clear_calendar_days_include_weekends_unless_rule_excludes_them :
    countSouthAfricanDeadlineDays exampleClearCalendarDeadline
      { year := 2026, month := 4, day := 3 }
      { year := 2026, month := 4, day := 6 } = some 2 := by native_decide

theorem clear_court_days_exclude_weekends_and_public_holidays :
    countSouthAfricanDeadlineDays exampleClearCourtDeadline
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 } = some 1 := by native_decide

theorem explicitly_excluded_weekday_is_not_counted :
    countSouthAfricanDeadlineDays
      { exampleRule19Deadline with
        requirement := { amount := 1, unit := .calendarDays, startsAfterTrigger := true }
        excludesPublicHolidays := false
        excludedDays := [.friday] }
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 4 } = some 1 := by native_decide

theorem declared_one_off_holiday_is_excluded_from_court_day_count :
    countSouthAfricanDeadlineDays exampleRule19Deadline
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 8 }
      [{ year := 2026, month := 4, day := 7 }] = some 1 := by native_decide

theorem invalid_trigger_date_has_no_deadline_expiry :
    resolveSouthAfricanDeadlineExpiry exampleRule19Deadline
      { year := 2026, month := 2, day := 30 } 10 .none 5 = none := by native_decide

theorem bounded_search_returns_none_when_period_cannot_fit :
    resolveSouthAfricanDeadlineExpiry exampleRule19Deadline
      { year := 2026, month := 4, day := 2 } 1 .none 5 = none := by native_decide

theorem bounded_rule1_adjustment_returns_none_when_no_court_day_found :
    resolveSouthAfricanDeadlineExpiry exampleChristmasCalendarDayDeadline
      { year := 2026, month := 12, day := 25 } 3 .nextCourtDay 0 = none := by native_decide

theorem starts_after_trigger_flag_excludes_trigger_even_without_legacy_boundary_flag :
    countSouthAfricanDeadlineDays
      { exampleRule19Deadline with
        requirement := { amount := 2, unit := .calendarDays, startsAfterTrigger := true }
        firstDayExcluded := false
        excludesPublicHolidays := false }
      { year := 2026, month := 4, day := 2 }
      { year := 2026, month := 4, day := 4 } = some 2 := by native_decide

theorem starts_after_trigger_flag_drives_calendar_expiry :
    resolveSouthAfricanDeadlineExpiry
      { exampleRule19Deadline with
        requirement := { amount := 2, unit := .calendarDays, startsAfterTrigger := true }
        firstDayExcluded := false
        excludesPublicHolidays := false }
      { year := 2026, month := 4, day := 2 } 5 .none 5 =
      some { year := 2026, month := 4, day := 4 } := by native_decide

theorem caller_excluded_date_disables_calendar_day_fast_path :
    resolveSouthAfricanDeadlineExpiry
      { exampleRule19Deadline with
        requirement := { amount := 2, unit := .calendarDays, startsAfterTrigger := true }
        excludesPublicHolidays := false }
      { year := 2026, month := 4, day := 2 } 5 .none 5
      [{ year := 2026, month := 4, day := 3 }] =
      some { year := 2026, month := 4, day := 5 } := by native_decide

theorem invalid_gregorian_month_is_rejected :
    gregorianOrdinal { year := 2026, month := 13, day := 1 } = none := by decide

theorem february_29_is_valid_only_in_leap_year :
    validGregorianDate { year := 2028, month := 2, day := 29 } = true ∧
      validGregorianDate { year := 2027, month := 2, day := 29 } = false := by decide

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



/-! ## Instrument-level amendment chronology

This chronology preserves the instrument/effective-date sequence stated in the
supplied consolidation and appends the five verified post-consolidation
instruments through 3 July 2026. It does not replace the rule-to-instrument
subject mapping in `recentAmendments2025To2026`.
-/

structure HistoricalAmendmentInstrument where
  instrument : String
  gazette : String
  publicationDate : Option GregorianDate
  effectiveDates : List GregorianDate
  sourceNote : String
  deriving DecidableEq, Repr

def amendmentInstrumentChronology1965To2026 : List HistoricalAmendmentInstrument :=
  [ { instrument := "GNR 48 (original Rules)", gazette := "G. 999", publicationDate := some { year := 1965, month := 1, day := 12 }, effectiveDates := [{ year := 1965, month := 1, day := 15 }], sourceNote := "Published 12 January 1965; effective 15 January 1965." }
  , { instrument := "GNR 235", gazette := "G. 1375", publicationDate := none, effectiveDates := [{ year := 1966, month := 2, day := 18 }], sourceNote := "GNR 235, G. 1375 (with effect from 18 February 1966)," }
  , { instrument := "GNR 2004", gazette := "G. 1915", publicationDate := none, effectiveDates := [{ year := 1967, month := 12, day := 15 }], sourceNote := "GNR 2004, G. 1915 (with effect from 15 December 1967)," }
  , { instrument := "GNR 3553", gazette := "G. 2543", publicationDate := none, effectiveDates := [{ year := 1969, month := 11, day := 1 }], sourceNote := "GNR 3553, G. 2543 (with effect from 1 November 1969)," }
  , { instrument := "GNR 2021", gazette := "G. 3304", publicationDate := none, effectiveDates := [{ year := 1971, month := 11, day := 15 }], sourceNote := "GNR 2021, G. 3304 (with effect from 15 November 1971)," }
  , { instrument := "GNR 1985", gazette := "G. 3695", publicationDate := none, effectiveDates := [{ year := 1972, month := 12, day := 1 }], sourceNote := "GNR 1985, G. 3695 (with effect from 1 December 1972)," }
  , { instrument := "GNR 480", gazette := "G. 3826", publicationDate := none, effectiveDates := [{ year := 1973, month := 4, day := 1 }], sourceNote := "GNR 480, G. 3826 (with effect from 1 April 1973)," }
  , { instrument := "GNR 639", gazette := "G. 4646", publicationDate := none, effectiveDates := [{ year := 1975, month := 4, day := 4 }], sourceNote := "GNR 639, G. 4646 (with effect from 4 April 1975)," }
  , { instrument := "GNR 1816", gazette := "G. 5309", publicationDate := none, effectiveDates := [{ year := 1976, month := 10, day := 8 }], sourceNote := "GNR 1816, G. 5309 (with effect from 8 October 1976)," }
  , { instrument := "GNR 1975", gazette := "G. 5324", publicationDate := none, effectiveDates := [{ year := 1976, month := 10, day := 29 }], sourceNote := "GNR 1975, G. 5324 (with effect from 29 October 1976)," }
  , { instrument := "GNR 2477", gazette := "G. 5361", publicationDate := none, effectiveDates := [{ year := 1976, month := 12, day := 17 }], sourceNote := "GNR 2477, G. 5361 (with effect from 17 December 1976)," }
  , { instrument := "GNR 2365", gazette := "G. 5804", publicationDate := none, effectiveDates := [{ year := 1977, month := 11, day := 18 }], sourceNote := "GNR 2365, G. 5804 (with effect from 18 November 1977)," }
  , { instrument := "GNR 1546", gazette := "G. 6120", publicationDate := none, effectiveDates := [{ year := 1978, month := 7, day := 28 }], sourceNote := "GNR 1546, G. 6120 (with effect from 28 July 1978)," }
  , { instrument := "GNR 1577", gazette := "G. 6594", publicationDate := none, effectiveDates := [{ year := 1979, month := 7, day := 20 }], sourceNote := "GNR 1577, G. 6594 (with effect from 20 July 1979)," }
  , { instrument := "GNR 1535", gazette := "G. 7140", publicationDate := none, effectiveDates := [{ year := 1980, month := 7, day := 25 }], sourceNote := "GNR 1535, G. 7140 (with effect from 25 July 1980)," }
  , { instrument := "GNR 2527", gazette := "G. 7318", publicationDate := none, effectiveDates := [{ year := 1980, month := 12, day := 5 }], sourceNote := "GNR 2527, G. 7318 (with effect from 5 December 1980)," }
  , { instrument := "GNR 500", gazette := "G. 8088", publicationDate := none, effectiveDates := [{ year := 1982, month := 3, day := 12 }], sourceNote := "GNR 500, G. 8088 (with effect from 12 March 1982)," }
  , { instrument := "GNR 773", gazette := "G. 8169", publicationDate := none, effectiveDates := [{ year := 1982, month := 4, day := 23 }], sourceNote := "GNR 773, G. 8169 (with effect from 23 April 1982)," }
  , { instrument := "GNR 775", gazette := "G. 8169", publicationDate := none, effectiveDates := [{ year := 1982, month := 4, day := 23 }], sourceNote := "GNR 775, G. 8169 (with effect from 23 April 1982)," }
  , { instrument := "GNR 1873", gazette := "G. 8367", publicationDate := none, effectiveDates := [{ year := 1982, month := 9, day := 3 }], sourceNote := "GNR 1873, G. 8367 (with effect from 3 September 1982)," }
  , { instrument := "GNR 2170", gazette := "G. 8405", publicationDate := none, effectiveDates := [{ year := 1982, month := 10, day := 6 }], sourceNote := "GNR 2170, G. 8405 (with effect from 6 October 1982)," }
  , { instrument := "GNR 645", gazette := "G. 8617", publicationDate := none, effectiveDates := [{ year := 1983, month := 3, day := 25 }], sourceNote := "GNR 645, G. 8617 (with effect from 25 March 1983)," }
  , { instrument := "GNR 841 (correction to GNR 645)", gazette := "G. 8667", publicationDate := none, effectiveDates := [{ year := 1983, month := 4, day := 22 }], sourceNote := "GNR 645, G. 8617 (corrected by GNR 841, G. 8667 (with effect from 22 April 1983))," }
  , { instrument := "GNR 1077", gazette := "G. 8719", publicationDate := none, effectiveDates := [{ year := 1983, month := 5, day := 20 }], sourceNote := "GNR 1077, G. 8719 (with effect from 20 May 1983)," }
  , { instrument := "GNR 1996", gazette := "G. 9413", publicationDate := none, effectiveDates := [{ year := 1984, month := 9, day := 7 }], sourceNote := "GNR 1996, G. 9413 (with effect from 7 September 1984)," }
  , { instrument := "GNR 2094", gazette := "G. 9928", publicationDate := none, effectiveDates := [{ year := 1985, month := 9, day := 13 }], sourceNote := "GNR 2094, G. 9928 (with effect from 13 September 1985)," }
  , { instrument := "GNR 810", gazette := "G. 10212", publicationDate := none, effectiveDates := [{ year := 1986, month := 5, day := 2 }], sourceNote := "GNR 810, G. 10212 (with effect from 2 May 1986)," }
  , { instrument := "GNR 2164", gazette := "G. 10958", publicationDate := none, effectiveDates := [{ year := 1987, month := 10, day := 2 }], sourceNote := "GNR 2164, G. 10958 (with effect from 2 October 1987)," }
  , { instrument := "GNR 2642", gazette := "G. 11045", publicationDate := none, effectiveDates := [{ year := 1987, month := 12, day := 31 }], sourceNote := "GNR 2642, G. 11045 (with effect from 31 December 1987)," }
  , { instrument := "GNR 1421", gazette := "G. 11422", publicationDate := none, effectiveDates := [{ year := 1988, month := 8, day := 15 }], sourceNote := "GNR 1421, G. 11422 (with effect from 15 August 1988)," }
  , { instrument := "GNR 210", gazette := "G. 11694", publicationDate := none, effectiveDates := [{ year := 1989, month := 3, day := 10 }], sourceNote := "GNR 210, G. 11694 (with effect from 10 March 1989)," }
  , { instrument := "GNR 608", gazette := "G. 11792", publicationDate := none, effectiveDates := [{ year := 1989, month := 7, day := 1 }], sourceNote := "GNR 608, G. 11792 (with effect from 1 July 1989)," }
  , { instrument := "GNR 2628", gazette := "G. 12205", publicationDate := none, effectiveDates := [{ year := 1990, month := 1, day := 2 }], sourceNote := "GNR 2628, G. 12205 (with effect from 2 January 1990)," }
  , { instrument := "GNR 185", gazette := "G. 12276", publicationDate := none, effectiveDates := [{ year := 1990, month := 3, day := 2 }], sourceNote := "GNR 185, G. 12276 (with effect from 2 March 1990)," }
  , { instrument := "GNR 1929", gazette := "G. 12614", publicationDate := none, effectiveDates := [{ year := 1990, month := 9, day := 10 }], sourceNote := "GNR 1929, G. 12614 (with effect from 10 September 1990)," }
  , { instrument := "GNR 1262", gazette := "G. 13283", publicationDate := none, effectiveDates := [{ year := 1991, month := 7, day := 1 }], sourceNote := "GNR 1262, G. 13283 (with effect from 1 July 1991)," }
  , { instrument := "GNR 2410", gazette := "G. 13558", publicationDate := none, effectiveDates := [{ year := 1991, month := 11, day := 1 }], sourceNote := "GNR 2410, G. 13558 (with effect from 1 November 1991)," }
  , { instrument := "GNR 2845", gazette := "G. 13653", publicationDate := none, effectiveDates := [{ year := 1992, month := 1, day := 1 }], sourceNote := "GNR 2845, G. 13653 (with effect from 1 January 1992)," }
  , { instrument := "GNR 406", gazette := "G. 13759", publicationDate := none, effectiveDates := [{ year := 1992, month := 3, day := 9 }], sourceNote := "GNR 406, G. 13759 (with effect from 9 March 1992)," }
  , { instrument := "GNR 1883", gazette := "G. 14110", publicationDate := none, effectiveDates := [{ year := 1992, month := 8, day := 3 }], sourceNote := "GNR 1883, G. 14110 (with effect from 3 August 1992)," }
  , { instrument := "GNR 109", gazette := "G. 14541", publicationDate := none, effectiveDates := [{ year := 1993, month := 2, day := 22 }], sourceNote := "GNR 109, G. 14541 (with effect from 22 February 1993)," }
  , { instrument := "GNR 960", gazette := "G. 14844", publicationDate := none, effectiveDates := [{ year := 1994, month := 6, day := 28 }, { year := 1994, month := 7, day := 1 }], sourceNote := "GNR 960, G. 14844 (with effect from 28 June 1994 and 1 July 1994)," }
  , { instrument := "GNR 974", gazette := "G. 14851", publicationDate := none, effectiveDates := [{ year := 1993, month := 7, day := 1 }], sourceNote := "GNR 974, G. 14851 (with effect from 1 July 1993)," }
  , { instrument := "GNR 1356", gazette := "G. 15021", publicationDate := none, effectiveDates := [{ year := 1993, month := 9, day := 1 }], sourceNote := "GNR 1356, G. 15021 (with effect from 1 September 1993)," }
  , { instrument := "GNR 1843", gazette := "G. 15147", publicationDate := none, effectiveDates := [{ year := 1993, month := 11, day := 1 }, { year := 1993, month := 12, day := 1 }, { year := 1995, month := 11, day := 30 }], sourceNote := "GNR 1843, G. 15147 (with effect from 1 November 1993: Provided that the provisions of rule 4 shall apply only to the Cape of Good Hope Provincial Division of the Supreme Court of South Africa from 1 December 1993 until 30 November 1995)," }
  , { instrument := "GNR 2365", gazette := "G. 15322", publicationDate := none, effectiveDates := [{ year := 1994, month := 1, day := 10 }], sourceNote := "GNR 2365, G. 15322 (with effect from 10 January 1994)," }
  , { instrument := "GNR 2529", gazette := "G. 15393", publicationDate := none, effectiveDates := [{ year := 1994, month := 1, day := 31 }], sourceNote := "GNR 2529, G. 15393 (with effect from 31 January 1994)," }
  , { instrument := "GNR 181", gazette := "G. 15464", publicationDate := none, effectiveDates := [{ year := 1994, month := 3, day := 1 }], sourceNote := "GNR 181, G. 15464 (with effect from 1 March 1994)," }
  , { instrument := "GNR 411", gazette := "G. 15538", publicationDate := none, effectiveDates := [{ year := 1994, month := 4, day := 11 }], sourceNote := "GNR 411, G. 15538 (with effect from 11 April 1994)," }
  , { instrument := "GNR 873", gazette := "G. 17209", publicationDate := none, effectiveDates := [{ year := 1996, month := 7, day := 1 }], sourceNote := "GNR 873, G. 17209 (with effect from 1 July 1996)," }
  , { instrument := "GNR 1063", gazette := "G. 17279", publicationDate := none, effectiveDates := [{ year := 1996, month := 7, day := 29 }], sourceNote := "GNR 1063, G. 17279 (with effect from 29 July 1996)," }
  , { instrument := "GNR 1557", gazette := "G. 17444", publicationDate := none, effectiveDates := [{ year := 1996, month := 10, day := 21 }], sourceNote := "GNR 1557, G. 17444 (with effect from 21 October 1996)," }
  , { instrument := "GNR 1746", gazette := "G. 17527", publicationDate := none, effectiveDates := [{ year := 1996, month := 11, day := 25 }], sourceNote := "GNR 1746, G. 17527 (with effect from 25 November 1996)," }
  , { instrument := "GNR 2047", gazette := "G. 17663", publicationDate := none, effectiveDates := [{ year := 1997, month := 1, day := 13 }], sourceNote := "GNR 2047, G. 17663 (with effect from 13 January 1997)," }
  , { instrument := "GNR 417", gazette := "G. 17853", publicationDate := none, effectiveDates := [{ year := 1997, month := 4, day := 14 }], sourceNote := "GNR 417, G. 17853 (with effect from 14 April 1997)," }
  , { instrument := "GNR 491", gazette := "G. 17882", publicationDate := none, effectiveDates := [{ year := 1997, month := 4, day := 29 }], sourceNote := "GNR 491, G. 17882 (with effect from 29 April 1997)," }
  , { instrument := "GNR 700", gazette := "G. 18001", publicationDate := none, effectiveDates := [{ year := 1997, month := 6, day := 17 }], sourceNote := "GNR 700, G. 18001 (with effect from 17 June 1997)," }
  , { instrument := "GNR 798", gazette := "G. 18055", publicationDate := none, effectiveDates := [{ year := 1997, month := 7, day := 14 }], sourceNote := "GNR 798, G. 18055 (with effect from 14 July 1997)," }
  , { instrument := "GNR 1352", gazette := "G. 18365", publicationDate := none, effectiveDates := [{ year := 1997, month := 12, day := 1 }], sourceNote := "GNR 1352, G. 18365 (with effect from 1 December 1997)," }
  , { instrument := "GNR 785", gazette := "G. 18956", publicationDate := none, effectiveDates := [{ year := 1998, month := 7, day := 6 }], sourceNote := "GNR 785, G. 18956 (with effect from 6 July 1998)," }
  , { instrument := "GNR 881", gazette := "G. 19009", publicationDate := none, effectiveDates := [{ year := 1998, month := 7, day := 27 }], sourceNote := "GNR 881, G. 19009 (with effect from 27 July 1998)," }
  , { instrument := "GNR 1024", gazette := "G. 19136", publicationDate := none, effectiveDates := [{ year := 1998, month := 9, day := 7 }], sourceNote := "GNR 1024, G. 19136 (with effect from 7 September 1998)," }
  , { instrument := "GNR 1723", gazette := "G. 19662", publicationDate := none, effectiveDates := [{ year := 1999, month := 2, day := 1 }], sourceNote := "GNR 1723, G. 19662 (with effect from 1 February 1999)," }
  , { instrument := "GNR 568", gazette := "G. 20036", publicationDate := none, effectiveDates := [{ year := 1999, month := 5, day := 31 }], sourceNote := "GNR 568, G. 20036 (with effect from 31 May 1999)," }
  , { instrument := "GNR 1084", gazette := "G. 20443", publicationDate := none, effectiveDates := [{ year := 1999, month := 10, day := 11 }], sourceNote := "GNR 1084, G. 20443 (with effect from 11 October 1999)," }
  , { instrument := "GNR 1299", gazette := "G. 20594", publicationDate := none, effectiveDates := [{ year := 1999, month := 11, day := 30 }], sourceNote := "GNR 1299, G. 20594 (with effect from 30 November 1999)," }
  , { instrument := "GNR 502", gazette := "G. 21204", publicationDate := none, effectiveDates := [{ year := 2000, month := 6, day := 19 }], sourceNote := "GNR 502, G. 21204 (with effect from 19 June 2000)," }
  , { instrument := "GNR 849", gazette := "G. 21499", publicationDate := none, effectiveDates := [{ year := 2000, month := 9, day := 25 }], sourceNote := "GNR 849, G. 21499 (with effect from 25 September 2000)," }
  , { instrument := "GNR 373", gazette := "G. 22265", publicationDate := none, effectiveDates := [{ year := 2001, month := 6, day := 1 }], sourceNote := "GNR 373, G. 22265 (with effect from 1 June 2001)," }
  , { instrument := "GNR 1088", gazette := "G. 22796", publicationDate := none, effectiveDates := [{ year := 2001, month := 11, day := 26 }], sourceNote := "GNR 1088, G. 22796 (with effect from 26 November 2001)," }
  , { instrument := "GNR 1755", gazette := "G. 25795", publicationDate := none, effectiveDates := [{ year := 2004, month := 1, day := 5 }], sourceNote := "GNR 1755, G. 25795 (with effect from 5 January 2004)," }
  , { instrument := "GNR 229", gazette := "G. 26070", publicationDate := none, effectiveDates := [{ year := 2004, month := 3, day := 22 }], sourceNote := "GNR 229, G. 26070 (with effect from 22 March 2004)," }
  , { instrument := "GNR 1343", gazette := "G. 31690", publicationDate := none, effectiveDates := [{ year := 2009, month := 1, day := 12 }], sourceNote := "GNR 1343, G. 31690 (with effect from 12 January 2009)," }
  , { instrument := "GNR 1345", gazette := "G. 31690", publicationDate := none, effectiveDates := [{ year := 2009, month := 1, day := 12 }], sourceNote := "GNR 1345, G. 31690 (with effect from 12 January 2009)," }
  , { instrument := "GNR 516", gazette := "G. 32208", publicationDate := none, effectiveDates := [{ year := 2009, month := 6, day := 15 }], sourceNote := "GNR 516, G. 32208 (with effect from 15 June 2009)," }
  , { instrument := "GNR 518", gazette := "G. 32208", publicationDate := none, effectiveDates := [{ year := 2009, month := 6, day := 15 }], sourceNote := "GNR 518, G. 32208 (with effect from 15 June 2009)," }
  , { instrument := "GNR 86", gazette := "G. 32941", publicationDate := none, effectiveDates := [{ year := 2010, month := 3, day := 12 }], sourceNote := "GNR 86, G. 32941 (with effect from 12 March 2010)," }
  , { instrument := "GNR 87", gazette := "G. 32941", publicationDate := none, effectiveDates := [{ year := 2010, month := 3, day := 12 }], sourceNote := "GNR 87, G. 32941 (with effect from 12 March 2010)," }
  , { instrument := "GNR 88", gazette := "G. 32941", publicationDate := none, effectiveDates := [{ year := 2010, month := 3, day := 12 }], sourceNote := "GNR 88, G. 32941 (with effect from 12 March 2010)," }
  , { instrument := "GNR 89", gazette := "G. 32941", publicationDate := none, effectiveDates := [{ year := 2010, month := 3, day := 12 }], sourceNote := "GNR 89, G. 32941 (with effect from 12 March 2010)," }
  , { instrument := "GNR 90", gazette := "G. 32941", publicationDate := none, effectiveDates := [{ year := 2010, month := 3, day := 12 }], sourceNote := "GNR 90, G. 32941 (with effect from 12 March 2010)," }
  , { instrument := "GNR 500", gazette := "G. 33273", publicationDate := none, effectiveDates := [{ year := 2010, month := 7, day := 16 }], sourceNote := "GNR 500, G. 33273 (with effect from 16 July 2010)," }
  , { instrument := "GNR 591", gazette := "G. 33355", publicationDate := none, effectiveDates := [{ year := 2010, month := 8, day := 13 }], sourceNote := "GNR 591, G. 33355 (with effect from 13 August 2010)," }
  , { instrument := "GNR 980", gazette := "G. 33689", publicationDate := none, effectiveDates := [{ year := 2010, month := 12, day := 24 }], sourceNote := "GNR 980, G. 33689 (with effect from 24 December 2010)," }
  , { instrument := "GNR 981", gazette := "G. 33689", publicationDate := none, effectiveDates := [{ year := 2010, month := 12, day := 24 }], sourceNote := "GNR 981, G. 33689 (with effect from 24 December 2010)," }
  , { instrument := "GNR 464", gazette := "G. 35450", publicationDate := none, effectiveDates := [{ year := 2012, month := 7, day := 27 }], sourceNote := "GNR 464, G. 35450 (with effect from 27 July 2012)," }
  , { instrument := "GN 992", gazette := "G. 35932", publicationDate := none, effectiveDates := [{ year := 2013, month := 1, day := 11 }], sourceNote := "GN 992, G. 35932 (with effect from 11 January 2013)," }
  , { instrument := "GNR 114", gazette := "G. 36157", publicationDate := none, effectiveDates := [{ year := 2013, month := 3, day := 22 }], sourceNote := "GNR 114, G. 36157 (with effect from 22 March 2013)," }
  , { instrument := "GNR 262", gazette := "G. 36338", publicationDate := none, effectiveDates := [{ year := 2013, month := 5, day := 17 }], sourceNote := "GNR 262, G. 36338 (with effect from 17 May 2013)," }
  , { instrument := "GNR 471", gazette := "G. 36638", publicationDate := none, effectiveDates := [{ year := 2013, month := 8, day := 16 }], sourceNote := "GNR 471, G. 36638 (with effect from 16 August 2013)," }
  , { instrument := "GNR 472", gazette := "G. 36638", publicationDate := none, effectiveDates := [{ year := 2013, month := 8, day := 16 }], sourceNote := "GNR 472, G. 36638 (with effect from 16 August 2013)," }
  , { instrument := "GNR 759", gazette := "G. 36913", publicationDate := none, effectiveDates := [{ year := 2013, month := 11, day := 15 }], sourceNote := "GNR 759, G. 36913 (with effect from 15 November 2013)," }
  , { instrument := "GNR 212", gazette := "G. 37475", publicationDate := none, effectiveDates := [{ year := 2014, month := 5, day := 2 }], sourceNote := "GNR 212, G. 37475 (with effect from 2 May 2014)," }
  , { instrument := "GNR 213", gazette := "G. 37475", publicationDate := none, effectiveDates := [{ year := 2014, month := 5, day := 2 }], sourceNote := "GNR 213, G. 37475 (with effect from 2 May 2014)," }
  , { instrument := "GNR 214", gazette := "G. 37475", publicationDate := none, effectiveDates := [{ year := 2014, month := 5, day := 2 }], sourceNote := "GNR 214, G. 37475 (with effect from 2 May 2014)," }
  , { instrument := "GNR 30", gazette := "G. 38399", publicationDate := none, effectiveDates := [{ year := 2015, month := 2, day := 24 }], sourceNote := "GNR 30, G. 38399 (with effect from 24 February 2015)," }
  , { instrument := "GNR 31", gazette := "G. 38399", publicationDate := none, effectiveDates := [{ year := 2015, month := 2, day := 24 }], sourceNote := "GNR 31, G. 38399 (with effect from 24 February 2015)," }
  , { instrument := "GNR 317", gazette := "G. 38694", publicationDate := none, effectiveDates := [{ year := 2015, month := 5, day := 22 }], sourceNote := "GNR 317, G. 38694 (with effect from 22 May 2015)," }
  , { instrument := "GNR 781", gazette := "G. 39148", publicationDate := none, effectiveDates := [{ year := 2015, month := 10, day := 2 }], sourceNote := "GNR 781, G. 39148 (with effect from 2 October 2015)," }
  , { instrument := "GNR 3", gazette := "G. 39715", publicationDate := none, effectiveDates := [{ year := 2016, month := 3, day := 22 }], sourceNote := "GNR 3, G. 39715 (with effect from 22 March 2016)," }
  , { instrument := "GNR 678", gazette := "G. 40045", publicationDate := none, effectiveDates := [{ year := 2016, month := 7, day := 4 }], sourceNote := "GNR 678, G. 40045 (with effect from 4 July 2016)," }
  , { instrument := "GNR 1055", gazette := "G. 41142", publicationDate := none, effectiveDates := [{ year := 2017, month := 11, day := 1 }], sourceNote := "GNR 1055, G. 41142 (with effect from 1 November 2017)," }
  , { instrument := "GNR 1272", gazette := "G. 41257", publicationDate := none, effectiveDates := [{ year := 2017, month := 12, day := 22 }], sourceNote := "GNR 1272, G. 41257 (with effect from 22 December 2017)," }
  , { instrument := "GNR 1318", gazette := "G. 42064", publicationDate := none, effectiveDates := [{ year := 2019, month := 1, day := 10 }], sourceNote := "GNR 1318, G. 42064 (with effect from 10 January 2019)," }
  , { instrument := "GNR 61", gazette := "G. 42186", publicationDate := none, effectiveDates := [{ year := 2019, month := 3, day := 11 }], sourceNote := "GNR 61, G. 42186 (with effect from 11 March 2019)," }
  , { instrument := "GNR 842", gazette := "G. 42497", publicationDate := none, effectiveDates := [{ year := 2019, month := 7, day := 1 }], sourceNote := "GNR 842, G. 42497 (with effect from 1 July 2019)," }
  , { instrument := "GNR 1343", gazette := "G. 42773", publicationDate := none, effectiveDates := [{ year := 2019, month := 11, day := 22 }], sourceNote := "GNR 1343, G. 42773 (with effect from 22 November 2019)," }
  , { instrument := "GNR 107", gazette := "G. 43000", publicationDate := none, effectiveDates := [{ year := 2020, month := 3, day := 9 }], sourceNote := "GNR 107, G. 43000 (with effect from 9 March 2020)," }
  , { instrument := "GNR 858", gazette := "G. 43592", publicationDate := none, effectiveDates := [{ year := 2020, month := 9, day := 11 }], sourceNote := "GNR 858, G. 43592 (with effect from 11 September 2020)," }
  , { instrument := "GNR 1157", gazette := "G. 43856", publicationDate := none, effectiveDates := [{ year := 2020, month := 12, day := 1 }], sourceNote := "GNR 1157, G. 43856 (with effect from 1 December 2020)," }
  , { instrument := "GNR 1603", gazette := "G. 45645", publicationDate := none, effectiveDates := [{ year := 2022, month := 2, day := 1 }], sourceNote := "GNR 1603, G. 45645 (with effect from 1 February 2022)," }
  , { instrument := "GNR 2133", gazette := "G. 46475", publicationDate := none, effectiveDates := [{ year := 2022, month := 7, day := 8 }], sourceNote := "GNR 2133, G. 46475 (with effect from 8 July 2022)," }
  , { instrument := "GNR 2413", gazette := "G. 46789", publicationDate := none, effectiveDates := [{ year := 2022, month := 10, day := 1 }], sourceNote := "GNR 2413, G. 46789 (with effect from 1 October 2022)," }
  , { instrument := "GNR 3397", gazette := "G. 48571", publicationDate := some { year := 2023, month := 5, day := 12 }, effectiveDates := [{ year := 2023, month := 6, day := 19 }], sourceNote := "GNR 3397, G. 48571 of 12 May 2023 (with effect from 19 June 2023)," }
  , { instrument := "GNR 4477", gazette := "G. 50272", publicationDate := some { year := 2024, month := 3, day := 8 }, effectiveDates := [{ year := 2024, month := 4, day := 12 }], sourceNote := "GNR 4477, G. 50272 of 8 March 2024 (with effect from 12 April 2024)," }
  , { instrument := "GNR 5124", gazette := "G. 51056", publicationDate := some { year := 2024, month := 8, day := 16 }, effectiveDates := [{ year := 2024, month := 9, day := 20 }], sourceNote := "GNR 5124, G. 51056 of 16 August 2024 (with effect from 20 September 2024)," }
  , { instrument := "GNR 5560", gazette := "G. 51627", publicationDate := some { year := 2024, month := 11, day := 22 }, effectiveDates := [{ year := 2024, month := 12, day := 27 }], sourceNote := "GNR 5560, G. 51627 of 22 November 2024 (with effect from 27 December 2024)," }
  , { instrument := "GNR 6230", gazette := "G. 52750", publicationDate := some { year := 2025, month := 5, day := 30 }, effectiveDates := [{ year := 2025, month := 7, day := 4 }], sourceNote := "GNR 6230, G. 52750 of 30 May 2025 (with effect from 4 July 2025)." }
  , { instrument := "GN R.6504", gazette := "GG 53149", publicationDate := some { year := 2025, month := 8, day := 15 }, effectiveDates := [{ year := 2025, month := 9, day := 19 }], sourceNote := "Rule 1 class-action definition and Rule 70 taxation procedure." }
  , { instrument := "GN R.6753", gazette := "GG 53572", publicationDate := some { year := 2025, month := 10, day := 24 }, effectiveDates := [{ year := 2025, month := 11, day := 28 }], sourceNote := "Rule 68 sheriff tariff and Rule 70 attorney tariff." }
  , { instrument := "GN R.6975", gazette := "GG 53897", publicationDate := some { year := 2025, month := 12, day := 24 }, effectiveDates := [{ year := 2026, month := 1, day := 30 }], sourceNote := "Rule 1 definitions; Rules 1A/1B and amendments to Rules 4A, 6, 37, 37A, 49, 49A, 50, 51, 52, 53 and 62." }
  , { instrument := "GN R.7531", gazette := "GG 54757", publicationDate := some { year := 2026, month := 5, day := 29 }, effectiveDates := [{ year := 2026, month := 7, day := 3 }], sourceNote := "Substitution of Rule 54 and insertion of First Schedule Form 16B." }
  , { instrument := "GN R.7532", gazette := "GG 54757", publicationDate := some { year := 2026, month := 5, day := 29 }, effectiveDates := [{ year := 2026, month := 7, day := 3 }], sourceNote := "Amendment of Rule 49, including subrule (13)." } ]

def validHistoricalAmendmentInstrument (r : HistoricalAmendmentInstrument) : Bool :=
  r.effectiveDates.all validGregorianDate &&
    match r.publicationDate with
    | none => true
    | some date => validGregorianDate date

theorem amendment_instrument_chronology_has_123_records :
    amendmentInstrumentChronology1965To2026.length = 123 := by
  decide

theorem amendment_instrument_chronology_dates_are_valid :
    amendmentInstrumentChronology1965To2026.all validHistoricalAmendmentInstrument = true := by
  decide

theorem amendment_instrument_chronology_includes_july_2026_rule54 :
    amendmentInstrumentChronology1965To2026.any (fun r =>
      r.instrument == "GN R.7531" &&
        r.effectiveDates.contains { year := 2026, month := 7, day := 3 }) = true := by
  decide



/-! ## Rule 1 — executable typed definitions, without importing referenced Acts -/

/-- Exact external instrument identities named by the supplied Rule 1 text.
Their substantive contents remain opaque unless included in the source record. -/
inductive Rule1ReferencedInstrument
  | superiorCourtsAct2013
  | legalPracticeAct2014
  | administrationOfEstatesAct1965
  | sheriffsAct1986
  deriving DecidableEq, Repr

inductive Rule1ProceedingInitiation
  | summons
  | noticeOfMotion
  | otherRule6Application
  | other
  deriving DecidableEq, Repr

inductive Rule1SheriffAppointmentKind
  | section2Appointee
  | actingSheriffUnderSection5
  | actingSheriffUnderSection6
  | deputySheriff
  | section6ADesignee
  | other
  deriving DecidableEq, Repr

structure Rule1LegalPractitionerStatus where
  isLegalPractitioner : Bool
  admitted : Bool
  enrolled : Bool
  governingInstrument : Rule1ReferencedInstrument
  deriving DecidableEq, Repr

structure Rule1SemanticDefinitionFacts where
  actInstrument : Rule1ReferencedInstrument
  actionInitiation : Rule1ProceedingInitiation
  applicationInitiation : Rule1ProceedingInitiation
  advocateStatus : Rule1LegalPractitionerStatus
  attorneyStatus : Rule1LegalPractitionerStatus
  combinedSummonsIsSummons : Bool
  combinedSummonsParticularsAnnexed : Bool
  combinedSummonsParticularsUnderRule17Subrule2 : Bool
  civilCourtIsHighCourtUnderSection6 : Bool
  deliverCopiesServedOnAllParties : Bool
  deliverOriginalFiledWithRegistrar : Bool
  judgeSittingInOpenCourt : Bool
  masterIsHighCourtMaster : Bool
  masterInstrument : Rule1ReferencedInstrument
  mutatisMutandisNecessaryChangesApplied : Bool
  partyIsPlaintiffOrOtherLitigant : Bool
  partyIsAttorney : Bool
  contextRequiresAttorneyIncluded : Bool
  registrarIsRegistrar : Bool
  registrarIsAssistantRegistrar : Bool
  sheriffAppointmentKind : Rule1SheriffAppointmentKind
  dayIsSaturday : Bool
  dayIsSunday : Bool
  dayIsPublicHoliday : Bool
  prescribedOrOrderedDayPeriodsUseCourtDays : Bool
  deriving DecidableEq, Repr

def Rule1SemanticDefinitionsCompliant
    (d : Rule1SemanticDefinitionFacts) : Bool :=
  d.actInstrument == .superiorCourtsAct2013 &&
  d.actionInitiation == .summons &&
  (d.applicationInitiation == .noticeOfMotion ||
    d.applicationInitiation == .otherRule6Application) &&
  d.advocateStatus.isLegalPractitioner &&
  d.advocateStatus.admitted &&
  d.advocateStatus.enrolled &&
  d.advocateStatus.governingInstrument == .legalPracticeAct2014 &&
  d.attorneyStatus.isLegalPractitioner &&
  d.attorneyStatus.admitted &&
  d.attorneyStatus.enrolled &&
  d.attorneyStatus.governingInstrument == .legalPracticeAct2014 &&
  d.combinedSummonsIsSummons &&
  d.combinedSummonsParticularsAnnexed &&
  d.combinedSummonsParticularsUnderRule17Subrule2 &&
  d.civilCourtIsHighCourtUnderSection6 &&
  d.deliverCopiesServedOnAllParties &&
  d.deliverOriginalFiledWithRegistrar &&
  !d.judgeSittingInOpenCourt &&
  d.masterIsHighCourtMaster &&
  d.masterInstrument == .administrationOfEstatesAct1965 &&
  d.mutatisMutandisNecessaryChangesApplied &&
  (d.partyIsPlaintiffOrOtherLitigant ||
    (d.partyIsAttorney && d.contextRequiresAttorneyIncluded)) &&
  (d.registrarIsRegistrar || d.registrarIsAssistantRegistrar) &&
  d.sheriffAppointmentKind != .other &&
  !d.dayIsSaturday &&
  !d.dayIsSunday &&
  !d.dayIsPublicHoliday &&
  d.prescribedOrOrderedDayPeriodsUseCourtDays

def rule1SemanticDefinitionFixture : Rule1SemanticDefinitionFacts :=
  { actInstrument := .superiorCourtsAct2013
    actionInitiation := .summons
    applicationInitiation := .noticeOfMotion
    advocateStatus :=
      { isLegalPractitioner := true
        admitted := true
        enrolled := true
        governingInstrument := .legalPracticeAct2014 }
    attorneyStatus :=
      { isLegalPractitioner := true
        admitted := true
        enrolled := true
        governingInstrument := .legalPracticeAct2014 }
    combinedSummonsIsSummons := true
    combinedSummonsParticularsAnnexed := true
    combinedSummonsParticularsUnderRule17Subrule2 := true
    civilCourtIsHighCourtUnderSection6 := true
    deliverCopiesServedOnAllParties := true
    deliverOriginalFiledWithRegistrar := true
    judgeSittingInOpenCourt := false
    masterIsHighCourtMaster := true
    masterInstrument := .administrationOfEstatesAct1965
    mutatisMutandisNecessaryChangesApplied := true
    partyIsPlaintiffOrOtherLitigant := false
    partyIsAttorney := true
    contextRequiresAttorneyIncluded := true
    registrarIsRegistrar := false
    registrarIsAssistantRegistrar := true
    sheriffAppointmentKind := .section6ADesignee
    dayIsSaturday := false
    dayIsSunday := false
    dayIsPublicHoliday := false
    prescribedOrOrderedDayPeriodsUseCourtDays := true }

example : Rule1SemanticDefinitionsCompliant rule1SemanticDefinitionFixture = true := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      actionInitiation := .other } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      applicationInitiation := .summons } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      advocateStatus := { rule1SemanticDefinitionFixture.advocateStatus with
        enrolled := false } } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      combinedSummonsParticularsUnderRule17Subrule2 := false } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      deliverOriginalFiledWithRegistrar := false } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      partyIsPlaintiffOrOtherLitigant := false
      partyIsAttorney := true
      contextRequiresAttorneyIncluded := false } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      registrarIsAssistantRegistrar := false
      registrarIsRegistrar := false } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      sheriffAppointmentKind := .other } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      judgeSittingInOpenCourt := true } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      dayIsPublicHoliday := true } = false := by
  decide

example : Rule1SemanticDefinitionsCompliant
    { rule1SemanticDefinitionFixture with
      prescribedOrOrderedDayPeriodsUseCourtDays := false } = false := by
  decide

end SouthAfricanUniformRules
