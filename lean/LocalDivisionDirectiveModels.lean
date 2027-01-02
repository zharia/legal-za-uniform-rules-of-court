import RuleSpecificModels

/-!
# North West Division Practice Directives Amendment 1 of 2026

Source: official Judiciary-hosted North West Division Practice Directives,
Amendment 1 of 2026, effective 13 April 2026:
https://www.judiciary.org.za/images/Directives/Directives_2026/Draft%20Practice%20Directives%20Amendment%201%20of%202026.pdf

This module formalises selected objectively testable requirements in PD 14,
15, 16A and 18. It does not encode every local directive or discretion.
The directive defines "day" as a court day. Its 2026 e-justice requirement
is modelled separately from national Rule 4A and does not silently amend it.
-/

namespace SouthAfricanUniformRules

/-! ## PD 14 — urgency classification (PDF pp. 10–11) -/

/-- The directive's notice interval, expressed in hours. -/
structure NorthWestUrgencyFacts where
  noticeHours : Nat
  serviceWouldDefeatRelief : Prop

/-- Ex parte urgency is tied to service defeating the purpose of the relief. -/
def NorthWestExParteUrgency (f : NorthWestUrgencyFacts) : Prop :=
  f.serviceWouldDefeatRelief

/-- Extremely urgent applications have less than 48 hours' notice. -/
def NorthWestExtremelyUrgent (f : NorthWestUrgencyFacts) : Prop :=
  f.noticeHours < 48

/-- The directive describes ordinary urgent applications as ordinarily having
    less than five days' notice. The threshold is recorded without inventing
    a lower bound that the text does not expressly state. -/
def NorthWestUrgent (f : NorthWestUrgencyFacts) : Prop :=
  f.noticeHours < 120

/-- Semi-urgent applications have more than five days' notice. The text does
    not expressly classify exactly five days; this model preserves that gap. -/
def NorthWestSemiUrgent (f : NorthWestUrgencyFacts) : Prop :=
  120 < f.noticeHours

theorem north_west_extremely_urgent_is_under_48_hours
    (f : NorthWestUrgencyFacts)
    (h : NorthWestExtremelyUrgent f) : f.noticeHours < 48 := h

theorem north_west_semi_urgent_excludes_exactly_five_days
    (f : NorthWestUrgencyFacts)
    (h : NorthWestSemiUrgent f) : f.noticeHours ≠ 120 := by
  change 120 < f.noticeHours at h
  omega

/-! ## PD 15 — trial-date allocation (PDF pp. 11–12) -/

structure NorthWestTrialDateRequest where
  writtenRequestFiled : Prop
  trialDateAllocated : Prop
  allocationWithinSevenDays : Prop
  enquiryMadeAfterDelay : Prop
  reportToJudgePresidentAfterNoResponse : Prop
  noResponseWithinSevenDaysAfterEnquiry : Prop
  noticeOfSetDownWithinFifteenDays : Prop
  courtFileIndexedAndPaginated : Prop
  fileReadyAtLeastFiveDaysBeforeHearing : Prop

def ValidNorthWestTrialDateRequest (r : NorthWestTrialDateRequest) : Prop :=
  (r.trialDateAllocated →
    (r.writtenRequestFiled ∧ r.allocationWithinSevenDays)) ∧
  (r.reportToJudgePresidentAfterNoResponse →
    (r.enquiryMadeAfterDelay ∧ r.noResponseWithinSevenDaysAfterEnquiry)) ∧
  (r.noticeOfSetDownWithinFifteenDays → r.trialDateAllocated) ∧
  (r.fileReadyAtLeastFiveDaysBeforeHearing → r.courtFileIndexedAndPaginated)

theorem north_west_trial_date_allocation_requires_written_request_and_seven_day_rule
    (r : NorthWestTrialDateRequest)
    (h : ValidNorthWestTrialDateRequest r)
    (allocated : r.trialDateAllocated) :
    r.writtenRequestFiled ∧ r.allocationWithinSevenDays :=
  h.1 allocated

theorem north_west_report_requires_prior_enquiry
    (r : NorthWestTrialDateRequest)
    (h : ValidNorthWestTrialDateRequest r)
    (report : r.reportToJudgePresidentAfterNoResponse) :
    r.enquiryMadeAfterDelay ∧ r.noResponseWithinSevenDaysAfterEnquiry :=
  h.2.1 report

/-! ## PD 16A — mandatory mediation (PDF p. 13) -/

structure NorthWestMediationRecord where
  newActionOrApplication : Prop
  initiatingProcessAccompaniedByForm27 : Prop
  responseFiledBeforePleaOrOpposingPapers : Prop
  mediationOccurred : Prop
  jointMinuteFiled : Prop
  jointMinuteSignedByAllParties : Prop
  jointMinuteSignedByMediator : Prop
  jointMinuteWithinFiveDays : Prop

