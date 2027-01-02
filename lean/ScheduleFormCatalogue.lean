import CriminalAndTariffModels

/-!
# Schedule form and instrument catalogue

This module records Schedule identities, titles, express repeal status,
Department portal currency, and source-backed transcription availability.
Transcription availability is distinct from legal currency and field-level
formalisation; neither a portal PDF nor a secondary reproduction is treated as
a certified current operative template.
-/

namespace SouthAfricanUniformRules

inductive ScheduleEntryStatus
  | active
  | repealed
  deriving DecidableEq, Repr

structure ScheduleEntryRecord where
  form : ScheduleFormId
  title : String
  status : ScheduleEntryStatus
  explicitRuleReference : Option RuleReference
  deriving DecidableEq, Repr

def firstScheduleRecords : List ScheduleEntryRecord :=
  [ { form := { schedule := .first, identifier := "1" }, title := "Edictal citation: short form of process", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "2" }, title := "Notice of motion (to registrar)", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "2(A)" }, title := "Notice of motion (to registrar and respondent)", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "2A" }, title := "Notice of application to declare immovable property executable in terms of Rule 46A", status := .active, explicitRuleReference := some { number := 46, suffix := "A" } }
  , { form := { schedule := .first, identifier := "2B" }, title := "Application for rescission of judgment in terms of Rule 31(6)(a)", status := .active, explicitRuleReference := some { number := 31, subrule := some 6 } }
  , { form := { schedule := .first, identifier := "2C" }, title := "Application for rescission of judgment in terms of Rule 31(6)(b)", status := .active, explicitRuleReference := some { number := 31, subrule := some 6 } }
  , { form := { schedule := .first, identifier := "3" }, title := "Summons: provisional sentence", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "4" }, title := "Writ of arrest", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "5" }, title := "Arrest - bail bond", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "6" }, title := "Assignment of bail bond", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "7" }, title := "Notice to third party", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "8" }, title := "Notice to alleged partner", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "9" }, title := "Summons", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "10" }, title := "Combined summons", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "11" }, title := "Discovery - form of affidavit", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "12" }, title := "Notice in terms of Rule 35(5)", status := .active, explicitRuleReference := some { number := 35, subrule := some 5 } }
  , { form := { schedule := .first, identifier := "13" }, title := "Discovery - notice to produce", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "14" }, title := "Discovery - notice to inspect documents", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "15" }, title := "Discovery - notice to produce documents in pleadings", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "16" }, title := "Subpoena", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "16A" }, title := "Subpoena duces tecum", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "17" }, title := "Notice in terms of Rule 43", status := .active, explicitRuleReference := some { number := 43 } }
  , { form := { schedule := .first, identifier := "17A" }, title := "Restitution of conjugal rights", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "18" }, title := "Writ of execution", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "19" }, title := "Form of security under Rule 45(5)", status := .active, explicitRuleReference := some { number := 45, subrule := some 5 } }
  , { form := { schedule := .first, identifier := "20" }, title := "Writ of attachment - immovable property", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "20A" }, title := "Notice of attachment in execution", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "21" }, title := "Conditions of sale in execution of immovable property", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "21A" }, title := "Notice to cancel sale of immovable property in terms of Rule 46(11)(a)", status := .active, explicitRuleReference := some { number := 46, subrule := some 11 } }
  , { form := { schedule := .first, identifier := "22" }, title := "Minute of progress conference", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "23" }, title := "Notice of default", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "24" }, title := "Compliance certificate", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "25" }, title := "Notice in terms of section 309C(9) of the Criminal Procedure Act", status := .active, explicitRuleReference := some { number := 51, subrule := some 5 } }
  , { form := { schedule := .first, identifier := "26" }, title := "Notice of intention to tax bill of costs", status := .active, explicitRuleReference := none }
  , { form := { schedule := .first, identifier := "27" }, title := "Notice of agreement or opposition to mediation", status := .active, explicitRuleReference := none }
  ]

def secondScheduleRecords : List ScheduleEntryRecord :=
  [ { form := { schedule := .second, identifier := "A" }, title := "Writ of execution - movable property, provisional sentence", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "B" }, title := "Writ of attachment - provisional sentence - immovable property declared executable", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "C" }, title := "De restituendo bond after levy of a provisional sentence", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "D" }, title := "Certificate of ownership and encumbrances - sale in execution of immovable property", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "E" }, title := "Writ of ejectment", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "F" }, title := "Writ of commitment for contempt of court", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "G" }, title := "Writ of civil imprisonment", status := .repealed, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "H" }, title := "Writ of attachment ad fundandam jurisdictionem", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "I" }, title := "Authentication of signature", status := .active, explicitRuleReference := none }
  , { form := { schedule := .second, identifier := "J" }, title := "Certificate of service of foreign process", status := .active, explicitRuleReference := none }
  ]

/-- The 23 forms whose bodies are substituted in GN R.3397/2023. -/
def formsSubstitutedByGNR3397 : List ScheduleFormId :=
  [ { schedule := .first, identifier := "1" }
  , { schedule := .first, identifier := "2A" }
  , { schedule := .first, identifier := "3" }
  , { schedule := .first, identifier := "7" }
  , { schedule := .first, identifier := "8" }
  , { schedule := .first, identifier := "11" }
  , { schedule := .first, identifier := "12" }
  , { schedule := .first, identifier := "13" }
  , { schedule := .first, identifier := "14" }
  , { schedule := .first, identifier := "15" }
  , { schedule := .first, identifier := "16" }
  , { schedule := .first, identifier := "18" }
  , { schedule := .first, identifier := "19" }
  , { schedule := .first, identifier := "20" }
  , { schedule := .first, identifier := "21" }
  , { schedule := .second, identifier := "A" }
  , { schedule := .second, identifier := "B" }
  , { schedule := .second, identifier := "C" }
  , { schedule := .second, identifier := "E" }
  , { schedule := .second, identifier := "F" }
  , { schedule := .second, identifier := "H" }
  , { schedule := .second, identifier := "I" }
  , { schedule := .second, identifier := "J" }
  ]

theorem gn_r3397_substitutes_twenty_three_schedule_forms :
    formsSubstitutedByGNR3397.length = 23 := by decide

theorem gn_r3397_substitutes_fifteen_first_schedule_forms :
    (formsSubstitutedByGNR3397.filter (fun f => f.schedule == .first)).length = 15 := by decide

theorem gn_r3397_substitutes_eight_second_schedule_forms :
    (formsSubstitutedByGNR3397.filter (fun f => f.schedule == .second)).length = 8 := by decide

theorem gn_r3397_schedule_form_list_has_no_duplicates :
    formsSubstitutedByGNR3397.Nodup := by decide

theorem gn_r3397_does_not_insert_2026_form_16b :
    formsSubstitutedByGNR3397.contains
      { schedule := .first, identifier := "16B" } = false := by decide


structure ScheduleRepealRecord where
  form : ScheduleFormId
  instrument : String
  gazette : String
  effectiveDate : String
  deriving DecidableEq, Repr

def expressScheduleRepeals : List ScheduleRepealRecord :=
  [ { form := { schedule := .first, identifier := "4" }, instrument := "GNR 842", gazette := "G. 42497", effectiveDate := "1 July 2019" }
  , { form := { schedule := .first, identifier := "5" }, instrument := "GNR 842", gazette := "G. 42497", effectiveDate := "1 July 2019" }
  , { form := { schedule := .first, identifier := "6" }, instrument := "GNR 842", gazette := "G. 42497", effectiveDate := "1 July 2019" }
  , { form := { schedule := .first, identifier := "17A" }, instrument := "GNR 1318", gazette := "G. 42064", effectiveDate := "10 January 2019" }
  , { form := { schedule := .first, identifier := "22" }, instrument := "GNR 373", gazette := "G. 22265", effectiveDate := "1 June 2001" }
  , { form := { schedule := .first, identifier := "23" }, instrument := "GNR 373", gazette := "G. 22265", effectiveDate := "1 June 2001" }
  , { form := { schedule := .first, identifier := "24" }, instrument := "GNR 373", gazette := "G. 22265", effectiveDate := "1 June 2001" }
  , { form := { schedule := .second, identifier := "G" }, instrument := "GNR 2410", gazette := "G. 13558", effectiveDate := "1 November 1991" }
  ]

theorem schedule_repeal_provenance_has_eight_entries :
    expressScheduleRepeals.length = 8 := by decide

theorem schedule_repeal_provenance_matches_catalogue_status :
    expressScheduleRepeals.map ScheduleRepealRecord.form =
      ((firstScheduleRecords ++ secondScheduleRecords).filter
        (fun f => f.status == .repealed)).map ScheduleEntryRecord.form := by
  decide

theorem first_schedule_record_ids_match_catalogue :
    firstScheduleRecords.map ScheduleEntryRecord.form = firstScheduleForms := by
  decide

theorem second_schedule_record_ids_match_catalogue :
    secondScheduleRecords.map ScheduleEntryRecord.form = secondScheduleForms := by
  decide

theorem first_schedule_contains_thirty_five_entries :
    firstScheduleRecords.length = 35 := by
  decide

theorem second_schedule_contains_ten_entries :
    secondScheduleRecords.length = 10 := by
  decide

theorem first_schedule_contains_seven_expressly_repealed_forms :
    (firstScheduleRecords.filter
      (fun f => f.status == .repealed)).length = 7 := by
  decide

theorem second_schedule_contains_one_expressly_repealed_form :
    (secondScheduleRecords.filter
      (fun f => f.status == .repealed)).length = 1 := by
  decide


/-! ## 2026 First Schedule addition — Form 16B
GN R.7531, GG 54757, effective 3 July 2026. The form's operative fields
are transcribed below as a field catalogue; conditional service and remote-
testimony requirements are represented in the Rule 54 predicates.
-/

def form16BRecord : ScheduleEntryRecord :=
  { form := { schedule := .first, identifier := "16B" }
    title := "Subpoena in criminal proceedings"
    status := .active
    explicitRuleReference := some { number := 54 } }

def firstScheduleRecordsEffective2026 : List ScheduleEntryRecord :=
  firstScheduleRecords.take 21 ++ [form16BRecord] ++ firstScheduleRecords.drop 21

theorem first_schedule_effective_2026_contains_thirty_six_entries :
    firstScheduleRecordsEffective2026.length = 36 := by
  decide


theorem current_first_schedule_records_match_effective_form_ids :
    firstScheduleRecordsEffective2026.map ScheduleEntryRecord.form =
      firstScheduleFormsEffective2026 := by
  decide

def activeFirstScheduleForms2026 : List ScheduleFormId :=
  (firstScheduleRecordsEffective2026.filter
    (fun record => record.status == .active)).map ScheduleEntryRecord.form

def activeSecondScheduleForms2026 : List ScheduleFormId :=
  (secondScheduleRecords.filter
    (fun record => record.status == .active)).map ScheduleEntryRecord.form

def activeCurrentScheduleForms2026 : List ScheduleFormId :=
  activeFirstScheduleForms2026 ++ activeSecondScheduleForms2026

def formIdOccursIn (needle : ScheduleFormId) (haystack : List ScheduleFormId) : Bool :=
  haystack.any (fun candidate => decide (candidate = needle))

def activeFormsOutsideGNR3397 : List ScheduleFormId :=
  activeCurrentScheduleForms2026.filter (fun form =>
    !formIdOccursIn form formsSubstitutedByGNR3397 &&
      !(decide (form = form16BRecord.form)))

theorem current_first_schedule_has_twenty_nine_active_forms :
    activeFirstScheduleForms2026.length = 29 := by decide

theorem current_second_schedule_has_nine_active_forms :
    activeSecondScheduleForms2026.length = 9 := by decide

theorem current_schedule_has_thirty_eight_active_forms :
    activeCurrentScheduleForms2026.length = 38 := by decide

theorem fourteen_active_forms_outside_gnr3397 :
    activeFormsOutsideGNR3397.length = 14 := by decide

theorem thirteen_first_schedule_forms_outside_gnr3397 :
    (activeFormsOutsideGNR3397.filter
      (fun form => form.schedule == .first)).length = 13 := by decide

theorem one_second_schedule_form_outside_gnr3397 :
    (activeFormsOutsideGNR3397.filter
      (fun form => form.schedule == .second)).length = 1 := by decide

def expectedActiveFormsOutsideGNR3397 : List ScheduleFormId :=
  [ { schedule := .first, identifier := "2" }
  , { schedule := .first, identifier := "2(A)" }
  , { schedule := .first, identifier := "2B" }
  , { schedule := .first, identifier := "2C" }
  , { schedule := .first, identifier := "9" }
  , { schedule := .first, identifier := "10" }
  , { schedule := .first, identifier := "16A" }
  , { schedule := .first, identifier := "17" }
  , { schedule := .first, identifier := "20A" }
  , { schedule := .first, identifier := "21A" }
  , { schedule := .first, identifier := "25" }
  , { schedule := .first, identifier := "26" }
  , { schedule := .first, identifier := "27" }
  , { schedule := .second, identifier := "D" }
  ]

theorem active_forms_outside_gnr3397_match_exact_identifiers :
    activeFormsOutsideGNR3397 =
      expectedActiveFormsOutsideGNR3397 := by decide

inductive Form16BField
  | division
  | caseNumber
  | courtLocation
  | courtroomNumber
  | trialDate
  | trialTime
  | physicalCourtAddress
  | uniqueReferenceNumber
  | policeStation
  | CASNumber
  | accusedName
  | offenceCharged
  | witnessName
  | witnessAge
  | guardianOrAppropriateAdult
  | witnessResidentialOrBusinessAddress
  | witnessCellphone
  | witnessEmail
  | sheriffServiceInstructions
  | serviceMethods
  | appearanceAndAttendanceDirections
  | remoteAudiovisualTestimonyOption
  | section158Information
  | stateAdvocateNameAndContact
  | courtManagerNameAndContact
  | booksPapersDocumentsOrObjectsToProduce
  | witnessFeeInformation
  | addressChangeDuty
  | investigatingOfficerContact
  | section183Consequences
  | nonAttendanceConsequences
  | subpoenaExplanationConfirmation
  | authorisedOfficerSignatureAndCapacity
  | recipientSignatureAndCapacity
  | officialReturnOfService
  | personalOrSubstitutedServiceDetails
  | affixingAndPriorAttemptDetails
  | agreedEmailOrCellphoneDeliveryProof
  | audiovisualLinkTransmissionProof
  deriving DecidableEq, Repr

def form16BFields : List Form16BField :=
  [ .division, .caseNumber, .courtLocation, .courtroomNumber, .trialDate,
    .trialTime, .physicalCourtAddress, .uniqueReferenceNumber, .policeStation,
    .CASNumber, .accusedName, .offenceCharged, .witnessName, .witnessAge,
    .guardianOrAppropriateAdult, .witnessResidentialOrBusinessAddress,
    .witnessCellphone, .witnessEmail, .sheriffServiceInstructions, .serviceMethods,
    .appearanceAndAttendanceDirections, .remoteAudiovisualTestimonyOption,
    .section158Information, .stateAdvocateNameAndContact, .courtManagerNameAndContact,
    .booksPapersDocumentsOrObjectsToProduce, .witnessFeeInformation, .addressChangeDuty,
    .investigatingOfficerContact, .section183Consequences, .nonAttendanceConsequences,
    .subpoenaExplanationConfirmation, .authorisedOfficerSignatureAndCapacity,
    .recipientSignatureAndCapacity, .officialReturnOfService,
    .personalOrSubstitutedServiceDetails, .affixingAndPriorAttemptDetails,
    .agreedEmailOrCellphoneDeliveryProof, .audiovisualLinkTransmissionProof ]

theorem form16B_field_catalogue_has_thirty_nine_entries :
    form16BFields.length = 39 := by decide

theorem form16B_field_catalogue_has_no_duplicate_fields :
    form16BFields.Nodup := by decide



/-! ## Rule 54 / Form 16B field-level alignment — GN R.7531/2026

The 39-field catalogue is now linked to the Rule 54 subpoena predicate. The
Gazette form does not label a DPP-contact field or an audiovisual-coordinator
contact field. Rule 54(8)(d)(iv)–(v) nevertheless requires those details; the
alignment therefore requires a separate DPP contact supplement, and a separate
coordinator contact supplement when audiovisual testimony is authorised.
-/

structure Rule54Form16BAlignment2026 where
  subpoena : Rule54CriminalSubpoena2026
  fieldsPresent : List Form16BField
  divisionCaseAndCourtLocationFieldsCompleted : Prop
  courtroomDateTimeAndPhysicalAddressFieldsCompleted : Prop
  uniqueReferencePoliceStationAndCASFieldsCompleted : Prop
  accusedOffenceAndWitnessIdentityFieldsCompleted : Prop
  childWitness : Prop
  guardianOrAppropriateAdultDetailsCompleted : Prop
  witnessContactDetailsCompleted : Prop
  productionItemsOrNoProductionMarked : Prop
  witnessRightsAndConsequencesCompleted : Prop
  stateAdvocateCourtManagerAndInvestigatingOfficerContactsCompleted : Prop
  explanationAndReceiptFieldsCompleted : Prop
  returnOfServiceFieldsCompleted : Prop
  substituteServiceDetailsCompleted : Prop
  affixingAndPriorAttemptDetailsCompleted : Prop
  dppContactSupplementProvided : Prop
  audiovisualCoordinatorContactSupplementProvided : Prop

def ValidRule54Form16BAlignment2026
    (a : Rule54Form16BAlignment2026) : Prop :=
  ValidRule54CriminalSubpoena2026 a.subpoena ∧
  a.fieldsPresent = form16BFields ∧
  a.divisionCaseAndCourtLocationFieldsCompleted ∧
  a.courtroomDateTimeAndPhysicalAddressFieldsCompleted ∧
  a.uniqueReferencePoliceStationAndCASFieldsCompleted ∧
  a.accusedOffenceAndWitnessIdentityFieldsCompleted ∧
  (a.childWitness → a.guardianOrAppropriateAdultDetailsCompleted) ∧
  a.witnessContactDetailsCompleted ∧
  a.productionItemsOrNoProductionMarked ∧
  a.witnessRightsAndConsequencesCompleted ∧
  a.stateAdvocateCourtManagerAndInvestigatingOfficerContactsCompleted ∧
  a.explanationAndReceiptFieldsCompleted ∧
  a.returnOfServiceFieldsCompleted ∧
  (a.subpoena.serviceMethod = .deliveryToPersonAtLeast16AtResidenceOrWork →
    a.substituteServiceDetailsCompleted) ∧
  (a.subpoena.serviceMethod = .affixedToOuterOrPrincipalDoor →
    a.affixingAndPriorAttemptDetailsCompleted) ∧
  a.dppContactSupplementProvided ∧
  a.subpoena.DPPNameAndContactIncluded ∧
  (a.subpoena.courtAuthorisedAudiovisualTestimony →
    (a.audiovisualCoordinatorContactSupplementProvided ∧
      a.subpoena.audiovisualCoordinatorContactIncluded ∧
      a.subpoena.audiovisualLinkSentWhenAuthorised ∧
      a.subpoena.proofOfLinkAndAnyResponseSubmitted))

def rule54Form16BAlignmentFixture : Rule54Form16BAlignment2026 :=
  { subpoena :=
      { issuer := .directorOfPublicProsecutions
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
        proofOfLinkAndAnyResponseSubmitted := False }
    fieldsPresent := form16BFields
    divisionCaseAndCourtLocationFieldsCompleted := True
    courtroomDateTimeAndPhysicalAddressFieldsCompleted := True
    uniqueReferencePoliceStationAndCASFieldsCompleted := True
    accusedOffenceAndWitnessIdentityFieldsCompleted := True
    childWitness := False
    guardianOrAppropriateAdultDetailsCompleted := False
    witnessContactDetailsCompleted := True
    productionItemsOrNoProductionMarked := True
    witnessRightsAndConsequencesCompleted := True
    stateAdvocateCourtManagerAndInvestigatingOfficerContactsCompleted := True
    explanationAndReceiptFieldsCompleted := True
    returnOfServiceFieldsCompleted := True
    substituteServiceDetailsCompleted := False
    affixingAndPriorAttemptDetailsCompleted := False
    dppContactSupplementProvided := True
    audiovisualCoordinatorContactSupplementProvided := False }

theorem rule54_form16b_alignment_uses_all_catalogued_fields
    (a : Rule54Form16BAlignment2026)
    (h : ValidRule54Form16BAlignment2026 a) :
    a.fieldsPresent = form16BFields :=
  h.2.1

theorem rule54_form16b_alignment_requires_dpp_contact_supplement
    (a : Rule54Form16BAlignment2026)
    (h : ValidRule54Form16BAlignment2026 a) :
    a.dppContactSupplementProvided := by
  exact h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

theorem rule54_form16b_alignment_requires_coordinator_contact_when_audiovisual_authorised
    (a : Rule54Form16BAlignment2026)
    (h : ValidRule54Form16BAlignment2026 a)
    (ha : a.subpoena.courtAuthorisedAudiovisualTestimony) :
    a.audiovisualCoordinatorContactSupplementProvided := by
  exact (h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 ha).1

example : ValidRule54Form16BAlignment2026
    rule54Form16BAlignmentFixture := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      dppContactSupplementProvided := False } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        courtAuthorisedAudiovisualTestimony := True
        audiovisualLinkSentWhenAuthorised := True
        audiovisualCoordinatorContactIncluded := True
        proofOfLinkAndAnyResponseSubmitted := True }
      audiovisualCoordinatorContactSupplementProvided := True } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        courtAuthorisedAudiovisualTestimony := True
        audiovisualLinkSentWhenAuthorised := True
        audiovisualCoordinatorContactIncluded := True
        proofOfLinkAndAnyResponseSubmitted := True }
      audiovisualCoordinatorContactSupplementProvided := False } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        serviceMethod := .deliveryToPersonAtLeast16AtResidenceOrWork
        substituteRecipientApparentlyAtLeast16 := True
        substituteRecipientApparentlyResidesOrWorksThere := True }
      substituteServiceDetailsCompleted := True } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        serviceMethod := .deliveryToPersonAtLeast16AtResidenceOrWork
        substituteRecipientApparentlyAtLeast16 := True
        substituteRecipientApparentlyResidesOrWorksThere := True }
      substituteServiceDetailsCompleted := False } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        serviceMethod := .affixedToOuterOrPrincipalDoor
        premisesKeptClosedToPreventService := True }
      affixingAndPriorAttemptDetailsCompleted := True } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      subpoena := { rule54Form16BAlignmentFixture.subpoena with
        serviceMethod := .affixedToOuterOrPrincipalDoor
        premisesKeptClosedToPreventService := True }
      affixingAndPriorAttemptDetailsCompleted := False } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      childWitness := True
      guardianOrAppropriateAdultDetailsCompleted := True } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]

example : ¬ ValidRule54Form16BAlignment2026
    { rule54Form16BAlignmentFixture with
      childWitness := True
      guardianOrAppropriateAdultDetailsCompleted := False } := by
  simp [ValidRule54Form16BAlignment2026, rule54Form16BAlignmentFixture,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026]


/-! ## Rule 54 core procedural branch regressions -/

example : ValidRule54IndictmentProcess2026
    { indictmentPresented := True
      writIssuer := .directorOfPublicProsecutions
      trialNoticeIssuer := .directorOfPublicProsecutions
      sheriffDeliveryIssuer := .directorOfPublicProsecutions
      writIssued := True
      writDirectedToSheriff := True
      noticeOfTrialEndorsedOrAnnexed := True
      noticeSpecifiesCourtSessionAndTime := True
      writIndictmentAndNoticeDeliveredToSheriff := True
      copiesForEachAccused := True
      privateProsecution := False
      privateProsecutionServiceCostsPaidToSheriffAtDelivery := False } := by
  simp [ValidRule54IndictmentProcess2026]

example : ValidRule54IndictmentProcess2026
    { indictmentPresented := True
      writIssuer := .privateProsecutorLegalRepresentative
      trialNoticeIssuer := .otherProsecutorLegalRepresentative
      sheriffDeliveryIssuer := .otherProsecutor
      writIssued := True
      writDirectedToSheriff := True
      noticeOfTrialEndorsedOrAnnexed := True
      noticeSpecifiesCourtSessionAndTime := True
      writIndictmentAndNoticeDeliveredToSheriff := True
      copiesForEachAccused := True
      privateProsecution := True
      privateProsecutionServiceCostsPaidToSheriffAtDelivery := True } := by
  simp [ValidRule54IndictmentProcess2026]

example : ¬ ValidRule54IndictmentProcess2026
    { indictmentPresented := True
      writIssuer := .privateProsecutor
      trialNoticeIssuer := .otherProsecutor
      sheriffDeliveryIssuer := .otherProsecutor
      writIssued := True
      writDirectedToSheriff := True
      noticeOfTrialEndorsedOrAnnexed := True
      noticeSpecifiesCourtSessionAndTime := True
      writIndictmentAndNoticeDeliveredToSheriff := True
      copiesForEachAccused := True
      privateProsecution := True
      privateProsecutionServiceCostsPaidToSheriffAtDelivery := False } := by
  simp [ValidRule54IndictmentProcess2026]

example : ValidRule54CommittedForSentence2026
    { personCommittedForSentenceUnderSection121 := True
      indictedBeforeHighCourt := True
      courtMayBringUpAtAnyCriminalSitting := True } := by
  simp [ValidRule54CommittedForSentence2026]

example : ¬ ValidRule54CommittedForSentence2026
    { personCommittedForSentenceUnderSection121 := True
      indictedBeforeHighCourt := True
      courtMayBringUpAtAnyCriminalSitting := False } := by
  simp [ValidRule54CommittedForSentence2026]

example : ValidRule54ChangeOfTrialPlace2026
    { applicationToChangePlaceOfTrial := True
      madeOnNotice := True
      madeByDPPOrAccused := True
      courtMayMakeAppropriateOrder := True
      courtActuallyMakesOrder := False } := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ¬ ValidRule54ChangeOfTrialPlace2026
    { applicationToChangePlaceOfTrial := True
      madeOnNotice := False
      madeByDPPOrAccused := True
      courtMayMakeAppropriateOrder := True
      courtActuallyMakesOrder := False } := by
  simp [ValidRule54ChangeOfTrialPlace2026]

example : ValidRule54UnpaidContemptFineWarrant2026
    { courtImposedContemptFine := True
      fineNotDulyPaid := True
      registrarFurnishesFineParticularsToSheriff := True
      registrarDeliversCompletedWarrant := True
      sheriffExecutesImmediatelyOnDelivery := True } := by
  simp [ValidRule54UnpaidContemptFineWarrant2026]

example : ¬ ValidRule54UnpaidContemptFineWarrant2026
    { courtImposedContemptFine := True
      fineNotDulyPaid := True
      registrarFurnishesFineParticularsToSheriff := True
      registrarDeliversCompletedWarrant := True
      sheriffExecutesImmediatelyOnDelivery := False } := by
  simp [ValidRule54UnpaidContemptFineWarrant2026]

example : ValidRule54CriminalSubpoena2026
    { rule54Form16BAlignmentFixture.subpoena with
      witnessRequestsOriginal := True
      originalExhibitedToWitness := True } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54Form16BAlignmentFixture]

example : ¬ ValidRule54CriminalSubpoena2026
    { rule54Form16BAlignmentFixture.subpoena with
      witnessRequestsOriginal := True
      originalExhibitedToWitness := False } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54Form16BAlignmentFixture]

example : ValidRule54CriminalSubpoena2026
    { rule54Form16BAlignmentFixture.subpoena with
      agreedCopyTransmission := some .email
      witnessAgreedToCopyTransmission := True
      agreedCopyTransmissionProofAttached := True } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54Form16BAlignmentFixture]

example : ¬ ValidRule54CriminalSubpoena2026
    { rule54Form16BAlignmentFixture.subpoena with
      agreedCopyTransmission := some .cellphone
      witnessAgreedToCopyTransmission := True
      agreedCopyTransmissionProofAttached := False } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54Form16BAlignmentFixture]

example : ValidRule54CriminalSubpoena2026
    { rule54Form16BAlignmentFixture.subpoena with
      courtIsCircuitCourt := True
      issuedFromRegistrarOffice := False } := by
  simp [ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026,
    rule54Form16BAlignmentFixture]


/-! ## Rule 55 — complete Circuit Court process branch witnesses -/

def rule55CircuitCourtProcessFixture : Rule55CircuitCourtProcess :=
  { processSummonsAccusedOrWitness := True
    summonsIssuer := .provincialDivisionRegistrar
    circuitRegistrarAtPlaceOfSitting := True
    processForAttorneyGeneralOrDeputyAsWitness := False
    processMayBeIssuedRegardlessOfCourtDateAppointment := True
    processDatedOnIssue := True
    processSignedByIssuingOfficer := True
    processEndorsedByPersonSuingItOut := True
    processDirectedToSheriff := True
    arrestAndBailProcess := False
    arrestProcessIssuedByMagistrateOrJudge := False
    circuitCourtClosed := True
    circuitRegistrarTransmitsExecutionWarrantList := True
    executionProcessRequiredAfterRecordsDeposited := False
    circuitRecordsDepositedWithProvincialRegistrar := False
    provincialDivisionMayIssueExecutionProcessToParty := False
    unpaidContemptFine := False
    fineParticularsAndWarrantDeliveredToSheriff := False
    circuitCourtClosedInCircuitTown := False
    circuitRegistrarReturnsFineRegisterToProvincialRegistrar := False
    fineReturnTransmittedImmediatelyOnClosing := False
    fineReturnCoversAllFinesDuringSitting := False
    fineReturnIncludesPartyNames := False
    fineReturnIncludesFineAmounts := False
    fineReturnIncludesDateImposed := False
    fineReturnIncludesDateWarrantDelivered := False
    fineReturnIncludesRemissionExtent := False
    fineReturnIncludesPaidWithoutWarrantStatus := False
    circuitDistrictComprisesMultipleMagisterialDistricts := False
    eachMagisterialDistrictClerkPerformsDutiesWithinOwnDistrict := False }

example : Rule55SummonsProcessCompliant rule55CircuitCourtProcessFixture := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      processForAttorneyGeneralOrDeputyAsWitness := True
      processEndorsedByPersonSuingItOut := True } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

/-- The Attorney-General witness exception under Rule 55(1) does not erase
    the separate endorsement prescribed for all process by Rule 55(3). -/
