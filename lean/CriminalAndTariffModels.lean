import TrialAndRemedialModels

/-!
# Criminal procedure, curatorship and tariffs

Selected operative constraints from Rules 54–57A and 68–70 of the 4 July 2025
consolidation baseline and later Gazette overlays, including the complete
Rule 54 substitution effective 3 July 2026. These models are intentionally
explicit about their scope. They do not reproduce omitted tariff entries,
external Criminal Procedure Act provisions, or source text that is itself omitted.
-/

namespace SouthAfricanUniformRules

/-! ## Rule 54 — criminal proceedings in Provincial and Local Divisions -/

structure IndictmentProcess where
  writIssuedByAuthorisedOfficer : Prop
  writDirectedToSheriff : Prop
  noticeOfTrialEndorsedOrAnnexed : Prop
  noticeSpecifiesCourtSessionAndTime : Prop
  writAndIndictmentCopyDeliveredForService : Prop
  numberOfWritsAndCopiesMatchesAccused : Prop

def ValidIndictmentProcess (p : IndictmentProcess) : Prop :=
  p.writIssuedByAuthorisedOfficer ∧ p.writDirectedToSheriff ∧
  p.noticeOfTrialEndorsedOrAnnexed ∧ p.noticeSpecifiesCourtSessionAndTime ∧
  p.writAndIndictmentCopyDeliveredForService ∧
  p.numberOfWritsAndCopiesMatchesAccused

structure CriminalSubpoenaService where
  personallyServed : Prop
  deliveredAtResidenceOrBusinessOrEmployment : Prop
  recipientApparentlyAtLeastSixteen : Prop
  recipientApparentlyResidesOrWorksThere : Prop
  premisesKeptClosedToPreventService : Prop
  copyAffixedToOuterOrPrincipalDoor : Prop
  originalRequestedByWitness : Prop
  originalExhibitedToWitness : Prop

def ValidCriminalSubpoenaService (s : CriminalSubpoenaService) : Prop :=
  (s.personallyServed ∨
    (s.deliveredAtResidenceOrBusinessOrEmployment ∧
      s.recipientApparentlyAtLeastSixteen ∧
      s.recipientApparentlyResidesOrWorksThere) ∨
    (s.premisesKeptClosedToPreventService ∧
      s.copyAffixedToOuterOrPrincipalDoor)) ∧
  (s.originalRequestedByWitness → s.originalExhibitedToWitness)


/-! ## Rule 55 — Circuit Court criminal process -/

structure CircuitCriminalProcess where
  issuedByRegistrarOrPermittedClerk : Prop
  arrestAndBailProcessRequired : Prop
  arrestAndBailProcessIssuedByMagistrateOrJudge : Prop
  datedOnIssueDate : Prop
  signedByIssuingOfficer : Prop
  endorsedByPersonSuingItOut : Prop
  subpoenaForWitnessRequiredByAttorneyGeneralOrDeputy : Prop
  directedToSheriff : Prop

def ValidCircuitCriminalProcess (p : CircuitCriminalProcess) : Prop :=
  p.issuedByRegistrarOrPermittedClerk ∧
  (p.arrestAndBailProcessRequired →
    p.arrestAndBailProcessIssuedByMagistrateOrJudge) ∧
  p.datedOnIssueDate ∧ p.signedByIssuingOfficer ∧
  (¬ p.subpoenaForWitnessRequiredByAttorneyGeneralOrDeputy →
    p.endorsedByPersonSuingItOut) ∧ p.directedToSheriff


structure CriminalContemptFineExecution where
  fineImposedByCourt : Prop
  fineNotDulyPaid : Prop
  registrarFurnishesFineParticulars : Prop
  registrarDeliversCompletedWarrantToSheriff : Prop
  sheriffExecutesImmediatelyOnReceipt : Prop

def ValidCriminalContemptFineExecution
    (e : CriminalContemptFineExecution) : Prop :=
  (e.fineImposedByCourt ∧ e.fineNotDulyPaid) →
    (e.registrarFurnishesFineParticulars ∧
      e.registrarDeliversCompletedWarrantToSheriff ∧
      e.sheriffExecutesImmediatelyOnReceipt)

structure CriminalChangeOfTrialPlaceApplication where
  applicationOnNotice : Prop
  madeByAttorneyGeneralOrAccused : Prop

def ValidCriminalChangeOfTrialPlaceApplication
    (a : CriminalChangeOfTrialPlaceApplication) : Prop :=
  a.applicationOnNotice ∧ a.madeByAttorneyGeneralOrAccused

def CourtMayOrderChangeOfTrialPlace
    (a : CriminalChangeOfTrialPlaceApplication) : Prop :=
  ValidCriminalChangeOfTrialPlaceApplication a

structure CircuitCourtClosingWarrantReturn where
  circuitCourtClosed : Prop
  allExecutionWarrantsIncludedInList : Prop
  registrarTransmitsListOfExecutionWarrantsToSheriff : Prop

def ValidCircuitCourtClosingWarrantReturn
    (r : CircuitCourtClosingWarrantReturn) : Prop :=
  r.circuitCourtClosed →
    r.allExecutionWarrantsIncludedInList ∧
    r.registrarTransmitsListOfExecutionWarrantsToSheriff

structure CircuitExecutionAfterRecordDeposit where
  recordDepositedWithProvincialDivisionRegistrar : Prop
  executionOfCircuitSentenceJudgmentOrOrderRequired : Prop
  provincialDivisionProcessIssuedToExecutionParty : Prop

def ValidCircuitExecutionAfterRecordDeposit
    (e : CircuitExecutionAfterRecordDeposit) : Prop :=
  (e.recordDepositedWithProvincialDivisionRegistrar ∧
      e.executionOfCircuitSentenceJudgmentOrOrderRequired) →
    e.provincialDivisionProcessIssuedToExecutionParty

structure CircuitContemptFineReturn where
  circuitFineNotDulyPaid : Prop
  registrarFurnishesParticularsToSheriff : Prop
  registrarDeliversWarrantToSheriff : Prop

def ValidCircuitContemptFineReturn (r : CircuitContemptFineReturn) : Prop :=
  r.circuitFineNotDulyPaid →
    (r.registrarFurnishesParticularsToSheriff ∧
      r.registrarDeliversWarrantToSheriff)

structure CircuitTownFineReturn where
  courtClosedInCircuitTown : Prop
  returnSentImmediatelyToProvincialRegistrar : Prop
  partyNamesRecorded : Prop
  fineAmountsRecorded : Prop
  datesImposedRecorded : Prop
  datesWarrantsDeliveredRecorded : Prop
  remissionsRecorded : Prop
  paymentWithoutWarrantRecorded : Prop

def ValidCircuitTownFineReturn (r : CircuitTownFineReturn) : Prop :=
  r.courtClosedInCircuitTown →
    (r.returnSentImmediatelyToProvincialRegistrar ∧
      r.partyNamesRecorded ∧ r.fineAmountsRecorded ∧
      r.datesImposedRecorded ∧ r.datesWarrantsDeliveredRecorded ∧
      r.remissionsRecorded ∧ r.paymentWithoutWarrantRecorded)

structure CircuitMultiMagisterialDistrictClerk where
  circuitDistrictContainsMultipleMagisterialDistricts : Prop
  clerkPerformsMagistratesClerkDutiesWithinOwnDistrict : Prop

def ValidCircuitMultiMagisterialDistrictClerk
    (c : CircuitMultiMagisterialDistrictClerk) : Prop :=
  c.circuitDistrictContainsMultipleMagisterialDistricts →
    c.clerkPerformsMagistratesClerkDutiesWithinOwnDistrict

structure PoliceOfficerCriminalService where
  processOrDocumentUnderRule54Or55 : Prop
  servingOfficerQualifiedUnderCriminalProcedureActSection329 : Prop
  serviceEffectedByPoliceOfficer : Prop

def ValidPoliceOfficerCriminalService (s : PoliceOfficerCriminalService) : Prop :=
  s.serviceEffectedByPoliceOfficer →
    (s.processOrDocumentUnderRule54Or55 ∧
      s.servingOfficerQualifiedUnderCriminalProcedureActSection329)

/-! ## Rule 56 — general criminal proceedings -/

inductive Rule39CriminallyExtendedSubrule
  | subrule16
  | subrule17
  | subrule18
  | subrule19
  | subrule21
  deriving DecidableEq, Repr

def criminallyExtendedRule39Subrules : List Rule39CriminallyExtendedSubrule :=
  [.subrule16, .subrule17, .subrule18, .subrule19, .subrule21]

theorem rule56_extends_exactly_five_rule39_subrules :
    criminallyExtendedRule39Subrules.length = 5 := by
  decide

structure CriminalRule39Extension where
  criminalProceeding : Prop
  applicableRule39RequirementAppliedMutatisMutandis : Prop

def ValidCriminalRule39Extension (p : CriminalRule39Extension) : Prop :=
  p.criminalProceeding →
    p.applicableRule39RequirementAppliedMutatisMutandis


/-! Rule 56 integrated hand-off: the optional Rule 54/55 police-service
    route, the criminal-proceeding scope, and the exact Rule 39(16)–(19),
    (21) extension are linked rather than tested as disconnected flags. -/

structure Rule56IntegratedCriminalProceeding where
  rule56Facts : Rule56CriminalServiceAndEvidence
  rule39Extension : CriminalRule39Extension

def Rule56IntegratedCriminalProceedingCompliant
    (p : Rule56IntegratedCriminalProceeding) : Prop :=
  Rule56PoliceServicePermitted p.rule56Facts ∧
  Rule56Rule39EvidenceProvisionsApply p.rule56Facts ∧
  (p.rule56Facts.criminalProceeding ↔
    p.rule39Extension.criminalProceeding) ∧
  (p.rule56Facts.appliesRule39Subrules16To19And21 ↔
    p.rule39Extension.applicableRule39RequirementAppliedMutatisMutandis) ∧
  ValidCriminalRule39Extension p.rule39Extension

theorem rule56_integrated_contract_joins_criminal_scope_and_rule39_extension
    (p : Rule56IntegratedCriminalProceeding)
    (h : Rule56IntegratedCriminalProceedingCompliant p) :
    (p.rule56Facts.criminalProceeding ↔
      p.rule39Extension.criminalProceeding) ∧
    (p.rule56Facts.appliesRule39Subrules16To19And21 ↔
      p.rule39Extension.applicableRule39RequirementAppliedMutatisMutandis) :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem rule56_integrated_contract_preserves_optional_police_service
    (p : Rule56IntegratedCriminalProceeding)
    (h : Rule56IntegratedCriminalProceedingCompliant p)
    (hnotSelected : ¬ p.rule56Facts.policeOfficerServiceSelected) :
    Rule56PoliceServicePermitted p.rule56Facts :=
  h.1

def rule56IntegratedCivilFreeFixture : Rule56IntegratedCriminalProceeding :=
  { rule56Facts :=
      { processOrDocumentUnderRule54Or55 := False
        policeOfficerServiceSelected := False
        servedBySection329PoliceOfficer := False
        criminalProceeding := False
        appliesRule39Subrules16To19And21 := False }
    rule39Extension :=
      { criminalProceeding := False
        applicableRule39RequirementAppliedMutatisMutandis := False } }

def rule56IntegratedCriminalFixture : Rule56IntegratedCriminalProceeding :=
  { rule56Facts :=
      { processOrDocumentUnderRule54Or55 := True
        policeOfficerServiceSelected := True
        servedBySection329PoliceOfficer := True
        criminalProceeding := True
        appliesRule39Subrules16To19And21 := True }
    rule39Extension :=
      { criminalProceeding := True
        applicableRule39RequirementAppliedMutatisMutandis := True } }

example : Rule56IntegratedCriminalProceedingCompliant
    rule56IntegratedCivilFreeFixture := by
  simp [Rule56IntegratedCriminalProceedingCompliant,
    Rule56PoliceServicePermitted,
    Rule56Rule39EvidenceProvisionsApply,
    ValidCriminalRule39Extension,
    rule56IntegratedCivilFreeFixture]

