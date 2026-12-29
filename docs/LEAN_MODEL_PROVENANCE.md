# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 3195 declarations across 192 module/section groups; 182 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 273 |
| lean/RuleSpecificModels.lean | 1950 |
| lean/CivilActionSequenceModels.lean | 94 |
| lean/TrialAndRemedialModels.lean | 381 |
| lean/CriminalAndTariffModels.lean | 196 |
| lean/ScheduleFormCatalogue.lean | 195 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **3195** |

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
- def rule58InterpleaderFixture (L12051)

**Declarations:** 3  
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- inductive Rule53ReviewDecisionMaker2026 (L4776)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4840)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4851)

- theorem rule49_current_lapse_flag_exactly_tracks_absence_of_both_setdown_routes (L14251)
- def Rule51CurrentSetDownCompliant (L14598)
- def Rule51CurrentRecordResponsibilityCompliant (L14605)
- def Rule51CurrentWrittenArgumentCompliant (L14612)
- theorem rule51_current_setdown_requires_eligible_appeal_actor_notice_and_judge_president_day (L14666)
- theorem rule51_current_record_responsibility_follows_representation_status (L14676)
- theorem rule51_current_written_arguments_require_both_parties_and_mutatis_mutandis_content (L14685)
- theorem rule51_current_offline_written_arguments_require_four_simultaneous_copies (L14696)
- theorem rule51_registered_post_requires_no_other_means_and_rule51_address (L14703)
- theorem rule51_current_section309c_notice_requires_both_recipients (L14712)
- theorem rule51_current_shorter_section309c_notice_requires_both_agreements (L14721)
- def rule51CurrentCompliantFixture (L21903)
### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L5125)
- structure Rule53ReviewProcedure2026 (L5170)
- def ValidRule53ReviewProcedure2026 (L5198)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5224)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5231)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5240)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5250)
- def rule53ApplicantAmendmentDeadlineSpecification (L5264)
- def rule53OppositionNoticeDeadlineSpecification (L5268)
- def rule53OppositionAffidavitDeadlineSpecification (L5272)
- def rule53ReplyAffidavitDeadlineSpecification (L5276)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L5280)
- def rule53OppositionNoticeExpiry (L5284)
- def rule53OppositionAffidavitExpiry (L5288)
- def rule53ReplyAffidavitExpiry (L5293)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5345)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5349)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5353)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5357)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L5088)
- def ValidRule53ReviewNoticeScope2026 (L5098)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5107)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L5133)
- structure Rule6SetDownProcedure2026 (L5140)
- def ValidRule6SetDownProcedure2026 (L5149)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5257)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L5298)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5305)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5310)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5315)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5320)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5325)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5330)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5335)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5340)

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

- structure Rule10JoinderFacts (L6732)
- def Rule10ValidPlaintiffJoinder (L6741)
- def Rule10ValidDefendantJoinder (L6745)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6749)
- def Rule10SeparateTrialsAreDiscretionary (L6752)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6755)
- theorem rule10_defendant_joinder_requires_common_question (L6761)
- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 13  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L6078)
- def Rule15ProceedingsContinue (L6092)
- def Rule15ValidAdditionOrSubstitution (L6095)
- structure Rule15RepresentativeSuccession (L6104)
- def Rule15ValidRepresentativeSuccession (L6110)
- structure Rule15ReviewOfSubstitution (L6116)
- def Rule15TimelyReviewApplication (L6122)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L6125)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L6130)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L6136)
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

- structure Rule35DiscoveryScope (L16853)
- def ValidRule35DiscoveryScope (L16863)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L16871)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L16877)
- structure Rule35RAFSection21Discovery (L16882)
- def ValidRule35RAFSection21Discovery (L16887)
- structure Rule35FormerPossessionLocation (L16892)
- def ValidRule35FormerPossessionLocation (L16897)
- structure Rule35CourtProductionDisposition (L16902)
- def ValidRule35CourtProductionDisposition (L16907)

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 44  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L8406)
- def Rule36MedicalNoticeCompliant (L8418)
- structure Rule36MedicalExaminationObjection (L8426)
- def Rule36ObjectionCompliant (L8437)
- def Rule36SilenceMeansAgreement (L8444)
- def Rule36DisputeMayGoToJudge (L8447)
- structure Rule36MedicalReportDuty (L8450)
- def Rule36ReportCompliant (L8460)
- def Rule36MedicalRecordsCompliant (L8467)
- structure Rule36ExpertNoticeAndSummary (L8470)
- def Rule36ExpertDisclosureCompliant (L8485)
- def Rule36JointExpertMinuteCompliant (L8496)
- structure Rule36PlanOrPhotographAdmissionSequence (L8500)
- def Rule36PlanOrPhotographAdmissionEffect (L8508)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L8513)
- theorem rule36_expert_notice_deadlines_differ_by_party (L8519)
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


- structure Rule36MedicalExpenseTreatment (L16915)
- def ValidRule36MedicalExpenseTreatment (L16922)
- structure Rule36ExpertCallingException (L16930)
- def Rule36ExpertMayBeCalledByException (L16934)
- structure Rule36PlanOrPhotographNonAdmission (L16938)
- def ValidRule36PlanOrPhotographNonAdmission (L16946)
- structure Rule36MedicalRecordCopyDuty (L16953)
- def ValidRule36MedicalRecordCopyDuty (L16960)

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 27  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L8532)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L8553)
- def Rule37ConferenceNoticeCompliant (L8557)
- def Rule37ConferencePreparationCompliant (L8562)
- def Rule37JudicialConferenceCompliant (L8569)
- def Rule37CostsAndDeviationPowers (L8573)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L8579)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L8587)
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

- structure Rule37AManagementTrigger (L16970)
- def ValidRule37AManagementTrigger (L16978)
- structure Rule37APartyResponsibility (L16985)
- def ValidRule37APartyResponsibility (L16990)
- structure Rule37ARegistrarCompliance (L16995)
- def Rule37ARegistrarMayIssueComplianceLetter (L17003)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L17008)
- structure Rule37ATrialReadinessCertification (L17012)
- def ValidRule37ATrialReadinessCertification (L17024)
- def Rule37ACaseMayProceedToTrial (L17033)
- structure Rule37ADiscoveryDirections (L17036)
- def Rule37AMayOrderDiscoveryDirections (L17040)
- structure Rule37AConferenceNotice (L17043)
- def ValidRule37AConferenceNotice (L17056)
- structure Rule37AConferenceMinute (L17066)
- def ValidRule37AConferenceMinute (L17071)
- structure Rule37AStatementOfIssues (L17076)
- def ValidRule37AStatementOfIssues (L17082)
- def Rule37AJudgeMayDispenseWithAppearance (L17087)
- structure Rule37APreTrialAgenda (L17092)
- def ValidRule37APreTrialAgenda (L17104)
- structure Rule37AConferenceJudgeEngagement (L17114)
- def ValidRule37AConferenceJudgeEngagement (L17120)
- inductive Rule37AConferenceDecision (L17126)
- structure Rule37AConferenceOutcome (L17137)
- def ValidRule37AConferenceOutcome (L17141)
- structure Rule37AConferenceRecord (L17144)
- def ValidRule37AConferenceRecord (L17151)
- structure Rule37ATrialJudgeUse (L17156)
- def ValidRule37ATrialJudgeUse (L17162)
- structure Rule37AJudgeSeparation (L17167)
- def ValidRule37AJudgeSeparation (L17171)
- structure Rule37AAdverseCosts (L17174)
- def Rule37AMayPenaliseNonCompliance (L17180)

**Proof boundary:** captures designation triggers, continuing party responsibility, registrar compliance-letter/referral powers, certification prerequisites, discovery directions, electronic conference notice, pre-conference file/minute requirements, agenda and issues statements, judicial engagement, conference decision options, record exclusions, trial-judge use, judge separation and adverse-cost exposure. Full interaction with Division directives, every case-management direction, costs discretion and adversarial state-transition tests remain open.

### lean/RuleSpecificModels.lean — Rule 41A — mediation

**Declarations:** 19  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- inductive MediationPosition (L817)
- structure Rule41AMediationDefinition (L800)
- def ValidRule41AMediationDefinition (L809)
- structure MediationNotice (L823)
- def ValidMediationNotice (L838)
- theorem mediation_notice_is_not_filed_with_registrar (L849)
- structure MediationReferral (L854)
- def ValidMediationReferral (L861)
- theorem mediation_after_commencement_requires_leave (L868)
- structure MediationElectionMinuteAndAgreement (L884)
- def ValidMediationElectionMinuteAndAgreement (L894)
- structure PartialMediationElection (L906)
- def ValidPartialMediationElection (L915)
- structure MediationTimeLimitSuspension (L922)
- def ValidMediationTimeLimitSuspension (L935)
- structure MediationConfidentiality (L959)
- def ValidMediationConfidentiality (L967)
- structure MediationCompletionJointMinute (L975)
- def ValidMediationCompletionJointMinute (L986)
- structure MediationFeeAllocation (L998)
- def ValidMediationFeeAllocation (L1003)

### lean/RuleSpecificModels.lean — Rules 45–46A — execution

**Declarations:** 15  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)

- structure ImmovableExecutionGate (L1011)
- def ValidOrdinaryImmovableExecution (L1015)
- structure ResidentialExecutionApplication (L1018)
- def ValidResidentialExecutionApplication (L1023)
- theorem residential_execution_requires_court_consideration (L1029)
- structure ImmovableExecutionWrit (L1037)
- def ValidImmovableExecutionWrit (L1047)
- structure ImmovableAttachmentProcedure (L1058)
- def ValidImmovableAttachmentProcedure (L1077)
- structure PreferentCreditorSaleNotice (L1096)
- def ValidPreferentCreditorSaleNotice (L1108)
- structure ImmovableSaleTimetable (L1120)
- def ValidImmovableSaleTimetable (L1146)
- structure ImmovableSaleCompletion (L1173)
- def ValidImmovableSaleCompletion (L1212)

### lean/RuleSpecificModels.lean — Rule 48 — taxation review deadline timetable

**Declarations:** 2
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723).

- structure TaxationReviewTimetable (L1247)
- def ValidTaxationReviewTimetable (L1254)

**Proof boundary:** legacy high-level deadline timetable only; the detailed Rule 48 procedural model is indexed separately below.
### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 34  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).

- structure Rule8ProvisionalSentenceSummons (L6613)
- def Rule8ValidSummons (L6621)
- theorem rule8_summons_requires_at_least_ten_days (L6629)
- structure Rule8SetDownAndDefence (L6634)
- def Rule8SetDownCompliant (L6645)
- def Rule8CourtMayHearOralEvidence (L6648)
- def Rule8ValidDisputeAffidavit (L6651)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6656)
- structure Rule8AdmissionForFinalJudgment (L6662)
- def Rule8AdmissionSupportsFinalJudgment (L6669)
- structure Rule8RefusalAndSecurity (L6677)
- def Rule8SecurityCompliant (L6687)
- def Rule8MayEnterPrincipalCase (L6693)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6697)
- structure Rule8PrincipalCaseNotice (L6703)
- def Rule8PrincipalCaseCompliance (L6712)
- def Rule8DefaultConsequence (L6717)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6721)
- structure ProvisionalSentenceSummons (L1265)
- def ValidProvisionalSentenceSummons (L1274)
- structure ProvisionalSentenceDefence (L1342)
- def ValidProvisionalSentenceDefence (L1348)
- structure PrincipalCaseEntry (L1355)
- def MayEnterPrincipalCase (L1365)
- def ValidPrincipalCaseEntry (L1370)
- structure ProvisionalSentenceAdmission (L1431)
- def ValidProvisionalSentenceAdmission (L1437)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1443)
- structure ProvisionalSentenceSignatureEvidence (L1465)
- def ValidProvisionalSentenceSignatureEvidence (L1470)
- structure ProvisionalSentenceRefusal (L1494)
- def ValidProvisionalSentenceRefusal (L1502)
- structure ProvisionalSentenceRestitutionSecurity (L1518)
- def ValidProvisionalSentenceRestitutionSecurity (L1524)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions

**Declarations:** 2  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ActionConsolidation (L1643)
- def MayConsolidateActions (L1649)

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 15  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).

- structure Rule12InterventionApplication (L7147)
- def Rule12InterventionEligible (L7155)
- def Rule12CourtMayGrantIntervention (L7160)
- def Rule12LeaveOrderValid (L7163)
- def Rule12AncillaryOrders (L7166)
- def Rule12AncillaryOrdersValid (L7169)
- def Rule12LeaveNormativeForce (L7172)
- def Rule12AncillaryOrdersNormativeForce (L7173)
- theorem rule12_leave_power_is_discretionary (L7175)
- theorem rule12_ancillary_orders_are_discretionary (L7178)
- theorem rule12_leave_order_requires_eligible_application (L7181)
- theorem rule12_ancillary_orders_require_eligible_application (L7187)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L7193)
- structure InterventionApplication (L1655)
- def MayApplyToIntervene (L1660)

**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 31  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L7201)
- def Rule13SubstantiveGround (L7227)
- def Rule13ServiceAndTimingCompliant (L7231)
- def Rule13DefendedThirdPartyCompliant (L7239)
- def Rule13PartyStatusCompliant (L7244)
- def Rule13ExistingPartyNoticeCompliant (L7247)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L7251)
- theorem rule13_after_close_requires_court_leave (L7258)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L7267)
- structure Rule13StatementRequirements (L13103)
- def Rule13StatementRequirementsCompliant (L13109)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L13116)
- structure Rule13ThirdPartyPleadingRights (L13124)
- def Rule13ThirdPartyPleadingRightsValid (L13131)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L13139)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L13145)
- structure Rule13FurtherPleadingRoleAllocation (L13151)
- def Rule13FurtherPleadingRolesValid (L13159)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L13168)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L13175)
- structure Rule13ExistingPartyThirdPartyNotice (L13182)
- def Rule13ExistingPartyNoticeValid (L13190)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L13197)
- structure Rule13SeparationApplication (L13205)
- def Rule13SeparationApplicationValid (L13214)
- def Rule13SeparationNormativeForce (L13224)
- theorem rule13_separation_power_is_discretionary (L13226)
- theorem rule13_separation_order_requires_application_by_joined_party (L13229)
- theorem rule13_separate_hearing_order_requires_binding_condition (L13237)
- structure ThirdPartyNotice (L1666)
- def ValidThirdPartyNotice (L1677)

**Proof boundary:** captures the substantive gateway, Form 7/sheriff service, copies and filing/service deadline, post-close leave, defended-third-party notice and party status. The added models cover Rule 17/18 statement requirements, third-party plea/exception and liability-contest rights, Rule 24 reconvention restriction, Rule 13(7) role allocation, the existing-party no-second-notice route, and the joined party's separation application with the binding-condition constraint. Separation remains discretionary. Rule 13 is still partial: the models are not yet joined into one stateful third-party proceeding and need adversarial timing, pleading-role and separation tests.

### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations

**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive LitigantEntity (L1686)
- structure EntityProceeding (L1692)
- def ValidEntityProceeding (L1696)
- structure PartnerParticularsRequest (L1699)
- def ValidPartnerParticularsResponse (L1704)

### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney

**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure AttorneyRepresentationNotice (L1710)
- def ValidAttorneyRepresentationNotice (L1715)
- structure AttorneyWithdrawal (L1720)
- def ValidAttorneyWithdrawal (L1727)

### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae

**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ConstitutionalIssueNotice (L1734)
- def ValidConstitutionalIssueNotice (L1741)
- structure AmicusConsentAdmission (L1748)
- def ValidAmicusConsentAdmission (L1755)
- structure AmicusApplicationWithoutConsent (L1760)
- def ValidAmicusApplicationWithoutConsent (L1767)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences

**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ApplicationNotice (L1781)
- def ValidRule30ApplicationNotice (L1785)
- structure Rule30HearingOutcome (L1788)
- def ValidRule30HearingOutcome (L1794)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1799)
- structure Rule30OrderCompliance (L1805)
- def ValidRule30OrderCompliance (L1811)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1815)
- structure Rule30ADefaultNotice (L1823)
- def ValidRule30ADefaultNotice (L1829)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1835)
- inductive Rule30ARelief (L1840)
- structure Rule30AApplicationOutcome (L1846)
- def ValidRule30AApplicationOutcome (L1853)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1858)

### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B

**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)

