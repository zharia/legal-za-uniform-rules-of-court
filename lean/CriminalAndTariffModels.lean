import TrialAndRemedialModels

/-!
# Criminal procedure, curatorship and tariffs

Selected operative constraints from Rules 54–57A and 68–70 of the supplied
consolidation (updated to 4 July 2025). These models are intentionally explicit
about their scope. They do not reproduce omitted tariff entries, external
Criminal Procedure Act provisions, or source text that is itself omitted.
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

def ValidCriminalSubpoenaService (s : CriminalSubpoenaService) : Prop :=
  s.personallyServed ∨
  (s.deliveredAtResidenceOrBusinessOrEmployment ∧
    s.recipientApparentlyAtLeastSixteen ∧
    s.recipientApparentlyResidesOrWorksThere) ∨
  (s.premisesKeptClosedToPreventService ∧ s.copyAffixedToOuterOrPrincipalDoor)

/-! ## Rule 55 — Circuit Court criminal process -/

structure CircuitCriminalProcess where
  issuedByRegistrarOrPermittedClerk : Prop
  arrestAndBailProcessRequired : Prop
  arrestAndBailProcessIssuedByMagistrateOrJudge : Prop
  datedOnIssueDate : Prop
  signedByIssuingOfficer : Prop
  endorsedByPersonSuingItOut : Prop
  directedToSheriff : Prop

def ValidCircuitCriminalProcess (p : CircuitCriminalProcess) : Prop :=
  p.issuedByRegistrarOrPermittedClerk ∧
  (p.arrestAndBailProcessRequired →
    p.arrestAndBailProcessIssuedByMagistrateOrJudge) ∧
  p.datedOnIssueDate ∧ p.signedByIssuingOfficer ∧
  p.endorsedByPersonSuingItOut ∧ p.directedToSheriff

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

/-! ## Rule 57 — curatorship and release from curatorship -/

structure CuratorAdLitemApplication where
  broughtExParte : Prop
  locusStandiAndJurisdictionStated : Prop
  patientPersonalAndMeansParticularsStated : Prop
  relationshipAndAssociationStated : Prop
  factsSupportingIncapacityStated : Prop
  proposedCuratorsIdentifiedAndWilling : Prop
  supportingAffidavitPossible : Prop
  supportingAffidavitFromPersonKnowingPatient : Prop
  medicalEvidencePossible : Prop
  numberOfMedicalPractitionersExaminingPatient : Nat
  appropriateExpertPractitionerPracticable : Prop
  psychiatristOrAppropriateExpertPractitionerUsed : Prop
  medicalOpinionsAndReasonsRecorded : Prop

def ValidCuratorAdLitemApplication (a : CuratorAdLitemApplication) : Prop :=
  a.broughtExParte ∧ a.locusStandiAndJurisdictionStated ∧
  a.patientPersonalAndMeansParticularsStated ∧
  a.relationshipAndAssociationStated ∧ a.factsSupportingIncapacityStated ∧
  a.proposedCuratorsIdentifiedAndWilling ∧
  (a.supportingAffidavitPossible →
    a.supportingAffidavitFromPersonKnowingPatient) ∧
  (a.medicalEvidencePossible →
    a.numberOfMedicalPractitionersExaminingPatient ≥ 2) ∧
  (a.appropriateExpertPractitionerPracticable → a.psychiatristOrAppropriateExpertPractitionerUsed) ∧
  a.medicalOpinionsAndReasonsRecorded

structure CuratorAdLitemReport where
  appointed : Prop
  patientInterviewedWithoutDelay : Prop
  purposeExplainedUnlessMedicallyDetrimental : Prop
  curatorAppointmentAsAdvocateOrAttorneyPracticable : Prop
  appointedCuratorIsAdvocateOrAttorney : Prop
  inquiriesMade : Prop
  reportFiledWithRegistrar : Prop
  reportCopyFurnishedToApplicant : Prop

def ValidCuratorAdLitemReport (r : CuratorAdLitemReport) : Prop :=
  r.appointed →
    (r.patientInterviewedWithoutDelay ∧
      r.purposeExplainedUnlessMedicallyDetrimental ∧
      (r.curatorAppointmentAsAdvocateOrAttorneyPracticable → r.appointedCuratorIsAdvocateOrAttorney) ∧
      r.inquiriesMade ∧ r.reportFiledWithRegistrar ∧
      r.reportCopyFurnishedToApplicant)