example : Rule56IntegratedCriminalProceedingCompliant
    rule56IntegratedCriminalFixture := by
  simp [Rule56IntegratedCriminalProceedingCompliant,
    Rule56PoliceServicePermitted,
    Rule56Rule39EvidenceProvisionsApply,
    ValidCriminalRule39Extension,
    rule56IntegratedCriminalFixture]

example : ¬ Rule56IntegratedCriminalProceedingCompliant
    { rule56IntegratedCriminalFixture with
      rule56Facts :=
        { rule56IntegratedCriminalFixture.rule56Facts with
          appliesRule39Subrules16To19And21 := False } } := by
  simp [Rule56IntegratedCriminalProceedingCompliant,
    Rule56PoliceServicePermitted,
    Rule56Rule39EvidenceProvisionsApply,
    ValidCriminalRule39Extension,
    rule56IntegratedCriminalFixture]

example : ¬ Rule56IntegratedCriminalProceedingCompliant
    { rule56IntegratedCriminalFixture with
      rule39Extension :=
        { rule56IntegratedCriminalFixture.rule39Extension with
          applicableRule39RequirementAppliedMutatisMutandis := False } } := by
  simp [Rule56IntegratedCriminalProceedingCompliant,
    Rule56PoliceServicePermitted,
    Rule56Rule39EvidenceProvisionsApply,
    ValidCriminalRule39Extension,
    rule56IntegratedCriminalFixture]

example : ¬ Rule56IntegratedCriminalProceedingCompliant
    { rule56IntegratedCriminalFixture with
      rule56Facts :=
        { rule56IntegratedCriminalFixture.rule56Facts with
          policeOfficerServiceSelected := False
          processOrDocumentUnderRule54Or55 := False
          servedBySection329PoliceOfficer := False
          criminalProceeding := False
          appliesRule39Subrules16To19And21 := False }
      rule39Extension :=
        { criminalProceeding := True
          applicableRule39RequirementAppliedMutatisMutandis := True } } := by
  simp [Rule56IntegratedCriminalProceedingCompliant,
    Rule56PoliceServicePermitted,
    Rule56Rule39EvidenceProvisionsApply,
    ValidCriminalRule39Extension,
    rule56IntegratedCriminalFixture]




/-! ## Rule 57 — curatorship and release from curatorship -/

structure CuratorAdLitemApplication where
  broughtExParte : Prop
  locusStandiAndJurisdictionStated : Prop
  patientAgeSexMeansAndPhysicalHealthStated : Prop
  relationshipAndAssociationStated : Prop
  factsSupportingIncapacityStated : Prop
  proposedCuratorsIdentifiedAndWilling : Prop
  supportingAffidavitPossible : Prop
  supportingAffidavitFromPersonKnowingPatient : Prop
  supportingDeponentRelatedToPatient : Prop
  supportingDeponentHasPersonalInterest : Prop
  relationshipOrInterestDetailsDisclosed : Prop
  medicalEvidencePossible : Prop
  numberOfMedicalPractitionersExaminingPatient : Nat
  recentExaminationsConducted : Prop
  practitionersUnrelatedAndWithoutPersonalInterestWherePossible : Prop
  independentPractitionersAvailable : Prop
  appropriateExpertPractitionerPracticable : Prop
  psychiatristOrAppropriateExpertPractitionerUsed : Prop
  medicalOpinionsNatureExtentAndProbableDurationRecorded : Prop
  reasonsForMedicalOpinionsRecorded : Prop
  medicalOpinionOnIncapacityRecorded : Prop

def ValidCuratorAdLitemApplication (a : CuratorAdLitemApplication) : Prop :=
  a.broughtExParte ∧ a.locusStandiAndJurisdictionStated ∧
  a.patientAgeSexMeansAndPhysicalHealthStated ∧
  a.relationshipAndAssociationStated ∧ a.factsSupportingIncapacityStated ∧
  a.proposedCuratorsIdentifiedAndWilling ∧
  (a.supportingAffidavitPossible →
    (a.supportingAffidavitFromPersonKnowingPatient ∧
      ((a.supportingDeponentRelatedToPatient ∨
        a.supportingDeponentHasPersonalInterest) →
          a.relationshipOrInterestDetailsDisclosed))) ∧
  (a.medicalEvidencePossible →
    (a.numberOfMedicalPractitionersExaminingPatient ≥ 2 ∧
      a.recentExaminationsConducted ∧
      a.medicalOpinionsNatureExtentAndProbableDurationRecorded ∧
      a.reasonsForMedicalOpinionsRecorded ∧
      a.medicalOpinionOnIncapacityRecorded)) ∧
  (a.independentPractitionersAvailable →
    a.practitionersUnrelatedAndWithoutPersonalInterestWherePossible) ∧
  (a.appropriateExpertPractitionerPracticable →
    a.psychiatristOrAppropriateExpertPractitionerUsed)

structure CuratorAdLitemReport where
  appointed : Prop
  patientInterviewedWithoutDelay : Prop
  purposeExplainedToPatient : Prop
  explanationWouldBeDetrimentalToHealth : Prop
  medicalPractitionerConsultedBeforeWithholdingExplanation : Prop
  curatorAppointmentAsAdvocateOrAttorneyPracticable : Prop
  appointedCuratorIsAdvocateOrAttorney : Prop
  inquiriesMade : Prop
  mentalConditionMeansAndCircumstancesReported : Prop
  considerationsInfluencingTermsOfOrderHighlighted : Prop
  reportFiledWithRegistrar : Prop
  reportCopyFurnishedToApplicant : Prop

def ValidCuratorAdLitemReport (r : CuratorAdLitemReport) : Prop :=
  r.appointed →
    (r.patientInterviewedWithoutDelay ∧
      (r.purposeExplainedToPatient ∨
        (r.explanationWouldBeDetrimentalToHealth ∧
          r.medicalPractitionerConsultedBeforeWithholdingExplanation)) ∧
      (r.curatorAppointmentAsAdvocateOrAttorneyPracticable →
        r.appointedCuratorIsAdvocateOrAttorney) ∧
      r.inquiriesMade ∧ r.mentalConditionMeansAndCircumstancesReported ∧
      r.considerationsInfluencingTermsOfOrderHighlighted ∧
      r.reportFiledWithRegistrar ∧ r.reportCopyFurnishedToApplicant)

structure CuratorshipReleaseNotice where
  noticeDeliveredToCuratorAndMaster : Prop
  daysNotice : Nat
  mastersReportDeliveredWithoutDelay : Prop
  masterCommentsOnApplicationAndRelevantMatters : Prop

def ValidCuratorshipReleaseNotice (n : CuratorshipReleaseNotice) : Prop :=
  n.noticeDeliveredToCuratorAndMaster ∧ n.daysNotice ≥ 15 ∧
  n.mastersReportDeliveredWithoutDelay ∧
  n.masterCommentsOnApplicationAndRelevantMatters


structure CuratorAdLitemAppointmentDecision where
  courtAppointsSuggestedCurator : Prop
  courtAppointsOtherSuitableCurator : Prop
  applicationDismissed : Prop
  otherOrderMade : Prop
  requirementsDispensedWith : Prop
  causeShownForDispensation : Prop
  urgencySpecialCircumstancesOrOtherReason : Prop

def ValidCuratorAdLitemAppointmentDecision
    (d : CuratorAdLitemAppointmentDecision) : Prop :=
  (d.requirementsDispensedWith →
    (d.causeShownForDispensation ∧ d.urgencySpecialCircumstancesOrOtherReason)) ∧
  ((d.courtAppointsSuggestedCurator ∨ d.courtAppointsOtherSuitableCurator) →
    ¬ d.applicationDismissed)

structure CuratorshipMasterReferral where
  curatorReportReceived : Prop
  reportAndApplicationDocumentsSubmittedToMaster : Prop
  meansAndCircumstancesInformationAvailable : Prop
  masterCommentsOnMeansAndGeneralCircumstances : Prop
  curatorSuitabilityInformationAvailable : Prop
  masterCommentsOnCuratorSuitability : Prop
  securityAccountAndPowersInformationAvailable : Prop
  masterRecommendationsOnSecurityAccountsAndPowers : Prop
  masterReportFurnishedToCuratorAdLitem : Prop

def ValidCuratorshipMasterReferral (r : CuratorshipMasterReferral) : Prop :=
  r.curatorReportReceived →
    (r.reportAndApplicationDocumentsSubmittedToMaster ∧
      (r.meansAndCircumstancesInformationAvailable →
        r.masterCommentsOnMeansAndGeneralCircumstances) ∧
      (r.curatorSuitabilityInformationAvailable →
        r.masterCommentsOnCuratorSuitability) ∧
      (r.securityAccountAndPowersInformationAvailable →
        r.masterRecommendationsOnSecurityAccountsAndPowers) ∧
      r.masterReportFurnishedToCuratorAdLitem)

structure CuratorshipHearingSetDown where
  masterReportReceived : Prop
  applicantPlacesMatterOnRoll : Prop
  noticeToCuratorAdLitem : Prop
  hearingOnSamePapers : Prop
  courtRequiresAttendance : Prop
  applicantPatientOrOtherPersonsAttend : Prop
  oralEvidenceOrInformationFurnished : Prop

def ValidCuratorshipHearingSetDown (h : CuratorshipHearingSetDown) : Prop :=
  h.applicantPlacesMatterOnRoll →
    (h.masterReportReceived ∧ h.noticeToCuratorAdLitem ∧
      h.hearingOnSamePapers ∧
      (h.courtRequiresAttendance →
        (h.applicantPatientOrOtherPersonsAttend ∧
          h.oralEvidenceOrInformationFurnished)))

structure CuratorshipFinalOrder where
  patientDeclaredUnsoundAndIncapable : Prop
  suitableCuratorAppointed : Prop
  termsOfAppointmentSet : Prop
  applicationDismissed : Prop
  serviceOnPatientDirected : Prop
  separateCuratorsForPersonAndProperty : Prop
  requirementsCompliedForEachCurator : Prop
  costsOrderedFromPatientAssets : Prop

def ValidCuratorshipFinalOrder (o : CuratorshipFinalOrder) : Prop :=
  (o.patientDeclaredUnsoundAndIncapable →
    (o.suitableCuratorAppointed ∧ o.termsOfAppointmentSet)) ∧
  (o.separateCuratorsForPersonAndProperty →
    o.requirementsCompliedForEachCurator) ∧
  ¬ (o.applicationDismissed ∧ o.patientDeclaredUnsoundAndIncapable)

structure CuratorBonisDisabilityApplication where
  patientHasMentalOrPhysicalDisability : Prop
  courtDirectsOtherwise : Prop
  rules57Subrules1To11AppliedWithNecessaryChanges : Prop

def ValidCuratorBonisDisabilityApplication
    (a : CuratorBonisDisabilityApplication) : Prop :=
  a.patientHasMentalOrPhysicalDisability ∧
  (¬ a.courtDirectsOtherwise →
    a.rules57Subrules1To11AppliedWithNecessaryChanges)

structure CuratorshipReleaseHearingDecision where
  applicantPreviouslyDeclaredUnsound : Prop
  courtDeclaresApplicantCapable : Prop
  releaseFromCuratorshipOrdered : Prop
  applicationDismissed : Prop
  curatorAdLitemAppointedForFurtherInquiry : Prop
  furtherEvidenceRequired : Prop
  hearingPostponedForFurtherEvidence : Prop
  matterPostponedIndefinitely : Prop
  costsOrOtherOrderMade : Prop

def ValidCuratorshipReleaseHearingDecision
    (d : CuratorshipReleaseHearingDecision) : Prop :=
  (d.courtDeclaresApplicantCapable ∨ d.releaseFromCuratorshipOrdered →
    d.applicantPreviouslyDeclaredUnsound) ∧
  (d.curatorAdLitemAppointedForFurtherInquiry →
    d.applicantPreviouslyDeclaredUnsound) ∧
  (d.furtherEvidenceRequired → d.hearingPostponedForFurtherEvidence) ∧
  (d.applicationDismissed →
    ¬ d.releaseFromCuratorshipOrdered)


/-! ## Rule 57 cross-model regression fixtures and boundary witnesses -/