def ValidNorthWestMediationRecord (m : NorthWestMediationRecord) : Prop :=
  (m.newActionOrApplication → m.initiatingProcessAccompaniedByForm27) ∧
  (m.newActionOrApplication → m.responseFiledBeforePleaOrOpposingPapers) ∧
  (m.mediationOccurred →
    (m.jointMinuteFiled ∧
      m.jointMinuteSignedByAllParties ∧
      m.jointMinuteSignedByMediator ∧
      m.jointMinuteWithinFiveDays))

theorem north_west_new_proceeding_requires_form27_notice
    (m : NorthWestMediationRecord)
    (h : ValidNorthWestMediationRecord m)
    (newProceeding : m.newActionOrApplication) :
    m.initiatingProcessAccompaniedByForm27 :=
  h.1 newProceeding

theorem north_west_new_proceeding_requires_response_before_plea_or_opposition
    (m : NorthWestMediationRecord)
    (h : ValidNorthWestMediationRecord m)
    (newProceeding : m.newActionOrApplication) :
    m.responseFiledBeforePleaOrOpposingPapers :=
  h.2.1 newProceeding

theorem north_west_mediation_requires_signed_joint_minute_within_five_days
    (m : NorthWestMediationRecord)
    (h : ValidNorthWestMediationRecord m)
    (held : m.mediationOccurred) :
    m.jointMinuteFiled ∧
      m.jointMinuteSignedByAllParties ∧
      m.jointMinuteSignedByMediator ∧
      m.jointMinuteWithinFiveDays :=
  h.2.2 held

theorem north_west_no_mediation_no_joint_minute_trigger
    (m : NorthWestMediationRecord)
    (notHeld : ¬ m.mediationOccurred) :
    ¬ (m.mediationOccurred ∧ m.jointMinuteFiled) := by
  exact fun impossible => notHeld impossible.1

/-! ## PD 18 — judicial case management (PDF pp. 13–16) -/

structure NorthWestCaseManagementReferral where
  defendedOrOpposed : Prop
  noHearingDateWithinTwelveMonths : Prop
  personalInjuryClaim : Prop
  referralWithinSixtyDaysOfNoticeToDefend : Prop
  certifiedComplex : Prop
  partyRequestedInWriting : Prop
  judgeDirectedReferral : Prop

def NorthWestAutomaticCaseManagementReferral
    (r : NorthWestCaseManagementReferral) : Prop :=
  (r.defendedOrOpposed ∧ r.noHearingDateWithinTwelveMonths) ∨
  (r.personalInjuryClaim ∧ r.referralWithinSixtyDaysOfNoticeToDefend) ∨
  r.certifiedComplex ∨ r.partyRequestedInWriting ∨ r.judgeDirectedReferral

structure NorthWestCaseManagementReadiness where
  firstCaseManagementConferenceHeld : Prop
  questionnaireFiledAtLeastTenDaysBeforeConference : Prop
  questionnaireDeliveredToAllParties : Prop
  timetableUsesActualCalendarDates : Prop
  pleadingsClosed : Prop
  discoveryAndInspectionComplete : Prop
  rule36NoticesAndExpertReportsComplete : Prop
  expertJointMinutesFiled : Prop
  properRule37MinuteFiled : Prop
  partiesConfirmTrialReadinessAndWitnessAvailability : Prop
  trialReadinessCertificateIssued : Prop
  trialDateAllocated : Prop
  interlocutoryApplicationPending : Prop
  timetableExpresslySuspendedByJudge : Prop
  caseManagementDirectiveRemainsInForce : Prop

def ValidNorthWestCaseManagementReadiness
    (r : NorthWestCaseManagementReadiness) : Prop :=
  (r.firstCaseManagementConferenceHeld →
    (r.questionnaireFiledAtLeastTenDaysBeforeConference ∧
      r.questionnaireDeliveredToAllParties ∧
      r.timetableUsesActualCalendarDates)) ∧
  (r.trialReadinessCertificateIssued →
    (r.pleadingsClosed ∧
      r.discoveryAndInspectionComplete ∧
      r.rule36NoticesAndExpertReportsComplete ∧
      r.expertJointMinutesFiled ∧
      r.properRule37MinuteFiled ∧
      r.partiesConfirmTrialReadinessAndWitnessAvailability)) ∧
  (r.trialDateAllocated → r.trialReadinessCertificateIssued) ∧
  (r.interlocutoryApplicationPending →
    (¬ r.timetableExpresslySuspendedByJudge →
      r.caseManagementDirectiveRemainsInForce))