structure CuratorshipReleaseNotice where
  noticeDeliveredToCuratorAndMaster : Prop
  daysNotice : Nat
  mastersReportToCourt : Prop

def ValidCuratorshipReleaseNotice (n : CuratorshipReleaseNotice) : Prop :=
  n.noticeDeliveredToCuratorAndMaster ∧ n.daysNotice ≥ 15 ∧
  n.mastersReportToCourt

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

def ValidOrganisedCrimeCuratorApplication
    (a : OrganisedCrimeCuratorApplication) : Prop :=
  a.madeUnderRule6 ∧ a.usesFirstScheduleForms ∧
  a.statutoryProvisionIdentified ∧
  a.affectedPersonOrEntityAndPropertyIdentified ∧
  a.curatorParticularsPowersAndDutiesStated ∧
  a.reasonsOrDischargeGroundsStated ∧ a.draftOrderAttached

/-! ## Rule 68 — sheriff tariff and account taxation -/

inductive SheriffTariffItem
  | registration
  | service
  | attemptedService
  | travelPerKilometre
  | separateDocument
  | urgentAdditionalFee
  deriving DecidableEq, Repr

/-- Amounts are in South African cents and reflect only the listed entries
    visible in the supplied 4 July 2025 consolidation. -/
def sheriffTariffCents : SheriffTariffItem → Nat
  | .registration => 1600
  | .service => 9900
  | .attemptedService => 7400
  | .travelPerKilometre => 750
  | .separateDocument => 1600
  | .urgentAdditionalFee => 33000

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
  daysAfterAccountRendered : Nat

def ValidSheriffAccount (a : SheriffAccount) : Prop :=
  (a.inFormaPauperisService →
    (¬ a.serviceFeeCharged ∧
      (a.disbursementsCharged → a.necessaryDisbursementsIncurred))) ∧
  (a.multipleMethodsAvailable →
    (a.leastExpensiveMethodUsed ∨
      a.reasonableObjectionToLeastExpensiveMethod ∨
      a.alternativeMethodRequestedAtMandatorExpense)) ∧
  (a.requestToTaxAccount → a.taxingOfficerDeterminesFeeDispute) ∧
  (a.requestToTaxAccount → a.daysAfterAccountRendered ≤ 90)

structure SheriffSeparateDocumentFee where
  documentMentionedInProcessOrAnnexed : Prop
  criminalProcess : Prop
  separateDocumentsServed : Nat
  separateDocumentFeesCentsCharged : Nat

def ValidSheriffSeparateDocumentFee (f : SheriffSeparateDocumentFee) : Prop :=
  (f.documentMentionedInProcessOrAnnexed ∨ f.criminalProcess →
    f.separateDocumentFeesCentsCharged = 0) ∧
  (¬ f.documentMentionedInProcessOrAnnexed ∧ ¬ f.criminalProcess →
    f.separateDocumentFeesCentsCharged ≤ f.separateDocumentsServed * 1600)

structure SheriffAttemptedServiceFee where
  documentsAttemptedOnSamePerson : Nat
  feeCentsCharged : Nat

def ValidSheriffAttemptedServiceFee (f : SheriffAttemptedServiceFee) : Prop :=
  f.feeCentsCharged =
    if f.documentsAttemptedOnSamePerson = 0 then 0 else 7400

/-- Item 3(a): distance is rounded up to kilometres or part thereof. -/
def sheriffTravelAllowanceCents (kilometresOrPart : Nat) : Nat :=
  kilometresOrPart * 750

def sheriffTravelAllowanceCentsForMetres (distanceMetres : Nat) : Nat :=
  ((distanceMetres + 999) / 1000) * 750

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
  min 63400
    (rule68PercentOfCents firstBand 900 +
      rule68PercentOfCents balance 600)

def rule68MovablePaymentOnPresentationCommissionCents
    (amountPaidCents : Nat) : Nat :=
  if amountPaidCents = 0 then 0
  else min 97400 (max 10000 (rule68PercentOfCents amountPaidCents 900))

def rule68MovableWithdrawalAfterAttachmentCommissionCents
    (propertyValueCents writAmountCents : Nat) : Nat :=
  min 67200
    (rule68PercentOfCents (min propertyValueCents writAmountCents) 300)

def rule68MovablePaymentAfterAttachmentCommissionCents
    (amountPaidCents : Nat) : Nat :=
  if amountPaidCents = 0 then 0
  else min 97400 (max 10000 (rule68PercentOfCents amountPaidCents 900))