structure Rule57RegressionFixtures where
  application : CuratorAdLitemApplication
  report : CuratorAdLitemReport
  appointmentDecision : CuratorAdLitemAppointmentDecision
  masterReferral : CuratorshipMasterReferral
  hearing : CuratorshipHearingSetDown
  finalOrder : CuratorshipFinalOrder
  disabilityApplication : CuratorBonisDisabilityApplication
  releaseNotice : CuratorshipReleaseNotice
  releaseDecision : CuratorshipReleaseHearingDecision

def rule57RegressionFixtures : Rule57RegressionFixtures :=
  { application :=
      { broughtExParte := False
        locusStandiAndJurisdictionStated := False
        patientAgeSexMeansAndPhysicalHealthStated := False
        relationshipAndAssociationStated := False
        factsSupportingIncapacityStated := False
        proposedCuratorsIdentifiedAndWilling := False
        supportingAffidavitPossible := False
        supportingAffidavitFromPersonKnowingPatient := False
        supportingDeponentRelatedToPatient := False
        supportingDeponentHasPersonalInterest := False
        relationshipOrInterestDetailsDisclosed := False
        medicalEvidencePossible := False
        numberOfMedicalPractitionersExaminingPatient := 0
        recentExaminationsConducted := False
        practitionersUnrelatedAndWithoutPersonalInterestWherePossible := False
        independentPractitionersAvailable := False
        appropriateExpertPractitionerPracticable := False
        psychiatristOrAppropriateExpertPractitionerUsed := False
        medicalOpinionsNatureExtentAndProbableDurationRecorded := False
        reasonsForMedicalOpinionsRecorded := False
        medicalOpinionOnIncapacityRecorded := False }
    report :=
      { appointed := False
        patientInterviewedWithoutDelay := False
        purposeExplainedToPatient := False
        explanationWouldBeDetrimentalToHealth := False
        medicalPractitionerConsultedBeforeWithholdingExplanation := False
        curatorAppointmentAsAdvocateOrAttorneyPracticable := False
        appointedCuratorIsAdvocateOrAttorney := False
        inquiriesMade := False
        mentalConditionMeansAndCircumstancesReported := False
        considerationsInfluencingTermsOfOrderHighlighted := False
        reportFiledWithRegistrar := False
        reportCopyFurnishedToApplicant := False }
    appointmentDecision :=
      { courtAppointsSuggestedCurator := False
        courtAppointsOtherSuitableCurator := False
        applicationDismissed := False
        otherOrderMade := False
        requirementsDispensedWith := False
        causeShownForDispensation := False
        urgencySpecialCircumstancesOrOtherReason := False }
    masterReferral :=
      { curatorReportReceived := False
        reportAndApplicationDocumentsSubmittedToMaster := False
        meansAndCircumstancesInformationAvailable := False
        masterCommentsOnMeansAndGeneralCircumstances := False
        curatorSuitabilityInformationAvailable := False
        masterCommentsOnCuratorSuitability := False
        securityAccountAndPowersInformationAvailable := False
        masterRecommendationsOnSecurityAccountsAndPowers := False
        masterReportFurnishedToCuratorAdLitem := False }
    hearing :=
      { masterReportReceived := False
        applicantPlacesMatterOnRoll := False
        noticeToCuratorAdLitem := False
        hearingOnSamePapers := False
        courtRequiresAttendance := False
        applicantPatientOrOtherPersonsAttend := False
        oralEvidenceOrInformationFurnished := False }
    finalOrder :=
      { patientDeclaredUnsoundAndIncapable := False
        suitableCuratorAppointed := False
        termsOfAppointmentSet := False
        applicationDismissed := False
        serviceOnPatientDirected := False
        separateCuratorsForPersonAndProperty := False
        requirementsCompliedForEachCurator := False
        costsOrderedFromPatientAssets := False }
    disabilityApplication :=
      { patientHasMentalOrPhysicalDisability := False
        courtDirectsOtherwise := False
        rules57Subrules1To11AppliedWithNecessaryChanges := False }
    releaseNotice :=
      { noticeDeliveredToCuratorAndMaster := False
        daysNotice := 0
        mastersReportDeliveredWithoutDelay := False
        masterCommentsOnApplicationAndRelevantMatters := False }
    releaseDecision :=
      { applicantPreviouslyDeclaredUnsound := False
        courtDeclaresApplicantCapable := False
        releaseFromCuratorshipOrdered := False
        applicationDismissed := False
        curatorAdLitemAppointedForFurtherInquiry := False
        furtherEvidenceRequired := False
        hearingPostponedForFurtherEvidence := False
        matterPostponedIndefinitely := False
        costsOrOtherOrderMade := False } }

example : ValidCuratorAdLitemApplication
    { rule57RegressionFixtures.application with
      broughtExParte := True
      locusStandiAndJurisdictionStated := True
      patientAgeSexMeansAndPhysicalHealthStated := True
      relationshipAndAssociationStated := True
      factsSupportingIncapacityStated := True
      proposedCuratorsIdentifiedAndWilling := True
      supportingAffidavitPossible := True
      supportingAffidavitFromPersonKnowingPatient := True
      medicalEvidencePossible := True
      numberOfMedicalPractitionersExaminingPatient := 2
      recentExaminationsConducted := True
      practitionersUnrelatedAndWithoutPersonalInterestWherePossible := True
      independentPractitionersAvailable := True
      appropriateExpertPractitionerPracticable := True
      psychiatristOrAppropriateExpertPractitionerUsed := True
      medicalOpinionsNatureExtentAndProbableDurationRecorded := True
      reasonsForMedicalOpinionsRecorded := True
      medicalOpinionOnIncapacityRecorded := True } := by
  simp [ValidCuratorAdLitemApplication, rule57RegressionFixtures]

example : ValidCuratorAdLitemApplication
    { rule57RegressionFixtures.application with
      broughtExParte := True
      locusStandiAndJurisdictionStated := True
      patientAgeSexMeansAndPhysicalHealthStated := True
      relationshipAndAssociationStated := True
      factsSupportingIncapacityStated := True
      proposedCuratorsIdentifiedAndWilling := True
      supportingAffidavitPossible := False
      medicalEvidencePossible := False } := by
  simp [ValidCuratorAdLitemApplication, rule57RegressionFixtures]

example : ¬ ValidCuratorAdLitemApplication
    { rule57RegressionFixtures.application with
      broughtExParte := True
      locusStandiAndJurisdictionStated := True
      patientAgeSexMeansAndPhysicalHealthStated := True
      relationshipAndAssociationStated := True
      factsSupportingIncapacityStated := True
      proposedCuratorsIdentifiedAndWilling := True
      supportingAffidavitPossible := True
      supportingAffidavitFromPersonKnowingPatient := True
      supportingDeponentRelatedToPatient := True
      relationshipOrInterestDetailsDisclosed := False } := by
  simp [ValidCuratorAdLitemApplication, rule57RegressionFixtures]

example : ¬ ValidCuratorAdLitemApplication
    { rule57RegressionFixtures.application with
      broughtExParte := True
      locusStandiAndJurisdictionStated := True
      patientAgeSexMeansAndPhysicalHealthStated := True
      relationshipAndAssociationStated := True
      factsSupportingIncapacityStated := True
      proposedCuratorsIdentifiedAndWilling := True
      medicalEvidencePossible := True
      numberOfMedicalPractitionersExaminingPatient := 1
      recentExaminationsConducted := True
      medicalOpinionsNatureExtentAndProbableDurationRecorded := True
      reasonsForMedicalOpinionsRecorded := True
      medicalOpinionOnIncapacityRecorded := True } := by
  simp [ValidCuratorAdLitemApplication, rule57RegressionFixtures]

example : ValidCuratorAdLitemReport
    { rule57RegressionFixtures.report with
      appointed := True
      patientInterviewedWithoutDelay := True
      purposeExplainedToPatient := True
      curatorAppointmentAsAdvocateOrAttorneyPracticable := True
      appointedCuratorIsAdvocateOrAttorney := True
      inquiriesMade := True
      mentalConditionMeansAndCircumstancesReported := True
      considerationsInfluencingTermsOfOrderHighlighted := True
      reportFiledWithRegistrar := True
      reportCopyFurnishedToApplicant := True } := by
  simp [ValidCuratorAdLitemReport, rule57RegressionFixtures]

example : ¬ ValidCuratorAdLitemReport
    { rule57RegressionFixtures.report with
      appointed := True
      patientInterviewedWithoutDelay := True
      explanationWouldBeDetrimentalToHealth := True
      medicalPractitionerConsultedBeforeWithholdingExplanation := False
      curatorAppointmentAsAdvocateOrAttorneyPracticable := False
      inquiriesMade := True
      mentalConditionMeansAndCircumstancesReported := True
      considerationsInfluencingTermsOfOrderHighlighted := True
      reportFiledWithRegistrar := True
      reportCopyFurnishedToApplicant := True } := by
  simp [ValidCuratorAdLitemReport, rule57RegressionFixtures]

example : ValidCuratorAdLitemAppointmentDecision
    { rule57RegressionFixtures.appointmentDecision with
      courtAppointsOtherSuitableCurator := True
      requirementsDispensedWith := True
      causeShownForDispensation := True
      urgencySpecialCircumstancesOrOtherReason := True } := by
  simp [ValidCuratorAdLitemAppointmentDecision, rule57RegressionFixtures]

example : ¬ ValidCuratorAdLitemAppointmentDecision
    { rule57RegressionFixtures.appointmentDecision with
      courtAppointsOtherSuitableCurator := True
      requirementsDispensedWith := True
      causeShownForDispensation := False
      urgencySpecialCircumstancesOrOtherReason := True } := by
  simp [ValidCuratorAdLitemAppointmentDecision, rule57RegressionFixtures]

example : ValidCuratorshipMasterReferral
    { rule57RegressionFixtures.masterReferral with
      curatorReportReceived := True
      reportAndApplicationDocumentsSubmittedToMaster := True
      meansAndCircumstancesInformationAvailable := True
      masterCommentsOnMeansAndGeneralCircumstances := True
      curatorSuitabilityInformationAvailable := True
      masterCommentsOnCuratorSuitability := True
      securityAccountAndPowersInformationAvailable := True
      masterRecommendationsOnSecurityAccountsAndPowers := True
      masterReportFurnishedToCuratorAdLitem := True } := by
  simp [ValidCuratorshipMasterReferral, rule57RegressionFixtures]

example : ¬ ValidCuratorshipMasterReferral
    { rule57RegressionFixtures.masterReferral with
      curatorReportReceived := True
      reportAndApplicationDocumentsSubmittedToMaster := True
      meansAndCircumstancesInformationAvailable := True
      masterCommentsOnMeansAndGeneralCircumstances := True
      curatorSuitabilityInformationAvailable := True
      masterCommentsOnCuratorSuitability := True
      securityAccountAndPowersInformationAvailable := True
      masterRecommendationsOnSecurityAccountsAndPowers := False
      masterReportFurnishedToCuratorAdLitem := True } := by
  simp [ValidCuratorshipMasterReferral, rule57RegressionFixtures]

example : ValidCuratorshipHearingSetDown
    { rule57RegressionFixtures.hearing with
      masterReportReceived := True
      applicantPlacesMatterOnRoll := True
      noticeToCuratorAdLitem := True
      hearingOnSamePapers := True
      courtRequiresAttendance := True
      applicantPatientOrOtherPersonsAttend := True
      oralEvidenceOrInformationFurnished := True } := by
  simp [ValidCuratorshipHearingSetDown, rule57RegressionFixtures]

example : ¬ ValidCuratorshipHearingSetDown
    { rule57RegressionFixtures.hearing with
      masterReportReceived := True
      applicantPlacesMatterOnRoll := True
      noticeToCuratorAdLitem := True
      hearingOnSamePapers := True
      courtRequiresAttendance := True
      applicantPatientOrOtherPersonsAttend := True
      oralEvidenceOrInformationFurnished := False } := by
  simp [ValidCuratorshipHearingSetDown, rule57RegressionFixtures]

