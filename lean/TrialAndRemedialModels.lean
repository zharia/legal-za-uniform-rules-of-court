import CivilActionSequenceModels

/-!
# Trial, settlement, evidence and remedial models

Source: selected operative provisions of Rules 33, 34, 34A, 37B, 38A and
42–44 in the 4 July 2025 consolidation baseline, together with the separately
versioned 2026 Rule 49(13) overlay. These are partial models, not exhaustive
implementations of the named Rules.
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

/-- Convenience of separate determination is the threshold for the Rule 33(4)
    power; it does not make exercise of that discretion automatic. -/
def Rule33SeparateIssuePower (s : SeparateIssueOrder) : Prop :=
  s.issueCanConvenientlyBeDecidedSeparately

def Rule33SeparateIssueOrderMade (s : SeparateIssueOrder) : Prop :=
  Rule33SeparateIssuePower s ∧ s.courtOrdersSeparateDetermination

/-- Negative boundary: a convenient issue gives the court power to separate
    it, but does not itself prove that the court exercised that discretion. -/
theorem rule33_separate_issue_power_does_not_compel_order :
    ∃ s : SeparateIssueOrder,
      Rule33SeparateIssuePower s ∧ ¬ s.courtOrdersSeparateDetermination := by
  refine ⟨⟨True, False, False⟩, ?_⟩
  exact ⟨True.intro, id⟩


structure Rule33SpecialCaseSignatures where
  eachRepresentedPartyHasAdvocateSignature : Prop
  eachRepresentedPartyHasAttorneySignature : Prop
  eachSelfRepresentedPartySignedPersonally : Prop
  allPartiesRepresentedOrSelfRepresented : Prop

def ValidRule33SpecialCaseSignatures (s : Rule33SpecialCaseSignatures) : Prop :=
  s.allPartiesRepresentedOrSelfRepresented ∧
  (s.eachRepresentedPartyHasAdvocateSignature ∧
    s.eachRepresentedPartyHasAttorneySignature ∧
    s.eachSelfRepresentedPartySignedPersonally)

structure Rule33SpecialCaseSetDown where
  setDownForHearing : Prop
  trialProcedureConvenient : Bool
  opposedApplicationProcedureConvenient : Bool
  oneConvenientProcedureSelected : Prop

def ValidRule33SpecialCaseSetDown (s : Rule33SpecialCaseSetDown) : Prop :=
  s.setDownForHearing ∧
  (s.trialProcedureConvenient ∨ s.opposedApplicationProcedureConvenient) ∧
  s.oneConvenientProcedureSelected

structure Rule33ProtectedPartyVerification where
  minorOrPersonOfUnsoundMindIsParty : Prop
  courtRequiresProofOfTruth : Prop
  proofOfTruthProvided : Prop

def Rule33CourtMayRequireProtectedPartyProof
    (v : Rule33ProtectedPartyVerification) : Prop :=
  v.minorOrPersonOfUnsoundMindIsParty


def ValidRule33ProtectedPartyProof
    (v : Rule33ProtectedPartyVerification) : Prop :=
  v.courtRequiresProofOfTruth → v.proofOfTruthProvided

structure Rule33SpecialCaseHearing where
  partiesAndCourtMayReferToWholeDocuments : Prop
  necessaryDocumentsAnnexed : Prop
  courtMayDrawFactOrLawInferences : Prop
  factsAndDocumentsTreatedAsIfProvedAtTrial : Prop

def ValidRule33SpecialCaseHearing (h : Rule33SpecialCaseHearing) : Prop :=
  (h.partiesAndCourtMayReferToWholeDocuments →
    h.necessaryDocumentsAnnexed) ∧
  (h.courtMayDrawFactOrLawInferences →
    (h.necessaryDocumentsAnnexed ∧
      h.factsAndDocumentsTreatedAsIfProvedAtTrial))

structure Rule33SeparateIssueOrder where
  pendingAction : Prop
  questionOfLawOrFactIdentified : Prop
  courtActsMeroMotu : Prop
  partyAppliesForSeparateDecision : Prop
  issueConvenientlySeparable : Prop
  courtOrdersSeparateDetermination : Prop
  furtherProceedingsStayed : Prop

def Rule33CourtMayOrderSeparateIssue (s : Rule33SeparateIssueOrder) : Prop :=
  s.pendingAction ∧ s.questionOfLawOrFactIdentified ∧
  s.issueConvenientlySeparable ∧
  (s.courtActsMeroMotu ∨ s.partyAppliesForSeparateDecision)


def Rule33CourtMustOrderSeparateIssueOnApplication
    (s : Rule33SeparateIssueOrder) : Prop :=
  s.partyAppliesForSeparateDecision ∧ s.pendingAction ∧
  s.questionOfLawOrFactIdentified ∧ s.issueConvenientlySeparable →
    s.courtOrdersSeparateDetermination

def Rule33StayRequiresSeparateCourtDirection (s : Rule33SeparateIssueOrder) : Prop :=
  s.furtherProceedingsStayed → s.courtOrdersSeparateDetermination

structure Rule33PostDecisionDirections where
  courtHasDecidedSeparatedQuestion : Prop
  courtMayGiveAppropriateJudgment : Prop
  courtMayDirectHearingOfRemainingIssues : Prop

def Rule33PostDecisionPowersAvailable
    (d : Rule33PostDecisionDirections) : Prop :=
  d.courtHasDecidedSeparatedQuestion ∧
  d.courtMayGiveAppropriateJudgment ∧
  d.courtMayDirectHearingOfRemainingIssues

structure Rule33AgreedFactsPointOfLaw where
  disputeIsQuestionOfLaw : Prop
  partiesAgreeOnFacts : Prop
  factsAdmittedAndRecordedAtTrial : Prop

def Rule33MayGiveJudgmentWithoutEvidence
    (p : Rule33AgreedFactsPointOfLaw) : Prop :=
  p.disputeIsQuestionOfLaw ∧ p.partiesAgreeOnFacts ∧
    p.factsAdmittedAndRecordedAtTrial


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


inductive Rule34OfferCharacter
  | unconditional
  | withoutPrejudice
  deriving DecidableEq, Repr

structure Rule34MoneyOffer where
  actionClaimsMoney : Prop
  writtenOffer : Prop
  offerCharacter : Rule34OfferCharacter
  signedByDefendant : Prop
  signedByAttorneyAuthorisedInWriting : Prop

def ValidRule34MoneyOffer (o : Rule34MoneyOffer) : Prop :=
  o.actionClaimsMoney ∧ o.writtenOffer ∧
  (o.signedByDefendant ∨ o.signedByAttorneyAuthorisedInWriting)

structure Rule34ActTender where
  plaintiffClaimsPerformanceOfAct : Prop
  tenderMade : Prop
  tenderCharacter : Rule34OfferCharacter
  actMustBePerformedPersonally : Prop
  irrevocablePowerOfAttorneyExecuted : Prop
  powerOfAttorneyDeliveredToRegistrar : Prop

def ValidRule34ActTender (t : Rule34ActTender) : Prop :=
  t.plaintiffClaimsPerformanceOfAct ∧ t.tenderMade ∧
  (t.actMustBePerformedPersonally ∨
    (t.irrevocablePowerOfAttorneyExecuted ∧
      t.powerOfAttorneyDeliveredToRegistrar))

structure Rule34ContributionOffer where
  offerorMayBeOrderedToContribute : Prop
  thirdPartyReliefClaimedUnderRule13 : Prop
  specificSumOrProportionOffered : Prop
  writtenIndemnityGiven : Prop
  indemnityConditionsFullySetOut : Prop

def ValidRule34ContributionOffer (o : Rule34ContributionOffer) : Prop :=
  (o.offerorMayBeOrderedToContribute ∨ o.thirdPartyReliefClaimedUnderRule13) ∧
  (o.specificSumOrProportionOffered ∨
    (o.writtenIndemnityGiven ∧ o.indemnityConditionsFullySetOut))

structure Rule34MultipleDefendantOrThirdPartyOffer where
  offerorIsOneOfSeveralDefendantsOrThirdParty : Prop
  claimBelongsToPlaintiffOrDefendant : Prop
  writtenSettlementOfferMade : Prop
  tenderToPerformClaimedActMade : Prop

def ValidRule34MultipleDefendantOrThirdPartyOffer
    (o : Rule34MultipleDefendantOrThirdPartyOffer) : Prop :=
  o.offerorIsOneOfSeveralDefendantsOrThirdParty ∧
  o.claimBelongsToPlaintiffOrDefendant ∧
  (o.writtenSettlementOfferMade ∨ o.tenderToPerformClaimedActMade)

structure Rule34OfferNotice where
  noticeGivenToAllParties : Prop
  unconditionalOrWithoutPrejudiceSpecified : Prop
  costContributionAndConditionsSpecified : Prop
  claimOnlyOrClaimAndCostsSpecified : Prop
  defendantDisclaimsCostsLiability : Prop
  disclaimerReasonsGiven : Prop

def ValidRule34OfferNotice (n : Rule34OfferNotice) : Prop :=
  n.noticeGivenToAllParties ∧
  n.unconditionalOrWithoutPrejudiceSpecified ∧
  n.costContributionAndConditionsSpecified ∧
  n.claimOnlyOrClaimAndCostsSpecified ∧
  (n.defendantDisclaimsCostsLiability → n.disclaimerReasonsGiven)

def Rule34CostsOnlySetDownAvailable (n : Rule34OfferNotice) : Prop :=
  n.defendantDisclaimsCostsLiability ∧ n.disclaimerReasonsGiven

structure Rule34Acceptance where
  acceptedWithinFifteenDays : Prop
  acceptedAfterFifteenDays : Prop
  writtenConsentForLateAcceptance : Prop
  courtOrderForLateAcceptance : Prop
  fairConditionsImposed : Prop

def ValidRule34Acceptance (a : Rule34Acceptance) : Prop :=
  a.acceptedWithinFifteenDays ∨
    (a.acceptedAfterFifteenDays ∧
      (a.writtenConsentForLateAcceptance ∨
        (a.courtOrderForLateAcceptance ∧ a.fairConditionsImposed)))

structure Rule34RegistrarHandover where
  acceptedTenderIncludesPowerOfAttorney : Prop
  registrarSatisfiedSubrule6Requirements : Prop
  registrarHandsPowerOfAttorneyToPlaintiffOrAttorney : Prop

def ValidRule34RegistrarHandover (h : Rule34RegistrarHandover) : Prop :=
  h.acceptedTenderIncludesPowerOfAttorney ∧
  h.registrarSatisfiedSubrule6Requirements ∧
  h.registrarHandsPowerOfAttorneyToPlaintiffOrAttorney

structure Rule34AcceptedOfferDefault where
  tenDaysAfterAcceptanceNoticeElapsed : Prop
  paymentOrPerformanceFailed : Prop
  fiveDaysWrittenNoticeGiven : Prop
  applicationMadeThroughRegistrarToJudge : Prop
  judgmentUnderOfferOrTenderSought : Prop
  applicationCostsSought : Prop

def MaySeekRule34JudgmentOnDefault (d : Rule34AcceptedOfferDefault) : Prop :=
  d.tenDaysAfterAcceptanceNoticeElapsed ∧ d.paymentOrPerformanceFailed ∧
  d.fiveDaysWrittenNoticeGiven ∧
  d.applicationMadeThroughRegistrarToJudge ∧
  d.judgmentUnderOfferOrTenderSought ∧ d.applicationCostsSought

structure Rule34AlternativeNoticeAddress where
  noticeAddressDiffersFromRule19Address : Prop
  physicalAddressIsNotPostOfficeBoxOrPosteRestante : Prop
  physicalAddressWithinTwentyFiveKilometresOfRegistrar : Prop
  emailAddressAvailable : Prop
  deliveryMadeToPermittedAddress : Prop

def ValidRule34AlternativeNoticeAddress
    (a : Rule34AlternativeNoticeAddress) : Prop :=
  a.noticeAddressDiffersFromRule19Address →
    (a.physicalAddressIsNotPostOfficeBoxOrPosteRestante ∧
      a.physicalAddressWithinTwentyFiveKilometresOfRegistrar ∧
      a.deliveryMadeToPermittedAddress)

structure Rule34CostsApplication where
  acceptedOfferNotInSatisfactionOfClaimAndCosts : Prop
  noticeOfCostsApplicationGiven : Prop
  daysNotice : Nat
  costsOrderSought : Prop

def MayApplyForRule34Costs (c : Rule34CostsApplication) : Prop :=
  c.acceptedOfferNotInSatisfactionOfClaimAndCosts ∧
  c.noticeOfCostsApplicationGiven ∧ c.daysNotice ≥ 5 ∧ c.costsOrderSought

structure Rule34WithoutPrejudiceProtection where
  offerIsWithoutPrejudice : Prop
  disclosedToCourtBeforeJudgment : Prop
  appearsOnRegistrarCaseFileBeforeJudgment : Prop
  disclosedAfterJudgmentForCosts : Prop

def ValidRule34WithoutPrejudiceProtection
    (p : Rule34WithoutPrejudiceProtection) : Prop :=
  p.offerIsWithoutPrejudice →
    (p.disclosedToCourtBeforeJudgment = False ∧
      p.appearsOnRegistrarCaseFileBeforeJudgment = False)

def Rule34PostJudgmentDisclosureForCosts
    (p : Rule34WithoutPrejudiceProtection) : Prop :=
  p.disclosedAfterJudgmentForCosts

structure Rule34CostsReconsideration where
  costsJudgmentGivenInIgnoranceOfOffer : Prop
  writtenNoticeToRegistrar : Prop
  daysAfterJudgment : Nat
  costsReconsideredAfresh : Prop
  courtCostsDiscretionPreserved : Prop

def ValidRule34CostsReconsideration
    (r : Rule34CostsReconsideration) : Prop :=
  r.costsJudgmentGivenInIgnoranceOfOffer ∧ r.writtenNoticeToRegistrar ∧
  r.daysAfterJudgment ≤ 5 ∧ r.costsReconsideredAfresh ∧
  r.courtCostsDiscretionPreserved

structure Rule34ImproperDisclosure where
  disclosedToJudgeOrCourtBeforeJudgment : Prop
  disclosureContraryToRule : Prop
  partyLiableForCostsDespiteSuccess : Prop

def Rule34ImproperDisclosureCostConsequence
    (d : Rule34ImproperDisclosure) : Prop :=
  d.disclosedToJudgeOrCourtBeforeJudgment ∧ d.disclosureContraryToRule →
    d.partyLiableForCostsDespiteSuccess

inductive Rule34ExtendedApplication
  | motionProceedings
  | claimInReconvention
  | rule13ThirdPartyRelief
  deriving DecidableEq, Repr


/-! Rule 34(14): apply the same operative offer, notice, acceptance,
    performance, address, costs and confidentiality safeguards when relief
    is claimed on motion, in reconvention or under Rule 13. The selected
    context is explicit; the common Rule 34 contract is not weakened. -/

structure Rule34ExtendedApplicationFacts where
  context : Rule34ExtendedApplication
  motionProceedingsReliefClaimed : Prop
  reconventionReliefClaimed : Prop
  rule13ThirdPartyReliefClaimed : Prop
  safeguards : Rule34ComprehensiveSafeguards

def Rule34ExtendedApplicationCompliant
    (e : Rule34ExtendedApplicationFacts) : Prop :=
  (match e.context with
    | .motionProceedings => e.motionProceedingsReliefClaimed
    | .claimInReconvention => e.reconventionReliefClaimed
    | .rule13ThirdPartyRelief => e.rule13ThirdPartyReliefClaimed) ∧
  e.safeguards.motionOrReconventionOrRule13Relief ∧
  Rule34ComprehensiveSafeguardsCompliant e.safeguards

theorem rule34_extended_application_requires_the_selected_relief_context
    (e : Rule34ExtendedApplicationFacts)
    (h : Rule34ExtendedApplicationCompliant e) :
    match e.context with
    | .motionProceedings => e.motionProceedingsReliefClaimed
    | .claimInReconvention => e.reconventionReliefClaimed
    | .rule13ThirdPartyRelief => e.rule13ThirdPartyReliefClaimed :=
  h.1

theorem rule34_extended_application_inherits_the_comprehensive_rule34_safeguards
    (e : Rule34ExtendedApplicationFacts)
    (h : Rule34ExtendedApplicationCompliant e) :
    Rule34ComprehensiveSafeguardsCompliant e.safeguards :=
  h.2.2

theorem rule34_extended_application_requires_rule34_context_marker
    (e : Rule34ExtendedApplicationFacts)
    (h : Rule34ExtendedApplicationCompliant e) :
    e.safeguards.motionOrReconventionOrRule13Relief :=
  h.2.1

def rule34ExtendedApplicationValidSafeguards : Rule34ComprehensiveSafeguards :=
  { noticeGivenToAllParties := True
    noticeStatesUnconditionalOrWithoutPrejudice := True
    noticeStatesAllOrPartCostsOfferAndConditions := True
    noticeStatesClaimAndCostsOrClaimOnly := True
    costsDisclaimerMade := False
    reasonsForCostsDisclaimerGiven := False
    actionSetDownOnCostsAlone := False
    accepted := False
    daysFromReceiptOfNoticeToAcceptance := 0
    lateAcceptanceWrittenConsentOrCourtOrder := False
    lateAcceptanceConditionsFair := False
    registrarSatisfiedAcceptanceRequirements := False
    registrarHandsOverPowerOfAttorney := False
    failureToPayOrPerformWithinTenDaysAfterAcceptanceNotice := False
    fiveDaysWrittenEnforcementNotice := False
    applicationThroughRegistrarToJudge := False
    applicationIncludesCosts := False
    alternativeNoticeAddressUsed := False
    alternativeAddressNotPostOfficeBoxOrPosteRestante := False
    alternativeAddressWithinTwentyFiveKilometresOfRegistrar := False
    emailAddressAvailable := False
    emailAddressProvided := False
    noticeDeliveredAtEitherPermittedAddress := False
    acceptedOfferNotInSatisfactionOfClaimAndCosts := False
    fiveDaysNoticeBeforeCostsOnlyApplication := False
    costsOnlyApplicationMade := False
    withoutPrejudice := False
    judgmentGiven := False
    offerDisclosedBeforeJudgment := False
    registrarFileContainsWithoutPrejudiceReference := False
    offerBroughtToCourtAfterJudgmentForCosts := False
    costsJudgmentGivenInIgnoranceOfOffer := False
    writtenNoticeToRegistrarWithinFiveDaysOfCostsJudgment := False
    costsQuestionReconsidered := False
    courtCostsDiscretionPreserved := False
    improperDisclosureToJudgeOrCourt := False
    adverseCostsEvenIfDiscloserSuccessful := False
    motionOrReconventionOrRule13Relief := True }

example : Rule34ExtendedApplicationCompliant
    { context := .motionProceedings
      motionProceedingsReliefClaimed := True
      reconventionReliefClaimed := False
      rule13ThirdPartyReliefClaimed := False
      safeguards := rule34ExtendedApplicationValidSafeguards } := by
  simp [Rule34ExtendedApplicationCompliant,
    Rule34ComprehensiveSafeguardsCompliant,
    rule34ExtendedApplicationValidSafeguards]

example : Rule34ExtendedApplicationCompliant
    { context := .claimInReconvention
      motionProceedingsReliefClaimed := False
      reconventionReliefClaimed := True
      rule13ThirdPartyReliefClaimed := False
      safeguards := rule34ExtendedApplicationValidSafeguards } := by
  simp [Rule34ExtendedApplicationCompliant,
    Rule34ComprehensiveSafeguardsCompliant,
    rule34ExtendedApplicationValidSafeguards]

example : Rule34ExtendedApplicationCompliant
    { context := .rule13ThirdPartyRelief
      motionProceedingsReliefClaimed := False
      reconventionReliefClaimed := False
      rule13ThirdPartyReliefClaimed := True
      safeguards := rule34ExtendedApplicationValidSafeguards } := by
  simp [Rule34ExtendedApplicationCompliant,
    Rule34ComprehensiveSafeguardsCompliant,
    rule34ExtendedApplicationValidSafeguards]

example : ¬ Rule34ExtendedApplicationCompliant
    { context := .motionProceedings
      motionProceedingsReliefClaimed := False
      reconventionReliefClaimed := True
      rule13ThirdPartyReliefClaimed := False
      safeguards := rule34ExtendedApplicationValidSafeguards } := by
  simp [Rule34ExtendedApplicationCompliant,
    rule34ExtendedApplicationValidSafeguards]

example : ¬ Rule34ExtendedApplicationCompliant
    { context := .claimInReconvention
      motionProceedingsReliefClaimed := False
      reconventionReliefClaimed := True
      rule13ThirdPartyReliefClaimed := False
      safeguards := { rule34ExtendedApplicationValidSafeguards with
        motionOrReconventionOrRule13Relief := False } } := by
  simp [Rule34ExtendedApplicationCompliant,
    rule34ExtendedApplicationValidSafeguards]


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

/-- Rule 34A(1)–(2) application gateway: personal-injury/death claim,
    expiry of the notice-to-defend period, affidavit and documentary support. -/
def InterimPaymentThreshold (a : InterimPaymentApplication) : Prop :=
  a.personalInjuryOrDeathDamagesAction ∧
  a.noticeToDefendPeriodExpired ∧
  a.applicationSupportedByAffidavit ∧ a.documentaryProofAttached

/-- An order may be made only if the application and merits gateways are met.
    This implication deliberately does not compel an order when they are met:
    Rule 34A(4) says the court may order payment if it thinks fit. -/
def InterimPaymentMayBeOrdered (a : InterimPaymentApplication)
    (courtOrdersPayment : Prop) : Prop :=
  courtOrdersPayment →
    (InterimPaymentThreshold a ∧
      (a.defendantAdmittedLiabilityInWriting ∨
        a.plaintiffHasJudgmentForDamagesToBeDetermined) ∧
      a.defendantInsuredOrHasMeans ∧
      a.amountIsReasonableProportionOfLikelyRecovery ∧
      a.courtConsidersAmountJust)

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


/-! ## Rule 37B — administrative archiving -/

structure Rule37BArchiveTrigger where
  monthsSinceSummonsIssued : Nat
  writtenApplicationForTrialSetDownMade : Prop
  matterReadyForReferralToRule37ACaseManagement : Prop
  registrarGivesAllPartiesWrittenNotice : Prop
  daysOfNotice : Nat
  extensionApplicationPending : Prop
  pendingApplicationMeetsRule37B2 : Prop
  extensionGranted : Prop
  grantedOrderMeetsRule37B3To5 : Prop
  registrarRemovesFileFromPendingRecordAndArchives : Prop

def ValidRule37BArchiveTrigger (a : Rule37BArchiveTrigger) : Prop :=
  (a.monthsSinceSummonsIssued ≥ 24 ∧
      (¬ a.writtenApplicationForTrialSetDownMade ∨
        ¬ a.matterReadyForReferralToRule37ACaseManagement)) →
    (a.registrarGivesAllPartiesWrittenNotice ∧ a.daysOfNotice ≥ 30 ∧
      ¬ (a.extensionApplicationPending ∧ a.extensionGranted) ∧
      (a.extensionApplicationPending →
        (a.pendingApplicationMeetsRule37B2 ∧
          ¬ a.registrarRemovesFileFromPendingRecordAndArchives)) ∧
      (a.extensionGranted →
        (a.grantedOrderMeetsRule37B3To5 ∧
          ¬ a.registrarRemovesFileFromPendingRecordAndArchives)) ∧
      (¬ a.extensionApplicationPending ∧ ¬ a.extensionGranted →
        a.registrarRemovesFileFromPendingRecordAndArchives))

structure Rule37BExtensionApplication where
  registrarArchiveNoticeReceived : Prop
  applicantIsPartyToCase : Prop
  applicantHasNotTakenStepsInRule37BSubrule1 : Prop
  applicationToJudgeInChambers : Prop
  extensionTimeRequestedToRenderMatterReady : Prop

def ValidRule37BExtensionApplication
    (a : Rule37BExtensionApplication) : Prop :=
  a.applicationToJudgeInChambers →
    (a.registrarArchiveNoticeReceived ∧
      a.applicantIsPartyToCase ∧
      a.applicantHasNotTakenStepsInRule37BSubrule1 ∧
      a.extensionTimeRequestedToRenderMatterReady)

structure Rule37BExtensionOrder where
  judgeGrantsExtension : Prop
  judgeActsInChambers : Prop
  termsAndConditionsForFurtherConductSet : Prop
  costsOrderMadeIfAppropriate : Prop
  timetableIncorporated : Prop
  writtenTrialSetDownApplicationDateSpecified : Prop
  registrarRefersMatterToCaseManagementJudge : Prop
  Rule37AAppliesMutatisMutandis : Prop

def ValidRule37BExtensionOrder (o : Rule37BExtensionOrder) : Prop :=
  o.judgeGrantsExtension →
    (o.judgeActsInChambers ∧
      o.termsAndConditionsForFurtherConductSet ∧
      o.timetableIncorporated ∧
      o.writtenTrialSetDownApplicationDateSpecified ∧
      o.registrarRefersMatterToCaseManagementJudge ∧
      o.Rule37AAppliesMutatisMutandis)


/-! ## Rule 37B(2)–(5) extension validity and archive-suspension regressions -/

namespace SouthAfricanUniformRules

example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := True
       pendingApplicationMeetsRule37B2 := True
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ¬ ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := True
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := True
       grantedOrderMeetsRule37B3To5 := True
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ¬ ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := True
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := True } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ¬ ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := True
       pendingApplicationMeetsRule37B2 := True
       extensionGranted := True
       grantedOrderMeetsRule37B3To5 := True
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]


example : ValidRule37BExtensionApplication
    ({ registrarArchiveNoticeReceived := True
       applicantIsPartyToCase := True
       applicantHasNotTakenStepsInRule37BSubrule1 := True
       applicationToJudgeInChambers := True
       extensionTimeRequestedToRenderMatterReady := True } : Rule37BExtensionApplication) := by
  simp [ValidRule37BExtensionApplication]

example : ¬ ValidRule37BExtensionApplication
    ({ registrarArchiveNoticeReceived := True
       applicantIsPartyToCase := False
       applicantHasNotTakenStepsInRule37BSubrule1 := True
       applicationToJudgeInChambers := True
       extensionTimeRequestedToRenderMatterReady := True } : Rule37BExtensionApplication) := by
  simp [ValidRule37BExtensionApplication]

example : ¬ ValidRule37BExtensionApplication
    ({ registrarArchiveNoticeReceived := False
       applicantIsPartyToCase := True
       applicantHasNotTakenStepsInRule37BSubrule1 := True
       applicationToJudgeInChambers := True
       extensionTimeRequestedToRenderMatterReady := True } : Rule37BExtensionApplication) := by
  simp [ValidRule37BExtensionApplication]

example : ValidRule37BExtensionOrder
    ({ judgeGrantsExtension := True
       judgeActsInChambers := True
       termsAndConditionsForFurtherConductSet := True
       costsOrderMadeIfAppropriate := False
       timetableIncorporated := True
       writtenTrialSetDownApplicationDateSpecified := True
       registrarRefersMatterToCaseManagementJudge := True
       Rule37AAppliesMutatisMutandis := True } : Rule37BExtensionOrder) := by
  simp [ValidRule37BExtensionOrder]

example : ¬ ValidRule37BExtensionOrder
    ({ judgeGrantsExtension := True
       judgeActsInChambers := False
       termsAndConditionsForFurtherConductSet := True
       costsOrderMadeIfAppropriate := False
       timetableIncorporated := True
       writtenTrialSetDownApplicationDateSpecified := True
       registrarRefersMatterToCaseManagementJudge := True
       Rule37AAppliesMutatisMutandis := True } : Rule37BExtensionOrder) := by
  simp [ValidRule37BExtensionOrder]

example : ValidRule37BExtensionOrder
    ({ judgeGrantsExtension := False
       judgeActsInChambers := False
       termsAndConditionsForFurtherConductSet := False
       costsOrderMadeIfAppropriate := False
       timetableIncorporated := False
       writtenTrialSetDownApplicationDateSpecified := False
       registrarRefersMatterToCaseManagementJudge := False
       Rule37AAppliesMutatisMutandis := False } : Rule37BExtensionOrder) := by
  simp [ValidRule37BExtensionOrder]


example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := True
       matterReadyForReferralToRule37ACaseManagement := False
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 30
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := True } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 23
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := False
       registrarGivesAllPartiesWrittenNotice := False
       daysOfNotice := 0
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := True
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := False
       daysOfNotice := 0
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := False } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ¬ ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := True
       daysOfNotice := 29
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := True } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]

example : ¬ ValidRule37BExtensionApplication
    ({ registrarArchiveNoticeReceived := True
       applicantIsPartyToCase := True
       applicantHasNotTakenStepsInRule37BSubrule1 := False
       applicationToJudgeInChambers := True
       extensionTimeRequestedToRenderMatterReady := True } : Rule37BExtensionApplication) := by
  simp [ValidRule37BExtensionApplication]

example : ¬ ValidRule37BExtensionApplication
    ({ registrarArchiveNoticeReceived := True
       applicantIsPartyToCase := True
       applicantHasNotTakenStepsInRule37BSubrule1 := True
       applicationToJudgeInChambers := True
       extensionTimeRequestedToRenderMatterReady := False } : Rule37BExtensionApplication) := by
  simp [ValidRule37BExtensionApplication]

example : ¬ ValidRule37BExtensionOrder
    ({ judgeGrantsExtension := True
       judgeActsInChambers := True
       termsAndConditionsForFurtherConductSet := True
       costsOrderMadeIfAppropriate := False
       timetableIncorporated := False
       writtenTrialSetDownApplicationDateSpecified := True
       registrarRefersMatterToCaseManagementJudge := True
       Rule37AAppliesMutatisMutandis := True } : Rule37BExtensionOrder) := by
  simp [ValidRule37BExtensionOrder]


