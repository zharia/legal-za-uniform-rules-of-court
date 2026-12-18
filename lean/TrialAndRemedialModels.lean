import CivilActionSequenceModels

/-!
# Trial, settlement, evidence and remedial models

Source: selected operative provisions of Rules 33, 34, 34A, 37B, 38A and
42–44 in the supplied consolidation updated to 4 July 2025. These are partial
models, not exhaustive implementations of the named Rules.
-/

namespace SouthAfricanUniformRules

/-! ## Rule 33 — special cases and separation of issues -/

structure SpecialCaseStatement where
  proceedingsInstituted : Prop
  partiesAgreeInWriting : Prop
  factsAgreedAndRecorded : Prop
  questionsOfLawAndContentionsStated : Prop
  paragraphsNumbered : Prop
  necessaryDocumentsAnnexed : Prop

def ValidSpecialCase (s : SpecialCaseStatement) : Prop :=
  s.proceedingsInstituted ∧ s.partiesAgreeInWriting ∧
  s.factsAgreedAndRecorded ∧ s.questionsOfLawAndContentionsStated ∧
  s.paragraphsNumbered ∧ s.necessaryDocumentsAnnexed

structure SeparateIssueOrder where
  issueCanConvenientlyBeDecidedSeparately : Prop
  courtOrdersSeparateDetermination : Prop
  furtherProceedingsStayed : Prop

/-- Rule 33(4) confers a power to order separate determination; it does not
    make a stay an automatic consequence in every case. -/
def Rule33SeparateIssuePower (s : SeparateIssueOrder) : Prop :=
  s.issueCanConvenientlyBeDecidedSeparately →
    s.courtOrdersSeparateDetermination

/-! ## Rule 34 — offers and tenders -/

structure SettlementOffer where
  written : Prop
  signedByDefendantOrAuthorisedAttorney : Prop
  noticeToAllParties : Prop
  statesCostTreatment : Prop
  statesWhetherClaimAndCostsIncluded : Prop
  acceptedWithinFifteenDays : Prop
  writtenConsentOrCourtOrderForLateAcceptance : Prop

def ValidSettlementOffer (o : SettlementOffer) : Prop :=
  o.written ∧ o.signedByDefendantOrAuthorisedAttorney ∧
  o.noticeToAllParties ∧ o.statesCostTreatment ∧
  o.statesWhetherClaimAndCostsIncluded

def ValidOfferAcceptance (o : SettlementOffer) : Prop :=
  o.acceptedWithinFifteenDays ∨ o.writtenConsentOrCourtOrderForLateAcceptance

structure AcceptedOfferDefault where
  paymentOrPerformanceNotMadeWithinTenDays : Prop
  fiveDaysWrittenNoticeGiven : Prop

def MayApplyForJudgmentOnAcceptedOffer (o : AcceptedOfferDefault) : Prop :=
  o.paymentOrPerformanceNotMadeWithinTenDays ∧
  o.fiveDaysWrittenNoticeGiven

def WithoutPrejudiceOfferProtectedBeforeJudgment
    (offerWithoutPrejudice disclosedBeforeJudgment : Bool) : Prop :=
  offerWithoutPrejudice = true → disclosedBeforeJudgment = false

/-! ## Rule 34A — interim payments -/

structure InterimPaymentApplication where
  personalInjuryOrDeathDamagesAction : Prop
  noticeToDefendPeriodExpired : Prop
  applicationSupportedByAffidavit : Prop
  documentaryProofAttached : Prop
  defendantAdmittedLiabilityInWriting : Prop
  plaintiffHasJudgmentForDamagesToBeDetermined : Prop
  defendantInsuredOrHasMeans : Prop
  amountIsReasonableProportionOfLikelyRecovery : Prop
  courtConsidersAmountJust : Prop

def InterimPaymentThreshold (a : InterimPaymentApplication) : Prop :=
  a.personalInjuryOrDeathDamagesAction ∧
  a.noticeToDefendPeriodExpired ∧
  a.applicationSupportedByAffidavit ∧ a.documentaryProofAttached ∧
  (a.defendantAdmittedLiabilityInWriting ∨
    a.plaintiffHasJudgmentForDamagesToBeDetermined) ∧
  a.defendantInsuredOrHasMeans ∧
  a.amountIsReasonableProportionOfLikelyRecovery ∧ a.courtConsidersAmountJust

