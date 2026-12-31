# Lean model declaration provenance inventory
**Generated:** 31 December 2026
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the eight Lean modules included in the formalisation build.
**Inventory size:** 4132 declarations across 373 module/section groups; 352 groups have explicit Rule/Gazette/document source links.
This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.
## Coverage totals
| Module | Declaration count |
|---|---:|
| lean/SouthAfricanUniformRules.lean | 254 |
| lean/ProceduralFramework.lean | 280 |
| lean/RuleSpecificModels.lean | 2485 |
| lean/CivilActionSequenceModels.lean | 225 |
| lean/TrialAndRemedialModels.lean | 391 |
| lean/CriminalAndTariffModels.lean | 196 |
| lean/ScheduleFormCatalogue.lean | 195 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | **4132** |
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
- def Rule1CourtDayRequirement (L600)
- theorem court_day_deadline_excludes_weekends_by_definition (L603)
### lean/ProceduralFramework.lean — Gregorian calendar arithmetic
**Declarations:** 17  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure GregorianDate (L616)
- def gregorianLeapYear (L622)
- def gregorianDaysInMonth (L625)
- def validGregorianDate (L632)
- inductive MonthEndPolicy (L636)
- def addGregorianMonths (L643)
- def addGregorianYears (L659)
- def gregorianDaysBeforeYear (L663)
- def gregorianDaysBeforeMonth (L668)
- def gregorianOrdinal (L685)
- def elapsedGregorianDays (L693)
- theorem gregorian_year_1900_is_not_leap (L699)
- theorem gregorian_year_2000_is_leap (L702)
- theorem january_2025_plus_one_month_clamps_to_february_end (L705)
- theorem january_2025_plus_one_month_rejects_missing_day_when_strict (L710)
- theorem leap_day_plus_one_year_clamps_to_february_end (L714)
- theorem leap_year_february_day_difference (L719)
### lean/ProceduralFramework.lean — South African statutory public-holiday calendar
**Declarations:** 74  
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- def nextGregorianDate (L736)
- def addGregorianDays (L745)
- def previousGregorianDate (L752)
- def subtractGregorianDays (L763)
- structure GregorianDateTime (L772)
- def validGregorianDateTime (L778)
- def addGregorianMinutes (L781)
- def addGregorianHours (L791)
- def resolveSouthAfricanDateTimeDeadline (L796)
- def resolveSouthAfricanCalendarPeriod (L805)
- def gregorianEasterSunday (L815)
- def weekdayFromGregorianOrdinal (L837)
- def weekdayOfGregorianDate (L847)
- def southAfricanStatutoryPublicHolidays (L852)
- structure SouthAfricanPublicHolidayDeclaration (L880)
- def southAfricanPublicHolidayDeclarations1999To2026 (L887)
- def observedMondayAfterPublicHolidays (L958)
- def southAfricanDeclaredPublicHolidays (L965)
- theorem south_african_public_holiday_declaration_catalogue_has_seventeen_dates (L971)
- theorem public_holiday_catalogue_contains_2026_local_government_election_day (L974)
- theorem public_holiday_catalogue_contains_1999_election_day (L979)
- theorem public_holiday_catalogue_contains_2004_election_day (L983)
- theorem public_holiday_catalogue_contains_2006_election_day (L987)
- theorem public_holiday_catalogue_contains_2008_additional_day (L991)
- theorem public_holiday_catalogue_contains_2009_election_day (L995)
- theorem public_holiday_catalogue_contains_2011_election_day (L999)
- theorem public_holiday_catalogue_contains_2011_year_end_day (L1003)
- def isSouthAfricanPublicHoliday (L1009)
- def southAfricanCalendarDay (L1017)
- theorem subtract_one_day_crosses_back_into_leap_february (L1025)
- theorem subtracting_before_gregorian_epoch_returns_none (L1029)
- theorem subtracting_zero_days_rejects_invalid_date (L1032)
- theorem weekday_of_2026_new_years_day_is_thursday (L1035)
- theorem add_90_minutes_crosses_year_boundary (L1039)
- theorem add_minutes_crosses_into_gregorian_leap_day (L1045)
- theorem invalid_hour_is_rejected (L1051)
- theorem add_month_clamps_january_31_to_february_end (L1056)
- theorem add_month_can_reject_shorter_target_month (L1060)
- theorem add_month_respects_leap_february (L1064)
- theorem add_year_clamps_leap_day (L1068)
- theorem exact_two_hour_deadline_crosses_midnight (L1072)
- theorem calendar_month_deadline_uses_explicit_clamp_policy (L1079)
- theorem gregorian_easter_sunday_2026_is_5_april (L1086)
- theorem south_african_good_friday_2026_is_public_holiday (L1090)
- theorem south_african_family_day_2026_is_public_holiday (L1094)
- theorem south_african_womens_day_2026_observed_on_monday (L1098)
- theorem boxing_day_2026_saturday_has_no_automatic_monday_observance (L1103)
- theorem south_african_election_day_2026_is_public_holiday (L1107)
- theorem south_african_calendar_marks_2026_election_day_as_holiday (L1111)
- theorem south_african_election_day_2024_is_public_holiday (L1116)
- theorem south_african_extra_holiday_2023_is_public_holiday (L1120)
- theorem south_african_extra_holiday_2022_is_public_holiday (L1124)
- theorem south_african_1999_new_years_eve_is_public_holiday (L1128)
- theorem south_african_2000_january_2_is_public_holiday (L1131)
- theorem south_african_2000_january_3_observed_holiday_is_public_holiday (L1134)
- theorem south_african_election_day_2014_is_public_holiday (L1137)
- theorem south_african_election_day_2016_is_public_holiday (L1140)
- theorem south_african_election_day_2019_is_public_holiday (L1143)
- theorem south_african_election_day_2021_is_public_holiday (L1146)
- theorem caller_supplied_sunday_proclamation_observes_monday (L1150)
- theorem additional_proclaimed_holiday_is_respected (L1154)
- structure DatedCourtCalendarDay (L1165)
- structure CourtTermWindow (L1180)
- inductive CourtTermStatus (L1189)
- def courtDateBetweenInclusive (L1196)
- def highCourtTermWindows2021To2027 (L1201)
- def validCourtTermWindow (L1230)
- theorem high_court_term_windows_2021_to_2027_has_28_entries (L1238)
- theorem high_court_term_windows_2021_to_2027_dates_are_valid (L1241)
- structure CourtEasterRecess (L1244)
- def highCourtEasterRecesses2021To2027 (L1250)
- def validCourtEasterRecess (L1259)
- theorem high_court_easter_recess_catalogue_has_seven_entries (L1264)
- theorem high_court_easter_recess_dates_are_valid (L1267)
### lean/ProceduralFramework.lean — Chief Justice Directive 1/2025 — 2028 to 2036
**Declarations:** 79  
**Rule/source references:** [Chief Justice Directive 1/2025 calendar record](PUBLIC_HOLIDAY_CALENDAR.md)
- def highCourtTermWindows2028To2036 (L1276)
- theorem high_court_term_windows_2028_to_2036_has_36_entries (L1314)
- theorem high_court_term_windows_2028_to_2036_dates_are_valid (L1317)
- def highCourtEasterRecesses2028To2036 (L1320)
- theorem high_court_easter_recess_catalogue_2028_to_2036_has_nine_entries (L1331)
- theorem high_court_easter_recess_dates_2028_to_2036_are_valid (L1334)
- def highCourtTermWindows2021To2036 (L1337)
- def highCourtEasterRecesses2021To2036 (L1340)
- theorem high_court_term_windows_2021_to_2036_has_64_entries (L1343)
- theorem high_court_easter_recess_catalogue_2021_to_2036_has_sixteen_entries (L1346)
- def highCourtTermStatus2021To2036 (L1349)
- theorem high_court_2028_january_17_starts_first_term (L1368)
- theorem high_court_2029_april_1_is_easter_recess (L1372)
- theorem high_court_2036_april_11_is_easter_recess (L1376)
- theorem high_court_2036_december_7_ends_fourth_term (L1380)
- def highCourtTermStatus2021To2027 (L1384)
- theorem high_court_2022_april_15_is_easter_recess (L1403)
- theorem high_court_2023_april_10_is_easter_recess (L1408)
- theorem high_court_2025_april_20_is_easter_recess (L1413)
- theorem high_court_2024_january_22_flags_published_term_recess_overlap (L1418)
- theorem high_court_2021_january_18_starts_first_term (L1423)
- theorem high_court_2023_december_4_starts_fourth_recess (L1428)
- theorem high_court_2024_april_1_is_easter_recess (L1433)
- theorem high_court_2025_december_10_is_fourth_recess (L1438)
- theorem high_court_2026_april_5_is_easter_recess (L1443)
- theorem high_court_2026_april_13_starts_second_term (L1448)
- theorem high_court_2027_march_29_is_easter_recess (L1453)
- theorem high_court_2027_april_12_starts_second_term (L1458)
- theorem high_court_2028_january_18_is_outside_published_window (L1463)
- theorem gregorian_easter_sunday_2027_is_28_march (L1467)
- theorem south_african_good_friday_2027_is_public_holiday (L1471)
- theorem south_african_family_day_2027_is_public_holiday (L1474)
- theorem south_african_goodwill_day_2027_observed_on_monday (L1477)
- theorem south_african_human_rights_day_2027_observed_on_monday (L1481)
- def southAfricanDatedCalendar (L1488)
- def southAfricanDeadlineCalendar (L1503)
- def countSouthAfricanDeadlineDays (L1513)
- def countSouthAfricanDeadlineDaysBackward (L1537)
- def resolveSouthAfricanDeadlineStart (L1559)
- inductive DeadlineExpiryAdjustment (L1576)
- def directCalendarDeadlineExpiry (L1584)
- def isSouthAfricanCourtDayDate (L1597)
- theorem local_government_election_day_2026_is_not_a_court_day (L1604)
- def adjustSouthAfricanDeadlineExpiry (L1608)
- def resolveSouthAfricanDeadlineExpiry (L1623)
- def southAfricanDeadlineSatisfiedBetween (L1655)
- theorem rule19_two_court_days_after_easter_trigger_are_counted (L1662)
- theorem rule19_easter_period_satisfies_two_court_day_requirement (L1667)
- theorem calendar_day_period_counts_weekend_and_holiday_dates (L1672)
- def exampleChristmasCalendarDayDeadline (L1680)
- theorem rule1_adjusts_saturday_expiry_to_next_court_day (L1685)
- theorem rule1_adjusts_sunday_expiry_past_observed_public_holiday (L1690)
- theorem deadline_without_rule1_adjustment_retains_calendar_expiry (L1695)
- theorem court_day_deadline_resolves_to_actual_date (L1700)
- theorem non_day_deadline_units_are_not_approximated_as_days (L1705)
- def exampleClearCalendarDeadline (L1716)
- def exampleClearCourtDeadline (L1723)
- theorem clear_calendar_days_exclude_both_interval_boundaries (L1730)
- theorem clear_calendar_days_include_weekends_unless_rule_excludes_them (L1735)
- theorem clear_court_days_exclude_weekends_and_public_holidays (L1740)
- theorem explicitly_excluded_weekday_is_not_counted (L1745)
- theorem declared_one_off_holiday_is_excluded_from_court_day_count (L1754)
- theorem invalid_trigger_date_has_no_deadline_expiry (L1760)
- theorem bounded_search_returns_none_when_period_cannot_fit (L1764)
- theorem bounded_rule1_adjustment_returns_none_when_no_court_day_found (L1768)
- theorem starts_after_trigger_flag_excludes_trigger_even_without_legacy_boundary_flag (L1772)
- theorem starts_after_trigger_flag_drives_calendar_expiry (L1781)
- theorem caller_excluded_date_disables_calendar_day_fast_path (L1790)
- theorem invalid_gregorian_month_is_rejected (L1799)
- theorem february_29_is_valid_only_in_leap_year (L1802)
- def exampleSouthAfricanEasterCalendar2026 (L1806)
- def termBoundaryCourtDate (L1812)
- theorem south_african_calendar_moves_good_friday_term_commencement_to_tuesday (L1830)
- theorem south_african_calendar_counts_good_friday_and_family_day_as_holidays (L1837)
- def exampleRule2CommencementCalendar (L1850)
- theorem rule2_commencement_moves_to_next_succeeding_court_day (L1861)
- theorem rule2_conclusion_moves_to_preceding_court_day (L1868)
- def exampleRule2PublicHolidayCalendar (L1875)
- theorem rule2_commencement_skips_public_holiday (L1888)
### lean/ProceduralFramework.lean — Express repeal provenance
**Declarations:** 11  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
- structure RepealProvenance (L1902)
- def expressRepealProvenance (L1910)
- structure ReinstatementProvenance (L1930)
- def expressReinstatementProvenance (L1937)
- theorem express_reinstatement_provenance_has_one_entry (L1940)
- structure OmissionProvenance (L1943)
- def expressOmissionProvenance (L1951)
- theorem express_omission_provenance_has_two_entries (L1957)
- theorem express_repeal_provenance_has_four_entries (L1960)
- theorem rule57_repealed_subrules_are_12_and_16 (L1963)
- theorem rule7_repealed_provision_is_5b (L1968)
### lean/ProceduralFramework.lean — Version and amendment provenance
**Declarations:** 3  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
- structure SourceVersion (L1974)
- def suppliedConsolidation (L1981)
- structure AmendmentRecord (L1987)
### lean/ProceduralFramework.lean — Dated amendment provenance — 2025 to 2026
**Declarations:** 2  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
- def recentAmendments2025To2026 (L2000)
- theorem recent_amendment_provenance_has_twenty_three_entries (L2026)
### lean/ProceduralFramework.lean — Schedule identity and provenance
**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
- inductive ScheduleId (L2032)
- structure ScheduleFormId (L2037)
- def firstScheduleForms (L2042)
- def secondScheduleForms (L2049)
- theorem first_schedule_forms_are_schedule_qualified (L2053)
- theorem second_schedule_forms_are_schedule_qualified (L2059)
### lean/ProceduralFramework.lean — Current First Schedule overlay effective 3 July 2026
**Declarations:** 2  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
- def firstScheduleFormsEffective2026 (L2068)
- theorem first_schedule_effective_2026_has_thirty_six_forms (L2073)
### lean/ProceduralFramework.lean — Instrument-level amendment chronology
**Declarations:** 6  
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
- structure HistoricalAmendmentInstrument (L2087)
- def amendmentInstrumentChronology1965To2026 (L2095)
- def validHistoricalAmendmentInstrument (L2220)
- theorem amendment_instrument_chronology_has_123_records (L2226)
- theorem amendment_instrument_chronology_dates_are_valid (L2230)
- theorem amendment_instrument_chronology_includes_july_2026_rule54 (L2234)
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
### lean/ProceduralFramework.lean — Rule 1 — typed executable definition semantics
**Declarations:** 7  
**Rule/source references:** [Rule 1, supplied consolidation lines 310–357](../Uniform-Rules-of-Court.md#L310-L357).
- inductive Rule1ReferencedInstrument (L2246)
- inductive Rule1ProceedingInitiation (L2253)
- inductive Rule1SheriffAppointmentKind (L2260)
- structure Rule1LegalPractitionerStatus (L2269)
- structure Rule1SemanticDefinitionFacts (L2276)
- def Rule1SemanticDefinitionsCompliant (L2304)
- def rule1SemanticDefinitionFixture (L2337)
**Proof boundary:** classifies action and application commencement routes; represents the exact referenced instrument identities without importing the substantive contents of those Acts; checks advocate/attorney legal-practitioner, admission, enrolment and Legal Practice Act reference conditions; tests the combined-summons annexure/Rule 17(2) conditions; models civil High Court/section 6 reference, both limbs of “deliver”, judge sitting outside open court, Master/Administration of Estates Act reference, necessary changes for mutatis mutandis, attorney inclusion only where context requires, registrar/assistant registrar, all sheriff appointment categories named in Rule 1, and exclusion of Saturdays, Sundays and public holidays from day-based periods. Twelve positive/negative witnesses test these boundaries. External statutory contents are opaque references only; the sole source for these definitions is the supplied Rule 1 text in Uniform-Rules-of-Court.md. This augments, rather than silently replaces, the earlier source checklist model.

### lean/RuleSpecificModels.lean — Rule 53 — 2026 decision-maker and record access
**Declarations:** 15  
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)
- inductive Rule53ReviewDecisionMaker2026 (L5051)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L5115)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L5126)
- theorem rule49_current_lapse_flag_exactly_tracks_absence_of_both_setdown_routes (L21341)
- def Rule51CurrentSetDownCompliant (L21700)
- def Rule51CurrentRecordResponsibilityCompliant (L21707)
- def Rule51CurrentWrittenArgumentCompliant (L21714)
- theorem rule51_current_setdown_requires_eligible_appeal_actor_notice_and_judge_president_day (L21768)
- theorem rule51_current_record_responsibility_follows_representation_status (L21778)
- theorem rule51_current_written_arguments_require_both_parties_and_mutatis_mutandis_content (L21787)
- theorem rule51_current_offline_written_arguments_require_four_simultaneous_copies (L21798)
- theorem rule51_registered_post_requires_no_other_means_and_rule51_address (L21805)
- theorem rule51_current_section309c_notice_requires_both_recipients (L21814)
- theorem rule51_current_shorter_section309c_notice_requires_both_agreements (L21823)
- def rule51CurrentCompliantFixture (L30740)
### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure
**Declarations:** 11  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)
- inductive Rule53OppositionNoticeTrigger (L5400)
- structure Rule53ReviewProcedure2026 (L5445)
- def ValidRule53ReviewProcedure2026 (L5473)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5499)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5506)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5515)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5525)
- def rule53ApplicantAmendmentDeadlineSpecification (L5539)
- def rule53OppositionNoticeDeadlineSpecification (L5543)
- def rule53OppositionAffidavitDeadlineSpecification (L5547)
- def rule53ReplyAffidavitDeadlineSpecification (L5551)
### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions
**Declarations:** 8  
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
- def rule53ApplicantAmendmentExpiry (L5555)
- def rule53OppositionNoticeExpiry (L5559)
- def rule53OppositionAffidavitExpiry (L5563)
- def rule53ReplyAffidavitExpiry (L5568)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5620)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5624)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5628)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5632)
### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice
**Declarations:** 3  
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)
- structure Rule53ReviewNoticeScope2026 (L5363)
- def ValidRule53ReviewNoticeScope2026 (L5373)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5382)
### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)
**Declarations:** 4  
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)
- inductive Rule6SetDownRoute2026 (L5408)
- structure Rule6SetDownProcedure2026 (L5415)
- def ValidRule6SetDownProcedure2026 (L5424)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5532)
### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests
**Declarations:** 9  
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
- def rule53DeadlineSatisfied (L5573)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5580)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5585)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5590)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5595)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5600)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5605)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5610)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5615)
### lean/RuleSpecificModels.lean — Rule 7 — authority to act
**Declarations:** 14  
**Rule/source references:** [Rule 7, source line 1019](../Uniform-Rules-of-Court.md#L1019)
- structure AuthorityChallenge (L16)
- def ValidAuthorityChallenge (L23)
- theorem late_authority_challenge_requires_leave_good_cause_and_prejudgment (L27)
- structure AuthorityChallengeEffect (L37)
- def ValidAuthorityChallengeEffect (L42)
- def CourtMayPostponeForAuthorityProof (L47)
- structure AppealSetDownPowerOfAttorney (L51)
- def ValidAppealSetDownPowerOfAttorney (L58)
- structure AppealAdvocateInstructionPower (L68)
- def ValidAppealAdvocateInstructionPower (L73)
- structure PowerOfAttorneyExecution (L79)
- def ValidPowerOfAttorneyExecution (L87)
- structure StateAttorneyPowerException (L96)
- def ValidStateAttorneyPowerException (L101)
### lean/RuleSpecificModels.lean — Rule 10 — joinder
**Declarations:** 10  
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191).
- structure Rule10JoinderFacts (L7175)
- def Rule10ValidPlaintiffJoinder (L7184)
- def Rule10ValidDefendantJoinder (L7188)
- def Rule10ConditionalPlaintiffJoinderAvailable (L7192)
- def Rule10SeparateTrialsAreDiscretionary (L7195)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L7198)
- theorem rule10_defendant_joinder_requires_common_question (L7204)
- structure PlaintiffJoinder (L110)
- def ValidPlaintiffJoinder (L115)
- theorem plaintiff_joinder_requires_common_substantial_question (L120)
**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.
### lean/RuleSpecificModels.lean — Rule 15 — change of parties
**Declarations:** 13  
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).
- structure Rule15PartyChange (L6505)
- def Rule15ProceedingsContinue (L6521)
- def Rule15ValidAdditionOrSubstitution (L6524)
- structure Rule15RepresentativeSuccession (L6537)
- def Rule15ValidRepresentativeSuccession (L6543)
- structure Rule15ReviewOfSubstitution (L6549)
- def Rule15TimelyReviewApplication (L6555)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L6558)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L6563)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L6569)
- inductive PartyStatusEvent (L126)
- def StatusEventAloneTerminates (L133)
- theorem rule15_status_event_alone_does_not_terminate (L135)
**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with substitution, notice recipients, post-hearing leave, sheriff service, document-copy requirements, representative succession and the 20-day review period. It does not resolve disputed cause-extinguishment or remedial discretion.
### lean/RuleSpecificModels.lean — Rules 17–18 — summons and pleadings
**Declarations:** 6  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560); [Rule 18, source line 1634](../Uniform-Rules-of-Court.md#L1634)
- structure CombinedSummonsResponse (L143)
- def ValidCombinedSummonsResponse (L149)
- theorem combined_summons_response_obligation (L155)
- structure PleadingContent (L162)
- def ValidPleadingContent (L166)
- theorem valid_pleading_states_material_facts (L170)
### lean/RuleSpecificModels.lean — Rules 26–27 — bar, extension and condonation
**Declarations:** 6  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970); [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
- structure BarNotice (L177)
- def PartyIsBarred (L184)
- theorem five_day_bar_notice_requires_default (L189)
- structure ExtensionOrCondonation (L193)
- def ValidExtensionOrCondonation (L198)
- theorem rule27_relief_requires_good_cause (L201)
### lean/RuleSpecificModels.lean — Rules 30 and 30A — irregularity and non-compliance
**Declarations:** 6  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
- structure IrregularStepChallenge (L207)
- def ValidIrregularStepChallenge (L213)
- theorem irregular_step_challenge_requires_no_knowing_further_step (L219)
- structure NonComplianceNotice (L223)
- def ValidNonComplianceNotice (L228)
- theorem rule30A_requires_ten_day_notice (L231)
### lean/RuleSpecificModels.lean — Rule 35 — discovery
**Declarations:** 40  
**Rule/source references:** [Rule 35, source line 2556](../Uniform-Rules-of-Court.md#L2556)
- structure DiscoveryDemand (L237)
- def ValidDiscoveryDemand (L247)
- theorem discovery_demand_has_twenty_day_response_period (L255)
- structure Rule35DiscoveryAffidavit (L260)
- def ValidRule35DiscoveryAffidavit (L273)
- structure Rule35FurtherDiscoveryNotice (L285)
- def ValidRule35FurtherDiscoveryNotice (L293)
- structure Rule35UndisclosedDocumentUse (L301)
- def ValidRule35UndisclosedDocumentUse (L307)
- structure Rule35RAFDiscovery (L312)
- def ValidRule35RAFDiscovery (L318)
- structure Rule35InspectionNotice (L324)
- def ValidRule35InspectionNotice (L336)
- structure Rule35FailureToDiscover (L347)
- def ValidRule35FailureToDiscover (L354)
- structure Rule35TrialDocumentParticulars (L360)
- def ValidRule35TrialDocumentParticulars (L366)
- structure Rule35DocumentAdmissionNotice (L373)
- def ValidRule35DocumentAdmissionNotice (L382)
- structure Rule35OriginalDocumentProduction (L394)
- def ValidRule35OriginalDocumentProduction (L402)
- structure Rule35CourtOrderedProduction (L410)
- def ValidRule35CourtOrderedProduction (L415)
- structure Rule35PleadingReferenceNotice (L420)
- def ValidRule35PleadingReferenceNotice (L436)
- structure Rule35ApplicationDiscovery (L461)
- def ValidRule35ApplicationDiscovery (L466)
- structure Rule35PleadingInspection (L472)
- def ValidRule35PleadingInspection (L484)
- inductive Rule35DefinedDocument (L493)
- structure Rule35DiscoveryScope (L25240)
- def ValidRule35DiscoveryScope (L25250)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L25258)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L25264)
- structure Rule35RAFSection21Discovery (L25269)
- def ValidRule35RAFSection21Discovery (L25277)
- structure Rule35FormerPossessionLocation (L25286)
- def ValidRule35FormerPossessionLocation (L25293)
- structure Rule35CourtProductionDisposition (L25299)
- def ValidRule35CourtProductionDisposition (L25304)
### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony
**Declarations:** 45  
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).
- structure Rule36MedicalExaminationNotice (L12202)
- def Rule36MedicalNoticeCompliant (L12214)
- structure Rule36MedicalExaminationObjection (L12222)
- def Rule36ObjectionCompliant (L12236)
- def Rule36SilenceMeansAgreement (L12245)
- def Rule36DisputeMayGoToJudge (L12264)
- structure Rule36MedicalReportDuty (L12332)
- def Rule36ReportCompliant (L12345)
- def Rule36MedicalRecordsCompliant (L12355)
- structure Rule36ExpertNoticeAndSummary (L12366)
- def Rule36ExpertDisclosureCompliant (L12383)
- def Rule36JointExpertMinuteCompliant (L12400)
- structure Rule36PlanOrPhotographAdmissionSequence (L12404)
- def Rule36PlanOrPhotographAdmissionEffect (L12412)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L12423)
- theorem rule36_expert_notice_deadlines_differ_by_party (L12429)
- structure MedicalExaminationObjection (L504)
- def ValidMedicalExaminationObjection (L517)
- structure MedicalRecordsDisclosure (L530)
- def ValidMedicalRecordsDisclosure (L537)
- structure FurtherMedicalExamination (L542)
- def ValidFurtherMedicalExamination (L548)
- structure DeathClaimMedicalExamination (L553)
- def ValidDeathClaimMedicalExamination (L559)
- structure PropertyInspectionNotice (L565)
- def ValidPropertyInspectionNotice (L572)
- structure PropertyInspectionResponse (L578)
- def ValidPropertyInspectionResponse (L584)
- structure PropertyInspectionObjection (L592)
- def ValidPropertyInspectionObjection (L597)
- structure Rule36ExaminationReport (L602)
- def ValidRule36ExaminationReport (L612)
- structure JointExpertAppointmentAndMinute (L621)
- def ValidJointExpertAppointmentAndMinute (L628)
- structure Rule36PlanOrPhotographNotice (L636)
- def ValidRule36PlanOrPhotographNotice (L647)
**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.
- structure Rule36MedicalExpenseTreatment (L25387)
- def ValidRule36MedicalExpenseTreatment (L25394)
- structure Rule36ExpertCallingException (L25402)
- def Rule36ExpertMayBeCalledByException (L25406)
- structure Rule36PlanOrPhotographNonAdmission (L25410)
- def ValidRule36PlanOrPhotographNonAdmission (L25418)
- structure Rule36MedicalRecordCopyDuty (L25425)
- def ValidRule36MedicalRecordCopyDuty (L25432)
- def Rule36SingleJointExpertEffortCompliant (L12396)
### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference
**Declarations:** 21  
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).
- structure Rule37PreTrialSequence (L12446)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L12471)
- def Rule37ConferenceNoticeCompliant (L12475)
- def Rule37ConferencePreparationCompliant (L12499)
- def Rule37JudicialConferenceCompliant (L12506)
- def Rule37CostsAndDeviationPowers (L12510)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L12517)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L12525)
- structure PreTrialPreparation (L661)
- def ValidPreTrialPreparation (L675)
- theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial (L687)
- structure PreTrialConferenceNoticeSequence (L692)
- def ValidPreTrialConferenceNoticeSequence (L700)
- structure PreTrialPartyPreparationList (L709)
- def ValidPreTrialPartyPreparationList (L715)
- structure PreTrialConferenceMinutesContent (L721)
- def ValidPreTrialConferenceMinutesContent (L737)
- structure JudicialPreTrialConference (L753)
- def ValidJudicialPreTrialConference (L765)
- structure PreTrialCostsAndDirections (L778)
- def ValidPreTrialCostsAndDirections (L790)
**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs, fee exceptions, deviation powers. The complete minutes catalogue and integration with Rule 37A remain open.
### lean/RuleSpecificModels.lean — Rule 37A — judicial case management
**Declarations:** 36  
**Rule/source references:** [Rule 37A, source transcription lines 3010–3219](../Uniform-Rules-of-Court.md#L3010-L3219); GN R.6975/2025 overlay declarations are separately listed in the amendment provenance group above.
- structure Rule37AManagementTrigger (L25442)
- def ValidRule37AManagementTrigger (L25450)
- structure Rule37APartyResponsibility (L25457)
- def ValidRule37APartyResponsibility (L25462)
- structure Rule37ARegistrarCompliance (L25467)
- def Rule37ARegistrarMayIssueComplianceLetter (L25475)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L25480)
- structure Rule37ATrialReadinessCertification (L25484)
- def ValidRule37ATrialReadinessCertification (L25496)
- def Rule37ACaseMayProceedToTrial (L25505)
- structure Rule37ADiscoveryDirections (L25508)
- def Rule37AMayOrderDiscoveryDirections (L25512)
- structure Rule37AConferenceNotice (L25515)
- def ValidRule37AConferenceNotice (L25528)
- structure Rule37AConferenceMinute (L25538)
- def ValidRule37AConferenceMinute (L25543)
- structure Rule37AStatementOfIssues (L25548)
- def ValidRule37AStatementOfIssues (L25554)
- def Rule37AJudgeMayDispenseWithAppearance (L25559)
- structure Rule37APreTrialAgenda (L25564)
- def ValidRule37APreTrialAgenda (L25576)
- structure Rule37AConferenceJudgeEngagement (L25586)
- def ValidRule37AConferenceJudgeEngagement (L25593)
- inductive Rule37AConferenceDecision (L25601)
- structure Rule37AConferenceOutcome (L25612)
- def ValidRule37AConferenceOutcome (L25616)
- structure Rule37AConferenceRecord (L25619)
- def ValidRule37AConferenceRecord (L25626)
- structure Rule37ATrialJudgeUse (L25631)
- def ValidRule37ATrialJudgeUse (L25637)
- structure Rule37AJudgeSeparation (L25642)
- def ValidRule37AJudgeSeparation (L25646)
- structure Rule37AAdverseCosts (L25649)
- def Rule37AMayPenaliseNonCompliance (L25655)
- def Rule37AAdverseCostsOrderCompliant (L25658)
- def Rule37ADeBonisPropriisCostsCompliant (L25662)
**Proof boundary:** captures designation triggers, continuing party responsibility, registrar compliance-letter/referral powers, certification prerequisites, discovery directions, electronic conference notice, pre-conference file/minute requirements, agenda and issues statements, judicial engagement, conference decision options, record exclusions, trial-judge use, judge separation and adverse-cost exposure. Full interaction with Division directives, every case-management direction, costs discretion and adversarial state-transition tests remain open.
### lean/RuleSpecificModels.lean — Rule 41A — mediation
**Declarations:** 21  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
- inductive MediationPosition (L820)
- structure Rule41AMediationDefinition (L803)
- def ValidRule41AMediationDefinition (L812)
- structure MediationNotice (L826)
- def ValidMediationNotice (L841)
- theorem mediation_notice_is_not_filed_with_registrar (L852)
- structure MediationReferral (L857)
- def ValidMediationReferral (L864)
- theorem mediation_after_commencement_requires_leave (L871)
- structure MediationElectionMinuteAndAgreement (L887)
- def ValidMediationElectionMinuteAndAgreement (L897)
- structure PartialMediationElection (L909)
- def ValidPartialMediationElection (L918)
- structure MediationTimeLimitSuspension (L925)
- def ValidMediationTimeLimitSuspension (L938)
- structure MediationConfidentiality (L962)
- def ValidMediationConfidentiality (L970)
- structure MediationCompletionJointMinute (L978)
- def ValidMediationCompletionJointMinute (L989)
- structure MediationFeeAllocation (L1001)
- def ValidMediationFeeAllocation (L1006)
### lean/RuleSpecificModels.lean — Rules 45–46A — execution
**Declarations:** 15  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)
- structure ImmovableExecutionGate (L1014)
- def ValidOrdinaryImmovableExecution (L1018)
- structure ResidentialExecutionApplication (L1021)
- def ValidResidentialExecutionApplication (L1026)
- theorem residential_execution_requires_court_consideration (L1032)
- structure ImmovableExecutionWrit (L1040)
- def ValidImmovableExecutionWrit (L1050)
- structure ImmovableAttachmentProcedure (L1061)
- def ValidImmovableAttachmentProcedure (L1080)
- structure PreferentCreditorSaleNotice (L1099)
- def ValidPreferentCreditorSaleNotice (L1111)
- structure ImmovableSaleTimetable (L1123)
- def ValidImmovableSaleTimetable (L1149)
- structure ImmovableSaleCompletion (L1176)
- def ValidImmovableSaleCompletion (L1215)
### lean/RuleSpecificModels.lean — Rule 48 — taxation review deadline timetable
**Declarations:** 2  
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723).
- structure TaxationReviewTimetable (L1250)
- def ValidTaxationReviewTimetable (L1257)
**Proof boundary:** legacy high-level deadline timetable only; the detailed Rule 48 procedural model is indexed separately below.
### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence
**Declarations:** 36  
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).
- structure Rule8ProvisionalSentenceSummons (L7046)
- def Rule8ValidSummons (L7054)
- theorem rule8_summons_requires_at_least_ten_days (L7062)
- structure Rule8SetDownAndDefence (L7067)
- def Rule8SetDownCompliant (L7078)
- def Rule8CourtMayHearOralEvidence (L7083)
- def Rule8ValidDisputeAffidavit (L7094)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L7099)
- structure Rule8AdmissionForFinalJudgment (L7105)
- def Rule8AdmissionSupportsFinalJudgment (L7112)
- structure Rule8RefusalAndSecurity (L7120)
- def Rule8SecurityCompliant (L7130)
- def Rule8MayEnterPrincipalCase (L7136)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L7140)
- structure Rule8PrincipalCaseNotice (L7146)
- def Rule8PrincipalCaseCompliance (L7155)
- def Rule8DefaultConsequence (L7160)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L7164)
- structure ProvisionalSentenceSummons (L1268)
- def ValidProvisionalSentenceSummons (L1277)
- structure ProvisionalSentenceDefence (L1345)
- def ValidProvisionalSentenceDefence (L1351)
- structure PrincipalCaseEntry (L1358)
- def MayEnterPrincipalCase (L1368)
- def ValidPrincipalCaseEntry (L1373)
- structure ProvisionalSentenceAdmission (L1434)
- def ValidProvisionalSentenceAdmission (L1440)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1446)
- structure ProvisionalSentenceSignatureEvidence (L1468)
- def ValidProvisionalSentenceSignatureEvidence (L1473)
- structure ProvisionalSentenceRefusal (L1497)
- def ValidProvisionalSentenceRefusal (L1505)
- structure ProvisionalSentenceRestitutionSecurity (L1521)
- def ValidProvisionalSentenceRestitutionSecurity (L1527)
- def Rule8CourtExercisesOralEvidencePower (L7086)
- theorem rule8_legacy_evidence_permission_does_not_require_exercise (L7089)
**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions
**Declarations:** 6  
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure ActionConsolidation (L1646)
- def MayConsolidateActions (L1652)
- theorem rule11_no_separate_actions_precludes_consolidation (L7801)
- theorem rule11_nonparty_cannot_apply_for_consolidation (L7808)
- theorem rule11_further_procedure_order_requires_consolidation (L7815)
- theorem rule11_single_judgment_requires_consolidation_order (L7823)
### lean/RuleSpecificModels.lean — Rule 12 — intervention
**Declarations:** 19  
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).
- structure Rule12InterventionApplication (L7834)
- def Rule12InterventionEligible (L7842)
- def Rule12CourtMayGrantIntervention (L7847)
- def Rule12LeaveOrderValid (L7850)
- def Rule12AncillaryOrders (L7853)
- def Rule12AncillaryOrdersValid (L7856)
- def Rule12LeaveNormativeForce (L7859)
- def Rule12AncillaryOrdersNormativeForce (L7860)
- theorem rule12_leave_power_is_discretionary (L7862)
- theorem rule12_ancillary_orders_are_discretionary (L7865)
- theorem rule12_leave_order_requires_eligible_application (L7868)
- theorem rule12_ancillary_orders_require_eligible_application (L7874)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L7880)
- structure InterventionApplication (L1658)
- def MayApplyToIntervene (L1663)
**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.
- theorem rule12_missing_notice_precludes_intervention_eligibility (L7887)
- theorem rule12_ineligible_person_cannot_receive_intervention_leave (L7894)
- theorem rule12_application_outside_proceedings_precludes_eligibility (L7904)
- theorem rule12_ineligible_person_cannot_receive_ancillary_orders (L7911)
### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure
**Declarations:** 39  
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).
- structure Rule13ThirdPartyProcedure (L7922)
- def Rule13SubstantiveGround (L7950)
- def Rule13ServiceAndTimingCompliant (L7954)
- def Rule13DefendedThirdPartyCompliant (L7963)
- def Rule13PartyStatusCompliant (L7968)
- def Rule13ExistingPartyNoticeCompliant (L7971)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L7975)
- theorem rule13_after_close_requires_court_leave (L7982)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L7992)
- structure Rule13StatementRequirements (L19245)
- def Rule13StatementRequirementsCompliant (L19251)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L19258)
- structure Rule13ThirdPartyPleadingRights (L19266)
- def Rule13ThirdPartyPleadingRightsValid (L19274)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L19284)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L19290)
- structure Rule13FurtherPleadingRoleAllocation (L19306)
- def Rule13FurtherPleadingRolesValid (L19314)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L19323)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L19330)
- structure Rule13ExistingPartyThirdPartyNotice (L19337)
- def Rule13ExistingPartyNoticeValid (L19345)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L19352)
- structure Rule13SeparationApplication (L19360)
- def Rule13SeparationApplicationValid (L19369)
- def Rule13SeparationNormativeForce (L19379)
- theorem rule13_separation_power_is_discretionary (L19381)
- theorem rule13_separation_order_requires_application_by_joined_party (L19384)
- theorem rule13_separate_hearing_order_requires_binding_condition (L19392)
- structure ThirdPartyNotice (L1670)
- def ValidThirdPartyNotice (L1681)
**Proof boundary:** captures the substantive gateway, Form 7/sheriff service, copies and filing/service deadline, post-close leave, defended-third-party notice and party status. The added models cover Rule 17/18 statement requirements, third-party plea/exception and liability-contest rights, Rule 24 reconvention restriction, Rule 13(7) role allocation, the existing-party no-second-notice route, and the joined party's separation application with the binding-condition constraint. Separation remains discretionary. Rule 13 is still partial: the models are not yet joined into one stateful third-party proceeding and need adversarial timing, pleading-role and separation tests.
- theorem rule13_registrar_copy_must_exclude_pleadings (L8002)
- theorem rule13_existing_party_copies_must_exclude_pleadings (L8009)
- theorem rule13_defended_notice_requires_immediate_issuer_notification (L8016)
- theorem rule13_contesting_third_party_may_raise_unraised_ground (L19297)
- theorem rule13_no_qualifying_claim_or_issue_precludes_third_party_notice (L8024)
- theorem rule13_third_party_cannot_become_party_without_service (L8034)
- theorem rule13_separation_application_must_be_by_joined_party (L19399)
- theorem rule13_service_makes_third_party_a_party (L8044)
### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations
**Declarations:** 5  
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- inductive LitigantEntity (L1690)
- structure EntityProceeding (L1696)
- def ValidEntityProceeding (L1700)
- structure PartnerParticularsRequest (L1703)
- def ValidPartnerParticularsResponse (L1708)
### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney
**Declarations:** 4  
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure AttorneyRepresentationNotice (L1714)
- def ValidAttorneyRepresentationNotice (L1719)
- structure AttorneyWithdrawal (L1724)
- def ValidAttorneyWithdrawal (L1731)
### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae
**Declarations:** 6  
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure ConstitutionalIssueNotice (L1738)
- def ValidConstitutionalIssueNotice (L1745)
- structure AmicusConsentAdmission (L1752)
- def ValidAmicusConsentAdmission (L1759)
- structure AmicusApplicationWithoutConsent (L1764)
- def ValidAmicusApplicationWithoutConsent (L1771)
### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences
**Declarations:** 15  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
- structure Rule30ApplicationNotice (L1785)
- def ValidRule30ApplicationNotice (L1789)
- structure Rule30HearingOutcome (L1792)
- def ValidRule30HearingOutcome (L1798)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1803)
- structure Rule30OrderCompliance (L1809)
- def ValidRule30OrderCompliance (L1816)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1821)
- structure Rule30ADefaultNotice (L1857)
- def ValidRule30ADefaultNotice (L1867)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1876)
- theorem rule30A_default_notice_must_be_given_by_another_party_to_the_defaulting_party (L1882)
- inductive Rule30ARelief (L1888)
- structure Rule30AApplicationOutcome (L1894)
- def ValidRule30AApplicationOutcome (L1901)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1906)
### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B
**Declarations:** 26  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)
- inductive CourtFilingChannel (L1922)
- inductive EJusticeActivity (L1928)
- def eJusticeActivities (L1937)
- theorem rule1b_application_scope_has_six_enumerated_activities (L1946)
- theorem rule1b_application_scope_has_no_duplicate_activities (L1949)
- structure EJusticeCourtContext (L1952)
- def EJusticeAppliesByDefault (L1958)
- def ValidChannelForExistingCase (L1961)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L1971)
- theorem ejustice_legacy_case_may_remain_conventional (L1981)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L1991)
- structure EJusticeLegacyCaseTransition2026 (L2005)
- def ValidEJusticeLegacyCaseTransition2026 (L2010)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L2018)
- structure EJusticeServiceContext (L2029)
- def ValidEJusticeService (L2042)
- theorem registered_user_service_uses_ejustice_unless_exception (L2051)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L2059)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2070)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2081)
- structure Rule49LeaveApplication2026 (L2091)
- def ValidRule49LeaveApplication2026 (L2105)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2117)
- structure Rule49ReasonsRequest2026 (L2135)
- def ValidRule49ReasonsRequest2026 (L2141)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2148)
### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable
**Declarations:** 23  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
- structure Rule30ChallengeTimeline (L2167)
- def ValidRule30ChallengeTimeline (L2175)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2184)
- def rule30CourtDayDeadlineSpecification (L2199)
- def rule30NoticeDeadlineSpecification (L2210)
- def rule30CurePeriodSpecification (L2214)
- def rule30ApplicationWindowSpecification (L2218)
- def rule30NoticeExpiry (L2222)
- def rule30CureExpiry (L2226)
- def rule30ApplicationExpiry (L2230)
- def gregorianDateOnOrBefore (L2235)
- def gregorianDateStrictlyAfter (L2240)
- structure Rule30ChallengeDates (L2245)
- def ValidRule30ChallengeDates (L2254)
- theorem rule30_notice_expiry_uses_ten_court_days (L2272)
- theorem rule30_cure_expiry_counts_ten_court_days (L2276)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2280)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2284)
- theorem rule30_date_timeline_rejects_late_notice (L2293)
- theorem rule30_date_timeline_rejects_application_after_window (L2302)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2311)
- def ruleCourtDayDeadlineSpecification (L2319)
### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines
**Declarations:** 9  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- def eJusticeContactUpdateDeadlineSpecification (L2336)
- def eJusticeRejectionNoticeDeadlineSpecification (L2346)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2356)
- def eJusticeContactUpdateExpiry (L2366)
- def eJusticeRejectionNoticeExpiry (L2370)
- def eJusticeCorrectedResubmissionExpiry (L2374)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2379)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2384)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2389)
### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates
**Declarations:** 21  
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)
- def isRule6SeasonalExclusionDate (L2399)
- def rule6SeasonalExclusionDatesBetween (L2403)
- def rule6SeasonalExclusionDatesForSearch (L2411)
- def rule6CourtDayDeadlineSpecification (L2418)
- def rule6NoticeToOpposeDeadlineSpecification (L2429)
- def rule6MinimumHearingNoticeSpecification (L2433)
- def rule6AnsweringAffidavitDeadlineSpecification (L2437)
- def rule6SetDownApplicationDeadlineSpecification (L2441)
- def rule6SetDownApplicationExpiry (L2445)
- def rule6ReplyingAffidavitDeadlineSpecification (L2450)
- def rule6SeasonalDeadlineExpiry (L2454)
- def rule6MinimumHearingDate (L2462)
- def rule6NoticeToOpposeExpiry (L2466)
- def rule6AnsweringAffidavitExpiry (L2469)
- def rule6ReplyingAffidavitExpiry (L2474)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2479)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2484)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2488)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2492)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2496)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2500)
### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines
**Declarations:** 28  
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)
- def rule17CombinedSummonsPleadingDeadlineSpecification (L2514)
- def rule17CombinedSummonsPleadingExpiry (L2518)
- def isRule26SeasonalExclusionDate (L2523)
- def rule26SeasonalExclusionDatesBetween (L2527)
- def rule26SeasonalExclusionDatesForSearch (L2535)
- def rule26BarNoticeDeadlineSpecification (L2542)
- def rule26BarNoticeExpiry (L2552)
- def rule35DiscoveryDeadlineSpecification (L2559)
- def rule35DiscoveryExpiry (L2563)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2567)
- def rule35AdditionalDocumentResponseExpiry (L2571)
- def rule43RespondentReplyDeadlineSpecification (L2576)
- def rule43RespondentReplyExpiry (L2580)
- def rule43HearingNoticeLeadTimeSpecification (L2585)
- def rule43HearingNoticeLatestDate (L2589)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2594)
- def rule58ClaimParticularsEarliestDate (L2598)
- def rule58CourtApplicationMinimumPeriodSpecification (L2603)
- def rule58CourtApplicationEarliestDate (L2607)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2612)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2616)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2621)
- theorem rule35_discovery_period_is_20_court_days (L2625)
- theorem rule35_additional_document_response_is_10_court_days (L2629)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2633)
- theorem rule43_hearing_requires_10_court_days_notice (L2637)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2641)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2645)
### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines
**Declarations:** 54  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
- def rule28ObjectionDeadlineSpecification (L2654)
- def rule28ObjectionExpiry (L2658)
- def rule28LeaveApplicationDeadlineSpecification (L2662)
- def rule28LeaveApplicationExpiry (L2666)
- def rule28UnopposedAmendmentDeadlineSpecification (L2671)
- def rule28UnopposedAmendmentExpiry (L2675)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2684)
- def rule28CourtAuthorisedAmendmentExpiry (L2688)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2693)
- def rule28ConsequentialAdjustmentExpiry (L2697)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2702)
- def rule29TrialSetDownNoticeExpiry (L2706)
- def rule34OfferAcceptanceDeadlineSpecification (L2711)
- def rule34OfferAcceptanceExpiry (L2715)
- def rule34PerformanceDeadlineSpecification (L2720)
- def rule34PerformanceExpiry (L2724)
- def rule34JudgmentApplicationNoticeSpecification (L2729)
- def rule34JudgmentApplicationEarliestDate (L2733)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2738)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2742)
- def rule37PlaintiffPretrialNoticeSpecification (L2747)
- def rule37PlaintiffPretrialNoticeExpiry (L2751)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2756)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2760)
- def rule37ConferenceLatestDateSpecification (L2765)
- def rule37ConferenceLatestDate (L2769)
- def rule37PretrialDocumentsLatestDateSpecification (L2774)
- def rule37PretrialDocumentsLatestDate (L2778)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2783)
- def rule38WitnessDocumentLodgementExpiry (L2787)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L2792)
- def rule38NoticeOfDocumentAvailabilityExpiry (L2796)
- def rule38ThingLocationResponseDeadlineSpecification (L2801)
- def rule38ThingLocationResponseExpiry (L2805)
- def rule38ThingInspectionNoticeDeadlineSpecification (L2810)
- def rule38ThingInspectionNoticeExpiry (L2814)
- theorem rule28_objection_period_is_10_court_days (L2819)
- theorem rule28_leave_application_period_is_10_court_days (L2823)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L2827)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L2831)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L2835)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L2839)
- theorem rule34_offer_acceptance_period_is_15_court_days (L2843)
- theorem rule34_performance_period_is_10_court_days (L2847)
- theorem rule34_judgment_application_requires_5_court_days_notice (L2851)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L2855)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L2859)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L2863)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L2867)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L2871)
- theorem rule38_document_lodgement_period_is_10_court_days (L2875)
- theorem rule38_document_availability_notice_is_5_court_days (L2879)
- theorem rule38_thing_location_response_is_10_court_days (L2883)
- theorem rule38_thing_inspection_notice_is_5_court_days (L2887)
### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines
**Declarations:** 24  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
- def rule47SecurityFurnishingDeadlineSpecification (L2893)
- def rule47SecurityFurnishingExpiry (L2897)
- def rule48TaxationReviewNoticeDeadlineSpecification (L2902)
- def rule48TaxationReviewNoticeExpiry (L2906)
- def rule48StatedCaseSupplyDeadlineSpecification (L2911)
- def rule48StatedCaseSupplyExpiry (L2915)
- def rule48PartySubmissionsDeadlineSpecification (L2920)
- def rule48PartySubmissionsExpiry (L2924)
- def rule48TaxingMasterReportDeadlineSpecification (L2929)
- def rule48TaxingMasterReportExpiry (L2933)
- def rule48FurtherSubmissionsDeadlineSpecification (L2938)
- def rule48FurtherSubmissionsExpiry (L2942)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L2947)
- def rule49ACriminalAppealNoticeExpiry (L2951)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L2956)
- def rule51CriminalAppealHearingNoticeLatestDate (L2960)
- theorem rule47_security_must_be_furnished_within_10_court_days (L2965)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L2969)
- theorem rule48_stated_case_supply_period_is_20_court_days (L2973)
- theorem rule48_party_submissions_period_is_15_court_days (L2977)
- theorem rule48_taxing_master_report_period_is_20_court_days (L2981)
- theorem rule48_further_submissions_period_is_10_court_days (L2985)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L2989)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L2993)
### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar
**Declarations:** 36  
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)
- def rule46ReservePriceStipulationDeadlineSpecification (L3003)
- def rule46ReservePriceStipulationExpiry (L3007)
- def rule46SaleAfterAttachmentMinimumSpecification (L3012)
- def rule46SaleEarliestDate (L3016)
- def rule46SalePublicationEarliestLeadTimeSpecification (L3021)
- def rule46SalePublicationLatestLeadTimeSpecification (L3025)
- def rule46SalePublicationEarliestDate (L3029)
- def rule46SalePublicationLatestDate (L3034)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L3039)
- def rule46SheriffNoticeToCreditorsLatestDate (L3043)
- def rule46ConditionsPreparationLeadTimeSpecification (L3048)
- def rule46ConditionsPreparationLatestDate (L3052)
- def rule46FurtherConditionsLeadTimeSpecification (L3057)
- def rule46FurtherConditionsLatestDate (L3061)
- def rule46ConditionsSettlementLeadTimeSpecification (L3066)
- def rule46ConditionsSettlementLatestDate (L3070)
- def rule46ConditionsInspectionLeadTimeSpecification (L3075)
- def rule46ConditionsInspectionStartDate (L3079)
- def rule46ConditionsServiceLeadTimeSpecification (L3084)
- def rule46ConditionsServiceLatestDate (L3088)
- def rule46ConditionsModificationLeadTimeSpecification (L3093)
- def rule46ConditionsModificationLatestDate (L3097)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3102)
- def rule46ModificationApplicationNoticeExpiry (L3112)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3117)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3121)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3125)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3129)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3133)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3137)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3141)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3145)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3149)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3153)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3157)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3161)
### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines
**Declarations:** 120  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
- def rule36MedicalExaminationLeadTimeSpecification (L3168)
- def rule36MedicalExaminationEarliestDate (L3172)
- def rule36ExaminationObjectionDeadlineSpecification (L3177)
- def rule36ExaminationObjectionExpiry (L3181)
- def rule36MedicalRecordsDeadlineSpecification (L3186)
- def rule36MedicalRecordsExpiry (L3190)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3195)
- def rule36ReportExistenceNoticeExpiry (L3199)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3204)
- def rule36PlaintiffExpertNoticeExpiry (L3208)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3213)
- def rule36DefendantExpertNoticeExpiry (L3217)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3222)
- def rule36PlaintiffExpertSummaryExpiry (L3226)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3231)
- def rule36DefendantExpertSummaryExpiry (L3235)
- def rule36JointExpertMinuteDeadlineSpecification (L3240)
- def rule36JointExpertMinuteExpiry (L3244)
- def rule36PlanNoticeDeadlineSpecification (L3249)
- def rule36PlanNoticeExpiry (L3253)
- def rule36PlanAdmissionDeadlineSpecification (L3258)
- def rule36PlanAdmissionExpiry (L3262)
- def rule41AMediationCompletionDeadlineSpecification (L3267)
- def rule41AMediationCompletionExpiry (L3271)
- def rule41AMediationJointMinuteDeadlineSpecification (L3276)
- def rule41AMediationJointMinuteExpiry (L3280)
- def rule41AExtensionNoticeDeadlineSpecification (L3285)
- def rule41AExtensionNoticeExpiry (L3289)
- def rule45MovableSaleMinimumPeriodSpecification (L3294)
- def rule45MovableSaleEarliestDate (L3298)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3303)
- def rule45SheriffSaleNoticeLatestDate (L3307)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3312)
- def rule45SheriffSecondSaleNoticeLatestDate (L3316)
- def rule46ARespondentOppositionDeadlineSpecification (L3321)
- def rule46ARespondentOppositionExpiry (L3325)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3330)
- def rule46AEarliestHearingDate (L3334)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3340)
- def rule57CuratorAndMasterNoticeLatestDate (L3344)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3349)
- def rule68SheriffAccountTaxationRequestExpiry (L3353)
- def rule70TaxationInspectionPeriodSpecification (L3358)
- def rule70TaxationInspectionPeriodExpiry (L3362)
- def rule70TaxationObjectionDeadlineSpecification (L3370)
- def rule70TaxationObjectionExpiry (L3374)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3382)
- def rule70TaxationHearingNoticeLatestDate (L3386)
- structure Rule70TaxationDateContext (L3391)
- def rule70TaxationDatePermitted (L3399)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3405)
- theorem rule36_exam_objection_period_is_5_court_days (L3409)
- theorem rule36_medical_records_period_is_10_court_days (L3413)
- theorem rule36_report_notice_period_is_5_court_days (L3417)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3421)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3425)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3429)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3433)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3437)
- theorem rule36_plan_notice_period_is_60_court_days (L3441)
- theorem rule36_plan_admission_period_is_10_court_days (L3445)
- theorem rule41a_mediation_period_is_30_court_days (L3449)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3453)
- theorem rule41a_extension_notice_period_is_5_court_days (L3457)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3461)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3465)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3469)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3473)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3477)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3481)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3485)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3489)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3493)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3497)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3501)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3509)
- def rule36ExaminationReportDeadlineSpecification (L3521)
- def rule36ExaminationReportExpiry (L3531)
- def rule37BSetDownDeadlineSpecification (L3536)
- def rule37BSetDownExpiry (L3546)
- def rule37BRegistrarNoticeDeadlineSpecification (L3551)
- def rule37BRegistrarNoticeExpiry (L3561)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3566)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3570)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3574)
- theorem rule36_examination_report_period_is_two_calendar_months (L3578)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3582)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3586)
- def rule49AppellantSetDownDeadlineSpecification (L3590)
- def rule49RespondentSetDownDeadlineSpecification (L3594)
- def rule49AppellantSetDownExpiry (L3598)
- def rule49RespondentSetDownExpiry (L3603)
- structure Rule49SetDownDateTimeline (L3609)
- def ValidRule49SetDownDateTimeline (L3616)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3632)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3636)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3640)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3647)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3654)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3661)
- def rule49HearingNoticeLeadTimeSpecification (L3672)
- def rule49AppellantHeadsLeadTimeSpecification (L3676)
- def rule49RespondentHeadsLeadTimeSpecification (L3680)
- def rule49HearingNoticeLatestDate (L3684)
- def rule49AppellantHeadsLatestDate (L3689)
- def rule49RespondentHeadsLatestDate (L3694)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3699)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3703)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3707)
- def rule49LeaveApplicationDeadlineSpecification (L3711)
- def rule49LeaveExpiryFromOrder (L3715)
- def rule49LeaveExpiryFromReasons (L3719)
- structure Rule49LeaveApplicationDates (L3723)
- def ValidRule49LeaveApplicationDates (L3731)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L3753)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L3757)
- theorem rule49_leave_application_valid_on_order_deadline (L3761)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L3769)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L3777)
- theorem rule49_leave_application_requires_granted_extension_deadline (L3785)
### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls
**Declarations:** 13  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure EJusticeDocumentUpload2026 (L3801)
- def ValidEJusticeDocumentUpload2026 (L3821)
- structure EJusticeHyperlinkUse (L3841)
- def ValidEJusticeHyperlinkUse (L3848)
- structure EJusticeTechnicalFailure (L3854)
- def ValidEJusticeTechnicalFailure (L3861)
- structure EJusticeFilingReceipt (L3866)
- def ValidEJusticeFilingReceipt (L3873)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L3879)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L3886)
- structure EJusticeRejectedDocument (L3893)
- def ValidEJusticeRejectedDocument (L3900)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L3906)
### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls
**Declarations:** 48  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)
- structure Rule49SetDown2026 (L3920)
- def ValidRule49SetDown2026 (L3928)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L3939)
- theorem rule49_appellant_setdown_application_within_60_days (L3945)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L3951)
- structure Rule49AppealRecord2026 (L3959)
- def ValidRule49AppealRecord2026 (L3974)
- structure Rule49AppealHeads2026 (L3986)
- def ValidRule49AppealHeads2026 (L3998)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L4007)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L4014)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L4073)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L4087)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L4105)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L4114)
- structure Rule49RegistrarSetDown2026 (L4126)
- def ValidRule49RegistrarSetDown2026 (L4132)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4138)
- structure Rule49LapseConfirmation2026 (L4147)
- def ValidRule49LapseConfirmation2026 (L4152)
- theorem rule49_confirmation_application_requires_lapse (L4160)
- structure Rule49Reinstatement2026 (L4166)
- def ValidRule49Reinstatement2026 (L4172)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4179)
- inductive Rule49IntellectualPropertyAppealAct (L4191)
- inductive Rule49IntellectualPropertyAgentType (L4196)
- structure Rule49IntellectualPropertyAgentService (L4201)
- def ValidRule49IntellectualPropertyAgentService (L4207)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4217)
- structure Rule49StatutoryAppealScope2026 (L4228)
- def ValidRule49StatutoryAppealScope2026 (L4235)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4244)
- structure Rule49UrgentAppealDirection2026 (L4252)
- def ValidRule49UrgentAppealDirection2026 (L4258)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4265)
- structure Rule49SpecialCaseAppeal2026 (L4279)
- def ValidRule49SpecialCaseAppeal2026 (L4287)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4296)
- theorem rule49_court_may_require_whole_record_in_special_case (L4305)
- structure Rule49RecordOmissionAgreement2026 (L4314)
- def ValidRule49RecordOmissionAgreement2026 (L4324)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4336)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4346)
- theorem rule49_court_may_require_whole_record_after_omissions (L4353)
- structure Rule49LeaveApplicationSetDown2026 (L4024)
- def ValidRule49LeaveApplicationSetDown2026 (L4032)
- structure Rule49RespondentCrossAppealSetDown2026 (L29374)
- def ValidRule49RespondentCrossAppealSetDown2026 (L29380)
### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties
**Declarations:** 4  
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure EJusticeRegisteredUserDuties (L4365)
- def ValidEJusticeRegisteredUserDuties (L4372)
- structure EJusticeServiceDeskAssistance (L4379)
- def ValidEJusticeServiceDeskAssistance (L4389)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A
**Declarations:** 12  
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)
- inductive Rule4AServiceMethod2026 (L4404)
- structure Rule4ASubsequentService2026 (L4411)
- def ValidRule4ASubsequentService2026 (L4422)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4433)
- structure Rule6UrgentOrderReconsideration2026 (L4454)
- def ValidRule6UrgentOrderReconsideration2026 (L4463)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4469)
- structure Rule37DocumentPreparationAllocation2026 (L4478)
- def ValidRule37DocumentPreparationAllocation2026 (L4484)
- inductive Rule37AConferenceMethod2026 (L4491)
- structure Rule37ACaseManagementConference2026 (L4496)
- def ValidRule37ACaseManagementConference2026 (L4508)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62
**Declarations:** 54  
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)
- structure Rule49ACriminalAppealNotice2026 (L4526)
- def ValidRule49ACriminalAppealNotice2026 (L4536)
- structure Rule49ACriminalRecord2026 (L4548)
- def ValidRule49ACriminalRecord2026 (L4571)
- structure Rule50AppealSetDown2026 (L4790)
- def ValidRule50AppealSetDown2026 (L4807)
- theorem rule50_appellant_setdown_application_within_40_days (L4830)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L4838)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L4848)
- def rule50AppellantSetDownDeadlineSpecification (L4858)
- def rule50RespondentSetDownDeadlineSpecification (L4862)
- def rule50AppellantSetDownExpiry (L4866)
- def rule50RespondentSetDownExpiry (L4870)
- structure Rule50SetDownDateTimeline (L4874)
- def ValidRule50SetDownDateTimeline (L4884)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L4903)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L4907)
- theorem rule50_appellant_may_apply_on_day_forty (L4911)
- theorem rule50_appellant_cannot_apply_after_day_forty (L4921)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L4931)
- theorem rule50_respondent_may_apply_on_day_forty_one (L4941)
- theorem rule50_respondent_may_apply_on_day_sixty (L4951)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L4961)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L4971)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L4975)
- inductive Rule51ServiceChannel2026 (L4979)
- structure Rule51NoticeService2026 (L4986)
- def ValidRule51NoticeService2026 (L4993)
- structure Rule51IncarceratedAppellantNotice2026 (L5002)
- def ValidRule51IncarceratedAppellantNotice2026 (L5009)
- structure Rule52ReservedQuestionRecord2026 (L5018)
- def ValidRule52ReservedQuestionRecord2026 (L5032)
- structure Rule53ReviewRecordAccess2026 (L5060)
- def ValidRule53ReviewRecordAccess2026 (L5085)
- def rule53RecordDispatchDeadlineSpecification (L5314)
- def rule53RecordDispatchExpiry (L5318)
- structure Rule53RecordDispatchDates (L5322)
- def ValidRule53RecordDispatchDates (L5329)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L5337)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5341)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5348)
- structure Rule62CourtFileAndBundle2026 (L5636)
- def ValidRule62CourtFileAndBundle2026 (L5657)
- structure EJusticeTrialExhibit2026 (L5681)
- def ValidEJusticeTrialExhibit2026 (L5688)
- structure EJusticeSystemScope2026 (L5696)
- def ValidEJusticeSystemScope2026 (L5705)
- structure EJusticeRegisteredUserReceipt2026 (L5711)
- def ValidEJusticeRegisteredUserReceipt2026 (L5721)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5732)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L5739)
- theorem ejustice_registered_email_service_is_deemed_service (L5745)
- structure EJusticeAdjudication2026 (L5753)
- def ValidEJusticeAdjudication2026 (L5758)
### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B
**Declarations:** 28  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)
- structure Rule49AppealSecurityApplication2026 (L5767)
- def ValidRule49AppealSecurityApplication2026 (L5774)
- theorem rule49_security_requires_good_cause_application (L5784)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L5792)
- inductive Rule54IndictmentIssuer2026 (L5801)
- inductive Rule54NoticeAndDeliveryActor2026 (L5811)
- structure Rule54IndictmentProcess2026 (L5817)
- def ValidRule54IndictmentProcess2026 (L5831)
- inductive Rule54SubpoenaIssuer2026 (L5877)
- inductive Rule54SubpoenaServiceMethod2026 (L5883)
- inductive Rule54AgreedCopyTransmission2026 (L5891)
- structure Rule54CriminalSubpoena2026 (L5900)
- def Rule54ServiceMethodConditions2026 (L5933)
- def ValidRule54CriminalSubpoena2026 (L5943)
- theorem rule54_substituted_service_requires_qualified_recipient (L5973)
- theorem rule54_affixing_requires_closed_premises (L5984)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L5996)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L6007)
- def rule54IndictmentProcessFixture (L5850)
- theorem rule54_indictment_workflow_requires_writ_notice_delivery_and_copies (L5864)
- structure Rule54ChangeOfTrialPlace2026 (L6018)
- def ValidRule54ChangeOfTrialPlace2026 (L6025)
- def rule54ChangeOfTrialPlaceDeclinedFixture (L6033)
- theorem rule54_change_of_trial_place_application_requires_notice_and_authorised_applicant (L6040)
- structure Rule54CommittedForSentence2026 (L6051)
- def ValidRule54CommittedForSentence2026 (L6056)
- structure Rule54UnpaidContemptFineWarrant2026 (L6061)
- def ValidRule54UnpaidContemptFineWarrant2026 (L6068)
### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504
**Declarations:** 2  
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure ClassActionDefinition2025 (L6081)
- def ValidClassActionDefinition2025 (L6088)
### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices
**Declarations:** 4  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
- structure Rule41AMediationElectionNotice2025 (L6101)
- def ValidRule41AMediationElectionNotice2025 (L6118)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L24683)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L24693)
### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway
**Declarations:** 7  
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.
- structure Rule8RestitutionSecurityDemand (L1542)
- def ValidRule8RestitutionSecurityDemand (L1548)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1554)
- structure Rule8PrincipalCaseGateway (L1561)
- def MayEnterRule8PrincipalCase (L1568)
- theorem rule8_principal_case_requires_payment_or_security_default (L1573)
- theorem rule8_security_default_is_not_inferred_without_demand (L1580)
### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents
**Declarations:** 3  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- structure Rule8IssuanceAndDocuments (L1290)
- def ValidRule8IssuanceAndDocuments (L1297)
- theorem rule8_3_requires_all_foundation_documents_served (L1303)
### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline
**Declarations:** 3  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- structure Rule8PlaintiffSetDown (L1309)
- def ValidRule8PlaintiffSetDown (L1313)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1316)
### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response
**Declarations:** 3  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- structure Rule8DefendantResponse (L1322)
- def ValidRule8DefendantResponse (L1329)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1336)
### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence
**Declarations:** 4  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- structure Rule8PrincipalCasePleadingSequence (L1386)
- def ValidRule8PrincipalCasePleadingSequence (L1396)
- theorem rule8_11_timely_notice_deems_combined_summons (L1412)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1421)
### lean/RuleSpecificModels.lean — Rule 8(6) — admission and judgment
**Declarations:** 4  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1450)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1457)
- def Rule8AdmissionJudgmentNormativeForce (L1463)
- theorem rule8_6_judgment_power_is_discretionary (L1465)
### lean/RuleSpecificModels.lean — Rule 8(8) — refusal discretion
**Declarations:** 4  
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
- def Rule8RefusalPleaOrderNormativeForce (L1512)
- def Rule8RefusalCostsOrderNormativeForce (L1513)
- theorem rule8_8_plea_order_power_is_discretionary (L1515)
- theorem rule8_8_costs_order_power_is_discretionary (L1518)
### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion
**Declarations:** 5  
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.
- structure Rule8OralEvidenceDiscretion (L1480)
- def MayHearRule8OralEvidence (L1484)
- def Rule8OralEvidenceNormativeForce (L1487)
- theorem rule8_oral_evidence_power_is_discretionary (L1489)
- theorem rule8_oral_evidence_requires_relevant_issue (L1492)
### Rules 53 and 57A — regression fixtures
**Rule/source references:** [Rule 53 current overlay and procedure](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 57A supplied text](../Uniform-Rules-of-Court.md).
**Declarations:** 2 shared regression fixtures.
- def rule53ReviewProcedureFixture (L34944)
- def rule57APOCAApplicationFixture (L35099)
### lean/RuleSpecificModels.lean — Rule 57 — curatorship, final hearings, attendance, orders and release
**Declarations:** 18
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
- structure Rule57HearingDispensation (L16695)
- def Rule57HearingDispensationCompliant (L16703)
- structure Rule57FinalHearingSetDown (L16712)
- def Rule57FinalHearingSetDownCompliant (L16722)
- structure Rule57HearingAttendance (L16733)
- def Rule57HearingAttendanceCompliant (L16741)
- structure Rule57FinalOrder (L16753)
- def Rule57FinalOrderCompliant (L16767)
- structure Rule57SeparateCuratorAppointments (L16781)
- def Rule57SeparateCuratorAppointmentsCompliant (L16786)
- structure Rule57ReleaseNoticeAndMasterReport (L16794)
- def Rule57ReleaseNoticeAndMasterReportCompliant (L16804)
- def rule57HearingDispensationFixture (L35171)
- def rule57FinalHearingSetDownFixture (L35204)
- def rule57HearingAttendanceFixture (L35255)
- def rule57FinalOrderFixture (L35288)
- def rule57SeparateCuratorAppointmentsFixture (L35328)
- def rule57ReleaseNoticeAndMasterReportFixture (L35362)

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
**Declarations:** 4  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)
- structure DeclarationRequirement (L68)
- def ValidDeclaration (L80)
- theorem declaration_contents_follow_when_delivered (L90)
### lean/CivilActionSequenceModels.lean — Rule 21 — further particulars
**Declarations:** 9  
**Rule/source references:** [Rule 21, source transcription lines 1801–1830](../Uniform-Rules-of-Court.md#L1801-L1830).
- structure FurtherParticularsRequest (L110)
- def LegacyRule21SignatureCompliant (L131)
- def Rule21CourtRemedyAvailable (L137)
- def LegacyRule21CourtOrderCompliant (L141)
- def LegacyRule21CostsReviewCompliant (L144)
- def LegacyRule21WastedCostsNormativeForce (L147)
- theorem legacy_rule21_wasted_costs_power_is_discretionary (L149)
- def ValidFurtherParticularsRequest (L152)
- theorem further_particulars_are_confined_to_necessity (L157)

### lean/CivilActionSequenceModels.lean — Rule 22 — plea
**Declarations:** 4  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
- structure PleaContent (L168)
- def ValidPleaContent (L174)
- def DeemedAdmitted (L182)
- theorem unaddressed_allegation_is_deemed_admitted (L185)
### lean/CivilActionSequenceModels.lean — Rule 23 — exceptions and striking out
**Declarations:** 4  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
- structure VaguePleadingException (L192)
- def ValidVaguePleadingException (L199)
- structure ExceptionGround (L206)
- def IsRule23ExceptionGround (L210)
### lean/CivilActionSequenceModels.lean — Rule 24 — claim in reconvention
**Declarations:** 4  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
- structure Reconvention (L215)
- def ValidReconvention (L222)
- structure ThirdPartyReconvention (L227)
- def ValidThirdPartyReconvention (L231)
### lean/CivilActionSequenceModels.lean — Rule 25 — replication and subsequent pleadings
**Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
- structure ReplicationTiming (L236)
- def ValidReplicationTiming (L243)
- theorem replication_deadline_is_fifteen_days (L249)
### lean/CivilActionSequenceModels.lean — Rule 26 — barring
**Declarations:** 3  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
- structure PleadingDefault (L257)
- def IsBarredUnderRule26 (L266)
- theorem rule26_notice_default_requires_five_days (L272)
### lean/CivilActionSequenceModels.lean — Rule 27 — extension, abridgement and condonation
**Declarations:** 3  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
- structure Rule27Relief (L283)
- def CourtMayGrantRule27Relief (L289)
- def Rule27ReliefGranted (L293)
### lean/CivilActionSequenceModels.lean — Rule 28 — amendment
**Declarations:** 4  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
- structure ProposedAmendment (L298)
- def UnopposedAmendmentMayBeEffected (L307)
- def OpposedAmendmentMaySeekLeave (L311)
- def CourtAuthorisedAmendmentTimely (L315)
### lean/CivilActionSequenceModels.lean — Rule 29 — close of pleadings and trial set-down
**Declarations:** 4  
**Rule/source references:** [Rule 29, source line 2050](../Uniform-Rules-of-Court.md#L2050)
- inductive PleadingsClosureGround (L321)
- structure TrialSetDownNotice (L328)
- def ValidTrialSetDownNotice (L334)
- theorem trial_date_notice_due_within_ten_days (L339)
### lean/CivilActionSequenceModels.lean — Rule 31 — confession and default judgment
**Declarations:** 22  
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)
- structure NonLiquidatedDefaultJudgment (L347)
- def MaySeekNonLiquidatedDefaultJudgment (L353)
- structure RescissionForGoodCause (L359)
- def MayApplyForRule31Rescission (L365)
- structure Rule31Confession (L654)
- def ValidRule31Confession (L662)
- theorem rule31_confession_requires_independent_witness_or_affidavit (L670)
- structure Rule31HearingSetDown (L676)
- def ValidRule31HearingSetDown (L685)
- theorem rule31_nonliquidated_default_requires_evidence (L692)
- inductive Rule31RegistrarDisposition (L696)
- structure Rule31RegistrarApplication (L705)
- def ValidRule31RegistrarApplication (L713)
- def Rule31RegistrarMustReferToCourt (L718)
- theorem rule31_residential_execution_must_be_referred (L721)
- structure Rule31RegistrarReconsideration (L726)
- def ValidRule31RegistrarReconsideration (L731)
- structure Rule31ConsentRescission (L736)
- def MaySeekRule31ConsentRescission (L741)
- structure Rule31PaidRescission (L745)
- def MaySeekRule31PaidRescission (L756)
- theorem rule31_paid_rescission_requires_full_payment_and_proof (L764)
### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment
**Declarations:** 31  
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)
- inductive SummaryJudgmentClaim (L370)
- structure SummaryJudgmentApplication (L377)
- def MayApplyForSummaryJudgment (L383)
- structure Rule32PlaintiffAffidavit (L386)
- def ValidRule32PlaintiffAffidavit (L395)
- theorem rule32_affidavit_must_verify_cause_and_amount (L400)
- structure Rule32LiquidDocumentSetDown (L404)
- def ValidRule32LiquidDocumentSetDown (L410)
- theorem rule32_liquid_document_requires_copy_and_fifteen_days (L414)
- structure Rule32DefendantSecurity (L421)
- def ValidRule32Security (L425)
- structure Rule32BonaFideDefenceEvidence (L428)
- def ValidRule32DefenceAffidavit (L436)
- theorem rule32_defence_affidavit_requires_five_days_and_full_disclosure (L441)
- structure Rule32OralDefenceEvidence (L448)
- def ValidRule32OralDefenceEvidence (L455)
- def Rule32DefendantHasShownEntitlementToDefend (L460)
- theorem rule32_valid_security_is_defence_route (L467)
- structure Rule32EvidenceLimits (L473)
- def ValidRule32EvidenceLimits (L478)
- def Rule32CourtMayQuestionOralWitness (L481)
- inductive Rule32Disposition (L484)
- structure Rule32PartialClaimDisposition (L492)
- def ValidRule32PartialClaimDisposition (L498)
- structure Rule32LeaveTerms (L569)
- def ValidRule32LeaveTerms (L576)
- inductive Rule32CostOrder (L580)
- structure Rule32Costs (L587)
- def Rule32PlaintiffAbuseCostGround (L595)
- def Rule32PlaintiffPostTrialCostGround (L598)
- inductive Rule32Subrule8AStatus (L648)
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
- structure Rule37PreTrialDirectionAmendment (L3662)
- def Rule37CourtMayAmendPreTrialDirection (L3666)
- def ValidRule37PreTrialDirectionAmendment (L3670)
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
- structure RefereeReferral (L1041)
- def ValidRefereeReferral (L1062)
- structure RefereeInvestigationReport (L1080)
- def ValidRefereeInvestigationReport (L1087)
- def CourtMayDetermineRefereeRemuneration (L1095)
**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.
### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission
**Declarations:** 3  
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)
- inductive Rule42Ground (L1200)
- structure Rule42Application (L1206)
- def ValidRule42Application (L1214)
**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.
### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief
**Declarations:** 8  
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)
- inductive InterimMatrimonialRelief (L1223)
- structure Rule43Application (L1230)
- def Rule43RespondentBarred (L1248)
- def ValidRule43Papers (L1251)
- structure Rule43SummaryHearing (L1265)
- def ValidRule43SummaryHearing (L1275)
- structure Rule43VariationApplication (L1282)
- def ValidRule43VariationApplication (L1288)
### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service
**Declarations:** 2  
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)
- structure MatrimonialProcessService (L1296)
- def ValidMatrimonialProcessService (L1301)
### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence
**Declarations:** 4  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
- structure MedicalExaminationNotice (L1308)
- def ValidMedicalExaminationNotice (L1325)
- structure ExpertEvidenceNotice (L1338)
- def ValidExpertEvidenceNotice (L1351)
### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden
**Declarations:** 42  
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)
- structure TrialNonAppearance (L1365)
- def Rule39PlaintiffAbsentRemedy (L1380)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L1383)
- def Rule39DefendantAbsentClaimProof (L1387)
- def Rule39DefaultingDefendantMayAppear (L1395)
- structure TrialAbsolutionApplication (L1402)
- def ValidTrialAbsolutionApplication (L1414)
- structure TrialOnusRuling (L1426)
- def ValidTrialOnusRuling (L1433)
- structure TrialSplitOnusSequence (L1439)
- def ValidTrialSplitOnusSequence (L1454)
- structure TrialThirdPartySequence (L1469)
- def ValidTrialThirdPartySequence (L1478)
- structure TrialClosingAddresses (L1487)
- def ValidTrialClosingAddresses (L1493)
- structure TrialWitnessAdvocateLimit (L1498)
- def ValidTrialWitnessAdvocateLimit (L1503)
- structure TrialProceedingsRecord (L1507)
- def ValidTrialProceedingsRecord (L1522)
- structure TrialStenographerOath (L1534)
- def ValidTrialStenographerOath (L1540)
- structure TrialTransferToMagistratesCourt (L1545)
- def ValidTrialTransferToMagistratesCourt (L1552)
- structure TrialCostsPenalty (L1559)
- def ValidTrialCostsPenalty (L1567)
- structure TrialPlaintiffAbsentOutcome (L1576)
- def ValidTrialPlaintiffAbsentOutcome (L1584)
- def CourtMayGrantFinalJudgmentForDefendant (L1590)
- structure TrialClaimRoleEquivalence (L1595)
- def ValidTrialClaimRoleEquivalence (L1600)
- structure TrialOpeningStatement (L1606)
- def ValidTrialOpeningStatement (L1611)
- structure TrialProcedureVariation (L1615)
- def ValidTrialProcedureVariation (L1619)
- structure TrialJudgeAdvocateConference (L1623)
- def ValidTrialJudgeAdvocateConference (L1628)
- structure Rule39ClosingReplyLimit (L3821)
- def ValidRule39ClosingReplyLimit (L3829)
- structure Rule39ThirdPartyEvidenceOrder (L3837)
- def ValidRule39ThirdPartyEvidenceOrder (L3850)
- structure Rule39RecordCertificationAndTranscript (L3863)
- def ValidRule39RecordCertificationAndTranscript (L3878)
### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement
**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)
- structure WithdrawalOfProceedings (L1636)
- def ValidWithdrawal (L1643)
- structure WrittenSettlementEnforcement (L1647)
- def MayApplyForSettlementJudgment (L1655)
- structure WithdrawalCosts (L1663)
- def ValidWithdrawalCosts (L1671)
- structure AbandonmentOfJudgment (L1680)
- def ValidAbandonmentOfJudgment (L1687)
- structure SettlementOrPostponementNotice (L1695)
- def ValidSettlementOrPostponementNotice (L1699)
- structure Rule42VariationScope (L1705)
- def ValidRule42VariationScope (L1712)
- structure Rule47SecurityOrder (L1719)
- def ValidRule47SecurityOrder (L1736)
- structure ExecutionCostsOnWrit (L1750)
- def ValidExecutionCostsOnWrit (L1757)
- structure MovableExecutionDistribution (L1764)
- def ValidMovableExecutionDistribution (L1776)
- structure MovableAttachmentCustody (L1790)
- def ValidMovableAttachmentCustody (L1798)
- structure SheriffReturnAndInventory (L1807)
- def ValidSheriffReturnAndInventory (L1811)
- structure IncorporealAttachment (L1816)
- def ValidIncorporealAttachment (L1828)
- structure GarnisheeDebtAttachment (L1839)
- def ValidGarnisheeDebtAttachment (L1860)
- structure ResidentialExecutionSafeguards (L1878)
- def ValidResidentialExecutionSafeguards (L1910)
### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts
**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)
- structure MagistratesCivilAppeal (L1941)
- def ValidMagistratesCivilAppeal (L1953)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1966)
### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice
**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)
- structure ReviewApplication (L1976)
- def ValidReviewApplication (L1984)
### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders
**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)
- structure OrderSuspension (L1994)
- def ValidOrderSuspension (L2000)
### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs
**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
- structure SecurityForCostsDemand (L2007)
- def MayApplyForSecurityOrder (L2014)
- structure Rule47RegistrarAmountDecision (L2023)
- def Rule47RegistrarAmountDecisionCompliant (L2028)
- structure Rule47SecurityApplicationAndRemedy (L2033)
- def Rule47SecurityApplicationAndRemedyCompliant (L2044)
- structure Rule47SecurityFormAndIncrease (L2055)
- def Rule47SecurityFormAndIncreaseCompliant (L2065)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L2076)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L2083)
### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation
**Declarations:** 16  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)
- structure SwornTranslatorAdmission (L2188)
- def ValidSwornTranslatorAdmission (L2194)
- structure ForeignLanguageDocument (L2199)
- def ValidForeignDocumentTranslation (L2206)
- structure CourtInterpreter (L2212)
- def ValidCourtInterpretation (L2217)
- structure Rule59TranslatorAdmissionAndRegistration (L2224)
- def Rule59AdmissionAndRegistrationCompliant (L2237)
- structure Rule60CertifiedTranslationEffect (L2250)
- def Rule60CertifiedTranslationEffectCompliant (L2261)
- structure Rule61InterpreterSafeguardsAndCosts (L2279)
- def Rule61InterpreterAndCostsCompliant (L2295)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L2312)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L2319)
- theorem rule60_alternative_translation_admission_is_discretionary_and_conditioned (L2270)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L2327)
### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents
**Declarations:** 6  
**Rule/source references:** [Rule 62, source line 5813](../Uniform-Rules-of-Court.md#L5813)
- structure HearingBundlePreparation (L2336)
- def rule62ReproducedDocumentFixture (L2736)
- def ValidHearingBundle (L2344)
- structure Rule62FilingAndInspection (L2571)
- def Rule62FilingAndInspectionCompliant (L2598)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L2858)
### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents
**Declarations:** 11  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)
- inductive ForeignAuthenticationRoute (L2353)
- def SufficientForeignAuthentication (L2362)
- structure Rule63HagueApostilleRecognition (L2371)
- def Rule63HagueApostilleSufficient (L2375)
- theorem rule63_hague_apostille_requires_convention_party_origin (L2380)
- structure Rule63DiscretionaryActualSignatureAcceptance (L2405)
- def Rule63DiscretionaryActualSignatureAcceptanceCompliant (L2413)
- theorem rule63_discretionary_acceptance_requires_actual_signature_shown_to_authority (L2420)
- structure Rule63ForeignDocumentExceptions (L2622)
- def Rule63ForeignDocumentExceptionsCompliant (L2633)
- theorem rule63_no_seal_requires_officer_certificate (L2864)
### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents
**Declarations:** 4  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)
- structure DocumentDestruction (L2455)
- def RegistrarMayDestroyDocuments (L2468)
- def Rule64DestructionAuthorised (L2477)
- theorem rule64_permission_does_not_compel_authorisation (L2550)
### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners
**Declarations:** 6  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)
- structure Rule65CommissionerAppointmentAndNotice (L2645)
- def Rule65CommissionerAppointmentCompliant (L2655)
- theorem rule65_appointment_confers_cross_division_enrolment (L2672)
- theorem rule65_appointment_makes_person_commissioner_of_high_court (L2682)
- theorem rule65_appointment_triggers_registrar_circulation (L2690)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L2873)
### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs
**Declarations:** 3  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)
- structure Rule66WritPrescriptionStatus (L2961)
- def Rule66ExecutionWithoutRenewalPermitted (L2966)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L2971)
**Proof boundary:** the Rule 66 model treats the express Prescription Act s 11(a)(ii) reference as the uninterpreted proposition `prescriptionActSection11aIIAllowsExecution`. No Prescription Act text, limitation period, interruption rule or case-law interpretation is imported. The referenced Act's substantive test remains unresolved unless its text is already included directly in the permitted Uniform Rules source documentation.
### lean/TrialAndRemedialModels.lean — Rule 67A — costs
**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)
- structure CostsAssessment (L3008)
- def ValidCostsAssessment (L3014)
### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants
**Declarations:** 27  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)
- structure IndigentLitigantApplication (L3022)
- def ValidIndigentLitigantApplication (L3031)
- structure Rule40ContinuationApplication (L3902)
- def ValidRule40ContinuationApplication (L3909)
- structure Rule40RegistrarReferral (L3915)
- def Rule40RegistrarMayRefer (L3922)
- def ValidRule40RegistrarReferral (L3926)
- structure Rule40AttorneyMeritsInquiry (L3929)
- def ValidRule40AttorneyMeritsInquiry (L3938)
- structure Rule40ReplacementPractitioner (L3947)
- def Rule40ReplacementNominationAvailable (L3952)
- structure Rule40RosterRotation (L3957)
- def ValidRule40RosterRotation (L3962)
- structure Rule40PractitionerWithdrawal (L3967)
- def ValidRule40PractitionerWithdrawal (L3973)
- structure Rule40LegacyOpponentChallenge (L3982)
- def Rule40LegacyOpponentMayChallenge (L3989)
- def ValidRule40LegacyOpponentChallenge (L3993)
- structure Rule40GratuitousRepresentationStatement (L3997)
- def ValidRule40GratuitousRepresentationStatement (L4003)
- structure Rule40ProcessWithoutFee (L4010)
- def ValidRule40ProcessWithoutFee (L4022)
- structure Rule40IndigentRecordHeading (L4034)
- def ValidRule40IndigentRecordHeading (L4039)
- structure Rule40LegacyCostsDistribution (L4043)
- def Rule40LegacyAttorneyMayIncludeOrdinaryFeesAndDisbursements (L4052)
- def ValidRule40LegacyCostsDistribution (L4056)
### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption
**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)
- structure LegalAidSecurityPosition (L3041)
- def ExemptFromOpposingPartySecurity (L3045)
### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records
**Declarations:** 4  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)
- structure Rule64ACriminalArchiveScope (L2883)
- def Rule64ATransferRequired (L2891)
- def Rule64ACriminalArchiveTransferCompliant (L2899)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L2904)
### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation
**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)
- structure LegacyRuleDisposition (L3050)
- def ValidRule71Disposition (L3054)
### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial
**Declarations:** 42  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).
- structure TrialSubpoena (L3061)
- def ValidTrialSubpoena (L3066)
- structure DocumentProductionSubpoena (L3070)
- def ValidDocumentProduction (L3083)
- structure AffidavitEvidenceException (L3093)
- def AffidavitEvidencePermitted (L3099)
- structure AudiovisualEvidenceApplication (L3103)
- def ValidAudiovisualEvidenceApplication (L3111)
- structure Rule38ThingProductionSubpoena (L3677)
- structure Rule38DocumentReturnEntitlement (L3703)
- structure Rule38CommissionApplication (L3712)
- def Rule38CommissionOrderAvailable (L3720)
- structure Rule38CommissionSubpoena (L3728)
- inductive Rule38CommissionExaminationMode (L3737)
- structure Rule38CommissionExamination (L3742)
- structure Rule38CommissionObjection (L3757)
- structure Rule38CommissionRecord (L3769)
- structure Rule38AudiovisualOrder (L3791)
- structure Rule38AudiovisualLinkDefinition (L3807)
- def ValidRule38ThingProduction (L3691)
- def ValidRule38DocumentReturnEntitlement (L3708)
- def ValidRule38CommissionOrder (L3724)
- def ValidRule38CommissionSubpoena (L3733)
- def ValidRule38CommissionExamination (L3748)
- def ValidRule38CommissionObjection (L3763)
- def ValidRule38CommissionRecord (L3780)
- def ValidRule38AudiovisualOrder (L3800)
- def ValidRule38AudiovisualLinkDefinition (L3813)
- structure ThingProductionSubpoena (L1103)
- def ValidThingProductionSubpoena (L1116)
- structure CommissionEvidenceOrder (L1128)
- def ValidCommissionEvidenceOrder (L1135)
- structure CommissionWitnessSubpoena (L1140)
- def ValidCommissionWitnessSubpoena (L1145)
- structure CommissionerOralEvidenceProcedure (L1149)
- def ValidCommissionerOralEvidenceProcedure (L1157)
- structure CommissionerAdmissibilityObjection (L1165)
- def ValidCommissionerAdmissibilityObjection (L1170)
- structure CommissionEvidenceRecord (L1175)
- def ValidCommissionEvidenceRecord (L1183)
- structure AudiovisualLinkDefinition (L1191)
- def ValidAudiovisualLinkDefinition (L1195)
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.
### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management
**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)
- structure JudicialCaseManagementDesignation (L3121)
- def SubjectToJudicialCaseManagement (L3126)
- structure TrialReadinessCertification (L3132)
- def ValidTrialReadinessCertification (L3140)
- structure CaseManagementConferencePreparation (L3149)
- def ValidCaseManagementConferencePreparation (L3156)
- structure CaseManagementJudicialSeparation (L3164)
- def ValidCaseManagementJudicialSeparation (L3168)
- structure CaseManagementComplianceLetter (L3174)
- def ValidCaseManagementComplianceLetter (L3181)
- def TrialMayProceedInJudiciallyManagedCase (L3189)
- structure CaseManagementDiscoveryDirection (L3193)
- def ValidCaseManagementDiscoveryDirection (L3197)
- structure CaseManagementConferenceNotice (L3202)
- def ValidCaseManagementConferenceNotice (L3209)
- structure CaseManagementConferenceMinute (L3217)
- def ValidCaseManagementConferenceMinute (L3225)
- structure CaseManagementDetailedIssuesStatement (L3234)
- def ValidCaseManagementDetailedIssuesStatement (L3239)
- structure CaseManagementPreTrialMeetingAgenda (L3244)
- def ValidCaseManagementPreTrialMeetingAgenda (L3256)
- structure CaseManagementConferenceJudgeEngagement (L3269)
- def ValidCaseManagementConferenceJudgeEngagement (L3276)
- structure CaseManagementConferenceDecision (L3284)
- def ValidCaseManagementConferenceDecision (L3299)
- structure CaseManagementRecordForTrial (L3309)
- def ValidCaseManagementRecordForTrial (L3317)
- structure CaseManagementFailureCosts (L3325)
- def ValidCaseManagementFailureCosts (L3329)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L3333)
### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court
**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
- structure HighCourtAppealLeave (L3339)
- def ValidHighCourtAppealLeave (L3345)
- structure HighCourtAppealNotice (L3350)
- def ValidHighCourtAppealNotice (L3357)
- structure HighCourtAppealSetDown (L3363)
- def ValidHighCourtAppealSetDown (L3372)
### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026
**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
- inductive Rule49SecurityForum (L3390)
- structure Rule49AppealSecurity (L3395)
- def ValidRule49AppealSecurity (L3403)
- theorem rule49_security_is_not_automatic (L3409)
- theorem rule49_security_requires_good_cause (L3416)
- theorem rule49_registrar_fixes_ordered_security_amount (L3423)
- structure Rule49RecordSecurityInteraction (L3433)
- def ValidRule49RecordSecurityInteraction (L3439)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L3446)
### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts
**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)
- structure MagistratesCriminalAppealNotice (L3465)
- def ValidMagistratesCriminalAppealNotice (L3470)
### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal
**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)
- structure SupremeCourtCriminalAppealRecord (L3477)
- def ValidSupremeCourtCriminalAppealRecord (L3484)
### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader
**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)
- structure InterpleaderNotice (L3494)
- def ValidInterpleaderNotice (L3504)
- inductive Rule58SubjectMatter (L2095)
- structure Rule58StakeSecurity (L2101)
- def Rule58StakeSecurityCompliant (L2113)
- structure Rule58ClaimantResponse (L2127)
- def Rule58ClaimantResponseCompliant (L2137)
- structure Rule58CourtDirections (L2146)
- def Rule58CourtDirectionsCompliant (L2155)
- structure Rule58ActionStay (L2161)
- def Rule58ActionStayCompliant (L2166)
- theorem rule58_money_stake_must_be_paid_to_registrar (L2171)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L2178)
### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges
**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
- structure LawValidityChallenge (L3516)
- def ValidLawChallengeJoinder (L3520)
- structure RulesBoardChallenge (L3524)
- def ValidRulesBoardChallenge (L3529)
### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables
**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)
- structure ExecutionWritIssue (L3536)
- def ValidExecutionWritIssue (L3541)
- def CostsMayBeIncludedInExecutionProcess (L3544)
- structure MovableAttachment (L3548)
- def ValidMovableAttachment (L3558)
- structure MovableExecutionSale (L3565)
- def ValidMovableExecutionSale (L3574)
### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court
**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)
- structure CriminalFullCourtAppeal (L3585)
- def ValidCriminalFullCourtAppeal (L3596)
### lean/TrialAndRemedialModels.lean — Rule 67 — court fees
**Declarations:** 6  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)
- inductive Rule67FeeItem (L3610)
- def rule67FeeCents (L3617)
- theorem rule67_certificate_fee_is_two_rand (L3621)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L3624)
- structure Rule67FeeClaim (L3627)
- def Rule67FeeClaimCompliant (L3632)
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
**Declarations:** 7  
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
**Declarations:** 27  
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
- def rule6FiveCourtDayDeadlineSpecification (L20846)
- def rule6NoAnswerSetDownApplicationExpiry (L20850)
- def rule6AfterReplySetDownApplicationExpiry (L20855)
- def rule6NoReplySetDownApplicationExpiry (L20860)
- def rule6QuestionOfLawSetDownApplicationExpiry (L20865)
- def rule6AllocatedDateNoticeExpiry (L20870)
- def rule6FiveDayDeadlineSatisfied (L20875)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L20882)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L20887)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L20892)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L20897)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L20902)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L20907)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L20912)
- theorem rule6_after_reply_accepts_fifth_court_day (L20917)
- theorem rule6_after_reply_rejects_sixth_court_day (L20922)
- theorem rule6_no_reply_accepts_fifth_court_day (L20927)
- theorem rule6_no_reply_rejects_sixth_court_day (L20932)
- theorem rule6_question_of_law_accepts_fifth_court_day (L20937)
- theorem rule6_question_of_law_rejects_sixth_court_day (L20942)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L20947)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L20952)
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
- structure Rule2CourtSittings (L20975)
- def ValidRule2CourtSittings (L21002)
- theorem rule2_terms_notice_requires_publication_and_posting (L21027)
- theorem rule2_non_court_start_moves_to_next_court_day (L21035)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L21043)
- theorem rule2_recess_preserves_minimum_judicial_availability (L21051)
- theorem rule2_other_time_direction_requires_threshold (L21063)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L21071)
- def Rule2MayDirectAtOtherTime (L21085)
- def Rule2MayDirectAtOtherTimeDuringRecess (L21090)
- def Rule2MayDirectAtOtherPlace (L21094)
- theorem rule2_other_time_threshold_confers_discretionary_power (L21100)
- theorem rule2_directed_business_requires_sitting_and_discharge (L21105)
- theorem rule2_recess_is_within_alternative_time_discretion (L21114)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L21121)
- def rule2AllConditionsWitness (L21131)
- theorem rule2_all_conditions_positive_witness_is_valid (L21155)
- def rule2AdjustedTermBoundaryWitness (L21161)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L21168)
- def rule2StartWithoutForwardAdjustmentWitness (L21172)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L21176)
- def rule2EndWithoutBackwardAdjustmentWitness (L21181)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L21185)
- def rule2RecessWithoutJudgeAvailabilityWitness (L21190)
- theorem rule2_rejects_recess_without_available_judge (L21194)
- def rule2OtherTimeWithoutThresholdWitness (L21199)
- theorem rule2_rejects_other_time_direction_without_threshold (L21203)
- def rule2OtherPlaceWithoutSection6_7Witness (L21208)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L21212)
- def rule2NonRecessIntervalWitness (L21217)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L21221)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.
### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours
**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.
- inductive Rule3DayKind (L6297)
- inductive Rule3Transaction (L6304)
- structure Rule3RegistryAccess (L6311)
- def Rule3OrdinaryOfficeHours (L6318)
- def Rule3RestrictedFilingHours (L6322)
- def Rule3IsRestrictedTransaction (L6326)
- def Rule3OrdinarilyOpen (L6329)
- def Rule3MayAcceptAtAnyTime (L6336)
- def Rule3MustAcceptByJudicialDirection (L6339)
- def Rule3PermittedAccess (L6342)
- theorem rule3_saturday_is_not_ordinary_office_day (L6345)
- theorem rule3_sunday_is_not_ordinary_office_day (L6350)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L6355)
- theorem rule3_process_filing_closes_at_15h (L6360)
- theorem rule3_judicial_direction_requires_acceptance (L6371)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L6376)
**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.
### lean/RuleSpecificModels.lean — Rule 5 — edictal citation
**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).
- structure Rule5InstitutingProcessLeave (L6383)
- def Rule5InstitutingServicePermitted (L6388)
- structure Rule5LeaveApplication (L6392)
- def Rule5ValidLeaveApplication (L6401)
- structure Rule5LeaveOrder (L6408)
- def Rule5ValidPublicationOrder (L6416)
- structure Rule5NonInstitutingDocumentRequest (L6422)
- def Rule5ValidNonInstitutingLeaveRoute (L6430)
- theorem rule5_instituting_process_outside_republic_requires_leave (L6437)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L6446)
- theorem rule5_publication_requires_form1_approval_and_signature (L6453)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L6461)
**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.
### lean/RuleSpecificModels.lean — Rule 10A — validity challenges
**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).
- structure Rule10AValidityChallenge (L6473)
- def Rule10ACompliantChallenge (L6481)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L6489)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L6495)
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
- theorem rule2_term_notice_requires_gazette_and_registrar_board_copy (L542)
- theorem rule2_non_court_commencement_rolls_forward (L549)
- theorem rule2_non_court_end_rolls_back (L556)
- theorem rule2_recess_requires_judge_availability (L563)
**Proof boundary:** models Gazette/public-board notice, court-day adjustment of term boundaries, recess suspension and judge availability, and Judge President special-time/place directions. The annual term dates are data-backed separately; complete historic Gazette schedule reconciliation remains open.
### lean/ProceduralFramework.lean — Rule 3 — registrar office hours
**Declarations:** 4  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 392–399](../Uniform-Rules-of-Court.md#L392-L399).
- inductive Rule3RegistrarTask (L511)
- structure Rule3RegistrarOfficeHours (L517)
- def Rule3RegistrarOfficeHoursCompliant (L528)
- theorem rule3_judge_direction_requires_registrar_acceptance (L570)
**Proof boundary:** distinguishes ordinary business and notice-of-intention-to-defend hours from the shorter process/other-document filing window, excludes weekends/public holidays from ordinary hours, and preserves exceptional-circumstance and mandatory judge-direction acceptance. Actual registrar practice and division-specific notices remain outside this Rule text model.
### lean/RuleSpecificModels.lean — Rule 4 — service
**Declarations:** 47  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).
- inductive Rule4ServiceMethod (L6586)
- structure Rule4ServiceFacts (L6604)
- def Rule4ValidServiceMethod (L6625)
- theorem rule4_residence_service_requires_adult_in_charge (L6658)
- theorem rule4_employment_service_requires_adult_in_authority (L6665)
- theorem rule4_domicilium_left_only_when_no_person_present (L6672)
- theorem rule4_company_affixing_requires_no_willing_employee (L6679)
- theorem rule4_written_agent_requires_written_authority (L6686)
- theorem rule4_joint_representatives_each_must_be_served (L6693)
- inductive Rule4ServiceDocumentKind (L6928)
- inductive Rule4Day (L6935)
- structure Rule4ServiceTiming (L6940)
- def Rule4SundayServicePermitted (L6946)
- def Rule4TimingCompliant (L6951)
- theorem rule4_sunday_civil_process_requires_direction (L6955)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L6966)
- structure Rule4ExplanationAndReturn (L6972)
- def Rule4ExplanationDutySatisfied (L6976)
- theorem rule4_service_requires_explanation_and_record (L6980)
- structure Rule4AlternativeDirections (L6986)
- def Rule4AlternativeDirectionValid (L6993)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L7000)
- inductive Rule4ServiceProof (L7006)
- structure Rule4ProofFacts (L7012)
- def Rule4ProofOfServiceValid (L7020)
- theorem rule4_sheriff_service_proved_by_return (L7028)
- theorem rule4_non_sheriff_service_requires_affidavit (L7035)
- structure Rule4InitiatingApplicationAttorneyService (L6703)
- def Rule4AttorneyOfRecordServicePermitted (L6708)
- inductive Rule4ListedForeignServiceCountry (L6714)
- structure Rule4ForeignServiceAuthority (L6729)
- def Rule4ForeignServiceAuthorityCompliant (L6745)
- structure Rule4ForeignServiceTransmission (L6761)
- def Rule4ForeignServiceTransmissionCompliant (L6770)
- structure Rule4ForeignServiceProof (L6780)
- def Rule4ForeignServiceProofCompliant (L6792)
- structure Rule4IncomingForeignServiceRequest (L6804)
- def Rule4IncomingForeignServiceRequestCompliant (L6819)
- structure Rule4ServiceProofFilingAndStateService (L6836)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L6850)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L6864)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L6872)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L6879)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L6886)
- structure Rule4DomesticServiceReturnDetails (L6896)
- def Rule4DomesticServiceReturnDetailsCompliant (L6900)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L6913)
**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.
### lean/RuleSpecificModels.lean — Rule 17 — summons
**Declarations:** 26
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).
- inductive Rule17ClaimType (L7211)
- inductive Rule17SummonsForm (L7216)
- def Rule17RequiredSummonsForm (L7221)
- structure Rule17SummonsParticulars (L7226)
- def Rule17SummonsFormCompliant (L7232)
- theorem rule17_liquidated_demand_uses_form9 (L7238)
- theorem rule17_other_claim_uses_form10_with_particulars (L7246)
- structure Rule17SummonsAddressFacts (L7260)
- def Rule17SummonsAddressCompliant (L7275)
- structure Rule17ElectronicServiceElection (L7332)
- def Rule17ElectronicExchangePermitted (L7343)
- theorem rule17_alternative_service_election_requires_specified_method (L7357)
- structure Rule17SummonsPartyDetails (L7287)
- def ValidRule17SummonsPartyDetails (L7304)
- theorem rule17_defendant_representative_capacity_must_be_stated (L7320)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L7326)
- def Rule17CourtConsentNormativeForce (L7352)
- theorem rule17_court_consent_power_is_discretionary (L7354)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L7363)
- inductive Rule17CombinedSummonsResponseKind (L7379)
- def rule17CombinedSummonsResponseDeadline (L7385)
- def rule17ExampleWeekday (L7395)
- def rule17ExampleCourtDayWindow (L7405)
- structure Rule17DefenceSequenceFacts (L7409)
- def Rule17DefenceSequenceCompliant (L7418)
- theorem rule17_combined_summons_response_is_due_within_twenty_court_days (L7426)
**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(1) now models the defendant's notice-of-intention-to-defend trigger and the combined-summons response alternatives, with a 20-court-day deadline computed using the Rule 1 court-day calendar engine; exact 20/21-court-day regression examples are included. Party identity particulars, full clause-level negative coverage, 25-km distance calculation and complete source/version proof remain open.
### lean/RuleSpecificModels.lean — Rule 18 — pleading
**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).
- structure Rule18PleadingFacts (L7453)
- def Rule18SignatureCompliant (L7500)
- def Rule18GeneralPleadingCompliant (L7512)
- def Rule18ContractParticularsCompliant (L7523)
- def Rule18DivorceParticularsCompliant (L7529)
- def Rule18DamagesParticularsCompliant (L7535)
- def Rule18ImpliedTermCircumstancesRequired (L7548)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L7550)
- def Rule18NonComplianceIsIrregularStep (L7554)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L7560)
- theorem rule18_written_contract_requires_copy (L7569)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L7576)
- theorem rule18_death_claim_requires_birth_dates (L7588)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L7594)
**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, field-separated contract nature/time/place/parties and written-copy requirement, divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Signature routes are mutually exclusive and regression-tested. Death-damages representation now requires the deceased's birth date and a proposition covering every claimant's birth date. Exhaustive Rule 18(12) coverage and full clause-level negative/boundary proof remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation
**Declarations:** 17  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).
- structure Rule11ConsolidationApplication (L7705)
- def Rule11CourtMayDirectFurtherProcedure (L7718)
- def Rule11CourtMayGiveSingleJudgment (L7721)
- def Rule11FurtherProcedureDirectionValid (L7724)
- def Rule11SingleJudgmentValid (L7728)
- def Rule11FurtherProcedureNormativeForce (L7732)
- def Rule11SingleJudgmentNormativeForce (L7733)
- theorem rule11_further_procedure_power_is_discretionary (L7735)
- theorem rule11_single_judgment_power_is_discretionary (L7738)
- theorem rule11_further_procedure_direction_requires_consolidation (L7741)
- theorem rule11_single_judgment_requires_consolidation (L7747)
- def Rule11ValidConsolidation (L7753)
- theorem rule11_consolidation_requires_notice_and_party_application (L7761)
- theorem rule11_consolidated_actions_proceed_as_one (L7766)
**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.
- theorem rule11_missing_notice_precludes_valid_consolidation (L7777)
- theorem rule11_consolidation_order_requires_judicial_convenience (L7784)
- theorem rule11_no_consolidation_order_without_convenience (L7791)
### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings
**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).
- inductive Rule14EntityKind (L8055)
- structure Rule14EntityProceedingFacts (L8061)
- def Rule14EntityMaySueOrBeSued (L8090)
- def Rule14PartnerParticularsCompliant (L8093)
- def Rule14PartnerNamingCompliant (L8100)
- def Rule14DeemedPartyCompliant (L8105)
- def Rule14StatusDisputeRoute (L8108)
- def Rule14AssociationParticularsCompliant (L8111)
- def Rule14PartnerExecutionSequence (L8117)
- def Rule14DissolutionContinuation (L8122)
- theorem rule14_partner_particulars_due_within_ten_days (L8127)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L8135)
- theorem rule14_dissolution_does_not_terminate_proceedings (L8143)
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.
### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention
**Declarations:** 138
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).
- def rule20DeclarationDeadlineSpecification (L8155)
- def Rule20DeclarationDateTimely (L8159)
- structure Rule20DeclarationDuty (L8167)
- def Rule20DeclarationRequired (L8181)
- def Rule20DeclarationCompliant (L8186)
- theorem rule20_declaration_due_within_fifteen_days (L8194)
- theorem rule20_combined_summons_excludes_declaration_duty (L8201)
- theorem rule20_declaration_must_state_claim_nature_legal_conclusions_and_relief (L8208)
- structure Rule21FurtherParticulars (L8263)
- def Rule21RequestPermitted (L8288)
- def Rule21ReplyCompliant (L8307)
- def Rule21CourtApplicationAvailable (L8312)
- def Rule21CourtOrderCompliant (L8315)
- def Rule21CourtOrderNormativeForce (L8319)
- theorem rule21_court_remedy_is_discretionary (L8321)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L8324)
- theorem rule21_reply_due_within_ten_days (L8331)
- def rule21RequestLeadTimeSpecification (L8243)
- def rule21ReplyDeadlineSpecification (L8246)
- def Rule21RequestDateTimely (L8249)
- def Rule21ReplyDateTimely (L8256)
- def Rule21SignatureRouteCompliant (L8293)
- def Rule21SignatureCompliant (L8299)
- theorem rule21_court_order_requires_failure_and_application (L8340)
- def Rule21CostsReviewCompliant (L8362)
- def Rule21WastedCostsOrderCompliant (L8366)
- def Rule21WastedCostsNormativeForce (L8372)
- theorem rule21_wasted_costs_power_is_discretionary (L8374)
- theorem rule21_unnecessary_request_or_reply_costs_must_be_disallowed (L8377)
- def rule22PleaDeadlineSpecification (L8464)
- def Rule22PleaDateTimely (L8468)
- structure Rule22PleaFacts (L8526)
- def Rule22PleaDue (L8553)
- def Rule22PleaContentCompliant (L8561)
- def Rule22ReconventionPostponement (L8573)
- def Rule22UnansweredAllegationsDeemedAdmitted (L8596)
- theorem rule22_plea_requires_material_facts_and_responses (L8756)
- def Rule22PostponementDefaultCompliant (L8577)
- def Rule22CourtOverrideCompliant (L8580)
- def Rule22NonExtinguishedPartJudgmentCompliant (L8583)
- def Rule22OtherOrderCompliant (L8588)
- def Rule22CourtOverrideNormativeForce (L8591)
- theorem rule22_court_override_power_is_discretionary (L8593)
- def Rule22Rule30ActionAvailable (L8599)
- theorem rule22_irregular_plea_entitles_other_party_to_rule30_route (L8749)
- inductive Rule22AllegationDisposition (L8608)
- structure Rule22AllegationResponse (L8616)
- def Rule22AllegationResponseCompliant (L8622)
- def Rule22AllegationDeemedAdmitted (L8627)
- def Rule22DetailedPleaAllegationsCompliant (L8630)
- theorem rule22_detailed_plea_requires_each_material_allegation_to_be_represented (L8667)
- theorem rule22_detailed_allegation_response_is_compliant (L8674)
- def Rule22DetailedPleaContentCompliant (L8636)
- def Rule22DetailedNonComplianceIsIrregularStep (L8643)
- def Rule22DetailedRule30ActionAvailable (L8650)
- theorem rule22_detailed_irregular_plea_entitles_other_party_to_rule30_route (L8657)
- theorem rule22_default_postponement_follows_when_reconvention_would_extinguish_claim (L8766)
- theorem rule22_court_override_requires_interested_person_application (L8773)
- theorem rule22_non_extinguished_part_judgment_requires_no_other_defence (L8780)
- theorem rule22_other_order_requires_either_party_application (L8787)
- structure Rule23ExceptionOrStrikeOut (L8814)
- def Rule23ExceptionGround (L8843)
- def Rule23VaguenessNoticeCompliant (L8846)
- def Rule23ExceptionTimingCompliant (L8852)
- def Rule23ExceptionCompliant (L8859)
- def Rule23StrikeOutCompliant (L8883)
- theorem rule23_vague_exception_requires_prior_opportunity (L8897)
- theorem rule23_strike_out_requires_prejudice (L8916)
- def Rule23WithinCourtDays (L8794)
- def Rule23PleadingWithinCourtDays (L8805)
- def rule23ExceptionFixture (L8933)
- def rule23StrikeOutFixture (L8962)
- def Rule23PleadingOverNotRequired (L8894)
- theorem rule23_exception_setdown_requires_fifteen_day_window (L8905)
- theorem rule23_strike_out_requires_application (L8911)
- theorem rule23_no_pleading_over_after_exception_or_strikeout (L8921)
- structure Rule24ReconventionClaim (L9318)
- def Rule24DeliveryPermitted (L9338)
- def Rule24ReconventionCompliant (L9351)
- def rule24ReconventionFixture (L9361)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L9517)
- theorem rule24_joining_other_persons_requires_leave (L9528)
- def Rule24DocumentFormatCompliant (L9342)
- def Rule24TitleCompliant (L9345)
- def Rule24Rule30ActionAvailable (L9503)
- theorem rule24_later_delivery_after_refusal_requires_court_permission (L9506)
- theorem rule24_document_must_be_separate_or_headed_without_repeating_parties (L9522)
- theorem rule24_joining_other_persons_requires_additional_title_unless_rule18_proviso (L9544)
- theorem rule24_irregular_claim_entitles_other_party_to_rule30_route (L9553)
- def Rule25WithinCourtDays (L9560)
- structure Rule25ReplicationSequence (L9569)
- def Rule25InitialResponseCompliant (L9595)
- def Rule25FurtherPleadingCompliant (L9604)
- theorem rule25_further_pleadings_require_customary_designation (L9696)
- def Rule25BareJoinderNeedsNoReplication (L9614)
- def Rule25IssueJoinedAndPleadingsClosed (L9619)
- def Rule25ReplicationJoinderOfIssueCompliant (L9623)
- structure Rule25MaterialAllegationTreatment (L9631)
- def Rule25DetailedJoinderOfIssueCompliant (L9635)
- def Rule25DetailedReplicationJoinderCompliant (L9645)
- theorem rule25_joinder_of_issue_requires_each_unaddressed_allegation_to_be_denied (L9653)
- theorem rule25_joinder_of_issue_operates_as_denial_of_unaddressed_material_facts (L9703)
- def rule25BareJoinderFixture (L9768)
- def rule25ReplicationFixture (L9710)
- theorem rule25_bare_joinder_does_not_require_replication (L9680)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L9688)
- theorem rule20_declaration_clock_requires_receipt_of_notice (L9870)
- structure Rule21TrialCostReview (L9875)
- def Rule21TrialCostReviewCompliant (L9883)
- def Rule21WastedCostsOrderNormativeForce (L9889)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L9891)
- theorem rule21_wasted_costs_order_is_discretionary (L9900)
- structure Rule22ReconventionJudgmentDiscretion (L9903)
- def Rule22PostponementApplies (L9912)
- def Rule22NonExtinguishedJudgmentPermitted (L9916)
- def Rule22NonExtinguishedJudgmentNormativeForce (L9921)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L9923)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L9929)
- structure Rule23PleadingOverEffect (L9932)
- def Rule23NoPleadingOverRequired (L9939)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L9944)
- structure Rule24AdditionalTitle (L9951)
- def Rule24AdditionalTitleCompliant (L9957)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L9963)
- structure Rule25JoinderOfIssueEffect (L9971)
- def Rule25JoinderOfIssueCompliant (L9977)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L9982)
- inductive Rule24JoinderMode (L9306)
- theorem rule24_joining_other_persons_requires_entitlement_and_terms (L9535)
- def Rule22NonComplianceIsIrregularStep (L8570)
- def Rule24NonComplianceIsIrregularStep (L9500)
- def Rule23StrikeOutNormativeForce (L8928)
- theorem rule23_strike_out_power_is_discretionary (L8930)
- def Rule24JoinderLeaveNormativeForce (L9313)
- theorem rule24_joining_other_persons_leave_is_discretionary (L9315)
**Proof boundary:** covers Rule 20's debt/liquidated-demand declaration trigger, 15-court-day date deadline and conditional separate-claims requirement; Rule 21 strict-necessity, timing, mutually exclusive signature routes, court remedy gateway, mandatory unnecessary-cost disallowance and discretionary wasted costs; Rule 22 trigger-specific 20-court-day date deadline, plea/exception alternatives, content, deemed admissions and reconvention postponement; Rule 23 exception/strike-out gateways and deadlines; Rule 24 reconvention format, Rules 18/20 dependency, third-party leave and title continuation; and Rule 25 replication, reconvention plea, further-pleading deadlines, bare-joinder exception and issue-joined effects. Rule 21/22/23/24/25 source-specific field negatives, court-discretion edge cases and date continuity remain open.
**Proof boundary:** covers Rule 20's debt/liquidated-demand declaration trigger, 15-court-day date deadline and conditional separate-claims requirement; Rule 21 strict-necessity, timing, mutually exclusive signature routes, court remedy gateway, mandatory unnecessary-cost disallowance and discretionary wasted costs; Rule 22 trigger-specific 20-court-day date deadline, plea/exception alternatives, content, deemed admissions, scoped irregular-step consequence and reconvention postponement; Rule 23 exception/strike-out gateways, prejudice gate, no pleading-over effect and discretionary strike-out power; Rule 24 reconvention format, Rules 18/20 dependency, four joinder modes, leave/entitlement/terms, additional title, discretionary leave and scoped irregular-step consequence; and Rule 25 replication, reconvention plea, further-pleading deadlines, bare-joinder exception and issue-joined effects. Rule 21/23/25 date clocks, field negatives and court-discretion countermodels remain open.
- def Rule6ReplyOrExpiryTriggerCompliant (L8872)
- def rule23NoAnsweringAffidavitTriggerFixture (L8972)
- def rule23NoReplyingAffidavitTriggerFixture (L8979)
### lean/CivilActionSequenceModels.lean — Rule 20 — declaration (legacy supplementary model)
**Declarations:** 4  
**Rule/source references:** [Rule 20, source transcription lines 1784–1800](../Uniform-Rules-of-Court.md#L1784-L1800).
- def rule20DeclarationDeadline (L58)
**Proof boundary:** legacy supplementary declaration model with 15-court-day Rule 1 deadline and conditional separate-claims particulars; canonical current model is the RuleSpecificModels group above.

### lean/CivilActionSequenceModels.lean — Rule 21 — further particulars (legacy supplementary model)
**Declarations:** 9  
**Rule/source references:** [Rule 21, source transcription lines 1801–1830](../Uniform-Rules-of-Court.md#L1801-L1830).
**Proof boundary:** legacy supplementary model: strict-necessity further-particulars request, signature route abstraction, failure/application gateway and unnecessary/wasted-cost treatment. The canonical RuleSpecificModels group contains the detailed current Rule 21 model; these legacy declarations are not authoritative.

### lean/CivilActionSequenceModels.lean — Rule 22 — plea
**Declarations:** 4  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
### lean/CivilActionSequenceModels.lean — Rule 23 — exceptions and striking out
**Declarations:** 4  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
### lean/CivilActionSequenceModels.lean — Rule 24 — claim in reconvention
**Declarations:** 4  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
### lean/CivilActionSequenceModels.lean — Rule 25 — replication and subsequent pleadings
**Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
### lean/CivilActionSequenceModels.lean — Rule 26 — barring
**Declarations:** 3  
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
### lean/CivilActionSequenceModels.lean — Rule 27 — extension, abridgement and condonation
**Declarations:** 3  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
### lean/CivilActionSequenceModels.lean — Rule 28 — amendment
**Declarations:** 4  
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
### lean/CivilActionSequenceModels.lean — Rule 29 — close of pleadings and trial set-down
**Declarations:** 4  
**Rule/source references:** [Rule 29, source line 2050](../Uniform-Rules-of-Court.md#L2050)
### lean/CivilActionSequenceModels.lean — Rule 31 — confession and default judgment
**Declarations:** 22  
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)
### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment
**Declarations:** 31  
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)
### lean/TrialAndRemedialModels.lean — Rule 33 — special cases and separation of issues
**Declarations:** 23  
**Rule/source references:** [Rule 33, source line 2354](../Uniform-Rules-of-Court.md#L2354)
### lean/TrialAndRemedialModels.lean — Rule 34 — offers and tenders
**Declarations:** 36  
**Rule/source references:** [Rule 34, source line 2398](../Uniform-Rules-of-Court.md#L2398); Rule 34(8) 2023 address amendment is identified in the source text.
### lean/TrialAndRemedialModels.lean — Rule 34A — interim payments
**Declarations:** 3  
**Rule/source references:** [Rule 34A, source line 2491](../Uniform-Rules-of-Court.md#L2491)
### lean/TrialAndRemedialModels.lean — Rule 37 — pre-trial direction amendment
**Declarations:** 3  
**Rule/source references:** [Rule 37(11), source transcription line 3010](../Uniform-Rules-of-Court.md#L3010).
**Proof boundary:** represents the court's power to amend a direction made under Rule 37 before commencement of trial. It does not invent a separate deadline for the amendment itself.
### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving
**Declarations:** 11  
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)
### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee
**Declarations:** 5  
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).
**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.
### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission
**Declarations:** 3  
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)
**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.
### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief
**Declarations:** 8  
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)
### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service
**Declarations:** 2  
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)
### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence
**Declarations:** 4  
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden
**Declarations:** 42  
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)
### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement
**Declarations:** 28  
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)
### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts
**Declarations:** 3  
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)
### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice
**Declarations:** 2  
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)
### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders
**Declarations:** 2  
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)
### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs
**Declarations:** 10  
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation
**Declarations:** 16  
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)
### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents
**Declarations:** 6  
**Rule/source references:** [Rule 62, source line 5813](../Uniform-Rules-of-Court.md#L5813)
### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents
**Declarations:** 11  
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)
### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents
**Declarations:** 4  
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)
### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners
**Declarations:** 6  
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)
### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs
**Declarations:** 3  
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)
### lean/TrialAndRemedialModels.lean — Rule 67A — costs
**Declarations:** 2  
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)
### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants
**Declarations:** 27  
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)
### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption
**Declarations:** 2  
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)
### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records
**Declarations:** 4  
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)
### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation
**Declarations:** 2  
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)
### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial
**Declarations:** 42  
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.
### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management
**Declarations:** 30  
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)
### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court
**Declarations:** 6  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026
**Declarations:** 9  
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts
**Declarations:** 2  
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)
### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal
**Declarations:** 2  
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)
### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader
**Declarations:** 13  
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)
### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges
**Declarations:** 4  
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables
**Declarations:** 7  
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)
### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court
**Declarations:** 2  
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)
### lean/TrialAndRemedialModels.lean — Rule 67 — court fees
**Declarations:** 6  
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)
### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions
**Declarations:** 4  
**Rule/source references:** [Rule 54, baseline transcription line 5324](../Uniform-Rules-of-Court.md#L5324)
### lean/CriminalAndTariffModels.lean — Rule 55 — Circuit Court criminal process
**Declarations:** 19  
**Rule/source references:** [Rule 55, source line 5387](../Uniform-Rules-of-Court.md#L5387)
### lean/CriminalAndTariffModels.lean — Rule 56 — general criminal proceedings
**Declarations:** 5  
**Rule/source references:** [Rule 56, source line 5437](../Uniform-Rules-of-Court.md#L5437)
### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship
**Declarations:** 20  
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act
**Declarations:** 9  
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)
### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation
**Declarations:** 12  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings
**Declarations:** 6  
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession
**Declarations:** 41  
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff
**Declarations:** 6  
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)
### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs
**Declarations:** 18  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)
### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation
**Declarations:** 45  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)
### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025
**Declarations:** 5  
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)
### lean/ScheduleFormCatalogue.lean — Module-level
**Declarations:** 20  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — 2026 First Schedule addition — Form 16B
**Declarations:** 27  
**Rule/source references:** [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Department-hosted form currency audit
**Declarations:** 10  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage
**Declarations:** 5  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue
**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set
**Declarations:** 8  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice
**Declarations:** 6  
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas
**Declarations:** 20  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories
**Declarations:** 49  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set
**Declarations:** 41  
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/LocalDivisionDirectiveModels.lean — PD 14 — urgency classification (PDF pp. 10–11)
**Declarations:** 7  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 15 — trial-date allocation (PDF pp. 11–12)
**Declarations:** 4  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 16A — mandatory mediation (PDF p. 13)
**Declarations:** 6  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 18 — judicial case management (PDF pp. 13–16)
**Declarations:** 7  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 23 — exclusive e-justice filing from 13 April 2026
**Declarations:** 5  
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — Eastern Cape Directive 1 of 2025 — Court Online
**Declarations:** 7  
**Rule/source references:** [Eastern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2026/Eastern%20Cape%20Division%20Directive%201%20of%202025%20%E2%80%93%20Court%20Online.pdf)
### lean/LocalDivisionDirectiveModels.lean — Mpumalanga amended Practice Directives and Court Online Directive
**Declarations:** 10  
**Rule/source references:** [Mpumalanga amended Practice Directives 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/AMENDED_PRACTICE_DIRECTIVES_2025.pdf); [Mpumalanga Court Online Directive 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/Court%20online%20directive%2018-07-2025.pdf)
### lean/LocalDivisionDirectiveModels.lean — KwaZulu-Natal Directive 1 of 2026 — Court Online and CaseLines
**Declarations:** 9  
**Rule/source references:** [KZN Directive 1 of 2026](https://www.judiciary.org.za/images/Directives/Directives_2026/KZN%20Court%20Online%20Directives%20%28Final%20June%202026%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Northern Cape Directive 1 of 2025 — Court Online
**Declarations:** 5  
**Rule/source references:** [Northern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%201%20OF%202025%20%28COURT%20ONLINE%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022
**Declarations:** 8  
**Rule/source references:** [Free State Practice Directive 1/2021](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Free_State_Division/Judge_President_Practice_Directive_1-2021.pdf); [Limpopo Practice Directive 6/2022](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Limpopo_Division/Limpopo_Division_of_the_High_Court_Judge_Presidents_Practice_Directive_No.6_of_2022.pdf)
### lean/LocalDivisionDirectiveModels.lean — Gauteng Revised Consolidated Practice Directive 1/2024 and 2025 subsidiary directives
**Declarations:** 38  
**Rule/source references:** [Gauteng Revised Consolidated Practice Directive 1/2024](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Gauteng_Division/2024/Revised_Consolidated_Practice_Directive_1_of_2024_-_Court_Operations_in_the_Gauteng_Division.pdf); [Mandatory Mediation Directive 22 April 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%20ON%20MEDIATION%20IN%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Mediation Protocol](https://www.judiciary.org.za/images/Directives/Directives_2025/MEDIATION%20PROTOCOL%20FOR%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Johannesburg opposed-motion changes](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP182012.20250422lt%20(Changes%20to%20Enrolments'%20Procedure%20and%20Related%20Aspects%20of%20the%20Opposed%20Motion%20Court%20in%20Johannesburg)%20(As%20Amended).pdf); [Johannesburg indexing/pagination directive](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP362012.20251126lt%20(Indexing%20and%20Pagination%20of%20Bundles%20in%20all%20Opposed%20Cases)%2020251203lt%20(as%20amended).pdf)
### lean/RuleSpecificModels.lean — Rule 6(5)(f) — five-court-day set-down and notice deadlines
**Declarations:** 22  
**Rule/source references:** [Rule 6(5)(f)(i)–(iii), current consolidated text](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf#page=31); [Rule 1 default court-day computation](../Uniform-Rules-of-Court.md#L310); [GN R.3397/2023, GG 48571, Rule 6(5)(f)(iii) amendment](https://www.gov.za/sites/default/files/gcis_document/202305/48571gon3397.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment
**Declarations:** 3  
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)
## Historical Rule 70(10) percentage amendment — GN R.2164/1987
- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.
### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment
**Declarations:** 3  
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)
### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess
**Declarations:** 31  
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.
### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours
**Declarations:** 16  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.
**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.
### lean/RuleSpecificModels.lean — Rule 5 — edictal citation
**Declarations:** 12  
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).
**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.
### lean/RuleSpecificModels.lean — Rule 10A — validity challenges
**Declarations:** 4  
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).
**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.
### lean/ProceduralFramework.lean — Rule 2 — terms, sessions, recess and special sittings
**Declarations:** 12  
**Rule/source references:** [Rule 2, Uniform Rules of Court, source transcription lines 358–391](../Uniform-Rules-of-Court.md#L358-L391); the 2021–2036 term-window data is separately represented in the procedural framework.
**Proof boundary:** models Gazette/public-board notice, court-day adjustment of term boundaries, recess suspension and judge availability, and Judge President special-time/place directions. The annual term dates are data-backed separately; complete historic Gazette schedule reconciliation remains open.
### lean/ProceduralFramework.lean — Rule 3 — registrar office hours
**Declarations:** 4  
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 392–399](../Uniform-Rules-of-Court.md#L392-L399).
**Proof boundary:** distinguishes ordinary business and notice-of-intention-to-defend hours from the shorter process/other-document filing window, excludes weekends/public holidays from ordinary hours, and preserves exceptional-circumstance and mandatory judge-direction acceptance. Actual registrar practice and division-specific notices remain outside this Rule text model.
### lean/RuleSpecificModels.lean — Rule 4 — service
**Declarations:** 47  
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).
**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.
### lean/RuleSpecificModels.lean — Rule 17 — summons
**Declarations:** 26
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).
**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(1) now models the defendant's notice-of-intention-to-defend trigger and the combined-summons response alternatives, with a 20-court-day deadline computed using the Rule 1 court-day calendar engine; exact 20/21-court-day regression examples are included. Party identity particulars, full clause-level negative coverage, 25-km distance calculation and complete source/version proof remain open.
### lean/RuleSpecificModels.lean — Rule 18 — pleading
**Declarations:** 14  
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).
**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, field-separated contract nature/time/place/parties and written-copy requirement, divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Signature routes are mutually exclusive and regression-tested. Death-damages representation now requires the deceased's birth date and a proposition covering every claimant's birth date. Exhaustive Rule 18(12) coverage and full clause-level negative/boundary proof remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation
**Declarations:** 17  
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).
**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings
**Declarations:** 13  
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.
### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention
**Declarations:** 36  
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).
**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.
### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity
**Declarations:** 85  
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130).
- def Rule26FiveCourtDaysElapsed (L9995)
- structure Rule26BarFacts (L10068)
- def Rule26AutomaticBar (L10080)
- theorem rule26_agreed_further_period_bar_requires_expiry_and_late_delivery (L10092)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L10144)
- theorem rule26_other_pleading_requires_notice_before_bar (L10152)
- structure Rule27ExtensionApplication (L10293)
- def Rule27TimeReliefPermitted (L10308)
- def Rule27LateExtensionPermitted (L10334)
- def Rule27ExpiryConsequencesAdjustmentAvailable (L10337)
- def Rule27ExpiryConsequencesAdjustmentCompliant (L10341)
- def Rule27ExpiryConsequencesAdjustmentNormativeForce (L10346)
- theorem rule27_expiry_consequence_adjustment_is_discretionary (L10348)
- def Rule27CondonationPermitted (L10351)
- def Rule27CondonationOrderCompliant (L10354)
- def Rule27CondonationNormativeForce (L10357)
- theorem rule27_condonation_power_is_discretionary (L10359)
- def Rule27RuleNisiRevivalPermitted (L10362)
- def Rule27RuleNisiRevivalOrderCompliant (L10365)
- def Rule27RuleNisiRevivalNormativeForce (L10369)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L10371)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L10402)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L10407)
- def Rule27TimeReliefOrderCompliant (L10318)
- theorem rule27_court_extension_order_requires_notice_and_good_cause (L10321)
- def Rule27TimeReliefNormativeForce (L10329)
- theorem rule27_court_time_relief_power_is_discretionary (L10331)
- theorem rule27_no_reservice_direction_requires_revival (L10381)
- theorem rule27_expiry_recall_requires_extension_order (L10395)
- theorem rule27_condonation_requires_good_cause (L10374)
- theorem rule27_expiry_adjustment_requires_late_extension_order (L10388)
- def Rule28Rule23AndRule30RoutesPreserved (L10753)
- def Rule28CostsLiabilityCompliant (L10757)
- def Rule28GeneralLeaveNormativeForce (L10783)
- theorem rule28_general_leave_power_is_discretionary (L10785)
- theorem rule28_costs_fall_on_notifying_party_unless_court_directs_otherwise (L10788)
- theorem rule28_court_costs_override_requires_compliance_with_direction (L10795)
- theorem rule28_affected_party_retains_rule23_and_rule30_routes (L10802)
- def rule28UnopposedAmendmentExpiryFromNotice (L2680)
- def Rule28WithinExpiry (L10586)
- structure Rule28AmendmentProcedure (L10592)
- def Rule28NoticeCompliant (L10670)
- def Rule28ObjectionCompliant (L10675)
- def Rule28UnopposedAmendmentPermitted (L10700)
- def Rule28CourtAuthorisedAmendmentCompliant (L10729)
- def Rule28ConsequentialAdjustmentCompliant (L10746)
- def Rule28ConsentDeemed (L10696)
- def Rule28GeneralLeaveCompliant (L10761)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L10809)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L10816)
- def Rule29TrialNoticeDateTimely (L10986)
- structure Rule29PleadingsClosureFacts (L10992)
- def Rule29PleadingsClosed (L11025)
- def Rule29TrialNoticeCompliant (L11033)
- def Rule29WrittenAgreementClosureCompliant (L11098)
- theorem rule29_written_closure_agreement_must_be_filed (L11252)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L11258)
- theorem rule29_joinder_without_new_matter_and_without_further_pleading_closes_pleadings (L11207)
- theorem rule29_expired_unfiled_replication_or_subsequent_pleading_closes_pleadings (L11215)
- theorem rule29_filed_written_agreement_closes_pleadings (L11222)
- theorem rule29_disagreement_application_and_court_order_close_pleadings (L11229)
- theorem rule29_registrar_must_inform_all_parties_of_allocated_trial_dates (L11237)
- theorem rule29_trial_notice_must_be_delivered_to_all_parties_within_ten_days (L11244)
- structure Rule30IrregularProceedingRemedy (L11353)
- def Rule30ApplicationAdmissible (L11370)
- def Rule30CourtRemedy (L11378)
- def Rule30FurtherStepProhibited (L11385)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L11391)
- theorem rule30_application_requires_step_taken_by_another_party (L11396)
- theorem rule30_only_extension_application_may_be_taken_before_order_compliance (L11417)
- theorem rule30_set_aside_requires_hearing_finding_and_defined_scope (L11402)
- theorem rule30_other_order_requires_hearing_and_finding (L11410)
- def rule30RemedyFixture (L11429)
**Proof boundary:** models automatic bar for replication/subsequent pleadings and the five-court-day notice route with the 16 December–15 January exclusion integrated into the calendar count; Rule 27 extension/abridgement after expiry, good cause, discretionary consequence adjustment, condonation and rule nisi revival; Rule 28 amendment notice, objection and unopposed/court-authorised routes; Rule 29 pleadings closure and trial notice; and Rule 30 irregular-step gateways and remedies. Remaining work: integrate the same seasonal calendar into every affected pleading deadline, expand Rule 27 order/terms and all court discretion, and add field-level negative/countermodel evidence.