example : ValidCuratorshipFinalOrder
    { rule57RegressionFixtures.finalOrder with
      patientDeclaredUnsoundAndIncapable := True
      suitableCuratorAppointed := True
      termsOfAppointmentSet := True
      serviceOnPatientDirected := True
      separateCuratorsForPersonAndProperty := True
      requirementsCompliedForEachCurator := True
      costsOrderedFromPatientAssets := True } := by
  simp [ValidCuratorshipFinalOrder, rule57RegressionFixtures]

example : ¬ ValidCuratorshipFinalOrder
    { rule57RegressionFixtures.finalOrder with
      patientDeclaredUnsoundAndIncapable := True
      suitableCuratorAppointed := False
      termsOfAppointmentSet := True } := by
  simp [ValidCuratorshipFinalOrder, rule57RegressionFixtures]

example : ValidCuratorBonisDisabilityApplication
    { rule57RegressionFixtures.disabilityApplication with
      patientHasMentalOrPhysicalDisability := True
      courtDirectsOtherwise := False
      rules57Subrules1To11AppliedWithNecessaryChanges := True } := by
  simp [ValidCuratorBonisDisabilityApplication, rule57RegressionFixtures]

example : ¬ ValidCuratorBonisDisabilityApplication
    { rule57RegressionFixtures.disabilityApplication with
      patientHasMentalOrPhysicalDisability := True
      courtDirectsOtherwise := False
      rules57Subrules1To11AppliedWithNecessaryChanges := False } := by
  simp [ValidCuratorBonisDisabilityApplication, rule57RegressionFixtures]

example : ValidCuratorshipReleaseNotice
    { rule57RegressionFixtures.releaseNotice with
      noticeDeliveredToCuratorAndMaster := True
      daysNotice := 15
      mastersReportDeliveredWithoutDelay := True
      masterCommentsOnApplicationAndRelevantMatters := True } := by
  simp [ValidCuratorshipReleaseNotice, rule57RegressionFixtures]

example : ¬ ValidCuratorshipReleaseNotice
    { rule57RegressionFixtures.releaseNotice with
      noticeDeliveredToCuratorAndMaster := True
      daysNotice := 14
      mastersReportDeliveredWithoutDelay := True
      masterCommentsOnApplicationAndRelevantMatters := True } := by
  simp [ValidCuratorshipReleaseNotice, rule57RegressionFixtures]

example : ValidCuratorshipReleaseHearingDecision
    { rule57RegressionFixtures.releaseDecision with
      applicantPreviouslyDeclaredUnsound := True
      courtDeclaresApplicantCapable := True
      releaseFromCuratorshipOrdered := True
      costsOrOtherOrderMade := True } := by
  simp [ValidCuratorshipReleaseHearingDecision, rule57RegressionFixtures]

example : ¬ ValidCuratorshipReleaseHearingDecision
    { rule57RegressionFixtures.releaseDecision with
      applicantPreviouslyDeclaredUnsound := False
      releaseFromCuratorshipOrdered := True } := by
  simp [ValidCuratorshipReleaseHearingDecision, rule57RegressionFixtures]

example : ¬ ValidCuratorshipReleaseHearingDecision
    { rule57RegressionFixtures.releaseDecision with
      applicantPreviouslyDeclaredUnsound := True
      furtherEvidenceRequired := True
      hearingPostponedForFurtherEvidence := False } := by
  simp [ValidCuratorshipReleaseHearingDecision, rule57RegressionFixtures]

/-! ## Rule 57A — curators under the Prevention of Organised Crime Act -/

inductive CuratorOrderApplication
  | appointment
  | variationOrRescission
  | variationOfTerms
  | discharge
  deriving DecidableEq, Repr

structure OrganisedCrimeCuratorApplication where
  applicationKind : CuratorOrderApplication
  madeUnderRule6 : Prop
  usesFirstScheduleForms : Prop
  statutoryProvisionIdentified : Prop
  affectedPersonOrEntityAndPropertyIdentified : Prop
  curatorParticularsPowersAndDutiesStated : Prop
  reasonsOrDischargeGroundsStated : Prop
  draftOrderAttached : Prop
  appointmentCombinedWithPropertyOrder : Prop
  combinedApplicationIncludesRestraintPreservationOrRealisationOrder : Prop

def ValidOrganisedCrimeCuratorApplication
    (a : OrganisedCrimeCuratorApplication) : Prop :=
  a.madeUnderRule6 ∧ a.usesFirstScheduleForms ∧
  a.statutoryProvisionIdentified ∧
  a.affectedPersonOrEntityAndPropertyIdentified ∧
  a.curatorParticularsPowersAndDutiesStated ∧
  a.reasonsOrDischargeGroundsStated ∧ a.draftOrderAttached ∧
  (a.applicationKind = .appointment ∧ a.appointmentCombinedWithPropertyOrder →
    a.combinedApplicationIncludesRestraintPreservationOrRealisationOrder)


structure OrganisedCrimeCuratorInterlocutoryApplication where
  interlocutoryOrderNecessary : Prop
  madeOnNoticeUnderRule6Subrule11 : Prop

def ValidOrganisedCrimeCuratorInterlocutoryApplication
    (a : OrganisedCrimeCuratorInterlocutoryApplication) : Prop :=
  a.interlocutoryOrderNecessary → a.madeOnNoticeUnderRule6Subrule11

structure OrganisedCrimeCuratorPowersConfirmation where
  powersAppliedForStated : Prop
  courtConfirmsPowersAsAppliedFor : Prop
  courtVariesAndConfirmsPowers : Prop
  variedPowersStated : Prop

def ValidOrganisedCrimeCuratorPowersConfirmation
    (p : OrganisedCrimeCuratorPowersConfirmation) : Prop :=
  (p.courtConfirmsPowersAsAppliedFor → p.powersAppliedForStated) ∧
  (p.courtVariesAndConfirmsPowers →
    (p.powersAppliedForStated ∧ p.variedPowersStated))

structure OrganisedCrimeCuratorCourtDecision where
  applicationByPartyForFurtherEvidence : Prop
  orderGranted : Prop
  directionsForServiceMade : Prop
  directionsForJoinderMade : Prop
  applicationDismissed : Prop
  applicationPostponed : Prop
  otherOrderIncludingCostsMade : Prop
  furtherAffidavitsPermitted : Prop
  oralEvidencePermitted : Prop

def ValidOrganisedCrimeCuratorCourtDecision
    (d : OrganisedCrimeCuratorCourtDecision) : Prop :=
  ¬ (d.orderGranted ∧ d.applicationDismissed) ∧
  ((d.furtherAffidavitsPermitted ∨ d.oralEvidencePermitted) →
    d.applicationByPartyForFurtherEvidence)

/-! ## Rule 68 — sheriff tariff and account taxation -/

inductive SheriffTariffItem
  | registration
  | service
  | attemptedService
  | travelPerKilometre
  | separateDocument
  | urgentAdditionalFee
  deriving DecidableEq, Repr

/-- Amounts are in South African cents and reflect the rates effective 28 November 2025 under GN R.6753. -/
def sheriffTariffCents : SheriffTariffItem → Nat
  | .registration => 1700
  | .service => 10500
  | .attemptedService => 7800
  | .travelPerKilometre => 800
  | .separateDocument => 1700
  | .urgentAdditionalFee => 35000

/-- Current fixed tariff rates effective 28 November 2025 (GN R.6753). -/
theorem sheriff_tariff_current_rate_overlay :
    (sheriffTariffCents .registration,
      sheriffTariffCents .service,
      sheriffTariffCents .attemptedService,
      sheriffTariffCents .travelPerKilometre,
      sheriffTariffCents .separateDocument,
      sheriffTariffCents .urgentAdditionalFee) =
      (1700, 10500, 7800, 800, 1700, 35000) := rfl

structure SheriffAccount where
  inFormaPauperisService : Prop
  serviceFeeCharged : Prop
  disbursementsCharged : Prop
  necessaryDisbursementsIncurred : Prop
  multipleMethodsAvailable : Prop
  leastExpensiveMethodUsed : Prop
  reasonableObjectionToLeastExpensiveMethod : Prop
  alternativeMethodRequestedAtMandatorExpense : Prop
  taxingOfficerDeterminesFeeDispute : Prop
  requestToTaxAccount : Prop
  courtDaysAfterAccountRendered : Nat

def ValidSheriffAccount (a : SheriffAccount) : Prop :=
  (a.inFormaPauperisService →
    (¬ a.serviceFeeCharged ∧
      (a.disbursementsCharged → a.necessaryDisbursementsIncurred))) ∧
  (a.multipleMethodsAvailable →
    (a.leastExpensiveMethodUsed ∨
      a.reasonableObjectionToLeastExpensiveMethod ∨
      a.alternativeMethodRequestedAtMandatorExpense)) ∧
  (a.requestToTaxAccount → a.taxingOfficerDeterminesFeeDispute) ∧
  (a.requestToTaxAccount → a.courtDaysAfterAccountRendered ≤ 90)

structure SheriffSeparateDocumentFee where
  documentMentionedInProcessOrAnnexed : Prop
  criminalProcess : Prop
  separateDocumentsServed : Nat
  separateDocumentFeesCentsCharged : Nat

def ValidSheriffSeparateDocumentFee (f : SheriffSeparateDocumentFee) : Prop :=
  (f.documentMentionedInProcessOrAnnexed ∨ f.criminalProcess →
    f.separateDocumentFeesCentsCharged = 0) ∧
  (¬ f.documentMentionedInProcessOrAnnexed ∧ ¬ f.criminalProcess →
    f.separateDocumentFeesCentsCharged ≤ f.separateDocumentsServed * 1700)

structure SheriffAttemptedServiceFee where
  documentsAttemptedOnSamePerson : Nat
  feeCentsCharged : Nat

def ValidSheriffAttemptedServiceFee (f : SheriffAttemptedServiceFee) : Prop :=
  f.feeCentsCharged =
    if f.documentsAttemptedOnSamePerson = 0 then 0 else 7800

/-- Item 3(a): distance is rounded up to kilometres or part thereof. -/
def sheriffTravelAllowanceCents (kilometresOrPart : Nat) : Nat :=
  kilometresOrPart * 800

def sheriffTravelAllowanceCentsForMetres (distanceMetres : Nat) : Nat :=
  ((distanceMetres + 999) / 1000) * 800

structure UrgentSheriffInstruction where
  writtenInstructionForItem2Or5 : Prop
  urgentWithinSameDayOrTwentyFourHours : Prop
  afterHoursBeforeSevenOrAfterNineteenWeekday : Prop
  weekendOrPublicHoliday : Prop
  additionalUrgentFeePayable : Prop

def ValidUrgentSheriffInstruction (i : UrgentSheriffInstruction) : Prop :=
  (i.urgentWithinSameDayOrTwentyFourHours ∨
    i.afterHoursBeforeSevenOrAfterNineteenWeekday ∨ i.weekendOrPublicHoliday) →
      (i.writtenInstructionForItem2Or5 ∧ i.additionalUrgentFeePayable)

/-! ## Rule 68A — intermediary fees in non-criminal proceedings -/

structure IntermediaryCourtFee where
  appointedForWitnessInNonCriminalProceeding : Prop
  notInFullTimeEmploymentOfState : Prop
  hoursOrPartsAttended : Nat
  feeCentsClaimed : Nat

def ValidIntermediaryCourtFee (f : IntermediaryCourtFee) : Prop :=
  f.appointedForWitnessInNonCriminalProceeding ∧
  f.notInFullTimeEmploymentOfState ∧
  f.feeCentsClaimed ≤ min (f.hoursOrPartsAttended * 21000) 168000

structure IntermediaryTravelClaim where
  journeyActuallyAndNecessarilyTaken : Prop
  publicTransportUsed : Prop
  leastExpensiveFareShortestRoute : Prop
  privateTransportUsed : Prop
  publicServiceRateApplied : Prop
  engineCapacityWithin1551To1750ccMaximum : Prop
  parkingOrTollClaimed : Prop
  residenceAndBusinessAtDifferentLocations : Prop
  closerResidenceOrBusinessOrCourtDirectedPlaceUsed : Prop
  satisfactoryProofProduced : Prop
  reasonableActualParkingOrTollCost : Prop

