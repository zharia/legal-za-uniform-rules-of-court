# Lean model declaration provenance inventory

**Generated:** 19 December 2026  
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the seven Lean modules included in the formalisation build.
**Inventory size:** 1973 declarations across 154 module/section groups; 144 groups have explicit Rule/Gazette/document source links.

This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.

## Coverage totals

| Module | Declaration count |
|---|---:|
| lean/ProceduralFramework.lean | 251 |
| lean/RuleSpecificModels.lean | 951 |
| lean/CivilActionSequenceModels.lean | 48 |
| lean/TrialAndRemedialModels.lean | 235 |
| lean/CriminalAndTariffModels.lean | 194 |
| lean/ScheduleFormCatalogue.lean | 188 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **1973** |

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

**Declarations:** 7  
**Rule/source references:** [Rule 10, source line 1135](../Uniform-Rules-of-Court.md#L1135); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)


- structure Rule10JoinderFacts (L6076)
- def Rule10ValidPlaintiffJoinder (L6085)
- def Rule10ValidDefendantJoinder (L6089)
- def Rule10ConditionalPlaintiffJoinderAvailable (L6093)
- def Rule10SeparateTrialsAreDiscretionary (L6096)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6099)
- theorem rule10_defendant_joinder_requires_common_question (L6105)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.

### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours

**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.

- inductive Rule3DayKind (L5442)
- inductive Rule3Transaction (L5449)
- structure Rule3RegistryAccess (L5456)
- def Rule3OrdinaryOfficeHours (L5463)
- def Rule3RestrictedFilingHours (L5467)
- def Rule3IsRestrictedTransaction (L5471)
- def Rule3OrdinarilyOpen (L5474)
- def Rule3MayAcceptAtAnyTime (L5481)
- def Rule3MustAcceptByJudicialDirection (L5484)
- def Rule3PermittedAccess (L5487)
- theorem rule3_saturday_is_not_ordinary_office_day (L5490)
- theorem rule3_sunday_is_not_ordinary_office_day (L5495)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L5500)
- theorem rule3_process_filing_closes_at_15h (L5505)
- theorem rule3_judicial_direction_requires_acceptance (L5516)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L5521)

**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.

### lean/RuleSpecificModels.lean — Rule 5 — edictal citation

**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).

- structure Rule5InstitutingProcessLeave (L5528)
- def Rule5InstitutingServicePermitted (L5533)
- structure Rule5LeaveApplication (L5537)
- def Rule5ValidLeaveApplication (L5546)
- structure Rule5LeaveOrder (L5553)
- def Rule5ValidPublicationOrder (L5561)
- structure Rule5NonInstitutingDocumentRequest (L5567)
- def Rule5ValidNonInstitutingLeaveRoute (L5575)
- theorem rule5_instituting_process_outside_republic_requires_leave (L5582)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L5591)
- theorem rule5_publication_requires_form1_approval_and_signature (L5598)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L5606)

**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.

### lean/RuleSpecificModels.lean — Rule 10A — validity challenges

**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).

- structure Rule10AValidityChallenge (L5618)
- def Rule10ACompliantChallenge (L5626)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L5634)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L5640)

**Proof boundary:** captures the mandatory joinder of responsible provincial/national executive authorities for a validity challenge and the contemporaneous notice/document service duty where a Rules Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.

### lean/RuleSpecificModels.lean — Rule 15 — change of parties

**Declarations:** 10  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).

- structure Rule15PartyChange (L5650)
- def Rule15ProceedingsContinue (L5664)
- def Rule15ValidAdditionOrSubstitution (L5667)
- structure Rule15RepresentativeSuccession (L5676)
- def Rule15ValidRepresentativeSuccession (L5682)
- structure Rule15ReviewOfSubstitution (L5688)
- def Rule15TimelyReviewApplication (L5694)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L5697)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L5702)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L5708)

**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with the substitution route, notice recipients, restriction after commencement of an opposed hearing, sheriff service and document-copy requirements, representative succession, and the 20-day application period under subrule (4). The model does not resolve disputed questions about cause extinguishment or the court's remedial discretion.

### lean/RuleSpecificModels.lean — Rule 4 — service

**Declarations:** 27  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738)

- inductive Rule4ServiceMethod (L5725)
- structure Rule4ServiceFacts (L5743)
- def Rule4ValidServiceMethod (L5764)
- theorem rule4_residence_service_requires_adult_in_charge (L5797)
- theorem rule4_employment_service_requires_adult_in_authority (L5804)
- theorem rule4_domicilium_left_only_when_no_person_present (L5811)
- theorem rule4_company_affixing_requires_no_willing_employee (L5818)
- theorem rule4_written_agent_requires_written_authority (L5825)
- theorem rule4_joint_representatives_each_must_be_served (L5832)
- inductive Rule4ServiceDocumentKind (L5839)
- inductive Rule4Day (L5846)
- structure Rule4ServiceTiming (L5851)
- def Rule4SundayServicePermitted (L5857)
- def Rule4TimingCompliant (L5862)
- theorem rule4_sunday_civil_process_requires_direction (L5866)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L5877)
- structure Rule4ExplanationAndReturn (L5883)
- def Rule4ExplanationDutySatisfied (L5887)
- theorem rule4_service_requires_explanation_and_record (L5891)
- structure Rule4AlternativeDirections (L5897)
- def Rule4AlternativeDirectionValid (L5904)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L5911)
- inductive Rule4ServiceProof (L5917)
- structure Rule4ProofFacts (L5923)
- def Rule4ProofOfServiceValid (L5931)
- theorem rule4_sheriff_service_proved_by_return (L5939)
- theorem rule4_non_sheriff_service_requires_affidavit (L5946)