theorem north_west_trial_date_requires_readiness_certificate
    (r : NorthWestCaseManagementReadiness)
    (h : ValidNorthWestCaseManagementReadiness r)
    (allocated : r.trialDateAllocated) :
    r.trialReadinessCertificateIssued :=
  h.2.2.1 allocated

theorem north_west_readiness_certificate_requires_rule37_and_discovery
    (r : NorthWestCaseManagementReadiness)
    (h : ValidNorthWestCaseManagementReadiness r)
    (certificate : r.trialReadinessCertificateIssued) :
    r.discoveryAndInspectionComplete ∧ r.properRule37MinuteFiled := by
  rcases h.2.1 certificate with ⟨_, discovery, _, _, rule37, _⟩
  exact ⟨discovery, rule37⟩

theorem north_west_interlocutory_application_does_not_automatically_suspend_timetable
    (r : NorthWestCaseManagementReadiness)
    (h : ValidNorthWestCaseManagementReadiness r)
    (pending : r.interlocutoryApplicationPending)
    (notSuspended : ¬ r.timetableExpresslySuspendedByJudge) :
    r.caseManagementDirectiveRemainsInForce :=
  h.2.2.2 pending notSuspended

/-! ## PD 23 — exclusive e-justice filing from 13 April 2026 -/

structure NorthWestFilingRecord where
  filingDateOnOrAfter13April2026 : Prop
  filedThroughEJustice : Prop
  serviceOnOrAfter13April2026 : Prop
  servedThroughEJustice : Prop

def ValidNorthWestFilingRecord (f : NorthWestFilingRecord) : Prop :=
  (f.filingDateOnOrAfter13April2026 → f.filedThroughEJustice) ∧
  (f.serviceOnOrAfter13April2026 → f.servedThroughEJustice)

theorem north_west_post_commencement_filing_requires_ejustice
    (f : NorthWestFilingRecord)
    (h : ValidNorthWestFilingRecord f)
    (afterCommencement : f.filingDateOnOrAfter13April2026) :
    f.filedThroughEJustice :=
  h.1 afterCommencement

theorem north_west_post_commencement_service_requires_ejustice
    (f : NorthWestFilingRecord)
    (h : ValidNorthWestFilingRecord f)
    (afterCommencement : f.serviceOnOrAfter13April2026) :
    f.servedThroughEJustice :=
  h.2 afterCommencement

theorem north_west_non_ejustice_filing_after_commencement_is_noncompliant
    (f : NorthWestFilingRecord)
    (h : ValidNorthWestFilingRecord f)
    (afterCommencement : f.filingDateOnOrAfter13April2026)
    (notEJustice : ¬ f.filedThroughEJustice) : False := by
  exact notEJustice (h.1 afterCommencement)


/-! ## Eastern Cape Directive 1 of 2025 — Court Online

Official Judiciary PDF, published under the Division's 28 July 2026 index entry:
https://www.judiciary.org.za/images/Directives/Directives_2026/Eastern%20Cape%20Division%20Directive%201%20of%202025%20%E2%80%93%20Court%20Online.pdf
Phased go-live: Mthatha 4 June 2025; Bhisho/East London 25 June 2025;
Gqeberha 9 July 2025; Makhanda 23 July 2025. Phase 2 began 6 October 2025.
-/

inductive EasternCapeCourtOnlinePhase
  | phaseOne
  | phaseTwo
  deriving DecidableEq, Repr

structure EasternCapeCourtOnlineMatter where
  phase : EasternCapeCourtOnlinePhase
  newCase : Prop
  motionProceeding : Prop
  lowerCourtReview : Prop
  uploadedToCourtOnline : Prop

def ValidEasternCapeCourtOnlineMatter (m : EasternCapeCourtOnlineMatter) : Prop :=
  (m.phase = .phaseOne →
    (m.newCase ∧ ¬ m.motionProceeding → m.uploadedToCourtOnline)) ∧
  (m.phase = .phaseTwo →
    (m.newCase → m.uploadedToCourtOnline))

theorem eastern_cape_phase_two_new_cases_require_court_online
    (m : EasternCapeCourtOnlineMatter)
    (h : ValidEasternCapeCourtOnlineMatter m)
    (phaseTwo : m.phase = .phaseTwo)
    (newCase : m.newCase) :
    m.uploadedToCourtOnline :=
  h.2 phaseTwo newCase

structure EasternCapeRollRemoval where
  courtOnlineMatter : Prop
  noticeAtLeastFiveClearCourtDaysBeforeHearing : Prop
  judgeSecretaryNotified : Prop