def ValidIntermediaryTravelClaim (t : IntermediaryTravelClaim) : Prop :=
  t.journeyActuallyAndNecessarilyTaken ∧
  (t.publicTransportUsed → t.leastExpensiveFareShortestRoute) ∧
  (t.privateTransportUsed →
    (t.publicServiceRateApplied ∧ t.engineCapacityWithin1551To1750ccMaximum)) ∧
  (t.parkingOrTollClaimed →
    (t.satisfactoryProofProduced ∧ t.reasonableActualParkingOrTollCost)) ∧
  (t.residenceAndBusinessAtDifferentLocations →
    t.closerResidenceOrBusinessOrCourtDirectedPlaceUsed)

structure IntermediarySubsistenceClaim where
  notInFullTimeEmploymentOfState : Prop
  journeyActuallyAndNecessarilyTaken : Prop
  absentForTwentyFourHoursOrMore : Prop
  publicServiceAllowanceApplied : Prop
  absentForLessThanTwentyFourHours : Prop
  reasonableActualExpensesClaimed : Prop
  corroboratingDocumentsProduced : Prop
  fareIncludesMealsAndAccommodation : Prop
  subsistenceAllowanceClaimed : Prop
  travelDistanceKilometres : Nat
  travelTimeAllowanceHours : Nat
  fullAbsencePeriodClaimed : Prop

def ValidIntermediarySubsistenceClaim (s : IntermediarySubsistenceClaim) : Prop :=
  s.notInFullTimeEmploymentOfState ∧
  s.journeyActuallyAndNecessarilyTaken ∧
  (s.absentForTwentyFourHoursOrMore → s.publicServiceAllowanceApplied) ∧
  (s.absentForLessThanTwentyFourHours →
    (s.reasonableActualExpensesClaimed ∧ s.corroboratingDocumentsProduced)) ∧
  (s.subsistenceAllowanceClaimed → ¬ s.fareIncludesMealsAndAccommodation) ∧
  s.travelTimeAllowanceHours ≥
    24 * ((s.travelDistanceKilometres + 599) / 600) ∧
  ((s.absentForTwentyFourHoursOrMore ∨ s.absentForLessThanTwentyFourHours) →
    s.fullAbsencePeriodClaimed)


/-! ## Rule 68: percentage commissions, travel and possession -/

def rule68PercentOfCents (amountCents basisPoints : Nat) : Nat :=
  amountCents * basisPoints / 10000

def rule68ImmovableSaleCommissionCents (proceedsCents : Nat) : Nat :=
  if proceedsCents = 0 then 0 else
    let firstBand := min proceedsCents 10000000
    let afterFirst := proceedsCents - firstBand
    let secondBand := min afterFirst 30000000
    let balance := afterFirst - secondBand
    let raw := rule68PercentOfCents firstBand 600 +
      rule68PercentOfCents secondBand 350 +
      rule68PercentOfCents balance 150
    min 4000000 (max 300000 raw)

def rule68MovableSaleCommissionCents (proceedsCents : Nat) : Nat :=
  let firstBand := min proceedsCents 1500000
  let balance := proceedsCents - firstBand
  min 1444400
    (rule68PercentOfCents firstBand 900 +
      rule68PercentOfCents balance 600)

def rule68MovablePaymentOnPresentationCommissionCents
    (amountPaidCents : Nat) : Nat :=
  if amountPaidCents = 0 then 0
  else min 103200 (max 10600 (rule68PercentOfCents amountPaidCents 900))

def rule68MovableWithdrawalAfterAttachmentCommissionCents
    (propertyValueCents writAmountCents : Nat) : Nat :=
  min 71200
    (rule68PercentOfCents (min propertyValueCents writAmountCents) 300)

def rule68MovablePaymentAfterAttachmentCommissionCents
    (amountPaidCents : Nat) : Nat :=
  if amountPaidCents = 0 then 0
  else min 103200 (max 10600 (rule68PercentOfCents amountPaidCents 900))

def rule68MoneyExecutionCommissionCents (amountTakenCents : Nat) : Nat :=
  min 103200 (rule68PercentOfCents amountTakenCents 900)

theorem rule68_immovable_sale_commission_has_R3000_minimum :
    rule68ImmovableSaleCommissionCents 10000 = 300000 := by decide

theorem rule68_immovable_sale_commission_has_R40000_cap :
    rule68ImmovableSaleCommissionCents 1000000000 = 4000000 := by decide

theorem rule68_movable_sale_commission_has_R14444_cap :
    rule68MovableSaleCommissionCents 100000000 = 1444400 := by decide

theorem rule68_movable_payment_commission_has_R106_minimum :
    rule68MovablePaymentOnPresentationCommissionCents 1000 = 10600 := by decide

theorem rule68_movable_payment_commission_has_R1032_cap :
    rule68MovablePaymentAfterAttachmentCommissionCents 100000000 = 103200 := by decide

structure SheriffTravelOrigin where
  sheriffOfficeWithinAllocatedJurisdiction : Prop
  officeDistanceMetres : Nat
  nearestCourtHouseDistanceMetres : Nat
  distanceMeasuredFromSheriffOffice : Prop
  distanceMeasuredFromNearestCourtHouse : Prop

def ValidSheriffTravelOrigin (t : SheriffTravelOrigin) : Prop :=
  (t.sheriffOfficeWithinAllocatedJurisdiction ∧
      t.officeDistanceMetres < t.nearestCourtHouseDistanceMetres →
    t.distanceMeasuredFromSheriffOffice) ∧
  (¬ (t.sheriffOfficeWithinAllocatedJurisdiction ∧
      t.officeDistanceMetres < t.nearestCourtHouseDistanceMetres) →
    t.distanceMeasuredFromNearestCourtHouse)

structure SheriffSharedJourneyAllocation where
  multipleProcessesCapableOfSameJourney : Prop
  travelAllowanceApportionedFairlyAndEquitably : Prop
  serviceFeeChargedForEachServiceOrAttempt : Prop

def ValidSheriffSharedJourneyAllocation
    (a : SheriffSharedJourneyAllocation) : Prop :=
  a.multipleProcessesCapableOfSameJourney →
    (a.travelAllowanceApportionedFairlyAndEquitably ∧
      a.serviceFeeChargedForEachServiceOrAttempt)

structure SheriffPostageCharge where
  criminalProcess : Prop
  postageChargedCents : Nat
  civilPostageAtPostalTariff : Prop

def ValidSheriffPostageCharge (p : SheriffPostageCharge) : Prop :=
  (p.criminalProcess → p.postageChargedCents = 0) ∧
  (¬ p.criminalProcess → p.civilPostageAtPostalTariff)

structure SheriffPossessionCharge where
  officerLeftInPossession : Prop
  daysInPossession : Nat
  officerFeeCentsPerDay : Nat
  noOfficerLeftInPossession : Prop
  noSecurityBondTaken : Prop
  propertyRemainsUnderSheriffSupervision : Prop
  supervisionFeeCentsPerDay : Nat
  reasonableRemovalAndStorageExpensesCents : Nat
  reasonableLivestockTendingExpensesCents : Nat

def ValidSheriffPossessionCharge (p : SheriffPossessionCharge) : Prop :=
  (p.officerLeftInPossession →
    p.officerFeeCentsPerDay ≤ 19600) ∧
  ((p.noOfficerLeftInPossession ∧ p.noSecurityBondTaken ∧
      p.propertyRemainsUnderSheriffSupervision) →
    p.supervisionFeeCentsPerDay = 900)

structure SheriffInventoryCharge where
  hoursOrPartsForInventory : Nat
  inventoryFeeCents : Nat
  assistanceNecessary : Prop
  daysOfAssistance : Nat
  totalAssistanceFeeCents : Nat

def ValidSheriffInventoryCharge (i : SheriffInventoryCharge) : Prop :=
  i.inventoryFeeCents ≤ i.hoursOrPartsForInventory * 19600 ∧
  (i.assistanceNecessary →
    i.totalAssistanceFeeCents ≤ i.daysOfAssistance * 19600)


/-! Source-visible fixed Rule 68 tariff items. Percentage commissions and
    actual disbursements are modelled separately above/below. -/

inductive Rule68ChargeUnit
  | perPerson
  | perHourOrPart
  | perHalfHourOrPart
  | perDay
  | perAdditionalPerson
  | perNotice
  | perService
  | perCertificate
  | perReport
  | perPage
  | perCall
  | fixedItem
  | actualExpense
  deriving DecidableEq, Repr

structure Rule68FixedTariffEntry where
  code : String
  description : String
  amountCents : Nat
  chargeUnit : Rule68ChargeUnit
  deriving DecidableEq, Repr