**Proof boundary:** models selected domestic service modes, adult-recipient and authority conditions, domicilium absence, corporate and partnership routes, Sunday restrictions, near-as-possible service hours, explanation/return duties, court directions where ordinary modes fail, and two proof-of-service routes. Foreign service, State service, incoming foreign requests, translation/transmission, and all exceptions remain incomplete.

### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence

**Declarations:** 15  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127)

- structure Rule8ProvisionalSentenceSummons (L5957)
- def Rule8ValidSummons (L5965)
- theorem rule8_summons_requires_at_least_ten_days (L5973)
- structure Rule8SetDownAndDefence (L5978)
- def Rule8ValidDisputeAffidavit (L5995)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L6000)
- structure Rule8AdmissionForFinalJudgment (L6006)
- def Rule8AdmissionSupportsFinalJudgment (L6013)
- structure Rule8RefusalAndSecurity (L6021)
- def Rule8MayEnterPrincipalCase (L6037)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L6041)
- structure Rule8PrincipalCaseNotice (L6047)
- def Rule8PrincipalCaseCompliance (L6056)
- def Rule8DefaultConsequence (L6061)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L6065)

**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, principal-case entry gate and default consequences. It does not yet encode every court discretion, set-down detail, oral-evidence power or the complete security de restituendo sequence.

### lean/RuleSpecificModels.lean — Rule 10 — joinder

**Declarations:** 6  
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191)

- structure Rule10JoinderFacts (L6062)
- def Rule10ValidPlaintiffJoinder (L6071)
- def Rule10ValidDefendantJoinder (L6075)
- def Rule10SeparateTrialsAreDiscretionary (L6079)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L6082)
- theorem rule10_defendant_joinder_requires_common_question (L6088)

**Proof boundary:** supplements the original plaintiff-joinder predicate with common-question tests for plaintiff and defendant joinder and records the separate-trial discretion. The complete costs discretion and conditional joinder mechanics still need explicit models.

### lean/RuleSpecificModels.lean — Rule 17 — summons

**Declarations:** 12  
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633)

- inductive Rule17ClaimType (L6112)
- inductive Rule17SummonsForm (L6117)
- def Rule17RequiredSummonsForm (L6122)
- structure Rule17SummonsParticulars (L6127)
- def Rule17SummonsFormCompliant (L6133)
- theorem rule17_liquidated_demand_uses_form9 (L6139)
- theorem rule17_other_claim_uses_form10_with_particulars (L6147)
- structure Rule17SummonsAddressFacts (L6161)
- def Rule17SummonsAddressCompliant (L6176)
- structure Rule17ElectronicServiceElection (L6188)
- def Rule17ElectronicExchangePermitted (L6197)
- theorem rule17_alternative_service_election_requires_specified_method (L6204)

**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km physical address, conditionally available postal/facsimile/email addresses, registrar issue/return route and alternative service election/consent. Rule 17(4) party identity particulars and all other summons content remain incomplete.

### lean/RuleSpecificModels.lean — Rule 18 — pleading

**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720)

- structure Rule18PleadingFacts (L6212)
- def Rule18SignatureCompliant (L6256)
- def Rule18GeneralPleadingCompliant (L6262)
- def Rule18ContractParticularsCompliant (L6273)
- def Rule18DivorceParticularsCompliant (L6278)
- def Rule18DamagesParticularsCompliant (L6284)
- def Rule18ImpliedTermCircumstancesRequired (L6297)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L6299)
- def Rule18NonComplianceIsIrregularStep (L6303)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L6309)
- theorem rule18_written_contract_requires_copy (L6315)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L6322)
- theorem rule18_death_claim_requires_birth_dates (L6334)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L6340)

**Proof boundary:** captures signature routes, action title, numbering/distinct averments, material-fact particularity, substantive denials, contract particulars/copies, divorce particulars, damages/personal-injury practicability and birth-date particulars, implied-term exception, and Rule 30 irregular-step consequence. Full clause-by-clause validation and source-image/amendment proof remain open.

### lean/RuleSpecificModels.lean — Rule 11 — consolidation

**Declarations:** 6  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224)