def ValidEasternCapeRollRemoval (r : EasternCapeRollRemoval) : Prop :=
  r.courtOnlineMatter →
    (r.noticeAtLeastFiveClearCourtDaysBeforeHearing ∧ r.judgeSecretaryNotified)

theorem eastern_cape_court_online_removal_requires_five_clear_days
    (r : EasternCapeRollRemoval)
    (h : ValidEasternCapeRollRemoval r)
    (online : r.courtOnlineMatter) :
    r.noticeAtLeastFiveClearCourtDaysBeforeHearing :=
  (h online).1

/-! ## Mpumalanga amended Practice Directives and Court Online Directive

Official amended Practice Directives effective 14 April 2025:
https://www.judiciary.org.za/images/Directives/Directives_2025/AMENDED_PRACTICE_DIRECTIVES_2025.pdf
Official Court Online Directive effective 21 July 2025:
https://www.judiciary.org.za/images/Directives/Directives_2025/Court%20online%20directive%2018-07-2025.pdf
-/

structure MpumalangaCourtOnlineIssuance where
  applicationsIssuedByFirmToday : Nat
  rule6_12UrgentApplicationsIssuedToday : Nat
  initiatedOnCourtOnline : Prop

def ValidMpumalangaCourtOnlineIssuance
    (i : MpumalangaCourtOnlineIssuance) : Prop :=
  i.initiatedOnCourtOnline ∧
    i.rule6_12UrgentApplicationsIssuedToday ≤ i.applicationsIssuedByFirmToday ∧
    i.applicationsIssuedByFirmToday - i.rule6_12UrgentApplicationsIssuedToday ≤ 15

theorem mpumalanga_new_case_issuance_uses_court_online
    (i : MpumalangaCourtOnlineIssuance)
    (h : ValidMpumalangaCourtOnlineIssuance i) :
    i.initiatedOnCourtOnline :=
  h.1

theorem mpumalanga_nonurgent_daily_issue_cap_is_fifteen
    (i : MpumalangaCourtOnlineIssuance)
    (h : ValidMpumalangaCourtOnlineIssuance i) :
    i.applicationsIssuedByFirmToday -
      i.rule6_12UrgentApplicationsIssuedToday ≤ 15 :=
  h.2.2

structure MpumalangaStaleService where
  unopposed : Prop
  monthsSinceService : Nat
  noIntentionToDefendOrNoticeOfOpposition : Prop
  noticeOfSetDownServed : Prop

def ValidMpumalangaStaleService (s : MpumalangaStaleService) : Prop :=
  (s.unopposed ∧ 6 ≤ s.monthsSinceService ∧
    s.noIntentionToDefendOrNoticeOfOpposition) → s.noticeOfSetDownServed

theorem mpumalanga_stale_unopposed_application_requires_notice
    (s : MpumalangaStaleService)
    (h : ValidMpumalangaStaleService s)
    (unopposed : s.unopposed)
    (stale : 6 ≤ s.monthsSinceService)
    (noNotice : s.noIntentionToDefendOrNoticeOfOpposition) :
    s.noticeOfSetDownServed :=
  h ⟨unopposed, stale, noNotice⟩

structure MpumalangaRollRemoval where
  noticeAtLeastFiveClearCourtDaysBeforeHearing : Prop
  judgeSecretaryNotified : Prop

def ValidMpumalangaRollRemoval (r : MpumalangaRollRemoval) : Prop :=
  r.noticeAtLeastFiveClearCourtDaysBeforeHearing ∧ r.judgeSecretaryNotified

theorem mpumalanga_roll_removal_requires_five_clear_days
    (r : MpumalangaRollRemoval)
    (h : ValidMpumalangaRollRemoval r) :
    r.noticeAtLeastFiveClearCourtDaysBeforeHearing :=
  h.1

/-! ## KwaZulu-Natal Directive 1 of 2026 — Court Online and CaseLines

Official Judiciary PDF, applicable from 1 June 2026:
https://www.judiciary.org.za/images/Directives/Directives_2026/KZN%20Court%20Online%20Directives%20%28Final%20June%202026%29.pdf
-/

structure KwaZuluNatalUrgentOnlineApplication where
  markedUrgentOnCourtOnline : Prop
  certificateOfUrgencyUploadedWithNoticeOfMotion : Prop
  hearingSpecificPracticeNoteFiledBeforeRollClose : Prop

def ValidKwaZuluNatalUrgentOnlineApplication
    (a : KwaZuluNatalUrgentOnlineApplication) : Prop :=
  a.markedUrgentOnCourtOnline ∧
    a.certificateOfUrgencyUploadedWithNoticeOfMotion ∧
    a.hearingSpecificPracticeNoteFiledBeforeRollClose

