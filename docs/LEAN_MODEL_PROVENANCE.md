# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 2506 declarations across 194 module/section groups; 161 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 251 |
| lean/RuleSpecificModels.lean | 1449 |
| lean/CivilActionSequenceModels.lean | 48 |
| lean/TrialAndRemedialModels.lean | 270 |
| lean/CriminalAndTariffModels.lean | 194 |
| lean/ScheduleFormCatalogue.lean | 188 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **2506** |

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
- def Rule1CourtDayRequirement (L381)
- theorem court_day_deadline_excludes_weekends_by_definition (L384)

### lean/ProceduralFramework.lean — Gregorian calendar arithmetic

**Declarations:** 17  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure GregorianDate (L397)
- def gregorianLeapYear (L403)
- def gregorianDaysInMonth (L406)
- def validGregorianDate (L413)
- inductive MonthEndPolicy (L417)
- def addGregorianMonths (L424)
- def addGregorianYears (L440)
- def gregorianDaysBeforeYear (L444)
- def gregorianDaysBeforeMonth (L449)
- def gregorianOrdinal (L466)
- def elapsedGregorianDays (L474)
- theorem gregorian_year_1900_is_not_leap (L480)
- theorem gregorian_year_2000_is_leap (L483)
- theorem january_2025_plus_one_month_clamps_to_february_end (L486)
- theorem january_2025_plus_one_month_rejects_missing_day_when_strict (L491)
- theorem leap_day_plus_one_year_clamps_to_february_end (L495)
- theorem leap_year_february_day_difference (L500)

### lean/ProceduralFramework.lean — South African statutory public-holiday calendar

**Declarations:** 74  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def nextGregorianDate (L517)
- def addGregorianDays (L526)
- def previousGregorianDate (L533)
- def subtractGregorianDays (L544)
- structure GregorianDateTime (L553)
- def validGregorianDateTime (L559)
- def addGregorianMinutes (L562)
- def addGregorianHours (L572)
- def resolveSouthAfricanDateTimeDeadline (L577)
- def resolveSouthAfricanCalendarPeriod (L586)
- def gregorianEasterSunday (L596)
- def weekdayFromGregorianOrdinal (L618)
- def weekdayOfGregorianDate (L628)
- def southAfricanStatutoryPublicHolidays (L633)
- structure SouthAfricanPublicHolidayDeclaration (L661)
- def southAfricanPublicHolidayDeclarations1999To2026 (L668)
- def observedMondayAfterPublicHolidays (L739)
- def southAfricanDeclaredPublicHolidays (L746)
- theorem south_african_public_holiday_declaration_catalogue_has_seventeen_dates (L752)
- theorem public_holiday_catalogue_contains_2026_local_government_election_day (L755)
- theorem public_holiday_catalogue_contains_1999_election_day (L760)
- theorem public_holiday_catalogue_contains_2004_election_day (L764)
- theorem public_holiday_catalogue_contains_2006_election_day (L768)
- theorem public_holiday_catalogue_contains_2008_additional_day (L772)
- theorem public_holiday_catalogue_contains_2009_election_day (L776)
- theorem public_holiday_catalogue_contains_2011_election_day (L780)
- theorem public_holiday_catalogue_contains_2011_year_end_day (L784)
- def isSouthAfricanPublicHoliday (L790)
- def southAfricanCalendarDay (L798)
- theorem subtract_one_day_crosses_back_into_leap_february (L806)
- theorem subtracting_before_gregorian_epoch_returns_none (L810)
- theorem subtracting_zero_days_rejects_invalid_date (L813)
- theorem weekday_of_2026_new_years_day_is_thursday (L816)
- theorem add_90_minutes_crosses_year_boundary (L820)
- theorem add_minutes_crosses_into_gregorian_leap_day (L826)
- theorem invalid_hour_is_rejected (L832)
- theorem add_month_clamps_january_31_to_february_end (L837)
- theorem add_month_can_reject_shorter_target_month (L841)
- theorem add_month_respects_leap_february (L845)
- theorem add_year_clamps_leap_day (L849)
- theorem exact_two_hour_deadline_crosses_midnight (L853)
- theorem calendar_month_deadline_uses_explicit_clamp_policy (L860)
- theorem gregorian_easter_sunday_2026_is_5_april (L867)
- theorem south_african_good_friday_2026_is_public_holiday (L871)
- theorem south_african_family_day_2026_is_public_holiday (L875)
- theorem south_african_womens_day_2026_observed_on_monday (L879)
- theorem boxing_day_2026_saturday_has_no_automatic_monday_observance (L884)
- theorem south_african_election_day_2026_is_public_holiday (L888)
- theorem south_african_calendar_marks_2026_election_day_as_holiday (L892)
- theorem south_african_election_day_2024_is_public_holiday (L897)
- theorem south_african_extra_holiday_2023_is_public_holiday (L901)
- theorem south_african_extra_holiday_2022_is_public_holiday (L905)
- theorem south_african_1999_new_years_eve_is_public_holiday (L909)
- theorem south_african_2000_january_2_is_public_holiday (L912)
- theorem south_african_2000_january_3_observed_holiday_is_public_holiday (L915)
- theorem south_african_election_day_2014_is_public_holiday (L918)
- theorem south_african_election_day_2016_is_public_holiday (L921)
- theorem south_african_election_day_2019_is_public_holiday (L924)
- theorem south_african_election_day_2021_is_public_holiday (L927)
- theorem caller_supplied_sunday_proclamation_observes_monday (L931)
- theorem additional_proclaimed_holiday_is_respected (L935)
- structure DatedCourtCalendarDay (L946)
- structure CourtTermWindow (L961)
- inductive CourtTermStatus (L970)
- def courtDateBetweenInclusive (L977)
- def highCourtTermWindows2021To2027 (L982)
- def validCourtTermWindow (L1011)
- theorem high_court_term_windows_2021_to_2027_has_28_entries (L1019)
- theorem high_court_term_windows_2021_to_2027_dates_are_valid (L1022)
- structure CourtEasterRecess (L1025)
- def highCourtEasterRecesses2021To2027 (L1031)
- def validCourtEasterRecess (L1040)
- theorem high_court_easter_recess_catalogue_has_seven_entries (L1045)
- theorem high_court_easter_recess_dates_are_valid (L1048)

### lean/ProceduralFramework.lean — Chief Justice Directive 1/2025 — 2028 to 2036

**Declarations:** 79  
**Rule/source references:** [Chief Justice Directive 1/2025 calendar record](PUBLIC_HOLIDAY_CALENDAR.md)

- def highCourtTermWindows2028To2036 (L1057)
- theorem high_court_term_windows_2028_to_2036_has_36_entries (L1095)
- theorem high_court_term_windows_2028_to_2036_dates_are_valid (L1098)
- def highCourtEasterRecesses2028To2036 (L1101)
- theorem high_court_easter_recess_catalogue_2028_to_2036_has_nine_entries (L1112)
- theorem high_court_easter_recess_dates_2028_to_2036_are_valid (L1115)
- def highCourtTermWindows2021To2036 (L1118)
- def highCourtEasterRecesses2021To2036 (L1121)
- theorem high_court_term_windows_2021_to_2036_has_64_entries (L1124)
- theorem high_court_easter_recess_catalogue_2021_to_2036_has_sixteen_entries (L1127)
- def highCourtTermStatus2021To2036 (L1130)
- theorem high_court_2028_january_17_starts_first_term (L1149)
- theorem high_court_2029_april_1_is_easter_recess (L1153)
- theorem high_court_2036_april_11_is_easter_recess (L1157)
- theorem high_court_2036_december_7_ends_fourth_term (L1161)
- def highCourtTermStatus2021To2027 (L1165)
- theorem high_court_2022_april_15_is_easter_recess (L1184)
- theorem high_court_2023_april_10_is_easter_recess (L1189)
- theorem high_court_2025_april_20_is_easter_recess (L1194)
- theorem high_court_2024_january_22_flags_published_term_recess_overlap (L1199)
- theorem high_court_2021_january_18_starts_first_term (L1204)
- theorem high_court_2023_december_4_starts_fourth_recess (L1209)
- theorem high_court_2024_april_1_is_easter_recess (L1214)
- theorem high_court_2025_december_10_is_fourth_recess (L1219)
- theorem high_court_2026_april_5_is_easter_recess (L1224)
- theorem high_court_2026_april_13_starts_second_term (L1229)
- theorem high_court_2027_march_29_is_easter_recess (L1234)
- theorem high_court_2027_april_12_starts_second_term (L1239)
- theorem high_court_2028_january_18_is_outside_published_window (L1244)
- theorem gregorian_easter_sunday_2027_is_28_march (L1248)
- theorem south_african_good_friday_2027_is_public_holiday (L1252)
- theorem south_african_family_day_2027_is_public_holiday (L1255)
- theorem south_african_goodwill_day_2027_observed_on_monday (L1258)
- theorem south_african_human_rights_day_2027_observed_on_monday (L1262)
- def southAfricanDatedCalendar (L1269)
- def southAfricanDeadlineCalendar (L1284)
- def countSouthAfricanDeadlineDays (L1294)
- def countSouthAfricanDeadlineDaysBackward (L1318)
- def resolveSouthAfricanDeadlineStart (L1340)
- inductive DeadlineExpiryAdjustment (L1357)
- def directCalendarDeadlineExpiry (L1365)
- def isSouthAfricanCourtDayDate (L1378)
- theorem local_government_election_day_2026_is_not_a_court_day (L1385)
- def adjustSouthAfricanDeadlineExpiry (L1389)
- def resolveSouthAfricanDeadlineExpiry (L1404)
- def southAfricanDeadlineSatisfiedBetween (L1436)
- theorem rule19_two_court_days_after_easter_trigger_are_counted (L1443)
- theorem rule19_easter_period_satisfies_two_court_day_requirement (L1448)
- theorem calendar_day_period_counts_weekend_and_holiday_dates (L1453)
- def exampleChristmasCalendarDayDeadline (L1461)
- theorem rule1_adjusts_saturday_expiry_to_next_court_day (L1466)
- theorem rule1_adjusts_sunday_expiry_past_observed_public_holiday (L1471)
- theorem deadline_without_rule1_adjustment_retains_calendar_expiry (L1476)
- theorem court_day_deadline_resolves_to_actual_date (L1481)
- theorem non_day_deadline_units_are_not_approximated_as_days (L1486)
- def exampleClearCalendarDeadline (L1497)
- def exampleClearCourtDeadline (L1504)
- theorem clear_calendar_days_exclude_both_interval_boundaries (L1511)
- theorem clear_calendar_days_include_weekends_unless_rule_excludes_them (L1516)
- theorem clear_court_days_exclude_weekends_and_public_holidays (L1521)
- theorem explicitly_excluded_weekday_is_not_counted (L1526)
- theorem declared_one_off_holiday_is_excluded_from_court_day_count (L1535)
- theorem invalid_trigger_date_has_no_deadline_expiry (L1541)
- theorem bounded_search_returns_none_when_period_cannot_fit (L1545)
- theorem bounded_rule1_adjustment_returns_none_when_no_court_day_found (L1549)
- theorem starts_after_trigger_flag_excludes_trigger_even_without_legacy_boundary_flag (L1553)
- theorem starts_after_trigger_flag_drives_calendar_expiry (L1562)
- theorem caller_excluded_date_disables_calendar_day_fast_path (L1571)
- theorem invalid_gregorian_month_is_rejected (L1580)
- theorem february_29_is_valid_only_in_leap_year (L1583)
- def exampleSouthAfricanEasterCalendar2026 (L1587)
- def termBoundaryCourtDate (L1593)
- theorem south_african_calendar_moves_good_friday_term_commencement_to_tuesday (L1611)
- theorem south_african_calendar_counts_good_friday_and_family_day_as_holidays (L1618)
- def exampleRule2CommencementCalendar (L1631)
- theorem rule2_commencement_moves_to_next_succeeding_court_day (L1642)
- theorem rule2_conclusion_moves_to_preceding_court_day (L1649)
- def exampleRule2PublicHolidayCalendar (L1656)
- theorem rule2_commencement_skips_public_holiday (L1669)

### lean/ProceduralFramework.lean — Express repeal provenance

**Declarations:** 11  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure RepealProvenance (L1683)
- def expressRepealProvenance (L1691)
- structure ReinstatementProvenance (L1711)
- def expressReinstatementProvenance (L1718)
- theorem express_reinstatement_provenance_has_one_entry (L1721)
- structure OmissionProvenance (L1724)
- def expressOmissionProvenance (L1732)
- theorem express_omission_provenance_has_two_entries (L1738)
- theorem express_repeal_provenance_has_four_entries (L1741)
- theorem rule57_repealed_subrules_are_12_and_16 (L1744)
- theorem rule7_repealed_provision_is_5b (L1749)

### lean/ProceduralFramework.lean — Version and amendment provenance

**Declarations:** 3  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure SourceVersion (L1755)
- def suppliedConsolidation (L1762)
- structure AmendmentRecord (L1768)

### lean/ProceduralFramework.lean — Dated amendment provenance — 2025 to 2026

**Declarations:** 2  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- def recentAmendments2025To2026 (L1781)
- theorem recent_amendment_provenance_has_twenty_three_entries (L1807)

### lean/ProceduralFramework.lean — Schedule identity and provenance

**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- inductive ScheduleId (L1813)
- structure ScheduleFormId (L1818)
- def firstScheduleForms (L1823)
- def secondScheduleForms (L1830)
- theorem first_schedule_forms_are_schedule_qualified (L1834)
- theorem second_schedule_forms_are_schedule_qualified (L1840)

### lean/ProceduralFramework.lean — Current First Schedule overlay effective 3 July 2026

**Declarations:** 2  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- def firstScheduleFormsEffective2026 (L1849)
- theorem first_schedule_effective_2026_has_thirty_six_forms (L1854)

### lean/ProceduralFramework.lean — Instrument-level amendment chronology

**Declarations:** 6  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure HistoricalAmendmentInstrument (L1868)
- def amendmentInstrumentChronology1965To2026 (L1876)
- def validHistoricalAmendmentInstrument (L2001)
- theorem amendment_instrument_chronology_has_123_records (L2007)
- theorem amendment_instrument_chronology_dates_are_valid (L2011)
- theorem amendment_instrument_chronology_includes_july_2026_rule54 (L2015)

### lean/RuleSpecificModels.lean — Rule 53 — 2026 decision-maker and record access

**Declarations:** 3  
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- inductive Rule53ReviewDecisionMaker2026 (L4422)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4486)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4497)

### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L4771)
- structure Rule53ReviewProcedure2026 (L4816)
- def ValidRule53ReviewProcedure2026 (L4844)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L4870)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L4877)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L4886)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L4896)
- def rule53ApplicantAmendmentDeadlineSpecification (L4910)
- def rule53OppositionNoticeDeadlineSpecification (L4914)
- def rule53OppositionAffidavitDeadlineSpecification (L4918)
- def rule53ReplyAffidavitDeadlineSpecification (L4922)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L4926)
- def rule53OppositionNoticeExpiry (L4930)
- def rule53OppositionAffidavitExpiry (L4934)
- def rule53ReplyAffidavitExpiry (L4939)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L4991)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L4995)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L4999)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5003)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L4734)
- def ValidRule53ReviewNoticeScope2026 (L4744)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L4753)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L4779)
- structure Rule6SetDownProcedure2026 (L4786)
- def ValidRule6SetDownProcedure2026 (L4795)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L4903)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L4944)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L4951)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L4956)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L4961)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L4966)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L4971)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L4976)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L4981)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L4986)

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

**Declarations:** 3  
**Rule/source references:** [Rule 10, source line 1135](../Uniform-Rules-of-Court.md#L1135); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 3  
**Rule/source references:** [Rule 15, source line 1406](../Uniform-Rules-of-Court.md#L1406); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive PartyStatusEvent (L150)
- def StatusEventAloneTerminates (L157)
- theorem rule15_status_event_alone_does_not_terminate (L159)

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

**Declarations:** 20  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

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

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 13  
**Rule/source references:** [Rule 37, source line 2907](../Uniform-Rules-of-Court.md#L2907)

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

**Declarations:** 16  
**Rule/source references:** [Rule 8, source line 1061](../Uniform-Rules-of-Court.md#L1061)

- structure ProvisionalSentenceSummons (L1247)
- def ValidProvisionalSentenceSummons (L1256)
- structure ProvisionalSentenceDefence (L1265)
- def ValidProvisionalSentenceDefence (L1271)
- structure PrincipalCaseEntry (L1278)
- def MayEnterPrincipalCase (L1288)
- def ValidPrincipalCaseEntry (L1293)
- structure ProvisionalSentenceAdmission (L1304)
- def ValidProvisionalSentenceAdmission (L1310)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1316)
- structure ProvisionalSentenceSignatureEvidence (L1320)
- def ValidProvisionalSentenceSignatureEvidence (L1325)
- structure ProvisionalSentenceRefusal (L1331)
- def ValidProvisionalSentenceRefusal (L1339)
- structure ProvisionalSentenceRestitutionSecurity (L1346)
- def ValidProvisionalSentenceRestitutionSecurity (L1352)

### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions

**Declarations:** 2  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ActionConsolidation (L1360)
- def MayConsolidateActions (L1366)

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 2  
**Rule/source references:** [Rule 12, source line 1225](../Uniform-Rules-of-Court.md#L1225); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure InterventionApplication (L1372)
- def MayApplyToIntervene (L1377)

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 2  
**Rule/source references:** [Rule 13, source line 1233](../Uniform-Rules-of-Court.md#L1233); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ThirdPartyNotice (L1383)
- def ValidThirdPartyNotice (L1394)

### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations

**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive LitigantEntity (L1403)
- structure EntityProceeding (L1409)
- def ValidEntityProceeding (L1413)
- structure PartnerParticularsRequest (L1416)
- def ValidPartnerParticularsResponse (L1421)

### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney

**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure AttorneyRepresentationNotice (L1427)
- def ValidAttorneyRepresentationNotice (L1432)
- structure AttorneyWithdrawal (L1437)
- def ValidAttorneyWithdrawal (L1444)

### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae

**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ConstitutionalIssueNotice (L1451)
- def ValidConstitutionalIssueNotice (L1458)
- structure AmicusConsentAdmission (L1465)
- def ValidAmicusConsentAdmission (L1472)
- structure AmicusApplicationWithoutConsent (L1477)
- def ValidAmicusApplicationWithoutConsent (L1484)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences

**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ApplicationNotice (L1498)
- def ValidRule30ApplicationNotice (L1502)
- structure Rule30HearingOutcome (L1505)
- def ValidRule30HearingOutcome (L1511)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1516)
- structure Rule30OrderCompliance (L1522)
- def ValidRule30OrderCompliance (L1528)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1532)
- structure Rule30ADefaultNotice (L1540)
- def ValidRule30ADefaultNotice (L1546)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1552)
- inductive Rule30ARelief (L1557)
- structure Rule30AApplicationOutcome (L1563)
- def ValidRule30AApplicationOutcome (L1570)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1575)

### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B

**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)

