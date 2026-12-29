# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 3017 declarations across 192 module/section groups; 182 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 273 |
| lean/RuleSpecificModels.lean | 1780 |
| lean/CivilActionSequenceModels.lean | 94 |
| lean/TrialAndRemedialModels.lean | 376 |
| lean/CriminalAndTariffModels.lean | 194 |
| lean/ScheduleFormCatalogue.lean | 188 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **3017** |

## Declaration-by-declaration inventory

### lean/ProceduralFramework.lean — Complete rule identifier catalogue

**Declarations:** 11  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- inductive RuleId (L16)
- def allRuleIds (L27)
- def RuleId (L38)
- def RuleId (L58)
- def RuleId (L64)
- theorem rule_catalogue_has_no_duplicate_identifiers (L67)
- theorem lettered_rule_reference_retains_suffix (L70)
- theorem ejustice_rules_retain_distinct_lettered_references (L73)
- theorem rule_catalogue_contains_seventy_one_base_rules (L76)
- theorem rule_catalogue_contains_ninety_one_identifiers (L79)
- theorem rule_catalogue_contains_twenty_lettered_identifiers (L82)

### lean/ProceduralFramework.lean — Rule coverage is explicit and conservative

**Declarations:** 10  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive FormalisationStatus (L87)
- def ruleStatus (L95)
- theorem exactly_eighty_nine_rules_have_partial_models (L100)
- def ruleIsRepealed (L103)
- theorem rule_nine_was_repealed_effective_1_january_2013 (L106)
- def rulesWithFoundationalOrPartialModels (L109)
- def catalogueOnlyRules (L115)
- theorem no_rules_are_catalogue_only (L118)
- def repealedRules (L121)
- theorem exactly_one_rule_is_repealed (L124)

### lean/ProceduralFramework.lean — Normative modality and procedural semantics

**Declarations:** 14  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- inductive NormativeForce (L130)
- inductive ProceduralActor (L137)
- inductive ProceduralArtefact (L156)
- inductive ProceduralStage (L173)
- inductive ProceduralAction (L190)
- inductive TimeUnit (L210)
- def rule1DefaultDayUnit (L224)
- theorem rule1_unqualified_day_period_defaults_to_court_days (L226)
- structure TimeRequirement (L229)
- structure ProceduralTransition (L236)
- def TransitionApplicable (L249)
- theorem transition_effect_follows_from_recorded_precondition (L252)
- def IsDiscretionary (L260)
- theorem discretionary_transition_is_not_mandatory (L263)

### lean/ProceduralFramework.lean — Calendar and deadline engine

**Declarations:** 16  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eligibleDays (L272)
- def countInUnit (L278)
- theorem court_day_period_never_exceeds_calendar_day_period (L281)
- theorem clear_court_day_count_never_exceeds_clear_calendar_day_count (L287)
- structure DeadlineSpecification (L295)
- def trimDeadlineBoundaries (L307)
- def isEligibleDeadlineDay (L317)
- def countDeadlineDays (L331)
- def deadlineSatisfied (L341)
- def exampleRule19Deadline (L349)
- def exampleMondayTuesdayWednesday (L359)
- theorem deadline_excludes_trigger_day_and_counts_following_court_days (L364)
- def exampleWeekendDeadline (L368)
- theorem court_day_deadline_excludes_weekend_days (L374)
- def Rule1CourtDayRequirement (L575)
- theorem court_day_deadline_excludes_weekends_by_definition (L578)

### lean/ProceduralFramework.lean — Gregorian calendar arithmetic

**Declarations:** 20  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure GregorianDate (L591)
- def gregorianLeapYear (L597)
- def gregorianDaysInMonth (L600)
- def validGregorianDate (L607)
- inductive MonthEndPolicy (L611)
- def addGregorianMonths (L618)
- def addGregorianYears (L634)
- def gregorianDaysBeforeYear (L638)
- def gregorianDaysBeforeMonth (L643)
- def gregorianOrdinal (L660)
- def elapsedGregorianDays (L668)
- theorem gregorian_year_1900_is_not_leap (L674)
- theorem gregorian_year_2000_is_leap (L677)
- theorem january_2025_plus_one_month_clamps_to_february_end (L680)
- theorem january_2025_plus_one_month_rejects_missing_day_when_strict (L685)
- theorem leap_day_plus_one_year_clamps_to_february_end (L689)
- theorem leap_year_february_day_difference (L694)

### lean/ProceduralFramework.lean — South African statutory public-holiday calendar

**Declarations:** 74  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def nextGregorianDate (L711)
- def addGregorianDays (L720)
- def previousGregorianDate (L727)
- def subtractGregorianDays (L738)
- structure GregorianDateTime (L747)
- def validGregorianDateTime (L753)
- def addGregorianMinutes (L756)
- def addGregorianHours (L766)
- def resolveSouthAfricanDateTimeDeadline (L771)
- def resolveSouthAfricanCalendarPeriod (L780)
- def gregorianEasterSunday (L790)
- def weekdayFromGregorianOrdinal (L812)
- def weekdayOfGregorianDate (L822)
- def southAfricanStatutoryPublicHolidays (L827)
- structure SouthAfricanPublicHolidayDeclaration (L855)
- def southAfricanPublicHolidayDeclarations1999To2026 (L862)
- def observedMondayAfterPublicHolidays (L933)
- def southAfricanDeclaredPublicHolidays (L940)
- theorem south_african_public_holiday_declaration_catalogue_has_seventeen_dates (L946)
- theorem public_holiday_catalogue_contains_2026_local_government_election_day (L949)
- theorem public_holiday_catalogue_contains_1999_election_day (L954)
- theorem public_holiday_catalogue_contains_2004_election_day (L958)
- theorem public_holiday_catalogue_contains_2006_election_day (L962)
- theorem public_holiday_catalogue_contains_2008_additional_day (L966)
- theorem public_holiday_catalogue_contains_2009_election_day (L970)
- theorem public_holiday_catalogue_contains_2011_election_day (L974)
- theorem public_holiday_catalogue_contains_2011_year_end_day (L978)
- def isSouthAfricanPublicHoliday (L984)
- def southAfricanCalendarDay (L992)
- theorem subtract_one_day_crosses_back_into_leap_february (L1000)
- theorem subtracting_before_gregorian_epoch_returns_none (L1004)
- theorem subtracting_zero_days_rejects_invalid_date (L1007)
- theorem weekday_of_2026_new_years_day_is_thursday (L1010)
- theorem add_90_minutes_crosses_year_boundary (L1014)
- theorem add_minutes_crosses_into_gregorian_leap_day (L1020)
- theorem invalid_hour_is_rejected (L1026)
- theorem add_month_clamps_january_31_to_february_end (L1031)
- theorem add_month_can_reject_shorter_target_month (L1035)
- theorem add_month_respects_leap_february (L1039)
- theorem add_year_clamps_leap_day (L1043)
- theorem exact_two_hour_deadline_crosses_midnight (L1047)
- theorem calendar_month_deadline_uses_explicit_clamp_policy (L1054)
- theorem gregorian_easter_sunday_2026_is_5_april (L1061)
- theorem south_african_good_friday_2026_is_public_holiday (L1065)
- theorem south_african_family_day_2026_is_public_holiday (L1069)
- theorem south_african_womens_day_2026_observed_on_monday (L1073)
- theorem boxing_day_2026_saturday_has_no_automatic_monday_observance (L1078)
- theorem south_african_election_day_2026_is_public_holiday (L1082)
- theorem south_african_calendar_marks_2026_election_day_as_holiday (L1086)
- theorem south_african_election_day_2024_is_public_holiday (L1091)
- theorem south_african_extra_holiday_2023_is_public_holiday (L1095)
- theorem south_african_extra_holiday_2022_is_public_holiday (L1099)
- theorem south_african_1999_new_years_eve_is_public_holiday (L1103)
- theorem south_african_2000_january_2_is_public_holiday (L1106)
- theorem south_african_2000_january_3_observed_holiday_is_public_holiday (L1109)
- theorem south_african_election_day_2014_is_public_holiday (L1112)
- theorem south_african_election_day_2016_is_public_holiday (L1115)
- theorem south_african_election_day_2019_is_public_holiday (L1118)
- theorem south_african_election_day_2021_is_public_holiday (L1121)
- theorem caller_supplied_sunday_proclamation_observes_monday (L1125)
- theorem additional_proclaimed_holiday_is_respected (L1129)
- structure DatedCourtCalendarDay (L1140)
- structure CourtTermWindow (L1155)
- inductive CourtTermStatus (L1164)
- def courtDateBetweenInclusive (L1171)
- def highCourtTermWindows2021To2027 (L1176)
- def validCourtTermWindow (L1205)
- theorem high_court_term_windows_2021_to_2027_has_28_entries (L1213)
- theorem high_court_term_windows_2021_to_2027_dates_are_valid (L1216)
- structure CourtEasterRecess (L1219)
- def highCourtEasterRecesses2021To2027 (L1225)
- def validCourtEasterRecess (L1234)
- theorem high_court_easter_recess_catalogue_has_seven_entries (L1239)
- theorem high_court_easter_recess_dates_are_valid (L1242)

### lean/ProceduralFramework.lean — Chief Justice Directive 1/2025 — 2028 to 2036

**Declarations:** 79  
**Rule/source references:** [Chief Justice Directive 1/2025 calendar record](PUBLIC_HOLIDAY_CALENDAR.md)

- def highCourtTermWindows2028To2036 (L1251)
- theorem high_court_term_windows_2028_to_2036_has_36_entries (L1289)
- theorem high_court_term_windows_2028_to_2036_dates_are_valid (L1292)
- def highCourtEasterRecesses2028To2036 (L1295)
- theorem high_court_easter_recess_catalogue_2028_to_2036_has_nine_entries (L1306)
- theorem high_court_easter_recess_dates_2028_to_2036_are_valid (L1309)
- def highCourtTermWindows2021To2036 (L1312)
- def highCourtEasterRecesses2021To2036 (L1315)
- theorem high_court_term_windows_2021_to_2036_has_64_entries (L1318)
- theorem high_court_easter_recess_catalogue_2021_to_2036_has_sixteen_entries (L1321)
- def highCourtTermStatus2021To2036 (L1324)
- theorem high_court_2028_january_17_starts_first_term (L1343)
- theorem high_court_2029_april_1_is_easter_recess (L1347)
- theorem high_court_2036_april_11_is_easter_recess (L1351)
- theorem high_court_2036_december_7_ends_fourth_term (L1355)
- def highCourtTermStatus2021To2027 (L1359)
- theorem high_court_2022_april_15_is_easter_recess (L1378)
- theorem high_court_2023_april_10_is_easter_recess (L1383)
- theorem high_court_2025_april_20_is_easter_recess (L1388)
- theorem high_court_2024_january_22_flags_published_term_recess_overlap (L1393)
- theorem high_court_2021_january_18_starts_first_term (L1398)
- theorem high_court_2023_december_4_starts_fourth_recess (L1403)
- theorem high_court_2024_april_1_is_easter_recess (L1408)
- theorem high_court_2025_december_10_is_fourth_recess (L1413)
- theorem high_court_2026_april_5_is_easter_recess (L1418)
- theorem high_court_2026_april_13_starts_second_term (L1423)
- theorem high_court_2027_march_29_is_easter_recess (L1428)
- theorem high_court_2027_april_12_starts_second_term (L1433)
- theorem high_court_2028_january_18_is_outside_published_window (L1438)
- theorem gregorian_easter_sunday_2027_is_28_march (L1442)
- theorem south_african_good_friday_2027_is_public_holiday (L1446)
- theorem south_african_family_day_2027_is_public_holiday (L1449)
- theorem south_african_goodwill_day_2027_observed_on_monday (L1452)
- theorem south_african_human_rights_day_2027_observed_on_monday (L1456)
- def southAfricanDatedCalendar (L1463)
- def southAfricanDeadlineCalendar (L1478)
- def countSouthAfricanDeadlineDays (L1488)
- def countSouthAfricanDeadlineDaysBackward (L1512)
- def resolveSouthAfricanDeadlineStart (L1534)
- inductive DeadlineExpiryAdjustment (L1551)
- def directCalendarDeadlineExpiry (L1559)
- def isSouthAfricanCourtDayDate (L1572)
- theorem local_government_election_day_2026_is_not_a_court_day (L1579)
- def adjustSouthAfricanDeadlineExpiry (L1583)
- def resolveSouthAfricanDeadlineExpiry (L1598)
- def southAfricanDeadlineSatisfiedBetween (L1630)
- theorem rule19_two_court_days_after_easter_trigger_are_counted (L1637)
- theorem rule19_easter_period_satisfies_two_court_day_requirement (L1642)
- theorem calendar_day_period_counts_weekend_and_holiday_dates (L1647)
- def exampleChristmasCalendarDayDeadline (L1655)
- theorem rule1_adjusts_saturday_expiry_to_next_court_day (L1660)
- theorem rule1_adjusts_sunday_expiry_past_observed_public_holiday (L1665)
- theorem deadline_without_rule1_adjustment_retains_calendar_expiry (L1670)
- theorem court_day_deadline_resolves_to_actual_date (L1675)
- theorem non_day_deadline_units_are_not_approximated_as_days (L1680)
- def exampleClearCalendarDeadline (L1691)
- def exampleClearCourtDeadline (L1698)
- theorem clear_calendar_days_exclude_both_interval_boundaries (L1705)
- theorem clear_calendar_days_include_weekends_unless_rule_excludes_them (L1710)
- theorem clear_court_days_exclude_weekends_and_public_holidays (L1715)
- theorem explicitly_excluded_weekday_is_not_counted (L1720)
- theorem declared_one_off_holiday_is_excluded_from_court_day_count (L1729)
- theorem invalid_trigger_date_has_no_deadline_expiry (L1735)
- theorem bounded_search_returns_none_when_period_cannot_fit (L1739)
- theorem bounded_rule1_adjustment_returns_none_when_no_court_day_found (L1743)
- theorem starts_after_trigger_flag_excludes_trigger_even_without_legacy_boundary_flag (L1747)
- theorem starts_after_trigger_flag_drives_calendar_expiry (L1756)
- theorem caller_excluded_date_disables_calendar_day_fast_path (L1765)
- theorem invalid_gregorian_month_is_rejected (L1774)
- theorem february_29_is_valid_only_in_leap_year (L1777)
- def exampleSouthAfricanEasterCalendar2026 (L1781)
- def termBoundaryCourtDate (L1787)
- theorem south_african_calendar_moves_good_friday_term_commencement_to_tuesday (L1805)
- theorem south_african_calendar_counts_good_friday_and_family_day_as_holidays (L1812)
- def exampleRule2CommencementCalendar (L1825)
- theorem rule2_commencement_moves_to_next_succeeding_court_day (L1836)
- theorem rule2_conclusion_moves_to_preceding_court_day (L1843)
- def exampleRule2PublicHolidayCalendar (L1850)
- theorem rule2_commencement_skips_public_holiday (L1863)

### lean/ProceduralFramework.lean — Express repeal provenance

**Declarations:** 11  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure RepealProvenance (L1877)
- def expressRepealProvenance (L1885)
- structure ReinstatementProvenance (L1905)
- def expressReinstatementProvenance (L1912)
- theorem express_reinstatement_provenance_has_one_entry (L1915)
- structure OmissionProvenance (L1918)
- def expressOmissionProvenance (L1926)
- theorem express_omission_provenance_has_two_entries (L1932)
- theorem express_repeal_provenance_has_four_entries (L1935)
- theorem rule57_repealed_subrules_are_12_and_16 (L1938)
- theorem rule7_repealed_provision_is_5b (L1943)

### lean/ProceduralFramework.lean — Version and amendment provenance

**Declarations:** 3  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure SourceVersion (L1949)
- def suppliedConsolidation (L1956)
- structure AmendmentRecord (L1962)

### lean/ProceduralFramework.lean — Dated amendment provenance — 2025 to 2026

**Declarations:** 2  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- def recentAmendments2025To2026 (L1975)
- theorem recent_amendment_provenance_has_twenty_three_entries (L2001)

### lean/ProceduralFramework.lean — Schedule identity and provenance

**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- inductive ScheduleId (L2007)
- structure ScheduleFormId (L2012)
- def firstScheduleForms (L2017)
- def secondScheduleForms (L2024)
- theorem first_schedule_forms_are_schedule_qualified (L2028)
- theorem second_schedule_forms_are_schedule_qualified (L2034)

### lean/ProceduralFramework.lean — Current First Schedule overlay effective 3 July 2026

**Declarations:** 2  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- def firstScheduleFormsEffective2026 (L2043)
- theorem first_schedule_effective_2026_has_thirty_six_forms (L2048)

### lean/ProceduralFramework.lean — Instrument-level amendment chronology

**Declarations:** 6  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure HistoricalAmendmentInstrument (L2062)
- def amendmentInstrumentChronology1965To2026 (L2070)
- def validHistoricalAmendmentInstrument (L2195)
- theorem amendment_instrument_chronology_has_123_records (L2201)
- theorem amendment_instrument_chronology_dates_are_valid (L2205)
- theorem amendment_instrument_chronology_includes_july_2026_rule54 (L2209)

### lean/ProceduralFramework.lean — Rule 1 — operative definitions

**Declarations:** 6  
**Rule/source references:** [Rule 1, Uniform Rules of Court, source transcription lines 310–357](../Uniform-Rules-of-Court.md#L310-L357); current day-unit and court-day calculations are also enforced by the deadline engine.

- structure Rule1DefinitionFacts (L384)
- def Rule1DefinitionsCompliant (L402)
- theorem rule1_deliver_requires_service_and_original_filing (L420)
- theorem rule1_party_definition_includes_attorney_as_context_requires (L427)
- theorem rule1_registrar_includes_assistant_registrar (L434)
- theorem rule1_court_day_excludes_weekends_and_public_holidays (L441)

**Proof boundary:** records the baseline definition set for action, application, legal practitioners, combined summons, civil court, deliver, judge, Master, mutatis mutandis, party, registrar, sheriff and court day. The GN R.6504/2025 class-action overlay is modelled separately. Full definition/version reconciliation for all later amendments remains open.

### lean/RuleSpecificModels.lean — Rule 53 — 2026 decision-maker and record access

**Declarations:** 3  
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)