example : ¬ ValidRule37BArchiveTrigger
    ({ monthsSinceSummonsIssued := 24
       writtenApplicationForTrialSetDownMade := False
       matterReadyForReferralToRule37ACaseManagement := True
       registrarGivesAllPartiesWrittenNotice := False
       daysOfNotice := 30
       extensionApplicationPending := False
       pendingApplicationMeetsRule37B2 := False
       extensionGranted := False
       grantedOrderMeetsRule37B3To5 := False
       registrarRemovesFileFromPendingRecordAndArchives := True } : Rule37BArchiveTrigger) := by
  simp [ValidRule37BArchiveTrigger]



/-! ## Rules 63–66 — authentication, retention, commissioners and writ duration
    Adversarial regression batch. External enactments named by these Rules
    remain opaque dependencies; these witnesses assert only the supplied
    Rule text's own conditions. -/

/- Rule 63(2)–(3): a recognised route is still required to be authenticated
   at the foreign place, signed by the authenticator, and sealed or supported
   by the prescribed no-seal certificate. -/
example : Rule63AuthenticationSufficient
    ({ documentKind := .otherWriting
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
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
       noSealFactCertifiedUnderSignature := True
       courtOrPublicOfficeSatisfiedActuallySigned := False
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := False
       dulySignedAndAttestedByTwoCompetentWitnesses := False } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63AuthenticationSufficient, Rule63RecognisedAuthenticationRoute, Rule63DocumentDefinitionCompliant]

example : ¬ Rule63AuthenticationSufficient
    ({ documentKind := .otherWriting
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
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
       dulySignedAndAttestedByTwoCompetentWitnesses := False } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63AuthenticationSufficient, Rule63RecognisedAuthenticationRoute, Rule63DocumentDefinitionCompliant]

example : ¬ Rule63AuthenticationSufficient
    ({ documentKind := .otherWriting
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
       authenticatedBySouthAfricanDiplomaticOrConsularOfficer := False
       authenticatedByRecognisedUkConsularOfficer := False
       authenticatedByForeignGovernmentAuthority := False
       foreignAuthorisedAuthenticatorCertified := False
       authenticatedByRecognisedForeignNotary := False
       activeServiceAndSADFCommissionedOfficer := False
       apostilleFromHagueConventionState := False
       authenticationAtForeignPlace := True
       authenticatorSignsAuthentication := True
       authenticatorSealAffixed := True
       authenticatorHasNoOfficialSeal := False
       noSealFactCertifiedUnderSignature := False
       courtOrPublicOfficeSatisfiedActuallySigned := True
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := False
       dulySignedAndAttestedByTwoCompetentWitnesses := False } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63AuthenticationSufficient, Rule63RecognisedAuthenticationRoute, Rule63DocumentDefinitionCompliant]

example : Rule63MagistratesPowerOfAttorneyExemption
    ({ documentKind := .powerOfAttorney
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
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
       courtOrPublicOfficeSatisfiedActuallySigned := False
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := True
       dulySignedAndAttestedByTwoCompetentWitnesses := True } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63MagistratesPowerOfAttorneyExemption]

example : ¬ Rule63MagistratesPowerOfAttorneyExemption
    ({ documentKind := .powerOfAttorney
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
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
       courtOrPublicOfficeSatisfiedActuallySigned := False
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := True
       dulySignedAndAttestedByTwoCompetentWitnesses := False } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63MagistratesPowerOfAttorneyExemption]

example : ¬ Rule63MagistratesPowerOfAttorneyExemption
    ({ documentKind := .otherWriting
       purportsMadeBeforeSection8Officer := False
       executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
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
       courtOrPublicOfficeSatisfiedActuallySigned := False
       lesothoBotswanaSwazilandMagistratesCourtPowerOfAttorney := True
       dulySignedAndAttestedByTwoCompetentWitnesses := True } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63MagistratesPowerOfAttorneyExemption]

example : ¬ Rule63CourtOrPublicOfficeAcceptancePower
    ({ documentKind := .affidavit
       purportsMadeBeforeSection8Officer := True
       executedOutsideRepublic := True
       foreignDocumentForUseInRepublic := True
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
       dulySignedAndAttestedByTwoCompetentWitnesses := False } :
       Rule63ForeignDocumentAuthentication) := by
  simp [Rule63CourtOrPublicOfficeAcceptancePower, Rule63DocumentDefinitionCompliant]

/- Rule 64: the three-year threshold and the undisposed/non-withdrawn
   conditions confer a power; they do not compel its exercise. -/