theorem kzn_urgent_application_requires_urgency_mark_and_certificate
    (a : KwaZuluNatalUrgentOnlineApplication)
    (h : ValidKwaZuluNatalUrgentOnlineApplication a) :
    a.markedUrgentOnCourtOnline ∧
      a.certificateOfUrgencyUploadedWithNoticeOfMotion :=
  ⟨h.1, h.2.1⟩

structure KwaZuluNatalTrialCertification where
  rule37MinuteSignedByBothParties : Prop
  readinessCertificateSignedByBothParties : Prop
  trialReadinessQuestionnaireUploaded : Prop
  judgeCertifiesTrialReadiness : Prop
  trialDateAllocated : Prop

def ValidKwaZuluNatalTrialCertification
    (t : KwaZuluNatalTrialCertification) : Prop :=
  (t.judgeCertifiesTrialReadiness →
    (t.rule37MinuteSignedByBothParties ∧
      t.readinessCertificateSignedByBothParties ∧
      t.trialReadinessQuestionnaireUploaded)) ∧
  (t.trialDateAllocated → t.judgeCertifiesTrialReadiness)

theorem kzn_trial_date_requires_judicial_readiness_certification
    (t : KwaZuluNatalTrialCertification)
    (h : ValidKwaZuluNatalTrialCertification t)
    (allocated : t.trialDateAllocated) :
    t.judgeCertifiesTrialReadiness :=
  h.2 allocated

structure KwaZuluNatalLegacyCaseLinesFile where
  hearingOnOrAfter20July2026 : Prop
  existingPaperFile : Prop
  registrarCreatesCaseLinesFile : Prop
  partiesApproachRegistrarAtLeastThreeWeeksBeforeHearing : Prop
  partiesUploadDocumentsAfterInvitation : Prop

def ValidKwaZuluNatalLegacyCaseLinesFile
    (f : KwaZuluNatalLegacyCaseLinesFile) : Prop :=
  (f.hearingOnOrAfter20July2026 ∧ f.existingPaperFile →
    (f.registrarCreatesCaseLinesFile ∧
      f.partiesApproachRegistrarAtLeastThreeWeeksBeforeHearing ∧
      f.partiesUploadDocumentsAfterInvitation))

theorem kzn_legacy_case_lines_file_is_created_by_registrar
    (f : KwaZuluNatalLegacyCaseLinesFile)
    (h : ValidKwaZuluNatalLegacyCaseLinesFile f)
    (hearing : f.hearingOnOrAfter20July2026)
    (existing : f.existingPaperFile) :
    f.registrarCreatesCaseLinesFile :=
  (h ⟨hearing, existing⟩).1

/-! ## Northern Cape Directive 1 of 2025 — Court Online

Official Judiciary PDF, effective 6 August 2025:
https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%201%20OF%202025%20%28COURT%20ONLINE%29.pdf
The directive expressly retains a hybrid system during phased adjudication.
-/

structure NorthernCapeCourtOnlineMatter where
  newCase : Prop
  initiatedOnCourtOnline : Prop
  firstPhaseMotionProceeding : Prop
  adjudicatedInFirstPhase : Prop
  existingMatterNotOlderThanThreeYears : Prop
  legacyFileUploadedWithinSixMonths : Prop

def ValidNorthernCapeCourtOnlineMatter
    (m : NorthernCapeCourtOnlineMatter) : Prop :=
  (m.newCase → m.initiatedOnCourtOnline) ∧
  (m.adjudicatedInFirstPhase → m.firstPhaseMotionProceeding) ∧
  (m.existingMatterNotOlderThanThreeYears →
    m.legacyFileUploadedWithinSixMonths)

theorem northern_cape_new_cases_must_be_initiated_online
    (m : NorthernCapeCourtOnlineMatter)
    (h : ValidNorthernCapeCourtOnlineMatter m)
    (newCase : m.newCase) :
    m.initiatedOnCourtOnline :=
  h.1 newCase

theorem northern_cape_first_phase_is_motion_limited
    (m : NorthernCapeCourtOnlineMatter)
    (h : ValidNorthernCapeCourtOnlineMatter m)
    (firstPhase : m.adjudicatedInFirstPhase) :
    m.firstPhaseMotionProceeding :=
  h.2.1 firstPhase

theorem northern_cape_legacy_matters_under_three_years_require_upload
    (m : NorthernCapeCourtOnlineMatter)
    (h : ValidNorthernCapeCourtOnlineMatter m)
    (eligible : m.existingMatterNotOlderThanThreeYears) :
    m.legacyFileUploadedWithinSixMonths :=
  h.2.2 eligible


