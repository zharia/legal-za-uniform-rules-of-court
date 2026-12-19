# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 3025 declarations across 193 module/section groups; 183 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 273 |
| lean/RuleSpecificModels.lean | 1788 |
| lean/CivilActionSequenceModels.lean | 94 |
| lean/TrialAndRemedialModels.lean | 376 |
| lean/CriminalAndTariffModels.lean | 194 |
| lean/ScheduleFormCatalogue.lean | 188 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **3025** |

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

- inductive Rule53ReviewDecisionMaker2026 (L4688)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4752)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4763)

### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L5037)
- structure Rule53ReviewProcedure2026 (L5082)
- def ValidRule53ReviewProcedure2026 (L5110)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5136)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5143)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5152)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5162)
- def rule53ApplicantAmendmentDeadlineSpecification (L5176)
- def rule53OppositionNoticeDeadlineSpecification (L5180)
- def rule53OppositionAffidavitDeadlineSpecification (L5184)
- def rule53ReplyAffidavitDeadlineSpecification (L5188)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L5192)
- def rule53OppositionNoticeExpiry (L5196)
- def rule53OppositionAffidavitExpiry (L5200)
- def rule53ReplyAffidavitExpiry (L5205)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5257)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5261)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5265)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5269)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L5000)
- def ValidRule53ReviewNoticeScope2026 (L5010)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5019)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L5045)
- structure Rule6SetDownProcedure2026 (L5052)
- def ValidRule6SetDownProcedure2026 (L5061)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5169)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L5210)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5217)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5222)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5227)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5232)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5237)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5242)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5247)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5252)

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

- structure Rule10JoinderFacts (L6578)
- def Rule10ValidPlaintiffJoinder (L6587)
- def Rule10ValidDefendantJoinder (L6591)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6595)
- def Rule10SeparateTrialsAreDiscretionary (L6598)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6601)
- theorem rule10_defendant_joinder_requires_common_question (L6607)
- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 13  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5924)
- def Rule15ProceedingsContinue (L5938)
- def Rule15ValidAdditionOrSubstitution (L5941)
- structure Rule15RepresentativeSuccession (L5950)
- def Rule15ValidRepresentativeSuccession (L5956)
- structure Rule15ReviewOfSubstitution (L5962)
- def Rule15TimelyReviewApplication (L5968)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L5971)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L5976)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L5982)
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

- structure Rule35DiscoveryScope (L13959)
- def ValidRule35DiscoveryScope (L13969)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L13977)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L13983)
- structure Rule35RAFSection21Discovery (L13988)
- def ValidRule35RAFSection21Discovery (L13993)
- structure Rule35FormerPossessionLocation (L13998)
- def ValidRule35FormerPossessionLocation (L14003)
- structure Rule35CourtProductionDisposition (L14008)
- def ValidRule35CourtProductionDisposition (L14013)

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 44  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L8253)
- def Rule36MedicalNoticeCompliant (L8265)
- structure Rule36MedicalExaminationObjection (L8273)
- def Rule36ObjectionCompliant (L8284)
- def Rule36SilenceMeansAgreement (L8291)
- def Rule36DisputeMayGoToJudge (L8294)
- structure Rule36MedicalReportDuty (L8297)
- def Rule36ReportCompliant (L8307)
- def Rule36MedicalRecordsCompliant (L8314)
- structure Rule36ExpertNoticeAndSummary (L8317)
- def Rule36ExpertDisclosureCompliant (L8332)
- def Rule36JointExpertMinuteCompliant (L8343)
- structure Rule36PlanOrPhotographAdmissionSequence (L8347)
- def Rule36PlanOrPhotographAdmissionEffect (L8355)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L8360)
- theorem rule36_expert_notice_deadlines_differ_by_party (L8366)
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


- structure Rule36MedicalExpenseTreatment (L14021)
- def ValidRule36MedicalExpenseTreatment (L14028)
- structure Rule36ExpertCallingException (L14036)
- def Rule36ExpertMayBeCalledByException (L14040)
- structure Rule36PlanOrPhotographNonAdmission (L14044)
- def ValidRule36PlanOrPhotographNonAdmission (L14052)
- structure Rule36MedicalRecordCopyDuty (L14059)
- def ValidRule36MedicalRecordCopyDuty (L14066)

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 21  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L8379)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L8400)
- def Rule37ConferenceNoticeCompliant (L8404)
- def Rule37ConferencePreparationCompliant (L8409)
- def Rule37JudicialConferenceCompliant (L8416)
- def Rule37CostsAndDeviationPowers (L8420)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L8426)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L8434)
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

- structure Rule37AManagementTrigger (L14076)
- def ValidRule37AManagementTrigger (L14084)
- structure Rule37APartyResponsibility (L14091)
- def ValidRule37APartyResponsibility (L14096)
- structure Rule37ARegistrarCompliance (L14101)
- def Rule37ARegistrarMayIssueComplianceLetter (L14109)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L14114)
- structure Rule37ATrialReadinessCertification (L14118)
- def ValidRule37ATrialReadinessCertification (L14130)
- def Rule37ACaseMayProceedToTrial (L14139)
- structure Rule37ADiscoveryDirections (L14142)
- def Rule37AMayOrderDiscoveryDirections (L14146)
- structure Rule37AConferenceNotice (L14149)
- def ValidRule37AConferenceNotice (L14161)
- structure Rule37AConferenceMinute (L14170)
- def ValidRule37AConferenceMinute (L14175)
- structure Rule37AStatementOfIssues (L14180)
- def ValidRule37AStatementOfIssues (L14186)
- def Rule37AJudgeMayDispenseWithAppearance (L14191)
- structure Rule37APreTrialAgenda (L14196)
- def ValidRule37APreTrialAgenda (L14208)
- structure Rule37AConferenceJudgeEngagement (L14218)
- def ValidRule37AConferenceJudgeEngagement (L14224)
- inductive Rule37AConferenceDecision (L14230)
- structure Rule37AConferenceOutcome (L14241)
- def ValidRule37AConferenceOutcome (L14245)
- structure Rule37AConferenceRecord (L14248)
- def ValidRule37AConferenceRecord (L14255)
- structure Rule37ATrialJudgeUse (L14260)
- def ValidRule37ATrialJudgeUse (L14266)
- structure Rule37AJudgeSeparation (L14271)
- def ValidRule37AJudgeSeparation (L14275)
- structure Rule37AAdverseCosts (L14278)
- def Rule37AMayPenaliseNonCompliance (L14284)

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

- structure Rule8ProvisionalSentenceSummons (L6459)
- def Rule8ValidSummons (L6467)
- theorem rule8_summons_requires_at_least_ten_days (L6475)
- structure Rule8SetDownAndDefence (L6480)
- def Rule8SetDownCompliant (L6491)
- def Rule8CourtMayHearOralEvidence (L6494)
- def Rule8ValidDisputeAffidavit (L6497)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6502)
- structure Rule8AdmissionForFinalJudgment (L6508)
- def Rule8AdmissionSupportsFinalJudgment (L6515)
- structure Rule8RefusalAndSecurity (L6523)
- def Rule8SecurityCompliant (L6533)
- def Rule8MayEnterPrincipalCase (L6539)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6543)
- structure Rule8PrincipalCaseNotice (L6549)
- def Rule8PrincipalCaseCompliance (L6558)
- def Rule8DefaultConsequence (L6563)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6567)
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

- structure Rule12InterventionApplication (L6994)
- def Rule12InterventionEligible (L7002)
- def Rule12CourtMayGrantIntervention (L7007)
- def Rule12LeaveOrderValid (L7010)
- def Rule12AncillaryOrders (L7013)
- def Rule12AncillaryOrdersValid (L7016)
- def Rule12LeaveNormativeForce (L7019)
- def Rule12AncillaryOrdersNormativeForce (L7020)
- theorem rule12_leave_power_is_discretionary (L7022)
- theorem rule12_ancillary_orders_are_discretionary (L7025)
- theorem rule12_leave_order_requires_eligible_application (L7028)
- theorem rule12_ancillary_orders_require_eligible_application (L7034)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L7040)
- structure InterventionApplication (L1638)
- def MayApplyToIntervene (L1643)