example : Rule64CivilFileDestructionPermitted
    ({ matterNotAdjudicated := True
       matterNotWithdrawn := True
       documentsFiledInRegistrarOfficeRelatingToMatter := True
       threeYearsSinceLastFiledDocument := True
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := True
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
       criminalCaseDisposed := False
       thirtyYearsSinceDisposal := False
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64CivilFileDestructionPermitted, Rule64CivilFileDestructionPower]

example : ¬ Rule64CivilFileDestructionPermitted
    ({ matterNotAdjudicated := True
       matterNotWithdrawn := True
       documentsFiledInRegistrarOfficeRelatingToMatter := True
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := True
       destructionSubjectToArchivesAct := True
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
       criminalCaseDisposed := False
       thirtyYearsSinceDisposal := False
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64CivilFileDestructionPermitted, Rule64CivilFileDestructionPower]

example : ¬ Rule64CivilFileDestructionAuthorised
    ({ matterNotAdjudicated := True
       matterNotWithdrawn := True
       documentsFiledInRegistrarOfficeRelatingToMatter := True
       threeYearsSinceLastFiledDocument := True
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := True
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
       criminalCaseDisposed := False
       thirtyYearsSinceDisposal := False
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64CivilFileDestructionAuthorised, Rule64CivilFileDestructionPower]

example : ¬ Rule64CivilFileDestructionPermitted
    ({ matterNotAdjudicated := True
       matterNotWithdrawn := True
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := True
       registrarAuthorisesDestruction := True
       destructionSubjectToArchivesAct := True
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
       criminalCaseDisposed := False
       thirtyYearsSinceDisposal := False
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64CivilFileDestructionPermitted, Rule64CivilFileDestructionPower]

/- Rule 64A: transfer is mandatory only for the defined criminal-record
   class after disposal and thirty years; the Archives Act remains opaque. -/
example : ¬ Rule64ACriminalRecordTransferDue
    ({ matterNotAdjudicated := False
       matterNotWithdrawn := False
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := False
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := True
       criminalCaseDisposed := True
       thirtyYearsSinceDisposal := True
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64ACriminalRecordTransferDue]

/-- Rule 64A positive boundary: only the defined criminal evidence
    record, after disposal and the full thirty-year period, activates the
    transfer duty. The Archives Act remains an opaque dependency. -/
example : Rule64ACriminalRecordTransferDue
    ({ matterNotAdjudicated := False
       matterNotWithdrawn := False
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := False
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := True
       criminalCaseDisposed := True
       thirtyYearsSinceDisposal := True
       criminalEvidenceRecordTransferredToArchivesDepot := True } :
       Rule64RecordsRetention) := by
  simp [Rule64ACriminalRecordTransferDue]

example : Rule64ACriminalRecordTransferDue
    ({ matterNotAdjudicated := False
       matterNotWithdrawn := False
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := False
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := False
       criminalCaseDisposed := True
       thirtyYearsSinceDisposal := True
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64ACriminalRecordTransferDue]

example : Rule64ACriminalRecordTransferDue
    ({ matterNotAdjudicated := False
       matterNotWithdrawn := False
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := False
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := True
       criminalCaseDisposed := False
       thirtyYearsSinceDisposal := True
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64ACriminalRecordTransferDue]

example : Rule64ACriminalRecordTransferDue
    ({ matterNotAdjudicated := False
       matterNotWithdrawn := False
       documentsFiledInRegistrarOfficeRelatingToMatter := False
       threeYearsSinceLastFiledDocument := False
       registrarAuthorisesDestruction := False
       destructionSubjectToArchivesAct := False
       recordIsMinutesOfEvidenceOrProceedingsInCriminalCase := True
       criminalCaseDisposed := True
       thirtyYearsSinceDisposal := False
       criminalEvidenceRecordTransferredToArchivesDepot := False } :
       Rule64RecordsRetention) := by
  simp [Rule64ACriminalRecordTransferDue]

/- Rule 65: cross-Division appointment effects, registrar transmission
   and the prospective 1 December 2020 residence restriction are linked. -/
example : ¬ Rule65CommissionerEnrolmentCompliant
    ({ appointedByDivisionForAffidavitsOutsideRepublic := True
       becomesCommissionerOfHighCourtByAppointment := True
       entitledToEnrolmentInEveryOtherDivision := True
       eachRegistrarTransmitsItsAppointeesNamesAndAddressesToAllOtherRegistrars := True
       commissionerResidesWithinRepublic := True
       appointmentDate := { year := 2021, month := 1, day := 1 } } :
       Rule65ForeignCommissioner) := by
  simp [Rule65CommissionerEnrolmentCompliant, rule65SubstitutionCommencementDate,
    gregorianOrdinal, validGregorianDate, gregorianLeapYear,
    gregorianDaysInMonth, gregorianDaysBeforeYear, gregorianDaysBeforeMonth]

example : Rule65CommissionerEnrolmentCompliant
    ({ appointedByDivisionForAffidavitsOutsideRepublic := True
       becomesCommissionerOfHighCourtByAppointment := True
       entitledToEnrolmentInEveryOtherDivision := True
       eachRegistrarTransmitsItsAppointeesNamesAndAddressesToAllOtherRegistrars := True
       commissionerResidesWithinRepublic := False
       appointmentDate := { year := 2021, month := 1, day := 1 } } :
       Rule65ForeignCommissioner) := by
  simp [Rule65CommissionerEnrolmentCompliant, rule65SubstitutionCommencementDate,
    gregorianOrdinal, validGregorianDate, gregorianLeapYear,
    gregorianDaysInMonth, gregorianDaysBeforeYear, gregorianDaysBeforeMonth]

/- Rule 66's existing canonical positive/negative witnesses remain in
   the later Rule 66 model block. Its Prescription Act proposition is
   deliberately opaque; no external limitation test is encoded here. -/

end SouthAfricanUniformRules


/-! ## Rule 38A — referral to referee -/

structure RefereeReferral where
  civilProceedings : Prop
  partiesConsent : Prop
  consentWrittenAndSigned : Prop
  refereeFullNameWorkAddressAndExpertiseRecorded : Prop
  hourlyOrDailyRatesAndOtherRemunerationTermsRecorded : Prop
  remunerationRecorded : Prop
  remunerationAgreedBeforeAppointment : Prop
  courtAskedToDetermineRemunerationIfNoAgreement : Prop
  issuesSuccinctlyIdentified : Prop
  documentsAndOtherMaterialIdentified : Prop
  powersSpecified : Prop
  courtConfirmsPowers : Prop
  reportTimeFrameAppropriate : Prop
  reportTimeFrameSpecified : Prop
  originalWrittenConsentProvidedToCourt : Prop
  writtenReasonsForReferralProvided : Prop
  submissionsOnRefereeSuitabilityProvided : Prop
  refereeWrittenConsentProvided : Prop
  refereeAvailabilityAndExpertiseConfirmed : Prop

def ValidRefereeReferral (r : RefereeReferral) : Prop :=
  r.civilProceedings ∧ r.partiesConsent ∧ r.consentWrittenAndSigned ∧
  r.refereeFullNameWorkAddressAndExpertiseRecorded ∧
  r.hourlyOrDailyRatesAndOtherRemunerationTermsRecorded ∧
  r.remunerationRecorded ∧
  (r.remunerationAgreedBeforeAppointment →
    r.hourlyOrDailyRatesAndOtherRemunerationTermsRecorded) ∧
  r.issuesSuccinctlyIdentified ∧
  r.documentsAndOtherMaterialIdentified ∧
  r.powersSpecified ∧ r.courtConfirmsPowers ∧
  (r.reportTimeFrameAppropriate → r.reportTimeFrameSpecified) ∧
  r.originalWrittenConsentProvidedToCourt ∧
  r.writtenReasonsForReferralProvided ∧
  r.submissionsOnRefereeSuitabilityProvided ∧
  r.refereeWrittenConsentProvided ∧
  r.refereeAvailabilityAndExpertiseConfirmed


structure RefereeInvestigationReport where
  refereeAppointedByCourt : Prop
  investigationConductedOnReferredIssues : Prop
  reportSubmittedToCourt : Prop
  reportAddressesEachReferredFactualIssue : Prop
  reportWithinAgreedOrCourtDirectedTimeFrame : Prop

def ValidRefereeInvestigationReport
    (r : RefereeInvestigationReport) : Prop :=
  r.refereeAppointedByCourt →
    (r.investigationConductedOnReferredIssues ∧
      r.reportSubmittedToCourt ∧
      r.reportAddressesEachReferredFactualIssue ∧
      r.reportWithinAgreedOrCourtDirectedTimeFrame)

def CourtMayDetermineRefereeRemuneration
    (r : RefereeReferral) : Prop :=
  ¬ r.remunerationAgreedBeforeAppointment ∧
    r.courtAskedToDetermineRemunerationIfNoAgreement


/-! ## Rule 38 — further production, commission and audiovisual models -/

structure ThingProductionSubpoena where
  thingSpecifiedInSubpoena : Prop
  form16ASubstantiallyFollowed : Prop
  privilegeClaimed : Prop
  daysToNotifyRegistrarOfWhereabouts : Nat
  whereaboutsNotifiedToRegistrar : Prop
  thingMadeAvailableForInspection : Prop
  registrarSetsProtectiveInspectionConditions : Prop
  daysAfterRegistrarNotificationToInformParties : Nat
  allPartiesInformedWhereAndWhen : Prop
  inspectionCopyingOrPhotographyPermittedUnderConditions : Prop
  thingReturnedAfterInspection : Prop

def ValidThingProductionSubpoena (p : ThingProductionSubpoena) : Prop :=
  p.thingSpecifiedInSubpoena ∧ p.form16ASubstantiallyFollowed ∧
  (¬ p.privilegeClaimed →
    (p.daysToNotifyRegistrarOfWhereabouts ≤ 10 ∧
      p.whereaboutsNotifiedToRegistrar ∧
      p.thingMadeAvailableForInspection ∧
      p.registrarSetsProtectiveInspectionConditions ∧
      p.daysAfterRegistrarNotificationToInformParties ≤ 5 ∧
      p.allPartiesInformedWhereAndWhen ∧
      p.inspectionCopyingOrPhotographyPermittedUnderConditions ∧
      p.thingReturnedAfterInspection))

structure CommissionEvidenceOrder where
  applicationOnNotice : Prop
  courtConsidersConvenientOrNecessaryForJustice : Prop
  orderForEvidenceBeforeOrDuringTrial : Prop
  depositionMayBeUsedOnCourtTerms : Prop
  courtLimitsEvidenceUntilCloseOfPleadingsDiscoveryOrParticulars : Prop

def ValidCommissionEvidenceOrder (o : CommissionEvidenceOrder) : Prop :=
  o.applicationOnNotice ∧ o.courtConsidersConvenientOrNecessaryForJustice ∧
  (o.orderForEvidenceBeforeOrDuringTrial →
    o.depositionMayBeUsedOnCourtTerms)

structure CommissionWitnessSubpoena where
  commissionerAppointedByCourt : Prop
  witnessSubpoenaedToAppearBeforeCommissioner : Prop
  subpoenaAsIfAtTrial : Prop

def ValidCommissionWitnessSubpoena (s : CommissionWitnessSubpoena) : Prop :=
  s.witnessSubpoenaedToAppearBeforeCommissioner →
    (s.commissionerAppointedByCourt ∧ s.subpoenaAsIfAtTrial)

structure CommissionerOralEvidenceProcedure where
  courtOrdersInterrogatoriesAndCrossInterrogatories : Prop
  evidenceByInterrogatories : Prop
  otherwiseOralEvidence : Prop
  partiesOrRepresentativesPresent : Prop
  crossExaminationPermitted : Prop
  reExaminationPermitted : Prop

def ValidCommissionerOralEvidenceProcedure
    (p : CommissionerOralEvidenceProcedure) : Prop :=
  (p.courtOrdersInterrogatoriesAndCrossInterrogatories →
    p.evidenceByInterrogatories) ∧
  (¬ p.courtOrdersInterrogatoriesAndCrossInterrogatories →
    (p.otherwiseOralEvidence ∧ p.partiesOrRepresentativesPresent ∧
      p.crossExaminationPermitted ∧ p.reExaminationPermitted))

structure CommissionerAdmissibilityObjection where
  objectionToAdmissibilityRaised : Prop
  commissionerNotesObjection : Prop
  trialCourtDeterminesObjection : Prop

def ValidCommissionerAdmissibilityObjection
    (o : CommissionerAdmissibilityObjection) : Prop :=
  o.objectionToAdmissibilityRaised →
    (o.commissionerNotesObjection ∧ o.trialCourtDeterminesObjection)

structure CommissionEvidenceRecord where
  evidenceRecordedAsIfBeforeCourt : Prop
  transcriptCertifiedByTranscriberAndCommissioner : Prop
  narrativeRecordPermitted : Prop
  recordReturnedToRegistrar : Prop
  commissionerCertificateAuthenticatesRecord : Prop
  recordFormsPartOfCaseRecord : Prop

def ValidCommissionEvidenceRecord (r : CommissionEvidenceRecord) : Prop :=
  r.evidenceRecordedAsIfBeforeCourt ∧
  (r.recordReturnedToRegistrar →
    ((r.narrativeRecordPermitted ∨
        r.transcriptCertifiedByTranscriberAndCommissioner) ∧
      r.commissionerCertificateAuthenticatesRecord ∧
      r.recordFormsPartOfCaseRecord))

structure AudiovisualLinkDefinition where
  audioAndVisualCommunicationEnabled : Prop
  communicationOccursInRealTime : Prop

def ValidAudiovisualLinkDefinition (d : AudiovisualLinkDefinition) : Prop :=
  d.audioAndVisualCommunicationEnabled ∧ d.communicationOccursInRealTime

/-! ## Rule 42 — variation and rescission -/

inductive Rule42Ground
  | erroneousOrderInAbsenceOfAffectedParty
  | ambiguityOrPatentErrorOrOmission
  | commonMistake
  deriving DecidableEq, Repr

structure Rule42Application where
  ground : Rule42Ground
  affectedPartyApplies : Prop
  courtActsMeroMotu : Prop
  applicationNoticeToAllAffectedInterests : Prop
  variationLimitedToAmbiguityErrorOrOmission : Prop
  courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder : Prop

def ValidRule42Application (a : Rule42Application) : Prop :=
  (a.affectedPartyApplies ∨ a.courtActsMeroMotu) ∧
    (a.affectedPartyApplies → a.applicationNoticeToAllAffectedInterests) ∧
    (a.ground = .ambiguityOrPatentErrorOrOmission →
      a.variationLimitedToAmbiguityErrorOrOmission) ∧
    a.courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder

/-! ## Rule 43 — interim matrimonial relief -/

inductive InterimMatrimonialRelief
  | maintenancePendenteLite
  | contributionToMatrimonialActionCosts
  | interimCareOfChild
  | interimContactWithChild
  deriving DecidableEq, Repr

structure Rule43Application where
  reliefType : InterimMatrimonialRelief
  swornStatementDelivered : Prop
  reliefAndGroundsStated : Prop
  noticeSubstantiallyInForm17 : Prop
  statementAndNoticeSignedByApplicantOrAttorney : Prop
  serviceAddressWithinTwentyFiveKilometres : Prop
  emailAvailableToApplicant : Prop
  emailAddressProvidedIfAvailable : Prop
  serviceBySheriff : Prop
  respondentRepresentedByAttorney : Prop
  serviceOnRespondentAttorneyOfRecord : Prop
  daysForRespondentReply : Nat
  swornReplyDelivered : Prop
  replyDeliveredWithinTenDays : Prop
  replySigned : Prop
  respondentAddressWithinFifteenKilometres : Prop

def Rule43RespondentBarred (a : Rule43Application) : Prop :=
  a.daysForRespondentReply > 10 ∧ ¬ a.replyDeliveredWithinTenDays

def ValidRule43Papers (a : Rule43Application) : Prop :=
  a.swornStatementDelivered ∧ a.reliefAndGroundsStated ∧
  a.noticeSubstantiallyInForm17 ∧
  a.statementAndNoticeSignedByApplicantOrAttorney ∧
  a.serviceAddressWithinTwentyFiveKilometres ∧
  (a.emailAvailableToApplicant → a.emailAddressProvidedIfAvailable) ∧
  (a.serviceBySheriff ∨
    (a.respondentRepresentedByAttorney ∧
      a.serviceOnRespondentAttorneyOfRecord)) ∧
  (a.swornReplyDelivered →
    (a.replyDeliveredWithinTenDays ∧ a.replySigned ∧
      a.respondentAddressWithinFifteenKilometres))


structure Rule43SummaryHearing where
  respondentReplyPeriodExpired : Prop
  registrarBringsMatterBeforeCourtAsSoonAsPossible : Prop
  respondentInDefault : Prop
  hearingNoticeDeliveredToParties : Prop
  daysNoticeOfHearing : Nat
  courtHearsEvidenceAsNecessary : Prop
  courtDismissesApplication : Prop
  courtMakesJustAndExpeditiousOrder : Prop

def ValidRule43SummaryHearing (h : Rule43SummaryHearing) : Prop :=
  h.respondentReplyPeriodExpired →
    (h.registrarBringsMatterBeforeCourtAsSoonAsPossible ∧
      (h.respondentInDefault ∨
        (h.hearingNoticeDeliveredToParties ∧ h.daysNoticeOfHearing ≥ 10)) ∧
      (h.courtDismissesApplication ∨ h.courtMakesJustAndExpeditiousOrder))

structure Rule43VariationApplication where
  materialChangeInCircumstancesOfEitherPartyOrChild : Prop
  contributionTowardsCostsProvesInadequate : Prop
  sameRule43ProcedureFollowed : Prop
  courtVariesEarlierInterimDecision : Prop

def ValidRule43VariationApplication
    (v : Rule43VariationApplication) : Prop :=
  (v.materialChangeInCircumstancesOfEitherPartyOrChild ∨
    v.contributionTowardsCostsProvesInadequate) →
      v.sameRule43ProcedureFollowed

/-! ## Rule 44 — divorce and nullity service -/

structure MatrimonialProcessService where
  divorceOrNullityProcess : Prop
  personalService : Prop
  courtAuthorisedAlternativeService : Prop

def ValidMatrimonialProcessService (s : MatrimonialProcessService) : Prop :=
  s.divorceOrNullityProcess →
    (s.personalService ∨ s.courtAuthorisedAlternativeService)


/-! ## Rule 36 — medical examination and expert evidence -/

structure MedicalExaminationNotice where
  damagesForBodilyInjuryOrCompensationClaimed : Prop
  claimantHealthRelevantToAssessment : Prop
  examinationRequired : Prop
  examinationNatureSpecified : Prop
  examinerIdentified : Prop
  placeSpecified : Prop
  dateSpecified : Prop
  daysFromNoticeToExamination : Nat
  timeSpecified : Prop
  ownMedicalAdviserPermitted : Prop
  reasonableExpensesTendered : Prop
  examineeImmobile : Prop
  travelAndAttendantExpensesIncludedIfImmobile : Prop
  actualSalaryLossClaimed : Prop
  salaryLossTenderedWithinMinisterLimit : Prop

def ValidMedicalExaminationNotice (m : MedicalExaminationNotice) : Prop :=
  (m.damagesForBodilyInjuryOrCompensationClaimed ∧
      m.claimantHealthRelevantToAssessment → m.examinationRequired) ∧
  (m.examinationRequired →
    (m.examinationNatureSpecified ∧ m.examinerIdentified ∧
      m.placeSpecified ∧ m.dateSpecified ∧
      m.daysFromNoticeToExamination ≥ 15 ∧ m.timeSpecified ∧
      m.ownMedicalAdviserPermitted ∧ m.reasonableExpensesTendered)) ∧
  (m.examineeImmobile →
    m.travelAndAttendantExpensesIncludedIfImmobile) ∧
  (m.actualSalaryLossClaimed →
    m.salaryLossTenderedWithinMinisterLimit)

structure ExpertEvidenceNotice where
  plaintiffExpert : Bool
  noticeDaysAfterCloseOfPleadings : Nat
  summaryDaysAfterCloseOfPleadings : Nat
  intentionNoticeDelivered : Prop
  summaryDelivered : Prop
  summaryByExpert : Prop
  summaryOwnWords : Prop
  statementOfTruth : Prop
  beforeFirstCaseManagementConferenceOrAsDirected : Prop
  summaryForAssistanceOfCourt : Prop
  courtLeaveOrPartyConsent : Prop

def ValidExpertEvidenceNotice (e : ExpertEvidenceNotice) : Prop :=
  ((if e.plaintiffExpert then
      e.noticeDaysAfterCloseOfPleadings ≤ 30 ∧
        e.summaryDaysAfterCloseOfPleadings ≤ 90
    else
      e.noticeDaysAfterCloseOfPleadings ≤ 60 ∧
        e.summaryDaysAfterCloseOfPleadings ≤ 120) ∧
    e.intentionNoticeDelivered ∧ e.summaryDelivered ∧
    e.summaryByExpert ∧ e.summaryOwnWords ∧ e.statementOfTruth ∧
    e.beforeFirstCaseManagementConferenceOrAsDirected ∧ e.summaryForAssistanceOfCourt) ∨
  e.courtLeaveOrPartyConsent

/-! ## Rule 39 — trial attendance and burden -/

structure TrialNonAppearance where
  plaintiffAppears : Bool
  defendantAppears : Bool
  plaintiffDischargesBurdenToExtentOfJudgment : Prop
  judgmentGivenOnlyToExtentBurdenDischarged : Prop
  plaintiffClaimIsLiquidatedDebtOrDemand : Prop
  courtOrdersEvidenceDespiteLiquidatedClaim : Prop
  evidenceLedToProveClaim : Prop
  defendantBarredFromPleading : Prop
  caseSetDownForHearing : Prop
  defaultProved : Prop
  defendantAttemptsToAppear : Prop
  courtPermitsAppearanceInInterestsOfJustice : Prop
  courtOrdersOtherwiseInInterestsOfJustice : Prop

def Rule39PlaintiffAbsentRemedy (t : TrialNonAppearance) : Prop :=
  t.plaintiffAppears = false ∧ t.defendantAppears = true

def DefendantEntitledToAbsolutionFromInstanceWithCosts
    (t : TrialNonAppearance) : Prop :=
  Rule39PlaintiffAbsentRemedy t

def Rule39DefendantAbsentClaimProof (t : TrialNonAppearance) : Prop :=
  (t.plaintiffAppears = true ∧ t.defendantAppears = false) →
    (t.judgmentGivenOnlyToExtentBurdenDischarged →
      t.plaintiffDischargesBurdenToExtentOfJudgment) ∧
    (t.plaintiffClaimIsLiquidatedDebtOrDemand ∧
        t.courtOrdersEvidenceDespiteLiquidatedClaim →
      t.evidenceLedToProveClaim)

def Rule39DefaultingDefendantMayAppear (t : TrialNonAppearance) : Prop :=
  t.defendantAttemptsToAppear →
    (¬ (t.defendantBarredFromPleading ∧ t.caseSetDownForHearing ∧
        t.defaultProved) ∨
      t.courtPermitsAppearanceInInterestsOfJustice)


structure TrialAbsolutionApplication where
  plaintiffCaseClosed : Prop
  defendantAppliesForAbsolution : Prop
  defendantOrOneAdvocateAddresses : Prop
  plaintiffOrOneAdvocateReplies : Prop
  defendantRepliesOnMatterArising : Prop
  defendantReplyLimitedToMatterArising : Prop
  absolutionGranted : Prop
  defendantCaseNotClosed : Prop
  defendantBrieflyOutlinesIntendedFacts : Prop
  defendantProceedsToEvidence : Prop

def ValidTrialAbsolutionApplication
    (a : TrialAbsolutionApplication) : Prop :=
  (a.defendantAppliesForAbsolution →
    (a.plaintiffCaseClosed ∧ a.defendantOrOneAdvocateAddresses ∧
      a.plaintiffOrOneAdvocateReplies ∧
      (a.defendantRepliesOnMatterArising →
        a.defendantReplyLimitedToMatterArising))) ∧
  (a.plaintiffCaseClosed ∧ ¬ a.absolutionGranted ∧
      a.defendantCaseNotClosed →
    (a.defendantBrieflyOutlinesIntendedFacts ∧
      a.defendantProceedsToEvidence))

structure TrialOnusRuling where
  eitherPartyAppliesAtOpening : Prop
  courtHearsArgument : Prop
  courtRulesOnBurdenOfAdducingEvidence : Prop
  laterAlterationNecessaryToPreventInjustice : Prop
  courtAltersEarlierRuling : Prop

def ValidTrialOnusRuling (r : TrialOnusRuling) : Prop :=
  (r.courtRulesOnBurdenOfAdducingEvidence →
    (r.eitherPartyAppliesAtOpening ∧ r.courtHearsArgument)) ∧
  (r.courtAltersEarlierRuling →
    r.laterAlterationNecessaryToPreventInjustice)

structure TrialSplitOnusSequence where
  plaintiffHasOnusOnSomeIssues : Prop
  defendantHasOnusOnOtherIssues : Prop
  plaintiffLeadsEvidenceOnOwnOnusIssuesFirst : Prop
  plaintiffMayCloseAfterOwnOnusEvidence : Prop
  defendantLeadsEvidenceOnOwnOnusIssuesNext : Prop
  plaintiffRebuttalEvidenceOnDefendantOnusIssues : Prop
  plaintiffAlreadyLedEvidenceOnIssueBeforeClosing : Prop
  furtherPlaintiffEvidenceBarredOnThatIssue : Prop
  defendantCaseNotClosed : Prop
  absolutionNotGranted : Prop
  defendantMayCrossExaminePlaintiffWitnessAtAnyStage : Prop
  plaintiffMayReExamineAfterCross : Prop
  plaintiffMayRecallWitnessLaterOnSameIssue : Prop

def ValidTrialSplitOnusSequence (s : TrialSplitOnusSequence) : Prop :=
  (s.plaintiffHasOnusOnSomeIssues ∧ s.defendantHasOnusOnOtherIssues →
    (s.plaintiffLeadsEvidenceOnOwnOnusIssuesFirst ∧
      s.plaintiffMayCloseAfterOwnOnusEvidence)) ∧
  (s.defendantCaseNotClosed ∧ s.absolutionNotGranted →
    s.defendantLeadsEvidenceOnOwnOnusIssuesNext) ∧
  (s.plaintiffAlreadyLedEvidenceOnIssueBeforeClosing →
    s.furtherPlaintiffEvidenceBarredOnThatIssue) ∧
  (s.plaintiffRebuttalEvidenceOnDefendantOnusIssues →
    ¬ s.plaintiffAlreadyLedEvidenceOnIssueBeforeClosing) ∧
  (s.defendantMayCrossExaminePlaintiffWitnessAtAnyStage →
    s.plaintiffMayReExamineAfterCross) ∧
  (s.plaintiffMayRecallWitnessLaterOnSameIssue →
    s.defendantMayCrossExaminePlaintiffWitnessAtAnyStage)

structure TrialThirdPartySequence where
  thirdPartyOrNonPlaintiffCounterclaimDefendant : Prop
  partyMayAddressBeforeOwnEvidence : Prop
  plaintiffAndDefendantEvidenceConcluded : Prop
  evidenceConcludedBeforeClosingAddresses : Prop
  defendantsToCounterclaimLeadBeforeThirdParties : Prop
  thirdPartiesLeadInOrderJoined : Prop
  courtOrdersDifferentConvenientOrder : Prop

def ValidTrialThirdPartySequence (s : TrialThirdPartySequence) : Prop :=
  s.thirdPartyOrNonPlaintiffCounterclaimDefendant →
    (s.partyMayAddressBeforeOwnEvidence ∧
      s.plaintiffAndDefendantEvidenceConcluded ∧
      s.evidenceConcludedBeforeClosingAddresses ∧
      (s.courtOrdersDifferentConvenientOrder ∨
        (s.defendantsToCounterclaimLeadBeforeThirdParties ∧
          s.thirdPartiesLeadInOrderJoined)))

structure TrialClosingAddresses where
  bothSidesCasesClosed : Prop
  plaintiffAddresses : Prop
  defendantAddresses : Prop
  plaintiffRepliesOnMatterArising : Prop

def ValidTrialClosingAddresses (a : TrialClosingAddresses) : Prop :=
  a.bothSidesCasesClosed →
    (a.plaintiffAddresses ∧ a.defendantAddresses ∧
      a.plaintiffRepliesOnMatterArising)

structure TrialWitnessAdvocateLimit where
  partyRepresented : Prop
  witnessExaminedOrCrossExaminedOrReExamined : Prop
  numberOfAdvocatesForPartyOnThatWitness : Nat

def ValidTrialWitnessAdvocateLimit (l : TrialWitnessAdvocateLimit) : Prop :=
  (l.partyRepresented ∧ l.witnessExaminedOrCrossExaminedOrReExamined) →
    l.numberOfAdvocatesForPartyOnThatWitness ≤ 1

structure TrialProceedingsRecord where
  judgmentsAndRulingsRecorded : Prop
  evidenceRecorded : Prop
  objectionsRecorded : Prop
  generalProceedingsAndInspectionsRecorded : Prop
  courtSpecificallyOrdersOtherPortionRecorded : Prop
  specificallyOrderedMattersRecorded : Prop
  recordKeptByMeansCourtConsidersAppropriate : Prop
  shorthandOrMechanicalRecordingUsed : Prop
  recordCertifiedAndFiledWithRegistrar : Prop
  transcriptRequiredByCourtOrAppeal : Prop
  transcriptPreparedIfRequired : Prop
  partyAppliesForTranscriptThroughRegistrar : Prop
  transcriptCopySuppliedOnPaymentOfFees : Prop

def ValidTrialProceedingsRecord (r : TrialProceedingsRecord) : Prop :=
  r.judgmentsAndRulingsRecorded ∧ r.evidenceRecorded ∧
  r.objectionsRecorded ∧ r.generalProceedingsAndInspectionsRecorded ∧
  (r.courtSpecificallyOrdersOtherPortionRecorded →
    r.specificallyOrderedMattersRecorded) ∧
  r.recordKeptByMeansCourtConsidersAppropriate ∧
  (r.shorthandOrMechanicalRecordingUsed →
    r.recordCertifiedAndFiledWithRegistrar) ∧
  (r.transcriptRequiredByCourtOrAppeal → r.transcriptPreparedIfRequired) ∧
  (r.partyAppliesForTranscriptThroughRegistrar →
    r.transcriptCopySuppliedOnPaymentOfFees)

structure TrialStenographerOath where
  personTakesCourtRecord : Prop
  deemedOfficerOfCourt : Prop
  oathTakenBeforeDutiesCommence : Prop
  faithfullyRecordsAndTranscribes : Prop

def ValidTrialStenographerOath (o : TrialStenographerOath) : Prop :=
  o.personTakesCourtRecord →
    (o.deemedOfficerOfCourt ∧ o.oathTakenBeforeDutiesCommence ∧
      o.faithfullyRecordsAndTranscribes)

structure TrialTransferToMagistratesCourt where
  partiesConsent : Prop
  writtenApplicationBeforeTrial : Prop
  applicationMadeToJudgeThroughRegistrar : Prop
  magistratesCourtHasJurisdiction : Prop
  causeTransferred : Prop

def ValidTrialTransferToMagistratesCourt
    (t : TrialTransferToMagistratesCourt) : Prop :=
  (t.causeTransferred →
    (t.partiesConsent ∧ t.writtenApplicationBeforeTrial ∧
      t.applicationMadeToJudgeThroughRegistrar ∧
      t.magistratesCourtHasJurisdiction))

structure TrialCostsPenalty where
  successfulParty : Prop
  proceedingsUndulyProlongedBySuccessfulParty : Prop
  unnecessaryWitnessesCalled : Prop
  excessiveExaminationOrCrossExamination : Prop
  overElaborationInArgument : Prop
  costsPenaltyImposed : Prop

def ValidTrialCostsPenalty (c : TrialCostsPenalty) : Prop :=
  c.costsPenaltyImposed →
    (c.successfulParty ∧ c.proceedingsUndulyProlongedBySuccessfulParty ∧
      (c.unnecessaryWitnessesCalled ∨
        c.excessiveExaminationOrCrossExamination ∨
        c.overElaborationInArgument))



structure TrialPlaintiffAbsentOutcome where
  plaintiffAbsent : Prop
  defendantAppears : Prop
  absolutionFromInstanceWithCostsGranted : Prop
  defendantElectsToLeadEvidenceForFinalJudgment : Prop
  evidenceSatisfiesCourtForFinalJudgment : Prop
  finalJudgmentGrantedForDefendant : Prop

def ValidTrialPlaintiffAbsentOutcome
    (o : TrialPlaintiffAbsentOutcome) : Prop :=
  (o.plaintiffAbsent ∧ o.defendantAppears →
    (o.absolutionFromInstanceWithCostsGranted ∨
      o.defendantElectsToLeadEvidenceForFinalJudgment))

def CourtMayGrantFinalJudgmentForDefendant
    (o : TrialPlaintiffAbsentOutcome) : Prop :=
  o.defendantElectsToLeadEvidenceForFinalJudgment ∧
    o.evidenceSatisfiesCourtForFinalJudgment

structure TrialClaimRoleEquivalence where
  claimByCounterclaimOrThirdPartyOrOtherMeans : Prop
  claimantTreatedAsPlaintiffForDefaultAndProof : Prop
  personClaimedAgainstTreatedAsDefendantForPlaintiffAbsence : Prop

def ValidTrialClaimRoleEquivalence
    (r : TrialClaimRoleEquivalence) : Prop :=
  r.claimByCounterclaimOrThirdPartyOrOtherMeans →
    (r.claimantTreatedAsPlaintiffForDefaultAndProof ∧
      r.personClaimedAgainstTreatedAsDefendantForPlaintiffAbsence)

structure TrialOpeningStatement where
  burdenOnParty : Prop
  partyOrOneAdvocateBrieflyOutlinesFacts : Prop
  partyProceedsToProof : Prop

def ValidTrialOpeningStatement (s : TrialOpeningStatement) : Prop :=
  s.burdenOnParty →
    (s.partyOrOneAdvocateBrieflyOutlinesFacts ∧ s.partyProceedsToProof)

structure TrialProcedureVariation where
  courtConsidersVariationConvenient : Prop
  courtVariesProcedureLaidDownByRule39 : Prop

def ValidTrialProcedureVariation (v : TrialProcedureVariation) : Prop :=
  v.courtVariesProcedureLaidDownByRule39 →
    v.courtConsidersVariationConvenient

structure TrialJudgeAdvocateConference where
  evidenceInTrialActionConcluded : Prop
  judgeConfersWithAdvocatesInChambers : Prop
  formAndDurationOfAddressesDiscussed : Prop

def ValidTrialJudgeAdvocateConference
    (c : TrialJudgeAdvocateConference) : Prop :=
  c.judgeConfersWithAdvocatesInChambers →
    (c.evidenceInTrialActionConcluded ∧
      c.formAndDurationOfAddressesDiscussed)

/-! ## Rule 41 — withdrawal and settlement -/

structure WithdrawalOfProceedings where
  matterSetDown : Prop
  partiesConsent : Prop
  courtLeaveGranted : Prop
  noticeOfWithdrawalDelivered : Prop
  consentToCostsIncluded : Prop

def ValidWithdrawal (w : WithdrawalOfProceedings) : Prop :=
  (¬ w.matterSetDown ∨ w.partiesConsent ∨ w.courtLeaveGranted) ∧
  w.noticeOfWithdrawalDelivered

structure WrittenSettlementEnforcement where
  settlementReducedToWriting : Prop
  signedByPartiesOrRepresentatives : Prop
  settlementNotCarriedOut : Prop
  proceedingsNotWithdrawn : Prop
  atLeastFiveDaysNotice : Prop
  allInterestedPartiesNotified : Prop

def MayApplyForSettlementJudgment
    (s : WrittenSettlementEnforcement) : Prop :=
  s.settlementReducedToWriting ∧ s.signedByPartiesOrRepresentatives ∧
  s.settlementNotCarriedOut ∧ s.proceedingsNotWithdrawn ∧
  s.atLeastFiveDaysNotice ∧ s.allInterestedPartiesNotified


/- Rule 41(1)(b)–(c): taxation of consented costs and application for costs where no consent is included. -/
structure WithdrawalCosts where
  costsConsentIncludedInWithdrawalNotice : Prop
  costsConsentHasEffectOfCourtOrder : Prop
  otherPartyRequestsTaxation : Prop
  taxingMasterTaxesCostsOnOtherPartyRequest : Prop
  noCostsConsentIncluded : Prop
  otherPartyAppliesOnNoticeForCosts : Prop

def ValidWithdrawalCosts (c : WithdrawalCosts) : Prop :=
  (c.costsConsentIncludedInWithdrawalNotice →
    c.costsConsentHasEffectOfCourtOrder) ∧
  (c.costsConsentIncludedInWithdrawalNotice ∧ c.otherPartyRequestsTaxation →
    c.taxingMasterTaxesCostsOnOtherPartyRequest) ∧
  (c.otherPartyAppliesOnNoticeForCosts →
    c.noCostsConsentIncluded)

/- Rule 41(2): abandonment of a favourable decision or judgment, in whole or part, by notice. -/
structure AbandonmentOfJudgment where
  partyHasFavourableDecisionOrJudgment : Prop
  abandonmentInWholeOrPart : Prop
  noticeOfAbandonmentDelivered : Prop
  judgmentHasEffectSubjectToAbandonment : Prop
  costsConsequencesApplyMutatisMutandis : Prop

def ValidAbandonmentOfJudgment (a : AbandonmentOfJudgment) : Prop :=
  a.abandonmentInWholeOrPart →
    (a.partyHasFavourableDecisionOrJudgment ∧
      a.noticeOfAbandonmentDelivered ∧
      a.judgmentHasEffectSubjectToAbandonment ∧
      a.costsConsequencesApplyMutatisMutandis)

/- Rule 41(3): immediate registrar notification of settlement, postponement or withdrawal agreement. -/
structure SettlementOrPostponementNotice where
  settlementOrAgreementToPostponeOrWithdrawReached : Prop
  plaintiffOrApplicantAttorneyInformsRegistrarImmediately : Prop

def ValidSettlementOrPostponementNotice
    (s : SettlementOrPostponementNotice) : Prop :=
  s.settlementOrAgreementToPostponeOrWithdrawReached →
    s.plaintiffOrApplicantAttorneyInformsRegistrarImmediately

/- Rule 42(1): mero motu/party initiation and restriction of correction to the ambiguity, error or omission. -/
structure Rule42VariationScope where
  ambiguityOrPatentErrorOrOmissionGround : Prop
  variationLimitedToExtentOfAmbiguityErrorOrOmission : Prop
  courtActsMeroMotu : Prop
  affectedPartyApplies : Prop
  affectedPartiesNotifiedOfProposedOrder : Prop

def ValidRule42VariationScope (v : Rule42VariationScope) : Prop :=
  (v.ambiguityOrPatentErrorOrOmissionGround →
    v.variationLimitedToExtentOfAmbiguityErrorOrOmission) ∧
  ((v.courtActsMeroMotu ∨ v.affectedPartyApplies) →
    v.affectedPartiesNotifiedOfProposedOrder)

/- Rule 47(2)–(6): amount-only registrar determination, court security/stay, default relief and later increase. -/
structure Rule47SecurityOrder where
  amountOnlyContested : Prop
  registrarDeterminesAmountFinally : Prop
  liabilityContested : Prop
  securityNotFurnishedWithinTenDays : Prop
  applicationOnNotice : Prop
  courtOrdersSecurity : Prop
  proceedingsStayedUntilCompliance : Prop
  securityNotGivenWithinReasonableTime : Prop
  courtDismissesProceedingsOrStrikesPleadingOrMakesOtherOrder : Prop
  registrarDirectsFormAmountAndManner : Prop
  courtOrPartiesDirectOtherwise : Prop
  originalSecurityInsufficient : Prop
  beneficiaryAppliesToIncreaseSecurity : Prop
  interestedPartiesNotified : Prop
  registrarIncreasesSecurity : Prop

def ValidRule47SecurityOrder (s : Rule47SecurityOrder) : Prop :=
  (s.amountOnlyContested → s.registrarDeterminesAmountFinally) ∧
  ((s.liabilityContested ∨ s.securityNotFurnishedWithinTenDays) →
    (s.applicationOnNotice →
      (s.courtOrdersSecurity → s.proceedingsStayedUntilCompliance))) ∧
  (s.securityNotGivenWithinReasonableTime →
    s.courtDismissesProceedingsOrStrikesPleadingOrMakesOtherOrder) ∧
  (¬ s.courtOrPartiesDirectOtherwise → s.registrarDirectsFormAmountAndManner) ∧
  (s.originalSecurityInsufficient ∧ s.beneficiaryAppliesToIncreaseSecurity →
    (s.interestedPartiesNotified → s.registrarIncreasesSecurity))



/- Rule 45(2): taxation, written fixed-sum agreement and provisional specified costs. -/
structure ExecutionCostsOnWrit where
  costsAwarded : Prop
  costsTaxedOrFixedSumAgreedInWriting : Prop
  specifiedUntaxedCostsIncludedProvisionally : Prop
  originalAllocatedBillLodgedWithSheriffBeforeSale : Prop
  untaxedCostsExcludedFromSheriffAccountAndDistribution : Prop

def ValidExecutionCostsOnWrit (c : ExecutionCostsOnWrit) : Prop :=
  (c.costsAwarded ∧ ¬ c.costsTaxedOrFixedSumAgreedInWriting →
    c.specifiedUntaxedCostsIncludedProvisionally →
      (c.originalAllocatedBillLodgedWithSheriffBeforeSale ∨
        c.untaxedCostsExcludedFromSheriffAccountAndDistribution))

/- Rule 45(11) and (13): competing writs, surplus/account, taxation and prohibition on sheriff purchase. -/
structure MovableExecutionDistribution where
  writsLodgedBySaleDay : Prop
  priorHypothecExists : Prop
  proRataDistributionSubjectToPriorHypothec : Prop
  writsRankProRataInDistribution : Prop
  surplusRemains : Prop
  surplusPaidToJudgmentDebtor : Prop
  writtenAccountOfSheriffCostsDelivered : Prop
  debtorAppliesForTaxation : Prop
  disallowedSheriffCostsRefunded : Prop
  sheriffOrSheriffRepresentativePurchasesAtSale : Prop

def ValidMovableExecutionDistribution
    (d : MovableExecutionDistribution) : Prop :=
  (d.writsLodgedBySaleDay →
    (d.writsRankProRataInDistribution ∧
      (d.priorHypothecExists →
        d.proRataDistributionSubjectToPriorHypothec))) ∧
  (d.surplusRemains →
    (d.surplusPaidToJudgmentDebtor ∧
      d.writtenAccountOfSheriffCostsDelivered)) ∧
  (d.debtorAppliesForTaxation →
    d.disallowedSheriffCostsRefunded) ∧
  ¬ d.sheriffOrSheriffRepresentativePurchasesAtSale

/- Rule 45(5)–(6): production undertaking with surety or sheriff custody. -/
structure MovableAttachmentCustody where
  propertyAttachedAndInventoried : Prop
  debtorAndSufficientSuretyGiveWrittenProductionUndertaking : Prop
  sheriffLeavesPropertyOnPremises : Prop
  executionCreditorDirectsOtherwise : Prop
  sheriffRemovesToSecurityOrRetainsPossession : Prop
  custodyExpenseRecoverableFromDebtorAndLevy : Prop

def ValidMovableAttachmentCustody (c : MovableAttachmentCustody) : Prop :=
  (c.debtorAndSufficientSuretyGiveWrittenProductionUndertaking →
    c.sheriffLeavesPropertyOnPremises) ∧
  (c.propertyAttachedAndInventoried ∧
      ¬ c.debtorAndSufficientSuretyGiveWrittenProductionUndertaking ∧
      ¬ c.executionCreditorDirectsOtherwise →
    (c.sheriffRemovesToSecurityOrRetainsPossession ∧
      c.custodyExpenseRecoverableFromDebtorAndLevy))

structure SheriffReturnAndInventory where
  processFiledWithRegistrarAndReturn : Prop
  returnAndInventoryCopyFurnishedToIssuingParty : Prop

def ValidSheriffReturnAndInventory (r : SheriffReturnAndInventory) : Prop :=
  r.processFiledWithRegistrarAndReturn ∧
  r.returnAndInventoryCopyFurnishedToIssuingParty

/- Rule 45(8)–(10): completion requirements for incorporeal attachment and third-party real rights. -/
structure IncorporealAttachment where
  propertyIsLeaseOrMoneySecurity : Prop
  noticeToRelevantObligors : Prop
  sheriffTakesInstrument : Prop
  registeredRight : Prop
  noticeToRegistrarOfDeeds : Prop
  debtorInterestInThirdPartyProperty : Prop
  noticeToDebtorAndThirdPartyWithWrit : Prop
  otherIncorporealRight : Prop
  writtenNoticeToAllInterestedParties : Prop
  titleDocumentTakenOrDiligentSearchCertificate : Prop

def ValidIncorporealAttachment (a : IncorporealAttachment) : Prop :=
  (a.propertyIsLeaseOrMoneySecurity →
    (a.noticeToRelevantObligors ∧ a.sheriffTakesInstrument ∧
      (a.registeredRight → a.noticeToRegistrarOfDeeds))) ∧
  (a.debtorInterestInThirdPartyProperty →
    a.noticeToDebtorAndThirdPartyWithWrit) ∧
  (a.otherIncorporealRight →
    (a.writtenNoticeToAllInterestedParties ∧
      a.titleDocumentTakenOrDiligentSearchCertificate))

/- Rule 45(12)(a)–(g): attachment and enforcement of debts in a garnishee's hands. -/
structure GarnisheeDebtAttachment where
  creditorRequestsAttachment : Prop
  debtOwedOrAccruingToJudgmentDebtor : Prop
  sheriffServesGarnisheeNotice : Prop
  garnisheePaysSheriff : Prop
  garnisheeRefusesOrNeglects : Prop
  sheriffNotifiesJudgmentCreditor : Prop
  creditorCallsGarnisheeBeforeCourt : Prop
  garnisheeDisputesEntireDebt : Prop
  garnisheeDoesNotDisputeDebt : Prop
  garnisheeFailsToAppear : Prop
  executionOrderedWithoutFurtherWritForUndisputedDebt : Prop
  garnisheeAdmitsPartOfDebt : Prop
  courtOrdersExecutionForAdmittedPart : Prop
  courtApplicationLikelyCostsExceedRecovery : Prop
  sheriffSellsDebtByAuctionOrCedesAtNominalValueWithCreditorConsent : Prop
  courtDeterminesDisputedLiability : Prop
  courtMakesOtherJustOrder : Prop
  thirdPartyCessionPreferenceOrRetentionPreserved : Prop
  courtDeterminesApplicationCosts : Prop

def ValidGarnisheeDebtAttachment (g : GarnisheeDebtAttachment) : Prop :=
  (g.creditorRequestsAttachment ∧ g.debtOwedOrAccruingToJudgmentDebtor →
    g.sheriffServesGarnisheeNotice) ∧
  (g.garnisheeRefusesOrNeglects →
    (g.sheriffNotifiesJudgmentCreditor ∧
      g.creditorCallsGarnisheeBeforeCourt)) ∧
  ((g.garnisheeDoesNotDisputeDebt ∨ g.garnisheeFailsToAppear) →
    g.executionOrderedWithoutFurtherWritForUndisputedDebt) ∧
  (g.garnisheeAdmitsPartOfDebt →
    g.courtOrdersExecutionForAdmittedPart) ∧
  (g.courtApplicationLikelyCostsExceedRecovery →
    g.sheriffSellsDebtByAuctionOrCedesAtNominalValueWithCreditorConsent) ∧
  (g.garnisheeDisputesEntireDebt →
    (g.courtDeterminesDisputedLiability ∨ g.courtMakesOtherJustOrder)) ∧
  g.thirdPartyCessionPreferenceOrRetentionPreserved ∧
  g.courtDeterminesApplicationCosts

/- Rule 46A(1)–(9): residential execution application, primary-residence inquiry and reserve-price process. -/
structure ResidentialExecutionSafeguards where
  propertyIsResidentialImmovableProperty : Prop
  propertyIsJudgmentDebtorsPrimaryResidence : Prop
  courtDeterminesPrimaryResidenceStatus : Prop
  courtConsidersAlternativeMeansOfSatisfaction : Prop
  allRelevantFactorsConsidered : Prop
  executionAgainstPrimaryResidenceWarranted : Prop
  executionWarrantIssuedOnlyAfterCourtOrder : Prop
  applicationSubstantiallyInForm2A : Prop
  noticeToDebtorAndAffectedParties : Prop
  foundingAffidavitStatesReasonsAndGrounds : Prop
  personalServiceBySheriffOrCourtAlternative : Prop
  respondentHasTenDaysToFileAffidavit : Prop
  hearingAtLeastFiveDaysAfterResponsePeriod : Prop
  propertyValuationAndDebtDocumentsProvidedWhereApplicable : Prop
  courtConsidersWhetherToSetReservePrice : Prop
  reserveMarketValueConsidered : Prop
  ratesAndLeviesConsidered : Prop
  mortgageDebtConsidered : Prop
  realisableEquityConsidered : Prop
  debtReductionEffectConsidered : Prop
  occupationAndOccupantsConsidered : Prop
  likelihoodOfNoSaleConsidered : Prop
  prejudiceIfReserveNotAchievedConsidered : Prop
  otherCreditorAndDebtorProtectionFactorsConsidered : Prop
  sheriffReportsUnsuccessfulAuctionWithinFiveDays : Prop
  failedAuctionDateTimePlaceRecorded : Prop
  auctionParticipantsIdentified : Prop
  highestBidRecorded : Prop
  otherRelevantAuctionFactorsRecorded : Prop
  courtReconsidersExecutionAfterUnsuccessfulAuction : Prop

def ValidResidentialExecutionSafeguards
    (r : ResidentialExecutionSafeguards) : Prop :=
  (r.propertyIsJudgmentDebtorsPrimaryResidence →
    (r.courtDeterminesPrimaryResidenceStatus ∧
      r.courtConsidersAlternativeMeansOfSatisfaction ∧
      r.allRelevantFactorsConsidered ∧
      (r.executionWarrantIssuedOnlyAfterCourtOrder →
        r.executionAgainstPrimaryResidenceWarranted))) ∧
  (r.propertyIsResidentialImmovableProperty →
    r.executionWarrantIssuedOnlyAfterCourtOrder) ∧
  (r.applicationSubstantiallyInForm2A →
    (r.noticeToDebtorAndAffectedParties ∧
      r.foundingAffidavitStatesReasonsAndGrounds ∧
      r.personalServiceBySheriffOrCourtAlternative ∧
      r.respondentHasTenDaysToFileAffidavit ∧
      r.hearingAtLeastFiveDaysAfterResponsePeriod ∧
      r.propertyValuationAndDebtDocumentsProvidedWhereApplicable)) ∧
  (r.courtConsidersWhetherToSetReservePrice →
    (r.reserveMarketValueConsidered ∧ r.ratesAndLeviesConsidered ∧
      r.mortgageDebtConsidered ∧ r.realisableEquityConsidered ∧
      r.debtReductionEffectConsidered ∧ r.occupationAndOccupantsConsidered ∧
      r.likelihoodOfNoSaleConsidered ∧
      r.prejudiceIfReserveNotAchievedConsidered ∧
      r.otherCreditorAndDebtorProtectionFactorsConsidered)) ∧
  (r.sheriffReportsUnsuccessfulAuctionWithinFiveDays →
    (r.failedAuctionDateTimePlaceRecorded ∧ r.auctionParticipantsIdentified ∧
      r.highestBidRecorded ∧ r.otherRelevantAuctionFactorsRecorded ∧
      r.courtReconsidersExecutionAfterUnsuccessfulAuction))

/-! ## Rule 50 — civil appeals from magistrates' courts -/

structure MagistratesCivilAppeal where
  daysAfterNotingToProsecute : Nat
  appealProsecuted : Prop
  appellantAppliedForHearingDate : Prop
  daysAfterNotingAppellantApplied : Nat
  respondentAppliedForHearingDate : Prop
  daysAfterNotingRespondentApplied : Nat
  hearingDateApplicationMade : Prop
  daysBetweenHearingDateApplicationAndHearing : Nat
  earlierHearingDateConsentedToInWriting : Prop
  daysWrittenNoticeOfSetDown : Nat

def ValidMagistratesCivilAppeal (a : MagistratesCivilAppeal) : Prop :=
  (a.appealProsecuted → a.daysAfterNotingToProsecute ≤ 60) ∧
  (a.appellantAppliedForHearingDate →
    a.daysAfterNotingAppellantApplied ≤ 40) ∧
  (a.respondentAppliedForHearingDate →
    a.daysAfterNotingRespondentApplied < 60) ∧
  (a.hearingDateApplicationMade →
    (a.appellantAppliedForHearingDate ∨ a.respondentAppliedForHearingDate)) ∧
  (a.hearingDateApplicationMade →
    (a.daysBetweenHearingDateApplicationAndHearing ≥ 40 ∨
      a.earlierHearingDateConsentedToInWriting)) ∧
  (a.hearingDateApplicationMade → a.daysWrittenNoticeOfSetDown ≥ 20)

theorem unprosecuted_appeal_lapses_after_sixty_days
    (a : MagistratesCivilAppeal)
    (h : a.daysAfterNotingToProsecute > 60)
    (hv : ValidMagistratesCivilAppeal a) :
    ¬ a.appealProsecuted := by
  intro hp
  exact (Nat.not_le_of_gt h) (hv.1 hp)

/-! ## Rule 53 — review record and notice -/

structure ReviewApplication where
  noticeOfMotionDeliveredToDecisionMakerAndAffectedParties : Prop
  supportingAffidavitStatesGroundsAndFacts : Prop
  recordDispatchedWithinFifteenDays : Prop
  recordMadeAvailableToApplicant : Prop
  amendmentMade : Prop
  amendmentWithinTenDaysOfRecordAvailability : Prop

def ValidReviewApplication (r : ReviewApplication) : Prop :=
  r.noticeOfMotionDeliveredToDecisionMakerAndAffectedParties ∧
  r.supportingAffidavitStatesGroundsAndFacts ∧
  r.recordDispatchedWithinFifteenDays ∧
  r.recordMadeAvailableToApplicant ∧
  (r.amendmentMade → r.amendmentWithinTenDaysOfRecordAvailability)


/-! ## Rule 45A — suspension of orders -/

structure OrderSuspension where
  applicationMade : Prop
  courtSuspendsOperationOrExecution : Prop
  appealPending : Prop
  section18Compliance : Prop

def ValidOrderSuspension (s : OrderSuspension) : Prop :=
  s.applicationMade ∧
  (s.courtSuspendsOperationOrExecution →
    (s.appealPending → s.section18Compliance))

/-! ## Rule 47 — security for costs -/

structure SecurityForCostsDemand where
  noticeDeliveredAsSoonAsPracticable : Prop
  groundsAndAmountStated : Prop
  liabilityContested : Prop
  securityFurnished : Prop
  daysAfterDemandOrRegistrarDecision : Nat

def MayApplyForSecurityOrder (s : SecurityForCostsDemand) : Prop :=
  s.noticeDeliveredAsSoonAsPracticable ∧ s.groundsAndAmountStated ∧
  (s.liabilityContested ∨
    (¬ s.securityFurnished ∧ s.daysAfterDemandOrRegistrarDecision ≥ 10))



/-! ## Rule 47 — registrar amount decisions, court remedies and security increases -/

structure Rule47RegistrarAmountDecision where
  onlyAmountOfSecurityContested : Prop
  registrarDeterminesAmountToBeGiven : Prop
  registrarDecisionFinal : Prop

def Rule47RegistrarAmountDecisionCompliant
    (r : Rule47RegistrarAmountDecision) : Prop :=
  r.onlyAmountOfSecurityContested →
    (r.registrarDeterminesAmountToBeGiven ∧ r.registrarDecisionFinal)

structure Rule47SecurityApplicationAndRemedy where
  liabilityToGiveSecurityContested : Prop
  securityNotFurnishedWithinTenDays : Prop
  applicationMadeOnNotice : Prop
  courtOrdersSecurity : Prop
  courtOrdersStayUntilCompliance : Prop
  securityNotGivenWithinReasonableTime : Prop
  courtDismissesProceedings : Prop
  courtStrikesOutDefaultingPartyPleadings : Prop
  courtMakesOtherJustOrder : Prop

def Rule47SecurityApplicationAndRemedyCompliant
    (s : Rule47SecurityApplicationAndRemedy) : Prop :=
  ((s.liabilityToGiveSecurityContested ∨
      s.securityNotFurnishedWithinTenDays) →
    s.applicationMadeOnNotice) ∧
  (s.courtOrdersSecurity → s.courtOrdersStayUntilCompliance) ∧
  ((s.courtDismissesProceedings ∨
      s.courtStrikesOutDefaultingPartyPleadings ∨
      s.courtMakesOtherJustOrder) →
    s.securityNotGivenWithinReasonableTime)

structure Rule47SecurityFormAndIncrease where
  courtOtherwiseDirectsFormAmountOrManner : Prop
  partiesOtherwiseAgreeFormAmountOrManner : Prop
  registrarDirectsFormAmountAndManner : Prop
  originalSecurityNoLongerSufficient : Prop
  applicationByPartyBenefitedBySecurity : Prop
  interestedPartiesGivenNotice : Prop
  registrarIncreasesSecurityAmount : Prop
  registrarIncreaseDecisionFinal : Prop

def Rule47SecurityFormAndIncreaseCompliant
    (s : Rule47SecurityFormAndIncrease) : Prop :=
  (¬ s.courtOtherwiseDirectsFormAmountOrManner ∧
      ¬ s.partiesOtherwiseAgreeFormAmountOrManner →
    s.registrarDirectsFormAmountAndManner) ∧
  (s.registrarIncreasesSecurityAmount →
    (s.originalSecurityNoLongerSufficient ∧
      s.applicationByPartyBenefitedBySecurity ∧
      s.interestedPartiesGivenNotice ∧
      s.registrarIncreaseDecisionFinal))

theorem rule47_amount_only_dispute_is_decided_finally_by_registrar
    (r : Rule47RegistrarAmountDecision)
    (h : Rule47RegistrarAmountDecisionCompliant r)
    (hamount : r.onlyAmountOfSecurityContested) :
    r.registrarDeterminesAmountToBeGiven ∧ r.registrarDecisionFinal :=
  h hamount

theorem rule47_increased_security_requires_insufficiency_application_and_notice
    (s : Rule47SecurityFormAndIncrease)
    (h : Rule47SecurityFormAndIncreaseCompliant s)
    (hincrease : s.registrarIncreasesSecurityAmount) :
    s.originalSecurityNoLongerSufficient ∧
      s.applicationByPartyBenefitedBySecurity ∧
      s.interestedPartiesGivenNotice :=
  let hconditions := (h.2 hincrease)
  ⟨hconditions.1, hconditions.2.1, hconditions.2.2.1⟩

/-! ## Rule 58 — interpleader stake, claimant participation, court powers and stay -/

inductive Rule58SubjectMatter
  | money
  | deliverableThing
  | immovableProperty
  deriving DecidableEq, Repr

structure Rule58StakeSecurity where
  subjectMatter : Rule58SubjectMatter
  moneyPaidToRegistrarUntilClaimsDecided : Prop
  thingTenderedToRegistrar : Prop
  registrarDirectsOtherStepsToSecureThing : Prop
  thingSecuredAsRegistrarDirects : Prop
  immovableTitleDeedsAvailableToApplicant : Prop
  availableTitleDeedsDeliveredToRegistrar : Prop
  undertakingToSignTransferDocumentsGiven : Prop
  sheriffActsAsApplicantForExecutionAttachment : Prop
  executionCreditorActsAsClaimant : Prop

def Rule58StakeSecurityCompliant (s : Rule58StakeSecurity) : Prop :=
  (s.subjectMatter = .money →
    s.moneyPaidToRegistrarUntilClaimsDecided) ∧
  (s.subjectMatter = .deliverableThing →
    (s.thingTenderedToRegistrar ∨
      (s.registrarDirectsOtherStepsToSecureThing ∧
        s.thingSecuredAsRegistrarDirects))) ∧
  (s.subjectMatter = .immovableProperty →
    ((s.immovableTitleDeedsAvailableToApplicant →
        s.availableTitleDeedsDeliveredToRegistrar) ∧
      s.undertakingToSignTransferDocumentsGiven)) ∧
  (s.sheriffActsAsApplicantForExecutionAttachment →
    s.executionCreditorActsAsClaimant)

structure Rule58ClaimantResponse where
  claimantServedWithNoticeAndAffidavit : Prop
  particularsDeliveredWithinNoticePeriod : Prop
  claimantAppearsToSupportClaim : Prop
  claimantAddressWithin25KmSpecified : Prop
  claimantEmailAvailable : Prop
  claimantEmailSpecifiedIfAvailable : Prop
  claimantFailsToDeliverParticulars : Prop
  courtDeclaresClaimantAndDerivativeClaimantsBarred : Prop

def Rule58ClaimantResponseCompliant (c : Rule58ClaimantResponse) : Prop :=
  (c.particularsDeliveredWithinNoticePeriod →
    (c.claimantAddressWithin25KmSpecified ∧
      (c.claimantEmailAvailable → c.claimantEmailSpecifiedIfAvailable))) ∧
  (c.courtDeclaresClaimantAndDerivativeClaimantsBarred →
    (c.claimantServedWithNoticeAndAffidavit ∧
      (c.claimantFailsToDeliverParticulars ∨
        ¬ c.claimantAppearsToSupportClaim)))

structure Rule58CourtDirections where
  claimantParticularsDeliveredAndClaimantAppears : Prop
  courtAdjudicatesClaimAfterEvidence : Prop
  claimantJoinedAsDefendantInExistingAction : Prop
  claimantsIssueStatedAsSpecialCaseOrOtherwise : Prop
  courtDesignatesPlaintiffAndDefendant : Prop
  interpleaderNotProperReliefAndApplicationDismissed : Prop
  courtMakesCostsAndStakeExpensesOrder : Prop

def Rule58CourtDirectionsCompliant (d : Rule58CourtDirections) : Prop :=
  (d.claimantsIssueStatedAsSpecialCaseOrOtherwise →
    d.courtDesignatesPlaintiffAndDefendant) ∧
  (d.courtMakesCostsAndStakeExpensesOrder →
    d.claimantParticularsDeliveredAndClaimantAppears)

structure Rule58ActionStay where
  defendantIssuesInterpleaderNoticeInExistingAction : Prop
  proceedingsStayedPendingInterpleaderDecision : Prop
  courtOrdersOtherwiseOnAnotherPartysApplication : Prop

def Rule58ActionStayCompliant (s : Rule58ActionStay) : Prop :=
  s.defendantIssuesInterpleaderNoticeInExistingAction →
    (s.proceedingsStayedPendingInterpleaderDecision ∨
      s.courtOrdersOtherwiseOnAnotherPartysApplication)

theorem rule58_money_stake_must_be_paid_to_registrar
    (s : Rule58StakeSecurity)
    (h : Rule58StakeSecurityCompliant s)
    (hmoney : s.subjectMatter = .money) :
    s.moneyPaidToRegistrarUntilClaimsDecided :=
  h.1 hmoney

theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise
    (s : Rule58ActionStay)
    (h : Rule58ActionStayCompliant s)
    (hnotice : s.defendantIssuesInterpleaderNoticeInExistingAction) :
    s.proceedingsStayedPendingInterpleaderDecision ∨
      s.courtOrdersOtherwiseOnAnotherPartysApplication :=
  h hnotice

/-! ## Rules 59–61 — sworn translators and interpretation -/

structure SwornTranslatorAdmission where
  competencyEstablishedToCourt : Prop
  writtenCompetencyCertification : Prop
  certificationWithinSixMonths : Prop
  oathOrAffirmationTaken : Prop

def ValidSwornTranslatorAdmission (t : SwornTranslatorAdmission) : Prop :=
  t.competencyEstablishedToCourt ∧
  (t.writtenCompetencyCertification → t.certificationWithinSixMonths) ∧
  t.oathOrAffirmationTaken

structure ForeignLanguageDocument where
  nonOfficialLanguage : Prop
  swornTranslationCertified : Prop
  noSwornTranslatorAvailable : Prop
  interestsOfJusticeException : Prop
  alternativeTranslatorCompetentAndCertified : Prop

def ValidForeignDocumentTranslation (d : ForeignLanguageDocument) : Prop :=
  d.nonOfficialLanguage →
    (d.swornTranslationCertified ∨
      ((d.noSwornTranslatorAvailable ∨ d.interestsOfJusticeException) ∧
        d.alternativeTranslatorCompetentAndCertified))

structure CourtInterpreter where
  evidenceLanguageNotSufficientlyUnderstood : Prop
  interpreterCompetent : Prop
  interpreterSworn : Prop

def ValidCourtInterpretation (i : CourtInterpreter) : Prop :=
  i.evidenceLanguageNotSufficientlyUnderstood →
    (i.interpreterCompetent ∧ i.interpreterSworn)


/-! ## Rules 59–61 — oath and registration, translation effect, interpreter safeguards and costs -/

structure Rule59TranslatorAdmissionAndRegistration where
  translatorAdmittedAndEnrolled : Prop
  specifiedLanguagePairsWithinRule : Prop
  writtenCompetencyCertificateAfterExamination : Prop
  writtenCertificateNoOlderThanSixMonths : Prop
  competencyOtherwiseProvedToCourt : Prop
  oathOrAffirmationBeforeAdmittingJudge : Prop
  oathSubscribesFaithfulAndCorrectTranslation : Prop
  judgeEndorsesFactAndDateAndSignsOath : Prop
  translatorDeemedForAllHighCourtDivisions : Prop
  admittingRegistrarNotifiesOtherRegistrars : Prop
  translatorAddressFurnishedToOtherRegistrars : Prop

def Rule59AdmissionAndRegistrationCompliant
    (t : Rule59TranslatorAdmissionAndRegistration) : Prop :=
  t.translatorAdmittedAndEnrolled ∧ t.specifiedLanguagePairsWithinRule ∧
    ((t.writtenCompetencyCertificateAfterExamination ∧
        t.writtenCertificateNoOlderThanSixMonths) ∨
      t.competencyOtherwiseProvedToCourt) ∧
    t.oathOrAffirmationBeforeAdmittingJudge ∧
    t.oathSubscribesFaithfulAndCorrectTranslation ∧
    t.judgeEndorsesFactAndDateAndSignsOath ∧
    t.translatorDeemedForAllHighCourtDivisions ∧
    t.admittingRegistrarNotifiesOtherRegistrars ∧
    t.translatorAddressFurnishedToOtherRegistrars

structure Rule60CertifiedTranslationEffect where
  swornTranslatorCertifiesTranslationCorrect : Prop
  swornTranslationProducedInProceedings : Prop
  translationPrimaFacieCorrect : Prop
  translationAdmissibleOnProduction : Prop
  noSwornTranslatorAvailable : Prop
  interestsOfJusticeException : Prop
  alternativeTranslatorCompetentToCourtsSatisfaction : Prop
  alternativeTranslationCertifiedCorrect : Prop
  courtAdmitsAlternativeTranslation : Prop

def Rule60CertifiedTranslationEffectCompliant (t : Rule60CertifiedTranslationEffect) : Prop :=
  (t.swornTranslationProducedInProceedings →
    (t.swornTranslatorCertifiesTranslationCorrect ∧
      t.translationPrimaFacieCorrect ∧ t.translationAdmissibleOnProduction)) ∧
  (t.courtAdmitsAlternativeTranslation →
    ((t.noSwornTranslatorAvailable ∨ t.interestsOfJusticeException) ∧
      t.alternativeTranslatorCompetentToCourtsSatisfaction ∧
      t.alternativeTranslationCertifiedCorrect))

theorem rule60_alternative_translation_admission_is_discretionary_and_conditioned
    (t : Rule60CertifiedTranslationEffect)
    (h : Rule60CertifiedTranslationEffectCompliant t)
    (hadmit : t.courtAdmitsAlternativeTranslation) :
    (t.noSwornTranslatorAvailable ∨ t.interestsOfJusticeException) ∧
      t.alternativeTranslatorCompetentToCourtsSatisfaction ∧
      t.alternativeTranslationCertifiedCorrect :=
  h.2 hadmit

structure Rule61InterpreterSafeguardsAndCosts where
  evidenceNotSufficientlyUnderstood : Prop
  interpreterCompetent : Prop
  interpreterSwornToInterpretFaithfully : Prop
  courtElectsToTestInterpreter : Prop
  partyRequestsCompetenceInquiryOnReasonableGrounds : Prop
  courtConsidersInquiryExpedient : Prop
  courtSatisfiedAsToCompetenceAndIntegrity : Prop
  competenceAndIntegrityTestedByEvidenceOrOtherwise : Prop
  interpretationServiceEmployed : Prop
  officialLanguageEvidence : Prop
  partyRepresentativeRequiresInterpretation : Prop
  courtOrdersDifferentCostsAllocation : Prop
  interpretationCostsAreCostsInCause : Prop
  interpretationCostsBorneByRequestingParty : Prop

def Rule61InterpreterAndCostsCompliant
    (i : Rule61InterpreterSafeguardsAndCosts) : Prop :=
  (i.evidenceNotSufficientlyUnderstood →
    (i.interpreterCompetent ∧ i.interpreterSwornToInterpretFaithfully)) ∧
  (i.courtElectsToTestInterpreter →
    ((i.courtConsidersInquiryExpedient ∨
        i.partyRequestsCompetenceInquiryOnReasonableGrounds) ∧
      i.courtSatisfiedAsToCompetenceAndIntegrity ∧
      i.competenceAndIntegrityTestedByEvidenceOrOtherwise)) ∧
  (i.interpretationServiceEmployed →
    (i.officialLanguageEvidence ∧ i.partyRepresentativeRequiresInterpretation →
      (i.courtOrdersDifferentCostsAllocation ∨
        i.interpretationCostsBorneByRequestingParty)) ∧
    (¬ (i.officialLanguageEvidence ∧ i.partyRepresentativeRequiresInterpretation) ∧
      ¬ i.courtOrdersDifferentCostsAllocation →
        i.interpretationCostsAreCostsInCause))

theorem rule59_translator_must_have_recent_certificate_or_other_proof
    (t : Rule59TranslatorAdmissionAndRegistration)
    (h : Rule59AdmissionAndRegistrationCompliant t) :
    (t.writtenCompetencyCertificateAfterExamination ∧
      t.writtenCertificateNoOlderThanSixMonths) ∨
      t.competencyOtherwiseProvedToCourt := h.2.2.1

theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible
    (t : Rule60CertifiedTranslationEffect)
    (h : Rule60CertifiedTranslationEffectCompliant t)
    (hsworn : t.swornTranslationProducedInProceedings) :
    t.swornTranslatorCertifiesTranslationCorrect ∧
      t.translationPrimaFacieCorrect ∧ t.translationAdmissibleOnProduction :=
  h.1 hsworn

theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter
    (i : Rule61InterpreterSafeguardsAndCosts)
    (h : Rule61InterpreterAndCostsCompliant i)
    (hneed : i.evidenceNotSufficientlyUnderstood) :
    i.interpreterCompetent ∧ i.interpreterSwornToInterpretFaithfully :=
  h.1 hneed

/-! ## Rule 62 — filing and preparation of documents -/

structure HearingBundlePreparation where
  applicantOrPlaintiff : Prop
  daysBeforeHearing : Nat
  pagesCollatedAndConsecutivelyNumbered : Prop
  pagesSuitablySecured : Prop
  completeIndexDelivered : Prop
  A4PermanentInkOneSided : Prop

def ValidHearingBundle (b : HearingBundlePreparation) : Prop :=
  b.A4PermanentInkOneSided ∧
  (b.applicantOrPlaintiff →
    (b.daysBeforeHearing ≥ 5 ∧
      b.pagesCollatedAndConsecutivelyNumbered ∧
      b.pagesSuitablySecured ∧ b.completeIndexDelivered))

/-! ## Rule 63 — authentication of foreign documents -/

inductive ForeignAuthenticationRoute
  | southAfricanDiplomaticOrConsularOfficer
  | recognisedForeignConsularOfficer
  | foreignGovernmentAuthority
  | dulyAuthorisedForeignPerson
  | listedCommonwealthNotary
  | defenceForceCommissionedOfficerOnActiveService
  deriving DecidableEq, Repr

def SufficientForeignAuthentication
    (route : ForeignAuthenticationRoute) : Prop :=
  route = .southAfricanDiplomaticOrConsularOfficer ∨
  route = .recognisedForeignConsularOfficer ∨
  route = .foreignGovernmentAuthority ∨
  route = .dulyAuthorisedForeignPerson ∨
  route = .listedCommonwealthNotary ∨
  route = .defenceForceCommissionedOfficerOnActiveService

structure Rule63HagueApostilleRecognition where
  documentAuthenticatedUnderHagueConvention : Prop
  documentEmanatesFromConventionParty : Prop

def Rule63HagueApostilleSufficient
    (a : Rule63HagueApostilleRecognition) : Prop :=
  a.documentAuthenticatedUnderHagueConvention ∧
    a.documentEmanatesFromConventionParty

theorem rule63_hague_apostille_requires_convention_party_origin
    (a : Rule63HagueApostilleRecognition)
    (h : Rule63HagueApostilleSufficient a) :
    a.documentAuthenticatedUnderHagueConvention ∧
      a.documentEmanatesFromConventionParty :=
  h

example : Rule63HagueApostilleSufficient
    ({ documentAuthenticatedUnderHagueConvention := True
       documentEmanatesFromConventionParty := True } :
       Rule63HagueApostilleRecognition) := by
  simp [Rule63HagueApostilleSufficient]

example : ¬ Rule63HagueApostilleSufficient
    ({ documentAuthenticatedUnderHagueConvention := True
       documentEmanatesFromConventionParty := False } :
       Rule63HagueApostilleRecognition) := by
  simp [Rule63HagueApostilleSufficient]

example : ¬ Rule63HagueApostilleSufficient
    ({ documentAuthenticatedUnderHagueConvention := False
       documentEmanatesFromConventionParty := True } :
       Rule63HagueApostilleRecognition) := by
  simp [Rule63HagueApostilleSufficient]

structure Rule63DiscretionaryActualSignatureAcceptance where
  acceptingAuthorityIsCourtOrPublicOffice : Prop
  documentActuallySignedByPurportedSigner : Prop
  actualSignatureShownToSatisfactionOfAcceptingAuthority : Prop
  courtOrPublicOfficeAcceptsWithoutRule63Authentication : Prop

/-- Rule 63(4) is a discretionary acceptance power, not an ordinary
    authentication route. Its conditions constrain an actual acceptance. -/
def Rule63DiscretionaryActualSignatureAcceptanceCompliant
    (a : Rule63DiscretionaryActualSignatureAcceptance) : Prop :=
  a.courtOrPublicOfficeAcceptsWithoutRule63Authentication →
    (a.acceptingAuthorityIsCourtOrPublicOffice ∧
      a.documentActuallySignedByPurportedSigner ∧
      a.actualSignatureShownToSatisfactionOfAcceptingAuthority)

theorem rule63_discretionary_acceptance_requires_actual_signature_shown_to_authority
    (a : Rule63DiscretionaryActualSignatureAcceptance)
    (h : Rule63DiscretionaryActualSignatureAcceptanceCompliant a)
    (haccepted : a.courtOrPublicOfficeAcceptsWithoutRule63Authentication) :
    a.acceptingAuthorityIsCourtOrPublicOffice ∧
      a.documentActuallySignedByPurportedSigner ∧
      a.actualSignatureShownToSatisfactionOfAcceptingAuthority :=
  h haccepted

example : Rule63DiscretionaryActualSignatureAcceptanceCompliant
    ({ acceptingAuthorityIsCourtOrPublicOffice := True
       documentActuallySignedByPurportedSigner := True
       actualSignatureShownToSatisfactionOfAcceptingAuthority := True
       courtOrPublicOfficeAcceptsWithoutRule63Authentication := False } :
       Rule63DiscretionaryActualSignatureAcceptance) := by
  simp [Rule63DiscretionaryActualSignatureAcceptanceCompliant]

example : Rule63DiscretionaryActualSignatureAcceptanceCompliant
    ({ acceptingAuthorityIsCourtOrPublicOffice := True
       documentActuallySignedByPurportedSigner := True
       actualSignatureShownToSatisfactionOfAcceptingAuthority := True
       courtOrPublicOfficeAcceptsWithoutRule63Authentication := True } :
       Rule63DiscretionaryActualSignatureAcceptance) := by
  simp [Rule63DiscretionaryActualSignatureAcceptanceCompliant]

example : ¬ Rule63DiscretionaryActualSignatureAcceptanceCompliant
    ({ acceptingAuthorityIsCourtOrPublicOffice := True
       documentActuallySignedByPurportedSigner := False
       actualSignatureShownToSatisfactionOfAcceptingAuthority := True
       courtOrPublicOfficeAcceptsWithoutRule63Authentication := True } :
       Rule63DiscretionaryActualSignatureAcceptance) := by
  simp [Rule63DiscretionaryActualSignatureAcceptanceCompliant]

/-! ## Rule 64 — destruction of documents -/

structure DocumentDestruction where
  matterAdjudicated : Prop
  matterWithdrawn : Prop
  yearsSinceLastDocumentFiled : Nat
  ArchivesActRequirementsObserved : Prop
  documentsFiledInRegistrarOffice : Prop
  documentsRelateToMatter : Prop
  registrarAuthorisesDestruction : Prop

/-- Rule 64 gives the registrar a power to authorise destruction only where
    the matter is neither adjudicated nor withdrawn, three years have elapsed
    since the last filing, the documents are held in the registrar's office
    and relate to that matter, and the Archives Act is observed. -/
def RegistrarMayDestroyDocuments (d : DocumentDestruction) : Prop :=
  ¬ d.matterAdjudicated ∧ ¬ d.matterWithdrawn ∧
  d.yearsSinceLastDocumentFiled ≥ 3 ∧
  d.ArchivesActRequirementsObserved ∧
  d.documentsFiledInRegistrarOffice ∧ d.documentsRelateToMatter

/-- Eligibility is not the same as the registrar's actual discretionary
    authorisation. Destruction is authorised only when the power exists and
    the registrar exercises it. -/
def Rule64DestructionAuthorised (d : DocumentDestruction) : Prop :=
  RegistrarMayDestroyDocuments d ∧ d.registrarAuthorisesDestruction

example : RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 2
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := True
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := True
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := False
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := False
       documentsRelateToMatter := True
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

example : ¬ RegistrarMayDestroyDocuments
    ({ matterAdjudicated := False
       matterWithdrawn := False
       yearsSinceLastDocumentFiled := 3
       ArchivesActRequirementsObserved := True
       documentsFiledInRegistrarOffice := True
       documentsRelateToMatter := False
       registrarAuthorisesDestruction := True } : DocumentDestruction) := by
  simp [RegistrarMayDestroyDocuments]

theorem rule64_permission_does_not_compel_authorisation :
    ∃ d : DocumentDestruction,
      RegistrarMayDestroyDocuments d ∧ ¬ Rule64DestructionAuthorised d := by
  refine ⟨{ matterAdjudicated := False
            matterWithdrawn := False
            yearsSinceLastDocumentFiled := 3
            ArchivesActRequirementsObserved := True
            documentsFiledInRegistrarOffice := True
            documentsRelateToMatter := True
            registrarAuthorisesDestruction := False }, ?_⟩
  constructor
  · simp [RegistrarMayDestroyDocuments]
  · simp [Rule64DestructionAuthorised, RegistrarMayDestroyDocuments]

/-! ## Rule 65 — commissioners -/

/-! ## Rule 66 — duration of writs -/


/-! ## Rules 62, 63 and 65 — filing standards, foreign authentication exceptions and commissioner administration -/

structure Rule62FilingAndInspection where
  matterHeardByMultipleJudges : Prop
  copiesFiledForEachAdditionalJudge : Prop
  documentIsExhibitOrFacsimile : Prop
  documentLegible : Prop
  documentPrintedOrTypedInPermanentBlackOrBlueBlackInk : Prop
  documentIsReproducedByAnyMethod : Prop
  reproductionOnSuitablePaper : Prop
  reproductionClearAndLegible : Prop
  documentOnGoodQualityPaper : Prop
  documentA4AndOneSided : Prop
  documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar : Prop
  documentDividedIntoConciseConsecutivelyNumberedParagraphs : Prop
  applicantOrPlaintiffResponsibleForHearing : Prop
  daysBeforeHearingDocumentsCollated : Nat
  pagesConsecutivelyNumberedAndSuitablySecured : Prop
  completeIndexPreparedAndDelivered : Prop
  respondentAffidavitFiled : Prop
  respondentRepresented : Prop
  firstPageBearsFilingAttorneyNameAndAddress : Prop
  documentNonCompliantWithRule62 : Prop
  registrarElectsToRejectDocument : Prop
  partyToCause : Prop
  personalInterestInCause : Prop
  registrarGrantsLeaveOnGoodCause : Prop
  inspectionOrCopyMadeAtRegistrarsOffice : Prop

def Rule62FilingAndInspectionCompliant (f : Rule62FilingAndInspection) : Prop :=
  (f.matterHeardByMultipleJudges →
    f.copiesFiledForEachAdditionalJudge) ∧
  (¬ f.documentIsExhibitOrFacsimile →
    (f.documentLegible ∧
      f.documentOnGoodQualityPaper ∧
      f.documentA4AndOneSided ∧
      (f.documentPrintedOrTypedInPermanentBlackOrBlueBlackInk ∨
        (f.documentIsReproducedByAnyMethod ∧
          f.reproductionOnSuitablePaper ∧
          f.reproductionClearAndLegible)))) ∧
  (f.documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar →
    f.documentDividedIntoConciseConsecutivelyNumberedParagraphs) ∧
  (f.applicantOrPlaintiffResponsibleForHearing →
    (f.daysBeforeHearingDocumentsCollated ≥ 5 ∧
      f.pagesConsecutivelyNumberedAndSuitablySecured ∧
      f.completeIndexPreparedAndDelivered)) ∧
  (f.respondentAffidavitFiled ∧ f.respondentRepresented →
    f.firstPageBearsFilingAttorneyNameAndAddress) ∧
  (f.registrarElectsToRejectDocument → f.documentNonCompliantWithRule62) ∧
  (f.inspectionOrCopyMadeAtRegistrarsOffice →
    ((f.partyToCause ∨ f.personalInterestInCause) ∧
      f.registrarGrantsLeaveOnGoodCause))

structure Rule63ForeignDocumentExceptions where
  documentExecutedOutsideRepublic : Prop
  excludedAffidavitOrDeclarationBeforePrescribedOfficer : Prop
  noSealOfOfficeOnAuthenticatingOfficer : Prop
  officerCertifiesAbsenceOfSealUnderSignature : Prop
  powerOfAttorneyExecutedInLesothoBotswanaOrEswatini : Prop
  authorityForMagistratesCourtProceedings : Prop
  powerOfAttorneyAppearsDulySigned : Prop
  signatureAttestedByTwoCompetentWitnesses : Prop
  authenticationDispensedWithForSpecifiedPowerOfAttorney : Prop

def Rule63ForeignDocumentExceptionsCompliant
    (d : Rule63ForeignDocumentExceptions) : Prop :=
  (d.documentExecutedOutsideRepublic ∧
      ¬ d.excludedAffidavitOrDeclarationBeforePrescribedOfficer ∧
      d.noSealOfOfficeOnAuthenticatingOfficer →
    d.officerCertifiesAbsenceOfSealUnderSignature) ∧
  (d.powerOfAttorneyExecutedInLesothoBotswanaOrEswatini ∧
      d.authorityForMagistratesCourtProceedings →
    (d.authenticationDispensedWithForSpecifiedPowerOfAttorney ∧
      d.powerOfAttorneyAppearsDulySigned ∧
      d.signatureAttestedByTwoCompetentWitnesses))

structure Rule65CommissionerAppointmentAndNotice where
  appointedByHighCourtDivision : Prop
  appointedForAffidavitsOutsideRepublic : Prop
  personResidesWithinRepublic : Prop
  newlyAppointedAsForeignCommissioner : Prop
  eligibleForEnrolmentInOtherDivisions : Prop
  becomesCommissionerOfHighCourt : Prop
  appointingRegistrarNotifiesAllOtherRegistrars : Prop
  nameAndAddressSentToOtherRegistrars : Prop

def Rule65CommissionerAppointmentCompliant
    (c : Rule65CommissionerAppointmentAndNotice) : Prop :=
  (c.newlyAppointedAsForeignCommissioner →
    (c.appointedByHighCourtDivision ∧
      c.appointedForAffidavitsOutsideRepublic ∧
      ¬ c.personResidesWithinRepublic)) ∧
  (c.appointedByHighCourtDivision ∧ c.appointedForAffidavitsOutsideRepublic →
    (c.becomesCommissionerOfHighCourt ∧
      c.eligibleForEnrolmentInOtherDivisions ∧
      c.appointingRegistrarNotifiesAllOtherRegistrars ∧
      c.nameAndAddressSentToOtherRegistrars)) ∧
  (c.eligibleForEnrolmentInOtherDivisions →
    (c.appointedByHighCourtDivision ∧
      c.appointedForAffidavitsOutsideRepublic))

/-- Appointment for taking affidavits outside the Republic confers the
    cross-Division enrolment entitlement by operation of Rule 65. -/
theorem rule65_appointment_confers_cross_division_enrolment
    (c : Rule65CommissionerAppointmentAndNotice)
    (h : Rule65CommissionerAppointmentCompliant c)
    (happointed : c.appointedByHighCourtDivision)
    (hforeign : c.appointedForAffidavitsOutsideRepublic) :
    c.eligibleForEnrolmentInOtherDivisions :=
  (h.2.1 ⟨happointed, hforeign⟩).2.1

/-- The appointing Division's registrar must circulate the appointee's name
    and address to registrars of all other Divisions. -/
theorem rule65_appointment_makes_person_commissioner_of_high_court
    (c : Rule65CommissionerAppointmentAndNotice)
    (h : Rule65CommissionerAppointmentCompliant c)
    (happointed : c.appointedByHighCourtDivision)
    (hforeign : c.appointedForAffidavitsOutsideRepublic) :
    c.becomesCommissionerOfHighCourt :=
  (h.2.1 ⟨happointed, hforeign⟩).1

theorem rule65_appointment_triggers_registrar_circulation
    (c : Rule65CommissionerAppointmentAndNotice)
    (h : Rule65CommissionerAppointmentCompliant c)
    (happointed : c.appointedByHighCourtDivision)
    (hforeign : c.appointedForAffidavitsOutsideRepublic) :
    c.appointingRegistrarNotifiesAllOtherRegistrars ∧
      c.nameAndAddressSentToOtherRegistrars :=
  ⟨(h.2.1 ⟨happointed, hforeign⟩).2.2.1,
    (h.2.1 ⟨happointed, hforeign⟩).2.2.2⟩

example : Rule65CommissionerAppointmentCompliant
    ({ appointedByHighCourtDivision := True
       appointedForAffidavitsOutsideRepublic := True
       personResidesWithinRepublic := False
       newlyAppointedAsForeignCommissioner := True
       eligibleForEnrolmentInOtherDivisions := True
       becomesCommissionerOfHighCourt := True
       appointingRegistrarNotifiesAllOtherRegistrars := True
       nameAndAddressSentToOtherRegistrars := True } :
       Rule65CommissionerAppointmentAndNotice) := by
  simp [Rule65CommissionerAppointmentCompliant]

example : ¬ Rule65CommissionerAppointmentCompliant
    ({ appointedByHighCourtDivision := True
       appointedForAffidavitsOutsideRepublic := True
       personResidesWithinRepublic := True
       newlyAppointedAsForeignCommissioner := True
       eligibleForEnrolmentInOtherDivisions := True
       becomesCommissionerOfHighCourt := True
       appointingRegistrarNotifiesAllOtherRegistrars := True
       nameAndAddressSentToOtherRegistrars := True } :
       Rule65CommissionerAppointmentAndNotice) := by
  simp [Rule65CommissionerAppointmentCompliant]

example : ¬ Rule65CommissionerAppointmentCompliant
    ({ appointedByHighCourtDivision := True
       appointedForAffidavitsOutsideRepublic := True
       personResidesWithinRepublic := False
       newlyAppointedAsForeignCommissioner := False
       eligibleForEnrolmentInOtherDivisions := True
       becomesCommissionerOfHighCourt := True
       appointingRegistrarNotifiesAllOtherRegistrars := False
       nameAndAddressSentToOtherRegistrars := True } :
       Rule65CommissionerAppointmentAndNotice) := by
  simp [Rule65CommissionerAppointmentCompliant]

def rule62ReproducedDocumentFixture : Rule62FilingAndInspection :=
  { matterHeardByMultipleJudges := False
    copiesFiledForEachAdditionalJudge := False
    documentIsExhibitOrFacsimile := False
    documentLegible := True
    documentPrintedOrTypedInPermanentBlackOrBlueBlackInk := False
    documentIsReproducedByAnyMethod := True
    reproductionOnSuitablePaper := True
    reproductionClearAndLegible := True
    documentOnGoodQualityPaper := True
    documentA4AndOneSided := True
    documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := False
    documentDividedIntoConciseConsecutivelyNumberedParagraphs := False
    applicantOrPlaintiffResponsibleForHearing := False
    daysBeforeHearingDocumentsCollated := 0
    pagesConsecutivelyNumberedAndSuitablySecured := False
    completeIndexPreparedAndDelivered := False
    respondentAffidavitFiled := False
    respondentRepresented := False
    firstPageBearsFilingAttorneyNameAndAddress := False
    documentNonCompliantWithRule62 := False
    registrarElectsToRejectDocument := False
    partyToCause := False
    personalInterestInCause := False
    registrarGrantsLeaveOnGoodCause := False
    inspectionOrCopyMadeAtRegistrarsOffice := False }

example : Rule62FilingAndInspectionCompliant rule62ReproducedDocumentFixture := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with documentOnGoodQualityPaper := False } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]


example : ¬ Rule62FilingAndInspectionCompliant
    ({ matterHeardByMultipleJudges := False
       copiesFiledForEachAdditionalJudge := False
       documentIsExhibitOrFacsimile := False
       documentLegible := True
       documentPrintedOrTypedInPermanentBlackOrBlueBlackInk := False
       documentIsReproducedByAnyMethod := True
       reproductionOnSuitablePaper := False
       reproductionClearAndLegible := True
       documentOnGoodQualityPaper := True
       documentA4AndOneSided := True
       documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := False
       documentDividedIntoConciseConsecutivelyNumberedParagraphs := False
       applicantOrPlaintiffResponsibleForHearing := False
       daysBeforeHearingDocumentsCollated := 0
       pagesConsecutivelyNumberedAndSuitablySecured := False
       completeIndexPreparedAndDelivered := False
       respondentAffidavitFiled := False
       respondentRepresented := False
       firstPageBearsFilingAttorneyNameAndAddress := False
       documentNonCompliantWithRule62 := False
       registrarElectsToRejectDocument := False
       partyToCause := False
       personalInterestInCause := False
       registrarGrantsLeaveOnGoodCause := False
       inspectionOrCopyMadeAtRegistrarsOffice := False } : Rule62FilingAndInspection) := by
  simp [Rule62FilingAndInspectionCompliant]

/-- Rule 62(4): the applicant/plaintiff must complete the indexed,
    secured and consecutively numbered hearing papers at least five days
    before the hearing. -/
example : ¬ Rule62FilingAndInspectionCompliant
    ({ matterHeardByMultipleJudges := False
       copiesFiledForEachAdditionalJudge := False
       documentIsExhibitOrFacsimile := False
       documentLegible := True
       documentPrintedOrTypedInPermanentBlackOrBlueBlackInk := True
       documentIsReproducedByAnyMethod := False
       reproductionOnSuitablePaper := False
       reproductionClearAndLegible := False
       documentOnGoodQualityPaper := True
       documentA4AndOneSided := True
       documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := False
       documentDividedIntoConciseConsecutivelyNumberedParagraphs := False
       applicantOrPlaintiffResponsibleForHearing := True
       daysBeforeHearingDocumentsCollated := 4
       pagesConsecutivelyNumberedAndSuitablySecured := True
       completeIndexPreparedAndDelivered := True
       respondentAffidavitFiled := False
       respondentRepresented := False
       firstPageBearsFilingAttorneyNameAndAddress := False
       documentNonCompliantWithRule62 := False
       registrarElectsToRejectDocument := False
       partyToCause := False
       personalInterestInCause := False
       registrarGrantsLeaveOnGoodCause := False
       inspectionOrCopyMadeAtRegistrarsOffice := False } : Rule62FilingAndInspection) := by
  simp [Rule62FilingAndInspectionCompliant]

example : ¬ Rule62FilingAndInspectionCompliant
    ({ matterHeardByMultipleJudges := False
       copiesFiledForEachAdditionalJudge := False
       documentIsExhibitOrFacsimile := False
       documentLegible := True
       documentPrintedOrTypedInPermanentBlackOrBlueBlackInk := True
       documentIsReproducedByAnyMethod := False
       reproductionOnSuitablePaper := False
       reproductionClearAndLegible := False
       documentOnGoodQualityPaper := True
       documentA4AndOneSided := True
       documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := False
       documentDividedIntoConciseConsecutivelyNumberedParagraphs := False
       applicantOrPlaintiffResponsibleForHearing := True
       daysBeforeHearingDocumentsCollated := 5
       pagesConsecutivelyNumberedAndSuitablySecured := True
       completeIndexPreparedAndDelivered := False
       respondentAffidavitFiled := False
       respondentRepresented := False
       firstPageBearsFilingAttorneyNameAndAddress := False
       documentNonCompliantWithRule62 := False
       registrarElectsToRejectDocument := False
       partyToCause := False
       personalInterestInCause := False
       registrarGrantsLeaveOnGoodCause := False
       inspectionOrCopyMadeAtRegistrarsOffice := False } : Rule62FilingAndInspection) := by
  simp [Rule62FilingAndInspectionCompliant]

/-! Rule 62(3)–(7) paragraph, bundle, respondent-affidavit,
    rejection and inspection boundary witnesses. -/

example : Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := True
      documentDividedIntoConciseConsecutivelyNumberedParagraphs := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      documentIsStatedCaseAffidavitGroundsOfAppealOrSimilar := True
      documentDividedIntoConciseConsecutivelyNumberedParagraphs := False } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      applicantOrPlaintiffResponsibleForHearing := True
      daysBeforeHearingDocumentsCollated := 5
      pagesConsecutivelyNumberedAndSuitablySecured := True
      completeIndexPreparedAndDelivered := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      applicantOrPlaintiffResponsibleForHearing := True
      daysBeforeHearingDocumentsCollated := 5
      pagesConsecutivelyNumberedAndSuitablySecured := False
      completeIndexPreparedAndDelivered := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      respondentAffidavitFiled := True
      respondentRepresented := True
      firstPageBearsFilingAttorneyNameAndAddress := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      respondentAffidavitFiled := True
      respondentRepresented := True
      firstPageBearsFilingAttorneyNameAndAddress := False } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      documentNonCompliantWithRule62 := True
      registrarElectsToRejectDocument := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      documentNonCompliantWithRule62 := False
      registrarElectsToRejectDocument := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      partyToCause := True
      registrarGrantsLeaveOnGoodCause := True
      inspectionOrCopyMadeAtRegistrarsOffice := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

example : ¬ Rule62FilingAndInspectionCompliant
    { rule62ReproducedDocumentFixture with
      personalInterestInCause := False
      partyToCause := False
      registrarGrantsLeaveOnGoodCause := True
      inspectionOrCopyMadeAtRegistrarsOffice := True } := by
  simp [Rule62FilingAndInspectionCompliant, rule62ReproducedDocumentFixture]

theorem rule62_multiple_judge_hearing_requires_additional_copies
    (f : Rule62FilingAndInspection)
    (h : Rule62FilingAndInspectionCompliant f)
    (hmultiple : f.matterHeardByMultipleJudges) :
    f.copiesFiledForEachAdditionalJudge := h.1 hmultiple

theorem rule63_no_seal_requires_officer_certificate
    (d : Rule63ForeignDocumentExceptions)
    (h : Rule63ForeignDocumentExceptionsCompliant d)
    (houtside : d.documentExecutedOutsideRepublic)
    (hnotexcluded : ¬ d.excludedAffidavitOrDeclarationBeforePrescribedOfficer)
    (hnoseal : d.noSealOfOfficeOnAuthenticatingOfficer) :
    d.officerCertifiesAbsenceOfSealUnderSignature :=
  h.1 ⟨houtside, hnotexcluded, hnoseal⟩

theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner
    (c : Rule65CommissionerAppointmentAndNotice)
    (h : Rule65CommissionerAppointmentCompliant c)
    (hnew : c.newlyAppointedAsForeignCommissioner) :
    ¬ c.personResidesWithinRepublic :=
  (h.1 hnew).2.2


/-! ## Rules 64A and 66 — criminal archive scope and prescription-qualified writ duration -/

structure Rule64ACriminalArchiveScope where
  recordIsMinuteOfEvidenceOrProceedingsInCriminalCase : Prop
  criminalProceedingsDisposed : Prop
  thirtyYearsElapsedAfterDisposal : Prop
  transferToArchivesDepotUnderArchivesActSection5 : Prop

/-- The mandatory transfer trigger is confined to minutes of evidence or
    proceedings in a criminal case, after disposal, once 30 years have elapsed. -/
def Rule64ATransferRequired
    (r : Rule64ACriminalArchiveScope) : Prop :=
  r.recordIsMinuteOfEvidenceOrProceedingsInCriminalCase ∧
    r.criminalProceedingsDisposed ∧ r.thirtyYearsElapsedAfterDisposal

/-- Compliance requires transfer whenever the complete statutory trigger is met.
    Records outside the defined class, undisposed cases, and periods under 30
    years do not activate this Rule 64A duty. -/
def Rule64ACriminalArchiveTransferCompliant
    (r : Rule64ACriminalArchiveScope) : Prop :=
  Rule64ATransferRequired r →
    r.transferToArchivesDepotUnderArchivesActSection5

theorem rule64a_criminal_minutes_transfer_after_thirty_years
    (r : Rule64ACriminalArchiveScope)
    (h : Rule64ACriminalArchiveTransferCompliant r)
    (hscope : r.recordIsMinuteOfEvidenceOrProceedingsInCriminalCase)
    (hdisposed : r.criminalProceedingsDisposed)
    (h30 : r.thirtyYearsElapsedAfterDisposal) :
    r.transferToArchivesDepotUnderArchivesActSection5 :=
  h ⟨hscope, hdisposed, h30⟩

example : Rule64ATransferRequired
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := True
       criminalProceedingsDisposed := True
       thirtyYearsElapsedAfterDisposal := True
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ATransferRequired]

example : ¬ Rule64ATransferRequired
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := True
       criminalProceedingsDisposed := True
       thirtyYearsElapsedAfterDisposal := False
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ATransferRequired]

example : ¬ Rule64ATransferRequired
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := False
       criminalProceedingsDisposed := True
       thirtyYearsElapsedAfterDisposal := True
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ATransferRequired]