- inductive CourtFilingChannel (L1586)
- inductive EJusticeActivity (L1592)
- def eJusticeActivities (L1601)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1610)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1613)
- structure EJusticeCourtContext (L1616)
- def EJusticeAppliesByDefault (L1622)
- def ValidChannelForExistingCase (L1625)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1635)
- theorem ejustice_legacy_case_may_remain_conventional (L1645)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1655)
- structure EJusticeLegacyCaseTransition2026 (L1669)
- def ValidEJusticeLegacyCaseTransition2026 (L1674)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1682)
- structure EJusticeServiceContext (L1693)
- def ValidEJusticeService (L1706)
- theorem registered_user_service_uses_ejustice_unless_exception (L1715)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L1723)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L1734)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L1745)
- structure Rule49LeaveApplication2026 (L1755)
- def ValidRule49LeaveApplication2026 (L1764)
- theorem rule49_leave_application_has_at_judgment_or_fifteen_day_route (L1773)
- structure Rule49ReasonsRequest2026 (L1785)
- def ValidRule49ReasonsRequest2026 (L1790)
- theorem rule49_reasons_request_due_within_ten_days (L1796)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L1812)
- def ValidRule30ChallengeTimeline (L1820)
- theorem rule30_challenge_requires_three_numeric_time_limits (L1829)
- def rule30CourtDayDeadlineSpecification (L1844)
- def rule30NoticeDeadlineSpecification (L1855)
- def rule30CurePeriodSpecification (L1859)
- def rule30ApplicationWindowSpecification (L1863)
- def rule30NoticeExpiry (L1867)
- def rule30CureExpiry (L1871)
- def rule30ApplicationExpiry (L1875)
- def gregorianDateOnOrBefore (L1880)
- def gregorianDateStrictlyAfter (L1885)
- structure Rule30ChallengeDates (L1890)
- def ValidRule30ChallengeDates (L1899)
- theorem rule30_notice_expiry_uses_ten_court_days (L1917)
- theorem rule30_cure_expiry_counts_ten_court_days (L1921)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L1925)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L1929)
- theorem rule30_date_timeline_rejects_late_notice (L1938)
- theorem rule30_date_timeline_rejects_application_after_window (L1947)
- theorem rule30_christmas_trigger_counts_ten_court_days (L1956)
- def ruleCourtDayDeadlineSpecification (L1964)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L1981)
- def eJusticeRejectionNoticeDeadlineSpecification (L1991)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2001)
- def eJusticeContactUpdateExpiry (L2011)
- def eJusticeRejectionNoticeExpiry (L2015)
- def eJusticeCorrectedResubmissionExpiry (L2019)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2024)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2029)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2034)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2044)
- def rule6SeasonalExclusionDatesBetween (L2048)
- def rule6SeasonalExclusionDatesForSearch (L2056)
- def rule6CourtDayDeadlineSpecification (L2063)
- def rule6NoticeToOpposeDeadlineSpecification (L2074)
- def rule6MinimumHearingNoticeSpecification (L2078)
- def rule6AnsweringAffidavitDeadlineSpecification (L2082)
- def rule6SetDownApplicationDeadlineSpecification (L2086)
- def rule6SetDownApplicationExpiry (L2090)
- def rule6ReplyingAffidavitDeadlineSpecification (L2095)
- def rule6SeasonalDeadlineExpiry (L2099)
- def rule6MinimumHearingDate (L2107)
- def rule6NoticeToOpposeExpiry (L2111)
- def rule6AnsweringAffidavitExpiry (L2114)
- def rule6ReplyingAffidavitExpiry (L2119)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2124)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2129)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2133)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2137)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2141)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2145)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2159)
- def rule17CombinedSummonsPleadingExpiry (L2163)
- def isRule26SeasonalExclusionDate (L2168)
- def rule26SeasonalExclusionDatesBetween (L2172)
- def rule26SeasonalExclusionDatesForSearch (L2180)
- def rule26BarNoticeDeadlineSpecification (L2187)
- def rule26BarNoticeExpiry (L2197)
- def rule35DiscoveryDeadlineSpecification (L2204)
- def rule35DiscoveryExpiry (L2208)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2212)
- def rule35AdditionalDocumentResponseExpiry (L2216)
- def rule43RespondentReplyDeadlineSpecification (L2221)
- def rule43RespondentReplyExpiry (L2225)
- def rule43HearingNoticeLeadTimeSpecification (L2230)
- def rule43HearingNoticeLatestDate (L2234)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2239)
- def rule58ClaimParticularsEarliestDate (L2243)
- def rule58CourtApplicationMinimumPeriodSpecification (L2248)
- def rule58CourtApplicationEarliestDate (L2252)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2257)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2261)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2266)
- theorem rule35_discovery_period_is_20_court_days (L2270)
- theorem rule35_additional_document_response_is_10_court_days (L2274)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2278)
- theorem rule43_hearing_requires_10_court_days_notice (L2282)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2286)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2290)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2299)
- def rule28ObjectionExpiry (L2303)
- def rule28LeaveApplicationDeadlineSpecification (L2307)
- def rule28LeaveApplicationExpiry (L2311)
- def rule28UnopposedAmendmentDeadlineSpecification (L2316)
- def rule28UnopposedAmendmentExpiry (L2320)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2325)
- def rule28CourtAuthorisedAmendmentExpiry (L2329)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2334)
- def rule28ConsequentialAdjustmentExpiry (L2338)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2343)
- def rule29TrialSetDownNoticeExpiry (L2347)
- def rule34OfferAcceptanceDeadlineSpecification (L2352)
- def rule34OfferAcceptanceExpiry (L2356)
- def rule34PerformanceDeadlineSpecification (L2361)
- def rule34PerformanceExpiry (L2365)
- def rule34JudgmentApplicationNoticeSpecification (L2370)
- def rule34JudgmentApplicationEarliestDate (L2374)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2379)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2383)
- def rule37PlaintiffPretrialNoticeSpecification (L2388)
- def rule37PlaintiffPretrialNoticeExpiry (L2392)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2397)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2401)
- def rule37ConferenceLatestDateSpecification (L2406)
- def rule37ConferenceLatestDate (L2410)
- def rule37PretrialDocumentsLatestDateSpecification (L2415)
- def rule37PretrialDocumentsLatestDate (L2419)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2424)
- def rule38WitnessDocumentLodgementExpiry (L2428)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2433)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2437)
- def rule38ThingLocationResponseDeadlineSpecification (L2442)
- def rule38ThingLocationResponseExpiry (L2446)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2451)
- def rule38ThingInspectionNoticeExpiry (L2455)
- theorem rule28_objection_period_is_10_court_days (L2460)
- theorem rule28_leave_application_period_is_10_court_days (L2464)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2468)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2472)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2476)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2480)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2484)
- theorem rule34_performance_period_is_10_court_days (L2488)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2492)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2496)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2500)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2504)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2508)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2512)
- theorem rule38_document_lodgement_period_is_10_court_days (L2516)
- theorem rule38_document_availability_notice_is_5_court_days (L2520)
- theorem rule38_thing_location_response_is_10_court_days (L2524)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2528)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2534)
- def rule47SecurityFurnishingExpiry (L2538)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2543)
- def rule48TaxationReviewNoticeExpiry (L2547)
- def rule48StatedCaseSupplyDeadlineSpecification (L2552)
- def rule48StatedCaseSupplyExpiry (L2556)
- def rule48PartySubmissionsDeadlineSpecification (L2561)
- def rule48PartySubmissionsExpiry (L2565)
- def rule48TaxingMasterReportDeadlineSpecification (L2570)
- def rule48TaxingMasterReportExpiry (L2574)
- def rule48FurtherSubmissionsDeadlineSpecification (L2579)
- def rule48FurtherSubmissionsExpiry (L2583)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2588)
- def rule49ACriminalAppealNoticeExpiry (L2592)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2597)
- def rule51CriminalAppealHearingNoticeLatestDate (L2601)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2606)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2610)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2614)
- theorem rule48_party_submissions_period_is_15_court_days (L2618)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2622)
- theorem rule48_further_submissions_period_is_10_court_days (L2626)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2630)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2634)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2644)
- def rule46ReservePriceStipulationExpiry (L2648)
- def rule46SaleAfterAttachmentMinimumSpecification (L2653)
- def rule46SaleEarliestDate (L2657)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2662)
- def rule46SalePublicationLatestLeadTimeSpecification (L2666)
- def rule46SalePublicationEarliestDate (L2670)
- def rule46SalePublicationLatestDate (L2675)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2680)
- def rule46SheriffNoticeToCreditorsLatestDate (L2684)
- def rule46ConditionsPreparationLeadTimeSpecification (L2689)
- def rule46ConditionsPreparationLatestDate (L2693)
- def rule46FurtherConditionsLeadTimeSpecification (L2698)
- def rule46FurtherConditionsLatestDate (L2702)
- def rule46ConditionsSettlementLeadTimeSpecification (L2707)
- def rule46ConditionsSettlementLatestDate (L2711)
- def rule46ConditionsInspectionLeadTimeSpecification (L2716)
- def rule46ConditionsInspectionStartDate (L2720)
- def rule46ConditionsServiceLeadTimeSpecification (L2725)
- def rule46ConditionsServiceLatestDate (L2729)
- def rule46ConditionsModificationLeadTimeSpecification (L2734)
- def rule46ConditionsModificationLatestDate (L2738)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L2743)
- def rule46ModificationApplicationNoticeExpiry (L2753)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L2758)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L2762)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L2766)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L2770)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L2774)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L2778)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L2782)
- theorem rule46_conditions_settled_20_court_days_before_sale (L2786)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L2790)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L2794)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L2798)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L2802)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L2809)
- def rule36MedicalExaminationEarliestDate (L2813)
- def rule36ExaminationObjectionDeadlineSpecification (L2818)
- def rule36ExaminationObjectionExpiry (L2822)
- def rule36MedicalRecordsDeadlineSpecification (L2827)
- def rule36MedicalRecordsExpiry (L2831)
- def rule36ReportExistenceNoticeDeadlineSpecification (L2836)
- def rule36ReportExistenceNoticeExpiry (L2840)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L2845)
- def rule36PlaintiffExpertNoticeExpiry (L2849)
- def rule36DefendantExpertNoticeDeadlineSpecification (L2854)
- def rule36DefendantExpertNoticeExpiry (L2858)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L2863)
- def rule36PlaintiffExpertSummaryExpiry (L2867)
- def rule36DefendantExpertSummaryDeadlineSpecification (L2872)
- def rule36DefendantExpertSummaryExpiry (L2876)
- def rule36JointExpertMinuteDeadlineSpecification (L2881)
- def rule36JointExpertMinuteExpiry (L2885)
- def rule36PlanNoticeDeadlineSpecification (L2890)
- def rule36PlanNoticeExpiry (L2894)
- def rule36PlanAdmissionDeadlineSpecification (L2899)
- def rule36PlanAdmissionExpiry (L2903)
- def rule41AMediationCompletionDeadlineSpecification (L2908)
- def rule41AMediationCompletionExpiry (L2912)
- def rule41AMediationJointMinuteDeadlineSpecification (L2917)
- def rule41AMediationJointMinuteExpiry (L2921)
- def rule41AExtensionNoticeDeadlineSpecification (L2926)
- def rule41AExtensionNoticeExpiry (L2930)
- def rule45MovableSaleMinimumPeriodSpecification (L2935)
- def rule45MovableSaleEarliestDate (L2939)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L2944)
- def rule45SheriffSaleNoticeLatestDate (L2948)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L2953)
- def rule45SheriffSecondSaleNoticeLatestDate (L2957)
- def rule46ARespondentOppositionDeadlineSpecification (L2962)
- def rule46ARespondentOppositionExpiry (L2966)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L2971)
- def rule46AEarliestHearingDate (L2975)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L2981)
- def rule57CuratorAndMasterNoticeLatestDate (L2985)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L2990)
- def rule68SheriffAccountTaxationRequestExpiry (L2994)
- def rule70TaxationInspectionPeriodSpecification (L2999)
- def rule70TaxationInspectionPeriodExpiry (L3003)
- def rule70TaxationObjectionDeadlineSpecification (L3011)
- def rule70TaxationObjectionExpiry (L3015)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3023)
- def rule70TaxationHearingNoticeLatestDate (L3027)
- structure Rule70TaxationDateContext (L3032)
- def rule70TaxationDatePermitted (L3040)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3046)
- theorem rule36_exam_objection_period_is_5_court_days (L3050)
- theorem rule36_medical_records_period_is_10_court_days (L3054)
- theorem rule36_report_notice_period_is_5_court_days (L3058)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3062)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3066)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3070)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3074)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3078)
- theorem rule36_plan_notice_period_is_60_court_days (L3082)
- theorem rule36_plan_admission_period_is_10_court_days (L3086)
- theorem rule41a_mediation_period_is_30_court_days (L3090)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3094)
- theorem rule41a_extension_notice_period_is_5_court_days (L3098)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3102)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3106)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3110)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3114)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3118)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3122)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3126)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3130)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3134)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3138)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3142)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3150)
- def rule36ExaminationReportDeadlineSpecification (L3162)
- def rule36ExaminationReportExpiry (L3172)
- def rule37BSetDownDeadlineSpecification (L3177)
- def rule37BSetDownExpiry (L3187)
- def rule37BRegistrarNoticeDeadlineSpecification (L3192)
- def rule37BRegistrarNoticeExpiry (L3202)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3207)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3211)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3215)
- theorem rule36_examination_report_period_is_two_calendar_months (L3219)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3223)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3227)
- def rule49AppellantSetDownDeadlineSpecification (L3231)
- def rule49RespondentSetDownDeadlineSpecification (L3235)
- def rule49AppellantSetDownExpiry (L3239)
- def rule49RespondentSetDownExpiry (L3244)
- structure Rule49SetDownDateTimeline (L3250)
- def ValidRule49SetDownDateTimeline (L3257)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3273)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3277)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3281)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3288)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3295)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3302)
- def rule49HearingNoticeLeadTimeSpecification (L3313)
- def rule49AppellantHeadsLeadTimeSpecification (L3317)
- def rule49RespondentHeadsLeadTimeSpecification (L3321)
- def rule49HearingNoticeLatestDate (L3325)
- def rule49AppellantHeadsLatestDate (L3330)
- def rule49RespondentHeadsLatestDate (L3335)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3340)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3344)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3348)
- def rule49LeaveApplicationDeadlineSpecification (L3352)
- def rule49LeaveExpiryFromOrder (L3356)
- def rule49LeaveExpiryFromReasons (L3360)
- structure Rule49LeaveApplicationDates (L3364)
- def ValidRule49LeaveApplicationDates (L3372)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3394)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3398)
- theorem rule49_leave_application_valid_on_order_deadline (L3402)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3410)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3418)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3426)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3441)
- def ValidEJusticeDocumentUpload2026 (L3461)
- structure EJusticeHyperlinkUse (L3481)
- def ValidEJusticeHyperlinkUse (L3488)
- structure EJusticeTechnicalFailure (L3494)
- def ValidEJusticeTechnicalFailure (L3501)
- structure EJusticeFilingReceipt (L3506)
- def ValidEJusticeFilingReceipt (L3513)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3519)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3526)
- structure EJusticeRejectedDocument (L3533)
- def ValidEJusticeRejectedDocument (L3540)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3546)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 44  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3560)
- def ValidRule49SetDown2026 (L3568)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3579)
- theorem rule49_appellant_setdown_application_within_60_days (L3585)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3591)
- structure Rule49AppealRecord2026 (L3599)
- def ValidRule49AppealRecord2026 (L3614)
- structure Rule49AppealHeads2026 (L3626)
- def ValidRule49AppealHeads2026 (L3638)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3647)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3654)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3666)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3680)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3698)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3707)
- structure Rule49RegistrarSetDown2026 (L3719)
- def ValidRule49RegistrarSetDown2026 (L3725)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L3731)
- structure Rule49LapseConfirmation2026 (L3740)
- def ValidRule49LapseConfirmation2026 (L3745)
- theorem rule49_confirmation_application_requires_lapse (L3753)
- structure Rule49Reinstatement2026 (L3759)
- def ValidRule49Reinstatement2026 (L3765)
- theorem rule49_reinstatement_requires_application_and_good_cause (L3772)
- inductive Rule49IntellectualPropertyAppealAct (L3784)
- inductive Rule49IntellectualPropertyAgentType (L3789)
- structure Rule49IntellectualPropertyAgentService (L3794)
- def ValidRule49IntellectualPropertyAgentService (L3800)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L3810)
- structure Rule49StatutoryAppealScope2026 (L3821)
- def ValidRule49StatutoryAppealScope2026 (L3828)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L3837)
- structure Rule49UrgentAppealDirection2026 (L3845)
- def ValidRule49UrgentAppealDirection2026 (L3851)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L3858)
- structure Rule49SpecialCaseAppeal2026 (L3872)
- def ValidRule49SpecialCaseAppeal2026 (L3880)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L3888)
- theorem rule49_court_may_require_whole_record_in_special_case (L3897)
- structure Rule49RecordOmissionAgreement2026 (L3906)
- def ValidRule49RecordOmissionAgreement2026 (L3916)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L3928)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L3938)
- theorem rule49_court_may_require_whole_record_after_omissions (L3945)

### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L3957)
- def ValidEJusticeRegisteredUserDuties (L3964)
- structure EJusticeServiceDeskAssistance (L3971)
- def ValidEJusticeServiceDeskAssistance (L3981)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L3996)
- structure Rule4ASubsequentService2026 (L4003)
- def ValidRule4ASubsequentService2026 (L4014)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4025)
- structure Rule6UrgentOrderReconsideration2026 (L4046)
- def ValidRule6UrgentOrderReconsideration2026 (L4055)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4061)
- structure Rule37DocumentPreparationAllocation2026 (L4070)
- def ValidRule37DocumentPreparationAllocation2026 (L4076)
- inductive Rule37AConferenceMethod2026 (L4083)
- structure Rule37ACaseManagementConference2026 (L4088)
- def ValidRule37ACaseManagementConference2026 (L4099)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4114)
- def ValidRule49ACriminalAppealNotice2026 (L4124)
- structure Rule49ACriminalRecord2026 (L4136)
- def ValidRule49ACriminalRecord2026 (L4150)
- structure Rule50AppealSetDown2026 (L4161)
- def ValidRule50AppealSetDown2026 (L4178)
- theorem rule50_appellant_setdown_application_within_40_days (L4201)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4209)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4219)
- def rule50AppellantSetDownDeadlineSpecification (L4229)
- def rule50RespondentSetDownDeadlineSpecification (L4233)
- def rule50AppellantSetDownExpiry (L4237)
- def rule50RespondentSetDownExpiry (L4241)
- structure Rule50SetDownDateTimeline (L4245)
- def ValidRule50SetDownDateTimeline (L4255)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4274)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4278)
- theorem rule50_appellant_may_apply_on_day_forty (L4282)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4292)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4302)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4312)
- theorem rule50_respondent_may_apply_on_day_sixty (L4322)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4332)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4342)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4346)
- inductive Rule51ServiceChannel2026 (L4350)
- structure Rule51NoticeService2026 (L4357)
- def ValidRule51NoticeService2026 (L4364)
- structure Rule51IncarceratedAppellantNotice2026 (L4373)
- def ValidRule51IncarceratedAppellantNotice2026 (L4380)
- structure Rule52ReservedQuestionRecord2026 (L4389)
- def ValidRule52ReservedQuestionRecord2026 (L4403)
- structure Rule53ReviewRecordAccess2026 (L4431)
- def ValidRule53ReviewRecordAccess2026 (L4456)
- def rule53RecordDispatchDeadlineSpecification (L4685)
- def rule53RecordDispatchExpiry (L4689)
- structure Rule53RecordDispatchDates (L4693)
- def ValidRule53RecordDispatchDates (L4700)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4708)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L4712)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L4719)
- structure Rule62CourtFileAndBundle2026 (L5007)
- def ValidRule62CourtFileAndBundle2026 (L5028)
- structure EJusticeTrialExhibit2026 (L5052)
- def ValidEJusticeTrialExhibit2026 (L5059)
- structure EJusticeSystemScope2026 (L5067)
- def ValidEJusticeSystemScope2026 (L5076)
- structure EJusticeRegisteredUserReceipt2026 (L5082)
- def ValidEJusticeRegisteredUserReceipt2026 (L5092)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5103)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5110)
- theorem ejustice_registered_email_service_is_deemed_service (L5116)
- structure EJusticeAdjudication2026 (L5124)
- def ValidEJusticeAdjudication2026 (L5129)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 23  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5138)
- def ValidRule49AppealSecurityApplication2026 (L5145)
- theorem rule49_security_requires_good_cause_application (L5155)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5163)
- inductive Rule54IndictmentIssuer2026 (L5172)
- structure Rule54IndictmentProcess2026 (L5178)
- def ValidRule54IndictmentProcess2026 (L5190)
- inductive Rule54SubpoenaIssuer2026 (L5205)
- inductive Rule54SubpoenaServiceMethod2026 (L5211)
- inductive Rule54AgreedCopyTransmission2026 (L5219)
- structure Rule54CriminalSubpoena2026 (L5228)
- def Rule54ServiceMethodConditions2026 (L5260)
- def ValidRule54CriminalSubpoena2026 (L5270)
- theorem rule54_substituted_service_requires_qualified_recipient (L5300)
- theorem rule54_affixing_requires_closed_premises (L5311)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5323)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5334)
- structure Rule54ChangeOfTrialPlace2026 (L5345)
- def ValidRule54ChangeOfTrialPlace2026 (L5351)
- structure Rule54CommittedForSentence2026 (L5359)
- def ValidRule54CommittedForSentence2026 (L5364)
- structure Rule54UnpaidContemptFineWarrant2026 (L5369)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5376)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5389)
- def ValidClassActionDefinition2025 (L5396)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5409)
- def ValidRule41AMediationElectionNotice2025 (L5424)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L11244)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L11254)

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

**Declarations:** 2  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1119)
- def MayApplyForSecurityOrder (L1126)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1227)
- def ValidSwornTranslatorAdmission (L1233)
- structure ForeignLanguageDocument (L1238)
- def ValidForeignDocumentTranslation (L1245)
- structure CourtInterpreter (L1251)
- def ValidCourtInterpretation (L1256)

- structure Rule59TranslatorAdmissionAndRegistration (L1263)
- def Rule59AdmissionAndRegistrationCompliant (L1276)
- structure Rule60CertifiedTranslationEffect (L1289)
- def Rule60CertifiedTranslationEffectCompliant (L1300)
- structure Rule61InterpreterSafeguardsAndCosts (L1309)
- def Rule61InterpreterAndCostsCompliant (L1325)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1342)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1349)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1357)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L1366)
- def ValidHearingBundle (L1374)

- structure Rule62FilingAndInspection (L1442)
- def Rule62FilingAndInspectionCompliant (L1461)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L1521)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L1383)
- def SufficientForeignAuthentication (L1394)

- structure Rule63ForeignDocumentExceptions (L1477)
- def Rule63ForeignDocumentExceptionsCompliant (L1488)
- theorem rule63_no_seal_requires_officer_certificate (L1527)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L1407)
- def RegistrarMayDestroyDocuments (L1413)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L1420)
- def CommissionerEligibleForOtherDivisionEnrolment (L1424)

- structure Rule65CommissionerAppointmentAndNotice (L1500)
- def Rule65CommissionerAppointmentCompliant (L1509)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L1536)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 5  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L1430)
- def WritRemainsExecutable (L1435)

- structure Rule66WritPrescriptionStatus (L1566)
- def Rule66ExecutionWithoutRenewalPermitted (L1571)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L1576)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L1585)
- def ValidCostsAssessment (L1591)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 2  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L1599)
- def ValidIndigentLitigantApplication (L1608)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L1618)
- def ExemptFromOpposingPartySecurity (L1622)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 5  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L1627)
- def RequiredCriminalRecordTransfer (L1632)

- structure Rule64ACriminalArchiveScope (L1546)
- def Rule64ACriminalArchiveTransferCompliant (L1552)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L1558)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L1638)
- def ValidRule71Disposition (L1642)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 8  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257)

- structure TrialSubpoena (L1649)
- def ValidTrialSubpoena (L1654)
- structure DocumentProductionSubpoena (L1658)
- def ValidDocumentProduction (L1670)
- structure AffidavitEvidenceException (L1679)
- def AffidavitEvidencePermitted (L1684)
- structure AudiovisualEvidenceApplication (L1688)
- def ValidAudiovisualEvidenceApplication (L1696)

### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management

**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)

- structure JudicialCaseManagementDesignation (L1706)
- def SubjectToJudicialCaseManagement (L1711)
- structure TrialReadinessCertification (L1717)
- def ValidTrialReadinessCertification (L1725)
- structure CaseManagementConferencePreparation (L1734)
- def ValidCaseManagementConferencePreparation (L1741)
- structure CaseManagementJudicialSeparation (L1749)
- def ValidCaseManagementJudicialSeparation (L1753)
- structure CaseManagementComplianceLetter (L1759)
- def ValidCaseManagementComplianceLetter (L1766)
- def TrialMayProceedInJudiciallyManagedCase (L1774)
- structure CaseManagementDiscoveryDirection (L1778)
- def ValidCaseManagementDiscoveryDirection (L1782)
- structure CaseManagementConferenceNotice (L1787)
- def ValidCaseManagementConferenceNotice (L1794)
- structure CaseManagementConferenceMinute (L1802)
- def ValidCaseManagementConferenceMinute (L1810)
- structure CaseManagementDetailedIssuesStatement (L1819)
- def ValidCaseManagementDetailedIssuesStatement (L1824)
- structure CaseManagementPreTrialMeetingAgenda (L1829)
- def ValidCaseManagementPreTrialMeetingAgenda (L1841)
- structure CaseManagementConferenceJudgeEngagement (L1854)
- def ValidCaseManagementConferenceJudgeEngagement (L1861)
- structure CaseManagementConferenceDecision (L1869)
- def ValidCaseManagementConferenceDecision (L1884)
- structure CaseManagementRecordForTrial (L1894)
- def ValidCaseManagementRecordForTrial (L1902)
- structure CaseManagementFailureCosts (L1910)
- def ValidCaseManagementFailureCosts (L1914)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L1918)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L1924)
- def ValidHighCourtAppealLeave (L1930)
- structure HighCourtAppealNotice (L1935)
- def ValidHighCourtAppealNotice (L1942)
- structure HighCourtAppealSetDown (L1948)
- def ValidHighCourtAppealSetDown (L1957)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L1975)
- structure Rule49AppealSecurity (L1980)
- def ValidRule49AppealSecurity (L1988)
- theorem rule49_security_is_not_automatic (L1994)
- theorem rule49_security_requires_good_cause (L2001)
- theorem rule49_registrar_fixes_ordered_security_amount (L2008)
- structure Rule49RecordSecurityInteraction (L2018)
- def ValidRule49RecordSecurityInteraction (L2024)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2031)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2050)
- def ValidMagistratesCriminalAppealNotice (L2055)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2062)
- def ValidSupremeCourtCriminalAppealRecord (L2069)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2079)
- def ValidInterpleaderNotice (L2089)
- inductive Rule58SubjectMatter (L1134)
- structure Rule58StakeSecurity (L1140)
- def Rule58StakeSecurityCompliant (L1152)
- structure Rule58ClaimantResponse (L1166)
- def Rule58ClaimantResponseCompliant (L1176)
- structure Rule58CourtDirections (L1185)
- def Rule58CourtDirectionsCompliant (L1194)
- structure Rule58ActionStay (L1200)
- def Rule58ActionStayCompliant (L1205)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1210)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1217)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2101)
- def ValidLawChallengeJoinder (L2105)
- structure RulesBoardChallenge (L2109)
- def ValidRulesBoardChallenge (L2114)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2121)
- def ValidExecutionWritIssue (L2126)
- def CostsMayBeIncludedInExecutionProcess (L2129)
- structure MovableAttachment (L2133)
- def ValidMovableAttachment (L2143)
- structure MovableExecutionSale (L2150)
- def ValidMovableExecutionSale (L2159)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2170)
- def ValidCriminalFullCourtAppeal (L2181)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2195)
- def rule67FeeCents (L2202)
- theorem rule67_certificate_fee_is_two_rand (L2206)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2209)

### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions

**Declarations:** 4  
**Rule/source references:** [Rule 54, source line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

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

- def rule6FiveCourtDayDeadlineSpecification (L9668)
- def rule6NoAnswerSetDownApplicationExpiry (L9672)
- def rule6AfterReplySetDownApplicationExpiry (L9677)
- def rule6NoReplySetDownApplicationExpiry (L9682)
- def rule6QuestionOfLawSetDownApplicationExpiry (L9687)
- def rule6AllocatedDateNoticeExpiry (L9692)
- def rule6FiveDayDeadlineSatisfied (L9697)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L9704)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L9709)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L9714)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L9719)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L9724)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L9729)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L9734)
- theorem rule6_after_reply_accepts_fifth_court_day (L9739)
- theorem rule6_after_reply_rejects_sixth_court_day (L9744)
- theorem rule6_no_reply_accepts_fifth_court_day (L9749)
- theorem rule6_no_reply_rejects_sixth_court_day (L9754)
- theorem rule6_question_of_law_accepts_fifth_court_day (L9759)
- theorem rule6_question_of_law_rejects_sixth_court_day (L9764)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L9769)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L9774)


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

- structure Rule2CourtSittings (L9797)
- def ValidRule2CourtSittings (L9824)
- theorem rule2_terms_notice_requires_publication_and_posting (L9849)
- theorem rule2_non_court_start_moves_to_next_court_day (L9857)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L9865)
- theorem rule2_recess_preserves_minimum_judicial_availability (L9873)
- theorem rule2_other_time_direction_requires_threshold (L9885)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L9893)
- def Rule2MayDirectAtOtherTime (L9907)
- def Rule2MayDirectAtOtherTimeDuringRecess (L9912)
- def Rule2MayDirectAtOtherPlace (L9916)
- theorem rule2_other_time_threshold_confers_discretionary_power (L9922)
- theorem rule2_directed_business_requires_sitting_and_discharge (L9927)
- theorem rule2_recess_is_within_alternative_time_discretion (L9936)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L9943)
- def rule2AllConditionsWitness (L9953)
- theorem rule2_all_conditions_positive_witness_is_valid (L9977)
- def rule2AdjustedTermBoundaryWitness (L9983)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L9990)
- def rule2StartWithoutForwardAdjustmentWitness (L9994)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L9998)
- def rule2EndWithoutBackwardAdjustmentWitness (L10003)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L10007)
- def rule2RecessWithoutJudgeAvailabilityWitness (L10012)
- theorem rule2_rejects_recess_without_available_judge (L10016)
- def rule2OtherTimeWithoutThresholdWitness (L10021)
- theorem rule2_rejects_other_time_direction_without_threshold (L10025)
- def rule2OtherPlaceWithoutSection6_7Witness (L10030)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L10034)
- def rule2NonRecessIntervalWitness (L10039)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L10043)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5450)
- inductive Rule3Transaction (L5457)
- structure Rule3RegistryAccess (L5464)
- def Rule3OrdinaryOfficeHours (L5471)
- def Rule3RestrictedFilingHours (L5475)
- def Rule3IsRestrictedTransaction (L5479)
- def Rule3OrdinarilyOpen (L5482)
- def Rule3MayAcceptAtAnyTime (L5489)
- def Rule3MustAcceptByJudicialDirection (L5492)
- def Rule3PermittedAccess (L5495)
- theorem rule3_saturday_is_not_ordinary_office_day (L5498)
- theorem rule3_sunday_is_not_ordinary_office_day (L5503)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5508)
- theorem rule3_process_filing_closes_at_15h (L5513)
- theorem rule3_judicial_direction_requires_acceptance (L5524)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5529)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5536)
- def Rule5InstitutingServicePermitted (L5541)
- structure Rule5LeaveApplication (L5545)
- def Rule5ValidLeaveApplication (L5554)
- structure Rule5LeaveOrder (L5561)
- def Rule5ValidPublicationOrder (L5569)
- structure Rule5NonInstitutingDocumentRequest (L5575)
- def Rule5ValidNonInstitutingLeaveRoute (L5583)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5590)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5599)
- theorem rule5_publication_requires_form1_approval_and_signature (L5606)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5614)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5626)
- def Rule10ACompliantChallenge (L5634)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5642)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5648)

**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 10  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5658)
- def Rule15ProceedingsContinue (L5672)
- def Rule15ValidAdditionOrSubstitution (L5675)
- structure Rule15RepresentativeSuccession (L5684)
- def Rule15ValidRepresentativeSuccession (L5690)
- structure Rule15ReviewOfSubstitution (L5696)
- def Rule15TimelyReviewApplication (L5702)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L5705)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L5710)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L5716)

**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with substitution, notice recipients, post-hearing leave, sheriff service, document-copy requirements, representative succession and the 20-day review period. It does not resolve disputed cause-extinguishment or remedial discretion.

### lean/RuleSpecificModels.lean — Rule 4 — service

**Declarations:** 27  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).

- inductive Rule4ServiceMethod (L5733)
- structure Rule4ServiceFacts (L5751)
- def Rule4ValidServiceMethod (L5772)
- theorem rule4_residence_service_requires_adult_in_charge (L5805)
- theorem rule4_employment_service_requires_adult_in_authority (L5812)
- theorem rule4_domicilium_left_only_when_no_person_present (L5819)
- theorem rule4_company_affixing_requires_no_willing_employee (L5826)
- theorem rule4_written_agent_requires_written_authority (L5833)
- theorem rule4_joint_representatives_each_must_be_served (L5840)
- inductive Rule4ServiceDocumentKind (L5847)
- inductive Rule4Day (L5854)
- structure Rule4ServiceTiming (L5859)
- def Rule4SundayServicePermitted (L5865)
- def Rule4TimingCompliant (L5870)
- theorem rule4_sunday_civil_process_requires_direction (L5874)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L5885)
- structure Rule4ExplanationAndReturn (L5891)
- def Rule4ExplanationDutySatisfied (L5895)
- theorem rule4_service_requires_explanation_and_record (L5899)
- structure Rule4AlternativeDirections (L5905)
- def Rule4AlternativeDirectionValid (L5912)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L5919)
- inductive Rule4ServiceProof (L5925)
- structure Rule4ProofFacts (L5931)
- def Rule4ProofOfServiceValid (L5939)
- theorem rule4_sheriff_service_proved_by_return (L5947)
- theorem rule4_non_sheriff_service_requires_affidavit (L5954)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 18  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).

- structure Rule8ProvisionalSentenceSummons (L5965)
- def Rule8ValidSummons (L5973)
- theorem rule8_summons_requires_at_least_ten_days (L5981)
- structure Rule8SetDownAndDefence (L5986)
- def Rule8SetDownCompliant (L5997)
- def Rule8CourtMayHearOralEvidence (L6000)
- def Rule8ValidDisputeAffidavit (L6003)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6008)
- structure Rule8AdmissionForFinalJudgment (L6014)
- def Rule8AdmissionSupportsFinalJudgment (L6021)
- structure Rule8RefusalAndSecurity (L6029)
- def Rule8SecurityCompliant (L6039)
- def Rule8MayEnterPrincipalCase (L6045)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6049)
- structure Rule8PrincipalCaseNotice (L6055)
- def Rule8PrincipalCaseCompliance (L6064)
- def Rule8DefaultConsequence (L6069)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6073)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.

### lean/RuleSpecificModels.lean — Rule 10 — joinder

**Declarations:** 7  
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10JoinderFacts (L6084)
- def Rule10ValidPlaintiffJoinder (L6093)
- def Rule10ValidDefendantJoinder (L6097)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6101)
- def Rule10SeparateTrialsAreDiscretionary (L6104)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6107)
- theorem rule10_defendant_joinder_requires_common_question (L6113)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 12  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6120)
- inductive Rule17SummonsForm (L6125)
- def Rule17RequiredSummonsForm (L6130)
- structure Rule17SummonsParticulars (L6135)
- def Rule17SummonsFormCompliant (L6141)
- theorem rule17_liquidated_demand_uses_form9 (L6147)
- theorem rule17_other_claim_uses_form10_with_particulars (L6155)
- structure Rule17SummonsAddressFacts (L6169)
- def Rule17SummonsAddressCompliant (L6184)
- structure Rule17ElectronicServiceElection (L6196)
- def Rule17ElectronicExchangePermitted (L6205)
- theorem rule17_alternative_service_election_requires_specified_method (L6212)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6220)
- def Rule18SignatureCompliant (L6264)
- def Rule18GeneralPleadingCompliant (L6270)
- def Rule18ContractParticularsCompliant (L6281)
- def Rule18DivorceParticularsCompliant (L6286)
- def Rule18DamagesParticularsCompliant (L6292)
- def Rule18ImpliedTermCircumstancesRequired (L6305)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6307)
- def Rule18NonComplianceIsIrregularStep (L6311)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6317)
- theorem rule18_written_contract_requires_copy (L6323)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6330)
- theorem rule18_death_claim_requires_birth_dates (L6342)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6348)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 6  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L6360)
- def Rule11CourtMayDirectFurtherProcedure (L6371)
- def Rule11CourtMayGiveSingleJudgment (L6374)
- def Rule11ValidConsolidation (L6377)
- theorem rule11_consolidation_requires_notice_and_party_application (L6385)
- theorem rule11_consolidated_actions_proceed_as_one (L6390)

**Proof boundary:** models party application, notice to interested parties, convenience threshold and consolidated-action/Rule 10 consequences. Court discretion over further procedure, costs and a single judgment is not exhaustive.

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 5  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).

- structure Rule12InterventionApplication (L6401)
- def Rule12InterventionEligible (L6409)
- def Rule12CourtMayGrantIntervention (L6413)
- def Rule12AncillaryOrders (L6416)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L6419)

**Proof boundary:** supplements eligibility/notice with the any-stage application and court leave, further-procedure and costs powers. The full remedial discretion remains open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 9  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L6427)
- def Rule13SubstantiveGround (L6453)
- def Rule13ServiceAndTimingCompliant (L6457)
- def Rule13DefendedThirdPartyCompliant (L6465)
- def Rule13PartyStatusCompliant (L6470)
- def Rule13ExistingPartyNoticeCompliant (L6473)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L6477)
- theorem rule13_after_close_requires_court_leave (L6484)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L6493)

**Proof boundary:** captures grounds, Form 7, sheriff service, copies, registrar/party notice, leave after close, defended notices and party status. Full pleading rights, cross-claims, role allocation and separation of issues remain incomplete.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L6503)
- structure Rule14EntityProceedingFacts (L6509)
- def Rule14EntityMaySueOrBeSued (L6537)
- def Rule14PartnerParticularsCompliant (L6540)
- def Rule14PartnerNamingCompliant (L6547)
- def Rule14DeemedPartyCompliant (L6552)
- def Rule14StatusDisputeRoute (L6555)
- def Rule14AssociationParticularsCompliant (L6558)
- def Rule14PartnerExecutionSequence (L6564)
- def Rule14DissolutionContinuation (L6569)
- theorem rule14_partner_particulars_due_within_ten_days (L6573)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L6581)
- theorem rule14_dissolution_does_not_terminate_proceedings (L6589)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L6601)
- def Rule20DeclarationRequired (L6614)
- def Rule20DeclarationCompliant (L6618)
- theorem rule20_declaration_due_within_fifteen_days (L6626)
- structure Rule21FurtherParticulars (L6632)
- def Rule21RequestPermitted (L6645)
- def Rule21ReplyCompliant (L6649)
- def Rule21CourtApplicationAvailable (L6654)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L6658)
- theorem rule21_reply_due_within_ten_days (L6664)
- structure Rule22PleaFacts (L6670)
- def Rule22PleaDue (L6687)
- def Rule22PleaContentCompliant (L6693)
- def Rule22ReconventionPostponement (L6701)
- def Rule22UnansweredAllegationsDeemedAdmitted (L6705)
- theorem rule22_plea_requires_material_facts_and_responses (L6708)
- structure Rule23ExceptionOrStrikeOut (L6715)
- def Rule23ExceptionGround (L6732)
- def Rule23VaguenessNoticeCompliant (L6735)
- def Rule23ExceptionTimingCompliant (L6740)
- def Rule23ExceptionCompliant (L6746)
- def Rule23StrikeOutCompliant (L6751)
- theorem rule23_vague_exception_requires_prior_opportunity (L6759)
- theorem rule23_strike_out_requires_prejudice (L6766)
- structure Rule24ReconventionClaim (L6771)
- def Rule24DeliveryPermitted (L6783)
- def Rule24ReconventionCompliant (L6787)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L6794)
- theorem rule24_joining_other_persons_requires_leave (L6799)
- structure Rule25ReplicationSequence (L6805)
- def Rule25InitialResponseCompliant (L6819)
- def Rule25FurtherPleadingCompliant (L6825)
- def Rule25BareJoinderNeedsNoReplication (L6832)
- def Rule25IssueJoinedAndPleadingsClosed (L6835)
- theorem rule25_bare_joinder_does_not_require_replication (L6838)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L6844)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L6854)
- def Rule26AutomaticBar (L6865)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L6876)
- theorem rule26_other_pleading_requires_notice_before_bar (L6884)
- structure Rule27ExtensionApplication (L6893)
- def Rule27TimeReliefPermitted (L6906)
- def Rule27LateExtensionPermitted (L6909)
- def Rule27CondonationPermitted (L6912)
- def Rule27RuleNisiRevivalPermitted (L6915)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L6919)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L6924)
- structure Rule28AmendmentProcedure (L6929)
- def Rule28NoticeCompliant (L6947)
- def Rule28ObjectionCompliant (L6951)
- def Rule28UnopposedAmendmentPermitted (L6957)
- def Rule28CourtAuthorisedAmendmentCompliant (L6961)
- def Rule28ConsequentialAdjustmentCompliant (L6966)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L6970)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L6976)
- structure Rule29PleadingsClosureFacts (L6982)
- def Rule29PleadingsClosed (L6996)
- def Rule29TrialNoticeCompliant (L7003)
- def Rule29WrittenAgreementClosureCompliant (L7010)
- theorem rule29_written_closure_agreement_must_be_filed (L7015)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7021)
- structure Rule30IrregularProceedingRemedy (L7029)
- def Rule30ApplicationAdmissible (L7044)
- def Rule30CourtRemedy (L7053)
- def Rule30FurtherStepProhibited (L7057)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7062)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L7074)
- def Rule31ConfessionPermitted (L7083)
- def Rule31ConfessionJudgmentApplication (L7089)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7094)
- structure Rule31DefaultJudgmentFacts (L7101)
- def Rule31NonLiquidatedDefaultRoute (L7114)
- def Rule31DefaultHearingNoticeCompliant (L7120)
- def Rule31RescissionWithinTwentyDays (L7124)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7128)
- theorem rule31_default_rescission_window_is_twenty_days (L7134)
- structure Rule31RegistrarDefaultJudgment (L7139)
- def Rule31RegistrarRouteCompliant (L7152)
- def Rule31RegistrarReconsiderationCompliant (L7160)
- structure Rule31PaidJudgmentRescission (L7166)
- def Rule31PaidRescissionCompliant (L7176)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L7183)
- inductive Rule32EligibleClaim (L7191)
- structure Rule32SummaryJudgmentApplication (L7198)
- def Rule32ApplicationCompliant (L7210)
- structure Rule32DefenceToSummaryJudgment (L7221)
- def Rule32DefenceEstablished (L7230)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L7239)
- theorem rule32_bona_fide_defence_requires_full_particulars (L7245)
- structure Rule33SpecialCase (L7257)
- def Rule33SpecialCaseCompliant (L7271)
- structure Rule33SeparateQuestion (L7280)
- def Rule33SeparateQuestionPermitted (L7289)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L7293)
- structure Rule34OfferOrTender (L7301)
- def Rule34OfferValid (L7323)
- def Rule34AcceptanceTimelyOrAuthorised (L7333)
- def Rule34DefaultEnforcementAvailable (L7338)
- def Rule34WithoutPrejudiceConfidentiality (L7343)
- def Rule34CostsReconsiderationWindow (L7347)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L7351)
- theorem rule34_default_enforcement_requires_five_day_notice (L7361)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L7372)
- def Rule34AApplicationPermitted (L7393)
- def Rule34AApplicationEvidenceCompliant (L7399)
- def Rule34AInterimPaymentOrderPermitted (L7403)
- def Rule34AConfidentialityAndWithdrawal (L7411)
- def Rule34AFinalAdjustmentPermitted (L7415)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L7418)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L7423)
- theorem rule34a_withdrawal_requires_court_consent (L7430)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 16  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L7440)
- def Rule36MedicalNoticeCompliant (L7452)
- structure Rule36MedicalExaminationObjection (L7460)
- def Rule36ObjectionCompliant (L7471)
- def Rule36SilenceMeansAgreement (L7478)
- def Rule36DisputeMayGoToJudge (L7481)
- structure Rule36MedicalReportDuty (L7484)
- def Rule36ReportCompliant (L7494)
- def Rule36MedicalRecordsCompliant (L7501)
- structure Rule36ExpertNoticeAndSummary (L7504)
- def Rule36ExpertDisclosureCompliant (L7519)
- def Rule36JointExpertMinuteCompliant (L7530)
- structure Rule36PlanOrPhotographAdmissionSequence (L7534)
- def Rule36PlanOrPhotographAdmissionEffect (L7542)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L7547)
- theorem rule36_expert_notice_deadlines_differ_by_party (L7553)

**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 8  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L7566)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L7587)
- def Rule37ConferenceNoticeCompliant (L7591)
- def Rule37ConferencePreparationCompliant (L7596)
- def Rule37JudicialConferenceCompliant (L7603)
- def Rule37CostsAndDeviationPowers (L7607)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L7613)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L7621)

**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs and deviation powers. The complete minutes catalogue, every direction, fee exceptions and integration with Rule 37A remain open.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L7630)
- def Rule38WitnessSubpoenaCompliant (L7647)
- def Rule38DocumentProductionCompliant (L7651)
- def Rule38ThingProductionCompliant (L7659)
- structure Rule38AffidavitEvidence (L7667)
- def Rule38AffidavitEvidencePermitted (L7674)
- structure Rule38CommissionEvidence (L7678)
- def Rule38CommissionOrderPermitted (L7688)
- def Rule38CommissionRecordCompliant (L7692)
- structure Rule38AudiovisualEvidence (L7697)
- def Rule38AudiovisualOrderCompliant (L7707)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L7713)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L7718)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L7728)
- def Rule40ApplicationEligible (L7751)
- def Rule40ContinuationApplicationCompliant (L7755)
- def Rule40FinancialQualificationCompliant (L7760)
- def Rule40PractitionerAppointmentCompliant (L7765)
- def Rule40FreeProcessAndControl (L7770)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L7776)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L7781)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L7792)
- def Rule41WithdrawalPermitted (L7802)
- def Rule41WithdrawalCostsEffect (L7806)
- structure Rule41AbandonmentFacts (L7810)
- def Rule41AbandonmentCompliant (L7817)
- structure Rule41SettlementPerformance (L7822)
- def Rule41SettlementNotificationDuty (L7830)
- def Rule41SettlementJudgmentApplication (L7834)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L7839)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L7849)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 17  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L7859)
- def Rule42GroundForRelief (L7868)
- def Rule42ApplicationAndNoticeCompliant (L7874)
- theorem rule42_ambiguous_order_variation_limited_to_error (L7880)
- structure Rule43MatrimonialInterimRelief (L7886)
- def Rule43ReliefWithinScope (L7909)
- def Rule43ApplicationCompliant (L7915)
- def Rule43RespondentReplyCompliant (L7922)
- def Rule43DefaultBar (L7926)
- def Rule43HearingCompliant (L7929)
- def Rule43VariationPermitted (L7934)
- theorem rule43_respondent_reply_due_within_ten_days (L7938)
- theorem rule43_material_change_allows_variation (L7943)
- structure Rule44DivorceServiceAndContinuation (L7949)
- def Rule44ServiceCompliant (L7958)
- def Rule44PostponedUndefendedProceedingMayContinue (L7962)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L7966)

**Proof boundary:** models Rule 42 rescission/variation grounds and affected-party notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, default bar, hearing and variation on material change; and Rule 44 personal service and continuation of postponed undefended divorce/nullity matters. Detailed Rule 42 procedural remedies, Rule 43 evidence/costs and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rules 46 and 46A — immovable and residential execution

**Declarations:** 27  
**Rule/source references:** [Rule 46, Uniform Rules of Court, source transcription lines 4187–4490](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4187-L4490); [Rule 46A, lines 4491–4689](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4491-L4689).