- structure AdvocateAdmissionApplication (L18)
- def ValidAdvocateAdmissionApplication (L25)
- theorem advocate_admission_requires_six_weeks_notice (L33)
- structure AuthorityChallenge (L40)
- def ValidAuthorityChallenge (L47)
- theorem late_authority_challenge_requires_leave_good_cause_and_prejudgment (L51)
- structure AuthorityChallengeEffect (L61)
- def ValidAuthorityChallengeEffect (L66)
- def CourtMayPostponeForAuthorityProof (L71)
- structure AppealSetDownPowerOfAttorney (L75)
- def ValidAppealSetDownPowerOfAttorney (L82)
- structure AppealAdvocateInstructionPower (L92)
- def ValidAppealAdvocateInstructionPower (L97)
- structure PowerOfAttorneyExecution (L103)
- def ValidPowerOfAttorneyExecution (L111)
- structure StateAttorneyPowerException (L120)
- def ValidStateAttorneyPowerException (L125)
- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)
- inductive PartyStatusEvent (L150)
- def StatusEventAloneTerminates (L157)
- theorem rule15_status_event_alone_does_not_terminate (L159)
- structure CombinedSummonsResponse (L167)
- def ValidCombinedSummonsResponse (L173)
- theorem combined_summons_response_obligation (L179)
- structure PleadingContent (L186)
- def ValidPleadingContent (L190)
- theorem valid_pleading_states_material_facts (L194)
- structure BarNotice (L201)
- def PartyIsBarred (L208)
- theorem five_day_bar_notice_requires_default (L213)
- structure ExtensionOrCondonation (L217)
- def ValidExtensionOrCondonation (L222)
- theorem rule27_relief_requires_good_cause (L225)
- structure IrregularStepChallenge (L231)
- def ValidIrregularStepChallenge (L237)
- theorem irregular_step_challenge_requires_no_knowing_further_step (L243)
- structure NonComplianceNotice (L247)
- def ValidNonComplianceNotice (L252)
- theorem rule30A_requires_ten_day_notice (L255)
- structure DiscoveryDemand (L261)
- def ValidDiscoveryDemand (L268)
- theorem discovery_demand_has_twenty_day_response_period (L273)
- structure Rule35DiscoveryAffidavit (L278)
- def ValidRule35DiscoveryAffidavit (L290)
- structure Rule35FurtherDiscoveryNotice (L302)
- def ValidRule35FurtherDiscoveryNotice (L310)
- structure Rule35UndisclosedDocumentUse (L318)
- def ValidRule35UndisclosedDocumentUse (L324)
- structure Rule35RAFDiscovery (L329)
- def ValidRule35RAFDiscovery (L335)
- structure Rule35InspectionNotice (L341)
- def ValidRule35InspectionNotice (L353)
- structure Rule35FailureToDiscover (L364)
- def ValidRule35FailureToDiscover (L371)
- structure Rule35TrialDocumentParticulars (L377)
- def ValidRule35TrialDocumentParticulars (L383)
- structure Rule35DocumentAdmissionNotice (L390)
- def ValidRule35DocumentAdmissionNotice (L399)
- structure Rule35OriginalDocumentProduction (L411)
- def ValidRule35OriginalDocumentProduction (L418)
- structure Rule35CourtOrderedProduction (L425)
- def ValidRule35CourtOrderedProduction (L430)
- structure Rule35PleadingReferenceNotice (L435)
- def ValidRule35PleadingReferenceNotice (L449)
- structure Rule35ApplicationDiscovery (L458)
- def ValidRule35ApplicationDiscovery (L463)
- structure Rule35PleadingInspection (L469)
- def ValidRule35PleadingInspection (L481)
- inductive Rule35DefinedDocument (L490)
- structure MedicalExaminationObjection (L501)
- def ValidMedicalExaminationObjection (L514)
- structure MedicalRecordsDisclosure (L527)
- def ValidMedicalRecordsDisclosure (L534)
- structure FurtherMedicalExamination (L539)
- def ValidFurtherMedicalExamination (L545)
- structure DeathClaimMedicalExamination (L550)
- def ValidDeathClaimMedicalExamination (L556)
- structure PropertyInspectionNotice (L562)
- def ValidPropertyInspectionNotice (L569)
- structure PropertyInspectionResponse (L575)
- def ValidPropertyInspectionResponse (L581)
- structure PropertyInspectionObjection (L589)
- def ValidPropertyInspectionObjection (L594)
- structure Rule36ExaminationReport (L599)
- def ValidRule36ExaminationReport (L609)
- structure JointExpertAppointmentAndMinute (L618)
- def ValidJointExpertAppointmentAndMinute (L625)
- structure Rule36PlanOrPhotographNotice (L633)
- def ValidRule36PlanOrPhotographNotice (L644)
- structure PreTrialPreparation (L658)
- def ValidPreTrialPreparation (L672)
- theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial (L684)
- structure PreTrialConferenceNoticeSequence (L689)
- def ValidPreTrialConferenceNoticeSequence (L697)
- structure PreTrialPartyPreparationList (L706)
- def ValidPreTrialPartyPreparationList (L712)
- structure PreTrialConferenceMinutesContent (L718)
- def ValidPreTrialConferenceMinutesContent (L734)
- structure JudicialPreTrialConference (L750)
- def ValidJudicialPreTrialConference (L762)
- structure PreTrialCostsAndDirections (L775)
- def ValidPreTrialCostsAndDirections (L787)
- inductive MediationPosition (L800)
- structure MediationNotice (L806)
- def ValidMediationNotice (L821)
- theorem mediation_notice_is_not_filed_with_registrar (L832)
- structure MediationReferral (L837)
- def ValidMediationReferral (L844)
- theorem mediation_after_commencement_requires_leave (L851)
- structure MediationElectionMinuteAndAgreement (L867)
- def ValidMediationElectionMinuteAndAgreement (L877)
- structure PartialMediationElection (L889)
- def ValidPartialMediationElection (L898)
- structure MediationTimeLimitSuspension (L905)
- def ValidMediationTimeLimitSuspension (L918)
- structure MediationConfidentiality (L942)
- def ValidMediationConfidentiality (L950)
- structure MediationCompletionJointMinute (L958)
- def ValidMediationCompletionJointMinute (L969)
- structure MediationFeeAllocation (L981)
- def ValidMediationFeeAllocation (L986)
- structure ImmovableExecutionGate (L994)
- def ValidOrdinaryImmovableExecution (L998)
- structure ResidentialExecutionApplication (L1001)
- def ValidResidentialExecutionApplication (L1006)
- theorem residential_execution_requires_court_consideration (L1012)
- structure ImmovableExecutionWrit (L1020)
- def ValidImmovableExecutionWrit (L1030)
- structure ImmovableAttachmentProcedure (L1041)
- def ValidImmovableAttachmentProcedure (L1060)
- structure PreferentCreditorSaleNotice (L1079)
- def ValidPreferentCreditorSaleNotice (L1091)
- structure ImmovableSaleTimetable (L1103)
- def ValidImmovableSaleTimetable (L1129)
- structure ImmovableSaleCompletion (L1156)
- def ValidImmovableSaleCompletion (L1195)
- structure TaxationReviewTimetable (L1230)
- def ValidTaxationReviewTimetable (L1237)
- structure ProvisionalSentenceSummons (L1248)
- def ValidProvisionalSentenceSummons (L1257)
- structure Rule8IssuanceAndDocuments (L1270)
- def ValidRule8IssuanceAndDocuments (L1277)
- theorem rule8_3_requires_all_foundation_documents_served (L1283)
- structure Rule8PlaintiffSetDown (L1289)
- def ValidRule8PlaintiffSetDown (L1293)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1296)
- structure Rule8DefendantResponse (L1302)
- def ValidRule8DefendantResponse (L1309)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1316)
- structure ProvisionalSentenceDefence (L1325)
- def ValidProvisionalSentenceDefence (L1331)
- structure PrincipalCaseEntry (L1338)
- def MayEnterPrincipalCase (L1348)
- def ValidPrincipalCaseEntry (L1353)
- structure Rule8PrincipalCasePleadingSequence (L1366)
- def ValidRule8PrincipalCasePleadingSequence (L1376)
- theorem rule8_11_timely_notice_deems_combined_summons (L1392)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1401)
- structure ProvisionalSentenceAdmission (L1414)
- def ValidProvisionalSentenceAdmission (L1420)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1426)
- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1430)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1437)
- def Rule8AdmissionJudgmentNormativeForce (L1443)
- theorem rule8_6_judgment_power_is_discretionary (L1445)
- structure ProvisionalSentenceSignatureEvidence (L1448)
- def ValidProvisionalSentenceSignatureEvidence (L1453)
- structure Rule8OralEvidenceDiscretion (L1460)
- def MayHearRule8OralEvidence (L1464)
- def Rule8OralEvidenceNormativeForce (L1467)
- theorem rule8_oral_evidence_power_is_discretionary (L1469)
- theorem rule8_oral_evidence_requires_relevant_issue (L1472)
- structure ProvisionalSentenceRefusal (L1477)
- def ValidProvisionalSentenceRefusal (L1485)
- def Rule8RefusalPleaOrderNormativeForce (L1492)
- def Rule8RefusalCostsOrderNormativeForce (L1493)
- theorem rule8_8_plea_order_power_is_discretionary (L1495)
- theorem rule8_8_costs_order_power_is_discretionary (L1498)
- structure ProvisionalSentenceRestitutionSecurity (L1501)
- def ValidProvisionalSentenceRestitutionSecurity (L1507)
- structure Rule8RestitutionSecurityDemand (L1522)
- def ValidRule8RestitutionSecurityDemand (L1528)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1534)
- structure Rule8PrincipalCaseGateway (L1541)
- def MayEnterRule8PrincipalCase (L1548)
- theorem rule8_principal_case_requires_payment_or_security_default (L1553)
- theorem rule8_security_default_is_not_inferred_without_demand (L1560)
- structure ActionConsolidation (L1626)
- def MayConsolidateActions (L1632)
- structure InterventionApplication (L1638)
- def MayApplyToIntervene (L1643)
- structure ThirdPartyNotice (L1649)
- def ValidThirdPartyNotice (L1660)
- inductive LitigantEntity (L1669)
- structure EntityProceeding (L1675)
- def ValidEntityProceeding (L1679)
- structure PartnerParticularsRequest (L1682)
- def ValidPartnerParticularsResponse (L1687)
- structure AttorneyRepresentationNotice (L1693)
- def ValidAttorneyRepresentationNotice (L1698)
- structure AttorneyWithdrawal (L1703)
- def ValidAttorneyWithdrawal (L1710)
- structure ConstitutionalIssueNotice (L1717)
- def ValidConstitutionalIssueNotice (L1724)
- structure AmicusConsentAdmission (L1731)
- def ValidAmicusConsentAdmission (L1738)
- structure AmicusApplicationWithoutConsent (L1743)
- def ValidAmicusApplicationWithoutConsent (L1750)
- structure Rule30ApplicationNotice (L1764)
- def ValidRule30ApplicationNotice (L1768)
- structure Rule30HearingOutcome (L1771)
- def ValidRule30HearingOutcome (L1777)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1782)
- structure Rule30OrderCompliance (L1788)
- def ValidRule30OrderCompliance (L1794)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1798)
- structure Rule30ADefaultNotice (L1806)
- def ValidRule30ADefaultNotice (L1812)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1818)
- inductive Rule30ARelief (L1823)
- structure Rule30AApplicationOutcome (L1829)
- def ValidRule30AApplicationOutcome (L1836)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1841)
- inductive CourtFilingChannel (L1852)
- inductive EJusticeActivity (L1858)
- def eJusticeActivities (L1867)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1876)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1879)
- structure EJusticeCourtContext (L1882)
- def EJusticeAppliesByDefault (L1888)
- def ValidChannelForExistingCase (L1891)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1901)
- theorem ejustice_legacy_case_may_remain_conventional (L1911)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1921)
- structure EJusticeLegacyCaseTransition2026 (L1935)
- def ValidEJusticeLegacyCaseTransition2026 (L1940)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1948)
- structure EJusticeServiceContext (L1959)
- def ValidEJusticeService (L1972)
- theorem registered_user_service_uses_ejustice_unless_exception (L1981)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L1989)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2000)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2011)
- structure Rule49LeaveApplication2026 (L2021)
- def ValidRule49LeaveApplication2026 (L2035)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2047)
- structure Rule49ReasonsRequest2026 (L2065)
- def ValidRule49ReasonsRequest2026 (L2071)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2078)
- structure Rule30ChallengeTimeline (L2097)
- def ValidRule30ChallengeTimeline (L2105)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2114)
- def rule30CourtDayDeadlineSpecification (L2129)
- def rule30NoticeDeadlineSpecification (L2140)
- def rule30CurePeriodSpecification (L2144)
- def rule30ApplicationWindowSpecification (L2148)
- def rule30NoticeExpiry (L2152)
- def rule30CureExpiry (L2156)
- def rule30ApplicationExpiry (L2160)
- def gregorianDateOnOrBefore (L2165)
- def gregorianDateStrictlyAfter (L2170)
- structure Rule30ChallengeDates (L2175)
- def ValidRule30ChallengeDates (L2184)
- theorem rule30_notice_expiry_uses_ten_court_days (L2202)
- theorem rule30_cure_expiry_counts_ten_court_days (L2206)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2210)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2214)
- theorem rule30_date_timeline_rejects_late_notice (L2223)
- theorem rule30_date_timeline_rejects_application_after_window (L2232)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2241)
- def ruleCourtDayDeadlineSpecification (L2249)
- def eJusticeContactUpdateDeadlineSpecification (L2266)
- def eJusticeRejectionNoticeDeadlineSpecification (L2276)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2286)
- def eJusticeContactUpdateExpiry (L2296)
- def eJusticeRejectionNoticeExpiry (L2300)
- def eJusticeCorrectedResubmissionExpiry (L2304)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2309)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2314)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2319)
- def isRule6SeasonalExclusionDate (L2329)
- def rule6SeasonalExclusionDatesBetween (L2333)
- def rule6SeasonalExclusionDatesForSearch (L2341)
- def rule6CourtDayDeadlineSpecification (L2348)
- def rule6NoticeToOpposeDeadlineSpecification (L2359)
- def rule6MinimumHearingNoticeSpecification (L2363)
- def rule6AnsweringAffidavitDeadlineSpecification (L2367)
- def rule6SetDownApplicationDeadlineSpecification (L2371)
- def rule6SetDownApplicationExpiry (L2375)
- def rule6ReplyingAffidavitDeadlineSpecification (L2380)
- def rule6SeasonalDeadlineExpiry (L2384)
- def rule6MinimumHearingDate (L2392)
- def rule6NoticeToOpposeExpiry (L2396)
- def rule6AnsweringAffidavitExpiry (L2399)
- def rule6ReplyingAffidavitExpiry (L2404)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2409)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2414)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2418)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2422)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2426)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2430)
- def rule17CombinedSummonsPleadingDeadlineSpecification (L2444)
- def rule17CombinedSummonsPleadingExpiry (L2448)
- def isRule26SeasonalExclusionDate (L2453)
- def rule26SeasonalExclusionDatesBetween (L2457)
- def rule26SeasonalExclusionDatesForSearch (L2465)
- def rule26BarNoticeDeadlineSpecification (L2472)
- def rule26BarNoticeExpiry (L2482)
- def rule35DiscoveryDeadlineSpecification (L2489)
- def rule35DiscoveryExpiry (L2493)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2497)
- def rule35AdditionalDocumentResponseExpiry (L2501)
- def rule43RespondentReplyDeadlineSpecification (L2506)
- def rule43RespondentReplyExpiry (L2510)
- def rule43HearingNoticeLeadTimeSpecification (L2515)
- def rule43HearingNoticeLatestDate (L2519)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2524)
- def rule58ClaimParticularsEarliestDate (L2528)
- def rule58CourtApplicationMinimumPeriodSpecification (L2533)
- def rule58CourtApplicationEarliestDate (L2537)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2542)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2546)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2551)
- theorem rule35_discovery_period_is_20_court_days (L2555)
- theorem rule35_additional_document_response_is_10_court_days (L2559)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2563)
- theorem rule43_hearing_requires_10_court_days_notice (L2567)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2571)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2575)
- def rule28ObjectionDeadlineSpecification (L2584)
- def rule28ObjectionExpiry (L2588)
- def rule28LeaveApplicationDeadlineSpecification (L2592)
- def rule28LeaveApplicationExpiry (L2596)
- def rule28UnopposedAmendmentDeadlineSpecification (L2601)
- def rule28UnopposedAmendmentExpiry (L2605)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2610)
- def rule28CourtAuthorisedAmendmentExpiry (L2614)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2619)
- def rule28ConsequentialAdjustmentExpiry (L2623)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2628)
- def rule29TrialSetDownNoticeExpiry (L2632)
- def rule34OfferAcceptanceDeadlineSpecification (L2637)
- def rule34OfferAcceptanceExpiry (L2641)
- def rule34PerformanceDeadlineSpecification (L2646)
- def rule34PerformanceExpiry (L2650)
- def rule34JudgmentApplicationNoticeSpecification (L2655)
- def rule34JudgmentApplicationEarliestDate (L2659)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2664)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2668)
- def rule37PlaintiffPretrialNoticeSpecification (L2673)
- def rule37PlaintiffPretrialNoticeExpiry (L2677)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2682)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2686)
- def rule37ConferenceLatestDateSpecification (L2691)
- def rule37ConferenceLatestDate (L2695)
- def rule37PretrialDocumentsLatestDateSpecification (L2700)
- def rule37PretrialDocumentsLatestDate (L2704)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2709)
- def rule38WitnessDocumentLodgementExpiry (L2713)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2718)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2722)
- def rule38ThingLocationResponseDeadlineSpecification (L2727)
- def rule38ThingLocationResponseExpiry (L2731)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2736)
- def rule38ThingInspectionNoticeExpiry (L2740)
- theorem rule28_objection_period_is_10_court_days (L2745)
- theorem rule28_leave_application_period_is_10_court_days (L2749)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2753)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2757)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2761)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2765)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2769)
- theorem rule34_performance_period_is_10_court_days (L2773)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2777)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2781)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2785)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2789)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2793)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2797)
- theorem rule38_document_lodgement_period_is_10_court_days (L2801)
- theorem rule38_document_availability_notice_is_5_court_days (L2805)
- theorem rule38_thing_location_response_is_10_court_days (L2809)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2813)
- def rule47SecurityFurnishingDeadlineSpecification (L2819)
- def rule47SecurityFurnishingExpiry (L2823)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2828)
- def rule48TaxationReviewNoticeExpiry (L2832)
- def rule48StatedCaseSupplyDeadlineSpecification (L2837)
- def rule48StatedCaseSupplyExpiry (L2841)
- def rule48PartySubmissionsDeadlineSpecification (L2846)
- def rule48PartySubmissionsExpiry (L2850)
- def rule48TaxingMasterReportDeadlineSpecification (L2855)
- def rule48TaxingMasterReportExpiry (L2859)
- def rule48FurtherSubmissionsDeadlineSpecification (L2864)
- def rule48FurtherSubmissionsExpiry (L2868)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2873)
- def rule49ACriminalAppealNoticeExpiry (L2877)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2882)
- def rule51CriminalAppealHearingNoticeLatestDate (L2886)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2891)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2895)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2899)
- theorem rule48_party_submissions_period_is_15_court_days (L2903)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2907)
- theorem rule48_further_submissions_period_is_10_court_days (L2911)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2915)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2919)
- def rule46ReservePriceStipulationDeadlineSpecification (L2929)
- def rule46ReservePriceStipulationExpiry (L2933)
- def rule46SaleAfterAttachmentMinimumSpecification (L2938)
- def rule46SaleEarliestDate (L2942)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2947)
- def rule46SalePublicationLatestLeadTimeSpecification (L2951)
- def rule46SalePublicationEarliestDate (L2955)
- def rule46SalePublicationLatestDate (L2960)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2965)
- def rule46SheriffNoticeToCreditorsLatestDate (L2969)
- def rule46ConditionsPreparationLeadTimeSpecification (L2974)
- def rule46ConditionsPreparationLatestDate (L2978)
- def rule46FurtherConditionsLeadTimeSpecification (L2983)
- def rule46FurtherConditionsLatestDate (L2987)
- def rule46ConditionsSettlementLeadTimeSpecification (L2992)
- def rule46ConditionsSettlementLatestDate (L2996)
- def rule46ConditionsInspectionLeadTimeSpecification (L3001)
- def rule46ConditionsInspectionStartDate (L3005)
- def rule46ConditionsServiceLeadTimeSpecification (L3010)
- def rule46ConditionsServiceLatestDate (L3014)
- def rule46ConditionsModificationLeadTimeSpecification (L3019)
- def rule46ConditionsModificationLatestDate (L3023)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3028)
- def rule46ModificationApplicationNoticeExpiry (L3038)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3043)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3047)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3051)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3055)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3059)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3063)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3067)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3071)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3075)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3079)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3083)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3087)
- def rule36MedicalExaminationLeadTimeSpecification (L3094)
- def rule36MedicalExaminationEarliestDate (L3098)
- def rule36ExaminationObjectionDeadlineSpecification (L3103)
- def rule36ExaminationObjectionExpiry (L3107)
- def rule36MedicalRecordsDeadlineSpecification (L3112)
- def rule36MedicalRecordsExpiry (L3116)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3121)
- def rule36ReportExistenceNoticeExpiry (L3125)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3130)
- def rule36PlaintiffExpertNoticeExpiry (L3134)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3139)
- def rule36DefendantExpertNoticeExpiry (L3143)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3148)
- def rule36PlaintiffExpertSummaryExpiry (L3152)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3157)
- def rule36DefendantExpertSummaryExpiry (L3161)
- def rule36JointExpertMinuteDeadlineSpecification (L3166)
- def rule36JointExpertMinuteExpiry (L3170)
- def rule36PlanNoticeDeadlineSpecification (L3175)
- def rule36PlanNoticeExpiry (L3179)
- def rule36PlanAdmissionDeadlineSpecification (L3184)
- def rule36PlanAdmissionExpiry (L3188)
- def rule41AMediationCompletionDeadlineSpecification (L3193)
- def rule41AMediationCompletionExpiry (L3197)
- def rule41AMediationJointMinuteDeadlineSpecification (L3202)
- def rule41AMediationJointMinuteExpiry (L3206)
- def rule41AExtensionNoticeDeadlineSpecification (L3211)
- def rule41AExtensionNoticeExpiry (L3215)
- def rule45MovableSaleMinimumPeriodSpecification (L3220)
- def rule45MovableSaleEarliestDate (L3224)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3229)
- def rule45SheriffSaleNoticeLatestDate (L3233)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3238)
- def rule45SheriffSecondSaleNoticeLatestDate (L3242)
- def rule46ARespondentOppositionDeadlineSpecification (L3247)
- def rule46ARespondentOppositionExpiry (L3251)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3256)
- def rule46AEarliestHearingDate (L3260)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3266)
- def rule57CuratorAndMasterNoticeLatestDate (L3270)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3275)
- def rule68SheriffAccountTaxationRequestExpiry (L3279)
- def rule70TaxationInspectionPeriodSpecification (L3284)
- def rule70TaxationInspectionPeriodExpiry (L3288)
- def rule70TaxationObjectionDeadlineSpecification (L3296)
- def rule70TaxationObjectionExpiry (L3300)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3308)
- def rule70TaxationHearingNoticeLatestDate (L3312)
- structure Rule70TaxationDateContext (L3317)
- def rule70TaxationDatePermitted (L3325)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3331)
- theorem rule36_exam_objection_period_is_5_court_days (L3335)
- theorem rule36_medical_records_period_is_10_court_days (L3339)
- theorem rule36_report_notice_period_is_5_court_days (L3343)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3347)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3351)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3355)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3359)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3363)
- theorem rule36_plan_notice_period_is_60_court_days (L3367)
- theorem rule36_plan_admission_period_is_10_court_days (L3371)
- theorem rule41a_mediation_period_is_30_court_days (L3375)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3379)
- theorem rule41a_extension_notice_period_is_5_court_days (L3383)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3387)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3391)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3395)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3399)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3403)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3407)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3411)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3415)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3419)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3423)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3427)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3435)
- def rule36ExaminationReportDeadlineSpecification (L3447)
- def rule36ExaminationReportExpiry (L3457)
- def rule37BSetDownDeadlineSpecification (L3462)
- def rule37BSetDownExpiry (L3472)
- def rule37BRegistrarNoticeDeadlineSpecification (L3477)
- def rule37BRegistrarNoticeExpiry (L3487)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3492)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3496)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3500)
- theorem rule36_examination_report_period_is_two_calendar_months (L3504)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3508)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3512)
- def rule49AppellantSetDownDeadlineSpecification (L3516)
- def rule49RespondentSetDownDeadlineSpecification (L3520)
- def rule49AppellantSetDownExpiry (L3524)
- def rule49RespondentSetDownExpiry (L3529)
- structure Rule49SetDownDateTimeline (L3535)
- def ValidRule49SetDownDateTimeline (L3542)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3558)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3562)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3566)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3573)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3580)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3587)
- def rule49HearingNoticeLeadTimeSpecification (L3598)
- def rule49AppellantHeadsLeadTimeSpecification (L3602)
- def rule49RespondentHeadsLeadTimeSpecification (L3606)
- def rule49HearingNoticeLatestDate (L3610)
- def rule49AppellantHeadsLatestDate (L3615)
- def rule49RespondentHeadsLatestDate (L3620)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3625)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3629)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3633)
- def rule49LeaveApplicationDeadlineSpecification (L3637)
- def rule49LeaveExpiryFromOrder (L3641)
- def rule49LeaveExpiryFromReasons (L3645)
- structure Rule49LeaveApplicationDates (L3649)
- def ValidRule49LeaveApplicationDates (L3657)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3679)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3683)
- theorem rule49_leave_application_valid_on_order_deadline (L3687)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3695)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3703)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3711)
- structure EJusticeDocumentUpload2026 (L3726)
- def ValidEJusticeDocumentUpload2026 (L3746)
- structure EJusticeHyperlinkUse (L3766)
- def ValidEJusticeHyperlinkUse (L3773)
- structure EJusticeTechnicalFailure (L3779)
- def ValidEJusticeTechnicalFailure (L3786)
- structure EJusticeFilingReceipt (L3791)
- def ValidEJusticeFilingReceipt (L3798)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3804)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3811)
- structure EJusticeRejectedDocument (L3818)
- def ValidEJusticeRejectedDocument (L3825)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3831)
- structure Rule49SetDown2026 (L3845)
- def ValidRule49SetDown2026 (L3853)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3864)
- theorem rule49_appellant_setdown_application_within_60_days (L3870)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3876)
- structure Rule49AppealRecord2026 (L3884)
- def ValidRule49AppealRecord2026 (L3899)
- structure Rule49AppealHeads2026 (L3911)
- def ValidRule49AppealHeads2026 (L3923)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3932)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3939)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3951)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3965)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3983)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3992)
- structure Rule49RegistrarSetDown2026 (L4004)
- def ValidRule49RegistrarSetDown2026 (L4010)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4016)
- structure Rule49LapseConfirmation2026 (L4025)
- def ValidRule49LapseConfirmation2026 (L4030)
- theorem rule49_confirmation_application_requires_lapse (L4038)
- structure Rule49Reinstatement2026 (L4044)
- def ValidRule49Reinstatement2026 (L4050)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4057)
- inductive Rule49IntellectualPropertyAppealAct (L4069)
- inductive Rule49IntellectualPropertyAgentType (L4074)
- structure Rule49IntellectualPropertyAgentService (L4079)
- def ValidRule49IntellectualPropertyAgentService (L4085)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4095)
- structure Rule49StatutoryAppealScope2026 (L4106)
- def ValidRule49StatutoryAppealScope2026 (L4113)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4122)
- structure Rule49UrgentAppealDirection2026 (L4130)
- def ValidRule49UrgentAppealDirection2026 (L4136)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4143)
- structure Rule49SpecialCaseAppeal2026 (L4157)
- def ValidRule49SpecialCaseAppeal2026 (L4165)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4174)
- theorem rule49_court_may_require_whole_record_in_special_case (L4183)
- structure Rule49RecordOmissionAgreement2026 (L4192)
- def ValidRule49RecordOmissionAgreement2026 (L4202)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4214)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4224)
- theorem rule49_court_may_require_whole_record_after_omissions (L4231)
- structure EJusticeRegisteredUserDuties (L4243)
- def ValidEJusticeRegisteredUserDuties (L4250)
- structure EJusticeServiceDeskAssistance (L4257)
- def ValidEJusticeServiceDeskAssistance (L4267)
- inductive Rule4AServiceMethod2026 (L4282)
- structure Rule4ASubsequentService2026 (L4289)
- def ValidRule4ASubsequentService2026 (L4300)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4311)
- structure Rule6UrgentOrderReconsideration2026 (L4332)
- def ValidRule6UrgentOrderReconsideration2026 (L4341)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4347)
- structure Rule37DocumentPreparationAllocation2026 (L4356)
- def ValidRule37DocumentPreparationAllocation2026 (L4362)
- inductive Rule37AConferenceMethod2026 (L4369)
- structure Rule37ACaseManagementConference2026 (L4374)
- def ValidRule37ACaseManagementConference2026 (L4386)
- structure Rule49ACriminalAppealNotice2026 (L4404)
- def ValidRule49ACriminalAppealNotice2026 (L4414)
- structure Rule49ACriminalRecord2026 (L4426)
- def ValidRule49ACriminalRecord2026 (L4440)
- structure Rule50AppealSetDown2026 (L4451)
- def ValidRule50AppealSetDown2026 (L4468)
- theorem rule50_appellant_setdown_application_within_40_days (L4491)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4499)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4509)
- def rule50AppellantSetDownDeadlineSpecification (L4519)
- def rule50RespondentSetDownDeadlineSpecification (L4523)
- def rule50AppellantSetDownExpiry (L4527)
- def rule50RespondentSetDownExpiry (L4531)
- structure Rule50SetDownDateTimeline (L4535)
- def ValidRule50SetDownDateTimeline (L4545)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4564)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4568)
- theorem rule50_appellant_may_apply_on_day_forty (L4572)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4582)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4592)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4602)
- theorem rule50_respondent_may_apply_on_day_sixty (L4612)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4622)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4632)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4636)
- inductive Rule51ServiceChannel2026 (L4640)
- structure Rule51NoticeService2026 (L4647)
- def ValidRule51NoticeService2026 (L4654)
- structure Rule51IncarceratedAppellantNotice2026 (L4663)
- def ValidRule51IncarceratedAppellantNotice2026 (L4670)
- structure Rule52ReservedQuestionRecord2026 (L4679)
- def ValidRule52ReservedQuestionRecord2026 (L4693)
- inductive Rule53ReviewDecisionMaker2026 (L4712)
- structure Rule53ReviewRecordAccess2026 (L4721)
- def ValidRule53ReviewRecordAccess2026 (L4746)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4776)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4787)
- def rule53RecordDispatchDeadlineSpecification (L4975)
- def rule53RecordDispatchExpiry (L4979)
- structure Rule53RecordDispatchDates (L4983)
- def ValidRule53RecordDispatchDates (L4990)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4998)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5002)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5009)
- structure Rule53ReviewNoticeScope2026 (L5024)
- def ValidRule53ReviewNoticeScope2026 (L5034)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5043)
- inductive Rule53OppositionNoticeTrigger (L5061)
- inductive Rule6SetDownRoute2026 (L5069)
- structure Rule6SetDownProcedure2026 (L5076)
- def ValidRule6SetDownProcedure2026 (L5085)
- structure Rule53ReviewProcedure2026 (L5106)
- def ValidRule53ReviewProcedure2026 (L5134)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5160)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5167)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5176)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5186)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5193)
- def rule53ApplicantAmendmentDeadlineSpecification (L5200)
- def rule53OppositionNoticeDeadlineSpecification (L5204)
- def rule53OppositionAffidavitDeadlineSpecification (L5208)
- def rule53ReplyAffidavitDeadlineSpecification (L5212)
- def rule53ApplicantAmendmentExpiry (L5216)
- def rule53OppositionNoticeExpiry (L5220)
- def rule53OppositionAffidavitExpiry (L5224)
- def rule53ReplyAffidavitExpiry (L5229)
- def rule53DeadlineSatisfied (L5234)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5241)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5246)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5251)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5256)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5261)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5266)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5271)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5276)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5281)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5285)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5289)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5293)
- structure Rule62CourtFileAndBundle2026 (L5297)
- def ValidRule62CourtFileAndBundle2026 (L5318)
- structure EJusticeTrialExhibit2026 (L5342)
- def ValidEJusticeTrialExhibit2026 (L5349)
- structure EJusticeSystemScope2026 (L5357)
- def ValidEJusticeSystemScope2026 (L5366)
- structure EJusticeRegisteredUserReceipt2026 (L5372)
- def ValidEJusticeRegisteredUserReceipt2026 (L5382)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5393)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5400)
- theorem ejustice_registered_email_service_is_deemed_service (L5406)
- structure EJusticeAdjudication2026 (L5414)
- def ValidEJusticeAdjudication2026 (L5419)
- structure Rule49AppealSecurityApplication2026 (L5428)
- def ValidRule49AppealSecurityApplication2026 (L5435)
- theorem rule49_security_requires_good_cause_application (L5445)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5453)
- inductive Rule54IndictmentIssuer2026 (L5462)
- inductive Rule54NoticeAndDeliveryActor2026 (L5472)
- structure Rule54IndictmentProcess2026 (L5478)
- def ValidRule54IndictmentProcess2026 (L5492)
- inductive Rule54SubpoenaIssuer2026 (L5507)
- inductive Rule54SubpoenaServiceMethod2026 (L5513)
- inductive Rule54AgreedCopyTransmission2026 (L5521)
- structure Rule54CriminalSubpoena2026 (L5530)
- def Rule54ServiceMethodConditions2026 (L5562)
- def ValidRule54CriminalSubpoena2026 (L5572)
- theorem rule54_substituted_service_requires_qualified_recipient (L5602)
- theorem rule54_affixing_requires_closed_premises (L5613)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5625)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5636)
- structure Rule54ChangeOfTrialPlace2026 (L5647)
- def ValidRule54ChangeOfTrialPlace2026 (L5653)
- structure Rule54CommittedForSentence2026 (L5661)
- def ValidRule54CommittedForSentence2026 (L5666)
- structure Rule54UnpaidContemptFineWarrant2026 (L5671)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5678)
- structure ClassActionDefinition2025 (L5691)
- def ValidClassActionDefinition2025 (L5698)
- structure Rule41AMediationElectionNotice2025 (L5711)
- def ValidRule41AMediationElectionNotice2025 (L5726)
- inductive Rule3DayKind (L5752)
- inductive Rule3Transaction (L5759)
- structure Rule3RegistryAccess (L5766)
- def Rule3OrdinaryOfficeHours (L5773)
- def Rule3RestrictedFilingHours (L5777)
- def Rule3IsRestrictedTransaction (L5781)
- def Rule3OrdinarilyOpen (L5784)
- def Rule3MayAcceptAtAnyTime (L5791)
- def Rule3MustAcceptByJudicialDirection (L5794)
- def Rule3PermittedAccess (L5797)
- theorem rule3_saturday_is_not_ordinary_office_day (L5800)
- theorem rule3_sunday_is_not_ordinary_office_day (L5805)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5810)
- theorem rule3_process_filing_closes_at_15h (L5815)
- theorem rule3_judicial_direction_requires_acceptance (L5826)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5831)
- structure Rule5InstitutingProcessLeave (L5838)
- def Rule5InstitutingServicePermitted (L5843)
- structure Rule5LeaveApplication (L5847)
- def Rule5ValidLeaveApplication (L5856)
- structure Rule5LeaveOrder (L5863)
- def Rule5ValidPublicationOrder (L5871)
- structure Rule5NonInstitutingDocumentRequest (L5877)
- def Rule5ValidNonInstitutingLeaveRoute (L5885)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5892)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5901)
- theorem rule5_publication_requires_form1_approval_and_signature (L5908)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5916)
- structure Rule10AValidityChallenge (L5928)
- def Rule10ACompliantChallenge (L5936)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5944)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5950)
- structure Rule15PartyChange (L5960)
- def Rule15ProceedingsContinue (L5974)
- def Rule15ValidAdditionOrSubstitution (L5977)
- structure Rule15RepresentativeSuccession (L5986)
- def Rule15ValidRepresentativeSuccession (L5992)
- structure Rule15ReviewOfSubstitution (L5998)
- def Rule15TimelyReviewApplication (L6004)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L6007)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L6012)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L6018)
- inductive Rule4ServiceMethod (L6035)
- structure Rule4ServiceFacts (L6053)
- def Rule4ValidServiceMethod (L6074)
- theorem rule4_residence_service_requires_adult_in_charge (L6107)
- theorem rule4_employment_service_requires_adult_in_authority (L6114)
- theorem rule4_domicilium_left_only_when_no_person_present (L6121)
- theorem rule4_company_affixing_requires_no_willing_employee (L6128)
- theorem rule4_written_agent_requires_written_authority (L6135)
- theorem rule4_joint_representatives_each_must_be_served (L6142)
- structure Rule4InitiatingApplicationAttorneyService (L6152)
- def Rule4AttorneyOfRecordServicePermitted (L6157)
- inductive Rule4ListedForeignServiceCountry (L6163)
- structure Rule4ForeignServiceAuthority (L6178)
- def Rule4ForeignServiceAuthorityCompliant (L6194)
- structure Rule4ForeignServiceTransmission (L6210)
- def Rule4ForeignServiceTransmissionCompliant (L6219)
- structure Rule4ForeignServiceProof (L6229)
- def Rule4ForeignServiceProofCompliant (L6241)
- structure Rule4IncomingForeignServiceRequest (L6253)
- def Rule4IncomingForeignServiceRequestCompliant (L6268)
- structure Rule4ServiceProofFilingAndStateService (L6285)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6299)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6313)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6321)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6328)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6335)
- structure Rule4DomesticServiceReturnDetails (L6345)
- def Rule4DomesticServiceReturnDetailsCompliant (L6349)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6362)
- inductive Rule4ServiceDocumentKind (L6377)
- inductive Rule4Day (L6384)
- structure Rule4ServiceTiming (L6389)
- def Rule4SundayServicePermitted (L6395)
- def Rule4TimingCompliant (L6400)
- theorem rule4_sunday_civil_process_requires_direction (L6404)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6415)
- structure Rule4ExplanationAndReturn (L6421)
- def Rule4ExplanationDutySatisfied (L6425)
- theorem rule4_service_requires_explanation_and_record (L6429)
- structure Rule4AlternativeDirections (L6435)
- def Rule4AlternativeDirectionValid (L6442)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L6449)
- inductive Rule4ServiceProof (L6455)
- structure Rule4ProofFacts (L6461)
- def Rule4ProofOfServiceValid (L6469)
- theorem rule4_sheriff_service_proved_by_return (L6477)
- theorem rule4_non_sheriff_service_requires_affidavit (L6484)
- structure Rule8ProvisionalSentenceSummons (L6495)
- def Rule8ValidSummons (L6503)
- theorem rule8_summons_requires_at_least_ten_days (L6511)
- structure Rule8SetDownAndDefence (L6516)
- def Rule8SetDownCompliant (L6527)
- def Rule8CourtMayHearOralEvidence (L6530)
- def Rule8ValidDisputeAffidavit (L6533)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6538)
- structure Rule8AdmissionForFinalJudgment (L6544)
- def Rule8AdmissionSupportsFinalJudgment (L6551)
- structure Rule8RefusalAndSecurity (L6559)
- def Rule8SecurityCompliant (L6569)
- def Rule8MayEnterPrincipalCase (L6575)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6579)
- structure Rule8PrincipalCaseNotice (L6585)
- def Rule8PrincipalCaseCompliance (L6594)
- def Rule8DefaultConsequence (L6599)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6603)
- structure Rule10JoinderFacts (L6614)
- def Rule10ValidPlaintiffJoinder (L6623)
- def Rule10ValidDefendantJoinder (L6627)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6631)
- def Rule10SeparateTrialsAreDiscretionary (L6634)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6637)
- theorem rule10_defendant_joinder_requires_common_question (L6643)
- inductive Rule17ClaimType (L6650)
- inductive Rule17SummonsForm (L6655)
- def Rule17RequiredSummonsForm (L6660)
- structure Rule17SummonsParticulars (L6665)
- def Rule17SummonsFormCompliant (L6671)
- theorem rule17_liquidated_demand_uses_form9 (L6677)
- theorem rule17_other_claim_uses_form10_with_particulars (L6685)
- structure Rule17SummonsAddressFacts (L6699)
- def Rule17SummonsAddressCompliant (L6714)
- structure Rule17SummonsPartyDetails (L6726)
- def ValidRule17SummonsPartyDetails (L6743)
- theorem rule17_defendant_representative_capacity_must_be_stated (L6759)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L6765)
- structure Rule17ElectronicServiceElection (L6771)
- def Rule17ElectronicExchangePermitted (L6782)
- def Rule17CourtConsentNormativeForce (L6791)
- theorem rule17_court_consent_power_is_discretionary (L6793)
- theorem rule17_alternative_service_election_requires_specified_method (L6796)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L6802)
- structure Rule18PleadingFacts (L6818)
- def Rule18SignatureCompliant (L6862)
- def Rule18GeneralPleadingCompliant (L6868)
- def Rule18ContractParticularsCompliant (L6879)
- def Rule18DivorceParticularsCompliant (L6884)
- def Rule18DamagesParticularsCompliant (L6890)
- def Rule18ImpliedTermCircumstancesRequired (L6903)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6905)
- def Rule18NonComplianceIsIrregularStep (L6909)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6915)
- theorem rule18_written_contract_requires_copy (L6921)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6928)
- theorem rule18_death_claim_requires_birth_dates (L6940)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6946)
- structure Rule11ConsolidationApplication (L6958)
- def Rule11CourtMayDirectFurtherProcedure (L6971)
- def Rule11CourtMayGiveSingleJudgment (L6974)
- def Rule11FurtherProcedureDirectionValid (L6977)
- def Rule11SingleJudgmentValid (L6981)
- def Rule11FurtherProcedureNormativeForce (L6985)
- def Rule11SingleJudgmentNormativeForce (L6986)
- theorem rule11_further_procedure_power_is_discretionary (L6988)
- theorem rule11_single_judgment_power_is_discretionary (L6991)
- theorem rule11_further_procedure_direction_requires_consolidation (L6994)
- theorem rule11_single_judgment_requires_consolidation (L7000)
- def Rule11ValidConsolidation (L7006)
- theorem rule11_consolidation_requires_notice_and_party_application (L7014)
- theorem rule11_consolidated_actions_proceed_as_one (L7019)
- structure Rule12InterventionApplication (L7030)
- def Rule12InterventionEligible (L7038)
- def Rule12CourtMayGrantIntervention (L7043)
- def Rule12LeaveOrderValid (L7046)
- def Rule12AncillaryOrders (L7049)
- def Rule12AncillaryOrdersValid (L7052)
- def Rule12LeaveNormativeForce (L7055)
- def Rule12AncillaryOrdersNormativeForce (L7056)
- theorem rule12_leave_power_is_discretionary (L7058)
- theorem rule12_ancillary_orders_are_discretionary (L7061)
- theorem rule12_leave_order_requires_eligible_application (L7064)
- theorem rule12_ancillary_orders_require_eligible_application (L7070)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L7076)
- structure Rule13ThirdPartyProcedure (L7084)
- def Rule13SubstantiveGround (L7110)
- def Rule13ServiceAndTimingCompliant (L7114)
- def Rule13DefendedThirdPartyCompliant (L7122)
- def Rule13PartyStatusCompliant (L7127)
- def Rule13ExistingPartyNoticeCompliant (L7130)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L7134)
- theorem rule13_after_close_requires_court_leave (L7141)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L7150)
- inductive Rule14EntityKind (L7160)
- structure Rule14EntityProceedingFacts (L7166)
- def Rule14EntityMaySueOrBeSued (L7194)
- def Rule14PartnerParticularsCompliant (L7197)
- def Rule14PartnerNamingCompliant (L7204)
- def Rule14DeemedPartyCompliant (L7209)
- def Rule14StatusDisputeRoute (L7212)
- def Rule14AssociationParticularsCompliant (L7215)
- def Rule14PartnerExecutionSequence (L7221)
- def Rule14DissolutionContinuation (L7226)
- theorem rule14_partner_particulars_due_within_ten_days (L7230)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L7238)
- theorem rule14_dissolution_does_not_terminate_proceedings (L7246)
- structure Rule20DeclarationDuty (L7258)
- def Rule20DeclarationRequired (L7271)
- def Rule20DeclarationCompliant (L7276)
- theorem rule20_declaration_due_within_fifteen_days (L7284)
- structure Rule21FurtherParticulars (L7290)
- def Rule21RequestPermitted (L7303)
- def Rule21ReplyCompliant (L7307)
- def Rule21CourtApplicationAvailable (L7312)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L7316)
- theorem rule21_reply_due_within_ten_days (L7322)
- structure Rule22PleaFacts (L7328)
- def Rule22PleaDue (L7345)
- def Rule22PleaContentCompliant (L7351)
- def Rule22ReconventionPostponement (L7359)
- def Rule22UnansweredAllegationsDeemedAdmitted (L7363)
- theorem rule22_plea_requires_material_facts_and_responses (L7366)
- structure Rule23ExceptionOrStrikeOut (L7373)
- def Rule23ExceptionGround (L7390)
- def Rule23VaguenessNoticeCompliant (L7393)
- def Rule23ExceptionTimingCompliant (L7398)
- def Rule23ExceptionCompliant (L7404)
- def Rule23StrikeOutCompliant (L7409)
- theorem rule23_vague_exception_requires_prior_opportunity (L7417)
- theorem rule23_strike_out_requires_prejudice (L7424)
- structure Rule24ReconventionClaim (L7429)
- def Rule24DeliveryPermitted (L7441)
- def Rule24ReconventionCompliant (L7445)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L7452)
- theorem rule24_joining_other_persons_requires_leave (L7457)
- structure Rule25ReplicationSequence (L7463)
- def Rule25InitialResponseCompliant (L7477)
- def Rule25FurtherPleadingCompliant (L7483)
- def Rule25BareJoinderNeedsNoReplication (L7490)
- def Rule25IssueJoinedAndPleadingsClosed (L7493)
- theorem rule25_bare_joinder_does_not_require_replication (L7496)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L7502)
- theorem rule20_declaration_clock_requires_receipt_of_notice (L7511)
- structure Rule21TrialCostReview (L7516)
- def Rule21TrialCostReviewCompliant (L7524)
- def Rule21WastedCostsOrderNormativeForce (L7530)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L7532)
- theorem rule21_wasted_costs_order_is_discretionary (L7541)
- structure Rule22ReconventionJudgmentDiscretion (L7544)
- def Rule22PostponementApplies (L7553)
- def Rule22NonExtinguishedJudgmentPermitted (L7557)
- def Rule22NonExtinguishedJudgmentNormativeForce (L7562)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L7564)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L7570)
- structure Rule23PleadingOverEffect (L7573)
- def Rule23NoPleadingOverRequired (L7580)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L7585)
- structure Rule24AdditionalTitle (L7592)
- def Rule24AdditionalTitleCompliant (L7598)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L7604)
- structure Rule25JoinderOfIssueEffect (L7612)
- def Rule25JoinderOfIssueCompliant (L7618)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L7623)
- structure Rule26BarFacts (L7636)
- def Rule26AutomaticBar (L7647)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L7658)
- theorem rule26_other_pleading_requires_notice_before_bar (L7666)
- structure Rule27ExtensionApplication (L7675)
- def Rule27TimeReliefPermitted (L7688)
- def Rule27LateExtensionPermitted (L7691)
- def Rule27CondonationPermitted (L7694)
- def Rule27RuleNisiRevivalPermitted (L7697)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L7701)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L7706)
- structure Rule28AmendmentProcedure (L7711)
- def Rule28NoticeCompliant (L7729)
- def Rule28ObjectionCompliant (L7733)
- def Rule28UnopposedAmendmentPermitted (L7739)
- def Rule28CourtAuthorisedAmendmentCompliant (L7743)
- def Rule28ConsequentialAdjustmentCompliant (L7748)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L7752)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L7758)
- structure Rule29PleadingsClosureFacts (L7764)
- def Rule29PleadingsClosed (L7778)
- def Rule29TrialNoticeCompliant (L7785)
- def Rule29WrittenAgreementClosureCompliant (L7792)
- theorem rule29_written_closure_agreement_must_be_filed (L7797)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7803)
- structure Rule30IrregularProceedingRemedy (L7811)
- def Rule30ApplicationAdmissible (L7826)
- def Rule30CourtRemedy (L7835)
- def Rule30FurtherStepProhibited (L7839)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7844)
- structure Rule26PleadingRecessClock (L7855)
- def Rule26PleadingClockCompliant (L7860)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L7864)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L7870)
- def Rule27ExtensionNormativeForce (L7877)
- def Rule27CondonationNormativeForce (L7878)
- def Rule27RuleNisiRevivalNormativeForce (L7879)
- theorem rule27_extension_power_is_discretionary (L7881)
- theorem rule27_condonation_power_is_discretionary (L7884)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L7887)
- structure Rule28AmendmentCostConsequence (L7890)
- def Rule28AmendmentCostsCompliant (L7896)
- def Rule28CourtLeaveNormativeForce (L7900)
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L7902)
- theorem rule28_court_leave_to_amend_is_discretionary (L7911)
- def Rule30CourtRemedyNormativeForce (L7914)
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L7916)
- structure Rule31ConfessionFacts (L7923)
- def Rule31ConfessionPermitted (L7932)
- def Rule31ConfessionJudgmentApplication (L7938)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7943)
- structure Rule31DefaultJudgmentFacts (L7950)
- def Rule31NonLiquidatedDefaultRoute (L7963)
- def Rule31DefaultHearingNoticeCompliant (L7969)
- def Rule31RescissionWithinTwentyDays (L7973)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7977)
- theorem rule31_default_rescission_window_is_twenty_days (L7983)
- structure Rule31RegistrarDefaultJudgment (L7988)
- def Rule31RegistrarRouteCompliant (L8001)
- def Rule31RegistrarReconsiderationCompliant (L8009)
- structure Rule31PaidJudgmentRescission (L8015)
- def Rule31PaidRescissionCompliant (L8025)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L8032)
- inductive Rule32EligibleClaim (L8040)
- structure Rule32SummaryJudgmentApplication (L8047)
- def Rule32ApplicationCompliant (L8059)
- structure Rule32DefenceToSummaryJudgment (L8070)
- def Rule32DefenceEstablished (L8079)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L8088)
- theorem rule32_bona_fide_defence_requires_full_particulars (L8094)
- structure Rule33SpecialCase (L8106)
- def Rule33SpecialCaseCompliant (L8120)
- structure Rule33SeparateQuestion (L8129)
- def Rule33SeparateQuestionPermitted (L8138)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L8142)
- structure Rule34OfferOrTender (L8150)
- def Rule34OfferValid (L8172)
- def Rule34AcceptanceTimelyOrAuthorised (L8182)
- def Rule34DefaultEnforcementAvailable (L8187)
- def Rule34WithoutPrejudiceConfidentiality (L8192)
- def Rule34CostsReconsiderationWindow (L8196)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L8200)
- theorem rule34_default_enforcement_requires_five_day_notice (L8210)
- structure Rule34AInterimPaymentFacts (L8221)
- def Rule34AApplicationPermitted (L8242)
- def Rule34AApplicationEvidenceCompliant (L8248)
- def Rule34AInterimPaymentOrderPermitted (L8252)
- def Rule34AConfidentialityAndWithdrawal (L8260)
- def Rule34AFinalAdjustmentPermitted (L8264)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L8267)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L8272)
- theorem rule34a_withdrawal_requires_court_consent (L8279)
- structure Rule36MedicalExaminationNotice (L8289)
- def Rule36MedicalNoticeCompliant (L8301)
- structure Rule36MedicalExaminationObjection (L8309)
- def Rule36ObjectionCompliant (L8320)
- def Rule36SilenceMeansAgreement (L8327)
- def Rule36DisputeMayGoToJudge (L8330)
- structure Rule36MedicalReportDuty (L8333)
- def Rule36ReportCompliant (L8343)
- def Rule36MedicalRecordsCompliant (L8350)
- structure Rule36ExpertNoticeAndSummary (L8353)
- def Rule36ExpertDisclosureCompliant (L8368)
- def Rule36JointExpertMinuteCompliant (L8379)
- structure Rule36PlanOrPhotographAdmissionSequence (L8383)
- def Rule36PlanOrPhotographAdmissionEffect (L8391)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L8396)
- theorem rule36_expert_notice_deadlines_differ_by_party (L8402)
- structure Rule37PreTrialSequence (L8415)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L8436)
- def Rule37ConferenceNoticeCompliant (L8440)
- def Rule37ConferencePreparationCompliant (L8445)
- def Rule37JudicialConferenceCompliant (L8452)
- def Rule37CostsAndDeviationPowers (L8456)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L8462)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L8470)
- structure Rule38WitnessSubpoena (L8479)
- def Rule38WitnessSubpoenaCompliant (L8502)
- def Rule38DocumentProductionCompliant (L8507)
- def Rule38ThingProductionCompliant (L8519)
- structure Rule38AffidavitEvidence (L8532)
- def Rule38AffidavitEvidencePermitted (L8539)
- structure Rule38CommissionEvidence (L8543)
- def Rule38CommissionOrderPermitted (L8557)
- def Rule38CommissionRecordCompliant (L8561)
- structure Rule38AudiovisualEvidence (L8569)
- def Rule38AudiovisualOrderCompliant (L8579)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L8585)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L8592)
- structure Rule40IndigentApplication (L8602)
- def Rule40ApplicationEligible (L8626)
- def Rule40ContinuationApplicationCompliant (L8630)
- def Rule40FinancialQualificationCompliant (L8635)
- def Rule40PractitionerAppointmentCompliant (L8640)
- def Rule40FreeProcessAndControl (L8645)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L8652)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L8657)
- structure Rule41WithdrawalFacts (L8668)
- def Rule41WithdrawalPermitted (L8678)
- def Rule41WithdrawalCostsEffect (L8682)
- structure Rule41AbandonmentFacts (L8685)
- def Rule41AbandonmentCompliant (L8692)
- structure Rule41SettlementPerformance (L8697)
- def Rule41SettlementNotificationDuty (L8705)
- def Rule41SettlementJudgmentApplication (L8709)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L8714)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L8724)
- structure Rule42RescissionVariation (L8734)
- def Rule42GroundForRelief (L8744)
- def Rule42ApplicationAndNoticeCompliant (L8752)
- theorem rule42_ambiguous_order_variation_limited_to_error (L8758)
- theorem rule42_party_application_requires_notice_to_affected_interests (L8764)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L8770)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L8775)
- structure Rule43MatrimonialInterimRelief (L8784)
- def Rule43ReliefWithinScope (L8808)
- def Rule43ApplicationCompliant (L8814)
- def Rule43RespondentReplyCompliant (L8821)
- def Rule43DefaultBar (L8825)
- def Rule43HearingCompliant (L8828)
- def Rule43CourtDiscretionAvailable (L8834)
- def Rule43VariationPermitted (L8840)
- theorem rule43_respondent_reply_due_within_ten_days (L8844)
- theorem rule43_material_change_allows_variation (L8849)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L8856)
- structure Rule44DivorceServiceAndContinuation (L8863)
- def Rule44ServiceCompliant (L8871)
- def Rule44ContinuationEligible (L8878)
- def Rule44PostponedUndefendedProceedingMayContinue (L8884)
- theorem rule44_continuation_requires_undefended_postponed_claim (L8888)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L8893)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L8902)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L8908)
- structure Rule46ImmovableExecution (L8919)
- def Rule46WritMayIssue (L8991)
- def Rule46WritContentCompliant (L8996)
- def Rule46AttachmentCompliant (L9001)
- def Rule46PreferentSaleGate (L9012)
- def Rule46SaleNoticeAndTimingCompliant (L9025)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L9040)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L9047)
- def Rule46ConditionsOfSaleCompliant (L9053)
- def Rule46ConditionsModificationRouteCompliant (L9066)
- def Rule46DistributionCompliant (L9074)
- theorem rule46_writ_requires_movable_return_or_special_executability (L9084)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L9091)
- structure Rule46SheriffSaleAdministration (L9104)
- def Rule46SheriffSaleAdministrationCompliant (L9122)
- structure Rule46PurchaserDefaultAndEviction (L9139)
- def Rule46PurchaserDefaultCompliant (L9154)
- structure Rule46DistributionReview (L9169)
- def Rule46DistributionReviewCompliant (L9185)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L9200)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L9207)
- structure Rule46AResidentialExecution (L9219)
- def Rule46AApplicationCompliant (L9258)
- def Rule46APrimaryResidenceOrderPermitted (L9266)
- def Rule46ARespondentAndHearingCompliant (L9275)
- def Rule46AEvidenceCompliant (L9283)
- def Rule46AReservePriceAndAuctionReview (L9292)
- def Rule46ACourtPowers (L9299)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L9302)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L9312)
- structure Rule47SecurityForCosts (L9325)
- def Rule47DemandCompliant (L9349)
- def Rule47CourtApplicationAvailable (L9357)
- def Rule47CourtDefaultRemedyAvailable (L9365)
- def Rule47SecurityFormCompliant (L9369)
- def Rule47RegistrarAmountDecisionFinal (L9374)
- def Rule47RegistrarIncreaseAvailable (L9381)
- theorem rule47_security_demand_requires_grounds_and_amount (L9387)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L9393)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L9402)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L9409)
- structure Rule48TaxationReview (L9418)
- def Rule48ReviewNoticeCompliant (L9459)
- def Rule48TaxingMasterCaseCompliant (L9471)
- def Rule48SubmissionsSequenceCompliant (L9479)
- theorem rule48_optional_submission_route_does_not_force_a_report (L9493)
- def Rule48FurtherInformationCompliant (L9501)
- def Rule48JudicialPowersAvailable (L9510)
- def Rule48CostsDiscretionAvailable (L9516)
- theorem rule48_review_notice_due_within_fifteen_days (L9520)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L9525)
- theorem rule48_stated_case_records_any_finding_of_fact (L9531)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L9537)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L9547)
- structure Rule45ExecutionWrit (L9562)
- def Rule45WritIssueCompliant (L9590)
- def Rule45CostsDistributionCompliant (L9597)
- def Rule45MovableAttachmentCompliant (L9601)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L9616)
- def Rule45ThirdPartyClaimRetentionRequired (L9623)
- def Rule45SheriffReturnCompliant (L9627)
- structure Rule45MovableSale (L9630)
- def Rule45MovableSaleCompliant (L9646)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L9657)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L9663)
- structure Rule45IncorporealAttachment (L9685)
- def Rule45IncorporealAttachmentComplete (L9699)
- structure Rule45ThirdPartyInterestAttachment (L9708)
- def Rule45ThirdPartyInterestAttachmentComplete (L9715)
- def Rule45ThirdPartyInterestInspectionPower (L9723)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L9728)
- structure Rule45GarnisheeAttachment (L9735)
- def Rule45GarnisheeAttachmentPermitted (L9764)
- def Rule45GarnisheeReceiptEffect (L9769)
- def Rule45GarnisheeDefaultNoticeRequired (L9773)
- def Rule45GarnisheeShowCauseAvailable (L9776)
- def Rule45GarnisheeUncontestedExecutionPower (L9781)
- def Rule45GarnisheePartDisputeRemedy (L9786)
- def Rule45GarnisheeNoAdmissionRemedy (L9790)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L9794)
- def Rule45GarnisheeAlternativeDispositionPower (L9799)
- def Rule45GarnisheeSafeguards (L9804)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L9808)
- theorem rule45_garnishee_default_requires_sheriff_notification (L9814)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L9821)
- structure Rule45SecurityUndertaking (L9831)
- def Rule45SecurityUndertakingCompliant (L9840)
- structure Rule45CustodyAndStorage (L9847)
- def Rule45CustodyAndStorageCompliant (L9855)
- structure Rule45MovableDistribution (L9863)
- def Rule45MovableDistributionCompliant (L9881)
- def Rule45IncorporealInspectionPower (L9899)
- structure Rule45LienAttachment (L9903)
- def Rule45LienAttachmentComplete (L9910)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L9915)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L9922)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L9928)
- def Rule45ThirdPartyRightsCompliant (L9935)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L9941)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L9947)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L9954)
- structure Rule45ASuspension (L9959)
- def Rule45ASuspensionPermitted (L9966)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L9970)
- structure Rule1AEJusticeOperationalScope (L9981)
- def Rule1AEJusticeApplies (L9985)
- theorem rule1a_ejustice_applies_only_where_operational (L9988)
- structure Rule30AComplianceNotice (L9995)
- def Rule30AQualifyingDefault (L10007)
- def Rule30ANoticeAndApplicationPermitted (L10012)
- def Rule30ACourtRemedies (L10018)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L10022)
- structure Rule59SwornTranslatorAdmission (L10031)
- def Rule59AdmissionCompliant (L10043)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L10053)
- structure Rule60DocumentTranslation (L10060)
- def Rule60SwornTranslationRequired (L10071)
- def Rule60TranslationCompliant (L10074)
- def Rule60AlternativeTranslationPermitted (L10078)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L10085)
- structure Rule61InterpreterUse (L10092)
- def Rule61InterpreterRequired (L10104)
- def Rule61CompetenceInquiryPermitted (L10109)
- def Rule61InterpretationCostsCompliant (L10114)
- theorem rule61_interpreter_must_be_competent_and_sworn (L10121)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L10128)
- structure Rule49CivilAppealLifecyclePre2026 (L10138)
- def Rule49Pre2026LeaveApplicationCompliant (L10166)
- def Rule49Pre2026AppealNoticeCompliant (L10172)
- def Rule49Pre2026CrossAppealCompliant (L10176)
- def Rule49Pre2026NoticeParticularsCompliant (L10179)
- def Rule49Pre2026SetDownAndLapseCompliant (L10182)
- def Rule49Pre2026RecordAndHearingCompliant (L10187)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L10196)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L10205)
- structure Rule49ACriminalFullCourtAppealPre2026 (L10212)
- def Rule49APre2026CriminalAppealCompliant (L10227)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L10238)
- structure Rule50MagistratesCivilAppealPre2026 (L10245)
- def Rule50Pre2026AppealProsecutionCompliant (L10264)
- def Rule50Pre2026SetDownCompliant (L10271)
- def Rule50Pre2026RecordCompliant (L10278)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L10282)
- structure Rule51MagistratesCriminalAppealPre2026 (L10292)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L10308)
- def Rule51Pre2026RecordResponsibilityCompliant (L10313)
- def Rule51Pre2026Section309CNoticeCompliant (L10317)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L10322)
- structure Rule52SupremeCourtAppealRecordPre2026 (L10331)
- def Rule52Pre2026RecordTransmissionCompliant (L10343)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L10353)
- structure Rule55CircuitCourtProcess (L10364)
- def Rule55SummonsProcessCompliant (L10381)
- def Rule55ArrestProcessCompliant (L10386)
- def Rule55UnpaidFineExecutionCompliant (L10389)
- structure Rule56CriminalServiceAndEvidence (L10392)
- def Rule56PoliceServicePermitted (L10398)
- def Rule56Rule39EvidenceProvisionsApply (L10401)
- structure Rule57CuratorshipApplication (L10404)
- def Rule57InitialApplicationCompliant (L10432)
- def Rule57SupportingEvidenceCompliant (L10439)
- def Rule57CuratorAndMasterReportsCompliant (L10443)
- def Rule57ReleaseApplicationCompliant (L10450)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L10454)
- theorem rule57_release_requires_notice_to_curator_and_master (L10459)
- structure Rule57APOCAApplication (L10464)
- def Rule57APOCAApplicationCompliant (L10480)
- def Rule57AInterlocutoryApplicationCompliant (L10489)
- structure Rule58Interpleader (L10492)
- def Rule58SubjectMatterSecured (L10516)
- def Rule58NoticeAndAffidavitCompliant (L10520)
- def Rule58ClaimantDefaultRemedy (L10528)
- def Rule58CourtPowersAndStay (L10532)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L10538)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L10543)
- structure Rule63ForeignDocumentAuthentication (L10552)
- def Rule63RecognisedAuthenticationRoute (L10568)
- def Rule63AuthenticationSufficient (L10576)
- def Rule63MagistratesPowerOfAttorneyExemption (L10582)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L10587)
- structure Rule64RecordsRetention (L10592)
- def Rule64CivilFileDestructionPermitted (L10602)
- def Rule64ACriminalRecordTransferDue (L10607)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L10611)
- structure Rule65ForeignCommissioner (L10617)
- def Rule65CommissionerEnrolmentCompliant (L10623)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L10628)
- structure Rule66WritDuration (L10633)
- def Rule66WritRemainsExecutable (L10639)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L10643)
- structure Rule67ACostsAwardAndTaxation (L10649)
- def Rule67ACostsTariffCompliant (L10666)
- def Rule67AScaleDeterminationCompliant (L10671)
- def Rule67ACostsFactorsConsidered (L10674)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L10680)
- structure Rule71RepealScope (L10693)
- def Rule71RepealApplies (L10699)
- theorem rule71_appended_schedule_exception_preserves_rule (L10705)
- structure Rule68SheriffTariffApplication (L10718)
- def Rule68InFormaPauperisServiceCompliant (L10734)
- def Rule68LeastCostMethodCompliant (L10739)
- def Rule68SheriffFeeDisputeCompliant (L10745)
- def Rule68SheriffAccountTaxationTimely (L10749)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L10752)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L10759)
- structure Rule1BSystemScope (L10770)
- def Rule1BSystemScopeCompliant (L10778)
- theorem rule1b_scope_includes_appeals_and_reviews (L10783)
- structure Rule1BRegisteredUser (L10788)
- def Rule1BRegisteredUserCompliant (L10798)
- structure Rule1BPDFUpload (L10807)
- def Rule1BPDFDocumentCompliant (L10822)
- def Rule1BRegistrarOrCourtMaySendDocuments (L10833)
- def Rule1BNonPDFExhibitCompliant (L10837)
- structure Rule1BHyperlinks (L10841)
- def Rule1BHyperlinkCompliant (L10848)
- structure Rule1BHardCopyUpload (L10854)
- def Rule1BHardCopyCompliant (L10865)
- structure Rule1BSizeAndImageHandling (L10875)
- def Rule1BSegmentationCompliant (L10882)
- def Rule1BImageQualityCompliant (L10887)
- structure Rule1BExhibitRecord (L10890)
- def Rule1BExhibitRecordCompliant (L10898)
- structure Rule1BExistingProceedingTransition (L10904)
- def Rule1BExistingProceedingCompliant (L10911)
- structure Rule1BFilingTimeAndOutage (L10920)
- def Rule1BTimeAndFilingCompliant (L10931)
- def Rule1BOutageFallbackCompliant (L10936)
- structure Rule1BRejectionAndService (L10942)
- def Rule1BRejectionCompliant (L10957)
- def Rule1BServiceMethodCompliant (L10963)
- structure Rule1BServiceDeskAndAdjudication (L10971)
- def Rule1BServiceDeskCompliant (L10983)
- def Rule1BAdjudicationRoute (L10992)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L10996)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L11003)
- theorem rule1b_rejected_document_resubmission_is_one_day (L11010)
- structure Rule8IntegratedCase (L11028)
- def Rule8IntegratedCaseCoherent (L11043)
- def ValidRule8IntegratedCase (L11087)
- theorem rule8_integrated_case_preserves_all_component_obligations (L11101)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L11117)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L11135)
- structure Rule10PlaintiffJoinder (L11155)
- def Rule10PlaintiffJoinderPermitted (L11163)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L11171)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L11176)
- structure Rule10CauseOfActionJoinder (L11183)
- def Rule10CauseOfActionJoinderPermitted (L11186)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L11190)
- structure Rule10DefendantJoinder (L11195)
- def Rule10DefendantJoinderPermitted (L11200)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L11205)
- structure Rule10TrialDisposition (L11210)
- def Rule10ValidTrialDisposition (L11218)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L11224)
- structure Rule10CostsPowers (L11234)
- def Rule10CostsOrdersAuthorised (L11251)
- def Rule10CostsNormativeForce (L11271)
- theorem rule10_costs_orders_are_discretionary_powers (L11273)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L11276)
- structure Rule10SeparateTrialApplication (L11282)
- def Rule10SeparateTrialOrderValid (L11290)
- def Rule10SeparateTrialNormativeForce (L11297)
- theorem rule10_separate_trial_power_is_discretionary (L11299)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L11302)
- structure Rule13StatementRequirements (L11356)
- def Rule13StatementRequirementsCompliant (L11362)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L11369)
- structure Rule13ThirdPartyPleadingRights (L11377)
- def Rule13ThirdPartyPleadingRightsValid (L11384)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L11392)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L11398)
- structure Rule13FurtherPleadingRoleAllocation (L11404)
- def Rule13FurtherPleadingRolesValid (L11412)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L11421)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L11428)
- structure Rule13ExistingPartyThirdPartyNotice (L11435)
- def Rule13ExistingPartyNoticeValid (L11443)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L11450)
- structure Rule13SeparationApplication (L11458)
- def Rule13SeparationApplicationValid (L11467)
- def Rule13SeparationNormativeForce (L11477)
- theorem rule13_separation_power_is_discretionary (L11479)
- theorem rule13_separation_order_requires_application_by_joined_party (L11482)
- theorem rule13_separate_hearing_order_requires_binding_condition (L11490)
- structure Rule13IntegratedProceeding (L11520)
- def Rule13IntegratedProceedingCoherent (L11528)
- def ValidRule13IntegratedProceeding (L11561)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L11574)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L11588)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L11598)
- structure Rule14Interpretation (L11642)
- def Rule14InterpretationValid (L11651)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L11659)
- structure Rule14PartnerParticularsTimingAndNotice (L11667)
- def Rule14PartnerParticularsTimingValid (L11678)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L11690)
- structure Rule14PartnerStatusAndEstoppel (L11702)
- def Rule14PartnerStatusAndEstoppelValid (L11710)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L11715)
- def Rule14StatusDeterminationNormativeForce (L11719)
- theorem rule14_status_determination_power_is_discretionary (L11721)
- theorem rule14_form8_service_deems_person_a_party (L11724)
- structure Rule14ExecutionAfterEntityAssets (L11730)
- def Rule14ExecutionAfterEntityAssetsValid (L11737)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L11745)
- structure Rule14ReciprocalApplications (L11755)
- def Rule14ReciprocalApplicationsValid (L11765)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L11777)
- structure Rule14AssociationParticularsTiming (L11786)
- def Rule14AssociationParticularsTimingValid (L11794)
- theorem rule14_association_particulars_due_within_ten_days (L11802)
- structure Rule14Rule21CrossReference (L11808)
- def Rule14Rule21CrossReferenceValid (L11813)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L11818)
- structure Rule14DissolutionContinuationFacts (L11825)
- def Rule14DissolutionContinuationForAssociationMemberValid (L11832)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L11840)
- structure Rule14IntegratedProceeding (L11878)
- def Rule14IntegratedProceedingCoherent (L11889)
- def ValidRule14IntegratedProceeding (L11923)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L11944)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L11966)
- def rule6FiveCourtDayDeadlineSpecification (L12009)
- def rule6NoAnswerSetDownApplicationExpiry (L12013)
- def rule6AfterReplySetDownApplicationExpiry (L12018)
- def rule6NoReplySetDownApplicationExpiry (L12023)
- def rule6QuestionOfLawSetDownApplicationExpiry (L12028)
- def rule6AllocatedDateNoticeExpiry (L12033)
- def rule6FiveDayDeadlineSatisfied (L12038)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L12045)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L12050)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L12055)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L12060)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L12065)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L12070)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L12075)
- theorem rule6_after_reply_accepts_fifth_court_day (L12080)
- theorem rule6_after_reply_rejects_sixth_court_day (L12085)
- theorem rule6_no_reply_accepts_fifth_court_day (L12090)
- theorem rule6_no_reply_rejects_sixth_court_day (L12095)
- theorem rule6_question_of_law_accepts_fifth_court_day (L12100)
- theorem rule6_question_of_law_rejects_sixth_court_day (L12105)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L12110)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L12115)
- structure Rule2CourtSittings (L12138)
- def ValidRule2CourtSittings (L12165)
- theorem rule2_terms_notice_requires_publication_and_posting (L12190)
- theorem rule2_non_court_start_moves_to_next_court_day (L12198)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L12206)
- theorem rule2_recess_preserves_minimum_judicial_availability (L12214)
- theorem rule2_other_time_direction_requires_threshold (L12226)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L12234)
- def Rule2MayDirectAtOtherTime (L12248)
- def Rule2MayDirectAtOtherTimeDuringRecess (L12253)
- def Rule2MayDirectAtOtherPlace (L12257)
- theorem rule2_other_time_threshold_confers_discretionary_power (L12263)
- theorem rule2_directed_business_requires_sitting_and_discharge (L12268)
- theorem rule2_recess_is_within_alternative_time_discretion (L12277)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L12284)
- def rule2AllConditionsWitness (L12294)
- theorem rule2_all_conditions_positive_witness_is_valid (L12318)
- def rule2AdjustedTermBoundaryWitness (L12324)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L12331)
- def rule2StartWithoutForwardAdjustmentWitness (L12335)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L12339)
- def rule2EndWithoutBackwardAdjustmentWitness (L12344)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L12348)
- def rule2RecessWithoutJudgeAvailabilityWitness (L12353)
- theorem rule2_rejects_recess_without_available_judge (L12357)
- def rule2OtherTimeWithoutThresholdWitness (L12362)
- theorem rule2_rejects_other_time_direction_without_threshold (L12366)
- def rule2OtherPlaceWithoutSection6_7Witness (L12371)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L12375)
- def rule2NonRecessIntervalWitness (L12380)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L12384)
- structure Rule49CivilAppealCurrent2026 (L12392)
- def Rule49CurrentLeaveApplicationCompliant (L12430)
- def Rule49CurrentSetDownCompliant (L12436)
- def Rule49CurrentLapseCompliant (L12445)
- def Rule49CurrentRecordDeliveryCompliant (L12450)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L12459)
- def Rule49CurrentHeadsAndNoticeCompliant (L12465)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L12472)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L12479)
- theorem rule49_current_no_setdown_means_appeal_lapses (L12487)
- structure Rule49ACriminalAppealCurrent2026 (L12494)
- def Rule49ACurrentAddressNoticeCompliant (L12515)
- def Rule49ACurrentRecordAndFeeCompliant (L12528)
- def Rule49ACurrentWrittenArgumentCompliant (L12534)
- def Rule49ACurrentRecordResponsibility (L12539)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L12545)
- structure Rule50MagistratesAppealCurrent2026 (L12556)
- def Rule50CurrentSetDownCompliant (L12581)
- def Rule50CurrentRecordCompliant (L12593)
- def Rule50CurrentHeadsCompliant (L12603)
- theorem rule50_current_application_deems_appeal_prosecuted (L12607)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L12615)
- structure Rule51CriminalAppealCurrent2026 (L12622)
- def Rule51CurrentNoticeServiceCompliant (L12638)
- def Rule51CurrentSection309CNoticeCompliant (L12649)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L12657)
- structure Rule52SupremeCourtAppealCurrent2026 (L12666)
- def Rule52CurrentRecordTransmissionCompliant (L12680)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L12694)
- structure Rule53ReviewRecordAccessCurrent2026 (L12704)
- def Rule53CurrentNoticeServiceCompliant (L12724)
- def Rule53CurrentRecordDispatchCompliant (L12728)
- def Rule53CurrentRegistrarAccessCompliant (L12733)
- def Rule53CurrentApplicantRecordPortionsCompliant (L12744)
- def Rule53CurrentTranscriptionCostsCompliant (L12752)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L12756)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L12761)
- structure Rule3AAdvocateAdmission (L12773)
- def Rule3AInitialApplicationCompliant (L12790)
- def Rule3ASupplementalDocumentsCompliant (L12799)
- def Rule3AOathCompliant (L12803)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L12807)
- theorem rule3a_admission_requires_oath_or_affirmation (L12814)
- structure Rule16AAmicusApplication (L12823)
- def Rule16AConstitutionalNoticeCompliant (L12847)
- def Rule16AConsentAdmissionCompliant (L12854)
- def Rule16AContestedAdmissionCompliant (L12861)
- def Rule16AOppositionCompliant (L12869)
- def Rule16ACourtControl (L12873)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L12878)
- theorem rule16a_contested_route_requires_service_on_all_parties (L12885)
- structure Rule47ALegalAidSecurity (L12895)
- def Rule47ASecurityExemptionApplies (L12900)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L12905)
- structure Rule68AIntermediaryAllowance (L12917)
- def Rule68AAppearanceFeeCompliant (L12942)
- def Rule68ATransportAllowanceCompliant (L12947)
- def Rule68ASubsistenceAllowanceCompliant (L12958)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L12968)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L12974)
- structure Rule69AdvocateTariffApplication (L12984)
- def Rule69MultiplePractitionerFeesCompliant (L13006)
- def Rule69ScaleFeeCompliant (L13011)
- def Rule69AppearanceFeeCompliant (L13016)
- def Rule69ReservationFeeCompliant (L13022)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L13031)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L13038)
- structure Rule16RepresentationStatus (L13050)
- def Rule16InitialRepresentationNoticeCompliant (L13080)
- def Rule16TerminationNoticeCompliant (L13084)
- def Rule16ServiceAddressEffect (L13093)
- def Rule16AttorneyWithdrawalNoticeCompliant (L13100)
- def Rule16FormerClientAddressAndCosts (L13108)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L13116)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L13123)
- theorem rule16_service_address_change_preserves_prior_valid_service (L13135)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L13145)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L13153)
- structure Rule7AuthorityToAct (L13198)
- def Rule7AuthorityDisputeCompliant (L13219)
- def Rule7AuthorityAfterDisputeCompliant (L13224)
- def Rule7AppealPowerCompliant (L13229)
- def Rule7PowerExecutionCompliant (L13234)
- def Rule7StateAttorneyExemption (L13239)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L13245)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L13252)
- structure Rule19NoticeToDefend (L13261)
- def Rule19OrdinaryNoticeCompliant (L13284)
- def Rule19StateNoticeCompliant (L13288)
- def Rule19ServiceAddressCompliant (L13292)
- def Rule19AlternativeServiceCompliant (L13298)
- def Rule19LateNoticeAndCosts (L13302)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L13307)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L13318)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L13322)
- theorem rule19_late_notice_after_default_application_carries_costs (L13329)
- structure Rule38ARefereeReferral (L13341)
- def Rule38AReferralPermitted (L13364)
- def Rule38AWrittenConsentCompliant (L13367)
- def Rule38AReferralApplicationCompliant (L13375)
- def Rule38ARemunerationCompliant (L13381)
- theorem rule38a_referral_requires_written_party_consent (L13384)
- theorem rule38a_referee_powers_require_court_confirmation (L13389)
- structure Rule39TrialProcedure (L13396)
- def rule39TrialProcedureDefault (L13468)
- def Rule39PlaintiffDefaultRemedy (L13542)
- def Rule39DefendantDefaultRestriction (L13557)
- def Rule39PlaintiffAbsentRemedyCurrent (L13564)
- def Rule39SplitOnusCompliant (L13575)
- def Rule39TrialRecordCompliant (L13585)
- def Rule39TranscriptAccessCompliant (L13599)
- def Rule39TransferAndCostsCompliant (L13604)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L13614)
- theorem rule39_trial_record_includes_evidence_and_objections (L13624)
- structure Rule40OpponentRemedyAndCosts (L13633)
- def rule40OpponentRemedyAndCostsDefault (L13654)
- def Rule40OpponentApplicationCompliant (L13676)
- def Rule40IndigentCostsDistributionCompliant (L13683)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L13697)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L13705)
- structure Rule40IndigentApplicationAndPractitionerProcess2022 (L13718)
- def rule40IndigentProcessDefault (L13754)
- def Rule40IndigentEligibilityCompliant (L13791)
- def Rule40ContinuationApplicationCompliant2022 (L13796)
- def Rule40PractitionerReferralCompliant (L13804)
- def Rule40ReplacementPractitionerPermitted (L13816)
- def Rule40FinancialLodgementCompliant (L13821)
- def Rule40IndigentDocumentsHeadedCompliant (L13834)
- def Rule40RegistrarRosterCompliant (L13838)
- def Rule40PractitionerConductCompliant (L13844)
- structure Rule41AMediationProcess2025 (L13853)
- def Rule41AMediationReferralPermitted (L13883)
- def Rule41AMediationConsiderationMayBeDirected (L13886)
- def Rule41AMediationCommencementCompliant (L13890)
- def Rule41AMediationSuspensionAndDurationCompliant (L13895)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L13902)
- def Rule41AMediationConfidentialityCompliant (L13909)
- def Rule41AMediationCompletionAndMinuteCompliant (L13914)
- def Rule41AMediationSettlementAndFeesCompliant (L13927)
- theorem rule41a_mediation_after_trial_start_requires_leave (L13933)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L13940)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L13947)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L13955)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L13965)
- structure Rule9RepealStatusEvidence (L13978)
- def Rule9RepealStatusRecorded (L13983)
- def Rule9PrimaryRepealSourceVerified (L13987)
- theorem rule9_is_not_modelled_as_current_operative_text (L13990)
- structure Rule15SubstitutionNoticeService (L13999)
- def Rule15SubstitutionNoticeValid (L14013)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L14027)
- theorem rule15_post_hearing_notice_requires_leave (L14034)
- structure Rule15SubstitutionConsequences (L14040)
- def Rule15SubstitutionConsequencesValid (L14045)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L14051)
- structure Rule15RepresentativeSuccessionEffect (L14058)
- def Rule15RepresentativeSuccessionEffectValid (L14066)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L14074)
- structure Rule15ReviewApplicationAndOrders (L14083)
- def Rule15ReviewApplicationValid (L14093)
- def Rule15ReviewOrdersValid (L14099)
- theorem rule15_review_orders_require_an_application (L14110)
- theorem rule15_terms_require_a_review_order (L14118)
- def Rule15ReviewNormativeForce (L14126)
- theorem rule15_review_power_is_discretionary (L14128)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L14131)
- structure Rule15IntegratedPartyChange (L14139)
- def Rule15IntegratedPartyChangeCoherent (L14146)
- def ValidRule15IntegratedPartyChange (L14167)
- theorem rule15_integrated_party_change_preserves_component_obligations (L14177)
- structure Rule16Rule40TerminationGateway (L14206)
- def Rule16Rule40TerminationGatewayValid (L14210)
- theorem rule16_party_termination_is_subject_to_rule40 (L14215)
- structure Rule16IntegratedTermination (L14221)
- def Rule16IntegratedTerminationCoherent (L14225)
- def ValidRule16IntegratedTermination (L14230)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L14236)
- structure Rule19ElectronicConsentApplication (L14253)
- def Rule19ElectronicConsentApplicationValid (L14264)
- def Rule19ElectronicConsentNormativeForce (L14276)
- theorem rule19_court_electronic_consent_is_discretionary (L14278)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L14281)
- structure Rule19IntegratedNotice (L14291)
- def Rule19IntegratedNoticeCoherent (L14295)
- def ValidRule19IntegratedNotice (L14304)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L14314)
- structure Rule35DiscoveryScope (L14337)
- def ValidRule35DiscoveryScope (L14347)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L14355)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L14361)
- structure Rule35RAFSection21Discovery (L14366)
- def ValidRule35RAFSection21Discovery (L14371)
- structure Rule35FormerPossessionLocation (L14376)
- def ValidRule35FormerPossessionLocation (L14381)
- structure Rule35CourtProductionDisposition (L14386)
- def ValidRule35CourtProductionDisposition (L14391)
- structure Rule36MedicalExpenseTreatment (L14399)
- def ValidRule36MedicalExpenseTreatment (L14406)
- structure Rule36ExpertCallingException (L14414)
- def Rule36ExpertMayBeCalledByException (L14418)
- structure Rule36PlanOrPhotographNonAdmission (L14422)
- def ValidRule36PlanOrPhotographNonAdmission (L14430)
- structure Rule36MedicalRecordCopyDuty (L14437)
- def ValidRule36MedicalRecordCopyDuty (L14444)
- structure Rule37AManagementTrigger (L14454)
- def ValidRule37AManagementTrigger (L14462)
- structure Rule37APartyResponsibility (L14469)
- def ValidRule37APartyResponsibility (L14474)
- structure Rule37ARegistrarCompliance (L14479)
- def Rule37ARegistrarMayIssueComplianceLetter (L14487)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L14492)
- structure Rule37ATrialReadinessCertification (L14496)
- def ValidRule37ATrialReadinessCertification (L14508)
- def Rule37ACaseMayProceedToTrial (L14517)
- structure Rule37ADiscoveryDirections (L14520)
- def Rule37AMayOrderDiscoveryDirections (L14524)
- structure Rule37AConferenceNotice (L14527)
- def ValidRule37AConferenceNotice (L14540)
- structure Rule37AConferenceMinute (L14550)
- def ValidRule37AConferenceMinute (L14555)
- structure Rule37AStatementOfIssues (L14560)
- def ValidRule37AStatementOfIssues (L14566)
- def Rule37AJudgeMayDispenseWithAppearance (L14571)
- structure Rule37APreTrialAgenda (L14576)
- def ValidRule37APreTrialAgenda (L14588)
- structure Rule37AConferenceJudgeEngagement (L14598)
- def ValidRule37AConferenceJudgeEngagement (L14604)
- inductive Rule37AConferenceDecision (L14610)
- structure Rule37AConferenceOutcome (L14621)
- def ValidRule37AConferenceOutcome (L14625)
- structure Rule37AConferenceRecord (L14628)
- def ValidRule37AConferenceRecord (L14635)
- structure Rule37ATrialJudgeUse (L14640)
- def ValidRule37ATrialJudgeUse (L14646)
- structure Rule37AJudgeSeparation (L14651)
- def ValidRule37AJudgeSeparation (L14655)
- structure Rule37AAdverseCosts (L14658)
- def Rule37AMayPenaliseNonCompliance (L14664)
### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L5061)
- structure Rule53ReviewProcedure2026 (L5106)
- def ValidRule53ReviewProcedure2026 (L5134)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5160)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5167)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5176)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5186)
- def rule53ApplicantAmendmentDeadlineSpecification (L5200)
- def rule53OppositionNoticeDeadlineSpecification (L5204)
- def rule53OppositionAffidavitDeadlineSpecification (L5208)
- def rule53ReplyAffidavitDeadlineSpecification (L5212)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L5216)
- def rule53OppositionNoticeExpiry (L5220)
- def rule53OppositionAffidavitExpiry (L5224)
- def rule53ReplyAffidavitExpiry (L5229)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5281)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5285)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5289)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5293)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L5024)
- def ValidRule53ReviewNoticeScope2026 (L5034)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5043)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L5069)
- structure Rule6SetDownProcedure2026 (L5076)
- def ValidRule6SetDownProcedure2026 (L5085)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5193)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L5234)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5241)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5246)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5251)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5256)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5261)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5266)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5271)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5276)

