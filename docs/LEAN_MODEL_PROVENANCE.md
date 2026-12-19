# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 2581 declarations across 190 module/section groups; 180 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 273 |
| lean/RuleSpecificModels.lean | 1494 |
| lean/CivilActionSequenceModels.lean | 48 |
| lean/TrialAndRemedialModels.lean | 278 |
| lean/CriminalAndTariffModels.lean | 194 |
| lean/ScheduleFormCatalogue.lean | 188 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **2581** |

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

**Declarations:** 17  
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

- inductive Rule53ReviewDecisionMaker2026 (L4607)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4671)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4682)

### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L4956)
- structure Rule53ReviewProcedure2026 (L5001)
- def ValidRule53ReviewProcedure2026 (L5029)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5055)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5062)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5071)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5081)
- def rule53ApplicantAmendmentDeadlineSpecification (L5095)
- def rule53OppositionNoticeDeadlineSpecification (L5099)
- def rule53OppositionAffidavitDeadlineSpecification (L5103)
- def rule53ReplyAffidavitDeadlineSpecification (L5107)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L5111)
- def rule53OppositionNoticeExpiry (L5115)
- def rule53OppositionAffidavitExpiry (L5119)
- def rule53ReplyAffidavitExpiry (L5124)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5176)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5180)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5184)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5188)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L4919)
- def ValidRule53ReviewNoticeScope2026 (L4929)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L4938)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L4964)
- structure Rule6SetDownProcedure2026 (L4971)
- def ValidRule6SetDownProcedure2026 (L4980)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5088)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L5129)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5136)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5141)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5146)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5151)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5156)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5161)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5166)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5171)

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

- structure Rule10JoinderFacts (L6497)
- def Rule10ValidPlaintiffJoinder (L6506)
- def Rule10ValidDefendantJoinder (L6510)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6514)
- def Rule10SeparateTrialsAreDiscretionary (L6517)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6520)
- theorem rule10_defendant_joinder_requires_common_question (L6526)
- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 13  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5843)
- def Rule15ProceedingsContinue (L5857)
- def Rule15ValidAdditionOrSubstitution (L5860)
- structure Rule15RepresentativeSuccession (L5869)
- def Rule15ValidRepresentativeSuccession (L5875)
- structure Rule15ReviewOfSubstitution (L5881)
- def Rule15TimelyReviewApplication (L5887)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L5890)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L5895)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L5901)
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

- structure BarNotice (L200)
- def PartyIsBarred (L207)
- theorem five_day_bar_notice_requires_default (L212)
- structure ExtensionOrCondonation (L216)
- def ValidExtensionOrCondonation (L221)
- theorem rule27_relief_requires_good_cause (L224)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — irregularity and non-compliance

**Declarations:** 6  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure IrregularStepChallenge (L230)
- def ValidIrregularStepChallenge (L236)
- theorem irregular_step_challenge_requires_no_knowing_further_step (L242)
- structure NonComplianceNotice (L246)
- def ValidNonComplianceNotice (L251)
- theorem rule30A_requires_ten_day_notice (L254)

### lean/RuleSpecificModels.lean — Rule 35 — discovery

**Declarations:** 30  
**Rule/source references:** [Rule 35, source line 2556](../Uniform-Rules-of-Court.md#L2556)

- structure DiscoveryDemand (L260)
- def ValidDiscoveryDemand (L267)
- theorem discovery_demand_has_twenty_day_response_period (L272)
- structure Rule35DiscoveryAffidavit (L277)
- def ValidRule35DiscoveryAffidavit (L289)
- structure Rule35FurtherDiscoveryNotice (L301)
- def ValidRule35FurtherDiscoveryNotice (L309)
- structure Rule35UndisclosedDocumentUse (L317)
- def ValidRule35UndisclosedDocumentUse (L323)
- structure Rule35RAFDiscovery (L328)
- def ValidRule35RAFDiscovery (L334)
- structure Rule35InspectionNotice (L340)
- def ValidRule35InspectionNotice (L352)
- structure Rule35FailureToDiscover (L363)
- def ValidRule35FailureToDiscover (L370)
- structure Rule35TrialDocumentParticulars (L376)
- def ValidRule35TrialDocumentParticulars (L382)
- structure Rule35DocumentAdmissionNotice (L389)
- def ValidRule35DocumentAdmissionNotice (L398)
- structure Rule35OriginalDocumentProduction (L410)
- def ValidRule35OriginalDocumentProduction (L417)
- structure Rule35CourtOrderedProduction (L424)
- def ValidRule35CourtOrderedProduction (L429)
- structure Rule35PleadingReferenceNotice (L434)
- def ValidRule35PleadingReferenceNotice (L448)
- structure Rule35ApplicationDiscovery (L457)
- def ValidRule35ApplicationDiscovery (L462)
- structure Rule35PleadingInspection (L468)
- def ValidRule35PleadingInspection (L480)
- inductive Rule35DefinedDocument (L489)

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 36  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L7853)
- def Rule36MedicalNoticeCompliant (L7865)
- structure Rule36MedicalExaminationObjection (L7873)
- def Rule36ObjectionCompliant (L7884)
- def Rule36SilenceMeansAgreement (L7891)
- def Rule36DisputeMayGoToJudge (L7894)
- structure Rule36MedicalReportDuty (L7897)
- def Rule36ReportCompliant (L7907)
- def Rule36MedicalRecordsCompliant (L7914)
- structure Rule36ExpertNoticeAndSummary (L7917)
- def Rule36ExpertDisclosureCompliant (L7932)
- def Rule36JointExpertMinuteCompliant (L7943)
- structure Rule36PlanOrPhotographAdmissionSequence (L7947)
- def Rule36PlanOrPhotographAdmissionEffect (L7955)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L7960)
- theorem rule36_expert_notice_deadlines_differ_by_party (L7966)
- structure MedicalExaminationObjection (L500)
- def ValidMedicalExaminationObjection (L513)
- structure MedicalRecordsDisclosure (L526)
- def ValidMedicalRecordsDisclosure (L533)
- structure FurtherMedicalExamination (L538)
- def ValidFurtherMedicalExamination (L544)
- structure DeathClaimMedicalExamination (L549)
- def ValidDeathClaimMedicalExamination (L555)
- structure PropertyInspectionNotice (L561)
- def ValidPropertyInspectionNotice (L568)
- structure PropertyInspectionResponse (L574)
- def ValidPropertyInspectionResponse (L580)
- structure PropertyInspectionObjection (L588)
- def ValidPropertyInspectionObjection (L593)
- structure Rule36ExaminationReport (L598)
- def ValidRule36ExaminationReport (L608)
- structure JointExpertAppointmentAndMinute (L617)
- def ValidJointExpertAppointmentAndMinute (L624)
- structure Rule36PlanOrPhotographNotice (L632)
- def ValidRule36PlanOrPhotographNotice (L643)

**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 21  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L7979)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L8000)
- def Rule37ConferenceNoticeCompliant (L8004)
- def Rule37ConferencePreparationCompliant (L8009)
- def Rule37JudicialConferenceCompliant (L8016)
- def Rule37CostsAndDeviationPowers (L8020)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L8026)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L8034)
- structure PreTrialPreparation (L657)
- def ValidPreTrialPreparation (L671)
- theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial (L683)
- structure PreTrialConferenceNoticeSequence (L688)
- def ValidPreTrialConferenceNoticeSequence (L696)
- structure PreTrialPartyPreparationList (L705)
- def ValidPreTrialPartyPreparationList (L711)
- structure PreTrialConferenceMinutesContent (L717)
- def ValidPreTrialConferenceMinutesContent (L733)
- structure JudicialPreTrialConference (L749)
- def ValidJudicialPreTrialConference (L761)
- structure PreTrialCostsAndDirections (L774)
- def ValidPreTrialCostsAndDirections (L786)

**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs and deviation powers. The complete minutes catalogue, every direction, fee exceptions and integration with Rule 37A remain open.

### lean/RuleSpecificModels.lean — Rule 41A — mediation

**Declarations:** 19  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- inductive MediationPosition (L799)
- structure MediationNotice (L805)
- def ValidMediationNotice (L820)
- theorem mediation_notice_is_not_filed_with_registrar (L831)
- structure MediationReferral (L836)
- def ValidMediationReferral (L843)
- theorem mediation_after_commencement_requires_leave (L850)
- structure MediationElectionMinuteAndAgreement (L866)
- def ValidMediationElectionMinuteAndAgreement (L876)
- structure PartialMediationElection (L888)
- def ValidPartialMediationElection (L897)
- structure MediationTimeLimitSuspension (L904)
- def ValidMediationTimeLimitSuspension (L917)
- structure MediationConfidentiality (L941)
- def ValidMediationConfidentiality (L949)
- structure MediationCompletionJointMinute (L957)
- def ValidMediationCompletionJointMinute (L968)
- structure MediationFeeAllocation (L980)
- def ValidMediationFeeAllocation (L985)

### lean/RuleSpecificModels.lean — Rules 45–46A — execution

**Declarations:** 15  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)

- structure ImmovableExecutionGate (L993)
- def ValidOrdinaryImmovableExecution (L997)
- structure ResidentialExecutionApplication (L1000)
- def ValidResidentialExecutionApplication (L1005)
- theorem residential_execution_requires_court_consideration (L1011)
- structure ImmovableExecutionWrit (L1019)
- def ValidImmovableExecutionWrit (L1029)
- structure ImmovableAttachmentProcedure (L1040)
- def ValidImmovableAttachmentProcedure (L1059)
- structure PreferentCreditorSaleNotice (L1078)
- def ValidPreferentCreditorSaleNotice (L1090)
- structure ImmovableSaleTimetable (L1102)
- def ValidImmovableSaleTimetable (L1128)
- structure ImmovableSaleCompletion (L1155)
- def ValidImmovableSaleCompletion (L1194)

### lean/RuleSpecificModels.lean — Rule 48 — review of taxation

**Declarations:** 2  
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723)

- structure TaxationReviewTimetable (L1229)
- def ValidTaxationReviewTimetable (L1236)

### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 34  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).

- structure Rule8ProvisionalSentenceSummons (L6378)
- def Rule8ValidSummons (L6386)
- theorem rule8_summons_requires_at_least_ten_days (L6394)
- structure Rule8SetDownAndDefence (L6399)
- def Rule8SetDownCompliant (L6410)
- def Rule8CourtMayHearOralEvidence (L6413)
- def Rule8ValidDisputeAffidavit (L6416)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6421)
- structure Rule8AdmissionForFinalJudgment (L6427)
- def Rule8AdmissionSupportsFinalJudgment (L6434)
- structure Rule8RefusalAndSecurity (L6442)
- def Rule8SecurityCompliant (L6452)
- def Rule8MayEnterPrincipalCase (L6458)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6462)
- structure Rule8PrincipalCaseNotice (L6468)
- def Rule8PrincipalCaseCompliance (L6477)
- def Rule8DefaultConsequence (L6482)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6486)
- structure ProvisionalSentenceSummons (L1247)
- def ValidProvisionalSentenceSummons (L1256)
- structure ProvisionalSentenceDefence (L1324)
- def ValidProvisionalSentenceDefence (L1330)
- structure PrincipalCaseEntry (L1337)
- def MayEnterPrincipalCase (L1347)
- def ValidPrincipalCaseEntry (L1352)
- structure ProvisionalSentenceAdmission (L1413)
- def ValidProvisionalSentenceAdmission (L1419)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1425)
- structure ProvisionalSentenceSignatureEvidence (L1429)
- def ValidProvisionalSentenceSignatureEvidence (L1434)
- structure ProvisionalSentenceRefusal (L1458)
- def ValidProvisionalSentenceRefusal (L1466)
- structure ProvisionalSentenceRestitutionSecurity (L1473)
- def ValidProvisionalSentenceRestitutionSecurity (L1479)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions

**Declarations:** 2  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ActionConsolidation (L1545)
- def MayConsolidateActions (L1551)

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 7  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).

- structure Rule12InterventionApplication (L6814)
- def Rule12InterventionEligible (L6822)
- def Rule12CourtMayGrantIntervention (L6826)
- def Rule12AncillaryOrders (L6829)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L6832)
- structure InterventionApplication (L1557)
- def MayApplyToIntervene (L1562)

**Proof boundary:** supplements eligibility/notice with the any-stage application and court leave, further-procedure and costs powers. The full remedial discretion remains open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 11  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L6840)
- def Rule13SubstantiveGround (L6866)
- def Rule13ServiceAndTimingCompliant (L6870)
- def Rule13DefendedThirdPartyCompliant (L6878)
- def Rule13PartyStatusCompliant (L6883)
- def Rule13ExistingPartyNoticeCompliant (L6886)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L6890)
- theorem rule13_after_close_requires_court_leave (L6897)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L6906)
- structure ThirdPartyNotice (L1568)
- def ValidThirdPartyNotice (L1579)