- inductive CourtFilingChannel (L1869)
- inductive EJusticeActivity (L1875)
- def eJusticeActivities (L1884)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1893)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1896)
- structure EJusticeCourtContext (L1899)
- def EJusticeAppliesByDefault (L1905)
- def ValidChannelForExistingCase (L1908)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1918)
- theorem ejustice_legacy_case_may_remain_conventional (L1928)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1938)
- structure EJusticeLegacyCaseTransition2026 (L1952)
- def ValidEJusticeLegacyCaseTransition2026 (L1957)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1965)
- structure EJusticeServiceContext (L1976)
- def ValidEJusticeService (L1989)
- theorem registered_user_service_uses_ejustice_unless_exception (L1998)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L2006)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2017)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2028)
- structure Rule49LeaveApplication2026 (L2038)
- def ValidRule49LeaveApplication2026 (L2052)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2064)
- structure Rule49ReasonsRequest2026 (L2082)
- def ValidRule49ReasonsRequest2026 (L2088)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2095)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L2114)
- def ValidRule30ChallengeTimeline (L2122)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2131)
- def rule30CourtDayDeadlineSpecification (L2146)
- def rule30NoticeDeadlineSpecification (L2157)
- def rule30CurePeriodSpecification (L2161)
- def rule30ApplicationWindowSpecification (L2165)
- def rule30NoticeExpiry (L2169)
- def rule30CureExpiry (L2173)
- def rule30ApplicationExpiry (L2177)
- def gregorianDateOnOrBefore (L2182)
- def gregorianDateStrictlyAfter (L2187)
- structure Rule30ChallengeDates (L2192)
- def ValidRule30ChallengeDates (L2201)
- theorem rule30_notice_expiry_uses_ten_court_days (L2219)
- theorem rule30_cure_expiry_counts_ten_court_days (L2223)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2227)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2231)
- theorem rule30_date_timeline_rejects_late_notice (L2240)
- theorem rule30_date_timeline_rejects_application_after_window (L2249)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2258)
- def ruleCourtDayDeadlineSpecification (L2266)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L2283)
- def eJusticeRejectionNoticeDeadlineSpecification (L2293)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2303)
- def eJusticeContactUpdateExpiry (L2313)
- def eJusticeRejectionNoticeExpiry (L2317)
- def eJusticeCorrectedResubmissionExpiry (L2321)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2326)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2331)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2336)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2346)
- def rule6SeasonalExclusionDatesBetween (L2350)
- def rule6SeasonalExclusionDatesForSearch (L2358)
- def rule6CourtDayDeadlineSpecification (L2365)
- def rule6NoticeToOpposeDeadlineSpecification (L2376)
- def rule6MinimumHearingNoticeSpecification (L2380)
- def rule6AnsweringAffidavitDeadlineSpecification (L2384)
- def rule6SetDownApplicationDeadlineSpecification (L2388)
- def rule6SetDownApplicationExpiry (L2392)
- def rule6ReplyingAffidavitDeadlineSpecification (L2397)
- def rule6SeasonalDeadlineExpiry (L2401)
- def rule6MinimumHearingDate (L2409)
- def rule6NoticeToOpposeExpiry (L2413)
- def rule6AnsweringAffidavitExpiry (L2416)
- def rule6ReplyingAffidavitExpiry (L2421)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2426)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2431)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2435)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2439)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2443)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2447)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2461)
- def rule17CombinedSummonsPleadingExpiry (L2465)
- def isRule26SeasonalExclusionDate (L2470)
- def rule26SeasonalExclusionDatesBetween (L2474)
- def rule26SeasonalExclusionDatesForSearch (L2482)
- def rule26BarNoticeDeadlineSpecification (L2489)
- def rule26BarNoticeExpiry (L2499)
- def rule35DiscoveryDeadlineSpecification (L2506)
- def rule35DiscoveryExpiry (L2510)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2514)
- def rule35AdditionalDocumentResponseExpiry (L2518)
- def rule43RespondentReplyDeadlineSpecification (L2523)
- def rule43RespondentReplyExpiry (L2527)
- def rule43HearingNoticeLeadTimeSpecification (L2532)
- def rule43HearingNoticeLatestDate (L2536)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2541)
- def rule58ClaimParticularsEarliestDate (L2545)
- def rule58CourtApplicationMinimumPeriodSpecification (L2550)
- def rule58CourtApplicationEarliestDate (L2554)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2559)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2563)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2568)
- theorem rule35_discovery_period_is_20_court_days (L2572)
- theorem rule35_additional_document_response_is_10_court_days (L2576)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2580)
- theorem rule43_hearing_requires_10_court_days_notice (L2584)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2588)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2592)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2601)
- def rule28ObjectionExpiry (L2605)
- def rule28LeaveApplicationDeadlineSpecification (L2609)
- def rule28LeaveApplicationExpiry (L2613)
- def rule28UnopposedAmendmentDeadlineSpecification (L2618)
- def rule28UnopposedAmendmentExpiry (L2622)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2627)
- def rule28CourtAuthorisedAmendmentExpiry (L2631)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2636)
- def rule28ConsequentialAdjustmentExpiry (L2640)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2645)
- def rule29TrialSetDownNoticeExpiry (L2649)
- def rule34OfferAcceptanceDeadlineSpecification (L2654)
- def rule34OfferAcceptanceExpiry (L2658)
- def rule34PerformanceDeadlineSpecification (L2663)
- def rule34PerformanceExpiry (L2667)
- def rule34JudgmentApplicationNoticeSpecification (L2672)
- def rule34JudgmentApplicationEarliestDate (L2676)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2681)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2685)
- def rule37PlaintiffPretrialNoticeSpecification (L2690)
- def rule37PlaintiffPretrialNoticeExpiry (L2694)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2699)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2703)
- def rule37ConferenceLatestDateSpecification (L2708)
- def rule37ConferenceLatestDate (L2712)
- def rule37PretrialDocumentsLatestDateSpecification (L2717)
- def rule37PretrialDocumentsLatestDate (L2721)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2726)
- def rule38WitnessDocumentLodgementExpiry (L2730)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2735)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2739)
- def rule38ThingLocationResponseDeadlineSpecification (L2744)
- def rule38ThingLocationResponseExpiry (L2748)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2753)
- def rule38ThingInspectionNoticeExpiry (L2757)
- theorem rule28_objection_period_is_10_court_days (L2762)
- theorem rule28_leave_application_period_is_10_court_days (L2766)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2770)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2774)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2778)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2782)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2786)
- theorem rule34_performance_period_is_10_court_days (L2790)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2794)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2798)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2802)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2806)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2810)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2814)
- theorem rule38_document_lodgement_period_is_10_court_days (L2818)
- theorem rule38_document_availability_notice_is_5_court_days (L2822)
- theorem rule38_thing_location_response_is_10_court_days (L2826)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2830)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2836)
- def rule47SecurityFurnishingExpiry (L2840)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2845)
- def rule48TaxationReviewNoticeExpiry (L2849)
- def rule48StatedCaseSupplyDeadlineSpecification (L2854)
- def rule48StatedCaseSupplyExpiry (L2858)
- def rule48PartySubmissionsDeadlineSpecification (L2863)
- def rule48PartySubmissionsExpiry (L2867)
- def rule48TaxingMasterReportDeadlineSpecification (L2872)
- def rule48TaxingMasterReportExpiry (L2876)
- def rule48FurtherSubmissionsDeadlineSpecification (L2881)
- def rule48FurtherSubmissionsExpiry (L2885)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2890)
- def rule49ACriminalAppealNoticeExpiry (L2894)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2899)
- def rule51CriminalAppealHearingNoticeLatestDate (L2903)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2908)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2912)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2916)
- theorem rule48_party_submissions_period_is_15_court_days (L2920)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2924)
- theorem rule48_further_submissions_period_is_10_court_days (L2928)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2932)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2936)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2946)
- def rule46ReservePriceStipulationExpiry (L2950)
- def rule46SaleAfterAttachmentMinimumSpecification (L2955)
- def rule46SaleEarliestDate (L2959)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2964)
- def rule46SalePublicationLatestLeadTimeSpecification (L2968)
- def rule46SalePublicationEarliestDate (L2972)
- def rule46SalePublicationLatestDate (L2977)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2982)
- def rule46SheriffNoticeToCreditorsLatestDate (L2986)
- def rule46ConditionsPreparationLeadTimeSpecification (L2991)
- def rule46ConditionsPreparationLatestDate (L2995)
- def rule46FurtherConditionsLeadTimeSpecification (L3000)
- def rule46FurtherConditionsLatestDate (L3004)
- def rule46ConditionsSettlementLeadTimeSpecification (L3009)
- def rule46ConditionsSettlementLatestDate (L3013)
- def rule46ConditionsInspectionLeadTimeSpecification (L3018)
- def rule46ConditionsInspectionStartDate (L3022)
- def rule46ConditionsServiceLeadTimeSpecification (L3027)
- def rule46ConditionsServiceLatestDate (L3031)
- def rule46ConditionsModificationLeadTimeSpecification (L3036)
- def rule46ConditionsModificationLatestDate (L3040)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3045)
- def rule46ModificationApplicationNoticeExpiry (L3055)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3060)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3064)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3068)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3072)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3076)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3080)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3084)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3088)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3092)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3096)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3100)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3104)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L3111)
- def rule36MedicalExaminationEarliestDate (L3115)
- def rule36ExaminationObjectionDeadlineSpecification (L3120)
- def rule36ExaminationObjectionExpiry (L3124)
- def rule36MedicalRecordsDeadlineSpecification (L3129)
- def rule36MedicalRecordsExpiry (L3133)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3138)
- def rule36ReportExistenceNoticeExpiry (L3142)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3147)
- def rule36PlaintiffExpertNoticeExpiry (L3151)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3156)
- def rule36DefendantExpertNoticeExpiry (L3160)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3165)
- def rule36PlaintiffExpertSummaryExpiry (L3169)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3174)
- def rule36DefendantExpertSummaryExpiry (L3178)
- def rule36JointExpertMinuteDeadlineSpecification (L3183)
- def rule36JointExpertMinuteExpiry (L3187)
- def rule36PlanNoticeDeadlineSpecification (L3192)
- def rule36PlanNoticeExpiry (L3196)
- def rule36PlanAdmissionDeadlineSpecification (L3201)
- def rule36PlanAdmissionExpiry (L3205)
- def rule41AMediationCompletionDeadlineSpecification (L3210)
- def rule41AMediationCompletionExpiry (L3214)
- def rule41AMediationJointMinuteDeadlineSpecification (L3219)
- def rule41AMediationJointMinuteExpiry (L3223)
- def rule41AExtensionNoticeDeadlineSpecification (L3228)
- def rule41AExtensionNoticeExpiry (L3232)
- def rule45MovableSaleMinimumPeriodSpecification (L3237)
- def rule45MovableSaleEarliestDate (L3241)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3246)
- def rule45SheriffSaleNoticeLatestDate (L3250)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3255)
- def rule45SheriffSecondSaleNoticeLatestDate (L3259)
- def rule46ARespondentOppositionDeadlineSpecification (L3264)
- def rule46ARespondentOppositionExpiry (L3268)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3273)
- def rule46AEarliestHearingDate (L3277)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3283)
- def rule57CuratorAndMasterNoticeLatestDate (L3287)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3292)
- def rule68SheriffAccountTaxationRequestExpiry (L3296)
- def rule70TaxationInspectionPeriodSpecification (L3301)
- def rule70TaxationInspectionPeriodExpiry (L3305)
- def rule70TaxationObjectionDeadlineSpecification (L3313)
- def rule70TaxationObjectionExpiry (L3317)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3325)
- def rule70TaxationHearingNoticeLatestDate (L3329)
- structure Rule70TaxationDateContext (L3334)
- def rule70TaxationDatePermitted (L3342)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3348)
- theorem rule36_exam_objection_period_is_5_court_days (L3352)
- theorem rule36_medical_records_period_is_10_court_days (L3356)
- theorem rule36_report_notice_period_is_5_court_days (L3360)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3364)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3368)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3372)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3376)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3380)
- theorem rule36_plan_notice_period_is_60_court_days (L3384)
- theorem rule36_plan_admission_period_is_10_court_days (L3388)
- theorem rule41a_mediation_period_is_30_court_days (L3392)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3396)
- theorem rule41a_extension_notice_period_is_5_court_days (L3400)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3404)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3408)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3412)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3416)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3420)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3424)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3428)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3432)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3436)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3440)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3444)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3452)
- def rule36ExaminationReportDeadlineSpecification (L3464)
- def rule36ExaminationReportExpiry (L3474)
- def rule37BSetDownDeadlineSpecification (L3479)
- def rule37BSetDownExpiry (L3489)
- def rule37BRegistrarNoticeDeadlineSpecification (L3494)
- def rule37BRegistrarNoticeExpiry (L3504)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3509)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3513)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3517)
- theorem rule36_examination_report_period_is_two_calendar_months (L3521)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3525)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3529)
- def rule49AppellantSetDownDeadlineSpecification (L3533)
- def rule49RespondentSetDownDeadlineSpecification (L3537)
- def rule49AppellantSetDownExpiry (L3541)
- def rule49RespondentSetDownExpiry (L3546)
- structure Rule49SetDownDateTimeline (L3552)
- def ValidRule49SetDownDateTimeline (L3559)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3575)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3579)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3583)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3590)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3597)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3604)
- def rule49HearingNoticeLeadTimeSpecification (L3615)
- def rule49AppellantHeadsLeadTimeSpecification (L3619)
- def rule49RespondentHeadsLeadTimeSpecification (L3623)
- def rule49HearingNoticeLatestDate (L3627)
- def rule49AppellantHeadsLatestDate (L3632)
- def rule49RespondentHeadsLatestDate (L3637)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3642)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3646)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3650)
- def rule49LeaveApplicationDeadlineSpecification (L3654)
- def rule49LeaveExpiryFromOrder (L3658)
- def rule49LeaveExpiryFromReasons (L3662)
- structure Rule49LeaveApplicationDates (L3666)
- def ValidRule49LeaveApplicationDates (L3674)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3696)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3700)
- theorem rule49_leave_application_valid_on_order_deadline (L3704)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3712)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3720)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3728)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3743)
- def ValidEJusticeDocumentUpload2026 (L3763)
- structure EJusticeHyperlinkUse (L3783)
- def ValidEJusticeHyperlinkUse (L3790)
- structure EJusticeTechnicalFailure (L3796)
- def ValidEJusticeTechnicalFailure (L3803)
- structure EJusticeFilingReceipt (L3808)
- def ValidEJusticeFilingReceipt (L3815)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3821)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3828)
- structure EJusticeRejectedDocument (L3835)
- def ValidEJusticeRejectedDocument (L3842)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3848)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 48
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3862)
- def ValidRule49SetDown2026 (L3870)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3881)
- theorem rule49_appellant_setdown_application_within_60_days (L3887)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3893)
- structure Rule49AppealRecord2026 (L3901)
- def ValidRule49AppealRecord2026 (L3916)
- structure Rule49AppealHeads2026 (L3928)
- def ValidRule49AppealHeads2026 (L3940)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3949)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3956)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L4015)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L4029)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L4047)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L4056)
- structure Rule49RegistrarSetDown2026 (L4068)
- def ValidRule49RegistrarSetDown2026 (L4074)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4080)
- structure Rule49LapseConfirmation2026 (L4089)
- def ValidRule49LapseConfirmation2026 (L4094)
- theorem rule49_confirmation_application_requires_lapse (L4102)
- structure Rule49Reinstatement2026 (L4108)
- def ValidRule49Reinstatement2026 (L4114)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4121)
- inductive Rule49IntellectualPropertyAppealAct (L4133)
- inductive Rule49IntellectualPropertyAgentType (L4138)
- structure Rule49IntellectualPropertyAgentService (L4143)
- def ValidRule49IntellectualPropertyAgentService (L4149)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4159)
- structure Rule49StatutoryAppealScope2026 (L4170)
- def ValidRule49StatutoryAppealScope2026 (L4177)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4186)
- structure Rule49UrgentAppealDirection2026 (L4194)
- def ValidRule49UrgentAppealDirection2026 (L4200)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4207)
- structure Rule49SpecialCaseAppeal2026 (L4221)
- def ValidRule49SpecialCaseAppeal2026 (L4229)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4238)
- theorem rule49_court_may_require_whole_record_in_special_case (L4247)
- structure Rule49RecordOmissionAgreement2026 (L4256)
- def ValidRule49RecordOmissionAgreement2026 (L4266)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4278)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4288)
- theorem rule49_court_may_require_whole_record_after_omissions (L4295)