example : ¬ Rule64ATransferRequired
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := True
       criminalProceedingsDisposed := False
       thirtyYearsElapsedAfterDisposal := True
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ATransferRequired]

example : Rule64ACriminalArchiveTransferCompliant
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := True
       criminalProceedingsDisposed := True
       thirtyYearsElapsedAfterDisposal := False
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ACriminalArchiveTransferCompliant, Rule64ATransferRequired]

example : ¬ Rule64ACriminalArchiveTransferCompliant
    ({ recordIsMinuteOfEvidenceOrProceedingsInCriminalCase := True
       criminalProceedingsDisposed := True
       thirtyYearsElapsedAfterDisposal := True
       transferToArchivesDepotUnderArchivesActSection5 := False } :
       Rule64ACriminalArchiveScope) := by
  simp [Rule64ACriminalArchiveTransferCompliant, Rule64ATransferRequired]

structure Rule66WritPrescriptionStatus where
  writIssuedForJudgment : Prop
  judgmentSatisfiedInFull : Prop
  prescriptionActSection11aIIAllowsExecution : Prop

def Rule66ExecutionWithoutRenewalPermitted
    (w : Rule66WritPrescriptionStatus) : Prop :=
  w.writIssuedForJudgment ∧ ¬ w.judgmentSatisfiedInFull ∧
    w.prescriptionActSection11aIIAllowsExecution

theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal
    (w : Rule66WritPrescriptionStatus)
    (h : Rule66ExecutionWithoutRenewalPermitted w) :
    w.writIssuedForJudgment ∧ ¬ w.judgmentSatisfiedInFull ∧
      w.prescriptionActSection11aIIAllowsExecution :=
  ⟨h.1, h.2.1, h.2.2⟩

example : Rule66ExecutionWithoutRenewalPermitted
    ({ writIssuedForJudgment := True
       judgmentSatisfiedInFull := False
       prescriptionActSection11aIIAllowsExecution := True } :
       Rule66WritPrescriptionStatus) := by
  simp [Rule66ExecutionWithoutRenewalPermitted]

example : ¬ Rule66ExecutionWithoutRenewalPermitted
    ({ writIssuedForJudgment := False
       judgmentSatisfiedInFull := False
       prescriptionActSection11aIIAllowsExecution := True } :
       Rule66WritPrescriptionStatus) := by
  simp [Rule66ExecutionWithoutRenewalPermitted]

example : ¬ Rule66ExecutionWithoutRenewalPermitted
    ({ writIssuedForJudgment := True
       judgmentSatisfiedInFull := True
       prescriptionActSection11aIIAllowsExecution := True } :
       Rule66WritPrescriptionStatus) := by
  simp [Rule66ExecutionWithoutRenewalPermitted]

example : ¬ Rule66ExecutionWithoutRenewalPermitted
    ({ writIssuedForJudgment := True
       judgmentSatisfiedInFull := False
       prescriptionActSection11aIIAllowsExecution := False } :
       Rule66WritPrescriptionStatus) := by
  simp [Rule66ExecutionWithoutRenewalPermitted]

/-! ## Rule 67A — costs -/

structure CostsAssessment where
  courtAwardsCosts : Prop
  scaleSpecifiedInOrder : Prop
  rule69ScaleAApplicableByDefault : Prop
  taxationByTaxingMaster : Prop

def ValidCostsAssessment (c : CostsAssessment) : Prop :=
  c.taxationByTaxingMaster ∧
  (c.courtAwardsCosts ∧ ¬ c.scaleSpecifiedInOrder →
    c.rule69ScaleAApplicableByDefault)


/-! ## Rule 40 — assistance to indigent litigants -/

structure IndigentLitigantApplication where
  naturalPerson : Prop
  doesNotQualifyForLegalAid : Prop
  financialAffidavitFiled : Prop
  propertyValueExcludingListedExemptions : Nat
  unableToProvideThresholdFromEarningsWithinReasonableTime : Prop
  practitionersActGratuitously : Prop
  advocateCertificateOfProbabilisCausa : Prop

def ValidIndigentLitigantApplication (a : IndigentLitigantApplication) : Prop :=
  a.naturalPerson ∧ a.doesNotQualifyForLegalAid ∧
  a.financialAffidavitFiled ∧
  a.propertyValueExcludingListedExemptions < 640000 ∧
  a.unableToProvideThresholdFromEarningsWithinReasonableTime ∧
  a.practitionersActGratuitously ∧
  a.advocateCertificateOfProbabilisCausa

/-! ## Rule 47A — legal-aid security exemption -/

structure LegalAidSecurityPosition where
  legalAidByStatutoryBoard : Prop
  courtDirectsSecurityDespiteLegalAid : Prop

def ExemptFromOpposingPartySecurity (s : LegalAidSecurityPosition) : Prop :=
  s.legalAidByStatutoryBoard ∧ ¬ s.courtDirectsSecurityDespiteLegalAid

/-! ## Rule 71 — repeal and scheduled preservation -/

structure LegacyRuleDisposition where
  preservedByAppendedSchedule : Prop
  repealed : Prop

def ValidRule71Disposition (r : LegacyRuleDisposition) : Prop :=
  (r.preservedByAppendedSchedule → ¬ r.repealed) ∧
  (¬ r.preservedByAppendedSchedule → r.repealed)


/-! ## Rule 38 — procuring evidence for trial -/

structure TrialSubpoena where
  witnessCount : Nat
  sheriffService : Prop
  form16SubstantiallyFollowed : Prop

def ValidTrialSubpoena (s : TrialSubpoena) : Prop :=
  1 ≤ s.witnessCount ∧ s.witnessCount ≤ 4 ∧
  s.sheriffService ∧ s.form16SubstantiallyFollowed

structure DocumentProductionSubpoena where
  documentSpecified : Prop
  form16ASubstantiallyFollowed : Prop
  privilegeClaimed : Prop
  daysToLodgeWithRegistrar : Nat
  documentLodged : Prop
  daysToNotifyOtherPartiesAfterLodgement : Nat
  otherPartiesNotified : Prop
  registrarSetsProtectiveInspectionConditions : Prop
  conditionsCommunicatedToOtherParties : Prop
  inspectionAndCopyingOccurred : Prop
  documentReturnedAfterInspectionAndCopying : Prop

def ValidDocumentProduction (p : DocumentProductionSubpoena) : Prop :=
  p.documentSpecified ∧ p.form16ASubstantiallyFollowed ∧
  (¬ p.privilegeClaimed →
    (p.daysToLodgeWithRegistrar ≤ 10 ∧ p.documentLodged ∧
      p.registrarSetsProtectiveInspectionConditions ∧
      p.daysToNotifyOtherPartiesAfterLodgement ≤ 5 ∧
      p.otherPartiesNotified ∧ p.conditionsCommunicatedToOtherParties ∧
      (p.inspectionAndCopyingOccurred →
        p.documentReturnedAfterInspectionAndCopying)))

structure AffidavitEvidenceException where
  courtFindsSufficientReason : Prop
  courtOrdersEvidenceOnAffidavit : Prop
  otherPartyReasonablyRequiresCrossExamination : Prop
  witnessCanBeProduced : Prop

def AffidavitEvidencePermitted (e : AffidavitEvidenceException) : Prop :=
  e.courtFindsSufficientReason ∧ e.courtOrdersEvidenceOnAffidavit ∧
  ¬ (e.otherPartyReasonablyRequiresCrossExamination ∧ e.witnessCanBeProduced)

structure AudiovisualEvidenceApplication where
  applicationOnNotice : Prop
  courtConsidersConvenientOrInInterestsOfJustice : Prop
  draftOrderSupplied : Prop
  witnessIdentified : Prop
  witnessPremisesAddressed : Prop
  receivingPremisesAddressed : Prop

def ValidAudiovisualEvidenceApplication
    (a : AudiovisualEvidenceApplication) : Prop :=
  a.applicationOnNotice ∧
  a.courtConsidersConvenientOrInInterestsOfJustice ∧
  a.draftOrderSupplied ∧ a.witnessIdentified ∧
  a.witnessPremisesAddressed ∧ a.receivingPremisesAddressed


/-! ## Rule 37A — judicial case management -/

structure JudicialCaseManagementDesignation where
  noticeOfIntentionToDefendFiled : Prop
  categoryDesignatedByJudgePresident : Prop
  proceedingsOtherwiseDeterminedAppropriate : Prop

def SubjectToJudicialCaseManagement
    (d : JudicialCaseManagementDesignation) : Prop :=
  d.noticeOfIntentionToDefendFiled ∧
  (d.categoryDesignatedByJudgePresident ∨
    d.proceedingsOtherwiseDeterminedAppropriate)

structure TrialReadinessCertification where
  caseManagementConferenceHeld : Prop
  issuesResolvableWithoutTrialAddressed : Prop
  remainingTrialIssuesDefined : Prop
  rules35And36ApplicableRequirementsMet : Prop
  potentialTrialDelaysPreemptedAsFarAsPracticable : Prop
  judgeCertifiesTrialReady : Prop

def ValidTrialReadinessCertification
    (c : TrialReadinessCertification) : Prop :=
  c.judgeCertifiesTrialReady →
    (c.caseManagementConferenceHeld ∧
      c.issuesResolvableWithoutTrialAddressed ∧
      c.remainingTrialIssuesDefined ∧
      c.rules35And36ApplicableRequirementsMet ∧
      c.potentialTrialDelaysPreemptedAsFarAsPracticable)

structure CaseManagementConferencePreparation where
  conferenceScheduled : Prop
  daysBeforeConference : Nat
  courtFileOrderedSecuredPaginatedIndexed : Prop
  minuteDelivered : Prop
  issuesStatementDelivered : Prop

def ValidCaseManagementConferencePreparation
    (c : CaseManagementConferencePreparation) : Prop :=
  c.conferenceScheduled ∧
  (c.conferenceScheduled →
    (c.daysBeforeConference ≥ 2 ∧
      c.courtFileOrderedSecuredPaginatedIndexed ∧
      c.minuteDelivered ∧ c.issuesStatementDelivered))

structure CaseManagementJudicialSeparation where
  sameJudgeAsTrialJudge : Prop
  partiesAgreeInWriting : Prop

def ValidCaseManagementJudicialSeparation
    (s : CaseManagementJudicialSeparation) : Prop :=
  s.sameJudgeAsTrialJudge → s.partiesAgreeInWriting



structure CaseManagementComplianceLetter where
  beforeCloseOfPleadings : Prop
  partyFailedToMeetRuleTimeLimit : Prop
  registrarIssuesComplianceLetter : Prop
  partyFailsToAdhereToLetterDirection : Prop
  matterReferredToDesignatedCaseManagementJudge : Prop

def ValidCaseManagementComplianceLetter
    (l : CaseManagementComplianceLetter) : Prop :=
  (l.partyFailedToMeetRuleTimeLimit ∧ l.beforeCloseOfPleadings →
    l.registrarIssuesComplianceLetter) ∧
  (l.registrarIssuesComplianceLetter ∧
      l.partyFailsToAdhereToLetterDirection →
    l.matterReferredToDesignatedCaseManagementJudge)

def TrialMayProceedInJudiciallyManagedCase
    (trialDateAllocated caseCertifiedTrialReady : Prop) : Prop :=
  trialDateAllocated → caseCertifiedTrialReady

structure CaseManagementDiscoveryDirection where
  judgeConsidersDiscoveryDirectionMayExpediteReadiness : Prop
  judgeDirectsDiscoverySteps : Prop

def ValidCaseManagementDiscoveryDirection
    (d : CaseManagementDiscoveryDirection) : Prop :=
  d.judgeDirectsDiscoverySteps →
    d.judgeConsidersDiscoveryDirectionMayExpediteReadiness

structure CaseManagementConferenceNotice where
  registrarIssuesNoticeAfterTrialDateApplication : Prop
  noticeSentElectronicallyToRule17Or19Addresses : Prop
  dateTimeAndPlaceSpecified : Prop
  caseManagementJudgeNamedIfAvailable : Prop
  preTrialMeetingRequiredBeforeConference : Prop

def ValidCaseManagementConferenceNotice
    (n : CaseManagementConferenceNotice) : Prop :=
  n.registrarIssuesNoticeAfterTrialDateApplication →
    (n.noticeSentElectronicallyToRule17Or19Addresses ∧
      n.dateTimeAndPlaceSpecified ∧
      n.caseManagementJudgeNamedIfAvailable ∧
      n.preTrialMeetingRequiredBeforeConference)

structure CaseManagementConferenceMinute where
  partiesPositionsOnEveryRule37ASubrule10IssueRecorded : Prop
  outstandingReadinessStepsExplicitlyIdentified : Prop
  mutuallyBindingTimetableForOutstandingStepsRecorded : Prop
  agreedByParties : Prop
  signedByFilingPartyIfNoAgreement : Prop
  explanationForDisagreementIncluded : Prop

def ValidCaseManagementConferenceMinute
    (m : CaseManagementConferenceMinute) : Prop :=
  m.partiesPositionsOnEveryRule37ASubrule10IssueRecorded ∧
  (m.outstandingReadinessStepsExplicitlyIdentified →
    m.mutuallyBindingTimetableForOutstandingStepsRecorded) ∧
  (¬ m.agreedByParties →
    (m.signedByFilingPartyIfNoAgreement ∧
      m.explanationForDisagreementIncluded))

structure CaseManagementDetailedIssuesStatement where
  undisputedIssuesIdentified : Prop
  disputedIssuesDescribed : Prop
  respectiveContentionsForEachDisputedIssueSetOut : Prop

def ValidCaseManagementDetailedIssuesStatement
    (s : CaseManagementDetailedIssuesStatement) : Prop :=
  s.undisputedIssuesIdentified ∧ s.disputedIssuesDescribed ∧
  s.respectiveContentionsForEachDisputedIssueSetOut

structure CaseManagementPreTrialMeetingAgenda where
  rules35_36And37Subrule6MattersAddressed : Prop
  admissionsAndEnquiriesToNarrowIssuesAddressed : Prop
  timetableForOutstandingReadinessStepsAddressed : Prop
  expertWitnessesAndSingleJointExpertFeasibilityAddressed : Prop
  witnessesAndBroadNatureOfEvidenceIdentified : Prop
  refereeReferralPossibilityAddressed : Prop
  electronicDocumentDiscoveryAddressed : Prop
  videoConferenceEvidenceAddressed : Prop
  trialDatesAndEstimatedDurationAddressed : Prop
  otherReadinessMattersAddressed : Prop

def ValidCaseManagementPreTrialMeetingAgenda
    (a : CaseManagementPreTrialMeetingAgenda) : Prop :=
  a.rules35_36And37Subrule6MattersAddressed ∧
  a.admissionsAndEnquiriesToNarrowIssuesAddressed ∧
  a.timetableForOutstandingReadinessStepsAddressed ∧
  a.expertWitnessesAndSingleJointExpertFeasibilityAddressed ∧
  a.witnessesAndBroadNatureOfEvidenceIdentified ∧
  a.refereeReferralPossibilityAddressed ∧
  a.electronicDocumentDiscoveryAddressed ∧
  a.videoConferenceEvidenceAddressed ∧
  a.trialDatesAndEstimatedDurationAddressed ∧
  a.otherReadinessMattersAddressed