example : ¬ Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      processForAttorneyGeneralOrDeputyAsWitness := True
      processEndorsedByPersonSuingItOut := False } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : ¬ Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      processForAttorneyGeneralOrDeputyAsWitness := False
      processEndorsedByPersonSuingItOut := False } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      summonsIssuer := .magistratesCourtClerkOfDistrict
      circuitRegistrarAtPlaceOfSitting := False } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : ¬ Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      summonsIssuer := .magistratesCourtClerkOfDistrict
      circuitRegistrarAtPlaceOfSitting := True } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : Rule55SummonsProcessCompliant
    { rule55CircuitCourtProcessFixture with
      summonsIssuer := .circuitCourtRegistrar } := by
  unfold Rule55SummonsProcessCompliant
  simp [Rule55SummonsIssuerAuthorised, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

example : Rule55ArrestProcessCompliant
    { rule55CircuitCourtProcessFixture with
      arrestAndBailProcess := True
      arrestProcessIssuedByMagistrateOrJudge := True } := by
  simp [Rule55ArrestProcessCompliant, Rule55ProcessDateSignatureAndDirectionCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55ArrestProcessCompliant
    { rule55CircuitCourtProcessFixture with
      arrestAndBailProcess := True
      arrestProcessIssuedByMagistrateOrJudge := False } := by
  simp [Rule55ArrestProcessCompliant, Rule55ProcessDateSignatureAndDirectionCompliant, rule55CircuitCourtProcessFixture]

example : Rule55WarrantListTransmissionCompliant
    { rule55CircuitCourtProcessFixture with
      circuitCourtClosed := True
      circuitRegistrarTransmitsExecutionWarrantList := True } := by
  simp [Rule55WarrantListTransmissionCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55WarrantListTransmissionCompliant
    { rule55CircuitCourtProcessFixture with
      circuitCourtClosed := True
      circuitRegistrarTransmitsExecutionWarrantList := False } := by
  simp [Rule55WarrantListTransmissionCompliant, rule55CircuitCourtProcessFixture]

example : Rule55ProvincialExecutionProcessMayIssue
    { rule55CircuitCourtProcessFixture with
      executionProcessRequiredAfterRecordsDeposited := True
      circuitRecordsDepositedWithProvincialRegistrar := True
      provincialDivisionMayIssueExecutionProcessToParty := True } := by
  simp [Rule55ProvincialExecutionProcessMayIssue, rule55CircuitCourtProcessFixture]

example : ¬ Rule55ProvincialExecutionProcessMayIssue
    { rule55CircuitCourtProcessFixture with
      executionProcessRequiredAfterRecordsDeposited := True
      circuitRecordsDepositedWithProvincialRegistrar := True
      provincialDivisionMayIssueExecutionProcessToParty := False } := by
  simp [Rule55ProvincialExecutionProcessMayIssue, rule55CircuitCourtProcessFixture]

example : Rule55UnpaidFineExecutionCompliant
    { rule55CircuitCourtProcessFixture with
      unpaidContemptFine := True
      fineParticularsAndWarrantDeliveredToSheriff := True } := by
  simp [Rule55UnpaidFineExecutionCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55UnpaidFineExecutionCompliant
    { rule55CircuitCourtProcessFixture with
      unpaidContemptFine := True
      fineParticularsAndWarrantDeliveredToSheriff := False } := by
  simp [Rule55UnpaidFineExecutionCompliant, rule55CircuitCourtProcessFixture]

example : Rule55FineReturnCompliant
    { rule55CircuitCourtProcessFixture with
      circuitCourtClosedInCircuitTown := True
      fineParticularsAndWarrantDeliveredToSheriff := True
      circuitRegistrarReturnsFineRegisterToProvincialRegistrar := True
      fineReturnTransmittedImmediatelyOnClosing := True
      fineReturnCoversAllFinesDuringSitting := True
      fineReturnIncludesPartyNames := True
      fineReturnIncludesFineAmounts := True
      fineReturnIncludesDateImposed := True
      fineReturnIncludesDateWarrantDelivered := True
      fineReturnIncludesRemissionExtent := True
      fineReturnIncludesPaidWithoutWarrantStatus := True } := by
  simp [Rule55FineReturnCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55FineReturnCompliant
    { rule55CircuitCourtProcessFixture with
      circuitCourtClosedInCircuitTown := True
      fineParticularsAndWarrantDeliveredToSheriff := True
      circuitRegistrarReturnsFineRegisterToProvincialRegistrar := True
      fineReturnTransmittedImmediatelyOnClosing := True
      fineReturnCoversAllFinesDuringSitting := True
      fineReturnIncludesPartyNames := True
      fineReturnIncludesFineAmounts := True
      fineReturnIncludesDateImposed := True
      fineReturnIncludesDateWarrantDelivered := False
      fineReturnIncludesRemissionExtent := True
      fineReturnIncludesPaidWithoutWarrantStatus := True } := by
  simp [Rule55FineReturnCompliant, rule55CircuitCourtProcessFixture]

example : Rule55MultiDistrictClerkDutiesCompliant
    { rule55CircuitCourtProcessFixture with
      circuitDistrictComprisesMultipleMagisterialDistricts := True
      eachMagisterialDistrictClerkPerformsDutiesWithinOwnDistrict := True } := by
  simp [Rule55MultiDistrictClerkDutiesCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55MultiDistrictClerkDutiesCompliant
    { rule55CircuitCourtProcessFixture with
      circuitDistrictComprisesMultipleMagisterialDistricts := True
      eachMagisterialDistrictClerkPerformsDutiesWithinOwnDistrict := False } := by
  simp [Rule55MultiDistrictClerkDutiesCompliant, rule55CircuitCourtProcessFixture]


example : Rule55FineReturnCompliant
    { rule55CircuitCourtProcessFixture with
      circuitCourtClosedInCircuitTown := True
      circuitRegistrarReturnsFineRegisterToProvincialRegistrar := True
      fineReturnTransmittedImmediatelyOnClosing := True
      fineReturnCoversAllFinesDuringSitting := True
      fineReturnIncludesPartyNames := True
      fineReturnIncludesFineAmounts := True
      fineReturnIncludesDateImposed := True
      fineReturnIncludesDateWarrantDelivered := False
      fineReturnIncludesRemissionExtent := True
      fineReturnIncludesPaidWithoutWarrantStatus := True } := by
  simp [Rule55FineReturnCompliant, rule55CircuitCourtProcessFixture]

example : ¬ Rule55ArrestProcessCompliant
    { rule55CircuitCourtProcessFixture with
      arrestAndBailProcess := True
      arrestProcessIssuedByMagistrateOrJudge := True
      processSignedByIssuingOfficer := False } := by
  simp [Rule55ArrestProcessCompliant, Rule55ProcessDateSignatureAndDirectionCompliant,
    rule55CircuitCourtProcessFixture]

/-! ## Department-hosted form currency audit

The Department portal's 19 linked PDFs are not a uniform current-form set.
This record keeps the portal's publication status distinct from the legal
status of the Schedule form.
-/

inductive DepartmentPortalFormCurrency
  | supersededByGN3397
  | supersededByEarlierGazette
  | repealed
  | unresolvedOfficialCopy
  | laterVersionNeedsReconciliation
  | currentGazetteVersion
  deriving DecidableEq, Repr

structure DepartmentPortalFormRecord where
  form : ScheduleFormId
  sourceTitle : String
  currency : DepartmentPortalFormCurrency
  sourceDate : Option GregorianDate
  note : String
  deriving DecidableEq, Repr

def departmentPortalFormAudit : List DepartmentPortalFormRecord :=
  [ DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "2" }
      "Notice of motion (to registrar)" .supersededByEarlierGazette none
      "Legacy portal PDF; operative form substituted by GN R.3/2016, effective 22 March 2016; use FORM_2_2A_17_CURRENT.md."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "2(A)" }
      "Notice of motion (to registrar and respondent)" .supersededByEarlierGazette none
      "Legacy portal PDF; operative form substituted by GN R.3/2016, effective 22 March 2016; distinct from Form 2A (Rule 46A). Use FORM_2_2A_17_CURRENT.md."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "6" }
      "Assignment of bail bond" .repealed none
      "Portal still links a PDF, but the Schedule catalogue records repeal by GN R.842 of 2019."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "7" }
      "Notice to third party" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "8" }
      "Notice to alleged partner" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "11" }
      "Discovery - form of affidavit" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "12" }
      "Notice in terms of Rule 35(5)" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "13" }
      "Discovery - notice to produce" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "14" }
      "Discovery - notice to inspect documents" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "15" }
      "Discovery - notice to produce documents in pleadings" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "17" }
      "Notice in terms of Rule 43" .supersededByEarlierGazette none
      "Legacy portal PDF; operative form substituted by GN R.1318/2018, effective 10 January 2019; use FORM_2_2A_17_CURRENT.md."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "19" }
      "Form of security under Rule 45(5)" .supersededByGN3397 none
      "Use the substituted Gazette form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .first, identifier := "21" }
      "Conditions of sale in execution of immovable property"
      .currentGazetteVersion
      (some { year := 2024, month := 11, day := 22 })
      "Department PDF dated 22 November 2024 matches Form 21 substituted by GN R.5560/2024, effective 27 December 2024; no later Form 21 substitution identified through 18 December 2026."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "A" }
      "Writ of execution - movable property, provisional sentence" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "B" }
      "Writ of attachment - provisional sentence - immovable property" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "C" }
      "De restituendo bond" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "E" }
      "Writ of ejectment" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "F" }
      "Writ of commitment for contempt of court" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023."
  , DepartmentPortalFormRecord.mk
      { schedule := .second, identifier := "H" }
      "Writ of attachment ad fundandam jurisdictionem" .supersededByGN3397 none
      "Use the substituted Second Schedule form in GN R.3397/2023." ]

theorem department_portal_form_audit_has_nineteen_records :
    departmentPortalFormAudit.length = 19 := by decide

theorem department_portal_form_audit_has_no_duplicate_form_ids :
    (departmentPortalFormAudit.map DepartmentPortalFormRecord.form).Nodup := by decide

theorem department_portal_audit_has_fourteen_gazette_superseded_pdfs :
    (departmentPortalFormAudit.filter
      (fun record => record.currency == .supersededByGN3397)).length = 14 := by decide

theorem department_portal_audit_marks_form_six_repealed :
    (departmentPortalFormAudit.filter
      (fun record => record.form.identifier == "6")).all
        (fun record => record.currency == .repealed) = true := by decide

theorem department_portal_audit_has_three_earlier_gazette_superseded_pdfs :
    (departmentPortalFormAudit.filter
      (fun record => record.currency == .supersededByEarlierGazette)).length = 3 := by decide

theorem department_portal_audit_has_no_unresolved_official_copies :
    (departmentPortalFormAudit.filter
      (fun record => record.currency == .unresolvedOfficialCopy)).length = 0 := by decide

theorem department_portal_audit_identifies_current_form_twenty_one_version :
    (departmentPortalFormAudit.filter
      (fun record => record.form.identifier == "21")).all
        (fun record => record.currency == .currentGazetteVersion) = true := by decide


/-! ## Additional Schedule transcription coverage

These 14 identifiers have working text transcriptions in
forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md. Form 25 is now checked against the
primary GN R.518/2009 Gazette scan (GG 32208, pp. 64–65); the form and
acknowledgement headings were corrected to section 309C(9). Form D's working text is from a SAFLII-hosted reproduction;
the Department-linked consolidation lists the title but omits the body. The portal copies of Forms
2, 2(A) and 17 are legacy versions. This list records text availability only.
-/

def additionalScheduleTranscriptions : List ScheduleFormId :=
  [ { schedule := .first, identifier := "2" }
  , { schedule := .first, identifier := "2(A)" }
  , { schedule := .first, identifier := "2B" }
  , { schedule := .first, identifier := "2C" }
  , { schedule := .first, identifier := "9" }
  , { schedule := .first, identifier := "10" }
  , { schedule := .first, identifier := "16A" }
  , { schedule := .first, identifier := "17" }
  , { schedule := .first, identifier := "20A" }
  , { schedule := .first, identifier := "21A" }
  , { schedule := .first, identifier := "25" }
  , { schedule := .first, identifier := "26" }
  , { schedule := .first, identifier := "27" }
  , { schedule := .second, identifier := "D" } ]

theorem additional_schedule_transcriptions_have_fourteen_entries :
    additionalScheduleTranscriptions.length = 14 := by decide

theorem additional_schedule_transcriptions_have_no_duplicate_ids :
    additionalScheduleTranscriptions.Nodup := by decide

theorem additional_schedule_transcriptions_have_thirteen_first_schedule_forms :
    (additionalScheduleTranscriptions.filter
      (fun form => form.schedule == .first)).length = 13 := by decide

theorem additional_schedule_transcriptions_have_one_second_schedule_form :
    (additionalScheduleTranscriptions.filter
      (fun form => form.schedule == .second)).length = 1 := by decide


/-! ## First Schedule Form 25 — primary-source field catalogue

Form 25 is substituted by GN R.518/2009, GG 32208, Gazette pp. 64–65,
effective 15 June 2009. Its operative heading and acknowledgement both refer
to section 309C(9) of the Criminal Procedure Act 51 of 1977. Rule 51(5)(a)
requires the notice to correspond substantially with Form 25.
-/

inductive Form25ApplicationType
  | condonation
  | leaveToAppeal
  | furtherEvidence
  deriving DecidableEq, Repr

inductive Form25Field
  | division
  | highCourtCaseNumber
  | lowerCourtCaseNumber
  | lowerCourtLocation
  | stateAndAppellant
  | charge
  | directorOfPublicProsecutionsOrDesignatedPerson
  | applicationType
  | hearingDate
  | hearingTime
  | hearingPlace
  | directorOrDesignatedPersonAddress
  | appellantAddress
  | appellantLegalRepresentativeAddress
  | registrarOfHighCourt
  | acknowledgementOfReceipt
  | directorOrDesignatedPersonSignature
  | directorOrDesignatedPersonName
  | appellantSignature
  | appellantName
  deriving DecidableEq, Repr

def form25Fields : List Form25Field :=
  [ .division, .highCourtCaseNumber, .lowerCourtCaseNumber,
    .lowerCourtLocation, .stateAndAppellant, .charge,
    .directorOfPublicProsecutionsOrDesignatedPerson, .applicationType,
    .hearingDate, .hearingTime, .hearingPlace,
    .directorOrDesignatedPersonAddress, .appellantAddress,
    .appellantLegalRepresentativeAddress, .registrarOfHighCourt,
    .acknowledgementOfReceipt, .directorOrDesignatedPersonSignature,
    .directorOrDesignatedPersonName, .appellantSignature, .appellantName ]

theorem form25_field_catalogue_has_twenty_entries :
    form25Fields.length = 20 := by decide

theorem form25_field_catalogue_has_no_duplicate_fields :
    form25Fields.Nodup := by decide

def form25ApplicationTypes : List Form25ApplicationType :=
  [ .condonation, .leaveToAppeal, .furtherEvidence ]

theorem form25_has_three_alternative_application_types :
    form25ApplicationTypes.length = 3 := by decide

theorem form25_application_types_have_no_duplicates :
    form25ApplicationTypes.Nodup := by decide

/-! ## Complete active Schedule transcription set

The three source groups above comprise every currently active Schedule
identifier in the catalogue: the 23 GN R.3397/2023 substitutions, the 14
additional forms, and Form 16B inserted by GN R.7531/2026. This is a
catalogue-coverage theorem only; source currency and field semantics remain
separately qualified in the Markdown audit.
-/

def form16BIdentifier : ScheduleFormId :=
  { schedule := .first, identifier := "16B" }

def transcribedActiveScheduleForms : List ScheduleFormId :=
  formsSubstitutedByGNR3397 ++ additionalScheduleTranscriptions ++
    [form16BIdentifier]

def activeScheduleCatalogueForms : List ScheduleFormId :=
  ((firstScheduleRecords.filter
    (fun record => record.status == .active)).map
      (fun record => record.form)) ++
  ((secondScheduleRecords.filter
    (fun record => record.status == .active)).map
      (fun record => record.form)) ++
  [form16BIdentifier]

theorem transcribed_active_schedule_forms_have_thirty_eight_entries :
    transcribedActiveScheduleForms.length = 38 := by decide

theorem transcribed_active_schedule_forms_have_no_duplicate_ids :
    transcribedActiveScheduleForms.Nodup := by decide

theorem transcribed_active_schedule_forms_match_active_catalogue :
    List.Perm activeScheduleCatalogueForms transcribedActiveScheduleForms := by decide

theorem active_first_schedule_catalogue_has_twenty_eight_entries :
    (firstScheduleRecords.filter
      (fun record => record.status == .active)).length = 28 := by decide

theorem active_second_schedule_catalogue_has_nine_entries :
    (secondScheduleRecords.filter
      (fun record => record.status == .active)).length = 9 := by decide


/-! ## First Schedule Form 27 — Rule 41A mediation notice

Primary source: GN R.107, GG 43000, 7 February 2020, Gazette p. 36,
effective 9 March 2020. Form 27 records whether the party agrees to or
opposes referral to mediation and the reasons for that position.
-/

inductive Form27MediationPosition
  | agrees
  | opposes
  deriving DecidableEq, Repr

structure Form27MediationNotice where
  partyAndCapacityIdentified : Prop
  caseNumberProvided : Prop
  divisionIdentified : Prop
  position : Form27MediationPosition
  reasonsProvided : Prop
  datedAndSigned : Prop

def ValidForm27MediationNotice (n : Form27MediationNotice) : Prop :=
  n.partyAndCapacityIdentified ∧
  n.caseNumberProvided ∧
  n.divisionIdentified ∧
  n.reasonsProvided ∧
  n.datedAndSigned

theorem form27_mediation_notice_records_an_election
    (n : Form27MediationNotice) :
    n.position = .agrees ∨ n.position = .opposes := by
  cases n.position <;> simp

theorem form27_mediation_notice_requires_reasons
    (n : Form27MediationNotice)
    (h : ValidForm27MediationNotice n) :
    n.reasonsProvided :=
  h.2.2.2.1

theorem form27_mediation_notice_requires_identified_party_and_case
    (n : Form27MediationNotice)
    (h : ValidForm27MediationNotice n) :
    n.partyAndCapacityIdentified ∧ n.caseNumberProvided :=
  ⟨h.1, h.2.1⟩


/-! ## GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas

Primary source: GN R.3397/2023, GG 48571, Gazette pp. 68–72, effective
19 June 2023. The following field catalogues are distinct from the active
Form 2(A) notice-of-motion form (GN R.3/2016).
-/

inductive Form1EdictalCitationField
  | division
  | plaintiff
  | defendant
  | recipientName
  | recipientSex
  | recipientOccupation
  | formerResidence
  | noticePeriodDays
  | plaintiffInAction
  | defendantInAction
  | claimA
  | claimB
  | claimC
  | dateOfIssue
  | registrarSignature
  | plaintiffAttorney
  | addressForService
  deriving DecidableEq, Repr

def form1EdictalCitationFields : List Form1EdictalCitationField :=
  [ .division, .plaintiff, .defendant, .recipientName, .recipientSex,
    .recipientOccupation, .formerResidence, .noticePeriodDays,
    .plaintiffInAction, .defendantInAction, .claimA, .claimB, .claimC,
    .dateOfIssue, .registrarSignature, .plaintiffAttorney, .addressForService ]

theorem form1_edictal_citation_has_seventeen_field_slots :
    form1EdictalCitationFields.length = 17 := by decide

theorem form1_edictal_citation_field_slots_are_unique :
    form1EdictalCitationFields.Nodup := by decide

inductive Form2AExecutionApplicationField
  | division
  | caseNumber
  | applicant
  | respondent
  | hearingDate
  | hearingTime
  | proposedOrderA
  | proposedOrderB
  | proposedOrderC
  | supportingAffidavitDeponent
  | serviceAddress
  | oppositionAffidavit
  | respondentServiceAddressWithin25Km
  | respondentEmailWhereAvailable
  | respondentPostalAddressWhereAvailable
  | respondentFacsimileWhereAvailable
  | hearingAppearanceDate
  | admissionOrDenialOfAllegations
  | groundsOfOpposition
  | dateOfNotice
  | applicantOrAttorneySignature
  | applicantOrAttorneyAddress
  | registrar
  | respondentServiceCopy
  deriving DecidableEq, Repr

def form2AExecutionApplicationFields : List Form2AExecutionApplicationField :=
  [ .division, .caseNumber, .applicant, .respondent, .hearingDate,
    .hearingTime, .proposedOrderA, .proposedOrderB, .proposedOrderC,
    .supportingAffidavitDeponent, .serviceAddress, .oppositionAffidavit,
    .respondentServiceAddressWithin25Km, .respondentEmailWhereAvailable,
    .respondentPostalAddressWhereAvailable,
    .respondentFacsimileWhereAvailable, .hearingAppearanceDate,
    .admissionOrDenialOfAllegations, .groundsOfOpposition, .dateOfNotice,
    .applicantOrAttorneySignature, .applicantOrAttorneyAddress, .registrar,
    .respondentServiceCopy ]

theorem form2a_execution_application_has_twenty_four_field_slots :
    form2AExecutionApplicationFields.length = 24 := by decide

theorem form2a_execution_application_field_slots_are_unique :
    form2AExecutionApplicationFields.Nodup := by decide

/-- Rule 46A Form 2A requires a respondent opposing the application to serve
    and file an affidavit within 10 days of service of the notice. -/
def form2ARespondentAffidavitDeadlineDays : Nat := 10

/-- The respondent must appoint a service address within 25 kilometres of
    the Registrar; email, postal and facsimile details are supplied where
    available. -/
structure Form2ARespondentServiceDetails where
  serviceAddressWithin25Km : Prop
  emailAvailable : Prop
  emailProvided : Prop
  postalAddressAvailable : Prop
  postalAddressProvided : Prop
  facsimileAvailable : Prop
  facsimileProvided : Prop

def ValidForm2ARespondentServiceDetails
    (s : Form2ARespondentServiceDetails) : Prop :=
  s.serviceAddressWithin25Km ∧
  (s.emailAvailable → s.emailProvided) ∧
  (s.postalAddressProvided → s.postalAddressAvailable) ∧
  (s.facsimileProvided → s.facsimileAvailable) ∧
  ((s.postalAddressAvailable ∨ s.facsimileAvailable) →
    (s.postalAddressProvided ∨ s.facsimileProvided))

theorem form2a_service_address_must_be_within_25_kilometres
    (s : Form2ARespondentServiceDetails)
    (h : ValidForm2ARespondentServiceDetails s) :
    s.serviceAddressWithin25Km :=
  h.1

theorem form2a_email_is_required_when_available
    (s : Form2ARespondentServiceDetails)
    (h : ValidForm2ARespondentServiceDetails s)
    (available : s.emailAvailable) :
    s.emailProvided :=
  h.2.1 available

theorem form2a_postal_or_facsimile_address_is_required_when_available
    (s : Form2ARespondentServiceDetails)
    (h : ValidForm2ARespondentServiceDetails s)
    (available : s.postalAddressAvailable ∨ s.facsimileAvailable) :
    s.postalAddressProvided ∨ s.facsimileProvided :=
  h.2.2.2.2 available

def form2ARespondentServiceDetailsWithoutOptionalChannels :
    Form2ARespondentServiceDetails :=
  { serviceAddressWithin25Km := True
    emailAvailable := False
    emailProvided := False
    postalAddressAvailable := False
    postalAddressProvided := False
    facsimileAvailable := False
    facsimileProvided := False }

theorem form2a_optional_contact_channels_need_not_be_invented :
    ValidForm2ARespondentServiceDetails
      form2ARespondentServiceDetailsWithoutOptionalChannels := by
  simp [ValidForm2ARespondentServiceDetails,
    form2ARespondentServiceDetailsWithoutOptionalChannels]

inductive Form3ProvisionalSentenceField
  | division
  | plaintiff
  | defendant
  | defendantSex
  | defendantOccupation
  | defendantResidenceOrBusiness
  | plaintiffName
  | plaintiffSex
  | plaintiffOccupation
  | plaintiffResidenceOrBusiness
  | principalAmount
  | interestRate
  | interestStartDate
  | causeOfAction
  | annexedCauseDocument
  | appearanceDate
  | appearanceTime
  | defenceAffidavitDeadline
  | defenceAffidavitService
  | signatureOrAuthorityAdmission
  | provisionalSentenceWarning
  | restitutionSecurity
  | sheriffReturn
  | dateOfIssue
  | registrarSignature
  | plaintiffAttorney
  | addressForService
  deriving DecidableEq, Repr

def form3ProvisionalSentenceFields : List Form3ProvisionalSentenceField :=
  [ .division, .plaintiff, .defendant, .defendantSex, .defendantOccupation,
    .defendantResidenceOrBusiness, .plaintiffName, .plaintiffSex,
    .plaintiffOccupation, .plaintiffResidenceOrBusiness, .principalAmount,
    .interestRate, .interestStartDate, .causeOfAction, .annexedCauseDocument,
    .appearanceDate, .appearanceTime, .defenceAffidavitDeadline,
    .defenceAffidavitService, .signatureOrAuthorityAdmission,
    .provisionalSentenceWarning, .restitutionSecurity, .sheriffReturn,
    .dateOfIssue, .registrarSignature, .plaintiffAttorney, .addressForService ]

theorem form3_provisional_sentence_has_twenty_seven_field_slots :
    form3ProvisionalSentenceFields.length = 27 := by decide

theorem form3_provisional_sentence_field_slots_are_unique :
    form3ProvisionalSentenceFields.Nodup := by decide


/-! ## GN R.3397/2023 remaining First and Second Schedule form field inventories

The following catalogues enumerate the principal variable fields and repeated
document/party slots appearing in the 2023 substituted forms. They are field
inventories, not declarations that every blank is invariably mandatory; the
source's procedural conditions and the form's text govern completion.
-/

inductive GNR3397RemainingFormField
  | f7Division | f7CaseNumber | f7Plaintiff | f7Defendant | f7ThirdParty
  | f7SummonsCopy | f7ThirdPartyGrounds | f7NoticePeriodDays | f7DefenceNotice
  | f7ServiceAddress | f7PleaDeadline | f7Date | f7DefendantAttorney
  | f7PlaintiffAttorney
  | f8Division | f8CaseNumber | f8Plaintiff | f8Defendant | f8AllegedPartner
  | f8ClaimAmount | f8PartnershipStart | f8PartnershipEnd | f8DefencePeriod
  | f8ServiceAddress | f8PlaintiffAddress | f8Plea | f8Date | f8Attorney
  | f11Division | f11CaseNumber | f11Plaintiff | f11Defendant | f11Deponent
  | f11FirstScheduleDocuments | f11SecondScheduleDocuments | f11ObjectionGrounds
  | f11LastPossessionDate | f11DocumentDisposition | f11OathDate | f11Signature
  | f12Division | f12CaseNumber | f12Plaintiff | f12Defendant | f12Recipient
  | f12DocumentCategoryA | f12DocumentCategoryB | f12DocumentCategoryC
  | f12DocumentCategoryD | f12ProductionDeadline | f12DeliveryAddress
  | f12Date | f12Attorney | f13Division | f13CaseNumber | f13Plaintiff
  | f13Defendant | f13RequestingParty | f13AffidavitDate | f13Documents
  | f13InspectionDeadline | f13Date | f13Attorney | f13Addressee
  | f14Division | f14CaseNumber | f14Plaintiff | f14Defendant | f14Recipient
  | f14PriorNoticeDate | f14InspectionLocation | f14InspectionHours
  | f14InspectionDays | f14ObjectionGrounds | f14Date | f14Attorney
  | f14Addressee
  | f15Division | f15CaseNumber | f15Plaintiff | f15Defendant
  | f15RequestingParty | f15PleadingType | f15Documents | f15Date
  | f15Attorney | f15Addressee
  | f16Division | f16CaseNumber | f16Plaintiff | f16Defendant | f16Sheriff
  | f16WitnessNames | f16WitnessSex | f16WitnessOccupation
  | f16WitnessResidenceOrBusiness | f16AppearanceDate | f16AppearanceTime
  | f16AppearancePlace | f16ClaimA | f16ClaimB | f16ClaimC
  | f16DocumentsA | f16DocumentsB | f16DocumentsC | f16PrivilegeClaim
  | f16Date | f16Registrar | f16Attorney
  | f18Division | f18CaseNumber | f18Plaintiff | f18Defendant | f18SheriffDistrict
  | f18DebtorAddress | f18JudgmentAmount | f18InterestRate | f18InterestStartDate
  | f18TaxedCosts | f18JudgmentDate | f18ExecutionDirection | f18Date
  | f18Registrar | f18Attorney
  | f19Division | f19CaseNumber | f19Plaintiff | f19Defendant | f19WritDate
  | f19Sheriff | f19AttachedArticles | f19JudgmentDebtor | f19Surety
  | f19SuretyOccupation | f19SaleDate | f19EstimatedValue | f19BondDate
  | f19DebtorSignature | f19SuretySignature | f19DeputySheriffSignature
  | f19AssignmentDistrict | f19Assignee | f19Witnesses
  | f20Division | f20CaseNumber | f20Plaintiff | f20Defendant | f20SheriffDistrict
  | f20JudgmentAmount | f20JudgmentDate | f20SheriffReturn | f20PropertyDescription
  | f20ExecutionAmount | f20PriorWritCosts | f20SheriffCharges | f20Date
  | f20Registrar | f20Attorney
  | f21ExecutionCreditor | f21JudgmentDebtor | f21PropertyDescription
  | f21AuctionDate | f21SheriffDistrict | f21AuctionTime | f21ReservePrice
  | f21MinimumBid | f21BidDispute | f21SheriffMistake | f21PurchaserIdentity
  | f21RepresentativePrincipal | f21DepositTenPercent | f21BalanceGuarantee
  | f21GuaranteeDeadline | f21DefaultCancellation | f21DefaultLoss
  | f21EvictionOnDefault | f21SheriffCommission | f21MunicipalCharges
  | f21BodyCorporateOrHOALevies | f21TransferCosts | f21Conveyancer
  | f21OccupationDate | f21OccupationalRental | f21RiskAndProfit
  | f21Insurance | f21TitleDeedAndDiagram | f21TransferAppointment
  | f21SaleCertification | f21PurchaserUndertaking | f21Date | f21SheriffSignature
  | fADivision | fACaseNumber | fAPlaintiff | fADefendant | fASheriffDistrict
  | fADefendantAddress | fAExecutionAmount | fAInterestRate
  | fAInterestStartDate | fAProvisionalSentenceDate | fATaxedCosts
  | fARestitutionSecurity | fADate | fARegistrar | fAAttorney
  | fBDivision | fBCaseNumber | fBPlaintiff | fBDefendant | fBSheriffDistrict
  | fBPropertyDescription | fBSentenceDate | fBPrincipalAmount
  | fBInterestRate | fBInterestStartDate | fBPaymentDate | fBTaxedCosts
  | fBWritCosts | fBRestitutionSecurity | fBDate | fBRegistrar | fBAttorney
  | fCPlaintiff | fCDefendant | fCSentenceDate | fCCourtDivision
  | fCProvisionalAmount | fCInterestAndCosts | fCSheriffLevy
  | fCRestitutionDemand | fCBondPrincipal | fCBondSurety | fCBondAmount
  | fCPaymentCondition | fCConfirmationOrDefault | fCDate | fCWitnesses
  | fEDivision | fECaseNumber | fEApplicant | fERespondent
  | fEOrderDate | fEPropertyDescription | fEOccupantAddress
  | fEEjectmentDirection | fEDate | fERegistrar | fEAttorney
  | fFDivision | fFCaseNumber | fFApplicant | fFRespondent
  | fFSheriffProvince | fFOriginalOrderDate | fFOriginalOrderTerms
  | fFContemptDecreeDate | fFContemptOmission | fFPrisonDistrict
  | fFCommitmentPeriod | fFPrisonOfficer | fFReceiptAndCustody
  | fFDate | fFRegistrar | fFAttorney
  | fHDivision | fHCaseNumber | fHPlaintiff | fHDefendant
  | fHSheriffDistrict | fHAttachmentOrderDate | fHPropertyDescription
  | fHPropertyLocation | fHRespondentAddress | fHCauseOfAction
  | fHDate | fHRegistrar | fHApplicantAttorney
  | fIRegistrarName | fIDivision | fINotaryOrAttorneyName
  | fIAnnexedDocumentA | fISignatureAuthentication | fIAdmissionStatus
  | fIProvince | fIActsAndDocuments | fIOfficeDate | fIYear
  | fIRegistrarSeal | fIRegistrarSignature
  | fJRegistrarName | fJDivision | fJForeignStateOrCourt
  | fJRequestingParties | fJOriginalServiceRequest | fJProcessServed
  | fJPersonServed | fJProofOfService | fJVerificationCertificate
  | fJDivisionPracticeCompliance | fJTaxingOfficerCosts | fJOfficeDate
  | fJRegistrarSeal | fJRegistrarSignature
  deriving DecidableEq, Repr

def form7Fields : List GNR3397RemainingFormField :=
  [ .f7Division, .f7CaseNumber, .f7Plaintiff, .f7Defendant, .f7ThirdParty,
    .f7SummonsCopy, .f7ThirdPartyGrounds, .f7NoticePeriodDays,
    .f7DefenceNotice, .f7ServiceAddress, .f7PleaDeadline, .f7Date,
    .f7DefendantAttorney, .f7PlaintiffAttorney ]

def form8Fields : List GNR3397RemainingFormField :=
  [ .f8Division, .f8CaseNumber, .f8Plaintiff, .f8Defendant, .f8AllegedPartner,
    .f8ClaimAmount, .f8PartnershipStart, .f8PartnershipEnd, .f8DefencePeriod,
    .f8ServiceAddress, .f8PlaintiffAddress, .f8Plea, .f8Date, .f8Attorney ]

def form11Fields : List GNR3397RemainingFormField :=
  [ .f11Division, .f11CaseNumber, .f11Plaintiff, .f11Defendant, .f11Deponent,
    .f11FirstScheduleDocuments, .f11SecondScheduleDocuments,
    .f11ObjectionGrounds, .f11LastPossessionDate, .f11DocumentDisposition,
    .f11OathDate, .f11Signature ]

def form12Fields : List GNR3397RemainingFormField :=
  [ .f12Division, .f12CaseNumber, .f12Plaintiff, .f12Defendant, .f12Recipient,
    .f12DocumentCategoryA, .f12DocumentCategoryB, .f12DocumentCategoryC,
    .f12DocumentCategoryD, .f12ProductionDeadline, .f12DeliveryAddress,
    .f12Date, .f12Attorney ]

def form13Fields : List GNR3397RemainingFormField :=
  [ .f13Division, .f13CaseNumber, .f13Plaintiff, .f13Defendant,
    .f13RequestingParty, .f13AffidavitDate, .f13Documents,
    .f13InspectionDeadline, .f13Date, .f13Attorney, .f13Addressee ]

def form14Fields : List GNR3397RemainingFormField :=
  [ .f14Division, .f14CaseNumber, .f14Plaintiff, .f14Defendant,
    .f14Recipient, .f14PriorNoticeDate, .f14InspectionLocation,
    .f14InspectionHours, .f14InspectionDays, .f14ObjectionGrounds,
    .f14Date, .f14Attorney, .f14Addressee ]

def form15Fields : List GNR3397RemainingFormField :=
  [ .f15Division, .f15CaseNumber, .f15Plaintiff, .f15Defendant,
    .f15RequestingParty, .f15PleadingType, .f15Documents, .f15Date,
    .f15Attorney, .f15Addressee ]

def form16Fields : List GNR3397RemainingFormField :=
  [ .f16Division, .f16CaseNumber, .f16Plaintiff, .f16Defendant, .f16Sheriff,
    .f16WitnessNames, .f16WitnessSex, .f16WitnessOccupation,
    .f16WitnessResidenceOrBusiness, .f16AppearanceDate, .f16AppearanceTime,
    .f16AppearancePlace, .f16ClaimA, .f16ClaimB, .f16ClaimC,
    .f16DocumentsA, .f16DocumentsB, .f16DocumentsC, .f16PrivilegeClaim,
    .f16Date, .f16Registrar, .f16Attorney ]