- structure Rule46ImmovableExecution (L7977)
- def Rule46WritMayIssue (L8013)
- def Rule46WritContentCompliant (L8018)
- def Rule46AttachmentCompliant (L8022)
- def Rule46PreferentSaleGate (L8030)
- def Rule46SaleNoticeAndTimingCompliant (L8036)
- def Rule46ConditionsOfSaleCompliant (L8042)
- def Rule46DistributionCompliant (L8049)
- theorem rule46_writ_requires_movable_return_or_special_executability (L8057)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L8064)
- structure Rule46SheriffSaleAdministration (L8075)
- def Rule46SheriffSaleAdministrationCompliant (L8093)
- structure Rule46PurchaserDefaultAndEviction (L8110)
- def Rule46PurchaserDefaultCompliant (L8124)
- structure Rule46DistributionReview (L8138)
- def Rule46DistributionReviewCompliant (L8154)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L8169)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L8176)
- structure Rule46AResidentialExecution (L8188)
- def Rule46AApplicationCompliant (L8227)
- def Rule46APrimaryResidenceOrderPermitted (L8235)
- def Rule46ARespondentAndHearingCompliant (L8244)
- def Rule46AEvidenceCompliant (L8252)
- def Rule46AReservePriceAndAuctionReview (L8261)
- def Rule46ACourtPowers (L8268)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L8271)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L8281)

**Proof boundary:** models movable-process/special-executability gateway, writ identifiers, attachment notices, preferential-creditor sale gate, sale/advertisement/conditions/distribution deadlines, and Rule 46A primary-residence judicial oversight, alternative means, Form 2A notice/service, 10-day respondent affidavit, valuations/encumbrances, reserve-price factors and five-day post-auction report. Added sheriff access/locksmith safeguards, first-attaching-sheriff and good-cause venue controls, encumbrance investigation, title-document demands, conveyancer replacement authority, purchaser-default cancellation/eviction routes, and post-transfer distribution-plan objections and payout gates. Full execution exceptions, the detailed preference calculation and all Rule 46A court-discretion factors remain incomplete.

### lean/RuleSpecificModels.lean — Rules 47 and 48 — security for costs and taxation review

**Declarations:** 15  
**Rule/source references:** [Rule 47, Uniform Rules of Court, source transcription lines 4690–4722](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4690-L4722); [Rule 48, lines 4723–4795](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4723-L4795).

- structure Rule47SecurityForCosts (L8294)
- def Rule47DemandCompliant (L8315)
- def Rule47CourtApplicationAvailable (L8319)
- def Rule47SecurityFormCompliant (L8324)
- def Rule47LegalAidExemption (L8327)
- def Rule47RegistrarAmountDecisionFinal (L8332)
- theorem rule47_security_demand_requires_grounds_and_amount (L8336)
- theorem rule47_legal_aid_recipient_exempt_unless_court_directs (L8341)
- structure Rule48TaxationReview (L8350)
- def Rule48ReviewNoticeCompliant (L8371)
- def Rule48TaxingMasterCaseCompliant (L8381)
- def Rule48SubmissionsSequenceCompliant (L8385)
- def Rule48FurtherInformationCompliant (L8391)
- theorem rule48_review_notice_due_within_fifteen_days (L8396)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L8401)

**Proof boundary:** captures security-demand notice/grounds/amount, registrar amount determination/finality, 10-day non-compliance court application/stay, default remedies, registrar form/manner, increase of insufficient security and Rule 47A statutory legal-aid exemption; and taxation review within 15 days, required notice contents, 20-day stated case, R100 threshold/consent, 15/20/10-day submissions sequence, further-information route and costs discretion. Full costs/appeal details and source amendment reconciliation remain open.

### lean/RuleSpecificModels.lean — Rule 45 and Rule 45A — execution and suspension

**Declarations:** 28  
**Rule/source references:** [Rule 45, Uniform Rules of Court, current transcription lines 3928–4177](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3928-L4177); [Rule 45A, lines 4178–4182](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4178-L4182).

- structure Rule45ExecutionWrit (L8410)
- def Rule45WritIssueCompliant (L8428)
- def Rule45MovableAttachmentCompliant (L8432)
- def Rule45SheriffReturnCompliant (L8440)
- structure Rule45MovableSale (L8443)
- def Rule45MovableSaleCompliant (L8455)
- structure Rule45IncorporealAttachment (L8465)
- def Rule45IncorporealAttachmentComplete (L8478)
- structure Rule45GarnisheeAttachment (L8487)
- def Rule45GarnisheeAttachmentPermitted (L8504)
- def Rule45GarnisheeDefaultRemedy (L8508)
- def Rule45GarnisheeSafeguards (L8514)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L8520)
- theorem rule45_garnishee_default_requires_show_cause_route (L8526)
- structure Rule45SecurityUndertaking (L8536)
- def Rule45SecurityUndertakingCompliant (L8545)
- structure Rule45CustodyAndStorage (L8551)
- def Rule45CustodyAndStorageCompliant (L8558)
- structure Rule45MovableDistribution (L8564)
- def Rule45MovableDistributionCompliant (L8575)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L8584)
- def Rule45ThirdPartyRightsCompliant (L8591)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L8597)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L8603)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L8608)
- structure Rule45ASuspension (L8613)
- def Rule45ASuspensionPermitted (L8620)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L8624)

**Proof boundary:** partial coverage only. Additional models now cover the Form 19 security undertaking and sufficient surety, sheriff custody/storage costs where no undertaking is given, prior-hypothec and Rule 46 preference preservation, inter-sheriff sale notices/certificates, surplus/account/taxation, lien attachment, third-party real rights and the prohibition on sheriff purchases. Remaining omissions include full proof of every sale-notice and Consumer Protection Act condition, detailed garnishee costs/dispute adjudication, and complete Rule 46/46A interaction. Existing Rule 45 deadline models must be reconciled against current amended wording before being treated as authoritative.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L8635)
- def Rule1AEJusticeApplies (L8639)
- theorem rule1a_ejustice_applies_only_where_operational (L8642)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L8649)
- def Rule30AQualifyingDefault (L8661)
- def Rule30ANoticeAndApplicationPermitted (L8666)
- def Rule30ACourtRemedies (L8672)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L8676)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 14  
**Rule/source references:** [Rules 59–61, Uniform Rules of Court, source transcription lines 5735–5845](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5735-L5845).

- structure Rule59SwornTranslatorAdmission (L8685)
- def Rule59AdmissionCompliant (L8697)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L8707)
- structure Rule60DocumentTranslation (L8714)
- def Rule60SwornTranslationRequired (L8725)
- def Rule60TranslationCompliant (L8728)
- def Rule60AlternativeTranslationPermitted (L8732)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L8739)
- structure Rule61InterpreterUse (L8746)
- def Rule61InterpreterRequired (L8758)
- def Rule61CompetenceInquiryPermitted (L8763)
- def Rule61InterpretationCostsCompliant (L8768)
- theorem rule61_interpreter_must_be_competent_and_sworn (L8775)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L8782)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L8792)
- def Rule49Pre2026LeaveApplicationCompliant (L8820)
- def Rule49Pre2026AppealNoticeCompliant (L8826)
- def Rule49Pre2026CrossAppealCompliant (L8830)
- def Rule49Pre2026NoticeParticularsCompliant (L8833)
- def Rule49Pre2026SetDownAndLapseCompliant (L8836)
- def Rule49Pre2026RecordAndHearingCompliant (L8841)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L8850)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L8859)
- structure Rule49ACriminalFullCourtAppealPre2026 (L8866)
- def Rule49APre2026CriminalAppealCompliant (L8881)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L8892)
- structure Rule50MagistratesCivilAppealPre2026 (L8899)
- def Rule50Pre2026AppealProsecutionCompliant (L8918)
- def Rule50Pre2026SetDownCompliant (L8925)
- def Rule50Pre2026RecordCompliant (L8932)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L8936)
- structure Rule51MagistratesCriminalAppealPre2026 (L8946)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L8962)
- def Rule51Pre2026RecordResponsibilityCompliant (L8967)
- def Rule51Pre2026Section309CNoticeCompliant (L8971)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L8976)
- structure Rule52SupremeCourtAppealRecordPre2026 (L8985)
- def Rule52Pre2026RecordTransmissionCompliant (L8997)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L9007)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 24  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L9018)
- def Rule55SummonsProcessCompliant (L9035)
- def Rule55ArrestProcessCompliant (L9040)
- def Rule55UnpaidFineExecutionCompliant (L9043)
- structure Rule56CriminalServiceAndEvidence (L9046)
- def Rule56PoliceServicePermitted (L9052)
- def Rule56Rule39EvidenceProvisionsApply (L9055)
- structure Rule57CuratorshipApplication (L9058)
- def Rule57InitialApplicationCompliant (L9086)
- def Rule57SupportingEvidenceCompliant (L9093)
- def Rule57CuratorAndMasterReportsCompliant (L9097)
- def Rule57ReleaseApplicationCompliant (L9104)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L9108)
- theorem rule57_release_requires_notice_to_curator_and_master (L9113)
- structure Rule57APOCAApplication (L9118)
- def Rule57APOCAApplicationCompliant (L9134)
- def Rule57AInterlocutoryApplicationCompliant (L9143)
- structure Rule58Interpleader (L9146)
- def Rule58SubjectMatterSecured (L9170)
- def Rule58NoticeAndAffidavitCompliant (L9174)
- def Rule58ClaimantDefaultRemedy (L9182)
- def Rule58CourtPowersAndStay (L9186)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L9192)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L9197)

**Proof boundary:** Partial models for circuit criminal process, police service and Rule 39 evidence cross-application; Rule 57 curatorship and Master/court reports; Rule 57A POCA curator applications; and interpleader subject matter, notices, claimant default, court powers and stay. Detailed safeguards and all discretionary pathways remain open.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 20  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L9206)
- def Rule63RecognisedAuthenticationRoute (L9222)
- def Rule63AuthenticationSufficient (L9230)
- def Rule63MagistratesPowerOfAttorneyExemption (L9236)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L9241)
- structure Rule64RecordsRetention (L9246)
- def Rule64CivilFileDestructionPermitted (L9256)
- def Rule64ACriminalRecordTransferDue (L9261)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L9265)
- structure Rule65ForeignCommissioner (L9271)
- def Rule65CommissionerEnrolmentCompliant (L9277)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L9282)
- structure Rule66WritDuration (L9287)
- def Rule66WritRemainsExecutable (L9293)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L9297)
- structure Rule67ACostsAwardAndTaxation (L9303)
- def Rule67ACostsTariffCompliant (L9320)
- def Rule67AScaleDeterminationCompliant (L9325)
- def Rule67ACostsFactorsConsidered (L9328)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L9334)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L9347)
- def Rule71RepealApplies (L9353)
- theorem rule71_appended_schedule_exception_preserves_rule (L9359)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L9424)
- def Rule1BSystemScopeCompliant (L9432)
- theorem rule1b_scope_includes_appeals_and_reviews (L9437)
- structure Rule1BRegisteredUser (L9442)
- def Rule1BRegisteredUserCompliant (L9452)
- structure Rule1BPDFUpload (L9461)
- def Rule1BPDFDocumentCompliant (L9473)
- def Rule1BRegistrarOrCourtMaySendDocuments (L9479)
- def Rule1BNonPDFExhibitCompliant (L9483)
- structure Rule1BHyperlinks (L9487)
- def Rule1BHyperlinkCompliant (L9494)
- structure Rule1BHardCopyUpload (L9500)
- def Rule1BHardCopyCompliant (L9509)
- structure Rule1BSizeAndImageHandling (L9515)
- def Rule1BSegmentationCompliant (L9521)
- def Rule1BImageQualityCompliant (L9524)
- structure Rule1BExhibitRecord (L9527)
- def Rule1BExhibitRecordCompliant (L9534)
- structure Rule1BExistingProceedingTransition (L9539)
- def Rule1BExistingProceedingCompliant (L9546)
- structure Rule1BFilingTimeAndOutage (L9553)
- def Rule1BTimeAndFilingCompliant (L9566)
- def Rule1BOutageFallbackCompliant (L9572)
- structure Rule1BRejectionAndService (L9578)
- def Rule1BRejectionCompliant (L9592)
- def Rule1BServiceMethodCompliant (L9598)
- structure Rule1BServiceDeskAndAdjudication (L9605)
- def Rule1BServiceDeskCompliant (L9617)
- def Rule1BAdjudicationRoute (L9626)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L9631)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L9638)
- theorem rule1b_rejected_document_resubmission_is_one_day (L9645)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L9372)
- def Rule68InFormaPauperisServiceCompliant (L9388)
- def Rule68LeastCostMethodCompliant (L9393)
- def Rule68SheriffFeeDisputeCompliant (L9399)
- def Rule68SheriffAccountTaxationTimely (L9403)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L9406)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L9413)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 29  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L10051)
- def Rule49CurrentLeaveApplicationCompliant (L10089)
- def Rule49CurrentSetDownCompliant (L10095)
- def Rule49CurrentLapseCompliant (L10104)
- def Rule49CurrentRecordDeliveryCompliant (L10109)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L10118)
- def Rule49CurrentHeadsAndNoticeCompliant (L10124)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L10131)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L10138)
- theorem rule49_current_no_setdown_means_appeal_lapses (L10146)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L10153)
- def Rule49ACurrentAddressNoticeCompliant (L10174)
- def Rule49ACurrentRecordAndFeeCompliant (L10187)
- def Rule49ACurrentWrittenArgumentCompliant (L10193)
- def Rule49ACurrentRecordResponsibility (L10198)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L10204)

**Rule50 current:**

- structure Rule50MagistratesAppealCurrent2026 (L10215)
- def Rule50CurrentSetDownCompliant (L10240)
- def Rule50CurrentRecordCompliant (L10252)
- def Rule50CurrentHeadsCompliant (L10262)
- theorem rule50_current_application_deems_appeal_prosecuted (L10266)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L10274)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L10281)
- def Rule51CurrentNoticeServiceCompliant (L10297)
- def Rule51CurrentSection309CNoticeCompliant (L10308)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L10316)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L10325)
- def Rule52CurrentRecordTransmissionCompliant (L10339)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L10353)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 8  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L10363)
- def Rule53CurrentNoticeServiceCompliant (L10383)
- def Rule53CurrentRecordDispatchCompliant (L10387)
- def Rule53CurrentRegistrarAccessCompliant (L10392)
- def Rule53CurrentApplicantRecordPortionsCompliant (L10403)
- def Rule53CurrentTranscriptionCostsCompliant (L10411)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L10415)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L10420)

**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and transcription-cost allocation. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L10432)
- def Rule3AInitialApplicationCompliant (L10449)
- def Rule3ASupplementalDocumentsCompliant (L10458)
- def Rule3AOathCompliant (L10462)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L10466)
- theorem rule3a_admission_requires_oath_or_affirmation (L10473)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L10482)
- def Rule16AConstitutionalNoticeCompliant (L10506)
- def Rule16AConsentAdmissionCompliant (L10513)
- def Rule16AContestedAdmissionCompliant (L10520)
- def Rule16AOppositionCompliant (L10528)
- def Rule16ACourtControl (L10532)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L10537)
- theorem rule16a_contested_route_requires_service_on_all_parties (L10544)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L10554)
- def Rule47ASecurityExemptionApplies (L10559)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L10564)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L10576)
- def Rule68AAppearanceFeeCompliant (L10601)
- def Rule68ATransportAllowanceCompliant (L10606)
- def Rule68ASubsistenceAllowanceCompliant (L10617)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L10627)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L10633)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L10643)
- def Rule69MultiplePractitionerFeesCompliant (L10665)
- def Rule69ScaleFeeCompliant (L10670)
- def Rule69AppearanceFeeCompliant (L10675)
- def Rule69ReservationFeeCompliant (L10681)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L10690)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L10697)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L10709)
- def Rule16InitialRepresentationNoticeCompliant (L10734)
- def Rule16TerminationNoticeCompliant (L10738)
- def Rule16ServiceAddressEffect (L10747)
- def Rule16AttorneyWithdrawalNoticeCompliant (L10750)
- def Rule16FormerClientAddressAndCosts (L10756)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L10762)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L10769)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address, attorney withdrawal notices, ten-day replacement address duty and subsequent service-cost liability. Interactions with Rule 4A/40 and all exceptional court directions remain open.

### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L10848)
- def Rule19OrdinaryNoticeCompliant (L10871)
- def Rule19StateNoticeCompliant (L10875)
- def Rule19ServiceAddressCompliant (L10879)
- def Rule19AlternativeServiceCompliant (L10885)
- def Rule19LateNoticeAndCosts (L10889)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L10894)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L10905)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L10909)
- theorem rule19_late_notice_after_default_application_carries_costs (L10916)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L10785)
- def Rule7AuthorityDisputeCompliant (L10806)
- def Rule7AuthorityAfterDisputeCompliant (L10811)
- def Rule7AppealPowerCompliant (L10816)
- def Rule7PowerExecutionCompliant (L10821)
- def Rule7StateAttorneyExemption (L10826)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L10832)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L10839)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L10928)
- def Rule38AReferralPermitted (L10951)
- def Rule38AWrittenConsentCompliant (L10954)
- def Rule38AReferralApplicationCompliant (L10962)
- def Rule38ARemunerationCompliant (L10968)
- theorem rule38a_referral_requires_written_party_consent (L10971)
- theorem rule38a_referee_powers_require_court_confirmation (L10976)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L10983)
- def Rule39PlaintiffDefaultRemedy (L11032)
- def Rule39DefendantDefaultRestriction (L11039)
- def Rule39PlaintiffAbsentRemedyCurrent (L11044)
- def Rule39SplitOnusCompliant (L11050)
- def Rule39TrialRecordCompliant (L11057)
- def Rule39TranscriptAccessCompliant (L11066)
- def Rule39TransferAndCostsCompliant (L11070)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L11074)
- theorem rule39_trial_record_includes_evidence_and_objections (L11084)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L11093)
- def Rule40OpponentApplicationCompliant (L11109)
- def Rule40IndigentCostsDistributionCompliant (L11116)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L11125)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L11133)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L11144)
- def Rule41AMediationReferralPermitted (L11174)
- def Rule41AMediationConsiderationMayBeDirected (L11177)
- def Rule41AMediationCommencementCompliant (L11181)
- def Rule41AMediationSuspensionAndDurationCompliant (L11186)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L11193)
- def Rule41AMediationConfidentialityCompliant (L11200)
- def Rule41AMediationCompletionAndMinuteCompliant (L11205)
- def Rule41AMediationSettlementAndFeesCompliant (L11216)
- theorem rule41a_mediation_after_trial_start_requires_leave (L11222)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L11229)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L11236)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L11267)
- def Rule9RepealStatusRecorded (L11272)
- def Rule9PrimaryRepealSourceVerified (L11276)
- theorem rule9_is_not_modelled_as_current_operative_text (L11279)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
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
- def Rule1CourtDayRequirement (L381)
- theorem court_day_deadline_excludes_weekends_by_definition (L384)

### lean/ProceduralFramework.lean — Gregorian calendar arithmetic

**Declarations:** 17  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure GregorianDate (L397)
- def gregorianLeapYear (L403)
- def gregorianDaysInMonth (L406)
- def validGregorianDate (L413)
- inductive MonthEndPolicy (L417)
- def addGregorianMonths (L424)
- def addGregorianYears (L440)
- def gregorianDaysBeforeYear (L444)
- def gregorianDaysBeforeMonth (L449)
- def gregorianOrdinal (L466)
- def elapsedGregorianDays (L474)
- theorem gregorian_year_1900_is_not_leap (L480)
- theorem gregorian_year_2000_is_leap (L483)
- theorem january_2025_plus_one_month_clamps_to_february_end (L486)
- theorem january_2025_plus_one_month_rejects_missing_day_when_strict (L491)
- theorem leap_day_plus_one_year_clamps_to_february_end (L495)
- theorem leap_year_february_day_difference (L500)

### lean/ProceduralFramework.lean — South African statutory public-holiday calendar

**Declarations:** 74  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def nextGregorianDate (L517)
- def addGregorianDays (L526)
- def previousGregorianDate (L533)
- def subtractGregorianDays (L544)
- structure GregorianDateTime (L553)
- def validGregorianDateTime (L559)
- def addGregorianMinutes (L562)
- def addGregorianHours (L572)
- def resolveSouthAfricanDateTimeDeadline (L577)
- def resolveSouthAfricanCalendarPeriod (L586)
- def gregorianEasterSunday (L596)
- def weekdayFromGregorianOrdinal (L618)
- def weekdayOfGregorianDate (L628)
- def southAfricanStatutoryPublicHolidays (L633)
- structure SouthAfricanPublicHolidayDeclaration (L661)
- def southAfricanPublicHolidayDeclarations1999To2026 (L668)
- def observedMondayAfterPublicHolidays (L739)
- def southAfricanDeclaredPublicHolidays (L746)
- theorem south_african_public_holiday_declaration_catalogue_has_seventeen_dates (L752)
- theorem public_holiday_catalogue_contains_2026_local_government_election_day (L755)
- theorem public_holiday_catalogue_contains_1999_election_day (L760)
- theorem public_holiday_catalogue_contains_2004_election_day (L764)
- theorem public_holiday_catalogue_contains_2006_election_day (L768)
- theorem public_holiday_catalogue_contains_2008_additional_day (L772)
- theorem public_holiday_catalogue_contains_2009_election_day (L776)
- theorem public_holiday_catalogue_contains_2011_election_day (L780)
- theorem public_holiday_catalogue_contains_2011_year_end_day (L784)
- def isSouthAfricanPublicHoliday (L790)
- def southAfricanCalendarDay (L798)
- theorem subtract_one_day_crosses_back_into_leap_february (L806)
- theorem subtracting_before_gregorian_epoch_returns_none (L810)
- theorem subtracting_zero_days_rejects_invalid_date (L813)
- theorem weekday_of_2026_new_years_day_is_thursday (L816)
- theorem add_90_minutes_crosses_year_boundary (L820)
- theorem add_minutes_crosses_into_gregorian_leap_day (L826)
- theorem invalid_hour_is_rejected (L832)
- theorem add_month_clamps_january_31_to_february_end (L837)
- theorem add_month_can_reject_shorter_target_month (L841)
- theorem add_month_respects_leap_february (L845)
- theorem add_year_clamps_leap_day (L849)
- theorem exact_two_hour_deadline_crosses_midnight (L853)
- theorem calendar_month_deadline_uses_explicit_clamp_policy (L860)
- theorem gregorian_easter_sunday_2026_is_5_april (L867)
- theorem south_african_good_friday_2026_is_public_holiday (L871)
- theorem south_african_family_day_2026_is_public_holiday (L875)
- theorem south_african_womens_day_2026_observed_on_monday (L879)
- theorem boxing_day_2026_saturday_has_no_automatic_monday_observance (L884)
- theorem south_african_election_day_2026_is_public_holiday (L888)
- theorem south_african_calendar_marks_2026_election_day_as_holiday (L892)
- theorem south_african_election_day_2024_is_public_holiday (L897)
- theorem south_african_extra_holiday_2023_is_public_holiday (L901)
- theorem south_african_extra_holiday_2022_is_public_holiday (L905)
- theorem south_african_1999_new_years_eve_is_public_holiday (L909)
- theorem south_african_2000_january_2_is_public_holiday (L912)
- theorem south_african_2000_january_3_observed_holiday_is_public_holiday (L915)
- theorem south_african_election_day_2014_is_public_holiday (L918)
- theorem south_african_election_day_2016_is_public_holiday (L921)
- theorem south_african_election_day_2019_is_public_holiday (L924)
- theorem south_african_election_day_2021_is_public_holiday (L927)
- theorem caller_supplied_sunday_proclamation_observes_monday (L931)
- theorem additional_proclaimed_holiday_is_respected (L935)
- structure DatedCourtCalendarDay (L946)
- structure CourtTermWindow (L961)
- inductive CourtTermStatus (L970)
- def courtDateBetweenInclusive (L977)
- def highCourtTermWindows2021To2027 (L982)
- def validCourtTermWindow (L1011)
- theorem high_court_term_windows_2021_to_2027_has_28_entries (L1019)
- theorem high_court_term_windows_2021_to_2027_dates_are_valid (L1022)
- structure CourtEasterRecess (L1025)
- def highCourtEasterRecesses2021To2027 (L1031)
- def validCourtEasterRecess (L1040)
- theorem high_court_easter_recess_catalogue_has_seven_entries (L1045)
- theorem high_court_easter_recess_dates_are_valid (L1048)