/-! ## Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022

Free State Directive 1/2021, dated 30 November 2021 and effective immediately,
requires NCA-related Rule 31(5) default-judgment applications to be placed on
the motion-court roll rather than determined by the Registrar.

Limpopo Directive 6/2022, dated 2 June 2022 and effective 7 June 2022, reverses
the earlier Limpopo position: the Registrar grants NCA-related Rule 31(5)
default judgments, except special cases involving residential property where
Rule 46 applies.
-/

inductive NcaDefaultJudgmentLocalRoute
  | registrar
  | motionCourt
  | rule46ResidentialProperty
  deriving DecidableEq, Repr

def freeStateNcaDefaultJudgmentRoute : NcaDefaultJudgmentLocalRoute :=
  .motionCourt

def limpopoNcaDefaultJudgmentRoute
    (residentialProperty : Bool) : NcaDefaultJudgmentLocalRoute :=
  if residentialProperty then .rule46ResidentialProperty else .registrar

theorem free_state_nca_rule31_5_defaults_are_set_down_on_motion_roll :
    freeStateNcaDefaultJudgmentRoute = .motionCourt := rfl

theorem limpopo_nca_rule31_5_default_uses_registrar_without_rule46_property
    (residentialProperty : Bool)
    (h : residentialProperty = false) :
    limpopoNcaDefaultJudgmentRoute residentialProperty = .registrar := by
  simp [limpopoNcaDefaultJudgmentRoute, h]

theorem limpopo_nca_residential_property_is_reserved_to_rule46_process :
    limpopoNcaDefaultJudgmentRoute true = .rule46ResidentialProperty := rfl

def freeStateDirective1_2021EffectiveDate : Nat × Nat × Nat := (2021, 11, 30)
def limpopoDirective6_2022EffectiveDate : Nat × Nat × Nat := (2022, 6, 7)


/-! ## Gauteng Revised Consolidated Practice Directive 1/2024 and 2025
mandatory-mediation instruments

The 2024 directive applies to Pretoria and Johannesburg, took effect on
26 February 2024 and was amended on 12 June 2024. The 22 April 2025
Mediation Directive applies only to civil trials, with transitional rules
through 31 December 2026 and a new trial-roll regime from 1 January 2027.
-/

inductive GautengNewCasePlatform
  | courtOnline
  | caseLines
  | manual
  deriving DecidableEq, Repr

def gautengNewCasePlatform : GautengNewCasePlatform := .courtOnline

def gautengHearingDateApplicationsPerFirmPerRollPerDay : Nat := 5
def gautengHearingDateApplicationsPerDivisionPerDay : Nat := 20
def gautengWarrantsAndSubpoenasPerFirmPerWeek : Nat := 80
def gautengUrgentApplicationsExcludedFromDailyDateCap : Bool := true

def gautengHearingDateComplianceStatementRequired : Bool := true
def gautengRegistrarDateAllocationWithoutComplianceStatement : Bool := false
def gautengNewCasesMayBeIssuedOnCaseLines : Bool := false
def gautengFilingUploadConstitutesService : Bool := false
def gautengAfterHoursFilingTreatedAsFollowingCourtDay : Bool := true

structure GautengCivilTrialDateRequest where
  civilTrial : Bool
  commercialCourtCertified : Bool
  accreditedMediatorReportProvided : Bool
  judicialCaseManagerReportProvided : Bool

def ValidGautengCivilTrialDateRequest
    (r : GautengCivilTrialDateRequest) : Prop :=
  if r.civilTrial then
    r.accreditedMediatorReportProvided = true ∨
      (r.commercialCourtCertified = true ∧ r.judicialCaseManagerReportProvided = true)
  else True

theorem gauteng_civil_trial_date_requires_mediation_report
    (r : GautengCivilTrialDateRequest)
    (h : ValidGautengCivilTrialDateRequest r)
    (civil : r.civilTrial) :
    r.accreditedMediatorReportProvided ∨
      (r.commercialCourtCertified ∧ r.judicialCaseManagerReportProvided) := by
  simpa [ValidGautengCivilTrialDateRequest, civil] using h

theorem gauteng_non_trial_date_is_not_subject_to_mandatory_trial_mediation
    (r : GautengCivilTrialDateRequest)
    (nonTrial : r.civilTrial = false) :
    ValidGautengCivilTrialDateRequest r := by
  simp [ValidGautengCivilTrialDateRequest, nonTrial]