### lean/RuleSpecificModels.lean — Rule 3A — admission of advocates

**Declarations:** 3  
**Rule/source references:** [Rule 3A, source line 401](../Uniform-Rules-of-Court.md#L401)

- structure AdvocateAdmissionApplication (L18)
- def ValidAdvocateAdmissionApplication (L25)
- theorem advocate_admission_requires_six_weeks_notice (L33)

### lean/RuleSpecificModels.lean — Rule 7 — authority to act

**Declarations:** 14  
**Rule/source references:** [Rule 7, source line 1019](../Uniform-Rules-of-Court.md#L1019)

- structure AuthorityChallenge (L40)
- def ValidAuthorityChallenge (L47)
- theorem late_authority_challenge_requires_leave_good_cause_and_prejudgment (L51)
- structure AuthorityChallengeEffect (L61)
- def ValidAuthorityChallengeEffect (L66)
- def CourtMayPostponeForAuthorityProof (L71)
- structure AppealSetDownPowerOfAttorney (L75)
- def ValidAppealSetDownPowerOfAttorney (L82)
- structure AppealAdvocateInstructionPower (L92)
- def ValidAppealAdvocateInstructionPower (L97)
- structure PowerOfAttorneyExecution (L103)
- def ValidPowerOfAttorneyExecution (L111)
- structure StateAttorneyPowerException (L120)
- def ValidStateAttorneyPowerException (L125)

### lean/RuleSpecificModels.lean — Rule 10 — joinder

**Declarations:** 10  
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10JoinderFacts (L6614)
- def Rule10ValidPlaintiffJoinder (L6623)
- def Rule10ValidDefendantJoinder (L6627)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6631)
- def Rule10SeparateTrialsAreDiscretionary (L6634)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6637)
- theorem rule10_defendant_joinder_requires_common_question (L6643)
- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 13  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5960)
- def Rule15ProceedingsContinue (L5974)
- def Rule15ValidAdditionOrSubstitution (L5977)
- structure Rule15RepresentativeSuccession (L5986)
- def Rule15ValidRepresentativeSuccession (L5992)
- structure Rule15ReviewOfSubstitution (L5998)
- def Rule15TimelyReviewApplication (L6004)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L6007)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L6012)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L6018)
- inductive PartyStatusEvent (L150)
- def StatusEventAloneTerminates (L157)
- theorem rule15_status_event_alone_does_not_terminate (L159)