def form18Fields : List GNR3397RemainingFormField :=
  [ .f18Division, .f18CaseNumber, .f18Plaintiff, .f18Defendant,
    .f18SheriffDistrict, .f18DebtorAddress, .f18JudgmentAmount,
    .f18InterestRate, .f18InterestStartDate, .f18TaxedCosts,
    .f18JudgmentDate, .f18ExecutionDirection, .f18Date, .f18Registrar,
    .f18Attorney ]

def form19Fields : List GNR3397RemainingFormField :=
  [ .f19Division, .f19CaseNumber, .f19Plaintiff, .f19Defendant, .f19WritDate,
    .f19Sheriff, .f19AttachedArticles, .f19JudgmentDebtor, .f19Surety,
    .f19SuretyOccupation, .f19SaleDate, .f19EstimatedValue, .f19BondDate,
    .f19DebtorSignature, .f19SuretySignature, .f19DeputySheriffSignature,
    .f19AssignmentDistrict, .f19Assignee, .f19Witnesses ]

def form20Fields : List GNR3397RemainingFormField :=
  [ .f20Division, .f20CaseNumber, .f20Plaintiff, .f20Defendant,
    .f20SheriffDistrict, .f20JudgmentAmount, .f20JudgmentDate,
    .f20SheriffReturn, .f20PropertyDescription, .f20ExecutionAmount,
    .f20PriorWritCosts, .f20SheriffCharges, .f20Date, .f20Registrar,
    .f20Attorney ]

def form21Fields : List GNR3397RemainingFormField :=
  [ .f21ExecutionCreditor, .f21JudgmentDebtor, .f21PropertyDescription,
    .f21AuctionDate, .f21SheriffDistrict, .f21AuctionTime, .f21ReservePrice,
    .f21MinimumBid, .f21BidDispute, .f21SheriffMistake, .f21PurchaserIdentity,
    .f21RepresentativePrincipal, .f21DepositTenPercent, .f21BalanceGuarantee,
    .f21GuaranteeDeadline, .f21DefaultCancellation, .f21DefaultLoss,
    .f21EvictionOnDefault, .f21SheriffCommission, .f21MunicipalCharges,
    .f21BodyCorporateOrHOALevies, .f21TransferCosts, .f21Conveyancer,
    .f21OccupationDate, .f21OccupationalRental, .f21RiskAndProfit,
    .f21Insurance, .f21TitleDeedAndDiagram, .f21TransferAppointment,
    .f21SaleCertification, .f21PurchaserUndertaking, .f21Date,
    .f21SheriffSignature ]

def formAFields : List GNR3397RemainingFormField :=
  [ .fADivision, .fACaseNumber, .fAPlaintiff, .fADefendant,
    .fASheriffDistrict, .fADefendantAddress, .fAExecutionAmount,
    .fAInterestRate, .fAInterestStartDate, .fAProvisionalSentenceDate,
    .fATaxedCosts, .fARestitutionSecurity, .fADate, .fARegistrar,
    .fAAttorney ]

def formBFields : List GNR3397RemainingFormField :=
  [ .fBDivision, .fBCaseNumber, .fBPlaintiff, .fBDefendant,
    .fBSheriffDistrict, .fBPropertyDescription, .fBSentenceDate,
    .fBPrincipalAmount, .fBInterestRate, .fBInterestStartDate,
    .fBPaymentDate, .fBTaxedCosts, .fBWritCosts, .fBRestitutionSecurity,
    .fBDate, .fBRegistrar, .fBAttorney ]

def formCFields : List GNR3397RemainingFormField :=
  [ .fCPlaintiff, .fCDefendant, .fCSentenceDate, .fCCourtDivision,
    .fCProvisionalAmount, .fCInterestAndCosts, .fCSheriffLevy,
    .fCRestitutionDemand, .fCBondPrincipal, .fCBondSurety,
    .fCBondAmount, .fCPaymentCondition, .fCConfirmationOrDefault,
    .fCDate, .fCWitnesses ]

def formEFields : List GNR3397RemainingFormField :=
  [ .fEDivision, .fECaseNumber, .fEApplicant, .fERespondent,
    .fEOrderDate, .fEPropertyDescription, .fEOccupantAddress,
    .fEEjectmentDirection, .fEDate, .fERegistrar, .fEAttorney ]

def formFFields : List GNR3397RemainingFormField :=
  [ .fFDivision, .fFCaseNumber, .fFApplicant, .fFRespondent,
    .fFSheriffProvince, .fFOriginalOrderDate, .fFOriginalOrderTerms,
    .fFContemptDecreeDate, .fFContemptOmission, .fFPrisonDistrict,
    .fFCommitmentPeriod, .fFPrisonOfficer, .fFReceiptAndCustody,
    .fFDate, .fFRegistrar, .fFAttorney ]

def formHFields : List GNR3397RemainingFormField :=
  [ .fHDivision, .fHCaseNumber, .fHPlaintiff, .fHDefendant,
    .fHSheriffDistrict, .fHAttachmentOrderDate, .fHPropertyDescription,
    .fHPropertyLocation, .fHRespondentAddress, .fHCauseOfAction,
    .fHDate, .fHRegistrar, .fHApplicantAttorney ]

def formIFields : List GNR3397RemainingFormField :=
  [ .fIRegistrarName, .fIDivision, .fINotaryOrAttorneyName,
    .fIAnnexedDocumentA, .fISignatureAuthentication, .fIAdmissionStatus,
    .fIProvince, .fIActsAndDocuments, .fIOfficeDate, .fIYear,
    .fIRegistrarSeal, .fIRegistrarSignature ]

def formJFields : List GNR3397RemainingFormField :=
  [ .fJRegistrarName, .fJDivision, .fJForeignStateOrCourt,
    .fJRequestingParties, .fJOriginalServiceRequest, .fJProcessServed,
    .fJPersonServed, .fJProofOfService, .fJVerificationCertificate,
    .fJDivisionPracticeCompliance, .fJTaxingOfficerCosts, .fJOfficeDate,
    .fJRegistrarSeal, .fJRegistrarSignature ]

theorem gnr3397_form7_fields_are_complete_and_unique :
    form7Fields.length = 14 ∧ form7Fields.Nodup := by decide
theorem gnr3397_form8_fields_are_complete_and_unique :
    form8Fields.length = 14 ∧ form8Fields.Nodup := by decide
theorem gnr3397_form11_fields_are_complete_and_unique :
    form11Fields.length = 12 ∧ form11Fields.Nodup := by decide
theorem gnr3397_form12_fields_are_complete_and_unique :
    form12Fields.length = 13 ∧ form12Fields.Nodup := by decide
theorem gnr3397_form13_fields_are_complete_and_unique :
    form13Fields.length = 11 ∧ form13Fields.Nodup := by decide
theorem gnr3397_form14_fields_are_complete_and_unique :
    form14Fields.length = 13 ∧ form14Fields.Nodup := by decide
theorem gnr3397_form15_fields_are_complete_and_unique :
    form15Fields.length = 10 ∧ form15Fields.Nodup := by decide
theorem gnr3397_form16_fields_are_complete_and_unique :
    form16Fields.length = 22 ∧ form16Fields.Nodup := by decide
theorem gnr3397_form18_fields_are_complete_and_unique :
    form18Fields.length = 15 ∧ form18Fields.Nodup := by decide
theorem gnr3397_form19_fields_are_complete_and_unique :
    form19Fields.length = 19 ∧ form19Fields.Nodup := by decide
theorem gnr3397_form20_fields_are_complete_and_unique :
    form20Fields.length = 15 ∧ form20Fields.Nodup := by decide
theorem gnr3397_form21_fields_are_complete_and_unique :
    form21Fields.length = 33 ∧ form21Fields.Nodup := by decide
theorem gnr3397_formA_fields_are_complete_and_unique :
    formAFields.length = 15 ∧ formAFields.Nodup := by decide
theorem gnr3397_formB_fields_are_complete_and_unique :
    formBFields.length = 17 ∧ formBFields.Nodup := by decide
theorem gnr3397_formC_fields_are_complete_and_unique :
    formCFields.length = 15 ∧ formCFields.Nodup := by decide
theorem gnr3397_formE_fields_are_complete_and_unique :
    formEFields.length = 11 ∧ formEFields.Nodup := by decide
theorem gnr3397_formF_fields_are_complete_and_unique :
    formFFields.length = 16 ∧ formFFields.Nodup := by decide
theorem gnr3397_formH_fields_are_complete_and_unique :
    formHFields.length = 13 ∧ formHFields.Nodup := by decide
theorem gnr3397_formI_fields_are_complete_and_unique :
    formIFields.length = 12 ∧ formIFields.Nodup := by decide
theorem gnr3397_formJ_fields_are_complete_and_unique :
    formJFields.length = 14 ∧ formJFields.Nodup := by decide

/-! Conditional requirements directly printed in the 2023 forms. -/

def form8NoticePeriodDays : Nat := 10
theorem form8_notice_period_is_ten_days : form8NoticePeriodDays = 10 := rfl

def form12ProductionPeriodDays : Nat := 15
theorem form12_rule35_5_production_period_is_fifteen_days :
    form12ProductionPeriodDays = 15 := rfl

def form13NoticeToProducePeriodDays : Nat := 5
theorem form13_notice_to_produce_period_is_five_days :
    form13NoticeToProducePeriodDays = 5 := rfl

def form21PurchaserDepositPercent : Nat := 10
theorem form21_deposit_is_ten_percent :
    form21PurchaserDepositPercent = 10 := rfl


/-! ## Remaining active Schedule forms outside the GN R.3397/2023 set

These field inventories complete the field-slot catalogue for Forms 2, 2(A),
2B, 2C (notice and affidavit), 9, 10, 16A, 17, 20A, 21A, 26 and Second
Schedule Form D. Forms 16B, 25 and 27 are catalogued above.
-/

inductive AdditionalScheduleFormField
  | f2Division | f2Applicant | f2HearingDate | f2HearingTime | f2OrderA
  | f2OrderB | f2OrderC | f2AffidavitDeponent | f2Date | f2Attorney
  | f2ADivision | f2AApplicant | f2ARespondent | f2AOrderPrayer
  | f2ASupportingAffidavit | f2AServiceAddress | f2AIntentionDeadline
  | f2AAnswerAffidavitDeadline | f2AOppositionAddress
  | f2AUnopposedHearingDate | f2AUnopposedHearingTime | f2ADate
  | f2AAttorney | f2ARespondentAddress | f2ARegistrar
  | f2BDivision | f2BCaseNumber | f2BApplicant | f2BRespondent
  | f2BJudgmentDate | f2BCosts | f2BWrittenConsentAnnexure
  | f2BDate | f2BAttorney | f2BApplicantAddress | f2BRegistrar
  | f2BRespondentAddress | f2BProofOfService
  | f2CDivision | f2CCaseNumber | f2CApplicant | f2CRespondent
  | f2CHearingDate | f2CHearingTime | f2CRescissionOrder
  | f2CCostsPrayer | f2CSupportingAffidavit | f2CDate
  | f2CAttorney | f2CApplicantAddress | f2CRegistrar
  | f2CRespondentAddress | f2CProofOfService
  | f2CAffidavitDeponent | f2CAffidavitIdentityNumber
  | f2CAffidavitResidence | f2CApplicantCapacity
  | f2CJudgmentDebtorIdentity | f2CReasonAffectedByJudgment
  | f2CRespondentJudgmentCreditor | f2CPersonalKnowledge
  | f2CStatutoryBasis | f2CDefaultJudgmentDate
  | f2CJudgmentAmountInterestCosts | f2COrderAnnexureA
  | f2CPaymentProofAnnexureB | f2CConsentNotObtainedReasons
  | f2CCostsAlternative | f2CCostsReasons
  | f2COathOrAffirmationPlace | f2COathOrAffirmationDate
  | f2CCommissionerName | f2CCommissionerCapacity | f2CCommissionerAddress
  | f9Division | f9CaseNumber | f9Plaintiff | f9Defendant
  | f9DefendantAddress | f9DefendantSexOccupation | f9PlaintiffAddress
  | f9PlaintiffSexOccupation | f9CauseOfAction | f9NoticeToDefendDays
  | f9RegistrarAddress | f9Rule19ServiceAddress | f9Date
  | f9Registrar | f9PlaintiffAttorney
  | f10Division | f10CaseNumber | f10Plaintiff | f10Defendant
  | f10DefendantAddress | f10DefendantSexOccupation | f10PlaintiffAddress
  | f10PlaintiffSexOccupation | f10ReliefClaimed | f10ParticularsOfClaim
  | f10NoticeToDefendDays | f10RegistrarAddress | f10Rule19ServiceAddress
  | f10PleaOrExceptionDeadline | f10Counterclaim | f10DefaultJudgmentWarning
  | f10Date | f10Registrar | f10PlaintiffAttorney
  | f16ADivision | f16ACaseNumber | f16APlaintiff | f16ADefendant
  | f16AWitnessNames | f16AWitnessSexOccupation | f16AWitnessAddress
  | f16ADocumentsToProduce | f16AThingToProduce | f16AProductionDeadline
  | f16APrivilegeClaim | f16APrivilegeNoticeDeadline
  | f16AReturnAfterInspection | f16ADate | f16ARegistrar | f16AAttorney
  | f17Division | f17CaseNumber | f17Applicant | f17Respondent
  | f17ReplyDeadline | f17Rule6ServiceAddress | f17AdmitOrDeny
  | f17DefenceSummary | f17Date | f17Attorney | f17ServiceAddress
  | f20ADivision | f20ACaseNumber | f20AExecutionCreditor
  | f20AJudgmentDebtor | f20ASheriff | f20AAttachedInventory
  | f20AExecutionAmount | f20ACosts | f20ARule46AmendedConditionsDeadline
  | f20ADate | f20ASheriffSignature
  | f21ADivision | f21ACaseNumber | f21ASheriffApplicant
  | f21APurchaser | f21AExecutionCreditor | f21AJudgmentDebtor
  | f21APropertyDescription | f21ASaleDate | f21ACancellationRelief
  | f21ASheriffReport | f21ADate | f21ASheriffAddress
  | f26Division | f26CaseNumber | f26PlaintiffApplicant
  | f26DefendantRespondent | f26PartySubmittingBill
  | f26TaxingMasterPlace | f26InspectionAddress | f26InspectionHours
  | f26InspectionPeriod | f26OppositionPeriod | f26ItemsObjectedTo
  | f26ObjectionReasons | f26Date | f26Attorney | f26ServiceAddress
  | fDExecutionSaleReference | fDExecutionCreditor | fDJudgmentDebtor
  | fDCaseNumber | fDRegistrarOfDeeds | fDProvince
  | fDRegisteredOwner | fDFarmDescription | fDDistrict
  | fDExtentMorgen | fDExtentSquareRoods | fDTransferDeedNumber
  | fDRegistrationDate | fDBonds | fDServitudes | fDGroupAreasStatus
  | fDSearchFee | fDDate | fDRegistrarSignature
  deriving DecidableEq, Repr

def form2Fields : List AdditionalScheduleFormField :=
  [ .f2Division, .f2Applicant, .f2HearingDate, .f2HearingTime,
    .f2OrderA, .f2OrderB, .f2OrderC, .f2AffidavitDeponent,
    .f2Date, .f2Attorney ]

def form2AFields : List AdditionalScheduleFormField :=
  [ .f2ADivision, .f2AApplicant, .f2ARespondent, .f2AOrderPrayer,
    .f2ASupportingAffidavit, .f2AServiceAddress, .f2AIntentionDeadline,
    .f2AAnswerAffidavitDeadline, .f2AOppositionAddress,
    .f2AUnopposedHearingDate, .f2AUnopposedHearingTime, .f2ADate,
    .f2AAttorney, .f2ARespondentAddress, .f2ARegistrar ]

def form2BFields : List AdditionalScheduleFormField :=
  [ .f2BDivision, .f2BCaseNumber, .f2BApplicant, .f2BRespondent,
    .f2BJudgmentDate, .f2BCosts, .f2BWrittenConsentAnnexure, .f2BDate,
    .f2BAttorney, .f2BApplicantAddress, .f2BRegistrar,
    .f2BRespondentAddress, .f2BProofOfService ]

def form2CNoticeFields : List AdditionalScheduleFormField :=
  [ .f2CDivision, .f2CCaseNumber, .f2CApplicant, .f2CRespondent,
    .f2CHearingDate, .f2CHearingTime, .f2CRescissionOrder, .f2CCostsPrayer,
    .f2CSupportingAffidavit, .f2CDate, .f2CAttorney, .f2CApplicantAddress,
    .f2CRegistrar, .f2CRespondentAddress, .f2CProofOfService ]

def form2CAffidavitFields : List AdditionalScheduleFormField :=
  [ .f2CAffidavitDeponent, .f2CAffidavitIdentityNumber, .f2CAffidavitResidence,
    .f2CApplicantCapacity, .f2CJudgmentDebtorIdentity,
    .f2CReasonAffectedByJudgment, .f2CRespondentJudgmentCreditor,
    .f2CPersonalKnowledge, .f2CStatutoryBasis, .f2CDefaultJudgmentDate,
    .f2CJudgmentAmountInterestCosts, .f2COrderAnnexureA,
    .f2CPaymentProofAnnexureB, .f2CConsentNotObtainedReasons,
    .f2CCostsAlternative, .f2CCostsReasons, .f2COathOrAffirmationPlace,
    .f2COathOrAffirmationDate, .f2CCommissionerName,
    .f2CCommissionerCapacity, .f2CCommissionerAddress ]

def form9Fields : List AdditionalScheduleFormField :=
  [ .f9Division, .f9CaseNumber, .f9Plaintiff, .f9Defendant,
    .f9DefendantAddress, .f9DefendantSexOccupation, .f9PlaintiffAddress,
    .f9PlaintiffSexOccupation, .f9CauseOfAction, .f9NoticeToDefendDays,
    .f9RegistrarAddress, .f9Rule19ServiceAddress, .f9Date, .f9Registrar,
    .f9PlaintiffAttorney ]

def form10Fields : List AdditionalScheduleFormField :=
  [ .f10Division, .f10CaseNumber, .f10Plaintiff, .f10Defendant,
    .f10DefendantAddress, .f10DefendantSexOccupation, .f10PlaintiffAddress,
    .f10PlaintiffSexOccupation, .f10ReliefClaimed, .f10ParticularsOfClaim,
    .f10NoticeToDefendDays, .f10RegistrarAddress, .f10Rule19ServiceAddress,
    .f10PleaOrExceptionDeadline, .f10Counterclaim, .f10DefaultJudgmentWarning,
    .f10Date, .f10Registrar, .f10PlaintiffAttorney ]

def form16AFields : List AdditionalScheduleFormField :=
  [ .f16ADivision, .f16ACaseNumber, .f16APlaintiff, .f16ADefendant,
    .f16AWitnessNames, .f16AWitnessSexOccupation, .f16AWitnessAddress,
    .f16ADocumentsToProduce, .f16AThingToProduce, .f16AProductionDeadline,
    .f16APrivilegeClaim, .f16APrivilegeNoticeDeadline,
    .f16AReturnAfterInspection, .f16ADate, .f16ARegistrar, .f16AAttorney ]

def form17Fields : List AdditionalScheduleFormField :=
  [ .f17Division, .f17CaseNumber, .f17Applicant, .f17Respondent,
    .f17ReplyDeadline, .f17Rule6ServiceAddress, .f17AdmitOrDeny,
    .f17DefenceSummary, .f17Date, .f17Attorney, .f17ServiceAddress ]

def form20AFields : List AdditionalScheduleFormField :=
  [ .f20ADivision, .f20ACaseNumber, .f20AExecutionCreditor,
    .f20AJudgmentDebtor, .f20ASheriff, .f20AAttachedInventory,
    .f20AExecutionAmount, .f20ACosts, .f20ARule46AmendedConditionsDeadline,
    .f20ADate, .f20ASheriffSignature ]

def form21AFields : List AdditionalScheduleFormField :=
  [ .f21ADivision, .f21ACaseNumber, .f21ASheriffApplicant, .f21APurchaser,
    .f21AExecutionCreditor, .f21AJudgmentDebtor, .f21APropertyDescription,
    .f21ASaleDate, .f21ACancellationRelief, .f21ASheriffReport,
    .f21ADate, .f21ASheriffAddress ]

def form26Fields : List AdditionalScheduleFormField :=
  [ .f26Division, .f26CaseNumber, .f26PlaintiffApplicant,
    .f26DefendantRespondent, .f26PartySubmittingBill, .f26TaxingMasterPlace,
    .f26InspectionAddress, .f26InspectionHours, .f26InspectionPeriod,
    .f26OppositionPeriod, .f26ItemsObjectedTo, .f26ObjectionReasons,
    .f26Date, .f26Attorney, .f26ServiceAddress ]

def formDFields : List AdditionalScheduleFormField :=
  [ .fDExecutionSaleReference, .fDExecutionCreditor, .fDJudgmentDebtor,
    .fDCaseNumber, .fDRegistrarOfDeeds, .fDProvince, .fDRegisteredOwner,
    .fDFarmDescription, .fDDistrict, .fDExtentMorgen, .fDExtentSquareRoods,
    .fDTransferDeedNumber, .fDRegistrationDate, .fDBonds, .fDServitudes,
    .fDGroupAreasStatus, .fDSearchFee, .fDDate, .fDRegistrarSignature ]

theorem additional_form2_fields_are_complete_and_unique :
    form2Fields.length = 10 ∧ form2Fields.Nodup := by decide
theorem additional_form2a_fields_are_complete_and_unique :
    form2AFields.length = 15 ∧ form2AFields.Nodup := by decide
theorem additional_form2b_fields_are_complete_and_unique :
    form2BFields.length = 13 ∧ form2BFields.Nodup := by decide
theorem additional_form2c_notice_fields_are_complete_and_unique :
    form2CNoticeFields.length = 15 ∧ form2CNoticeFields.Nodup := by decide
theorem additional_form2c_affidavit_fields_are_complete_and_unique :
    form2CAffidavitFields.length = 21 ∧ form2CAffidavitFields.Nodup := by decide
theorem additional_form9_fields_are_complete_and_unique :
    form9Fields.length = 15 ∧ form9Fields.Nodup := by decide
theorem additional_form10_fields_are_complete_and_unique :
    form10Fields.length = 19 ∧ form10Fields.Nodup := by decide
theorem additional_form16a_fields_are_complete_and_unique :
    form16AFields.length = 16 ∧ form16AFields.Nodup := by decide
theorem additional_form17_fields_are_complete_and_unique :
    form17Fields.length = 11 ∧ form17Fields.Nodup := by decide
theorem additional_form20a_fields_are_complete_and_unique :
    form20AFields.length = 11 ∧ form20AFields.Nodup := by decide
theorem additional_form21a_fields_are_complete_and_unique :
    form21AFields.length = 12 ∧ form21AFields.Nodup := by decide
theorem additional_form26_fields_are_complete_and_unique :
    form26Fields.length = 15 ∧ form26Fields.Nodup := by decide
theorem additional_formD_fields_are_complete_and_unique :
    formDFields.length = 19 ∧ formDFields.Nodup := by decide

def form2AResponseAffidavitDeadlineDays : Nat := 15
theorem form2a_respondent_answer_affidavit_deadline_is_fifteen_days :
    form2AResponseAffidavitDeadlineDays = 15 := rfl

def form16AProductionDeadlineDays : Nat := 10
theorem form16a_document_production_deadline_is_ten_days :
    form16AProductionDeadlineDays = 10 := rfl

def form16APrivilegeNoticeDeadlineDays : Nat := 5
theorem form16a_privilege_notice_deadline_is_five_days :
    form16APrivilegeNoticeDeadlineDays = 5 := rfl

def form17ReplyDeadlineDays : Nat := 10
theorem form17_rule43_reply_deadline_is_ten_days :
    form17ReplyDeadlineDays = 10 := rfl

def form20AAmendedConditionsMinimumDays : Nat := 25
theorem form20a_amended_sale_conditions_require_twenty_five_days :
    form20AAmendedConditionsMinimumDays = 25 := rfl

def form26InspectionPeriodDays : Nat := 10
theorem form26_bill_inspection_period_is_ten_days :
    form26InspectionPeriodDays = 10 := rfl

def form26OppositionPeriodAfterInspectionDays : Nat := 10
theorem form26_opposition_period_after_inspection_is_ten_days :
    form26OppositionPeriodAfterInspectionDays = 10 := rfl


/-! ## Rescission application document-completion checks — GN R.61/2019

These predicates check only the fields and documentary statements printed in
First Schedule Forms 2B and 2C. They do not decide statutory eligibility,
interpret section 23A, or replace the governing Rule/court's decision. -/

structure Form2BCompletion2026 where
  respondentWrittenConsentAttached : Bool
  proofOfServiceOnRespondentOrAttorney : Bool
  costsClaimed : Bool
  applicationOpposed : Bool
  deriving DecidableEq, Repr

def ValidForm2BCompletion2026 (a : Form2BCompletion2026) : Bool :=
  a.respondentWrittenConsentAttached &&
  a.proofOfServiceOnRespondentOrAttorney &&
  (!a.costsClaimed || a.applicationOpposed)

def form2BCompleteFixture : Form2BCompletion2026 :=
  { respondentWrittenConsentAttached := true
    proofOfServiceOnRespondentOrAttorney := true
    costsClaimed := true
    applicationOpposed := true }

theorem form2b_completion_accepts_consent_service_and_opposed_costs :
    ValidForm2BCompletion2026 form2BCompleteFixture = true := by decide

theorem form2b_completion_rejects_missing_written_consent :
    ValidForm2BCompletion2026
      { form2BCompleteFixture with respondentWrittenConsentAttached := false } = false := by decide

theorem form2b_completion_rejects_missing_service_proof :
    ValidForm2BCompletion2026
      { form2BCompleteFixture with proofOfServiceOnRespondentOrAttorney := false } = false := by decide

theorem form2b_completion_rejects_costs_when_not_opposed :
    ValidForm2BCompletion2026
      { form2BCompleteFixture with applicationOpposed := false } = false := by decide

inductive Form2CApplicantCapacity
  | judgmentDebtor
  | affectedPerson
  deriving DecidableEq, Repr

structure Form2CCompletion2026 where
  applicantCapacity : Form2CApplicantCapacity
  affectedPersonReasonsProvided : Bool
  respondentIsJudgmentCreditor : Bool
  personalKnowledgeAndTruthConfirmed : Bool
  section23A2ReferenceIncluded : Bool
  defaultJudgmentDetailsCompleted : Bool
  annexureAOrderOrCreditReportAttached : Bool
  judgmentDebtInterestAndCostsPaid : Bool
  annexureBProofOfPaymentAttached : Bool
  respondentConsentNotObtained : Bool
  reasonsForNoConsentProvided : Bool
  noCostsRequested : Bool
  costsClaimed : Bool
  costsReasonsProvided : Bool
  affidavitSwornOrAffirmed : Bool
  commissionerDetailsCompleted : Bool
  proofOfServiceOnRespondentOrAttorney : Bool
  deriving DecidableEq, Repr

def ValidForm2CCompletion2026 (a : Form2CCompletion2026) : Bool :=
  (a.applicantCapacity == .judgmentDebtor ||
    (a.applicantCapacity == .affectedPerson && a.affectedPersonReasonsProvided)) &&
  a.respondentIsJudgmentCreditor &&
  a.personalKnowledgeAndTruthConfirmed &&
  a.section23A2ReferenceIncluded &&
  a.defaultJudgmentDetailsCompleted &&
  a.annexureAOrderOrCreditReportAttached &&
  a.judgmentDebtInterestAndCostsPaid &&
  a.annexureBProofOfPaymentAttached &&
  a.respondentConsentNotObtained &&
  a.reasonsForNoConsentProvided &&
  (a.noCostsRequested != a.costsClaimed) &&
  (!a.costsClaimed || a.costsReasonsProvided) &&
  a.affidavitSwornOrAffirmed &&
  a.commissionerDetailsCompleted &&
  a.proofOfServiceOnRespondentOrAttorney

def form2CCompleteFixture : Form2CCompletion2026 :=
  { applicantCapacity := .judgmentDebtor
    affectedPersonReasonsProvided := false
    respondentIsJudgmentCreditor := true
    personalKnowledgeAndTruthConfirmed := true
    section23A2ReferenceIncluded := true
    defaultJudgmentDetailsCompleted := true
    annexureAOrderOrCreditReportAttached := true
    judgmentDebtInterestAndCostsPaid := true
    annexureBProofOfPaymentAttached := true
    respondentConsentNotObtained := true
    reasonsForNoConsentProvided := true
    noCostsRequested := true
    costsClaimed := false
    costsReasonsProvided := false
    affidavitSwornOrAffirmed := true
    commissionerDetailsCompleted := true
    proofOfServiceOnRespondentOrAttorney := true }

theorem form2c_completion_accepts_judgment_debtor_route :
    ValidForm2CCompletion2026 form2CCompleteFixture = true := by decide

theorem form2c_completion_accepts_affected_person_with_reasons :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with
        applicantCapacity := .affectedPerson
        affectedPersonReasonsProvided := true } = true := by decide

theorem form2c_completion_rejects_affected_person_without_reasons :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with applicantCapacity := .affectedPerson } = false := by decide

theorem form2c_completion_rejects_missing_payment_proof :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with annexureBProofOfPaymentAttached := false } = false := by decide

theorem form2c_completion_rejects_missing_no_consent_reasons :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with reasonsForNoConsentProvided := false } = false := by decide

theorem form2c_completion_rejects_both_costs_alternatives :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with costsClaimed := true } = false := by decide

theorem form2c_completion_accepts_costs_with_reasons :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with
        noCostsRequested := false
        costsClaimed := true
        costsReasonsProvided := true } = true := by decide

theorem form2c_completion_rejects_uncommissioned_affidavit :
    ValidForm2CCompletion2026
      { form2CCompleteFixture with commissionerDetailsCompleted := false } = false := by decide


/-! ## Summons document-completion checks — GN R.1603/2021

These checks enforce only the content and procedural warnings printed in
First Schedule Forms 9 and 10. The variable notice-to-defend period is kept as
an input; the model does not substitute an assumed value for the blank. -/

structure Form9SummonsCompletion2026 where
  partyIdentityAndAddressDetailsCompleted : Bool
  causeOfActionConciseAndCompleted : Bool
  noticeToDefendDays : Nat
  registrarOfficeAddressCompleted : Bool
  defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante : Bool
  defaultJudgmentWarningIncluded : Bool
  sheriffServiceAndReturnInstructionIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm9SummonsCompletion2026 (a : Form9SummonsCompletion2026) : Bool :=
  a.partyIdentityAndAddressDetailsCompleted &&
  a.causeOfActionConciseAndCompleted &&
  decide (0 < a.noticeToDefendDays) &&
  a.registrarOfficeAddressCompleted &&
  a.defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante &&
  a.defaultJudgmentWarningIncluded &&
  a.sheriffServiceAndReturnInstructionIncluded

def form9SummonsCompleteFixture : Form9SummonsCompletion2026 :=
  { partyIdentityAndAddressDetailsCompleted := true
    causeOfActionConciseAndCompleted := true
    noticeToDefendDays := 10
    registrarOfficeAddressCompleted := true
    defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante := true
    defaultJudgmentWarningIncluded := true
    sheriffServiceAndReturnInstructionIncluded := true }

theorem form9_summons_completion_accepts_populated_notice :
    ValidForm9SummonsCompletion2026 form9SummonsCompleteFixture = true := by decide

theorem form9_summons_completion_rejects_blank_notice_period :
    ValidForm9SummonsCompletion2026
      { form9SummonsCompleteFixture with noticeToDefendDays := 0 } = false := by decide

theorem form9_summons_completion_rejects_post_office_box_service_address :
    ValidForm9SummonsCompletion2026
      { form9SummonsCompleteFixture with
        defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante := false } = false := by decide

theorem form9_summons_completion_rejects_missing_cause_of_action :
    ValidForm9SummonsCompletion2026
      { form9SummonsCompleteFixture with causeOfActionConciseAndCompleted := false } = false := by decide

structure Form10CombinedSummonsCompletion2026 where
  partyIdentityAndAddressDetailsCompleted : Bool
  reliefAndGroundsCompletedInParticulars : Bool
  particularsOfClaimAnnexed : Bool
  noticeToDefendDays : Nat
  pleaExceptionStrikeOutOrCounterclaimPeriodDays : Nat
  registrarOfficeAddressCompleted : Bool
  defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante : Bool
  defaultJudgmentWarningsForBothDefaultRoutesIncluded : Bool
  sheriffServiceAndReturnInstructionIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm10CombinedSummonsCompletion2026
    (a : Form10CombinedSummonsCompletion2026) : Bool :=
  a.partyIdentityAndAddressDetailsCompleted &&
  a.reliefAndGroundsCompletedInParticulars &&
  a.particularsOfClaimAnnexed &&
  decide (0 < a.noticeToDefendDays) &&
  decide (a.pleaExceptionStrikeOutOrCounterclaimPeriodDays = 20) &&
  a.registrarOfficeAddressCompleted &&
  a.defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante &&
  a.defaultJudgmentWarningsForBothDefaultRoutesIncluded &&
  a.sheriffServiceAndReturnInstructionIncluded