- theorem rule27_party_agreement_excludes_rule27_one_court_route (L10312)
- def Rule28ValidObjectionDelivered (L10683)
- def Rule28NoObjectionAsContemplated (L10688)
- def Rule28AmendedPagesDeliveryCompliant (L10736)
- def Rule28SwornStatementAmendmentCompliant (L10742)
- theorem rule28_sworn_statement_amendment_requires_court_leave (L10765)
- theorem rule28_objection_application_must_be_lodged_within_ten_days (L10773)
- def Rule28ObjectionPeriodExpired (L10691)
- theorem rule28_no_valid_objection_after_expiry_deems_consent (L10706)
- theorem rule28_no_written_objection_after_expiry_deems_consent (L10712)
- theorem rule28_unexpired_objection_period_does_not_deem_consent (L10721)
- theorem rule28_effected_amendment_requires_delivery_of_each_relevant_page (L10825)
- def rule29PleadingsOpenFixture (L11276)
### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers
**Declarations:** 36  
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)
- structure Rule31ConfessionFacts (L11571)
- def Rule31ConfessionPermitted (L11580)
- def Rule31ConfessionJudgmentApplication (L11586)
- theorem rule31_confession_requires_actual_confession_personal_signature_and_independent_verification (L11591)
- structure Rule31DefaultJudgmentFacts (L11599)
- def Rule31NonLiquidatedDefaultRoute (L11612)
- def Rule31DefaultHearingNoticeCompliant (L11618)
- def Rule31RescissionWithinTwentyDays (L11622)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L11626)
- theorem rule31_default_rescission_window_is_twenty_days (L11632)
- structure Rule31BarredDeclarationFacts (L11637)
- def Rule31BarredDeclarationRoute (L11644)
- theorem rule31_barred_declaration_allows_setdown_and_absolution_or_evidence_based_judgment (L11650)
- structure Rule31RegistrarDefaultJudgment (L11658)
- def Rule31RegistrarRouteCompliant (L11672)
- def Rule31RegistrarReconsiderationCompliant (L11681)
- structure Rule31PaidJudgmentRescission (L11687)
- def Rule31PaidRescissionCompliant (L11697)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L11704)
- inductive Rule32EligibleClaim (L11712)
- structure Rule32SummaryJudgmentApplication (L11719)
- def Rule32ApplicationCompliant (L11733)
- structure Rule32DefenceToSummaryJudgment (L11745)
- def Rule32DefenceEstablished (L11756)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L11766)
- structure Rule33SpecialCase (L11781)
- def Rule33SpecialCaseCompliant (L11795)
- structure Rule33SeparateQuestion (L11805)
- def Rule33SeparateQuestionPermitted (L11819)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L11875)
- structure Rule34OfferOrTender (L11883)
- def Rule34OfferValid (L11905)
- def Rule34AcceptanceTimelyOrAuthorised (L11915)
- def Rule34DefaultEnforcementAvailable (L11920)
- def Rule34WithoutPrejudiceConfidentiality (L11925)
- def Rule34CostsReconsiderationWindow (L11929)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L11933)
- theorem rule34_default_enforcement_requires_five_day_notice (L11943)
**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 34A — interim payments
**Declarations:** 9  
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)
- structure Rule34AInterimPaymentFacts (L12060)
- def Rule34AApplicationPermitted (L12081)
- def Rule34AApplicationEvidenceCompliant (L12087)
- def Rule34AInterimPaymentOrderPermitted (L12091)
- def Rule34AConfidentialityAndWithdrawal (L12099)
- def Rule34AFinalAdjustmentPermitted (L12103)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L12106)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L12111)
- theorem rule34a_withdrawal_requires_court_consent (L12118)
**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.
### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial
**Declarations:** 13  
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).
- structure Rule38WitnessSubpoena (L12599)
- def Rule38WitnessSubpoenaCompliant (L12622)
- def Rule38DocumentProductionCompliant (L12627)
- def Rule38ThingProductionCompliant (L12639)
- structure Rule38AffidavitEvidence (L12652)
- def Rule38AffidavitEvidencePermitted (L12660)
- structure Rule38CommissionEvidence (L12665)
- def Rule38CommissionOrderPermitted (L12686)
- def Rule38CommissionRecordCompliant (L12697)
- structure Rule38AudiovisualEvidence (L12705)
- def Rule38AudiovisualOrderCompliant (L12716)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L12729)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L12736)
**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.
### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants
**Declarations:** 16  
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
- structure Rule40IndigentApplication (L12762)
- def Rule40ApplicationEligible (L12792)
- def Rule40RegistrarReferralCompliant (L12796)
- theorem rule40_registrar_refers_eligible_indigent_applicant (L12801)
- def Rule40ContinuationApplicationCompliant (L12809)
- def Rule40FinancialQualificationCompliant (L12814)
- def Rule40PractitionerAppointmentCompliant (L12819)
- def Rule40FreeProcessAndControl (L12828)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L12835)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L12840)
- structure Rule40OpponentChallenge (L12847)
- def Rule40OpponentChallengeCompliant (L12855)
- theorem rule40_opponent_remedy_requires_application_on_notice (L12861)
- structure Rule40CostsDistribution (L12870)
- def Rule40CostsDistributionCompliant (L12878)
- theorem rule40_costs_distribution_prioritises_sheriff_then_taxed_practitioner_fees (L12886)
**Proof boundary:** captures natural-person/no-legal-aid eligibility, registrar referral on application and eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Opponent remedies are explicitly represented as an on-notice challenge with a discretionary court outcome; costs distribution captures optional inclusion of fees/disbursements, sheriff-first priority, taxed practitioner fees next and pro-rata allocation where necessary. Detailed adversarial conditions, remaining costs edge cases and complete source/version review remain open.
### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement
**Declarations:** 10  
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).
- structure Rule41WithdrawalFacts (L12899)
- def Rule41WithdrawalPermitted (L12911)
- def Rule41WithdrawalCostsEffect (L12916)
- structure Rule41AbandonmentFacts (L12923)
- def Rule41AbandonmentCompliant (L12935)
- structure Rule41SettlementPerformance (L12946)
- def Rule41SettlementNotificationDuty (L12957)
- def Rule41SettlementJudgmentApplication (L12961)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L12968)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L12979)
**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.
### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions
**Declarations:** 30  
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).
- structure Rule42RescissionVariation (L12989)
- def Rule42GroundForRelief (L13000)
- def Rule42ApplicationAndNoticeCompliant (L13009)
- theorem rule42_ambiguous_order_variation_limited_to_error (L13015)
- theorem rule42_party_application_requires_notice_to_affected_interests (L13021)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L13027)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L13032)
- structure Rule43DispositiveOrder (L13226)
- def Rule43DispositiveOrderCompliant (L13231)
- structure Rule43MatrimonialInterimRelief (L13127)
- def Rule43ReliefWithinScope (L13160)
- def Rule43ApplicationCompliant (L13166)
- def Rule43RespondentReplyCompliant (L13176)
- def Rule43DefaultBar (L13180)
- def Rule43HearingCompliant (L13183)
- def Rule43CourtDiscretionAvailable (L13191)
- def Rule43VariationPermitted (L13197)
- structure Rule43ServiceAddressDistances (L13255)
- def Rule43ServiceAddressDistancesCompliant (L13259)
- theorem rule43_respondent_reply_due_within_ten_days (L13203)
- theorem rule43_material_change_allows_variation (L13208)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L13216)
- structure Rule44DivorceServiceAndContinuation (L13284)
- def Rule44ServiceCompliant (L13292)
- def Rule44ContinuationEligible (L13299)
- def Rule44PostponedUndefendedProceedingMayContinue (L13305)
- theorem rule44_continuation_requires_undefended_postponed_claim (L13309)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L13314)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L13323)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L13329)
**Proof boundary:** models Rule 42's three grounds, including the separate absence-of-affected-party condition in paragraph (a), conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, registrar/notice duties, discretionary evidence/disposition and variation powers, plus a distinct Rule 43(5) requirement that any non-dismissal order ensure a just and expeditious decision; and Rule 44 personal service, the undefended/postponed eligibility gate, permissive continuation before another court and non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 further evidence/costs edges, Rule 44 service exceptions/full divorce procedure and full amendment/source proof remain open.
### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property
**Declarations:** 31  
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).
- structure Rule46ImmovableExecution (L13710)
- def rule46ImmovableExecutionDefault (L13785)
- def Rule46WritMayIssue (L13862)
- def Rule46WritContentCompliant (L13867)
- def Rule46PreferentSaleGate (L13883)
- def Rule46SaleNoticeAndTimingCompliant (L13900)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L13917)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L13924)
- def Rule46ConditionsOfSaleCompliant (L13931)
- def Rule46ConditionsModificationRouteCompliant (L13944)
- def Rule46DistributionCompliant (L13952)
- theorem rule46_writ_requires_movable_return_or_special_executability (L13962)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L13969)
- structure Rule46SheriffSaleAdministration (L13982)
- def Rule46SheriffSaleAdministrationCompliant (L14000)
- structure Rule46PurchaserDefaultAndEviction (L14017)
- def Rule46PurchaserDefaultCompliant (L14032)
- structure Rule46DistributionReview (L14047)
- def Rule46DistributionReviewCompliant (L14065)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L14082)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L14089)
- structure Rule46SheriffEntryForImprovements (L28885)
- def Rule46SheriffEntryCompliant (L28892)
- structure Rule46SaleVenueAuthority (L28932)
- def Rule46SaleVenueAuthorityCompliant (L28939)
- structure Rule46ConditionsAmendmentSubmission (L28969)
- def Rule46ConditionsAmendmentSubmissionCompliant (L28975)
- structure Rule46TransferEffect (L29002)
- def Rule46TransferEffectCompliant (L29009)
- structure Rule46PlanInspectionNotice (L29039)
- def Rule46PlanInspectionNoticeCompliant (L29048)
**Proof boundary:** models the writ gateway, identifiers, attachment/service, sheriff inspection/locksmith threshold, preferent-creditor/reserve-price gate, 45-day sale/special leave, sheriff notices, sale notice content/publication, CPA auction, Form 21 staged conditions, written further/amended conditions to sheriff at least 25 days before sale, conditions modification, sale venue/first-attaching sheriff/good-cause route subject to Rule 46(8)(d), purchaser default/loss report/eviction, transfer against payment and performance with sheriff acts legally effective as if owner, and distribution-plan preparation/notice/inspection at both sheriff and registrar offices with the written-concurrence alternative. Rule 46 remains partial pending full Rule 46A integration, unchanged subrules, detailed preference arithmetic, remaining sale and remedy exceptions, source-version proof and independent review.
### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property
**Declarations:** 21  
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).
- def Rule46AttachmentCompliant (L13872)
- structure Rule46AResidentialExecution (L14146)
- def rule46AResidentialExecutionDefault (L14226)
- def Rule46AApplicationCompliant (L14308)
- def Rule46APrimaryResidenceOrderPermitted (L14316)
- def Rule46ARespondentAndHearingCompliant (L14326)
- def Rule46AEvidenceCompliant (L14352)
- def Rule46AReservePriceAndAuctionReview (L14363)
- def Rule46ACourtPowers (L14389)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L14401)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L14413)
- structure Rule46AApplicantNoticeContent (L28502)
- def Rule46AApplicantNoticeContentCompliant (L28512)
- structure Rule46AAdditionalServiceDirection (L28555)
- def Rule46AAdditionalServiceDirectionCompliant (L28561)
- structure Rule46AHighestBidSaleAfterReserveFailure (L28588)
- def Rule46AHighestBidSaleAfterReserveFailureCompliant (L28596)
- structure Rule46AConditionsOfSaleDirection (L28640)
- def Rule46AConditionsOfSaleDirectionCompliant (L28646)
**Proof boundary:** models primary-residence identification, alternative means and court-order-before-writ gate; Form 2A, affected-party notice and personal service/authorised alternative; notice content including hearing date, appearance and 10-day affidavit instructions, applicant/respondent address and email/postal/fax requirements; respondent opposition/submission alternatives and affidavit contents; set-down timing; supporting valuation/encumbrance documents and court-called documents; court powers and good-cause condonation; reserve-price factors, five-day sheriff report, mandatory reconsideration and conditional highest-bid sale; additional-party service direction and court-initiated/affected-party conditions-of-sale power. Rule 46A remains partial pending full clause-level adversarial tests, integration with Rule 46(5)(a) entities and execution-sale procedure, source-version proof and independent review.
- def Rule46ARespondentResponseCompliant (L14335)
- def Rule46ACondonationPermitted (L14383)
### lean/RuleSpecificModels.lean — Rule 47 — security for costs
**Declarations:** 12  
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).
- structure Rule47SecurityForCosts (L14431)
- def Rule47DemandCompliant (L14455)
- def Rule47CourtApplicationAvailable (L14463)
- def Rule47CourtDefaultRemedyAvailable (L14471)
- def Rule47SecurityFormCompliant (L14475)
- def Rule47RegistrarAmountDecisionFinal (L14480)
- def Rule47RegistrarIncreaseAvailable (L14487)
- theorem rule47_security_demand_requires_grounds_and_amount (L14493)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L14499)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L14508)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L14515)
- def rule47SecurityDefault (L29085)
**Proof boundary:** models entitlement/desire and prompt demand notice with grounds and amount; final registrar amount determination where only the amount is contested; optional on-notice court application/stay route after contested liability or 10-day non-furnishing; discretionary default remedies only after a reasonable time; registrar-directed form/amount/manner unless court or parties direct otherwise; and increase on beneficiary application, notice and insufficiency with final decision. A reusable false-state fixture and positive/negative regression matrix now exercise each branch. Rule 47A remains a separate model for the legal-aid exemption. Entitlement categories, reasonable-time boundaries, costs consequences and complete source-version proof remain open.
### lean/RuleSpecificModels.lean — Rule 48 — review of taxation
**Declarations:** 14  
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).
- structure Rule48TaxationReview (L14524)
- def Rule48ReviewNoticeCompliant (L14565)
- def Rule48TaxingMasterCaseCompliant (L14577)
- def Rule48SubmissionsSequenceCompliant (L14585)
- theorem rule48_optional_submission_route_does_not_force_a_report (L14599)
- def Rule48FurtherInformationCompliant (L14607)
- def Rule48JudicialPowersAvailable (L14616)
- def Rule48CostsDiscretionAvailable (L14622)
- theorem rule48_review_notice_due_within_fifteen_days (L14626)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L14631)
- theorem rule48_stated_case_records_any_finding_of_fact (L14637)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L14643)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L14653)
- def rule48TaxationDefault (L29223)
**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. An integrated false-state fixture and positive/negative regression matrix exercises notice, R100, optional submissions, new-ground limits, further information and judicial/cost powers. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment
**Declarations:** 61  
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).
- structure Rule45ExecutionWrit (L14668)
- def Rule45WritIssueCompliant (L14698)
- def Rule45CostsDistributionCompliant (L14705)
- def Rule45MovableAttachmentCompliant (L14711)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L14728)
- def Rule45ThirdPartyClaimRetentionRequired (L14737)
- def Rule45SheriffReturnCompliant (L14741)
- structure Rule45MovableSale (L14744)
- def Rule45MovableSaleCompliant (L14760)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L14773)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L14780)
- structure Rule45IncorporealAttachment (L14802)
- def Rule45IncorporealAttachmentComplete (L14816)
- structure Rule45ThirdPartyInterestAttachment (L14825)
- def Rule45ThirdPartyInterestAttachmentComplete (L14832)
- def Rule45ThirdPartyInterestInspectionPower (L14840)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L14845)
- structure Rule45GarnisheeAttachment (L14852)
- def Rule45GarnisheeAttachmentPermitted (L14881)
- def Rule45GarnisheeReceiptEffect (L14886)
- def Rule45GarnisheeDefaultNoticeRequired (L14890)
- def Rule45GarnisheeShowCauseAvailable (L14893)
- def Rule45GarnisheeUncontestedExecutionPower (L14898)
- def Rule45GarnisheePartDisputeRemedy (L14903)
- def Rule45GarnisheeNoAdmissionRemedy (L14907)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L14911)
- def Rule45GarnisheeAlternativeDispositionPower (L14916)
- def Rule45GarnisheeSafeguards (L14921)
- def rule45GarnisheeDefault (L14927)
- def rule45MovableDistributionDefault (L15363)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L14956)
- theorem rule45_garnishee_default_requires_sheriff_notification (L14962)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L14969)
- structure Rule45SecurityUndertaking (L15049)
- def Rule45SecurityUndertakingCompliant (L15058)
- structure Rule45CustodyAndStorage (L15065)
- def Rule45CustodyAndStorageCompliant (L15073)
- structure Rule45MovableDistribution (L15081)
- def Rule45MovableDistributionCompliant (L15099)
- def Rule45IncorporealInspectionPower (L15117)
- structure Rule45LienAttachment (L15121)
- def Rule45LienAttachmentComplete (L15128)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L15133)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L15140)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L15146)
- def Rule45ThirdPartyRightsCompliant (L15153)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L15159)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L15165)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L15172)
- structure Rule45UntaxedCostsException (L28303)
- def Rule45UntaxedCostsExceptionCompliant (L28311)
- structure Rule45GarnisheeDisproportionateCostChoice (L28347)
- def Rule45GarnisheeDisproportionateCostChoiceCompliant (L28355)
- structure Rule45IncorporealPriorApplication (L28389)
- def Rule45IncorporealAttachmentMayProceedWithoutPriorApplication (L28393)
- structure Rule45UndertakingProductionDuty (L28415)
- def Rule45UndertakingProductionCompliant (L28420)
- structure Rule45LienInspection (L28444)
- def Rule45LienInspectionPower (L28449)
- structure Rule45GarnisheeShowCauseRight (L28466)
- def Rule45GarnisheeShowCauseRightCompliant (L28471)
**Proof boundary:** models writ/costs alternatives and distribution exclusion, including the specified untaxed-cost exception; sheriff location, satisfaction demand, property-pointing/search sequence, inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 surety/custody and the conditional duty to produce property unless attachment is legally removed; ordinary/perishable sale split and inter-sheriff notices; incorporeal, pledged/leased/conditional-sale interest and lien attachment, including no-prior-application and warrant-exhibition inspection powers; garnishee attachment, receipt, default notification, creditor show-cause right, contested/uncontested remedies, court-cost discretion and disproportionate-cost comparison/alternative powers; distribution, prior hypothec, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, complete source-version proof, sale-timing tension and independent practitioner review remain open. Rule 45(12)(h)–(k) are marked repealed in the supplied text; no reconstruction.
### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders
**Declarations:** 3  
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).
- structure Rule45ASuspension (L15551)
- def Rule45ASuspensionPermitted (L15558)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L15562)
**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.
### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope
**Declarations:** 3  
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).
- structure Rule1AEJusticeOperationalScope (L15612)
- def Rule1AEJusticeApplies (L15616)
- theorem rule1a_ejustice_applies_only_where_operational (L15619)
**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.
### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders
**Declarations:** 9  
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).
- def rule30ADefaultNoticeDeadlineSpecification (L1830)
- def Rule30ATenCourtDaysElapsed (L1840)
- def Rule30ACourtOrderNormativeForce (L1913)
- theorem rule30A_court_order_is_discretionary (L1915)
- structure Rule30AComplianceNotice (L15626)
- def Rule30AQualifyingDefault (L15638)
- def Rule30ANoticeAndApplicationPermitted (L15643)
- def Rule30ACourtRemedies (L15649)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L15653)
**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.
### lean/RuleSpecificModels.lean — Rule 58 — clause-level interpleader model
**Declarations:** 11  
**Rule/source references:** [Rule 58, source transcription lines 5648–5734](../Uniform-Rules-of-Court.md#L5648-L5734); [Rule 1 court-day definition, source transcription lines 310–357](../Uniform-Rules-of-Court.md#L310-L357)
- structure Rule58Interpleader (L17063)
- def Rule58InterpleaderNoticePower (L17115)
- def Rule58ExecutionInterpleaderRolesCompliant (L17120)
- def Rule58SubjectMatterSecured (L17126)
- def Rule58NoticeAndAffidavitCompliant (L17139)
- def Rule58ClaimantServiceDetailsCompliant (L17152)
- def Rule58ClaimantDefaultRemedy (L17161)
- def Rule58CourtPowersAndStay (L17169)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L17187)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L17196)
- def rule58InterpleaderFixture (L17204)
### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation
**Declarations:** 22  
**Rule/source references:** [Rules 59–61, supplied Uniform Rules transcription lines 5735–5810](../Uniform-Rules-of-Court.md#L5735-L5810).
- structure Rule59SwornTranslatorAdmission (L15662)
- def Rule59AdmissionCompliant (L15684)
- def rule59ValidTranslatorFixture (L15817)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L15705)
- theorem rule59_cross_division_recognition_requires_scope_and_registrar_notification (L15715)
- structure Rule60DocumentTranslation (L15878)
- def Rule60SwornTranslationPrimaFacieEffect (L15893)
- def Rule60SwornTranslationRequired (L15899)
- def Rule60TranslationCompliant (L15913)
- def Rule60AlternativeTranslationPermitted (L15905)
- theorem rule60_nonofficial_document_requires_sworn_or_lawful_alternative (L15919)
- theorem rule60_alternative_admission_requires_exception_competence_and_correctness (L15928)
- structure Rule61InterpreterUse (L16057)
- def Rule61InterpreterRequired (L16071)
- def Rule61CompetenceInquiryPower (L16078)
- def Rule61CompetenceInquiryLawful (L16082)
- def Rule61InterpretationCostsCompliant (L16086)
- theorem rule61_reasonable_request_does_not_compel_inquiry (L16099)
- theorem rule61_inquiry_without_rule61_2_trigger_is_not_authorised (L16119)
- theorem rule61_official_language_request_uses_party_cost_unless_court_orders_otherwise (L16136)
- theorem rule61_costs_are_not_triggered_without_interpreter_service (L16146)
- theorem rule61_interpreter_must_be_competent_and_sworn (L16129)
**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.
### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline
**Declarations:** 27  
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).
- structure Rule49CivilAppealLifecyclePre2026 (L16216)
- def Rule49Pre2026LeaveApplicationCompliant (L16244)
- def Rule49Pre2026AppealNoticeCompliant (L16250)
- def Rule49Pre2026CrossAppealCompliant (L16254)
- def Rule49Pre2026NoticeParticularsCompliant (L16257)
- def Rule49Pre2026SetDownAndLapseCompliant (L16260)
- def Rule49Pre2026RecordAndHearingCompliant (L16265)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L16274)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L16283)
- structure Rule49ACriminalFullCourtAppealPre2026 (L16290)
- def Rule49APre2026CriminalAppealCompliant (L16305)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L16316)
- structure Rule50MagistratesCivilAppealPre2026 (L16323)
- def Rule50Pre2026AppealProsecutionCompliant (L16342)
- def Rule50Pre2026SetDownCompliant (L16349)
- def Rule50Pre2026RecordCompliant (L16356)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L16360)
- structure Rule51MagistratesCriminalAppealPre2026 (L16370)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L16390)
- def Rule51Pre2026RecordResponsibilityCompliant (L16397)
- def Rule51Pre2026Section309CNoticeCompliant (L16403)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L16409)
- theorem rule51_pre2026_record_responsibility_is_representation_sensitive (L16430)
- theorem rule51_pre2026_setdown_requires_judge_president_day_and_notice (L16420)
- structure Rule52SupremeCourtAppealRecordPre2026 (L16439)
- def Rule52Pre2026RecordTransmissionCompliant (L16451)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L16461)
**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.
### lean/RuleSpecificModels.lean — Rules 55–57A — circuit process and curatorship
**Declarations:** 29  
**Rule/source references:** [Rules 55–57A, Uniform Rules of Court, source transcription lines 5387–5647](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5647).
- structure Rule55CircuitCourtProcess (L16479)
- def Rule55SummonsProcessCompliant (L16524)
- def Rule55ArrestProcessCompliant (L16532)
- def Rule55UnpaidFineExecutionCompliant (L16548)
- inductive Rule55SummonsIssuer (L16472)
- def Rule55SummonsIssuerAuthorised (L16511)
- def Rule55ProcessDateSignatureAndDirectionCompliant (L16518)
- def Rule55WarrantListTransmissionCompliant (L16538)
- def Rule55ProvincialExecutionProcessMayIssue (L16542)
- def Rule55FineReturnCompliant (L16551)
- def Rule55MultiDistrictClerkDutiesCompliant (L16564)
- structure Rule56CriminalServiceAndEvidence (L16569)
- def Rule56PoliceServicePermitted (L16576)
- def Rule56Rule39EvidenceProvisionsApply (L16580)
- structure Rule57CuratorshipApplication (L16583)
- def Rule57InitialApplicationCompliant (L16633)
- def Rule57SupportingEvidenceCompliant (L16640)
- def Rule57CuratorBonisExtensionCompliant (L16672)
- theorem rule57_subrule13_applies_subrules_one_to_eleven_mutatis_mutandis (L16676)
- def Rule57CuratorAndMasterReportsCompliant (L16656)
- def Rule57ReleaseApplicationCompliant (L16666)
- structure Rule57APOCAApplication (L17032)
- def Rule57APOCAApplicationCompliant (L17049)
- def Rule57AInterlocutoryApplicationCompliant (L17060)
- def rule57CuratorshipFixture (L16839)
- theorem rule57_available_medical_evidence_requires_two_recent_reports (L16814)
- def Rule57ReleaseCourtPowersAvailable (L16684)
- theorem rule57_release_requires_at_least_fifteen_days_notice_to_curator_and_master (L16826)
- theorem rule57_release_master_reports_without_delay_and_comments_to_court (L16832)
**Proof boundary:** Partial models for Rule 55 Circuit Court process, Rule 56 optional police service and Rule 39 evidence cross-application, Rule 57 initial curatorship applications and qualified witness/medical evidence, the consultation safeguard before withholding information from the patient, numeric 15-day release notice, prompt Master report/comment and the listed discretionary release-hearing powers, and Rule 57A POCA curator applications. Rule 57 subrules (4), (8)–(11), (14)–(15) and other remaining procedural safeguards remain open; subrule (13)'s curator bonis extension now has an explicit necessary-changes predicate and theorem.
### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs
**Declarations:** 32
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).
- inductive Rule63DocumentKind (L17411)
- def Rule63DocumentDefinitionCompliant (L17445)
- structure Rule63ForeignDocumentAuthentication (L17420)
- def Rule63RecognisedAuthenticationRoute (L17451)
- def Rule63CourtOrPublicOfficeAcceptancePower (L17462)
- def Rule63AuthenticationSufficient (L17467)
- def Rule63MagistratesPowerOfAttorneyExemption (L17481)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L17486)
- theorem rule63_actual_signature_acceptance_is_discretionary (L17599)
- structure Rule64RecordsRetention (L17789)
- def Rule64CivilFileDestructionPermitted (L17809)
- def Rule64ACriminalRecordTransferDue (L17817)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L17822)
- def Rule64CivilFileDestructionPower (L17804)
- def Rule64CivilFileDestructionAuthorised (L17814)
- theorem rule64_destruction_power_does_not_compel_authorisation (L17832)
- theorem rule64a_transfer_requires_scope_disposal_and_thirty_years (L17851)
- structure Rule65ForeignCommissioner (L17860)
- def Rule65CommissionerEnrolmentCompliant (L17866)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L17871)
- inductive Rule67AScale (L17879)
- inductive Rule67ACostsFactor (L17888)
- structure Rule67ACostsAwardAndTaxation (L17897)
- def Rule67ACostsTariffCompliant (L17928)
- def Rule67AScaleDeterminationCompliant (L17955)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L17959)
- theorem rule67a_taxing_master_guidelines_are_only_available_for_discretionary_items (L17968)
- def rule67ACostsFixture (L17979)
- def rule63OrdinaryAuthenticationFixture (L17491)
**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.
### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules
**Declarations:** 9  
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.
- structure Rule71RepealScope (L18250)
- def Rule71RepealApplies (L18257)
- theorem rule71_appended_schedule_exception_preserves_rule (L18264)
- The Rule 71 model separates the section 46 repealed-law route from the section 43(2)(a), as substituted by section 11, route. Its repeal trigger is limited to rules regulating provincial/local division proceedings and excludes rules expressly preserved in the appended Schedule.
**Source boundary:** Rule 71 text and appended Schedule in Uniform-Rules-of-Court.md; no additional authority introduced.
**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.
**Declarations:** 9  
- inductive Rule71PreservedScheduleEntry (L18156)
- def rule71PreservedScheduleEntries (L18199)
- theorem rule71_appended_schedule_has_forty_source_rows (L18276)
- theorem rule71_appended_schedule_entries_are_unique (L18280)
- The Schedule catalogue enumerates all 40 rows printed under Transvaal, Orange Free State, Cape Province, Natal, Eastern Cape and Griqualand West. A grouped rule range remains one source row; no missing historic text is reconstructed.