**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with substitution, notice recipients, post-hearing leave, sheriff service, document-copy requirements, representative succession and the 20-day review period. It does not resolve disputed cause-extinguishment or remedial discretion.

### lean/RuleSpecificModels.lean — Rules 17–18 — summons and pleadings

**Declarations:** 6  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560); [Rule 18, source line 1634](../Uniform-Rules-of-Court.md#L1634)

- structure CombinedSummonsResponse (L167)
- def ValidCombinedSummonsResponse (L173)
- theorem combined_summons_response_obligation (L179)
- structure PleadingContent (L186)
- def ValidPleadingContent (L190)
- theorem valid_pleading_states_material_facts (L194)

### lean/RuleSpecificModels.lean — Rules 26–27 — bar, extension and condonation

**Declarations:** 6  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970); [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)

- structure BarNotice (L201)
- def PartyIsBarred (L208)
- theorem five_day_bar_notice_requires_default (L213)
- structure ExtensionOrCondonation (L217)
- def ValidExtensionOrCondonation (L222)
- theorem rule27_relief_requires_good_cause (L225)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — irregularity and non-compliance

**Declarations:** 6  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure IrregularStepChallenge (L231)
- def ValidIrregularStepChallenge (L237)
- theorem irregular_step_challenge_requires_no_knowing_further_step (L243)
- structure NonComplianceNotice (L247)
- def ValidNonComplianceNotice (L252)
- theorem rule30A_requires_ten_day_notice (L255)

### lean/RuleSpecificModels.lean — Rule 35 — discovery

**Declarations:** 40  
**Rule/source references:** [Rule 35, source line 2556](../Uniform-Rules-of-Court.md#L2556)

- structure DiscoveryDemand (L261)
- def ValidDiscoveryDemand (L268)
- theorem discovery_demand_has_twenty_day_response_period (L273)
- structure Rule35DiscoveryAffidavit (L278)
- def ValidRule35DiscoveryAffidavit (L290)
- structure Rule35FurtherDiscoveryNotice (L302)
- def ValidRule35FurtherDiscoveryNotice (L310)
- structure Rule35UndisclosedDocumentUse (L318)
- def ValidRule35UndisclosedDocumentUse (L324)
- structure Rule35RAFDiscovery (L329)
- def ValidRule35RAFDiscovery (L335)
- structure Rule35InspectionNotice (L341)
- def ValidRule35InspectionNotice (L353)
- structure Rule35FailureToDiscover (L364)
- def ValidRule35FailureToDiscover (L371)
- structure Rule35TrialDocumentParticulars (L377)
- def ValidRule35TrialDocumentParticulars (L383)
- structure Rule35DocumentAdmissionNotice (L390)
- def ValidRule35DocumentAdmissionNotice (L399)
- structure Rule35OriginalDocumentProduction (L411)
- def ValidRule35OriginalDocumentProduction (L418)
- structure Rule35CourtOrderedProduction (L425)
- def ValidRule35CourtOrderedProduction (L430)
- structure Rule35PleadingReferenceNotice (L435)
- def ValidRule35PleadingReferenceNotice (L449)
- structure Rule35ApplicationDiscovery (L458)
- def ValidRule35ApplicationDiscovery (L463)
- structure Rule35PleadingInspection (L469)
- def ValidRule35PleadingInspection (L481)
- inductive Rule35DefinedDocument (L490)

- structure Rule35DiscoveryScope (L14166)
- def ValidRule35DiscoveryScope (L14176)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L14184)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L14190)
- structure Rule35RAFSection21Discovery (L14195)
- def ValidRule35RAFSection21Discovery (L14200)
- structure Rule35FormerPossessionLocation (L14205)
- def ValidRule35FormerPossessionLocation (L14210)
- structure Rule35CourtProductionDisposition (L14215)
- def ValidRule35CourtProductionDisposition (L14220)

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 44  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L8289)
- def Rule36MedicalNoticeCompliant (L8301)
- structure Rule36MedicalExaminationObjection (L8309)
- def Rule36ObjectionCompliant (L8320)
- def Rule36SilenceMeansAgreement (L8327)
- def Rule36DisputeMayGoToJudge (L8330)
- structure Rule36MedicalReportDuty (L8333)
- def Rule36ReportCompliant (L8343)
- def Rule36MedicalRecordsCompliant (L8350)
- structure Rule36ExpertNoticeAndSummary (L8353)
- def Rule36ExpertDisclosureCompliant (L8368)
- def Rule36JointExpertMinuteCompliant (L8379)
- structure Rule36PlanOrPhotographAdmissionSequence (L8383)
- def Rule36PlanOrPhotographAdmissionEffect (L8391)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L8396)
- theorem rule36_expert_notice_deadlines_differ_by_party (L8402)
- structure MedicalExaminationObjection (L501)
- def ValidMedicalExaminationObjection (L514)
- structure MedicalRecordsDisclosure (L527)
- def ValidMedicalRecordsDisclosure (L534)
- structure FurtherMedicalExamination (L539)
- def ValidFurtherMedicalExamination (L545)
- structure DeathClaimMedicalExamination (L550)
- def ValidDeathClaimMedicalExamination (L556)
- structure PropertyInspectionNotice (L562)
- def ValidPropertyInspectionNotice (L569)
- structure PropertyInspectionResponse (L575)
- def ValidPropertyInspectionResponse (L581)
- structure PropertyInspectionObjection (L589)
- def ValidPropertyInspectionObjection (L594)
- structure Rule36ExaminationReport (L599)
- def ValidRule36ExaminationReport (L609)
- structure JointExpertAppointmentAndMinute (L618)
- def ValidJointExpertAppointmentAndMinute (L625)
- structure Rule36PlanOrPhotographNotice (L633)
- def ValidRule36PlanOrPhotographNotice (L644)

**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.


- structure Rule36MedicalExpenseTreatment (L14228)
- def ValidRule36MedicalExpenseTreatment (L14235)
- structure Rule36ExpertCallingException (L14243)
- def Rule36ExpertMayBeCalledByException (L14247)
- structure Rule36PlanOrPhotographNonAdmission (L14251)
- def ValidRule36PlanOrPhotographNonAdmission (L14259)
- structure Rule36MedicalRecordCopyDuty (L14266)
- def ValidRule36MedicalRecordCopyDuty (L14273)

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 21  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L8415)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L8436)
- def Rule37ConferenceNoticeCompliant (L8440)
- def Rule37ConferencePreparationCompliant (L8445)
- def Rule37JudicialConferenceCompliant (L8452)
- def Rule37CostsAndDeviationPowers (L8456)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L8462)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L8470)
- structure PreTrialPreparation (L658)
- def ValidPreTrialPreparation (L672)
- theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial (L684)
- structure PreTrialConferenceNoticeSequence (L689)
- def ValidPreTrialConferenceNoticeSequence (L697)
- structure PreTrialPartyPreparationList (L706)
- def ValidPreTrialPartyPreparationList (L712)
- structure PreTrialConferenceMinutesContent (L718)
- def ValidPreTrialConferenceMinutesContent (L734)
- structure JudicialPreTrialConference (L750)
- def ValidJudicialPreTrialConference (L762)
- structure PreTrialCostsAndDirections (L775)
- def ValidPreTrialCostsAndDirections (L787)

**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs, fee exceptions, deviation powers. The complete minutes catalogue and integration with Rule 37A remain open.

### lean/RuleSpecificModels.lean — Rule 37A — judicial case management

**Declarations:** 34  
**Rule/source references:** [Rule 37A, source transcription lines 3010–3219](../Uniform-Rules-of-Court.md#L3010-L3219); GN R.6975/2025 overlay declarations are separately listed in the amendment provenance group above.

- structure Rule37AManagementTrigger (L14283)
- def ValidRule37AManagementTrigger (L14291)
- structure Rule37APartyResponsibility (L14298)
- def ValidRule37APartyResponsibility (L14303)
- structure Rule37ARegistrarCompliance (L14308)
- def Rule37ARegistrarMayIssueComplianceLetter (L14316)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L14321)
- structure Rule37ATrialReadinessCertification (L14325)
- def ValidRule37ATrialReadinessCertification (L14337)
- def Rule37ACaseMayProceedToTrial (L14346)
- structure Rule37ADiscoveryDirections (L14349)
- def Rule37AMayOrderDiscoveryDirections (L14353)
- structure Rule37AConferenceNotice (L14356)
- def ValidRule37AConferenceNotice (L14369)
- structure Rule37AConferenceMinute (L14379)
- def ValidRule37AConferenceMinute (L14384)
- structure Rule37AStatementOfIssues (L14389)
- def ValidRule37AStatementOfIssues (L14395)
- def Rule37AJudgeMayDispenseWithAppearance (L14400)
- structure Rule37APreTrialAgenda (L14405)
- def ValidRule37APreTrialAgenda (L14417)
- structure Rule37AConferenceJudgeEngagement (L14427)
- def ValidRule37AConferenceJudgeEngagement (L14433)
- inductive Rule37AConferenceDecision (L14439)
- structure Rule37AConferenceOutcome (L14450)
- def ValidRule37AConferenceOutcome (L14454)
- structure Rule37AConferenceRecord (L14457)
- def ValidRule37AConferenceRecord (L14464)
- structure Rule37ATrialJudgeUse (L14469)
- def ValidRule37ATrialJudgeUse (L14475)
- structure Rule37AJudgeSeparation (L14480)
- def ValidRule37AJudgeSeparation (L14484)
- structure Rule37AAdverseCosts (L14487)
- def Rule37AMayPenaliseNonCompliance (L14493)

**Proof boundary:** captures designation triggers, continuing party responsibility, registrar compliance-letter/referral powers, certification prerequisites, discovery directions, electronic conference notice, pre-conference file/minute requirements, agenda and issues statements, judicial engagement, conference decision options, record exclusions, trial-judge use, judge separation and adverse-cost exposure. Full interaction with Division directives, every case-management direction, costs discretion and adversarial state-transition tests remain open.

### lean/RuleSpecificModels.lean — Rule 41A — mediation

**Declarations:** 19  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- inductive MediationPosition (L800)
- structure MediationNotice (L806)
- def ValidMediationNotice (L821)
- theorem mediation_notice_is_not_filed_with_registrar (L832)
- structure MediationReferral (L837)
- def ValidMediationReferral (L844)
- theorem mediation_after_commencement_requires_leave (L851)
- structure MediationElectionMinuteAndAgreement (L867)
- def ValidMediationElectionMinuteAndAgreement (L877)
- structure PartialMediationElection (L889)
- def ValidPartialMediationElection (L898)
- structure MediationTimeLimitSuspension (L905)
- def ValidMediationTimeLimitSuspension (L918)
- structure MediationConfidentiality (L942)
- def ValidMediationConfidentiality (L950)
- structure MediationCompletionJointMinute (L958)
- def ValidMediationCompletionJointMinute (L969)
- structure MediationFeeAllocation (L981)
- def ValidMediationFeeAllocation (L986)

### lean/RuleSpecificModels.lean — Rules 45–46A — execution

**Declarations:** 15  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)

- structure ImmovableExecutionGate (L994)
- def ValidOrdinaryImmovableExecution (L998)
- structure ResidentialExecutionApplication (L1001)
- def ValidResidentialExecutionApplication (L1006)
- theorem residential_execution_requires_court_consideration (L1012)
- structure ImmovableExecutionWrit (L1020)
- def ValidImmovableExecutionWrit (L1030)
- structure ImmovableAttachmentProcedure (L1041)
- def ValidImmovableAttachmentProcedure (L1060)
- structure PreferentCreditorSaleNotice (L1079)
- def ValidPreferentCreditorSaleNotice (L1091)
- structure ImmovableSaleTimetable (L1103)
- def ValidImmovableSaleTimetable (L1129)
- structure ImmovableSaleCompletion (L1156)
- def ValidImmovableSaleCompletion (L1195)

### lean/RuleSpecificModels.lean — Rule 48 — taxation review deadline timetable

**Declarations:** 2
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723).

- structure TaxationReviewTimetable (L1230)
- def ValidTaxationReviewTimetable (L1237)

**Proof boundary:** legacy high-level deadline timetable only; the detailed Rule 48 procedural model is indexed separately below.
### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 34  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).

- structure Rule8ProvisionalSentenceSummons (L6495)
- def Rule8ValidSummons (L6503)
- theorem rule8_summons_requires_at_least_ten_days (L6511)
- structure Rule8SetDownAndDefence (L6516)
- def Rule8SetDownCompliant (L6527)
- def Rule8CourtMayHearOralEvidence (L6530)
- def Rule8ValidDisputeAffidavit (L6533)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6538)
- structure Rule8AdmissionForFinalJudgment (L6544)
- def Rule8AdmissionSupportsFinalJudgment (L6551)
- structure Rule8RefusalAndSecurity (L6559)
- def Rule8SecurityCompliant (L6569)
- def Rule8MayEnterPrincipalCase (L6575)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6579)
- structure Rule8PrincipalCaseNotice (L6585)
- def Rule8PrincipalCaseCompliance (L6594)
- def Rule8DefaultConsequence (L6599)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6603)
- structure ProvisionalSentenceSummons (L1248)
- def ValidProvisionalSentenceSummons (L1257)
- structure ProvisionalSentenceDefence (L1325)
- def ValidProvisionalSentenceDefence (L1331)
- structure PrincipalCaseEntry (L1338)
- def MayEnterPrincipalCase (L1348)
- def ValidPrincipalCaseEntry (L1353)
- structure ProvisionalSentenceAdmission (L1414)
- def ValidProvisionalSentenceAdmission (L1420)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1426)
- structure ProvisionalSentenceSignatureEvidence (L1448)
- def ValidProvisionalSentenceSignatureEvidence (L1453)
- structure ProvisionalSentenceRefusal (L1477)
- def ValidProvisionalSentenceRefusal (L1485)
- structure ProvisionalSentenceRestitutionSecurity (L1501)
- def ValidProvisionalSentenceRestitutionSecurity (L1507)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions

**Declarations:** 2  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ActionConsolidation (L1626)
- def MayConsolidateActions (L1632)

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 15  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).

- structure Rule12InterventionApplication (L7030)
- def Rule12InterventionEligible (L7038)
- def Rule12CourtMayGrantIntervention (L7043)
- def Rule12LeaveOrderValid (L7046)
- def Rule12AncillaryOrders (L7049)
- def Rule12AncillaryOrdersValid (L7052)
- def Rule12LeaveNormativeForce (L7055)
- def Rule12AncillaryOrdersNormativeForce (L7056)
- theorem rule12_leave_power_is_discretionary (L7058)
- theorem rule12_ancillary_orders_are_discretionary (L7061)
- theorem rule12_leave_order_requires_eligible_application (L7064)
- theorem rule12_ancillary_orders_require_eligible_application (L7070)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L7076)
- structure InterventionApplication (L1638)
- def MayApplyToIntervene (L1643)

**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 31  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L7084)
- def Rule13SubstantiveGround (L7110)
- def Rule13ServiceAndTimingCompliant (L7114)
- def Rule13DefendedThirdPartyCompliant (L7122)
- def Rule13PartyStatusCompliant (L7127)
- def Rule13ExistingPartyNoticeCompliant (L7130)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L7134)
- theorem rule13_after_close_requires_court_leave (L7141)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L7150)
- structure Rule13StatementRequirements (L11354)
- def Rule13StatementRequirementsCompliant (L11360)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L11367)
- structure Rule13ThirdPartyPleadingRights (L11375)
- def Rule13ThirdPartyPleadingRightsValid (L11382)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L11390)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L11396)
- structure Rule13FurtherPleadingRoleAllocation (L11402)
- def Rule13FurtherPleadingRolesValid (L11410)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L11419)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L11426)
- structure Rule13ExistingPartyThirdPartyNotice (L11433)
- def Rule13ExistingPartyNoticeValid (L11441)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L11448)
- structure Rule13SeparationApplication (L11456)
- def Rule13SeparationApplicationValid (L11465)
- def Rule13SeparationNormativeForce (L11475)
- theorem rule13_separation_power_is_discretionary (L11477)
- theorem rule13_separation_order_requires_application_by_joined_party (L11480)
- theorem rule13_separate_hearing_order_requires_binding_condition (L11488)
- structure ThirdPartyNotice (L1649)
- def ValidThirdPartyNotice (L1660)

**Proof boundary:** captures the substantive gateway, Form 7/sheriff service, copies and filing/service deadline, post-close leave, defended-third-party notice and party status. The added models cover Rule 17/18 statement requirements, third-party plea/exception and liability-contest rights, Rule 24 reconvention restriction, Rule 13(7) role allocation, the existing-party no-second-notice route, and the joined party's separation application with the binding-condition constraint. Separation remains discretionary. Rule 13 is still partial: the models are not yet joined into one stateful third-party proceeding and need adversarial timing, pleading-role and separation tests.

### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations

**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive LitigantEntity (L1669)
- structure EntityProceeding (L1675)
- def ValidEntityProceeding (L1679)
- structure PartnerParticularsRequest (L1682)
- def ValidPartnerParticularsResponse (L1687)

### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney

**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure AttorneyRepresentationNotice (L1693)
- def ValidAttorneyRepresentationNotice (L1698)
- structure AttorneyWithdrawal (L1703)
- def ValidAttorneyWithdrawal (L1710)

### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae

**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ConstitutionalIssueNotice (L1717)
- def ValidConstitutionalIssueNotice (L1724)
- structure AmicusConsentAdmission (L1731)
- def ValidAmicusConsentAdmission (L1738)
- structure AmicusApplicationWithoutConsent (L1743)
- def ValidAmicusApplicationWithoutConsent (L1750)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences

**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ApplicationNotice (L1764)
- def ValidRule30ApplicationNotice (L1768)
- structure Rule30HearingOutcome (L1771)
- def ValidRule30HearingOutcome (L1777)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1782)
- structure Rule30OrderCompliance (L1788)
- def ValidRule30OrderCompliance (L1794)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1798)
- structure Rule30ADefaultNotice (L1806)
- def ValidRule30ADefaultNotice (L1812)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1818)
- inductive Rule30ARelief (L1823)
- structure Rule30AApplicationOutcome (L1829)
- def ValidRule30AApplicationOutcome (L1836)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1841)

### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B

**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)

