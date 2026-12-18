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
    (h : ValidNorthWestMediationRecord m)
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
  h afterCommencement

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
  exact notEJustice (h afterCommencement)

end SouthAfricanUniformRules