**Proof boundary:** captures grounds, Form 7, sheriff service, copies, registrar/party notice, leave after close, defended notices and party status. Full pleading rights, cross-claims, role allocation and separation of issues remain incomplete.

### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations

**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive LitigantEntity (L1588)
- structure EntityProceeding (L1594)
- def ValidEntityProceeding (L1598)
- structure PartnerParticularsRequest (L1601)
- def ValidPartnerParticularsResponse (L1606)

### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney

**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure AttorneyRepresentationNotice (L1612)
- def ValidAttorneyRepresentationNotice (L1617)
- structure AttorneyWithdrawal (L1622)
- def ValidAttorneyWithdrawal (L1629)

### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae

**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ConstitutionalIssueNotice (L1636)
- def ValidConstitutionalIssueNotice (L1643)
- structure AmicusConsentAdmission (L1650)
- def ValidAmicusConsentAdmission (L1657)
- structure AmicusApplicationWithoutConsent (L1662)
- def ValidAmicusApplicationWithoutConsent (L1669)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences

**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ApplicationNotice (L1683)
- def ValidRule30ApplicationNotice (L1687)
- structure Rule30HearingOutcome (L1690)
- def ValidRule30HearingOutcome (L1696)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1701)
- structure Rule30OrderCompliance (L1707)
- def ValidRule30OrderCompliance (L1713)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1717)
- structure Rule30ADefaultNotice (L1725)
- def ValidRule30ADefaultNotice (L1731)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1737)
- inductive Rule30ARelief (L1742)
- structure Rule30AApplicationOutcome (L1748)
- def ValidRule30AApplicationOutcome (L1755)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1760)

### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B

**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)

- inductive CourtFilingChannel (L1771)
- inductive EJusticeActivity (L1777)
- def eJusticeActivities (L1786)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1795)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1798)
- structure EJusticeCourtContext (L1801)
- def EJusticeAppliesByDefault (L1807)
- def ValidChannelForExistingCase (L1810)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1820)
- theorem ejustice_legacy_case_may_remain_conventional (L1830)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1840)
- structure EJusticeLegacyCaseTransition2026 (L1854)
- def ValidEJusticeLegacyCaseTransition2026 (L1859)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1867)
- structure EJusticeServiceContext (L1878)
- def ValidEJusticeService (L1891)
- theorem registered_user_service_uses_ejustice_unless_exception (L1900)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L1908)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L1919)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L1930)
- structure Rule49LeaveApplication2026 (L1940)
- def ValidRule49LeaveApplication2026 (L1949)
- theorem rule49_leave_application_has_at_judgment_or_fifteen_day_route (L1958)
- structure Rule49ReasonsRequest2026 (L1970)
- def ValidRule49ReasonsRequest2026 (L1975)
- theorem rule49_reasons_request_due_within_ten_days (L1981)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L1997)
- def ValidRule30ChallengeTimeline (L2005)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2014)
- def rule30CourtDayDeadlineSpecification (L2029)
- def rule30NoticeDeadlineSpecification (L2040)
- def rule30CurePeriodSpecification (L2044)
- def rule30ApplicationWindowSpecification (L2048)
- def rule30NoticeExpiry (L2052)
- def rule30CureExpiry (L2056)
- def rule30ApplicationExpiry (L2060)
- def gregorianDateOnOrBefore (L2065)
- def gregorianDateStrictlyAfter (L2070)
- structure Rule30ChallengeDates (L2075)
- def ValidRule30ChallengeDates (L2084)
- theorem rule30_notice_expiry_uses_ten_court_days (L2102)
- theorem rule30_cure_expiry_counts_ten_court_days (L2106)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2110)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2114)
- theorem rule30_date_timeline_rejects_late_notice (L2123)
- theorem rule30_date_timeline_rejects_application_after_window (L2132)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2141)
- def ruleCourtDayDeadlineSpecification (L2149)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L2166)
- def eJusticeRejectionNoticeDeadlineSpecification (L2176)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2186)
- def eJusticeContactUpdateExpiry (L2196)
- def eJusticeRejectionNoticeExpiry (L2200)
- def eJusticeCorrectedResubmissionExpiry (L2204)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2209)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2214)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2219)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2229)
- def rule6SeasonalExclusionDatesBetween (L2233)
- def rule6SeasonalExclusionDatesForSearch (L2241)
- def rule6CourtDayDeadlineSpecification (L2248)
- def rule6NoticeToOpposeDeadlineSpecification (L2259)
- def rule6MinimumHearingNoticeSpecification (L2263)
- def rule6AnsweringAffidavitDeadlineSpecification (L2267)
- def rule6SetDownApplicationDeadlineSpecification (L2271)
- def rule6SetDownApplicationExpiry (L2275)
- def rule6ReplyingAffidavitDeadlineSpecification (L2280)
- def rule6SeasonalDeadlineExpiry (L2284)
- def rule6MinimumHearingDate (L2292)
- def rule6NoticeToOpposeExpiry (L2296)
- def rule6AnsweringAffidavitExpiry (L2299)
- def rule6ReplyingAffidavitExpiry (L2304)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2309)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2314)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2318)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2322)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2326)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2330)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2344)
- def rule17CombinedSummonsPleadingExpiry (L2348)
- def isRule26SeasonalExclusionDate (L2353)
- def rule26SeasonalExclusionDatesBetween (L2357)
- def rule26SeasonalExclusionDatesForSearch (L2365)
- def rule26BarNoticeDeadlineSpecification (L2372)
- def rule26BarNoticeExpiry (L2382)
- def rule35DiscoveryDeadlineSpecification (L2389)
- def rule35DiscoveryExpiry (L2393)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2397)
- def rule35AdditionalDocumentResponseExpiry (L2401)
- def rule43RespondentReplyDeadlineSpecification (L2406)
- def rule43RespondentReplyExpiry (L2410)
- def rule43HearingNoticeLeadTimeSpecification (L2415)
- def rule43HearingNoticeLatestDate (L2419)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2424)
- def rule58ClaimParticularsEarliestDate (L2428)
- def rule58CourtApplicationMinimumPeriodSpecification (L2433)
- def rule58CourtApplicationEarliestDate (L2437)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2442)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2446)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2451)
- theorem rule35_discovery_period_is_20_court_days (L2455)
- theorem rule35_additional_document_response_is_10_court_days (L2459)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2463)
- theorem rule43_hearing_requires_10_court_days_notice (L2467)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2471)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2475)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2484)
- def rule28ObjectionExpiry (L2488)
- def rule28LeaveApplicationDeadlineSpecification (L2492)
- def rule28LeaveApplicationExpiry (L2496)
- def rule28UnopposedAmendmentDeadlineSpecification (L2501)
- def rule28UnopposedAmendmentExpiry (L2505)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2510)
- def rule28CourtAuthorisedAmendmentExpiry (L2514)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2519)
- def rule28ConsequentialAdjustmentExpiry (L2523)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2528)
- def rule29TrialSetDownNoticeExpiry (L2532)
- def rule34OfferAcceptanceDeadlineSpecification (L2537)
- def rule34OfferAcceptanceExpiry (L2541)
- def rule34PerformanceDeadlineSpecification (L2546)
- def rule34PerformanceExpiry (L2550)
- def rule34JudgmentApplicationNoticeSpecification (L2555)
- def rule34JudgmentApplicationEarliestDate (L2559)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2564)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2568)
- def rule37PlaintiffPretrialNoticeSpecification (L2573)
- def rule37PlaintiffPretrialNoticeExpiry (L2577)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2582)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2586)
- def rule37ConferenceLatestDateSpecification (L2591)
- def rule37ConferenceLatestDate (L2595)
- def rule37PretrialDocumentsLatestDateSpecification (L2600)
- def rule37PretrialDocumentsLatestDate (L2604)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2609)
- def rule38WitnessDocumentLodgementExpiry (L2613)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2618)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2622)
- def rule38ThingLocationResponseDeadlineSpecification (L2627)
- def rule38ThingLocationResponseExpiry (L2631)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2636)
- def rule38ThingInspectionNoticeExpiry (L2640)
- theorem rule28_objection_period_is_10_court_days (L2645)
- theorem rule28_leave_application_period_is_10_court_days (L2649)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2653)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2657)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2661)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2665)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2669)
- theorem rule34_performance_period_is_10_court_days (L2673)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2677)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2681)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2685)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2689)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2693)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2697)
- theorem rule38_document_lodgement_period_is_10_court_days (L2701)
- theorem rule38_document_availability_notice_is_5_court_days (L2705)
- theorem rule38_thing_location_response_is_10_court_days (L2709)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2713)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2719)
- def rule47SecurityFurnishingExpiry (L2723)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2728)
- def rule48TaxationReviewNoticeExpiry (L2732)
- def rule48StatedCaseSupplyDeadlineSpecification (L2737)
- def rule48StatedCaseSupplyExpiry (L2741)
- def rule48PartySubmissionsDeadlineSpecification (L2746)
- def rule48PartySubmissionsExpiry (L2750)
- def rule48TaxingMasterReportDeadlineSpecification (L2755)
- def rule48TaxingMasterReportExpiry (L2759)
- def rule48FurtherSubmissionsDeadlineSpecification (L2764)
- def rule48FurtherSubmissionsExpiry (L2768)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2773)
- def rule49ACriminalAppealNoticeExpiry (L2777)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2782)
- def rule51CriminalAppealHearingNoticeLatestDate (L2786)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2791)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2795)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2799)
- theorem rule48_party_submissions_period_is_15_court_days (L2803)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2807)
- theorem rule48_further_submissions_period_is_10_court_days (L2811)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2815)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2819)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2829)
- def rule46ReservePriceStipulationExpiry (L2833)
- def rule46SaleAfterAttachmentMinimumSpecification (L2838)
- def rule46SaleEarliestDate (L2842)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2847)
- def rule46SalePublicationLatestLeadTimeSpecification (L2851)
- def rule46SalePublicationEarliestDate (L2855)
- def rule46SalePublicationLatestDate (L2860)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2865)
- def rule46SheriffNoticeToCreditorsLatestDate (L2869)
- def rule46ConditionsPreparationLeadTimeSpecification (L2874)
- def rule46ConditionsPreparationLatestDate (L2878)
- def rule46FurtherConditionsLeadTimeSpecification (L2883)
- def rule46FurtherConditionsLatestDate (L2887)
- def rule46ConditionsSettlementLeadTimeSpecification (L2892)
- def rule46ConditionsSettlementLatestDate (L2896)
- def rule46ConditionsInspectionLeadTimeSpecification (L2901)
- def rule46ConditionsInspectionStartDate (L2905)
- def rule46ConditionsServiceLeadTimeSpecification (L2910)
- def rule46ConditionsServiceLatestDate (L2914)
- def rule46ConditionsModificationLeadTimeSpecification (L2919)
- def rule46ConditionsModificationLatestDate (L2923)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L2928)
- def rule46ModificationApplicationNoticeExpiry (L2938)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L2943)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L2947)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L2951)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L2955)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L2959)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L2963)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L2967)
- theorem rule46_conditions_settled_20_court_days_before_sale (L2971)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L2975)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L2979)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L2983)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L2987)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L2994)
- def rule36MedicalExaminationEarliestDate (L2998)
- def rule36ExaminationObjectionDeadlineSpecification (L3003)
- def rule36ExaminationObjectionExpiry (L3007)
- def rule36MedicalRecordsDeadlineSpecification (L3012)
- def rule36MedicalRecordsExpiry (L3016)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3021)
- def rule36ReportExistenceNoticeExpiry (L3025)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3030)
- def rule36PlaintiffExpertNoticeExpiry (L3034)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3039)
- def rule36DefendantExpertNoticeExpiry (L3043)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3048)
- def rule36PlaintiffExpertSummaryExpiry (L3052)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3057)
- def rule36DefendantExpertSummaryExpiry (L3061)
- def rule36JointExpertMinuteDeadlineSpecification (L3066)
- def rule36JointExpertMinuteExpiry (L3070)
- def rule36PlanNoticeDeadlineSpecification (L3075)
- def rule36PlanNoticeExpiry (L3079)
- def rule36PlanAdmissionDeadlineSpecification (L3084)
- def rule36PlanAdmissionExpiry (L3088)
- def rule41AMediationCompletionDeadlineSpecification (L3093)
- def rule41AMediationCompletionExpiry (L3097)
- def rule41AMediationJointMinuteDeadlineSpecification (L3102)
- def rule41AMediationJointMinuteExpiry (L3106)
- def rule41AExtensionNoticeDeadlineSpecification (L3111)
- def rule41AExtensionNoticeExpiry (L3115)
- def rule45MovableSaleMinimumPeriodSpecification (L3120)
- def rule45MovableSaleEarliestDate (L3124)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3129)
- def rule45SheriffSaleNoticeLatestDate (L3133)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3138)
- def rule45SheriffSecondSaleNoticeLatestDate (L3142)
- def rule46ARespondentOppositionDeadlineSpecification (L3147)
- def rule46ARespondentOppositionExpiry (L3151)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3156)
- def rule46AEarliestHearingDate (L3160)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3166)
- def rule57CuratorAndMasterNoticeLatestDate (L3170)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3175)
- def rule68SheriffAccountTaxationRequestExpiry (L3179)
- def rule70TaxationInspectionPeriodSpecification (L3184)
- def rule70TaxationInspectionPeriodExpiry (L3188)
- def rule70TaxationObjectionDeadlineSpecification (L3196)
- def rule70TaxationObjectionExpiry (L3200)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3208)
- def rule70TaxationHearingNoticeLatestDate (L3212)
- structure Rule70TaxationDateContext (L3217)
- def rule70TaxationDatePermitted (L3225)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3231)
- theorem rule36_exam_objection_period_is_5_court_days (L3235)
- theorem rule36_medical_records_period_is_10_court_days (L3239)
- theorem rule36_report_notice_period_is_5_court_days (L3243)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3247)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3251)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3255)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3259)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3263)
- theorem rule36_plan_notice_period_is_60_court_days (L3267)
- theorem rule36_plan_admission_period_is_10_court_days (L3271)
- theorem rule41a_mediation_period_is_30_court_days (L3275)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3279)
- theorem rule41a_extension_notice_period_is_5_court_days (L3283)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3287)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3291)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3295)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3299)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3303)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3307)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3311)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3315)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3319)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3323)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3327)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3335)
- def rule36ExaminationReportDeadlineSpecification (L3347)
- def rule36ExaminationReportExpiry (L3357)
- def rule37BSetDownDeadlineSpecification (L3362)
- def rule37BSetDownExpiry (L3372)
- def rule37BRegistrarNoticeDeadlineSpecification (L3377)
- def rule37BRegistrarNoticeExpiry (L3387)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3392)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3396)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3400)
- theorem rule36_examination_report_period_is_two_calendar_months (L3404)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3408)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3412)
- def rule49AppellantSetDownDeadlineSpecification (L3416)
- def rule49RespondentSetDownDeadlineSpecification (L3420)
- def rule49AppellantSetDownExpiry (L3424)
- def rule49RespondentSetDownExpiry (L3429)
- structure Rule49SetDownDateTimeline (L3435)
- def ValidRule49SetDownDateTimeline (L3442)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3458)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3462)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3466)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3473)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3480)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3487)
- def rule49HearingNoticeLeadTimeSpecification (L3498)
- def rule49AppellantHeadsLeadTimeSpecification (L3502)
- def rule49RespondentHeadsLeadTimeSpecification (L3506)
- def rule49HearingNoticeLatestDate (L3510)
- def rule49AppellantHeadsLatestDate (L3515)
- def rule49RespondentHeadsLatestDate (L3520)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3525)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3529)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3533)
- def rule49LeaveApplicationDeadlineSpecification (L3537)
- def rule49LeaveExpiryFromOrder (L3541)
- def rule49LeaveExpiryFromReasons (L3545)
- structure Rule49LeaveApplicationDates (L3549)
- def ValidRule49LeaveApplicationDates (L3557)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3579)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3583)
- theorem rule49_leave_application_valid_on_order_deadline (L3587)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3595)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3603)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3611)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3626)
- def ValidEJusticeDocumentUpload2026 (L3646)
- structure EJusticeHyperlinkUse (L3666)
- def ValidEJusticeHyperlinkUse (L3673)
- structure EJusticeTechnicalFailure (L3679)
- def ValidEJusticeTechnicalFailure (L3686)
- structure EJusticeFilingReceipt (L3691)
- def ValidEJusticeFilingReceipt (L3698)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3704)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3711)
- structure EJusticeRejectedDocument (L3718)
- def ValidEJusticeRejectedDocument (L3725)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3731)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 44  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3745)
- def ValidRule49SetDown2026 (L3753)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3764)
- theorem rule49_appellant_setdown_application_within_60_days (L3770)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3776)
- structure Rule49AppealRecord2026 (L3784)
- def ValidRule49AppealRecord2026 (L3799)
- structure Rule49AppealHeads2026 (L3811)
- def ValidRule49AppealHeads2026 (L3823)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3832)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3839)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3851)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3865)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3883)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3892)
- structure Rule49RegistrarSetDown2026 (L3904)
- def ValidRule49RegistrarSetDown2026 (L3910)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L3916)
- structure Rule49LapseConfirmation2026 (L3925)
- def ValidRule49LapseConfirmation2026 (L3930)
- theorem rule49_confirmation_application_requires_lapse (L3938)
- structure Rule49Reinstatement2026 (L3944)
- def ValidRule49Reinstatement2026 (L3950)
- theorem rule49_reinstatement_requires_application_and_good_cause (L3957)
- inductive Rule49IntellectualPropertyAppealAct (L3969)
- inductive Rule49IntellectualPropertyAgentType (L3974)
- structure Rule49IntellectualPropertyAgentService (L3979)
- def ValidRule49IntellectualPropertyAgentService (L3985)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L3995)
- structure Rule49StatutoryAppealScope2026 (L4006)
- def ValidRule49StatutoryAppealScope2026 (L4013)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4022)
- structure Rule49UrgentAppealDirection2026 (L4030)
- def ValidRule49UrgentAppealDirection2026 (L4036)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4043)
- structure Rule49SpecialCaseAppeal2026 (L4057)
- def ValidRule49SpecialCaseAppeal2026 (L4065)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4073)
- theorem rule49_court_may_require_whole_record_in_special_case (L4082)
- structure Rule49RecordOmissionAgreement2026 (L4091)
- def ValidRule49RecordOmissionAgreement2026 (L4101)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4113)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4123)
- theorem rule49_court_may_require_whole_record_after_omissions (L4130)

### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L4142)
- def ValidEJusticeRegisteredUserDuties (L4149)
- structure EJusticeServiceDeskAssistance (L4156)
- def ValidEJusticeServiceDeskAssistance (L4166)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L4181)
- structure Rule4ASubsequentService2026 (L4188)
- def ValidRule4ASubsequentService2026 (L4199)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4210)
- structure Rule6UrgentOrderReconsideration2026 (L4231)
- def ValidRule6UrgentOrderReconsideration2026 (L4240)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4246)
- structure Rule37DocumentPreparationAllocation2026 (L4255)
- def ValidRule37DocumentPreparationAllocation2026 (L4261)
- inductive Rule37AConferenceMethod2026 (L4268)
- structure Rule37ACaseManagementConference2026 (L4273)
- def ValidRule37ACaseManagementConference2026 (L4284)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4299)
- def ValidRule49ACriminalAppealNotice2026 (L4309)
- structure Rule49ACriminalRecord2026 (L4321)
- def ValidRule49ACriminalRecord2026 (L4335)
- structure Rule50AppealSetDown2026 (L4346)
- def ValidRule50AppealSetDown2026 (L4363)
- theorem rule50_appellant_setdown_application_within_40_days (L4386)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4394)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4404)
- def rule50AppellantSetDownDeadlineSpecification (L4414)
- def rule50RespondentSetDownDeadlineSpecification (L4418)
- def rule50AppellantSetDownExpiry (L4422)
- def rule50RespondentSetDownExpiry (L4426)
- structure Rule50SetDownDateTimeline (L4430)
- def ValidRule50SetDownDateTimeline (L4440)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4459)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4463)
- theorem rule50_appellant_may_apply_on_day_forty (L4467)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4477)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4487)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4497)
- theorem rule50_respondent_may_apply_on_day_sixty (L4507)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4517)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4527)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4531)
- inductive Rule51ServiceChannel2026 (L4535)
- structure Rule51NoticeService2026 (L4542)
- def ValidRule51NoticeService2026 (L4549)
- structure Rule51IncarceratedAppellantNotice2026 (L4558)
- def ValidRule51IncarceratedAppellantNotice2026 (L4565)
- structure Rule52ReservedQuestionRecord2026 (L4574)
- def ValidRule52ReservedQuestionRecord2026 (L4588)
- structure Rule53ReviewRecordAccess2026 (L4616)
- def ValidRule53ReviewRecordAccess2026 (L4641)
- def rule53RecordDispatchDeadlineSpecification (L4870)
- def rule53RecordDispatchExpiry (L4874)
- structure Rule53RecordDispatchDates (L4878)
- def ValidRule53RecordDispatchDates (L4885)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4893)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L4897)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L4904)
- structure Rule62CourtFileAndBundle2026 (L5192)
- def ValidRule62CourtFileAndBundle2026 (L5213)
- structure EJusticeTrialExhibit2026 (L5237)
- def ValidEJusticeTrialExhibit2026 (L5244)
- structure EJusticeSystemScope2026 (L5252)
- def ValidEJusticeSystemScope2026 (L5261)
- structure EJusticeRegisteredUserReceipt2026 (L5267)
- def ValidEJusticeRegisteredUserReceipt2026 (L5277)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5288)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5295)
- theorem ejustice_registered_email_service_is_deemed_service (L5301)
- structure EJusticeAdjudication2026 (L5309)
- def ValidEJusticeAdjudication2026 (L5314)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 23  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5323)
- def ValidRule49AppealSecurityApplication2026 (L5330)
- theorem rule49_security_requires_good_cause_application (L5340)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5348)
- inductive Rule54IndictmentIssuer2026 (L5357)
- structure Rule54IndictmentProcess2026 (L5363)
- def ValidRule54IndictmentProcess2026 (L5375)
- inductive Rule54SubpoenaIssuer2026 (L5390)
- inductive Rule54SubpoenaServiceMethod2026 (L5396)
- inductive Rule54AgreedCopyTransmission2026 (L5404)
- structure Rule54CriminalSubpoena2026 (L5413)
- def Rule54ServiceMethodConditions2026 (L5445)
- def ValidRule54CriminalSubpoena2026 (L5455)
- theorem rule54_substituted_service_requires_qualified_recipient (L5485)
- theorem rule54_affixing_requires_closed_premises (L5496)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5508)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5519)
- structure Rule54ChangeOfTrialPlace2026 (L5530)
- def ValidRule54ChangeOfTrialPlace2026 (L5536)
- structure Rule54CommittedForSentence2026 (L5544)
- def ValidRule54CommittedForSentence2026 (L5549)
- structure Rule54UnpaidContemptFineWarrant2026 (L5554)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5561)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5574)
- def ValidClassActionDefinition2025 (L5581)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5594)
- def ValidRule41AMediationElectionNotice2025 (L5609)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L11657)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L11667)

### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway

**Declarations:** 7
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.

- structure Rule8RestitutionSecurityDemand (L1494)
- def ValidRule8RestitutionSecurityDemand (L1500)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1506)
- structure Rule8PrincipalCaseGateway (L1513)
- def MayEnterRule8PrincipalCase (L1520)
- theorem rule8_principal_case_requires_payment_or_security_default (L1525)
- theorem rule8_security_default_is_not_inferred_without_demand (L1532)

### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8IssuanceAndDocuments (L1269)
- def ValidRule8IssuanceAndDocuments (L1276)
- theorem rule8_3_requires_all_foundation_documents_served (L1282)

### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PlaintiffSetDown (L1288)
- def ValidRule8PlaintiffSetDown (L1292)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1295)

### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response

**Declarations:** 3
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8DefendantResponse (L1301)
- def ValidRule8DefendantResponse (L1308)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1315)

### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence

**Declarations:** 4
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).

- structure Rule8PrincipalCasePleadingSequence (L1365)
- def ValidRule8PrincipalCasePleadingSequence (L1375)
- theorem rule8_11_timely_notice_deems_combined_summons (L1391)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1400)

### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion

**Declarations:** 5
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.

- structure Rule8OralEvidenceDiscretion (L1441)
- def MayHearRule8OralEvidence (L1445)
- def Rule8OralEvidenceNormativeForce (L1448)
- theorem rule8_oral_evidence_power_is_discretionary (L1450)
- theorem rule8_oral_evidence_requires_relevant_issue (L1453)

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

**Declarations:** 4  
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)