- inductive CourtFilingChannel (L1852)
- inductive EJusticeActivity (L1858)
- def eJusticeActivities (L1867)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1876)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1879)
- structure EJusticeCourtContext (L1882)
- def EJusticeAppliesByDefault (L1888)
- def ValidChannelForExistingCase (L1891)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1901)
- theorem ejustice_legacy_case_may_remain_conventional (L1911)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1921)
- structure EJusticeLegacyCaseTransition2026 (L1935)
- def ValidEJusticeLegacyCaseTransition2026 (L1940)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1948)
- structure EJusticeServiceContext (L1959)
- def ValidEJusticeService (L1972)
- theorem registered_user_service_uses_ejustice_unless_exception (L1981)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L1989)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2000)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2011)
- structure Rule49LeaveApplication2026 (L2021)
- def ValidRule49LeaveApplication2026 (L2035)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2047)
- structure Rule49ReasonsRequest2026 (L2065)
- def ValidRule49ReasonsRequest2026 (L2071)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2078)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L2097)
- def ValidRule30ChallengeTimeline (L2105)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2114)
- def rule30CourtDayDeadlineSpecification (L2129)
- def rule30NoticeDeadlineSpecification (L2140)
- def rule30CurePeriodSpecification (L2144)
- def rule30ApplicationWindowSpecification (L2148)
- def rule30NoticeExpiry (L2152)
- def rule30CureExpiry (L2156)
- def rule30ApplicationExpiry (L2160)
- def gregorianDateOnOrBefore (L2165)
- def gregorianDateStrictlyAfter (L2170)
- structure Rule30ChallengeDates (L2175)
- def ValidRule30ChallengeDates (L2184)
- theorem rule30_notice_expiry_uses_ten_court_days (L2202)
- theorem rule30_cure_expiry_counts_ten_court_days (L2206)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2210)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2214)
- theorem rule30_date_timeline_rejects_late_notice (L2223)
- theorem rule30_date_timeline_rejects_application_after_window (L2232)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2241)
- def ruleCourtDayDeadlineSpecification (L2249)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L2266)
- def eJusticeRejectionNoticeDeadlineSpecification (L2276)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2286)
- def eJusticeContactUpdateExpiry (L2296)
- def eJusticeRejectionNoticeExpiry (L2300)
- def eJusticeCorrectedResubmissionExpiry (L2304)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2309)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2314)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2319)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2329)
- def rule6SeasonalExclusionDatesBetween (L2333)
- def rule6SeasonalExclusionDatesForSearch (L2341)
- def rule6CourtDayDeadlineSpecification (L2348)
- def rule6NoticeToOpposeDeadlineSpecification (L2359)
- def rule6MinimumHearingNoticeSpecification (L2363)
- def rule6AnsweringAffidavitDeadlineSpecification (L2367)
- def rule6SetDownApplicationDeadlineSpecification (L2371)
- def rule6SetDownApplicationExpiry (L2375)
- def rule6ReplyingAffidavitDeadlineSpecification (L2380)
- def rule6SeasonalDeadlineExpiry (L2384)
- def rule6MinimumHearingDate (L2392)
- def rule6NoticeToOpposeExpiry (L2396)
- def rule6AnsweringAffidavitExpiry (L2399)
- def rule6ReplyingAffidavitExpiry (L2404)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2409)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2414)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2418)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2422)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2426)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2430)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2444)
- def rule17CombinedSummonsPleadingExpiry (L2448)
- def isRule26SeasonalExclusionDate (L2453)
- def rule26SeasonalExclusionDatesBetween (L2457)
- def rule26SeasonalExclusionDatesForSearch (L2465)
- def rule26BarNoticeDeadlineSpecification (L2472)
- def rule26BarNoticeExpiry (L2482)
- def rule35DiscoveryDeadlineSpecification (L2489)
- def rule35DiscoveryExpiry (L2493)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2497)
- def rule35AdditionalDocumentResponseExpiry (L2501)
- def rule43RespondentReplyDeadlineSpecification (L2506)
- def rule43RespondentReplyExpiry (L2510)
- def rule43HearingNoticeLeadTimeSpecification (L2515)
- def rule43HearingNoticeLatestDate (L2519)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2524)
- def rule58ClaimParticularsEarliestDate (L2528)
- def rule58CourtApplicationMinimumPeriodSpecification (L2533)
- def rule58CourtApplicationEarliestDate (L2537)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2542)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2546)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2551)
- theorem rule35_discovery_period_is_20_court_days (L2555)
- theorem rule35_additional_document_response_is_10_court_days (L2559)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2563)
- theorem rule43_hearing_requires_10_court_days_notice (L2567)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2571)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2575)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2584)
- def rule28ObjectionExpiry (L2588)
- def rule28LeaveApplicationDeadlineSpecification (L2592)
- def rule28LeaveApplicationExpiry (L2596)
- def rule28UnopposedAmendmentDeadlineSpecification (L2601)
- def rule28UnopposedAmendmentExpiry (L2605)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2610)
- def rule28CourtAuthorisedAmendmentExpiry (L2614)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2619)
- def rule28ConsequentialAdjustmentExpiry (L2623)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2628)
- def rule29TrialSetDownNoticeExpiry (L2632)
- def rule34OfferAcceptanceDeadlineSpecification (L2637)
- def rule34OfferAcceptanceExpiry (L2641)
- def rule34PerformanceDeadlineSpecification (L2646)
- def rule34PerformanceExpiry (L2650)
- def rule34JudgmentApplicationNoticeSpecification (L2655)
- def rule34JudgmentApplicationEarliestDate (L2659)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2664)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2668)
- def rule37PlaintiffPretrialNoticeSpecification (L2673)
- def rule37PlaintiffPretrialNoticeExpiry (L2677)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2682)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2686)
- def rule37ConferenceLatestDateSpecification (L2691)
- def rule37ConferenceLatestDate (L2695)
- def rule37PretrialDocumentsLatestDateSpecification (L2700)
- def rule37PretrialDocumentsLatestDate (L2704)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2709)
- def rule38WitnessDocumentLodgementExpiry (L2713)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2718)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2722)
- def rule38ThingLocationResponseDeadlineSpecification (L2727)
- def rule38ThingLocationResponseExpiry (L2731)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2736)
- def rule38ThingInspectionNoticeExpiry (L2740)
- theorem rule28_objection_period_is_10_court_days (L2745)
- theorem rule28_leave_application_period_is_10_court_days (L2749)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2753)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2757)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2761)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2765)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2769)
- theorem rule34_performance_period_is_10_court_days (L2773)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2777)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2781)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2785)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2789)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2793)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2797)
- theorem rule38_document_lodgement_period_is_10_court_days (L2801)
- theorem rule38_document_availability_notice_is_5_court_days (L2805)
- theorem rule38_thing_location_response_is_10_court_days (L2809)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2813)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2819)
- def rule47SecurityFurnishingExpiry (L2823)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2828)
- def rule48TaxationReviewNoticeExpiry (L2832)
- def rule48StatedCaseSupplyDeadlineSpecification (L2837)
- def rule48StatedCaseSupplyExpiry (L2841)
- def rule48PartySubmissionsDeadlineSpecification (L2846)
- def rule48PartySubmissionsExpiry (L2850)
- def rule48TaxingMasterReportDeadlineSpecification (L2855)
- def rule48TaxingMasterReportExpiry (L2859)
- def rule48FurtherSubmissionsDeadlineSpecification (L2864)
- def rule48FurtherSubmissionsExpiry (L2868)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2873)
- def rule49ACriminalAppealNoticeExpiry (L2877)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2882)
- def rule51CriminalAppealHearingNoticeLatestDate (L2886)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2891)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2895)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2899)
- theorem rule48_party_submissions_period_is_15_court_days (L2903)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2907)
- theorem rule48_further_submissions_period_is_10_court_days (L2911)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2915)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2919)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2929)
- def rule46ReservePriceStipulationExpiry (L2933)
- def rule46SaleAfterAttachmentMinimumSpecification (L2938)
- def rule46SaleEarliestDate (L2942)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2947)
- def rule46SalePublicationLatestLeadTimeSpecification (L2951)
- def rule46SalePublicationEarliestDate (L2955)
- def rule46SalePublicationLatestDate (L2960)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2965)
- def rule46SheriffNoticeToCreditorsLatestDate (L2969)
- def rule46ConditionsPreparationLeadTimeSpecification (L2974)
- def rule46ConditionsPreparationLatestDate (L2978)
- def rule46FurtherConditionsLeadTimeSpecification (L2983)
- def rule46FurtherConditionsLatestDate (L2987)
- def rule46ConditionsSettlementLeadTimeSpecification (L2992)
- def rule46ConditionsSettlementLatestDate (L2996)
- def rule46ConditionsInspectionLeadTimeSpecification (L3001)
- def rule46ConditionsInspectionStartDate (L3005)
- def rule46ConditionsServiceLeadTimeSpecification (L3010)
- def rule46ConditionsServiceLatestDate (L3014)
- def rule46ConditionsModificationLeadTimeSpecification (L3019)
- def rule46ConditionsModificationLatestDate (L3023)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3028)
- def rule46ModificationApplicationNoticeExpiry (L3038)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3043)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3047)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3051)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3055)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3059)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3063)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3067)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3071)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3075)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3079)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3083)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3087)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L3094)
- def rule36MedicalExaminationEarliestDate (L3098)
- def rule36ExaminationObjectionDeadlineSpecification (L3103)
- def rule36ExaminationObjectionExpiry (L3107)
- def rule36MedicalRecordsDeadlineSpecification (L3112)
- def rule36MedicalRecordsExpiry (L3116)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3121)
- def rule36ReportExistenceNoticeExpiry (L3125)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3130)
- def rule36PlaintiffExpertNoticeExpiry (L3134)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3139)
- def rule36DefendantExpertNoticeExpiry (L3143)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3148)
- def rule36PlaintiffExpertSummaryExpiry (L3152)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3157)
- def rule36DefendantExpertSummaryExpiry (L3161)
- def rule36JointExpertMinuteDeadlineSpecification (L3166)
- def rule36JointExpertMinuteExpiry (L3170)
- def rule36PlanNoticeDeadlineSpecification (L3175)
- def rule36PlanNoticeExpiry (L3179)
- def rule36PlanAdmissionDeadlineSpecification (L3184)
- def rule36PlanAdmissionExpiry (L3188)
- def rule41AMediationCompletionDeadlineSpecification (L3193)
- def rule41AMediationCompletionExpiry (L3197)
- def rule41AMediationJointMinuteDeadlineSpecification (L3202)
- def rule41AMediationJointMinuteExpiry (L3206)
- def rule41AExtensionNoticeDeadlineSpecification (L3211)
- def rule41AExtensionNoticeExpiry (L3215)
- def rule45MovableSaleMinimumPeriodSpecification (L3220)
- def rule45MovableSaleEarliestDate (L3224)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3229)
- def rule45SheriffSaleNoticeLatestDate (L3233)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3238)
- def rule45SheriffSecondSaleNoticeLatestDate (L3242)
- def rule46ARespondentOppositionDeadlineSpecification (L3247)
- def rule46ARespondentOppositionExpiry (L3251)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3256)
- def rule46AEarliestHearingDate (L3260)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3266)
- def rule57CuratorAndMasterNoticeLatestDate (L3270)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3275)
- def rule68SheriffAccountTaxationRequestExpiry (L3279)
- def rule70TaxationInspectionPeriodSpecification (L3284)
- def rule70TaxationInspectionPeriodExpiry (L3288)
- def rule70TaxationObjectionDeadlineSpecification (L3296)
- def rule70TaxationObjectionExpiry (L3300)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3308)
- def rule70TaxationHearingNoticeLatestDate (L3312)
- structure Rule70TaxationDateContext (L3317)
- def rule70TaxationDatePermitted (L3325)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3331)
- theorem rule36_exam_objection_period_is_5_court_days (L3335)
- theorem rule36_medical_records_period_is_10_court_days (L3339)
- theorem rule36_report_notice_period_is_5_court_days (L3343)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3347)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3351)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3355)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3359)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3363)
- theorem rule36_plan_notice_period_is_60_court_days (L3367)
- theorem rule36_plan_admission_period_is_10_court_days (L3371)
- theorem rule41a_mediation_period_is_30_court_days (L3375)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3379)
- theorem rule41a_extension_notice_period_is_5_court_days (L3383)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3387)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3391)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3395)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3399)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3403)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3407)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3411)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3415)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3419)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3423)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3427)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3435)
- def rule36ExaminationReportDeadlineSpecification (L3447)
- def rule36ExaminationReportExpiry (L3457)
- def rule37BSetDownDeadlineSpecification (L3462)
- def rule37BSetDownExpiry (L3472)
- def rule37BRegistrarNoticeDeadlineSpecification (L3477)
- def rule37BRegistrarNoticeExpiry (L3487)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3492)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3496)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3500)
- theorem rule36_examination_report_period_is_two_calendar_months (L3504)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3508)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3512)
- def rule49AppellantSetDownDeadlineSpecification (L3516)
- def rule49RespondentSetDownDeadlineSpecification (L3520)
- def rule49AppellantSetDownExpiry (L3524)
- def rule49RespondentSetDownExpiry (L3529)
- structure Rule49SetDownDateTimeline (L3535)
- def ValidRule49SetDownDateTimeline (L3542)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3558)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3562)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3566)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3573)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3580)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3587)
- def rule49HearingNoticeLeadTimeSpecification (L3598)
- def rule49AppellantHeadsLeadTimeSpecification (L3602)
- def rule49RespondentHeadsLeadTimeSpecification (L3606)
- def rule49HearingNoticeLatestDate (L3610)
- def rule49AppellantHeadsLatestDate (L3615)
- def rule49RespondentHeadsLatestDate (L3620)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3625)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3629)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3633)
- def rule49LeaveApplicationDeadlineSpecification (L3637)
- def rule49LeaveExpiryFromOrder (L3641)
- def rule49LeaveExpiryFromReasons (L3645)
- structure Rule49LeaveApplicationDates (L3649)
- def ValidRule49LeaveApplicationDates (L3657)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3679)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3683)
- theorem rule49_leave_application_valid_on_order_deadline (L3687)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3695)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3703)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3711)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3726)
- def ValidEJusticeDocumentUpload2026 (L3746)
- structure EJusticeHyperlinkUse (L3766)
- def ValidEJusticeHyperlinkUse (L3773)
- structure EJusticeTechnicalFailure (L3779)
- def ValidEJusticeTechnicalFailure (L3786)
- structure EJusticeFilingReceipt (L3791)
- def ValidEJusticeFilingReceipt (L3798)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3804)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3811)
- structure EJusticeRejectedDocument (L3818)
- def ValidEJusticeRejectedDocument (L3825)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3831)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 44  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3845)
- def ValidRule49SetDown2026 (L3853)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3864)
- theorem rule49_appellant_setdown_application_within_60_days (L3870)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3876)
- structure Rule49AppealRecord2026 (L3884)
- def ValidRule49AppealRecord2026 (L3899)
- structure Rule49AppealHeads2026 (L3911)
- def ValidRule49AppealHeads2026 (L3923)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3932)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3939)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3951)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3965)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3983)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3992)
- structure Rule49RegistrarSetDown2026 (L4004)
- def ValidRule49RegistrarSetDown2026 (L4010)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4016)
- structure Rule49LapseConfirmation2026 (L4025)
- def ValidRule49LapseConfirmation2026 (L4030)
- theorem rule49_confirmation_application_requires_lapse (L4038)
- structure Rule49Reinstatement2026 (L4044)
- def ValidRule49Reinstatement2026 (L4050)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4057)
- inductive Rule49IntellectualPropertyAppealAct (L4069)
- inductive Rule49IntellectualPropertyAgentType (L4074)
- structure Rule49IntellectualPropertyAgentService (L4079)
- def ValidRule49IntellectualPropertyAgentService (L4085)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4095)
- structure Rule49StatutoryAppealScope2026 (L4106)
- def ValidRule49StatutoryAppealScope2026 (L4113)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4122)
- structure Rule49UrgentAppealDirection2026 (L4130)
- def ValidRule49UrgentAppealDirection2026 (L4136)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4143)
- structure Rule49SpecialCaseAppeal2026 (L4157)
- def ValidRule49SpecialCaseAppeal2026 (L4165)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4174)
- theorem rule49_court_may_require_whole_record_in_special_case (L4183)
- structure Rule49RecordOmissionAgreement2026 (L4192)
- def ValidRule49RecordOmissionAgreement2026 (L4202)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4214)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4224)
- theorem rule49_court_may_require_whole_record_after_omissions (L4231)


### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L4243)
- def ValidEJusticeRegisteredUserDuties (L4250)
- structure EJusticeServiceDeskAssistance (L4257)
- def ValidEJusticeServiceDeskAssistance (L4267)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L4282)
- structure Rule4ASubsequentService2026 (L4289)
- def ValidRule4ASubsequentService2026 (L4300)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4311)
- structure Rule6UrgentOrderReconsideration2026 (L4332)
- def ValidRule6UrgentOrderReconsideration2026 (L4341)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4347)
- structure Rule37DocumentPreparationAllocation2026 (L4356)
- def ValidRule37DocumentPreparationAllocation2026 (L4362)
- inductive Rule37AConferenceMethod2026 (L4369)
- structure Rule37ACaseManagementConference2026 (L4374)
- def ValidRule37ACaseManagementConference2026 (L4386)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4404)
- def ValidRule49ACriminalAppealNotice2026 (L4414)
- structure Rule49ACriminalRecord2026 (L4426)
- def ValidRule49ACriminalRecord2026 (L4440)
- structure Rule50AppealSetDown2026 (L4451)
- def ValidRule50AppealSetDown2026 (L4468)
- theorem rule50_appellant_setdown_application_within_40_days (L4491)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4499)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4509)
- def rule50AppellantSetDownDeadlineSpecification (L4519)
- def rule50RespondentSetDownDeadlineSpecification (L4523)
- def rule50AppellantSetDownExpiry (L4527)
- def rule50RespondentSetDownExpiry (L4531)
- structure Rule50SetDownDateTimeline (L4535)
- def ValidRule50SetDownDateTimeline (L4545)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4564)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4568)
- theorem rule50_appellant_may_apply_on_day_forty (L4572)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4582)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4592)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4602)
- theorem rule50_respondent_may_apply_on_day_sixty (L4612)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4622)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4632)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4636)
- inductive Rule51ServiceChannel2026 (L4640)
- structure Rule51NoticeService2026 (L4647)
- def ValidRule51NoticeService2026 (L4654)
- structure Rule51IncarceratedAppellantNotice2026 (L4663)
- def ValidRule51IncarceratedAppellantNotice2026 (L4670)
- structure Rule52ReservedQuestionRecord2026 (L4679)
- def ValidRule52ReservedQuestionRecord2026 (L4693)
- structure Rule53ReviewRecordAccess2026 (L4721)
- def ValidRule53ReviewRecordAccess2026 (L4746)
- def rule53RecordDispatchDeadlineSpecification (L4975)
- def rule53RecordDispatchExpiry (L4979)
- structure Rule53RecordDispatchDates (L4983)
- def ValidRule53RecordDispatchDates (L4990)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4998)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5002)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5009)
- structure Rule62CourtFileAndBundle2026 (L5297)
- def ValidRule62CourtFileAndBundle2026 (L5318)
- structure EJusticeTrialExhibit2026 (L5342)
- def ValidEJusticeTrialExhibit2026 (L5349)
- structure EJusticeSystemScope2026 (L5357)
- def ValidEJusticeSystemScope2026 (L5366)
- structure EJusticeRegisteredUserReceipt2026 (L5372)
- def ValidEJusticeRegisteredUserReceipt2026 (L5382)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5393)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5400)
- theorem ejustice_registered_email_service_is_deemed_service (L5406)
- structure EJusticeAdjudication2026 (L5414)
- def ValidEJusticeAdjudication2026 (L5419)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 23  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5428)
- def ValidRule49AppealSecurityApplication2026 (L5435)
- theorem rule49_security_requires_good_cause_application (L5445)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5453)
- inductive Rule54IndictmentIssuer2026 (L5462)
- inductive Rule54NoticeAndDeliveryActor2026 (L5472)
- structure Rule54IndictmentProcess2026 (L5478)
- def ValidRule54IndictmentProcess2026 (L5492)
- inductive Rule54SubpoenaIssuer2026 (L5507)
- inductive Rule54SubpoenaServiceMethod2026 (L5513)
- inductive Rule54AgreedCopyTransmission2026 (L5521)
- structure Rule54CriminalSubpoena2026 (L5530)
- def Rule54ServiceMethodConditions2026 (L5562)
- def ValidRule54CriminalSubpoena2026 (L5572)
- theorem rule54_substituted_service_requires_qualified_recipient (L5602)
- theorem rule54_affixing_requires_closed_premises (L5613)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5625)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5636)
- structure Rule54ChangeOfTrialPlace2026 (L5647)
- def ValidRule54ChangeOfTrialPlace2026 (L5653)
- structure Rule54CommittedForSentence2026 (L5661)
- def ValidRule54CommittedForSentence2026 (L5666)
- structure Rule54UnpaidContemptFineWarrant2026 (L5671)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5678)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5691)
- def ValidClassActionDefinition2025 (L5698)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5711)
- def ValidRule41AMediationElectionNotice2025 (L5726)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L13784)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L13794)

### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway

**Declarations:** 7
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.

- structure Rule8RestitutionSecurityDemand (L1522)
- def ValidRule8RestitutionSecurityDemand (L1528)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1534)
- structure Rule8PrincipalCaseGateway (L1541)
- def MayEnterRule8PrincipalCase (L1548)
- theorem rule8_principal_case_requires_payment_or_security_default (L1553)
- theorem rule8_security_default_is_not_inferred_without_demand (L1560)

### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8IssuanceAndDocuments (L1270)
- def ValidRule8IssuanceAndDocuments (L1277)
- theorem rule8_3_requires_all_foundation_documents_served (L1283)

### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PlaintiffSetDown (L1289)
- def ValidRule8PlaintiffSetDown (L1293)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1296)

### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8DefendantResponse (L1302)
- def ValidRule8DefendantResponse (L1309)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1316)

### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PrincipalCasePleadingSequence (L1366)
- def ValidRule8PrincipalCasePleadingSequence (L1376)
- theorem rule8_11_timely_notice_deems_combined_summons (L1392)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1401)

### lean/RuleSpecificModels.lean — Rule 8(6) — admission and judgment

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1430)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1437)
- def Rule8AdmissionJudgmentNormativeForce (L1443)
- theorem rule8_6_judgment_power_is_discretionary (L1445)

### lean/RuleSpecificModels.lean — Rule 8(8) — refusal discretion

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- def Rule8RefusalPleaOrderNormativeForce (L1492)
- def Rule8RefusalCostsOrderNormativeForce (L1493)
- theorem rule8_8_plea_order_power_is_discretionary (L1495)
- theorem rule8_8_costs_order_power_is_discretionary (L1498)

### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion

**Declarations:** 5
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.

- structure Rule8OralEvidenceDiscretion (L1460)
- def MayHearRule8OralEvidence (L1464)
- def Rule8OralEvidenceNormativeForce (L1467)
- theorem rule8_oral_evidence_power_is_discretionary (L1469)
- theorem rule8_oral_evidence_requires_relevant_issue (L1472)

### lean/CivilActionSequenceModels.lean — Rule 19 — notice of intention to defend

**Declarations:** 6  
**Rule/source references:** [Rule 19, source line 1721](../Uniform-Rules-of-Court.md#L1721); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure NoticeToDefend (L15)
- def ValidNoticeToDefend (L26)
- theorem ordinary_notice_to_defend_minimum (L33)
- theorem state_notice_to_defend_has_extended_period_or_authorisation (L41)
- def NoticeWaivesObjection (L50)
- theorem notice_to_defend_does_not_itself_waive_objection (L52)

### lean/CivilActionSequenceModels.lean — Rule 20 — declaration

**Declarations:** 3  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)

- structure DeclarationRequirement (L58)
- def ValidDeclaration (L69)
- theorem declaration_contents_follow_when_delivered (L77)

### lean/CivilActionSequenceModels.lean — Rule 21 — further particulars

**Declarations:** 3  
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)

- structure FurtherParticularsRequest (L86)
- def ValidFurtherParticularsRequest (L94)
- theorem further_particulars_are_confined_to_necessity (L99)

### lean/CivilActionSequenceModels.lean — Rule 22 — plea

**Declarations:** 4  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)

- structure PleaContent (L109)
- def ValidPleaContent (L115)
- def DeemedAdmitted (L123)
- theorem unaddressed_allegation_is_deemed_admitted (L126)

### lean/CivilActionSequenceModels.lean — Rule 23 — exceptions and striking out

**Declarations:** 4  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)

- structure VaguePleadingException (L133)
- def ValidVaguePleadingException (L140)
- structure ExceptionGround (L147)
- def IsRule23ExceptionGround (L151)

### lean/CivilActionSequenceModels.lean — Rule 24 — claim in reconvention

**Declarations:** 4  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)

- structure Reconvention (L156)
- def ValidReconvention (L163)
- structure ThirdPartyReconvention (L168)
- def ValidThirdPartyReconvention (L172)

### lean/CivilActionSequenceModels.lean — Rule 25 — replication and subsequent pleadings

**Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)

- structure ReplicationTiming (L177)
- def ValidReplicationTiming (L184)
- theorem replication_deadline_is_fifteen_days (L190)

### lean/CivilActionSequenceModels.lean — Rule 26 — barring

**Declarations:** 3  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)

- structure PleadingDefault (L198)
- def IsBarredUnderRule26 (L207)
- theorem rule26_notice_default_requires_five_days (L213)

### lean/CivilActionSequenceModels.lean — Rule 27 — extension, abridgement and condonation

**Declarations:** 3  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)

- structure Rule27Relief (L224)
- def CourtMayGrantRule27Relief (L230)
- def Rule27ReliefGranted (L234)

### lean/CivilActionSequenceModels.lean — Rule 28 — amendment

**Declarations:** 4  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- structure ProposedAmendment (L239)
- def UnopposedAmendmentMayBeEffected (L248)
- def OpposedAmendmentMaySeekLeave (L252)
- def CourtAuthorisedAmendmentTimely (L256)

### lean/CivilActionSequenceModels.lean — Rule 29 — close of pleadings and trial set-down

**Declarations:** 4  
**Rule/source references:** [Rule 29, source line 2050](../Uniform-Rules-of-Court.md#L2050)

- inductive PleadingsClosureGround (L262)
- structure TrialSetDownNotice (L269)
- def ValidTrialSetDownNotice (L275)
- theorem trial_date_notice_due_within_ten_days (L280)

### lean/CivilActionSequenceModels.lean — Rule 31 — confession and default judgment

**Declarations:** 22  
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)

- structure NonLiquidatedDefaultJudgment (L288)
- def MaySeekNonLiquidatedDefaultJudgment (L294)
- structure RescissionForGoodCause (L300)
- def MayApplyForRule31Rescission (L306)
- structure Rule31Confession (L483)
- def ValidRule31Confession (L491)
- theorem rule31_confession_requires_independent_witness_or_affidavit (L499)
- structure Rule31HearingSetDown (L505)
- def ValidRule31HearingSetDown (L514)
- theorem rule31_nonliquidated_default_requires_evidence (L521)
- inductive Rule31RegistrarDisposition (L525)
- structure Rule31RegistrarApplication (L534)
- def ValidRule31RegistrarApplication (L542)
- def Rule31RegistrarMustReferToCourt (L547)
- theorem rule31_residential_execution_must_be_referred (L550)
- structure Rule31RegistrarReconsideration (L555)
- def ValidRule31RegistrarReconsideration (L560)
- structure Rule31ConsentRescission (L565)
- def MaySeekRule31ConsentRescission (L570)
- structure Rule31PaidRescission (L574)
- def MaySeekRule31PaidRescission (L585)
- theorem rule31_paid_rescission_requires_full_payment_and_proof (L593)

### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment

**Declarations:** 31  
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)

- inductive SummaryJudgmentClaim (L311)
- structure SummaryJudgmentApplication (L318)
- def MayApplyForSummaryJudgment (L324)
- structure Rule32PlaintiffAffidavit (L327)
- def ValidRule32PlaintiffAffidavit (L336)
- theorem rule32_affidavit_must_verify_cause_and_amount (L341)
- structure Rule32LiquidDocumentSetDown (L345)
- def ValidRule32LiquidDocumentSetDown (L351)
- theorem rule32_liquid_document_requires_copy_and_fifteen_days (L355)
- structure Rule32DefendantSecurity (L362)
- def ValidRule32Security (L366)
- structure Rule32BonaFideDefenceEvidence (L369)
- def ValidRule32DefenceAffidavit (L377)
- theorem rule32_defence_affidavit_requires_five_days_and_full_disclosure (L382)
- structure Rule32OralDefenceEvidence (L389)
- def ValidRule32OralDefenceEvidence (L396)
- def Rule32DefendantHasShownEntitlementToDefend (L401)
- theorem rule32_valid_security_is_defence_route (L408)
- structure Rule32EvidenceLimits (L414)
- def ValidRule32EvidenceLimits (L419)
- def Rule32CourtMayQuestionOralWitness (L422)
- inductive Rule32Disposition (L425)
- structure Rule32PartialClaimDisposition (L433)
- def ValidRule32PartialClaimDisposition (L439)
- structure Rule32LeaveTerms (L444)
- def ValidRule32LeaveTerms (L451)
- inductive Rule32CostOrder (L455)
- structure Rule32Costs (L462)
- def Rule32PlaintiffAbuseCostGround (L470)
- def Rule32PlaintiffPostTrialCostGround (L473)
- inductive Rule32Subrule8AStatus (L477)

### lean/TrialAndRemedialModels.lean — Rule 33 — special cases and separation of issues

**Declarations:** 23  
**Rule/source references:** [Rule 33, source line 2354](../Uniform-Rules-of-Court.md#L2354)

- structure SpecialCaseStatement (L16)
- def ValidSpecialCase (L24)
- structure SeparateIssueOrder (L29)
- def Rule33SeparateIssuePower (L36)
- def Rule33SeparateIssueOrderMade (L39)
- theorem rule33_separate_issue_power_does_not_compel_order (L44)
- structure Rule33SpecialCaseSignatures (L51)
- def ValidRule33SpecialCaseSignatures (L57)
- structure Rule33SpecialCaseSetDown (L63)
- def ValidRule33SpecialCaseSetDown (L69)
- structure Rule33ProtectedPartyVerification (L74)
- def Rule33CourtMayRequireProtectedPartyProof (L79)
- def ValidRule33ProtectedPartyProof (L84)
- structure Rule33SpecialCaseHearing (L88)
- def ValidRule33SpecialCaseHearing (L94)
- structure Rule33SeparateIssueOrder (L100)
- def Rule33CourtMayOrderSeparateIssue (L109)
- def Rule33CourtMustOrderSeparateIssueOnApplication (L115)
- def Rule33StayRequiresSeparateCourtDirection (L121)
- structure Rule33PostDecisionDirections (L124)
- def Rule33PostDecisionPowersAvailable (L129)
- structure Rule33AgreedFactsPointOfLaw (L135)
- def Rule33MayGiveJudgmentWithoutEvidence (L140)

### lean/TrialAndRemedialModels.lean — Rule 34 — offers and tenders

**Declarations:** 36  
**Rule/source references:** [Rule 34, source line 2398](../Uniform-Rules-of-Court.md#L2398); Rule 34(8) 2023 address amendment is identified in the source text.

- structure SettlementOffer (L148)
- def ValidSettlementOffer (L157)
- def ValidOfferAcceptance (L162)
- structure AcceptedOfferDefault (L165)
- def MayApplyForJudgmentOnAcceptedOffer (L169)
- def WithoutPrejudiceOfferProtectedBeforeJudgment (L173)
- inductive Rule34OfferCharacter (L178)
- structure Rule34MoneyOffer (L183)
- def ValidRule34MoneyOffer (L190)
- structure Rule34ActTender (L194)
- def ValidRule34ActTender (L202)
- structure Rule34ContributionOffer (L208)
- def ValidRule34ContributionOffer (L215)
- structure Rule34MultipleDefendantOrThirdPartyOffer (L220)
- def ValidRule34MultipleDefendantOrThirdPartyOffer (L226)
- structure Rule34OfferNotice (L232)
- def ValidRule34OfferNotice (L240)
- def Rule34CostsOnlySetDownAvailable (L247)
- structure Rule34Acceptance (L250)
- def ValidRule34Acceptance (L257)
- structure Rule34RegistrarHandover (L263)
- def ValidRule34RegistrarHandover (L268)
- structure Rule34AcceptedOfferDefault (L273)
- def MaySeekRule34JudgmentOnDefault (L281)
- structure Rule34AlternativeNoticeAddress (L287)
- def ValidRule34AlternativeNoticeAddress (L294)
- structure Rule34CostsApplication (L301)
- def MayApplyForRule34Costs (L307)
- structure Rule34WithoutPrejudiceProtection (L311)
- def ValidRule34WithoutPrejudiceProtection (L317)
- def Rule34PostJudgmentDisclosureForCosts (L323)
- structure Rule34CostsReconsideration (L327)
- def ValidRule34CostsReconsideration (L334)
- structure Rule34ImproperDisclosure (L340)
- def Rule34ImproperDisclosureCostConsequence (L345)
- inductive Rule34ExtendedApplication (L350)

### lean/TrialAndRemedialModels.lean — Rule 34A — interim payments

**Declarations:** 3  
**Rule/source references:** [Rule 34A, source line 2491](../Uniform-Rules-of-Court.md#L2491)

- structure InterimPaymentApplication (L358)
- def InterimPaymentThreshold (L369)
- def InterimPaymentMayBeOrdered (L379)

### lean/TrialAndRemedialModels.lean — Rule 37 — pre-trial direction amendment

**Declarations:** 3  
**Rule/source references:** [Rule 37(11), source transcription line 3010](../Uniform-Rules-of-Court.md#L3010).

- structure Rule37PreTrialDirectionAmendment (L2828)
- def Rule37CourtMayAmendPreTrialDirection (L2832)
- def ValidRule37PreTrialDirectionAmendment (L2836)

**Proof boundary:** represents the court's power to amend a direction made under Rule 37 before commencement of trial. It does not invent a separate deadline for the amendment itself.

### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving

**Declarations:** 11  
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)

- structure AdministrativeArchiving (L385)
- def Rule37BArchivingTrigger (L392)
- def RegistrarMayArchive (L397)
- structure ArchivingExtension (L400)
- def ValidArchivingExtension (L406)
- structure Rule37BArchiveTrigger (L413)
- def ValidRule37BArchiveTrigger (L425)
- structure Rule37BExtensionApplication (L440)
- def ValidRule37BExtensionApplication (L447)
- structure Rule37BExtensionOrder (L455)
- def ValidRule37BExtensionOrder (L465)

### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee

**Declarations:** 5  
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).

- structure RefereeReferral (L714)
- def ValidRefereeReferral (L735)
- structure RefereeInvestigationReport (L753)
- def ValidRefereeInvestigationReport (L760)
- def CourtMayDetermineRefereeRemuneration (L768)

**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.

### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission

**Declarations:** 3  
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)

- inductive Rule42Ground (L873)
- structure Rule42Application (L879)
- def ValidRule42Application (L887)

**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.

### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief

**Declarations:** 8  
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)

- inductive InterimMatrimonialRelief (L896)
- structure Rule43Application (L903)
- def Rule43RespondentBarred (L921)
- def ValidRule43Papers (L924)
- structure Rule43SummaryHearing (L938)
- def ValidRule43SummaryHearing (L948)
- structure Rule43VariationApplication (L955)
- def ValidRule43VariationApplication (L961)

### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service

**Declarations:** 2  
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)

- structure MatrimonialProcessService (L969)
- def ValidMatrimonialProcessService (L974)

### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence

**Declarations:** 4  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- structure MedicalExaminationNotice (L981)
- def ValidMedicalExaminationNotice (L998)
- structure ExpertEvidenceNotice (L1011)
- def ValidExpertEvidenceNotice (L1024)

### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden

**Declarations:** 42  
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)

- structure TrialNonAppearance (L1038)
- def Rule39PlaintiffAbsentRemedy (L1052)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L1055)
- def Rule39DefendantAbsentClaimProof (L1059)
- def Rule39DefaultingDefendantMayAppear (L1066)
- structure TrialAbsolutionApplication (L1073)
- def ValidTrialAbsolutionApplication (L1084)
- structure TrialOnusRuling (L1095)
- def ValidTrialOnusRuling (L1102)
- structure TrialSplitOnusSequence (L1108)
- def ValidTrialSplitOnusSequence (L1120)
- structure TrialThirdPartySequence (L1131)
- def ValidTrialThirdPartySequence (L1138)
- structure TrialClosingAddresses (L1145)
- def ValidTrialClosingAddresses (L1151)
- structure TrialWitnessAdvocateLimit (L1156)
- def ValidTrialWitnessAdvocateLimit (L1161)
- structure TrialProceedingsRecord (L1165)
- def ValidTrialProceedingsRecord (L1178)
- structure TrialStenographerOath (L1188)
- def ValidTrialStenographerOath (L1193)
- structure TrialTransferToMagistratesCourt (L1197)
- def ValidTrialTransferToMagistratesCourt (L1204)
- structure TrialCostsPenalty (L1211)
- def ValidTrialCostsPenalty (L1218)
- structure TrialPlaintiffAbsentOutcome (L1227)
- def ValidTrialPlaintiffAbsentOutcome (L1235)
- def CourtMayGrantFinalJudgmentForDefendant (L1241)
- structure TrialClaimRoleEquivalence (L1246)
- def ValidTrialClaimRoleEquivalence (L1251)
- structure TrialOpeningStatement (L1257)
- def ValidTrialOpeningStatement (L1262)
- structure TrialProcedureVariation (L1266)
- def ValidTrialProcedureVariation (L1270)
- structure TrialJudgeAdvocateConference (L1274)
- def ValidTrialJudgeAdvocateConference (L1279)
- structure Rule39ClosingReplyLimit (L2987)
- def ValidRule39ClosingReplyLimit (L2995)
- structure Rule39ThirdPartyEvidenceOrder (L3003)
- def ValidRule39ThirdPartyEvidenceOrder (L3016)
- structure Rule39RecordCertificationAndTranscript (L3029)
- def ValidRule39RecordCertificationAndTranscript (L3044)

### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement

**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)

- structure WithdrawalOfProceedings (L1287)
- def ValidWithdrawal (L1294)
- structure WrittenSettlementEnforcement (L1298)
- def MayApplyForSettlementJudgment (L1305)
- structure WithdrawalCosts (L1313)
- def ValidWithdrawalCosts (L1320)
- structure AbandonmentOfJudgment (L1329)
- def ValidAbandonmentOfJudgment (L1336)
- structure SettlementOrPostponementNotice (L1344)
- def ValidSettlementOrPostponementNotice (L1348)
- structure Rule42VariationScope (L1354)
- def ValidRule42VariationScope (L1361)
- structure Rule47SecurityOrder (L1368)
- def ValidRule47SecurityOrder (L1385)
- structure ExecutionCostsOnWrit (L1399)
- def ValidExecutionCostsOnWrit (L1406)
- structure MovableExecutionDistribution (L1413)
- def ValidMovableExecutionDistribution (L1425)
- structure MovableAttachmentCustody (L1439)
- def ValidMovableAttachmentCustody (L1447)
- structure SheriffReturnAndInventory (L1456)
- def ValidSheriffReturnAndInventory (L1460)
- structure IncorporealAttachment (L1465)
- def ValidIncorporealAttachment (L1477)
- structure GarnisheeDebtAttachment (L1488)
- def ValidGarnisheeDebtAttachment (L1509)
- structure ResidentialExecutionSafeguards (L1527)
- def ValidResidentialExecutionSafeguards (L1559)

### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts

**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)

- structure MagistratesCivilAppeal (L1590)
- def ValidMagistratesCivilAppeal (L1602)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1615)

### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice

**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)

- structure ReviewApplication (L1625)
- def ValidReviewApplication (L1633)

### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders

**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)

- structure OrderSuspension (L1643)
- def ValidOrderSuspension (L1649)

### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs

**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1656)
- def MayApplyForSecurityOrder (L1663)
- structure Rule47RegistrarAmountDecision (L1672)
- def Rule47RegistrarAmountDecisionCompliant (L1677)
- structure Rule47SecurityApplicationAndRemedy (L1682)
- def Rule47SecurityApplicationAndRemedyCompliant (L1693)
- structure Rule47SecurityFormAndIncrease (L1704)
- def Rule47SecurityFormAndIncreaseCompliant (L1714)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L1725)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L1732)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1837)
- def ValidSwornTranslatorAdmission (L1843)
- structure ForeignLanguageDocument (L1848)
- def ValidForeignDocumentTranslation (L1855)
- structure CourtInterpreter (L1861)
- def ValidCourtInterpretation (L1866)

- structure Rule59TranslatorAdmissionAndRegistration (L1873)
- def Rule59AdmissionAndRegistrationCompliant (L1886)
- structure Rule60CertifiedTranslationEffect (L1899)
- def Rule60CertifiedTranslationEffectCompliant (L1910)
- structure Rule61InterpreterSafeguardsAndCosts (L1919)
- def Rule61InterpreterAndCostsCompliant (L1935)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1952)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1959)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1967)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L1976)
- def ValidHearingBundle (L1984)

- structure Rule62FilingAndInspection (L2052)
- def Rule62FilingAndInspectionCompliant (L2071)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L2131)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L1993)
- def SufficientForeignAuthentication (L2004)

- structure Rule63ForeignDocumentExceptions (L2087)
- def Rule63ForeignDocumentExceptionsCompliant (L2098)
- theorem rule63_no_seal_requires_officer_certificate (L2137)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L2017)
- def RegistrarMayDestroyDocuments (L2023)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L2030)
- def CommissionerEligibleForOtherDivisionEnrolment (L2034)

- structure Rule65CommissionerAppointmentAndNotice (L2110)
- def Rule65CommissionerAppointmentCompliant (L2119)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L2146)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 5  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L2040)
- def WritRemainsExecutable (L2045)

- structure Rule66WritPrescriptionStatus (L2176)
- def Rule66ExecutionWithoutRenewalPermitted (L2181)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L2186)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L2195)
- def ValidCostsAssessment (L2201)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 22  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L2209)
- def ValidIndigentLitigantApplication (L2218)
- structure Rule40ContinuationApplication (L3068)
- def ValidRule40ContinuationApplication (L3075)
- structure Rule40RegistrarReferral (L3081)
- def Rule40RegistrarMayRefer (L3088)
- structure Rule40AttorneyMeritsInquiry (L3092)
- def ValidRule40AttorneyMeritsInquiry (L3099)
- structure Rule40ReplacementPractitioner (L3105)
- def Rule40ReplacementNominationAvailable (L3110)
- structure Rule40RosterRotation (L3114)
- def ValidRule40RosterRotation (L3118)
- structure Rule40PractitionerWithdrawal (L3122)
- def ValidRule40PractitionerWithdrawal (L3128)
- structure Rule40OpponentChallenge (L3133)
- def Rule40OpponentMayChallenge (L3140)
- structure Rule40GratuitousRepresentationStatement (L3144)
- def ValidRule40GratuitousRepresentationStatement (L3150)
- structure Rule40IndigentRecordHeading (L3157)
- def ValidRule40IndigentRecordHeading (L3162)
- structure Rule40CostsDistribution (L3166)
- def ValidRule40CostsDistribution (L3174)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L2228)
- def ExemptFromOpposingPartySecurity (L2232)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 5  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L2237)
- def RequiredCriminalRecordTransfer (L2242)

- structure Rule64ACriminalArchiveScope (L2156)
- def Rule64ACriminalArchiveTransferCompliant (L2162)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L2168)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L2248)
- def ValidRule71Disposition (L2252)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 42  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).

- structure TrialSubpoena (L2259)
- def ValidTrialSubpoena (L2264)
- structure DocumentProductionSubpoena (L2268)
- def ValidDocumentProduction (L2281)
- structure AffidavitEvidenceException (L2291)
- def AffidavitEvidencePermitted (L2297)
- structure AudiovisualEvidenceApplication (L2301)
- def ValidAudiovisualEvidenceApplication (L2309)
- structure Rule38ThingProductionSubpoena (L2843)
- structure Rule38DocumentReturnEntitlement (L2869)
- structure Rule38CommissionApplication (L2878)
- def Rule38CommissionOrderAvailable (L2886)
- structure Rule38CommissionSubpoena (L2894)
- inductive Rule38CommissionExaminationMode (L2903)
- structure Rule38CommissionExamination (L2908)
- structure Rule38CommissionObjection (L2923)
- structure Rule38CommissionRecord (L2935)
- structure Rule38AudiovisualOrder (L2957)
- structure Rule38AudiovisualLinkDefinition (L2973)

- def ValidRule38ThingProduction (L2857)
- def ValidRule38DocumentReturnEntitlement (L2874)
- def ValidRule38CommissionOrder (L2890)
- def ValidRule38CommissionSubpoena (L2899)
- def ValidRule38CommissionExamination (L2914)
- def ValidRule38CommissionObjection (L2929)
- def ValidRule38CommissionRecord (L2946)
- def ValidRule38AudiovisualOrder (L2966)
- def ValidRule38AudiovisualLinkDefinition (L2979)
- structure ThingProductionSubpoena (L776)
- def ValidThingProductionSubpoena (L789)
- structure CommissionEvidenceOrder (L801)
- def ValidCommissionEvidenceOrder (L808)
- structure CommissionWitnessSubpoena (L813)
- def ValidCommissionWitnessSubpoena (L818)
- structure CommissionerOralEvidenceProcedure (L822)
- def ValidCommissionerOralEvidenceProcedure (L830)
- structure CommissionerAdmissibilityObjection (L838)
- def ValidCommissionerAdmissibilityObjection (L843)
- structure CommissionEvidenceRecord (L848)
- def ValidCommissionEvidenceRecord (L856)
- structure AudiovisualLinkDefinition (L864)
- def ValidAudiovisualLinkDefinition (L868)
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.

### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management

**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)

- structure JudicialCaseManagementDesignation (L2319)
- def SubjectToJudicialCaseManagement (L2324)
- structure TrialReadinessCertification (L2330)
- def ValidTrialReadinessCertification (L2338)
- structure CaseManagementConferencePreparation (L2347)
- def ValidCaseManagementConferencePreparation (L2354)
- structure CaseManagementJudicialSeparation (L2362)
- def ValidCaseManagementJudicialSeparation (L2366)
- structure CaseManagementComplianceLetter (L2372)
- def ValidCaseManagementComplianceLetter (L2379)
- def TrialMayProceedInJudiciallyManagedCase (L2387)
- structure CaseManagementDiscoveryDirection (L2391)
- def ValidCaseManagementDiscoveryDirection (L2395)
- structure CaseManagementConferenceNotice (L2400)
- def ValidCaseManagementConferenceNotice (L2407)
- structure CaseManagementConferenceMinute (L2415)
- def ValidCaseManagementConferenceMinute (L2423)
- structure CaseManagementDetailedIssuesStatement (L2432)
- def ValidCaseManagementDetailedIssuesStatement (L2437)
- structure CaseManagementPreTrialMeetingAgenda (L2442)
- def ValidCaseManagementPreTrialMeetingAgenda (L2454)
- structure CaseManagementConferenceJudgeEngagement (L2467)
- def ValidCaseManagementConferenceJudgeEngagement (L2474)
- structure CaseManagementConferenceDecision (L2482)
- def ValidCaseManagementConferenceDecision (L2497)
- structure CaseManagementRecordForTrial (L2507)
- def ValidCaseManagementRecordForTrial (L2515)
- structure CaseManagementFailureCosts (L2523)
- def ValidCaseManagementFailureCosts (L2527)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L2531)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L2537)
- def ValidHighCourtAppealLeave (L2543)
- structure HighCourtAppealNotice (L2548)
- def ValidHighCourtAppealNotice (L2555)
- structure HighCourtAppealSetDown (L2561)
- def ValidHighCourtAppealSetDown (L2570)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L2588)
- structure Rule49AppealSecurity (L2593)
- def ValidRule49AppealSecurity (L2601)
- theorem rule49_security_is_not_automatic (L2607)
- theorem rule49_security_requires_good_cause (L2614)
- theorem rule49_registrar_fixes_ordered_security_amount (L2621)
- structure Rule49RecordSecurityInteraction (L2631)
- def ValidRule49RecordSecurityInteraction (L2637)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2644)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2663)
- def ValidMagistratesCriminalAppealNotice (L2668)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2675)
- def ValidSupremeCourtCriminalAppealRecord (L2682)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2692)
- def ValidInterpleaderNotice (L2702)
- inductive Rule58SubjectMatter (L1744)
- structure Rule58StakeSecurity (L1750)
- def Rule58StakeSecurityCompliant (L1762)
- structure Rule58ClaimantResponse (L1776)
- def Rule58ClaimantResponseCompliant (L1786)
- structure Rule58CourtDirections (L1795)
- def Rule58CourtDirectionsCompliant (L1804)
- structure Rule58ActionStay (L1810)
- def Rule58ActionStayCompliant (L1815)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1820)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1827)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2714)
- def ValidLawChallengeJoinder (L2718)
- structure RulesBoardChallenge (L2722)
- def ValidRulesBoardChallenge (L2727)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2734)
- def ValidExecutionWritIssue (L2739)
- def CostsMayBeIncludedInExecutionProcess (L2742)
- structure MovableAttachment (L2746)
- def ValidMovableAttachment (L2756)
- structure MovableExecutionSale (L2763)
- def ValidMovableExecutionSale (L2772)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2783)
- def ValidCriminalFullCourtAppeal (L2794)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2808)
- def rule67FeeCents (L2815)
- theorem rule67_certificate_fee_is_two_rand (L2819)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2822)

### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions

**Declarations:** 4  
**Rule/source references:** [Rule 54, baseline transcription line 5324](../Uniform-Rules-of-Court.md#L5324)

- structure IndictmentProcess (L17)
- def ValidIndictmentProcess (L25)
- structure CriminalSubpoenaService (L31)
- def ValidCriminalSubpoenaService (L41)

### lean/CriminalAndTariffModels.lean — Rule 55 — Circuit Court criminal process

**Declarations:** 19  
**Rule/source references:** [Rule 55, source line 5387](../Uniform-Rules-of-Court.md#L5387)

- structure CircuitCriminalProcess (L53)
- def ValidCircuitCriminalProcess (L63)
- structure CriminalContemptFineExecution (L72)
- def ValidCriminalContemptFineExecution (L79)
- structure CriminalChangeOfTrialPlaceApplication (L86)
- def ValidCriminalChangeOfTrialPlaceApplication (L90)
- def CourtMayOrderChangeOfTrialPlace (L94)
- structure CircuitCourtClosingWarrantReturn (L98)
- def ValidCircuitCourtClosingWarrantReturn (L103)
- structure CircuitExecutionAfterRecordDeposit (L109)
- def ValidCircuitExecutionAfterRecordDeposit (L114)
- structure CircuitContemptFineReturn (L120)
- def ValidCircuitContemptFineReturn (L125)
- structure CircuitTownFineReturn (L130)
- def ValidCircuitTownFineReturn (L140)
- structure CircuitMultiMagisterialDistrictClerk (L147)
- def ValidCircuitMultiMagisterialDistrictClerk (L151)
- structure PoliceOfficerCriminalService (L156)
- def ValidPoliceOfficerCriminalService (L161)

### lean/CriminalAndTariffModels.lean — Rule 56 — general criminal proceedings

**Declarations:** 5  
**Rule/source references:** [Rule 56, source line 5437](../Uniform-Rules-of-Court.md#L5437)

- inductive Rule39CriminallyExtendedSubrule (L168)
- def criminallyExtendedRule39Subrules (L176)
- theorem rule56_extends_exactly_five_rule39_subrules (L179)
- structure CriminalRule39Extension (L183)
- def ValidCriminalRule39Extension (L187)

### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship

**Declarations:** 18  
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)

- structure CuratorAdLitemApplication (L193)
- def ValidCuratorAdLitemApplication (L216)
- structure CuratorAdLitemReport (L237)
- def ValidCuratorAdLitemReport (L251)
- structure CuratorshipReleaseNotice (L263)
- def ValidCuratorshipReleaseNotice (L269)
- structure CuratorAdLitemAppointmentDecision (L275)
- def ValidCuratorAdLitemAppointmentDecision (L284)
- structure CuratorshipMasterReferral (L291)
- def ValidCuratorshipMasterReferral (L302)
- structure CuratorshipHearingSetDown (L313)
- def ValidCuratorshipHearingSetDown (L322)
- structure CuratorshipFinalOrder (L330)
- def ValidCuratorshipFinalOrder (L340)
- structure CuratorBonisDisabilityApplication (L347)
- def ValidCuratorBonisDisabilityApplication (L352)
- structure CuratorshipReleaseHearingDecision (L358)
- def ValidCuratorshipReleaseHearingDecision (L369)

### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act

**Declarations:** 9  
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)

- inductive CuratorOrderApplication (L381)
- structure OrganisedCrimeCuratorApplication (L388)
- def ValidOrganisedCrimeCuratorApplication (L400)
- structure OrganisedCrimeCuratorInterlocutoryApplication (L411)
- def ValidOrganisedCrimeCuratorInterlocutoryApplication (L415)
- structure OrganisedCrimeCuratorPowersConfirmation (L419)
- def ValidOrganisedCrimeCuratorPowersConfirmation (L425)
- structure OrganisedCrimeCuratorCourtDecision (L431)
- def ValidOrganisedCrimeCuratorCourtDecision (L442)

### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation

**Declarations:** 12  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- inductive SheriffTariffItem (L450)
- def sheriffTariffCents (L460)
- structure SheriffAccount (L468)
- def ValidSheriffAccount (L481)
- structure SheriffSeparateDocumentFee (L492)
- def ValidSheriffSeparateDocumentFee (L498)
- structure SheriffAttemptedServiceFee (L504)
- def ValidSheriffAttemptedServiceFee (L508)
- def sheriffTravelAllowanceCents (L513)
- def sheriffTravelAllowanceCentsForMetres (L516)
- structure UrgentSheriffInstruction (L519)
- def ValidUrgentSheriffInstruction (L526)

### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- structure IntermediaryCourtFee (L533)
- def ValidIntermediaryCourtFee (L539)
- structure IntermediaryTravelClaim (L544)
- def ValidIntermediaryTravelClaim (L557)
- structure IntermediarySubsistenceClaim (L567)
- def ValidIntermediarySubsistenceClaim (L581)

### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession

**Declarations:** 41  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- def rule68PercentOfCents (L596)
- def rule68ImmovableSaleCommissionCents (L599)
- def rule68MovableSaleCommissionCents (L610)
- def rule68MovablePaymentOnPresentationCommissionCents (L617)
- def rule68MovableWithdrawalAfterAttachmentCommissionCents (L622)
- def rule68MovablePaymentAfterAttachmentCommissionCents (L627)
- def rule68MoneyExecutionCommissionCents (L632)
- theorem rule68_immovable_sale_commission_has_R3000_minimum (L635)
- theorem rule68_immovable_sale_commission_has_R40000_cap (L638)
- theorem rule68_movable_sale_commission_has_R14444_cap (L641)
- theorem rule68_movable_payment_commission_has_R106_minimum (L644)
- theorem rule68_movable_payment_commission_has_R1032_cap (L647)
- structure SheriffTravelOrigin (L650)
- def ValidSheriffTravelOrigin (L657)
- structure SheriffSharedJourneyAllocation (L665)
- def ValidSheriffSharedJourneyAllocation (L670)
- structure SheriffPostageCharge (L676)
- def ValidSheriffPostageCharge (L681)
- structure SheriffPossessionCharge (L685)
- def ValidSheriffPossessionCharge (L696)
- structure SheriffInventoryCharge (L703)
- def ValidSheriffInventoryCharge (L710)
- inductive Rule68ChargeUnit (L719)
- structure Rule68FixedTariffEntry (L735)
- def rule68FixedTariffCatalogue (L742)
- theorem rule68_fixed_tariff_catalogue_has_fifty_one_entries (L796)
- structure Rule68TariffBlankEntry (L804)
- def rule68TariffBlankEntries (L810)
- theorem rule68_tariff_blank_entries_are_source_confirmed (L815)
- theorem rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs (L819)
- theorem rule68_tariff_item_10_is_blank_in_both_substituted_tariffs (L824)
- def rule68TariffSourceGaps (L829)
- theorem rule68_tariff_source_gaps_are_empty (L831)
- structure Rule68CriminalCourtAttendance (L835)
- def ValidRule68CriminalCourtAttendance (L839)
- structure Rule68InsuranceCharge (L843)
- def ValidRule68InsuranceCharge (L848)
- structure Rule68ThirdPartyMovableClaim (L852)
- def ValidRule68ThirdPartyMovableClaim (L858)
- structure Rule68BankCharge (L864)
- def ValidRule68BankCharge (L869)

### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff

**Declarations:** 6  
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)

- inductive PractitionerFeeScale (L876)
- def practitionerFeePerQuarterHourCents (L882)
- structure MultiplePractitionerFees (L887)
- def ValidMultiplePractitionerFees (L892)
- structure PractitionerReservationFee (L897)
- def ValidPractitionerReservationFee (L904)

### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs

**Declarations:** 18  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)

- def rule70CountableDays (L919)
- structure TaxationNoticeAndObjection (L922)
- def ValidTaxationNoticeAndObjection (L935)
- structure TaxingMasterDecision (L946)
- def ValidTaxingMasterDecision (L963)
- def Rule70EffectivePageWordCount (L976)
- def Rule70PageMeetsMinimumWordCount (L979)
- theorem first_schedule_forms_are_exempt_from_rule70_page_minimum (L984)
- structure Rule70MultipleAttorneyTaxation (L990)
- def ValidRule70MultipleAttorneyTaxation (L995)
- structure Rule70ContemptCostHearing (L1001)
- def ValidRule70ContemptCostHearing (L1006)
- theorem rule69_scale_A_is_R375_per_quarter (L1011)
- theorem rule69_scale_B_is_R750_per_quarter (L1014)
- theorem rule69_scale_C_is_R1125_per_quarter (L1017)
- theorem rule70_excluded_taxation_period_dates_are_not_counted (L1020)
- theorem sheriff_travel_distance_rounds_up_to_next_kilometre (L1024)
- theorem sheriff_travel_exact_kilometres_are_not_rounded_twice (L1028)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation

**Declarations:** 45  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)

- inductive Rule70TariffSection (L1040)
- inductive Rule70TariffUnit (L1044)
- structure Rule70TariffEntry (L1058)
- def rule70TariffCatalogue (L1068)
- structure Rule70TaxationJurisdiction (L1100)
- def ValidRule70TaxationJurisdiction (L1109)
- structure Rule70TaxationDocumentRequest (L1117)
- def ValidRule70TaxationDocumentRequest (L1121)
- structure Rule70WitnessPreparationFee (L1126)
- def ValidRule70WitnessPreparationFee (L1131)
- structure Rule70BillDraftingCertificate (L1135)
- def ValidRule70BillDraftingCertificate (L1141)
- structure Rule70BillDraftingTaxingDecision (L1148)
- def ValidRule70BillDraftingTaxingDecision (L1158)
- structure Rule70WastedCosts (L1168)
- def ValidRule70WastedCosts (L1175)
- structure Rule70TaxationMisbehaviour (L1182)
- def ValidRule70TaxationMisbehaviour (L1189)
- inductive Rule70HistoricalTariffRegime (L1208)
- def rule70HistoricalIncreasePercent (L1217)
- def rule70SectionIExcludedFromHistoricalIncrease (L1229)
- def rule70Uses1993Tariff (L1238)
- theorem rule70_1993_tariff_replaces_legacy_percentage_regimes (L1241)
- theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent (L1244)
- theorem rule70_1985_to_1989_increase_rate_is_unverified (L1247)
- theorem rule70_1985_to_1989_section_i_exclusion_is_unverified (L1250)
- theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift (L1253)
- theorem rule70_no_legacy_increase_before_september_1984 (L1256)
- theorem rule70_legacy_increase_after_1989_is_seventy_percent (L1259)
- theorem rule70_legacy_increase_after_1991_is_one_hundred_percent (L1262)
- def rule70BillDrawingPercentage (L1266)
- def rule70TaxationFirstTierPercentage (L1268)
- def rule70TaxationSecondTierPercentage (L1269)
- def rule70TaxationBalancePercentage (L1270)
- def rule70TaxationFirstThresholdCents (L1271)
- def rule70TaxationSecondThresholdCents (L1272)
- def rule70Rule67ACostOrderIncreasePercentage (L1274)
- theorem rule70_bill_drawing_percentage_is_eleven (L1276)
- theorem rule70_taxation_tiers_are_eleven_six_three (L1279)
- theorem rule70_taxation_tiers_each_cover_ten_thousand_rand (L1284)
- theorem rule70_tariff_catalogue_has_twenty_eight_entries (L1288)
- theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions (L1291)
- def rule70SectionAComplexitySensitiveItems (L1295)
- structure Rule70DiscretionaryFeeAssessment (L1298)
- def ValidRule70DiscretionaryFeeAssessment (L1306)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025

**Declarations:** 5  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)

- def updateRule70TariffEntry2025 (L1323)
- def rule70TariffCatalogueEffective2025 (L1354)
- theorem rule70_effective_2025_tariff_preserves_catalogue_size (L1357)
- theorem rule70_section_d_item4_is_a_deleted_historical_entry (L1367)
- theorem rule70_section_d_item4_is_not_source_omission (L1372)

### lean/ScheduleFormCatalogue.lean — Module-level

**Declarations:** 20  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive ScheduleEntryStatus (L15)
- structure ScheduleEntryRecord (L20)
- def firstScheduleRecords (L27)
- def secondScheduleRecords (L65)
- def formsSubstitutedByGNR3397 (L79)
- theorem gn_r3397_substitutes_twenty_three_schedule_forms (L105)
- theorem gn_r3397_substitutes_fifteen_first_schedule_forms (L108)
- theorem gn_r3397_substitutes_eight_second_schedule_forms (L111)
- theorem gn_r3397_schedule_form_list_has_no_duplicates (L114)
- theorem gn_r3397_does_not_insert_2026_form_16b (L117)
- structure ScheduleRepealRecord (L122)
- def expressScheduleRepeals (L129)
- theorem schedule_repeal_provenance_has_eight_entries (L140)
- theorem schedule_repeal_provenance_matches_catalogue_status (L143)
- theorem first_schedule_record_ids_match_catalogue (L149)
- theorem second_schedule_record_ids_match_catalogue (L153)
- theorem first_schedule_contains_thirty_five_entries (L157)
- theorem second_schedule_contains_ten_entries (L161)
- theorem first_schedule_contains_seven_expressly_repealed_forms (L165)
- theorem second_schedule_contains_one_expressly_repealed_form (L170)

### lean/ScheduleFormCatalogue.lean — 2026 First Schedule addition — Form 16B

**Declarations:** 21  
**Rule/source references:** [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- def form16BRecord (L182)
- def firstScheduleRecordsEffective2026 (L188)
- theorem first_schedule_effective_2026_contains_thirty_six_entries (L191)
- theorem current_first_schedule_records_match_effective_form_ids (L196)
- def activeFirstScheduleForms2026 (L201)
- def activeSecondScheduleForms2026 (L205)
- def activeCurrentScheduleForms2026 (L209)
- def formIdOccursIn (L212)
- def activeFormsOutsideGNR3397 (L215)
- theorem current_first_schedule_has_twenty_nine_active_forms (L220)
- theorem current_second_schedule_has_nine_active_forms (L223)
- theorem current_schedule_has_thirty_eight_active_forms (L226)
- theorem fourteen_active_forms_outside_gnr3397 (L229)
- theorem thirteen_first_schedule_forms_outside_gnr3397 (L232)
- theorem one_second_schedule_form_outside_gnr3397 (L236)
- def expectedActiveFormsOutsideGNR3397 (L240)
- theorem active_forms_outside_gnr3397_match_exact_identifiers (L257)
- inductive Form16BField (L261)
- def form16BFields (L303)
- theorem form16B_field_catalogue_has_thirty_nine_entries (L318)
- theorem form16B_field_catalogue_has_no_duplicate_fields (L321)

### lean/ScheduleFormCatalogue.lean — Department-hosted form currency audit

**Declarations:** 10  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive DepartmentPortalFormCurrency (L332)
- structure DepartmentPortalFormRecord (L341)
- def departmentPortalFormAudit (L349)
- theorem department_portal_form_audit_has_nineteen_records (L429)
- theorem department_portal_form_audit_has_no_duplicate_form_ids (L432)
- theorem department_portal_audit_has_fourteen_gazette_superseded_pdfs (L435)
- theorem department_portal_audit_marks_form_six_repealed (L439)
- theorem department_portal_audit_has_three_earlier_gazette_superseded_pdfs (L444)
- theorem department_portal_audit_has_no_unresolved_official_copies (L448)
- theorem department_portal_audit_identifies_current_form_twenty_one_version (L452)

### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage

**Declarations:** 5  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- def additionalScheduleTranscriptions (L468)
- theorem additional_schedule_transcriptions_have_fourteen_entries (L484)
- theorem additional_schedule_transcriptions_have_no_duplicate_ids (L487)
- theorem additional_schedule_transcriptions_have_thirteen_first_schedule_forms (L490)
- theorem additional_schedule_transcriptions_have_one_second_schedule_form (L494)

### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue

**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive Form25ApplicationType (L507)
- inductive Form25Field (L513)
- def form25Fields (L536)
- theorem form25_field_catalogue_has_twenty_entries (L546)
- theorem form25_field_catalogue_has_no_duplicate_fields (L549)
- def form25ApplicationTypes (L552)
- theorem form25_has_three_alternative_application_types (L555)
- theorem form25_application_types_have_no_duplicates (L558)

### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set

**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- def form16BIdentifier (L570)
- def transcribedActiveScheduleForms (L573)
- def activeScheduleCatalogueForms (L577)
- theorem transcribed_active_schedule_forms_have_thirty_eight_entries (L586)
- theorem transcribed_active_schedule_forms_have_no_duplicate_ids (L589)
- theorem transcribed_active_schedule_forms_match_active_catalogue (L592)
- theorem active_first_schedule_catalogue_has_twenty_eight_entries (L595)
- theorem active_second_schedule_catalogue_has_nine_entries (L599)

### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice

**Declarations:** 6  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive Form27MediationPosition (L611)
- structure Form27MediationNotice (L616)
- def ValidForm27MediationNotice (L624)
- theorem form27_mediation_notice_records_an_election (L631)
- theorem form27_mediation_notice_requires_reasons (L636)
- theorem form27_mediation_notice_requires_identified_party_and_case (L642)

### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas

**Declarations:** 20  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)

- inductive Form1EdictalCitationField (L656)
- def form1EdictalCitationFields (L676)
- theorem form1_edictal_citation_has_seventeen_field_slots (L682)
- theorem form1_edictal_citation_field_slots_are_unique (L685)
- inductive Form2AExecutionApplicationField (L688)
- def form2AExecutionApplicationFields (L715)
- theorem form2a_execution_application_has_twenty_four_field_slots (L726)
- theorem form2a_execution_application_field_slots_are_unique (L729)
- def form2ARespondentAffidavitDeadlineDays (L734)
- structure Form2ARespondentServiceDetails (L739)
- def ValidForm2ARespondentServiceDetails (L748)
- theorem form2a_service_address_must_be_within_25_kilometres (L757)
- theorem form2a_email_is_required_when_available (L763)
- theorem form2a_postal_or_facsimile_address_is_required_when_available (L770)
- def form2ARespondentServiceDetailsWithoutOptionalChannels (L777)
- theorem form2a_optional_contact_channels_need_not_be_invented (L787)
- inductive Form3ProvisionalSentenceField (L793)
- def form3ProvisionalSentenceFields (L823)
- theorem form3_provisional_sentence_has_twenty_seven_field_slots (L833)
- theorem form3_provisional_sentence_field_slots_are_unique (L836)

### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories

**Declarations:** 49  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive GNR3397RemainingFormField (L848)
- def form7Fields (L936)
- def form8Fields (L942)
- def form11Fields (L947)
- def form12Fields (L953)
- def form13Fields (L959)
- def form14Fields (L964)
- def form15Fields (L970)
- def form16Fields (L975)
- def form18Fields (L983)
- def form19Fields (L990)
- def form20Fields (L997)
- def form21Fields (L1004)
- def formAFields (L1017)
- def formBFields (L1024)
- def formCFields (L1031)
- def formEFields (L1038)
- def formFFields (L1043)
- def formHFields (L1050)
- def formIFields (L1056)
- def formJFields (L1062)
- theorem gnr3397_form7_fields_are_complete_and_unique (L1069)
- theorem gnr3397_form8_fields_are_complete_and_unique (L1071)
- theorem gnr3397_form11_fields_are_complete_and_unique (L1073)
- theorem gnr3397_form12_fields_are_complete_and_unique (L1075)
- theorem gnr3397_form13_fields_are_complete_and_unique (L1077)
- theorem gnr3397_form14_fields_are_complete_and_unique (L1079)
- theorem gnr3397_form15_fields_are_complete_and_unique (L1081)
- theorem gnr3397_form16_fields_are_complete_and_unique (L1083)
- theorem gnr3397_form18_fields_are_complete_and_unique (L1085)
- theorem gnr3397_form19_fields_are_complete_and_unique (L1087)
- theorem gnr3397_form20_fields_are_complete_and_unique (L1089)
- theorem gnr3397_form21_fields_are_complete_and_unique (L1091)
- theorem gnr3397_formA_fields_are_complete_and_unique (L1093)
- theorem gnr3397_formB_fields_are_complete_and_unique (L1095)
- theorem gnr3397_formC_fields_are_complete_and_unique (L1097)
- theorem gnr3397_formE_fields_are_complete_and_unique (L1099)
- theorem gnr3397_formF_fields_are_complete_and_unique (L1101)
- theorem gnr3397_formH_fields_are_complete_and_unique (L1103)
- theorem gnr3397_formI_fields_are_complete_and_unique (L1105)
- theorem gnr3397_formJ_fields_are_complete_and_unique (L1107)
- def form8NoticePeriodDays (L1112)
- theorem form8_notice_period_is_ten_days (L1113)
- def form12ProductionPeriodDays (L1115)
- theorem form12_rule35_5_production_period_is_fifteen_days (L1116)
- def form13NoticeToProducePeriodDays (L1119)
- theorem form13_notice_to_produce_period_is_five_days (L1120)
- def form21PurchaserDepositPercent (L1123)
- theorem form21_deposit_is_ten_percent (L1124)

### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set

**Declarations:** 41  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)

- inductive AdditionalScheduleFormField (L1135)
- def form2Fields (L1202)
- def form2AFields (L1207)
- def form2BFields (L1214)
- def form2CNoticeFields (L1220)
- def form2CAffidavitFields (L1226)
- def form9Fields (L1237)
- def form10Fields (L1244)
- def form16AFields (L1252)
- def form17Fields (L1259)
- def form20AFields (L1264)
- def form21AFields (L1270)
- def form26Fields (L1276)
- def formDFields (L1283)
- theorem additional_form2_fields_are_complete_and_unique (L1290)
- theorem additional_form2a_fields_are_complete_and_unique (L1292)
- theorem additional_form2b_fields_are_complete_and_unique (L1294)
- theorem additional_form2c_notice_fields_are_complete_and_unique (L1296)
- theorem additional_form2c_affidavit_fields_are_complete_and_unique (L1298)
- theorem additional_form9_fields_are_complete_and_unique (L1300)
- theorem additional_form10_fields_are_complete_and_unique (L1302)
- theorem additional_form16a_fields_are_complete_and_unique (L1304)
- theorem additional_form17_fields_are_complete_and_unique (L1306)
- theorem additional_form20a_fields_are_complete_and_unique (L1308)
- theorem additional_form21a_fields_are_complete_and_unique (L1310)
- theorem additional_form26_fields_are_complete_and_unique (L1312)
- theorem additional_formD_fields_are_complete_and_unique (L1314)
- def form2AResponseAffidavitDeadlineDays (L1317)
- theorem form2a_respondent_answer_affidavit_deadline_is_fifteen_days (L1318)
- def form16AProductionDeadlineDays (L1321)
- theorem form16a_document_production_deadline_is_ten_days (L1322)
- def form16APrivilegeNoticeDeadlineDays (L1325)
- theorem form16a_privilege_notice_deadline_is_five_days (L1326)
- def form17ReplyDeadlineDays (L1329)
- theorem form17_rule43_reply_deadline_is_ten_days (L1330)
- def form20AAmendedConditionsMinimumDays (L1333)
- theorem form20a_amended_sale_conditions_require_twenty_five_days (L1334)
- def form26InspectionPeriodDays (L1337)
- theorem form26_bill_inspection_period_is_ten_days (L1338)
- def form26OppositionPeriodAfterInspectionDays (L1341)
- theorem form26_opposition_period_after_inspection_is_ten_days (L1342)

### lean/LocalDivisionDirectiveModels.lean — PD 14 — urgency classification (PDF pp. 10–11)

**Declarations:** 7  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure NorthWestUrgencyFacts (L21)
- def NorthWestExParteUrgency (L26)
- def NorthWestExtremelyUrgent (L30)
- def NorthWestUrgent (L36)
- def NorthWestSemiUrgent (L41)
- theorem north_west_extremely_urgent_is_under_48_hours (L44)
- theorem north_west_semi_urgent_excludes_exactly_five_days (L48)

### lean/LocalDivisionDirectiveModels.lean — PD 15 — trial-date allocation (PDF pp. 11–12)

**Declarations:** 4  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure NorthWestTrialDateRequest (L56)
- def ValidNorthWestTrialDateRequest (L67)
- theorem north_west_trial_date_allocation_requires_written_request_and_seven_day_rule (L75)
- theorem north_west_report_requires_prior_enquiry (L82)

### lean/LocalDivisionDirectiveModels.lean — PD 16A — mandatory mediation (PDF p. 13)

**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure NorthWestMediationRecord (L91)
- def ValidNorthWestMediationRecord (L101)
- theorem north_west_new_proceeding_requires_form27_notice (L110)
- theorem north_west_new_proceeding_requires_response_before_plea_or_opposition (L117)
- theorem north_west_mediation_requires_signed_joint_minute_within_five_days (L124)
- theorem north_west_no_mediation_no_joint_minute_trigger (L134)

### lean/LocalDivisionDirectiveModels.lean — PD 18 — judicial case management (PDF pp. 13–16)

**Declarations:** 7  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure NorthWestCaseManagementReferral (L142)
- def NorthWestAutomaticCaseManagementReferral (L151)
- structure NorthWestCaseManagementReadiness (L157)
- def ValidNorthWestCaseManagementReadiness (L174)
- theorem north_west_trial_date_requires_readiness_certificate (L192)
- theorem north_west_readiness_certificate_requires_rule37_and_discovery (L199)
- theorem north_west_interlocutory_application_does_not_automatically_suspend_timetable (L207)

### lean/LocalDivisionDirectiveModels.lean — PD 23 — exclusive e-justice filing from 13 April 2026

**Declarations:** 5  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure NorthWestFilingRecord (L217)
- def ValidNorthWestFilingRecord (L223)
- theorem north_west_post_commencement_filing_requires_ejustice (L227)
- theorem north_west_post_commencement_service_requires_ejustice (L234)
- theorem north_west_non_ejustice_filing_after_commencement_is_noncompliant (L241)

### lean/LocalDivisionDirectiveModels.lean — Eastern Cape Directive 1 of 2025 — Court Online

**Declarations:** 7  
**Rule/source references:** [Eastern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2026/Eastern%20Cape%20Division%20Directive%201%20of%202025%20%E2%80%93%20Court%20Online.pdf)

- inductive EasternCapeCourtOnlinePhase (L257)
- structure EasternCapeCourtOnlineMatter (L262)
- def ValidEasternCapeCourtOnlineMatter (L269)
- theorem eastern_cape_phase_two_new_cases_require_court_online (L275)
- structure EasternCapeRollRemoval (L283)
- def ValidEasternCapeRollRemoval (L288)
- theorem eastern_cape_court_online_removal_requires_five_clear_days (L292)

### lean/LocalDivisionDirectiveModels.lean — Mpumalanga amended Practice Directives and Court Online Directive

**Declarations:** 10  
**Rule/source references:** [Mpumalanga amended Practice Directives 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/AMENDED_PRACTICE_DIRECTIVES_2025.pdf); [Mpumalanga Court Online Directive 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/Court%20online%20directive%2018-07-2025.pdf)

- structure MpumalangaCourtOnlineIssuance (L307)
- def ValidMpumalangaCourtOnlineIssuance (L312)
- theorem mpumalanga_new_case_issuance_uses_court_online (L318)
- theorem mpumalanga_nonurgent_daily_issue_cap_is_fifteen (L324)
- structure MpumalangaStaleService (L331)
- def ValidMpumalangaStaleService (L337)
- theorem mpumalanga_stale_unopposed_application_requires_notice (L341)
- structure MpumalangaRollRemoval (L350)
- def ValidMpumalangaRollRemoval (L354)
- theorem mpumalanga_roll_removal_requires_five_clear_days (L357)

### lean/LocalDivisionDirectiveModels.lean — KwaZulu-Natal Directive 1 of 2026 — Court Online and CaseLines

**Declarations:** 9  
**Rule/source references:** [KZN Directive 1 of 2026](https://www.judiciary.org.za/images/Directives/Directives_2026/KZN%20Court%20Online%20Directives%20%28Final%20June%202026%29.pdf)

- structure KwaZuluNatalUrgentOnlineApplication (L369)
- def ValidKwaZuluNatalUrgentOnlineApplication (L374)
- theorem kzn_urgent_application_requires_urgency_mark_and_certificate (L380)
- structure KwaZuluNatalTrialCertification (L387)
- def ValidKwaZuluNatalTrialCertification (L394)
- theorem kzn_trial_date_requires_judicial_readiness_certification (L402)
- structure KwaZuluNatalLegacyCaseLinesFile (L409)
- def ValidKwaZuluNatalLegacyCaseLinesFile (L416)
- theorem kzn_legacy_case_lines_file_is_created_by_registrar (L423)

### lean/LocalDivisionDirectiveModels.lean — Northern Cape Directive 1 of 2025 — Court Online

**Declarations:** 5  
**Rule/source references:** [Northern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%201%20OF%202025%20%28COURT%20ONLINE%29.pdf)

- structure NorthernCapeCourtOnlineMatter (L438)
- def ValidNorthernCapeCourtOnlineMatter (L446)
- theorem northern_cape_new_cases_must_be_initiated_online (L453)
- theorem northern_cape_first_phase_is_motion_limited (L460)
- theorem northern_cape_legacy_matters_under_three_years_require_upload (L467)

### lean/LocalDivisionDirectiveModels.lean — Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022

**Declarations:** 8  
**Rule/source references:** [Free State Practice Directive 1/2021](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Free_State_Division/Judge_President_Practice_Directive_1-2021.pdf); [Limpopo Practice Directive 6/2022](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Limpopo_Division/Limpopo_Division_of_the_High_Court_Judge_Presidents_Practice_Directive_No.6_of_2022.pdf)

- inductive NcaDefaultJudgmentLocalRoute (L487)
- def freeStateNcaDefaultJudgmentRoute (L493)
- def limpopoNcaDefaultJudgmentRoute (L496)
- theorem free_state_nca_rule31_5_defaults_are_set_down_on_motion_roll (L500)
- theorem limpopo_nca_rule31_5_default_uses_registrar_without_rule46_property (L503)
- theorem limpopo_nca_residential_property_is_reserved_to_rule46_process (L509)
- def freeStateDirective1_2021EffectiveDate (L512)
- def limpopoDirective6_2022EffectiveDate (L513)

### lean/LocalDivisionDirectiveModels.lean — Gauteng Revised Consolidated Practice Directive 1/2024 and 2025 subsidiary directives

**Declarations:** 38  
**Rule/source references:** [Gauteng Revised Consolidated Practice Directive 1/2024](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Gauteng_Division/2024/Revised_Consolidated_Practice_Directive_1_of_2024_-_Court_Operations_in_the_Gauteng_Division.pdf); [Mandatory Mediation Directive 22 April 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%20ON%20MEDIATION%20IN%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Mediation Protocol](https://www.judiciary.org.za/images/Directives/Directives_2025/MEDIATION%20PROTOCOL%20FOR%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Johannesburg opposed-motion changes](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP182012.20250422lt%20(Changes%20to%20Enrolments'%20Procedure%20and%20Related%20Aspects%20of%20the%20Opposed%20Motion%20Court%20in%20Johannesburg)%20(As%20Amended).pdf); [Johannesburg indexing/pagination directive](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP362012.20251126lt%20(Indexing%20and%20Pagination%20of%20Bundles%20in%20all%20Opposed%20Cases)%2020251203lt%20(as%20amended).pdf)

- inductive GautengNewCasePlatform (L525)
- def gautengNewCasePlatform (L531)
- def gautengHearingDateApplicationsPerFirmPerRollPerDay (L533)
- def gautengHearingDateApplicationsPerDivisionPerDay (L534)
- def gautengWarrantsAndSubpoenasPerFirmPerWeek (L535)
- def gautengUrgentApplicationsExcludedFromDailyDateCap (L536)
- def gautengHearingDateComplianceStatementRequired (L538)
- def gautengRegistrarDateAllocationWithoutComplianceStatement (L539)
- def gautengNewCasesMayBeIssuedOnCaseLines (L540)
- def gautengFilingUploadConstitutesService (L541)
- def gautengAfterHoursFilingTreatedAsFollowingCourtDay (L542)
- structure GautengCivilTrialDateRequest (L544)
- def ValidGautengCivilTrialDateRequest (L550)
- theorem gauteng_civil_trial_date_requires_mediation_report (L557)
- theorem gauteng_non_trial_date_is_not_subject_to_mandatory_trial_mediation (L565)
- def gautengMediationDirectiveEffectiveDate (L571)
- def gautengTrialRollResetDate (L572)
- def gautengFreshTrialEnrolmentWindowMonths (L573)
- def gautengRaf2025TrialReportLeadCourtDays (L574)
- def gautengNonRaf2026TrialReportLeadCourtDays (L575)
- def gautengTrialDateAfterResetRequiresFreshEnrolment (L577)
- theorem gauteng_trial_dates_from_1_january_2027_require_fresh_enrolment (L581)
- def gautengMediatorReportDeadlineDays (L587)
- def gautengAgreementToMediateLeadDays (L588)
- def gautengMediationFeesLeadDays (L589)
- def gautengPartyFeedbackDeadlineCourtDays (L590)
- theorem gauteng_mediator_report_due_within_five_days (L592)
- theorem gauteng_agreement_to_mediate_signed_seven_days_before (L594)
- theorem gauteng_mediation_fees_paid_ten_days_before (L596)
- theorem gauteng_party_feedback_due_within_ten_court_days (L598)
- def gautengRule41AProceduralTimeLimitsSuspendedDuringMediation (L601)
- inductive GautengRule31DefaultJudgmentRoute (L603)
- def gautengRule31Route (L608)
- theorem gauteng_rule31_5_default_routes_to_registrar (L611)
- theorem gauteng_rule31_2_default_routes_to_unopposed_motion (L614)
- structure GautengRule315DefaultJudgmentChecklist (L617)
- def ValidGautengRule315DefaultJudgmentChecklist (L624)
- theorem gauteng_rule315_requires_complete_checklist_and_registrar_invitation (L632)


### lean/RuleSpecificModels.lean — Rule 6(5)(f) — five-court-day set-down and notice deadlines

**Declarations:** 22  
**Rule/source references:** [Rule 6(5)(f)(i)–(iii), current consolidated text](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf#page=31); [Rule 1 default court-day computation](../Uniform-Rules-of-Court.md#L310); [GN R.3397/2023, GG 48571, Rule 6(5)(f)(iii) amendment](https://www.gov.za/sites/default/files/gcis_document/202305/48571gon3397.pdf)

- def rule6FiveCourtDayDeadlineSpecification (L12007)
- def rule6NoAnswerSetDownApplicationExpiry (L12011)
- def rule6AfterReplySetDownApplicationExpiry (L12016)
- def rule6NoReplySetDownApplicationExpiry (L12021)
- def rule6QuestionOfLawSetDownApplicationExpiry (L12026)
- def rule6AllocatedDateNoticeExpiry (L12031)
- def rule6FiveDayDeadlineSatisfied (L12036)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L12043)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L12048)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L12053)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L12058)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L12063)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L12068)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L12073)
- theorem rule6_after_reply_accepts_fifth_court_day (L12078)
- theorem rule6_after_reply_rejects_sixth_court_day (L12083)
- theorem rule6_no_reply_accepts_fifth_court_day (L12088)
- theorem rule6_no_reply_rejects_sixth_court_day (L12093)
- theorem rule6_question_of_law_accepts_fifth_court_day (L12098)
- theorem rule6_question_of_law_rejects_sixth_court_day (L12103)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L12108)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L12113)


### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment

**Declarations:** 3  
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)

- structure HistoricalRule68TariffAmendment (L1385)
- def gnR8101986Rule68Item3a (L1394)
- theorem gn_r810_1986_rule68_item3a_rate_substitution (L1402)


## Historical Rule 70(10) percentage amendment — GN R.2164/1987

- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.


### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment

**Declarations:** 3  
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)

- structure HistoricalRule70PercentageAmendment (L1417)
- def gnR21641987Rule70Subrule10 (L1425)
- theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i (L1432)


### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess

**Declarations:** 31  
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)

- structure Rule2CourtSittings (L12136)
- def ValidRule2CourtSittings (L12163)
- theorem rule2_terms_notice_requires_publication_and_posting (L12188)
- theorem rule2_non_court_start_moves_to_next_court_day (L12196)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L12204)
- theorem rule2_recess_preserves_minimum_judicial_availability (L12212)
- theorem rule2_other_time_direction_requires_threshold (L12224)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L12232)
- def Rule2MayDirectAtOtherTime (L12246)
- def Rule2MayDirectAtOtherTimeDuringRecess (L12251)
- def Rule2MayDirectAtOtherPlace (L12255)
- theorem rule2_other_time_threshold_confers_discretionary_power (L12261)
- theorem rule2_directed_business_requires_sitting_and_discharge (L12266)
- theorem rule2_recess_is_within_alternative_time_discretion (L12275)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L12282)
- def rule2AllConditionsWitness (L12292)
- theorem rule2_all_conditions_positive_witness_is_valid (L12316)
- def rule2AdjustedTermBoundaryWitness (L12322)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L12329)
- def rule2StartWithoutForwardAdjustmentWitness (L12333)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L12337)
- def rule2EndWithoutBackwardAdjustmentWitness (L12342)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L12346)
- def rule2RecessWithoutJudgeAvailabilityWitness (L12351)
- theorem rule2_rejects_recess_without_available_judge (L12355)
- def rule2OtherTimeWithoutThresholdWitness (L12360)
- theorem rule2_rejects_other_time_direction_without_threshold (L12364)
- def rule2OtherPlaceWithoutSection6_7Witness (L12369)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L12373)
- def rule2NonRecessIntervalWitness (L12378)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L12382)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5752)
- inductive Rule3Transaction (L5759)
- structure Rule3RegistryAccess (L5766)
- def Rule3OrdinaryOfficeHours (L5773)
- def Rule3RestrictedFilingHours (L5777)
- def Rule3IsRestrictedTransaction (L5781)
- def Rule3OrdinarilyOpen (L5784)
- def Rule3MayAcceptAtAnyTime (L5791)
- def Rule3MustAcceptByJudicialDirection (L5794)
- def Rule3PermittedAccess (L5797)
- theorem rule3_saturday_is_not_ordinary_office_day (L5800)
- theorem rule3_sunday_is_not_ordinary_office_day (L5805)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5810)
- theorem rule3_process_filing_closes_at_15h (L5815)
- theorem rule3_judicial_direction_requires_acceptance (L5826)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5831)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5838)
- def Rule5InstitutingServicePermitted (L5843)
- structure Rule5LeaveApplication (L5847)
- def Rule5ValidLeaveApplication (L5856)
- structure Rule5LeaveOrder (L5863)
- def Rule5ValidPublicationOrder (L5871)
- structure Rule5NonInstitutingDocumentRequest (L5877)
- def Rule5ValidNonInstitutingLeaveRoute (L5885)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5892)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5901)
- theorem rule5_publication_requires_form1_approval_and_signature (L5908)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5916)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5928)
- def Rule10ACompliantChallenge (L5936)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5944)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5950)

**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.

### lean/ProceduralFramework.lean — Rule 2 — terms, sessions, recess and special sittings

**Declarations:** 12  
**Rule/source references:** [Rule 2, Uniform Rules of Court, source transcription lines 358–391](../Uniform-Rules-of-Court.md#L358-L391); the 2021–2036 term-window data is separately represented in the procedural framework.

- structure Rule2TermNotice (L451)
- def Rule2TermNoticeCompliant (L456)
- structure Rule2TermBoundaryAdjustment (L461)
- def Rule2TermBoundaryCompliant (L469)
- structure Rule2RecessCoverage (L477)
- def Rule2RecessCoverageCompliant (L485)
- structure Rule2SpecialSitting (L493)
- def Rule2SpecialSittingPermitted (L502)
- theorem rule2_term_notice_requires_gazette_and_registrar_board_copy (L540)
- theorem rule2_non_court_commencement_rolls_forward (L547)
- theorem rule2_non_court_end_rolls_back (L554)
- theorem rule2_recess_requires_judge_availability (L561)

**Proof boundary:** models Gazette/public-board notice, court-day adjustment of term boundaries, recess suspension and judge availability, and Judge President special-time/place directions. The annual term dates are data-backed separately; complete historic Gazette schedule reconciliation remains open.

### lean/ProceduralFramework.lean — Rule 3 — registrar office hours

**Declarations:** 4  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 392–399](../Uniform-Rules-of-Court.md#L392-L399).

- inductive Rule3RegistrarTask (L511)
- structure Rule3RegistrarOfficeHours (L517)
- def Rule3RegistrarOfficeHoursCompliant (L528)
- theorem rule3_judge_direction_requires_registrar_acceptance (L568)

**Proof boundary:** distinguishes ordinary business and notice-of-intention-to-defend hours from the shorter process/other-document filing window, excludes weekends/public holidays from ordinary hours, and preserves exceptional-circumstance and mandatory judge-direction acceptance. Actual registrar practice and division-specific notices remain outside this Rule text model.

### lean/RuleSpecificModels.lean — Rule 4 — service

**Declarations:** 47  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).

- inductive Rule4ServiceMethod (L6035)
- structure Rule4ServiceFacts (L6053)
- def Rule4ValidServiceMethod (L6074)
- theorem rule4_residence_service_requires_adult_in_charge (L6107)
- theorem rule4_employment_service_requires_adult_in_authority (L6114)
- theorem rule4_domicilium_left_only_when_no_person_present (L6121)
- theorem rule4_company_affixing_requires_no_willing_employee (L6128)
- theorem rule4_written_agent_requires_written_authority (L6135)
- theorem rule4_joint_representatives_each_must_be_served (L6142)
- inductive Rule4ServiceDocumentKind (L6377)
- inductive Rule4Day (L6384)
- structure Rule4ServiceTiming (L6389)
- def Rule4SundayServicePermitted (L6395)
- def Rule4TimingCompliant (L6400)
- theorem rule4_sunday_civil_process_requires_direction (L6404)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6415)
- structure Rule4ExplanationAndReturn (L6421)
- def Rule4ExplanationDutySatisfied (L6425)
- theorem rule4_service_requires_explanation_and_record (L6429)
- structure Rule4AlternativeDirections (L6435)
- def Rule4AlternativeDirectionValid (L6442)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L6449)
- inductive Rule4ServiceProof (L6455)
- structure Rule4ProofFacts (L6461)
- def Rule4ProofOfServiceValid (L6469)
- theorem rule4_sheriff_service_proved_by_return (L6477)
- theorem rule4_non_sheriff_service_requires_affidavit (L6484)
- structure Rule4InitiatingApplicationAttorneyService (L6152)
- def Rule4AttorneyOfRecordServicePermitted (L6157)
- inductive Rule4ListedForeignServiceCountry (L6163)
- structure Rule4ForeignServiceAuthority (L6178)
- def Rule4ForeignServiceAuthorityCompliant (L6194)
- structure Rule4ForeignServiceTransmission (L6210)
- def Rule4ForeignServiceTransmissionCompliant (L6219)
- structure Rule4ForeignServiceProof (L6229)
- def Rule4ForeignServiceProofCompliant (L6241)
- structure Rule4IncomingForeignServiceRequest (L6253)
- def Rule4IncomingForeignServiceRequestCompliant (L6268)
- structure Rule4ServiceProofFilingAndStateService (L6285)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6299)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6313)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6321)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6328)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6335)
- structure Rule4DomesticServiceReturnDetails (L6345)
- def Rule4DomesticServiceReturnDetailsCompliant (L6349)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6362)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 19  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6650)
- inductive Rule17SummonsForm (L6655)
- def Rule17RequiredSummonsForm (L6660)
- structure Rule17SummonsParticulars (L6665)
- def Rule17SummonsFormCompliant (L6671)
- theorem rule17_liquidated_demand_uses_form9 (L6677)
- theorem rule17_other_claim_uses_form10_with_particulars (L6685)
- structure Rule17SummonsAddressFacts (L6699)
- def Rule17SummonsAddressCompliant (L6714)
- structure Rule17ElectronicServiceElection (L6771)
- def Rule17ElectronicExchangePermitted (L6782)
- theorem rule17_alternative_service_election_requires_specified_method (L6796)
- structure Rule17SummonsPartyDetails (L6726)
- def ValidRule17SummonsPartyDetails (L6743)
- theorem rule17_defendant_representative_capacity_must_be_stated (L6759)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L6765)
- def Rule17CourtConsentNormativeForce (L6791)
- theorem rule17_court_consent_power_is_discretionary (L6793)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L6802)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6818)
- def Rule18SignatureCompliant (L6862)
- def Rule18GeneralPleadingCompliant (L6868)
- def Rule18ContractParticularsCompliant (L6879)
- def Rule18DivorceParticularsCompliant (L6884)
- def Rule18DamagesParticularsCompliant (L6890)
- def Rule18ImpliedTermCircumstancesRequired (L6903)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6905)
- def Rule18NonComplianceIsIrregularStep (L6909)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6915)
- theorem rule18_written_contract_requires_copy (L6921)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6928)
- theorem rule18_death_claim_requires_birth_dates (L6940)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6946)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 14  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L6958)
- def Rule11CourtMayDirectFurtherProcedure (L6971)
- def Rule11CourtMayGiveSingleJudgment (L6974)
- def Rule11FurtherProcedureDirectionValid (L6977)
- def Rule11SingleJudgmentValid (L6981)
- def Rule11FurtherProcedureNormativeForce (L6985)
- def Rule11SingleJudgmentNormativeForce (L6986)
- theorem rule11_further_procedure_power_is_discretionary (L6988)
- theorem rule11_single_judgment_power_is_discretionary (L6991)
- theorem rule11_further_procedure_direction_requires_consolidation (L6994)
- theorem rule11_single_judgment_requires_consolidation (L7000)
- def Rule11ValidConsolidation (L7006)
- theorem rule11_consolidation_requires_notice_and_party_application (L7014)
- theorem rule11_consolidated_actions_proceed_as_one (L7019)

**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L7160)
- structure Rule14EntityProceedingFacts (L7166)
- def Rule14EntityMaySueOrBeSued (L7194)
- def Rule14PartnerParticularsCompliant (L7197)
- def Rule14PartnerNamingCompliant (L7204)
- def Rule14DeemedPartyCompliant (L7209)
- def Rule14StatusDisputeRoute (L7212)
- def Rule14AssociationParticularsCompliant (L7215)
- def Rule14PartnerExecutionSequence (L7221)
- def Rule14DissolutionContinuation (L7226)
- theorem rule14_partner_particulars_due_within_ten_days (L7230)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L7238)
- theorem rule14_dissolution_does_not_terminate_proceedings (L7246)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L7258)
- def Rule20DeclarationRequired (L7271)
- def Rule20DeclarationCompliant (L7276)
- theorem rule20_declaration_due_within_fifteen_days (L7284)
- structure Rule21FurtherParticulars (L7290)
- def Rule21RequestPermitted (L7303)
- def Rule21ReplyCompliant (L7307)
- def Rule21CourtApplicationAvailable (L7312)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L7316)
- theorem rule21_reply_due_within_ten_days (L7322)
- structure Rule22PleaFacts (L7328)
- def Rule22PleaDue (L7345)
- def Rule22PleaContentCompliant (L7351)
- def Rule22ReconventionPostponement (L7359)
- def Rule22UnansweredAllegationsDeemedAdmitted (L7363)
- theorem rule22_plea_requires_material_facts_and_responses (L7366)
- structure Rule23ExceptionOrStrikeOut (L7373)
- def Rule23ExceptionGround (L7390)
- def Rule23VaguenessNoticeCompliant (L7393)
- def Rule23ExceptionTimingCompliant (L7398)
- def Rule23ExceptionCompliant (L7404)
- def Rule23StrikeOutCompliant (L7409)
- theorem rule23_vague_exception_requires_prior_opportunity (L7417)
- theorem rule23_strike_out_requires_prejudice (L7424)
- structure Rule24ReconventionClaim (L7429)
- def Rule24DeliveryPermitted (L7441)
- def Rule24ReconventionCompliant (L7445)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L7452)
- theorem rule24_joining_other_persons_requires_leave (L7457)
- structure Rule25ReplicationSequence (L7463)
- def Rule25InitialResponseCompliant (L7477)
- def Rule25FurtherPleadingCompliant (L7483)
- def Rule25BareJoinderNeedsNoReplication (L7490)
- def Rule25IssueJoinedAndPleadingsClosed (L7493)
- theorem rule25_bare_joinder_does_not_require_replication (L7496)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L7502)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L7636)
- def Rule26AutomaticBar (L7647)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L7658)
- theorem rule26_other_pleading_requires_notice_before_bar (L7666)
- structure Rule27ExtensionApplication (L7675)
- def Rule27TimeReliefPermitted (L7688)
- def Rule27LateExtensionPermitted (L7691)
- def Rule27CondonationPermitted (L7694)
- def Rule27RuleNisiRevivalPermitted (L7697)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L7701)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L7706)
- structure Rule28AmendmentProcedure (L7711)
- def Rule28NoticeCompliant (L7729)
- def Rule28ObjectionCompliant (L7733)
- def Rule28UnopposedAmendmentPermitted (L7739)
- def Rule28CourtAuthorisedAmendmentCompliant (L7743)
- def Rule28ConsequentialAdjustmentCompliant (L7748)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L7752)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L7758)
- structure Rule29PleadingsClosureFacts (L7764)
- def Rule29PleadingsClosed (L7778)
- def Rule29TrialNoticeCompliant (L7785)
- def Rule29WrittenAgreementClosureCompliant (L7792)
- theorem rule29_written_closure_agreement_must_be_filed (L7797)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7803)
- structure Rule30IrregularProceedingRemedy (L7811)
- def Rule30ApplicationAdmissible (L7826)
- def Rule30CourtRemedy (L7835)
- def Rule30FurtherStepProhibited (L7839)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7844)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L7923)
- def Rule31ConfessionPermitted (L7932)
- def Rule31ConfessionJudgmentApplication (L7938)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7943)
- structure Rule31DefaultJudgmentFacts (L7950)
- def Rule31NonLiquidatedDefaultRoute (L7963)
- def Rule31DefaultHearingNoticeCompliant (L7969)
- def Rule31RescissionWithinTwentyDays (L7973)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7977)
- theorem rule31_default_rescission_window_is_twenty_days (L7983)
- structure Rule31RegistrarDefaultJudgment (L7988)
- def Rule31RegistrarRouteCompliant (L8001)
- def Rule31RegistrarReconsiderationCompliant (L8009)
- structure Rule31PaidJudgmentRescission (L8015)
- def Rule31PaidRescissionCompliant (L8025)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L8032)
- inductive Rule32EligibleClaim (L8040)
- structure Rule32SummaryJudgmentApplication (L8047)
- def Rule32ApplicationCompliant (L8059)
- structure Rule32DefenceToSummaryJudgment (L8070)
- def Rule32DefenceEstablished (L8079)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L8088)
- theorem rule32_bona_fide_defence_requires_full_particulars (L8094)
- structure Rule33SpecialCase (L8106)
- def Rule33SpecialCaseCompliant (L8120)
- structure Rule33SeparateQuestion (L8129)
- def Rule33SeparateQuestionPermitted (L8138)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L8142)
- structure Rule34OfferOrTender (L8150)
- def Rule34OfferValid (L8172)
- def Rule34AcceptanceTimelyOrAuthorised (L8182)
- def Rule34DefaultEnforcementAvailable (L8187)
- def Rule34WithoutPrejudiceConfidentiality (L8192)
- def Rule34CostsReconsiderationWindow (L8196)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L8200)
- theorem rule34_default_enforcement_requires_five_day_notice (L8210)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L8221)
- def Rule34AApplicationPermitted (L8242)
- def Rule34AApplicationEvidenceCompliant (L8248)
- def Rule34AInterimPaymentOrderPermitted (L8252)
- def Rule34AConfidentialityAndWithdrawal (L8260)
- def Rule34AFinalAdjustmentPermitted (L8264)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L8267)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L8272)
- theorem rule34a_withdrawal_requires_court_consent (L8279)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L8479)
- def Rule38WitnessSubpoenaCompliant (L8502)
- def Rule38DocumentProductionCompliant (L8507)
- def Rule38ThingProductionCompliant (L8519)
- structure Rule38AffidavitEvidence (L8532)
- def Rule38AffidavitEvidencePermitted (L8539)
- structure Rule38CommissionEvidence (L8543)
- def Rule38CommissionOrderPermitted (L8557)
- def Rule38CommissionRecordCompliant (L8561)
- structure Rule38AudiovisualEvidence (L8569)
- def Rule38AudiovisualOrderCompliant (L8579)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L8585)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L8592)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L8602)
- def Rule40ApplicationEligible (L8625)
- def Rule40ContinuationApplicationCompliant (L8629)
- def Rule40FinancialQualificationCompliant (L8634)
- def Rule40PractitionerAppointmentCompliant (L8639)
- def Rule40FreeProcessAndControl (L8644)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L8650)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L8655)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L8666)
- def Rule41WithdrawalPermitted (L8676)
- def Rule41WithdrawalCostsEffect (L8680)
- structure Rule41AbandonmentFacts (L8683)
- def Rule41AbandonmentCompliant (L8690)
- structure Rule41SettlementPerformance (L8695)
- def Rule41SettlementNotificationDuty (L8703)
- def Rule41SettlementJudgmentApplication (L8707)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L8712)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L8722)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 26  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L8732)
- def Rule42GroundForRelief (L8742)
- def Rule42ApplicationAndNoticeCompliant (L8750)
- theorem rule42_ambiguous_order_variation_limited_to_error (L8756)
- theorem rule42_party_application_requires_notice_to_affected_interests (L8762)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L8768)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L8773)
- structure Rule43MatrimonialInterimRelief (L8782)
- def Rule43ReliefWithinScope (L8806)
- def Rule43ApplicationCompliant (L8812)
- def Rule43RespondentReplyCompliant (L8819)
- def Rule43DefaultBar (L8823)
- def Rule43HearingCompliant (L8826)
- def Rule43CourtDiscretionAvailable (L8832)
- def Rule43VariationPermitted (L8838)
- theorem rule43_respondent_reply_due_within_ten_days (L8842)
- theorem rule43_material_change_allows_variation (L8847)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L8854)
- structure Rule44DivorceServiceAndContinuation (L8861)
- def Rule44ServiceCompliant (L8869)
- def Rule44ContinuationEligible (L8876)
- def Rule44PostponedUndefendedProceedingMayContinue (L8882)
- theorem rule44_continuation_requires_undefended_postponed_claim (L8886)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L8891)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L8900)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L8906)

