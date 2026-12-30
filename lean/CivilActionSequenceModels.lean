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
  partyLitigatingInPerson : Prop
  requestSignedByAdvocateAndAttorney : Prop
  requestSignedByQualifyingAttorneyAlone : Prop
  replySignedByAdvocateAndAttorney : Prop
  replySignedByQualifyingAttorneyAlone : Prop
  failureToDeliverTimeouslyOrSufficiently : Prop
  applicationForDeliveryOrder : Prop
  applicationForDismissalOrStrikeOut : Prop
  courtMakesAppropriateOrder : Prop
  trialConcluded : Prop
  requestOrReplyUnnecessary : Prop
  costsDisallowed : Prop
  courtOrdersWastedCosts : Prop

def LegacyRule21SignatureCompliant (p : FurtherParticularsRequest) : Prop :=
  p.partyLitigatingInPerson ∨
    ((p.requestSignedByAdvocateAndAttorney ∨ p.requestSignedByQualifyingAttorneyAlone) ∧
      (¬ p.replyDelivered ∨ p.replySignedByAdvocateAndAttorney ∨
        p.replySignedByQualifyingAttorneyAlone))

def Rule21CourtRemedyAvailable (p : FurtherParticularsRequest) : Prop :=
  p.failureToDeliverTimeouslyOrSufficiently ∧
    (p.applicationForDeliveryOrder ∨ p.applicationForDismissalOrStrikeOut)

def LegacyRule21CourtOrderCompliant (p : FurtherParticularsRequest) : Prop :=
  p.courtMakesAppropriateOrder → Rule21CourtRemedyAvailable p

def LegacyRule21CostsReviewCompliant (p : FurtherParticularsRequest) : Prop :=
  (p.trialConcluded ∧ p.requestOrReplyUnnecessary) → p.costsDisallowed

def LegacyRule21WastedCostsNormativeForce : NormativeForce := .discretionary

theorem legacy_rule21_wasted_costs_power_is_discretionary :
    LegacyRule21WastedCostsNormativeForce = .discretionary := rfl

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

end SouthAfricanUniformRules