structure CaseManagementConferenceJudgeEngagement where
  settlementOnAllOrSomeIssuesExplored : Prop
  voluntaryMediationConsideredIfAppropriate : Prop
  witnessNumbersLimitedWherePossible : Prop
  pointlessRepetitionAndAdmittedFactsAvoided : Prop
  issuesToBeTriedIdentifiedAndRecorded : Prop

def ValidCaseManagementConferenceJudgeEngagement
    (e : CaseManagementConferenceJudgeEngagement) : Prop :=
  e.settlementOnAllOrSomeIssuesExplored ∧
  e.voluntaryMediationConsideredIfAppropriate ∧
  e.witnessNumbersLimitedWherePossible ∧
  e.pointlessRepetitionAndAdmittedFactsAvoided ∧
  e.issuesToBeTriedIdentifiedAndRecorded

structure CaseManagementConferenceDecision where
  caseCertifiedTrialReady : Prop
  certificationRefused : Prop
  furtherTermsToAchieveReadinessImposed : Prop
  furtherConferenceOnFixedDateDirected : Prop
  caseStruckFromManagementRoll : Prop
  reEnrolmentOnlyAfterNonCompliancePurged : Prop
  expeditedOpposedInterlocutoryHearingDirected : Prop
  issuesSeparatedWithoutPartyAgreement : Prop
  conferenceDecisionsRecorded : Prop
  plaintiffDirectedToFileMinute : Prop
  costsOrderMade : Prop
  deBonisPropriisCostsAgainstLegalRepresentativeOrOtherPerson : Prop
  unreasonableFrustrationOfCaseManagementObjectives : Prop

def ValidCaseManagementConferenceDecision
    (d : CaseManagementConferenceDecision) : Prop :=
  ¬ (d.caseCertifiedTrialReady ∧ d.certificationRefused) ∧
  (d.caseStruckFromManagementRoll →
    d.reEnrolmentOnlyAfterNonCompliancePurged) ∧
  (d.deBonisPropriisCostsAgainstLegalRepresentativeOrOtherPerson →
    (d.costsOrderMade ∧
      d.unreasonableFrustrationOfCaseManagementObjectives)) ∧
  (d.plaintiffDirectedToFileMinute → d.conferenceDecisionsRecorded)

structure CaseManagementRecordForTrial where
  minutesIncludedInCourtFile : Prop
  judicialDirectionsIncludedInCourtFile : Prop
  issuesToBeTriedRecordIncluded : Prop
  settlementDiscussionsExcluded : Prop
  settlementOffersExcluded : Prop
  trialJudgeMayHaveRegardToRecord : Prop

def ValidCaseManagementRecordForTrial
    (r : CaseManagementRecordForTrial) : Prop :=
  r.minutesIncludedInCourtFile ∧
  r.judicialDirectionsIncludedInCourtFile ∧
  r.issuesToBeTriedRecordIncluded ∧
  r.settlementDiscussionsExcluded ∧ r.settlementOffersExcluded ∧
  r.trialJudgeMayHaveRegardToRecord

structure CaseManagementFailureCosts where
  partyFailedToAdhereToRule37A : Prop
  adverseCostsOrderMade : Prop

def ValidCaseManagementFailureCosts
    (c : CaseManagementFailureCosts) : Prop :=
  c.adverseCostsOrderMade → c.partyFailedToAdhereToRule37A

def Rule37ARequiresDifferentCaseManagementAndTrialJudges
    (s : CaseManagementJudicialSeparation) : Prop :=
  ¬ s.partiesAgreeInWriting → ¬ s.sameJudgeAsTrialJudge

/-! ## Rule 49 — civil appeals from the High Court -/

structure HighCourtAppealLeave where
  leaveRequestedAtJudgment : Prop
  daysAfterOrderOrLaterReasons : Nat
  applicationForLeaveDelivered : Prop
  goodCauseForExtension : Prop

def ValidHighCourtAppealLeave (a : HighCourtAppealLeave) : Prop :=
  a.leaveRequestedAtJudgment ∨
  (a.applicationForLeaveDelivered ∧
    (a.daysAfterOrderOrLaterReasons ≤ 15 ∨ a.goodCauseForExtension))

structure HighCourtAppealNotice where
  leaveGranted : Prop
  daysAfterLeaveGranted : Nat
  noticeDeliveredToAllParties : Prop
  daysToCrossAppeal : Nat
  crossAppealDelivered : Prop

def ValidHighCourtAppealNotice (a : HighCourtAppealNotice) : Prop :=
  (a.leaveGranted →
    (a.daysAfterLeaveGranted ≤ 20 ∧ a.noticeDeliveredToAllParties)) ∧
  (a.noticeDeliveredToAllParties →
    (a.crossAppealDelivered → a.daysToCrossAppeal ≤ 10))

structure HighCourtAppealSetDown where
  daysAfterNoticeOfAppeal : Nat
  appellantAppliedForHearingDate : Prop
  respondentAppliedAfterAppellantDefault : Prop
  daysAfterExpiryOfAppellantSixtyDayPeriod : Nat
  hearingDateApplicationMade : Prop
  recordFiledAndServed : Prop
  daysWrittenNoticeOfHearing : Nat

def ValidHighCourtAppealSetDown (a : HighCourtAppealSetDown) : Prop :=
  (a.appellantAppliedForHearingDate →
    a.daysAfterNoticeOfAppeal ≤ 60) ∧
  (a.respondentAppliedAfterAppellantDefault →
    a.daysAfterExpiryOfAppellantSixtyDayPeriod ≤ 10) ∧
  (a.hearingDateApplicationMade →
    (a.appellantAppliedForHearingDate ∨
      a.respondentAppliedAfterAppellantDefault) ∧
    a.recordFiledAndServed ∧ a.daysWrittenNoticeOfHearing ≥ 20)

/-! ## Rule 49(13) — appeal security, GN R.7532/2026

The 3 July 2026 amendment replaces automatic appellant security with an
application-based power. A party desiring security must establish good cause
and apply to either the court granting leave or the court of appeal. If the
court orders security, the registrar fixes its amount.
-/

inductive Rule49SecurityForum
  | courtGrantingLeave
  | courtOfAppeal
  deriving DecidableEq, Repr

structure Rule49AppealSecurity where
  securityDesiredByParty : Prop
  goodCauseShown : Prop
  applicationMade : Prop
  forum : Rule49SecurityForum
  courtOrdersSecurity : Prop
  registrarFixesAmount : Prop

def ValidRule49AppealSecurity (s : Rule49AppealSecurity) : Prop :=
  (s.applicationMade →
    (s.securityDesiredByParty ∧ s.goodCauseShown)) ∧
  (s.courtOrdersSecurity → s.applicationMade) ∧
  (s.courtOrdersSecurity → s.registrarFixesAmount)

theorem rule49_security_is_not_automatic
    (s : Rule49AppealSecurity) :
    ValidRule49AppealSecurity s →
      (s.courtOrdersSecurity → s.applicationMade) := by
  intro h
  exact h.2.1

theorem rule49_security_requires_good_cause
    (s : Rule49AppealSecurity) :
    ValidRule49AppealSecurity s →
      (s.applicationMade → s.goodCauseShown) := by
  intro h application
  exact (h.1 application).2

theorem rule49_registrar_fixes_ordered_security_amount
    (s : Rule49AppealSecurity) :
    ValidRule49AppealSecurity s →
      (s.courtOrdersSecurity → s.registrarFixesAmount) := by
  intro h
  exact h.2.2

/-- Rule 49(13) does not retain the former automatic-security condition
    tied to lodging the appeal record. The separate Rule 49(7) record/set-down
    requirements remain modelled in `HighCourtAppealSetDown`. -/
structure Rule49RecordSecurityInteraction where
  recordLodged : Prop
  securityApplicationMade : Prop
  securityOrdered : Prop
  registrarFixesAmount : Prop

def ValidRule49RecordSecurityInteraction
    (r : Rule49RecordSecurityInteraction) : Prop :=
  r.securityOrdered →
    (r.securityApplicationMade ∧ r.registrarFixesAmount)

/-- Negative regression: a record-lodging state without a security application
    or order remains admissible under the amended Rule 49(13). -/
theorem rule49_record_lodging_does_not_trigger_automatic_security :
    ∃ r : Rule49RecordSecurityInteraction,
      ValidRule49RecordSecurityInteraction r ∧
      r.recordLodged ∧
      ¬ r.securityApplicationMade ∧
      ¬ r.securityOrdered := by
  refine ⟨
    { recordLodged := True
      securityApplicationMade := False
      securityOrdered := False
      registrarFixesAmount := False },
    ?_, trivial, ?_, ?_⟩
  · intro ordered
    exact False.elim ordered
  · exact fun h => h
  · exact fun h => h

/-! ## Rule 51 — criminal appeals from magistrates' courts -/

structure MagistratesCriminalAppealNotice where
  daysBeforeHearing : Nat
  shorterPeriodAgreed : Prop
  noticeServedByHandOrRegisteredPost : Prop

def ValidMagistratesCriminalAppealNotice
    (n : MagistratesCriminalAppealNotice) : Prop :=
  (n.daysBeforeHearing ≥ 10 ∨ n.shorterPeriodAgreed) ∧
  n.noticeServedByHandOrRegisteredPost

/-! ## Rule 52 — criminal appeals to the Supreme Court of Appeal -/

structure SupremeCourtCriminalAppealRecord where
  qualifyingAppealOrReservedQuestion : Prop
  copiesLodgedWithSupremeCourtRegistrar : Nat
  firstRegistrarCertifiesOneCopy : Prop
  partialRecordAgreedByAppellantAndState : Prop
  onlyAgreedNecessaryPartsTransmitted : Prop

def ValidSupremeCourtCriminalAppealRecord
    (r : SupremeCourtCriminalAppealRecord) : Prop :=
  r.qualifyingAppealOrReservedQuestion ∧
  (r.partialRecordAgreedByAppellantAndState →
    r.onlyAgreedNecessaryPartsTransmitted) ∧
  (r.copiesLodgedWithSupremeCourtRegistrar = 6 ∧
    r.firstRegistrarCertifiesOneCopy)

/-! ## Rule 58 — interpleader -/

structure InterpleaderNotice where
  twoOrMoreAdverseClaimants : Prop
  applicantLiableOrExpectsToBeSued : Prop
  subjectMatterAndLiabilityStated : Prop
  claimParticularsPeriodDays : Nat
  furtherHearingPeriodDaysAfterClaims : Nat
  applicantAffidavitNoInterestExceptCosts : Prop
  applicantAffidavitNoCollusion : Prop
  applicantUndertakesToAbideByCourtDirection : Prop

def ValidInterpleaderNotice (i : InterpleaderNotice) : Prop :=
  i.twoOrMoreAdverseClaimants ∧ i.applicantLiableOrExpectsToBeSued ∧
  i.subjectMatterAndLiabilityStated ∧
  i.claimParticularsPeriodDays ≥ 15 ∧
  i.furtherHearingPeriodDaysAfterClaims ≥ 15 ∧
  i.applicantAffidavitNoInterestExceptCosts ∧
  i.applicantAffidavitNoCollusion ∧
  i.applicantUndertakesToAbideByCourtDirection


/-! ## Rule 10A — constitutional and other validity challenges -/

structure LawValidityChallenge where
  validityOfLawChallenged : Prop
  responsibleProvincialOrNationalExecutiveAuthoritiesJoined : Prop

def ValidLawChallengeJoinder (c : LawValidityChallenge) : Prop :=
  c.validityOfLawChallenged →
    c.responsibleProvincialOrNationalExecutiveAuthoritiesJoined

structure RulesBoardChallenge where
  validityOfRulesBoardRuleChallenged : Prop
  noticeServedOnRulesBoardAtTimeOfChallenge : Prop
  basisOfChallengeAndReferencedDocumentsServed : Prop

def ValidRulesBoardChallenge (c : RulesBoardChallenge) : Prop :=
  c.validityOfRulesBoardRuleChallenged →
    (c.noticeServedOnRulesBoardAtTimeOfChallenge ∧
      c.basisOfChallengeAndReferencedDocumentsServed)

/-! ## Rule 45 — execution and attachment of movables -/

structure ExecutionWritIssue where
  judgmentCreditorRequestsWrit : Prop
  writSubstantiallyInForm18 : Prop
  costsTaxedOrFixedSumAgreedInWriting : Prop

def ValidExecutionWritIssue (w : ExecutionWritIssue) : Prop :=
  w.judgmentCreditorRequestsWrit ∧ w.writSubstantiallyInForm18

def CostsMayBeIncludedInExecutionProcess
    (w : ExecutionWritIssue) : Prop :=
  w.costsTaxedOrFixedSumAgreedInWriting

structure MovableAttachment where
  satisfactionDemanded : Prop
  debtorFailsToSatisfyWrit : Prop
  debtorFailsToPointOutSufficientMovables : Prop
  sheriffSearchesForMovables : Prop
  propertyInventoried : Prop
  demandMadePersonally : Prop
  debtorGivenWrittenAttachmentNoticeAndInventory : Prop
  debtorWhereaboutsUnknown : Prop

def ValidMovableAttachment (a : MovableAttachment) : Prop :=
  a.satisfactionDemanded ∧ a.debtorFailsToSatisfyWrit ∧
  (a.debtorFailsToPointOutSufficientMovables → a.sheriffSearchesForMovables) ∧
  a.propertyInventoried ∧
  (¬ a.demandMadePersonally ∧ ¬ a.debtorWhereaboutsUnknown →
    a.debtorGivenWrittenAttachmentNoticeAndInventory)

structure MovableExecutionSale where
  publicAuction : Prop
  advertisedInLocalNewspaper : Prop
  daysFromSeizureToSale : Nat
  perishableGoods : Prop
  debtorConsentsOrCreditorIndemnifiesSheriff : Prop
  noticeOfSaleSentToOtherSheriffsAtLeastFifteenDaysBeforeSale : Prop
  noticeOfSaleSentToOtherSheriffsAtLeastTenDaysBeforeSale : Prop

def ValidMovableExecutionSale (s : MovableExecutionSale) : Prop :=
  (s.perishableGoods →
    s.debtorConsentsOrCreditorIndemnifiesSheriff) ∧
  (¬ s.perishableGoods →
    (s.publicAuction ∧ s.advertisedInLocalNewspaper ∧
      s.daysFromSeizureToSale ≥ 15 ∧
      s.noticeOfSaleSentToOtherSheriffsAtLeastFifteenDaysBeforeSale ∧
      s.noticeOfSaleSentToOtherSheriffsAtLeastTenDaysBeforeSale))

/-! ## Rule 49A — criminal appeals to the full court -/

structure CriminalFullCourtAppeal where
  leaveToAppealGranted : Prop
  daysAfterLeaveToAddressNotice : Nat
  addressNoticeDeliveredToRegistrarAndProsecutor : Prop
  writtenArgumentReferencesRecordAndAuthorities : Prop
  fourArgumentCopiesFiled : Prop
  appealSetDownByRegistrar : Prop
  appellantUnrepresented : Prop
  prosecutorAssumesRecordResponsibility : Prop
  appellantOrAttorneyAssumesRecordResponsibility : Prop

def ValidCriminalFullCourtAppeal (a : CriminalFullCourtAppeal) : Prop :=
  (a.leaveToAppealGranted →
    (a.daysAfterLeaveToAddressNotice ≤ 10 ∧
      a.addressNoticeDeliveredToRegistrarAndProsecutor)) ∧
  a.writtenArgumentReferencesRecordAndAuthorities ∧
  a.fourArgumentCopiesFiled ∧ a.appealSetDownByRegistrar ∧
  (a.appellantUnrepresented →
    a.prosecutorAssumesRecordResponsibility) ∧
  (¬ a.appellantUnrepresented →
    a.appellantOrAttorneyAssumesRecordResponsibility)


/-! ## Rule 67 — court fees -/

inductive Rule67FeeItem
  | registrarCertificateOnCertifiedCopy
  | photocopyOfA4CourtOrderPageOrPart
  deriving DecidableEq, Repr

/-- Amounts are represented in South African cents, as stated in the
    supplied consolidation (not inflation-adjusted). -/
def rule67FeeCents : Rule67FeeItem → Nat
  | .registrarCertificateOnCertifiedCopy => 200
  | .photocopyOfA4CourtOrderPageOrPart => 220

theorem rule67_certificate_fee_is_two_rand :
    rule67FeeCents .registrarCertificateOnCertifiedCopy = 200 := rfl

theorem rule67_A4_order_copy_fee_is_two_rand_twenty :
    rule67FeeCents .photocopyOfA4CourtOrderPageOrPart = 220 := rfl

structure Rule67FeeClaim where
  item : Rule67FeeItem
  units : Nat
  amountCents : Nat

def Rule67FeeClaimCompliant (claim : Rule67FeeClaim) : Prop :=
  claim.units > 0 ∧ claim.amountCents = claim.units * rule67FeeCents claim.item

example : Rule67FeeClaimCompliant
    { item := .registrarCertificateOnCertifiedCopy
      units := 3
      amountCents := 600 } := by
  simp [Rule67FeeClaimCompliant, rule67FeeCents]

example : Rule67FeeClaimCompliant
    { item := .photocopyOfA4CourtOrderPageOrPart
      units := 4
      amountCents := 880 } := by
  simp [Rule67FeeClaimCompliant, rule67FeeCents]

example : ¬ Rule67FeeClaimCompliant
    { item := .photocopyOfA4CourtOrderPageOrPart
      units := 2
      amountCents := 439 } := by
  simp [Rule67FeeClaimCompliant, rule67FeeCents]

example : ¬ Rule67FeeClaimCompliant
    { item := .registrarCertificateOnCertifiedCopy
      units := 0
      amountCents := 0 } := by
  simp [Rule67FeeClaimCompliant, rule67FeeCents]


/-! ## Rule 37 — pre-trial direction amendment -/

structure Rule37PreTrialDirectionAmendment where
  directionMadeBeforeCommencementOfTrial : Prop
  directionAmended : Prop

def Rule37CourtMayAmendPreTrialDirection
    (a : Rule37PreTrialDirectionAmendment) : Prop :=
  a.directionMadeBeforeCommencementOfTrial

def ValidRule37PreTrialDirectionAmendment
    (a : Rule37PreTrialDirectionAmendment) : Prop :=
  a.directionAmended → a.directionMadeBeforeCommencementOfTrial


/-! ## Rule 38 — supplementary production, commission and audiovisual procedures -/

structure Rule38ThingProductionSubpoena where
  thingSpecifiedInSubpoena : Prop
  form16ASubstantiallyFollowed : Prop
  privilegeClaimed : Prop
  daysToNotifyRegistrarOfWhereabouts : Nat
  whereaboutsGivenToRegistrar : Prop
  thingMadeAvailableForInspection : Prop
  registrarSetsProtectiveConditions : Prop
  copyingOrPhotographingPermittedOnConditions : Prop
  daysToNotifyPartiesAfterRegistrarNotification : Nat
  allOtherPartiesNotifiedOfWhereAndWhen : Prop
  inspectionAndCopyingOrPhotographingCompleted : Prop
  thingReturnedAfterInspectionAndCopying : Prop

def ValidRule38ThingProduction (t : Rule38ThingProductionSubpoena) : Prop :=
  t.thingSpecifiedInSubpoena ∧ t.form16ASubstantiallyFollowed ∧
  (¬ t.privilegeClaimed →
    (t.daysToNotifyRegistrarOfWhereabouts ≤ 10 ∧
      t.whereaboutsGivenToRegistrar ∧ t.thingMadeAvailableForInspection ∧
      t.registrarSetsProtectiveConditions ∧
      t.copyingOrPhotographingPermittedOnConditions ∧
      t.daysToNotifyPartiesAfterRegistrarNotification ≤ 5 ∧
      t.allOtherPartiesNotifiedOfWhereAndWhen ∧
      (t.inspectionAndCopyingOrPhotographingCompleted →
        t.thingReturnedAfterInspectionAndCopying)))

structure Rule38DocumentReturnEntitlement where
  documentProducedByWitness : Prop
  inspectionAndCopyingCompleted : Prop
  documentReturnedToProducer : Prop

def ValidRule38DocumentReturnEntitlement
    (r : Rule38DocumentReturnEntitlement) : Prop :=
  r.inspectionAndCopyingCompleted → r.documentReturnedToProducer

structure Rule38CommissionApplication where
  applicationOnNotice : Prop
  evidenceTakenBeforeOrDuringTrial : Prop
  convenientOrNecessaryForJustice : Prop
  courtOrdersEvidenceBeforeCommissioner : Prop
  courtSetsTermsForUseOfDeposition : Prop
  courtMayDeferUntilPleadingsDiscoveryOrParticulars : Prop

def Rule38CommissionOrderAvailable (a : Rule38CommissionApplication) : Prop :=
  a.applicationOnNotice ∧ a.evidenceTakenBeforeOrDuringTrial ∧
  a.convenientOrNecessaryForJustice

def ValidRule38CommissionOrder (a : Rule38CommissionApplication) : Prop :=
  a.courtOrdersEvidenceBeforeCommissioner →
    (Rule38CommissionOrderAvailable a ∧ a.courtSetsTermsForUseOfDeposition)

structure Rule38CommissionSubpoena where
  commissionerWithinRepublic : Prop
  witnessRequiredToAttend : Prop
  subpoenaIssuedAsIfForTrial : Prop

def ValidRule38CommissionSubpoena (s : Rule38CommissionSubpoena) : Prop :=
  s.commissionerWithinRepublic ∧ s.witnessRequiredToAttend →
    s.subpoenaIssuedAsIfForTrial

inductive Rule38CommissionExaminationMode
  | oralInPresenceOfParties
  | interrogatoriesAndCrossInterrogatories
  deriving DecidableEq, Repr

structure Rule38CommissionExamination where
  mode : Rule38CommissionExaminationMode
  courtDirectsInterrogatories : Prop
  partiesOrRepresentativesPresent : Prop
  crossExaminationAndReExaminationAvailable : Prop

def ValidRule38CommissionExamination
    (e : Rule38CommissionExamination) : Prop :=
  match e.mode with
  | .oralInPresenceOfParties =>
      e.partiesOrRepresentativesPresent ∧
      e.crossExaminationAndReExaminationAvailable
  | .interrogatoriesAndCrossInterrogatories =>
      e.courtDirectsInterrogatories

structure Rule38CommissionObjection where
  objectionToAdmissibilityRaised : Prop
  commissionerRecordsObjection : Prop
  commissionerDoesNotDecideAdmissibility : Prop
  trialCourtDeterminesObjection : Prop

def ValidRule38CommissionObjection (o : Rule38CommissionObjection) : Prop :=
  o.objectionToAdmissibilityRaised →
    (o.commissionerRecordsObjection ∧
      o.commissionerDoesNotDecideAdmissibility ∧
      o.trialCourtDeterminesObjection)

structure Rule38CommissionRecord where
  evidenceRecordedAsInCourt : Prop
  transcriptOrMechanicalRecordCertifiedByTranscriber : Prop
  recordCertifiedByCommissioner : Prop
  narrativeFormUsed : Prop
  commissionerReturnsRecordToRegistrar : Prop
  certificateAccompaniesRecord : Prop
  certificateSignedByCommissioner : Prop
  certificateStatesRecordOfEvidenceGivenBeforeCommissioner : Prop
  recordBecomesPartOfCaseRecord : Prop

def ValidRule38CommissionRecord (r : Rule38CommissionRecord) : Prop :=
  r.evidenceRecordedAsInCourt ∧
  (r.narrativeFormUsed ∨
    (r.transcriptOrMechanicalRecordCertifiedByTranscriber ∧
      r.recordCertifiedByCommissioner)) ∧
  r.commissionerReturnsRecordToRegistrar ∧
  r.certificateAccompaniesRecord ∧
  r.certificateSignedByCommissioner ∧
  r.certificateStatesRecordOfEvidenceGivenBeforeCommissioner ∧
  r.recordBecomesPartOfCaseRecord

structure Rule38AudiovisualOrder where
  applicationOnNotice : Prop
  courtFindsConvenienceOrInterestsOfJustice : Prop
  draftOrderSupplied : Prop
  witnessIdentified : Prop
  premisesFromWhichEvidenceGivenSpecified : Prop
  premisesToWhichEvidenceTransmittedSpecified : Prop
  courtGivesTakingAndRecordingDirections : Prop

def ValidRule38AudiovisualOrder (o : Rule38AudiovisualOrder) : Prop :=
  o.applicationOnNotice ∧ o.courtFindsConvenienceOrInterestsOfJustice ∧
  o.draftOrderSupplied ∧ o.witnessIdentified ∧
  o.premisesFromWhichEvidenceGivenSpecified ∧
  o.premisesToWhichEvidenceTransmittedSpecified ∧
  o.courtGivesTakingAndRecordingDirections

structure Rule38AudiovisualLinkDefinition where
  audioCommunicationAvailable : Prop
  visualCommunicationAvailable : Prop
  communicationBetweenWitnessAndCourtroom : Prop
  communicationTransmittedInRealTime : Prop

def ValidRule38AudiovisualLinkDefinition
    (v : Rule38AudiovisualLinkDefinition) : Prop :=
  v.audioCommunicationAvailable ∧ v.visualCommunicationAvailable ∧
  v.communicationBetweenWitnessAndCourtroom ∧ v.communicationTransmittedInRealTime


/-! ## Rule 39 — supplementary closing, third-party order and transcript safeguards -/

structure Rule39ClosingReplyLimit where
  bothCasesClosed : Prop
  plaintiffOrAdvocateAddressesCourtFirst : Prop
  defendantOrAdvocateAddressesCourtAfterPlaintiff : Prop
  plaintiffReplyFollowsDefendantAddress : Prop
  plaintiffRepliesOnMatterArisingFromDefendantAddress : Prop
  numberOfPlaintiffReplyAdvocates : Nat

def ValidRule39ClosingReplyLimit (r : Rule39ClosingReplyLimit) : Prop :=
  r.bothCasesClosed →
    (r.plaintiffOrAdvocateAddressesCourtFirst ∧
      r.defendantOrAdvocateAddressesCourtAfterPlaintiff ∧
      (r.plaintiffReplyFollowsDefendantAddress →
        (r.plaintiffRepliesOnMatterArisingFromDefendantAddress ∧
          r.numberOfPlaintiffReplyAdvocates ≤ 1)))

structure Rule39ThirdPartyEvidenceOrder where
  nonPlaintiffCounterclaimDefendantsPresent : Prop
  thirdPartiesPresent : Prop
  mayAddressBeforeOwnEvidence : Prop
  plaintiffAndDefendantEvidenceConcluded : Prop
  counterclaimDefendantsLeadBeforeThirdParties : Prop
  thirdPartiesLeadInOrderJoined : Prop
  evidenceConcludedBeforeClosingAddresses : Prop
  courtDirectsDifferentOrder : Prop
  onusOnClaimantAgainstThirdPartyOrCounterclaimDefendant : Prop
  courtDeterminesConvenientOrderAndReplyRights : Prop
  onusRulingAppliesMutatisMutandis : Prop

def ValidRule39ThirdPartyEvidenceOrder
    (o : Rule39ThirdPartyEvidenceOrder) : Prop :=
  (o.nonPlaintiffCounterclaimDefendantsPresent ∨ o.thirdPartiesPresent →
    (o.mayAddressBeforeOwnEvidence ∧
      (o.courtDirectsDifferentOrder ∨
        (o.plaintiffAndDefendantEvidenceConcluded ∧
          o.counterclaimDefendantsLeadBeforeThirdParties ∧
          o.thirdPartiesLeadInOrderJoined ∧
          o.evidenceConcludedBeforeClosingAddresses)))) ∧
  (o.onusOnClaimantAgainstThirdPartyOrCounterclaimDefendant →
    (o.courtDeterminesConvenientOrderAndReplyRights ∧
      o.onusRulingAppliesMutatisMutandis))

structure Rule39RecordCertificationAndTranscript where
  shorthandOrMechanicalRecordMade : Prop
  personTakingRecordCertifiesCorrectness : Prop
  recordFiledWithRegistrar : Prop
  transcriptionRequiredByCourtJudgeOrAppealingParty : Prop
  transcriptPrepared : Prop
  transcriberCertifiesTranscript : Prop
  transcriptFiledWithRegistrar : Prop
  shorthandOrMechanicalRecordAlsoFiled : Prop
  transcriptDeemedCorrect : Prop
  courtOrdersTranscriptIncorrectOrOtherwise : Prop
  partyAppliesInWritingThroughRegistrarToJudge : Prop
  judgeOrdersTranscriptionOnPartyApplication : Prop
  transcriptCopySuppliedOnPaymentOfPrescribedFees : Prop

def ValidRule39RecordCertificationAndTranscript
    (r : Rule39RecordCertificationAndTranscript) : Prop :=
  (r.shorthandOrMechanicalRecordMade →
    (r.personTakingRecordCertifiesCorrectness ∧ r.recordFiledWithRegistrar)) ∧
  (r.transcriptionRequiredByCourtJudgeOrAppealingParty →
    (r.shorthandOrMechanicalRecordMade ∧ r.transcriptPrepared ∧
      r.transcriberCertifiesTranscript ∧ r.transcriptFiledWithRegistrar ∧
      r.shorthandOrMechanicalRecordAlsoFiled)) ∧
  ((r.transcriptPrepared ∧ r.transcriberCertifiesTranscript ∧
      ¬ r.courtOrdersTranscriptIncorrectOrOtherwise) →
    r.transcriptDeemedCorrect) ∧
  (r.transcriptDeemedCorrect →
    (r.transcriptPrepared ∧ r.transcriberCertifiesTranscript ∧
      ¬ r.courtOrdersTranscriptIncorrectOrOtherwise)) ∧
  (r.partyAppliesInWritingThroughRegistrarToJudge →
    (r.shorthandOrMechanicalRecordMade ∧
      (r.judgeOrdersTranscriptionOnPartyApplication →
        (r.transcriptPrepared ∧ r.transcriberCertifiesTranscript ∧
          r.transcriptFiledWithRegistrar ∧
          r.transcriptCopySuppliedOnPaymentOfPrescribedFees))))