def gautengMediationDirectiveEffectiveDate : Nat × Nat × Nat := (2025, 4, 22)
def gautengTrialRollResetDate : Nat × Nat × Nat := (2027, 1, 1)
def gautengFreshTrialEnrolmentWindowMonths : Nat := 18
def gautengRaf2025TrialReportLeadCourtDays : Nat := 7
def gautengNonRaf2026TrialReportLeadCourtDays : Nat := 30

def gautengTrialDateAfterResetRequiresFreshEnrolment
    (scheduledDateYYYYMMDD : Nat) : Bool :=
  scheduledDateYYYYMMDD >= 20270101

theorem gauteng_trial_dates_from_1_january_2027_require_fresh_enrolment
    (scheduledDateYYYYMMDD : Nat)
    (h : scheduledDateYYYYMMDD >= 20270101) :
    gautengTrialDateAfterResetRequiresFreshEnrolment scheduledDateYYYYMMDD = true := by
  simp [gautengTrialDateAfterResetRequiresFreshEnrolment, h]

def gautengMediatorReportDeadlineDays : Nat := 5
def gautengAgreementToMediateLeadDays : Nat := 7
def gautengMediationFeesLeadDays : Nat := 10
def gautengPartyFeedbackDeadlineCourtDays : Nat := 10

theorem gauteng_mediator_report_due_within_five_days :
    gautengMediatorReportDeadlineDays = 5 := rfl
theorem gauteng_agreement_to_mediate_signed_seven_days_before :
    gautengAgreementToMediateLeadDays = 7 := rfl
theorem gauteng_mediation_fees_paid_ten_days_before :
    gautengMediationFeesLeadDays = 10 := rfl
theorem gauteng_party_feedback_due_within_ten_court_days :
    gautengPartyFeedbackDeadlineCourtDays = 10 := rfl

def gautengRule41AProceduralTimeLimitsSuspendedDuringMediation : Bool := true

inductive GautengRule31DefaultJudgmentRoute
  | registrarRule315
  | unopposedMotionCourtRule312
  deriving DecidableEq, Repr

def gautengRule31Route (rule315 : Bool) : GautengRule31DefaultJudgmentRoute :=
  if rule315 then .registrarRule315 else .unopposedMotionCourtRule312

theorem gauteng_rule31_5_default_routes_to_registrar :
    gautengRule31Route true = .registrarRule315 := rfl

theorem gauteng_rule31_2_default_routes_to_unopposed_motion :
    gautengRule31Route false = .unopposedMotionCourtRule312 := rfl

structure GautengRule315DefaultJudgmentChecklist where
  rule315aComplianceCertificate : Prop
  respondentInvitedToElectronicFile : Prop
  completeAccurateChecklist : Prop
  defaultJudgmentRegistrarInvited : Prop
  notSubmittedDuringDiesNon : Prop

def ValidGautengRule315DefaultJudgmentChecklist
    (c : GautengRule315DefaultJudgmentChecklist) : Prop :=
  c.rule315aComplianceCertificate ∧
  c.respondentInvitedToElectronicFile ∧
  c.completeAccurateChecklist ∧
  c.defaultJudgmentRegistrarInvited ∧
  c.notSubmittedDuringDiesNon

theorem gauteng_rule315_requires_complete_checklist_and_registrar_invitation
    (c : GautengRule315DefaultJudgmentChecklist)
    (h : ValidGautengRule315DefaultJudgmentChecklist c) :
    c.completeAccurateChecklist ∧ c.defaultJudgmentRegistrarInvited :=
  ⟨h.2.2.1, h.2.2.2.1⟩


/-! ## GN 7648/2026 — canonical main/local seat inventory

The 16 seat identities below are taken from Columns B and C of the Schedule.
The separate boundary digest records the Column D magisterial-district scope.
-/

inductive GN7648Seat2026
  | makhanda | bhisho | gqeberha | mthatha
  | bloemfontein
  | pretoria | johannesburg
  | pietermaritzburg | durban
  | polokwane | thohoyandou
  | mbombela | middelburg
  | kimberley
  | mahikeng
  | capeTown
  deriving DecidableEq, Repr

def gn7648SeatInventory : List GN7648Seat2026 :=
  [.makhanda, .bhisho, .gqeberha, .mthatha,
   .bloemfontein,
   .pretoria, .johannesburg,
   .pietermaritzburg, .durban,
   .polokwane, .thohoyandou,
   .mbombela, .middelburg,
   .kimberley, .mahikeng, .capeTown]

def gn7648SeatDivision : GN7648Seat2026 → String
  | .makhanda | .bhisho | .gqeberha | .mthatha => "Eastern Cape"
  | .bloemfontein => "Free State"
  | .pretoria | .johannesburg => "Gauteng"
  | .pietermaritzburg | .durban => "KwaZulu-Natal"
  | .polokwane | .thohoyandou => "Limpopo"
  | .mbombela | .middelburg => "Mpumalanga"
  | .kimberley => "Northern Cape"
  | .mahikeng => "North West"
  | .capeTown => "Western Cape"