def form10CombinedSummonsCompleteFixture : Form10CombinedSummonsCompletion2026 :=
  { partyIdentityAndAddressDetailsCompleted := true
    reliefAndGroundsCompletedInParticulars := true
    particularsOfClaimAnnexed := true
    noticeToDefendDays := 10
    pleaExceptionStrikeOutOrCounterclaimPeriodDays := 20
    registrarOfficeAddressCompleted := true
    defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante := true
    defaultJudgmentWarningsForBothDefaultRoutesIncluded := true
    sheriffServiceAndReturnInstructionIncluded := true }

theorem form10_combined_summons_completion_accepts_source_periods :
    ValidForm10CombinedSummonsCompletion2026 form10CombinedSummonsCompleteFixture = true := by decide

theorem form10_combined_summons_completion_rejects_blank_notice_period :
    ValidForm10CombinedSummonsCompletion2026
      { form10CombinedSummonsCompleteFixture with noticeToDefendDays := 0 } = false := by decide

theorem form10_combined_summons_completion_rejects_non_twenty_day_pleading_period :
    ValidForm10CombinedSummonsCompletion2026
      { form10CombinedSummonsCompleteFixture with
        pleaExceptionStrikeOutOrCounterclaimPeriodDays := 19 } = false := by decide

theorem form10_combined_summons_completion_rejects_missing_particulars :
    ValidForm10CombinedSummonsCompletion2026
      { form10CombinedSummonsCompleteFixture with particularsOfClaimAnnexed := false } = false := by decide

theorem form10_combined_summons_completion_rejects_invalid_service_address :
    ValidForm10CombinedSummonsCompletion2026
      { form10CombinedSummonsCompleteFixture with
        defendantServiceAddressIsNeitherPostOfficeBoxNorPosteRestante := false } = false := by decide


/-! ## Current notice-of-motion document checks — GN R.3/2016

These are First Schedule Form 2 and Form 2(A), not Form 2A (the Rule 46A
execution application). The checks follow the operative Gazette transcriptions. -/

structure Form2RegistrarNoticeCompletion2026 where
  divisionAndApplicantIdentified : Bool
  hearingDateCompleted : Bool
  atLeastOneOrderTermCompleted : Bool
  supportingAffidavitAttached : Bool
  dateAndApplicantAttorneyCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm2RegistrarNoticeCompletion2026
    (a : Form2RegistrarNoticeCompletion2026) : Bool :=
  a.divisionAndApplicantIdentified &&
  a.hearingDateCompleted &&
  a.atLeastOneOrderTermCompleted &&
  a.supportingAffidavitAttached &&
  a.dateAndApplicantAttorneyCompleted

def form2RegistrarNoticeCompleteFixture : Form2RegistrarNoticeCompletion2026 :=
  { divisionAndApplicantIdentified := true
    hearingDateCompleted := true
    atLeastOneOrderTermCompleted := true
    supportingAffidavitAttached := true
    dateAndApplicantAttorneyCompleted := true }

theorem form2_registrar_notice_accepts_complete_application_notice :
    ValidForm2RegistrarNoticeCompletion2026 form2RegistrarNoticeCompleteFixture = true := by decide

theorem form2_registrar_notice_rejects_missing_order_terms :
    ValidForm2RegistrarNoticeCompletion2026
      { form2RegistrarNoticeCompleteFixture with atLeastOneOrderTermCompleted := false } = false := by decide

theorem form2_registrar_notice_rejects_missing_supporting_affidavit :
    ValidForm2RegistrarNoticeCompletion2026
      { form2RegistrarNoticeCompleteFixture with supportingAffidavitAttached := false } = false := by decide

structure Form2ARespondentNoticeCompletion2026 where
  divisionApplicantAndRespondentIdentified : Bool
  reliefAndSupportingAffidavitOrRequiredPetitionCompleted : Bool
  applicantRule6AddressCompleted : Bool
  oppositionNoticeDeadlineCompleted : Bool
  answeringAffidavitPeriodDays : Nat
  opponentRule6AddressRequiredInNotice : Bool
  unopposedHearingDateAndTimeCompleted : Bool
  respondentAndRegistrarServiceDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm2ARespondentNoticeCompletion2026
    (a : Form2ARespondentNoticeCompletion2026) : Bool :=
  a.divisionApplicantAndRespondentIdentified &&
  a.reliefAndSupportingAffidavitOrRequiredPetitionCompleted &&
  a.applicantRule6AddressCompleted &&
  a.oppositionNoticeDeadlineCompleted &&
  decide (a.answeringAffidavitPeriodDays = 15) &&
  a.opponentRule6AddressRequiredInNotice &&
  a.unopposedHearingDateAndTimeCompleted &&
  a.respondentAndRegistrarServiceDetailsCompleted

def form2ARespondentNoticeCompleteFixture : Form2ARespondentNoticeCompletion2026 :=
  { divisionApplicantAndRespondentIdentified := true
    reliefAndSupportingAffidavitOrRequiredPetitionCompleted := true
    applicantRule6AddressCompleted := true
    oppositionNoticeDeadlineCompleted := true
    answeringAffidavitPeriodDays := 15
    opponentRule6AddressRequiredInNotice := true
    unopposedHearingDateAndTimeCompleted := true
    respondentAndRegistrarServiceDetailsCompleted := true }

theorem form2a_respondent_notice_accepts_fifteen_day_response_period :
    ValidForm2ARespondentNoticeCompletion2026 form2ARespondentNoticeCompleteFixture = true := by decide

theorem form2a_respondent_notice_rejects_wrong_answering_affidavit_period :
    ValidForm2ARespondentNoticeCompletion2026
      { form2ARespondentNoticeCompleteFixture with answeringAffidavitPeriodDays := 14 } = false := by decide

theorem form2a_respondent_notice_rejects_missing_applicant_service_address :
    ValidForm2ARespondentNoticeCompletion2026
      { form2ARespondentNoticeCompleteFixture with applicantRule6AddressCompleted := false } = false := by decide

theorem form2a_respondent_notice_rejects_missing_opposition_service_address :
    ValidForm2ARespondentNoticeCompletion2026
      { form2ARespondentNoticeCompleteFixture with opponentRule6AddressRequiredInNotice := false } = false := by decide

theorem form2a_respondent_notice_rejects_missing_unopposed_hearing_details :
    ValidForm2ARespondentNoticeCompletion2026
      { form2ARespondentNoticeCompleteFixture with unopposedHearingDateAndTimeCompleted := false } = false := by decide


/-! ## Discovery forms 11–15 — document-completion checks

These predicates validate only the content and alternatives printed in the
GN R.3397/2023 forms. They do not determine the underlying discovery right,
objection merits, or a court's remedial discretion. -/

structure Form11DiscoveryAffidavitCompletion2026 where
  firstSchedulePartOneAccountedFor : Bool
  firstSchedulePartTwoAccountedFor : Bool
  objectionExists : Bool
  objectionGroundsAndVerificationCompleted : Bool
  secondScheduleFormerDocumentsAccountedFor : Bool
  formerDocumentsExist : Bool
  formerDocumentsLastPossessionDateCompleted : Bool
  formerDocumentsDispositionAndCustodianCompleted : Bool
  noOtherRelevantDocumentsStatementCompleted : Bool
  deponentSignatureCompleted : Bool
  oathOrAffirmationCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm11DiscoveryAffidavitCompletion2026
    (a : Form11DiscoveryAffidavitCompletion2026) : Bool :=
  a.firstSchedulePartOneAccountedFor &&
  a.firstSchedulePartTwoAccountedFor &&
  (!a.objectionExists || a.objectionGroundsAndVerificationCompleted) &&
  a.secondScheduleFormerDocumentsAccountedFor &&
  (!a.formerDocumentsExist ||
    (a.formerDocumentsLastPossessionDateCompleted &&
      a.formerDocumentsDispositionAndCustodianCompleted)) &&
  a.noOtherRelevantDocumentsStatementCompleted &&
  a.deponentSignatureCompleted &&
  a.oathOrAffirmationCompleted

def form11DiscoveryAffidavitCompleteFixture : Form11DiscoveryAffidavitCompletion2026 :=
  { firstSchedulePartOneAccountedFor := true
    firstSchedulePartTwoAccountedFor := true
    objectionExists := true
    objectionGroundsAndVerificationCompleted := true
    secondScheduleFormerDocumentsAccountedFor := true
    formerDocumentsExist := true
    formerDocumentsLastPossessionDateCompleted := true
    formerDocumentsDispositionAndCustodianCompleted := true
    noOtherRelevantDocumentsStatementCompleted := true
    deponentSignatureCompleted := true
    oathOrAffirmationCompleted := true }

theorem form11_discovery_affidavit_accepts_completed_schedules :
    ValidForm11DiscoveryAffidavitCompletion2026 form11DiscoveryAffidavitCompleteFixture = true := by decide

theorem form11_discovery_affidavit_rejects_unexplained_objection :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with
        objectionGroundsAndVerificationCompleted := false } = false := by decide

theorem form11_discovery_affidavit_allows_no_objection_without_grounds :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with
        objectionExists := false
        objectionGroundsAndVerificationCompleted := false } = true := by decide

theorem form11_discovery_affidavit_allows_no_former_documents_when_second_schedule_is_accounted_for :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with
        formerDocumentsExist := false
        formerDocumentsLastPossessionDateCompleted := false
        formerDocumentsDispositionAndCustodianCompleted := false } = true := by decide

theorem form11_discovery_affidavit_rejects_missing_second_schedule_account :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with
        secondScheduleFormerDocumentsAccountedFor := false } = false := by decide

theorem form11_discovery_affidavit_rejects_former_documents_without_disposition :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with
        formerDocumentsDispositionAndCustodianCompleted := false } = false := by decide

theorem form11_discovery_affidavit_rejects_unsworn_affidavit :
    ValidForm11DiscoveryAffidavitCompletion2026
      { form11DiscoveryAffidavitCompleteFixture with oathOrAffirmationCompleted := false } = false := by decide

structure Form12Rule35NoticeCompletion2026 where
  requestedDocumentCategoriesIdentified : Bool
  deliveryAddressCompleted : Bool
  presentPossessionDetailsRequired : Bool
  formerPossessionAndCurrentCustodianDetailsRequired : Bool
  responsePeriodDays : Nat
  compellingOrderAndCostsWarningIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm12Rule35NoticeCompletion2026 (a : Form12Rule35NoticeCompletion2026) : Bool :=
  a.requestedDocumentCategoriesIdentified &&
  a.deliveryAddressCompleted &&
  a.presentPossessionDetailsRequired &&
  a.formerPossessionAndCurrentCustodianDetailsRequired &&
  decide (a.responsePeriodDays = 15) &&
  a.compellingOrderAndCostsWarningIncluded

def form12Rule35NoticeCompleteFixture : Form12Rule35NoticeCompletion2026 :=
  { requestedDocumentCategoriesIdentified := true
    deliveryAddressCompleted := true
    presentPossessionDetailsRequired := true
    formerPossessionAndCurrentCustodianDetailsRequired := true
    responsePeriodDays := 15
    compellingOrderAndCostsWarningIncluded := true }

theorem form12_rule35_notice_accepts_fifteen_day_notice :
    ValidForm12Rule35NoticeCompletion2026 form12Rule35NoticeCompleteFixture = true := by decide

theorem form12_rule35_notice_rejects_wrong_response_period :
    ValidForm12Rule35NoticeCompletion2026
      { form12Rule35NoticeCompleteFixture with responsePeriodDays := 14 } = false := by decide

theorem form12_rule35_notice_rejects_missing_custodian_instruction :
    ValidForm12Rule35NoticeCompletion2026
      { form12Rule35NoticeCompleteFixture with
        formerPossessionAndCurrentCustodianDetailsRequired := false } = false := by decide

theorem form12_rule35_notice_rejects_missing_compelling_order_warning :
    ValidForm12Rule35NoticeCompletion2026
      { form12Rule35NoticeCompleteFixture with
        compellingOrderAndCostsWarningIncluded := false } = false := by decide

structure Form13NoticeToProduceCompletion2026 where
  affidavitDateIdentified : Bool
  documentsDescribed : Bool
  inspectionInstructionIncluded : Bool
  fiveDayProductionPeriod : Nat
  issuingAttorneyAndAddressCompleted : Bool
  recipientAttorneyAndAddressCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm13NoticeToProduceCompletion2026 (a : Form13NoticeToProduceCompletion2026) : Bool :=
  a.affidavitDateIdentified &&
  a.documentsDescribed &&
  a.inspectionInstructionIncluded &&
  decide (a.fiveDayProductionPeriod = 5) &&
  a.issuingAttorneyAndAddressCompleted &&
  a.recipientAttorneyAndAddressCompleted

def form13NoticeToProduceCompleteFixture : Form13NoticeToProduceCompletion2026 :=
  { affidavitDateIdentified := true
    documentsDescribed := true
    inspectionInstructionIncluded := true
    fiveDayProductionPeriod := 5
    issuingAttorneyAndAddressCompleted := true
    recipientAttorneyAndAddressCompleted := true }

theorem form13_notice_to_produce_accepts_five_day_period :
    ValidForm13NoticeToProduceCompletion2026 form13NoticeToProduceCompleteFixture = true := by decide

theorem form13_notice_to_produce_rejects_wrong_period :
    ValidForm13NoticeToProduceCompletion2026
      { form13NoticeToProduceCompleteFixture with fiveDayProductionPeriod := 6 } = false := by decide

theorem form13_notice_to_produce_rejects_undisclosed_documents :
    ValidForm13NoticeToProduceCompletion2026
      { form13NoticeToProduceCompleteFixture with documentsDescribed := false } = false := by decide

structure Form14InspectionOrObjectionCompletion2026 where
  inspectionOffered : Bool
  objectionRaised : Bool
  inspectionPlaceHoursAndDaysCompleted : Bool
  objectionGroundsCompleted : Bool
  attorneyAndRecipientDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm14InspectionOrObjectionCompletion2026
    (a : Form14InspectionOrObjectionCompletion2026) : Bool :=
  (a.inspectionOffered != a.objectionRaised) &&
  (!a.inspectionOffered || a.inspectionPlaceHoursAndDaysCompleted) &&
  (!a.objectionRaised || a.objectionGroundsCompleted) &&
  a.attorneyAndRecipientDetailsCompleted

def form14InspectionOfferCompleteFixture : Form14InspectionOrObjectionCompletion2026 :=
  { inspectionOffered := true
    objectionRaised := false
    inspectionPlaceHoursAndDaysCompleted := true
    objectionGroundsCompleted := false
    attorneyAndRecipientDetailsCompleted := true }

theorem form14_inspection_notice_accepts_inspection_alternative :
    ValidForm14InspectionOrObjectionCompletion2026 form14InspectionOfferCompleteFixture = true := by decide

theorem form14_inspection_notice_accepts_objection_with_grounds :
    ValidForm14InspectionOrObjectionCompletion2026
      { form14InspectionOfferCompleteFixture with
        inspectionOffered := false
        objectionRaised := true
        inspectionPlaceHoursAndDaysCompleted := false
        objectionGroundsCompleted := true } = true := by decide

theorem form14_inspection_notice_rejects_both_alternatives :
    ValidForm14InspectionOrObjectionCompletion2026
      { form14InspectionOfferCompleteFixture with objectionRaised := true } = false := by decide

theorem form14_inspection_notice_rejects_objection_without_grounds :
    ValidForm14InspectionOrObjectionCompletion2026
      { form14InspectionOfferCompleteFixture with
        inspectionOffered := false
        objectionRaised := true
        inspectionPlaceHoursAndDaysCompleted := false
        objectionGroundsCompleted := false } = false := by decide

theorem form14_inspection_notice_rejects_offer_without_place_hours_days :
    ValidForm14InspectionOrObjectionCompletion2026
      { form14InspectionOfferCompleteFixture with
        inspectionPlaceHoursAndDaysCompleted := false } = false := by decide

structure Form15PleadingDocumentNoticeCompletion2026 where
  pleadingOrAffidavitReferenceSpecified : Bool
  documentsDescribed : Bool
  issuingPartyIdentified : Bool
  attorneyAndAddresseeDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm15PleadingDocumentNoticeCompletion2026
    (a : Form15PleadingDocumentNoticeCompletion2026) : Bool :=
  a.pleadingOrAffidavitReferenceSpecified &&
  a.documentsDescribed &&
  a.issuingPartyIdentified &&
  a.attorneyAndAddresseeDetailsCompleted

def form15PleadingDocumentNoticeCompleteFixture : Form15PleadingDocumentNoticeCompletion2026 :=
  { pleadingOrAffidavitReferenceSpecified := true
    documentsDescribed := true
    issuingPartyIdentified := true
    attorneyAndAddresseeDetailsCompleted := true }

theorem form15_pleading_document_notice_accepts_described_documents :
    ValidForm15PleadingDocumentNoticeCompletion2026 form15PleadingDocumentNoticeCompleteFixture = true := by decide

theorem form15_pleading_document_notice_rejects_missing_source_document :
    ValidForm15PleadingDocumentNoticeCompletion2026
      { form15PleadingDocumentNoticeCompleteFixture with
        pleadingOrAffidavitReferenceSpecified := false } = false := by decide

theorem form15_pleading_document_notice_rejects_undisclosed_documents :
    ValidForm15PleadingDocumentNoticeCompletion2026
      { form15PleadingDocumentNoticeCompleteFixture with documentsDescribed := false } = false := by decide


/-! ## Subpoena and execution-document checks — First Schedule Forms 16, 18–20

These predicates check the printed document contents in GN R.3397/2023.
They do not adjudicate privilege, the validity of the underlying order/writ,
or the legal sufficiency of execution. -/

structure Form16CivilSubpoenaCompletion2026 where
  witnessIdentityAndAddressDetailsCompleted : Bool
  appearanceDateTimeAndCourtCompleted : Bool
  testifyingPartyAndClaimSummaryCompleted : Bool
  productionItemsOrNoProductionMarked : Bool
  privilegeAndPreHearingNoticeInstructionIncluded : Bool
  nonAttendancePenaltyWarningIncluded : Bool
  registrarAndIssuingPartyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm16CivilSubpoenaCompletion2026 (a : Form16CivilSubpoenaCompletion2026) : Bool :=
  a.witnessIdentityAndAddressDetailsCompleted &&
  a.appearanceDateTimeAndCourtCompleted &&
  a.testifyingPartyAndClaimSummaryCompleted &&
  a.productionItemsOrNoProductionMarked &&
  a.privilegeAndPreHearingNoticeInstructionIncluded &&
  a.nonAttendancePenaltyWarningIncluded &&
  a.registrarAndIssuingPartyDetailsCompleted

def form16CivilSubpoenaCompleteFixture : Form16CivilSubpoenaCompletion2026 :=
  { witnessIdentityAndAddressDetailsCompleted := true
    appearanceDateTimeAndCourtCompleted := true
    testifyingPartyAndClaimSummaryCompleted := true
    productionItemsOrNoProductionMarked := true
    privilegeAndPreHearingNoticeInstructionIncluded := true
    nonAttendancePenaltyWarningIncluded := true
    registrarAndIssuingPartyDetailsCompleted := true }

theorem form16_civil_subpoena_accepts_complete_witness_process :
    ValidForm16CivilSubpoenaCompletion2026 form16CivilSubpoenaCompleteFixture = true := by decide

theorem form16_civil_subpoena_rejects_missing_privilege_instruction :
    ValidForm16CivilSubpoenaCompletion2026
      { form16CivilSubpoenaCompleteFixture with
        privilegeAndPreHearingNoticeInstructionIncluded := false } = false := by decide

theorem form16_civil_subpoena_rejects_missing_nonattendance_warning :
    ValidForm16CivilSubpoenaCompletion2026
      { form16CivilSubpoenaCompleteFixture with
        nonAttendancePenaltyWarningIncluded := false } = false := by decide

structure Form18MovableExecutionWritCompletion2026 where
  debtorIdentityAndAddressCompleted : Bool
  sheriffDistrictCompleted : Bool
  judgmentAmountAndInterestTermsCompleted : Bool
  taxedCostsAndJudgmentDateCompleted : Bool
  movableAttachmentAndPublicAuctionDirectionIncluded : Bool
  paymentAndReturnDirectionsIncluded : Bool
  registrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm18MovableExecutionWritCompletion2026 (a : Form18MovableExecutionWritCompletion2026) : Bool :=
  a.debtorIdentityAndAddressCompleted &&
  a.sheriffDistrictCompleted &&
  a.judgmentAmountAndInterestTermsCompleted &&
  a.taxedCostsAndJudgmentDateCompleted &&
  a.movableAttachmentAndPublicAuctionDirectionIncluded &&
  a.paymentAndReturnDirectionsIncluded &&
  a.registrarAndAttorneyDetailsCompleted

def form18MovableExecutionWritCompleteFixture : Form18MovableExecutionWritCompletion2026 :=
  { debtorIdentityAndAddressCompleted := true
    sheriffDistrictCompleted := true
    judgmentAmountAndInterestTermsCompleted := true
    taxedCostsAndJudgmentDateCompleted := true
    movableAttachmentAndPublicAuctionDirectionIncluded := true
    paymentAndReturnDirectionsIncluded := true
    registrarAndAttorneyDetailsCompleted := true }

theorem form18_movable_execution_writ_accepts_complete_warrant :
    ValidForm18MovableExecutionWritCompletion2026 form18MovableExecutionWritCompleteFixture = true := by decide

theorem form18_movable_execution_writ_rejects_missing_judgment_amount :
    ValidForm18MovableExecutionWritCompletion2026
      { form18MovableExecutionWritCompleteFixture with
        judgmentAmountAndInterestTermsCompleted := false } = false := by decide

theorem form18_movable_execution_writ_rejects_missing_public_auction_direction :
    ValidForm18MovableExecutionWritCompletion2026
      { form18MovableExecutionWritCompleteFixture with
        movableAttachmentAndPublicAuctionDirectionIncluded := false } = false := by decide

structure Form19MovableSecurityBondCompletion2026 where
  writAndAttachmentDetailsCompleted : Bool
  attachedArticlesIdentified : Bool
  judgmentDebtorAndSuretyIdentified : Bool
  suretyOccupationAndEstimatedValueCompleted : Bool
  preserveAndProduceGoodsUndertakingIncluded : Bool
  saleOrDemandDateCompleted : Bool
  judgmentDebtorSuretyAndSheriffExecutionCompleted : Bool
  assignmentOccurs : Bool
  assignmentAndWitnessDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm19MovableSecurityBondCompletion2026 (a : Form19MovableSecurityBondCompletion2026) : Bool :=
  a.writAndAttachmentDetailsCompleted &&
  a.attachedArticlesIdentified &&
  a.judgmentDebtorAndSuretyIdentified &&
  a.suretyOccupationAndEstimatedValueCompleted &&
  a.preserveAndProduceGoodsUndertakingIncluded &&
  a.saleOrDemandDateCompleted &&
  a.judgmentDebtorSuretyAndSheriffExecutionCompleted &&
  (!a.assignmentOccurs || a.assignmentAndWitnessDetailsCompleted)

def form19MovableSecurityBondCompleteFixture : Form19MovableSecurityBondCompletion2026 :=
  { writAndAttachmentDetailsCompleted := true
    attachedArticlesIdentified := true
    judgmentDebtorAndSuretyIdentified := true
    suretyOccupationAndEstimatedValueCompleted := true
    preserveAndProduceGoodsUndertakingIncluded := true
    saleOrDemandDateCompleted := true
    judgmentDebtorSuretyAndSheriffExecutionCompleted := true
    assignmentOccurs := false
    assignmentAndWitnessDetailsCompleted := false }

theorem form19_security_bond_accepts_unassigned_bond :
    ValidForm19MovableSecurityBondCompletion2026 form19MovableSecurityBondCompleteFixture = true := by decide

theorem form19_security_bond_requires_assignment_witnesses_when_assigned :
    ValidForm19MovableSecurityBondCompletion2026
      { form19MovableSecurityBondCompleteFixture with assignmentOccurs := true } = false := by decide

theorem form19_security_bond_accepts_completed_assignment :
    ValidForm19MovableSecurityBondCompletion2026
      { form19MovableSecurityBondCompleteFixture with
        assignmentOccurs := true
        assignmentAndWitnessDetailsCompleted := true } = true := by decide

theorem form19_security_bond_rejects_missing_preservation_undertaking :
    ValidForm19MovableSecurityBondCompletion2026
      { form19MovableSecurityBondCompleteFixture with
        preserveAndProduceGoodsUndertakingIncluded := false } = false := by decide

structure Form20ImmovableAttachmentWritCompletion2026 where
  priorMovablesWritReturnRecited : Bool
  judgmentDebtAndCostsCompleted : Bool
  sheriffDistrictCompleted : Bool
  immovablePropertyDescriptionCompleted : Bool
  rule45ProceedsDirectionIncluded : Bool
  dateRegistrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm20ImmovableAttachmentWritCompletion2026
    (a : Form20ImmovableAttachmentWritCompletion2026) : Bool :=
  a.priorMovablesWritReturnRecited &&
  a.judgmentDebtAndCostsCompleted &&
  a.sheriffDistrictCompleted &&
  a.immovablePropertyDescriptionCompleted &&
  a.rule45ProceedsDirectionIncluded &&
  a.dateRegistrarAndAttorneyDetailsCompleted

def form20ImmovableAttachmentWritCompleteFixture : Form20ImmovableAttachmentWritCompletion2026 :=
  { priorMovablesWritReturnRecited := true
    judgmentDebtAndCostsCompleted := true
    sheriffDistrictCompleted := true
    immovablePropertyDescriptionCompleted := true
    rule45ProceedsDirectionIncluded := true
    dateRegistrarAndAttorneyDetailsCompleted := true }

theorem form20_immovable_attachment_writ_accepts_complete_warrant :
    ValidForm20ImmovableAttachmentWritCompletion2026 form20ImmovableAttachmentWritCompleteFixture = true := by decide

theorem form20_immovable_attachment_writ_rejects_missing_prior_writ_return :
    ValidForm20ImmovableAttachmentWritCompletion2026
      { form20ImmovableAttachmentWritCompleteFixture with
        priorMovablesWritReturnRecited := false } = false := by decide

theorem form20_immovable_attachment_writ_rejects_missing_property_description :
    ValidForm20ImmovableAttachmentWritCompletion2026
      { form20ImmovableAttachmentWritCompleteFixture with
        immovablePropertyDescriptionCompleted := false } = false := by decide


/-! ## Immovable-execution notice forms 20A and 21A

These predicates check the printed notice and supporting-document fields in
GN R.1272/2017. They do not determine whether the underlying Rule 46
preconditions for attachment or cancellation have been satisfied. -/

structure Form20ANoticeOfAttachmentCompletion2026 where
  executionCreditorAndJudgmentDebtorIdentified : Bool
  sheriffRecipientIdentified : Bool
  attachedInventoryPresent : Bool
  warrantAndJudicialAttachmentStatementCompleted : Bool
  amountAndCostsCompleted : Bool
  rule46EightAThreeTwentyFiveDayNoticeIncluded : Bool
  executionCreditorConditionsPreparationStatementIncluded : Bool
  dateAndSheriffSignatureCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm20ANoticeOfAttachmentCompletion2026
    (a : Form20ANoticeOfAttachmentCompletion2026) : Bool :=
  a.executionCreditorAndJudgmentDebtorIdentified &&
  a.sheriffRecipientIdentified &&
  a.attachedInventoryPresent &&
  a.warrantAndJudicialAttachmentStatementCompleted &&
  a.amountAndCostsCompleted &&
  a.rule46EightAThreeTwentyFiveDayNoticeIncluded &&
  a.executionCreditorConditionsPreparationStatementIncluded &&
  a.dateAndSheriffSignatureCompleted

def form20ANoticeOfAttachmentCompleteFixture : Form20ANoticeOfAttachmentCompletion2026 :=
  { executionCreditorAndJudgmentDebtorIdentified := true
    sheriffRecipientIdentified := true
    attachedInventoryPresent := true
    warrantAndJudicialAttachmentStatementCompleted := true
    amountAndCostsCompleted := true
    rule46EightAThreeTwentyFiveDayNoticeIncluded := true
    executionCreditorConditionsPreparationStatementIncluded := true
    dateAndSheriffSignatureCompleted := true }

theorem form20a_notice_accepts_complete_attachment_notice :
    ValidForm20ANoticeOfAttachmentCompletion2026 form20ANoticeOfAttachmentCompleteFixture = true := by decide

theorem form20a_notice_rejects_missing_inventory :
    ValidForm20ANoticeOfAttachmentCompletion2026
      { form20ANoticeOfAttachmentCompleteFixture with attachedInventoryPresent := false } = false := by decide

theorem form20a_notice_rejects_missing_twenty_five_day_rule_notice :
    ValidForm20ANoticeOfAttachmentCompletion2026
      { form20ANoticeOfAttachmentCompleteFixture with
        rule46EightAThreeTwentyFiveDayNoticeIncluded := false } = false := by decide

structure Form21ACancellationNoticeCompletion2026 where
  divisionAndCaseNumberCompleted : Bool
  sheriffApplicantAndPurchaserIdentified : Bool
  executionCreditorAndJudgmentDebtorIdentified : Bool
  propertyDescriptionCompleted : Bool
  publicAuctionSaleDateCompleted : Bool
  judgeInChambersCancellationRequestIncluded : Bool
  furtherSaleAuthorisationRequested : Bool
  sheriffReportAttached : Bool
  dateSheriffAreaAndAddressCompleted : Bool
  registrarAndPurchaserServiceDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm21ACancellationNoticeCompletion2026
    (a : Form21ACancellationNoticeCompletion2026) : Bool :=
  a.divisionAndCaseNumberCompleted &&
  a.sheriffApplicantAndPurchaserIdentified &&
  a.executionCreditorAndJudgmentDebtorIdentified &&
  a.propertyDescriptionCompleted &&
  a.publicAuctionSaleDateCompleted &&
  a.judgeInChambersCancellationRequestIncluded &&
  a.furtherSaleAuthorisationRequested &&
  a.sheriffReportAttached &&
  a.dateSheriffAreaAndAddressCompleted &&
  a.registrarAndPurchaserServiceDetailsCompleted

def form21ACancellationNoticeCompleteFixture : Form21ACancellationNoticeCompletion2026 :=
  { divisionAndCaseNumberCompleted := true
    sheriffApplicantAndPurchaserIdentified := true
    executionCreditorAndJudgmentDebtorIdentified := true
    propertyDescriptionCompleted := true
    publicAuctionSaleDateCompleted := true
    judgeInChambersCancellationRequestIncluded := true
    furtherSaleAuthorisationRequested := true
    sheriffReportAttached := true
    dateSheriffAreaAndAddressCompleted := true
    registrarAndPurchaserServiceDetailsCompleted := true }

theorem form21a_cancellation_notice_accepts_report_and_requested_relief :
    ValidForm21ACancellationNoticeCompletion2026 form21ACancellationNoticeCompleteFixture = true := by decide

theorem form21a_cancellation_notice_rejects_missing_sheriff_report :
    ValidForm21ACancellationNoticeCompletion2026
      { form21ACancellationNoticeCompleteFixture with sheriffReportAttached := false } = false := by decide

theorem form21a_cancellation_notice_rejects_missing_sale_date :
    ValidForm21ACancellationNoticeCompletion2026
      { form21ACancellationNoticeCompleteFixture with publicAuctionSaleDateCompleted := false } = false := by decide

theorem form21a_cancellation_notice_rejects_missing_purchaser_service_details :
    ValidForm21ACancellationNoticeCompletion2026
      { form21ACancellationNoticeCompleteFixture with
        registrarAndPurchaserServiceDetailsCompleted := false } = false := by decide


/-! ## Current First Schedule Form 21 — GN R.5560/2024

This model checks selected current-form fields and printed numerical terms.
The guarantee-delivery period remains a positive input because the Gazette
leaves it blank; no number is inferred. -/