/-- The court retains a discretion even when the threshold facts are present. -/
def InterimPaymentMayBeOrdered (a : InterimPaymentApplication)
    (courtOrdersPayment : Prop) : Prop :=
  InterimPaymentThreshold a → courtOrdersPayment

/-! ## Rule 37B — administrative archiving -/

structure AdministrativeArchiving where
  monthsSinceSummonsIssue : Nat
  writtenTrialSetDownApplicationMade : Prop
  readyForJudicialCaseManagement : Prop
  writtenNoticeToParties : Prop
  noticeDays : Nat

def Rule37BArchivingTrigger (a : AdministrativeArchiving) : Prop :=
  a.monthsSinceSummonsIssue ≥ 24 ∧
  (¬ a.writtenTrialSetDownApplicationMade ∨
    ¬ a.readyForJudicialCaseManagement)

def RegistrarMayArchive (a : AdministrativeArchiving) : Prop :=
  Rule37BArchivingTrigger a ∧ a.writtenNoticeToParties ∧ a.noticeDays ≥ 30

structure ArchivingExtension where
  applicationToJudgeInChambers : Prop
  extensionGranted : Prop
  timetableIncluded : Prop
  trialSetDownApplicationDateIncluded : Prop

def ValidArchivingExtension (e : ArchivingExtension) : Prop :=
  e.applicationToJudgeInChambers ∧ e.extensionGranted →
    e.timetableIncluded ∧ e.trialSetDownApplicationDateIncluded

/-! ## Rule 38A — referral to referee -/

structure RefereeReferral where
  civilProceedings : Prop
  partiesConsent : Prop
  consentWrittenAndSigned : Prop
  refereeIdentityAndExpertiseRecorded : Prop
  remunerationRecorded : Prop
  issuesIdentified : Prop
  materialIdentified : Prop
  powersSpecified : Prop
  courtConfirmsPowers : Prop
  refereeAvailabilityAndExpertiseConfirmed : Prop

def ValidRefereeReferral (r : RefereeReferral) : Prop :=
  r.civilProceedings ∧ r.partiesConsent ∧ r.consentWrittenAndSigned ∧
  r.refereeIdentityAndExpertiseRecorded ∧ r.remunerationRecorded ∧
  r.issuesIdentified ∧ r.materialIdentified ∧ r.powersSpecified ∧
  r.courtConfirmsPowers ∧ r.refereeAvailabilityAndExpertiseConfirmed

/-! ## Rule 42 — variation and rescission -/

inductive Rule42Ground
  | erroneousOrderInAbsenceOfAffectedParty
  | ambiguityOrPatentErrorOrOmission
  | commonMistake
  deriving DecidableEq, Repr

structure Rule42Application where
  ground : Rule42Ground
  noticeToAffectedParties : Prop
  courtSatisfiedAffectedPartiesNotified : Prop

def ValidRule42Application (a : Rule42Application) : Prop :=
  a.noticeToAffectedParties ∧ a.courtSatisfiedAffectedPartiesNotified

/-! ## Rule 43 — interim matrimonial relief -/

structure Rule43Application where
  swornStatementDelivered : Prop
  reliefAndGroundsStated : Prop
  prescribedNoticeServed : Prop
  daysForRespondentReply : Nat
  swornReplyDelivered : Prop
  replySigned : Prop

def Rule43RespondentBarred (a : Rule43Application) : Prop :=
  a.daysForRespondentReply > 10 ∧ ¬ a.swornReplyDelivered

def ValidRule43Papers (a : Rule43Application) : Prop :=
  a.swornStatementDelivered ∧ a.reliefAndGroundsStated ∧
  a.prescribedNoticeServed

/-! ## Rule 44 — divorce and nullity service -/

structure MatrimonialProcessService where
  divorceOrNullityProcess : Prop
  personalService : Prop
  courtAuthorisedAlternativeService : Prop

def ValidMatrimonialProcessService (s : MatrimonialProcessService) : Prop :=
  s.divorceOrNullityProcess →
    (s.personalService ∨ s.courtAuthorisedAlternativeService)

end SouthAfricanUniformRules