- structure Rule49LeaveApplicationSetDown2026 (L3966)
- def ValidRule49LeaveApplicationSetDown2026 (L3974)
- structure Rule49RespondentCrossAppealSetDown2026 (L20567)
- def ValidRule49RespondentCrossAppealSetDown2026 (L20573)
### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L4307)
- def ValidEJusticeRegisteredUserDuties (L4314)
- structure EJusticeServiceDeskAssistance (L4321)
- def ValidEJusticeServiceDeskAssistance (L4331)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L4346)
- structure Rule4ASubsequentService2026 (L4353)
- def ValidRule4ASubsequentService2026 (L4364)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4375)
- structure Rule6UrgentOrderReconsideration2026 (L4396)
- def ValidRule6UrgentOrderReconsideration2026 (L4405)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4411)
- structure Rule37DocumentPreparationAllocation2026 (L4420)
- def ValidRule37DocumentPreparationAllocation2026 (L4426)
- inductive Rule37AConferenceMethod2026 (L4433)
- structure Rule37ACaseManagementConference2026 (L4438)
- def ValidRule37ACaseManagementConference2026 (L4450)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4468)
- def ValidRule49ACriminalAppealNotice2026 (L4478)
- structure Rule49ACriminalRecord2026 (L4490)
- def ValidRule49ACriminalRecord2026 (L4504)
- structure Rule50AppealSetDown2026 (L4515)
- def ValidRule50AppealSetDown2026 (L4532)
- theorem rule50_appellant_setdown_application_within_40_days (L4555)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4563)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4573)
- def rule50AppellantSetDownDeadlineSpecification (L4583)
- def rule50RespondentSetDownDeadlineSpecification (L4587)
- def rule50AppellantSetDownExpiry (L4591)
- def rule50RespondentSetDownExpiry (L4595)
- structure Rule50SetDownDateTimeline (L4599)
- def ValidRule50SetDownDateTimeline (L4609)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4628)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4632)
- theorem rule50_appellant_may_apply_on_day_forty (L4636)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4646)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4656)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4666)
- theorem rule50_respondent_may_apply_on_day_sixty (L4676)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4686)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4696)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4700)
- inductive Rule51ServiceChannel2026 (L4704)
- structure Rule51NoticeService2026 (L4711)
- def ValidRule51NoticeService2026 (L4718)
- structure Rule51IncarceratedAppellantNotice2026 (L4727)
- def ValidRule51IncarceratedAppellantNotice2026 (L4734)
- structure Rule52ReservedQuestionRecord2026 (L4743)
- def ValidRule52ReservedQuestionRecord2026 (L4757)
- structure Rule53ReviewRecordAccess2026 (L4785)
- def ValidRule53ReviewRecordAccess2026 (L4810)
- def rule53RecordDispatchDeadlineSpecification (L5039)
- def rule53RecordDispatchExpiry (L5043)
- structure Rule53RecordDispatchDates (L5047)
- def ValidRule53RecordDispatchDates (L5054)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L5062)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5066)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5073)
- structure Rule62CourtFileAndBundle2026 (L5361)
- def ValidRule62CourtFileAndBundle2026 (L5382)
- structure EJusticeTrialExhibit2026 (L5406)
- def ValidEJusticeTrialExhibit2026 (L5413)
- structure EJusticeSystemScope2026 (L5421)
- def ValidEJusticeSystemScope2026 (L5430)
- structure EJusticeRegisteredUserReceipt2026 (L5436)
- def ValidEJusticeRegisteredUserReceipt2026 (L5446)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5457)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5464)
- theorem ejustice_registered_email_service_is_deemed_service (L5470)
- structure EJusticeAdjudication2026 (L5478)
- def ValidEJusticeAdjudication2026 (L5483)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 27
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5492)
- def ValidRule49AppealSecurityApplication2026 (L5499)
- theorem rule49_security_requires_good_cause_application (L5509)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5517)
- inductive Rule54IndictmentIssuer2026 (L5526)
- inductive Rule54NoticeAndDeliveryActor2026 (L5536)
- structure Rule54IndictmentProcess2026 (L5542)
- def ValidRule54IndictmentProcess2026 (L5556)
- inductive Rule54SubpoenaIssuer2026 (L5602)
- inductive Rule54SubpoenaServiceMethod2026 (L5608)
- inductive Rule54AgreedCopyTransmission2026 (L5616)
- structure Rule54CriminalSubpoena2026 (L5625)
- def Rule54ServiceMethodConditions2026 (L5658)
- def ValidRule54CriminalSubpoena2026 (L5668)
- theorem rule54_substituted_service_requires_qualified_recipient (L5698)
- theorem rule54_affixing_requires_closed_premises (L5709)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5721)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5732)
- def rule54IndictmentProcessFixture (L5575)
- theorem rule54_indictment_workflow_requires_writ_notice_delivery_and_copies (L5589)
- structure Rule54ChangeOfTrialPlace2026 (L5743)
- def ValidRule54ChangeOfTrialPlace2026 (L5750)
- def rule54ChangeOfTrialPlaceDeclinedFixture (L5758)
- theorem rule54_change_of_trial_place_application_requires_notice_and_authorised_applicant (L5765)
- structure Rule54CommittedForSentence2026 (L5776)
- def ValidRule54CommittedForSentence2026 (L5781)
- structure Rule54UnpaidContemptFineWarrant2026 (L5786)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5793)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5806)
- def ValidClassActionDefinition2025 (L5813)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5826)
- def ValidRule41AMediationElectionNotice2025 (L5843)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L16470)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L16480)

### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway

**Declarations:** 7
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.

- structure Rule8RestitutionSecurityDemand (L1539)
- def ValidRule8RestitutionSecurityDemand (L1545)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1551)
- structure Rule8PrincipalCaseGateway (L1558)
- def MayEnterRule8PrincipalCase (L1565)
- theorem rule8_principal_case_requires_payment_or_security_default (L1570)
- theorem rule8_security_default_is_not_inferred_without_demand (L1577)

### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8IssuanceAndDocuments (L1287)
- def ValidRule8IssuanceAndDocuments (L1294)
- theorem rule8_3_requires_all_foundation_documents_served (L1300)

### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PlaintiffSetDown (L1306)
- def ValidRule8PlaintiffSetDown (L1310)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1313)

### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8DefendantResponse (L1319)
- def ValidRule8DefendantResponse (L1326)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1333)

### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PrincipalCasePleadingSequence (L1383)
- def ValidRule8PrincipalCasePleadingSequence (L1393)
- theorem rule8_11_timely_notice_deems_combined_summons (L1409)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1418)

### lean/RuleSpecificModels.lean — Rule 8(6) — admission and judgment

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1447)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1454)
- def Rule8AdmissionJudgmentNormativeForce (L1460)
- theorem rule8_6_judgment_power_is_discretionary (L1462)

### lean/RuleSpecificModels.lean — Rule 8(8) — refusal discretion

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- def Rule8RefusalPleaOrderNormativeForce (L1509)
- def Rule8RefusalCostsOrderNormativeForce (L1510)
- theorem rule8_8_plea_order_power_is_discretionary (L1512)
- theorem rule8_8_costs_order_power_is_discretionary (L1515)

### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion

**Declarations:** 5
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.

- structure Rule8OralEvidenceDiscretion (L1477)
- def MayHearRule8OralEvidence (L1481)
- def Rule8OralEvidenceNormativeForce (L1484)
- theorem rule8_oral_evidence_power_is_discretionary (L1486)
- theorem rule8_oral_evidence_requires_relevant_issue (L1489)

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

- structure Rule37PreTrialDirectionAmendment (L2911)
- def Rule37CourtMayAmendPreTrialDirection (L2915)
- def ValidRule37PreTrialDirectionAmendment (L2919)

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
- def Rule39PlaintiffAbsentRemedy (L1053)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L1056)
- def Rule39DefendantAbsentClaimProof (L1060)
- def Rule39DefaultingDefendantMayAppear (L1068)
- structure TrialAbsolutionApplication (L1075)
- def ValidTrialAbsolutionApplication (L1087)
- structure TrialOnusRuling (L1099)
- def ValidTrialOnusRuling (L1106)
- structure TrialSplitOnusSequence (L1112)
- def ValidTrialSplitOnusSequence (L1127)
- structure TrialThirdPartySequence (L1142)
- def ValidTrialThirdPartySequence (L1151)
- structure TrialClosingAddresses (L1160)
- def ValidTrialClosingAddresses (L1166)
- structure TrialWitnessAdvocateLimit (L1171)
- def ValidTrialWitnessAdvocateLimit (L1176)
- structure TrialProceedingsRecord (L1180)
- def ValidTrialProceedingsRecord (L1195)
- structure TrialStenographerOath (L1207)
- def ValidTrialStenographerOath (L1213)
- structure TrialTransferToMagistratesCourt (L1218)
- def ValidTrialTransferToMagistratesCourt (L1225)
- structure TrialCostsPenalty (L1232)
- def ValidTrialCostsPenalty (L1240)
- structure TrialPlaintiffAbsentOutcome (L1249)
- def ValidTrialPlaintiffAbsentOutcome (L1257)
- def CourtMayGrantFinalJudgmentForDefendant (L1263)
- structure TrialClaimRoleEquivalence (L1268)
- def ValidTrialClaimRoleEquivalence (L1273)
- structure TrialOpeningStatement (L1279)
- def ValidTrialOpeningStatement (L1284)
- structure TrialProcedureVariation (L1288)
- def ValidTrialProcedureVariation (L1292)
- structure TrialJudgeAdvocateConference (L1296)
- def ValidTrialJudgeAdvocateConference (L1301)
- structure Rule39ClosingReplyLimit (L3070)
- def ValidRule39ClosingReplyLimit (L3078)
- structure Rule39ThirdPartyEvidenceOrder (L3086)
- def ValidRule39ThirdPartyEvidenceOrder (L3099)
- structure Rule39RecordCertificationAndTranscript (L3112)
- def ValidRule39RecordCertificationAndTranscript (L3127)

### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement

**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)

- structure WithdrawalOfProceedings (L1309)
- def ValidWithdrawal (L1316)
- structure WrittenSettlementEnforcement (L1320)
- def MayApplyForSettlementJudgment (L1328)
- structure WithdrawalCosts (L1336)
- def ValidWithdrawalCosts (L1344)
- structure AbandonmentOfJudgment (L1353)
- def ValidAbandonmentOfJudgment (L1360)
- structure SettlementOrPostponementNotice (L1368)
- def ValidSettlementOrPostponementNotice (L1372)
- structure Rule42VariationScope (L1378)
- def ValidRule42VariationScope (L1385)
- structure Rule47SecurityOrder (L1392)
- def ValidRule47SecurityOrder (L1409)
- structure ExecutionCostsOnWrit (L1423)
- def ValidExecutionCostsOnWrit (L1430)
- structure MovableExecutionDistribution (L1437)
- def ValidMovableExecutionDistribution (L1449)
- structure MovableAttachmentCustody (L1463)
- def ValidMovableAttachmentCustody (L1471)
- structure SheriffReturnAndInventory (L1480)
- def ValidSheriffReturnAndInventory (L1484)
- structure IncorporealAttachment (L1489)
- def ValidIncorporealAttachment (L1501)
- structure GarnisheeDebtAttachment (L1512)
- def ValidGarnisheeDebtAttachment (L1533)
- structure ResidentialExecutionSafeguards (L1551)
- def ValidResidentialExecutionSafeguards (L1583)

### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts

**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)

- structure MagistratesCivilAppeal (L1614)
- def ValidMagistratesCivilAppeal (L1626)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1639)

### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice

**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)

- structure ReviewApplication (L1649)
- def ValidReviewApplication (L1657)

### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders

**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)

- structure OrderSuspension (L1667)
- def ValidOrderSuspension (L1673)

### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs

**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1680)
- def MayApplyForSecurityOrder (L1687)
- structure Rule47RegistrarAmountDecision (L1696)
- def Rule47RegistrarAmountDecisionCompliant (L1701)
- structure Rule47SecurityApplicationAndRemedy (L1706)
- def Rule47SecurityApplicationAndRemedyCompliant (L1717)
- structure Rule47SecurityFormAndIncrease (L1728)
- def Rule47SecurityFormAndIncreaseCompliant (L1738)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L1749)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L1756)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1861)
- def ValidSwornTranslatorAdmission (L1867)
- structure ForeignLanguageDocument (L1872)
- def ValidForeignDocumentTranslation (L1879)
- structure CourtInterpreter (L1885)
- def ValidCourtInterpretation (L1890)

- structure Rule59TranslatorAdmissionAndRegistration (L1897)
- def Rule59AdmissionAndRegistrationCompliant (L1910)
- structure Rule60CertifiedTranslationEffect (L1923)
- def Rule60CertifiedTranslationEffectCompliant (L1934)
- structure Rule61InterpreterSafeguardsAndCosts (L1943)
- def Rule61InterpreterAndCostsCompliant (L1959)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1976)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1983)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1991)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L2000)
- def ValidHearingBundle (L2008)

- structure Rule62FilingAndInspection (L2076)
- def Rule62FilingAndInspectionCompliant (L2099)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L2214)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L2017)
- def SufficientForeignAuthentication (L2028)

- structure Rule63ForeignDocumentExceptions (L2119)
- def Rule63ForeignDocumentExceptionsCompliant (L2130)
- theorem rule63_no_seal_requires_officer_certificate (L2220)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L2041)
- def RegistrarMayDestroyDocuments (L2047)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L2054)
- def CommissionerEligibleForOtherDivisionEnrolment (L2058)

- structure Rule65CommissionerAppointmentAndNotice (L2142)
- def Rule65CommissionerAppointmentCompliant (L2151)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L2229)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 5  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L2064)
- def WritRemainsExecutable (L2069)

- structure Rule66WritPrescriptionStatus (L2259)
- def Rule66ExecutionWithoutRenewalPermitted (L2264)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L2269)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L2278)
- def ValidCostsAssessment (L2284)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 22  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L2292)
- def ValidIndigentLitigantApplication (L2301)
- structure Rule40ContinuationApplication (L3151)
- def ValidRule40ContinuationApplication (L3158)
- structure Rule40RegistrarReferral (L3164)
- def Rule40RegistrarMayRefer (L3171)
- def ValidRule40RegistrarReferral (L3175)
- structure Rule40AttorneyMeritsInquiry (L3178)
- def ValidRule40AttorneyMeritsInquiry (L3187)
- structure Rule40ReplacementPractitioner (L3196)
- def Rule40ReplacementNominationAvailable (L3201)
- structure Rule40RosterRotation (L3206)
- def ValidRule40RosterRotation (L3211)
- structure Rule40PractitionerWithdrawal (L3216)
- def ValidRule40PractitionerWithdrawal (L3222)
- structure Rule40OpponentChallenge (L3231)
- def Rule40OpponentMayChallenge (L3238)
- def ValidRule40OpponentChallenge (L3242)
- structure Rule40GratuitousRepresentationStatement (L3246)
- def ValidRule40GratuitousRepresentationStatement (L3252)
- structure Rule40ProcessWithoutFee (L3259)
- def ValidRule40ProcessWithoutFee (L3271)
- structure Rule40IndigentRecordHeading (L3283)
- def ValidRule40IndigentRecordHeading (L3288)
- structure Rule40CostsDistribution (L3292)
- def Rule40AttorneyMayIncludeOrdinaryFeesAndDisbursements (L3301)
- def ValidRule40CostsDistribution (L3305)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L2311)
- def ExemptFromOpposingPartySecurity (L2315)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 5  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L2320)
- def RequiredCriminalRecordTransfer (L2325)

- structure Rule64ACriminalArchiveScope (L2239)
- def Rule64ACriminalArchiveTransferCompliant (L2245)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L2251)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L2331)
- def ValidRule71Disposition (L2335)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 42  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).

- structure TrialSubpoena (L2342)
- def ValidTrialSubpoena (L2347)
- structure DocumentProductionSubpoena (L2351)
- def ValidDocumentProduction (L2364)
- structure AffidavitEvidenceException (L2374)
- def AffidavitEvidencePermitted (L2380)
- structure AudiovisualEvidenceApplication (L2384)
- def ValidAudiovisualEvidenceApplication (L2392)
- structure Rule38ThingProductionSubpoena (L2926)
- structure Rule38DocumentReturnEntitlement (L2952)
- structure Rule38CommissionApplication (L2961)
- def Rule38CommissionOrderAvailable (L2969)
- structure Rule38CommissionSubpoena (L2977)
- inductive Rule38CommissionExaminationMode (L2986)
- structure Rule38CommissionExamination (L2991)
- structure Rule38CommissionObjection (L3006)
- structure Rule38CommissionRecord (L3018)
- structure Rule38AudiovisualOrder (L3040)
- structure Rule38AudiovisualLinkDefinition (L3056)

- def ValidRule38ThingProduction (L2940)
- def ValidRule38DocumentReturnEntitlement (L2957)
- def ValidRule38CommissionOrder (L2973)
- def ValidRule38CommissionSubpoena (L2982)
- def ValidRule38CommissionExamination (L2997)
- def ValidRule38CommissionObjection (L3012)
- def ValidRule38CommissionRecord (L3029)
- def ValidRule38AudiovisualOrder (L3049)
- def ValidRule38AudiovisualLinkDefinition (L3062)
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