**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 31  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L7048)
- def Rule13SubstantiveGround (L7074)
- def Rule13ServiceAndTimingCompliant (L7078)
- def Rule13DefendedThirdPartyCompliant (L7086)
- def Rule13PartyStatusCompliant (L7091)
- def Rule13ExistingPartyNoticeCompliant (L7094)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L7098)
- theorem rule13_after_close_requires_court_leave (L7105)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L7114)
- structure Rule13StatementRequirements (L11274)
- def Rule13StatementRequirementsCompliant (L11280)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L11287)
- structure Rule13ThirdPartyPleadingRights (L11295)
- def Rule13ThirdPartyPleadingRightsValid (L11302)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L11310)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L11316)
- structure Rule13FurtherPleadingRoleAllocation (L11322)
- def Rule13FurtherPleadingRolesValid (L11330)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L11339)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L11346)
- structure Rule13ExistingPartyThirdPartyNotice (L11353)
- def Rule13ExistingPartyNoticeValid (L11361)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L11368)
- structure Rule13SeparationApplication (L11376)
- def Rule13SeparationApplicationValid (L11385)
- def Rule13SeparationNormativeForce (L11395)
- theorem rule13_separation_power_is_discretionary (L11397)
- theorem rule13_separation_order_requires_application_by_joined_party (L11400)
- theorem rule13_separate_hearing_order_requires_binding_condition (L11408)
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
- def ValidRule49LeaveApplication2026 (L2030)
- theorem rule49_leave_application_has_at_judgment_or_fifteen_day_route (L2039)
- structure Rule49ReasonsRequest2026 (L2051)
- def ValidRule49ReasonsRequest2026 (L2056)
- theorem rule49_reasons_request_due_within_ten_days (L2062)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L2078)
- def ValidRule30ChallengeTimeline (L2086)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2095)
- def rule30CourtDayDeadlineSpecification (L2110)
- def rule30NoticeDeadlineSpecification (L2121)
- def rule30CurePeriodSpecification (L2125)
- def rule30ApplicationWindowSpecification (L2129)
- def rule30NoticeExpiry (L2133)
- def rule30CureExpiry (L2137)
- def rule30ApplicationExpiry (L2141)
- def gregorianDateOnOrBefore (L2146)
- def gregorianDateStrictlyAfter (L2151)
- structure Rule30ChallengeDates (L2156)
- def ValidRule30ChallengeDates (L2165)
- theorem rule30_notice_expiry_uses_ten_court_days (L2183)
- theorem rule30_cure_expiry_counts_ten_court_days (L2187)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2191)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2195)
- theorem rule30_date_timeline_rejects_late_notice (L2204)
- theorem rule30_date_timeline_rejects_application_after_window (L2213)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2222)
- def ruleCourtDayDeadlineSpecification (L2230)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L2247)
- def eJusticeRejectionNoticeDeadlineSpecification (L2257)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2267)
- def eJusticeContactUpdateExpiry (L2277)
- def eJusticeRejectionNoticeExpiry (L2281)
- def eJusticeCorrectedResubmissionExpiry (L2285)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2290)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2295)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2300)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2310)
- def rule6SeasonalExclusionDatesBetween (L2314)
- def rule6SeasonalExclusionDatesForSearch (L2322)
- def rule6CourtDayDeadlineSpecification (L2329)
- def rule6NoticeToOpposeDeadlineSpecification (L2340)
- def rule6MinimumHearingNoticeSpecification (L2344)
- def rule6AnsweringAffidavitDeadlineSpecification (L2348)
- def rule6SetDownApplicationDeadlineSpecification (L2352)
- def rule6SetDownApplicationExpiry (L2356)
- def rule6ReplyingAffidavitDeadlineSpecification (L2361)
- def rule6SeasonalDeadlineExpiry (L2365)
- def rule6MinimumHearingDate (L2373)
- def rule6NoticeToOpposeExpiry (L2377)
- def rule6AnsweringAffidavitExpiry (L2380)
- def rule6ReplyingAffidavitExpiry (L2385)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2390)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2395)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2399)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2403)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2407)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2411)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2425)
- def rule17CombinedSummonsPleadingExpiry (L2429)
- def isRule26SeasonalExclusionDate (L2434)
- def rule26SeasonalExclusionDatesBetween (L2438)
- def rule26SeasonalExclusionDatesForSearch (L2446)
- def rule26BarNoticeDeadlineSpecification (L2453)
- def rule26BarNoticeExpiry (L2463)
- def rule35DiscoveryDeadlineSpecification (L2470)
- def rule35DiscoveryExpiry (L2474)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2478)
- def rule35AdditionalDocumentResponseExpiry (L2482)
- def rule43RespondentReplyDeadlineSpecification (L2487)
- def rule43RespondentReplyExpiry (L2491)
- def rule43HearingNoticeLeadTimeSpecification (L2496)
- def rule43HearingNoticeLatestDate (L2500)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2505)
- def rule58ClaimParticularsEarliestDate (L2509)
- def rule58CourtApplicationMinimumPeriodSpecification (L2514)
- def rule58CourtApplicationEarliestDate (L2518)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2523)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2527)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2532)
- theorem rule35_discovery_period_is_20_court_days (L2536)
- theorem rule35_additional_document_response_is_10_court_days (L2540)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2544)
- theorem rule43_hearing_requires_10_court_days_notice (L2548)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2552)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2556)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2565)
- def rule28ObjectionExpiry (L2569)
- def rule28LeaveApplicationDeadlineSpecification (L2573)
- def rule28LeaveApplicationExpiry (L2577)
- def rule28UnopposedAmendmentDeadlineSpecification (L2582)
- def rule28UnopposedAmendmentExpiry (L2586)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2591)
- def rule28CourtAuthorisedAmendmentExpiry (L2595)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2600)
- def rule28ConsequentialAdjustmentExpiry (L2604)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2609)
- def rule29TrialSetDownNoticeExpiry (L2613)
- def rule34OfferAcceptanceDeadlineSpecification (L2618)
- def rule34OfferAcceptanceExpiry (L2622)
- def rule34PerformanceDeadlineSpecification (L2627)
- def rule34PerformanceExpiry (L2631)
- def rule34JudgmentApplicationNoticeSpecification (L2636)
- def rule34JudgmentApplicationEarliestDate (L2640)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2645)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2649)
- def rule37PlaintiffPretrialNoticeSpecification (L2654)
- def rule37PlaintiffPretrialNoticeExpiry (L2658)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2663)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2667)
- def rule37ConferenceLatestDateSpecification (L2672)
- def rule37ConferenceLatestDate (L2676)
- def rule37PretrialDocumentsLatestDateSpecification (L2681)
- def rule37PretrialDocumentsLatestDate (L2685)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2690)
- def rule38WitnessDocumentLodgementExpiry (L2694)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2699)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2703)
- def rule38ThingLocationResponseDeadlineSpecification (L2708)
- def rule38ThingLocationResponseExpiry (L2712)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2717)
- def rule38ThingInspectionNoticeExpiry (L2721)
- theorem rule28_objection_period_is_10_court_days (L2726)
- theorem rule28_leave_application_period_is_10_court_days (L2730)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2734)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2738)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2742)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2746)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2750)
- theorem rule34_performance_period_is_10_court_days (L2754)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2758)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2762)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2766)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2770)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2774)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2778)
- theorem rule38_document_lodgement_period_is_10_court_days (L2782)
- theorem rule38_document_availability_notice_is_5_court_days (L2786)
- theorem rule38_thing_location_response_is_10_court_days (L2790)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2794)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2800)
- def rule47SecurityFurnishingExpiry (L2804)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2809)
- def rule48TaxationReviewNoticeExpiry (L2813)
- def rule48StatedCaseSupplyDeadlineSpecification (L2818)
- def rule48StatedCaseSupplyExpiry (L2822)
- def rule48PartySubmissionsDeadlineSpecification (L2827)
- def rule48PartySubmissionsExpiry (L2831)
- def rule48TaxingMasterReportDeadlineSpecification (L2836)
- def rule48TaxingMasterReportExpiry (L2840)
- def rule48FurtherSubmissionsDeadlineSpecification (L2845)
- def rule48FurtherSubmissionsExpiry (L2849)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2854)
- def rule49ACriminalAppealNoticeExpiry (L2858)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2863)
- def rule51CriminalAppealHearingNoticeLatestDate (L2867)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2872)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2876)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2880)
- theorem rule48_party_submissions_period_is_15_court_days (L2884)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2888)
- theorem rule48_further_submissions_period_is_10_court_days (L2892)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2896)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2900)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2910)
- def rule46ReservePriceStipulationExpiry (L2914)
- def rule46SaleAfterAttachmentMinimumSpecification (L2919)
- def rule46SaleEarliestDate (L2923)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2928)
- def rule46SalePublicationLatestLeadTimeSpecification (L2932)
- def rule46SalePublicationEarliestDate (L2936)
- def rule46SalePublicationLatestDate (L2941)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2946)
- def rule46SheriffNoticeToCreditorsLatestDate (L2950)
- def rule46ConditionsPreparationLeadTimeSpecification (L2955)
- def rule46ConditionsPreparationLatestDate (L2959)
- def rule46FurtherConditionsLeadTimeSpecification (L2964)
- def rule46FurtherConditionsLatestDate (L2968)
- def rule46ConditionsSettlementLeadTimeSpecification (L2973)
- def rule46ConditionsSettlementLatestDate (L2977)
- def rule46ConditionsInspectionLeadTimeSpecification (L2982)
- def rule46ConditionsInspectionStartDate (L2986)
- def rule46ConditionsServiceLeadTimeSpecification (L2991)
- def rule46ConditionsServiceLatestDate (L2995)
- def rule46ConditionsModificationLeadTimeSpecification (L3000)
- def rule46ConditionsModificationLatestDate (L3004)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3009)
- def rule46ModificationApplicationNoticeExpiry (L3019)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3024)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3028)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3032)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3036)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3040)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3044)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3048)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3052)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3056)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3060)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3064)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3068)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L3075)
- def rule36MedicalExaminationEarliestDate (L3079)
- def rule36ExaminationObjectionDeadlineSpecification (L3084)
- def rule36ExaminationObjectionExpiry (L3088)
- def rule36MedicalRecordsDeadlineSpecification (L3093)
- def rule36MedicalRecordsExpiry (L3097)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3102)
- def rule36ReportExistenceNoticeExpiry (L3106)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3111)
- def rule36PlaintiffExpertNoticeExpiry (L3115)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3120)
- def rule36DefendantExpertNoticeExpiry (L3124)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3129)
- def rule36PlaintiffExpertSummaryExpiry (L3133)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3138)
- def rule36DefendantExpertSummaryExpiry (L3142)
- def rule36JointExpertMinuteDeadlineSpecification (L3147)
- def rule36JointExpertMinuteExpiry (L3151)
- def rule36PlanNoticeDeadlineSpecification (L3156)
- def rule36PlanNoticeExpiry (L3160)
- def rule36PlanAdmissionDeadlineSpecification (L3165)
- def rule36PlanAdmissionExpiry (L3169)
- def rule41AMediationCompletionDeadlineSpecification (L3174)
- def rule41AMediationCompletionExpiry (L3178)
- def rule41AMediationJointMinuteDeadlineSpecification (L3183)
- def rule41AMediationJointMinuteExpiry (L3187)
- def rule41AExtensionNoticeDeadlineSpecification (L3192)
- def rule41AExtensionNoticeExpiry (L3196)
- def rule45MovableSaleMinimumPeriodSpecification (L3201)
- def rule45MovableSaleEarliestDate (L3205)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3210)
- def rule45SheriffSaleNoticeLatestDate (L3214)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3219)
- def rule45SheriffSecondSaleNoticeLatestDate (L3223)
- def rule46ARespondentOppositionDeadlineSpecification (L3228)
- def rule46ARespondentOppositionExpiry (L3232)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3237)
- def rule46AEarliestHearingDate (L3241)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3247)
- def rule57CuratorAndMasterNoticeLatestDate (L3251)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3256)
- def rule68SheriffAccountTaxationRequestExpiry (L3260)
- def rule70TaxationInspectionPeriodSpecification (L3265)
- def rule70TaxationInspectionPeriodExpiry (L3269)
- def rule70TaxationObjectionDeadlineSpecification (L3277)
- def rule70TaxationObjectionExpiry (L3281)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3289)
- def rule70TaxationHearingNoticeLatestDate (L3293)
- structure Rule70TaxationDateContext (L3298)
- def rule70TaxationDatePermitted (L3306)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3312)
- theorem rule36_exam_objection_period_is_5_court_days (L3316)
- theorem rule36_medical_records_period_is_10_court_days (L3320)
- theorem rule36_report_notice_period_is_5_court_days (L3324)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3328)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3332)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3336)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3340)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3344)
- theorem rule36_plan_notice_period_is_60_court_days (L3348)
- theorem rule36_plan_admission_period_is_10_court_days (L3352)
- theorem rule41a_mediation_period_is_30_court_days (L3356)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3360)
- theorem rule41a_extension_notice_period_is_5_court_days (L3364)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3368)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3372)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3376)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3380)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3384)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3388)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3392)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3396)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3400)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3404)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3408)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3416)
- def rule36ExaminationReportDeadlineSpecification (L3428)
- def rule36ExaminationReportExpiry (L3438)
- def rule37BSetDownDeadlineSpecification (L3443)
- def rule37BSetDownExpiry (L3453)
- def rule37BRegistrarNoticeDeadlineSpecification (L3458)
- def rule37BRegistrarNoticeExpiry (L3468)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3473)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3477)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3481)
- theorem rule36_examination_report_period_is_two_calendar_months (L3485)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3489)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3493)
- def rule49AppellantSetDownDeadlineSpecification (L3497)
- def rule49RespondentSetDownDeadlineSpecification (L3501)
- def rule49AppellantSetDownExpiry (L3505)
- def rule49RespondentSetDownExpiry (L3510)
- structure Rule49SetDownDateTimeline (L3516)
- def ValidRule49SetDownDateTimeline (L3523)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3539)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3543)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3547)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3554)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3561)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3568)
- def rule49HearingNoticeLeadTimeSpecification (L3579)
- def rule49AppellantHeadsLeadTimeSpecification (L3583)
- def rule49RespondentHeadsLeadTimeSpecification (L3587)
- def rule49HearingNoticeLatestDate (L3591)
- def rule49AppellantHeadsLatestDate (L3596)
- def rule49RespondentHeadsLatestDate (L3601)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3606)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3610)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3614)
- def rule49LeaveApplicationDeadlineSpecification (L3618)
- def rule49LeaveExpiryFromOrder (L3622)
- def rule49LeaveExpiryFromReasons (L3626)
- structure Rule49LeaveApplicationDates (L3630)
- def ValidRule49LeaveApplicationDates (L3638)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3660)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3664)
- theorem rule49_leave_application_valid_on_order_deadline (L3668)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3676)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3684)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3692)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3707)
- def ValidEJusticeDocumentUpload2026 (L3727)
- structure EJusticeHyperlinkUse (L3747)
- def ValidEJusticeHyperlinkUse (L3754)
- structure EJusticeTechnicalFailure (L3760)
- def ValidEJusticeTechnicalFailure (L3767)
- structure EJusticeFilingReceipt (L3772)
- def ValidEJusticeFilingReceipt (L3779)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3785)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3792)
- structure EJusticeRejectedDocument (L3799)
- def ValidEJusticeRejectedDocument (L3806)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3812)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 44  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3826)
- def ValidRule49SetDown2026 (L3834)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3845)
- theorem rule49_appellant_setdown_application_within_60_days (L3851)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3857)
- structure Rule49AppealRecord2026 (L3865)
- def ValidRule49AppealRecord2026 (L3880)
- structure Rule49AppealHeads2026 (L3892)
- def ValidRule49AppealHeads2026 (L3904)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3913)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3920)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3932)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3946)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3964)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3973)
- structure Rule49RegistrarSetDown2026 (L3985)
- def ValidRule49RegistrarSetDown2026 (L3991)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L3997)
- structure Rule49LapseConfirmation2026 (L4006)
- def ValidRule49LapseConfirmation2026 (L4011)
- theorem rule49_confirmation_application_requires_lapse (L4019)
- structure Rule49Reinstatement2026 (L4025)
- def ValidRule49Reinstatement2026 (L4031)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4038)
- inductive Rule49IntellectualPropertyAppealAct (L4050)
- inductive Rule49IntellectualPropertyAgentType (L4055)
- structure Rule49IntellectualPropertyAgentService (L4060)
- def ValidRule49IntellectualPropertyAgentService (L4066)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4076)
- structure Rule49StatutoryAppealScope2026 (L4087)
- def ValidRule49StatutoryAppealScope2026 (L4094)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4103)
- structure Rule49UrgentAppealDirection2026 (L4111)
- def ValidRule49UrgentAppealDirection2026 (L4117)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4124)
- structure Rule49SpecialCaseAppeal2026 (L4138)
- def ValidRule49SpecialCaseAppeal2026 (L4146)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4154)
- theorem rule49_court_may_require_whole_record_in_special_case (L4163)
- structure Rule49RecordOmissionAgreement2026 (L4172)
- def ValidRule49RecordOmissionAgreement2026 (L4182)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4194)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4204)
- theorem rule49_court_may_require_whole_record_after_omissions (L4211)