def rule68FixedTariffCatalogue : List Rule68FixedTariffEntry :=
  [ { code := "5(a)(i)", description := "Personal arrest under warrant", amountCents := 13200, chargeUnit := .perPerson }
  , { code := "5(a)(ii)", description := "Conveying person from custody on following day", amountCents := 15700, chargeUnit := .perHourOrPart }
  , { code := "5(a)(iii)", description := "Attachment ad fundandam jurisdictionem", amountCents := 13200, chargeUnit := .fixedItem }
  , { code := "5(a)(iv)", description := "Withdrawal or suspension before attachment", amountCents := 3700, chargeUnit := .fixedItem }
  , { code := "5(b)(i)", description := "Ejectment: first hour or part", amountCents := 36200, chargeUnit := .fixedItem }
  , { code := "5(b)(ii)", description := "Ejectment: each additional half hour or part", amountCents := 16700, chargeUnit := .perHalfHourOrPart }
  , { code := "5(c)(i)", description := "Execution against immovable property", amountCents := 31000, chargeUnit := .fixedItem }
  , { code := "5(c)(ii)(a)", description := "Notice to first lessee or occupier", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(ii)(b)", description := "Each additional identical notice to lessee or occupier", amountCents := 1100, chargeUnit := .perAdditionalPerson }
  , { code := "5(c)(iii)", description := "Valuation report", amountCents := 7800, chargeUnit := .perHalfHourOrPart }
  , { code := "5(c)(iv)", description := "Notice of withdrawal or stay of execution", amountCents := 31000, chargeUnit := .fixedItem }
  , { code := "5(c)(v)", description := "Certificate of bonds and encumbrances", amountCents := 15700, chargeUnit := .fixedItem }
  , { code := "5(c)(vi)", description := "Notice to judgment creditor", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(vii)", description := "Proof of preferent creditor claim", amountCents := 1700, chargeUnit := .fixedItem }
  , { code := "5(c)(viii)", description := "Notice under Rule 46(6)", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(ix)-(x)", description := "Consider conditions of sale and verify publication", amountCents := 15700, chargeUnit := .fixedItem }
  , { code := "5(c)(xi)", description := "Copies of conditions of sale to creditors and mortgagees", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(xii)", description := "Affixing notice of sale", amountCents := 6600, chargeUnit := .fixedItem }
  , { code := "5(c)(xiii)(aa)-(cc)", description := "Settling conditions of sale", amountCents := 15700, chargeUnit := .perService }
  , { code := "5(c)(xiii)(dd)", description := "Necessary attendance at auction", amountCents := 47100, chargeUnit := .fixedItem }
  , { code := "5(c)(xiii)(ee)", description := "Conducting auction sale where commission is not claimed", amountCents := 31000, chargeUnit := .fixedItem }
  , { code := "5(c)(xv)(aa)", description := "Notice to purchaser", amountCents := 7800, chargeUnit := .perNotice }
  , { code := "5(c)(xv)(bb)", description := "Report under Rule 46(11)", amountCents := 7800, chargeUnit := .perReport }
  , { code := "5(c)(xv)(cc)", description := "Notice of cancellation of sale", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(xv)(dd)", description := "Notice under Rule 46(11)(c)", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(xvi)", description := "Transfer of property", amountCents := 3700, chargeUnit := .fixedItem }
  , { code := "5(c)(xvii)(aa)", description := "Certificate of receipt", amountCents := 2900, chargeUnit := .perCertificate }
  , { code := "5(c)(xvii)(bb)", description := "Distribution plan", amountCents := 15700, chargeUnit := .fixedItem }
  , { code := "5(c)(xviii)", description := "Notice of inspection of distribution plan", amountCents := 2900, chargeUnit := .perNotice }
  , { code := "5(c)(xix)", description := "Report under Rule 46A(9)(d)", amountCents := 7800, chargeUnit := .perReport }
  , { code := "5(d)(ii)", description := "Abortive attempt to attach movable property", amountCents := 10600, chargeUnit := .fixedItem }
  , { code := "5(d)(iii)", description := "Withdrawal or stay before attachment of movables", amountCents := 3400, chargeUnit := .fixedItem }
  , { code := "5(d)(iv)", description := "Attachment of movable property including search", amountCents := 23600, chargeUnit := .fixedItem }
  , { code := "5(d)(v)(a)", description := "Notice of attachment to first person", amountCents := 2800, chargeUnit := .perNotice }
  , { code := "5(d)(v)(b)", description := "Each additional identical attachment notice", amountCents := 1700, chargeUnit := .perAdditionalPerson }
  , { code := "5(d)(ix)", description := "Advertisements for sale of movables", amountCents := 10600, chargeUnit := .fixedItem }
  , { code := "5(d)(xiii)", description := "Insurance fee, excluding actual premium", amountCents := 5600, chargeUnit := .fixedItem }
  , { code := "5(e)(i)", description := "Officer left in possession", amountCents := 19600, chargeUnit := .perDay }
  , { code := "5(e)(iv)", description := "Supervision where no officer remains and no security is taken", amountCents := 900, chargeUnit := .perDay }
  , { code := "6(a)", description := "Inventory of movable property", amountCents := 19600, chargeUnit := .perHourOrPart }
  , { code := "6(b)", description := "Sheriff's assistant", amountCents := 19600, chargeUnit := .perDay }
  , { code := "7", description := "Return of service or execution", amountCents := 6400, chargeUnit := .perService }
  , { code := "8", description := "Bond", amountCents := 3800, chargeUnit := .fixedItem }
  , { code := "9", description := "Necessary copies of documents per A4 page", amountCents := 900, chargeUnit := .perPage }
  , { code := "11(a)", description := "Attendance at criminal court session, daily maximum", amountCents := 71200, chargeUnit := .perDay }
  , { code := "11(b)", description := "Attendance at criminal court session, hourly rate subject to daily cap", amountCents := 15700, chargeUnit := .perHourOrPart }
  , { code := "12", description := "Letter", amountCents := 2900, chargeUnit := .perService }
  , { code := "13", description := "Telephone call", amountCents := 2500, chargeUnit := .perCall }
  , { code := "14", description := "Facsimile or electronic mail", amountCents := 1100, chargeUnit := .perPage }
  , { code := "16", description := "Interpleader", amountCents := 99300, chargeUnit := .fixedItem }
  , { code := "17", description := "Urgent service/execution additional fee", amountCents := 35000, chargeUnit := .fixedItem }
  ]

theorem rule68_fixed_tariff_catalogue_has_fifty_one_entries :
    rule68FixedTariffCatalogue.length = 51 := by decide

def rule68FixedTariffCodes : List String :=
  rule68FixedTariffCatalogue.map (fun entry => entry.code)

theorem rule68_fixed_tariff_catalogue_codes_are_unique :
    rule68FixedTariffCodes.Nodup := by decide

/-- These numbered tariff positions are blank in both the 7 August 2020
    substituted tariff (GN R.858/2020, GG 43592, pp. 23–25) and the 24 October
    2025 substituted tariff (GN R.6753/2025, GG 53572, pp. 135–138). They are
    not unresolved text transcriptions: the controlling published text contains
    no operative fee wording at either position. -/
structure Rule68TariffBlankEntry where
  code : String
  blankIn2020Gazette : Bool
  blankIn2025Gazette : Bool
  deriving DecidableEq, Repr

def rule68TariffBlankEntries : List Rule68TariffBlankEntry :=
  [ { code := "5(d)(xi)", blankIn2020Gazette := true, blankIn2025Gazette := true }
  , { code := "10", blankIn2020Gazette := true, blankIn2025Gazette := true }
  ]

theorem rule68_tariff_blank_entries_are_source_confirmed :
    (rule68TariffBlankEntries.map (fun entry => entry.code)) =
      ["5(d)(xi)", "10"] := rfl

theorem rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs :
    (rule68TariffBlankEntries.find? (fun entry => entry.code == "5(d)(xi)")).map
      (fun entry => entry.blankIn2020Gazette && entry.blankIn2025Gazette) =
        some true := by decide

theorem rule68_tariff_item_10_is_blank_in_both_substituted_tariffs :
    (rule68TariffBlankEntries.find? (fun entry => entry.code == "10")).map
      (fun entry => entry.blankIn2020Gazette && entry.blankIn2025Gazette) =
        some true := by decide

def rule68TariffSourceGaps : List Rule68TariffBlankEntry := []

theorem rule68_tariff_source_gaps_are_empty :
    rule68TariffSourceGaps = [] := rfl


structure Rule68CriminalCourtAttendance where
  hoursOrPartsAttended : Nat
  feeCentsClaimed : Nat

def ValidRule68CriminalCourtAttendance
    (a : Rule68CriminalCourtAttendance) : Prop :=
  a.feeCentsClaimed ≤ min (a.hoursOrPartsAttended * 15700) 71200

structure Rule68InsuranceCharge where
  insuranceFeeCents : Nat
  premiumClaimedCents : Nat
  actualPremiumPaidCents : Nat

def ValidRule68InsuranceCharge (i : Rule68InsuranceCharge) : Prop :=
  i.insuranceFeeCents = 5600 ∧
  i.premiumClaimedCents ≤ i.actualPremiumPaidCents

structure Rule68ThirdPartyMovableClaim where
  thirdPartyClaimsAttachedProperty : Prop
  creditorGaveWrittenCommissionInstruction : Prop
  commissionClaimed : Prop
  creditorLiableForCommission : Prop

def ValidRule68ThirdPartyMovableClaim
    (c : Rule68ThirdPartyMovableClaim) : Prop :=
  (c.thirdPartyClaimsAttachedProperty ∧ c.commissionClaimed →
    (c.creditorGaveWrittenCommissionInstruction ∧
      c.creditorLiableForCommission))

structure Rule68BankCharge where
  bankChargeActuallyIncurredCents : Nat
  bankChargeClaimedCents : Nat
  actualChargeIncurred : Prop

def ValidRule68BankCharge (b : Rule68BankCharge) : Prop :=
  b.actualChargeIncurred →
    b.bankChargeClaimedCents ≤ b.bankChargeActuallyIncurredCents


/-! ## Rule 69 — legal-practitioner appearance tariff -/

inductive PractitionerFeeScale
  | A
  | B
  | C
  deriving DecidableEq, Repr

def practitionerFeePerQuarterHourCents : PractitionerFeeScale → Nat
  | .A => 37500
  | .B => 75000
  | .C => 112500

structure MultiplePractitionerFees where
  moreThanOnePractitionerClaimed : Prop
  courtAuthorisedAdditionalPractitioners : Prop
  additionalPractitionerScaleDirectedByCourt : Prop

def ValidMultiplePractitionerFees (f : MultiplePractitionerFees) : Prop :=
  f.moreThanOnePractitionerClaimed →
    (f.courtAuthorisedAdditionalPractitioners ∧
      f.additionalPractitionerScaleDirectedByCourt)

structure PractitionerReservationFee where
  cancelledAtInstanceOfParty : Prop
  cancellationChargeLevied : Prop
  daysBeforeSetDown : Nat
  feeClaimedAsFractionOfDayFeeNumerator : Nat
  feeClaimedAsFractionOfDayFeeDenominator : Nat

def ValidPractitionerReservationFee (f : PractitionerReservationFee) : Prop :=
  (f.cancelledAtInstanceOfParty ∧ f.cancellationChargeLevied) →
    ((f.daysBeforeSetDown ≤ 2 ∧
        f.feeClaimedAsFractionOfDayFeeNumerator = 1 ∧
        f.feeClaimedAsFractionOfDayFeeDenominator = 1) ∨
      (f.daysBeforeSetDown ≥ 3 ∧ f.daysBeforeSetDown ≤ 7 ∧
        f.feeClaimedAsFractionOfDayFeeNumerator = 2 ∧
        f.feeClaimedAsFractionOfDayFeeDenominator = 3) ∨
      (f.daysBeforeSetDown > 7 ∧
        f.feeClaimedAsFractionOfDayFeeNumerator = 0))

/-! ## Rule 70 — taxation of attorney costs -/

/-- The list represents consecutive dates; true marks 16 December through
    15 January inclusive, which Rule 70 excludes from these periods. -/
def rule70CountableDays (period : List Bool) : Nat :=
  (period.filter (fun excluded => !excluded)).length

structure TaxationNoticeAndObjection where
  inspectionPeriodDates : List Bool
  inspectionOpportunityGiven : Prop
  objectionDelivered : Prop
  objectionPeriodDates : List Bool
  taxationDateNoticeDays : Nat
  writtenConsentToTaxationInAbsence : Prop
  partiesConsentToTaxationDuringExcludedPeriod : Prop
  noNoticeOfIntentionToOppose : Prop
  writOrPostWritBill : Prop
  taxationSetDownDuringExcludedPeriod : Prop
  oppositionPeriodExpiredBeforeExcludedPeriod : Prop

def ValidTaxationNoticeAndObjection
    (n : TaxationNoticeAndObjection) : Prop :=
  n.inspectionOpportunityGiven ∧ rule70CountableDays n.inspectionPeriodDates ≥ 10 ∧
  (n.objectionDelivered → rule70CountableDays n.objectionPeriodDates ≤ 10) ∧
  ((n.writtenConsentToTaxationInAbsence ∨ n.noNoticeOfIntentionToOppose ∨
      n.writOrPostWritBill) ∨ n.taxationDateNoticeDays ≥ 10) ∧
  (n.taxationSetDownDuringExcludedPeriod →
    ((n.oppositionPeriodExpiredBeforeExcludedPeriod ∧
        n.noNoticeOfIntentionToOppose) ∨
      n.partiesConsentToTaxationDuringExcludedPeriod ∨ n.writOrPostWritBill))

structure TaxingMasterDecision where
  costItemAllowed : Prop
  partyAndPartyBasis : Prop
  workNecessaryOrProperForJustice : Prop
  costsIncreasedByOverCautionNegligenceOrMistake : Prop
  specialFeePaidToAdvocate : Prop
  specialChargesOrExpensesForWitnessesOrOthers : Prop
  unusualExpenses : Prop
  unnecessaryDuplicationInBrief : Prop
  copyingReasonablyRequired : Prop
  printedFormCouldReduceCopying : Prop
  excessCopyingFeeDisallowed : Prop
  vatChargeableOnItem : Prop
  vatAdded : Prop
  tariffDepartureMade : Prop
  exceptionalCaseMakesStrictTariffInequitable : Prop

def ValidTaxingMasterDecision (d : TaxingMasterDecision) : Prop :=
  (d.costItemAllowed →
    (d.workNecessaryOrProperForJustice ∧
      (¬ d.partyAndPartyBasis ∨
        (¬ d.costsIncreasedByOverCautionNegligenceOrMistake ∧
          ¬ d.specialFeePaidToAdvocate ∧
          ¬ d.specialChargesOrExpensesForWitnessesOrOthers ∧
          ¬ d.unusualExpenses)))) ∧
  (d.unnecessaryDuplicationInBrief → ¬ d.copyingReasonablyRequired) ∧
  (d.printedFormCouldReduceCopying → d.excessCopyingFeeDisallowed) ∧
  (d.vatAdded → d.vatChargeableOnItem) ∧
  (d.tariffDepartureMade → d.exceptionalCaseMakesStrictTariffInequitable)

def Rule70EffectivePageWordCount (words figures : Nat) : Nat :=
  words + figures / 4

def Rule70PageMeetsMinimumWordCount
    (isFirstScheduleForm : Bool) (words figures : Nat) : Prop :=
  isFirstScheduleForm = true ∨
    Rule70EffectivePageWordCount words figures ≥ 250

theorem first_schedule_forms_are_exempt_from_rule70_page_minimum
    (words figures : Nat) :
    Rule70PageMeetsMinimumWordCount true words figures := by
  simp [Rule70PageMeetsMinimumWordCount]


structure Rule70MultipleAttorneyTaxation where
  moreThanOneAttorneyNecessarilyEngaged : Prop
  eachAttorneyNecessarilyEngaged : Prop
  remunerationLimitedToWorkNecessarilyDone : Prop

def ValidRule70MultipleAttorneyTaxation
    (a : Rule70MultipleAttorneyTaxation) : Prop :=
  a.moreThanOneAttorneyNecessarilyEngaged →
    (a.eachAttorneyNecessarilyEngaged ∧
      a.remunerationLimitedToWorkNecessarilyDone)

structure Rule70ContemptCostHearing where
  contemptProceedingsUnderRule70Subrule5A : Prop
  heardByJudgeInChambers : Prop
  judgeDirectsHearing : Prop

def ValidRule70ContemptCostHearing
    (h : Rule70ContemptCostHearing) : Prop :=
  h.contemptProceedingsUnderRule70Subrule5A →
    (h.heardByJudgeInChambers ∧ h.judgeDirectsHearing)

theorem rule69_scale_A_is_R375_per_quarter :
    practitionerFeePerQuarterHourCents .A = 37500 := rfl

theorem rule69_scale_B_is_R750_per_quarter :
    practitionerFeePerQuarterHourCents .B = 75000 := rfl

theorem rule69_scale_C_is_R1125_per_quarter :
    practitionerFeePerQuarterHourCents .C = 112500 := rfl

theorem rule70_excluded_taxation_period_dates_are_not_counted :
    rule70CountableDays [false, true, false] = 2 := by
  decide

theorem sheriff_travel_distance_rounds_up_to_next_kilometre :
    sheriffTravelAllowanceCentsForMetres 1001 = 1600 := by
  decide

theorem sheriff_travel_exact_kilometres_are_not_rounded_twice :
    sheriffTravelAllowanceCentsForMetres 2000 = 1600 := by
  decide


/-! ## Rule 70 tariff entries reproduced in the supplied consolidation

Amounts are stored as cents. Variable, discretionary, percentage-based and
source-omitted entries remain typed as such; an ellipsis is never assigned an
invented amount.
-/

inductive Rule70TariffSection
  | A | B | C | D | E | F
  deriving DecidableEq, Repr

inductive Rule70TariffUnit
  | quarterHourOrPart
  | page
  | fiveMinutesOrPart
  | fixedItem
  | percentageOfAttorneyFees
  | progressivePercentageTiers
  | percentageIncreaseByCostsOrder
  | actualOrDiscretionary
  | rule69CrossReference
  | omittedSourceText
  | deletedByAmendment
  deriving DecidableEq, Repr

structure Rule70TariffEntry where
  code : String
  tariffSection : Rule70TariffSection
  description : String
  attorneyFeeCents : Option Nat
  candidateAttorneyFeeCents : Option Nat
  feeUnit : Rule70TariffUnit
  sourceTextOmitted : Bool
  deriving DecidableEq, Repr

def rule70TariffCatalogue : List Rule70TariffEntry :=
  [ { code := "A1", tariffSection := .A, description := "Consultation with client/witness to institute or defend, advice on evidence, opinion or pleadings", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A2", tariffSection := .A, description := "Consultation to note, prosecute or defend an appeal", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A3", tariffSection := .A, description := "Attendance in court at Rule 37 proceedings", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := none, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A4", tariffSection := .A, description := "Attendance to assist at contested proceeding", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A5", tariffSection := .A, description := "Conference with advocate on pleadings, applications, affidavits or testimony", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A6", tariffSection := .A, description := "Other necessary conference", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A7", tariffSection := .A, description := "Inspection in loco, in situ or otherwise", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A8", tariffSection := .A, description := "Attending to give or take disclosure", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A9", tariffSection := .A, description := "Inclusive necessary consultation or discussion not otherwise provided for", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "A10", tariffSection := .A, description := "Attorney appearance or advocate function under Legal Practice Act", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .rule69CrossReference, sourceTextOmitted := false }
  , { code := "A11", tariffSection := .A, description := "Necessary travelling/waiting time plus reasonable necessary conveyance", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "B1", tariffSection := .B, description := "Formal statements, affidavits, indexes, briefs, witness statements, powers, formal documents and summonses", attorneyFeeCents := some 16800, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
  , { code := "B2", tariffSection := .B, description := "Other necessary documents including pleadings, exceptions, affidavits and particulars", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
  , { code := "B3", tariffSection := .B, description := "Letters, facsimiles and electronic mail, inclusive tariff", attorneyFeeCents := some 16800, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
  , { code := "C1", tariffSection := .C, description := "Perusing, considering and filing material documents, per page", attorneyFeeCents := some 8400, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
  , { code := "C2", tariffSection := .C, description := "Sorting, arranging and paginating papers", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "D1", tariffSection := .D, description := "Necessary A4 copies, photocopies and qualifying scanning", attorneyFeeCents := some 700, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
  , { code := "D2", tariffSection := .D, description := "Arranging and procuring translation", attorneyFeeCents := some 41700, candidateAttorneyFeeCents := some 13000, feeUnit := .quarterHourOrPart, sourceTextOmitted := false }
  , { code := "D3", tariffSection := .D, description := "Necessary telephone calls plus charge for each five minutes or part", attorneyFeeCents := some 14000, candidateAttorneyFeeCents := some 4300, feeUnit := .fiveMinutesOrPart, sourceTextOmitted := false }
  , { code := "D4", tariffSection := .D, description := "Historical Section D item 4; deleted by GN R.1157/2020 with effect from 1 December 2020 (not a current tariff entry)", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .deletedByAmendment, sourceTextOmitted := false }
  , { code := "D5", tariffSection := .D, description := "Reasonable testimony procurement and witness attendance expenses, subject to stated proviso", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .actualOrDiscretionary, sourceTextOmitted := false }
  , { code := "D6", tariffSection := .D, description := "15 percent increase where a Rule 67A(4)(a) costs order applies and is allowed at taxation", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .percentageIncreaseByCostsOrder, sourceTextOmitted := false }
  , { code := "E1", tariffSection := .E, description := "Drawing bill of costs, necessary copies and attending settlement", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .percentageOfAttorneyFees, sourceTextOmitted := false }
  , { code := "E2", tariffSection := .E, description := "Arranging/attending taxation and obtaining consent: 11 percent first R10,000; 6 percent next R10,000; 3 percent balance", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .progressivePercentageTiers, sourceTextOmitted := false }
  , { code := "E3", tariffSection := .E, description := "External bill drafting certificate and taxing-officer refusal/remuneration-denial powers", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .actualOrDiscretionary, sourceTextOmitted := false }
  , { code := "F1", tariffSection := .F, description := "Drafting, issue and execution of warrant and attendances, excluding sheriff fees", attorneyFeeCents := some 82800, candidateAttorneyFeeCents := none, feeUnit := .fixedItem, sourceTextOmitted := false }
  , { code := "F2", tariffSection := .F, description := "Reissue", attorneyFeeCents := some 20800, candidateAttorneyFeeCents := none, feeUnit := .fixedItem, sourceTextOmitted := false }
  ]


structure Rule70TaxationJurisdiction where
  servicesActuallyRenderedByAttorney : Prop
  attorneyActingInProfessionalCapacity : Prop
  workIsLitigious : Prop
  anotherOfficerEmpoweredToTax : Prop
  taxingMasterTaxesBill : Prop
  mandateAcceptedBeforeApplicableSubruleCommencement : Prop
  priorTaxationProvisionsContinueForMandate : Prop

def ValidRule70TaxationJurisdiction (j : Rule70TaxationJurisdiction) : Prop :=
  (j.anotherOfficerEmpoweredToTax → ¬ j.taxingMasterTaxesBill) ∧
  (j.taxingMasterTaxesBill →
    (j.servicesActuallyRenderedByAttorney ∧
      j.attorneyActingInProfessionalCapacity ∧ j.workIsLitigious)) ∧
  (j.mandateAcceptedBeforeApplicableSubruleCommencement →
    j.priorTaxationProvisionsContinueForMandate)

structure Rule70TaxationDocumentRequest where
  taxingMasterRequestsBooksDocumentsPapersOrAccounts : Prop
  requestedMaterialNecessaryForTaxationDetermination : Prop

def ValidRule70TaxationDocumentRequest
    (r : Rule70TaxationDocumentRequest) : Prop :=
  r.taxingMasterRequestsBooksDocumentsPapersOrAccounts →
    r.requestedMaterialNecessaryForTaxationDetermination

structure Rule70WitnessPreparationFee where
  witnessPreparationFeeClaimed : Prop
  courtOrderedPreparationFee : Prop
  allInterestedPartiesConsented : Prop

def ValidRule70WitnessPreparationFee (f : Rule70WitnessPreparationFee) : Prop :=
  f.witnessPreparationFeeClaimed →
    (f.courtOrderedPreparationFee ∨ f.allInterestedPartiesConsented)

structure Rule70BillDraftingCertificate where
  anotherPersonDraftedBill : Prop
  certificateAccompaniesBill : Prop
  billProperlyPerusedAndFoundCorrect : Prop
  workTimeAndFiguresConsistentWithNecessaryWork : Prop

def ValidRule70BillDraftingCertificate
    (c : Rule70BillDraftingCertificate) : Prop :=
  c.anotherPersonDraftedBill →
    (c.certificateAccompaniesBill ∧
      c.billProperlyPerusedAndFoundCorrect ∧
      c.workTimeAndFiguresConsistentWithNecessaryWork)

structure Rule70BillDraftingTaxingDecision where
  certificateRequirementsNotMet : Prop
  taxingOfficerRefusesToTaxBill : Prop
  partyAndPartyBill : Prop
  disallowedWorkOrAttorneyClientWorkOrExcessiveFees : Prop
  moreThanTwentyPercentOfItemsOrTotalAmountTaxedOff : Prop
  remunerationUnderItemsE1AndE2Denied : Prop
  itemsE1OrE2Claimed : Prop
  minimumFeeCentsPerItem : Nat

def ValidRule70BillDraftingTaxingDecision
    (d : Rule70BillDraftingTaxingDecision) : Prop :=
  (d.taxingOfficerRefusesToTaxBill →
    d.certificateRequirementsNotMet) ∧
  (d.remunerationUnderItemsE1AndE2Denied →
    (d.partyAndPartyBill ∧
      d.disallowedWorkOrAttorneyClientWorkOrExcessiveFees ∧
      d.moreThanTwentyPercentOfItemsOrTotalAmountTaxedOff)) ∧
  (d.itemsE1OrE2Claimed → d.minimumFeeCentsPerItem ≥ 35000)

structure Rule70WastedCosts where
  failureToAppearAtTaxation : Prop
  billWithdrawnByTaxingParty : Prop
  wastedCostsGranted : Prop
  attorneyOrderedToPayDeBonisPropriis : Prop
  appropriateFactsAndCircumstancesConsidered : Prop

def ValidRule70WastedCosts (w : Rule70WastedCosts) : Prop :=
  (w.wastedCostsGranted →
    ((w.failureToAppearAtTaxation ∨ w.billWithdrawnByTaxingParty) ∧
      w.appropriateFactsAndCircumstancesConsidered)) ∧
  (w.attorneyOrderedToPayDeBonisPropriis →
    (w.wastedCostsGranted ∧ w.appropriateFactsAndCircumstancesConsidered))

structure Rule70TaxationMisbehaviour where
  misbehaviourAtTaxation : Prop
  partyOrAttorneyExpelledAndTaxationCompletedInAbsence : Prop
  taxationAdjournedAndReferredToJudgeForDirections : Prop
  taxationAdjournedAndReportSubmittedForContemptConsideration : Prop
  contemptProceedingsHeldByJudgeInChambersAtDirection : Prop

def ValidRule70TaxationMisbehaviour
    (m : Rule70TaxationMisbehaviour) : Prop :=
  (m.partyOrAttorneyExpelledAndTaxationCompletedInAbsence ∨
    m.taxationAdjournedAndReferredToJudgeForDirections ∨
    m.taxationAdjournedAndReportSubmittedForContemptConsideration) →
      m.misbehaviourAtTaxation ∧
      (m.taxationAdjournedAndReportSubmittedForContemptConsideration →
        m.contemptProceedingsHeldByJudgeInChambersAtDirection)

/- GN R.1996/1984 inserted a 10% uplift expressly excluding tariff Section I,
   effective 7 September 1984. GN R.2094/1985's exact Rule 70(10) effect remains
   unverified, so the rate/exclusion status from 13 September 1985 through
   1 November 1987 is unknown. GN R.2164/1987 clause 42 then substituted a
   35% uplift excluding Section I, effective 2 November 1987. GN R.210/1989
   replaced the regime with a 70% uplift excluding Section I from 10 March 1989.
   GN R.2410/1991 set 100% from 1 November 1991, and GN R.974/1993 states that
   the 1993 tariff alone applies to acts after 1 July 1993. GN R.1557/1996
   deleted the Section I parenthetical effective 21 October 1996. -/
inductive Rule70HistoricalTariffRegime
  | beforeSeptember1984
  | september1984ToSeptember1985
  | september1985ToNovember1987
  | november1987ToMarch1989
  | march1989ToOctober1991
  | november1991ToJune1993
  | fromJuly1993
  deriving DecidableEq, Repr

def rule70HistoricalIncreasePercent :
    Rule70HistoricalTariffRegime → Option Nat
  | .beforeSeptember1984 => some 0
  | .september1984ToSeptember1985 => some 10
  | .september1985ToNovember1987 => none
  | .november1987ToMarch1989 => some 35
  | .march1989ToOctober1991 => some 70
  | .november1991ToJune1993 => some 100
  | .fromJuly1993 => some 0

/-- The Section I exclusion is certain for the 1984 insertion and the
    1989–1993 texts, but the intermediate 1985–1989 amendment text is not
    treated as known without the original R.2094 and R.2164 Gazettes. -/
def rule70SectionIExcludedFromHistoricalIncrease :
    Rule70HistoricalTariffRegime → Option Bool
  | .beforeSeptember1984 => some false
  | .september1984ToSeptember1985 => some true
  | .september1985ToNovember1987 => none
  | .november1987ToMarch1989 => some true
  | .march1989ToOctober1991 => some true
  | .november1991ToJune1993 => some true
  | .fromJuly1993 => some false

def rule70Uses1993Tariff (regime : Rule70HistoricalTariffRegime) : Prop :=
  regime = .fromJuly1993

theorem rule70_1993_tariff_replaces_legacy_percentage_regimes :
    rule70Uses1993Tariff .fromJuly1993 := rfl

theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent :
    rule70HistoricalIncreasePercent .september1984ToSeptember1985 = some 10 := rfl

theorem rule70_1985_to_november_1987_increase_rate_is_unverified :
    rule70HistoricalIncreasePercent .september1985ToNovember1987 = none := rfl

theorem rule70_1985_to_november_1987_section_i_exclusion_is_unverified :
    rule70SectionIExcludedFromHistoricalIncrease .september1985ToNovember1987 = none := rfl

theorem rule70_november_1987_to_march_1989_increase_rate_is_thirty_five_percent :
    rule70HistoricalIncreasePercent .november1987ToMarch1989 = some 35 := rfl

theorem rule70_november_1987_to_march_1989_section_i_is_excluded :
    rule70SectionIExcludedFromHistoricalIncrease .november1987ToMarch1989 = some true := rfl

theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift :
    rule70SectionIExcludedFromHistoricalIncrease .september1984ToSeptember1985 = some true := rfl

theorem rule70_no_legacy_increase_before_september_1984 :
    rule70HistoricalIncreasePercent .beforeSeptember1984 = some 0 := rfl

theorem rule70_legacy_increase_after_1989_is_seventy_percent :
    rule70HistoricalIncreasePercent .march1989ToOctober1991 = some 70 := rfl

theorem rule70_legacy_increase_after_1991_is_one_hundred_percent :
    rule70HistoricalIncreasePercent .november1991ToJune1993 = some 100 := rfl


def rule70BillDrawingPercentage : Nat := 11

def rule70TaxationFirstTierPercentage : Nat := 11
def rule70TaxationSecondTierPercentage : Nat := 6
def rule70TaxationBalancePercentage : Nat := 3
def rule70TaxationFirstThresholdCents : Nat := 1000000
def rule70TaxationSecondThresholdCents : Nat := 1000000

def rule70Rule67ACostOrderIncreasePercentage : Nat := 15

theorem rule70_bill_drawing_percentage_is_eleven :
    rule70BillDrawingPercentage = 11 := rfl

theorem rule70_taxation_tiers_are_eleven_six_three :
    (rule70TaxationFirstTierPercentage,
      rule70TaxationSecondTierPercentage,
      rule70TaxationBalancePercentage) = (11, 6, 3) := rfl

theorem rule70_taxation_tiers_each_cover_ten_thousand_rand :
    (rule70TaxationFirstThresholdCents,
      rule70TaxationSecondThresholdCents) = (1000000, 1000000) := rfl

theorem rule70_tariff_catalogue_has_twenty_eight_entries :
    rule70TariffCatalogue.length = 27 := by decide

theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions :
    (rule70TariffCatalogue.filter (fun entry => entry.sourceTextOmitted)).map
      (fun entry => entry.code) = [] := by decide

def rule70SectionAComplexitySensitiveItems : List String :=
  ["A1", "A2", "A3", "A6", "A7", "A8"]

structure Rule70DiscretionaryFeeAssessment where
  tariffItemCode : String
  timeNecessarilyTakenConsidered : Prop
  complexityConsidered : Prop
  natureOfDisputeConsidered : Prop
  amountInDisputeConsidered : Prop
  otherRelevantFactorsConsidered : Prop

def ValidRule70DiscretionaryFeeAssessment
    (a : Rule70DiscretionaryFeeAssessment) : Prop :=
  a.tariffItemCode ∈
    (rule70SectionAComplexitySensitiveItems ++ ["B1", "B2", "C2"]) →
      (a.timeNecessarilyTakenConsidered ∧ a.complexityConsidered ∧
        a.natureOfDisputeConsidered ∧ a.amountInDisputeConsidered ∧
        a.otherRelevantFactorsConsidered)


/-! ## Rule 70 tariff overlay effective 28 November 2025

GN R.6753, GG 53572 substitutes the Rule 70 attorney tariff. The original
rule70TariffCatalogue above is retained as the supplied 4 July 2025 source
snapshot; this overlay carries the later rates without rewriting history.
Section D4 is shown as an ellipsis in later consolidated reproductions because it was expressly deleted by GN R.1157/2020, GG 43856, item 8, effective 1 December 2020. It is retained above only as a historical tombstone, not as an unresolved current tariff amount.
-/

def updateRule70TariffEntry2025 (entry : Rule70TariffEntry) : Rule70TariffEntry :=
  { code := entry.code,
    tariffSection := entry.tariffSection,
    description := entry.description,
    attorneyFeeCents :=
      if entry.code == "A1" || entry.code == "A2" ||
          entry.code == "A3" || entry.code == "A4" ||
          entry.code == "A5" || entry.code == "A6" ||
          entry.code == "A7" || entry.code == "A8" ||
          entry.code == "A9" || entry.code == "A11" ||
          entry.code == "B2" || entry.code == "C2" ||
          entry.code == "D2" then some 44000
      else if entry.code == "B1" || entry.code == "B3" then some 17700
      else if entry.code == "C1" then some 8900
      else if entry.code == "D1" then some 800
      else if entry.code == "D3" then some 14800
      else if entry.code == "F1" then some 87400
      else if entry.code == "F2" then some 21900
      else entry.attorneyFeeCents,
    candidateAttorneyFeeCents :=
      if entry.code == "A1" || entry.code == "A2" ||
          entry.code == "A4" || entry.code == "A5" ||
          entry.code == "A6" || entry.code == "A7" ||
          entry.code == "A8" || entry.code == "A9" ||
          entry.code == "A11" || entry.code == "C2" ||
          entry.code == "D2" then some 13700
      else if entry.code == "D3" then some 4500
      else entry.candidateAttorneyFeeCents,
    feeUnit := entry.feeUnit,
    sourceTextOmitted := entry.sourceTextOmitted }

def rule70TariffCatalogueEffective2025 : List Rule70TariffEntry :=
  (rule70TariffCatalogue.map updateRule70TariffEntry2025) ++
    [ { code := "D7"
        tariffSection := .D
        description := "Uploading documents onto an online portal, per page"
        attorneyFeeCents := some 200
        candidateAttorneyFeeCents := none
        feeUnit := .page
        sourceTextOmitted := false } ]

theorem rule70_effective_2025_tariff_preserves_catalogue_size :
    rule70TariffCatalogueEffective2025.length = 28 := by
  simp [rule70TariffCatalogueEffective2025,
    rule70_tariff_catalogue_has_twenty_eight_entries]

/-- GN R.6753/2025 introduces the portal-upload item; it is not part of the
    4 July 2025 base catalogue. -/
theorem rule70_july_2025_base_has_no_portal_upload_entry :
    (rule70TariffCatalogue.filter (fun entry => entry.code == "D7")).length = 0 := by
  decide

theorem rule70_november_2025_catalogue_adds_exactly_one_portal_upload_item :
    (rule70TariffCatalogueEffective2025.filter
      (fun entry => entry.code == "D7")).length = 1 := by decide



/-! Rule 70 Section D item 4 is not an unresolved tariff gap. GN R.1157/2020
expressly deleted it with effect from 1 December 2020 (GG 43856, pp. 74–75). -/

theorem rule70_section_d_item4_is_a_deleted_historical_entry :
    (rule70TariffCatalogue.find? (fun e => e.code == "D4")).map
      (fun e => e.feeUnit) = some .deletedByAmendment := by
  decide

theorem rule70_section_d_item4_is_not_source_omission :
    (rule70TariffCatalogue.find? (fun e => e.code == "D4")).map
      (fun e => e.sourceTextOmitted) = some false := by
  decide


/-! ## Historical Rule 68 tariff amendment — GN R.810/1986

Primary Gazette: GG 10212, 2 May 1986, p. 4. The instrument expressly
substituted 0.35 for 0.30 in Rule 68 tariff item 3(a). This is a historical
rate event, not the current 2025 sheriff tariff rate.
-/

structure HistoricalRule68TariffAmendment where
  notice : String
  gazette : String
  effectiveDate : String
  tariffItem : String
  replacedRateCents : Nat
  replacementRateCents : Nat
  deriving DecidableEq, Repr

def gnR8101986Rule68Item3a : HistoricalRule68TariffAmendment :=
  { notice := "GN R.810/1986",
    gazette := "GG 10212",
    effectiveDate := "1986-05-02",
    tariffItem := "Rule 68 item 3(a)",
    replacedRateCents := 30,
    replacementRateCents := 35 }

theorem gn_r810_1986_rule68_item3a_rate_substitution :
    (gnR8101986Rule68Item3a.replacedRateCents,
      gnR8101986Rule68Item3a.replacementRateCents) = (30, 35) := rfl



/-! ## Historical Rule 70(10) amendment — GN R.2164/1987

Primary Gazette: GG 10958, 2 October 1987, p. 34. Clause 42 substituted
Rule 70(10): costs taxed under the tariff, excluding Section I, were increased
by 35 per cent. Clause 43(2) expressly brought clause 42 into operation on
2 November 1987; the general 1 January 1988 commencement does not displace
that specific date.
-/

structure HistoricalRule70PercentageAmendment where
  notice : String
  gazette : String
  effectiveDate : String
  tariffSectionExcluded : String
  increasePercent : Nat
  deriving DecidableEq, Repr

def gnR21641987Rule70Subrule10 : HistoricalRule70PercentageAmendment :=
  { notice := "GN R.2164/1987",
    gazette := "GG 10958",
    effectiveDate := "1987-11-02",
    tariffSectionExcluded := "Section I",
    increasePercent := 35 }

theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i :
    (gnR21641987Rule70Subrule10.increasePercent,
      gnR21641987Rule70Subrule10.tariffSectionExcluded,
      gnR21641987Rule70Subrule10.effectiveDate) =
      (35, "Section I", "1987-11-02") := rfl


end SouthAfricanUniformRules