structure Form21CurrentSaleConditions2024 where
  propertyAndAuctionDateCompleted : Bool
  sheriffAndAuctionVenueCompleted : Bool
  reservePriceAlternativeCompleted : Bool
  randCurrencyAndMinimumBidCompleted : Bool
  minimumAcceptedBidRands : Nat
  purchaserIdentityAndSignatureCompleted : Bool
  representativeCapacity : Bool
  principalDisclosedWhenRepresentative : Bool
  depositPaidOnSaleDay : Bool
  depositPercentage : Nat
  depositMethodIsCashOrElectronicTransfer : Bool
  guaranteeDeliveryPeriodDays : Nat
  financialInstitutionGuaranteeApproved : Bool
  conveyancerChargePaymentPeriodDays : Nat
  municipalLeviesAndTransferCostsIncluded : Bool
  municipalAmountsIncluded : Bool
  bodyCorporateOrAssociationLeviesApplicable : Bool
  bodyCorporateOrAssociationLeviesIncluded : Bool
  transferCostsIncluded : Bool
  purchaserUndertakingCompleted : Bool
  sheriffSaleCertificateCompleted : Bool
  transferConveyancerAppointmentCompleted : Bool
  sheriffConveyancerReplacementPowerIncluded : Bool
  rule46SaleConditionIncluded : Bool
  highestBidderConditionIncluded : Bool
  auctionDisputeRetenderConditionIncluded : Bool
  sheriffMistakeCorrectionAndBidderSolvencyConditionsIncluded : Bool
  purchaserDefaultJudgeCancellationAndNoticeProcessIncluded : Bool
  purchaserDefaultLossRecoveryConditionIncluded : Bool
  purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded : Bool
  sheriffCommissionCalculationCompleted : Bool
  possessionAfterCondition7RequirementsIncluded : Bool
  purchaserAlreadyInPossession : Bool
  occupationalRentalTermsCompleted : Bool
  purchaserRiskAndNoWarrantyConditionsIncluded : Bool
  transferOnFullPaymentAndConditionComplianceIncluded : Bool
  transferDelayedByPurchaser : Bool
  delayInterestRateSpecified : Bool
  sheriffDemandsInsurance : Bool
  insuranceAtFullValueAndProofPolicyIncluded : Bool
  insuranceFailureSheriffPowerIncluded : Bool
  titleDeedPlanServitudesAndEstablishmentTermsIncluded : Bool
  sheriffNoDeficiencyLiabilityIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm21CurrentSaleConditions2024
    (a : Form21CurrentSaleConditions2024) : Bool :=
  a.propertyAndAuctionDateCompleted &&
  a.sheriffAndAuctionVenueCompleted &&
  a.reservePriceAlternativeCompleted &&
  a.randCurrencyAndMinimumBidCompleted &&
  decide (1000 ≤ a.minimumAcceptedBidRands) &&
  a.purchaserIdentityAndSignatureCompleted &&
  (!a.representativeCapacity || a.principalDisclosedWhenRepresentative) &&
  a.depositPaidOnSaleDay &&
  decide (a.depositPercentage = 10) &&
  a.depositMethodIsCashOrElectronicTransfer &&
  decide (0 < a.guaranteeDeliveryPeriodDays) &&
  a.financialInstitutionGuaranteeApproved &&
  decide (a.conveyancerChargePaymentPeriodDays = 10) &&
  a.municipalLeviesAndTransferCostsIncluded &&
  a.municipalAmountsIncluded &&
  (!a.bodyCorporateOrAssociationLeviesApplicable || a.bodyCorporateOrAssociationLeviesIncluded) &&
  a.transferCostsIncluded &&
  a.purchaserUndertakingCompleted &&
  a.sheriffSaleCertificateCompleted &&
  a.transferConveyancerAppointmentCompleted &&
  a.sheriffConveyancerReplacementPowerIncluded &&
  a.rule46SaleConditionIncluded &&
  a.highestBidderConditionIncluded &&
  a.auctionDisputeRetenderConditionIncluded &&
  a.sheriffMistakeCorrectionAndBidderSolvencyConditionsIncluded &&
  a.purchaserDefaultJudgeCancellationAndNoticeProcessIncluded &&
  a.purchaserDefaultLossRecoveryConditionIncluded &&
  (!a.purchaserAlreadyInPossession || a.purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded) &&
  a.sheriffCommissionCalculationCompleted &&
  a.possessionAfterCondition7RequirementsIncluded &&
  (!a.purchaserAlreadyInPossession || a.occupationalRentalTermsCompleted) &&
  a.purchaserRiskAndNoWarrantyConditionsIncluded &&
  a.transferOnFullPaymentAndConditionComplianceIncluded &&
  (!a.transferDelayedByPurchaser || a.delayInterestRateSpecified) &&
  (!a.sheriffDemandsInsurance || a.insuranceAtFullValueAndProofPolicyIncluded) &&
  a.insuranceFailureSheriffPowerIncluded &&
  a.titleDeedPlanServitudesAndEstablishmentTermsIncluded &&
  a.sheriffNoDeficiencyLiabilityIncluded

def form21CurrentSaleConditionsCompleteFixture : Form21CurrentSaleConditions2024 :=
  { propertyAndAuctionDateCompleted := true
    sheriffAndAuctionVenueCompleted := true
    reservePriceAlternativeCompleted := true
    randCurrencyAndMinimumBidCompleted := true
    minimumAcceptedBidRands := 1000
    purchaserIdentityAndSignatureCompleted := true
    representativeCapacity := false
    principalDisclosedWhenRepresentative := false
    depositPaidOnSaleDay := true
    depositPercentage := 10
    depositMethodIsCashOrElectronicTransfer := true
    guaranteeDeliveryPeriodDays := 1
    financialInstitutionGuaranteeApproved := true
    conveyancerChargePaymentPeriodDays := 10
    municipalLeviesAndTransferCostsIncluded := true
    municipalAmountsIncluded := true
    bodyCorporateOrAssociationLeviesApplicable := false
    bodyCorporateOrAssociationLeviesIncluded := false
    transferCostsIncluded := true
    purchaserUndertakingCompleted := true
    sheriffSaleCertificateCompleted := true
    transferConveyancerAppointmentCompleted := true
    sheriffConveyancerReplacementPowerIncluded := true
    rule46SaleConditionIncluded := true
    highestBidderConditionIncluded := true
    auctionDisputeRetenderConditionIncluded := true
    sheriffMistakeCorrectionAndBidderSolvencyConditionsIncluded := true
    purchaserDefaultJudgeCancellationAndNoticeProcessIncluded := true
    purchaserDefaultLossRecoveryConditionIncluded := true
    purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded := true
    sheriffCommissionCalculationCompleted := true
    possessionAfterCondition7RequirementsIncluded := true
    purchaserAlreadyInPossession := false
    occupationalRentalTermsCompleted := false
    purchaserRiskAndNoWarrantyConditionsIncluded := true
    transferOnFullPaymentAndConditionComplianceIncluded := true
    transferDelayedByPurchaser := false
    delayInterestRateSpecified := false
    sheriffDemandsInsurance := false
    insuranceAtFullValueAndProofPolicyIncluded := false
    insuranceFailureSheriffPowerIncluded := true
    titleDeedPlanServitudesAndEstablishmentTermsIncluded := true
    sheriffNoDeficiencyLiabilityIncluded := true }

theorem form21_current_2024_accepts_permitted_deposit_and_filled_guarantee_period :
    ValidForm21CurrentSaleConditions2024 form21CurrentSaleConditionsCompleteFixture = true := by decide

theorem form21_current_2024_rejects_deposit_other_than_ten_percent :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with depositPercentage := 9 } = false := by decide

theorem form21_current_2024_rejects_superseded_bank_guaranteed_cheque_only_method :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        depositMethodIsCashOrElectronicTransfer := false } = false := by decide

theorem form21_current_2024_requires_principal_disclosure_for_representative :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with representativeCapacity := true } = false := by decide

theorem form21_current_2024_accepts_disclosed_representative_principal :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        representativeCapacity := true
        principalDisclosedWhenRepresentative := true } = true := by decide

theorem form21_current_2024_rejects_unfilled_guarantee_period :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with guaranteeDeliveryPeriodDays := 0 } = false := by decide

theorem form21_current_2024_requires_ten_day_conveyancer_charge_period :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        conveyancerChargePaymentPeriodDays := 9 } = false := by decide

theorem form21_current_2024_rejects_minimum_bid_below_one_thousand_rands :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with minimumAcceptedBidRands := 999 } = false := by decide


theorem form21_current_2024_rejects_missing_rule46_sale_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with rule46SaleConditionIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_bid_dispute_retender_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        auctionDisputeRetenderConditionIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_sheriff_bidder_solvency_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        sheriffMistakeCorrectionAndBidderSolvencyConditionsIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_purchaser_default_cancellation_process :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserDefaultJudgeCancellationAndNoticeProcessIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_default_loss_recovery_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserDefaultLossRecoveryConditionIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_sheriff_commission_calculation :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        sheriffCommissionCalculationCompleted := false } = false := by decide

theorem form21_current_2024_requires_occupational_rental_if_purchaser_already_in_possession :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserAlreadyInPossession := true } = false := by decide

theorem form21_current_2024_accepts_no_occupational_rental_if_not_in_possession :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserAlreadyInPossession := false
        occupationalRentalTermsCompleted := false } = true := by decide

theorem form21_current_2024_requires_delay_interest_if_transfer_delayed_by_purchaser :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        transferDelayedByPurchaser := true } = false := by decide

theorem form21_current_2024_requires_insurance_terms_when_sheriff_demands :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        sheriffDemandsInsurance := true } = false := by decide

theorem form21_current_2024_requires_eviction_application_notice_when_purchaser_in_possession :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalTermsCompleted := true
        purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded := false } = false := by decide

theorem form21_current_2024_accepts_eviction_notice_and_rental_terms_when_in_possession :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalTermsCompleted := true
        purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded := true } = true := by decide

theorem form21_current_2024_rejects_missing_municipal_amounts :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        municipalAmountsIncluded := false } = false := by decide

theorem form21_current_2024_requires_applicable_body_corporate_or_association_levies :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        bodyCorporateOrAssociationLeviesApplicable := true
        bodyCorporateOrAssociationLeviesIncluded := false } = false := by decide

theorem form21_current_2024_accepts_no_body_corporate_levy_when_not_applicable :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        bodyCorporateOrAssociationLeviesApplicable := false
        bodyCorporateOrAssociationLeviesIncluded := false } = true := by decide

theorem form21_current_2024_rejects_missing_transfer_costs :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        transferCostsIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_sheriff_conveyancer_replacement_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        sheriffConveyancerReplacementPowerIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_title_deed_servitude_terms :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        titleDeedPlanServitudesAndEstablishmentTermsIncluded := false } = false := by decide

theorem form21_current_2024_rejects_missing_no_deficiency_condition :
    ValidForm21CurrentSaleConditions2024
      { form21CurrentSaleConditionsCompleteFixture with
        sheriffNoDeficiencyLiabilityIncluded := false } = false := by decide



/-! ## Form 21 — executable default, eviction and conveyancer workflows

The preceding Form21CurrentSaleConditions2024 predicate checks that the prescribed
conditions are present and that selected scalar requirements are populated. These
separate event models preserve the permissive/judicial modality in conditions
8(a)–(c) and 14; they do not infer that an event occurred merely because a clause
appears in the printed conditions. -/

structure Form21DefaultRemedyWorkflow2024 where
  purchaserDefaultOccurred : Bool
  sheriffWrittenReportFiled : Bool
  purchaserGivenDueNotice : Bool
  judgeCancelsSale : Bool
  propertyReauctioned : Bool
  aggrievedCreditorApplied : Bool
  purchaserGivenWrittenLossNotice : Bool
  judgeGrantsLossRecoveryJudgment : Bool
  deriving DecidableEq, Repr

def ValidForm21DefaultRemedyWorkflow2024
    (a : Form21DefaultRemedyWorkflow2024) : Bool :=
  (!a.judgeCancelsSale ||
    (a.purchaserDefaultOccurred && a.sheriffWrittenReportFiled &&
      a.purchaserGivenDueNotice)) &&
  (!a.propertyReauctioned || a.judgeCancelsSale) &&
  (!a.judgeGrantsLossRecoveryJudgment ||
    (a.purchaserDefaultOccurred && a.aggrievedCreditorApplied &&
      a.sheriffWrittenReportFiled && a.purchaserGivenWrittenLossNotice))

def form21DefaultRemedyWorkflowCompleteFixture : Form21DefaultRemedyWorkflow2024 :=
  { purchaserDefaultOccurred := true
    sheriffWrittenReportFiled := true
    purchaserGivenDueNotice := true
    judgeCancelsSale := true
    propertyReauctioned := true
    aggrievedCreditorApplied := true
    purchaserGivenWrittenLossNotice := true
    judgeGrantsLossRecoveryJudgment := true }

theorem form21_default_workflow_accepts_notice_report_and_judicial_remedies :
    ValidForm21DefaultRemedyWorkflow2024
      form21DefaultRemedyWorkflowCompleteFixture = true := by decide

theorem form21_default_workflow_rejects_cancellation_without_due_notice :
    ValidForm21DefaultRemedyWorkflow2024
      { form21DefaultRemedyWorkflowCompleteFixture with
        purchaserGivenDueNotice := false } = false := by decide

theorem form21_default_workflow_rejects_cancellation_without_sheriff_report :
    ValidForm21DefaultRemedyWorkflow2024
      { form21DefaultRemedyWorkflowCompleteFixture with
        sheriffWrittenReportFiled := false } = false := by decide

theorem form21_default_workflow_rejects_reauction_without_cancellation :
    ValidForm21DefaultRemedyWorkflow2024
      { form21DefaultRemedyWorkflowCompleteFixture with
        judgeCancelsSale := false } = false := by decide

theorem form21_default_workflow_rejects_loss_judgment_without_aggrieved_creditor_application :
    ValidForm21DefaultRemedyWorkflow2024
      { form21DefaultRemedyWorkflowCompleteFixture with
        aggrievedCreditorApplied := false } = false := by decide

theorem form21_default_workflow_rejects_loss_judgment_without_written_notice :
    ValidForm21DefaultRemedyWorkflow2024
      { form21DefaultRemedyWorkflowCompleteFixture with
        purchaserGivenWrittenLossNotice := false } = false := by decide

structure Form21PossessionEvictionWorkflow2024 where
  purchaserAlreadyInPossession : Bool
  sheriffAppliesForEviction : Bool
  affectedPartiesGivenNotice : Bool
  judgeGrantsEvictionOrder : Bool
  deriving DecidableEq, Repr

def ValidForm21PossessionEvictionWorkflow2024
    (a : Form21PossessionEvictionWorkflow2024) : Bool :=
  (!a.sheriffAppliesForEviction ||
    (a.purchaserAlreadyInPossession && a.affectedPartiesGivenNotice)) &&
  (!a.judgeGrantsEvictionOrder || a.sheriffAppliesForEviction)

theorem form21_eviction_workflow_rejects_application_without_possession :
    ValidForm21PossessionEvictionWorkflow2024
      { purchaserAlreadyInPossession := false
        sheriffAppliesForEviction := true
        affectedPartiesGivenNotice := true
        judgeGrantsEvictionOrder := false } = false := by decide

theorem form21_eviction_workflow_rejects_application_without_affected_party_notice :
    ValidForm21PossessionEvictionWorkflow2024
      { purchaserAlreadyInPossession := true
        sheriffAppliesForEviction := true
        affectedPartiesGivenNotice := false
        judgeGrantsEvictionOrder := false } = false := by decide

theorem form21_eviction_workflow_accepts_not_applying_when_not_in_possession :
    ValidForm21PossessionEvictionWorkflow2024
      { purchaserAlreadyInPossession := false
        sheriffAppliesForEviction := false
        affectedPartiesGivenNotice := false
        judgeGrantsEvictionOrder := false } = true := by decide

structure Form21ConveyancerReplacementWorkflow2024 where
  executionCreditorAppointedConveyancer : Bool
  appointedConveyancerProceedsTimeously : Bool
  appointedConveyancerProceedsSatisfactorily : Bool
  sheriffAppointsReplacement : Bool
  deriving DecidableEq, Repr

def ValidForm21ConveyancerReplacementWorkflow2024
    (a : Form21ConveyancerReplacementWorkflow2024) : Bool :=
  (!a.sheriffAppointsReplacement ||
    (a.executionCreditorAppointedConveyancer &&
      (!a.appointedConveyancerProceedsTimeously ||
        !a.appointedConveyancerProceedsSatisfactorily)))

theorem form21_conveyancer_replacement_requires_original_appointment :
    ValidForm21ConveyancerReplacementWorkflow2024
      { executionCreditorAppointedConveyancer := false
        appointedConveyancerProceedsTimeously := false
        appointedConveyancerProceedsSatisfactorily := false
        sheriffAppointsReplacement := true } = false := by decide

theorem form21_conveyancer_replacement_requires_timeous_or_satisfactory_failure :
    ValidForm21ConveyancerReplacementWorkflow2024
      { executionCreditorAppointedConveyancer := true
        appointedConveyancerProceedsTimeously := true
        appointedConveyancerProceedsSatisfactorily := true
        sheriffAppointsReplacement := true } = false := by decide

theorem form21_conveyancer_replacement_not_mandatory_when_performance_satisfactory :
    ValidForm21ConveyancerReplacementWorkflow2024
      { executionCreditorAppointedConveyancer := true
        appointedConveyancerProceedsTimeously := true
        appointedConveyancerProceedsSatisfactorily := true
        sheriffAppointsReplacement := false } = true := by decide



/-! ## Form 21 — bid disputes, sheriff mistakes and bidder solvency

Conditions 4 and 5 preserve discretion: a bid dispute may lead to a fresh
auction; a sheriff's selling mistake is not binding but may be rectified;
suspected inability to pay permits refusal or provisional acceptance pending
satisfaction of the sheriff; and a refused bid may lead to immediate re-auction.
The model does not turn any permissive remedy into an automatic duty. -/

structure Form21BidAndSheriffSafeguards2024 where
  bidDisputeArises : Bool
  propertyReauctionedAfterBidDispute : Bool
  sheriffMistakeInSelling : Bool
  mistakeTreatedAsBinding : Bool
  mistakeRectified : Bool
  sheriffSuspectsBidderUnableToPayDepositOrBalance : Bool
  sheriffRefusesBid : Bool
  sheriffProvisionallyAcceptsBid : Bool
  bidderSatisfiesAbilityToPayDepositAndBalance : Bool
  propertyImmediatelyReauctionedAfterRefusal : Bool
  deriving DecidableEq, Repr

def ValidForm21BidAndSheriffSafeguards2024
    (a : Form21BidAndSheriffSafeguards2024) : Bool :=
  (!a.propertyReauctionedAfterBidDispute || a.bidDisputeArises) &&
  (!a.mistakeTreatedAsBinding || !a.sheriffMistakeInSelling) &&
  (!a.mistakeRectified || a.sheriffMistakeInSelling) &&
  (!(a.sheriffRefusesBid || a.sheriffProvisionallyAcceptsBid) ||
    a.sheriffSuspectsBidderUnableToPayDepositOrBalance) &&
  !(a.sheriffRefusesBid && a.sheriffProvisionallyAcceptsBid) &&
  (!a.bidderSatisfiesAbilityToPayDepositAndBalance ||
    a.sheriffProvisionallyAcceptsBid) &&
  (!a.propertyImmediatelyReauctionedAfterRefusal || a.sheriffRefusesBid)

def form21BidAndSheriffSafeguardsNeutralFixture :
    Form21BidAndSheriffSafeguards2024 :=
  { bidDisputeArises := false
    propertyReauctionedAfterBidDispute := false
    sheriffMistakeInSelling := false
    mistakeTreatedAsBinding := false
    mistakeRectified := false
    sheriffSuspectsBidderUnableToPayDepositOrBalance := false
    sheriffRefusesBid := false
    sheriffProvisionallyAcceptsBid := false
    bidderSatisfiesAbilityToPayDepositAndBalance := false
    propertyImmediatelyReauctionedAfterRefusal := false }

theorem form21_bid_and_sheriff_safeguards_accepts_no_dispute_or_mistake :
    ValidForm21BidAndSheriffSafeguards2024
      form21BidAndSheriffSafeguardsNeutralFixture = true := by decide

theorem form21_bid_dispute_does_not_compel_reauction :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        bidDisputeArises := true } = true := by decide

theorem form21_bid_dispute_allows_reauction :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        bidDisputeArises := true
        propertyReauctionedAfterBidDispute := true } = true := by decide

theorem form21_reauction_after_bid_dispute_requires_dispute :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        propertyReauctionedAfterBidDispute := true } = false := by decide

theorem form21_sheriff_mistake_is_not_binding :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffMistakeInSelling := true
        mistakeTreatedAsBinding := true } = false := by decide

theorem form21_sheriff_mistake_may_be_rectified :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffMistakeInSelling := true
        mistakeRectified := true } = true := by decide

theorem form21_rectification_requires_sheriff_mistake :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        mistakeRectified := true } = false := by decide

theorem form21_sheriff_may_provisionally_accept_suspect_bid :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffSuspectsBidderUnableToPayDepositOrBalance := true
        sheriffProvisionallyAcceptsBid := true } = true := by decide

theorem form21_provisional_acceptance_requires_sheriff_suspicion :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffProvisionallyAcceptsBid := true } = false := by decide

theorem form21_refusal_requires_sheriff_suspicion :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffRefusesBid := true } = false := by decide

theorem form21_sheriff_may_refuse_suspect_bid_and_reauction :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffSuspectsBidderUnableToPayDepositOrBalance := true
        sheriffRefusesBid := true
        propertyImmediatelyReauctionedAfterRefusal := true } = true := by decide

theorem form21_refused_bid_may_not_be_both_refused_and_provisionally_accepted :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        sheriffSuspectsBidderUnableToPayDepositOrBalance := true
        sheriffRefusesBid := true
        sheriffProvisionallyAcceptsBid := true } = false := by decide

theorem form21_provisional_satisfaction_requires_provisional_acceptance :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        bidderSatisfiesAbilityToPayDepositAndBalance := true } = false := by decide

theorem form21_reauction_after_refusal_requires_refusal :
    ValidForm21BidAndSheriffSafeguards2024
      { form21BidAndSheriffSafeguardsNeutralFixture with
        propertyImmediatelyReauctionedAfterRefusal := true } = false := by decide


/-! ## Second Schedule instrument completion checks

These checks concern the printed contents of the historical Second Schedule
writs, bonds and certificates transcribed in GN R.3397/2023. They do not
validate jurisdictional prerequisites, the merits of provisional sentence,
or the legal effect of an order or foreign service. -/

structure SecondScheduleFormACompletion2026 where
  debtorIdentityAndAddressCompleted : Bool
  sheriffDistrictCompleted : Bool
  provisionalJudgmentDateAndReferenceCompleted : Bool
  principalAmountInterestAndTaxedCostsCompleted : Bool
  restitutionSecurityAllowanceIncluded : Bool
  paymentConditionalOnSufficientSecurityIncluded : Bool
  writReturnInstructionIncluded : Bool
  registrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormACompletion2026 (a : SecondScheduleFormACompletion2026) : Bool :=
  a.debtorIdentityAndAddressCompleted &&
  a.sheriffDistrictCompleted &&
  a.provisionalJudgmentDateAndReferenceCompleted &&
  a.principalAmountInterestAndTaxedCostsCompleted &&
  a.restitutionSecurityAllowanceIncluded &&
  a.paymentConditionalOnSufficientSecurityIncluded &&
  a.writReturnInstructionIncluded &&
  a.registrarAndAttorneyDetailsCompleted

def secondScheduleFormACompleteFixture : SecondScheduleFormACompletion2026 :=
  { debtorIdentityAndAddressCompleted := true
    sheriffDistrictCompleted := true
    provisionalJudgmentDateAndReferenceCompleted := true
    principalAmountInterestAndTaxedCostsCompleted := true
    restitutionSecurityAllowanceIncluded := true
    paymentConditionalOnSufficientSecurityIncluded := true
    writReturnInstructionIncluded := true
    registrarAndAttorneyDetailsCompleted := true }

theorem second_schedule_form_a_accepts_complete_provisional_sentence_writ :
    ValidSecondScheduleFormACompletion2026 secondScheduleFormACompleteFixture = true := by decide

theorem second_schedule_form_a_rejects_missing_restitution_security_condition :
    ValidSecondScheduleFormACompletion2026
      { secondScheduleFormACompleteFixture with
        paymentConditionalOnSufficientSecurityIncluded := false } = false := by decide

structure SecondScheduleFormBCompletion2026 where
  immovablePropertyDescriptionCompleted : Bool
  specialExecutableOrderAndDateCompleted : Bool
  sheriffDistrictCompleted : Bool
  principalAmountInterestAndCostsCompleted : Bool
  restitutionSecurityAllowanceIncluded : Bool
  paymentConditionalOnSufficientSecurityIncluded : Bool
  writReturnInstructionIncluded : Bool
  registrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormBCompletion2026 (a : SecondScheduleFormBCompletion2026) : Bool :=
  a.immovablePropertyDescriptionCompleted &&
  a.specialExecutableOrderAndDateCompleted &&
  a.sheriffDistrictCompleted &&
  a.principalAmountInterestAndCostsCompleted &&
  a.restitutionSecurityAllowanceIncluded &&
  a.paymentConditionalOnSufficientSecurityIncluded &&
  a.writReturnInstructionIncluded &&
  a.registrarAndAttorneyDetailsCompleted

def secondScheduleFormBCompleteFixture : SecondScheduleFormBCompletion2026 :=
  { immovablePropertyDescriptionCompleted := true
    specialExecutableOrderAndDateCompleted := true
    sheriffDistrictCompleted := true
    principalAmountInterestAndCostsCompleted := true
    restitutionSecurityAllowanceIncluded := true
    paymentConditionalOnSufficientSecurityIncluded := true
    writReturnInstructionIncluded := true
    registrarAndAttorneyDetailsCompleted := true }

theorem second_schedule_form_b_accepts_complete_immovable_writ :
    ValidSecondScheduleFormBCompletion2026 secondScheduleFormBCompleteFixture = true := by decide

theorem second_schedule_form_b_rejects_missing_special_executable_order :
    ValidSecondScheduleFormBCompletion2026
      { secondScheduleFormBCompleteFixture with
        specialExecutableOrderAndDateCompleted := false } = false := by decide

structure SecondScheduleFormCDeRestituendoBond2026 where
  provisionalJudgmentAndLevyDetailsCompleted : Bool
  amountSecuredForRestitutionCompleted : Bool
  principalSuretyAndDefendantIdentified : Bool
  reversalRestitutionConditionIncluded : Bool
  nullityOnConfirmationOrNoAppearanceConditionIncluded : Bool
  appearanceDeadlineMonths : Nat
  bondDateAndWitnessesCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormCDeRestituendoBond2026
    (a : SecondScheduleFormCDeRestituendoBond2026) : Bool :=
  a.provisionalJudgmentAndLevyDetailsCompleted &&
  a.amountSecuredForRestitutionCompleted &&
  a.principalSuretyAndDefendantIdentified &&
  a.reversalRestitutionConditionIncluded &&
  a.nullityOnConfirmationOrNoAppearanceConditionIncluded &&
  decide (a.appearanceDeadlineMonths = 2) &&
  a.bondDateAndWitnessesCompleted

def secondScheduleFormCCompleteFixture : SecondScheduleFormCDeRestituendoBond2026 :=
  { provisionalJudgmentAndLevyDetailsCompleted := true
    amountSecuredForRestitutionCompleted := true
    principalSuretyAndDefendantIdentified := true
    reversalRestitutionConditionIncluded := true
    nullityOnConfirmationOrNoAppearanceConditionIncluded := true
    appearanceDeadlineMonths := 2
    bondDateAndWitnessesCompleted := true }

theorem second_schedule_form_c_accepts_two_month_appearance_condition :
    ValidSecondScheduleFormCDeRestituendoBond2026 secondScheduleFormCCompleteFixture = true := by decide

theorem second_schedule_form_c_rejects_wrong_appearance_period :
    ValidSecondScheduleFormCDeRestituendoBond2026
      { secondScheduleFormCCompleteFixture with appearanceDeadlineMonths := 3 } = false := by decide

theorem second_schedule_form_c_rejects_missing_reversal_condition :
    ValidSecondScheduleFormCDeRestituendoBond2026
      { secondScheduleFormCCompleteFixture with
        reversalRestitutionConditionIncluded := false } = false := by decide

structure SecondScheduleFormEjectmentWrit2026 where
  orderCourtAndDateCompleted : Bool
  plaintiffAndDefendantIdentityAndAddressesCompleted : Bool
  premisesDescriptionCompleted : Bool
  ejectmentOfDefendantAndPersonsClaimingThroughIncluded : Bool
  peaceableEntryDirectionIncluded : Bool
  dateRegistrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormEjectmentWrit2026 (a : SecondScheduleFormEjectmentWrit2026) : Bool :=
  a.orderCourtAndDateCompleted &&
  a.plaintiffAndDefendantIdentityAndAddressesCompleted &&
  a.premisesDescriptionCompleted &&
  a.ejectmentOfDefendantAndPersonsClaimingThroughIncluded &&
  a.peaceableEntryDirectionIncluded &&
  a.dateRegistrarAndAttorneyDetailsCompleted

def secondScheduleFormEjectmentCompleteFixture : SecondScheduleFormEjectmentWrit2026 :=
  { orderCourtAndDateCompleted := true
    plaintiffAndDefendantIdentityAndAddressesCompleted := true
    premisesDescriptionCompleted := true
    ejectmentOfDefendantAndPersonsClaimingThroughIncluded := true
    peaceableEntryDirectionIncluded := true
    dateRegistrarAndAttorneyDetailsCompleted := true }

theorem second_schedule_form_e_accepts_complete_ejectment_writ :
    ValidSecondScheduleFormEjectmentWrit2026 secondScheduleFormEjectmentCompleteFixture = true := by decide

theorem second_schedule_form_e_rejects_missing_premises :
    ValidSecondScheduleFormEjectmentWrit2026
      { secondScheduleFormEjectmentCompleteFixture with premisesDescriptionCompleted := false } = false := by decide

structure SecondScheduleFormFContemptCommitment2026 where
  underlyingOrderAndDateCompleted : Bool
  contemptDecreeAndOmissionParticularsCompleted : Bool
  respondentIdentityAndProvinceCompleted : Bool
  detentionPeriodCompleted : Bool
  certifiedWritAndPrisonCustodyInstructionsIncluded : Bool
  returnWritInstructionIncluded : Bool
  registrarAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormFContemptCommitment2026
    (a : SecondScheduleFormFContemptCommitment2026) : Bool :=
  a.underlyingOrderAndDateCompleted &&
  a.contemptDecreeAndOmissionParticularsCompleted &&
  a.respondentIdentityAndProvinceCompleted &&
  a.detentionPeriodCompleted &&
  a.certifiedWritAndPrisonCustodyInstructionsIncluded &&
  a.returnWritInstructionIncluded &&
  a.registrarAndAttorneyDetailsCompleted

def secondScheduleFormFCompleteFixture : SecondScheduleFormFContemptCommitment2026 :=
  { underlyingOrderAndDateCompleted := true
    contemptDecreeAndOmissionParticularsCompleted := true
    respondentIdentityAndProvinceCompleted := true
    detentionPeriodCompleted := true
    certifiedWritAndPrisonCustodyInstructionsIncluded := true
    returnWritInstructionIncluded := true
    registrarAndAttorneyDetailsCompleted := true }

theorem second_schedule_form_f_accepts_complete_commitment_writ :
    ValidSecondScheduleFormFContemptCommitment2026 secondScheduleFormFCompleteFixture = true := by decide

theorem second_schedule_form_f_rejects_missing_contempt_omission :
    ValidSecondScheduleFormFContemptCommitment2026
      { secondScheduleFormFCompleteFixture with
        contemptDecreeAndOmissionParticularsCompleted := false } = false := by decide

structure SecondScheduleFormHAttachmentJurisdiction2026 where
  courtOrderAndDateCompleted : Bool
  propertyAndCurrentLocationCompleted : Bool
  respondentIdentityAndAddressCompleted : Bool
  causeOfActionCompleted : Bool
  attachmentForJurisdictionDirectionIncluded : Bool
  writReturnInstructionIncluded : Bool
  warningThatOrderAloneIsInsufficientIncluded : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormHAttachmentJurisdiction2026
    (a : SecondScheduleFormHAttachmentJurisdiction2026) : Bool :=
  a.courtOrderAndDateCompleted &&
  a.propertyAndCurrentLocationCompleted &&
  a.respondentIdentityAndAddressCompleted &&
  a.causeOfActionCompleted &&
  a.attachmentForJurisdictionDirectionIncluded &&
  a.writReturnInstructionIncluded &&
  a.warningThatOrderAloneIsInsufficientIncluded

def secondScheduleFormHCompleteFixture : SecondScheduleFormHAttachmentJurisdiction2026 :=
  { courtOrderAndDateCompleted := true
    propertyAndCurrentLocationCompleted := true
    respondentIdentityAndAddressCompleted := true
    causeOfActionCompleted := true
    attachmentForJurisdictionDirectionIncluded := true
    writReturnInstructionIncluded := true
    warningThatOrderAloneIsInsufficientIncluded := true }

theorem second_schedule_form_h_accepts_attachment_writ :
    ValidSecondScheduleFormHAttachmentJurisdiction2026 secondScheduleFormHCompleteFixture = true := by decide

theorem second_schedule_form_h_rejects_missing_writ_warning :
    ValidSecondScheduleFormHAttachmentJurisdiction2026
      { secondScheduleFormHCompleteFixture with
        warningThatOrderAloneIsInsufficientIncluded := false } = false := by decide

structure SecondScheduleFormIAuthentication2026 where
  registrarIdentityAndDivisionCompleted : Bool
  notaryOrAttorneyIdentityCompleted : Bool
  annexedDocumentMarkedA : Bool
  professionalStatusAndSignatureCertified : Bool
  datePlaceSealAndRegistrarSignatureCompleted : Bool
  commissionerForOathsQualificationApplies : Bool
  commissionerForOathsClauseIncludedWhenApplicable : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormIAuthentication2026
    (a : SecondScheduleFormIAuthentication2026) : Bool :=
  a.registrarIdentityAndDivisionCompleted &&
  a.notaryOrAttorneyIdentityCompleted &&
  a.annexedDocumentMarkedA &&
  a.professionalStatusAndSignatureCertified &&
  a.datePlaceSealAndRegistrarSignatureCompleted &&
  (!a.commissionerForOathsQualificationApplies ||
    a.commissionerForOathsClauseIncludedWhenApplicable)