- def rule71ScheduleEntryIsPreserved (L18242)
- theorem rule71_every_schedule_entry_is_preserved (L18245)
- The repeal exception is now represented by an optional member of the exact 40-entry Schedule type, rather than an ungrounded boolean. Every constructor is proved to occur in the preserved-entry list.
### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements
**Declarations:** 32  
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).
- structure Rule1BSystemScope (L18545)
- def Rule1BSystemScopeCompliant (L18553)
- theorem rule1b_scope_includes_appeals_and_reviews (L18558)
- structure Rule1BRegisteredUser (L18563)
- def Rule1BRegisteredUserCompliant (L18573)
- structure Rule1BPDFUpload (L18582)
- def Rule1BPDFDocumentCompliant (L18597)
- def Rule1BRegistrarOrCourtMaySendDocuments (L18608)
- def Rule1BNonPDFExhibitCompliant (L18612)
- structure Rule1BHyperlinks (L18616)
- def Rule1BHyperlinkCompliant (L18623)
- structure Rule1BHardCopyUpload (L18629)
- def Rule1BHardCopyCompliant (L18640)
- structure Rule1BSizeAndImageHandling (L18650)
- def Rule1BSegmentationCompliant (L18657)
- def Rule1BImageQualityCompliant (L18662)
- structure Rule1BExhibitRecord (L18665)
- def Rule1BExhibitRecordCompliant (L18673)
- structure Rule1BExistingProceedingTransition (L18679)
- def Rule1BExistingProceedingCompliant (L18686)
- structure Rule1BFilingTimeAndOutage (L18695)
- def Rule1BTimeAndFilingCompliant (L18706)
- def Rule1BOutageFallbackCompliant (L18711)
- structure Rule1BRejectionAndService (L18717)
- def Rule1BRejectionCompliant (L18732)
- def Rule1BServiceMethodCompliant (L18738)
- structure Rule1BServiceDeskAndAdjudication (L18746)
- def Rule1BServiceDeskCompliant (L18758)
- def Rule1BAdjudicationRoute (L18767)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L18771)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L18778)
- theorem rule1b_rejected_document_resubmission_is_one_day (L18785)
**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.
### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation
**Declarations:** 39  
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).
- structure Rule68SheriffTariffApplication (L18355)
- def Rule68InFormaPauperisServiceCompliant (L18372)
- def Rule68LeastCostMethodCompliant (L18378)
- def Rule68SheriffFeeDisputeCompliant (L18384)
- def Rule68SheriffAccountTaxationTimely (L18388)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L18431)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L18438)
- inductive Rule68Item12ChargeKind (L18395)
- structure Rule68Item12FeeClaim (L18402)
- def Rule68Item12FeeClaimCompliant (L18410)
- structure Rule68Item3TravelClaim (L19991)
- def Rule68Item3TravelClaimCompliant (L19999)
- structure Rule68Item3SharedJourneyAllocation (L20012)
- def Rule68Item3SharedJourneyAllocationCompliant (L20021)
- structure Rule68Item4PostageClaim (L20031)
- def Rule68Item4PostageClaimCompliant (L20041)
- inductive Rule68Item5aChargeKind (L20142)
- structure Rule68Item5aFeeClaim (L20149)
- def Rule68Item5aFeeClaimCompliant (L20157)
- structure Rule68Item5bEjectmentFeeClaim (L20173)
- def Rule68Item5bEjectmentFeeClaimCompliant (L20179)
- inductive Rule68Item5cFirstCharges (L20254)
- structure Rule68Item5cFirstFeeClaim (L20261)
- def Rule68Item5cFirstFeeClaimCompliant (L20270)
- inductive Rule68Item5cMiddleChargeKind (L20330)
- structure Rule68Item5cMiddleFeeClaim (L20339)
- def Rule68Item5cMiddleFeeClaimCompliant (L20349)
- inductive Rule68Item5cSaleNoticeChargeKind (L20437)
- structure Rule68Item5cSaleNoticeFeeClaim (L20443)
- def Rule68Item5cSaleNoticeFeeClaimCompliant (L20456)
- inductive Rule68Item5cAuctionServiceKind (L20543)
- structure Rule68Item5cAuctionServiceFeeClaim (L20551)
- def Rule68Item5cAuctionServiceFeeClaimCompliant (L20557)
- structure Rule68Item5cImmovableSaleCommission (L20572)
- def Rule68Item5cImmovableSaleCommissionCompliant (L20579)
- inductive Rule68Item5cPostSaleChargeKind (L20666)
- structure Rule68Item5cPostSaleFeeClaim (L20678)
- def Rule68Item5cPostSaleFeeClaimCompliant (L20693)
**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.
- theorem rule68_sheriff_account_taxation_request_within_ninety_days (L18423)
### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52
**Declarations:** 46  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).
**Rule49 current:**
- structure Rule49CivilAppealCurrent2026 (L21229)
- def Rule49CurrentLeaveApplicationCompliant (L21274)
- def Rule49CurrentSetDownCompliant (L21280)
- def Rule49CurrentLapseCompliant (L21295)
- def Rule49CurrentRecordDeliveryCompliant (L21304)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L21313)
- def Rule49CurrentHeadsAndNoticeCompliant (L21319)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L21326)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L21333)
- theorem rule49_current_no_setdown_means_appeal_lapses (L21349)
**Rule49A current:**
- structure Rule49ACriminalAppealCurrent2026 (L21356)
- def Rule49ACurrentAddressNoticeCompliant (L21391)
- def Rule49ACurrentRecordAndFeeCompliant (L21410)
- def Rule49ACurrentWrittenArgumentCompliant (L21426)
- def Rule49ACurrentRecordResponsibility (L21444)
- theorem rule49a_current_unrepresented_notice_may_be_sent_to_registrar_or_dpp (L21450)
- def rule49AWrittenArgumentFixture (L29486)
- structure Rule49AAppellantRecordCopyChoice (L29415)
- def Rule49AAppellantRecordCopyChoiceCompliant (L29424)
**Rule50 current:**
- theorem rule50_current_appellant_setdown_application_is_within_forty_days (L21591)
- theorem rule50_current_respondent_fallback_is_before_sixty_days_and_in_like_manner (L21600)
- theorem rule50_current_appellant_address_requirements (L21613)
- theorem rule50_current_respondent_address_requirements (L21624)
- structure Rule50MagistratesAppealCurrent2026 (L21460)
- def Rule50CurrentSetDownCompliant (L21518)
- def Rule50CurrentRecordCompliant (L21562)
- def Rule50CurrentHeadsCompliant (L21583)
- theorem rule50_current_application_deems_appeal_prosecuted (L21636)
- theorem rule50_current_record_has_2026_ejustice_or_conventional_copy_route (L21647)
**Rule51 current:**
- structure Rule51CriminalAppealCurrent2026 (L21655)
- def Rule51CurrentNoticeServiceCompliant (L21726)
- def Rule51CurrentSection309CNoticeCompliant (L21743)
- def Rule51CurrentIntegratedCompliant (L21835)
- theorem rule51_current_integrated_case_requires_all_rule_51_compliance_dimensions (L21842)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L21852)
- theorem rule51_current_section309c_notice_requires_ten_days_or_both_agreements (L30914)
- theorem rule51_current_section309c_hand_delivery_requires_registrar_receipt_proof (L30924)
**Rule52 current:**
- structure Rule52SupremeCourtAppealCurrent2026 (L21862)
- def Rule52CurrentRecordTransmissionCompliant (L21902)
- theorem rule52_current_section319_record_has_one_certified_sca_copy (L21958)
**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.
- def Rule49ACurrentSetDownCompliant (L21438)
- theorem rule52_current_sections316_318_require_six_sca_copies (L21967)
- def Rule52CurrentAppellantCopyFeeCompliant (L21891)
- theorem rule52_abbreviated_record_requires_party_consent_sufficient_parts_certification_and_whole_record_power (L21931)
- theorem rule52_registrar_poverty_determination_requires_final_decision (L21942)
- theorem rule52_free_copy_requires_final_poverty_determination (L21950)
### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes
**Declarations:** 13  
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).
- structure Rule53ReviewRecordAccessCurrent2026 (L22075)
- def Rule53CurrentNoticeServiceCompliant (L22096)
- def Rule53CurrentRecordDispatchCompliant (L22100)
- def Rule53CurrentRegistrarAccessCompliant (L22105)
- def Rule53CurrentApplicantRecordPortionsCompliant (L22116)
- def Rule53CurrentTranscriptionCostsCompliant (L22124)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L22129)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L22134)
- def rule53CurrentRecordAccessFixture (L22146)
- theorem rule53_current_transcription_costs_are_allocated_if_incurred (L22167)
- theorem rule53_current_email_access_fallback_requires_chosen_service_address (L22202)
- theorem rule53_current_hardcopy_fallback_requires_charge_and_delivery (L22211)
- theorem rule53_current_applicant_must_return_record_portions_by_permitted_channel (L22220)
**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and conditional transcription-cost allocation only where costs are incurred. Positive and negative branch proofs cover each registrar-to-applicant access route, charge and e-Justice failure, and each applicant-to-registrar return route. Full interactions with access permissions, service and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model
**Declarations:** 13  
**Rule/source references:** [Rule 3A, source transcription lines 401–460](../Uniform-Rules-of-Court.md#L401-L460).
- structure Rule3AAdvocateAdmission (L22302)
- def Rule3AInitialApplicationCompliant (L22339)
- def Rule3ASupplementalDocumentsCompliant (L22370)
- def Rule3AOathCompliant (L22375)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L22381)
- theorem rule3a_admission_requires_oath_or_affirmation (L22389)
- theorem rule3a_initial_bundle_must_meet_six_week_deadline (L22396)
- theorem rule3a_prior_attorney_certificate_must_meet_six_week_deadline (L22404)
- theorem rule3a_bar_or_society_service_must_meet_six_week_deadline (L22429)
- theorem rule3a_identity_verification_affidavit_requires_qualified_examiner (L22437)
- theorem rule3a_supplemental_service_excludes_paragraph_b_and_ba_material (L22444)
**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The printed amendment/version chain requires further source proof. No external statutory dependency is imported; any dependency outside the permitted source documentation remains unresolved.
- theorem rule3a_applicant_affidavit_must_meet_six_week_deadline (L22413)
- theorem rule3a_identity_verification_affidavit_must_meet_six_week_deadline (L22421)
### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model
**Declarations:** 10  
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).
- structure Rule16AAmicusApplication (L22512)
- def Rule16AConstitutionalNoticeCompliant (L22537)
- def Rule16AConsentAdmissionCompliant (L22544)
- def Rule16AContestedAdmissionCompliant (L22551)
- def Rule16AOppositionCompliant (L22559)
- def Rule16ACourtControl (L22563)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L22569)
- theorem rule16a_contested_route_requires_service_on_all_parties (L22576)
**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.
- theorem rule16a_contested_route_requires_inability_to_obtain_consent (L22586)
- theorem rule16a_court_may_amend_only_terms_agreed_in_writing (L22593)
### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model
**Declarations:** 3  
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).
- structure Rule47ALegalAidSecurity (L22602)
- def Rule47ASecurityExemptionApplies (L22607)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L22612)
**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.
### lean/RuleSpecificModels.lean — Rule 68 tariff item 5(d)–(e) — movable execution and possession
**Declarations:** 5  
**Rule/source references:** [Rule 68 tariff items 5(d)–(e), supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
- def rule68MovablePercentageFeeHundredths (L32808)
- def rule68MovableWritSaleCommissionHundredths (L32811)
- structure Rule68MovablePropertyAndPossessionTariff (L32816)
- def Rule68MovablePropertyAndPossessionTariffCompliant (L32887)
- def rule68MovablePropertyAndPossessionFixture (L32963)
**Proof boundary:** models item 5(d)(i) and (vii) as 9% of the relevant payment with R100 minimum and R974 maximum; (ii) abortive attachment attempt at R100; (iii) withdrawal/stay before attachment at R32; (iv) attachment at R223; (v) R26 first notice and R16 for each additional identical notice; (vi) 3% of the lesser of attached-property value and writ amount, capped at R672; (viii) 9% of money taken in execution, capped at R974; (ix) sale-advertisement preparation at R100; (x) 9% on the first R15,000 or part and 6% thereafter, capped at R634; (xii) third-party claim/release commission protection and the written-direction exception; (xiii) insurance only where necessary and directed in writing, with R53 inclusive fee plus reimbursement of the premium paid. Percentage values are represented in hundredths of a cent to preserve exact arithmetic without inventing a rounding convention. Item 5(d)(xi) is printed as an ellipsis in the supplied source and is deliberately not reconstructed. Item 5(e)(i) requires the continuous and necessary presence of each officer, employed and paid by the sheriff solely to retain possession, and caps a reasonable inclusive fee at R185 per officer per day; (ii) permits only reasonable and necessary removal/storage expenses and reasonable animal stabling/feeding charges; (iii) permits necessary livestock-tending expenses; (iv) permits R8 per day only where no officer is left, no security bond is taken and the attached property remains under sheriff supervision. Positive and negative tests cover the percentage floors/caps, notice aggregation, lesser-value basis, third-party release exception, insurance premium, officer-presence definition, daily cap, ancillary expenses and no-officer/no-bond supervision route. Sole source is the supplied Rule 68 tariff text in Uniform-Rules-of-Court.md; no external source is introduced. Rule 68 remains Partial.

### lean/RuleSpecificModels.lean — Rule 68 tariff items 6–17 — remaining sheriff charges
**Declarations:** 3  
**Rule/source references:** [Rule 68 tariff items 6–17, supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
- structure Rule68RemainingTariffItems (L33299)
- def Rule68RemainingTariffItemsCompliant (L33355)
- def rule68RemainingTariffItemsFixture (L33407)
**Proof boundary:** item 6(a) inventory and stocktaking at R185 per hour or part; item 6(b) necessary inventory assistance at a reasonable inclusive daily fee capped at R185; item 7 returns at R61 per original process, limited to one person per original and providing the return copy when requested; item 8 bail/suretyship/indemnity instrument at R36; item 9 models necessity and A4-page count but deliberately leaves the rate unresolved because the supplied text prints the amount as “8,.0”; item 10 is an ellipsis in the supplied text and remains unmodelled; item 11 criminal-session attendance at R148 per hour or part, capped at R672 per day; item 12 necessary non-formal letters/faxes/e-mails at R27 each, excluding formal letters accompanying process or returns; item 13 necessary telephone attendance at R24 each; item 14 necessary fax/e-mail transmission or receipt at R10 per page, represented separately from telephone attendance; item 15 actual bank charges only; item 16 Rule 58 interpleader at R937; item 17 R330 additional urgent/after-hours charge only on the mandator's written instruction for an item 2 or item 5 service/execution, irrespective of success, payable by the mandator unless the court orders otherwise. Urgency is same-day or within 24 hours of written instruction; after-hours means before 07:00 or after 19:00 Monday–Friday, or Saturday, Sunday or public holiday. Tests cover hourly/day caps, per-process person limit, exact fixed charges, formal-letter exclusion, actual bank charges, Rule 58 gate, 24-hour and after-hours boundaries, payer allocation and the fee's independence from service success. Sole source is the supplied Rule 68 tariff in Uniform-Rules-of-Court.md; no external source is introduced.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model
**Declarations:** 7  
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.
- structure Rule68AIntermediaryAllowance (L22624)
- def Rule68AAppearanceFeeCompliant (L22649)
- def Rule68ATransportAllowanceCompliant (L22654)
- def Rule68ASubsistenceAllowanceCompliant (L22665)
- def rule68ARegressionFixture (L34858)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L22675)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L22681)
**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain unresolved unless the relevant rate source is already included directly in the permitted Uniform Rules source documentation. Nine new positive/negative regression fixtures test the 9-hour daily appearance cap, least-cost public transport, private-transport mileage conditions, the 24-hour subsistence boundary, and the supporting-document requirement for shorter absences.
### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model
**Declarations:** 9  
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.
- structure Rule69AdvocateTariffApplication (L22691)
- def Rule69MultiplePractitionerFeesCompliant (L22721)
- def Rule69ScaleFeeCompliant (L22726)
- def Rule69AppearanceFeeCompliant (L22735)
- def Rule69ReservationFeeCompliant (L22755)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L22766)
- def rule69ReservationFeeFixture (L22799)
- theorem rule69_claimed_reservation_fee_requires_charge_and_within_seven_days (L22784)
- def Rule67A69MultiplePractitionerFeesCompliant (L22837)
- theorem rule67a69_multiple_practitioner_fee_claim_requires_rule69_court_authorisation (L22845)
- theorem rule67a69_multiple_practitioner_bill_requires_cost_order_indication (L22853)
**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.
- theorem rule69_item_three_work_requires_quarter_hour (L22773)
### lean/RuleSpecificModels.lean — Rule 70(3B)–(4) — taxation inspection and hearing notice
**Declarations:** 6  
**Rule/source references:** [Rule 70(3B)–(4), supplied source text](../Uniform-Rules-of-Court.md#L6524); [Rule 1 court-day definition, same supplied source](../Uniform-Rules-of-Court.md#L1).
- structure Rule70TaxationNoticeProcedure (L23065)
- def Rule70TaxationNoticeProcedureCompliant (L23089)
- theorem rule70_taxation_requires_due_notice_and_ten_day_hearing_notice_unless_exception (L23117)
- theorem rule70_pre_enrolment_notice_requires_ten_day_inspection_window (L23130)
- theorem rule70_opposition_notice_requires_items_and_brief_reasons (L23143)
- def rule70TaxationNoticeFixture (L23152)
**Proof boundary:** models the pre-enrolment Form 26-style notice, 10-court-day inspection opportunity, 10-court-day opposition period with item/reason particulars, the always-required due Rule 70(3B) notice, Rule 70(4)'s separate 10-court-day hearing notice and its three exceptions, and the restricted absence-proceeding route. Seasonal taxation restrictions under Rule 70(3C) remain separately modelled. Remaining Rule 70(1)–(10) conditions and full tariff audit remain open.
### lean/RuleSpecificModels.lean — Rule 70(5)–(5A) — taxing-master discretion and misconduct
**Declarations:** 5  
**Rule/source references:** [Rule 70(5)–(5A), supplied source text and inline annotations](../Uniform-Rules-of-Court.md#L6524).
- structure Rule70TaxingMasterDiscretionAndMisconduct (L23225)
- def Rule70TaxingMasterDiscretionAndMisconductCompliant (L23250)
- theorem rule70_tariff_departure_requires_exceptional_inequity (L23279)
- theorem rule70_wasted_costs_require_failure_or_withdrawal (L23287)
- def rule70TaxingMasterDiscretionFixture (L23294)
**Proof boundary:** models extraordinary/exceptional and inequitable tariff departure; the enumerated complexity/time/subject-matter/amount factors; wasted-cost triggers and consideration of appropriate facts/circumstances; the de bonis propriis attorney order; and the three misconduct response routes, including judge-in-chambers referral/report and contempt conditions. Remaining Rule 70 subrules and tariff catalogue proof remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model
**Declarations:** 19  
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.
- structure Rule16RepresentationStatus (L23415)
- def Rule16InitialRepresentationNoticeCompliant (L23445)
- def Rule16TerminationNoticeCompliant (L23449)
- def Rule16ServiceAddressEffect (L23458)
- def Rule16AttorneyWithdrawalNoticeCompliant (L23465)
- def Rule16FormerClientAddressAndCosts (L23473)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L23481)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L23488)
- theorem rule16_service_address_change_preserves_prior_valid_service (L23500)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L23510)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L23518)
- structure Rule16Rule40TerminationGateway (L25109)
- def Rule16Rule40TerminationGatewayValid (L25113)
- theorem rule16_party_termination_is_subject_to_rule40 (L25118)
- structure Rule16IntegratedTermination (L25124)
- def Rule16IntegratedTerminationCoherent (L25128)
- def ValidRule16IntegratedTermination (L25133)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L25139)
**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.
- theorem rule16_no_further_attorney_requires_rule16_2b_address_particulars (L23560)
### lean/RuleSpecificModels.lean — Rule 7 — current authority-to-act model
**Declarations:** 13  
**Rule/source references:** [Rule 7, source transcription lines 1019–1060](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1060).
- structure Rule7AuthorityToAct (L23586)
- def Rule7AuthorityDisputeCompliant (L23609)
- def Rule7AuthorityAfterDisputeCompliant (L23615)
- def Rule7AppealPowerCompliant (L23621)
- def Rule7PowerExecutionCompliant (L23626)
- def Rule7StateAttorneyExemption (L23632)
- def Rule7AppealPowerWithStateAttorneyExemptionCompliant (L23638)
- def CourtMayPostponeRule7HearingToEstablishAuthority (L23642)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L23648)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L23655)
- theorem rule7_no_authority_dispute_means_no_dispute_deadline_condition (L23663)
- theorem rule7_dispute_requires_person_acting_for_party (L23672)
- theorem rule7_state_attorney_exemption_satisfies_appeal_power_gate (L23679)
**Proof boundary:** models the current Rule 7 authority challenge, dispute and post-dispute proof, appeal set-down and advocate-instruction power, power execution, State Attorney exemption, postponement discretion and actor-specific proof consequences. The separate CivilActionSequenceModels Rule 7 declarations remain a legacy parallel abstraction; no outside authority is used.

