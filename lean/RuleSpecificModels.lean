import ProceduralFramework

/-!
# Source-specific procedural models

The declarations below encode selected operative requirements in substance
from the 4 July 2025 consolidation baseline and separately identified later
Gazette overlays. They are deliberately limited to the conditions represented;
they do not claim to model every exception or subrule of each Rule.
-/

namespace SouthAfricanUniformRules

/-! ## Rule 3A — admission of advocates -/

/-- Rule 3A(1): the prescribed notice and supporting material precede the
    hearing by at least six weeks. The model uses elapsed calendar days. -/
structure AdvocateAdmissionApplication where
  daysNoticeBeforeHearing : Nat
  writtenNoticeToRegistrar : Prop
  supportingDocumentsDelivered : Prop
  identityAndDisciplinaryAffidavit : Prop
  practitionerVerificationAffidavit : Prop

def ValidAdvocateAdmissionApplication
    (a : AdvocateAdmissionApplication) : Prop :=
  a.daysNoticeBeforeHearing ≥ 42 ∧
  a.writtenNoticeToRegistrar ∧
  a.supportingDocumentsDelivered ∧
  a.identityAndDisciplinaryAffidavit ∧
  a.practitionerVerificationAffidavit

theorem advocate_admission_requires_six_weeks_notice
    (a : AdvocateAdmissionApplication)
    (h : ValidAdvocateAdmissionApplication a) :
    a.daysNoticeBeforeHearing ≥ 42 := h.1

/-! ## Rule 7 — authority to act -/

structure AuthorityChallenge where
  challengeWithinTenDaysOfKnowledge : Prop
  courtLeaveGranted : Prop
  goodCauseShown : Prop
  beforeJudgment : Prop
  authorityEstablishedToCourt : Prop

def ValidAuthorityChallenge (a : AuthorityChallenge) : Prop :=
  a.challengeWithinTenDaysOfKnowledge ∨
    (a.courtLeaveGranted ∧ a.goodCauseShown ∧ a.beforeJudgment)

theorem late_authority_challenge_requires_leave_good_cause_and_prejudgment
    (a : AuthorityChallenge)
    (hlate : ¬ a.challengeWithinTenDaysOfKnowledge)
    (h : ValidAuthorityChallenge a) :
    a.courtLeaveGranted ∧ a.goodCauseShown ∧ a.beforeJudgment := by
  rcases h with hone | hlateRoute
  · exact False.elim (hlate hone)
  · exact hlateRoute


structure AuthorityChallengeEffect where
  authorityDisputed : Prop
  authorityEstablishedToCourt : Prop
  representativeContinuesActing : Prop

def ValidAuthorityChallengeEffect
    (e : AuthorityChallengeEffect) : Prop :=
  (e.authorityDisputed ∧ ¬ e.authorityEstablishedToCourt →
    ¬ e.representativeContinuesActing)

def CourtMayPostponeForAuthorityProof
    (e : AuthorityChallengeEffect) : Prop :=
  e.authorityDisputed ∧ ¬ e.authorityEstablishedToCourt

structure AppealSetDownPowerOfAttorney where
  attorneyActsForAppellantOrRespondent : Prop
  appealSetDownAtAttorneyInstance : Prop
  applicationForHearingDateFiled : Prop
  powerAuthorisingAppealFiledWithRegistrar : Prop
  registrarSetsDownAppeal : Prop

def ValidAppealSetDownPowerOfAttorney
    (p : AppealSetDownPowerOfAttorney) : Prop :=
  (p.appealSetDownAtAttorneyInstance →
    (p.attorneyActsForAppellantOrRespondent ∧
      p.applicationForHearingDateFiled ∧
      p.powerAuthorisingAppealFiledWithRegistrar)) ∧
  (p.registrarSetsDownAppeal →
    (¬ p.appealSetDownAtAttorneyInstance ∨
      p.powerAuthorisingAppealFiledWithRegistrar))

structure AppealAdvocateInstructionPower where
  attorneyInstructsAdvocateForAppeal : Prop
  clientCausedAppealToBeSetDown : Prop
  powerFiledBeforeHearing : Prop

def ValidAppealAdvocateInstructionPower
    (p : AppealAdvocateInstructionPower) : Prop :=
  (p.attorneyInstructsAdvocateForAppeal ∧
      ¬ p.clientCausedAppealToBeSetDown) →
    p.powerFiledBeforeHearing

structure PowerOfAttorneyExecution where
  filedByAttorney : Prop
  signedByPartyGivingPower : Prop
  signedOnPartyBehalf : Prop
  dulyExecutedAccordingToLaw : Prop
  proofOfAuthorityToSignProducedToRegistrar : Prop
  registrarNotesProofOnPower : Prop

def ValidPowerOfAttorneyExecution
    (p : PowerOfAttorneyExecution) : Prop :=
  (p.filedByAttorney →
    ((p.signedByPartyGivingPower ∨ p.signedOnPartyBehalf) ∧
      p.dulyExecutedAccordingToLaw)) ∧
  (p.signedOnPartyBehalf →
    (p.proofOfAuthorityToSignProducedToRegistrar ∧
      p.registrarNotesProofOnPower))

structure StateAttorneyPowerException where
  personIsStateAttorneyDeputyOrProfessionalAssistant : Prop
  instructedAttorneyInWritingOrByTelegram : Prop
  actingUnderStateAttorneyActCapacity : Prop

def ValidStateAttorneyPowerException
    (e : StateAttorneyPowerException) : Prop :=
  e.actingUnderStateAttorneyActCapacity →
    (e.personIsStateAttorneyDeputyOrProfessionalAssistant ∨
      e.instructedAttorneyInWritingOrByTelegram)


/-! ## Rule 10 — joinder -/

structure PlaintiffJoinder where
  eachPlaintiffHasEntitlement : Prop
  sameDefendantOrDefendants : Prop
  substantiallySameQuestionOfLawOrFact : Prop

def ValidPlaintiffJoinder (j : PlaintiffJoinder) : Prop :=
  j.eachPlaintiffHasEntitlement ∧
  j.sameDefendantOrDefendants ∧
  j.substantiallySameQuestionOfLawOrFact

theorem plaintiff_joinder_requires_common_substantial_question
    (j : PlaintiffJoinder) (h : ValidPlaintiffJoinder j) :
    j.substantiallySameQuestionOfLawOrFact := h.2.2

/-! ## Rule 15 — change of parties -/

inductive PartyStatusEvent
  | death
  | marriage
  | otherChangeOfStatus
  deriving DecidableEq, Repr

/-- Rule 15(1): none of these status events, standing alone, terminates the case. -/
def StatusEventAloneTerminates (_event : PartyStatusEvent) : Prop := False

theorem rule15_status_event_alone_does_not_terminate
    (event : PartyStatusEvent) :
    ¬ StatusEventAloneTerminates event := by
  simp [StatusEventAloneTerminates]


/-! ## Rules 17–18 — summons and pleadings -/

structure CombinedSummonsResponse where
  isCombinedSummons : Bool
  noticeOfIntentionToDefendDelivered : Prop
  daysAfterNotice : Nat
  pleaOrExceptionOrStrikeOutApplicationDelivered : Prop

def ValidCombinedSummonsResponse (r : CombinedSummonsResponse) : Prop :=
  r.isCombinedSummons = true →
    (r.noticeOfIntentionToDefendDelivered ∧
      r.daysAfterNotice ≤ 20 ∧
      r.pleaOrExceptionOrStrikeOutApplicationDelivered)

theorem combined_summons_response_obligation
    (r : CombinedSummonsResponse)
    (hcombined : r.isCombinedSummons = true)
    (hvalid : ValidCombinedSummonsResponse r) :
    r.pleaOrExceptionOrStrikeOutApplicationDelivered :=
  (hvalid hcombined).2.2

structure PleadingContent where
  materialFactsClearlyAndConciselyStated : Prop
  paragraphsConsecutivelyNumbered : Prop

def ValidPleadingContent (p : PleadingContent) : Prop :=
  p.materialFactsClearlyAndConciselyStated ∧
  p.paragraphsConsecutivelyNumbered

theorem valid_pleading_states_material_facts
    (p : PleadingContent) (h : ValidPleadingContent p) :
    p.materialFactsClearlyAndConciselyStated := h.1


/-! ## Rules 26–27 — bar, extension and condonation -/

structure BarNotice where
  pleadingOutstanding : Prop
  noticeDelivered : Prop
  daysAllowedAfterNotice : Nat
  pleadingDeliveredInTime : Prop
  furtherPeriodAgreed : Prop

def PartyIsBarred (n : BarNotice) : Prop :=
  n.pleadingOutstanding ∧ n.noticeDelivered ∧
  n.daysAllowedAfterNotice = 5 ∧
  ¬ n.pleadingDeliveredInTime ∧ ¬ n.furtherPeriodAgreed

theorem five_day_bar_notice_requires_default
    (n : BarNotice) (h : PartyIsBarred n) :
    ¬ n.pleadingDeliveredInTime := h.2.2.2.1

structure ExtensionOrCondonation where
  applicationOnNotice : Prop
  goodCauseShown : Prop
  courtGrantsRelief : Prop

def ValidExtensionOrCondonation (e : ExtensionOrCondonation) : Prop :=
  e.applicationOnNotice ∧ e.goodCauseShown ∧ e.courtGrantsRelief

theorem rule27_relief_requires_good_cause
    (e : ExtensionOrCondonation) (h : ValidExtensionOrCondonation e) :
    e.goodCauseShown := h.2.1

/-! ## Rules 30 and 30A — irregularity and non-compliance -/

structure IrregularStepChallenge where
  applicantHasTakenFurtherStepWithKnowledge : Bool
  noticeWithinTenDaysOfKnowledge : Prop
  opponentGivenTenDaysToRemoveCause : Prop
  applicationWithinFifteenDaysAfterRemedyPeriod : Prop

def ValidIrregularStepChallenge (c : IrregularStepChallenge) : Prop :=
  c.applicantHasTakenFurtherStepWithKnowledge = false ∧
  c.noticeWithinTenDaysOfKnowledge ∧
  c.opponentGivenTenDaysToRemoveCause ∧
  c.applicationWithinFifteenDaysAfterRemedyPeriod

theorem irregular_step_challenge_requires_no_knowing_further_step
    (c : IrregularStepChallenge) (h : ValidIrregularStepChallenge c) :
    c.applicantHasTakenFurtherStepWithKnowledge = false := h.1

structure NonComplianceNotice where
  failureToComply : Prop
  noticeDelivered : Prop
  daysBeforeApplication : Nat

def ValidNonComplianceNotice (n : NonComplianceNotice) : Prop :=
  n.failureToComply ∧ n.noticeDelivered ∧ n.daysBeforeApplication ≥ 10

theorem rule30A_requires_ten_day_notice
    (n : NonComplianceNotice) (h : ValidNonComplianceNotice n) :
    n.daysBeforeApplication ≥ 10 := h.2.2

/-! ## Rule 35 — discovery -/

structure DiscoveryDemand where
  actionProceeding : Prop
  writtenNotice : Prop
  afterCloseOfPleadingsOrLeave : Prop
  daysToDiscovery : Nat
  discoveryOnOath : Prop

def ValidDiscoveryDemand (d : DiscoveryDemand) : Prop :=
  d.actionProceeding ∧ d.writtenNotice ∧
  d.afterCloseOfPleadingsOrLeave ∧ d.daysToDiscovery ≤ 20 ∧
  d.discoveryOnOath

theorem discovery_demand_has_twenty_day_response_period
    (d : DiscoveryDemand) (h : ValidDiscoveryDemand d) :
    d.daysToDiscovery ≤ 20 := h.2.2.2.1


structure Rule35DiscoveryAffidavit where
  deliveredWithinTwentyDaysOrCourtOrderedTime : Prop
  substantiallyInForm11 : Prop
  inPossessionOrAgentDocumentsSeparatelyScheduled : Prop
  documentsObjectedToSeparatelyScheduled : Prop
  formerPossessionDocumentsSeparatelyScheduled : Prop
  bundleDocumentsInitialledAndConsecutivelyNumbered : Prop
  bundleDescriptionSpecifiesNature : Prop
  witnessStatementsOmitted : Prop
  attorneyClientAndAttorneyAdvocateCommunicationsOmitted : Prop
  pleadingsAffidavitsAndNoticesInActionOmitted : Prop

def ValidRule35DiscoveryAffidavit (a : Rule35DiscoveryAffidavit) : Prop :=
  a.deliveredWithinTwentyDaysOrCourtOrderedTime ∧
  a.substantiallyInForm11 ∧
  a.inPossessionOrAgentDocumentsSeparatelyScheduled ∧
  a.documentsObjectedToSeparatelyScheduled ∧
  a.formerPossessionDocumentsSeparatelyScheduled ∧
  (a.bundleDocumentsInitialledAndConsecutivelyNumbered →
    a.bundleDescriptionSpecifiesNature) ∧
  a.witnessStatementsOmitted ∧
  a.attorneyClientAndAttorneyAdvocateCommunicationsOmitted ∧
  a.pleadingsAffidavitsAndNoticesInActionOmitted

structure Rule35FurtherDiscoveryNotice where
  believesAdditionalRelevantDocumentsExist : Prop
  noticeDelivered : Prop
  documentsAvailableForInspection : Prop
  statesOnOathNotInPossessionWithinTenDays : Prop
  whereaboutsKnown : Prop
  whereaboutsStatedIfKnown : Prop

def ValidRule35FurtherDiscoveryNotice
    (n : Rule35FurtherDiscoveryNotice) : Prop :=
  n.believesAdditionalRelevantDocumentsExist →
    (n.noticeDelivered ∧
      (n.documentsAvailableForInspection ∨
        (n.statesOnOathNotInPossessionWithinTenDays ∧
          (n.whereaboutsKnown → n.whereaboutsStatedIfKnown))))

structure Rule35UndisclosedDocumentUse where
  partyFailedToDiscloseDocument : Prop
  defaultingPartyUsesDocumentAtTrial : Prop
  courtLeaveGrantedOnAppropriateTerms : Prop
  anotherPartyUsesDocument : Prop

def ValidRule35UndisclosedDocumentUse
    (u : Rule35UndisclosedDocumentUse) : Prop :=
  (u.partyFailedToDiscloseDocument ∧ u.defaultingPartyUsesDocumentAtTrial →
    u.courtLeaveGrantedOnAppropriateTerms)

structure Rule35RAFDiscovery where
  roadAccidentFundIsParty : Prop
  discoverySoughtFromDriverOwnerInsurerOrEmployer : Prop
  noticeSubstantiallyInForm12 : Prop
  cessionaryPlaintiffSeeksDiscoveryFromCedent : Prop

def ValidRule35RAFDiscovery (d : Rule35RAFDiscovery) : Prop :=
  ((d.roadAccidentFundIsParty ∧
      d.discoverySoughtFromDriverOwnerInsurerOrEmployer) ∨
    d.cessionaryPlaintiffSeeksDiscoveryFromCedent) →
      d.noticeSubstantiallyInForm12

structure Rule35InspectionNotice where
  noticeSubstantiallyInForm13 : Prop
  recipientDeliversForm14WithinFiveDays : Prop
  inspectionTimeWithinFiveDaysAfterForm14 : Prop
  inspectionAtAttorneyOfficeOrConvenientPlace : Prop
  bankersBooksAtUsualCustody : Prop
  inspectionAllowedForFiveDaysDuringBusinessHours : Prop
  copiesOrTranscriptionsPermitted : Prop
  documentProducedForInspection : Prop
  courtAllowsNonProductionOnGoodCause : Prop
  documentUsedAtTrialByDefaultingParty : Prop

def ValidRule35InspectionNotice (n : Rule35InspectionNotice) : Prop :=
  n.noticeSubstantiallyInForm13 ∧
  n.recipientDeliversForm14WithinFiveDays ∧
  n.inspectionTimeWithinFiveDaysAfterForm14 ∧
  (n.bankersBooksAtUsualCustody ∨
    n.inspectionAtAttorneyOfficeOrConvenientPlace) ∧
  n.inspectionAllowedForFiveDaysDuringBusinessHours ∧
  n.copiesOrTranscriptionsPermitted ∧
  (n.documentUsedAtTrialByDefaultingParty →
    (n.documentProducedForInspection ∨ n.courtAllowsNonProductionOnGoodCause))

structure Rule35FailureToDiscover where
  discoveryOrInspectionDefault : Prop
  courtOrdersCompliance : Prop
  defaultContinuesAfterCourtOrder : Prop
  claimDismissed : Prop
  defenceStruckOut : Prop

def ValidRule35FailureToDiscover (d : Rule35FailureToDiscover) : Prop :=
  (d.defaultContinuesAfterCourtOrder →
    (d.discoveryOrInspectionDefault ∧ d.courtOrdersCompliance)) ∧
  ((d.claimDismissed ∨ d.defenceStruckOut) →
    d.defaultContinuesAfterCourtOrder)

structure Rule35TrialDocumentParticulars where
  noticeDeliveredAfterCloseOfPleadings : Prop
  recipientRespondsNotLessThanFifteenDaysBeforeTrial : Prop
  documentsInPossessionDatesPartiesAndNatureSpecified : Prop
  documentsNotInPossessionIdentificationAndHolderAddressSpecified : Prop

def ValidRule35TrialDocumentParticulars
    (n : Rule35TrialDocumentParticulars) : Prop :=
  n.noticeDeliveredAfterCloseOfPleadings →
    (n.recipientRespondsNotLessThanFifteenDaysBeforeTrial ∧
      (n.documentsInPossessionDatesPartiesAndNatureSpecified ∨
        n.documentsNotInPossessionIdentificationAndHolderAddressSpecified))

structure Rule35DocumentAdmissionNotice where
  noticeDelivered : Prop
  responseWithinTenDays : Prop
  documentExecutionAndAuthenticityAdmitted : Prop
  partyExpresslyRefusesAdmission : Prop
  noticeAndIdentityCanBeProvedAtTrial : Prop
  documentProvedIfAdmissionRefused : Prop
  costsOfProofMayBeOrderedAgainstNonAdmitter : Prop

def ValidRule35DocumentAdmissionNotice
    (n : Rule35DocumentAdmissionNotice) : Prop :=
  n.noticeDelivered →
    (n.responseWithinTenDays →
      (n.documentExecutionAndAuthenticityAdmitted ∨
        n.partyExpresslyRefusesAdmission)) ∧
    (¬ n.responseWithinTenDays →
      n.noticeAndIdentityCanBeProvedAtTrial) ∧
    (n.partyExpresslyRefusesAdmission →
      (n.documentProvedIfAdmissionRefused ∧
        n.costsOfProofMayBeOrderedAgainstNonAdmitter))

structure Rule35OriginalDocumentProduction where
  originalNonPrivilegedDocumentInPossession : Prop
  noticeGivenAtLeastFiveDaysBeforeHearing : Prop
  courtAllowsNoticeDuringHearing : Prop
  originalProducedInCourt : Prop
  documentHandedInWithoutCallingWitness : Prop

def ValidRule35OriginalDocumentProduction
    (n : Rule35OriginalDocumentProduction) : Prop :=
  (n.originalNonPrivilegedDocumentInPossession ∧
      (n.noticeGivenAtLeastFiveDaysBeforeHearing ∨
        n.courtAllowsNoticeDuringHearing)) →
    (n.originalProducedInCourt ∧ n.documentHandedInWithoutCallingWitness)

structure Rule35CourtOrderedProduction where
  courtOrdersProductionUnderOath : Prop
  documentsWithinPartyPowerOrControl : Prop
  documentsRelateToMatterInQuestion : Prop

def ValidRule35CourtOrderedProduction
    (p : Rule35CourtOrderedProduction) : Prop :=
  p.courtOrdersProductionUnderOath →
    (p.documentsWithinPartyPowerOrControl ∧ p.documentsRelateToMatterInQuestion)

structure Rule35PleadingReferenceNotice where
  deliveredBeforeHearing : Prop
  substantiallyInForm15 : Prop
  documentReferencedInPleadingsOrAffidavits : Prop
  inspectionRequested : Prop
  inspectionAndCopyPermitted : Prop
  objectionWithinTenDaysWithGrounds : Prop
  affidavitOfNoPossessionWithinTenDays : Prop
  whereaboutsKnown : Prop
  whereaboutsStatedIfKnown : Prop
  defaultingPartyUsesDocument : Prop
  courtLeaveGranted : Prop
  otherPartyUsesDocument : Prop

def ValidRule35PleadingReferenceNotice
    (n : Rule35PleadingReferenceNotice) : Prop :=
  n.deliveredBeforeHearing ∧ n.substantiallyInForm15 ∧
  n.documentReferencedInPleadingsOrAffidavits ∧
  (n.inspectionRequested → n.inspectionAndCopyPermitted) ∧
  (n.affidavitOfNoPossessionWithinTenDays →
    (n.whereaboutsKnown → n.whereaboutsStatedIfKnown)) ∧
  (n.defaultingPartyUsesDocument → n.courtLeaveGranted)

structure Rule35ApplicationDiscovery where
  discoveryAppliedToApplication : Prop
  courtDirectsMutatisMutandisApplication : Prop
  discoveryProvisionsAppliedAsDirected : Prop

def ValidRule35ApplicationDiscovery
    (a : Rule35ApplicationDiscovery) : Prop :=
  a.discoveryAppliedToApplication →
    (a.courtDirectsMutatisMutandisApplication →
      a.discoveryProvisionsAppliedAsDirected)

structure Rule35PleadingInspection where
  appearanceToDefendEntered : Prop
  documentRelevantToReasonablyAnticipatedIssue : Prop
  documentClearlySpecified : Prop
  documentInPossession : Prop
  inspectionWithinFiveDays : Prop
  objectionWithinTenDaysWithGrounds : Prop
  documentNotInPossession : Prop
  affidavitOfNoPossessionWithinTenDays : Prop
  whereaboutsKnown : Prop
  whereaboutsStatedIfKnown : Prop

def ValidRule35PleadingInspection (n : Rule35PleadingInspection) : Prop :=
  (n.appearanceToDefendEntered ∧ n.documentRelevantToReasonablyAnticipatedIssue) →
    (n.documentClearlySpecified ∧
      ((n.documentInPossession →
          (n.inspectionWithinFiveDays ∨ n.objectionWithinTenDaysWithGrounds)) ∧
        (n.documentNotInPossession →
          (n.affidavitOfNoPossessionWithinTenDays ∧
            (n.whereaboutsKnown → n.whereaboutsStatedIfKnown)))))

inductive Rule35DefinedDocument
  | writtenPrintedOrElectronicMatter
  | dataOrDataMessageUnderECTA
  | soundTrackFilmMagneticTapeOrRecord
  | otherVisualSoundOrInformationRecording
  deriving DecidableEq, Repr



/-! ## Rule 36 — inspections, examinations and expert testimony -/

structure MedicalExaminationObjection where
  objectionDeliveredWithinFiveDays : Prop
  natureOrGroundsStated : Prop
  objectionToNatureOrExaminer : Prop
  objectionToPlaceDateOrTime : Prop
  objectionToExpenses : Prop
  alternativeDateTimeOrPlaceFurnishedIfRelevant : Prop
  increasedExpenseParticularsFurnishedIfRelevant : Prop
  noObjectionDeliveredWithinFiveDays : Prop
  deemedAgreementToNoticeTerms : Prop
  applicantRegardsObjectionAsUnfounded : Prop
  applicationToJudgeOnNotice : Prop

def ValidMedicalExaminationObjection
    (o : MedicalExaminationObjection) : Prop :=
  (o.objectionDeliveredWithinFiveDays →
    (o.natureOrGroundsStated ∧
      (o.objectionToPlaceDateOrTime →
        o.alternativeDateTimeOrPlaceFurnishedIfRelevant) ∧
      (o.objectionToExpenses →
        o.increasedExpenseParticularsFurnishedIfRelevant))) ∧
  (o.noObjectionDeliveredWithinFiveDays →
    o.deemedAgreementToNoticeTerms) ∧
  (o.applicantRegardsObjectionAsUnfounded →
    o.applicationToJudgeOnNotice)

structure MedicalRecordsDisclosure where
  writtenNoticeDelivered : Prop
  recordsRelevantToDamagesAssessment : Prop
  reportsHospitalRecordsImagingOrSimilarAvailable : Prop
  deliveredWithinTenDays : Prop
  copiesProvidedOnRequest : Prop

def ValidMedicalRecordsDisclosure (d : MedicalRecordsDisclosure) : Prop :=
  d.writtenNoticeDelivered ∧ d.recordsRelevantToDamagesAssessment ∧
  (d.reportsHospitalRecordsImagingOrSimilarAvailable →
    (d.deliveredWithinTenDays ∧ d.copiesProvidedOnRequest))

structure FurtherMedicalExamination where
  priorExaminationConducted : Prop
  furtherExaminationNecessaryOrDesirableForFullInformation : Prop
  secondAndFinalExamination : Prop
  conductedUnderRule36Procedure : Prop

def ValidFurtherMedicalExamination (e : FurtherMedicalExamination) : Prop :=
  (e.priorExaminationConducted ∧
      e.furtherExaminationNecessaryOrDesirableForFullInformation) →
    (e.secondAndFinalExamination ∧ e.conductedUnderRule36Procedure)

structure DeathClaimMedicalExamination where
  damagesForDeathClaimed : Prop
  claimantHealthRelevantToDamages : Prop
  examinationRequested : Prop
  claimantSubmitsToMedicalExamination : Prop

def ValidDeathClaimMedicalExamination
    (e : DeathClaimMedicalExamination) : Prop :=
  (e.damagesForDeathClaimed ∧ e.claimantHealthRelevantToDamages ∧
      e.examinationRequested) →
    e.claimantSubmitsToMedicalExamination

structure PropertyInspectionNotice where
  propertyConditionRelevantToIssue : Prop
  noticeDelivered : Prop
  inspectionOrExaminationRequired : Prop
  propertyOrFairSampleAvailable : Prop
  availabilityPeriodDays : Nat

def ValidPropertyInspectionNotice (n : PropertyInspectionNotice) : Prop :=
  (n.propertyConditionRelevantToIssue ∧ n.noticeDelivered →
    (n.inspectionOrExaminationRequired ∧
      n.propertyOrFairSampleAvailable ∧ n.availabilityPeriodDays ≤ 10))


structure PropertyInspectionResponse where
  partyAskedForNatureOfExamination : Prop
  requestingPartySpecifiesNature : Prop
  partyRefusesBecauseOfMaterialPrejudice : Prop
  disputeReferredToJudgeOnNotice : Prop

def ValidPropertyInspectionResponse
    (r : PropertyInspectionResponse) : Prop :=
  (r.partyAskedForNatureOfExamination →
    r.requestingPartySpecifiesNature) ∧
  (r.partyRefusesBecauseOfMaterialPrejudice →
    r.disputeReferredToJudgeOnNotice)


structure PropertyInspectionObjection where
  examinationWouldMateriallyPrejudiceObjectingParty : Prop
  disputeReferredToJudgeOnNotice : Prop
  judgeMakesOrderAsDeemedFit : Prop

def ValidPropertyInspectionObjection
    (o : PropertyInspectionObjection) : Prop :=
  o.examinationWouldMateriallyPrejudiceObjectingParty →
    (o.disputeReferredToJudgeOnNotice ∧ o.judgeMakesOrderAsDeemedFit)

structure Rule36ExaminationReport where
  examinationConducted : Prop
  reportFullAndInWriting : Prop
  reportWithinTwoMonthsOrJudgeDirectedPeriod : Prop
  relevantOpinionsAndResultsIncluded : Prop
  partiesNotifiedWithinFiveDaysOfReceipt : Prop
  copyRequested : Prop
  completeCopyFurnishedOnRequest : Prop
  examinationExpenseFormsPartOfCosts : Prop

def ValidRule36ExaminationReport (r : Rule36ExaminationReport) : Prop :=
  r.examinationConducted →
    (r.reportFullAndInWriting ∧
      r.reportWithinTwoMonthsOrJudgeDirectedPeriod ∧
      r.relevantOpinionsAndResultsIncluded ∧
      r.partiesNotifiedWithinFiveDaysOfReceipt ∧
      (r.copyRequested → r.completeCopyFurnishedOnRequest) ∧
      r.examinationExpenseFormsPartOfCosts)

structure JointExpertAppointmentAndMinute where
  partiesEndeavourSingleJointExpert : Prop
  reasonableEffortsMadeToAppointSingleJointExpert : Prop
  expertsInSameAreaOfExpertise : Prop
  jointMinuteFiled : Prop
  daysFromLastExpertReportToJointMinute : Nat

def ValidJointExpertAppointmentAndMinute
    (j : JointExpertAppointmentAndMinute) : Prop :=
  (j.partiesEndeavourSingleJointExpert →
    j.reasonableEffortsMadeToAppointSingleJointExpert) ∧
  (j.jointMinuteFiled →
    (j.expertsInSameAreaOfExpertise ∧
      j.daysFromLastExpertReportToJointMinute ≤ 20))

structure Rule36PlanOrPhotographNotice where
  planDiagramModelOrPhotograph : Prop
  noticeWithinSixtyDaysAfterCloseOfPleadings : Prop
  inspectionOffered : Prop
  admissionRequestedWithinTenDays : Prop
  noResponseWithinTenDays : Prop
  partyExpresslyRefusesAdmission : Prop
  itemReceivedOnMereProduction : Prop
  itemProvedAtHearingIfExpresslyRefused : Prop
  courtLeaveOrAllPartyConsent : Prop

def ValidRule36PlanOrPhotographNotice
    (n : Rule36PlanOrPhotographNotice) : Prop :=
  (n.planDiagramModelOrPhotograph →
    (n.noticeWithinSixtyDaysAfterCloseOfPleadings ∧
      n.inspectionOffered ∧ n.admissionRequestedWithinTenDays)) ∧
  (n.noResponseWithinTenDays →
    n.itemReceivedOnMereProduction) ∧
  (n.partyExpresslyRefusesAdmission →
    n.itemProvedAtHearingIfExpresslyRefused) ∧
  (¬ n.noticeWithinSixtyDaysAfterCloseOfPleadings →
    n.courtLeaveOrAllPartyConsent)

/-! ## Rule 37 — pre-trial conference -/

structure PreTrialPreparation where
  trialDateNoticeReceived : Prop
  discoveryNotYetMade : Bool
  daysToDiscoveryStatement : Nat
  judicialCaseManagementApplies : Bool
  plaintiffConferenceNoticeDelivered : Prop
  daysToPlaintiffConferenceNotice : Nat
  plaintiffFailedToGiveConferenceNotice : Prop
  defendantConferenceNoticeDelivered : Prop
  daysToDefendantConferenceNoticeAfterExpiry : Nat
  conferenceAtLeastThirtyDaysBeforeHearing : Prop
  signedMinutesFiled : Prop
  daysMinutesBeforeTrial : Nat

def ValidPreTrialPreparation (p : PreTrialPreparation) : Prop :=
  (p.trialDateNoticeReceived →
    (p.discoveryNotYetMade = false ∨ p.daysToDiscoveryStatement ≤ 15)) ∧
  (p.judicialCaseManagementApplies = false →
    ((p.plaintiffConferenceNoticeDelivered →
        p.daysToPlaintiffConferenceNotice ≤ 10) ∧
      (p.defendantConferenceNoticeDelivered →
        (p.plaintiffFailedToGiveConferenceNotice ∧
          p.daysToDefendantConferenceNoticeAfterExpiry ≤ 30)))) ∧
  p.conferenceAtLeastThirtyDaysBeforeHearing ∧
  p.signedMinutesFiled ∧ p.daysMinutesBeforeTrial ≥ 25

theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial
    (p : PreTrialPreparation) (h : ValidPreTrialPreparation p) :
    p.daysMinutesBeforeTrial ≥ 25 := h.2.2.2.2


structure PreTrialConferenceNoticeSequence where
  judicialCaseManagementApplies : Bool
  plaintiffConferenceNoticeDelivered : Prop
  daysAfterTrialDateNoticeToPlaintiffConferenceNotice : Nat
  plaintiffFailedToGiveConferenceNotice : Prop
  defendantConferenceNoticeDelivered : Prop
  daysAfterExpiryOfPlaintiffPeriodToDefendantNotice : Nat

def ValidPreTrialConferenceNoticeSequence
    (n : PreTrialConferenceNoticeSequence) : Prop :=
  (n.judicialCaseManagementApplies = false →
    ((n.plaintiffConferenceNoticeDelivered →
        n.daysAfterTrialDateNoticeToPlaintiffConferenceNotice ≤ 10) ∧
      (n.defendantConferenceNoticeDelivered →
        (n.plaintiffFailedToGiveConferenceNotice ∧
          n.daysAfterExpiryOfPlaintiffPeriodToDefendantNotice ≤ 30))))

structure PreTrialPartyPreparationList where
  listDeliveredAtLeastTenDaysBeforeConference : Prop
  admissionsRequiredListed : Prop
  enquiriesNotInTrialParticularsListed : Prop
  otherTrialPreparationMattersListed : Prop

def ValidPreTrialPartyPreparationList
    (l : PreTrialPartyPreparationList) : Prop :=
  l.listDeliveredAtLeastTenDaysBeforeConference ∧
  l.admissionsRequiredListed ∧ l.enquiriesNotInTrialParticularsListed ∧
  l.otherTrialPreparationMattersListed

structure PreTrialConferenceMinutesContent where
  conferenceDatePlaceDurationAndAttendeesRecorded : Prop
  nonComplianceAndPrejudiceRecordedIfAlleged : Prop
  settlementProposalAndReactionRecorded : Prop
  mediationArbitrationOrThirdPartyReferralAndBasisRecorded : Prop
  transferToAnotherCourtConsidered : Prop
  separateRule33Subrule4IssuesIdentified : Prop
  admissionsRecorded : Prop
  dutyToBeginOrOnusDisputeRecorded : Prop
  Rule38Subrule2AffidavitEvidenceAgreementRecorded : Prop
  documentCopyingAndPreparationResponsibilityRecorded : Prop
  documentsAdmissibleWithoutFurtherProofAndExtractsRecorded : Prop
  Rule38ARefereeReferralOrDisputedIssuesRecorded : Prop
  minutesSignedByOrForEveryParty : Prop
  minutesFiledAtLeastTwentyFiveDaysBeforeTrial : Prop

def ValidPreTrialConferenceMinutesContent
    (m : PreTrialConferenceMinutesContent) : Prop :=
  m.conferenceDatePlaceDurationAndAttendeesRecorded ∧
  m.nonComplianceAndPrejudiceRecordedIfAlleged ∧
  m.settlementProposalAndReactionRecorded ∧
  m.mediationArbitrationOrThirdPartyReferralAndBasisRecorded ∧
  m.transferToAnotherCourtConsidered ∧
  m.separateRule33Subrule4IssuesIdentified ∧
  m.admissionsRecorded ∧ m.dutyToBeginOrOnusDisputeRecorded ∧
  m.Rule38Subrule2AffidavitEvidenceAgreementRecorded ∧
  m.documentCopyingAndPreparationResponsibilityRecorded ∧
  m.documentsAdmissibleWithoutFurtherProofAndExtractsRecorded ∧
  m.Rule38ARefereeReferralOrDisputedIssuesRecorded ∧
  m.minutesSignedByOrForEveryParty ∧
  m.minutesFiledAtLeastTwentyFiveDaysBeforeTrial

structure JudicialPreTrialConference where
  judgeCallsConferenceAtRequestOrOwnAccord : Prop
  conferenceHeldBeforeJudgeInChambers : Prop
  judgeRequiresPersonalAvailability : Prop
  partiesPersonallyAvailableIfRequired : Prop
  settlementReactionDisclosedToJudge : Prop
  judgeAndAllPartiesConsentToDisclosure : Prop
  directionGivenToPromoteEffectiveConclusion : Prop
  partiesConsentToDirection : Prop
  plaintiffPreparesMinutesUnlessJudgeDeterminesOtherwise : Prop
  minutesSignedAndFiledWithinFiveDaysOrLongerDirectedPeriod : Prop

def ValidJudicialPreTrialConference
    (j : JudicialPreTrialConference) : Prop :=
  (j.judgeCallsConferenceAtRequestOrOwnAccord →
    (j.conferenceHeldBeforeJudgeInChambers ∧
      (j.judgeRequiresPersonalAvailability →
        j.partiesPersonallyAvailableIfRequired))) ∧
  (j.settlementReactionDisclosedToJudge →
    j.judgeAndAllPartiesConsentToDisclosure) ∧
  (j.directionGivenToPromoteEffectiveConclusion →
    j.partiesConsentToDirection) ∧
  (j.plaintiffPreparesMinutesUnlessJudgeDeterminesOtherwise →
    j.minutesSignedAndFiledWithinFiveDaysOrLongerDirectedPeriod)

structure PreTrialCostsAndDirections where
  partyFailedToAttendConference : Prop
  partyFailedMateriallyToPromoteEffectiveDisposal : Prop
  specialCostsOrderMadeAgainstPartyOrAttorney : Prop
  conferenceHeldMoreThanTenDaysBeforeHearing : Prop
  advocatePartyAndPartyFeeClaimed : Prop
  conferenceUnderRule37Subrule8 : Prop
  advocateFeeAllowed : Prop
  judgeInChambersDeviatesFromTimeLimits : Prop
  judgeDeviatesWithoutHearingParties : Prop
  preTrialDirectionAmendedBeforeTrial : Prop

def ValidPreTrialCostsAndDirections
    (c : PreTrialCostsAndDirections) : Prop :=
  (c.specialCostsOrderMadeAgainstPartyOrAttorney →
    (c.partyFailedToAttendConference ∨
      c.partyFailedMateriallyToPromoteEffectiveDisposal)) ∧
  (c.advocatePartyAndPartyFeeClaimed ∧
      c.conferenceHeldMoreThanTenDaysBeforeHearing →
    (c.conferenceUnderRule37Subrule8 ∨ ¬ c.advocateFeeAllowed)) ∧
  (c.judgeInChambersDeviatesFromTimeLimits →
    c.judgeDeviatesWithoutHearingParties)

/-! ## Rule 41A — mediation -/

structure Rule41AMediationDefinition where
  disputeIsSubjectMatterOrAspectOfLitigation : Prop
  mediationEnteredByAgreement : Prop
  mediationIsVoluntary : Prop
  mediatorIsImpartial : Prop
  mediatorIsIndependent : Prop
  mediatorFacilitatesDiscussionAndNegotiation : Prop
  mediatorAssistsResolutionOrIssueIdentificationOrCompromiseOrOptionsOrPriorities : Prop

def ValidRule41AMediationDefinition (m : Rule41AMediationDefinition) : Prop :=
  m.disputeIsSubjectMatterOrAspectOfLitigation ∧
  m.mediationEnteredByAgreement ∧ m.mediationIsVoluntary ∧
  m.mediatorIsImpartial ∧ m.mediatorIsIndependent ∧
  m.mediatorFacilitatesDiscussionAndNegotiation ∧
  m.mediatorAssistsResolutionOrIssueIdentificationOrCompromiseOrOptionsOrPriorities


inductive MediationPosition
  | agrees
  | opposes
  deriving DecidableEq, Repr

/- Rule 41A(2)(a)–(d): Form 27 notices, timing, urgent dispensation, reasons and without-prejudice/non-filing status. -/
structure MediationNotice where
  urgentApplication : Prop
  courtDispensesWithNoticeCompliance : Prop
  initiatingPartyServedWithInitiatingProcess : Prop
  initiatingPartyPosition : MediationPosition
  initiatingNoticeSubstantiallyInForm27 : Prop
  initiatingPartyReasonsGiven : Prop
  respondingPartyNoticeDeliveredByNoticeToDefendOrOpposeOrBeforePleaOrAnswer : Prop
  respondingPartyPosition : MediationPosition
  respondingNoticeServedOnEachInitiatingPartyOrAttorney : Prop
  respondingNoticeSubstantiallyInForm27 : Prop
  respondingPartyReasonsGiven : Prop
  noticeWithoutPrejudice : Prop
  notFiledWithRegistrar : Prop

def ValidMediationNotice (m : MediationNotice) : Prop :=
  ((m.urgentApplication ∧ m.courtDispensesWithNoticeCompliance) ∨
    (m.initiatingPartyServedWithInitiatingProcess ∧
      m.initiatingNoticeSubstantiallyInForm27 ∧
      m.initiatingPartyReasonsGiven ∧
      m.respondingPartyNoticeDeliveredByNoticeToDefendOrOpposeOrBeforePleaOrAnswer ∧
      m.respondingNoticeServedOnEachInitiatingPartyOrAttorney ∧
      m.respondingNoticeSubstantiallyInForm27 ∧
      m.respondingPartyReasonsGiven)) ∧
  m.noticeWithoutPrejudice ∧ m.notFiledWithRegistrar

theorem mediation_notice_is_not_filed_with_registrar
    (m : MediationNotice) (h : ValidMediationNotice m) :
    m.notFiledWithRegistrar := h.2.2

/- Rule 41A(3): consensual referral before judgment, leave after commencement, and judicial direction to consider mediation. -/
structure MediationReferral where
  partiesAgree : Prop
  beforeJudgment : Prop
  trialOrOpposedApplicationCommenced : Bool
  courtLeaveGranted : Prop
  judgeOrCaseManagementJudgeOrCourtDirectsConsideration : Prop

def ValidMediationReferral (m : MediationReferral) : Prop :=
  (m.partiesAgree →
    (m.beforeJudgment ∧
      (m.trialOrOpposedApplicationCommenced = false ∨ m.courtLeaveGranted))) ∧
  (m.judgeOrCaseManagementJudgeOrCourtDirectsConsideration →
    m.beforeJudgment)

theorem mediation_after_commencement_requires_leave
    (m : MediationReferral)
    (hagree : m.partiesAgree)
    (hstarted : m.trialOrOpposedApplicationCommenced = true)
    (h : ValidMediationReferral m) :
    m.courtLeaveGranted := by
  have hparties := h.1 hagree
  rcases hparties.2 with hnotstarted | hleave
  · exact False.elim (by
      have : m.trialOrOpposedApplicationCommenced = false := hnotstarted
      rw [hstarted] at this
      contradiction)
  · exact hleave


/- Rule 41A(4): signed election minute, prior agreement, suspension, uplift and 30-day completion/extension. -/
structure MediationElectionMinuteAndAgreement where
  partiesElectToMediate : Prop
  jointMinuteSignedByParties : Prop
  agreementToMediateEnteredBeforeCommencement : Prop
  mediationConcludedWithinThirtyDays : Prop
  courtExtendsPeriodForGoodCause : Prop
  partiesShowGoodCauseForExtension : Prop
  partyAppliesToLiftSuspensionForAbuse : Prop
  courtLiftsSuspensionForAbuse : Prop

def ValidMediationElectionMinuteAndAgreement
    (m : MediationElectionMinuteAndAgreement) : Prop :=
  m.partiesElectToMediate →
    (m.jointMinuteSignedByParties ∧
      m.agreementToMediateEnteredBeforeCommencement ∧
      (m.mediationConcludedWithinThirtyDays ∨
        (m.courtExtendsPeriodForGoodCause ∧
          m.partiesShowGoodCauseForExtension))) ∧
  (m.courtLiftsSuspensionForAbuse →
    m.partyAppliesToLiftSuspensionForAbuse)

/- Rule 41A(5): partial party participation and referral of selected issues. -/
structure PartialMediationElection where
  multipleParties : Prop
  somePartiesAgree : Prop
  somePartiesRefuse : Prop
  agreeingPartiesProceedWithoutRefusers : Prop
  multipleIssues : Prop
  onlySomeIssuesReferred : Prop
  remainingIssuesContinueInLitigation : Prop

def ValidPartialMediationElection (m : PartialMediationElection) : Prop :=
  (m.agreeingPartiesProceedWithoutRefusers →
    (m.multipleParties ∧ m.somePartiesAgree ∧ m.somePartiesRefuse)) ∧
  (m.remainingIssuesContinueInLitigation →
    (m.multipleIssues ∧ m.onlySomeIssuesReferred))

/- Rule 41A(4)(c), (7)(b), (8)(a): suspension, extension notice and deemed completion. -/
structure MediationTimeLimitSuspension where
  jointMinuteSigned : Prop
  mediationCommenced : Prop
  timeLimitsSuspendedForAllPartiesToDispute : Prop
  daysSinceJointMinute : Nat
  mediationConcluded : Prop
  mediationCompletedBeforeThirtyDays : Prop
  noticeOfCompletionDeliveredToRegistrarAndAllParties : Prop
  noCompletionNoticeDelivered : Prop
  courtOrJudgeExtendsSuspension : Prop
  extensionNoticeGivenToAllPartiesWithinFiveDays : Prop
  suspensionLapses : Prop

def ValidMediationTimeLimitSuspension
    (s : MediationTimeLimitSuspension) : Prop :=
  (s.jointMinuteSigned ∧ s.mediationCommenced →
    s.timeLimitsSuspendedForAllPartiesToDispute) ∧
  (s.mediationConcluded →
    (s.noticeOfCompletionDeliveredToRegistrarAndAllParties ∨
      s.noCompletionNoticeDelivered)) ∧
  (s.mediationCompletedBeforeThirtyDays →
    s.noticeOfCompletionDeliveredToRegistrarAndAllParties) ∧
  (s.daysSinceJointMinute ≥ 30 ∧ ¬ s.courtOrJudgeExtendsSuspension →
    s.suspensionLapses) ∧
  (s.courtOrJudgeExtendsSuspension →
    s.extensionNoticeGivenToAllPartiesWithinFiveDays) ∧
  (s.mediationConcluded ∧ s.noCompletionNoticeDelivered ∧
      ¬ s.courtOrJudgeExtendsSuspension →
    s.suspensionLapses) ∧
  (s.mediationConcluded ∧ s.noticeOfCompletionDeliveredToRegistrarAndAllParties ∧
      ¬ s.courtOrJudgeExtendsSuspension →
    s.suspensionLapses) ∧
  (s.courtOrJudgeExtendsSuspension ∧
      s.extensionNoticeGivenToAllPartiesWithinFiveDays →
    ¬ s.suspensionLapses)

/- Rule 41A(6): confidentiality and inadmissibility subject to law, discoverability and party agreement. -/
structure MediationConfidentiality where
  communicationOrDisclosureAtMediation : Prop
  disclosureRequiredByLaw : Prop
  discoverableUnderRules : Prop
  partiesAgreeToDisclosure : Prop
  communicationDisclosedOrAdmittedInEvidence : Prop
  withoutPrejudiceOfferDisclosedToCourtBeforeJudgment : Prop

def ValidMediationConfidentiality (c : MediationConfidentiality) : Prop :=
  (c.communicationOrDisclosureAtMediation ∧
      ¬ c.disclosureRequiredByLaw ∧
      ¬ c.discoverableUnderRules ∧ ¬ c.partiesAgreeToDisclosure →
    ¬ c.communicationDisclosedOrAdmittedInEvidence) ∧
  ¬ c.withoutPrejudiceOfferDisclosedToCourtBeforeJudgment

/- Rule 41A(7)–(8): completion notice, five-day joint minute, filing, settlement and without-prejudice offers. -/
structure MediationCompletionJointMinute where
  mediationConcluded : Prop
  partiesAndMediatorIssueMinuteWithinFiveDays : Prop
  fullOrPartialSettlementOrUnsuccessfulRecorded : Prop
  agreedIssuesNotRequiringCourtHearingIdentified : Prop
  jointMinuteFiledWithRegistrar : Prop
  settlementReached : Prop
  Rule41AppliesMutatisMutandis : Prop
  offerOrTenderMadeWithoutPrejudice : Prop
  offerOrTenderDisclosedToCourtBeforeJudgment : Prop

def ValidMediationCompletionJointMinute
    (m : MediationCompletionJointMinute) : Prop :=
  m.mediationConcluded →
    (m.partiesAndMediatorIssueMinuteWithinFiveDays ∧
      m.fullOrPartialSettlementOrUnsuccessfulRecorded ∧
      m.agreedIssuesNotRequiringCourtHearingIdentified ∧
      m.jointMinuteFiledWithRegistrar ∧
      (m.settlementReached → m.Rule41AppliesMutatisMutandis)) ∧
  ¬ (m.offerOrTenderMadeWithoutPrejudice ∧
    m.offerOrTenderDisclosedToCourtBeforeJudgment)

/- Rule 41A(9): equal mediator fees unless parties agree otherwise; paragraphs (a) and (b) omitted in 2025. -/
structure MediationFeeAllocation where
  partiesAgreeToDifferentFeeAllocation : Prop
  mediatorFeesBorneEqually : Prop
  feesAllocatedAsAgreedByParties : Prop

def ValidMediationFeeAllocation (f : MediationFeeAllocation) : Prop :=
  (f.partiesAgreeToDifferentFeeAllocation →
    f.feesAllocatedAsAgreedByParties) ∧
  (¬ f.partiesAgreeToDifferentFeeAllocation →
    f.mediatorFeesBorneEqually)

/-! ## Rules 45–46A — execution -/

structure ImmovableExecutionGate where
  insufficientMovablesReturn : Prop
  propertyDeclaredSpeciallyExecutable : Prop

def ValidOrdinaryImmovableExecution (e : ImmovableExecutionGate) : Prop :=
  e.insufficientMovablesReturn ∨ e.propertyDeclaredSpeciallyExecutable

structure ResidentialExecutionApplication where
  courtConsidersResidentialStatus : Prop
  courtConsidersCircumstances : Prop
  applicationSupportedByRequiredDocuments : Prop

def ValidResidentialExecutionApplication
    (e : ResidentialExecutionApplication) : Prop :=
  e.courtConsidersResidentialStatus ∧
  e.courtConsidersCircumstances ∧
  e.applicationSupportedByRequiredDocuments

theorem residential_execution_requires_court_consideration
    (e : ResidentialExecutionApplication)
    (h : ValidResidentialExecutionApplication e) :
    e.courtConsidersResidentialStatus ∧ e.courtConsidersCircumstances :=
  ⟨h.1, h.2.1⟩


/- Rule 46(1): writ prerequisites and identifying particulars. -/
structure ImmovableExecutionWrit where
  returnShowsInsufficientMovables : Prop
  propertyDeclaredSpeciallyExecutable : Prop
  registrarGrantedRule31Subrule5Judgment : Prop
  writSubstantiallyInForm20 : Prop
  propertyNatureAndDistrictSpecified : Prop
  physicalAddressSpecified : Prop
  titleDeedErfOrSectionalUnitSpecified : Prop
  exclusiveUseAreaSpecifiedWhereApplicable : Prop

def ValidImmovableExecutionWrit (w : ImmovableExecutionWrit) : Prop :=
  (w.returnShowsInsufficientMovables ∨
    w.propertyDeclaredSpeciallyExecutable ∨
    w.registrarGrantedRule31Subrule5Judgment) ∧
  w.writSubstantiallyInForm20 ∧
  w.propertyNatureAndDistrictSpecified ∧
  w.physicalAddressSpecified ∧
  w.titleDeedErfOrSectionalUnitSpecified ∧
  w.exclusiveUseAreaSpecifiedWhereApplicable

/- Rule 46(2)–(4): district attachment, service, access and encumbrance investigation. -/
structure ImmovableAttachmentProcedure where
  sheriffOfPropertyDistrictAttaches : Prop
  attachmentNoticeForm20A : Prop
  noticeServedOnOwner : Prop
  noticeServedOnRegistrarOfDeeds : Prop
  propertyOccupiedByNonOwner : Prop
  noticeServedOnOccupier : Prop
  noticeDrawsAttentionToConditionsOfSale : Prop
  sheriffReasonablyAttemptsAccess : Prop
  accessRemainsUnavailableAfterReasonableAttempts : Prop
  propertyOrStructureLocked : Prop
  sheriffUsesLocksmithToGainEntry : Prop
  firstAttachingSheriffConductsSaleInDistrict : Prop
  goodCauseAuthorisesOtherPlaceOrSheriff : Prop
  encumbrancesAndBeneficiariesAscertained : Prop
  executionCreditorNotifiedOfEncumbrances : Prop
  sheriffRequiresTitleDocumentsFromPossessor : Prop
  possessorDeliversDocumentsForthwith : Prop

def ValidImmovableAttachmentProcedure
    (a : ImmovableAttachmentProcedure) : Prop :=
  a.sheriffOfPropertyDistrictAttaches ∧
  a.attachmentNoticeForm20A ∧ a.noticeServedOnOwner ∧
  a.noticeServedOnRegistrarOfDeeds ∧
  (a.propertyOccupiedByNonOwner → a.noticeServedOnOccupier) ∧
  a.noticeDrawsAttentionToConditionsOfSale ∧
  (a.propertyOrStructureLocked →
    (a.sheriffReasonablyAttemptsAccess ∧
      (a.accessRemainsUnavailableAfterReasonableAttempts →
        a.sheriffUsesLocksmithToGainEntry))) ∧
  (a.firstAttachingSheriffConductsSaleInDistrict ∨
    a.goodCauseAuthorisesOtherPlaceOrSheriff) ∧
  (a.encumbrancesAndBeneficiariesAscertained →
    a.executionCreditorNotifiedOfEncumbrances) ∧
  (a.sheriffRequiresTitleDocumentsFromPossessor →
    a.possessorDeliversDocumentsForthwith)

/- Rule 46(5): preferent-creditor and municipal/body-corporate reserve-price notice. -/
structure PreferentCreditorSaleNotice where
  propertySubjectToPreferentClaim : Prop
  noticeServedOnPreferentCreditors : Prop
  propertyRated : Prop
  noticeServedOnLocalAuthority : Prop
  sectionalTitleUnit : Prop
  noticeServedOnBodyCorporate : Prop
  recipientsGivenTenDaysToStipulateReserveOrAgreeNoReserve : Prop
  proofOfStipulationOrWrittenNoReserveAgreementGivenToSheriff : Prop
  impossibleToNotifyPreferentCreditor : Prop
  notifiedCreditorFailsToStipulateOrAgree : Prop

def ValidPreferentCreditorSaleNotice
    (n : PreferentCreditorSaleNotice) : Prop :=
  n.propertySubjectToPreferentClaim →
    ((n.noticeServedOnPreferentCreditors ∧
      (¬ n.propertyRated ∨ n.noticeServedOnLocalAuthority) ∧
      (¬ n.sectionalTitleUnit ∨ n.noticeServedOnBodyCorporate) ∧
      n.recipientsGivenTenDaysToStipulateReserveOrAgreeNoReserve ∧
      n.proofOfStipulationOrWrittenNoReserveAgreementGivenToSheriff) ∨
      n.impossibleToNotifyPreferentCreditor ∨
      n.notifiedCreditorFailsToStipulateOrAgree)

/- Rule 46(7)–(8): auction, publication and conditions-of-sale timetable. -/
structure ImmovableSaleTimetable where
  daysFromAttachmentNoticeToSale : Nat
  magistrateGrantsSpecialLeaveForShorterPeriod : Prop
  saleInDistrictByAttachingSheriff : Prop
  goodCauseForDifferentSalePlaceOrSheriff : Prop
  noticePublishedInLocalNewspaper : Prop
  noticePublishedInGazette : Prop
  daysBeforeSaleNoticePublished : Nat
  publicationProofDeliveredToSheriff : Prop
  noticeSentToOtherExecutionCreditorsAndKnownMortgageesAtLeastTenDaysBefore : Prop
  noticeSentToOtherSheriffsAtLeastTenDaysBefore : Prop
  noticeAffixedAtCourtAndSalePlaceAtLeastTenDaysBefore : Prop
  conditionsPreparedAndSubmittedAtLeastThirtyFiveDaysBefore : Prop
  courtOrderedConditionsIncluded : Prop
  interestedPartiesMaySubmitAmendmentsAtLeastTwentyFiveDaysBefore : Prop
  sheriffSettlesConditionsAtLeastTwentyDaysBefore : Prop
  threeCopiesProvidedToSheriff : Prop
  conditionsAvailableForInspectionAtLeastFifteenDaysBefore : Prop
  conditionsServedOnDebtorAtLeastFifteenDaysBefore : Prop
  saleConditionsComplyWithConsumerProtectionAct : Prop
  modificationApplicationAtLeastTenDaysBefore : Prop
  twentyFourHoursNoticeToAffectedParties : Prop
  conveyancerAppointedByExecutionCreditor : Prop
  conveyancerFailsToProceedTimeouslyOrSatisfactorily : Prop
  sheriffAppointsReplacementConveyancer : Prop

def ValidImmovableSaleTimetable (s : ImmovableSaleTimetable) : Prop :=
  (s.daysFromAttachmentNoticeToSale ≥ 45 ∨
    s.magistrateGrantsSpecialLeaveForShorterPeriod) ∧
  (s.saleInDistrictByAttachingSheriff ∨
    s.goodCauseForDifferentSalePlaceOrSheriff) ∧
  s.noticePublishedInLocalNewspaper ∧ s.noticePublishedInGazette ∧
  (s.daysBeforeSaleNoticePublished ≥ 5 ∧
    s.daysBeforeSaleNoticePublished ≤ 15 ∧
    s.publicationProofDeliveredToSheriff) ∧
  s.noticeSentToOtherExecutionCreditorsAndKnownMortgageesAtLeastTenDaysBefore ∧
  s.noticeSentToOtherSheriffsAtLeastTenDaysBefore ∧
  s.noticeAffixedAtCourtAndSalePlaceAtLeastTenDaysBefore ∧
  (s.conditionsPreparedAndSubmittedAtLeastThirtyFiveDaysBefore →
    s.courtOrderedConditionsIncluded) ∧
  s.interestedPartiesMaySubmitAmendmentsAtLeastTwentyFiveDaysBefore ∧
  s.sheriffSettlesConditionsAtLeastTwentyDaysBefore ∧
  s.threeCopiesProvidedToSheriff ∧
  s.conditionsAvailableForInspectionAtLeastFifteenDaysBefore ∧
  s.conditionsServedOnDebtorAtLeastFifteenDaysBefore ∧
  s.saleConditionsComplyWithConsumerProtectionAct ∧
  (s.modificationApplicationAtLeastTenDaysBefore →
    s.twentyFourHoursNoticeToAffectedParties) ∧
  (s.conveyancerAppointedByExecutionCreditor ∧
    s.conveyancerFailsToProceedTimeouslyOrSatisfactorily →
      s.sheriffAppointsReplacementConveyancer)

/- Rule 46(11)–(16): purchaser default, transfer, distribution, review and payout. -/
structure ImmovableSaleCompletion where
  purchaserDefaultsUnderConditions : Prop
  sheriffReportsDefaultToJudge : Prop
  purchaserGivenNotice : Prop
  judgeCancelsSaleAndOrdersResale : Prop
  form21ANoticeAccompaniesReport : Prop
  debtorNotifiedOfCancellation : Prop
  creditorAppliesToRecoverPurchaserDefaultLoss : Prop
  sheriffWrittenReportOfPurchaserLoss : Prop
  purchaserGivenWrittenNoticeOfLossReport : Prop
  judgeAwardsPurchaserDefaultLoss : Prop
  purchaserInPossession : Prop
  sheriffAppliesForEviction : Prop
  affectedPersonsNotifiedOfEvictionApplication : Prop
  saleByPublicAuction : Prop
  propertySoldToHighestBidder : Prop
  purchaseMoneyHeldInTrustUntilTransfer : Prop
  transferAgainstPaymentAndPerformance : Prop
  transferRegistered : Prop
  creditorCertifiesPostWritPaymentsBeforeDistributionPlan : Prop
  planPreparedWithinTenDaysAfterTransferRegistration : Prop
  planSentToRegistrarAndOtherSheriffs : Prop
  partiesAndDebtorGivenFifteenDaysForInspection : Prop
  executionCostsDeductedFirst : Prop
  preferentCreditorsPaidInLegalPriority : Prop
  otherWritCreditorsPaidInStatutoryPriority : Prop
  interestedPersonObjectsToPlan : Prop
  objectionNotifiedBeforeInspectionPeriodExpires : Prop
  objectionParticularsServedOnSheriffAndInterestedParties : Prop
  reviewBroughtWithinTenDaysAfterInspectionPeriod : Prop
  reviewOnTenDaysNotice : Prop
  judgeConfirmsOrAmendsPlan : Prop
  noObjectionToPlan : Prop
  partiesSignifyConcurrenceInPlan : Prop
  conveyancerCertifiesTransfer : Prop
  sheriffPaysOutAccordingToPlan : Prop
  sheriffOrRepresentativePurchasesProperty : Prop
  allRule46PeriodsAreCourtDays : Prop

def ValidImmovableSaleCompletion (s : ImmovableSaleCompletion) : Prop :=
  (s.judgeCancelsSaleAndOrdersResale →
    (s.purchaserDefaultsUnderConditions ∧ s.sheriffReportsDefaultToJudge ∧
      s.purchaserGivenNotice ∧ s.form21ANoticeAccompaniesReport ∧
      s.debtorNotifiedOfCancellation)) ∧
  (s.judgeAwardsPurchaserDefaultLoss →
    (s.creditorAppliesToRecoverPurchaserDefaultLoss ∧
      s.sheriffWrittenReportOfPurchaserLoss ∧
      s.purchaserGivenWrittenNoticeOfLossReport)) ∧
  (s.purchaserInPossession ∧ s.sheriffAppliesForEviction →
    s.affectedPersonsNotifiedOfEvictionApplication) ∧
  s.saleByPublicAuction ∧ s.propertySoldToHighestBidder ∧
  s.purchaseMoneyHeldInTrustUntilTransfer ∧
  s.transferAgainstPaymentAndPerformance ∧
  (s.transferRegistered →
    (s.planPreparedWithinTenDaysAfterTransferRegistration ∧
    (s.creditorCertifiesPostWritPaymentsBeforeDistributionPlan ∧
      s.planSentToRegistrarAndOtherSheriffs ∧
      s.partiesAndDebtorGivenFifteenDaysForInspection ∧
      s.executionCostsDeductedFirst ∧
      s.preferentCreditorsPaidInLegalPriority ∧
      s.otherWritCreditorsPaidInStatutoryPriority))) ∧
  (s.interestedPersonObjectsToPlan →
    (s.objectionNotifiedBeforeInspectionPeriodExpires ∧
      s.objectionParticularsServedOnSheriffAndInterestedParties ∧
      s.reviewBroughtWithinTenDaysAfterInspectionPeriod ∧
      s.reviewOnTenDaysNotice ∧ s.judgeConfirmsOrAmendsPlan)) ∧
  ((s.noObjectionToPlan ∨ s.partiesSignifyConcurrenceInPlan ∨
      s.judgeConfirmsOrAmendsPlan) ∧ s.conveyancerCertifiesTransfer →
    s.sheriffPaysOutAccordingToPlan) ∧
  ¬ s.sheriffOrRepresentativePurchasesProperty ∧
  s.allRule46PeriodsAreCourtDays

/-! ## Rule 48 — review of taxation -/

structure TaxationReviewTimetable where
  noticeWithinFifteenDaysAfterAllocatur : Prop
  taxingMasterCaseWithinTwentyDays : Prop
  partySubmissionsWithinFifteenDays : Prop
  taxingMasterReportWithinTwentyDays : Prop
  furtherSubmissionsWithinTenDays : Prop

def ValidTaxationReviewTimetable (t : TaxationReviewTimetable) : Prop :=
  t.noticeWithinFifteenDaysAfterAllocatur ∧
  t.taxingMasterCaseWithinTwentyDays ∧
  t.partySubmissionsWithinFifteenDays ∧
  t.taxingMasterReportWithinTwentyDays ∧
  t.furtherSubmissionsWithinTenDays



/-! ## Rule 8 — provisional sentence -/

structure ProvisionalSentenceSummons where
  claimEligibleForProvisionalSentence : Prop
  summonsSubstantiallyInForm3 : Prop
  daysFromServiceToAppearance : Nat
  supportingDocumentsAnnexedAndServed : Prop
  setDownBeforeNoonOnCourtDayButOne : Prop
  issuedByRegistrar : Prop
  rule17Subrules3And4AppliedMutatisMutandis : Prop

def ValidProvisionalSentenceSummons
    (s : ProvisionalSentenceSummons) : Prop :=
  s.claimEligibleForProvisionalSentence ∧
  s.summonsSubstantiallyInForm3 ∧
  s.daysFromServiceToAppearance ≥ 10 ∧
  s.supportingDocumentsAnnexedAndServed ∧
  s.setDownBeforeNoonOnCourtDayButOne ∧ s.issuedByRegistrar ∧
  s.rule17Subrules3And4AppliedMutatisMutandis

/-! Rule 8(2)–(5): issuance, annexures, set-down and defendant's response.
These are kept as separate obligations so the party bearing each procedural
step and its deadline remain explicit. -/

structure Rule8IssuanceAndDocuments where
  summonsIssuedByRegistrar : Prop
  rule17Subrules3And4AppliedMutatisMutandis : Prop
  everyFoundingDocumentCopied : Prop
  everyFoundingDocumentAnnexed : Prop
  documentsServedWithSummons : Prop

def ValidRule8IssuanceAndDocuments (p : Rule8IssuanceAndDocuments) : Prop :=
  p.summonsIssuedByRegistrar ∧
    p.rule17Subrules3And4AppliedMutatisMutandis ∧
    p.everyFoundingDocumentCopied ∧ p.everyFoundingDocumentAnnexed ∧
    p.documentsServedWithSummons

theorem rule8_3_requires_all_foundation_documents_served
    (p : Rule8IssuanceAndDocuments)
    (h : ValidRule8IssuanceAndDocuments p) :
    p.everyFoundingDocumentCopied ∧ p.everyFoundingDocumentAnnexed ∧
      p.documentsServedWithSummons := ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

structure Rule8PlaintiffSetDown where
  plaintiffSetsDownCase : Prop
  setDownBeforeNoonOnCourtDayButOne : Prop

def ValidRule8PlaintiffSetDown (s : Rule8PlaintiffSetDown) : Prop :=
  s.plaintiffSetsDownCase → s.setDownBeforeNoonOnCourtDayButOne

theorem rule8_4_setdown_deadline_binds_plaintiff
    (s : Rule8PlaintiffSetDown)
    (h : ValidRule8PlaintiffSetDown s)
    (hsetsDown : s.plaintiffSetsDownCase) :
    s.setDownBeforeNoonOnCourtDayButOne := h hsetsDown

structure Rule8DefendantResponse where
  defendantAppearsPersonallyOrThroughQualifiedLegalRepresentative : Prop
  defendantAdmitsOrDeniesLiability : Prop
  defendantDeliversDisputeAffidavit : Prop
  affidavitDeliveredByNoonOnCourtDayButOneBeforeAppearance : Prop
  plaintiffReceivesReasonableOpportunityToReply : Prop

def ValidRule8DefendantResponse (r : Rule8DefendantResponse) : Prop :=
  r.defendantAppearsPersonallyOrThroughQualifiedLegalRepresentative →
    (r.defendantAdmitsOrDeniesLiability ∧
      (r.defendantDeliversDisputeAffidavit →
        (r.affidavitDeliveredByNoonOnCourtDayButOneBeforeAppearance ∧
          r.plaintiffReceivesReasonableOpportunityToReply)))

theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity
    (r : Rule8DefendantResponse)
    (h : ValidRule8DefendantResponse r)
    (happears : r.defendantAppearsPersonallyOrThroughQualifiedLegalRepresentative)
    (haffidavit : r.defendantDeliversDisputeAffidavit) :
    r.affidavitDeliveredByNoonOnCourtDayButOneBeforeAppearance ∧
      r.plaintiffReceivesReasonableOpportunityToReply :=
  (h happears).2 haffidavit

structure ProvisionalSentenceDefence where
  defendantDisputesLiability : Prop
  affidavitDelivered : Prop
  affidavitDeliveredBeforeNoonOnCourtDayButOne : Prop
  plaintiffGivenReasonableOpportunityToReply : Prop

def ValidProvisionalSentenceDefence
    (d : ProvisionalSentenceDefence) : Prop :=
  d.defendantDisputesLiability →
    (d.affidavitDelivered →
      (d.affidavitDeliveredBeforeNoonOnCourtDayButOne ∧
        d.plaintiffGivenReasonableOpportunityToReply))

structure PrincipalCaseEntry where
  provisionalSentenceGranted : Prop
  amountAndTaxedCostsPaidOrSecurityNotFurnished : Prop
  defendantWishesToEnterPrincipalCase : Prop
  noticeWithinTwoMonths : Prop
  pleaWithinTenDaysAfterNotice : Prop
  plaintiffSecurityFurnished : Prop
  provisionalSentenceBecameFinalJudgment : Prop
  plaintiffSecurityLapsed : Prop

def MayEnterPrincipalCase (p : PrincipalCaseEntry) : Prop :=
  p.provisionalSentenceGranted ∧
    p.amountAndTaxedCostsPaidOrSecurityNotFurnished ∧
    p.defendantWishesToEnterPrincipalCase

def ValidPrincipalCaseEntry (p : PrincipalCaseEntry) : Prop :=
  (MayEnterPrincipalCase p →
    ((p.noticeWithinTwoMonths ∧ p.pleaWithinTenDaysAfterNotice) ∨
      p.provisionalSentenceBecameFinalJudgment)) ∧
  (p.provisionalSentenceGranted ∧
      (¬ p.noticeWithinTwoMonths ∨ ¬ p.pleaWithinTenDaysAfterNotice) →
    (p.provisionalSentenceBecameFinalJudgment ∧
      (p.plaintiffSecurityFurnished → p.plaintiffSecurityLapsed)))

/-! Rule 8(11): timely notice converts the summons to a combined summons;
failure of either prescribed step makes the provisional sentence final and
causes the plaintiff's security to lapse. -/

structure Rule8PrincipalCasePleadingSequence where
  provisionalSentenceGranted : Prop
  defendantEntitledAndWishesToEnter : Prop
  noticeDeliveredWithinTwoMonths : Prop
  summonsDeemedCombinedSummons : Prop
  pleaDeliveredWithinTenDaysAfterNotice : Prop
  provisionalSentenceIpsoFactoFinal : Prop
  plaintiffSecurityWasGiven : Prop
  plaintiffSecurityLapses : Prop

def ValidRule8PrincipalCasePleadingSequence
    (s : Rule8PrincipalCasePleadingSequence) : Prop :=
  (s.provisionalSentenceGranted ∧ s.defendantEntitledAndWishesToEnter →
    s.noticeDeliveredWithinTwoMonths →
      s.summonsDeemedCombinedSummons) ∧
  (s.provisionalSentenceGranted ∧ s.defendantEntitledAndWishesToEnter →
    s.noticeDeliveredWithinTwoMonths →
      (s.pleaDeliveredWithinTenDaysAfterNotice ∨
        s.provisionalSentenceIpsoFactoFinal)) ∧
  (s.provisionalSentenceGranted ∧
      (¬ s.noticeDeliveredWithinTwoMonths ∨
        (s.noticeDeliveredWithinTwoMonths ∧
          ¬ s.pleaDeliveredWithinTenDaysAfterNotice)) →
    (s.provisionalSentenceIpsoFactoFinal ∧
      (s.plaintiffSecurityWasGiven → s.plaintiffSecurityLapses)))

theorem rule8_11_timely_notice_deems_combined_summons
    (s : Rule8PrincipalCasePleadingSequence)
    (h : ValidRule8PrincipalCasePleadingSequence s)
    (hentry : s.provisionalSentenceGranted ∧
      s.defendantEntitledAndWishesToEnter)
    (hnotice : s.noticeDeliveredWithinTwoMonths) :
    s.summonsDeemedCombinedSummons :=
  h.1 hentry hnotice

theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final
    (s : Rule8PrincipalCasePleadingSequence)
    (h : ValidRule8PrincipalCasePleadingSequence s)
    (hfailure : s.provisionalSentenceGranted ∧
      (¬ s.noticeDeliveredWithinTwoMonths ∨
        (s.noticeDeliveredWithinTwoMonths ∧
          ¬ s.pleaDeliveredWithinTenDaysAfterNotice))) :
    s.provisionalSentenceIpsoFactoFinal ∧
      (s.plaintiffSecurityWasGiven → s.plaintiffSecurityLapses) :=
  h.2.2 hfailure



structure ProvisionalSentenceAdmission where
  defendantAdmitsLiabilityAtHearing : Prop
  signedAdmissionFiledWithRegistrar : Prop
  admissionWitnessedByDefendantAttorneyNotActingForOppositeParty : Prop
  unwitnessedAdmissionVerifiedByAffidavit : Prop

def ValidProvisionalSentenceAdmission
    (a : ProvisionalSentenceAdmission) : Prop :=
  a.signedAdmissionFiledWithRegistrar →
    (a.admissionWitnessedByDefendantAttorneyNotActingForOppositeParty ∨
      a.unwitnessedAdmissionVerifiedByAffidavit)

def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission
    (a : ProvisionalSentenceAdmission) : Prop :=
  a.defendantAdmitsLiabilityAtHearing ∨ a.signedAdmissionFiledWithRegistrar

theorem rule8_6_signed_admission_requires_witness_or_affidavit
    (a : ProvisionalSentenceAdmission)
    (h : ValidProvisionalSentenceAdmission a)
    (hsigned : a.signedAdmissionFiledWithRegistrar) :
    a.admissionWitnessedByDefendantAttorneyNotActingForOppositeParty ∨
      a.unwitnessedAdmissionVerifiedByAffidavit := h hsigned

theorem rule8_6_judgment_gateway_has_two_admission_routes
    (a : ProvisionalSentenceAdmission)
    (h : CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission a) :
    a.defendantAdmitsLiabilityAtHearing ∨
      a.signedAdmissionFiledWithRegistrar := h

def Rule8AdmissionJudgmentNormativeForce : NormativeForce := .discretionary

theorem rule8_6_judgment_power_is_discretionary :
    Rule8AdmissionJudgmentNormativeForce = .discretionary := rfl

structure ProvisionalSentenceSignatureEvidence where
  courtHearsOralEvidence : Prop
  authenticityOfDefendantOrAgentSignatureAtIssue : Prop
  authorityOfDefendantAgentAtIssue : Prop

def ValidProvisionalSentenceSignatureEvidence
    (e : ProvisionalSentenceSignatureEvidence) : Prop :=
  e.courtHearsOralEvidence →
    (e.authenticityOfDefendantOrAgentSignatureAtIssue ∨
      e.authorityOfDefendantAgentAtIssue)

/-- Rule 8(7) confers a judicial power, not a duty to hear oral evidence. -/
structure Rule8OralEvidenceDiscretion where
  authenticityOrAuthorityInIssue : Prop
  courtElectsToHearOralEvidence : Prop

def MayHearRule8OralEvidence (e : Rule8OralEvidenceDiscretion) : Prop :=
  e.authenticityOrAuthorityInIssue ∧ e.courtElectsToHearOralEvidence

def Rule8OralEvidenceNormativeForce : NormativeForce := .discretionary

theorem rule8_oral_evidence_power_is_discretionary :
    Rule8OralEvidenceNormativeForce = .discretionary := rfl

theorem rule8_oral_evidence_requires_relevant_issue
    (e : Rule8OralEvidenceDiscretion)
    (h : MayHearRule8OralEvidence e) :
    e.authenticityOrAuthorityInIssue := h.1

structure ProvisionalSentenceRefusal where
  courtRefusesProvisionalSentence : Prop
  courtOrdersPlea : Prop
  pleaOrderSpecifiesTime : Prop
  courtMakesCostsOrder : Prop
  costsOrderIsJust : Prop
  ordinaryPleadingAndTrialRulesApplyThereafter : Prop

def ValidProvisionalSentenceRefusal
    (r : ProvisionalSentenceRefusal) : Prop :=
  (r.courtRefusesProvisionalSentence →
    r.ordinaryPleadingAndTrialRulesApplyThereafter) ∧
  (r.courtOrdersPlea → r.pleaOrderSpecifiesTime) ∧
  (r.courtMakesCostsOrder → r.costsOrderIsJust)

def Rule8RefusalPleaOrderNormativeForce : NormativeForce := .discretionary
def Rule8RefusalCostsOrderNormativeForce : NormativeForce := .discretionary

theorem rule8_8_plea_order_power_is_discretionary :
    Rule8RefusalPleaOrderNormativeForce = .discretionary := rfl

theorem rule8_8_costs_order_power_is_discretionary :
    Rule8RefusalCostsOrderNormativeForce = .discretionary := rfl

structure ProvisionalSentenceRestitutionSecurity where
  defendantDemandsSecurity : Prop
  plaintiffFurnishesSecurity : Prop
  securitySatisfiesRegistrar : Prop
  judgmentAmountPaid : Prop

def ValidProvisionalSentenceRestitutionSecurity
    (s : ProvisionalSentenceRestitutionSecurity) : Prop :=
  s.defendantDemandsSecurity →
    (s.judgmentAmountPaid ∧ s.plaintiffFurnishesSecurity ∧
      s.securitySatisfiesRegistrar)

/-! ## Rule 8(9)–(10): restitution security and principal-case gateway

The two subrules create distinct conditions: security is furnished on demand
against payment of the judgment amount; entry into the principal case is
available only on payment of the judgment and taxed costs, or the plaintiff's
failure to furnish the demanded security. These predicates keep the alternative
routes explicit rather than compressing them into a single Boolean flag.
-/

structure Rule8RestitutionSecurityDemand where
  defendantDemandsSecurity : Prop
  judgmentAmountPaid : Prop
  plaintiffFurnishesSecurity : Prop
  securitySatisfiesRegistrar : Prop

def ValidRule8RestitutionSecurityDemand
    (s : Rule8RestitutionSecurityDemand) : Prop :=
  s.defendantDemandsSecurity →
    (s.judgmentAmountPaid ∧ s.plaintiffFurnishesSecurity ∧
      s.securitySatisfiesRegistrar)

theorem rule8_security_demand_requires_payment_and_registrar_satisfaction
    (s : Rule8RestitutionSecurityDemand)
    (h : ValidRule8RestitutionSecurityDemand s)
    (hdemand : s.defendantDemandsSecurity) :
    s.judgmentAmountPaid ∧ s.plaintiffFurnishesSecurity ∧
      s.securitySatisfiesRegistrar := h hdemand

structure Rule8PrincipalCaseGateway where
  provisionalSentenceGranted : Prop
  defendantWishesToEnterPrincipalCase : Prop
  judgmentAmountAndTaxedCostsPaid : Prop
  securityDemanded : Prop
  plaintiffFailedToFurnishSecurity : Prop

def MayEnterRule8PrincipalCase (p : Rule8PrincipalCaseGateway) : Prop :=
  p.provisionalSentenceGranted ∧ p.defendantWishesToEnterPrincipalCase ∧
    (p.judgmentAmountAndTaxedCostsPaid ∨
      (p.securityDemanded ∧ p.plaintiffFailedToFurnishSecurity))

theorem rule8_principal_case_requires_payment_or_security_default
    (p : Rule8PrincipalCaseGateway)
    (h : MayEnterRule8PrincipalCase p) :
    p.judgmentAmountAndTaxedCostsPaid ∨
      (p.securityDemanded ∧ p.plaintiffFailedToFurnishSecurity) :=
  h.2.2

theorem rule8_security_default_is_not_inferred_without_demand
    (p : Rule8PrincipalCaseGateway)
    (hnoDemand : ¬ p.securityDemanded) :
    ¬ (MayEnterRule8PrincipalCase p ∧
      ¬ p.judgmentAmountAndTaxedCostsPaid) := by
  intro h
  rcases h with ⟨hgate, hnotPaid⟩
  rcases hgate.2.2 with hpaid | ⟨hdemand, _⟩
  · exact hnotPaid hpaid
  · exact hnoDemand hdemand


/-! ## Rule 8 boundary checks

These examples are executable regression checks. They target the edges most
likely to be accidentally weakened when the clause predicates are refactored.
-/

example (p : Rule8PrincipalCaseGateway)
    (hnotPaid : ¬ p.judgmentAmountAndTaxedCostsPaid)
    (hnoDemand : ¬ p.securityDemanded) :
    ¬ MayEnterRule8PrincipalCase p := by
  intro h
  rcases h.2.2 with hpaid | ⟨hdemand, _⟩
  · exact hnotPaid hpaid
  · exact hnoDemand hdemand

example (s : Rule8PrincipalCasePleadingSequence)
    (h : ValidRule8PrincipalCasePleadingSequence s)
    (hgranted : s.provisionalSentenceGranted)
    (hnotice : s.noticeDeliveredWithinTwoMonths)
    (hnoPlea : ¬ s.pleaDeliveredWithinTenDaysAfterNotice) :
    s.provisionalSentenceIpsoFactoFinal ∧
      (s.plaintiffSecurityWasGiven → s.plaintiffSecurityLapses) :=
  h.2.2 ⟨hgranted, Or.inr ⟨hnotice, hnoPlea⟩⟩

example (s : Rule8PrincipalCasePleadingSequence)
    (h : ValidRule8PrincipalCasePleadingSequence s)
    (hgranted : s.provisionalSentenceGranted)
    (hnoNotice : ¬ s.noticeDeliveredWithinTwoMonths) :
    s.provisionalSentenceIpsoFactoFinal ∧
      (s.plaintiffSecurityWasGiven → s.plaintiffSecurityLapses) :=
  h.2.2 ⟨hgranted, Or.inl hnoNotice⟩

example (a : ProvisionalSentenceAdmission)
    (hsigned : a.signedAdmissionFiledWithRegistrar)
    (hnotWitnessed :
      ¬ a.admissionWitnessedByDefendantAttorneyNotActingForOppositeParty)
    (hnotVerified : ¬ a.unwitnessedAdmissionVerifiedByAffidavit) :
    ¬ ValidProvisionalSentenceAdmission a := by
  intro h
  rcases h hsigned with hwitnessed | hverified
  · exact hnotWitnessed hwitnessed
  · exact hnotVerified hverified

example (r : Rule8DefendantResponse)
    (h : ValidRule8DefendantResponse r)
    (happears : r.defendantAppearsPersonallyOrThroughQualifiedLegalRepresentative)
    (haffidavit : r.defendantDeliversDisputeAffidavit)
    (hlate : ¬ r.affidavitDeliveredByNoonOnCourtDayButOneBeforeAppearance) :
    False := by
  have htimely := (h happears).2 haffidavit
  exact hlate htimely.1

/-! ## Rule 11 — consolidation of actions -/

structure ActionConsolidation where
  separateActionsInstituted : Prop
  applicationByParty : Prop
  noticeToInterestedParties : Prop
  courtConsidersConsolidationConvenient : Prop

def MayConsolidateActions (c : ActionConsolidation) : Prop :=
  c.separateActionsInstituted ∧ c.applicationByParty ∧
  c.noticeToInterestedParties ∧ c.courtConsidersConsolidationConvenient

/-! ## Rule 12 — intervention -/

structure InterventionApplication where
  applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant : Prop
  noticeToAllParties : Prop
  applicationAtAnyStage : Prop

def MayApplyToIntervene (i : InterventionApplication) : Prop :=
  i.applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant ∧
  i.noticeToAllParties ∧ i.applicationAtAnyStage

/-! ## Rule 13 — third-party procedure -/

structure ThirdPartyNotice where
  contributionOrIndemnityClaim : Prop
  substantiallySameQuestionOrIssue : Prop
  noticeSubstantiallyInForm7 : Prop
  sheriffService : Prop
  claimAndReliefStated : Prop
  pleadingsCopyServedOnThirdParty : Prop
  copyFiledAndServedOnExistingParties : Prop
  beforeCloseOfPleadings : Prop
  courtLeaveAfterClose : Prop

def ValidThirdPartyNotice (n : ThirdPartyNotice) : Prop :=
  (n.contributionOrIndemnityClaim ∨ n.substantiallySameQuestionOrIssue) ∧
  n.noticeSubstantiallyInForm7 ∧ n.sheriffService ∧
  n.claimAndReliefStated ∧ n.pleadingsCopyServedOnThirdParty ∧
  n.copyFiledAndServedOnExistingParties ∧
  (n.beforeCloseOfPleadings ∨ n.courtLeaveAfterClose)

/-! ## Rule 14 — partnerships, firms and associations -/

inductive LitigantEntity
  | partnership
  | firm
  | association
  deriving DecidableEq, Repr

structure EntityProceeding where
  entity : LitigantEntity
  suesOrIsSuedInOwnName : Prop

def ValidEntityProceeding (p : EntityProceeding) : Prop :=
  p.suesOrIsSuedInOwnName

structure PartnerParticularsRequest where
  requestDelivered : Prop
  daysToResponse : Nat
  proprietorOrPartnerDetailsDelivered : Prop

def ValidPartnerParticularsResponse (p : PartnerParticularsRequest) : Prop :=
  p.requestDelivered →
    (p.daysToResponse ≤ 10 ∧ p.proprietorOrPartnerDetailsDelivered)

/-! ## Rule 16 — representation and change of attorney -/

structure AttorneyRepresentationNotice where
  attorneyActsForParty : Prop
  otherPartiesNotified : Prop
  serviceAddressSupplied : Prop

def ValidAttorneyRepresentationNotice
    (n : AttorneyRepresentationNotice) : Prop :=
  n.attorneyActsForParty →
    (n.otherPartiesNotified ∧ n.serviceAddressSupplied)

structure AttorneyWithdrawal where
  attorneyCeasesToAct : Prop
  partyNotified : Prop
  registrarAndOtherPartiesNotified : Prop
  daysForFormerClientToAppointAddress : Nat
  newAddressNotified : Prop

def ValidAttorneyWithdrawal (w : AttorneyWithdrawal) : Prop :=
  w.attorneyCeasesToAct →
    (w.partyNotified ∧ w.registrarAndOtherPartiesNotified ∧
      w.daysForFormerClientToAppointAddress ≤ 10 ∧ w.newAddressNotified)

/-! ## Rule 16A — amicus curiae -/

structure ConstitutionalIssueNotice where
  constitutionalIssueRaised : Prop
  registrarNotifiedWhenPleadingOrAffidavitFiled : Prop
  issueClearlyAndSuccinctlyDescribed : Prop
  placedOnNoticeBoard : Prop
  daysOnNoticeBoard : Nat

def ValidConstitutionalIssueNotice
    (n : ConstitutionalIssueNotice) : Prop :=
  n.constitutionalIssueRaised →
    (n.registrarNotifiedWhenPleadingOrAffidavitFiled ∧
      n.issueClearlyAndSuccinctlyDescribed ∧ n.placedOnNoticeBoard ∧
      n.daysOnNoticeBoard = 20)

structure AmicusConsentAdmission where
  interestedParty : Prop
  writtenConsentOfAllParties : Prop
  daysFromFirstConstitutionalPleading : Nat
  consentObtainedWithinTwentyDays : Prop
  consentLodgedWithinFiveDays : Prop

def ValidAmicusConsentAdmission (a : AmicusConsentAdmission) : Prop :=
  a.interestedParty ∧ a.writtenConsentOfAllParties ∧
  a.daysFromFirstConstitutionalPleading ≤ 20 ∧
  a.consentObtainedWithinTwentyDays ∧ a.consentLodgedWithinFiveDays

structure AmicusApplicationWithoutConsent where
  interestedParty : Prop
  consentNotObtained : Prop
  daysAfterExpiryOfConsentPeriod : Nat
  interestAndSubmissionsStated : Prop
  servedOnAllParties : Prop

def ValidAmicusApplicationWithoutConsent
    (a : AmicusApplicationWithoutConsent) : Prop :=
  a.interestedParty ∧ a.consentNotObtained ∧
  a.daysAfterExpiryOfConsentPeriod ≤ 5 ∧
  a.interestAndSubmissionsStated ∧ a.servedOnAllParties


/-! ## Rules 30 and 30A — judicial remedies and procedural consequences

These models distinguish the procedural gateway from the court's discretionary
choice of remedy. They do not turn a judicial power into an automatic sanction.
Source: Rule 30(2)–(4) and Rule 30A(1)–(2) of the supplied consolidation.
-/

structure Rule30ApplicationNotice where
  noticeToAllParties : Prop
  particularsOfIrregularitySpecified : Prop

def ValidRule30ApplicationNotice (n : Rule30ApplicationNotice) : Prop :=
  n.noticeToAllParties ∧ n.particularsOfIrregularitySpecified

structure Rule30HearingOutcome where
  courtConsidersStepIrregularOrImproper : Prop
  stepSetAsideInWholeOrPart : Prop
  leaveToAmendGranted : Prop
  otherAppropriateOrderMade : Prop

def ValidRule30HearingOutcome (o : Rule30HearingOutcome) : Prop :=
  (o.stepSetAsideInWholeOrPart → o.courtConsidersStepIrregularOrImproper) ∧
  (o.leaveToAmendGranted → o.courtConsidersStepIrregularOrImproper) ∧
  (o.otherAppropriateOrderMade → o.courtConsidersStepIrregularOrImproper)

theorem rule30_set_aside_requires_finding_of_irregularity
    (o : Rule30HearingOutcome)
    (h : ValidRule30HearingOutcome o)
    (hset : o.stepSetAsideInWholeOrPart) :
    o.courtConsidersStepIrregularOrImproper := h.1 hset

structure Rule30OrderCompliance where
  courtOrderMade : Prop
  orderCompliedWith : Prop
  furtherStepTaken : Prop
  applicationForExtensionToComply : Prop

def ValidRule30OrderCompliance (c : Rule30OrderCompliance) : Prop :=
  (c.courtOrderMade ∧ c.furtherStepTaken ∧ ¬ c.orderCompliedWith) →
    c.applicationForExtensionToComply

theorem rule30_further_step_before_compliance_requires_extension_application
    (c : Rule30OrderCompliance)
    (h : ValidRule30OrderCompliance c)
    (horder : c.courtOrderMade)
    (hstep : c.furtherStepTaken)
    (hunpaid : ¬ c.orderCompliedWith) :
    c.applicationForExtensionToComply := h ⟨horder, hstep, hunpaid⟩

structure Rule30ADefaultNotice where
  failureToComplyWithRuleRequestOrNotice : Prop
  failureToComplyWithCourtOrderOrDirection : Prop
  noticeOfIntentionToApplyDelivered : Prop
  daysElapsedAfterDelivery : Nat

def ValidRule30ADefaultNotice (n : Rule30ADefaultNotice) : Prop :=
  (n.failureToComplyWithRuleRequestOrNotice ∨
    n.failureToComplyWithCourtOrderOrDirection) ∧
  n.noticeOfIntentionToApplyDelivered ∧
  n.daysElapsedAfterDelivery ≥ 10

theorem rule30A_application_gateway_requires_ten_elapsed_days
    (n : Rule30ADefaultNotice)
    (h : ValidRule30ADefaultNotice n) :
    n.daysElapsedAfterDelivery ≥ 10 := h.2.2

inductive Rule30ARelief
  | compliance
  | strikeOutClaimOrDefence
  | otherAppropriateOrder
  deriving DecidableEq, Repr

structure Rule30AApplicationOutcome where
  validDefaultNotice : Prop
  defaultRemainsAfterTenDayPeriod : Prop
  applicationOnNotice : Prop
  courtMakesOrder : Prop
  relief : Rule30ARelief

def ValidRule30AApplicationOutcome (o : Rule30AApplicationOutcome) : Prop :=
  o.courtMakesOrder →
    (o.validDefaultNotice ∧ o.defaultRemainsAfterTenDayPeriod ∧
      o.applicationOnNotice)

theorem rule30A_court_order_requires_valid_notice_and_continuing_default
    (o : Rule30AApplicationOutcome)
    (h : ValidRule30AApplicationOutcome o)
    (horder : o.courtMakesOrder) :
    o.validDefaultNotice ∧ o.defaultRemainsAfterTenDayPeriod ∧
      o.applicationOnNotice := h horder


/-! ## 2025 e-Justice amendments — Rules 1, 1A and 1B
Source: GN R.6975, GG 53897, effective 30 January 2026.
-/
inductive CourtFilingChannel
  | conventional
  | eJustice
  deriving DecidableEq, Repr

/-- The six application areas enumerated by Rule 1B(1). -/
inductive EJusticeActivity
  | issueSummonsesAndApplications
  | serviceDocumentsSubjectToSubrule17
  | filingDocumentsAndLodgingRecords
  | hearingCasesAsProvidedByRules
  | electronicCourtFileAccess
  | appealsAndReviews
  deriving DecidableEq, Repr

def eJusticeActivities : List EJusticeActivity :=
  [ .issueSummonsesAndApplications
  , .serviceDocumentsSubjectToSubrule17
  , .filingDocumentsAndLodgingRecords
  , .hearingCasesAsProvidedByRules
  , .electronicCourtFileAccess
  , .appealsAndReviews
  ]

theorem rule1b_application_scope_has_six_enumerated_activities :
    eJusticeActivities.length = 6 := by decide

theorem rule1b_application_scope_has_no_duplicate_activities :
    eJusticeActivities.Nodup := by decide

structure EJusticeCourtContext where
  systemOperationalInCourt : Prop
  caseCommencedBeforeSystem : Prop
  partiesAgreeToEJustice : Prop
  presidingJudgeDirectsEJustice : Prop

def EJusticeAppliesByDefault (c : EJusticeCourtContext) : Prop :=
  c.systemOperationalInCourt

def ValidChannelForExistingCase
    (c : EJusticeCourtContext) (channel : CourtFilingChannel) : Prop :=
  (c.systemOperationalInCourt →
    ((¬ c.caseCommencedBeforeSystem ∧ channel = .eJustice) ∨
      (c.caseCommencedBeforeSystem ∧
        (channel = .conventional ∨
          (channel = .eJustice ∧
            (c.partiesAgreeToEJustice ∨ c.presidingJudgeDirectsEJustice)))))) ∧
  (¬ c.systemOperationalInCourt → channel = .conventional)

theorem ejustice_operational_court_requires_ejustice_for_new_cases
    (c : EJusticeCourtContext) (channel : CourtFilingChannel)
    (hOperational : c.systemOperationalInCourt)
    (hNewCase : ¬ c.caseCommencedBeforeSystem)
    (hValid : ValidChannelForExistingCase c channel) :
    channel = .eJustice := by
  rcases hValid.1 hOperational with hNew | hLegacy
  · exact hNew.2
  · exact False.elim (hNewCase hLegacy.1)

theorem ejustice_legacy_case_may_remain_conventional
    (c : EJusticeCourtContext) (hOperational : c.systemOperationalInCourt)
    (hLegacy : c.caseCommencedBeforeSystem) :
    ValidChannelForExistingCase c .conventional := by
  constructor
  · intro _
    exact Or.inr ⟨hLegacy, Or.inl rfl⟩
  · intro h
    exact False.elim (h hOperational)

theorem ejustice_legacy_case_requires_agreement_or_judicial_direction
    (c : EJusticeCourtContext) (hOperational : c.systemOperationalInCourt)
    (hLegacy : c.caseCommencedBeforeSystem)
    (hValid : ValidChannelForExistingCase c .eJustice) :
    c.partiesAgreeToEJustice ∨ c.presidingJudgeDirectsEJustice := by
  rcases hValid.1 hOperational with hNew | hOld
  · exact False.elim (hNew.1 hLegacy)
  · rcases hOld.2 with hConventional | hElectronic
    · cases hConventional
    · exact hElectronic.2

/-! Rule 1B(10)(b): where a pre-existing case is moved to e-Justice by party
agreement or judicial direction, each party scans hard-copy documents to PDF
and uploads them to the system. -/
structure EJusticeLegacyCaseTransition2026 where
  context : EJusticeCourtContext
  hardCopiesScannedAndConvertedToPDF : Prop
  hardCopiesUploadedToEJustice : Prop

def ValidEJusticeLegacyCaseTransition2026
    (t : EJusticeLegacyCaseTransition2026) : Prop :=
  (t.context.caseCommencedBeforeSystem ∧
    (t.context.partiesAgreeToEJustice ∨
      t.context.presidingJudgeDirectsEJustice)) →
    (t.hardCopiesScannedAndConvertedToPDF ∧
      t.hardCopiesUploadedToEJustice)

theorem ejustice_legacy_case_migration_requires_scan_and_upload
    (t : EJusticeLegacyCaseTransition2026)
    (h : ValidEJusticeLegacyCaseTransition2026 t)
    (hLegacy : t.context.caseCommencedBeforeSystem)
    (hTransition : t.context.partiesAgreeToEJustice ∨
      t.context.presidingJudgeDirectsEJustice) :
    t.hardCopiesScannedAndConvertedToPDF ∧
      t.hardCopiesUploadedToEJustice :=
  h ⟨hLegacy, hTransition⟩


structure EJusticeServiceContext where
  servingPartyRegistered : Prop
  recipientRegistered : Prop
  sheriffService : Prop
  courtOrdersOtherMethod : Prop
  eJusticeService : Prop
  conventionalService : Prop
  proofOfConventionalServiceFiledWithRegistrarOrServiceDeskSimultaneouslyWithOriginal : Prop

/-- GN R.6975 Rule 1B(17): the conventional-method fallback for a
    non-registered party applies only to service other than service by sheriff.
    Rule 1B(17)(a) separately exempts sheriff service and court-ordered methods
    from the mandatory e-Justice route when both parties are registered. -/
def ValidEJusticeService (s : EJusticeServiceContext) : Prop :=
  (s.servingPartyRegistered ∧ s.recipientRegistered ∧
      ¬ s.sheriffService ∧ ¬ s.courtOrdersOtherMethod →
        s.eJusticeService) ∧
    (¬ (s.servingPartyRegistered ∧ s.recipientRegistered) ∧
      ¬ s.sheriffService →
        (s.conventionalService ∧
          s.proofOfConventionalServiceFiledWithRegistrarOrServiceDeskSimultaneouslyWithOriginal))

theorem registered_user_service_uses_ejustice_unless_exception
    (s : EJusticeServiceContext)
    (h : ValidEJusticeService s)
    (hboth : s.servingPartyRegistered ∧ s.recipientRegistered)
    (hsheriff : ¬ s.sheriffService)
    (hnoOrder : ¬ s.courtOrdersOtherMethod) :
    s.eJusticeService := h.1 ⟨hboth.1, hboth.2, hsheriff, hnoOrder⟩

theorem non_registered_party_service_uses_conventional_method_unless_sheriff
    (s : EJusticeServiceContext)
    (h : ValidEJusticeService s)
    (hnotBoth : ¬ (s.servingPartyRegistered ∧ s.recipientRegistered))
    (hsheriff : ¬ s.sheriffService) :
    s.conventionalService ∧
      s.proofOfConventionalServiceFiledWithRegistrarOrServiceDeskSimultaneouslyWithOriginal :=
  h.2 ⟨hnotBoth, hsheriff⟩

/-- A sheriff-served document is not forced into the conventional fallback
    merely because one or both parties are not registered users. -/
theorem ejustice_sheriff_service_is_exempt_from_channel_fallback :
    ValidEJusticeService
      { servingPartyRegistered := False
        recipientRegistered := False
        sheriffService := True
        courtOrdersOtherMethod := False
        eJusticeService := False
        conventionalService := False
        proofOfConventionalServiceFiledWithRegistrarOrServiceDeskSimultaneouslyWithOriginal := False } := by
  simp [ValidEJusticeService]

theorem rule1b_conventional_fallback_requires_simultaneous_proof
    (s : EJusticeServiceContext)
    (h : ValidEJusticeService s)
    (hnotBoth : ¬ (s.servingPartyRegistered ∧ s.recipientRegistered))
    (hsheriff : ¬ s.sheriffService) :
    s.proofOfConventionalServiceFiledWithRegistrarOrServiceDeskSimultaneouslyWithOriginal :=
  (h.2 ⟨hnotBoth, hsheriff⟩).2



structure Rule49LeaveApplication2026 where
  applicationMade : Prop
  leaveRequestedAtTimeOfJudgmentOrOrder : Prop
  groundsForLeaveStatedAtTimeOfJudgmentOrOrder : Prop
  groundsForLeaveStatedWithApplication : Prop
  daysFromOrderToApplication : Nat
  reasonsDeliveredLater : Bool
  daysFromReasonsToApplication : Nat
  goodCauseExtensionGranted : Prop

/-- Rule 49(1)(b), as substituted by GN R.6975/2025: an application not made
    at the time of judgment/order must state its grounds and be made within
    15 days of the order, or within 15 days after later-delivered reasons;
    the court may extend either 15-day period on good cause. -/
def ValidRule49LeaveApplication2026
    (a : Rule49LeaveApplication2026) : Prop :=
  a.applicationMade →
    ((a.leaveRequestedAtTimeOfJudgmentOrOrder →
        a.groundsForLeaveStatedAtTimeOfJudgmentOrOrder) ∧
      (¬ a.leaveRequestedAtTimeOfJudgmentOrOrder →
        (a.groundsForLeaveStatedWithApplication ∧
          (if a.reasonsDeliveredLater then
            a.daysFromReasonsToApplication ≤ 15 ∨ a.goodCauseExtensionGranted
          else
            a.daysFromOrderToApplication ≤ 15 ∨ a.goodCauseExtensionGranted))))

theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route
    (a : Rule49LeaveApplication2026)
    (h : ValidRule49LeaveApplication2026 a)
    (hMade : a.applicationMade) :
    (a.leaveRequestedAtTimeOfJudgmentOrOrder →
        a.groundsForLeaveStatedAtTimeOfJudgmentOrOrder) ∧
      (¬ a.leaveRequestedAtTimeOfJudgmentOrOrder →
        (a.groundsForLeaveStatedWithApplication ∧
          (if a.reasonsDeliveredLater then
            a.daysFromReasonsToApplication ≤ 15 ∨ a.goodCauseExtensionGranted
          else
            a.daysFromOrderToApplication ≤ 15 ∨ a.goodCauseExtensionGranted))) :=
  h hMade

/-! Rule 49(1)(c): where the court declares that reasons will be furnished
    on application, the request for reasons is due within 10 days. Rule 27(3)
    may separately condone non-compliance; that relief must not be mistaken
    for automatic enlargement of the Rule 49 period. -/
structure Rule49ReasonsRequest2026 where
  courtDeclaredReasonsFurnishedOnApplication : Prop
  applicationForReasonsDelivered : Prop
  daysFromOrderToReasonsRequest : Nat
  rule27Condonation : ExtensionOrCondonation

def ValidRule49ReasonsRequest2026
    (r : Rule49ReasonsRequest2026) : Prop :=
  r.courtDeclaredReasonsFurnishedOnApplication →
    (r.applicationForReasonsDelivered ∧
      (r.daysFromOrderToReasonsRequest ≤ 10 ∨
        ValidExtensionOrCondonation r.rule27Condonation))

theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation
    (r : Rule49ReasonsRequest2026)
    (h : ValidRule49ReasonsRequest2026 r)
    (hDeclared : r.courtDeclaredReasonsFurnishedOnApplication) :
    r.applicationForReasonsDelivered ∧
      (r.daysFromOrderToReasonsRequest ≤ 10 ∨
        ValidExtensionOrCondonation r.rule27Condonation) :=
  h hDeclared






/-! ## Rule 30 — explicit challenge timetable
Source: Rule 30(2) of the supplied 4 July 2025 consolidation. These are
separate elapsed-day limits; this predicate does not decide whether a
calendar-day, court-day or holiday adjustment applies.
-/
structure Rule30ChallengeTimeline where
  applicantTookKnowingFurtherStep : Prop
  writtenNoticeDelivered : Prop
  daysFromKnowledgeToWrittenNotice : Nat
  daysOpponentAllowedToRemoveCause : Nat
  applicationDelivered : Prop
  daysFromExpiryOfCurePeriodToApplication : Nat

def ValidRule30ChallengeTimeline (t : Rule30ChallengeTimeline) : Prop :=
  ¬ t.applicantTookKnowingFurtherStep ∧
  t.writtenNoticeDelivered ∧
  t.daysFromKnowledgeToWrittenNotice ≤ 10 ∧
  t.daysOpponentAllowedToRemoveCause ≥ 10 ∧
  t.applicationDelivered ∧
  t.daysFromExpiryOfCurePeriodToApplication ≥ 1 ∧
  t.daysFromExpiryOfCurePeriodToApplication ≤ 15

theorem rule30_challenge_requires_three_numeric_time_limits
    (t : Rule30ChallengeTimeline)
    (h : ValidRule30ChallengeTimeline t) :
    t.daysFromKnowledgeToWrittenNotice ≤ 10 ∧
    t.daysOpponentAllowedToRemoveCause ≥ 10 ∧
    t.daysFromExpiryOfCurePeriodToApplication ≥ 1 ∧
    t.daysFromExpiryOfCurePeriodToApplication ≤ 15 := by
  rcases h with ⟨_, _, hNotice, hCure, _, hAfter, hWithin⟩
  exact ⟨hNotice, hCure, hAfter, hWithin⟩


/-! Rule 30(2) date-level deadline model.
The three periods are represented as court-day counts under Rule 1. The next-court-day adjustment remains an explicit resolver policy; it does not convert a court-day count into calendar days.
-/

def rule30CourtDayDeadlineSpecification (amount : Nat)
    (triggerDescription : String) : DeadlineSpecification :=
  { authority := { number := 30, subrule := some 2 }
    requirement := { amount := amount, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := triggerDescription
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule30NoticeDeadlineSpecification : DeadlineSpecification :=
  rule30CourtDayDeadlineSpecification 10
    "date applicant became aware of the irregularity"

def rule30CurePeriodSpecification : DeadlineSpecification :=
  rule30CourtDayDeadlineSpecification 10
    "date written notice of irregularity was delivered"

def rule30ApplicationWindowSpecification : DeadlineSpecification :=
  rule30CourtDayDeadlineSpecification 15
    "expiry of the ten-day cure period"

def rule30NoticeExpiry (knowledgeDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule30NoticeDeadlineSpecification
    knowledgeDate 20 .nextCourtDay 15

def rule30CureExpiry (noticeDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule30CurePeriodSpecification
    noticeDate 20 .nextCourtDay 15

def rule30ApplicationExpiry (noticeDate : GregorianDate) : Option GregorianDate := do
  let cureExpiry ← rule30CureExpiry noticeDate
  resolveSouthAfricanDeadlineExpiry rule30ApplicationWindowSpecification
    cureExpiry 25 .nextCourtDay 15

def gregorianDateOnOrBefore (left right : GregorianDate) : Bool :=
  match gregorianOrdinal left, gregorianOrdinal right with
  | some l, some r => l ≤ r
  | _, _ => false

def gregorianDateStrictlyAfter (left right : GregorianDate) : Bool :=
  match gregorianOrdinal left, gregorianOrdinal right with
  | some l, some r => r < l
  | _, _ => false

structure Rule30ChallengeDates where
  applicantTookKnowingFurtherStep : Bool
  writtenNoticeDelivered : Bool
  applicationDelivered : Bool
  knowledgeDate : GregorianDate
  noticeDate : GregorianDate
  applicationDate : GregorianDate
  deriving DecidableEq, Repr

def ValidRule30ChallengeDates (t : Rule30ChallengeDates) : Bool :=
  !t.applicantTookKnowingFurtherStep &&
    t.writtenNoticeDelivered &&
    t.applicationDelivered &&
    gregorianDateOnOrBefore t.knowledgeDate t.noticeDate &&
    match rule30NoticeExpiry t.knowledgeDate with
    | none => false
    | some noticeDeadline =>
        gregorianDateOnOrBefore t.noticeDate noticeDeadline &&
          match rule30CureExpiry t.noticeDate with
          | none => false
          | some cureExpiry =>
              gregorianDateStrictlyAfter t.applicationDate cureExpiry &&
                match rule30ApplicationExpiry t.noticeDate with
                | none => false
                | some applicationDeadline =>
                    gregorianDateOnOrBefore t.applicationDate applicationDeadline

theorem rule30_notice_expiry_uses_ten_court_days :
    rule30NoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule30_cure_expiry_counts_ten_court_days :
    rule30CureExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule30_application_expiry_counts_fifteen_court_days_after_cure :
    rule30ApplicationExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 5, day := 14 } := by native_decide

theorem rule30_date_timeline_accepts_last_day_of_application_window :
    ValidRule30ChallengeDates
      { applicantTookKnowingFurtherStep := false
        writtenNoticeDelivered := true
        applicationDelivered := true
        knowledgeDate := { year := 2026, month := 3, day := 20 }
        noticeDate := { year := 2026, month := 4, day := 7 }
        applicationDate := { year := 2026, month := 5, day := 14 } } = true := by native_decide

theorem rule30_date_timeline_rejects_late_notice :
    ValidRule30ChallengeDates
      { applicantTookKnowingFurtherStep := false
        writtenNoticeDelivered := true
        applicationDelivered := true
        knowledgeDate := { year := 2026, month := 3, day := 20 }
        noticeDate := { year := 2026, month := 4, day := 8 }
        applicationDate := { year := 2026, month := 5, day := 14 } } = false := by native_decide

theorem rule30_date_timeline_rejects_application_after_window :
    ValidRule30ChallengeDates
      { applicantTookKnowingFurtherStep := false
        writtenNoticeDelivered := true
        applicationDelivered := true
        knowledgeDate := { year := 2026, month := 3, day := 20 }
        noticeDate := { year := 2026, month := 4, day := 7 }
        applicationDate := { year := 2026, month := 5, day := 15 } } = false := by native_decide

theorem rule30_christmas_trigger_counts_ten_court_days :
    rule30NoticeExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2026, month := 12, day := 31 } := by native_decide





def ruleCourtDayDeadlineSpecification (ruleNumber subrule amount : Nat)
    (triggerDescription : String) : DeadlineSpecification :=
  { authority := { number := ruleNumber, subrule := some subrule }
    requirement := { amount := amount, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := triggerDescription
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

/-! ## Rule 1B exact-hour and court-day deadlines
GN R.6975, Rule 1B(2)(c) and 1B(14)(b)(i)–(ii), effective 30 January 2026.
The 24-hour and 48-hour periods are elapsed-hour periods; the one-day
resubmission period uses Rule 1's default court-day computation.
-/

def eJusticeContactUpdateDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 1, suffix := "B", subrule := some 2 }
    requirement := { amount := 24, unit := .hours, startsAfterTrigger := true }
    triggerDescription := "time the registered user's contact information changes"
    excludedDays := []
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def eJusticeRejectionNoticeDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 1, suffix := "B", subrule := some 14 }
    requirement := { amount := 48, unit := .hours, startsAfterTrigger := true }
    triggerDescription := "time the registrar rejects the non-compliant filing"
    excludedDays := []
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def eJusticeCorrectedResubmissionDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 1, suffix := "B", subrule := some 14 }
    requirement := { amount := 1, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := "date the party receives notice of rejection"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def eJusticeContactUpdateExpiry (changedAt : GregorianDateTime) :
    Option GregorianDateTime :=
  resolveSouthAfricanDateTimeDeadline eJusticeContactUpdateDeadlineSpecification changedAt

def eJusticeRejectionNoticeExpiry (rejectedAt : GregorianDateTime) :
    Option GregorianDateTime :=
  resolveSouthAfricanDateTimeDeadline eJusticeRejectionNoticeDeadlineSpecification rejectedAt

def eJusticeCorrectedResubmissionExpiry (rejectionNoticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry eJusticeCorrectedResubmissionDeadlineSpecification
    rejectionNoticeDate 5 .nextCourtDay 5

theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours :
    eJusticeContactUpdateExpiry
      { date := { year := 2026, month := 12, day := 24 }, hour := 16, minute := 30 } =
      some { date := { year := 2026, month := 12, day := 25 }, hour := 16, minute := 30 } := by decide

theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours :
    eJusticeRejectionNoticeExpiry
      { date := { year := 2026, month := 12, day := 24 }, hour := 16, minute := 30 } =
      some { date := { year := 2026, month := 12, day := 26 }, hour := 16, minute := 30 } := by decide

theorem ejustice_one_day_resubmission_uses_rule1_court_day :
    eJusticeCorrectedResubmissionExpiry { year := 2026, month := 12, day := 24 } =
      some { year := 2026, month := 12, day := 28 } := by native_decide

/-! ## Rule 6 seasonal exclusions and application dates
Rule 6(5)(b)(iii)(aa) excludes 21 December through 7 January from the
period allowed for notice of intention to oppose and delivery of affidavits.
The same exclusion does not apply to the minimum hearing notice period.
-/

def isRule6SeasonalExclusionDate (date : GregorianDate) : Bool :=
  (date.month == 12 && decide (21 ≤ date.day)) ||
    (date.month == 1 && decide (date.day ≤ 7))

def rule6SeasonalExclusionDatesBetween
    (startDate finishDate : GregorianDate) : List GregorianDate :=
  match southAfricanDatedCalendar startDate finishDate with
  | none => []
  | some entries =>
      (entries.filter (fun entry => isRule6SeasonalExclusionDate entry.date)).map
        DatedCourtCalendarDay.date

def rule6SeasonalExclusionDatesForSearch
    (triggerDate : GregorianDate) (searchFuel adjustmentFuel : Nat) :
    List GregorianDate :=
  match addGregorianDays triggerDate (searchFuel + adjustmentFuel) with
  | none => []
  | some finishDate => rule6SeasonalExclusionDatesBetween triggerDate finishDate

def rule6CourtDayDeadlineSpecification
    (subrule amount : Nat) (triggerDescription : String) : DeadlineSpecification :=
  { authority := { number := 6, subrule := some subrule }
    requirement := { amount := amount, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := triggerDescription
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule6NoticeToOpposeDeadlineSpecification : DeadlineSpecification :=
  rule6CourtDayDeadlineSpecification 5 10
    "date notice of motion is served on respondent"

def rule6MinimumHearingNoticeSpecification : DeadlineSpecification :=
  rule6CourtDayDeadlineSpecification 5 10
    "date notice of motion is served on respondent"

def rule6AnsweringAffidavitDeadlineSpecification : DeadlineSpecification :=
  rule6CourtDayDeadlineSpecification 5 15
    "date respondent gives notice of intention to oppose"

def rule6SetDownApplicationDeadlineSpecification : DeadlineSpecification :=
  rule6CourtDayDeadlineSpecification 5 5
    "expiry of the applicable affidavit or notice period under Rule 6(5)(f)"

def rule6SetDownApplicationExpiry (triggerDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6SetDownApplicationDeadlineSpecification
    triggerDate 15 .nextCourtDay 5

def rule6ReplyingAffidavitDeadlineSpecification : DeadlineSpecification :=
  rule6CourtDayDeadlineSpecification 5 10
    "date answering affidavit and documents are served on applicant"

def rule6SeasonalDeadlineExpiry (spec : DeadlineSpecification)
    (triggerDate : GregorianDate) : Option GregorianDate :=
  let searchFuel := 60
  let adjustmentFuel := 10
  resolveSouthAfricanDeadlineExpiry spec triggerDate searchFuel .nextCourtDay
    adjustmentFuel
    (rule6SeasonalExclusionDatesForSearch triggerDate searchFuel adjustmentFuel)

def rule6MinimumHearingDate (serviceDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6MinimumHearingNoticeSpecification
    serviceDate 30 .nextCourtDay 10

def rule6NoticeToOpposeExpiry (serviceDate : GregorianDate) : Option GregorianDate :=
  rule6SeasonalDeadlineExpiry rule6NoticeToOpposeDeadlineSpecification serviceDate

def rule6AnsweringAffidavitExpiry (oppositionNoticeDate : GregorianDate) :
    Option GregorianDate :=
  rule6SeasonalDeadlineExpiry rule6AnsweringAffidavitDeadlineSpecification
    oppositionNoticeDate

def rule6ReplyingAffidavitExpiry (answeringAffidavitServiceDate : GregorianDate) :
    Option GregorianDate :=
  rule6SeasonalDeadlineExpiry rule6ReplyingAffidavitDeadlineSpecification
    answeringAffidavitServiceDate

theorem rule6_seasonal_exclusion_covers_21_december_through_7_january :
    isRule6SeasonalExclusionDate { year := 2026, month := 12, day := 21 } = true ∧
      isRule6SeasonalExclusionDate { year := 2027, month := 1, day := 7 } = true ∧
      isRule6SeasonalExclusionDate { year := 2027, month := 1, day := 8 } = false := by decide

theorem rule6_notice_to_oppose_excludes_year_end_period :
    rule6NoticeToOpposeExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2027, month := 1, day := 19 } := by native_decide

theorem rule6_answering_affidavit_excludes_year_end_period :
    rule6AnsweringAffidavitExpiry { year := 2026, month := 12, day := 18 } =
      some { year := 2027, month := 1, day := 28 } := by native_decide

theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable :
    rule6ReplyingAffidavitExpiry { year := 2027, month := 1, day := 15 } =
      some { year := 2027, month := 1, day := 29 } := by native_decide

theorem rule6_setdown_allocation_application_has_five_court_days :
    rule6SetDownApplicationExpiry { year := 2027, month := 1, day := 28 } =
      some { year := 2027, month := 2, day := 4 } := by native_decide

theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion :
    rule6MinimumHearingDate { year := 2026, month := 12, day := 15 } =
      some { year := 2026, month := 12, day := 31 } := by native_decide

/-! Rule 49(6) date-level appeal set-down windows. The respondent's
10-court-day period begins only after expiry of the appellant's 60-court-day
period, unlike Rule 50(4)(b)'s earlier respondent fallback.
-/

/-! ## Rules 17, 26, 35, 43 and 58 date deadlines
All unqualified periods expressed in days use Rule 1 court days. Rule 26 has
its own 16 December–15 January non-counting period for pleadings.
-/

def rule17CombinedSummonsPleadingDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 17 1 20
    "date notice of intention to defend is delivered"

def rule17CombinedSummonsPleadingExpiry (noticeOfDefenceDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule17CombinedSummonsPleadingDeadlineSpecification
    noticeOfDefenceDate 45 .nextCourtDay 10

def isRule26SeasonalExclusionDate (date : GregorianDate) : Bool :=
  (date.month == 12 && decide (16 ≤ date.day)) ||
    (date.month == 1 && decide (date.day ≤ 15))

def rule26SeasonalExclusionDatesBetween
    (startDate finishDate : GregorianDate) : List GregorianDate :=
  match southAfricanDatedCalendar startDate finishDate with
  | none => []
  | some entries =>
      (entries.filter (fun entry => isRule26SeasonalExclusionDate entry.date)).map
        DatedCourtCalendarDay.date

def rule26SeasonalExclusionDatesForSearch
    (triggerDate : GregorianDate) (searchFuel adjustmentFuel : Nat) :
    List GregorianDate :=
  match addGregorianDays triggerDate (searchFuel + adjustmentFuel) with
  | none => []
  | some finishDate => rule26SeasonalExclusionDatesBetween triggerDate finishDate

def rule26BarNoticeDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 26, subrule := none }
    requirement := { amount := 5, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := "date notice requiring delivery of pleading is delivered"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule26BarNoticeExpiry (noticeDate : GregorianDate) : Option GregorianDate :=
  let searchFuel := 45
  let adjustmentFuel := 10
  resolveSouthAfricanDeadlineExpiry rule26BarNoticeDeadlineSpecification
    noticeDate searchFuel .nextCourtDay adjustmentFuel
    (rule26SeasonalExclusionDatesForSearch noticeDate searchFuel adjustmentFuel)

def rule35DiscoveryDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 35 2 20
    "date written discovery notice is served"

def rule35DiscoveryExpiry (noticeDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule35DiscoveryDeadlineSpecification
    noticeDate 45 .nextCourtDay 10

def rule35AdditionalDocumentResponseDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 35 3 10
    "date notice requiring further documents or a sworn statement is served"

def rule35AdditionalDocumentResponseExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule35AdditionalDocumentResponseDeadlineSpecification
    noticeDate 30 .nextCourtDay 10

def rule43RespondentReplyDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 43 3 10
    "date respondent receives the Rule 43 application"

def rule43RespondentReplyExpiry (receiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule43RespondentReplyDeadlineSpecification
    receiptDate 30 .nextCourtDay 10

def rule43HearingNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 43 4 10
    "date of the summary hearing"

def rule43HearingNoticeLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule43HearingNoticeLeadTimeSpecification
    hearingDate 30

def rule58ClaimParticularsMinimumPeriodSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 58 3 15
    "date interpleader notice is served"

def rule58ClaimParticularsEarliestDate (serviceDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule58ClaimParticularsMinimumPeriodSpecification
    serviceDate 40 .nextCourtDay 10

def rule58CourtApplicationMinimumPeriodSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 58 3 15
    "date specified in interpleader notice for delivery of claims"

def rule58CourtApplicationEarliestDate (claimsDueDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule58CourtApplicationMinimumPeriodSpecification
    claimsDueDate 40 .nextCourtDay 10

theorem rule17_combined_summons_pleading_period_is_20_court_days :
    rule17CombinedSummonsPleadingExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule26_seasonal_exclusion_covers_16_december_through_15_january :
    isRule26SeasonalExclusionDate { year := 2026, month := 12, day := 16 } = true ∧
      isRule26SeasonalExclusionDate { year := 2027, month := 1, day := 15 } = true ∧
      isRule26SeasonalExclusionDate { year := 2027, month := 1, day := 16 } = false := by decide

theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january :
    rule26BarNoticeExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2027, month := 1, day := 22 } := by native_decide

theorem rule35_discovery_period_is_20_court_days :
    rule35DiscoveryExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule35_additional_document_response_is_10_court_days :
    rule35AdditionalDocumentResponseExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule43_respondent_reply_is_due_within_10_court_days :
    rule43RespondentReplyExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule43_hearing_requires_10_court_days_notice :
    rule43HearingNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule58_claim_particulars_minimum_period_is_15_court_days :
    rule58ClaimParticularsEarliestDate { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule58_interpleader_application_minimum_period_is_15_court_days :
    rule58CourtApplicationEarliestDate { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

/-! ## Rules 28, 29, 34, 37 and 38 date deadlines
The unqualified periods below are computed as Rule 1 court days. Hearing and
conference lead times use the backward resolver.
-/

def rule28ObjectionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 28 2 10
    "date notice of proposed amendment is delivered"

def rule28ObjectionExpiry (noticeDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule28ObjectionDeadlineSpecification
    noticeDate 30 .nextCourtDay 10

def rule28LeaveApplicationDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 28 4 10
    "date compliant objection to amendment is delivered"

def rule28LeaveApplicationExpiry (objectionDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule28LeaveApplicationDeadlineSpecification
    objectionDate 30 .nextCourtDay 10

def rule28UnopposedAmendmentDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 28 5 10
    "expiry of the period for objection to the proposed amendment"

def rule28UnopposedAmendmentExpiry (objectionPeriodExpiry : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule28UnopposedAmendmentDeadlineSpecification
    objectionPeriodExpiry 30 .nextCourtDay 10

def rule28CourtAuthorisedAmendmentDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 28 6 10
    "date amendment is authorised by court order"

def rule28CourtAuthorisedAmendmentExpiry (authorisationDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule28CourtAuthorisedAmendmentDeadlineSpecification
    authorisationDate 30 .nextCourtDay 10

def rule28ConsequentialAdjustmentDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 28 8 15
    "date amendment is effected"

def rule28ConsequentialAdjustmentExpiry (amendmentDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule28ConsequentialAdjustmentDeadlineSpecification
    amendmentDate 40 .nextCourtDay 10

def rule29TrialSetDownNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 29 2 10
    "date registrar notifies parties of allocated trial date"

def rule29TrialSetDownNoticeExpiry (registrarNotificationDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule29TrialSetDownNoticeDeadlineSpecification
    registrarNotificationDate 30 .nextCourtDay 10

def rule34OfferAcceptanceDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 34 6 15
    "date notice of offer or tender is received"

def rule34OfferAcceptanceExpiry (noticeReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule34OfferAcceptanceDeadlineSpecification
    noticeReceiptDate 40 .nextCourtDay 10

def rule34PerformanceDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 34 7 10
    "date notice of acceptance of offer or tender is delivered"

def rule34PerformanceExpiry (acceptanceNoticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule34PerformanceDeadlineSpecification
    acceptanceNoticeDate 30 .nextCourtDay 10

def rule34JudgmentApplicationNoticeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 34 7 5
    "date written notice of intended judgment application is delivered"

def rule34JudgmentApplicationEarliestDate (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule34JudgmentApplicationNoticeSpecification
    noticeDate 20 .nextCourtDay 10

def rule37DiscoveryAfterTrialNoticeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 37 1 15
    "date notice of trial date is received"

def rule37DiscoveryAfterTrialNoticeExpiry (trialNoticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule37DiscoveryAfterTrialNoticeSpecification
    trialNoticeDate 40 .nextCourtDay 10

def rule37PlaintiffPretrialNoticeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 37 2 10
    "date notice of trial date is received"

def rule37PlaintiffPretrialNoticeExpiry (trialNoticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule37PlaintiffPretrialNoticeSpecification
    trialNoticeDate 30 .nextCourtDay 10

def rule37DefendantFallbackPretrialNoticeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 37 2 30
    "expiry of plaintiff's 10-court-day period to appoint pre-trial conference"

def rule37DefendantFallbackPretrialNoticeExpiry (plaintiffPeriodExpiry : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule37DefendantFallbackPretrialNoticeSpecification
    plaintiffPeriodExpiry 60 .nextCourtDay 10

def rule37ConferenceLatestDateSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 37 3 30
    "date of trial hearing"

def rule37ConferenceLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule37ConferenceLatestDateSpecification
    hearingDate 60

def rule37PretrialDocumentsLatestDateSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 37 4 10
    "date of pre-trial conference"

def rule37PretrialDocumentsLatestDate (conferenceDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule37PretrialDocumentsLatestDateSpecification
    conferenceDate 30

def rule38WitnessDocumentLodgementDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 38 1 10
    "date subpoena requiring document production is received"

def rule38WitnessDocumentLodgementExpiry (subpoenaReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule38WitnessDocumentLodgementDeadlineSpecification
    subpoenaReceiptDate 30 .nextCourtDay 10

def rule38NoticeOfDocumentAvailabilityDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 38 1 5
    "date document is lodged with registrar"

def rule38NoticeOfDocumentAvailabilityExpiry (lodgementDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule38NoticeOfDocumentAvailabilityDeadlineSpecification
    lodgementDate 20 .nextCourtDay 10

def rule38ThingLocationResponseDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 38 1 10
    "date subpoena requiring production of a thing is received"

def rule38ThingLocationResponseExpiry (subpoenaReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule38ThingLocationResponseDeadlineSpecification
    subpoenaReceiptDate 30 .nextCourtDay 10

def rule38ThingInspectionNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 38 1 5
    "date registrar notifies party of whereabouts of thing"

def rule38ThingInspectionNoticeExpiry (registrarNotificationDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule38ThingInspectionNoticeDeadlineSpecification
    registrarNotificationDate 20 .nextCourtDay 10

theorem rule28_objection_period_is_10_court_days :
    rule28ObjectionExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule28_leave_application_period_is_10_court_days :
    rule28LeaveApplicationExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule28_unopposed_amendment_period_is_10_court_days :
    rule28UnopposedAmendmentExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule28_court_authorised_amendment_period_is_10_court_days :
    rule28CourtAuthorisedAmendmentExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule28_consequential_adjustment_period_is_15_court_days :
    rule28ConsequentialAdjustmentExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

theorem rule29_trial_setdown_notice_is_due_within_10_court_days :
    rule29TrialSetDownNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule34_offer_acceptance_period_is_15_court_days :
    rule34OfferAcceptanceExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule34_performance_period_is_10_court_days :
    rule34PerformanceExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 4, day := 29 } := by native_decide

theorem rule34_judgment_application_requires_5_court_days_notice :
    rule34JudgmentApplicationEarliestDate { year := 2026, month := 4, day := 29 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

theorem rule37_discovery_after_trial_notice_is_15_court_days :
    rule37DiscoveryAfterTrialNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule37_plaintiff_pretrial_notice_is_10_court_days :
    rule37PlaintiffPretrialNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days :
    rule37DefendantFallbackPretrialNoticeExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 5, day := 21 } := by native_decide

theorem rule37_pretrial_conference_is_30_court_days_before_hearing :
    rule37ConferenceLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 7, day := 17 } := by native_decide

theorem rule37_pretrial_documents_are_due_10_court_days_before_conference :
    rule37PretrialDocumentsLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule38_document_lodgement_period_is_10_court_days :
    rule38WitnessDocumentLodgementExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule38_document_availability_notice_is_5_court_days :
    rule38NoticeOfDocumentAvailabilityExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule38_thing_location_response_is_10_court_days :
    rule38ThingLocationResponseExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule38_thing_inspection_notice_is_5_court_days :
    rule38ThingInspectionNoticeExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

/-! ## Rules 47, 48, 49A and 51 date deadlines -/

def rule47SecurityFurnishingDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 47 3 10
    "date security is demanded or registrar fixes the amount"

def rule47SecurityFurnishingExpiry (demandOrDecisionDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule47SecurityFurnishingDeadlineSpecification
    demandOrDecisionDate 30 .nextCourtDay 10

def rule48TaxationReviewNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 48 1 15
    "date allocatur is issued"

def rule48TaxationReviewNoticeExpiry (allocaturDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule48TaxationReviewNoticeDeadlineSpecification
    allocaturDate 40 .nextCourtDay 10

def rule48StatedCaseSupplyDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 48 3 20
    "date taxing master receives notice requiring a stated case"

def rule48StatedCaseSupplyExpiry (noticeReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule48StatedCaseSupplyDeadlineSpecification
    noticeReceiptDate 45 .nextCourtDay 10

def rule48PartySubmissionsDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 48 5 15
    "date party receives the stated case"

def rule48PartySubmissionsExpiry (statedCaseReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule48PartySubmissionsDeadlineSpecification
    statedCaseReceiptDate 40 .nextCourtDay 10

def rule48TaxingMasterReportDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 48 5 20
    "date taxing master receives parties' written submissions"

def rule48TaxingMasterReportExpiry (submissionsReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule48TaxingMasterReportDeadlineSpecification
    submissionsReceiptDate 45 .nextCourtDay 10

def rule48FurtherSubmissionsDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 48 5 10
    "date parties receive taxing master's report"

def rule48FurtherSubmissionsExpiry (reportReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule48FurtherSubmissionsDeadlineSpecification
    reportReceiptDate 30 .nextCourtDay 10

def rule49ACriminalAppealNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 1 10
    "date leave to appeal is granted under the Criminal Procedure Act"

def rule49ACriminalAppealNoticeExpiry (leaveDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule49ACriminalAppealNoticeDeadlineSpecification
    leaveDate 30 .nextCourtDay 10

def rule51CriminalAppealHearingNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 51 5 10
    "date section 309C application is to be heard"

def rule51CriminalAppealHearingNoticeLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule51CriminalAppealHearingNoticeLeadTimeSpecification
    hearingDate 30

theorem rule47_security_must_be_furnished_within_10_court_days :
    rule47SecurityFurnishingExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule48_taxation_review_notice_period_is_15_court_days :
    rule48TaxationReviewNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule48_stated_case_supply_period_is_20_court_days :
    rule48StatedCaseSupplyExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule48_party_submissions_period_is_15_court_days :
    rule48PartySubmissionsExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

theorem rule48_taxing_master_report_period_is_20_court_days :
    rule48TaxingMasterReportExpiry { year := 2026, month := 5, day := 7 } =
      some { year := 2026, month := 6, day := 4 } := by native_decide

theorem rule48_further_submissions_period_is_10_court_days :
    rule48FurtherSubmissionsExpiry { year := 2026, month := 6, day := 4 } =
      some { year := 2026, month := 6, day := 19 } := by native_decide

theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days :
    rule49ACriminalAppealNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice :
    rule51CriminalAppealHearingNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

/-! ## Rule 46 execution-sale calendar
GN R.5560/2024 amended the immovable-execution sale process. The periods
below are computed as Rule 1 court days; the Rule 46(8)(d) notice is elapsed
hours.
-/

def rule46ReservePriceStipulationDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 5 10
    "date stated in notice to preferent creditors and other entities"

def rule46ReservePriceStipulationExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule46ReservePriceStipulationDeadlineSpecification
    noticeDate 30 .nextCourtDay 10

def rule46SaleAfterAttachmentMinimumSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 7 45
    "date notice of attachment is served"

def rule46SaleEarliestDate (attachmentNoticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule46SaleAfterAttachmentMinimumSpecification
    attachmentNoticeDate 80 .nextCourtDay 15

def rule46SalePublicationEarliestLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 7 15
    "date of execution sale"

def rule46SalePublicationLatestLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 7 5
    "date of execution sale"

def rule46SalePublicationEarliestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46SalePublicationEarliestLeadTimeSpecification
    saleDate 40

def rule46SalePublicationLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46SalePublicationLatestLeadTimeSpecification
    saleDate 20

def rule46SheriffNoticeToCreditorsLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 7 10
    "date of execution sale"

def rule46SheriffNoticeToCreditorsLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46SheriffNoticeToCreditorsLeadTimeSpecification
    saleDate 30

def rule46ConditionsPreparationLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 35
    "date of execution sale"

def rule46ConditionsPreparationLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46ConditionsPreparationLeadTimeSpecification
    saleDate 60

def rule46FurtherConditionsLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 25
    "date of execution sale"

def rule46FurtherConditionsLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46FurtherConditionsLeadTimeSpecification
    saleDate 45

def rule46ConditionsSettlementLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 20
    "date of execution sale"

def rule46ConditionsSettlementLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46ConditionsSettlementLeadTimeSpecification
    saleDate 40

def rule46ConditionsInspectionLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 15
    "date of execution sale"

def rule46ConditionsInspectionStartDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46ConditionsInspectionLeadTimeSpecification
    saleDate 35

def rule46ConditionsServiceLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 15
    "date of execution sale"

def rule46ConditionsServiceLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46ConditionsServiceLeadTimeSpecification
    saleDate 35

def rule46ConditionsModificationLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 8 10
    "date of execution sale"

def rule46ConditionsModificationLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule46ConditionsModificationLeadTimeSpecification
    saleDate 30

def rule46ModificationApplicationNoticeDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 46, subrule := some 8 }
    requirement := { amount := 24, unit := .hours, startsAfterTrigger := true }
    triggerDescription := "time application to modify conditions of sale is to be heard"
    excludedDays := []
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule46ModificationApplicationNoticeExpiry (noticeAt : GregorianDateTime) :
    Option GregorianDateTime :=
  resolveSouthAfricanDateTimeDeadline rule46ModificationApplicationNoticeDeadlineSpecification
    noticeAt

theorem rule46_reserve_price_stipulation_period_is_10_court_days :
    rule46ReservePriceStipulationExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice :
    rule46SaleEarliestDate { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 5, day := 28 } := by native_decide

theorem rule46_publication_window_starts_15_court_days_before_sale :
    rule46SalePublicationEarliestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule46_publication_window_ends_5_court_days_before_sale :
    rule46SalePublicationLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 24 } := by native_decide

theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale :
    rule46SheriffNoticeToCreditorsLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale :
    rule46ConditionsPreparationLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 7, day := 10 } := by native_decide

theorem rule46_further_conditions_submitted_25_court_days_before_sale :
    rule46FurtherConditionsLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 7, day := 24 } := by native_decide

theorem rule46_conditions_settled_20_court_days_before_sale :
    rule46ConditionsSettlementLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 7, day := 31 } := by native_decide

theorem rule46_conditions_open_for_inspection_15_court_days_before_sale :
    rule46ConditionsInspectionStartDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule46_conditions_served_on_debtor_15_court_days_before_sale :
    rule46ConditionsServiceLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule46_conditions_modification_application_10_court_days_before_sale :
    rule46ConditionsModificationLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule46_modification_application_notice_is_exactly_24_hours :
    rule46ModificationApplicationNoticeExpiry
      { date := { year := 2026, month := 12, day := 24 }, hour := 16, minute := 30 } =
      some { date := { year := 2026, month := 12, day := 25 }, hour := 16, minute := 30 } := by decide

/-! ## Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines -/

def rule36MedicalExaminationLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 2 15
    "date notice requiring medical examination is delivered"

def rule36MedicalExaminationEarliestDate (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36MedicalExaminationLeadTimeSpecification
    noticeDate 40 .nextCourtDay 10

def rule36ExaminationObjectionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 3 5
    "date medical examination notice is served"

def rule36ExaminationObjectionExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36ExaminationObjectionDeadlineSpecification
    noticeDate 20 .nextCourtDay 5

def rule36MedicalRecordsDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 4 10
    "date notice requiring medical records is delivered"

def rule36MedicalRecordsExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36MedicalRecordsDeadlineSpecification
    noticeDate 30 .nextCourtDay 10

def rule36ReportExistenceNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 8 5
    "date examination report is received"

def rule36ReportExistenceNoticeExpiry (reportReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36ReportExistenceNoticeDeadlineSpecification
    reportReceiptDate 20 .nextCourtDay 5

def rule36PlaintiffExpertNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 9 30
    "date pleadings close"

def rule36PlaintiffExpertNoticeExpiry (pleadingsCloseDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36PlaintiffExpertNoticeDeadlineSpecification
    pleadingsCloseDate 60 .nextCourtDay 10

def rule36DefendantExpertNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 9 60
    "date pleadings close"

def rule36DefendantExpertNoticeExpiry (pleadingsCloseDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36DefendantExpertNoticeDeadlineSpecification
    pleadingsCloseDate 100 .nextCourtDay 10

def rule36PlaintiffExpertSummaryDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 9 90
    "date pleadings close"

def rule36PlaintiffExpertSummaryExpiry (pleadingsCloseDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36PlaintiffExpertSummaryDeadlineSpecification
    pleadingsCloseDate 140 .nextCourtDay 10

def rule36DefendantExpertSummaryDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 9 120
    "date pleadings close"

def rule36DefendantExpertSummaryExpiry (pleadingsCloseDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36DefendantExpertSummaryDeadlineSpecification
    pleadingsCloseDate 180 .nextCourtDay 10

def rule36JointExpertMinuteDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 9 20
    "date last expert report is filed"

def rule36JointExpertMinuteExpiry (lastExpertReportDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36JointExpertMinuteDeadlineSpecification
    lastExpertReportDate 45 .nextCourtDay 10

def rule36PlanNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 10 60
    "date pleadings close"

def rule36PlanNoticeExpiry (pleadingsCloseDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36PlanNoticeDeadlineSpecification
    pleadingsCloseDate 100 .nextCourtDay 10

def rule36PlanAdmissionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 36 10 10
    "date plan, diagram, model or photograph notice is received"

def rule36PlanAdmissionExpiry (noticeReceiptDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36PlanAdmissionDeadlineSpecification
    noticeReceiptDate 30 .nextCourtDay 10

def rule41AMediationCompletionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 41 4 30
    "date joint minute electing mediation is signed"

def rule41AMediationCompletionExpiry (jointMinuteDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule41AMediationCompletionDeadlineSpecification
    jointMinuteDate 60 .nextCourtDay 10

def rule41AMediationJointMinuteDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 41 8 5
    "date mediation is concluded"

def rule41AMediationJointMinuteExpiry (mediationConclusionDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule41AMediationJointMinuteDeadlineSpecification
    mediationConclusionDate 20 .nextCourtDay 5

def rule41AExtensionNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 41 7 5
    "date court orders extension of mediation time"

def rule41AExtensionNoticeExpiry (extensionOrderDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule41AExtensionNoticeDeadlineSpecification
    extensionOrderDate 20 .nextCourtDay 5

def rule45MovableSaleMinimumPeriodSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 45 7 15
    "date movable property is seized"

def rule45MovableSaleEarliestDate (seizureDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule45MovableSaleMinimumPeriodSpecification
    seizureDate 40 .nextCourtDay 10

def rule45SheriffSaleNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 45 7 15
    "date of movable execution sale"

def rule45SheriffSaleNoticeLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule45SheriffSaleNoticeLeadTimeSpecification
    saleDate 40

def rule45SheriffSecondSaleNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 45 11 10
    "date of movable execution sale"

def rule45SheriffSecondSaleNoticeLatestDate (saleDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule45SheriffSecondSaleNoticeLeadTimeSpecification
    saleDate 30

def rule46ARespondentOppositionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 4 10
    "date Rule 46A application is served"

def rule46ARespondentOppositionExpiry (serviceDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule46ARespondentOppositionDeadlineSpecification
    serviceDate 30 .nextCourtDay 10

def rule46AEarliestHearingAfterOppositionPeriodSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 46 4 5
    "expiry of respondent's 10-court-day opposition period"

def rule46AEarliestHearingDate (serviceDate : GregorianDate) :
    Option GregorianDate := do
  let oppositionExpiry ← rule46ARespondentOppositionExpiry serviceDate
  resolveSouthAfricanDeadlineExpiry rule46AEarliestHearingAfterOppositionPeriodSpecification
    oppositionExpiry 20 .nextCourtDay 5

def rule57CuratorAndMasterNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 57 14 15
    "date curator/Master application is to be heard"

def rule57CuratorAndMasterNoticeLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule57CuratorAndMasterNoticeLeadTimeSpecification
    hearingDate 40

def rule68SheriffAccountTaxationRequestDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 68 3 90
    "date sheriff's account is rendered"

def rule68SheriffAccountTaxationRequestExpiry (accountDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule68SheriffAccountTaxationRequestDeadlineSpecification
    accountDate 140 .nextCourtDay 15

def rule70TaxationInspectionPeriodSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 70 3 10
    "date/time stated in notice for inspection of bill-of-costs documents"

def rule70TaxationInspectionPeriodExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  let searchFuel := 45
  let adjustmentFuel := 10
  resolveSouthAfricanDeadlineExpiry rule70TaxationInspectionPeriodSpecification
    noticeDate searchFuel .nextCourtDay adjustmentFuel
    (rule26SeasonalExclusionDatesForSearch noticeDate searchFuel adjustmentFuel)

def rule70TaxationObjectionDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 70 3 10
    "expiry of the 10-court-day inspection period"

def rule70TaxationObjectionExpiry (inspectionExpiryDate : GregorianDate) :
    Option GregorianDate :=
  let searchFuel := 45
  let adjustmentFuel := 10
  resolveSouthAfricanDeadlineExpiry rule70TaxationObjectionDeadlineSpecification
    inspectionExpiryDate searchFuel .nextCourtDay adjustmentFuel
    (rule26SeasonalExclusionDatesForSearch inspectionExpiryDate searchFuel adjustmentFuel)

def rule70TaxationHearingNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 70 4 10
    "date taxation is to proceed"

def rule70TaxationHearingNoticeLatestDate (taxationDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule70TaxationHearingNoticeLeadTimeSpecification
    taxationDate 30

structure Rule70TaxationDateContext where
  taxationDate : GregorianDate
  objectionPeriodExpiredBeforeSeason : Bool
  noNoticeOfIntentionToOppose : Bool
  writtenConsentToAbsence : Bool
  writOrPostWritBill : Bool
  deriving DecidableEq, Repr

def rule70TaxationDatePermitted (context : Rule70TaxationDateContext) : Bool :=
  if isRule26SeasonalExclusionDate context.taxationDate then
    (context.objectionPeriodExpiredBeforeSeason && context.noNoticeOfIntentionToOppose) ||
      context.writtenConsentToAbsence || context.writOrPostWritBill
  else true

theorem rule36_medical_examination_notice_requires_15_court_days :
    rule36MedicalExaminationEarliestDate { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule36_exam_objection_period_is_5_court_days :
    rule36ExaminationObjectionExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 3, day := 27 } := by native_decide

theorem rule36_medical_records_period_is_10_court_days :
    rule36MedicalRecordsExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule36_report_notice_period_is_5_court_days :
    rule36ReportExistenceNoticeExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

theorem rule36_plaintiff_expert_notice_period_is_30_court_days :
    rule36PlaintiffExpertNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

theorem rule36_defendant_expert_notice_period_is_60_court_days :
    rule36DefendantExpertNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 6, day := 19 } := by native_decide

theorem rule36_plaintiff_expert_summary_period_is_90_court_days :
    rule36PlaintiffExpertSummaryExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 7, day := 31 } := by native_decide

theorem rule36_defendant_expert_summary_period_is_120_court_days :
    rule36DefendantExpertSummaryExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 9, day := 14 } := by native_decide

theorem rule36_joint_expert_minute_period_is_20_court_days :
    rule36JointExpertMinuteExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 5, day := 14 } := by native_decide

theorem rule36_plan_notice_period_is_60_court_days :
    rule36PlanNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 6, day := 19 } := by native_decide

theorem rule36_plan_admission_period_is_10_court_days :
    rule36PlanAdmissionExpiry { year := 2026, month := 4, day := 14 } =
      some { year := 2026, month := 4, day := 29 } := by native_decide

theorem rule41a_mediation_period_is_30_court_days :
    rule41AMediationCompletionExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 5, day := 7 } := by native_decide

theorem rule41a_mediation_joint_minute_period_is_5_court_days :
    rule41AMediationJointMinuteExpiry { year := 2026, month := 5, day := 7 } =
      some { year := 2026, month := 5, day := 14 } := by native_decide

theorem rule41a_extension_notice_period_is_5_court_days :
    rule41AExtensionNoticeExpiry { year := 2026, month := 5, day := 7 } =
      some { year := 2026, month := 5, day := 14 } := by native_decide

theorem rule45_movable_sale_minimum_period_is_15_court_days :
    rule45MovableSaleEarliestDate { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale :
    rule45SheriffSaleNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale :
    rule45SheriffSecondSaleNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule46a_respondent_opposition_period_is_10_court_days :
    rule46ARespondentOppositionExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period :
    rule46AEarliestHearingDate { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule57_curator_and_master_notice_is_15_court_days :
    rule57CuratorAndMasterNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule68_sheriff_account_taxation_request_period_is_90_court_days :
    rule68SheriffAccountTaxationRequestExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 7, day := 31 } := by native_decide

theorem rule70_taxation_inspection_period_observes_seasonal_exclusion :
    rule70TaxationInspectionPeriodExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2027, month := 1, day := 29 } := by native_decide

theorem rule70_taxation_objection_period_observes_seasonal_exclusion :
    rule70TaxationObjectionExpiry { year := 2027, month := 1, day := 29 } =
      some { year := 2027, month := 2, day := 12 } := by native_decide

theorem rule70_taxation_hearing_notice_is_10_court_days :
    rule70TaxationHearingNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

theorem rule70_taxation_is_restricted_during_seasonal_period :
    rule70TaxationDatePermitted
      { taxationDate := { year := 2026, month := 12, day := 21 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := false
        writtenConsentToAbsence := false
        writOrPostWritBill := false } = false := by decide

theorem rule70_taxation_seasonal_exception_allows_written_consent :
    rule70TaxationDatePermitted
      { taxationDate := { year := 2026, month := 12, day := 21 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := false
        writtenConsentToAbsence := true
        writOrPostWritBill := false } = true := by decide

/-! Calendar-month and year periods are kept distinct from Rule 1 day
periods. Month-end dates clamp to the last valid day of the target month.
-/

def rule36ExaminationReportDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 36, subrule := some 8 }
    requirement := { amount := 2, unit := .months, startsAfterTrigger := true }
    triggerDescription := "date medical or property examination takes place"
    excludedDays := []
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := true }

def rule36ExaminationReportExpiry (examinationDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule36ExaminationReportDeadlineSpecification
    examinationDate 0 .nextCourtDay 10

def rule37BSetDownDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 37, suffix := "B", subrule := some 1 }
    requirement := { amount := 24, unit := .months, startsAfterTrigger := true }
    triggerDescription := "date summons is issued"
    excludedDays := []
    excludesPublicHolidays := false
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule37BSetDownExpiry (summonsDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule37BSetDownDeadlineSpecification
    summonsDate 0 .nextCourtDay 10

def rule37BRegistrarNoticeDeadlineSpecification : DeadlineSpecification :=
  { authority := { number := 37, suffix := "B", subrule := some 1 }
    requirement := { amount := 30, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := "date registrar gives written notice after the 24-month period expires"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def rule37BRegistrarNoticeExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule37BRegistrarNoticeDeadlineSpecification
    noticeDate 60 .nextCourtDay 10

theorem gregorian_month_addition_clamps_end_of_short_month :
    addGregorianMonths { year := 2026, month := 1, day := 31 } 1 .clampToMonthEnd =
      some { year := 2026, month := 2, day := 28 } := by decide

theorem gregorian_month_addition_preserves_leap_day_when_target_allows :
    addGregorianMonths { year := 2027, month := 12, day := 31 } 2 .clampToMonthEnd =
      some { year := 2028, month := 2, day := 29 } := by decide

theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year :
    addGregorianYears { year := 2024, month := 2, day := 29 } 1 .clampToMonthEnd =
      some { year := 2025, month := 2, day := 28 } := by decide

theorem rule36_examination_report_period_is_two_calendar_months :
    rule36ExaminationReportExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 5, day := 20 } := by native_decide

theorem rule37b_summons_setdown_period_is_24_calendar_months :
    rule37BSetDownExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2028, month := 3, day := 20 } := by native_decide

theorem rule37b_registrar_notice_period_is_30_court_days :
    rule37BRegistrarNoticeExpiry { year := 2028, month := 3, day := 20 } =
      some { year := 2028, month := 5, day := 8 } := by native_decide

def rule49AppellantSetDownDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 6 60
    "date notice of appeal is delivered"

def rule49RespondentSetDownDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 6 10
    "expiry of appellant's 60-court-day set-down period"

def rule49AppellantSetDownExpiry (noticeDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule49AppellantSetDownDeadlineSpecification
    noticeDate 100 .nextCourtDay 15

def rule49RespondentSetDownExpiry (noticeDate : GregorianDate) :
    Option GregorianDate := do
  let appellantDeadline ← rule49AppellantSetDownExpiry noticeDate
  resolveSouthAfricanDeadlineExpiry rule49RespondentSetDownDeadlineSpecification
    appellantDeadline 30 .nextCourtDay 10

structure Rule49SetDownDateTimeline where
  noticeOfAppealDate : GregorianDate
  appellantApplicationDate : Option GregorianDate
  respondentApplicationDate : Option GregorianDate
  appellantHasNotApplied : Bool
  deriving DecidableEq, Repr

def ValidRule49SetDownDateTimeline (s : Rule49SetDownDateTimeline) : Bool :=
  match rule49AppellantSetDownExpiry s.noticeOfAppealDate,
      rule49RespondentSetDownExpiry s.noticeOfAppealDate with
  | some appellantDeadline, some respondentDeadline =>
      match s.appellantApplicationDate, s.respondentApplicationDate with
      | some appellantDate, none =>
          !s.appellantHasNotApplied &&
            gregorianDateOnOrBefore s.noticeOfAppealDate appellantDate &&
            gregorianDateOnOrBefore appellantDate appellantDeadline
      | none, some respondentDate =>
          s.appellantHasNotApplied &&
            gregorianDateStrictlyAfter respondentDate appellantDeadline &&
            gregorianDateOnOrBefore respondentDate respondentDeadline
      | _, _ => false
  | _, _ => false

theorem rule49_appellant_setdown_expiry_is_60_court_days :
    rule49AppellantSetDownExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 6, day := 19 } := by native_decide

theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period :
    rule49RespondentSetDownExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 7, day := 3 } := by native_decide

theorem rule49_appellant_may_set_down_on_day_sixty :
    ValidRule49SetDownDateTimeline
      { noticeOfAppealDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := some { year := 2026, month := 6, day := 19 }
        respondentApplicationDate := none
        appellantHasNotApplied := false } = true := by native_decide

theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry :
    ValidRule49SetDownDateTimeline
      { noticeOfAppealDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 6, day := 22 }
        appellantHasNotApplied := true } = true := by native_decide

theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry :
    ValidRule49SetDownDateTimeline
      { noticeOfAppealDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 7, day := 3 }
        appellantHasNotApplied := true } = true := by native_decide

theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry :
    ValidRule49SetDownDateTimeline
      { noticeOfAppealDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 7, day := 6 }
        appellantHasNotApplied := true } = false := by native_decide

/-! Rule 49(7)(b) and (15) backward notice periods. These are
court-day lead times counted back from the appeal hearing date.
-/

def rule49HearingNoticeLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 7 20
    "date appeal is to be heard"

def rule49AppellantHeadsLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 15 15
    "date appeal is to be heard"

def rule49RespondentHeadsLeadTimeSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 15 10
    "date appeal is to be heard"

def rule49HearingNoticeLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule49HearingNoticeLeadTimeSpecification
    hearingDate 45

def rule49AppellantHeadsLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule49AppellantHeadsLeadTimeSpecification
    hearingDate 40

def rule49RespondentHeadsLatestDate (hearingDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineStart rule49RespondentHeadsLeadTimeSpecification
    hearingDate 30

theorem rule49_registrar_must_give_at_least_20_court_days_notice :
    rule49HearingNoticeLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 7, day := 31 } := by native_decide

theorem rule49_appellant_heads_due_15_court_days_before_hearing :
    rule49AppellantHeadsLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 7 } := by native_decide

theorem rule49_respondent_heads_due_10_court_days_before_hearing :
    rule49RespondentHeadsLatestDate { year := 2026, month := 8, day := 31 } =
      some { year := 2026, month := 8, day := 17 } := by native_decide

def rule49LeaveApplicationDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 49 3 15
    "date of order granting leave to appeal"

def rule49LeaveExpiryFromOrder (orderDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule49LeaveApplicationDeadlineSpecification
    orderDate 40 .nextCourtDay 15

def rule49LeaveExpiryFromReasons (reasonsDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule49LeaveApplicationDeadlineSpecification
    reasonsDate 40 .nextCourtDay 15

structure Rule49LeaveApplicationDates where
  orderDate : GregorianDate
  applicationDate : GregorianDate
  reasonsDeliveredDate : Option GregorianDate
  goodCauseExtensionGranted : Bool
  extensionDeadline : Option GregorianDate
  deriving DecidableEq, Repr

def ValidRule49LeaveApplicationDates (a : Rule49LeaveApplicationDates) : Bool :=
  if !gregorianDateOnOrBefore a.orderDate a.applicationDate then false
  else if a.goodCauseExtensionGranted then
    match a.extensionDeadline with
    | none => false
    | some deadline => gregorianDateOnOrBefore a.applicationDate deadline
  else
    match rule49LeaveExpiryFromOrder a.orderDate with
    | none => false
    | some orderDeadline =>
        if gregorianDateOnOrBefore a.applicationDate orderDeadline then true
        else
          match a.reasonsDeliveredDate with
          | none => false
          | some reasonsDate =>
              gregorianDateStrictlyAfter reasonsDate a.orderDate &&
                gregorianDateOnOrBefore reasonsDate a.applicationDate &&
                match rule49LeaveExpiryFromReasons reasonsDate with
                | none => false
                | some reasonsDeadline =>
                    gregorianDateOnOrBefore a.applicationDate reasonsDeadline

theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days :
    rule49LeaveExpiryFromOrder { year := 2026, month := 4, day := 2 } =
      some { year := 2026, month := 4, day := 28 } := by native_decide

theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days :
    rule49LeaveExpiryFromReasons { year := 2026, month := 4, day := 10 } =
      some { year := 2026, month := 5, day := 5 } := by native_decide

theorem rule49_leave_application_valid_on_order_deadline :
    ValidRule49LeaveApplicationDates
      { orderDate := { year := 2026, month := 4, day := 2 }
        applicationDate := { year := 2026, month := 4, day := 28 }
        reasonsDeliveredDate := none
        goodCauseExtensionGranted := false
        extensionDeadline := none } = true := by native_decide

theorem rule49_leave_application_valid_on_later_reasons_deadline :
    ValidRule49LeaveApplicationDates
      { orderDate := { year := 2026, month := 4, day := 2 }
        applicationDate := { year := 2026, month := 5, day := 5 }
        reasonsDeliveredDate := some { year := 2026, month := 4, day := 10 }
        goodCauseExtensionGranted := false
        extensionDeadline := none } = true := by native_decide

theorem rule49_leave_application_rejects_late_application_after_reasons :
    ValidRule49LeaveApplicationDates
      { orderDate := { year := 2026, month := 4, day := 2 }
        applicationDate := { year := 2026, month := 5, day := 6 }
        reasonsDeliveredDate := some { year := 2026, month := 4, day := 10 }
        goodCauseExtensionGranted := false
        extensionDeadline := none } = false := by native_decide

theorem rule49_leave_application_requires_granted_extension_deadline :
    ValidRule49LeaveApplicationDates
      { orderDate := { year := 2026, month := 4, day := 2 }
        applicationDate := { year := 2026, month := 5, day := 10 }
        reasonsDeliveredDate := none
        goodCauseExtensionGranted := true
        extensionDeadline := some { year := 2026, month := 5, day := 10 } } = true := by native_decide


/-! ## Rule 1B — upload, hyperlink, outage and rejection controls
Source: GN R.6975, GG 53897, Rule 1B(4), (5), (12)–(14), effective
30 January 2026. The propositions preserve the stated fallback and timing
conditions; they do not infer local operational readiness.
-/

structure EJusticeDocumentUpload2026 where
  nonPdfAttachmentOrExhibit : Prop
  uploadedAsPDF : Prop
  compliantWithDocumentFormattingRules : Prop
  notLockedOrPasswordProtected : Prop
  withinMaximumPermittedFileSize : Prop
  oversizedDocumentSegmented : Prop
  everySegmentWithinMaximumPermittedFileSize : Prop
  sufficientQualityAndLegibility : Prop
  documentConsistsOfImagesOtherThanText : Prop
  imageScannedAtSufficientResolution : Prop
  electronicDocumentConvertedToPDF : Prop
  originalSourceRetainedUntilFinalisation : Prop
  hardCopyFiledThroughEJustice : Prop
  hardCopyKeptUntilFinalisation : Prop
  courtOrdersHardCopyProduction : Prop
  hardCopyProducedIfCourtOrders : Prop
  nonPdfFiledConventionallyOrCourtDirectedFormat : Prop
  attachmentListFiledOnEJusticeSystem : Prop

def ValidEJusticeDocumentUpload2026
    (u : EJusticeDocumentUpload2026) : Prop :=
  (u.nonPdfAttachmentOrExhibit →
    (u.nonPdfFiledConventionallyOrCourtDirectedFormat ∧
      u.attachmentListFiledOnEJusticeSystem)) ∧
  (¬ u.nonPdfAttachmentOrExhibit →
    (u.uploadedAsPDF ∧ u.compliantWithDocumentFormattingRules ∧
      u.notLockedOrPasswordProtected ∧
      (u.withinMaximumPermittedFileSize ∨
        (u.oversizedDocumentSegmented ∧
          u.everySegmentWithinMaximumPermittedFileSize)) ∧
      u.sufficientQualityAndLegibility ∧
      (u.documentConsistsOfImagesOtherThanText →
        u.imageScannedAtSufficientResolution))) ∧
  (u.electronicDocumentConvertedToPDF →
    u.originalSourceRetainedUntilFinalisation) ∧
  (u.hardCopyFiledThroughEJustice →
    (u.hardCopyKeptUntilFinalisation ∧
      (u.courtOrdersHardCopyProduction → u.hardCopyProducedIfCourtOrders)))

structure EJusticeHyperlinkUse where
  hyperlinkIncluded : Prop
  sourceTextReferenceIncluded : Prop
  linkTargetsSameDocumentOrCourtFile : Prop
  linkToAuthorityReplacesStandardCitation : Prop
  hyperlinkInPleadingTargetsFiledDocument : Prop

def ValidEJusticeHyperlinkUse (h : EJusticeHyperlinkUse) : Prop :=
  h.hyperlinkIncluded →
    (h.sourceTextReferenceIncluded ∧ h.linkTargetsSameDocumentOrCourtFile ∧
      ¬ h.linkToAuthorityReplacesStandardCitation ∧
      h.hyperlinkInPleadingTargetsFiledDocument)

structure EJusticeTechnicalFailure where
  technicalProblemPreventsUploadOrDelivery : Prop
  conventionalDeliveryUsed : Prop
  registrarUploadsAfterFiling : Prop
  prescribedTimeLimitMissed : Prop
  rule27ReliefPathApplies : Prop

def ValidEJusticeTechnicalFailure (f : EJusticeTechnicalFailure) : Prop :=
  f.technicalProblemPreventsUploadOrDelivery →
    (f.conventionalDeliveryUsed ∧ f.registrarUploadsAfterFiling ∧
      (f.prescribedTimeLimitMissed → f.rule27ReliefPathApplies))

structure EJusticeFilingReceipt where
  deliveryOrFilingOccurred : Prop
  systemGeneratedNotification : Prop
  deemedDeliveryOrFiling : Prop
  filedAfterRule3ClosingTime : Prop
  deemedFiledOnNextCourtDay : Prop

def ValidEJusticeFilingReceipt (r : EJusticeFilingReceipt) : Prop :=
  (r.deliveryOrFilingOccurred →
    (r.systemGeneratedNotification ∧ r.deemedDeliveryOrFiling)) ∧
  (r.deliveryOrFilingOccurred ∧ r.filedAfterRule3ClosingTime →
    r.deemedFiledOnNextCourtDay)

theorem ejustice_system_notification_is_the_filing_or_delivery_event
    (r : EJusticeFilingReceipt)
    (h : ValidEJusticeFilingReceipt r)
    (hOccurred : r.deliveryOrFilingOccurred) :
    r.systemGeneratedNotification ∧ r.deemedDeliveryOrFiling :=
  h.1 hOccurred

theorem ejustice_after_closing_submission_is_deemed_next_court_day
    (r : EJusticeFilingReceipt)
    (h : ValidEJusticeFilingReceipt r)
    (hOccurred : r.deliveryOrFilingOccurred)
    (hAfterClose : r.filedAfterRule3ClosingTime) :
    r.deemedFiledOnNextCourtDay := h.2 ⟨hOccurred, hAfterClose⟩

structure EJusticeRejectedDocument where
  registrarRejectsNonCompliantDocument : Prop
  rejectionNoticeWithin48Hours : Prop
  noticeRecordsReasonForRejection : Prop
  correctedDocumentResubmittedWithinOneDay : Prop
  prescribedTimeLimitsUnaffected : Prop

def ValidEJusticeRejectedDocument (r : EJusticeRejectedDocument) : Prop :=
  r.registrarRejectsNonCompliantDocument →
    (r.rejectionNoticeWithin48Hours ∧ r.noticeRecordsReasonForRejection ∧
      r.correctedDocumentResubmittedWithinOneDay ∧
      r.prescribedTimeLimitsUnaffected)

theorem ejustice_rejection_does_not_extend_underlying_rule_deadline
    (r : EJusticeRejectedDocument)
    (h : ValidEJusticeRejectedDocument r)
    (hrejected : r.registrarRejectsNonCompliantDocument) :
    r.prescribedTimeLimitsUnaffected := by
  rcases h hrejected with ⟨_, _, _, htime⟩
  exact htime



/-! ## Rule 49 — appeal set-down and record controls
Source: GN R.6975, GG 53897, Rule 49(6)–(9), effective 30 January 2026.
-/

structure Rule49SetDown2026 where
  appellantApplied : Prop
  daysFromNoticeOfAppealToAppellantApplication : Nat
  respondentApplied : Prop
  daysAfterExpiryOf60DayPeriodToRespondentApplication : Nat
  appealDeemedLapsed : Prop
  respondentMayApplyForWastedCosts : Prop

def ValidRule49SetDown2026 (s : Rule49SetDown2026) : Prop :=
  (s.appellantApplied →
    s.daysFromNoticeOfAppealToAppellantApplication ≤ 60) ∧
  (s.respondentApplied →
    (¬ s.appellantApplied ∧
      s.daysAfterExpiryOf60DayPeriodToRespondentApplication ≥ 1 ∧
      s.daysAfterExpiryOf60DayPeriodToRespondentApplication ≤ 10)) ∧
  (s.appealDeemedLapsed ↔
    (¬ s.appellantApplied ∧ ¬ s.respondentApplied)) ∧
  (s.respondentMayApplyForWastedCosts → s.appealDeemedLapsed)

theorem rule49_appeal_lapses_only_if_neither_party_sets_down
    (s : Rule49SetDown2026)
    (h : ValidRule49SetDown2026 s)
    (hlapse : s.appealDeemedLapsed) :
    ¬ s.appellantApplied ∧ ¬ s.respondentApplied := h.2.2.1.mp hlapse

theorem rule49_appellant_setdown_application_within_60_days
    (s : Rule49SetDown2026)
    (h : ValidRule49SetDown2026 s)
    (hApplied : s.appellantApplied) :
    s.daysFromNoticeOfAppealToAppellantApplication ≤ 60 := h.1 hApplied

theorem rule49_respondent_setdown_application_within_10_days_after_expiry
    (s : Rule49SetDown2026)
    (h : ValidRule49SetDown2026 s)
    (hApplied : s.respondentApplied) :
    s.daysAfterExpiryOf60DayPeriodToRespondentApplication ≥ 1 ∧
      s.daysAfterExpiryOf60DayPeriodToRespondentApplication ≤ 10 := by
  exact (h.2.1 hApplied).2

structure Rule49AppealRecord2026 where
  eJusticeOperational : Prop
  recordDeliveredWithSetDownApplicationAndOriginalFiledWithRegistrar : Prop
  recordServedOnAllOtherParties : Prop
  registrarReceivesThreeCopiesIfNoEJustice : Prop
  respondentReceivesTwoCopiesIfNoEJustice : Prop
  indexAndAllNonFormalOrImmaterialDocumentsDelivered : Prop
  recordClearlyTypedAndDoubleSpaced : Prop
  pagesConsecutivelyNumbered : Prop
  everyTenthLineNumbered : Prop
  formalDocumentsOmitted : Prop
  immaterialDocumentsOmitted : Prop
  omittedFormalDocumentsListed : Prop
  omittedImmaterialDocumentsListed : Prop

def ValidRule49AppealRecord2026 (r : Rule49AppealRecord2026) : Prop :=
  r.recordDeliveredWithSetDownApplicationAndOriginalFiledWithRegistrar ∧
  r.recordServedOnAllOtherParties ∧
  (¬ r.eJusticeOperational →
    (r.registrarReceivesThreeCopiesIfNoEJustice ∧
      r.respondentReceivesTwoCopiesIfNoEJustice)) ∧
  r.indexAndAllNonFormalOrImmaterialDocumentsDelivered ∧
  r.recordClearlyTypedAndDoubleSpaced ∧ r.pagesConsecutivelyNumbered ∧
  r.everyTenthLineNumbered ∧
  (r.formalDocumentsOmitted → r.omittedFormalDocumentsListed) ∧
  (r.immaterialDocumentsOmitted → r.omittedImmaterialDocumentsListed)

structure Rule49AppealHeads2026 where
  appellantDaysBeforeHearing : Nat
  respondentDaysBeforeHearing : Nat
  appellantStatementAndAuthoritiesDelivered : Prop
  respondentStatementAndAuthoritiesDelivered : Prop
  eJusticeOperational : Prop
  appellantThreeAdditionalCopiesFiledIfNoEJustice : Prop
  respondentThreeAdditionalCopiesFiledIfNoEJustice : Prop

/-- Rule 49(15), GN R.6975/2025: the written heads and authorities have
    15/10-day lead times; when e-Justice is not operational, each party files
    three additional copies with the registrar. -/
def ValidRule49AppealHeads2026 (h : Rule49AppealHeads2026) : Prop :=
  h.appellantDaysBeforeHearing ≥ 15 ∧
  h.respondentDaysBeforeHearing ≥ 10 ∧
  h.appellantStatementAndAuthoritiesDelivered ∧
  h.respondentStatementAndAuthoritiesDelivered ∧
  (¬ h.eJusticeOperational →
    (h.appellantThreeAdditionalCopiesFiledIfNoEJustice ∧
      h.respondentThreeAdditionalCopiesFiledIfNoEJustice))

theorem rule49_appeal_heads_have_distinct_minimum_periods
    (h : Rule49AppealHeads2026)
    (valid : ValidRule49AppealHeads2026 h) :
    h.appellantDaysBeforeHearing ≥ 15 ∧
      h.respondentDaysBeforeHearing ≥ 10 := by
  exact ⟨valid.1, valid.2.1⟩

theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice
    (h : Rule49AppealHeads2026)
    (valid : ValidRule49AppealHeads2026 h)
    (hOffline : ¬ h.eJusticeOperational) :
    h.appellantThreeAdditionalCopiesFiledIfNoEJustice ∧
      h.respondentThreeAdditionalCopiesFiledIfNoEJustice :=
  valid.2.2.2.2 hOffline


/-! Rule 49(1)(d)–(e): registrar set-down and hearing judge substitution. -/
structure Rule49LeaveApplicationSetDown2026 where
  leaveApplicationUnderRule49Subrule1BMade : Prop
  registrarArrangesHearingDate : Prop
  registrarGivesWrittenNoticeToParties : Prop
  judgeWhoPresidedAtTrialAvailable : Prop
  applicationHeardByTrialJudge : Prop
  applicationHeardByAnotherJudgeOfSameDivision : Prop

def ValidRule49LeaveApplicationSetDown2026
    (s : Rule49LeaveApplicationSetDown2026) : Prop :=
  s.leaveApplicationUnderRule49Subrule1BMade →
    (s.registrarArrangesHearingDate ∧
      s.registrarGivesWrittenNoticeToParties ∧
      (s.judgeWhoPresidedAtTrialAvailable → s.applicationHeardByTrialJudge) ∧
      (¬ s.judgeWhoPresidedAtTrialAvailable →
        s.applicationHeardByAnotherJudgeOfSameDivision))


example : ValidRule49LeaveApplicationSetDown2026
    ({ leaveApplicationUnderRule49Subrule1BMade := True
       registrarArrangesHearingDate := True
       registrarGivesWrittenNoticeToParties := True
       judgeWhoPresidedAtTrialAvailable := True
       applicationHeardByTrialJudge := True
       applicationHeardByAnotherJudgeOfSameDivision := False } : Rule49LeaveApplicationSetDown2026) := by
  simp [ValidRule49LeaveApplicationSetDown2026]

example : ¬ ValidRule49LeaveApplicationSetDown2026
    ({ leaveApplicationUnderRule49Subrule1BMade := True
       registrarArrangesHearingDate := True
       registrarGivesWrittenNoticeToParties := True
       judgeWhoPresidedAtTrialAvailable := True
       applicationHeardByTrialJudge := False
       applicationHeardByAnotherJudgeOfSameDivision := True } : Rule49LeaveApplicationSetDown2026) := by
  simp [ValidRule49LeaveApplicationSetDown2026]

example : ValidRule49LeaveApplicationSetDown2026
    ({ leaveApplicationUnderRule49Subrule1BMade := True
       registrarArrangesHearingDate := True
       registrarGivesWrittenNoticeToParties := True
       judgeWhoPresidedAtTrialAvailable := False
       applicationHeardByTrialJudge := False
       applicationHeardByAnotherJudgeOfSameDivision := True } : Rule49LeaveApplicationSetDown2026) := by
  simp [ValidRule49LeaveApplicationSetDown2026]

/-! Rule 49(2)–(4): notice of appeal and cross-appeal deadlines/content.
Rule 49(3)–(4) primary source: GN R.472/2013, GG 36638, pp. 11–12.
Rule 49(2) text is present in the supplied consolidation with an amendment
annotation to GN R.2642/1987; original Gazette page-image proof remains open. -/
structure Rule49NoticeOfAppealAndCrossAppeal2026 where
  leaveToAppealToFullCourtGranted : Prop
  daysFromLeaveToNoticeOfAppeal : Nat
  goodCauseExtensionForNoticeOfAppeal : Prop
  noticeOfAppealDeliveredToAllParties : Prop
  crossAppealNoticeDelivered : Prop
  daysFromNoticeOfAppealToCrossAppeal : Nat
  goodCauseExtensionForCrossAppeal : Prop
  crossAppealUsesAppealProcedureMutatisMutandis : Prop
  noticeOfAppealIdentifiesPartJudgmentOrOrder : Prop
  noticeOfAppealIdentifiesVariationSought : Prop
  crossAppealIdentifiesPartJudgmentOrOrder : Prop
  crossAppealIdentifiesVariationSought : Prop

def ValidRule49NoticeOfAppealAndCrossAppeal2026
    (n : Rule49NoticeOfAppealAndCrossAppeal2026) : Prop :=
  (n.leaveToAppealToFullCourtGranted →
    ((n.daysFromLeaveToNoticeOfAppeal ≤ 20 ∨
        n.goodCauseExtensionForNoticeOfAppeal) ∧
      n.noticeOfAppealDeliveredToAllParties)) ∧
  (n.crossAppealNoticeDelivered →
    (n.noticeOfAppealDeliveredToAllParties ∧
      (n.daysFromNoticeOfAppealToCrossAppeal ≤ 10 ∨
        n.goodCauseExtensionForCrossAppeal) ∧
      n.crossAppealUsesAppealProcedureMutatisMutandis)) ∧
  (n.noticeOfAppealDeliveredToAllParties →
    (n.noticeOfAppealIdentifiesPartJudgmentOrOrder ∧
      n.noticeOfAppealIdentifiesVariationSought)) ∧
  (n.crossAppealNoticeDelivered →
    (n.crossAppealIdentifiesPartJudgmentOrOrder ∧
      n.crossAppealIdentifiesVariationSought))

theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension
    (n : Rule49NoticeOfAppealAndCrossAppeal2026)
    (h : ValidRule49NoticeOfAppealAndCrossAppeal2026 n)
    (hLeave : n.leaveToAppealToFullCourtGranted) :
    (n.daysFromLeaveToNoticeOfAppeal ≤ 20 ∨
      n.goodCauseExtensionForNoticeOfAppeal) ∧
      n.noticeOfAppealDeliveredToAllParties :=
  ⟨(h.1 hLeave).1, (h.1 hLeave).2⟩

theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension
    (n : Rule49NoticeOfAppealAndCrossAppeal2026)
    (h : ValidRule49NoticeOfAppealAndCrossAppeal2026 n)
    (hCross : n.crossAppealNoticeDelivered) :
    n.daysFromNoticeOfAppealToCrossAppeal ≤ 10 ∨
      n.goodCauseExtensionForCrossAppeal :=
  ((h.2.1 hCross).2).1



/-! Rule 49(7)(b), GN R.6975/2025: registrar set-down after record delivery,
including at least 20 days' written notice. -/
structure Rule49RegistrarSetDown2026 where
  appealRecordDelivered : Prop
  registrarAssignsHearingDate : Prop
  appealOrCondonationSetDown : Prop
  partiesGivenAtLeast20DaysWrittenNotice : Prop

def ValidRule49RegistrarSetDown2026
    (s : Rule49RegistrarSetDown2026) : Prop :=
  s.appealRecordDelivered →
    (s.registrarAssignsHearingDate ∧ s.appealOrCondonationSetDown ∧
      s.partiesGivenAtLeast20DaysWrittenNotice)

theorem rule49_registrar_setdown_requires_twenty_days_notice
    (s : Rule49RegistrarSetDown2026)
    (h : ValidRule49RegistrarSetDown2026 s)
    (hRecord : s.appealRecordDelivered) :
    s.registrarAssignsHearingDate ∧ s.appealOrCondonationSetDown ∧
      s.partiesGivenAtLeast20DaysWrittenNotice :=
  h hRecord

/-! Rule 49(6)(a)(iii)–(b): confirmation of lapsing and reinstatement. -/
structure Rule49LapseConfirmation2026 where
  appealOrCrossAppealDeemedLapsed : Prop
  eitherPartyAppliesForConfirmation : Prop
  courtOrdersConfirmationOfLapse : Prop

def ValidRule49LapseConfirmation2026
    (l : Rule49LapseConfirmation2026) : Prop :=
  (l.eitherPartyAppliesForConfirmation →
    l.appealOrCrossAppealDeemedLapsed) ∧
  (l.courtOrdersConfirmationOfLapse →
    (l.appealOrCrossAppealDeemedLapsed ∧
      l.eitherPartyAppliesForConfirmation))

theorem rule49_confirmation_application_requires_lapse
    (l : Rule49LapseConfirmation2026)
    (h : ValidRule49LapseConfirmation2026 l)
    (hApplication : l.eitherPartyAppliesForConfirmation) :
    l.appealOrCrossAppealDeemedLapsed := h.1 hApplication

structure Rule49Reinstatement2026 where
  appealOrCrossAppealLapsed : Prop
  applicationByAppellantOrCrossAppellant : Prop
  goodCauseShown : Prop
  courtOrdersReinstatement : Prop

def ValidRule49Reinstatement2026
    (r : Rule49Reinstatement2026) : Prop :=
  r.courtOrdersReinstatement →
    (r.appealOrCrossAppealLapsed ∧
      r.applicationByAppellantOrCrossAppellant ∧
      r.goodCauseShown)

theorem rule49_reinstatement_requires_application_and_good_cause
    (r : Rule49Reinstatement2026)
    (h : ValidRule49Reinstatement2026 r)
    (hReinstated : r.courtOrdersReinstatement) :
    r.appealOrCrossAppealLapsed ∧
      r.applicationByAppellantOrCrossAppellant ∧
      r.goodCauseShown := h hReinstated

/-! Rule 49(16)–(18), GN R.2642/1987, GG 11045, pp. 28–29:
special service in intellectual-property statutory appeals, statutory
procedure priority, and urgent-appeal direction by the Judge President. -/

inductive Rule49IntellectualPropertyAppealAct
  | patentsAct1978
  | tradeMarksAct1963
  deriving DecidableEq, Repr

inductive Rule49IntellectualPropertyAgentType
  | patentAgent
  | tradeMarksAgent
  deriving DecidableEq, Repr

structure Rule49IntellectualPropertyAgentService where
  appealUnderAct : Rule49IntellectualPropertyAppealAct
  relevantAgentType : Rule49IntellectualPropertyAgentType
  respondentRepresentedByRelevantAgentInProceedings : Prop
  noticeServedOnRelevantAgent : Prop

def ValidRule49IntellectualPropertyAgentService
    (s : Rule49IntellectualPropertyAgentService) : Prop :=
  s.noticeServedOnRelevantAgent →
    (match s.appealUnderAct, s.relevantAgentType with
    | .patentsAct1978, .patentAgent =>
        s.respondentRepresentedByRelevantAgentInProceedings
    | .tradeMarksAct1963, .tradeMarksAgent =>
        s.respondentRepresentedByRelevantAgentInProceedings
    | _, _ => False)

theorem rule49_ip_notice_may_use_relevant_representative_agent
    (s : Rule49IntellectualPropertyAgentService)
    (h : ValidRule49IntellectualPropertyAgentService s)
    (hServed : s.noticeServedOnRelevantAgent) :
    match s.appealUnderAct, s.relevantAgentType with
    | .patentsAct1978, .patentAgent =>
        s.respondentRepresentedByRelevantAgentInProceedings
    | .tradeMarksAct1963, .tradeMarksAgent =>
        s.respondentRepresentedByRelevantAgentInProceedings
    | _, _ => False := h hServed

structure Rule49StatutoryAppealScope2026 where
  appealFromSupremeCourtUnderStatute : Prop
  statutePrescribesProcedureForMatter : Prop
  matterNotRegulatedByStatute : Prop
  Rule49ProcedureAppliedToUnregulatedMatter : Prop
  statutoryProcedureAppliedToRegulatedMatter : Prop

def ValidRule49StatutoryAppealScope2026
    (s : Rule49StatutoryAppealScope2026) : Prop :=
  (s.appealFromSupremeCourtUnderStatute ∧
    s.matterNotRegulatedByStatute →
      s.Rule49ProcedureAppliedToUnregulatedMatter) ∧
  (s.appealFromSupremeCourtUnderStatute ∧
    s.statutePrescribesProcedureForMatter →
      s.statutoryProcedureAppliedToRegulatedMatter)

theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter
    (s : Rule49StatutoryAppealScope2026)
    (h : ValidRule49StatutoryAppealScope2026 s)
    (hStatutoryAppeal : s.appealFromSupremeCourtUnderStatute)
    (hGap : s.matterNotRegulatedByStatute) :
    s.Rule49ProcedureAppliedToUnregulatedMatter :=
  h.1 ⟨hStatutoryAppeal, hGap⟩

structure Rule49UrgentAppealDirection2026 where
  contemplatedAppeal : Prop
  judgePresidentConsultsConcernedParties : Prop
  judgePresidentDirectsUrgentDisposal : Prop
  urgentDisposalTimeAndMannerSpecified : Prop

def ValidRule49UrgentAppealDirection2026
    (u : Rule49UrgentAppealDirection2026) : Prop :=
  u.judgePresidentDirectsUrgentDisposal →
    (u.contemplatedAppeal ∧
      u.judgePresidentConsultsConcernedParties ∧
      u.urgentDisposalTimeAndMannerSpecified)

theorem rule49_urgent_direction_requires_consultation_and_time_manner
    (u : Rule49UrgentAppealDirection2026)
    (h : ValidRule49UrgentAppealDirection2026 u)
    (hUrgent : u.judgePresidentDirectsUrgentDisposal) :
    u.contemplatedAppeal ∧
      u.judgePresidentConsultsConcernedParties ∧
      u.urgentDisposalTimeAndMannerSpecified := h hUrgent




/-! Rule 49(10), GN R.6975/2025: special-case appeal by agreement on an
    exclusively legal point, with the court retaining power to require the
    whole record. -/
structure Rule49SpecialCaseAppeal2026 where
  appealTurnsExclusivelyOnPointOfLaw : Prop
  partiesAgreeToSpecialCase : Prop
  appealSubmittedAsSpecialCase : Prop
  onlyNecessaryRecordPortionsDelivered : Prop
  courtOrdersWholeRecordMadeAvailable : Prop
  wholeRecordMadeAvailable : Prop

def ValidRule49SpecialCaseAppeal2026
    (s : Rule49SpecialCaseAppeal2026) : Prop :=
  (s.appealSubmittedAsSpecialCase →
    (s.appealTurnsExclusivelyOnPointOfLaw ∧
      s.partiesAgreeToSpecialCase ∧
      s.onlyNecessaryRecordPortionsDelivered)) ∧
  (s.courtOrdersWholeRecordMadeAvailable →
    s.wholeRecordMadeAvailable)

theorem rule49_special_case_requires_point_of_law_and_party_agreement
    (s : Rule49SpecialCaseAppeal2026)
    (h : ValidRule49SpecialCaseAppeal2026 s)
    (hSubmitted : s.appealSubmittedAsSpecialCase) :
    s.appealTurnsExclusivelyOnPointOfLaw ∧
      s.partiesAgreeToSpecialCase ∧
      s.onlyNecessaryRecordPortionsDelivered :=
  h.1 hSubmitted

theorem rule49_court_may_require_whole_record_in_special_case
    (s : Rule49SpecialCaseAppeal2026)
    (h : ValidRule49SpecialCaseAppeal2026 s)
    (hCourtOrders : s.courtOrdersWholeRecordMadeAvailable) :
    s.wholeRecordMadeAvailable := h.2 hCourtOrders

/-! Rule 49(9), GN R.6975/2025: consensual omission of immaterial appeal-record
    material, with a signed agreement and continuing court power to require
    the whole record. -/
structure Rule49RecordOmissionAgreement2026 where
  exhibitsOrAnnexuresOmitted : Prop
  omittedExhibitsOrAnnexuresHaveNoBearingOnAppealPoint : Prop
  immaterialPortionsOfLengthyDocumentsOmitted : Prop
  omissionAgreementSetsOutAllOmissions : Prop
  omissionAgreementSignedByParties : Prop
  omissionAgreementIncludedInAppealRecord : Prop
  courtOrdersWholeRecordMadeAvailable : Prop
  wholeRecordMadeAvailable : Prop

def ValidRule49RecordOmissionAgreement2026
    (a : Rule49RecordOmissionAgreement2026) : Prop :=
  (a.exhibitsOrAnnexuresOmitted →
    a.omittedExhibitsOrAnnexuresHaveNoBearingOnAppealPoint) ∧
  ((a.exhibitsOrAnnexuresOmitted ∨
      a.immaterialPortionsOfLengthyDocumentsOmitted) →
    (a.omissionAgreementSetsOutAllOmissions ∧
      a.omissionAgreementSignedByParties ∧
      a.omissionAgreementIncludedInAppealRecord)) ∧
  (a.courtOrdersWholeRecordMadeAvailable →
    a.wholeRecordMadeAvailable)

theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement
    (a : Rule49RecordOmissionAgreement2026)
    (h : ValidRule49RecordOmissionAgreement2026 a)
    (hOmitted : a.exhibitsOrAnnexuresOmitted ∨
      a.immaterialPortionsOfLengthyDocumentsOmitted) :
    a.omissionAgreementSetsOutAllOmissions ∧
      a.omissionAgreementSignedByParties ∧
      a.omissionAgreementIncludedInAppealRecord :=
  h.2.1 hOmitted

theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point
    (a : Rule49RecordOmissionAgreement2026)
    (h : ValidRule49RecordOmissionAgreement2026 a)
    (hOmitted : a.exhibitsOrAnnexuresOmitted) :
    a.omittedExhibitsOrAnnexuresHaveNoBearingOnAppealPoint :=
  h.1 hOmitted

theorem rule49_court_may_require_whole_record_after_omissions
    (a : Rule49RecordOmissionAgreement2026)
    (h : ValidRule49RecordOmissionAgreement2026 a)
    (hCourtOrders : a.courtOrdersWholeRecordMadeAvailable) :
    a.wholeRecordMadeAvailable := h.2.2 hCourtOrders





/-! ## Rule 1B — registered-user and service-desk duties -/

structure EJusticeRegisteredUserDuties where
  registeredUser : Prop
  emailAddressMaintained : Prop
  contactInformationAccurate : Prop
  changesUpdatedWithin24Hours : Prop
  documentLegibilityAndOrientationVerifiedBeforeUpload : Prop

def ValidEJusticeRegisteredUserDuties
    (u : EJusticeRegisteredUserDuties) : Prop :=
  u.registeredUser →
    (u.emailAddressMaintained ∧ u.contactInformationAccurate ∧
      u.changesUpdatedWithin24Hours ∧
      u.documentLegibilityAndOrientationVerifiedBeforeUpload)

structure EJusticeServiceDeskAssistance where
  userNeedsHelpWithSystem : Prop
  systemOperationExplained : Prop
  scanningAndPDFConversionAssisted : Prop
  filingAndLodgingAssisted : Prop
  registrationAssisted : Prop
  caseFileAccessAndCopyRequestsAssisted : Prop
  serviceOfNonInitiatingHardCopyOnRegisteredUserAssisted : Prop
  otherRequiredSystemAssistanceProvided : Prop

def ValidEJusticeServiceDeskAssistance
    (a : EJusticeServiceDeskAssistance) : Prop :=
  a.userNeedsHelpWithSystem →
    (a.systemOperationExplained ∧ a.scanningAndPDFConversionAssisted ∧
      a.filingAndLodgingAssisted ∧ a.registrationAssisted ∧
      a.caseFileAccessAndCopyRequestsAssisted ∧
      a.serviceOfNonInitiatingHardCopyOnRegisteredUserAssisted ∧
      a.otherRequiredSystemAssistanceProvided)



/-! ## GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A
Effective 30 January 2026.
-/

inductive Rule4AServiceMethod2026
  | handAtPhysicalServiceAddress
  | registeredPostToPostalAddress
  | facsimileToProvidedAddress
  | emailToProvidedAddress
  deriving DecidableEq, Repr

structure Rule4ASubsequentService2026 where
  notInitiatingProcessUnderRule4OneA : Prop
  physicalServiceAddressProvided : Prop
  postalServiceAddressProvided : Prop
  facsimileAddressProvided : Prop
  electronicMailAddressProvided : Prop
  methods : List Rule4AServiceMethod2026
  serviceEffected : Prop

/-- Rule 4A(1), as substituted by GN R.6975/2025: each channel is tied to
    the corresponding address supplied under the cross-referenced Rules. -/
def ValidRule4ASubsequentService2026
    (s : Rule4ASubsequentService2026) : Prop :=
  s.notInitiatingProcessUnderRule4OneA ∧ s.serviceEffected ∧
    s.methods ≠ [] ∧
    (∀ method, method ∈ s.methods →
      match method with
      | .handAtPhysicalServiceAddress => s.physicalServiceAddressProvided
      | .registeredPostToPostalAddress => s.postalServiceAddressProvided
      | .facsimileToProvidedAddress => s.facsimileAddressProvided
      | .emailToProvidedAddress => s.electronicMailAddressProvided)

theorem rule4a_each_service_method_requires_its_corresponding_address
    (s : Rule4ASubsequentService2026)
    (h : ValidRule4ASubsequentService2026 s)
    (method : Rule4AServiceMethod2026)
    (hIncluded : method ∈ s.methods) :
    match method with
    | .handAtPhysicalServiceAddress => s.physicalServiceAddressProvided
    | .registeredPostToPostalAddress => s.postalServiceAddressProvided
    | .facsimileToProvidedAddress => s.facsimileAddressProvided
    | .emailToProvidedAddress => s.electronicMailAddressProvided := by
  cases method with
  | handAtPhysicalServiceAddress =>
      exact h.2.2.2 .handAtPhysicalServiceAddress hIncluded
  | registeredPostToPostalAddress =>
      exact h.2.2.2 .registeredPostToPostalAddress hIncluded
  | facsimileToProvidedAddress =>
      exact h.2.2.2 .facsimileToProvidedAddress hIncluded
  | emailToProvidedAddress =>
      exact h.2.2.2 .emailToProvidedAddress hIncluded


structure Rule6UrgentOrderReconsideration2026 where
  orderGrantedInPersonAbsence : Prop
  orderGrantedInUrgentApplication : Prop
  reconsiderationInvokedByAffectedPerson : Prop
  reconsiderationNoticeDelivered : Prop
  matterSetDownForReconsideration : Prop

/-- The amended Rule 6(12)(c) confers an option ("may"), not an automatic
    obligation to seek reconsideration whenever an ex parte urgent order exists. -/
def ValidRule6UrgentOrderReconsideration2026
    (r : Rule6UrgentOrderReconsideration2026) : Prop :=
  (r.orderGrantedInPersonAbsence ∧ r.orderGrantedInUrgentApplication ∧
    r.reconsiderationInvokedByAffectedPerson) →
    (r.reconsiderationNoticeDelivered ∧ r.matterSetDownForReconsideration)

theorem rule6_urgent_reconsideration_is_not_automatic :
    ValidRule6UrgentOrderReconsideration2026
      { orderGrantedInPersonAbsence := True
        orderGrantedInUrgentApplication := True
        reconsiderationInvokedByAffectedPerson := False
        reconsiderationNoticeDelivered := False
        matterSetDownForReconsideration := False } := by
  simp [ValidRule6UrgentOrderReconsideration2026]

structure Rule37DocumentPreparationAllocation2026 where
  conventionalMethodUsed : Prop
  eJusticeSystemUsed : Prop
  conventionalBundleResponsiblePartyIdentified : Prop
  electronicBundleResponsiblePartyIdentified : Prop

def ValidRule37DocumentPreparationAllocation2026
    (a : Rule37DocumentPreparationAllocation2026) : Prop :=
  (a.conventionalMethodUsed →
    a.conventionalBundleResponsiblePartyIdentified) ∧
  (a.eJusticeSystemUsed →
    a.electronicBundleResponsiblePartyIdentified)

inductive Rule37AConferenceMethod2026
  | conventional
  | eJustice
  deriving DecidableEq, Repr

structure Rule37ACaseManagementConference2026 where
  conferenceMethod : Rule37AConferenceMethod2026
  judgeDeterminesMethod : Prop
  judgeDispensesWithAppearanceOfOneOrAllParties : Prop
  completeStatementOfIssuesConsidered : Prop
  conferenceRecordIncludedInCourtFile : Prop
  minutesIncluded : Prop
  judicialDirectionsIncluded : Prop
  issuesForTrialRecordIncluded : Prop
  settlementDiscussionsExcluded : Prop
  settlementOffersExcluded : Prop

def ValidRule37ACaseManagementConference2026
    (c : Rule37ACaseManagementConference2026) : Prop :=
  c.judgeDeterminesMethod ∧
  (c.judgeDispensesWithAppearanceOfOneOrAllParties →
    c.completeStatementOfIssuesConsidered) ∧
  c.conferenceRecordIncludedInCourtFile ∧
    c.minutesIncluded ∧ c.judicialDirectionsIncluded ∧
    c.issuesForTrialRecordIncluded ∧ c.settlementDiscussionsExcluded ∧
    c.settlementOffersExcluded



/-! ## GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62
Selected electronic-service, appeal-record and court-file gateways effective
30 January 2026. These structures formalise the amendment text, not every
existing requirement in the underlying rules.
-/

structure Rule49ACriminalAppealNotice2026 where
  leaveToAppealGranted : Prop
  daysAfterLeave : Nat
  appellantLegallyRepresented : Prop
  representativeElectronicallyNotifiesRegistrarAndDPP : Prop
  representativePhysicalAndEmailAddressesProvided : Prop
  unrepresentedAppellantElectronicallyOrConventionallyNotifies : Prop
  fullResidentialAndPostalAddressesProvided : Prop
  emailAddressProvidedIfAvailable : Prop

def ValidRule49ACriminalAppealNotice2026
    (n : Rule49ACriminalAppealNotice2026) : Prop :=
  n.leaveToAppealGranted →
    (n.daysAfterLeave ≤ 10 ∧
      (n.appellantLegallyRepresented →
        (n.representativeElectronicallyNotifiesRegistrarAndDPP ∧
          n.representativePhysicalAndEmailAddressesProvided)) ∧
      (¬ n.appellantLegallyRepresented →
        (n.unrepresentedAppellantElectronicallyOrConventionallyNotifies ∧
          n.fullResidentialAndPostalAddressesProvided ∧
          n.emailAddressProvidedIfAvailable)))

structure Rule49ACriminalRecord2026 where
  appealToFullCourtUnderSection315Subsection3 : Prop
  registrarPreparesElectronicRecord : Prop
  stateReceivesElectronicRecord : Prop
  appellantOrRepresentativeReceivesRecord : Prop
  prescribedFeePaid : Prop
  appellantUnableToPay : Prop
  recordProvidedWithoutFee : Prop
  writtenArgumentFiledSimultaneously : Prop
  eJusticeOperational : Prop
  fourHardCopiesFiledIfNoEJustice : Prop
  representedAppellantLegalRepresentativeResponsibleForRecord : Prop
  unrepresentedAppellantDPPResponsibleForRecord : Prop

def ValidRule49ACriminalRecord2026
    (r : Rule49ACriminalRecord2026) : Prop :=
  (r.appealToFullCourtUnderSection315Subsection3 →
    (r.registrarPreparesElectronicRecord ∧ r.stateReceivesElectronicRecord ∧
      r.appellantOrRepresentativeReceivesRecord)) ∧
  (r.appellantUnableToPay → r.recordProvidedWithoutFee) ∧
  (r.writtenArgumentFiledSimultaneously ∧
    (r.eJusticeOperational ∨ r.fourHardCopiesFiledIfNoEJustice)) ∧
  (r.representedAppellantLegalRepresentativeResponsibleForRecord ∨
    r.unrepresentedAppellantDPPResponsibleForRecord)

structure Rule50AppealSetDown2026 where
  appealNoted : Prop
  appellantApplies : Prop
  daysFromNotingAppealToAppellantApplication : Nat
  respondentApplies : Prop
  daysFromNotingAppealToRespondentApplication : Nat
  appellantHasNotApplied : Prop
  appealDeemedDulyProsecutedUponApplication : Prop
  applicationMadeInWriting : Prop
  noticeToAllOtherPartiesGiven : Prop
  noticeGivenSimultaneouslyWithApplication : Prop
  applicantLegallyRepresented : Prop
  applicantRepresentativePhysicalAndEmailAddressesProvided : Prop
  applicantResidentialAndPostalAddressesProvided : Prop
  applicantHasEmailAddress : Prop
  applicantEmailAddressProvidedIfAvailable : Prop

def ValidRule50AppealSetDown2026 (s : Rule50AppealSetDown2026) : Prop :=
  s.appealNoted →
    ((s.appellantApplies →
        (s.daysFromNotingAppealToAppellantApplication ≤ 40 ∧
          s.noticeToAllOtherPartiesGiven)) ∧
      (s.respondentApplies →
        (s.appellantHasNotApplied ∧ ¬ s.appellantApplies ∧
          s.daysFromNotingAppealToRespondentApplication ≥ 1 ∧
          s.daysFromNotingAppealToRespondentApplication ≤ 60 ∧
          s.noticeToAllOtherPartiesGiven)) ∧
      ((s.appellantApplies ∨ s.respondentApplies) →
        (s.applicationMadeInWriting ∧
          s.noticeToAllOtherPartiesGiven ∧
          s.noticeGivenSimultaneouslyWithApplication ∧
          (s.applicantLegallyRepresented →
            s.applicantRepresentativePhysicalAndEmailAddressesProvided) ∧
          (¬ s.applicantLegallyRepresented →
            (s.applicantResidentialAndPostalAddressesProvided ∧
              (s.applicantHasEmailAddress →
                s.applicantEmailAddressProvidedIfAvailable))))) ∧
      ((s.appellantApplies ∨ s.respondentApplies) →
        s.appealDeemedDulyProsecutedUponApplication))

theorem rule50_appellant_setdown_application_within_40_days
    (s : Rule50AppealSetDown2026)
    (h : ValidRule50AppealSetDown2026 s)
    (hNoted : s.appealNoted)
    (hApplied : s.appellantApplies) :
    s.daysFromNotingAppealToAppellantApplication ≤ 40 :=
  ((h hNoted).1 hApplied).1

theorem rule50_respondent_setdown_application_before_60_day_expiry
    (s : Rule50AppealSetDown2026)
    (h : ValidRule50AppealSetDown2026 s)
    (hNoted : s.appealNoted)
    (hApplied : s.respondentApplies) :
    s.daysFromNotingAppealToRespondentApplication ≥ 1 ∧
      s.daysFromNotingAppealToRespondentApplication ≤ 60 := by
  have hRespondent := (h hNoted).2.1 hApplied
  exact ⟨hRespondent.2.2.1, hRespondent.2.2.2.1⟩

theorem rule50_setdown_application_deems_appeal_duly_prosecuted
    (s : Rule50AppealSetDown2026)
    (h : ValidRule50AppealSetDown2026 s)
    (hNoted : s.appealNoted)
    (hApplied : s.appellantApplies ∨ s.respondentApplies) :
    s.appealDeemedDulyProsecutedUponApplication :=
  (h hNoted).2.2.2 hApplied



def rule50AppellantSetDownDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 50 4 40
    "date appeal is noted"

def rule50RespondentSetDownDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 50 1 60
    "date appeal is noted"

def rule50AppellantSetDownExpiry (notingDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule50AppellantSetDownDeadlineSpecification
    notingDate 100 .nextCourtDay 15

def rule50RespondentSetDownExpiry (notingDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule50RespondentSetDownDeadlineSpecification
    notingDate 100 .nextCourtDay 15

structure Rule50SetDownDateTimeline where
  notingDate : GregorianDate
  appellantApplicationDate : Option GregorianDate
  respondentApplicationDate : Option GregorianDate
  appellantHasNotApplied : Bool
  applicationMadeInWriting : Bool
  noticeToAllOtherPartiesGiven : Bool
  noticeGivenSimultaneouslyWithApplication : Bool
  deriving DecidableEq, Repr

def ValidRule50SetDownDateTimeline (s : Rule50SetDownDateTimeline) : Bool :=
  s.applicationMadeInWriting &&
    s.noticeToAllOtherPartiesGiven &&
    s.noticeGivenSimultaneouslyWithApplication &&
    match rule50AppellantSetDownExpiry s.notingDate,
        rule50RespondentSetDownExpiry s.notingDate with
    | some appellantDeadline, some respondentDeadline =>
        match s.appellantApplicationDate, s.respondentApplicationDate with
        | some appellantDate, none =>
            !s.appellantHasNotApplied &&
              gregorianDateOnOrBefore s.notingDate appellantDate &&
              gregorianDateOnOrBefore appellantDate appellantDeadline
        | none, some respondentDate =>
            s.appellantHasNotApplied &&
              gregorianDateStrictlyAfter respondentDate s.notingDate &&
              gregorianDateOnOrBefore respondentDate respondentDeadline
        | _, _ => false
    | _, _ => false

theorem rule50_appellant_setdown_deadline_is_forty_court_days :
    rule50AppellantSetDownExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 5, day := 21 } := by native_decide

theorem rule50_respondent_setdown_deadline_is_sixty_court_days :
    rule50RespondentSetDownExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 6, day := 19 } := by native_decide

theorem rule50_appellant_may_apply_on_day_forty :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := some { year := 2026, month := 5, day := 21 }
        respondentApplicationDate := none
        appellantHasNotApplied := false
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = true := by native_decide

theorem rule50_appellant_cannot_apply_after_day_forty :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := some { year := 2026, month := 5, day := 22 }
        respondentApplicationDate := none
        appellantHasNotApplied := false
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = false := by native_decide

theorem rule50_respondent_may_apply_before_appellant_deadline :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 3, day := 24 }
        appellantHasNotApplied := true
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = true := by native_decide

theorem rule50_respondent_may_apply_on_day_forty_one :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 5, day := 22 }
        appellantHasNotApplied := true
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = true := by native_decide

theorem rule50_respondent_may_apply_on_day_sixty :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 6, day := 19 }
        appellantHasNotApplied := true
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = true := by native_decide

theorem rule50_respondent_cannot_apply_after_day_sixty :
    ValidRule50SetDownDateTimeline
      { notingDate := { year := 2026, month := 3, day := 20 }
        appellantApplicationDate := none
        respondentApplicationDate := some { year := 2026, month := 6, day := 22 }
        appellantHasNotApplied := true
        applicationMadeInWriting := true
        noticeToAllOtherPartiesGiven := true
        noticeGivenSimultaneouslyWithApplication := true } = false := by native_decide

theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline :
    rule50AppellantSetDownExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2027, month := 2, day := 12 } := by native_decide

theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline :
    rule50RespondentSetDownExpiry { year := 2026, month := 12, day := 15 } =
      some { year := 2027, month := 3, day := 12 } := by native_decide

inductive Rule51ServiceChannel2026
  | eJustice
  | email
  | sheriffOrAuthorisedStateServer
  | registeredPostAsLastResort
  deriving DecidableEq, Repr

structure Rule51NoticeService2026 where
  channel : Rule51ServiceChannel2026
  eJusticeOperationalAndAccessible : Prop
  emailAddressProvided : Prop
  otherMeansAvailable : Prop
  noticeServed : Prop

def ValidRule51NoticeService2026 (s : Rule51NoticeService2026) : Prop :=
  s.noticeServed ∧
    (match s.channel with
    | .eJustice => s.eJusticeOperationalAndAccessible
    | .email => s.emailAddressProvided
    | .sheriffOrAuthorisedStateServer => True
    | .registeredPostAsLastResort => ¬ s.otherMeansAvailable)


structure Rule51IncarceratedAppellantNotice2026 where
  noticeUnderRule51Subrule5 : Prop
  noticeSentByEJusticeOrEmail : Prop
  appellantIncarcerated : Prop
  hardCopyServedOnCorrectionalCentreHead : Prop
  headDeliversHardCopyToAppellant : Prop

def ValidRule51IncarceratedAppellantNotice2026
    (n : Rule51IncarceratedAppellantNotice2026) : Prop :=
  n.noticeUnderRule51Subrule5 →
    ((n.appellantIncarcerated →
        (n.hardCopyServedOnCorrectionalCentreHead ∧
          n.headDeliversHardCopyToAppellant)) ∧
      (¬ n.appellantIncarcerated → n.noticeSentByEJusticeOrEmail))


structure Rule52ReservedQuestionRecord2026 where
  questionOfLawReserved : Prop
  oneCertifiedRecordCopyLodgedWithSCA : Prop
  oneRecordCopyDeliveredToState : Prop
  partiesAgreeOnlyPartOfRecordNecessary : Prop
  SCAMayCallForWholeRecord : Prop
  appellantRequestsElectronicCopy : Prop
  electronicCopyProvided : Prop
  prescribedFeePaid : Prop
  appellantUnableToPay : Prop
  copyProvidedWithoutFee : Prop
  appellantIncarcerated : Prop
  hardCopyServedOnCorrectionalCentreHead : Prop

def ValidRule52ReservedQuestionRecord2026
    (r : Rule52ReservedQuestionRecord2026) : Prop :=
  r.questionOfLawReserved →
    (r.oneCertifiedRecordCopyLodgedWithSCA ∧
      r.oneRecordCopyDeliveredToState ∧
      (r.partiesAgreeOnlyPartOfRecordNecessary →
        r.SCAMayCallForWholeRecord) ∧
      (r.appellantRequestsElectronicCopy →
        (r.electronicCopyProvided ∧
          (r.appellantUnableToPay → r.copyProvidedWithoutFee) ∧
          (¬ r.appellantUnableToPay → r.prescribedFeePaid))) ∧
      (r.appellantIncarcerated →
        r.hardCopyServedOnCorrectionalCentreHead))

/-! Rule 53(1) and (3), as amended by GN R.6975/2025, GG 53897,
    effective 30 January 2026. The 2026 text changes the review decision-maker
    scope wording, requires service (not merely delivery) on the decision-maker
    and affected parties, and replaces the former record-access procedure. -/

inductive Rule53ReviewDecisionMaker2026
  | lowerCourt
  | tribunal
  | board
  | officerPerformingJudicialFunction
  | officerPerformingQuasiJudicialFunction
  | officerPerformingAdministrativeFunction
  deriving DecidableEq, Repr

structure Rule53ReviewRecordAccess2026 where
  decisionMaker : Rule53ReviewDecisionMaker2026
  noticeOfMotionReceived : Prop
  noticeOfMotionDirectedToAndServedOnDecisionMaker : Prop
  noticeOfMotionServedOnAllAffectedParties : Prop
  daysFromNoticeReceiptToRecordDispatch : Nat
  recordAndReasonsSentToRegistrar : Prop
  applicantNotifiedOfDispatch : Prop
  eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess : Prop
  eJusticeSystemOperational : Prop
  applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess : Prop
  hardCopyRequested : Prop
  prescribedCopyChargePaid : Prop
  copyOfRecordMadeAvailable : Prop
  recordMadeAvailableThroughEJustice : Prop
  recordEmailedToApplicant : Prop
  hardCopyMadeAvailable : Prop
  necessaryPortionsFurnishedToRegistrar : Prop
  necessaryPortionsFurnishedThroughEJustice : Prop
  necessaryPortionsFurnishedByEmail : Prop
  necessaryPortionsLodgedAsHardCopy : Prop
  transcriptionCostsIncurred : Prop
  applicantBearsTranscriptionCosts : Prop
  transcriptionCostsAreCostsInTheCause : Prop

def ValidRule53ReviewRecordAccess2026
    (r : Rule53ReviewRecordAccess2026) : Prop :=
  r.noticeOfMotionReceived →
    (r.noticeOfMotionDirectedToAndServedOnDecisionMaker ∧
      r.noticeOfMotionServedOnAllAffectedParties ∧
      r.daysFromNoticeReceiptToRecordDispatch ≤ 15 ∧
      r.recordAndReasonsSentToRegistrar ∧
      r.applicantNotifiedOfDispatch ∧
      ((r.eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess →
          (r.copyOfRecordMadeAvailable ∧ r.recordMadeAvailableThroughEJustice)) ∧
        (r.applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess →
          (r.copyOfRecordMadeAvailable ∧ r.recordEmailedToApplicant)) ∧
        (r.hardCopyRequested →
          (r.copyOfRecordMadeAvailable ∧ r.prescribedCopyChargePaid ∧
            r.hardCopyMadeAvailable)) ∧
        (r.necessaryPortionsFurnishedToRegistrar ∧
          ((r.necessaryPortionsFurnishedThroughEJustice →
              r.eJusticeSystemOperational) ∧
            (r.necessaryPortionsFurnishedThroughEJustice ∨
              r.necessaryPortionsFurnishedByEmail ∨
              r.necessaryPortionsLodgedAsHardCopy))) ∧
        (r.transcriptionCostsIncurred →
          (r.applicantBearsTranscriptionCosts ∧
            r.transcriptionCostsAreCostsInTheCause)) ∧
        (r.copyOfRecordMadeAvailable ∧
          (r.eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess ∨
            r.applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess ∨
            r.hardCopyRequested))))


theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties
    (r : Rule53ReviewRecordAccess2026)
    (h : ValidRule53ReviewRecordAccess2026 r)
    (hNotice : r.noticeOfMotionReceived) :
    r.noticeOfMotionDirectedToAndServedOnDecisionMaker ∧
      r.noticeOfMotionServedOnAllAffectedParties := by
  have hValid := h hNotice
  exact ⟨hValid.1, hValid.2.1⟩



theorem rule53_record_access_follows_current_2026_channel_conditions
    (r : Rule53ReviewRecordAccess2026)
    (h : ValidRule53ReviewRecordAccess2026 r)
    (hNotice : r.noticeOfMotionReceived) :
    (r.eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess →
      (r.copyOfRecordMadeAvailable ∧ r.recordMadeAvailableThroughEJustice)) ∧
    (r.applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess →
      (r.copyOfRecordMadeAvailable ∧ r.recordEmailedToApplicant)) ∧
    (r.hardCopyRequested →
      (r.copyOfRecordMadeAvailable ∧ r.prescribedCopyChargePaid ∧
        r.hardCopyMadeAvailable)) ∧
    (r.necessaryPortionsFurnishedToRegistrar ∧
      ((r.necessaryPortionsFurnishedThroughEJustice →
          r.eJusticeSystemOperational) ∧
        (r.necessaryPortionsFurnishedThroughEJustice ∨
          r.necessaryPortionsFurnishedByEmail ∨
          r.necessaryPortionsLodgedAsHardCopy))) ∧
    (r.transcriptionCostsIncurred →
      (r.applicantBearsTranscriptionCosts ∧
        r.transcriptionCostsAreCostsInTheCause)) ∧
    (r.copyOfRecordMadeAvailable ∧
      (r.eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess ∨
        r.applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess ∨
        r.hardCopyRequested)) := by
  have hValid := h hNotice
  exact hValid.2.2.2.2.2

/-! Positive and negative executable witnesses for the three Rule 53(3)(a)
    access channels. These examples also ensure that an empty channel selection
    cannot satisfy the registrar's obligation to make the record available. -/

example : ValidRule53ReviewRecordAccess2026
    { decisionMaker := .lowerCourt
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := True
      eJusticeSystemOperational := True
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := False
      hardCopyRequested := False
      prescribedCopyChargePaid := False
      copyOfRecordMadeAvailable := True
      recordMadeAvailableThroughEJustice := True
      recordEmailedToApplicant := False
      hardCopyMadeAvailable := False
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := True
      necessaryPortionsFurnishedByEmail := False
      necessaryPortionsLodgedAsHardCopy := False
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]

example : ValidRule53ReviewRecordAccess2026
    { decisionMaker := .tribunal
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := False
      eJusticeSystemOperational := False
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := True
      hardCopyRequested := False
      prescribedCopyChargePaid := False
      copyOfRecordMadeAvailable := True
      recordMadeAvailableThroughEJustice := False
      recordEmailedToApplicant := True
      hardCopyMadeAvailable := False
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := False
      necessaryPortionsFurnishedByEmail := True
      necessaryPortionsLodgedAsHardCopy := False
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]

example : ValidRule53ReviewRecordAccess2026
    { decisionMaker := .board
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := False
      eJusticeSystemOperational := False
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := False
      hardCopyRequested := True
      prescribedCopyChargePaid := True
      copyOfRecordMadeAvailable := True
      recordMadeAvailableThroughEJustice := False
      recordEmailedToApplicant := False
      hardCopyMadeAvailable := True
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := False
      necessaryPortionsFurnishedByEmail := False
      necessaryPortionsLodgedAsHardCopy := True
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]

example : ¬ ValidRule53ReviewRecordAccess2026
    { decisionMaker := .lowerCourt
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := False
      eJusticeSystemOperational := False
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := False
      hardCopyRequested := False
      prescribedCopyChargePaid := False
      copyOfRecordMadeAvailable := False
      recordMadeAvailableThroughEJustice := False
      recordEmailedToApplicant := False
      hardCopyMadeAvailable := False
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := False
      necessaryPortionsFurnishedByEmail := True
      necessaryPortionsLodgedAsHardCopy := False
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]

example : ¬ ValidRule53ReviewRecordAccess2026
    { decisionMaker := .lowerCourt
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := False
      eJusticeSystemOperational := False
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := False
      hardCopyRequested := True
      prescribedCopyChargePaid := False
      copyOfRecordMadeAvailable := True
      recordMadeAvailableThroughEJustice := False
      recordEmailedToApplicant := False
      hardCopyMadeAvailable := True
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := False
      necessaryPortionsFurnishedByEmail := False
      necessaryPortionsLodgedAsHardCopy := True
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]

example : ¬ ValidRule53ReviewRecordAccess2026
    { decisionMaker := .lowerCourt
      noticeOfMotionReceived := True
      noticeOfMotionDirectedToAndServedOnDecisionMaker := True
      noticeOfMotionServedOnAllAffectedParties := True
      daysFromNoticeReceiptToRecordDispatch := 15
      recordAndReasonsSentToRegistrar := True
      applicantNotifiedOfDispatch := True
      eJusticeOperationalAndApplicantOrLegalRepresentativeHasAccess := True
      eJusticeSystemOperational := True
      applicantOrLegalRepresentativeHasChosenEmailAddressButNoEJusticeAccess := False
      hardCopyRequested := False
      prescribedCopyChargePaid := False
      copyOfRecordMadeAvailable := True
      recordMadeAvailableThroughEJustice := False
      recordEmailedToApplicant := False
      hardCopyMadeAvailable := False
      necessaryPortionsFurnishedToRegistrar := True
      necessaryPortionsFurnishedThroughEJustice := True
      necessaryPortionsFurnishedByEmail := False
      necessaryPortionsLodgedAsHardCopy := False
      transcriptionCostsIncurred := False
      applicantBearsTranscriptionCosts := False
      transcriptionCostsAreCostsInTheCause := False } := by
  simp [ValidRule53ReviewRecordAccess2026]


def rule53RecordDispatchDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 53 1 15
    "date notice of motion is received"

def rule53RecordDispatchExpiry (noticeReceived : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule53RecordDispatchDeadlineSpecification
    noticeReceived 30 .nextCourtDay 15

structure Rule53RecordDispatchDates where
  noticeOfMotionReceived : GregorianDate
  recordDispatched : GregorianDate
  recordAndReasonsSentToRegistrar : Bool
  applicantNotifiedOfDispatch : Bool
  deriving DecidableEq, Repr

def ValidRule53RecordDispatchDates (r : Rule53RecordDispatchDates) : Bool :=
  r.recordAndReasonsSentToRegistrar &&
    r.applicantNotifiedOfDispatch &&
    gregorianDateOnOrBefore r.noticeOfMotionReceived r.recordDispatched &&
    match rule53RecordDispatchExpiry r.noticeOfMotionReceived with
    | none => false
    | some deadline => gregorianDateOnOrBefore r.recordDispatched deadline

theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter :
    rule53RecordDispatchExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule53_record_dispatch_valid_on_court_day_deadline :
    ValidRule53RecordDispatchDates
      { noticeOfMotionReceived := { year := 2026, month := 3, day := 20 }
        recordDispatched := { year := 2026, month := 4, day := 14 }
        recordAndReasonsSentToRegistrar := true
        applicantNotifiedOfDispatch := true } = true := by native_decide

theorem rule53_record_dispatch_rejects_day_after_court_day_deadline :
    ValidRule53RecordDispatchDates
      { noticeOfMotionReceived := { year := 2026, month := 3, day := 20 }
        recordDispatched := { year := 2026, month := 4, day := 15 }
        recordAndReasonsSentToRegistrar := true
        applicantNotifiedOfDispatch := true } = false := by native_decide

/-! Rule 53(2), (4)–(7): notice contents, amendment, opposition,
    replying affidavits and imported Rule 6 set-down procedure.
    The time limits use Rule 1's default day computation as represented by
    ruleCourtDayDeadlineSpecification. -/

/-! Rule 53(1) scope and paragraph (a): statutory saving clause,
    reviewable decision-maker classes, service and show-cause relief. -/

structure Rule53ReviewNoticeScope2026 where
  decisionMaker : Rule53ReviewDecisionMaker2026
  proceedingSeeksReviewOfDecisionOrProceedings : Prop
  anotherLawOtherwiseProvides : Prop
  noticeOfMotionUsed : Prop
  noticeDirectedToAndServedOnDecisionMaker : Prop
  noticeServedOnAllAffectedParties : Prop
  noticeCallsOnRecipientsToShowCause : Prop
  reliefSoughtIsReviewCorrectionOrSettingAside : Prop

def ValidRule53ReviewNoticeScope2026 (r : Rule53ReviewNoticeScope2026) : Prop :=
  (r.proceedingSeeksReviewOfDecisionOrProceedings →
    (r.anotherLawOtherwiseProvides ∨ r.noticeOfMotionUsed)) ∧
  (r.noticeOfMotionUsed →
    (r.noticeDirectedToAndServedOnDecisionMaker ∧
      r.noticeServedOnAllAffectedParties ∧
      r.noticeCallsOnRecipientsToShowCause ∧
      r.reliefSoughtIsReviewCorrectionOrSettingAside))

theorem rule53_subrule1_saving_clause_and_show_cause_relief
    (r : Rule53ReviewNoticeScope2026)
    (h : ValidRule53ReviewNoticeScope2026 r)
    (hReview : r.proceedingSeeksReviewOfDecisionOrProceedings)
    (hNoAlternativeLaw : ¬ r.anotherLawOtherwiseProvides) :
    r.noticeOfMotionUsed ∧
      r.noticeDirectedToAndServedOnDecisionMaker ∧
      r.noticeServedOnAllAffectedParties ∧
      r.noticeCallsOnRecipientsToShowCause ∧
      r.reliefSoughtIsReviewCorrectionOrSettingAside := by
  have hNotice : r.noticeOfMotionUsed := by
    rcases h.1 hReview with hAlternative | hNotice
    · exact False.elim (hNoAlternativeLaw hAlternative)
    · exact hNotice
  have hRequirements := h.2 hNotice
  exact ⟨hNotice, hRequirements.1, hRequirements.2.1,
    hRequirements.2.2.1, hRequirements.2.2.2⟩

inductive Rule53OppositionNoticeTrigger
  | originalNotice
  | amendedNotice
  deriving DecidableEq, Repr

/-! Rule 6 set-down routes imported into Rule 53(7), modelled by their
    distinct procedural triggers rather than a generic compliance flag. -/

inductive Rule6SetDownRoute2026
  | unopposedApplication
  | answeringAffidavitAndReply
  | answeringAffidavitWithoutReply
  | questionOfLawNotice
  deriving DecidableEq, Repr

structure Rule6SetDownProcedure2026 where
  route : Rule6SetDownRoute2026
  unopposedSetDownNoticeBeforeNoonOnCourtDayButOneBeforeHearing : Prop
  applicantAppliedForAllocationWithinFiveDays : Prop
  applicantFailedToApplyWithinApplicableWindow : Prop
  respondentAppliedImmediatelyAfterExpiry : Prop
  registrarAllocatedHearingDate : Prop
  writtenNoticeOfAllocatedDateGivenToOppositePartyWithinFiveDays : Prop

def ValidRule6SetDownProcedure2026 (r : Rule6SetDownProcedure2026) : Prop :=
  (match r.route with
    | .unopposedApplication =>
        r.unopposedSetDownNoticeBeforeNoonOnCourtDayButOneBeforeHearing
    | .answeringAffidavitAndReply =>
        (r.applicantAppliedForAllocationWithinFiveDays ∨
          (r.applicantFailedToApplyWithinApplicableWindow ∧
            r.respondentAppliedImmediatelyAfterExpiry))
    | .answeringAffidavitWithoutReply =>
        (r.applicantAppliedForAllocationWithinFiveDays ∨
          (r.applicantFailedToApplyWithinApplicableWindow ∧
            r.respondentAppliedImmediatelyAfterExpiry))
    | .questionOfLawNotice =>
        (r.applicantAppliedForAllocationWithinFiveDays ∨
          (r.applicantFailedToApplyWithinApplicableWindow ∧
            r.respondentAppliedImmediatelyAfterExpiry))) ∧
  (r.respondentAppliedImmediatelyAfterExpiry →
    r.applicantFailedToApplyWithinApplicableWindow) ∧
  (r.registrarAllocatedHearingDate →
    r.writtenNoticeOfAllocatedDateGivenToOppositePartyWithinFiveDays)

structure Rule53ReviewProcedure2026 where
  decisionOrProceedingsIdentified : Prop
  supportingAffidavitSetsOutGroundsFactsAndCircumstances : Prop
  registrarMadeRecordAvailable : Prop
  applicantAmendsNoticeOrSupportingAffidavit : Prop
  daysFromRecordAvailabilityToAmendment : Nat
  amendmentNoticeAndAccompanyingAffidavitDelivered : Prop
  opponentDesiresToOppose : Prop
  oppositionNoticeTrigger : Rule53OppositionNoticeTrigger
  daysFromOppositionTriggerReceiptToOppositionNotice : Nat
  oppositionNoticeDeliveredToApplicant : Prop
  opponentAppointedPhysicalAddressWithin25Km : Prop
  opponentEmailAddressAvailable : Prop
  opponentAppointedEmailAddressWhenAvailable : Prop
  opponentPostalOrFaxAddressAvailable : Prop
  opponentStatedPostalOrFaxAddressWhenAvailable : Prop
  opponentDesiresToDeliverAnsweringAffidavit : Prop
  daysFromExpiryOfSubrule4WindowToAnsweringAffidavit : Nat
  answeringAffidavitDelivered : Prop
  answeringAffidavitServedOnApplicant : Prop
  applicantDeliversReplyingAffidavit : Prop
  daysFromAnsweringAffidavitServiceToReply : Nat
  courtPermitsFurtherAffidavits : Prop
  furtherAffidavitDelivered : Prop
  reviewProceedingsSetDown : Prop
  rule6SetDownProcedureAppliedMutatisMutandis : Prop
  rule6SetDownProcedure : Rule6SetDownProcedure2026

def ValidRule53ReviewProcedure2026 (r : Rule53ReviewProcedure2026) : Prop :=
  r.decisionOrProceedingsIdentified ∧
  r.supportingAffidavitSetsOutGroundsFactsAndCircumstances ∧
  (r.applicantAmendsNoticeOrSupportingAffidavit →
    (r.registrarMadeRecordAvailable ∧
      r.daysFromRecordAvailabilityToAmendment ≤ 10 ∧
      r.amendmentNoticeAndAccompanyingAffidavitDelivered)) ∧
  (r.opponentDesiresToOppose →
    (r.daysFromOppositionTriggerReceiptToOppositionNotice ≤ 15 ∧
      r.oppositionNoticeDeliveredToApplicant ∧
      r.opponentAppointedPhysicalAddressWithin25Km ∧
      (r.opponentEmailAddressAvailable →
        r.opponentAppointedEmailAddressWhenAvailable) ∧
      (r.opponentPostalOrFaxAddressAvailable →
        r.opponentStatedPostalOrFaxAddressWhenAvailable) ∧
      (r.opponentDesiresToDeliverAnsweringAffidavit →
        (r.daysFromExpiryOfSubrule4WindowToAnsweringAffidavit ≤ 30 ∧
          r.answeringAffidavitDelivered)))) ∧
  (r.applicantDeliversReplyingAffidavit →
    (r.answeringAffidavitServedOnApplicant ∧
      r.daysFromAnsweringAffidavitServiceToReply ≤ 10)) ∧
  (r.furtherAffidavitDelivered → r.courtPermitsFurtherAffidavits) ∧
  (r.reviewProceedingsSetDown →
    (r.rule6SetDownProcedureAppliedMutatisMutandis ∧
      ValidRule6SetDownProcedure2026 r.rule6SetDownProcedure))

theorem rule53_subrule2_requires_identification_and_supporting_affidavit
    (r : Rule53ReviewProcedure2026)
    (h : ValidRule53ReviewProcedure2026 r) :
    r.decisionOrProceedingsIdentified ∧
      r.supportingAffidavitSetsOutGroundsFactsAndCircumstances := by
  exact ⟨h.1, h.2.1⟩

theorem rule53_subrule4_amendment_is_limited_to_ten_days
    (r : Rule53ReviewProcedure2026)
    (h : ValidRule53ReviewProcedure2026 r)
    (hAmend : r.applicantAmendsNoticeOrSupportingAffidavit) :
    r.registrarMadeRecordAvailable ∧
      r.daysFromRecordAvailabilityToAmendment ≤ 10 ∧
      r.amendmentNoticeAndAccompanyingAffidavitDelivered := by
  exact h.2.2.1 hAmend

theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days
    (r : Rule53ReviewProcedure2026)
    (h : ValidRule53ReviewProcedure2026 r)
    (hOpposes : r.opponentDesiresToOppose) :
    r.daysFromOppositionTriggerReceiptToOppositionNotice ≤ 15 ∧
      r.oppositionNoticeDeliveredToApplicant ∧
      r.opponentAppointedPhysicalAddressWithin25Km := by
  have hOpposition := h.2.2.2.1 hOpposes
  exact ⟨hOpposition.1, hOpposition.2.1, hOpposition.2.2.1⟩

theorem rule53_subrule7_imports_rule6_setdown_procedure
    (r : Rule53ReviewProcedure2026)
    (h : ValidRule53ReviewProcedure2026 r)
    (hSetDown : r.reviewProceedingsSetDown) :
    r.rule6SetDownProcedureAppliedMutatisMutandis := by
  exact (h.2.2.2.2.2.2 hSetDown).1

theorem rule53_subrule7_requires_valid_rule6_setdown_route
    (r : Rule53ReviewProcedure2026)
    (h : ValidRule53ReviewProcedure2026 r)
    (hSetDown : r.reviewProceedingsSetDown) :
    ValidRule6SetDownProcedure2026 r.rule6SetDownProcedure := by
  exact (h.2.2.2.2.2.2 hSetDown).2

def rule53ApplicantAmendmentDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 53 4 10
    "date the registrar makes the record available to the applicant"

def rule53OppositionNoticeDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 53 5 15
    "date the opponent receives the notice of motion or amended notice"

def rule53OppositionAffidavitDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 53 5 30
    "expiry of the applicant's Rule 53(4) amendment period"

def rule53ReplyAffidavitDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 53 6 10
    "date the applicant is served with the answering affidavit under Rule 6(5)(e)"

def rule53ApplicantAmendmentExpiry (recordAvailable : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule53ApplicantAmendmentDeadlineSpecification
    recordAvailable 30 .nextCourtDay 15

def rule53OppositionNoticeExpiry (noticeReceived : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule53OppositionNoticeDeadlineSpecification
    noticeReceived 30 .nextCourtDay 15

def rule53OppositionAffidavitExpiry (subrule4WindowExpiry : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule53OppositionAffidavitDeadlineSpecification
    subrule4WindowExpiry 45 .nextCourtDay 15

def rule53ReplyAffidavitExpiry (answeringAffidavitServed : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule53ReplyAffidavitDeadlineSpecification
    answeringAffidavitServed 30 .nextCourtDay 15

def rule53DeadlineSatisfied (spec : DeadlineSpecification)
    (triggerDate deliveryDate : GregorianDate) (searchFuel adjustmentFuel : Nat) : Bool :=
  match resolveSouthAfricanDeadlineExpiry spec triggerDate searchFuel
      .nextCourtDay adjustmentFuel with
  | none => false
  | some deadline => gregorianDateOnOrBefore deliveryDate deadline

theorem rule53_amendment_deadline_accepts_tenth_court_day :
    rule53DeadlineSatisfied rule53ApplicantAmendmentDeadlineSpecification
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 4, day := 7 } 30 15 = true := by native_decide

theorem rule53_amendment_deadline_rejects_eleventh_court_day :
    rule53DeadlineSatisfied rule53ApplicantAmendmentDeadlineSpecification
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 4, day := 8 } 30 15 = false := by native_decide

theorem rule53_opposition_notice_accepts_fifteenth_court_day :
    rule53DeadlineSatisfied rule53OppositionNoticeDeadlineSpecification
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 4, day := 14 } 30 15 = true := by native_decide

theorem rule53_opposition_notice_rejects_sixteenth_court_day :
    rule53DeadlineSatisfied rule53OppositionNoticeDeadlineSpecification
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 4, day := 15 } 30 15 = false := by native_decide

theorem rule53_opposition_affidavit_accepts_thirtieth_court_day :
    rule53DeadlineSatisfied rule53OppositionAffidavitDeadlineSpecification
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 5, day := 21 } 45 15 = true := by native_decide

theorem rule53_opposition_affidavit_rejects_thirty_first_court_day :
    rule53DeadlineSatisfied rule53OppositionAffidavitDeadlineSpecification
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 5, day := 22 } 45 15 = false := by native_decide

theorem rule53_reply_affidavit_accepts_tenth_court_day :
    rule53DeadlineSatisfied rule53ReplyAffidavitDeadlineSpecification
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 4, day := 21 } 30 15 = true := by native_decide

theorem rule53_reply_affidavit_rejects_eleventh_court_day :
    rule53DeadlineSatisfied rule53ReplyAffidavitDeadlineSpecification
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 4, day := 22 } 30 15 = false := by native_decide

theorem rule53_amendment_window_counts_ten_court_days_across_easter :
    rule53ApplicantAmendmentExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 7 } := by native_decide

theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter :
    rule53OppositionNoticeExpiry { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window :
    rule53OppositionAffidavitExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 5, day := 21 } := by native_decide

theorem rule53_reply_affidavit_counts_ten_court_days :
    rule53ReplyAffidavitExpiry { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 21 } := by native_decide

structure Rule62CourtFileAndBundle2026 where
  moreThanOneJudgeHearsMatter : Prop
  additionalJudgeReceivesPleadingsNoticesAnnexuresAndAffidavits : Prop
  documentsClearAndLegible : Prop
  printedDocumentsFiled : Prop
  printedDocumentsBlackInkSingleSidedA4 : Prop
  respondentRepresentedAffidavitFiled : Prop
  respondentAffidavitHasRepresentativeNameAndEmail : Prop
  publicRequestsCourtFileAccess : Prop
  accessByRegistrarOffice : Prop
  accessThroughEJustice : Prop
  accessByEmail : Prop
  electronicTrialBundlePrepared : Prop
  electronicTrialBundleAsPDF : Prop
  nonPdfDocumentInBundle : Prop
  documentCannotBeConvertedToPDF : Prop
  nonPdfDocumentConvertedByPartyAgreement : Prop
  originalNonPdfFormatRetained : Prop
  nonEJusticeUserNeedsAssistance : Prop
  nonEJusticeUserAssistedByServiceDesk : Prop

def ValidRule62CourtFileAndBundle2026
    (r : Rule62CourtFileAndBundle2026) : Prop :=
  (r.moreThanOneJudgeHearsMatter →
    r.additionalJudgeReceivesPleadingsNoticesAnnexuresAndAffidavits) ∧
  r.documentsClearAndLegible ∧
  (r.printedDocumentsFiled → r.printedDocumentsBlackInkSingleSidedA4) ∧
  (r.respondentRepresentedAffidavitFiled →
    r.respondentAffidavitHasRepresentativeNameAndEmail) ∧
  (r.publicRequestsCourtFileAccess →
    (r.accessByRegistrarOffice ∨ r.accessThroughEJustice ∨ r.accessByEmail)) ∧
  (r.electronicTrialBundlePrepared →
    (r.electronicTrialBundleAsPDF ∨
      (r.documentCannotBeConvertedToPDF ∧
        r.nonPdfDocumentConvertedByPartyAgreement ∧
        r.originalNonPdfFormatRetained))) ∧
  (r.nonPdfDocumentInBundle →
    (r.documentCannotBeConvertedToPDF ∧
      r.nonPdfDocumentConvertedByPartyAgreement ∧
      r.originalNonPdfFormatRetained)) ∧
  (r.nonEJusticeUserNeedsAssistance →
    r.nonEJusticeUserAssistedByServiceDesk)



structure EJusticeTrialExhibit2026 where
  partiesAgreeOnExhibit : Prop
  conventionalMethodRequired : Prop
  exhibitMarkedAndFiledOnEJustice : Prop
  exhibitCanBeMaintainedElectronically : Prop
  exhibitMaintainedInElectronicFormatForCourtRecord : Prop

def ValidEJusticeTrialExhibit2026 (e : EJusticeTrialExhibit2026) : Prop :=
  (e.partiesAgreeOnExhibit ∧ ¬ e.conventionalMethodRequired →
    e.exhibitMarkedAndFiledOnEJustice) ∧
  (e.exhibitCanBeMaintainedElectronically →
    e.exhibitMaintainedInElectronicFormatForCourtRecord)



structure EJusticeSystemScope2026 where
  courtSystemOperational : Prop
  summonsesAndApplicationsIssued : Prop
  documentsServed : Prop
  documentsFiledAndRecordsLodged : Prop
  hearingsConducted : Prop
  electronicCourtFilesAccessible : Prop
  appealsAndReviewsIncluded : Prop

def ValidEJusticeSystemScope2026 (s : EJusticeSystemScope2026) : Prop :=
  s.courtSystemOperational →
    (s.summonsesAndApplicationsIssued ∧ s.documentsServed ∧
      s.documentsFiledAndRecordsLodged ∧ s.hearingsConducted ∧
      s.electronicCourtFilesAccessible ∧ s.appealsAndReviewsIncluded)

structure EJusticeRegisteredUserReceipt2026 where
  recipientIsRegisteredUser : Prop
  recipientIsPartyOrOnRecordInMatter : Prop
  documentReceivedFromRegisteredUserThroughSystem : Prop
  registrarSendsThroughSystem : Prop
  courtSendsThroughSystem : Prop
  serviceRequiredOnRegisteredUser : Prop
  serviceThroughSystemAtRegisteredEmailAddress : Prop
  deemedServiceAtRegisteredEmailAddress : Prop

def ValidEJusticeRegisteredUserReceipt2026
    (r : EJusticeRegisteredUserReceipt2026) : Prop :=
  (r.documentReceivedFromRegisteredUserThroughSystem →
    (r.recipientIsRegisteredUser ∧ r.recipientIsPartyOrOnRecordInMatter)) ∧
  (r.registrarSendsThroughSystem →
    r.recipientIsRegisteredUser) ∧
  (r.courtSendsThroughSystem → r.recipientIsRegisteredUser) ∧
  (r.serviceRequiredOnRegisteredUser ∧
    r.serviceThroughSystemAtRegisteredEmailAddress →
      r.deemedServiceAtRegisteredEmailAddress)

theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record
    (r : EJusticeRegisteredUserReceipt2026)
    (h : ValidEJusticeRegisteredUserReceipt2026 r)
    (hReceived : r.documentReceivedFromRegisteredUserThroughSystem) :
    r.recipientIsRegisteredUser ∧ r.recipientIsPartyOrOnRecordInMatter :=
  h.1 hReceived

theorem ejustice_registrar_transmission_requires_registered_recipient
    (r : EJusticeRegisteredUserReceipt2026)
    (h : ValidEJusticeRegisteredUserReceipt2026 r)
    (hSent : r.registrarSendsThroughSystem) :
    r.recipientIsRegisteredUser := h.2.1 hSent

theorem ejustice_registered_email_service_is_deemed_service
    (r : EJusticeRegisteredUserReceipt2026)
    (h : ValidEJusticeRegisteredUserReceipt2026 r)
    (hRequired : r.serviceRequiredOnRegisteredUser)
    (hSystem : r.serviceThroughSystemAtRegisteredEmailAddress) :
    r.deemedServiceAtRegisteredEmailAddress :=
  h.2.2.2 ⟨hRequired, hSystem⟩

structure EJusticeAdjudication2026 where
  matterIssuedByEJusticeSystem : Prop
  adjudicatedThroughEJusticeSystem : Prop
  courtDirectsOtherwise : Prop

def ValidEJusticeAdjudication2026
    (a : EJusticeAdjudication2026) : Prop :=
  a.matterIssuedByEJusticeSystem →
    (a.adjudicatedThroughEJusticeSystem ∨ a.courtDirectsOtherwise)

/-! ## Rule 49(13) — discretionary appeal security application, GN R.7532/2026
    GG 54757, 29 May 2026, effective 3 July 2026.
    Primary Gazette p. 262. -/

structure Rule49AppealSecurityApplication2026 where
  partyAppliedForSecurityForCosts : Prop
  goodCauseShown : Prop
  applicationToCourtGrantingLeaveOrCourtOfAppeal : Prop
  courtOrdersSecurity : Prop
  registrarFixesAmountWhenOrdered : Prop

def ValidRule49AppealSecurityApplication2026
    (s : Rule49AppealSecurityApplication2026) : Prop :=
  s.courtOrdersSecurity →
    (s.partyAppliedForSecurityForCosts ∧ s.goodCauseShown ∧
      s.applicationToCourtGrantingLeaveOrCourtOfAppeal ∧
      s.registrarFixesAmountWhenOrdered)




theorem rule49_security_requires_good_cause_application
    (s : Rule49AppealSecurityApplication2026)
    (h : ValidRule49AppealSecurityApplication2026 s)
    (horder : s.courtOrdersSecurity) :
    s.partyAppliedForSecurityForCosts ∧ s.goodCauseShown ∧
      s.applicationToCourtGrantingLeaveOrCourtOfAppeal := by
  have hconditions := h horder
  exact ⟨hconditions.1, hconditions.2.1, hconditions.2.2.1⟩
theorem rule49_security_order_requires_prior_application_and_registrar_assessment
    (s : Rule49AppealSecurityApplication2026)
    (h : ValidRule49AppealSecurityApplication2026 s)
    (horder : s.courtOrdersSecurity) :
    s.partyAppliedForSecurityForCosts ∧ s.goodCauseShown ∧
      s.applicationToCourtGrantingLeaveOrCourtOfAppeal ∧
      s.registrarFixesAmountWhenOrdered := h horder


inductive Rule54IndictmentIssuer2026
  | directorOfPublicProsecutions
  | privateProsecutor
  | privateProsecutorLegalRepresentative
  deriving DecidableEq, Repr

/-- Rule 54(3)–(4) separately authorises the DPP, another prosecutor, or that
    prosecutor's legal representative to endorse the trial notice and deliver
    the writ, indictment and notice to the sheriff. This actor is not identical
    by definition to the Rule 54(1) writ issuer. -/
inductive Rule54NoticeAndDeliveryActor2026
  | directorOfPublicProsecutions
  | otherProsecutor
  | otherProsecutorLegalRepresentative
  deriving DecidableEq, Repr

structure Rule54IndictmentProcess2026 where
  indictmentPresented : Prop
  writIssuer : Rule54IndictmentIssuer2026
  trialNoticeIssuer : Rule54NoticeAndDeliveryActor2026
  sheriffDeliveryIssuer : Rule54NoticeAndDeliveryActor2026
  writIssued : Prop
  writDirectedToSheriff : Prop
  noticeOfTrialEndorsedOrAnnexed : Prop
  noticeSpecifiesCourtSessionAndTime : Prop
  writIndictmentAndNoticeDeliveredToSheriff : Prop
  copiesForEachAccused : Prop
  privateProsecution : Prop
  privateProsecutionServiceCostsPaidToSheriffAtDelivery : Prop

def ValidRule54IndictmentProcess2026
    (p : Rule54IndictmentProcess2026) : Prop :=
  p.indictmentPresented →
    (p.writIssued ∧ p.writDirectedToSheriff ∧
      p.noticeOfTrialEndorsedOrAnnexed ∧
      p.noticeSpecifiesCourtSessionAndTime ∧
      p.writIndictmentAndNoticeDeliveredToSheriff ∧
      p.copiesForEachAccused ∧
      (p.privateProsecution →
        ((p.writIssuer = .privateProsecutor ∨
          p.writIssuer = .privateProsecutorLegalRepresentative) ∧
          p.privateProsecutionServiceCostsPaidToSheriffAtDelivery)) ∧
      (¬ p.privateProsecution →
        p.writIssuer = .directorOfPublicProsecutions))


/-- Canonical positive witness for the Rule 54(1), (3) and (4) indictment
    workflow. Notice and sheriff-delivery actors are separately represented
    from the writ issuer; the rule does not require them to be the same actor. -/
def rule54IndictmentProcessFixture : Rule54IndictmentProcess2026 :=
  { indictmentPresented := True
    writIssuer := .directorOfPublicProsecutions
    trialNoticeIssuer := .otherProsecutor
    sheriffDeliveryIssuer := .otherProsecutorLegalRepresentative
    writIssued := True
    writDirectedToSheriff := True
    noticeOfTrialEndorsedOrAnnexed := True
    noticeSpecifiesCourtSessionAndTime := True
    writIndictmentAndNoticeDeliveredToSheriff := True
    copiesForEachAccused := True
    privateProsecution := False
    privateProsecutionServiceCostsPaidToSheriffAtDelivery := False }

theorem rule54_indictment_workflow_requires_writ_notice_delivery_and_copies
    (p : Rule54IndictmentProcess2026)
    (h : ValidRule54IndictmentProcess2026 p)
    (hp : p.indictmentPresented) :
    p.writIssued ∧ p.writDirectedToSheriff ∧
      p.noticeOfTrialEndorsedOrAnnexed ∧
      p.noticeSpecifiesCourtSessionAndTime ∧
      p.writIndictmentAndNoticeDeliveredToSheriff ∧
      p.copiesForEachAccused :=
  by
    rcases h hp with ⟨hw, hd, hn, hs, hdelivery, hcopies, _, _⟩
    exact ⟨hw, hd, hn, hs, hdelivery, hcopies⟩

inductive Rule54SubpoenaIssuer2026
  | directorOfPublicProsecutions
  | privateProsecutor
  | privateProsecutorLegalRepresentative
  deriving DecidableEq, Repr

inductive Rule54SubpoenaServiceMethod2026
  | personal
  | deliveryToPersonAtLeast16AtResidenceOrWork
  | affixedToOuterOrPrincipalDoor
  deriving DecidableEq, Repr

/-- Form 16B records an additional scanned-copy transmission when the witness
    agrees. This is distinct from the service methods stated in Rule 54(6). -/
inductive Rule54AgreedCopyTransmission2026
  | email
  | cellphone
  deriving DecidableEq, Repr

/-! ## Rule 54 — complete substituted text, GN R.7531/2026
    GG 54757, 29 May 2026, effective 3 July 2026.
    Primary Gazette pp. 238–241; First Schedule Form 16B, pp. 242–246. -/

structure Rule54CriminalSubpoena2026 where
  issuer : Rule54SubpoenaIssuer2026
  courtIsCircuitCourt : Prop
  issuedFromRegistrarOffice : Prop
  directedToSheriff : Prop
  deliveredToSheriffForService : Prop
  sufficientCopiesForPersonsServed : Prop
  privateProsecution : Prop
  privateProsecutionCostsPaid : Prop
  substantiallyCorrespondsWithForm16B : Prop
  serviceMethod : Rule54SubpoenaServiceMethod2026
  substituteRecipientApparentlyAtLeast16 : Prop
  substituteRecipientApparentlyResidesOrWorksThere : Prop
  premisesKeptClosedToPreventService : Prop
  serviceBetweenSevenAndNineteenWherePossible : Prop
  witnessRequestsOriginal : Prop
  originalExhibitedToWitness : Prop
  returnOfServiceSpecifiesMethod : Prop
  agreedCopyTransmission : Option Rule54AgreedCopyTransmission2026
  witnessAgreedToCopyTransmission : Prop
  agreedCopyTransmissionProofAttached : Prop
  returnAndOriginalFiledInDocketOrWithRegistrar : Prop
  requiredServiceCircumstancesRecorded : Prop
  uniqueCourtReferenceAndCaseNumber : Prop
  appearanceDateTimeCourtAddressAndCourtroom : Prop
  section158InformationIncluded : Prop
  DPPNameAndContactIncluded : Prop
  nonComplianceConsequencesIncluded : Prop
  courtAuthorisedAudiovisualTestimony : Prop
  audiovisualLinkSentWhenAuthorised : Prop
  audiovisualCoordinatorContactIncluded : Prop
  proofOfLinkAndAnyResponseSubmitted : Prop

def Rule54ServiceMethodConditions2026
    (s : Rule54CriminalSubpoena2026) : Prop :=
  match s.serviceMethod with
  | .personal => True
  | .deliveryToPersonAtLeast16AtResidenceOrWork =>
      s.substituteRecipientApparentlyAtLeast16 ∧
        s.substituteRecipientApparentlyResidesOrWorksThere
  | .affixedToOuterOrPrincipalDoor =>
      s.premisesKeptClosedToPreventService

def ValidRule54CriminalSubpoena2026
    (s : Rule54CriminalSubpoena2026) : Prop :=
  (s.courtIsCircuitCourt ∨ s.issuedFromRegistrarOffice) ∧ s.directedToSheriff ∧
  s.deliveredToSheriffForService ∧ s.sufficientCopiesForPersonsServed ∧
  (s.privateProsecution →
    ((s.issuer = .privateProsecutor ∨
      s.issuer = .privateProsecutorLegalRepresentative) ∧
      s.privateProsecutionCostsPaid)) ∧
  (¬ s.privateProsecution →
    s.issuer = .directorOfPublicProsecutions) ∧
  s.substantiallyCorrespondsWithForm16B ∧
  s.serviceBetweenSevenAndNineteenWherePossible ∧
  Rule54ServiceMethodConditions2026 s ∧
  (s.witnessRequestsOriginal → s.originalExhibitedToWitness) ∧
  s.returnOfServiceSpecifiesMethod ∧
  (s.agreedCopyTransmission.isSome →
    (s.witnessAgreedToCopyTransmission ∧
      s.agreedCopyTransmissionProofAttached)) ∧
  s.returnAndOriginalFiledInDocketOrWithRegistrar ∧
  s.requiredServiceCircumstancesRecorded ∧
  s.uniqueCourtReferenceAndCaseNumber ∧
  s.appearanceDateTimeCourtAddressAndCourtroom ∧
  s.section158InformationIncluded ∧
  s.DPPNameAndContactIncluded ∧
  s.nonComplianceConsequencesIncluded ∧
  (s.courtAuthorisedAudiovisualTestimony →
    (s.audiovisualCoordinatorContactIncluded ∧
      s.audiovisualLinkSentWhenAuthorised ∧
      s.proofOfLinkAndAnyResponseSubmitted))

theorem rule54_substituted_service_requires_qualified_recipient
    (s : Rule54CriminalSubpoena2026)
    (h : ValidRule54CriminalSubpoena2026 s)
    (hm : s.serviceMethod = .deliveryToPersonAtLeast16AtResidenceOrWork) :
    s.substituteRecipientApparentlyAtLeast16 ∧
      s.substituteRecipientApparentlyResidesOrWorksThere := by
  have hs : Rule54ServiceMethodConditions2026 s :=
    (h.2.2.2.2.2.2.2.2.1)
  simp [Rule54ServiceMethodConditions2026, hm] at hs
  exact hs

theorem rule54_affixing_requires_closed_premises
    (s : Rule54CriminalSubpoena2026)
    (h : ValidRule54CriminalSubpoena2026 s)
    (hm : s.serviceMethod = .affixedToOuterOrPrincipalDoor) :
    s.premisesKeptClosedToPreventService := by
  have hs : Rule54ServiceMethodConditions2026 s :=
    (h.2.2.2.2.2.2.2.2.1)
  simp [Rule54ServiceMethodConditions2026, hm] at hs
  exact hs

/-- GN R.7531 Rule 54(6)(b) does not add an inability-to-find-the-witness
    precondition to delivery to a qualified person at the specified premises. -/
theorem rule54_qualified_recipient_route_has_only_recipient_conditions
    (s : Rule54CriminalSubpoena2026)
    (hm : s.serviceMethod = .deliveryToPersonAtLeast16AtResidenceOrWork) :
    Rule54ServiceMethodConditions2026 s =
      (s.substituteRecipientApparentlyAtLeast16 ∧
        s.substituteRecipientApparentlyResidesOrWorksThere) := by
  simp [Rule54ServiceMethodConditions2026, hm]

/-- When the subpoena records authorised audiovisual testimony and the link
    is sent, the Rule 54(8)(d)(iv) coordinator contact and 8(e) proof are both
    required by the validity predicate. -/
theorem rule54_audiovisual_link_requires_contact_and_proof
    (s : Rule54CriminalSubpoena2026)
    (h : ValidRule54CriminalSubpoena2026 s)
    (ha : s.courtAuthorisedAudiovisualTestimony) :
    s.audiovisualCoordinatorContactIncluded ∧
      s.audiovisualLinkSentWhenAuthorised ∧
      s.proofOfLinkAndAnyResponseSubmitted := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hav⟩
  exact hav ha


structure Rule54ChangeOfTrialPlace2026 where
  applicationToChangePlaceOfTrial : Prop
  madeOnNotice : Prop
  madeByDPPOrAccused : Prop
  courtMayMakeAppropriateOrder : Prop
  courtActuallyMakesOrder : Prop

def ValidRule54ChangeOfTrialPlace2026
    (a : Rule54ChangeOfTrialPlace2026) : Prop :=
  (a.applicationToChangePlaceOfTrial →
    (a.madeOnNotice ∧ a.madeByDPPOrAccused)) ∧
  (a.courtActuallyMakesOrder →
    (a.applicationToChangePlaceOfTrial ∧
      a.courtMayMakeAppropriateOrder))

def rule54ChangeOfTrialPlaceDeclinedFixture : Rule54ChangeOfTrialPlace2026 :=
  { applicationToChangePlaceOfTrial := True
    madeOnNotice := True
    madeByDPPOrAccused := True
    courtMayMakeAppropriateOrder := True
    courtActuallyMakesOrder := False }

theorem rule54_change_of_trial_place_application_requires_notice_and_authorised_applicant
    (a : Rule54ChangeOfTrialPlace2026)
    (h : ValidRule54ChangeOfTrialPlace2026 a)
    (ha : a.applicationToChangePlaceOfTrial) :
    a.madeOnNotice ∧ a.madeByDPPOrAccused :=
  h.1 ha





structure Rule54CommittedForSentence2026 where
  personCommittedForSentenceUnderSection121 : Prop
  indictedBeforeHighCourt : Prop
  courtMayBringUpAtAnyCriminalSitting : Prop

def ValidRule54CommittedForSentence2026
    (s : Rule54CommittedForSentence2026) : Prop :=
  (s.personCommittedForSentenceUnderSection121 ∧ s.indictedBeforeHighCourt) →
    s.courtMayBringUpAtAnyCriminalSitting

structure Rule54UnpaidContemptFineWarrant2026 where
  courtImposedContemptFine : Prop
  fineNotDulyPaid : Prop
  registrarFurnishesFineParticularsToSheriff : Prop
  registrarDeliversCompletedWarrant : Prop
  sheriffExecutesImmediatelyOnDelivery : Prop

def ValidRule54UnpaidContemptFineWarrant2026
    (w : Rule54UnpaidContemptFineWarrant2026) : Prop :=
  (w.courtImposedContemptFine ∧ w.fineNotDulyPaid) →
    (w.registrarFurnishesFineParticularsToSheriff ∧
      w.registrarDeliversCompletedWarrant ∧
      w.sheriffExecutesImmediatelyOnDelivery)



/-! ## Rule 1 — class action definition inserted by GN R.6504
GG 53149, 15 August 2025, effective 19 September 2025.
-/

structure ClassActionDefinition2025 where
  actionInstitutedByRepresentative : Prop
  classMembersIdentified : Prop
  representativeMayBeClassMember : Prop
  commonIssuesOfFactOrLawSubstantiallySimilar : Prop
  classMembersBoundByOutcomeOfCommonIssues : Prop

def ValidClassActionDefinition2025
    (a : ClassActionDefinition2025) : Prop :=
  a.actionInstitutedByRepresentative ∧
    a.classMembersIdentified ∧
    a.commonIssuesOfFactOrLawSubstantiallySimilar ∧
    a.classMembersBoundByOutcomeOfCommonIssues



/-! ## Rule 41A — mediation election notices
GN R.6230, GG 52750, effective 4 July 2025.
-/

structure Rule41AMediationElectionNotice2025 where
  newActionOrApplication : Prop
  plaintiffOrApplicantNoticeServedWithInitiatingProcess : Prop
  initiatingNoticeServedOnEachDefendantOrRespondent : Prop
  plaintiffOrApplicantStatesAgreementOrOpposition : Prop
  plaintiffNoticeSubstantiallyForm27 : Prop
  plaintiffNoticeReasonsClearlyAndConciselyStated : Prop
  defendantOrRespondentNoticeServedNoLaterThanPleaOrAnsweringAffidavit : Prop
  defendantNoticeServedOnEachPlaintiffOrApplicantOrAttorney : Prop
  defendantOrRespondentStatesAgreementOrOpposition : Prop
  defendantNoticeSubstantiallyForm27 : Prop
  defendantNoticeReasonsClearlyAndConciselyStated : Prop
  urgentApplication : Prop
  courtDispensesWithNoticeRequirements : Prop
  noticesAreWithoutPrejudice : Prop
  noticesNotFiledWithRegistrar : Prop

def ValidRule41AMediationElectionNotice2025
    (n : Rule41AMediationElectionNotice2025) : Prop :=
  (n.newActionOrApplication ∧ ¬ n.courtDispensesWithNoticeRequirements →
    (n.plaintiffOrApplicantNoticeServedWithInitiatingProcess ∧
      n.initiatingNoticeServedOnEachDefendantOrRespondent ∧
      n.plaintiffOrApplicantStatesAgreementOrOpposition ∧
      n.plaintiffNoticeSubstantiallyForm27 ∧
      n.plaintiffNoticeReasonsClearlyAndConciselyStated ∧
      n.defendantOrRespondentNoticeServedNoLaterThanPleaOrAnsweringAffidavit ∧
      n.defendantNoticeServedOnEachPlaintiffOrApplicantOrAttorney ∧
      n.defendantOrRespondentStatesAgreementOrOpposition ∧
      n.defendantNoticeSubstantiallyForm27 ∧
      n.defendantNoticeReasonsClearlyAndConciselyStated ∧
      n.noticesAreWithoutPrejudice ∧ n.noticesNotFiledWithRegistrar)) ∧
    (n.courtDispensesWithNoticeRequirements → n.urgentApplication)



/-! ## Rule 3 — registrar office hours, restricted filing windows and exceptions

Source: Uniform Rules of Court, Rule 3 (4 July 2025 consolidation),
as amended by GN R.2410/1991, G. 13558, effective 1 November 1991.
The daily clock intervals are represented as inclusive opening boundaries
and exclusive closing boundaries; the Rule's text does not specify a
separate computation convention for a document tendered exactly at closing.
-/

inductive Rule3DayKind
  | ordinaryWeekday
  | saturday
  | sunday
  | publicHoliday
  deriving DecidableEq, Repr

inductive Rule3Transaction
  | ordinaryRegistryBusiness
  | issueProcess
  | fileDocument
  | noticeOfIntentionToDefend
  deriving DecidableEq, Repr

structure Rule3RegistryAccess where
  day : Rule3DayKind
  transaction : Rule3Transaction
  minuteOfDay : Nat
  exceptionalCircumstances : Prop
  judgeHasDirectedAcceptance : Prop

def Rule3OrdinaryOfficeHours (minuteOfDay : Nat) : Prop :=
  (9 * 60 ≤ minuteOfDay ∧ minuteOfDay < 13 * 60) ∨
    (14 * 60 ≤ minuteOfDay ∧ minuteOfDay < 16 * 60)

def Rule3RestrictedFilingHours (minuteOfDay : Nat) : Prop :=
  (9 * 60 ≤ minuteOfDay ∧ minuteOfDay < 13 * 60) ∨
    (14 * 60 ≤ minuteOfDay ∧ minuteOfDay < 15 * 60)

def Rule3IsRestrictedTransaction (transaction : Rule3Transaction) : Prop :=
  transaction = .issueProcess ∨ transaction = .fileDocument

def Rule3OrdinarilyOpen (access : Rule3RegistryAccess) : Prop :=
  access.day = .ordinaryWeekday ∧
    ((Rule3IsRestrictedTransaction access.transaction ∧
        Rule3RestrictedFilingHours access.minuteOfDay) ∨
      (¬ Rule3IsRestrictedTransaction access.transaction ∧
        Rule3OrdinaryOfficeHours access.minuteOfDay))

def Rule3MayAcceptAtAnyTime (access : Rule3RegistryAccess) : Prop :=
  access.exceptionalCircumstances ∨ access.judgeHasDirectedAcceptance

def Rule3MustAcceptByJudicialDirection (access : Rule3RegistryAccess) : Prop :=
  access.judgeHasDirectedAcceptance

def Rule3PermittedAccess (access : Rule3RegistryAccess) : Prop :=
  Rule3OrdinarilyOpen access ∨ Rule3MayAcceptAtAnyTime access

theorem rule3_saturday_is_not_ordinary_office_day
    (a : Rule3RegistryAccess) (h : a.day = .saturday) :
    ¬ Rule3OrdinarilyOpen a := by
  simp [Rule3OrdinarilyOpen, h]

theorem rule3_sunday_is_not_ordinary_office_day
    (a : Rule3RegistryAccess) (h : a.day = .sunday) :
    ¬ Rule3OrdinarilyOpen a := by
  simp [Rule3OrdinarilyOpen, h]

theorem rule3_public_holiday_is_not_ordinary_office_day
    (a : Rule3RegistryAccess) (h : a.day = .publicHoliday) :
    ¬ Rule3OrdinarilyOpen a := by
  simp [Rule3OrdinarilyOpen, h]

theorem rule3_process_filing_closes_at_15h
    (a : Rule3RegistryAccess)
    (htx : Rule3IsRestrictedTransaction a.transaction)
    (hafter : a.minuteOfDay ≥ 15 * 60) :
    ¬ Rule3OrdinarilyOpen a := by
  intro hopen
  rcases hopen with ⟨_, hhours⟩
  rcases hhours with ⟨_, hrs⟩ | ⟨hn, _⟩
  · rcases hrs with ⟨hlo, hhi⟩ | ⟨hlo, hhi⟩ <;> omega
  · exact hn htx

theorem rule3_judicial_direction_requires_acceptance
    (a : Rule3RegistryAccess)
    (h : a.judgeHasDirectedAcceptance) :
    Rule3MustAcceptByJudicialDirection a := h

theorem rule3_exceptional_circumstances_allow_out_of_hours_access
    (a : Rule3RegistryAccess)
    (h : a.exceptionalCircumstances) :
    Rule3PermittedAccess a := Or.inr (Or.inl h)

/-! ## Rule 5 — edictal citation and service outside the Republic -/

structure Rule5InstitutingProcessLeave where
  proceedingsInstitutedByProcess : Prop
  serviceOutsideRepublic : Prop
  courtLeaveGranted : Prop

def Rule5InstitutingServicePermitted (s : Rule5InstitutingProcessLeave) : Prop :=
  ¬ (s.proceedingsInstitutedByProcess ∧ s.serviceOutsideRepublic) ∨
    s.courtLeaveGranted

structure Rule5LeaveApplication where
  conciseNatureAndExtentOfClaim : Prop
  groundsOfClaim : Prop
  groundsOfJurisdiction : Prop
  requestedMannerOfService : Prop
  nonPersonalServiceRequested : Prop
  lastKnownWhereabouts : Prop
  inquiriesToAscertainCurrentWhereabouts : Prop

def Rule5ValidLeaveApplication (a : Rule5LeaveApplication) : Prop :=
  a.conciseNatureAndExtentOfClaim ∧
    a.groundsOfClaim ∧ a.groundsOfJurisdiction ∧
    a.requestedMannerOfService ∧
    (a.nonPersonalServiceRequested →
      (a.lastKnownWhereabouts ∧ a.inquiriesToAscertainCurrentWhereabouts))

structure Rule5LeaveOrder where
  serviceMethodOrdered : Prop
  timeForNoticeOrNextStepOrdered : Prop
  publicationOrdered : Prop
  publicationFormNearForm1 : Prop
  publicationFormApprovedByRegistrar : Prop
  publicationFormSignedByRegistrar : Prop

def Rule5ValidPublicationOrder (o : Rule5LeaveOrder) : Prop :=
  o.publicationOrdered →
    (o.publicationFormNearForm1 ∧
      o.publicationFormApprovedByRegistrar ∧
      o.publicationFormSignedByRegistrar)

structure Rule5NonInstitutingDocumentRequest where
  documentDoesNotInstituteProceedings : Prop
  serviceOutsideRepublic : Prop
  leaveRequestedUnderSubrule2 : Prop
  requestMadeAtHearing : Prop
  courtInformationProvidedAsRequired : Prop
  supportingPapersFiled : Prop

def Rule5ValidNonInstitutingLeaveRoute
    (r : Rule5NonInstitutingDocumentRequest) : Prop :=
  r.documentDoesNotInstituteProceedings ∧
    r.serviceOutsideRepublic ∧
    (r.leaveRequestedUnderSubrule2 ∨
      (r.requestMadeAtHearing ∧ r.courtInformationProvidedAsRequired))

theorem rule5_instituting_process_outside_republic_requires_leave
    (s : Rule5InstitutingProcessLeave)
    (hout : s.proceedingsInstitutedByProcess ∧ s.serviceOutsideRepublic)
    (h : Rule5InstitutingServicePermitted s) :
    s.courtLeaveGranted := by
  rcases h with h | h
  · exact False.elim (h hout)
  · exact h

theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries
    (a : Rule5LeaveApplication)
    (h : Rule5ValidLeaveApplication a)
    (hnonpersonal : a.nonPersonalServiceRequested) :
    a.lastKnownWhereabouts ∧ a.inquiriesToAscertainCurrentWhereabouts := by
  exact h.2.2.2.2 hnonpersonal

theorem rule5_publication_requires_form1_approval_and_signature
    (o : Rule5LeaveOrder)
    (h : Rule5ValidPublicationOrder o)
    (hp : o.publicationOrdered) :
    o.publicationFormNearForm1 ∧
      o.publicationFormApprovedByRegistrar ∧
      o.publicationFormSignedByRegistrar := h hp

theorem rule5_hearing_route_does_not_require_supporting_papers
    (r : Rule5NonInstitutingDocumentRequest)
    (hdoc : r.documentDoesNotInstituteProceedings)
    (houtside : r.serviceOutsideRepublic)
    (hhearing : r.requestMadeAtHearing)
    (hinfo : r.courtInformationProvidedAsRequired)
    (_hnoPapers : ¬ r.supportingPapersFiled) :
    Rule5ValidNonInstitutingLeaveRoute r := by
  exact ⟨hdoc, houtside, Or.inr ⟨hhearing, hinfo⟩⟩

/-! ## Rule 10A — constitutional validity challenges -/

structure Rule10AValidityChallenge where
  validityOfLawChallenged : Prop
  responsibleProvincialOrNationalExecutiveJoined : Prop
  challengeIsToRulesBoardRule : Prop
  noticeServedOnRulesBoardAtTimeOfChallenge : Prop
  noticeSetsOutBasisOfChallenge : Prop
  copiesOfAllChallengeDocumentsServed : Prop

def Rule10ACompliantChallenge (c : Rule10AValidityChallenge) : Prop :=
  (c.validityOfLawChallenged →
    c.responsibleProvincialOrNationalExecutiveJoined) ∧
    (c.challengeIsToRulesBoardRule →
      (c.noticeServedOnRulesBoardAtTimeOfChallenge ∧
        c.noticeSetsOutBasisOfChallenge ∧
        c.copiesOfAllChallengeDocumentsServed))

theorem rule10a_law_validity_challenge_requires_responsible_executive
    (c : Rule10AValidityChallenge)
    (h : Rule10ACompliantChallenge c)
    (hc : c.validityOfLawChallenged) :
    c.responsibleProvincialOrNationalExecutiveJoined := h.1 hc

theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents
    (c : Rule10AValidityChallenge)
    (h : Rule10ACompliantChallenge c)
    (hc : c.challengeIsToRulesBoardRule) :
    c.noticeServedOnRulesBoardAtTimeOfChallenge ∧
      c.noticeSetsOutBasisOfChallenge ∧
      c.copiesOfAllChallengeDocumentsServed := h.2 hc

/-! ## Rule 15 — party substitution, representative succession and review -/

structure Rule15PartyChange where
  causeExtinguished : Prop
  deathMarriageOrStatusChange : Prop
  furtherPersonNecessaryOrProper : Prop
  noticeToFurtherPerson : Prop
  noticeToEveryOtherParty : Prop
  noticeToRegistrar : Prop
  opposedHearingHasCommenced : Prop
  courtLeaveAfterCommencement : Prop
  sheriffServedJoinedParty : Prop
  applicationProceedingsCopiesSupplied : Prop
  trialPleadingsCopiesSupplied : Prop
  joinedPartyAlreadyRepresentedAndAttorneyHasCopies : Prop

def Rule15ProceedingsContinue (p : Rule15PartyChange) : Prop :=
  ¬ p.causeExtinguished

def Rule15ValidAdditionOrSubstitution (p : Rule15PartyChange) : Prop :=
  p.furtherPersonNecessaryOrProper ∧
    p.noticeToFurtherPerson ∧ p.noticeToEveryOtherParty ∧
    p.noticeToRegistrar ∧
    (p.opposedHearingHasCommenced → p.courtLeaveAfterCommencement) ∧
    p.sheriffServedJoinedParty ∧
    (p.joinedPartyAlreadyRepresentedAndAttorneyHasCopies ∨
      (p.applicationProceedingsCopiesSupplied ∧ p.trialPleadingsCopiesSupplied))

structure Rule15RepresentativeSuccession where
  partyDiedOrCeasedToBeCapable : Prop
  representativeHasLegalCapacity : Prop
  noticeToAllOtherParties : Prop
  noticeToRegistrar : Prop

def Rule15ValidRepresentativeSuccession
    (s : Rule15RepresentativeSuccession) : Prop :=
  s.partyDiedOrCeasedToBeCapable →
    (s.representativeHasLegalCapacity ∧
      s.noticeToAllOtherParties ∧ s.noticeToRegistrar)

structure Rule15ReviewOfSubstitution where
  noticeOfSubstitutionServed : Prop
  daysAfterService : Nat
  applicationToSetAsideOrVary : Prop
  courtConsidersTermsAndDirections : Prop

def Rule15TimelyReviewApplication (r : Rule15ReviewOfSubstitution) : Prop :=
  r.applicationToSetAsideOrVary → r.daysAfterService ≤ 20

theorem rule15_status_change_does_not_terminate_unless_cause_extinguished
    (p : Rule15PartyChange)
    (hnot : ¬ p.causeExtinguished) :
    Rule15ProceedingsContinue p := hnot

theorem rule15_addition_after_opposed_hearing_requires_leave
    (p : Rule15PartyChange)
    (h : Rule15ValidAdditionOrSubstitution p)
    (hhearing : p.opposedHearingHasCommenced) :
    p.courtLeaveAfterCommencement := h.2.2.2.2.1 hhearing

theorem rule15_substitution_review_is_limited_to_twenty_days
    (r : Rule15ReviewOfSubstitution)
    (h : Rule15TimelyReviewApplication r)
    (ha : r.applicationToSetAsideOrVary) :
    r.daysAfterService ≤ 20 := h ha



/-! ## Rule 4 — service within and outside the Republic

Source: Uniform Rules of Court, Rule 4, 4 July 2025 consolidation.
The operative text includes the 2019 substitution (GN R.1343/2019),
2024 recipient/domicilium amendments (GN R.4477/2024 and R.5560/2024),
and later source annotations. This is a typed route model, not a full
reproduction of every cross-border and State-service subrule.
-/

inductive Rule4ServiceMethod
  | personal
  | guardianForMinorOrDisabled
  | residenceOrBusiness
  | employment
  | domiciliumRecipient
  | domiciliumLeftWhenAbsent
  | companyResponsibleEmployee
  | companyAffixedWhenNoEmployee
  | companyOtherLawfulMethod
  | writtenAuthorisedAgent
  | partnershipBusiness
  | partnershipResponsiblePerson
  | localAuthorityOrBodyOfficer
  | localAuthorityOrBodyOtherLawfulMethod
  | eachJointRepresentative
  deriving DecidableEq, Repr

structure Rule4ServiceFacts where
  method : Rule4ServiceMethod
  personIsMinorOrUnderLegalDisability : Prop
  guardianTutorOrCuratorServed : Prop
  recipientApparentlyAtLeast16 : Prop
  recipientApparentlyInChargeOfPremises : Prop
  recipientApparentlyInAuthorityOverPerson : Prop
  domiciliumWasChosen : Prop
  noPersonPresentAtDomicilium : Prop
  companyRegisteredOrPrincipalOfficeWithinJurisdiction : Prop
  responsibleEmployeeAtCompanyOffice : Prop
  noEmployeeWillingToAccept : Prop
  copyAffixedToMainDoor : Prop
  otherMethodAuthorisedByLaw : Prop
  agentAuthorisedInWriting : Prop
  partnershipHasPlaceOfBusiness : Prop
  partnerProprietorOrChairpersonOrSecretaryServed : Prop
  municipalManagerOrOfficeAttendantServed : Prop
  statutoryBodySecretaryOfficerOrBoardMemberServed : Prop
  everyJointRepresentativeServed : Prop

def Rule4ValidServiceMethod (s : Rule4ServiceFacts) : Prop :=
  match s.method with
  | .personal => ¬ s.personIsMinorOrUnderLegalDisability
  | .guardianForMinorOrDisabled =>
      s.personIsMinorOrUnderLegalDisability ∧ s.guardianTutorOrCuratorServed
  | .residenceOrBusiness =>
      s.recipientApparentlyAtLeast16 ∧ s.recipientApparentlyInChargeOfPremises
  | .employment =>
      s.recipientApparentlyAtLeast16 ∧ s.recipientApparentlyInAuthorityOverPerson
  | .domiciliumRecipient =>
      s.domiciliumWasChosen ∧ s.recipientApparentlyAtLeast16
  | .domiciliumLeftWhenAbsent =>
      s.domiciliumWasChosen ∧ s.noPersonPresentAtDomicilium
  | .companyResponsibleEmployee =>
      s.companyRegisteredOrPrincipalOfficeWithinJurisdiction ∧
        s.responsibleEmployeeAtCompanyOffice
  | .companyAffixedWhenNoEmployee =>
      s.companyRegisteredOrPrincipalOfficeWithinJurisdiction ∧
        s.noEmployeeWillingToAccept ∧ s.copyAffixedToMainDoor
  | .companyOtherLawfulMethod => s.otherMethodAuthorisedByLaw
  | .writtenAuthorisedAgent => s.agentAuthorisedInWriting
  | .partnershipBusiness =>
      s.partnershipHasPlaceOfBusiness ∧
        s.recipientApparentlyAtLeast16 ∧ s.recipientApparentlyInChargeOfPremises
  | .partnershipResponsiblePerson =>
      ¬ s.partnershipHasPlaceOfBusiness ∧
        s.partnerProprietorOrChairpersonOrSecretaryServed
  | .localAuthorityOrBodyOfficer =>
      s.municipalManagerOrOfficeAttendantServed ∨
        s.statutoryBodySecretaryOfficerOrBoardMemberServed
  | .localAuthorityOrBodyOtherLawfulMethod => s.otherMethodAuthorisedByLaw
  | .eachJointRepresentative => s.everyJointRepresentativeServed

theorem rule4_residence_service_requires_adult_in_charge
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .residenceOrBusiness) :
    s.recipientApparentlyAtLeast16 ∧ s.recipientApparentlyInChargeOfPremises := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]

theorem rule4_employment_service_requires_adult_in_authority
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .employment) :
    s.recipientApparentlyAtLeast16 ∧ s.recipientApparentlyInAuthorityOverPerson := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]

theorem rule4_domicilium_left_only_when_no_person_present
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .domiciliumLeftWhenAbsent) :
    s.domiciliumWasChosen ∧ s.noPersonPresentAtDomicilium := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]

theorem rule4_company_affixing_requires_no_willing_employee
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .companyAffixedWhenNoEmployee) :
    s.noEmployeeWillingToAccept ∧ s.copyAffixedToMainDoor := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]

theorem rule4_written_agent_requires_written_authority
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .writtenAuthorisedAgent) :
    s.agentAuthorisedInWriting := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]

theorem rule4_joint_representatives_each_must_be_served
    (s : Rule4ServiceFacts)
    (h : Rule4ValidServiceMethod s)
    (hm : s.method = .eachJointRepresentative) :
    s.everyJointRepresentativeServed := by
  cases s.method <;> simp_all [Rule4ValidServiceMethod]


/-! ## Rule 4 — attorney, cross-border, State and incoming-request service routes -/

structure Rule4InitiatingApplicationAttorneyService where
  documentInitiatesApplicationProceedings : Prop
  respondentAlreadyRepresentedByAttorneyOfRecord : Prop
  initiatingPartyServesAttorneyOfRecord : Prop

def Rule4AttorneyOfRecordServicePermitted
    (s : Rule4InitiatingApplicationAttorneyService) : Prop :=
  s.initiatingPartyServesAttorneyOfRecord →
    (s.documentInitiatesApplicationProceedings ∧
      s.respondentAlreadyRepresentedByAttorneyOfRecord)

inductive Rule4ListedForeignServiceCountry
  | australia
  | botswana
  | finland
  | france
  | hongKong
  | lesotho
  | malawi
  | newZealand
  | spain
  | swaziland
  | unitedKingdom
  | zimbabwe
  deriving DecidableEq, Repr

structure Rule4ForeignServiceAuthority where
  serviceUnderSubrule3a : Prop
  serverAuthorisedUnderLawOfForeignCountry : Prop
  certificateFromSAHeadOfMissionOrQualifiedOfficial : Prop
  certificateFromForeignOfficerServingOnBehalfOfRepublic : Prop
  certificateFromHostCountryDiplomaticOrConsularOfficer : Prop
  certificateFromHostJusticeDepartmentOfficial : Prop
  serviceUnderSubrule3b : Prop
  serverIsSAMissionPersonOrForeignDiplomaticOfficer : Prop
  hostLawPermitsServiceOrDoesNotProhibitIt : Prop
  hostAuthoritiesHaveNotObjected : Prop
  serviceUnderSubrule4 : Prop
  listedCountry : Rule4ListedForeignServiceCountry
  serverIsHostCountryLegalPractitioner : Prop
  serverAuthorisedByHostCountryLaw : Prop

def Rule4ForeignServiceAuthorityCompliant
    (s : Rule4ForeignServiceAuthority) : Prop :=
  (s.serviceUnderSubrule3a →
    (s.serverAuthorisedUnderLawOfForeignCountry ∧
      (s.certificateFromSAHeadOfMissionOrQualifiedOfficial ∨
        s.certificateFromForeignOfficerServingOnBehalfOfRepublic ∨
        s.certificateFromHostCountryDiplomaticOrConsularOfficer ∨
        s.certificateFromHostJusticeDepartmentOfficial))) ∧
  (s.serviceUnderSubrule3b →
    (s.serverIsSAMissionPersonOrForeignDiplomaticOfficer ∧
      s.hostLawPermitsServiceOrDoesNotProhibitIt ∧
      s.hostAuthoritiesHaveNotObjected)) ∧
  (s.serviceUnderSubrule4 →
    (s.serverIsHostCountryLegalPractitioner ∧
      s.serverAuthorisedByHostCountryLaw))

structure Rule4ForeignServiceTransmission where
  foreignCountryServiceRequired : Prop
  swornTranslationIntoOfficialLanguageOfDestinationCountryOrPart : Prop
  certifiedCopyOfProcessAndTranslation : Prop
  serviceUnderSubrule3 : Prop
  processDeliveredToRegistrar : Prop
  registrarTransmitsToDIRCO : Prop
  registrarSatisfiedSufficientTimeForService : Prop

def Rule4ForeignServiceTransmissionCompliant
    (s : Rule4ForeignServiceTransmission) : Prop :=
  (s.foreignCountryServiceRequired →
    (s.swornTranslationIntoOfficialLanguageOfDestinationCountryOrPart ∧
      s.certifiedCopyOfProcessAndTranslation)) ∧
  (s.serviceUnderSubrule3 →
    (s.processDeliveredToRegistrar ∧
      s.registrarTransmitsToDIRCO ∧
      s.registrarSatisfiedSufficientTimeForService))

structure Rule4ForeignServiceProof where
  serviceUnderSubrule3aOr4 : Prop
  serverIdentifiesSelfAndForeignLawAuthority : Prop
  certificateStatesServiceRequiredByForeignLaw : Prop
  certificateStatesMannerAndDateOfService : Prop
  certificateAuthenticatedWhenSubrule4Used : Prop
  serviceUnderSubrule3b : Prop
  serviceUnderSubrule4 : Prop
  certificateStatesMannerAndDate : Prop
  certificateStatesForeignLawPermissionOrNoProhibition : Prop
  certificateStatesNoHostAuthorityObjection : Prop

def Rule4ForeignServiceProofCompliant
    (p : Rule4ForeignServiceProof) : Prop :=
  (p.serviceUnderSubrule3aOr4 →
    (p.serverIdentifiesSelfAndForeignLawAuthority ∧
      p.certificateStatesServiceRequiredByForeignLaw ∧
      p.certificateStatesMannerAndDateOfService ∧
      (p.certificateAuthenticatedWhenSubrule4Used))) ∧
  (p.serviceUnderSubrule3b →
    (p.certificateStatesMannerAndDate ∧
      p.certificateStatesForeignLawPermissionOrNoProhibition ∧
      p.certificateStatesNoHostAuthorityObjection))

structure Rule4IncomingForeignServiceRequest where
  requestFromForeignStateTerritoryOrCourt : Prop
  requestTransmittedToRegistrarUnderSuperiorCourtsActSection40_2 : Prop
  registrarSendsTwoProcessCopiesToServer : Prop
  originalProcessNotEnglish : Prop
  registrarSendsTwoEnglishTranslationCopies : Prop
  personServedReceivesOneProcessCopy : Prop
  personServedReceivesOneTranslationCopyWhenApplicable : Prop
  serverReturnsOneProcessCopyToRegistrar : Prop
  proofByAffidavitBeforeMagistrateJusticeOrCommissioner : Prop
  sheriffOrRegistrarCertificateAndSealVerifiesAffidavit : Prop
  serviceChargesParticularsReturned : Prop
  taxingMasterCertifiesServiceCharges : Prop
  registrarReturnsRequestProofFormJAndChargesToDIRCO : Prop

def Rule4IncomingForeignServiceRequestCompliant
    (r : Rule4IncomingForeignServiceRequest) : Prop :=
  (r.requestFromForeignStateTerritoryOrCourt →
    (r.requestTransmittedToRegistrarUnderSuperiorCourtsActSection40_2 ∧
      r.registrarSendsTwoProcessCopiesToServer ∧
      (r.originalProcessNotEnglish →
        r.registrarSendsTwoEnglishTranslationCopies) ∧
      r.personServedReceivesOneProcessCopy ∧
      (r.originalProcessNotEnglish →
        r.personServedReceivesOneTranslationCopyWhenApplicable) ∧
      r.serverReturnsOneProcessCopyToRegistrar ∧
      r.proofByAffidavitBeforeMagistrateJusticeOrCommissioner ∧
      r.sheriffOrRegistrarCertificateAndSealVerifiesAffidavit ∧
      r.serviceChargesParticularsReturned ∧
      r.taxingMasterCertifiesServiceCharges ∧
      r.registrarReturnsRequestProofFormJAndChargesToDIRCO))

structure Rule4ServiceProofFilingAndStateService where
  proofAndServedProcessFurnishedToRequesterWithoutDelay : Prop
  matterSetDown : Prop
  matterDefended : Prop
  registrarRequestsProofFiling : Prop
  legalPractitionerMandateTerminated : Prop
  proofFiledWithRegistrarWhenTriggerOccurs : Prop
  stateOrOrganOrOfficeHolderIsDefendantOrRespondent : Prop
  serviceCompliesWithLawRegulatingProceedingsAgainstState : Prop
  sheriffServesOutsideIssuingCourtsJurisdiction : Prop
  sheriffSignatureOnReturnRequiresAuthentication : Prop
  courtNotSatisfiedWithEffectivenessOfService : Prop
  courtOrdersFurtherServiceSteps : Prop

def Rule4ServiceProofFilingAndStateServiceCompliant
    (s : Rule4ServiceProofFilingAndStateService) : Prop :=
  (s.proofAndServedProcessFurnishedToRequesterWithoutDelay →
    ((s.matterSetDown ∨ s.matterDefended ∨
        s.registrarRequestsProofFiling ∨
        s.legalPractitionerMandateTerminated) →
      s.proofFiledWithRegistrarWhenTriggerOccurs)) ∧
  (s.stateOrOrganOrOfficeHolderIsDefendantOrRespondent →
    s.serviceCompliesWithLawRegulatingProceedingsAgainstState) ∧
  (s.sheriffServesOutsideIssuingCourtsJurisdiction →
    ¬ s.sheriffSignatureOnReturnRequiresAuthentication) ∧
  (s.courtOrdersFurtherServiceSteps →
    s.courtNotSatisfiedWithEffectivenessOfService)

theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy
    (s : Rule4ForeignServiceTransmission)
    (h : Rule4ForeignServiceTransmissionCompliant s)
    (hforeign : s.foreignCountryServiceRequired) :
    s.swornTranslationIntoOfficialLanguageOfDestinationCountryOrPart ∧
      s.certifiedCopyOfProcessAndTranslation :=
  h.1 hforeign

theorem rule4_incoming_foreign_request_requires_two_process_copies
    (r : Rule4IncomingForeignServiceRequest)
    (h : Rule4IncomingForeignServiceRequestCompliant r)
    (hrequest : r.requestFromForeignStateTerritoryOrCourt) :
    r.registrarSendsTwoProcessCopiesToServer :=
  (h hrequest).2.1

theorem rule4_state_service_follows_applicable_state_proceedings_law
    (s : Rule4ServiceProofFilingAndStateService)
    (h : Rule4ServiceProofFilingAndStateServiceCompliant s)
    (hstate : s.stateOrOrganOrOfficeHolderIsDefendantOrRespondent) :
    s.serviceCompliesWithLawRegulatingProceedingsAgainstState :=
  (h.2.1) hstate

theorem rule4_service_proof_filing_trigger_requires_registrar_filing
    (s : Rule4ServiceProofFilingAndStateService)
    (h : Rule4ServiceProofFilingAndStateServiceCompliant s)
    (hproof : s.proofAndServedProcessFurnishedToRequesterWithoutDelay)
    (htrigger : s.matterSetDown ∨ s.matterDefended ∨
      s.registrarRequestsProofFiling ∨ s.legalPractitionerMandateTerminated) :
    s.proofFiledWithRegistrarWhenTriggerOccurs :=
  (h.1 hproof) htrigger


structure Rule4DomesticServiceReturnDetails where
  method : Rule4ServiceMethod
  sheriffReturnStatesMannerAndCircumstances : Prop

def Rule4DomesticServiceReturnDetailsCompliant
    (r : Rule4DomesticServiceReturnDetails) : Prop :=
  (r.method = .residenceOrBusiness ∨
    r.method = .employment ∨
    r.method = .domiciliumRecipient ∨
    r.method = .domiciliumLeftWhenAbsent ∨
    r.method = .companyResponsibleEmployee ∨
    r.method = .companyAffixedWhenNoEmployee ∨
    r.method = .companyOtherLawfulMethod ∨
    r.method = .partnershipBusiness ∨
    r.method = .partnershipResponsiblePerson) →
    r.sheriffReturnStatesMannerAndCircumstances

theorem rule4_specified_substituted_domestic_service_requires_detailed_return
    (r : Rule4DomesticServiceReturnDetails)
    (h : Rule4DomesticServiceReturnDetailsCompliant r)
    (hm : r.method = .residenceOrBusiness ∨
      r.method = .employment ∨
      r.method = .domiciliumRecipient ∨
      r.method = .domiciliumLeftWhenAbsent ∨
      r.method = .companyResponsibleEmployee ∨
      r.method = .companyAffixedWhenNoEmployee ∨
      r.method = .companyOtherLawfulMethod ∨
      r.method = .partnershipBusiness ∨
      r.method = .partnershipResponsiblePerson) :
    r.sheriffReturnStatesMannerAndCircumstances :=
  h hm

inductive Rule4ServiceDocumentKind
  | civilSummonsOrderOrNotice
  | otherCivilAct
  | warrantOfArrestIssueOrExecution
  | otherProcess
  deriving DecidableEq, Repr

inductive Rule4Day
  | ordinaryDay
  | sunday
  deriving DecidableEq, Repr

structure Rule4ServiceTiming where
  day : Rule4Day
  documentKind : Rule4ServiceDocumentKind
  judgeOrCourtDirectedSundayService : Prop
  serviceAsNearAsPossibleBetweenSevenAndNineteen : Prop

def Rule4SundayServicePermitted (t : Rule4ServiceTiming) : Prop :=
  t.day ≠ .sunday ∨
    t.judgeOrCourtDirectedSundayService ∨
    t.documentKind = .warrantOfArrestIssueOrExecution

def Rule4TimingCompliant (t : Rule4ServiceTiming) : Prop :=
  t.serviceAsNearAsPossibleBetweenSevenAndNineteen ∧
    Rule4SundayServicePermitted t

theorem rule4_sunday_civil_process_requires_direction
    (t : Rule4ServiceTiming)
    (hday : t.day = .sunday)
    (hkind : t.documentKind = .civilSummonsOrderOrNotice)
    (h : Rule4SundayServicePermitted t) :
    t.judgeOrCourtDirectedSundayService := by
  rcases h with hnot | hdir | hwarrant
  · exact False.elim (hnot (by simp [hday]))
  · exact hdir
  · simp [hkind] at hwarrant

theorem rule4_warrant_of_arrest_is_sunday_exception
    (t : Rule4ServiceTiming)
    (hkind : t.documentKind = .warrantOfArrestIssueOrExecution) :
    Rule4SundayServicePermitted t := by
  exact Or.inr (Or.inr hkind)

structure Rule4ExplanationAndReturn where
  natureAndContentsExplainedToRecipient : Prop
  explanationRecordedInReturnAffidavitOrSignedReceipt : Prop

def Rule4ExplanationDutySatisfied (e : Rule4ExplanationAndReturn) : Prop :=
  e.natureAndContentsExplainedToRecipient ∧
    e.explanationRecordedInReturnAffidavitOrSignedReceipt

theorem rule4_service_requires_explanation_and_record
    (e : Rule4ExplanationAndReturn)
    (h : Rule4ExplanationDutySatisfied e) :
    e.natureAndContentsExplainedToRecipient ∧
      e.explanationRecordedInReturnAffidavitOrSignedReceipt := h

structure Rule4AlternativeDirections where
  ordinaryMethodsNotPossible : Prop
  courtGivesAlternativeDirections : Prop
  whereaboutsKnownOrBelievedWithinRepublic : Prop
  whereaboutsCannotBeAscertained : Prop
  rule5Subrule2ParticularsAppliedMutatisMutandis : Prop

def Rule4AlternativeDirectionValid (d : Rule4AlternativeDirections) : Prop :=
  d.ordinaryMethodsNotPossible →
    (d.courtGivesAlternativeDirections ∧
      (d.whereaboutsKnownOrBelievedWithinRepublic ∧
        d.whereaboutsCannotBeAscertained →
          d.rule5Subrule2ParticularsAppliedMutatisMutandis))

theorem rule4_unavailable_ordinary_service_requires_court_directions
    (d : Rule4AlternativeDirections)
    (h : Rule4AlternativeDirectionValid d)
    (hunavailable : d.ordinaryMethodsNotPossible) :
    d.courtGivesAlternativeDirections := (h hunavailable).1

inductive Rule4ServiceProof
  | sheriffReturn
  | nonSheriffAffidavit
  | signedReceiptForSpecifiedRecipient
  deriving DecidableEq, Repr

structure Rule4ProofFacts where
  proofMethod : Rule4ServiceProof
  serviceBySheriff : Prop
  serviceBySheriffReturnProduced : Prop
  serviceByNonSheriffAffidavitProduced : Prop
  serviceOnAttorneyOrStateOrOfficialRecipient : Prop
  signedReceiptProduced : Prop

def Rule4ProofOfServiceValid (p : Rule4ProofFacts) : Prop :=
  match p.proofMethod with
  | .sheriffReturn => p.serviceBySheriff ∧ p.serviceBySheriffReturnProduced
  | .nonSheriffAffidavit =>
      ¬ p.serviceBySheriff ∧ p.serviceByNonSheriffAffidavitProduced
  | .signedReceiptForSpecifiedRecipient =>
      p.serviceOnAttorneyOrStateOrOfficialRecipient ∧ p.signedReceiptProduced

theorem rule4_sheriff_service_proved_by_return
    (p : Rule4ProofFacts)
    (h : Rule4ProofOfServiceValid p)
    (hm : p.proofMethod = .sheriffReturn) :
    p.serviceBySheriffReturnProduced := by
  cases p.proofMethod <;> simp_all [Rule4ProofOfServiceValid]

theorem rule4_non_sheriff_service_requires_affidavit
    (p : Rule4ProofFacts)
    (h : Rule4ProofOfServiceValid p)
    (hm : p.proofMethod = .nonSheriffAffidavit) :
    p.serviceByNonSheriffAffidavitProduced := by
  cases p.proofMethod <;> simp_all [Rule4ProofOfServiceValid]



/-! ## Rule 8 — provisional sentence procedure -/

structure Rule8ProvisionalSentenceSummons where
  claimIsOfKindForWhichLawAllowsProvisionalSentence : Prop
  summonsSubstantiallyInForm3 : Prop
  appearancePeriodAtLeastTenRule1DaysAfterService : Prop
  issuedByRegistrar : Prop
  rule17Subrules3And4RequirementsMet : Prop
  allFoundingDocumentsAnnexedAndServed : Prop

def Rule8ValidSummons (s : Rule8ProvisionalSentenceSummons) : Prop :=
  s.claimIsOfKindForWhichLawAllowsProvisionalSentence ∧
    s.summonsSubstantiallyInForm3 ∧
    s.appearancePeriodAtLeastTenRule1DaysAfterService ∧
    s.issuedByRegistrar ∧
    s.rule17Subrules3And4RequirementsMet ∧
    s.allFoundingDocumentsAnnexedAndServed

theorem rule8_summons_requires_at_least_ten_days
    (s : Rule8ProvisionalSentenceSummons)
    (h : Rule8ValidSummons s) :
    s.appearancePeriodAtLeastTenRule1DaysAfterService := h.2.2.1

structure Rule8SetDownAndDefence where
  setDownBeforeNoonOnCourtDayBeforeHearing : Prop
  defendantAppearsOnNamedDay : Prop
  defendantAdmitsLiability : Prop
  defendantDeniesLiability : Prop
  disputeAffidavitDeliveredByNoonOnCourtDayBefore : Prop
  disputeGroundsSetOutInAffidavit : Prop
  plaintiffGivenReasonableReplyOpportunity : Prop
  signatureOrAgentAuthorityInDispute : Prop
  courtElectsToHearOralEvidence : Prop

def Rule8SetDownCompliant (d : Rule8SetDownAndDefence) : Prop :=
  d.setDownBeforeNoonOnCourtDayBeforeHearing

def Rule8CourtMayHearOralEvidence (d : Rule8SetDownAndDefence) : Prop :=
  d.signatureOrAgentAuthorityInDispute → d.courtElectsToHearOralEvidence

def Rule8ValidDisputeAffidavit (d : Rule8SetDownAndDefence) : Prop :=
  d.disputeAffidavitDeliveredByNoonOnCourtDayBefore ∧
    d.disputeGroundsSetOutInAffidavit ∧
    d.plaintiffGivenReasonableReplyOpportunity

theorem rule8_dispute_affidavit_requires_grounded_timely_delivery
    (d : Rule8SetDownAndDefence)
    (h : Rule8ValidDisputeAffidavit d) :
    d.disputeAffidavitDeliveredByNoonOnCourtDayBefore ∧
      d.disputeGroundsSetOutInAffidavit := ⟨h.1, h.2.1⟩

structure Rule8AdmissionForFinalJudgment where
  liabilityAdmittedAtHearing : Prop
  priorAdmissionFiledWithRegistrar : Prop
  admissionSignedByDefendant : Prop
  witnessedByDefendantAttorneyNotOpposingParty : Prop
  alternativelyVerifiedByAffidavit : Prop

def Rule8AdmissionSupportsFinalJudgment
    (a : Rule8AdmissionForFinalJudgment) : Prop :=
  a.liabilityAdmittedAtHearing ∨
    (a.priorAdmissionFiledWithRegistrar ∧
      a.admissionSignedByDefendant ∧
      (a.witnessedByDefendantAttorneyNotOpposingParty ∨
        a.alternativelyVerifiedByAffidavit))

structure Rule8RefusalAndSecurity where
  courtRefusesProvisionalSentence : Prop
  courtOrdersPleaWithinStatedTime : Prop
  plaintiffMustFurnishSecurityOnDemand : Prop
  securitySatisfactoryToRegistrar : Prop
  defendantDemandedSecurity : Prop
  plaintiffFurnishedSecurityAfterDemand : Prop
  defendantPaidJudgmentAndTaxedCosts : Prop
  plaintiffFailedToFurnishSecurityOnDemand : Prop

def Rule8SecurityCompliant (s : Rule8RefusalAndSecurity) : Prop :=
  s.defendantDemandedSecurity →
    (s.plaintiffMustFurnishSecurityOnDemand ∧
      s.securitySatisfactoryToRegistrar ∧
      s.plaintiffFurnishedSecurityAfterDemand)

def Rule8MayEnterPrincipalCase (s : Rule8RefusalAndSecurity) : Prop :=
  s.defendantPaidJudgmentAndTaxedCosts ∨
    s.plaintiffFailedToFurnishSecurityOnDemand

theorem rule8_principal_case_entry_requires_payment_or_security_default
    (s : Rule8RefusalAndSecurity)
    (h : Rule8MayEnterPrincipalCase s) :
    s.defendantPaidJudgmentAndTaxedCosts ∨
      s.plaintiffFailedToFurnishSecurityOnDemand := h

structure Rule8PrincipalCaseNotice where
  entitledAndWishesToEnterPrincipalCase : Prop
  noticeDeliveredWithinTwoMonthsOfProvisionalSentence : Prop
  pleaDeliveredWithinTenDaysAfterNotice : Prop
  noticeNotDelivered : Prop
  pleaNotDelivered : Prop
  provisionalSentenceBecomesFinal : Prop
  plaintiffSecurityLapses : Prop

def Rule8PrincipalCaseCompliance (p : Rule8PrincipalCaseNotice) : Prop :=
  p.entitledAndWishesToEnterPrincipalCase →
    (p.noticeDeliveredWithinTwoMonthsOfProvisionalSentence ∧
      p.pleaDeliveredWithinTenDaysAfterNotice)

def Rule8DefaultConsequence (p : Rule8PrincipalCaseNotice) : Prop :=
  (p.noticeNotDelivered ∨ p.pleaNotDelivered) →
    (p.provisionalSentenceBecomesFinal ∧ p.plaintiffSecurityLapses)

theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final
    (p : Rule8PrincipalCaseNotice)
    (h : Rule8DefaultConsequence p)
    (hdefault : p.noticeNotDelivered ∨ p.pleaNotDelivered) :
    p.provisionalSentenceBecomesFinal ∧ p.plaintiffSecurityLapses :=
  h hdefault



/-! ## Rule 10 — joinder of plaintiffs, defendants and causes of action -/

structure Rule10JoinderFacts where
  plaintiffsEachHaveIndependentEntitlementAgainstSameDefendantGroup : Prop
  plaintiffsReliefDependsOnSubstantiallySameQuestion : Prop
  joinderConditionalOnAnotherPlaintiffFailing : Prop
  severalCausesJoinedByOnePlaintiff : Prop
  multipleDefendantsJoined : Prop
  questionBetweenDefendantsAndPlaintiffSubstantiallySame : Prop
  courtOrdersSeparateTrialsOnApplication : Prop

def Rule10ValidPlaintiffJoinder (j : Rule10JoinderFacts) : Prop :=
  j.plaintiffsEachHaveIndependentEntitlementAgainstSameDefendantGroup ∧
    j.plaintiffsReliefDependsOnSubstantiallySameQuestion

def Rule10ValidDefendantJoinder (j : Rule10JoinderFacts) : Prop :=
  j.multipleDefendantsJoined ∧
    j.questionBetweenDefendantsAndPlaintiffSubstantiallySame

def Rule10ConditionalPlaintiffJoinderAvailable (j : Rule10JoinderFacts) : Prop :=
  j.joinderConditionalOnAnotherPlaintiffFailing

def Rule10SeparateTrialsAreDiscretionary (j : Rule10JoinderFacts) : Prop :=
  j.courtOrdersSeparateTrialsOnApplication

theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question
    (j : Rule10JoinderFacts)
    (h : Rule10ValidPlaintiffJoinder j) :
    j.plaintiffsEachHaveIndependentEntitlementAgainstSameDefendantGroup ∧
      j.plaintiffsReliefDependsOnSubstantiallySameQuestion := h

theorem rule10_defendant_joinder_requires_common_question
    (j : Rule10JoinderFacts)
    (h : Rule10ValidDefendantJoinder j) :
    j.questionBetweenDefendantsAndPlaintiffSubstantiallySame := h.2

/-! ## Rule 17 — summons form, issue, addresses and service-election routes -/

inductive Rule17ClaimType
  | debtOrLiquidatedDemand
  | otherClaim
  deriving DecidableEq, Repr

inductive Rule17SummonsForm
  | form9
  | form10
  deriving DecidableEq, Repr

def Rule17RequiredSummonsForm (claim : Rule17ClaimType) : Rule17SummonsForm :=
  match claim with
  | .debtOrLiquidatedDemand => .form9
  | .otherClaim => .form10

structure Rule17SummonsParticulars where
  claimType : Rule17ClaimType
  formUsed : Rule17SummonsForm
  materialFactsAnnexedForNonLiquidatedClaim : Prop
  materialFactsComplyWithRule18 : Prop

def Rule17SummonsFormCompliant (s : Rule17SummonsParticulars) : Prop :=
  s.formUsed = Rule17RequiredSummonsForm s.claimType ∧
    (s.claimType = .debtOrLiquidatedDemand ∨
      (s.materialFactsAnnexedForNonLiquidatedClaim ∧
        s.materialFactsComplyWithRule18))

theorem rule17_liquidated_demand_uses_form9
    (s : Rule17SummonsParticulars)
    (h : Rule17SummonsFormCompliant s)
    (hc : s.claimType = .debtOrLiquidatedDemand) :
    s.formUsed = .form9 := by
  rw [h.1, hc]
  rfl

theorem rule17_other_claim_uses_form10_with_particulars
    (s : Rule17SummonsParticulars)
    (h : Rule17SummonsFormCompliant s)
    (hc : s.claimType = .otherClaim) :
    s.formUsed = .form10 ∧
      s.materialFactsAnnexedForNonLiquidatedClaim ∧
      s.materialFactsComplyWithRule18 := by
  have hform : s.formUsed = .form10 := by
    rw [h.1, hc]
    rfl
  have hparts := h.2
  rw [hc] at hparts
  exact ⟨hform, hparts.elim (by intro hbad; cases hbad) id⟩

structure Rule17SummonsAddressFacts where
  signedByAttorneyOrSelfRepresentedPlaintiff : Prop
  attorneyActsForPlaintiff : Prop
  actingAttorneyPhysicalAddressWithin25Km : Prop
  plaintiffPhysicalAddressWithin25Km : Prop
  postalAddressAvailable : Prop
  postalAddressProvided : Prop
  facsimileAddressAvailable : Prop
  facsimileAddressProvided : Prop
  emailAddressAvailable : Prop
  emailAddressProvided : Prop
  registrarSignsAndIssuesAfterPlaintiffSignature : Prop
  returnableToCourtThroughRegistrar : Prop
  sheriffReturnRequired : Prop

def Rule17SummonsAddressCompliant (s : Rule17SummonsAddressFacts) : Prop :=
  s.signedByAttorneyOrSelfRepresentedPlaintiff ∧
    (s.attorneyActsForPlaintiff →
      s.actingAttorneyPhysicalAddressWithin25Km) ∧
    (¬ s.attorneyActsForPlaintiff →
      s.plaintiffPhysicalAddressWithin25Km) ∧
    (s.postalAddressAvailable → s.postalAddressProvided) ∧
    (s.facsimileAddressAvailable → s.facsimileAddressProvided) ∧
    (s.emailAddressAvailable → s.emailAddressProvided) ∧
    s.registrarSignsAndIssuesAfterPlaintiffSignature ∧
    s.returnableToCourtThroughRegistrar ∧ s.sheriffReturnRequired

structure Rule17SummonsPartyDetails where
  defendantSurnameAndFirstNamesOrInitialsKnownToPlaintiffStated : Prop
  defendantResidenceOrBusinessPlaceStated : Prop
  defendantOccupationKnownToPlaintiff : Prop
  defendantOccupationStatedIfKnown : Prop
  defendantEmploymentAddressKnownToPlaintiff : Prop
  defendantEmploymentAddressStatedIfKnown : Prop
  defendantSuedInRepresentativeCapacity : Prop
  defendantRepresentativeCapacityStated : Prop
  plaintiffFullNamesStated : Prop
  plaintiffIsNaturalPerson : Prop
  plaintiffGenderStatedIfNaturalPerson : Prop
  plaintiffOccupationStated : Prop
  plaintiffResidenceOrBusinessPlaceStated : Prop
  plaintiffSuesInRepresentativeCapacity : Prop
  plaintiffRepresentativeCapacityStated : Prop

def ValidRule17SummonsPartyDetails (p : Rule17SummonsPartyDetails) : Prop :=
  p.defendantSurnameAndFirstNamesOrInitialsKnownToPlaintiffStated ∧
  p.defendantResidenceOrBusinessPlaceStated ∧
  (p.defendantOccupationKnownToPlaintiff →
    p.defendantOccupationStatedIfKnown) ∧
  (p.defendantEmploymentAddressKnownToPlaintiff →
    p.defendantEmploymentAddressStatedIfKnown) ∧
  (p.defendantSuedInRepresentativeCapacity →
    p.defendantRepresentativeCapacityStated) ∧
  p.plaintiffFullNamesStated ∧
  (p.plaintiffIsNaturalPerson → p.plaintiffGenderStatedIfNaturalPerson) ∧
  p.plaintiffOccupationStated ∧
  p.plaintiffResidenceOrBusinessPlaceStated ∧
  (p.plaintiffSuesInRepresentativeCapacity →
    p.plaintiffRepresentativeCapacityStated)

theorem rule17_defendant_representative_capacity_must_be_stated
    (p : Rule17SummonsPartyDetails)
    (h : ValidRule17SummonsPartyDetails p)
    (hrepresentative : p.defendantSuedInRepresentativeCapacity) :
    p.defendantRepresentativeCapacityStated := h.2.2.2.2.1 hrepresentative

theorem rule17_natural_person_plaintiff_gender_must_be_stated
    (p : Rule17SummonsPartyDetails)
    (h : ValidRule17SummonsPartyDetails p)
    (hnatural : p.plaintiffIsNaturalPerson) :
    p.plaintiffGenderStatedIfNaturalPerson := h.2.2.2.2.2.2.1 hnatural

structure Rule17ElectronicServiceElection where
  plaintiffElectsAlternativeManner : Prop
  preferredMannerStated : Prop
  actionDefended : Prop
  plaintiffRequestedWrittenConsent : Prop
  defendantGaveWrittenConsent : Prop
  defendantRefusedOrFailedConsent : Prop
  plaintiffAppliesToCourtForConsent : Prop
  courtGrantsConsentOnApplication : Prop
  courtSetsJustAndAppropriateTerms : Prop

def Rule17ElectronicExchangePermitted (e : Rule17ElectronicServiceElection) : Prop :=
  (e.plaintiffElectsAlternativeManner → e.preferredMannerStated) ∧
    (e.actionDefended ∧ e.plaintiffRequestedWrittenConsent →
      (e.defendantGaveWrittenConsent ∨
        (e.defendantRefusedOrFailedConsent ∧
          e.plaintiffAppliesToCourtForConsent ∧
          e.courtGrantsConsentOnApplication ∧
          e.courtSetsJustAndAppropriateTerms)))

def Rule17CourtConsentNormativeForce : NormativeForce := .discretionary

theorem rule17_court_consent_power_is_discretionary :
    Rule17CourtConsentNormativeForce = .discretionary := rfl

theorem rule17_alternative_service_election_requires_specified_method
    (e : Rule17ElectronicServiceElection)
    (h : Rule17ElectronicExchangePermitted e)
    (he : e.plaintiffElectsAlternativeManner) :
    e.preferredMannerStated := h.1 he

theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms
    (e : Rule17ElectronicServiceElection)
    (h : Rule17ElectronicExchangePermitted e)
    (hdefended : e.actionDefended)
    (hrequest : e.plaintiffRequestedWrittenConsent)
    (hnoConsent : ¬ e.defendantGaveWrittenConsent) :
    e.plaintiffAppliesToCourtForConsent ∧
      e.courtGrantsConsentOnApplication ∧
      e.courtSetsJustAndAppropriateTerms := by
  rcases h.2 ⟨hdefended, hrequest⟩ with hconsent | hroute
  · exact False.elim (hnoConsent hconsent)
  · exact ⟨hroute.2.1, hroute.2.2.1, hroute.2.2.2⟩

/-! ## Rule 18 — general pleading requirements and specialised particulars -/

structure Rule18PleadingFacts where
  combinedSummonsOrOtherPleading : Prop
  signedByAdvocateAndAttorney : Prop
  signedByRightOfAppearanceAttorney : Prop
  partyActsPersonallyAndSigns : Prop
  actionTitleAndRegistrarNumberAtHead : Prop
  abbreviationReasonablyPossibleForLengthyTitle : Prop
  titleAbbreviatedWhereReasonablyPossible : Prop
  paragraphsConsecutivelyNumbered : Prop
  eachParagraphDistinctAvermentAsNearlyAsPossible : Prop
  materialFactsClearAndConcise : Prop
  particularityEnablesOpposingPartyToReply : Prop
  denialOfFactInPreviousPleading : Prop
  denialAnswersSubstance : Prop
  contractReliedUpon : Prop
  contractWritten : Prop
  contractConclusionTimePlaceAndPartiesStated : Prop
  trueCopyOfWrittenContractAnnexed : Prop
  impliedTermReliedUpon : Prop
  impliedTermInferenceCircumstancesStated : Prop
  divorceClaimWithRelevantTimeDatePlaceOrPersons : Prop
  divorceRelevantDetailsStated : Prop
  divorceAssetDivisionTransferOrForfeitureClaim : Prop
  groundsForDivorceAssetReliefStated : Prop
  damagesClaim : Prop
  damagesParticularisedForReasonableQuantumAssessment : Prop
  personalInjuryDamages : Prop
  plaintiffDateOfBirthStated : Prop
  injuryNatureAndExtentStated : Prop
  disabilityNatureEffectsAndDurationStated : Prop
  medicalExpensesParticularsPracticable : Prop
  medicalExpensesParticularised : Prop
  painAndSufferingParticularsPracticable : Prop
  painAndSufferingParticularised : Prop
  earningDisabilityParticularsPracticable : Prop
  earningDisabilityParticularised : Prop
  amenitiesDisabilityParticularsPracticable : Prop
  amenitiesDisabilityParticularised : Prop
  disfigurementParticularsPracticable : Prop
  disfigurementParticularised : Prop
  deathOfAnotherDamagesClaim : Prop
  deceasedDateOfBirthStated : Prop
  claimantDateOfBirthStated : Prop

def Rule18SignatureCompliant (p : Rule18PleadingFacts) : Prop :=
  ¬ p.combinedSummonsOrOtherPleading ∨
    p.signedByAdvocateAndAttorney ∨
    p.signedByRightOfAppearanceAttorney ∨
    p.partyActsPersonallyAndSigns

def Rule18GeneralPleadingCompliant (p : Rule18PleadingFacts) : Prop :=
  Rule18SignatureCompliant p ∧
    p.actionTitleAndRegistrarNumberAtHead ∧
    (p.abbreviationReasonablyPossibleForLengthyTitle →
      p.titleAbbreviatedWhereReasonablyPossible) ∧
    p.paragraphsConsecutivelyNumbered ∧
    p.eachParagraphDistinctAvermentAsNearlyAsPossible ∧
    p.materialFactsClearAndConcise ∧
    p.particularityEnablesOpposingPartyToReply ∧
    (p.denialOfFactInPreviousPleading → p.denialAnswersSubstance)

def Rule18ContractParticularsCompliant (p : Rule18PleadingFacts) : Prop :=
  p.contractReliedUpon →
    (p.contractConclusionTimePlaceAndPartiesStated ∧
      (p.contractWritten → p.trueCopyOfWrittenContractAnnexed))

def Rule18DivorceParticularsCompliant (p : Rule18PleadingFacts) : Prop :=
  (p.divorceClaimWithRelevantTimeDatePlaceOrPersons →
    p.divorceRelevantDetailsStated) ∧
    (p.divorceAssetDivisionTransferOrForfeitureClaim →
      p.groundsForDivorceAssetReliefStated)

def Rule18DamagesParticularsCompliant (p : Rule18PleadingFacts) : Prop :=
  (p.damagesClaim → p.damagesParticularisedForReasonableQuantumAssessment) ∧
    (p.personalInjuryDamages →
      (p.plaintiffDateOfBirthStated ∧ p.injuryNatureAndExtentStated ∧
        p.disabilityNatureEffectsAndDurationStated ∧
        (p.medicalExpensesParticularsPracticable → p.medicalExpensesParticularised) ∧
        (p.painAndSufferingParticularsPracticable → p.painAndSufferingParticularised) ∧
        (p.earningDisabilityParticularsPracticable → p.earningDisabilityParticularised) ∧
        (p.amenitiesDisabilityParticularsPracticable → p.amenitiesDisabilityParticularised) ∧
        (p.disfigurementParticularsPracticable → p.disfigurementParticularised))) ∧
    (p.deathOfAnotherDamagesClaim →
      (p.deceasedDateOfBirthStated ∧ p.claimantDateOfBirthStated))

def Rule18ImpliedTermCircumstancesRequired : Prop := False

theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded :
    ¬ Rule18ImpliedTermCircumstancesRequired := by
  simp [Rule18ImpliedTermCircumstancesRequired]

def Rule18NonComplianceIsIrregularStep (p : Rule18PleadingFacts) : Prop :=
  ¬ Rule18GeneralPleadingCompliant p ∨
    ¬ Rule18ContractParticularsCompliant p ∨
    ¬ Rule18DivorceParticularsCompliant p ∨
    ¬ Rule18DamagesParticularsCompliant p

theorem rule18_contract_reliance_requires_conclusion_particulars
    (p : Rule18PleadingFacts)
    (h : Rule18ContractParticularsCompliant p)
    (hc : p.contractReliedUpon) :
    p.contractConclusionTimePlaceAndPartiesStated := (h hc).1

theorem rule18_written_contract_requires_copy
    (p : Rule18PleadingFacts)
    (h : Rule18ContractParticularsCompliant p)
    (hc : p.contractReliedUpon)
    (hw : p.contractWritten) :
    p.trueCopyOfWrittenContractAnnexed := (h hc).2 hw

theorem rule18_injury_claim_requires_injury_and_disability_particulars
    (p : Rule18PleadingFacts)
    (h : Rule18DamagesParticularsCompliant p)
    (hi : p.personalInjuryDamages) :
    p.plaintiffDateOfBirthStated ∧ p.injuryNatureAndExtentStated ∧
      p.disabilityNatureEffectsAndDurationStated ∧
      (p.medicalExpensesParticularsPracticable → p.medicalExpensesParticularised) ∧
      (p.painAndSufferingParticularsPracticable → p.painAndSufferingParticularised) ∧
      (p.earningDisabilityParticularsPracticable → p.earningDisabilityParticularised) ∧
      (p.amenitiesDisabilityParticularsPracticable → p.amenitiesDisabilityParticularised) ∧
      (p.disfigurementParticularsPracticable → p.disfigurementParticularised) := (h.2.1) hi

theorem rule18_death_claim_requires_birth_dates
    (p : Rule18PleadingFacts)
    (h : Rule18DamagesParticularsCompliant p)
    (hd : p.deathOfAnotherDamagesClaim) :
    p.deceasedDateOfBirthStated ∧ p.claimantDateOfBirthStated := (h.2.2) hd

theorem rule18_noncompliance_entitles_opponent_to_rule30_route
    (p : Rule18PleadingFacts)
    (h : ¬ Rule18GeneralPleadingCompliant p ∨
      ¬ Rule18ContractParticularsCompliant p ∨
      ¬ Rule18DivorceParticularsCompliant p ∨
      ¬ Rule18DamagesParticularsCompliant p) :
    Rule18NonComplianceIsIrregularStep p := h



/-! ## Rule 11 — consolidation of separate actions -/

structure Rule11ConsolidationApplication where
  separateActionsInstituted : Prop
  applicantIsPartyToActions : Prop
  noticeToAllInterestedParties : Prop
  consolidationAppearsConvenientToCourt : Prop
  courtOrdersConsolidation : Prop
  consolidatedActionsProceedAsOne : Prop
  Rule10JoinderPrinciplesAppliedMutatisMutandis : Prop
  courtDirectsFurtherProcedure : Prop
  courtGivesOneJudgmentDisposingAllDisputes : Prop

/-- Consolidation makes these further judicial powers available; it does
not compel the court to exercise either power. -/
def Rule11CourtMayDirectFurtherProcedure (a : Rule11ConsolidationApplication) : Prop :=
  a.courtOrdersConsolidation

def Rule11CourtMayGiveSingleJudgment (a : Rule11ConsolidationApplication) : Prop :=
  a.courtOrdersConsolidation

def Rule11FurtherProcedureDirectionValid
    (a : Rule11ConsolidationApplication) : Prop :=
  a.courtDirectsFurtherProcedure → a.courtOrdersConsolidation

def Rule11SingleJudgmentValid
    (a : Rule11ConsolidationApplication) : Prop :=
  a.courtGivesOneJudgmentDisposingAllDisputes → a.courtOrdersConsolidation

def Rule11FurtherProcedureNormativeForce : NormativeForce := .discretionary
def Rule11SingleJudgmentNormativeForce : NormativeForce := .discretionary

theorem rule11_further_procedure_power_is_discretionary :
    Rule11FurtherProcedureNormativeForce = .discretionary := rfl

theorem rule11_single_judgment_power_is_discretionary :
    Rule11SingleJudgmentNormativeForce = .discretionary := rfl

theorem rule11_further_procedure_direction_requires_consolidation
    (a : Rule11ConsolidationApplication)
    (h : Rule11FurtherProcedureDirectionValid a)
    (hdirects : a.courtDirectsFurtherProcedure) :
    a.courtOrdersConsolidation := h hdirects

theorem rule11_single_judgment_requires_consolidation
    (a : Rule11ConsolidationApplication)
    (h : Rule11SingleJudgmentValid a)
    (hjudgment : a.courtGivesOneJudgmentDisposingAllDisputes) :
    a.courtOrdersConsolidation := h hjudgment

def Rule11ValidConsolidation (a : Rule11ConsolidationApplication) : Prop :=
  a.separateActionsInstituted ∧ a.applicantIsPartyToActions ∧
    a.noticeToAllInterestedParties ∧
    (a.courtOrdersConsolidation →
      (a.consolidationAppearsConvenientToCourt ∧
        a.consolidatedActionsProceedAsOne ∧
        a.Rule10JoinderPrinciplesAppliedMutatisMutandis))

theorem rule11_consolidation_requires_notice_and_party_application
    (a : Rule11ConsolidationApplication)
    (h : Rule11ValidConsolidation a) :
    a.applicantIsPartyToActions ∧ a.noticeToAllInterestedParties := ⟨h.2.1, h.2.2.1⟩

theorem rule11_consolidated_actions_proceed_as_one
    (a : Rule11ConsolidationApplication)
    (h : Rule11ValidConsolidation a)
    (horder : a.courtOrdersConsolidation) :
    a.consolidationAppearsConvenientToCourt ∧
      a.consolidatedActionsProceedAsOne ∧
      a.Rule10JoinderPrinciplesAppliedMutatisMutandis :=
  h.2.2.2 horder

/-! ## Rule 12 — intervention at any stage on notice -/

structure Rule12InterventionApplication where
  applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant : Prop
  noticeToAllParties : Prop
  applicationAtAnyStage : Prop
  courtGrantsLeave : Prop
  courtMakesFurtherProcedureDirections : Prop
  courtMakesCostsOrder : Prop

def Rule12InterventionEligible (a : Rule12InterventionApplication) : Prop :=
  a.applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant ∧
    a.noticeToAllParties ∧ a.applicationAtAnyStage

/-- Eligibility and notice open the court's discretion; they do not compel leave. -/
def Rule12CourtMayGrantIntervention (a : Rule12InterventionApplication) : Prop :=
  Rule12InterventionEligible a

def Rule12LeaveOrderValid (a : Rule12InterventionApplication) : Prop :=
  a.courtGrantsLeave → Rule12InterventionEligible a

def Rule12AncillaryOrders (a : Rule12InterventionApplication) : Prop :=
  a.courtMakesFurtherProcedureDirections ∨ a.courtMakesCostsOrder

def Rule12AncillaryOrdersValid (a : Rule12InterventionApplication) : Prop :=
  Rule12AncillaryOrders a → Rule12InterventionEligible a

def Rule12LeaveNormativeForce : NormativeForce := .discretionary
def Rule12AncillaryOrdersNormativeForce : NormativeForce := .discretionary

theorem rule12_leave_power_is_discretionary :
    Rule12LeaveNormativeForce = .discretionary := rfl

theorem rule12_ancillary_orders_are_discretionary :
    Rule12AncillaryOrdersNormativeForce = .discretionary := rfl

theorem rule12_leave_order_requires_eligible_application
    (a : Rule12InterventionApplication)
    (h : Rule12LeaveOrderValid a)
    (hleave : a.courtGrantsLeave) :
    Rule12InterventionEligible a := h hleave

theorem rule12_ancillary_orders_require_eligible_application
    (a : Rule12InterventionApplication)
    (h : Rule12AncillaryOrdersValid a)
    (horder : Rule12AncillaryOrders a) :
    Rule12InterventionEligible a := h horder

theorem rule12_intervention_requires_eligibility_notice_and_stage
    (a : Rule12InterventionApplication)
    (h : Rule12InterventionEligible a) :
    a.applicantEntitledToJoinAsPlaintiffOrLiableAsDefendant ∧
      a.noticeToAllParties ∧ a.applicationAtAnyStage := h

/-! ## Rule 13 — third-party notice, pleadings and separation -/

structure Rule13ThirdPartyProcedure where
  contributionOrIndemnityClaim : Prop
  substantiallySameQuestionOrIssue : Prop
  properToDetermineWithThirdParty : Prop
  noticeSubstantiallyInForm7 : Prop
  sheriffServesThirdPartyNotice : Prop
  claimGroundsQuestionAndReliefStated : Prop
  allFiledPleadingsCopiedToThirdParty : Prop
  noticeFiledWithRegistrar : Prop
  noticeCopyServedOnExistingParties : Prop
  beforeCloseOfPleadings : Prop
  courtLeaveAfterClose : Prop
  thirdPartyIntendsToDefend : Prop
  thirdPartyNoticeOfIntentionToDefend : Prop
  issuerInformsAllOtherParties : Prop
  thirdPartyBecomesPartyUponService : Prop
  thirdPartyReceivesSubsequentDocumentsWhenDefending : Prop
  thirdPartyPleadingOrExceptionDelivered : Prop
  thirdPartyMayContestIssuerLiabilityOnAnyGround : Prop
  reconventionOnlyAgainstIssuerUnlessRule24Allows : Prop
  furtherPleadingRolesAllocatedUnderRule13Subrule7 : Prop
  noticeServedOnExistingPartyAlreadyInAction : Prop
  noFurtherNoticeToDefendRequiredForExistingParty : Prop
  separationApplicationByJoinedParty : Prop
  courtOrdersSeparation : Prop

def Rule13SubstantiveGround (p : Rule13ThirdPartyProcedure) : Prop :=
  p.contributionOrIndemnityClaim ∨
    (p.substantiallySameQuestionOrIssue ∧ p.properToDetermineWithThirdParty)

def Rule13ServiceAndTimingCompliant (p : Rule13ThirdPartyProcedure) : Prop :=
  Rule13SubstantiveGround p ∧
    p.noticeSubstantiallyInForm7 ∧ p.sheriffServesThirdPartyNotice ∧
    p.claimGroundsQuestionAndReliefStated ∧
    p.allFiledPleadingsCopiedToThirdParty ∧
    p.noticeFiledWithRegistrar ∧ p.noticeCopyServedOnExistingParties ∧
    (p.beforeCloseOfPleadings ∨ p.courtLeaveAfterClose)

def Rule13DefendedThirdPartyCompliant (p : Rule13ThirdPartyProcedure) : Prop :=
  p.thirdPartyIntendsToDefend →
    (p.thirdPartyNoticeOfIntentionToDefend ∧ p.issuerInformsAllOtherParties ∧
      p.thirdPartyReceivesSubsequentDocumentsWhenDefending)

def Rule13PartyStatusCompliant (p : Rule13ThirdPartyProcedure) : Prop :=
  p.thirdPartyBecomesPartyUponService

def Rule13ExistingPartyNoticeCompliant (p : Rule13ThirdPartyProcedure) : Prop :=
  p.noticeServedOnExistingPartyAlreadyInAction →
    p.noFurtherNoticeToDefendRequiredForExistingParty

theorem rule13_third_party_notice_requires_ground_and_form7_service
    (p : Rule13ThirdPartyProcedure)
    (h : Rule13ServiceAndTimingCompliant p) :
    Rule13SubstantiveGround p ∧
      p.noticeSubstantiallyInForm7 ∧ p.sheriffServesThirdPartyNotice :=
  ⟨h.1, h.2.1, h.2.2.1⟩

theorem rule13_after_close_requires_court_leave
    (p : Rule13ThirdPartyProcedure)
    (h : Rule13ServiceAndTimingCompliant p)
    (hclosed : ¬ p.beforeCloseOfPleadings) :
    p.courtLeaveAfterClose := by
  rcases h.2.2.2.2.2.2.2 with hbefore | hleave
  · exact False.elim (hclosed hbefore)
  · exact hleave

theorem rule13_defended_third_party_notice_requires_issuer_notification
    (p : Rule13ThirdPartyProcedure)
    (h : Rule13DefendedThirdPartyCompliant p)
    (hintends : p.thirdPartyIntendsToDefend) :
    p.thirdPartyNoticeOfIntentionToDefend ∧ p.issuerInformsAllOtherParties ∧
      p.thirdPartyReceivesSubsequentDocumentsWhenDefending :=
  h hintends

/-! ## Rule 14 — proceedings by and against non-corporate entities -/

inductive Rule14EntityKind
  | partnership
  | firm
  | association
  deriving DecidableEq, Repr

structure Rule14EntityProceedingFacts where
  entity : Rule14EntityKind
  suesOrIsSuedInOwnName : Prop
  partnerNamesAlleged : Prop
  partnerNameErrorOrOmission : Prop
  partnerNameErrorIsNotDefence : Prop
  partnershipOrFirm : Prop
  personServedWithForm8 : Prop
  personDeemedPartyWithDefendantRights : Prop
  statusDisputed : Prop
  courtDeterminesStatusInLimine : Prop
  judgmentAgainstPartnership : Prop
  particularsRequested : Prop
  particularsDeliveredWithinTenDays : Prop
  proprietorOrEachPartnerFullNameAndResidentialAddressAtRelevantDate : Prop
  Form8NoticeServedOnRelevantPersons : Prop
  affidavitProofOfServiceDelivered : Prop
  personAllegedAsPartnerOrProprietorNotified : Prop
  executionFirstAgainstEntityAssets : Prop
  executionAgainstPrivatePartnerAssetsOnlyAfterEntityAssets : Prop
  partnershipDissolvedAfterRelevantDate : Prop
  firmDiscontinuedAfterRelevantDate : Prop
  proceedingsContinueAgainstAllegedPartnersOrProprietorIndividually : Prop
  associationConstitutionAndOfficeBearerListRequested : Prop
  associationCurrentConstitutionTrueCopyDelivered : Prop
  associationOfficeBearerNamesAddressesAndOfficesAtRelevantDateDelivered : Prop
  constitutionAndOfficeBearerListDeliveredWithinTenDays : Prop

def Rule14EntityMaySueOrBeSued (p : Rule14EntityProceedingFacts) : Prop :=
  p.suesOrIsSuedInOwnName

def Rule14PartnerParticularsCompliant (p : Rule14EntityProceedingFacts) : Prop :=
  (p.partnershipOrFirm ∧ p.particularsRequested) →
    (p.particularsDeliveredWithinTenDays ∧
      p.proprietorOrEachPartnerFullNameAndResidentialAddressAtRelevantDate ∧
      p.Form8NoticeServedOnRelevantPersons ∧
      p.affidavitProofOfServiceDelivered)

def Rule14PartnerNamingCompliant (p : Rule14EntityProceedingFacts) : Prop :=
  (p.entity = .partnership ∨ p.entity = .firm) →
    (¬ p.partnerNamesAlleged ∨
      (p.partnerNameErrorOrOmission → p.partnerNameErrorIsNotDefence))

def Rule14DeemedPartyCompliant (p : Rule14EntityProceedingFacts) : Prop :=
  p.personServedWithForm8 → p.personDeemedPartyWithDefendantRights

def Rule14StatusDisputeRoute (p : Rule14EntityProceedingFacts) : Prop :=
  p.statusDisputed → p.courtDeterminesStatusInLimine

def Rule14AssociationParticularsCompliant (p : Rule14EntityProceedingFacts) : Prop :=
  (p.entity = .association ∧ p.associationConstitutionAndOfficeBearerListRequested) →
    (p.constitutionAndOfficeBearerListDeliveredWithinTenDays ∧
      p.associationCurrentConstitutionTrueCopyDelivered ∧
      p.associationOfficeBearerNamesAddressesAndOfficesAtRelevantDateDelivered)

def Rule14PartnerExecutionSequence (p : Rule14EntityProceedingFacts) : Prop :=
  p.judgmentAgainstPartnership →
    (p.executionFirstAgainstEntityAssets ∧
      p.executionAgainstPrivatePartnerAssetsOnlyAfterEntityAssets)

def Rule14DissolutionContinuation (p : Rule14EntityProceedingFacts) : Prop :=
  (p.partnershipDissolvedAfterRelevantDate ∨ p.firmDiscontinuedAfterRelevantDate) →
    p.proceedingsContinueAgainstAllegedPartnersOrProprietorIndividually

theorem rule14_partner_particulars_due_within_ten_days
    (p : Rule14EntityProceedingFacts)
    (h : Rule14PartnerParticularsCompliant p)
    (hpartnership : p.partnershipOrFirm)
    (hrequest : p.particularsRequested) :
    p.particularsDeliveredWithinTenDays :=
  (h ⟨hpartnership, hrequest⟩).1

theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets
    (p : Rule14EntityProceedingFacts)
    (h : Rule14PartnerExecutionSequence p)
    (hjudgment : p.judgmentAgainstPartnership) :
    p.executionFirstAgainstEntityAssets ∧
      p.executionAgainstPrivatePartnerAssetsOnlyAfterEntityAssets :=
  h hjudgment

theorem rule14_dissolution_does_not_terminate_proceedings
    (p : Rule14EntityProceedingFacts)
    (h : Rule14DissolutionContinuation p)
    (hdissolved : p.partnershipDissolvedAfterRelevantDate ∨
      p.firmDiscontinuedAfterRelevantDate) :
    p.proceedingsContinueAgainstAllegedPartnersOrProprietorIndividually :=
  h hdissolved



/-! ## Rules 20–25 — declaration, particulars, plea, exceptions and reconvention -/

structure Rule20DeclarationDuty where
  claimIsDebtOrLiquidatedDemand : Prop
  defendantDeliveredNoticeToDefend : Prop
  summonsIsCombined : Prop
  plaintiffReceivedNotice : Prop
  daysAfterReceipt : Nat
  declarationDelivered : Prop
  natureOfClaimStated : Prop
  legalConclusionsStated : Prop
  reliefPrayedFor : Prop
  severalDistinctClaimsFoundedOnSeparateAndDistinctFacts : Prop
  separateDistinctClaimsAndFacts : Prop

def Rule20DeclarationRequired (d : Rule20DeclarationDuty) : Prop :=
  d.claimIsDebtOrLiquidatedDemand ∧
    d.defendantDeliveredNoticeToDefend ∧
    d.plaintiffReceivedNotice ∧ ¬ d.summonsIsCombined

def Rule20DeclarationCompliant (d : Rule20DeclarationDuty) : Prop :=
  Rule20DeclarationRequired d →
    (d.daysAfterReceipt ≤ 15 ∧ d.declarationDelivered ∧
      d.natureOfClaimStated ∧ d.legalConclusionsStated ∧
      d.reliefPrayedFor ∧
      (d.severalDistinctClaimsFoundedOnSeparateAndDistinctFacts →
        d.separateDistinctClaimsAndFacts))

theorem rule20_declaration_due_within_fifteen_days
    (d : Rule20DeclarationDuty)
    (h : Rule20DeclarationCompliant d)
    (hrequired : Rule20DeclarationRequired d) :
    d.daysAfterReceipt ≤ 15 := (h hrequired).1

structure Rule21FurtherParticulars where
  pleadingsClosed : Prop
  atLeastTwentyDaysBeforeTrial : Prop
  strictlyNecessaryForTrialPreparation : Prop
  requestDelivered : Prop
  replyDeliveredWithinTenDays : Prop
  partyLitigatesInPerson : Prop
  requestAndReplyProperlySigned : Prop
  requestedPartyFailedOrInsufficientlyReplied : Prop
  courtOrdersDeliveryOrDismissalOrStrikeOut : Prop
  requestUnnecessary : Prop
  courtDisallowsUnnecessaryCosts : Prop

def Rule21RequestPermitted (p : Rule21FurtherParticulars) : Prop :=
  p.pleadingsClosed ∧ p.atLeastTwentyDaysBeforeTrial ∧
    p.strictlyNecessaryForTrialPreparation

def Rule21ReplyCompliant (p : Rule21FurtherParticulars) : Prop :=
  p.requestDelivered →
    (p.replyDeliveredWithinTenDays ∧
      (p.partyLitigatesInPerson ∨ p.requestAndReplyProperlySigned))

def Rule21CourtApplicationAvailable (p : Rule21FurtherParticulars) : Prop :=
  p.requestedPartyFailedOrInsufficientlyReplied →
    p.courtOrdersDeliveryOrDismissalOrStrikeOut

theorem rule21_further_particulars_are_limited_to_strict_trial_necessity
    (p : Rule21FurtherParticulars)
    (h : Rule21RequestPermitted p) :
    p.pleadingsClosed ∧ p.atLeastTwentyDaysBeforeTrial ∧
      p.strictlyNecessaryForTrialPreparation := h

theorem rule21_reply_due_within_ten_days
    (p : Rule21FurtherParticulars)
    (h : Rule21ReplyCompliant p)
    (hr : p.requestDelivered) :
    p.replyDeliveredWithinTenDays := (h hr).1

structure Rule22PleaFacts where
  defendantDeliveredNoticeToDefend : Prop
  declarationServed : Prop
  combinedSummons : Prop
  daysAfterRelevantServiceOrNotice : Nat
  pleaOrExceptionOrStrikeOutDelivered : Prop
  materialFactsAdmittedOrDeniedOrConfessedAndAvoided : Prop
  unadmittedFactsIdentifiedAndExtentSpecified : Prop
  defendantMaterialFactsClearlyAndConciselyStated : Prop
  everyAllegationAdmittedOrDeniedOrNotAdmitted : Prop
  factsNotAdmittedOrDeniedDeemedAdmitted : Prop
  necessaryExplanationOrQualificationOfDenialStated : Prop
  reconventionClaimWouldExtinguishPlaintiffClaim : Prop
  postponementRequested : Prop
  courtOrdersOtherwise : Prop
  judgmentOnNonExtinguishedPartMayBeGiven : Prop

def Rule22PleaDue (p : Rule22PleaFacts) : Prop :=
  p.defendantDeliveredNoticeToDefend →
    ((p.declarationServed ∧ ¬ p.combinedSummons) ∨ p.combinedSummons →
      (p.daysAfterRelevantServiceOrNotice ≤ 20 ∧
        p.pleaOrExceptionOrStrikeOutDelivered))

def Rule22PleaContentCompliant (p : Rule22PleaFacts) : Prop :=
  p.materialFactsAdmittedOrDeniedOrConfessedAndAvoided ∧
    p.unadmittedFactsIdentifiedAndExtentSpecified ∧
    p.defendantMaterialFactsClearlyAndConciselyStated ∧
    p.everyAllegationAdmittedOrDeniedOrNotAdmitted ∧
    p.factsNotAdmittedOrDeniedDeemedAdmitted ∧
    p.necessaryExplanationOrQualificationOfDenialStated

def Rule22ReconventionPostponement (p : Rule22PleaFacts) : Prop :=
  p.reconventionClaimWouldExtinguishPlaintiffClaim ∧
    p.postponementRequested ∧ ¬ p.courtOrdersOtherwise

def Rule22UnansweredAllegationsDeemedAdmitted (p : Rule22PleaFacts) : Prop :=
  p.factsNotAdmittedOrDeniedDeemedAdmitted

theorem rule22_plea_requires_material_facts_and_responses
    (p : Rule22PleaFacts)
    (h : Rule22PleaContentCompliant p) :
    p.materialFactsAdmittedOrDeniedOrConfessedAndAvoided ∧
      p.unadmittedFactsIdentifiedAndExtentSpecified ∧
      p.defendantMaterialFactsClearlyAndConciselyStated := ⟨h.1, h.2.1, h.2.2.1⟩

structure Rule23ExceptionOrStrikeOut where
  pleadingVagueOrEmbarrassing : Prop
  pleadingLacksNecessaryAverments : Prop
  pleadingContainsScandalousVexatiousOrIrrelevantMatter : Prop
  withinPeriodForSubsequentPleading : Prop
  noticeOfVaguenessDeliveredWithinTenDays : Prop
  opportunityToRemoveWithinFifteenDays : Prop
  replyToVaguenessNoticeReceived : Prop
  exceptionDeliveredWithinTenDaysAfterReply : Prop
  exceptionDeliveredWithinFifteenDaysAfterReplyDue : Prop
  exceptionSetDownWithinFifteenDays : Prop
  strikeOutNoticeDeliveredWithinTenDays : Prop
  opportunityToRemoveWithinFifteenDaysOfNotice : Prop
  strikeOutSetDownWithinFiveDaysAfterRule6ReplyOrExpiry : Prop
  prejudiceIfMatterNotStruck : Prop
  groundsClearlyAndConciselyStated : Prop

def Rule23ExceptionGround (e : Rule23ExceptionOrStrikeOut) : Prop :=
  e.pleadingVagueOrEmbarrassing ∨ e.pleadingLacksNecessaryAverments

def Rule23VaguenessNoticeCompliant (e : Rule23ExceptionOrStrikeOut) : Prop :=
  e.pleadingVagueOrEmbarrassing →
    (e.noticeOfVaguenessDeliveredWithinTenDays ∧
      e.opportunityToRemoveWithinFifteenDays)

def Rule23ExceptionTimingCompliant (e : Rule23ExceptionOrStrikeOut) : Prop :=
  (e.replyToVaguenessNoticeReceived →
    e.exceptionDeliveredWithinTenDaysAfterReply) ∧
    (¬ e.replyToVaguenessNoticeReceived →
      e.exceptionDeliveredWithinFifteenDaysAfterReplyDue)

def Rule23ExceptionCompliant (e : Rule23ExceptionOrStrikeOut) : Prop :=
  Rule23ExceptionGround e ∧ e.withinPeriodForSubsequentPleading ∧
    Rule23ExceptionTimingCompliant e ∧ e.exceptionSetDownWithinFifteenDays ∧
    e.groundsClearlyAndConciselyStated

def Rule23StrikeOutCompliant (e : Rule23ExceptionOrStrikeOut) : Prop :=
  e.pleadingContainsScandalousVexatiousOrIrrelevantMatter ∧
    e.withinPeriodForSubsequentPleading ∧
    e.strikeOutNoticeDeliveredWithinTenDays ∧
    e.opportunityToRemoveWithinFifteenDaysOfNotice ∧
    e.strikeOutSetDownWithinFiveDaysAfterRule6ReplyOrExpiry ∧
    e.prejudiceIfMatterNotStruck

theorem rule23_vague_exception_requires_prior_opportunity
    (e : Rule23ExceptionOrStrikeOut)
    (h : Rule23VaguenessNoticeCompliant e)
    (hvague : e.pleadingVagueOrEmbarrassing) :
    e.noticeOfVaguenessDeliveredWithinTenDays ∧
      e.opportunityToRemoveWithinFifteenDays := h hvague

theorem rule23_strike_out_requires_prejudice
    (e : Rule23ExceptionOrStrikeOut)
    (h : Rule23StrikeOutCompliant e) :
    e.prejudiceIfMatterNotStruck := h.2.2.2.2.2

structure Rule24ReconventionClaim where
  defendantCounterclaims : Prop
  claimMaterialFactsComplyWithRules18And20 : Prop
  deliveredWithPlea : Prop
  plaintiffAgreesToLaterDelivery : Prop
  courtAllowsLaterDelivery : Prop
  separatelyDocumentedOrClearlyHeaded : Prop
  courtLeaveToJoinOtherPersons : Prop
  otherPersonsJoinedWithPlaintiff : Prop
  conditionalOnConventionClaimOrDefenceFailing : Prop
  rule24RequirementsComplied : Prop

def Rule24DeliveryPermitted (r : Rule24ReconventionClaim) : Prop :=
  r.deliveredWithPlea ∨ r.plaintiffAgreesToLaterDelivery ∨
    r.courtAllowsLaterDelivery

def Rule24ReconventionCompliant (r : Rule24ReconventionClaim) : Prop :=
  r.defendantCounterclaims ∧
    r.claimMaterialFactsComplyWithRules18And20 ∧
    Rule24DeliveryPermitted r ∧
    r.separatelyDocumentedOrClearlyHeaded ∧
    (r.otherPersonsJoinedWithPlaintiff → r.courtLeaveToJoinOtherPersons)

theorem rule24_reconvention_requires_rules18_and20_particulars
    (r : Rule24ReconventionClaim)
    (h : Rule24ReconventionCompliant r) :
    r.claimMaterialFactsComplyWithRules18And20 := h.2.1

theorem rule24_joining_other_persons_requires_leave
    (r : Rule24ReconventionClaim)
    (h : Rule24ReconventionCompliant r)
    (hjoin : r.otherPersonsJoinedWithPlaintiff) :
    r.courtLeaveToJoinOtherPersons := h.2.2.2.2 hjoin

structure Rule25ReplicationSequence where
  pleaServed : Prop
  daysAfterPlea : Nat
  replicationNecessary : Prop
  replicationDelivered : Prop
  pleaInReconventionExists : Prop
  pleaToReconventionDelivered : Prop
  replicationInReconventionNecessary : Prop
  replicationInReconventionDelivered : Prop
  daysAfterPleaInReconvention : Nat
  furtherPleadingDelivered : Prop
  daysAfterOpposingPleading : Nat
  mereJoinderOfIssueOrBareDenialOnly : Prop

def Rule25InitialResponseCompliant (r : Rule25ReplicationSequence) : Prop :=
  r.pleaServed →
    (r.daysAfterPlea ≤ 15 ∧
      (¬ r.replicationNecessary ∨ r.replicationDelivered) ∧
      (¬ r.pleaInReconventionExists ∨ r.pleaToReconventionDelivered))

def Rule25FurtherPleadingCompliant (r : Rule25ReplicationSequence) : Prop :=
  (r.pleaInReconventionExists →
    (r.daysAfterPleaInReconvention ≤ 10 ∧
      (¬ r.replicationInReconventionNecessary ∨
        r.replicationInReconventionDelivered))) ∧
    (r.furtherPleadingDelivered → r.daysAfterOpposingPleading ≤ 10)

def Rule25BareJoinderNeedsNoReplication (r : Rule25ReplicationSequence) : Prop :=
  r.mereJoinderOfIssueOrBareDenialOnly → ¬ r.replicationNecessary

def Rule25IssueJoinedAndPleadingsClosed (r : Rule25ReplicationSequence) : Prop :=
  r.mereJoinderOfIssueOrBareDenialOnly

theorem rule25_bare_joinder_does_not_require_replication
    (r : Rule25ReplicationSequence)
    (h : Rule25BareJoinderNeedsNoReplication r)
    (hbare : r.mereJoinderOfIssueOrBareDenialOnly) :
    ¬ r.replicationNecessary := h hbare

theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days
    (r : Rule25ReplicationSequence)
    (h : Rule25InitialResponseCompliant r)
    (hp : r.pleaServed) :
    r.daysAfterPlea ≤ 15 := (h hp).1


/-! ## Rules 20–25 — supplementary clause-level consequences -/

theorem rule20_declaration_clock_requires_receipt_of_notice
    (d : Rule20DeclarationDuty)
    (h : Rule20DeclarationRequired d) :
    d.plaintiffReceivedNotice := h.2.2.1

structure Rule21TrialCostReview where
  trialConcluded : Prop
  furtherParticularsRequested : Prop
  requestStrictlyNecessary : Prop
  replyStrictlyNecessary : Prop
  unnecessaryRequestOrReplyCostsDisallowed : Prop
  eitherPartyOrderedToPayWastedCosts : Prop

def Rule21TrialCostReviewCompliant (c : Rule21TrialCostReview) : Prop :=
  c.trialConcluded →
    ((c.furtherParticularsRequested ∧
      (¬ c.requestStrictlyNecessary ∨ ¬ c.replyStrictlyNecessary)) →
        c.unnecessaryRequestOrReplyCostsDisallowed)

def Rule21WastedCostsOrderNormativeForce : NormativeForce := .discretionary

theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs
    (c : Rule21TrialCostReview)
    (h : Rule21TrialCostReviewCompliant c)
    (hconcluded : c.trialConcluded)
    (hrequested : c.furtherParticularsRequested)
    (hunnecessary : ¬ c.requestStrictlyNecessary ∨ ¬ c.replyStrictlyNecessary) :
    c.unnecessaryRequestOrReplyCostsDisallowed :=
  h hconcluded ⟨hrequested, hunnecessary⟩

theorem rule21_wasted_costs_order_is_discretionary :
    Rule21WastedCostsOrderNormativeForce = .discretionary := rfl

structure Rule22ReconventionJudgmentDiscretion where
  reconventionWouldExtinguishPlaintiffClaimInWholeOrPart : Prop
  defendantRequestsPostponement : Prop
  interestedPersonAppliesForDifferentOrder : Prop
  courtOrdersOtherwise : Prop
  otherDefenceRaised : Prop
  nonExtinguishedPartOfClaim : Prop
  courtGivesJudgmentOnNonExtinguishedPart : Prop

def Rule22PostponementApplies (j : Rule22ReconventionJudgmentDiscretion) : Prop :=
  j.reconventionWouldExtinguishPlaintiffClaimInWholeOrPart ∧
    j.defendantRequestsPostponement ∧ ¬ j.courtOrdersOtherwise

def Rule22NonExtinguishedJudgmentPermitted
    (j : Rule22ReconventionJudgmentDiscretion) : Prop :=
  j.nonExtinguishedPartOfClaim ∧ ¬ j.otherDefenceRaised →
    j.courtGivesJudgmentOnNonExtinguishedPart

def Rule22NonExtinguishedJudgmentNormativeForce : NormativeForce := .discretionary

theorem rule22_requested_postponement_operates_unless_court_orders_otherwise
    (j : Rule22ReconventionJudgmentDiscretion)
    (h : Rule22PostponementApplies j) :
    j.reconventionWouldExtinguishPlaintiffClaimInWholeOrPart ∧
      j.defendantRequestsPostponement ∧ ¬ j.courtOrdersOtherwise := h

theorem rule22_non_extinguished_part_judgment_is_discretionary :
    Rule22NonExtinguishedJudgmentNormativeForce = .discretionary := rfl

structure Rule23PleadingOverEffect where
  exceptionTaken : Prop
  applicationToStrikeOutMade : Prop
  pleaOverNecessary : Prop
  replicationOverNecessary : Prop
  otherPleadingOverNecessary : Prop

def Rule23NoPleadingOverRequired (e : Rule23PleadingOverEffect) : Prop :=
  (e.exceptionTaken ∨ e.applicationToStrikeOutMade) →
    (¬ e.pleaOverNecessary ∧ ¬ e.replicationOverNecessary ∧
      ¬ e.otherPleadingOverNecessary)

theorem rule23_exception_or_strike_out_needs_no_pleading_over
    (e : Rule23PleadingOverEffect)
    (h : Rule23NoPleadingOverRequired e)
    (hexceptionOrStrikeOut : e.exceptionTaken ∨ e.applicationToStrikeOutMade) :
    ¬ e.pleaOverNecessary ∧ ¬ e.replicationOverNecessary ∧
      ¬ e.otherPleadingOverNecessary := h hexceptionOrStrikeOut

structure Rule24AdditionalTitle where
  leaveGrantedToJoinOtherPersons : Prop
  furtherTitleAddedToPlea : Prop
  titleCorrespondsToHypotheticalAction : Prop
  allFurtherPleadingsCarryFurtherTitle : Prop

def Rule24AdditionalTitleCompliant (t : Rule24AdditionalTitle) : Prop :=
  t.leaveGrantedToJoinOtherPersons →
    (t.furtherTitleAddedToPlea ∧
      t.titleCorrespondsToHypotheticalAction ∧
      t.allFurtherPleadingsCarryFurtherTitle)

theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings
    (t : Rule24AdditionalTitle)
    (h : Rule24AdditionalTitleCompliant t)
    (hleave : t.leaveGrantedToJoinOtherPersons) :
    t.furtherTitleAddedToPlea ∧
      t.titleCorrespondsToHypotheticalAction ∧
      t.allFurtherPleadingsCarryFurtherTitle := h hleave

structure Rule25JoinderOfIssueEffect where
  subsequentPleadingNecessary : Prop
  partyJoinsIssueOnPreviousPleading : Prop
  materialAllegationsNotSpecificallyDealtWith : Prop
  thoseMaterialAllegationsDeniedByJoinder : Prop

def Rule25JoinderOfIssueCompliant (j : Rule25JoinderOfIssueEffect) : Prop :=
  (j.subsequentPleadingNecessary ∧ j.partyJoinsIssueOnPreviousPleading ∧
    j.materialAllegationsNotSpecificallyDealtWith) →
      j.thoseMaterialAllegationsDeniedByJoinder

theorem rule25_general_joinder_of_issue_operates_as_denial
    (j : Rule25JoinderOfIssueEffect)
    (h : Rule25JoinderOfIssueCompliant j)
    (hnecessary : j.subsequentPleadingNecessary)
    (hjoin : j.partyJoinsIssueOnPreviousPleading)
    (hnotdealt : j.materialAllegationsNotSpecificallyDealtWith) :
    j.thoseMaterialAllegationsDeniedByJoinder :=
  h ⟨hnecessary, hjoin, hnotdealt⟩



/-! ## Rules 26–30 — barring, condonation, amendment, closure and irregularity -/

structure Rule26BarFacts where
  pleadingIsReplicationOrSubsequent : Prop
  replicationOrSubsequentDeadlineExpired : Prop
  replicationOrSubsequentDeliveredInTime : Prop
  otherPleadingDeadlineExpired : Prop
  barNoticeServed : Prop
  daysAfterNotice : Nat
  agreedFurtherPeriod : Prop
  agreedFurtherPeriodExpired : Prop
  pleadingDeliveredWithinNoticePeriodOrAgreement : Prop

def Rule26AutomaticBar (b : Rule26BarFacts) : Prop :=
  (b.pleadingIsReplicationOrSubsequent ∧
    b.replicationOrSubsequentDeadlineExpired ∧
    ¬ b.replicationOrSubsequentDeliveredInTime) ∨
  (b.otherPleadingDeadlineExpired ∧
    ¬ b.pleadingIsReplicationOrSubsequent ∧
    b.barNoticeServed ∧
    ((¬ b.agreedFurtherPeriod ∧ b.daysAfterNotice > 5) ∨
      (b.agreedFurtherPeriod ∧ b.agreedFurtherPeriodExpired)) ∧
    ¬ b.pleadingDeliveredWithinNoticePeriodOrAgreement)

theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred
    (b : Rule26BarFacts)
    (hkind : b.pleadingIsReplicationOrSubsequent)
    (hexpired : b.replicationOrSubsequentDeadlineExpired)
    (hnotdelivered : ¬ b.replicationOrSubsequentDeliveredInTime) :
    Rule26AutomaticBar b :=
  Or.inl ⟨hkind, hexpired, hnotdelivered⟩

theorem rule26_other_pleading_requires_notice_before_bar
    (b : Rule26BarFacts)
    (hbar : Rule26AutomaticBar b)
    (hnotrep : ¬ b.pleadingIsReplicationOrSubsequent) :
    b.barNoticeServed := by
  rcases hbar with hrep | hotherRoute
  · exact False.elim (hnotrep hrep.1)
  · exact hotherRoute.2.2.1

structure Rule27ExtensionApplication where
  partiesHaveAgreed : Prop
  noticeOfApplication : Prop
  goodCauseShown : Prop
  applicationAfterOriginalExpiry : Prop
  courtGrantsExtensionOrAbridgement : Prop
  courtVariesOrCancelsExpiryConsequences : Prop
  nonComplianceToBeCondoned : Prop
  courtCondonesNonCompliance : Prop
  ruleNisiDischargedByApplicantDefault : Prop
  courtRevivesRuleNisi : Prop
  courtDirectsRuleNeedNotBeServedAgain : Prop

def Rule27TimeReliefPermitted (a : Rule27ExtensionApplication) : Prop :=
  ¬ a.partiesHaveAgreed ∧ a.noticeOfApplication ∧ a.goodCauseShown

def Rule27LateExtensionPermitted (a : Rule27ExtensionApplication) : Prop :=
  a.applicationAfterOriginalExpiry ∧ a.goodCauseShown

def Rule27CondonationPermitted (a : Rule27ExtensionApplication) : Prop :=
  a.nonComplianceToBeCondoned ∧ a.goodCauseShown → a.courtCondonesNonCompliance

def Rule27RuleNisiRevivalPermitted (a : Rule27ExtensionApplication) : Prop :=
  a.ruleNisiDischargedByApplicantDefault →
    (a.courtRevivesRuleNisi ∧ a.courtDirectsRuleNeedNotBeServedAgain)

theorem rule27_extension_or_abridgement_requires_notice_and_good_cause
    (a : Rule27ExtensionApplication)
    (h : Rule27TimeReliefPermitted a) :
    a.noticeOfApplication ∧ a.goodCauseShown := ⟨h.2.1, h.2.2⟩

theorem rule27_extension_may_be_granted_after_expiry_on_good_cause
    (a : Rule27ExtensionApplication)
    (h : Rule27LateExtensionPermitted a) :
    a.applicationAfterOriginalExpiry ∧ a.goodCauseShown := h

structure Rule28AmendmentProcedure where
  noticeToAllOtherParties : Prop
  particularsOfAmendmentFurnished : Prop
  objectionPeriodTenDays : Prop
  writtenObjectionDeliveredWithinTenDays : Prop
  objectionGroundsClearlyStated : Prop
  partyWishesToProceedAfterObjection : Prop
  applicationForLeaveWithinTenDaysAfterObjection : Prop
  noObjectionDelivered : Prop
  amendmentEffectedWithinTenDaysAfterObjectionPeriod : Prop
  courtAuthorisedAmendment : Prop
  amendmentEffectedWithinTenDaysOfAuthorisation : Prop
  amendedPagesDelivered : Prop
  consequentialAdjustmentWithinFifteenDays : Prop
  partyAffectedByAmendment : Prop
  costsOccasionedByAmendmentPaidByNotifyingParty : Prop
  courtGrantsLeaveBeforeJudgment : Prop

def Rule28NoticeCompliant (a : Rule28AmendmentProcedure) : Prop :=
  a.noticeToAllOtherParties ∧ a.particularsOfAmendmentFurnished ∧
    a.objectionPeriodTenDays

def Rule28ObjectionCompliant (a : Rule28AmendmentProcedure) : Prop :=
  a.writtenObjectionDeliveredWithinTenDays →
    (a.objectionGroundsClearlyStated ∧
      (a.partyWishesToProceedAfterObjection →
        a.applicationForLeaveWithinTenDaysAfterObjection))

def Rule28UnopposedAmendmentPermitted (a : Rule28AmendmentProcedure) : Prop :=
  a.noObjectionDelivered →
    a.amendmentEffectedWithinTenDaysAfterObjectionPeriod

def Rule28CourtAuthorisedAmendmentCompliant (a : Rule28AmendmentProcedure) : Prop :=
  a.courtAuthorisedAmendment →
    (a.amendmentEffectedWithinTenDaysOfAuthorisation ∧
      a.amendedPagesDelivered)

def Rule28ConsequentialAdjustmentCompliant (a : Rule28AmendmentProcedure) : Prop :=
  a.partyAffectedByAmendment →
    a.consequentialAdjustmentWithinFifteenDays

theorem rule28_notice_requires_particulars_and_ten_day_objection_period
    (a : Rule28AmendmentProcedure)
    (h : Rule28NoticeCompliant a) :
    a.noticeToAllOtherParties ∧ a.particularsOfAmendmentFurnished ∧
      a.objectionPeriodTenDays := h

theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days
    (a : Rule28AmendmentProcedure)
    (h : Rule28UnopposedAmendmentPermitted a)
    (hno : a.noObjectionDelivered) :
    a.amendmentEffectedWithinTenDaysAfterObjectionPeriod := h hno

structure Rule29PleadingsClosureFacts where
  partiesJoinedIssueWithoutNewMatter : Prop
  lastDayForFurtherPleadingElapsedWithoutFiling : Prop
  writtenAgreementThatPleadingsClosed : Prop
  writtenAgreementFiledWithRegistrar : Prop
  partiesUnableToAgreeOnClosure : Prop
  partyAppliesForClosureOrder : Prop
  courtDeclaresPleadingsClosed : Prop
  trialDateAllocatedByRegistrar : Prop
  registrarInformsAllParties : Prop
  partyAppliedForTrialDate : Prop
  daysAfterRegistrarNotification : Nat
  applicantDeliversTrialSetDownNoticeToAllParties : Prop

def Rule29PleadingsClosed (p : Rule29PleadingsClosureFacts) : Prop :=
  p.partiesJoinedIssueWithoutNewMatter ∨
    p.lastDayForFurtherPleadingElapsedWithoutFiling ∨
    (p.writtenAgreementThatPleadingsClosed ∧ p.writtenAgreementFiledWithRegistrar) ∨
    (p.partiesUnableToAgreeOnClosure ∧ p.partyAppliesForClosureOrder ∧
      p.courtDeclaresPleadingsClosed)

def Rule29TrialNoticeCompliant (p : Rule29PleadingsClosureFacts) : Prop :=
  p.trialDateAllocatedByRegistrar →
    (p.registrarInformsAllParties ∧
      (p.partyAppliedForTrialDate →
        (p.daysAfterRegistrarNotification ≤ 10 ∧
          p.applicantDeliversTrialSetDownNoticeToAllParties)))

def Rule29WrittenAgreementClosureCompliant
    (p : Rule29PleadingsClosureFacts) : Prop :=
  p.writtenAgreementThatPleadingsClosed →
    p.writtenAgreementFiledWithRegistrar

theorem rule29_written_closure_agreement_must_be_filed
    (p : Rule29PleadingsClosureFacts)
    (h : Rule29WrittenAgreementClosureCompliant p)
    (hwritten : p.writtenAgreementThatPleadingsClosed) :
    p.writtenAgreementFiledWithRegistrar := h hwritten

theorem rule29_trial_setdown_notice_due_within_ten_days
    (p : Rule29PleadingsClosureFacts)
    (h : Rule29TrialNoticeCompliant p)
    (hallocated : p.trialDateAllocatedByRegistrar)
    (hparty : p.partyAppliedForTrialDate) :
    p.daysAfterRegistrarNotification ≤ 10 :=
  (h hallocated).2 hparty |>.1

structure Rule30IrregularProceedingRemedy where
  irregularOrImproperStepTaken : Prop
  applicationOnNoticeToAllParties : Prop
  particularsOfIrregularitySpecified : Prop
  applicantTookFurtherStepWithKnowledge : Prop
  noticeToRemoveCauseWithinTenDaysOfKnowledge : Prop
  opponentGivenTenDaysToRemoveCause : Prop
  applicationWithinFifteenDaysAfterCurePeriod : Prop
  courtFindsStepIrregularOrImproper : Prop
  courtSetsAsideWholeOrPart : Prop
  courtGrantsLeaveToAmendOrOtherOrder : Prop
  courtOrderNotYetCompliedWith : Prop
  furtherStepTakenBeforeCompliance : Prop
  applicationForExtensionToComply : Prop

def Rule30ApplicationAdmissible (r : Rule30IrregularProceedingRemedy) : Prop :=
  r.irregularOrImproperStepTaken ∧
    r.applicationOnNoticeToAllParties ∧
    r.particularsOfIrregularitySpecified ∧
    ¬ r.applicantTookFurtherStepWithKnowledge ∧
    r.noticeToRemoveCauseWithinTenDaysOfKnowledge ∧
    r.opponentGivenTenDaysToRemoveCause ∧
    r.applicationWithinFifteenDaysAfterCurePeriod

def Rule30CourtRemedy (r : Rule30IrregularProceedingRemedy) : Prop :=
  r.courtFindsStepIrregularOrImproper →
    (r.courtSetsAsideWholeOrPart ∨ r.courtGrantsLeaveToAmendOrOtherOrder)

def Rule30FurtherStepProhibited (r : Rule30IrregularProceedingRemedy) : Prop :=
  r.courtOrderNotYetCompliedWith →
    (¬ r.furtherStepTakenBeforeCompliance ∨
      r.applicationForExtensionToComply)

theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence
    (r : Rule30IrregularProceedingRemedy)
    (h : Rule30ApplicationAdmissible r) :
    ¬ r.applicantTookFurtherStepWithKnowledge ∧
      r.noticeToRemoveCauseWithinTenDaysOfKnowledge ∧
      r.opponentGivenTenDaysToRemoveCause ∧
      r.applicationWithinFifteenDaysAfterCurePeriod := ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩


/-! ## Rules 26–30 — recess counting, discretion and amendment costs -/

structure Rule26PleadingRecessClock where
  calendarDaysElapsed : Nat
  excludedDaysBetween16DecemberAnd15January : Nat
  countedPleadingDays : Nat

def Rule26PleadingClockCompliant (c : Rule26PleadingRecessClock) : Prop :=
  c.countedPleadingDays + c.excludedDaysBetween16DecemberAnd15January =
    c.calendarDaysElapsed

theorem rule26_recess_days_are_excluded_from_pleading_periods
    (c : Rule26PleadingRecessClock)
    (h : Rule26PleadingClockCompliant c) :
    c.countedPleadingDays + c.excludedDaysBetween16DecemberAnd15January =
      c.calendarDaysElapsed := h

theorem rule26_counted_days_do_not_exceed_calendar_days
    (c : Rule26PleadingRecessClock)
    (h : Rule26PleadingClockCompliant c) :
    c.countedPleadingDays ≤ c.calendarDaysElapsed := by
  rw [← h]
  exact Nat.le_add_right _ _

def Rule27ExtensionNormativeForce : NormativeForce := .discretionary
def Rule27CondonationNormativeForce : NormativeForce := .discretionary
def Rule27RuleNisiRevivalNormativeForce : NormativeForce := .discretionary

theorem rule27_extension_power_is_discretionary :
    Rule27ExtensionNormativeForce = .discretionary := rfl

theorem rule27_condonation_power_is_discretionary :
    Rule27CondonationNormativeForce = .discretionary := rfl

theorem rule27_rule_nisi_revival_power_is_discretionary :
    Rule27RuleNisiRevivalNormativeForce = .discretionary := rfl

structure Rule28AmendmentCostConsequence where
  noticeOfAmendmentGiven : Prop
  costsOccasionedToOtherParties : Prop
  courtOtherwiseDirects : Prop
  notifyingPartyPaysCosts : Prop

def Rule28AmendmentCostsCompliant (c : Rule28AmendmentCostConsequence) : Prop :=
  c.noticeOfAmendmentGiven ∧ c.costsOccasionedToOtherParties ∧
    ¬ c.courtOtherwiseDirects → c.notifyingPartyPaysCosts

def Rule28CourtLeaveNormativeForce : NormativeForce := .discretionary

theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise
    (c : Rule28AmendmentCostConsequence)
    (h : Rule28AmendmentCostsCompliant c)
    (hnotice : c.noticeOfAmendmentGiven)
    (hcosts : c.costsOccasionedToOtherParties)
    (hnoorder : ¬ c.courtOtherwiseDirects) :
    c.notifyingPartyPaysCosts :=
  h ⟨hnotice, hcosts, hnoorder⟩

theorem rule28_court_leave_to_amend_is_discretionary :
    Rule28CourtLeaveNormativeForce = .discretionary := rfl

def Rule30CourtRemedyNormativeForce : NormativeForce := .discretionary

theorem rule30_set_aside_or_other_remedy_is_discretionary :
    Rule30CourtRemedyNormativeForce = .discretionary := rfl



/-! ## Rules 31–34 — confession/default, summary judgment, special cases and offers -/

structure Rule31ConfessionFacts where
  claimIsDivorceOrNullityRelief : Prop
  defendantConfessesWholeOrPart : Prop
  defendantPersonallySignsConfession : Prop
  witnessedByDefendantAttorneyNotPlaintiffAttorney : Prop
  alternativelyVerifiedByAffidavit : Prop
  confessionFurnishedToPlaintiff : Prop
  writtenApplicationThroughRegistrarToJudge : Prop

def Rule31ConfessionPermitted (c : Rule31ConfessionFacts) : Prop :=
  ¬ c.claimIsDivorceOrNullityRelief ∧
    c.defendantPersonallySignsConfession ∧
    (c.witnessedByDefendantAttorneyNotPlaintiffAttorney ∨
      c.alternativelyVerifiedByAffidavit)

def Rule31ConfessionJudgmentApplication (c : Rule31ConfessionFacts) : Prop :=
  c.defendantConfessesWholeOrPart →
    (c.confessionFurnishedToPlaintiff ∧
      c.writtenApplicationThroughRegistrarToJudge)

theorem rule31_confession_requires_personal_signature_and_independent_verification
    (c : Rule31ConfessionFacts)
    (h : Rule31ConfessionPermitted c) :
    c.defendantPersonallySignsConfession ∧
      (c.witnessedByDefendantAttorneyNotPlaintiffAttorney ∨
        c.alternativelyVerifiedByAffidavit) := ⟨h.2.1, h.2.2⟩

structure Rule31DefaultJudgmentFacts where
  claimIsNotDebtOrLiquidatedDemand : Prop
  defendantInDefaultOfNoticeOrPlea : Prop
  plaintiffSetsDownForDefaultJudgment : Prop
  evidenceHeard : Prop
  courtGrantsJudgmentOrOtherOrder : Prop
  noticeOfHearingAtLeastFiveDays : Prop
  defendantDefaultedInNoticeOfIntentionToDefend : Prop
  daysAfterKnowledgeOfJudgment : Nat
  rescissionApplicationOnNoticeToPlaintiff : Prop
  goodCauseShown : Prop
  courtRescindsJudgment : Prop

def Rule31NonLiquidatedDefaultRoute (d : Rule31DefaultJudgmentFacts) : Prop :=
  d.claimIsNotDebtOrLiquidatedDemand ∧
    d.defendantInDefaultOfNoticeOrPlea ∧
    d.plaintiffSetsDownForDefaultJudgment ∧
    d.evidenceHeard

def Rule31DefaultHearingNoticeCompliant (d : Rule31DefaultJudgmentFacts) : Prop :=
  d.defendantDefaultedInNoticeOfIntentionToDefend ∨
    d.noticeOfHearingAtLeastFiveDays

def Rule31RescissionWithinTwentyDays (d : Rule31DefaultJudgmentFacts) : Prop :=
  d.daysAfterKnowledgeOfJudgment ≤ 20 ∧
    d.rescissionApplicationOnNoticeToPlaintiff ∧ d.goodCauseShown

theorem rule31_nonliquidated_default_requires_default_and_setdown
    (d : Rule31DefaultJudgmentFacts)
    (h : Rule31NonLiquidatedDefaultRoute d) :
    d.defendantInDefaultOfNoticeOrPlea ∧ d.plaintiffSetsDownForDefaultJudgment :=
  ⟨h.2.1, h.2.2.1⟩

theorem rule31_default_rescission_window_is_twenty_days
    (d : Rule31DefaultJudgmentFacts)
    (h : Rule31RescissionWithinTwentyDays d) :
    d.daysAfterKnowledgeOfJudgment ≤ 20 := h.1

structure Rule31RegistrarDefaultJudgment where
  everyClaimIsDebtOrLiquidatedDemand : Prop
  defendantInDefaultOfNoticeOrPlea : Prop
  writtenApplicationFiledWithRegistrar : Prop
  pleaDefaultNoticeAtLeastFiveDays : Prop
  residentialPropertySpeciallyExecutable : Prop
  registrarRefersResidentialExecutionToCourt : Prop
  registrarRecordsJudgmentOrDirection : Prop
  registrarGrantsOrRefusesOrPostponesOrRequestsSubmissions : Prop
  daysAfterKnowledgeOfRegistrarDecision : Nat
  partyAppliesForReconsideration : Prop
  reconsiderationSetDownWithinTwentyDays : Prop

def Rule31RegistrarRouteCompliant (r : Rule31RegistrarDefaultJudgment) : Prop :=
  r.everyClaimIsDebtOrLiquidatedDemand ∧
    r.defendantInDefaultOfNoticeOrPlea ∧
    r.writtenApplicationFiledWithRegistrar ∧
    (r.residentialPropertySpeciallyExecutable →
      r.registrarRefersResidentialExecutionToCourt) ∧
    r.registrarRecordsJudgmentOrDirection

def Rule31RegistrarReconsiderationCompliant
    (r : Rule31RegistrarDefaultJudgment) : Prop :=
  r.partyAppliesForReconsideration →
    (r.daysAfterKnowledgeOfRegistrarDecision ≤ 20 ∧
      r.reconsiderationSetDownWithinTwentyDays)

structure Rule31PaidJudgmentRescission where
  judgmentDebtPaid : Prop
  judgmentInterestPaid : Prop
  judgmentCostsPaid : Prop
  Form2CUsed : Prop
  reasonableProofOfPaymentAttached : Prop
  servedOnJudgmentCreditor : Prop
  daysNoticeExcludingWeekendsAndPublicHolidays : Nat
  proofOfServiceAccompaniesApplication : Prop

def Rule31PaidRescissionCompliant (r : Rule31PaidJudgmentRescission) : Prop :=
  r.judgmentDebtPaid ∧ r.judgmentInterestPaid ∧ r.judgmentCostsPaid ∧
    r.Form2CUsed ∧ r.reasonableProofOfPaymentAttached ∧
    r.servedOnJudgmentCreditor ∧
    r.daysNoticeExcludingWeekendsAndPublicHolidays ≥ 10 ∧
    r.proofOfServiceAccompaniesApplication

theorem rule31_paid_rescission_requires_debt_interest_and_costs
    (r : Rule31PaidJudgmentRescission)
    (h : Rule31PaidRescissionCompliant r) :
    r.judgmentDebtPaid ∧ r.judgmentInterestPaid ∧ r.judgmentCostsPaid :=
  ⟨h.1, h.2.1, h.2.2.1⟩

/-! ## Rule 32 — summary judgment -/

inductive Rule32EligibleClaim
  | liquidDocument
  | liquidatedMoneyAmount
  | deliveryOfSpecifiedMovableProperty
  | ejectment
  deriving DecidableEq, Repr

structure Rule32SummaryJudgmentApplication where
  defendantHasDeliveredPlea : Prop
  eligibleClaim : Rule32EligibleClaim
  noticeAndAffidavitWithinFifteenDaysOfPlea : Prop
  deponentCanSwearPositivelyToFacts : Prop
  causeOfActionAndAmountVerified : Prop
  pointOfLawAndSupportingFactsIdentified : Prop
  explainsWhyDefenceRaisesNoIssueForTrial : Prop
  liquidDocumentClaim : Prop
  liquidDocumentCopyAnnexed : Prop
  hearingAtLeastFifteenDaysAfterNotice : Prop

def Rule32ApplicationCompliant (a : Rule32SummaryJudgmentApplication) : Prop :=
  a.defendantHasDeliveredPlea ∧
    a.noticeAndAffidavitWithinFifteenDaysOfPlea ∧
    a.deponentCanSwearPositivelyToFacts ∧
    a.causeOfActionAndAmountVerified ∧
    a.pointOfLawAndSupportingFactsIdentified ∧
    a.explainsWhyDefenceRaisesNoIssueForTrial ∧
    (a.liquidDocumentClaim →
      (a.liquidDocumentCopyAnnexed ∧
        a.hearingAtLeastFifteenDaysAfterNotice))

structure Rule32DefenceToSummaryJudgment where
  defendantGivesSecurityToCourtSatisfaction : Prop
  bonaFideDefence : Prop
  defenceAffidavitDeliveredFiveDaysBeforeHearing : Prop
  affidavitDisclosesNatureAndGrounds : Prop
  affidavitDisclosesMaterialFacts : Prop
  courtGrantsLeaveToGiveOralEvidence : Prop
  defendantOrWitnessCanSwearPositively : Prop

def Rule32DefenceEstablished (d : Rule32DefenceToSummaryJudgment) : Prop :=
  d.defendantGivesSecurityToCourtSatisfaction ∨
    (d.bonaFideDefence ∧
      (d.defenceAffidavitDeliveredFiveDaysBeforeHearing ∨
        d.courtGrantsLeaveToGiveOralEvidence) ∧
      d.defendantOrWitnessCanSwearPositively ∧
      d.affidavitDisclosesNatureAndGrounds ∧
      d.affidavitDisclosesMaterialFacts)

theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit
    (a : Rule32SummaryJudgmentApplication)
    (h : Rule32ApplicationCompliant a) :
    a.defendantHasDeliveredPlea ∧
      a.noticeAndAffidavitWithinFifteenDaysOfPlea := ⟨h.1, h.2.1⟩

theorem rule32_bona_fide_defence_requires_full_particulars
    (d : Rule32DefenceToSummaryJudgment)
    (h : Rule32DefenceEstablished d)
    (hnotsecurity : ¬ d.defendantGivesSecurityToCourtSatisfaction) :
    d.bonaFideDefence ∧ d.affidavitDisclosesNatureAndGrounds ∧
      d.affidavitDisclosesMaterialFacts := by
  rcases h with hsecurity | hdefence
  · exact False.elim (hnotsecurity hsecurity)
  · exact ⟨hdefence.1, hdefence.2.2.2.1, hdefence.2.2.2.2⟩

/-! ## Rule 33 — special cases and separate questions -/

structure Rule33SpecialCase where
  proceedingsInstituted : Prop
  partiesAgreeInWritingToSpecialCase : Prop
  factsAgreedAndSetOut : Prop
  questionsOfLawAndContentionsSetOut : Prop
  necessaryDocumentsAnnexed : Prop
  consecutiveParagraphs : Prop
  signedByAdvocateAndAttorneyForEachParty : Prop
  personallyRepresentedPartySigns : Prop
  setDownForTrialOrOpposedApplication : Prop
  minorOrPersonUnderDisabilityParty : Prop
  courtRequiresProofOfTruthForThatParty : Prop
  proofOfTruthSupplied : Prop

def Rule33SpecialCaseCompliant (s : Rule33SpecialCase) : Prop :=
  s.proceedingsInstituted ∧ s.partiesAgreeInWritingToSpecialCase ∧
    s.factsAgreedAndSetOut ∧ s.questionsOfLawAndContentionsSetOut ∧
    s.necessaryDocumentsAnnexed ∧ s.consecutiveParagraphs ∧
    (s.signedByAdvocateAndAttorneyForEachParty ∨ s.personallyRepresentedPartySigns) ∧
    s.setDownForTrialOrOpposedApplication ∧
    (s.minorOrPersonUnderDisabilityParty →
      (s.courtRequiresProofOfTruthForThatParty → s.proofOfTruthSupplied))

structure Rule33SeparateQuestion where
  questionOfLawOrFact : Prop
  convenientlyDecidedBeforeEvidenceOrSeparately : Prop
  courtActsMeroMotuOrPartyApplies : Prop
  separateDisposalDirected : Prop
  furtherProceedingsStayedUntilDecision : Prop
  partiesAgreeOnFactsForQuestionOfLaw : Prop
  courtGivesJudgmentWithoutEvidence : Prop

def Rule33SeparateQuestionPermitted (q : Rule33SeparateQuestion) : Prop :=
  q.questionOfLawOrFact ∧ q.convenientlyDecidedBeforeEvidenceOrSeparately ∧
    q.separateDisposalDirected

theorem rule33_special_case_requires_agreed_facts_and_questions_of_law
    (s : Rule33SpecialCase)
    (h : Rule33SpecialCaseCompliant s) :
    s.factsAgreedAndSetOut ∧ s.questionsOfLawAndContentionsSetOut :=
  ⟨h.2.2.1, h.2.2.2.1⟩

/-! ## Rule 34 — offers and tenders to settle -/

structure Rule34OfferOrTender where
  sumOfMoneyClaimed : Prop
  defendantMakesWrittenOffer : Prop
  defendantOrWrittenAuthorisedAttorneySigns : Prop
  actToBePerformedByDefendant : Prop
  tenderIncludesIrrevocablePowerOfAttorneyIfNotPersonalAct : Prop
  contributionOrIndemnityOffered : Prop
  writtenContributionOrIndemnityTermsSetOut : Prop
  noticeToAllParties : Prop
  offerTermsStateCostsAndClaimScope : Prop
  daysAfterNoticeOfOffer : Nat
  offerAccepted : Prop
  writtenConsentOrCourtOrderForLateAcceptance : Prop
  failureToPayOrPerformWithinTenDays : Prop
  fiveDaysWrittenNoticeBeforeJudgmentApplication : Prop
  applicationThroughRegistrarToJudge : Prop
  withoutPrejudice : Prop
  judgmentNotYetGiven : Prop
  offerDisclosedToCourt : Prop
  daysAfterCostsJudgmentToNotifyRegistrar : Nat
  costsQuestionReconsidered : Prop

def Rule34OfferValid (o : Rule34OfferOrTender) : Prop :=
  (o.sumOfMoneyClaimed → o.defendantMakesWrittenOffer) ∧
    (o.defendantMakesWrittenOffer →
      o.defendantOrWrittenAuthorisedAttorneySigns) ∧
    (o.actToBePerformedByDefendant →
      o.tenderIncludesIrrevocablePowerOfAttorneyIfNotPersonalAct) ∧
    (o.contributionOrIndemnityOffered →
      o.writtenContributionOrIndemnityTermsSetOut) ∧
    o.noticeToAllParties ∧ o.offerTermsStateCostsAndClaimScope

def Rule34AcceptanceTimelyOrAuthorised (o : Rule34OfferOrTender) : Prop :=
  o.offerAccepted →
    (o.daysAfterNoticeOfOffer ≤ 15 ∨
      o.writtenConsentOrCourtOrderForLateAcceptance)

def Rule34DefaultEnforcementAvailable (o : Rule34OfferOrTender) : Prop :=
  o.failureToPayOrPerformWithinTenDays →
    (o.fiveDaysWrittenNoticeBeforeJudgmentApplication ∧
      o.applicationThroughRegistrarToJudge)

def Rule34WithoutPrejudiceConfidentiality (o : Rule34OfferOrTender) : Prop :=
  o.withoutPrejudice ∧ o.judgmentNotYetGiven →
    ¬ o.offerDisclosedToCourt

def Rule34CostsReconsiderationWindow (o : Rule34OfferOrTender) : Prop :=
  o.daysAfterCostsJudgmentToNotifyRegistrar ≤ 5 →
    o.costsQuestionReconsidered

theorem rule34_offer_acceptance_period_is_fifteen_days
    (o : Rule34OfferOrTender)
    (h : Rule34AcceptanceTimelyOrAuthorised o)
    (ha : o.offerAccepted)
    (hlate : ¬ o.writtenConsentOrCourtOrderForLateAcceptance) :
    o.daysAfterNoticeOfOffer ≤ 15 := by
  rcases h ha with htimely | hconsent
  · exact htimely
  · exact False.elim (hlate hconsent)

theorem rule34_default_enforcement_requires_five_day_notice
    (o : Rule34OfferOrTender)
    (h : Rule34DefaultEnforcementAvailable o)
    (hfail : o.failureToPayOrPerformWithinTenDays) :
    o.fiveDaysWrittenNoticeBeforeJudgmentApplication :=
  (h hfail).1



/-! ## Rule 34A — interim payments in personal-injury and death claims -/

structure Rule34AInterimPaymentFacts where
  claimForPersonalInjuryOrDeathDamages : Prop
  noticeToDefendPeriodExpired : Prop
  interimPaymentApplicationMade : Prop
  claimForMedicalCostsOrLossOfIncome : Prop
  affidavitStatesAmountAndGrounds : Prop
  documentaryProofOrCertifiedCopiesAttached : Prop
  defendantAdmittedLiabilityInWriting : Prop
  plaintiffHasJudgmentForDamagesToBeDetermined : Prop
  courtConsidersInterimPaymentJust : Prop
  amountIsReasonableProportionOfLikelyDamages : Prop
  contributoryNegligenceSetoffAndCounterclaimConsidered : Prop
  defendantInsuredOrHasMeans : Prop
  courtOrdersInterimPayment : Prop
  paymentPaidInFullUnlessCourtOrdersOtherwise : Prop
  courtDirectsFurtherProcedureOrEarlyTrial : Prop
  interimPaymentNotDisclosedBeforeQuantumDetermined : Prop
  courtConsentToDiscontinueOrWithdraw : Prop
  actionDiscontinuedOrClaimWithdrawn : Prop
  courtOrdersRepaymentVariationDischargeOrContribution : Prop

def Rule34AApplicationPermitted (a : Rule34AInterimPaymentFacts) : Prop :=
  a.claimForPersonalInjuryOrDeathDamages ∧
    a.noticeToDefendPeriodExpired ∧
    a.interimPaymentApplicationMade ∧
    a.claimForMedicalCostsOrLossOfIncome

def Rule34AApplicationEvidenceCompliant (a : Rule34AInterimPaymentFacts) : Prop :=
  a.affidavitStatesAmountAndGrounds ∧
    a.documentaryProofOrCertifiedCopiesAttached

def Rule34AInterimPaymentOrderPermitted (a : Rule34AInterimPaymentFacts) : Prop :=
  (a.defendantAdmittedLiabilityInWriting ∨
    a.plaintiffHasJudgmentForDamagesToBeDetermined) ∧
    a.courtConsidersInterimPaymentJust ∧
    a.amountIsReasonableProportionOfLikelyDamages ∧
    a.contributoryNegligenceSetoffAndCounterclaimConsidered ∧
    a.defendantInsuredOrHasMeans

def Rule34AConfidentialityAndWithdrawal (a : Rule34AInterimPaymentFacts) : Prop :=
  a.interimPaymentNotDisclosedBeforeQuantumDetermined ∧
    (a.actionDiscontinuedOrClaimWithdrawn → a.courtConsentToDiscontinueOrWithdraw)

def Rule34AFinalAdjustmentPermitted (a : Rule34AInterimPaymentFacts) : Prop :=
  a.courtOrdersRepaymentVariationDischargeOrContribution

theorem rule34a_application_requires_expiry_of_notice_to_defend_period
    (a : Rule34AInterimPaymentFacts)
    (h : Rule34AApplicationPermitted a) :
    a.noticeToDefendPeriodExpired := h.2.1

theorem rule34a_order_requires_liability_admission_or_judgment_and_means
    (a : Rule34AInterimPaymentFacts)
    (h : Rule34AInterimPaymentOrderPermitted a) :
    (a.defendantAdmittedLiabilityInWriting ∨
      a.plaintiffHasJudgmentForDamagesToBeDetermined) ∧
      a.defendantInsuredOrHasMeans := ⟨h.1, h.2.2.2.2⟩

theorem rule34a_withdrawal_requires_court_consent
    (a : Rule34AInterimPaymentFacts)
    (h : Rule34AConfidentialityAndWithdrawal a)
    (hw : a.actionDiscontinuedOrClaimWithdrawn) :
    a.courtConsentToDiscontinueOrWithdraw := h.2 hw



/-! ## Rule 36 — medical/property examination and expert evidence -/

structure Rule36MedicalExaminationNotice where
  bodilyInjuryOrCompensationClaim : Prop
  healthRelevantToDamages : Prop
  examinationNatureSpecified : Prop
  examinerIdentified : Prop
  placeDateAndTimeSpecified : Prop
  examinationAtLeastFifteenDaysAfterNotice : Prop
  rightToOwnMedicalAdviserStated : Prop
  reasonableAttendanceExpensesTendered : Prop
  immobilityTravelAndAttendantCostsIncludedIfApplicable : Prop
  actualLostRemunerationAddressedIfApplicable : Prop

def Rule36MedicalNoticeCompliant (n : Rule36MedicalExaminationNotice) : Prop :=
  n.bodilyInjuryOrCompensationClaim ∧ n.healthRelevantToDamages ∧
    n.examinationNatureSpecified ∧ n.examinerIdentified ∧
    n.placeDateAndTimeSpecified ∧ n.examinationAtLeastFifteenDaysAfterNotice ∧
    n.rightToOwnMedicalAdviserStated ∧ n.reasonableAttendanceExpensesTendered ∧
    n.immobilityTravelAndAttendantCostsIncludedIfApplicable ∧
    n.actualLostRemunerationAddressedIfApplicable

structure Rule36MedicalExaminationObjection where
  daysAfterNoticeServed : Nat
  objectionDelivered : Prop
  objectionNatureAndGroundsSpecified : Prop
  alternativePlaceDateOrTimeProvidedIfRelevant : Prop
  increasedExpensesParticularisedIfRelevant : Prop
  noObjectionDeliveredWithinFiveDays : Prop
  deemedAgreementToNoticeTerms : Prop
  applicantSeeksJudicialDetermination : Prop
  judgeDeterminesConditions : Prop

def Rule36ObjectionCompliant (o : Rule36MedicalExaminationObjection) : Prop :=
  o.objectionDelivered →
    (o.daysAfterNoticeServed ≤ 5 ∧
      o.objectionNatureAndGroundsSpecified ∧
      o.alternativePlaceDateOrTimeProvidedIfRelevant ∧
      o.increasedExpensesParticularisedIfRelevant)

def Rule36SilenceMeansAgreement (o : Rule36MedicalExaminationObjection) : Prop :=
  o.noObjectionDeliveredWithinFiveDays → o.deemedAgreementToNoticeTerms

def Rule36DisputeMayGoToJudge (o : Rule36MedicalExaminationObjection) : Prop :=
  o.applicantSeeksJudicialDetermination → o.judgeDeterminesConditions

structure Rule36MedicalReportDuty where
  examinationConducted : Prop
  reportWithinTwoMonthsOrJudgeDirectedPeriod : Prop
  partiesInformedWithinFiveDaysOfReceipt : Prop
  completeCopyFurnishedImmediatelyOnRequest : Prop
  examinationExpenseBorneByPartyCausingIt : Prop
  expenseFormsPartOfCosts : Prop
  medicalRecordsRequested : Prop
  medicalRecordsProvidedWithinTenDaysIfAble : Prop

def Rule36ReportCompliant (r : Rule36MedicalReportDuty) : Prop :=
  r.examinationConducted →
    (r.reportWithinTwoMonthsOrJudgeDirectedPeriod ∧
      r.partiesInformedWithinFiveDaysOfReceipt ∧
      r.examinationExpenseBorneByPartyCausingIt ∧
      r.expenseFormsPartOfCosts)

def Rule36MedicalRecordsCompliant (r : Rule36MedicalReportDuty) : Prop :=
  r.medicalRecordsRequested → r.medicalRecordsProvidedWithinTenDaysIfAble

structure Rule36ExpertNoticeAndSummary where
  plaintiffIntendsToCallExpert : Prop
  defendantIntendsToCallExpert : Prop
  plaintiffNoticeWithinThirtyDaysAfterClose : Prop
  defendantNoticeWithinSixtyDaysAfterClose : Prop
  plaintiffSummaryWithinNinetyDaysAfterClose : Prop
  defendantSummaryWithinOneHundredTwentyDaysAfterClose : Prop
  expertNoticeAndSummaryBeforeFirstCaseManagementConference : Prop
  summaryCompiledByExpert : Prop
  summaryInExpertsOwnWords : Prop
  summaryForAssistanceOfCourt : Prop
  summaryStatementOfTruth : Prop
  singleJointExpertConsidered : Prop
  jointMinuteWithinTwentyDaysAfterLastExpertReport : Prop

def Rule36ExpertDisclosureCompliant (e : Rule36ExpertNoticeAndSummary) : Prop :=
  (e.plaintiffIntendsToCallExpert →
    (e.plaintiffNoticeWithinThirtyDaysAfterClose ∧
      e.plaintiffSummaryWithinNinetyDaysAfterClose)) ∧
  (e.defendantIntendsToCallExpert →
    (e.defendantNoticeWithinSixtyDaysAfterClose ∧
      e.defendantSummaryWithinOneHundredTwentyDaysAfterClose)) ∧
  e.expertNoticeAndSummaryBeforeFirstCaseManagementConference ∧
  e.summaryCompiledByExpert ∧ e.summaryInExpertsOwnWords ∧
  e.summaryForAssistanceOfCourt ∧ e.summaryStatementOfTruth

def Rule36JointExpertMinuteCompliant (e : Rule36ExpertNoticeAndSummary) : Prop :=
  e.singleJointExpertConsidered →
    e.jointMinuteWithinTwentyDaysAfterLastExpertReport

structure Rule36PlanOrPhotographAdmissionSequence where
  intentionToTenderPlanDiagramModelOrPhotograph : Prop
  noticeWithinSixtyDaysAfterCloseOfPleadings : Prop
  inspectionOffered : Prop
  admissionRequiredWithinTenDays : Prop
  recipientFailedToAdmitWithinTenDays : Prop
  documentReceivableOnProductionWithoutFurtherProof : Prop

def Rule36PlanOrPhotographAdmissionEffect
    (p : Rule36PlanOrPhotographAdmissionSequence) : Prop :=
  p.recipientFailedToAdmitWithinTenDays →
    p.documentReceivableOnProductionWithoutFurtherProof

theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right
    (n : Rule36MedicalExaminationNotice)
    (h : Rule36MedicalNoticeCompliant n) :
    n.examinationAtLeastFifteenDaysAfterNotice ∧
      n.rightToOwnMedicalAdviserStated := ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1⟩

theorem rule36_expert_notice_deadlines_differ_by_party
    (e : Rule36ExpertNoticeAndSummary)
    (h : Rule36ExpertDisclosureCompliant e)
    (hp : e.plaintiffIntendsToCallExpert)
    (hd : e.defendantIntendsToCallExpert) :
    (e.plaintiffNoticeWithinThirtyDaysAfterClose ∧
      e.plaintiffSummaryWithinNinetyDaysAfterClose) ∧
    (e.defendantNoticeWithinSixtyDaysAfterClose ∧
      e.defendantSummaryWithinOneHundredTwentyDaysAfterClose) :=
  ⟨(h.1 hp), (h.2.1 hd)⟩

/-! ## Rule 37 — pre-trial conference and trial preparation -/

structure Rule37PreTrialSequence where
  trialDateNoticeReceived : Prop
  discoveryNotYetMade : Prop
  swornRule35CompliantDiscoveryWithinFifteenDays : Prop
  judicialCaseManagementApplies : Prop
  plaintiffConferenceNoticeWithinTenDays : Prop
  defendantConferenceNoticeWithinThirtyDaysAfterPlaintiffPeriod : Prop
  conferenceHeldAtLeastThirtyDaysBeforeTrial : Prop
  admissionsEnquiriesAndTrialPreparationListWithinTenDaysBeforeConference : Prop
  minutesPreparedAndSignedByAllParties : Prop
  minutesRecordRequiredMatters : Prop
  minutesFiledAtLeastTwentyFiveDaysBeforeTrial : Prop
  judgeCallsConferenceOrDirectsAttendance : Prop
  judgeConferenceMinutesFiledWithinFiveDays : Prop
  partyFailedToAttendOrPromoteEffectiveDisposal : Prop
  courtConsidersSpecialCostsOrder : Prop
  advocateFeeClaimedForConferenceMoreThanTenDaysBeforeHearing : Prop
  advocateFeeAllowedPartyAndParty : Prop
  judgeOrdersDeviationFromTimeLimits : Prop
  preTrialDirectionAmendedBeforeTrial : Prop

def Rule37DiscoveryAfterTrialNoticeCompliant (p : Rule37PreTrialSequence) : Prop :=
  p.trialDateNoticeReceived ∧ p.discoveryNotYetMade →
    p.swornRule35CompliantDiscoveryWithinFifteenDays

def Rule37ConferenceNoticeCompliant (p : Rule37PreTrialSequence) : Prop :=
  ¬ p.judicialCaseManagementApplies →
    (p.plaintiffConferenceNoticeWithinTenDays ∨
      p.defendantConferenceNoticeWithinThirtyDaysAfterPlaintiffPeriod)

def Rule37ConferencePreparationCompliant (p : Rule37PreTrialSequence) : Prop :=
  p.conferenceHeldAtLeastThirtyDaysBeforeTrial ∧
    p.admissionsEnquiriesAndTrialPreparationListWithinTenDaysBeforeConference ∧
    p.minutesPreparedAndSignedByAllParties ∧
    p.minutesRecordRequiredMatters ∧
    p.minutesFiledAtLeastTwentyFiveDaysBeforeTrial

def Rule37JudicialConferenceCompliant (p : Rule37PreTrialSequence) : Prop :=
  p.judgeCallsConferenceOrDirectsAttendance →
    p.judgeConferenceMinutesFiledWithinFiveDays

def Rule37CostsAndDeviationPowers (p : Rule37PreTrialSequence) : Prop :=
  (p.partyFailedToAttendOrPromoteEffectiveDisposal →
    p.courtConsidersSpecialCostsOrder) ∧
  (p.advocateFeeClaimedForConferenceMoreThanTenDaysBeforeHearing →
    ¬ p.advocateFeeAllowedPartyAndParty)

theorem rule37_discovery_due_within_fifteen_days_after_trial_notice
    (p : Rule37PreTrialSequence)
    (h : Rule37DiscoveryAfterTrialNoticeCompliant p)
    (hnotice : p.trialDateNoticeReceived)
    (hnotdone : p.discoveryNotYetMade) :
    p.swornRule35CompliantDiscoveryWithinFifteenDays :=
  h ⟨hnotice, hnotdone⟩

theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial
    (p : Rule37PreTrialSequence)
    (h : Rule37ConferencePreparationCompliant p) :
    p.minutesFiledAtLeastTwentyFiveDaysBeforeTrial := h.2.2.2.2



/-! ## Rule 38 — subpoenas, affidavits, commissions and audiovisual evidence -/

structure Rule38WitnessSubpoena where
  witnessRequiredAtTrial : Prop
  issuedFromRegistrarOffice : Prop
  numberOfWitnessesNamed : Nat
  substantiallyInForm16 : Prop
  sheriffServesUnderRule4 : Prop
  documentOrThingSpecifiedForProduction : Prop
  productionRequiredAtTrial : Prop
  documentSubpoenaSubstantiallyInForm16A : Prop
  documentLodgedWithRegistrarWithinTenDays : Prop
  privilegeClaimed : Prop
  registrarMustNotAllowInspectionOrCopying : Prop
  registrarMustNotAllowInspectionCopyingOrPhotographing : Prop
  registrarSetsInspectionAndCopyConditions : Prop
  otherPartiesNotifiedWithinFiveDaysOfLodgement : Prop
  thingWhereaboutsProvidedWithinTenDays : Prop
  thingMadeAvailableForInspection : Prop
  thingInspectionConditionsSetByRegistrar : Prop
  partiesNotifiedWithinFiveDaysOfWhereaboutsNotice : Prop
  documentInspectionAndCopyingCompleted : Prop
  thingInspectionCopyingOrPhotographingCompleted : Prop
  producedDocumentOrThingReturnedAfterInspection : Prop

def Rule38WitnessSubpoenaCompliant (s : Rule38WitnessSubpoena) : Prop :=
  s.witnessRequiredAtTrial ∧ s.issuedFromRegistrarOffice ∧
    1 ≤ s.numberOfWitnessesNamed ∧ s.numberOfWitnessesNamed ≤ 4 ∧
    s.substantiallyInForm16 ∧ s.sheriffServesUnderRule4

def Rule38DocumentProductionCompliant (s : Rule38WitnessSubpoena) : Prop :=
  s.documentOrThingSpecifiedForProduction ∧ s.productionRequiredAtTrial ∧
    s.documentSubpoenaSubstantiallyInForm16A ∧
    (s.privilegeClaimed →
      s.registrarMustNotAllowInspectionOrCopying) ∧
    (s.privilegeClaimed ∨
      (s.documentLodgedWithRegistrarWithinTenDays ∧
        s.registrarSetsInspectionAndCopyConditions ∧
        s.otherPartiesNotifiedWithinFiveDaysOfLodgement)) ∧
    (s.documentInspectionAndCopyingCompleted →
      s.producedDocumentOrThingReturnedAfterInspection)

def Rule38ThingProductionCompliant (s : Rule38WitnessSubpoena) : Prop :=
  s.documentOrThingSpecifiedForProduction ∧ s.productionRequiredAtTrial ∧
    s.documentSubpoenaSubstantiallyInForm16A ∧
    (s.privilegeClaimed →
      s.registrarMustNotAllowInspectionCopyingOrPhotographing) ∧
    (s.privilegeClaimed ∨
      (s.thingWhereaboutsProvidedWithinTenDays ∧
        s.thingMadeAvailableForInspection ∧
        s.thingInspectionConditionsSetByRegistrar ∧
        s.partiesNotifiedWithinFiveDaysOfWhereaboutsNotice)) ∧
    (s.thingInspectionCopyingOrPhotographingCompleted →
      s.producedDocumentOrThingReturnedAfterInspection)

structure Rule38AffidavitEvidence where
  evidenceOrdinarilyOral : Prop
  sufficientReasonForAffidavit : Prop
  courtOrdersAffidavitEvidence : Prop
  anotherPartyReasonablyRequiresCrossExamination : Prop
  witnessCanBeProduced : Prop

def Rule38AffidavitEvidencePermitted (e : Rule38AffidavitEvidence) : Prop :=
  e.sufficientReasonForAffidavit ∧ e.courtOrdersAffidavitEvidence ∧
    ¬ (e.anotherPartyReasonablyRequiresCrossExamination ∧ e.witnessCanBeProduced)

structure Rule38CommissionEvidence where
  applicationOnNotice : Prop
  courtFindsConvenientOrNecessaryForJustice : Prop
  courtOrdersCommission : Prop
  commissionerExaminesWitnessOrally : Prop
  partiesMayCrossExamineAndReExamine : Prop
  commissionerRecordsObjectionsButDoesNotRuleAdmissibility : Prop
  evidenceRecordedAsInCourt : Prop
  narrativeFormUsed : Prop
  recordCertifiedByCommissionerAndTranscriber : Prop
  certificateSignedByCommissioner : Prop
  certificateStatesRecordOfEvidenceGivenBeforeCommissioner : Prop
  recordReturnedToRegistrarWithCertificate : Prop

def Rule38CommissionOrderPermitted (c : Rule38CommissionEvidence) : Prop :=
  c.applicationOnNotice ∧ c.courtFindsConvenientOrNecessaryForJustice ∧
    c.courtOrdersCommission

def Rule38CommissionRecordCompliant (c : Rule38CommissionEvidence) : Prop :=
  c.evidenceRecordedAsInCourt ∧
    c.commissionerRecordsObjectionsButDoesNotRuleAdmissibility ∧
    (c.narrativeFormUsed ∨ c.recordCertifiedByCommissionerAndTranscriber) ∧
    c.certificateSignedByCommissioner ∧
    c.certificateStatesRecordOfEvidenceGivenBeforeCommissioner ∧
    c.recordReturnedToRegistrarWithCertificate

structure Rule38AudiovisualEvidence where
  applicationOnNotice : Prop
  convenientOrInInterestsOfJustice : Prop
  draftOrderAttached : Prop
  witnessIdentitySpecified : Prop
  witnessPremisesAddressSpecified : Prop
  receivingCourtPremisesAddressSpecified : Prop
  realTimeAudioAndVisualCommunication : Prop
  courtGivesRecordingAndTakingDirections : Prop

def Rule38AudiovisualOrderCompliant (a : Rule38AudiovisualEvidence) : Prop :=
  a.applicationOnNotice ∧ a.convenientOrInInterestsOfJustice ∧
    a.draftOrderAttached ∧ a.witnessIdentitySpecified ∧
    a.witnessPremisesAddressSpecified ∧ a.receivingCourtPremisesAddressSpecified ∧
    a.realTimeAudioAndVisualCommunication ∧ a.courtGivesRecordingAndTakingDirections

theorem rule38_subpoena_may_name_no_more_than_four_witnesses
    (s : Rule38WitnessSubpoena)
    (h : Rule38WitnessSubpoenaCompliant s) :
    s.numberOfWitnessesNamed ≤ 4 := by
  rcases h with ⟨_, _, _, hmax, _, _⟩
  exact hmax

theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination
    (e : Rule38AffidavitEvidence)
    (hcross : e.anotherPartyReasonablyRequiresCrossExamination)
    (hproduce : e.witnessCanBeProduced) :
    ¬ Rule38AffidavitEvidencePermitted e := by
  intro hpermitted
  exact hpermitted.2.2 (And.intro hcross hproduce)

/-! ## Rule 40 — legal assistance to indigent litigants -/

structure Rule40IndigentApplication where
  naturalPerson : Prop
  doesNotQualifyForLegalAid : Prop
  seeksToBringOrDefendOrContinueProceedings : Prop
  continuationApplication : Prop
  changedCircumstancesExplained : Prop
  noticeToOppositeParty : Prop
  oppositePartyObjects : Prop
  formalCourtApplicationOnNotice : Prop
  fullMeansAffidavitFiled : Prop
  propertyExcludingHouseholdClothesToolsBelowR640000 : Prop
  cannotProvideR640000FromEarningsWithinReasonableTime : Prop
  attorneyInquiresIntoMeansAndMerits : Prop
  attorneySatisfiedMayProperlyAssist : Prop
  registrarNominatesWillingAdvocate : Prop
  advocateAndAttorneyActGratuitously : Prop
  certificateOfProbabilisCausaFiled : Prop
  processAndDocumentsAcceptedWithoutOfficeFees : Prop
  pleadingsAndProcessHeadedIndigent : Prop
  registrarMaintainsPractitionerRosterAndRotation : Prop
  practitionerWithdrawsSettlesOrCompromises : Prop
  judgeLeaveForPractitionerToWithdrawSettleOrCompromise : Prop
  opponentMayApplyToDismissOrDebar : Prop

def Rule40ApplicationEligible (a : Rule40IndigentApplication) : Prop :=
  a.naturalPerson ∧ a.doesNotQualifyForLegalAid ∧
    a.seeksToBringOrDefendOrContinueProceedings

def Rule40ContinuationApplicationCompliant (a : Rule40IndigentApplication) : Prop :=
  a.continuationApplication →
    (a.changedCircumstancesExplained ∧ a.noticeToOppositeParty ∧
      (a.oppositePartyObjects → a.formalCourtApplicationOnNotice))

def Rule40FinancialQualificationCompliant (a : Rule40IndigentApplication) : Prop :=
  a.fullMeansAffidavitFiled ∧
    a.propertyExcludingHouseholdClothesToolsBelowR640000 ∧
    a.cannotProvideR640000FromEarningsWithinReasonableTime

def Rule40PractitionerAppointmentCompliant (a : Rule40IndigentApplication) : Prop :=
  a.attorneyInquiresIntoMeansAndMerits ∧ a.attorneySatisfiedMayProperlyAssist ∧
    a.registrarNominatesWillingAdvocate ∧ a.advocateAndAttorneyActGratuitously ∧
    a.certificateOfProbabilisCausaFiled

def Rule40FreeProcessAndControl (a : Rule40IndigentApplication) : Prop :=
  a.processAndDocumentsAcceptedWithoutOfficeFees ∧
    a.pleadingsAndProcessHeadedIndigent ∧
    a.registrarMaintainsPractitionerRosterAndRotation ∧
    (a.practitionerWithdrawsSettlesOrCompromises →
      a.judgeLeaveForPractitionerToWithdrawSettleOrCompromise)

theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid
    (a : Rule40IndigentApplication)
    (h : Rule40ApplicationEligible a) :
    a.naturalPerson ∧ a.doesNotQualifyForLegalAid := ⟨h.1, h.2.1⟩

theorem rule40_continuation_requires_changed_circumstances_and_notice
    (a : Rule40IndigentApplication)
    (h : Rule40ContinuationApplicationCompliant a)
    (hc : a.continuationApplication) :
    a.changedCircumstancesExplained ∧ a.noticeToOppositeParty := by
  exact ⟨(h hc).1, (h hc).2.1⟩



/-! ## Rule 41 — withdrawal, abandonment, settlement and discontinuance -/

structure Rule41WithdrawalFacts where
  proceedingsInstitutedByApplicant : Prop
  matterSetDown : Prop
  consentOfAllParties : Prop
  leaveOfCourt : Prop
  noticeOfWithdrawalDelivered : Prop
  consentToPayCostsInNotice : Prop
  consentToPayCostsHasEffectOfCourtOrder : Prop
  otherPartyRequestsTaxation : Prop
  costsTaxedOnRequest : Prop
  otherPartyMayApplyForCostsOnNotice : Prop

def Rule41WithdrawalPermitted (w : Rule41WithdrawalFacts) : Prop :=
  w.proceedingsInstitutedByApplicant ∧
    w.noticeOfWithdrawalDelivered ∧
    (¬ w.matterSetDown ∨ w.consentOfAllParties ∨ w.leaveOfCourt)

def Rule41WithdrawalCostsEffect (w : Rule41WithdrawalFacts) : Prop :=
  (w.consentToPayCostsInNotice →
    (w.consentToPayCostsHasEffectOfCourtOrder ∧
      (w.otherPartyRequestsTaxation → w.costsTaxedOnRequest))) ∧
  (¬ w.consentToPayCostsInNotice →
    w.otherPartyMayApplyForCostsOnNotice)

structure Rule41AbandonmentFacts where
  decisionOrJudgmentInPartyFavour : Prop
  abandonmentWholeOrPart : Prop
  noticeOfAbandonmentDelivered : Prop
  decisionOrJudgmentHasEffectSubjectToAbandonment : Prop
  costsRulesApplyMutatisMutandis : Prop
  abandonmentConsentToPayCostsInNotice : Prop
  abandonmentConsentToPayCostsHasEffectOfCourtOrder : Prop
  otherPartyRequestsTaxation : Prop
  abandonmentCostsTaxedOnRequest : Prop
  otherPartyMayApplyForCostsOnNotice : Prop

def Rule41AbandonmentCompliant (a : Rule41AbandonmentFacts) : Prop :=
  a.decisionOrJudgmentInPartyFavour ∧
    a.abandonmentWholeOrPart ∧ a.noticeOfAbandonmentDelivered ∧
    a.decisionOrJudgmentHasEffectSubjectToAbandonment ∧
    a.costsRulesApplyMutatisMutandis ∧
    (a.abandonmentConsentToPayCostsInNotice →
      (a.abandonmentConsentToPayCostsHasEffectOfCourtOrder ∧
        (a.otherPartyRequestsTaxation → a.abandonmentCostsTaxedOnRequest))) ∧
    (¬ a.abandonmentConsentToPayCostsInNotice →
      a.otherPartyMayApplyForCostsOnNotice)

structure Rule41SettlementPerformance where
  settlementOrAgreementToPostponeOrWithdrawReached : Prop
  plaintiffOrApplicantAttorneyInformsRegistrarImmediately : Prop
  proceedingsWithdrawn : Prop
  settlementReached : Prop
  settlementReducedToWritingAndSigned : Prop
  settlementNotCarriedOut : Prop
  partyAppliesForJudgmentInTermsOfSettlement : Prop
  atLeastFiveDaysNoticeToAllInterestedParties : Prop
  courtMayGrantJudgmentInTermsOfSettlement : Prop

def Rule41SettlementNotificationDuty (s : Rule41SettlementPerformance) : Prop :=
  s.settlementOrAgreementToPostponeOrWithdrawReached →
    s.plaintiffOrApplicantAttorneyInformsRegistrarImmediately

def Rule41SettlementJudgmentApplication (s : Rule41SettlementPerformance) : Prop :=
  s.partyAppliesForJudgmentInTermsOfSettlement →
    (s.settlementReached ∧ ¬ s.proceedingsWithdrawn ∧
      s.settlementReducedToWritingAndSigned ∧ s.settlementNotCarriedOut ∧
      s.atLeastFiveDaysNoticeToAllInterestedParties ∧
      s.courtMayGrantJudgmentInTermsOfSettlement)

theorem rule41_post_setdown_withdrawal_requires_consent_or_leave
    (w : Rule41WithdrawalFacts)
    (h : Rule41WithdrawalPermitted w)
    (hsetdown : w.matterSetDown) :
    w.consentOfAllParties ∨ w.leaveOfCourt := by
  rcases h with ⟨_, _, hgate⟩
  rcases hgate with hbefore | hconsent | hleave
  · exact False.elim (hbefore hsetdown)
  · exact Or.inl hconsent
  · exact Or.inr hleave

theorem rule41_settlement_or_postponement_must_be_reported_to_registrar
    (s : Rule41SettlementPerformance)
    (h : Rule41SettlementNotificationDuty s)
    (hreached : s.settlementOrAgreementToPostponeOrWithdrawReached) :
    s.plaintiffOrApplicantAttorneyInformsRegistrarImmediately := h hreached



/-! ## Rules 42–44 — rescission/variation, matrimonial interim relief and divorce service -/

structure Rule42RescissionVariation where
  partyAffectedApplies : Prop
  courtActsMeroMotu : Prop
  applicationNoticeToAllAffectedInterests : Prop
  orderErroneouslySoughtOrGrantedInAbsence : Prop
  affectedPartyAbsentWhenOrderSoughtOrGranted : Prop
  orderAmbiguousOrPatentErrorOrOmission : Prop
  variationLimitedToAmbiguityErrorOrOmission : Prop
  orderResultOfCommonMistake : Prop
  courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder : Prop

def Rule42GroundForRelief (r : Rule42RescissionVariation) : Prop :=
  (r.orderErroneouslySoughtOrGrantedInAbsence ∧
      r.affectedPartyAbsentWhenOrderSoughtOrGranted) ∨
    (r.orderAmbiguousOrPatentErrorOrOmission ∧
      r.variationLimitedToAmbiguityErrorOrOmission) ∨
    r.orderResultOfCommonMistake

/-- Rule 42(2) governs an application by an affected party; Rule 42(3)
applies to every order, including one initiated mero motu. -/
def Rule42ApplicationAndNoticeCompliant (r : Rule42RescissionVariation) : Prop :=
  (r.partyAffectedApplies ∨ r.courtActsMeroMotu) ∧
    (r.partyAffectedApplies → r.applicationNoticeToAllAffectedInterests) ∧
    Rule42GroundForRelief r ∧
    r.courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder

theorem rule42_ambiguous_order_variation_limited_to_error
    (r : Rule42RescissionVariation)
    (h : r.orderAmbiguousOrPatentErrorOrOmission ∧
      r.variationLimitedToAmbiguityErrorOrOmission) :
    r.variationLimitedToAmbiguityErrorOrOmission := h.2

theorem rule42_party_application_requires_notice_to_affected_interests
    (r : Rule42RescissionVariation)
    (h : Rule42ApplicationAndNoticeCompliant r)
    (happ : r.partyAffectedApplies) :
    r.applicationNoticeToAllAffectedInterests := h.2.1 happ

theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order
    (r : Rule42RescissionVariation)
    (h : Rule42ApplicationAndNoticeCompliant r) :
    r.courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := h.2.2.2

theorem rule42_mero_motu_route_does_not_require_party_application_notice
    (r : Rule42RescissionVariation)
    (hnot : ¬ r.partyAffectedApplies)
    (hmero : r.courtActsMeroMotu)
    (hground : Rule42GroundForRelief r)
    (hcourt : r.courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder) :
    Rule42ApplicationAndNoticeCompliant r := by
  exact ⟨Or.inr hmero, (fun happ => False.elim (hnot happ)), hground, hcourt⟩

/-! ## Rule 42(1)–(3) ground and notice boundary regressions -/

example : Rule42GroundForRelief
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       orderErroneouslySoughtOrGrantedInAbsence := True
       affectedPartyAbsentWhenOrderSoughtOrGranted := True
       orderAmbiguousOrPatentErrorOrOmission := False
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42GroundForRelief]

example : ¬ Rule42GroundForRelief
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       orderErroneouslySoughtOrGrantedInAbsence := True
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := False
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42GroundForRelief]

example : Rule42GroundForRelief
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       orderErroneouslySoughtOrGrantedInAbsence := False
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := True
       variationLimitedToAmbiguityErrorOrOmission := True
       orderResultOfCommonMistake := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42GroundForRelief]

example : ¬ Rule42GroundForRelief
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       orderErroneouslySoughtOrGrantedInAbsence := False
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := True
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42GroundForRelief]

example : Rule42GroundForRelief
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       orderErroneouslySoughtOrGrantedInAbsence := False
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := False
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := True
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42GroundForRelief]

example : ¬ Rule42ApplicationAndNoticeCompliant
    ({ partyAffectedApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := False
       orderErroneouslySoughtOrGrantedInAbsence := False
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := False
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := True
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42RescissionVariation) := by
  simp [Rule42ApplicationAndNoticeCompliant, Rule42GroundForRelief]

example : ¬ Rule42ApplicationAndNoticeCompliant
    ({ partyAffectedApplies := False
       courtActsMeroMotu := True
       applicationNoticeToAllAffectedInterests := False
       orderErroneouslySoughtOrGrantedInAbsence := False
       affectedPartyAbsentWhenOrderSoughtOrGranted := False
       orderAmbiguousOrPatentErrorOrOmission := False
       variationLimitedToAmbiguityErrorOrOmission := False
       orderResultOfCommonMistake := True
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := False } : Rule42RescissionVariation) := by
  simp [Rule42ApplicationAndNoticeCompliant, Rule42GroundForRelief]

structure Rule43MatrimonialInterimRelief where
  spouseApplicant : Prop
  maintenancePendenteLiteClaimed : Prop
  contributionToMatrimonialCostsClaimed : Prop
  interimCareOfChildClaimed : Prop
  interimContactWithChildClaimed : Prop
  swornDeclarationStatesReliefAndGrounds : Prop
  Form17NoticeDelivered : Prop
  applicationAndNoticeSigned : Prop
  applicantAddressWithin25Km : Prop
  applicantEmailAddressAvailable : Prop
  applicantEmailAddressProvided : Prop
  serviceAcceptedAtEitherApplicantAddress : Prop
  respondentRepresentedByAttorney : Prop
  sheriffServesApplication : Prop
  attorneyOfRecordServedInsteadOfSheriff : Prop
  respondentReplyWithinTenDays : Prop
  respondentReplySwornAndInNatureOfPlea : Prop
  respondentReplySigned : Prop
  respondentAddressWithin15Km : Prop
  respondentAutomaticallyBarredOnDefault : Prop
  registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod : Prop
  hearingIsSummary : Prop
  applicantGivenTenDaysHearingNotice : Prop
  respondentInDefault : Prop
  respondentGivenTenDaysHearingNotice : Prop
  courtMayHearEvidenceAsConsidersNecessary : Prop
  courtMayDismissApplicationOrMakeOrderAsDeemsFit : Prop
  materialChangeInCircumstancesOfEitherPartyOrChild : Prop
  contributionTowardsCostsProvesInadequate : Prop
  courtMayVaryDecisionOnSameProcedure : Prop
  variationUsesSameProcedure : Prop

def Rule43ReliefWithinScope (a : Rule43MatrimonialInterimRelief) : Prop :=
  a.spouseApplicant ∧
    (a.maintenancePendenteLiteClaimed ∨
      a.contributionToMatrimonialCostsClaimed ∨
      a.interimCareOfChildClaimed ∨ a.interimContactWithChildClaimed)

def Rule43ApplicationCompliant (a : Rule43MatrimonialInterimRelief) : Prop :=
  Rule43ReliefWithinScope a ∧
    a.swornDeclarationStatesReliefAndGrounds ∧ a.Form17NoticeDelivered ∧
    a.applicationAndNoticeSigned ∧ a.applicantAddressWithin25Km ∧
    (a.applicantEmailAddressAvailable → a.applicantEmailAddressProvided) ∧
    a.serviceAcceptedAtEitherApplicantAddress ∧
    (a.sheriffServesApplication ∨
      (a.respondentRepresentedByAttorney ∧
        a.attorneyOfRecordServedInsteadOfSheriff))

def Rule43RespondentReplyCompliant (a : Rule43MatrimonialInterimRelief) : Prop :=
  a.respondentReplyWithinTenDays ∧ a.respondentReplySwornAndInNatureOfPlea ∧
    a.respondentReplySigned ∧ a.respondentAddressWithin15Km

def Rule43DefaultBar (a : Rule43MatrimonialInterimRelief) : Prop :=
  ¬ a.respondentReplyWithinTenDays → a.respondentAutomaticallyBarredOnDefault

def Rule43HearingCompliant (a : Rule43MatrimonialInterimRelief) : Prop :=
  a.registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod ∧
    a.hearingIsSummary ∧
    a.applicantGivenTenDaysHearingNotice ∧
    (a.respondentInDefault ∨ a.respondentGivenTenDaysHearingNotice)

/-- Rule 43(5) and (6) confer judicial powers; they do not compel the court
to hear evidence, grant relief, or vary an earlier decision in every case. -/
def Rule43CourtDiscretionAvailable (a : Rule43MatrimonialInterimRelief) : Prop :=
  a.courtMayHearEvidenceAsConsidersNecessary ∧
    a.courtMayDismissApplicationOrMakeOrderAsDeemsFit ∧
    ((a.materialChangeInCircumstancesOfEitherPartyOrChild ∨ a.contributionTowardsCostsProvesInadequate) →
      (a.courtMayVaryDecisionOnSameProcedure ∧ a.variationUsesSameProcedure))

def Rule43VariationPermitted (a : Rule43MatrimonialInterimRelief) : Prop :=
  (a.materialChangeInCircumstancesOfEitherPartyOrChild ∨
    a.contributionTowardsCostsProvesInadequate) ∧
    a.courtMayVaryDecisionOnSameProcedure ∧
    a.variationUsesSameProcedure

theorem rule43_respondent_reply_due_within_ten_days
    (a : Rule43MatrimonialInterimRelief)
    (h : Rule43RespondentReplyCompliant a) :
    a.respondentReplyWithinTenDays := h.1

theorem rule43_material_change_allows_variation
    (a : Rule43MatrimonialInterimRelief)
    (h : Rule43CourtDiscretionAvailable a)
    (hchange : a.materialChangeInCircumstancesOfEitherPartyOrChild ∨
      a.contributionTowardsCostsProvesInadequate) :
    Rule43VariationPermitted a := by
  exact ⟨hchange, (h.2.2 hchange).1, (h.2.2 hchange).2⟩

theorem rule43_6_variation_requires_material_change_or_inadequate_contribution
    (a : Rule43MatrimonialInterimRelief)
    (hno : ¬ (a.materialChangeInCircumstancesOfEitherPartyOrChild ∨
      a.contributionTowardsCostsProvesInadequate)) :
    ¬ Rule43VariationPermitted a := by
  intro h
  exact hno h.1

/-! ## Rule 43(5) — purpose constraint on discretionary orders -/

structure Rule43DispositiveOrder where
  applicationDismissed : Prop
  otherOrderMade : Prop
  otherOrderEnsuresJustAndExpeditiousDecision : Prop

def Rule43DispositiveOrderCompliant (o : Rule43DispositiveOrder) : Prop :=
  o.otherOrderMade → o.otherOrderEnsuresJustAndExpeditiousDecision

example : Rule43DispositiveOrderCompliant
    ({ applicationDismissed := True
       otherOrderMade := False
       otherOrderEnsuresJustAndExpeditiousDecision := False } : Rule43DispositiveOrder) := by
  simp [Rule43DispositiveOrderCompliant]

example : Rule43DispositiveOrderCompliant
    ({ applicationDismissed := False
       otherOrderMade := True
       otherOrderEnsuresJustAndExpeditiousDecision := True } : Rule43DispositiveOrder) := by
  simp [Rule43DispositiveOrderCompliant]

example : ¬ Rule43DispositiveOrderCompliant
    ({ applicationDismissed := False
       otherOrderMade := True
       otherOrderEnsuresJustAndExpeditiousDecision := False } : Rule43DispositiveOrder) := by
  simp [Rule43DispositiveOrderCompliant]


structure Rule44DivorceServiceAndContinuation where
  divorceOrNullityProcess : Prop
  personalServiceEffected : Prop
  courtAuthorisesOtherThanPersonalService : Prop
  undefendedDivorceOrNullityClaim : Prop
  proceedingsPostponed : Prop
  evidenceAlreadyGiven : Prop

def Rule44ServiceCompliant (d : Rule44DivorceServiceAndContinuation) : Prop :=
  d.divorceOrNullityProcess →
    (d.personalServiceEffected ∨ d.courtAuthorisesOtherThanPersonalService)

/-- Rule 44(2) eligibility is confined to an undefended divorce or nullity
    claim that has been postponed. Evidence already having been given is not
    a disqualification: the text expressly permits continuation notwithstanding it. -/
def Rule44ContinuationEligible (d : Rule44DivorceServiceAndContinuation) : Prop :=
  d.undefendedDivorceOrNullityClaim ∧ d.proceedingsPostponed

/-- The Rule 44(2) consequence is permission for continuation before another
    court, not a command that continuation must in fact occur. The permission
    predicate is exactly the undefended-and-postponed eligibility gateway. -/
def Rule44PostponedUndefendedProceedingMayContinue
    (d : Rule44DivorceServiceAndContinuation) : Prop :=
  Rule44ContinuationEligible d

theorem rule44_continuation_requires_undefended_postponed_claim
    (d : Rule44DivorceServiceAndContinuation)
    (h : Rule44ContinuationEligible d) :
    d.undefendedDivorceOrNullityClaim ∧ d.proceedingsPostponed := h

theorem rule44_continuation_ineligible_if_defended_or_not_postponed
    (d : Rule44DivorceServiceAndContinuation)
    (h : ¬ d.undefendedDivorceOrNullityClaim ∨ ¬ d.proceedingsPostponed) :
    ¬ Rule44ContinuationEligible d := by
  intro eligible
  rcases h with hdefended | hnotPostponed
  · exact hdefended eligible.1
  · exact hnotPostponed eligible.2

theorem rule44_evidence_already_given_does_not_bar_continuation
    (d : Rule44DivorceServiceAndContinuation)
    (h : Rule44ContinuationEligible d)
    (_hgiven : d.evidenceAlreadyGiven) :
    Rule44PostponedUndefendedProceedingMayContinue d := h

theorem rule44_divorce_process_requires_personal_service_or_leave
    (d : Rule44DivorceServiceAndContinuation)
    (h : Rule44ServiceCompliant d)
    (hprocess : d.divorceOrNullityProcess) :
    d.personalServiceEffected ∨ d.courtAuthorisesOtherThanPersonalService :=
  h hprocess




/-! ## Rule 43(2)–(6) service, hearing notice and variation regressions -/

namespace SouthAfricanUniformRules

example : Rule43ApplicationCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43ApplicationCompliant, Rule43ReliefWithinScope]

example : Rule43ApplicationCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := False
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := True
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := True
       applicantEmailAddressProvided := True
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := True
       sheriffServesApplication := False
       attorneyOfRecordServedInsteadOfSheriff := True
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43ApplicationCompliant, Rule43ReliefWithinScope]

example : ¬ Rule43ApplicationCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := False
       attorneyOfRecordServedInsteadOfSheriff := True
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43ApplicationCompliant, Rule43ReliefWithinScope]

example : Rule43HearingCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := False
       respondentReplySwornAndInNatureOfPlea := False
       respondentReplySigned := False
       respondentAddressWithin15Km := False
       respondentAutomaticallyBarredOnDefault := True
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := True
       respondentGivenTenDaysHearingNotice := False
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43HearingCompliant]

example : ¬ Rule43HearingCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := False
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43HearingCompliant]

example : Rule43VariationPermitted
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := True
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := True
       variationUsesSameProcedure := True } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43VariationPermitted]

example : ¬ Rule43VariationPermitted
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := True
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := True
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43VariationPermitted]

end SouthAfricanUniformRules


/-! ## Rule 44(1)–(2) personal service and postponed undefended continuation regressions -/

namespace SouthAfricanUniformRules

example : Rule44ServiceCompliant
    ({ divorceOrNullityProcess := True
       personalServiceEffected := True
       courtAuthorisesOtherThanPersonalService := False
       undefendedDivorceOrNullityClaim := True
       proceedingsPostponed := True
       evidenceAlreadyGiven := True } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44ServiceCompliant]

example : Rule44ServiceCompliant
    ({ divorceOrNullityProcess := True
       personalServiceEffected := False
       courtAuthorisesOtherThanPersonalService := True
       undefendedDivorceOrNullityClaim := False
       proceedingsPostponed := False
       evidenceAlreadyGiven := False } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44ServiceCompliant]

example : ¬ Rule44ServiceCompliant
    ({ divorceOrNullityProcess := True
       personalServiceEffected := False
       courtAuthorisesOtherThanPersonalService := False
       undefendedDivorceOrNullityClaim := True
       proceedingsPostponed := True
       evidenceAlreadyGiven := False } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44ServiceCompliant]

example : Rule44PostponedUndefendedProceedingMayContinue
    ({ divorceOrNullityProcess := True
       personalServiceEffected := True
       courtAuthorisesOtherThanPersonalService := False
       undefendedDivorceOrNullityClaim := True
       proceedingsPostponed := True
       evidenceAlreadyGiven := True } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44PostponedUndefendedProceedingMayContinue,
    Rule44ContinuationEligible]

example : ¬ Rule44PostponedUndefendedProceedingMayContinue
    ({ divorceOrNullityProcess := True
       personalServiceEffected := True
       courtAuthorisesOtherThanPersonalService := False
       undefendedDivorceOrNullityClaim := False
       proceedingsPostponed := True
       evidenceAlreadyGiven := True } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44PostponedUndefendedProceedingMayContinue,
    Rule44ContinuationEligible]

example : ¬ Rule44PostponedUndefendedProceedingMayContinue
    ({ divorceOrNullityProcess := True
       personalServiceEffected := True
       courtAuthorisesOtherThanPersonalService := False
       undefendedDivorceOrNullityClaim := True
       proceedingsPostponed := False
       evidenceAlreadyGiven := False } : Rule44DivorceServiceAndContinuation) := by
  simp [Rule44PostponedUndefendedProceedingMayContinue,
    Rule44ContinuationEligible]

end SouthAfricanUniformRules



/-! ## Rule 46 — execution against immovable property -/

structure Rule46ImmovableExecution where
  returnOfMovableProcessShowsInsufficientMovables : Prop
  propertyDeclaredSpeciallyExecutableByCourt : Prop
  registrarGrantedJudgmentUnderRule31Subrule5 : Prop
  writIssued : Prop
  writHasFullPropertyDescriptionDistrictAndPhysicalAddress : Prop
  writHasTitleDeedNumber : Prop
  writHasErfOrSectionalTitleUnitNumber : Prop
  propertyHasExclusiveUseArea : Prop
  writHasExclusiveUseAreaIdentifier : Prop
  sheriffOfPropertyDistrictAttaches : Prop
  writSubstantiallyInForm20 : Prop
  noticeSubstantiallyInForm20A : Prop
  noticeServedOnOwnerAndRegistrar : Prop
  ownerNoticeServedAccordingToRule4 : Prop
  registrarNoticeServedAccordingToRule4 : Prop
  registrarNoticeByRegisteredPrepaidLetterAndPosted : Prop
  propertyOccupiedByPersonOtherThanOwner : Prop
  occupierOtherThanOwnerServed : Prop
  occupierNoticeServedAccordingToRule4 : Prop
  noticeDrawsAttentionToRule46Subrule8a3 : Prop
  saleSubjectToRule46AAndAnyCourtOrder : Prop
  propertySubjectToPreferentClaim : Prop
  preferentCreditorsNotified : Prop
  propertyRated : Prop
  localAuthorityNotifiedIfRated : Prop
  propertySectionalTitle : Prop
  bodyCorporateNotifiedIfSectionalTitle : Prop
  noticeCallsForReservePriceOrWrittenNoReserveAgreement : Prop
  reasonableReservePriceStipulatedWithinTenDays : Prop
  writtenAgreementToSaleWithoutReserveWithinTenDays : Prop
  proofOfStipulationOrAgreementProvidedToSheriff : Prop
  sheriffSatisfiedNotificationImpossible : Prop
  sheriffSatisfiedNotifiedPreferentCreditorFailedToStipulateOrAgree : Prop
  saleAtLeastFortyFiveDaysAfterAttachmentNotice : Prop
  specialLeaveOfMagistrateForEarlierSale : Prop
  allOtherSheriffsInformedForthwithOfSaleDayAndPlace : Prop
  electronicPlatformAuctionUsed : Prop
  electronicAuctionSimultaneousWithPhysicalAuction : Prop
  electronicAuctionMayRunSimultaneouslyWithPhysicalAuction : Prop
  auctionCompliesWithConsumerProtectionAct : Prop
  saleNoticeContainsDescriptionImprovementsDistrictAddressTimePlaceAndInspection : Prop
  executionCreditorSuppliesCopiesOfSaleNoticeAsSheriffRequires : Prop
  saleNoticePublishedInGazetteAndLocalNewspaperFiveToFifteenDaysBeforeSale : Prop
  executionCreditorProvidesPhotocopiesOfPublishedNoticesToSheriff : Prop
  saleNoticeSentToKnownMortgageesAndOtherExecutionCreditorsTenDaysBeforeSale : Prop
  saleNoticeSentToAllOtherSheriffsTenDaysBeforeSale : Prop
  saleNoticeAffixedAtMagistrateOrIssuingCourtAndSalePlaceTenDaysBeforeSale : Prop
  conditionsOfSalePreparedThirtyFiveDaysBeforeSale : Prop
  conditionsOfSaleSubstantiallyForm21AndSubmittedToSheriff : Prop
  courtOrderedAdditionalConditionsExist : Prop
  courtOrderedConditionsIncludedInSaleConditions : Prop
  interestedPartyMayAmendConditionsTwentyFiveDaysBeforeSale : Prop
  sheriffSettlesConditionsTwentyDaysBeforeSale : Prop
  saleAndConditionsComplyWithApplicableAuctionLawIncludingConsumerProtectionAct : Prop
  executionCreditorSuppliesThreeCopiesOfConditionsToSheriff : Prop
  conditionsAvailableForInspectionFifteenDaysBeforeSale : Prop
  sheriffFurnishesConditionsCopyToOtherSheriffsForthwith : Prop
  conditionsServedOnDebtorFifteenDaysBeforeSale : Prop
  interestedPartyAppliesForConditionsModification : Prop
  modificationApplicationMadeNotLessThanTenDaysBeforeSale : Prop
  modificationRouteSubjectToRule46AAndAnyCourtOrder : Prop
  modificationApplicationOnTwentyFourHoursNoticeToKnownAffectedParties : Prop
  magistrateHasPowerToModifyConditionsAndOrderCosts : Prop
  sheriffTransfersToPurchaserAgainstPaymentAndPerformance : Prop
  sheriffMayDoActsNecessaryToRegisterTransfer : Prop
  publicAuctionConducted : Prop
  propertySoldToHighestBidder : Prop
  purchaseMoneyHeldInSheriffTrustUntilTransfer : Prop
  distributionPlanWithinTenDaysAfterTransfer : Prop
  planOpenForInspectionFifteenDays : Prop
  objectionNotifiedBeforeInspectionPeriodExpires : Prop
  objectionReviewWithinTenDaysAfterInspectionPeriod : Prop
  sheriffPaysOutOnlyAfterPlanFinalAndTransferCertificate : Prop

def Rule46WritMayIssue (e : Rule46ImmovableExecution) : Prop :=
  e.returnOfMovableProcessShowsInsufficientMovables ∨
    e.propertyDeclaredSpeciallyExecutableByCourt ∨
    e.registrarGrantedJudgmentUnderRule31Subrule5

def Rule46WritContentCompliant (e : Rule46ImmovableExecution) : Prop :=
  e.writHasFullPropertyDescriptionDistrictAndPhysicalAddress ∧
    e.writHasTitleDeedNumber ∧ e.writHasErfOrSectionalTitleUnitNumber ∧
    (¬ e.propertyHasExclusiveUseArea ∨ e.writHasExclusiveUseAreaIdentifier)

def Rule46AttachmentCompliant (e : Rule46ImmovableExecution) : Prop :=
  e.sheriffOfPropertyDistrictAttaches ∧ e.writSubstantiallyInForm20 ∧
    e.noticeSubstantiallyInForm20A ∧
    e.noticeServedOnOwnerAndRegistrar ∧
    e.ownerNoticeServedAccordingToRule4 ∧
    (e.registrarNoticeServedAccordingToRule4 ∨
      e.registrarNoticeByRegisteredPrepaidLetterAndPosted) ∧
    (e.propertyOccupiedByPersonOtherThanOwner →
      (e.occupierOtherThanOwnerServed ∧ e.occupierNoticeServedAccordingToRule4)) ∧
    e.noticeDrawsAttentionToRule46Subrule8a3

def Rule46PreferentSaleGate (e : Rule46ImmovableExecution) : Prop :=
  e.saleSubjectToRule46AAndAnyCourtOrder ∧
    (e.propertySubjectToPreferentClaim →
      ((e.preferentCreditorsNotified ∧
        (¬ e.propertyRated ∨ e.localAuthorityNotifiedIfRated) ∧
        (¬ e.propertySectionalTitle ∨ e.bodyCorporateNotifiedIfSectionalTitle) ∧
        e.noticeCallsForReservePriceOrWrittenNoReserveAgreement ∧
        (e.reasonableReservePriceStipulatedWithinTenDays ∨
          e.writtenAgreementToSaleWithoutReserveWithinTenDays) ∧
        e.proofOfStipulationOrAgreementProvidedToSheriff) ∨
        e.sheriffSatisfiedNotificationImpossible ∨
        (e.preferentCreditorsNotified ∧
          (¬ e.propertyRated ∨ e.localAuthorityNotifiedIfRated) ∧
          (¬ e.propertySectionalTitle ∨ e.bodyCorporateNotifiedIfSectionalTitle) ∧
          e.noticeCallsForReservePriceOrWrittenNoReserveAgreement ∧
          e.sheriffSatisfiedNotifiedPreferentCreditorFailedToStipulateOrAgree)))

def Rule46SaleNoticeAndTimingCompliant (e : Rule46ImmovableExecution) : Prop :=
  (e.saleAtLeastFortyFiveDaysAfterAttachmentNotice ∨
    e.specialLeaveOfMagistrateForEarlierSale) ∧
    e.allOtherSheriffsInformedForthwithOfSaleDayAndPlace ∧
    (e.electronicPlatformAuctionUsed →
      e.electronicAuctionSimultaneousWithPhysicalAuction) ∧
    e.auctionCompliesWithConsumerProtectionAct ∧
    e.saleNoticeContainsDescriptionImprovementsDistrictAddressTimePlaceAndInspection ∧
    e.executionCreditorSuppliesCopiesOfSaleNoticeAsSheriffRequires ∧
    e.saleNoticePublishedInGazetteAndLocalNewspaperFiveToFifteenDaysBeforeSale ∧
    e.executionCreditorProvidesPhotocopiesOfPublishedNoticesToSheriff ∧
    e.saleNoticeSentToKnownMortgageesAndOtherExecutionCreditorsTenDaysBeforeSale ∧
    e.saleNoticeSentToAllOtherSheriffsTenDaysBeforeSale ∧
    e.saleNoticeAffixedAtMagistrateOrIssuingCourtAndSalePlaceTenDaysBeforeSale ∧
    e.publicAuctionConducted ∧ e.propertySoldToHighestBidder ∧
    Rule46PreferentSaleGate e

theorem rule46_sale_before_forty_five_days_requires_magistrate_leave
    (e : Rule46ImmovableExecution)
    (h : Rule46SaleNoticeAndTimingCompliant e)
    (hbefore : ¬ e.saleAtLeastFortyFiveDaysAfterAttachmentNotice) :
    e.specialLeaveOfMagistrateForEarlierSale :=
  h.1.resolve_left hbefore

theorem rule46_execution_auction_requires_consumer_protection_compliance
    (e : Rule46ImmovableExecution)
    (h : Rule46SaleNoticeAndTimingCompliant e) :
    e.auctionCompliesWithConsumerProtectionAct := by
  rcases h with ⟨_, _, _, hCPA, _, _, _, _, _, _, _, _, _, _⟩
  exact hCPA

def Rule46ConditionsOfSaleCompliant (e : Rule46ImmovableExecution) : Prop :=
  e.conditionsOfSalePreparedThirtyFiveDaysBeforeSale ∧
    e.conditionsOfSaleSubstantiallyForm21AndSubmittedToSheriff ∧
    (e.courtOrderedAdditionalConditionsExist →
      e.courtOrderedConditionsIncludedInSaleConditions) ∧
    e.interestedPartyMayAmendConditionsTwentyFiveDaysBeforeSale ∧
    e.sheriffSettlesConditionsTwentyDaysBeforeSale ∧
    e.saleAndConditionsComplyWithApplicableAuctionLawIncludingConsumerProtectionAct ∧
    e.executionCreditorSuppliesThreeCopiesOfConditionsToSheriff ∧
    e.conditionsAvailableForInspectionFifteenDaysBeforeSale ∧
    e.sheriffFurnishesConditionsCopyToOtherSheriffsForthwith ∧
    e.conditionsServedOnDebtorFifteenDaysBeforeSale

def Rule46ConditionsModificationRouteCompliant
    (e : Rule46ImmovableExecution) : Prop :=
  e.interestedPartyAppliesForConditionsModification →
    (e.modificationApplicationMadeNotLessThanTenDaysBeforeSale ∧
      e.modificationRouteSubjectToRule46AAndAnyCourtOrder ∧
      e.modificationApplicationOnTwentyFourHoursNoticeToKnownAffectedParties ∧
      e.magistrateHasPowerToModifyConditionsAndOrderCosts)

def Rule46DistributionCompliant (e : Rule46ImmovableExecution) : Prop :=
  e.purchaseMoneyHeldInSheriffTrustUntilTransfer ∧
    e.sheriffTransfersToPurchaserAgainstPaymentAndPerformance ∧
    e.sheriffMayDoActsNecessaryToRegisterTransfer ∧
    e.distributionPlanWithinTenDaysAfterTransfer ∧
    e.planOpenForInspectionFifteenDays ∧
    (e.objectionNotifiedBeforeInspectionPeriodExpires →
      e.objectionReviewWithinTenDaysAfterInspectionPeriod) ∧
    e.sheriffPaysOutOnlyAfterPlanFinalAndTransferCertificate

theorem rule46_writ_requires_movable_return_or_special_executability
    (e : Rule46ImmovableExecution)
    (h : Rule46WritMayIssue e) :
    e.returnOfMovableProcessShowsInsufficientMovables ∨
      e.propertyDeclaredSpeciallyExecutableByCourt ∨
      e.registrarGrantedJudgmentUnderRule31Subrule5 := h

theorem rule46_conditions_of_sale_have_staged_deadlines
    (e : Rule46ImmovableExecution)
    (h : Rule46ConditionsOfSaleCompliant e) :
    e.conditionsOfSalePreparedThirtyFiveDaysBeforeSale ∧
      e.sheriffSettlesConditionsTwentyDaysBeforeSale ∧
      e.conditionsServedOnDebtorFifteenDaysBeforeSale := by
  rcases h with ⟨h35, _hForm21, _hCourt, _hFurther, h20, _hCPA, _hCopies,
    _hInspection, _hSheriffs, h15⟩
  exact ⟨h35, h20, h15⟩


/-! ## Rule 46 — sheriff's execution powers, purchaser default and distribution review -/

structure Rule46SheriffSaleAdministration where
  propertyOrStructureLocked : Prop
  reasonableAttemptsToGainAccessFailed : Prop
  sheriffUsesLocksmith : Prop
  saleConductedOutsidePropertyDistrict : Prop
  saleConductedBySheriffOtherThanFirstAttachingSheriff : Prop
  goodCauseAuthorisesDifferentVenueOrSheriff : Prop
  writtenCreditorInstructionsToProceedReceived : Prop
  registeredBondsAndEncumbrancesRecorded : Prop
  mortgageeNamesAndAddressesRecorded : Prop
  executionCreditorNotifiedOfEncumbrances : Prop
  sheriffRequiresTitleDocumentsByNotice : Prop
  titleDocumentsDeliveredForthwith : Prop
  executionCreditorAppointsConveyancer : Prop
  appointedConveyancerFailsToProceedTimelyOrSatisfactorily : Prop
  sheriffAppointsReplacementConveyancer : Prop
  sheriffOrAgentPurchasesImmovablePropertyAtSale : Prop

def Rule46SheriffSaleAdministrationCompliant
    (s : Rule46SheriffSaleAdministration) : Prop :=
  (s.sheriffUsesLocksmith →
    (s.propertyOrStructureLocked ∧ s.reasonableAttemptsToGainAccessFailed)) ∧
  ((s.saleConductedOutsidePropertyDistrict ∨
      s.saleConductedBySheriffOtherThanFirstAttachingSheriff) →
    s.goodCauseAuthorisesDifferentVenueOrSheriff) ∧
  (s.writtenCreditorInstructionsToProceedReceived →
    (s.registeredBondsAndEncumbrancesRecorded ∧
      s.mortgageeNamesAndAddressesRecorded ∧
      s.executionCreditorNotifiedOfEncumbrances)) ∧
  (s.sheriffRequiresTitleDocumentsByNotice → s.titleDocumentsDeliveredForthwith) ∧
  (s.sheriffAppointsReplacementConveyancer →
    (s.executionCreditorAppointsConveyancer ∧
      s.appointedConveyancerFailsToProceedTimelyOrSatisfactorily)) ∧
  ¬ s.sheriffOrAgentPurchasesImmovablePropertyAtSale

structure Rule46PurchaserDefaultAndEviction where
  purchaserFailsToPerformConditions : Prop
  sheriffGivesPurchaserDueNotice : Prop
  sheriffReportsDefaultToJudge : Prop
  reportSubstantiallyForm21A : Prop
  judgeCancelsSaleSummarily : Prop
  sheriffNotifiesJudgmentDebtorOfCancellation : Prop
  aggrievedPreferentOrExecutionCreditorAppliesForLoss : Prop
  purchaserNotifiedReportWillBePlacedBeforeJudge : Prop
  sheriffSubmitsWrittenLossReportToJudge : Prop
  judgeAwardsLossAgainstPurchaser : Prop
  purchaserOrDerivativeOccupierInPossession : Prop
  affectedPersonsGivenNoticeOfEvictionApplication : Prop
  sheriffAppliesToJudgeForEviction : Prop

def Rule46PurchaserDefaultCompliant (p : Rule46PurchaserDefaultAndEviction) : Prop :=
  (p.purchaserFailsToPerformConditions →
    (p.sheriffGivesPurchaserDueNotice ∧ p.sheriffReportsDefaultToJudge ∧
      p.reportSubstantiallyForm21A)) ∧
  (p.judgeCancelsSaleSummarily →
    (p.purchaserFailsToPerformConditions ∧
      p.sheriffNotifiesJudgmentDebtorOfCancellation)) ∧
  (p.judgeAwardsLossAgainstPurchaser →
    (p.aggrievedPreferentOrExecutionCreditorAppliesForLoss ∧
      p.sheriffSubmitsWrittenLossReportToJudge ∧
      p.purchaserNotifiedReportWillBePlacedBeforeJudge)) ∧
  (p.sheriffAppliesToJudgeForEviction →
    (p.purchaserOrDerivativeOccupierInPossession ∧
      p.affectedPersonsGivenNoticeOfEvictionApplication))

structure Rule46DistributionReview where
  creditorCertifiesPostWritPaymentsBeforeDistributionPlan : Prop
  sheriffPreparesPlanWithinTenDaysAfterTransferRegistration : Prop
  planForwardedToRegistrarAndOtherSheriffs : Prop
  partiesAndDebtorNotifiedOfFifteenDayInspection : Prop
  allWritPartiesSignifyWrittenAgreementToPlan : Prop
  planLiesForInspectionFifteenDays : Prop
  executionCostsAndChargesDeductedFirst : Prop
  preferentCreditorsPaidInLegalOrder : Prop
  otherWritCreditorsRankUnderInsolvencyActSections96And98ATo103 : Prop
  objectionNotifiedBeforeInspectionExpires : Prop
  objectionBroughtToJudgeWithinTenDaysAfterInspection : Prop
  tenDaysNoticeToSheriffAndInterestedParties : Prop
  judgeConfirmsOrAmendsPlanAndMayOrderCosts : Prop
  noObjectionOrAllConcurOrPlanConfirmed : Prop
  conveyancerCertifiesTransfer : Prop
  sheriffPaysOutAccordingToFinalPlan : Prop

def Rule46DistributionReviewCompliant (d : Rule46DistributionReview) : Prop :=
  d.creditorCertifiesPostWritPaymentsBeforeDistributionPlan ∧
    d.sheriffPreparesPlanWithinTenDaysAfterTransferRegistration ∧
    d.planForwardedToRegistrarAndOtherSheriffs ∧
    d.partiesAndDebtorNotifiedOfFifteenDayInspection ∧
    (¬ d.allWritPartiesSignifyWrittenAgreementToPlan →
      d.planLiesForInspectionFifteenDays) ∧
    d.executionCostsAndChargesDeductedFirst ∧
    d.preferentCreditorsPaidInLegalOrder ∧
    d.otherWritCreditorsRankUnderInsolvencyActSections96And98ATo103 ∧
    (d.objectionNotifiedBeforeInspectionExpires →
      (d.objectionBroughtToJudgeWithinTenDaysAfterInspection ∧
        d.tenDaysNoticeToSheriffAndInterestedParties ∧
        d.judgeConfirmsOrAmendsPlanAndMayOrderCosts)) ∧
    (d.noObjectionOrAllConcurOrPlanConfirmed ∧
      d.conveyancerCertifiesTransfer → d.sheriffPaysOutAccordingToFinalPlan)

theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts
    (s : Rule46SheriffSaleAdministration)
    (h : Rule46SheriffSaleAdministrationCompliant s)
    (hlocksmith : s.sheriffUsesLocksmith) :
    s.propertyOrStructureLocked ∧ s.reasonableAttemptsToGainAccessFailed :=
  h.1 hlocksmith

theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate
    (d : Rule46DistributionReview)
    (h : Rule46DistributionReviewCompliant d)
    (hfinal : d.noObjectionOrAllConcurOrPlanConfirmed)
    (htransfer : d.conveyancerCertifiesTransfer) :
    d.sheriffPaysOutAccordingToFinalPlan :=
  by
    rcases h with ⟨_, _, _, _, _, _, _, _, _, hpayout⟩
    exact hpayout ⟨hfinal, htransfer⟩


/-! ## Rule 46(14)(b)(ii) written concurrence and inspection-period alternative regressions -/

namespace SouthAfricanUniformRules

example : Rule46DistributionReviewCompliant
    ({ creditorCertifiesPostWritPaymentsBeforeDistributionPlan := True
       sheriffPreparesPlanWithinTenDaysAfterTransferRegistration := True
       planForwardedToRegistrarAndOtherSheriffs := True
       partiesAndDebtorNotifiedOfFifteenDayInspection := True
       allWritPartiesSignifyWrittenAgreementToPlan := True
       planLiesForInspectionFifteenDays := False
       executionCostsAndChargesDeductedFirst := True
       preferentCreditorsPaidInLegalOrder := True
       otherWritCreditorsRankUnderInsolvencyActSections96And98ATo103 := True
       objectionNotifiedBeforeInspectionExpires := False
       objectionBroughtToJudgeWithinTenDaysAfterInspection := False
       tenDaysNoticeToSheriffAndInterestedParties := False
       judgeConfirmsOrAmendsPlanAndMayOrderCosts := False
       noObjectionOrAllConcurOrPlanConfirmed := True
       conveyancerCertifiesTransfer := True
       sheriffPaysOutAccordingToFinalPlan := True } : Rule46DistributionReview) := by
  simp [Rule46DistributionReviewCompliant]

example : ¬ Rule46DistributionReviewCompliant
    ({ creditorCertifiesPostWritPaymentsBeforeDistributionPlan := True
       sheriffPreparesPlanWithinTenDaysAfterTransferRegistration := True
       planForwardedToRegistrarAndOtherSheriffs := True
       partiesAndDebtorNotifiedOfFifteenDayInspection := True
       allWritPartiesSignifyWrittenAgreementToPlan := False
       planLiesForInspectionFifteenDays := False
       executionCostsAndChargesDeductedFirst := True
       preferentCreditorsPaidInLegalOrder := True
       otherWritCreditorsRankUnderInsolvencyActSections96And98ATo103 := True
       objectionNotifiedBeforeInspectionExpires := False
       objectionBroughtToJudgeWithinTenDaysAfterInspection := False
       tenDaysNoticeToSheriffAndInterestedParties := False
       judgeConfirmsOrAmendsPlanAndMayOrderCosts := False
       noObjectionOrAllConcurOrPlanConfirmed := True
       conveyancerCertifiesTransfer := True
       sheriffPaysOutAccordingToFinalPlan := True } : Rule46DistributionReview) := by
  simp [Rule46DistributionReviewCompliant]

end SouthAfricanUniformRules

/-! ## Rule 46A — judicial oversight of residential execution -/

structure Rule46AResidentialExecution where
  residentialImmovableProperty : Prop
  courtDeterminesWhetherPrimaryResidence : Prop
  propertyIsPrimaryResidence : Prop
  courtConsidersAlternativeMeansOfSatisfyingDebt : Prop
  allRelevantFactorsConsidered : Prop
  executionAgainstPrimaryResidenceWarranted : Prop
  courtOrdersExecutionAgainstProperty : Prop
  registrarWritIssuedOnlyAfterCourtOrder : Prop
  applicationSubstantiallyInForm2A : Prop
  noticeToJudgmentDebtorAndAllAffectedParties : Prop
  affidavitSetsOutReasonsAndGrounds : Prop
  sheriffPersonallyServesJudgmentDebtor : Prop
  courtAuthorisesAlternativeService : Prop
  hearingDateStated : Prop
  respondentsInformedToAppearOnHearingDate : Prop
  respondentsGivenTenDaysToFileAffidavit : Prop
  applicantAddressWithin25Km : Prop
  applicantPostalOrFacsimileAddressAvailable : Prop
  applicantPostalOrFacsimileAddressWhereAvailable : Prop
  applicantEmailAvailable : Prop
  applicantEmailProvidedIfAvailable : Prop
  respondentAddressWithin25Km : Prop
  respondentEmailAvailable : Prop
  respondentEmailProvidedIfAvailable : Prop
  respondentPostalOrFacsimileAddressAvailable : Prop
  respondentPostalOrFacsimileAddressWhereAvailable : Prop
  respondentElectsToOppose : Prop
  respondentElectsToOpposeAndMakeSubmissions : Prop
  respondentElectsToMakeSubmissionsWithoutOpposition : Prop
  respondentAdmitsOrDeniesFoundingAllegations : Prop
  respondentStatesOppositionReasonsAndGrounds : Prop
  respondentOppositionOrSubmissionsInAffidavit : Prop
  registrarPlacesMatterOnRollForStatedHearingDate : Prop
  hearingAtLeastFiveDaysAfterReplyPeriodExpires : Prop
  marketValuationApplicable : Prop
  supportingMarketAndMunicipalValuationsFiled : Prop
  municipalValuationApplicable : Prop
  otherRelevantFactorsApplicable : Prop
  otherRelevantFactorDocumentsFiled : Prop
  courtCallsForOtherNecessaryDocuments : Prop
  otherNecessaryDocumentsFiled : Prop
  mortgageAmountsApplicable : Prop
  ratesAmountsApplicable : Prop
  leviesAmountsApplicable : Prop
  mortgageRatesAndLeviesAmountsFiled : Prop
  courtConsidersReservePrice : Prop
  reservePriceNotAchieved : Prop
  sheriffReportsToCourtWithinFiveDaysOfAuction : Prop
  courtReconsidersHowExecutionProceeds : Prop
  courtMayOrderHighestBidSale : Prop
  courtMayPostponeApplicationOnTerms : Prop
  courtMayRefuseApplicationIfNoMerit : Prop
  courtMayMakeCostsOrderIncludingPunitiveForDelay : Prop
  courtMayMakeOtherAppropriateOrder : Prop
  courtMayOrderConditionsOfSale : Prop
  courtMayOrderMunicipalityToFurnishRates : Prop
  courtMayOrderBodyCorporateToFurnishLevies : Prop
  goodCauseForCondonation : Prop
  courtCondonesMissingRule46ADocument : Prop
  courtCondonesLateRespondentAffidavit : Prop
  courtMayCondoneMissingRule46ADocument : Prop
  courtMayCondoneLateRespondentAffidavit : Prop
  noOtherSatisfactoryMeansOfSatisfyingDebt : Prop
  courtMaySetReservePrice : Prop
  marketValueConsideredForReservePrice : Prop
  ratesAndLeviesConsideredForReservePrice : Prop
  registeredMortgageAmountsConsideredForReservePrice : Prop
  equityBetweenReserveAndMarketValueConsidered : Prop
  judgmentDebtReductionConsidered : Prop
  occupationAndOccupantsCircumstancesConsidered : Prop
  likelihoodReserveNotAchievedAndNoSaleConsidered : Prop
  prejudiceIfReserveNotAchievedConsidered : Prop
  otherProtectiveFactorsConsidered : Prop
  sheriffReportContainsAuctionDateTimeAndPlace : Prop
  sheriffReportContainsParticipantNamesIdentityNumbersAndContacts : Prop
  sheriffReportContainsHighestBidOrOffer : Prop
  sheriffReportContainsOtherRelevantFactors : Prop
  courtMustOrderHowExecutionProceedsAfterReconsideration : Prop

def Rule46AApplicationCompliant (e : Rule46AResidentialExecution) : Prop :=
  e.residentialImmovableProperty ∧
    e.applicationSubstantiallyInForm2A ∧
    e.noticeToJudgmentDebtorAndAllAffectedParties ∧
    e.affidavitSetsOutReasonsAndGrounds ∧
    (e.sheriffPersonallyServesJudgmentDebtor ∨
      e.courtAuthorisesAlternativeService)

def Rule46APrimaryResidenceOrderPermitted (e : Rule46AResidentialExecution) : Prop :=
  e.residentialImmovableProperty ∧
    e.courtDeterminesWhetherPrimaryResidence ∧
    e.courtConsidersAlternativeMeansOfSatisfyingDebt ∧
    (e.propertyIsPrimaryResidence →
      (e.noOtherSatisfactoryMeansOfSatisfyingDebt ∧
        e.allRelevantFactorsConsidered ∧ e.executionAgainstPrimaryResidenceWarranted)) ∧
    e.courtOrdersExecutionAgainstProperty ∧
    e.registrarWritIssuedOnlyAfterCourtOrder

def Rule46ARespondentAndHearingCompliant (e : Rule46AResidentialExecution) : Prop :=
  e.hearingDateStated ∧ e.respondentsInformedToAppearOnHearingDate ∧
    e.applicantAddressWithin25Km ∧
    (e.applicantEmailAvailable → e.applicantEmailProvidedIfAvailable) ∧
    (e.applicantPostalOrFacsimileAddressAvailable →
      e.applicantPostalOrFacsimileAddressWhereAvailable) ∧
    e.hearingAtLeastFiveDaysAfterReplyPeriodExpires ∧
    e.registrarPlacesMatterOnRollForStatedHearingDate

def Rule46ARespondentResponseCompliant (e : Rule46AResidentialExecution) : Prop :=
  ¬ (e.respondentElectsToOppose ∧ e.respondentElectsToOpposeAndMakeSubmissions) ∧
    ¬ (e.respondentElectsToOppose ∧ e.respondentElectsToMakeSubmissionsWithoutOpposition) ∧
    ¬ (e.respondentElectsToOpposeAndMakeSubmissions ∧
      e.respondentElectsToMakeSubmissionsWithoutOpposition) ∧
    ((e.respondentElectsToOppose ∨ e.respondentElectsToOpposeAndMakeSubmissions) →
    (e.respondentAdmitsOrDeniesFoundingAllegations ∧
      e.respondentStatesOppositionReasonsAndGrounds ∧
      e.respondentOppositionOrSubmissionsInAffidavit)) ∧
    ((e.respondentElectsToOppose ∨ e.respondentElectsToOpposeAndMakeSubmissions ∨
      e.respondentElectsToMakeSubmissionsWithoutOpposition) →
      (e.respondentsGivenTenDaysToFileAffidavit ∧
        e.respondentAddressWithin25Km ∧
        (e.respondentEmailAvailable → e.respondentEmailProvidedIfAvailable) ∧
        (e.respondentPostalOrFacsimileAddressAvailable →
          e.respondentPostalOrFacsimileAddressWhereAvailable)))

def Rule46AEvidenceCompliant (e : Rule46AResidentialExecution) : Prop :=
  (e.marketValuationApplicable →
    e.supportingMarketAndMunicipalValuationsFiled) ∧
    (e.municipalValuationApplicable →
      e.supportingMarketAndMunicipalValuationsFiled) ∧
    ((e.mortgageAmountsApplicable ∨ e.ratesAmountsApplicable ∨
      e.leviesAmountsApplicable) →
        e.mortgageRatesAndLeviesAmountsFiled) ∧
    (e.otherRelevantFactorsApplicable → e.otherRelevantFactorDocumentsFiled) ∧
    (e.courtCallsForOtherNecessaryDocuments → e.otherNecessaryDocumentsFiled)

def Rule46AReservePriceAndAuctionReview (e : Rule46AResidentialExecution) : Prop :=
  e.courtConsidersReservePrice ∧ e.courtMaySetReservePrice ∧
    e.marketValueConsideredForReservePrice ∧
    e.ratesAndLeviesConsideredForReservePrice ∧
    e.registeredMortgageAmountsConsideredForReservePrice ∧
    e.equityBetweenReserveAndMarketValueConsidered ∧
    e.judgmentDebtReductionConsidered ∧
    e.occupationAndOccupantsCircumstancesConsidered ∧
    e.likelihoodReserveNotAchievedAndNoSaleConsidered ∧
    e.prejudiceIfReserveNotAchievedConsidered ∧
    e.otherProtectiveFactorsConsidered ∧
    (e.reservePriceNotAchieved →
      (e.sheriffReportsToCourtWithinFiveDaysOfAuction ∧
        e.sheriffReportContainsAuctionDateTimeAndPlace ∧
        e.sheriffReportContainsParticipantNamesIdentityNumbersAndContacts ∧
        e.sheriffReportContainsHighestBidOrOffer ∧
        e.sheriffReportContainsOtherRelevantFactors ∧
        e.courtReconsidersHowExecutionProceeds ∧
        e.courtMustOrderHowExecutionProceedsAfterReconsideration))

def Rule46ACondonationPermitted (e : Rule46AResidentialExecution) : Prop :=
  (e.courtCondonesMissingRule46ADocument →
    (e.goodCauseForCondonation ∧ e.courtMayCondoneMissingRule46ADocument)) ∧
  (e.courtCondonesLateRespondentAffidavit →
    (e.goodCauseForCondonation ∧ e.courtMayCondoneLateRespondentAffidavit))

def Rule46ACourtPowers (e : Rule46AResidentialExecution) : Prop :=
  e.courtMayOrderConditionsOfSale ∧
    e.courtMayOrderMunicipalityToFurnishRates ∧
    e.courtMayOrderBodyCorporateToFurnishLevies ∧
    e.courtMayCondoneMissingRule46ADocument ∧
    e.courtMayCondoneLateRespondentAffidavit ∧
    e.courtMayPostponeApplicationOnTerms ∧
    e.courtMayRefuseApplicationIfNoMerit ∧
    e.courtMayMakeCostsOrderIncludingPunitiveForDelay ∧
    e.courtMayMakeOtherAppropriateOrder ∧
    e.courtMayOrderHighestBidSale

theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives
    (e : Rule46AResidentialExecution)
    (h : Rule46APrimaryResidenceOrderPermitted e) :
    e.residentialImmovableProperty ∧
      e.courtDeterminesWhetherPrimaryResidence ∧
      e.courtConsidersAlternativeMeansOfSatisfyingDebt ∧
      e.courtOrdersExecutionAgainstProperty ∧
      e.registrarWritIssuedOnlyAfterCourtOrder :=
  by
    rcases h with ⟨hresidential, hdetermines, halt, _, horder, hwrit⟩
    exact ⟨hresidential, hdetermines, halt, horder, hwrit⟩

theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration
    (e : Rule46AResidentialExecution)
    (h : Rule46AReservePriceAndAuctionReview e)
    (hnotachieved : e.reservePriceNotAchieved) :
    e.sheriffReportsToCourtWithinFiveDaysOfAuction ∧
      e.sheriffReportContainsAuctionDateTimeAndPlace ∧
      e.sheriffReportContainsParticipantNamesIdentityNumbersAndContacts ∧
      e.sheriffReportContainsHighestBidOrOffer ∧
      e.sheriffReportContainsOtherRelevantFactors ∧
      e.courtReconsidersHowExecutionProceeds ∧
      e.courtMustOrderHowExecutionProceedsAfterReconsideration := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hunachieved⟩
  exact hunachieved hnotachieved



/-! ## Rules 47 and 48 — security for costs and taxation review -/

structure Rule47SecurityForCosts where
  partyEntitledAndDesiringToDemandSecurity : Prop
  proceedingsCommenced : Prop
  noticeDeliveredAsSoonAsPracticable : Prop
  groundsForSecurityStated : Prop
  amountDemandedStated : Prop
  onlyAmountContested : Prop
  registrarDeterminesAmount : Prop
  registrarDecisionOnAmountIsFinal : Prop
  liabilityToGiveSecurityContested : Prop
  securityNotFurnishedWithinTenDaysOfDemandOrDecision : Prop
  otherPartyMayApplyOnNoticeForSecurityAndStay : Prop
  courtMayOrderSecurityAndStayUntilCompliedWith : Prop
  securityNotGivenWithinReasonableTime : Prop
  courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder : Prop
  registrarDirectsFormAmountAndManner : Prop
  courtOtherwiseDirectsFormAmountOrManner : Prop
  partiesOtherwiseAgreeOnFormAmountOrManner : Prop
  applicationByPartyInWhoseFavourSecurityIsProvided : Prop
  interestedPartiesGivenNoticeOfIncreaseApplication : Prop
  registrarSatisfiedOriginalSecurityNoLongerSufficient : Prop
  registrarMayIncreaseSecurityAmount : Prop
  registrarDecisionOnIncreaseIsFinal : Prop

def Rule47DemandCompliant (s : Rule47SecurityForCosts) : Prop :=
  s.partyEntitledAndDesiringToDemandSecurity ∧ s.proceedingsCommenced ∧
    s.noticeDeliveredAsSoonAsPracticable ∧ s.groundsForSecurityStated ∧
    s.amountDemandedStated

/-- Rule 47(3) creates an option to apply on notice after liability is contested
    or the demanded/fixed security is not furnished within ten days. It does
    not make the application or a stay automatic. -/
def Rule47CourtApplicationAvailable (s : Rule47SecurityForCosts) : Prop :=
  (s.liabilityToGiveSecurityContested ∨
    s.securityNotFurnishedWithinTenDaysOfDemandOrDecision) →
    (s.otherPartyMayApplyOnNoticeForSecurityAndStay ∧
      s.courtMayOrderSecurityAndStayUntilCompliedWith)

/-- Rule 47(4) gives the court a discretionary default-remedy power only after
    security has not been given within a reasonable time. -/
def Rule47CourtDefaultRemedyAvailable (s : Rule47SecurityForCosts) : Prop :=
  s.securityNotGivenWithinReasonableTime →
    s.courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder

def Rule47SecurityFormCompliant (s : Rule47SecurityForCosts) : Prop :=
  (s.courtOtherwiseDirectsFormAmountOrManner ∨
    s.partiesOtherwiseAgreeOnFormAmountOrManner) ∨
      s.registrarDirectsFormAmountAndManner

def Rule47RegistrarAmountDecisionFinal (s : Rule47SecurityForCosts) : Prop :=
  s.onlyAmountContested →
    (s.registrarDeterminesAmount ∧ s.registrarDecisionOnAmountIsFinal)

/-- Registrar may increase security only on the beneficiary party's
    application, notice to interested parties and satisfaction that the
    original amount is no longer sufficient. The decision is final. -/
def Rule47RegistrarIncreaseAvailable (s : Rule47SecurityForCosts) : Prop :=
  (s.applicationByPartyInWhoseFavourSecurityIsProvided ∧
    s.interestedPartiesGivenNoticeOfIncreaseApplication ∧
    s.registrarSatisfiedOriginalSecurityNoLongerSufficient) →
      (s.registrarMayIncreaseSecurityAmount ∧ s.registrarDecisionOnIncreaseIsFinal)

theorem rule47_security_demand_requires_grounds_and_amount
    (s : Rule47SecurityForCosts)
    (h : Rule47DemandCompliant s) :
    s.groundsForSecurityStated ∧ s.amountDemandedStated :=
  ⟨h.2.2.2.1, h.2.2.2.2⟩

theorem rule47_security_application_is_optional_not_an_automatic_stay
    (s : Rule47SecurityForCosts)
    (h : Rule47CourtApplicationAvailable s)
    (htrigger : s.liabilityToGiveSecurityContested ∨
      s.securityNotFurnishedWithinTenDaysOfDemandOrDecision) :
    s.otherPartyMayApplyOnNoticeForSecurityAndStay ∧
      s.courtMayOrderSecurityAndStayUntilCompliedWith :=
  h htrigger

theorem rule47_default_remedy_is_discretionary_after_reasonable_time
    (s : Rule47SecurityForCosts)
    (h : Rule47CourtDefaultRemedyAvailable s)
    (hdefault : s.securityNotGivenWithinReasonableTime) :
    s.courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder :=
  h hdefault

theorem rule47_registrar_increase_requires_application_notice_and_insufficiency
    (s : Rule47SecurityForCosts)
    (h : Rule47RegistrarIncreaseAvailable s)
    (happlication : s.applicationByPartyInWhoseFavourSecurityIsProvided)
    (hnotice : s.interestedPartiesGivenNoticeOfIncreaseApplication)
    (hinsufficient : s.registrarSatisfiedOriginalSecurityNoLongerSufficient) :
    s.registrarMayIncreaseSecurityAmount ∧ s.registrarDecisionOnIncreaseIsFinal :=
  h ⟨happlication, hnotice, hinsufficient⟩

structure Rule48TaxationReview where
  dissatisfiedWithTaxingMasterRuling : Prop
  itemObjectedToOrDisallowedMeroMotu : Prop
  noticeWithinFifteenDaysAfterAllocatur : Prop
  reviewNoticeDeliveredToTaxingMaster : Prop
  noticeIdentifiesEachItemOrPart : Prop
  noticeAllegesObjectionOrMeroMotuDisallowance : Prop
  noticeStatesGroundsReliedOnAtTaxationWithoutArgument : Prop
  intendsToChallengeFindingOfFact : Prop
  disputedFindingOfFactIdentified : Prop
  groundForChallengingFindingStatedWithoutArgument : Prop
  taxingMasterSuppliesCaseWithinTwentyDays : Prop
  statedCaseSuppliedToEachParty : Prop
  taxingMasterMadeFindingOfFact : Prop
  anyFindingOfFactSetOutInStatedCase : Prop
  aggregateAmountSoughtToBeReversedAtLeastR100 : Prop
  taxingMasterConsentsToSmallerAmount : Prop
  partiesElectToMakeWrittenSubmissionsOnStatedCase : Prop
  writtenSubmissionsAddressObjectedOrMeroMotuItems : Prop
  partiesSubmissionsWithinFifteenDaysOfCaseReceipt : Prop
  submissionsIncludeNewGroundsNotRaisedAtTaxation : Prop
  newGroundsRelateToObjectedOrMeroMotuItems : Prop
  taxingMasterReceivesWrittenSubmissions : Prop
  taxingMasterReportWithinTwentyDaysOfReceipt : Prop
  taxingMasterReportSuppliedToEachParty : Prop
  partiesElectToMakeFurtherWrittenSubmissionsOnReport : Prop
  furtherSubmissionsWithinTenDaysOfReportReceipt : Prop
  taxingMasterLaysCaseAndSubmissionsBeforeJudgeForthwith : Prop
  judgeMayDecideOnMeritsOfCaseAndSubmissions : Prop
  judgeMayRequireFurtherInformationFromTaxingMaster : Prop
  judgeMayHearPartiesOrLegalRepresentativesInChambers : Prop
  judgeMayReferCaseForDecisionToCourt : Prop
  judgeRequestsFurtherInformation : Prop
  furtherInformationSuppliedToJudge : Prop
  furtherInformationSuppliedToParties : Prop
  partiesElectToMakeSubmissionsOnFurtherInformation : Prop
  partiesSubmissionsOnFurtherInformationWithinTenDaysOfReceipt : Prop
  taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith : Prop
  judgeOrCourtMayMakeCostsOrderAsDeemsFit : Prop
  judgeOrCourtMayFixReviewCostsAsSum : Prop

def Rule48ReviewNoticeCompliant (r : Rule48TaxationReview) : Prop :=
  r.dissatisfiedWithTaxingMasterRuling ∧
    r.itemObjectedToOrDisallowedMeroMotu ∧
    r.noticeWithinFifteenDaysAfterAllocatur ∧
    r.reviewNoticeDeliveredToTaxingMaster ∧
    r.noticeIdentifiesEachItemOrPart ∧
    r.noticeAllegesObjectionOrMeroMotuDisallowance ∧
    r.noticeStatesGroundsReliedOnAtTaxationWithoutArgument ∧
    (r.intendsToChallengeFindingOfFact →
      (r.disputedFindingOfFactIdentified ∧
        r.groundForChallengingFindingStatedWithoutArgument))

def Rule48TaxingMasterCaseCompliant (r : Rule48TaxationReview) : Prop :=
  r.taxingMasterSuppliesCaseWithinTwentyDays ∧
    r.statedCaseSuppliedToEachParty ∧
    (r.taxingMasterMadeFindingOfFact →
      r.anyFindingOfFactSetOutInStatedCase) ∧
    (r.aggregateAmountSoughtToBeReversedAtLeastR100 ∨
      r.taxingMasterConsentsToSmallerAmount)

def Rule48SubmissionsSequenceCompliant (r : Rule48TaxationReview) : Prop :=
  (r.partiesElectToMakeWrittenSubmissionsOnStatedCase →
    (r.writtenSubmissionsAddressObjectedOrMeroMotuItems ∧
      r.partiesSubmissionsWithinFifteenDaysOfCaseReceipt ∧
      r.taxingMasterReceivesWrittenSubmissions ∧
      (r.submissionsIncludeNewGroundsNotRaisedAtTaxation →
        r.newGroundsRelateToObjectedOrMeroMotuItems))) ∧
    (r.taxingMasterReceivesWrittenSubmissions →
      (r.taxingMasterReportWithinTwentyDaysOfReceipt ∧
        r.taxingMasterReportSuppliedToEachParty)) ∧
    (r.partiesElectToMakeFurtherWrittenSubmissionsOnReport →
      (r.furtherSubmissionsWithinTenDaysOfReportReceipt ∧
        r.taxingMasterLaysCaseAndSubmissionsBeforeJudgeForthwith))

theorem rule48_optional_submission_route_does_not_force_a_report
    (r : Rule48TaxationReview)
    (hnoWritten : ¬ r.partiesElectToMakeWrittenSubmissionsOnStatedCase)
    (hnoReceipt : ¬ r.taxingMasterReceivesWrittenSubmissions)
    (hnoFurther : ¬ r.partiesElectToMakeFurtherWrittenSubmissionsOnReport) :
    Rule48SubmissionsSequenceCompliant r := by
  simp [Rule48SubmissionsSequenceCompliant, hnoWritten, hnoReceipt, hnoFurther]

def Rule48FurtherInformationCompliant (r : Rule48TaxationReview) : Prop :=
  r.judgeRequestsFurtherInformation →
    (r.judgeMayRequireFurtherInformationFromTaxingMaster ∧
      r.furtherInformationSuppliedToJudge ∧
      r.furtherInformationSuppliedToParties ∧
      (r.partiesElectToMakeSubmissionsOnFurtherInformation →
        r.partiesSubmissionsOnFurtherInformationWithinTenDaysOfReceipt) ∧
      r.taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith)

def Rule48JudicialPowersAvailable (r : Rule48TaxationReview) : Prop :=
  r.judgeMayDecideOnMeritsOfCaseAndSubmissions ∧
    r.judgeMayRequireFurtherInformationFromTaxingMaster ∧
    r.judgeMayHearPartiesOrLegalRepresentativesInChambers ∧
    r.judgeMayReferCaseForDecisionToCourt

def Rule48CostsDiscretionAvailable (r : Rule48TaxationReview) : Prop :=
  r.judgeOrCourtMayMakeCostsOrderAsDeemsFit ∧
    r.judgeOrCourtMayFixReviewCostsAsSum

theorem rule48_review_notice_due_within_fifteen_days
    (r : Rule48TaxationReview)
    (h : Rule48ReviewNoticeCompliant r) :
    r.noticeWithinFifteenDaysAfterAllocatur := h.2.2.1

theorem rule48_case_requires_r100_or_taxing_master_consent
    (r : Rule48TaxationReview)
    (h : Rule48TaxingMasterCaseCompliant r) :
    r.aggregateAmountSoughtToBeReversedAtLeastR100 ∨
      r.taxingMasterConsentsToSmallerAmount := h.2.2.2

theorem rule48_stated_case_records_any_finding_of_fact
    (r : Rule48TaxationReview)
    (h : Rule48TaxingMasterCaseCompliant r)
    (hfinding : r.taxingMasterMadeFindingOfFact) :
    r.anyFindingOfFactSetOutInStatedCase := h.2.2.1 hfinding

theorem rule48_new_submission_grounds_are_limited_to_reviewed_items
    (r : Rule48TaxationReview)
    (h : Rule48SubmissionsSequenceCompliant r)
    (helect : r.partiesElectToMakeWrittenSubmissionsOnStatedCase)
    (hnew : r.submissionsIncludeNewGroundsNotRaisedAtTaxation) :
    r.newGroundsRelateToObjectedOrMeroMotuItems := by
  rcases h with ⟨hwritten, _hreport, _hfurther⟩
  rcases hwritten helect with ⟨_hscope, _htime, _hreceived, hgrounds⟩
  exact hgrounds hnew

theorem rule48_further_information_is_circulated_and_referred_forthwith
    (r : Rule48TaxationReview)
    (h : Rule48FurtherInformationCompliant r)
    (hrequest : r.judgeRequestsFurtherInformation) :
    r.furtherInformationSuppliedToJudge ∧
      r.furtherInformationSuppliedToParties ∧
      r.taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith :=
  by
    rcases h hrequest with ⟨hpower, hjudge, hparties, _hoptional, hforthwith⟩
    exact ⟨hjudge, hparties, hforthwith⟩



/-! ## Rule 45 — execution: general, movables, incorporeals and garnishees -/

structure Rule45ExecutionWrit where
  judgmentExists : Prop
  judgmentCreditorIssuesWritAtOwnRisk : Prop
  writSubstantiallyForm18 : Prop
  costsIncludedInWrit : Prop
  costsTaxed : Prop
  costsAgreedInWritingInFixedSum : Prop
  specifiedUntaxedCostsIncludedConditionally : Prop
  originalAllocatedBillLodgedWithSheriffBeforeSale : Prop
  untaxedCostsExcludedFromAccountAndDistributionPlan : Prop
  sheriffProceedsForthwith : Prop
  sheriffProceedsToDwellingEmploymentOrBusiness : Prop
  sheriffDemandsSatisfaction : Prop
  executionSatisfiedOnDemand : Prop
  sheriffDemandsMovablePropertyBePointedOut : Prop
  debtorPointsOutSufficientMovables : Prop
  sheriffSearchesIfNoPropertyPointedOut : Prop
  propertyInventoried : Prop
  creditorGivesDifferentAssetLocationInstructions : Prop
  sheriffProceedsToCreditorDirectedAssetLocation : Prop
  thirdPartyClaimMade : Prop
  plaintiffGivesIndemnity : Prop
  sheriffSatisfiedWithIndemnity : Prop
  sheriffRetainsOrSeizesAndKeepsClaimedProperty : Prop
  satisfactionDemandedFromDebtorPersonally : Prop
  debtorWhereaboutsUnknown : Prop
  writtenAttachmentNoticeAndInventoryDelivered : Prop
  returnFiledWithRegistrar : Prop
  returnAndInventoryCopiedToIssuingParty : Prop

def Rule45WritIssueCompliant (w : Rule45ExecutionWrit) : Prop :=
  w.judgmentExists ∧ w.judgmentCreditorIssuesWritAtOwnRisk ∧
    w.writSubstantiallyForm18 ∧
    (¬ w.costsIncludedInWrit ∨ w.costsTaxed ∨
      w.costsAgreedInWritingInFixedSum ∨
      w.specifiedUntaxedCostsIncludedConditionally)

def Rule45CostsDistributionCompliant (w : Rule45ExecutionWrit) : Prop :=
  (w.specifiedUntaxedCostsIncludedConditionally ∧
    ¬ w.costsTaxed ∧
    ¬ w.originalAllocatedBillLodgedWithSheriffBeforeSale →
      w.untaxedCostsExcludedFromAccountAndDistributionPlan)

def Rule45MovableAttachmentCompliant (w : Rule45ExecutionWrit) : Prop :=
  w.sheriffProceedsForthwith ∧
    (w.creditorGivesDifferentAssetLocationInstructions →
      w.sheriffProceedsToCreditorDirectedAssetLocation) ∧
    (¬ w.creditorGivesDifferentAssetLocationInstructions →
      w.sheriffProceedsToDwellingEmploymentOrBusiness) ∧
    w.sheriffDemandsSatisfaction ∧
    (¬ w.executionSatisfiedOnDemand →
      (w.sheriffDemandsMovablePropertyBePointedOut ∧
        (¬ w.debtorPointsOutSufficientMovables →
          w.sheriffSearchesIfNoPropertyPointedOut) ∧
        w.propertyInventoried)) ∧
    (¬ w.executionSatisfiedOnDemand ∧ ¬ w.satisfactionDemandedFromDebtorPersonally →
      (w.debtorWhereaboutsUnknown ∨ w.writtenAttachmentNoticeAndInventoryDelivered))

/-- The Rule 45(3)(ii) trigger is whether satisfaction was demanded from the
    debtor personally, not whether the debtor was personally served. -/
theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts
    (w : Rule45ExecutionWrit)
    (h : Rule45MovableAttachmentCompliant w)
    (hnotSatisfied : ¬ w.executionSatisfiedOnDemand)
    (hnotPersonal : ¬ w.satisfactionDemandedFromDebtorPersonally) :
    w.debtorWhereaboutsUnknown ∨ w.writtenAttachmentNoticeAndInventoryDelivered := by
  rcases h with ⟨_, _, _, _, _, hnotice⟩
  exact hnotice ⟨hnotSatisfied, hnotPersonal⟩

def Rule45ThirdPartyClaimRetentionRequired (w : Rule45ExecutionWrit) : Prop :=
  (w.thirdPartyClaimMade ∧ w.plaintiffGivesIndemnity ∧ w.sheriffSatisfiedWithIndemnity) →
    w.sheriffRetainsOrSeizesAndKeepsClaimedProperty

def Rule45SheriffReturnCompliant (w : Rule45ExecutionWrit) : Prop :=
  w.returnFiledWithRegistrar ∧ w.returnAndInventoryCopiedToIssuingParty

structure Rule45MovableSale where
  propertyAttached : Prop
  saleSubjectToRule58 : Prop
  saleByPublicAuctionWherePracticable : Prop
  highestBidder : Prop
  dueAdvertisementByExecutionCreditor : Prop
  atLeastFifteenDaysFromSeizure : Prop
  perishables : Prop
  debtorConsentsToImmediateSale : Prop
  creditorIndemnifiesSheriff : Prop
  perishableSaleImmediately : Prop
  perishableSaleConductedInExpedientManner : Prop
  sheriffNotifiesOtherSheriffsAtLeastFifteenDaysBeforeSale : Prop
  auctionCompliesWithConsumerProtectionAct : Prop
  electronicPlatformUsedSimultaneouslyWithPhysicalAuction : Prop

def Rule45MovableSaleCompliant (s : Rule45MovableSale) : Prop :=
  s.propertyAttached ∧
    (s.perishables →
      ((s.debtorConsentsToImmediateSale ∨ s.creditorIndemnifiesSheriff) ∧
        s.perishableSaleImmediately ∧ s.perishableSaleConductedInExpedientManner)) ∧
    (¬ s.perishables →
      (s.saleSubjectToRule58 ∧ s.saleByPublicAuctionWherePracticable ∧ s.highestBidder ∧
        s.dueAdvertisementByExecutionCreditor ∧ s.atLeastFifteenDaysFromSeizure ∧
        s.auctionCompliesWithConsumerProtectionAct)) ∧
    (s.electronicPlatformUsedSimultaneouslyWithPhysicalAuction →
      (¬ s.perishables ∧ s.saleByPublicAuctionWherePracticable)) ∧
    s.sheriffNotifiesOtherSheriffsAtLeastFifteenDaysBeforeSale

theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs
    (s : Rule45MovableSale)
    (h : Rule45MovableSaleCompliant s) :
    s.sheriffNotifiesOtherSheriffsAtLeastFifteenDaysBeforeSale := by
  rcases h with ⟨_, _, _, _, hnotice⟩
  exact hnotice

theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa :
    ∃ s : Rule45MovableSale,
      Rule45MovableSaleCompliant s ∧ s.perishables ∧
        ¬ s.auctionCompliesWithConsumerProtectionAct := by
  refine ⟨{
    propertyAttached := True
    saleSubjectToRule58 := False
    saleByPublicAuctionWherePracticable := False
    highestBidder := False
    dueAdvertisementByExecutionCreditor := False
    atLeastFifteenDaysFromSeizure := False
    perishables := True
    debtorConsentsToImmediateSale := True
    creditorIndemnifiesSheriff := False
    perishableSaleImmediately := True
    perishableSaleConductedInExpedientManner := True
    sheriffNotifiesOtherSheriffsAtLeastFifteenDaysBeforeSale := True
    auctionCompliesWithConsumerProtectionAct := False
    electronicPlatformUsedSimultaneouslyWithPhysicalAuction := False
  }, ?_⟩
  simp [Rule45MovableSaleCompliant]

structure Rule45IncorporealAttachment where
  assetIsLeaseOrMoneySecurity : Prop
  noticeToRelevantObligorAndCounterparty : Prop
  sheriffTakesInstrumentIntoPossession : Prop
  registeredRight : Prop
  noticeToRegistrarOfDeeds : Prop
  assetIsOtherIncorporealRight : Prop
  noticeToAllInterestedParties : Prop
  titleDocumentTakenOrDiligentSearchCertificate : Prop
  immovableIncorporealRight : Prop
  noticeToRelevantDeedsRegistry : Prop
  warrantExhibitedBeforeEntryAndInventory : Prop
  sheriffMayEnterAndInventoryValueIncorporealRight : Prop

def Rule45IncorporealAttachmentComplete (a : Rule45IncorporealAttachment) : Prop :=
  (a.assetIsLeaseOrMoneySecurity →
    (a.noticeToRelevantObligorAndCounterparty ∧ a.sheriffTakesInstrumentIntoPossession ∧
      (a.registeredRight → a.noticeToRegistrarOfDeeds))) ∧
    (a.assetIsOtherIncorporealRight →
      (a.noticeToAllInterestedParties ∧
        a.titleDocumentTakenOrDiligentSearchCertificate ∧
        (a.immovableIncorporealRight → a.noticeToRelevantDeedsRegistry)))

structure Rule45ThirdPartyInterestAttachment where
  debtorHasInterestInPledgedLeasedOrConditionalSaleProperty : Prop
  noticeWithWarrantServedOnExecutionDebtor : Prop
  noticeWithWarrantServedOnThirdPerson : Prop
  originalWarrantExhibitedToRelevantThirdPerson : Prop
  sheriffMayEnterAndInventoryValueDebtorInterest : Prop

def Rule45ThirdPartyInterestAttachmentComplete
    (a : Rule45ThirdPartyInterestAttachment) : Prop :=
  a.debtorHasInterestInPledgedLeasedOrConditionalSaleProperty ∧
    a.noticeWithWarrantServedOnExecutionDebtor ∧
    a.noticeWithWarrantServedOnThirdPerson

/-- Exhibition of the original warrant enables inspection, inventory and
    valuation; it is not an extra condition for completing attachment. -/
def Rule45ThirdPartyInterestInspectionPower
    (a : Rule45ThirdPartyInterestAttachment) : Prop :=
  a.originalWarrantExhibitedToRelevantThirdPerson →
    a.sheriffMayEnterAndInventoryValueDebtorInterest

theorem rule45_third_party_interest_attachment_requires_both_notices
    (a : Rule45ThirdPartyInterestAttachment)
    (h : Rule45ThirdPartyInterestAttachmentComplete a) :
    a.noticeWithWarrantServedOnExecutionDebtor ∧
      a.noticeWithWarrantServedOnThirdPerson :=
  ⟨h.2.1, h.2.2⟩

structure Rule45GarnisheeAttachment where
  debtSubjectToAttachment : Prop
  debtOwedOrAccruingToJudgmentDebtor : Prop
  judgmentCreditorRequestsAttachment : Prop
  sheriffServesGarnisheeNotice : Prop
  garnisheeNoticeRequiresPaymentUpToWritAmount : Prop
  garnisheePaysSheriff : Prop
  sheriffGivesReceipt : Prop
  receiptDischargesDebtProTanto : Prop
  garnisheeRefusesOrNeglects : Prop
  sheriffNotifiesJudgmentCreditorForthwith : Prop
  creditorCallsGarnisheeToShowCause : Prop
  garnisheeDoesNotDisputeDebt : Prop
  garnisheeDoesNotAppear : Prop
  courtMayOrderExecutionWithoutPriorWrit : Prop
  garnisheeDisputesPartOnly : Prop
  admittedPart : Prop
  courtMayOrderExecutionForAdmittedPart : Prop
  noPartAdmitted : Prop
  courtMayOrderIssueTriedOrOtherJustOrder : Prop
  thirdPartyCessionPreferenceOrRetentionPreserved : Prop
  courtRetainsDiscretionOverApplicationAndRelatedCosts : Prop
  sheriffConsidersProceedingsDisproportionate : Prop
  sheriffMaySellDebtByAuction : Prop
  sheriffMayCedeDebtAtNominalValue : Prop
  judgmentCreditorConsentsToCession : Prop
  writAndIncidentalCostsPaid : Prop
  writWithdrawn : Prop

def Rule45GarnisheeAttachmentPermitted (g : Rule45GarnisheeAttachment) : Prop :=
  g.debtSubjectToAttachment ∧ g.debtOwedOrAccruingToJudgmentDebtor ∧
    g.judgmentCreditorRequestsAttachment ∧ g.sheriffServesGarnisheeNotice ∧
    g.garnisheeNoticeRequiresPaymentUpToWritAmount

def Rule45GarnisheeReceiptEffect (g : Rule45GarnisheeAttachment) : Prop :=
  (g.garnisheePaysSheriff ∧ g.sheriffGivesReceipt) →
    g.receiptDischargesDebtProTanto

def Rule45GarnisheeDefaultNoticeRequired (g : Rule45GarnisheeAttachment) : Prop :=
  g.garnisheeRefusesOrNeglects → g.sheriffNotifiesJudgmentCreditorForthwith

def Rule45GarnisheeShowCauseAvailable (g : Rule45GarnisheeAttachment) : Prop :=
  g.garnisheeRefusesOrNeglects ∧ g.sheriffNotifiesJudgmentCreditorForthwith

/-- The court's execution power follows a show-cause step and either
    non-dispute of the debt or non-appearance by the garnishee. -/
def Rule45GarnisheeUncontestedExecutionPower (g : Rule45GarnisheeAttachment) : Prop :=
  (g.creditorCallsGarnisheeToShowCause ∧
    (g.garnisheeDoesNotDisputeDebt ∨ g.garnisheeDoesNotAppear)) →
      g.courtMayOrderExecutionWithoutPriorWrit

def Rule45GarnisheePartDisputeRemedy (g : Rule45GarnisheeAttachment) : Prop :=
  (g.garnisheeDisputesPartOnly ∧ g.admittedPart) →
    g.courtMayOrderExecutionForAdmittedPart

def Rule45GarnisheeNoAdmissionRemedy (g : Rule45GarnisheeAttachment) : Prop :=
  (g.garnisheeDisputesPartOnly ∧ g.noPartAdmitted) →
    g.courtMayOrderIssueTriedOrOtherJustOrder

def Rule45GarnisheeCostsWithinCourtDiscretion (g : Rule45GarnisheeAttachment) : Prop :=
  g.courtRetainsDiscretionOverApplicationAndRelatedCosts

/-- The sheriff has a choice of powers in the disproportionate-cost situation;
    the model does not turn this discretion into a mandatory sale or cession. -/
def Rule45GarnisheeAlternativeDispositionPower (g : Rule45GarnisheeAttachment) : Prop :=
  g.sheriffConsidersProceedingsDisproportionate →
    (g.sheriffMaySellDebtByAuction ∨
      (g.sheriffMayCedeDebtAtNominalValue ∧ g.judgmentCreditorConsentsToCession))

def Rule45GarnisheeSafeguards (g : Rule45GarnisheeAttachment) : Prop :=
  g.thirdPartyCessionPreferenceOrRetentionPreserved ∧
    (g.writAndIncidentalCostsPaid → g.writWithdrawn)

theorem rule45_garnishee_attachment_requires_creditor_request_and_notice
    (g : Rule45GarnisheeAttachment)
    (h : Rule45GarnisheeAttachmentPermitted g) :
    g.judgmentCreditorRequestsAttachment ∧ g.sheriffServesGarnisheeNotice :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem rule45_garnishee_default_requires_sheriff_notification
    (g : Rule45GarnisheeAttachment)
    (h : Rule45GarnisheeDefaultNoticeRequired g)
    (hdefault : g.garnisheeRefusesOrNeglects) :
    g.sheriffNotifiesJudgmentCreditorForthwith :=
  h hdefault

theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power
    (g : Rule45GarnisheeAttachment)
    (h : Rule45GarnisheeUncontestedExecutionPower g)
    (hshowCause : g.creditorCallsGarnisheeToShowCause)
    (hcondition : g.garnisheeDoesNotDisputeDebt ∨ g.garnisheeDoesNotAppear) :
    g.courtMayOrderExecutionWithoutPriorWrit :=
  h ⟨hshowCause, hcondition⟩

/-! ## Rule 45 — security undertakings, custody, distribution and third-party rights -/

structure Rule45SecurityUndertaking where
  movablePropertyAttached : Prop
  debtorUndertakesInWritingToProduceOnSaleDay : Prop
  suretyJoinsUndertaking : Prop
  suretyHasSufficientMeans : Prop
  sheriffSatisfiedWithSurety : Prop
  undertakingSubstantiallyForm19 : Prop
  sheriffLeavesPropertyAttachedAndInventoriedOnPremises : Prop

def Rule45SecurityUndertakingCompliant (u : Rule45SecurityUndertaking) : Prop :=
  u.movablePropertyAttached ∧
    u.debtorUndertakesInWritingToProduceOnSaleDay ∧
    u.suretyJoinsUndertaking ∧ u.suretyHasSufficientMeans ∧
    u.sheriffSatisfiedWithSurety ∧ u.undertakingSubstantiallyForm19 ∧
    u.sheriffLeavesPropertyAttachedAndInventoriedOnPremises

structure Rule45CustodyAndStorage where
  compliantUndertakingGiven : Prop
  sheriffLeavesPropertyAttachedAndInventoriedOnPremises : Prop
  executionCreditorDirectsOtherwise : Prop
  sheriffRemovesGoodsToSecurityOrKeepsPossession : Prop
  storageAndCustodyExpensesRecoverableFromDebtor : Prop
  expensesDefrayedOutOfLevy : Prop

def Rule45CustodyAndStorageCompliant (c : Rule45CustodyAndStorage) : Prop :=
  (c.compliantUndertakingGiven →
    c.sheriffLeavesPropertyAttachedAndInventoriedOnPremises) ∧
  ((¬ c.compliantUndertakingGiven ∧ ¬ c.executionCreditorDirectsOtherwise) →
    (c.sheriffRemovesGoodsToSecurityOrKeepsPossession ∧
      c.storageAndCustodyExpensesRecoverableFromDebtor ∧
      c.expensesDefrayedOutOfLevy))

structure Rule45MovableDistribution where
  writsLodgedWithSheriffBySaleDay : Prop
  priorHypothecExists : Prop
  priorHypothecPreserved : Prop
  writsRankProRataSubjectToRule46Preference : Prop
  otherSheriffsSentSaleNoticeAtLeastTenDaysBefore : Prop
  electronicAuctionUsedSimultaneouslyWithPhysicalAuction : Prop
  electronicSaleNoticeCompliesWithConsumerProtectionAct : Prop
  anotherSheriffPresentsAttachmentRankingCertificate : Prop
  certificatesOfOtherAttachmentsAndCreditorRankingAccepted : Prop
  surplusRemains : Prop
  surplusPaidToJudgmentDebtor : Prop
  writtenAccountOfCostsAndChargesDelivered : Prop
  sheriffAccountCostsLiableToTaxationOnDebtorApplication : Prop
  debtorAppliesForTaxation : Prop
  costsDisallowedOnTaxation : Prop
  disallowedCostsRefunded : Prop

def Rule45MovableDistributionCompliant (d : Rule45MovableDistribution) : Prop :=
  (d.priorHypothecExists → d.priorHypothecPreserved) ∧
    (d.writsLodgedWithSheriffBySaleDay →
      d.writsRankProRataSubjectToRule46Preference) ∧
    d.otherSheriffsSentSaleNoticeAtLeastTenDaysBefore ∧
    (d.electronicAuctionUsedSimultaneouslyWithPhysicalAuction →
      d.electronicSaleNoticeCompliesWithConsumerProtectionAct) ∧
    (d.anotherSheriffPresentsAttachmentRankingCertificate →
      d.certificatesOfOtherAttachmentsAndCreditorRankingAccepted) ∧
    (d.surplusRemains → d.surplusPaidToJudgmentDebtor) ∧
    d.writtenAccountOfCostsAndChargesDelivered ∧
    (d.debtorAppliesForTaxation →
      d.sheriffAccountCostsLiableToTaxationOnDebtorApplication) ∧
    (d.debtorAppliesForTaxation ∧ d.costsDisallowedOnTaxation →
      d.disallowedCostsRefunded)

/-- Rule 45(8)(c)(ii): once the original warrant is exhibited, the
    sheriff has the power to enter and inventory/value incorporeal rights. -/
def Rule45IncorporealInspectionPower (a : Rule45IncorporealAttachment) : Prop :=
  a.warrantExhibitedBeforeEntryAndInventory →
    a.sheriffMayEnterAndInventoryValueIncorporealRight

structure Rule45LienAttachment where
  propertySubjectToLien : Prop
  noticeWithWarrantServedOnExecutionDebtor : Prop
  noticeWithWarrantServedOnLienHolder : Prop

/-- Rule 45(9) applies the Rule 45(8)(b) notice-and-warrant procedure
    mutatis mutandis to property subject to a lien. -/
def Rule45LienAttachmentComplete (a : Rule45LienAttachment) : Prop :=
  a.propertySubjectToLien ∧
    a.noticeWithWarrantServedOnExecutionDebtor ∧
    a.noticeWithWarrantServedOnLienHolder

theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder
    (a : Rule45LienAttachment)
    (h : Rule45LienAttachmentComplete a) :
    a.noticeWithWarrantServedOnExecutionDebtor ∧
      a.noticeWithWarrantServedOnLienHolder :=
  ⟨h.2.1, h.2.2⟩

theorem rule45_distribution_requires_ten_day_notice_independent_of_writs
    (d : Rule45MovableDistribution)
    (h : Rule45MovableDistributionCompliant d) :
    d.otherSheriffsSentSaleNoticeAtLeastTenDaysBefore :=
  h.2.2.1

structure Rule45ThirdPartyRightsAndSheriffConduct where
  lienAttachmentCompliantWithRule45_8b : Prop
  thirdPartyRealRightAffectsProperty : Prop
  thirdPartyAgreesToSaleFreeOfRight : Prop
  saleRemainsSubjectToThirdPartyRight : Prop
  sheriffOrPersonOnSheriffsBehalfPurchasesAtSale : Prop

def Rule45ThirdPartyRightsCompliant (r : Rule45ThirdPartyRightsAndSheriffConduct) : Prop :=
  r.lienAttachmentCompliantWithRule45_8b ∧
    (r.thirdPartyRealRightAffectsProperty →
      (r.thirdPartyAgreesToSaleFreeOfRight ∨ r.saleRemainsSubjectToThirdPartyRight)) ∧
    ¬ r.sheriffOrPersonOnSheriffsBehalfPurchasesAtSale

theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction
    (u : Rule45SecurityUndertaking)
    (h : Rule45SecurityUndertakingCompliant u) :
    u.undertakingSubstantiallyForm19 ∧ u.sheriffSatisfiedWithSurety :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.1⟩

theorem rule45_writ_distribution_preserves_prior_hypothec
    (d : Rule45MovableDistribution)
    (h : Rule45MovableDistributionCompliant d)
    (hprior : d.priorHypothecExists) :
    d.priorHypothecPreserved :=
  h.1 hprior

theorem rule45_sheriff_may_not_purchase_at_execution_sale
    (r : Rule45ThirdPartyRightsAndSheriffConduct)
    (h : Rule45ThirdPartyRightsCompliant r) :
    ¬ r.sheriffOrPersonOnSheriffsBehalfPurchasesAtSale := h.2.2

/-! ## Rule 45(2)–(7) costs, satisfaction sequence and auction regressions -/

namespace SouthAfricanUniformRules

example : Rule45CostsDistributionCompliant
    ({ judgmentExists := True
       judgmentCreditorIssuesWritAtOwnRisk := True
       writSubstantiallyForm18 := True
       costsIncludedInWrit := True
       costsTaxed := False
       costsAgreedInWritingInFixedSum := False
       specifiedUntaxedCostsIncludedConditionally := True
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := True
       sheriffProceedsForthwith := True
       sheriffProceedsToDwellingEmploymentOrBusiness := True
       sheriffDemandsSatisfaction := True
       executionSatisfiedOnDemand := False
       sheriffDemandsMovablePropertyBePointedOut := True
       debtorPointsOutSufficientMovables := False
       sheriffSearchesIfNoPropertyPointedOut := True
       propertyInventoried := True
       creditorGivesDifferentAssetLocationInstructions := False
       sheriffProceedsToCreditorDirectedAssetLocation := False
       thirdPartyClaimMade := False
       plaintiffGivesIndemnity := False
       sheriffSatisfiedWithIndemnity := False
       sheriffRetainsOrSeizesAndKeepsClaimedProperty := False
       satisfactionDemandedFromDebtorPersonally := False
       debtorWhereaboutsUnknown := True
       writtenAttachmentNoticeAndInventoryDelivered := False
       returnFiledWithRegistrar := True
       returnAndInventoryCopiedToIssuingParty := True } : Rule45ExecutionWrit) := by
  simp [Rule45CostsDistributionCompliant]

example : ¬ Rule45CostsDistributionCompliant
    ({ judgmentExists := True
       judgmentCreditorIssuesWritAtOwnRisk := True
       writSubstantiallyForm18 := True
       costsIncludedInWrit := True
       costsTaxed := False
       costsAgreedInWritingInFixedSum := False
       specifiedUntaxedCostsIncludedConditionally := True
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := False
       sheriffProceedsForthwith := True
       sheriffProceedsToDwellingEmploymentOrBusiness := True
       sheriffDemandsSatisfaction := True
       executionSatisfiedOnDemand := False
       sheriffDemandsMovablePropertyBePointedOut := True
       debtorPointsOutSufficientMovables := False
       sheriffSearchesIfNoPropertyPointedOut := True
       propertyInventoried := True
       creditorGivesDifferentAssetLocationInstructions := False
       sheriffProceedsToCreditorDirectedAssetLocation := False
       thirdPartyClaimMade := False
       plaintiffGivesIndemnity := False
       sheriffSatisfiedWithIndemnity := False
       sheriffRetainsOrSeizesAndKeepsClaimedProperty := False
       satisfactionDemandedFromDebtorPersonally := False
       debtorWhereaboutsUnknown := True
       writtenAttachmentNoticeAndInventoryDelivered := False
       returnFiledWithRegistrar := True
       returnAndInventoryCopiedToIssuingParty := True } : Rule45ExecutionWrit) := by
  simp [Rule45CostsDistributionCompliant]

example : Rule45MovableAttachmentCompliant
    ({ judgmentExists := True
       judgmentCreditorIssuesWritAtOwnRisk := True
       writSubstantiallyForm18 := True
       costsIncludedInWrit := False
       costsTaxed := False
       costsAgreedInWritingInFixedSum := False
       specifiedUntaxedCostsIncludedConditionally := False
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := False
       sheriffProceedsForthwith := True
       sheriffProceedsToDwellingEmploymentOrBusiness := True
       sheriffDemandsSatisfaction := True
       executionSatisfiedOnDemand := True
       sheriffDemandsMovablePropertyBePointedOut := False
       debtorPointsOutSufficientMovables := False
       sheriffSearchesIfNoPropertyPointedOut := False
       propertyInventoried := False
       creditorGivesDifferentAssetLocationInstructions := False
       sheriffProceedsToCreditorDirectedAssetLocation := False
       thirdPartyClaimMade := False
       plaintiffGivesIndemnity := False
       sheriffSatisfiedWithIndemnity := False
       sheriffRetainsOrSeizesAndKeepsClaimedProperty := False
       satisfactionDemandedFromDebtorPersonally := True
       debtorWhereaboutsUnknown := False
       writtenAttachmentNoticeAndInventoryDelivered := False
       returnFiledWithRegistrar := True
       returnAndInventoryCopiedToIssuingParty := True } : Rule45ExecutionWrit) := by
  simp [Rule45MovableAttachmentCompliant]

example : ¬ Rule45MovableAttachmentCompliant
    ({ judgmentExists := True
       judgmentCreditorIssuesWritAtOwnRisk := True
       writSubstantiallyForm18 := True
       costsIncludedInWrit := False
       costsTaxed := False
       costsAgreedInWritingInFixedSum := False
       specifiedUntaxedCostsIncludedConditionally := False
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := False
       sheriffProceedsForthwith := True
       sheriffProceedsToDwellingEmploymentOrBusiness := True
       sheriffDemandsSatisfaction := True
       executionSatisfiedOnDemand := False
       sheriffDemandsMovablePropertyBePointedOut := True
       debtorPointsOutSufficientMovables := False
       sheriffSearchesIfNoPropertyPointedOut := False
       propertyInventoried := True
       creditorGivesDifferentAssetLocationInstructions := False
       sheriffProceedsToCreditorDirectedAssetLocation := False
       thirdPartyClaimMade := False
       plaintiffGivesIndemnity := False
       sheriffSatisfiedWithIndemnity := False
       sheriffRetainsOrSeizesAndKeepsClaimedProperty := False
       satisfactionDemandedFromDebtorPersonally := True
       debtorWhereaboutsUnknown := False
       writtenAttachmentNoticeAndInventoryDelivered := False
       returnFiledWithRegistrar := True
       returnAndInventoryCopiedToIssuingParty := True } : Rule45ExecutionWrit) := by
  simp [Rule45MovableAttachmentCompliant]

example : ¬ Rule45MovableSaleCompliant
    ({ propertyAttached := True
       saleSubjectToRule58 := True
       saleByPublicAuctionWherePracticable := False
       highestBidder := True
       dueAdvertisementByExecutionCreditor := True
       atLeastFifteenDaysFromSeizure := True
       perishables := False
       debtorConsentsToImmediateSale := False
       creditorIndemnifiesSheriff := False
       perishableSaleImmediately := False
       perishableSaleConductedInExpedientManner := False
       sheriffNotifiesOtherSheriffsAtLeastFifteenDaysBeforeSale := True
       auctionCompliesWithConsumerProtectionAct := True
       electronicPlatformUsedSimultaneouslyWithPhysicalAuction := True } : Rule45MovableSale) := by
  simp [Rule45MovableSaleCompliant]

end SouthAfricanUniformRules


structure Rule45ASuspension where
  applicationMade : Prop
  courtOrdersSuspension : Prop
  periodDeemedFitByCourt : Prop
  appeal : Prop
  complianceWithSection18OfSuperiorCourtsAct : Prop

def Rule45ASuspensionPermitted (s : Rule45ASuspension) : Prop :=
  s.applicationMade ∧ s.courtOrdersSuspension ∧ s.periodDeemedFitByCourt ∧
    (s.appeal → s.complianceWithSection18OfSuperiorCourtsAct)

theorem rule45a_appeal_suspension_requires_section18_compliance
    (s : Rule45ASuspension)
    (h : Rule45ASuspensionPermitted s)
    (happeal : s.appeal) :
    s.complianceWithSection18OfSuperiorCourtsAct :=
  h.2.2.2 happeal




/-! ## Rule 45A suspension trigger and appeal condition regressions -/

namespace SouthAfricanUniformRules

example : Rule45ASuspensionPermitted
    ({ applicationMade := True
       courtOrdersSuspension := True
       periodDeemedFitByCourt := True
       appeal := False
       complianceWithSection18OfSuperiorCourtsAct := False } : Rule45ASuspension) := by
  simp [Rule45ASuspensionPermitted]

example : Rule45ASuspensionPermitted
    ({ applicationMade := True
       courtOrdersSuspension := True
       periodDeemedFitByCourt := True
       appeal := True
       complianceWithSection18OfSuperiorCourtsAct := True } : Rule45ASuspension) := by
  simp [Rule45ASuspensionPermitted]

example : ¬ Rule45ASuspensionPermitted
    ({ applicationMade := False
       courtOrdersSuspension := True
       periodDeemedFitByCourt := True
       appeal := False
       complianceWithSection18OfSuperiorCourtsAct := False } : Rule45ASuspension) := by
  simp [Rule45ASuspensionPermitted]

example : ¬ Rule45ASuspensionPermitted
    ({ applicationMade := True
       courtOrdersSuspension := True
       periodDeemedFitByCourt := True
       appeal := True
       complianceWithSection18OfSuperiorCourtsAct := False } : Rule45ASuspension) := by
  simp [Rule45ASuspensionPermitted]

end SouthAfricanUniformRules

/-! ## Rule 1A — territorial/operational scope of e-Justice -/

structure Rule1AEJusticeOperationalScope where
  courtOrDivisionIdentified : Prop
  eJusticeSystemInOperationInThatCourt : Prop

def Rule1AEJusticeApplies (s : Rule1AEJusticeOperationalScope) : Prop :=
  s.courtOrDivisionIdentified ∧ s.eJusticeSystemInOperationInThatCourt

theorem rule1a_ejustice_applies_only_where_operational
    (s : Rule1AEJusticeOperationalScope)
    (h : Rule1AEJusticeApplies s) :
    s.eJusticeSystemInOperationInThatCourt := h.2

/-! ## Rule 30A — enforcement of rules, requests, notices and court directions -/

structure Rule30AComplianceNotice where
  defaultUnderRulesOrRequestOrNotice : Prop
  defaultUnderCourtOrderOrDirection : Prop
  defaultInRule37AJudicialCaseManagement : Prop
  otherPartyDeliversNoticeOfIntendedApplication : Prop
  tenDaysAfterDeliveryElapsed : Prop
  defaultRemainsUnremedied : Prop
  applicationOnNoticeToCourt : Prop
  courtOrdersCompliance : Prop
  courtStrikesClaimOrDefence : Prop
  courtMakesOtherFitOrder : Prop

def Rule30AQualifyingDefault (n : Rule30AComplianceNotice) : Prop :=
  n.defaultUnderRulesOrRequestOrNotice ∨
    n.defaultUnderCourtOrderOrDirection ∨
    n.defaultInRule37AJudicialCaseManagement

def Rule30ANoticeAndApplicationPermitted (n : Rule30AComplianceNotice) : Prop :=
  Rule30AQualifyingDefault n ∧
    n.otherPartyDeliversNoticeOfIntendedApplication ∧
    n.tenDaysAfterDeliveryElapsed ∧ n.defaultRemainsUnremedied ∧
    n.applicationOnNoticeToCourt

def Rule30ACourtRemedies (n : Rule30AComplianceNotice) : Prop :=
  n.courtOrdersCompliance ∨ n.courtStrikesClaimOrDefence ∨
    n.courtMakesOtherFitOrder

theorem rule30a_application_requires_ten_day_notice_and_uncured_default
    (n : Rule30AComplianceNotice)
    (h : Rule30ANoticeAndApplicationPermitted n) :
    n.otherPartyDeliversNoticeOfIntendedApplication ∧
      n.tenDaysAfterDeliveryElapsed ∧ n.defaultRemainsUnremedied :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

/-! ## Rules 59–61 — sworn translators, document translation and interpreters -/

structure Rule59SwornTranslatorAdmission where
  languagesFromAndIntoSpecified : Prop
  permittedOfficialOrOfficialForeignLanguagePair : Prop
  competencyToCourtSatisfaction : Prop
  writtenCompetencyCertificateAfterExamination : Prop
  certificateIssuedByAppropriatelyQualifiedSwornTranslator : Prop
  examinationCoversLanguagesFromAndInto : Prop
  examinationWithinSixMonthsBeforeApplication : Prop
  competencyOtherwiseProvedToCourt : Prop
  admittedAndEnrolledByHighCourtDivision : Prop
  deemedForAllDivisionsWithinAdmittedLanguagePairs : Prop
  registrarNotifiesOtherDivisions : Prop
  registrarFurnishesAddressToOtherRegistrars : Prop
  oathOrAffirmationTakenBeforeJudgeBeforeCommencing : Prop
  oathTakenBeforeJudgeOfAdmittingDivision : Prop
  oathOrAffirmationSubscribedByTranslator : Prop
  oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity : Prop
  oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility : Prop
  oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage : Prop
  oathSubscribesPrescribedFaithfulTranslationUndertaking : Prop
  judgeEndorsesFactDateAndSignature : Prop

def Rule59AdmissionCompliant (t : Rule59SwornTranslatorAdmission) : Prop :=
  t.languagesFromAndIntoSpecified ∧ t.permittedOfficialOrOfficialForeignLanguagePair ∧
    t.competencyToCourtSatisfaction ∧
    ((t.writtenCompetencyCertificateAfterExamination ∧
      t.certificateIssuedByAppropriatelyQualifiedSwornTranslator ∧
      t.examinationCoversLanguagesFromAndInto ∧
      t.examinationWithinSixMonthsBeforeApplication) ∨
      t.competencyOtherwiseProvedToCourt) ∧
    t.admittedAndEnrolledByHighCourtDivision ∧
    t.deemedForAllDivisionsWithinAdmittedLanguagePairs ∧
    t.registrarNotifiesOtherDivisions ∧
    t.registrarFurnishesAddressToOtherRegistrars ∧
    t.oathOrAffirmationTakenBeforeJudgeBeforeCommencing ∧
    t.oathTakenBeforeJudgeOfAdmittingDivision ∧
    t.oathOrAffirmationSubscribedByTranslator ∧
    t.oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity ∧
    t.oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility ∧
    t.oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage ∧
    t.oathSubscribesPrescribedFaithfulTranslationUndertaking ∧
    t.judgeEndorsesFactDateAndSignature

theorem rule59_competency_requires_recent_certificate_or_other_proof
    (t : Rule59SwornTranslatorAdmission)
    (h : Rule59AdmissionCompliant t) :
    (t.writtenCompetencyCertificateAfterExamination ∧
      t.certificateIssuedByAppropriatelyQualifiedSwornTranslator ∧
      t.examinationCoversLanguagesFromAndInto ∧
      t.examinationWithinSixMonthsBeforeApplication) ∨
      t.competencyOtherwiseProvedToCourt := by
  exact h.2.2.2.1

theorem rule59_cross_division_recognition_requires_scope_and_registrar_notification
    (t : Rule59SwornTranslatorAdmission)
    (h : Rule59AdmissionCompliant t) :
    t.deemedForAllDivisionsWithinAdmittedLanguagePairs ∧
      t.registrarNotifiesOtherDivisions ∧
      t.registrarFurnishesAddressToOtherRegistrars := by
  rcases h with ⟨_, _, _, _, _, hdeemed, hnotify, haddress, _, _, _⟩
  exact ⟨hdeemed, hnotify, haddress⟩

/-- Rule 59's certificate route is not satisfied by an unqualified examiner. -/
example : ¬ Rule59AdmissionCompliant
    ({ languagesFromAndIntoSpecified := True
       permittedOfficialOrOfficialForeignLanguagePair := True
       competencyToCourtSatisfaction := True
       writtenCompetencyCertificateAfterExamination := True
       certificateIssuedByAppropriatelyQualifiedSwornTranslator := False
       examinationCoversLanguagesFromAndInto := True
       examinationWithinSixMonthsBeforeApplication := True
       competencyOtherwiseProvedToCourt := False
       admittedAndEnrolledByHighCourtDivision := True
       deemedForAllDivisionsWithinAdmittedLanguagePairs := True
       registrarNotifiesOtherDivisions := True
       registrarFurnishesAddressToOtherRegistrars := True
       oathOrAffirmationTakenBeforeJudgeBeforeCommencing := True
       oathTakenBeforeJudgeOfAdmittingDivision := True
       oathOrAffirmationSubscribedByTranslator := True
       oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity := True
       oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility := True
       oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage := True
       oathSubscribesPrescribedFaithfulTranslationUndertaking := True
       judgeEndorsesFactDateAndSignature := True } : Rule59SwornTranslatorAdmission) := by
  simp [Rule59AdmissionCompliant]

example : ¬ Rule59AdmissionCompliant
    ({ languagesFromAndIntoSpecified := True
       permittedOfficialOrOfficialForeignLanguagePair := True
       competencyToCourtSatisfaction := True
       writtenCompetencyCertificateAfterExamination := True
       certificateIssuedByAppropriatelyQualifiedSwornTranslator := True
       examinationCoversLanguagesFromAndInto := True
       examinationWithinSixMonthsBeforeApplication := False
       competencyOtherwiseProvedToCourt := False
       admittedAndEnrolledByHighCourtDivision := True
       deemedForAllDivisionsWithinAdmittedLanguagePairs := True
       registrarNotifiesOtherDivisions := True
       registrarFurnishesAddressToOtherRegistrars := True
       oathOrAffirmationTakenBeforeJudgeBeforeCommencing := True
       oathTakenBeforeJudgeOfAdmittingDivision := True
       oathOrAffirmationSubscribedByTranslator := True
       oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity := True
       oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility := True
       oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage := True
       oathSubscribesPrescribedFaithfulTranslationUndertaking := True
       judgeEndorsesFactDateAndSignature := True } : Rule59SwornTranslatorAdmission) := by
  simp [Rule59AdmissionCompliant]

example : ¬ Rule59AdmissionCompliant
    ({ languagesFromAndIntoSpecified := True
       permittedOfficialOrOfficialForeignLanguagePair := True
       competencyToCourtSatisfaction := True
       writtenCompetencyCertificateAfterExamination := True
       certificateIssuedByAppropriatelyQualifiedSwornTranslator := True
       examinationCoversLanguagesFromAndInto := False
       examinationWithinSixMonthsBeforeApplication := True
       competencyOtherwiseProvedToCourt := False
       admittedAndEnrolledByHighCourtDivision := True
       deemedForAllDivisionsWithinAdmittedLanguagePairs := True
       registrarNotifiesOtherDivisions := True
       registrarFurnishesAddressToOtherRegistrars := True
       oathOrAffirmationTakenBeforeJudgeBeforeCommencing := True
       oathTakenBeforeJudgeOfAdmittingDivision := True
       oathOrAffirmationSubscribedByTranslator := True
       oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity := True
       oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility := True
       oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage := True
       oathSubscribesPrescribedFaithfulTranslationUndertaking := True
       judgeEndorsesFactDateAndSignature := True } : Rule59SwornTranslatorAdmission) := by
  simp [Rule59AdmissionCompliant]

example : ¬ Rule59AdmissionCompliant
    ({ languagesFromAndIntoSpecified := True
       permittedOfficialOrOfficialForeignLanguagePair := True
       competencyToCourtSatisfaction := True
       writtenCompetencyCertificateAfterExamination := True
       certificateIssuedByAppropriatelyQualifiedSwornTranslator := True
       examinationCoversLanguagesFromAndInto := True
       examinationWithinSixMonthsBeforeApplication := True
       competencyOtherwiseProvedToCourt := False
       admittedAndEnrolledByHighCourtDivision := True
       deemedForAllDivisionsWithinAdmittedLanguagePairs := False
       registrarNotifiesOtherDivisions := True
       registrarFurnishesAddressToOtherRegistrars := True
       oathOrAffirmationTakenBeforeJudgeBeforeCommencing := True
       oathTakenBeforeJudgeOfAdmittingDivision := True
       oathOrAffirmationSubscribedByTranslator := True
       oathIdentifiesHighCourtOfSouthAfricaTranslatorCapacity := True
       oathUndertakesFaithfulCorrectTranslationToBestKnowledgeAndAbility := True
       oathCoversDocumentsIntoOfficialLanguageFromAdmittedLanguage := True
       oathSubscribesPrescribedFaithfulTranslationUndertaking := True
       judgeEndorsesFactDateAndSignature := True } : Rule59SwornTranslatorAdmission) := by
  simp [Rule59AdmissionCompliant]

structure Rule60DocumentTranslation where
  documentProducedInProceedings : Prop
  languageNotOfficialLanguageOfRepublic : Prop
  translationAccompaniesDocument : Prop
  swornTranslatorCertifiesCorrectness : Prop
  noSwornTranslatorAvailable : Prop
  interestsOfJusticeDoNotRequireSwornTranslation : Prop
  expenseInconvenienceOrDelayGround : Prop
  alternativeTranslatorCompetentToCourtSatisfaction : Prop
  alternativeTranslatorCertifiesCorrectness : Prop
  courtAdmitsAlternativeTranslation : Prop

def Rule60SwornTranslationRequired (t : Rule60DocumentTranslation) : Prop :=
  t.documentProducedInProceedings ∧ t.languageNotOfficialLanguageOfRepublic

/-- Rule 60(3) is a permissive exception: its conditions constrain an
    alternative translation if the court admits it; they do not compel
    the court to exercise that power. -/
def Rule60AlternativeTranslationPermitted (t : Rule60DocumentTranslation) : Prop :=
  t.courtAdmitsAlternativeTranslation →
    ((t.noSwornTranslatorAvailable ∨
      (t.interestsOfJusticeDoNotRequireSwornTranslation ∧
        t.expenseInconvenienceOrDelayGround)) ∧
      t.alternativeTranslatorCompetentToCourtSatisfaction ∧
      t.alternativeTranslatorCertifiesCorrectness)

def Rule60TranslationCompliant (t : Rule60DocumentTranslation) : Prop :=
  Rule60SwornTranslationRequired t →
    ((t.translationAccompaniesDocument ∧ t.swornTranslatorCertifiesCorrectness) ∨
      (t.courtAdmitsAlternativeTranslation ∧
        Rule60AlternativeTranslationPermitted t))

theorem rule60_nonofficial_document_requires_sworn_or_lawful_alternative
    (t : Rule60DocumentTranslation)
    (h : Rule60TranslationCompliant t)
    (hrequired : Rule60SwornTranslationRequired t) :
    (t.translationAccompaniesDocument ∧ t.swornTranslatorCertifiesCorrectness) ∨
      (t.courtAdmitsAlternativeTranslation ∧
        Rule60AlternativeTranslationPermitted t) :=
  h hrequired

theorem rule60_alternative_admission_requires_exception_competence_and_correctness
    (t : Rule60DocumentTranslation)
    (h : Rule60AlternativeTranslationPermitted t)
    (hadmit : t.courtAdmitsAlternativeTranslation) :
    (t.noSwornTranslatorAvailable ∨
      (t.interestsOfJusticeDoNotRequireSwornTranslation ∧
        t.expenseInconvenienceOrDelayGround)) ∧
      t.alternativeTranslatorCompetentToCourtSatisfaction ∧
      t.alternativeTranslatorCertifiesCorrectness :=
  h hadmit

example : Rule60TranslationCompliant
    ({ documentProducedInProceedings := True
       languageNotOfficialLanguageOfRepublic := True
       translationAccompaniesDocument := False
       swornTranslatorCertifiesCorrectness := False
       noSwornTranslatorAvailable := True
       interestsOfJusticeDoNotRequireSwornTranslation := False
       expenseInconvenienceOrDelayGround := False
       alternativeTranslatorCompetentToCourtSatisfaction := True
       alternativeTranslatorCertifiesCorrectness := True
       courtAdmitsAlternativeTranslation := True } : Rule60DocumentTranslation) := by
  simp [Rule60TranslationCompliant, Rule60SwornTranslationRequired,
    Rule60AlternativeTranslationPermitted]

example : Rule60TranslationCompliant
    ({ documentProducedInProceedings := True
       languageNotOfficialLanguageOfRepublic := True
       translationAccompaniesDocument := True
       swornTranslatorCertifiesCorrectness := True
       noSwornTranslatorAvailable := False
       interestsOfJusticeDoNotRequireSwornTranslation := False
       expenseInconvenienceOrDelayGround := False
       alternativeTranslatorCompetentToCourtSatisfaction := False
       alternativeTranslatorCertifiesCorrectness := False
       courtAdmitsAlternativeTranslation := False } : Rule60DocumentTranslation) := by
  simp [Rule60TranslationCompliant, Rule60SwornTranslationRequired,
    Rule60AlternativeTranslationPermitted]

example : ¬ Rule60TranslationCompliant
    ({ documentProducedInProceedings := True
       languageNotOfficialLanguageOfRepublic := True
       translationAccompaniesDocument := False
       swornTranslatorCertifiesCorrectness := False
       noSwornTranslatorAvailable := True
       interestsOfJusticeDoNotRequireSwornTranslation := False
       expenseInconvenienceOrDelayGround := False
       alternativeTranslatorCompetentToCourtSatisfaction := True
       alternativeTranslatorCertifiesCorrectness := False
       courtAdmitsAlternativeTranslation := True } : Rule60DocumentTranslation) := by
  simp [Rule60TranslationCompliant, Rule60SwornTranslationRequired,
    Rule60AlternativeTranslationPermitted]

example : ¬ Rule60TranslationCompliant
    ({ documentProducedInProceedings := True
       languageNotOfficialLanguageOfRepublic := True
       translationAccompaniesDocument := False
       swornTranslatorCertifiesCorrectness := False
       noSwornTranslatorAvailable := False
       interestsOfJusticeDoNotRequireSwornTranslation := False
       expenseInconvenienceOrDelayGround := False
       alternativeTranslatorCompetentToCourtSatisfaction := True
       alternativeTranslatorCertifiesCorrectness := True
       courtAdmitsAlternativeTranslation := True } : Rule60DocumentTranslation) := by
  simp [Rule60TranslationCompliant, Rule60SwornTranslationRequired,
    Rule60AlternativeTranslationPermitted]

structure Rule61InterpreterUse where
  evidenceGivenInLanguageNotSufficientlyUnderstood : Prop
  interpreterCompetentInLanguagesConcerned : Prop
  interpreterSwornToInterpretFaithfully : Prop
  courtConsidersCompetenceOrIntegrityInquiryExpedient : Prop
  partyRequestsCompetenceInquiryOnReasonableGrounds : Prop
  courtSatisfiesItselfAsToCompetenceAndIntegrity : Prop
  interpretationCostsInCause : Prop
  courtOrdersDifferentCostsTreatment : Prop
  partyRepresentativeRequiresOfficialLanguageInterpretation : Prop
  requestingPartyPaysInterpretationCosts : Prop

def Rule61InterpreterRequired (i : Rule61InterpreterUse) : Prop :=
  i.evidenceGivenInLanguageNotSufficientlyUnderstood →
    (i.interpreterCompetentInLanguagesConcerned ∧
      i.interpreterSwornToInterpretFaithfully)

/-- Rule 61(2) confers a discretion to inquire; the stated trigger does
    not itself compel the court to conduct an inquiry. -/
def Rule61CompetenceInquiryPower (i : Rule61InterpreterUse) : Prop :=
  i.courtConsidersCompetenceOrIntegrityInquiryExpedient ∨
    i.partyRequestsCompetenceInquiryOnReasonableGrounds

def Rule61CompetenceInquiryLawful (i : Rule61InterpreterUse) : Prop :=
  i.courtSatisfiesItselfAsToCompetenceAndIntegrity →
    Rule61CompetenceInquiryPower i

def Rule61InterpretationCostsCompliant (i : Rule61InterpreterUse) : Prop :=
  (¬ i.courtOrdersDifferentCostsTreatment ∧
    ¬ i.partyRepresentativeRequiresOfficialLanguageInterpretation →
      i.interpretationCostsInCause) ∧
    (i.partyRepresentativeRequiresOfficialLanguageInterpretation →
      i.requestingPartyPaysInterpretationCosts)

/-- A request on reasonable grounds creates an available inquiry power,
    not a mandatory inquiry event. -/
theorem rule61_reasonable_request_does_not_compel_inquiry :
    ∃ i : Rule61InterpreterUse,
      Rule61CompetenceInquiryPower i ∧
      Rule61CompetenceInquiryLawful i ∧
      ¬ i.courtSatisfiesItselfAsToCompetenceAndIntegrity := by
  refine ⟨
    { evidenceGivenInLanguageNotSufficientlyUnderstood := True
      interpreterCompetentInLanguagesConcerned := True
      interpreterSwornToInterpretFaithfully := True
      courtConsidersCompetenceOrIntegrityInquiryExpedient := False
      partyRequestsCompetenceInquiryOnReasonableGrounds := True
      courtSatisfiesItselfAsToCompetenceAndIntegrity := False
      interpretationCostsInCause := True
      courtOrdersDifferentCostsTreatment := False
      partyRepresentativeRequiresOfficialLanguageInterpretation := False
      requestingPartyPaysInterpretationCosts := False }, ?_⟩
  simp [Rule61CompetenceInquiryPower, Rule61CompetenceInquiryLawful]

theorem rule61_inquiry_without_rule61_2_trigger_is_not_authorised
    (i : Rule61InterpreterUse)
    (h : Rule61CompetenceInquiryLawful i)
    (hno : ¬ i.courtConsidersCompetenceOrIntegrityInquiryExpedient)
    (hrequest : ¬ i.partyRequestsCompetenceInquiryOnReasonableGrounds) :
    ¬ i.courtSatisfiesItselfAsToCompetenceAndIntegrity := by
  intro hinquiry
  have hp := h hinquiry
  exact hp.elim hno hrequest

theorem rule61_interpreter_must_be_competent_and_sworn
    (i : Rule61InterpreterUse)
    (h : Rule61InterpreterRequired i)
    (hneeded : i.evidenceGivenInLanguageNotSufficientlyUnderstood) :
    i.interpreterCompetentInLanguagesConcerned ∧
      i.interpreterSwornToInterpretFaithfully := h hneeded

theorem rule61_party_requested_official_language_interpretation_is_party_cost
    (i : Rule61InterpreterUse)
    (h : Rule61InterpretationCostsCompliant i)
    (hrequest : i.partyRepresentativeRequiresOfficialLanguageInterpretation) :
    i.requestingPartyPaysInterpretationCosts := h.2 hrequest



/-! ## Rules 49–52 — civil and criminal appellate procedure -/

structure Rule49CivilAppealLifecyclePre2026 where
  leaveRequired : Prop
  leaveRequestedAtJudgment : Prop
  leaveApplicationWithinFifteenDays : Prop
  reasonsDeliveredLater : Prop
  leaveApplicationWithinFifteenDaysAfterReasons : Prop
  goodCauseExtensionGranted : Prop
  reasonsRequestedWithinTenDays : Prop
  fullCourtLeaveGranted : Prop
  noticeOfAppealWithinTwentyDays : Prop
  longerPeriodAllowedForGoodCause : Prop
  crossAppealNoticeWithinTenDays : Prop
  crossAppealExtensionForGoodCause : Prop
  noticeIdentifiesAppealedPart : Prop
  noticeIdentifiesVariationSought : Prop
  appealSetDownApplicationWithinSixtyDays : Prop
  respondentSetDownApplicationWithinTenDaysAfterSixty : Prop
  eitherPartyAppliesForSetDown : Prop
  appealOrCrossAppealReinstatedForGoodCause : Prop
  threeRecordCopiesFiled : Prop
  twoRecordCopiesServedOnRespondent : Prop
  recordCopiesFiledWithSetDownApplication : Prop
  writtenAgreementOrCondonationAffidavitForLateRecord : Prop
  recordDeliveredWithinFortyDaysAfterRegistrarAcceptance : Prop
  hearingNoticeAtLeastTwentyDays : Prop
  appellantHeadsDeliveredAtLeastFifteenDaysBeforeHearing : Prop
  respondentHeadsDeliveredAtLeastTenDaysBeforeHearing : Prop

def Rule49Pre2026LeaveApplicationCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  a.leaveRequired →
    (a.leaveRequestedAtJudgment ∨ a.leaveApplicationWithinFifteenDays ∨
      (a.reasonsDeliveredLater ∧ a.leaveApplicationWithinFifteenDaysAfterReasons) ∨
      a.goodCauseExtensionGranted)

def Rule49Pre2026AppealNoticeCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  a.fullCourtLeaveGranted →
    (a.noticeOfAppealWithinTwentyDays ∨ a.longerPeriodAllowedForGoodCause)

def Rule49Pre2026CrossAppealCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  a.crossAppealNoticeWithinTenDays ∨ a.crossAppealExtensionForGoodCause

def Rule49Pre2026NoticeParticularsCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  a.noticeIdentifiesAppealedPart ∧ a.noticeIdentifiesVariationSought

def Rule49Pre2026SetDownAndLapseCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  a.appealSetDownApplicationWithinSixtyDays ∨
    (a.respondentSetDownApplicationWithinTenDaysAfterSixty ∧ a.eitherPartyAppliesForSetDown) ∨
    a.appealOrCrossAppealReinstatedForGoodCause

def Rule49Pre2026RecordAndHearingCompliant (a : Rule49CivilAppealLifecyclePre2026) : Prop :=
  (a.threeRecordCopiesFiled ∧ a.twoRecordCopiesServedOnRespondent ∧
    a.recordCopiesFiledWithSetDownApplication ∧
    (a.writtenAgreementOrCondonationAffidavitForLateRecord ∨
      a.recordDeliveredWithinFortyDaysAfterRegistrarAcceptance)) ∧
    a.hearingNoticeAtLeastTwentyDays ∧
    a.appellantHeadsDeliveredAtLeastFifteenDaysBeforeHearing ∧
    a.respondentHeadsDeliveredAtLeastTenDaysBeforeHearing

theorem rule49_pre2026_cross_appeal_has_ten_day_default_window
    (a : Rule49CivilAppealLifecyclePre2026)
    (h : Rule49Pre2026CrossAppealCompliant a)
    (hext : ¬ a.crossAppealExtensionForGoodCause) :
    a.crossAppealNoticeWithinTenDays := by
  rcases h with hwithin | hextension
  · exact hwithin
  · exact False.elim (hext hextension)

theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing
    (a : Rule49CivilAppealLifecyclePre2026)
    (h : a.writtenAgreementOrCondonationAffidavitForLateRecord ∨
      a.recordDeliveredWithinFortyDaysAfterRegistrarAcceptance) :
    a.writtenAgreementOrCondonationAffidavitForLateRecord ∨
      a.recordDeliveredWithinFortyDaysAfterRegistrarAcceptance := h

structure Rule49ACriminalFullCourtAppealPre2026 where
  leaveGrantedUnderCriminalProcedureAct : Prop
  appellantAddressNoticeWithinTenDays : Prop
  noticeDeliveredToRegistrar : Prop
  noticeDeliveredToDirectorOfPublicProsecutions : Prop
  recordCopiesPreparedByRegistrar : Prop
  stateReceivesRequiredCopies : Prop
  appellantPaysFeeOrPovertyExemption : Prop
  writtenArgumentWithinRegistrarTime : Prop
  argumentReferencesRecordAndAuthorities : Prop
  fourArgumentCopiesFiled : Prop
  registrarSetsHearingDateAndNotifiesParties : Prop
  appellantOrAttorneyEnsuresRecordAndExhibits : Prop
  unrepresentedAppellantDppEnsuresRecordAndExhibits : Prop

def Rule49APre2026CriminalAppealCompliant (a : Rule49ACriminalFullCourtAppealPre2026) : Prop :=
  a.leaveGrantedUnderCriminalProcedureAct →
    (a.appellantAddressNoticeWithinTenDays ∧ a.noticeDeliveredToRegistrar ∧
      a.noticeDeliveredToDirectorOfPublicProsecutions ∧
      a.recordCopiesPreparedByRegistrar ∧ a.stateReceivesRequiredCopies ∧
      a.appellantPaysFeeOrPovertyExemption ∧
      a.writtenArgumentWithinRegistrarTime ∧ a.argumentReferencesRecordAndAuthorities ∧
      a.fourArgumentCopiesFiled ∧ a.registrarSetsHearingDateAndNotifiesParties ∧
      (a.appellantOrAttorneyEnsuresRecordAndExhibits ∨
        a.unrepresentedAppellantDppEnsuresRecordAndExhibits))

theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice
    (a : Rule49ACriminalFullCourtAppealPre2026)
    (h : Rule49APre2026CriminalAppealCompliant a)
    (hleave : a.leaveGrantedUnderCriminalProcedureAct) :
    a.noticeDeliveredToRegistrar ∧ a.noticeDeliveredToDirectorOfPublicProsecutions :=
  ⟨(h hleave).2.1, (h hleave).2.2.1⟩

structure Rule50MagistratesCivilAppealPre2026 where
  appealNoted : Prop
  appealProsecutedWithinSixtyDays : Prop
  crossAppealNoted : Prop
  appealProsecuted : Prop
  appealLapsed : Prop
  crossAppealSetDownWithinTwentyDaysAfterLapse : Prop
  appellantAppliesForHearingWithinFortyDays : Prop
  respondentAppliesBeforeSixtyDayExpiry : Prop
  noticeToAllParties : Prop
  registrarAssignsDateAtLeastFortyDaysAfterApplication : Prop
  allPartiesConsentToEarlierHearing : Prop
  partiesAndMagistratesClerkNotifiedAtLeastTwentyDays : Prop
  twoRecordCopiesLodged : Prop
  recordCompleteAndCertified : Prop
  recordServedOnOtherPartiesAtLeastFifteenDays : Prop
  appellantHeadsAtLeastFifteenDays : Prop
  respondentHeadsAtLeastTenDays : Prop

def Rule50Pre2026AppealProsecutionCompliant (a : Rule50MagistratesCivilAppealPre2026) : Prop :=
  a.appealNoted →
    ((a.appealProsecutedWithinSixtyDays ∧ ¬ a.appealLapsed) ∨
      (¬ a.appealProsecutedWithinSixtyDays ∧ a.appealLapsed)) ∧
      (a.crossAppealNoted → a.appealProsecuted) ∧
      (a.appealLapsed → a.crossAppealSetDownWithinTwentyDaysAfterLapse)

def Rule50Pre2026SetDownCompliant (a : Rule50MagistratesCivilAppealPre2026) : Prop :=
  (a.appellantAppliesForHearingWithinFortyDays ∨
    a.respondentAppliesBeforeSixtyDayExpiry) ∧ a.noticeToAllParties ∧
    (a.registrarAssignsDateAtLeastFortyDaysAfterApplication ∨
      a.allPartiesConsentToEarlierHearing) ∧
    a.partiesAndMagistratesClerkNotifiedAtLeastTwentyDays

def Rule50Pre2026RecordCompliant (a : Rule50MagistratesCivilAppealPre2026) : Prop :=
  a.twoRecordCopiesLodged ∧ a.recordCompleteAndCertified ∧
    a.recordServedOnOtherPartiesAtLeastFifteenDays

theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days
    (a : Rule50MagistratesCivilAppealPre2026)
    (h : Rule50Pre2026AppealProsecutionCompliant a)
    (hnotprosecuted : ¬ a.appealProsecutedWithinSixtyDays)
    (hnoted : a.appealNoted) :
    a.appealLapsed := by
  rcases (h hnoted).1 with hprosecuted | hlapsed
  · exact False.elim (hnotprosecuted hprosecuted.1)
  · exact hlapsed.2

structure Rule51MagistratesCriminalAppealPre2026 where
  convictedPersonAppealsConvictionSentenceOrOrder : Prop
  prosecutorAppealsDismissalOrOtherDecision : Prop
  directorOfPublicProsecutionsSetsDown : Prop
  registrarSetsDown : Prop
  noticeGivenToAppellantOrLegalRepresentative : Prop
  hearingDayAppointedByJudgePresident : Prop
  registeredPostToLastFurnishedAddress : Prop
  appellantRepresentedByLegalRepresentative : Prop
  appellantOrRepresentativeEnsuresRecordBeforeCourt : Prop
  unrepresentedAppellantDppEnsuresRecordBeforeCourt : Prop
  writtenArgumentWithinRegistrarTime : Prop
  writtenArgumentReferencesRecordAndAuthorities : Prop
  fourArgumentCopiesFiled : Prop
  daysNoticeBeforeSection309CHearing : Nat
  shorterNoticeAgreedByAppellantOrRepresentative : Prop
  shorterNoticeAgreedByDppOrDesignatedPerson : Prop
  noticeSubstantiallyForm25 : Prop
  receiptRecordedOrRegisteredPostUsed : Prop

def Rule51Pre2026CriminalAppealSetDownCompliant (a : Rule51MagistratesCriminalAppealPre2026) : Prop :=
  (a.convictedPersonAppealsConvictionSentenceOrOrder ∨
    a.prosecutorAppealsDismissalOrOtherDecision) ∧
    (a.directorOfPublicProsecutionsSetsDown ∨ a.registrarSetsDown) ∧
    a.noticeGivenToAppellantOrLegalRepresentative ∧
    a.hearingDayAppointedByJudgePresident

def Rule51Pre2026RecordResponsibilityCompliant (a : Rule51MagistratesCriminalAppealPre2026) : Prop :=
  (a.appellantRepresentedByLegalRepresentative →
    a.appellantOrRepresentativeEnsuresRecordBeforeCourt) ∧
  (¬ a.appellantRepresentedByLegalRepresentative →
    a.unrepresentedAppellantDppEnsuresRecordBeforeCourt)

def Rule51Pre2026Section309CNoticeCompliant (a : Rule51MagistratesCriminalAppealPre2026) : Prop :=
  a.noticeSubstantiallyForm25 ∧ a.receiptRecordedOrRegisteredPostUsed ∧
    (a.daysNoticeBeforeSection309CHearing ≥ 10 ∨
      (a.shorterNoticeAgreedByAppellantOrRepresentative ∧
        a.shorterNoticeAgreedByDppOrDesignatedPerson))

theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement
    (a : Rule51MagistratesCriminalAppealPre2026)
    (h : Rule51Pre2026Section309CNoticeCompliant a)
    (hnoAgreement :
      ¬ (a.shorterNoticeAgreedByAppellantOrRepresentative ∧
        a.shorterNoticeAgreedByDppOrDesignatedPerson)) :
    a.daysNoticeBeforeSection309CHearing ≥ 10 := by
  rcases h.2.2 with htime | hagreed
  · exact htime
  · exact False.elim (hnoAgreement hagreed)

theorem rule51_pre2026_setdown_requires_judge_president_day_and_notice
    (a : Rule51MagistratesCriminalAppealPre2026)
    (h : Rule51Pre2026CriminalAppealSetDownCompliant a) :
    (a.convictedPersonAppealsConvictionSentenceOrOrder ∨
      a.prosecutorAppealsDismissalOrOtherDecision) ∧
    (a.directorOfPublicProsecutionsSetsDown ∨ a.registrarSetsDown) ∧
    a.noticeGivenToAppellantOrLegalRepresentative ∧
    a.hearingDayAppointedByJudgePresident :=
  h

theorem rule51_pre2026_record_responsibility_is_representation_sensitive
    (a : Rule51MagistratesCriminalAppealPre2026)
    (h : Rule51Pre2026RecordResponsibilityCompliant a) :
    (a.appellantRepresentedByLegalRepresentative →
      a.appellantOrRepresentativeEnsuresRecordBeforeCourt) ∧
    (¬ a.appellantRepresentedByLegalRepresentative →
      a.unrepresentedAppellantDppEnsuresRecordBeforeCourt) :=
  h

structure Rule52SupremeCourtAppealRecordPre2026 where
  appealOrReservedQuestionUnderSections316To319 : Prop
  registrarLodgesSixCopiesWithSupremeCourtOfAppeal : Prop
  oneCopyCertifiedByTrialCourtRegistrar : Prop
  stateReceivesNecessaryCopies : Prop
  appellantAndStateAgreeToAbbreviatedRecord : Prop
  abbreviatedRecordCopiesCertified : Prop
  supremeCourtMayRequireWholeRecord : Prop
  appellantPaysCopyFeesOrIsUnableThroughPoverty : Prop
  povertyDeterminedByTrialCourtRegistrar : Prop
  registrarDecisionOnPovertyFinal : Prop

def Rule52Pre2026RecordTransmissionCompliant (r : Rule52SupremeCourtAppealRecordPre2026) : Prop :=
  r.appealOrReservedQuestionUnderSections316To319 ∧
    r.registrarLodgesSixCopiesWithSupremeCourtOfAppeal ∧
    r.oneCopyCertifiedByTrialCourtRegistrar ∧ r.stateReceivesNecessaryCopies ∧
    (r.appellantAndStateAgreeToAbbreviatedRecord →
      r.abbreviatedRecordCopiesCertified) ∧
    r.appellantPaysCopyFeesOrIsUnableThroughPoverty ∧
    (r.appellantPaysCopyFeesOrIsUnableThroughPoverty →
      (r.povertyDeterminedByTrialCourtRegistrar ∧ r.registrarDecisionOnPovertyFinal))

theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement
    (r : Rule52SupremeCourtAppealRecordPre2026)
    (h : Rule52Pre2026RecordTransmissionCompliant r)
    (habbreviated : r.appellantAndStateAgreeToAbbreviatedRecord) :
    r.abbreviatedRecordCopiesCertified :=
  (h.2.2.2.2.1 habbreviated)



/-! ## Rules 55–58 — circuit criminal process, curatorship and interpleader -/

inductive Rule55SummonsIssuer
  | provincialDivisionRegistrar
  | circuitCourtRegistrar
  | magistratesCourtClerkOfDistrict
  | clerkToJudgeInCircuitCourt
  deriving DecidableEq, Repr

structure Rule55CircuitCourtProcess where
  processSummonsAccusedOrWitness : Prop
  summonsIssuer : Rule55SummonsIssuer
  circuitRegistrarAtPlaceOfSitting : Prop
  processForAttorneyGeneralOrDeputyAsWitness : Prop
  processMayBeIssuedRegardlessOfCourtDateAppointment : Prop
  processDatedOnIssue : Prop
  processSignedByIssuingOfficer : Prop
  processEndorsedByPersonSuingItOut : Prop
  processDirectedToSheriff : Prop
  arrestAndBailProcess : Prop
  arrestProcessIssuedByMagistrateOrJudge : Prop
  circuitCourtClosed : Prop
  circuitRegistrarTransmitsExecutionWarrantList : Prop
  executionProcessRequiredAfterRecordsDeposited : Prop
  circuitRecordsDepositedWithProvincialRegistrar : Prop
  provincialDivisionMayIssueExecutionProcessToParty : Prop
  unpaidContemptFine : Prop
  fineParticularsAndWarrantDeliveredToSheriff : Prop
  circuitCourtClosedInCircuitTown : Prop
  circuitRegistrarReturnsFineRegisterToProvincialRegistrar : Prop
  fineReturnTransmittedImmediatelyOnClosing : Prop
  fineReturnCoversAllFinesDuringSitting : Prop
  fineReturnIncludesPartyNames : Prop
  fineReturnIncludesFineAmounts : Prop
  fineReturnIncludesDateImposed : Prop
  fineReturnIncludesDateWarrantDelivered : Prop
  fineReturnIncludesRemissionExtent : Prop
  fineReturnIncludesPaidWithoutWarrantStatus : Prop
  circuitDistrictComprisesMultipleMagisterialDistricts : Prop
  eachMagisterialDistrictClerkPerformsDutiesWithinOwnDistrict : Prop

def Rule55SummonsIssuerAuthorised (p : Rule55CircuitCourtProcess) : Prop :=
  match p.summonsIssuer with
  | .provincialDivisionRegistrar => True
  | .circuitCourtRegistrar => True
  | .magistratesCourtClerkOfDistrict => ¬ p.circuitRegistrarAtPlaceOfSitting
  | .clerkToJudgeInCircuitCourt => ¬ p.circuitRegistrarAtPlaceOfSitting

def Rule55ProcessDateSignatureAndDirectionCompliant
    (p : Rule55CircuitCourtProcess) : Prop :=
  p.processDatedOnIssue ∧
    p.processSignedByIssuingOfficer ∧
    p.processDirectedToSheriff

def Rule55SummonsProcessCompliant (p : Rule55CircuitCourtProcess) : Prop :=
  p.processSummonsAccusedOrWitness ∧
    Rule55SummonsIssuerAuthorised p ∧
    p.processMayBeIssuedRegardlessOfCourtDateAppointment ∧
    Rule55ProcessDateSignatureAndDirectionCompliant p ∧
    (p.processForAttorneyGeneralOrDeputyAsWitness ∨
      p.processEndorsedByPersonSuingItOut)

def Rule55ArrestProcessCompliant (p : Rule55CircuitCourtProcess) : Prop :=
  p.arrestAndBailProcess →
    (p.arrestProcessIssuedByMagistrateOrJudge ∧
      Rule55ProcessDateSignatureAndDirectionCompliant p ∧
      p.processEndorsedByPersonSuingItOut)

def Rule55WarrantListTransmissionCompliant
    (p : Rule55CircuitCourtProcess) : Prop :=
  p.circuitCourtClosed → p.circuitRegistrarTransmitsExecutionWarrantList

def Rule55ProvincialExecutionProcessMayIssue
    (p : Rule55CircuitCourtProcess) : Prop :=
  p.executionProcessRequiredAfterRecordsDeposited →
    (p.circuitRecordsDepositedWithProvincialRegistrar ∧
      p.provincialDivisionMayIssueExecutionProcessToParty)

def Rule55UnpaidFineExecutionCompliant (p : Rule55CircuitCourtProcess) : Prop :=
  p.unpaidContemptFine → p.fineParticularsAndWarrantDeliveredToSheriff

def Rule55FineReturnCompliant (p : Rule55CircuitCourtProcess) : Prop :=
  p.circuitCourtClosedInCircuitTown →
    (p.circuitRegistrarReturnsFineRegisterToProvincialRegistrar ∧
      p.fineReturnTransmittedImmediatelyOnClosing ∧
      p.fineReturnCoversAllFinesDuringSitting ∧
      p.fineReturnIncludesPartyNames ∧
      p.fineReturnIncludesFineAmounts ∧
      p.fineReturnIncludesDateImposed ∧
      (p.fineParticularsAndWarrantDeliveredToSheriff →
        p.fineReturnIncludesDateWarrantDelivered) ∧
      p.fineReturnIncludesRemissionExtent ∧
      p.fineReturnIncludesPaidWithoutWarrantStatus)

def Rule55MultiDistrictClerkDutiesCompliant
    (p : Rule55CircuitCourtProcess) : Prop :=
  p.circuitDistrictComprisesMultipleMagisterialDistricts →
    p.eachMagisterialDistrictClerkPerformsDutiesWithinOwnDistrict

structure Rule56CriminalServiceAndEvidence where
  processOrDocumentUnderRule54Or55 : Prop
  policeOfficerServiceSelected : Prop
  servedBySection329PoliceOfficer : Prop
  criminalProceeding : Prop
  appliesRule39Subrules16To19And21 : Prop

def Rule56PoliceServicePermitted (s : Rule56CriminalServiceAndEvidence) : Prop :=
  s.policeOfficerServiceSelected →
    (s.processOrDocumentUnderRule54Or55 ∧ s.servedBySection329PoliceOfficer)

def Rule56Rule39EvidenceProvisionsApply (s : Rule56CriminalServiceAndEvidence) : Prop :=
  s.criminalProceeding → s.appliesRule39Subrules16To19And21

structure Rule57CuratorshipApplication where
  exParteInitialApplication : Prop
  seeksCuratorAdLitemFirst : Prop
  applicantLocusStandiSetOut : Prop
  courtJurisdictionSetOut : Prop
  patientIdentityAgeSexMeansAndHealthSetOut : Prop
  relationshipAndAssociationSetOut : Prop
  factsOfIncapacitySetOut : Prop
  proposedCuratorsIdentifiedAndWilling : Prop
  familiarWitnessEvidenceCanBeObtained : Prop
  familiarWitnessAffidavitFiled : Prop
  familiarWitnessRelatedOrInterested : Prop
  familiarWitnessRelationshipOrInterestDisclosed : Prop
  medicalPractitionerEvidenceCanBeObtained : Prop
  twoMedicalPractitionerAffidavitsFiled : Prop
  recentMedicalExaminationsAndOpinions : Prop
  medicalReportsStateObservedFacts : Prop
  medicalReportsStateNatureExtentDurationAndReasons : Prop
  medicalReportsAddressIncapacityToManageAffairs : Prop
  medicalPractitionerWithAppropriateExpertiseAvailableWherePracticable : Prop
  medicalPractitionerWithAppropriateExpertiseIncludedWherePracticable : Prop
  medicalPractitionersIndependentWherePossible : Prop
  courtAppointsCuratorAdLitemOrMakesOtherOrder : Prop
  curatorInterviewsPatientWithoutDelay : Prop
  patientInformedOfPurposeAndNature : Prop
  curatorWithholdsPurposeAndNatureFromPatient : Prop
  curatorConsultsMedicalPractitionerBeforeWithholding : Prop
  curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth : Prop
  curatorInvestigatesAndReportsToCourtAndApplicant : Prop
  masterReceivesApplicationAndReports : Prop
  masterReportsMeansSuitabilitySecurityAndAccounts : Prop
  curatorReceivesMastersReport : Prop
  finalHearingOnNoticeToCurator : Prop
  courtMayRequireApplicantPatientAndOtherPersonsToAttendAndGiveEvidenceOrInformation : Prop
  courtMakesFinalCapacityAndCuratorOrderOrDismisses : Prop
  separateCuratorsForPersonAndProperty : Prop
  curatorBonisApplicationDueToMentalOrPhysicalDisability : Prop
  subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection : Prop
  daysNoticeToCuratorAndMasterBeforeReleaseApplication : Nat
  masterReportsWithoutDelayOnReleaseApplication : Prop
  masterCommentsOnReleaseApplicationForCourt : Prop
  courtMayDeclareApplicantNoLongerOfUnsoundMindAndCapable : Prop
  courtMayOrderReleaseFromCuratorship : Prop
  courtMayDismissReleaseApplication : Prop
  courtMayAppointCuratorAdLitemForFurtherInquiry : Prop
  courtMayCallForFurtherEvidence : Prop
  courtMayPostponeToPermitFurtherEvidence : Prop
  courtMayPostponeIndefinitely : Prop
  courtMayMakeCostsOrOtherOrder : Prop

def Rule57InitialApplicationCompliant (a : Rule57CuratorshipApplication) : Prop :=
  a.exParteInitialApplication ∧ a.seeksCuratorAdLitemFirst ∧
    a.applicantLocusStandiSetOut ∧ a.courtJurisdictionSetOut ∧
    a.patientIdentityAgeSexMeansAndHealthSetOut ∧
    a.relationshipAndAssociationSetOut ∧ a.factsOfIncapacitySetOut ∧
    a.proposedCuratorsIdentifiedAndWilling

def Rule57SupportingEvidenceCompliant (a : Rule57CuratorshipApplication) : Prop :=
  (a.familiarWitnessEvidenceCanBeObtained →
    (a.familiarWitnessAffidavitFiled ∧
      (a.familiarWitnessRelatedOrInterested →
        a.familiarWitnessRelationshipOrInterestDisclosed))) ∧
  (a.medicalPractitionerEvidenceCanBeObtained →
    (a.twoMedicalPractitionerAffidavitsFiled ∧
      a.recentMedicalExaminationsAndOpinions ∧
      a.medicalReportsStateObservedFacts ∧
      a.medicalReportsStateNatureExtentDurationAndReasons ∧
      a.medicalReportsAddressIncapacityToManageAffairs ∧
      a.medicalPractitionersIndependentWherePossible)) ∧
  ((a.medicalPractitionerEvidenceCanBeObtained ∧
      a.medicalPractitionerWithAppropriateExpertiseAvailableWherePracticable) →
    a.medicalPractitionerWithAppropriateExpertiseIncludedWherePracticable)

def Rule57CuratorAndMasterReportsCompliant (a : Rule57CuratorshipApplication) : Prop :=
  a.curatorInterviewsPatientWithoutDelay ∧
    (a.patientInformedOfPurposeAndNature ∨
      (a.curatorWithholdsPurposeAndNatureFromPatient ∧
        a.curatorConsultsMedicalPractitionerBeforeWithholding ∧
        a.curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth)) ∧
    a.curatorInvestigatesAndReportsToCourtAndApplicant ∧
    a.masterReceivesApplicationAndReports ∧
    a.masterReportsMeansSuitabilitySecurityAndAccounts ∧ a.curatorReceivesMastersReport

def Rule57ReleaseApplicationCompliant (a : Rule57CuratorshipApplication) : Prop :=
  a.daysNoticeToCuratorAndMasterBeforeReleaseApplication ≥ 15 ∧
    a.masterReportsWithoutDelayOnReleaseApplication ∧
    a.masterCommentsOnReleaseApplicationForCourt


def Rule57CuratorBonisExtensionCompliant (a : Rule57CuratorshipApplication) : Prop :=
  a.curatorBonisApplicationDueToMentalOrPhysicalDisability →
    a.subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection

theorem rule57_subrule13_applies_subrules_one_to_eleven_mutatis_mutandis
    (a : Rule57CuratorshipApplication)
    (h : Rule57CuratorBonisExtensionCompliant a)
    (hApplication : a.curatorBonisApplicationDueToMentalOrPhysicalDisability) :
    a.subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection :=
  h hApplication


def Rule57ReleaseCourtPowersAvailable (a : Rule57CuratorshipApplication) : Prop :=
  a.courtMayDeclareApplicantNoLongerOfUnsoundMindAndCapable ∧
    a.courtMayOrderReleaseFromCuratorship ∧
    a.courtMayDismissReleaseApplication ∧
    a.courtMayAppointCuratorAdLitemForFurtherInquiry ∧
    a.courtMayCallForFurtherEvidence ∧
    a.courtMayPostponeToPermitFurtherEvidence ∧
    a.courtMayPostponeIndefinitely ∧
    a.courtMayMakeCostsOrOtherOrder

theorem rule57_available_medical_evidence_requires_two_recent_reports
    (a : Rule57CuratorshipApplication)
    (h : Rule57SupportingEvidenceCompliant a)
    (hPossible : a.medicalPractitionerEvidenceCanBeObtained) :
    a.twoMedicalPractitionerAffidavitsFiled ∧
      a.recentMedicalExaminationsAndOpinions ∧
      a.medicalReportsStateObservedFacts ∧
      a.medicalReportsStateNatureExtentDurationAndReasons ∧
      a.medicalReportsAddressIncapacityToManageAffairs ∧
      a.medicalPractitionersIndependentWherePossible :=
  h.2.1 hPossible

theorem rule57_release_requires_at_least_fifteen_days_notice_to_curator_and_master
    (a : Rule57CuratorshipApplication)
    (h : Rule57ReleaseApplicationCompliant a) :
    a.daysNoticeToCuratorAndMasterBeforeReleaseApplication ≥ 15 :=
  h.1

theorem rule57_release_master_reports_without_delay_and_comments_to_court
    (a : Rule57CuratorshipApplication)
    (h : Rule57ReleaseApplicationCompliant a) :
    a.masterReportsWithoutDelayOnReleaseApplication ∧
      a.masterCommentsOnReleaseApplicationForCourt :=
  ⟨h.2.1, h.2.2⟩

def rule57CuratorshipFixture : Rule57CuratorshipApplication :=
  { exParteInitialApplication := False
    seeksCuratorAdLitemFirst := False
    applicantLocusStandiSetOut := False
    courtJurisdictionSetOut := False
    patientIdentityAgeSexMeansAndHealthSetOut := False
    relationshipAndAssociationSetOut := False
    factsOfIncapacitySetOut := False
    proposedCuratorsIdentifiedAndWilling := False
    familiarWitnessEvidenceCanBeObtained := False
    familiarWitnessAffidavitFiled := False
    familiarWitnessRelatedOrInterested := False
    familiarWitnessRelationshipOrInterestDisclosed := False
    medicalPractitionerEvidenceCanBeObtained := False
    twoMedicalPractitionerAffidavitsFiled := False
    recentMedicalExaminationsAndOpinions := False
    medicalReportsStateObservedFacts := False
    medicalReportsStateNatureExtentDurationAndReasons := False
    medicalReportsAddressIncapacityToManageAffairs := False
    medicalPractitionerWithAppropriateExpertiseAvailableWherePracticable := False
    medicalPractitionerWithAppropriateExpertiseIncludedWherePracticable := False
    medicalPractitionersIndependentWherePossible := False
    courtAppointsCuratorAdLitemOrMakesOtherOrder := False
    curatorInterviewsPatientWithoutDelay := False
    patientInformedOfPurposeAndNature := False
    curatorWithholdsPurposeAndNatureFromPatient := False
    curatorConsultsMedicalPractitionerBeforeWithholding := False
    curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth := False
    curatorInvestigatesAndReportsToCourtAndApplicant := False
    masterReceivesApplicationAndReports := False
    masterReportsMeansSuitabilitySecurityAndAccounts := False
    curatorReceivesMastersReport := False
    finalHearingOnNoticeToCurator := False
    courtMayRequireApplicantPatientAndOtherPersonsToAttendAndGiveEvidenceOrInformation := False
    courtMakesFinalCapacityAndCuratorOrderOrDismisses := False
    separateCuratorsForPersonAndProperty := False
    curatorBonisApplicationDueToMentalOrPhysicalDisability := False
    subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection := False
    daysNoticeToCuratorAndMasterBeforeReleaseApplication := 0
    masterReportsWithoutDelayOnReleaseApplication := False
    masterCommentsOnReleaseApplicationForCourt := False
    courtMayDeclareApplicantNoLongerOfUnsoundMindAndCapable := False
    courtMayOrderReleaseFromCuratorship := False
    courtMayDismissReleaseApplication := False
    courtMayAppointCuratorAdLitemForFurtherInquiry := False
    courtMayCallForFurtherEvidence := False
    courtMayPostponeToPermitFurtherEvidence := False
    courtMayPostponeIndefinitely := False
    courtMayMakeCostsOrOtherOrder := False }


/-! Rule 57(3): "as far as possible" evidence and report-content requirements. -/

example : Rule57SupportingEvidenceCompliant rule57CuratorshipFixture := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

example : Rule57SupportingEvidenceCompliant
    { rule57CuratorshipFixture with
      familiarWitnessEvidenceCanBeObtained := True
      familiarWitnessAffidavitFiled := True } := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

example : Rule57SupportingEvidenceCompliant
    { rule57CuratorshipFixture with
      familiarWitnessEvidenceCanBeObtained := True
      familiarWitnessAffidavitFiled := True
      familiarWitnessRelatedOrInterested := True
      familiarWitnessRelationshipOrInterestDisclosed := True } := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

example : ¬ Rule57SupportingEvidenceCompliant
    { rule57CuratorshipFixture with
      familiarWitnessEvidenceCanBeObtained := True
      familiarWitnessAffidavitFiled := True
      familiarWitnessRelatedOrInterested := True
      familiarWitnessRelationshipOrInterestDisclosed := False } := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

example : Rule57SupportingEvidenceCompliant
    { rule57CuratorshipFixture with
      medicalPractitionerEvidenceCanBeObtained := True
      twoMedicalPractitionerAffidavitsFiled := True
      recentMedicalExaminationsAndOpinions := True
      medicalReportsStateObservedFacts := True
      medicalReportsStateNatureExtentDurationAndReasons := True
      medicalReportsAddressIncapacityToManageAffairs := True
      medicalPractitionersIndependentWherePossible := True
      medicalPractitionerWithAppropriateExpertiseAvailableWherePracticable := True
      medicalPractitionerWithAppropriateExpertiseIncludedWherePracticable := True } := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

example : ¬ Rule57SupportingEvidenceCompliant
    { rule57CuratorshipFixture with
      medicalPractitionerEvidenceCanBeObtained := True
      twoMedicalPractitionerAffidavitsFiled := True
      recentMedicalExaminationsAndOpinions := True
      medicalReportsStateObservedFacts := True
      medicalReportsStateNatureExtentDurationAndReasons := True
      medicalReportsAddressIncapacityToManageAffairs := True
      medicalPractitionersIndependentWherePossible := True
      medicalPractitionerWithAppropriateExpertiseAvailableWherePracticable := True
      medicalPractitionerWithAppropriateExpertiseIncludedWherePracticable := False } := by
  simp [Rule57SupportingEvidenceCompliant, rule57CuratorshipFixture]

/-! Rule 57(5): withholding information requires prior medical consultation
    and a satisfaction that disclosure would be detrimental to health. -/

example : Rule57CuratorAndMasterReportsCompliant
    { rule57CuratorshipFixture with
      curatorInterviewsPatientWithoutDelay := True
      patientInformedOfPurposeAndNature := True
      curatorInvestigatesAndReportsToCourtAndApplicant := True
      masterReceivesApplicationAndReports := True
      masterReportsMeansSuitabilitySecurityAndAccounts := True
      curatorReceivesMastersReport := True } := by
  simp [Rule57CuratorAndMasterReportsCompliant, rule57CuratorshipFixture]

example : Rule57CuratorAndMasterReportsCompliant
    { rule57CuratorshipFixture with
      curatorInterviewsPatientWithoutDelay := True
      curatorWithholdsPurposeAndNatureFromPatient := True
      curatorConsultsMedicalPractitionerBeforeWithholding := True
      curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth := True
      curatorInvestigatesAndReportsToCourtAndApplicant := True
      masterReceivesApplicationAndReports := True
      masterReportsMeansSuitabilitySecurityAndAccounts := True
      curatorReceivesMastersReport := True } := by
  simp [Rule57CuratorAndMasterReportsCompliant, rule57CuratorshipFixture]

example : ¬ Rule57CuratorAndMasterReportsCompliant
    { rule57CuratorshipFixture with
      curatorInterviewsPatientWithoutDelay := True
      curatorWithholdsPurposeAndNatureFromPatient := True
      curatorConsultsMedicalPractitionerBeforeWithholding := False
      curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth := True
      curatorInvestigatesAndReportsToCourtAndApplicant := True
      masterReceivesApplicationAndReports := True
      masterReportsMeansSuitabilitySecurityAndAccounts := True
      curatorReceivesMastersReport := True } := by
  simp [Rule57CuratorAndMasterReportsCompliant, rule57CuratorshipFixture]

example : ¬ Rule57CuratorAndMasterReportsCompliant
    { rule57CuratorshipFixture with
      curatorInterviewsPatientWithoutDelay := True
      curatorWithholdsPurposeAndNatureFromPatient := True
      curatorConsultsMedicalPractitionerBeforeWithholding := True
      curatorSatisfiedDisclosureWouldBeDetrimentalToPatientHealth := False
      curatorInvestigatesAndReportsToCourtAndApplicant := True
      masterReceivesApplicationAndReports := True
      masterReportsMeansSuitabilitySecurityAndAccounts := True
      curatorReceivesMastersReport := True } := by
  simp [Rule57CuratorAndMasterReportsCompliant, rule57CuratorshipFixture]



example : Rule57InitialApplicationCompliant
    { rule57CuratorshipFixture with
      exParteInitialApplication := True
      seeksCuratorAdLitemFirst := True
      applicantLocusStandiSetOut := True
      courtJurisdictionSetOut := True
      patientIdentityAgeSexMeansAndHealthSetOut := True
      relationshipAndAssociationSetOut := True
      factsOfIncapacitySetOut := True
      proposedCuratorsIdentifiedAndWilling := True } := by
  simp [Rule57InitialApplicationCompliant, rule57CuratorshipFixture]

example : ¬ Rule57InitialApplicationCompliant
    { rule57CuratorshipFixture with
      exParteInitialApplication := False
      seeksCuratorAdLitemFirst := True
      applicantLocusStandiSetOut := True
      courtJurisdictionSetOut := True
      patientIdentityAgeSexMeansAndHealthSetOut := True
      relationshipAndAssociationSetOut := True
      factsOfIncapacitySetOut := True
      proposedCuratorsIdentifiedAndWilling := True } := by
  simp [Rule57InitialApplicationCompliant, rule57CuratorshipFixture]

example : Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 15
      masterReportsWithoutDelayOnReleaseApplication := True
      masterCommentsOnReleaseApplicationForCourt := True } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

example : ¬ Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 14
      masterReportsWithoutDelayOnReleaseApplication := True
      masterCommentsOnReleaseApplicationForCourt := True } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

structure Rule57APOCAApplication where
  applicationUnderPOCASections28_30_2Or47ReadWith42 : Prop
  appointmentVariationRescissionOrDischarge : Prop
  broughtUnderRule6AndFirstScheduleForms : Prop
  curatorAppointmentMayBeCombinedWithPreservationOrRestraintRelief : Prop
  interlocutoryOrderNeeded : Prop
  interlocutoryApplicationOnRule6_11Notice : Prop
  statutoryProvisionIdentified : Prop
  groundsAndCuratorFunctionsParticularised : Prop
  affectedPersonAndPropertyIdentified : Prop
  curatorIdentityPowersAndDutiesParticularised : Prop
  dischargeVariationOrRescissionGroundsParticularised : Prop
  draftOrderAttached : Prop
  courtConfirmsOrVariesCuratorPowers : Prop
  courtMayDirectServiceJoinderOrFurtherEvidence : Prop

def Rule57APOCAApplicationCompliant (a : Rule57APOCAApplication) : Prop :=
  a.applicationUnderPOCASections28_30_2Or47ReadWith42 ∧
    a.appointmentVariationRescissionOrDischarge ∧
    a.broughtUnderRule6AndFirstScheduleForms ∧
    a.statutoryProvisionIdentified ∧ a.groundsAndCuratorFunctionsParticularised ∧
    a.affectedPersonAndPropertyIdentified ∧
    a.curatorIdentityPowersAndDutiesParticularised ∧
    a.dischargeVariationOrRescissionGroundsParticularised ∧ a.draftOrderAttached

def Rule57AInterlocutoryApplicationCompliant (a : Rule57APOCAApplication) : Prop :=
  a.interlocutoryOrderNeeded → a.interlocutoryApplicationOnRule6_11Notice

structure Rule58Interpleader where
  applicantUnderLiabilityOrExpectsToBeSued : Prop
  twoOrMoreClaimantsMakeAdverseClaimsInRespectOfLiability : Prop
  applicantMayDeliverInterpleaderNotice : Prop
  interpleaderNoticeDelivered : Prop
  propertyAttachedInExecution : Prop
  sheriffActsAsApplicantForExecutionDispute : Prop
  executionCreditorActsAsClaimant : Prop
  claimsRelateToMoney : Prop
  claimsRelateToDeliverableThing : Prop
  claimsRelateToImmovableProperty : Prop
  moneyPaidToRegistrar : Prop
  registrarHoldsMoneyUntilClaimsDecided : Prop
  deliverableThingTenderedToRegistrar : Prop
  registrarDirectsStepsToSecureDeliverableThing : Prop
  applicantTakesRegistrarDirectedStepsToSecureThing : Prop
  immovableTitleDeedsAvailableToApplicant : Prop
  immovableTitleDeedsLodgedIfAvailable : Prop
  undertakingToSignTransferDocuments : Prop
  noticeStatesNatureOfLiabilityOrPropertyOrClaim : Prop
  noticeCallsClaimantsToDeliverParticularsByStatedTime : Prop
  noticeStatesFurtherCourtApplicationDate : Prop
  noticeStatesApplicantWillApplyForLiabilityOrClaimValidityDecision : Prop
  claimantsGivenAtLeastFifteenDaysToDeliverParticulars : Prop
  courtApplicationDateAtLeastFifteenDaysAfterClaimsDue : Prop
  applicantAffidavitDeliveredWithInterpleaderNotice : Prop
  applicantAffidavitClaimsNoInterestBeyondCosts : Prop
  applicantAffidavitDeniesCollusion : Prop
  applicantUndertakesToAbideByCourtDirections : Prop
  claimantNoticeAndAffidavitDulyDelivered : Prop
  claimantDeliversParticulars : Prop
  claimantDeliversParticularsInTime : Prop
  claimantAppearsToSupportClaim : Prop
  claimantServiceAddressWithin25Kilometres : Prop
  claimantServiceAddressSpecifiedSimultaneouslyWithParticulars : Prop
  claimantEmailAddressAvailable : Prop
  claimantEmailAddressSpecified : Prop
  serviceAcceptedAtClaimantPhysicalAddress : Prop
  serviceAcceptedAtClaimantEmailAddress : Prop
  courtMayBarClaimantAndPersonsClaimingUnderClaimant : Prop
  barOperatesAsAgainstApplicant : Prop
  courtMayAdjudicateClaimAfterEvidence : Prop
  actionAlreadyCommencedInRespectOfSubjectMatter : Prop
  courtMayJoinClaimantAsDefendantInExistingAction : Prop
  courtMayStateSpecialCase : Prop
  courtMayDismissIfImproper : Prop
  courtMayMakeCostsAndExpensesOrder : Prop
  interpleaderNoticeIssuedByDefendant : Prop
  actionStayedPendingInterpleader : Prop
  otherPartyToActionAppliesForDifferentStayOrder : Prop
  courtOrdersOtherwiseOnApplication : Prop

def Rule58InterpleaderNoticePower (i : Rule58Interpleader) : Prop :=
  i.applicantMayDeliverInterpleaderNotice →
    (i.applicantUnderLiabilityOrExpectsToBeSued ∧
      i.twoOrMoreClaimantsMakeAdverseClaimsInRespectOfLiability)

def Rule58ExecutionInterpleaderRolesCompliant
    (i : Rule58Interpleader) : Prop :=
  i.propertyAttachedInExecution →
    (i.sheriffActsAsApplicantForExecutionDispute ∧
      i.executionCreditorActsAsClaimant)

def Rule58SubjectMatterSecured (i : Rule58Interpleader) : Prop :=
  i.interpleaderNoticeDelivered →
    ((i.claimsRelateToMoney →
        (i.moneyPaidToRegistrar ∧ i.registrarHoldsMoneyUntilClaimsDecided)) ∧
      (i.claimsRelateToDeliverableThing →
        (i.deliverableThingTenderedToRegistrar ∨
          (i.registrarDirectsStepsToSecureDeliverableThing ∧
            i.applicantTakesRegistrarDirectedStepsToSecureThing))) ∧
      (i.claimsRelateToImmovableProperty →
        ((i.immovableTitleDeedsAvailableToApplicant →
            i.immovableTitleDeedsLodgedIfAvailable) ∧
          i.undertakingToSignTransferDocuments)))

def Rule58NoticeAndAffidavitCompliant (i : Rule58Interpleader) : Prop :=
  i.interpleaderNoticeDelivered →
    (i.noticeStatesNatureOfLiabilityOrPropertyOrClaim ∧
      i.noticeCallsClaimantsToDeliverParticularsByStatedTime ∧
      i.noticeStatesFurtherCourtApplicationDate ∧
      i.noticeStatesApplicantWillApplyForLiabilityOrClaimValidityDecision ∧
      i.claimantsGivenAtLeastFifteenDaysToDeliverParticulars ∧
      i.courtApplicationDateAtLeastFifteenDaysAfterClaimsDue ∧
      i.applicantAffidavitDeliveredWithInterpleaderNotice ∧
      i.applicantAffidavitClaimsNoInterestBeyondCosts ∧
      i.applicantAffidavitDeniesCollusion ∧
      i.applicantUndertakesToAbideByCourtDirections)

def Rule58ClaimantServiceDetailsCompliant (i : Rule58Interpleader) : Prop :=
  i.claimantDeliversParticulars →
    (i.claimantServiceAddressWithin25Kilometres ∧
      i.claimantServiceAddressSpecifiedSimultaneouslyWithParticulars ∧
      (i.claimantEmailAddressAvailable →
        (i.claimantEmailAddressSpecified ∧
          i.serviceAcceptedAtClaimantEmailAddress)) ∧
      i.serviceAcceptedAtClaimantPhysicalAddress)

def Rule58ClaimantDefaultRemedy (i : Rule58Interpleader) : Prop :=
  (i.courtMayBarClaimantAndPersonsClaimingUnderClaimant ∧
    i.barOperatesAsAgainstApplicant) →
      (i.claimantNoticeAndAffidavitDulyDelivered ∧
        (¬ (i.claimantDeliversParticulars ∧ i.claimantDeliversParticularsInTime) ∨
          (i.claimantDeliversParticulars ∧
            ¬ i.claimantAppearsToSupportClaim)))

def Rule58CourtPowersAndStay (i : Rule58Interpleader) : Prop :=
  (i.courtMayAdjudicateClaimAfterEvidence →
    (i.claimantDeliversParticulars ∧ i.claimantAppearsToSupportClaim)) ∧
  (i.courtMayJoinClaimantAsDefendantInExistingAction →
    (i.claimantDeliversParticulars ∧ i.claimantAppearsToSupportClaim ∧
      i.actionAlreadyCommencedInRespectOfSubjectMatter)) ∧
  (i.courtMayStateSpecialCase →
    (i.claimantDeliversParticulars ∧ i.claimantAppearsToSupportClaim)) ∧
  (i.courtMayDismissIfImproper →
    (i.claimantDeliversParticulars ∧ i.claimantAppearsToSupportClaim)) ∧
  (i.courtMayMakeCostsAndExpensesOrder →
    (i.claimantDeliversParticulars ∧ i.claimantAppearsToSupportClaim)) ∧
  (i.courtOrdersOtherwiseOnApplication →
    i.otherPartyToActionAppliesForDifferentStayOrder) ∧
  (i.interpleaderNoticeIssuedByDefendant →
    (i.actionStayedPendingInterpleader ∨
      i.courtOrdersOtherwiseOnApplication))

theorem rule58_claimant_particulars_minimum_period_is_fifteen_days
    (i : Rule58Interpleader)
    (h : Rule58NoticeAndAffidavitCompliant i)
    (hNotice : i.interpleaderNoticeDelivered) :
    i.claimantsGivenAtLeastFifteenDaysToDeliverParticulars :=
  by
    rcases h hNotice with ⟨_, _, _, _, h15, _, _, _, _, _⟩
    exact h15

theorem rule58_execution_interpleader_treats_sheriff_as_applicant
    (i : Rule58Interpleader)
    (h : Rule58ExecutionInterpleaderRolesCompliant i)
    (hAttached : i.propertyAttachedInExecution) :
    i.sheriffActsAsApplicantForExecutionDispute ∧
      i.executionCreditorActsAsClaimant :=
  h hAttached

def rule58InterpleaderFixture : Rule58Interpleader :=
  { applicantUnderLiabilityOrExpectsToBeSued := True
    twoOrMoreClaimantsMakeAdverseClaimsInRespectOfLiability := True
    applicantMayDeliverInterpleaderNotice := True
    interpleaderNoticeDelivered := True
    propertyAttachedInExecution := True
    sheriffActsAsApplicantForExecutionDispute := True
    executionCreditorActsAsClaimant := True
    claimsRelateToMoney := True
    claimsRelateToDeliverableThing := True
    claimsRelateToImmovableProperty := True
    moneyPaidToRegistrar := True
    registrarHoldsMoneyUntilClaimsDecided := True
    deliverableThingTenderedToRegistrar := True
    registrarDirectsStepsToSecureDeliverableThing := False
    applicantTakesRegistrarDirectedStepsToSecureThing := False
    immovableTitleDeedsAvailableToApplicant := True
    immovableTitleDeedsLodgedIfAvailable := True
    undertakingToSignTransferDocuments := True
    noticeStatesNatureOfLiabilityOrPropertyOrClaim := True
    noticeCallsClaimantsToDeliverParticularsByStatedTime := True
    noticeStatesFurtherCourtApplicationDate := True
    noticeStatesApplicantWillApplyForLiabilityOrClaimValidityDecision := True
    claimantsGivenAtLeastFifteenDaysToDeliverParticulars := True
    courtApplicationDateAtLeastFifteenDaysAfterClaimsDue := True
    applicantAffidavitDeliveredWithInterpleaderNotice := True
    applicantAffidavitClaimsNoInterestBeyondCosts := True
    applicantAffidavitDeniesCollusion := True
    applicantUndertakesToAbideByCourtDirections := True
    claimantNoticeAndAffidavitDulyDelivered := True
    claimantDeliversParticulars := True
    claimantDeliversParticularsInTime := True
    claimantAppearsToSupportClaim := True
    claimantServiceAddressWithin25Kilometres := True
    claimantServiceAddressSpecifiedSimultaneouslyWithParticulars := True
    claimantEmailAddressAvailable := True
    claimantEmailAddressSpecified := True
    serviceAcceptedAtClaimantPhysicalAddress := True
    serviceAcceptedAtClaimantEmailAddress := True
    courtMayBarClaimantAndPersonsClaimingUnderClaimant := True
    barOperatesAsAgainstApplicant := True
    courtMayAdjudicateClaimAfterEvidence := True
    actionAlreadyCommencedInRespectOfSubjectMatter := True
    courtMayJoinClaimantAsDefendantInExistingAction := True
    courtMayStateSpecialCase := True
    courtMayDismissIfImproper := True
    courtMayMakeCostsAndExpensesOrder := True
    interpleaderNoticeIssuedByDefendant := True
    actionStayedPendingInterpleader := True
    otherPartyToActionAppliesForDifferentStayOrder := False
    courtOrdersOtherwiseOnApplication := False }

example : Rule58InterpleaderNoticePower rule58InterpleaderFixture := by
  simp [Rule58InterpleaderNoticePower, rule58InterpleaderFixture]

example : ¬ Rule58InterpleaderNoticePower
    { rule58InterpleaderFixture with
      applicantUnderLiabilityOrExpectsToBeSued := False
      applicantMayDeliverInterpleaderNotice := True } := by
  simp [Rule58InterpleaderNoticePower, rule58InterpleaderFixture]

example : ¬ Rule58InterpleaderNoticePower
    { rule58InterpleaderFixture with
      twoOrMoreClaimantsMakeAdverseClaimsInRespectOfLiability := False
      applicantMayDeliverInterpleaderNotice := True } := by
  simp [Rule58InterpleaderNoticePower, rule58InterpleaderFixture]

example : Rule58SubjectMatterSecured
    { rule58InterpleaderFixture with
      deliverableThingTenderedToRegistrar := False
      registrarDirectsStepsToSecureDeliverableThing := True
      applicantTakesRegistrarDirectedStepsToSecureThing := True } := by
  simp [Rule58SubjectMatterSecured, rule58InterpleaderFixture]

example : ¬ Rule58SubjectMatterSecured
    { rule58InterpleaderFixture with
      deliverableThingTenderedToRegistrar := False
      registrarDirectsStepsToSecureDeliverableThing := True
      applicantTakesRegistrarDirectedStepsToSecureThing := False } := by
  simp [Rule58SubjectMatterSecured, rule58InterpleaderFixture]

example : ¬ Rule58SubjectMatterSecured
    { rule58InterpleaderFixture with
      deliverableThingTenderedToRegistrar := False
      registrarDirectsStepsToSecureDeliverableThing := False
      applicantTakesRegistrarDirectedStepsToSecureThing := True } := by
  simp [Rule58SubjectMatterSecured, rule58InterpleaderFixture]

example : Rule58ClaimantDefaultRemedy
    { rule58InterpleaderFixture with
      claimantDeliversParticularsInTime := False
      courtMayBarClaimantAndPersonsClaimingUnderClaimant := True } := by
  simp [Rule58ClaimantDefaultRemedy, rule58InterpleaderFixture]

example : Rule58ClaimantDefaultRemedy
    { rule58InterpleaderFixture with
      claimantDeliversParticulars := True
      claimantDeliversParticularsInTime := True
      claimantAppearsToSupportClaim := False
      courtMayBarClaimantAndPersonsClaimingUnderClaimant := True } := by
  simp [Rule58ClaimantDefaultRemedy, rule58InterpleaderFixture]

example : ¬ Rule58ClaimantDefaultRemedy
    { rule58InterpleaderFixture with
      claimantNoticeAndAffidavitDulyDelivered := False
      claimantDeliversParticularsInTime := False
      courtMayBarClaimantAndPersonsClaimingUnderClaimant := True } := by
  simp [Rule58ClaimantDefaultRemedy, rule58InterpleaderFixture]

example : Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      claimantDeliversParticulars := False
      claimantAppearsToSupportClaim := False
      courtMayAdjudicateClaimAfterEvidence := False
      courtMayJoinClaimantAsDefendantInExistingAction := False
      courtMayStateSpecialCase := False
      courtMayDismissIfImproper := False
      courtMayMakeCostsAndExpensesOrder := False } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]

example : ¬ Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      claimantDeliversParticulars := False
      claimantAppearsToSupportClaim := False
      courtMayAdjudicateClaimAfterEvidence := True } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]

example : ¬ Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      interpleaderNoticeIssuedByDefendant := True
      actionStayedPendingInterpleader := False
      otherPartyToActionAppliesForDifferentStayOrder := False
      courtOrdersOtherwiseOnApplication := False } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]

example : ¬ Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      interpleaderNoticeIssuedByDefendant := True
      actionStayedPendingInterpleader := False
      otherPartyToActionAppliesForDifferentStayOrder := False
      courtOrdersOtherwiseOnApplication := True } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]

example : Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      interpleaderNoticeIssuedByDefendant := True
      actionStayedPendingInterpleader := False
      otherPartyToActionAppliesForDifferentStayOrder := True
      courtOrdersOtherwiseOnApplication := True } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]

example : ¬ Rule58ClaimantServiceDetailsCompliant
    { rule58InterpleaderFixture with
      serviceAcceptedAtClaimantPhysicalAddress := False } := by
  simp [Rule58ClaimantServiceDetailsCompliant, rule58InterpleaderFixture]

example : ¬ Rule58ClaimantServiceDetailsCompliant
    { rule58InterpleaderFixture with
      claimantEmailAddressAvailable := True
      serviceAcceptedAtClaimantEmailAddress := False } := by
  simp [Rule58ClaimantServiceDetailsCompliant, rule58InterpleaderFixture]

example : Rule58ClaimantServiceDetailsCompliant
    { rule58InterpleaderFixture with
      claimantEmailAddressAvailable := False
      claimantEmailAddressSpecified := False
      serviceAcceptedAtClaimantEmailAddress := False } := by
  simp [Rule58ClaimantServiceDetailsCompliant, rule58InterpleaderFixture]

example : ¬ Rule58SubjectMatterSecured
    { rule58InterpleaderFixture with
      claimsRelateToMoney := True
      moneyPaidToRegistrar := True
      registrarHoldsMoneyUntilClaimsDecided := False } := by
  simp [Rule58SubjectMatterSecured, rule58InterpleaderFixture]

example : ¬ Rule58NoticeAndAffidavitCompliant
    { rule58InterpleaderFixture with
      applicantAffidavitDeliveredWithInterpleaderNotice := False } := by
  simp [Rule58NoticeAndAffidavitCompliant, rule58InterpleaderFixture]

example : Rule58ClaimantDefaultRemedy
    { rule58InterpleaderFixture with
      claimantDeliversParticulars := False
      claimantDeliversParticularsInTime := True
      courtMayBarClaimantAndPersonsClaimingUnderClaimant := True } := by
  simp [Rule58ClaimantDefaultRemedy, rule58InterpleaderFixture]

example : ¬ Rule58ClaimantDefaultRemedy
    { rule58InterpleaderFixture with
      claimantNoticeAndAffidavitDulyDelivered := False
      claimantDeliversParticularsInTime := False
      courtMayBarClaimantAndPersonsClaimingUnderClaimant := True } := by
  simp [Rule58ClaimantDefaultRemedy, rule58InterpleaderFixture]

example : ¬ Rule58CourtPowersAndStay
    { rule58InterpleaderFixture with
      actionAlreadyCommencedInRespectOfSubjectMatter := False
      courtMayJoinClaimantAsDefendantInExistingAction := True } := by
  simp [Rule58CourtPowersAndStay, rule58InterpleaderFixture]





/-! ## Rules 63–67A — authentication, archives, commissioners, writ duration and costs -/

structure Rule63ForeignDocumentAuthentication where
  executedOutsideRepublic : Prop
  foreignDocumentForUseInRepublic : Prop
  authenticatedBySouthAfricanDiplomaticOrConsularOfficer : Prop
  authenticatedByRecognisedUkConsularOfficer : Prop
  authenticatedByForeignGovernmentAuthority : Prop
  foreignAuthorisedAuthenticatorCertified : Prop
  authenticatedByRecognisedForeignNotary : Prop
  activeServiceAndSADFCommissionedOfficer : Prop
  apostilleFromHagueConventionState : Prop
  authenticationAtForeignPlace : Prop
  authenticatorSignsAuthentication : Prop
  authenticatorSealAffixed : Prop
  authenticatorHasNoOfficialSeal : Prop
  noSealFactCertifiedUnderSignature : Prop
  courtOrPublicOfficeSatisfiedActuallySigned : Prop
  lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney : Prop
  dulySignedAndAttestedByTwoCompetentWitnesses : Prop

def Rule63RecognisedAuthenticationRoute (d : Rule63ForeignDocumentAuthentication) : Prop :=
  d.authenticatedBySouthAfricanDiplomaticOrConsularOfficer ∨
    d.authenticatedByRecognisedUkConsularOfficer ∨
    d.authenticatedByForeignGovernmentAuthority ∨
    d.foreignAuthorisedAuthenticatorCertified ∨
    d.authenticatedByRecognisedForeignNotary ∨
    d.activeServiceAndSADFCommissionedOfficer ∨ d.apostilleFromHagueConventionState

/-- Rule 63(4) is a discretionary acceptance power for any document shown
    to the court or public office's satisfaction to bear the purported
    signatory's actual signature. It is not a mandatory acceptance rule. -/
def Rule63CourtOrPublicOfficeAcceptancePower
    (d : Rule63ForeignDocumentAuthentication) : Prop :=
  d.courtOrPublicOfficeSatisfiedActuallySigned

def Rule63AuthenticationSufficient (d : Rule63ForeignDocumentAuthentication) : Prop :=
  d.executedOutsideRepublic ∧ d.foreignDocumentForUseInRepublic ∧
    Rule63RecognisedAuthenticationRoute d ∧
    d.authenticationAtForeignPlace ∧ d.authenticatorSignsAuthentication ∧
    (d.authenticatorSealAffixed ∨
      (d.authenticatorHasNoOfficialSeal ∧ d.noSealFactCertifiedUnderSignature))

def Rule63MagistratesPowerOfAttorneyExemption
    (d : Rule63ForeignDocumentAuthentication) : Prop :=
  d.lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney →
    d.dulySignedAndAttestedByTwoCompetentWitnesses

theorem rule63_hague_apostille_is_a_sufficient_authentication_route
    (d : Rule63ForeignDocumentAuthentication)
    (h : d.apostilleFromHagueConventionState) :
    Rule63RecognisedAuthenticationRoute d := Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h)))))

/-- A no-seal authenticator must certify the absence of an official seal
    under the authenticator's signature. -/
example : ¬ Rule63AuthenticationSufficient
    ({ executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
       authenticatedBySouthAfricanDiplomaticOrConsularOfficer := True
       authenticatedByRecognisedUkConsularOfficer := False
       authenticatedByForeignGovernmentAuthority := False
       foreignAuthorisedAuthenticatorCertified := False
       authenticatedByRecognisedForeignNotary := False
       activeServiceAndSADFCommissionedOfficer := False
       apostilleFromHagueConventionState := False
       authenticationAtForeignPlace := True
       authenticatorSignsAuthentication := True
       authenticatorSealAffixed := False
       authenticatorHasNoOfficialSeal := True
       noSealFactCertifiedUnderSignature := False
       courtOrPublicOfficeSatisfiedActuallySigned := False
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := False
       dulySignedAndAttestedByTwoCompetentWitnesses := False } : Rule63ForeignDocumentAuthentication) := by
  simp [Rule63AuthenticationSufficient, Rule63RecognisedAuthenticationRoute]

/-- Rule 63(4) supplies a discretionary alternative; its availability does
    not make acceptance automatic. -/
theorem rule63_actual_signature_acceptance_is_discretionary :
    ∃ d : Rule63ForeignDocumentAuthentication,
      Rule63CourtOrPublicOfficeAcceptancePower d ∧
      ¬ Rule63AuthenticationSufficient d := by
  refine ⟨
    { executedOutsideRepublic := False
      foreignDocumentForUseInRepublic := False
      authenticatedBySouthAfricanDiplomaticOrConsularOfficer := False
      authenticatedByRecognisedUkConsularOfficer := False
      authenticatedByForeignGovernmentAuthority := False
      foreignAuthorisedAuthenticatorCertified := False
      authenticatedByRecognisedForeignNotary := False
      activeServiceAndSADFCommissionedOfficer := False
      apostilleFromHagueConventionState := False
      authenticationAtForeignPlace := False
      authenticatorSignsAuthentication := False
      authenticatorSealAffixed := False
      authenticatorHasNoOfficialSeal := False
      noSealFactCertifiedUnderSignature := False
      courtOrPublicOfficeSatisfiedActuallySigned := True
      lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := False
      dulySignedAndAttestedByTwoCompetentWitnesses := False }, ?_⟩
  simp [Rule63CourtOrPublicOfficeAcceptancePower, Rule63AuthenticationSufficient,
    Rule63RecognisedAuthenticationRoute]

structure Rule64RecordsRetention where
  matterNotAdjudicated : Prop
  matterNotWithdrawn : Prop
  threeYearsSinceLastFiledDocument : Prop
  registrarAuthorisesDestruction : Prop
  destructionSubjectToArchivesAct : Prop
  recordIsMinutesOfEvidenceOrProceedingsInCriminalCase : Prop
  criminalCaseDisposed : Prop
  thirtyYearsSinceDisposal : Prop
  criminalEvidenceRecordTransferredToArchivesDepot : Prop

/-- The registrar has a discretionary power to authorise destruction only
    after three years from the last filed document, where the matter is
    neither adjudicated nor withdrawn and the Archives Act is respected. -/
def Rule64CivilFileDestructionPower (r : Rule64RecordsRetention) : Prop :=
  r.matterNotAdjudicated ∧ r.matterNotWithdrawn ∧
    r.threeYearsSinceLastFiledDocument ∧ r.destructionSubjectToArchivesAct

def Rule64CivilFileDestructionPermitted (r : Rule64RecordsRetention) : Prop :=
  Rule64CivilFileDestructionPower r

/-- This records the exercise, not merely the existence, of the registrar's
    Rule 64 discretion. -/
def Rule64CivilFileDestructionAuthorised (r : Rule64RecordsRetention) : Prop :=
  Rule64CivilFileDestructionPower r ∧ r.registrarAuthorisesDestruction

def Rule64ACriminalRecordTransferDue (r : Rule64RecordsRetention) : Prop :=
  (r.recordIsMinutesOfEvidenceOrProceedingsInCriminalCase ∧
    r.criminalCaseDisposed ∧ r.thirtyYearsSinceDisposal) →
      r.criminalEvidenceRecordTransferredToArchivesDepot

theorem rule64_destruction_requires_three_years_and_undisposed_matter
    (r : Rule64RecordsRetention)
    (h : Rule64CivilFileDestructionPermitted r) :
    r.threeYearsSinceLastFiledDocument ∧ r.matterNotAdjudicated ∧ r.matterNotWithdrawn :=
  ⟨h.2.2.1, h.1, h.2.1⟩

/-- Three years and the other source conditions confer a discretionary
    power; they do not compel the registrar to authorise destruction. -/
theorem rule64_destruction_power_does_not_compel_authorisation :
    ∃ r : Rule64RecordsRetention,
      Rule64CivilFileDestructionPower r ∧
      ¬ r.registrarAuthorisesDestruction := by
  refine ⟨
    { matterNotAdjudicated := True
      matterNotWithdrawn := True
      threeYearsSinceLastFiledDocument := True
      registrarAuthorisesDestruction := False
      destructionSubjectToArchivesAct := True
      recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
      criminalCaseDisposed := False
      thirtyYearsSinceDisposal := False
      criminalEvidenceRecordTransferredToArchivesDepot := False }, ?_⟩
  simp [Rule64CivilFileDestructionPower]

/-- Rule 64A's thirty-year transfer duty is confined to the specified
    minutes of evidence and proceedings in criminal cases. -/
theorem rule64a_transfer_requires_scope_disposal_and_thirty_years
    (r : Rule64RecordsRetention)
    (h : Rule64ACriminalRecordTransferDue r)
    (hscope : r.recordIsMinutesOfEvidenceOrProceedingsInCriminalCase)
    (hdisposed : r.criminalCaseDisposed)
    (hthirty : r.thirtyYearsSinceDisposal) :
    r.criminalEvidenceRecordTransferredToArchivesDepot :=
  h ⟨hscope, hdisposed, hthirty⟩

structure Rule65ForeignCommissioner where
  appointedByDivisionForAffidavitsOutsideRepublic : Prop
  entitledToEnrolmentInOtherDivisions : Prop
  registrarsExchangeNamesAndAddresses : Prop
  commissionerResidesWithinRepublic : Prop

def Rule65CommissionerEnrolmentCompliant (c : Rule65ForeignCommissioner) : Prop :=
  c.appointedByDivisionForAffidavitsOutsideRepublic ∧
    c.entitledToEnrolmentInOtherDivisions ∧ c.registrarsExchangeNamesAndAddresses ∧
    ¬ c.commissionerResidesWithinRepublic

theorem rule65_foreign_commissioner_must_not_reside_in_republic
    (c : Rule65ForeignCommissioner)
    (h : Rule65CommissionerEnrolmentCompliant c) :
    ¬ c.commissionerResidesWithinRepublic := h.2.2.2

structure Rule66WritDuration where
  writIssuedForJudgment : Prop
  judgmentSatisfiedInFull : Prop
  executionConsistentWithPrescriptionAct : Prop
  writRenewed : Prop

def Rule66WritRemainsExecutable (w : Rule66WritDuration) : Prop :=
  w.writIssuedForJudgment ∧ ¬ w.judgmentSatisfiedInFull ∧
    w.executionConsistentWithPrescriptionAct

theorem rule66_writ_requires_no_renewal_before_full_satisfaction
    (w : Rule66WritDuration)
    (h : Rule66WritRemainsExecutable w) :
    ¬ w.judgmentSatisfiedInFull ∧ w.executionConsistentWithPrescriptionAct :=
  ⟨h.2.1, h.2.2⟩

structure Rule67ACostsAwardAndTaxation where
  courtHasAwardedCosts : Prop
  partyPartyFeesTaxedUnderRules69And70 : Prop
  attorneyFeesUnderRule70 : Prop
  advocateFeesUnderRule69 : Prop
  advocateOrdinaryAttorneyWorkUnderRule70 : Prop
  orderConsidersRule41AAndNonCompliance : Prop
  orderConsidersProlixityAndUnnecessaryEvidence : Prop
  orderConsidersLegalRepresentativeConduct : Prop
  orderConsidersMagistratesCourtAppropriateness : Prop
  costsOrderSpecifiesRule69Scale : Prop
  scaleAAppliesIfNoScaleSpecified : Prop
  scaleSelectedByComplexityAndValueOrImportance : Prop
  courtIdentifiesUrgentPortionsOnApplication : Prop
  courtAllowsMultipleLegalRepresentativesOnApplication : Prop
  taxingMasterMayConsiderLpcGuidelines : Prop

def Rule67ACostsTariffCompliant (c : Rule67ACostsAwardAndTaxation) : Prop :=
  c.courtHasAwardedCosts →
    ((c.attorneyFeesUnderRule70 ∧ c.advocateFeesUnderRule69) ∧
      (c.advocateOrdinaryAttorneyWorkUnderRule70))

def Rule67AScaleDeterminationCompliant (c : Rule67ACostsAwardAndTaxation) : Prop :=
  c.costsOrderSpecifiesRule69Scale ∨ c.scaleAAppliesIfNoScaleSpecified

def Rule67ACostsFactorsConsidered (c : Rule67ACostsAwardAndTaxation) : Prop :=
  c.orderConsidersRule41AAndNonCompliance ∧
    c.orderConsidersProlixityAndUnnecessaryEvidence ∧
    c.orderConsidersLegalRepresentativeConduct ∧
    c.orderConsidersMagistratesCourtAppropriateness

theorem rule67a_unspecified_scale_defaults_to_scale_a
    (c : Rule67ACostsAwardAndTaxation)
    (h : Rule67AScaleDeterminationCompliant c)
    (hunspecified : ¬ c.costsOrderSpecifiesRule69Scale) :
    c.scaleAAppliesIfNoScaleSpecified := by
  rcases h with hs | ha
  · exact False.elim (hunspecified hs)
  · exact ha



/-! ## Rule 71 — repeal of former provincial and local division rules -/

structure Rule71RepealScope where
  ruleMadeUnderRepealedLawOrSpecifiedSuperiorCourtsActProvision : Prop
  regulatedProvincialOrLocalDivisionProceedings : Prop
  ruleExpresslyPreservedInAppendedSchedule : Prop
  repealedByCurrentRule71 : Prop

def Rule71RepealApplies (r : Rule71RepealScope) : Prop :=
  r.ruleMadeUnderRepealedLawOrSpecifiedSuperiorCourtsActProvision ∧
    r.regulatedProvincialOrLocalDivisionProceedings ∧
    ¬ r.ruleExpresslyPreservedInAppendedSchedule →
      r.repealedByCurrentRule71

theorem rule71_appended_schedule_exception_preserves_rule
    (r : Rule71RepealScope)
    (hpreserved : r.ruleExpresslyPreservedInAppendedSchedule) :
    ¬ (r.ruleMadeUnderRepealedLawOrSpecifiedSuperiorCourtsActProvision ∧
      r.regulatedProvincialOrLocalDivisionProceedings ∧
      ¬ r.ruleExpresslyPreservedInAppendedSchedule) := by
  intro hscope
  exact hscope.2.2 hpreserved



/-! ## Rule 68 — sheriff tariff, least-cost method and taxation -/

structure Rule68SheriffTariffApplication where
  processForInFormaPauperisProceedings : Prop
  serviceFeeCharged : Prop
  necessaryServiceDisbursementsExist : Prop
  necessaryServiceDisbursementsRecovered : Prop
  multipleMethodsAvailable : Prop
  leastExpensiveMethodAdopted : Prop
  reasonableObjectionToLeastExpensiveMethod : Prop
  mandatorRequestsSpecificMethod : Prop
  mandatorPaysAdditionalCost : Prop
  feeValidityOrAmountDisputed : Prop
  necessaryWorkWithoutTariffItem : Prop
  taxingOfficerDeterminesDispute : Prop
  sheriffAccountRendered : Prop
  taxationRequestedWithinNinetyDays : Prop

def Rule68InFormaPauperisServiceCompliant (t : Rule68SheriffTariffApplication) : Prop :=
  t.processForInFormaPauperisProceedings →
    (¬ t.serviceFeeCharged ∧
      (t.necessaryServiceDisbursementsExist → t.necessaryServiceDisbursementsRecovered))

def Rule68LeastCostMethodCompliant (t : Rule68SheriffTariffApplication) : Prop :=
  t.multipleMethodsAvailable →
    (t.leastExpensiveMethodAdopted ∨
      (t.reasonableObjectionToLeastExpensiveMethod ∨
        (t.mandatorRequestsSpecificMethod ∧ t.mandatorPaysAdditionalCost)))

def Rule68SheriffFeeDisputeCompliant (t : Rule68SheriffTariffApplication) : Prop :=
  (t.feeValidityOrAmountDisputed ∨ t.necessaryWorkWithoutTariffItem) →
    t.taxingOfficerDeterminesDispute

def Rule68SheriffAccountTaxationTimely (t : Rule68SheriffTariffApplication) : Prop :=
  t.sheriffAccountRendered → t.taxationRequestedWithinNinetyDays

theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable
    (t : Rule68SheriffTariffApplication)
    (h : Rule68InFormaPauperisServiceCompliant t)
    (hpauperis : t.processForInFormaPauperisProceedings) :
    ¬ t.serviceFeeCharged :=
  (h hpauperis).1

theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer
    (t : Rule68SheriffTariffApplication)
    (h : Rule68SheriffFeeDisputeCompliant t)
    (hdispute : t.feeValidityOrAmountDisputed) :
    t.taxingOfficerDeterminesDispute :=
  h (Or.inl hdispute)



/-! ## Rule 1B — e-Justice system requirements and exception routes -/

structure Rule1BSystemScope where
  issueSummonsAndApplications : Prop
  serviceDocumentsSubjectToSubrule17 : Prop
  filingDocumentsAndLodgingRecords : Prop
  hearingCasesUnderRules : Prop
  accessElectronicCourtCaseFiles : Prop
  appealsAndReviews : Prop

def Rule1BSystemScopeCompliant (s : Rule1BSystemScope) : Prop :=
  s.issueSummonsAndApplications ∧ s.serviceDocumentsSubjectToSubrule17 ∧
    s.filingDocumentsAndLodgingRecords ∧ s.hearingCasesUnderRules ∧
    s.accessElectronicCourtCaseFiles ∧ s.appealsAndReviews

theorem rule1b_scope_includes_appeals_and_reviews
    (s : Rule1BSystemScope)
    (h : Rule1BSystemScopeCompliant s) :
    s.appealsAndReviews := h.2.2.2.2.2

structure Rule1BRegisteredUser where
  registeredUser : Prop
  maintainsEmailForDurationOfRegistration : Prop
  maintainsAccurateContactInformation : Prop
  updatesChangedInformationWithinTwentyFourHours : Prop
  verifiesLegibilityAndOrientationBeforeSubmission : Prop
  receivesDocumentsOnlyInMattersPartyOrOnRecord : Prop
  receivesOnlyFromOtherRegisteredUsersOrRegistrar : Prop
  registrarOrCourtMaySendDocumentsThroughSystem : Prop

def Rule1BRegisteredUserCompliant (u : Rule1BRegisteredUser) : Prop :=
  u.registeredUser →
    (u.maintainsEmailForDurationOfRegistration ∧
      u.maintainsAccurateContactInformation ∧
      u.updatesChangedInformationWithinTwentyFourHours ∧
      u.verifiesLegibilityAndOrientationBeforeSubmission ∧
      u.receivesDocumentsOnlyInMattersPartyOrOnRecord ∧
      u.receivesOnlyFromOtherRegisteredUsersOrRegistrar)

structure Rule1BPDFUpload where
  documentUploaded : Prop
  uploadedAsPDF : Prop
  compliesWithHardCopyFormattingRules : Prop
  notLockedOrPasswordProtected : Prop
  withinMaximumSystemFileSize : Prop
  documentExceedsMaximumSystemSize : Prop
  dividedIntoSeparateCompliantSegments : Prop
  everySegmentWithinMaximumSystemFileSize : Prop
  sufficientlyLegible : Prop
  convertedOriginalFormatRetainedUntilFinalisation : Prop
  nonPDFExhibitOrAttachment : Prop
  filedConventionallyOrAsCourtDirects : Prop
  exhibitListUploadedToSystem : Prop

def Rule1BPDFDocumentCompliant (u : Rule1BPDFUpload) : Prop :=
  u.documentUploaded →
    (u.uploadedAsPDF ∧ u.compliesWithHardCopyFormattingRules ∧
      u.notLockedOrPasswordProtected ∧
      (u.withinMaximumSystemFileSize ∨
        (u.documentExceedsMaximumSystemSize ∧
          u.dividedIntoSeparateCompliantSegments ∧
          u.everySegmentWithinMaximumSystemFileSize)) ∧
      (u.withinMaximumSystemFileSize ↔ ¬ u.documentExceedsMaximumSystemSize) ∧
      u.sufficientlyLegible ∧ u.convertedOriginalFormatRetainedUntilFinalisation)

def Rule1BRegistrarOrCourtMaySendDocuments
    (u : Rule1BRegisteredUser) : Prop :=
  u.registeredUser → u.registrarOrCourtMaySendDocumentsThroughSystem

def Rule1BNonPDFExhibitCompliant (u : Rule1BPDFUpload) : Prop :=
  u.nonPDFExhibitOrAttachment →
    (u.filedConventionallyOrAsCourtDirects ∧ u.exhibitListUploadedToSystem)

structure Rule1BHyperlinks where
  hyperlinkIncluded : Prop
  textReferenceToLinkSource : Prop
  linkTargetsSameDocumentOrCaseFile : Prop
  standardCitationRetainedForAuthority : Prop
  pleadingHyperlinkTargetsDocumentOnRecord : Prop

def Rule1BHyperlinkCompliant (h : Rule1BHyperlinks) : Prop :=
  h.hyperlinkIncluded →
    (h.textReferenceToLinkSource ∧ h.linkTargetsSameDocumentOrCaseFile ∧
      h.standardCitationRetainedForAuthority ∧
      h.pleadingHyperlinkTargetsDocumentOnRecord)

structure Rule1BHardCopyUpload where
  hardCopyRequiredToBeFiled : Prop
  hardCopyScannedAndUploadedAsPDF : Prop
  hardCopyFiledThroughEJustice : Prop
  filerRetainsHardCopy : Prop
  hardCopyProducedIfCourtOrders : Prop
  hardCopyAvailableForDurationOfMatter : Prop
  retainedUntilCaseFinalised : Prop
  courtFileIncludesUploadedHardCopy : Prop
  courtNotRequiredToRetainUploadedHardCopy : Prop

def Rule1BHardCopyCompliant (h : Rule1BHardCopyUpload) : Prop :=
  (h.hardCopyScannedAndUploadedAsPDF ↔ h.hardCopyFiledThroughEJustice) ∧
  (h.hardCopyRequiredToBeFiled →
    (h.hardCopyScannedAndUploadedAsPDF ∧ h.hardCopyFiledThroughEJustice)) ∧
  (h.hardCopyFiledThroughEJustice →
    (h.filerRetainsHardCopy ∧ h.hardCopyProducedIfCourtOrders ∧
      h.hardCopyAvailableForDurationOfMatter ∧ h.retainedUntilCaseFinalised ∧
      h.courtFileIncludesUploadedHardCopy ∧
      h.courtNotRequiredToRetainUploadedHardCopy))

structure Rule1BSizeAndImageHandling where
  documentExceedsMaximumSystemSize : Prop
  dividedIntoSeparateCompliantSegments : Prop
  everySegmentWithinMaximumSystemFileSize : Prop
  documentContainsImagesOtherThanText : Prop
  imageScannedAtSufficientResolution : Prop

def Rule1BSegmentationCompliant (s : Rule1BSizeAndImageHandling) : Prop :=
  s.documentExceedsMaximumSystemSize →
    (s.dividedIntoSeparateCompliantSegments ∧
      s.everySegmentWithinMaximumSystemFileSize)

def Rule1BImageQualityCompliant (s : Rule1BSizeAndImageHandling) : Prop :=
  s.documentContainsImagesOtherThanText → s.imageScannedAtSufficientResolution

structure Rule1BExhibitRecord where
  partiesAgreeOnTrialOrHearingExhibits : Prop
  exhibitsMarkedAndFiledOnSystem : Prop
  conventionalMethodRequired : Prop
  exhibitsTenderedAtTrialOrHearing : Prop
  electronicallyMaintainableExhibits : Prop
  maintainedInElectronicCourtRecord : Prop

def Rule1BExhibitRecordCompliant (e : Rule1BExhibitRecord) : Prop :=
  (e.partiesAgreeOnTrialOrHearingExhibits ∧ ¬ e.conventionalMethodRequired →
    e.exhibitsMarkedAndFiledOnSystem) ∧
    (e.exhibitsTenderedAtTrialOrHearing ∧ e.electronicallyMaintainableExhibits →
      e.maintainedInElectronicCourtRecord)

structure Rule1BExistingProceedingTransition where
  proceedingCommencedBeforeSystemOperational : Prop
  partiesAgreeToUseSystem : Prop
  presidingJudgeDirectsSystemUse : Prop
  continuesConventionallyToCompletion : Prop
  partiesScanAndUploadHardCopies : Prop

def Rule1BExistingProceedingCompliant (p : Rule1BExistingProceedingTransition) : Prop :=
  p.proceedingCommencedBeforeSystemOperational →
    ((p.partiesAgreeToUseSystem ∨ p.presidingJudgeDirectsSystemUse) →
      p.partiesScanAndUploadHardCopies) ∧
    (¬ p.partiesAgreeToUseSystem ∧ ¬ p.presidingJudgeDirectsSystemUse →
      p.continuesConventionallyToCompletion)

/-- Rule 1B(11)–(12) timing and outage routes. The notification/deemed-event
    semantics in subrule (13) are modelled separately by EJusticeFilingReceipt. -/
structure Rule1BFilingTimeAndOutage where
  filingOrLodgingRequired : Prop
  deliveredWithinOrdinaryRuleTime : Prop
  filedAfterRule3ClosingTime : Prop
  deemedFiledNextCourtDay : Prop
  technicalProblemPreventsUploadingOrDelivery : Prop
  conventionalMethodUsedAsFallback : Prop
  registrarUploadsAfterConventionalFiling : Prop
  deadlineMissedDueToTechnicalProblem : Prop
  Rule27ReliefRouteAvailable : Prop

def Rule1BTimeAndFilingCompliant (f : Rule1BFilingTimeAndOutage) : Prop :=
  f.filingOrLodgingRequired →
    (f.deliveredWithinOrdinaryRuleTime ∧
      (f.filedAfterRule3ClosingTime → f.deemedFiledNextCourtDay))

def Rule1BOutageFallbackCompliant (f : Rule1BFilingTimeAndOutage) : Prop :=
  f.technicalProblemPreventsUploadingOrDelivery →
    (f.conventionalMethodUsedAsFallback ∧
      f.registrarUploadsAfterConventionalFiling ∧
      (f.deadlineMissedDueToTechnicalProblem → f.Rule27ReliefRouteAvailable))

structure Rule1BRejectionAndService where
  registrarRejectsNonCompliantDocument : Prop
  documentFailsRule1B4 : Prop
  rejectionReasonAndNoticeWithinFortyEightHours : Prop
  correctedDocumentResubmittedWithinOneDay : Prop
  timeLimitsRemainUnvaried : Prop
  senderAndRecipientBothRegisteredUsers : Prop
  sheriffService : Prop
  serviceMethodOrderedByCourt : Prop
  serviceThroughSystemRequired : Prop
  eitherPartyNotRegistered : Prop
  conventionalServiceUsed : Prop
  proofOfServiceFiledWithOriginalSimultaneously : Prop
  serviceDeemedAtRegisteredEmailAddress : Prop

def Rule1BRejectionCompliant (r : Rule1BRejectionAndService) : Prop :=
  r.registrarRejectsNonCompliantDocument →
    (r.documentFailsRule1B4 ∧
      r.rejectionReasonAndNoticeWithinFortyEightHours ∧
      r.correctedDocumentResubmittedWithinOneDay ∧ r.timeLimitsRemainUnvaried)

def Rule1BServiceMethodCompliant (s : Rule1BRejectionAndService) : Prop :=
  (s.senderAndRecipientBothRegisteredUsers ↔ ¬ s.eitherPartyNotRegistered) ∧
  (s.senderAndRecipientBothRegisteredUsers ∧
    ¬ s.sheriffService ∧ ¬ s.serviceMethodOrderedByCourt →
      (s.serviceThroughSystemRequired ∧ s.serviceDeemedAtRegisteredEmailAddress)) ∧
  (s.eitherPartyNotRegistered ∧ ¬ s.sheriffService →
    (s.conventionalServiceUsed ∧ s.proofOfServiceFiledWithOriginalSimultaneously))

structure Rule1BServiceDeskAndAdjudication where
  serviceDeskExplainsHowSystemOperates : Prop
  serviceDeskScansAndConvertsHardCopyForRegistrarIssue : Prop
  serviceDeskScansFilesAndUploadsUnderCaseNumber : Prop
  serviceDeskServesNonInitiatingHardCopyOnRegisteredUser : Prop
  serviceDeskRegistersLitigants : Prop
  serviceDeskProvidesCaseFileAccessCopiesAndTransmission : Prop
  serviceDeskProvidesOtherSystemAssistance : Prop
  systemIssuedMatter : Prop
  systemAdjudicationPermitted : Prop
  courtDirectsOtherwise : Prop

def Rule1BServiceDeskCompliant (s : Rule1BServiceDeskAndAdjudication) : Prop :=
  s.serviceDeskExplainsHowSystemOperates ∧
    s.serviceDeskScansAndConvertsHardCopyForRegistrarIssue ∧
    s.serviceDeskScansFilesAndUploadsUnderCaseNumber ∧
    s.serviceDeskServesNonInitiatingHardCopyOnRegisteredUser ∧
    s.serviceDeskRegistersLitigants ∧
    s.serviceDeskProvidesCaseFileAccessCopiesAndTransmission ∧
    s.serviceDeskProvidesOtherSystemAssistance

def Rule1BAdjudicationRoute (s : Rule1BServiceDeskAndAdjudication) : Prop :=
  s.systemIssuedMatter →
    (s.systemAdjudicationPermitted ↔ ¬ s.courtDirectsOtherwise)

theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours
    (u : Rule1BRegisteredUser)
    (h : Rule1BRegisteredUserCompliant u)
    (hregistered : u.registeredUser) :
    u.updatesChangedInformationWithinTwentyFourHours :=
  (h hregistered).2.2.1

theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload
    (f : Rule1BFilingTimeAndOutage)
    (h : Rule1BOutageFallbackCompliant f)
    (houtage : f.technicalProblemPreventsUploadingOrDelivery) :
    f.conventionalMethodUsedAsFallback ∧ f.registrarUploadsAfterConventionalFiling :=
  ⟨(h houtage).1, (h houtage).2.1⟩

theorem rule1b_rejected_document_resubmission_is_one_day
    (r : Rule1BRejectionAndService)
    (h : Rule1BRejectionCompliant r)
    (hrejected : r.registrarRejectsNonCompliantDocument) :
    r.correctedDocumentResubmittedWithinOneDay :=
  (h hrejected).2.2.1



/-! ## Rule 8 — integrated provisional-sentence case model

This enclosing model connects the clause-level predicates into one case record.
The coherence predicate prevents independently-valid submodels from describing
contradictory summons, set-down, security and principal-case states. It is a
structural integration layer; it does not purport to exhaust every Rule 8
exception or replace the clause-indexed source register.
-/

structure Rule8IntegratedCase where
  summons : ProvisionalSentenceSummons
  issuance : Rule8IssuanceAndDocuments
  setDown : Rule8PlaintiffSetDown
  defendantResponse : Rule8DefendantResponse
  defence : ProvisionalSentenceDefence
  admission : ProvisionalSentenceAdmission
  signatureEvidence : ProvisionalSentenceSignatureEvidence
  oralEvidence : Rule8OralEvidenceDiscretion
  refusal : ProvisionalSentenceRefusal
  restitutionSecurity : Rule8RestitutionSecurityDemand
  principalGateway : Rule8PrincipalCaseGateway
  principalSequence : Rule8PrincipalCasePleadingSequence
  principalEntry : PrincipalCaseEntry

def Rule8IntegratedCaseCoherent (c : Rule8IntegratedCase) : Prop :=
  c.summons.issuedByRegistrar = c.issuance.summonsIssuedByRegistrar ∧
  c.summons.rule17Subrules3And4AppliedMutatisMutandis =
    c.issuance.rule17Subrules3And4AppliedMutatisMutandis ∧
  c.summons.supportingDocumentsAnnexedAndServed =
    (c.issuance.everyFoundingDocumentCopied ∧
      c.issuance.everyFoundingDocumentAnnexed ∧
      c.issuance.documentsServedWithSummons) ∧
  c.summons.setDownBeforeNoonOnCourtDayButOne =
    c.setDown.setDownBeforeNoonOnCourtDayButOne ∧
  c.defendantResponse.defendantDeliversDisputeAffidavit =
    c.defence.affidavitDelivered ∧
  c.defendantResponse.affidavitDeliveredByNoonOnCourtDayButOneBeforeAppearance =
    c.defence.affidavitDeliveredBeforeNoonOnCourtDayButOne ∧
  c.defendantResponse.plaintiffReceivesReasonableOpportunityToReply =
    c.defence.plaintiffGivenReasonableOpportunityToReply ∧
  c.signatureEvidence.courtHearsOralEvidence =
    c.oralEvidence.courtElectsToHearOralEvidence ∧
  (c.signatureEvidence.authenticityOfDefendantOrAgentSignatureAtIssue ∨
    c.signatureEvidence.authorityOfDefendantAgentAtIssue) =
      c.oralEvidence.authenticityOrAuthorityInIssue ∧
  c.principalGateway.provisionalSentenceGranted =
    c.principalSequence.provisionalSentenceGranted ∧
  c.principalGateway.provisionalSentenceGranted =
    c.principalEntry.provisionalSentenceGranted ∧
  c.principalGateway.defendantWishesToEnterPrincipalCase =
    c.principalSequence.defendantEntitledAndWishesToEnter ∧
  c.principalGateway.defendantWishesToEnterPrincipalCase =
    c.principalEntry.defendantWishesToEnterPrincipalCase ∧
  (c.principalGateway.judgmentAmountAndTaxedCostsPaid ∨
    (c.principalGateway.securityDemanded ∧
      c.principalGateway.plaintiffFailedToFurnishSecurity)) =
    c.principalEntry.amountAndTaxedCostsPaidOrSecurityNotFurnished ∧
  c.principalSequence.noticeDeliveredWithinTwoMonths =
    c.principalEntry.noticeWithinTwoMonths ∧
  c.principalSequence.pleaDeliveredWithinTenDaysAfterNotice =
    c.principalEntry.pleaWithinTenDaysAfterNotice ∧
  c.principalSequence.provisionalSentenceIpsoFactoFinal =
    c.principalEntry.provisionalSentenceBecameFinalJudgment ∧
  c.principalSequence.plaintiffSecurityWasGiven =
    c.principalEntry.plaintiffSecurityFurnished ∧
  c.principalSequence.plaintiffSecurityLapses =
    c.principalEntry.plaintiffSecurityLapsed

def ValidRule8IntegratedCase (c : Rule8IntegratedCase) : Prop :=
  ValidProvisionalSentenceSummons c.summons ∧
  ValidRule8IssuanceAndDocuments c.issuance ∧
  ValidRule8PlaintiffSetDown c.setDown ∧
  ValidRule8DefendantResponse c.defendantResponse ∧
  ValidProvisionalSentenceDefence c.defence ∧
  ValidProvisionalSentenceAdmission c.admission ∧
  ValidProvisionalSentenceSignatureEvidence c.signatureEvidence ∧
  ValidProvisionalSentenceRefusal c.refusal ∧
  ValidRule8RestitutionSecurityDemand c.restitutionSecurity ∧
  ValidRule8PrincipalCasePleadingSequence c.principalSequence ∧
  ValidPrincipalCaseEntry c.principalEntry ∧
  Rule8IntegratedCaseCoherent c

theorem rule8_integrated_case_preserves_all_component_obligations
    (c : Rule8IntegratedCase)
    (h : ValidRule8IntegratedCase c) :
    ValidProvisionalSentenceSummons c.summons ∧
    ValidRule8IssuanceAndDocuments c.issuance ∧
    ValidRule8PlaintiffSetDown c.setDown ∧
    ValidRule8DefendantResponse c.defendantResponse ∧
    ValidProvisionalSentenceDefence c.defence ∧
    ValidProvisionalSentenceAdmission c.admission ∧
    ValidProvisionalSentenceSignatureEvidence c.signatureEvidence ∧
    ValidProvisionalSentenceRefusal c.refusal ∧
    ValidRule8RestitutionSecurityDemand c.restitutionSecurity ∧
    ValidRule8PrincipalCasePleadingSequence c.principalSequence ∧
    ValidPrincipalCaseEntry c.principalEntry ∧
    Rule8IntegratedCaseCoherent c := h

theorem rule8_integrated_case_uses_one_principal_case_gateway
    (c : Rule8IntegratedCase)
    (h : ValidRule8IntegratedCase c) :
    MayEnterPrincipalCase c.principalEntry =
      MayEnterRule8PrincipalCase c.principalGateway := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hcoherent⟩
  rcases hcoherent with
    ⟨_, _, _, _, _, _, _, _, _, _, hgrantEntry, _, hwishesEntry,
      hroute, _, _, _, _, _⟩
  simp [MayEnterPrincipalCase, MayEnterRule8PrincipalCase,
    hgrantEntry, hwishesEntry, hroute]
  intro hgrant
  constructor
  · rintro ⟨hroute, hwishes⟩
    exact ⟨hwishes, hroute⟩
  · rintro ⟨hwishes, hroute⟩
    exact ⟨hroute, hwishes⟩

theorem rule8_integrated_case_aligns_finality_and_security_lapse
    (c : Rule8IntegratedCase)
    (h : ValidRule8IntegratedCase c) :
    c.principalSequence.provisionalSentenceIpsoFactoFinal =
      c.principalEntry.provisionalSentenceBecameFinalJudgment ∧
    c.principalSequence.plaintiffSecurityLapses =
      c.principalEntry.plaintiffSecurityLapsed := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hcoherent⟩
  rcases hcoherent with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hfinal, _, hlapse⟩
  exact ⟨hfinal, hlapse⟩


/-! ## Rule 10 — joinder, trial disposition, costs and separate trials

The model separates the gateways for plaintiff joinder, multiple causes and
defendant joinder. It also distinguishes the mandatory trial disposition from
the court's discretionary costs and separate-trial powers.
-/

structure Rule10PlaintiffJoinder where
  eachPlaintiffHasAClaim : Prop
  sameDefendantOrDefendants : Prop
  eachPlaintiffWouldBeEntitledToSueSeparately : Prop
  substantiallySameQuestionOfLawOrFact : Prop
  joinderIsConditional : Prop
  conditionalOnAnotherPlaintiffsClaimFailing : Prop

def Rule10PlaintiffJoinderPermitted (p : Rule10PlaintiffJoinder) : Prop :=
  p.eachPlaintiffHasAClaim ∧
    p.sameDefendantOrDefendants ∧
    p.eachPlaintiffWouldBeEntitledToSueSeparately ∧
    p.substantiallySameQuestionOfLawOrFact ∧
    (p.joinderIsConditional →
      p.conditionalOnAnotherPlaintiffsClaimFailing)

theorem rule10_plaintiff_joinder_requires_substantially_same_question
    (p : Rule10PlaintiffJoinder)
    (h : Rule10PlaintiffJoinderPermitted p) :
    p.substantiallySameQuestionOfLawOrFact := h.2.2.2.1

theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure
    (p : Rule10PlaintiffJoinder)
    (h : Rule10PlaintiffJoinderPermitted p)
    (hconditional : p.joinderIsConditional) :
    p.conditionalOnAnotherPlaintiffsClaimFailing :=
  h.2.2.2.2 hconditional

structure Rule10CauseOfActionJoinder where
  plaintiffHasSeveralCausesOfAction : Prop

def Rule10CauseOfActionJoinderPermitted
    (c : Rule10CauseOfActionJoinder) : Prop :=
  c.plaintiffHasSeveralCausesOfAction

theorem rule10_plaintiff_may_join_several_causes_of_action
    (c : Rule10CauseOfActionJoinder)
    (h : Rule10CauseOfActionJoinderPermitted c) :
    c.plaintiffHasSeveralCausesOfAction := h

structure Rule10DefendantJoinder where
  severalDefendantsSued : Prop
  questionArisesBetweenDefendantsOrWithPlaintiff : Prop
  substantiallySameQuestionOfLawOrFact : Prop

def Rule10DefendantJoinderPermitted (d : Rule10DefendantJoinder) : Prop :=
  d.severalDefendantsSued ∧
    d.questionArisesBetweenDefendantsOrWithPlaintiff ∧
    d.substantiallySameQuestionOfLawOrFact

theorem rule10_defendant_joinder_requires_substantially_same_question
    (d : Rule10DefendantJoinder)
    (h : Rule10DefendantJoinderPermitted d) :
    d.substantiallySameQuestionOfLawOrFact := h.2.2

structure Rule10TrialDisposition where
  causesOrPartiesJoinedUnderRule10 : Prop
  trialHasConcluded : Prop
  judgmentInFavourOfPartiesEntitledToRelief : Prop
  absolutionFromInstanceGranted : Prop
  costsOrderMade : Prop
  costsOrderIsJust : Prop

def Rule10ValidTrialDisposition (d : Rule10TrialDisposition) : Prop :=
  (d.causesOrPartiesJoinedUnderRule10 ∧ d.trialHasConcluded) →
    ((d.judgmentInFavourOfPartiesEntitledToRelief ∨
      d.absolutionFromInstanceGranted) ∧
      d.costsOrderMade ∧ d.costsOrderIsJust)

theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs
    (d : Rule10TrialDisposition)
    (h : Rule10ValidTrialDisposition d)
    (hjoined : d.causesOrPartiesJoinedUnderRule10)
    (hconcluded : d.trialHasConcluded) :
    (d.judgmentInFavourOfPartiesEntitledToRelief ∨
      d.absolutionFromInstanceGranted) ∧
      d.costsOrderMade ∧ d.costsOrderIsJust :=
  h ⟨hjoined, hconcluded⟩

structure Rule10CostsPowers where
  unsuccessfulJoinedPlaintiff : Prop
  costsOccasionedByJoining : Prop
  courtOrdersJoinedPlaintiffToPayJoinderCosts : Prop
  defendantSuccessfulOrAbsolved : Prop
  courtOrdersPlaintiffToPayDefendantCosts : Prop
  multipleUnsuccessfulDefendants : Prop
  courtOrdersUnsuccessfulDefendantsJointlyAndSeverally : Prop
  defendantPaysMoreThanProRataShare : Prop
  defendantMayRecoverExcessFromOtherUnsuccessfulDefendants : Prop
  successfulDefendantCannotRecoverWholeCostsFromUnsuccessfulDefendants : Prop
  courtOrdersPlaintiffToPayUnrecoveredShortfall : Prop
  plaintiffSucceedsAgainstMultipleDefendants : Prop
  courtOrdersDefendantsJointlyAndSeverallyToPayPlaintiffCosts : Prop
  defendantPaysMoreThanProRataPlaintiffCosts : Prop
  defendantMayRecoverProRataExcessFromOtherUnsuccessfulDefendants : Prop

def Rule10CostsOrdersAuthorised (c : Rule10CostsPowers) : Prop :=
  (c.courtOrdersJoinedPlaintiffToPayJoinderCosts →
    (c.unsuccessfulJoinedPlaintiff ∧ c.costsOccasionedByJoining)) ∧
  (c.courtOrdersPlaintiffToPayDefendantCosts →
    c.defendantSuccessfulOrAbsolved) ∧
  (c.courtOrdersUnsuccessfulDefendantsJointlyAndSeverally →
    (c.defendantSuccessfulOrAbsolved ∧ c.multipleUnsuccessfulDefendants)) ∧
  (c.defendantMayRecoverExcessFromOtherUnsuccessfulDefendants →
    (c.courtOrdersUnsuccessfulDefendantsJointlyAndSeverally ∧
      c.defendantPaysMoreThanProRataShare)) ∧
  (c.courtOrdersPlaintiffToPayUnrecoveredShortfall →
    (c.defendantSuccessfulOrAbsolved ∧
      c.courtOrdersUnsuccessfulDefendantsJointlyAndSeverally ∧
      c.successfulDefendantCannotRecoverWholeCostsFromUnsuccessfulDefendants)) ∧
  (c.courtOrdersDefendantsJointlyAndSeverallyToPayPlaintiffCosts →
    c.plaintiffSucceedsAgainstMultipleDefendants) ∧
  (c.defendantMayRecoverProRataExcessFromOtherUnsuccessfulDefendants →
    (c.courtOrdersDefendantsJointlyAndSeverallyToPayPlaintiffCosts ∧
      c.defendantPaysMoreThanProRataPlaintiffCosts))

def Rule10CostsNormativeForce : NormativeForce := .discretionary

theorem rule10_costs_orders_are_discretionary_powers :
    Rule10CostsNormativeForce = .discretionary := rfl

theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs
    (c : Rule10CostsPowers)
    (h : Rule10CostsOrdersAuthorised c)
    (horder : c.courtOrdersJoinedPlaintiffToPayJoinderCosts) :
    c.unsuccessfulJoinedPlaintiff ∧ c.costsOccasionedByJoining := h.1 horder

structure Rule10SeparateTrialApplication where
  applicationByParty : Prop
  applicationMadeAtAnyStage : Prop
  courtOrdersSeparateTrials : Prop
  separateTrialsCoverSomeOrAllCausesOfAction : Prop
  separateTrialsCoverSomeOrAllParties : Prop
  courtMakesFurtherOrderAsSeemsMeet : Prop

def Rule10SeparateTrialOrderValid (s : Rule10SeparateTrialApplication) : Prop :=
  (s.courtOrdersSeparateTrials →
    (s.applicationByParty ∧ s.applicationMadeAtAnyStage ∧
      (s.separateTrialsCoverSomeOrAllCausesOfAction ∨
        s.separateTrialsCoverSomeOrAllParties))) ∧
  (s.courtMakesFurtherOrderAsSeemsMeet → s.courtOrdersSeparateTrials)

def Rule10SeparateTrialNormativeForce : NormativeForce := .discretionary

theorem rule10_separate_trial_power_is_discretionary :
    Rule10SeparateTrialNormativeForce = .discretionary := rfl

theorem rule10_separate_trial_order_requires_party_application_and_scope
    (s : Rule10SeparateTrialApplication)
    (h : Rule10SeparateTrialOrderValid s)
    (horder : s.courtOrdersSeparateTrials) :
    s.applicationByParty ∧ s.applicationMadeAtAnyStage ∧
      (s.separateTrialsCoverSomeOrAllCausesOfAction ∨
        s.separateTrialsCoverSomeOrAllParties) := h.1 horder

example (p : Rule10PlaintiffJoinder)
    (hnot : ¬ p.substantiallySameQuestionOfLawOrFact) :
    ¬ Rule10PlaintiffJoinderPermitted p := by
  intro h
  exact hnot (rule10_plaintiff_joinder_requires_substantially_same_question p h)

example (s : Rule10SeparateTrialApplication)
    (h : Rule10SeparateTrialOrderValid s)
    (horder : s.courtOrdersSeparateTrials) :
    s.applicationByParty :=
  (rule10_separate_trial_order_requires_party_application_and_scope s h horder).1


/-! Rule 11 boundary checks: consolidation requires convenience, while the
further-procedure power remains optional after a consolidation order. -/

example (a : Rule11ConsolidationApplication)
    (h : Rule11ValidConsolidation a)
    (horder : a.courtOrdersConsolidation)
    (hnotConvenient : ¬ a.consolidationAppearsConvenientToCourt) :
    False :=
  hnotConvenient ((h.2.2.2 horder).1)

example (a : Rule11ConsolidationApplication)
    (horder : a.courtOrdersConsolidation)
    (hnoFurtherDirection : ¬ a.courtDirectsFurtherProcedure) :
    Rule11CourtMayDirectFurtherProcedure a ∧
      ¬ a.courtDirectsFurtherProcedure :=
  ⟨horder, hnoFurtherDirection⟩


example (a : Rule12InterventionApplication)
    (heligible : Rule12InterventionEligible a)
    (hnoLeave : ¬ a.courtGrantsLeave) :
    Rule12CourtMayGrantIntervention a ∧ ¬ a.courtGrantsLeave :=
  ⟨heligible, hnoLeave⟩


/-! ## Rule 13(2), (6)–(9) — pleading rights, role allocation and separation

These models complete the currently unrepresented Rule 13 interfaces: the
incorporated pleading/summons standards, third-party pleading and reconvention
limits, the role reversal for further pleadings, notices between existing
parties, and the joined party's separation application.
-/

structure Rule13StatementRequirements where
  natureAndGroundsOfThirdPartyClaimStated : Prop
  questionOrIssueToBeDeterminedStated : Prop
  reliefOrRemedyClaimedStated : Prop
  Rule17AndRule18RequirementsAppliedMutatisMutandis : Prop

def Rule13StatementRequirementsCompliant
    (s : Rule13StatementRequirements) : Prop :=
  s.natureAndGroundsOfThirdPartyClaimStated ∧
    s.questionOrIssueToBeDeterminedStated ∧
    s.reliefOrRemedyClaimedStated ∧
    s.Rule17AndRule18RequirementsAppliedMutatisMutandis

theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards
    (s : Rule13StatementRequirements)
    (h : Rule13StatementRequirementsCompliant s) :
    s.natureAndGroundsOfThirdPartyClaimStated ∧
      s.questionOrIssueToBeDeterminedStated ∧
      s.reliefOrRemedyClaimedStated ∧
      s.Rule17AndRule18RequirementsAppliedMutatisMutandis := h

structure Rule13ThirdPartyPleadingRights where
  thirdPartyHasBeenServed : Prop
  thirdPartyMayPleadOrExcept : Prop
  thirdPartyMayContestIssuerLiabilityOnAnyGround : Prop
  reconventionClaimedAgainstPersonOtherThanIssuer : Prop
  otherPersonReconventionPermittedByRule24 : Prop

def Rule13ThirdPartyPleadingRightsValid
    (r : Rule13ThirdPartyPleadingRights) : Prop :=
  (r.thirdPartyMayPleadOrExcept → r.thirdPartyHasBeenServed) ∧
  (r.thirdPartyMayContestIssuerLiabilityOnAnyGround →
    (r.thirdPartyHasBeenServed ∧ r.thirdPartyMayPleadOrExcept)) ∧
  (r.reconventionClaimedAgainstPersonOtherThanIssuer →
    r.otherPersonReconventionPermittedByRule24)

theorem rule13_third_party_may_contest_issuer_liability_on_any_ground
    (r : Rule13ThirdPartyPleadingRights)
    (h : Rule13ThirdPartyPleadingRightsValid r)
    (hcontest : r.thirdPartyMayContestIssuerLiabilityOnAnyGround) :
    r.thirdPartyHasBeenServed ∧ r.thirdPartyMayPleadOrExcept := h.2.1 hcontest

theorem rule13_reconvention_against_other_person_requires_rule24
    (r : Rule13ThirdPartyPleadingRights)
    (h : Rule13ThirdPartyPleadingRightsValid r)
    (hreconvention : r.reconventionClaimedAgainstPersonOtherThanIssuer) :
    r.otherPersonReconventionPermittedByRule24 := h.2.2 hreconvention

structure Rule13FurtherPleadingRoleAllocation where
  thirdPartyPleaRelatesToIssuerClaim : Prop
  issuerTreatedAsPlaintiffForThatClaim : Prop
  thirdPartyTreatedAsDefendantForThatClaim : Prop
  thirdPartyPleaRelatesToOriginalPlaintiffClaim : Prop
  thirdPartyTreatedAsDefendantOnOriginalClaim : Prop
  originalPlaintiffFilesFurtherPleadings : Prop

def Rule13FurtherPleadingRolesValid
    (r : Rule13FurtherPleadingRoleAllocation) : Prop :=
  (r.thirdPartyPleaRelatesToIssuerClaim →
    (r.issuerTreatedAsPlaintiffForThatClaim ∧
      r.thirdPartyTreatedAsDefendantForThatClaim)) ∧
  (r.thirdPartyPleaRelatesToOriginalPlaintiffClaim →
    (r.thirdPartyTreatedAsDefendantOnOriginalClaim ∧
      r.originalPlaintiffFilesFurtherPleadings))

theorem rule13_issuer_is_plaintiff_on_third_party_claim
    (r : Rule13FurtherPleadingRoleAllocation)
    (h : Rule13FurtherPleadingRolesValid r)
    (hclaim : r.thirdPartyPleaRelatesToIssuerClaim) :
    r.issuerTreatedAsPlaintiffForThatClaim ∧
      r.thirdPartyTreatedAsDefendantForThatClaim := h.1 hclaim

theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim
    (r : Rule13FurtherPleadingRoleAllocation)
    (h : Rule13FurtherPleadingRolesValid r)
    (hclaim : r.thirdPartyPleaRelatesToOriginalPlaintiffClaim) :
    r.thirdPartyTreatedAsDefendantOnOriginalClaim ∧
      r.originalPlaintiffFilesFurtherPleadings := h.2 hclaim

structure Rule13ExistingPartyThirdPartyNotice where
  issuerIsPartyToAction : Prop
  recipientIsAlreadyParty : Prop
  issuerHasSubruleOneClaimAgainstRecipient : Prop
  thirdPartyNoticeServed : Prop
  noFurtherNoticeToDefendRequired : Prop
  sameThirdPartyNoticeRightsAndDutiesApply : Prop

def Rule13ExistingPartyNoticeValid
    (n : Rule13ExistingPartyThirdPartyNotice) : Prop :=
  (n.issuerIsPartyToAction ∧ n.recipientIsAlreadyParty ∧
    n.issuerHasSubruleOneClaimAgainstRecipient) →
    (n.thirdPartyNoticeServed ∧ n.noFurtherNoticeToDefendRequired ∧
      n.sameThirdPartyNoticeRightsAndDutiesApply)

theorem rule13_existing_party_route_waives_second_notice_to_defend
    (n : Rule13ExistingPartyThirdPartyNotice)
    (h : Rule13ExistingPartyNoticeValid n)
    (hroute : n.issuerIsPartyToAction ∧ n.recipientIsAlreadyParty ∧
      n.issuerHasSubruleOneClaimAgainstRecipient) :
    n.thirdPartyNoticeServed ∧ n.noFurtherNoticeToDefendRequired ∧
      n.sameThirdPartyNoticeRightsAndDutiesApply := h hroute

structure Rule13SeparationApplication where
  applicantJoinedByThirdPartyNotice : Prop
  applicationByJoinedParty : Prop
  applicationMayBeMadeAtAnyTime : Prop
  issuesAriseByVirtueOfThirdPartyNotice : Prop
  courtOrdersSeparation : Prop
  courtOrdersSeparateHearingOfIssue : Prop
  decisionOnOtherActionIssuesBindsApplicant : Prop

def Rule13SeparationApplicationValid
    (s : Rule13SeparationApplication) : Prop :=
  (s.courtOrdersSeparation →
    (s.applicantJoinedByThirdPartyNotice ∧
      s.applicationByJoinedParty ∧ s.applicationMayBeMadeAtAnyTime ∧
      s.issuesAriseByVirtueOfThirdPartyNotice)) ∧
  (s.courtOrdersSeparateHearingOfIssue →
    (s.courtOrdersSeparation ∧
      s.decisionOnOtherActionIssuesBindsApplicant))

def Rule13SeparationNormativeForce : NormativeForce := .discretionary

theorem rule13_separation_power_is_discretionary :
    Rule13SeparationNormativeForce = .discretionary := rfl

theorem rule13_separation_order_requires_application_by_joined_party
    (s : Rule13SeparationApplication)
    (h : Rule13SeparationApplicationValid s)
    (horder : s.courtOrdersSeparation) :
    s.applicantJoinedByThirdPartyNotice ∧
      s.applicationByJoinedParty ∧ s.applicationMayBeMadeAtAnyTime ∧
      s.issuesAriseByVirtueOfThirdPartyNotice := h.1 horder

theorem rule13_separate_hearing_order_requires_binding_condition
    (s : Rule13SeparationApplication)
    (h : Rule13SeparationApplicationValid s)
    (hhearing : s.courtOrdersSeparateHearingOfIssue) :
    s.courtOrdersSeparation ∧
      s.decisionOnOtherActionIssuesBindsApplicant := h.2 hhearing

example (r : Rule13ThirdPartyPleadingRights)
    (h : Rule13ThirdPartyPleadingRightsValid r)
    (hreconvention : r.reconventionClaimedAgainstPersonOtherThanIssuer)
    (hnotRule24 : ¬ r.otherPersonReconventionPermittedByRule24) :
    False :=
  hnotRule24 (rule13_reconvention_against_other_person_requires_rule24 r h hreconvention)

example (s : Rule13SeparationApplication)
    (h : Rule13SeparationApplicationValid s)
    (hhearing : s.courtOrdersSeparateHearingOfIssue)
    (hnotBinding : ¬ s.decisionOnOtherActionIssuesBindsApplicant) :
    False :=
  hnotBinding
    (rule13_separate_hearing_order_requires_binding_condition s h hhearing).2


/-! ## Rule 13 — integrated third-party proceeding

The integrated record joins the base third-party notice/service sequence to the
statement, pleading, role-allocation, existing-party and separation models.
Coherence equations ensure that the same procedural facts are used throughout.
-/

structure Rule13IntegratedProceeding where
  core : Rule13ThirdPartyProcedure
  statement : Rule13StatementRequirements
  pleading : Rule13ThirdPartyPleadingRights
  roles : Rule13FurtherPleadingRoleAllocation
  existingParty : Rule13ExistingPartyThirdPartyNotice
  separation : Rule13SeparationApplication

def Rule13IntegratedProceedingCoherent
    (p : Rule13IntegratedProceeding) : Prop :=
  p.core.claimGroundsQuestionAndReliefStated =
    (p.statement.natureAndGroundsOfThirdPartyClaimStated ∧
      p.statement.questionOrIssueToBeDeterminedStated ∧
      p.statement.reliefOrRemedyClaimedStated) ∧
  p.statement.Rule17AndRule18RequirementsAppliedMutatisMutandis ∧
  p.core.thirdPartyBecomesPartyUponService =
    p.pleading.thirdPartyHasBeenServed ∧
  p.core.thirdPartyPleadingOrExceptionDelivered =
    p.pleading.thirdPartyMayPleadOrExcept ∧
  p.core.thirdPartyMayContestIssuerLiabilityOnAnyGround =
    p.pleading.thirdPartyMayContestIssuerLiabilityOnAnyGround ∧
  p.core.reconventionOnlyAgainstIssuerUnlessRule24Allows =
    (¬ p.pleading.reconventionClaimedAgainstPersonOtherThanIssuer ∨
      p.pleading.otherPersonReconventionPermittedByRule24) ∧
  p.core.furtherPleadingRolesAllocatedUnderRule13Subrule7 =
    (p.roles.thirdPartyPleaRelatesToIssuerClaim →
      (p.roles.issuerTreatedAsPlaintiffForThatClaim ∧
        p.roles.thirdPartyTreatedAsDefendantForThatClaim)) ∧
  p.core.noticeServedOnExistingPartyAlreadyInAction =
    (p.existingParty.issuerIsPartyToAction ∧
      p.existingParty.recipientIsAlreadyParty ∧
      p.existingParty.issuerHasSubruleOneClaimAgainstRecipient) ∧
  p.core.noFurtherNoticeToDefendRequiredForExistingParty =
    p.existingParty.noFurtherNoticeToDefendRequired ∧
  p.core.separationApplicationByJoinedParty =
    p.separation.applicationByJoinedParty ∧
  p.core.courtOrdersSeparation =
    p.separation.courtOrdersSeparation ∧
  p.separation.applicantJoinedByThirdPartyNotice =
    p.core.thirdPartyBecomesPartyUponService

def ValidRule13IntegratedProceeding
    (p : Rule13IntegratedProceeding) : Prop :=
  Rule13ServiceAndTimingCompliant p.core ∧
  Rule13DefendedThirdPartyCompliant p.core ∧
  Rule13PartyStatusCompliant p.core ∧
  Rule13ExistingPartyNoticeCompliant p.core ∧
  Rule13StatementRequirementsCompliant p.statement ∧
  Rule13ThirdPartyPleadingRightsValid p.pleading ∧
  Rule13FurtherPleadingRolesValid p.roles ∧
  Rule13ExistingPartyNoticeValid p.existingParty ∧
  Rule13SeparationApplicationValid p.separation ∧
  Rule13IntegratedProceedingCoherent p

theorem rule13_integrated_proceeding_preserves_component_obligations
    (p : Rule13IntegratedProceeding)
    (h : ValidRule13IntegratedProceeding p) :
    Rule13ServiceAndTimingCompliant p.core ∧
    Rule13DefendedThirdPartyCompliant p.core ∧
    Rule13PartyStatusCompliant p.core ∧
    Rule13ExistingPartyNoticeCompliant p.core ∧
    Rule13StatementRequirementsCompliant p.statement ∧
    Rule13ThirdPartyPleadingRightsValid p.pleading ∧
    Rule13FurtherPleadingRolesValid p.roles ∧
    Rule13ExistingPartyNoticeValid p.existingParty ∧
    Rule13SeparationApplicationValid p.separation ∧
    Rule13IntegratedProceedingCoherent p := h

theorem rule13_integrated_reconvention_route_requires_rule24
    (p : Rule13IntegratedProceeding)
    (h : ValidRule13IntegratedProceeding p)
    (hother : p.pleading.reconventionClaimedAgainstPersonOtherThanIssuer) :
    p.pleading.otherPersonReconventionPermittedByRule24 := by
  rcases h with
    ⟨_, _, _, _, _, hpleading, _, _, _, _⟩
  exact rule13_reconvention_against_other_person_requires_rule24
    p.pleading hpleading hother

theorem rule13_integrated_separation_order_requires_joined_applicant
    (p : Rule13IntegratedProceeding)
    (h : ValidRule13IntegratedProceeding p)
    (horder : p.core.courtOrdersSeparation) :
    p.separation.applicantJoinedByThirdPartyNotice ∧
      p.separation.applicationByJoinedParty ∧
      p.separation.applicationMayBeMadeAtAnyTime := by
  rcases h with
    ⟨_, _, _, _, _, _, _, _, hseparation, hcoherent⟩
  rcases hcoherent with
    ⟨_, _, _, _, _, _, _, _, _, _, horderEq, _⟩
  have hsepOrder : p.separation.courtOrdersSeparation := by
    rw [← horderEq]
    exact horder
  have hsep := rule13_separation_order_requires_application_by_joined_party
    p.separation hseparation hsepOrder
  rcases hsep with ⟨hjoined, happ, hany, hissues⟩
  exact ⟨hjoined, happ, hany⟩

example (p : Rule13IntegratedProceeding)
    (h : ValidRule13IntegratedProceeding p)
    (hother : p.pleading.reconventionClaimedAgainstPersonOtherThanIssuer)
    (hnotRule24 : ¬ p.pleading.otherPersonReconventionPermittedByRule24) :
    False :=
  hnotRule24
    (rule13_integrated_reconvention_route_requires_rule24 p h hother)

example (p : Rule13IntegratedProceeding)
    (h : ValidRule13IntegratedProceeding p)
    (horder : p.core.courtOrdersSeparation)
    (hnotJoined : ¬ p.separation.applicantJoinedByThirdPartyNotice) :
    False :=
  hnotJoined
    (rule13_integrated_separation_order_requires_joined_applicant p h horder).1


/-! ## Rule 14 — definitions, reciprocal routes and omitted subrules

This extension supplies explicit semantics for the interpretation clauses,
the before/after-judgment particulars notices, Form 8 notice to an alleged
partner/proprietor, estoppel, execution against private assets, reciprocal
defendant/association routes and Rule 21(4)'s incorporated procedure.
-/

structure Rule14Interpretation where
  associationIsUnincorporatedAndNotPartnership : Prop
  firmIsBusinessBySoleProprietorUnderDifferentName : Prop
  firmIncludesBusinessCarriedOnByBodyCorporate : Prop
  plaintiffIncludesApplicant : Prop
  defendantIncludesRespondent : Prop
  relevantDateIsCauseOfActionAccrual : Prop
  sueAndSuedIncludeActionsAndApplications : Prop

def Rule14InterpretationValid (i : Rule14Interpretation) : Prop :=
  i.associationIsUnincorporatedAndNotPartnership ∧
    i.firmIsBusinessBySoleProprietorUnderDifferentName ∧
    i.firmIncludesBusinessCarriedOnByBodyCorporate ∧
    i.plaintiffIncludesApplicant ∧ i.defendantIncludesRespondent ∧
    i.relevantDateIsCauseOfActionAccrual ∧
    i.sueAndSuedIncludeActionsAndApplications

theorem rule14_interpretation_preserves_relevant_date_and_application_scope
    (i : Rule14Interpretation)
    (h : Rule14InterpretationValid i) :
    i.relevantDateIsCauseOfActionAccrual ∧
      i.sueAndSuedIncludeActionsAndApplications := by
  rcases h with ⟨_, _, _, _, _, hdate, hsue⟩
  exact ⟨hdate, hsue⟩

structure Rule14PartnerParticularsTimingAndNotice where
  plaintiffSuesPartnershipOrFirm : Prop
  plaintiffDeliversParticularsNoticeToDefendant : Prop
  noticeDeliveredBeforeOrAfterJudgment : Prop
  defendantRespondsWithinTenDays : Prop
  fullNameAndResidentialAddressAtRelevantDateDelivered : Prop
  Form8ServedConcurrentlyOnRelevantPersons : Prop
  affidavitProofOfServiceDelivered : Prop
  personAllegedAsPartnerOrProprietorInSummonsOrNoticeOfMotion : Prop
  Form8NoticeDeliveredToAllegedPerson : Prop

def Rule14PartnerParticularsTimingValid
    (p : Rule14PartnerParticularsTimingAndNotice) : Prop :=
  (p.plaintiffSuesPartnershipOrFirm ∧
    p.plaintiffDeliversParticularsNoticeToDefendant →
      (p.noticeDeliveredBeforeOrAfterJudgment ∧
        p.defendantRespondsWithinTenDays ∧
        p.fullNameAndResidentialAddressAtRelevantDateDelivered ∧
        p.Form8ServedConcurrentlyOnRelevantPersons ∧
        p.affidavitProofOfServiceDelivered)) ∧
  (p.personAllegedAsPartnerOrProprietorInSummonsOrNoticeOfMotion →
    p.Form8NoticeDeliveredToAllegedPerson)

theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit
    (p : Rule14PartnerParticularsTimingAndNotice)
    (h : Rule14PartnerParticularsTimingValid p)
    (hrequest : p.plaintiffSuesPartnershipOrFirm ∧
      p.plaintiffDeliversParticularsNoticeToDefendant) :
    p.defendantRespondsWithinTenDays ∧
      p.fullNameAndResidentialAddressAtRelevantDateDelivered ∧
      p.Form8ServedConcurrentlyOnRelevantPersons ∧
      p.affidavitProofOfServiceDelivered := by
  rcases h.1 hrequest with ⟨_, hdays, hdetails, hform, haffidavit⟩
  exact ⟨hdays, hdetails, hform, haffidavit⟩

structure Rule14PartnerStatusAndEstoppel where
  personServedWithForm8 : Prop
  personDeemedPartyWithDefendantRights : Prop
  anyPartyAversPersonWasPartnerOrProprietor : Prop
  anyPartyAversPersonEstoppedFromDenyingStatus : Prop
  statusDisputed : Prop
  courtDeterminesStatusInLimine : Prop

def Rule14PartnerStatusAndEstoppelValid
    (s : Rule14PartnerStatusAndEstoppel) : Prop :=
  (s.personServedWithForm8 → s.personDeemedPartyWithDefendantRights) ∧
  (s.courtDeterminesStatusInLimine → s.statusDisputed)

def Rule14CourtMayDeterminePartnerStatusInLimine
    (s : Rule14PartnerStatusAndEstoppel) : Prop :=
  s.statusDisputed

def Rule14StatusDeterminationNormativeForce : NormativeForce := .discretionary

theorem rule14_status_determination_power_is_discretionary :
    Rule14StatusDeterminationNormativeForce = .discretionary := rfl

theorem rule14_form8_service_deems_person_a_party
    (s : Rule14PartnerStatusAndEstoppel)
    (h : Rule14PartnerStatusAndEstoppelValid s)
    (hserved : s.personServedWithForm8) :
    s.personDeemedPartyWithDefendantRights := h.1 hserved

structure Rule14ExecutionAfterEntityAssets where
  judgmentAgainstPartnership : Prop
  executionFirstAgainstPartnershipAssets : Prop
  executionAgainstPrivateAssetsOfPerson : Prop
  personHeldPartnerOrEstoppedFromDenyingStatus : Prop
  privateExecutionTreatedAsJudgmentAgainstThatPerson : Prop

def Rule14ExecutionAfterEntityAssetsValid
    (e : Rule14ExecutionAfterEntityAssets) : Prop :=
  (e.executionAgainstPrivateAssetsOfPerson →
    (e.judgmentAgainstPartnership ∧
      e.executionFirstAgainstPartnershipAssets ∧
      e.personHeldPartnerOrEstoppedFromDenyingStatus ∧
      e.privateExecutionTreatedAsJudgmentAgainstThatPerson))

theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status
    (e : Rule14ExecutionAfterEntityAssets)
    (h : Rule14ExecutionAfterEntityAssetsValid e)
    (hprivate : e.executionAgainstPrivateAssetsOfPerson) :
    e.executionFirstAgainstPartnershipAssets ∧
      e.personHeldPartnerOrEstoppedFromDenyingStatus ∧
      e.privateExecutionTreatedAsJudgmentAgainstThatPerson := by
  rcases h hprivate with ⟨_, hfirst, hstatus, hjudgment⟩
  exact ⟨hfirst, hstatus, hjudgment⟩

structure Rule14ReciprocalApplications where
  defendantSuedByFirmOrPartnership : Prop
  subruleFiveAppliesToDefendantMutatisMutandis : Prop
  defendantSuedByAssociation : Prop
  associationParticularsApplyToDefendantMutatisMutandis : Prop
  plaintiffAllegesDefendantAssociationMemberServantOrAgentLiableForDebt : Prop
  defendantAllegesPlaintiffAssociationMemberServantOrAgentResponsibleForCosts : Prop
  subrulesFiveDToHApplyToAssociationMemberOrAgent : Prop
  subruleSevenAppliesToDefendantAssociationMemberOrAgent : Prop

def Rule14ReciprocalApplicationsValid
    (r : Rule14ReciprocalApplications) : Prop :=
  (r.defendantSuedByFirmOrPartnership →
    r.subruleFiveAppliesToDefendantMutatisMutandis) ∧
  (r.defendantSuedByAssociation →
    r.associationParticularsApplyToDefendantMutatisMutandis) ∧
  ((r.plaintiffAllegesDefendantAssociationMemberServantOrAgentLiableForDebt ∨
      r.defendantAllegesPlaintiffAssociationMemberServantOrAgentResponsibleForCosts) →
    r.subrulesFiveDToHApplyToAssociationMemberOrAgent) ∧
  (r.plaintiffAllegesDefendantAssociationMemberServantOrAgentLiableForDebt →
    r.subruleSevenAppliesToDefendantAssociationMemberOrAgent)

theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members
    (r : Rule14ReciprocalApplications)
    (h : Rule14ReciprocalApplicationsValid r)
    (hdefendant : r.defendantSuedByFirmOrPartnership)
    (hassociation : r.defendantSuedByAssociation) :
    r.subruleFiveAppliesToDefendantMutatisMutandis ∧
      r.associationParticularsApplyToDefendantMutatisMutandis :=
  ⟨h.1 hdefendant, h.2.1 hassociation⟩

structure Rule14AssociationParticularsTiming where
  associationSued : Prop
  particularsNoticeDeliveredToDefendant : Prop
  noticeDeliveredBeforeOrAfterJudgment : Prop
  defendantCompliesWithinTenDays : Prop
  currentConstitutionTrueCopyDelivered : Prop
  officeBearerNamesAddressesAndOfficesAtRelevantDateDelivered : Prop

def Rule14AssociationParticularsTimingValid
    (a : Rule14AssociationParticularsTiming) : Prop :=
  (a.associationSued ∧ a.particularsNoticeDeliveredToDefendant →
    (a.noticeDeliveredBeforeOrAfterJudgment ∧
      a.defendantCompliesWithinTenDays ∧
      a.currentConstitutionTrueCopyDelivered ∧
      a.officeBearerNamesAddressesAndOfficesAtRelevantDateDelivered))

theorem rule14_association_particulars_due_within_ten_days
    (a : Rule14AssociationParticularsTiming)
    (h : Rule14AssociationParticularsTimingValid a)
    (hrequest : a.associationSued ∧ a.particularsNoticeDeliveredToDefendant) :
    a.defendantCompliesWithinTenDays := (h hrequest).2.1

structure Rule14Rule21CrossReference where
  partnershipOrFirmParticularsCircumstances : Prop
  associationParticularsCircumstances : Prop
  Rule21SubruleFourAppliedMutatisMutandis : Prop

def Rule14Rule21CrossReferenceValid (r : Rule14Rule21CrossReference) : Prop :=
  (r.partnershipOrFirmParticularsCircumstances ∨
    r.associationParticularsCircumstances) →
    r.Rule21SubruleFourAppliedMutatisMutandis

theorem rule14_particulars_routes_apply_rule21_subrule_four
    (r : Rule14Rule21CrossReference)
    (h : Rule14Rule21CrossReferenceValid r)
    (hroute : r.partnershipOrFirmParticularsCircumstances ∨
      r.associationParticularsCircumstances) :
    r.Rule21SubruleFourAppliedMutatisMutandis := h hroute

structure Rule14DissolutionContinuationFacts where
  associationMemberServantOrAgentLiableForDebt : Prop
  associationMemberServantOrAgentOfDefendant : Prop
  associationMemberServantOrAgentStatusRelevantDate : Prop
  associationDissolvedOrDiscontinuedAfterRelevantDate : Prop
  proceedingsContinueAgainstMemberServantOrAgentAsIfIndividuallySued : Prop

def Rule14DissolutionContinuationForAssociationMemberValid
    (d : Rule14DissolutionContinuationFacts) : Prop :=
  (d.associationMemberServantOrAgentLiableForDebt ∧
    d.associationMemberServantOrAgentOfDefendant ∧
    d.associationMemberServantOrAgentStatusRelevantDate ∧
    d.associationDissolvedOrDiscontinuedAfterRelevantDate) →
    d.proceedingsContinueAgainstMemberServantOrAgentAsIfIndividuallySued

theorem rule14_association_member_continuation_follows_subrule_ten_a
    (d : Rule14DissolutionContinuationFacts)
    (h : Rule14DissolutionContinuationForAssociationMemberValid d)
    (htrigger : d.associationMemberServantOrAgentLiableForDebt ∧
      d.associationMemberServantOrAgentOfDefendant ∧
      d.associationMemberServantOrAgentStatusRelevantDate ∧
      d.associationDissolvedOrDiscontinuedAfterRelevantDate) :
    d.proceedingsContinueAgainstMemberServantOrAgentAsIfIndividuallySued :=
  h htrigger

example (p : Rule14EntityProceedingFacts)
    (h : Rule14PartnerNamingCompliant p)
    (hfirm : p.entity = .firm)
    (hnames : p.partnerNamesAlleged)
    (herror : p.partnerNameErrorOrOmission) :
    p.partnerNameErrorIsNotDefence := by
  have hname := h (Or.inr hfirm)
  have hnotOmitted : p.partnerNameErrorOrOmission → p.partnerNameErrorIsNotDefence :=
    hname.elim (fun hnone => False.elim (hnone hnames)) id
  exact hnotOmitted herror

example (e : Rule14ExecutionAfterEntityAssets)
    (h : Rule14ExecutionAfterEntityAssetsValid e)
    (hprivate : e.executionAgainstPrivateAssetsOfPerson)
    (hnoEntityExecution : ¬ e.executionFirstAgainstPartnershipAssets) :
    False :=
  hnoEntityExecution
    (rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status
      e h hprivate).1


/-! ## Rule 14 — integrated entity proceeding

The integrated record connects the base entity-proceeding facts to the
interpretation, particulars, Form 8, status, execution, reciprocal-route,
association-particulars and continuation models.
-/

structure Rule14IntegratedProceeding where
  core : Rule14EntityProceedingFacts
  interpretation : Rule14Interpretation
  partnerParticulars : Rule14PartnerParticularsTimingAndNotice
  status : Rule14PartnerStatusAndEstoppel
  execution : Rule14ExecutionAfterEntityAssets
  reciprocal : Rule14ReciprocalApplications
  associationParticulars : Rule14AssociationParticularsTiming
  rule21 : Rule14Rule21CrossReference
  associationContinuation : Rule14DissolutionContinuationFacts

def Rule14IntegratedProceedingCoherent
    (p : Rule14IntegratedProceeding) : Prop :=
  p.core.partnershipOrFirm =
    p.partnerParticulars.plaintiffSuesPartnershipOrFirm ∧
  p.core.particularsRequested =
    p.partnerParticulars.plaintiffDeliversParticularsNoticeToDefendant ∧
  p.core.particularsDeliveredWithinTenDays =
    p.partnerParticulars.defendantRespondsWithinTenDays ∧
  p.core.proprietorOrEachPartnerFullNameAndResidentialAddressAtRelevantDate =
    p.partnerParticulars.fullNameAndResidentialAddressAtRelevantDateDelivered ∧
  p.core.Form8NoticeServedOnRelevantPersons =
    p.partnerParticulars.Form8ServedConcurrentlyOnRelevantPersons ∧
  p.core.affidavitProofOfServiceDelivered =
    p.partnerParticulars.affidavitProofOfServiceDelivered ∧
  p.core.personServedWithForm8 = p.status.personServedWithForm8 ∧
  p.core.personDeemedPartyWithDefendantRights =
    p.status.personDeemedPartyWithDefendantRights ∧
  p.core.statusDisputed = p.status.statusDisputed ∧
  p.core.courtDeterminesStatusInLimine =
    p.status.courtDeterminesStatusInLimine ∧
  p.core.judgmentAgainstPartnership = p.execution.judgmentAgainstPartnership ∧
  p.core.executionFirstAgainstEntityAssets =
    p.execution.executionFirstAgainstPartnershipAssets ∧
  p.core.executionAgainstPrivatePartnerAssetsOnlyAfterEntityAssets =
    p.execution.executionAgainstPrivateAssetsOfPerson ∧
  p.core.associationConstitutionAndOfficeBearerListRequested =
    p.associationParticulars.particularsNoticeDeliveredToDefendant ∧
  p.core.associationCurrentConstitutionTrueCopyDelivered =
    p.associationParticulars.currentConstitutionTrueCopyDelivered ∧
  p.core.associationOfficeBearerNamesAddressesAndOfficesAtRelevantDateDelivered =
    p.associationParticulars.officeBearerNamesAddressesAndOfficesAtRelevantDateDelivered ∧
  p.core.constitutionAndOfficeBearerListDeliveredWithinTenDays =
    p.associationParticulars.defendantCompliesWithinTenDays

def ValidRule14IntegratedProceeding
    (p : Rule14IntegratedProceeding) : Prop :=
  Rule14EntityMaySueOrBeSued p.core ∧
  Rule14PartnerParticularsCompliant p.core ∧
  Rule14PartnerNamingCompliant p.core ∧
  Rule14DeemedPartyCompliant p.core ∧
  Rule14StatusDisputeRoute p.core ∧
  Rule14AssociationParticularsCompliant p.core ∧
  Rule14PartnerExecutionSequence p.core ∧
  Rule14InterpretationValid p.interpretation ∧
  Rule14PartnerParticularsTimingValid p.partnerParticulars ∧
  Rule14PartnerStatusAndEstoppelValid p.status ∧
  Rule14ExecutionAfterEntityAssetsValid p.execution ∧
  Rule14ReciprocalApplicationsValid p.reciprocal ∧
  Rule14AssociationParticularsTimingValid p.associationParticulars ∧
  Rule14Rule21CrossReferenceValid p.rule21 ∧
  Rule14DissolutionContinuation p.core ∧
  Rule14DissolutionContinuationForAssociationMemberValid
    p.associationContinuation ∧
  Rule14IntegratedProceedingCoherent p

theorem rule14_integrated_proceeding_preserves_component_obligations
    (p : Rule14IntegratedProceeding)
    (h : ValidRule14IntegratedProceeding p) :
    Rule14EntityMaySueOrBeSued p.core ∧
    Rule14PartnerParticularsCompliant p.core ∧
    Rule14PartnerNamingCompliant p.core ∧
    Rule14DeemedPartyCompliant p.core ∧
    Rule14StatusDisputeRoute p.core ∧
    Rule14AssociationParticularsCompliant p.core ∧
    Rule14PartnerExecutionSequence p.core ∧
    Rule14InterpretationValid p.interpretation ∧
    Rule14PartnerParticularsTimingValid p.partnerParticulars ∧
    Rule14PartnerStatusAndEstoppelValid p.status ∧
    Rule14ExecutionAfterEntityAssetsValid p.execution ∧
    Rule14ReciprocalApplicationsValid p.reciprocal ∧
    Rule14AssociationParticularsTimingValid p.associationParticulars ∧
    Rule14Rule21CrossReferenceValid p.rule21 ∧
    Rule14DissolutionContinuation p.core ∧
    Rule14DissolutionContinuationForAssociationMemberValid
      p.associationContinuation ∧
    Rule14IntegratedProceedingCoherent p := h

theorem rule14_integrated_private_execution_requires_prior_entity_execution
    (p : Rule14IntegratedProceeding)
    (h : ValidRule14IntegratedProceeding p)
    (hprivate : p.execution.executionAgainstPrivateAssetsOfPerson) :
    p.execution.executionFirstAgainstPartnershipAssets ∧
      p.execution.personHeldPartnerOrEstoppedFromDenyingStatus := by
  rcases h with
    ⟨_, _, _, _, _, _, _, _, _, _, hexecution, _, _, _, _, _⟩
  have hresult :=
    rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status
      p.execution hexecution hprivate
  exact ⟨hresult.1, hresult.2.1⟩

example (p : Rule14IntegratedProceeding)
    (h : ValidRule14IntegratedProceeding p)
    (hprivate : p.execution.executionAgainstPrivateAssetsOfPerson)
    (hnoEntityExecution : ¬ p.core.executionFirstAgainstEntityAssets) :
    False := by
  rcases h with
    ⟨_, _, _, _, _, _, _, _, _, _, hexecution, _, _, _, _, hcoherent⟩
  have hfirst :=
    (rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status
      p.execution hexecution hprivate).1
  have hcore : p.core.executionFirstAgainstEntityAssets := by
    simp_all [Rule14IntegratedProceedingCoherent]
  exact hnoEntityExecution hcore


end SouthAfricanUniformRules


namespace SouthAfricanUniformRules

/-! ## Rule 6(5)(f) — five-court-day allocation and notice deadlines

The five-day periods are distinct from the underlying affidavit periods.
Each trigger below is the event specified by the relevant limb of Rule
6(5)(f): expiry of the answering-affidavit period; delivery of a replying
affidavit; expiry of the replying-affidavit period where no reply is delivered;
delivery of a question-of-law notice; or registrar notification of the
allocated hearing date. Rule 1 supplies the default court-day computation.
-/

def rule6FiveCourtDayDeadlineSpecification : DeadlineSpecification :=
  ruleCourtDayDeadlineSpecification 6 5 5
    "the event specified by the applicable limb of Rule 6(5)(f)"

def rule6NoAnswerSetDownApplicationExpiry (answeringPeriodExpiry : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
    answeringPeriodExpiry 30 .nextCourtDay 15

def rule6AfterReplySetDownApplicationExpiry (replyingAffidavitDelivered : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
    replyingAffidavitDelivered 30 .nextCourtDay 15

def rule6NoReplySetDownApplicationExpiry (replyingPeriodExpiry : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
    replyingPeriodExpiry 30 .nextCourtDay 15

def rule6QuestionOfLawSetDownApplicationExpiry (questionOfLawNoticeDelivered : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
    questionOfLawNoticeDelivered 30 .nextCourtDay 15

def rule6AllocatedDateNoticeExpiry (registrarNotification : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
    registrarNotification 30 .nextCourtDay 15

def rule6FiveDayDeadlineSatisfied (triggerDate deliveryDate : GregorianDate)
    (searchFuel adjustmentFuel : Nat) : Bool :=
  match resolveSouthAfricanDeadlineExpiry rule6FiveCourtDayDeadlineSpecification
      triggerDate searchFuel .nextCourtDay adjustmentFuel with
  | none => false
  | some deadline => gregorianDateOnOrBefore deliveryDate deadline

theorem rule6_no_answer_setdown_window_is_five_court_days :
    rule6NoAnswerSetDownApplicationExpiry
      { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 3, day := 27 } := by native_decide

theorem rule6_after_reply_setdown_window_counts_easter_correctly :
    rule6AfterReplySetDownApplicationExpiry
      { year := 2026, month := 4, day := 1 } =
      some { year := 2026, month := 4, day := 10 } := by native_decide

theorem rule6_no_reply_setdown_window_is_five_court_days :
    rule6NoReplySetDownApplicationExpiry
      { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 3, day := 27 } := by native_decide

theorem rule6_question_of_law_setdown_window_is_five_court_days :
    rule6QuestionOfLawSetDownApplicationExpiry
      { year := 2026, month := 4, day := 7 } =
      some { year := 2026, month := 4, day := 14 } := by native_decide

theorem rule6_allocated_date_notice_window_is_five_court_days :
    rule6AllocatedDateNoticeExpiry
      { year := 2026, month := 3, day := 20 } =
      some { year := 2026, month := 3, day := 27 } := by native_decide

theorem rule6_no_answer_setdown_accepts_fifth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 27 } 30 15 = true := by native_decide

theorem rule6_no_answer_setdown_rejects_sixth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 30 } 30 15 = false := by native_decide

theorem rule6_after_reply_accepts_fifth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 4, day := 1 }
      { year := 2026, month := 4, day := 10 } 30 15 = true := by native_decide

theorem rule6_after_reply_rejects_sixth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 4, day := 1 }
      { year := 2026, month := 4, day := 13 } 30 15 = false := by native_decide

theorem rule6_no_reply_accepts_fifth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 27 } 30 15 = true := by native_decide

theorem rule6_no_reply_rejects_sixth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 30 } 30 15 = false := by native_decide

theorem rule6_question_of_law_accepts_fifth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 4, day := 14 } 30 15 = true := by native_decide

theorem rule6_question_of_law_rejects_sixth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 4, day := 7 }
      { year := 2026, month := 4, day := 15 } 30 15 = false := by native_decide

theorem rule6_allocated_date_notice_accepts_fifth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 27 } 30 15 = true := by native_decide

theorem rule6_allocated_date_notice_rejects_sixth_court_day :
    rule6FiveDayDeadlineSatisfied
      { year := 2026, month := 3, day := 20 }
      { year := 2026, month := 3, day := 30 } 30 15 = false := by native_decide


end SouthAfricanUniformRules


namespace SouthAfricanUniformRules

/-! ## Rule 2 — sittings, term boundaries and recess

Source: Rule 2 as substituted by GN R.1343/2019, GG 42773,
18 October 2019; the 22 November 2019 commencement date is recorded in the consolidated amendment annotation. The predicate separates
mandatory administrative/availability requirements from the Judge
President's conditional discretionary powers in subrule (5).
-/

/-- A source-shaped record of the operative facts required by Rule 2.
    Court-day calculation is represented as a supplied fact: the rule
    delegates the definition of "court day" to Rule 1 and the relevant
    public-holiday calendar. -/
structure Rule2CourtSittings where
  termsAndSessionsDeterminedByChiefJustice : Prop
  termsAndSessionsNoticePublishedInGazette : Prop
  noticeCopyAffixedAtRegistrarNoticeBoard : Prop
  civilTermOrCriminalSessionStartsOnCourtDay : Prop
  nonCourtDayStartMovedToNextCourtDay : Prop
  civilTermOrCriminalSessionEndsOnCourtDay : Prop
  nonCourtDayEndMovedToPrecedingCourtDay : Prop
  intervalBetweenTermsIsRecess : Prop
  ordinaryBusinessSuspendedDuringRecess : Prop
  atLeastOneJudgeAvailableDuringRecess : Prop
  availableJudgePerformsDutiesDirectedByJudgePresident : Prop
  judgePresidentHasDirectedBusinessForSitting : Prop
  judgesSitDuringAndOutsideTermOnDirectedDays : Prop
  directedSittingsDischargeBusinessDirectedByJudgePresident : Prop
  otherTimeAppearsExpedientOrInInterestsOfJustice : Prop
  judgePresidentDirectsSittingAtOtherTime : Prop
  otherTimePowerExtendsToRecessPeriods : Prop
  otherPlaceAppearsExpedientOrInInterestsOfJustice : Prop
  judgePresidentDirectsSittingAtOtherPlace : Prop
  otherPlaceSittingIsForHearingMatter : Prop
  otherPlaceIsElsewhereThanSeatOrLocalSeat : Prop
  otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7 : Prop

/-- Rule 2(1)–(5): mandatory notice, calendar, recess and directed-sitting
    requirements, followed by conditional powers rather than compulsory
    exercises of the Judge President's discretion. -/
def ValidRule2CourtSittings (s : Rule2CourtSittings) : Prop :=
  s.termsAndSessionsDeterminedByChiefJustice ∧
  s.termsAndSessionsNoticePublishedInGazette ∧
  s.noticeCopyAffixedAtRegistrarNoticeBoard ∧
  (¬ s.civilTermOrCriminalSessionStartsOnCourtDay →
    s.nonCourtDayStartMovedToNextCourtDay) ∧
  (¬ s.civilTermOrCriminalSessionEndsOnCourtDay →
    s.nonCourtDayEndMovedToPrecedingCourtDay) ∧
  s.intervalBetweenTermsIsRecess ∧
  s.otherTimePowerExtendsToRecessPeriods ∧
  (s.intervalBetweenTermsIsRecess →
    (s.ordinaryBusinessSuspendedDuringRecess ∧
      s.atLeastOneJudgeAvailableDuringRecess ∧
      s.availableJudgePerformsDutiesDirectedByJudgePresident)) ∧
  (s.judgePresidentHasDirectedBusinessForSitting →
    (s.judgesSitDuringAndOutsideTermOnDirectedDays ∧
      s.directedSittingsDischargeBusinessDirectedByJudgePresident)) ∧
  (s.judgePresidentDirectsSittingAtOtherTime →
    s.otherTimeAppearsExpedientOrInInterestsOfJustice) ∧
  (s.judgePresidentDirectsSittingAtOtherPlace →
    (s.otherPlaceAppearsExpedientOrInInterestsOfJustice ∧
      s.otherPlaceSittingIsForHearingMatter ∧
      s.otherPlaceIsElsewhereThanSeatOrLocalSeat ∧
      s.otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7))

theorem rule2_terms_notice_requires_publication_and_posting
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s) :
    s.termsAndSessionsNoticePublishedInGazette ∧
      s.noticeCopyAffixedAtRegistrarNoticeBoard := by
  rcases h with ⟨_, hpub, hpost, _, _, _, _, _, _, _⟩
  exact ⟨hpub, hpost⟩

theorem rule2_non_court_start_moves_to_next_court_day
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hn : ¬ s.civilTermOrCriminalSessionStartsOnCourtDay) :
    s.nonCourtDayStartMovedToNextCourtDay := by
  rcases h with ⟨_, _, _, hstart, _, _, _, _, _, _⟩
  exact hstart hn

theorem rule2_non_court_end_moves_to_preceding_court_day
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hn : ¬ s.civilTermOrCriminalSessionEndsOnCourtDay) :
    s.nonCourtDayEndMovedToPrecedingCourtDay := by
  rcases h with ⟨_, _, _, _, hend, _, _, _, _, _⟩
  exact hend hn

theorem rule2_recess_preserves_minimum_judicial_availability
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hr : s.intervalBetweenTermsIsRecess) :
    s.ordinaryBusinessSuspendedDuringRecess ∧
      s.atLeastOneJudgeAvailableDuringRecess ∧
      s.availableJudgePerformsDutiesDirectedByJudgePresident := by
  rcases h with ⟨_, _, _, _, _, _, _, hrecess, _, _, _⟩
  exact hrecess hr

/-- A direction at another time requires the statutory threshold, but the
    Rule does not oblige the Judge President to make such a direction. -/
theorem rule2_other_time_direction_requires_threshold
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hd : s.judgePresidentDirectsSittingAtOtherTime) :
    s.otherTimeAppearsExpedientOrInInterestsOfJustice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, htime, _⟩
  exact htime hd

theorem rule2_other_place_direction_requires_threshold_and_statutory_route
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hd : s.judgePresidentDirectsSittingAtOtherPlace) :
    s.otherPlaceAppearsExpedientOrInInterestsOfJustice ∧
      s.otherPlaceSittingIsForHearingMatter ∧
      s.otherPlaceIsElsewhereThanSeatOrLocalSeat ∧
      s.otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hplace⟩
  exact hplace hd

/-- Rule 2(5)(a) confers a discretionary power to direct a sitting at
    another time, including in recess, when expediency or the interests of
    justice appears to the Judge President. -/
def Rule2MayDirectAtOtherTime (s : Rule2CourtSittings) : Prop :=
  s.otherTimeAppearsExpedientOrInInterestsOfJustice

/-- Rule 2(5)(a) expressly permits the alternative-time direction to include
    recess periods when the Judge President's threshold is met. -/
def Rule2MayDirectAtOtherTimeDuringRecess (s : Rule2CourtSittings) : Prop :=
  s.otherTimeAppearsExpedientOrInInterestsOfJustice ∧
    s.otherTimePowerExtendsToRecessPeriods

def Rule2MayDirectAtOtherPlace (s : Rule2CourtSittings) : Prop :=
  s.otherPlaceAppearsExpedientOrInInterestsOfJustice ∧
    s.otherPlaceSittingIsForHearingMatter ∧
    s.otherPlaceIsElsewhereThanSeatOrLocalSeat ∧
    s.otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7

theorem rule2_other_time_threshold_confers_discretionary_power
    (s : Rule2CourtSittings)
    (h : s.otherTimeAppearsExpedientOrInInterestsOfJustice) :
    Rule2MayDirectAtOtherTime s := h

theorem rule2_directed_business_requires_sitting_and_discharge
    (s : Rule2CourtSittings)
    (h : ValidRule2CourtSittings s)
    (hd : s.judgePresidentHasDirectedBusinessForSitting) :
    s.judgesSitDuringAndOutsideTermOnDirectedDays ∧
      s.directedSittingsDischargeBusinessDirectedByJudgePresident := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hdirected, _, _⟩
  exact hdirected hd

theorem rule2_recess_is_within_alternative_time_discretion
    (s : Rule2CourtSittings)
    (h : s.otherTimeAppearsExpedientOrInInterestsOfJustice)
    (hr : s.otherTimePowerExtendsToRecessPeriods) :
    Rule2MayDirectAtOtherTimeDuringRecess s := by
  exact ⟨h, hr⟩

theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power
    (s : Rule2CourtSittings)
    (h : s.otherPlaceAppearsExpedientOrInInterestsOfJustice)
    (hmatter : s.otherPlaceSittingIsForHearingMatter)
    (houtside : s.otherPlaceIsElsewhereThanSeatOrLocalSeat)
    (hstatute : s.otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7) :
    Rule2MayDirectAtOtherPlace s := ⟨h, hmatter, houtside, hstatute⟩

/-- Fully populated positive witness for the encoded Rule 2 duties and
    discretionary routes. -/
def rule2AllConditionsWitness : Rule2CourtSittings where
  termsAndSessionsDeterminedByChiefJustice := True
  termsAndSessionsNoticePublishedInGazette := True
  noticeCopyAffixedAtRegistrarNoticeBoard := True
  civilTermOrCriminalSessionStartsOnCourtDay := True
  nonCourtDayStartMovedToNextCourtDay := True
  civilTermOrCriminalSessionEndsOnCourtDay := True
  nonCourtDayEndMovedToPrecedingCourtDay := True
  intervalBetweenTermsIsRecess := True
  ordinaryBusinessSuspendedDuringRecess := True
  atLeastOneJudgeAvailableDuringRecess := True
  availableJudgePerformsDutiesDirectedByJudgePresident := True
  judgePresidentHasDirectedBusinessForSitting := True
  judgesSitDuringAndOutsideTermOnDirectedDays := True
  directedSittingsDischargeBusinessDirectedByJudgePresident := True
  otherTimeAppearsExpedientOrInInterestsOfJustice := True
  judgePresidentDirectsSittingAtOtherTime := True
  otherTimePowerExtendsToRecessPeriods := True
  otherPlaceAppearsExpedientOrInInterestsOfJustice := True
  judgePresidentDirectsSittingAtOtherPlace := True
  otherPlaceSittingIsForHearingMatter := True
  otherPlaceIsElsewhereThanSeatOrLocalSeat := True
  otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7 := True

theorem rule2_all_conditions_positive_witness_is_valid :
    ValidRule2CourtSittings rule2AllConditionsWitness := by
  simp [ValidRule2CourtSittings, rule2AllConditionsWitness]

/-- Both term boundaries are deliberately non-court days; the witness
    validates only when commencement moves forward and expiry moves back. -/
def rule2AdjustedTermBoundaryWitness : Rule2CourtSittings :=
  { rule2AllConditionsWitness with
    civilTermOrCriminalSessionStartsOnCourtDay := False
    nonCourtDayStartMovedToNextCourtDay := True
    civilTermOrCriminalSessionEndsOnCourtDay := False
    nonCourtDayEndMovedToPrecedingCourtDay := True }

theorem rule2_adjusted_non_court_term_boundaries_are_valid :
    ValidRule2CourtSittings rule2AdjustedTermBoundaryWitness := by
  simp [ValidRule2CourtSittings, rule2AdjustedTermBoundaryWitness, rule2AllConditionsWitness]

def rule2StartWithoutForwardAdjustmentWitness : Rule2CourtSittings :=
  { rule2AdjustedTermBoundaryWitness with
    nonCourtDayStartMovedToNextCourtDay := False }

theorem rule2_rejects_non_court_start_without_forward_adjustment :
    ¬ ValidRule2CourtSittings rule2StartWithoutForwardAdjustmentWitness := by
  simp [ValidRule2CourtSittings, rule2StartWithoutForwardAdjustmentWitness,
    rule2AdjustedTermBoundaryWitness, rule2AllConditionsWitness]

def rule2EndWithoutBackwardAdjustmentWitness : Rule2CourtSittings :=
  { rule2AdjustedTermBoundaryWitness with
    nonCourtDayEndMovedToPrecedingCourtDay := False }

theorem rule2_rejects_non_court_end_without_backward_adjustment :
    ¬ ValidRule2CourtSittings rule2EndWithoutBackwardAdjustmentWitness := by
  simp [ValidRule2CourtSittings, rule2EndWithoutBackwardAdjustmentWitness,
    rule2AdjustedTermBoundaryWitness, rule2AllConditionsWitness]

def rule2RecessWithoutJudgeAvailabilityWitness : Rule2CourtSittings :=
  { rule2AllConditionsWitness with
    atLeastOneJudgeAvailableDuringRecess := False }

theorem rule2_rejects_recess_without_available_judge :
    ¬ ValidRule2CourtSittings rule2RecessWithoutJudgeAvailabilityWitness := by
  simp [ValidRule2CourtSittings, rule2RecessWithoutJudgeAvailabilityWitness,
    rule2AllConditionsWitness]

def rule2OtherTimeWithoutThresholdWitness : Rule2CourtSittings :=
  { rule2AllConditionsWitness with
    otherTimeAppearsExpedientOrInInterestsOfJustice := False }

theorem rule2_rejects_other_time_direction_without_threshold :
    ¬ ValidRule2CourtSittings rule2OtherTimeWithoutThresholdWitness := by
  simp [ValidRule2CourtSittings, rule2OtherTimeWithoutThresholdWitness,
    rule2AllConditionsWitness]

def rule2OtherPlaceWithoutSection6_7Witness : Rule2CourtSittings :=
  { rule2AllConditionsWitness with
    otherPlaceSittingCompliesWithSuperiorCourtsActSection6Subsection7 := False }

theorem rule2_rejects_other_place_direction_without_section6_7_route :
    ¬ ValidRule2CourtSittings rule2OtherPlaceWithoutSection6_7Witness := by
  simp [ValidRule2CourtSittings, rule2OtherPlaceWithoutSection6_7Witness,
    rule2AllConditionsWitness]

def rule2NonRecessIntervalWitness : Rule2CourtSittings :=
  { rule2AllConditionsWitness with
    intervalBetweenTermsIsRecess := False }

theorem rule2_rejects_inter_term_interval_not_treated_as_recess :
    ¬ ValidRule2CourtSittings rule2NonRecessIntervalWitness := by
  simp [ValidRule2CourtSittings, rule2NonRecessIntervalWitness,
    rule2AllConditionsWitness]


/-! ## Current appellate procedure after GN R.6975/2025 and GN R.7532/2026 -/
/-! Rule 49 timing: Rule 1 requires periods expressed in days under the Uniform Rules to be computed in court days unless context indicates otherwise; these fields denote court days, not calendar-date arithmetic. Rule 27's general extension/abridgment/condonation powers remain subject to Rule 49's specific provisions. -/
structure Rule49CivilAppealCurrent2026 where
  leaveRequired : Prop
  leaveAppliedForAtJudgment : Prop
  leaveApplicationWithinFifteenDaysOfOrder : Prop
  reasonsDeliveredLater : Prop
  leaveApplicationWithinFifteenDaysAfterReasons : Prop
  goodCauseExtensionGranted : Prop
  fullCourtLeaveGranted : Prop
  noticeOfAppealWithinTwentyDays : Prop
  crossAppealNoticeWithinTenDays : Prop
  appellantSetDownApplicationWithinSixtyDays : Prop
  appellantWrittenSetDownApplicationToRegistrarOfHearingDivision : Prop
  appellantLegalRepresentativePhysicalAndEmailAddressProvided : Prop
  unrepresentedAppellantResidentialAddressProvided : Prop
  unrepresentedAppellantEmailProvidedIfAvailable : Prop
  everyOtherPartyNameAndAddressProvided : Prop
  respondentSetDownApplicationWithinTenDaysAfterSixty : Prop
  respondentWrittenSetDownApplicationToRegistrarOfHearingDivision : Prop
  respondentLegalRepresentativePhysicalAndEmailAddressProvided : Prop
  unrepresentedRespondentResidentialAddressProvided : Prop
  unrepresentedRespondentEmailProvidedIfAvailable : Prop
  respondentEveryOtherPartyNameAndAddressProvided : Prop
  noPartyAppliesForSetDown : Prop
  appealDeemedLapsed : Prop
  crossAppealDeemedLapsed : Prop
  applicationToConfirmLapseAvailable : Prop
  respondentWastedCostsApplicationAvailable : Prop
  eJusticeOperationalAtAppealDivision : Prop
  recordDeliveredThroughEJustice : Prop
  threeRecordCopiesFiledWhenEJusticeNotOperational : Prop
  twoRecordCopiesServedWhenEJusticeNotOperational : Prop
  completeIndexAndNecessaryPapersDelivered : Prop
  formalOrImmaterialOmissionsListedInIndex : Prop
  recordClearlyTypedDoubleSpacedAndSequentiallyPaginated : Prop
  everyTenthLineNumbered : Prop
  omissionsAgreedInWritingByParties : Prop
  signedAgreementIncludedInRecord : Prop
  courtMayRequireWholeRecord : Prop
  specialCaseOnPointOfLaw : Prop
  onlyNecessaryRecordPortionsDelivered : Prop
  hearingNoticeAtLeastTwentyDays : Prop
  appellantHeadsAtLeastFifteenDaysBeforeHearing : Prop
  respondentHeadsAtLeastTenDaysBeforeHearing : Prop
  extraThreeHeadsCopiesFiledWhenEJusticeNotOperational : Prop

def Rule49CurrentLeaveApplicationCompliant (a : Rule49CivilAppealCurrent2026) : Prop :=
  a.leaveRequired →
    (a.leaveAppliedForAtJudgment ∨ a.leaveApplicationWithinFifteenDaysOfOrder ∨
      (a.reasonsDeliveredLater ∧ a.leaveApplicationWithinFifteenDaysAfterReasons) ∨
      a.goodCauseExtensionGranted)

def Rule49CurrentSetDownCompliant (a : Rule49CivilAppealCurrent2026) : Prop :=
  (a.appellantSetDownApplicationWithinSixtyDays →
    (a.appellantWrittenSetDownApplicationToRegistrarOfHearingDivision ∧
      (a.appellantLegalRepresentativePhysicalAndEmailAddressProvided ∨
        (a.unrepresentedAppellantResidentialAddressProvided ∧
          a.unrepresentedAppellantEmailProvidedIfAvailable)) ∧
      a.everyOtherPartyNameAndAddressProvided)) ∧
  (a.respondentSetDownApplicationWithinTenDaysAfterSixty →
    (¬ a.appellantSetDownApplicationWithinSixtyDays ∧
      a.respondentWrittenSetDownApplicationToRegistrarOfHearingDivision ∧
      (a.respondentLegalRepresentativePhysicalAndEmailAddressProvided ∨
        (a.unrepresentedRespondentResidentialAddressProvided ∧
          a.unrepresentedRespondentEmailProvidedIfAvailable)) ∧
      a.respondentEveryOtherPartyNameAndAddressProvided))

def Rule49CurrentLapseCompliant (a : Rule49CivilAppealCurrent2026) : Prop :=
  (a.noPartyAppliesForSetDown ↔
    (¬ a.appellantSetDownApplicationWithinSixtyDays ∧
      ¬ a.respondentSetDownApplicationWithinTenDaysAfterSixty)) ∧
  (a.noPartyAppliesForSetDown →
    (a.appealDeemedLapsed ∧ a.crossAppealDeemedLapsed ∧
      a.applicationToConfirmLapseAvailable ∧
      a.respondentWastedCostsApplicationAvailable))

def Rule49CurrentRecordDeliveryCompliant (a : Rule49CivilAppealCurrent2026) : Prop :=
  (a.eJusticeOperationalAtAppealDivision → a.recordDeliveredThroughEJustice) ∧
    (¬ a.eJusticeOperationalAtAppealDivision →
      (a.threeRecordCopiesFiledWhenEJusticeNotOperational ∧
        a.twoRecordCopiesServedWhenEJusticeNotOperational)) ∧
    a.completeIndexAndNecessaryPapersDelivered ∧
    a.formalOrImmaterialOmissionsListedInIndex ∧
    a.recordClearlyTypedDoubleSpacedAndSequentiallyPaginated ∧ a.everyTenthLineNumbered

def Rule49CurrentOmissionAndSpecialCaseCompliant
    (a : Rule49CivilAppealCurrent2026) : Prop :=
  (a.omissionsAgreedInWritingByParties → a.signedAgreementIncludedInRecord) ∧
    (a.specialCaseOnPointOfLaw → a.onlyNecessaryRecordPortionsDelivered)


def Rule49CurrentHeadsAndNoticeCompliant (a : Rule49CivilAppealCurrent2026) : Prop :=
  a.hearingNoticeAtLeastTwentyDays ∧
    a.appellantHeadsAtLeastFifteenDaysBeforeHearing ∧
    a.respondentHeadsAtLeastTenDaysBeforeHearing ∧
    (¬ a.eJusticeOperationalAtAppealDivision →
      a.extraThreeHeadsCopiesFiledWhenEJusticeNotOperational)

theorem rule49_current_ejustice_record_requires_one_electronic_record_route
    (a : Rule49CivilAppealCurrent2026)
    (h : Rule49CurrentRecordDeliveryCompliant a)
    (hejustice : a.eJusticeOperationalAtAppealDivision) :
    a.recordDeliveredThroughEJustice :=
  (h.1 hejustice)

theorem rule49_current_conventional_record_requires_three_filed_and_two_served
    (a : Rule49CivilAppealCurrent2026)
    (h : Rule49CurrentRecordDeliveryCompliant a)
    (hnotoperational : ¬ a.eJusticeOperationalAtAppealDivision) :
    a.threeRecordCopiesFiledWhenEJusticeNotOperational ∧
      a.twoRecordCopiesServedWhenEJusticeNotOperational :=
  (h.2.1 hnotoperational)

theorem rule49_current_lapse_flag_exactly_tracks_absence_of_both_setdown_routes
    (a : Rule49CivilAppealCurrent2026)
    (h : Rule49CurrentLapseCompliant a) :
    a.noPartyAppliesForSetDown ↔
      (¬ a.appellantSetDownApplicationWithinSixtyDays ∧
        ¬ a.respondentSetDownApplicationWithinTenDaysAfterSixty) :=
  h.1

theorem rule49_current_no_setdown_means_appeal_lapses
    (a : Rule49CivilAppealCurrent2026)
    (h : Rule49CurrentLapseCompliant a)
    (hnoapplication : a.noPartyAppliesForSetDown) :
    a.appealDeemedLapsed :=
  (h.2 hnoapplication).1

structure Rule49ACriminalAppealCurrent2026 where
  leaveGrantedUnderSections316To319 : Prop
  appealUnderSection3153ToFullCourt : Prop
  daysFromLeaveToNotice : Nat
  legalRepresentativeExists : Prop
  appellantRepresentedByAttorney : Prop
  representativeElectronicallyNotifiesRegistrar : Prop
  representativeElectronicallyNotifiesDpp : Prop
  representativePhysicalAndEmailAddressProvided : Prop
  unrepresentedAppellantNotifiesRegistrar : Prop
  unrepresentedAppellantNotifiesDpp : Prop
  unrepresentedResidentialAndPostalAddressProvided : Prop
  unrepresentedEmailProvidedIfAvailable : Prop
  registrarPreparesElectronicRecordCopy : Prop
  stateReceivesElectronicRecordCopy : Prop
  appellantPaysPrescribedFee : Prop
  registrarConsidersAppellantTooPoor : Prop
  registrarDecidesToFurnishWithoutFee : Prop
  registrarPovertyDecisionIsFinal : Prop
  appellantReceivesElectronicRecordCopy : Prop
  appellantWrittenArgumentWithinRegistrarTime : Prop
  dppWrittenArgumentWithinRegistrarTime : Prop
  appellantArgumentReferencesRecordAndAuthorities : Prop
  dppArgumentReferencesRecordAndAuthorities : Prop
  appellantListOfAuthoritiesIncluded : Prop
  dppListOfAuthoritiesIncluded : Prop
  eJusticeOperationalForArgument : Prop
  argumentsFiledThroughEJustice : Prop
  fourCopiesFiledSimultaneouslyIfEJusticeNotOperational : Prop
  appellantLegalRepresentativeEnsuresRecordAndExhibits : Prop
  dppEnsuresRecordAndExhibitsIfAppellantUnrepresented : Prop
  registrarAssignsHearingDate : Prop
  writtenNoticeToDppAndAppellantOrRepresentative : Prop

def Rule49ACurrentAddressNoticeCompliant
    (a : Rule49ACriminalAppealCurrent2026) : Prop :=
  a.leaveGrantedUnderSections316To319 →
    (a.daysFromLeaveToNotice ≤ 10 ∧
    (a.legalRepresentativeExists →
      (a.representativeElectronicallyNotifiesRegistrar ∧
        a.representativeElectronicallyNotifiesDpp ∧
        a.representativePhysicalAndEmailAddressProvided)) ∧
    (¬ a.legalRepresentativeExists →
      ((a.unrepresentedAppellantNotifiesRegistrar ∨
        a.unrepresentedAppellantNotifiesDpp) ∧
        a.unrepresentedResidentialAndPostalAddressProvided ∧
        a.unrepresentedEmailProvidedIfAvailable)))

def Rule49ACurrentRecordAndFeeCompliant
    (a : Rule49ACriminalAppealCurrent2026) : Prop :=
  a.appealUnderSection3153ToFullCourt →
    (a.registrarPreparesElectronicRecordCopy ∧ a.stateReceivesElectronicRecordCopy ∧
      (a.appellantPaysPrescribedFee ∨
        (a.registrarConsidersAppellantTooPoor ∧
          a.registrarDecidesToFurnishWithoutFee ∧
          a.registrarPovertyDecisionIsFinal)) ∧
      a.appellantReceivesElectronicRecordCopy)

def Rule49ACurrentWrittenArgumentCompliant
    (a : Rule49ACriminalAppealCurrent2026) : Prop :=
  a.appellantWrittenArgumentWithinRegistrarTime ∧
    a.dppWrittenArgumentWithinRegistrarTime ∧
    a.appellantArgumentReferencesRecordAndAuthorities ∧
    a.dppArgumentReferencesRecordAndAuthorities ∧
    a.appellantListOfAuthoritiesIncluded ∧
    a.dppListOfAuthoritiesIncluded ∧
    (a.eJusticeOperationalForArgument → a.argumentsFiledThroughEJustice) ∧
    (¬ a.eJusticeOperationalForArgument →
      a.fourCopiesFiledSimultaneouslyIfEJusticeNotOperational)

def Rule49ACurrentSetDownCompliant
    (a : Rule49ACriminalAppealCurrent2026) : Prop :=
  a.leaveGrantedUnderSections316To319 →
    (a.registrarAssignsHearingDate ∧
      a.writtenNoticeToDppAndAppellantOrRepresentative)

def Rule49ACurrentRecordResponsibility (a : Rule49ACriminalAppealCurrent2026) : Prop :=
  (a.appellantRepresentedByAttorney →
    a.appellantLegalRepresentativeEnsuresRecordAndExhibits) ∧
  (¬ a.appellantRepresentedByAttorney →
    a.dppEnsuresRecordAndExhibitsIfAppellantUnrepresented)

theorem rule49a_current_unrepresented_notice_may_be_sent_to_registrar_or_dpp
    (a : Rule49ACriminalAppealCurrent2026)
    (h : Rule49ACurrentAddressNoticeCompliant a)
    (hleave : a.leaveGrantedUnderSections316To319)
    (hunrepresented : ¬ a.legalRepresentativeExists) :
    a.unrepresentedAppellantNotifiesRegistrar ∨
      a.unrepresentedAppellantNotifiesDpp := by
  rcases h hleave with ⟨_, _, hunrepresentedRoute⟩
  exact ((h hleave).2.2 hunrepresented).1

structure Rule50MagistratesAppealCurrent2026 where
  appealNoted : Prop
  appealProsecutedWithinSixtyDays : Prop
  appealDeemedLapsedIfNotProsecutedWithinSixtyDays : Prop
  crossAppealDulyNoted : Prop
  crossAppealDeemedProsecutedWithAppeal : Prop
  appealHasLapsed : Prop
  crossAppealSetDownApplicationWithinTwentyDaysAfterLapse : Prop
  crossAppealDeemedLapsed : Prop
  appellantRepresentedByAttorney : Prop
  appellantAppliesForSetDown : Prop
  daysFromNotingToAppellantSetDownApplication : Nat
  noticeToAllOtherParties : Prop
  appellantFullResidentialAndPostalAddressesProvided : Prop
  appellantAttorneyAddressProvidedIfRepresented : Prop
  respondentAppliesForSetDown : Prop
  daysFromNotingToRespondentSetDownApplication : Nat
  applicationByOrForAppellantOrRespondentReceived : Prop
  appealDeemedDulyProsecuted : Prop
  registrarAssignsHearingDate : Prop
  hearingDateAtLeastFortyDaysAfterApplication : Prop
  allPartiesConsentInWritingToEarlierDate : Prop
  subrule7RequirementsCompliedBeforeDateAssigned : Prop
  partiesAndClerkGivenTwentyDaysWrittenNotice : Prop
  appealSetDownNoticeDelivered : Prop
  crossAppealSetDownNoticeDelivered : Prop
  appealSetDownEffective : Prop
  crossAppealSetDownEffective : Prop
  eJusticeOperational : Prop
  oneRecordCopyFiledAndServed : Prop
  twoRecordCopiesFiledWhenEJusticeUnavailable : Prop
  appealHeardByMoreThanTwoJudges : Prop
  registrarRequestsAdditionalCopies : Prop
  additionalCopiesProvided : Prop
  recordCompleteAndIndexed : Prop
  recordCertifiedByFilerOrPreparer : Prop
  recordDoubleSpacedAndSequentiallyPaginated : Prop
  everyTenthLineNumbered : Prop
  formalDocumentsAffectMerits : Prop
  formalDocumentsOmittedAndListed : Prop
  formalDocumentsOmittedDespiteAffectingMerits : Prop
  nonMeritsExhibitsOrRecordPortionsOmitted : Prop
  writtenConsentForNonMeritsExhibitsOrRecordPortions : Prop
  omissionAgreementSignedAndFiledWithIncompleteRecord : Prop
  courtMayRequireCompleteOriginalRecord : Prop
  specialCaseSubmitted : Prop
  specialCaseExclusivelyPointOfLaw : Prop
  partiesAgreeSpecialCase : Prop
  onlyNecessaryRecordPortionsSubmitted : Prop
  appellantHeadsAtLeastFifteenDaysBeforeHearing : Prop
  appellantHeadsAndAuthoritiesDelivered : Prop
  respondentHeadsAtLeastTenDaysBeforeHearing : Prop
  respondentHeadsAndAuthoritiesDelivered : Prop
  threeAdditionalCopiesOfEachHeadsFiledIfEJusticeUnavailable : Prop
  judgePresidentDirectsUrgentAppeal : Prop
  judgePresidentConsultsParties : Prop
  urgentDisposalTimeAndMannerDirected : Prop

def Rule50CurrentSetDownCompliant (a : Rule50MagistratesAppealCurrent2026) : Prop :=
  (a.appealNoted ∧ ¬ a.appealProsecutedWithinSixtyDays →
    a.appealDeemedLapsedIfNotProsecutedWithinSixtyDays) ∧
  (a.appealHasLapsed →
    a.appealDeemedLapsedIfNotProsecutedWithinSixtyDays) ∧
  (a.crossAppealDulyNoted ∧ a.appealProsecutedWithinSixtyDays →
    a.crossAppealDeemedProsecutedWithAppeal) ∧
  (a.appealHasLapsed ∧ a.crossAppealDulyNoted →
    (a.crossAppealSetDownApplicationWithinTwentyDaysAfterLapse ∨
      a.crossAppealDeemedLapsed)) ∧
  (a.appealNoted →
    ((a.appellantAppliesForSetDown →
      (a.daysFromNotingToAppellantSetDownApplication ≤ 40 ∧
        a.noticeToAllOtherParties ∧
        ((a.appellantFullResidentialAndPostalAddressesProvided ∧
          (¬ a.appellantRepresentedByAttorney ∨
            a.appellantAttorneyAddressProvidedIfRepresented))))) ∧
      (a.respondentAppliesForSetDown →
        (a.daysFromNotingToRespondentSetDownApplication < 60 ∧
          ¬ a.appellantAppliesForSetDown ∧
          a.noticeToAllOtherParties ∧
          ((a.appellantFullResidentialAndPostalAddressesProvided ∧
          (¬ a.appellantRepresentedByAttorney ∨
            a.appellantAttorneyAddressProvidedIfRepresented))))) ∧
      (a.applicationByOrForAppellantOrRespondentReceived →
        (a.appellantAppliesForSetDown ∨ a.respondentAppliesForSetDown)) ∧
      ((a.appellantAppliesForSetDown ∨ a.respondentAppliesForSetDown) →
        a.applicationByOrForAppellantOrRespondentReceived) ∧
    (a.applicationByOrForAppellantOrRespondentReceived →
      (a.appealDeemedDulyProsecuted ∧
        a.registrarAssignsHearingDate ∧
        (a.hearingDateAtLeastFortyDaysAfterApplication ∨
          a.allPartiesConsentInWritingToEarlierDate) ∧
        a.subrule7RequirementsCompliedBeforeDateAssigned ∧
        a.partiesAndClerkGivenTwentyDaysWrittenNotice)) ∧
    (a.appealSetDownNoticeDelivered →
      (a.appealSetDownEffective ∧
        (a.crossAppealDulyNoted → a.crossAppealSetDownEffective))) ∧
    (a.crossAppealSetDownNoticeDelivered →
      (a.crossAppealSetDownEffective ∧
        a.appealSetDownEffective)) ∧
    (a.judgePresidentDirectsUrgentAppeal →
      (a.judgePresidentConsultsParties ∧ a.urgentDisposalTimeAndMannerDirected))))

def Rule50CurrentRecordCompliant (a : Rule50MagistratesAppealCurrent2026) : Prop :=
  (a.eJusticeOperational → a.oneRecordCopyFiledAndServed) ∧
    (¬ a.eJusticeOperational →
      (a.twoRecordCopiesFiledWhenEJusticeUnavailable ∧
        ((a.appealHeardByMoreThanTwoJudges ∧ a.registrarRequestsAdditionalCopies) →
          a.additionalCopiesProvided))) ∧
    a.recordCompleteAndIndexed ∧ a.recordCertifiedByFilerOrPreparer ∧
    a.recordDoubleSpacedAndSequentiallyPaginated ∧ a.everyTenthLineNumbered ∧
    (a.formalDocumentsAffectMerits →
      ¬ a.formalDocumentsOmittedAndListed) ∧
    (¬ a.formalDocumentsAffectMerits →
      a.formalDocumentsOmittedAndListed) ∧
    ¬ a.formalDocumentsOmittedDespiteAffectingMerits ∧
    a.courtMayRequireCompleteOriginalRecord ∧
    (a.nonMeritsExhibitsOrRecordPortionsOmitted →
      (a.writtenConsentForNonMeritsExhibitsOrRecordPortions ∧
        a.omissionAgreementSignedAndFiledWithIncompleteRecord)) ∧
    (a.specialCaseSubmitted →
      (a.specialCaseExclusivelyPointOfLaw ∧ a.partiesAgreeSpecialCase ∧
        a.onlyNecessaryRecordPortionsSubmitted))

def Rule50CurrentHeadsCompliant (a : Rule50MagistratesAppealCurrent2026) : Prop :=
  a.appellantHeadsAtLeastFifteenDaysBeforeHearing ∧
    a.appellantHeadsAndAuthoritiesDelivered ∧
    a.respondentHeadsAtLeastTenDaysBeforeHearing ∧
    a.respondentHeadsAndAuthoritiesDelivered ∧
    (¬ a.eJusticeOperational →
      a.threeAdditionalCopiesOfEachHeadsFiledIfEJusticeUnavailable)

theorem rule50_current_appellant_setdown_application_is_within_forty_days
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentSetDownCompliant a)
    (hnoted : a.appealNoted)
    (happellant : a.appellantAppliesForSetDown) :
    a.daysFromNotingToAppellantSetDownApplication ≤ 40 := by
  have hroute := (h.2.2.2.2 hnoted).1 happellant
  exact hroute.1

theorem rule50_current_respondent_fallback_is_before_sixty_days_and_in_like_manner
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentSetDownCompliant a)
    (hnoted : a.appealNoted)
    (hrespondent : a.respondentAppliesForSetDown) :
    a.daysFromNotingToRespondentSetDownApplication < 60 ∧
      ¬ a.appellantAppliesForSetDown ∧
      a.noticeToAllOtherParties ∧
      ((a.appellantFullResidentialAndPostalAddressesProvided ∧
          (¬ a.appellantRepresentedByAttorney ∨
            a.appellantAttorneyAddressProvidedIfRepresented))) := by
  exact (h.2.2.2.2 hnoted).2.1 hrespondent

theorem rule50_current_appellant_address_requirements
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentSetDownCompliant a)
    (hnoted : a.appealNoted)
    (happellant : a.appellantAppliesForSetDown) :
    a.appellantFullResidentialAndPostalAddressesProvided ∧
      (¬ a.appellantRepresentedByAttorney ∨
        a.appellantAttorneyAddressProvidedIfRepresented) := by
  have hroute := (h.2.2.2.2 hnoted).1 happellant
  exact hroute.2.2

theorem rule50_current_respondent_address_requirements
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentSetDownCompliant a)
    (hnoted : a.appealNoted)
    (hrespondent : a.respondentAppliesForSetDown) :
    a.appellantFullResidentialAndPostalAddressesProvided ∧
      (¬ a.appellantRepresentedByAttorney ∨
        a.appellantAttorneyAddressProvidedIfRepresented) := by
  have hroute := (h.2.2.2.2 hnoted).2.1 hrespondent
  exact hroute.2.2.2


theorem rule50_current_application_deems_appeal_prosecuted
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentSetDownCompliant a)
    (hnoted : a.appealNoted)
    (happlication : a.applicationByOrForAppellantOrRespondentReceived) :
    a.appealDeemedDulyProsecuted :=
  by
    rcases h with ⟨_, _, _, _, hnotedRule⟩
    rcases hnotedRule hnoted with ⟨_, _, _, _, happlicationRoute, _, _, _⟩
    exact (happlicationRoute happlication).1

theorem rule50_current_record_has_2026_ejustice_or_conventional_copy_route
    (a : Rule50MagistratesAppealCurrent2026)
    (h : Rule50CurrentRecordCompliant a) :
    (a.eJusticeOperational → a.oneRecordCopyFiledAndServed) ∧
      (¬ a.eJusticeOperational → a.twoRecordCopiesFiledWhenEJusticeUnavailable) := by
  exact ⟨h.1, fun hoffline => (h.2.1 hoffline).1⟩

/- Rule 1 supplies the court-day meaning for the numeric Rule 51(5)(a) notice period. -/
structure Rule51CriminalAppealCurrent2026 where
  convictedPersonAppealsConvictionSentenceOrOrder : Prop
  prosecutorAppealsDismissalOrOtherDecision : Prop
  directorOfPublicProsecutionsSetsDown : Prop
  registrarSetsDown : Prop
  noticeGivenToAppellantOrLegalRepresentative : Prop
  hearingDayAppointedByJudgePresident : Prop
  appellantRepresentedByLegalRepresentative : Prop
  appellantOrLegalRepresentativeEnsuresRecordBeforeCourt : Prop
  directorOfPublicProsecutionsEnsuresRecordBeforeCourt : Prop
  appellantWrittenArgumentWithinRegistrarTime : Prop
  dppWrittenArgumentWithinRegistrarTime : Prop
  appellantArgumentReferencesRecordAndAuthorities : Prop
  dppArgumentReferencesRecordAndAuthorities : Prop
  appellantListOfAuthoritiesIncluded : Prop
  dppListOfAuthoritiesIncluded : Prop
  eJusticeOperationalForArgument : Prop
  argumentsFiledThroughEJustice : Prop
  fourCopiesFiledSimultaneouslyIfEJusticeNotOperational : Prop
  eJusticeOperationalAndAppellantHasAccess : Prop
  noticeServedThroughEJustice : Prop
  appellantOrRepresentativeProvidedEmail : Prop
  noticeServedByEmail : Prop
  noticeServedBySheriffOrStateAuthorisedPerson : Prop
  addressForServiceProvided : Prop
  addressAppearsOnNoticeOfAppeal : Prop
  addressLaterFurnishedToRegistrarInWriting : Prop
  noOtherMeansAvailable : Prop
  registeredPostUsed : Prop
  section309CNoticeRequired : Prop
  daysNoticeBeforeSection309CHearing : Nat
  shorterNoticePeriodAgreedByAppellantOrRepresentative : Prop
  shorterNoticePeriodAgreedByDppOrDesignatedPerson : Prop
  section309CNoticeSubstantiallyForm25 : Prop
  noticeDeliveredToAppellantOrRepresentative : Prop
  noticeDeliveredToDppOrDesignatedPerson : Prop
  eJusticeOperationalForNotice : Prop
  noticeSentThroughEJustice : Prop
  noticeSentToEmailAddress : Prop
  noticeHandDeliveredToBothRecipients : Prop
  proofOfReceiptIndicatedOnRegistrarCopy : Prop
  appellantIncarcerated : Prop
  noticeDeliveredToCorrectionalCentreHead : Prop
  correctionalCentreHeadHandsHardCopyToAppellant : Prop

def Rule51CurrentSetDownCompliant (a : Rule51CriminalAppealCurrent2026) : Prop :=
  (a.convictedPersonAppealsConvictionSentenceOrOrder ∨
    a.prosecutorAppealsDismissalOrOtherDecision) ∧
  (a.directorOfPublicProsecutionsSetsDown ∨ a.registrarSetsDown) ∧
  a.noticeGivenToAppellantOrLegalRepresentative ∧
  a.hearingDayAppointedByJudgePresident

def Rule51CurrentRecordResponsibilityCompliant
    (a : Rule51CriminalAppealCurrent2026) : Prop :=
  (a.appellantRepresentedByLegalRepresentative →
    a.appellantOrLegalRepresentativeEnsuresRecordBeforeCourt) ∧
  (¬ a.appellantRepresentedByLegalRepresentative →
    a.directorOfPublicProsecutionsEnsuresRecordBeforeCourt)

def Rule51CurrentWrittenArgumentCompliant
    (a : Rule51CriminalAppealCurrent2026) : Prop :=
  a.appellantWrittenArgumentWithinRegistrarTime ∧
  a.dppWrittenArgumentWithinRegistrarTime ∧
  a.appellantArgumentReferencesRecordAndAuthorities ∧
  a.dppArgumentReferencesRecordAndAuthorities ∧
  a.appellantListOfAuthoritiesIncluded ∧
  a.dppListOfAuthoritiesIncluded ∧
  (a.eJusticeOperationalForArgument → a.argumentsFiledThroughEJustice) ∧
  (¬ a.eJusticeOperationalForArgument →
    a.fourCopiesFiledSimultaneouslyIfEJusticeNotOperational)

def Rule51CurrentNoticeServiceCompliant (a : Rule51CriminalAppealCurrent2026) : Prop :=
  (a.noticeServedThroughEJustice →
    a.eJusticeOperationalAndAppellantHasAccess) ∧
  (a.noticeServedByEmail → a.appellantOrRepresentativeProvidedEmail) ∧
  (a.noticeServedBySheriffOrStateAuthorisedPerson →
    a.addressForServiceProvided) ∧
  (a.registeredPostUsed →
    (a.noOtherMeansAvailable ∧
      (a.addressAppearsOnNoticeOfAppeal ∨
        a.addressLaterFurnishedToRegistrarInWriting))) ∧
  (a.noOtherMeansAvailable →
    (¬ a.noticeServedThroughEJustice ∧
      ¬ a.noticeServedByEmail ∧
      ¬ a.noticeServedBySheriffOrStateAuthorisedPerson)) ∧
  (a.noticeServedThroughEJustice ∨ a.noticeServedByEmail ∨
    a.noticeServedBySheriffOrStateAuthorisedPerson ∨ a.registeredPostUsed)

def Rule51CurrentSection309CNoticeCompliant
    (a : Rule51CriminalAppealCurrent2026) : Prop :=
  a.section309CNoticeRequired →
    ((a.daysNoticeBeforeSection309CHearing ≥ 10 ∨
        (a.shorterNoticePeriodAgreedByAppellantOrRepresentative ∧
          a.shorterNoticePeriodAgreedByDppOrDesignatedPerson)) ∧
      a.section309CNoticeSubstantiallyForm25 ∧
      (a.noticeDeliveredToAppellantOrRepresentative ∧
        a.noticeDeliveredToDppOrDesignatedPerson) ∧
      (a.noticeHandDeliveredToBothRecipients →
        a.proofOfReceiptIndicatedOnRegistrarCopy) ∧
      (a.noticeSentThroughEJustice →
        (a.eJusticeOperationalForNotice ∧
          a.eJusticeOperationalAndAppellantHasAccess)) ∧
      (a.noticeSentToEmailAddress →
        a.appellantOrRepresentativeProvidedEmail) ∧
      (a.eJusticeOperationalForNotice →
        (a.noticeSentThroughEJustice ∨ a.noticeSentToEmailAddress ∨
          a.noticeHandDeliveredToBothRecipients)) ∧
      (¬ a.eJusticeOperationalForNotice →
        (a.noticeSentToEmailAddress ∨ a.noticeHandDeliveredToBothRecipients)) ∧
      (a.appellantIncarcerated →
        (a.noticeDeliveredToCorrectionalCentreHead ∧
          a.correctionalCentreHeadHandsHardCopyToAppellant)))

theorem rule51_current_setdown_requires_eligible_appeal_actor_notice_and_judge_president_day
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSetDownCompliant a) :
    (a.convictedPersonAppealsConvictionSentenceOrOrder ∨
      a.prosecutorAppealsDismissalOrOtherDecision) ∧
    (a.directorOfPublicProsecutionsSetsDown ∨ a.registrarSetsDown) ∧
    a.noticeGivenToAppellantOrLegalRepresentative ∧
    a.hearingDayAppointedByJudgePresident :=
  h

theorem rule51_current_record_responsibility_follows_representation_status
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentRecordResponsibilityCompliant a) :
    (a.appellantRepresentedByLegalRepresentative →
      a.appellantOrLegalRepresentativeEnsuresRecordBeforeCourt) ∧
    (¬ a.appellantRepresentedByLegalRepresentative →
      a.directorOfPublicProsecutionsEnsuresRecordBeforeCourt) :=
  h

theorem rule51_current_written_arguments_require_both_parties_and_mutatis_mutandis_content
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentWrittenArgumentCompliant a) :
    a.appellantWrittenArgumentWithinRegistrarTime ∧
    a.dppWrittenArgumentWithinRegistrarTime ∧
    a.appellantArgumentReferencesRecordAndAuthorities ∧
    a.dppArgumentReferencesRecordAndAuthorities ∧
    a.appellantListOfAuthoritiesIncluded ∧
    a.dppListOfAuthoritiesIncluded :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem rule51_current_offline_written_arguments_require_four_simultaneous_copies
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentWrittenArgumentCompliant a)
    (hoffline : ¬ a.eJusticeOperationalForArgument) :
    a.fourCopiesFiledSimultaneouslyIfEJusticeNotOperational :=
  h.2.2.2.2.2.2.2 hoffline

theorem rule51_registered_post_requires_no_other_means_and_rule51_address
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentNoticeServiceCompliant a)
    (hpost : a.registeredPostUsed) :
    a.noOtherMeansAvailable ∧
      (a.addressAppearsOnNoticeOfAppeal ∨
        a.addressLaterFurnishedToRegistrarInWriting) :=
  h.2.2.2.1 hpost

theorem rule51_current_section309c_notice_requires_both_recipients
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSection309CNoticeCompliant a)
    (hrequired : a.section309CNoticeRequired) :
    a.noticeDeliveredToAppellantOrRepresentative ∧
      a.noticeDeliveredToDppOrDesignatedPerson := by
  rcases h hrequired with ⟨_, _, hRecipients, _, _, _, _, _, _⟩
  exact hRecipients

theorem rule51_current_shorter_section309c_notice_requires_both_agreements
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSection309CNoticeCompliant a)
    (hrequired : a.section309CNoticeRequired)
    (hshort : ¬ a.daysNoticeBeforeSection309CHearing ≥ 10) :
    a.shorterNoticePeriodAgreedByAppellantOrRepresentative ∧
      a.shorterNoticePeriodAgreedByDppOrDesignatedPerson := by
  rcases h hrequired with ⟨htiming, _, _, _, _, _, _, _, _⟩
  rcases htiming with hten | hagreed
  · exact False.elim (hshort hten)
  · exact hagreed

def Rule51CurrentIntegratedCompliant (a : Rule51CriminalAppealCurrent2026) : Prop :=
  Rule51CurrentSetDownCompliant a ∧
  Rule51CurrentRecordResponsibilityCompliant a ∧
  Rule51CurrentWrittenArgumentCompliant a ∧
  Rule51CurrentNoticeServiceCompliant a ∧
  Rule51CurrentSection309CNoticeCompliant a

theorem rule51_current_integrated_case_requires_all_rule_51_compliance_dimensions
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentIntegratedCompliant a) :
    Rule51CurrentSetDownCompliant a ∧
    Rule51CurrentRecordResponsibilityCompliant a ∧
    Rule51CurrentWrittenArgumentCompliant a ∧
    Rule51CurrentNoticeServiceCompliant a ∧
    Rule51CurrentSection309CNoticeCompliant a :=
  h

theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSection309CNoticeCompliant a)
    (hrequired : a.section309CNoticeRequired)
    (hincarcerated : a.appellantIncarcerated) :
    a.noticeDeliveredToCorrectionalCentreHead ∧
      a.correctionalCentreHeadHandsHardCopyToAppellant := by
  rcases h hrequired with ⟨_, _, _, _, _, _, _, _, hincarceratedNotice⟩
  exact hincarceratedNotice hincarcerated

structure Rule52SupremeCourtAppealCurrent2026 where
  appealGrantedUnderSection316 : Prop
  appealNotedUnderSection318 : Prop
  reservedQuestionUnderSection319 : Prop
  sixCopiesToSupremeCourtOfAppealForSections316Or318 : Prop
  oneOfSixCopiesCertifiedForSections316Or318 : Prop
  stateReceivesCopiesAsNecessaryForSections316Or318 : Prop
  oneCertifiedCopyToSupremeCourtOfAppealForSection319 : Prop
  oneCopyToStateForSection319 : Prop
  appellantAndStateAgreeToAbbreviatedRecord : Prop
  abbreviatedRecordUsed : Prop
  abbreviatedRecordContainsOnlyAgreedSufficientParts : Prop
  abbreviatedRecordCopyCertified : Prop
  supremeCourtMayRequireWholeRecord : Prop
  appellantRequestsRecordCopy : Prop
  appellantPaysPrescribedCopyFee : Prop
  questionArisesAsToInabilityToPay : Prop
  registrarDeterminesAppellantUnableToPay : Prop
  registrarDecisionOnInabilityIsFinal : Prop
  appellantReceivesCopiesWithoutFee : Prop
  appellantReceivesOrdinaryRecordCopiesForSections316Or318 : Prop
  appellantReceivesElectronicRecordCopyForSection319 : Prop
  appellantIncarcerated : Prop
  hardCopyServedOnCorrectionalCentreHead : Prop
  correctionalCentreHeadHandsRecordToAppellant : Prop
  trialCourtWasCircuitLocalDivision : Prop
  recordsHeldByDivisionRegistrar : Prop
  circuitRecordRegistrarIsCustodianDivisionRegistrar : Prop

def Rule52CurrentAppellantCopyFeeCompliant
    (r : Rule52SupremeCourtAppealCurrent2026) : Prop :=
  (r.registrarDeterminesAppellantUnableToPay →
    (r.questionArisesAsToInabilityToPay ∧
      r.registrarDecisionOnInabilityIsFinal)) ∧
  (r.appellantReceivesCopiesWithoutFee →
    (r.registrarDeterminesAppellantUnableToPay ∧
      r.registrarDecisionOnInabilityIsFinal)) ∧
  (r.appellantReceivesCopiesWithoutFee ∨
    r.appellantPaysPrescribedCopyFee)

def Rule52CurrentRecordTransmissionCompliant
    (r : Rule52SupremeCourtAppealCurrent2026) : Prop :=
  (r.appealGrantedUnderSection316 ∨ r.appealNotedUnderSection318 ∨
    r.reservedQuestionUnderSection319) ∧
  ((r.appealGrantedUnderSection316 ∨ r.appealNotedUnderSection318) →
    (r.sixCopiesToSupremeCourtOfAppealForSections316Or318 ∧
      r.oneOfSixCopiesCertifiedForSections316Or318 ∧
      r.stateReceivesCopiesAsNecessaryForSections316Or318 ∧
      (r.appellantRequestsRecordCopy →
        (r.appellantReceivesOrdinaryRecordCopiesForSections316Or318 ∧
          Rule52CurrentAppellantCopyFeeCompliant r)))) ∧
  (r.reservedQuestionUnderSection319 →
    (r.oneCertifiedCopyToSupremeCourtOfAppealForSection319 ∧
      r.oneCopyToStateForSection319 ∧
      (r.appellantRequestsRecordCopy →
        (r.appellantReceivesElectronicRecordCopyForSection319 ∧
          Rule52CurrentAppellantCopyFeeCompliant r)) ∧
      (r.appellantIncarcerated →
        (r.hardCopyServedOnCorrectionalCentreHead ∧
          r.correctionalCentreHeadHandsRecordToAppellant)))) ∧
  (r.abbreviatedRecordUsed →
    (r.appellantAndStateAgreeToAbbreviatedRecord ∧
      r.abbreviatedRecordContainsOnlyAgreedSufficientParts ∧
      r.abbreviatedRecordCopyCertified ∧
      r.supremeCourtMayRequireWholeRecord)) ∧
  (r.trialCourtWasCircuitLocalDivision →
    (r.recordsHeldByDivisionRegistrar ∧
      r.circuitRecordRegistrarIsCustodianDivisionRegistrar))

theorem rule52_abbreviated_record_requires_party_consent_sufficient_parts_certification_and_whole_record_power
    (r : Rule52SupremeCourtAppealCurrent2026)
    (h : Rule52CurrentRecordTransmissionCompliant r)
    (habbreviated : r.abbreviatedRecordUsed) :
    r.appellantAndStateAgreeToAbbreviatedRecord ∧
      r.abbreviatedRecordContainsOnlyAgreedSufficientParts ∧
      r.abbreviatedRecordCopyCertified ∧
      r.supremeCourtMayRequireWholeRecord := by
  rcases h with ⟨_, _, _, habbreviatedRecord, _⟩
  exact habbreviatedRecord habbreviated

theorem rule52_registrar_poverty_determination_requires_final_decision
    (r : Rule52SupremeCourtAppealCurrent2026)
    (h : Rule52CurrentAppellantCopyFeeCompliant r)
    (hpoverty : r.registrarDeterminesAppellantUnableToPay) :
    r.questionArisesAsToInabilityToPay ∧
      r.registrarDecisionOnInabilityIsFinal :=
  h.1 hpoverty

theorem rule52_free_copy_requires_final_poverty_determination
    (r : Rule52SupremeCourtAppealCurrent2026)
    (h : Rule52CurrentAppellantCopyFeeCompliant r)
    (hFree : r.appellantReceivesCopiesWithoutFee) :
    r.registrarDeterminesAppellantUnableToPay ∧
      r.registrarDecisionOnInabilityIsFinal :=
  h.2.1 hFree

theorem rule52_current_section319_record_has_one_certified_sca_copy
    (r : Rule52SupremeCourtAppealCurrent2026)
    (h : Rule52CurrentRecordTransmissionCompliant r)
    (hreserved : r.reservedQuestionUnderSection319) :
    r.oneCertifiedCopyToSupremeCourtOfAppealForSection319 :=
  by
    rcases h with ⟨_, _, hsection319, _, _⟩
    exact (hsection319 hreserved).1

theorem rule52_current_sections316_318_require_six_sca_copies
    (r : Rule52SupremeCourtAppealCurrent2026)
    (h : Rule52CurrentRecordTransmissionCompliant r)
    (happeal : r.appealGrantedUnderSection316 ∨ r.appealNotedUnderSection318) :
    r.sixCopiesToSupremeCourtOfAppealForSections316Or318 :=
  by
    rcases h with ⟨_, hsections316Or318, _, _, _⟩
    exact (hsections316Or318 happeal).1


/-! ## Rule 52(1)(a)–(c) record-copy routes and incarceration regressions -/

namespace SouthAfricanUniformRules

example : Rule52CurrentRecordTransmissionCompliant
    ({ appealGrantedUnderSection316 := False
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := True
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := False
       oneOfSixCopiesCertifiedForSections316Or318 := False
       stateReceivesCopiesAsNecessaryForSections316Or318 := False
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := True
       oneCopyToStateForSection319 := True
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := False
       abbreviatedRecordContainsOnlyAgreedSufficientParts := False
       abbreviatedRecordCopyCertified := False
       supremeCourtMayRequireWholeRecord := True
       appellantRequestsRecordCopy := True
       appellantPaysPrescribedCopyFee := True
       questionArisesAsToInabilityToPay := False
       registrarDeterminesAppellantUnableToPay := False
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := False
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := True
       appellantIncarcerated := True
       hardCopyServedOnCorrectionalCentreHead := True
       correctionalCentreHeadHandsRecordToAppellant := True
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentRecordTransmissionCompliant, Rule52CurrentAppellantCopyFeeCompliant]

example : Rule52CurrentRecordTransmissionCompliant
    ({ appealGrantedUnderSection316 := True
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := False
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := True
       oneOfSixCopiesCertifiedForSections316Or318 := True
       stateReceivesCopiesAsNecessaryForSections316Or318 := True
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := False
       oneCopyToStateForSection319 := False
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := False
       abbreviatedRecordContainsOnlyAgreedSufficientParts := False
       abbreviatedRecordCopyCertified := False
       supremeCourtMayRequireWholeRecord := False
       appellantRequestsRecordCopy := True
       appellantPaysPrescribedCopyFee := True
       questionArisesAsToInabilityToPay := False
       registrarDeterminesAppellantUnableToPay := False
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := False
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := True
       appellantReceivesElectronicRecordCopyForSection319 := False
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentRecordTransmissionCompliant, Rule52CurrentAppellantCopyFeeCompliant]

example : ¬ Rule52CurrentRecordTransmissionCompliant
    ({ appealGrantedUnderSection316 := True
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := False
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := False
       oneOfSixCopiesCertifiedForSections316Or318 := False
       stateReceivesCopiesAsNecessaryForSections316Or318 := True
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := False
       oneCopyToStateForSection319 := False
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := False
       abbreviatedRecordContainsOnlyAgreedSufficientParts := False
       abbreviatedRecordCopyCertified := False
       supremeCourtMayRequireWholeRecord := False
       appellantRequestsRecordCopy := False
       appellantPaysPrescribedCopyFee := False
       questionArisesAsToInabilityToPay := False
       registrarDeterminesAppellantUnableToPay := False
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := False
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := False
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentRecordTransmissionCompliant]

end SouthAfricanUniformRules

/-! ## Rule 53 — current review record service and access routes under GN R.6975/2025 -/

structure Rule53ReviewRecordAccessCurrent2026 where
  reviewNoticeServedOnDecisionMaker : Prop
  reviewNoticeServedOnAffectedParties : Prop
  recordSentToRegistrarWithinFifteenDays : Prop
  reasonsSentWithRecord : Prop
  decisionMakerNotifiesApplicantOfDispatch : Prop
  eJusticeOperational : Prop
  applicantOrRepresentativeHasEJusticeAccess : Prop
  recordMadeAvailableThroughEJustice : Prop
  applicantOrRepresentativeHasChosenEmailAddress : Prop
  recordSentToEmailAddress : Prop
  hardCopyRecordMadeAvailable : Prop
  prescribedCopyChargePaid : Prop
  applicantMustFurnishRelevantRecordPortions : Prop
  applicantFurnishesPortionsThroughEJustice : Prop
  applicantFurnishesPortionsByEmail : Prop
  applicantLodgesHardCopyPortionsWithRegistrar : Prop
  transcriptionCostsIncurred : Prop
  transcriptionCostsBorneByApplicant : Prop
  transcriptionCostsCostsInCause : Prop

def Rule53CurrentNoticeServiceCompliant
    (r : Rule53ReviewRecordAccessCurrent2026) : Prop :=
  r.reviewNoticeServedOnDecisionMaker ∧ r.reviewNoticeServedOnAffectedParties

def Rule53CurrentRecordDispatchCompliant
    (r : Rule53ReviewRecordAccessCurrent2026) : Prop :=
  r.recordSentToRegistrarWithinFifteenDays ∧
    r.reasonsSentWithRecord ∧ r.decisionMakerNotifiesApplicantOfDispatch

def Rule53CurrentRegistrarAccessCompliant
    (r : Rule53ReviewRecordAccessCurrent2026) : Prop :=
  (r.eJusticeOperational ∧ r.applicantOrRepresentativeHasEJusticeAccess →
    r.recordMadeAvailableThroughEJustice) ∧
  (¬ (r.eJusticeOperational ∧ r.applicantOrRepresentativeHasEJusticeAccess) ∧
    r.applicantOrRepresentativeHasChosenEmailAddress →
      r.recordSentToEmailAddress) ∧
  (¬ (r.eJusticeOperational ∧ r.applicantOrRepresentativeHasEJusticeAccess) ∧
    ¬ r.applicantOrRepresentativeHasChosenEmailAddress →
      (r.hardCopyRecordMadeAvailable ∧ r.prescribedCopyChargePaid))

def Rule53CurrentApplicantRecordPortionsCompliant
    (r : Rule53ReviewRecordAccessCurrent2026) : Prop :=
  r.applicantMustFurnishRelevantRecordPortions →
    (r.eJusticeOperational → r.applicantFurnishesPortionsThroughEJustice) ∧
    (¬ r.eJusticeOperational →
      (r.applicantFurnishesPortionsByEmail ∨
        r.applicantLodgesHardCopyPortionsWithRegistrar))

def Rule53CurrentTranscriptionCostsCompliant
    (r : Rule53ReviewRecordAccessCurrent2026) : Prop :=
  r.transcriptionCostsIncurred →
    (r.transcriptionCostsBorneByApplicant ∧ r.transcriptionCostsCostsInCause)

theorem rule53_current_record_dispatch_due_within_fifteen_days
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentRecordDispatchCompliant r) :
    r.recordSentToRegistrarWithinFifteenDays := h.1

theorem rule53_current_operative_ejustice_record_is_accessed_through_system
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentRegistrarAccessCompliant r)
    (hejustice : r.eJusticeOperational)
    (haccess : r.applicantOrRepresentativeHasEJusticeAccess) :
    r.recordMadeAvailableThroughEJustice :=
  (h.1 ⟨hejustice, haccess⟩)



/-! Rule 53(3)(c): the transcription-cost allocation applies only where costs are incurred. -/

def rule53CurrentRecordAccessFixture : Rule53ReviewRecordAccessCurrent2026 :=
  { reviewNoticeServedOnDecisionMaker := False
    reviewNoticeServedOnAffectedParties := False
    recordSentToRegistrarWithinFifteenDays := False
    reasonsSentWithRecord := False
    decisionMakerNotifiesApplicantOfDispatch := False
    eJusticeOperational := False
    applicantOrRepresentativeHasEJusticeAccess := False
    recordMadeAvailableThroughEJustice := False
    applicantOrRepresentativeHasChosenEmailAddress := False
    recordSentToEmailAddress := False
    hardCopyRecordMadeAvailable := False
    prescribedCopyChargePaid := False
    applicantMustFurnishRelevantRecordPortions := False
    applicantFurnishesPortionsThroughEJustice := False
    applicantFurnishesPortionsByEmail := False
    applicantLodgesHardCopyPortionsWithRegistrar := False
    transcriptionCostsIncurred := False
    transcriptionCostsBorneByApplicant := False
    transcriptionCostsCostsInCause := False }

theorem rule53_current_transcription_costs_are_allocated_if_incurred
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentTranscriptionCostsCompliant r)
    (hCosts : r.transcriptionCostsIncurred) :
    r.transcriptionCostsBorneByApplicant ∧ r.transcriptionCostsCostsInCause :=
  h hCosts

example : Rule53CurrentTranscriptionCostsCompliant
    rule53CurrentRecordAccessFixture := by
  simp [Rule53CurrentTranscriptionCostsCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentTranscriptionCostsCompliant
    { rule53CurrentRecordAccessFixture with
      transcriptionCostsIncurred := True
      transcriptionCostsBorneByApplicant := True
      transcriptionCostsCostsInCause := True } := by
  simp [Rule53CurrentTranscriptionCostsCompliant, rule53CurrentRecordAccessFixture]

example : ¬ Rule53CurrentTranscriptionCostsCompliant
    { rule53CurrentRecordAccessFixture with
      transcriptionCostsIncurred := True
      transcriptionCostsBorneByApplicant := False
      transcriptionCostsCostsInCause := True } := by
  simp [Rule53CurrentTranscriptionCostsCompliant, rule53CurrentRecordAccessFixture]

example : ¬ Rule53CurrentTranscriptionCostsCompliant
    { rule53CurrentRecordAccessFixture with
      transcriptionCostsIncurred := True
      transcriptionCostsBorneByApplicant := True
      transcriptionCostsCostsInCause := False } := by
  simp [Rule53CurrentTranscriptionCostsCompliant, rule53CurrentRecordAccessFixture]


/-! Rule 53(3)(a)–(b): current record-access and return-channel branch proofs. -/

theorem rule53_current_email_access_fallback_requires_chosen_service_address
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentRegistrarAccessCompliant r)
    (hNoEJusticeAccess : ¬ (r.eJusticeOperational ∧
      r.applicantOrRepresentativeHasEJusticeAccess))
    (hEmailChosen : r.applicantOrRepresentativeHasChosenEmailAddress) :
    r.recordSentToEmailAddress :=
  (h.2.1 ⟨hNoEJusticeAccess, hEmailChosen⟩)

theorem rule53_current_hardcopy_fallback_requires_charge_and_delivery
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentRegistrarAccessCompliant r)
    (hNoEJusticeAccess : ¬ (r.eJusticeOperational ∧
      r.applicantOrRepresentativeHasEJusticeAccess))
    (hNoEmail : ¬ r.applicantOrRepresentativeHasChosenEmailAddress) :
    r.hardCopyRecordMadeAvailable ∧ r.prescribedCopyChargePaid :=
  h.2.2 ⟨hNoEJusticeAccess, hNoEmail⟩

theorem rule53_current_applicant_must_return_record_portions_by_permitted_channel
    (r : Rule53ReviewRecordAccessCurrent2026)
    (h : Rule53CurrentApplicantRecordPortionsCompliant r)
    (hMustFurnish : r.applicantMustFurnishRelevantRecordPortions) :
    (r.eJusticeOperational → r.applicantFurnishesPortionsThroughEJustice) ∧
      (¬ r.eJusticeOperational →
        (r.applicantFurnishesPortionsByEmail ∨
          r.applicantLodgesHardCopyPortionsWithRegistrar)) :=
  h hMustFurnish

example : Rule53CurrentRegistrarAccessCompliant
    { rule53CurrentRecordAccessFixture with
      eJusticeOperational := True
      applicantOrRepresentativeHasEJusticeAccess := True
      recordMadeAvailableThroughEJustice := True } := by
  simp [Rule53CurrentRegistrarAccessCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentRegistrarAccessCompliant
    { rule53CurrentRecordAccessFixture with
      eJusticeOperational := False
      applicantOrRepresentativeHasEJusticeAccess := False
      applicantOrRepresentativeHasChosenEmailAddress := True
      recordSentToEmailAddress := True } := by
  simp [Rule53CurrentRegistrarAccessCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentRegistrarAccessCompliant
    { rule53CurrentRecordAccessFixture with
      eJusticeOperational := False
      applicantOrRepresentativeHasEJusticeAccess := False
      applicantOrRepresentativeHasChosenEmailAddress := False
      hardCopyRecordMadeAvailable := True
      prescribedCopyChargePaid := True } := by
  simp [Rule53CurrentRegistrarAccessCompliant, rule53CurrentRecordAccessFixture]

example : ¬ Rule53CurrentRegistrarAccessCompliant
    { rule53CurrentRecordAccessFixture with
      eJusticeOperational := False
      applicantOrRepresentativeHasEJusticeAccess := False
      applicantOrRepresentativeHasChosenEmailAddress := False
      hardCopyRecordMadeAvailable := True
      prescribedCopyChargePaid := False } := by
  simp [Rule53CurrentRegistrarAccessCompliant, rule53CurrentRecordAccessFixture]

example : ¬ Rule53CurrentRegistrarAccessCompliant
    { rule53CurrentRecordAccessFixture with
      eJusticeOperational := True
      applicantOrRepresentativeHasEJusticeAccess := True
      recordMadeAvailableThroughEJustice := False } := by
  simp [Rule53CurrentRegistrarAccessCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentApplicantRecordPortionsCompliant
    { rule53CurrentRecordAccessFixture with
      applicantMustFurnishRelevantRecordPortions := True
      eJusticeOperational := True
      applicantFurnishesPortionsThroughEJustice := True } := by
  simp [Rule53CurrentApplicantRecordPortionsCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentApplicantRecordPortionsCompliant
    { rule53CurrentRecordAccessFixture with
      applicantMustFurnishRelevantRecordPortions := True
      eJusticeOperational := False
      applicantFurnishesPortionsByEmail := True } := by
  simp [Rule53CurrentApplicantRecordPortionsCompliant, rule53CurrentRecordAccessFixture]

example : Rule53CurrentApplicantRecordPortionsCompliant
    { rule53CurrentRecordAccessFixture with
      applicantMustFurnishRelevantRecordPortions := True
      eJusticeOperational := False
      applicantLodgesHardCopyPortionsWithRegistrar := True } := by
  simp [Rule53CurrentApplicantRecordPortionsCompliant, rule53CurrentRecordAccessFixture]

example : ¬ Rule53CurrentApplicantRecordPortionsCompliant
    { rule53CurrentRecordAccessFixture with
      applicantMustFurnishRelevantRecordPortions := True
      eJusticeOperational := False
      applicantFurnishesPortionsByEmail := False
      applicantLodgesHardCopyPortionsWithRegistrar := False } := by
  simp [Rule53CurrentApplicantRecordPortionsCompliant, rule53CurrentRecordAccessFixture]


/-! ## Rule 3A — admission and enrolment as an advocate -/

structure Rule3AAdvocateAdmission where
  applicationHearingDate : GregorianDate
  writtenNoticeToRegistrar : Prop
  noticeGivenAtLeastSixWeeksBeforeHearing : Prop
  supportingDocumentsOriginalAndCopyDelivered : Prop
  applicantIdentityAndDisciplineAffidavitDelivered : Prop
  identityDocumentExamined : Prop
  attorneyOrCommissionerIdentityVerificationAffidavit : Prop
  previouslyAdmittedOrPractisedAsAttorney : Prop
  lawSocietyFitAndProperCertificateDelivered : Prop
  supportingPapersServedOnBarOrSocietySecretary : Prop
  supplementalDocumentsDeliveredBeforeHearing : Prop
  supplementalCopiesServedForthwith : Prop
  admittedAndAuthorisedToEnrol : Prop
  oathOrAffirmationTakenBeforeRegistrar : Prop
  oathSubscribedByApplicant : Prop

def Rule3AInitialApplicationCompliant (a : Rule3AAdvocateAdmission) : Prop :=
  a.writtenNoticeToRegistrar ∧ a.noticeGivenAtLeastSixWeeksBeforeHearing ∧
    a.supportingDocumentsOriginalAndCopyDelivered ∧
    a.applicantIdentityAndDisciplineAffidavitDelivered ∧
    a.identityDocumentExamined ∧ a.attorneyOrCommissionerIdentityVerificationAffidavit ∧
    (a.previouslyAdmittedOrPractisedAsAttorney →
      a.lawSocietyFitAndProperCertificateDelivered) ∧
    a.supportingPapersServedOnBarOrSocietySecretary

def Rule3ASupplementalDocumentsCompliant (a : Rule3AAdvocateAdmission) : Prop :=
  a.supplementalDocumentsDeliveredBeforeHearing →
    a.supplementalCopiesServedForthwith

def Rule3AOathCompliant (a : Rule3AAdvocateAdmission) : Prop :=
  a.admittedAndAuthorisedToEnrol →
    (a.oathOrAffirmationTakenBeforeRegistrar ∧ a.oathSubscribedByApplicant)

theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate
    (a : Rule3AAdvocateAdmission)
    (h : Rule3AInitialApplicationCompliant a)
    (hprior : a.previouslyAdmittedOrPractisedAsAttorney) :
    a.lawSocietyFitAndProperCertificateDelivered :=
  (h.2.2.2.2.2.2.1 hprior)

theorem rule3a_admission_requires_oath_or_affirmation
    (a : Rule3AAdvocateAdmission)
    (h : Rule3AOathCompliant a)
    (hadmitted : a.admittedAndAuthorisedToEnrol) :
    a.oathOrAffirmationTakenBeforeRegistrar :=
  (h hadmitted).1

/-! ## Rule 16A — amicus curiae participation -/

structure Rule16AAmicusApplication where
  constitutionalIssueRaised : Prop
  noticeGivenToRegistrarWhenPleadingOrAffidavitFiled : Prop
  noticeClearlyAndSuccinctlyDescribesIssue : Prop
  registrarPlacesNoticeOnDesignatedBoard : Prop
  noticeStampedWithPostingDate : Prop
  noticeRemainsPostedForTwentyDays : Prop
  interestedPartySeeksAdmission : Prop
  writtenConsentOfAllPartiesObtainedWithinTwentyDays : Prop
  writtenTermsAndConditionsAgreed : Prop
  consentLodgedWithRegistrarWithinFiveDays : Prop
  amicusCompliesWithAgreedWrittenArgumentTimes : Prop
  noWrittenConsentObtained : Prop
  applicationMadeWithinFiveDaysAfterTwentyDayPeriod : Prop
  applicationBrieflyDescribesAmicusInterest : Prop
  submissionsClearlyAndSuccinctlySetOut : Prop
  submissionsRelevantAndLikelyToAssistCourt : Prop
  submissionsDifferentFromOtherParties : Prop
  applicationServedOnAllParties : Prop
  opponentAnsweringAffidavitWithinFiveDays : Prop
  answeringAffidavitStatesGroundsOfOpposition : Prop
  courtDeterminesAdmissionAndTerms : Prop
  courtDispensesWithRequirementsInInterestsOfJustice : Prop

def Rule16AConstitutionalNoticeCompliant (a : Rule16AAmicusApplication) : Prop :=
  a.constitutionalIssueRaised →
    (a.noticeGivenToRegistrarWhenPleadingOrAffidavitFiled ∧
      a.noticeClearlyAndSuccinctlyDescribesIssue ∧
      a.registrarPlacesNoticeOnDesignatedBoard ∧ a.noticeStampedWithPostingDate ∧
      a.noticeRemainsPostedForTwentyDays)

def Rule16AConsentAdmissionCompliant (a : Rule16AAmicusApplication) : Prop :=
  a.interestedPartySeeksAdmission →
    (a.writtenConsentOfAllPartiesObtainedWithinTwentyDays ∧
      a.writtenTermsAndConditionsAgreed ∧
      a.consentLodgedWithRegistrarWithinFiveDays ∧
      a.amicusCompliesWithAgreedWrittenArgumentTimes)

def Rule16AContestedAdmissionCompliant (a : Rule16AAmicusApplication) : Prop :=
  (a.noWrittenConsentObtained ∧
    a.applicationMadeWithinFiveDaysAfterTwentyDayPeriod) →
      (a.applicationBrieflyDescribesAmicusInterest ∧
        a.submissionsClearlyAndSuccinctlySetOut ∧
        a.submissionsRelevantAndLikelyToAssistCourt ∧
        a.submissionsDifferentFromOtherParties ∧ a.applicationServedOnAllParties)

def Rule16AOppositionCompliant (a : Rule16AAmicusApplication) : Prop :=
  a.opponentAnsweringAffidavitWithinFiveDays →
    a.answeringAffidavitStatesGroundsOfOpposition

def Rule16ACourtControl (a : Rule16AAmicusApplication) : Prop :=
  a.interestedPartySeeksAdmission →
    (a.courtDeterminesAdmissionAndTerms ∨
      a.courtDispensesWithRequirementsInInterestsOfJustice)

theorem rule16a_consent_route_requires_lodgement_within_five_days
    (a : Rule16AAmicusApplication)
    (h : Rule16AConsentAdmissionCompliant a)
    (hseeks : a.interestedPartySeeksAdmission) :
    a.consentLodgedWithRegistrarWithinFiveDays :=
  (h hseeks).2.2.1

theorem rule16a_contested_route_requires_service_on_all_parties
    (a : Rule16AAmicusApplication)
    (h : Rule16AContestedAdmissionCompliant a)
    (htrigger : a.noWrittenConsentObtained ∧
      a.applicationMadeWithinFiveDaysAfterTwentyDayPeriod) :
    a.applicationServedOnAllParties :=
  (h htrigger).2.2.2.2

/-! ## Rule 47A — legal-aid security exemption -/

structure Rule47ALegalAidSecurity where
  legalAidRenderedByStatutorilyEstablishedBoard : Prop
  securityForOpposingPartyCostsDemanded : Prop
  courtDirectsSecurityDespiteExemption : Prop

def Rule47ASecurityExemptionApplies (a : Rule47ALegalAidSecurity) : Prop :=
  a.legalAidRenderedByStatutorilyEstablishedBoard →
    (¬ a.securityForOpposingPartyCostsDemanded ∨
      a.courtDirectsSecurityDespiteExemption)

theorem rule47a_legal_aid_recipient_not_compelled_to_give_security
    (a : Rule47ALegalAidSecurity)
    (h : Rule47ASecurityExemptionApplies a)
    (haided : a.legalAidRenderedByStatutorilyEstablishedBoard)
    (hnocourtorder : ¬ a.courtDirectsSecurityDespiteExemption) :
    ¬ a.securityForOpposingPartyCostsDemanded := by
  rcases h haided with hexempt | hcourt
  · exact hexempt
  · exact False.elim (hnocourtorder hcourt)

/-! ## Rule 68A — non-criminal intermediary fees and allowances -/

structure Rule68AIntermediaryAllowance where
  intermediaryNotFullTimeStateEmployee : Prop
  intermediaryAppointedUnderSection37A1 : Prop
  hoursOrPartAppearedInCourt : Nat
  dailyAppearanceFeeCents : Nat
  publicTransportUsed : Prop
  leastExpensivePublicFareShortestRoute : Prop
  privateTransportUsed : Prop
  publicServiceMileageAllowanceApplied : Prop
  engineCapacityWithin1551To1750Maximum : Prop
  parkingOrTollClaimed : Prop
  satisfactoryProofOfParkingOrToll : Prop
  reasonableActualParkingOrTollExpense : Prop
  residenceAndBusinessAtDifferentLocations : Prop
  closerLocationUsedOrCourtDirectedAlternative : Prop
  absenceHours : Nat
  publicServiceSubsistenceRateApplied : Prop
  reasonableActualSubsistenceExpenses : Prop
  corroborativeSubsistenceDocumentsProvided : Prop
  fullAbsencePeriodClaimed : Prop
  travelDistanceKilometres : Nat
  twentyFourHoursAllowedPerSixHundredKmOrPart : Prop
  fareIncludesMealsAndAccommodation : Prop
  subsistenceAllowanceClaimed : Prop

def Rule68AAppearanceFeeCompliant (a : Rule68AIntermediaryAllowance) : Prop :=
  a.intermediaryNotFullTimeStateEmployee ∧ a.intermediaryAppointedUnderSection37A1 ∧
    a.dailyAppearanceFeeCents =
      min (a.hoursOrPartAppearedInCourt * 21000) 168000

def Rule68ATransportAllowanceCompliant (a : Rule68AIntermediaryAllowance) : Prop :=
  (a.publicTransportUsed → a.leastExpensivePublicFareShortestRoute) ∧
    (a.privateTransportUsed →
      (a.publicServiceMileageAllowanceApplied ∧
        a.engineCapacityWithin1551To1750Maximum)) ∧
    (a.parkingOrTollClaimed →
      (a.satisfactoryProofOfParkingOrToll ∧
        a.reasonableActualParkingOrTollExpense)) ∧
    (a.residenceAndBusinessAtDifferentLocations →
      a.closerLocationUsedOrCourtDirectedAlternative)

def Rule68ASubsistenceAllowanceCompliant (a : Rule68AIntermediaryAllowance) : Prop :=
  (a.absenceHours ≥ 24 → a.publicServiceSubsistenceRateApplied) ∧
    (a.absenceHours < 24 →
      (a.reasonableActualSubsistenceExpenses ∧
        a.corroborativeSubsistenceDocumentsProvided)) ∧
    (a.subsistenceAllowanceClaimed →
      (a.fullAbsencePeriodClaimed ∧
        a.twentyFourHoursAllowedPerSixHundredKmOrPart ∧
        ¬ a.fareIncludesMealsAndAccommodation))

theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily
    (a : Rule68AIntermediaryAllowance)
    (h : Rule68AAppearanceFeeCompliant a) :
    a.dailyAppearanceFeeCents =
      min (a.hoursOrPartAppearedInCourt * 21000) 168000 := h.2.2

theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents
    (a : Rule68AIntermediaryAllowance)
    (h : Rule68ASubsistenceAllowanceCompliant a)
    (hshort : a.absenceHours < 24) :
    a.reasonableActualSubsistenceExpenses ∧
      a.corroborativeSubsistenceDocumentsProvided :=
  (h.2.1 hshort)

/-! ## Rule 69 — Superior Courts legal-practitioner fee tariff -/

structure Rule69AdvocateTariffApplication where
  moreThanOneAppearingPractitionerIncludedInPartyPartyBill : Prop
  courtAuthorisesMultiplePractitioners : Prop
  additionalPractitionerFeesOnCourtDirectedScale : Prop
  scaleASelected : Prop
  scaleBSelected : Prop
  scaleCSelected : Prop
  scaleQuarterHourFeeCents : Nat
  unopposedApplicationAppearance : Prop
  minimumOneHourCharged : Prop
  opposedApplicationFirstDayFee : Prop
  subsequentOpposedDaysChargedByQuarterHour : Prop
  trialAppearanceDayFeeIncludesPreparationConsultation : Prop
  workChargedByQuarterHour : Prop
  reservationCancellationChargeApplied : Prop
  settledWithdrawnOrPostponedOnSetDownOrWithinTwoDays : Prop
  settledWithdrawnOrPostponedThreeToSevenDaysBefore : Prop
  settledWithdrawnOrPostponedMoreThanSevenDaysBefore : Prop
  fullFirstDayReservationFee : Prop
  twoThirdsDayReservationFee : Prop
  noReservationFee : Prop

def Rule69MultiplePractitionerFeesCompliant (a : Rule69AdvocateTariffApplication) : Prop :=
  a.moreThanOneAppearingPractitionerIncludedInPartyPartyBill →
    (a.courtAuthorisesMultiplePractitioners ∧
      a.additionalPractitionerFeesOnCourtDirectedScale)

def Rule69ScaleFeeCompliant (a : Rule69AdvocateTariffApplication) : Prop :=
  (a.scaleASelected → a.scaleQuarterHourFeeCents = 37500) ∧
    (a.scaleBSelected → a.scaleQuarterHourFeeCents = 75000) ∧
    (a.scaleCSelected → a.scaleQuarterHourFeeCents = 112500)

def Rule69AppearanceFeeCompliant (a : Rule69AdvocateTariffApplication) : Prop :=
  (a.unopposedApplicationAppearance → a.minimumOneHourCharged) ∧
    (a.opposedApplicationFirstDayFee →
      a.trialAppearanceDayFeeIncludesPreparationConsultation) ∧
    (a.subsequentOpposedDaysChargedByQuarterHour → a.workChargedByQuarterHour)

def Rule69ReservationFeeCompliant (a : Rule69AdvocateTariffApplication) : Prop :=
  a.reservationCancellationChargeApplied →
    ((a.settledWithdrawnOrPostponedOnSetDownOrWithinTwoDays →
      a.fullFirstDayReservationFee) ∧
      (a.settledWithdrawnOrPostponedThreeToSevenDaysBefore →
        a.twoThirdsDayReservationFee) ∧
      (a.settledWithdrawnOrPostponedMoreThanSevenDaysBefore →
        a.noReservationFee))

theorem rule69_multiple_appearing_practitioners_require_court_authorisation
    (a : Rule69AdvocateTariffApplication)
    (h : Rule69MultiplePractitionerFeesCompliant a)
    (hmultiple : a.moreThanOneAppearingPractitionerIncludedInPartyPartyBill) :
    a.courtAuthorisesMultiplePractitioners :=
  (h hmultiple).1

theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before
    (a : Rule69AdvocateTariffApplication)
    (h : Rule69ReservationFeeCompliant a)
    (hcharged : a.reservationCancellationChargeApplied)
    (hmore : a.settledWithdrawnOrPostponedMoreThanSevenDaysBefore) :
    a.noReservationFee :=
  (h hcharged).2.2 hmore



/-! ## Rule 16 — representation, termination and withdrawal of attorneys -/

structure Rule16RepresentationStatus where
  attorneyActsForParty : Prop
  attorneyNotifiesAllOtherParties : Prop
  attorneySuppliesServiceAddress : Prop
  partyTerminatesAttorneyAuthority : Prop
  terminationNoticeGivenToRegistrar : Prop
  terminationNoticeGivenToAllOtherParties : Prop
  newAttorneyAppointed : Prop
  newAttorneyNameAndAddressProvided : Prop
  partyActsInPerson : Prop
  selfRepresentedServiceAddressWithinTwentyFiveKm : Prop
  selfRepresentedEmailProvidedIfAvailable : Prop
  selfRepresentedPostalOrFaxProvidedIfAvailable : Prop
  newServiceAddressNoticeReceived : Prop
  noticeAddressBecomesServiceAddress : Prop
  priorServiceDulyEffectedElsewhere : Prop
  priorServiceRemainsValid : Prop
  courtOrdersOtherwiseOnPriorServiceValidity : Prop
  attorneyCeasesToAct : Prop
  withdrawalNoticeSentByFaxOrEmail : Prop
  faxOrEmailNoticeCompliesWithRule4A : Prop
  formerClientNotifiesRegistrarAndAllOtherPartiesOfNewAddress : Prop
  attorneyNotifiesFormerClientRegistrarAndOtherParties : Prop
  formerClientNewAddressWithinTenDays : Prop
  subsequentServiceCostsIncurred : Prop
  courtOrdersOtherwiseOnServiceCosts : Prop
  liableForSubsequentServiceCosts : Prop
  registrarNoticeStatesRecipientsAndServiceDetails : Prop
  formerClientNoticeExplainsTenDayDuty : Prop

def Rule16InitialRepresentationNoticeCompliant (r : Rule16RepresentationStatus) : Prop :=
  r.attorneyActsForParty →
    (r.attorneyNotifiesAllOtherParties ∧ r.attorneySuppliesServiceAddress)

def Rule16TerminationNoticeCompliant (r : Rule16RepresentationStatus) : Prop :=
  r.partyTerminatesAttorneyAuthority →
    (r.terminationNoticeGivenToRegistrar ∧ r.terminationNoticeGivenToAllOtherParties ∧
      (r.newAttorneyAppointed → r.newAttorneyNameAndAddressProvided) ∧
      (r.partyActsInPerson →
        (r.selfRepresentedServiceAddressWithinTwentyFiveKm ∧
          r.selfRepresentedEmailProvidedIfAvailable ∧
          r.selfRepresentedPostalOrFaxProvidedIfAvailable)))

def Rule16ServiceAddressEffect (r : Rule16RepresentationStatus) : Prop :=
  r.newServiceAddressNoticeReceived →
    (r.noticeAddressBecomesServiceAddress ∧
      (r.priorServiceDulyEffectedElsewhere →
        (r.priorServiceRemainsValid ∨
          r.courtOrdersOtherwiseOnPriorServiceValidity)))

def Rule16AttorneyWithdrawalNoticeCompliant (r : Rule16RepresentationStatus) : Prop :=
  r.attorneyCeasesToAct →
    (r.attorneyNotifiesFormerClientRegistrarAndOtherParties ∧
      r.registrarNoticeStatesRecipientsAndServiceDetails ∧
      r.formerClientNoticeExplainsTenDayDuty ∧
      (r.withdrawalNoticeSentByFaxOrEmail →
        r.faxOrEmailNoticeCompliesWithRule4A))

def Rule16FormerClientAddressAndCosts (r : Rule16RepresentationStatus) : Prop :=
  r.attorneyCeasesToAct →
    ((r.formerClientNewAddressWithinTenDays →
        r.formerClientNotifiesRegistrarAndAllOtherPartiesOfNewAddress) ∧
      (¬ r.formerClientNewAddressWithinTenDays →
        (r.subsequentServiceCostsIncurred →
          (r.courtOrdersOtherwiseOnServiceCosts ∨ r.liableForSubsequentServiceCosts))))

theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties
    (r : Rule16RepresentationStatus)
    (h : Rule16AttorneyWithdrawalNoticeCompliant r)
    (hceases : r.attorneyCeasesToAct) :
    r.attorneyNotifiesFormerClientRegistrarAndOtherParties :=
  (h hceases).1

theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable
    (r : Rule16RepresentationStatus)
    (h : Rule16FormerClientAddressAndCosts r)
    (hceases : r.attorneyCeasesToAct)
    (hnoaddress : ¬ r.formerClientNewAddressWithinTenDays)
    (hcosts : r.subsequentServiceCostsIncurred)
    (hnoorder : ¬ r.courtOrdersOtherwiseOnServiceCosts) :
    r.liableForSubsequentServiceCosts := by
  rcases (h hceases).2 hnoaddress hcosts with horder | hliable
  · exact False.elim (hnoorder horder)
  · exact hliable

theorem rule16_service_address_change_preserves_prior_valid_service
    (r : Rule16RepresentationStatus)
    (h : Rule16ServiceAddressEffect r)
    (hnotice : r.newServiceAddressNoticeReceived)
    (hprior : r.priorServiceDulyEffectedElsewhere) :
    r.noticeAddressBecomesServiceAddress ∧
      (r.priorServiceRemainsValid ∨
        r.courtOrdersOtherwiseOnPriorServiceValidity) := by
  exact ⟨(h hnotice).1, (h hnotice).2 hprior⟩

theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a
    (r : Rule16RepresentationStatus)
    (h : Rule16AttorneyWithdrawalNoticeCompliant r)
    (hceases : r.attorneyCeasesToAct)
    (hfax : r.withdrawalNoticeSentByFaxOrEmail) :
    r.faxOrEmailNoticeCompliesWithRule4A :=
  (h hceases).2.2.2 hfax

theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties
    (r : Rule16RepresentationStatus)
    (h : Rule16FormerClientAddressAndCosts r)
    (hceases : r.attorneyCeasesToAct)
    (htimely : r.formerClientNewAddressWithinTenDays) :
    r.formerClientNotifiesRegistrarAndAllOtherPartiesOfNewAddress :=
  (h hceases).1 htimely

example (r : Rule16RepresentationStatus)
    (h : Rule16ServiceAddressEffect r)
    (hnotice : r.newServiceAddressNoticeReceived)
    (hprior : r.priorServiceDulyEffectedElsewhere)
    (hnotValid : ¬ r.priorServiceRemainsValid)
    (hnoCourtOrder : ¬ r.courtOrdersOtherwiseOnPriorServiceValidity) :
    False := by
  rcases rule16_service_address_change_preserves_prior_valid_service
      r h hnotice hprior with ⟨_, hpriorRoute⟩
  rcases hpriorRoute with hvalid | horder
  · exact hnotValid hvalid
  · exact hnoCourtOrder horder

example (r : Rule16RepresentationStatus)
    (h : Rule16AttorneyWithdrawalNoticeCompliant r)
    (hceases : r.attorneyCeasesToAct)
    (hfax : r.withdrawalNoticeSentByFaxOrEmail)
    (hnotRule4A : ¬ r.faxOrEmailNoticeCompliesWithRule4A) :
    False :=
  hnotRule4A (rule16_fax_or_email_withdrawal_notice_requires_rule4a
    r h hceases hfax)

example (r : Rule16RepresentationStatus)
    (h : Rule16FormerClientAddressAndCosts r)
    (hceases : r.attorneyCeasesToAct)
    (htimely : r.formerClientNewAddressWithinTenDays)
    (hnotNotified : ¬ r.formerClientNotifiesRegistrarAndAllOtherPartiesOfNewAddress) :
    False :=
  hnotNotified (rule16_timely_new_address_must_be_notified_to_registrar_and_parties
    r h hceases htimely)





/-! ## Rule 7 — authority to act and powers of attorney -/

structure Rule7AuthorityToAct where
  personActsForParty : Prop
  authorityDisputedWithinTenDaysAfterComingToNotice : Prop
  courtGrantsLeaveForLateDisputeOnGoodCause : Prop
  disputeBeforeJudgment : Prop
  personCeasesToActAfterDispute : Prop
  personSatisfiesCourtOfAuthority : Prop
  courtPostponesHearingToEstablishAuthority : Prop
  attorneySetsDownAppeal : Prop
  powerOfAttorneyFiledWithHearingDateApplication : Prop
  attorneyInstructsAdvocateForNonSetdownParty : Prop
  powerOfAttorneyFiledBeforeHearing : Prop
  powerSignedByOrForParty : Prop
  powerDulyExecuted : Prop
  signedOnBehalfOfParty : Prop
  proofOfSigningAuthorityProducedToRegistrar : Prop
  registrarNotesProofOnPower : Prop
  stateAttorneyOrDeputyOrProfessionalAssistantActs : Prop
  attorneyInstructedInWritingByStateAttorneyOrDeputy : Prop
  stateAttorneyActsInOfficialCapacity : Prop

def Rule7AuthorityDisputeCompliant (a : Rule7AuthorityToAct) : Prop :=
  a.personActsForParty →
    (a.authorityDisputedWithinTenDaysAfterComingToNotice ∨
      (a.courtGrantsLeaveForLateDisputeOnGoodCause ∧ a.disputeBeforeJudgment))

def Rule7AuthorityAfterDisputeCompliant (a : Rule7AuthorityToAct) : Prop :=
  (a.authorityDisputedWithinTenDaysAfterComingToNotice ∨
    a.courtGrantsLeaveForLateDisputeOnGoodCause) →
      (a.personCeasesToActAfterDispute ∨ a.personSatisfiesCourtOfAuthority)

def Rule7AppealPowerCompliant (a : Rule7AuthorityToAct) : Prop :=
  (a.attorneySetsDownAppeal → a.powerOfAttorneyFiledWithHearingDateApplication) ∧
    (a.attorneyInstructsAdvocateForNonSetdownParty →
      a.powerOfAttorneyFiledBeforeHearing)

def Rule7PowerExecutionCompliant (a : Rule7AuthorityToAct) : Prop :=
  a.powerSignedByOrForParty ∧ a.powerDulyExecuted ∧
    (a.signedOnBehalfOfParty →
      (a.proofOfSigningAuthorityProducedToRegistrar ∧ a.registrarNotesProofOnPower))

def Rule7StateAttorneyExemption (a : Rule7AuthorityToAct) : Prop :=
  (a.stateAttorneyOrDeputyOrProfessionalAssistantActs ∧
    a.stateAttorneyActsInOfficialCapacity) ∨
  (a.attorneyInstructedInWritingByStateAttorneyOrDeputy ∧
    a.stateAttorneyActsInOfficialCapacity)

theorem rule7_attorney_appeal_setdown_requires_filed_power
    (a : Rule7AuthorityToAct)
    (h : Rule7AppealPowerCompliant a)
    (hsetsdown : a.attorneySetsDownAppeal) :
    a.powerOfAttorneyFiledWithHearingDateApplication :=
  (h.1 hsetsdown)

theorem rule7_power_signed_for_party_requires_proof_of_signing_authority
    (a : Rule7AuthorityToAct)
    (h : Rule7PowerExecutionCompliant a)
    (hsigned : a.signedOnBehalfOfParty) :
    a.proofOfSigningAuthorityProducedToRegistrar :=
  (h.2.2 hsigned).1

/-! ## Rule 19 — notice of intention to defend -/

structure Rule19NoticeToDefend where
  summonsServed : Prop
  ordinaryCivilDefendant : Prop
  stateOrExecutiveOfficeDefendant : Prop
  ordinaryNoticeWithinTenDaysExcludingVacation : Prop
  stateNoticeAtLeastTwentyDays : Prop
  courtAuthorisesShorterStatePeriod : Prop
  fullResidentialOrBusinessAddressProvided : Prop
  postalAddressProvided : Prop
  registrarAddressWithinTwentyFiveKilometresProvided : Prop
  registrarAddressNotPostOfficeBoxOrPosteRestante : Prop
  emailAddressProvidedIfAvailable : Prop
  facsimileAddressProvidedIfAvailable : Prop
  preferredAlternativeServiceMethodSpecified : Prop
  plaintiffConsentsInWritingToEmailOrFax : Prop
  courtGrantsAlternativeServiceConsent : Prop
  noticeOfIntentionToDefendDelivered : Prop
  defendantObjectsToJurisdictionOrIrregularity : Prop
  jurisdictionOrIrregularityObjectionPreserved : Prop
  lateNoticeDeliveredBeforeDefaultJudgment : Prop
  plaintiffAppliedForDefaultJudgmentBeforeLateNotice : Prop
  plaintiffCostsOfLateNoticePayable : Prop

def Rule19OrdinaryNoticeCompliant (n : Rule19NoticeToDefend) : Prop :=
  n.summonsServed ∧ n.ordinaryCivilDefendant →
    n.ordinaryNoticeWithinTenDaysExcludingVacation

def Rule19StateNoticeCompliant (n : Rule19NoticeToDefend) : Prop :=
  n.summonsServed ∧ n.stateOrExecutiveOfficeDefendant →
    (n.stateNoticeAtLeastTwentyDays ∨ n.courtAuthorisesShorterStatePeriod)

def Rule19ServiceAddressCompliant (n : Rule19NoticeToDefend) : Prop :=
  n.fullResidentialOrBusinessAddressProvided ∧ n.postalAddressProvided ∧
    n.registrarAddressWithinTwentyFiveKilometresProvided ∧
    n.registrarAddressNotPostOfficeBoxOrPosteRestante ∧
    n.emailAddressProvidedIfAvailable ∧ n.facsimileAddressProvidedIfAvailable

def Rule19AlternativeServiceCompliant (n : Rule19NoticeToDefend) : Prop :=
  n.preferredAlternativeServiceMethodSpecified →
    (n.plaintiffConsentsInWritingToEmailOrFax ∨ n.courtGrantsAlternativeServiceConsent)

def Rule19LateNoticeAndCosts (n : Rule19NoticeToDefend) : Prop :=
  n.lateNoticeDeliveredBeforeDefaultJudgment →
    (n.plaintiffAppliedForDefaultJudgmentBeforeLateNotice →
      n.plaintiffCostsOfLateNoticePayable)

theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens
    (n : Rule19NoticeToDefend)
    (h : Rule19StateNoticeCompliant n)
    (hsummons : n.summonsServed)
    (hstate : n.stateOrExecutiveOfficeDefendant)
    (hnocourtshortening : ¬ n.courtAuthorisesShorterStatePeriod) :
    n.stateNoticeAtLeastTwentyDays := by
  rcases h ⟨hsummons, hstate⟩ with hdays | hshort
  · exact hdays
  · exact False.elim (hnocourtshortening hshort)

def Rule19NoWaiverOfJurisdictionOrIrregularity (n : Rule19NoticeToDefend) : Prop :=
  n.noticeOfIntentionToDefendDelivered →
    n.jurisdictionOrIrregularityObjectionPreserved

theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection
    (n : Rule19NoticeToDefend)
    (h : Rule19NoWaiverOfJurisdictionOrIrregularity n)
    (hnotice : n.noticeOfIntentionToDefendDelivered) :
    n.jurisdictionOrIrregularityObjectionPreserved :=
  h hnotice

theorem rule19_late_notice_after_default_application_carries_costs
    (n : Rule19NoticeToDefend)
    (h : Rule19LateNoticeAndCosts n)
    (hlate : n.lateNoticeDeliveredBeforeDefaultJudgment)
    (happlication : n.plaintiffAppliedForDefaultJudgmentBeforeLateNotice) :
    n.plaintiffCostsOfLateNoticePayable :=
  (h hlate) happlication



/-! ## Rule 38A — court referral to a referee -/

structure Rule38ARefereeReferral where
  civilProceedings : Prop
  partiesConsentToReferral : Prop
  writtenConsentSignedByAllParties : Prop
  refereeIdentityAndFullNamesSpecified : Prop
  refereeWorkAddressSpecified : Prop
  refereeExpertiseSpecified : Prop
  refereeHourlyOrDailyRatesSpecified : Prop
  remunerationAgreementSpecified : Prop
  factualIssuesSuccinctlyIdentified : Prop
  documentsAndMaterialsIdentified : Prop
  proposedRefereePowersIdentified : Prop
  reportTimeframeSpecifiedWhereAppropriate : Prop
  courtConfirmsRefereePowersInOrder : Prop
  originalWrittenConsentProvidedToCourt : Prop
  writtenReasonsForReferralProvided : Prop
  submissionsExplainRefereeSuitability : Prop
  refereeWrittenConsentProvided : Prop
  refereeConfirmsAvailability : Prop
  refereeConfirmsNecessaryExpertise : Prop
  partiesAgreedRemuneration : Prop
  courtAskedToFixRemunerationIfNoAgreement : Prop

def Rule38AReferralPermitted (r : Rule38ARefereeReferral) : Prop :=
  r.civilProceedings ∧ r.partiesConsentToReferral

def Rule38AWrittenConsentCompliant (r : Rule38ARefereeReferral) : Prop :=
  r.writtenConsentSignedByAllParties ∧
    r.refereeIdentityAndFullNamesSpecified ∧ r.refereeWorkAddressSpecified ∧
    r.refereeExpertiseSpecified ∧ r.refereeHourlyOrDailyRatesSpecified ∧
    r.remunerationAgreementSpecified ∧ r.factualIssuesSuccinctlyIdentified ∧
    r.documentsAndMaterialsIdentified ∧ r.proposedRefereePowersIdentified ∧
    r.reportTimeframeSpecifiedWhereAppropriate

def Rule38AReferralApplicationCompliant (r : Rule38ARefereeReferral) : Prop :=
  r.originalWrittenConsentProvidedToCourt ∧ r.writtenReasonsForReferralProvided ∧
    r.submissionsExplainRefereeSuitability ∧ r.refereeWrittenConsentProvided ∧
    r.refereeConfirmsAvailability ∧ r.refereeConfirmsNecessaryExpertise ∧
    r.courtConfirmsRefereePowersInOrder

def Rule38ARemunerationCompliant (r : Rule38ARefereeReferral) : Prop :=
  r.partiesAgreedRemuneration ∨ r.courtAskedToFixRemunerationIfNoAgreement

theorem rule38a_referral_requires_written_party_consent
    (r : Rule38ARefereeReferral)
    (h : Rule38AWrittenConsentCompliant r) :
    r.writtenConsentSignedByAllParties := h.1

theorem rule38a_referee_powers_require_court_confirmation
    (r : Rule38ARefereeReferral)
    (h : Rule38AReferralApplicationCompliant r) :
    r.courtConfirmsRefereePowersInOrder := h.2.2.2.2.2.2

/-! ## Rule 39 — trial sequence, default, evidence burdens and record -/

structure Rule39TrialProcedure where
  trialCalled : Prop
  plaintiffAppears : Prop
  defendantAppears : Prop
  plaintiffBearsBurdenOfProof : Prop
  defendantBearsBurdenOfProof : Prop
  plaintiffMayBrieflyOutlineFactsWhenBurdenOnPlaintiff : Prop
  defendantMayBrieflyOutlineFactsWhenBurdenOnDefendant : Prop
  absolutionNotAppliedOrRefused : Prop
  defendantCaseNotClosed : Prop
  defendantMayBrieflyOutlineFactsAfterPlaintiffCase : Prop
  partyRepresented : Prop
  onlyOneAdvocateExaminesEachWitnessForEachParty : Prop
  debtOrLiquidatedDemand : Prop
  courtOrdersEvidenceOnLiquidatedDemand : Prop
  evidenceTenderedForLiquidatedDemand : Prop
  plaintiffDischargesBurden : Prop
  judgmentGivenForProvedClaim : Prop
  defendantBarredByPleadingDefault : Prop
  caseSetDownForHearing : Prop
  defaultDulyProved : Prop
  courtAllowsDefaultingDefendantInInterestsOfJustice : Prop
  defendantAppearsAndPlaintiffAbsent : Prop
  defendantLeadsEvidenceForFinalJudgment : Prop
  defendantSatisfiesCourtForFinalJudgment : Prop
  absolutionFromInstanceWithCosts : Prop
  claimInReconventionOrThirdPartyClaim : Prop
  claimantTreatedAsPlaintiff : Prop
  defendantToClaimTreatedAsDefendant : Prop
  defendantAppliesForAbsolutionAtCloseOfPlaintiffCase : Prop
  defendantAddressesForAbsolution : Prop
  plaintiffRepliesOnAbsolution : Prop
  defendantRepliesOnMattersArising : Prop
  onusRulingRequestedAtOpening : Prop
  courtRulesOnOnus : Prop
  courtLaterAltersOnusRulingToPreventInjustice : Prop
  splitOnusAcrossIssues : Prop
  plaintiffLeadsEvidenceOnPlaintiffOnusIssuesFirst : Prop
  defendantLeadsEvidenceOnDefendantOnusIssues : Prop
  plaintiffMayLeadRebuttalEvidence : Prop
  plaintiffAlreadyLedEvidenceOnDefendantOnusIssue : Prop
  plaintiffMayCrossExamineDefendantWitnesses : Prop
  plaintiffMayReexamineAfterCrossExamination : Prop
  plaintiffMayRecallWitnessAtLaterStage : Prop
  recordIncludesJudgmentsEvidenceObjectionsAndProceedings : Prop
  recordIncludesInspectionAndDemonstrations : Prop
  recordKeptByCourtApprovedMeans : Prop
  shorthandOrMechanicalRecordMade : Prop
  shorthandOrMechanicalRecordCertifiedAndFiled : Prop
  transcriptPrepared : Prop
  transcriptCertifiedByTranscriber : Prop
  transcriptAndUnderlyingRecordFiledWithRegistrar : Prop
  partyAppealingRequiresTranscript : Prop
  certifiedTranscriptDeemedCorrectUnlessCourtOrdersOtherwise : Prop
  partyAppliesForTranscriptionThroughRegistrar : Prop
  transcriptionOrderedByJudge : Prop
  partyPaysPrescribedTranscriptFees : Prop
  recordingOfficerEmployed : Prop
  stenographerOrRecorderTakesOath : Prop
  courtVariesTrialProcedureByOrder : Prop
  judgeMayConferWithAdvocatesOnAddressFormAndDuration : Prop
  partiesConsentToTransferToMagistratesCourtBeforeTrial : Prop
  writtenTransferApplicationMade : Prop
  transferApplicationThroughRegistrar : Prop
  matterWithinMagistratesCourtJurisdiction : Prop
  courtHasPowerToPenaliseUnnecessarilyProlongedSuccessfulParty : Prop
  successfulPartyUndulyProlongsProceedings : Prop
  unnecessaryWitnessesCalled : Prop
  excessiveExaminationOrCrossExamination : Prop
  overElaborationInArgument : Prop
  courtPenalisesSuccessfulPartyInCosts : Prop

private def rule39TrialProcedureDefault : Rule39TrialProcedure := {
  trialCalled := False,
  plaintiffAppears := False,
  defendantAppears := False,
  plaintiffBearsBurdenOfProof := False,
  defendantBearsBurdenOfProof := False,
  plaintiffMayBrieflyOutlineFactsWhenBurdenOnPlaintiff := False,
  defendantMayBrieflyOutlineFactsWhenBurdenOnDefendant := False,
  absolutionNotAppliedOrRefused := False,
  defendantCaseNotClosed := False,
  defendantMayBrieflyOutlineFactsAfterPlaintiffCase := False,
  partyRepresented := False,
  onlyOneAdvocateExaminesEachWitnessForEachParty := False,
  debtOrLiquidatedDemand := False,
  courtOrdersEvidenceOnLiquidatedDemand := False,
  evidenceTenderedForLiquidatedDemand := False,
  plaintiffDischargesBurden := False,
  judgmentGivenForProvedClaim := False,
  defendantBarredByPleadingDefault := False,
  caseSetDownForHearing := False,
  defaultDulyProved := False,
  courtAllowsDefaultingDefendantInInterestsOfJustice := False,
  defendantAppearsAndPlaintiffAbsent := False,
  defendantLeadsEvidenceForFinalJudgment := False,
  defendantSatisfiesCourtForFinalJudgment := False,
  absolutionFromInstanceWithCosts := False,
  claimInReconventionOrThirdPartyClaim := False,
  claimantTreatedAsPlaintiff := False,
  defendantToClaimTreatedAsDefendant := False,
  defendantAppliesForAbsolutionAtCloseOfPlaintiffCase := False,
  defendantAddressesForAbsolution := False,
  plaintiffRepliesOnAbsolution := False,
  defendantRepliesOnMattersArising := False,
  onusRulingRequestedAtOpening := False,
  courtRulesOnOnus := False,
  courtLaterAltersOnusRulingToPreventInjustice := False,
  splitOnusAcrossIssues := False,
  plaintiffLeadsEvidenceOnPlaintiffOnusIssuesFirst := False,
  defendantLeadsEvidenceOnDefendantOnusIssues := False,
  plaintiffMayLeadRebuttalEvidence := False,
  plaintiffAlreadyLedEvidenceOnDefendantOnusIssue := False,
  plaintiffMayCrossExamineDefendantWitnesses := False,
  plaintiffMayReexamineAfterCrossExamination := False,
  plaintiffMayRecallWitnessAtLaterStage := False,
  recordIncludesJudgmentsEvidenceObjectionsAndProceedings := False,
  recordIncludesInspectionAndDemonstrations := False,
  recordKeptByCourtApprovedMeans := False,
  shorthandOrMechanicalRecordMade := False,
  shorthandOrMechanicalRecordCertifiedAndFiled := False,
  transcriptPrepared := False,
  transcriptCertifiedByTranscriber := False,
  transcriptAndUnderlyingRecordFiledWithRegistrar := False,
  partyAppealingRequiresTranscript := False,
  certifiedTranscriptDeemedCorrectUnlessCourtOrdersOtherwise := False,
  partyAppliesForTranscriptionThroughRegistrar := False,
  transcriptionOrderedByJudge := False,
  partyPaysPrescribedTranscriptFees := False,
  recordingOfficerEmployed := False,
  stenographerOrRecorderTakesOath := False,
  courtVariesTrialProcedureByOrder := False,
  judgeMayConferWithAdvocatesOnAddressFormAndDuration := False,
  partiesConsentToTransferToMagistratesCourtBeforeTrial := False,
  writtenTransferApplicationMade := False,
  transferApplicationThroughRegistrar := False,
  matterWithinMagistratesCourtJurisdiction := False,
  courtHasPowerToPenaliseUnnecessarilyProlongedSuccessfulParty := False,
  successfulPartyUndulyProlongsProceedings := False,
  unnecessaryWitnessesCalled := False,
  excessiveExaminationOrCrossExamination := False,
  overElaborationInArgument := False,
  courtPenalisesSuccessfulPartyInCosts := False
}


def Rule39PlaintiffDefaultRemedy (t : Rule39TrialProcedure) : Prop :=
  (t.claimInReconventionOrThirdPartyClaim →
    (t.claimantTreatedAsPlaintiff ∧ t.defendantToClaimTreatedAsDefendant)) ∧
  (t.plaintiffBearsBurdenOfProof →
    t.plaintiffMayBrieflyOutlineFactsWhenBurdenOnPlaintiff) ∧
  (t.defendantBearsBurdenOfProof →
    t.defendantMayBrieflyOutlineFactsWhenBurdenOnDefendant) ∧
  (t.absolutionNotAppliedOrRefused ∧ t.defendantCaseNotClosed →
    t.defendantMayBrieflyOutlineFactsAfterPlaintiffCase) ∧
  (t.trialCalled ∧ t.plaintiffAppears ∧ ¬ t.defendantAppears →
    (t.plaintiffBearsBurdenOfProof →
      (t.plaintiffDischargesBurden → t.judgmentGivenForProvedClaim)) ∧
    (t.debtOrLiquidatedDemand ∧ t.courtOrdersEvidenceOnLiquidatedDemand →
      t.evidenceTenderedForLiquidatedDemand))

def Rule39DefendantDefaultRestriction (t : Rule39TrialProcedure) : Prop :=
  (t.claimInReconventionOrThirdPartyClaim →
    (t.claimantTreatedAsPlaintiff ∧ t.defendantToClaimTreatedAsDefendant)) ∧
  (t.defendantBarredByPleadingDefault ∧ t.caseSetDownForHearing ∧ t.defaultDulyProved →
    (t.courtAllowsDefaultingDefendantInInterestsOfJustice ∨
      ¬ t.defendantAppears))

def Rule39PlaintiffAbsentRemedyCurrent (t : Rule39TrialProcedure) : Prop :=
  (t.claimInReconventionOrThirdPartyClaim →
    (t.claimantTreatedAsPlaintiff ∧ t.defendantToClaimTreatedAsDefendant)) ∧
  (t.defendantAppliesForAbsolutionAtCloseOfPlaintiffCase →
    (t.defendantAddressesForAbsolution ∧ t.plaintiffRepliesOnAbsolution ∧
      t.defendantRepliesOnMattersArising)) ∧
  (t.trialCalled ∧ t.defendantAppearsAndPlaintiffAbsent →
    (t.absolutionFromInstanceWithCosts ∨
      (t.defendantLeadsEvidenceForFinalJudgment ∧
        t.defendantSatisfiesCourtForFinalJudgment)))

def Rule39SplitOnusCompliant (t : Rule39TrialProcedure) : Prop :=
  t.splitOnusAcrossIssues →
    (t.plaintiffLeadsEvidenceOnPlaintiffOnusIssuesFirst ∧
      t.defendantLeadsEvidenceOnDefendantOnusIssues ∧
      (t.plaintiffMayLeadRebuttalEvidence ∨
        t.plaintiffAlreadyLedEvidenceOnDefendantOnusIssue) ∧
      t.plaintiffMayCrossExamineDefendantWitnesses ∧
      t.plaintiffMayReexamineAfterCrossExamination ∧
      t.plaintiffMayRecallWitnessAtLaterStage)

def Rule39TrialRecordCompliant (t : Rule39TrialProcedure) : Prop :=
  t.recordIncludesJudgmentsEvidenceObjectionsAndProceedings ∧
    t.recordIncludesInspectionAndDemonstrations ∧
    t.recordKeptByCourtApprovedMeans ∧
    (t.partyRepresented → t.onlyOneAdvocateExaminesEachWitnessForEachParty) ∧
    (t.shorthandOrMechanicalRecordMade →
      t.shorthandOrMechanicalRecordCertifiedAndFiled) ∧
    ((t.transcriptionOrderedByJudge ∨ t.partyAppealingRequiresTranscript) →
      (t.transcriptPrepared ∧ t.transcriptCertifiedByTranscriber ∧
        t.transcriptAndUnderlyingRecordFiledWithRegistrar)) ∧
    (t.transcriptCertifiedByTranscriber →
      t.certifiedTranscriptDeemedCorrectUnlessCourtOrdersOtherwise) ∧
    (t.recordingOfficerEmployed → t.stenographerOrRecorderTakesOath)

def Rule39TranscriptAccessCompliant (t : Rule39TrialProcedure) : Prop :=
  (t.partyAppliesForTranscriptionThroughRegistrar ∧
    t.transcriptionOrderedByJudge) →
      t.partyPaysPrescribedTranscriptFees

def Rule39TransferAndCostsCompliant (t : Rule39TrialProcedure) : Prop :=
  (t.partiesConsentToTransferToMagistratesCourtBeforeTrial →
    (t.matterWithinMagistratesCourtJurisdiction ∧
      t.writtenTransferApplicationMade ∧ t.transferApplicationThroughRegistrar)) ∧
  (t.courtPenalisesSuccessfulPartyInCosts →
    (t.courtHasPowerToPenaliseUnnecessarilyProlongedSuccessfulParty ∧
      t.successfulPartyUndulyProlongsProceedings ∧
      (t.unnecessaryWitnessesCalled ∨ t.excessiveExaminationOrCrossExamination ∨
        t.overElaborationInArgument)))

theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment
    (t : Rule39TrialProcedure)
    (h : Rule39PlaintiffAbsentRemedyCurrent t)
    (hcalled : t.trialCalled)
    (hdefendant : t.defendantAppearsAndPlaintiffAbsent) :
    t.absolutionFromInstanceWithCosts ∨
      (t.defendantLeadsEvidenceForFinalJudgment ∧
        t.defendantSatisfiesCourtForFinalJudgment) :=
  h.2.2 ⟨hcalled, hdefendant⟩

theorem rule39_trial_record_includes_evidence_and_objections
    (t : Rule39TrialProcedure)
    (h : Rule39TrialRecordCompliant t) :
    t.recordIncludesJudgmentsEvidenceObjectionsAndProceedings := h.1



/-! ## Rule 40 — opponent review, court orders and costs distribution -/

structure Rule40OpponentRemedyAndCosts where
  personProceedingAsIndigent : Prop
  opponentAppliesOnNotice : Prop
  applicationSeeksDismissalOrDebarment : Prop
  courtConsidersApplication : Prop
  courtFindsApplicationWellFounded : Prop
  courtMayMakeAnyOrderIncludingCosts : Prop
  courtDismissesClaimOrDefence : Prop
  courtDebarsFurtherIndigentStatus : Prop
  courtMakesOtherJustOrder : Prop
  courtMakesCostsOrder : Prop
  indigentLitigantAwardedCosts : Prop
  costsReceivedInWholeOrPart : Prop
  attorneyIncludesOrdinaryFeesAndDisbursementsInBill : Prop
  sheriffServiceAndExecutionChargesPaidFirst : Prop
  fundsRemainAfterSheriffCharges : Prop
  sufficientFundsForFullPractitionerFees : Prop
  attorneyFeesAllowedOnTaxationPaid : Prop
  advocateFeesAllowedOnTaxationPaid : Prop
  practitionerFeesPaidProRataIfInsufficient : Prop

private def rule40OpponentRemedyAndCostsDefault : Rule40OpponentRemedyAndCosts := {
  personProceedingAsIndigent := False,
  opponentAppliesOnNotice := False,
  applicationSeeksDismissalOrDebarment := False,
  courtConsidersApplication := False,
  courtFindsApplicationWellFounded := False,
  courtMayMakeAnyOrderIncludingCosts := False,
  courtDismissesClaimOrDefence := False,
  courtDebarsFurtherIndigentStatus := False,
  courtMakesOtherJustOrder := False,
  courtMakesCostsOrder := False,
  indigentLitigantAwardedCosts := False,
  costsReceivedInWholeOrPart := False,
  attorneyIncludesOrdinaryFeesAndDisbursementsInBill := False,
  sheriffServiceAndExecutionChargesPaidFirst := False,
  fundsRemainAfterSheriffCharges := False,
  sufficientFundsForFullPractitionerFees := False,
  attorneyFeesAllowedOnTaxationPaid := False,
  advocateFeesAllowedOnTaxationPaid := False,
  practitionerFeesPaidProRataIfInsufficient := False
}

def Rule40OpponentApplicationCompliant (r : Rule40OpponentRemedyAndCosts) : Prop :=
  r.personProceedingAsIndigent →
    (r.opponentAppliesOnNotice →
      (r.applicationSeeksDismissalOrDebarment ∧ r.courtConsidersApplication ∧
        (r.courtFindsApplicationWellFounded →
          r.courtMayMakeAnyOrderIncludingCosts)))

def Rule40IndigentCostsDistributionCompliant
    (r : Rule40OpponentRemedyAndCosts) : Prop :=
  (r.indigentLitigantAwardedCosts ∧ r.costsReceivedInWholeOrPart →
    (r.sheriffServiceAndExecutionChargesPaidFirst ∧
      ((r.attorneyFeesAllowedOnTaxationPaid ∨ r.advocateFeesAllowedOnTaxationPaid ∨
          r.practitionerFeesPaidProRataIfInsufficient) →
        r.attorneyIncludesOrdinaryFeesAndDisbursementsInBill) ∧
      (r.fundsRemainAfterSheriffCharges ∧
        r.attorneyIncludesOrdinaryFeesAndDisbursementsInBill →
          ((r.sufficientFundsForFullPractitionerFees →
              (r.attorneyFeesAllowedOnTaxationPaid ∧ r.advocateFeesAllowedOnTaxationPaid)) ∧
            (¬ r.sufficientFundsForFullPractitionerFees →
              r.practitionerFeesPaidProRataIfInsufficient)))))

theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice
    (r : Rule40OpponentRemedyAndCosts)
    (h : Rule40OpponentApplicationCompliant r)
    (hindigent : r.personProceedingAsIndigent)
    (happlication : r.opponentAppliesOnNotice) :
    r.applicationSeeksDismissalOrDebarment :=
  (h hindigent happlication).1

theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs
    (r : Rule40OpponentRemedyAndCosts)
    (h : Rule40IndigentCostsDistributionCompliant r)
    (hawarded : r.indigentLitigantAwardedCosts)
    (hreceived : r.costsReceivedInWholeOrPart) :
    r.sheriffServiceAndExecutionChargesPaidFirst :=
  (h ⟨hawarded, hreceived⟩).1




/-! ## Rule 40(1)–(5) indigent application and practitioner process -/

structure Rule40IndigentApplicationAndPractitionerProcess2022 where
  naturalPerson : Prop
  indigentApplicationMadeToRegistrar : Prop
  seeksToBringOrDefendProceedings : Prop
  seeksContinuationOfExistingActionOrDefence : Prop
  doesNotQualifyForLegalAid : Prop
  continuationAlterationInCircumstancesSetOut : Prop
  continuationNoticeToOppositePartyGiven : Prop
  oppositePartyObjectsToContinuationApplication : Prop
  formalCourtApplicationMadeAfterProperNotice : Prop
  registrarRefersApplicantToAttorneyAndAdvocate : Prop
  attorneyInquiresIntoMeansAndMerits : Prop
  attorneySatisfiedMatterProperlyToAssist : Prop
  attorneyRequestsRegistrarNominateAdvocate : Prop
  registrarNominatesWillingAndAbleAdvocate : Prop
  nominatedAdvocateWillingAndAbleToAct : Prop
  practitionersActGratuitously : Prop
  attorneyOrAdvocateBecomesUnableToAct : Prop
  replacementRequestMade : Prop
  registrarMayNominateReplacementPractitioner : Prop
  proceedingsInstituted : Prop
  affidavitLodgedWithRegistrar : Prop
  affidavitSetsOutFullFinancialPosition : Prop
  nonExemptPropertyValue : Nat
  unableToProvideR640000FromEarningsWithinReasonableTime : Prop
  attorneyAndAdvocateSignGratuitousStatement : Prop
  advocateIssuesProbabilisCausaCertificate : Prop
  registrarIssuesProcessWithoutFee : Prop
  registrarAcceptsDocumentsWithoutFee : Prop
  pleadingsProcessDocumentsHeadedAsIndigent : Prop
  registrarMaintainsPractitionerRoster : Prop
  registrarRefersAsFarAsPossibleInRotation : Prop
  practitionersWithdrawSettleCompromiseOrDiscontinue : Prop
  judgeGrantsLeaveForWithdrawalOrSettlementOrDiscontinuance : Prop
  judgeMayGiveSubstituteDirections : Prop

private def rule40IndigentProcessDefault : Rule40IndigentApplicationAndPractitionerProcess2022 := {
  naturalPerson := False,
  indigentApplicationMadeToRegistrar := False,
  seeksToBringOrDefendProceedings := False,
  seeksContinuationOfExistingActionOrDefence := False,
  doesNotQualifyForLegalAid := False,
  continuationAlterationInCircumstancesSetOut := False,
  continuationNoticeToOppositePartyGiven := False,
  oppositePartyObjectsToContinuationApplication := False,
  formalCourtApplicationMadeAfterProperNotice := False,
  registrarRefersApplicantToAttorneyAndAdvocate := False,
  attorneyInquiresIntoMeansAndMerits := False,
  attorneySatisfiedMatterProperlyToAssist := False,
  attorneyRequestsRegistrarNominateAdvocate := False,
  registrarNominatesWillingAndAbleAdvocate := False,
  nominatedAdvocateWillingAndAbleToAct := False,
  practitionersActGratuitously := False,
  attorneyOrAdvocateBecomesUnableToAct := False,
  replacementRequestMade := False,
  registrarMayNominateReplacementPractitioner := False,
  proceedingsInstituted := False,
  affidavitLodgedWithRegistrar := False,
  affidavitSetsOutFullFinancialPosition := False,
  nonExemptPropertyValue := 0,
  unableToProvideR640000FromEarningsWithinReasonableTime := False,
  attorneyAndAdvocateSignGratuitousStatement := False,
  advocateIssuesProbabilisCausaCertificate := False,
  registrarIssuesProcessWithoutFee := False,
  registrarAcceptsDocumentsWithoutFee := False,
  pleadingsProcessDocumentsHeadedAsIndigent := False,
  registrarMaintainsPractitionerRoster := False,
  registrarRefersAsFarAsPossibleInRotation := False,
  practitionersWithdrawSettleCompromiseOrDiscontinue := False,
  judgeGrantsLeaveForWithdrawalOrSettlementOrDiscontinuance := False,
  judgeMayGiveSubstituteDirections := False
}

def Rule40IndigentEligibilityCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  r.naturalPerson ∧ r.doesNotQualifyForLegalAid ∧
    (r.seeksToBringOrDefendProceedings ∨ r.seeksContinuationOfExistingActionOrDefence)

def Rule40ContinuationApplicationCompliant2022
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  (r.seeksContinuationOfExistingActionOrDefence →
    (r.continuationAlterationInCircumstancesSetOut ∧
      r.continuationNoticeToOppositePartyGiven)) ∧
  (r.oppositePartyObjectsToContinuationApplication →
    r.formalCourtApplicationMadeAfterProperNotice)

def Rule40PractitionerReferralCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  ((r.indigentApplicationMadeToRegistrar ∧ Rule40IndigentEligibilityCompliant r) →
    r.registrarRefersApplicantToAttorneyAndAdvocate) ∧
  (r.registrarRefersApplicantToAttorneyAndAdvocate →
    (r.attorneyInquiresIntoMeansAndMerits ∧
      (r.attorneySatisfiedMatterProperlyToAssist →
        (r.attorneyRequestsRegistrarNominateAdvocate ∧
          r.registrarNominatesWillingAndAbleAdvocate ∧
          r.nominatedAdvocateWillingAndAbleToAct ∧
          r.practitionersActGratuitously))))

def Rule40ReplacementPractitionerPermitted
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  (r.attorneyOrAdvocateBecomesUnableToAct ∧ r.replacementRequestMade →
    r.registrarMayNominateReplacementPractitioner)

def Rule40FinancialLodgementCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  r.proceedingsInstituted →
    (r.affidavitLodgedWithRegistrar ∧
      r.affidavitSetsOutFullFinancialPosition ∧
      r.nonExemptPropertyValue < 640000 ∧
      r.unableToProvideR640000FromEarningsWithinReasonableTime ∧
      r.attorneyAndAdvocateSignGratuitousStatement ∧
      r.practitionersActGratuitously ∧
      r.advocateIssuesProbabilisCausaCertificate ∧
      r.registrarIssuesProcessWithoutFee ∧
      r.registrarAcceptsDocumentsWithoutFee)

def Rule40IndigentDocumentsHeadedCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  r.proceedingsInstituted → r.pleadingsProcessDocumentsHeadedAsIndigent

def Rule40RegistrarRosterCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  r.registrarRefersApplicantToAttorneyAndAdvocate →
    (r.registrarMaintainsPractitionerRoster ∧
      r.registrarRefersAsFarAsPossibleInRotation)

def Rule40PractitionerConductCompliant
    (r : Rule40IndigentApplicationAndPractitionerProcess2022) : Prop :=
  (r.registrarRefersApplicantToAttorneyAndAdvocate →
    r.practitionersActGratuitously) ∧
  (r.practitionersWithdrawSettleCompromiseOrDiscontinue →
    r.judgeGrantsLeaveForWithdrawalOrSettlementOrDiscontinuance)

/-! ## Rule 41A — current mediation process after GN R.6230/2025 -/

structure Rule41AMediationProcess2025 where
  partiesAgreeToMediate : Prop
  judgmentAlreadyGiven : Prop
  judgeOrCaseManagementJudgeDirectsConsideration : Prop
  trialOrOpposedApplicationAlreadyCommenced : Prop
  leaveOfCourtObtained : Prop
  jointSignedElectionMinuteDelivered : Prop
  agreementToMediateEnteredBeforeCommencement : Prop
  proceduralTimeLimitsSuspendedFromMinuteToConclusion : Prop
  partyAppliesToLiftAbusedSuspension : Prop
  courtConsidersApplicationToLiftSuspension : Prop
  mediationConcludedWithinThirtyDays : Prop
  courtExtendsForGoodCause : Prop
  partiesShowGoodCauseForExtension : Prop
  multiplePartiesSomeDeclineMediation : Prop
  willingPartiesProceedDespiteOtherRefusal : Prop
  timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties : Prop
  multipleIssuesSomeReferredSomeRemainLitigation : Prop
  unresolvedIssuesProceedToLitigation : Prop
  communicationsConfidentialAndInadmissible : Prop
  legalOrDiscoveryOrPartyAgreementExceptionApplies : Prop
  communicationsDisclosedOrAdmittedInEvidence : Prop
  mediationActuallyConcluded : Prop
  mediationConcludedBeforeThirtyDays : Prop
  completionNoticeGivenToRegistrarAndAllOtherParties : Prop
  suspensionLapsesAtActualOrDeemedCompletion : Prop
  extensionOrderNoticeGivenToAllWithinFiveDays : Prop
  suspensionRemainsDuringExtendedPeriod : Prop
  suspensionLapsesAtExtendedCompletion : Prop
  jointMinuteByPartiesAndMediatorWithinFiveDays : Prop
  jointMinuteRecordsFullPartialOrFailedOutcome : Prop
  jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing : Prop
  jointMinuteFiledWithRegistrar : Prop
  withoutPrejudiceOffersNotDisclosedBeforeJudgment : Prop
  settlementReached : Prop
  settlementRule41AppliesMutatisMutandis : Prop
  mediatorFeesSharedEquallyUnlessAgreedOtherwise : Prop

def Rule41AMediationReferralPermitted (m : Rule41AMediationProcess2025) : Prop :=
  m.partiesAgreeToMediate → ¬ m.judgmentAlreadyGiven

def Rule41AMediationConsiderationMayBeDirected
    (m : Rule41AMediationProcess2025) : Prop :=
  m.judgeOrCaseManagementJudgeDirectsConsideration →
    ¬ m.judgmentAlreadyGiven

def Rule41AMediationCommencementCompliant (m : Rule41AMediationProcess2025) : Prop :=
  (m.partiesAgreeToMediate →
    (¬ m.judgmentAlreadyGiven ∧
      (m.trialOrOpposedApplicationAlreadyCommenced → m.leaveOfCourtObtained) ∧
      m.jointSignedElectionMinuteDelivered ∧
      m.agreementToMediateEnteredBeforeCommencement))

def Rule41AMediationSuspensionAndDurationCompliant
    (m : Rule41AMediationProcess2025) : Prop :=
  (m.partiesAgreeToMediate →
    m.proceduralTimeLimitsSuspendedFromMinuteToConclusion) ∧
    (m.partyAppliesToLiftAbusedSuspension →
      m.courtConsidersApplicationToLiftSuspension) ∧
    (m.courtExtendsForGoodCause → m.partiesShowGoodCauseForExtension) ∧
    (m.partiesAgreeToMediate →
      (m.mediationConcludedWithinThirtyDays ∨
        (m.courtExtendsForGoodCause ∧ m.partiesShowGoodCauseForExtension)))

def Rule41AMediationMultiplePartyAndIssueCompliant
    (m : Rule41AMediationProcess2025) : Prop :=
  (m.multiplePartiesSomeDeclineMediation →
    (m.willingPartiesProceedDespiteOtherRefusal ∧
      m.timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties)) ∧
    (m.multipleIssuesSomeReferredSomeRemainLitigation →
      m.unresolvedIssuesProceedToLitigation)

def Rule41AMediationConfidentialityCompliant
    (m : Rule41AMediationProcess2025) : Prop :=
  (¬ m.legalOrDiscoveryOrPartyAgreementExceptionApplies →
    m.communicationsConfidentialAndInadmissible) ∧
  (m.communicationsDisclosedOrAdmittedInEvidence →
    m.legalOrDiscoveryOrPartyAgreementExceptionApplies)

def Rule41AMediationCompletionAndMinuteCompliant
    (m : Rule41AMediationProcess2025) : Prop :=
  (m.mediationActuallyConcluded →
    (m.completionNoticeGivenToRegistrarAndAllOtherParties ∧
      m.jointMinuteByPartiesAndMediatorWithinFiveDays ∧
      m.jointMinuteRecordsFullPartialOrFailedOutcome ∧
      m.jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing ∧
      m.jointMinuteFiledWithRegistrar)) ∧
    (m.mediationConcludedBeforeThirtyDays →
      (m.completionNoticeGivenToRegistrarAndAllOtherParties ∧
        m.suspensionLapsesAtActualOrDeemedCompletion)) ∧
    (¬ m.mediationConcludedWithinThirtyDays ∧
      ¬ (m.courtExtendsForGoodCause ∧ m.extensionOrderNoticeGivenToAllWithinFiveDays) →
      m.suspensionLapsesAtActualOrDeemedCompletion) ∧
    (m.courtExtendsForGoodCause →
      m.partiesShowGoodCauseForExtension) ∧
    (m.courtExtendsForGoodCause ∧ m.extensionOrderNoticeGivenToAllWithinFiveDays ∧
      ¬ m.mediationActuallyConcluded →
      m.suspensionRemainsDuringExtendedPeriod) ∧
    (m.courtExtendsForGoodCause ∧ m.extensionOrderNoticeGivenToAllWithinFiveDays ∧
      m.mediationActuallyConcluded → m.suspensionLapsesAtExtendedCompletion)

def Rule41AMediationSettlementAndFeesCompliant
    (m : Rule41AMediationProcess2025) : Prop :=
  m.withoutPrejudiceOffersNotDisclosedBeforeJudgment ∧
    (m.settlementReached → m.settlementRule41AppliesMutatisMutandis) ∧
    m.mediatorFeesSharedEquallyUnlessAgreedOtherwise



/-! ## Rule 41A regression fixtures for timing, participation and suspension -/

def rule41AMediationDefault : Rule41AMediationProcess2025 :=
  { partiesAgreeToMediate := False
    judgmentAlreadyGiven := False
    judgeOrCaseManagementJudgeDirectsConsideration := False
    trialOrOpposedApplicationAlreadyCommenced := False
    leaveOfCourtObtained := False
    jointSignedElectionMinuteDelivered := False
    agreementToMediateEnteredBeforeCommencement := False
    proceduralTimeLimitsSuspendedFromMinuteToConclusion := False
    partyAppliesToLiftAbusedSuspension := False
    courtConsidersApplicationToLiftSuspension := False
    mediationConcludedWithinThirtyDays := False
    courtExtendsForGoodCause := False
    partiesShowGoodCauseForExtension := False
    multiplePartiesSomeDeclineMediation := False
    willingPartiesProceedDespiteOtherRefusal := False
    timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties := False
    multipleIssuesSomeReferredSomeRemainLitigation := False
    unresolvedIssuesProceedToLitigation := False
    communicationsConfidentialAndInadmissible := False
    legalOrDiscoveryOrPartyAgreementExceptionApplies := False
    communicationsDisclosedOrAdmittedInEvidence := False
    mediationActuallyConcluded := False
    mediationConcludedBeforeThirtyDays := False
    completionNoticeGivenToRegistrarAndAllOtherParties := False
    suspensionLapsesAtActualOrDeemedCompletion := False
    extensionOrderNoticeGivenToAllWithinFiveDays := False
    suspensionRemainsDuringExtendedPeriod := False
    suspensionLapsesAtExtendedCompletion := False
    jointMinuteByPartiesAndMediatorWithinFiveDays := False
    jointMinuteRecordsFullPartialOrFailedOutcome := False
    jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing := False
    jointMinuteFiledWithRegistrar := False
    withoutPrejudiceOffersNotDisclosedBeforeJudgment := False
    settlementReached := False
    settlementRule41AppliesMutatisMutandis := False
    mediatorFeesSharedEquallyUnlessAgreedOtherwise := False }

def rule41AMediationNoticeDefault : Rule41AMediationElectionNotice2025 :=
  { newActionOrApplication := False
    plaintiffOrApplicantNoticeServedWithInitiatingProcess := False
    initiatingNoticeServedOnEachDefendantOrRespondent := False
    plaintiffOrApplicantStatesAgreementOrOpposition := False
    plaintiffNoticeSubstantiallyForm27 := False
    plaintiffNoticeReasonsClearlyAndConciselyStated := False
    defendantOrRespondentNoticeServedNoLaterThanPleaOrAnsweringAffidavit := False
    defendantNoticeServedOnEachPlaintiffOrApplicantOrAttorney := False
    defendantOrRespondentStatesAgreementOrOpposition := False
    defendantNoticeSubstantiallyForm27 := False
    defendantNoticeReasonsClearlyAndConciselyStated := False
    urgentApplication := False
    courtDispensesWithNoticeRequirements := False
    noticesAreWithoutPrejudice := False
    noticesNotFiledWithRegistrar := False }

theorem rule41a_mediation_after_trial_start_requires_leave
    (m : Rule41AMediationProcess2025)
    (h : Rule41AMediationCommencementCompliant m)
    (hagreed : m.partiesAgreeToMediate)
    (hstarted : m.trialOrOpposedApplicationAlreadyCommenced) :
    m.leaveOfCourtObtained :=
  (h hagreed).2.1 hstarted

theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal
    (m : Rule41AMediationProcess2025)
    (h : Rule41AMediationMultiplePartyAndIssueCompliant m)
    (hmultiple : m.multiplePartiesSomeDeclineMediation) :
    m.willingPartiesProceedDespiteOtherRefusal :=
  (h.1 hmultiple).1

theorem rule41a_joint_minute_must_be_filed_with_registrar
    (m : Rule41AMediationProcess2025)
    (h : Rule41AMediationCompletionAndMinuteCompliant m)
    (hconcluded : m.mediationActuallyConcluded) :
    m.jointMinuteFiledWithRegistrar :=
  (h.1 hconcluded).2.2.2.2



theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons
    (n : Rule41AMediationElectionNotice2025)
    (h : ValidRule41AMediationElectionNotice2025 n)
    (hnew : n.newActionOrApplication)
    (hnoturgentdispense : ¬ n.courtDispensesWithNoticeRequirements) :
    n.plaintiffNoticeSubstantiallyForm27 ∧
      n.plaintiffNoticeReasonsClearlyAndConciselyStated := by
  have hn := h.1 ⟨hnew, hnoturgentdispense⟩
  exact ⟨hn.2.2.2.1, hn.2.2.2.2.1⟩

theorem rule41a_defendant_notice_requires_form27_and_concise_reasons
    (n : Rule41AMediationElectionNotice2025)
    (h : ValidRule41AMediationElectionNotice2025 n)
    (hnew : n.newActionOrApplication)
    (hnoturgentdispense : ¬ n.courtDispensesWithNoticeRequirements) :
    n.defendantNoticeSubstantiallyForm27 ∧
      n.defendantNoticeReasonsClearlyAndConciselyStated := by
  have hn := h.1 ⟨hnew, hnoturgentdispense⟩
  exact ⟨hn.2.2.2.2.2.2.2.2.1, hn.2.2.2.2.2.2.2.2.2.1⟩



/-! ## Rule 9 — repealed-rule status and source-proof boundary -/

structure Rule9RepealStatusEvidence where
  currentConsolidatedTextMarksRule9Repealed : Prop
  repealNoticeIdentifiedAsGN992_2012 : Prop
  originalGazetteNoticeImageVerified : Prop

def Rule9RepealStatusRecorded (e : Rule9RepealStatusEvidence) : Prop :=
  e.currentConsolidatedTextMarksRule9Repealed ∧
    e.repealNoticeIdentifiedAsGN992_2012

def Rule9PrimaryRepealSourceVerified (e : Rule9RepealStatusEvidence) : Prop :=
  Rule9RepealStatusRecorded e ∧ e.originalGazetteNoticeImageVerified

theorem rule9_is_not_modelled_as_current_operative_text
    (e : Rule9RepealStatusEvidence)
    (h : Rule9RepealStatusRecorded e) :
    e.currentConsolidatedTextMarksRule9Repealed := h.1



/-! ## Rule 15 — substitution consequences, notice service and review -/

structure Rule15SubstitutionNoticeService where
  noticeToFurtherPerson : Prop
  noticeToEveryOtherParty : Prop
  noticeToRegistrar : Prop
  sheriffServesAllNoticesExceptRegistrar : Prop
  opposedHearingCommenced : Prop
  courtLeaveAfterOpposedHearingCommenced : Prop
  applicationProceedings : Prop
  applicationProceedingsCopiesSupplied : Prop
  trialMatter : Prop
  trialPleadingsCopiesSupplied : Prop
  joinedPartyAlreadyRepresentedAndAttorneyHasCopies : Prop
  courtMayImposeAdjournmentTermsOnLeave : Prop

def Rule15SubstitutionNoticeValid
    (n : Rule15SubstitutionNoticeService) : Prop :=
  n.noticeToFurtherPerson ∧
    n.noticeToEveryOtherParty ∧
    n.noticeToRegistrar ∧
    n.sheriffServesAllNoticesExceptRegistrar ∧
    (n.opposedHearingCommenced → n.courtLeaveAfterOpposedHearingCommenced) ∧
    (n.applicationProceedings ∧
      ¬ n.joinedPartyAlreadyRepresentedAndAttorneyHasCopies →
        n.applicationProceedingsCopiesSupplied) ∧
    (n.trialMatter ∧
      ¬ n.joinedPartyAlreadyRepresentedAndAttorneyHasCopies →
        n.trialPleadingsCopiesSupplied)

theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service
    (n : Rule15SubstitutionNoticeService)
    (h : Rule15SubstitutionNoticeValid n) :
    n.noticeToFurtherPerson ∧ n.noticeToEveryOtherParty ∧
      n.noticeToRegistrar ∧ n.sheriffServesAllNoticesExceptRegistrar :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem rule15_post_hearing_notice_requires_leave
    (n : Rule15SubstitutionNoticeService)
    (h : Rule15SubstitutionNoticeValid n)
    (hhearing : n.opposedHearingCommenced) :
    n.courtLeaveAfterOpposedHearingCommenced := h.2.2.2.2.1 hhearing

structure Rule15SubstitutionConsequences where
  furtherPersonAddedOrSubstituted : Prop
  proceedingsContinueForNewPersonAsIfPartyFromCommencement : Prop
  allPriorValidStepsRemainInForce : Prop

def Rule15SubstitutionConsequencesValid
    (c : Rule15SubstitutionConsequences) : Prop :=
  c.furtherPersonAddedOrSubstituted →
    (c.proceedingsContinueForNewPersonAsIfPartyFromCommencement ∧
      c.allPriorValidStepsRemainInForce)

theorem rule15_addition_preserves_prior_steps_and_commencement_effect
    (c : Rule15SubstitutionConsequences)
    (h : Rule15SubstitutionConsequencesValid c)
    (hadded : c.furtherPersonAddedOrSubstituted) :
    c.proceedingsContinueForNewPersonAsIfPartyFromCommencement ∧
      c.allPriorValidStepsRemainInForce := h hadded

structure Rule15RepresentativeSuccessionEffect where
  partyDiedOrCeasedToBeCapable : Prop
  representativeHasLegalCapacity : Prop
  noticeToAllOtherParties : Prop
  noticeToRegistrar : Prop
  courtOtherwiseOrders : Prop
  representativeDeemedSubstitutedForAllPurposes : Prop

def Rule15RepresentativeSuccessionEffectValid
    (s : Rule15RepresentativeSuccessionEffect) : Prop :=
  (s.partyDiedOrCeasedToBeCapable ∧
    s.representativeHasLegalCapacity ∧
    s.noticeToAllOtherParties ∧ s.noticeToRegistrar ∧
    ¬ s.courtOtherwiseOrders) →
    s.representativeDeemedSubstitutedForAllPurposes

theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise
    (s : Rule15RepresentativeSuccessionEffect)
    (h : Rule15RepresentativeSuccessionEffectValid s)
    (htrigger : s.partyDiedOrCeasedToBeCapable ∧
      s.representativeHasLegalCapacity ∧
      s.noticeToAllOtherParties ∧ s.noticeToRegistrar ∧
      ¬ s.courtOtherwiseOrders) :
    s.representativeDeemedSubstitutedForAllPurposes := h htrigger

structure Rule15ReviewApplicationAndOrders where
  applicantIsPartyToProceedings : Prop
  noticeServedUnderSubruleTwoOrThree : Prop
  daysAfterService : Nat
  applicationDelivered : Prop
  courtSetsAsideOrVariesAdditionOrSubstitution : Prop
  courtDismissesApplication : Prop
  courtConfirmsAdditionOrSubstitution : Prop
  courtImposesTermsOnAffidavitsPleadingsAdjournmentOrCosts : Prop

def Rule15ReviewApplicationValid
    (r : Rule15ReviewApplicationAndOrders) : Prop :=
  r.applicationDelivered →
    (r.applicantIsPartyToProceedings ∧
      r.noticeServedUnderSubruleTwoOrThree ∧ r.daysAfterService ≤ 20)

def Rule15ReviewOrdersValid
    (r : Rule15ReviewApplicationAndOrders) : Prop :=
  ((r.courtSetsAsideOrVariesAdditionOrSubstitution ∨
      r.courtDismissesApplication ∨
      r.courtConfirmsAdditionOrSubstitution) →
    r.applicationDelivered) ∧
  (r.courtImposesTermsOnAffidavitsPleadingsAdjournmentOrCosts →
    (r.courtSetsAsideOrVariesAdditionOrSubstitution ∨
      r.courtDismissesApplication ∨
      r.courtConfirmsAdditionOrSubstitution))

theorem rule15_review_orders_require_an_application
    (r : Rule15ReviewApplicationAndOrders)
    (h : Rule15ReviewOrdersValid r)
    (horder : r.courtSetsAsideOrVariesAdditionOrSubstitution ∨
      r.courtDismissesApplication ∨
      r.courtConfirmsAdditionOrSubstitution) :
    r.applicationDelivered := h.1 horder

theorem rule15_terms_require_a_review_order
    (r : Rule15ReviewApplicationAndOrders)
    (h : Rule15ReviewOrdersValid r)
    (hterms : r.courtImposesTermsOnAffidavitsPleadingsAdjournmentOrCosts) :
    r.courtSetsAsideOrVariesAdditionOrSubstitution ∨
      r.courtDismissesApplication ∨
      r.courtConfirmsAdditionOrSubstitution := h.2 hterms

def Rule15ReviewNormativeForce : NormativeForce := .discretionary

theorem rule15_review_power_is_discretionary :
    Rule15ReviewNormativeForce = .discretionary := rfl

theorem rule15_review_application_requires_party_and_twenty_day_window
    (r : Rule15ReviewApplicationAndOrders)
    (h : Rule15ReviewApplicationValid r)
    (happlication : r.applicationDelivered) :
    r.applicantIsPartyToProceedings ∧
      r.noticeServedUnderSubruleTwoOrThree ∧ r.daysAfterService ≤ 20 :=
  h happlication

structure Rule15IntegratedPartyChange where
  core : Rule15PartyChange
  notice : Rule15SubstitutionNoticeService
  consequences : Rule15SubstitutionConsequences
  representative : Rule15RepresentativeSuccessionEffect
  review : Rule15ReviewApplicationAndOrders

def Rule15IntegratedPartyChangeCoherent
    (p : Rule15IntegratedPartyChange) : Prop :=
  p.core.noticeToFurtherPerson = p.notice.noticeToFurtherPerson ∧
  p.core.noticeToEveryOtherParty = p.notice.noticeToEveryOtherParty ∧
  p.core.noticeToRegistrar = p.notice.noticeToRegistrar ∧
  p.core.opposedHearingHasCommenced = p.notice.opposedHearingCommenced ∧
  p.core.courtLeaveAfterCommencement =
    p.notice.courtLeaveAfterOpposedHearingCommenced ∧
  p.core.sheriffServedJoinedParty =
    p.notice.sheriffServesAllNoticesExceptRegistrar ∧
  p.core.applicationProceedingsCopiesSupplied =
    p.notice.applicationProceedingsCopiesSupplied ∧
  p.core.trialPleadingsCopiesSupplied =
    p.notice.trialPleadingsCopiesSupplied ∧
  p.core.joinedPartyAlreadyRepresentedAndAttorneyHasCopies =
    p.notice.joinedPartyAlreadyRepresentedAndAttorneyHasCopies ∧
  p.consequences.furtherPersonAddedOrSubstituted =
    p.core.furtherPersonNecessaryOrProper ∧
  p.review.noticeServedUnderSubruleTwoOrThree =
    (p.core.noticeToFurtherPerson ∧ p.core.noticeToEveryOtherParty)

def ValidRule15IntegratedPartyChange
    (p : Rule15IntegratedPartyChange) : Prop :=
  Rule15ValidAdditionOrSubstitution p.core ∧
  Rule15SubstitutionNoticeValid p.notice ∧
  Rule15SubstitutionConsequencesValid p.consequences ∧
  Rule15RepresentativeSuccessionEffectValid p.representative ∧
  Rule15ReviewApplicationValid p.review ∧
  Rule15ReviewOrdersValid p.review ∧
  Rule15IntegratedPartyChangeCoherent p

theorem rule15_integrated_party_change_preserves_component_obligations
    (p : Rule15IntegratedPartyChange)
    (h : ValidRule15IntegratedPartyChange p) :
    Rule15ValidAdditionOrSubstitution p.core ∧
    Rule15SubstitutionNoticeValid p.notice ∧
    Rule15SubstitutionConsequencesValid p.consequences ∧
    Rule15RepresentativeSuccessionEffectValid p.representative ∧
    Rule15ReviewApplicationValid p.review ∧
    Rule15ReviewOrdersValid p.review ∧
    Rule15IntegratedPartyChangeCoherent p := h

example (n : Rule15SubstitutionNoticeService)
    (h : Rule15SubstitutionNoticeValid n)
    (hhearing : n.opposedHearingCommenced)
    (hnoleave : ¬ n.courtLeaveAfterOpposedHearingCommenced) :
    False :=
  hnoleave (rule15_post_hearing_notice_requires_leave n h hhearing)

example (r : Rule15ReviewApplicationAndOrders)
    (h : Rule15ReviewApplicationValid r)
    (happlication : r.applicationDelivered)
    (hlate : 20 < r.daysAfterService) :
    False :=
  Nat.not_lt_of_ge (rule15_review_application_requires_party_and_twenty_day_window
    r h happlication).2.2 hlate


/-! ## Rule 16(2)(a) — termination remains subject to Rule 40 -/

structure Rule16Rule40TerminationGateway where
  partyTerminatesAttorneyAuthority : Prop
  Rule40TerminationRequirementsSatisfied : Prop

def Rule16Rule40TerminationGatewayValid
    (g : Rule16Rule40TerminationGateway) : Prop :=
  g.partyTerminatesAttorneyAuthority →
    g.Rule40TerminationRequirementsSatisfied

theorem rule16_party_termination_is_subject_to_rule40
    (g : Rule16Rule40TerminationGateway)
    (h : Rule16Rule40TerminationGatewayValid g)
    (htermination : g.partyTerminatesAttorneyAuthority) :
    g.Rule40TerminationRequirementsSatisfied := h htermination

structure Rule16IntegratedTermination where
  representation : Rule16RepresentationStatus
  rule40 : Rule16Rule40TerminationGateway

def Rule16IntegratedTerminationCoherent
    (t : Rule16IntegratedTermination) : Prop :=
  t.representation.partyTerminatesAttorneyAuthority =
    t.rule40.partyTerminatesAttorneyAuthority

def ValidRule16IntegratedTermination
    (t : Rule16IntegratedTermination) : Prop :=
  Rule16TerminationNoticeCompliant t.representation ∧
    Rule16Rule40TerminationGatewayValid t.rule40 ∧
    Rule16IntegratedTerminationCoherent t

theorem rule16_integrated_termination_preserves_notice_and_rule40
    (t : Rule16IntegratedTermination)
    (h : ValidRule16IntegratedTermination t) :
    Rule16TerminationNoticeCompliant t.representation ∧
      Rule16Rule40TerminationGatewayValid t.rule40 ∧
      Rule16IntegratedTerminationCoherent t := h

example (g : Rule16Rule40TerminationGateway)
    (h : Rule16Rule40TerminationGatewayValid g)
    (htermination : g.partyTerminatesAttorneyAuthority)
    (hnotRule40 : ¬ g.Rule40TerminationRequirementsSatisfied) :
    False :=
  hnotRule40 (rule16_party_termination_is_subject_to_rule40 g h htermination)


/-! ## Rule 19(3)(b)–(d) — reciprocal electronic-service consent -/

structure Rule19ElectronicConsentApplication where
  defendantElectsAlternativeServiceManner : Prop
  preferredMannerSpecified : Prop
  actionDefended : Prop
  defendantRequestsWrittenConsent : Prop
  plaintiffGivesWrittenConsent : Prop
  plaintiffRefusesOrFailsConsent : Prop
  defendantAppliesForCourtConsent : Prop
  courtGrantsConsent : Prop
  courtTermsAreJustAndAppropriate : Prop

def Rule19ElectronicConsentApplicationValid
    (s : Rule19ElectronicConsentApplication) : Prop :=
  (s.defendantElectsAlternativeServiceManner →
    s.preferredMannerSpecified) ∧
  ((s.actionDefended ∧ s.defendantRequestsWrittenConsent) →
    (s.plaintiffGivesWrittenConsent ∨ s.plaintiffRefusesOrFailsConsent)) ∧
  (s.courtGrantsConsent →
    (s.actionDefended ∧ s.defendantRequestsWrittenConsent ∧
      s.plaintiffRefusesOrFailsConsent ∧
      s.defendantAppliesForCourtConsent ∧
      s.courtTermsAreJustAndAppropriate))

def Rule19ElectronicConsentNormativeForce : NormativeForce := .discretionary

theorem rule19_court_electronic_consent_is_discretionary :
    Rule19ElectronicConsentNormativeForce = .discretionary := rfl

theorem rule19_court_consent_requires_defendant_application_after_refusal
    (s : Rule19ElectronicConsentApplication)
    (h : Rule19ElectronicConsentApplicationValid s)
    (hgrant : s.courtGrantsConsent) :
    s.defendantAppliesForCourtConsent ∧
      s.courtTermsAreJustAndAppropriate := by
  rcases h.2.2 hgrant with
    ⟨_, _, _, happly, hterms⟩
  exact ⟨happly, hterms⟩

structure Rule19IntegratedNotice where
  core : Rule19NoticeToDefend
  electronicConsent : Rule19ElectronicConsentApplication

def Rule19IntegratedNoticeCoherent
    (n : Rule19IntegratedNotice) : Prop :=
  n.core.preferredAlternativeServiceMethodSpecified =
    n.electronicConsent.defendantElectsAlternativeServiceManner ∧
  n.core.plaintiffConsentsInWritingToEmailOrFax =
    n.electronicConsent.plaintiffGivesWrittenConsent ∧
  n.core.courtGrantsAlternativeServiceConsent =
    n.electronicConsent.courtGrantsConsent

def ValidRule19IntegratedNotice (n : Rule19IntegratedNotice) : Prop :=
  Rule19OrdinaryNoticeCompliant n.core ∧
  Rule19StateNoticeCompliant n.core ∧
  Rule19ServiceAddressCompliant n.core ∧
  Rule19AlternativeServiceCompliant n.core ∧
  Rule19LateNoticeAndCosts n.core ∧
  Rule19NoWaiverOfJurisdictionOrIrregularity n.core ∧
  Rule19ElectronicConsentApplicationValid n.electronicConsent ∧
  Rule19IntegratedNoticeCoherent n

theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations
    (n : Rule19IntegratedNotice)
    (h : ValidRule19IntegratedNotice n) :
    Rule19OrdinaryNoticeCompliant n.core ∧
    Rule19StateNoticeCompliant n.core ∧
    Rule19ServiceAddressCompliant n.core ∧
    Rule19AlternativeServiceCompliant n.core ∧
    Rule19LateNoticeAndCosts n.core ∧
    Rule19NoWaiverOfJurisdictionOrIrregularity n.core ∧
    Rule19ElectronicConsentApplicationValid n.electronicConsent ∧
    Rule19IntegratedNoticeCoherent n := h

example (s : Rule19ElectronicConsentApplication)
    (h : Rule19ElectronicConsentApplicationValid s)
    (hgrant : s.courtGrantsConsent)
    (hnoApplication : ¬ s.defendantAppliesForCourtConsent) :
    False :=
  hnoApplication
    (rule19_court_consent_requires_defendant_application_after_refusal s h hgrant).1


/-! ## Rule 35 — supplementary scope, third-party use and production powers -/

structure Rule35DiscoveryScope where
  actionProceeding : Prop
  writtenNotice : Prop
  pleadingsClosedOrJudgeGrantedLeave : Prop
  documentsOrTapeRecordings : Prop
  relatesToAnyMatterInQuestion : Prop
  mayRelateToIssueNotBetweenDemandingAndDisclosingParties : Prop
  inPossessionOrControlNowOrPreviously : Prop
  responseWithinTwentyDaysOrCourtOrderedTime : Prop

def ValidRule35DiscoveryScope (d : Rule35DiscoveryScope) : Prop :=
  d.actionProceeding ∧ d.writtenNotice ∧
  d.pleadingsClosedOrJudgeGrantedLeave ∧
  d.documentsOrTapeRecordings ∧ d.relatesToAnyMatterInQuestion ∧
  d.mayRelateToIssueNotBetweenDemandingAndDisclosingParties ∧
  d.inPossessionOrControlNowOrPreviously ∧
  d.responseWithinTwentyDaysOrCourtOrderedTime

structure Rule35OtherPartyUseOfUndisclosedDocument where
  userIsPartyOtherThanDefaultingDiscloser : Prop
  documentWasNotDisclosed : Prop
  documentUsedAtTrial : Prop
  courtLeaveGranted : Prop

def MayUseRule35UndisclosedDocumentAsOtherParty
    (u : Rule35OtherPartyUseOfUndisclosedDocument) : Prop :=
  u.userIsPartyOtherThanDefaultingDiscloser ∧
  u.documentWasNotDisclosed ∧ u.documentUsedAtTrial

structure Rule35RAFSection21Discovery where
  actionConcernsVehicleUnderRoadAccidentFundActSection21 : Prop
  discoverySoughtFromDriverOwnerInsurerOrEmployer : Prop
  noticeInForm12 : Prop

def ValidRule35RAFSection21Discovery
    (d : Rule35RAFSection21Discovery) : Prop :=
  d.actionConcernsVehicleUnderRoadAccidentFundActSection21 ∧
  d.discoverySoughtFromDriverOwnerInsurerOrEmployer ∧ d.noticeInForm12

structure Rule35FormerPossessionLocation where
  documentNoLongerInPossession : Prop
  whereaboutsKnown : Prop
  whereaboutsStatedOnOath : Prop

def ValidRule35FormerPossessionLocation
    (d : Rule35FormerPossessionLocation) : Prop :=
  d.documentNoLongerInPossession ∧
  (d.whereaboutsKnown → d.whereaboutsStatedOnOath)

structure Rule35CourtProductionDisposition where
  courtOrderedProductionUnderOath : Prop
  documentProduced : Prop
  courtDealsWithProducedDocumentAsAppropriate : Prop

def ValidRule35CourtProductionDisposition
    (d : Rule35CourtProductionDisposition) : Prop :=
  d.courtOrderedProductionUnderOath →
    (d.documentProduced ∧ d.courtDealsWithProducedDocumentAsAppropriate)


/-! ## Rule 36 — supplementary medical-expense, expert and exhibit boundaries -/

structure Rule36MedicalExpenseTreatment where
  personBeingExaminedIsImmobile : Prop
  motorTravelAndAttendantCostsIncludedIfRequired : Prop
  remunerationActuallyLostDuringAbsence : Prop
  lostRemunerationWithinMinisterialWitnessAmount : Prop
  amountsPaidAreCostsInCauseUnlessCourtDirectsOtherwise : Prop

def ValidRule36MedicalExpenseTreatment
    (e : Rule36MedicalExpenseTreatment) : Prop :=
  (e.personBeingExaminedIsImmobile →
    e.motorTravelAndAttendantCostsIncludedIfRequired) ∧
  (e.remunerationActuallyLostDuringAbsence →
    e.lostRemunerationWithinMinisterialWitnessAmount) ∧
  e.amountsPaidAreCostsInCauseUnlessCourtDirectsOtherwise

structure Rule36ExpertCallingException where
  courtGrantsLeave : Prop
  allPartiesConsent : Prop

def Rule36ExpertMayBeCalledByException
    (e : Rule36ExpertCallingException) : Prop :=
  e.courtGrantsLeave ∨ e.allPartiesConsent

structure Rule36PlanOrPhotographNonAdmission where
  planDiagramModelOrPhotographNoticeGiven : Prop
  recipientFailsToAdmitWithinTenDays : Prop
  itemReceivableOnMereProduction : Prop
  recipientExpresslyDoesNotAdmit : Prop
  itemProvedAtHearing : Prop
  costsOfProofMayBeOrderedAgainstRecipient : Prop

def ValidRule36PlanOrPhotographNonAdmission
    (n : Rule36PlanOrPhotographNonAdmission) : Prop :=
  (n.recipientFailsToAdmitWithinTenDays →
    n.itemReceivableOnMereProduction) ∧
  (n.recipientExpresslyDoesNotAdmit →
    (n.itemProvedAtHearing ∧ n.costsOfProofMayBeOrderedAgainstRecipient))

structure Rule36MedicalRecordCopyDuty where
  relevantMedicalReportHospitalRecordOrImaging : Prop
  writtenNoticeRequiresDisclosure : Prop
  informationMadeAvailableWithinTenDaysIfAble : Prop
  copiesOrRecordsRequested : Prop
  copiesOrRecordsProvidedOnRequest : Prop

def ValidRule36MedicalRecordCopyDuty
    (d : Rule36MedicalRecordCopyDuty) : Prop :=
  (d.relevantMedicalReportHospitalRecordOrImaging ∧
    d.writtenNoticeRequiresDisclosure →
      (d.informationMadeAvailableWithinTenDaysIfAble ∧
        (d.copiesOrRecordsRequested → d.copiesOrRecordsProvidedOnRequest)))


/-! ## Rule 37A — supplementary judicial case-management lifecycle -/

structure Rule37AManagementTrigger where
  noticeOfIntentionToDefendFiled : Prop
  defendedActionCategoryDesignatedByJudgePresident : Prop
  otherProceedingsDesignatedForManagement : Prop
  judgePresidentDeterminesAppropriate : Prop
  judgePresidentActsOwnAccord : Prop
  partyRequestsManagement : Prop

def ValidRule37AManagementTrigger (t : Rule37AManagementTrigger) : Prop :=
  t.noticeOfIntentionToDefendFiled ∧
  (t.defendedActionCategoryDesignatedByJudgePresident ∨
    (t.otherProceedingsDesignatedForManagement ∧
      t.judgePresidentDeterminesAppropriate ∧
      (t.judgePresidentActsOwnAccord ∨ t.partyRequestsManagement)))

structure Rule37APartyResponsibility where
  partiesAndLegalRepresentativesPrepareProperly : Prop
  partiesAndLegalRepresentativesComplyWithRules : Prop
  partiesAndLegalRepresentativesActProfessionallyToExpedite : Prop

def ValidRule37APartyResponsibility (r : Rule37APartyResponsibility) : Prop :=
  r.partiesAndLegalRepresentativesPrepareProperly ∧
  r.partiesAndLegalRepresentativesComplyWithRules ∧
  r.partiesAndLegalRepresentativesActProfessionallyToExpedite

structure Rule37ARegistrarCompliance where
  designatedCategoryMatter : Prop
  beforeCloseOfPleadings : Prop
  partyFailsRuleTimeLimit : Prop
  registrarIssuesComplianceLetter : Prop
  partyFailsToAdhereToLetter : Prop
  registrarRefersToDesignatedCaseManagementJudge : Prop

def Rule37ARegistrarMayIssueComplianceLetter
    (r : Rule37ARegistrarCompliance) : Prop :=
  r.designatedCategoryMatter ∧ r.beforeCloseOfPleadings ∧
    r.partyFailsRuleTimeLimit

def Rule37ARegistrarMayReferToCaseManagementJudge
    (r : Rule37ARegistrarCompliance) : Prop :=
  r.registrarIssuesComplianceLetter ∧ r.partyFailsToAdhereToLetter

structure Rule37ATrialReadinessCertification where
  caseSubjectToJudicialManagement : Prop
  trialDateAllocated : Prop
  caseManagementConferenceHeld : Prop
  judgeCertifiesTrialReady : Prop
  caseReadyForTrial : Prop
  NonTrialIssuesResolvedOrAddressed : Prop
  remainingTrialIssuesAdequatelyDefined : Prop
  Rule35CompliedIfApplicable : Prop
  Rule36Subrule9CompliedIfApplicable : Prop
  potentialTrialDelaysPreemptedAsPracticallyPossible : Prop

def ValidRule37ATrialReadinessCertification
    (c : Rule37ATrialReadinessCertification) : Prop :=
  (c.judgeCertifiesTrialReady →
    (c.caseSubjectToJudicialManagement ∧ c.caseManagementConferenceHeld ∧
      c.caseReadyForTrial ∧ c.NonTrialIssuesResolvedOrAddressed ∧
      c.remainingTrialIssuesAdequatelyDefined ∧
      c.Rule35CompliedIfApplicable ∧ c.Rule36Subrule9CompliedIfApplicable ∧
      c.potentialTrialDelaysPreemptedAsPracticallyPossible))

def Rule37ACaseMayProceedToTrial (c : Rule37ATrialReadinessCertification) : Prop :=
  ¬ c.caseSubjectToJudicialManagement ∨ c.judgeCertifiesTrialReady

structure Rule37ADiscoveryDirections where
  judgeConsidersDirectionsMayExpediteTrialReadiness : Prop
  judgeOrdersDiscoveryDirections : Prop

def Rule37AMayOrderDiscoveryDirections (d : Rule37ADiscoveryDirections) : Prop :=
  d.judgeConsidersDirectionsMayExpediteTrialReadiness

structure Rule37AConferenceNotice where
  designatedDefendedAction : Prop
  pleadingsClosed : Prop
  partyAppliesForTrialDate : Prop
  registrarIssuesElectronicNotice : Prop
  noticeSentToRule17Or19Addresses : Prop
  dateTimeAndPlaceSpecified : Prop
  conferenceMethod : Option Rule37AConferenceMethod2026
  caseManagementJudgeIdentifiedIfAvailable : Prop
  preTrialMeetingRequired : Prop
  courtFileOrderedSecuredPaginatedAndIndexedAtLeastTwoDaysBefore : Prop
  agreedMinuteOrSignedMinuteWithExplanationDeliveredAtLeastTwoDaysBefore : Prop

def ValidRule37AConferenceNotice (n : Rule37AConferenceNotice) : Prop :=
  (n.designatedDefendedAction ∧ n.pleadingsClosed ∧ n.partyAppliesForTrialDate →
    (n.registrarIssuesElectronicNotice ∧
      n.noticeSentToRule17Or19Addresses ∧ n.dateTimeAndPlaceSpecified ∧
      n.conferenceMethod.isSome ∧ n.caseManagementJudgeIdentifiedIfAvailable ∧
      n.preTrialMeetingRequired)) ∧
  (n.preTrialMeetingRequired →
    (n.courtFileOrderedSecuredPaginatedAndIndexedAtLeastTwoDaysBefore ∧
      n.agreedMinuteOrSignedMinuteWithExplanationDeliveredAtLeastTwoDaysBefore))

structure Rule37AConferenceMinute where
  recordsAgreementOrRespectivePositionsOnAllAgendaIssues : Prop
  remainingStepsToTrialReadinessIdentified : Prop
  mutuallyBindingTimetableForRemainingStepsSetOut : Prop

def ValidRule37AConferenceMinute (m : Rule37AConferenceMinute) : Prop :=
  m.recordsAgreementOrRespectivePositionsOnAllAgendaIssues ∧
  (m.remainingStepsToTrialReadinessIdentified →
    m.mutuallyBindingTimetableForRemainingStepsSetOut)

structure Rule37AStatementOfIssues where
  undisputedIssuesIdentified : Prop
  disputedIssuesAndNatureOfDisputeIdentified : Prop
  respectiveContentionsForEachDisputedIssueSetOut : Prop
  judgeDispensesWithAppearanceOfOneOrAllParties : Prop

def ValidRule37AStatementOfIssues (s : Rule37AStatementOfIssues) : Prop :=
  s.undisputedIssuesIdentified ∧
  s.disputedIssuesAndNatureOfDisputeIdentified ∧
  s.respectiveContentionsForEachDisputedIssueSetOut

def Rule37AJudgeMayDispenseWithAppearance (s : Rule37AStatementOfIssues) : Prop :=
  s.undisputedIssuesIdentified ∧
  s.disputedIssuesAndNatureOfDisputeIdentified ∧
  s.respectiveContentionsForEachDisputedIssueSetOut

structure Rule37APreTrialAgenda where
  Rules35_36_And37Subrule6Addressed : Prop
  admissionsAndIssueNarrowingEnquiriesAddressed : Prop
  outstandingTrialReadinessStepsAndPeriodsAddressed : Prop
  expertWitnessesAndSingleJointExpertFeasibilityAddressed : Prop
  intendedWitnessesAndEvidenceNatureAddressed : Prop
  refereeReferralPossibilityAddressed : Prop
  electronicDiscoveryAddressed : Prop
  videoConferenceEvidenceAddressed : Prop
  suitableTrialDatesAndDurationAddressed : Prop
  otherTrialReadinessMattersAddressed : Prop

def ValidRule37APreTrialAgenda (a : Rule37APreTrialAgenda) : Prop :=
  a.Rules35_36_And37Subrule6Addressed ∧
  a.admissionsAndIssueNarrowingEnquiriesAddressed ∧
  a.outstandingTrialReadinessStepsAndPeriodsAddressed ∧
  a.expertWitnessesAndSingleJointExpertFeasibilityAddressed ∧
  a.intendedWitnessesAndEvidenceNatureAddressed ∧
  a.refereeReferralPossibilityAddressed ∧
  a.electronicDiscoveryAddressed ∧ a.videoConferenceEvidenceAddressed ∧
  a.suitableTrialDatesAndDurationAddressed ∧ a.otherTrialReadinessMattersAddressed

structure Rule37AConferenceJudgeEngagement where
  settlementOnAllOrSomeIssuesExplored : Prop
  voluntaryMediationConsideredIfAppropriate : Prop
  witnessNumbersAndRepetitionAddressed : Prop
  issuesToBeTriedIdentifiedAndRecorded : Prop

def ValidRule37AConferenceJudgeEngagement
    (j : Rule37AConferenceJudgeEngagement) : Prop :=
  j.settlementOnAllOrSomeIssuesExplored ∧
  j.witnessNumbersAndRepetitionAddressed ∧
  j.issuesToBeTriedIdentifiedAndRecorded

inductive Rule37AConferenceDecision
  | certifyTrialReady
  | refuseCertification
  | imposeTermsAndFurtherConference
  | strikeFromCaseManagementRoll
  | expediteInterlocutoryApplications
  | separateIssuesWithoutPartyAgreement
  | recordDecisionsAndDirectPlaintiffMinute
  | makeCostsOrderIncludingDeBonisPropriis
  deriving DecidableEq, Repr

structure Rule37AConferenceOutcome where
  conferenceHeld : Prop
  decision : Rule37AConferenceDecision

def ValidRule37AConferenceOutcome (o : Rule37AConferenceOutcome) : Prop :=
  o.conferenceHeld

structure Rule37AConferenceRecord where
  minutesAndPartySubmissionsIncluded : Prop
  judicialDirectionsIncluded : Prop
  issuesForTrialIncluded : Prop
  settlementDiscussionsExcluded : Prop
  settlementOffersExcluded : Prop

def ValidRule37AConferenceRecord (r : Rule37AConferenceRecord) : Prop :=
  r.minutesAndPartySubmissionsIncluded ∧ r.judicialDirectionsIncluded ∧
  r.issuesForTrialIncluded ∧ r.settlementDiscussionsExcluded ∧
  r.settlementOffersExcluded

structure Rule37ATrialJudgeUse where
  caseManagementRecordInCourtFile : Prop
  trialJudgeMayConsiderForConductOfTrial : Prop
  trialJudgeMayConsiderForPostponement : Prop
  trialJudgeMayConsiderForCosts : Prop

def ValidRule37ATrialJudgeUse (u : Rule37ATrialJudgeUse) : Prop :=
  u.caseManagementRecordInCourtFile →
    (u.trialJudgeMayConsiderForConductOfTrial ∧
      u.trialJudgeMayConsiderForPostponement ∧ u.trialJudgeMayConsiderForCosts)

structure Rule37AJudgeSeparation where
  caseManagementJudgeIsTrialJudge : Prop
  partiesAgreeInWritingToSameJudge : Prop

def ValidRule37AJudgeSeparation (j : Rule37AJudgeSeparation) : Prop :=
  j.caseManagementJudgeIsTrialJudge → j.partiesAgreeInWritingToSameJudge

structure Rule37AAdverseCosts where
  partyFailsToAdhereToPrinciplesOrRequirements : Prop
  adverseCostsPenaltyImposed : Prop
  costsDeBonisPropriisAgainstRepresentativeOrOtherPerson : Prop
  conductUnreasonablyFrustratesManagementObjectives : Prop

def Rule37AMayPenaliseNonCompliance (c : Rule37AAdverseCosts) : Prop :=
  c.partyFailsToAdhereToPrinciplesOrRequirements


end SouthAfricanUniformRules

namespace SouthAfricanUniformRules

/-! Negative witnesses for the Rule 49(13) discretionary security route. -/
example : ∃ s : Rule49AppealSecurityApplication2026,
    ValidRule49AppealSecurityApplication2026 s ∧
    s.partyAppliedForSecurityForCosts ∧ ¬ s.courtOrdersSecurity := by
  refine ⟨⟨True, True, True, False, False⟩, ?_, trivial, by simp⟩
  simp [ValidRule49AppealSecurityApplication2026]

example : ∃ s : Rule49AppealSecurityApplication2026,
    ValidRule49AppealSecurityApplication2026 s ∧
    ¬ s.partyAppliedForSecurityForCosts ∧ ¬ s.courtOrdersSecurity := by
  refine ⟨⟨False, False, False, False, False⟩, ?_, by simp, by simp⟩
  simp [ValidRule49AppealSecurityApplication2026]

/-! Positive and negative witnesses for the Rule 49(6) set-down sequence. -/
example : ∃ s : Rule49SetDown2026,
    ValidRule49SetDown2026 s ∧ s.appellantApplied ∧
    ¬ s.respondentApplied ∧ ¬ s.appealDeemedLapsed := by
  refine ⟨⟨True, 60, False, 0, False, False⟩, ?_, trivial, by simp, by simp⟩
  simp [ValidRule49SetDown2026]

example : ∃ s : Rule49SetDown2026,
    ValidRule49SetDown2026 s ∧ ¬ s.appellantApplied ∧
    ¬ s.respondentApplied ∧ s.appealDeemedLapsed ∧
    s.respondentMayApplyForWastedCosts := by
  refine ⟨⟨False, 0, False, 0, True, True⟩, ?_, by simp, by simp, by simp, trivial⟩
  simp [ValidRule49SetDown2026]

/-! Rule 49(7) conditional record-copy witnesses: electronic filing does not
    require conventional paper copies; when e-Justice is unavailable, the
    registrar and respondent copy counts become mandatory. -/
example : ∃ r : Rule49AppealRecord2026,
    ValidRule49AppealRecord2026 r ∧ r.eJusticeOperational ∧
    ¬ r.registrarReceivesThreeCopiesIfNoEJustice ∧
    ¬ r.respondentReceivesTwoCopiesIfNoEJustice := by
  refine ⟨⟨True, True, True, False, False, True, True, True, True,
    False, False, False, False⟩, ?_, trivial, by simp, by simp⟩
  simp [ValidRule49AppealRecord2026]

example : ∃ r : Rule49AppealRecord2026,
    ValidRule49AppealRecord2026 r ∧ ¬ r.eJusticeOperational ∧
    r.registrarReceivesThreeCopiesIfNoEJustice ∧
    r.respondentReceivesTwoCopiesIfNoEJustice := by
  refine ⟨⟨False, True, True, True, True, True, True, True, True,
    False, False, False, False⟩, ?_, by simp, trivial, trivial⟩
  simp [ValidRule49AppealRecord2026]

example : ∃ r : Rule49AppealRecord2026,
    ¬ ValidRule49AppealRecord2026 r ∧ ¬ r.eJusticeOperational ∧
    ¬ r.registrarReceivesThreeCopiesIfNoEJustice := by
  refine ⟨⟨False, True, True, False, True, True, True, True, True,
    False, False, False, False⟩, ?_, by simp, by simp⟩
  simp [ValidRule49AppealRecord2026]

/-! Rule 49(15) conditional additional-copy witnesses. -/
example : ∃ h : Rule49AppealHeads2026,
    ValidRule49AppealHeads2026 h ∧ h.eJusticeOperational ∧
    ¬ h.appellantThreeAdditionalCopiesFiledIfNoEJustice ∧
    ¬ h.respondentThreeAdditionalCopiesFiledIfNoEJustice := by
  refine ⟨⟨15, 10, True, True, True, False, False⟩, ?_, trivial, by simp, by simp⟩
  simp [ValidRule49AppealHeads2026]

example : ∃ h : Rule49AppealHeads2026,
    ValidRule49AppealHeads2026 h ∧ ¬ h.eJusticeOperational ∧
    h.appellantThreeAdditionalCopiesFiledIfNoEJustice ∧
    h.respondentThreeAdditionalCopiesFiledIfNoEJustice := by
  refine ⟨⟨15, 10, True, True, False, True, True⟩, ?_, by simp, trivial, trivial⟩
  simp [ValidRule49AppealHeads2026]

example : ∃ h : Rule49AppealHeads2026,
    ¬ ValidRule49AppealHeads2026 h ∧ ¬ h.eJusticeOperational ∧
    ¬ h.respondentThreeAdditionalCopiesFiledIfNoEJustice := by
  refine ⟨⟨15, 10, True, True, False, True, False⟩, ?_, by simp, by simp⟩
  simp [ValidRule49AppealHeads2026]

/-! Rule 49(4) notice-content witness: both the appealed portion and the
    precise variation sought are required for each delivered notice. -/
example : ∃ n : Rule49NoticeOfAppealAndCrossAppeal2026,
    ValidRule49NoticeOfAppealAndCrossAppeal2026 n ∧
    n.noticeOfAppealDeliveredToAllParties ∧ n.crossAppealNoticeDelivered := by
  refine ⟨⟨True, 20, False, True, True, 10, False, True,
    True, True, True, True⟩, ?_, trivial, trivial⟩
  simp [ValidRule49NoticeOfAppealAndCrossAppeal2026]

example : ∃ n : Rule49NoticeOfAppealAndCrossAppeal2026,
    ¬ ValidRule49NoticeOfAppealAndCrossAppeal2026 n ∧
    n.crossAppealNoticeDelivered ∧ ¬ n.crossAppealIdentifiesVariationSought := by
  refine ⟨⟨True, 20, False, True, True, 10, False, True,
    True, True, True, False⟩, ?_, trivial, by simp⟩
  simp [ValidRule49NoticeOfAppealAndCrossAppeal2026]


end SouthAfricanUniformRules

/-! ## Rule 49(9)–(10) boundary witnesses — GN R.6975/2025

These witnesses check both the parties' limited record-reduction powers and
the appeal court's overriding power to require the complete record.
-/
namespace SouthAfricanUniformRules

example : ∃ a : Rule49RecordOmissionAgreement2026,
    ValidRule49RecordOmissionAgreement2026 a := by
  refine ⟨{
    exhibitsOrAnnexuresOmitted := True
    omittedExhibitsOrAnnexuresHaveNoBearingOnAppealPoint := True
    immaterialPortionsOfLengthyDocumentsOmitted := True
    omissionAgreementSetsOutAllOmissions := True
    omissionAgreementSignedByParties := True
    omissionAgreementIncludedInAppealRecord := True
    courtOrdersWholeRecordMadeAvailable := True
    wholeRecordMadeAvailable := True
  }, ?_⟩
  simp [ValidRule49RecordOmissionAgreement2026]

example : ¬ ValidRule49RecordOmissionAgreement2026
    ({ exhibitsOrAnnexuresOmitted := True
       omittedExhibitsOrAnnexuresHaveNoBearingOnAppealPoint := True
       immaterialPortionsOfLengthyDocumentsOmitted := False
       omissionAgreementSetsOutAllOmissions := True
       omissionAgreementSignedByParties := False
       omissionAgreementIncludedInAppealRecord := True
       courtOrdersWholeRecordMadeAvailable := False
       wholeRecordMadeAvailable := False } : Rule49RecordOmissionAgreement2026) := by
  simp [ValidRule49RecordOmissionAgreement2026]

example : ∃ s : Rule49SpecialCaseAppeal2026,
    ValidRule49SpecialCaseAppeal2026 s := by
  refine ⟨{
    appealTurnsExclusivelyOnPointOfLaw := True
    partiesAgreeToSpecialCase := True
    appealSubmittedAsSpecialCase := True
    onlyNecessaryRecordPortionsDelivered := True
    courtOrdersWholeRecordMadeAvailable := True
    wholeRecordMadeAvailable := True
  }, ?_⟩
  simp [ValidRule49SpecialCaseAppeal2026]

example : ¬ ValidRule49SpecialCaseAppeal2026
    ({ appealTurnsExclusivelyOnPointOfLaw := False
       partiesAgreeToSpecialCase := True
       appealSubmittedAsSpecialCase := True
       onlyNecessaryRecordPortionsDelivered := True
       courtOrdersWholeRecordMadeAvailable := False
       wholeRecordMadeAvailable := False } : Rule49SpecialCaseAppeal2026) := by
  simp [ValidRule49SpecialCaseAppeal2026]

example : ¬ ValidRule49SpecialCaseAppeal2026
    ({ appealTurnsExclusivelyOnPointOfLaw := True
       partiesAgreeToSpecialCase := False
       appealSubmittedAsSpecialCase := True
       onlyNecessaryRecordPortionsDelivered := True
       courtOrdersWholeRecordMadeAvailable := False
       wholeRecordMadeAvailable := False } : Rule49SpecialCaseAppeal2026) := by
  simp [ValidRule49SpecialCaseAppeal2026]

end SouthAfricanUniformRules


/-! Rule 49(1)(b)–(c) / Rule 27(3) interaction witnesses. -/
namespace SouthAfricanUniformRules

example : ¬ ValidRule49LeaveApplication2026
    ({ applicationMade := True
       leaveRequestedAtTimeOfJudgmentOrOrder := True
       groundsForLeaveStatedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedWithApplication := True
       daysFromOrderToApplication := 1
       reasonsDeliveredLater := false
       daysFromReasonsToApplication := 0
       goodCauseExtensionGranted := False } : Rule49LeaveApplication2026) := by
  simp [ValidRule49LeaveApplication2026]


example : ValidRule49LeaveApplication2026
    ({ applicationMade := True
       leaveRequestedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedWithApplication := True
       daysFromOrderToApplication := 40
       reasonsDeliveredLater := true
       daysFromReasonsToApplication := 15
       goodCauseExtensionGranted := False } : Rule49LeaveApplication2026) := by
  simp [ValidRule49LeaveApplication2026]

example : ¬ ValidRule49LeaveApplication2026
    ({ applicationMade := True
       leaveRequestedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedWithApplication := False
       daysFromOrderToApplication := 5
       reasonsDeliveredLater := false
       daysFromReasonsToApplication := 0
       goodCauseExtensionGranted := False } : Rule49LeaveApplication2026) := by
  simp [ValidRule49LeaveApplication2026]

example : ¬ ValidRule49LeaveApplication2026
    ({ applicationMade := True
       leaveRequestedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedAtTimeOfJudgmentOrOrder := False
       groundsForLeaveStatedWithApplication := True
       daysFromOrderToApplication := 15
       reasonsDeliveredLater := True
       daysFromReasonsToApplication := 16
       goodCauseExtensionGranted := False } : Rule49LeaveApplication2026) := by
  simp [ValidRule49LeaveApplication2026]

example : ValidRule49ReasonsRequest2026
    ({ courtDeclaredReasonsFurnishedOnApplication := True
       applicationForReasonsDelivered := True
       daysFromOrderToReasonsRequest := 14
       rule27Condonation := {
         applicationOnNotice := True
         goodCauseShown := True
         courtGrantsRelief := True
       } } : Rule49ReasonsRequest2026) := by
  simp [ValidRule49ReasonsRequest2026, ValidExtensionOrCondonation]

example : ¬ ValidRule49ReasonsRequest2026
    ({ courtDeclaredReasonsFurnishedOnApplication := True
       applicationForReasonsDelivered := True
       daysFromOrderToReasonsRequest := 14
       rule27Condonation := {
         applicationOnNotice := True
         goodCauseShown := False
         courtGrantsRelief := False
       } } : Rule49ReasonsRequest2026) := by
  simp [ValidRule49ReasonsRequest2026, ValidExtensionOrCondonation]

end SouthAfricanUniformRules


/-! ## Rule 1B(17) service-channel exception regressions — GN R.6975/2025

The sheriff exception in paragraph (b) applies whether or not a party is a
registered user. The court-ordered-method exception is separately represented
for the registered-user paragraph (a); it is not allowed to erase paragraph
(b)'s express simultaneous-proof requirement for non-sheriff conventional
service.
-/

namespace SouthAfricanUniformRules

example : Rule1BServiceMethodCompliant
    ({ registrarRejectsNonCompliantDocument := False
       documentFailsRule1B4 := False
       rejectionReasonAndNoticeWithinFortyEightHours := False
       correctedDocumentResubmittedWithinOneDay := False
       timeLimitsRemainUnvaried := False
       senderAndRecipientBothRegisteredUsers := False
       sheriffService := True
       serviceMethodOrderedByCourt := False
       serviceThroughSystemRequired := False
       eitherPartyNotRegistered := True
       conventionalServiceUsed := False
       proofOfServiceFiledWithOriginalSimultaneously := False
       serviceDeemedAtRegisteredEmailAddress := False } : Rule1BRejectionAndService) := by
  simp [Rule1BServiceMethodCompliant]

example : Rule1BServiceMethodCompliant
    ({ registrarRejectsNonCompliantDocument := False
       documentFailsRule1B4 := False
       rejectionReasonAndNoticeWithinFortyEightHours := False
       correctedDocumentResubmittedWithinOneDay := False
       timeLimitsRemainUnvaried := False
       senderAndRecipientBothRegisteredUsers := False
       sheriffService := False
       serviceMethodOrderedByCourt := False
       serviceThroughSystemRequired := False
       eitherPartyNotRegistered := True
       conventionalServiceUsed := True
       proofOfServiceFiledWithOriginalSimultaneously := True
       serviceDeemedAtRegisteredEmailAddress := False } : Rule1BRejectionAndService) := by
  simp [Rule1BServiceMethodCompliant]

example : ¬ Rule1BServiceMethodCompliant
    ({ registrarRejectsNonCompliantDocument := False
       documentFailsRule1B4 := False
       rejectionReasonAndNoticeWithinFortyEightHours := False
       correctedDocumentResubmittedWithinOneDay := False
       timeLimitsRemainUnvaried := False
       senderAndRecipientBothRegisteredUsers := False
       sheriffService := False
       serviceMethodOrderedByCourt := False
       serviceThroughSystemRequired := False
       eitherPartyNotRegistered := True
       conventionalServiceUsed := True
       proofOfServiceFiledWithOriginalSimultaneously := False
       serviceDeemedAtRegisteredEmailAddress := False } : Rule1BRejectionAndService) := by
  simp [Rule1BServiceMethodCompliant]

example : Rule1BServiceMethodCompliant
    ({ registrarRejectsNonCompliantDocument := False
       documentFailsRule1B4 := False
       rejectionReasonAndNoticeWithinFortyEightHours := False
       correctedDocumentResubmittedWithinOneDay := False
       timeLimitsRemainUnvaried := False
       senderAndRecipientBothRegisteredUsers := True
       sheriffService := False
       serviceMethodOrderedByCourt := True
       serviceThroughSystemRequired := False
       eitherPartyNotRegistered := False
       conventionalServiceUsed := False
       proofOfServiceFiledWithOriginalSimultaneously := False
       serviceDeemedAtRegisteredEmailAddress := False } : Rule1BRejectionAndService) := by
  simp [Rule1BServiceMethodCompliant]

example : ¬ Rule1BServiceMethodCompliant
    ({ registrarRejectsNonCompliantDocument := False
       documentFailsRule1B4 := False
       rejectionReasonAndNoticeWithinFortyEightHours := False
       correctedDocumentResubmittedWithinOneDay := False
       timeLimitsRemainUnvaried := False
       senderAndRecipientBothRegisteredUsers := True
       sheriffService := True
       serviceMethodOrderedByCourt := False
       serviceThroughSystemRequired := False
       eitherPartyNotRegistered := True
       conventionalServiceUsed := False
       proofOfServiceFiledWithOriginalSimultaneously := False
       serviceDeemedAtRegisteredEmailAddress := False } : Rule1BRejectionAndService) := by
  simp [Rule1BServiceMethodCompliant]

end SouthAfricanUniformRules


/-! ## Rule 4A channel alternatives and address regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : ValidRule4ASubsequentService2026
    ({ notInitiatingProcessUnderRule4OneA := True
       physicalServiceAddressProvided := True
       postalServiceAddressProvided := False
       facsimileAddressProvided := False
       electronicMailAddressProvided := True
       methods := [.handAtPhysicalServiceAddress, .emailToProvidedAddress]
       serviceEffected := True } : Rule4ASubsequentService2026) := by
  simp [ValidRule4ASubsequentService2026]

example : ¬ ValidRule4ASubsequentService2026
    ({ notInitiatingProcessUnderRule4OneA := True
       physicalServiceAddressProvided := True
       postalServiceAddressProvided := False
       facsimileAddressProvided := False
       electronicMailAddressProvided := False
       methods := [.emailToProvidedAddress]
       serviceEffected := True } : Rule4ASubsequentService2026) := by
  simp [ValidRule4ASubsequentService2026]

example : ¬ ValidRule4ASubsequentService2026
    ({ notInitiatingProcessUnderRule4OneA := True
       physicalServiceAddressProvided := True
       postalServiceAddressProvided := True
       facsimileAddressProvided := True
       electronicMailAddressProvided := True
       methods := []
       serviceEffected := True } : Rule4ASubsequentService2026) := by
  simp [ValidRule4ASubsequentService2026]

end SouthAfricanUniformRules


/-! ## Rule 54 audiovisual authorisation regressions — GN R.7531/2026 -/

namespace SouthAfricanUniformRules

example : ValidRule54CriminalSubpoena2026
    ({ issuer := .directorOfPublicProsecutions
       courtIsCircuitCourt := False
       issuedFromRegistrarOffice := True
       directedToSheriff := True
       deliveredToSheriffForService := True
       sufficientCopiesForPersonsServed := True
       privateProsecution := False
       privateProsecutionCostsPaid := False
       substantiallyCorrespondsWithForm16B := True
       serviceMethod := .personal
       substituteRecipientApparentlyAtLeast16 := False
       substituteRecipientApparentlyResidesOrWorksThere := False
       premisesKeptClosedToPreventService := False
       serviceBetweenSevenAndNineteenWherePossible := True
       witnessRequestsOriginal := False
       originalExhibitedToWitness := False
       returnOfServiceSpecifiesMethod := True
       agreedCopyTransmission := none
       witnessAgreedToCopyTransmission := False
       agreedCopyTransmissionProofAttached := False
       returnAndOriginalFiledInDocketOrWithRegistrar := True
       requiredServiceCircumstancesRecorded := True
       uniqueCourtReferenceAndCaseNumber := True
       appearanceDateTimeCourtAddressAndCourtroom := True
       section158InformationIncluded := True
       DPPNameAndContactIncluded := True
       nonComplianceConsequencesIncluded := True
       courtAuthorisedAudiovisualTestimony := False
       audiovisualLinkSentWhenAuthorised := False
       audiovisualCoordinatorContactIncluded := False
       proofOfLinkAndAnyResponseSubmitted := False } : Rule54CriminalSubpoena2026) := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54CriminalSubpoena2026
    ({ issuer := .directorOfPublicProsecutions
       courtIsCircuitCourt := False
       issuedFromRegistrarOffice := True
       directedToSheriff := True
       deliveredToSheriffForService := True
       sufficientCopiesForPersonsServed := True
       privateProsecution := False
       privateProsecutionCostsPaid := False
       substantiallyCorrespondsWithForm16B := True
       serviceMethod := .personal
       substituteRecipientApparentlyAtLeast16 := False
       substituteRecipientApparentlyResidesOrWorksThere := False
       premisesKeptClosedToPreventService := False
       serviceBetweenSevenAndNineteenWherePossible := True
       witnessRequestsOriginal := False
       originalExhibitedToWitness := False
       returnOfServiceSpecifiesMethod := True
       agreedCopyTransmission := none
       witnessAgreedToCopyTransmission := False
       agreedCopyTransmissionProofAttached := False
       returnAndOriginalFiledInDocketOrWithRegistrar := True
       requiredServiceCircumstancesRecorded := True
       uniqueCourtReferenceAndCaseNumber := True
       appearanceDateTimeCourtAddressAndCourtroom := True
       section158InformationIncluded := True
       DPPNameAndContactIncluded := True
       nonComplianceConsequencesIncluded := True
       courtAuthorisedAudiovisualTestimony := True
       audiovisualLinkSentWhenAuthorised := True
       audiovisualCoordinatorContactIncluded := False
       proofOfLinkAndAnyResponseSubmitted := True } : Rule54CriminalSubpoena2026) := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

end SouthAfricanUniformRules



/-! ## Rule 54(1), (3)–(4) workflow completeness regressions -/

namespace SouthAfricanUniformRules

example : ValidRule54IndictmentProcess2026
    rule54IndictmentProcessFixture := by
  simp [ValidRule54IndictmentProcess2026, rule54IndictmentProcessFixture]

example : ¬ ValidRule54IndictmentProcess2026
    { rule54IndictmentProcessFixture with
      noticeOfTrialEndorsedOrAnnexed := False } := by
  simp [ValidRule54IndictmentProcess2026, rule54IndictmentProcessFixture]

example : ¬ ValidRule54IndictmentProcess2026
    { rule54IndictmentProcessFixture with
      noticeSpecifiesCourtSessionAndTime := False } := by
  simp [ValidRule54IndictmentProcess2026, rule54IndictmentProcessFixture]

example : ¬ ValidRule54IndictmentProcess2026
    { rule54IndictmentProcessFixture with
      writIndictmentAndNoticeDeliveredToSheriff := False } := by
  simp [ValidRule54IndictmentProcess2026, rule54IndictmentProcessFixture]

example : ¬ ValidRule54IndictmentProcess2026
    { rule54IndictmentProcessFixture with
      copiesForEachAccused := False } := by
  simp [ValidRule54IndictmentProcess2026, rule54IndictmentProcessFixture]

end SouthAfricanUniformRules


/-! ## Rule 54(1), (3)–(4) distinct prosecutorial actors — GN R.7531/2026 -/

namespace SouthAfricanUniformRules

example : ValidRule54IndictmentProcess2026
    ({ indictmentPresented := True
       writIssuer := .directorOfPublicProsecutions
       trialNoticeIssuer := .otherProsecutor
       sheriffDeliveryIssuer := .otherProsecutorLegalRepresentative
       writIssued := True
       writDirectedToSheriff := True
       noticeOfTrialEndorsedOrAnnexed := True
       noticeSpecifiesCourtSessionAndTime := True
       writIndictmentAndNoticeDeliveredToSheriff := True
       copiesForEachAccused := True
       privateProsecution := False
       privateProsecutionServiceCostsPaidToSheriffAtDelivery := False } : Rule54IndictmentProcess2026) := by
  simp [ValidRule54IndictmentProcess2026]

example : ValidRule54IndictmentProcess2026
    ({ indictmentPresented := True
       writIssuer := .privateProsecutor
       trialNoticeIssuer := .otherProsecutor
       sheriffDeliveryIssuer := .directorOfPublicProsecutions
       writIssued := True
       writDirectedToSheriff := True
       noticeOfTrialEndorsedOrAnnexed := True
       noticeSpecifiesCourtSessionAndTime := True
       writIndictmentAndNoticeDeliveredToSheriff := True
       copiesForEachAccused := True
       privateProsecution := True
       privateProsecutionServiceCostsPaidToSheriffAtDelivery := True } : Rule54IndictmentProcess2026) := by
  simp [ValidRule54IndictmentProcess2026]

example : ¬ ValidRule54IndictmentProcess2026
    ({ indictmentPresented := True
       writIssuer := .privateProsecutor
       trialNoticeIssuer := .otherProsecutor
       sheriffDeliveryIssuer := .directorOfPublicProsecutions
       writIssued := True
       writDirectedToSheriff := True
       noticeOfTrialEndorsedOrAnnexed := True
       noticeSpecifiesCourtSessionAndTime := True
       writIndictmentAndNoticeDeliveredToSheriff := True
       copiesForEachAccused := True
       privateProsecution := True
       privateProsecutionServiceCostsPaidToSheriffAtDelivery := False } : Rule54IndictmentProcess2026) := by
  simp [ValidRule54IndictmentProcess2026]

end SouthAfricanUniformRules


/-! ## Rule 54(1), (3)–(4) actor separation regressions — GN R.7531/2026 -/

namespace SouthAfricanUniformRules

example : ValidRule54IndictmentProcess2026
    ({ indictmentPresented := True
       writIssuer := .directorOfPublicProsecutions
       trialNoticeIssuer := .otherProsecutor
       sheriffDeliveryIssuer := .otherProsecutorLegalRepresentative
       writIssued := True
       writDirectedToSheriff := True
       noticeOfTrialEndorsedOrAnnexed := True
       noticeSpecifiesCourtSessionAndTime := True
       writIndictmentAndNoticeDeliveredToSheriff := True
       copiesForEachAccused := True
       privateProsecution := False
       privateProsecutionServiceCostsPaidToSheriffAtDelivery := False } : Rule54IndictmentProcess2026) := by
  simp [ValidRule54IndictmentProcess2026]

example : ValidRule54IndictmentProcess2026
    ({ indictmentPresented := True
       writIssuer := .privateProsecutor
       trialNoticeIssuer := .otherProsecutor
       sheriffDeliveryIssuer := .directorOfPublicProsecutions
       writIssued := True
       writDirectedToSheriff := True
       noticeOfTrialEndorsedOrAnnexed := True
       noticeSpecifiesCourtSessionAndTime := True
       writIndictmentAndNoticeDeliveredToSheriff := True
       copiesForEachAccused := True
       privateProsecution := True
       privateProsecutionServiceCostsPaidToSheriffAtDelivery := True } : Rule54IndictmentProcess2026) := by
  simp [ValidRule54IndictmentProcess2026]

end SouthAfricanUniformRules


/-! ## Rule 1B(4), (7) oversized-PDF segmentation regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : Rule1BPDFDocumentCompliant
    ({ documentUploaded := True
       uploadedAsPDF := True
       compliesWithHardCopyFormattingRules := True
       notLockedOrPasswordProtected := True
       withinMaximumSystemFileSize := False
       documentExceedsMaximumSystemSize := True
       dividedIntoSeparateCompliantSegments := True
       everySegmentWithinMaximumSystemFileSize := True
       sufficientlyLegible := True
       convertedOriginalFormatRetainedUntilFinalisation := True
       nonPDFExhibitOrAttachment := False
       filedConventionallyOrAsCourtDirects := False
       exhibitListUploadedToSystem := False } : Rule1BPDFUpload) := by
  simp [Rule1BPDFDocumentCompliant]

example : ¬ Rule1BPDFDocumentCompliant
    ({ documentUploaded := True
       uploadedAsPDF := True
       compliesWithHardCopyFormattingRules := True
       notLockedOrPasswordProtected := True
       withinMaximumSystemFileSize := False
       documentExceedsMaximumSystemSize := True
       dividedIntoSeparateCompliantSegments := False
       everySegmentWithinMaximumSystemFileSize := False
       sufficientlyLegible := True
       convertedOriginalFormatRetainedUntilFinalisation := True
       nonPDFExhibitOrAttachment := False
       filedConventionallyOrAsCourtDirects := False
       exhibitListUploadedToSystem := False } : Rule1BPDFUpload) := by
  simp [Rule1BPDFDocumentCompliant]

example : ¬ Rule1BPDFDocumentCompliant
    ({ documentUploaded := True
       uploadedAsPDF := True
       compliesWithHardCopyFormattingRules := True
       notLockedOrPasswordProtected := True
       withinMaximumSystemFileSize := True
       documentExceedsMaximumSystemSize := True
       dividedIntoSeparateCompliantSegments := True
       everySegmentWithinMaximumSystemFileSize := True
       sufficientlyLegible := True
       convertedOriginalFormatRetainedUntilFinalisation := True
       nonPDFExhibitOrAttachment := False
       filedConventionallyOrAsCourtDirects := False
       exhibitListUploadedToSystem := False } : Rule1BPDFUpload) := by
  simp [Rule1BPDFDocumentCompliant]

end SouthAfricanUniformRules


/-! ## Rule 1B(13) filing/deemed-delivery event regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : ValidEJusticeFilingReceipt
    ({ deliveryOrFilingOccurred := True
       systemGeneratedNotification := True
       deemedDeliveryOrFiling := True
       filedAfterRule3ClosingTime := False
       deemedFiledOnNextCourtDay := False } : EJusticeFilingReceipt) := by
  simp [ValidEJusticeFilingReceipt]

example : ¬ ValidEJusticeFilingReceipt
    ({ deliveryOrFilingOccurred := True
       systemGeneratedNotification := False
       deemedDeliveryOrFiling := True
       filedAfterRule3ClosingTime := False
       deemedFiledOnNextCourtDay := False } : EJusticeFilingReceipt) := by
  simp [ValidEJusticeFilingReceipt]

example : ValidEJusticeFilingReceipt
    ({ deliveryOrFilingOccurred := False
       systemGeneratedNotification := False
       deemedDeliveryOrFiling := False
       filedAfterRule3ClosingTime := False
       deemedFiledOnNextCourtDay := False } : EJusticeFilingReceipt) := by
  simp [ValidEJusticeFilingReceipt]

end SouthAfricanUniformRules


/-! ## Rule 1B(9)(b) tendered-electronic-exhibit scope regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : Rule1BExhibitRecordCompliant
    ({ partiesAgreeOnTrialOrHearingExhibits := False
       exhibitsMarkedAndFiledOnSystem := False
       conventionalMethodRequired := False
       exhibitsTenderedAtTrialOrHearing := False
       electronicallyMaintainableExhibits := True
       maintainedInElectronicCourtRecord := False } : Rule1BExhibitRecord) := by
  simp [Rule1BExhibitRecordCompliant]

example : Rule1BExhibitRecordCompliant
    ({ partiesAgreeOnTrialOrHearingExhibits := False
       exhibitsMarkedAndFiledOnSystem := False
       conventionalMethodRequired := False
       exhibitsTenderedAtTrialOrHearing := True
       electronicallyMaintainableExhibits := True
       maintainedInElectronicCourtRecord := True } : Rule1BExhibitRecord) := by
  simp [Rule1BExhibitRecordCompliant]

example : ¬ Rule1BExhibitRecordCompliant
    ({ partiesAgreeOnTrialOrHearingExhibits := False
       exhibitsMarkedAndFiledOnSystem := False
       conventionalMethodRequired := False
       exhibitsTenderedAtTrialOrHearing := True
       electronicallyMaintainableExhibits := True
       maintainedInElectronicCourtRecord := False } : Rule1BExhibitRecord) := by
  simp [Rule1BExhibitRecordCompliant]

end SouthAfricanUniformRules


/-! ## Rule 54 Form 16B contact-information fidelity regressions — GN R.7531/2026 -/

namespace SouthAfricanUniformRules

example : ¬ ValidRule54CriminalSubpoena2026
    ({ issuer := .directorOfPublicProsecutions
       courtIsCircuitCourt := False
       issuedFromRegistrarOffice := True
       directedToSheriff := True
       deliveredToSheriffForService := True
       sufficientCopiesForPersonsServed := True
       privateProsecution := False
       privateProsecutionCostsPaid := False
       substantiallyCorrespondsWithForm16B := True
       serviceMethod := .personal
       substituteRecipientApparentlyAtLeast16 := False
       substituteRecipientApparentlyResidesOrWorksThere := False
       premisesKeptClosedToPreventService := False
       serviceBetweenSevenAndNineteenWherePossible := True
       witnessRequestsOriginal := False
       originalExhibitedToWitness := False
       returnOfServiceSpecifiesMethod := True
       agreedCopyTransmission := none
       witnessAgreedToCopyTransmission := False
       agreedCopyTransmissionProofAttached := False
       returnAndOriginalFiledInDocketOrWithRegistrar := True
       requiredServiceCircumstancesRecorded := True
       uniqueCourtReferenceAndCaseNumber := True
       appearanceDateTimeCourtAddressAndCourtroom := True
       section158InformationIncluded := True
       DPPNameAndContactIncluded := False
       nonComplianceConsequencesIncluded := True
       courtAuthorisedAudiovisualTestimony := False
       audiovisualLinkSentWhenAuthorised := False
       audiovisualCoordinatorContactIncluded := False
       proofOfLinkAndAnyResponseSubmitted := False } : Rule54CriminalSubpoena2026) := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54CriminalSubpoena2026
    ({ issuer := .directorOfPublicProsecutions
       courtIsCircuitCourt := False
       issuedFromRegistrarOffice := True
       directedToSheriff := True
       deliveredToSheriffForService := True
       sufficientCopiesForPersonsServed := True
       privateProsecution := False
       privateProsecutionCostsPaid := False
       substantiallyCorrespondsWithForm16B := True
       serviceMethod := .personal
       substituteRecipientApparentlyAtLeast16 := False
       substituteRecipientApparentlyResidesOrWorksThere := False
       premisesKeptClosedToPreventService := False
       serviceBetweenSevenAndNineteenWherePossible := True
       witnessRequestsOriginal := False
       originalExhibitedToWitness := False
       returnOfServiceSpecifiesMethod := True
       agreedCopyTransmission := none
       witnessAgreedToCopyTransmission := False
       agreedCopyTransmissionProofAttached := False
       returnAndOriginalFiledInDocketOrWithRegistrar := True
       requiredServiceCircumstancesRecorded := True
       uniqueCourtReferenceAndCaseNumber := True
       appearanceDateTimeCourtAddressAndCourtroom := True
       section158InformationIncluded := True
       DPPNameAndContactIncluded := True
       nonComplianceConsequencesIncluded := True
       courtAuthorisedAudiovisualTestimony := True
       audiovisualLinkSentWhenAuthorised := True
       audiovisualCoordinatorContactIncluded := True
       proofOfLinkAndAnyResponseSubmitted := False } : Rule54CriminalSubpoena2026) := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

end SouthAfricanUniformRules


/-! ## Rule 1B(7) segment-size compliance regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : Rule1BSegmentationCompliant
    ({ documentExceedsMaximumSystemSize := True
       dividedIntoSeparateCompliantSegments := True
       everySegmentWithinMaximumSystemFileSize := True
       documentContainsImagesOtherThanText := False
       imageScannedAtSufficientResolution := False } : Rule1BSizeAndImageHandling) := by
  simp [Rule1BSegmentationCompliant]

example : ¬ Rule1BSegmentationCompliant
    ({ documentExceedsMaximumSystemSize := True
       dividedIntoSeparateCompliantSegments := True
       everySegmentWithinMaximumSystemFileSize := False
       documentContainsImagesOtherThanText := False
       imageScannedAtSufficientResolution := False } : Rule1BSizeAndImageHandling) := by
  simp [Rule1BSegmentationCompliant]

example : Rule1BSegmentationCompliant
    ({ documentExceedsMaximumSystemSize := False
       dividedIntoSeparateCompliantSegments := False
       everySegmentWithinMaximumSystemFileSize := False
       documentContainsImagesOtherThanText := False
       imageScannedAtSufficientResolution := False } : Rule1BSizeAndImageHandling) := by
  simp [Rule1BSegmentationCompliant]

end SouthAfricanUniformRules


/-! ## Rule 1B(6)(a)–(d) hard-copy custody and court-retention regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : Rule1BHardCopyCompliant
    ({ hardCopyRequiredToBeFiled := True
       hardCopyScannedAndUploadedAsPDF := True
       hardCopyFiledThroughEJustice := True
       filerRetainsHardCopy := True
       hardCopyProducedIfCourtOrders := True
       hardCopyAvailableForDurationOfMatter := True
       retainedUntilCaseFinalised := True
       courtFileIncludesUploadedHardCopy := True
       courtNotRequiredToRetainUploadedHardCopy := True } : Rule1BHardCopyUpload) := by
  simp [Rule1BHardCopyCompliant]

example : ¬ Rule1BHardCopyCompliant
    ({ hardCopyRequiredToBeFiled := True
       hardCopyScannedAndUploadedAsPDF := False
       hardCopyFiledThroughEJustice := False
       filerRetainsHardCopy := True
       hardCopyProducedIfCourtOrders := True
       hardCopyAvailableForDurationOfMatter := True
       retainedUntilCaseFinalised := True
       courtFileIncludesUploadedHardCopy := True
       courtNotRequiredToRetainUploadedHardCopy := True } : Rule1BHardCopyUpload) := by
  simp [Rule1BHardCopyCompliant]

example : ¬ Rule1BHardCopyCompliant
    ({ hardCopyRequiredToBeFiled := False
       hardCopyScannedAndUploadedAsPDF := True
       hardCopyFiledThroughEJustice := True
       filerRetainsHardCopy := False
       hardCopyProducedIfCourtOrders := True
       hardCopyAvailableForDurationOfMatter := True
       retainedUntilCaseFinalised := True
       courtFileIncludesUploadedHardCopy := True
       courtNotRequiredToRetainUploadedHardCopy := True } : Rule1BHardCopyUpload) := by
  simp [Rule1BHardCopyCompliant]

example : ¬ Rule1BHardCopyCompliant
    ({ hardCopyRequiredToBeFiled := False
       hardCopyScannedAndUploadedAsPDF := True
       hardCopyFiledThroughEJustice := True
       filerRetainsHardCopy := True
       hardCopyProducedIfCourtOrders := True
       hardCopyAvailableForDurationOfMatter := True
       retainedUntilCaseFinalised := True
       courtFileIncludesUploadedHardCopy := False
       courtNotRequiredToRetainUploadedHardCopy := True } : Rule1BHardCopyUpload) := by
  simp [Rule1BHardCopyCompliant]

example : ¬ Rule1BHardCopyCompliant
    ({ hardCopyRequiredToBeFiled := False
       hardCopyScannedAndUploadedAsPDF := True
       hardCopyFiledThroughEJustice := False
       filerRetainsHardCopy := True
       hardCopyProducedIfCourtOrders := True
       hardCopyAvailableForDurationOfMatter := True
       retainedUntilCaseFinalised := True
       courtFileIncludesUploadedHardCopy := True
       courtNotRequiredToRetainUploadedHardCopy := True } : Rule1BHardCopyUpload) := by
  simp [Rule1BHardCopyCompliant]

end SouthAfricanUniformRules


/-! ## Rule 1B(12) outage trigger and (15) court-direction scope regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : Rule1BOutageFallbackCompliant
    ({ filingOrLodgingRequired := False
       deliveredWithinOrdinaryRuleTime := True
       filedAfterRule3ClosingTime := False
       deemedFiledNextCourtDay := False
       technicalProblemPreventsUploadingOrDelivery := False
       conventionalMethodUsedAsFallback := False
       registrarUploadsAfterConventionalFiling := False
       deadlineMissedDueToTechnicalProblem := False
       Rule27ReliefRouteAvailable := False } : Rule1BFilingTimeAndOutage) := by
  simp [Rule1BOutageFallbackCompliant]

example : Rule1BAdjudicationRoute
    ({ serviceDeskExplainsHowSystemOperates := True
       serviceDeskScansAndConvertsHardCopyForRegistrarIssue := True
       serviceDeskScansFilesAndUploadsUnderCaseNumber := True
       serviceDeskServesNonInitiatingHardCopyOnRegisteredUser := True
       serviceDeskRegistersLitigants := True
       serviceDeskProvidesCaseFileAccessCopiesAndTransmission := True
       serviceDeskProvidesOtherSystemAssistance := True
       systemIssuedMatter := True
       systemAdjudicationPermitted := False
       courtDirectsOtherwise := True } : Rule1BServiceDeskAndAdjudication) := by
  simp [Rule1BAdjudicationRoute]

example : ¬ Rule1BAdjudicationRoute
    ({ serviceDeskExplainsHowSystemOperates := True
       serviceDeskScansAndConvertsHardCopyForRegistrarIssue := True
       serviceDeskScansFilesAndUploadsUnderCaseNumber := True
       serviceDeskServesNonInitiatingHardCopyOnRegisteredUser := True
       serviceDeskRegistersLitigants := True
       serviceDeskProvidesCaseFileAccessCopiesAndTransmission := True
       serviceDeskProvidesOtherSystemAssistance := True
       systemIssuedMatter := True
       systemAdjudicationPermitted := False
       courtDirectsOtherwise := False } : Rule1BServiceDeskAndAdjudication) := by
  simp [Rule1BAdjudicationRoute]

example : Rule1BAdjudicationRoute
    ({ serviceDeskExplainsHowSystemOperates := True
       serviceDeskScansAndConvertsHardCopyForRegistrarIssue := True
       serviceDeskScansFilesAndUploadsUnderCaseNumber := True
       serviceDeskServesNonInitiatingHardCopyOnRegisteredUser := True
       serviceDeskRegistersLitigants := True
       serviceDeskProvidesCaseFileAccessCopiesAndTransmission := True
       serviceDeskProvidesOtherSystemAssistance := True
       systemIssuedMatter := True
       systemAdjudicationPermitted := True
       courtDirectsOtherwise := False } : Rule1BServiceDeskAndAdjudication) := by
  simp [Rule1BAdjudicationRoute]

example : ¬ Rule1BAdjudicationRoute
    ({ serviceDeskExplainsHowSystemOperates := True
       serviceDeskScansAndConvertsHardCopyForRegistrarIssue := True
       serviceDeskScansFilesAndUploadsUnderCaseNumber := True
       serviceDeskServesNonInitiatingHardCopyOnRegisteredUser := True
       serviceDeskRegistersLitigants := True
       serviceDeskProvidesCaseFileAccessCopiesAndTransmission := True
       serviceDeskProvidesOtherSystemAssistance := True
       systemIssuedMatter := True
       systemAdjudicationPermitted := True
       courtDirectsOtherwise := True } : Rule1BServiceDeskAndAdjudication) := by
  simp [Rule1BAdjudicationRoute]

end SouthAfricanUniformRules


/-! ## Rule 37A(7)(a) conference-method notice regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : ValidRule37AConferenceNotice
    ({ designatedDefendedAction := True
       pleadingsClosed := True
       partyAppliesForTrialDate := True
       registrarIssuesElectronicNotice := True
       noticeSentToRule17Or19Addresses := True
       dateTimeAndPlaceSpecified := True
       conferenceMethod := some .conventional
       caseManagementJudgeIdentifiedIfAvailable := True
       preTrialMeetingRequired := True
       courtFileOrderedSecuredPaginatedAndIndexedAtLeastTwoDaysBefore := True
       agreedMinuteOrSignedMinuteWithExplanationDeliveredAtLeastTwoDaysBefore := True } : Rule37AConferenceNotice) := by
  simp [ValidRule37AConferenceNotice]

example : ¬ ValidRule37AConferenceNotice
    ({ designatedDefendedAction := True
       pleadingsClosed := True
       partyAppliesForTrialDate := True
       registrarIssuesElectronicNotice := True
       noticeSentToRule17Or19Addresses := True
       dateTimeAndPlaceSpecified := True
       conferenceMethod := none
       caseManagementJudgeIdentifiedIfAvailable := True
       preTrialMeetingRequired := True
       courtFileOrderedSecuredPaginatedAndIndexedAtLeastTwoDaysBefore := True
       agreedMinuteOrSignedMinuteWithExplanationDeliveredAtLeastTwoDaysBefore := True } : Rule37AConferenceNotice) := by
  simp [ValidRule37AConferenceNotice]

end SouthAfricanUniformRules


/-! ## Rule 37A(9)(b)(i) discretionary appearance and method regressions — GN R.6975/2025 -/

namespace SouthAfricanUniformRules

example : ValidRule37ACaseManagementConference2026
    ({ conferenceMethod := .conventional
       judgeDeterminesMethod := True
       judgeDispensesWithAppearanceOfOneOrAllParties := False
       completeStatementOfIssuesConsidered := False
       conferenceRecordIncludedInCourtFile := True
       minutesIncluded := True
       judicialDirectionsIncluded := True
       issuesForTrialRecordIncluded := True
       settlementDiscussionsExcluded := True
       settlementOffersExcluded := True } : Rule37ACaseManagementConference2026) := by
  simp [ValidRule37ACaseManagementConference2026]

example : ValidRule37ACaseManagementConference2026
    ({ conferenceMethod := .eJustice
       judgeDeterminesMethod := True
       judgeDispensesWithAppearanceOfOneOrAllParties := True
       completeStatementOfIssuesConsidered := True
       conferenceRecordIncludedInCourtFile := True
       minutesIncluded := True
       judicialDirectionsIncluded := True
       issuesForTrialRecordIncluded := True
       settlementDiscussionsExcluded := True
       settlementOffersExcluded := True } : Rule37ACaseManagementConference2026) := by
  simp [ValidRule37ACaseManagementConference2026]

example : ¬ ValidRule37ACaseManagementConference2026
    ({ conferenceMethod := .eJustice
       judgeDeterminesMethod := False
       judgeDispensesWithAppearanceOfOneOrAllParties := True
       completeStatementOfIssuesConsidered := True
       conferenceRecordIncludedInCourtFile := True
       minutesIncluded := True
       judicialDirectionsIncluded := True
       issuesForTrialRecordIncluded := True
       settlementDiscussionsExcluded := True
       settlementOffersExcluded := True } : Rule37ACaseManagementConference2026) := by
  simp [ValidRule37ACaseManagementConference2026]

example : ¬ ValidRule37ACaseManagementConference2026
    ({ conferenceMethod := .eJustice
       judgeDeterminesMethod := True
       judgeDispensesWithAppearanceOfOneOrAllParties := True
       completeStatementOfIssuesConsidered := False
       conferenceRecordIncludedInCourtFile := True
       minutesIncluded := True
       judicialDirectionsIncluded := True
       issuesForTrialRecordIncluded := True
       settlementDiscussionsExcluded := True
       settlementOffersExcluded := True } : Rule37ACaseManagementConference2026) := by
  simp [ValidRule37ACaseManagementConference2026]

end SouthAfricanUniformRules


/-! ## Rule 38(1) subpoena issuance, Form 16A and return regressions -/

namespace SouthAfricanUniformRules

example : Rule38WitnessSubpoenaCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := False
       productionRequiredAtTrial := False
       documentSubpoenaSubstantiallyInForm16A := False
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38WitnessSubpoenaCompliant]

example : ¬ Rule38WitnessSubpoenaCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 0
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := False
       productionRequiredAtTrial := False
       documentSubpoenaSubstantiallyInForm16A := False
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38WitnessSubpoenaCompliant]

example : ¬ Rule38WitnessSubpoenaCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := False
       numberOfWitnessesNamed := 4
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := False
       productionRequiredAtTrial := False
       documentSubpoenaSubstantiallyInForm16A := False
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38WitnessSubpoenaCompliant]

example : Rule38DocumentProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := True
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := True
       otherPartiesNotifiedWithinFiveDaysOfLodgement := True
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38DocumentProductionCompliant]

example : ¬ Rule38DocumentProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := True
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := True
       otherPartiesNotifiedWithinFiveDaysOfLodgement := True
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := True
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38DocumentProductionCompliant]

example : Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := True
       thingMadeAvailableForInspection := True
       thingInspectionConditionsSetByRegistrar := True
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := True
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

example : ¬ Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := False
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := True
       thingMadeAvailableForInspection := True
       thingInspectionConditionsSetByRegistrar := True
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := True
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

end SouthAfricanUniformRules


/-! ## Rule 38(7)–(8) narrative/transcript and mandatory-return regressions -/

namespace SouthAfricanUniformRules

example : Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := True
       recordCertifiedByCommissionerAndTranscriber := False
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordReturnedToRegistrarWithCertificate := True } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]

example : Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := False
       recordCertifiedByCommissionerAndTranscriber := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordReturnedToRegistrarWithCertificate := True } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]

example : ¬ Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := False
       recordCertifiedByCommissionerAndTranscriber := False
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordReturnedToRegistrarWithCertificate := True } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]

example : ¬ Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := True
       recordCertifiedByCommissionerAndTranscriber := False
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordReturnedToRegistrarWithCertificate := False } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]


example : Rule38DocumentProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := True
       registrarMustNotAllowInspectionOrCopying := True
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38DocumentProductionCompliant]

example : ¬ Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := True
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]


example : ¬ Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := True
       recordCertifiedByCommissionerAndTranscriber := False
       certificateSignedByCommissioner := False
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordReturnedToRegistrarWithCertificate := True } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]

example : ¬ Rule38CommissionRecordCompliant
    ({ applicationOnNotice := True
       courtFindsConvenientOrNecessaryForJustice := True
       courtOrdersCommission := True
       commissionerExaminesWitnessOrally := True
       partiesMayCrossExamineAndReExamine := True
       commissionerRecordsObjectionsButDoesNotRuleAdmissibility := True
       evidenceRecordedAsInCourt := True
       narrativeFormUsed := True
       recordCertifiedByCommissionerAndTranscriber := False
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := False
       recordReturnedToRegistrarWithCertificate := True } : Rule38CommissionEvidence) := by
  simp [Rule38CommissionRecordCompliant]


example : Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := True
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := True
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

example : ¬ Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := True
       registrarMustNotAllowInspectionOrCopying := True
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := False
       thingMadeAvailableForInspection := False
       thingInspectionConditionsSetByRegistrar := False
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := False
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := False
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

end SouthAfricanUniformRules


/-! ## Rule 38(1)(c)(v) thing-return after inspection/copying/photographing regressions -/

namespace SouthAfricanUniformRules

example : Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := True
       thingMadeAvailableForInspection := True
       thingInspectionConditionsSetByRegistrar := True
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := True
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := True
       producedDocumentOrThingReturnedAfterInspection := True } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

example : ¬ Rule38ThingProductionCompliant
    ({ witnessRequiredAtTrial := True
       issuedFromRegistrarOffice := True
       numberOfWitnessesNamed := 1
       substantiallyInForm16 := True
       sheriffServesUnderRule4 := True
       documentOrThingSpecifiedForProduction := True
       productionRequiredAtTrial := True
       documentSubpoenaSubstantiallyInForm16A := True
       documentLodgedWithRegistrarWithinTenDays := False
       privilegeClaimed := False
       registrarMustNotAllowInspectionOrCopying := False
       registrarMustNotAllowInspectionCopyingOrPhotographing := False
       registrarSetsInspectionAndCopyConditions := False
       otherPartiesNotifiedWithinFiveDaysOfLodgement := False
       thingWhereaboutsProvidedWithinTenDays := True
       thingMadeAvailableForInspection := True
       thingInspectionConditionsSetByRegistrar := True
       partiesNotifiedWithinFiveDaysOfWhereaboutsNotice := True
       documentInspectionAndCopyingCompleted := False
       thingInspectionCopyingOrPhotographingCompleted := True
       producedDocumentOrThingReturnedAfterInspection := False } : Rule38WitnessSubpoena) := by
  simp [Rule38ThingProductionCompliant]

end SouthAfricanUniformRules


/-! ## Rule 39 source-bound default, onus, record, transfer and costs regressions -/

namespace SouthAfricanUniformRules

example : Rule39PlaintiffDefaultRemedy
    ({ rule39TrialProcedureDefault with
       trialCalled := True
       plaintiffAppears := True
       defendantAppears := False
       debtOrLiquidatedDemand := True
       evidenceTenderedForLiquidatedDemand := True
       courtOrdersEvidenceOnLiquidatedDemand := False } : Rule39TrialProcedure) := by
  simp [Rule39PlaintiffDefaultRemedy, rule39TrialProcedureDefault]

example : ¬ Rule39PlaintiffDefaultRemedy
    ({ rule39TrialProcedureDefault with
       trialCalled := True
       plaintiffAppears := True
       defendantAppears := False
       debtOrLiquidatedDemand := True
       evidenceTenderedForLiquidatedDemand := False
       courtOrdersEvidenceOnLiquidatedDemand := True } : Rule39TrialProcedure) := by
  simp [Rule39PlaintiffDefaultRemedy, rule39TrialProcedureDefault]

example : Rule39DefendantDefaultRestriction
    ({ rule39TrialProcedureDefault with
       defendantBarredByPleadingDefault := True
       caseSetDownForHearing := False
       defaultDulyProved := True
       defendantAppears := True
       courtAllowsDefaultingDefendantInInterestsOfJustice := False } : Rule39TrialProcedure) := by
  simp [Rule39DefendantDefaultRestriction, rule39TrialProcedureDefault]

example : ¬ Rule39DefendantDefaultRestriction
    ({ rule39TrialProcedureDefault with
       defendantBarredByPleadingDefault := True
       caseSetDownForHearing := True
       defaultDulyProved := True
       defendantAppears := True
       courtAllowsDefaultingDefendantInInterestsOfJustice := False } : Rule39TrialProcedure) := by
  simp [Rule39DefendantDefaultRestriction, rule39TrialProcedureDefault]

example : Rule39SplitOnusCompliant
    ({ rule39TrialProcedureDefault with
       splitOnusAcrossIssues := True
       plaintiffLeadsEvidenceOnPlaintiffOnusIssuesFirst := True
       defendantLeadsEvidenceOnDefendantOnusIssues := True
       plaintiffMayLeadRebuttalEvidence := True
       plaintiffMayCrossExamineDefendantWitnesses := True
       plaintiffMayReexamineAfterCrossExamination := True
       plaintiffMayRecallWitnessAtLaterStage := True } : Rule39TrialProcedure) := by
  simp [Rule39SplitOnusCompliant]

example : ¬ Rule39SplitOnusCompliant
    ({ rule39TrialProcedureDefault with
       splitOnusAcrossIssues := True
       plaintiffLeadsEvidenceOnPlaintiffOnusIssuesFirst := True
       defendantLeadsEvidenceOnDefendantOnusIssues := True
       plaintiffMayLeadRebuttalEvidence := True
       plaintiffMayCrossExamineDefendantWitnesses := False
       plaintiffMayReexamineAfterCrossExamination := True
       plaintiffMayRecallWitnessAtLaterStage := True } : Rule39TrialProcedure) := by
  simp [Rule39SplitOnusCompliant]

example : Rule39TrialRecordCompliant
    ({ rule39TrialProcedureDefault with
       recordIncludesJudgmentsEvidenceObjectionsAndProceedings := True
       recordIncludesInspectionAndDemonstrations := True
       recordKeptByCourtApprovedMeans := True
       partyRepresented := True
       onlyOneAdvocateExaminesEachWitnessForEachParty := True
       recordingOfficerEmployed := True
       stenographerOrRecorderTakesOath := True } : Rule39TrialProcedure) := by
  simp [Rule39TrialRecordCompliant, rule39TrialProcedureDefault]

example : ¬ Rule39TrialRecordCompliant
    ({ rule39TrialProcedureDefault with
       recordIncludesJudgmentsEvidenceObjectionsAndProceedings := True
       recordIncludesInspectionAndDemonstrations := True
       recordKeptByCourtApprovedMeans := True
       partyRepresented := True
       onlyOneAdvocateExaminesEachWitnessForEachParty := True
       recordingOfficerEmployed := True
       stenographerOrRecorderTakesOath := False } : Rule39TrialProcedure) := by
  simp [Rule39TrialRecordCompliant, rule39TrialProcedureDefault]

example : Rule39TransferAndCostsCompliant
    ({ rule39TrialProcedureDefault with
       partiesConsentToTransferToMagistratesCourtBeforeTrial := True
       writtenTransferApplicationMade := True
       transferApplicationThroughRegistrar := True
       matterWithinMagistratesCourtJurisdiction := True
       courtPenalisesSuccessfulPartyInCosts := True
       courtHasPowerToPenaliseUnnecessarilyProlongedSuccessfulParty := True
       successfulPartyUndulyProlongsProceedings := True
       unnecessaryWitnessesCalled := True } : Rule39TrialProcedure) := by
  simp [Rule39TransferAndCostsCompliant, rule39TrialProcedureDefault]

example : ¬ Rule39TransferAndCostsCompliant
    ({ rule39TrialProcedureDefault with
       partiesConsentToTransferToMagistratesCourtBeforeTrial := True
       writtenTransferApplicationMade := False
       transferApplicationThroughRegistrar := True
       matterWithinMagistratesCourtJurisdiction := True } : Rule39TrialProcedure) := by
  simp [Rule39TransferAndCostsCompliant, rule39TrialProcedureDefault]

example : ¬ Rule39TransferAndCostsCompliant
    ({ rule39TrialProcedureDefault with
       courtPenalisesSuccessfulPartyInCosts := True
       courtHasPowerToPenaliseUnnecessarilyProlongedSuccessfulParty := True
       successfulPartyUndulyProlongsProceedings := False
       unnecessaryWitnessesCalled := True } : Rule39TrialProcedure) := by
  simp [Rule39TransferAndCostsCompliant, rule39TrialProcedureDefault]


example : Rule39TranscriptAccessCompliant
    ({ rule39TrialProcedureDefault with
       partyAppliesForTranscriptionThroughRegistrar := True
       transcriptionOrderedByJudge := False
       partyPaysPrescribedTranscriptFees := False } : Rule39TrialProcedure) := by
  simp [Rule39TranscriptAccessCompliant]

example : ¬ Rule39TranscriptAccessCompliant
    ({ rule39TrialProcedureDefault with
       partyAppliesForTranscriptionThroughRegistrar := True
       transcriptionOrderedByJudge := True
       partyPaysPrescribedTranscriptFees := False } : Rule39TrialProcedure) := by
  simp [Rule39TranscriptAccessCompliant, rule39TrialProcedureDefault]

example : Rule39TranscriptAccessCompliant
    ({ rule39TrialProcedureDefault with
       partyAppliesForTranscriptionThroughRegistrar := True
       transcriptionOrderedByJudge := True
       partyPaysPrescribedTranscriptFees := True } : Rule39TrialProcedure) := by
  simp [Rule39TranscriptAccessCompliant, rule39TrialProcedureDefault]

end SouthAfricanUniformRules


/-! ## Rule 40(1)–(7) indigent process, opponent remedy and costs regressions -/

namespace SouthAfricanUniformRules

example : Rule40IndigentEligibilityCompliant
    ({ rule40IndigentProcessDefault with
       naturalPerson := True
       seeksToBringOrDefendProceedings := True
       doesNotQualifyForLegalAid := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40IndigentEligibilityCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40IndigentEligibilityCompliant
    ({ rule40IndigentProcessDefault with
       naturalPerson := True
       seeksToBringOrDefendProceedings := True
       doesNotQualifyForLegalAid := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40IndigentEligibilityCompliant, rule40IndigentProcessDefault]

example : Rule40ContinuationApplicationCompliant2022
    ({ rule40IndigentProcessDefault with
       seeksContinuationOfExistingActionOrDefence := True
       continuationAlterationInCircumstancesSetOut := True
       continuationNoticeToOppositePartyGiven := True
       oppositePartyObjectsToContinuationApplication := True
       formalCourtApplicationMadeAfterProperNotice := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40ContinuationApplicationCompliant2022, rule40IndigentProcessDefault]

example : ¬ Rule40ContinuationApplicationCompliant2022
    ({ rule40IndigentProcessDefault with
       seeksContinuationOfExistingActionOrDefence := True
       continuationAlterationInCircumstancesSetOut := True
       continuationNoticeToOppositePartyGiven := True
       oppositePartyObjectsToContinuationApplication := True
       formalCourtApplicationMadeAfterProperNotice := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40ContinuationApplicationCompliant2022, rule40IndigentProcessDefault]

example : Rule40PractitionerReferralCompliant
    ({ rule40IndigentProcessDefault with
       indigentApplicationMadeToRegistrar := True
       registrarRefersApplicantToAttorneyAndAdvocate := True
       attorneyInquiresIntoMeansAndMerits := True
       attorneySatisfiedMatterProperlyToAssist := True
       attorneyRequestsRegistrarNominateAdvocate := True
       registrarNominatesWillingAndAbleAdvocate := True
       nominatedAdvocateWillingAndAbleToAct := True
       practitionersActGratuitously := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerReferralCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40PractitionerReferralCompliant
    ({ rule40IndigentProcessDefault with
       registrarRefersApplicantToAttorneyAndAdvocate := True
       attorneyInquiresIntoMeansAndMerits := False
       attorneySatisfiedMatterProperlyToAssist := True
       attorneyRequestsRegistrarNominateAdvocate := True
       registrarNominatesWillingAndAbleAdvocate := True
       nominatedAdvocateWillingAndAbleToAct := True
       practitionersActGratuitously := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerReferralCompliant, rule40IndigentProcessDefault]

example : Rule40ReplacementPractitionerPermitted
    ({ rule40IndigentProcessDefault with
       attorneyOrAdvocateBecomesUnableToAct := True
       replacementRequestMade := True
       registrarMayNominateReplacementPractitioner := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40ReplacementPractitionerPermitted, rule40IndigentProcessDefault]

example : Rule40FinancialLodgementCompliant
    ({ rule40IndigentProcessDefault with
       proceedingsInstituted := True
       affidavitLodgedWithRegistrar := True
       affidavitSetsOutFullFinancialPosition := True
       nonExemptPropertyValue := 639999
       unableToProvideR640000FromEarningsWithinReasonableTime := True
       attorneyAndAdvocateSignGratuitousStatement := True
       practitionersActGratuitously := True
       advocateIssuesProbabilisCausaCertificate := True
       registrarIssuesProcessWithoutFee := True
       registrarAcceptsDocumentsWithoutFee := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40FinancialLodgementCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40FinancialLodgementCompliant
    ({ rule40IndigentProcessDefault with
       proceedingsInstituted := True
       affidavitLodgedWithRegistrar := True
       affidavitSetsOutFullFinancialPosition := True
       nonExemptPropertyValue := 640000
       unableToProvideR640000FromEarningsWithinReasonableTime := True
       attorneyAndAdvocateSignGratuitousStatement := True
       practitionersActGratuitously := True
       advocateIssuesProbabilisCausaCertificate := True
       registrarIssuesProcessWithoutFee := True
       registrarAcceptsDocumentsWithoutFee := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40FinancialLodgementCompliant, rule40IndigentProcessDefault]

example : Rule40IndigentDocumentsHeadedCompliant
    ({ rule40IndigentProcessDefault with
       proceedingsInstituted := True
       pleadingsProcessDocumentsHeadedAsIndigent := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40IndigentDocumentsHeadedCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40IndigentDocumentsHeadedCompliant
    ({ rule40IndigentProcessDefault with
       proceedingsInstituted := True
       pleadingsProcessDocumentsHeadedAsIndigent := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40IndigentDocumentsHeadedCompliant, rule40IndigentProcessDefault]

example : Rule40RegistrarRosterCompliant
    ({ rule40IndigentProcessDefault with
       registrarRefersApplicantToAttorneyAndAdvocate := True
       registrarMaintainsPractitionerRoster := True
       registrarRefersAsFarAsPossibleInRotation := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40RegistrarRosterCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40RegistrarRosterCompliant
    ({ rule40IndigentProcessDefault with
       registrarRefersApplicantToAttorneyAndAdvocate := True
       registrarMaintainsPractitionerRoster := True
       registrarRefersAsFarAsPossibleInRotation := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40RegistrarRosterCompliant, rule40IndigentProcessDefault]

example : Rule40PractitionerConductCompliant
    ({ rule40IndigentProcessDefault with
       practitionersActGratuitously := True
       practitionersWithdrawSettleCompromiseOrDiscontinue := True
       judgeGrantsLeaveForWithdrawalOrSettlementOrDiscontinuance := True } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerConductCompliant, rule40IndigentProcessDefault]

example : ¬ Rule40PractitionerConductCompliant
    ({ rule40IndigentProcessDefault with
       practitionersActGratuitously := True
       practitionersWithdrawSettleCompromiseOrDiscontinue := True
       judgeGrantsLeaveForWithdrawalOrSettlementOrDiscontinuance := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerConductCompliant, rule40IndigentProcessDefault]

example : Rule40OpponentApplicationCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       personProceedingAsIndigent := True
       opponentAppliesOnNotice := True
       applicationSeeksDismissalOrDebarment := True
       courtConsidersApplication := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40OpponentApplicationCompliant, rule40OpponentRemedyAndCostsDefault]

example : ¬ Rule40OpponentApplicationCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       personProceedingAsIndigent := True
       opponentAppliesOnNotice := True
       applicationSeeksDismissalOrDebarment := False
       courtConsidersApplication := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40OpponentApplicationCompliant, rule40OpponentRemedyAndCostsDefault]

example : Rule40IndigentCostsDistributionCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       indigentLitigantAwardedCosts := True
       costsReceivedInWholeOrPart := False } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40IndigentCostsDistributionCompliant, rule40OpponentRemedyAndCostsDefault]

example : Rule40IndigentCostsDistributionCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       indigentLitigantAwardedCosts := True
       costsReceivedInWholeOrPart := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := True
       sheriffServiceAndExecutionChargesPaidFirst := True
       fundsRemainAfterSheriffCharges := True
       sufficientFundsForFullPractitionerFees := True
       attorneyFeesAllowedOnTaxationPaid := True
       advocateFeesAllowedOnTaxationPaid := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40IndigentCostsDistributionCompliant, rule40OpponentRemedyAndCostsDefault]

example : Rule40IndigentCostsDistributionCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       indigentLitigantAwardedCosts := True
       costsReceivedInWholeOrPart := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := True
       sheriffServiceAndExecutionChargesPaidFirst := True
       fundsRemainAfterSheriffCharges := True
       sufficientFundsForFullPractitionerFees := False
       practitionerFeesPaidProRataIfInsufficient := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40IndigentCostsDistributionCompliant, rule40OpponentRemedyAndCostsDefault]

example : ¬ Rule40IndigentCostsDistributionCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       indigentLitigantAwardedCosts := True
       costsReceivedInWholeOrPart := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := True
       sheriffServiceAndExecutionChargesPaidFirst := False
       fundsRemainAfterSheriffCharges := True
       sufficientFundsForFullPractitionerFees := True
       attorneyFeesAllowedOnTaxationPaid := True
       advocateFeesAllowedOnTaxationPaid := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40IndigentCostsDistributionCompliant, rule40OpponentRemedyAndCostsDefault]

example : ¬ Rule40IndigentCostsDistributionCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       indigentLitigantAwardedCosts := True
       costsReceivedInWholeOrPart := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := True
       sheriffServiceAndExecutionChargesPaidFirst := True
       fundsRemainAfterSheriffCharges := True
       sufficientFundsForFullPractitionerFees := False
       practitionerFeesPaidProRataIfInsufficient := False } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40IndigentCostsDistributionCompliant, rule40OpponentRemedyAndCostsDefault]


example : ¬ Rule40PractitionerReferralCompliant
    ({ rule40IndigentProcessDefault with
       naturalPerson := True
       indigentApplicationMadeToRegistrar := True
       seeksToBringOrDefendProceedings := True
       doesNotQualifyForLegalAid := True
       registrarRefersApplicantToAttorneyAndAdvocate := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerReferralCompliant, Rule40IndigentEligibilityCompliant,
    rule40IndigentProcessDefault]

example : ¬ Rule40PractitionerReferralCompliant
    ({ rule40IndigentProcessDefault with
       naturalPerson := True
       indigentApplicationMadeToRegistrar := True
       seeksToBringOrDefendProceedings := True
       doesNotQualifyForLegalAid := True
       registrarRefersApplicantToAttorneyAndAdvocate := True
       attorneyInquiresIntoMeansAndMerits := True
       attorneySatisfiedMatterProperlyToAssist := True
       attorneyRequestsRegistrarNominateAdvocate := True
       registrarNominatesWillingAndAbleAdvocate := True
       nominatedAdvocateWillingAndAbleToAct := True
       practitionersActGratuitously := False } : Rule40IndigentApplicationAndPractitionerProcess2022) := by
  simp [Rule40PractitionerReferralCompliant, Rule40IndigentEligibilityCompliant,
    rule40IndigentProcessDefault]

example : Rule40OpponentApplicationCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       personProceedingAsIndigent := True
       opponentAppliesOnNotice := True
       applicationSeeksDismissalOrDebarment := True
       courtConsidersApplication := True
       courtFindsApplicationWellFounded := True
       courtMayMakeAnyOrderIncludingCosts := True } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40OpponentApplicationCompliant, rule40OpponentRemedyAndCostsDefault]

example : ¬ Rule40OpponentApplicationCompliant
    ({ rule40OpponentRemedyAndCostsDefault with
       personProceedingAsIndigent := True
       opponentAppliesOnNotice := True
       applicationSeeksDismissalOrDebarment := True
       courtConsidersApplication := True
       courtFindsApplicationWellFounded := True
       courtMayMakeAnyOrderIncludingCosts := False } : Rule40OpponentRemedyAndCosts) := by
  simp [Rule40OpponentApplicationCompliant, rule40OpponentRemedyAndCostsDefault]

example : Rule40FreeProcessAndControl
    ({ naturalPerson := True
       doesNotQualifyForLegalAid := True
       seeksToBringOrDefendOrContinueProceedings := True
       continuationApplication := False
       changedCircumstancesExplained := False
       noticeToOppositeParty := False
       oppositePartyObjects := False
       formalCourtApplicationOnNotice := False
       fullMeansAffidavitFiled := True
       propertyExcludingHouseholdClothesToolsBelowR640000 := True
       cannotProvideR640000FromEarningsWithinReasonableTime := True
       attorneyInquiresIntoMeansAndMerits := True
       attorneySatisfiedMayProperlyAssist := True
       registrarNominatesWillingAdvocate := True
       advocateAndAttorneyActGratuitously := True
       certificateOfProbabilisCausaFiled := True
       processAndDocumentsAcceptedWithoutOfficeFees := True
       pleadingsAndProcessHeadedIndigent := True
       registrarMaintainsPractitionerRosterAndRotation := True
       practitionerWithdrawsSettlesOrCompromises := False
       judgeLeaveForPractitionerToWithdrawSettleOrCompromise := False
       opponentMayApplyToDismissOrDebar := True } : Rule40IndigentApplication) := by
  simp [Rule40FreeProcessAndControl]

example : ¬ Rule40FreeProcessAndControl
    ({ naturalPerson := True
       doesNotQualifyForLegalAid := True
       seeksToBringOrDefendOrContinueProceedings := True
       continuationApplication := False
       changedCircumstancesExplained := False
       noticeToOppositeParty := False
       oppositePartyObjects := False
       formalCourtApplicationOnNotice := False
       fullMeansAffidavitFiled := True
       propertyExcludingHouseholdClothesToolsBelowR640000 := True
       cannotProvideR640000FromEarningsWithinReasonableTime := True
       attorneyInquiresIntoMeansAndMerits := True
       attorneySatisfiedMayProperlyAssist := True
       registrarNominatesWillingAdvocate := True
       advocateAndAttorneyActGratuitously := True
       certificateOfProbabilisCausaFiled := True
       processAndDocumentsAcceptedWithoutOfficeFees := True
       pleadingsAndProcessHeadedIndigent := True
       registrarMaintainsPractitionerRosterAndRotation := True
       practitionerWithdrawsSettlesOrCompromises := True
       judgeLeaveForPractitionerToWithdrawSettleOrCompromise := False
       opponentMayApplyToDismissOrDebar := True } : Rule40IndigentApplication) := by
  simp [Rule40FreeProcessAndControl]

end SouthAfricanUniformRules


/-! ## Rule 41(1)–(4) withdrawal, abandonment and settlement regressions -/

namespace SouthAfricanUniformRules

example : Rule41WithdrawalPermitted
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalPermitted]

example : ¬ Rule41WithdrawalPermitted
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := True
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalPermitted]

example : Rule41WithdrawalCostsEffect
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := True
       consentOfAllParties := True
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := True
       consentToPayCostsHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := True
       costsTaxedOnRequest := True
       otherPartyMayApplyForCostsOnNotice := False } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalCostsEffect]

example : Rule41WithdrawalCostsEffect
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalCostsEffect]

example : Rule41AbandonmentCompliant
    ({ decisionOrJudgmentInPartyFavour := True
       abandonmentWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       decisionOrJudgmentHasEffectSubjectToAbandonment := True
       costsRulesApplyMutatisMutandis := True
       abandonmentConsentToPayCostsInNotice := True
       abandonmentConsentToPayCostsHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := True
       abandonmentCostsTaxedOnRequest := True
       otherPartyMayApplyForCostsOnNotice := False } : Rule41AbandonmentFacts) := by
  simp [Rule41AbandonmentCompliant]

example : ¬ Rule41AbandonmentCompliant
    ({ decisionOrJudgmentInPartyFavour := True
       abandonmentWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       decisionOrJudgmentHasEffectSubjectToAbandonment := False
       costsRulesApplyMutatisMutandis := True
       abandonmentConsentToPayCostsInNotice := False
       abandonmentConsentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       abandonmentCostsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41AbandonmentFacts) := by
  simp [Rule41AbandonmentCompliant]

example : Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := False
       settlementReached := True
       settlementReducedToWritingAndSigned := True
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := True
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]

example : ¬ Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := True
       settlementReached := True
       settlementReducedToWritingAndSigned := True
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := True
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]

example : ¬ Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := False
       settlementReached := True
       settlementReducedToWritingAndSigned := False
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := True
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]


example : ¬ Rule41WithdrawalPermitted
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := False
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalPermitted]

example : ¬ Rule41WithdrawalCostsEffect
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := True
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := True
       costsTaxedOnRequest := True
       otherPartyMayApplyForCostsOnNotice := False } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalCostsEffect]

example : ¬ Rule41WithdrawalCostsEffect
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := True
       consentToPayCostsHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := True
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := False } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalCostsEffect]

example : ¬ Rule41WithdrawalCostsEffect
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := False
       consentOfAllParties := False
       leaveOfCourt := False
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := False } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalCostsEffect]

example : ¬ Rule41AbandonmentCompliant
    ({ decisionOrJudgmentInPartyFavour := True
       abandonmentWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       decisionOrJudgmentHasEffectSubjectToAbandonment := True
       costsRulesApplyMutatisMutandis := True
       abandonmentConsentToPayCostsInNotice := True
       abandonmentConsentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       abandonmentCostsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := False } : Rule41AbandonmentFacts) := by
  simp [Rule41AbandonmentCompliant]

example : ¬ Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := False
       settlementReached := True
       settlementReducedToWritingAndSigned := True
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := False
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]


example : ¬ Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := False
       settlementReached := False
       settlementReducedToWritingAndSigned := True
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := True
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]


example : Rule41WithdrawalPermitted
    ({ proceedingsInstitutedByApplicant := True
       matterSetDown := True
       consentOfAllParties := False
       leaveOfCourt := True
       noticeOfWithdrawalDelivered := True
       consentToPayCostsInNotice := False
       consentToPayCostsHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       costsTaxedOnRequest := False
       otherPartyMayApplyForCostsOnNotice := True } : Rule41WithdrawalFacts) := by
  simp [Rule41WithdrawalPermitted]

example : ¬ Rule41SettlementJudgmentApplication
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True
       proceedingsWithdrawn := False
       settlementReached := False
       settlementReducedToWritingAndSigned := True
       settlementNotCarriedOut := True
       partyAppliesForJudgmentInTermsOfSettlement := True
       atLeastFiveDaysNoticeToAllInterestedParties := True
       courtMayGrantJudgmentInTermsOfSettlement := True } : Rule41SettlementPerformance) := by
  simp [Rule41SettlementJudgmentApplication]


example : Rule43RespondentReplyCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43RespondentReplyCompliant]

example : ¬ Rule43RespondentReplyCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := False
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43RespondentReplyCompliant]

example : Rule43DefaultBar
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := False
       respondentReplySwornAndInNatureOfPlea := False
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := True
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := True
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := True
       respondentGivenTenDaysHearingNotice := False
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43DefaultBar]

example : ¬ Rule43HearingCompliant
    ({ spouseApplicant := True
       maintenancePendenteLiteClaimed := True
       contributionToMatrimonialCostsClaimed := False
       interimCareOfChildClaimed := False
       interimContactWithChildClaimed := False
       swornDeclarationStatesReliefAndGrounds := True
       Form17NoticeDelivered := True
       applicationAndNoticeSigned := True
       applicantAddressWithin25Km := True
       applicantEmailAddressAvailable := False
       applicantEmailAddressProvided := False
       serviceAcceptedAtEitherApplicantAddress := True
       respondentRepresentedByAttorney := False
       sheriffServesApplication := True
       attorneyOfRecordServedInsteadOfSheriff := False
       respondentReplyWithinTenDays := True
       respondentReplySwornAndInNatureOfPlea := True
       respondentReplySigned := True
       respondentAddressWithin15Km := True
       respondentAutomaticallyBarredOnDefault := False
       registrarBringsMatterAsSoonAsPossibleAfterReplyPeriod := True
       hearingIsSummary := False
       applicantGivenTenDaysHearingNotice := True
       respondentInDefault := False
       respondentGivenTenDaysHearingNotice := True
       courtMayHearEvidenceAsConsidersNecessary := True
       courtMayDismissApplicationOrMakeOrderAsDeemsFit := True
       materialChangeInCircumstancesOfEitherPartyOrChild := False
       contributionTowardsCostsProvesInadequate := False
       courtMayVaryDecisionOnSameProcedure := False
       variationUsesSameProcedure := False } : Rule43MatrimonialInterimRelief) := by
  simp [Rule43HearingCompliant]

end SouthAfricanUniformRules


/-! ## Rule 41A(1)–(9) current source-bound edge regressions -/

namespace SouthAfricanUniformRules

example : ValidRule41AMediationDefinition
    ({ disputeIsSubjectMatterOrAspectOfLitigation := True
       mediationEnteredByAgreement := True
       mediationIsVoluntary := True
       mediatorIsImpartial := True
       mediatorIsIndependent := True
       mediatorFacilitatesDiscussionAndNegotiation := True
       mediatorAssistsResolutionOrIssueIdentificationOrCompromiseOrOptionsOrPriorities := True } : Rule41AMediationDefinition) := by
  simp [ValidRule41AMediationDefinition]

example : ¬ ValidRule41AMediationDefinition
    ({ disputeIsSubjectMatterOrAspectOfLitigation := True
       mediationEnteredByAgreement := True
       mediationIsVoluntary := True
       mediatorIsImpartial := False
       mediatorIsIndependent := True
       mediatorFacilitatesDiscussionAndNegotiation := True
       mediatorAssistsResolutionOrIssueIdentificationOrCompromiseOrOptionsOrPriorities := True } : Rule41AMediationDefinition) := by
  simp [ValidRule41AMediationDefinition]

example : Rule41AMediationReferralPermitted
    ({ partiesAgreeToMediate := True
       judgmentAlreadyGiven := False
       judgeOrCaseManagementJudgeDirectsConsideration := False
       trialOrOpposedApplicationAlreadyCommenced := False
       leaveOfCourtObtained := False
       jointSignedElectionMinuteDelivered := False
       agreementToMediateEnteredBeforeCommencement := False
       proceduralTimeLimitsSuspendedFromMinuteToConclusion := False
       partyAppliesToLiftAbusedSuspension := False
       courtConsidersApplicationToLiftSuspension := False
       mediationConcludedWithinThirtyDays := False
       courtExtendsForGoodCause := False
       partiesShowGoodCauseForExtension := False
       multiplePartiesSomeDeclineMediation := False
       willingPartiesProceedDespiteOtherRefusal := False
       timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties := False
       multipleIssuesSomeReferredSomeRemainLitigation := False
       unresolvedIssuesProceedToLitigation := False
       communicationsConfidentialAndInadmissible := False
       legalOrDiscoveryOrPartyAgreementExceptionApplies := False
       communicationsDisclosedOrAdmittedInEvidence := False
       mediationActuallyConcluded := False
       mediationConcludedBeforeThirtyDays := False
       completionNoticeGivenToRegistrarAndAllOtherParties := False
       suspensionLapsesAtActualOrDeemedCompletion := False
       extensionOrderNoticeGivenToAllWithinFiveDays := False
       suspensionRemainsDuringExtendedPeriod := False
       suspensionLapsesAtExtendedCompletion := False
       jointMinuteByPartiesAndMediatorWithinFiveDays := False
       jointMinuteRecordsFullPartialOrFailedOutcome := False
       jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing := False
       jointMinuteFiledWithRegistrar := False
       withoutPrejudiceOffersNotDisclosedBeforeJudgment := False
       settlementReached := False
       settlementRule41AppliesMutatisMutandis := False
       mediatorFeesSharedEquallyUnlessAgreedOtherwise := False } : Rule41AMediationProcess2025) := by
  simp [Rule41AMediationReferralPermitted]

example : ¬ Rule41AMediationReferralPermitted
    ({ partiesAgreeToMediate := True
       judgmentAlreadyGiven := True
       judgeOrCaseManagementJudgeDirectsConsideration := False
       trialOrOpposedApplicationAlreadyCommenced := False
       leaveOfCourtObtained := False
       jointSignedElectionMinuteDelivered := False
       agreementToMediateEnteredBeforeCommencement := False
       proceduralTimeLimitsSuspendedFromMinuteToConclusion := False
       partyAppliesToLiftAbusedSuspension := False
       courtConsidersApplicationToLiftSuspension := False
       mediationConcludedWithinThirtyDays := False
       courtExtendsForGoodCause := False
       partiesShowGoodCauseForExtension := False
       multiplePartiesSomeDeclineMediation := False
       willingPartiesProceedDespiteOtherRefusal := False
       timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties := False
       multipleIssuesSomeReferredSomeRemainLitigation := False
       unresolvedIssuesProceedToLitigation := False
       communicationsConfidentialAndInadmissible := False
       legalOrDiscoveryOrPartyAgreementExceptionApplies := False
       communicationsDisclosedOrAdmittedInEvidence := False
       mediationActuallyConcluded := False
       mediationConcludedBeforeThirtyDays := False
       completionNoticeGivenToRegistrarAndAllOtherParties := False
       suspensionLapsesAtActualOrDeemedCompletion := False
       extensionOrderNoticeGivenToAllWithinFiveDays := False
       suspensionRemainsDuringExtendedPeriod := False
       suspensionLapsesAtExtendedCompletion := False
       jointMinuteByPartiesAndMediatorWithinFiveDays := False
       jointMinuteRecordsFullPartialOrFailedOutcome := False
       jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing := False
       jointMinuteFiledWithRegistrar := False
       withoutPrejudiceOffersNotDisclosedBeforeJudgment := False
       settlementReached := False
       settlementRule41AppliesMutatisMutandis := False
       mediatorFeesSharedEquallyUnlessAgreedOtherwise := False } : Rule41AMediationProcess2025) := by
  simp [Rule41AMediationReferralPermitted]

end SouthAfricanUniformRules


/-! ## Rule 41A timing, election, extension, confidentiality and settlement regressions -/

namespace SouthAfricanUniformRules

example : ValidRule41AMediationElectionNotice2025 rule41AMediationNoticeDefault := by
  simp [ValidRule41AMediationElectionNotice2025, rule41AMediationNoticeDefault]

example : ¬ ValidRule41AMediationElectionNotice2025
    ({ rule41AMediationNoticeDefault with
       newActionOrApplication := True
       plaintiffOrApplicantNoticeServedWithInitiatingProcess := True
       initiatingNoticeServedOnEachDefendantOrRespondent := False
       plaintiffOrApplicantStatesAgreementOrOpposition := True
       plaintiffNoticeSubstantiallyForm27 := True
       plaintiffNoticeReasonsClearlyAndConciselyStated := True
       defendantOrRespondentNoticeServedNoLaterThanPleaOrAnsweringAffidavit := True
       defendantNoticeServedOnEachPlaintiffOrApplicantOrAttorney := True
       defendantOrRespondentStatesAgreementOrOpposition := True
       defendantNoticeSubstantiallyForm27 := True
       defendantNoticeReasonsClearlyAndConciselyStated := True
       noticesAreWithoutPrejudice := True
       noticesNotFiledWithRegistrar := True }) := by
  simp [ValidRule41AMediationElectionNotice2025, rule41AMediationNoticeDefault]

example : Rule41AMediationCommencementCompliant rule41AMediationDefault := by
  simp [Rule41AMediationCommencementCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationCommencementCompliant
    ({ rule41AMediationDefault with partiesAgreeToMediate := True }) := by
  simp [Rule41AMediationCommencementCompliant, rule41AMediationDefault]

example : Rule41AMediationSuspensionAndDurationCompliant rule41AMediationDefault := by
  simp [Rule41AMediationSuspensionAndDurationCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationSuspensionAndDurationCompliant
    ({ rule41AMediationDefault with
       partiesAgreeToMediate := True
       proceduralTimeLimitsSuspendedFromMinuteToConclusion := False }) := by
  simp [Rule41AMediationSuspensionAndDurationCompliant, rule41AMediationDefault]

example : Rule41AMediationMultiplePartyAndIssueCompliant
    ({ rule41AMediationDefault with
       multiplePartiesSomeDeclineMediation := True
       willingPartiesProceedDespiteOtherRefusal := True
       timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties := True }) := by
  simp [Rule41AMediationMultiplePartyAndIssueCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationMultiplePartyAndIssueCompliant
    ({ rule41AMediationDefault with
       multiplePartiesSomeDeclineMediation := True
       willingPartiesProceedDespiteOtherRefusal := True
       timeLimitsSuspendedForEveryPartyFromMinuteToConclusionByElectingParties := False }) := by
  simp [Rule41AMediationMultiplePartyAndIssueCompliant, rule41AMediationDefault]

example : Rule41AMediationConfidentialityCompliant
    ({ rule41AMediationDefault with
       communicationsConfidentialAndInadmissible := True }) := by
  simp [Rule41AMediationConfidentialityCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationConfidentialityCompliant
    ({ rule41AMediationDefault with
       communicationsDisclosedOrAdmittedInEvidence := True }) := by
  simp [Rule41AMediationConfidentialityCompliant, rule41AMediationDefault]

example : Rule41AMediationConfidentialityCompliant
    ({ rule41AMediationDefault with
       legalOrDiscoveryOrPartyAgreementExceptionApplies := True
       communicationsDisclosedOrAdmittedInEvidence := True }) := by
  simp [Rule41AMediationConfidentialityCompliant, rule41AMediationDefault]

example : Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       suspensionLapsesAtActualOrDeemedCompletion := True }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       courtExtendsForGoodCause := True
       partiesShowGoodCauseForExtension := True
       suspensionLapsesAtActualOrDeemedCompletion := True }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       courtExtendsForGoodCause := True
       partiesShowGoodCauseForExtension := True
       extensionOrderNoticeGivenToAllWithinFiveDays := True
       suspensionRemainsDuringExtendedPeriod := True }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       courtExtendsForGoodCause := True
       partiesShowGoodCauseForExtension := True
       extensionOrderNoticeGivenToAllWithinFiveDays := True
       suspensionRemainsDuringExtendedPeriod := False }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       mediationActuallyConcluded := True
       mediationConcludedBeforeThirtyDays := True
       completionNoticeGivenToRegistrarAndAllOtherParties := True
       suspensionLapsesAtActualOrDeemedCompletion := True
       jointMinuteByPartiesAndMediatorWithinFiveDays := True
       jointMinuteRecordsFullPartialOrFailedOutcome := True
       jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing := True
       jointMinuteFiledWithRegistrar := True }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationCompletionAndMinuteCompliant
    ({ rule41AMediationDefault with
       mediationActuallyConcluded := True
       mediationConcludedBeforeThirtyDays := True
       completionNoticeGivenToRegistrarAndAllOtherParties := False
       suspensionLapsesAtActualOrDeemedCompletion := True
       jointMinuteByPartiesAndMediatorWithinFiveDays := True
       jointMinuteRecordsFullPartialOrFailedOutcome := True
       jointMinuteIdentifiesAgreedIssuesNotRequiringCourtHearing := True
       jointMinuteFiledWithRegistrar := True }) := by
  simp [Rule41AMediationCompletionAndMinuteCompliant, rule41AMediationDefault]

example : Rule41AMediationSettlementAndFeesCompliant
    ({ rule41AMediationDefault with
       withoutPrejudiceOffersNotDisclosedBeforeJudgment := True
       mediatorFeesSharedEquallyUnlessAgreedOtherwise := True }) := by
  simp [Rule41AMediationSettlementAndFeesCompliant, rule41AMediationDefault]

example : ¬ Rule41AMediationSettlementAndFeesCompliant
    ({ rule41AMediationDefault with
       withoutPrejudiceOffersNotDisclosedBeforeJudgment := True
       settlementReached := True
       settlementRule41AppliesMutatisMutandis := False
       mediatorFeesSharedEquallyUnlessAgreedOtherwise := True }) := by
  simp [Rule41AMediationSettlementAndFeesCompliant, rule41AMediationDefault]

end SouthAfricanUniformRules


/-! ## Rule 45(2), (8) and (12)(f) — source-specific execution edge models -/

namespace SouthAfricanUniformRules

structure Rule45UntaxedCostsException where
  costsAwardedToJudgmentCreditor : Prop
  specifiedCostsIncludedInWrit : Prop
  costsNotYetTaxed : Prop
  dueTaxationThereafter : Prop
  originalAllocatedBillLodgedWithSheriffBeforeSale : Prop
  untaxedCostsExcludedFromAccountAndDistributionPlan : Prop

def Rule45UntaxedCostsExceptionCompliant
    (c : Rule45UntaxedCostsException) : Prop :=
  c.specifiedCostsIncludedInWrit →
    (c.costsAwardedToJudgmentCreditor ∧
      (c.costsNotYetTaxed → c.dueTaxationThereafter) ∧
      (c.costsNotYetTaxed ∧
        ¬ c.originalAllocatedBillLodgedWithSheriffBeforeSale →
          c.untaxedCostsExcludedFromAccountAndDistributionPlan))

example : Rule45UntaxedCostsExceptionCompliant
    ({ costsAwardedToJudgmentCreditor := True
       specifiedCostsIncludedInWrit := True
       costsNotYetTaxed := True
       dueTaxationThereafter := True
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := True } : Rule45UntaxedCostsException) := by
  simp [Rule45UntaxedCostsExceptionCompliant]

example : ¬ Rule45UntaxedCostsExceptionCompliant
    ({ costsAwardedToJudgmentCreditor := False
       specifiedCostsIncludedInWrit := True
       costsNotYetTaxed := True
       dueTaxationThereafter := True
       originalAllocatedBillLodgedWithSheriffBeforeSale := True
       untaxedCostsExcludedFromAccountAndDistributionPlan := False } : Rule45UntaxedCostsException) := by
  simp [Rule45UntaxedCostsExceptionCompliant]

example : ¬ Rule45UntaxedCostsExceptionCompliant
    ({ costsAwardedToJudgmentCreditor := True
       specifiedCostsIncludedInWrit := True
       costsNotYetTaxed := True
       dueTaxationThereafter := False
       originalAllocatedBillLodgedWithSheriffBeforeSale := False
       untaxedCostsExcludedFromAccountAndDistributionPlan := True } : Rule45UntaxedCostsException) := by
  simp [Rule45UntaxedCostsExceptionCompliant]

structure Rule45GarnisheeDisproportionateCostChoice where
  expectedApplicationAndOrderCosts : Nat
  amountExpectedToBeRecovered : Nat
  sheriffConsidersProceedingsLikelyToCostMoreThanRecovery : Prop
  sheriffMaySellAttachedDebtByAuction : Prop
  sheriffMayCedeAttachedDebtAtNominalValue : Prop
  judgmentCreditorConsentsToCession : Prop

def Rule45GarnisheeDisproportionateCostChoiceCompliant
    (g : Rule45GarnisheeDisproportionateCostChoice) : Prop :=
  (g.sheriffConsidersProceedingsLikelyToCostMoreThanRecovery →
    g.amountExpectedToBeRecovered < g.expectedApplicationAndOrderCosts) ∧
  (g.sheriffMayCedeAttachedDebtAtNominalValue →
    g.judgmentCreditorConsentsToCession)

example : Rule45GarnisheeDisproportionateCostChoiceCompliant
    ({ expectedApplicationAndOrderCosts := 500
       amountExpectedToBeRecovered := 200
       sheriffConsidersProceedingsLikelyToCostMoreThanRecovery := True
       sheriffMaySellAttachedDebtByAuction := True
       sheriffMayCedeAttachedDebtAtNominalValue := False
       judgmentCreditorConsentsToCession := False } : Rule45GarnisheeDisproportionateCostChoice) := by
  simp [Rule45GarnisheeDisproportionateCostChoiceCompliant]

example : ¬ Rule45GarnisheeDisproportionateCostChoiceCompliant
    ({ expectedApplicationAndOrderCosts := 100
       amountExpectedToBeRecovered := 500
       sheriffConsidersProceedingsLikelyToCostMoreThanRecovery := True
       sheriffMaySellAttachedDebtByAuction := True
       sheriffMayCedeAttachedDebtAtNominalValue := False
       judgmentCreditorConsentsToCession := False } : Rule45GarnisheeDisproportionateCostChoice) := by
  simp [Rule45GarnisheeDisproportionateCostChoiceCompliant]

example : ¬ Rule45GarnisheeDisproportionateCostChoiceCompliant
    ({ expectedApplicationAndOrderCosts := 100
       amountExpectedToBeRecovered := 500
       sheriffConsidersProceedingsLikelyToCostMoreThanRecovery := False
       sheriffMaySellAttachedDebtByAuction := False
       sheriffMayCedeAttachedDebtAtNominalValue := True
       judgmentCreditorConsentsToCession := False } : Rule45GarnisheeDisproportionateCostChoice) := by
  simp [Rule45GarnisheeDisproportionateCostChoiceCompliant]

structure Rule45IncorporealPriorApplication where
  incorporealPropertyAvailableForAttachment : Prop
  priorCourtApplicationRequired : Prop

def Rule45IncorporealAttachmentMayProceedWithoutPriorApplication
    (a : Rule45IncorporealPriorApplication) : Prop :=
  a.incorporealPropertyAvailableForAttachment →
    ¬ a.priorCourtApplicationRequired

example : Rule45IncorporealAttachmentMayProceedWithoutPriorApplication
    ({ incorporealPropertyAvailableForAttachment := True
       priorCourtApplicationRequired := False } : Rule45IncorporealPriorApplication) := by
  simp [Rule45IncorporealAttachmentMayProceedWithoutPriorApplication]

example : ¬ Rule45IncorporealAttachmentMayProceedWithoutPriorApplication
    ({ incorporealPropertyAvailableForAttachment := True
       priorCourtApplicationRequired := True } : Rule45IncorporealPriorApplication) := by
  simp [Rule45IncorporealAttachmentMayProceedWithoutPriorApplication]

end SouthAfricanUniformRules


/-! ## Rule 45(5), (9) and (12)(b) — undertaking, lien inspection and show-cause rights -/

namespace SouthAfricanUniformRules

structure Rule45UndertakingProductionDuty where
  undertakingGivenWithSurety : Prop
  attachmentLegallyRemovedBeforeSale : Prop
  debtorProducesPropertyOnSaleDay : Prop

def Rule45UndertakingProductionCompliant
    (u : Rule45UndertakingProductionDuty) : Prop :=
  (u.undertakingGivenWithSurety ∧
    ¬ u.attachmentLegallyRemovedBeforeSale) →
      u.debtorProducesPropertyOnSaleDay

example : Rule45UndertakingProductionCompliant
    ({ undertakingGivenWithSurety := True
       attachmentLegallyRemovedBeforeSale := True
       debtorProducesPropertyOnSaleDay := False } : Rule45UndertakingProductionDuty) := by
  simp [Rule45UndertakingProductionCompliant]

example : Rule45UndertakingProductionCompliant
    ({ undertakingGivenWithSurety := True
       attachmentLegallyRemovedBeforeSale := False
       debtorProducesPropertyOnSaleDay := True } : Rule45UndertakingProductionDuty) := by
  simp [Rule45UndertakingProductionCompliant]

example : ¬ Rule45UndertakingProductionCompliant
    ({ undertakingGivenWithSurety := True
       attachmentLegallyRemovedBeforeSale := False
       debtorProducesPropertyOnSaleDay := False } : Rule45UndertakingProductionDuty) := by
  simp [Rule45UndertakingProductionCompliant]

structure Rule45LienInspection where
  propertySubjectToLien : Prop
  originalWarrantExhibitedToLienHolder : Prop
  sheriffMayEnterAndInventoryOrValueProperty : Prop

def Rule45LienInspectionPower (l : Rule45LienInspection) : Prop :=
  l.propertySubjectToLien ∧
    (l.originalWarrantExhibitedToLienHolder →
      l.sheriffMayEnterAndInventoryOrValueProperty)

example : Rule45LienInspectionPower
    ({ propertySubjectToLien := True
       originalWarrantExhibitedToLienHolder := True
       sheriffMayEnterAndInventoryOrValueProperty := True } : Rule45LienInspection) := by
  simp [Rule45LienInspectionPower]

example : ¬ Rule45LienInspectionPower
    ({ propertySubjectToLien := True
       originalWarrantExhibitedToLienHolder := True
       sheriffMayEnterAndInventoryOrValueProperty := False } : Rule45LienInspection) := by
  simp [Rule45LienInspectionPower]

structure Rule45GarnisheeShowCauseRight where
  garnisheeRefusesOrNeglectsNotice : Prop
  sheriffNotifiesJudgmentCreditorForthwith : Prop
  judgmentCreditorMayCallGarnisheeToShowCause : Prop

def Rule45GarnisheeShowCauseRightCompliant
    (g : Rule45GarnisheeShowCauseRight) : Prop :=
  (g.garnisheeRefusesOrNeglectsNotice →
    (g.sheriffNotifiesJudgmentCreditorForthwith ∧
      g.judgmentCreditorMayCallGarnisheeToShowCause))

example : Rule45GarnisheeShowCauseRightCompliant
    ({ garnisheeRefusesOrNeglectsNotice := True
       sheriffNotifiesJudgmentCreditorForthwith := True
       judgmentCreditorMayCallGarnisheeToShowCause := True } : Rule45GarnisheeShowCauseRight) := by
  simp [Rule45GarnisheeShowCauseRightCompliant]

example : ¬ Rule45GarnisheeShowCauseRightCompliant
    ({ garnisheeRefusesOrNeglectsNotice := True
       sheriffNotifiesJudgmentCreditorForthwith := False
       judgmentCreditorMayCallGarnisheeToShowCause := True } : Rule45GarnisheeShowCauseRight) := by
  simp [Rule45GarnisheeShowCauseRightCompliant]

example : ¬ Rule45GarnisheeShowCauseRightCompliant
    ({ garnisheeRefusesOrNeglectsNotice := True
       sheriffNotifiesJudgmentCreditorForthwith := True
       judgmentCreditorMayCallGarnisheeToShowCause := False } : Rule45GarnisheeShowCauseRight) := by
  simp [Rule45GarnisheeShowCauseRightCompliant]

end SouthAfricanUniformRules


/-! ## Rule 46A(3)(b), (4)(a) and (8)(a), (9)(e) — notice and discretionary sale powers -/

namespace SouthAfricanUniformRules

structure Rule46AApplicantNoticeContent where
  hearingDateStated : Prop
  everyRespondentInformedOfHearingAttendance : Prop
  everyRespondentInformedOfTenDayAffidavitRequirementIfOpposingOrSubmitting : Prop
  applicantPhysicalAddressWithin25Km : Prop
  applicantEmailAvailable : Prop
  applicantEmailAddressProvided : Prop
  applicantPostalOrFacsimileAddressAvailable : Prop
  applicantPostalOrFacsimileAddressProvided : Prop

def Rule46AApplicantNoticeContentCompliant
    (n : Rule46AApplicantNoticeContent) : Prop :=
  n.hearingDateStated ∧
    n.everyRespondentInformedOfHearingAttendance ∧
    n.everyRespondentInformedOfTenDayAffidavitRequirementIfOpposingOrSubmitting ∧
    n.applicantPhysicalAddressWithin25Km ∧
    (n.applicantEmailAvailable → n.applicantEmailAddressProvided) ∧
    (n.applicantPostalOrFacsimileAddressAvailable →
      n.applicantPostalOrFacsimileAddressProvided)

example : Rule46AApplicantNoticeContentCompliant
    ({ hearingDateStated := True
       everyRespondentInformedOfHearingAttendance := True
       everyRespondentInformedOfTenDayAffidavitRequirementIfOpposingOrSubmitting := True
       applicantPhysicalAddressWithin25Km := True
       applicantEmailAvailable := True
       applicantEmailAddressProvided := True
       applicantPostalOrFacsimileAddressAvailable := False
       applicantPostalOrFacsimileAddressProvided := False } : Rule46AApplicantNoticeContent) := by
  simp [Rule46AApplicantNoticeContentCompliant]

example : ¬ Rule46AApplicantNoticeContentCompliant
    ({ hearingDateStated := True
       everyRespondentInformedOfHearingAttendance := True
       everyRespondentInformedOfTenDayAffidavitRequirementIfOpposingOrSubmitting := False
       applicantPhysicalAddressWithin25Km := True
       applicantEmailAvailable := False
       applicantEmailAddressProvided := False
       applicantPostalOrFacsimileAddressAvailable := False
       applicantPostalOrFacsimileAddressProvided := False } : Rule46AApplicantNoticeContent) := by
  simp [Rule46AApplicantNoticeContentCompliant]

example : ¬ Rule46AApplicantNoticeContentCompliant
    ({ hearingDateStated := True
       everyRespondentInformedOfHearingAttendance := True
       everyRespondentInformedOfTenDayAffidavitRequirementIfOpposingOrSubmitting := True
       applicantPhysicalAddressWithin25Km := True
       applicantEmailAvailable := True
       applicantEmailAddressProvided := False
       applicantPostalOrFacsimileAddressAvailable := False
       applicantPostalOrFacsimileAddressProvided := False } : Rule46AApplicantNoticeContent) := by
  simp [Rule46AApplicantNoticeContentCompliant]

structure Rule46AAdditionalServiceDirection where
  courtConsidersAdditionalPartyNecessary : Prop
  courtMayOrderServiceOnAdditionalParty : Prop
  courtActuallyOrdersAdditionalService : Prop
  additionalPartyServed : Prop

def Rule46AAdditionalServiceDirectionCompliant
    (s : Rule46AAdditionalServiceDirection) : Prop :=
  (s.courtConsidersAdditionalPartyNecessary →
    s.courtMayOrderServiceOnAdditionalParty) ∧
  (s.courtActuallyOrdersAdditionalService → s.additionalPartyServed)

example : Rule46AAdditionalServiceDirectionCompliant
    ({ courtConsidersAdditionalPartyNecessary := True
       courtMayOrderServiceOnAdditionalParty := True
       courtActuallyOrdersAdditionalService := True
       additionalPartyServed := True } : Rule46AAdditionalServiceDirection) := by
  simp [Rule46AAdditionalServiceDirectionCompliant]

example : ¬ Rule46AAdditionalServiceDirectionCompliant
    ({ courtConsidersAdditionalPartyNecessary := True
       courtMayOrderServiceOnAdditionalParty := False
       courtActuallyOrdersAdditionalService := False
       additionalPartyServed := False } : Rule46AAdditionalServiceDirection) := by
  simp [Rule46AAdditionalServiceDirectionCompliant]

example : ¬ Rule46AAdditionalServiceDirectionCompliant
    ({ courtConsidersAdditionalPartyNecessary := False
       courtMayOrderServiceOnAdditionalParty := False
       courtActuallyOrdersAdditionalService := True
       additionalPartyServed := False } : Rule46AAdditionalServiceDirection) := by
  simp [Rule46AAdditionalServiceDirectionCompliant]

structure Rule46AHighestBidSaleAfterReserveFailure where
  reservePriceNotAchieved : Prop
  sheriffReportFiledWithinFiveDays : Prop
  courtReconsidersHowExecutionShouldProceed : Prop
  courtOrdersSaleToHighestBidder : Prop
  courtConsidersSheriffReportFactors : Prop
  courtConsidersAnyOtherRelevantFactor : Prop

def Rule46AHighestBidSaleAfterReserveFailureCompliant
    (s : Rule46AHighestBidSaleAfterReserveFailure) : Prop :=
  (s.reservePriceNotAchieved →
    (s.sheriffReportFiledWithinFiveDays ∧
      s.courtReconsidersHowExecutionShouldProceed)) ∧
  (s.courtOrdersSaleToHighestBidder →
    (s.reservePriceNotAchieved ∧
      s.courtConsidersSheriffReportFactors ∧
      s.courtConsidersAnyOtherRelevantFactor))

example : Rule46AHighestBidSaleAfterReserveFailureCompliant
    ({ reservePriceNotAchieved := True
       sheriffReportFiledWithinFiveDays := True
       courtReconsidersHowExecutionShouldProceed := True
       courtOrdersSaleToHighestBidder := True
       courtConsidersSheriffReportFactors := True
       courtConsidersAnyOtherRelevantFactor := True } : Rule46AHighestBidSaleAfterReserveFailure) := by
  simp [Rule46AHighestBidSaleAfterReserveFailureCompliant]

example : ¬ Rule46AHighestBidSaleAfterReserveFailureCompliant
    ({ reservePriceNotAchieved := True
       sheriffReportFiledWithinFiveDays := False
       courtReconsidersHowExecutionShouldProceed := True
       courtOrdersSaleToHighestBidder := False
       courtConsidersSheriffReportFactors := False
       courtConsidersAnyOtherRelevantFactor := False } : Rule46AHighestBidSaleAfterReserveFailure) := by
  simp [Rule46AHighestBidSaleAfterReserveFailureCompliant]

example : ¬ Rule46AHighestBidSaleAfterReserveFailureCompliant
    ({ reservePriceNotAchieved := True
       sheriffReportFiledWithinFiveDays := True
       courtReconsidersHowExecutionShouldProceed := True
       courtOrdersSaleToHighestBidder := True
       courtConsidersSheriffReportFactors := False
       courtConsidersAnyOtherRelevantFactor := True } : Rule46AHighestBidSaleAfterReserveFailure) := by
  simp [Rule46AHighestBidSaleAfterReserveFailureCompliant]

end SouthAfricanUniformRules


/-! ## Rule 46A(8)(a) — court-initiated or affected-party sale-condition power -/

namespace SouthAfricanUniformRules

structure Rule46AConditionsOfSaleDirection where
  courtActsOfOwnAccord : Prop
  affectedPartyAppliesForCondition : Prop
  courtOrdersConditionIncludedInSale : Prop
  conditionConsideredAppropriateByCourt : Prop

def Rule46AConditionsOfSaleDirectionCompliant
    (d : Rule46AConditionsOfSaleDirection) : Prop :=
  d.courtOrdersConditionIncludedInSale →
    ((d.courtActsOfOwnAccord ∨ d.affectedPartyAppliesForCondition) ∧
      d.conditionConsideredAppropriateByCourt)

example : Rule46AConditionsOfSaleDirectionCompliant
    ({ courtActsOfOwnAccord := True
       affectedPartyAppliesForCondition := False
       courtOrdersConditionIncludedInSale := True
       conditionConsideredAppropriateByCourt := True } : Rule46AConditionsOfSaleDirection) := by
  simp [Rule46AConditionsOfSaleDirectionCompliant]

example : Rule46AConditionsOfSaleDirectionCompliant
    ({ courtActsOfOwnAccord := False
       affectedPartyAppliesForCondition := True
       courtOrdersConditionIncludedInSale := True
       conditionConsideredAppropriateByCourt := True } : Rule46AConditionsOfSaleDirection) := by
  simp [Rule46AConditionsOfSaleDirectionCompliant]

example : ¬ Rule46AConditionsOfSaleDirectionCompliant
    ({ courtActsOfOwnAccord := False
       affectedPartyAppliesForCondition := False
       courtOrdersConditionIncludedInSale := True
       conditionConsideredAppropriateByCourt := True } : Rule46AConditionsOfSaleDirection) := by
  simp [Rule46AConditionsOfSaleDirectionCompliant]

example : ¬ Rule46AConditionsOfSaleDirectionCompliant
    ({ courtActsOfOwnAccord := True
       affectedPartyAppliesForCondition := False
       courtOrdersConditionIncludedInSale := True
       conditionConsideredAppropriateByCourt := False } : Rule46AConditionsOfSaleDirection) := by
  simp [Rule46AConditionsOfSaleDirectionCompliant]

end SouthAfricanUniformRules


/-! ## Rule 46(4)(a) — sheriff entry to inspect improvements and locksmith limit -/

namespace SouthAfricanUniformRules

structure Rule46SheriffEntryForImprovements where
  sheriffEntersPropertyBuildingOrStructure : Prop
  entryPurposeIsToAscertainImprovementsAndTheirCondition : Prop
  propertyBuildingOrStructureLocked : Prop
  reasonableAttemptsToGainAccessFailed : Prop
  sheriffUsesLocksmith : Prop

def Rule46SheriffEntryCompliant
    (e : Rule46SheriffEntryForImprovements) : Prop :=
  (e.sheriffEntersPropertyBuildingOrStructure →
    e.entryPurposeIsToAscertainImprovementsAndTheirCondition) ∧
  (e.sheriffUsesLocksmith →
    (e.sheriffEntersPropertyBuildingOrStructure ∧
      e.propertyBuildingOrStructureLocked ∧
      e.reasonableAttemptsToGainAccessFailed))

example : Rule46SheriffEntryCompliant
    ({ sheriffEntersPropertyBuildingOrStructure := True
       entryPurposeIsToAscertainImprovementsAndTheirCondition := True
       propertyBuildingOrStructureLocked := True
       reasonableAttemptsToGainAccessFailed := True
       sheriffUsesLocksmith := True } : Rule46SheriffEntryForImprovements) := by
  simp [Rule46SheriffEntryCompliant]

example : ¬ Rule46SheriffEntryCompliant
    ({ sheriffEntersPropertyBuildingOrStructure := True
       entryPurposeIsToAscertainImprovementsAndTheirCondition := False
       propertyBuildingOrStructureLocked := False
       reasonableAttemptsToGainAccessFailed := False
       sheriffUsesLocksmith := False } : Rule46SheriffEntryForImprovements) := by
  simp [Rule46SheriffEntryCompliant]

example : ¬ Rule46SheriffEntryCompliant
    ({ sheriffEntersPropertyBuildingOrStructure := True
       entryPurposeIsToAscertainImprovementsAndTheirCondition := True
       propertyBuildingOrStructureLocked := True
       reasonableAttemptsToGainAccessFailed := False
       sheriffUsesLocksmith := True } : Rule46SheriffEntryForImprovements) := by
  simp [Rule46SheriffEntryCompliant]

end SouthAfricanUniformRules


/-! ## Rule 46(4)(b), (8)(a)(iii), (13)(b) and (14)(b)(ii) — venue, conditions, transfer and inspection -/

namespace SouthAfricanUniformRules

structure Rule46SaleVenueAuthority where
  saleWithinPropertyDistrict : Prop
  saleConductedByFirstAttachingSheriff : Prop
  sheriffAuthorisesDifferentVenueOrSheriff : Prop
  goodCauseShown : Prop
  saleRemainsSubjectToRule46_8d : Prop

def Rule46SaleVenueAuthorityCompliant
    (v : Rule46SaleVenueAuthority) : Prop :=
  (¬ v.saleWithinPropertyDistrict ∨ ¬ v.saleConductedByFirstAttachingSheriff) →
    (v.sheriffAuthorisesDifferentVenueOrSheriff ∧
      v.goodCauseShown ∧ v.saleRemainsSubjectToRule46_8d)

example : Rule46SaleVenueAuthorityCompliant
    ({ saleWithinPropertyDistrict := True
       saleConductedByFirstAttachingSheriff := True
       sheriffAuthorisesDifferentVenueOrSheriff := False
       goodCauseShown := False
       saleRemainsSubjectToRule46_8d := False } : Rule46SaleVenueAuthority) := by
  simp [Rule46SaleVenueAuthorityCompliant]

example : Rule46SaleVenueAuthorityCompliant
    ({ saleWithinPropertyDistrict := False
       saleConductedByFirstAttachingSheriff := False
       sheriffAuthorisesDifferentVenueOrSheriff := True
       goodCauseShown := True
       saleRemainsSubjectToRule46_8d := True } : Rule46SaleVenueAuthority) := by
  simp [Rule46SaleVenueAuthorityCompliant]

example : ¬ Rule46SaleVenueAuthorityCompliant
    ({ saleWithinPropertyDistrict := False
       saleConductedByFirstAttachingSheriff := True
       sheriffAuthorisesDifferentVenueOrSheriff := True
       goodCauseShown := False
       saleRemainsSubjectToRule46_8d := True } : Rule46SaleVenueAuthority) := by
  simp [Rule46SaleVenueAuthorityCompliant]

structure Rule46ConditionsAmendmentSubmission where
  interestedPartySubmitsFurtherOrAmendedConditions : Prop
  submissionMadeInWriting : Prop
  submissionDeliveredToSheriff : Prop
  submittedAtLeastTwentyFiveDaysBeforeSale : Prop

def Rule46ConditionsAmendmentSubmissionCompliant
    (s : Rule46ConditionsAmendmentSubmission) : Prop :=
  s.interestedPartySubmitsFurtherOrAmendedConditions →
    (s.submissionMadeInWriting ∧ s.submissionDeliveredToSheriff ∧
      s.submittedAtLeastTwentyFiveDaysBeforeSale)

example : Rule46ConditionsAmendmentSubmissionCompliant
    ({ interestedPartySubmitsFurtherOrAmendedConditions := True
       submissionMadeInWriting := True
       submissionDeliveredToSheriff := True
       submittedAtLeastTwentyFiveDaysBeforeSale := True } : Rule46ConditionsAmendmentSubmission) := by
  simp [Rule46ConditionsAmendmentSubmissionCompliant]

example : ¬ Rule46ConditionsAmendmentSubmissionCompliant
    ({ interestedPartySubmitsFurtherOrAmendedConditions := True
       submissionMadeInWriting := False
       submissionDeliveredToSheriff := True
       submittedAtLeastTwentyFiveDaysBeforeSale := True } : Rule46ConditionsAmendmentSubmission) := by
  simp [Rule46ConditionsAmendmentSubmissionCompliant]

example : ¬ Rule46ConditionsAmendmentSubmissionCompliant
    ({ interestedPartySubmitsFurtherOrAmendedConditions := True
       submissionMadeInWriting := True
       submissionDeliveredToSheriff := True
       submittedAtLeastTwentyFiveDaysBeforeSale := False } : Rule46ConditionsAmendmentSubmission) := by
  simp [Rule46ConditionsAmendmentSubmissionCompliant]

structure Rule46TransferEffect where
  sheriffGivesTransferToPurchaser : Prop
  purchaseMoneyPaid : Prop
  conditionsOfSalePerformed : Prop
  sheriffDoesActsNecessaryToRegisterTransfer : Prop
  sheriffActsValidAndEffectualAsIfOwner : Prop

def Rule46TransferEffectCompliant (t : Rule46TransferEffect) : Prop :=
  (t.sheriffGivesTransferToPurchaser →
    (t.purchaseMoneyPaid ∧ t.conditionsOfSalePerformed)) ∧
  (t.sheriffDoesActsNecessaryToRegisterTransfer →
    t.sheriffActsValidAndEffectualAsIfOwner)

example : Rule46TransferEffectCompliant
    ({ sheriffGivesTransferToPurchaser := True
       purchaseMoneyPaid := True
       conditionsOfSalePerformed := True
       sheriffDoesActsNecessaryToRegisterTransfer := True
       sheriffActsValidAndEffectualAsIfOwner := True } : Rule46TransferEffect) := by
  simp [Rule46TransferEffectCompliant]

example : ¬ Rule46TransferEffectCompliant
    ({ sheriffGivesTransferToPurchaser := True
       purchaseMoneyPaid := False
       conditionsOfSalePerformed := True
       sheriffDoesActsNecessaryToRegisterTransfer := False
       sheriffActsValidAndEffectualAsIfOwner := False } : Rule46TransferEffect) := by
  simp [Rule46TransferEffectCompliant]

example : ¬ Rule46TransferEffectCompliant
    ({ sheriffGivesTransferToPurchaser := False
       purchaseMoneyPaid := False
       conditionsOfSalePerformed := False
       sheriffDoesActsNecessaryToRegisterTransfer := True
       sheriffActsValidAndEffectualAsIfOwner := False } : Rule46TransferEffect) := by
  simp [Rule46TransferEffectCompliant]

structure Rule46PlanInspectionNotice where
  distributionPlanPrepared : Prop
  noticeGivenImmediatelyThereafter : Prop
  allWritPartiesAndExecutionDebtorNotified : Prop
  inspectionAtSheriffOffice : Prop
  inspectionAtRegistrarOffice : Prop
  inspectionPeriodFifteenDaysFromStatedDate : Prop
  allWritPartiesSignifyWrittenAgreement : Prop

def Rule46PlanInspectionNoticeCompliant
    (n : Rule46PlanInspectionNotice) : Prop :=
  (n.distributionPlanPrepared →
    (n.noticeGivenImmediatelyThereafter ∧
      n.allWritPartiesAndExecutionDebtorNotified)) ∧
  (n.distributionPlanPrepared ∧ ¬ n.allWritPartiesSignifyWrittenAgreement →
    (n.inspectionAtSheriffOffice ∧
      n.inspectionAtRegistrarOffice ∧
      n.inspectionPeriodFifteenDaysFromStatedDate))

example : Rule46PlanInspectionNoticeCompliant
    ({ distributionPlanPrepared := True
       noticeGivenImmediatelyThereafter := True
       allWritPartiesAndExecutionDebtorNotified := True
       inspectionAtSheriffOffice := True
       inspectionAtRegistrarOffice := True
       inspectionPeriodFifteenDaysFromStatedDate := True
       allWritPartiesSignifyWrittenAgreement := False } : Rule46PlanInspectionNotice) := by
  simp [Rule46PlanInspectionNoticeCompliant]

example : ¬ Rule46PlanInspectionNoticeCompliant
    ({ distributionPlanPrepared := True
       noticeGivenImmediatelyThereafter := True
       allWritPartiesAndExecutionDebtorNotified := True
       inspectionAtSheriffOffice := False
       inspectionAtRegistrarOffice := True
       inspectionPeriodFifteenDaysFromStatedDate := True
       allWritPartiesSignifyWrittenAgreement := False } : Rule46PlanInspectionNotice) := by
  simp [Rule46PlanInspectionNoticeCompliant]

end SouthAfricanUniformRules


/-! ## Rule 47(1)–(6) and Rule 47A — security-for-costs regression matrix -/

namespace SouthAfricanUniformRules

def rule47SecurityDefault : Rule47SecurityForCosts :=
  { partyEntitledAndDesiringToDemandSecurity := False
    proceedingsCommenced := False
    noticeDeliveredAsSoonAsPracticable := False
    groundsForSecurityStated := False
    amountDemandedStated := False
    onlyAmountContested := False
    registrarDeterminesAmount := False
    registrarDecisionOnAmountIsFinal := False
    liabilityToGiveSecurityContested := False
    securityNotFurnishedWithinTenDaysOfDemandOrDecision := False
    otherPartyMayApplyOnNoticeForSecurityAndStay := False
    courtMayOrderSecurityAndStayUntilCompliedWith := False
    securityNotGivenWithinReasonableTime := False
    courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder := False
    registrarDirectsFormAmountAndManner := False
    courtOtherwiseDirectsFormAmountOrManner := False
    partiesOtherwiseAgreeOnFormAmountOrManner := False
    applicationByPartyInWhoseFavourSecurityIsProvided := False
    interestedPartiesGivenNoticeOfIncreaseApplication := False
    registrarSatisfiedOriginalSecurityNoLongerSufficient := False
    registrarMayIncreaseSecurityAmount := False
    registrarDecisionOnIncreaseIsFinal := False }

example : Rule47DemandCompliant
    ({ rule47SecurityDefault with
       partyEntitledAndDesiringToDemandSecurity := True
       proceedingsCommenced := True
       noticeDeliveredAsSoonAsPracticable := True
       groundsForSecurityStated := True
       amountDemandedStated := True } : Rule47SecurityForCosts) := by
  simp [Rule47DemandCompliant, rule47SecurityDefault]

example : ¬ Rule47DemandCompliant
    ({ rule47SecurityDefault with
       partyEntitledAndDesiringToDemandSecurity := True
       proceedingsCommenced := True
       noticeDeliveredAsSoonAsPracticable := True
       groundsForSecurityStated := False
       amountDemandedStated := True } : Rule47SecurityForCosts) := by
  simp [Rule47DemandCompliant, rule47SecurityDefault]

example : Rule47RegistrarAmountDecisionFinal
    ({ rule47SecurityDefault with
       onlyAmountContested := True
       registrarDeterminesAmount := True
       registrarDecisionOnAmountIsFinal := True } : Rule47SecurityForCosts) := by
  simp [Rule47RegistrarAmountDecisionFinal, rule47SecurityDefault]

example : ¬ Rule47RegistrarAmountDecisionFinal
    ({ rule47SecurityDefault with
       onlyAmountContested := True
       registrarDeterminesAmount := True
       registrarDecisionOnAmountIsFinal := False } : Rule47SecurityForCosts) := by
  simp [Rule47RegistrarAmountDecisionFinal, rule47SecurityDefault]

example : Rule47CourtApplicationAvailable
    ({ rule47SecurityDefault with
       liabilityToGiveSecurityContested := True
       otherPartyMayApplyOnNoticeForSecurityAndStay := True
       courtMayOrderSecurityAndStayUntilCompliedWith := True } : Rule47SecurityForCosts) := by
  simp [Rule47CourtApplicationAvailable, rule47SecurityDefault]

example : Rule47CourtApplicationAvailable rule47SecurityDefault := by
  simp [Rule47CourtApplicationAvailable, rule47SecurityDefault]

example : ¬ Rule47CourtApplicationAvailable
    ({ rule47SecurityDefault with
       securityNotFurnishedWithinTenDaysOfDemandOrDecision := True
       otherPartyMayApplyOnNoticeForSecurityAndStay := False
       courtMayOrderSecurityAndStayUntilCompliedWith := True } : Rule47SecurityForCosts) := by
  simp [Rule47CourtApplicationAvailable, rule47SecurityDefault]

example : Rule47CourtDefaultRemedyAvailable
    ({ rule47SecurityDefault with
       securityNotGivenWithinReasonableTime := True
       courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder := True } : Rule47SecurityForCosts) := by
  simp [Rule47CourtDefaultRemedyAvailable, rule47SecurityDefault]

example : ¬ Rule47CourtDefaultRemedyAvailable
    ({ rule47SecurityDefault with
       securityNotGivenWithinReasonableTime := True
       courtMayDismissProceedingsStrikePleadingOrMakeOtherOrder := False } : Rule47SecurityForCosts) := by
  simp [Rule47CourtDefaultRemedyAvailable, rule47SecurityDefault]

example : Rule47SecurityFormCompliant
    ({ rule47SecurityDefault with
       registrarDirectsFormAmountAndManner := True } : Rule47SecurityForCosts) := by
  simp [Rule47SecurityFormCompliant, rule47SecurityDefault]

example : Rule47SecurityFormCompliant
    ({ rule47SecurityDefault with
       partiesOtherwiseAgreeOnFormAmountOrManner := True } : Rule47SecurityForCosts) := by
  simp [Rule47SecurityFormCompliant, rule47SecurityDefault]

example : Rule47RegistrarIncreaseAvailable
    ({ rule47SecurityDefault with
       applicationByPartyInWhoseFavourSecurityIsProvided := True
       interestedPartiesGivenNoticeOfIncreaseApplication := True
       registrarSatisfiedOriginalSecurityNoLongerSufficient := True
       registrarMayIncreaseSecurityAmount := True
       registrarDecisionOnIncreaseIsFinal := True } : Rule47SecurityForCosts) := by
  simp [Rule47RegistrarIncreaseAvailable, rule47SecurityDefault]

example : ¬ Rule47RegistrarIncreaseAvailable
    ({ rule47SecurityDefault with
       applicationByPartyInWhoseFavourSecurityIsProvided := True
       interestedPartiesGivenNoticeOfIncreaseApplication := True
       registrarSatisfiedOriginalSecurityNoLongerSufficient := True
       registrarMayIncreaseSecurityAmount := False
       registrarDecisionOnIncreaseIsFinal := True } : Rule47SecurityForCosts) := by
  simp [Rule47RegistrarIncreaseAvailable, rule47SecurityDefault]

example : Rule47ASecurityExemptionApplies
    ({ legalAidRenderedByStatutorilyEstablishedBoard := True
       securityForOpposingPartyCostsDemanded := False
       courtDirectsSecurityDespiteExemption := False } : Rule47ALegalAidSecurity) := by
  simp [Rule47ASecurityExemptionApplies]

example : ¬ Rule47ASecurityExemptionApplies
    ({ legalAidRenderedByStatutorilyEstablishedBoard := True
       securityForOpposingPartyCostsDemanded := True
       courtDirectsSecurityDespiteExemption := False } : Rule47ALegalAidSecurity) := by
  simp [Rule47ASecurityExemptionApplies]

example : Rule47ASecurityExemptionApplies
    ({ legalAidRenderedByStatutorilyEstablishedBoard := True
       securityForOpposingPartyCostsDemanded := True
       courtDirectsSecurityDespiteExemption := True } : Rule47ALegalAidSecurity) := by
  simp [Rule47ASecurityExemptionApplies]

end SouthAfricanUniformRules


/-! ## Rule 48(1)–(7) — integrated source-bound regression matrix -/

namespace SouthAfricanUniformRules

def rule48TaxationDefault : Rule48TaxationReview :=
  { dissatisfiedWithTaxingMasterRuling := False
    itemObjectedToOrDisallowedMeroMotu := False
    noticeWithinFifteenDaysAfterAllocatur := False
    reviewNoticeDeliveredToTaxingMaster := False
    noticeIdentifiesEachItemOrPart := False
    noticeAllegesObjectionOrMeroMotuDisallowance := False
    noticeStatesGroundsReliedOnAtTaxationWithoutArgument := False
    intendsToChallengeFindingOfFact := False
    disputedFindingOfFactIdentified := False
    groundForChallengingFindingStatedWithoutArgument := False
    taxingMasterSuppliesCaseWithinTwentyDays := False
    statedCaseSuppliedToEachParty := False
    taxingMasterMadeFindingOfFact := False
    anyFindingOfFactSetOutInStatedCase := False
    aggregateAmountSoughtToBeReversedAtLeastR100 := False
    taxingMasterConsentsToSmallerAmount := False
    partiesElectToMakeWrittenSubmissionsOnStatedCase := False
    writtenSubmissionsAddressObjectedOrMeroMotuItems := False
    partiesSubmissionsWithinFifteenDaysOfCaseReceipt := False
    submissionsIncludeNewGroundsNotRaisedAtTaxation := False
    newGroundsRelateToObjectedOrMeroMotuItems := False
    taxingMasterReceivesWrittenSubmissions := False
    taxingMasterReportWithinTwentyDaysOfReceipt := False
    taxingMasterReportSuppliedToEachParty := False
    partiesElectToMakeFurtherWrittenSubmissionsOnReport := False
    furtherSubmissionsWithinTenDaysOfReportReceipt := False
    taxingMasterLaysCaseAndSubmissionsBeforeJudgeForthwith := False
    judgeMayDecideOnMeritsOfCaseAndSubmissions := False
    judgeMayRequireFurtherInformationFromTaxingMaster := False
    judgeMayHearPartiesOrLegalRepresentativesInChambers := False
    judgeMayReferCaseForDecisionToCourt := False
    judgeRequestsFurtherInformation := False
    furtherInformationSuppliedToJudge := False
    furtherInformationSuppliedToParties := False
    partiesElectToMakeSubmissionsOnFurtherInformation := False
    partiesSubmissionsOnFurtherInformationWithinTenDaysOfReceipt := False
    taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith := False
    judgeOrCourtMayMakeCostsOrderAsDeemsFit := False
    judgeOrCourtMayFixReviewCostsAsSum := False }

example : Rule48ReviewNoticeCompliant
    ({ rule48TaxationDefault with
       dissatisfiedWithTaxingMasterRuling := True
       itemObjectedToOrDisallowedMeroMotu := True
       noticeWithinFifteenDaysAfterAllocatur := True
       reviewNoticeDeliveredToTaxingMaster := True
       noticeIdentifiesEachItemOrPart := True
       noticeAllegesObjectionOrMeroMotuDisallowance := True
       noticeStatesGroundsReliedOnAtTaxationWithoutArgument := True } : Rule48TaxationReview) := by
  simp [Rule48ReviewNoticeCompliant, rule48TaxationDefault]

example : ¬ Rule48ReviewNoticeCompliant
    ({ rule48TaxationDefault with
       dissatisfiedWithTaxingMasterRuling := True
       itemObjectedToOrDisallowedMeroMotu := True
       noticeWithinFifteenDaysAfterAllocatur := True
       reviewNoticeDeliveredToTaxingMaster := True
       noticeIdentifiesEachItemOrPart := True
       noticeAllegesObjectionOrMeroMotuDisallowance := True
       noticeStatesGroundsReliedOnAtTaxationWithoutArgument := False } : Rule48TaxationReview) := by
  simp [Rule48ReviewNoticeCompliant, rule48TaxationDefault]

example : Rule48TaxingMasterCaseCompliant
    ({ rule48TaxationDefault with
       taxingMasterSuppliesCaseWithinTwentyDays := True
       statedCaseSuppliedToEachParty := True
       aggregateAmountSoughtToBeReversedAtLeastR100 := True } : Rule48TaxationReview) := by
  simp [Rule48TaxingMasterCaseCompliant, rule48TaxationDefault]

example : ¬ Rule48TaxingMasterCaseCompliant
    ({ rule48TaxationDefault with
       taxingMasterSuppliesCaseWithinTwentyDays := True
       statedCaseSuppliedToEachParty := True
       aggregateAmountSoughtToBeReversedAtLeastR100 := False
       taxingMasterConsentsToSmallerAmount := False } : Rule48TaxationReview) := by
  simp [Rule48TaxingMasterCaseCompliant, rule48TaxationDefault]

example : Rule48SubmissionsSequenceCompliant rule48TaxationDefault := by
  simp [Rule48SubmissionsSequenceCompliant, rule48TaxationDefault]

example : Rule48SubmissionsSequenceCompliant
    ({ rule48TaxationDefault with
       partiesElectToMakeWrittenSubmissionsOnStatedCase := True
       writtenSubmissionsAddressObjectedOrMeroMotuItems := True
       partiesSubmissionsWithinFifteenDaysOfCaseReceipt := True
       submissionsIncludeNewGroundsNotRaisedAtTaxation := True
       newGroundsRelateToObjectedOrMeroMotuItems := True
       taxingMasterReceivesWrittenSubmissions := True
       taxingMasterReportWithinTwentyDaysOfReceipt := True
       taxingMasterReportSuppliedToEachParty := True
       partiesElectToMakeFurtherWrittenSubmissionsOnReport := True
       furtherSubmissionsWithinTenDaysOfReportReceipt := True
       taxingMasterLaysCaseAndSubmissionsBeforeJudgeForthwith := True } : Rule48TaxationReview) := by
  simp [Rule48SubmissionsSequenceCompliant, rule48TaxationDefault]

example : ¬ Rule48SubmissionsSequenceCompliant
    ({ rule48TaxationDefault with
       partiesElectToMakeWrittenSubmissionsOnStatedCase := True
       writtenSubmissionsAddressObjectedOrMeroMotuItems := True
       partiesSubmissionsWithinFifteenDaysOfCaseReceipt := True
       submissionsIncludeNewGroundsNotRaisedAtTaxation := True
       newGroundsRelateToObjectedOrMeroMotuItems := False
       taxingMasterReceivesWrittenSubmissions := True
       taxingMasterReportWithinTwentyDaysOfReceipt := True
       taxingMasterReportSuppliedToEachParty := True } : Rule48TaxationReview) := by
  simp [Rule48SubmissionsSequenceCompliant, rule48TaxationDefault]

example : Rule48FurtherInformationCompliant
    ({ rule48TaxationDefault with
       judgeRequestsFurtherInformation := True
       judgeMayRequireFurtherInformationFromTaxingMaster := True
       furtherInformationSuppliedToJudge := True
       furtherInformationSuppliedToParties := True
       partiesElectToMakeSubmissionsOnFurtherInformation := True
       partiesSubmissionsOnFurtherInformationWithinTenDaysOfReceipt := True
       taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith := True } : Rule48TaxationReview) := by
  simp [Rule48FurtherInformationCompliant, rule48TaxationDefault]

example : ¬ Rule48FurtherInformationCompliant
    ({ rule48TaxationDefault with
       judgeRequestsFurtherInformation := True
       judgeMayRequireFurtherInformationFromTaxingMaster := True
       furtherInformationSuppliedToJudge := True
       furtherInformationSuppliedToParties := False
       partiesElectToMakeSubmissionsOnFurtherInformation := False
       partiesSubmissionsOnFurtherInformationWithinTenDaysOfReceipt := False
       taxingMasterLaysFurtherInformationAndAnySubmissionsBeforeJudgeForthwith := True } : Rule48TaxationReview) := by
  simp [Rule48FurtherInformationCompliant, rule48TaxationDefault]

example : Rule48JudicialPowersAvailable
    ({ rule48TaxationDefault with
       judgeMayDecideOnMeritsOfCaseAndSubmissions := True
       judgeMayRequireFurtherInformationFromTaxingMaster := True
       judgeMayHearPartiesOrLegalRepresentativesInChambers := True
       judgeMayReferCaseForDecisionToCourt := True } : Rule48TaxationReview) := by
  simp [Rule48JudicialPowersAvailable, rule48TaxationDefault]

example : Rule48CostsDiscretionAvailable
    ({ rule48TaxationDefault with
       judgeOrCourtMayMakeCostsOrderAsDeemsFit := True
       judgeOrCourtMayFixReviewCostsAsSum := True } : Rule48TaxationReview) := by
  simp [Rule48CostsDiscretionAvailable, rule48TaxationDefault]

end SouthAfricanUniformRules


/-! ## Rule 49(6)(a) — respondent's cross-appeal set-down fallback -/

namespace SouthAfricanUniformRules

structure Rule49RespondentCrossAppealSetDown2026 where
  respondentAppliesToSetDownCrossAppeal : Prop
  respondentHasNotedCrossAppeal : Prop
  appellantFailedToApplyWithinSixtyDays : Prop
  respondentAppliesWithinTenDaysAfterExpiry : Prop

def ValidRule49RespondentCrossAppealSetDown2026
    (s : Rule49RespondentCrossAppealSetDown2026) : Prop :=
  s.respondentAppliesToSetDownCrossAppeal →
    (s.respondentHasNotedCrossAppeal ∧
      s.appellantFailedToApplyWithinSixtyDays ∧
      s.respondentAppliesWithinTenDaysAfterExpiry)

example : ValidRule49RespondentCrossAppealSetDown2026
    ({ respondentAppliesToSetDownCrossAppeal := True
       respondentHasNotedCrossAppeal := True
       appellantFailedToApplyWithinSixtyDays := True
       respondentAppliesWithinTenDaysAfterExpiry := True } : Rule49RespondentCrossAppealSetDown2026) := by
  simp [ValidRule49RespondentCrossAppealSetDown2026]

example : ¬ ValidRule49RespondentCrossAppealSetDown2026
    ({ respondentAppliesToSetDownCrossAppeal := True
       respondentHasNotedCrossAppeal := False
       appellantFailedToApplyWithinSixtyDays := True
       respondentAppliesWithinTenDaysAfterExpiry := True } : Rule49RespondentCrossAppealSetDown2026) := by
  simp [ValidRule49RespondentCrossAppealSetDown2026]

example : ¬ ValidRule49RespondentCrossAppealSetDown2026
    ({ respondentAppliesToSetDownCrossAppeal := True
       respondentHasNotedCrossAppeal := True
       appellantFailedToApplyWithinSixtyDays := True
       respondentAppliesWithinTenDaysAfterExpiry := False } : Rule49RespondentCrossAppealSetDown2026) := by
  simp [ValidRule49RespondentCrossAppealSetDown2026]

end SouthAfricanUniformRules


/-! ## Rule 49A(1)(b) — section 315(3) record and appellant fee alternative -/

namespace SouthAfricanUniformRules

structure Rule49AAppellantRecordCopyChoice where
  appealUnderSection3153ToFullCourt : Prop
  appellantRequestsRecordCopies : Prop
  prescribedFeePaid : Prop
  registrarConsidersAppellantTooPoor : Prop
  registrarDecidesToFurnishCopiesWithoutFee : Prop
  registrarDecisionOnPovertyIsFinal : Prop
  appellantReceivesRequestedNumberOfCopies : Prop

def Rule49AAppellantRecordCopyChoiceCompliant
    (c : Rule49AAppellantRecordCopyChoice) : Prop :=
  (c.appellantRequestsRecordCopies ∧ c.appealUnderSection3153ToFullCourt) →
    (c.appellantReceivesRequestedNumberOfCopies ∧
      (c.prescribedFeePaid ∨
        (c.registrarConsidersAppellantTooPoor ∧
          c.registrarDecidesToFurnishCopiesWithoutFee ∧
          c.registrarDecisionOnPovertyIsFinal)))

example : Rule49AAppellantRecordCopyChoiceCompliant
    ({ appealUnderSection3153ToFullCourt := False
       appellantRequestsRecordCopies := True
       prescribedFeePaid := False
       registrarConsidersAppellantTooPoor := False
       registrarDecidesToFurnishCopiesWithoutFee := False
       registrarDecisionOnPovertyIsFinal := False
       appellantReceivesRequestedNumberOfCopies := False } : Rule49AAppellantRecordCopyChoice) := by
  simp [Rule49AAppellantRecordCopyChoiceCompliant]

example : Rule49AAppellantRecordCopyChoiceCompliant
    ({ appealUnderSection3153ToFullCourt := True
       appellantRequestsRecordCopies := True
       prescribedFeePaid := True
       registrarConsidersAppellantTooPoor := False
       registrarDecidesToFurnishCopiesWithoutFee := False
       registrarDecisionOnPovertyIsFinal := False
       appellantReceivesRequestedNumberOfCopies := True } : Rule49AAppellantRecordCopyChoice) := by
  simp [Rule49AAppellantRecordCopyChoiceCompliant]

example : Rule49AAppellantRecordCopyChoiceCompliant
    ({ appealUnderSection3153ToFullCourt := True
       appellantRequestsRecordCopies := True
       prescribedFeePaid := False
       registrarConsidersAppellantTooPoor := True
       registrarDecidesToFurnishCopiesWithoutFee := True
       registrarDecisionOnPovertyIsFinal := True
       appellantReceivesRequestedNumberOfCopies := True } : Rule49AAppellantRecordCopyChoice) := by
  simp [Rule49AAppellantRecordCopyChoiceCompliant]

example : ¬ Rule49AAppellantRecordCopyChoiceCompliant
    ({ appealUnderSection3153ToFullCourt := True
       appellantRequestsRecordCopies := True
       prescribedFeePaid := False
       registrarConsidersAppellantTooPoor := False
       registrarDecidesToFurnishCopiesWithoutFee := False
       registrarDecisionOnPovertyIsFinal := False
       appellantReceivesRequestedNumberOfCopies := True } : Rule49AAppellantRecordCopyChoice) := by
  simp [Rule49AAppellantRecordCopyChoiceCompliant]

example : ¬ Rule49AAppellantRecordCopyChoiceCompliant
    ({ appealUnderSection3153ToFullCourt := True
       appellantRequestsRecordCopies := True
       prescribedFeePaid := False
       registrarConsidersAppellantTooPoor := True
       registrarDecidesToFurnishCopiesWithoutFee := True
       registrarDecisionOnPovertyIsFinal := False
       appellantReceivesRequestedNumberOfCopies := True } : Rule49AAppellantRecordCopyChoice) := by
  simp [Rule49AAppellantRecordCopyChoiceCompliant]


/-! ## Rule 49A(2) — separate appellant/DPP written-argument duties -/

def rule49AWrittenArgumentFixture : Rule49ACriminalAppealCurrent2026 :=
  { leaveGrantedUnderSections316To319 := True
    appealUnderSection3153ToFullCourt := False
    daysFromLeaveToNotice := 10
    legalRepresentativeExists := True
    appellantRepresentedByAttorney := True
    representativeElectronicallyNotifiesRegistrar := True
    representativeElectronicallyNotifiesDpp := True
    representativePhysicalAndEmailAddressProvided := True
    unrepresentedAppellantNotifiesRegistrar := False
    unrepresentedAppellantNotifiesDpp := False
    unrepresentedResidentialAndPostalAddressProvided := False
    unrepresentedEmailProvidedIfAvailable := False
    registrarPreparesElectronicRecordCopy := False
    stateReceivesElectronicRecordCopy := False
    appellantPaysPrescribedFee := False
    registrarConsidersAppellantTooPoor := False
    registrarDecidesToFurnishWithoutFee := False
    registrarPovertyDecisionIsFinal := False
    appellantReceivesElectronicRecordCopy := False
    appellantWrittenArgumentWithinRegistrarTime := True
    dppWrittenArgumentWithinRegistrarTime := True
    appellantArgumentReferencesRecordAndAuthorities := True
    dppArgumentReferencesRecordAndAuthorities := True
    appellantListOfAuthoritiesIncluded := True
    dppListOfAuthoritiesIncluded := True
    eJusticeOperationalForArgument := True
    argumentsFiledThroughEJustice := True
    fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := False
    appellantLegalRepresentativeEnsuresRecordAndExhibits := True
    dppEnsuresRecordAndExhibitsIfAppellantUnrepresented := False
    registrarAssignsHearingDate := True
    writtenNoticeToDppAndAppellantOrRepresentative := True }

example : Rule49ACurrentWrittenArgumentCompliant rule49AWrittenArgumentFixture := by
  simp [Rule49ACurrentWrittenArgumentCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentWrittenArgumentCompliant
    { rule49AWrittenArgumentFixture with dppWrittenArgumentWithinRegistrarTime := False } := by
  simp [Rule49ACurrentWrittenArgumentCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentWrittenArgumentCompliant
    { rule49AWrittenArgumentFixture with dppArgumentReferencesRecordAndAuthorities := False } := by
  simp [Rule49ACurrentWrittenArgumentCompliant, rule49AWrittenArgumentFixture]

example : Rule49ACurrentWrittenArgumentCompliant
    { rule49AWrittenArgumentFixture with
      eJusticeOperationalForArgument := False
      argumentsFiledThroughEJustice := False
      fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := True } := by
  simp [Rule49ACurrentWrittenArgumentCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentWrittenArgumentCompliant
    { rule49AWrittenArgumentFixture with
      eJusticeOperationalForArgument := False
      argumentsFiledThroughEJustice := False
      fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := False } := by
  simp [Rule49ACurrentWrittenArgumentCompliant, rule49AWrittenArgumentFixture]


/-! ## Rule 49A(1)(b) — payment or final registrar poverty decision -/

example : Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := True
      stateReceivesElectronicRecordCopy := True
      appellantPaysPrescribedFee := True
      registrarConsidersAppellantTooPoor := False
      registrarDecidesToFurnishWithoutFee := False
      registrarPovertyDecisionIsFinal := False
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := True
      stateReceivesElectronicRecordCopy := True
      appellantPaysPrescribedFee := False
      registrarConsidersAppellantTooPoor := True
      registrarDecidesToFurnishWithoutFee := True
      registrarPovertyDecisionIsFinal := True
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := True
      stateReceivesElectronicRecordCopy := True
      appellantPaysPrescribedFee := False
      registrarConsidersAppellantTooPoor := True
      registrarDecidesToFurnishWithoutFee := True
      registrarPovertyDecisionIsFinal := False
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := True
      stateReceivesElectronicRecordCopy := True
      appellantPaysPrescribedFee := False
      registrarConsidersAppellantTooPoor := False
      registrarDecidesToFurnishWithoutFee := False
      registrarPovertyDecisionIsFinal := False
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]


/-! ## Rule 49A(4) — attorney-specific record responsibility -/

example : Rule49ACurrentRecordResponsibility rule49AWrittenArgumentFixture := by
  simp [Rule49ACurrentRecordResponsibility, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordResponsibility
    { rule49AWrittenArgumentFixture with
      appellantLegalRepresentativeEnsuresRecordAndExhibits := False } := by
  simp [Rule49ACurrentRecordResponsibility, rule49AWrittenArgumentFixture]

example : Rule49ACurrentRecordResponsibility
    { rule49AWrittenArgumentFixture with
      appellantRepresentedByAttorney := False
      appellantLegalRepresentativeEnsuresRecordAndExhibits := False
      dppEnsuresRecordAndExhibitsIfAppellantUnrepresented := True } := by
  simp [Rule49ACurrentRecordResponsibility, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordResponsibility
    { rule49AWrittenArgumentFixture with
      appellantRepresentedByAttorney := False
      appellantLegalRepresentativeEnsuresRecordAndExhibits := True
      dppEnsuresRecordAndExhibitsIfAppellantUnrepresented := False } := by
  simp [Rule49ACurrentRecordResponsibility, rule49AWrittenArgumentFixture]


/-! ## Rule 49A(1)(a) — notice recipient, address and ten-day boundaries -/

example : Rule49ACurrentAddressNoticeCompliant rule49AWrittenArgumentFixture := by
  simp [Rule49ACurrentAddressNoticeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentAddressNoticeCompliant
    { rule49AWrittenArgumentFixture with
      representativeElectronicallyNotifiesDpp := False } := by
  simp [Rule49ACurrentAddressNoticeCompliant, rule49AWrittenArgumentFixture]

example : Rule49ACurrentAddressNoticeCompliant
    { rule49AWrittenArgumentFixture with
      legalRepresentativeExists := False
      unrepresentedAppellantNotifiesRegistrar := True
      unrepresentedResidentialAndPostalAddressProvided := True
      unrepresentedEmailProvidedIfAvailable := True } := by
  simp [Rule49ACurrentAddressNoticeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentAddressNoticeCompliant
    { rule49AWrittenArgumentFixture with
      legalRepresentativeExists := False
      unrepresentedAppellantNotifiesDpp := True
      unrepresentedResidentialAndPostalAddressProvided := False
      unrepresentedEmailProvidedIfAvailable := True } := by
  simp [Rule49ACurrentAddressNoticeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentAddressNoticeCompliant
    { rule49AWrittenArgumentFixture with daysFromLeaveToNotice := 11 } := by
  simp [Rule49ACurrentAddressNoticeCompliant, rule49AWrittenArgumentFixture]


/-! ## Rule 49A(1)(b), (3) — record applicability and registrar set-down -/

example : Rule49ACurrentRecordAndFeeCompliant rule49AWrittenArgumentFixture := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := False
      stateReceivesElectronicRecordCopy := True
      appellantPaysPrescribedFee := True
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentRecordAndFeeCompliant
    { rule49AWrittenArgumentFixture with
      appealUnderSection3153ToFullCourt := True
      registrarPreparesElectronicRecordCopy := True
      stateReceivesElectronicRecordCopy := False
      appellantPaysPrescribedFee := True
      appellantReceivesElectronicRecordCopy := True } := by
  simp [Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : Rule49ACurrentSetDownCompliant rule49AWrittenArgumentFixture := by
  simp [Rule49ACurrentSetDownCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentSetDownCompliant
    { rule49AWrittenArgumentFixture with registrarAssignsHearingDate := False } := by
  simp [Rule49ACurrentSetDownCompliant, rule49AWrittenArgumentFixture]

example : ¬ Rule49ACurrentSetDownCompliant
    { rule49AWrittenArgumentFixture with
      writtenNoticeToDppAndAppellantOrRepresentative := False } := by
  simp [Rule49ACurrentSetDownCompliant, rule49AWrittenArgumentFixture]


/-! Rule 49(6)(a): lapse is triggered exactly by absence of both timely routes. -/

example : (True ↔ (¬ False ∧ ¬ False)) := by
  simp

example : ¬ (True ↔ (¬ True ∧ ¬ False)) := by
  simp

example : ¬ (True ↔ (¬ False ∧ ¬ True)) := by
  simp

example : ¬ (False ↔ (¬ False ∧ ¬ False)) := by
  simp

example : (True → True ∧ True ∧ True ∧ True) := by
  simp



/-! ## Rule 50 — prosecution, cross-appeal lapse, hearing allocation and reciprocal set-down

These predicates supplement the Rule 50(4) current-version application model above.
They are limited to the supplied Rule 50 text and the already documented GN R.6975/2025
overlay. Every period expressed in days is counted in court days under the supplied
Rule 1 definition, unless the context indicates otherwise. The numeric fields below
represent elapsed court days; they do not perform date-calendar arithmetic. -/

structure Rule50AppealProsecutionAndCrossAppeal2026 where
  appealNoted : Prop
  daysFromNotingToProsecution : Nat
  appealProsecuted : Prop
  appealLapsed : Prop
  crossAppealNoted : Prop
  crossAppealProsecuted : Prop
  daysAfterAppealLapseToCrossAppealApplication : Nat
  crossAppealHearingDateApplicationMade : Prop
  crossAppealLapsed : Prop

def ValidRule50AppealProsecutionAndCrossAppeal2026
    (s : Rule50AppealProsecutionAndCrossAppeal2026) : Prop :=
  s.appealNoted →
    (s.appealProsecuted → s.daysFromNotingToProsecution ≤ 60) ∧
    ((s.daysFromNotingToProsecution > 60 ∧ ¬ s.appealProsecuted) →
      s.appealLapsed) ∧
    (s.appealLapsed →
      (s.daysFromNotingToProsecution > 60 ∧ ¬ s.appealProsecuted)) ∧
    ((s.appealProsecuted ∧ s.crossAppealNoted) →
      s.crossAppealProsecuted) ∧
    ((s.crossAppealNoted ∧ s.appealLapsed) →
      (s.crossAppealHearingDateApplicationMade ∨ s.crossAppealLapsed)) ∧
    (s.crossAppealHearingDateApplicationMade →
      (s.crossAppealNoted ∧ s.appealLapsed ∧
        s.daysAfterAppealLapseToCrossAppealApplication ≤ 20)) ∧
    (s.crossAppealLapsed →
      (s.crossAppealNoted ∧ s.appealLapsed ∧
        s.daysAfterAppealLapseToCrossAppealApplication > 20 ∧
        ¬ s.crossAppealHearingDateApplicationMade)) ∧
    ((s.crossAppealNoted ∧ s.appealLapsed ∧
        s.daysAfterAppealLapseToCrossAppealApplication > 20 ∧
        ¬ s.crossAppealHearingDateApplicationMade) →
      s.crossAppealLapsed)

theorem rule50_appeal_not_prosecuted_within_sixty_days_lapses
    (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hNoted : s.appealNoted)
    (hLate : s.daysFromNotingToProsecution > 60)
    (hNotProsecuted : ¬ s.appealProsecuted) :
    s.appealLapsed :=
  ((h hNoted).2.1) ⟨hLate, hNotProsecuted⟩

theorem rule50_prosecution_of_appeal_prosecutes_noted_cross_appeal
    (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hNoted : s.appealNoted)
    (hProsecuted : s.appealProsecuted)
    (hCrossNoted : s.crossAppealNoted) :
    s.crossAppealProsecuted :=
  ((h hNoted).2.2.2.1) ⟨hProsecuted, hCrossNoted⟩

theorem rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application
    (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hNoted : s.appealNoted)
    (hCrossNoted : s.crossAppealNoted)
    (hAppealLapsed : s.appealLapsed)
    (hLate : s.daysAfterAppealLapseToCrossAppealApplication > 20)
    (hNoApplication : ¬ s.crossAppealHearingDateApplicationMade) :
    s.crossAppealLapsed :=
  ((h hNoted).2.2.2.2.2.2.2) ⟨hCrossNoted, hAppealLapsed, hLate, hNoApplication⟩

theorem rule50_timely_cross_appeal_hearing_application_preserves_cross_appeal
    (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hNoted : s.appealNoted)
    (hApplication : s.crossAppealHearingDateApplicationMade) :
    s.daysAfterAppealLapseToCrossAppealApplication ≤ 20 :=
  ((h hNoted).2.2.2.2.2.1 hApplication).2.2

structure Rule50HearingAllocationAndReciprocalSetDown2026 where
  applicationReceived : Prop
  ruleSevenSubruleSevenAtoCComplied : Prop
  registrarAssignsHearingDate : Prop
  daysFromApplicationReceiptToHearing : Nat
  allPartiesConsentToEarlierDate : Prop
  earlierDateConsentInWriting : Prop
  writtenNoticeToPartiesAndOriginatingClerk : Prop
  daysWrittenNoticeBeforeHearing : Nat
  appealPending : Prop
  crossAppealPending : Prop
  appealSetDownNoticeGiven : Prop
  crossAppealSetDownNoticeGiven : Prop

def ValidRule50HearingAllocationAndReciprocalSetDown2026
    (s : Rule50HearingAllocationAndReciprocalSetDown2026) : Prop :=
  ((s.applicationReceived ∧ s.ruleSevenSubruleSevenAtoCComplied) →
    s.registrarAssignsHearingDate) ∧
  (s.registrarAssignsHearingDate →
    (s.applicationReceived ∧ s.ruleSevenSubruleSevenAtoCComplied ∧
      (s.daysFromApplicationReceiptToHearing ≥ 40 ∨
        (s.allPartiesConsentToEarlierDate ∧ s.earlierDateConsentInWriting)))) ∧
  (s.registrarAssignsHearingDate →
    (s.writtenNoticeToPartiesAndOriginatingClerk ∧
      s.daysWrittenNoticeBeforeHearing ≥ 20)) ∧
  ((s.appealSetDownNoticeGiven ∧ s.crossAppealPending) →
    s.crossAppealSetDownNoticeGiven) ∧
  ((s.crossAppealSetDownNoticeGiven ∧ s.appealPending) →
    s.appealSetDownNoticeGiven)

theorem rule50_registrar_must_wait_for_record_compliance_before_setdown
    (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (hAssigned : s.registrarAssignsHearingDate) :
    s.ruleSevenSubruleSevenAtoCComplied :=
  (h.2.1 hAssigned).2.1

theorem rule50_hearing_date_requires_forty_days_or_written_consent
    (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (hAssigned : s.registrarAssignsHearingDate) :
    s.daysFromApplicationReceiptToHearing ≥ 40 ∨
      (s.allPartiesConsentToEarlierDate ∧ s.earlierDateConsentInWriting) :=
  (h.2.1 hAssigned).2.2

theorem rule50_setdown_notice_requires_twenty_days_to_parties_and_clerk
    (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (hAssigned : s.registrarAssignsHearingDate) :
    s.writtenNoticeToPartiesAndOriginatingClerk ∧
      s.daysWrittenNoticeBeforeHearing ≥ 20 :=
  h.2.2.1 hAssigned

theorem rule50_appeal_setdown_notice_also_sets_down_pending_cross_appeal
    (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (hAppealNotice : s.appealSetDownNoticeGiven)
    (hCrossPending : s.crossAppealPending) :
    s.crossAppealSetDownNoticeGiven :=
  (h.2.2.2.1) ⟨hAppealNotice, hCrossPending⟩

theorem rule50_cross_appeal_setdown_notice_also_sets_down_pending_appeal
    (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (hCrossNotice : s.crossAppealSetDownNoticeGiven)
    (hAppealPending : s.appealPending) :
    s.appealSetDownNoticeGiven :=
  (h.2.2.2.2) ⟨hCrossNotice, hAppealPending⟩

example (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hn : s.appealNoted) (hl : s.daysFromNotingToProsecution > 60)
    (hp : ¬ s.appealProsecuted) :
    s.appealLapsed :=
  rule50_appeal_not_prosecuted_within_sixty_days_lapses s h hn hl hp

example (s : Rule50AppealProsecutionAndCrossAppeal2026)
    (h : ValidRule50AppealProsecutionAndCrossAppeal2026 s)
    (hn : s.appealNoted) (hc : s.crossAppealNoted)
    (hl : s.appealLapsed) (hd : s.daysAfterAppealLapseToCrossAppealApplication > 20)
    (ha : ¬ s.crossAppealHearingDateApplicationMade) :
    s.crossAppealLapsed :=
  rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application
    s h hn hc hl hd ha

example (s : Rule50HearingAllocationAndReciprocalSetDown2026)
    (h : ValidRule50HearingAllocationAndReciprocalSetDown2026 s)
    (ha : s.registrarAssignsHearingDate) :
    s.daysFromApplicationReceiptToHearing ≥ 40 ∨
      (s.allPartiesConsentToEarlierDate ∧ s.earlierDateConsentInWriting) :=
  rule50_hearing_date_requires_forty_days_or_written_consent s h ha




/-! Rule 50 boundary regressions: 60-day prosecution, 20-day cross-appeal
    preservation, 40-day hearing lead time, written consent and 20-day notice. -/

example : ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 60
      appealProsecuted := True
      appealLapsed := False
      crossAppealNoted := True
      crossAppealProsecuted := True
      daysAfterAppealLapseToCrossAppealApplication := 0
      crossAppealHearingDateApplicationMade := False
      crossAppealLapsed := False } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 61
      appealProsecuted := False
      appealLapsed := True
      crossAppealNoted := False
      crossAppealProsecuted := False
      daysAfterAppealLapseToCrossAppealApplication := 0
      crossAppealHearingDateApplicationMade := False
      crossAppealLapsed := False } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 61
      appealProsecuted := False
      appealLapsed := True
      crossAppealNoted := True
      crossAppealProsecuted := False
      daysAfterAppealLapseToCrossAppealApplication := 20
      crossAppealHearingDateApplicationMade := True
      crossAppealLapsed := False } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 61
      appealProsecuted := False
      appealLapsed := True
      crossAppealNoted := True
      crossAppealProsecuted := False
      daysAfterAppealLapseToCrossAppealApplication := 21
      crossAppealHearingDateApplicationMade := False
      crossAppealLapsed := True } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ¬ ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 61
      appealProsecuted := True
      appealLapsed := False
      crossAppealNoted := False
      crossAppealProsecuted := False
      daysAfterAppealLapseToCrossAppealApplication := 0
      crossAppealHearingDateApplicationMade := False
      crossAppealLapsed := False } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ¬ ValidRule50AppealProsecutionAndCrossAppeal2026
    { appealNoted := True
      daysFromNotingToProsecution := 61
      appealProsecuted := False
      appealLapsed := True
      crossAppealNoted := True
      crossAppealProsecuted := False
      daysAfterAppealLapseToCrossAppealApplication := 21
      crossAppealHearingDateApplicationMade := True
      crossAppealLapsed := False } := by
  simp [ValidRule50AppealProsecutionAndCrossAppeal2026]

example : ValidRule50HearingAllocationAndReciprocalSetDown2026
    { applicationReceived := True
      ruleSevenSubruleSevenAtoCComplied := True
      registrarAssignsHearingDate := True
      daysFromApplicationReceiptToHearing := 40
      allPartiesConsentToEarlierDate := False
      earlierDateConsentInWriting := False
      writtenNoticeToPartiesAndOriginatingClerk := True
      daysWrittenNoticeBeforeHearing := 20
      appealPending := True
      crossAppealPending := True
      appealSetDownNoticeGiven := True
      crossAppealSetDownNoticeGiven := True } := by
  simp [ValidRule50HearingAllocationAndReciprocalSetDown2026]

example : ValidRule50HearingAllocationAndReciprocalSetDown2026
    { applicationReceived := True
      ruleSevenSubruleSevenAtoCComplied := True
      registrarAssignsHearingDate := True
      daysFromApplicationReceiptToHearing := 39
      allPartiesConsentToEarlierDate := True
      earlierDateConsentInWriting := True
      writtenNoticeToPartiesAndOriginatingClerk := True
      daysWrittenNoticeBeforeHearing := 20
      appealPending := True
      crossAppealPending := False
      appealSetDownNoticeGiven := True
      crossAppealSetDownNoticeGiven := False } := by
  simp [ValidRule50HearingAllocationAndReciprocalSetDown2026]

example : ¬ ValidRule50HearingAllocationAndReciprocalSetDown2026
    { applicationReceived := True
      ruleSevenSubruleSevenAtoCComplied := True
      registrarAssignsHearingDate := True
      daysFromApplicationReceiptToHearing := 39
      allPartiesConsentToEarlierDate := False
      earlierDateConsentInWriting := False
      writtenNoticeToPartiesAndOriginatingClerk := True
      daysWrittenNoticeBeforeHearing := 20
      appealPending := False
      crossAppealPending := False
      appealSetDownNoticeGiven := False
      crossAppealSetDownNoticeGiven := False } := by
  simp [ValidRule50HearingAllocationAndReciprocalSetDown2026]

example : ¬ ValidRule50HearingAllocationAndReciprocalSetDown2026
    { applicationReceived := True
      ruleSevenSubruleSevenAtoCComplied := True
      registrarAssignsHearingDate := True
      daysFromApplicationReceiptToHearing := 40
      allPartiesConsentToEarlierDate := False
      earlierDateConsentInWriting := False
      writtenNoticeToPartiesAndOriginatingClerk := False
      daysWrittenNoticeBeforeHearing := 19
      appealPending := False
      crossAppealPending := False
      appealSetDownNoticeGiven := False
      crossAppealSetDownNoticeGiven := False } := by
  simp [ValidRule50HearingAllocationAndReciprocalSetDown2026]

example : ¬ ValidRule50HearingAllocationAndReciprocalSetDown2026
    { applicationReceived := True
      ruleSevenSubruleSevenAtoCComplied := False
      registrarAssignsHearingDate := True
      daysFromApplicationReceiptToHearing := 40
      allPartiesConsentToEarlierDate := False
      earlierDateConsentInWriting := False
      writtenNoticeToPartiesAndOriginatingClerk := True
      daysWrittenNoticeBeforeHearing := 20
      appealPending := False
      crossAppealPending := False
      appealSetDownNoticeGiven := False
      crossAppealSetDownNoticeGiven := False } := by
  simp [ValidRule50HearingAllocationAndReciprocalSetDown2026]


/-! ## Rule 50 — current record delivery and record-content safeguards

The current delivery branches follow the GN R.6975/2025 Rule 50(7)(a) overlay
already recorded in the repository source documentation. Unchanged record-content,
formatting, certification and omission provisions are grounded in the supplied
Rule 50 transcription. -/

structure Rule50CurrentRecordDelivery2026 where
  eJusticeOperational : Prop
  electronicRecordCopyFiledAndServed : Prop
  registrarCopiesFiled : Nat
  registrarRequestsAdditionalCopies : Prop
  numberOfJudges : Nat
  additionalCopiesFiled : Nat
  recordContainsCompletePleadingsEvidenceAndNecessaryDocuments : Prop
  indexIncluded : Prop
  recordCertifiedByAttorneyPartyOrPreparer : Prop
  recordClearlyTypedOnA4StandardPaperAndDoubleSpaced : Prop
  consecutivePageNumbering : Prop
  everyTenthLineNumbered : Prop

def ValidRule50CurrentRecordDelivery2026
    (r : Rule50CurrentRecordDelivery2026) : Prop :=
  (r.eJusticeOperational → r.electronicRecordCopyFiledAndServed) ∧
  (¬ r.eJusticeOperational → r.registrarCopiesFiled ≥ 2) ∧
  ((¬ r.eJusticeOperational ∧ r.registrarRequestsAdditionalCopies ∧
      r.numberOfJudges > 2) →
    r.additionalCopiesFiled ≥ r.numberOfJudges - 2) ∧
  r.recordContainsCompletePleadingsEvidenceAndNecessaryDocuments ∧
  r.indexIncluded ∧
  r.recordCertifiedByAttorneyPartyOrPreparer ∧
  r.recordClearlyTypedOnA4StandardPaperAndDoubleSpaced ∧
  r.consecutivePageNumbering ∧
  r.everyTenthLineNumbered

theorem rule50_ejustice_record_must_be_filed_and_served_electronically
    (r : Rule50CurrentRecordDelivery2026)
    (h : ValidRule50CurrentRecordDelivery2026 r)
    (he : r.eJusticeOperational) :
    r.electronicRecordCopyFiledAndServed :=
  h.1 he

theorem rule50_offline_record_requires_two_registrar_copies
    (r : Rule50CurrentRecordDelivery2026)
    (h : ValidRule50CurrentRecordDelivery2026 r)
    (ho : ¬ r.eJusticeOperational) :
    r.registrarCopiesFiled ≥ 2 :=
  h.2.1 ho

theorem rule50_additional_offline_copies_require_registrar_request_and_judge_count
    (r : Rule50CurrentRecordDelivery2026)
    (h : ValidRule50CurrentRecordDelivery2026 r)
    (hOffline : ¬ r.eJusticeOperational)
    (hRequested : r.registrarRequestsAdditionalCopies)
    (hMoreThanTwo : r.numberOfJudges > 2) :
    r.additionalCopiesFiled ≥ r.numberOfJudges - 2 :=
  h.2.2.1 ⟨hOffline, hRequested, hMoreThanTwo⟩

structure Rule50RecordOmissionAndSpecialCase2026 where
  formalDocumentOmitted : Prop
  formalDocumentAffectsAppealMerits : Prop
  listOfOmittedFormalDocumentsIncluded : Prop
  otherRecordPortionOmitted : Prop
  omittedPortionHasNoBearingOnAppealPoint : Prop
  writtenConsentOfParties : Prop
  consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord : Prop
  courtRequestsEntireOriginalRecord : Prop
  entireOriginalRecordMadeAvailable : Prop
  appealDecidedExclusivelyOnPointOfLaw : Prop
  partiesAgreeToSpecialCase : Prop
  specialCaseSubmitted : Prop
  onlyNecessaryRecordPortionsSubmitted : Prop
  formalDocumentPresent : Prop

def ValidRule50RecordOmissionAndSpecialCase2026
    (r : Rule50RecordOmissionAndSpecialCase2026) : Prop :=
  (r.formalDocumentOmitted →
    (¬ r.formalDocumentAffectsAppealMerits ∧
      r.listOfOmittedFormalDocumentsIncluded)) ∧
  (r.otherRecordPortionOmitted →
    (r.omittedPortionHasNoBearingOnAppealPoint ∧
      r.writtenConsentOfParties ∧
      r.consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord)) ∧
  (r.courtRequestsEntireOriginalRecord →
    r.entireOriginalRecordMadeAvailable) ∧
  (r.specialCaseSubmitted →
    (r.appealDecidedExclusivelyOnPointOfLaw ∧
      r.partiesAgreeToSpecialCase ∧
      r.onlyNecessaryRecordPortionsSubmitted)) ∧
  ((r.formalDocumentPresent ∧ ¬ r.formalDocumentAffectsAppealMerits) →
    r.formalDocumentOmitted)

theorem rule50_merits_affecting_formal_documents_cannot_be_omitted
    (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hMerits : r.formalDocumentAffectsAppealMerits) :
    ¬ r.formalDocumentOmitted := by
  intro hOmitted
  exact h.1 hOmitted |>.1 hMerits

theorem rule50_other_record_omissions_require_no_merits_bearing_and_filed_written_consent
    (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hOmitted : r.otherRecordPortionOmitted) :
    r.omittedPortionHasNoBearingOnAppealPoint ∧
      r.writtenConsentOfParties ∧
      r.consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord :=
  h.2.1 hOmitted

theorem rule50_court_may_require_entire_original_record
    (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hRequest : r.courtRequestsEntireOriginalRecord) :
    r.entireOriginalRecordMadeAvailable :=
  h.2.2.1 hRequest

theorem rule50_special_case_requires_exclusive_point_of_law_and_party_agreement
    (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hSpecialCase : r.specialCaseSubmitted) :
    r.appealDecidedExclusivelyOnPointOfLaw ∧
      r.partiesAgreeToSpecialCase ∧
      r.onlyNecessaryRecordPortionsSubmitted :=
  h.2.2.2.1 hSpecialCase

example (r : Rule50CurrentRecordDelivery2026)
    (h : ValidRule50CurrentRecordDelivery2026 r)
    (he : r.eJusticeOperational) :
    r.electronicRecordCopyFiledAndServed :=
  rule50_ejustice_record_must_be_filed_and_served_electronically r h he

example (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hm : r.formalDocumentAffectsAppealMerits) :
    ¬ r.formalDocumentOmitted :=
  rule50_merits_affecting_formal_documents_cannot_be_omitted r h hm




/-! ## Rule 50 — heads of argument and urgent appeal directions

This extension uses the Rule 50(9) and (10) text in the supplied consolidation,
read with the GN R.6975/2025 conditional-copy treatment already recorded in
the repository's current-version source baseline. -/

structure Rule50HeadsOfArgument2026 where
  daysBeforeHearingForAppellant : Nat
  appellantStatementAndAuthoritiesDelivered : Prop
  appellantAdditionalRegistrarCopies : Nat
  daysBeforeHearingForRespondent : Nat
  respondentStatementAndAuthoritiesDelivered : Prop
  respondentAdditionalRegistrarCopies : Nat
  eJusticeOperational : Prop

def ValidRule50HeadsOfArgument2026 (h : Rule50HeadsOfArgument2026) : Prop :=
  (h.daysBeforeHearingForAppellant ≥ 15 ∧
    h.appellantStatementAndAuthoritiesDelivered) ∧
  (h.daysBeforeHearingForRespondent ≥ 10 ∧
    h.respondentStatementAndAuthoritiesDelivered) ∧
  (¬ h.eJusticeOperational →
    (h.appellantAdditionalRegistrarCopies ≥ 3 ∧
      h.respondentAdditionalRegistrarCopies ≥ 3))

theorem rule50_appellant_heads_and_authorities_due_fifteen_days_before_hearing
    (h : Rule50HeadsOfArgument2026)
    (hv : ValidRule50HeadsOfArgument2026 h) :
    h.daysBeforeHearingForAppellant ≥ 15 ∧
      h.appellantStatementAndAuthoritiesDelivered :=
  hv.1

theorem rule50_respondent_heads_and_authorities_due_ten_days_before_hearing
    (h : Rule50HeadsOfArgument2026)
    (hv : ValidRule50HeadsOfArgument2026 h) :
    h.daysBeforeHearingForRespondent ≥ 10 ∧
      h.respondentStatementAndAuthoritiesDelivered :=
  hv.2.1

theorem rule50_three_additional_heads_copies_required_when_ejustice_unavailable
    (h : Rule50HeadsOfArgument2026)
    (hv : ValidRule50HeadsOfArgument2026 h)
    (ho : ¬ h.eJusticeOperational) :
    h.appellantAdditionalRegistrarCopies ≥ 3 ∧
      h.respondentAdditionalRegistrarCopies ≥ 3 :=
  hv.2.2 ho

structure Rule50UrgentAppealDirection2026 where
  contemplatedAppeal : Prop
  judgePresidentDirectsUrgentTreatment : Prop
  partiesConsulted : Prop
  disposalTimeSpecified : Prop
  disposalMannerSpecified : Prop
  appealProsecutionTimeSpecified : Prop
  appealProsecutionMannerSpecified : Prop

def ValidRule50UrgentAppealDirection2026
    (u : Rule50UrgentAppealDirection2026) : Prop :=
  u.judgePresidentDirectsUrgentTreatment →
    (u.contemplatedAppeal ∧ u.partiesConsulted ∧
      u.disposalTimeSpecified ∧ u.disposalMannerSpecified ∧
      u.appealProsecutionTimeSpecified ∧
      u.appealProsecutionMannerSpecified)

theorem rule50_urgent_direction_requires_consultation_and_time_and_manner
    (u : Rule50UrgentAppealDirection2026)
    (h : ValidRule50UrgentAppealDirection2026 u)
    (hd : u.judgePresidentDirectsUrgentTreatment) :
    u.partiesConsulted ∧ u.disposalTimeSpecified ∧ u.disposalMannerSpecified ∧
      u.appealProsecutionTimeSpecified ∧ u.appealProsecutionMannerSpecified := by
  have hconditions := h hd
  exact ⟨hconditions.2.1, hconditions.2.2.1, hconditions.2.2.2.1,
    hconditions.2.2.2.2.1, hconditions.2.2.2.2.2⟩

example (h : Rule50HeadsOfArgument2026)
    (hv : ValidRule50HeadsOfArgument2026 h)
    (ho : ¬ h.eJusticeOperational) :
    h.appellantAdditionalRegistrarCopies ≥ 3 ∧
      h.respondentAdditionalRegistrarCopies ≥ 3 :=
  rule50_three_additional_heads_copies_required_when_ejustice_unavailable h hv ho

example (u : Rule50UrgentAppealDirection2026)
    (h : ValidRule50UrgentAppealDirection2026 u)
    (hd : u.judgePresidentDirectsUrgentTreatment) :
    u.partiesConsulted ∧ u.disposalTimeSpecified ∧ u.disposalMannerSpecified ∧
      u.appealProsecutionTimeSpecified ∧ u.appealProsecutionMannerSpecified :=
  rule50_urgent_direction_requires_consultation_and_time_and_manner u h hd




/-! Rule 50(7)–(8) regressions: e-Justice/offline copy counts, requested
    extra copies, completeness/certification/format and omission safeguards. -/

example : ValidRule50CurrentRecordDelivery2026
    { eJusticeOperational := True
      electronicRecordCopyFiledAndServed := True
      registrarCopiesFiled := 0
      registrarRequestsAdditionalCopies := False
      numberOfJudges := 3
      additionalCopiesFiled := 0
      recordContainsCompletePleadingsEvidenceAndNecessaryDocuments := True
      indexIncluded := True
      recordCertifiedByAttorneyPartyOrPreparer := True
      recordClearlyTypedOnA4StandardPaperAndDoubleSpaced := True
      consecutivePageNumbering := True
      everyTenthLineNumbered := True } := by
  simp [ValidRule50CurrentRecordDelivery2026]

example : ValidRule50CurrentRecordDelivery2026
    { eJusticeOperational := False
      electronicRecordCopyFiledAndServed := False
      registrarCopiesFiled := 2
      registrarRequestsAdditionalCopies := False
      numberOfJudges := 2
      additionalCopiesFiled := 0
      recordContainsCompletePleadingsEvidenceAndNecessaryDocuments := True
      indexIncluded := True
      recordCertifiedByAttorneyPartyOrPreparer := True
      recordClearlyTypedOnA4StandardPaperAndDoubleSpaced := True
      consecutivePageNumbering := True
      everyTenthLineNumbered := True } := by
  simp [ValidRule50CurrentRecordDelivery2026]

example : ValidRule50CurrentRecordDelivery2026
    { eJusticeOperational := False
      electronicRecordCopyFiledAndServed := False
      registrarCopiesFiled := 2
      registrarRequestsAdditionalCopies := True
      numberOfJudges := 4
      additionalCopiesFiled := 2
      recordContainsCompletePleadingsEvidenceAndNecessaryDocuments := True
      indexIncluded := True
      recordCertifiedByAttorneyPartyOrPreparer := True
      recordClearlyTypedOnA4StandardPaperAndDoubleSpaced := True
      consecutivePageNumbering := True
      everyTenthLineNumbered := True } := by
  simp [ValidRule50CurrentRecordDelivery2026]

example : ¬ ValidRule50CurrentRecordDelivery2026
    { eJusticeOperational := False
      electronicRecordCopyFiledAndServed := False
      registrarCopiesFiled := 1
      registrarRequestsAdditionalCopies := False
      numberOfJudges := 2
      additionalCopiesFiled := 0
      recordContainsCompletePleadingsEvidenceAndNecessaryDocuments := True
      indexIncluded := True
      recordCertifiedByAttorneyPartyOrPreparer := True
      recordClearlyTypedOnA4StandardPaperAndDoubleSpaced := True
      consecutivePageNumbering := True
      everyTenthLineNumbered := True } := by
  simp [ValidRule50CurrentRecordDelivery2026]

example : ¬ ValidRule50CurrentRecordDelivery2026
    { eJusticeOperational := False
      electronicRecordCopyFiledAndServed := False
      registrarCopiesFiled := 2
      registrarRequestsAdditionalCopies := True
      numberOfJudges := 4
      additionalCopiesFiled := 1
      recordContainsCompletePleadingsEvidenceAndNecessaryDocuments := True
      indexIncluded := True
      recordCertifiedByAttorneyPartyOrPreparer := True
      recordClearlyTypedOnA4StandardPaperAndDoubleSpaced := True
      consecutivePageNumbering := True
      everyTenthLineNumbered := True } := by
  simp [ValidRule50CurrentRecordDelivery2026]

example : ValidRule50RecordOmissionAndSpecialCase2026
    { formalDocumentOmitted := True
      formalDocumentPresent := True
      formalDocumentAffectsAppealMerits := False
      listOfOmittedFormalDocumentsIncluded := True
      otherRecordPortionOmitted := True
      omittedPortionHasNoBearingOnAppealPoint := True
      writtenConsentOfParties := True
      consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord := True
      courtRequestsEntireOriginalRecord := True
      entireOriginalRecordMadeAvailable := True
      appealDecidedExclusivelyOnPointOfLaw := True
      partiesAgreeToSpecialCase := True
      specialCaseSubmitted := True
      onlyNecessaryRecordPortionsSubmitted := True } := by
  simp [ValidRule50RecordOmissionAndSpecialCase2026]

example : ¬ ValidRule50RecordOmissionAndSpecialCase2026
    { formalDocumentOmitted := True
      formalDocumentPresent := True
      formalDocumentAffectsAppealMerits := True
      listOfOmittedFormalDocumentsIncluded := True
      otherRecordPortionOmitted := False
      omittedPortionHasNoBearingOnAppealPoint := False
      writtenConsentOfParties := False
      consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord := False
      courtRequestsEntireOriginalRecord := False
      entireOriginalRecordMadeAvailable := False
      appealDecidedExclusivelyOnPointOfLaw := False
      partiesAgreeToSpecialCase := False
      specialCaseSubmitted := False
      onlyNecessaryRecordPortionsSubmitted := False } := by
  simp [ValidRule50RecordOmissionAndSpecialCase2026]

example : ¬ ValidRule50RecordOmissionAndSpecialCase2026
    { formalDocumentOmitted := False
      formalDocumentPresent := False
      formalDocumentAffectsAppealMerits := False
      listOfOmittedFormalDocumentsIncluded := True
      otherRecordPortionOmitted := True
      omittedPortionHasNoBearingOnAppealPoint := True
      writtenConsentOfParties := False
      consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord := True
      courtRequestsEntireOriginalRecord := False
      entireOriginalRecordMadeAvailable := False
      appealDecidedExclusivelyOnPointOfLaw := False
      partiesAgreeToSpecialCase := False
      specialCaseSubmitted := False
      onlyNecessaryRecordPortionsSubmitted := False } := by
  simp [ValidRule50RecordOmissionAndSpecialCase2026]

example : ¬ ValidRule50RecordOmissionAndSpecialCase2026
    { formalDocumentOmitted := False
      formalDocumentPresent := False
      formalDocumentAffectsAppealMerits := False
      listOfOmittedFormalDocumentsIncluded := True
      otherRecordPortionOmitted := False
      omittedPortionHasNoBearingOnAppealPoint := False
      writtenConsentOfParties := False
      consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord := False
      courtRequestsEntireOriginalRecord := True
      entireOriginalRecordMadeAvailable := False
      appealDecidedExclusivelyOnPointOfLaw := False
      partiesAgreeToSpecialCase := False
      specialCaseSubmitted := False
      onlyNecessaryRecordPortionsSubmitted := False } := by
  simp [ValidRule50RecordOmissionAndSpecialCase2026]

example : ¬ ValidRule50RecordOmissionAndSpecialCase2026
    { formalDocumentOmitted := False
      formalDocumentPresent := False
      formalDocumentAffectsAppealMerits := False
      listOfOmittedFormalDocumentsIncluded := True
      otherRecordPortionOmitted := False
      omittedPortionHasNoBearingOnAppealPoint := False
      writtenConsentOfParties := False
      consentSignedByOrOnBehalfOfPartiesAndFiledWithIncompleteRecord := False
      courtRequestsEntireOriginalRecord := False
      entireOriginalRecordMadeAvailable := False
      appealDecidedExclusivelyOnPointOfLaw := False
      partiesAgreeToSpecialCase := False
      specialCaseSubmitted := True
      onlyNecessaryRecordPortionsSubmitted := True } := by
  simp [ValidRule50RecordOmissionAndSpecialCase2026]


theorem rule50_non_merits_formal_documents_must_be_omitted
    (r : Rule50RecordOmissionAndSpecialCase2026)
    (h : ValidRule50RecordOmissionAndSpecialCase2026 r)
    (hPresent : r.formalDocumentPresent)
    (hNoMerits : ¬ r.formalDocumentAffectsAppealMerits) :
    r.formalDocumentOmitted :=
  (h.2.2.2.2) ⟨hPresent, hNoMerits⟩




/-! Rule 50(9)–(10) boundary regressions: distinct argument deadlines,
    conditional additional copies and the full urgent-direction scope. -/

example : ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 15
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 0
      daysBeforeHearingForRespondent := 10
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 0
      eJusticeOperational := True } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 15
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 4
      daysBeforeHearingForRespondent := 10
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 5
      eJusticeOperational := True } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 15
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 3
      daysBeforeHearingForRespondent := 10
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 3
      eJusticeOperational := False } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ¬ ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 14
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 3
      daysBeforeHearingForRespondent := 10
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 3
      eJusticeOperational := False } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ¬ ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 15
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 3
      daysBeforeHearingForRespondent := 9
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 3
      eJusticeOperational := False } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ¬ ValidRule50HeadsOfArgument2026
    { daysBeforeHearingForAppellant := 15
      appellantStatementAndAuthoritiesDelivered := True
      appellantAdditionalRegistrarCopies := 2
      daysBeforeHearingForRespondent := 10
      respondentStatementAndAuthoritiesDelivered := True
      respondentAdditionalRegistrarCopies := 3
      eJusticeOperational := False } := by
  simp [ValidRule50HeadsOfArgument2026]

example : ValidRule50UrgentAppealDirection2026
    { contemplatedAppeal := True
      judgePresidentDirectsUrgentTreatment := True
      partiesConsulted := True
      disposalTimeSpecified := True
      disposalMannerSpecified := True
      appealProsecutionTimeSpecified := True
      appealProsecutionMannerSpecified := True } := by
  simp [ValidRule50UrgentAppealDirection2026]

example : ¬ ValidRule50UrgentAppealDirection2026
    { contemplatedAppeal := True
      judgePresidentDirectsUrgentTreatment := True
      partiesConsulted := True
      disposalTimeSpecified := True
      disposalMannerSpecified := True
      appealProsecutionTimeSpecified := True
      appealProsecutionMannerSpecified := False } := by
  simp [ValidRule50UrgentAppealDirection2026]


/-! ## Rule 49A(1)(c) — historical local-division routing is version-bounded

The supplied consolidation retains the former Witwatersrand Local Division routing
paragraph. The GN R.6975/2025 current-version summary in the repository records that
this former routing paragraph is not carried into the version effective 30 January
2026. The model preserves the historical branch without imposing it on the current
text. -/

inductive Rule49ARoutingVersion2026
  | historicalBefore30January2026
  | currentFrom30January2026
  deriving DecidableEq, Repr

structure Rule49ALocalDivisionRouting2026 where
  version : Rule49ARoutingVersion2026
  historicalRoutingOperative : Prop
  appealAgainstWitwatersrandLocalDivision : Prop
  judgePresidentDirectsFullCourt : Prop
  registrarNotifiesDppAndAppellant : Prop
  registrarNotifiesProvincialRegistrarDppAndAppellant : Prop

def ValidRule49ALocalDivisionRouting2026
    (r : Rule49ALocalDivisionRouting2026) : Prop :=
  match r.version with
  | .currentFrom30January2026 =>
      ¬ r.historicalRoutingOperative
  | .historicalBefore30January2026 =>
      r.historicalRoutingOperative →
        (r.appealAgainstWitwatersrandLocalDivision ∧
          (r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesDppAndAppellant) ∧
          (¬ r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesProvincialRegistrarDppAndAppellant))

theorem rule49a_current_2026_version_does_not_carry_historical_local_division_routing
    (r : Rule49ALocalDivisionRouting2026)
    (hVersion : r.version = .currentFrom30January2026)
    (h : ValidRule49ALocalDivisionRouting2026 r) :
    ¬ r.historicalRoutingOperative := by
  simpa [ValidRule49ALocalDivisionRouting2026, hVersion] using h

theorem rule49a_historical_full_court_direction_requires_dpp_and_appellant_notice
    (r : Rule49ALocalDivisionRouting2026)
    (hVersion : r.version = .historicalBefore30January2026)
    (hActive : r.historicalRoutingOperative)
    (hDirected : r.judgePresidentDirectsFullCourt)
    (h : ValidRule49ALocalDivisionRouting2026 r) :
    r.registrarNotifiesDppAndAppellant := by
  have hHistorical :
      r.historicalRoutingOperative →
        (r.appealAgainstWitwatersrandLocalDivision ∧
          (r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesDppAndAppellant) ∧
          (¬ r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesProvincialRegistrarDppAndAppellant)) := by
    simpa [ValidRule49ALocalDivisionRouting2026, hVersion] using h
  exact ((hHistorical hActive).2.1) hDirected

theorem rule49a_historical_no_full_court_direction_requires_provincial_registrar_notice
    (r : Rule49ALocalDivisionRouting2026)
    (hVersion : r.version = .historicalBefore30January2026)
    (hActive : r.historicalRoutingOperative)
    (hNotDirected : ¬ r.judgePresidentDirectsFullCourt)
    (h : ValidRule49ALocalDivisionRouting2026 r) :
    r.registrarNotifiesProvincialRegistrarDppAndAppellant := by
  have hHistorical :
      r.historicalRoutingOperative →
        (r.appealAgainstWitwatersrandLocalDivision ∧
          (r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesDppAndAppellant) ∧
          (¬ r.judgePresidentDirectsFullCourt →
            r.registrarNotifiesProvincialRegistrarDppAndAppellant)) := by
    simpa [ValidRule49ALocalDivisionRouting2026, hVersion] using h
  exact ((hHistorical hActive).2.2) hNotDirected

example : ValidRule49ALocalDivisionRouting2026
    { version := .currentFrom30January2026
      historicalRoutingOperative := False
      appealAgainstWitwatersrandLocalDivision := False
      judgePresidentDirectsFullCourt := False
      registrarNotifiesDppAndAppellant := False
      registrarNotifiesProvincialRegistrarDppAndAppellant := False } := by
  simp [ValidRule49ALocalDivisionRouting2026]

example : ¬ ValidRule49ALocalDivisionRouting2026
    { version := .currentFrom30January2026
      historicalRoutingOperative := True
      appealAgainstWitwatersrandLocalDivision := True
      judgePresidentDirectsFullCourt := True
      registrarNotifiesDppAndAppellant := True
      registrarNotifiesProvincialRegistrarDppAndAppellant := False } := by
  simp [ValidRule49ALocalDivisionRouting2026]

example : ValidRule49ALocalDivisionRouting2026
    { version := .historicalBefore30January2026
      historicalRoutingOperative := True
      appealAgainstWitwatersrandLocalDivision := True
      judgePresidentDirectsFullCourt := True
      registrarNotifiesDppAndAppellant := True
      registrarNotifiesProvincialRegistrarDppAndAppellant := False } := by
  simp [ValidRule49ALocalDivisionRouting2026]

example : ValidRule49ALocalDivisionRouting2026
    { version := .historicalBefore30January2026
      historicalRoutingOperative := True
      appealAgainstWitwatersrandLocalDivision := True
      judgePresidentDirectsFullCourt := False
      registrarNotifiesDppAndAppellant := False
      registrarNotifiesProvincialRegistrarDppAndAppellant := True } := by
  simp [ValidRule49ALocalDivisionRouting2026]

example : ¬ ValidRule49ALocalDivisionRouting2026
    { version := .historicalBefore30January2026
      historicalRoutingOperative := True
      appealAgainstWitwatersrandLocalDivision := False
      judgePresidentDirectsFullCourt := True
      registrarNotifiesDppAndAppellant := True
      registrarNotifiesProvincialRegistrarDppAndAppellant := False } := by
  simp [ValidRule49ALocalDivisionRouting2026]




/-! ## Rule 49A(1)(b) — preserve the express section 316(5)(b) dependency

The amended Rule 49A(1)(b) makes the registrar's section 315(3) full-court record
route subject to Criminal Procedure Act section 316(5)(b). That external statutory
content is not imported here: it remains an opaque, caller-supplied condition, and
is required only when the section 315(3) route is invoked. -/

structure Rule49ASection3165bRecordGate2026 where
  appeal : Rule49ACriminalAppealCurrent2026
  section316Subrule5bConditionSatisfied : Prop

def ValidRule49ASection3165bRecordGate2026
    (g : Rule49ASection3165bRecordGate2026) : Prop :=
  (g.appeal.appealUnderSection3153ToFullCourt →
    g.section316Subrule5bConditionSatisfied) ∧
  Rule49ACurrentRecordAndFeeCompliant g.appeal

theorem rule49a_section3165b_condition_required_for_full_court_record_route
    (g : Rule49ASection3165bRecordGate2026)
    (h : ValidRule49ASection3165bRecordGate2026 g)
    (hFullCourtRoute : g.appeal.appealUnderSection3153ToFullCourt) :
    g.section316Subrule5bConditionSatisfied :=
  h.1 hFullCourtRoute

example : ValidRule49ASection3165bRecordGate2026
    { appeal := { rule49AWrittenArgumentFixture with
        appealUnderSection3153ToFullCourt := True
        registrarPreparesElectronicRecordCopy := True
        stateReceivesElectronicRecordCopy := True
        appellantPaysPrescribedFee := True
        registrarConsidersAppellantTooPoor := False
        registrarDecidesToFurnishWithoutFee := False
        registrarPovertyDecisionIsFinal := False
        appellantReceivesElectronicRecordCopy := True }
      section316Subrule5bConditionSatisfied := True } := by
  simp [ValidRule49ASection3165bRecordGate2026,
    Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ¬ ValidRule49ASection3165bRecordGate2026
    { appeal := { rule49AWrittenArgumentFixture with
        appealUnderSection3153ToFullCourt := True
        registrarPreparesElectronicRecordCopy := True
        stateReceivesElectronicRecordCopy := True
        appellantPaysPrescribedFee := True
        registrarConsidersAppellantTooPoor := False
        registrarDecidesToFurnishWithoutFee := False
        registrarPovertyDecisionIsFinal := False
        appellantReceivesElectronicRecordCopy := True }
      section316Subrule5bConditionSatisfied := False } := by
  simp [ValidRule49ASection3165bRecordGate2026,
    Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]

example : ValidRule49ASection3165bRecordGate2026
    { appeal := { rule49AWrittenArgumentFixture with
        appealUnderSection3153ToFullCourt := False }
      section316Subrule5bConditionSatisfied := False } := by
  simp [ValidRule49ASection3165bRecordGate2026,
    Rule49ACurrentRecordAndFeeCompliant, rule49AWrittenArgumentFixture]




/-! Rule 51 current-version fixture and positive/negative branch regressions. -/

def rule51CurrentCompliantFixture : Rule51CriminalAppealCurrent2026 :=
  { convictedPersonAppealsConvictionSentenceOrOrder := True
    prosecutorAppealsDismissalOrOtherDecision := False
    directorOfPublicProsecutionsSetsDown := True
    registrarSetsDown := False
    noticeGivenToAppellantOrLegalRepresentative := True
    hearingDayAppointedByJudgePresident := True
    appellantRepresentedByLegalRepresentative := True
    appellantOrLegalRepresentativeEnsuresRecordBeforeCourt := True
    directorOfPublicProsecutionsEnsuresRecordBeforeCourt := False
    appellantWrittenArgumentWithinRegistrarTime := True
    dppWrittenArgumentWithinRegistrarTime := True
    appellantArgumentReferencesRecordAndAuthorities := True
    dppArgumentReferencesRecordAndAuthorities := True
    appellantListOfAuthoritiesIncluded := True
    dppListOfAuthoritiesIncluded := True
    eJusticeOperationalForArgument := True
    argumentsFiledThroughEJustice := True
    fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := False
    eJusticeOperationalAndAppellantHasAccess := True
    noticeServedThroughEJustice := True
    appellantOrRepresentativeProvidedEmail := False
    noticeServedByEmail := False
    noticeServedBySheriffOrStateAuthorisedPerson := False
    addressForServiceProvided := False
    addressAppearsOnNoticeOfAppeal := False
    addressLaterFurnishedToRegistrarInWriting := False
    noOtherMeansAvailable := False
    registeredPostUsed := False
    section309CNoticeRequired := True
    daysNoticeBeforeSection309CHearing := 10
    shorterNoticePeriodAgreedByAppellantOrRepresentative := False
    shorterNoticePeriodAgreedByDppOrDesignatedPerson := False
    section309CNoticeSubstantiallyForm25 := True
    noticeDeliveredToAppellantOrRepresentative := True
    noticeDeliveredToDppOrDesignatedPerson := True
    eJusticeOperationalForNotice := True
    noticeSentThroughEJustice := True
    noticeSentToEmailAddress := False
    noticeHandDeliveredToBothRecipients := False
    proofOfReceiptIndicatedOnRegistrarCopy := False
    appellantIncarcerated := False
    noticeDeliveredToCorrectionalCentreHead := False
    correctionalCentreHeadHandsHardCopyToAppellant := False }

example : Rule51CurrentSetDownCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentSetDownCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentSetDownCompliant
    { rule51CurrentCompliantFixture with
      hearingDayAppointedByJudgePresident := False } := by
  simp [Rule51CurrentSetDownCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentRecordResponsibilityCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentRecordResponsibilityCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentRecordResponsibilityCompliant
    { rule51CurrentCompliantFixture with
      appellantOrLegalRepresentativeEnsuresRecordBeforeCourt := False } := by
  simp [Rule51CurrentRecordResponsibilityCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentRecordResponsibilityCompliant
    { rule51CurrentCompliantFixture with
      appellantRepresentedByLegalRepresentative := False
      appellantOrLegalRepresentativeEnsuresRecordBeforeCourt := False
      directorOfPublicProsecutionsEnsuresRecordBeforeCourt := True } := by
  simp [Rule51CurrentRecordResponsibilityCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentWrittenArgumentCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentWrittenArgumentCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentWrittenArgumentCompliant
    { rule51CurrentCompliantFixture with
      dppWrittenArgumentWithinRegistrarTime := False } := by
  simp [Rule51CurrentWrittenArgumentCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentWrittenArgumentCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalForArgument := False
      argumentsFiledThroughEJustice := False
      fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := True } := by
  simp [Rule51CurrentWrittenArgumentCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentWrittenArgumentCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalForArgument := False
      argumentsFiledThroughEJustice := False
      fourCopiesFiledSimultaneouslyIfEJusticeNotOperational := False } := by
  simp [Rule51CurrentWrittenArgumentCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentNoticeServiceCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentNoticeServiceCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentNoticeServiceCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalAndAppellantHasAccess := False
      noticeServedThroughEJustice := False
      noOtherMeansAvailable := True
      registeredPostUsed := True
      addressAppearsOnNoticeOfAppeal := True } := by
  simp [Rule51CurrentNoticeServiceCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentNoticeServiceCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalAndAppellantHasAccess := False
      noticeServedThroughEJustice := False
      noOtherMeansAvailable := False
      registeredPostUsed := True
      addressAppearsOnNoticeOfAppeal := True } := by
  simp [Rule51CurrentNoticeServiceCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentNoticeServiceCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalAndAppellantHasAccess := False
      noticeServedThroughEJustice := False
      noOtherMeansAvailable := True
      registeredPostUsed := True
      addressAppearsOnNoticeOfAppeal := False
      addressLaterFurnishedToRegistrarInWriting := False } := by
  simp [Rule51CurrentNoticeServiceCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentSection309CNoticeCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      daysNoticeBeforeSection309CHearing := 9
      shorterNoticePeriodAgreedByAppellantOrRepresentative := True
      shorterNoticePeriodAgreedByDppOrDesignatedPerson := True } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      daysNoticeBeforeSection309CHearing := 9
      shorterNoticePeriodAgreedByAppellantOrRepresentative := True
      shorterNoticePeriodAgreedByDppOrDesignatedPerson := False } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      noticeDeliveredToDppOrDesignatedPerson := False } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      appellantIncarcerated := True
      noticeDeliveredToCorrectionalCentreHead := True
      correctionalCentreHeadHandsHardCopyToAppellant := True } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      appellantIncarcerated := True
      noticeDeliveredToCorrectionalCentreHead := True
      correctionalCentreHeadHandsHardCopyToAppellant := False } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]



example : Rule51CurrentIntegratedCompliant rule51CurrentCompliantFixture := by
  simp [Rule51CurrentIntegratedCompliant, Rule51CurrentSetDownCompliant,
    Rule51CurrentRecordResponsibilityCompliant, Rule51CurrentWrittenArgumentCompliant,
    Rule51CurrentNoticeServiceCompliant, Rule51CurrentSection309CNoticeCompliant,
    rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentIntegratedCompliant
    { rule51CurrentCompliantFixture with
      noticeDeliveredToDppOrDesignatedPerson := False } := by
  simp [Rule51CurrentIntegratedCompliant, Rule51CurrentSetDownCompliant,
    Rule51CurrentRecordResponsibilityCompliant, Rule51CurrentWrittenArgumentCompliant,
    Rule51CurrentNoticeServiceCompliant, Rule51CurrentSection309CNoticeCompliant,
    rule51CurrentCompliantFixture]


theorem rule51_current_section309c_notice_requires_ten_days_or_both_agreements
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSection309CNoticeCompliant a)
    (hrequired : a.section309CNoticeRequired) :
    a.daysNoticeBeforeSection309CHearing ≥ 10 ∨
      (a.shorterNoticePeriodAgreedByAppellantOrRepresentative ∧
        a.shorterNoticePeriodAgreedByDppOrDesignatedPerson) := by
  rcases h hrequired with ⟨htiming, _, _, _, _, _, _, _, _⟩
  exact htiming

theorem rule51_current_section309c_hand_delivery_requires_registrar_receipt_proof
    (a : Rule51CriminalAppealCurrent2026)
    (h : Rule51CurrentSection309CNoticeCompliant a)
    (hrequired : a.section309CNoticeRequired)
    (hHandDelivered : a.noticeHandDeliveredToBothRecipients) :
    a.proofOfReceiptIndicatedOnRegistrarCopy := by
  rcases h hrequired with ⟨_, _, _, hHandProof, _, _, _, _, _⟩
  exact (hHandProof hHandDelivered)

example : Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalForNotice := False
      noticeSentThroughEJustice := False
      noticeSentToEmailAddress := False
      appellantOrRepresentativeProvidedEmail := False
      noticeHandDeliveredToBothRecipients := True
      proofOfReceiptIndicatedOnRegistrarCopy := True } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : ¬ Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      eJusticeOperationalForNotice := False
      noticeSentThroughEJustice := False
      noticeSentToEmailAddress := False
      appellantOrRepresentativeProvidedEmail := False
      noticeHandDeliveredToBothRecipients := True
      proofOfReceiptIndicatedOnRegistrarCopy := False } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]

example : Rule51CurrentSection309CNoticeCompliant
    { rule51CurrentCompliantFixture with
      daysNoticeBeforeSection309CHearing := 9
      shorterNoticePeriodAgreedByAppellantOrRepresentative := True
      shorterNoticePeriodAgreedByDppOrDesignatedPerson := True } := by
  simp [Rule51CurrentSection309CNoticeCompliant, rule51CurrentCompliantFixture]




/-! ## Rule 52(1)(c) — abbreviated section 319 record and Supreme Court call-up

The amended section 319 route permits an abbreviated record only by agreement of
the appellant and the State, and the Supreme Court of Appeal may nevertheless
require the whole record. This supplement makes the whole-record consequence
explicit without changing the existing six-copy sections 316/318 route. -/

structure Rule52Section319AbbreviationAndWholeRecord2026 where
  appellantAndStateAgreeToAbbreviatedRecord : Prop
  abbreviatedRecordContainsOnlyAgreedSufficientParts : Prop
  abbreviatedRecordCopyCertified : Prop
  supremeCourtHasPowerToRequireWholeRecord : Prop
  supremeCourtCallsForWholeRecord : Prop
  wholeRecordTransmitted : Prop

def ValidRule52Section319AbbreviationAndWholeRecord2026
    (r : Rule52Section319AbbreviationAndWholeRecord2026) : Prop :=
  r.supremeCourtHasPowerToRequireWholeRecord ∧
  (r.appellantAndStateAgreeToAbbreviatedRecord →
    (r.abbreviatedRecordContainsOnlyAgreedSufficientParts ∧
      r.abbreviatedRecordCopyCertified)) ∧
  (¬ r.appellantAndStateAgreeToAbbreviatedRecord →
    r.wholeRecordTransmitted) ∧
  (r.supremeCourtCallsForWholeRecord →
    r.wholeRecordTransmitted)

theorem rule52_section319_without_agreed_abbreviation_transmits_whole_record
    (r : Rule52Section319AbbreviationAndWholeRecord2026)
    (h : ValidRule52Section319AbbreviationAndWholeRecord2026 r)
    (hNoAgreement : ¬ r.appellantAndStateAgreeToAbbreviatedRecord) :
    r.wholeRecordTransmitted :=
  h.2.2.1 hNoAgreement

theorem rule52_supreme_court_call_for_whole_section319_record_must_be_satisfied
    (r : Rule52Section319AbbreviationAndWholeRecord2026)
    (h : ValidRule52Section319AbbreviationAndWholeRecord2026 r)
    (hCalls : r.supremeCourtCallsForWholeRecord) :
    r.wholeRecordTransmitted :=
  h.2.2.2 hCalls

example : ValidRule52Section319AbbreviationAndWholeRecord2026
    { appellantAndStateAgreeToAbbreviatedRecord := True
      abbreviatedRecordContainsOnlyAgreedSufficientParts := True
      abbreviatedRecordCopyCertified := True
      supremeCourtHasPowerToRequireWholeRecord := True
      supremeCourtCallsForWholeRecord := False
      wholeRecordTransmitted := False } := by
  simp [ValidRule52Section319AbbreviationAndWholeRecord2026]

example : ValidRule52Section319AbbreviationAndWholeRecord2026
    { appellantAndStateAgreeToAbbreviatedRecord := False
      abbreviatedRecordContainsOnlyAgreedSufficientParts := False
      abbreviatedRecordCopyCertified := False
      supremeCourtHasPowerToRequireWholeRecord := True
      supremeCourtCallsForWholeRecord := False
      wholeRecordTransmitted := True } := by
  simp [ValidRule52Section319AbbreviationAndWholeRecord2026]

example : ¬ ValidRule52Section319AbbreviationAndWholeRecord2026
    { appellantAndStateAgreeToAbbreviatedRecord := False
      abbreviatedRecordContainsOnlyAgreedSufficientParts := False
      abbreviatedRecordCopyCertified := False
      supremeCourtHasPowerToRequireWholeRecord := True
      supremeCourtCallsForWholeRecord := False
      wholeRecordTransmitted := False } := by
  simp [ValidRule52Section319AbbreviationAndWholeRecord2026]

example : ValidRule52Section319AbbreviationAndWholeRecord2026
    { appellantAndStateAgreeToAbbreviatedRecord := True
      abbreviatedRecordContainsOnlyAgreedSufficientParts := True
      abbreviatedRecordCopyCertified := True
      supremeCourtHasPowerToRequireWholeRecord := True
      supremeCourtCallsForWholeRecord := True
      wholeRecordTransmitted := True } := by
  simp [ValidRule52Section319AbbreviationAndWholeRecord2026]

example : ¬ ValidRule52Section319AbbreviationAndWholeRecord2026
    { appellantAndStateAgreeToAbbreviatedRecord := True
      abbreviatedRecordContainsOnlyAgreedSufficientParts := True
      abbreviatedRecordCopyCertified := True
      supremeCourtHasPowerToRequireWholeRecord := True
      supremeCourtCallsForWholeRecord := True
      wholeRecordTransmitted := False } := by
  simp [ValidRule52Section319AbbreviationAndWholeRecord2026]




/-! Rule 52 fee and abbreviated-record branch regressions. -/

example : Rule52CurrentAppellantCopyFeeCompliant
    ({ appealGrantedUnderSection316 := False
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := True
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := False
       oneOfSixCopiesCertifiedForSections316Or318 := False
       stateReceivesCopiesAsNecessaryForSections316Or318 := False
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := True
       oneCopyToStateForSection319 := True
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := False
       abbreviatedRecordContainsOnlyAgreedSufficientParts := False
       abbreviatedRecordCopyCertified := False
       supremeCourtMayRequireWholeRecord := False
       appellantRequestsRecordCopy := True
       appellantPaysPrescribedCopyFee := False
       questionArisesAsToInabilityToPay := True
       registrarDeterminesAppellantUnableToPay := True
       registrarDecisionOnInabilityIsFinal := True
       appellantReceivesCopiesWithoutFee := True
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := True
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentAppellantCopyFeeCompliant]

example : ¬ Rule52CurrentAppellantCopyFeeCompliant
    ({ appealGrantedUnderSection316 := False
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := True
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := False
       oneOfSixCopiesCertifiedForSections316Or318 := False
       stateReceivesCopiesAsNecessaryForSections316Or318 := False
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := True
       oneCopyToStateForSection319 := True
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := False
       abbreviatedRecordContainsOnlyAgreedSufficientParts := False
       abbreviatedRecordCopyCertified := False
       supremeCourtMayRequireWholeRecord := False
       appellantRequestsRecordCopy := True
       appellantPaysPrescribedCopyFee := False
       questionArisesAsToInabilityToPay := True
       registrarDeterminesAppellantUnableToPay := True
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := True
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := True
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentAppellantCopyFeeCompliant]

example : Rule52CurrentRecordTransmissionCompliant
    ({ appealGrantedUnderSection316 := True
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := False
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := True
       oneOfSixCopiesCertifiedForSections316Or318 := True
       stateReceivesCopiesAsNecessaryForSections316Or318 := True
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := False
       oneCopyToStateForSection319 := False
       appellantAndStateAgreeToAbbreviatedRecord := True
       abbreviatedRecordUsed := True
       abbreviatedRecordContainsOnlyAgreedSufficientParts := True
       abbreviatedRecordCopyCertified := True
       supremeCourtMayRequireWholeRecord := True
       appellantRequestsRecordCopy := False
       appellantPaysPrescribedCopyFee := False
       questionArisesAsToInabilityToPay := False
       registrarDeterminesAppellantUnableToPay := False
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := False
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := False
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentRecordTransmissionCompliant]

example : ¬ Rule52CurrentRecordTransmissionCompliant
    ({ appealGrantedUnderSection316 := True
       appealNotedUnderSection318 := False
       reservedQuestionUnderSection319 := False
       sixCopiesToSupremeCourtOfAppealForSections316Or318 := True
       oneOfSixCopiesCertifiedForSections316Or318 := True
       stateReceivesCopiesAsNecessaryForSections316Or318 := True
       oneCertifiedCopyToSupremeCourtOfAppealForSection319 := False
       oneCopyToStateForSection319 := False
       appellantAndStateAgreeToAbbreviatedRecord := False
       abbreviatedRecordUsed := True
       abbreviatedRecordContainsOnlyAgreedSufficientParts := True
       abbreviatedRecordCopyCertified := True
       supremeCourtMayRequireWholeRecord := True
       appellantRequestsRecordCopy := False
       appellantPaysPrescribedCopyFee := False
       questionArisesAsToInabilityToPay := False
       registrarDeterminesAppellantUnableToPay := False
       registrarDecisionOnInabilityIsFinal := False
       appellantReceivesCopiesWithoutFee := False
       appellantReceivesOrdinaryRecordCopiesForSections316Or318 := False
       appellantReceivesElectronicRecordCopyForSection319 := False
       appellantIncarcerated := False
       hardCopyServedOnCorrectionalCentreHead := False
       correctionalCentreHeadHandsRecordToAppellant := False
       trialCourtWasCircuitLocalDivision := False
       recordsHeldByDivisionRegistrar := False
       circuitRecordRegistrarIsCustodianDivisionRegistrar := False } : Rule52SupremeCourtAppealCurrent2026) := by
  simp [Rule52CurrentRecordTransmissionCompliant]


/-! ## Rule 54(10) application and discretionary order boundary regressions -/

namespace SouthAfricanUniformRules

example : ValidRule54ChangeOfTrialPlace2026
    rule54ChangeOfTrialPlaceDeclinedFixture := by
  simp [ValidRule54ChangeOfTrialPlace2026,
    rule54ChangeOfTrialPlaceDeclinedFixture]

example : ValidRule54ChangeOfTrialPlace2026
    ({ applicationToChangePlaceOfTrial := True
       madeOnNotice := True
       madeByDPPOrAccused := True
       courtMayMakeAppropriateOrder := True
       courtActuallyMakesOrder := True } : Rule54ChangeOfTrialPlace2026) := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ¬ ValidRule54ChangeOfTrialPlace2026
    ({ applicationToChangePlaceOfTrial := False
       madeOnNotice := False
       madeByDPPOrAccused := False
       courtMayMakeAppropriateOrder := True
       courtActuallyMakesOrder := True } : Rule54ChangeOfTrialPlace2026) := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ¬ ValidRule54ChangeOfTrialPlace2026
    ({ applicationToChangePlaceOfTrial := True
       madeOnNotice := False
       madeByDPPOrAccused := True
       courtMayMakeAppropriateOrder := True
       courtActuallyMakesOrder := False } : Rule54ChangeOfTrialPlace2026) := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ¬ ValidRule54ChangeOfTrialPlace2026
    ({ applicationToChangePlaceOfTrial := True
       madeOnNotice := True
       madeByDPPOrAccused := False
       courtMayMakeAppropriateOrder := True
       courtActuallyMakesOrder := False } : Rule54ChangeOfTrialPlace2026) := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ¬ ValidRule54ChangeOfTrialPlace2026
    ({ applicationToChangePlaceOfTrial := True
       madeOnNotice := True
       madeByDPPOrAccused := True
       courtMayMakeAppropriateOrder := False
       courtActuallyMakesOrder := True } : Rule54ChangeOfTrialPlace2026) := by
  simp [ValidRule54ChangeOfTrialPlace2026]

end SouthAfricanUniformRules


/-! ## Rule 54(5) Circuit Court exception to registrar-office issue route — GN R.7531/2026 -/

namespace SouthAfricanUniformRules

def rule54CircuitCourtSubpoenaFixture : Rule54CriminalSubpoena2026 :=
  { issuer := .directorOfPublicProsecutions
    courtIsCircuitCourt := True
    issuedFromRegistrarOffice := False
    directedToSheriff := True
    deliveredToSheriffForService := True
    sufficientCopiesForPersonsServed := True
    privateProsecution := False
    privateProsecutionCostsPaid := False
    substantiallyCorrespondsWithForm16B := True
    serviceMethod := .personal
    substituteRecipientApparentlyAtLeast16 := False
    substituteRecipientApparentlyResidesOrWorksThere := False
    premisesKeptClosedToPreventService := False
    serviceBetweenSevenAndNineteenWherePossible := True
    witnessRequestsOriginal := False
    originalExhibitedToWitness := False
    returnOfServiceSpecifiesMethod := True
    agreedCopyTransmission := none
    witnessAgreedToCopyTransmission := False
    agreedCopyTransmissionProofAttached := False
    returnAndOriginalFiledInDocketOrWithRegistrar := True
    requiredServiceCircumstancesRecorded := True
    uniqueCourtReferenceAndCaseNumber := True
    appearanceDateTimeCourtAddressAndCourtroom := True
    section158InformationIncluded := True
    DPPNameAndContactIncluded := True
    nonComplianceConsequencesIncluded := True
    courtAuthorisedAudiovisualTestimony := False
    audiovisualLinkSentWhenAuthorised := False
    audiovisualCoordinatorContactIncluded := False
    proofOfLinkAndAnyResponseSubmitted := False }

example : ValidRule54CriminalSubpoena2026 rule54CircuitCourtSubpoenaFixture := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54CircuitCourtSubpoenaFixture]

example : ¬ ValidRule54CriminalSubpoena2026
    { rule54CircuitCourtSubpoenaFixture with courtIsCircuitCourt := False } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54CircuitCourtSubpoenaFixture]

end SouthAfricanUniformRules



/-! Rule 56: police service is an optional route, not a mandatory mode; the
    Rule 39 evidentiary provisions apply to criminal proceedings. -/

example : Rule56PoliceServicePermitted
    { processOrDocumentUnderRule54Or55 := False
      policeOfficerServiceSelected := False
      servedBySection329PoliceOfficer := False
      criminalProceeding := False
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56PoliceServicePermitted]

example : Rule56PoliceServicePermitted
    { processOrDocumentUnderRule54Or55 := True
      policeOfficerServiceSelected := True
      servedBySection329PoliceOfficer := True
      criminalProceeding := False
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56PoliceServicePermitted]

example : ¬ Rule56PoliceServicePermitted
    { processOrDocumentUnderRule54Or55 := False
      policeOfficerServiceSelected := True
      servedBySection329PoliceOfficer := True
      criminalProceeding := False
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56PoliceServicePermitted]

example : ¬ Rule56PoliceServicePermitted
    { processOrDocumentUnderRule54Or55 := True
      policeOfficerServiceSelected := True
      servedBySection329PoliceOfficer := False
      criminalProceeding := False
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56PoliceServicePermitted]

example : Rule56Rule39EvidenceProvisionsApply
    { processOrDocumentUnderRule54Or55 := False
      policeOfficerServiceSelected := False
      servedBySection329PoliceOfficer := False
      criminalProceeding := False
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56Rule39EvidenceProvisionsApply]

example : Rule56Rule39EvidenceProvisionsApply
    { processOrDocumentUnderRule54Or55 := False
      policeOfficerServiceSelected := False
      servedBySection329PoliceOfficer := False
      criminalProceeding := True
      appliesRule39Subrules16To19And21 := True } := by
  simp [Rule56Rule39EvidenceProvisionsApply]

example : ¬ Rule56Rule39EvidenceProvisionsApply
    { processOrDocumentUnderRule54Or55 := False
      policeOfficerServiceSelected := False
      servedBySection329PoliceOfficer := False
      criminalProceeding := True
      appliesRule39Subrules16To19And21 := False } := by
  simp [Rule56Rule39EvidenceProvisionsApply]


/-! Rule 57(14)–(17): numeric notice, Master reporting and the complete
    menu of discretionary release-hearing powers. -/

example : Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 15
      masterReportsWithoutDelayOnReleaseApplication := True
      masterCommentsOnReleaseApplicationForCourt := True } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

example : ¬ Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 14
      masterReportsWithoutDelayOnReleaseApplication := True
      masterCommentsOnReleaseApplicationForCourt := True } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

example : ¬ Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 15
      masterReportsWithoutDelayOnReleaseApplication := False
      masterCommentsOnReleaseApplicationForCourt := True } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

example : ¬ Rule57ReleaseApplicationCompliant
    { rule57CuratorshipFixture with
      daysNoticeToCuratorAndMasterBeforeReleaseApplication := 15
      masterReportsWithoutDelayOnReleaseApplication := True
      masterCommentsOnReleaseApplicationForCourt := False } := by
  simp [Rule57ReleaseApplicationCompliant, rule57CuratorshipFixture]

example : Rule57ReleaseCourtPowersAvailable
    { rule57CuratorshipFixture with
      courtMayDeclareApplicantNoLongerOfUnsoundMindAndCapable := True
      courtMayOrderReleaseFromCuratorship := True
      courtMayDismissReleaseApplication := True
      courtMayAppointCuratorAdLitemForFurtherInquiry := True
      courtMayCallForFurtherEvidence := True
      courtMayPostponeToPermitFurtherEvidence := True
      courtMayPostponeIndefinitely := True
      courtMayMakeCostsOrOtherOrder := True } := by
  simp [Rule57ReleaseCourtPowersAvailable, rule57CuratorshipFixture]

example : ¬ Rule57ReleaseCourtPowersAvailable
    { rule57CuratorshipFixture with
      courtMayDeclareApplicantNoLongerOfUnsoundMindAndCapable := True
      courtMayOrderReleaseFromCuratorship := True
      courtMayDismissReleaseApplication := True
      courtMayAppointCuratorAdLitemForFurtherInquiry := True
      courtMayCallForFurtherEvidence := True
      courtMayPostponeToPermitFurtherEvidence := True
      courtMayPostponeIndefinitely := True
      courtMayMakeCostsOrOtherOrder := False } := by
  simp [Rule57ReleaseCourtPowersAvailable, rule57CuratorshipFixture]


/-! Rule 57(13): curator bonis applications for mental or physical disability
    carry subrules (1)–(11) mutatis mutandis, subject to court direction. -/

example : Rule57CuratorBonisExtensionCompliant
    { rule57CuratorshipFixture with
      curatorBonisApplicationDueToMentalOrPhysicalDisability := True
      subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection := True } := by
  simp [Rule57CuratorBonisExtensionCompliant]

example : ¬ Rule57CuratorBonisExtensionCompliant
    { rule57CuratorshipFixture with
      curatorBonisApplicationDueToMentalOrPhysicalDisability := True
      subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection := False } := by
  simp [Rule57CuratorBonisExtensionCompliant]

example : Rule57CuratorBonisExtensionCompliant
    { rule57CuratorshipFixture with
      curatorBonisApplicationDueToMentalOrPhysicalDisability := False
      subrulesOneToElevenAppliedMutatisMutandisSubjectToCourtDirection := False } := by
  simp [Rule57CuratorBonisExtensionCompliant]


end SouthAfricanUniformRules