def rule68MoneyExecutionCommissionCents (amountTakenCents : Nat) : Nat :=
  min 97400 (rule68PercentOfCents amountTakenCents 900)

theorem rule68_immovable_sale_commission_has_R3000_minimum :
    rule68ImmovableSaleCommissionCents 10000 = 300000 := by decide

theorem rule68_immovable_sale_commission_has_R40000_cap :
    rule68ImmovableSaleCommissionCents 1000000000 = 4000000 := by decide

theorem rule68_movable_sale_commission_has_R634_cap :
    rule68MovableSaleCommissionCents 100000000 = 63400 := by decide

theorem rule68_movable_payment_commission_has_R100_minimum :
    rule68MovablePaymentOnPresentationCommissionCents 1000 = 10000 := by decide

theorem rule68_movable_payment_commission_has_R974_cap :
    rule68MovablePaymentAfterAttachmentCommissionCents 100000000 = 97400 := by decide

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
    p.officerFeeCentsPerDay ≤ 18500) ∧
  ((p.noOfficerLeftInPossession ∧ p.noSecurityBondTaken ∧
      p.propertyRemainsUnderSheriffSupervision) →
    p.supervisionFeeCentsPerDay = 8000)

structure SheriffInventoryCharge where
  hoursOrPartsForInventory : Nat
  inventoryFeeCents : Nat
  assistanceNecessary : Prop
  daysOfAssistance : Nat
  totalAssistanceFeeCents : Nat

def ValidSheriffInventoryCharge (i : SheriffInventoryCharge) : Prop :=
  i.inventoryFeeCents ≤ i.hoursOrPartsForInventory * 18500 ∧
  (i.assistanceNecessary →
    i.totalAssistanceFeeCents ≤ i.daysOfAssistance * 18500)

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
    sheriffTravelAllowanceCentsForMetres 1001 = 1500 := by
  decide

theorem sheriff_travel_exact_kilometres_are_not_rounded_twice :
    sheriffTravelAllowanceCentsForMetres 2000 = 1500 := by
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
  , { code := "D4", tariffSection := .D, description := "Source entry is ellipsised and cannot be reconstructed", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .omittedSourceText, sourceTextOmitted := true }
  , { code := "D5", tariffSection := .D, description := "Reasonable testimony procurement and witness attendance expenses, subject to stated proviso", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .actualOrDiscretionary, sourceTextOmitted := false }
  , { code := "D6", tariffSection := .D, description := "15 percent increase where a Rule 67A(4)(a) costs order applies and is allowed at taxation", attorneyFeeCents := none, candidateAttorneyFeeCents := none, feeUnit := .percentageIncreaseByCostsOrder, sourceTextOmitted := false }
  , { code := "D7", tariffSection := .D, description := "Uploading documents onto an online portal, per page", attorneyFeeCents := some 200, candidateAttorneyFeeCents := none, feeUnit := .page, sourceTextOmitted := false }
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
  (d.itemsE1OrE2Claimed → d.minimumFeeCentsPerItem ≥ 32200)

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

inductive Rule70HistoricalTariffRegime
  | beforeFebruary1989
  | march1989ToOctober1991
  | november1991ToJune1993
  | fromJuly1993
  deriving DecidableEq, Repr

def rule70HistoricalIncreasePercent : Rule70HistoricalTariffRegime → Nat
  | .beforeFebruary1989 => 0
  | .march1989ToOctober1991 => 70
  | .november1991ToJune1993 => 100
  | .fromJuly1993 => 0

def rule70Uses1993Tariff (regime : Rule70HistoricalTariffRegime) : Prop :=
  regime = .fromJuly1993

theorem rule70_1993_tariff_replaces_legacy_percentage_regimes :
    rule70Uses1993Tariff .fromJuly1993 := rfl

theorem rule70_legacy_increase_after_1989_is_seventy_percent :
    rule70HistoricalIncreasePercent .march1989ToOctober1991 = 70 := rfl

theorem rule70_legacy_increase_after_1991_is_one_hundred_percent :
    rule70HistoricalIncreasePercent .november1991ToJune1993 = 100 := rfl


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
    rule70TariffCatalogue.length = 28 := by decide

theorem rule70_tariff_catalogue_marks_only_D4_as_source_omitted :
    (rule70TariffCatalogue.filter (fun entry => entry.sourceTextOmitted)).map
      (fun entry => entry.code) = ["D4"] := by decide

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

end SouthAfricanUniformRules
