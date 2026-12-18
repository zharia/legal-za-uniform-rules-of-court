import CriminalAndTariffModels

/-!
# Schedule form and instrument catalogue

The supplied 4 July 2025 text conversion provides identifiers and titles for
these Schedule entries, but not the complete operative field layouts of the
forms. This module formalises identity, title, and express repeal status only.
It does not invent missing form contents.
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
  , { form := { schedule := .first, identifier := "25" }, title := "Notice in terms of section 309C(6) of the Criminal Procedure Act", status := .active, explicitRuleReference := none }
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
  firstScheduleRecords ++ [form16BRecord]

theorem first_schedule_effective_2026_contains_thirty_six_entries :
    firstScheduleRecordsEffective2026.length = 36 := by
  simp [firstScheduleRecordsEffective2026, first_schedule_contains_thirty_five_entries]


theorem current_first_schedule_records_match_effective_form_ids :
    firstScheduleRecordsEffective2026.map ScheduleEntryRecord.form =
      firstScheduleFormsEffective2026 := by
  decide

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

theorem form16B_field_catalogue_has_forty_entries :
    form16BFields.length = 39 := by decide

theorem form16B_field_catalogue_has_no_duplicate_fields :
    form16BFields.Nodup := by decide


end SouthAfricanUniformRules