def secondScheduleFormICompleteFixture : SecondScheduleFormIAuthentication2026 :=
  { registrarIdentityAndDivisionCompleted := true
    notaryOrAttorneyIdentityCompleted := true
    annexedDocumentMarkedA := true
    professionalStatusAndSignatureCertified := true
    datePlaceSealAndRegistrarSignatureCompleted := true
    commissionerForOathsQualificationApplies := false
    commissionerForOathsClauseIncludedWhenApplicable := false }

theorem second_schedule_form_i_accepts_authentication_certificate :
    ValidSecondScheduleFormIAuthentication2026 secondScheduleFormICompleteFixture = true := by decide

theorem second_schedule_form_i_requires_commissioner_clause_when_applicable :
    ValidSecondScheduleFormIAuthentication2026
      { secondScheduleFormICompleteFixture with
        commissionerForOathsQualificationApplies := true } = false := by decide

theorem second_schedule_form_i_accepts_commissioner_clause_when_applicable :
    ValidSecondScheduleFormIAuthentication2026
      { secondScheduleFormICompleteFixture with
        commissionerForOathsQualificationApplies := true
        commissionerForOathsClauseIncludedWhenApplicable := true } = true := by decide

structure SecondScheduleFormJForeignServiceCertificate2026 where
  originalRequestAndOriginatingAuthorityIdentified : Bool
  originatingProcessAttached : Bool
  proofOfServiceAndVerificationCertificateAttached : Bool
  complianceWithDivisionPracticeCertified : Bool
  taxingOfficerCertifiedServiceCostCompleted : Bool
  registrarDatePlaceSealAndSignatureCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormJForeignServiceCertificate2026
    (a : SecondScheduleFormJForeignServiceCertificate2026) : Bool :=
  a.originalRequestAndOriginatingAuthorityIdentified &&
  a.originatingProcessAttached &&
  a.proofOfServiceAndVerificationCertificateAttached &&
  a.complianceWithDivisionPracticeCertified &&
  a.taxingOfficerCertifiedServiceCostCompleted &&
  a.registrarDatePlaceSealAndSignatureCompleted

def secondScheduleFormJCompleteFixture : SecondScheduleFormJForeignServiceCertificate2026 :=
  { originalRequestAndOriginatingAuthorityIdentified := true
    originatingProcessAttached := true
    proofOfServiceAndVerificationCertificateAttached := true
    complianceWithDivisionPracticeCertified := true
    taxingOfficerCertifiedServiceCostCompleted := true
    registrarDatePlaceSealAndSignatureCompleted := true }

theorem second_schedule_form_j_accepts_complete_foreign_service_certificate :
    ValidSecondScheduleFormJForeignServiceCertificate2026 secondScheduleFormJCompleteFixture = true := by decide

theorem second_schedule_form_j_rejects_missing_proof_of_service :
    ValidSecondScheduleFormJForeignServiceCertificate2026
      { secondScheduleFormJCompleteFixture with
        proofOfServiceAndVerificationCertificateAttached := false } = false := by decide


/-! ## Civil process forms 1, 3, 7 and 8 — GN R.3397/2023

These predicates check the printed content of edictal citation, provisional
sentence, third-party and alleged-partner forms. Variable notice periods are
not replaced with guessed numbers. -/

structure Form1EdictalCitationCompletion2026 where
  defendantIdentityAndFormerAddressCompleted : Bool
  presentWhereaboutsUnknownStatementIncluded : Bool
  summonsAndClaimParticularsCompleted : Bool
  publicationResponsePeriodDays : Nat
  registrarAndPlaintiffAttorneyDetailsCompleted : Bool
  defaultJudgmentWarningIncluded : Bool
  addressForServiceCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm1EdictalCitationCompletion2026 (a : Form1EdictalCitationCompletion2026) : Bool :=
  a.defendantIdentityAndFormerAddressCompleted &&
  a.presentWhereaboutsUnknownStatementIncluded &&
  a.summonsAndClaimParticularsCompleted &&
  decide (0 < a.publicationResponsePeriodDays) &&
  a.registrarAndPlaintiffAttorneyDetailsCompleted &&
  a.defaultJudgmentWarningIncluded &&
  a.addressForServiceCompleted

def form1EdictalCitationCompleteFixture : Form1EdictalCitationCompletion2026 :=
  { defendantIdentityAndFormerAddressCompleted := true
    presentWhereaboutsUnknownStatementIncluded := true
    summonsAndClaimParticularsCompleted := true
    publicationResponsePeriodDays := 1
    registrarAndPlaintiffAttorneyDetailsCompleted := true
    defaultJudgmentWarningIncluded := true
    addressForServiceCompleted := true }

theorem form1_edictal_citation_accepts_populated_publication_period :
    ValidForm1EdictalCitationCompletion2026 form1EdictalCitationCompleteFixture = true := by decide

theorem form1_edictal_citation_rejects_unstated_publication_period :
    ValidForm1EdictalCitationCompletion2026
      { form1EdictalCitationCompleteFixture with publicationResponsePeriodDays := 0 } = false := by decide

theorem form1_edictal_citation_rejects_missing_unknown_whereabouts_statement :
    ValidForm1EdictalCitationCompletion2026
      { form1EdictalCitationCompleteFixture with
        presentWhereaboutsUnknownStatementIncluded := false } = false := by decide

structure Form3ProvisionalSentenceSummonsCompletion2026 where
  plaintiffAndDefendantDetailsCompleted : Bool
  principalAmountInterestRateAndStartDateCompleted : Bool
  causeOfActionAndSupportingInstrumentAnnexed : Bool
  immediatePaymentDemandIncluded : Bool
  hearingCourtDateAndTimeCompleted : Bool
  affidavitDeadlineAndDefenceGroundInstructionsIncluded : Bool
  signatureAndAgentAuthorityChallengeInstructionsIncluded : Bool
  provisionalSentenceAndExecutionWarningIncluded : Bool
  restitutionSecurityRightIncluded : Bool
  sheriffServiceAndReturnInstructionIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm3ProvisionalSentenceSummonsCompletion2026
    (a : Form3ProvisionalSentenceSummonsCompletion2026) : Bool :=
  a.plaintiffAndDefendantDetailsCompleted &&
  a.principalAmountInterestRateAndStartDateCompleted &&
  a.causeOfActionAndSupportingInstrumentAnnexed &&
  a.immediatePaymentDemandIncluded &&
  a.hearingCourtDateAndTimeCompleted &&
  a.affidavitDeadlineAndDefenceGroundInstructionsIncluded &&
  a.signatureAndAgentAuthorityChallengeInstructionsIncluded &&
  a.provisionalSentenceAndExecutionWarningIncluded &&
  a.restitutionSecurityRightIncluded &&
  a.sheriffServiceAndReturnInstructionIncluded

def form3ProvisionalSentenceSummonsCompleteFixture : Form3ProvisionalSentenceSummonsCompletion2026 :=
  { plaintiffAndDefendantDetailsCompleted := true
    principalAmountInterestRateAndStartDateCompleted := true
    causeOfActionAndSupportingInstrumentAnnexed := true
    immediatePaymentDemandIncluded := true
    hearingCourtDateAndTimeCompleted := true
    affidavitDeadlineAndDefenceGroundInstructionsIncluded := true
    signatureAndAgentAuthorityChallengeInstructionsIncluded := true
    provisionalSentenceAndExecutionWarningIncluded := true
    restitutionSecurityRightIncluded := true
    sheriffServiceAndReturnInstructionIncluded := true }

theorem form3_provisional_sentence_summons_accepts_complete_claim_and_hearing :
    ValidForm3ProvisionalSentenceSummonsCompletion2026
      form3ProvisionalSentenceSummonsCompleteFixture = true := by decide

theorem form3_provisional_sentence_summons_rejects_missing_supporting_instrument :
    ValidForm3ProvisionalSentenceSummonsCompletion2026
      { form3ProvisionalSentenceSummonsCompleteFixture with
        causeOfActionAndSupportingInstrumentAnnexed := false } = false := by decide

theorem form3_provisional_sentence_summons_rejects_missing_restitution_security_right :
    ValidForm3ProvisionalSentenceSummonsCompletion2026
      { form3ProvisionalSentenceSummonsCompleteFixture with
        restitutionSecurityRightIncluded := false } = false := by decide

structure Form7ThirdPartyNoticeCompletion2026 where
  plaintiffDefendantAndThirdPartyIdentified : Bool
  summonsCopyServed : Bool
  contributionIndemnityOrOtherGroundsAnnexed : Bool
  noticeToDefendPeriodDays : Nat
  writtenNoticeAndRegistrarFilingRequired : Bool
  serviceAddressIsNeitherPostOfficeBoxNorPosteRestante : Bool
  twentyDayPleaPeriodAfterNotice : Nat
  pleaRoutesAndServiceDetailsIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm7ThirdPartyNoticeCompletion2026 (a : Form7ThirdPartyNoticeCompletion2026) : Bool :=
  a.plaintiffDefendantAndThirdPartyIdentified &&
  a.summonsCopyServed &&
  a.contributionIndemnityOrOtherGroundsAnnexed &&
  decide (0 < a.noticeToDefendPeriodDays) &&
  a.writtenNoticeAndRegistrarFilingRequired &&
  a.serviceAddressIsNeitherPostOfficeBoxNorPosteRestante &&
  decide (a.twentyDayPleaPeriodAfterNotice = 20) &&
  a.pleaRoutesAndServiceDetailsIncluded

def form7ThirdPartyNoticeCompleteFixture : Form7ThirdPartyNoticeCompletion2026 :=
  { plaintiffDefendantAndThirdPartyIdentified := true
    summonsCopyServed := true
    contributionIndemnityOrOtherGroundsAnnexed := true
    noticeToDefendPeriodDays := 1
    writtenNoticeAndRegistrarFilingRequired := true
    serviceAddressIsNeitherPostOfficeBoxNorPosteRestante := true
    twentyDayPleaPeriodAfterNotice := 20
    pleaRoutesAndServiceDetailsIncluded := true }

theorem form7_third_party_notice_accepts_populated_periods :
    ValidForm7ThirdPartyNoticeCompletion2026 form7ThirdPartyNoticeCompleteFixture = true := by decide

theorem form7_third_party_notice_rejects_missing_annexed_grounds :
    ValidForm7ThirdPartyNoticeCompletion2026
      { form7ThirdPartyNoticeCompleteFixture with
        contributionIndemnityOrOtherGroundsAnnexed := false } = false := by decide

theorem form7_third_party_notice_rejects_non_twenty_day_plea_period :
    ValidForm7ThirdPartyNoticeCompletion2026
      { form7ThirdPartyNoticeCompleteFixture with twentyDayPleaPeriodAfterNotice := 19 } = false := by decide

theorem form7_third_party_notice_rejects_invalid_service_address :
    ValidForm7ThirdPartyNoticeCompletion2026
      { form7ThirdPartyNoticeCompleteFixture with
        serviceAddressIsNeitherPostOfficeBoxNorPosteRestante := false } = false := by decide

structure Form8AllegedPartnerNoticeCompletion2026 where
  allegedPartnerAndPartnershipPeriodIdentified : Bool
  underlyingActionAndClaimIdentified : Bool
  tenDayNoticePeriod : Nat
  filingAndServiceOnPlaintiffRequired : Bool
  serviceAddressIsNeitherPostOfficeBoxNorPosteRestante : Bool
  summonsCopyServiceOnNoticeIncluded : Bool
  pleaAndIssuesToBeDisputedExplained : Bool
  defaultAndExecutionConsequencesIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm8AllegedPartnerNoticeCompletion2026
    (a : Form8AllegedPartnerNoticeCompletion2026) : Bool :=
  a.allegedPartnerAndPartnershipPeriodIdentified &&
  a.underlyingActionAndClaimIdentified &&
  decide (a.tenDayNoticePeriod = 10) &&
  a.filingAndServiceOnPlaintiffRequired &&
  a.serviceAddressIsNeitherPostOfficeBoxNorPosteRestante &&
  a.summonsCopyServiceOnNoticeIncluded &&
  a.pleaAndIssuesToBeDisputedExplained &&
  a.defaultAndExecutionConsequencesIncluded

def form8AllegedPartnerNoticeCompleteFixture : Form8AllegedPartnerNoticeCompletion2026 :=
  { allegedPartnerAndPartnershipPeriodIdentified := true
    underlyingActionAndClaimIdentified := true
    tenDayNoticePeriod := 10
    filingAndServiceOnPlaintiffRequired := true
    serviceAddressIsNeitherPostOfficeBoxNorPosteRestante := true
    summonsCopyServiceOnNoticeIncluded := true
    pleaAndIssuesToBeDisputedExplained := true
    defaultAndExecutionConsequencesIncluded := true }

theorem form8_alleged_partner_notice_accepts_ten_day_period :
    ValidForm8AllegedPartnerNoticeCompletion2026 form8AllegedPartnerNoticeCompleteFixture = true := by decide

theorem form8_alleged_partner_notice_rejects_wrong_notice_period :
    ValidForm8AllegedPartnerNoticeCompletion2026
      { form8AllegedPartnerNoticeCompleteFixture with tenDayNoticePeriod := 11 } = false := by decide

theorem form8_alleged_partner_notice_rejects_invalid_service_address :
    ValidForm8AllegedPartnerNoticeCompletion2026
      { form8AllegedPartnerNoticeCompleteFixture with
        serviceAddressIsNeitherPostOfficeBoxNorPosteRestante := false } = false := by decide

theorem form8_alleged_partner_notice_rejects_missing_consequence_warning :
    ValidForm8AllegedPartnerNoticeCompletion2026
      { form8AllegedPartnerNoticeCompleteFixture with
        defaultAndExecutionConsequencesIncluded := false } = false := by decide


/-! ## Second Schedule Form D — certificate of ownership and encumbrances

The body is transcribed from a SAFLII-hosted reproduction. The Department-linked
4 July 2025 consolidation lists the Form D title but omits its body. Authoritative
body/current-use verification remains open. This is a document-completion
predicate only; it does not establish current suitability or replace a current deeds-office search. -/

structure SecondScheduleFormDOwnershipCertificate2026 where
  saleInExecutionAndCaseIdentityCompleted : Bool
  registrarOfDeedsAndProvinceCompleted : Bool
  registeredOwnerAndFarmDescriptionCompleted : Bool
  districtAndExtentCompleted : Bool
  deedOfTransferNumberAndRegistrationDateCompleted : Bool
  encumbrancesOrExpressNoneStatementCompleted : Bool
  encumbrancesExist : Bool
  encumbranceDetailsCompleted : Bool
  groupAreasStatusCompleted : Bool
  searchFeeCompleted : Bool
  dateAndRegistrarSignatureCompleted : Bool
  deriving DecidableEq, Repr

def ValidSecondScheduleFormDOwnershipCertificate2026
    (a : SecondScheduleFormDOwnershipCertificate2026) : Bool :=
  a.saleInExecutionAndCaseIdentityCompleted &&
  a.registrarOfDeedsAndProvinceCompleted &&
  a.registeredOwnerAndFarmDescriptionCompleted &&
  a.districtAndExtentCompleted &&
  a.deedOfTransferNumberAndRegistrationDateCompleted &&
  a.encumbrancesOrExpressNoneStatementCompleted &&
  (!a.encumbrancesExist || a.encumbranceDetailsCompleted) &&
  a.groupAreasStatusCompleted &&
  a.searchFeeCompleted &&
  a.dateAndRegistrarSignatureCompleted

def secondScheduleFormDOwnershipCertificateCompleteFixture : SecondScheduleFormDOwnershipCertificate2026 :=
  { saleInExecutionAndCaseIdentityCompleted := true
    registrarOfDeedsAndProvinceCompleted := true
    registeredOwnerAndFarmDescriptionCompleted := true
    districtAndExtentCompleted := true
    deedOfTransferNumberAndRegistrationDateCompleted := true
    encumbrancesOrExpressNoneStatementCompleted := true
    encumbrancesExist := false
    encumbranceDetailsCompleted := false
    groupAreasStatusCompleted := true
    searchFeeCompleted := true
    dateAndRegistrarSignatureCompleted := true }

theorem second_schedule_form_d_accepts_complete_ownership_certificate :
    ValidSecondScheduleFormDOwnershipCertificate2026
      secondScheduleFormDOwnershipCertificateCompleteFixture = true := by decide

theorem second_schedule_form_d_rejects_missing_encumbrance_account :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        encumbrancesOrExpressNoneStatementCompleted := false } = false := by decide

theorem second_schedule_form_d_accepts_no_encumbrances_without_separate_list :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        encumbrancesExist := false
        encumbranceDetailsCompleted := false } = true := by decide

theorem second_schedule_form_d_requires_details_when_encumbrances_exist :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        encumbrancesExist := true
        encumbranceDetailsCompleted := false } = false := by decide

theorem second_schedule_form_d_accepts_listed_encumbrances :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        encumbrancesExist := true
        encumbranceDetailsCompleted := true } = true := by decide

theorem second_schedule_form_d_rejects_missing_deed_registration_details :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        deedOfTransferNumberAndRegistrationDateCompleted := false } = false := by decide

theorem second_schedule_form_d_rejects_missing_group_areas_status :
    ValidSecondScheduleFormDOwnershipCertificate2026
      { secondScheduleFormDOwnershipCertificateCompleteFixture with
        groupAreasStatusCompleted := false } = false := by decide


/-! ## Form 21 — typed financial and conditional amount fields

Amounts are represented in integer cents; percentage/rate fields use explicit
integer units. The source leaves the guarantee-delivery period blank, so the
model requires a populated positive value but does not prescribe one. It does
not impose a rounding rule for calculating ten per cent of the purchase price:
the Gazette does not state one. -/

structure Form21TypedFinancialTerms2024 where
  purchasePriceCents : Nat
  depositPaidCents : Nat
  depositPercentage : Nat
  guaranteeDeliveryPeriodDays : Nat
  municipalChargesCents : Option Nat
  bodyCorporateOrAssociationLeviesApplicable : Bool
  bodyCorporateOrAssociationLeviesCents : Option Nat
  transferCostsCents : Nat
  purchaserAlreadyInPossession : Bool
  occupationalRentalCentsPerMonth : Option Nat
  occupationStartDate : Option GregorianDate
  transferDelayedByPurchaser : Bool
  delayInterestBasisPointsPerAnnum : Option Nat
  deriving DecidableEq, Repr

def ValidForm21TypedFinancialTerms2024
    (a : Form21TypedFinancialTerms2024) : Bool :=
  decide (0 < a.purchasePriceCents) &&
  decide (0 < a.depositPaidCents) &&
  decide (a.depositPercentage = 10) &&
  decide (0 < a.guaranteeDeliveryPeriodDays) &&
  a.municipalChargesCents.isSome &&
  (!a.bodyCorporateOrAssociationLeviesApplicable ||
    a.bodyCorporateOrAssociationLeviesCents.isSome) &&
  decide (0 < a.transferCostsCents) &&
  (!a.purchaserAlreadyInPossession ||
    (a.occupationalRentalCentsPerMonth.isSome &&
      (match a.occupationStartDate with
       | some date => validGregorianDate date
       | none => false))) &&
  (!a.transferDelayedByPurchaser ||
    a.delayInterestBasisPointsPerAnnum.isSome)

def form21TypedFinancialTermsCompleteFixture : Form21TypedFinancialTerms2024 :=
  { purchasePriceCents := 10000000
    depositPaidCents := 1000000
    depositPercentage := 10
    guaranteeDeliveryPeriodDays := 14
    municipalChargesCents := some 0
    bodyCorporateOrAssociationLeviesApplicable := false
    bodyCorporateOrAssociationLeviesCents := none
    transferCostsCents := 250000
    purchaserAlreadyInPossession := false
    occupationalRentalCentsPerMonth := none
    occupationStartDate := none
    transferDelayedByPurchaser := false
    delayInterestBasisPointsPerAnnum := none }

theorem form21_typed_financial_terms_accepts_completed_conditional_amounts :
    ValidForm21TypedFinancialTerms2024
      form21TypedFinancialTermsCompleteFixture = true := by decide

theorem form21_typed_financial_terms_accepts_zero_municipal_balance :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        municipalChargesCents := some 0 } = true := by decide

theorem form21_typed_financial_terms_requires_applicable_association_levy_amount :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        bodyCorporateOrAssociationLeviesApplicable := true
        bodyCorporateOrAssociationLeviesCents := none } = false := by decide

theorem form21_typed_financial_terms_requires_rental_if_already_in_possession :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalCentsPerMonth := none } = false := by decide

theorem form21_typed_financial_terms_requires_interest_if_purchaser_delays_transfer :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        transferDelayedByPurchaser := true
        delayInterestBasisPointsPerAnnum := none } = false := by decide

theorem form21_typed_financial_terms_rejects_zero_guarantee_period :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        guaranteeDeliveryPeriodDays := 0 } = false := by decide




theorem form21_typed_financial_terms_accepts_occupation_rental_and_start_date :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalCentsPerMonth := some 25000
        occupationStartDate := some
          ({ year := 2026, month := 12, day := 31 } : GregorianDate) } = true := by decide

theorem form21_typed_financial_terms_requires_occupation_start_date :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalCentsPerMonth := some 25000
        occupationStartDate := none } = false := by decide

theorem form21_typed_financial_terms_rejects_invalid_occupation_start_date :
    ValidForm21TypedFinancialTerms2024
      { form21TypedFinancialTermsCompleteFixture with
        purchaserAlreadyInPossession := true
        occupationalRentalCentsPerMonth := some 25000
        occupationStartDate := some
          ({ year := 2026, month := 2, day := 30 } : GregorianDate) } = false := by decide



/-! ## Form 21 — occupation, transfer, insurance and title event safeguards

These conditions are distinct from the typed monetary schema. The predicates
below model the prerequisites for possession/transfer and the conditional
insurance route, while preserving the sheriff's discretionary power to insure.
-/

inductive Form21TitleDescriptionBasis2024
  | titleDeedAndDiagram
  | sectionalPlan
  deriving DecidableEq, Repr

structure Form21TransferInsuranceTitleTerms2024 where
  purchaserTakesPossession : Bool
  conditionsOfSaleSigned : Bool
  depositPaid : Bool
  balanceSecuredUnderCondition7b : Bool
  riskAndProfitAllocatedToPurchaserOnPossession : Bool
  noPersonalOrVacantOccupationWarrantyAcknowledged : Bool
  wholePurchasePricePaid : Bool
  condition7Complied : Bool
  condition9Complied : Bool
  transferPassed : Bool
  sheriffDemandsImprovementsInsurance : Bool
  improvementsFullValueCents : Option Nat
  purchaserInsuresImprovements : Bool
  proofOfInsuranceGivenToSheriff : Bool
  insurancePolicyKeptInForceUntilTransferRegistered : Bool
  purchaserFailedToInsureAsDemanded : Bool
  sheriffEffectsInsurance : Bool
  insuranceCostChargedToPurchaser : Bool
  titleDescriptionBasis : Option Form21TitleDescriptionBasis2024
  servitudesAndEstablishmentConditionsIncluded : Bool
  noDeficiencyLiabilityDisclaimerIncluded : Bool
  deriving DecidableEq, Repr

def ValidForm21TransferInsuranceTitleTerms2024
    (a : Form21TransferInsuranceTitleTerms2024) : Bool :=
  (!a.purchaserTakesPossession ||
    (a.conditionsOfSaleSigned && a.depositPaid &&
      a.balanceSecuredUnderCondition7b &&
      a.riskAndProfitAllocatedToPurchaserOnPossession)) &&
  a.noPersonalOrVacantOccupationWarrantyAcknowledged &&
  (!a.transferPassed ||
    (a.condition9Complied &&
      (a.wholePurchasePricePaid || a.condition7Complied))) &&
  (!a.sheriffDemandsImprovementsInsurance ||
    (match a.improvementsFullValueCents with
     | some value => decide (0 < value)
     | none => false)) &&
  (!a.purchaserInsuresImprovements ||
    (a.sheriffDemandsImprovementsInsurance &&
      a.proofOfInsuranceGivenToSheriff &&
      a.insurancePolicyKeptInForceUntilTransferRegistered)) &&
  (!a.sheriffEffectsInsurance ||
    (a.sheriffDemandsImprovementsInsurance &&
      a.purchaserFailedToInsureAsDemanded &&
      a.insuranceCostChargedToPurchaser)) &&
  (!a.insuranceCostChargedToPurchaser || a.sheriffEffectsInsurance) &&
  a.titleDescriptionBasis.isSome &&
  a.servitudesAndEstablishmentConditionsIncluded &&
  a.noDeficiencyLiabilityDisclaimerIncluded

def form21TransferInsuranceTitleTermsCompleteFixture :
    Form21TransferInsuranceTitleTerms2024 :=
  { purchaserTakesPossession := false
    conditionsOfSaleSigned := true
    depositPaid := true
    balanceSecuredUnderCondition7b := true
    riskAndProfitAllocatedToPurchaserOnPossession := false
    noPersonalOrVacantOccupationWarrantyAcknowledged := true
    wholePurchasePricePaid := false
    condition7Complied := true
    condition9Complied := true
    transferPassed := true
    sheriffDemandsImprovementsInsurance := false
    improvementsFullValueCents := none
    purchaserInsuresImprovements := false
    proofOfInsuranceGivenToSheriff := false
    insurancePolicyKeptInForceUntilTransferRegistered := false
    purchaserFailedToInsureAsDemanded := false
    sheriffEffectsInsurance := false
    insuranceCostChargedToPurchaser := false
    titleDescriptionBasis := some .titleDeedAndDiagram
    servitudesAndEstablishmentConditionsIncluded := true
    noDeficiencyLiabilityDisclaimerIncluded := true }

theorem form21_transfer_insurance_title_accepts_complete_terms :
    ValidForm21TransferInsuranceTitleTerms2024
      form21TransferInsuranceTitleTermsCompleteFixture = true := by decide

theorem form21_possession_requires_signed_conditions :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        purchaserTakesPossession := true
        conditionsOfSaleSigned := false
        riskAndProfitAllocatedToPurchaserOnPossession := true } = false := by decide

theorem form21_possession_requires_deposit_and_balance_security :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        purchaserTakesPossession := true
        depositPaid := false
        riskAndProfitAllocatedToPurchaserOnPossession := true } = false := by decide

theorem form21_possession_requires_balance_security :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        purchaserTakesPossession := true
        balanceSecuredUnderCondition7b := false
        riskAndProfitAllocatedToPurchaserOnPossession := true } = false := by decide

theorem form21_possession_transfers_risk_and_profit_to_purchaser :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        purchaserTakesPossession := true
        riskAndProfitAllocatedToPurchaserOnPossession := true } = true := by decide

theorem form21_transfer_requires_condition9_compliance :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        condition9Complied := false } = false := by decide

theorem form21_transfer_requires_full_payment_or_conditions7_and9 :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        wholePurchasePricePaid := false
        condition7Complied := false } = false := by decide

theorem form21_transfer_after_full_payment_uses_condition9_route :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        wholePurchasePricePaid := true
        condition7Complied := false } = true := by decide

theorem form21_sheriff_insurance_demand_requires_full_value :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := none } = false := by decide

theorem form21_sheriff_insurance_demand_requires_positive_full_value :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 0 } = false := by decide

theorem form21_purchaser_insurance_requires_proof_and_continuity :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 100000
        purchaserInsuresImprovements := true
        proofOfInsuranceGivenToSheriff := false
        insurancePolicyKeptInForceUntilTransferRegistered := true } = false := by decide

theorem form21_purchaser_insurance_accepts_proof_and_continuity :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 100000
        purchaserInsuresImprovements := true
        proofOfInsuranceGivenToSheriff := true
        insurancePolicyKeptInForceUntilTransferRegistered := true } = true := by decide

theorem form21_sheriff_may_insure_after_purchaser_failure :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 100000
        purchaserFailedToInsureAsDemanded := true
        sheriffEffectsInsurance := true
        insuranceCostChargedToPurchaser := true } = true := by decide

theorem form21_sheriff_insurance_requires_purchaser_failure :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 100000
        sheriffEffectsInsurance := true
        insuranceCostChargedToPurchaser := true } = false := by decide

theorem form21_insurance_cost_is_for_purchaser_when_sheriff_insures :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        sheriffDemandsImprovementsInsurance := true
        improvementsFullValueCents := some 100000
        purchaserFailedToInsureAsDemanded := true
        sheriffEffectsInsurance := true
        insuranceCostChargedToPurchaser := true } = true := by decide

theorem form21_title_terms_require_title_deed_or_sectional_plan_basis :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        titleDescriptionBasis := none } = false := by decide

theorem form21_title_terms_require_servitudes_and_establishment_conditions :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        servitudesAndEstablishmentConditionsIncluded := false } = false := by decide

theorem form21_title_terms_require_no_deficiency_disclaimer :
    ValidForm21TransferInsuranceTitleTerms2024
      { form21TransferInsuranceTitleTermsCompleteFixture with
        noDeficiencyLiabilityDisclaimerIncluded := false } = false := by decide


/-! ## First Schedule Form 17 — Rule 43 notice and conditional respondent reply

The model distinguishes the always-present notice/annexure particulars from the
reply duties that arise only where the respondent intends to defend. The
ten-day period is reproduced as stated in the form; this predicate does not
calculate service dates or decide an extension. -/

structure Form17Rule43NoticeCompletion2026 where
  divisionAndPartiesIdentified : Bool
  applicantOrdersSoughtCompleted : Bool
  applicantStatementAnnexed : Bool
  tenDayReplyPeriodPrinted : Nat
  respondentIntendsToDefend : Bool
  replyFiledWithRegistrar : Bool
  replyFiledWithinTenDays : Bool
  rule6ServiceAddressProvided : Bool
  replyCopyServedOnApplicantOrAttorney : Bool
  replyAdmitsOrDeniesAllegations : Bool
  replyConciseDefenceSetOut : Bool
  dateApplicantAndAttorneyDetailsCompleted : Bool
  deriving DecidableEq, Repr

def ValidForm17Rule43NoticeCompletion2026
    (a : Form17Rule43NoticeCompletion2026) : Bool :=
  a.divisionAndPartiesIdentified &&
  a.applicantOrdersSoughtCompleted &&
  a.applicantStatementAnnexed &&
  decide (a.tenDayReplyPeriodPrinted = 10) &&
  (!a.respondentIntendsToDefend ||
    (a.replyFiledWithRegistrar && a.replyFiledWithinTenDays &&
      a.rule6ServiceAddressProvided &&
      a.replyCopyServedOnApplicantOrAttorney &&
      a.replyAdmitsOrDeniesAllegations &&
      a.replyConciseDefenceSetOut)) &&
  a.dateApplicantAndAttorneyDetailsCompleted

def form17Rule43NoticeCompleteFixture : Form17Rule43NoticeCompletion2026 :=
  { divisionAndPartiesIdentified := true
    applicantOrdersSoughtCompleted := true
    applicantStatementAnnexed := true
    tenDayReplyPeriodPrinted := 10
    respondentIntendsToDefend := true
    replyFiledWithRegistrar := true
    replyFiledWithinTenDays := true
    rule6ServiceAddressProvided := true
    replyCopyServedOnApplicantOrAttorney := true
    replyAdmitsOrDeniesAllegations := true
    replyConciseDefenceSetOut := true
    dateApplicantAndAttorneyDetailsCompleted := true }

theorem form17_rule43_notice_accepts_complete_notice_and_reply :
    ValidForm17Rule43NoticeCompletion2026 form17Rule43NoticeCompleteFixture = true := by decide

theorem form17_rule43_notice_rejects_wrong_ten_day_period :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with tenDayReplyPeriodPrinted := 11 } = false := by decide

theorem form17_rule43_reply_requires_filing_when_respondent_intends_to_defend :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with replyFiledWithRegistrar := false } = false := by decide

theorem form17_rule43_reply_requires_rule6_service_address :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with rule6ServiceAddressProvided := false } = false := by decide

theorem form17_rule43_reply_requires_service_on_applicant_or_attorney :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with
        replyCopyServedOnApplicantOrAttorney := false } = false := by decide

theorem form17_rule43_reply_requires_admissions_denials_and_concise_defence :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with
        replyAdmitsOrDeniesAllegations := false } = false := by decide

theorem form17_rule43_notice_accepts_no_reply_where_respondent_does_not_intend_to_defend :
    ValidForm17Rule43NoticeCompletion2026
      { form17Rule43NoticeCompleteFixture with
        respondentIntendsToDefend := false
        replyFiledWithRegistrar := false
        replyFiledWithinTenDays := false
        rule6ServiceAddressProvided := false
        replyCopyServedOnApplicantOrAttorney := false
        replyAdmitsOrDeniesAllegations := false
        replyConciseDefenceSetOut := false } = true := by decide



/-! ## First Schedule Form 26 — sequential inspection and taxation-opposition windows