- structure Rule11ConsolidationApplication (L6352)
- def Rule11CourtMayDirectFurtherProcedure (L6363)
- def Rule11CourtMayGiveSingleJudgment (L6366)
- def Rule11ValidConsolidation (L6369)
- theorem rule11_consolidation_requires_notice_and_party_application (L6377)
- theorem rule11_consolidated_actions_proceed_as_one (L6382)
**Proof boundary:** models party application, notice, convenience threshold and the consolidated action/Rule 10 consequence. Court discretion over further procedure, costs and a single judgment is not exhaustively encoded.

### lean/RuleSpecificModels.lean — Rule 12 — intervention

**Declarations:** 5  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232)


- structure Rule12InterventionApplication (L6393)
- def Rule12InterventionEligible (L6401)
- def Rule12CourtMayGrantIntervention (L6405)
- def Rule12AncillaryOrders (L6408)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L6411)
**Proof boundary:** supplements the prior eligibility/notice model with the any-stage application and court leave power. The full range of remedial, procedural and costs discretion remains open.

### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure

**Declarations:** 9  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305)


- structure Rule13ThirdPartyProcedure (L6419)
- def Rule13SubstantiveGround (L6445)
- def Rule13ServiceAndTimingCompliant (L6449)
- def Rule13DefendedThirdPartyCompliant (L6457)
- def Rule13PartyStatusCompliant (L6462)
- def Rule13ExistingPartyNoticeCompliant (L6465)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L6469)
- theorem rule13_after_close_requires_court_leave (L6476)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L6485)
**Proof boundary:** captures grounds, Form 7, sheriff service, notice/copy/timing duties, leave after close of pleadings and defended third-party notification. Third-party party-status, pleadings rights, cross-claims, role allocation and separation of issues remain incomplete.

### lean/RuleSpecificModels.lean — Rule 14 — proceedings by and against partnerships, firms and associations

**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405)


- inductive Rule14EntityKind (L6495)
- structure Rule14EntityProceedingFacts (L6501)
- def Rule14EntityMaySueOrBeSued (L6529)
- def Rule14PartnerParticularsCompliant (L6532)
- def Rule14PartnerNamingCompliant (L6539)
- def Rule14DeemedPartyCompliant (L6544)
- def Rule14StatusDisputeRoute (L6547)
- def Rule14AssociationParticularsCompliant (L6550)
- def Rule14PartnerExecutionSequence (L6556)
- def Rule14DissolutionContinuation (L6561)
- theorem rule14_partner_particulars_due_within_ten_days (L6565)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L6573)
- theorem rule14_dissolution_does_not_terminate_proceedings (L6581)
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8/service proof, association information, execution ordering and dissolution/discontinuance continuation. Definitions, deemed-party effects, status disputes, estoppel, member/agent liability and reciprocal defendant routes remain open.

### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention

**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969)


- structure Rule20DeclarationDuty (L6593)
- def Rule20DeclarationRequired (L6606)
- def Rule20DeclarationCompliant (L6610)
- theorem rule20_declaration_due_within_fifteen_days (L6618)
- structure Rule21FurtherParticulars (L6624)
- def Rule21RequestPermitted (L6637)
- def Rule21ReplyCompliant (L6641)
- def Rule21CourtApplicationAvailable (L6646)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L6650)
- theorem rule21_reply_due_within_ten_days (L6656)
- structure Rule22PleaFacts (L6662)
- def Rule22PleaDue (L6679)
- def Rule22PleaContentCompliant (L6685)
- def Rule22ReconventionPostponement (L6693)
- def Rule22UnansweredAllegationsDeemedAdmitted (L6697)
- theorem rule22_plea_requires_material_facts_and_responses (L6700)
- structure Rule23ExceptionOrStrikeOut (L6707)
- def Rule23ExceptionGround (L6724)
- def Rule23VaguenessNoticeCompliant (L6727)
- def Rule23ExceptionTimingCompliant (L6732)
- def Rule23ExceptionCompliant (L6738)
- def Rule23StrikeOutCompliant (L6743)
- theorem rule23_vague_exception_requires_prior_opportunity (L6751)
- theorem rule23_strike_out_requires_prejudice (L6758)
- structure Rule24ReconventionClaim (L6763)
- def Rule24DeliveryPermitted (L6775)
- def Rule24ReconventionCompliant (L6779)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L6786)
- theorem rule24_joining_other_persons_requires_leave (L6791)
- structure Rule25ReplicationSequence (L6797)
- def Rule25InitialResponseCompliant (L6811)
- def Rule25FurtherPleadingCompliant (L6817)
- def Rule25BareJoinderNeedsNoReplication (L6824)
- def Rule25IssueJoinedAndPleadingsClosed (L6827)
- theorem rule25_bare_joinder_does_not_require_replication (L6830)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L6836)
**Proof boundary:** captures principal declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Rule 23 set-down timing, all Rule 22 deemed-admission/postponement effects, Rule 21 cost controls, Rule 24 all alternatives and Rule 25 complete pleading-close mechanics still require refinement.