- structure JudicialCaseManagementDesignation (L2402)
- def SubjectToJudicialCaseManagement (L2407)
- structure TrialReadinessCertification (L2413)
- def ValidTrialReadinessCertification (L2421)
- structure CaseManagementConferencePreparation (L2430)
- def ValidCaseManagementConferencePreparation (L2437)
- structure CaseManagementJudicialSeparation (L2445)
- def ValidCaseManagementJudicialSeparation (L2449)
- structure CaseManagementComplianceLetter (L2455)
- def ValidCaseManagementComplianceLetter (L2462)
- def TrialMayProceedInJudiciallyManagedCase (L2470)
- structure CaseManagementDiscoveryDirection (L2474)
- def ValidCaseManagementDiscoveryDirection (L2478)
- structure CaseManagementConferenceNotice (L2483)
- def ValidCaseManagementConferenceNotice (L2490)
- structure CaseManagementConferenceMinute (L2498)
- def ValidCaseManagementConferenceMinute (L2506)
- structure CaseManagementDetailedIssuesStatement (L2515)
- def ValidCaseManagementDetailedIssuesStatement (L2520)
- structure CaseManagementPreTrialMeetingAgenda (L2525)
- def ValidCaseManagementPreTrialMeetingAgenda (L2537)
- structure CaseManagementConferenceJudgeEngagement (L2550)
- def ValidCaseManagementConferenceJudgeEngagement (L2557)
- structure CaseManagementConferenceDecision (L2565)
- def ValidCaseManagementConferenceDecision (L2580)
- structure CaseManagementRecordForTrial (L2590)
- def ValidCaseManagementRecordForTrial (L2598)
- structure CaseManagementFailureCosts (L2606)
- def ValidCaseManagementFailureCosts (L2610)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L2614)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L2620)
- def ValidHighCourtAppealLeave (L2626)
- structure HighCourtAppealNotice (L2631)
- def ValidHighCourtAppealNotice (L2638)
- structure HighCourtAppealSetDown (L2644)
- def ValidHighCourtAppealSetDown (L2653)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L2671)
- structure Rule49AppealSecurity (L2676)
- def ValidRule49AppealSecurity (L2684)
- theorem rule49_security_is_not_automatic (L2690)
- theorem rule49_security_requires_good_cause (L2697)
- theorem rule49_registrar_fixes_ordered_security_amount (L2704)
- structure Rule49RecordSecurityInteraction (L2714)
- def ValidRule49RecordSecurityInteraction (L2720)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2727)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2746)
- def ValidMagistratesCriminalAppealNotice (L2751)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2758)
- def ValidSupremeCourtCriminalAppealRecord (L2765)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2775)
- def ValidInterpleaderNotice (L2785)
- inductive Rule58SubjectMatter (L1768)
- structure Rule58StakeSecurity (L1774)
- def Rule58StakeSecurityCompliant (L1786)
- structure Rule58ClaimantResponse (L1800)
- def Rule58ClaimantResponseCompliant (L1810)
- structure Rule58CourtDirections (L1819)
- def Rule58CourtDirectionsCompliant (L1828)
- structure Rule58ActionStay (L1834)
- def Rule58ActionStayCompliant (L1839)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1844)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1851)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2797)
- def ValidLawChallengeJoinder (L2801)
- structure RulesBoardChallenge (L2805)
- def ValidRulesBoardChallenge (L2810)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2817)
- def ValidExecutionWritIssue (L2822)
- def CostsMayBeIncludedInExecutionProcess (L2825)
- structure MovableAttachment (L2829)
- def ValidMovableAttachment (L2839)
- structure MovableExecutionSale (L2846)
- def ValidMovableExecutionSale (L2855)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2866)
- def ValidCriminalFullCourtAppeal (L2877)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2891)
- def rule67FeeCents (L2898)
- theorem rule67_certificate_fee_is_two_rand (L2902)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2905)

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

**Declarations:** 20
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
- structure Rule57RegressionFixtures (L382)
- def rule57RegressionFixtures (L393)

### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act

**Declarations:** 9  
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)

- inductive CuratorOrderApplication (L711)
- structure OrganisedCrimeCuratorApplication (L718)
- def ValidOrganisedCrimeCuratorApplication (L730)
- structure OrganisedCrimeCuratorInterlocutoryApplication (L741)
- def ValidOrganisedCrimeCuratorInterlocutoryApplication (L745)
- structure OrganisedCrimeCuratorPowersConfirmation (L749)
- def ValidOrganisedCrimeCuratorPowersConfirmation (L755)
- structure OrganisedCrimeCuratorCourtDecision (L761)
- def ValidOrganisedCrimeCuratorCourtDecision (L772)

### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation

**Declarations:** 12  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- inductive SheriffTariffItem (L780)
- def sheriffTariffCents (L790)
- structure SheriffAccount (L798)
- def ValidSheriffAccount (L811)
- structure SheriffSeparateDocumentFee (L822)
- def ValidSheriffSeparateDocumentFee (L828)
- structure SheriffAttemptedServiceFee (L834)
- def ValidSheriffAttemptedServiceFee (L838)
- def sheriffTravelAllowanceCents (L843)
- def sheriffTravelAllowanceCentsForMetres (L846)
- structure UrgentSheriffInstruction (L849)
- def ValidUrgentSheriffInstruction (L856)

### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- structure IntermediaryCourtFee (L863)
- def ValidIntermediaryCourtFee (L869)
- structure IntermediaryTravelClaim (L874)
- def ValidIntermediaryTravelClaim (L887)
- structure IntermediarySubsistenceClaim (L897)
- def ValidIntermediarySubsistenceClaim (L911)

### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession

**Declarations:** 41  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- def rule68PercentOfCents (L926)
- def rule68ImmovableSaleCommissionCents (L929)
- def rule68MovableSaleCommissionCents (L940)
- def rule68MovablePaymentOnPresentationCommissionCents (L947)
- def rule68MovableWithdrawalAfterAttachmentCommissionCents (L952)
- def rule68MovablePaymentAfterAttachmentCommissionCents (L957)
- def rule68MoneyExecutionCommissionCents (L962)
- theorem rule68_immovable_sale_commission_has_R3000_minimum (L965)
- theorem rule68_immovable_sale_commission_has_R40000_cap (L968)
- theorem rule68_movable_sale_commission_has_R14444_cap (L971)
- theorem rule68_movable_payment_commission_has_R106_minimum (L974)
- theorem rule68_movable_payment_commission_has_R1032_cap (L977)
- structure SheriffTravelOrigin (L980)
- def ValidSheriffTravelOrigin (L987)
- structure SheriffSharedJourneyAllocation (L995)
- def ValidSheriffSharedJourneyAllocation (L1000)
- structure SheriffPostageCharge (L1006)
- def ValidSheriffPostageCharge (L1011)
- structure SheriffPossessionCharge (L1015)
- def ValidSheriffPossessionCharge (L1026)
- structure SheriffInventoryCharge (L1033)
- def ValidSheriffInventoryCharge (L1040)
- inductive Rule68ChargeUnit (L1049)
- structure Rule68FixedTariffEntry (L1065)
- def rule68FixedTariffCatalogue (L1072)
- theorem rule68_fixed_tariff_catalogue_has_fifty_one_entries (L1126)
- structure Rule68TariffBlankEntry (L1134)
- def rule68TariffBlankEntries (L1140)
- theorem rule68_tariff_blank_entries_are_source_confirmed (L1145)
- theorem rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs (L1149)
- theorem rule68_tariff_item_10_is_blank_in_both_substituted_tariffs (L1154)
- def rule68TariffSourceGaps (L1159)
- theorem rule68_tariff_source_gaps_are_empty (L1161)
- structure Rule68CriminalCourtAttendance (L1165)
- def ValidRule68CriminalCourtAttendance (L1169)
- structure Rule68InsuranceCharge (L1173)
- def ValidRule68InsuranceCharge (L1178)
- structure Rule68ThirdPartyMovableClaim (L1182)
- def ValidRule68ThirdPartyMovableClaim (L1188)
- structure Rule68BankCharge (L1194)
- def ValidRule68BankCharge (L1199)

### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff

**Declarations:** 6  
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)

- inductive PractitionerFeeScale (L1206)
- def practitionerFeePerQuarterHourCents (L1212)
- structure MultiplePractitionerFees (L1217)
- def ValidMultiplePractitionerFees (L1222)
- structure PractitionerReservationFee (L1227)
- def ValidPractitionerReservationFee (L1234)

### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs

**Declarations:** 18  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)

- def rule70CountableDays (L1249)
- structure TaxationNoticeAndObjection (L1252)
- def ValidTaxationNoticeAndObjection (L1265)
- structure TaxingMasterDecision (L1276)
- def ValidTaxingMasterDecision (L1293)
- def Rule70EffectivePageWordCount (L1306)
- def Rule70PageMeetsMinimumWordCount (L1309)
- theorem first_schedule_forms_are_exempt_from_rule70_page_minimum (L1314)
- structure Rule70MultipleAttorneyTaxation (L1320)
- def ValidRule70MultipleAttorneyTaxation (L1325)
- structure Rule70ContemptCostHearing (L1331)
- def ValidRule70ContemptCostHearing (L1336)
- theorem rule69_scale_A_is_R375_per_quarter (L1341)
- theorem rule69_scale_B_is_R750_per_quarter (L1344)
- theorem rule69_scale_C_is_R1125_per_quarter (L1347)
- theorem rule70_excluded_taxation_period_dates_are_not_counted (L1350)
- theorem sheriff_travel_distance_rounds_up_to_next_kilometre (L1354)
- theorem sheriff_travel_exact_kilometres_are_not_rounded_twice (L1358)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation

**Declarations:** 45  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)

- inductive Rule70TariffSection (L1370)
- inductive Rule70TariffUnit (L1374)
- structure Rule70TariffEntry (L1388)
- def rule70TariffCatalogue (L1398)
- structure Rule70TaxationJurisdiction (L1430)
- def ValidRule70TaxationJurisdiction (L1439)
- structure Rule70TaxationDocumentRequest (L1447)
- def ValidRule70TaxationDocumentRequest (L1451)
- structure Rule70WitnessPreparationFee (L1456)
- def ValidRule70WitnessPreparationFee (L1461)
- structure Rule70BillDraftingCertificate (L1465)
- def ValidRule70BillDraftingCertificate (L1471)
- structure Rule70BillDraftingTaxingDecision (L1478)
- def ValidRule70BillDraftingTaxingDecision (L1488)
- structure Rule70WastedCosts (L1498)
- def ValidRule70WastedCosts (L1505)
- structure Rule70TaxationMisbehaviour (L1512)
- def ValidRule70TaxationMisbehaviour (L1519)
- inductive Rule70HistoricalTariffRegime (L1538)
- def rule70HistoricalIncreasePercent (L1547)
- def rule70SectionIExcludedFromHistoricalIncrease (L1559)
- def rule70Uses1993Tariff (L1568)
- theorem rule70_1993_tariff_replaces_legacy_percentage_regimes (L1571)
- theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent (L1574)
- theorem rule70_1985_to_1989_increase_rate_is_unverified (L1577)
- theorem rule70_1985_to_1989_section_i_exclusion_is_unverified (L1580)
- theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift (L1583)
- theorem rule70_no_legacy_increase_before_september_1984 (L1586)
- theorem rule70_legacy_increase_after_1989_is_seventy_percent (L1589)
- theorem rule70_legacy_increase_after_1991_is_one_hundred_percent (L1592)
- def rule70BillDrawingPercentage (L1596)
- def rule70TaxationFirstTierPercentage (L1598)
- def rule70TaxationSecondTierPercentage (L1599)
- def rule70TaxationBalancePercentage (L1600)
- def rule70TaxationFirstThresholdCents (L1601)
- def rule70TaxationSecondThresholdCents (L1602)
- def rule70Rule67ACostOrderIncreasePercentage (L1604)
- theorem rule70_bill_drawing_percentage_is_eleven (L1606)
- theorem rule70_taxation_tiers_are_eleven_six_three (L1609)
- theorem rule70_taxation_tiers_each_cover_ten_thousand_rand (L1614)
- theorem rule70_tariff_catalogue_has_twenty_eight_entries (L1618)
- theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions (L1621)
- def rule70SectionAComplexitySensitiveItems (L1625)
- structure Rule70DiscretionaryFeeAssessment (L1628)
- def ValidRule70DiscretionaryFeeAssessment (L1636)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025

**Declarations:** 5  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)

- def updateRule70TariffEntry2025 (L1653)
- def rule70TariffCatalogueEffective2025 (L1684)
- theorem rule70_effective_2025_tariff_preserves_catalogue_size (L1687)
- theorem rule70_section_d_item4_is_a_deleted_historical_entry (L1697)
- theorem rule70_section_d_item4_is_not_source_omission (L1702)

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
- structure Rule54Form16BAlignment2026 (L335)
- def ValidRule54Form16BAlignment2026 (L355)
- def rule54Form16BAlignmentFixture (L382)
- theorem rule54_form16b_alignment_uses_all_catalogued_fields (L433)
- theorem rule54_form16b_alignment_requires_dpp_contact_supplement (L439)
- theorem rule54_form16b_alignment_requires_coordinator_contact_when_audiovisual_authorised (L445)

### lean/ScheduleFormCatalogue.lean — Department-hosted form currency audit

**Declarations:** 10  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive DepartmentPortalFormCurrency (L867)
- structure DepartmentPortalFormRecord (L876)
- def departmentPortalFormAudit (L884)
- theorem department_portal_form_audit_has_nineteen_records (L964)
- theorem department_portal_form_audit_has_no_duplicate_form_ids (L967)
- theorem department_portal_audit_has_fourteen_gazette_superseded_pdfs (L970)
- theorem department_portal_audit_marks_form_six_repealed (L974)
- theorem department_portal_audit_has_three_earlier_gazette_superseded_pdfs (L979)
- theorem department_portal_audit_has_no_unresolved_official_copies (L983)
- theorem department_portal_audit_identifies_current_form_twenty_one_version (L987)

### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage

**Declarations:** 5  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- def additionalScheduleTranscriptions (L1003)
- theorem additional_schedule_transcriptions_have_fourteen_entries (L1019)
- theorem additional_schedule_transcriptions_have_no_duplicate_ids (L1022)
- theorem additional_schedule_transcriptions_have_thirteen_first_schedule_forms (L1025)
- theorem additional_schedule_transcriptions_have_one_second_schedule_form (L1029)

### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue

**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive Form25ApplicationType (L1042)
- inductive Form25Field (L1048)
- def form25Fields (L1071)
- theorem form25_field_catalogue_has_twenty_entries (L1081)
- theorem form25_field_catalogue_has_no_duplicate_fields (L1084)
- def form25ApplicationTypes (L1087)
- theorem form25_has_three_alternative_application_types (L1090)
- theorem form25_application_types_have_no_duplicates (L1093)

### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set

**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- def form16BIdentifier (L1105)
- def transcribedActiveScheduleForms (L1108)
- def activeScheduleCatalogueForms (L1112)
- theorem transcribed_active_schedule_forms_have_thirty_eight_entries (L1121)
- theorem transcribed_active_schedule_forms_have_no_duplicate_ids (L1124)
- theorem transcribed_active_schedule_forms_match_active_catalogue (L1127)
- theorem active_first_schedule_catalogue_has_twenty_eight_entries (L1130)
- theorem active_second_schedule_catalogue_has_nine_entries (L1134)

### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice

**Declarations:** 6  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive Form27MediationPosition (L1146)
- structure Form27MediationNotice (L1151)
- def ValidForm27MediationNotice (L1159)
- theorem form27_mediation_notice_records_an_election (L1166)
- theorem form27_mediation_notice_requires_reasons (L1171)
- theorem form27_mediation_notice_requires_identified_party_and_case (L1177)

### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas

**Declarations:** 20  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)

- inductive Form1EdictalCitationField (L1191)
- def form1EdictalCitationFields (L1211)
- theorem form1_edictal_citation_has_seventeen_field_slots (L1217)
- theorem form1_edictal_citation_field_slots_are_unique (L1220)
- inductive Form2AExecutionApplicationField (L1223)
- def form2AExecutionApplicationFields (L1250)
- theorem form2a_execution_application_has_twenty_four_field_slots (L1261)
- theorem form2a_execution_application_field_slots_are_unique (L1264)
- def form2ARespondentAffidavitDeadlineDays (L1269)
- structure Form2ARespondentServiceDetails (L1274)
- def ValidForm2ARespondentServiceDetails (L1283)
- theorem form2a_service_address_must_be_within_25_kilometres (L1292)
- theorem form2a_email_is_required_when_available (L1298)
- theorem form2a_postal_or_facsimile_address_is_required_when_available (L1305)
- def form2ARespondentServiceDetailsWithoutOptionalChannels (L1312)
- theorem form2a_optional_contact_channels_need_not_be_invented (L1322)
- inductive Form3ProvisionalSentenceField (L1328)
- def form3ProvisionalSentenceFields (L1358)
- theorem form3_provisional_sentence_has_twenty_seven_field_slots (L1368)
- theorem form3_provisional_sentence_field_slots_are_unique (L1371)

### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories

**Declarations:** 49  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)

- inductive GNR3397RemainingFormField (L1383)
- def form7Fields (L1471)
- def form8Fields (L1477)
- def form11Fields (L1482)
- def form12Fields (L1488)
- def form13Fields (L1494)
- def form14Fields (L1499)
- def form15Fields (L1505)
- def form16Fields (L1510)
- def form18Fields (L1518)
- def form19Fields (L1525)
- def form20Fields (L1532)
- def form21Fields (L1539)
- def formAFields (L1552)
- def formBFields (L1559)
- def formCFields (L1566)
- def formEFields (L1573)
- def formFFields (L1578)
- def formHFields (L1585)
- def formIFields (L1591)
- def formJFields (L1597)
- theorem gnr3397_form7_fields_are_complete_and_unique (L1604)
- theorem gnr3397_form8_fields_are_complete_and_unique (L1606)
- theorem gnr3397_form11_fields_are_complete_and_unique (L1608)
- theorem gnr3397_form12_fields_are_complete_and_unique (L1610)
- theorem gnr3397_form13_fields_are_complete_and_unique (L1612)
- theorem gnr3397_form14_fields_are_complete_and_unique (L1614)
- theorem gnr3397_form15_fields_are_complete_and_unique (L1616)
- theorem gnr3397_form16_fields_are_complete_and_unique (L1618)
- theorem gnr3397_form18_fields_are_complete_and_unique (L1620)
- theorem gnr3397_form19_fields_are_complete_and_unique (L1622)
- theorem gnr3397_form20_fields_are_complete_and_unique (L1624)
- theorem gnr3397_form21_fields_are_complete_and_unique (L1626)
- theorem gnr3397_formA_fields_are_complete_and_unique (L1628)
- theorem gnr3397_formB_fields_are_complete_and_unique (L1630)
- theorem gnr3397_formC_fields_are_complete_and_unique (L1632)
- theorem gnr3397_formE_fields_are_complete_and_unique (L1634)
- theorem gnr3397_formF_fields_are_complete_and_unique (L1636)
- theorem gnr3397_formH_fields_are_complete_and_unique (L1638)
- theorem gnr3397_formI_fields_are_complete_and_unique (L1640)
- theorem gnr3397_formJ_fields_are_complete_and_unique (L1642)
- def form8NoticePeriodDays (L1647)
- theorem form8_notice_period_is_ten_days (L1648)
- def form12ProductionPeriodDays (L1650)
- theorem form12_rule35_5_production_period_is_fifteen_days (L1651)
- def form13NoticeToProducePeriodDays (L1654)
- theorem form13_notice_to_produce_period_is_five_days (L1655)
- def form21PurchaserDepositPercent (L1658)
- theorem form21_deposit_is_ten_percent (L1659)

### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set

**Declarations:** 41  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)

- inductive AdditionalScheduleFormField (L1670)
- def form2Fields (L1737)
- def form2AFields (L1742)
- def form2BFields (L1749)
- def form2CNoticeFields (L1755)
- def form2CAffidavitFields (L1761)
- def form9Fields (L1772)
- def form10Fields (L1779)
- def form16AFields (L1787)
- def form17Fields (L1794)
- def form20AFields (L1799)
- def form21AFields (L1805)
- def form26Fields (L1811)
- def formDFields (L1818)
- theorem additional_form2_fields_are_complete_and_unique (L1825)
- theorem additional_form2a_fields_are_complete_and_unique (L1827)
- theorem additional_form2b_fields_are_complete_and_unique (L1829)
- theorem additional_form2c_notice_fields_are_complete_and_unique (L1831)
- theorem additional_form2c_affidavit_fields_are_complete_and_unique (L1833)
- theorem additional_form9_fields_are_complete_and_unique (L1835)
- theorem additional_form10_fields_are_complete_and_unique (L1837)
- theorem additional_form16a_fields_are_complete_and_unique (L1839)
- theorem additional_form17_fields_are_complete_and_unique (L1841)
- theorem additional_form20a_fields_are_complete_and_unique (L1843)
- theorem additional_form21a_fields_are_complete_and_unique (L1845)
- theorem additional_form26_fields_are_complete_and_unique (L1847)
- theorem additional_formD_fields_are_complete_and_unique (L1849)
- def form2AResponseAffidavitDeadlineDays (L1852)
- theorem form2a_respondent_answer_affidavit_deadline_is_fifteen_days (L1853)
- def form16AProductionDeadlineDays (L1856)
- theorem form16a_document_production_deadline_is_ten_days (L1857)
- def form16APrivilegeNoticeDeadlineDays (L1860)
- theorem form16a_privilege_notice_deadline_is_five_days (L1861)
- def form17ReplyDeadlineDays (L1864)
- theorem form17_rule43_reply_deadline_is_ten_days (L1865)
- def form20AAmendedConditionsMinimumDays (L1868)
- theorem form20a_amended_sale_conditions_require_twenty_five_days (L1869)
- def form26InspectionPeriodDays (L1872)
- theorem form26_bill_inspection_period_is_ten_days (L1873)
- def form26OppositionPeriodAfterInspectionDays (L1876)
- theorem form26_opposition_period_after_inspection_is_ten_days (L1877)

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

- def rule6FiveCourtDayDeadlineSpecification (L13756)
- def rule6NoAnswerSetDownApplicationExpiry (L13760)
- def rule6AfterReplySetDownApplicationExpiry (L13765)
- def rule6NoReplySetDownApplicationExpiry (L13770)
- def rule6QuestionOfLawSetDownApplicationExpiry (L13775)
- def rule6AllocatedDateNoticeExpiry (L13780)
- def rule6FiveDayDeadlineSatisfied (L13785)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L13792)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L13797)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L13802)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L13807)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L13812)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L13817)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L13822)
- theorem rule6_after_reply_accepts_fifth_court_day (L13827)
- theorem rule6_after_reply_rejects_sixth_court_day (L13832)
- theorem rule6_no_reply_accepts_fifth_court_day (L13837)
- theorem rule6_no_reply_rejects_sixth_court_day (L13842)
- theorem rule6_question_of_law_accepts_fifth_court_day (L13847)
- theorem rule6_question_of_law_rejects_sixth_court_day (L13852)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L13857)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L13862)


### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment

**Declarations:** 3  
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)

- structure HistoricalRule68TariffAmendment (L1715)
- def gnR8101986Rule68Item3a (L1724)
- theorem gn_r810_1986_rule68_item3a_rate_substitution (L1732)


## Historical Rule 70(10) percentage amendment — GN R.2164/1987

- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.


### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment

**Declarations:** 3  
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)

- structure HistoricalRule70PercentageAmendment (L1747)
- def gnR21641987Rule70Subrule10 (L1755)
- theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i (L1762)


### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess

**Declarations:** 31  
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)

- structure Rule2CourtSittings (L13885)
- def ValidRule2CourtSittings (L13912)
- theorem rule2_terms_notice_requires_publication_and_posting (L13937)
- theorem rule2_non_court_start_moves_to_next_court_day (L13945)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L13953)
- theorem rule2_recess_preserves_minimum_judicial_availability (L13961)
- theorem rule2_other_time_direction_requires_threshold (L13973)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L13981)
- def Rule2MayDirectAtOtherTime (L13995)
- def Rule2MayDirectAtOtherTimeDuringRecess (L14000)
- def Rule2MayDirectAtOtherPlace (L14004)
- theorem rule2_other_time_threshold_confers_discretionary_power (L14010)
- theorem rule2_directed_business_requires_sitting_and_discharge (L14015)
- theorem rule2_recess_is_within_alternative_time_discretion (L14024)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L14031)
- def rule2AllConditionsWitness (L14041)
- theorem rule2_all_conditions_positive_witness_is_valid (L14065)
- def rule2AdjustedTermBoundaryWitness (L14071)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L14078)
- def rule2StartWithoutForwardAdjustmentWitness (L14082)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L14086)
- def rule2EndWithoutBackwardAdjustmentWitness (L14091)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L14095)
- def rule2RecessWithoutJudgeAvailabilityWitness (L14100)
- theorem rule2_rejects_recess_without_available_judge (L14104)
- def rule2OtherTimeWithoutThresholdWitness (L14109)
- theorem rule2_rejects_other_time_direction_without_threshold (L14113)
- def rule2OtherPlaceWithoutSection6_7Witness (L14118)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L14122)
- def rule2NonRecessIntervalWitness (L14127)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L14131)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5870)
- inductive Rule3Transaction (L5877)
- structure Rule3RegistryAccess (L5884)
- def Rule3OrdinaryOfficeHours (L5891)
- def Rule3RestrictedFilingHours (L5895)
- def Rule3IsRestrictedTransaction (L5899)
- def Rule3OrdinarilyOpen (L5902)
- def Rule3MayAcceptAtAnyTime (L5909)
- def Rule3MustAcceptByJudicialDirection (L5912)
- def Rule3PermittedAccess (L5915)
- theorem rule3_saturday_is_not_ordinary_office_day (L5918)
- theorem rule3_sunday_is_not_ordinary_office_day (L5923)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5928)
- theorem rule3_process_filing_closes_at_15h (L5933)
- theorem rule3_judicial_direction_requires_acceptance (L5944)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5949)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5956)
- def Rule5InstitutingServicePermitted (L5961)
- structure Rule5LeaveApplication (L5965)
- def Rule5ValidLeaveApplication (L5974)
- structure Rule5LeaveOrder (L5981)
- def Rule5ValidPublicationOrder (L5989)
- structure Rule5NonInstitutingDocumentRequest (L5995)
- def Rule5ValidNonInstitutingLeaveRoute (L6003)
- theorem rule5_instituting_process_outside_republic_requires_leave (L6010)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L6019)
- theorem rule5_publication_requires_form1_approval_and_signature (L6026)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L6034)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L6046)
- def Rule10ACompliantChallenge (L6054)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L6062)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L6068)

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

- inductive Rule4ServiceMethod (L6153)
- structure Rule4ServiceFacts (L6171)
- def Rule4ValidServiceMethod (L6192)
- theorem rule4_residence_service_requires_adult_in_charge (L6225)
- theorem rule4_employment_service_requires_adult_in_authority (L6232)
- theorem rule4_domicilium_left_only_when_no_person_present (L6239)
- theorem rule4_company_affixing_requires_no_willing_employee (L6246)
- theorem rule4_written_agent_requires_written_authority (L6253)
- theorem rule4_joint_representatives_each_must_be_served (L6260)
- inductive Rule4ServiceDocumentKind (L6495)
- inductive Rule4Day (L6502)
- structure Rule4ServiceTiming (L6507)
- def Rule4SundayServicePermitted (L6513)
- def Rule4TimingCompliant (L6518)
- theorem rule4_sunday_civil_process_requires_direction (L6522)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6533)
- structure Rule4ExplanationAndReturn (L6539)
- def Rule4ExplanationDutySatisfied (L6543)
- theorem rule4_service_requires_explanation_and_record (L6547)
- structure Rule4AlternativeDirections (L6553)
- def Rule4AlternativeDirectionValid (L6560)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L6567)
- inductive Rule4ServiceProof (L6573)
- structure Rule4ProofFacts (L6579)
- def Rule4ProofOfServiceValid (L6587)
- theorem rule4_sheriff_service_proved_by_return (L6595)
- theorem rule4_non_sheriff_service_requires_affidavit (L6602)
- structure Rule4InitiatingApplicationAttorneyService (L6270)
- def Rule4AttorneyOfRecordServicePermitted (L6275)
- inductive Rule4ListedForeignServiceCountry (L6281)
- structure Rule4ForeignServiceAuthority (L6296)
- def Rule4ForeignServiceAuthorityCompliant (L6312)
- structure Rule4ForeignServiceTransmission (L6328)
- def Rule4ForeignServiceTransmissionCompliant (L6337)
- structure Rule4ForeignServiceProof (L6347)
- def Rule4ForeignServiceProofCompliant (L6359)
- structure Rule4IncomingForeignServiceRequest (L6371)
- def Rule4IncomingForeignServiceRequestCompliant (L6386)
- structure Rule4ServiceProofFilingAndStateService (L6403)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6417)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6431)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6439)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6446)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6453)
- structure Rule4DomesticServiceReturnDetails (L6463)
- def Rule4DomesticServiceReturnDetailsCompliant (L6467)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6480)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 19  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6768)
- inductive Rule17SummonsForm (L6773)
- def Rule17RequiredSummonsForm (L6778)
- structure Rule17SummonsParticulars (L6783)
- def Rule17SummonsFormCompliant (L6789)
- theorem rule17_liquidated_demand_uses_form9 (L6795)
- theorem rule17_other_claim_uses_form10_with_particulars (L6803)
- structure Rule17SummonsAddressFacts (L6817)
- def Rule17SummonsAddressCompliant (L6832)
- structure Rule17ElectronicServiceElection (L6889)
- def Rule17ElectronicExchangePermitted (L6900)
- theorem rule17_alternative_service_election_requires_specified_method (L6914)
- structure Rule17SummonsPartyDetails (L6844)
- def ValidRule17SummonsPartyDetails (L6861)
- theorem rule17_defendant_representative_capacity_must_be_stated (L6877)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L6883)
- def Rule17CourtConsentNormativeForce (L6909)
- theorem rule17_court_consent_power_is_discretionary (L6911)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L6920)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6935)
- def Rule18SignatureCompliant (L6979)
- def Rule18GeneralPleadingCompliant (L6985)
- def Rule18ContractParticularsCompliant (L6996)
- def Rule18DivorceParticularsCompliant (L7001)
- def Rule18DamagesParticularsCompliant (L7007)
- def Rule18ImpliedTermCircumstancesRequired (L7020)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L7022)
- def Rule18NonComplianceIsIrregularStep (L7026)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L7032)
- theorem rule18_written_contract_requires_copy (L7038)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L7045)
- theorem rule18_death_claim_requires_birth_dates (L7057)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L7063)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 14  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L7075)
- def Rule11CourtMayDirectFurtherProcedure (L7088)
- def Rule11CourtMayGiveSingleJudgment (L7091)
- def Rule11FurtherProcedureDirectionValid (L7094)
- def Rule11SingleJudgmentValid (L7098)
- def Rule11FurtherProcedureNormativeForce (L7102)
- def Rule11SingleJudgmentNormativeForce (L7103)
- theorem rule11_further_procedure_power_is_discretionary (L7105)
- theorem rule11_single_judgment_power_is_discretionary (L7108)
- theorem rule11_further_procedure_direction_requires_consolidation (L7111)
- theorem rule11_single_judgment_requires_consolidation (L7117)
- def Rule11ValidConsolidation (L7123)
- theorem rule11_consolidation_requires_notice_and_party_application (L7131)
- theorem rule11_consolidated_actions_proceed_as_one (L7136)