### lean/ProceduralFramework.lean — Chief Justice Directive 1/2025 — 2028 to 2036

**Declarations:** 79  
**Rule/source references:** [Chief Justice Directive 1/2025 calendar record](PUBLIC_HOLIDAY_CALENDAR.md)

- def highCourtTermWindows2028To2036 (L1057)
- theorem high_court_term_windows_2028_to_2036_has_36_entries (L1095)
- theorem high_court_term_windows_2028_to_2036_dates_are_valid (L1098)
- def highCourtEasterRecesses2028To2036 (L1101)
- theorem high_court_easter_recess_catalogue_2028_to_2036_has_nine_entries (L1112)
- theorem high_court_easter_recess_dates_2028_to_2036_are_valid (L1115)
- def highCourtTermWindows2021To2036 (L1118)
- def highCourtEasterRecesses2021To2036 (L1121)
- theorem high_court_term_windows_2021_to_2036_has_64_entries (L1124)
- theorem high_court_easter_recess_catalogue_2021_to_2036_has_sixteen_entries (L1127)
- def highCourtTermStatus2021To2036 (L1130)
- theorem high_court_2028_january_17_starts_first_term (L1149)
- theorem high_court_2029_april_1_is_easter_recess (L1153)
- theorem high_court_2036_april_11_is_easter_recess (L1157)
- theorem high_court_2036_december_7_ends_fourth_term (L1161)
- def highCourtTermStatus2021To2027 (L1165)
- theorem high_court_2022_april_15_is_easter_recess (L1184)
- theorem high_court_2023_april_10_is_easter_recess (L1189)
- theorem high_court_2025_april_20_is_easter_recess (L1194)
- theorem high_court_2024_january_22_flags_published_term_recess_overlap (L1199)
- theorem high_court_2021_january_18_starts_first_term (L1204)
- theorem high_court_2023_december_4_starts_fourth_recess (L1209)
- theorem high_court_2024_april_1_is_easter_recess (L1214)
- theorem high_court_2025_december_10_is_fourth_recess (L1219)
- theorem high_court_2026_april_5_is_easter_recess (L1224)
- theorem high_court_2026_april_13_starts_second_term (L1229)
- theorem high_court_2027_march_29_is_easter_recess (L1234)
- theorem high_court_2027_april_12_starts_second_term (L1239)
- theorem high_court_2028_january_18_is_outside_published_window (L1244)
- theorem gregorian_easter_sunday_2027_is_28_march (L1248)
- theorem south_african_good_friday_2027_is_public_holiday (L1252)
- theorem south_african_family_day_2027_is_public_holiday (L1255)
- theorem south_african_goodwill_day_2027_observed_on_monday (L1258)
- theorem south_african_human_rights_day_2027_observed_on_monday (L1262)
- def southAfricanDatedCalendar (L1269)
- def southAfricanDeadlineCalendar (L1284)
- def countSouthAfricanDeadlineDays (L1294)
- def countSouthAfricanDeadlineDaysBackward (L1318)
- def resolveSouthAfricanDeadlineStart (L1340)
- inductive DeadlineExpiryAdjustment (L1357)
- def directCalendarDeadlineExpiry (L1365)
- def isSouthAfricanCourtDayDate (L1378)
- theorem local_government_election_day_2026_is_not_a_court_day (L1385)
- def adjustSouthAfricanDeadlineExpiry (L1389)
- def resolveSouthAfricanDeadlineExpiry (L1404)
- def southAfricanDeadlineSatisfiedBetween (L1436)
- theorem rule19_two_court_days_after_easter_trigger_are_counted (L1443)
- theorem rule19_easter_period_satisfies_two_court_day_requirement (L1448)
- theorem calendar_day_period_counts_weekend_and_holiday_dates (L1453)
- def exampleChristmasCalendarDayDeadline (L1461)
- theorem rule1_adjusts_saturday_expiry_to_next_court_day (L1466)
- theorem rule1_adjusts_sunday_expiry_past_observed_public_holiday (L1471)
- theorem deadline_without_rule1_adjustment_retains_calendar_expiry (L1476)
- theorem court_day_deadline_resolves_to_actual_date (L1481)
- theorem non_day_deadline_units_are_not_approximated_as_days (L1486)
- def exampleClearCalendarDeadline (L1497)
- def exampleClearCourtDeadline (L1504)
- theorem clear_calendar_days_exclude_both_interval_boundaries (L1511)
- theorem clear_calendar_days_include_weekends_unless_rule_excludes_them (L1516)
- theorem clear_court_days_exclude_weekends_and_public_holidays (L1521)
- theorem explicitly_excluded_weekday_is_not_counted (L1526)
- theorem declared_one_off_holiday_is_excluded_from_court_day_count (L1535)
- theorem invalid_trigger_date_has_no_deadline_expiry (L1541)
- theorem bounded_search_returns_none_when_period_cannot_fit (L1545)
- theorem bounded_rule1_adjustment_returns_none_when_no_court_day_found (L1549)
- theorem starts_after_trigger_flag_excludes_trigger_even_without_legacy_boundary_flag (L1553)
- theorem starts_after_trigger_flag_drives_calendar_expiry (L1562)
- theorem caller_excluded_date_disables_calendar_day_fast_path (L1571)
- theorem invalid_gregorian_month_is_rejected (L1580)
- theorem february_29_is_valid_only_in_leap_year (L1583)
- def exampleSouthAfricanEasterCalendar2026 (L1587)
- def termBoundaryCourtDate (L1593)
- theorem south_african_calendar_moves_good_friday_term_commencement_to_tuesday (L1611)
- theorem south_african_calendar_counts_good_friday_and_family_day_as_holidays (L1618)
- def exampleRule2CommencementCalendar (L1631)
- theorem rule2_commencement_moves_to_next_succeeding_court_day (L1642)
- theorem rule2_conclusion_moves_to_preceding_court_day (L1649)
- def exampleRule2PublicHolidayCalendar (L1656)
- theorem rule2_commencement_skips_public_holiday (L1669)

### lean/ProceduralFramework.lean — Express repeal provenance

**Declarations:** 11  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- structure RepealProvenance (L1683)
- def expressRepealProvenance (L1691)
- structure ReinstatementProvenance (L1711)
- def expressReinstatementProvenance (L1718)
- theorem express_reinstatement_provenance_has_one_entry (L1721)
- structure OmissionProvenance (L1724)
- def expressOmissionProvenance (L1732)
- theorem express_omission_provenance_has_two_entries (L1738)
- theorem express_repeal_provenance_has_four_entries (L1741)
- theorem rule57_repealed_subrules_are_12_and_16 (L1744)
- theorem rule7_repealed_provision_is_5b (L1749)

### lean/ProceduralFramework.lean — Version and amendment provenance

**Declarations:** 3  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure SourceVersion (L1755)
- def suppliedConsolidation (L1762)
- structure AmendmentRecord (L1768)

### lean/ProceduralFramework.lean — Dated amendment provenance — 2025 to 2026

**Declarations:** 2  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- def recentAmendments2025To2026 (L1781)
- theorem recent_amendment_provenance_has_twenty_three_entries (L1807)

### lean/ProceduralFramework.lean — Schedule identity and provenance

**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- inductive ScheduleId (L1813)
- structure ScheduleFormId (L1818)
- def firstScheduleForms (L1823)
- def secondScheduleForms (L1830)
- theorem first_schedule_forms_are_schedule_qualified (L1834)
- theorem second_schedule_forms_are_schedule_qualified (L1840)

### lean/ProceduralFramework.lean — Current First Schedule overlay effective 3 July 2026

**Declarations:** 2  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.

- def firstScheduleFormsEffective2026 (L1849)
- theorem first_schedule_effective_2026_has_thirty_six_forms (L1854)

### lean/ProceduralFramework.lean — Instrument-level amendment chronology

**Declarations:** 6  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)

- structure HistoricalAmendmentInstrument (L1868)
- def amendmentInstrumentChronology1965To2026 (L1876)
- def validHistoricalAmendmentInstrument (L2001)
- theorem amendment_instrument_chronology_has_123_records (L2007)
- theorem amendment_instrument_chronology_dates_are_valid (L2011)
- theorem amendment_instrument_chronology_includes_july_2026_rule54 (L2015)

### lean/RuleSpecificModels.lean — Rule 53 — 2026 decision-maker and record access

**Declarations:** 3  
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- inductive Rule53ReviewDecisionMaker2026 (L4422)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L4486)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L4497)

### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure

**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)

- inductive Rule53OppositionNoticeTrigger (L4771)
- structure Rule53ReviewProcedure2026 (L4816)
- def ValidRule53ReviewProcedure2026 (L4844)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L4870)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L4877)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L4886)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L4896)
- def rule53ApplicantAmendmentDeadlineSpecification (L4910)
- def rule53OppositionNoticeDeadlineSpecification (L4914)
- def rule53OppositionAffidavitDeadlineSpecification (L4918)
- def rule53ReplyAffidavitDeadlineSpecification (L4922)

### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions

**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53ApplicantAmendmentExpiry (L4926)
- def rule53OppositionNoticeExpiry (L4930)
- def rule53OppositionAffidavitExpiry (L4934)
- def rule53ReplyAffidavitExpiry (L4939)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L4991)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L4995)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L4999)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5003)

### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice

**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)

- structure Rule53ReviewNoticeScope2026 (L4734)
- def ValidRule53ReviewNoticeScope2026 (L4744)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L4753)

### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)

**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)

- inductive Rule6SetDownRoute2026 (L4779)
- structure Rule6SetDownProcedure2026 (L4786)
- def ValidRule6SetDownProcedure2026 (L4795)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L4903)

### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests

**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)

- def rule53DeadlineSatisfied (L4944)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L4951)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L4956)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L4961)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L4966)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L4971)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L4976)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L4981)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L4986)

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

**Declarations:** 3  
**Rule/source references:** [Rule 10, source line 1135](../Uniform-Rules-of-Court.md#L1135); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure PlaintiffJoinder (L134)
- def ValidPlaintiffJoinder (L139)
- theorem plaintiff_joinder_requires_common_substantial_question (L144)

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 3  
**Rule/source references:** [Rule 15, source line 1406](../Uniform-Rules-of-Court.md#L1406); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive PartyStatusEvent (L150)
- def StatusEventAloneTerminates (L157)
- theorem rule15_status_event_alone_does_not_terminate (L159)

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

**Declarations:** 20  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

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

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 13  
**Rule/source references:** [Rule 37, source line 2907](../Uniform-Rules-of-Court.md#L2907)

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

**Declarations:** 16  
**Rule/source references:** [Rule 8, source line 1061](../Uniform-Rules-of-Court.md#L1061)

- structure ProvisionalSentenceSummons (L1247)
- def ValidProvisionalSentenceSummons (L1256)
- structure ProvisionalSentenceDefence (L1265)
- def ValidProvisionalSentenceDefence (L1271)
- structure PrincipalCaseEntry (L1278)
- def MayEnterPrincipalCase (L1288)
- def ValidPrincipalCaseEntry (L1293)
- structure ProvisionalSentenceAdmission (L1304)
- def ValidProvisionalSentenceAdmission (L1310)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1316)
- structure ProvisionalSentenceSignatureEvidence (L1320)
- def ValidProvisionalSentenceSignatureEvidence (L1325)
- structure ProvisionalSentenceRefusal (L1331)
- def ValidProvisionalSentenceRefusal (L1339)
- structure ProvisionalSentenceRestitutionSecurity (L1346)
- def ValidProvisionalSentenceRestitutionSecurity (L1352)

### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions

**Declarations:** 2  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ActionConsolidation (L1360)
- def MayConsolidateActions (L1366)

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 2  
**Rule/source references:** [Rule 12, source line 1225](../Uniform-Rules-of-Court.md#L1225); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure InterventionApplication (L1372)
- def MayApplyToIntervene (L1377)

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 2  
**Rule/source references:** [Rule 13, source line 1233](../Uniform-Rules-of-Court.md#L1233); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ThirdPartyNotice (L1383)
- def ValidThirdPartyNotice (L1394)

### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations

**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- inductive LitigantEntity (L1403)
- structure EntityProceeding (L1409)
- def ValidEntityProceeding (L1413)
- structure PartnerParticularsRequest (L1416)
- def ValidPartnerParticularsResponse (L1421)

### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney

**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure AttorneyRepresentationNotice (L1427)
- def ValidAttorneyRepresentationNotice (L1432)
- structure AttorneyWithdrawal (L1437)
- def ValidAttorneyWithdrawal (L1444)

### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae

**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ConstitutionalIssueNotice (L1451)
- def ValidConstitutionalIssueNotice (L1458)
- structure AmicusConsentAdmission (L1465)
- def ValidAmicusConsentAdmission (L1472)
- structure AmicusApplicationWithoutConsent (L1477)
- def ValidAmicusApplicationWithoutConsent (L1484)

### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences

**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ApplicationNotice (L1498)
- def ValidRule30ApplicationNotice (L1502)
- structure Rule30HearingOutcome (L1505)
- def ValidRule30HearingOutcome (L1511)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1516)
- structure Rule30OrderCompliance (L1522)
- def ValidRule30OrderCompliance (L1528)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1532)
- structure Rule30ADefaultNotice (L1540)
- def ValidRule30ADefaultNotice (L1546)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1552)
- inductive Rule30ARelief (L1557)
- structure Rule30AApplicationOutcome (L1563)
- def ValidRule30AApplicationOutcome (L1570)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1575)

### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B

**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)

- inductive CourtFilingChannel (L1586)
- inductive EJusticeActivity (L1592)
- def eJusticeActivities (L1601)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1610)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1613)
- structure EJusticeCourtContext (L1616)
- def EJusticeAppliesByDefault (L1622)
- def ValidChannelForExistingCase (L1625)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1635)
- theorem ejustice_legacy_case_may_remain_conventional (L1645)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1655)
- structure EJusticeLegacyCaseTransition2026 (L1669)
- def ValidEJusticeLegacyCaseTransition2026 (L1674)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L1682)
- structure EJusticeServiceContext (L1693)
- def ValidEJusticeService (L1706)
- theorem registered_user_service_uses_ejustice_unless_exception (L1715)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L1723)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L1734)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L1745)
- structure Rule49LeaveApplication2026 (L1755)
- def ValidRule49LeaveApplication2026 (L1764)
- theorem rule49_leave_application_has_at_judgment_or_fifteen_day_route (L1773)
- structure Rule49ReasonsRequest2026 (L1785)
- def ValidRule49ReasonsRequest2026 (L1790)
- theorem rule49_reasons_request_due_within_ten_days (L1796)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable

**Declarations:** 22  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)

- structure Rule30ChallengeTimeline (L1812)
- def ValidRule30ChallengeTimeline (L1820)
- theorem rule30_challenge_requires_three_numeric_time_limits (L1829)
- def rule30CourtDayDeadlineSpecification (L1844)
- def rule30NoticeDeadlineSpecification (L1855)
- def rule30CurePeriodSpecification (L1859)
- def rule30ApplicationWindowSpecification (L1863)
- def rule30NoticeExpiry (L1867)
- def rule30CureExpiry (L1871)
- def rule30ApplicationExpiry (L1875)
- def gregorianDateOnOrBefore (L1880)
- def gregorianDateStrictlyAfter (L1885)
- structure Rule30ChallengeDates (L1890)
- def ValidRule30ChallengeDates (L1899)
- theorem rule30_notice_expiry_uses_ten_court_days (L1917)
- theorem rule30_cure_expiry_counts_ten_court_days (L1921)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L1925)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L1929)
- theorem rule30_date_timeline_rejects_late_notice (L1938)
- theorem rule30_date_timeline_rejects_application_after_window (L1947)
- theorem rule30_christmas_trigger_counts_ten_court_days (L1956)
- def ruleCourtDayDeadlineSpecification (L1964)

### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines

**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- def eJusticeContactUpdateDeadlineSpecification (L1981)
- def eJusticeRejectionNoticeDeadlineSpecification (L1991)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2001)
- def eJusticeContactUpdateExpiry (L2011)
- def eJusticeRejectionNoticeExpiry (L2015)
- def eJusticeCorrectedResubmissionExpiry (L2019)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2024)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2029)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2034)

### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates

**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)

- def isRule6SeasonalExclusionDate (L2044)
- def rule6SeasonalExclusionDatesBetween (L2048)
- def rule6SeasonalExclusionDatesForSearch (L2056)
- def rule6CourtDayDeadlineSpecification (L2063)
- def rule6NoticeToOpposeDeadlineSpecification (L2074)
- def rule6MinimumHearingNoticeSpecification (L2078)
- def rule6AnsweringAffidavitDeadlineSpecification (L2082)
- def rule6SetDownApplicationDeadlineSpecification (L2086)
- def rule6SetDownApplicationExpiry (L2090)
- def rule6ReplyingAffidavitDeadlineSpecification (L2095)
- def rule6SeasonalDeadlineExpiry (L2099)
- def rule6MinimumHearingDate (L2107)
- def rule6NoticeToOpposeExpiry (L2111)
- def rule6AnsweringAffidavitExpiry (L2114)
- def rule6ReplyingAffidavitExpiry (L2119)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2124)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2129)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2133)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2137)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2141)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2145)

### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines

**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)

- def rule17CombinedSummonsPleadingDeadlineSpecification (L2159)
- def rule17CombinedSummonsPleadingExpiry (L2163)
- def isRule26SeasonalExclusionDate (L2168)
- def rule26SeasonalExclusionDatesBetween (L2172)
- def rule26SeasonalExclusionDatesForSearch (L2180)
- def rule26BarNoticeDeadlineSpecification (L2187)
- def rule26BarNoticeExpiry (L2197)
- def rule35DiscoveryDeadlineSpecification (L2204)
- def rule35DiscoveryExpiry (L2208)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2212)
- def rule35AdditionalDocumentResponseExpiry (L2216)
- def rule43RespondentReplyDeadlineSpecification (L2221)
- def rule43RespondentReplyExpiry (L2225)
- def rule43HearingNoticeLeadTimeSpecification (L2230)
- def rule43HearingNoticeLatestDate (L2234)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2239)
- def rule58ClaimParticularsEarliestDate (L2243)
- def rule58CourtApplicationMinimumPeriodSpecification (L2248)
- def rule58CourtApplicationEarliestDate (L2252)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2257)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2261)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2266)
- theorem rule35_discovery_period_is_20_court_days (L2270)
- theorem rule35_additional_document_response_is_10_court_days (L2274)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2278)
- theorem rule43_hearing_requires_10_court_days_notice (L2282)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2286)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2290)

### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines

**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)

- def rule28ObjectionDeadlineSpecification (L2299)
- def rule28ObjectionExpiry (L2303)
- def rule28LeaveApplicationDeadlineSpecification (L2307)
- def rule28LeaveApplicationExpiry (L2311)
- def rule28UnopposedAmendmentDeadlineSpecification (L2316)
- def rule28UnopposedAmendmentExpiry (L2320)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2325)
- def rule28CourtAuthorisedAmendmentExpiry (L2329)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2334)
- def rule28ConsequentialAdjustmentExpiry (L2338)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2343)
- def rule29TrialSetDownNoticeExpiry (L2347)
- def rule34OfferAcceptanceDeadlineSpecification (L2352)
- def rule34OfferAcceptanceExpiry (L2356)
- def rule34PerformanceDeadlineSpecification (L2361)
- def rule34PerformanceExpiry (L2365)
- def rule34JudgmentApplicationNoticeSpecification (L2370)
- def rule34JudgmentApplicationEarliestDate (L2374)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2379)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2383)
- def rule37PlaintiffPretrialNoticeSpecification (L2388)
- def rule37PlaintiffPretrialNoticeExpiry (L2392)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2397)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2401)
- def rule37ConferenceLatestDateSpecification (L2406)
- def rule37ConferenceLatestDate (L2410)
- def rule37PretrialDocumentsLatestDateSpecification (L2415)
- def rule37PretrialDocumentsLatestDate (L2419)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2424)
- def rule38WitnessDocumentLodgementExpiry (L2428)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2433)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2437)
- def rule38ThingLocationResponseDeadlineSpecification (L2442)
- def rule38ThingLocationResponseExpiry (L2446)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2451)
- def rule38ThingInspectionNoticeExpiry (L2455)
- theorem rule28_objection_period_is_10_court_days (L2460)
- theorem rule28_leave_application_period_is_10_court_days (L2464)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2468)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2472)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2476)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2480)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2484)
- theorem rule34_performance_period_is_10_court_days (L2488)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2492)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2496)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2500)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2504)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2508)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2512)
- theorem rule38_document_lodgement_period_is_10_court_days (L2516)
- theorem rule38_document_availability_notice_is_5_court_days (L2520)
- theorem rule38_thing_location_response_is_10_court_days (L2524)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2528)

### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines

**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- def rule47SecurityFurnishingDeadlineSpecification (L2534)
- def rule47SecurityFurnishingExpiry (L2538)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2543)
- def rule48TaxationReviewNoticeExpiry (L2547)
- def rule48StatedCaseSupplyDeadlineSpecification (L2552)
- def rule48StatedCaseSupplyExpiry (L2556)
- def rule48PartySubmissionsDeadlineSpecification (L2561)
- def rule48PartySubmissionsExpiry (L2565)
- def rule48TaxingMasterReportDeadlineSpecification (L2570)
- def rule48TaxingMasterReportExpiry (L2574)
- def rule48FurtherSubmissionsDeadlineSpecification (L2579)
- def rule48FurtherSubmissionsExpiry (L2583)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2588)
- def rule49ACriminalAppealNoticeExpiry (L2592)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2597)
- def rule51CriminalAppealHearingNoticeLatestDate (L2601)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2606)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2610)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2614)
- theorem rule48_party_submissions_period_is_15_court_days (L2618)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2622)
- theorem rule48_further_submissions_period_is_10_court_days (L2626)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2630)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2634)

### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar

**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)

- def rule46ReservePriceStipulationDeadlineSpecification (L2644)
- def rule46ReservePriceStipulationExpiry (L2648)
- def rule46SaleAfterAttachmentMinimumSpecification (L2653)
- def rule46SaleEarliestDate (L2657)
- def rule46SalePublicationEarliestLeadTimeSpecification (L2662)
- def rule46SalePublicationLatestLeadTimeSpecification (L2666)
- def rule46SalePublicationEarliestDate (L2670)
- def rule46SalePublicationLatestDate (L2675)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L2680)
- def rule46SheriffNoticeToCreditorsLatestDate (L2684)
- def rule46ConditionsPreparationLeadTimeSpecification (L2689)
- def rule46ConditionsPreparationLatestDate (L2693)
- def rule46FurtherConditionsLeadTimeSpecification (L2698)
- def rule46FurtherConditionsLatestDate (L2702)
- def rule46ConditionsSettlementLeadTimeSpecification (L2707)
- def rule46ConditionsSettlementLatestDate (L2711)
- def rule46ConditionsInspectionLeadTimeSpecification (L2716)
- def rule46ConditionsInspectionStartDate (L2720)
- def rule46ConditionsServiceLeadTimeSpecification (L2725)
- def rule46ConditionsServiceLatestDate (L2729)
- def rule46ConditionsModificationLeadTimeSpecification (L2734)
- def rule46ConditionsModificationLatestDate (L2738)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L2743)
- def rule46ModificationApplicationNoticeExpiry (L2753)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L2758)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L2762)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L2766)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L2770)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L2774)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L2778)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L2782)
- theorem rule46_conditions_settled_20_court_days_before_sale (L2786)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L2790)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L2794)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L2798)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L2802)

### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines

**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)

- def rule36MedicalExaminationLeadTimeSpecification (L2809)
- def rule36MedicalExaminationEarliestDate (L2813)
- def rule36ExaminationObjectionDeadlineSpecification (L2818)
- def rule36ExaminationObjectionExpiry (L2822)
- def rule36MedicalRecordsDeadlineSpecification (L2827)
- def rule36MedicalRecordsExpiry (L2831)
- def rule36ReportExistenceNoticeDeadlineSpecification (L2836)
- def rule36ReportExistenceNoticeExpiry (L2840)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L2845)
- def rule36PlaintiffExpertNoticeExpiry (L2849)
- def rule36DefendantExpertNoticeDeadlineSpecification (L2854)
- def rule36DefendantExpertNoticeExpiry (L2858)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L2863)
- def rule36PlaintiffExpertSummaryExpiry (L2867)
- def rule36DefendantExpertSummaryDeadlineSpecification (L2872)
- def rule36DefendantExpertSummaryExpiry (L2876)
- def rule36JointExpertMinuteDeadlineSpecification (L2881)
- def rule36JointExpertMinuteExpiry (L2885)
- def rule36PlanNoticeDeadlineSpecification (L2890)
- def rule36PlanNoticeExpiry (L2894)
- def rule36PlanAdmissionDeadlineSpecification (L2899)
- def rule36PlanAdmissionExpiry (L2903)
- def rule41AMediationCompletionDeadlineSpecification (L2908)
- def rule41AMediationCompletionExpiry (L2912)
- def rule41AMediationJointMinuteDeadlineSpecification (L2917)
- def rule41AMediationJointMinuteExpiry (L2921)
- def rule41AExtensionNoticeDeadlineSpecification (L2926)
- def rule41AExtensionNoticeExpiry (L2930)
- def rule45MovableSaleMinimumPeriodSpecification (L2935)
- def rule45MovableSaleEarliestDate (L2939)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L2944)
- def rule45SheriffSaleNoticeLatestDate (L2948)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L2953)
- def rule45SheriffSecondSaleNoticeLatestDate (L2957)
- def rule46ARespondentOppositionDeadlineSpecification (L2962)
- def rule46ARespondentOppositionExpiry (L2966)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L2971)
- def rule46AEarliestHearingDate (L2975)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L2981)
- def rule57CuratorAndMasterNoticeLatestDate (L2985)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L2990)
- def rule68SheriffAccountTaxationRequestExpiry (L2994)
- def rule70TaxationInspectionPeriodSpecification (L2999)
- def rule70TaxationInspectionPeriodExpiry (L3003)
- def rule70TaxationObjectionDeadlineSpecification (L3011)
- def rule70TaxationObjectionExpiry (L3015)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3023)
- def rule70TaxationHearingNoticeLatestDate (L3027)
- structure Rule70TaxationDateContext (L3032)
- def rule70TaxationDatePermitted (L3040)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3046)
- theorem rule36_exam_objection_period_is_5_court_days (L3050)
- theorem rule36_medical_records_period_is_10_court_days (L3054)
- theorem rule36_report_notice_period_is_5_court_days (L3058)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3062)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3066)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3070)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3074)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3078)
- theorem rule36_plan_notice_period_is_60_court_days (L3082)
- theorem rule36_plan_admission_period_is_10_court_days (L3086)
- theorem rule41a_mediation_period_is_30_court_days (L3090)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3094)
- theorem rule41a_extension_notice_period_is_5_court_days (L3098)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3102)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3106)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3110)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3114)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3118)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3122)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3126)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3130)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3134)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3138)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3142)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3150)
- def rule36ExaminationReportDeadlineSpecification (L3162)
- def rule36ExaminationReportExpiry (L3172)
- def rule37BSetDownDeadlineSpecification (L3177)
- def rule37BSetDownExpiry (L3187)
- def rule37BRegistrarNoticeDeadlineSpecification (L3192)
- def rule37BRegistrarNoticeExpiry (L3202)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3207)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3211)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3215)
- theorem rule36_examination_report_period_is_two_calendar_months (L3219)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3223)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3227)
- def rule49AppellantSetDownDeadlineSpecification (L3231)
- def rule49RespondentSetDownDeadlineSpecification (L3235)
- def rule49AppellantSetDownExpiry (L3239)
- def rule49RespondentSetDownExpiry (L3244)
- structure Rule49SetDownDateTimeline (L3250)
- def ValidRule49SetDownDateTimeline (L3257)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3273)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3277)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3281)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3288)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3295)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3302)
- def rule49HearingNoticeLeadTimeSpecification (L3313)
- def rule49AppellantHeadsLeadTimeSpecification (L3317)
- def rule49RespondentHeadsLeadTimeSpecification (L3321)
- def rule49HearingNoticeLatestDate (L3325)
- def rule49AppellantHeadsLatestDate (L3330)
- def rule49RespondentHeadsLatestDate (L3335)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3340)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3344)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3348)
- def rule49LeaveApplicationDeadlineSpecification (L3352)
- def rule49LeaveExpiryFromOrder (L3356)
- def rule49LeaveExpiryFromReasons (L3360)
- structure Rule49LeaveApplicationDates (L3364)
- def ValidRule49LeaveApplicationDates (L3372)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3394)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3398)
- theorem rule49_leave_application_valid_on_order_deadline (L3402)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3410)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3418)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3426)

### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls

**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeDocumentUpload2026 (L3441)
- def ValidEJusticeDocumentUpload2026 (L3461)
- structure EJusticeHyperlinkUse (L3481)
- def ValidEJusticeHyperlinkUse (L3488)
- structure EJusticeTechnicalFailure (L3494)
- def ValidEJusticeTechnicalFailure (L3501)
- structure EJusticeFilingReceipt (L3506)
- def ValidEJusticeFilingReceipt (L3513)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3519)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3526)
- structure EJusticeRejectedDocument (L3533)
- def ValidEJusticeRejectedDocument (L3540)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3546)

### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls

**Declarations:** 44  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)

- structure Rule49SetDown2026 (L3560)
- def ValidRule49SetDown2026 (L3568)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3579)
- theorem rule49_appellant_setdown_application_within_60_days (L3585)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3591)
- structure Rule49AppealRecord2026 (L3599)
- def ValidRule49AppealRecord2026 (L3614)
- structure Rule49AppealHeads2026 (L3626)
- def ValidRule49AppealHeads2026 (L3638)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L3647)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L3654)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L3666)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L3680)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L3698)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L3707)
- structure Rule49RegistrarSetDown2026 (L3719)
- def ValidRule49RegistrarSetDown2026 (L3725)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L3731)
- structure Rule49LapseConfirmation2026 (L3740)
- def ValidRule49LapseConfirmation2026 (L3745)
- theorem rule49_confirmation_application_requires_lapse (L3753)
- structure Rule49Reinstatement2026 (L3759)
- def ValidRule49Reinstatement2026 (L3765)
- theorem rule49_reinstatement_requires_application_and_good_cause (L3772)
- inductive Rule49IntellectualPropertyAppealAct (L3784)
- inductive Rule49IntellectualPropertyAgentType (L3789)
- structure Rule49IntellectualPropertyAgentService (L3794)
- def ValidRule49IntellectualPropertyAgentService (L3800)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L3810)
- structure Rule49StatutoryAppealScope2026 (L3821)
- def ValidRule49StatutoryAppealScope2026 (L3828)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L3837)
- structure Rule49UrgentAppealDirection2026 (L3845)
- def ValidRule49UrgentAppealDirection2026 (L3851)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L3858)
- structure Rule49SpecialCaseAppeal2026 (L3872)
- def ValidRule49SpecialCaseAppeal2026 (L3880)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L3888)
- theorem rule49_court_may_require_whole_record_in_special_case (L3897)
- structure Rule49RecordOmissionAgreement2026 (L3906)
- def ValidRule49RecordOmissionAgreement2026 (L3916)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L3928)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L3938)
- theorem rule49_court_may_require_whole_record_after_omissions (L3945)

### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties

**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure EJusticeRegisteredUserDuties (L3957)
- def ValidEJusticeRegisteredUserDuties (L3964)
- structure EJusticeServiceDeskAssistance (L3971)
- def ValidEJusticeServiceDeskAssistance (L3981)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A

**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)

- inductive Rule4AServiceMethod2026 (L3996)
- structure Rule4ASubsequentService2026 (L4003)
- def ValidRule4ASubsequentService2026 (L4014)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4025)
- structure Rule6UrgentOrderReconsideration2026 (L4046)
- def ValidRule6UrgentOrderReconsideration2026 (L4055)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4061)
- structure Rule37DocumentPreparationAllocation2026 (L4070)
- def ValidRule37DocumentPreparationAllocation2026 (L4076)
- inductive Rule37AConferenceMethod2026 (L4083)
- structure Rule37ACaseManagementConference2026 (L4088)
- def ValidRule37ACaseManagementConference2026 (L4099)

### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62

**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)

- structure Rule49ACriminalAppealNotice2026 (L4114)
- def ValidRule49ACriminalAppealNotice2026 (L4124)
- structure Rule49ACriminalRecord2026 (L4136)
- def ValidRule49ACriminalRecord2026 (L4150)
- structure Rule50AppealSetDown2026 (L4161)
- def ValidRule50AppealSetDown2026 (L4178)
- theorem rule50_appellant_setdown_application_within_40_days (L4201)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4209)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4219)
- def rule50AppellantSetDownDeadlineSpecification (L4229)
- def rule50RespondentSetDownDeadlineSpecification (L4233)
- def rule50AppellantSetDownExpiry (L4237)
- def rule50RespondentSetDownExpiry (L4241)
- structure Rule50SetDownDateTimeline (L4245)
- def ValidRule50SetDownDateTimeline (L4255)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4274)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4278)
- theorem rule50_appellant_may_apply_on_day_forty (L4282)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4292)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4302)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4312)
- theorem rule50_respondent_may_apply_on_day_sixty (L4322)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4332)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4342)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4346)
- inductive Rule51ServiceChannel2026 (L4350)
- structure Rule51NoticeService2026 (L4357)
- def ValidRule51NoticeService2026 (L4364)
- structure Rule51IncarceratedAppellantNotice2026 (L4373)
- def ValidRule51IncarceratedAppellantNotice2026 (L4380)
- structure Rule52ReservedQuestionRecord2026 (L4389)
- def ValidRule52ReservedQuestionRecord2026 (L4403)
- structure Rule53ReviewRecordAccess2026 (L4431)
- def ValidRule53ReviewRecordAccess2026 (L4456)
- def rule53RecordDispatchDeadlineSpecification (L4685)
- def rule53RecordDispatchExpiry (L4689)
- structure Rule53RecordDispatchDates (L4693)
- def ValidRule53RecordDispatchDates (L4700)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L4708)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L4712)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L4719)
- structure Rule62CourtFileAndBundle2026 (L5007)
- def ValidRule62CourtFileAndBundle2026 (L5028)
- structure EJusticeTrialExhibit2026 (L5052)
- def ValidEJusticeTrialExhibit2026 (L5059)
- structure EJusticeSystemScope2026 (L5067)
- def ValidEJusticeSystemScope2026 (L5076)
- structure EJusticeRegisteredUserReceipt2026 (L5082)
- def ValidEJusticeRegisteredUserReceipt2026 (L5092)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5103)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5110)
- theorem ejustice_registered_email_service_is_deemed_service (L5116)
- structure EJusticeAdjudication2026 (L5124)
- def ValidEJusticeAdjudication2026 (L5129)

### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B

**Declarations:** 23  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

- structure Rule49AppealSecurityApplication2026 (L5138)
- def ValidRule49AppealSecurityApplication2026 (L5145)
- theorem rule49_security_requires_good_cause_application (L5155)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5163)
- inductive Rule54IndictmentIssuer2026 (L5172)
- structure Rule54IndictmentProcess2026 (L5178)
- def ValidRule54IndictmentProcess2026 (L5190)
- inductive Rule54SubpoenaIssuer2026 (L5205)
- inductive Rule54SubpoenaServiceMethod2026 (L5211)
- inductive Rule54AgreedCopyTransmission2026 (L5219)
- structure Rule54CriminalSubpoena2026 (L5228)
- def Rule54ServiceMethodConditions2026 (L5260)
- def ValidRule54CriminalSubpoena2026 (L5270)
- theorem rule54_substituted_service_requires_qualified_recipient (L5300)
- theorem rule54_affixing_requires_closed_premises (L5311)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5323)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L5334)
- structure Rule54ChangeOfTrialPlace2026 (L5345)
- def ValidRule54ChangeOfTrialPlace2026 (L5351)
- structure Rule54CommittedForSentence2026 (L5359)
- def ValidRule54CommittedForSentence2026 (L5364)
- structure Rule54UnpaidContemptFineWarrant2026 (L5369)
- def ValidRule54UnpaidContemptFineWarrant2026 (L5376)

### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504

**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure ClassActionDefinition2025 (L5389)
- def ValidClassActionDefinition2025 (L5396)

### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices

**Declarations:** 2  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)

- structure Rule41AMediationElectionNotice2025 (L5409)
- def ValidRule41AMediationElectionNotice2025 (L5424)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L11244)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L11254)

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

**Declarations:** 2  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)

- structure SecurityForCostsDemand (L1119)
- def MayApplyForSecurityOrder (L1126)

### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation

**Declarations:** 15  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)

- structure SwornTranslatorAdmission (L1227)
- def ValidSwornTranslatorAdmission (L1233)
- structure ForeignLanguageDocument (L1238)
- def ValidForeignDocumentTranslation (L1245)
- structure CourtInterpreter (L1251)
- def ValidCourtInterpretation (L1256)

- structure Rule59TranslatorAdmissionAndRegistration (L1263)
- def Rule59AdmissionAndRegistrationCompliant (L1276)
- structure Rule60CertifiedTranslationEffect (L1289)
- def Rule60CertifiedTranslationEffectCompliant (L1300)
- structure Rule61InterpreterSafeguardsAndCosts (L1309)
- def Rule61InterpreterAndCostsCompliant (L1325)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L1342)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L1349)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L1357)

### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents

**Declarations:** 5  
**Rule/source references:** [Rule 62, source line 5811](../Uniform-Rules-of-Court.md#L5811)

- structure HearingBundlePreparation (L1366)
- def ValidHearingBundle (L1374)

- structure Rule62FilingAndInspection (L1442)
- def Rule62FilingAndInspectionCompliant (L1461)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L1521)

### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents

**Declarations:** 5  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)

- inductive ForeignAuthenticationRoute (L1383)
- def SufficientForeignAuthentication (L1394)

- structure Rule63ForeignDocumentExceptions (L1477)
- def Rule63ForeignDocumentExceptionsCompliant (L1488)
- theorem rule63_no_seal_requires_officer_certificate (L1527)

### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents

**Declarations:** 2  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)

- structure DocumentDestruction (L1407)
- def RegistrarMayDestroyDocuments (L1413)

### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners

**Declarations:** 5  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)

- structure ForeignCommissioner (L1420)
- def CommissionerEligibleForOtherDivisionEnrolment (L1424)

- structure Rule65CommissionerAppointmentAndNotice (L1500)
- def Rule65CommissionerAppointmentCompliant (L1509)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L1536)

### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs

**Declarations:** 2  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)

- structure ExecutionWrit (L1430)
- def WritRemainsExecutable (L1435)

### lean/TrialAndRemedialModels.lean — Rule 67A — costs

**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)

- structure CostsAssessment (L1585)
- def ValidCostsAssessment (L1591)

### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants

**Declarations:** 2  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)

- structure IndigentLitigantApplication (L1599)
- def ValidIndigentLitigantApplication (L1608)

### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption

**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)

- structure LegalAidSecurityPosition (L1618)
- def ExemptFromOpposingPartySecurity (L1622)

### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records

**Declarations:** 2  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)

- structure CriminalRecordArchivalTransfer (L1627)
- def RequiredCriminalRecordTransfer (L1632)

### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation

**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)

- structure LegacyRuleDisposition (L1638)
- def ValidRule71Disposition (L1642)

### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 8  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257)

- structure TrialSubpoena (L1649)
- def ValidTrialSubpoena (L1654)
- structure DocumentProductionSubpoena (L1658)
- def ValidDocumentProduction (L1670)
- structure AffidavitEvidenceException (L1679)
- def AffidavitEvidencePermitted (L1684)
- structure AudiovisualEvidenceApplication (L1688)
- def ValidAudiovisualEvidenceApplication (L1696)

### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management

**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)

- structure JudicialCaseManagementDesignation (L1706)
- def SubjectToJudicialCaseManagement (L1711)
- structure TrialReadinessCertification (L1717)
- def ValidTrialReadinessCertification (L1725)
- structure CaseManagementConferencePreparation (L1734)
- def ValidCaseManagementConferencePreparation (L1741)
- structure CaseManagementJudicialSeparation (L1749)
- def ValidCaseManagementJudicialSeparation (L1753)
- structure CaseManagementComplianceLetter (L1759)
- def ValidCaseManagementComplianceLetter (L1766)
- def TrialMayProceedInJudiciallyManagedCase (L1774)
- structure CaseManagementDiscoveryDirection (L1778)
- def ValidCaseManagementDiscoveryDirection (L1782)
- structure CaseManagementConferenceNotice (L1787)
- def ValidCaseManagementConferenceNotice (L1794)
- structure CaseManagementConferenceMinute (L1802)
- def ValidCaseManagementConferenceMinute (L1810)
- structure CaseManagementDetailedIssuesStatement (L1819)
- def ValidCaseManagementDetailedIssuesStatement (L1824)
- structure CaseManagementPreTrialMeetingAgenda (L1829)
- def ValidCaseManagementPreTrialMeetingAgenda (L1841)
- structure CaseManagementConferenceJudgeEngagement (L1854)
- def ValidCaseManagementConferenceJudgeEngagement (L1861)
- structure CaseManagementConferenceDecision (L1869)
- def ValidCaseManagementConferenceDecision (L1884)
- structure CaseManagementRecordForTrial (L1894)
- def ValidCaseManagementRecordForTrial (L1902)
- structure CaseManagementFailureCosts (L1910)
- def ValidCaseManagementFailureCosts (L1914)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L1918)

### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court

**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- structure HighCourtAppealLeave (L1924)
- def ValidHighCourtAppealLeave (L1930)
- structure HighCourtAppealNotice (L1935)
- def ValidHighCourtAppealNotice (L1942)
- structure HighCourtAppealSetDown (L1948)
- def ValidHighCourtAppealSetDown (L1957)

### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026

**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)

- inductive Rule49SecurityForum (L1975)
- structure Rule49AppealSecurity (L1980)
- def ValidRule49AppealSecurity (L1988)
- theorem rule49_security_is_not_automatic (L1994)
- theorem rule49_security_requires_good_cause (L2001)
- theorem rule49_registrar_fixes_ordered_security_amount (L2008)
- structure Rule49RecordSecurityInteraction (L2018)
- def ValidRule49RecordSecurityInteraction (L2024)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L2031)

### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts

**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)

- structure MagistratesCriminalAppealNotice (L2050)
- def ValidMagistratesCriminalAppealNotice (L2055)

### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal

**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)

- structure SupremeCourtCriminalAppealRecord (L2062)
- def ValidSupremeCourtCriminalAppealRecord (L2069)

### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader

**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)

- structure InterpleaderNotice (L2079)
- def ValidInterpleaderNotice (L2089)
- inductive Rule58SubjectMatter (L1134)
- structure Rule58StakeSecurity (L1140)
- def Rule58StakeSecurityCompliant (L1152)
- structure Rule58ClaimantResponse (L1166)
- def Rule58ClaimantResponseCompliant (L1176)
- structure Rule58CourtDirections (L1185)
- def Rule58CourtDirectionsCompliant (L1194)
- structure Rule58ActionStay (L1200)
- def Rule58ActionStayCompliant (L1205)
- theorem rule58_money_stake_must_be_paid_to_registrar (L1210)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L1217)

### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)

- structure LawValidityChallenge (L2101)
- def ValidLawChallengeJoinder (L2105)
- structure RulesBoardChallenge (L2109)
- def ValidRulesBoardChallenge (L2114)

### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables

**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)

- structure ExecutionWritIssue (L2121)
- def ValidExecutionWritIssue (L2126)
- def CostsMayBeIncludedInExecutionProcess (L2129)
- structure MovableAttachment (L2133)
- def ValidMovableAttachment (L2143)
- structure MovableExecutionSale (L2150)
- def ValidMovableExecutionSale (L2159)

### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court

**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)

- structure CriminalFullCourtAppeal (L2170)
- def ValidCriminalFullCourtAppeal (L2181)

### lean/TrialAndRemedialModels.lean — Rule 67 — court fees

**Declarations:** 4  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)

- inductive Rule67FeeItem (L2195)
- def rule67FeeCents (L2202)
- theorem rule67_certificate_fee_is_two_rand (L2206)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L2209)

### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions

**Declarations:** 4  
**Rule/source references:** [Rule 54, source line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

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

- def rule6FiveCourtDayDeadlineSpecification (L9668)
- def rule6NoAnswerSetDownApplicationExpiry (L9672)
- def rule6AfterReplySetDownApplicationExpiry (L9677)
- def rule6NoReplySetDownApplicationExpiry (L9682)
- def rule6QuestionOfLawSetDownApplicationExpiry (L9687)
- def rule6AllocatedDateNoticeExpiry (L9692)
- def rule6FiveDayDeadlineSatisfied (L9697)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L9704)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L9709)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L9714)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L9719)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L9724)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L9729)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L9734)
- theorem rule6_after_reply_accepts_fifth_court_day (L9739)
- theorem rule6_after_reply_rejects_sixth_court_day (L9744)
- theorem rule6_no_reply_accepts_fifth_court_day (L9749)
- theorem rule6_no_reply_rejects_sixth_court_day (L9754)
- theorem rule6_question_of_law_accepts_fifth_court_day (L9759)
- theorem rule6_question_of_law_rejects_sixth_court_day (L9764)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L9769)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L9774)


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

- structure Rule2CourtSittings (L9797)
- def ValidRule2CourtSittings (L9824)
- theorem rule2_terms_notice_requires_publication_and_posting (L9849)
- theorem rule2_non_court_start_moves_to_next_court_day (L9857)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L9865)
- theorem rule2_recess_preserves_minimum_judicial_availability (L9873)
- theorem rule2_other_time_direction_requires_threshold (L9885)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L9893)
- def Rule2MayDirectAtOtherTime (L9907)
- def Rule2MayDirectAtOtherTimeDuringRecess (L9912)
- def Rule2MayDirectAtOtherPlace (L9916)
- theorem rule2_other_time_threshold_confers_discretionary_power (L9922)
- theorem rule2_directed_business_requires_sitting_and_discharge (L9927)
- theorem rule2_recess_is_within_alternative_time_discretion (L9936)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L9943)
- def rule2AllConditionsWitness (L9953)
- theorem rule2_all_conditions_positive_witness_is_valid (L9977)
- def rule2AdjustedTermBoundaryWitness (L9983)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L9990)
- def rule2StartWithoutForwardAdjustmentWitness (L9994)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L9998)
- def rule2EndWithoutBackwardAdjustmentWitness (L10003)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L10007)
- def rule2RecessWithoutJudgeAvailabilityWitness (L10012)
- theorem rule2_rejects_recess_without_available_judge (L10016)
- def rule2OtherTimeWithoutThresholdWitness (L10021)
- theorem rule2_rejects_other_time_direction_without_threshold (L10025)
- def rule2OtherPlaceWithoutSection6_7Witness (L10030)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L10034)
- def rule2NonRecessIntervalWitness (L10039)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L10043)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5450)
- inductive Rule3Transaction (L5457)
- structure Rule3RegistryAccess (L5464)
- def Rule3OrdinaryOfficeHours (L5471)
- def Rule3RestrictedFilingHours (L5475)
- def Rule3IsRestrictedTransaction (L5479)
- def Rule3OrdinarilyOpen (L5482)
- def Rule3MayAcceptAtAnyTime (L5489)
- def Rule3MustAcceptByJudicialDirection (L5492)
- def Rule3PermittedAccess (L5495)
- theorem rule3_saturday_is_not_ordinary_office_day (L5498)
- theorem rule3_sunday_is_not_ordinary_office_day (L5503)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5508)
- theorem rule3_process_filing_closes_at_15h (L5513)
- theorem rule3_judicial_direction_requires_acceptance (L5524)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5529)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5536)
- def Rule5InstitutingServicePermitted (L5541)
- structure Rule5LeaveApplication (L5545)
- def Rule5ValidLeaveApplication (L5554)
- structure Rule5LeaveOrder (L5561)
- def Rule5ValidPublicationOrder (L5569)
- structure Rule5NonInstitutingDocumentRequest (L5575)
- def Rule5ValidNonInstitutingLeaveRoute (L5583)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5590)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5599)
- theorem rule5_publication_requires_form1_approval_and_signature (L5606)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5614)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5626)
- def Rule10ACompliantChallenge (L5634)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5642)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5648)

**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 10  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5658)
- def Rule15ProceedingsContinue (L5672)
- def Rule15ValidAdditionOrSubstitution (L5675)
- structure Rule15RepresentativeSuccession (L5684)
- def Rule15ValidRepresentativeSuccession (L5690)
- structure Rule15ReviewOfSubstitution (L5696)
- def Rule15TimelyReviewApplication (L5702)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L5705)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L5710)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L5716)

**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with substitution, notice recipients, post-hearing leave, sheriff service, document-copy requirements, representative succession and the 20-day review period. It does not resolve disputed cause-extinguishment or remedial discretion.

### lean/RuleSpecificModels.lean — Rule 4 — service

**Declarations:** 27  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).

- inductive Rule4ServiceMethod (L5733)
- structure Rule4ServiceFacts (L5751)
- def Rule4ValidServiceMethod (L5772)
- theorem rule4_residence_service_requires_adult_in_charge (L5805)
- theorem rule4_employment_service_requires_adult_in_authority (L5812)
- theorem rule4_domicilium_left_only_when_no_person_present (L5819)
- theorem rule4_company_affixing_requires_no_willing_employee (L5826)
- theorem rule4_written_agent_requires_written_authority (L5833)
- theorem rule4_joint_representatives_each_must_be_served (L5840)
- inductive Rule4ServiceDocumentKind (L5847)
- inductive Rule4Day (L5854)
- structure Rule4ServiceTiming (L5859)
- def Rule4SundayServicePermitted (L5865)
- def Rule4TimingCompliant (L5870)
- theorem rule4_sunday_civil_process_requires_direction (L5874)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L5885)
- structure Rule4ExplanationAndReturn (L5891)
- def Rule4ExplanationDutySatisfied (L5895)
- theorem rule4_service_requires_explanation_and_record (L5899)
- structure Rule4AlternativeDirections (L5905)
- def Rule4AlternativeDirectionValid (L5912)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L5919)
- inductive Rule4ServiceProof (L5925)
- structure Rule4ProofFacts (L5931)
- def Rule4ProofOfServiceValid (L5939)
- theorem rule4_sheriff_service_proved_by_return (L5947)
- theorem rule4_non_sheriff_service_requires_affidavit (L5954)

**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.

### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 18  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).

- structure Rule8ProvisionalSentenceSummons (L5965)
- def Rule8ValidSummons (L5973)
- theorem rule8_summons_requires_at_least_ten_days (L5981)
- structure Rule8SetDownAndDefence (L5986)
- def Rule8SetDownCompliant (L5997)
- def Rule8CourtMayHearOralEvidence (L6000)
- def Rule8ValidDisputeAffidavit (L6003)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6008)
- structure Rule8AdmissionForFinalJudgment (L6014)
- def Rule8AdmissionSupportsFinalJudgment (L6021)
- structure Rule8RefusalAndSecurity (L6029)
- def Rule8SecurityCompliant (L6039)
- def Rule8MayEnterPrincipalCase (L6045)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6049)
- structure Rule8PrincipalCaseNotice (L6055)
- def Rule8PrincipalCaseCompliance (L6064)
- def Rule8DefaultConsequence (L6069)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6073)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.

### lean/RuleSpecificModels.lean — Rule 10 — joinder

**Declarations:** 7  
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191).

- structure Rule10JoinderFacts (L6084)
- def Rule10ValidPlaintiffJoinder (L6093)
- def Rule10ValidDefendantJoinder (L6097)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6101)
- def Rule10SeparateTrialsAreDiscretionary (L6104)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6107)
- theorem rule10_defendant_joinder_requires_common_question (L6113)

**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 12  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).

- inductive Rule17ClaimType (L6120)
- inductive Rule17SummonsForm (L6125)
- def Rule17RequiredSummonsForm (L6130)
- structure Rule17SummonsParticulars (L6135)
- def Rule17SummonsFormCompliant (L6141)
- theorem rule17_liquidated_demand_uses_form9 (L6147)
- theorem rule17_other_claim_uses_form10_with_particulars (L6155)
- structure Rule17SummonsAddressFacts (L6169)
- def Rule17SummonsAddressCompliant (L6184)
- structure Rule17ElectronicServiceElection (L6196)
- def Rule17ElectronicExchangePermitted (L6205)
- theorem rule17_alternative_service_election_requires_specified_method (L6212)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(4) party identity particulars and all summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).

- structure Rule18PleadingFacts (L6220)
- def Rule18SignatureCompliant (L6264)
- def Rule18GeneralPleadingCompliant (L6270)
- def Rule18ContractParticularsCompliant (L6281)
- def Rule18DivorceParticularsCompliant (L6286)
- def Rule18DamagesParticularsCompliant (L6292)
- def Rule18ImpliedTermCircumstancesRequired (L6305)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6307)
- def Rule18NonComplianceIsIrregularStep (L6311)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6317)
- theorem rule18_written_contract_requires_copy (L6323)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6330)
- theorem rule18_death_claim_requires_birth_dates (L6342)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6348)

**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, contract/divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Full clause-level validation and Gazette proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 6  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).

- structure Rule11ConsolidationApplication (L6360)
- def Rule11CourtMayDirectFurtherProcedure (L6371)
- def Rule11CourtMayGiveSingleJudgment (L6374)
- def Rule11ValidConsolidation (L6377)
- theorem rule11_consolidation_requires_notice_and_party_application (L6385)
- theorem rule11_consolidated_actions_proceed_as_one (L6390)

**Proof boundary:** models party application, notice to interested parties, convenience threshold and consolidated-action/Rule 10 consequences. Court discretion over further procedure, costs and a single judgment is not exhaustive.

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 5  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).

- structure Rule12InterventionApplication (L6401)
- def Rule12InterventionEligible (L6409)
- def Rule12CourtMayGrantIntervention (L6413)
- def Rule12AncillaryOrders (L6416)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L6419)

**Proof boundary:** supplements eligibility/notice with the any-stage application and court leave, further-procedure and costs powers. The full remedial discretion remains open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 9  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).

- structure Rule13ThirdPartyProcedure (L6427)
- def Rule13SubstantiveGround (L6453)
- def Rule13ServiceAndTimingCompliant (L6457)
- def Rule13DefendedThirdPartyCompliant (L6465)
- def Rule13PartyStatusCompliant (L6470)
- def Rule13ExistingPartyNoticeCompliant (L6473)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L6477)
- theorem rule13_after_close_requires_court_leave (L6484)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L6493)

**Proof boundary:** captures grounds, Form 7, sheriff service, copies, registrar/party notice, leave after close, defended notices and party status. Full pleading rights, cross-claims, role allocation and separation of issues remain incomplete.

### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).

- inductive Rule14EntityKind (L6503)
- structure Rule14EntityProceedingFacts (L6509)
- def Rule14EntityMaySueOrBeSued (L6537)
- def Rule14PartnerParticularsCompliant (L6540)
- def Rule14PartnerNamingCompliant (L6547)
- def Rule14DeemedPartyCompliant (L6552)
- def Rule14StatusDisputeRoute (L6555)
- def Rule14AssociationParticularsCompliant (L6558)
- def Rule14PartnerExecutionSequence (L6564)
- def Rule14DissolutionContinuation (L6569)
- theorem rule14_partner_particulars_due_within_ten_days (L6573)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L6581)
- theorem rule14_dissolution_does_not_terminate_proceedings (L6589)

**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).

- structure Rule20DeclarationDuty (L6601)
- def Rule20DeclarationRequired (L6614)
- def Rule20DeclarationCompliant (L6618)
- theorem rule20_declaration_due_within_fifteen_days (L6626)
- structure Rule21FurtherParticulars (L6632)
- def Rule21RequestPermitted (L6645)
- def Rule21ReplyCompliant (L6649)
- def Rule21CourtApplicationAvailable (L6654)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L6658)
- theorem rule21_reply_due_within_ten_days (L6664)
- structure Rule22PleaFacts (L6670)
- def Rule22PleaDue (L6687)
- def Rule22PleaContentCompliant (L6693)
- def Rule22ReconventionPostponement (L6701)
- def Rule22UnansweredAllegationsDeemedAdmitted (L6705)
- theorem rule22_plea_requires_material_facts_and_responses (L6708)
- structure Rule23ExceptionOrStrikeOut (L6715)
- def Rule23ExceptionGround (L6732)
- def Rule23VaguenessNoticeCompliant (L6735)
- def Rule23ExceptionTimingCompliant (L6740)
- def Rule23ExceptionCompliant (L6746)
- def Rule23StrikeOutCompliant (L6751)
- theorem rule23_vague_exception_requires_prior_opportunity (L6759)
- theorem rule23_strike_out_requires_prejudice (L6766)
- structure Rule24ReconventionClaim (L6771)
- def Rule24DeliveryPermitted (L6783)
- def Rule24ReconventionCompliant (L6787)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L6794)
- theorem rule24_joining_other_persons_requires_leave (L6799)
- structure Rule25ReplicationSequence (L6805)
- def Rule25InitialResponseCompliant (L6819)
- def Rule25FurtherPleadingCompliant (L6825)
- def Rule25BareJoinderNeedsNoReplication (L6832)
- def Rule25IssueJoinedAndPleadingsClosed (L6835)
- theorem rule25_bare_joinder_does_not_require_replication (L6838)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L6844)

**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.

### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity

**Declarations:** 30  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130)

- structure Rule26BarFacts (L6854)
- def Rule26AutomaticBar (L6865)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L6876)
- theorem rule26_other_pleading_requires_notice_before_bar (L6884)
- structure Rule27ExtensionApplication (L6893)
- def Rule27TimeReliefPermitted (L6906)
- def Rule27LateExtensionPermitted (L6909)
- def Rule27CondonationPermitted (L6912)
- def Rule27RuleNisiRevivalPermitted (L6915)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L6919)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L6924)
- structure Rule28AmendmentProcedure (L6929)
- def Rule28NoticeCompliant (L6947)
- def Rule28ObjectionCompliant (L6951)
- def Rule28UnopposedAmendmentPermitted (L6957)
- def Rule28CourtAuthorisedAmendmentCompliant (L6961)
- def Rule28ConsequentialAdjustmentCompliant (L6966)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L6970)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L6976)
- structure Rule29PleadingsClosureFacts (L6982)
- def Rule29PleadingsClosed (L6996)
- def Rule29TrialNoticeCompliant (L7003)
- def Rule29WrittenAgreementClosureCompliant (L7010)
- theorem rule29_written_closure_agreement_must_be_filed (L7015)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L7021)
- structure Rule30IrregularProceedingRemedy (L7029)
- def Rule30ApplicationAdmissible (L7044)
- def Rule30CourtRemedy (L7053)
- def Rule30FurtherStepProhibited (L7057)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L7062)

**Proof boundary:** models automatic bar for replication/subsequent pleadings and notice-based bar for other pleadings; good-cause time relief/condonation and rule nisi revival; amendment notice, objection and unopposed/court-authorised routes; pleadings-closure triggers and trial-date notice; and Rule 30 irregular-step gateways and remedies. The model still needs complete seasonal-calendar integration for every affected deadline, costs, all remedial alternatives and full exception/countermodel tests.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers

**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)

- structure Rule31ConfessionFacts (L7074)
- def Rule31ConfessionPermitted (L7083)
- def Rule31ConfessionJudgmentApplication (L7089)
- theorem rule31_confession_requires_personal_signature_and_independent_verification (L7094)
- structure Rule31DefaultJudgmentFacts (L7101)
- def Rule31NonLiquidatedDefaultRoute (L7114)
- def Rule31DefaultHearingNoticeCompliant (L7120)
- def Rule31RescissionWithinTwentyDays (L7124)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L7128)
- theorem rule31_default_rescission_window_is_twenty_days (L7134)
- structure Rule31RegistrarDefaultJudgment (L7139)
- def Rule31RegistrarRouteCompliant (L7152)
- def Rule31RegistrarReconsiderationCompliant (L7160)
- structure Rule31PaidJudgmentRescission (L7166)
- def Rule31PaidRescissionCompliant (L7176)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L7183)
- inductive Rule32EligibleClaim (L7191)
- structure Rule32SummaryJudgmentApplication (L7198)
- def Rule32ApplicationCompliant (L7210)
- structure Rule32DefenceToSummaryJudgment (L7221)
- def Rule32DefenceEstablished (L7230)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L7239)
- theorem rule32_bona_fide_defence_requires_full_particulars (L7245)
- structure Rule33SpecialCase (L7257)
- def Rule33SpecialCaseCompliant (L7271)
- structure Rule33SeparateQuestion (L7280)
- def Rule33SeparateQuestionPermitted (L7289)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L7293)
- structure Rule34OfferOrTender (L7301)
- def Rule34OfferValid (L7323)
- def Rule34AcceptanceTimelyOrAuthorised (L7333)
- def Rule34DefaultEnforcementAvailable (L7338)
- def Rule34WithoutPrejudiceConfidentiality (L7343)
- def Rule34CostsReconsiderationWindow (L7347)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L7351)
- theorem rule34_default_enforcement_requires_five_day_notice (L7361)

**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 34A — interim payments

**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)

- structure Rule34AInterimPaymentFacts (L7372)
- def Rule34AApplicationPermitted (L7393)
- def Rule34AApplicationEvidenceCompliant (L7399)
- def Rule34AInterimPaymentOrderPermitted (L7403)
- def Rule34AConfidentialityAndWithdrawal (L7411)
- def Rule34AFinalAdjustmentPermitted (L7415)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L7418)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L7423)
- theorem rule34a_withdrawal_requires_court_consent (L7430)

**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.

### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony

**Declarations:** 16  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).

- structure Rule36MedicalExaminationNotice (L7440)
- def Rule36MedicalNoticeCompliant (L7452)
- structure Rule36MedicalExaminationObjection (L7460)
- def Rule36ObjectionCompliant (L7471)
- def Rule36SilenceMeansAgreement (L7478)
- def Rule36DisputeMayGoToJudge (L7481)
- structure Rule36MedicalReportDuty (L7484)
- def Rule36ReportCompliant (L7494)
- def Rule36MedicalRecordsCompliant (L7501)
- structure Rule36ExpertNoticeAndSummary (L7504)
- def Rule36ExpertDisclosureCompliant (L7519)
- def Rule36JointExpertMinuteCompliant (L7530)
- structure Rule36PlanOrPhotographAdmissionSequence (L7534)
- def Rule36PlanOrPhotographAdmissionEffect (L7542)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L7547)
- theorem rule36_expert_notice_deadlines_differ_by_party (L7553)

**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.

### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference

**Declarations:** 8  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).

- structure Rule37PreTrialSequence (L7566)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L7587)
- def Rule37ConferenceNoticeCompliant (L7591)
- def Rule37ConferencePreparationCompliant (L7596)
- def Rule37JudicialConferenceCompliant (L7603)
- def Rule37CostsAndDeviationPowers (L7607)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L7613)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L7621)

**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs and deviation powers. The complete minutes catalogue, every direction, fee exceptions and integration with Rule 37A remain open.

### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial

**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).

- structure Rule38WitnessSubpoena (L7630)
- def Rule38WitnessSubpoenaCompliant (L7647)
- def Rule38DocumentProductionCompliant (L7651)
- def Rule38ThingProductionCompliant (L7659)
- structure Rule38AffidavitEvidence (L7667)
- def Rule38AffidavitEvidencePermitted (L7674)
- structure Rule38CommissionEvidence (L7678)
- def Rule38CommissionOrderPermitted (L7688)
- def Rule38CommissionRecordCompliant (L7692)
- structure Rule38AudiovisualEvidence (L7697)
- def Rule38AudiovisualOrderCompliant (L7707)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L7713)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L7718)

**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.

### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants

**Declarations:** 8  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40IndigentApplication (L7728)
- def Rule40ApplicationEligible (L7751)
- def Rule40ContinuationApplicationCompliant (L7755)
- def Rule40FinancialQualificationCompliant (L7760)
- def Rule40PractitionerAppointmentCompliant (L7765)
- def Rule40FreeProcessAndControl (L7770)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L7776)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L7781)

**Proof boundary:** captures natural-person/no-legal-aid eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Court review, opponent remedies, costs distribution and all edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement

**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).

- structure Rule41WithdrawalFacts (L7792)
- def Rule41WithdrawalPermitted (L7802)
- def Rule41WithdrawalCostsEffect (L7806)
- structure Rule41AbandonmentFacts (L7810)
- def Rule41AbandonmentCompliant (L7817)
- structure Rule41SettlementPerformance (L7822)
- def Rule41SettlementNotificationDuty (L7830)
- def Rule41SettlementJudgmentApplication (L7834)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L7839)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L7849)

**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.

### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions

**Declarations:** 17  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).

- structure Rule42RescissionVariation (L7859)
- def Rule42GroundForRelief (L7868)
- def Rule42ApplicationAndNoticeCompliant (L7874)
- theorem rule42_ambiguous_order_variation_limited_to_error (L7880)
- structure Rule43MatrimonialInterimRelief (L7886)
- def Rule43ReliefWithinScope (L7909)
- def Rule43ApplicationCompliant (L7915)
- def Rule43RespondentReplyCompliant (L7922)
- def Rule43DefaultBar (L7926)
- def Rule43HearingCompliant (L7929)
- def Rule43VariationPermitted (L7934)
- theorem rule43_respondent_reply_due_within_ten_days (L7938)
- theorem rule43_material_change_allows_variation (L7943)
- structure Rule44DivorceServiceAndContinuation (L7949)
- def Rule44ServiceCompliant (L7958)
- def Rule44PostponedUndefendedProceedingMayContinue (L7962)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L7966)

**Proof boundary:** models Rule 42 rescission/variation grounds and affected-party notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, default bar, hearing and variation on material change; and Rule 44 personal service and continuation of postponed undefended divorce/nullity matters. Detailed Rule 42 procedural remedies, Rule 43 evidence/costs and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rules 46 and 46A — immovable and residential execution

**Declarations:** 27  
**Rule/source references:** [Rule 46, Uniform Rules of Court, source transcription lines 4187–4490](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4187-L4490); [Rule 46A, lines 4491–4689](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4491-L4689).

