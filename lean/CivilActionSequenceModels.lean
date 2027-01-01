import RuleSpecificModels

/-!
# Civil-action sequence models

Source: Rules 19–29 and selected Rules 31–32 of the supplied consolidation
(updated to 4 July 2025). Each predicate captures only the stated subrules;
it does not imply that unmodelled exceptions or remedies are absent.
-/

namespace SouthAfricanUniformRules

/-! ## Rule 19 — notice of intention to defend -/

structure NoticeToDefend where
  elapsedDaysAfterService : Nat
  excludedRecessDays : Nat
  stateOrOfficialCapacityDefendant : Bool
  courtAuthorisedShorterPeriod : Bool
  delivered : Prop
  beforeDefaultJudgment : Prop

/-- Rule 19(1) gives ten counted days; the specified recess interval is
    excluded from that count. Rule 19(2) raises the minimum to twenty days
    for the specified State defendants unless the court authorises less. -/
def ValidNoticeToDefend (n : NoticeToDefend) : Prop :=
  n.delivered ∧ n.beforeDefaultJudgment ∧
    (if n.stateOrOfficialCapacityDefendant then
      n.elapsedDaysAfterService ≥ 20 ∨ n.courtAuthorisedShorterPeriod
     else
      n.elapsedDaysAfterService ≥ n.excludedRecessDays + 10)

theorem ordinary_notice_to_defend_minimum
    (n : NoticeToDefend)
    (hstate : n.stateOrOfficialCapacityDefendant = false)
    (h : ValidNoticeToDefend n) :
    n.elapsedDaysAfterService ≥ n.excludedRecessDays + 10 := by
  simp [ValidNoticeToDefend, hstate] at h
  exact h.2.2

theorem state_notice_to_defend_has_extended_period_or_authorisation
    (n : NoticeToDefend)
    (hstate : n.stateOrOfficialCapacityDefendant = true)
    (h : ValidNoticeToDefend n) :
    n.elapsedDaysAfterService ≥ 20 ∨ n.courtAuthorisedShorterPeriod := by
  simpa [ValidNoticeToDefend, hstate] using h.2.2

/-- Rule 19(4): giving notice does not itself waive jurisdictional or
    procedural objections. -/
def NoticeWaivesObjection : Prop := False

theorem notice_to_defend_does_not_itself_waive_objection :
    ¬ NoticeWaivesObjection := by
  simp [NoticeWaivesObjection]

/-! ## Rule 20 — declaration -/