- structure NonLiquidatedDefaultJudgment (L288)
- def MaySeekNonLiquidatedDefaultJudgment (L294)
- structure RescissionForGoodCause (L300)
- def MayApplyForRule31Rescission (L306)

### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment

**Declarations:** 3  
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)

- inductive SummaryJudgmentClaim (L311)
- structure SummaryJudgmentApplication (L318)
- def MayApplyForSummaryJudgment (L324)

### lean/TrialAndRemedialModels.lean — Rule 33 — special cases and separation of issues

**Declarations:** 4  
**Rule/source references:** [Rule 33, source line 2354](../Uniform-Rules-of-Court.md#L2354)

- structure SpecialCaseStatement (L16)
- def ValidSpecialCase (L24)
- structure SeparateIssueOrder (L29)
- def Rule33SeparateIssuePower (L36)

### lean/TrialAndRemedialModels.lean — Rule 34 — offers and tenders

**Declarations:** 6  
**Rule/source references:** [Rule 34, source line 2398](../Uniform-Rules-of-Court.md#L2398)

- structure SettlementOffer (L42)
- def ValidSettlementOffer (L51)
- def ValidOfferAcceptance (L56)
- structure AcceptedOfferDefault (L59)
- def MayApplyForJudgmentOnAcceptedOffer (L63)
- def WithoutPrejudiceOfferProtectedBeforeJudgment (L67)

### lean/TrialAndRemedialModels.lean — Rule 34A — interim payments

**Declarations:** 3  
**Rule/source references:** [Rule 34A, source line 2491](../Uniform-Rules-of-Court.md#L2491)

- structure InterimPaymentApplication (L73)
- def InterimPaymentThreshold (L84)
- def InterimPaymentMayBeOrdered (L94)

### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving

**Declarations:** 11  
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)

- structure AdministrativeArchiving (L100)
- def Rule37BArchivingTrigger (L107)
- def RegistrarMayArchive (L112)
- structure ArchivingExtension (L115)
- def ValidArchivingExtension (L121)
- structure Rule37BArchiveTrigger (L128)
- def ValidRule37BArchiveTrigger (L138)
- structure Rule37BExtensionApplication (L150)
- def ValidRule37BExtensionApplication (L156)
- structure Rule37BExtensionOrder (L163)
- def ValidRule37BExtensionOrder (L172)

### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee

**Declarations:** 19  
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384)

- structure RefereeReferral (L182)
- def ValidRefereeReferral (L203)
- structure RefereeInvestigationReport (L221)
- def ValidRefereeInvestigationReport (L228)
- def CourtMayDetermineRefereeRemuneration (L236)
- structure ThingProductionSubpoena (L242)
- def ValidThingProductionSubpoena (L255)
- structure CommissionEvidenceOrder (L267)
- def ValidCommissionEvidenceOrder (L274)
- structure CommissionWitnessSubpoena (L279)
- def ValidCommissionWitnessSubpoena (L284)
- structure CommissionerOralEvidenceProcedure (L288)
- def ValidCommissionerOralEvidenceProcedure (L296)
- structure CommissionerAdmissibilityObjection (L304)
- def ValidCommissionerAdmissibilityObjection (L309)
- structure CommissionEvidenceRecord (L314)
- def ValidCommissionEvidenceRecord (L322)
- structure AudiovisualLinkDefinition (L330)
- def ValidAudiovisualLinkDefinition (L334)

### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission

**Declarations:** 3  
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)

- inductive Rule42Ground (L339)
- structure Rule42Application (L345)
- def ValidRule42Application (L352)

### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief

**Declarations:** 8  
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)

- inductive InterimMatrimonialRelief (L359)
- structure Rule43Application (L366)
- def Rule43RespondentBarred (L384)
- def ValidRule43Papers (L387)
- structure Rule43SummaryHearing (L401)
- def ValidRule43SummaryHearing (L411)
- structure Rule43VariationApplication (L418)
- def ValidRule43VariationApplication (L424)

### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service

**Declarations:** 2  
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)

- structure MatrimonialProcessService (L432)
- def ValidMatrimonialProcessService (L437)

### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence

**Declarations:** 4  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- structure MedicalExaminationNotice (L444)
- def ValidMedicalExaminationNotice (L461)
- structure ExpertEvidenceNotice (L474)
- def ValidExpertEvidenceNotice (L487)

### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden

**Declarations:** 36  
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)

- structure TrialNonAppearance (L501)
- def Rule39PlaintiffAbsentRemedy (L515)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L518)
- def Rule39DefendantAbsentClaimProof (L522)
- def Rule39DefaultingDefendantMayAppear (L529)
- structure TrialAbsolutionApplication (L536)
- def ValidTrialAbsolutionApplication (L547)
- structure TrialOnusRuling (L558)
- def ValidTrialOnusRuling (L565)
- structure TrialSplitOnusSequence (L571)
- def ValidTrialSplitOnusSequence (L583)
- structure TrialThirdPartySequence (L594)
- def ValidTrialThirdPartySequence (L601)
- structure TrialClosingAddresses (L608)
- def ValidTrialClosingAddresses (L614)
- structure TrialWitnessAdvocateLimit (L619)
- def ValidTrialWitnessAdvocateLimit (L624)
- structure TrialProceedingsRecord (L628)
- def ValidTrialProceedingsRecord (L641)
- structure TrialStenographerOath (L651)
- def ValidTrialStenographerOath (L656)
- structure TrialTransferToMagistratesCourt (L660)
- def ValidTrialTransferToMagistratesCourt (L667)
- structure TrialCostsPenalty (L674)
- def ValidTrialCostsPenalty (L681)
- structure TrialPlaintiffAbsentOutcome (L690)
- def ValidTrialPlaintiffAbsentOutcome (L698)
- def CourtMayGrantFinalJudgmentForDefendant (L704)
- structure TrialClaimRoleEquivalence (L709)
- def ValidTrialClaimRoleEquivalence (L714)
- structure TrialOpeningStatement (L720)
- def ValidTrialOpeningStatement (L725)
- structure TrialProcedureVariation (L729)
- def ValidTrialProcedureVariation (L733)
- structure TrialJudgeAdvocateConference (L737)
- def ValidTrialJudgeAdvocateConference (L742)

### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement

**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)

- structure WithdrawalOfProceedings (L750)
- def ValidWithdrawal (L757)
- structure WrittenSettlementEnforcement (L761)
- def MayApplyForSettlementJudgment (L768)
- structure WithdrawalCosts (L776)
- def ValidWithdrawalCosts (L783)
- structure AbandonmentOfJudgment (L792)
- def ValidAbandonmentOfJudgment (L799)
- structure SettlementOrPostponementNotice (L807)
- def ValidSettlementOrPostponementNotice (L811)
- structure Rule42VariationScope (L817)
- def ValidRule42VariationScope (L824)
- structure Rule47SecurityOrder (L831)
- def ValidRule47SecurityOrder (L848)
- structure ExecutionCostsOnWrit (L862)
- def ValidExecutionCostsOnWrit (L869)
- structure MovableExecutionDistribution (L876)
- def ValidMovableExecutionDistribution (L888)
- structure MovableAttachmentCustody (L902)
- def ValidMovableAttachmentCustody (L910)
- structure SheriffReturnAndInventory (L919)
- def ValidSheriffReturnAndInventory (L923)
- structure IncorporealAttachment (L928)
- def ValidIncorporealAttachment (L940)
- structure GarnisheeDebtAttachment (L951)
- def ValidGarnisheeDebtAttachment (L972)
- structure ResidentialExecutionSafeguards (L990)
- def ValidResidentialExecutionSafeguards (L1022)

### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts

**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)

- structure MagistratesCivilAppeal (L1053)
- def ValidMagistratesCivilAppeal (L1065)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1078)

### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice

**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)

- structure ReviewApplication (L1088)
- def ValidReviewApplication (L1096)

### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders

**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)

- structure OrderSuspension (L1106)
- def ValidOrderSuspension (L1112)

### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs

**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1119)
- def MayApplyForSecurityOrder (L1126)
- structure Rule47RegistrarAmountDecision (L1135)
- def Rule47RegistrarAmountDecisionCompliant (L1140)
- structure Rule47SecurityApplicationAndRemedy (L1145)
- def Rule47SecurityApplicationAndRemedyCompliant (L1156)
- structure Rule47SecurityFormAndIncrease (L1167)
- def Rule47SecurityFormAndIncreaseCompliant (L1177)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L1188)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L1195)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1300)
- def ValidSwornTranslatorAdmission (L1306)
- structure ForeignLanguageDocument (L1311)
- def ValidForeignDocumentTranslation (L1318)
- structure CourtInterpreter (L1324)
- def ValidCourtInterpretation (L1329)

- structure Rule59TranslatorAdmissionAndRegistration (L1336)
- def Rule59AdmissionAndRegistrationCompliant (L1349)
- structure Rule60CertifiedTranslationEffect (L1362)
- def Rule60CertifiedTranslationEffectCompliant (L1373)
- structure Rule61InterpreterSafeguardsAndCosts (L1382)
- def Rule61InterpreterAndCostsCompliant (L1398)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1415)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1422)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1430)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L1439)
- def ValidHearingBundle (L1447)

- structure Rule62FilingAndInspection (L1515)
- def Rule62FilingAndInspectionCompliant (L1534)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L1594)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L1456)
- def SufficientForeignAuthentication (L1467)

- structure Rule63ForeignDocumentExceptions (L1550)
- def Rule63ForeignDocumentExceptionsCompliant (L1561)
- theorem rule63_no_seal_requires_officer_certificate (L1600)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L1480)
- def RegistrarMayDestroyDocuments (L1486)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L1493)
- def CommissionerEligibleForOtherDivisionEnrolment (L1497)

- structure Rule65CommissionerAppointmentAndNotice (L1573)
- def Rule65CommissionerAppointmentCompliant (L1582)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L1609)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 5  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L1503)
- def WritRemainsExecutable (L1508)

- structure Rule66WritPrescriptionStatus (L1639)
- def Rule66ExecutionWithoutRenewalPermitted (L1644)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L1649)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L1658)
- def ValidCostsAssessment (L1664)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 2  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L1672)
- def ValidIndigentLitigantApplication (L1681)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L1691)
- def ExemptFromOpposingPartySecurity (L1695)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 5  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L1700)
- def RequiredCriminalRecordTransfer (L1705)

- structure Rule64ACriminalArchiveScope (L1619)
- def Rule64ACriminalArchiveTransferCompliant (L1625)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L1631)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L1711)
- def ValidRule71Disposition (L1715)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 8  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257)

- structure TrialSubpoena (L1722)
- def ValidTrialSubpoena (L1727)
- structure DocumentProductionSubpoena (L1731)
- def ValidDocumentProduction (L1743)
- structure AffidavitEvidenceException (L1752)
- def AffidavitEvidencePermitted (L1757)
- structure AudiovisualEvidenceApplication (L1761)
- def ValidAudiovisualEvidenceApplication (L1769)

### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management

**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)