**Proof boundary:** models Rule 42's three grounds, conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, mandatory registrar/notice duties and separately represented discretionary evidence, disposition and variation powers; and Rule 44 personal service, the conjunctive undefended/postponed eligibility gate, permission (rather than mandatory occurrence) for continuation before another court, a negative eligibility witness, and the express non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 evidence/costs, Rule 44 service exceptions/full divorce procedure and all Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property

**Declarations:** 20  
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).

- structure Rule46ImmovableExecution (L8917)
- def Rule46WritMayIssue (L8989)
- def Rule46WritContentCompliant (L8994)
- def Rule46PreferentSaleGate (L9010)
- def Rule46SaleNoticeAndTimingCompliant (L9023)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L9038)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L9045)
- def Rule46ConditionsOfSaleCompliant (L9051)
- def Rule46ConditionsModificationRouteCompliant (L9064)
- def Rule46DistributionCompliant (L9072)
- theorem rule46_writ_requires_movable_return_or_special_executability (L9082)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L9089)
- structure Rule46SheriffSaleAdministration (L9102)
- def Rule46SheriffSaleAdministrationCompliant (L9120)
- structure Rule46PurchaserDefaultAndEviction (L9137)
- def Rule46PurchaserDefaultCompliant (L9152)
- structure Rule46DistributionReview (L9167)
- def Rule46DistributionReviewCompliant (L9183)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L9198)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L9205)

**Proof boundary:** models the insufficient-movables/special-executability/registrar-judgment gateway; property and title identifiers; Form 20/20A attachment and service; conditional registrar postal service; detailed preferent-creditor/reserve-price gate; 45-day sale/special leave; forthwith and 10-day sheriff notices; sale notice content/copies/publication; CPA auction compliance; Form 21 and staged conditions; modification route; purchaser default, loss report and eviction; transfer/trust and distribution plan. GN R.3397 primary page-image verification, Rule 46A integration, inspection/good-cause edge cases, full preference arithmetic and independent review remain open.

### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property

**Declarations:** 10  
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).

- def Rule46AttachmentCompliant (L8999)
- structure Rule46AResidentialExecution (L9217)
- def Rule46AApplicationCompliant (L9256)
- def Rule46APrimaryResidenceOrderPermitted (L9264)
- def Rule46ARespondentAndHearingCompliant (L9273)
- def Rule46AEvidenceCompliant (L9281)
- def Rule46AReservePriceAndAuctionReview (L9290)
- def Rule46ACourtPowers (L9297)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L9300)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L9310)

**Proof boundary:** models primary-residence judicial oversight, alternative means, Form 2A application/service, respondent affidavit and hearing timetable, valuation/encumbrance evidence, reserve-price factors and post-auction sheriff report. Full affected-party evidence, judicial discretion and post-auction remedies remain open.

### lean/RuleSpecificModels.lean — Rule 47 — security for costs

**Declarations:** 11  
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).

- structure Rule47SecurityForCosts (L9323)
- def Rule47DemandCompliant (L9347)
- def Rule47CourtApplicationAvailable (L9355)
- def Rule47CourtDefaultRemedyAvailable (L9363)
- def Rule47SecurityFormCompliant (L9367)
- def Rule47RegistrarAmountDecisionFinal (L9372)
- def Rule47RegistrarIncreaseAvailable (L9379)
- theorem rule47_security_demand_requires_grounds_and_amount (L9385)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L9391)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L9400)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L9407)

**Proof boundary:** models entitlement/desire and prompt demand notice; grounds and amount; registrar's final amount determination where only amount is contested; optional on-notice court application and potential security/stay order after contested liability or 10-day non-furnishing; discretionary default remedies after a reasonable time; registrar-directed security form/amount/manner unless court or parties direct otherwise; and registrar increase on beneficiary application, notice and insufficiency. Rule 47A legal-aid exemption is kept in its separate model. Entitlement categories, reasonable-time case-law, costs consequences and historical amendment proof remain open.

### lean/RuleSpecificModels.lean — Rule 48 — review of taxation

**Declarations:** 13
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).

- structure Rule48TaxationReview (L9416)
- def Rule48ReviewNoticeCompliant (L9457)
- def Rule48TaxingMasterCaseCompliant (L9469)
- def Rule48SubmissionsSequenceCompliant (L9477)
- theorem rule48_optional_submission_route_does_not_force_a_report (L9491)
- def Rule48FurtherInformationCompliant (L9499)
- def Rule48JudicialPowersAvailable (L9508)
- def Rule48CostsDiscretionAvailable (L9514)
- theorem rule48_review_notice_due_within_fifteen_days (L9518)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L9523)
- theorem rule48_stated_case_records_any_finding_of_fact (L9529)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L9535)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L9545)

**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment

**Declarations:** 47  
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).

- structure Rule45ExecutionWrit (L9560)
- def Rule45WritIssueCompliant (L9588)
- def Rule45CostsDistributionCompliant (L9595)
- def Rule45MovableAttachmentCompliant (L9599)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L9614)
- def Rule45ThirdPartyClaimRetentionRequired (L9621)
- def Rule45SheriffReturnCompliant (L9625)
- structure Rule45MovableSale (L9628)
- def Rule45MovableSaleCompliant (L9644)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L9655)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L9661)
- structure Rule45IncorporealAttachment (L9683)
- def Rule45IncorporealAttachmentComplete (L9697)
- structure Rule45ThirdPartyInterestAttachment (L9706)
- def Rule45ThirdPartyInterestAttachmentComplete (L9713)
- def Rule45ThirdPartyInterestInspectionPower (L9721)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L9726)
- structure Rule45GarnisheeAttachment (L9733)
- def Rule45GarnisheeAttachmentPermitted (L9762)
- def Rule45GarnisheeReceiptEffect (L9767)
- def Rule45GarnisheeDefaultNoticeRequired (L9771)
- def Rule45GarnisheeShowCauseAvailable (L9774)
- def Rule45GarnisheeUncontestedExecutionPower (L9779)
- def Rule45GarnisheePartDisputeRemedy (L9784)
- def Rule45GarnisheeNoAdmissionRemedy (L9788)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L9792)
- def Rule45GarnisheeAlternativeDispositionPower (L9797)
- def Rule45GarnisheeSafeguards (L9802)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L9806)
- theorem rule45_garnishee_default_requires_sheriff_notification (L9812)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L9819)
- structure Rule45SecurityUndertaking (L9829)
- def Rule45SecurityUndertakingCompliant (L9838)
- structure Rule45CustodyAndStorage (L9845)
- def Rule45CustodyAndStorageCompliant (L9853)
- structure Rule45MovableDistribution (L9861)
- def Rule45MovableDistributionCompliant (L9879)
- def Rule45IncorporealInspectionPower (L9897)
- structure Rule45LienAttachment (L9901)
- def Rule45LienAttachmentComplete (L9908)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L9913)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L9920)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L9926)
- def Rule45ThirdPartyRightsCompliant (L9933)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L9939)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L9945)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L9952)

**Proof boundary:** models writ/costs alternatives and distribution exclusion; sheriff location, satisfaction demand, property-pointing/search sequence, immediate inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 security/custody; ordinary/perishable sale split and separate 15-day notice; incorporeal, pledged/leased/conditional-sale interest and lien attachment; garnishee attachment, receipt, default, show-cause, contested/uncontested powers, court-cost discretion and alternative debt disposal; distribution, prior hypothec, separate 10-day notice, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, the immediate-perishable/15-day-notice tension, case-law boundaries and independent practitioner review remain open.

### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders

**Declarations:** 3  
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).

- structure Rule45ASuspension (L9957)
- def Rule45ASuspensionPermitted (L9964)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L9968)

**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L9979)
- def Rule1AEJusticeApplies (L9983)
- theorem rule1a_ejustice_applies_only_where_operational (L9986)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L9993)
- def Rule30AQualifyingDefault (L10005)
- def Rule30ANoticeAndApplicationPermitted (L10010)
- def Rule30ACourtRemedies (L10016)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L10020)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 14  
**Rule/source references:** [Rules 59–61, Uniform Rules of Court, source transcription lines 5735–5845](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5735-L5845).

- structure Rule59SwornTranslatorAdmission (L10029)
- def Rule59AdmissionCompliant (L10041)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L10051)
- structure Rule60DocumentTranslation (L10058)
- def Rule60SwornTranslationRequired (L10069)
- def Rule60TranslationCompliant (L10072)
- def Rule60AlternativeTranslationPermitted (L10076)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L10083)
- structure Rule61InterpreterUse (L10090)
- def Rule61InterpreterRequired (L10102)
- def Rule61CompetenceInquiryPermitted (L10107)
- def Rule61InterpretationCostsCompliant (L10112)
- theorem rule61_interpreter_must_be_competent_and_sworn (L10119)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L10126)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L10136)
- def Rule49Pre2026LeaveApplicationCompliant (L10164)
- def Rule49Pre2026AppealNoticeCompliant (L10170)
- def Rule49Pre2026CrossAppealCompliant (L10174)
- def Rule49Pre2026NoticeParticularsCompliant (L10177)
- def Rule49Pre2026SetDownAndLapseCompliant (L10180)
- def Rule49Pre2026RecordAndHearingCompliant (L10185)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L10194)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L10203)
- structure Rule49ACriminalFullCourtAppealPre2026 (L10210)
- def Rule49APre2026CriminalAppealCompliant (L10225)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L10236)
- structure Rule50MagistratesCivilAppealPre2026 (L10243)
- def Rule50Pre2026AppealProsecutionCompliant (L10262)
- def Rule50Pre2026SetDownCompliant (L10269)
- def Rule50Pre2026RecordCompliant (L10276)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L10280)
- structure Rule51MagistratesCriminalAppealPre2026 (L10290)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L10306)
- def Rule51Pre2026RecordResponsibilityCompliant (L10311)
- def Rule51Pre2026Section309CNoticeCompliant (L10315)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L10320)
- structure Rule52SupremeCourtAppealRecordPre2026 (L10329)
- def Rule52Pre2026RecordTransmissionCompliant (L10341)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L10351)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 24  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L10362)
- def Rule55SummonsProcessCompliant (L10379)
- def Rule55ArrestProcessCompliant (L10384)
- def Rule55UnpaidFineExecutionCompliant (L10387)
- structure Rule56CriminalServiceAndEvidence (L10390)
- def Rule56PoliceServicePermitted (L10396)
- def Rule56Rule39EvidenceProvisionsApply (L10399)
- structure Rule57CuratorshipApplication (L10402)
- def Rule57InitialApplicationCompliant (L10430)
- def Rule57SupportingEvidenceCompliant (L10437)
- def Rule57CuratorAndMasterReportsCompliant (L10441)
- def Rule57ReleaseApplicationCompliant (L10448)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L10452)
- theorem rule57_release_requires_notice_to_curator_and_master (L10457)
- structure Rule57APOCAApplication (L10462)
- def Rule57APOCAApplicationCompliant (L10478)
- def Rule57AInterlocutoryApplicationCompliant (L10487)
- structure Rule58Interpleader (L10490)
- def Rule58SubjectMatterSecured (L10514)
- def Rule58NoticeAndAffidavitCompliant (L10518)
- def Rule58ClaimantDefaultRemedy (L10526)
- def Rule58CourtPowersAndStay (L10530)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L10536)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L10541)

**Proof boundary:** Partial models for circuit criminal process, police service and Rule 39 evidence cross-application; Rule 57 curatorship and Master/court reports; Rule 57A POCA curator applications; and interpleader subject matter, notices, claimant default, court powers and stay. Detailed safeguards and all discretionary pathways remain open.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 20  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L10550)
- def Rule63RecognisedAuthenticationRoute (L10566)
- def Rule63AuthenticationSufficient (L10574)
- def Rule63MagistratesPowerOfAttorneyExemption (L10580)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L10585)
- structure Rule64RecordsRetention (L10590)
- def Rule64CivilFileDestructionPermitted (L10600)
- def Rule64ACriminalRecordTransferDue (L10605)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L10609)
- structure Rule65ForeignCommissioner (L10615)
- def Rule65CommissionerEnrolmentCompliant (L10621)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L10626)
- structure Rule66WritDuration (L10631)
- def Rule66WritRemainsExecutable (L10637)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L10641)
- structure Rule67ACostsAwardAndTaxation (L10647)
- def Rule67ACostsTariffCompliant (L10664)
- def Rule67AScaleDeterminationCompliant (L10669)
- def Rule67ACostsFactorsConsidered (L10672)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L10678)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L10691)
- def Rule71RepealApplies (L10697)
- theorem rule71_appended_schedule_exception_preserves_rule (L10703)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L10768)
- def Rule1BSystemScopeCompliant (L10776)
- theorem rule1b_scope_includes_appeals_and_reviews (L10781)
- structure Rule1BRegisteredUser (L10786)
- def Rule1BRegisteredUserCompliant (L10796)
- structure Rule1BPDFUpload (L10805)
- def Rule1BPDFDocumentCompliant (L10820)
- def Rule1BRegistrarOrCourtMaySendDocuments (L10831)
- def Rule1BNonPDFExhibitCompliant (L10835)
- structure Rule1BHyperlinks (L10839)
- def Rule1BHyperlinkCompliant (L10846)
- structure Rule1BHardCopyUpload (L10852)
- def Rule1BHardCopyCompliant (L10863)
- structure Rule1BSizeAndImageHandling (L10873)
- def Rule1BSegmentationCompliant (L10880)
- def Rule1BImageQualityCompliant (L10885)
- structure Rule1BExhibitRecord (L10888)
- def Rule1BExhibitRecordCompliant (L10896)
- structure Rule1BExistingProceedingTransition (L10902)
- def Rule1BExistingProceedingCompliant (L10909)
- structure Rule1BFilingTimeAndOutage (L10918)
- def Rule1BTimeAndFilingCompliant (L10929)
- def Rule1BOutageFallbackCompliant (L10934)
- structure Rule1BRejectionAndService (L10940)
- def Rule1BRejectionCompliant (L10955)
- def Rule1BServiceMethodCompliant (L10961)
- structure Rule1BServiceDeskAndAdjudication (L10969)
- def Rule1BServiceDeskCompliant (L10981)
- def Rule1BAdjudicationRoute (L10990)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L10994)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L11001)
- theorem rule1b_rejected_document_resubmission_is_one_day (L11008)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L10716)
- def Rule68InFormaPauperisServiceCompliant (L10732)
- def Rule68LeastCostMethodCompliant (L10737)
- def Rule68SheriffFeeDisputeCompliant (L10743)
- def Rule68SheriffAccountTaxationTimely (L10747)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L10750)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L10757)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 29  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L12390)
- def Rule49CurrentLeaveApplicationCompliant (L12428)
- def Rule49CurrentSetDownCompliant (L12434)
- def Rule49CurrentLapseCompliant (L12443)
- def Rule49CurrentRecordDeliveryCompliant (L12448)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L12457)
- def Rule49CurrentHeadsAndNoticeCompliant (L12463)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L12470)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L12477)
- theorem rule49_current_no_setdown_means_appeal_lapses (L12485)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L12492)
- def Rule49ACurrentAddressNoticeCompliant (L12513)
- def Rule49ACurrentRecordAndFeeCompliant (L12526)
- def Rule49ACurrentWrittenArgumentCompliant (L12532)
- def Rule49ACurrentRecordResponsibility (L12537)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L12543)

**Rule50 current:**

- structure Rule50MagistratesAppealCurrent2026 (L12554)
- def Rule50CurrentSetDownCompliant (L12579)
- def Rule50CurrentRecordCompliant (L12591)
- def Rule50CurrentHeadsCompliant (L12601)
- theorem rule50_current_application_deems_appeal_prosecuted (L12605)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L12613)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L12620)
- def Rule51CurrentNoticeServiceCompliant (L12636)
- def Rule51CurrentSection309CNoticeCompliant (L12647)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L12655)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L12664)
- def Rule52CurrentRecordTransmissionCompliant (L12678)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L12692)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 8  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L12702)
- def Rule53CurrentNoticeServiceCompliant (L12722)
- def Rule53CurrentRecordDispatchCompliant (L12726)
- def Rule53CurrentRegistrarAccessCompliant (L12731)
- def Rule53CurrentApplicantRecordPortionsCompliant (L12742)
- def Rule53CurrentTranscriptionCostsCompliant (L12750)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L12754)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L12759)

**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and transcription-cost allocation. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L12771)
- def Rule3AInitialApplicationCompliant (L12788)
- def Rule3ASupplementalDocumentsCompliant (L12797)
- def Rule3AOathCompliant (L12801)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L12805)
- theorem rule3a_admission_requires_oath_or_affirmation (L12812)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L12821)
- def Rule16AConstitutionalNoticeCompliant (L12845)
- def Rule16AConsentAdmissionCompliant (L12852)
- def Rule16AContestedAdmissionCompliant (L12859)
- def Rule16AOppositionCompliant (L12867)
- def Rule16ACourtControl (L12871)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L12876)
- theorem rule16a_contested_route_requires_service_on_all_parties (L12883)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L12893)
- def Rule47ASecurityExemptionApplies (L12898)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L12903)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L12915)
- def Rule68AAppearanceFeeCompliant (L12940)
- def Rule68ATransportAllowanceCompliant (L12945)
- def Rule68ASubsistenceAllowanceCompliant (L12956)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L12966)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L12972)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L12982)
- def Rule69MultiplePractitionerFeesCompliant (L13004)
- def Rule69ScaleFeeCompliant (L13009)
- def Rule69AppearanceFeeCompliant (L13014)
- def Rule69ReservationFeeCompliant (L13020)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L13029)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L13036)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 18  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L13048)
- def Rule16InitialRepresentationNoticeCompliant (L13078)
- def Rule16TerminationNoticeCompliant (L13082)
- def Rule16ServiceAddressEffect (L13091)
- def Rule16AttorneyWithdrawalNoticeCompliant (L13098)
- def Rule16FormerClientAddressAndCosts (L13106)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L13114)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L13121)
- theorem rule16_service_address_change_preserves_prior_valid_service (L13133)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L13143)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L13151)
- structure Rule16Rule40TerminationGateway (L14035)
- def Rule16Rule40TerminationGatewayValid (L14039)
- theorem rule16_party_termination_is_subject_to_rule40 (L14044)
- structure Rule16IntegratedTermination (L14050)
- def Rule16IntegratedTerminationCoherent (L14054)
- def ValidRule16IntegratedTermination (L14059)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L14065)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.


### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L13259)
- def Rule19OrdinaryNoticeCompliant (L13282)
- def Rule19StateNoticeCompliant (L13286)
- def Rule19ServiceAddressCompliant (L13290)
- def Rule19AlternativeServiceCompliant (L13296)
- def Rule19LateNoticeAndCosts (L13300)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L13305)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L13316)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L13320)
- theorem rule19_late_notice_after_default_application_carries_costs (L13327)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L13196)
- def Rule7AuthorityDisputeCompliant (L13217)
- def Rule7AuthorityAfterDisputeCompliant (L13222)
- def Rule7AppealPowerCompliant (L13227)
- def Rule7PowerExecutionCompliant (L13232)
- def Rule7StateAttorneyExemption (L13237)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L13243)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L13250)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L13339)
- def Rule38AReferralPermitted (L13362)
- def Rule38AWrittenConsentCompliant (L13365)
- def Rule38AReferralApplicationCompliant (L13373)
- def Rule38ARemunerationCompliant (L13379)
- theorem rule38a_referral_requires_written_party_consent (L13382)
- theorem rule38a_referee_powers_require_court_confirmation (L13387)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L13394)
- def rule39TrialProcedureDefault (L13466)
- def Rule39PlaintiffDefaultRemedy (L13540)
- def Rule39DefendantDefaultRestriction (L13555)
- def Rule39PlaintiffAbsentRemedyCurrent (L13562)
- def Rule39SplitOnusCompliant (L13573)
- def Rule39TrialRecordCompliant (L13583)
- def Rule39TranscriptAccessCompliant (L13597)
- def Rule39TransferAndCostsCompliant (L13602)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L13612)
- theorem rule39_trial_record_includes_evidence_and_objections (L13622)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L13631)
- def Rule40OpponentApplicationCompliant (L13647)
- def Rule40IndigentCostsDistributionCompliant (L13654)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L13663)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L13671)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L13682)
- def Rule41AMediationReferralPermitted (L13712)
- def Rule41AMediationConsiderationMayBeDirected (L13715)
- def Rule41AMediationCommencementCompliant (L13719)
- def Rule41AMediationSuspensionAndDurationCompliant (L13724)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L13731)
- def Rule41AMediationConfidentialityCompliant (L13738)
- def Rule41AMediationCompletionAndMinuteCompliant (L13743)
- def Rule41AMediationSettlementAndFeesCompliant (L13756)
- theorem rule41a_mediation_after_trial_start_requires_leave (L13762)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L13769)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L13776)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L13807)
- def Rule9RepealStatusRecorded (L13812)
- def Rule9PrimaryRepealSourceVerified (L13816)
- theorem rule9_is_not_modelled_as_current_operative_text (L13819)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.


### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case

**Declarations:** 6  
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.

- structure Rule8IntegratedCase (L11026)
- def Rule8IntegratedCaseCoherent (L11041)
- def ValidRule8IntegratedCase (L11085)
- theorem rule8_integrated_case_preserves_all_component_obligations (L11099)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L11115)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L11133)

**Proof boundary:** encloses the existing summons, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.


### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials

**Declarations:** 23  
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10PlaintiffJoinder (L11153)
- def Rule10PlaintiffJoinderPermitted (L11161)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L11169)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L11174)
- structure Rule10CauseOfActionJoinder (L11181)
- def Rule10CauseOfActionJoinderPermitted (L11184)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L11188)
- structure Rule10DefendantJoinder (L11193)
- def Rule10DefendantJoinderPermitted (L11198)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L11203)
- structure Rule10TrialDisposition (L11208)
- def Rule10ValidTrialDisposition (L11216)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L11222)
- structure Rule10CostsPowers (L11232)
- def Rule10CostsOrdersAuthorised (L11249)
- def Rule10CostsNormativeForce (L11269)
- theorem rule10_costs_orders_are_discretionary_powers (L11271)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L11274)
- structure Rule10SeparateTrialApplication (L11280)
- def Rule10SeparateTrialOrderValid (L11288)
- def Rule10SeparateTrialNormativeForce (L11295)
- theorem rule10_separate_trial_power_is_discretionary (L11297)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L11300)

**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.


### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding

**Declarations:** 6  
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13IntegratedProceeding (L11518)
- def Rule13IntegratedProceedingCoherent (L11526)
- def ValidRule13IntegratedProceeding (L11559)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L11572)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L11586)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L11596)

**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.


### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes

**Declarations:** 27  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14Interpretation (L11640)
- def Rule14InterpretationValid (L11649)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L11657)
- structure Rule14PartnerParticularsTimingAndNotice (L11665)
- def Rule14PartnerParticularsTimingValid (L11676)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L11688)
- structure Rule14PartnerStatusAndEstoppel (L11700)
- def Rule14PartnerStatusAndEstoppelValid (L11708)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L11713)
- def Rule14StatusDeterminationNormativeForce (L11717)
- theorem rule14_status_determination_power_is_discretionary (L11719)
- theorem rule14_form8_service_deems_person_a_party (L11722)
- structure Rule14ExecutionAfterEntityAssets (L11728)
- def Rule14ExecutionAfterEntityAssetsValid (L11735)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L11743)
- structure Rule14ReciprocalApplications (L11753)
- def Rule14ReciprocalApplicationsValid (L11763)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L11775)
- structure Rule14AssociationParticularsTiming (L11784)
- def Rule14AssociationParticularsTimingValid (L11792)
- theorem rule14_association_particulars_due_within_ten_days (L11800)
- structure Rule14Rule21CrossReference (L11806)
- def Rule14Rule21CrossReferenceValid (L11811)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L11816)
- structure Rule14DissolutionContinuationFacts (L11823)
- def Rule14DissolutionContinuationForAssociationMemberValid (L11830)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L11838)

**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.


### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding

**Declarations:** 5  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14IntegratedProceeding (L11876)
- def Rule14IntegratedProceedingCoherent (L11887)
- def ValidRule14IntegratedProceeding (L11921)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L11942)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L11964)

**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.


### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review

**Declarations:** 22  
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15SubstitutionNoticeService (L13828)
- def Rule15SubstitutionNoticeValid (L13842)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L13856)
- theorem rule15_post_hearing_notice_requires_leave (L13863)
- structure Rule15SubstitutionConsequences (L13869)
- def Rule15SubstitutionConsequencesValid (L13874)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L13880)
- structure Rule15RepresentativeSuccessionEffect (L13887)
- def Rule15RepresentativeSuccessionEffectValid (L13895)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L13903)
- structure Rule15ReviewApplicationAndOrders (L13912)
- def Rule15ReviewApplicationValid (L13922)
- def Rule15ReviewOrdersValid (L13928)
- theorem rule15_review_orders_require_an_application (L13939)
- theorem rule15_terms_require_a_review_order (L13947)
- def Rule15ReviewNormativeForce (L13955)
- theorem rule15_review_power_is_discretionary (L13957)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L13960)
- structure Rule15IntegratedPartyChange (L13968)
- def Rule15IntegratedPartyChangeCoherent (L13975)
- def ValidRule15IntegratedPartyChange (L13996)
- theorem rule15_integrated_party_change_preserves_component_obligations (L14006)

**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.




### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent

**Declarations:** 9  
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19ElectronicConsentApplication (L14082)
- def Rule19ElectronicConsentApplicationValid (L14093)
- def Rule19ElectronicConsentNormativeForce (L14105)
- theorem rule19_court_electronic_consent_is_discretionary (L14107)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L14110)
- structure Rule19IntegratedNotice (L14120)
- def Rule19IntegratedNoticeCoherent (L14124)
- def ValidRule19IntegratedNotice (L14133)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L14143)

**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.


### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences

**Rule 20 — declaration receipt condition. Declarations:** 1  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)

- theorem rule20_declaration_clock_requires_receipt_of_notice (L7511)

**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 5  
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)

- structure Rule21TrialCostReview (L7516)
- def Rule21TrialCostReviewCompliant (L7524)
- def Rule21WastedCostsOrderNormativeForce (L7530)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L7532)
- theorem rule21_wasted_costs_order_is_discretionary (L7541)

**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 6  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)

- structure Rule22ReconventionJudgmentDiscretion (L7544)
- def Rule22PostponementApplies (L7553)
- def Rule22NonExtinguishedJudgmentPermitted (L7557)
- def Rule22NonExtinguishedJudgmentNormativeForce (L7562)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L7564)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L7570)

**Rule 23 — no pleading over after exception or strike-out. Declarations:** 3  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)

- structure Rule23PleadingOverEffect (L7573)
- def Rule23NoPleadingOverRequired (L7580)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L7585)

**Rule 24 — additional title for joined persons. Declarations:** 3  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)

- structure Rule24AdditionalTitle (L7592)
- def Rule24AdditionalTitleCompliant (L7598)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L7604)

**Rule 25 — joinder of issue as denial. Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)

- structure Rule25JoinderOfIssueEffect (L7612)
- def Rule25JoinderOfIssueCompliant (L7618)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L7623)

**Proof boundary:** supplements the existing Rule 20–25 models with the receipt condition that starts the Rule 20 declaration period; mandatory post-trial disallowance of unnecessary further-particulars costs and the separate discretion to award wasted costs; Rule 22 postponement and discretionary judgment on any non-extinguished portion where no other defence is raised; Rule 23's no-pleading-over consequence; Rule 24's continuing additional title after leave to join other persons; and Rule 25's effect of a general joinder of issue as a denial of material allegations not specifically addressed. These models remain partial pending exhaustive exceptions, integration and adversarial tests.


### lean/RuleSpecificModels.lean — Rules 26–30 — supplementary consequences

**Rule 26 — seasonal pleading-time exclusion. Declarations:** 4  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)

- structure Rule26PleadingRecessClock (L7855)
- def Rule26PleadingClockCompliant (L7860)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L7864)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L7870)

**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 6  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)

- def Rule27ExtensionNormativeForce (L7877)
- def Rule27CondonationNormativeForce (L7878)
- def Rule27RuleNisiRevivalNormativeForce (L7879)
- theorem rule27_extension_power_is_discretionary (L7881)
- theorem rule27_condonation_power_is_discretionary (L7884)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L7887)

**Rule 28 — amendment costs and leave discretion. Declarations:** 5  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- structure Rule28AmendmentCostConsequence (L7890)
- def Rule28AmendmentCostsCompliant (L7896)
- def Rule28CourtLeaveNormativeForce (L7900)
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L7902)
- theorem rule28_court_leave_to_amend_is_discretionary (L7911)

**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 2  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- def Rule30CourtRemedyNormativeForce (L7914)
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L7916)

**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.