### lean/RuleSpecificModels.lean — Rule 49(1) — leave application and reasons request

**Declarations:** 8  
**Rule/source references:** [Rule 49, source lines 4796–4985](../Uniform-Rules-of-Court.md#L4796); GN R.6975/2025, GG 53897, effective 30 January 2026.

- structure Rule49LeaveApplication2026 (L14290)
- def ValidRule49LeaveApplication2026 (L14309)
- theorem rule49_leave_application_requires_grounds_and_timely_or_extended_route (L14327)
- theorem rule49_reasons_request_has_separate_ten_day_limit (L14338)
- theorem rule49_leave_hearing_uses_same_division_judge_if_presiding_judge_unavailable (L14346)
- inductive Rule49DeletedSubrule2026 (L14357)
- def Rule49DeletedFrom2026 (L14365)
- theorem rule49_deleted_subrules_are_not_current_obligations (L14367)

**Proof boundary:** captures the current 15-day leave application clock (including later reasons and good-cause extension), the separate ten-day reasons request where the order stipulates an application, registrar-arranged hearing with written notice, the presiding judge and same-division fallback. The deletion ledger marks former subrules (5), (7)(c), (7)(d), (12) and (14) as historical-only after GN R.6975. The deletion marker theorem is a provenance/status witness, not a substantive legal consequence.


### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L4223)
- def ValidEJusticeRegisteredUserDuties (L4230)
- structure EJusticeServiceDeskAssistance (L4237)
- def ValidEJusticeServiceDeskAssistance (L4247)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L4262)
- structure Rule4ASubsequentService2026 (L4269)
- def ValidRule4ASubsequentService2026 (L4280)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4291)
- structure Rule6UrgentOrderReconsideration2026 (L4312)
- def ValidRule6UrgentOrderReconsideration2026 (L4321)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4327)
- structure Rule37DocumentPreparationAllocation2026 (L4336)
- def ValidRule37DocumentPreparationAllocation2026 (L4342)
- inductive Rule37AConferenceMethod2026 (L4349)
- structure Rule37ACaseManagementConference2026 (L4354)
- def ValidRule37ACaseManagementConference2026 (L4365)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4380)
- def ValidRule49ACriminalAppealNotice2026 (L4390)
- structure Rule49ACriminalRecord2026 (L4402)
- def ValidRule49ACriminalRecord2026 (L4416)
- structure Rule50AppealSetDown2026 (L4427)
- def ValidRule50AppealSetDown2026 (L4444)
- theorem rule50_appellant_setdown_application_within_40_days (L4467)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4475)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4485)
- def rule50AppellantSetDownDeadlineSpecification (L4495)
- def rule50RespondentSetDownDeadlineSpecification (L4499)
- def rule50AppellantSetDownExpiry (L4503)
- def rule50RespondentSetDownExpiry (L4507)
- structure Rule50SetDownDateTimeline (L4511)
- def ValidRule50SetDownDateTimeline (L4521)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4540)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4544)
- theorem rule50_appellant_may_apply_on_day_forty (L4548)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4558)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4568)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4578)
- theorem rule50_respondent_may_apply_on_day_sixty (L4588)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4598)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4608)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4612)
- inductive Rule51ServiceChannel2026 (L4616)
- structure Rule51NoticeService2026 (L4623)
- def ValidRule51NoticeService2026 (L4630)
- structure Rule51IncarceratedAppellantNotice2026 (L4639)
- def ValidRule51IncarceratedAppellantNotice2026 (L4646)
- structure Rule52ReservedQuestionRecord2026 (L4655)
- def ValidRule52ReservedQuestionRecord2026 (L4669)
- structure Rule53ReviewRecordAccess2026 (L4697)
- def ValidRule53ReviewRecordAccess2026 (L4722)
- def rule53RecordDispatchDeadlineSpecification (L4951)
- def rule53RecordDispatchExpiry (L4955)
- structure Rule53RecordDispatchDates (L4959)
- def ValidRule53RecordDispatchDates (L4966)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4974)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L4978)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L4985)
- structure Rule62CourtFileAndBundle2026 (L5273)
- def ValidRule62CourtFileAndBundle2026 (L5294)
- structure EJusticeTrialExhibit2026 (L5318)
- def ValidEJusticeTrialExhibit2026 (L5325)
- structure EJusticeSystemScope2026 (L5333)
- def ValidEJusticeSystemScope2026 (L5342)
- structure EJusticeRegisteredUserReceipt2026 (L5348)
- def ValidEJusticeRegisteredUserReceipt2026 (L5358)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5369)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5376)
- theorem ejustice_registered_email_service_is_deemed_service (L5382)
- structure EJusticeAdjudication2026 (L5390)
- def ValidEJusticeAdjudication2026 (L5395)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 23  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5404)
- def ValidRule49AppealSecurityApplication2026 (L5411)
- theorem rule49_security_requires_good_cause_application (L5421)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5429)
- inductive Rule54IndictmentIssuer2026 (L5438)
- structure Rule54IndictmentProcess2026 (L5444)
- def ValidRule54IndictmentProcess2026 (L5456)
- inductive Rule54SubpoenaIssuer2026 (L5471)
- inductive Rule54SubpoenaServiceMethod2026 (L5477)
- inductive Rule54AgreedCopyTransmission2026 (L5485)
- structure Rule54CriminalSubpoena2026 (L5494)
- def Rule54ServiceMethodConditions2026 (L5526)
- def ValidRule54CriminalSubpoena2026 (L5536)
- theorem rule54_substituted_service_requires_qualified_recipient (L5566)
- theorem rule54_affixing_requires_closed_premises (L5577)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5589)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5600)
- structure Rule54ChangeOfTrialPlace2026 (L5611)
- def ValidRule54ChangeOfTrialPlace2026 (L5617)
- structure Rule54CommittedForSentence2026 (L5625)
- def ValidRule54CommittedForSentence2026 (L5630)
- structure Rule54UnpaidContemptFineWarrant2026 (L5635)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5642)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5655)
- def ValidClassActionDefinition2025 (L5662)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5675)
- def ValidRule41AMediationElectionNotice2025 (L5690)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L13577)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L13587)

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

- structure Rule37PreTrialDirectionAmendment (L2581)
- def Rule37CourtMayAmendPreTrialDirection (L2585)
- def ValidRule37PreTrialDirectionAmendment (L2589)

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
- def ValidRule37BArchiveTrigger (L423)
- structure Rule37BExtensionApplication (L435)
- def ValidRule37BExtensionApplication (L441)
- structure Rule37BExtensionOrder (L448)
- def ValidRule37BExtensionOrder (L457)

### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee

**Declarations:** 5  
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).

- structure RefereeReferral (L467)
- def ValidRefereeReferral (L488)
- structure RefereeInvestigationReport (L506)
- def ValidRefereeInvestigationReport (L513)
- def CourtMayDetermineRefereeRemuneration (L521)

**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.

### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission

**Declarations:** 3  
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)

- inductive Rule42Ground (L626)
- structure Rule42Application (L632)
- def ValidRule42Application (L640)

**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.

### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief

**Declarations:** 8  
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)

- inductive InterimMatrimonialRelief (L649)
- structure Rule43Application (L656)
- def Rule43RespondentBarred (L674)
- def ValidRule43Papers (L677)
- structure Rule43SummaryHearing (L691)
- def ValidRule43SummaryHearing (L701)
- structure Rule43VariationApplication (L708)
- def ValidRule43VariationApplication (L714)

### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service

**Declarations:** 2  
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)

- structure MatrimonialProcessService (L722)
- def ValidMatrimonialProcessService (L727)

### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence

**Declarations:** 4  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- structure MedicalExaminationNotice (L734)
- def ValidMedicalExaminationNotice (L751)
- structure ExpertEvidenceNotice (L764)
- def ValidExpertEvidenceNotice (L777)

### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden

**Declarations:** 42  
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)

- structure TrialNonAppearance (L791)
- def Rule39PlaintiffAbsentRemedy (L805)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L808)
- def Rule39DefendantAbsentClaimProof (L812)
- def Rule39DefaultingDefendantMayAppear (L819)
- structure TrialAbsolutionApplication (L826)
- def ValidTrialAbsolutionApplication (L837)
- structure TrialOnusRuling (L848)
- def ValidTrialOnusRuling (L855)
- structure TrialSplitOnusSequence (L861)
- def ValidTrialSplitOnusSequence (L873)
- structure TrialThirdPartySequence (L884)
- def ValidTrialThirdPartySequence (L891)
- structure TrialClosingAddresses (L898)
- def ValidTrialClosingAddresses (L904)
- structure TrialWitnessAdvocateLimit (L909)
- def ValidTrialWitnessAdvocateLimit (L914)
- structure TrialProceedingsRecord (L918)
- def ValidTrialProceedingsRecord (L931)
- structure TrialStenographerOath (L941)
- def ValidTrialStenographerOath (L946)
- structure TrialTransferToMagistratesCourt (L950)
- def ValidTrialTransferToMagistratesCourt (L957)
- structure TrialCostsPenalty (L964)
- def ValidTrialCostsPenalty (L971)
- structure TrialPlaintiffAbsentOutcome (L980)
- def ValidTrialPlaintiffAbsentOutcome (L988)
- def CourtMayGrantFinalJudgmentForDefendant (L994)
- structure TrialClaimRoleEquivalence (L999)
- def ValidTrialClaimRoleEquivalence (L1004)
- structure TrialOpeningStatement (L1010)
- def ValidTrialOpeningStatement (L1015)
- structure TrialProcedureVariation (L1019)
- def ValidTrialProcedureVariation (L1023)
- structure TrialJudgeAdvocateConference (L1027)
- def ValidTrialJudgeAdvocateConference (L1032)
- structure Rule39ClosingReplyLimit (L2734)
- def ValidRule39ClosingReplyLimit (L2739)
- structure Rule39ThirdPartyEvidenceOrder (L2743)
- def ValidRule39ThirdPartyEvidenceOrder (L2756)
- structure Rule39RecordCertificationAndTranscript (L2769)
- def ValidRule39RecordCertificationAndTranscript (L2784)

### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement

**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)

- structure WithdrawalOfProceedings (L1040)
- def ValidWithdrawal (L1047)
- structure WrittenSettlementEnforcement (L1051)
- def MayApplyForSettlementJudgment (L1058)
- structure WithdrawalCosts (L1066)
- def ValidWithdrawalCosts (L1073)
- structure AbandonmentOfJudgment (L1082)
- def ValidAbandonmentOfJudgment (L1089)
- structure SettlementOrPostponementNotice (L1097)
- def ValidSettlementOrPostponementNotice (L1101)
- structure Rule42VariationScope (L1107)
- def ValidRule42VariationScope (L1114)
- structure Rule47SecurityOrder (L1121)
- def ValidRule47SecurityOrder (L1138)
- structure ExecutionCostsOnWrit (L1152)
- def ValidExecutionCostsOnWrit (L1159)
- structure MovableExecutionDistribution (L1166)
- def ValidMovableExecutionDistribution (L1178)
- structure MovableAttachmentCustody (L1192)
- def ValidMovableAttachmentCustody (L1200)
- structure SheriffReturnAndInventory (L1209)
- def ValidSheriffReturnAndInventory (L1213)
- structure IncorporealAttachment (L1218)
- def ValidIncorporealAttachment (L1230)
- structure GarnisheeDebtAttachment (L1241)
- def ValidGarnisheeDebtAttachment (L1262)
- structure ResidentialExecutionSafeguards (L1280)
- def ValidResidentialExecutionSafeguards (L1312)

### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts

**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)

- structure MagistratesCivilAppeal (L1343)
- def ValidMagistratesCivilAppeal (L1355)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1368)

### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice

**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)

- structure ReviewApplication (L1378)
- def ValidReviewApplication (L1386)

### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders

**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)

- structure OrderSuspension (L1396)
- def ValidOrderSuspension (L1402)

### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs

**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1409)
- def MayApplyForSecurityOrder (L1416)
- structure Rule47RegistrarAmountDecision (L1425)
- def Rule47RegistrarAmountDecisionCompliant (L1430)
- structure Rule47SecurityApplicationAndRemedy (L1435)
- def Rule47SecurityApplicationAndRemedyCompliant (L1446)
- structure Rule47SecurityFormAndIncrease (L1457)
- def Rule47SecurityFormAndIncreaseCompliant (L1467)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L1478)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L1485)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1590)
- def ValidSwornTranslatorAdmission (L1596)
- structure ForeignLanguageDocument (L1601)
- def ValidForeignDocumentTranslation (L1608)
- structure CourtInterpreter (L1614)
- def ValidCourtInterpretation (L1619)

- structure Rule59TranslatorAdmissionAndRegistration (L1626)
- def Rule59AdmissionAndRegistrationCompliant (L1639)
- structure Rule60CertifiedTranslationEffect (L1652)
- def Rule60CertifiedTranslationEffectCompliant (L1663)
- structure Rule61InterpreterSafeguardsAndCosts (L1672)
- def Rule61InterpreterAndCostsCompliant (L1688)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1705)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1712)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1720)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L1729)
- def ValidHearingBundle (L1737)

- structure Rule62FilingAndInspection (L1805)
- def Rule62FilingAndInspectionCompliant (L1824)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L1884)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L1746)
- def SufficientForeignAuthentication (L1757)

- structure Rule63ForeignDocumentExceptions (L1840)
- def Rule63ForeignDocumentExceptionsCompliant (L1851)
- theorem rule63_no_seal_requires_officer_certificate (L1890)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L1770)
- def RegistrarMayDestroyDocuments (L1776)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L1783)
- def CommissionerEligibleForOtherDivisionEnrolment (L1787)

- structure Rule65CommissionerAppointmentAndNotice (L1863)
- def Rule65CommissionerAppointmentCompliant (L1872)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L1899)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 5  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L1793)
- def WritRemainsExecutable (L1798)

- structure Rule66WritPrescriptionStatus (L1929)
- def Rule66ExecutionWithoutRenewalPermitted (L1934)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L1939)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L1948)
- def ValidCostsAssessment (L1954)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 22  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L1962)
- def ValidIndigentLitigantApplication (L1971)
- structure Rule40ContinuationApplication (L2802)
- def ValidRule40ContinuationApplication (L2809)
- structure Rule40RegistrarReferral (L2815)
- def Rule40RegistrarMayRefer (L2822)
- structure Rule40AttorneyMeritsInquiry (L2826)
- def ValidRule40AttorneyMeritsInquiry (L2833)
- structure Rule40ReplacementPractitioner (L2839)
- def Rule40ReplacementNominationAvailable (L2844)
- structure Rule40RosterRotation (L2848)
- def ValidRule40RosterRotation (L2852)
- structure Rule40PractitionerWithdrawal (L2856)
- def ValidRule40PractitionerWithdrawal (L2862)
- structure Rule40OpponentChallenge (L2867)
- def Rule40OpponentMayChallenge (L2874)
- structure Rule40GratuitousRepresentationStatement (L2878)
- def ValidRule40GratuitousRepresentationStatement (L2884)
- structure Rule40IndigentRecordHeading (L2891)
- def ValidRule40IndigentRecordHeading (L2896)
- structure Rule40CostsDistribution (L2900)
- def ValidRule40CostsDistribution (L2908)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L1981)
- def ExemptFromOpposingPartySecurity (L1985)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 5  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L1990)
- def RequiredCriminalRecordTransfer (L1995)

- structure Rule64ACriminalArchiveScope (L1909)
- def Rule64ACriminalArchiveTransferCompliant (L1915)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L1921)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L2001)
- def ValidRule71Disposition (L2005)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 42  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).

- structure TrialSubpoena (L2012)
- def ValidTrialSubpoena (L2017)
- structure DocumentProductionSubpoena (L2021)
- def ValidDocumentProduction (L2034)
- structure AffidavitEvidenceException (L2044)
- def AffidavitEvidencePermitted (L2050)
- structure AudiovisualEvidenceApplication (L2054)
- def ValidAudiovisualEvidenceApplication (L2062)
- structure Rule38ThingProductionSubpoena (L2596)
- structure Rule38DocumentReturnEntitlement (L2622)
- structure Rule38CommissionApplication (L2631)
- def Rule38CommissionOrderAvailable (L2639)
- structure Rule38CommissionSubpoena (L2647)
- inductive Rule38CommissionExaminationMode (L2656)
- structure Rule38CommissionExamination (L2661)
- structure Rule38CommissionObjection (L2676)
- structure Rule38CommissionRecord (L2688)
- structure Rule38AudiovisualOrder (L2704)
- structure Rule38AudiovisualLinkDefinition (L2720)

- def ValidRule38ThingProduction (L2610)
- def ValidRule38DocumentReturnEntitlement (L2627)
- def ValidRule38CommissionOrder (L2643)
- def ValidRule38CommissionSubpoena (L2652)
- def ValidRule38CommissionExamination (L2667)
- def ValidRule38CommissionObjection (L2682)
- def ValidRule38CommissionRecord (L2697)
- def ValidRule38AudiovisualOrder (L2713)
- def ValidRule38AudiovisualLinkDefinition (L2726)
- structure ThingProductionSubpoena (L529)
- def ValidThingProductionSubpoena (L542)
- structure CommissionEvidenceOrder (L554)
- def ValidCommissionEvidenceOrder (L561)
- structure CommissionWitnessSubpoena (L566)
- def ValidCommissionWitnessSubpoena (L571)
- structure CommissionerOralEvidenceProcedure (L575)
- def ValidCommissionerOralEvidenceProcedure (L583)
- structure CommissionerAdmissibilityObjection (L591)
- def ValidCommissionerAdmissibilityObjection (L596)
- structure CommissionEvidenceRecord (L601)
- def ValidCommissionEvidenceRecord (L609)
- structure AudiovisualLinkDefinition (L617)
- def ValidAudiovisualLinkDefinition (L621)
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.

### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management

**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)

- structure JudicialCaseManagementDesignation (L2072)
- def SubjectToJudicialCaseManagement (L2077)
- structure TrialReadinessCertification (L2083)
- def ValidTrialReadinessCertification (L2091)
- structure CaseManagementConferencePreparation (L2100)
- def ValidCaseManagementConferencePreparation (L2107)
- structure CaseManagementJudicialSeparation (L2115)
- def ValidCaseManagementJudicialSeparation (L2119)
- structure CaseManagementComplianceLetter (L2125)
- def ValidCaseManagementComplianceLetter (L2132)
- def TrialMayProceedInJudiciallyManagedCase (L2140)
- structure CaseManagementDiscoveryDirection (L2144)
- def ValidCaseManagementDiscoveryDirection (L2148)
- structure CaseManagementConferenceNotice (L2153)
- def ValidCaseManagementConferenceNotice (L2160)
- structure CaseManagementConferenceMinute (L2168)
- def ValidCaseManagementConferenceMinute (L2176)
- structure CaseManagementDetailedIssuesStatement (L2185)
- def ValidCaseManagementDetailedIssuesStatement (L2190)
- structure CaseManagementPreTrialMeetingAgenda (L2195)
- def ValidCaseManagementPreTrialMeetingAgenda (L2207)
- structure CaseManagementConferenceJudgeEngagement (L2220)
- def ValidCaseManagementConferenceJudgeEngagement (L2227)
- structure CaseManagementConferenceDecision (L2235)
- def ValidCaseManagementConferenceDecision (L2250)
- structure CaseManagementRecordForTrial (L2260)
- def ValidCaseManagementRecordForTrial (L2268)
- structure CaseManagementFailureCosts (L2276)
- def ValidCaseManagementFailureCosts (L2280)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L2284)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L2290)
- def ValidHighCourtAppealLeave (L2296)
- structure HighCourtAppealNotice (L2301)
- def ValidHighCourtAppealNotice (L2308)
- structure HighCourtAppealSetDown (L2314)
- def ValidHighCourtAppealSetDown (L2323)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L2341)
- structure Rule49AppealSecurity (L2346)
- def ValidRule49AppealSecurity (L2354)
- theorem rule49_security_is_not_automatic (L2360)
- theorem rule49_security_requires_good_cause (L2367)
- theorem rule49_registrar_fixes_ordered_security_amount (L2374)
- structure Rule49RecordSecurityInteraction (L2384)
- def ValidRule49RecordSecurityInteraction (L2390)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2397)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2416)
- def ValidMagistratesCriminalAppealNotice (L2421)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2428)
- def ValidSupremeCourtCriminalAppealRecord (L2435)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2445)
- def ValidInterpleaderNotice (L2455)
- inductive Rule58SubjectMatter (L1497)
- structure Rule58StakeSecurity (L1503)
- def Rule58StakeSecurityCompliant (L1515)
- structure Rule58ClaimantResponse (L1529)
- def Rule58ClaimantResponseCompliant (L1539)
- structure Rule58CourtDirections (L1548)
- def Rule58CourtDirectionsCompliant (L1557)
- structure Rule58ActionStay (L1563)
- def Rule58ActionStayCompliant (L1568)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1573)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1580)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2467)
- def ValidLawChallengeJoinder (L2471)
- structure RulesBoardChallenge (L2475)
- def ValidRulesBoardChallenge (L2480)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2487)
- def ValidExecutionWritIssue (L2492)
- def CostsMayBeIncludedInExecutionProcess (L2495)
- structure MovableAttachment (L2499)
- def ValidMovableAttachment (L2509)
- structure MovableExecutionSale (L2516)
- def ValidMovableExecutionSale (L2525)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2536)
- def ValidCriminalFullCourtAppeal (L2547)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2561)
- def rule67FeeCents (L2568)
- theorem rule67_certificate_fee_is_two_rand (L2572)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2575)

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