- structure JudicialCaseManagementDesignation (L1779)
- def SubjectToJudicialCaseManagement (L1784)
- structure TrialReadinessCertification (L1790)
- def ValidTrialReadinessCertification (L1798)
- structure CaseManagementConferencePreparation (L1807)
- def ValidCaseManagementConferencePreparation (L1814)
- structure CaseManagementJudicialSeparation (L1822)
- def ValidCaseManagementJudicialSeparation (L1826)
- structure CaseManagementComplianceLetter (L1832)
- def ValidCaseManagementComplianceLetter (L1839)
- def TrialMayProceedInJudiciallyManagedCase (L1847)
- structure CaseManagementDiscoveryDirection (L1851)
- def ValidCaseManagementDiscoveryDirection (L1855)
- structure CaseManagementConferenceNotice (L1860)
- def ValidCaseManagementConferenceNotice (L1867)
- structure CaseManagementConferenceMinute (L1875)
- def ValidCaseManagementConferenceMinute (L1883)
- structure CaseManagementDetailedIssuesStatement (L1892)
- def ValidCaseManagementDetailedIssuesStatement (L1897)
- structure CaseManagementPreTrialMeetingAgenda (L1902)
- def ValidCaseManagementPreTrialMeetingAgenda (L1914)
- structure CaseManagementConferenceJudgeEngagement (L1927)
- def ValidCaseManagementConferenceJudgeEngagement (L1934)
- structure CaseManagementConferenceDecision (L1942)
- def ValidCaseManagementConferenceDecision (L1957)
- structure CaseManagementRecordForTrial (L1967)
- def ValidCaseManagementRecordForTrial (L1975)
- structure CaseManagementFailureCosts (L1983)
- def ValidCaseManagementFailureCosts (L1987)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L1991)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L1997)
- def ValidHighCourtAppealLeave (L2003)
- structure HighCourtAppealNotice (L2008)
- def ValidHighCourtAppealNotice (L2015)
- structure HighCourtAppealSetDown (L2021)
- def ValidHighCourtAppealSetDown (L2030)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L2048)
- structure Rule49AppealSecurity (L2053)
- def ValidRule49AppealSecurity (L2061)
- theorem rule49_security_is_not_automatic (L2067)
- theorem rule49_security_requires_good_cause (L2074)
- theorem rule49_registrar_fixes_ordered_security_amount (L2081)
- structure Rule49RecordSecurityInteraction (L2091)
- def ValidRule49RecordSecurityInteraction (L2097)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2104)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2123)
- def ValidMagistratesCriminalAppealNotice (L2128)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2135)
- def ValidSupremeCourtCriminalAppealRecord (L2142)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2152)
- def ValidInterpleaderNotice (L2162)
- inductive Rule58SubjectMatter (L1207)
- structure Rule58StakeSecurity (L1213)
- def Rule58StakeSecurityCompliant (L1225)
- structure Rule58ClaimantResponse (L1239)
- def Rule58ClaimantResponseCompliant (L1249)
- structure Rule58CourtDirections (L1258)
- def Rule58CourtDirectionsCompliant (L1267)
- structure Rule58ActionStay (L1273)
- def Rule58ActionStayCompliant (L1278)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1283)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1290)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2174)
- def ValidLawChallengeJoinder (L2178)
- structure RulesBoardChallenge (L2182)
- def ValidRulesBoardChallenge (L2187)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2194)
- def ValidExecutionWritIssue (L2199)
- def CostsMayBeIncludedInExecutionProcess (L2202)
- structure MovableAttachment (L2206)
- def ValidMovableAttachment (L2216)
- structure MovableExecutionSale (L2223)
- def ValidMovableExecutionSale (L2232)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2243)
- def ValidCriminalFullCourtAppeal (L2254)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2268)
- def rule67FeeCents (L2275)
- theorem rule67_certificate_fee_is_two_rand (L2279)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2282)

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

- structure CircuitCriminalProcess (L52)
- def ValidCircuitCriminalProcess (L62)
- structure CriminalContemptFineExecution (L71)
- def ValidCriminalContemptFineExecution (L78)
- structure CriminalChangeOfTrialPlaceApplication (L85)
- def ValidCriminalChangeOfTrialPlaceApplication (L89)
- def CourtMayOrderChangeOfTrialPlace (L93)
- structure CircuitCourtClosingWarrantReturn (L97)
- def ValidCircuitCourtClosingWarrantReturn (L102)
- structure CircuitExecutionAfterRecordDeposit (L108)
- def ValidCircuitExecutionAfterRecordDeposit (L113)
- structure CircuitContemptFineReturn (L119)
- def ValidCircuitContemptFineReturn (L124)
- structure CircuitTownFineReturn (L129)
- def ValidCircuitTownFineReturn (L139)
- structure CircuitMultiMagisterialDistrictClerk (L146)
- def ValidCircuitMultiMagisterialDistrictClerk (L150)
- structure PoliceOfficerCriminalService (L155)
- def ValidPoliceOfficerCriminalService (L160)

### lean/CriminalAndTariffModels.lean — Rule 56 — general criminal proceedings

**Declarations:** 5  
**Rule/source references:** [Rule 56, source line 5437](../Uniform-Rules-of-Court.md#L5437)

- inductive Rule39CriminallyExtendedSubrule (L167)
- def criminallyExtendedRule39Subrules (L175)
- theorem rule56_extends_exactly_five_rule39_subrules (L178)
- structure CriminalRule39Extension (L182)
- def ValidCriminalRule39Extension (L186)

### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship

**Declarations:** 18  
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)

- structure CuratorAdLitemApplication (L192)
- def ValidCuratorAdLitemApplication (L215)
- structure CuratorAdLitemReport (L236)
- def ValidCuratorAdLitemReport (L250)
- structure CuratorshipReleaseNotice (L262)
- def ValidCuratorshipReleaseNotice (L268)
- structure CuratorAdLitemAppointmentDecision (L274)
- def ValidCuratorAdLitemAppointmentDecision (L283)
- structure CuratorshipMasterReferral (L290)
- def ValidCuratorshipMasterReferral (L301)
- structure CuratorshipHearingSetDown (L312)
- def ValidCuratorshipHearingSetDown (L321)
- structure CuratorshipFinalOrder (L329)
- def ValidCuratorshipFinalOrder (L339)
- structure CuratorBonisDisabilityApplication (L346)
- def ValidCuratorBonisDisabilityApplication (L351)
- structure CuratorshipReleaseHearingDecision (L357)
- def ValidCuratorshipReleaseHearingDecision (L368)

### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act

**Declarations:** 9  
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)

- inductive CuratorOrderApplication (L380)
- structure OrganisedCrimeCuratorApplication (L387)
- def ValidOrganisedCrimeCuratorApplication (L399)
- structure OrganisedCrimeCuratorInterlocutoryApplication (L410)
- def ValidOrganisedCrimeCuratorInterlocutoryApplication (L414)
- structure OrganisedCrimeCuratorPowersConfirmation (L418)
- def ValidOrganisedCrimeCuratorPowersConfirmation (L424)
- structure OrganisedCrimeCuratorCourtDecision (L430)
- def ValidOrganisedCrimeCuratorCourtDecision (L441)

### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation

**Declarations:** 12  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- inductive SheriffTariffItem (L449)
- def sheriffTariffCents (L459)
- structure SheriffAccount (L467)
- def ValidSheriffAccount (L480)
- structure SheriffSeparateDocumentFee (L491)
- def ValidSheriffSeparateDocumentFee (L497)
- structure SheriffAttemptedServiceFee (L503)
- def ValidSheriffAttemptedServiceFee (L507)
- def sheriffTravelAllowanceCents (L512)
- def sheriffTravelAllowanceCentsForMetres (L515)
- structure UrgentSheriffInstruction (L518)
- def ValidUrgentSheriffInstruction (L525)

### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- structure IntermediaryCourtFee (L532)
- def ValidIntermediaryCourtFee (L538)
- structure IntermediaryTravelClaim (L543)
- def ValidIntermediaryTravelClaim (L556)
- structure IntermediarySubsistenceClaim (L566)
- def ValidIntermediarySubsistenceClaim (L580)

### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession

**Declarations:** 41  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)

- def rule68PercentOfCents (L595)
- def rule68ImmovableSaleCommissionCents (L598)
- def rule68MovableSaleCommissionCents (L609)
- def rule68MovablePaymentOnPresentationCommissionCents (L616)
- def rule68MovableWithdrawalAfterAttachmentCommissionCents (L621)
- def rule68MovablePaymentAfterAttachmentCommissionCents (L626)
- def rule68MoneyExecutionCommissionCents (L631)
- theorem rule68_immovable_sale_commission_has_R3000_minimum (L634)
- theorem rule68_immovable_sale_commission_has_R40000_cap (L637)
- theorem rule68_movable_sale_commission_has_R14444_cap (L640)
- theorem rule68_movable_payment_commission_has_R106_minimum (L643)
- theorem rule68_movable_payment_commission_has_R1032_cap (L646)
- structure SheriffTravelOrigin (L649)
- def ValidSheriffTravelOrigin (L656)
- structure SheriffSharedJourneyAllocation (L664)
- def ValidSheriffSharedJourneyAllocation (L669)
- structure SheriffPostageCharge (L675)
- def ValidSheriffPostageCharge (L680)
- structure SheriffPossessionCharge (L684)
- def ValidSheriffPossessionCharge (L695)
- structure SheriffInventoryCharge (L702)
- def ValidSheriffInventoryCharge (L709)
- inductive Rule68ChargeUnit (L718)
- structure Rule68FixedTariffEntry (L734)
- def rule68FixedTariffCatalogue (L741)
- theorem rule68_fixed_tariff_catalogue_has_fifty_one_entries (L795)
- structure Rule68TariffBlankEntry (L803)
- def rule68TariffBlankEntries (L809)
- theorem rule68_tariff_blank_entries_are_source_confirmed (L814)
- theorem rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs (L818)
- theorem rule68_tariff_item_10_is_blank_in_both_substituted_tariffs (L823)
- def rule68TariffSourceGaps (L828)
- theorem rule68_tariff_source_gaps_are_empty (L830)
- structure Rule68CriminalCourtAttendance (L834)
- def ValidRule68CriminalCourtAttendance (L838)
- structure Rule68InsuranceCharge (L842)
- def ValidRule68InsuranceCharge (L847)
- structure Rule68ThirdPartyMovableClaim (L851)
- def ValidRule68ThirdPartyMovableClaim (L857)
- structure Rule68BankCharge (L863)
- def ValidRule68BankCharge (L868)

### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff

**Declarations:** 6  
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)

- inductive PractitionerFeeScale (L875)
- def practitionerFeePerQuarterHourCents (L881)
- structure MultiplePractitionerFees (L886)
- def ValidMultiplePractitionerFees (L891)
- structure PractitionerReservationFee (L896)
- def ValidPractitionerReservationFee (L903)

### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs

**Declarations:** 18  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)

- def rule70CountableDays (L918)
- structure TaxationNoticeAndObjection (L921)
- def ValidTaxationNoticeAndObjection (L934)
- structure TaxingMasterDecision (L945)
- def ValidTaxingMasterDecision (L962)
- def Rule70EffectivePageWordCount (L975)
- def Rule70PageMeetsMinimumWordCount (L978)
- theorem first_schedule_forms_are_exempt_from_rule70_page_minimum (L983)
- structure Rule70MultipleAttorneyTaxation (L989)
- def ValidRule70MultipleAttorneyTaxation (L994)
- structure Rule70ContemptCostHearing (L1000)
- def ValidRule70ContemptCostHearing (L1005)
- theorem rule69_scale_A_is_R375_per_quarter (L1010)
- theorem rule69_scale_B_is_R750_per_quarter (L1013)
- theorem rule69_scale_C_is_R1125_per_quarter (L1016)
- theorem rule70_excluded_taxation_period_dates_are_not_counted (L1019)
- theorem sheriff_travel_distance_rounds_up_to_next_kilometre (L1023)
- theorem sheriff_travel_exact_kilometres_are_not_rounded_twice (L1027)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation

**Declarations:** 45  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)

- inductive Rule70TariffSection (L1039)
- inductive Rule70TariffUnit (L1043)
- structure Rule70TariffEntry (L1057)
- def rule70TariffCatalogue (L1067)
- structure Rule70TaxationJurisdiction (L1099)
- def ValidRule70TaxationJurisdiction (L1108)
- structure Rule70TaxationDocumentRequest (L1116)
- def ValidRule70TaxationDocumentRequest (L1120)
- structure Rule70WitnessPreparationFee (L1125)
- def ValidRule70WitnessPreparationFee (L1130)
- structure Rule70BillDraftingCertificate (L1134)
- def ValidRule70BillDraftingCertificate (L1140)
- structure Rule70BillDraftingTaxingDecision (L1147)
- def ValidRule70BillDraftingTaxingDecision (L1157)
- structure Rule70WastedCosts (L1167)
- def ValidRule70WastedCosts (L1174)
- structure Rule70TaxationMisbehaviour (L1181)
- def ValidRule70TaxationMisbehaviour (L1188)
- inductive Rule70HistoricalTariffRegime (L1207)
- def rule70HistoricalIncreasePercent (L1216)
- def rule70SectionIExcludedFromHistoricalIncrease (L1228)
- def rule70Uses1993Tariff (L1237)
- theorem rule70_1993_tariff_replaces_legacy_percentage_regimes (L1240)
- theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent (L1243)
- theorem rule70_1985_to_1989_increase_rate_is_unverified (L1246)
- theorem rule70_1985_to_1989_section_i_exclusion_is_unverified (L1249)
- theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift (L1252)
- theorem rule70_no_legacy_increase_before_september_1984 (L1255)
- theorem rule70_legacy_increase_after_1989_is_seventy_percent (L1258)
- theorem rule70_legacy_increase_after_1991_is_one_hundred_percent (L1261)
- def rule70BillDrawingPercentage (L1265)
- def rule70TaxationFirstTierPercentage (L1267)
- def rule70TaxationSecondTierPercentage (L1268)
- def rule70TaxationBalancePercentage (L1269)
- def rule70TaxationFirstThresholdCents (L1270)
- def rule70TaxationSecondThresholdCents (L1271)
- def rule70Rule67ACostOrderIncreasePercentage (L1273)
- theorem rule70_bill_drawing_percentage_is_eleven (L1275)
- theorem rule70_taxation_tiers_are_eleven_six_three (L1278)
- theorem rule70_taxation_tiers_each_cover_ten_thousand_rand (L1283)
- theorem rule70_tariff_catalogue_has_twenty_eight_entries (L1287)
- theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions (L1290)
- def rule70SectionAComplexitySensitiveItems (L1294)
- structure Rule70DiscretionaryFeeAssessment (L1297)
- def ValidRule70DiscretionaryFeeAssessment (L1305)

### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025

**Declarations:** 5  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)

- def updateRule70TariffEntry2025 (L1322)
- def rule70TariffCatalogueEffective2025 (L1353)
- theorem rule70_effective_2025_tariff_preserves_catalogue_size (L1356)
- theorem rule70_section_d_item4_is_a_deleted_historical_entry (L1366)
- theorem rule70_section_d_item4_is_not_source_omission (L1371)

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

- def rule6FiveCourtDayDeadlineSpecification (L10081)
- def rule6NoAnswerSetDownApplicationExpiry (L10085)
- def rule6AfterReplySetDownApplicationExpiry (L10090)
- def rule6NoReplySetDownApplicationExpiry (L10095)
- def rule6QuestionOfLawSetDownApplicationExpiry (L10100)
- def rule6AllocatedDateNoticeExpiry (L10105)
- def rule6FiveDayDeadlineSatisfied (L10110)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L10117)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L10122)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L10127)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L10132)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L10137)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L10142)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L10147)
- theorem rule6_after_reply_accepts_fifth_court_day (L10152)
- theorem rule6_after_reply_rejects_sixth_court_day (L10157)
- theorem rule6_no_reply_accepts_fifth_court_day (L10162)
- theorem rule6_no_reply_rejects_sixth_court_day (L10167)
- theorem rule6_question_of_law_accepts_fifth_court_day (L10172)
- theorem rule6_question_of_law_rejects_sixth_court_day (L10177)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L10182)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L10187)


### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment

**Declarations:** 3  
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)

- structure HistoricalRule68TariffAmendment (L1384)
- def gnR8101986Rule68Item3a (L1393)
- theorem gn_r810_1986_rule68_item3a_rate_substitution (L1401)


## Historical Rule 70(10) percentage amendment — GN R.2164/1987

- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.


### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment

**Declarations:** 3  
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)

- structure HistoricalRule70PercentageAmendment (L1416)
- def gnR21641987Rule70Subrule10 (L1424)
- theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i (L1431)


### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess

**Declarations:** 31  
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)

- structure Rule2CourtSittings (L10210)
- def ValidRule2CourtSittings (L10237)
- theorem rule2_terms_notice_requires_publication_and_posting (L10262)
- theorem rule2_non_court_start_moves_to_next_court_day (L10270)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L10278)
- theorem rule2_recess_preserves_minimum_judicial_availability (L10286)
- theorem rule2_other_time_direction_requires_threshold (L10298)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L10306)
- def Rule2MayDirectAtOtherTime (L10320)
- def Rule2MayDirectAtOtherTimeDuringRecess (L10325)
- def Rule2MayDirectAtOtherPlace (L10329)
- theorem rule2_other_time_threshold_confers_discretionary_power (L10335)
- theorem rule2_directed_business_requires_sitting_and_discharge (L10340)
- theorem rule2_recess_is_within_alternative_time_discretion (L10349)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L10356)
- def rule2AllConditionsWitness (L10366)
- theorem rule2_all_conditions_positive_witness_is_valid (L10390)
- def rule2AdjustedTermBoundaryWitness (L10396)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L10403)
- def rule2StartWithoutForwardAdjustmentWitness (L10407)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L10411)
- def rule2EndWithoutBackwardAdjustmentWitness (L10416)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L10420)
- def rule2RecessWithoutJudgeAvailabilityWitness (L10425)
- theorem rule2_rejects_recess_without_available_judge (L10429)
- def rule2OtherTimeWithoutThresholdWitness (L10434)
- theorem rule2_rejects_other_time_direction_without_threshold (L10438)
- def rule2OtherPlaceWithoutSection6_7Witness (L10443)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L10447)
- def rule2NonRecessIntervalWitness (L10452)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L10456)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5635)
- inductive Rule3Transaction (L5642)
- structure Rule3RegistryAccess (L5649)
- def Rule3OrdinaryOfficeHours (L5656)
- def Rule3RestrictedFilingHours (L5660)
- def Rule3IsRestrictedTransaction (L5664)
- def Rule3OrdinarilyOpen (L5667)
- def Rule3MayAcceptAtAnyTime (L5674)
- def Rule3MustAcceptByJudicialDirection (L5677)
- def Rule3PermittedAccess (L5680)
- theorem rule3_saturday_is_not_ordinary_office_day (L5683)
- theorem rule3_sunday_is_not_ordinary_office_day (L5688)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5693)
- theorem rule3_process_filing_closes_at_15h (L5698)
- theorem rule3_judicial_direction_requires_acceptance (L5709)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5714)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5721)
- def Rule5InstitutingServicePermitted (L5726)
- structure Rule5LeaveApplication (L5730)
- def Rule5ValidLeaveApplication (L5739)
- structure Rule5LeaveOrder (L5746)
- def Rule5ValidPublicationOrder (L5754)
- structure Rule5NonInstitutingDocumentRequest (L5760)
- def Rule5ValidNonInstitutingLeaveRoute (L5768)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5775)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5784)
- theorem rule5_publication_requires_form1_approval_and_signature (L5791)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5799)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5811)
- def Rule10ACompliantChallenge (L5819)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5827)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5833)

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

- inductive Rule4ServiceMethod (L5918)
- structure Rule4ServiceFacts (L5936)
- def Rule4ValidServiceMethod (L5957)
- theorem rule4_residence_service_requires_adult_in_charge (L5990)
- theorem rule4_employment_service_requires_adult_in_authority (L5997)
- theorem rule4_domicilium_left_only_when_no_person_present (L6004)
- theorem rule4_company_affixing_requires_no_willing_employee (L6011)
- theorem rule4_written_agent_requires_written_authority (L6018)
- theorem rule4_joint_representatives_each_must_be_served (L6025)
- inductive Rule4ServiceDocumentKind (L6260)
- inductive Rule4Day (L6267)
- structure Rule4ServiceTiming (L6272)
- def Rule4SundayServicePermitted (L6278)
- def Rule4TimingCompliant (L6283)
- theorem rule4_sunday_civil_process_requires_direction (L6287)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6298)
- structure Rule4ExplanationAndReturn (L6304)
- def Rule4ExplanationDutySatisfied (L6308)
- theorem rule4_service_requires_explanation_and_record (L6312)
- structure Rule4AlternativeDirections (L6318)
- def Rule4AlternativeDirectionValid (L6325)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L6332)
- inductive Rule4ServiceProof (L6338)
- structure Rule4ProofFacts (L6344)
- def Rule4ProofOfServiceValid (L6352)
- theorem rule4_sheriff_service_proved_by_return (L6360)
- theorem rule4_non_sheriff_service_requires_affidavit (L6367)
- structure Rule4InitiatingApplicationAttorneyService (L6035)
- def Rule4AttorneyOfRecordServicePermitted (L6040)
- inductive Rule4ListedForeignServiceCountry (L6046)
- structure Rule4ForeignServiceAuthority (L6061)
- def Rule4ForeignServiceAuthorityCompliant (L6077)
- structure Rule4ForeignServiceTransmission (L6093)
- def Rule4ForeignServiceTransmissionCompliant (L6102)
- structure Rule4ForeignServiceProof (L6112)
- def Rule4ForeignServiceProofCompliant (L6124)
- structure Rule4IncomingForeignServiceRequest (L6136)
- def Rule4IncomingForeignServiceRequestCompliant (L6151)
- structure Rule4ServiceProofFilingAndStateService (L6168)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6182)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6196)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6204)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6211)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6218)
- structure Rule4DomesticServiceReturnDetails (L6228)
- def Rule4DomesticServiceReturnDetailsCompliant (L6232)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6245)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 12  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6533)
- inductive Rule17SummonsForm (L6538)
- def Rule17RequiredSummonsForm (L6543)
- structure Rule17SummonsParticulars (L6548)
- def Rule17SummonsFormCompliant (L6554)
- theorem rule17_liquidated_demand_uses_form9 (L6560)
- theorem rule17_other_claim_uses_form10_with_particulars (L6568)
- structure Rule17SummonsAddressFacts (L6582)
- def Rule17SummonsAddressCompliant (L6597)
- structure Rule17ElectronicServiceElection (L6609)
- def Rule17ElectronicExchangePermitted (L6618)
- theorem rule17_alternative_service_election_requires_specified_method (L6625)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6633)
- def Rule18SignatureCompliant (L6677)
- def Rule18GeneralPleadingCompliant (L6683)
- def Rule18ContractParticularsCompliant (L6694)
- def Rule18DivorceParticularsCompliant (L6699)
- def Rule18DamagesParticularsCompliant (L6705)
- def Rule18ImpliedTermCircumstancesRequired (L6718)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6720)
- def Rule18NonComplianceIsIrregularStep (L6724)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6730)
- theorem rule18_written_contract_requires_copy (L6736)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6743)
- theorem rule18_death_claim_requires_birth_dates (L6755)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6761)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 6  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L6773)
- def Rule11CourtMayDirectFurtherProcedure (L6784)
- def Rule11CourtMayGiveSingleJudgment (L6787)
- def Rule11ValidConsolidation (L6790)
- theorem rule11_consolidation_requires_notice_and_party_application (L6798)
- theorem rule11_consolidated_actions_proceed_as_one (L6803)