GN R.107/2020 substituted the opposition period so that it runs for ten days
after expiry of the ten-day inspection period, not concurrently from receipt
of the notice. This event model preserves that sequence without asserting a
calendar-day calculation or a weekend/holiday adjustment. -/

structure Form26TaxationNoticeWorkflow2026 where
  billInspectionPeriodDays : Nat
  oppositionPeriodAfterInspectionDays : Nat
  inspectionPeriodExpired : Bool
  oppositionWindowOpenedAfterInspection : Bool
  noticeOfIntentionToOpposeFiled : Bool
  oppositionFiledWithinWindow : Bool
  opposedItemsListed : Bool
  briefObjectionReasonsIncluded : Bool
  oppositionPeriodExpired : Bool
  billSubmittedForTaxationWithoutFurtherNotice : Bool
  deriving DecidableEq, Repr

def ValidForm26TaxationNoticeWorkflow2026
    (a : Form26TaxationNoticeWorkflow2026) : Bool :=
  decide (a.billInspectionPeriodDays = 10) &&
  decide (a.oppositionPeriodAfterInspectionDays = 10) &&
  (!a.oppositionWindowOpenedAfterInspection || a.inspectionPeriodExpired) &&
  (!a.noticeOfIntentionToOpposeFiled ||
    (a.oppositionWindowOpenedAfterInspection &&
      a.oppositionFiledWithinWindow &&
      a.opposedItemsListed &&
      a.briefObjectionReasonsIncluded)) &&
  (!a.billSubmittedForTaxationWithoutFurtherNotice ||
    (a.inspectionPeriodExpired && a.oppositionPeriodExpired &&
      !a.noticeOfIntentionToOpposeFiled))

def form26TaxationNoticeWorkflowCompleteFixture : Form26TaxationNoticeWorkflow2026 :=
  { billInspectionPeriodDays := 10
    oppositionPeriodAfterInspectionDays := 10
    inspectionPeriodExpired := true
    oppositionWindowOpenedAfterInspection := true
    noticeOfIntentionToOpposeFiled := true
    oppositionFiledWithinWindow := true
    opposedItemsListed := true
    briefObjectionReasonsIncluded := true
    oppositionPeriodExpired := false
    billSubmittedForTaxationWithoutFurtherNotice := false }

theorem form26_taxation_workflow_accepts_opposition_after_inspection :
    ValidForm26TaxationNoticeWorkflow2026
      form26TaxationNoticeWorkflowCompleteFixture = true := by decide

theorem form26_taxation_workflow_rejects_opposition_window_before_inspection_expiry :
    ValidForm26TaxationNoticeWorkflow2026
      { form26TaxationNoticeWorkflowCompleteFixture with
        inspectionPeriodExpired := false } = false := by decide

theorem form26_taxation_workflow_rejects_opposition_without_items :
    ValidForm26TaxationNoticeWorkflow2026
      { form26TaxationNoticeWorkflowCompleteFixture with
        opposedItemsListed := false } = false := by decide

theorem form26_taxation_workflow_rejects_opposition_without_reasons :
    ValidForm26TaxationNoticeWorkflow2026
      { form26TaxationNoticeWorkflowCompleteFixture with
        briefObjectionReasonsIncluded := false } = false := by decide

theorem form26_taxation_workflow_accepts_pending_opposition_window :
    ValidForm26TaxationNoticeWorkflow2026
      { form26TaxationNoticeWorkflowCompleteFixture with
        noticeOfIntentionToOpposeFiled := false
        oppositionFiledWithinWindow := false
        opposedItemsListed := false
        briefObjectionReasonsIncluded := false
        oppositionPeriodExpired := false } = true := by decide

theorem form26_taxation_workflow_allows_taxation_after_expired_unopposed_window :
    ValidForm26TaxationNoticeWorkflow2026
      { form26TaxationNoticeWorkflowCompleteFixture with
        noticeOfIntentionToOpposeFiled := false
        oppositionFiledWithinWindow := false
        opposedItemsListed := false
        briefObjectionReasonsIncluded := false
        oppositionPeriodExpired := true
        billSubmittedForTaxationWithoutFurtherNotice := true } = true := by decide



/-! ## Form 26 — Rule 70(3B) date-resolved periods

Rule 70(3B)(b) excludes 16 December through 15 January, inclusive, from both
the inspection and opposition periods. The form's unqualified "days" use
Rule 1's default court-day unit. This resolver therefore combines the
Rule 1 court-day calendar with the Rule 70 year-end exclusion dates. -/

def rule70YearEndExcludedDatesForYear (year : Nat) : List GregorianDate :=
  ((List.range 15).map (fun dayOffset =>
    ({ year := year, month := 1, day := dayOffset + 1 } : GregorianDate))) ++
  ((List.range 16).map (fun dayOffset =>
    ({ year := year, month := 12, day := dayOffset + 16 } : GregorianDate)))

def rule70YearEndExcludedDates (startYear endYear : Nat) : List GregorianDate :=
  if endYear < startYear then []
  else
    (List.range (endYear - startYear + 1)).flatMap (fun offset =>
      rule70YearEndExcludedDatesForYear (startYear + offset))

def form26InspectionDeadlineSpec : DeadlineSpecification :=
  { authority := { number := 70 }
    requirement := { amount := 10, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := "receipt of Form 26 notice"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def form26OppositionDeadlineSpec : DeadlineSpecification :=
  { form26InspectionDeadlineSpec with
    triggerDescription := "expiry of the Form 26 inspection period" }

def resolveForm26Rule70Deadline (spec : DeadlineSpecification)
    (triggerDate : GregorianDate) : Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry spec triggerDate 60 .nextCourtDay 10
    (rule70YearEndExcludedDates triggerDate.year (triggerDate.year + 1))

theorem form26_unqualified_days_use_rule1_court_days :
    form26InspectionDeadlineSpec.requirement.unit = .courtDays := by
  rfl

theorem rule70_year_end_exclusion_includes_16_december_and_15_january :
    (rule70YearEndExcludedDates 2026 2027).contains
        { year := 2026, month := 12, day := 16 } &&
      (rule70YearEndExcludedDates 2026 2027).contains
        { year := 2027, month := 1, day := 15 } = true := by decide

theorem rule70_year_end_exclusion_does_not_include_15_december_or_16_january :
    (rule70YearEndExcludedDates 2026 2027).contains
        { year := 2026, month := 12, day := 15 } ||
      (rule70YearEndExcludedDates 2026 2027).contains
        { year := 2027, month := 1, day := 16 } = false := by decide

theorem form26_inspection_expiry_applies_rule1_and_rule70_exclusions :
    resolveForm26Rule70Deadline form26InspectionDeadlineSpec
      { year := 2026, month := 12, day := 10 } =
      some { year := 2027, month := 1, day := 26 } := by native_decide

theorem form26_opposition_expiry_is_ten_court_days_after_inspection_expiry :
    resolveForm26Rule70Deadline form26OppositionDeadlineSpec
      { year := 2027, month := 1, day := 26 } =
      some { year := 2027, month := 2, day := 9 } := by native_decide



/-! ## Form 17 — Rule 43 reply deadline resolved under Rule 1

The notice's unqualified ten-day reply period uses Rule 1's default court-day
unit. The trigger is receipt/service of the Form 17 notice; weekends and
South African public holidays are excluded by the shared deadline engine. -/

def form17ReplyDeadlineSpec : DeadlineSpecification :=
  { authority := { number := 43 }
    requirement := { amount := 10, unit := rule1DefaultDayUnit, startsAfterTrigger := true }
    triggerDescription := "receipt/service of Form 17 notice"
    excludedDays := []
    excludesPublicHolidays := true
    firstDayExcluded := true
    lastDayIncluded := true
    courtMayVary := false }

def resolveForm17ReplyDeadline (serviceDate : GregorianDate) :
    Option GregorianDate :=
  resolveSouthAfricanDeadlineExpiry form17ReplyDeadlineSpec serviceDate
    30 .nextCourtDay 10

theorem form17_unqualified_reply_days_use_rule1_court_days :
    form17ReplyDeadlineSpec.requirement.unit = .courtDays := by
  rfl

theorem form17_reply_deadline_from_10_december_2026_is_28_december_2026 :
    resolveForm17ReplyDeadline { year := 2026, month := 12, day := 10 } =
      some { year := 2026, month := 12, day := 28 } := by native_decide



/-! ## Integrated Form 17 / Rule 43 and Form 26 / Rule 70 workflows

These bridge predicates compose the already source-mapped form checks with
their governing Rule procedure and the shared date resolvers. They do not
replace the underlying Rule predicates or decide extensions/condonation.
Sources: Rule 43 and Form 17 (GN R.1318/2018, GG 42064, pp. 37–38);
Rule 70(3B)–(4) and Form 26 (GN R.107/2020, GG 43000, pp. 35–36).
-/

/-- A defended Form 17 reply must use the Rule 43 ten-court-day deadline
resolved from service. The no-defence route does not acquire a reply duty. -/
def Form17Rule43IntegratedWorkflowCompliant
    (form : Form17Rule43NoticeCompletion2026)
    (serviceDate : GregorianDate)
    (resolvedReplyDeadline : Option GregorianDate) : Prop :=
  ValidForm17Rule43NoticeCompletion2026 form = true ∧
  (form.respondentIntendsToDefend →
    resolveForm17ReplyDeadline serviceDate = resolvedReplyDeadline)

theorem form17_rule43_integrated_defended_route_resolves_service_deadline :
    Form17Rule43IntegratedWorkflowCompliant
      form17Rule43NoticeCompleteFixture
      { year := 2026, month := 12, day := 10 }
      (some { year := 2026, month := 12, day := 28 }) := by
  constructor
  · simp [ValidForm17Rule43NoticeCompletion2026,
      form17Rule43NoticeCompleteFixture]
  · intro _
    exact form17_reply_deadline_from_10_december_2026_is_28_december_2026

theorem form17_rule43_integrated_rejects_incorrect_resolved_deadline :
    ¬ Form17Rule43IntegratedWorkflowCompliant
      form17Rule43NoticeCompleteFixture
      { year := 2026, month := 12, day := 10 }
      (some { year := 2026, month := 12, day := 29 }) := by
  intro h
  have hdeadline := h.2 (by simp [form17Rule43NoticeCompleteFixture])
  rw [form17_reply_deadline_from_10_december_2026_is_28_december_2026] at hdeadline
  simp at hdeadline

theorem form17_rule43_integrated_no_defence_route_has_no_reply_deadline_duty :
    Form17Rule43IntegratedWorkflowCompliant
      { form17Rule43NoticeCompleteFixture with
        respondentIntendsToDefend := false
        replyFiledWithRegistrar := false
        replyFiledWithinTenDays := false
        rule6ServiceAddressProvided := false
        replyCopyServedOnApplicantOrAttorney := false
        replyAdmitsOrDeniesAllegations := false
        replyConciseDefenceSetOut := false }
      { year := 2026, month := 12, day := 10 }
      none := by
  simp [Form17Rule43IntegratedWorkflowCompliant,
    ValidForm17Rule43NoticeCompletion2026,
    form17Rule43NoticeCompleteFixture]

/-- Form 26's sequential notice workflow, Rule 70's taxing-master notice
requirements and Rule 70(3C)'s seasonal set-down restriction must agree on
whether opposition was delivered and on the applicable seasonal exception. -/
def Form26Rule70IntegratedWorkflowCompliant
    (form : Form26TaxationNoticeWorkflow2026)
    (procedure : Rule70TaxationNoticeProcedure)
    (dateContext : Rule70TaxationDateContext) : Prop :=
  ValidForm26TaxationNoticeWorkflow2026 form = true ∧
  Rule70TaxationNoticeProcedureCompliant procedure ∧
  (procedure.taxationToBeEnrolled →
    procedure.noticeSubstantiallyFollowsForm26) ∧
  (procedure.taxingMasterProceedsWithTaxation →
    (form.noticeOfIntentionToOpposeFiled ||
      (form.inspectionPeriodExpired && form.oppositionPeriodExpired))) ∧
  (dateContext.noNoticeOfIntentionToOppose ↔
    ¬ procedure.oppositionNoticeDelivered) ∧
  (dateContext.writtenConsentToAbsence ↔
    procedure.writtenConsentToTaxationInAbsence) ∧
  (dateContext.writOrPostWritBill ↔ procedure.writOrPostWritBill) ∧
  (procedure.taxationToBeEnrolled →
    rule70TaxationDatePermitted dateContext = true)

theorem form26_rule70_integrated_accepts_opposed_taxation_route :
    Form26Rule70IntegratedWorkflowCompliant
      form26TaxationNoticeWorkflowCompleteFixture
      rule70TaxationNoticeFixture
      { taxationDate := { year := 2026, month := 8, day := 31 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := false
        writtenConsentToAbsence := false
        writOrPostWritBill := false } := by
  simp [Form26Rule70IntegratedWorkflowCompliant,
    ValidForm26TaxationNoticeWorkflow2026,
    form26TaxationNoticeWorkflowCompleteFixture,
    Rule70TaxationNoticeProcedureCompliant,
    rule70TaxationNoticeFixture, rule70TaxationDatePermitted,
    isRule26SeasonalExclusionDate]

theorem form26_rule70_integrated_rejects_unopposed_taxation_before_both_windows_expire :
    ¬ Form26Rule70IntegratedWorkflowCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        noticeOfIntentionToOpposeFiled := false
        oppositionFiledWithinWindow := false
        opposedItemsListed := false
        briefObjectionReasonsIncluded := false
        oppositionPeriodExpired := false
        billSubmittedForTaxationWithoutFurtherNotice := false }
      { rule70TaxationNoticeFixture with
        oppositionNoticeDelivered := false
        failedToGiveNoticeOfIntentionToOppose := true }
      { taxationDate := { year := 2026, month := 8, day := 31 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := true
        writtenConsentToAbsence := false
        writOrPostWritBill := false } := by
  simp [Form26Rule70IntegratedWorkflowCompliant,
    ValidForm26TaxationNoticeWorkflow2026,
    form26TaxationNoticeWorkflowCompleteFixture,
    Rule70TaxationNoticeProcedureCompliant,
    rule70TaxationNoticeFixture, rule70TaxationDatePermitted,
    isRule26SeasonalExclusionDate]

theorem form26_rule70_integrated_rejects_unexcepted_seasonal_taxation :
    ¬ Form26Rule70IntegratedWorkflowCompliant
      form26TaxationNoticeWorkflowCompleteFixture
      rule70TaxationNoticeFixture
      { taxationDate := { year := 2026, month := 12, day := 21 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := false
        writtenConsentToAbsence := false
        writOrPostWritBill := false } := by
  simp [Form26Rule70IntegratedWorkflowCompliant,
    ValidForm26TaxationNoticeWorkflow2026,
    form26TaxationNoticeWorkflowCompleteFixture,
    Rule70TaxationNoticeProcedureCompliant,
    rule70TaxationNoticeFixture, rule70TaxationDatePermitted,
    isRule26SeasonalExclusionDate]

theorem form26_rule70_integrated_accepts_written_absence_consent_in_season :
    Form26Rule70IntegratedWorkflowCompliant
      form26TaxationNoticeWorkflowCompleteFixture
      { rule70TaxationNoticeFixture with
        writtenConsentToTaxationInAbsence := True }
      { taxationDate := { year := 2026, month := 12, day := 21 }
        objectionPeriodExpiredBeforeSeason := false
        noNoticeOfIntentionToOppose := false
        writtenConsentToAbsence := true
        writOrPostWritBill := false } := by
  simp [Form26Rule70IntegratedWorkflowCompliant,
    ValidForm26TaxationNoticeWorkflow2026,
    form26TaxationNoticeWorkflowCompleteFixture,
    Rule70TaxationNoticeProcedureCompliant,
    rule70TaxationNoticeFixture, rule70TaxationDatePermitted,
    isRule26SeasonalExclusionDate]




/-! ## Form 21 — integrated auction-to-registration workflow

This composition joins the independently checked sale-condition catalogue,
bid/sheriff safeguards, purchaser-default remedies, possession/eviction,
conveyancer replacement, typed financial terms and transfer/insurance/title
conditions. Cross-field equalities prevent the same sale from carrying
conflicting deposit, guarantee, possession, conveyancer, insurance or title
facts across those records.

The commission-completion flag remains only a form-field completion marker:
the blank commission formula in condition 9(a) is not supplied or inferred.
-/

structure Form21AuctionToRegistrationWorkflow2024 where
  saleConditions : Form21CurrentSaleConditions2024
  bidAndSheriff : Form21BidAndSheriffSafeguards2024
  defaultRemedy : Form21DefaultRemedyWorkflow2024
  possessionEviction : Form21PossessionEvictionWorkflow2024
  conveyancerReplacement : Form21ConveyancerReplacementWorkflow2024
  financialTerms : Form21TypedFinancialTerms2024
  transferTerms : Form21TransferInsuranceTitleTerms2024
  deriving DecidableEq, Repr

def ValidForm21AuctionToRegistrationWorkflow2024
    (w : Form21AuctionToRegistrationWorkflow2024) : Bool :=
  ValidForm21CurrentSaleConditions2024 w.saleConditions &&
  ValidForm21BidAndSheriffSafeguards2024 w.bidAndSheriff &&
  ValidForm21DefaultRemedyWorkflow2024 w.defaultRemedy &&
  ValidForm21PossessionEvictionWorkflow2024 w.possessionEviction &&
  ValidForm21ConveyancerReplacementWorkflow2024 w.conveyancerReplacement &&
  ValidForm21TypedFinancialTerms2024 w.financialTerms &&
  ValidForm21TransferInsuranceTitleTerms2024 w.transferTerms &&
  decide (w.financialTerms.depositPercentage = w.saleConditions.depositPercentage) &&
  decide (w.financialTerms.guaranteeDeliveryPeriodDays =
    w.saleConditions.guaranteeDeliveryPeriodDays) &&
  decide (w.financialTerms.purchaserAlreadyInPossession =
    w.saleConditions.purchaserAlreadyInPossession) &&
  decide (w.possessionEviction.purchaserAlreadyInPossession =
    w.saleConditions.purchaserAlreadyInPossession) &&
  decide (w.conveyancerReplacement.executionCreditorAppointedConveyancer =
    w.saleConditions.transferConveyancerAppointmentCompleted) &&
  decide (w.transferTerms.conditionsOfSaleSigned =
    w.saleConditions.purchaserIdentityAndSignatureCompleted) &&
  decide (w.transferTerms.depositPaid = w.saleConditions.depositPaidOnSaleDay) &&
  decide (w.transferTerms.sheriffDemandsImprovementsInsurance =
    w.saleConditions.sheriffDemandsInsurance) &&
  decide (w.transferTerms.servitudesAndEstablishmentConditionsIncluded =
    w.saleConditions.titleDeedPlanServitudesAndEstablishmentTermsIncluded) &&
  decide (w.transferTerms.noDeficiencyLiabilityDisclaimerIncluded =
    w.saleConditions.sheriffNoDeficiencyLiabilityIncluded) &&
  (!w.defaultRemedy.purchaserDefaultOccurred ||
    (w.saleConditions.purchaserDefaultJudgeCancellationAndNoticeProcessIncluded &&
      w.saleConditions.purchaserDefaultLossRecoveryConditionIncluded)) &&
  (!w.possessionEviction.sheriffAppliesForEviction ||
    w.saleConditions.purchaserPossessionEvictionApplicationAndAffectedPartyNoticeIncluded) &&
  (!w.transferTerms.transferPassed ||
    w.saleConditions.transferOnFullPaymentAndConditionComplianceIncluded) &&
  (!w.transferTerms.sheriffDemandsImprovementsInsurance ||
    (w.saleConditions.sheriffDemandsInsurance &&
      w.saleConditions.insuranceAtFullValueAndProofPolicyIncluded)) &&
  (!w.transferTerms.sheriffEffectsInsurance ||
    w.saleConditions.insuranceFailureSheriffPowerIncluded) &&
  (!w.bidAndSheriff.propertyReauctionedAfterBidDispute ||
    w.saleConditions.auctionDisputeRetenderConditionIncluded) &&
  (!w.bidAndSheriff.sheriffMistakeInSelling ||
    w.saleConditions.sheriffMistakeCorrectionAndBidderSolvencyConditionsIncluded) &&
  (!w.conveyancerReplacement.sheriffAppointsReplacement ||
    w.saleConditions.sheriffConveyancerReplacementPowerIncluded) &&
  (!w.defaultRemedy.judgeCancelsSale ||
    w.defaultRemedy.propertyReauctioned || !w.transferTerms.transferPassed)

def form21AuctionToRegistrationCompleteFixture :
    Form21AuctionToRegistrationWorkflow2024 :=
  { saleConditions := { form21CurrentSaleConditionsCompleteFixture with
      guaranteeDeliveryPeriodDays := 14 }
    bidAndSheriff := form21BidAndSheriffSafeguardsNeutralFixture
    defaultRemedy :=
      { purchaserDefaultOccurred := false
        sheriffWrittenReportFiled := false
        purchaserGivenDueNotice := false
        judgeCancelsSale := false
        propertyReauctioned := false
        aggrievedCreditorApplied := false
        purchaserGivenWrittenLossNotice := false
        judgeGrantsLossRecoveryJudgment := false }
    possessionEviction :=
      { purchaserAlreadyInPossession := false
        sheriffAppliesForEviction := false
        affectedPartiesGivenNotice := false
        judgeGrantsEvictionOrder := false }
    conveyancerReplacement :=
      { executionCreditorAppointedConveyancer := true
        appointedConveyancerProceedsTimeously := true
        appointedConveyancerProceedsSatisfactorily := true
        sheriffAppointsReplacement := false }
    financialTerms := form21TypedFinancialTermsCompleteFixture
    transferTerms := form21TransferInsuranceTitleTermsCompleteFixture }

theorem form21_auction_to_registration_accepts_complete_workflow :
    ValidForm21AuctionToRegistrationWorkflow2024
      form21AuctionToRegistrationCompleteFixture = true := by decide

theorem form21_auction_to_registration_rejects_deposit_percentage_mismatch :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        financialTerms :=
          { form21TypedFinancialTermsCompleteFixture with
            depositPercentage := 9 } } = false := by decide

theorem form21_auction_to_registration_rejects_guarantee_period_mismatch :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        financialTerms :=
          { form21TypedFinancialTermsCompleteFixture with
            guaranteeDeliveryPeriodDays := 13 } } = false := by decide

theorem form21_auction_to_registration_rejects_possession_state_mismatch :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        possessionEviction :=
          { purchaserAlreadyInPossession := true
            sheriffAppliesForEviction := false
            affectedPartiesGivenNotice := false
            judgeGrantsEvictionOrder := false } } = false := by decide

theorem form21_auction_to_registration_rejects_transfer_after_cancelled_unreauctioned_sale :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        defaultRemedy :=
          { purchaserDefaultOccurred := true
            sheriffWrittenReportFiled := true
            purchaserGivenDueNotice := true
            judgeCancelsSale := true
            propertyReauctioned := false
            aggrievedCreditorApplied := false
            purchaserGivenWrittenLossNotice := false
            judgeGrantsLossRecoveryJudgment := false } } = false := by decide

theorem form21_auction_to_registration_accepts_transfer_after_reauction :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        defaultRemedy :=
          { purchaserDefaultOccurred := true
            sheriffWrittenReportFiled := true
            purchaserGivenDueNotice := true
            judgeCancelsSale := true
            propertyReauctioned := true
            aggrievedCreditorApplied := false
            purchaserGivenWrittenLossNotice := false
            judgeGrantsLossRecoveryJudgment := false } } = true := by decide

theorem form21_auction_to_registration_accepts_conditional_occupation_and_eviction :
    ValidForm21AuctionToRegistrationWorkflow2024
      { form21AuctionToRegistrationCompleteFixture with
        saleConditions :=
          { form21CurrentSaleConditionsCompleteFixture with
            guaranteeDeliveryPeriodDays := 14
            purchaserAlreadyInPossession := true
            occupationalRentalTermsCompleted := true }
        financialTerms :=
          { form21TypedFinancialTermsCompleteFixture with
            purchaserAlreadyInPossession := true
            occupationalRentalCentsPerMonth := some 25000
            occupationStartDate := some
              ({ year := 2026, month := 12, day := 31 } : GregorianDate) }
        possessionEviction :=
          { purchaserAlreadyInPossession := true
            sheriffAppliesForEviction := true
            affectedPartiesGivenNotice := true
            judgeGrantsEvictionOrder := true } } = true := by decide



/-! ## Form 17 and Form 26 — typed field schemas

These schemas supplement the earlier Boolean completion/workflow predicates.
They validate required text, dates, alternatives and fixed printed periods.
They do not attempt to parse the legal sufficiency of free-text pleadings or
objections. Form 17's defended reply is checked against the Rule 43 deadline
resolver; the no-defence branch does not acquire a reply requirement.
Sources: GN R.1318/2018, GG 42064, pp. 37–38; GN R.107/2020,
GG 43000, pp. 35–36.
-/

def form17ReplyOnOrBeforeDeadline
    (serviceDate replyDate : GregorianDate) : Bool :=
  match resolveForm17ReplyDeadline serviceDate with
  | some deadline =>
      gregorianDateOnOrBefore serviceDate replyDate &&
        gregorianDateOnOrBefore replyDate deadline
  | none => false

structure Form17TypedNoticeSchema2026 where
  divisionName : String
  applicantName : String
  respondentName : String
  ordersSought : List String
  applicantStatementAnnexed : Bool
  applicantSignatureDate : Option GregorianDate
  applicantOrAttorneyName : String
  serviceDate : GregorianDate
  respondentIntendsToDefend : Bool
  replyFiledWithRegistrar : Bool
  replyDate : Option GregorianDate
  replyAddressForService : String
  replyServedOnApplicantOrAttorney : Bool
  replyAdmitsOrDeniesAllegations : Bool
  conciseDefence : String
  deriving DecidableEq, Repr

def ValidForm17TypedNoticeSchema2026
    (a : Form17TypedNoticeSchema2026) : Bool :=
  decide (0 < a.divisionName.length) &&
  decide (0 < a.applicantName.length) &&
  decide (0 < a.respondentName.length) &&
  decide (0 < a.ordersSought.length) &&
  a.ordersSought.all (fun order => decide (0 < order.length)) &&
  a.applicantStatementAnnexed &&
  (match a.applicantSignatureDate with
   | some date => validGregorianDate date
   | none => false) &&
  decide (0 < a.applicantOrAttorneyName.length) &&
  validGregorianDate a.serviceDate &&
  (!a.respondentIntendsToDefend ||
    (a.replyFiledWithRegistrar &&
      (match a.replyDate with
       | some date => validGregorianDate date
       | none => false) &&
      decide (0 < a.replyAddressForService.length) &&
      a.replyServedOnApplicantOrAttorney &&
      a.replyAdmitsOrDeniesAllegations &&
      decide (0 < a.conciseDefence.length)))

def form17TypedNoticeCompleteFixture : Form17TypedNoticeSchema2026 :=
  { divisionName := "Gauteng Division, Pretoria"
    applicantName := "Applicant A"
    respondentName := "Respondent B"
    ordersSought := ["Interim maintenance", "Contribution towards costs"]
    applicantStatementAnnexed := true
    applicantSignatureDate := some { year := 2026, month := 12, day := 10 }
    applicantOrAttorneyName := "Attorney C"
    serviceDate := { year := 2026, month := 12, day := 10 }
    respondentIntendsToDefend := true
    replyFiledWithRegistrar := true
    replyDate := some { year := 2026, month := 12, day := 28 }
    replyAddressForService := "Rule 6(5)(b) address"
    replyServedOnApplicantOrAttorney := true
    replyAdmitsOrDeniesAllegations := true
    conciseDefence := "Concise defence particulars" }

theorem form17_typed_schema_accepts_complete_defended_notice :
    ValidForm17TypedNoticeSchema2026 form17TypedNoticeCompleteFixture = true ∧
    form17ReplyOnOrBeforeDeadline
      { year := 2026, month := 12, day := 10 }
      { year := 2026, month := 12, day := 28 } = true := by
  constructor
  · decide
  · unfold form17ReplyOnOrBeforeDeadline
    rw [form17_reply_deadline_from_10_december_2026_is_28_december_2026]
    native_decide

theorem form17_typed_schema_rejects_missing_applicant_identity :
    ValidForm17TypedNoticeSchema2026
      { form17TypedNoticeCompleteFixture with applicantName := "" } = false := by decide

theorem form17_typed_schema_rejects_empty_orders_sought :
    ValidForm17TypedNoticeSchema2026
      { form17TypedNoticeCompleteFixture with ordersSought := [] } = false := by decide

theorem form17_typed_schema_rejects_reply_after_rule43_deadline :
    form17ReplyOnOrBeforeDeadline
      { year := 2026, month := 12, day := 10 }
      { year := 2026, month := 12, day := 29 } = false := by
  unfold form17ReplyOnOrBeforeDeadline
  rw [form17_reply_deadline_from_10_december_2026_is_28_december_2026]
  native_decide

theorem form17_typed_schema_rejects_reply_before_service_date :
    form17ReplyOnOrBeforeDeadline
      { year := 2026, month := 12, day := 10 }
      { year := 2026, month := 12, day := 9 } = false := by
  unfold form17ReplyOnOrBeforeDeadline
  rw [form17_reply_deadline_from_10_december_2026_is_28_december_2026]
  native_decide

theorem form17_typed_schema_rejects_missing_reply_service_address :
    ValidForm17TypedNoticeSchema2026
      { form17TypedNoticeCompleteFixture with replyAddressForService := "" } = false := by decide

theorem form17_typed_schema_accepts_no_defence_without_reply_fields :
    ValidForm17TypedNoticeSchema2026
      { form17TypedNoticeCompleteFixture with
        respondentIntendsToDefend := false
        replyFiledWithRegistrar := false
        replyDate := none
        replyAddressForService := ""
        replyServedOnApplicantOrAttorney := false
        replyAdmitsOrDeniesAllegations := false
        conciseDefence := "" } = true := by
  native_decide

theorem form17_typed_schema_rejects_invalid_applicant_signature_date :
    ValidForm17TypedNoticeSchema2026
      { form17TypedNoticeCompleteFixture with
        applicantSignatureDate := some { year := 2026, month := 2, day := 30 } } = false := by decide


structure Form26TypedNoticeSchema2026 where
  divisionName : String
  caseNumber : String
  plaintiffOrApplicantName : String
  defendantOrRespondentName : String
  partyGivingNotice : String
  taxingMasterPlace : String
  inspectionAddress : String
  inspectionBusinessHours : String
  billOfCostsAttached : Bool
  inspectionPeriodDays : Nat
  oppositionPeriodAfterInspectionDays : Nat
  attorneyName : String
  attorneyAddress : String
  recipientAttorneyName : String
  recipientAttorneyAddress : String
  attorneySignaturePresent : Bool
  dateSigned : Option GregorianDate
  deriving DecidableEq, Repr

def ValidForm26TypedNoticeSchema2026
    (a : Form26TypedNoticeSchema2026) : Bool :=
  decide (0 < a.divisionName.length) &&
  decide (0 < a.caseNumber.length) &&
  decide (0 < a.plaintiffOrApplicantName.length) &&
  decide (0 < a.defendantOrRespondentName.length) &&
  decide (0 < a.partyGivingNotice.length) &&
  decide (0 < a.taxingMasterPlace.length) &&
  decide (0 < a.inspectionAddress.length) &&
  decide (0 < a.inspectionBusinessHours.length) &&
  a.billOfCostsAttached &&
  decide (a.inspectionPeriodDays = 10) &&
  decide (a.oppositionPeriodAfterInspectionDays = 10) &&
  decide (0 < a.attorneyName.length) &&
  decide (0 < a.attorneyAddress.length) &&
  decide (0 < a.recipientAttorneyName.length) &&
  decide (0 < a.recipientAttorneyAddress.length) &&
  a.attorneySignaturePresent &&
  (match a.dateSigned with
   | some date => validGregorianDate date
   | none => false)

def form26TypedNoticeCompleteFixture : Form26TypedNoticeSchema2026 :=
  { divisionName := "Gauteng Division, Johannesburg"
    caseNumber := "12345/2026"
    plaintiffOrApplicantName := "Party A"
    defendantOrRespondentName := "Party B"
    partyGivingNotice := "Party A"
    taxingMasterPlace := "Johannesburg"
    inspectionAddress := "Attorney offices, Johannesburg"
    inspectionBusinessHours := "09:00–13:00 and 14:00–16:00"
    billOfCostsAttached := true
    inspectionPeriodDays := 10
    oppositionPeriodAfterInspectionDays := 10
    attorneyName := "Attorney C"
    attorneyAddress := "Attorney address"
    recipientAttorneyName := "Attorney D"
    recipientAttorneyAddress := "Recipient address"
    attorneySignaturePresent := true
    dateSigned := some { year := 2026, month := 12, day := 10 } }

theorem form26_typed_schema_accepts_complete_taxation_notice :
    ValidForm26TypedNoticeSchema2026 form26TypedNoticeCompleteFixture = true := by decide

theorem form26_typed_schema_rejects_missing_case_number :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with caseNumber := "" } = false := by decide

theorem form26_typed_schema_rejects_missing_bill_of_costs :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with billOfCostsAttached := false } = false := by decide