### lean/RuleSpecificModels.lean — Rule 19 — notice of intention to defend
**Declarations:** 24  
**Rule/source references:** [Rule 19, source transcription lines 1721–1783](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1783); [Rule 1 court-day definition, lines 310–357](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L310-L357).
- structure Rule19CalendarDay (L23685)
- def Rule19VacationDay (L23692)
- def Rule19CountableCourtDay (L23696)
- def countRule19NoticeDays (L23702)
- def Rule19OrdinaryNoticeWithinTenDays (L23705)
- def rule19ExampleCalendarWindow (L23708)
- structure Rule19NoticeToDefend (L23717)
- def Rule19OrdinaryNoticeCompliant (L23750)
- def Rule19StateNoticeCompliant (L23755)
- def Rule19ServiceAddressCompliant (L23759)
- def Rule19ServiceMethodCompliant (L23765)
- theorem rule19_address_service_invalid_when_personal_service_required (L23769)
- def Rule19AlternativeServiceCompliant (L23777)
- def Rule19WrittenFaxEmailConsentCompliant (L23781)
- def Rule19CourtMayGrantAlternativeServiceConsent (L23785)
- def Rule19CourtConsentOrderCompliant (L23789)
- def Rule19CourtConsentNormativeForce (L23794)
- theorem rule19_court_consent_power_is_discretionary (L23796)
- theorem rule19_court_grant_requires_request_refusal_application_and_just_terms (L23799)
- def Rule19LateNoticeAndCosts (L23807)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L23812)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L23823)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L23827)
- theorem rule19_late_notice_after_default_application_carries_costs (L23835)
**Proof boundary:** models the Rule 19(1) section 24 opaque exception, executable 10-court-day clock excluding the inclusive 16 December–15 January vacation, defendant/attorney delivery, 20-court-day State minimum and shorter-period authorisation, service address/contact requirements, personal-service override, alternative-service election, defendant-requested written fax/e-mail consent, refusal/failure and discretionary court-consent route on just terms, non-waiver, and late-notice costs. Official-capacity category detail, 25-km calculation, field-level negatives and historical/source-version proof remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model
**Declarations:** 7  
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).
- structure Rule38ARefereeReferral (L23876)
- def Rule38AReferralPermitted (L23899)
- def Rule38AWrittenConsentCompliant (L23902)
- def Rule38AReferralApplicationCompliant (L23910)
- def Rule38ARemunerationCompliant (L23916)
- theorem rule38a_referral_requires_written_party_consent (L23919)
- theorem rule38a_referee_powers_require_court_confirmation (L23924)
**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.
### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model
**Declarations:** 11  
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).
- structure Rule39TrialProcedure (L23931)
- def rule39TrialProcedureDefault (L24003)
- def Rule39PlaintiffDefaultRemedy (L24077)
- def Rule39DefendantDefaultRestriction (L24092)
- def Rule39PlaintiffAbsentRemedyCurrent (L24099)
- def Rule39SplitOnusCompliant (L24110)
- def Rule39TrialRecordCompliant (L24120)
- def Rule39TranscriptAccessCompliant (L24134)
- def Rule39TransferAndCostsCompliant (L24139)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L24149)
- theorem rule39_trial_record_includes_evidence_and_objections (L24159)
**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.
### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution
**Declarations:** 16  
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
- structure Rule40OpponentRemedyAndCosts (L24168)
- def Rule40OpponentApplicationCompliant (L24211)
- def Rule40IndigentCostsDistributionCompliant (L24218)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L24232)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L24240)
**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).
- def rule40OpponentRemedyAndCostsDefault (L24189)
- structure Rule40IndigentApplicationAndPractitionerProcess2022 (L24253)
- def rule40IndigentProcessDefault (L24289)
- def Rule40IndigentEligibilityCompliant (L24326)
- def Rule40ContinuationApplicationCompliant2022 (L24331)
- def Rule40PractitionerReferralCompliant (L24339)
- def Rule40ReplacementPractitionerPermitted (L24351)
- def Rule40FinancialLodgementCompliant (L24356)
- def Rule40IndigentDocumentsHeadedCompliant (L24369)
- def Rule40RegistrarRosterCompliant (L24373)
- def Rule40PractitionerConductCompliant (L24379)
### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle
**Declarations:** 14  
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.
- structure Rule41AMediationProcess2025 (L24493)
- def Rule41AMediationReferralPermitted (L24531)
- def Rule41AMediationConsiderationMayBeDirected (L24534)
- def Rule41AMediationCommencementCompliant (L24539)
- def Rule41AMediationSuspensionAndDurationCompliant (L24546)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L24557)
- def Rule41AMediationConfidentialityCompliant (L24565)
- def Rule41AMediationCompletionAndMinuteCompliant (L24572)
- def Rule41AMediationSettlementAndFeesCompliant (L24594)
- def rule41AMediationDefault (L24604)
- def rule41AMediationNoticeDefault (L24642)
- theorem rule41a_mediation_after_trial_start_requires_leave (L24659)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L24667)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L24674)
**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.
### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status
**Declarations:** 4  
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.
- structure Rule9RepealStatusEvidence (L24830)
- def Rule9RepealStatusRecorded (L24835)
- def Rule9PrimaryRepealSourceVerified (L24839)
- theorem rule9_is_not_modelled_as_current_operative_text (L24842)
**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case
**Declarations:** 11  
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.
- structure Rule8IntegratedCase (L18832)
- def Rule8IntegratedCaseCoherent (L18849)
- def ValidRule8IntegratedCase (L18897)
- theorem rule8_integrated_case_preserves_all_component_obligations (L18913)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L18931)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L18949)
**Proof boundary:** encloses the summons, explicit payment-or-appearance call, typed defendant appearance, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.
- structure Rule8SummonsCall (L18805)
- def ValidRule8SummonsCall (L18810)
- inductive Rule8AppearanceCapacity (L18818)
- structure Rule8DefendantAppearance (L18824)
- def ValidRule8DefendantAppearance (L18829)
### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials
**Declarations:** 30  
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).
- structure Rule10PlaintiffJoinder (L18976)
- def Rule10PlaintiffJoinderPermitted (L18985)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L18993)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L18998)
- structure Rule10CauseOfActionJoinder (L19005)
- def Rule10CauseOfActionJoinderPermitted (L19008)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L19012)
- structure Rule10DefendantJoinder (L19017)
- def Rule10DefendantJoinderPermitted (L19023)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L19028)
- structure Rule10TrialDisposition (L19033)
- def Rule10ValidTrialDisposition (L19043)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L19050)
- structure Rule10CostsPowers (L19061)
- def Rule10CostsOrdersAuthorised (L19081)
- def Rule10CostsNormativeForce (L19104)
- theorem rule10_costs_orders_are_discretionary_powers (L19106)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L19109)
- structure Rule10SeparateTrialApplication (L19131)
- def Rule10SeparateTrialOrderValid (L19139)
- def Rule10SeparateTrialNormativeForce (L19146)
- theorem rule10_separate_trial_power_is_discretionary (L19148)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L19151)
**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.
- inductive Rule10ClaimRelationshipMode (L18969)
- theorem rule10_plaintiff_joinder_uses_any_one_or_more_entitlement (L19118)
- theorem rule10_joint_several_defendant_cost_order_preserves_one_payer_discharge (L19124)
- theorem rule10_successful_defendant_excess_recovery_requires_joint_several_order_and_overpayment (L19174)
- theorem rule10_successful_defendant_shortfall_requires_inability_to_recover (L19182)
- theorem rule10_plaintiff_cost_joint_several_order_preserves_one_payer_discharge (L19189)
- theorem rule10_plaintiff_cost_excess_recovery_requires_overpayment (L19196)
### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding
**Declarations:** 6  
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).
- structure Rule13IntegratedProceeding (L19428)
- def Rule13IntegratedProceedingCoherent (L19436)
- def ValidRule13IntegratedProceeding (L19469)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L19482)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L19496)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L19506)
**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.
### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes
**Declarations:** 27  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
- structure Rule14Interpretation (L19550)
- def Rule14InterpretationValid (L19559)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L19567)
- structure Rule14PartnerParticularsTimingAndNotice (L19575)
- def Rule14PartnerParticularsTimingValid (L19586)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L19598)
- structure Rule14PartnerStatusAndEstoppel (L19610)
- def Rule14PartnerStatusAndEstoppelValid (L19618)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L19623)
- def Rule14StatusDeterminationNormativeForce (L19627)
- theorem rule14_status_determination_power_is_discretionary (L19629)
- theorem rule14_form8_service_deems_person_a_party (L19632)
- structure Rule14ExecutionAfterEntityAssets (L19638)
- def Rule14ExecutionAfterEntityAssetsValid (L19647)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L19657)
- structure Rule14ReciprocalApplications (L19667)
- def Rule14ReciprocalApplicationsValid (L19677)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L19689)
- structure Rule14AssociationParticularsTiming (L19698)
- def Rule14AssociationParticularsTimingValid (L19706)
- theorem rule14_association_particulars_due_within_ten_days (L19714)
- structure Rule14Rule21CrossReference (L19720)
- def Rule14Rule21CrossReferenceValid (L19725)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L19730)
- structure Rule14DissolutionContinuationFacts (L19737)
- def Rule14DissolutionContinuationForAssociationMemberValid (L19744)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L19752)
**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.
### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding
**Declarations:** 8  
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
- structure Rule14IntegratedProceeding (L19790)
- def Rule14IntegratedProceedingCoherent (L19801)
- def ValidRule14IntegratedProceeding (L19835)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L19858)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L19882)
- theorem rule14_private_execution_requires_completed_entity_execution_and_unpaid_balance (L19913)
- theorem rule14_dissolution_continuation_requires_identified_persons (L19922)
- theorem rule14_entity_kind_matches_partnership_or_firm_flag (L19930)
**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.
### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review
**Declarations:** 25  
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).
- structure Rule15SubstitutionNoticeService (L24851)
- def Rule15SubstitutionNoticeValid (L24865)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L24879)
- theorem rule15_post_hearing_notice_requires_leave (L24886)
- structure Rule15SubstitutionConsequences (L24892)
- def Rule15SubstitutionConsequencesValid (L24897)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L24903)
- structure Rule15RepresentativeSuccessionEffect (L24910)
- def Rule15RepresentativeSuccessionEffectValid (L24918)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L24926)
- structure Rule15ReviewApplicationAndOrders (L24935)
- def Rule15ReviewApplicationValid (L24945)
- def Rule15ReviewOrdersValid (L24951)
- theorem rule15_review_orders_require_an_application (L24962)
- theorem rule15_terms_require_a_review_order (L24970)
- def Rule15ReviewNormativeForce (L24978)
- theorem rule15_review_power_is_discretionary (L24980)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L24983)
- structure Rule15IntegratedPartyChange (L24991)
- def Rule15IntegratedPartyChangeCoherent (L24998)
- def ValidRule15IntegratedPartyChange (L25021)
- theorem rule15_integrated_party_change_preserves_component_obligations (L25031)
**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.
- theorem rule15_application_bundle_requirement_is_conditional (L25059)
- theorem rule15_trial_bundle_requirement_is_conditional (L25068)
- theorem rule15_review_application_is_valid_on_twentieth_day (L25095)
### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent
**Declarations:** 9  
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).
- structure Rule19ElectronicConsentApplication (L25156)
- def Rule19ElectronicConsentApplicationValid (L25167)
- def Rule19ElectronicConsentNormativeForce (L25179)
- theorem rule19_court_electronic_consent_is_discretionary (L25181)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L25184)
- structure Rule19IntegratedNotice (L25194)
- def Rule19IntegratedNoticeCoherent (L25198)
- def ValidRule19IntegratedNotice (L25207)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L25217)
**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.
### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences
**Rule 20 — declaration receipt condition. Declarations:** 1  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)
**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 5  
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)
**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 6  
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
**Rule 23 — no pleading over after exception or strike-out. Declarations:** 3  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
**Rule 24 — additional title for joined persons. Declarations:** 3  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
**Rule 25 — joinder of issue as denial. Declarations:** 3  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
**Proof boundary:** supplements the existing Rule 20–25 models with the receipt condition that starts the Rule 20 declaration period; mandatory post-trial disallowance of unnecessary further-particulars costs and the separate discretion to award wasted costs; Rule 22 postponement and discretionary judgment on any non-extinguished portion where no other defence is raised; Rule 23's no-pleading-over consequence; Rule 24's continuing additional title after leave to join other persons; and Rule 25's effect of a general joinder of issue as a denial of material allegations not specifically addressed. These models remain partial pending exhaustive exceptions, integration and adversarial tests.
### lean/RuleSpecificModels.lean — Rules 26–30 — supplementary consequences
**Rule/source references:** [Rules 26–30, source lines 1970–2111](../Uniform-Rules-of-Court.md#L1970).
**Rule 26 — seasonal pleading-time exclusion. Declarations:** 12
- inductive Rule25PleadingDeadlineKind (L10166)
- def Rule25CourtDaysElapsed (L10172)
- def Rule26Rule25DeadlineElapsed (L10181)
- structure Rule26Rule25BarSequence (L10192)
- def Rule26Rule25AutomaticBar (L10199)
- theorem rule26_rule25_clock_bar_enters_rule26_ipso_facto_branch (L10204)
- def rule26Rule25BarFixture (L10216)
- def rule26BarFactsFromRule25Fixture (L10271)
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
- structure Rule26PleadingRecessClock (L11511)
- def Rule26PleadingClockCompliant (L11516)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L11520)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L11526)
**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 6  
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
- def Rule27ExtensionNormativeForce (L11533)
- theorem rule27_extension_power_is_discretionary (L11535)
**Rule 28 — amendment costs and leave discretion. Declarations:** 6
- def rule28AmendmentFixture (L10631)
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
- structure Rule28AmendmentCostConsequence (L11538)
- def Rule28AmendmentCostsCompliant (L11544)
- def Rule28CourtLeaveNormativeForce (L11548)
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L11550)
- theorem rule28_court_leave_to_amend_is_discretionary (L11559)
**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 2  
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
- def Rule30CourtRemedyNormativeForce (L11562)
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L11564)
**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.
**Rule 29 — Rule 25 closure and trial set-down integration. Declarations:** 6
- def Rule29Rule25BarClosureCompliant (L11106)
- theorem rule29_rule25_automatic_bar_closes_pleadings (L11112)
- def Rule25Rule29BareJoinderCompliant (L11122)
- theorem rule25_rule29_bare_joinder_closes_pleadings (L11129)
- def rule29BareJoinderClosureFixture (L11139)
- def rule29Rule25BarClosureFixture (L11157)
### lean/RuleSpecificModels.lean — Rule 50 — prosecution, cross-appeal lapse and hearing allocation
**Declarations:** 13  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
- structure Rule50AppealProsecutionAndCrossAppeal2026 (L29744)
- def ValidRule50AppealProsecutionAndCrossAppeal2026 (L29755)
- theorem rule50_appeal_not_prosecuted_within_sixty_days_lapses (L29779)
- theorem rule50_prosecution_of_appeal_prosecutes_noted_cross_appeal (L29788)
- theorem rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application (L29797)
- theorem rule50_timely_cross_appeal_hearing_application_preserves_cross_appeal (L29808)
- structure Rule50HearingAllocationAndReciprocalSetDown2026 (L29816)
- def ValidRule50HearingAllocationAndReciprocalSetDown2026 (L29830)
- theorem rule50_registrar_must_wait_for_record_compliance_before_setdown (L29846)
- theorem rule50_hearing_date_requires_forty_days_or_written_consent (L29853)
- theorem rule50_setdown_notice_requires_twenty_days_to_parties_and_clerk (L29861)
- theorem rule50_appeal_setdown_notice_also_sets_down_pending_cross_appeal (L29869)
- theorem rule50_cross_appeal_setdown_notice_also_sets_down_pending_appeal (L29877)
**Proof boundary:** adds the 60-day appeal prosecution/lapse condition; the automatic prosecution of a duly noted cross-appeal when the main appeal is prosecuted; the 20-day post-lapse cross-appeal hearing-date preservation route; the registrar's prohibition on assigning a hearing date before Rule 50(7)(a)–(c) compliance; the 40-day minimum hearing lead time subject to written consent of all parties; the 20-day written set-down notice to parties and originating clerk; and reciprocal set-down effect for a pending appeal/cross-appeal. This is a source-bounded extension, not completion of Rule 50: record-content/version branches, heads-of-argument edges, urgent directions, full historical amendment proof, integrated date tests and independent review remain open.
### lean/RuleSpecificModels.lean — Rule 50 — current record delivery and omission safeguards
**Declarations:** 11  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
- structure Rule50CurrentRecordDelivery2026 (L30069)
- def ValidRule50CurrentRecordDelivery2026 (L30083)
- theorem rule50_ejustice_record_must_be_filed_and_served_electronically (L30097)
- theorem rule50_offline_record_requires_two_registrar_copies (L30104)
- theorem rule50_additional_offline_copies_require_registrar_request_and_judge_count (L30111)
- structure Rule50RecordOmissionAndSpecialCase2026 (L30120)
- def ValidRule50RecordOmissionAndSpecialCase2026 (L30136)
- theorem rule50_merits_affecting_formal_documents_cannot_be_omitted (L30154)
- theorem rule50_other_record_omissions_require_no_merits_bearing_and_filed_written_consent (L30162)
- theorem rule50_court_may_require_entire_original_record (L30171)
- theorem rule50_special_case_requires_exclusive_point_of_law_and_party_agreement (L30178)
**Proof boundary:** models the substituted electronic/offline record delivery branches; the registrar-requested additional offline copies for appeals heard by more than two judges; completeness, index, certification and retained record-format requirements; omission of formal documents only where they do not affect the merits and with an omission list; written, signed and filed party consent for other omissions with no bearing on the appeal point; the court's power to require the entire original record; and the exclusive-point-of-law/party-agreement special-case route. This does not close the historical version chain, detailed positive/negative copy-count tests, the heads-of-argument/urgent-direction branches or independent review.
### lean/RuleSpecificModels.lean — Rule 50 — heads of argument and urgent directions
**Declarations:** 9  
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
- structure Rule50HeadsOfArgument2026 (L30208)
- def ValidRule50HeadsOfArgument2026 (L30217)
- theorem rule50_appellant_heads_and_authorities_due_fifteen_days_before_hearing (L30226)
- theorem rule50_respondent_heads_and_authorities_due_ten_days_before_hearing (L30233)
- theorem rule50_three_additional_heads_copies_required_when_ejustice_unavailable (L30240)
- structure Rule50UrgentAppealDirection2026 (L30248)
- def ValidRule50UrgentAppealDirection2026 (L30257)
- theorem rule50_urgent_direction_requires_consultation_and_time_and_manner (L30265)
- theorem rule50_non_merits_formal_documents_must_be_omitted (L30456)
**Proof boundary:** captures the appellant's 15-day and respondent's 10-day heads/authorities delivery requirements; the three additional registrar copies for each party only when e-Justice is not operational; and the Judge President's discretionary urgent-treatment direction, conditioned on consultation and specification of disposal time and manner. This does not certify the full Rule 50 history or close the remaining integrated date, exception, source-image and independent-review work.
### lean/RuleSpecificModels.lean — Rule 49A — historical local-division routing version boundary
**Declarations:** 6  
**Rule/source references:** [Rule 49A, supplied historical source lines 4986–5041](../Uniform-Rules-of-Court.md#L4986-L5041); [GN R.6975/2025 current-version summary](CURRENT_RULE_SOURCE_BASELINE.md); [GN R.6975/2025 source record](../AMENDMENT_REGISTER.md#L26).
- inductive Rule49ARoutingVersion2026 (L30559)
- structure Rule49ALocalDivisionRouting2026 (L30564)
- def ValidRule49ALocalDivisionRouting2026 (L30572)
- theorem rule49a_current_2026_version_does_not_carry_historical_local_division_routing (L30585)
- theorem rule49a_historical_full_court_direction_requires_dpp_and_appellant_notice (L30592)
- theorem rule49a_historical_no_full_court_direction_requires_provincial_registrar_notice (L30609)
**Proof boundary:** retains the historical Rule 49A(1)(c) Witwatersrand Local Division routing as a pre-30 January 2026 version, including the Judge President's full-court direction and the alternative registrar notification routes. The 2026 current version explicitly does not carry that historical routing obligation. Positive historical branches and a negative current-version case are executable. This does not complete the remaining Rule 49A statutory exceptions or independent source/practitioner review.
### lean/RuleSpecificModels.lean — Rule 49A(1)(b) — opaque section 316(5)(b) dependency
**Declarations:** 3  
**Rule/source references:** [GN R.6975/2025 Rule 49A amendment, Gazette p. 34](../AMENDMENT_REGISTER.md#L26); [current Rule 49A version summary](CURRENT_RULE_SOURCE_BASELINE.md).
- structure Rule49ASection3165bRecordGate2026 (L30681)
- def ValidRule49ASection3165bRecordGate2026 (L30685)
- theorem rule49a_section3165b_condition_required_for_full_court_record_route (L30691)
**Proof boundary:** makes the express Rule 49A(1)(b) “subject to section 316(5)(b)” dependency visible as an opaque premise only when the section 315(3) full-court record route is invoked. The contents of the Criminal Procedure Act provision are not imported or assumed. Positive, negative and inapplicable-route examples are included. The external statutory condition remains unresolved within the user's source boundary until that instrument is directly included in the repository's authorised source documentation.
### lean/RuleSpecificModels.lean — Rule 52(1)(c) — section 319 abbreviated/full record boundary
**Declarations:** 4  
**Rule/source references:** [Rule 52, supplied source lines 5225–5280](../Uniform-Rules-of-Court.md#L5225-L5280); [GN R.6975/2025 Rule 52 current-version overlay](CURRENT_RULE_SOURCE_BASELINE.md); [amendment source record](../AMENDMENT_REGISTER.md#L26).
- structure Rule52Section319AbbreviationAndWholeRecord2026 (L30970)
- def ValidRule52Section319AbbreviationAndWholeRecord2026 (L30978)
- theorem rule52_section319_without_agreed_abbreviation_transmits_whole_record (L30989)
- theorem rule52_supreme_court_call_for_whole_section319_record_must_be_satisfied (L30996)
**Proof boundary:** models the full-record default where appellant and State have not agreed to an abbreviated record; the agreement, sufficiency and certification conditions for an abbreviated record; the Supreme Court of Appeal's retained power to call for the whole record; and the obligation to transmit the whole record when that power is exercised. The existing six-copy sections 316/318 route is unchanged. Positive and negative branch witnesses are executable. Rule 52 remains Partial pending full historical source/version proof, all copy/fee exceptions and independent review.
### lean/RuleSpecificModels.lean — Rule 54(5) — Circuit Court registrar-office exception
**Declarations:** 1  
**Rule/source references:** [repository Rule 54 primary-source proof note](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note), recording GN R.7531/2026, GG 54757, Rule 54(5).
- def rule54CircuitCourtSubpoenaFixture (L31230)
**Proof boundary:** demonstrates that the registrar-office issue requirement is conditional on the subpoena being for a court other than a Circuit Court. A non-Circuit Court route with no registrar-office issue is rejected; the Circuit Court route remains admissible without that condition. Rule 54 remains Partial.
### lean/ScheduleFormCatalogue.lean — Rule 55 — eight-subrule regression fixture
**Declarations:** 1  
**Rule/source references:** [Rule 55, supplied consolidation lines 5387–5434](../Uniform-Rules-of-Court.md#L5387-L5434).
- def rule55CircuitCourtProcessFixture (L669)
**Proof boundary:** shared valid baseline fixture for positive and negative witnesses over all eight Rule 55 subrules; test examples are intentionally not counted as declarations.
### lean/RuleSpecificModels.lean — Rule 70(1)–(3A), (6)–(9) — taxation scope, indemnity, VAT, copying and page rules
**Declarations:** 7  
**Rule/source references:** [Rule 70(1)–(3A), (6)–(9), supplied source lines 6526–6673](../Uniform-Rules-of-Court.md#L6526-L6673).
- structure Rule70ScopeIndemnityAndCopying (L31416)
- def Rule70ScopeIndemnityAndCopyingCompliant (L31451)
- def rule70ScopeCopyingFixture (L31485)
- theorem rule70_taxing_master_scope_excludes_other_empowered_officer (L31520)
- theorem rule70_earlier_mandate_preserves_prior_taxation_provisions (L31529)
- theorem rule70_requested_taxation_material_must_be_necessary (L31536)
- theorem rule70_vat_addition_requires_chargeability (L31543)
**Proof boundary:** models the bill's litigious-work/attorney-capacity scope and the exclusion where another officer is empowered to tax; preservation of prior taxation provisions for work pursuant to a pre-promulgation mandate; the taxing master's discretionary call for necessary records; the necessary/proper indemnity threshold and enumerated exclusions against the opposing party; VAT only where chargeable; prohibition of unnecessary brief duplication; discretionary copying only for documents reasonably required; reduction/disallowance where printed forms could reasonably reduce copying; separate remuneration for each necessarily engaged attorney for work necessarily done; and the 250-word page minimum excluding First Schedule forms, counting each four figures as one word. Tests cover each conditional boundary, including the 16-figure/246-word and 15-figure/246-word page edge. This does not prove the appended tariff's item rates or historical/current rate transition; those remain separately open. Sole source is Rule 70 and its inline annotations in Uniform-Rules-of-Court.md; no external authority has been added.

### lean/RuleSpecificModels.lean — Rule 70(10) — historical tariff date transitions
**Declarations:** 8  
**Rule/source references:** [Rule 70(10) and its inline amendment annotations, supplied source lines 6675–6686](../Uniform-Rules-of-Court.md#L6675-L6686).
- inductive Rule70HistoricalTariffTreatment (L31628)
- def rule70HistoricalTariffTreatmentForAct (L31635)
- theorem rule70_act_on_1989_commencement_date_uses_prior_tariff (L31649)
- theorem rule70_act_after_1989_commencement_receives_seventy_percent_increase (L31653)
- theorem rule70_act_on_1991_commencement_date_remains_in_seventy_percent_period (L31657)
- theorem rule70_act_after_1991_commencement_receives_one_hundred_percent_increase (L31661)
- theorem rule70_act_on_1993_tariff_change_date_remains_in_prior_period (L31665)
- theorem rule70_act_after_1993_tariff_change_uses_r974_tariff_only (L31669)
**Proof boundary:** classifies the historical treatment of an act by the act's date: the prior tariff through 10 March 1989; 70% increase after that commencement date; 100% increase after 1 November 1991; and only the R974 tariff for acts after 1 July 1993. Exact-day and first-day-after boundary theorems prove the transitions. This models the express Rule 70(10) historical treatment only; it does not reconstruct missing tariff schedules or prove the monetary value of any historical item. Sole source is Rule 70(10) and the inline amendment annotations in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff Sections A–D and F — fixed-rate item catalogue
**Declarations:** 6  
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
- inductive Rule70AttorneyTariffUnit (L31676)
- inductive Rule70AttorneyTariffFixedItem (L31685)
- def rule70AttorneyTariffFixedRateCents (L31707)
- def rule70AttorneyTariffFixedUnit (L31787)
- theorem rule70_attorney_tariff_fixed_rates_are_source_exact (L31801)
- theorem rule70_attorney_tariff_fixed_units_are_source_exact (L31833)
**Proof boundary:** records the fixed per-unit amounts and charging units for Section A items 1–9; Section B items 1–3; Section C items 1–2; Section D items 1, 2 and 7; and Section F items 1–2. Rates are represented in cents to avoid floating-point ambiguity. The catalogue deliberately does not invent entries for the source's omitted/ellipsis Section D item 4, and does not flatten discretionary, percentage, actual-cost, cross-rule or conditional items into fixed amounts. Those special tariff rules remain outstanding.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff — variable, discretionary and bill-of-costs conditions
**Declarations:** 5  
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
- def rule70FiveMinuteUnits (L31868)
- structure Rule70AttorneyTariffSpecialConditions (L31871)
- def Rule70AttorneyTariffSpecialConditionsCompliant (L31940)
- theorem rule70_five_minute_or_part_units_round_up (L32026)
- def rule70AttorneyTariffSpecialFixture (L32038)
**Proof boundary:** formalises the Section A item 11 travel/waiting cap and necessary reasonable conveyance; Section D item 3 actual telephone cost plus attorney/candidate five-minute-or-part units; Section D item 5 witness expense and preparation-fee conditions; Section D item 6 15% increase only under a Rule 67A(4)(a) costs order and as allowed at taxation; Section E item 1's 11% bill-drawing fee and its taxed/untaxed base; Section E item 2's 11%/6%/3% progressive taxation-attendance bands; Section E item 3 third-party drafting certificate, refusal/denial triggers and strict greater-than-20% item-or-amount threshold; and the R322 minimum for each of items 1 and 2. Tests include five-minute rounding, travel caps, telephone arithmetic, witness preparation, 15% uplift, percentage and minimum-fee boundaries. Source is only the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 tariff Rule 69 cross-reference and Section B notes
**Declarations:** 4  
**Rule/source references:** [Rule 70 appended Tariff, Sections A item 10 and B items 1–3, supplied source lines 6690–6812](../Uniform-Rules-of-Court.md#L6690-L6812).
- structure Rule70AttorneyTariffCrossReferenceAndSectionB (L32468)
- def Rule70AttorneyTariffCrossReferenceAndSectionBCompliant (L32480)
- theorem rule70_section_b_attorney_work_uses_section_b_not_rule_69 (L32494)
- def rule70AttorneyTariffCrossReferenceFixture (L32501)
**Proof boundary:** Section A item 10 applies the Rule 69 tariff where an attorney appears or performs another advocate function under the Legal Practice Act. Section B Note 2 gives precedence to the Section B fee where an attorney performs work listed in Section B, and excludes the Rule 69 fee for that work. Section B Note 1 requires the number of dispatched letters and total amount charged to be specified; individual particulars need not be itemised, and the underlying papers must be available for inspection by the opposing party and taxing officer if correctness is disputed. Sole source is the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — GN R.6753/2025 Rule 70 replacement tariff overlay — effective 28 November 2025
**Declarations:** 5  
**Rule/source references:** [GN R.6753/2025, GG 53572, 24 October 2025, as recorded in the repository's amendment/source documentation](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
- inductive Rule70AttorneyTariffVersion (L31725)
- def rule70AttorneyTariffRateCents (L31730)
- def rule70TelephoneTimeRateCents (L31751)
- def rule70MinimumBillFeeCents (L31759)
- theorem rule70_november_2025_replacement_tariff_rates_are_source_exact (L32551)
**Proof boundary:** preserves the 4 July 2025 base tariff and adds a separately named 28 November 2025 version. The replacement overlay records Section A attorney/candidate rates R440/R137 per quarter-hour; Section B R177/R440/R177 per page; Section C R89 per page and R440/R137 per quarter-hour; Section D R8 per A4 page, R440/R137 per quarter-hour, R148/R45 per five minutes and R2 per upload page; Section E minimum R350 per item for items 1 and 2; and Section F R874 per warrant and R219 per reissue. The 15% Section D6 uplift and Section E percentage bands are unchanged. Tests prove all fixed-rate item identities, telephone rates, minimum fee, travel cap, telephone calculation and minimum-fee boundary under the November 2025 version. The source-confirmed Section D4 ellipsis remains unfilled. Source is the GN R.6753 amendment fact record already included in AMENDMENT_REGISTER.md and CURRENT_RULE_SOURCE_BASELINE.md; no additional source introduced.




### lean/RuleSpecificModels.lean — Rule 70 tariff item-specific work and document conditions
**Declarations:** 4  
**Rule/source references:** [Rule 70 appended tariff, Sections B–D](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
- structure Rule70AttorneyTariffWorkScope (L32673)
- def Rule70AttorneyTariffWorkScopeCompliant (L32700)
- def rule70AttorneyTariffWorkScopeFixture (L32725)
- theorem rule70_tariff_work_scope_requires_item_specific_work (L32752)
**Proof boundary:** separates necessary-copy, paper-only scanning, arranged translation, checked/verified/described portal upload, formal-document exclusions, necessary-document, letter, perusal and sorting/pagination conditions. The entries are indexed to the existing Rule 70 text and GN R.6753 source facts already documented in the repository.
### lean/RuleSpecificModels.lean — Rule 70 Section E percentage-fee arithmetic
**Declarations:** 3  
**Rule/source references:** [Rule 70 appended tariff, Section E items 1–2](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
- def rule70SectionEBillDrawingFeeHundredthsOfCent (L31767)
- def rule70SectionETaxationAttendanceFeeHundredthsOfCent (L31771)
- theorem rule70_section_e_percentage_fees_are_exact_piecewise_amounts (L31777)
**Proof boundary:** Section E item 1 is represented as exactly 11% of the applicable attorney-fee base (fees as charged when untaxed, or allowed on taxation when taxed). Item 2 is represented as 11% of the first R10,000 or portion, 6% of the next R10,000 or portion, and 3% of the balance. Values are retained in hundredths of a cent, so no rounding convention absent from the source is invented. Boundary evaluations cover zero, both bracket transitions, and amounts immediately beyond each transition.
### lean/SouthAfricanUniformRules.lean — Rules 1–6 foundational and service models
**Declarations:** 254  
**Rule/source references:** [Uniform Rules transcription, Rules 1–6](../Uniform-Rules-of-Court.md); [Rule 4 clause-closure audit](RULE4_SERVICE_COMPLETION_AUDIT.md); [Rule 5 edictal-citation audit](RULE5_EDICTAL_CITATION_AUDIT.md); [Rule 6 applications audit](RULE6_APPLICATIONS_AUDIT.md)
- inductive LegalInstrument (L20)
- inductive ApplicationInitiator (L28)
- inductive Summons (L34)
- inductive Proceeding (L40)
- theorem action_ne_application (L46)
- def IsCombinedSummons (L52)
- theorem combined_summons_has_particulars (L56)
- theorem combined_summons_requires_particulars (L61)
- inductive Weekday (L67)
- structure CalendarDay (L71)
- def isCourtDayBool (L77)
- def IsCourtDay (L84)
- theorem public_holiday_is_not_court_day (L89)
- theorem saturday_is_not_court_day (L94)
- theorem sunday_is_not_court_day (L99)
- inductive LegalPractitioner (L105)
- inductive ProceduralRole (L111)
- def IsRegistrarRole (L131)
- theorem assistant_registrar_is_registrar (L136)
- def IsSheriffRole (L141)
- theorem acting_sheriff_is_included (L148)
- theorem deputy_sheriff_is_included (L152)
- theorem designated_server_is_included (L156)
- structure PartyRepresentation (L161)
- def Represents (L167)
- structure Delivery (L171)
- def IsDelivered (L178)
- theorem delivered_implies_all_parties_served (L182)
- theorem delivered_implies_original_filed (L187)
- theorem service_without_filing_is_not_delivery (L192)
- theorem filing_without_service_is_not_delivery (L200)
- inductive TermBoundary (L212)
- def boundaryDirection (L219)
- theorem commencement_moves_forward (L223)
- theorem conclusion_moves_backward (L226)
- structure RecessArrangement (L230)
- def ValidRecessArrangement (L236)
- def registrarOfficeOpen (L241)
- def registrarProcessWindow (L246)
- theorem process_window_excludes_after_15h (L254)
- theorem notice_of_intention_to_defend_may_be_delivered_at_1530 (L265)
- theorem notice_of_intention_to_defend_window_closes_at_1600 (L277)
- structure RegistrarExceptionalAcceptance (L287)
- def ValidRegistrarExceptionalAcceptance (L293)
- structure Rule2GazetteNotice (L299)
- def ValidRule2GazetteNotice (L304)
- structure Rule2OutOfTermSitting (L308)
- def ValidRule2OutOfTermSitting (L313)
- structure Rule2AlternativeTimeOrPlaceSitting (L317)
- def ValidRule2AlternativeTimeOrPlaceSitting (L324)
- inductive ServiceMethod (L335)
- inductive ServiceAgent (L349)
- structure ServiceEvent (L355)
- def ValidServiceEvent (L371)
- theorem valid_service_explains_contents (L385)
- inductive DomesticServiceProof (L391)
- inductive SubsequentServiceChannel (L398)
- def mayUseSubsequentServiceChannel (L405)
- def electronicChannel (L411)
- theorem electronic_service_is_not_original_filing (L414)
- structure Rule4ServiceParticulars (L428)
- def ValidRule4ServiceParticulars (L461)
- structure Rule4ASubsequentDelivery (L504)
- def ValidRule4ASubsequentDelivery (L512)
- structure EdictalCitationApplication (L521)
- def ValidEdictalCitation (L535)
- theorem instituted_process_outside_republic_requires_leave (L548)
- structure OtherDocumentForeignServiceLeave (L562)
- def ValidOtherDocumentForeignServiceLeave (L570)
- structure ApplicationPapers (L579)
- def ValidApplicationPapers (L585)
- theorem every_application_requires_notice_and_affidavit (L589)
- structure ExParteApplication (L596)
- def ValidExParteApplication (L602)
- theorem ex_parte_requires_prior_court_day_filing (L606)
- structure ApplicationTimetable (L613)
- def Rule6TimetableMinimums (L619)
- theorem rule6_timetable_minima (L625)
- structure RuleReference (L634)
- inductive Schedule (L640)
- structure ScheduleForm (L645)
- structure RuleBacked (L651)
- def countCourtDays (L656)
- theorem court_day_count_le_calendar_day_count (L659)
- def rule6CountableDays (L668)
- structure OrdinaryApplicationNotice (L672)
- def ValidOrdinaryApplicationNotice (L688)
- structure StateApplicationNoticePeriod (L702)
- def ValidStateApplicationNoticePeriod (L706)
- structure ExParteApplicationParticulars (L709)
- def ValidExParteApplicationParticulars (L720)
- structure ExParteLeaveToOppose (L729)
- def ValidExParteLeaveToOppose (L735)
- inductive ApplicationAllocationTrigger (L741)
- structure Rule6RespondentOpposition (L749)
- def ValidRule6RespondentOpposition (L761)
- structure Rule6ApplicantReply (L772)
- def ValidRule6ApplicantReply (L779)
- structure Rule6NoOppositionSetDown (L785)
- def ValidRule6NoOppositionSetDown (L790)
- structure ApplicationHearingAllocation (L795)
- def ValidApplicationHearingAllocation (L803)
- structure UrgentApplicationAffidavit (L811)
- def ValidUrgentApplicationAffidavit (L815)
- def CourtMayDispenseWithOrdinaryFormsAndService (L819)
- def CourtMayDisposeOfUrgentMatterAtOtherTimePlaceOrManner (L823)
- structure ExParteHearingDecision (L828)
- def ValidExParteHearingDecision (L836)
- structure ApplicationReturnDayAnticipation (L841)
- def ValidApplicationReturnDayAnticipation (L846)
- structure MasterPreFilingReport (L851)
- def ValidMasterPreFilingReport (L857)
- structure AffidavitStrikeOutApplication (L863)
- def ValidAffidavitStrikeOutApplication (L868)
- structure Rule6AffidavitPeriods (L875)
- def ValidRule6AffidavitPeriods (L880)
- structure UrgentOrderReconsideration (L886)
- def ValidUrgentOrderReconsideration (L891)
- structure ApplicationAffidavitReferral (L896)
- def ValidApplicationAffidavitReferral (L904)
- structure ApplicationRenewalPermission (L912)
- def ValidApplicationRenewalPermission (L918)
- structure InterlocutoryApplication (L924)
- def ValidInterlocutoryApplication (L930)
- structure ApplicationCounterProceeding (L935)
- def ValidApplicationCounterProceeding (L942)
- def rulesAppliedToAllApplicationProceedings (L948)
- theorem rule6_applies_rules_10_through_14 (L950)
- theorem rule6_excluded_recess_dates_are_not_counted (L953)
- theorem rule6_urgent_and_rule43_exception_counts_all_dates (L957)
- inductive Rule4DisabilityClass (L972)
- inductive Rule4DisabilityRepresentative (L978)
- inductive Rule4PersonalRecipient (L985)
- def Rule4PersonalRecipientValid (L990)
- theorem rule4_personal_service_to_person_without_disability (L997)
- theorem rule4_personal_service_for_disability_requires_representative (L1001)
- inductive Rule4ResidentialBuildingKind (L1007)
- structure Rule4ResidenceDelivery (L1015)
- def ValidRule4ResidenceDelivery (L1023)
- theorem rule4_residence_recipient_must_be_at_least_sixteen (L1030)
- structure Rule4EmploymentDelivery (L1035)
- def ValidRule4EmploymentDelivery (L1040)
- structure Rule4DomiciliumDelivery (L1045)
- def ValidRule4DomiciliumDelivery (L1051)
- inductive Rule4PartnershipFallbackRecipient (L1056)
- structure Rule4PartnershipDelivery (L1063)
- def ValidRule4PartnershipDelivery (L1070)
- inductive Rule4LocalAuthorityRecipient (L1078)
- inductive Rule4StatutoryBodyRecipient (L1083)
- structure Rule4LocalBodyDelivery (L1090)
- def ValidRule4LocalBodyDelivery (L1097)
- def Rule4ReturnDetailsRequired (L1104)
- structure Rule4ReturnOfService (L1111)
- def ValidRule4ReturnOfService (L1115)
- theorem rule4_return_details_required_for_employment (L1119)
- theorem rule4_return_details_not_required_by_proviso_for_personal_service (L1123)
- structure Rule4ServiceTime (L1127)
- def WithinRule4PreferredWindow (L1132)
- def ValidRule4ServiceTime (L1137)
- inductive Rule4ExplanationProofInstrument (L1143)
- structure Rule4ExplanationEvidence (L1149)
- def ValidRule4ExplanationEvidence (L1156)
- inductive Rule4ProofFilingTrigger (L1163)
- structure Rule4ProofFilingEvent (L1170)
- def ValidRule4ProofFilingEvent (L1174)
- theorem each_rule4_filing_trigger_is_independently_represented (L1177)
- inductive Rule4ForeignCertifier (L1182)
- structure Rule4ForeignServiceThreeA (L1190)
- def ValidRule4ForeignServiceThreeA (L1195)
- inductive Rule4ThreeBServer (L1199)
- structure Rule4ForeignServiceThreeB (L1204)
- def ValidRule4ForeignServiceThreeB (L1210)
- inductive Rule4EnumeratedCountry (L1215)
- structure Rule4ForeignPractitionerRoute (L1221)
- def ValidRule4ForeignPractitionerRoute (L1226)
- structure Rule4ForeignTranslationBundle (L1231)
- def ValidRule4ForeignTranslationBundle (L1237)
- structure Rule4ForeignTransmission (L1244)
- def ValidRule4ForeignTransmission (L1252)
- inductive Rule4DomesticProofRoute (L1260)
- structure Rule4DomesticProofEvidence (L1266)
- def ValidRule4DomesticProofEvidence (L1270)
- structure Rule4ForeignCertificateA (L1273)
- def ValidRule4ForeignCertificateA (L1280)
- structure Rule4ForeignCertificateB (L1288)
- def ValidRule4ForeignCertificateB (L1294)
- def Rule4SheriffReturnAuthenticationRequired (L1300)
- structure Rule4ProofFurnishing (L1305)
- def ValidRule4ProofFurnishing (L1308)
- structure Rule4IncomingForeignRequest (L1311)
- def ValidRule4IncomingForeignRequest (L1317)
- structure Rule4IncomingServiceDelivery (L1322)
- def ValidRule4IncomingServiceDelivery (L1327)
- structure Rule4IncomingServiceReturn (L1331)
- def ValidRule4IncomingServiceReturn (L1337)
- structure Rule4IncomingServiceTaxation (L1343)
- def ValidRule4IncomingServiceTaxation (L1347)
- structure Rule4IncomingServiceFormJReturn (L1351)
- def ValidRule4IncomingServiceFormJReturn (L1358)
- structure Rule4AlternativeServiceDirection (L1371)
- def CourtMayGiveRule4AlternativeServiceDirections (L1379)
- def ValidRule4AlternativeServiceDirection (L1383)
- theorem rule4_alternative_directions_require_impossibility_and_application (L1391)
- structure Rule4StateServiceCrossReference (L1400)
- def ValidRule4StateServiceCrossReference (L1405)
- structure Rule4FurtherServiceSteps (L1412)
- def CourtMayOrderFurtherRule4ServiceSteps (L1416)
- def ValidRule4FurtherServiceSteps (L1420)
- theorem rule4_further_steps_are_not_automatic (L1424)
- inductive Rule4IncomingProofAttestingOfficer (L1434)
- structure Rule4IncomingProofAttestation (L1440)
- def ValidRule4IncomingProofAttestation (L1448)
- theorem rule4_personal_service_to_minor_via_guardian (L1461)
- theorem rule4_personal_service_to_person_under_disability_via_tutor (L1465)
- theorem rule4_personal_service_via_curator (L1469)
- theorem rule4_personal_service_via_like_representative (L1473)
- theorem rule4_preferred_service_window_includes_0700 (L1477)
- theorem rule4_preferred_service_window_includes_1900 (L1481)
- structure Rule5InstitutingProcessApplication (L1496)
- def Rule5LeaveRequired (L1515)
- def ValidRule5InstitutingProcessApplication (L1518)
- theorem rule5_instituting_process_abroad_requires_leave (L1537)
- theorem rule5_instituting_process_nonpersonal_route_requires_whereabouts_and_inquiries (L1545)
- theorem rule5_publication_requires_form_and_registrar_approval_and_signature (L1558)
- inductive Rule5OtherDocumentLeaveRoute (L1572)
- structure Rule5OtherDocumentForeignService (L1577)
- def ValidRule5OtherDocumentForeignService (L1587)
- theorem rule5_hearing_request_for_other_document_needs_no_filed_papers (L1600)
- structure Rule6UrgentExParteSupplement (L1621)
- def ValidRule6UrgentExParteSupplement (L1625)
- def CourtMayHearUrgentExParteApplicationInChambers (L1630)
- def Rule6SubruleTwelveMayApplyToUrgentExParteApplication (L1634)
- theorem rule6_urgent_ex_parte_requires_basis_and_relied_on_law (L1638)
- inductive Rule6MasterSubmissionKind (L1645)
- structure Rule6MasterSubmission (L1654)
- def Rule6MasterSubmissionRequired (L1662)
- def ValidRule6MasterSubmission (L1666)
- theorem rule6_master_submission_required_for_alleged_prodigal (L1673)
- theorem rule6_rule57_master_exception_applies_only_when_rule57_does_not_require (L1679)
- inductive Rule6AffidavitMatterClass (L1689)
- structure Rule6AffidavitStrikeOutDisposition (L1695)
- def CourtMayStrikeOutRule6AffidavitMatter (L1703)
- def CourtMayMakeRule6AffidavitStrikeOutCostsOrder (L1708)
- def ValidRule6AffidavitStrikeOutDisposition (L1712)
- theorem rule6_affidavit_strike_out_requires_application_and_prejudice (L1719)
- structure Rule6StateServicePeriod (L1727)
- def ValidRule6StateServicePeriod (L1733)
- theorem rule6_state_service_period_has_fifteen_day_default (L1739)
- theorem rule6_master_submission_required_when_rule57_so_provides (L1753)
- theorem rule6_strike_out_cannot_be_ordered_without_prejudice (L1759)
- theorem rule6_fourteen_day_state_period_requires_shorter_period_authorisation (L1767)
- theorem rule6_fifteen_day_state_period_satisfies_default (L1778)
- theorem rule6_twenty_three_hour_return_day_notice_is_insufficient (L1787)
- theorem rule4_invalid_service_clock_time_rejected (L1800)

### lean/RuleSpecificModels.lean — Rule 32 and current declaration reconciliation

**Rule/source references:** [Rule 32, supplied source lines 2252–2353](../Uniform-Rules-of-Court.md#L2252-L2353).

**Declarations:** 6

- theorem rule32_application_includes_associated_interest_and_costs_if_claimed (L11772)

### lean/CivilActionSequenceModels.lean — Rule 32 and current declaration reconciliation

**Rule/source references:** [Rule 32, supplied source lines 2252–2353](../Uniform-Rules-of-Court.md#L2252-L2353).

**Declarations:** 14

- theorem rule32_evidence_limits_prohibit_cross_examination (L612)
- theorem rule32_leave_terms_are_unconditional_or_court_imposed (L619)
- theorem rule32_cost_stay_or_attorney_client_order_requires_statutory_ground (L627)
- theorem rule32_post_trial_attorney_client_costs_require_refusal_success_and_unreasonable_defence (L639)

**Declarations:** 10

- structure Rule32SummaryJudgmentOutcome (L503)
- def Rule32LeaveToDefendOutcomeCompliant (L509)
- def Rule32SummaryJudgmentPowerAvailable (L514)
- theorem rule32_established_defence_requires_leave_and_action_to_proceed (L518)
- theorem rule32_no_established_defence_allows_summary_judgment_power (L526)
- structure Rule32SplitDefendantDisposition (L533)
- def Rule32SplitDispositionCompliant (L544)
- theorem rule32_mixed_defendant_disposition_requires_both_orders (L554)
- theorem rule32_part_claim_disposition_preserves_paid_balance (L561)
- def Rule32CostsOrderCompliant (L602)

### lean/RuleSpecificModels.lean — Rule 33 separate-question and agreed-law proof inventory

**Rule/source references:** [Rule 33(4)–(6), supplied source lines 2354–2435](../Uniform-Rules-of-Court.md#L2354-L2435).

**Proof boundary:** separates the court's own-motion route from the party-application route, preserving the duty to order separate disposal on application unless separate determination is inconvenient; records post-decision judgment/directions and agreed-facts question-of-law route.

**Declarations:** 12

- theorem rule33_party_application_requires_separate_disposal_unless_inconvenient (L11827)
- theorem rule33_separate_question_requires_pending_action_and_convenience (L11835)
- structure Rule33DecisionConsequences (L11841)
- def Rule33DecisionConsequencesCompliant (L11846)
- theorem rule33_decision_may_be_followed_by_judgment_and_remaining_issue_directions (L11850)
- structure Rule33AgreedLawQuestion (L11857)
- def Rule33AgreedLawQuestionCompliant (L11863)
- theorem rule33_agreed_facts_on_question_of_law_allow_judgment_without_evidence (L11867)


### lean/RuleSpecificModels.lean — Rule 34 comprehensive safeguards

**Rule/source references:** [Rule 34, supplied source lines 2398–2490](../Uniform-Rules-of-Court.md#L2397-L2477).

**Proof boundary:** covers the notice content, acceptance, enforcement, alternate notice-address, without-prejudice, costs and disclosure-sanction conditions directly stated in Rule 34.

**Declarations:** 5

- structure Rule34ComprehensiveSafeguards (L11954)
- def Rule34ComprehensiveSafeguardsCompliant (L11994)
- theorem rule34_notice_requires_all_parties_and_costs_disclosure (L12028)
- theorem rule34_late_acceptance_requires_written_consent_or_court_order_and_fair_conditions (L12037)
- theorem rule34_without_prejudice_offer_is_not_disclosed_before_judgment (L12048)

### lean/RuleSpecificModels.lean — Rule 34A further-application and adjustment models

**Rule/source references:** [Rule 34A, supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Proof boundary:** captures good cause for further applications, the reasonable-proportion ceiling on interim payments, and final adjustment/recovery routes in Rule 34A(3)–(10).

**Declarations:** 9

- structure Rule34AFurtherApplication (L12128)
- def Rule34AFurtherApplicationPermitted (L12133)
- theorem rule34a_further_application_requires_good_cause (L12137)
- structure Rule34AQuantifiedPayment (L12144)
- def Rule34AQuantifiedPaymentCompliant (L12154)
- theorem rule34a_interim_payment_must_not_exceed_reasonable_proportion_cap (L12162)
- structure Rule34AFinalAdjustment (L12170)
- def Rule34AFinalAdjustmentCompliant (L12182)
- theorem rule34a_adjustment_requires_prior_payment_or_order_and_court_order (L12192)

### lean/RuleSpecificModels.lean — Rule 35 affidavit and Form 15 response proofs

**Rule/source references:** [Rule 35, supplied source lines 2556–2724](../Uniform-Rules-of-Court.md#L2556-L2724).

**Proof boundary:** strengthens the sworn Form 11 discovery affidavit and distinguishes the three Rule 35(12) Form 15 response routes for inspection, objection, and sworn non-possession/whereabouts.

**Declarations:** 2

- theorem rule35_discovery_affidavit_must_be_sworn_and_form11 (L449)
- theorem rule35_pleading_reference_notice_requires_a_defined_response_route (L454)

### lean/RuleSpecificModels.lean — Rule 36 second examination and property inspection

**Rule/source references:** [Rule 36(5), (5A), (6)–(7), supplied source lines 2725–2850](../Uniform-Rules-of-Court.md#L2725-L2850).

**Proof boundary:** models the second/final medical examination trigger, examination of a death-damages claimant on request where health is alleged relevant, and property inspection/examination including the 10-day availability ceiling and judge referral.

**Declarations:** 8

- structure Rule36SecondMedicalExamination (L12267)
- def Rule36SecondMedicalExaminationPermitted (L12273)
- theorem rule36_second_medical_examination_is_final_and_requires_necessity (L12280)
- structure Rule36DeathClaimantExamination (L12289)
- def Rule36DeathClaimantExaminationRequired (L12295)
- structure Rule36PropertyInspection (L12301)
- def Rule36PropertyInspectionCompliant (L12314)
- theorem rule36_property_inspection_availability_is_capped_at_ten_days (L12325)

### lean/RuleSpecificModels.lean — Rule 36 conditional objections and report requirements

**Rule/source references:** [Rule 36(2)–(8), supplied source lines 2725–2850](../Uniform-Rules-of-Court.md#L2725-L2850).

**Proof boundary:** distinguishes objection-specific alternatives and confirms that examination reports are written and state results/opinions.

**Declarations:** 3

- theorem rule36_place_date_or_time_objection_requires_alternative (L12248)
- theorem rule36_expense_objection_requires_increased_amount_particulars (L12256)
- theorem rule36_report_must_be_written_and_contain_results_and_opinions (L12359)

### lean/RuleSpecificModels.lean — Rule 37 pre-trial minutes and judge conference

**Rule/source references:** [Rule 37(2)–(11), supplied source lines 2851–2965](../Uniform-Rules-of-Court.md#L2851-L2965).

**Proof boundary:** corrects defendant notice as a fallback after plaintiff default, routes disagreement over conference arrangements to the Registrar, expands the minutes checklist through Rule 37(6)(l), and represents judge-conference confidentiality, directions and minute filing.

**Declarations:** 7

- theorem rule37_defendant_notice_is_fallback_after_plaintiff_default (L12483)
- theorem rule37_disagreement_on_conference_arrangements_goes_to_registrar (L12491)
- structure Rule37PreTrialMinutesContent (L12530)
- def Rule37PreTrialMinutesContentCompliant (L12545)
- theorem rule37_minutes_require_referee_and_document_proof_record (L12561)
- structure Rule37JudgeConferenceSafeguards (L12569)
- def Rule37JudgeConferenceSafeguardsCompliant (L12583)

### lean/RuleSpecificModels.lean — Rule 38 commission and audiovisual evidence proofs

**Rule/source references:** [Rule 38(2)–(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** records commission subpoenas within the Republic, oral examination and cross-examination alternatives, and the audiovisual court-order gateway.

**Declarations:** 2

- theorem rule38_commission_within_republic_allows_witness_subpoena (L12744)
- theorem rule38_commission_oral_evidence_requires_presence_and_cross_examination (L12751)

### lean/RuleSpecificModels.lean — Rule 38 audiovisual order proof

**Rule/source references:** [Rule 38(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** requires a court order and directions for the taking and recording of audiovisual evidence.

**Declarations:** 1

- theorem rule38_audiovisual_evidence_requires_court_order_and_directions (L12723)

### lean/RuleSpecificModels.lean — Rule 40 registrar, opponent and costs distribution proofs

**Rule/source references:** [Rule 40(1)–(7), supplied source lines 3569–3659](../Uniform-Rules-of-Court.md#L3569-L3659).

**Proof boundary:** separates applicant eligibility from registrar referral, captures opponent's any-time on-notice challenge, and records sheriff-first then taxed practitioner-fee distribution.

**Declarations:** 2

### lean/RuleSpecificModels.lean — Rule 10 integrated additions
**Declarations:** 11  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 10 text and inline amendment annotations.
- inductive Rule10ReliefMode (L33614)
- structure Rule10IntegratedJoinderFacts (L33621)
- def Rule10PlaintiffJoinderCompliant (L33637)
- def Rule10DefendantJoinderCompliant (L33643)
- def Rule10SeparateTrialPowerProperlyInvoked (L33647)
- theorem rule10_plaintiff_joinder_requires_individual_entitlement_and_common_question (L33652)
- theorem rule10_integrated_defendant_joinder_requires_common_question (L33661)
- theorem rule10_separate_trial_order_requires_party_application (L33668)
- structure Rule10JoinedProceedingDisposition (L33676)
- def Rule10DispositionWithinExpressPowers (L33693)
- theorem rule10_joined_plaintiff_costs_order_is_limited_to_costs_caused_by_joinder (L33712)

### lean/RuleSpecificModels.lean — Rule 11 integrated additions
**Declarations:** 5  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 11 text and inline amendment annotations.
- structure Rule11ConsolidationFacts (L33722)
- def Rule11ConsolidationGateway (L33733)
- def Rule11ConsolidationConsequences (L33737)
- theorem rule11_consolidation_requires_application_notice_and_convenience (L33742)
- theorem rule11_consolidation_order_makes_actions_proceed_as_one (L33749)

### lean/RuleSpecificModels.lean — Rule 12 integrated additions
**Declarations:** 6  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 12 text and inline amendment annotations.
- structure Rule12InterventionFacts (L33760)
- def Rule12InterventionGateway (L33770)
- def Rule12InterventionOrderValid (L33775)
- theorem rule12_intervention_requires_one_of_the_two_standing_bases (L33778)
- theorem rule12_intervention_requires_notice_to_all_parties (L33785)
- theorem rule12_leave_order_requires_intervention_application (L33791)

### lean/RuleSpecificModels.lean — Rule 13 integrated additions
**Declarations:** 8  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 13 text and inline amendment annotations.
- structure Rule13PleadingRightsFacts (L33801)
- def Rule13PleadingRightsCompliant (L33814)
- def Rule13FurtherPleadingRolesCompliant (L33823)
- theorem rule13_third_party_pleading_preserves_defence_and_contestation_rights (L33830)
- theorem rule13_reconvention_is_confined_to_issuer_unless_rule24_applies (L33838)
- structure Rule13IntegratedSeparationOfThirdPartyIssues (L33850)
- def Rule13IntegratedSeparationOrderCompliant (L33857)
- theorem rule13_integrated_separation_order_requires_application_by_joined_party (L33864)

### lean/RuleSpecificModels.lean — Rule 14 integrated additions
**Declarations:** 7  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 14 text and inline amendment annotations.
- structure Rule14AssociationMemberExtensionFacts (L33875)
- def Rule14AssociationMemberExtensionCompliant (L33890)
- def Rule14AssociationContinuationCompliant (L33902)
- def Rule14Rule21CrossReferenceCompliant (L33907)
- theorem rule14_association_member_liability_requires_form8_and_party_status (L33912)
- theorem rule14_disputed_association_member_status_may_be_determined_in_limine (L33923)
- theorem rule14_association_subrule12_carries_rule21_4_procedure (L33934)

### lean/RuleSpecificModels.lean — Rule 16 integrated additions
**Declarations:** 16  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 16 text and inline amendment annotations.
- structure Rule16RepresentationAndWithdrawalFacts (L33980)
- def Rule16RepresentationCompliant (L34009)
- def Rule16PartyTerminationCompliant (L34015)
- def Rule16ServiceAddressEffectCompliant (L34027)
- def Rule16AttorneyWithdrawalCompliant (L34034)
- theorem rule16_withdrawal_requires_forthwith_notice_and_ten_day_address_period (L34047)
- theorem rule16_no_replacement_attorney_requires_local_service_address (L34057)
- structure Rule16AAmicusComprehensiveFacts (L34068)
- def Rule16AExtendedConstitutionalNoticeCompliant (L34097)
- def Rule16AExtendedConsentAdmissionCompliant (L34106)
- def Rule16AWithoutConsentApplicationCompliant (L34113)
- def Rule16AExtendedOppositionCompliant (L34123)
- def Rule16ACourtAdmissionOutcomeValid (L34129)
- theorem rule16a_constitutional_issue_requires_contemporaneous_notice (L34134)
- theorem rule16a_application_without_consent_requires_service_on_all_parties (L34142)
- theorem rule16a_opposition_requires_five_day_answering_affidavit (L34149)

### lean/RuleSpecificModels.lean — Rule 17 integrated additions
**Declarations:** 4  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 17 text and inline amendment annotations.
- inductive Rule17ClaimKind (L34159)
- structure Rule17SummonsComprehensiveFacts (L34164)
- def Rule17SummonsCompliant (L34205)
- theorem rule17_combined_summons_response_period_is_twenty_days (L34245)

### lean/RuleSpecificModels.lean — Rule 18 integrated additions
**Declarations:** 7  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 18 text and inline amendment annotations.
- structure Rule18PleadingComprehensiveFacts (L34258)
- def Rule18ExtendedSignatureCompliant (L34301)
- def Rule18PleadingContentCompliant (L34307)
- def Rule18NonComplianceConsequence (L34339)
- theorem rule18_contract_pleading_requires_written_copy_when_written (L34344)
- theorem rule18_personal_injury_damages_require_particularised_injury_and_disability (L34353)
- theorem rule18_noncompliance_is_irregular_step_and_engages_rule30 (L34362)

### lean/RuleSpecificModels.lean — Rule 31 integrated additions
**Declarations:** 13  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 31 text and inline amendment annotations.
- structure Rule31ConsentBasedRescissionFacts (L34383)
- def Rule31ConsentBasedRescissionApplication (L34390)
- def Rule31ConsentBasedRescissionOrderCompliant (L34396)
- theorem rule31_form2b_rescission_requires_written_plaintiff_consent (L34401)
- theorem rule31_consent_rescission_order_requires_application (L34407)
- structure Rule31PaidRescissionHearingFacts (L34414)
- def Rule31PaidRescissionHearingCompliant (L34421)
- theorem rule31_paid_rescission_hearing_requires_ten_court_days_notice (L34429)
- inductive Rule31RegistrarPermittedAction (L34435)
- structure Rule31RegistrarDecisionFacts (L34444)
- def Rule31RegistrarDecisionCompliant (L34455)
- theorem rule31_registrar_must_refer_residential_execution_to_court (L34466)
- theorem rule31_registrar_default_judgment_requires_written_application (L34473)

### lean/RuleSpecificModels.lean — Rule 32 integrated additions
**Declarations:** 15  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 32 text and inline amendment annotations.
- def Rule32ClaimClassificationCompliant (L34482)
- def Rule32IntegratedApplicationCompliant (L34486)
- theorem rule32_liquid_document_copy_required_only_for_liquid_document_claim (L34490)
- structure Rule32EvidenceRestrictionsFacts (L34497)
- def Rule32EvidenceRestrictionsCompliant (L34502)
- theorem rule32_plaintiff_evidence_is_confined_to_summary_judgment_affidavit (L34507)
- theorem rule32_cross_examination_is_not_permitted_on_rule32_evidence (L34513)
- structure Rule32HearingOutcomeFacts (L34519)
- def Rule32HearingOutcomeCompliant (L34533)
- theorem rule32_security_or_bona_fide_defence_requires_leave_and_continuation (L34549)
- theorem rule32_partial_defence_requires_leave_for_part (L34557)
- structure Rule32CostsFacts (L34564)
- def Rule32IntegratedCostsOrderCompliant (L34574)
- theorem rule32_stay_for_defendant_costs_requires_improper_application_or_known_defence (L34583)
- theorem rule32_attorney_client_costs_after_trial_require_unreasonable_defence (L34591)

### lean/RuleSpecificModels.lean — Rule 37 integrated additions
**Declarations:** 15  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 37 text and inline amendment annotations.
- structure Rule37BAdministrativeArchivingFacts (L34608)
- def Rule37B24MonthPeriodExpired (L34628)
- def Rule37BWrittenSetDownApplicationWithin24Months (L34634)
- def Rule37BAdministrativeArchivingTrigger (L34642)
- def Rule37BNoticePeriodExpiredByArchiveDate (L34648)
- def Rule37BRegistrarNoticeCompliant (L34655)
- def Rule37BArchiveCompliant (L34661)
- def Rule37BExtensionApplicationPermitted (L34669)
- def Rule37BExtensionOrderCompliant (L34675)
- theorem rule37b_archiving_requires_one_of_the_two_24_month_failures (L34685)
- theorem rule37b_registrar_notice_must_be_written_and_precede_archiving (L34692)
- theorem rule37b_extension_requires_notice_and_no_prior_step (L34700)
- theorem rule37b_extension_order_requires_timetable_and_trial_setdown_deadline (L34708)
- theorem rule37b_extension_grant_requires_rule37a_referral (L34716)
- def rule37BRegressionFixture (L34743)

### lean/CivilActionSequenceModels.lean — Rule 19 integrated additions
**Declarations:** 4  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 19 text and inline amendment annotations.
- structure Rule19LateNotice (L783)
- def ValidRule19LateNotice (L790)
- theorem rule19_late_notice_before_judgment_remains_permitted (L796)
- theorem rule19_late_notice_after_default_judgment_not_within_rule19_5_window (L806)

### lean/CivilActionSequenceModels.lean — Rule 21 integrated additions
**Declarations:** 4  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 21 text and inline amendment annotations.
- structure Rule21PermittedRequest (L815)
- def ValidRule21PermittedRequest (L826)
- theorem rule21_request_requires_close_necessity_and_twenty_day_lead (L833)
- theorem rule21_non_personal_litigant_requires_both_signatures (L841)

### lean/CivilActionSequenceModels.lean — Rule 22 integrated additions
**Declarations:** 6  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 22 text and inline amendment annotations.
- structure Rule22PleaDeadline (L854)
- def ValidRule22PleaDeadline (L861)
- theorem rule22_plea_or_exception_due_within_twenty_days (L866)
- structure Rule22UnaddressedAllegation (L874)
- def Rule22AllegationTreatment (L879)
- theorem rule22_material_allegation_neither_admitted_nor_denied_is_deemed_admitted (L883)

### lean/CivilActionSequenceModels.lean — Rule 23 integrated additions
**Declarations:** 4  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 23 text and inline amendment annotations.
- structure Rule23StrikeOut (L894)
- def ValidRule23StrikeOut (L902)
- theorem rule23_sequence_strike_out_requires_prejudice (L908)
- theorem rule23_sequence_no_prejudice_precludes_grant_in_compliant_model (L915)

### lean/CivilActionSequenceModels.lean — Rule 24 integrated additions
**Declarations:** 3  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 24 text and inline amendment annotations.
- structure Rule24AdditionalPersonCounterclaim (L925)
- def ValidRule24AdditionalPersonCounterclaim (L930)
- theorem rule24_other_person_counterclaim_requires_leave_and_compliance (L935)

### lean/CivilActionSequenceModels.lean — Rule 25 integrated additions
**Declarations:** 6  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 25 text and inline amendment annotations.
- structure Rule25ReplicationInReconvention (L944)
- def ValidRule25ReplicationInReconvention (L949)
- theorem rule25_replication_in_reconvention_has_ten_day_limit (L954)
- structure Rule25FurtherPleading (L961)
- def ValidRule25FurtherPleading (L966)
- theorem rule25_further_pleading_uses_ten_day_period (L970)

### lean/CivilActionSequenceModels.lean — Rule 26 integrated additions
**Declarations:** 3  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 26 text and inline amendment annotations.
- structure Rule26PleadingBarFacts (L979)
- def Rule26IsBarred (L987)
- theorem rule26_non_replication_notice_route_establishes_bar (L993)

### lean/CivilActionSequenceModels.lean — Rule 27 integrated additions
**Declarations:** 6  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 27 text and inline amendment annotations.
- structure Rule27PostExpiryRelief (L1006)
- def ValidRule27PostExpiryRelief (L1014)
- theorem rule27_extension_can_be_ordered_after_expiry_only_on_stated_conditions (L1019)
- structure Rule27Revival (L1027)
- def ValidRule27Revival (L1032)
- theorem rule27_revival_requires_prior_default_discharge (L1036)

### lean/CivilActionSequenceModels.lean — Rule 28 integrated additions
**Declarations:** 9  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 28 text and inline amendment annotations.
- structure Rule28UnopposedAmendment (L1045)
- def ValidRule28UnopposedAmendment (L1051)
- theorem rule28_no_timely_objection_allows_effectuation_within_following_ten_days (L1056)
- structure Rule28OpposedAmendment (L1065)
- def ValidRule28OpposedAmendment (L1070)
- theorem rule28_opposed_amendment_requires_grounded_objection_and_prompt_application (L1074)
- structure Rule28ConsequentialAdjustment (L1081)
- def ValidRule28ConsequentialAdjustment (L1087)
- theorem rule28_consequential_adjustment_has_fifteen_day_or_court_period (L1093)

### lean/CivilActionSequenceModels.lean — Rule 29 integrated additions
**Declarations:** 4  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 29 text and inline amendment annotations.
- inductive Rule29ClosureGround (L1102)
- structure Rule29TrialAllocationNotice (L1109)
- def ValidRule29TrialAllocationNotice (L1114)
- theorem rule29_applicant_notice_due_within_ten_days_of_allocation_notification (L1119)

### lean/CivilActionSequenceModels.lean — Rule 34 integrated additions
**Declarations:** 18  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 34 text and inline amendment annotations.
- structure Rule34OfferAcceptance (L1137)
- def Rule34AcceptanceInTime (L1144)
- theorem rule34_acceptance_after_fifteen_days_requires_consent_or_order (L1150)
- structure Rule34Enforcement (L1162)
- def Rule34EnforcementAvailable (L1169)
- theorem rule34_enforcement_requires_default_and_five_day_notice (L1174)
- structure Rule34WithoutPrejudiceDisclosure (L1183)
- def Rule34DisclosurePermitted (L1188)
- theorem rule34_without_prejudice_offer_not_disclosed_before_judgment (L1192)
- structure Rule34OfferCostsReconsideration (L1203)
- def Rule34OfferCostsReconsiderationCompliant (L1209)
- theorem rule34_ignorant_costs_judgment_reconsidered_on_timely_written_notice (L1213)
- structure Rule34AInterimPayment (L1223)
- def Rule34AInterimPaymentEligible (L1235)
- theorem rule34A_interim_payment_requires_liability_basis_and_means (L1242)
- structure Rule34ADiscontinuance (L1252)
- def Rule34ADiscontinuanceCompliant (L1257)
- theorem rule34A_discontinuance_after_interim_payment_requires_court_consent (L1261)

### lean/CivilActionSequenceModels.lean — Rule 35 integrated additions
**Declarations:** 12  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 35 text and inline amendment annotations.
- structure Rule35DiscoveryNotice (L1273)
- def Rule35DiscoveryNoticeCompliant (L1279)
- theorem rule35_discovery_before_close_requires_judicial_leave (L1284)
- structure Rule35InspectionWindowNotice (L1294)
- def Rule35InspectionCompliant (L1300)
- theorem rule35_inspection_time_and_inspection_each_have_five_day_limits (L1304)
- structure Rule35UndisclosedDocument (L1311)
- def Rule35UndisclosedDocumentUseCompliant (L1318)
- theorem rule35_defaulting_party_needs_leave_to_use_undisclosed_document (L1324)
- structure Rule35DocumentAdmission (L1341)
- def Rule35DocumentAdmissionEffect (L1350)

### lean/CivilActionSequenceModels.lean — Rule 36 integrated additions
**Declarations:** 18  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 36 text and inline amendment annotations.
- structure Rule36DetailedMedicalExaminationNotice (L1385)
- def Rule36DetailedMedicalNoticeCompliant (L1392)
- theorem rule36_medical_notice_requires_fifteen_day_lead_and_expenses (L1398)
- structure Rule36MedicalObjection (L1405)
- def Rule36MedicalObjectionCompliant (L1411)
- theorem rule36_medical_objection_has_five_day_period (L1415)
- structure Rule36MedicalReport (L1422)
- def Rule36MedicalReportCompliant (L1430)
- theorem rule36_report_due_within_two_months_unless_alternative_directed (L1436)
- structure Rule36ExpertEvidenceNotice (L1443)
- def Rule36ExpertEvidenceCompliant (L1454)
- theorem rule36_plaintiff_expert_notice_and_summary_deadlines (L1464)
- structure Rule36JointExpertMinute (L1476)
- def Rule36JointExpertMinuteDeadlineCompliant (L1481)
- theorem rule36_joint_expert_minute_due_within_twenty_days (L1485)
- structure Rule36PlanAdmission (L1498)
- def Rule36PlanAdmissionEffect (L1510)

### lean/CivilActionSequenceModels.lean — Rule 30 integrated additions
**Declarations:** 3  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 30 text and inline amendment annotations.
- structure Rule30ANonCompliance (L1546)
- def Rule30AApplicationCompliant (L1554)
- theorem rule30A_application_requires_notice_and_lapsed_ten_day_cure_period (L1560)

### lean/CivilActionSequenceModels.lean — Rule 33 integrated additions
**Declarations:** 6  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 33 text and inline amendment annotations.
- structure Rule33AgreedSpecialCase (L1571)
- def Rule33AgreedSpecialCaseCompliant (L1579)
- theorem rule33_special_case_requires_agreed_facts_and_particularised_legal_questions (L1585)
- structure Rule33SeverableQuestion (L1594)
- def Rule33SeverableQuestionCompliant (L1600)
- theorem rule33_separate_determination_requires_conveniently_separable_question (L1604)

### lean/CivilActionSequenceModels.lean — Rule 35 admission-response refinements
**Declarations:** 3  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 35 text and inline amendment annotations.
- inductive Rule35AdmissionResponse (L1335)
- theorem rule35_silence_after_ten_day_notice_allows_production_without_further_proof (L1361)
- theorem rule35_express_non_admission_requires_proof_but_preserves_costs_discretion (L1372)

### lean/CivilActionSequenceModels.lean — Rule 36 admission-response refinements
**Declarations:** 3  
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 36 text and inline amendment annotations.
- inductive Rule36PlanResponse (L1492)
- theorem rule36_plan_silence_after_ten_day_notice_admits_on_mere_production (L1522)
- theorem rule36_express_non_admission_allows_proof_and_discretionary_costs (L1532)