**Proof boundary:** models party application, notice to interested parties, convenience threshold and consolidated-action/Rule 10 consequences. Court discretion over further procedure, costs and a single judgment is not exhaustive.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L6916)
- structure Rule14EntityProceedingFacts (L6922)
- def Rule14EntityMaySueOrBeSued (L6950)
- def Rule14PartnerParticularsCompliant (L6953)
- def Rule14PartnerNamingCompliant (L6960)
- def Rule14DeemedPartyCompliant (L6965)
- def Rule14StatusDisputeRoute (L6968)
- def Rule14AssociationParticularsCompliant (L6971)
- def Rule14PartnerExecutionSequence (L6977)
- def Rule14DissolutionContinuation (L6982)
- theorem rule14_partner_particulars_due_within_ten_days (L6986)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L6994)
- theorem rule14_dissolution_does_not_terminate_proceedings (L7002)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L7014)
- def Rule20DeclarationRequired (L7027)
- def Rule20DeclarationCompliant (L7031)
- theorem rule20_declaration_due_within_fifteen_days (L7039)
- structure Rule21FurtherParticulars (L7045)
- def Rule21RequestPermitted (L7058)
- def Rule21ReplyCompliant (L7062)
- def Rule21CourtApplicationAvailable (L7067)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L7071)
- theorem rule21_reply_due_within_ten_days (L7077)
- structure Rule22PleaFacts (L7083)
- def Rule22PleaDue (L7100)
- def Rule22PleaContentCompliant (L7106)
- def Rule22ReconventionPostponement (L7114)
- def Rule22UnansweredAllegationsDeemedAdmitted (L7118)
- theorem rule22_plea_requires_material_facts_and_responses (L7121)
- structure Rule23ExceptionOrStrikeOut (L7128)
- def Rule23ExceptionGround (L7145)
- def Rule23VaguenessNoticeCompliant (L7148)
- def Rule23ExceptionTimingCompliant (L7153)
- def Rule23ExceptionCompliant (L7159)
- def Rule23StrikeOutCompliant (L7164)
- theorem rule23_vague_exception_requires_prior_opportunity (L7172)
- theorem rule23_strike_out_requires_prejudice (L7179)
- structure Rule24ReconventionClaim (L7184)
- def Rule24DeliveryPermitted (L7196)
- def Rule24ReconventionCompliant (L7200)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L7207)
- theorem rule24_joining_other_persons_requires_leave (L7212)
- structure Rule25ReplicationSequence (L7218)
- def Rule25InitialResponseCompliant (L7232)
- def Rule25FurtherPleadingCompliant (L7238)
- def Rule25BareJoinderNeedsNoReplication (L7245)
- def Rule25IssueJoinedAndPleadingsClosed (L7248)
- theorem rule25_bare_joinder_does_not_require_replication (L7251)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L7257)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L7267)
- def Rule26AutomaticBar (L7278)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L7289)
- theorem rule26_other_pleading_requires_notice_before_bar (L7297)
- structure Rule27ExtensionApplication (L7306)
- def Rule27TimeReliefPermitted (L7319)
- def Rule27LateExtensionPermitted (L7322)
- def Rule27CondonationPermitted (L7325)
- def Rule27RuleNisiRevivalPermitted (L7328)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L7332)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L7337)
- structure Rule28AmendmentProcedure (L7342)
- def Rule28NoticeCompliant (L7360)
- def Rule28ObjectionCompliant (L7364)
- def Rule28UnopposedAmendmentPermitted (L7370)
- def Rule28CourtAuthorisedAmendmentCompliant (L7374)
- def Rule28ConsequentialAdjustmentCompliant (L7379)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L7383)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L7389)
- structure Rule29PleadingsClosureFacts (L7395)
- def Rule29PleadingsClosed (L7409)
- def Rule29TrialNoticeCompliant (L7416)
- def Rule29WrittenAgreementClosureCompliant (L7423)
- theorem rule29_written_closure_agreement_must_be_filed (L7428)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7434)
- structure Rule30IrregularProceedingRemedy (L7442)
- def Rule30ApplicationAdmissible (L7457)
- def Rule30CourtRemedy (L7466)
- def Rule30FurtherStepProhibited (L7470)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7475)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L7487)
- def Rule31ConfessionPermitted (L7496)
- def Rule31ConfessionJudgmentApplication (L7502)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7507)
- structure Rule31DefaultJudgmentFacts (L7514)
- def Rule31NonLiquidatedDefaultRoute (L7527)
- def Rule31DefaultHearingNoticeCompliant (L7533)
- def Rule31RescissionWithinTwentyDays (L7537)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7541)
- theorem rule31_default_rescission_window_is_twenty_days (L7547)
- structure Rule31RegistrarDefaultJudgment (L7552)
- def Rule31RegistrarRouteCompliant (L7565)
- def Rule31RegistrarReconsiderationCompliant (L7573)
- structure Rule31PaidJudgmentRescission (L7579)
- def Rule31PaidRescissionCompliant (L7589)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L7596)
- inductive Rule32EligibleClaim (L7604)
- structure Rule32SummaryJudgmentApplication (L7611)
- def Rule32ApplicationCompliant (L7623)
- structure Rule32DefenceToSummaryJudgment (L7634)
- def Rule32DefenceEstablished (L7643)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L7652)
- theorem rule32_bona_fide_defence_requires_full_particulars (L7658)
- structure Rule33SpecialCase (L7670)
- def Rule33SpecialCaseCompliant (L7684)
- structure Rule33SeparateQuestion (L7693)
- def Rule33SeparateQuestionPermitted (L7702)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L7706)
- structure Rule34OfferOrTender (L7714)
- def Rule34OfferValid (L7736)
- def Rule34AcceptanceTimelyOrAuthorised (L7746)
- def Rule34DefaultEnforcementAvailable (L7751)
- def Rule34WithoutPrejudiceConfidentiality (L7756)
- def Rule34CostsReconsiderationWindow (L7760)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L7764)
- theorem rule34_default_enforcement_requires_five_day_notice (L7774)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L7785)
- def Rule34AApplicationPermitted (L7806)
- def Rule34AApplicationEvidenceCompliant (L7812)
- def Rule34AInterimPaymentOrderPermitted (L7816)
- def Rule34AConfidentialityAndWithdrawal (L7824)
- def Rule34AFinalAdjustmentPermitted (L7828)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L7831)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L7836)
- theorem rule34a_withdrawal_requires_court_consent (L7843)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L8043)
- def Rule38WitnessSubpoenaCompliant (L8060)
- def Rule38DocumentProductionCompliant (L8064)
- def Rule38ThingProductionCompliant (L8072)
- structure Rule38AffidavitEvidence (L8080)
- def Rule38AffidavitEvidencePermitted (L8087)
- structure Rule38CommissionEvidence (L8091)
- def Rule38CommissionOrderPermitted (L8101)
- def Rule38CommissionRecordCompliant (L8105)
- structure Rule38AudiovisualEvidence (L8110)
- def Rule38AudiovisualOrderCompliant (L8120)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L8126)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L8131)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L8141)
- def Rule40ApplicationEligible (L8164)
- def Rule40ContinuationApplicationCompliant (L8168)
- def Rule40FinancialQualificationCompliant (L8173)
- def Rule40PractitionerAppointmentCompliant (L8178)
- def Rule40FreeProcessAndControl (L8183)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L8189)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L8194)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L8205)
- def Rule41WithdrawalPermitted (L8215)
- def Rule41WithdrawalCostsEffect (L8219)
- structure Rule41AbandonmentFacts (L8223)
- def Rule41AbandonmentCompliant (L8230)
- structure Rule41SettlementPerformance (L8235)
- def Rule41SettlementNotificationDuty (L8243)
- def Rule41SettlementJudgmentApplication (L8247)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L8252)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L8262)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 17  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L8272)
- def Rule42GroundForRelief (L8281)
- def Rule42ApplicationAndNoticeCompliant (L8287)
- theorem rule42_ambiguous_order_variation_limited_to_error (L8293)
- structure Rule43MatrimonialInterimRelief (L8299)
- def Rule43ReliefWithinScope (L8322)
- def Rule43ApplicationCompliant (L8328)
- def Rule43RespondentReplyCompliant (L8335)
- def Rule43DefaultBar (L8339)
- def Rule43HearingCompliant (L8342)
- def Rule43VariationPermitted (L8347)
- theorem rule43_respondent_reply_due_within_ten_days (L8351)
- theorem rule43_material_change_allows_variation (L8356)
- structure Rule44DivorceServiceAndContinuation (L8362)
- def Rule44ServiceCompliant (L8371)
- def Rule44PostponedUndefendedProceedingMayContinue (L8375)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L8379)

**Proof boundary:** models Rule 42 rescission/variation grounds and affected-party notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, default bar, hearing and variation on material change; and Rule 44 personal service and continuation of postponed undefended divorce/nullity matters. Detailed Rule 42 procedural remedies, Rule 43 evidence/costs and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rules 46 and 46A — immovable and residential execution

**Declarations:** 27  
**Rule/source references:** [Rule 46, Uniform Rules of Court, source transcription lines 4187–4490](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4187-L4490); [Rule 46A, lines 4491–4689](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4491-L4689).

- structure Rule46ImmovableExecution (L8390)
- def Rule46WritMayIssue (L8426)
- def Rule46WritContentCompliant (L8431)
- def Rule46AttachmentCompliant (L8435)
- def Rule46PreferentSaleGate (L8443)
- def Rule46SaleNoticeAndTimingCompliant (L8449)
- def Rule46ConditionsOfSaleCompliant (L8455)
- def Rule46DistributionCompliant (L8462)
- theorem rule46_writ_requires_movable_return_or_special_executability (L8470)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L8477)
- structure Rule46SheriffSaleAdministration (L8488)
- def Rule46SheriffSaleAdministrationCompliant (L8506)
- structure Rule46PurchaserDefaultAndEviction (L8523)
- def Rule46PurchaserDefaultCompliant (L8537)
- structure Rule46DistributionReview (L8551)
- def Rule46DistributionReviewCompliant (L8567)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L8582)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L8589)
- structure Rule46AResidentialExecution (L8601)
- def Rule46AApplicationCompliant (L8640)
- def Rule46APrimaryResidenceOrderPermitted (L8648)
- def Rule46ARespondentAndHearingCompliant (L8657)
- def Rule46AEvidenceCompliant (L8665)
- def Rule46AReservePriceAndAuctionReview (L8674)
- def Rule46ACourtPowers (L8681)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L8684)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L8694)

**Proof boundary:** models movable-process/special-executability gateway, writ identifiers, attachment notices, preferential-creditor sale gate, sale/advertisement/conditions/distribution deadlines, and Rule 46A primary-residence judicial oversight, alternative means, Form 2A notice/service, 10-day respondent affidavit, valuations/encumbrances, reserve-price factors and five-day post-auction report. Added sheriff access/locksmith safeguards, first-attaching-sheriff and good-cause venue controls, encumbrance investigation, title-document demands, conveyancer replacement authority, purchaser-default cancellation/eviction routes, and post-transfer distribution-plan objections and payout gates. Full execution exceptions, the detailed preference calculation and all Rule 46A court-discretion factors remain incomplete.

### lean/RuleSpecificModels.lean — Rules 47 and 48 — security for costs and taxation review

**Declarations:** 15  
**Rule/source references:** [Rule 47, Uniform Rules of Court, source transcription lines 4690–4722](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4690-L4722); [Rule 48, lines 4723–4795](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4723-L4795).

- structure Rule47SecurityForCosts (L8707)
- def Rule47DemandCompliant (L8728)
- def Rule47CourtApplicationAvailable (L8732)
- def Rule47SecurityFormCompliant (L8737)
- def Rule47LegalAidExemption (L8740)
- def Rule47RegistrarAmountDecisionFinal (L8745)
- theorem rule47_security_demand_requires_grounds_and_amount (L8749)
- theorem rule47_legal_aid_recipient_exempt_unless_court_directs (L8754)
- structure Rule48TaxationReview (L8763)
- def Rule48ReviewNoticeCompliant (L8784)
- def Rule48TaxingMasterCaseCompliant (L8794)
- def Rule48SubmissionsSequenceCompliant (L8798)
- def Rule48FurtherInformationCompliant (L8804)
- theorem rule48_review_notice_due_within_fifteen_days (L8809)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L8814)

**Proof boundary:** captures security-demand notice/grounds/amount, registrar amount determination/finality, 10-day non-compliance court application/stay, default remedies, registrar form/manner, increase of insufficient security and Rule 47A statutory legal-aid exemption; and taxation review within 15 days, required notice contents, 20-day stated case, R100 threshold/consent, 15/20/10-day submissions sequence, further-information route and costs discretion. Full costs/appeal details and source amendment reconciliation remain open.

### lean/RuleSpecificModels.lean — Rule 45 and Rule 45A — execution and suspension

**Declarations:** 28  
**Rule/source references:** [Rule 45, Uniform Rules of Court, current transcription lines 3928–4177](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3928-L4177); [Rule 45A, lines 4178–4182](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4178-L4182).

- structure Rule45ExecutionWrit (L8823)
- def Rule45WritIssueCompliant (L8841)
- def Rule45MovableAttachmentCompliant (L8845)
- def Rule45SheriffReturnCompliant (L8853)
- structure Rule45MovableSale (L8856)
- def Rule45MovableSaleCompliant (L8868)
- structure Rule45IncorporealAttachment (L8878)
- def Rule45IncorporealAttachmentComplete (L8891)
- structure Rule45GarnisheeAttachment (L8900)
- def Rule45GarnisheeAttachmentPermitted (L8917)
- def Rule45GarnisheeDefaultRemedy (L8921)
- def Rule45GarnisheeSafeguards (L8927)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L8933)
- theorem rule45_garnishee_default_requires_show_cause_route (L8939)
- structure Rule45SecurityUndertaking (L8949)
- def Rule45SecurityUndertakingCompliant (L8958)
- structure Rule45CustodyAndStorage (L8964)
- def Rule45CustodyAndStorageCompliant (L8971)
- structure Rule45MovableDistribution (L8977)
- def Rule45MovableDistributionCompliant (L8988)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L8997)
- def Rule45ThirdPartyRightsCompliant (L9004)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L9010)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L9016)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L9021)
- structure Rule45ASuspension (L9026)
- def Rule45ASuspensionPermitted (L9033)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L9037)

**Proof boundary:** partial coverage only. Additional models now cover the Form 19 security undertaking and sufficient surety, sheriff custody/storage costs where no undertaking is given, prior-hypothec and Rule 46 preference preservation, inter-sheriff sale notices/certificates, surplus/account/taxation, lien attachment, third-party real rights and the prohibition on sheriff purchases. Remaining omissions include full proof of every sale-notice and Consumer Protection Act condition, detailed garnishee costs/dispute adjudication, and complete Rule 46/46A interaction. Existing Rule 45 deadline models must be reconciled against current amended wording before being treated as authoritative.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L9048)
- def Rule1AEJusticeApplies (L9052)
- theorem rule1a_ejustice_applies_only_where_operational (L9055)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L9062)
- def Rule30AQualifyingDefault (L9074)
- def Rule30ANoticeAndApplicationPermitted (L9079)
- def Rule30ACourtRemedies (L9085)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L9089)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 14  
**Rule/source references:** [Rules 59–61, Uniform Rules of Court, source transcription lines 5735–5845](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5735-L5845).