def gn7648SeatIsMain : GN7648Seat2026 → Bool
  | .makhanda | .bloemfontein | .pretoria | .pietermaritzburg
  | .polokwane | .mbombela | .kimberley | .mahikeng | .capeTown => true
  | _ => false

/-- First printed Schedule page on which the seat row begins. -/
def gn7648SeatSchedulePage : GN7648Seat2026 → Nat
  | .makhanda | .bhisho => 4
  | .gqeberha | .mthatha => 5
  | .bloemfontein | .pretoria => 6
  | .johannesburg | .pietermaritzburg | .durban => 7
  | .polokwane | .thohoyandou | .mbombela => 8
  | .middelburg | .kimberley | .mahikeng => 9
  | .capeTown => 10

def gn7648MainSeatCount : Nat :=
  (gn7648SeatInventory.filter gn7648SeatIsMain).length

def gn7648LocalSeatCount : Nat :=
  (gn7648SeatInventory.filter (fun s => !gn7648SeatIsMain s)).length

def gn7648DivisionInventory : List String :=
  ["Eastern Cape", "Free State", "Gauteng", "KwaZulu-Natal",
   "Limpopo", "Mpumalanga", "Northern Cape", "North West", "Western Cape"]

theorem gn7648_seat_inventory_has_sixteen_unique_seats :
    gn7648SeatInventory.length = 16 ∧ gn7648SeatInventory.Nodup := by
  decide

theorem gn7648_schedule_has_nine_main_seats :
    gn7648MainSeatCount = 9 := by
  decide

theorem gn7648_schedule_has_seven_local_seats :
    gn7648LocalSeatCount = 7 := by
  decide

theorem gn7648_schedule_covers_nine_divisions :
    gn7648DivisionInventory.length = 9 ∧ gn7648DivisionInventory.Nodup := by
  decide

theorem gn7648_johannesburg_is_gauteng_local_seat :
    gn7648SeatDivision .johannesburg = "Gauteng" ∧
      gn7648SeatIsMain .johannesburg = false := by
  decide

theorem gn7648_thohoyandou_is_limpopo_local_seat :
    gn7648SeatDivision .thohoyandou = "Limpopo" ∧
      gn7648SeatIsMain .thohoyandou = false := by
  decide

/-! ## GN 7648/2026 — main/local seat jurisdiction and trial-roll transition

Official source: GN 7648, GG 54935, 2 July 2026, Schedule pp. 4–10;
effective 1 July 2026. Paragraph 2 preserves the former seat-jurisdiction
treatment for proceedings already placed on the trial roll but not concluded
before commencement.
-/

structure GN7648TrialRollTransitionFacts where
  alreadyPlacedOnTrialRollBefore1July2026 : Prop
  notConcludedBefore1July2026 : Prop
  concludedUnderPriorSeatAllocation : Prop

def GN7648TrialRollTransitionCompliant
    (f : GN7648TrialRollTransitionFacts) : Prop :=
  (f.alreadyPlacedOnTrialRollBefore1July2026 ∧
    f.notConcludedBefore1July2026) →
      f.concludedUnderPriorSeatAllocation

theorem gn7648_unconcluded_trial_roll_matters_retain_prior_seat_allocation
    (f : GN7648TrialRollTransitionFacts)
    (h : GN7648TrialRollTransitionCompliant f)
    (placed : f.alreadyPlacedOnTrialRollBefore1July2026)
    (unconcluded : f.notConcludedBefore1July2026) :
    f.concludedUnderPriorSeatAllocation :=
  h ⟨placed, unconcluded⟩

example : GN7648TrialRollTransitionCompliant
    { alreadyPlacedOnTrialRollBefore1July2026 := True
      notConcludedBefore1July2026 := True
      concludedUnderPriorSeatAllocation := True } := by
  simp [GN7648TrialRollTransitionCompliant]

example : ¬ GN7648TrialRollTransitionCompliant
    { alreadyPlacedOnTrialRollBefore1July2026 := True
      notConcludedBefore1July2026 := True
      concludedUnderPriorSeatAllocation := False } := by
  simp [GN7648TrialRollTransitionCompliant]

example : GN7648TrialRollTransitionCompliant
    { alreadyPlacedOnTrialRollBefore1July2026 := False
      notConcludedBefore1July2026 := True
      concludedUnderPriorSeatAllocation := False } := by
  simp [GN7648TrialRollTransitionCompliant]

end SouthAfricanUniformRules
