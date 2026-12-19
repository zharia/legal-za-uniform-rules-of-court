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
acknowledgement headings were corrected to section 309C(9). Form D is checked
against the Department-hosted original Rules PDF. The portal copies of Forms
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

end SouthAfricanUniformRules