/-! ## Rule 40 — supplementary indigent-litigant procedure and cost allocation -/

structure Rule40ContinuationApplication where
  proceedingAlreadyInstituted : Prop
  changedCircumstancesExplained : Prop
  noticeGivenToOppositeParty : Prop
  oppositePartyObjects : Prop
  formalCourtApplicationAfterProperNotice : Prop

def ValidRule40ContinuationApplication
    (a : Rule40ContinuationApplication) : Prop :=
  a.proceedingAlreadyInstituted ∧ a.changedCircumstancesExplained ∧
  a.noticeGivenToOppositeParty ∧
  (a.oppositePartyObjects → a.formalCourtApplicationAfterProperNotice)

structure Rule40RegistrarReferral where
  applicantIsNaturalPerson : Prop
  applicantSeeksToBringOrDefendProceedings : Prop
  applicantDoesNotQualifyForLegalAid : Prop
  registrarSatisfiedIndigenceCriteriaMet : Prop
  registrarRefersToAttorneyAndAdvocate : Prop

def Rule40RegistrarMayRefer (r : Rule40RegistrarReferral) : Prop :=
  r.applicantIsNaturalPerson ∧ r.applicantSeeksToBringOrDefendProceedings ∧
  r.applicantDoesNotQualifyForLegalAid ∧ r.registrarSatisfiedIndigenceCriteriaMet

def ValidRule40RegistrarReferral (r : Rule40RegistrarReferral) : Prop :=
  Rule40RegistrarMayRefer r → r.registrarRefersToAttorneyAndAdvocate

structure Rule40AttorneyMeritsInquiry where
  attorneyInquiresIntoMeans : Prop
  attorneyInquiresIntoMerits : Prop
  attorneySatisfiedProperlyMayAssist : Prop
  nominatedAdvocateWillingAndAble : Prop
  attorneyRequestsRegistrarToNominateAdvocate : Prop
  registrarNominatesAdvocate : Prop
  nominatedAdvocateActs : Prop

def ValidRule40AttorneyMeritsInquiry (a : Rule40AttorneyMeritsInquiry) : Prop :=
  a.attorneyInquiresIntoMeans ∧ a.attorneyInquiresIntoMerits ∧
  (a.attorneySatisfiedProperlyMayAssist →
    (a.nominatedAdvocateWillingAndAble ∧
      a.attorneyRequestsRegistrarToNominateAdvocate)) ∧
  (a.attorneyRequestsRegistrarToNominateAdvocate ∧
      a.nominatedAdvocateWillingAndAble ∧ a.registrarNominatesAdvocate →
    a.nominatedAdvocateActs)

structure Rule40ReplacementPractitioner where
  appointedAttorneyOrAdvocateUnableToAct : Prop
  practitionerRequestsReplacement : Prop
  registrarMayNominateAnotherPractitioner : Prop

def Rule40ReplacementNominationAvailable
    (r : Rule40ReplacementPractitioner) : Prop :=
  r.registrarMayNominateAnotherPractitioner →
    (r.appointedAttorneyOrAdvocateUnableToAct ∧ r.practitionerRequestsReplacement)

structure Rule40RosterRotation where
  registrarMaintainsAttorneyAndAdvocateRoster : Prop
  rotationIsPossibleForReferral : Prop
  referralsMadeAsFarAsPossibleInRotation : Prop

def ValidRule40RosterRotation (r : Rule40RosterRotation) : Prop :=
  r.registrarMaintainsAttorneyAndAdvocateRoster ∧
  (r.rotationIsPossibleForReferral →
    r.referralsMadeAsFarAsPossibleInRotation)

structure Rule40PractitionerWithdrawal where
  attorneyOrAdvocateActsGratuitously : Prop
  seeksToWithdrawSettleCompromiseOrDiscontinueAssistance : Prop
  judgeGrantsLeave : Prop
  judgeDirectsSubstitutePractitioner : Prop

def ValidRule40PractitionerWithdrawal
    (w : Rule40PractitionerWithdrawal) : Prop :=
  w.attorneyOrAdvocateActsGratuitously ∧
  (w.seeksToWithdrawSettleCompromiseOrDiscontinueAssistance →
    w.judgeGrantsLeave) ∧
  (w.judgeDirectsSubstitutePractitioner →
    (w.seeksToWithdrawSettleCompromiseOrDiscontinueAssistance ∧
      w.judgeGrantsLeave))

structure Rule40LegacyOpponentChallenge where
  opponentOfIndigentLitigant : Prop
  applicationOnNotice : Prop
  applicationAtAnyStage : Prop
  seeksDismissalOrDebarringFromIndigentStatus : Prop
  courtMakesFitOrderIncludingCosts : Prop

def Rule40LegacyOpponentMayChallenge (c : Rule40LegacyOpponentChallenge) : Prop :=
  c.opponentOfIndigentLitigant ∧ c.applicationOnNotice ∧
  c.applicationAtAnyStage ∧ c.seeksDismissalOrDebarringFromIndigentStatus

def ValidRule40LegacyOpponentChallenge (c : Rule40LegacyOpponentChallenge) : Prop :=
  c.courtMakesFitOrderIncludingCosts →
    Rule40LegacyOpponentMayChallenge c

structure Rule40GratuitousRepresentationStatement where
  attorneyAndAdvocateSignStatement : Prop
  practitionersSatisfiedApplicantCannotPayFees : Prop
  attorneyActsGratuitouslyInProfessionalCapacity : Prop
  advocateActsGratuitouslyInProfessionalCapacity : Prop

def ValidRule40GratuitousRepresentationStatement
    (s : Rule40GratuitousRepresentationStatement) : Prop :=
  s.attorneyAndAdvocateSignStatement ∧
  s.practitionersSatisfiedApplicantCannotPayFees ∧
  s.attorneyActsGratuitouslyInProfessionalCapacity ∧
  s.advocateActsGratuitouslyInProfessionalCapacity

structure Rule40ProcessWithoutFee where
  proceedingsInstituted : Prop
  financialPositionAffidavitLodged : Prop
  affidavitStatesPropertyBelowThresholdExcludingListedExemptions : Prop
  affidavitStatesUnableToProvideThresholdFromEarnings : Prop
  attorneyAndAdvocateStatementSigned : Prop
  bothPractitionersSatisfiedApplicantCannotPayFees : Prop
  bothPractitionersActGratuitously : Prop
  advocateProbabilisCausaCertificateLodged : Prop
  registrarIssuesAllProcessWithoutFee : Prop
  registrarAcceptsAllDocumentsWithoutFee : Prop

def ValidRule40ProcessWithoutFee (p : Rule40ProcessWithoutFee) : Prop :=
  p.proceedingsInstituted →
    (p.financialPositionAffidavitLodged ∧
      p.affidavitStatesPropertyBelowThresholdExcludingListedExemptions ∧
      p.affidavitStatesUnableToProvideThresholdFromEarnings ∧
      p.attorneyAndAdvocateStatementSigned ∧
      p.bothPractitionersSatisfiedApplicantCannotPayFees ∧
      p.bothPractitionersActGratuitously ∧
      p.advocateProbabilisCausaCertificateLodged ∧
      p.registrarIssuesAllProcessWithoutFee ∧
      p.registrarAcceptsAllDocumentsWithoutFee)

structure Rule40IndigentRecordHeading where
  pleadingsHeadedAsIndigent : Prop
  processHeadedAsIndigent : Prop
  documentsHeadedAsIndigent : Prop

def ValidRule40IndigentRecordHeading (h : Rule40IndigentRecordHeading) : Prop :=
  h.pleadingsHeadedAsIndigent ∧ h.processHeadedAsIndigent ∧
  h.documentsHeadedAsIndigent

structure Rule40LegacyCostsDistribution where
  indigentLitigantAwardedCosts : Prop
  attorneyIncludesOrdinaryFeesAndDisbursementsInBill : Prop
  costsReceivedInWholeOrPart : Prop
  sheriffServiceAndExecutionChargesPaidFirst : Prop
  attorneyAndAdvocateTaxedFeesPaidNext : Prop
  fundsInsufficientForFullPractitionerFees : Prop
  proRataIfInsufficientFunds : Prop

def Rule40LegacyAttorneyMayIncludeOrdinaryFeesAndDisbursements
    (c : Rule40LegacyCostsDistribution) : Prop :=
  c.indigentLitigantAwardedCosts

def ValidRule40LegacyCostsDistribution (c : Rule40LegacyCostsDistribution) : Prop :=
  (c.attorneyIncludesOrdinaryFeesAndDisbursementsInBill →
    c.indigentLitigantAwardedCosts) ∧
  (c.indigentLitigantAwardedCosts ∧ c.costsReceivedInWholeOrPart →
    (c.sheriffServiceAndExecutionChargesPaidFirst ∧
      c.attorneyAndAdvocateTaxedFeesPaidNext)) ∧
  (c.fundsInsufficientForFullPractitionerFees →
    c.proRataIfInsufficientFunds)

end SouthAfricanUniformRules


/-! ## Rule 38(7)–(8) commission record and return regressions -/

namespace SouthAfricanUniformRules

example : ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := False
       recordCertifiedByCommissioner := False
       narrativeFormUsed := True
       commissionerReturnsRecordToRegistrar := True
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]

example : ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := True
       recordCertifiedByCommissioner := True
       narrativeFormUsed := False
       commissionerReturnsRecordToRegistrar := True
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]

example : ¬ ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := False
       recordCertifiedByCommissioner := True
       narrativeFormUsed := False
       commissionerReturnsRecordToRegistrar := True
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]

example : ¬ ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := True
       recordCertifiedByCommissioner := True
       narrativeFormUsed := False
       commissionerReturnsRecordToRegistrar := False
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]


example : ¬ ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := False
       recordCertifiedByCommissioner := False
       narrativeFormUsed := True
       commissionerReturnsRecordToRegistrar := True
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := False
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := True
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]

example : ¬ ValidRule38CommissionRecord
    ({ evidenceRecordedAsInCourt := True
       transcriptOrMechanicalRecordCertifiedByTranscriber := False
       recordCertifiedByCommissioner := False
       narrativeFormUsed := True
       commissionerReturnsRecordToRegistrar := True
       certificateAccompaniesRecord := True
       certificateSignedByCommissioner := True
       certificateStatesRecordOfEvidenceGivenBeforeCommissioner := False
       recordBecomesPartOfCaseRecord := True } : Rule38CommissionRecord) := by
  simp [ValidRule38CommissionRecord]

end SouthAfricanUniformRules

/-! ## Rule 39(18)–(19) transcript certification and deemed-correct regressions -/

namespace SouthAfricanUniformRules

example : ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := True
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := False
       transcriptPrepared := False
       transcriberCertifiesTranscript := False
       transcriptFiledWithRegistrar := False
       shorthandOrMechanicalRecordAlsoFiled := False
       transcriptDeemedCorrect := False
       courtOrdersTranscriptIncorrectOrOtherwise := False
       partyAppliesInWritingThroughRegistrarToJudge := False
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

example : ¬ ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := False
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := False
       transcriptPrepared := False
       transcriberCertifiesTranscript := False
       transcriptFiledWithRegistrar := False
       shorthandOrMechanicalRecordAlsoFiled := False
       transcriptDeemedCorrect := False
       courtOrdersTranscriptIncorrectOrOtherwise := False
       partyAppliesInWritingThroughRegistrarToJudge := False
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

example : ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := True
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := True
       transcriptPrepared := True
       transcriberCertifiesTranscript := True
       transcriptFiledWithRegistrar := True
       shorthandOrMechanicalRecordAlsoFiled := True
       transcriptDeemedCorrect := True
       courtOrdersTranscriptIncorrectOrOtherwise := False
       partyAppliesInWritingThroughRegistrarToJudge := False
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

example : ¬ ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := True
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := True
       transcriptPrepared := True
       transcriberCertifiesTranscript := True
       transcriptFiledWithRegistrar := True
       shorthandOrMechanicalRecordAlsoFiled := True
       transcriptDeemedCorrect := False
       courtOrdersTranscriptIncorrectOrOtherwise := False
       partyAppliesInWritingThroughRegistrarToJudge := False
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

example : ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := True
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := True
       transcriptPrepared := True
       transcriberCertifiesTranscript := True
       transcriptFiledWithRegistrar := True
       shorthandOrMechanicalRecordAlsoFiled := True
       transcriptDeemedCorrect := False
       courtOrdersTranscriptIncorrectOrOtherwise := True
       partyAppliesInWritingThroughRegistrarToJudge := False
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

example : ValidRule39RecordCertificationAndTranscript
    ({ shorthandOrMechanicalRecordMade := True
       personTakingRecordCertifiesCorrectness := True
       recordFiledWithRegistrar := True
       transcriptionRequiredByCourtJudgeOrAppealingParty := False
       transcriptPrepared := False
       transcriberCertifiesTranscript := False
       transcriptFiledWithRegistrar := False
       shorthandOrMechanicalRecordAlsoFiled := False
       transcriptDeemedCorrect := False
       courtOrdersTranscriptIncorrectOrOtherwise := False
       partyAppliesInWritingThroughRegistrarToJudge := True
       judgeOrdersTranscriptionOnPartyApplication := False
       transcriptCopySuppliedOnPaymentOfPrescribedFees := False } : Rule39RecordCertificationAndTranscript) := by
  simp [ValidRule39RecordCertificationAndTranscript]

end SouthAfricanUniformRules




/-! ## Rule 39(10) closing-address order and reply regressions -/

namespace SouthAfricanUniformRules

example : ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := False
       plaintiffRepliesOnMatterArisingFromDefendantAddress := False
       numberOfPlaintiffReplyAdvocates := 0 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := True
       numberOfPlaintiffReplyAdvocates := 1 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ¬ ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := False
       plaintiffReplyFollowsDefendantAddress := False
       plaintiffRepliesOnMatterArisingFromDefendantAddress := False
       numberOfPlaintiffReplyAdvocates := 0 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ¬ ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := False
       numberOfPlaintiffReplyAdvocates := 1 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ¬ ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := True
       numberOfPlaintiffReplyAdvocates := 2 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

end SouthAfricanUniformRules


/-! ## Rule 39(11), (13)–(15) and (24) boundary regressions -/

namespace SouthAfricanUniformRules

example : ValidTrialOnusRuling
    ({ eitherPartyAppliesAtOpening := True
       courtHearsArgument := True
       courtRulesOnBurdenOfAdducingEvidence := False
       laterAlterationNecessaryToPreventInjustice := False
       courtAltersEarlierRuling := False } : TrialOnusRuling) := by
  simp [ValidTrialOnusRuling]

example : ¬ ValidTrialOnusRuling
    ({ eitherPartyAppliesAtOpening := False
       courtHearsArgument := False
       courtRulesOnBurdenOfAdducingEvidence := True
       laterAlterationNecessaryToPreventInjustice := False
       courtAltersEarlierRuling := False } : TrialOnusRuling) := by
  simp [ValidTrialOnusRuling]

example : ¬ ValidTrialOnusRuling
    ({ eitherPartyAppliesAtOpening := True
       courtHearsArgument := True
       courtRulesOnBurdenOfAdducingEvidence := True
       laterAlterationNecessaryToPreventInjustice := False
       courtAltersEarlierRuling := True } : TrialOnusRuling) := by
  simp [ValidTrialOnusRuling]

example : ValidTrialSplitOnusSequence
    ({ plaintiffHasOnusOnSomeIssues := True
       defendantHasOnusOnOtherIssues := True
       plaintiffLeadsEvidenceOnOwnOnusIssuesFirst := True
       plaintiffMayCloseAfterOwnOnusEvidence := True
       defendantLeadsEvidenceOnOwnOnusIssuesNext := True
       plaintiffRebuttalEvidenceOnDefendantOnusIssues := False
       plaintiffAlreadyLedEvidenceOnIssueBeforeClosing := False
       furtherPlaintiffEvidenceBarredOnThatIssue := False
       defendantCaseNotClosed := True
       absolutionNotGranted := True
       defendantMayCrossExaminePlaintiffWitnessAtAnyStage := True
       plaintiffMayReExamineAfterCross := True
       plaintiffMayRecallWitnessLaterOnSameIssue := True } : TrialSplitOnusSequence) := by
  simp [ValidTrialSplitOnusSequence]

example : ¬ ValidTrialSplitOnusSequence
    ({ plaintiffHasOnusOnSomeIssues := True
       defendantHasOnusOnOtherIssues := True
       plaintiffLeadsEvidenceOnOwnOnusIssuesFirst := True
       plaintiffMayCloseAfterOwnOnusEvidence := True
       defendantLeadsEvidenceOnOwnOnusIssuesNext := True
       plaintiffRebuttalEvidenceOnDefendantOnusIssues := True
       plaintiffAlreadyLedEvidenceOnIssueBeforeClosing := True
       furtherPlaintiffEvidenceBarredOnThatIssue := True
       defendantCaseNotClosed := True
       absolutionNotGranted := True
       defendantMayCrossExaminePlaintiffWitnessAtAnyStage := True
       plaintiffMayReExamineAfterCross := True
       plaintiffMayRecallWitnessLaterOnSameIssue := True } : TrialSplitOnusSequence) := by
  simp [ValidTrialSplitOnusSequence]

example : ¬ ValidTrialSplitOnusSequence
    ({ plaintiffHasOnusOnSomeIssues := True
       defendantHasOnusOnOtherIssues := True
       plaintiffLeadsEvidenceOnOwnOnusIssuesFirst := True
       plaintiffMayCloseAfterOwnOnusEvidence := True
       defendantLeadsEvidenceOnOwnOnusIssuesNext := False
       plaintiffRebuttalEvidenceOnDefendantOnusIssues := False
       plaintiffAlreadyLedEvidenceOnIssueBeforeClosing := False
       furtherPlaintiffEvidenceBarredOnThatIssue := False
       defendantCaseNotClosed := True
       absolutionNotGranted := True
       defendantMayCrossExaminePlaintiffWitnessAtAnyStage := False
       plaintiffMayReExamineAfterCross := False
       plaintiffMayRecallWitnessLaterOnSameIssue := False } : TrialSplitOnusSequence) := by
  simp [ValidTrialSplitOnusSequence]

example : ValidTrialCostsPenalty
    ({ successfulParty := True
       proceedingsUndulyProlongedBySuccessfulParty := True
       unnecessaryWitnessesCalled := True
       excessiveExaminationOrCrossExamination := False
       overElaborationInArgument := False
       costsPenaltyImposed := True } : TrialCostsPenalty) := by
  simp [ValidTrialCostsPenalty]

example : ¬ ValidTrialCostsPenalty
    ({ successfulParty := True
       proceedingsUndulyProlongedBySuccessfulParty := False
       unnecessaryWitnessesCalled := True
       excessiveExaminationOrCrossExamination := False
       overElaborationInArgument := False
       costsPenaltyImposed := True } : TrialCostsPenalty) := by
  simp [ValidTrialCostsPenalty]

end SouthAfricanUniformRules


/-! ## Rule 40(1)–(7) source-bound discretion and fee-order regressions -/

namespace SouthAfricanUniformRules

example : ValidRule40RegistrarReferral
    ({ applicantIsNaturalPerson := True
       applicantSeeksToBringOrDefendProceedings := True
       applicantDoesNotQualifyForLegalAid := True
       registrarSatisfiedIndigenceCriteriaMet := True
       registrarRefersToAttorneyAndAdvocate := True } : Rule40RegistrarReferral) := by
  simp [ValidRule40RegistrarReferral, Rule40RegistrarMayRefer]

example : ¬ ValidRule40RegistrarReferral
    ({ applicantIsNaturalPerson := True
       applicantSeeksToBringOrDefendProceedings := True
       applicantDoesNotQualifyForLegalAid := True
       registrarSatisfiedIndigenceCriteriaMet := True
       registrarRefersToAttorneyAndAdvocate := False } : Rule40RegistrarReferral) := by
  simp [ValidRule40RegistrarReferral, Rule40RegistrarMayRefer]

example : ValidRule40RosterRotation
    ({ registrarMaintainsAttorneyAndAdvocateRoster := True
       rotationIsPossibleForReferral := False
       referralsMadeAsFarAsPossibleInRotation := False } : Rule40RosterRotation) := by
  simp [ValidRule40RosterRotation]

example : ¬ ValidRule40RosterRotation
    ({ registrarMaintainsAttorneyAndAdvocateRoster := True
       rotationIsPossibleForReferral := True
       referralsMadeAsFarAsPossibleInRotation := False } : Rule40RosterRotation) := by
  simp [ValidRule40RosterRotation]

example : ValidRule40LegacyCostsDistribution
    ({ indigentLitigantAwardedCosts := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := False
       costsReceivedInWholeOrPart := True
       sheriffServiceAndExecutionChargesPaidFirst := True
       attorneyAndAdvocateTaxedFeesPaidNext := True
       fundsInsufficientForFullPractitionerFees := False
       proRataIfInsufficientFunds := False } : Rule40LegacyCostsDistribution) := by
  simp [ValidRule40LegacyCostsDistribution]

example : ¬ ValidRule40LegacyCostsDistribution
    ({ indigentLitigantAwardedCosts := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := False
       costsReceivedInWholeOrPart := True
       sheriffServiceAndExecutionChargesPaidFirst := False
       attorneyAndAdvocateTaxedFeesPaidNext := True
       fundsInsufficientForFullPractitionerFees := False
       proRataIfInsufficientFunds := False } : Rule40LegacyCostsDistribution) := by
  simp [ValidRule40LegacyCostsDistribution]

example : ¬ ValidRule40LegacyCostsDistribution
    ({ indigentLitigantAwardedCosts := True
       attorneyIncludesOrdinaryFeesAndDisbursementsInBill := False
       costsReceivedInWholeOrPart := False
       sheriffServiceAndExecutionChargesPaidFirst := False
       attorneyAndAdvocateTaxedFeesPaidNext := False
       fundsInsufficientForFullPractitionerFees := True
       proRataIfInsufficientFunds := False } : Rule40LegacyCostsDistribution) := by
  simp [ValidRule40LegacyCostsDistribution]

end SouthAfricanUniformRules


/-! ## Rule 40(2) process-without-fee documentary gate regressions -/

namespace SouthAfricanUniformRules

example : ValidRule40ProcessWithoutFee
    ({ proceedingsInstituted := True
       financialPositionAffidavitLodged := True
       affidavitStatesPropertyBelowThresholdExcludingListedExemptions := True
       affidavitStatesUnableToProvideThresholdFromEarnings := True
       attorneyAndAdvocateStatementSigned := True
       bothPractitionersSatisfiedApplicantCannotPayFees := True
       bothPractitionersActGratuitously := True
       advocateProbabilisCausaCertificateLodged := True
       registrarIssuesAllProcessWithoutFee := True
       registrarAcceptsAllDocumentsWithoutFee := True } : Rule40ProcessWithoutFee) := by
  simp [ValidRule40ProcessWithoutFee]

example : ¬ ValidRule40ProcessWithoutFee
    ({ proceedingsInstituted := True
       financialPositionAffidavitLodged := True
       affidavitStatesPropertyBelowThresholdExcludingListedExemptions := True
       affidavitStatesUnableToProvideThresholdFromEarnings := True
       attorneyAndAdvocateStatementSigned := True
       bothPractitionersSatisfiedApplicantCannotPayFees := True
       bothPractitionersActGratuitously := True
       advocateProbabilisCausaCertificateLodged := False
       registrarIssuesAllProcessWithoutFee := True
       registrarAcceptsAllDocumentsWithoutFee := True } : Rule40ProcessWithoutFee) := by
  simp [ValidRule40ProcessWithoutFee]

example : ¬ ValidRule40ProcessWithoutFee
    ({ proceedingsInstituted := True
       financialPositionAffidavitLodged := True
       affidavitStatesPropertyBelowThresholdExcludingListedExemptions := True
       affidavitStatesUnableToProvideThresholdFromEarnings := True
       attorneyAndAdvocateStatementSigned := True
       bothPractitionersSatisfiedApplicantCannotPayFees := True
       bothPractitionersActGratuitously := True
       advocateProbabilisCausaCertificateLodged := True
       registrarIssuesAllProcessWithoutFee := False
       registrarAcceptsAllDocumentsWithoutFee := True } : Rule40ProcessWithoutFee) := by
  simp [ValidRule40ProcessWithoutFee]

end SouthAfricanUniformRules


/-! ## Rule 40(1)(b)–(c), (5)–(6) appointment and challenge regressions -/

namespace SouthAfricanUniformRules

example : ValidRule40AttorneyMeritsInquiry
    ({ attorneyInquiresIntoMeans := True
       attorneyInquiresIntoMerits := True
       attorneySatisfiedProperlyMayAssist := True
       nominatedAdvocateWillingAndAble := True
       attorneyRequestsRegistrarToNominateAdvocate := True
       registrarNominatesAdvocate := True
       nominatedAdvocateActs := True } : Rule40AttorneyMeritsInquiry) := by
  simp [ValidRule40AttorneyMeritsInquiry]

example : ¬ ValidRule40AttorneyMeritsInquiry
    ({ attorneyInquiresIntoMeans := False
       attorneyInquiresIntoMerits := True
       attorneySatisfiedProperlyMayAssist := False
       nominatedAdvocateWillingAndAble := False
       attorneyRequestsRegistrarToNominateAdvocate := False
       registrarNominatesAdvocate := False
       nominatedAdvocateActs := False } : Rule40AttorneyMeritsInquiry) := by
  simp [ValidRule40AttorneyMeritsInquiry]

example : ¬ ValidRule40AttorneyMeritsInquiry
    ({ attorneyInquiresIntoMeans := True
       attorneyInquiresIntoMerits := True
       attorneySatisfiedProperlyMayAssist := True
       nominatedAdvocateWillingAndAble := True
       attorneyRequestsRegistrarToNominateAdvocate := True
       registrarNominatesAdvocate := True
       nominatedAdvocateActs := False } : Rule40AttorneyMeritsInquiry) := by
  simp [ValidRule40AttorneyMeritsInquiry]

example : Rule40ReplacementNominationAvailable
    ({ appointedAttorneyOrAdvocateUnableToAct := False
       practitionerRequestsReplacement := False
       registrarMayNominateAnotherPractitioner := False } : Rule40ReplacementPractitioner) := by
  simp [Rule40ReplacementNominationAvailable]

example : ¬ Rule40ReplacementNominationAvailable
    ({ appointedAttorneyOrAdvocateUnableToAct := False
       practitionerRequestsReplacement := True
       registrarMayNominateAnotherPractitioner := True } : Rule40ReplacementPractitioner) := by
  simp [Rule40ReplacementNominationAvailable]

example : ValidRule40PractitionerWithdrawal
    ({ attorneyOrAdvocateActsGratuitously := True
       seeksToWithdrawSettleCompromiseOrDiscontinueAssistance := True
       judgeGrantsLeave := True
       judgeDirectsSubstitutePractitioner := True } : Rule40PractitionerWithdrawal) := by
  simp [ValidRule40PractitionerWithdrawal]

example : ¬ ValidRule40PractitionerWithdrawal
    ({ attorneyOrAdvocateActsGratuitously := True
       seeksToWithdrawSettleCompromiseOrDiscontinueAssistance := True
       judgeGrantsLeave := False
       judgeDirectsSubstitutePractitioner := False } : Rule40PractitionerWithdrawal) := by
  simp [ValidRule40PractitionerWithdrawal]

example : ValidRule40LegacyOpponentChallenge
    ({ opponentOfIndigentLitigant := True
       applicationOnNotice := True
       applicationAtAnyStage := True
       seeksDismissalOrDebarringFromIndigentStatus := True
       courtMakesFitOrderIncludingCosts := False } : Rule40LegacyOpponentChallenge) := by
  simp [ValidRule40LegacyOpponentChallenge]

example : ¬ ValidRule40LegacyOpponentChallenge
    ({ opponentOfIndigentLitigant := False
       applicationOnNotice := False
       applicationAtAnyStage := False
       seeksDismissalOrDebarringFromIndigentStatus := False
       courtMakesFitOrderIncludingCosts := True } : Rule40LegacyOpponentChallenge) := by
  simp [ValidRule40LegacyOpponentChallenge, Rule40LegacyOpponentMayChallenge]

end SouthAfricanUniformRules


/-! ## Rule 41(1)–(4) withdrawal, costs and settlement edge regressions -/

namespace SouthAfricanUniformRules

example : ValidWithdrawal
    ({ matterSetDown := False
       partiesConsent := False
       courtLeaveGranted := False
       noticeOfWithdrawalDelivered := True
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

example : ¬ ValidWithdrawal
    ({ matterSetDown := True
       partiesConsent := False
       courtLeaveGranted := False
       noticeOfWithdrawalDelivered := True
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

example : ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := False } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

example : ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := False
       costsConsentHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := True
       otherPartyAppliesOnNoticeForCosts := False } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

example : ¬ ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := True
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := False } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

example : ¬ ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := True } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

example : ValidAbandonmentOfJudgment
    ({ partyHasFavourableDecisionOrJudgment := True
       abandonmentInWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       judgmentHasEffectSubjectToAbandonment := True
       costsConsequencesApplyMutatisMutandis := True } : AbandonmentOfJudgment) := by
  simp [ValidAbandonmentOfJudgment]

example : ¬ ValidAbandonmentOfJudgment
    ({ partyHasFavourableDecisionOrJudgment := True
       abandonmentInWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       judgmentHasEffectSubjectToAbandonment := False
       costsConsequencesApplyMutatisMutandis := True } : AbandonmentOfJudgment) := by
  simp [ValidAbandonmentOfJudgment]