- def rule6FiveCourtDayDeadlineSpecification (L11927)
- def rule6NoAnswerSetDownApplicationExpiry (L11931)
- def rule6AfterReplySetDownApplicationExpiry (L11936)
- def rule6NoReplySetDownApplicationExpiry (L11941)
- def rule6QuestionOfLawSetDownApplicationExpiry (L11946)
- def rule6AllocatedDateNoticeExpiry (L11951)
- def rule6FiveDayDeadlineSatisfied (L11956)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L11963)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L11968)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L11973)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L11978)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L11983)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L11988)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L11993)
- theorem rule6_after_reply_accepts_fifth_court_day (L11998)
- theorem rule6_after_reply_rejects_sixth_court_day (L12003)
- theorem rule6_no_reply_accepts_fifth_court_day (L12008)
- theorem rule6_no_reply_rejects_sixth_court_day (L12013)
- theorem rule6_question_of_law_accepts_fifth_court_day (L12018)
- theorem rule6_question_of_law_rejects_sixth_court_day (L12023)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L12028)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L12033)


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

- structure Rule2CourtSittings (L12056)
- def ValidRule2CourtSittings (L12083)
- theorem rule2_terms_notice_requires_publication_and_posting (L12108)
- theorem rule2_non_court_start_moves_to_next_court_day (L12116)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L12124)
- theorem rule2_recess_preserves_minimum_judicial_availability (L12132)
- theorem rule2_other_time_direction_requires_threshold (L12144)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L12152)
- def Rule2MayDirectAtOtherTime (L12166)
- def Rule2MayDirectAtOtherTimeDuringRecess (L12171)
- def Rule2MayDirectAtOtherPlace (L12175)
- theorem rule2_other_time_threshold_confers_discretionary_power (L12181)
- theorem rule2_directed_business_requires_sitting_and_discharge (L12186)
- theorem rule2_recess_is_within_alternative_time_discretion (L12195)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L12202)
- def rule2AllConditionsWitness (L12212)
- theorem rule2_all_conditions_positive_witness_is_valid (L12236)
- def rule2AdjustedTermBoundaryWitness (L12242)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L12249)
- def rule2StartWithoutForwardAdjustmentWitness (L12253)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L12257)
- def rule2EndWithoutBackwardAdjustmentWitness (L12262)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L12266)
- def rule2RecessWithoutJudgeAvailabilityWitness (L12271)
- theorem rule2_rejects_recess_without_available_judge (L12275)
- def rule2OtherTimeWithoutThresholdWitness (L12280)
- theorem rule2_rejects_other_time_direction_without_threshold (L12284)
- def rule2OtherPlaceWithoutSection6_7Witness (L12289)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L12293)
- def rule2NonRecessIntervalWitness (L12298)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L12302)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5716)
- inductive Rule3Transaction (L5723)
- structure Rule3RegistryAccess (L5730)
- def Rule3OrdinaryOfficeHours (L5737)
- def Rule3RestrictedFilingHours (L5741)
- def Rule3IsRestrictedTransaction (L5745)
- def Rule3OrdinarilyOpen (L5748)
- def Rule3MayAcceptAtAnyTime (L5755)
- def Rule3MustAcceptByJudicialDirection (L5758)
- def Rule3PermittedAccess (L5761)
- theorem rule3_saturday_is_not_ordinary_office_day (L5764)
- theorem rule3_sunday_is_not_ordinary_office_day (L5769)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5774)
- theorem rule3_process_filing_closes_at_15h (L5779)
- theorem rule3_judicial_direction_requires_acceptance (L5790)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5795)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5802)
- def Rule5InstitutingServicePermitted (L5807)
- structure Rule5LeaveApplication (L5811)
- def Rule5ValidLeaveApplication (L5820)
- structure Rule5LeaveOrder (L5827)
- def Rule5ValidPublicationOrder (L5835)
- structure Rule5NonInstitutingDocumentRequest (L5841)
- def Rule5ValidNonInstitutingLeaveRoute (L5849)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5856)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5865)
- theorem rule5_publication_requires_form1_approval_and_signature (L5872)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5880)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5892)
- def Rule10ACompliantChallenge (L5900)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5908)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5914)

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

- inductive Rule4ServiceMethod (L5999)
- structure Rule4ServiceFacts (L6017)
- def Rule4ValidServiceMethod (L6038)
- theorem rule4_residence_service_requires_adult_in_charge (L6071)
- theorem rule4_employment_service_requires_adult_in_authority (L6078)
- theorem rule4_domicilium_left_only_when_no_person_present (L6085)
- theorem rule4_company_affixing_requires_no_willing_employee (L6092)
- theorem rule4_written_agent_requires_written_authority (L6099)
- theorem rule4_joint_representatives_each_must_be_served (L6106)
- inductive Rule4ServiceDocumentKind (L6341)
- inductive Rule4Day (L6348)
- structure Rule4ServiceTiming (L6353)
- def Rule4SundayServicePermitted (L6359)
- def Rule4TimingCompliant (L6364)
- theorem rule4_sunday_civil_process_requires_direction (L6368)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6379)
- structure Rule4ExplanationAndReturn (L6385)
- def Rule4ExplanationDutySatisfied (L6389)
- theorem rule4_service_requires_explanation_and_record (L6393)
- structure Rule4AlternativeDirections (L6399)
- def Rule4AlternativeDirectionValid (L6406)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L6413)
- inductive Rule4ServiceProof (L6419)
- structure Rule4ProofFacts (L6425)
- def Rule4ProofOfServiceValid (L6433)
- theorem rule4_sheriff_service_proved_by_return (L6441)
- theorem rule4_non_sheriff_service_requires_affidavit (L6448)
- structure Rule4InitiatingApplicationAttorneyService (L6116)
- def Rule4AttorneyOfRecordServicePermitted (L6121)
- inductive Rule4ListedForeignServiceCountry (L6127)
- structure Rule4ForeignServiceAuthority (L6142)
- def Rule4ForeignServiceAuthorityCompliant (L6158)
- structure Rule4ForeignServiceTransmission (L6174)
- def Rule4ForeignServiceTransmissionCompliant (L6183)
- structure Rule4ForeignServiceProof (L6193)
- def Rule4ForeignServiceProofCompliant (L6205)
- structure Rule4IncomingForeignServiceRequest (L6217)
- def Rule4IncomingForeignServiceRequestCompliant (L6232)
- structure Rule4ServiceProofFilingAndStateService (L6249)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6263)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6277)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6285)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6292)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6299)
- structure Rule4DomesticServiceReturnDetails (L6309)
- def Rule4DomesticServiceReturnDetailsCompliant (L6313)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6326)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 19  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6614)
- inductive Rule17SummonsForm (L6619)
- def Rule17RequiredSummonsForm (L6624)
- structure Rule17SummonsParticulars (L6629)
- def Rule17SummonsFormCompliant (L6635)
- theorem rule17_liquidated_demand_uses_form9 (L6641)
- theorem rule17_other_claim_uses_form10_with_particulars (L6649)
- structure Rule17SummonsAddressFacts (L6663)
- def Rule17SummonsAddressCompliant (L6678)
- structure Rule17ElectronicServiceElection (L6735)
- def Rule17ElectronicExchangePermitted (L6746)
- theorem rule17_alternative_service_election_requires_specified_method (L6760)
- structure Rule17SummonsPartyDetails (L6690)
- def ValidRule17SummonsPartyDetails (L6707)
- theorem rule17_defendant_representative_capacity_must_be_stated (L6723)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L6729)
- def Rule17CourtConsentNormativeForce (L6755)
- theorem rule17_court_consent_power_is_discretionary (L6757)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L6766)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6782)
- def Rule18SignatureCompliant (L6826)
- def Rule18GeneralPleadingCompliant (L6832)
- def Rule18ContractParticularsCompliant (L6843)
- def Rule18DivorceParticularsCompliant (L6848)
- def Rule18DamagesParticularsCompliant (L6854)
- def Rule18ImpliedTermCircumstancesRequired (L6867)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6869)
- def Rule18NonComplianceIsIrregularStep (L6873)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6879)
- theorem rule18_written_contract_requires_copy (L6885)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6892)
- theorem rule18_death_claim_requires_birth_dates (L6904)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6910)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 14  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L6922)
- def Rule11CourtMayDirectFurtherProcedure (L6935)
- def Rule11CourtMayGiveSingleJudgment (L6938)
- def Rule11FurtherProcedureDirectionValid (L6941)
- def Rule11SingleJudgmentValid (L6945)
- def Rule11FurtherProcedureNormativeForce (L6949)
- def Rule11SingleJudgmentNormativeForce (L6950)
- theorem rule11_further_procedure_power_is_discretionary (L6952)
- theorem rule11_single_judgment_power_is_discretionary (L6955)
- theorem rule11_further_procedure_direction_requires_consolidation (L6958)
- theorem rule11_single_judgment_requires_consolidation (L6964)
- def Rule11ValidConsolidation (L6970)
- theorem rule11_consolidation_requires_notice_and_party_application (L6978)
- theorem rule11_consolidated_actions_proceed_as_one (L6983)