**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L7277)
- structure Rule14EntityProceedingFacts (L7283)
- def Rule14EntityMaySueOrBeSued (L7311)
- def Rule14PartnerParticularsCompliant (L7314)
- def Rule14PartnerNamingCompliant (L7321)
- def Rule14DeemedPartyCompliant (L7326)
- def Rule14StatusDisputeRoute (L7329)
- def Rule14AssociationParticularsCompliant (L7332)
- def Rule14PartnerExecutionSequence (L7338)
- def Rule14DissolutionContinuation (L7343)
- theorem rule14_partner_particulars_due_within_ten_days (L7347)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L7355)
- theorem rule14_dissolution_does_not_terminate_proceedings (L7363)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L7375)
- def Rule20DeclarationRequired (L7388)
- def Rule20DeclarationCompliant (L7393)
- theorem rule20_declaration_due_within_fifteen_days (L7401)
- structure Rule21FurtherParticulars (L7407)
- def Rule21RequestPermitted (L7420)
- def Rule21ReplyCompliant (L7424)
- def Rule21CourtApplicationAvailable (L7429)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L7433)
- theorem rule21_reply_due_within_ten_days (L7439)
- structure Rule22PleaFacts (L7445)
- def Rule22PleaDue (L7462)
- def Rule22PleaContentCompliant (L7468)
- def Rule22ReconventionPostponement (L7476)
- def Rule22UnansweredAllegationsDeemedAdmitted (L7480)
- theorem rule22_plea_requires_material_facts_and_responses (L7483)
- structure Rule23ExceptionOrStrikeOut (L7490)
- def Rule23ExceptionGround (L7507)
- def Rule23VaguenessNoticeCompliant (L7510)
- def Rule23ExceptionTimingCompliant (L7515)
- def Rule23ExceptionCompliant (L7521)
- def Rule23StrikeOutCompliant (L7526)
- theorem rule23_vague_exception_requires_prior_opportunity (L7534)
- theorem rule23_strike_out_requires_prejudice (L7541)
- structure Rule24ReconventionClaim (L7546)
- def Rule24DeliveryPermitted (L7558)
- def Rule24ReconventionCompliant (L7562)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L7569)
- theorem rule24_joining_other_persons_requires_leave (L7574)
- structure Rule25ReplicationSequence (L7580)
- def Rule25InitialResponseCompliant (L7594)
- def Rule25FurtherPleadingCompliant (L7600)
- def Rule25BareJoinderNeedsNoReplication (L7607)
- def Rule25IssueJoinedAndPleadingsClosed (L7610)
- theorem rule25_bare_joinder_does_not_require_replication (L7613)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L7619)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L7753)
- def Rule26AutomaticBar (L7764)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L7775)
- theorem rule26_other_pleading_requires_notice_before_bar (L7783)
- structure Rule27ExtensionApplication (L7792)
- def Rule27TimeReliefPermitted (L7805)
- def Rule27LateExtensionPermitted (L7808)
- def Rule27CondonationPermitted (L7811)
- def Rule27RuleNisiRevivalPermitted (L7814)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L7818)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L7823)
- structure Rule28AmendmentProcedure (L7828)
- def Rule28NoticeCompliant (L7846)
- def Rule28ObjectionCompliant (L7850)
- def Rule28UnopposedAmendmentPermitted (L7856)
- def Rule28CourtAuthorisedAmendmentCompliant (L7860)
- def Rule28ConsequentialAdjustmentCompliant (L7865)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L7869)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L7875)
- structure Rule29PleadingsClosureFacts (L7881)
- def Rule29PleadingsClosed (L7895)
- def Rule29TrialNoticeCompliant (L7902)
- def Rule29WrittenAgreementClosureCompliant (L7909)
- theorem rule29_written_closure_agreement_must_be_filed (L7914)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7920)
- structure Rule30IrregularProceedingRemedy (L7928)
- def Rule30ApplicationAdmissible (L7943)
- def Rule30CourtRemedy (L7952)
- def Rule30FurtherStepProhibited (L7956)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7961)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L8040)
- def Rule31ConfessionPermitted (L8049)
- def Rule31ConfessionJudgmentApplication (L8055)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L8060)
- structure Rule31DefaultJudgmentFacts (L8067)
- def Rule31NonLiquidatedDefaultRoute (L8080)
- def Rule31DefaultHearingNoticeCompliant (L8086)
- def Rule31RescissionWithinTwentyDays (L8090)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L8094)
- theorem rule31_default_rescission_window_is_twenty_days (L8100)
- structure Rule31RegistrarDefaultJudgment (L8105)
- def Rule31RegistrarRouteCompliant (L8118)
- def Rule31RegistrarReconsiderationCompliant (L8126)
- structure Rule31PaidJudgmentRescission (L8132)
- def Rule31PaidRescissionCompliant (L8142)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L8149)
- inductive Rule32EligibleClaim (L8157)
- structure Rule32SummaryJudgmentApplication (L8164)
- def Rule32ApplicationCompliant (L8176)
- structure Rule32DefenceToSummaryJudgment (L8187)
- def Rule32DefenceEstablished (L8196)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L8205)
- theorem rule32_bona_fide_defence_requires_full_particulars (L8211)
- structure Rule33SpecialCase (L8223)
- def Rule33SpecialCaseCompliant (L8237)
- structure Rule33SeparateQuestion (L8246)
- def Rule33SeparateQuestionPermitted (L8255)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L8259)
- structure Rule34OfferOrTender (L8267)
- def Rule34OfferValid (L8289)
- def Rule34AcceptanceTimelyOrAuthorised (L8299)
- def Rule34DefaultEnforcementAvailable (L8304)
- def Rule34WithoutPrejudiceConfidentiality (L8309)
- def Rule34CostsReconsiderationWindow (L8313)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L8317)
- theorem rule34_default_enforcement_requires_five_day_notice (L8327)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L8338)
- def Rule34AApplicationPermitted (L8359)
- def Rule34AApplicationEvidenceCompliant (L8365)
- def Rule34AInterimPaymentOrderPermitted (L8369)
- def Rule34AConfidentialityAndWithdrawal (L8377)
- def Rule34AFinalAdjustmentPermitted (L8381)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L8384)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L8389)
- theorem rule34a_withdrawal_requires_court_consent (L8396)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L8596)
- def Rule38WitnessSubpoenaCompliant (L8619)
- def Rule38DocumentProductionCompliant (L8624)
- def Rule38ThingProductionCompliant (L8636)
- structure Rule38AffidavitEvidence (L8649)
- def Rule38AffidavitEvidencePermitted (L8656)
- structure Rule38CommissionEvidence (L8660)
- def Rule38CommissionOrderPermitted (L8674)
- def Rule38CommissionRecordCompliant (L8678)
- structure Rule38AudiovisualEvidence (L8686)
- def Rule38AudiovisualOrderCompliant (L8696)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L8702)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L8709)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L8719)
- def Rule40ApplicationEligible (L8743)
- def Rule40ContinuationApplicationCompliant (L8747)
- def Rule40FinancialQualificationCompliant (L8752)
- def Rule40PractitionerAppointmentCompliant (L8757)
- def Rule40FreeProcessAndControl (L8762)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L8769)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L8774)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L8785)
- def Rule41WithdrawalPermitted (L8797)
- def Rule41WithdrawalCostsEffect (L8802)
- structure Rule41AbandonmentFacts (L8809)
- def Rule41AbandonmentCompliant (L8821)
- structure Rule41SettlementPerformance (L8832)
- def Rule41SettlementNotificationDuty (L8843)
- def Rule41SettlementJudgmentApplication (L8847)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L8854)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L8865)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 28
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L8875)
- def Rule42GroundForRelief (L8886)
- def Rule42ApplicationAndNoticeCompliant (L8895)
- theorem rule42_ambiguous_order_variation_limited_to_error (L8901)
- theorem rule42_party_application_requires_notice_to_affected_interests (L8907)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L8913)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L8918)
- structure Rule43DispositiveOrder (L9112)
- def Rule43DispositiveOrderCompliant (L9117)
- structure Rule43MatrimonialInterimRelief (L9013)
- def Rule43ReliefWithinScope (L9046)
- def Rule43ApplicationCompliant (L9052)
- def Rule43RespondentReplyCompliant (L9062)
- def Rule43DefaultBar (L9066)
- def Rule43HearingCompliant (L9069)
- def Rule43CourtDiscretionAvailable (L9077)
- def Rule43VariationPermitted (L9083)
- theorem rule43_respondent_reply_due_within_ten_days (L9089)
- theorem rule43_material_change_allows_variation (L9094)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L9102)
- structure Rule44DivorceServiceAndContinuation (L9139)
- def Rule44ServiceCompliant (L9147)
- def Rule44ContinuationEligible (L9154)
- def Rule44PostponedUndefendedProceedingMayContinue (L9160)
- theorem rule44_continuation_requires_undefended_postponed_claim (L9164)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L9169)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L9178)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L9184)

**Proof boundary:** models Rule 42's three grounds, including the separate absence-of-affected-party condition in paragraph (a), conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, registrar/notice duties, discretionary evidence/disposition and variation powers, plus a distinct Rule 43(5) requirement that any non-dismissal order ensure a just and expeditious decision; and Rule 44 personal service, the undefended/postponed eligibility gate, permissive continuation before another court and non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 further evidence/costs edges, Rule 44 service exceptions/full divorce procedure and full amendment/source proof remain open.

### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property

**Declarations:** 30
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).

- structure Rule46ImmovableExecution (L9506)
- def Rule46WritMayIssue (L9581)
- def Rule46WritContentCompliant (L9586)
- def Rule46PreferentSaleGate (L9602)
- def Rule46SaleNoticeAndTimingCompliant (L9619)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L9636)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L9643)
- def Rule46ConditionsOfSaleCompliant (L9650)
- def Rule46ConditionsModificationRouteCompliant (L9663)
- def Rule46DistributionCompliant (L9671)
- theorem rule46_writ_requires_movable_return_or_special_executability (L9681)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L9688)
- structure Rule46SheriffSaleAdministration (L9701)
- def Rule46SheriffSaleAdministrationCompliant (L9719)
- structure Rule46PurchaserDefaultAndEviction (L9736)
- def Rule46PurchaserDefaultCompliant (L9751)
- structure Rule46DistributionReview (L9766)
- def Rule46DistributionReviewCompliant (L9784)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L9801)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L9808)

- structure Rule46SheriffEntryForImprovements (L20078)
- def Rule46SheriffEntryCompliant (L20085)
- structure Rule46SaleVenueAuthority (L20125)
- def Rule46SaleVenueAuthorityCompliant (L20132)
- structure Rule46ConditionsAmendmentSubmission (L20162)
- def Rule46ConditionsAmendmentSubmissionCompliant (L20168)
- structure Rule46TransferEffect (L20195)
- def Rule46TransferEffectCompliant (L20202)
- structure Rule46PlanInspectionNotice (L20232)
- def Rule46PlanInspectionNoticeCompliant (L20241)
**Proof boundary:** models the writ gateway, identifiers, attachment/service, sheriff inspection/locksmith threshold, preferent-creditor/reserve-price gate, 45-day sale/special leave, sheriff notices, sale notice content/publication, CPA auction, Form 21 staged conditions, written further/amended conditions to sheriff at least 25 days before sale, conditions modification, sale venue/first-attaching sheriff/good-cause route subject to Rule 46(8)(d), purchaser default/loss report/eviction, transfer against payment and performance with sheriff acts legally effective as if owner, and distribution-plan preparation/notice/inspection at both sheriff and registrar offices with the written-concurrence alternative. Rule 46 remains partial pending full Rule 46A integration, unchanged subrules, detailed preference arithmetic, remaining sale and remedy exceptions, source-version proof and independent review.

### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property

**Declarations:** 28
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).

- def Rule46AttachmentCompliant (L9591)
- structure Rule46AResidentialExecution (L9865)
- def Rule46AApplicationCompliant (L9945)
- def Rule46APrimaryResidenceOrderPermitted (L9953)
- def Rule46ARespondentAndHearingCompliant (L9963)
- def Rule46AEvidenceCompliant (L9989)
- def Rule46AReservePriceAndAuctionReview (L10000)
- def Rule46ACourtPowers (L10026)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L10038)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L10050)

- structure Rule46AApplicantNoticeContent (L19893)
- def Rule46AApplicantNoticeContentCompliant (L19903)
- structure Rule46AAdditionalServiceDirection (L19946)
- def Rule46AAdditionalServiceDirectionCompliant (L19952)
- structure Rule46AHighestBidSaleAfterReserveFailure (L19979)
- def Rule46AHighestBidSaleAfterReserveFailureCompliant (L19987)
- structure Rule46AConditionsOfSaleDirection (L20031)
- def Rule46AConditionsOfSaleDirectionCompliant (L20037)
**Proof boundary:** models primary-residence identification, alternative means and court-order-before-writ gate; Form 2A, affected-party notice and personal service/authorised alternative; notice content including hearing date, appearance and 10-day affidavit instructions, applicant/respondent address and email/postal/fax requirements; respondent opposition/submission alternatives and affidavit contents; set-down timing; supporting valuation/encumbrance documents and court-called documents; court powers and good-cause condonation; reserve-price factors, five-day sheriff report, mandatory reconsideration and conditional highest-bid sale; additional-party service direction and court-initiated/affected-party conditions-of-sale power. Rule 46A remains partial pending full clause-level adversarial tests, integration with Rule 46(5)(a) entities and execution-sale procedure, source-version proof and independent review.

- def Rule46ARespondentResponseCompliant (L9972)
- def Rule46ACondonationPermitted (L10020)
### lean/RuleSpecificModels.lean — Rule 47 — security for costs

**Declarations:** 12
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).

- structure Rule47SecurityForCosts (L10068)
- def Rule47DemandCompliant (L10092)
- def Rule47CourtApplicationAvailable (L10100)
- def Rule47CourtDefaultRemedyAvailable (L10108)
- def Rule47SecurityFormCompliant (L10112)
- def Rule47RegistrarAmountDecisionFinal (L10117)
- def Rule47RegistrarIncreaseAvailable (L10124)
- theorem rule47_security_demand_requires_grounds_and_amount (L10130)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L10136)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L10145)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L10152)

- def rule47SecurityDefault (L20278)
**Proof boundary:** models entitlement/desire and prompt demand notice with grounds and amount; final registrar amount determination where only the amount is contested; optional on-notice court application/stay route after contested liability or 10-day non-furnishing; discretionary default remedies only after a reasonable time; registrar-directed form/amount/manner unless court or parties direct otherwise; and increase on beneficiary application, notice and insufficiency with final decision. A reusable false-state fixture and positive/negative regression matrix now exercise each branch. Rule 47A remains a separate model for the legal-aid exemption. Entitlement categories, reasonable-time boundaries, costs consequences and complete source-version proof remain open.

### lean/RuleSpecificModels.lean — Rule 48 — review of taxation

**Declarations:** 14
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).

- structure Rule48TaxationReview (L10161)
- def Rule48ReviewNoticeCompliant (L10202)
- def Rule48TaxingMasterCaseCompliant (L10214)
- def Rule48SubmissionsSequenceCompliant (L10222)
- theorem rule48_optional_submission_route_does_not_force_a_report (L10236)
- def Rule48FurtherInformationCompliant (L10244)
- def Rule48JudicialPowersAvailable (L10253)
- def Rule48CostsDiscretionAvailable (L10259)
- theorem rule48_review_notice_due_within_fifteen_days (L10263)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L10268)
- theorem rule48_stated_case_records_any_finding_of_fact (L10274)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L10280)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L10290)

- def rule48TaxationDefault (L20416)
**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. An integrated false-state fixture and positive/negative regression matrix exercises notice, R100, optional submissions, new-ground limits, further information and judicial/cost powers. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment

**Declarations:** 59
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).

- structure Rule45ExecutionWrit (L10305)
- def Rule45WritIssueCompliant (L10335)
- def Rule45CostsDistributionCompliant (L10342)
- def Rule45MovableAttachmentCompliant (L10348)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L10365)
- def Rule45ThirdPartyClaimRetentionRequired (L10374)
- def Rule45SheriffReturnCompliant (L10378)
- structure Rule45MovableSale (L10381)
- def Rule45MovableSaleCompliant (L10397)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L10410)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L10417)
- structure Rule45IncorporealAttachment (L10439)
- def Rule45IncorporealAttachmentComplete (L10453)
- structure Rule45ThirdPartyInterestAttachment (L10462)
- def Rule45ThirdPartyInterestAttachmentComplete (L10469)
- def Rule45ThirdPartyInterestInspectionPower (L10477)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L10482)
- structure Rule45GarnisheeAttachment (L10489)
- def Rule45GarnisheeAttachmentPermitted (L10518)
- def Rule45GarnisheeReceiptEffect (L10523)
- def Rule45GarnisheeDefaultNoticeRequired (L10527)
- def Rule45GarnisheeShowCauseAvailable (L10530)
- def Rule45GarnisheeUncontestedExecutionPower (L10535)
- def Rule45GarnisheePartDisputeRemedy (L10540)
- def Rule45GarnisheeNoAdmissionRemedy (L10544)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L10548)
- def Rule45GarnisheeAlternativeDispositionPower (L10553)
- def Rule45GarnisheeSafeguards (L10558)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L10562)
- theorem rule45_garnishee_default_requires_sheriff_notification (L10568)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L10575)
- structure Rule45SecurityUndertaking (L10585)
- def Rule45SecurityUndertakingCompliant (L10594)
- structure Rule45CustodyAndStorage (L10601)
- def Rule45CustodyAndStorageCompliant (L10609)
- structure Rule45MovableDistribution (L10617)
- def Rule45MovableDistributionCompliant (L10635)
- def Rule45IncorporealInspectionPower (L10653)
- structure Rule45LienAttachment (L10657)
- def Rule45LienAttachmentComplete (L10664)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L10669)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L10676)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L10682)
- def Rule45ThirdPartyRightsCompliant (L10689)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L10695)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L10701)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L10708)

- structure Rule45UntaxedCostsException (L19694)
- def Rule45UntaxedCostsExceptionCompliant (L19702)
- structure Rule45GarnisheeDisproportionateCostChoice (L19738)
- def Rule45GarnisheeDisproportionateCostChoiceCompliant (L19746)
- structure Rule45IncorporealPriorApplication (L19780)
- def Rule45IncorporealAttachmentMayProceedWithoutPriorApplication (L19784)
- structure Rule45UndertakingProductionDuty (L19806)
- def Rule45UndertakingProductionCompliant (L19811)
- structure Rule45LienInspection (L19835)
- def Rule45LienInspectionPower (L19840)
- structure Rule45GarnisheeShowCauseRight (L19857)
- def Rule45GarnisheeShowCauseRightCompliant (L19862)
**Proof boundary:** models writ/costs alternatives and distribution exclusion, including the specified untaxed-cost exception; sheriff location, satisfaction demand, property-pointing/search sequence, inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 surety/custody and the conditional duty to produce property unless attachment is legally removed; ordinary/perishable sale split and inter-sheriff notices; incorporeal, pledged/leased/conditional-sale interest and lien attachment, including no-prior-application and warrant-exhibition inspection powers; garnishee attachment, receipt, default notification, creditor show-cause right, contested/uncontested remedies, court-cost discretion and disproportionate-cost comparison/alternative powers; distribution, prior hypothec, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, complete source-version proof, sale-timing tension and independent practitioner review remain open. Rule 45(12)(h)–(k) are marked repealed in the supplied text; no reconstruction.

### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders

**Declarations:** 3  
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).

- structure Rule45ASuspension (L10861)
- def Rule45ASuspensionPermitted (L10868)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L10872)