- structure Rule59SwornTranslatorAdmission (L9098)
- def Rule59AdmissionCompliant (L9110)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L9120)
- structure Rule60DocumentTranslation (L9127)
- def Rule60SwornTranslationRequired (L9138)
- def Rule60TranslationCompliant (L9141)
- def Rule60AlternativeTranslationPermitted (L9145)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L9152)
- structure Rule61InterpreterUse (L9159)
- def Rule61InterpreterRequired (L9171)
- def Rule61CompetenceInquiryPermitted (L9176)
- def Rule61InterpretationCostsCompliant (L9181)
- theorem rule61_interpreter_must_be_competent_and_sworn (L9188)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L9195)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L9205)
- def Rule49Pre2026LeaveApplicationCompliant (L9233)
- def Rule49Pre2026AppealNoticeCompliant (L9239)
- def Rule49Pre2026CrossAppealCompliant (L9243)
- def Rule49Pre2026NoticeParticularsCompliant (L9246)
- def Rule49Pre2026SetDownAndLapseCompliant (L9249)
- def Rule49Pre2026RecordAndHearingCompliant (L9254)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L9263)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L9272)
- structure Rule49ACriminalFullCourtAppealPre2026 (L9279)
- def Rule49APre2026CriminalAppealCompliant (L9294)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L9305)
- structure Rule50MagistratesCivilAppealPre2026 (L9312)
- def Rule50Pre2026AppealProsecutionCompliant (L9331)
- def Rule50Pre2026SetDownCompliant (L9338)
- def Rule50Pre2026RecordCompliant (L9345)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L9349)
- structure Rule51MagistratesCriminalAppealPre2026 (L9359)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L9375)
- def Rule51Pre2026RecordResponsibilityCompliant (L9380)
- def Rule51Pre2026Section309CNoticeCompliant (L9384)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L9389)
- structure Rule52SupremeCourtAppealRecordPre2026 (L9398)
- def Rule52Pre2026RecordTransmissionCompliant (L9410)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L9420)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 24  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L9431)
- def Rule55SummonsProcessCompliant (L9448)
- def Rule55ArrestProcessCompliant (L9453)
- def Rule55UnpaidFineExecutionCompliant (L9456)
- structure Rule56CriminalServiceAndEvidence (L9459)
- def Rule56PoliceServicePermitted (L9465)
- def Rule56Rule39EvidenceProvisionsApply (L9468)
- structure Rule57CuratorshipApplication (L9471)
- def Rule57InitialApplicationCompliant (L9499)
- def Rule57SupportingEvidenceCompliant (L9506)
- def Rule57CuratorAndMasterReportsCompliant (L9510)
- def Rule57ReleaseApplicationCompliant (L9517)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L9521)
- theorem rule57_release_requires_notice_to_curator_and_master (L9526)
- structure Rule57APOCAApplication (L9531)
- def Rule57APOCAApplicationCompliant (L9547)
- def Rule57AInterlocutoryApplicationCompliant (L9556)
- structure Rule58Interpleader (L9559)
- def Rule58SubjectMatterSecured (L9583)
- def Rule58NoticeAndAffidavitCompliant (L9587)
- def Rule58ClaimantDefaultRemedy (L9595)
- def Rule58CourtPowersAndStay (L9599)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L9605)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L9610)

**Proof boundary:** Partial models for circuit criminal process, police service and Rule 39 evidence cross-application; Rule 57 curatorship and Master/court reports; Rule 57A POCA curator applications; and interpleader subject matter, notices, claimant default, court powers and stay. Detailed safeguards and all discretionary pathways remain open.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 20  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L9619)
- def Rule63RecognisedAuthenticationRoute (L9635)
- def Rule63AuthenticationSufficient (L9643)
- def Rule63MagistratesPowerOfAttorneyExemption (L9649)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L9654)
- structure Rule64RecordsRetention (L9659)
- def Rule64CivilFileDestructionPermitted (L9669)
- def Rule64ACriminalRecordTransferDue (L9674)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L9678)
- structure Rule65ForeignCommissioner (L9684)
- def Rule65CommissionerEnrolmentCompliant (L9690)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L9695)
- structure Rule66WritDuration (L9700)
- def Rule66WritRemainsExecutable (L9706)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L9710)
- structure Rule67ACostsAwardAndTaxation (L9716)
- def Rule67ACostsTariffCompliant (L9733)
- def Rule67AScaleDeterminationCompliant (L9738)
- def Rule67ACostsFactorsConsidered (L9741)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L9747)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L9760)
- def Rule71RepealApplies (L9766)
- theorem rule71_appended_schedule_exception_preserves_rule (L9772)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L9837)
- def Rule1BSystemScopeCompliant (L9845)
- theorem rule1b_scope_includes_appeals_and_reviews (L9850)
- structure Rule1BRegisteredUser (L9855)
- def Rule1BRegisteredUserCompliant (L9865)
- structure Rule1BPDFUpload (L9874)
- def Rule1BPDFDocumentCompliant (L9886)
- def Rule1BRegistrarOrCourtMaySendDocuments (L9892)
- def Rule1BNonPDFExhibitCompliant (L9896)
- structure Rule1BHyperlinks (L9900)
- def Rule1BHyperlinkCompliant (L9907)
- structure Rule1BHardCopyUpload (L9913)
- def Rule1BHardCopyCompliant (L9922)
- structure Rule1BSizeAndImageHandling (L9928)
- def Rule1BSegmentationCompliant (L9934)
- def Rule1BImageQualityCompliant (L9937)
- structure Rule1BExhibitRecord (L9940)
- def Rule1BExhibitRecordCompliant (L9947)
- structure Rule1BExistingProceedingTransition (L9952)
- def Rule1BExistingProceedingCompliant (L9959)
- structure Rule1BFilingTimeAndOutage (L9966)
- def Rule1BTimeAndFilingCompliant (L9979)
- def Rule1BOutageFallbackCompliant (L9985)
- structure Rule1BRejectionAndService (L9991)
- def Rule1BRejectionCompliant (L10005)
- def Rule1BServiceMethodCompliant (L10011)
- structure Rule1BServiceDeskAndAdjudication (L10018)
- def Rule1BServiceDeskCompliant (L10030)
- def Rule1BAdjudicationRoute (L10039)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L10044)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L10051)
- theorem rule1b_rejected_document_resubmission_is_one_day (L10058)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L9785)
- def Rule68InFormaPauperisServiceCompliant (L9801)
- def Rule68LeastCostMethodCompliant (L9806)
- def Rule68SheriffFeeDisputeCompliant (L9812)
- def Rule68SheriffAccountTaxationTimely (L9816)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L9819)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L9826)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 29  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L10464)
- def Rule49CurrentLeaveApplicationCompliant (L10502)
- def Rule49CurrentSetDownCompliant (L10508)
- def Rule49CurrentLapseCompliant (L10517)
- def Rule49CurrentRecordDeliveryCompliant (L10522)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L10531)
- def Rule49CurrentHeadsAndNoticeCompliant (L10537)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L10544)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L10551)
- theorem rule49_current_no_setdown_means_appeal_lapses (L10559)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L10566)
- def Rule49ACurrentAddressNoticeCompliant (L10587)
- def Rule49ACurrentRecordAndFeeCompliant (L10600)
- def Rule49ACurrentWrittenArgumentCompliant (L10606)
- def Rule49ACurrentRecordResponsibility (L10611)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L10617)

**Rule50 current:**

- structure Rule50MagistratesAppealCurrent2026 (L10628)
- def Rule50CurrentSetDownCompliant (L10653)
- def Rule50CurrentRecordCompliant (L10665)
- def Rule50CurrentHeadsCompliant (L10675)
- theorem rule50_current_application_deems_appeal_prosecuted (L10679)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L10687)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L10694)
- def Rule51CurrentNoticeServiceCompliant (L10710)
- def Rule51CurrentSection309CNoticeCompliant (L10721)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L10729)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L10738)
- def Rule52CurrentRecordTransmissionCompliant (L10752)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L10766)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 8  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L10776)
- def Rule53CurrentNoticeServiceCompliant (L10796)
- def Rule53CurrentRecordDispatchCompliant (L10800)
- def Rule53CurrentRegistrarAccessCompliant (L10805)
- def Rule53CurrentApplicantRecordPortionsCompliant (L10816)
- def Rule53CurrentTranscriptionCostsCompliant (L10824)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L10828)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L10833)

**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and transcription-cost allocation. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L10845)
- def Rule3AInitialApplicationCompliant (L10862)
- def Rule3ASupplementalDocumentsCompliant (L10871)
- def Rule3AOathCompliant (L10875)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L10879)
- theorem rule3a_admission_requires_oath_or_affirmation (L10886)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L10895)
- def Rule16AConstitutionalNoticeCompliant (L10919)
- def Rule16AConsentAdmissionCompliant (L10926)
- def Rule16AContestedAdmissionCompliant (L10933)
- def Rule16AOppositionCompliant (L10941)
- def Rule16ACourtControl (L10945)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L10950)
- theorem rule16a_contested_route_requires_service_on_all_parties (L10957)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L10967)
- def Rule47ASecurityExemptionApplies (L10972)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L10977)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L10989)
- def Rule68AAppearanceFeeCompliant (L11014)
- def Rule68ATransportAllowanceCompliant (L11019)
- def Rule68ASubsistenceAllowanceCompliant (L11030)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L11040)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L11046)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L11056)
- def Rule69MultiplePractitionerFeesCompliant (L11078)
- def Rule69ScaleFeeCompliant (L11083)
- def Rule69AppearanceFeeCompliant (L11088)
- def Rule69ReservationFeeCompliant (L11094)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L11103)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L11110)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L11122)
- def Rule16InitialRepresentationNoticeCompliant (L11147)
- def Rule16TerminationNoticeCompliant (L11151)
- def Rule16ServiceAddressEffect (L11160)
- def Rule16AttorneyWithdrawalNoticeCompliant (L11163)
- def Rule16FormerClientAddressAndCosts (L11169)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L11175)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L11182)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address, attorney withdrawal notices, ten-day replacement address duty and subsequent service-cost liability. Interactions with Rule 4A/40 and all exceptional court directions remain open.

### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L11261)
- def Rule19OrdinaryNoticeCompliant (L11284)
- def Rule19StateNoticeCompliant (L11288)
- def Rule19ServiceAddressCompliant (L11292)
- def Rule19AlternativeServiceCompliant (L11298)
- def Rule19LateNoticeAndCosts (L11302)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L11307)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L11318)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L11322)
- theorem rule19_late_notice_after_default_application_carries_costs (L11329)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L11198)
- def Rule7AuthorityDisputeCompliant (L11219)
- def Rule7AuthorityAfterDisputeCompliant (L11224)
- def Rule7AppealPowerCompliant (L11229)
- def Rule7PowerExecutionCompliant (L11234)
- def Rule7StateAttorneyExemption (L11239)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L11245)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L11252)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L11341)
- def Rule38AReferralPermitted (L11364)
- def Rule38AWrittenConsentCompliant (L11367)
- def Rule38AReferralApplicationCompliant (L11375)
- def Rule38ARemunerationCompliant (L11381)
- theorem rule38a_referral_requires_written_party_consent (L11384)
- theorem rule38a_referee_powers_require_court_confirmation (L11389)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L11396)
- def Rule39PlaintiffDefaultRemedy (L11445)
- def Rule39DefendantDefaultRestriction (L11452)
- def Rule39PlaintiffAbsentRemedyCurrent (L11457)
- def Rule39SplitOnusCompliant (L11463)
- def Rule39TrialRecordCompliant (L11470)
- def Rule39TranscriptAccessCompliant (L11479)
- def Rule39TransferAndCostsCompliant (L11483)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L11487)
- theorem rule39_trial_record_includes_evidence_and_objections (L11497)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L11506)
- def Rule40OpponentApplicationCompliant (L11522)
- def Rule40IndigentCostsDistributionCompliant (L11529)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L11538)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L11546)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L11557)
- def Rule41AMediationReferralPermitted (L11587)
- def Rule41AMediationConsiderationMayBeDirected (L11590)
- def Rule41AMediationCommencementCompliant (L11594)
- def Rule41AMediationSuspensionAndDurationCompliant (L11599)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L11606)
- def Rule41AMediationConfidentialityCompliant (L11613)
- def Rule41AMediationCompletionAndMinuteCompliant (L11618)
- def Rule41AMediationSettlementAndFeesCompliant (L11629)
- theorem rule41a_mediation_after_trial_start_requires_leave (L11635)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L11642)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L11649)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L11680)
- def Rule9RepealStatusRecorded (L11685)
- def Rule9PrimaryRepealSourceVerified (L11689)
- theorem rule9_is_not_modelled_as_current_operative_text (L11692)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