**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L7124)
- structure Rule14EntityProceedingFacts (L7130)
- def Rule14EntityMaySueOrBeSued (L7158)
- def Rule14PartnerParticularsCompliant (L7161)
- def Rule14PartnerNamingCompliant (L7168)
- def Rule14DeemedPartyCompliant (L7173)
- def Rule14StatusDisputeRoute (L7176)
- def Rule14AssociationParticularsCompliant (L7179)
- def Rule14PartnerExecutionSequence (L7185)
- def Rule14DissolutionContinuation (L7190)
- theorem rule14_partner_particulars_due_within_ten_days (L7194)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L7202)
- theorem rule14_dissolution_does_not_terminate_proceedings (L7210)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L7222)
- def Rule20DeclarationRequired (L7235)
- def Rule20DeclarationCompliant (L7240)
- theorem rule20_declaration_due_within_fifteen_days (L7248)
- structure Rule21FurtherParticulars (L7254)
- def Rule21RequestPermitted (L7267)
- def Rule21ReplyCompliant (L7271)
- def Rule21CourtApplicationAvailable (L7276)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L7280)
- theorem rule21_reply_due_within_ten_days (L7286)
- structure Rule22PleaFacts (L7292)
- def Rule22PleaDue (L7309)
- def Rule22PleaContentCompliant (L7315)
- def Rule22ReconventionPostponement (L7323)
- def Rule22UnansweredAllegationsDeemedAdmitted (L7327)
- theorem rule22_plea_requires_material_facts_and_responses (L7330)
- structure Rule23ExceptionOrStrikeOut (L7337)
- def Rule23ExceptionGround (L7354)
- def Rule23VaguenessNoticeCompliant (L7357)
- def Rule23ExceptionTimingCompliant (L7362)
- def Rule23ExceptionCompliant (L7368)
- def Rule23StrikeOutCompliant (L7373)
- theorem rule23_vague_exception_requires_prior_opportunity (L7381)
- theorem rule23_strike_out_requires_prejudice (L7388)
- structure Rule24ReconventionClaim (L7393)
- def Rule24DeliveryPermitted (L7405)
- def Rule24ReconventionCompliant (L7409)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L7416)
- theorem rule24_joining_other_persons_requires_leave (L7421)
- structure Rule25ReplicationSequence (L7427)
- def Rule25InitialResponseCompliant (L7441)
- def Rule25FurtherPleadingCompliant (L7447)
- def Rule25BareJoinderNeedsNoReplication (L7454)
- def Rule25IssueJoinedAndPleadingsClosed (L7457)
- theorem rule25_bare_joinder_does_not_require_replication (L7460)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L7466)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L7600)
- def Rule26AutomaticBar (L7611)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L7622)
- theorem rule26_other_pleading_requires_notice_before_bar (L7630)
- structure Rule27ExtensionApplication (L7639)
- def Rule27TimeReliefPermitted (L7652)
- def Rule27LateExtensionPermitted (L7655)
- def Rule27CondonationPermitted (L7658)
- def Rule27RuleNisiRevivalPermitted (L7661)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L7665)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L7670)
- structure Rule28AmendmentProcedure (L7675)
- def Rule28NoticeCompliant (L7693)
- def Rule28ObjectionCompliant (L7697)
- def Rule28UnopposedAmendmentPermitted (L7703)
- def Rule28CourtAuthorisedAmendmentCompliant (L7707)
- def Rule28ConsequentialAdjustmentCompliant (L7712)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L7716)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L7722)
- structure Rule29PleadingsClosureFacts (L7728)
- def Rule29PleadingsClosed (L7742)
- def Rule29TrialNoticeCompliant (L7749)
- def Rule29WrittenAgreementClosureCompliant (L7756)
- theorem rule29_written_closure_agreement_must_be_filed (L7761)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7767)
- structure Rule30IrregularProceedingRemedy (L7775)
- def Rule30ApplicationAdmissible (L7790)
- def Rule30CourtRemedy (L7799)
- def Rule30FurtherStepProhibited (L7803)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7808)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L7887)
- def Rule31ConfessionPermitted (L7896)
- def Rule31ConfessionJudgmentApplication (L7902)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7907)
- structure Rule31DefaultJudgmentFacts (L7914)
- def Rule31NonLiquidatedDefaultRoute (L7927)
- def Rule31DefaultHearingNoticeCompliant (L7933)
- def Rule31RescissionWithinTwentyDays (L7937)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7941)
- theorem rule31_default_rescission_window_is_twenty_days (L7947)
- structure Rule31RegistrarDefaultJudgment (L7952)
- def Rule31RegistrarRouteCompliant (L7965)
- def Rule31RegistrarReconsiderationCompliant (L7973)
- structure Rule31PaidJudgmentRescission (L7979)
- def Rule31PaidRescissionCompliant (L7989)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L7996)
- inductive Rule32EligibleClaim (L8004)
- structure Rule32SummaryJudgmentApplication (L8011)
- def Rule32ApplicationCompliant (L8023)
- structure Rule32DefenceToSummaryJudgment (L8034)
- def Rule32DefenceEstablished (L8043)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L8052)
- theorem rule32_bona_fide_defence_requires_full_particulars (L8058)
- structure Rule33SpecialCase (L8070)
- def Rule33SpecialCaseCompliant (L8084)
- structure Rule33SeparateQuestion (L8093)
- def Rule33SeparateQuestionPermitted (L8102)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L8106)
- structure Rule34OfferOrTender (L8114)
- def Rule34OfferValid (L8136)
- def Rule34AcceptanceTimelyOrAuthorised (L8146)
- def Rule34DefaultEnforcementAvailable (L8151)
- def Rule34WithoutPrejudiceConfidentiality (L8156)
- def Rule34CostsReconsiderationWindow (L8160)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L8164)
- theorem rule34_default_enforcement_requires_five_day_notice (L8174)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L8185)
- def Rule34AApplicationPermitted (L8206)
- def Rule34AApplicationEvidenceCompliant (L8212)
- def Rule34AInterimPaymentOrderPermitted (L8216)
- def Rule34AConfidentialityAndWithdrawal (L8224)
- def Rule34AFinalAdjustmentPermitted (L8228)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L8231)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L8236)
- theorem rule34a_withdrawal_requires_court_consent (L8243)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L8443)
- def Rule38WitnessSubpoenaCompliant (L8460)
- def Rule38DocumentProductionCompliant (L8464)
- def Rule38ThingProductionCompliant (L8472)
- structure Rule38AffidavitEvidence (L8480)
- def Rule38AffidavitEvidencePermitted (L8487)
- structure Rule38CommissionEvidence (L8491)
- def Rule38CommissionOrderPermitted (L8501)
- def Rule38CommissionRecordCompliant (L8505)
- structure Rule38AudiovisualEvidence (L8510)
- def Rule38AudiovisualOrderCompliant (L8520)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L8526)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L8531)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L8541)
- def Rule40ApplicationEligible (L8564)
- def Rule40ContinuationApplicationCompliant (L8568)
- def Rule40FinancialQualificationCompliant (L8573)
- def Rule40PractitionerAppointmentCompliant (L8578)
- def Rule40FreeProcessAndControl (L8583)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L8589)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L8594)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L8605)
- def Rule41WithdrawalPermitted (L8615)
- def Rule41WithdrawalCostsEffect (L8619)
- structure Rule41AbandonmentFacts (L8622)
- def Rule41AbandonmentCompliant (L8629)
- structure Rule41SettlementPerformance (L8634)
- def Rule41SettlementNotificationDuty (L8642)
- def Rule41SettlementJudgmentApplication (L8646)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L8651)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L8661)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 26  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L8671)
- def Rule42GroundForRelief (L8681)
- def Rule42ApplicationAndNoticeCompliant (L8689)
- theorem rule42_ambiguous_order_variation_limited_to_error (L8695)
- theorem rule42_party_application_requires_notice_to_affected_interests (L8701)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L8707)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L8712)
- structure Rule43MatrimonialInterimRelief (L8721)
- def Rule43ReliefWithinScope (L8745)
- def Rule43ApplicationCompliant (L8751)
- def Rule43RespondentReplyCompliant (L8758)
- def Rule43DefaultBar (L8762)
- def Rule43HearingCompliant (L8765)
- def Rule43CourtDiscretionAvailable (L8771)
- def Rule43VariationPermitted (L8777)
- theorem rule43_respondent_reply_due_within_ten_days (L8781)
- theorem rule43_material_change_allows_variation (L8786)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L8793)
- structure Rule44DivorceServiceAndContinuation (L8800)
- def Rule44ServiceCompliant (L8808)
- def Rule44ContinuationEligible (L8815)
- def Rule44PostponedUndefendedProceedingMayContinue (L8821)
- theorem rule44_continuation_requires_undefended_postponed_claim (L8825)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L8830)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L8839)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L8845)

**Proof boundary:** models Rule 42's three grounds, conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, mandatory registrar/notice duties and separately represented discretionary evidence, disposition and variation powers; and Rule 44 personal service, the conjunctive undefended/postponed eligibility gate, permission (rather than mandatory occurrence) for continuation before another court, a negative eligibility witness, and the express non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 evidence/costs, Rule 44 service exceptions/full divorce procedure and all Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property

**Declarations:** 20  
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).

- structure Rule46ImmovableExecution (L8856)
- def Rule46WritMayIssue (L8928)
- def Rule46WritContentCompliant (L8933)
- def Rule46PreferentSaleGate (L8949)
- def Rule46SaleNoticeAndTimingCompliant (L8962)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L8977)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L8984)
- def Rule46ConditionsOfSaleCompliant (L8990)
- def Rule46ConditionsModificationRouteCompliant (L9003)
- def Rule46DistributionCompliant (L9011)
- theorem rule46_writ_requires_movable_return_or_special_executability (L9021)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L9028)
- structure Rule46SheriffSaleAdministration (L9041)
- def Rule46SheriffSaleAdministrationCompliant (L9059)
- structure Rule46PurchaserDefaultAndEviction (L9076)
- def Rule46PurchaserDefaultCompliant (L9091)
- structure Rule46DistributionReview (L9106)
- def Rule46DistributionReviewCompliant (L9122)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L9137)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L9144)

**Proof boundary:** models the insufficient-movables/special-executability/registrar-judgment gateway; property and title identifiers; Form 20/20A attachment and service; conditional registrar postal service; detailed preferent-creditor/reserve-price gate; 45-day sale/special leave; forthwith and 10-day sheriff notices; sale notice content/copies/publication; CPA auction compliance; Form 21 and staged conditions; modification route; purchaser default, loss report and eviction; transfer/trust and distribution plan. GN R.3397 primary page-image verification, Rule 46A integration, inspection/good-cause edge cases, full preference arithmetic and independent review remain open.

### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property

**Declarations:** 10  
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).

- def Rule46AttachmentCompliant (L8938)
- structure Rule46AResidentialExecution (L9156)
- def Rule46AApplicationCompliant (L9195)
- def Rule46APrimaryResidenceOrderPermitted (L9203)
- def Rule46ARespondentAndHearingCompliant (L9212)
- def Rule46AEvidenceCompliant (L9220)
- def Rule46AReservePriceAndAuctionReview (L9229)
- def Rule46ACourtPowers (L9236)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L9239)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L9249)

**Proof boundary:** models primary-residence judicial oversight, alternative means, Form 2A application/service, respondent affidavit and hearing timetable, valuation/encumbrance evidence, reserve-price factors and post-auction sheriff report. Full affected-party evidence, judicial discretion and post-auction remedies remain open.

### lean/RuleSpecificModels.lean — Rule 47 — security for costs

**Declarations:** 11  
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).

- structure Rule47SecurityForCosts (L9262)
- def Rule47DemandCompliant (L9286)
- def Rule47CourtApplicationAvailable (L9294)
- def Rule47CourtDefaultRemedyAvailable (L9302)
- def Rule47SecurityFormCompliant (L9306)
- def Rule47RegistrarAmountDecisionFinal (L9311)
- def Rule47RegistrarIncreaseAvailable (L9318)
- theorem rule47_security_demand_requires_grounds_and_amount (L9324)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L9330)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L9339)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L9346)

**Proof boundary:** models entitlement/desire and prompt demand notice; grounds and amount; registrar's final amount determination where only amount is contested; optional on-notice court application and potential security/stay order after contested liability or 10-day non-furnishing; discretionary default remedies after a reasonable time; registrar-directed security form/amount/manner unless court or parties direct otherwise; and registrar increase on beneficiary application, notice and insufficiency. Rule 47A legal-aid exemption is kept in its separate model. Entitlement categories, reasonable-time case-law, costs consequences and historical amendment proof remain open.

### lean/RuleSpecificModels.lean — Rule 48 — review of taxation

**Declarations:** 13
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).

- structure Rule48TaxationReview (L9355)
- def Rule48ReviewNoticeCompliant (L9396)
- def Rule48TaxingMasterCaseCompliant (L9408)
- def Rule48SubmissionsSequenceCompliant (L9416)
- theorem rule48_optional_submission_route_does_not_force_a_report (L9430)
- def Rule48FurtherInformationCompliant (L9438)
- def Rule48JudicialPowersAvailable (L9447)
- def Rule48CostsDiscretionAvailable (L9453)
- theorem rule48_review_notice_due_within_fifteen_days (L9457)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L9462)
- theorem rule48_stated_case_records_any_finding_of_fact (L9468)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L9474)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L9484)

**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment

**Declarations:** 47  
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).