theorem form26_typed_schema_rejects_wrong_inspection_period :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with inspectionPeriodDays := 20 } = false := by decide

theorem form26_typed_schema_rejects_wrong_opposition_period :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with oppositionPeriodAfterInspectionDays := 20 } = false := by decide

theorem form26_typed_schema_rejects_missing_inspection_address :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with inspectionAddress := "" } = false := by decide

theorem form26_typed_schema_rejects_invalid_signed_date :
    ValidForm26TypedNoticeSchema2026
      { form26TypedNoticeCompleteFixture with
        dateSigned := some { year := 2026, month := 2, day := 30 } } = false := by decide



/-! ## Rule 54 / Form 16B — typed supplementary contact record

The Gazette Form 16B is preserved unchanged. Rule 54(8)(d)(iv)–(v) requires
contact particulars not expressly labelled on that form, so this separate
companion record captures the DPP contact in every case and the audiovisual
coordinator contact when the court authorises remote testimony. This models
the required information; it does not claim that a supplemental record has
been formally approved as a replacement or amendment to Form 16B.
Source: GN R.7531/2026, GG 54757, substituted Rule 54(8)(d)(iv)–(v).
-/

structure Rule54Form16BContactSupplement2026 where
  dppName : String
  dppContactDetails : String
  audiovisualCoordinatorName : Option String
  audiovisualCoordinatorContactDetails : Option String
  deriving DecidableEq, Repr

def ValidRule54Form16BContactSupplement2026
    (a : Rule54Form16BContactSupplement2026)
    (audiovisualRequired : Prop) : Prop :=
  0 < a.dppName.length ∧
  0 < a.dppContactDetails.length ∧
  (audiovisualRequired →
    match a.audiovisualCoordinatorName, a.audiovisualCoordinatorContactDetails with
    | some name, some details => 0 < name.length ∧ 0 < details.length
    | _, _ => False)

def Rule54Form16BTypedContactAlignmentCompliant
    (alignment : Rule54Form16BAlignment2026)
    (supplement : Rule54Form16BContactSupplement2026) : Prop :=
  ValidRule54Form16BAlignment2026 alignment ∧
  ValidRule54Form16BContactSupplement2026 supplement
    alignment.subpoena.courtAuthorisedAudiovisualTestimony

def rule54Form16BContactSupplementCompleteFixture :
    Rule54Form16BContactSupplement2026 :=
  { dppName := "Director of Public Prosecutions"
    dppContactDetails := "DPP office telephone and email"
    audiovisualCoordinatorName := some "Audiovisual Coordinator"
    audiovisualCoordinatorContactDetails := some "Coordinator telephone and email" }

def rule54Form16BAlignmentAudiovisualFixture :
    Rule54Form16BAlignment2026 :=
  { rule54Form16BAlignmentFixture with
    subpoena := { rule54Form16BAlignmentFixture.subpoena with
      courtAuthorisedAudiovisualTestimony := True
      audiovisualLinkSentWhenAuthorised := True
      audiovisualCoordinatorContactIncluded := True
      proofOfLinkAndAnyResponseSubmitted := True }
    audiovisualCoordinatorContactSupplementProvided := True }

theorem rule54_form16b_typed_contact_alignment_accepts_complete_supplement :
    Rule54Form16BTypedContactAlignmentCompliant
      rule54Form16BAlignmentFixture
      rule54Form16BContactSupplementCompleteFixture := by
  simp [Rule54Form16BTypedContactAlignmentCompliant,
    ValidRule54Form16BContactSupplement2026,
    rule54Form16BAlignmentFixture,
    rule54Form16BContactSupplementCompleteFixture,
    ValidRule54Form16BAlignment2026,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026] <;> decide

theorem rule54_form16b_typed_contact_rejects_missing_dpp_name :
    ¬ ValidRule54Form16BContactSupplement2026
      { rule54Form16BContactSupplementCompleteFixture with dppName := "" }
      False := by
  simp [ValidRule54Form16BContactSupplement2026]

theorem rule54_form16b_typed_contact_rejects_missing_dpp_contact :
    ¬ ValidRule54Form16BContactSupplement2026
      { rule54Form16BContactSupplementCompleteFixture with
        dppContactDetails := "" } False := by
  simp [ValidRule54Form16BContactSupplement2026]

theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_name :
    ¬ ValidRule54Form16BContactSupplement2026
      { rule54Form16BContactSupplementCompleteFixture with
        audiovisualCoordinatorName := none } True := by
  simp [ValidRule54Form16BContactSupplement2026]

theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_contact :
    ¬ ValidRule54Form16BContactSupplement2026
      { rule54Form16BContactSupplementCompleteFixture with
        audiovisualCoordinatorContactDetails := none } True := by
  simp [ValidRule54Form16BContactSupplement2026]

theorem rule54_form16b_typed_contact_accepts_authorised_audiovisual_route :
    Rule54Form16BTypedContactAlignmentCompliant
      rule54Form16BAlignmentAudiovisualFixture
      rule54Form16BContactSupplementCompleteFixture := by
  simp [Rule54Form16BTypedContactAlignmentCompliant,
    ValidRule54Form16BContactSupplement2026,
    rule54Form16BAlignmentAudiovisualFixture,
    rule54Form16BAlignmentFixture,
    rule54Form16BContactSupplementCompleteFixture,
    ValidRule54Form16BAlignment2026,
    ValidRule54CriminalSubpoena2026, Rule54ServiceMethodConditions2026] <;> decide

theorem rule54_form16b_typed_contact_allows_no_coordinator_when_not_authorised :
    ValidRule54Form16BContactSupplement2026
      { rule54Form16BContactSupplementCompleteFixture with
        audiovisualCoordinatorName := none
        audiovisualCoordinatorContactDetails := none } False := by
  simp [ValidRule54Form16BContactSupplement2026] <;> decide


/-! ## Rule 27(3) condonation bridges for Form 17 and Form 26

Rule 27(3) permits the court to condone non-compliance with the Rules on
good cause. These bridges are deliberately distinct from Rule 27(1)'s
extension/abridgement application-on-notice gateway: the supplied text of
subrule (3) does not impose that notice condition. A late reply or objection
is not treated as automatically cured; the route requires an actual
condonation order supported by good cause.
-/

def rule27FormDeadlineCondonationGrantedFixture : Rule27ExtensionApplication :=
  { partiesAgreeToTimeRelief := False
    timeLimitSource := .prescribedByTheseRules
    noticeOfApplication := False
    goodCauseShown := True
    applicationAfterOriginalExpiry := True
    courtGrantsExtensionOrAbridgement := False
    courtRecallsExpiryConsequences := False
    courtVariesExpiryConsequences := False
    courtCancelsExpiryConsequences := False
    courtImposesTerms := False
    courtTermsComplied := False
    nonComplianceToBeCondoned := True
    courtCondonesNonCompliance := True
    ruleNisiDischargedByApplicantDefault := False
    courtOrJudgeRevivesRuleNisi := False
    courtOrJudgeDirectsRuleNeedNotBeServedAgain := False }

def rule27FormDeadlineCondonationWithoutGoodCauseFixture : Rule27ExtensionApplication :=
  { rule27FormDeadlineCondonationGrantedFixture with
    goodCauseShown := False }

def Form17Rule43LateReplyCondonationRouteCompliant
    (form : Form17Rule43NoticeCompletion2026)
    (relief : Rule27ExtensionApplication) : Prop :=
  (form.respondentIntendsToDefend &&
    form.replyFiledWithRegistrar &&
    !form.replyFiledWithinTenDays) →
    (relief.nonComplianceToBeCondoned ∧
      relief.courtCondonesNonCompliance ∧
      Rule27CondonationOrderCompliant relief)

def Form26Rule70LateOppositionCondonationRouteCompliant
    (form : Form26TaxationNoticeWorkflow2026)
    (relief : Rule27ExtensionApplication) : Prop :=
  (form.noticeOfIntentionToOpposeFiled &&
    !form.oppositionFiledWithinWindow) →
    (relief.nonComplianceToBeCondoned ∧
      relief.courtCondonesNonCompliance ∧
      Rule27CondonationOrderCompliant relief)

theorem form17_rule43_late_reply_requires_and_accepts_rule27_condonation :
    Form17Rule43LateReplyCondonationRouteCompliant
      { form17Rule43NoticeCompleteFixture with
        replyFiledWithinTenDays := false }
      rule27FormDeadlineCondonationGrantedFixture := by
  simp [Form17Rule43LateReplyCondonationRouteCompliant,
    form17Rule43NoticeCompleteFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]

theorem form17_rule43_late_reply_without_good_cause_is_not_condoned :
    ¬ Form17Rule43LateReplyCondonationRouteCompliant
      { form17Rule43NoticeCompleteFixture with
        replyFiledWithinTenDays := false }
      rule27FormDeadlineCondonationWithoutGoodCauseFixture := by
  simp [Form17Rule43LateReplyCondonationRouteCompliant,
    form17Rule43NoticeCompleteFixture,
    rule27FormDeadlineCondonationWithoutGoodCauseFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]

theorem form26_rule70_late_opposition_requires_and_accepts_rule27_condonation :
    Form26Rule70LateOppositionCondonationRouteCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        oppositionFiledWithinWindow := false }
      rule27FormDeadlineCondonationGrantedFixture := by
  simp [Form26Rule70LateOppositionCondonationRouteCompliant,
    form26TaxationNoticeWorkflowCompleteFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]

theorem form26_rule70_late_opposition_without_good_cause_is_not_condoned :
    ¬ Form26Rule70LateOppositionCondonationRouteCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        oppositionFiledWithinWindow := false }
      rule27FormDeadlineCondonationWithoutGoodCauseFixture := by
  simp [Form26Rule70LateOppositionCondonationRouteCompliant,
    form26TaxationNoticeWorkflowCompleteFixture,
    rule27FormDeadlineCondonationWithoutGoodCauseFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]


/-! ## Rule 26 automatic-bar relief through Rule 27

A Rule 26 bar is not removed merely because a party applies for relief.
This bridge requires an actual Rule 27(2) expiry-consequence order following
a compliant late extension, or an actual Rule 27(3) condonation order
supported by good cause. It keeps the two remedial routes distinct.
-/

def rule26BarRule27LateExtensionFixture : Rule27ExtensionApplication :=
  { rule27FormDeadlineCondonationGrantedFixture with
    noticeOfApplication := True
    courtGrantsExtensionOrAbridgement := True
    courtRecallsExpiryConsequences := True
    nonComplianceToBeCondoned := False
    courtCondonesNonCompliance := False }

def rule26BarRule27ApplicationOnlyFixture : Rule27ExtensionApplication :=
  { partiesAgreeToTimeRelief := False
    timeLimitSource := .prescribedByTheseRules
    noticeOfApplication := True
    goodCauseShown := True
    applicationAfterOriginalExpiry := True
    courtGrantsExtensionOrAbridgement := False
    courtRecallsExpiryConsequences := False
    courtVariesExpiryConsequences := False
    courtCancelsExpiryConsequences := False
    courtImposesTerms := False
    courtTermsComplied := False
    nonComplianceToBeCondoned := True
    courtCondonesNonCompliance := False
    ruleNisiDischargedByApplicantDefault := False
    courtOrJudgeRevivesRuleNisi := False
    courtOrJudgeDirectsRuleNeedNotBeServedAgain := False }

def Rule26BarRule27ReliefCompliant
    (barFacts : Rule26BarFacts)
    (relief : Rule27ExtensionApplication) : Prop :=
  Rule26AutomaticBar barFacts ∧
  (relief.courtGrantsExtensionOrAbridgement →
    Rule27TimeReliefOrderCompliant relief) ∧
  ((relief.courtRecallsExpiryConsequences ∨
      relief.courtVariesExpiryConsequences ∨ relief.courtCancelsExpiryConsequences) →
    Rule27ExpiryConsequencesAdjustmentCompliant relief) ∧
  (relief.courtCondonesNonCompliance →
    Rule27CondonationOrderCompliant relief)

def Rule26BarLiftedByRule27Relief
    (barFacts : Rule26BarFacts)
    (relief : Rule27ExtensionApplication) : Prop :=
  Rule26BarRule27ReliefCompliant barFacts relief ∧
  (relief.courtRecallsExpiryConsequences ∨
    relief.courtVariesExpiryConsequences ∨ relief.courtCancelsExpiryConsequences ∨
    relief.courtCondonesNonCompliance)

theorem rule26_bar_rule27_late_extension_and_expiry_order_lift_bar :
    Rule26BarLiftedByRule27Relief
      rule26BarFactsFromRule25Fixture
      rule26BarRule27LateExtensionFixture := by
  simp [Rule26BarLiftedByRule27Relief,
    Rule26BarRule27ReliefCompliant,
    Rule26AutomaticBar, rule26BarFactsFromRule25Fixture,
    rule26BarRule27LateExtensionFixture, rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]

theorem rule26_bar_rule27_condonation_order_lifts_bar :
    Rule26BarLiftedByRule27Relief
      rule26BarFactsFromRule25Fixture
      rule27FormDeadlineCondonationGrantedFixture := by
  simp [Rule26BarLiftedByRule27Relief,
    Rule26BarRule27ReliefCompliant,
    Rule26AutomaticBar, rule26BarFactsFromRule25Fixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]

theorem rule26_bar_rule27_application_alone_does_not_lift_bar :
    ¬ Rule26BarLiftedByRule27Relief
      rule26BarFactsFromRule25Fixture
      rule26BarRule27ApplicationOnlyFixture := by
  intro h
  change Rule26BarRule27ReliefCompliant
      rule26BarFactsFromRule25Fixture
      rule26BarRule27ApplicationOnlyFixture ∧
    (rule26BarRule27ApplicationOnlyFixture.courtRecallsExpiryConsequences ∨
      rule26BarRule27ApplicationOnlyFixture.courtVariesExpiryConsequences ∨
      rule26BarRule27ApplicationOnlyFixture.courtCancelsExpiryConsequences ∨
      rule26BarRule27ApplicationOnlyFixture.courtCondonesNonCompliance) at h
  rcases h with ⟨_, hrelief⟩
  simp [rule26BarRule27ApplicationOnlyFixture] at hrelief

theorem rule26_bar_rule27_condonation_without_good_cause_does_not_lift_bar :
    ¬ Rule26BarLiftedByRule27Relief
      rule26BarFactsFromRule25Fixture
      rule27FormDeadlineCondonationWithoutGoodCauseFixture := by
  simp [Rule26BarLiftedByRule27Relief,
    Rule26BarRule27ReliefCompliant,
    Rule26AutomaticBar, rule26BarFactsFromRule25Fixture,
    rule27FormDeadlineCondonationWithoutGoodCauseFixture, rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted,
    Rule27CondonationOrderCompliant, Rule27CondonationPermitted]


/-! ## Form 21 — typed chronology and evidence-reference audit

The Rule 46(11) cancellation route is chronology-sensitive: the sheriff's
report and due notice to the purchaser precede judicial cancellation; a
re-auction follows cancellation; and transfer after cancellation follows
the re-auction. The event records below carry typed dates and evidence
references. Evidence-reference completeness is a separate audit-quality
predicate, not an additional legal precondition.
-/

inductive Form21AuctionToRegistrationEvent2024 where
  | sheriffReportFiled
  | purchaserNoticeServed
  | bidDisputeArises
  | propertyReauctionedAfterBidDispute
  | sheriffRefusesBid
  | propertyImmediatelyReauctionedAfterRefusal
  | judgeCancellationOrder
  | propertyReauctioned
  | transferRegistered
  deriving DecidableEq, Repr

structure Form21AuctionToRegistrationEventRecord2024 where
  event : Form21AuctionToRegistrationEvent2024
  eventDate : GregorianDate
  evidenceReference : String
  deriving DecidableEq, Repr

def Form21GregorianDateBefore
    (earlier later : GregorianDate) : Bool :=
  decide (earlier.year < later.year) ||
    (decide (earlier.year = later.year) &&
      (decide (earlier.month < later.month) ||
        (decide (earlier.month = later.month) &&
          decide (earlier.day < later.day))))

def Form21FindAuctionEventRecord
    (records : List Form21AuctionToRegistrationEventRecord2024)
    (target : Form21AuctionToRegistrationEvent2024) :
    Option Form21AuctionToRegistrationEventRecord2024 :=
  match records with
  | [] => none
  | record :: rest =>
      if record.event = target then some record
      else Form21FindAuctionEventRecord rest target

def Form21AuctionEventOccursBefore
    (records : List Form21AuctionToRegistrationEventRecord2024)
    (first second : Form21AuctionToRegistrationEvent2024) : Bool :=
  match records with
  | [] => false
  | record :: rest =>
      if record.event = first then
        match Form21FindAuctionEventRecord rest second with
        | none => false
        | some later => Form21GregorianDateBefore record.eventDate later.eventDate
      else if record.event = second then false
      else Form21AuctionEventOccursBefore rest first second

def Form21AuctionEventEvidenceAuditComplete
    (records : List Form21AuctionToRegistrationEventRecord2024) : Bool :=
  match records with
  | [] => true
  | record :: rest =>
      decide (record.evidenceReference.length > 0) &&
        Form21AuctionEventEvidenceAuditComplete rest

/-- Every event date in the chronology must be a real Gregorian calendar date.
This is a data-integrity condition, separate from event ordering and evidence
reference completeness. -/
def Form21AuctionEventDatesValid
    (records : List Form21AuctionToRegistrationEventRecord2024) : Bool :=
  match records with
  | [] => true
  | record :: rest =>
      validGregorianDate record.eventDate &&
        Form21AuctionEventDatesValid rest

def ValidForm21AuctionToRegistrationChronology2024
    (workflow : Form21AuctionToRegistrationWorkflow2024)
    (records : List Form21AuctionToRegistrationEventRecord2024) : Bool :=
  ValidForm21AuctionToRegistrationWorkflow2024 workflow &&
  Form21AuctionEventDatesValid records &&
  (!workflow.defaultRemedy.judgeCancelsSale ||
    (Form21AuctionEventOccursBefore records
      .sheriffReportFiled .judgeCancellationOrder &&
     Form21AuctionEventOccursBefore records
      .purchaserNoticeServed .judgeCancellationOrder)) &&
  (!workflow.defaultRemedy.judgeCancelsSale ||
    !workflow.defaultRemedy.propertyReauctioned ||
    Form21AuctionEventOccursBefore records
      .judgeCancellationOrder .propertyReauctioned) &&
  (!workflow.defaultRemedy.judgeCancelsSale ||
    !workflow.transferTerms.transferPassed ||
    (Form21AuctionEventOccursBefore records
      .judgeCancellationOrder .propertyReauctioned &&
     Form21AuctionEventOccursBefore records
      .propertyReauctioned .transferRegistered)) &&
  (!workflow.bidAndSheriff.propertyReauctionedAfterBidDispute ||
    Form21AuctionEventOccursBefore records
      .bidDisputeArises .propertyReauctionedAfterBidDispute) &&
  (!workflow.bidAndSheriff.propertyReauctionedAfterBidDispute ||
    !workflow.transferTerms.transferPassed ||
    Form21AuctionEventOccursBefore records
      .propertyReauctionedAfterBidDispute .transferRegistered) &&
  (!workflow.bidAndSheriff.propertyImmediatelyReauctionedAfterRefusal ||
    Form21AuctionEventOccursBefore records
      .sheriffRefusesBid .propertyImmediatelyReauctionedAfterRefusal) &&
  (!workflow.bidAndSheriff.propertyImmediatelyReauctionedAfterRefusal ||
    !workflow.transferTerms.transferPassed ||
    Form21AuctionEventOccursBefore records
      .propertyImmediatelyReauctionedAfterRefusal .transferRegistered)

def Form21AuctionToRegistrationAuditComplete
    (workflow : Form21AuctionToRegistrationWorkflow2024)
    (records : List Form21AuctionToRegistrationEventRecord2024) : Bool :=
  ValidForm21AuctionToRegistrationChronology2024 workflow records &&
    Form21AuctionEventEvidenceAuditComplete records

def form21CancelledReauctionedWorkflowFixture :
    Form21AuctionToRegistrationWorkflow2024 :=
  { form21AuctionToRegistrationCompleteFixture with
    defaultRemedy :=
      { purchaserDefaultOccurred := true
        sheriffWrittenReportFiled := true
        purchaserGivenDueNotice := true
        judgeCancelsSale := true
        propertyReauctioned := true
        aggrievedCreditorApplied := false
        purchaserGivenWrittenLossNotice := false
        judgeGrantsLossRecoveryJudgment := false } }

def form21SheriffReportEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .sheriffReportFiled
    eventDate := { year := 2026, month := 12, day := 1 }
    evidenceReference := "fixture:sheriff-report" }

def form21PurchaserNoticeEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .purchaserNoticeServed
    eventDate := { year := 2026, month := 12, day := 2 }
    evidenceReference := "fixture:purchaser-notice" }

def form21JudgeCancellationEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .judgeCancellationOrder
    eventDate := { year := 2026, month := 12, day := 3 }
    evidenceReference := "fixture:cancellation-order" }

def form21PropertyReauctionEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .propertyReauctioned
    eventDate := { year := 2026, month := 12, day := 4 }
    evidenceReference := "fixture:reauction-record" }

def form21TransferRegisteredEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .transferRegistered
    eventDate := { year := 2026, month := 12, day := 5 }
    evidenceReference := "fixture:transfer-record" }

def form21CancelledReauctionEventRecordsFixture :
    List Form21AuctionToRegistrationEventRecord2024 :=
  [ form21SheriffReportEventFixture
    , form21PurchaserNoticeEventFixture
    , form21JudgeCancellationEventFixture
    , form21PropertyReauctionEventFixture
    , form21TransferRegisteredEventFixture ]

def form21CancelledReauctionMissingEvidenceFixture :
    List Form21AuctionToRegistrationEventRecord2024 :=
  [ { form21SheriffReportEventFixture with evidenceReference := "" }
    , form21PurchaserNoticeEventFixture
    , form21JudgeCancellationEventFixture
    , form21PropertyReauctionEventFixture
    , form21TransferRegisteredEventFixture ]

def form21CancelledReauctionInvalidCalendarDateFixture :
    List Form21AuctionToRegistrationEventRecord2024 :=
  [ { form21SheriffReportEventFixture with
      eventDate := { year := 2026, month := 2, day := 30 } }
    , form21PurchaserNoticeEventFixture
    , form21JudgeCancellationEventFixture
    , form21PropertyReauctionEventFixture
    , form21TransferRegisteredEventFixture ]

theorem form21_auction_to_registration_accepts_chronology_and_evidence_log :
    Form21AuctionToRegistrationAuditComplete
      form21CancelledReauctionedWorkflowFixture
      form21CancelledReauctionEventRecordsFixture = true := by decide

theorem form21_auction_to_registration_rejects_notice_after_cancellation :
    ValidForm21AuctionToRegistrationChronology2024
      form21CancelledReauctionedWorkflowFixture
      [form21SheriffReportEventFixture,
       form21JudgeCancellationEventFixture,
       form21PurchaserNoticeEventFixture,
       form21PropertyReauctionEventFixture,
       form21TransferRegisteredEventFixture] = false := by decide

theorem form21_auction_to_registration_rejects_reauction_before_cancellation :
    ValidForm21AuctionToRegistrationChronology2024
      form21CancelledReauctionedWorkflowFixture
      [form21SheriffReportEventFixture,
       form21PurchaserNoticeEventFixture,
       form21PropertyReauctionEventFixture,
       form21JudgeCancellationEventFixture,
       form21TransferRegisteredEventFixture] = false := by decide

theorem form21_auction_to_registration_rejects_transfer_before_reauction :
    ValidForm21AuctionToRegistrationChronology2024
      form21CancelledReauctionedWorkflowFixture
      [form21SheriffReportEventFixture,
       form21PurchaserNoticeEventFixture,
       form21JudgeCancellationEventFixture,
       form21TransferRegisteredEventFixture,
       form21PropertyReauctionEventFixture] = false := by decide

theorem form21_auction_to_registration_evidence_audit_rejects_missing_reference :
    Form21AuctionEventEvidenceAuditComplete
      form21CancelledReauctionMissingEvidenceFixture = false := by decide

theorem form21_auction_to_registration_legal_chronology_is_separate_from_evidence_audit :
    ValidForm21AuctionToRegistrationChronology2024
      form21CancelledReauctionedWorkflowFixture
      form21CancelledReauctionMissingEvidenceFixture = true ∧
    Form21AuctionEventEvidenceAuditComplete
      form21CancelledReauctionMissingEvidenceFixture = false := by decide

theorem form21_auction_to_registration_rejects_invalid_calendar_date :
    ValidForm21AuctionToRegistrationChronology2024
      form21CancelledReauctionedWorkflowFixture
      form21CancelledReauctionInvalidCalendarDateFixture = false := by decide


/-! ## Form 17/Form 26 — Rule 27(1)–(2) late-extension routes

These form-specific bridges distinguish an actual post-expiry extension/
abridgement order from both a bare application and Rule 27(3) condonation.
A late reply/opposition is admitted by this route only where the court grants
the extension, the Rule 27(1) gateway is satisfied, and expiry consequences
are actually recalled/varied/cancelled under Rule 27(2).
-/

def rule27FormDeadlineExtensionWithoutGoodCauseFixture :
    Rule27ExtensionApplication :=
  { rule26BarRule27LateExtensionFixture with goodCauseShown := False }

def Form17Rule43LateReplyExtensionRouteCompliant
    (form : Form17Rule43NoticeCompletion2026)
    (relief : Rule27ExtensionApplication) : Prop :=
  (form.respondentIntendsToDefend &&
    form.replyFiledWithRegistrar &&
    !form.replyFiledWithinTenDays) →
    (relief.courtGrantsExtensionOrAbridgement ∧
      relief.applicationAfterOriginalExpiry ∧
      Rule27TimeReliefOrderCompliant relief ∧
      Rule27ExpiryConsequencesAdjustmentCompliant relief)

def Form26Rule70LateOppositionExtensionRouteCompliant
    (form : Form26TaxationNoticeWorkflow2026)
    (relief : Rule27ExtensionApplication) : Prop :=
  (form.noticeOfIntentionToOpposeFiled &&
    !form.oppositionFiledWithinWindow) →
    (relief.courtGrantsExtensionOrAbridgement ∧
      relief.applicationAfterOriginalExpiry ∧
      Rule27TimeReliefOrderCompliant relief ∧
      Rule27ExpiryConsequencesAdjustmentCompliant relief)

theorem form17_rule43_late_reply_accepts_rule27_late_extension_order :
    Form17Rule43LateReplyExtensionRouteCompliant
      { form17Rule43NoticeCompleteFixture with
        replyFiledWithinTenDays := false }
      rule26BarRule27LateExtensionFixture := by
  simp [Form17Rule43LateReplyExtensionRouteCompliant,
    form17Rule43NoticeCompleteFixture,
    rule26BarRule27LateExtensionFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]

theorem form26_rule70_late_opposition_accepts_rule27_late_extension_order :
    Form26Rule70LateOppositionExtensionRouteCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        oppositionFiledWithinWindow := false }
      rule26BarRule27LateExtensionFixture := by
  simp [Form26Rule70LateOppositionExtensionRouteCompliant,
    form26TaxationNoticeWorkflowCompleteFixture,
    rule26BarRule27LateExtensionFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]

theorem form17_rule43_late_reply_rejects_extension_application_without_order :
    ¬ Form17Rule43LateReplyExtensionRouteCompliant
      { form17Rule43NoticeCompleteFixture with
        replyFiledWithinTenDays := false }
      rule26BarRule27ApplicationOnlyFixture := by
  simp [Form17Rule43LateReplyExtensionRouteCompliant,
    form17Rule43NoticeCompleteFixture,
    rule26BarRule27ApplicationOnlyFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]

theorem form26_rule70_late_opposition_rejects_extension_application_without_order :
    ¬ Form26Rule70LateOppositionExtensionRouteCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        oppositionFiledWithinWindow := false }
      rule26BarRule27ApplicationOnlyFixture := by
  simp [Form26Rule70LateOppositionExtensionRouteCompliant,
    form26TaxationNoticeWorkflowCompleteFixture,
    rule26BarRule27ApplicationOnlyFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]

theorem form17_rule43_late_reply_rejects_extension_without_good_cause :
    ¬ Form17Rule43LateReplyExtensionRouteCompliant
      { form17Rule43NoticeCompleteFixture with
        replyFiledWithinTenDays := false }
      rule27FormDeadlineExtensionWithoutGoodCauseFixture := by
  simp [Form17Rule43LateReplyExtensionRouteCompliant,
    form17Rule43NoticeCompleteFixture,
    rule27FormDeadlineExtensionWithoutGoodCauseFixture,
    rule26BarRule27LateExtensionFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]

theorem form26_rule70_late_opposition_rejects_extension_without_good_cause :
    ¬ Form26Rule70LateOppositionExtensionRouteCompliant
      { form26TaxationNoticeWorkflowCompleteFixture with
        oppositionFiledWithinWindow := false }
      rule27FormDeadlineExtensionWithoutGoodCauseFixture := by
  simp [Form26Rule70LateOppositionExtensionRouteCompliant,
    form26TaxationNoticeWorkflowCompleteFixture,
    rule27FormDeadlineExtensionWithoutGoodCauseFixture,
    rule26BarRule27LateExtensionFixture,
    rule27FormDeadlineCondonationGrantedFixture,
    Rule27TimeReliefOrderCompliant, Rule27TimeReliefPermitted, Rule27TimeLimitSourceInScope,
    Rule27ExpiryConsequencesAdjustmentCompliant,
    Rule27ExpiryConsequencesAdjustmentAvailable,
    Rule27LateExtensionPermitted]


def form21BidDisputeReauctionedWorkflowFixture :
    Form21AuctionToRegistrationWorkflow2024 :=
  { form21AuctionToRegistrationCompleteFixture with
    bidAndSheriff :=
      { form21AuctionToRegistrationCompleteFixture.bidAndSheriff with
        bidDisputeArises := true
        propertyReauctionedAfterBidDispute := true } }

def form21SheriffRefusalReauctionedWorkflowFixture :
    Form21AuctionToRegistrationWorkflow2024 :=
  { form21AuctionToRegistrationCompleteFixture with
    bidAndSheriff :=
      { form21AuctionToRegistrationCompleteFixture.bidAndSheriff with
        sheriffSuspectsBidderUnableToPayDepositOrBalance := true
        sheriffRefusesBid := true
        propertyImmediatelyReauctionedAfterRefusal := true } }

def form21BidDisputeEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .bidDisputeArises
    eventDate := { year := 2026, month := 12, day := 1 }
    evidenceReference := "fixture:bid-dispute" }

def form21BidDisputeReauctionEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .propertyReauctionedAfterBidDispute
    eventDate := { year := 2026, month := 12, day := 2 }
    evidenceReference := "fixture:bid-dispute-reauction" }

def form21SheriffRefusalEventFixture : Form21AuctionToRegistrationEventRecord2024 :=
  { event := .sheriffRefusesBid
    eventDate := { year := 2026, month := 12, day := 1 }
    evidenceReference := "fixture:sheriff-refusal" }

def form21ImmediateReauctionAfterRefusalEventFixture :
    Form21AuctionToRegistrationEventRecord2024 :=
  { event := .propertyImmediatelyReauctionedAfterRefusal
    eventDate := { year := 2026, month := 12, day := 2 }
    evidenceReference := "fixture:immediate-reauction" }

def form21BidDisputeReauctionEventRecordsFixture :
    List Form21AuctionToRegistrationEventRecord2024 :=
  [ form21BidDisputeEventFixture
    , form21BidDisputeReauctionEventFixture
    , form21TransferRegisteredEventFixture ]

def form21SheriffRefusalReauctionEventRecordsFixture :
    List Form21AuctionToRegistrationEventRecord2024 :=
  [ form21SheriffRefusalEventFixture
    , form21ImmediateReauctionAfterRefusalEventFixture
    , form21TransferRegisteredEventFixture ]

theorem form21_auction_to_registration_accepts_bid_dispute_reauction_chronology :
    ValidForm21AuctionToRegistrationChronology2024
      form21BidDisputeReauctionedWorkflowFixture
      form21BidDisputeReauctionEventRecordsFixture = true := by decide

theorem form21_auction_to_registration_rejects_reauction_before_bid_dispute :
    ValidForm21AuctionToRegistrationChronology2024
      form21BidDisputeReauctionedWorkflowFixture
      [form21BidDisputeReauctionEventFixture,
       form21BidDisputeEventFixture,
       form21TransferRegisteredEventFixture] = false := by decide

theorem form21_auction_to_registration_accepts_sheriff_refusal_reauction_chronology :
    ValidForm21AuctionToRegistrationChronology2024
      form21SheriffRefusalReauctionedWorkflowFixture
      form21SheriffRefusalReauctionEventRecordsFixture = true := by decide

theorem form21_auction_to_registration_rejects_reauction_before_sheriff_refusal :
    ValidForm21AuctionToRegistrationChronology2024
      form21SheriffRefusalReauctionedWorkflowFixture
      [form21ImmediateReauctionAfterRefusalEventFixture,
       form21SheriffRefusalEventFixture,
       form21TransferRegisteredEventFixture] = false := by decide


end SouthAfricanUniformRules