example : MayApplyForSettlementJudgment
    ({ settlementReducedToWriting := True
       signedByPartiesOrRepresentatives := True
       settlementNotCarriedOut := True
       proceedingsNotWithdrawn := True
       atLeastFiveDaysNotice := True
       allInterestedPartiesNotified := True } : WrittenSettlementEnforcement) := by
  simp [MayApplyForSettlementJudgment]

example : ¬ MayApplyForSettlementJudgment
    ({ settlementReducedToWriting := True
       signedByPartiesOrRepresentatives := True
       settlementNotCarriedOut := True
       proceedingsNotWithdrawn := True
       atLeastFiveDaysNotice := True
       allInterestedPartiesNotified := False } : WrittenSettlementEnforcement) := by
  simp [MayApplyForSettlementJudgment]

end SouthAfricanUniformRules


/-! ## Rule 41 adversarial withdrawal, abandonment, notice and settlement regressions -/

namespace SouthAfricanUniformRules

-- Withdrawal before set-down needs notice, but not party consent or leave.
example : ValidWithdrawal
    ({ matterSetDown := False
       partiesConsent := False
       courtLeaveGranted := False
       noticeOfWithdrawalDelivered := True
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

-- After set-down, either consent or leave is independently sufficient.
example : ValidWithdrawal
    ({ matterSetDown := True
       partiesConsent := True
       courtLeaveGranted := False
       noticeOfWithdrawalDelivered := True
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

example : ValidWithdrawal
    ({ matterSetDown := True
       partiesConsent := False
       courtLeaveGranted := True
       noticeOfWithdrawalDelivered := True
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

-- Neither consent nor leave permits withdrawal without delivery of notice.
example : ¬ ValidWithdrawal
    ({ matterSetDown := False
       partiesConsent := False
       courtLeaveGranted := False
       noticeOfWithdrawalDelivered := False
       consentToCostsIncluded := False } : WithdrawalOfProceedings) := by
  simp [ValidWithdrawal]

-- Costs consent has order effect; taxation is triggered by the other party's request.
example : ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := False } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

example : ¬ ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := False
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := False } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

-- An on-notice costs application is available only where the notice contains no costs consent.
example : ¬ ValidWithdrawalCosts
    ({ costsConsentIncludedInWithdrawalNotice := True
       costsConsentHasEffectOfCourtOrder := True
       otherPartyRequestsTaxation := False
       taxingMasterTaxesCostsOnOtherPartyRequest := False
       noCostsConsentIncluded := False
       otherPartyAppliesOnNoticeForCosts := True } : WithdrawalCosts) := by
  simp [ValidWithdrawalCosts]

-- Whole or partial abandonment is available to the successful party by delivered notice.
example : ValidAbandonmentOfJudgment
    ({ partyHasFavourableDecisionOrJudgment := True
       abandonmentInWholeOrPart := True
       noticeOfAbandonmentDelivered := True
       judgmentHasEffectSubjectToAbandonment := True
       costsConsequencesApplyMutatisMutandis := True } : AbandonmentOfJudgment) := by
  simp [ValidAbandonmentOfJudgment]

example : ¬ ValidAbandonmentOfJudgment
    ({ partyHasFavourableDecisionOrJudgment := True
       abandonmentInWholeOrPart := True
       noticeOfAbandonmentDelivered := False
       judgmentHasEffectSubjectToAbandonment := True
       costsConsequencesApplyMutatisMutandis := True } : AbandonmentOfJudgment) := by
  simp [ValidAbandonmentOfJudgment]

-- Rule 41(3) is conditional on a settlement/postponement/withdrawal agreement being reached.
example : ValidSettlementOrPostponementNotice
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := True } : SettlementOrPostponementNotice) := by
  simp [ValidSettlementOrPostponementNotice]

example : ¬ ValidSettlementOrPostponementNotice
    ({ settlementOrAgreementToPostponeOrWithdrawReached := True
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := False } : SettlementOrPostponementNotice) := by
  simp [ValidSettlementOrPostponementNotice]

example : ValidSettlementOrPostponementNotice
    ({ settlementOrAgreementToPostponeOrWithdrawReached := False
       plaintiffOrApplicantAttorneyInformsRegistrarImmediately := False } : SettlementOrPostponementNotice) := by
  simp [ValidSettlementOrPostponementNotice]

-- Settlement enforcement requires every independent gateway, including notice to all interested parties.
example : ¬ MayApplyForSettlementJudgment
    ({ settlementReducedToWriting := True
       signedByPartiesOrRepresentatives := True
       settlementNotCarriedOut := True
       proceedingsNotWithdrawn := True
       atLeastFiveDaysNotice := True
       allInterestedPartiesNotified := False } : WrittenSettlementEnforcement) := by
  simp [MayApplyForSettlementJudgment]

example : ¬ MayApplyForSettlementJudgment
    ({ settlementReducedToWriting := True
       signedByPartiesOrRepresentatives := True
       settlementNotCarriedOut := True
       proceedingsNotWithdrawn := False
       atLeastFiveDaysNotice := True
       allInterestedPartiesNotified := True } : WrittenSettlementEnforcement) := by
  simp [MayApplyForSettlementJudgment]

example : ¬ MayApplyForSettlementJudgment
    ({ settlementReducedToWriting := True
       signedByPartiesOrRepresentatives := True
       settlementNotCarriedOut := True
       proceedingsNotWithdrawn := True
       atLeastFiveDaysNotice := False
       allInterestedPartiesNotified := True } : WrittenSettlementEnforcement) := by
  simp [MayApplyForSettlementJudgment]

/-! ## Rules 37–39 — integrated procedural boundary regressions -/

example : ValidRule37PreTrialDirectionAmendment
    ({ directionMadeBeforeCommencementOfTrial := True
       directionAmended := True } : Rule37PreTrialDirectionAmendment) := by
  simp [ValidRule37PreTrialDirectionAmendment]

example : ¬ ValidRule37PreTrialDirectionAmendment
    ({ directionMadeBeforeCommencementOfTrial := False
       directionAmended := True } : Rule37PreTrialDirectionAmendment) := by
  simp [ValidRule37PreTrialDirectionAmendment]

example : ValidRule38CommissionObjection
    ({ objectionToAdmissibilityRaised := True
       commissionerRecordsObjection := True
       commissionerDoesNotDecideAdmissibility := True
       trialCourtDeterminesObjection := True } : Rule38CommissionObjection) := by
  simp [ValidRule38CommissionObjection]

example : ¬ ValidRule38CommissionObjection
    ({ objectionToAdmissibilityRaised := True
       commissionerRecordsObjection := True
       commissionerDoesNotDecideAdmissibility := False
       trialCourtDeterminesObjection := True } : Rule38CommissionObjection) := by
  simp [ValidRule38CommissionObjection]

example : ValidRule38AudiovisualOrder
    ({ applicationOnNotice := True
       courtFindsConvenienceOrInterestsOfJustice := True
       draftOrderSupplied := True
       witnessIdentified := True
       premisesFromWhichEvidenceGivenSpecified := True
       premisesToWhichEvidenceTransmittedSpecified := True
       courtGivesTakingAndRecordingDirections := True } : Rule38AudiovisualOrder) := by
  simp [ValidRule38AudiovisualOrder]

example : ¬ ValidRule38AudiovisualOrder
    ({ applicationOnNotice := True
       courtFindsConvenienceOrInterestsOfJustice := True
       draftOrderSupplied := True
       witnessIdentified := True
       premisesFromWhichEvidenceGivenSpecified := True
       premisesToWhichEvidenceTransmittedSpecified := False
       courtGivesTakingAndRecordingDirections := True } : Rule38AudiovisualOrder) := by
  simp [ValidRule38AudiovisualOrder]

example : ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := True
       numberOfPlaintiffReplyAdvocates := 1 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ¬ ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := False
       numberOfPlaintiffReplyAdvocates := 1 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]

example : ¬ ValidRule39ClosingReplyLimit
    ({ bothCasesClosed := True
       plaintiffOrAdvocateAddressesCourtFirst := True
       defendantOrAdvocateAddressesCourtAfterPlaintiff := True
       plaintiffReplyFollowsDefendantAddress := True
       plaintiffRepliesOnMatterArisingFromDefendantAddress := True
       numberOfPlaintiffReplyAdvocates := 2 } : Rule39ClosingReplyLimit) := by
  simp [ValidRule39ClosingReplyLimit]




/-! ## Rules 42–44 — variation, interim relief and matrimonial-service regressions -/

example : ValidRule42Application
    ({ ground := .ambiguityOrPatentErrorOrOmission
       affectedPartyApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       variationLimitedToAmbiguityErrorOrOmission := True
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42Application) := by
  simp [ValidRule42Application]

example : ¬ ValidRule42Application
    ({ ground := .ambiguityOrPatentErrorOrOmission
       affectedPartyApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := False
       variationLimitedToAmbiguityErrorOrOmission := True
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42Application) := by
  simp [ValidRule42Application]

example : ¬ ValidRule42Application
    ({ ground := .ambiguityOrPatentErrorOrOmission
       affectedPartyApplies := True
       courtActsMeroMotu := False
       applicationNoticeToAllAffectedInterests := True
       variationLimitedToAmbiguityErrorOrOmission := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := True } : Rule42Application) := by
  simp [ValidRule42Application]

example : ¬ ValidRule42Application
    ({ ground := .commonMistake
       affectedPartyApplies := False
       courtActsMeroMotu := True
       applicationNoticeToAllAffectedInterests := False
       variationLimitedToAmbiguityErrorOrOmission := False
       courtSatisfiedAllAffectedPartiesHaveNoticeOfProposedOrder := False } : Rule42Application) := by
  simp [ValidRule42Application]

example : ValidRule43VariationApplication
    ({ materialChangeInCircumstancesOfEitherPartyOrChild := True
       contributionTowardsCostsProvesInadequate := False
       sameRule43ProcedureFollowed := True
       courtVariesEarlierInterimDecision := True } : Rule43VariationApplication) := by
  simp [ValidRule43VariationApplication]

example : ¬ ValidRule43VariationApplication
    ({ materialChangeInCircumstancesOfEitherPartyOrChild := True
       contributionTowardsCostsProvesInadequate := False
       sameRule43ProcedureFollowed := False
       courtVariesEarlierInterimDecision := True } : Rule43VariationApplication) := by
  simp [ValidRule43VariationApplication]

example : ValidMatrimonialProcessService
    ({ divorceOrNullityProcess := True
       personalService := True
       courtAuthorisedAlternativeService := False } : MatrimonialProcessService) := by
  simp [ValidMatrimonialProcessService]

example : ¬ ValidMatrimonialProcessService
    ({ divorceOrNullityProcess := True
       personalService := False
       courtAuthorisedAlternativeService := False } : MatrimonialProcessService) := by
  simp [ValidMatrimonialProcessService]



/-! ## Rules 47 and 58 — security and interpleader boundary regressions -/

example : Rule47RegistrarAmountDecisionCompliant
    ({ onlyAmountOfSecurityContested := True
       registrarDeterminesAmountToBeGiven := True
       registrarDecisionFinal := True } : Rule47RegistrarAmountDecision) := by
  simp [Rule47RegistrarAmountDecisionCompliant]

example : ¬ Rule47RegistrarAmountDecisionCompliant
    ({ onlyAmountOfSecurityContested := True
       registrarDeterminesAmountToBeGiven := True
       registrarDecisionFinal := False } : Rule47RegistrarAmountDecision) := by
  simp [Rule47RegistrarAmountDecisionCompliant]

example : Rule47SecurityApplicationAndRemedyCompliant
    ({ liabilityToGiveSecurityContested := True
       securityNotFurnishedWithinTenDays := False
       applicationMadeOnNotice := True
       courtOrdersSecurity := True
       courtOrdersStayUntilCompliance := True
       securityNotGivenWithinReasonableTime := False
       courtDismissesProceedings := False
       courtStrikesOutDefaultingPartyPleadings := False
       courtMakesOtherJustOrder := False } : Rule47SecurityApplicationAndRemedy) := by
  simp [Rule47SecurityApplicationAndRemedyCompliant]

example : ¬ Rule47SecurityApplicationAndRemedyCompliant
    ({ liabilityToGiveSecurityContested := True
       securityNotFurnishedWithinTenDays := False
       applicationMadeOnNotice := False
       courtOrdersSecurity := False
       courtOrdersStayUntilCompliance := False
       securityNotGivenWithinReasonableTime := False
       courtDismissesProceedings := False
       courtStrikesOutDefaultingPartyPleadings := False
       courtMakesOtherJustOrder := False } : Rule47SecurityApplicationAndRemedy) := by
  simp [Rule47SecurityApplicationAndRemedyCompliant]

example : Rule47SecurityFormAndIncreaseCompliant
    ({ courtOtherwiseDirectsFormAmountOrManner := False
       partiesOtherwiseAgreeFormAmountOrManner := False
       registrarDirectsFormAmountAndManner := True
       originalSecurityNoLongerSufficient := True
       applicationByPartyBenefitedBySecurity := True
       interestedPartiesGivenNotice := True
       registrarIncreasesSecurityAmount := True
       registrarIncreaseDecisionFinal := True } : Rule47SecurityFormAndIncrease) := by
  simp [Rule47SecurityFormAndIncreaseCompliant]

example : ¬ Rule47SecurityFormAndIncreaseCompliant
    ({ courtOtherwiseDirectsFormAmountOrManner := False
       partiesOtherwiseAgreeFormAmountOrManner := False
       registrarDirectsFormAmountAndManner := True
       originalSecurityNoLongerSufficient := True
       applicationByPartyBenefitedBySecurity := True
       interestedPartiesGivenNotice := False
       registrarIncreasesSecurityAmount := True
       registrarIncreaseDecisionFinal := True } : Rule47SecurityFormAndIncrease) := by
  simp [Rule47SecurityFormAndIncreaseCompliant]

example : Rule58StakeSecurityCompliant
    ({ subjectMatter := .money
       moneyPaidToRegistrarUntilClaimsDecided := True
       thingTenderedToRegistrar := False
       registrarDirectsOtherStepsToSecureThing := False
       thingSecuredAsRegistrarDirects := False
       immovableTitleDeedsAvailableToApplicant := False
       availableTitleDeedsDeliveredToRegistrar := False
       undertakingToSignTransferDocumentsGiven := False
       sheriffActsAsApplicantForExecutionAttachment := False
       executionCreditorActsAsClaimant := False } : Rule58StakeSecurity) := by
  simp [Rule58StakeSecurityCompliant]

example : ¬ Rule58StakeSecurityCompliant
    ({ subjectMatter := .money
       moneyPaidToRegistrarUntilClaimsDecided := False
       thingTenderedToRegistrar := False
       registrarDirectsOtherStepsToSecureThing := False
       thingSecuredAsRegistrarDirects := False
       immovableTitleDeedsAvailableToApplicant := False
       availableTitleDeedsDeliveredToRegistrar := False
       undertakingToSignTransferDocumentsGiven := False
       sheriffActsAsApplicantForExecutionAttachment := False
       executionCreditorActsAsClaimant := False } : Rule58StakeSecurity) := by
  simp [Rule58StakeSecurityCompliant]

example : Rule58StakeSecurityCompliant
    ({ subjectMatter := .deliverableThing
       moneyPaidToRegistrarUntilClaimsDecided := False
       thingTenderedToRegistrar := False
       registrarDirectsOtherStepsToSecureThing := True
       thingSecuredAsRegistrarDirects := True
       immovableTitleDeedsAvailableToApplicant := False
       availableTitleDeedsDeliveredToRegistrar := False
       undertakingToSignTransferDocumentsGiven := False
       sheriffActsAsApplicantForExecutionAttachment := True
       executionCreditorActsAsClaimant := True } : Rule58StakeSecurity) := by
  simp [Rule58StakeSecurityCompliant]

example : ¬ Rule58StakeSecurityCompliant
    ({ subjectMatter := .deliverableThing
       moneyPaidToRegistrarUntilClaimsDecided := False
       thingTenderedToRegistrar := True
       registrarDirectsOtherStepsToSecureThing := False
       thingSecuredAsRegistrarDirects := False
       immovableTitleDeedsAvailableToApplicant := False
       availableTitleDeedsDeliveredToRegistrar := False
       undertakingToSignTransferDocumentsGiven := False
       sheriffActsAsApplicantForExecutionAttachment := True
       executionCreditorActsAsClaimant := False } : Rule58StakeSecurity) := by
  simp [Rule58StakeSecurityCompliant]

example : Rule58ClaimantResponseCompliant
    ({ claimantServedWithNoticeAndAffidavit := True
       particularsDeliveredWithinNoticePeriod := False
       claimantAppearsToSupportClaim := False
       claimantAddressWithin25KmSpecified := False
       claimantEmailAvailable := False
       claimantEmailSpecifiedIfAvailable := False
       claimantFailsToDeliverParticulars := True
       courtDeclaresClaimantAndDerivativeClaimantsBarred := True } : Rule58ClaimantResponse) := by
  simp [Rule58ClaimantResponseCompliant]

example : ¬ Rule58ClaimantResponseCompliant
    ({ claimantServedWithNoticeAndAffidavit := False
       particularsDeliveredWithinNoticePeriod := False
       claimantAppearsToSupportClaim := False
       claimantAddressWithin25KmSpecified := False
       claimantEmailAvailable := False
       claimantEmailSpecifiedIfAvailable := False
       claimantFailsToDeliverParticulars := True
       courtDeclaresClaimantAndDerivativeClaimantsBarred := True } : Rule58ClaimantResponse) := by
  simp [Rule58ClaimantResponseCompliant]



/-! ## Rules 59–62 — translator, interpreter and hearing-document regressions -/

example : Rule59AdmissionAndRegistrationCompliant
    ({ translatorAdmittedAndEnrolled := True
       specifiedLanguagePairsWithinRule := True
       writtenCompetencyCertificateAfterExamination := True
       writtenCertificateNoOlderThanSixMonths := True
       competencyOtherwiseProvedToCourt := False
       oathOrAffirmationBeforeAdmittingJudge := True
       oathSubscribesFaithfulAndCorrectTranslation := True
       judgeEndorsesFactAndDateAndSignsOath := True
       translatorDeemedForAllHighCourtDivisions := True
       admittingRegistrarNotifiesOtherRegistrars := True
       translatorAddressFurnishedToOtherRegistrars := True } : Rule59TranslatorAdmissionAndRegistration) := by
  simp [Rule59AdmissionAndRegistrationCompliant]

example : ¬ Rule59AdmissionAndRegistrationCompliant
    ({ translatorAdmittedAndEnrolled := True
       specifiedLanguagePairsWithinRule := True
       writtenCompetencyCertificateAfterExamination := True
       writtenCertificateNoOlderThanSixMonths := False
       competencyOtherwiseProvedToCourt := False
       oathOrAffirmationBeforeAdmittingJudge := True
       oathSubscribesFaithfulAndCorrectTranslation := True
       judgeEndorsesFactAndDateAndSignsOath := True
       translatorDeemedForAllHighCourtDivisions := True
       admittingRegistrarNotifiesOtherRegistrars := True
       translatorAddressFurnishedToOtherRegistrars := True } : Rule59TranslatorAdmissionAndRegistration) := by
  simp [Rule59AdmissionAndRegistrationCompliant]

example : Rule60CertifiedTranslationEffectCompliant
    ({ swornTranslatorCertifiesTranslationCorrect := True
       swornTranslationProducedInProceedings := True
       translationPrimaFacieCorrect := True
       translationAdmissibleOnProduction := True
       noSwornTranslatorAvailable := False
       interestsOfJusticeException := False
       alternativeTranslatorCompetentToCourtsSatisfaction := False
       alternativeTranslationCertifiedCorrect := False
       courtAdmitsAlternativeTranslation := False } : Rule60CertifiedTranslationEffect) := by
  simp [Rule60CertifiedTranslationEffectCompliant]

example : ¬ Rule60CertifiedTranslationEffectCompliant
    ({ swornTranslatorCertifiesTranslationCorrect := False
       swornTranslationProducedInProceedings := True
       translationPrimaFacieCorrect := True
       translationAdmissibleOnProduction := True
       noSwornTranslatorAvailable := False
       interestsOfJusticeException := False
       alternativeTranslatorCompetentToCourtsSatisfaction := False
       alternativeTranslationCertifiedCorrect := False
       courtAdmitsAlternativeTranslation := False } : Rule60CertifiedTranslationEffect) := by
  simp [Rule60CertifiedTranslationEffectCompliant]

example : Rule60CertifiedTranslationEffectCompliant
    ({ swornTranslatorCertifiesTranslationCorrect := False
       swornTranslationProducedInProceedings := False
       translationPrimaFacieCorrect := False
       translationAdmissibleOnProduction := False
       noSwornTranslatorAvailable := True
       interestsOfJusticeException := False
       alternativeTranslatorCompetentToCourtsSatisfaction := True
       alternativeTranslationCertifiedCorrect := True
       courtAdmitsAlternativeTranslation := True } : Rule60CertifiedTranslationEffect) := by
  simp [Rule60CertifiedTranslationEffectCompliant]

example : ¬ Rule60CertifiedTranslationEffectCompliant
    ({ swornTranslatorCertifiesTranslationCorrect := False
       swornTranslationProducedInProceedings := False
       translationPrimaFacieCorrect := False
       translationAdmissibleOnProduction := False
       noSwornTranslatorAvailable := False
       interestsOfJusticeException := False
       alternativeTranslatorCompetentToCourtsSatisfaction := True
       alternativeTranslationCertifiedCorrect := True
       courtAdmitsAlternativeTranslation := True } : Rule60CertifiedTranslationEffect) := by
  simp [Rule60CertifiedTranslationEffectCompliant]

example : Rule61InterpreterAndCostsCompliant
    ({ evidenceNotSufficientlyUnderstood := True
       interpreterCompetent := True
       interpreterSwornToInterpretFaithfully := True
       courtElectsToTestInterpreter := True
       partyRequestsCompetenceInquiryOnReasonableGrounds := True
       courtConsidersInquiryExpedient := False
       courtSatisfiedAsToCompetenceAndIntegrity := True
       competenceAndIntegrityTestedByEvidenceOrOtherwise := True
       interpretationServiceEmployed := False
       officialLanguageEvidence := False
       partyRepresentativeRequiresInterpretation := False
       courtOrdersDifferentCostsAllocation := False
       interpretationCostsAreCostsInCause := False
       interpretationCostsBorneByRequestingParty := False } : Rule61InterpreterSafeguardsAndCosts) := by
  simp [Rule61InterpreterAndCostsCompliant]

example : ¬ Rule61InterpreterAndCostsCompliant
    ({ evidenceNotSufficientlyUnderstood := True
       interpreterCompetent := True
       interpreterSwornToInterpretFaithfully := False
       courtElectsToTestInterpreter := False
       partyRequestsCompetenceInquiryOnReasonableGrounds := False
       courtConsidersInquiryExpedient := False
       courtSatisfiedAsToCompetenceAndIntegrity := False
       competenceAndIntegrityTestedByEvidenceOrOtherwise := False
       interpretationServiceEmployed := False
       officialLanguageEvidence := False
       partyRepresentativeRequiresInterpretation := False
       courtOrdersDifferentCostsAllocation := False
       interpretationCostsAreCostsInCause := False
       interpretationCostsBorneByRequestingParty := False } : Rule61InterpreterSafeguardsAndCosts) := by
  simp [Rule61InterpreterAndCostsCompliant]

example : ValidHearingBundle
    ({ applicantOrPlaintiff := True
       daysBeforeHearing := 5
       pagesCollatedAndConsecutivelyNumbered := True
       pagesSuitablySecured := True
       completeIndexDelivered := True
       A4PermanentInkOneSided := True } : HearingBundlePreparation) := by
  simp [ValidHearingBundle]

example : ¬ ValidHearingBundle
    ({ applicantOrPlaintiff := True
       daysBeforeHearing := 4
       pagesCollatedAndConsecutivelyNumbered := True
       pagesSuitablySecured := True
       completeIndexDelivered := True
       A4PermanentInkOneSided := True } : HearingBundlePreparation) := by
  simp [ValidHearingBundle]

example : ValidHearingBundle
    ({ applicantOrPlaintiff := False
       daysBeforeHearing := 0
       pagesCollatedAndConsecutivelyNumbered := False
       pagesSuitablySecured := False
       completeIndexDelivered := False
       A4PermanentInkOneSided := True } : HearingBundlePreparation) := by
  simp [ValidHearingBundle]


/-! Rule 33(3): document reference and inference are optional powers, not
    cumulative consequences compelled merely because documents are annexed. -/

example : ValidRule33SpecialCaseHearing
    { partiesAndCourtMayReferToWholeDocuments := False
      necessaryDocumentsAnnexed := True
      courtMayDrawFactOrLawInferences := False
      factsAndDocumentsTreatedAsIfProvedAtTrial := False } := by
  simp [ValidRule33SpecialCaseHearing]

example : ValidRule33SpecialCaseHearing
    { partiesAndCourtMayReferToWholeDocuments := True
      necessaryDocumentsAnnexed := True
      courtMayDrawFactOrLawInferences := True
      factsAndDocumentsTreatedAsIfProvedAtTrial := True } := by
  simp [ValidRule33SpecialCaseHearing]

example : ¬ ValidRule33SpecialCaseHearing
    { partiesAndCourtMayReferToWholeDocuments := True
      necessaryDocumentsAnnexed := False
      courtMayDrawFactOrLawInferences := False
      factsAndDocumentsTreatedAsIfProvedAtTrial := False } := by
  simp [ValidRule33SpecialCaseHearing]

example : ¬ ValidRule33SpecialCaseHearing
    { partiesAndCourtMayReferToWholeDocuments := False
      necessaryDocumentsAnnexed := True
      courtMayDrawFactOrLawInferences := True
      factsAndDocumentsTreatedAsIfProvedAtTrial := False } := by
  simp [ValidRule33SpecialCaseHearing]




/-! ## Rule 33(2)(b): the selected set-down procedure must be convenient -/

inductive Rule33SpecialCaseSetDownProcedure
  | trial
  | opposedApplication
  deriving DecidableEq, Repr

structure Rule33SpecialCaseSetDownChoice where
  trialProcedureConvenient : Prop
  opposedApplicationProcedureConvenient : Prop
  selectedProcedure : Rule33SpecialCaseSetDownProcedure

def Rule33SpecialCaseSetDownChoiceCompliant
    (s : Rule33SpecialCaseSetDownChoice) : Prop :=
  match s.selectedProcedure with
  | .trial => s.trialProcedureConvenient
  | .opposedApplication => s.opposedApplicationProcedureConvenient

theorem rule33_selected_setdown_procedure_must_be_convenient
    (s : Rule33SpecialCaseSetDownChoice)
    (h : Rule33SpecialCaseSetDownChoiceCompliant s) :
    match s.selectedProcedure with
    | .trial => s.trialProcedureConvenient
    | .opposedApplication => s.opposedApplicationProcedureConvenient :=
  h

example : Rule33SpecialCaseSetDownChoiceCompliant
    { trialProcedureConvenient := True
      opposedApplicationProcedureConvenient := False
      selectedProcedure := .trial } := by
  simp [Rule33SpecialCaseSetDownChoiceCompliant]

example : Rule33SpecialCaseSetDownChoiceCompliant
    { trialProcedureConvenient := False
      opposedApplicationProcedureConvenient := True
      selectedProcedure := .opposedApplication } := by
  simp [Rule33SpecialCaseSetDownChoiceCompliant]

example : ¬ Rule33SpecialCaseSetDownChoiceCompliant
    { trialProcedureConvenient := False
      opposedApplicationProcedureConvenient := True
      selectedProcedure := .trial } := by
  simp [Rule33SpecialCaseSetDownChoiceCompliant]




example : InterimPaymentThreshold
    { personalInjuryOrDeathDamagesAction := True
      noticeToDefendPeriodExpired := True
      applicationSupportedByAffidavit := True
      documentaryProofAttached := True
      defendantAdmittedLiabilityInWriting := False
      plaintiffHasJudgmentForDamagesToBeDetermined := False
      defendantInsuredOrHasMeans := False
      amountIsReasonableProportionOfLikelyRecovery := False
      courtConsidersAmountJust := False } := by
  simp [InterimPaymentThreshold]

example : InterimPaymentMayBeOrdered
    { personalInjuryOrDeathDamagesAction := True
      noticeToDefendPeriodExpired := True
      applicationSupportedByAffidavit := True
      documentaryProofAttached := True
      defendantAdmittedLiabilityInWriting := True
      plaintiffHasJudgmentForDamagesToBeDetermined := False
      defendantInsuredOrHasMeans := True
      amountIsReasonableProportionOfLikelyRecovery := True
      courtConsidersAmountJust := True } True := by
  simp [InterimPaymentMayBeOrdered, InterimPaymentThreshold]

/-- Having a qualifying application does not compel an interim-payment order. -/
example : InterimPaymentMayBeOrdered
    { personalInjuryOrDeathDamagesAction := True
      noticeToDefendPeriodExpired := True
      applicationSupportedByAffidavit := True
      documentaryProofAttached := True
      defendantAdmittedLiabilityInWriting := False
      plaintiffHasJudgmentForDamagesToBeDetermined := False
      defendantInsuredOrHasMeans := False
      amountIsReasonableProportionOfLikelyRecovery := False
      courtConsidersAmountJust := False } False := by
  simp [InterimPaymentMayBeOrdered]

example : ¬ InterimPaymentMayBeOrdered
    { personalInjuryOrDeathDamagesAction := True
      noticeToDefendPeriodExpired := True
      applicationSupportedByAffidavit := True
      documentaryProofAttached := True
      defendantAdmittedLiabilityInWriting := False
      plaintiffHasJudgmentForDamagesToBeDetermined := False
      defendantInsuredOrHasMeans := True
      amountIsReasonableProportionOfLikelyRecovery := True
      courtConsidersAmountJust := True } True := by
  simp [InterimPaymentMayBeOrdered, InterimPaymentThreshold]

end SouthAfricanUniformRules