- structure Rule45ExecutionWrit (L9499)
- def Rule45WritIssueCompliant (L9527)
- def Rule45CostsDistributionCompliant (L9534)
- def Rule45MovableAttachmentCompliant (L9538)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L9553)
- def Rule45ThirdPartyClaimRetentionRequired (L9560)
- def Rule45SheriffReturnCompliant (L9564)
- structure Rule45MovableSale (L9567)
- def Rule45MovableSaleCompliant (L9583)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L9594)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L9600)
- structure Rule45IncorporealAttachment (L9622)
- def Rule45IncorporealAttachmentComplete (L9636)
- structure Rule45ThirdPartyInterestAttachment (L9645)
- def Rule45ThirdPartyInterestAttachmentComplete (L9652)
- def Rule45ThirdPartyInterestInspectionPower (L9660)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L9665)
- structure Rule45GarnisheeAttachment (L9672)
- def Rule45GarnisheeAttachmentPermitted (L9701)
- def Rule45GarnisheeReceiptEffect (L9706)
- def Rule45GarnisheeDefaultNoticeRequired (L9710)
- def Rule45GarnisheeShowCauseAvailable (L9713)
- def Rule45GarnisheeUncontestedExecutionPower (L9718)
- def Rule45GarnisheePartDisputeRemedy (L9723)
- def Rule45GarnisheeNoAdmissionRemedy (L9727)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L9731)
- def Rule45GarnisheeAlternativeDispositionPower (L9736)
- def Rule45GarnisheeSafeguards (L9741)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L9745)
- theorem rule45_garnishee_default_requires_sheriff_notification (L9751)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L9758)
- structure Rule45SecurityUndertaking (L9768)
- def Rule45SecurityUndertakingCompliant (L9777)
- structure Rule45CustodyAndStorage (L9784)
- def Rule45CustodyAndStorageCompliant (L9792)
- structure Rule45MovableDistribution (L9800)
- def Rule45MovableDistributionCompliant (L9818)
- def Rule45IncorporealInspectionPower (L9836)
- structure Rule45LienAttachment (L9840)
- def Rule45LienAttachmentComplete (L9847)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L9852)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L9859)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L9865)
- def Rule45ThirdPartyRightsCompliant (L9872)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L9878)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L9884)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L9891)

**Proof boundary:** models writ/costs alternatives and distribution exclusion; sheriff location, satisfaction demand, property-pointing/search sequence, immediate inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 security/custody; ordinary/perishable sale split and separate 15-day notice; incorporeal, pledged/leased/conditional-sale interest and lien attachment; garnishee attachment, receipt, default, show-cause, contested/uncontested powers, court-cost discretion and alternative debt disposal; distribution, prior hypothec, separate 10-day notice, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, the immediate-perishable/15-day-notice tension, case-law boundaries and independent practitioner review remain open.

### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders

**Declarations:** 3  
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).

- structure Rule45ASuspension (L9896)
- def Rule45ASuspensionPermitted (L9903)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L9907)

**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L9918)
- def Rule1AEJusticeApplies (L9922)
- theorem rule1a_ejustice_applies_only_where_operational (L9925)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L9932)
- def Rule30AQualifyingDefault (L9944)
- def Rule30ANoticeAndApplicationPermitted (L9949)
- def Rule30ACourtRemedies (L9955)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L9959)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 14  
**Rule/source references:** [Rules 59–61, Uniform Rules of Court, source transcription lines 5735–5845](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5735-L5845).

- structure Rule59SwornTranslatorAdmission (L9968)
- def Rule59AdmissionCompliant (L9980)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L9990)
- structure Rule60DocumentTranslation (L9997)
- def Rule60SwornTranslationRequired (L10008)
- def Rule60TranslationCompliant (L10011)
- def Rule60AlternativeTranslationPermitted (L10015)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L10022)
- structure Rule61InterpreterUse (L10029)
- def Rule61InterpreterRequired (L10041)
- def Rule61CompetenceInquiryPermitted (L10046)
- def Rule61InterpretationCostsCompliant (L10051)
- theorem rule61_interpreter_must_be_competent_and_sworn (L10058)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L10065)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L10075)
- def Rule49Pre2026LeaveApplicationCompliant (L10103)
- def Rule49Pre2026AppealNoticeCompliant (L10109)
- def Rule49Pre2026CrossAppealCompliant (L10113)
- def Rule49Pre2026NoticeParticularsCompliant (L10116)
- def Rule49Pre2026SetDownAndLapseCompliant (L10119)
- def Rule49Pre2026RecordAndHearingCompliant (L10124)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L10133)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L10142)
- structure Rule49ACriminalFullCourtAppealPre2026 (L10149)
- def Rule49APre2026CriminalAppealCompliant (L10164)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L10175)
- structure Rule50MagistratesCivilAppealPre2026 (L10182)
- def Rule50Pre2026AppealProsecutionCompliant (L10201)
- def Rule50Pre2026SetDownCompliant (L10208)
- def Rule50Pre2026RecordCompliant (L10215)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L10219)
- structure Rule51MagistratesCriminalAppealPre2026 (L10229)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L10245)
- def Rule51Pre2026RecordResponsibilityCompliant (L10250)
- def Rule51Pre2026Section309CNoticeCompliant (L10254)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L10259)
- structure Rule52SupremeCourtAppealRecordPre2026 (L10268)
- def Rule52Pre2026RecordTransmissionCompliant (L10280)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L10290)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 24  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L10301)
- def Rule55SummonsProcessCompliant (L10318)
- def Rule55ArrestProcessCompliant (L10323)
- def Rule55UnpaidFineExecutionCompliant (L10326)
- structure Rule56CriminalServiceAndEvidence (L10329)
- def Rule56PoliceServicePermitted (L10335)
- def Rule56Rule39EvidenceProvisionsApply (L10338)
- structure Rule57CuratorshipApplication (L10341)
- def Rule57InitialApplicationCompliant (L10369)
- def Rule57SupportingEvidenceCompliant (L10376)
- def Rule57CuratorAndMasterReportsCompliant (L10380)
- def Rule57ReleaseApplicationCompliant (L10387)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L10391)
- theorem rule57_release_requires_notice_to_curator_and_master (L10396)
- structure Rule57APOCAApplication (L10401)
- def Rule57APOCAApplicationCompliant (L10417)
- def Rule57AInterlocutoryApplicationCompliant (L10426)
- structure Rule58Interpleader (L10429)
- def Rule58SubjectMatterSecured (L10453)
- def Rule58NoticeAndAffidavitCompliant (L10457)
- def Rule58ClaimantDefaultRemedy (L10465)
- def Rule58CourtPowersAndStay (L10469)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L10475)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L10480)

**Proof boundary:** Partial models for circuit criminal process, police service and Rule 39 evidence cross-application; Rule 57 curatorship and Master/court reports; Rule 57A POCA curator applications; and interpleader subject matter, notices, claimant default, court powers and stay. Detailed safeguards and all discretionary pathways remain open.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 20  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L10489)
- def Rule63RecognisedAuthenticationRoute (L10505)
- def Rule63AuthenticationSufficient (L10513)
- def Rule63MagistratesPowerOfAttorneyExemption (L10519)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L10524)
- structure Rule64RecordsRetention (L10529)
- def Rule64CivilFileDestructionPermitted (L10539)
- def Rule64ACriminalRecordTransferDue (L10544)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L10548)
- structure Rule65ForeignCommissioner (L10554)
- def Rule65CommissionerEnrolmentCompliant (L10560)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L10565)
- structure Rule66WritDuration (L10570)
- def Rule66WritRemainsExecutable (L10576)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L10580)
- structure Rule67ACostsAwardAndTaxation (L10586)
- def Rule67ACostsTariffCompliant (L10603)
- def Rule67AScaleDeterminationCompliant (L10608)
- def Rule67ACostsFactorsConsidered (L10611)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L10617)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L10630)
- def Rule71RepealApplies (L10636)
- theorem rule71_appended_schedule_exception_preserves_rule (L10642)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L10707)
- def Rule1BSystemScopeCompliant (L10715)
- theorem rule1b_scope_includes_appeals_and_reviews (L10720)
- structure Rule1BRegisteredUser (L10725)
- def Rule1BRegisteredUserCompliant (L10735)
- structure Rule1BPDFUpload (L10744)
- def Rule1BPDFDocumentCompliant (L10756)
- def Rule1BRegistrarOrCourtMaySendDocuments (L10762)
- def Rule1BNonPDFExhibitCompliant (L10766)
- structure Rule1BHyperlinks (L10770)
- def Rule1BHyperlinkCompliant (L10777)
- structure Rule1BHardCopyUpload (L10783)
- def Rule1BHardCopyCompliant (L10792)
- structure Rule1BSizeAndImageHandling (L10798)
- def Rule1BSegmentationCompliant (L10804)
- def Rule1BImageQualityCompliant (L10807)
- structure Rule1BExhibitRecord (L10810)
- def Rule1BExhibitRecordCompliant (L10817)
- structure Rule1BExistingProceedingTransition (L10822)
- def Rule1BExistingProceedingCompliant (L10829)
- structure Rule1BFilingTimeAndOutage (L10836)
- def Rule1BTimeAndFilingCompliant (L10849)
- def Rule1BOutageFallbackCompliant (L10855)
- structure Rule1BRejectionAndService (L10861)
- def Rule1BRejectionCompliant (L10875)
- def Rule1BServiceMethodCompliant (L10881)
- structure Rule1BServiceDeskAndAdjudication (L10888)
- def Rule1BServiceDeskCompliant (L10900)
- def Rule1BAdjudicationRoute (L10909)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L10914)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L10921)
- theorem rule1b_rejected_document_resubmission_is_one_day (L10928)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L10655)
- def Rule68InFormaPauperisServiceCompliant (L10671)
- def Rule68LeastCostMethodCompliant (L10676)
- def Rule68SheriffFeeDisputeCompliant (L10682)
- def Rule68SheriffAccountTaxationTimely (L10686)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L10689)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L10696)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 29  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L12310)
- def Rule49CurrentLeaveApplicationCompliant (L12348)
- def Rule49CurrentSetDownCompliant (L12354)
- def Rule49CurrentLapseCompliant (L12363)
- def Rule49CurrentRecordDeliveryCompliant (L12368)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L12377)
- def Rule49CurrentHeadsAndNoticeCompliant (L12383)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L12390)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L12397)
- theorem rule49_current_no_setdown_means_appeal_lapses (L12405)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L12412)
- def Rule49ACurrentAddressNoticeCompliant (L12433)
- def Rule49ACurrentRecordAndFeeCompliant (L12446)
- def Rule49ACurrentWrittenArgumentCompliant (L12452)
- def Rule49ACurrentRecordResponsibility (L12457)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L12463)

**Rule50 current:**

- structure Rule50MagistratesAppealCurrent2026 (L12474)
- def Rule50CurrentSetDownCompliant (L12499)
- def Rule50CurrentRecordCompliant (L12511)
- def Rule50CurrentHeadsCompliant (L12521)
- theorem rule50_current_application_deems_appeal_prosecuted (L12525)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L12533)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L12540)
- def Rule51CurrentNoticeServiceCompliant (L12556)
- def Rule51CurrentSection309CNoticeCompliant (L12567)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L12575)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L12584)
- def Rule52CurrentRecordTransmissionCompliant (L12598)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L12612)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 8  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L12622)
- def Rule53CurrentNoticeServiceCompliant (L12642)
- def Rule53CurrentRecordDispatchCompliant (L12646)
- def Rule53CurrentRegistrarAccessCompliant (L12651)
- def Rule53CurrentApplicantRecordPortionsCompliant (L12662)
- def Rule53CurrentTranscriptionCostsCompliant (L12670)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L12674)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L12679)