def rule20DeclarationDeadline : DeadlineSpecification :=
  { authority := { number := 20, subrule := some 1, suffix := "" }
    requirement := { amount := 15, unit := .courtDays, startsAfterTrigger := true }
    triggerDescription := "plaintiff's receipt of notice of intention to defend"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

structure DeclarationRequirement where
  debtOrLiquidatedDemand : Bool
  combinedSummons : Bool
  noticeToDefendReceived : Prop
  calendarDaysAfterReceipt : List CalendarDay
  declarationDelivered : Prop
  claimNatureStated : Prop
  legalConclusionsStated : Prop
  reliefPrayedFor : Prop
  severalDistinctClaimsOnSeparateAndDistinctFacts : Prop
  distinctClaimsSeparatelyStated : Prop

def ValidDeclaration (d : DeclarationRequirement) : Prop :=
  (d.debtOrLiquidatedDemand = true ∧ d.combinedSummons = false ∧
    d.noticeToDefendReceived →
      (d.declarationDelivered ∧
        countDeadlineDays rule20DeclarationDeadline d.calendarDaysAfterReceipt ≤ 15)) ∧
  (d.declarationDelivered →
    (d.claimNatureStated ∧ d.legalConclusionsStated ∧ d.reliefPrayedFor ∧
      (d.severalDistinctClaimsOnSeparateAndDistinctFacts →
        d.distinctClaimsSeparatelyStated)))

theorem declaration_contents_follow_when_delivered
    (d : DeclarationRequirement) (h : ValidDeclaration d)
    (hd : d.declarationDelivered) :
    d.claimNatureStated ∧ d.legalConclusionsStated ∧ d.reliefPrayedFor ∧
      (d.severalDistinctClaimsOnSeparateAndDistinctFacts →
        d.distinctClaimsSeparatelyStated) :=
  h.2 hd

example :
    countDeadlineDays rule20DeclarationDeadline
      (rule17ExampleCourtDayWindow 21) = 15 := by
  decide

example :
    ¬ (countDeadlineDays rule20DeclarationDeadline
      (rule17ExampleCourtDayWindow 22) ≤ 15) := by
  decide

/-! ## Rule 21 — further particulars -/

structure FurtherParticularsRequest where
  pleadingsClosed : Prop
  daysBeforeTrial : Nat
  strictlyNecessaryForTrial : Prop
  requestDelivered : Prop
  daysToReply : Nat
  replyDelivered : Prop
  requestingPartyLitigatesInPerson : Prop
  replyingPartyLitigatesInPerson : Prop
  requestSignedByAdvocateAndAttorney : Prop
  requestSignedByQualifyingAttorneyAlone : Prop
  replySignedByAdvocateAndAttorney : Prop
  replySignedByQualifyingAttorneyAlone : Prop
  failureToDeliverTimeouslyOrSufficiently : Prop
  applicationForDeliveryOrder : Prop
  applicationForDismissalOrStrikeOut : Prop
  courtMakesAppropriateOrder : Prop
  trialConcluded : Prop
  courtConsideredNecessityOfParticulars : Prop
  requestUnnecessary : Prop
  replyUnnecessary : Prop
  costsOfAndFlowingFromRequestDisallowed : Prop
  costsOfAndFlowingFromReplyDisallowed : Prop
  courtOrdersWastedCosts : Prop
  wastedCostsOrderedAgainst : Option Rule21Party
  wastedCostsBasis : Option Rule21WastedCostsBasis

/-- Retained for compatibility with the civil-sequence module, but each
    party's in-person status and signature route is now checked separately
    using the canonical Rule 21 route predicate. -/
def LegacyRule21SignatureCompliant (p : FurtherParticularsRequest) : Prop :=
  (p.requestDelivered →
    Rule21SignatureRouteCompliant p.requestingPartyLitigatesInPerson
      p.requestSignedByAdvocateAndAttorney p.requestSignedByQualifyingAttorneyAlone) ∧
  (p.replyDelivered →
    Rule21SignatureRouteCompliant p.replyingPartyLitigatesInPerson
      p.replySignedByAdvocateAndAttorney p.replySignedByQualifyingAttorneyAlone)

theorem legacy_rule21_signature_model_uses_independent_party_routes
    (p : FurtherParticularsRequest) :
    LegacyRule21SignatureCompliant p =
      ((p.requestDelivered →
          Rule21SignatureRouteCompliant p.requestingPartyLitigatesInPerson
            p.requestSignedByAdvocateAndAttorney p.requestSignedByQualifyingAttorneyAlone) ∧
        (p.replyDelivered →
          Rule21SignatureRouteCompliant p.replyingPartyLitigatesInPerson
            p.replySignedByAdvocateAndAttorney p.replySignedByQualifyingAttorneyAlone)) := rfl

def Rule21CourtRemedyAvailable (p : FurtherParticularsRequest) : Prop :=
  p.failureToDeliverTimeouslyOrSufficiently ∧
    (p.applicationForDeliveryOrder ∨ p.applicationForDismissalOrStrikeOut)

def LegacyRule21CourtOrderCompliant (p : FurtherParticularsRequest) : Prop :=
  p.courtMakesAppropriateOrder → Rule21CourtRemedyAvailable p

/-- Compatibility costs predicate follows the canonical Rule 21(5)
    distinction: review is mandatory at trial conclusion; costs of each
    unnecessary request/reply are disallowed separately. -/
def LegacyRule21CostsReviewCompliant (p : FurtherParticularsRequest) : Prop :=
  p.trialConcluded →
    (p.courtConsideredNecessityOfParticulars ∧
      (p.requestUnnecessary →
        p.costsOfAndFlowingFromRequestDisallowed) ∧
      (p.replyUnnecessary →
        p.costsOfAndFlowingFromReplyDisallowed))

def LegacyRule21WastedCostsOrderCompliant (p : FurtherParticularsRequest) : Prop :=
  p.courtOrdersWastedCosts →
    (p.trialConcluded ∧
      (p.requestUnnecessary ∨ p.replyUnnecessary) ∧
      p.wastedCostsOrderedAgainst.isSome ∧
      p.wastedCostsBasis.isSome)

def LegacyRule21WastedCostsNormativeForce : NormativeForce := .discretionary

theorem legacy_rule21_wasted_costs_power_is_discretionary :
    LegacyRule21WastedCostsNormativeForce = .discretionary := rfl

def legacyRule21FurtherParticularsFixture : FurtherParticularsRequest where
  pleadingsClosed := True
  daysBeforeTrial := 20
  strictlyNecessaryForTrial := True
  requestDelivered := True
  daysToReply := 10
  replyDelivered := True
  requestingPartyLitigatesInPerson := True
  replyingPartyLitigatesInPerson := False
  requestSignedByAdvocateAndAttorney := False
  requestSignedByQualifyingAttorneyAlone := False
  replySignedByAdvocateAndAttorney := False
  replySignedByQualifyingAttorneyAlone := True
  failureToDeliverTimeouslyOrSufficiently := False
  applicationForDeliveryOrder := False
  applicationForDismissalOrStrikeOut := False
  courtMakesAppropriateOrder := False
  trialConcluded := False
  courtConsideredNecessityOfParticulars := False
  requestUnnecessary := False
  replyUnnecessary := False
  costsOfAndFlowingFromRequestDisallowed := False
  costsOfAndFlowingFromReplyDisallowed := False
  courtOrdersWastedCosts := False
  wastedCostsOrderedAgainst := none
  wastedCostsBasis := none

example : LegacyRule21SignatureCompliant
    legacyRule21FurtherParticularsFixture := by
  simp [LegacyRule21SignatureCompliant, Rule21SignatureRouteCompliant,
    legacyRule21FurtherParticularsFixture]

example : LegacyRule21CostsReviewCompliant
    legacyRule21FurtherParticularsFixture := by
  simp [LegacyRule21CostsReviewCompliant, legacyRule21FurtherParticularsFixture]

example : ¬ LegacyRule21SignatureCompliant
    { legacyRule21FurtherParticularsFixture with
      requestingPartyLitigatesInPerson := False
      requestSignedByAdvocateAndAttorney := False
      requestSignedByQualifyingAttorneyAlone := False } := by
  simp [LegacyRule21SignatureCompliant, Rule21SignatureRouteCompliant,
    legacyRule21FurtherParticularsFixture]

def ValidFurtherParticularsRequest (p : FurtherParticularsRequest) : Prop :=
  (p.pleadingsClosed ∧ p.daysBeforeTrial ≥ 20 ∧
    p.strictlyNecessaryForTrial ∧ p.requestDelivered) →
      (p.daysToReply ≤ 10 ∧ p.replyDelivered ∧ LegacyRule21SignatureCompliant p)

theorem further_particulars_are_confined_to_necessity
    (p : FurtherParticularsRequest)
    (h : p.pleadingsClosed ∧ p.daysBeforeTrial ≥ 20 ∧
      p.strictlyNecessaryForTrial ∧ p.requestDelivered)
    (hv : ValidFurtherParticularsRequest p) :
    p.daysToReply ≤ 10 ∧ p.replyDelivered := by
  have hresult := hv h
  exact ⟨hresult.1, hresult.2.1⟩

/-! ## Rule 22 — plea -/

structure PleaContent where
  everyMaterialFactAnswered : Prop
  answerClassifiedAsAdmissionDenialOrNotAdmitted : Prop
  materialDefenceFactsStated : Prop
  explanationsForQualifiedDenialsStated : Prop

def ValidPleaContent (p : PleaContent) : Prop :=
  p.everyMaterialFactAnswered ∧
  p.answerClassifiedAsAdmissionDenialOrNotAdmitted ∧
  p.materialDefenceFactsStated ∧
  p.explanationsForQualifiedDenialsStated

/-- Rule 22(3): an allegation not denied or admitted in the plea is deemed
    admitted. This records the rule's consequence for an individual allegation. -/
def DeemedAdmitted (expresslyDeniedOrAdmitted : Bool) : Prop :=
  expresslyDeniedOrAdmitted = false

theorem unaddressed_allegation_is_deemed_admitted
    (expresslyDeniedOrAdmitted : Bool)
    (h : expresslyDeniedOrAdmitted = false) :
    DeemedAdmitted expresslyDeniedOrAdmitted := h

/-! ## Rule 23 — exceptions and striking out -/

structure VaguePleadingException where
  pleadingIsVagueAndEmbarrassing : Prop
  noticeWithinTenDaysOfReceipt : Prop
  opportunityToRemoveWithinFifteenDays : Prop
  causeNotRemoved : Prop
  exceptionDeliveredWithinSubsequentPleadingPeriod : Prop

def ValidVaguePleadingException (e : VaguePleadingException) : Prop :=
  e.pleadingIsVagueAndEmbarrassing ∧
  e.noticeWithinTenDaysOfReceipt ∧
  e.opportunityToRemoveWithinFifteenDays ∧
  e.causeNotRemoved ∧
  e.exceptionDeliveredWithinSubsequentPleadingPeriod

structure ExceptionGround where
  vagueAndEmbarrassing : Bool
  lacksNecessaryAverments : Bool

def IsRule23ExceptionGround (g : ExceptionGround) : Prop :=
  g.vagueAndEmbarrassing = true ∨ g.lacksNecessaryAverments = true

/-! ## Rule 24 — claim in reconvention -/

structure Reconvention where
  deliveredWithPlea : Prop
  plaintiffAgreesToLaterDelivery : Prop
  courtAllowsLaterDelivery : Prop
  materialFactsStated : Prop
  compliesWithPleadingRules : Prop

def ValidReconvention (r : Reconvention) : Prop :=
  (r.deliveredWithPlea ∨ r.plaintiffAgreesToLaterDelivery ∨
    r.courtAllowsLaterDelivery) ∧
  r.materialFactsStated ∧ r.compliesWithPleadingRules

structure ThirdPartyReconvention where
  seeksReliefAgainstOtherPerson : Prop
  courtLeaveGranted : Prop

def ValidThirdPartyReconvention (r : ThirdPartyReconvention) : Prop :=
  r.seeksReliefAgainstOtherPerson → r.courtLeaveGranted

/-! ## Rule 25 — replication and subsequent pleadings -/

structure ReplicationTiming where
  daysAfterServiceOfPlea : Nat
  replicationNecessary : Prop
  replicationDelivered : Prop
  daysAfterPleaInReconvention : Nat
  replicationInReconventionDelivered : Prop

def ValidReplicationTiming (r : ReplicationTiming) : Prop :=
  (r.replicationNecessary →
    (r.daysAfterServiceOfPlea ≤ 15 ∧ r.replicationDelivered)) ∧
  (r.daysAfterPleaInReconvention ≤ 10 →
    r.replicationInReconventionDelivered)

theorem replication_deadline_is_fifteen_days
    (r : ReplicationTiming)
    (h : r.replicationNecessary ∧ r.daysAfterServiceOfPlea ≤ 15)
    (hv : ValidReplicationTiming r) :
    r.replicationDelivered := (hv.1 h.1).2

/-! ## Rule 26 — barring -/

structure PleadingDefault where
  replicationOrSubsequentPleading : Bool
  timeExpired : Prop
  noticeDelivered : Prop
  daysAfterNotice : Nat
  pleadingDelivered : Prop
  furtherPeriodAgreed : Prop
  recessDaysExcluded : Nat

def IsBarredUnderRule26 (p : PleadingDefault) : Prop :=
  (p.replicationOrSubsequentPleading = true ∧ p.timeExpired) ∨
  (p.replicationOrSubsequentPleading = false ∧ p.timeExpired ∧
    p.noticeDelivered ∧ p.daysAfterNotice + p.recessDaysExcluded ≥ 5 ∧
    ¬ p.pleadingDelivered ∧ ¬ p.furtherPeriodAgreed)

theorem rule26_notice_default_requires_five_days
    (p : PleadingDefault)
    (h : IsBarredUnderRule26 p)
    (hrep : p.replicationOrSubsequentPleading = false) :
    p.daysAfterNotice + p.recessDaysExcluded ≥ 5 := by
  rcases h with hrepRoute | noticeRoute
  · simp [hrep] at hrepRoute
  · exact noticeRoute.2.2.2.1

/-! ## Rule 27 — extension, abridgement and condonation -/

structure Rule27Relief where
  applicationOnNotice : Prop
  noPartyAgreement : Prop
  goodCauseShown : Prop
  courtGrantsRelief : Prop

def CourtMayGrantRule27Relief (r : Rule27Relief) : Prop :=
  r.applicationOnNotice ∧ r.noPartyAgreement ∧ r.goodCauseShown

/-- This is a power to grant relief, not an assertion that relief must be granted. -/
def Rule27ReliefGranted (r : Rule27Relief) : Prop :=
  r.courtGrantsRelief

/-! ## Rule 28 — amendment -/

structure ProposedAmendment where
  noticeDeliveredToAllParties : Prop
  particularsFurnished : Prop
  writtenObjectionWithinTenDays : Prop
  objectionGroundsStated : Prop
  applicationForLeaveWithinTenDays : Prop
  courtAuthorisesAmendment : Prop
  amendmentEffectedWithinTenDaysOfAuthorisation : Prop

def UnopposedAmendmentMayBeEffected (a : ProposedAmendment) : Prop :=
  a.noticeDeliveredToAllParties ∧ a.particularsFurnished ∧
  ¬ a.writtenObjectionWithinTenDays

def OpposedAmendmentMaySeekLeave (a : ProposedAmendment) : Prop :=
  a.writtenObjectionWithinTenDays ∧ a.objectionGroundsStated ∧
  a.applicationForLeaveWithinTenDays

def CourtAuthorisedAmendmentTimely (a : ProposedAmendment) : Prop :=
  a.courtAuthorisesAmendment →
    a.amendmentEffectedWithinTenDaysOfAuthorisation

/-! ## Rule 29 — close of pleadings and trial set-down -/

inductive PleadingsClosureGround
  | joinedIssueWithoutNewMatter
  | timeForNextPleadingExpired
  | writtenAgreementFiled
  | courtDeclaresClosed
  deriving DecidableEq, Repr

structure TrialSetDownNotice where
  registrarNotifiedParties : Prop
  applicantReceivedAllocationNotice : Prop
  daysAfterAllocationNotice : Nat
  noticeDeliveredToAllOtherParties : Prop

def ValidTrialSetDownNotice (n : TrialSetDownNotice) : Prop :=
  n.registrarNotifiedParties ∧
  (n.applicantReceivedAllocationNotice →
    (n.daysAfterAllocationNotice ≤ 10 ∧ n.noticeDeliveredToAllOtherParties))

theorem trial_date_notice_due_within_ten_days
    (n : TrialSetDownNotice)
    (h : n.applicantReceivedAllocationNotice ∧ n.daysAfterAllocationNotice ≤ 10)
    (hv : ValidTrialSetDownNotice n) :
    n.noticeDeliveredToAllOtherParties := (hv.2 h.1).2

/-! ## Rule 31 — confession and default judgment -/

structure NonLiquidatedDefaultJudgment where
  claimNotDebtOrLiquidatedDemand : Prop
  defendantInDefaultOfNoticeOrPlea : Prop
  plaintiffSetsDownForDefaultJudgment : Prop
  hearingEvidence : Prop

def MaySeekNonLiquidatedDefaultJudgment
    (d : NonLiquidatedDefaultJudgment) : Prop :=
  d.claimNotDebtOrLiquidatedDemand ∧
  d.defendantInDefaultOfNoticeOrPlea ∧
  d.plaintiffSetsDownForDefaultJudgment

structure RescissionForGoodCause where
  defendantAcquiredKnowledge : Prop
  daysSinceKnowledge : Nat
  goodCauseShown : Prop
  applicationOnNotice : Prop

def MayApplyForRule31Rescission (r : RescissionForGoodCause) : Prop :=
  r.daysSinceKnowledge ≤ 20 ∧ r.goodCauseShown ∧ r.applicationOnNotice

/-! ## Rule 32 — summary judgment -/

inductive SummaryJudgmentClaim
  | liquidDocument
  | liquidatedMoney
  | specifiedMovableDelivery
  | ejectment
  deriving DecidableEq, Repr

structure SummaryJudgmentApplication where
  defendantHasDeliveredPlea : Prop
  claimType : SummaryJudgmentClaim
  daysAfterPlea : Nat
  applicationDelivered : Prop

def MayApplyForSummaryJudgment (a : SummaryJudgmentApplication) : Prop :=
  a.defendantHasDeliveredPlea ∧ a.daysAfterPlea ≤ 15 ∧ a.applicationDelivered

structure Rule32PlaintiffAffidavit where
  deponentCanSwearPositively : Prop
  causeOfActionVerified : Prop
  amountVerified : Prop
  pointOfLawIdentified : Prop
  materialFactsIdentified : Prop
  explainsWhyDefenceRaisesNoTrialIssue : Prop
  deliveredWithApplication : Prop

def ValidRule32PlaintiffAffidavit (a : Rule32PlaintiffAffidavit) : Prop :=
  a.deponentCanSwearPositively ∧ a.causeOfActionVerified ∧
  a.amountVerified ∧ a.pointOfLawIdentified ∧ a.materialFactsIdentified ∧
  a.explainsWhyDefenceRaisesNoTrialIssue ∧ a.deliveredWithApplication

theorem rule32_affidavit_must_verify_cause_and_amount
    (a : Rule32PlaintiffAffidavit) (h : ValidRule32PlaintiffAffidavit a) :
    a.causeOfActionVerified ∧ a.amountVerified := ⟨h.2.1, h.2.2.1⟩

structure Rule32LiquidDocumentSetDown where
  claimFoundedOnLiquidDocument : Prop
  documentCopyAnnexed : Prop
  statedHearingDate : Prop
  daysFromNoticeToHearing : Nat

def ValidRule32LiquidDocumentSetDown (s : Rule32LiquidDocumentSetDown) : Prop :=
  s.claimFoundedOnLiquidDocument → (s.documentCopyAnnexed ∧
    s.statedHearingDate ∧ s.daysFromNoticeToHearing ≥ 15)

theorem rule32_liquid_document_requires_copy_and_fifteen_days
    (s : Rule32LiquidDocumentSetDown)
    (h : ValidRule32LiquidDocumentSetDown s)
    (claim : s.claimFoundedOnLiquidDocument) :
    s.documentCopyAnnexed ∧ s.daysFromNoticeToHearing ≥ 15 :=
  ⟨(h claim).1, (h claim).2.2⟩

structure Rule32DefendantSecurity where
  securityGiven : Prop
  securitySatisfactoryToCourt : Prop

def ValidRule32Security (s : Rule32DefendantSecurity) : Prop :=
  s.securityGiven ∧ s.securitySatisfactoryToCourt

structure Rule32BonaFideDefenceEvidence where
  affidavitDelivered : Prop
  daysBeforeHearing : Nat
  deponentCanSwearPositively : Prop
  bonaFideDefence : Prop
  natureAndGroundsDisclosedFully : Prop
  materialFactsDisclosedFully : Prop

def ValidRule32DefenceAffidavit (e : Rule32BonaFideDefenceEvidence) : Prop :=
  e.affidavitDelivered ∧ e.daysBeforeHearing ≥ 5 ∧
  e.deponentCanSwearPositively ∧ e.bonaFideDefence ∧
  e.natureAndGroundsDisclosedFully ∧ e.materialFactsDisclosedFully

theorem rule32_defence_affidavit_requires_five_days_and_full_disclosure
    (e : Rule32BonaFideDefenceEvidence)
    (h : ValidRule32DefenceAffidavit e) :
    e.daysBeforeHearing ≥ 5 ∧ e.natureAndGroundsDisclosedFully ∧
      e.materialFactsDisclosedFully := by
  exact ⟨h.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

structure Rule32OralDefenceEvidence where
  courtGrantsLeaveForOralEvidence : Prop
  deponentCanSwearPositively : Prop
  bonaFideDefence : Prop
  natureAndGroundsDisclosedFully : Prop
  materialFactsDisclosedFully : Prop

def ValidRule32OralDefenceEvidence (e : Rule32OralDefenceEvidence) : Prop :=
  e.courtGrantsLeaveForOralEvidence ∧ e.deponentCanSwearPositively ∧
  e.bonaFideDefence ∧ e.natureAndGroundsDisclosedFully ∧
  e.materialFactsDisclosedFully

def Rule32DefendantHasShownEntitlementToDefend
    (security : Rule32DefendantSecurity)
    (affidavit : Rule32BonaFideDefenceEvidence)
    (oral : Rule32OralDefenceEvidence) : Prop :=
  ValidRule32Security security ∨ ValidRule32DefenceAffidavit affidavit ∨
  ValidRule32OralDefenceEvidence oral

theorem rule32_valid_security_is_defence_route
    (s : Rule32DefendantSecurity) (h : ValidRule32Security s) :
    Rule32DefendantHasShownEntitlementToDefend s
      (by exact ⟨False, 0, False, False, False, False⟩)
      (by exact ⟨False, False, False, False, False⟩) := Or.inl h

structure Rule32EvidenceLimits where
  plaintiffEvidenceConfinedToRule32Affidavit : Prop
  crossExaminationProhibited : Prop
  courtMayQuestionOralWitness : Prop

def ValidRule32EvidenceLimits (e : Rule32EvidenceLimits) : Prop :=
  e.plaintiffEvidenceConfinedToRule32Affidavit ∧ e.crossExaminationProhibited

def Rule32CourtMayQuestionOralWitness (e : Rule32EvidenceLimits) : Prop :=
  e.courtMayQuestionOralWitness

inductive Rule32Disposition
  | summaryJudgment
  | leaveToDefend
  | judgmentAgainstNonEntitledDefendant
  | partialLeaveAndBalanceJudgment
  | combinedSeparateDefendantAndPartialOrders
  deriving DecidableEq, Repr

structure Rule32PartialClaimDisposition where
  defendantEntitledOnPart : Prop
  balanceAlreadyPaid : Prop
  leaveOnDefensiblePart : Prop
  judgmentOnBalance : Prop

def ValidRule32PartialClaimDisposition
    (d : Rule32PartialClaimDisposition) : Prop :=
  d.defendantEntitledOnPart → (d.leaveOnDefensiblePart ∧
    (d.balanceAlreadyPaid ∨ d.judgmentOnBalance))

structure Rule32SummaryJudgmentOutcome where
  defendantHasShownEntitlementToDefend : Prop
  courtGrantsLeaveToDefend : Prop
  actionProceedsAsIfNoSummaryJudgmentApplication : Prop
  courtMayEnterSummaryJudgment : Prop

def Rule32LeaveToDefendOutcomeCompliant (o : Rule32SummaryJudgmentOutcome) : Prop :=
  o.defendantHasShownEntitlementToDefend →
    (o.courtGrantsLeaveToDefend ∧
      o.actionProceedsAsIfNoSummaryJudgmentApplication)

def Rule32SummaryJudgmentPowerAvailable (o : Rule32SummaryJudgmentOutcome) : Prop :=
  ¬ o.defendantHasShownEntitlementToDefend →
    o.courtMayEnterSummaryJudgment

theorem rule32_established_defence_requires_leave_and_action_to_proceed
    (o : Rule32SummaryJudgmentOutcome)
    (h : Rule32LeaveToDefendOutcomeCompliant o)
    (hdefence : o.defendantHasShownEntitlementToDefend) :
    o.courtGrantsLeaveToDefend ∧
      o.actionProceedsAsIfNoSummaryJudgmentApplication :=
  h hdefence

theorem rule32_no_established_defence_allows_summary_judgment_power
    (o : Rule32SummaryJudgmentOutcome)
    (h : Rule32SummaryJudgmentPowerAvailable o)
    (hnodefence : ¬ o.defendantHasShownEntitlementToDefend) :
    o.courtMayEnterSummaryJudgment :=
  h hnodefence

structure Rule32SplitDefendantDisposition where
  oneDefendantEntitledToDefend : Prop
  anotherDefendantNotEntitledToDefend : Prop
  leaveToEntitledDefendant : Prop
  judgmentAgainstNonEntitledDefendant : Prop
  defendantEntitledToPartOfClaim : Prop
  leaveToDefendPartOfClaim : Prop
  balanceAlreadyPaid : Prop
  judgmentOnUnpaidBalance : Prop
  bothMixedAndPartialOrdersMade : Prop

def Rule32SplitDispositionCompliant (d : Rule32SplitDefendantDisposition) : Prop :=
  ((d.oneDefendantEntitledToDefend ∧ d.anotherDefendantNotEntitledToDefend) →
    (d.leaveToEntitledDefendant ∧ d.judgmentAgainstNonEntitledDefendant)) ∧
  (d.defendantEntitledToPartOfClaim →
    (d.leaveToDefendPartOfClaim ∧
      (d.balanceAlreadyPaid ∨ d.judgmentOnUnpaidBalance))) ∧
  (d.bothMixedAndPartialOrdersMade →
    (d.oneDefendantEntitledToDefend ∧ d.anotherDefendantNotEntitledToDefend ∧
      d.defendantEntitledToPartOfClaim))

theorem rule32_mixed_defendant_disposition_requires_both_orders
    (d : Rule32SplitDefendantDisposition)
    (h : Rule32SplitDispositionCompliant d)
    (hmixed : d.oneDefendantEntitledToDefend ∧ d.anotherDefendantNotEntitledToDefend) :
    d.leaveToEntitledDefendant ∧ d.judgmentAgainstNonEntitledDefendant :=
  h.1 hmixed

theorem rule32_part_claim_disposition_preserves_paid_balance
    (d : Rule32SplitDefendantDisposition)
    (h : Rule32SplitDispositionCompliant d)
    (hpart : d.defendantEntitledToPartOfClaim) :
    d.leaveToDefendPartOfClaim ∧
      (d.balanceAlreadyPaid ∨ d.judgmentOnUnpaidBalance) :=
  h.2.1 hpart

structure Rule32LeaveTerms where
  leaveGranted : Prop
  unconditional : Bool
  securityCondition : Prop
  pleadingTimeCondition : Prop
  otherCourtTerms : Prop

def ValidRule32LeaveTerms (t : Rule32LeaveTerms) : Prop :=
  t.leaveGranted → (t.unconditional = true ∨ t.securityCondition ∨
    t.pleadingTimeCondition ∨ t.otherCourtTerms)

inductive Rule32CostOrder
  | ordinaryDiscretionaryCosts
  | stayUntilPlaintiffPaysDefendantCosts
  | attorneyAndClientCostsAgainstPlaintiff
  | attorneyAndClientCostsForPlaintiffAfterUnreasonableDefence
  deriving DecidableEq, Repr

structure Rule32Costs where
  applicationOutsideEligibleClaims : Prop
  plaintiffKnewDefenceEntitledToLeave : Prop
  summaryJudgmentRefused : Prop
  plaintiffLaterSubstantiallySucceeds : Prop
  defenceFoundUnreasonable : Prop
  order : Rule32CostOrder

def Rule32PlaintiffAbuseCostGround (c : Rule32Costs) : Prop :=
  c.applicationOutsideEligibleClaims ∨ c.plaintiffKnewDefenceEntitledToLeave

def Rule32PlaintiffPostTrialCostGround (c : Rule32Costs) : Prop :=
  c.summaryJudgmentRefused ∧ c.plaintiffLaterSubstantiallySucceeds ∧
  c.defenceFoundUnreasonable

def Rule32CostsOrderCompliant (c : Rule32Costs) : Prop :=
  match c.order with
  | .ordinaryDiscretionaryCosts => True
  | .stayUntilPlaintiffPaysDefendantCosts =>
      Rule32PlaintiffAbuseCostGround c
  | .attorneyAndClientCostsAgainstPlaintiff =>
      Rule32PlaintiffAbuseCostGround c
  | .attorneyAndClientCostsForPlaintiffAfterUnreasonableDefence =>
      Rule32PlaintiffPostTrialCostGround c

theorem rule32_evidence_limits_prohibit_cross_examination
    (e : Rule32EvidenceLimits)
    (h : ValidRule32EvidenceLimits e) :
    e.plaintiffEvidenceConfinedToRule32Affidavit ∧
      e.crossExaminationProhibited :=
  h

theorem rule32_leave_terms_are_unconditional_or_court_imposed
    (t : Rule32LeaveTerms)
    (h : ValidRule32LeaveTerms t)
    (hleave : t.leaveGranted) :
    t.unconditional = true ∨ t.securityCondition ∨
      t.pleadingTimeCondition ∨ t.otherCourtTerms :=
  h hleave

theorem rule32_cost_stay_or_attorney_client_order_requires_statutory_ground
    (c : Rule32Costs)
    (h : Rule32CostsOrderCompliant c)
    (horder : c.order = .stayUntilPlaintiffPaysDefendantCosts ∨
      c.order = .attorneyAndClientCostsAgainstPlaintiff) :
    Rule32PlaintiffAbuseCostGround c := by
  rcases horder with hstay | hattorney
  · rw [Rule32CostsOrderCompliant, hstay] at h
    exact h
  · rw [Rule32CostsOrderCompliant, hattorney] at h
    exact h

theorem rule32_post_trial_attorney_client_costs_require_refusal_success_and_unreasonable_defence
    (c : Rule32Costs)
    (h : Rule32CostsOrderCompliant c)
    (horder : c.order = .attorneyAndClientCostsForPlaintiffAfterUnreasonableDefence) :
    c.summaryJudgmentRefused ∧ c.plaintiffLaterSubstantiallySucceeds ∧
      c.defenceFoundUnreasonable := by
  rw [Rule32CostsOrderCompliant, horder] at h
  exact h

inductive Rule32Subrule8AStatus
  | repealedWithEffectFrom1July2019
  deriving DecidableEq, Repr

/-! ## Rule 31 — confession formalities, registrar discretion and rescission routes -/

structure Rule31Confession where
  divorceOrNullityAction : Bool
  signedPersonallyByDefendant : Prop
  witnessedByDefendantAttorney : Prop
  witnessingAttorneyAlsoActsForPlaintiff : Bool
  verifiedByAffidavit : Prop
  furnishedToPlaintiff : Prop

def ValidRule31Confession (c : Rule31Confession) : Prop :=
  c.divorceOrNullityAction = false ∧
  c.signedPersonallyByDefendant ∧
  (c.witnessedByDefendantAttorney ∧
    c.witnessingAttorneyAlsoActsForPlaintiff = false ∨
    c.verifiedByAffidavit) ∧
  c.furnishedToPlaintiff

theorem rule31_confession_requires_independent_witness_or_affidavit
    (c : Rule31Confession) (h : ValidRule31Confession c) :
    (c.witnessedByDefendantAttorney ∧
      c.witnessingAttorneyAlsoActsForPlaintiff = false) ∨
      c.verifiedByAffidavit := h.2.2.1

structure Rule31HearingSetDown where
  claimIsNotDebtOrLiquidatedDemand : Prop
  defendantInDefault : Prop
  defaultIsFailureToGiveNoticeOfIntentionToDefend : Bool
  plaintiffSetsDown : Prop
  noticeOfSetDownGiven : Prop
  daysNotice : Nat
  evidenceHeard : Prop

def ValidRule31HearingSetDown (s : Rule31HearingSetDown) : Prop :=
  s.claimIsNotDebtOrLiquidatedDemand ∧ s.defendantInDefault ∧
  s.plaintiffSetsDown ∧
  (s.defaultIsFailureToGiveNoticeOfIntentionToDefend = true ∨
    (s.noticeOfSetDownGiven ∧ s.daysNotice ≥ 5)) ∧
  s.evidenceHeard

theorem rule31_nonliquidated_default_requires_evidence
    (s : Rule31HearingSetDown) (h : ValidRule31HearingSetDown s) :
    s.evidenceHeard := h.2.2.2.2

inductive Rule31RegistrarDisposition
  | grantAsRequested
  | grantPartOrAmendedTerms
  | refuse
  | postpone
  | requestSubmissions
  | requireOpenCourtHearing
  deriving DecidableEq, Repr

structure Rule31RegistrarApplication where
  allClaimsAreDebtOrLiquidatedDemand : Prop
  writtenApplicationToRegistrar : Prop
  defaultOfPlea : Prop
  fiveDaysNoticeOfIntention : Prop
  residentialPropertySpeciallyExecutable : Prop
  disposition : Rule31RegistrarDisposition

def ValidRule31RegistrarApplication (a : Rule31RegistrarApplication) : Prop :=
  a.allClaimsAreDebtOrLiquidatedDemand ∧
  a.writtenApplicationToRegistrar ∧
  (a.defaultOfPlea → a.fiveDaysNoticeOfIntention)

def Rule31RegistrarMustReferToCourt (a : Rule31RegistrarApplication) : Prop :=
  a.residentialPropertySpeciallyExecutable

theorem rule31_residential_execution_must_be_referred
    (a : Rule31RegistrarApplication)
    (h : Rule31RegistrarMustReferToCourt a) :
    a.residentialPropertySpeciallyExecutable := h

structure Rule31RegistrarReconsideration where
  partyDissatisfied : Prop
  daysSinceKnowledge : Nat
  matterSetDownForReconsideration : Prop

def ValidRule31RegistrarReconsideration
    (r : Rule31RegistrarReconsideration) : Prop :=
  r.partyDissatisfied ∧ r.daysSinceKnowledge ≤ 20 ∧
  r.matterSetDownForReconsideration

structure Rule31ConsentRescission where
  personAffectedByDefaultJudgment : Prop
  plaintiffConsentedInWriting : Prop
  applicationInForm2B : Prop

def MaySeekRule31ConsentRescission (r : Rule31ConsentRescission) : Prop :=
  r.personAffectedByDefaultJudgment ∧
  r.plaintiffConsentedInWriting ∧ r.applicationInForm2B

structure Rule31PaidRescission where
  personAffectedByDefaultJudgment : Prop
  judgmentDebtPaid : Prop
  judgmentInterestPaid : Prop
  judgmentCostsPaid : Prop
  applicationInForm2C : Prop
  reasonableProofOfPaymentAttached : Prop
  serviceOnCreditorProved : Prop
  qualifyingDaysBeforeHearing : Nat
  qualifyingDaysAfterServiceForSetDown : Nat

def MaySeekRule31PaidRescission (r : Rule31PaidRescission) : Prop :=
  r.personAffectedByDefaultJudgment ∧
  r.judgmentDebtPaid ∧ r.judgmentInterestPaid ∧ r.judgmentCostsPaid ∧
  r.applicationInForm2C ∧ r.reasonableProofOfPaymentAttached ∧
  r.serviceOnCreditorProved ∧
  r.qualifyingDaysBeforeHearing ≥ 10 ∧
  r.qualifyingDaysAfterServiceForSetDown ≥ 10

theorem rule31_paid_rescission_requires_full_payment_and_proof
    (r : Rule31PaidRescission) (h : MaySeekRule31PaidRescission r) :
    r.judgmentDebtPaid ∧ r.judgmentInterestPaid ∧
      r.judgmentCostsPaid ∧ r.reasonableProofOfPaymentAttached := by
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1⟩


/-! ## Integrated pleading-sequence closure — Rules 19 and 21–29

These refinements model operative branches which were not represented by the
initial coarse predicates above. They are deliberately separate from the
legacy predicates so that the narrower source conditions are explicit.
Source: supplied consolidation, Rules 19(5), 21(1)–(5), 22(1)–(5),
23(1)–(4), 24(1)–(5), 25(1)–(5), 26, 27(1)–(4), 28(1)–(10),
and 29(1)–(2).
-/

/-! ### Rule 19(5): late notice before default judgment -/

structure Rule19LateNotice where
  ordinaryOrStatePeriodExpired : Prop
  noticeDelivered : Prop
  defaultJudgmentAlreadyGranted : Prop
  plaintiffAlreadyLodgedDefaultApplication : Prop
  plaintiffCostsEntitlementRecognised : Prop

def ValidRule19LateNotice (n : Rule19LateNotice) : Prop :=
  (n.ordinaryOrStatePeriodExpired ∧ n.noticeDelivered ∧
    ¬ n.defaultJudgmentAlreadyGranted) →
      (n.plaintiffAlreadyLodgedDefaultApplication →
        n.plaintiffCostsEntitlementRecognised)

theorem rule19_late_notice_before_judgment_remains_permitted
    (n : Rule19LateNotice)
    (h : ValidRule19LateNotice n)
    (hexpired : n.ordinaryOrStatePeriodExpired)
    (hdelivered : n.noticeDelivered)
    (hnotjudged : ¬ n.defaultJudgmentAlreadyGranted)
    (happlication : n.plaintiffAlreadyLodgedDefaultApplication) :
    n.plaintiffCostsEntitlementRecognised :=
  h ⟨hexpired, hdelivered, hnotjudged⟩ happlication

theorem rule19_late_notice_after_default_judgment_not_within_rule19_5_window
    (n : Rule19LateNotice)
    (hjudgment : n.defaultJudgmentAlreadyGranted) :
    ¬ (n.ordinaryOrStatePeriodExpired ∧ n.noticeDelivered ∧
      ¬ n.defaultJudgmentAlreadyGranted) := by
  simp [hjudgment]

/-! ### Rule 21: no general request outside the enumerated trial procedure -/

structure Rule21PermittedRequest where
  afterCloseOfPleadings : Prop
  atLeastTwentyDaysBeforeTrial : Prop
  strictlyNecessaryForTrialPreparation : Prop
  noticeDelivered : Prop
  replyWithinTenDays : Prop
  replyDelivered : Prop
  litigantInPerson : Prop
  requestHasRequiredSignature : Prop
  replyHasRequiredSignature : Prop

def ValidRule21PermittedRequest (r : Rule21PermittedRequest) : Prop :=
  (r.afterCloseOfPleadings ∧ r.atLeastTwentyDaysBeforeTrial ∧
    r.strictlyNecessaryForTrialPreparation ∧ r.noticeDelivered) →
      (r.replyWithinTenDays ∧ r.replyDelivered ∧
        (r.litigantInPerson ∨
          (r.requestHasRequiredSignature ∧ r.replyHasRequiredSignature)))

theorem rule21_request_requires_close_necessity_and_twenty_day_lead
    (r : Rule21PermittedRequest)
    (h : ValidRule21PermittedRequest r)
    (htrigger : r.afterCloseOfPleadings ∧ r.atLeastTwentyDaysBeforeTrial ∧
      r.strictlyNecessaryForTrialPreparation ∧ r.noticeDelivered) :
    r.replyWithinTenDays ∧ r.replyDelivered :=
  ⟨(h htrigger).1, (h htrigger).2.1⟩

theorem rule21_non_personal_litigant_requires_both_signatures
    (r : Rule21PermittedRequest)
    (h : ValidRule21PermittedRequest r)
    (htrigger : r.afterCloseOfPleadings ∧ r.atLeastTwentyDaysBeforeTrial ∧
      r.strictlyNecessaryForTrialPreparation ∧ r.noticeDelivered)
    (hnotperson : ¬ r.litigantInPerson) :
    r.requestHasRequiredSignature ∧ r.replyHasRequiredSignature := by
  rcases (h htrigger).2.2 with hperson | hsigned
  · exact False.elim (hnotperson hperson)
  · exact hsigned

/-! ### Rule 22: pleading deadline and mandatory allegation treatment -/

structure Rule22PleaDeadline where
  noticeToDefendDelivered : Prop
  declarationServed : Prop
  combinedSummons : Bool
  daysAfterTrigger : Nat
  pleaOrExceptionDelivered : Prop

def ValidRule22PleaDeadline (p : Rule22PleaDeadline) : Prop :=
  (p.noticeToDefendDelivered ∧
    (if p.combinedSummons then True else p.declarationServed)) →
      (p.daysAfterTrigger ≤ 20 ∧ p.pleaOrExceptionDelivered)

theorem rule22_plea_or_exception_due_within_twenty_days
    (p : Rule22PleaDeadline)
    (h : ValidRule22PleaDeadline p)
    (htrigger : p.noticeToDefendDelivered ∧
      (if p.combinedSummons then True else p.declarationServed)) :
    p.daysAfterTrigger ≤ 20 ∧ p.pleaOrExceptionDelivered :=
  h htrigger

structure Rule22UnaddressedAllegation where
  allegationMaterial : Prop
  admitted : Bool
  denied : Bool

def Rule22AllegationTreatment (a : Rule22UnaddressedAllegation) : Prop :=
  (a.allegationMaterial ∧ a.admitted = false ∧ a.denied = false) →
    a.admitted = true

theorem rule22_material_allegation_neither_admitted_nor_denied_is_deemed_admitted
    (a : Rule22UnaddressedAllegation)
    (h : Rule22AllegationTreatment a)
    (hm : a.allegationMaterial)
    (hna : a.admitted = false)
    (hnd : a.denied = false) :
    a.admitted = true :=
  h ⟨hm, hna, hnd⟩

/-! ### Rule 23: strike-out prejudice and procedural safeguards -/

structure Rule23StrikeOut where
  objectionableMatterScandalousVexatiousOrIrrelevant : Prop
  noticeWithinTenDays : Prop
  opportunityToRemoveWithinFifteenDays : Prop
  applicationWithinSubsequentPleadingPeriod : Prop
  applicantWillBePrejudicedIfNotGranted : Prop
  courtGrantsStrikeOut : Prop

def ValidRule23StrikeOut (s : Rule23StrikeOut) : Prop :=
  (s.applicationWithinSubsequentPleadingPeriod →
    (s.objectionableMatterScandalousVexatiousOrIrrelevant ∧
      s.noticeWithinTenDays ∧ s.opportunityToRemoveWithinFifteenDays)) ∧
  (s.courtGrantsStrikeOut → s.applicantWillBePrejudicedIfNotGranted)

theorem rule23_sequence_strike_out_requires_prejudice
    (s : Rule23StrikeOut)
    (h : ValidRule23StrikeOut s)
    (hgranted : s.courtGrantsStrikeOut) :
    s.applicantWillBePrejudicedIfNotGranted :=
  h.2 hgranted

theorem rule23_sequence_no_prejudice_precludes_grant_in_compliant_model
    (s : Rule23StrikeOut)
    (h : ValidRule23StrikeOut s)
    (hnoPrejudice : ¬ s.applicantWillBePrejudicedIfNotGranted) :
    ¬ s.courtGrantsStrikeOut := by
  intro hgrant
  exact hnoPrejudice (h.2 hgrant)

/-! ### Rule 24: counterclaim against an additional person -/

structure Rule24AdditionalPersonCounterclaim where
  counterclaimAgainstOtherPerson : Prop
  leaveOfCourtGranted : Prop
  courtDirectedMannerAndTermsObserved : Prop

def ValidRule24AdditionalPersonCounterclaim
    (c : Rule24AdditionalPersonCounterclaim) : Prop :=
  c.counterclaimAgainstOtherPerson →
    (c.leaveOfCourtGranted ∧ c.courtDirectedMannerAndTermsObserved)

theorem rule24_other_person_counterclaim_requires_leave_and_compliance
    (c : Rule24AdditionalPersonCounterclaim)
    (h : ValidRule24AdditionalPersonCounterclaim c)
    (hother : c.counterclaimAgainstOtherPerson) :
    c.leaveOfCourtGranted ∧ c.courtDirectedMannerAndTermsObserved :=
  h hother

/-! ### Rule 25: replication-in-reconvention and further pleadings -/

structure Rule25ReplicationInReconvention where
  pleaInReconventionDelivered : Prop
  replicationDelivered : Prop
  daysAfterPleaInReconvention : Nat

def ValidRule25ReplicationInReconvention
    (r : Rule25ReplicationInReconvention) : Prop :=
  r.replicationDelivered →
    (r.pleaInReconventionDelivered ∧ r.daysAfterPleaInReconvention ≤ 10)

theorem rule25_replication_in_reconvention_has_ten_day_limit
    (r : Rule25ReplicationInReconvention)
    (h : ValidRule25ReplicationInReconvention r)
    (hdelivered : r.replicationDelivered) :
    r.daysAfterPleaInReconvention ≤ 10 :=
  (h hdelivered).2

structure Rule25FurtherPleading where
  previousOpposingPleadingDelivered : Prop
  furtherPleadingDelivered : Prop
  daysAfterPreviousPleading : Nat

def ValidRule25FurtherPleading (p : Rule25FurtherPleading) : Prop :=
  p.furtherPleadingDelivered →
    (p.previousOpposingPleadingDelivered ∧ p.daysAfterPreviousPleading ≤ 10)

theorem rule25_further_pleading_uses_ten_day_period
    (p : Rule25FurtherPleading)
    (h : ValidRule25FurtherPleading p)
    (hdelivered : p.furtherPleadingDelivered) :
    p.daysAfterPreviousPleading ≤ 10 :=
  (h hdelivered).2

/-! ### Rule 26: automatic bar and the distinct five-day notice route -/

structure Rule26PleadingBarFacts where
  replicationOrSubsequentPleading : Bool
  timeForPleadingExpired : Prop
  noticeToDeliverServed : Prop
  fiveCountedDaysElapsed : Prop
  pleadingStillNotDelivered : Prop
  furtherPeriodAgreed : Prop

def Rule26IsBarred (b : Rule26PleadingBarFacts) : Prop :=
  (b.replicationOrSubsequentPleading = true ∧ b.timeForPleadingExpired) ∨
  (b.replicationOrSubsequentPleading = false ∧ b.timeForPleadingExpired ∧
    b.noticeToDeliverServed ∧ b.fiveCountedDaysElapsed ∧
    b.pleadingStillNotDelivered ∧ ¬ b.furtherPeriodAgreed)

theorem rule26_non_replication_notice_route_establishes_bar
    (b : Rule26PleadingBarFacts)
    (hrep : b.replicationOrSubsequentPleading = false)
    (hexpired : b.timeForPleadingExpired)
    (hnotice : b.noticeToDeliverServed)
    (hdays : b.fiveCountedDaysElapsed)
    (hmissing : b.pleadingStillNotDelivered)
    (hnoextension : ¬ b.furtherPeriodAgreed) :
    Rule26IsBarred b :=
  Or.inr ⟨hrep, hexpired, hnotice, hdays, hmissing, hnoextension⟩

/-! ### Rule 27: post-expiry extension, condonation and revival -/

structure Rule27PostExpiryRelief where
  timeAlreadyExpired : Prop
  applicationOnNotice : Prop
  noPartyAgreement : Prop
  goodCauseShown : Prop
  courtOrdersExtension : Prop
  courtAddressesConsequencesOfExpiry : Prop

def ValidRule27PostExpiryRelief (r : Rule27PostExpiryRelief) : Prop :=
  r.courtOrdersExtension →
    (r.timeAlreadyExpired →
      (r.applicationOnNotice ∧ r.noPartyAgreement ∧ r.goodCauseShown))

theorem rule27_extension_can_be_ordered_after_expiry_only_on_stated_conditions
    (r : Rule27PostExpiryRelief)
    (h : ValidRule27PostExpiryRelief r)
    (hordered : r.courtOrdersExtension)
    (hexpired : r.timeAlreadyExpired) :
    r.applicationOnNotice ∧ r.noPartyAgreement ∧ r.goodCauseShown :=
  h hordered hexpired

structure Rule27Revival where
  ruleNisiDischargedForApplicantDefault : Prop
  courtOrJudgeRevivesRule : Prop
  directionDispensesWithFurtherService : Prop

def ValidRule27Revival (r : Rule27Revival) : Prop :=
  r.courtOrJudgeRevivesRule →
    r.ruleNisiDischargedForApplicantDefault

theorem rule27_revival_requires_prior_default_discharge
    (r : Rule27Revival)
    (h : ValidRule27Revival r)
    (hrevived : r.courtOrJudgeRevivesRule) :
    r.ruleNisiDischargedForApplicantDefault :=
  h hrevived

/-! ### Rule 28: deemed consent, objection, effectuation and consequential steps -/

structure Rule28UnopposedAmendment where
  noticeToAllParties : Prop
  particularsFurnished : Prop
  writtenObjectionWithinTenDays : Prop
  amendmentEffectedWithinTenDaysAfterObjectionPeriod : Prop

def ValidRule28UnopposedAmendment (a : Rule28UnopposedAmendment) : Prop :=
  (a.noticeToAllParties ∧ a.particularsFurnished ∧
    ¬ a.writtenObjectionWithinTenDays) →
      a.amendmentEffectedWithinTenDaysAfterObjectionPeriod

theorem rule28_no_timely_objection_allows_effectuation_within_following_ten_days
    (a : Rule28UnopposedAmendment)
    (h : ValidRule28UnopposedAmendment a)
    (hnotice : a.noticeToAllParties)
    (hparticulars : a.particularsFurnished)
    (hnoobjection : ¬ a.writtenObjectionWithinTenDays) :
    a.amendmentEffectedWithinTenDaysAfterObjectionPeriod :=
  h ⟨hnotice, hparticulars, hnoobjection⟩

structure Rule28OpposedAmendment where
  writtenObjectionWithinTenDays : Prop
  objectionGroundsClearlyStated : Prop
  applicationForLeaveWithinTenDays : Prop

def ValidRule28OpposedAmendment (a : Rule28OpposedAmendment) : Prop :=
  a.writtenObjectionWithinTenDays →
    (a.objectionGroundsClearlyStated ∧ a.applicationForLeaveWithinTenDays)

theorem rule28_opposed_amendment_requires_grounded_objection_and_prompt_application
    (a : Rule28OpposedAmendment)
    (h : ValidRule28OpposedAmendment a)
    (hobject : a.writtenObjectionWithinTenDays) :
    a.objectionGroundsClearlyStated ∧ a.applicationForLeaveWithinTenDays :=
  h hobject

structure Rule28ConsequentialAdjustment where
  amendmentEffected : Prop
  daysAfterEffectuation : Nat
  withinCourtDirectedAlternativePeriod : Prop
  consequentialAdjustmentMade : Prop

def ValidRule28ConsequentialAdjustment
    (a : Rule28ConsequentialAdjustment) : Prop :=
  a.consequentialAdjustmentMade →
    (a.amendmentEffected ∧
      (a.daysAfterEffectuation ≤ 15 ∨ a.withinCourtDirectedAlternativePeriod))

theorem rule28_consequential_adjustment_has_fifteen_day_or_court_period
    (a : Rule28ConsequentialAdjustment)
    (h : ValidRule28ConsequentialAdjustment a)
    (hadjusted : a.consequentialAdjustmentMade) :
    a.daysAfterEffectuation ≤ 15 ∨ a.withinCourtDirectedAlternativePeriod :=
  (h hadjusted).2

/-! ### Rule 29: independent grounds for closure and set-down notice -/

inductive Rule29ClosureGround
  | joinedIssueWithoutNewMatterOrFurtherPleading
  | lastPleadingPeriodExpiredWithoutPleading
  | writtenAgreementFiledWithRegistrar
  | courtDeclaresClosedOnApplication
  deriving DecidableEq, Repr

structure Rule29TrialAllocationNotice where
  registrarInformedAllParties : Prop
  applicantDeliveredNoticeToOtherParties : Prop
  daysAfterRegistrarNotification : Nat

def ValidRule29TrialAllocationNotice (n : Rule29TrialAllocationNotice) : Prop :=
  n.registrarInformedAllParties →
    (n.applicantDeliveredNoticeToOtherParties →
      n.daysAfterRegistrarNotification ≤ 10)

theorem rule29_applicant_notice_due_within_ten_days_of_allocation_notification
    (n : Rule29TrialAllocationNotice)
    (h : ValidRule29TrialAllocationNotice n)
    (hregistrar : n.registrarInformedAllParties)
    (hdelivered : n.applicantDeliveredNoticeToOtherParties) :
    n.daysAfterRegistrarNotification ≤ 10 :=
  (h hregistrar hdelivered)


/-! ## Integrated settlement, disclosure and evidence models — Rules 34, 34A, 35 and 36

The following models make selected operative deadlines, confidentiality rules,
eligibility conditions and procedural consequences executable. They use only
the supplied Uniform Rules consolidation as their normative source.
-/

/-! ### Rule 34: offers, acceptance, enforcement and confidentiality -/

structure Rule34OfferAcceptance where
  offerNoticeReceived : Prop
  accepted : Prop
  daysAfterReceipt : Nat
  writtenConsentAfterFifteenDays : Prop
  courtOrderAfterFifteenDays : Prop

def Rule34AcceptanceInTime (a : Rule34OfferAcceptance) : Prop :=
  a.accepted →
    (a.offerNoticeReceived ∧
      (a.daysAfterReceipt ≤ 15 ∨ a.writtenConsentAfterFifteenDays ∨
        a.courtOrderAfterFifteenDays))

theorem rule34_acceptance_after_fifteen_days_requires_consent_or_order
    (a : Rule34OfferAcceptance)
    (h : Rule34AcceptanceInTime a)
    (haccepted : a.accepted)
    (hlate : 15 < a.daysAfterReceipt) :
    a.writtenConsentAfterFifteenDays ∨ a.courtOrderAfterFifteenDays := by
  have hvalid := h haccepted
  rcases hvalid with ⟨_, hdays | hconsent | horder⟩
  · omega
  · exact Or.inl hconsent
  · exact Or.inr horder

structure Rule34Enforcement where
  acceptanceNoticeDelivered : Prop
  paymentOrPerformanceNotMade : Prop
  daysAfterAcceptanceNotice : Nat
  fiveDayWrittenNoticeGiven : Prop
  applicationForJudgment : Prop

def Rule34EnforcementAvailable (e : Rule34Enforcement) : Prop :=
  e.applicationForJudgment →
    (e.acceptanceNoticeDelivered ∧ e.paymentOrPerformanceNotMade ∧
      10 ≤ e.daysAfterAcceptanceNotice ∧ e.fiveDayWrittenNoticeGiven)

theorem rule34_enforcement_requires_default_and_five_day_notice
    (e : Rule34Enforcement)
    (h : Rule34EnforcementAvailable e)
    (happly : e.applicationForJudgment) :
    e.paymentOrPerformanceNotMade ∧ 10 ≤ e.daysAfterAcceptanceNotice ∧
      e.fiveDayWrittenNoticeGiven := by
  have hv := h happly
  exact ⟨hv.2.1, hv.2.2.1, hv.2.2.2⟩

structure Rule34WithoutPrejudiceDisclosure where
  offerMadeWithoutPrejudice : Prop
  judgmentGiven : Prop
  disclosedToCourt : Prop

def Rule34DisclosurePermitted (d : Rule34WithoutPrejudiceDisclosure) : Prop :=
  d.disclosedToCourt →
    (¬ d.offerMadeWithoutPrejudice ∨ d.judgmentGiven)

theorem rule34_without_prejudice_offer_not_disclosed_before_judgment
    (d : Rule34WithoutPrejudiceDisclosure)
    (h : Rule34DisclosurePermitted d)
    (hwithout : d.offerMadeWithoutPrejudice)
    (hbefore : ¬ d.judgmentGiven) :
    ¬ d.disclosedToCourt := by
  intro hdisclosed
  rcases h hdisclosed with hnot | hafter
  · exact hnot hwithout
  · exact hbefore hafter

structure Rule34OfferCostsReconsideration where
  costsJudgmentGivenInIgnorance : Prop
  offerBroughtToRegistrarInWriting : Prop
  daysAfterJudgment : Nat
  costsReconsidered : Prop

def Rule34OfferCostsReconsiderationCompliant (c : Rule34OfferCostsReconsideration) : Prop :=
  (c.costsJudgmentGivenInIgnorance ∧ c.offerBroughtToRegistrarInWriting ∧
    c.daysAfterJudgment ≤ 5) → c.costsReconsidered

theorem rule34_ignorant_costs_judgment_reconsidered_on_timely_written_notice
    (c : Rule34OfferCostsReconsideration)
    (h : Rule34OfferCostsReconsiderationCompliant c)
    (htrigger : c.costsJudgmentGivenInIgnorance ∧
      c.offerBroughtToRegistrarInWriting ∧ c.daysAfterJudgment ≤ 5) :
    c.costsReconsidered :=
  h htrigger

/-! ### Rule 34A: interim payment gateway and discontinuance -/

structure Rule34AInterimPayment where
  personalInjuryOrDeathDamages : Prop
  noticeToDefendPeriodExpired : Prop
  affidavitStatesAmountAndGrounds : Prop
  documentaryProofAccompaniesAffidavit : Prop
  writtenAdmissionOfLiability : Prop
  judgmentForDamagesToBeDetermined : Prop
  defendantInsuredOrHasMeans : Prop
  courtConsidersPaymentJust : Prop
  amountOrdered : Nat
  reasonableProportionOfLikelyRecovery : Nat

def Rule34AInterimPaymentEligible (p : Rule34AInterimPayment) : Prop :=
  p.personalInjuryOrDeathDamages ∧ p.noticeToDefendPeriodExpired ∧
    p.affidavitStatesAmountAndGrounds ∧ p.documentaryProofAccompaniesAffidavit ∧
    (p.writtenAdmissionOfLiability ∨ p.judgmentForDamagesToBeDetermined) ∧
    p.defendantInsuredOrHasMeans ∧ p.courtConsidersPaymentJust ∧
    p.amountOrdered ≤ p.reasonableProportionOfLikelyRecovery

theorem rule34A_interim_payment_requires_liability_basis_and_means
    (p : Rule34AInterimPayment)
    (h : Rule34AInterimPaymentEligible p) :
    (p.writtenAdmissionOfLiability ∨ p.judgmentForDamagesToBeDetermined) ∧
      p.defendantInsuredOrHasMeans ∧
      p.amountOrdered ≤ p.reasonableProportionOfLikelyRecovery := by
  simp only [Rule34AInterimPaymentEligible] at h
  rcases h with ⟨_, _, _, _, hbasis, hmeans, _, hcap⟩
  exact ⟨hbasis, hmeans, hcap⟩

structure Rule34ADiscontinuance where
  interimPaymentOrOrderExists : Prop
  courtConsentsToDiscontinuance : Prop
  actionDiscontinuedOrClaimWithdrawn : Prop

def Rule34ADiscontinuanceCompliant (d : Rule34ADiscontinuance) : Prop :=
  d.actionDiscontinuedOrClaimWithdrawn →
    (¬ d.interimPaymentOrOrderExists ∨ d.courtConsentsToDiscontinuance)

theorem rule34A_discontinuance_after_interim_payment_requires_court_consent
    (d : Rule34ADiscontinuance)
    (h : Rule34ADiscontinuanceCompliant d)
    (hpayment : d.interimPaymentOrOrderExists)
    (hdiscontinued : d.actionDiscontinuedOrClaimWithdrawn) :
    d.courtConsentsToDiscontinuance := by
  rcases h hdiscontinued with hnone | hconsent
  · exact False.elim (hnone hpayment)
  · exact hconsent

/-! ### Rule 35: discovery, inspection and exclusion -/

structure Rule35DiscoveryNotice where
  pleadingsClosed : Prop
  judgeGrantsLeaveBeforeClose : Prop
  noticeDelivered : Prop
  daysForDiscovery : Nat

def Rule35DiscoveryNoticeCompliant (d : Rule35DiscoveryNotice) : Prop :=
  d.noticeDelivered →
    ((d.pleadingsClosed ∨ d.judgeGrantsLeaveBeforeClose) ∧
      d.daysForDiscovery ≤ 20)

theorem rule35_discovery_before_close_requires_judicial_leave
    (d : Rule35DiscoveryNotice)
    (h : Rule35DiscoveryNoticeCompliant d)
    (hnotice : d.noticeDelivered)
    (hbefore : ¬ d.pleadingsClosed) :
    d.judgeGrantsLeaveBeforeClose := by
  rcases (h hnotice).1 with hclosed | hleave
  · exact False.elim (hbefore hclosed)
  · exact hleave

structure Rule35InspectionWindowNotice where
  inspectionNoticeDelivered : Prop
  daysToProvideInspectionTime : Nat
  daysToInspection : Nat
  documentsProducedForInspection : Prop

def Rule35InspectionCompliant (i : Rule35InspectionWindowNotice) : Prop :=
  i.inspectionNoticeDelivered →
    (i.daysToProvideInspectionTime ≤ 5 ∧ i.daysToInspection ≤ 5)

theorem rule35_inspection_time_and_inspection_each_have_five_day_limits
    (i : Rule35InspectionWindowNotice)
    (h : Rule35InspectionCompliant i)
    (hnotice : i.inspectionNoticeDelivered) :
    i.daysToProvideInspectionTime ≤ 5 ∧ i.daysToInspection ≤ 5 :=
  h hnotice

structure Rule35UndisclosedDocument where
  partyWasObligedToDisclose : Prop
  documentNotDisclosed : Prop
  partySeeksToUseAtTrial : Prop
  courtGrantsLeave : Prop
  otherPartySeeksToUse : Prop

def Rule35UndisclosedDocumentUseCompliant
    (d : Rule35UndisclosedDocument) : Prop :=
  d.partySeeksToUseAtTrial →
    (¬ (d.partyWasObligedToDisclose ∧ d.documentNotDisclosed) ∨
      d.courtGrantsLeave)

theorem rule35_defaulting_party_needs_leave_to_use_undisclosed_document
    (d : Rule35UndisclosedDocument)
    (h : Rule35UndisclosedDocumentUseCompliant d)
    (hobliged : d.partyWasObligedToDisclose)
    (hnotdisclosed : d.documentNotDisclosed)
    (huse : d.partySeeksToUseAtTrial) :
    d.courtGrantsLeave := by
  rcases h huse with hnotdefault | hleave
  · exact False.elim (hnotdefault ⟨hobliged, hnotdisclosed⟩)
  · exact hleave

inductive Rule35AdmissionResponse
  | admitted
  | noResponseWithinTenDays
  | expresslyNotAdmitted
  deriving DecidableEq, Repr

structure Rule35DocumentAdmission where
  admissionNoticeDelivered : Prop
  daysAfterNotice : Nat
  response : Rule35AdmissionResponse
  documentTreatedAsAdmitted : Prop
  noticeGiverMayProduceWithoutFurtherProof : Prop
  documentMustBeProvedAtHearing : Prop
  courtMayOrderCostsOfProofAgainstRecipient : Prop

def Rule35DocumentAdmissionEffect (a : Rule35DocumentAdmission) : Prop :=
  a.admissionNoticeDelivered →
    match a.response with
    | .admitted =>
        (a.daysAfterNotice ≤ 10 ∧ a.documentTreatedAsAdmitted)
    | .noResponseWithinTenDays =>
        (10 ≤ a.daysAfterNotice ∧ a.noticeGiverMayProduceWithoutFurtherProof)
    | .expresslyNotAdmitted =>
        (a.daysAfterNotice ≤ 10 ∧ a.documentMustBeProvedAtHearing ∧
          a.courtMayOrderCostsOfProofAgainstRecipient)

theorem rule35_silence_after_ten_day_notice_allows_production_without_further_proof
    (a : Rule35DocumentAdmission)
    (h : Rule35DocumentAdmissionEffect a)
    (hnotice : a.admissionNoticeDelivered)
    (hperiod : a.daysAfterNotice = 10)
    (hresponse : a.response = .noResponseWithinTenDays) :
    a.daysAfterNotice = 10 ∧ a.noticeGiverMayProduceWithoutFurtherProof := by
  have h' := h hnotice
  simp [hresponse] at h'
  exact ⟨hperiod, h'.2⟩

theorem rule35_express_non_admission_requires_proof_but_preserves_costs_discretion
    (a : Rule35DocumentAdmission)
    (h : Rule35DocumentAdmissionEffect a)
    (hnotice : a.admissionNoticeDelivered)
    (hresponse : a.response = .expresslyNotAdmitted) :
    a.daysAfterNotice ≤ 10 ∧ a.documentMustBeProvedAtHearing ∧
      a.courtMayOrderCostsOfProofAgainstRecipient := by
  have h' := h hnotice
  simp [Rule35DocumentAdmissionEffect, hresponse] at h'
  exact ⟨h'.1, h'.2.1, h'.2.2⟩

/-! ### Rule 36: medical examinations, reports and expert evidence -/

structure Rule36DetailedMedicalExaminationNotice where
  examinationNoticeDelivered : Prop
  specifiesNaturePersonPlaceDateAndTime : Prop
  dateAtLeastFifteenDaysAfterNotice : Prop
  advisesOwnMedicalAdviserMayAttend : Prop
  reasonableExpensesTendered : Prop

def Rule36DetailedMedicalNoticeCompliant (n : Rule36DetailedMedicalExaminationNotice) : Prop :=
  n.examinationNoticeDelivered →
    (n.specifiesNaturePersonPlaceDateAndTime ∧
      n.dateAtLeastFifteenDaysAfterNotice ∧
      n.advisesOwnMedicalAdviserMayAttend ∧ n.reasonableExpensesTendered)

theorem rule36_medical_notice_requires_fifteen_day_lead_and_expenses
    (n : Rule36DetailedMedicalExaminationNotice)
    (h : Rule36DetailedMedicalNoticeCompliant n)
    (hnotice : n.examinationNoticeDelivered) :
    n.dateAtLeastFifteenDaysAfterNotice ∧ n.reasonableExpensesTendered :=
  ⟨(h hnotice).2.1, (h hnotice).2.2.2⟩

structure Rule36MedicalObjection where
  noticeReceived : Prop
  objectionDelivered : Prop
  daysAfterNotice : Nat
  groundsAndNatureStated : Prop

def Rule36MedicalObjectionCompliant (o : Rule36MedicalObjection) : Prop :=
  o.objectionDelivered →
    (o.noticeReceived ∧ o.daysAfterNotice ≤ 5 ∧ o.groundsAndNatureStated)

theorem rule36_medical_objection_has_five_day_period
    (o : Rule36MedicalObjection)
    (h : Rule36MedicalObjectionCompliant o)
    (hobjection : o.objectionDelivered) :
    o.daysAfterNotice ≤ 5 :=
  (h hobjection).2.1

structure Rule36MedicalReport where
  examinationConducted : Prop
  reportDelivered : Prop
  monthsAfterExamination : Nat
  judgeDirectedAlternativePeriod : Prop
  otherPartiesNotifiedOfReport : Prop
  daysAfterReceiptToNotify : Nat

def Rule36MedicalReportCompliant (r : Rule36MedicalReport) : Prop :=
  r.reportDelivered →
    (r.examinationConducted ∧
      (r.monthsAfterExamination ≤ 2 ∨ r.judgeDirectedAlternativePeriod) ∧
      (r.otherPartiesNotifiedOfReport → r.daysAfterReceiptToNotify ≤ 5))

theorem rule36_report_due_within_two_months_unless_alternative_directed
    (r : Rule36MedicalReport)
    (h : Rule36MedicalReportCompliant r)
    (hreport : r.reportDelivered) :
    r.monthsAfterExamination ≤ 2 ∨ r.judgeDirectedAlternativePeriod :=
  (h hreport).2.1

structure Rule36ExpertEvidenceNotice where
  pleadingsClosed : Prop
  plaintiffCallsExpert : Prop
  defendantCallsExpert : Prop
  daysToNoticeAfterClose : Nat
  noticeDelivered : Prop
  daysToSummaryAfterClose : Nat
  summaryDelivered : Prop
  beforeFirstCaseManagementConferenceOrDirected : Prop
  courtLeaveOrAllPartyConsent : Prop

def Rule36ExpertEvidenceCompliant (e : Rule36ExpertEvidenceNotice) : Prop :=
  e.noticeDelivered →
    (e.pleadingsClosed ∧
      ((e.plaintiffCallsExpert ∧ e.daysToNoticeAfterClose ≤ 30 ∧
          e.daysToSummaryAfterClose ≤ 90) ∨
       (e.defendantCallsExpert ∧ e.daysToNoticeAfterClose ≤ 60 ∧
          e.daysToSummaryAfterClose ≤ 120) ∨
       e.courtLeaveOrAllPartyConsent) ∧
      e.summaryDelivered ∧ e.beforeFirstCaseManagementConferenceOrDirected)

theorem rule36_plaintiff_expert_notice_and_summary_deadlines
    (e : Rule36ExpertEvidenceNotice)
    (h : Rule36ExpertEvidenceCompliant e)
    (hnotice : e.noticeDelivered)
    (hnotdefendant : ¬ e.defendantCallsExpert)
    (hnoleave : ¬ e.courtLeaveOrAllPartyConsent) :
    e.daysToNoticeAfterClose ≤ 30 ∧ e.daysToSummaryAfterClose ≤ 90 := by
  rcases (h hnotice).2.1 with ⟨hp, hn, hs⟩ | ⟨hd, hn, hs⟩ | hl
  · exact ⟨hn, hs⟩
  · exact False.elim (hnotdefendant hd)
  · exact False.elim (hnoleave hl)

structure Rule36JointExpertMinute where
  reportsOfSameExpertiseFiled : Prop
  jointMinuteFiled : Prop
  daysAfterLastReport : Nat

def Rule36JointExpertMinuteDeadlineCompliant (m : Rule36JointExpertMinute) : Prop :=
  m.jointMinuteFiled →
    (m.reportsOfSameExpertiseFiled ∧ m.daysAfterLastReport ≤ 20)

theorem rule36_joint_expert_minute_due_within_twenty_days
    (m : Rule36JointExpertMinute)
    (h : Rule36JointExpertMinuteDeadlineCompliant m)
    (hfiled : m.jointMinuteFiled) :
    m.daysAfterLastReport ≤ 20 :=
  (h hfiled).2

inductive Rule36PlanResponse
  | admitted
  | noResponseWithinTenDays
  | expresslyNotAdmitted
  deriving DecidableEq, Repr

structure Rule36PlanAdmission where
  pleadingsClosed : Prop
  daysAfterCloseToNotice : Nat
  noticeDelivered : Prop
  inspectionOffered : Prop
  daysAfterNoticeToAdmit : Nat
  response : Rule36PlanResponse
  planTreatedAsAdmitted : Prop
  admissibleOnMereProduction : Prop
  mayBeProvedAtHearing : Prop
  courtMayOrderCostsOfProofAgainstRecipient : Prop

def Rule36PlanAdmissionEffect (p : Rule36PlanAdmission) : Prop :=
  p.noticeDelivered →
    (p.pleadingsClosed ∧ p.daysAfterCloseToNotice ≤ 60 ∧ p.inspectionOffered ∧
      match p.response with
      | .admitted =>
          (p.daysAfterNoticeToAdmit ≤ 10 ∧ p.planTreatedAsAdmitted)
      | .noResponseWithinTenDays =>
          (10 ≤ p.daysAfterNoticeToAdmit ∧ p.admissibleOnMereProduction)
      | .expresslyNotAdmitted =>
          (p.daysAfterNoticeToAdmit ≤ 10 ∧ p.mayBeProvedAtHearing ∧
            p.courtMayOrderCostsOfProofAgainstRecipient))

theorem rule36_plan_silence_after_ten_day_notice_admits_on_mere_production
    (p : Rule36PlanAdmission)
    (h : Rule36PlanAdmissionEffect p)
    (hnotice : p.noticeDelivered)
    (hresponse : p.response = .noResponseWithinTenDays) :
    10 ≤ p.daysAfterNoticeToAdmit ∧ p.admissibleOnMereProduction := by
  have h' := h hnotice
  simp [hresponse] at h'
  exact h'.2.2.2

theorem rule36_express_non_admission_allows_proof_and_discretionary_costs
    (p : Rule36PlanAdmission)
    (h : Rule36PlanAdmissionEffect p)
    (hnotice : p.noticeDelivered)
    (hresponse : p.response = .expresslyNotAdmitted) :
    p.daysAfterNoticeToAdmit ≤ 10 ∧ p.mayBeProvedAtHearing ∧
      p.courtMayOrderCostsOfProofAgainstRecipient := by
  have h' := h hnotice
  simp [Rule36PlanAdmissionEffect, hresponse] at h'
  exact h'.2.2.2


/-! ### Rule 30A: notice and ten-day opportunity to cure non-compliance -/

structure Rule30ANonCompliance where
  failureToComplyWithRuleOrRequestOrOrder : Prop
  noticeOfIntentionToApplyDelivered : Prop
  daysAfterNotice : Nat
  defaultRemainsUnremedied : Prop
  applicationOnNotice : Prop
  courtMakesOrder : Prop

def Rule30AApplicationCompliant (n : Rule30ANonCompliance) : Prop :=
  n.applicationOnNotice →
    (n.failureToComplyWithRuleOrRequestOrOrder ∧
      n.noticeOfIntentionToApplyDelivered ∧ n.daysAfterNotice ≥ 10 ∧
      n.defaultRemainsUnremedied)

theorem rule30A_application_requires_notice_and_lapsed_ten_day_cure_period
    (n : Rule30ANonCompliance)
    (h : Rule30AApplicationCompliant n)
    (happly : n.applicationOnNotice) :
    n.noticeOfIntentionToApplyDelivered ∧ n.daysAfterNotice ≥ 10 ∧
      n.defaultRemainsUnremedied := by
  have hv := h happly
  exact ⟨hv.2.1, hv.2.2.1, hv.2.2.2⟩

/-! ### Rule 33: special cases and separation of questions -/

structure Rule33AgreedSpecialCase where
  proceedingsInstituted : Prop
  partiesAgreeInWritingToFacts : Prop
  statementSetsOutQuestionsOfLawAndContentions : Prop
  necessaryDocumentsAnnexed : Prop
  statementProperlySigned : Prop
  hearingSetDown : Prop

def Rule33AgreedSpecialCaseCompliant (s : Rule33AgreedSpecialCase) : Prop :=
  s.hearingSetDown →
    (s.proceedingsInstituted ∧ s.partiesAgreeInWritingToFacts ∧
      s.statementSetsOutQuestionsOfLawAndContentions ∧
      s.necessaryDocumentsAnnexed ∧ s.statementProperlySigned)

theorem rule33_special_case_requires_agreed_facts_and_particularised_legal_questions
    (s : Rule33AgreedSpecialCase)
    (h : Rule33AgreedSpecialCaseCompliant s)
    (hsetdown : s.hearingSetDown) :
    s.partiesAgreeInWritingToFacts ∧
      s.statementSetsOutQuestionsOfLawAndContentions ∧
      s.necessaryDocumentsAnnexed :=
  ⟨(h hsetdown).2.1, (h hsetdown).2.2.1, (h hsetdown).2.2.2.1⟩

structure Rule33SeverableQuestion where
  questionOfLawOrFactIdentified : Prop
  convenientlySeparable : Prop
  courtOrdersSeparateDetermination : Prop
  furtherProceedingsStayedPendingDecision : Prop

def Rule33SeverableQuestionCompliant (q : Rule33SeverableQuestion) : Prop :=
  q.courtOrdersSeparateDetermination →
    (q.questionOfLawOrFactIdentified ∧ q.convenientlySeparable)

theorem rule33_separate_determination_requires_conveniently_separable_question
    (q : Rule33SeverableQuestion)
    (h : Rule33SeverableQuestionCompliant q)
    (hordered : q.courtOrdersSeparateDetermination) :
    q.questionOfLawOrFactIdentified ∧ q.convenientlySeparable :=
  h hordered


/-! ## Rule 35/36 admission-response regression fixtures

These fixtures keep the legally distinct outcomes separate: admission,
silence through the response period, and express non-admission.
-/

example : Rule35DocumentAdmissionEffect
    ({ admissionNoticeDelivered := True
       daysAfterNotice := 10
       response := .noResponseWithinTenDays
       documentTreatedAsAdmitted := False
       noticeGiverMayProduceWithoutFurtherProof := True
       documentMustBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule35DocumentAdmission) := by
  simp [Rule35DocumentAdmissionEffect]

example : ¬ Rule35DocumentAdmissionEffect
    ({ admissionNoticeDelivered := True
       daysAfterNotice := 9
       response := .noResponseWithinTenDays
       documentTreatedAsAdmitted := False
       noticeGiverMayProduceWithoutFurtherProof := True
       documentMustBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule35DocumentAdmission) := by
  simp [Rule35DocumentAdmissionEffect]

example : Rule35DocumentAdmissionEffect
    ({ admissionNoticeDelivered := True
       daysAfterNotice := 10
       response := .expresslyNotAdmitted
       documentTreatedAsAdmitted := False
       noticeGiverMayProduceWithoutFurtherProof := False
       documentMustBeProvedAtHearing := True
       courtMayOrderCostsOfProofAgainstRecipient := True } : Rule35DocumentAdmission) := by
  simp [Rule35DocumentAdmissionEffect]

example : ¬ Rule35DocumentAdmissionEffect
    ({ admissionNoticeDelivered := True
       daysAfterNotice := 10
       response := .expresslyNotAdmitted
       documentTreatedAsAdmitted := False
       noticeGiverMayProduceWithoutFurtherProof := True
       documentMustBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule35DocumentAdmission) := by
  simp [Rule35DocumentAdmissionEffect]

example : Rule36PlanAdmissionEffect
    ({ pleadingsClosed := True
       daysAfterCloseToNotice := 60
       noticeDelivered := True
       inspectionOffered := True
       daysAfterNoticeToAdmit := 10
       response := .noResponseWithinTenDays
       planTreatedAsAdmitted := False
       admissibleOnMereProduction := True
       mayBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule36PlanAdmission) := by
  simp [Rule36PlanAdmissionEffect]

example : ¬ Rule36PlanAdmissionEffect
    ({ pleadingsClosed := True
       daysAfterCloseToNotice := 61
       noticeDelivered := True
       inspectionOffered := True
       daysAfterNoticeToAdmit := 10
       response := .noResponseWithinTenDays
       planTreatedAsAdmitted := False
       admissibleOnMereProduction := True
       mayBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule36PlanAdmission) := by
  simp [Rule36PlanAdmissionEffect]

example : ¬ Rule36PlanAdmissionEffect
    ({ pleadingsClosed := True
       daysAfterCloseToNotice := 60
       noticeDelivered := True
       inspectionOffered := True
       daysAfterNoticeToAdmit := 9
       response := .noResponseWithinTenDays
       planTreatedAsAdmitted := False
       admissibleOnMereProduction := True
       mayBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule36PlanAdmission) := by
  simp [Rule36PlanAdmissionEffect]

example : Rule36PlanAdmissionEffect
    ({ pleadingsClosed := True
       daysAfterCloseToNotice := 60
       noticeDelivered := True
       inspectionOffered := True
       daysAfterNoticeToAdmit := 10
       response := .expresslyNotAdmitted
       planTreatedAsAdmitted := False
       admissibleOnMereProduction := False
       mayBeProvedAtHearing := True
       courtMayOrderCostsOfProofAgainstRecipient := True } : Rule36PlanAdmission) := by
  simp [Rule36PlanAdmissionEffect]

example : ¬ Rule36PlanAdmissionEffect
    ({ pleadingsClosed := True
       daysAfterCloseToNotice := 60
       noticeDelivered := True
       inspectionOffered := True
       daysAfterNoticeToAdmit := 10
       response := .expresslyNotAdmitted
       planTreatedAsAdmitted := False
       admissibleOnMereProduction := True
       mayBeProvedAtHearing := False
       courtMayOrderCostsOfProofAgainstRecipient := False } : Rule36PlanAdmission) := by
  simp [Rule36PlanAdmissionEffect]


/-! ## Rules 34–36 procedural boundary fixtures -/

example : Rule34AcceptanceInTime
    ({ offerNoticeReceived := True
       accepted := True
       daysAfterReceipt := 15
       writtenConsentAfterFifteenDays := False
       courtOrderAfterFifteenDays := False } : Rule34OfferAcceptance) := by
  simp [Rule34AcceptanceInTime]

example : ¬ Rule34AcceptanceInTime
    ({ offerNoticeReceived := True
       accepted := True
       daysAfterReceipt := 16
       writtenConsentAfterFifteenDays := False
       courtOrderAfterFifteenDays := False } : Rule34OfferAcceptance) := by
  simp [Rule34AcceptanceInTime]

example : Rule34AcceptanceInTime
    ({ offerNoticeReceived := True
       accepted := True
       daysAfterReceipt := 16
       writtenConsentAfterFifteenDays := True
       courtOrderAfterFifteenDays := False } : Rule34OfferAcceptance) := by
  simp [Rule34AcceptanceInTime]

example : Rule34EnforcementAvailable
    ({ acceptanceNoticeDelivered := True
       paymentOrPerformanceNotMade := True
       daysAfterAcceptanceNotice := 10
       fiveDayWrittenNoticeGiven := True
       applicationForJudgment := True } : Rule34Enforcement) := by
  simp [Rule34EnforcementAvailable]

example : ¬ Rule34EnforcementAvailable
    ({ acceptanceNoticeDelivered := True
       paymentOrPerformanceNotMade := True
       daysAfterAcceptanceNotice := 10
       fiveDayWrittenNoticeGiven := False
       applicationForJudgment := True } : Rule34Enforcement) := by
  simp [Rule34EnforcementAvailable]

example : Rule34AInterimPaymentEligible
    ({ personalInjuryOrDeathDamages := True
       noticeToDefendPeriodExpired := True
       affidavitStatesAmountAndGrounds := True
       documentaryProofAccompaniesAffidavit := True
       writtenAdmissionOfLiability := True
       judgmentForDamagesToBeDetermined := False
       defendantInsuredOrHasMeans := True
       courtConsidersPaymentJust := True
       amountOrdered := 80
       reasonableProportionOfLikelyRecovery := 100 } : Rule34AInterimPayment) := by
  simp [Rule34AInterimPaymentEligible]

example : ¬ Rule34AInterimPaymentEligible
    ({ personalInjuryOrDeathDamages := True
       noticeToDefendPeriodExpired := True
       affidavitStatesAmountAndGrounds := True
       documentaryProofAccompaniesAffidavit := True
       writtenAdmissionOfLiability := True
       judgmentForDamagesToBeDetermined := False
       defendantInsuredOrHasMeans := False
       courtConsidersPaymentJust := True
       amountOrdered := 80
       reasonableProportionOfLikelyRecovery := 100 } : Rule34AInterimPayment) := by
  simp [Rule34AInterimPaymentEligible]

example : ¬ Rule34ADiscontinuanceCompliant
    ({ interimPaymentOrOrderExists := True
       courtConsentsToDiscontinuance := False
       actionDiscontinuedOrClaimWithdrawn := True } : Rule34ADiscontinuance) := by
  simp [Rule34ADiscontinuanceCompliant]

example : Rule35DiscoveryNoticeCompliant
    ({ pleadingsClosed := True
       judgeGrantsLeaveBeforeClose := False
       noticeDelivered := True
       daysForDiscovery := 20 } : Rule35DiscoveryNotice) := by
  simp [Rule35DiscoveryNoticeCompliant]

example : ¬ Rule35DiscoveryNoticeCompliant
    ({ pleadingsClosed := True
       judgeGrantsLeaveBeforeClose := False
       noticeDelivered := True
       daysForDiscovery := 21 } : Rule35DiscoveryNotice) := by
  simp [Rule35DiscoveryNoticeCompliant]

example : ¬ Rule35DiscoveryNoticeCompliant
    ({ pleadingsClosed := False
       judgeGrantsLeaveBeforeClose := False
       noticeDelivered := True
       daysForDiscovery := 20 } : Rule35DiscoveryNotice) := by
  simp [Rule35DiscoveryNoticeCompliant]

example : Rule36DetailedMedicalNoticeCompliant
    ({ examinationNoticeDelivered := True
       specifiesNaturePersonPlaceDateAndTime := True
       dateAtLeastFifteenDaysAfterNotice := True
       advisesOwnMedicalAdviserMayAttend := True
       reasonableExpensesTendered := True } : Rule36DetailedMedicalExaminationNotice) := by
  simp [Rule36DetailedMedicalNoticeCompliant]

example : ¬ Rule36DetailedMedicalNoticeCompliant
    ({ examinationNoticeDelivered := True
       specifiesNaturePersonPlaceDateAndTime := True
       dateAtLeastFifteenDaysAfterNotice := False
       advisesOwnMedicalAdviserMayAttend := True
       reasonableExpensesTendered := True } : Rule36DetailedMedicalExaminationNotice) := by
  simp [Rule36DetailedMedicalNoticeCompliant]

example : Rule36MedicalObjectionCompliant
    ({ noticeReceived := True
       objectionDelivered := True
       daysAfterNotice := 5
       groundsAndNatureStated := True } : Rule36MedicalObjection) := by
  simp [Rule36MedicalObjectionCompliant]

example : ¬ Rule36MedicalObjectionCompliant
    ({ noticeReceived := True
       objectionDelivered := True
       daysAfterNotice := 6
       groundsAndNatureStated := True } : Rule36MedicalObjection) := by
  simp [Rule36MedicalObjectionCompliant]

example : Rule36ExpertEvidenceCompliant
    ({ pleadingsClosed := True
       plaintiffCallsExpert := True
       defendantCallsExpert := False
       daysToNoticeAfterClose := 30
       noticeDelivered := True
       daysToSummaryAfterClose := 90
       summaryDelivered := True
       beforeFirstCaseManagementConferenceOrDirected := True
       courtLeaveOrAllPartyConsent := False } : Rule36ExpertEvidenceNotice) := by
  simp [Rule36ExpertEvidenceCompliant]

example : ¬ Rule36ExpertEvidenceCompliant
    ({ pleadingsClosed := True
       plaintiffCallsExpert := True
       defendantCallsExpert := False
       daysToNoticeAfterClose := 31
       noticeDelivered := True
       daysToSummaryAfterClose := 90
       summaryDelivered := True
       beforeFirstCaseManagementConferenceOrDirected := True
       courtLeaveOrAllPartyConsent := False } : Rule36ExpertEvidenceNotice) := by
  simp [Rule36ExpertEvidenceCompliant]

example : Rule36ExpertEvidenceCompliant
    ({ pleadingsClosed := True
       plaintiffCallsExpert := False
       defendantCallsExpert := True
       daysToNoticeAfterClose := 60
       noticeDelivered := True
       daysToSummaryAfterClose := 120
       summaryDelivered := True
       beforeFirstCaseManagementConferenceOrDirected := True
       courtLeaveOrAllPartyConsent := False } : Rule36ExpertEvidenceNotice) := by
  simp [Rule36ExpertEvidenceCompliant]

example : Rule36JointExpertMinuteDeadlineCompliant
    ({ reportsOfSameExpertiseFiled := True
       jointMinuteFiled := True
       daysAfterLastReport := 20 } : Rule36JointExpertMinute) := by
  simp [Rule36JointExpertMinuteDeadlineCompliant]

example : ¬ Rule36JointExpertMinuteDeadlineCompliant
    ({ reportsOfSameExpertiseFiled := True
       jointMinuteFiled := True
       daysAfterLastReport := 21 } : Rule36JointExpertMinute) := by
  simp [Rule36JointExpertMinuteDeadlineCompliant]

end SouthAfricanUniformRules