**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L10922)
- def Rule1AEJusticeApplies (L10926)
- theorem rule1a_ejustice_applies_only_where_operational (L10929)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L10936)
- def Rule30AQualifyingDefault (L10948)
- def Rule30ANoticeAndApplicationPermitted (L10953)
- def Rule30ACourtRemedies (L10959)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L10963)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 19
**Rule/source references:** [Rules 59–61, supplied Uniform Rules transcription lines 5735–5810](../Uniform-Rules-of-Court.md#L5735-L5810).

- structure Rule59SwornTranslatorAdmission (L10972)
- def Rule59AdmissionCompliant (L10989)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L11005)
- theorem rule59_cross_division_recognition_requires_scope_and_registrar_notification (L11015)
- structure Rule60DocumentTranslation (L11097)
- def Rule60SwornTranslationRequired (L11108)
- def Rule60TranslationCompliant (L11111)
- def Rule60AlternativeTranslationPermitted (L11115)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L11122)
- structure Rule61InterpreterUse (L11129)
- def Rule61InterpreterRequired (L11141)
- def Rule61CompetenceInquiryPower (L11148)
- def Rule61CompetenceInquiryLawful (L11152)
- def Rule61InterpretationCostsCompliant (L11156)
- theorem rule61_reasonable_request_does_not_compel_inquiry (L11165)
- theorem rule61_inquiry_without_rule61_2_trigger_is_not_authorised (L11183)
- theorem rule61_interpreter_must_be_competent_and_sworn (L11193)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L11200)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L11210)
- def Rule49Pre2026LeaveApplicationCompliant (L11238)
- def Rule49Pre2026AppealNoticeCompliant (L11244)
- def Rule49Pre2026CrossAppealCompliant (L11248)
- def Rule49Pre2026NoticeParticularsCompliant (L11251)
- def Rule49Pre2026SetDownAndLapseCompliant (L11254)
- def Rule49Pre2026RecordAndHearingCompliant (L11259)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L11268)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L11277)
- structure Rule49ACriminalFullCourtAppealPre2026 (L11284)
- def Rule49APre2026CriminalAppealCompliant (L11299)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L11310)
- structure Rule50MagistratesCivilAppealPre2026 (L11317)
- def Rule50Pre2026AppealProsecutionCompliant (L11336)
- def Rule50Pre2026SetDownCompliant (L11343)
- def Rule50Pre2026RecordCompliant (L11350)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L11354)
- structure Rule51MagistratesCriminalAppealPre2026 (L11364)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L11384)
- def Rule51Pre2026RecordResponsibilityCompliant (L11391)
- def Rule51Pre2026Section309CNoticeCompliant (L11397)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L11403)
- theorem rule51_pre2026_record_responsibility_is_representation_sensitive (L11424)
- theorem rule51_pre2026_setdown_requires_judge_president_day_and_notice (L11414)
- structure Rule52SupremeCourtAppealRecordPre2026 (L11433)
- def Rule52Pre2026RecordTransmissionCompliant (L11445)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L11455)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 39  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L11473)
- def Rule55SummonsProcessCompliant (L11518)
- def Rule55ArrestProcessCompliant (L11526)
- def Rule55UnpaidFineExecutionCompliant (L11542)
- inductive Rule55SummonsIssuer (L11466)
- def Rule55SummonsIssuerAuthorised (L11505)
- def Rule55ProcessDateSignatureAndDirectionCompliant (L11512)
- def Rule55WarrantListTransmissionCompliant (L11532)
- def Rule55ProvincialExecutionProcessMayIssue (L11536)
- def Rule55FineReturnCompliant (L11545)
- def Rule55MultiDistrictClerkDutiesCompliant (L11558)
- structure Rule56CriminalServiceAndEvidence (L11563)
- def Rule56PoliceServicePermitted (L11570)
- def Rule56Rule39EvidenceProvisionsApply (L11574)
- structure Rule57CuratorshipApplication (L11577)
- def Rule57InitialApplicationCompliant (L11627)
- def Rule57SupportingEvidenceCompliant (L11634)
- def Rule57CuratorBonisExtensionCompliant (L11666)
- theorem rule57_subrule13_applies_subrules_one_to_eleven_mutatis_mutandis (L11670)
- def Rule57CuratorAndMasterReportsCompliant (L11650)
- def Rule57ReleaseApplicationCompliant (L11660)
- structure Rule57APOCAApplication (L11906)
- def Rule57APOCAApplicationCompliant (L11922)
- def Rule57AInterlocutoryApplicationCompliant (L11931)
- structure Rule58Interpleader (L11934)
- def Rule58InterpleaderNoticePower (L11977)
- def Rule58ExecutionInterpleaderRolesCompliant (L11982)
- def Rule58ClaimantServiceDetailsCompliant (L12009)
- def Rule58SubjectMatterSecured (L11988)
- def Rule58NoticeAndAffidavitCompliant (L12000)
- def Rule58ClaimantDefaultRemedy (L12016)
- def Rule58CourtPowersAndStay (L12023)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L12036)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L12043)

- def rule57CuratorshipFixture (L11713)
- theorem rule57_available_medical_evidence_requires_two_recent_reports (L11688)
- def Rule57ReleaseCourtPowersAvailable (L11678)
- theorem rule57_release_requires_at_least_fifteen_days_notice_to_curator_and_master (L11700)
- theorem rule57_release_master_reports_without_delay_and_comments_to_court (L11706)
**Proof boundary:** Partial models for Rule 55 Circuit Court process, Rule 56 optional police service and Rule 39 evidence cross-application, Rule 57 initial curatorship applications and qualified witness/medical evidence, the consultation safeguard before withholding information from the patient, numeric 15-day release notice, prompt Master report/comment and the listed discretionary release-hearing powers, Rule 57A POCA curator applications, and Rule 58 interpleader notice power, execution-dispute roles, conditional security by subject matter, claimant 25-kilometre/email service particulars, discretionary default bar and court remedies, and defendant-issued notice stay. Rule 57 subrules (4), (8)–(11), (14)–(15) and other remaining procedural safeguards remain open; subrule (13)'s curator bonis extension now has an explicit necessary-changes predicate and theorem.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 26  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L12198)
- def Rule63RecognisedAuthenticationRoute (L12217)
- def Rule63CourtOrPublicOfficeAcceptancePower (L12228)
- def Rule63AuthenticationSufficient (L12232)
- def Rule63MagistratesPowerOfAttorneyExemption (L12239)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L12244)
- theorem rule63_actual_signature_acceptance_is_discretionary (L12273)
- structure Rule64RecordsRetention (L12298)
- def Rule64CivilFileDestructionPermitted (L12316)
- def Rule64ACriminalRecordTransferDue (L12324)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L12329)
- def Rule64CivilFileDestructionPower (L12312)
- def Rule64CivilFileDestructionAuthorised (L12321)
- theorem rule64_destruction_power_does_not_compel_authorisation (L12337)
- theorem rule64a_transfer_requires_scope_disposal_and_thirty_years (L12355)
- structure Rule65ForeignCommissioner (L12364)
- def Rule65CommissionerEnrolmentCompliant (L12370)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L12375)
- structure Rule66WritDuration (L12380)
- def Rule66WritRemainsExecutable (L12386)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L12390)
- structure Rule67ACostsAwardAndTaxation (L12396)
- def Rule67ACostsTariffCompliant (L12413)
- def Rule67AScaleDeterminationCompliant (L12418)
- def Rule67ACostsFactorsConsidered (L12421)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L12427)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L12440)
- def Rule71RepealApplies (L12446)
- theorem rule71_appended_schedule_exception_preserves_rule (L12452)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 31  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L12517)
- def Rule1BSystemScopeCompliant (L12525)
- theorem rule1b_scope_includes_appeals_and_reviews (L12530)
- structure Rule1BRegisteredUser (L12535)
- def Rule1BRegisteredUserCompliant (L12545)
- structure Rule1BPDFUpload (L12554)
- def Rule1BPDFDocumentCompliant (L12569)
- def Rule1BRegistrarOrCourtMaySendDocuments (L12580)
- def Rule1BNonPDFExhibitCompliant (L12584)
- structure Rule1BHyperlinks (L12588)
- def Rule1BHyperlinkCompliant (L12595)
- structure Rule1BHardCopyUpload (L12601)
- def Rule1BHardCopyCompliant (L12612)
- structure Rule1BSizeAndImageHandling (L12622)
- def Rule1BSegmentationCompliant (L12629)
- def Rule1BImageQualityCompliant (L12634)
- structure Rule1BExhibitRecord (L12637)
- def Rule1BExhibitRecordCompliant (L12645)
- structure Rule1BExistingProceedingTransition (L12651)
- def Rule1BExistingProceedingCompliant (L12658)
- structure Rule1BFilingTimeAndOutage (L12667)
- def Rule1BTimeAndFilingCompliant (L12678)
- def Rule1BOutageFallbackCompliant (L12683)
- structure Rule1BRejectionAndService (L12689)
- def Rule1BRejectionCompliant (L12704)
- def Rule1BServiceMethodCompliant (L12710)
- structure Rule1BServiceDeskAndAdjudication (L12718)
- def Rule1BServiceDeskCompliant (L12730)
- def Rule1BAdjudicationRoute (L12739)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L12743)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L12750)
- theorem rule1b_rejected_document_resubmission_is_one_day (L12757)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L12465)
- def Rule68InFormaPauperisServiceCompliant (L12481)
- def Rule68LeastCostMethodCompliant (L12486)
- def Rule68SheriffFeeDisputeCompliant (L12492)
- def Rule68SheriffAccountTaxationTimely (L12496)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L12499)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L12506)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 38
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L14139)
- def Rule49CurrentLeaveApplicationCompliant (L14184)
- def Rule49CurrentSetDownCompliant (L14190)
- def Rule49CurrentLapseCompliant (L14205)
- def Rule49CurrentRecordDeliveryCompliant (L14214)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L14223)
- def Rule49CurrentHeadsAndNoticeCompliant (L14229)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L14236)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L14243)
- theorem rule49_current_no_setdown_means_appeal_lapses (L14259)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L14266)
- def Rule49ACurrentAddressNoticeCompliant (L14300)
- def Rule49ACurrentRecordAndFeeCompliant (L14314)
- def Rule49ACurrentWrittenArgumentCompliant (L14324)
- def Rule49ACurrentRecordResponsibility (L14342)
- theorem rule49a_current_unrepresented_notice_may_be_sent_to_registrar_or_dpp (L14348)
- def rule49AWrittenArgumentFixture (L20679)
- structure Rule49AAppellantRecordCopyChoice (L20608)
- def Rule49AAppellantRecordCopyChoiceCompliant (L20617)

**Rule50 current:**
- theorem rule50_current_appellant_setdown_application_is_within_forty_days (L14489)
- theorem rule50_current_respondent_fallback_is_before_sixty_days_and_in_like_manner (L14498)
- theorem rule50_current_appellant_address_requirements (L14511)
- theorem rule50_current_respondent_address_requirements (L14522)

- structure Rule50MagistratesAppealCurrent2026 (L14358)
- def Rule50CurrentSetDownCompliant (L14416)
- def Rule50CurrentRecordCompliant (L14460)
- def Rule50CurrentHeadsCompliant (L14481)
- theorem rule50_current_application_deems_appeal_prosecuted (L14534)
- theorem rule50_current_record_has_2026_ejustice_or_conventional_copy_route (L14545)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L14553)
- def Rule51CurrentNoticeServiceCompliant (L14624)
- def Rule51CurrentSection309CNoticeCompliant (L14641)
- def Rule51CurrentIntegratedCompliant (L14733)
- theorem rule51_current_integrated_case_requires_all_rule_51_compliance_dimensions (L14740)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L14750)
- theorem rule51_current_section309c_notice_requires_ten_days_or_both_agreements (L22077)
- theorem rule51_current_section309c_hand_delivery_requires_registrar_receipt_proof (L22087)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L14760)
- def Rule52CurrentRecordTransmissionCompliant (L14800)
- theorem rule52_current_section319_record_has_one_certified_sca_copy (L14856)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

- def Rule49ACurrentSetDownCompliant (L14336)
- theorem rule52_current_sections316_318_require_six_sca_copies (L14865)
- def Rule52CurrentAppellantCopyFeeCompliant (L14789)
- theorem rule52_abbreviated_record_requires_party_consent_sufficient_parts_certification_and_whole_record_power (L14829)
- theorem rule52_registrar_poverty_determination_requires_final_decision (L14840)
- theorem rule52_free_copy_requires_final_poverty_determination (L14848)
### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 13
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L14973)
- def Rule53CurrentNoticeServiceCompliant (L14994)
- def Rule53CurrentRecordDispatchCompliant (L14998)
- def Rule53CurrentRegistrarAccessCompliant (L15003)
- def Rule53CurrentApplicantRecordPortionsCompliant (L15014)
- def Rule53CurrentTranscriptionCostsCompliant (L15022)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L15027)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L15032)

- def rule53CurrentRecordAccessFixture (L15044)
- theorem rule53_current_transcription_costs_are_allocated_if_incurred (L15065)
- theorem rule53_current_email_access_fallback_requires_chosen_service_address (L15100)
- theorem rule53_current_hardcopy_fallback_requires_charge_and_delivery (L15109)
- theorem rule53_current_applicant_must_return_record_portions_by_permitted_channel (L15118)
**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and conditional transcription-cost allocation only where costs are incurred. Positive and negative branch proofs cover each registrar-to-applicant access route, charge and e-Justice failure, and each applicant-to-registrar return route. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L15200)
- def Rule3AInitialApplicationCompliant (L15217)
- def Rule3ASupplementalDocumentsCompliant (L15226)
- def Rule3AOathCompliant (L15230)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L15234)
- theorem rule3a_admission_requires_oath_or_affirmation (L15241)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L15250)
- def Rule16AConstitutionalNoticeCompliant (L15274)
- def Rule16AConsentAdmissionCompliant (L15281)
- def Rule16AContestedAdmissionCompliant (L15288)
- def Rule16AOppositionCompliant (L15296)
- def Rule16ACourtControl (L15300)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L15305)
- theorem rule16a_contested_route_requires_service_on_all_parties (L15312)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L15322)
- def Rule47ASecurityExemptionApplies (L15327)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L15332)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L15344)
- def Rule68AAppearanceFeeCompliant (L15369)
- def Rule68ATransportAllowanceCompliant (L15374)
- def Rule68ASubsistenceAllowanceCompliant (L15385)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L15395)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L15401)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L15411)
- def Rule69MultiplePractitionerFeesCompliant (L15433)
- def Rule69ScaleFeeCompliant (L15438)
- def Rule69AppearanceFeeCompliant (L15443)
- def Rule69ReservationFeeCompliant (L15449)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L15458)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L15465)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 18  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L15477)
- def Rule16InitialRepresentationNoticeCompliant (L15507)
- def Rule16TerminationNoticeCompliant (L15511)
- def Rule16ServiceAddressEffect (L15520)
- def Rule16AttorneyWithdrawalNoticeCompliant (L15527)
- def Rule16FormerClientAddressAndCosts (L15535)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L15543)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L15550)
- theorem rule16_service_address_change_preserves_prior_valid_service (L15562)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L15572)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L15580)
- structure Rule16Rule40TerminationGateway (L16722)
- def Rule16Rule40TerminationGatewayValid (L16726)
- theorem rule16_party_termination_is_subject_to_rule40 (L16731)
- structure Rule16IntegratedTermination (L16737)
- def Rule16IntegratedTerminationCoherent (L16741)
- def ValidRule16IntegratedTermination (L16746)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L16752)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.


### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L15688)
- def Rule19OrdinaryNoticeCompliant (L15711)
- def Rule19StateNoticeCompliant (L15715)
- def Rule19ServiceAddressCompliant (L15719)
- def Rule19AlternativeServiceCompliant (L15725)
- def Rule19LateNoticeAndCosts (L15729)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L15734)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L15745)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L15749)
- theorem rule19_late_notice_after_default_application_carries_costs (L15756)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L15625)
- def Rule7AuthorityDisputeCompliant (L15646)
- def Rule7AuthorityAfterDisputeCompliant (L15651)
- def Rule7AppealPowerCompliant (L15656)
- def Rule7PowerExecutionCompliant (L15661)
- def Rule7StateAttorneyExemption (L15666)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L15672)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L15679)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L15768)
- def Rule38AReferralPermitted (L15791)
- def Rule38AWrittenConsentCompliant (L15794)
- def Rule38AReferralApplicationCompliant (L15802)
- def Rule38ARemunerationCompliant (L15808)
- theorem rule38a_referral_requires_written_party_consent (L15811)
- theorem rule38a_referee_powers_require_court_confirmation (L15816)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L15823)
- def rule39TrialProcedureDefault (L15895)
- def Rule39PlaintiffDefaultRemedy (L15969)
- def Rule39DefendantDefaultRestriction (L15984)
- def Rule39PlaintiffAbsentRemedyCurrent (L15991)
- def Rule39SplitOnusCompliant (L16002)
- def Rule39TrialRecordCompliant (L16012)
- def Rule39TranscriptAccessCompliant (L16026)
- def Rule39TransferAndCostsCompliant (L16031)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L16041)
- theorem rule39_trial_record_includes_evidence_and_objections (L16051)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L16060)
- def Rule40OpponentApplicationCompliant (L16103)
- def Rule40IndigentCostsDistributionCompliant (L16110)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L16124)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L16132)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

- def rule40OpponentRemedyAndCostsDefault (L16081)
- structure Rule40IndigentApplicationAndPractitionerProcess2022 (L16145)
- def rule40IndigentProcessDefault (L16181)
- def Rule40IndigentEligibilityCompliant (L16218)
- def Rule40ContinuationApplicationCompliant2022 (L16223)
- def Rule40PractitionerReferralCompliant (L16231)
- def Rule40ReplacementPractitionerPermitted (L16243)
- def Rule40FinancialLodgementCompliant (L16248)
- def Rule40IndigentDocumentsHeadedCompliant (L16261)
- def Rule40RegistrarRosterCompliant (L16265)
- def Rule40PractitionerConductCompliant (L16271)
### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L16280)
- def Rule41AMediationReferralPermitted (L16318)
- def Rule41AMediationConsiderationMayBeDirected (L16321)
- def Rule41AMediationCommencementCompliant (L16326)
- def Rule41AMediationSuspensionAndDurationCompliant (L16333)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L16344)
- def Rule41AMediationConfidentialityCompliant (L16352)
- def Rule41AMediationCompletionAndMinuteCompliant (L16359)
- def Rule41AMediationSettlementAndFeesCompliant (L16381)
- def rule41AMediationDefault (L16391)
- def rule41AMediationNoticeDefault (L16429)
- theorem rule41a_mediation_after_trial_start_requires_leave (L16446)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L16454)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L16461)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L16494)
- def Rule9RepealStatusRecorded (L16499)
- def Rule9PrimaryRepealSourceVerified (L16503)
- theorem rule9_is_not_modelled_as_current_operative_text (L16506)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.


### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case

**Declarations:** 6  
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.

- structure Rule8IntegratedCase (L12775)
- def Rule8IntegratedCaseCoherent (L12790)
- def ValidRule8IntegratedCase (L12834)
- theorem rule8_integrated_case_preserves_all_component_obligations (L12848)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L12864)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L12882)

**Proof boundary:** encloses the existing summons, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.


### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials

**Declarations:** 23  
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10PlaintiffJoinder (L12902)
- def Rule10PlaintiffJoinderPermitted (L12910)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L12918)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L12923)
- structure Rule10CauseOfActionJoinder (L12930)
- def Rule10CauseOfActionJoinderPermitted (L12933)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L12937)
- structure Rule10DefendantJoinder (L12942)
- def Rule10DefendantJoinderPermitted (L12947)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L12952)
- structure Rule10TrialDisposition (L12957)
- def Rule10ValidTrialDisposition (L12965)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L12971)
- structure Rule10CostsPowers (L12981)
- def Rule10CostsOrdersAuthorised (L12998)
- def Rule10CostsNormativeForce (L13018)
- theorem rule10_costs_orders_are_discretionary_powers (L13020)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L13023)
- structure Rule10SeparateTrialApplication (L13029)
- def Rule10SeparateTrialOrderValid (L13037)
- def Rule10SeparateTrialNormativeForce (L13044)
- theorem rule10_separate_trial_power_is_discretionary (L13046)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L13049)

**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.


### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding

**Declarations:** 6  
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13IntegratedProceeding (L13267)
- def Rule13IntegratedProceedingCoherent (L13275)
- def ValidRule13IntegratedProceeding (L13308)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L13321)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L13335)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L13345)

**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.


### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes

**Declarations:** 27  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14Interpretation (L13389)
- def Rule14InterpretationValid (L13398)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L13406)
- structure Rule14PartnerParticularsTimingAndNotice (L13414)
- def Rule14PartnerParticularsTimingValid (L13425)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L13437)
- structure Rule14PartnerStatusAndEstoppel (L13449)
- def Rule14PartnerStatusAndEstoppelValid (L13457)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L13462)
- def Rule14StatusDeterminationNormativeForce (L13466)
- theorem rule14_status_determination_power_is_discretionary (L13468)
- theorem rule14_form8_service_deems_person_a_party (L13471)
- structure Rule14ExecutionAfterEntityAssets (L13477)
- def Rule14ExecutionAfterEntityAssetsValid (L13484)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L13492)
- structure Rule14ReciprocalApplications (L13502)
- def Rule14ReciprocalApplicationsValid (L13512)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L13524)
- structure Rule14AssociationParticularsTiming (L13533)
- def Rule14AssociationParticularsTimingValid (L13541)
- theorem rule14_association_particulars_due_within_ten_days (L13549)
- structure Rule14Rule21CrossReference (L13555)
- def Rule14Rule21CrossReferenceValid (L13560)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L13565)
- structure Rule14DissolutionContinuationFacts (L13572)
- def Rule14DissolutionContinuationForAssociationMemberValid (L13579)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L13587)

**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.


### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding

**Declarations:** 5  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14IntegratedProceeding (L13625)
- def Rule14IntegratedProceedingCoherent (L13636)
- def ValidRule14IntegratedProceeding (L13670)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L13691)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L13713)

**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.


### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review

**Declarations:** 22  
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15SubstitutionNoticeService (L16515)
- def Rule15SubstitutionNoticeValid (L16529)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L16543)
- theorem rule15_post_hearing_notice_requires_leave (L16550)
- structure Rule15SubstitutionConsequences (L16556)
- def Rule15SubstitutionConsequencesValid (L16561)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L16567)
- structure Rule15RepresentativeSuccessionEffect (L16574)
- def Rule15RepresentativeSuccessionEffectValid (L16582)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L16590)
- structure Rule15ReviewApplicationAndOrders (L16599)
- def Rule15ReviewApplicationValid (L16609)
- def Rule15ReviewOrdersValid (L16615)
- theorem rule15_review_orders_require_an_application (L16626)
- theorem rule15_terms_require_a_review_order (L16634)
- def Rule15ReviewNormativeForce (L16642)
- theorem rule15_review_power_is_discretionary (L16644)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L16647)
- structure Rule15IntegratedPartyChange (L16655)
- def Rule15IntegratedPartyChangeCoherent (L16662)
- def ValidRule15IntegratedPartyChange (L16683)
- theorem rule15_integrated_party_change_preserves_component_obligations (L16693)

**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.




### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent

**Declarations:** 9  
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19ElectronicConsentApplication (L16769)
- def Rule19ElectronicConsentApplicationValid (L16780)
- def Rule19ElectronicConsentNormativeForce (L16792)
- theorem rule19_court_electronic_consent_is_discretionary (L16794)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L16797)
- structure Rule19IntegratedNotice (L16807)
- def Rule19IntegratedNoticeCoherent (L16811)
- def ValidRule19IntegratedNotice (L16820)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L16830)

**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.


### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences

**Rule 20 — declaration receipt condition. Declarations:** 1  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)

- theorem rule20_declaration_clock_requires_receipt_of_notice (L7628)

**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 5  
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)

- structure Rule21TrialCostReview (L7633)
- def Rule21TrialCostReviewCompliant (L7641)
- def Rule21WastedCostsOrderNormativeForce (L7647)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L7649)
- theorem rule21_wasted_costs_order_is_discretionary (L7658)

**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 6  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)

- structure Rule22ReconventionJudgmentDiscretion (L7661)
- def Rule22PostponementApplies (L7670)
- def Rule22NonExtinguishedJudgmentPermitted (L7674)
- def Rule22NonExtinguishedJudgmentNormativeForce (L7679)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L7681)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L7687)

**Rule 23 — no pleading over after exception or strike-out. Declarations:** 3  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)

- structure Rule23PleadingOverEffect (L7690)
- def Rule23NoPleadingOverRequired (L7697)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L7702)

**Rule 24 — additional title for joined persons. Declarations:** 3  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)

- structure Rule24AdditionalTitle (L7709)
- def Rule24AdditionalTitleCompliant (L7715)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L7721)

**Rule 25 — joinder of issue as denial. Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)

- structure Rule25JoinderOfIssueEffect (L7729)
- def Rule25JoinderOfIssueCompliant (L7735)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L7740)

**Proof boundary:** supplements the existing Rule 20–25 models with the receipt condition that starts the Rule 20 declaration period; mandatory post-trial disallowance of unnecessary further-particulars costs and the separate discretion to award wasted costs; Rule 22 postponement and discretionary judgment on any non-extinguished portion where no other defence is raised; Rule 23's no-pleading-over consequence; Rule 24's continuing additional title after leave to join other persons; and Rule 25's effect of a general joinder of issue as a denial of material allegations not specifically addressed. These models remain partial pending exhaustive exceptions, integration and adversarial tests.


### lean/RuleSpecificModels.lean — Rules 26–30 — supplementary consequences

**Rule 26 — seasonal pleading-time exclusion. Declarations:** 4  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)

- structure Rule26PleadingRecessClock (L7972)
- def Rule26PleadingClockCompliant (L7977)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L7981)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L7987)

**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 6  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)

- def Rule27ExtensionNormativeForce (L7994)
- def Rule27CondonationNormativeForce (L7995)
- def Rule27RuleNisiRevivalNormativeForce (L7996)
- theorem rule27_extension_power_is_discretionary (L7998)
- theorem rule27_condonation_power_is_discretionary (L8001)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L8004)

**Rule 28 — amendment costs and leave discretion. Declarations:** 5  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- structure Rule28AmendmentCostConsequence (L8007)
- def Rule28AmendmentCostsCompliant (L8013)
- def Rule28CourtLeaveNormativeForce (L8017)
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L8019)
- theorem rule28_court_leave_to_amend_is_discretionary (L8028)

**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 2  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- def Rule30CourtRemedyNormativeForce (L8031)
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L8033)

**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.

### lean/RuleSpecificModels.lean — Rule 50 — prosecution, cross-appeal lapse and hearing allocation

**Declarations:** 13  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).

- structure Rule50AppealProsecutionAndCrossAppeal2026 (L20909)
- def ValidRule50AppealProsecutionAndCrossAppeal2026 (L20920)
- theorem rule50_appeal_not_prosecuted_within_sixty_days_lapses (L20944)
- theorem rule50_prosecution_of_appeal_prosecutes_noted_cross_appeal (L20953)
- theorem rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application (L20962)
- theorem rule50_timely_cross_appeal_hearing_application_preserves_cross_appeal (L20973)
- structure Rule50HearingAllocationAndReciprocalSetDown2026 (L20981)
- def ValidRule50HearingAllocationAndReciprocalSetDown2026 (L20995)
- theorem rule50_registrar_must_wait_for_record_compliance_before_setdown (L21011)
- theorem rule50_hearing_date_requires_forty_days_or_written_consent (L21018)
- theorem rule50_setdown_notice_requires_twenty_days_to_parties_and_clerk (L21026)
- theorem rule50_appeal_setdown_notice_also_sets_down_pending_cross_appeal (L21034)
- theorem rule50_cross_appeal_setdown_notice_also_sets_down_pending_appeal (L21042)

**Proof boundary:** adds the 60-day appeal prosecution/lapse condition; the automatic prosecution of a duly noted cross-appeal when the main appeal is prosecuted; the 20-day post-lapse cross-appeal hearing-date preservation route; the registrar's prohibition on assigning a hearing date before Rule 50(7)(a)–(c) compliance; the 40-day minimum hearing lead time subject to written consent of all parties; the 20-day written set-down notice to parties and originating clerk; and reciprocal set-down effect for a pending appeal/cross-appeal. This is a source-bounded extension, not completion of Rule 50: record-content/version branches, heads-of-argument edges, urgent directions, full historical amendment proof, integrated date tests and independent review remain open.

### lean/RuleSpecificModels.lean — Rule 50 — current record delivery and omission safeguards

**Declarations:** 11  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).

- structure Rule50CurrentRecordDelivery2026 (L21234)
- def ValidRule50CurrentRecordDelivery2026 (L21248)
- theorem rule50_ejustice_record_must_be_filed_and_served_electronically (L21262)
- theorem rule50_offline_record_requires_two_registrar_copies (L21269)
- theorem rule50_additional_offline_copies_require_registrar_request_and_judge_count (L21276)
- structure Rule50RecordOmissionAndSpecialCase2026 (L21285)
- def ValidRule50RecordOmissionAndSpecialCase2026 (L21301)
- theorem rule50_merits_affecting_formal_documents_cannot_be_omitted (L21319)
- theorem rule50_other_record_omissions_require_no_merits_bearing_and_filed_written_consent (L21327)
- theorem rule50_court_may_require_entire_original_record (L21336)
- theorem rule50_special_case_requires_exclusive_point_of_law_and_party_agreement (L21343)

**Proof boundary:** models the substituted electronic/offline record delivery branches; the registrar-requested additional offline copies for appeals heard by more than two judges; completeness, index, certification and retained record-format requirements; omission of formal documents only where they do not affect the merits and with an omission list; written, signed and filed party consent for other omissions with no bearing on the appeal point; the court's power to require the entire original record; and the exclusive-point-of-law/party-agreement special-case route. This does not close the historical version chain, detailed positive/negative copy-count tests, the heads-of-argument/urgent-direction branches or independent review.

### lean/RuleSpecificModels.lean — Rule 50 — heads of argument and urgent directions

**Declarations:** 8  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).

- structure Rule50HeadsOfArgument2026 (L21373)
- def ValidRule50HeadsOfArgument2026 (L21382)
- theorem rule50_appellant_heads_and_authorities_due_fifteen_days_before_hearing (L21391)
- theorem rule50_respondent_heads_and_authorities_due_ten_days_before_hearing (L21398)
- theorem rule50_three_additional_heads_copies_required_when_ejustice_unavailable (L21405)
- structure Rule50UrgentAppealDirection2026 (L21413)
- def ValidRule50UrgentAppealDirection2026 (L21422)
- theorem rule50_urgent_direction_requires_consultation_and_time_and_manner (L21430)
- theorem rule50_non_merits_formal_documents_must_be_omitted (L21621)

**Proof boundary:** captures the appellant's 15-day and respondent's 10-day heads/authorities delivery requirements; the three additional registrar copies for each party only when e-Justice is not operational; and the Judge President's discretionary urgent-treatment direction, conditioned on consultation and specification of disposal time and manner. This does not certify the full Rule 50 history or close the remaining integrated date, exception, source-image and independent-review work.

### lean/RuleSpecificModels.lean — Rule 49A — historical local-division routing version boundary

**Declarations:** 6  
**Rule/source references:** [Rule 49A, supplied historical source lines 4986–5041](../Uniform-Rules-of-Court.md#L4986-L5041); [GN R.6975/2025 current-version summary](CURRENT_RULE_SOURCE_BASELINE.md); [GN R.6975/2025 source record](../AMENDMENT_REGISTER.md#L26).

- inductive Rule49ARoutingVersion2026 (L21724)
- structure Rule49ALocalDivisionRouting2026 (L21729)
- def ValidRule49ALocalDivisionRouting2026 (L21737)
- theorem rule49a_current_2026_version_does_not_carry_historical_local_division_routing (L21750)
- theorem rule49a_historical_full_court_direction_requires_dpp_and_appellant_notice (L21757)
- theorem rule49a_historical_no_full_court_direction_requires_provincial_registrar_notice (L21774)

**Proof boundary:** retains the historical Rule 49A(1)(c) Witwatersrand Local Division routing as a pre-30 January 2026 version, including the Judge President's full-court direction and the alternative registrar notification routes. The 2026 current version explicitly does not carry that historical routing obligation. Positive historical branches and a negative current-version case are executable. This does not complete the remaining Rule 49A statutory exceptions or independent source/practitioner review.

### lean/RuleSpecificModels.lean — Rule 49A(1)(b) — opaque section 316(5)(b) dependency

**Declarations:** 3  
**Rule/source references:** [GN R.6975/2025 Rule 49A amendment, Gazette p. 34](../AMENDMENT_REGISTER.md#L26); [current Rule 49A version summary](CURRENT_RULE_SOURCE_BASELINE.md).

- structure Rule49ASection3165bRecordGate2026 (L21846)
- def ValidRule49ASection3165bRecordGate2026 (L21850)
- theorem rule49a_section3165b_condition_required_for_full_court_record_route (L21856)

**Proof boundary:** makes the express Rule 49A(1)(b) “subject to section 316(5)(b)” dependency visible as an opaque premise only when the section 315(3) full-court record route is invoked. The contents of the Criminal Procedure Act provision are not imported or assumed. Positive, negative and inapplicable-route examples are included. The external statutory condition remains unresolved within the user's source boundary until that instrument is directly included in the repository's authorised source documentation.

### lean/RuleSpecificModels.lean — Rule 52(1)(c) — section 319 abbreviated/full record boundary

**Declarations:** 4  
**Rule/source references:** [Rule 52, supplied source lines 5225–5280](../Uniform-Rules-of-Court.md#L5225-L5280); [GN R.6975/2025 Rule 52 current-version overlay](CURRENT_RULE_SOURCE_BASELINE.md); [amendment source record](../AMENDMENT_REGISTER.md#L26).

- structure Rule52Section319AbbreviationAndWholeRecord2026 (L22133)
- def ValidRule52Section319AbbreviationAndWholeRecord2026 (L22141)
- theorem rule52_section319_without_agreed_abbreviation_transmits_whole_record (L22152)
- theorem rule52_supreme_court_call_for_whole_section319_record_must_be_satisfied (L22159)

**Proof boundary:** models the full-record default where appellant and State have not agreed to an abbreviated record; the agreement, sufficiency and certification conditions for an abbreviated record; the Supreme Court of Appeal's retained power to call for the whole record; and the obligation to transmit the whole record when that power is exercised. The existing six-copy sections 316/318 route is unchanged. Positive and negative branch witnesses are executable. Rule 52 remains Partial pending full historical source/version proof, all copy/fee exceptions and independent review.

### lean/RuleSpecificModels.lean — Rule 54(5) — Circuit Court registrar-office exception

**Declarations:** 1  
**Rule/source references:** [repository Rule 54 primary-source proof note](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note), recording GN R.7531/2026, GG 54757, Rule 54(5).

- def rule54CircuitCourtSubpoenaFixture (L22393)

**Proof boundary:** demonstrates that the registrar-office issue requirement is conditional on the subpoena being for a court other than a Circuit Court. A non-Circuit Court route with no registrar-office issue is rejected; the Circuit Court route remains admissible without that condition. Rule 54 remains Partial.


### lean/ScheduleFormCatalogue.lean — Rule 55 — eight-subrule regression fixture

**Declarations:** 1  
**Rule/source references:** [Rule 55, supplied consolidation lines 5387–5434](../Uniform-Rules-of-Court.md#L5387-L5434).

- def rule55CircuitCourtProcessFixture (L669)

**Proof boundary:** shared valid baseline fixture for positive and negative witnesses over all eight Rule 55 subrules; test examples are intentionally not counted as declarations.