- structure Rule46ImmovableExecution (L7977)
- def Rule46WritMayIssue (L8013)
- def Rule46WritContentCompliant (L8018)
- def Rule46AttachmentCompliant (L8022)
- def Rule46PreferentSaleGate (L8030)
- def Rule46SaleNoticeAndTimingCompliant (L8036)
- def Rule46ConditionsOfSaleCompliant (L8042)
- def Rule46DistributionCompliant (L8049)
- theorem rule46_writ_requires_movable_return_or_special_executability (L8057)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L8064)
- structure Rule46SheriffSaleAdministration (L8075)
- def Rule46SheriffSaleAdministrationCompliant (L8093)
- structure Rule46PurchaserDefaultAndEviction (L8110)
- def Rule46PurchaserDefaultCompliant (L8124)
- structure Rule46DistributionReview (L8138)
- def Rule46DistributionReviewCompliant (L8154)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L8169)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L8176)
- structure Rule46AResidentialExecution (L8188)
- def Rule46AApplicationCompliant (L8227)
- def Rule46APrimaryResidenceOrderPermitted (L8235)
- def Rule46ARespondentAndHearingCompliant (L8244)
- def Rule46AEvidenceCompliant (L8252)
- def Rule46AReservePriceAndAuctionReview (L8261)
- def Rule46ACourtPowers (L8268)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L8271)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L8281)

**Proof boundary:** models movable-process/special-executability gateway, writ identifiers, attachment notices, preferential-creditor sale gate, sale/advertisement/conditions/distribution deadlines, and Rule 46A primary-residence judicial oversight, alternative means, Form 2A notice/service, 10-day respondent affidavit, valuations/encumbrances, reserve-price factors and five-day post-auction report. Added sheriff access/locksmith safeguards, first-attaching-sheriff and good-cause venue controls, encumbrance investigation, title-document demands, conveyancer replacement authority, purchaser-default cancellation/eviction routes, and post-transfer distribution-plan objections and payout gates. Full execution exceptions, the detailed preference calculation and all Rule 46A court-discretion factors remain incomplete.

### lean/RuleSpecificModels.lean — Rules 47 and 48 — security for costs and taxation review

**Declarations:** 15  
**Rule/source references:** [Rule 47, Uniform Rules of Court, source transcription lines 4690–4722](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4690-L4722); [Rule 48, lines 4723–4795](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4723-L4795).

- structure Rule47SecurityForCosts (L8294)
- def Rule47DemandCompliant (L8315)
- def Rule47CourtApplicationAvailable (L8319)
- def Rule47SecurityFormCompliant (L8324)
- def Rule47LegalAidExemption (L8327)
- def Rule47RegistrarAmountDecisionFinal (L8332)
- theorem rule47_security_demand_requires_grounds_and_amount (L8336)
- theorem rule47_legal_aid_recipient_exempt_unless_court_directs (L8341)
- structure Rule48TaxationReview (L8350)
- def Rule48ReviewNoticeCompliant (L8371)
- def Rule48TaxingMasterCaseCompliant (L8381)
- def Rule48SubmissionsSequenceCompliant (L8385)
- def Rule48FurtherInformationCompliant (L8391)
- theorem rule48_review_notice_due_within_fifteen_days (L8396)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L8401)

**Proof boundary:** captures security-demand notice/grounds/amount, registrar amount determination/finality, 10-day non-compliance court application/stay, default remedies, registrar form/manner, increase of insufficient security and Rule 47A statutory legal-aid exemption; and taxation review within 15 days, required notice contents, 20-day stated case, R100 threshold/consent, 15/20/10-day submissions sequence, further-information route and costs discretion. Full costs/appeal details and source amendment reconciliation remain open.

### lean/RuleSpecificModels.lean — Rule 45 and Rule 45A — execution and suspension

**Declarations:** 28  
**Rule/source references:** [Rule 45, Uniform Rules of Court, current transcription lines 3928–4177](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3928-L4177); [Rule 45A, lines 4178–4182](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4178-L4182).

- structure Rule45ExecutionWrit (L8410)
- def Rule45WritIssueCompliant (L8428)
- def Rule45MovableAttachmentCompliant (L8432)
- def Rule45SheriffReturnCompliant (L8440)
- structure Rule45MovableSale (L8443)
- def Rule45MovableSaleCompliant (L8455)
- structure Rule45IncorporealAttachment (L8465)
- def Rule45IncorporealAttachmentComplete (L8478)
- structure Rule45GarnisheeAttachment (L8487)
- def Rule45GarnisheeAttachmentPermitted (L8504)
- def Rule45GarnisheeDefaultRemedy (L8508)
- def Rule45GarnisheeSafeguards (L8514)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L8520)
- theorem rule45_garnishee_default_requires_show_cause_route (L8526)
- structure Rule45SecurityUndertaking (L8536)
- def Rule45SecurityUndertakingCompliant (L8545)
- structure Rule45CustodyAndStorage (L8551)
- def Rule45CustodyAndStorageCompliant (L8558)
- structure Rule45MovableDistribution (L8564)
- def Rule45MovableDistributionCompliant (L8575)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L8584)
- def Rule45ThirdPartyRightsCompliant (L8591)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L8597)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L8603)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L8608)
- structure Rule45ASuspension (L8613)
- def Rule45ASuspensionPermitted (L8620)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L8624)

**Proof boundary:** partial coverage only. Additional models now cover the Form 19 security undertaking and sufficient surety, sheriff custody/storage costs where no undertaking is given, prior-hypothec and Rule 46 preference preservation, inter-sheriff sale notices/certificates, surplus/account/taxation, lien attachment, third-party real rights and the prohibition on sheriff purchases. Remaining omissions include full proof of every sale-notice and Consumer Protection Act condition, detailed garnishee costs/dispute adjudication, and complete Rule 46/46A interaction. Existing Rule 45 deadline models must be reconciled against current amended wording before being treated as authoritative.

### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope

**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).

- structure Rule1AEJusticeOperationalScope (L8635)
- def Rule1AEJusticeApplies (L8639)
- theorem rule1a_ejustice_applies_only_where_operational (L8642)

**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.

### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders

**Declarations:** 5  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).

- structure Rule30AComplianceNotice (L8649)
- def Rule30AQualifyingDefault (L8661)
- def Rule30ANoticeAndApplicationPermitted (L8666)
- def Rule30ACourtRemedies (L8672)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L8676)

**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation

**Declarations:** 14  
**Rule/source references:** [Rules 59–61, Uniform Rules of Court, source transcription lines 5735–5845](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5735-L5845).

- structure Rule59SwornTranslatorAdmission (L8685)
- def Rule59AdmissionCompliant (L8697)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L8707)
- structure Rule60DocumentTranslation (L8714)
- def Rule60SwornTranslationRequired (L8725)
- def Rule60TranslationCompliant (L8728)
- def Rule60AlternativeTranslationPermitted (L8732)
- theorem rule60_nonofficial_document_requires_sworn_translation_unless_exception (L8739)
- structure Rule61InterpreterUse (L8746)
- def Rule61InterpreterRequired (L8758)
- def Rule61CompetenceInquiryPermitted (L8763)
- def Rule61InterpretationCostsCompliant (L8768)
- theorem rule61_interpreter_must_be_competent_and_sworn (L8775)
- theorem rule61_party_requested_official_language_interpretation_is_party_cost (L8782)

**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.

### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline

**Declarations:** 25  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).

- structure Rule49CivilAppealLifecyclePre2026 (L8792)
- def Rule49Pre2026LeaveApplicationCompliant (L8820)
- def Rule49Pre2026AppealNoticeCompliant (L8826)
- def Rule49Pre2026CrossAppealCompliant (L8830)
- def Rule49Pre2026NoticeParticularsCompliant (L8833)
- def Rule49Pre2026SetDownAndLapseCompliant (L8836)
- def Rule49Pre2026RecordAndHearingCompliant (L8841)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L8850)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L8859)
- structure Rule49ACriminalFullCourtAppealPre2026 (L8866)
- def Rule49APre2026CriminalAppealCompliant (L8881)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L8892)
- structure Rule50MagistratesCivilAppealPre2026 (L8899)
- def Rule50Pre2026AppealProsecutionCompliant (L8918)
- def Rule50Pre2026SetDownCompliant (L8925)
- def Rule50Pre2026RecordCompliant (L8932)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L8936)
- structure Rule51MagistratesCriminalAppealPre2026 (L8946)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L8962)
- def Rule51Pre2026RecordResponsibilityCompliant (L8967)
- def Rule51Pre2026Section309CNoticeCompliant (L8971)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L8976)
- structure Rule52SupremeCourtAppealRecordPre2026 (L8985)
- def Rule52Pre2026RecordTransmissionCompliant (L8997)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L9007)

**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.

### lean/RuleSpecificModels.lean — Rules 55–58 — circuit process, curatorship and interpleader

**Declarations:** 24  
**Rule/source references:** [Rules 55–58, Uniform Rules of Court, source transcription lines 5387–5734](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5734).

- structure Rule55CircuitCourtProcess (L9018)
- def Rule55SummonsProcessCompliant (L9035)
- def Rule55ArrestProcessCompliant (L9040)
- def Rule55UnpaidFineExecutionCompliant (L9043)
- structure Rule56CriminalServiceAndEvidence (L9046)
- def Rule56PoliceServicePermitted (L9052)
- def Rule56Rule39EvidenceProvisionsApply (L9055)
- structure Rule57CuratorshipApplication (L9058)
- def Rule57InitialApplicationCompliant (L9086)
- def Rule57SupportingEvidenceCompliant (L9093)
- def Rule57CuratorAndMasterReportsCompliant (L9097)
- def Rule57ReleaseApplicationCompliant (L9104)
- theorem rule57_initial_curator_application_requires_two_medical_reports (L9108)
- theorem rule57_release_requires_notice_to_curator_and_master (L9113)
- structure Rule57APOCAApplication (L9118)
- def Rule57APOCAApplicationCompliant (L9134)
- def Rule57AInterlocutoryApplicationCompliant (L9143)
- structure Rule58Interpleader (L9146)
- def Rule58SubjectMatterSecured (L9170)
- def Rule58NoticeAndAffidavitCompliant (L9174)
- def Rule58ClaimantDefaultRemedy (L9182)
- def Rule58CourtPowersAndStay (L9186)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L9192)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L9197)

**Proof boundary:** Partial models for circuit criminal process, police service and Rule 39 evidence cross-application; Rule 57 curatorship and Master/court reports; Rule 57A POCA curator applications; and interpleader subject matter, notices, claimant default, court powers and stay. Detailed safeguards and all discretionary pathways remain open.

### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs

**Declarations:** 20  
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).

- structure Rule63ForeignDocumentAuthentication (L9206)
- def Rule63RecognisedAuthenticationRoute (L9222)
- def Rule63AuthenticationSufficient (L9230)
- def Rule63MagistratesPowerOfAttorneyExemption (L9236)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L9241)
- structure Rule64RecordsRetention (L9246)
- def Rule64CivilFileDestructionPermitted (L9256)
- def Rule64ACriminalRecordTransferDue (L9261)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L9265)
- structure Rule65ForeignCommissioner (L9271)
- def Rule65CommissionerEnrolmentCompliant (L9277)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L9282)
- structure Rule66WritDuration (L9287)
- def Rule66WritRemainsExecutable (L9293)
- theorem rule66_writ_requires_no_renewal_before_full_satisfaction (L9297)
- structure Rule67ACostsAwardAndTaxation (L9303)
- def Rule67ACostsTariffCompliant (L9320)
- def Rule67AScaleDeterminationCompliant (L9325)
- def Rule67ACostsFactorsConsidered (L9328)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L9334)

**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.

### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules

**Declarations:** 3  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.

- structure Rule71RepealScope (L9347)
- def Rule71RepealApplies (L9353)
- theorem rule71_appended_schedule_exception_preserves_rule (L9359)

**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.

### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements

**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).

- structure Rule1BSystemScope (L9424)
- def Rule1BSystemScopeCompliant (L9432)
- theorem rule1b_scope_includes_appeals_and_reviews (L9437)
- structure Rule1BRegisteredUser (L9442)
- def Rule1BRegisteredUserCompliant (L9452)
- structure Rule1BPDFUpload (L9461)
- def Rule1BPDFDocumentCompliant (L9473)
- def Rule1BRegistrarOrCourtMaySendDocuments (L9479)
- def Rule1BNonPDFExhibitCompliant (L9483)
- structure Rule1BHyperlinks (L9487)
- def Rule1BHyperlinkCompliant (L9494)
- structure Rule1BHardCopyUpload (L9500)
- def Rule1BHardCopyCompliant (L9509)
- structure Rule1BSizeAndImageHandling (L9515)
- def Rule1BSegmentationCompliant (L9521)
- def Rule1BImageQualityCompliant (L9524)
- structure Rule1BExhibitRecord (L9527)
- def Rule1BExhibitRecordCompliant (L9534)
- structure Rule1BExistingProceedingTransition (L9539)
- def Rule1BExistingProceedingCompliant (L9546)
- structure Rule1BFilingTimeAndOutage (L9553)
- def Rule1BTimeAndFilingCompliant (L9566)
- def Rule1BOutageFallbackCompliant (L9572)
- structure Rule1BRejectionAndService (L9578)
- def Rule1BRejectionCompliant (L9592)
- def Rule1BServiceMethodCompliant (L9598)
- structure Rule1BServiceDeskAndAdjudication (L9605)
- def Rule1BServiceDeskCompliant (L9617)
- def Rule1BAdjudicationRoute (L9626)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L9631)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L9638)
- theorem rule1b_rejected_document_resubmission_is_one_day (L9645)

**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.

### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation

**Declarations:** 7  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).

- structure Rule68SheriffTariffApplication (L9372)
- def Rule68InFormaPauperisServiceCompliant (L9388)
- def Rule68LeastCostMethodCompliant (L9393)
- def Rule68SheriffFeeDisputeCompliant (L9399)
- def Rule68SheriffAccountTaxationTimely (L9403)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L9406)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L9413)

**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.

### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52

**Declarations:** 29  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).

**Rule49 current:**

- structure Rule49CivilAppealCurrent2026 (L10051)
- def Rule49CurrentLeaveApplicationCompliant (L10089)
- def Rule49CurrentSetDownCompliant (L10095)
- def Rule49CurrentLapseCompliant (L10104)
- def Rule49CurrentRecordDeliveryCompliant (L10109)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L10118)
- def Rule49CurrentHeadsAndNoticeCompliant (L10124)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L10131)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L10138)
- theorem rule49_current_no_setdown_means_appeal_lapses (L10146)

**Rule49A current:**

- structure Rule49ACriminalAppealCurrent2026 (L10153)
- def Rule49ACurrentAddressNoticeCompliant (L10174)
- def Rule49ACurrentRecordAndFeeCompliant (L10187)
- def Rule49ACurrentWrittenArgumentCompliant (L10193)
- def Rule49ACurrentRecordResponsibility (L10198)
- theorem rule49a_current_unrepresented_notice_requires_dpp_and_registrar (L10204)

**Rule50 current:**

- structure Rule50MagistratesAppealCurrent2026 (L10215)
- def Rule50CurrentSetDownCompliant (L10240)
- def Rule50CurrentRecordCompliant (L10252)
- def Rule50CurrentHeadsCompliant (L10262)
- theorem rule50_current_application_deems_appeal_prosecuted (L10266)
- theorem rule50_current_ejustice_record_is_filed_and_served_once (L10274)

**Rule51 current:**

- structure Rule51CriminalAppealCurrent2026 (L10281)
- def Rule51CurrentNoticeServiceCompliant (L10297)
- def Rule51CurrentSection309CNoticeCompliant (L10308)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L10316)

**Rule52 current:**

- structure Rule52SupremeCourtAppealCurrent2026 (L10325)
- def Rule52CurrentRecordTransmissionCompliant (L10339)
- theorem rule52_current_record_to_sca_is_single_certified_copy (L10353)

**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.

### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes

**Declarations:** 8  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).

- structure Rule53ReviewRecordAccessCurrent2026 (L10363)
- def Rule53CurrentNoticeServiceCompliant (L10383)
- def Rule53CurrentRecordDispatchCompliant (L10387)
- def Rule53CurrentRegistrarAccessCompliant (L10392)
- def Rule53CurrentApplicantRecordPortionsCompliant (L10403)
- def Rule53CurrentTranscriptionCostsCompliant (L10411)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L10415)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L10420)

**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and transcription-cost allocation. Full interactions with access permissions, service and all exceptions remain open.

### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 3A, source transcription lines 401–450](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L401-L450).

- structure Rule3AAdvocateAdmission (L10432)
- def Rule3AInitialApplicationCompliant (L10449)
- def Rule3ASupplementalDocumentsCompliant (L10458)
- def Rule3AOathCompliant (L10462)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L10466)
- theorem rule3a_admission_requires_oath_or_affirmation (L10473)

**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The entire historical amendment chain and any later Legal Practice Act interaction require review.

### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).

- structure Rule16AAmicusApplication (L10482)
- def Rule16AConstitutionalNoticeCompliant (L10506)
- def Rule16AConsentAdmissionCompliant (L10513)
- def Rule16AContestedAdmissionCompliant (L10520)
- def Rule16AOppositionCompliant (L10528)
- def Rule16ACourtControl (L10532)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L10537)
- theorem rule16a_contested_route_requires_service_on_all_parties (L10544)

**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.

### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model

**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).

- structure Rule47ALegalAidSecurity (L10554)
- def Rule47ASecurityExemptionApplies (L10559)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L10564)

**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model

**Declarations:** 6  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.

- structure Rule68AIntermediaryAllowance (L10576)
- def Rule68AAppearanceFeeCompliant (L10601)
- def Rule68ATransportAllowanceCompliant (L10606)
- def Rule68ASubsistenceAllowanceCompliant (L10617)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L10627)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L10633)

**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain an external data dependency.

### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.

- structure Rule69AdvocateTariffApplication (L10643)
- def Rule69MultiplePractitionerFeesCompliant (L10665)
- def Rule69ScaleFeeCompliant (L10670)
- def Rule69AppearanceFeeCompliant (L10675)
- def Rule69ReservationFeeCompliant (L10681)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L10690)
- theorem rule69_reservation_fee_is_not_allowed_more_than_seven_days_before (L10697)

**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model

**Declarations:** 8  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.

- structure Rule16RepresentationStatus (L10709)
- def Rule16InitialRepresentationNoticeCompliant (L10734)
- def Rule16TerminationNoticeCompliant (L10738)
- def Rule16ServiceAddressEffect (L10747)
- def Rule16AttorneyWithdrawalNoticeCompliant (L10750)
- def Rule16FormerClientAddressAndCosts (L10756)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L10762)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L10769)

**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address, attorney withdrawal notices, ten-day replacement address duty and subsequent service-cost liability. Interactions with Rule 4A/40 and all exceptional court directions remain open.

### lean/RuleSpecificModels.lean — Rule 19 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 19, source transcription lines 1721–1785](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1785).

- structure Rule19NoticeToDefend (L10848)
- def Rule19OrdinaryNoticeCompliant (L10871)
- def Rule19StateNoticeCompliant (L10875)
- def Rule19ServiceAddressCompliant (L10879)
- def Rule19AlternativeServiceCompliant (L10885)
- def Rule19LateNoticeAndCosts (L10889)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L10894)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L10905)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L10909)
- theorem rule19_late_notice_after_default_application_carries_costs (L10916)

**Proof boundary:** Models ordinary ten-day period with seasonal exclusion, State/official twenty-day minimum and court-shortening route, service-address and electronic-address particulars, alternative service consent/court route, late notice before default judgment and costs, and non-waiver of jurisdiction/irregularity objections. Cross-rule default judgment and service interactions remain open.

### lean/RuleSpecificModels.lean — Rule 7 — power of attorney authority

**Declarations:** 8  
**Rule/source references:** [Rule 7, source transcription lines 1019–1080](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1080).

- structure Rule7AuthorityToAct (L10785)
- def Rule7AuthorityDisputeCompliant (L10806)
- def Rule7AuthorityAfterDisputeCompliant (L10811)
- def Rule7AppealPowerCompliant (L10816)
- def Rule7PowerExecutionCompliant (L10821)
- def Rule7StateAttorneyExemption (L10826)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L10832)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L10839)

**Proof boundary:** models default non-filing of a power of attorney, ten-day authority dispute and good-cause leave route, cessation/verification after dispute, appeal set-down and advocate-instruction filing, proper execution and proof of representative signature authority, and State Attorney exemption. Further exceptions and interactions remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model

**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).

- structure Rule38ARefereeReferral (L10928)
- def Rule38AReferralPermitted (L10951)
- def Rule38AWrittenConsentCompliant (L10954)
- def Rule38AReferralApplicationCompliant (L10962)
- def Rule38ARemunerationCompliant (L10968)
- theorem rule38a_referral_requires_written_party_consent (L10971)
- theorem rule38a_referee_powers_require_court_confirmation (L10976)

**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.

### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model

**Declarations:** 10  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).

- structure Rule39TrialProcedure (L10983)
- def Rule39PlaintiffDefaultRemedy (L11032)
- def Rule39DefendantDefaultRestriction (L11039)
- def Rule39PlaintiffAbsentRemedyCurrent (L11044)
- def Rule39SplitOnusCompliant (L11050)
- def Rule39TrialRecordCompliant (L11057)
- def Rule39TranscriptAccessCompliant (L11066)
- def Rule39TransferAndCostsCompliant (L11070)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L11074)
- theorem rule39_trial_record_includes_evidence_and_objections (L11084)

**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.

### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution

**Declarations:** 5  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).

- structure Rule40OpponentRemedyAndCosts (L11093)
- def Rule40OpponentApplicationCompliant (L11109)
- def Rule40IndigentCostsDistributionCompliant (L11116)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L11125)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L11133)

**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).

### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle

**Declarations:** 12  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.

- structure Rule41AMediationProcess2025 (L11144)
- def Rule41AMediationReferralPermitted (L11174)
- def Rule41AMediationConsiderationMayBeDirected (L11177)
- def Rule41AMediationCommencementCompliant (L11181)
- def Rule41AMediationSuspensionAndDurationCompliant (L11186)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L11193)
- def Rule41AMediationConfidentialityCompliant (L11200)
- def Rule41AMediationCompletionAndMinuteCompliant (L11205)
- def Rule41AMediationSettlementAndFeesCompliant (L11216)
- theorem rule41a_mediation_after_trial_start_requires_leave (L11222)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L11229)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L11236)

**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.


### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status

**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.

- structure Rule9RepealStatusEvidence (L11267)
- def Rule9RepealStatusRecorded (L11272)
- def Rule9PrimaryRepealSourceVerified (L11276)
- theorem rule9_is_not_modelled_as_current_operative_text (L11279)

**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