**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and transcription-cost allocation. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L12691)
- def Rule3AInitialApplicationCompliant (L12708)
- def Rule3ASupplementalDocumentsCompliant (L12717)
- def Rule3AOathCompliant (L12721)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L12725)
- theorem rule3a_admission_requires_oath_or_affirmation (L12732)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L12741)
- def Rule16AConstitutionalNoticeCompliant (L12765)
- def Rule16AConsentAdmissionCompliant (L12772)
- def Rule16AContestedAdmissionCompliant (L12779)
- def Rule16AOppositionCompliant (L12787)
- def Rule16ACourtControl (L12791)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L12796)
- theorem rule16a_contested_route_requires_service_on_all_parties (L12803)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L12813)
- def Rule47ASecurityExemptionApplies (L12818)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L12823)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L12835)
- def Rule68AAppearanceFeeCompliant (L12860)
- def Rule68ATransportAllowanceCompliant (L12865)
- def Rule68ASubsistenceAllowanceCompliant (L12876)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L12886)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L12892)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L12902)
- def Rule69MultiplePractitionerFeesCompliant (L12924)
- def Rule69ScaleFeeCompliant (L12929)
- def Rule69AppearanceFeeCompliant (L12934)
- def Rule69ReservationFeeCompliant (L12940)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L12949)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L12956)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 18  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L12968)
- def Rule16InitialRepresentationNoticeCompliant (L12998)
- def Rule16TerminationNoticeCompliant (L13002)
- def Rule16ServiceAddressEffect (L13011)
- def Rule16AttorneyWithdrawalNoticeCompliant (L13018)
- def Rule16FormerClientAddressAndCosts (L13026)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L13034)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L13041)
- theorem rule16_service_address_change_preserves_prior_valid_service (L13053)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L13063)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L13071)
- structure Rule16Rule40TerminationGateway (L13828)
- def Rule16Rule40TerminationGatewayValid (L13832)
- theorem rule16_party_termination_is_subject_to_rule40 (L13837)
- structure Rule16IntegratedTermination (L13843)
- def Rule16IntegratedTerminationCoherent (L13847)
- def ValidRule16IntegratedTermination (L13852)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L13858)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.


### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L13179)
- def Rule19OrdinaryNoticeCompliant (L13202)
- def Rule19StateNoticeCompliant (L13206)
- def Rule19ServiceAddressCompliant (L13210)
- def Rule19AlternativeServiceCompliant (L13216)
- def Rule19LateNoticeAndCosts (L13220)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L13225)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L13236)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L13240)
- theorem rule19_late_notice_after_default_application_carries_costs (L13247)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L13116)
- def Rule7AuthorityDisputeCompliant (L13137)
- def Rule7AuthorityAfterDisputeCompliant (L13142)
- def Rule7AppealPowerCompliant (L13147)
- def Rule7PowerExecutionCompliant (L13152)
- def Rule7StateAttorneyExemption (L13157)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L13163)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L13170)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L13259)
- def Rule38AReferralPermitted (L13282)
- def Rule38AWrittenConsentCompliant (L13285)
- def Rule38AReferralApplicationCompliant (L13293)
- def Rule38ARemunerationCompliant (L13299)
- theorem rule38a_referral_requires_written_party_consent (L13302)
- theorem rule38a_referee_powers_require_court_confirmation (L13307)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L13314)
- def Rule39PlaintiffDefaultRemedy (L13363)
- def Rule39DefendantDefaultRestriction (L13370)
- def Rule39PlaintiffAbsentRemedyCurrent (L13375)
- def Rule39SplitOnusCompliant (L13381)
- def Rule39TrialRecordCompliant (L13388)
- def Rule39TranscriptAccessCompliant (L13397)
- def Rule39TransferAndCostsCompliant (L13401)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L13405)
- theorem rule39_trial_record_includes_evidence_and_objections (L13415)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L13424)
- def Rule40OpponentApplicationCompliant (L13440)
- def Rule40IndigentCostsDistributionCompliant (L13447)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L13456)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L13464)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L13475)
- def Rule41AMediationReferralPermitted (L13505)
- def Rule41AMediationConsiderationMayBeDirected (L13508)
- def Rule41AMediationCommencementCompliant (L13512)
- def Rule41AMediationSuspensionAndDurationCompliant (L13517)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L13524)
- def Rule41AMediationConfidentialityCompliant (L13531)
- def Rule41AMediationCompletionAndMinuteCompliant (L13536)
- def Rule41AMediationSettlementAndFeesCompliant (L13549)
- theorem rule41a_mediation_after_trial_start_requires_leave (L13555)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L13562)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L13569)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L13600)
- def Rule9RepealStatusRecorded (L13605)
- def Rule9PrimaryRepealSourceVerified (L13609)
- theorem rule9_is_not_modelled_as_current_operative_text (L13612)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.


### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case

**Declarations:** 6  
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.

- structure Rule8IntegratedCase (L10946)
- def Rule8IntegratedCaseCoherent (L10961)
- def ValidRule8IntegratedCase (L11005)
- theorem rule8_integrated_case_preserves_all_component_obligations (L11019)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L11035)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L11053)

**Proof boundary:** encloses the existing summons, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.


### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials

**Declarations:** 23  
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10PlaintiffJoinder (L11073)
- def Rule10PlaintiffJoinderPermitted (L11081)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L11089)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L11094)
- structure Rule10CauseOfActionJoinder (L11101)
- def Rule10CauseOfActionJoinderPermitted (L11104)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L11108)
- structure Rule10DefendantJoinder (L11113)
- def Rule10DefendantJoinderPermitted (L11118)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L11123)
- structure Rule10TrialDisposition (L11128)
- def Rule10ValidTrialDisposition (L11136)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L11142)
- structure Rule10CostsPowers (L11152)
- def Rule10CostsOrdersAuthorised (L11169)
- def Rule10CostsNormativeForce (L11189)
- theorem rule10_costs_orders_are_discretionary_powers (L11191)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L11194)
- structure Rule10SeparateTrialApplication (L11200)
- def Rule10SeparateTrialOrderValid (L11208)
- def Rule10SeparateTrialNormativeForce (L11215)
- theorem rule10_separate_trial_power_is_discretionary (L11217)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L11220)

**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.


### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding

**Declarations:** 6  
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13IntegratedProceeding (L11438)
- def Rule13IntegratedProceedingCoherent (L11446)
- def ValidRule13IntegratedProceeding (L11479)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L11492)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L11506)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L11516)

**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.


### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes

**Declarations:** 27  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14Interpretation (L11560)
- def Rule14InterpretationValid (L11569)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L11577)
- structure Rule14PartnerParticularsTimingAndNotice (L11585)
- def Rule14PartnerParticularsTimingValid (L11596)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L11608)
- structure Rule14PartnerStatusAndEstoppel (L11620)
- def Rule14PartnerStatusAndEstoppelValid (L11628)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L11633)
- def Rule14StatusDeterminationNormativeForce (L11637)
- theorem rule14_status_determination_power_is_discretionary (L11639)
- theorem rule14_form8_service_deems_person_a_party (L11642)
- structure Rule14ExecutionAfterEntityAssets (L11648)
- def Rule14ExecutionAfterEntityAssetsValid (L11655)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L11663)
- structure Rule14ReciprocalApplications (L11673)
- def Rule14ReciprocalApplicationsValid (L11683)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L11695)
- structure Rule14AssociationParticularsTiming (L11704)
- def Rule14AssociationParticularsTimingValid (L11712)
- theorem rule14_association_particulars_due_within_ten_days (L11720)
- structure Rule14Rule21CrossReference (L11726)
- def Rule14Rule21CrossReferenceValid (L11731)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L11736)
- structure Rule14DissolutionContinuationFacts (L11743)
- def Rule14DissolutionContinuationForAssociationMemberValid (L11750)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L11758)

**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.


### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding

**Declarations:** 5  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).

- structure Rule14IntegratedProceeding (L11796)
- def Rule14IntegratedProceedingCoherent (L11807)
- def ValidRule14IntegratedProceeding (L11841)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L11862)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L11884)

**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.


### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review

**Declarations:** 22  
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15SubstitutionNoticeService (L13621)
- def Rule15SubstitutionNoticeValid (L13635)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L13649)
- theorem rule15_post_hearing_notice_requires_leave (L13656)
- structure Rule15SubstitutionConsequences (L13662)
- def Rule15SubstitutionConsequencesValid (L13667)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L13673)
- structure Rule15RepresentativeSuccessionEffect (L13680)
- def Rule15RepresentativeSuccessionEffectValid (L13688)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L13696)
- structure Rule15ReviewApplicationAndOrders (L13705)
- def Rule15ReviewApplicationValid (L13715)
- def Rule15ReviewOrdersValid (L13721)
- theorem rule15_review_orders_require_an_application (L13732)
- theorem rule15_terms_require_a_review_order (L13740)
- def Rule15ReviewNormativeForce (L13748)
- theorem rule15_review_power_is_discretionary (L13750)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L13753)
- structure Rule15IntegratedPartyChange (L13761)
- def Rule15IntegratedPartyChangeCoherent (L13768)
- def ValidRule15IntegratedPartyChange (L13789)
- theorem rule15_integrated_party_change_preserves_component_obligations (L13799)

**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.




### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent

**Declarations:** 9  
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19ElectronicConsentApplication (L13875)
- def Rule19ElectronicConsentApplicationValid (L13886)
- def Rule19ElectronicConsentNormativeForce (L13898)
- theorem rule19_court_electronic_consent_is_discretionary (L13900)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L13903)
- structure Rule19IntegratedNotice (L13913)
- def Rule19IntegratedNoticeCoherent (L13917)
- def ValidRule19IntegratedNotice (L13926)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L13936)

**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.


### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences

**Rule 20 — declaration receipt condition. Declarations:** 1  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)

- theorem rule20_declaration_clock_requires_receipt_of_notice (L7475)

**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 5  
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)

- structure Rule21TrialCostReview (L7480)
- def Rule21TrialCostReviewCompliant (L7488)
- def Rule21WastedCostsOrderNormativeForce (L7494)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L7496)
- theorem rule21_wasted_costs_order_is_discretionary (L7505)

**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 6  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)

- structure Rule22ReconventionJudgmentDiscretion (L7508)
- def Rule22PostponementApplies (L7517)
- def Rule22NonExtinguishedJudgmentPermitted (L7521)
- def Rule22NonExtinguishedJudgmentNormativeForce (L7526)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L7528)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L7534)

**Rule 23 — no pleading over after exception or strike-out. Declarations:** 3  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)

- structure Rule23PleadingOverEffect (L7537)
- def Rule23NoPleadingOverRequired (L7544)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L7549)

**Rule 24 — additional title for joined persons. Declarations:** 3  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)

- structure Rule24AdditionalTitle (L7556)
- def Rule24AdditionalTitleCompliant (L7562)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L7568)

**Rule 25 — joinder of issue as denial. Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)

- structure Rule25JoinderOfIssueEffect (L7576)
- def Rule25JoinderOfIssueCompliant (L7582)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L7587)

**Proof boundary:** supplements the existing Rule 20–25 models with the receipt condition that starts the Rule 20 declaration period; mandatory post-trial disallowance of unnecessary further-particulars costs and the separate discretion to award wasted costs; Rule 22 postponement and discretionary judgment on any non-extinguished portion where no other defence is raised; Rule 23's no-pleading-over consequence; Rule 24's continuing additional title after leave to join other persons; and Rule 25's effect of a general joinder of issue as a denial of material allegations not specifically addressed. These models remain partial pending exhaustive exceptions, integration and adversarial tests.


### lean/RuleSpecificModels.lean — Rules 26–30 — supplementary consequences

**Rule 26 — seasonal pleading-time exclusion. Declarations:** 4  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)

- structure Rule26PleadingRecessClock (L7819)
- def Rule26PleadingClockCompliant (L7824)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L7828)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L7834)

**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 6  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)

- def Rule27ExtensionNormativeForce (L7841)
- def Rule27CondonationNormativeForce (L7842)
- def Rule27RuleNisiRevivalNormativeForce (L7843)
- theorem rule27_extension_power_is_discretionary (L7845)
- theorem rule27_condonation_power_is_discretionary (L7848)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L7851)

**Rule 28 — amendment costs and leave discretion. Declarations:** 5  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- structure Rule28AmendmentCostConsequence (L7854)
- def Rule28AmendmentCostsCompliant (L7860)
- def Rule28CourtLeaveNormativeForce (L7864)
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L7866)
- theorem rule28_court_leave_to_amend_is_discretionary (L7875)

**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 2  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- def Rule30CourtRemedyNormativeForce (L7878)
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L7880)

**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.
