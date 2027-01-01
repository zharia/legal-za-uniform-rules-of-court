# Lean model declaration provenance inventory
**Generated:** 1 January 2027
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the eight Lean modules included in the formalisation build.
**Inventory size:** 4922 declarations across 420 module/section groups; 419 groups have explicit Rule/Gazette/document source links.
This is a declaration inventory and first-pass source crosswalk, not a certification that every proposition is legally sound or that each declaration has a fully verified primary-source citation. Rule-specific sections link to relevant source lines and later Gazette overlays. Division-specific sections link to official Judiciary-hosted directive texts. Cross-cutting framework sections, source omissions and historical versions require separate review.
## Coverage totals
| Module | Declaration count |
|---|---:|
| lean/SouthAfricanUniformRules.lean | 254 |
| lean/ProceduralFramework.lean | 280 |
| lean/RuleSpecificModels.lean | 2593 |
| lean/CivilActionSequenceModels.lean | 226 |
| lean/TrialAndRemedialModels.lean | 391 |
| lean/CriminalAndTariffModels.lean | 198 |
| lean/ScheduleFormCatalogue.lean | 644 |
| lean/LocalDivisionDirectiveModels.lean | 106 |
| **Total** | 4692 |

## Declaration-by-declaration inventory
### lean/ProceduralFramework.lean — Complete rule identifier catalogue
**Declarations:** 11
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
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/ProceduralFramework.lean — Rule coverage is explicit and conservative
**Declarations:** 10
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
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/ProceduralFramework.lean — Normative modality and procedural semantics
**Declarations:** 14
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
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/ProceduralFramework.lean — Calendar and deadline engine
**Declarations:** 16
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
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/ProceduralFramework.lean — Gregorian calendar arithmetic
**Declarations:** 17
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
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/ProceduralFramework.lean — South African statutory public-holiday calendar
**Declarations:** 74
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
**Rule/source references:** [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/ProceduralFramework.lean — Chief Justice Directive 1/2025 — 2028 to 2036
**Declarations:** 79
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
**Rule/source references:** [Chief Justice Directive 1/2025 calendar record](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/ProceduralFramework.lean — Express repeal provenance
**Declarations:** 11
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
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/ProceduralFramework.lean — Version and amendment provenance
**Declarations:** 3
- structure SourceVersion (L1974)
- def suppliedConsolidation (L1981)
- structure AmendmentRecord (L1987)
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
### lean/ProceduralFramework.lean — Dated amendment provenance — 2025 to 2026
**Declarations:** 2
- def recentAmendments2025To2026 (L2000)
- theorem recent_amendment_provenance_has_twenty_three_entries (L2026)
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
### lean/ProceduralFramework.lean — Schedule identity and provenance
**Declarations:** 6
- inductive ScheduleId (L2032)
- structure ScheduleFormId (L2037)
- def firstScheduleForms (L2042)
- def secondScheduleForms (L2049)
- theorem first_schedule_forms_are_schedule_qualified (L2053)
- theorem second_schedule_forms_are_schedule_qualified (L2059)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/ProceduralFramework.lean — Current First Schedule overlay effective 3 July 2026
**Declarations:** 2
- def firstScheduleFormsEffective2026 (L2068)
- theorem first_schedule_effective_2026_has_thirty_six_forms (L2073)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/ProceduralFramework.lean — Instrument-level amendment chronology
**Declarations:** 6
- structure HistoricalAmendmentInstrument (L2087)
- def amendmentInstrumentChronology1965To2026 (L2095)
- def validHistoricalAmendmentInstrument (L2220)
- theorem amendment_instrument_chronology_has_123_records (L2226)
- theorem amendment_instrument_chronology_dates_are_valid (L2230)
- theorem amendment_instrument_chronology_includes_july_2026_rule54 (L2234)
**Rule/source references:** [123-instrument amendment impact map](AMENDMENT_IMPACT_MAP.md)
### lean/ProceduralFramework.lean — Rule 1 — operative definitions
**Rule/source references:** [Rule 1, Uniform Rules of Court, source transcription lines 310–357](../Uniform-Rules-of-Court.md#L310-L357); current day-unit and court-day calculations are also enforced by the deadline engine.
**Declarations:** 6
- structure Rule1DefinitionFacts (L384)
- def Rule1DefinitionsCompliant (L402)
- theorem rule1_deliver_requires_service_and_original_filing (L420)
- theorem rule1_party_definition_includes_attorney_as_context_requires (L427)
- theorem rule1_registrar_includes_assistant_registrar (L434)
- theorem rule1_court_day_excludes_weekends_and_public_holidays (L441)
**Proof boundary:** records the baseline definition set for action, application, legal practitioners, combined summons, civil court, deliver, judge, Master, mutatis mutandis, party, registrar, sheriff and court day. The GN R.6504/2025 class-action overlay is modelled separately. Full definition/version reconciliation for all later amendments remains open.
### lean/ProceduralFramework.lean — Rule 1 — typed executable definition semantics
**Rule/source references:** [Rule 1, supplied consolidation lines 310–357](../Uniform-Rules-of-Court.md#L310-L357).
**Declarations:** 7
- inductive Rule1ReferencedInstrument (L2246)
- inductive Rule1ProceedingInitiation (L2253)
- inductive Rule1SheriffAppointmentKind (L2260)
- structure Rule1LegalPractitionerStatus (L2269)
- structure Rule1SemanticDefinitionFacts (L2276)
- def Rule1SemanticDefinitionsCompliant (L2304)
- def rule1SemanticDefinitionFixture (L2337)
**Proof boundary:** classifies action and application commencement routes; represents the exact referenced instrument identities without importing the substantive contents of those Acts; checks advocate/attorney legal-practitioner, admission, enrolment and Legal Practice Act reference conditions; tests the combined-summons annexure/Rule 17(2) conditions; models civil High Court/section 6 reference, both limbs of “deliver”, judge sitting outside open court, Master/Administration of Estates Act reference, necessary changes for mutatis mutandis, attorney inclusion only where context requires, registrar/assistant registrar, all sheriff appointment categories named in Rule 1, and exclusion of Saturdays, Sundays and public holidays from day-based periods. Twelve positive/negative witnesses test these boundaries. External statutory contents are opaque references only; the sole source for these definitions is the supplied Rule 1 text in Uniform-Rules-of-Court.md. This augments, rather than silently replaces, the earlier source checklist model.

### lean/RuleSpecificModels.lean — Rule 53 — 2026 decision-maker and record access
**Rule/source references:** [Rule 53, GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)
**Declarations:** 15
- inductive Rule53ReviewDecisionMaker2026 (L5635)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L5699)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L5710)
- theorem rule49_current_lapse_flag_exactly_tracks_absence_of_both_setdown_routes (L26314)
- def Rule51CurrentSetDownCompliant (L26674)
- def Rule51CurrentRecordResponsibilityCompliant (L26681)
- def Rule51CurrentWrittenArgumentCompliant (L26688)
- theorem rule51_current_setdown_requires_eligible_appeal_actor_notice_and_judge_president_day (L26746)
- theorem rule51_current_record_responsibility_follows_representation_status (L26756)
- theorem rule51_current_written_arguments_require_both_parties_and_mutatis_mutandis_content (L26765)
- theorem rule51_current_offline_written_arguments_require_four_simultaneous_copies (L26776)
- theorem rule51_current_section309c_notice_requires_both_recipients (L26791)
- theorem rule51_current_shorter_section309c_notice_requires_both_agreements (L26800)
- def rule51CurrentCompliantFixture (L37175)
### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)
**Declarations:** 11
- inductive Rule53OppositionNoticeTrigger (L5984)
- structure Rule53ReviewProcedure2026 (L6029)
- def ValidRule53ReviewProcedure2026 (L6057)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L6083)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L6090)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L6099)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L6109)
- def rule53ApplicantAmendmentDeadlineSpecification (L6123)
- def rule53OppositionNoticeDeadlineSpecification (L6127)
- def rule53OppositionAffidavitDeadlineSpecification (L6131)
- def rule53ReplyAffidavitDeadlineSpecification (L6135)
### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 8
- def rule53ApplicantAmendmentExpiry (L6139)
- def rule53OppositionNoticeExpiry (L6143)
- def rule53OppositionAffidavitExpiry (L6147)
- def rule53ReplyAffidavitExpiry (L6152)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L6204)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L6208)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L6212)
- theorem rule53_reply_affidavit_counts_ten_court_days (L6216)
### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)
**Declarations:** 3
- structure Rule53ReviewNoticeScope2026 (L5947)
- def ValidRule53ReviewNoticeScope2026 (L5957)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5966)
### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)
**Declarations:** 7
- inductive Rule6SetDownRoute2026 (L5992)
- structure Rule6SetDownProcedure2026 (L5999)
- def ValidRule6SetDownProcedure2026 (L6008)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L6116)
- theorem rule6_march10_precedes_march24 (L11115)
- theorem rule6_march24_is_on_opposition_deadline (L11121)
- theorem rule6_march25_is_after_march24_deadline (L11127)
### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 9
- def rule53DeadlineSatisfied (L6157)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L6164)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L6169)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L6174)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L6179)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L6184)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L6189)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L6194)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L6199)
### lean/RuleSpecificModels.lean — Rule 7 — authority to act
**Rule/source references:** [Rule 7, source line 1019](../Uniform-Rules-of-Court.md#L1019)
**Declarations:** 14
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
**Rule/source references:** [Rule 10, Uniform Rules of Court, source transcription lines 1135–1191](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1135-L1191).
**Declarations:** 10
- structure PlaintiffJoinder (L110)
- def ValidPlaintiffJoinder (L115)
- theorem plaintiff_joinder_requires_common_substantial_question (L120)
- structure Rule10JoinderFacts (L7777)
- def Rule10ValidPlaintiffJoinder (L7786)
- def Rule10ValidDefendantJoinder (L7790)
- def Rule10ConditionalPlaintiffJoinderAvailable (L7794)
- def Rule10SeparateTrialsAreDiscretionary (L7797)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L7800)
- theorem rule10_defendant_joinder_requires_common_question (L7806)
**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.
### lean/RuleSpecificModels.lean — Rule 15 — change of parties
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).
**Declarations:** 13
- inductive PartyStatusEvent (L126)
- def StatusEventAloneTerminates (L133)
- theorem rule15_status_event_alone_does_not_terminate (L135)
- structure Rule15PartyChange (L7107)
- def Rule15ProceedingsContinue (L7123)
- def Rule15ValidAdditionOrSubstitution (L7126)
- structure Rule15RepresentativeSuccession (L7139)
- def Rule15ValidRepresentativeSuccession (L7145)
- structure Rule15ReviewOfSubstitution (L7151)
- def Rule15TimelyReviewApplication (L7157)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L7160)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L7165)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L7171)
**Proof boundary:** supplements the existing Rule 15(1) status-event theorem with substitution, notice recipients, post-hearing leave, sheriff service, document-copy requirements, representative succession and the 20-day review period. It does not resolve disputed cause-extinguishment or remedial discretion.
### lean/RuleSpecificModels.lean — Rules 17–18 — summons and pleadings
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560); [Rule 18, source line 1634](../Uniform-Rules-of-Court.md#L1634)
**Declarations:** 6
- structure CombinedSummonsResponse (L143)
- def ValidCombinedSummonsResponse (L149)
- theorem combined_summons_response_obligation (L155)
- structure PleadingContent (L162)
- def ValidPleadingContent (L166)
- theorem valid_pleading_states_material_facts (L170)
### lean/RuleSpecificModels.lean — Rules 26–27 — bar, extension and condonation
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970); [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
**Declarations:** 6
- structure BarNotice (L177)
- def PartyIsBarred (L184)
- theorem five_day_bar_notice_requires_default (L189)
- structure ExtensionOrCondonation (L193)
- def ValidExtensionOrCondonation (L198)
- theorem rule27_relief_requires_good_cause (L201)
### lean/RuleSpecificModels.lean — Rules 30 and 30A — irregularity and non-compliance
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Declarations:** 6
- structure IrregularStepChallenge (L207)
- def ValidIrregularStepChallenge (L213)
- theorem irregular_step_challenge_requires_no_knowing_further_step (L219)
- structure NonComplianceNotice (L223)
- def ValidNonComplianceNotice (L228)
- theorem rule30A_requires_ten_day_notice (L231)
### lean/RuleSpecificModels.lean — Rule 35 — discovery
**Rule/source references:** [Rule 35, source line 2556](../Uniform-Rules-of-Court.md#L2556)
**Declarations:** 40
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
- def ValidRule35FailureToDiscover (L357)
- structure Rule35TrialDocumentParticulars (L411)
- def ValidRule35TrialDocumentParticulars (L417)
- structure Rule35DocumentAdmissionNotice (L424)
- def ValidRule35DocumentAdmissionNotice (L433)
- structure Rule35OriginalDocumentProduction (L445)
- def ValidRule35OriginalDocumentProduction (L453)
- structure Rule35CourtOrderedProduction (L461)
- def ValidRule35CourtOrderedProduction (L466)
- structure Rule35PleadingReferenceNotice (L471)
- def ValidRule35PleadingReferenceNotice (L487)
- structure Rule35ApplicationDiscovery (L512)
- def ValidRule35ApplicationDiscovery (L517)
- structure Rule35PleadingInspection (L523)
- def ValidRule35PleadingInspection (L535)
- inductive Rule35DefinedDocument (L544)
- structure Rule35DiscoveryScope (L31461)
- def ValidRule35DiscoveryScope (L31471)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L31479)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L31485)
- structure Rule35RAFSection21Discovery (L31490)
- def ValidRule35RAFSection21Discovery (L31498)
- structure Rule35FormerPossessionLocation (L31507)
- def ValidRule35FormerPossessionLocation (L31514)
- structure Rule35CourtProductionDisposition (L31520)
- def ValidRule35CourtProductionDisposition (L31525)
### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).
**Declarations:** 45
- structure MedicalExaminationObjection (L555)
- def ValidMedicalExaminationObjection (L568)
- structure MedicalRecordsDisclosure (L581)
- def ValidMedicalRecordsDisclosure (L588)
- structure FurtherMedicalExamination (L593)
- def ValidFurtherMedicalExamination (L599)
- structure DeathClaimMedicalExamination (L604)
- def ValidDeathClaimMedicalExamination (L610)
- structure PropertyInspectionNotice (L616)
- def ValidPropertyInspectionNotice (L623)
- structure PropertyInspectionResponse (L629)
- def ValidPropertyInspectionResponse (L635)
- structure PropertyInspectionObjection (L643)
- def ValidPropertyInspectionObjection (L648)
- structure Rule36ExaminationReport (L653)
- def ValidRule36ExaminationReport (L663)
- structure JointExpertAppointmentAndMinute (L672)
- def ValidJointExpertAppointmentAndMinute (L679)
- structure Rule36PlanOrPhotographNotice (L687)
- def ValidRule36PlanOrPhotographNotice (L698)
- structure Rule36MedicalExaminationNotice (L15038)
- def Rule36MedicalNoticeCompliant (L15073)
- structure Rule36MedicalExaminationObjection (L15080)
- def Rule36ObjectionCompliant (L15094)
- def Rule36SilenceMeansAgreement (L15103)
- def Rule36DisputeMayGoToJudge (L15122)
- structure Rule36MedicalReportDuty (L15190)
- def Rule36ReportCompliant (L15203)
- def Rule36MedicalRecordsCompliant (L15213)
- structure Rule36ExpertNoticeAndSummary (L15224)
- def Rule36ExpertDisclosureCompliant (L15241)
- def Rule36SingleJointExpertEffortCompliant (L15254)
- def Rule36JointExpertMinuteCompliant (L15258)
- structure Rule36PlanOrPhotographAdmissionSequence (L15262)
- def Rule36PlanOrPhotographAdmissionEffect (L15270)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L15281)
- theorem rule36_expert_notice_deadlines_differ_by_party (L15381)
- structure Rule36MedicalExpenseTreatment (L31608)
- def ValidRule36MedicalExpenseTreatment (L31615)
- structure Rule36ExpertCallingException (L31623)
- def Rule36ExpertMayBeCalledByException (L31627)
- structure Rule36PlanOrPhotographNonAdmission (L31631)
- def ValidRule36PlanOrPhotographNonAdmission (L31639)
- structure Rule36MedicalRecordCopyDuty (L31646)
- def ValidRule36MedicalRecordCopyDuty (L31653)
**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.
### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).
**Declarations:** 21
- structure PreTrialPreparation (L712)
- def ValidPreTrialPreparation (L726)
- theorem pretrial_minutes_due_at_least_twenty_five_days_before_trial (L738)
- structure PreTrialConferenceNoticeSequence (L743)
- def ValidPreTrialConferenceNoticeSequence (L751)
- structure PreTrialPartyPreparationList (L760)
- def ValidPreTrialPartyPreparationList (L766)
- structure PreTrialConferenceMinutesContent (L772)
- def ValidPreTrialConferenceMinutesContent (L788)
- structure JudicialPreTrialConference (L804)
- def ValidJudicialPreTrialConference (L816)
- structure PreTrialCostsAndDirections (L829)
- def ValidPreTrialCostsAndDirections (L841)
- structure Rule37PreTrialSequence (L15398)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L15423)
- def Rule37ConferenceNoticeCompliant (L15427)
- def Rule37ConferencePreparationCompliant (L15451)
- def Rule37JudicialConferenceCompliant (L15458)
- def Rule37CostsAndDeviationPowers (L15462)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L15469)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L15477)
**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs, fee exceptions, deviation powers. The complete minutes catalogue and integration with Rule 37A remain open.
### lean/RuleSpecificModels.lean — Rule 37A — judicial case management
**Rule/source references:** [Rule 37A, source transcription lines 3010–3219](../Uniform-Rules-of-Court.md#L3010-L3219); GN R.6975/2025 overlay declarations are separately listed in the amendment provenance group above.
**Declarations:** 36
- structure Rule37AManagementTrigger (L31663)
- def ValidRule37AManagementTrigger (L31671)
- structure Rule37APartyResponsibility (L31678)
- def ValidRule37APartyResponsibility (L31683)
- structure Rule37ARegistrarCompliance (L31688)
- def Rule37ARegistrarMayIssueComplianceLetter (L31696)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L31701)
- structure Rule37ATrialReadinessCertification (L31705)
- def ValidRule37ATrialReadinessCertification (L31717)
- def Rule37ACaseMayProceedToTrial (L31726)
- structure Rule37ADiscoveryDirections (L31729)
- def Rule37AMayOrderDiscoveryDirections (L31733)
- structure Rule37AConferenceNotice (L31736)
- def ValidRule37AConferenceNotice (L31749)
- structure Rule37AConferenceMinute (L31759)
- def ValidRule37AConferenceMinute (L31764)
- structure Rule37AStatementOfIssues (L31769)
- def ValidRule37AStatementOfIssues (L31775)
- def Rule37AJudgeMayDispenseWithAppearance (L31780)
- structure Rule37APreTrialAgenda (L31785)
- def ValidRule37APreTrialAgenda (L31797)
- structure Rule37AConferenceJudgeEngagement (L31807)
- def ValidRule37AConferenceJudgeEngagement (L31814)
- inductive Rule37AConferenceDecision (L31822)
- structure Rule37AConferenceOutcome (L31833)
- def ValidRule37AConferenceOutcome (L31837)
- structure Rule37AConferenceRecord (L31840)
- def ValidRule37AConferenceRecord (L31847)
- structure Rule37ATrialJudgeUse (L31852)
- def ValidRule37ATrialJudgeUse (L31858)
- structure Rule37AJudgeSeparation (L31863)
- def ValidRule37AJudgeSeparation (L31867)
- structure Rule37AAdverseCosts (L31870)
- def Rule37AMayPenaliseNonCompliance (L31876)
- def Rule37AAdverseCostsOrderCompliant (L31879)
- def Rule37ADeBonisPropriisCostsCompliant (L31883)
**Proof boundary:** captures designation triggers, continuing party responsibility, registrar compliance-letter/referral powers, certification prerequisites, discovery directions, electronic conference notice, pre-conference file/minute requirements, agenda and issues statements, judicial engagement, conference decision options, record exclusions, trial-judge use, judge separation and adverse-cost exposure. Full interaction with Division directives, every case-management direction, costs discretion and adversarial state-transition tests remain open.
### lean/RuleSpecificModels.lean — Rule 41A — mediation
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
**Declarations:** 21
- structure Rule41AMediationDefinition (L854)
- def ValidRule41AMediationDefinition (L863)
- inductive MediationPosition (L871)
- structure MediationNotice (L877)
- def ValidMediationNotice (L892)
- theorem mediation_notice_is_not_filed_with_registrar (L903)
- structure MediationReferral (L997)
- def ValidMediationReferral (L1004)
- theorem mediation_after_commencement_requires_leave (L1011)
- structure MediationElectionMinuteAndAgreement (L1027)
- def ValidMediationElectionMinuteAndAgreement (L1037)
- structure PartialMediationElection (L1049)
- def ValidPartialMediationElection (L1058)
- structure MediationTimeLimitSuspension (L1065)
- def ValidMediationTimeLimitSuspension (L1078)
- structure MediationConfidentiality (L1102)
- def ValidMediationConfidentiality (L1110)
- structure MediationCompletionJointMinute (L1118)
- def ValidMediationCompletionJointMinute (L1129)
- structure MediationFeeAllocation (L1141)
- def ValidMediationFeeAllocation (L1146)
### lean/RuleSpecificModels.lean — Rules 45–46A — execution
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)
**Declarations:** 15
- structure ImmovableExecutionGate (L1154)
- def ValidOrdinaryImmovableExecution (L1158)
- structure ResidentialExecutionApplication (L1161)
- def ValidResidentialExecutionApplication (L1166)
- theorem residential_execution_requires_court_consideration (L1172)
- structure ImmovableExecutionWrit (L1180)
- def ValidImmovableExecutionWrit (L1190)
- structure ImmovableAttachmentProcedure (L1201)
- def ValidImmovableAttachmentProcedure (L1220)
- structure PreferentCreditorSaleNotice (L1239)
- def ValidPreferentCreditorSaleNotice (L1251)
- structure ImmovableSaleTimetable (L1263)
- def ValidImmovableSaleTimetable (L1289)
- structure ImmovableSaleCompletion (L1316)
- def ValidImmovableSaleCompletion (L1355)
### lean/RuleSpecificModels.lean — Rule 48 — taxation review deadline timetable
**Declarations:** 2
- structure TaxationReviewTimetable (L1390)
- def ValidTaxationReviewTimetable (L1397)
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723).
**Proof boundary:** legacy high-level deadline timetable only; the detailed Rule 48 procedural model is indexed separately below.
### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).
**Declarations:** 37
- structure ProvisionalSentenceSummons (L1408)
- def ValidProvisionalSentenceSummons (L1417)
- structure ProvisionalSentenceDefence (L1485)
- def ValidProvisionalSentenceDefence (L1491)
- structure PrincipalCaseEntry (L1498)
- def MayEnterPrincipalCase (L1508)
- def ValidPrincipalCaseEntry (L1513)
- structure ProvisionalSentenceAdmission (L1578)
- def ValidProvisionalSentenceAdmission (L1584)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1590)
- structure ProvisionalSentenceSignatureEvidence (L1612)
- def ValidProvisionalSentenceSignatureEvidence (L1617)
- structure ProvisionalSentenceRefusal (L1641)
- def ValidProvisionalSentenceRefusal (L1649)
- structure ProvisionalSentenceRestitutionSecurity (L1665)
- def ValidProvisionalSentenceRestitutionSecurity (L1671)
- structure Rule8ProvisionalSentenceSummons (L7648)
- def Rule8ValidSummons (L7656)
- theorem rule8_summons_requires_at_least_ten_days (L7664)
- structure Rule8SetDownAndDefence (L7669)
- def Rule8SetDownCompliant (L7680)
- def Rule8CourtMayHearOralEvidence (L7685)
- def Rule8CourtExercisesOralEvidencePower (L7688)
- theorem rule8_legacy_evidence_permission_does_not_require_exercise (L7691)
- def Rule8ValidDisputeAffidavit (L7696)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L7701)
- structure Rule8AdmissionForFinalJudgment (L7707)
- def Rule8AdmissionSupportsFinalJudgment (L7714)
- structure Rule8RefusalAndSecurity (L7722)
- def Rule8SecurityCompliant (L7732)
- def Rule8MayEnterPrincipalCase (L7738)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L7742)
- structure Rule8PrincipalCaseNotice (L7748)
- def Rule8PrincipalCaseCompliance (L7757)
- def Rule8DefaultConsequence (L7762)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L7766)
- theorem rule8_11_date_sequence_missed_plea_makes_sentence_final (L12682)
**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 6
- structure ActionConsolidation (L1790)
- def MayConsolidateActions (L1796)
- theorem rule11_no_separate_actions_precludes_consolidation (L8403)
- theorem rule11_nonparty_cannot_apply_for_consolidation (L8410)
- theorem rule11_further_procedure_order_requires_consolidation (L8417)
- theorem rule11_single_judgment_requires_consolidation_order (L8425)
### lean/RuleSpecificModels.lean — Rule 12 — intervention
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).
**Declarations:** 19
- structure InterventionApplication (L1802)
- def MayApplyToIntervene (L1807)
- structure Rule12InterventionApplication (L8436)
- def Rule12InterventionEligible (L8444)
- def Rule12CourtMayGrantIntervention (L8449)
- def Rule12LeaveOrderValid (L8452)
- def Rule12AncillaryOrders (L8455)
- def Rule12AncillaryOrdersValid (L8458)
- def Rule12LeaveNormativeForce (L8461)
- def Rule12AncillaryOrdersNormativeForce (L8462)
- theorem rule12_leave_power_is_discretionary (L8464)
- theorem rule12_ancillary_orders_are_discretionary (L8467)
- theorem rule12_leave_order_requires_eligible_application (L8470)
- theorem rule12_ancillary_orders_require_eligible_application (L8476)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L8482)
- theorem rule12_missing_notice_precludes_intervention_eligibility (L8489)
- theorem rule12_ineligible_person_cannot_receive_intervention_leave (L8496)
- theorem rule12_application_outside_proceedings_precludes_eligibility (L8506)
- theorem rule12_ineligible_person_cannot_receive_ancillary_orders (L8513)
**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).
**Declarations:** 39
- structure ThirdPartyNotice (L1814)
- def ValidThirdPartyNotice (L1825)
- structure Rule13ThirdPartyProcedure (L8524)
- def Rule13SubstantiveGround (L8552)
- def Rule13ServiceAndTimingCompliant (L8556)
- def Rule13DefendedThirdPartyCompliant (L8565)
- def Rule13PartyStatusCompliant (L8570)
- def Rule13ExistingPartyNoticeCompliant (L8573)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L8577)
- theorem rule13_after_close_requires_court_leave (L8584)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L8594)
- theorem rule13_registrar_copy_must_exclude_pleadings (L8604)
- theorem rule13_existing_party_copies_must_exclude_pleadings (L8611)
- theorem rule13_defended_notice_requires_immediate_issuer_notification (L8618)
- theorem rule13_no_qualifying_claim_or_issue_precludes_third_party_notice (L8626)
- theorem rule13_third_party_cannot_become_party_without_service (L8636)
- theorem rule13_service_makes_third_party_a_party (L8646)
- structure Rule13StatementRequirements (L24218)
- def Rule13StatementRequirementsCompliant (L24224)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L24231)
- structure Rule13ThirdPartyPleadingRights (L24239)
- def Rule13ThirdPartyPleadingRightsValid (L24247)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L24257)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L24263)
- theorem rule13_contesting_third_party_may_raise_unraised_ground (L24270)
- structure Rule13FurtherPleadingRoleAllocation (L24279)
- def Rule13FurtherPleadingRolesValid (L24287)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L24296)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L24303)
- structure Rule13ExistingPartyThirdPartyNotice (L24310)
- def Rule13ExistingPartyNoticeValid (L24318)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L24325)
- structure Rule13SeparationApplication (L24333)
- def Rule13SeparationApplicationValid (L24342)
- def Rule13SeparationNormativeForce (L24352)
- theorem rule13_separation_power_is_discretionary (L24354)
- theorem rule13_separation_order_requires_application_by_joined_party (L24357)
- theorem rule13_separate_hearing_order_requires_binding_condition (L24365)
- theorem rule13_separation_application_must_be_by_joined_party (L24372)
**Proof boundary:** captures the substantive gateway, Form 7/sheriff service, copies and filing/service deadline, post-close leave, defended-third-party notice and party status. The added models cover Rule 17/18 statement requirements, third-party plea/exception and liability-contest rights, Rule 24 reconvention restriction, Rule 13(7) role allocation, the existing-party no-second-notice route, and the joined party's separation application with the binding-condition constraint. Separation remains discretionary. Rule 13 is still partial: the models are not yet joined into one stateful third-party proceeding and need adversarial timing, pleading-role and separation tests.
### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 5
- inductive LitigantEntity (L1834)
- structure EntityProceeding (L1840)
- def ValidEntityProceeding (L1844)
- structure PartnerParticularsRequest (L1847)
- def ValidPartnerParticularsResponse (L1852)
### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4
- structure AttorneyRepresentationNotice (L1858)
- def ValidAttorneyRepresentationNotice (L1863)
- structure AttorneyWithdrawal (L1868)
- def ValidAttorneyWithdrawal (L1875)
### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 6
- structure ConstitutionalIssueNotice (L1882)
- def ValidConstitutionalIssueNotice (L1889)
- structure AmicusConsentAdmission (L1896)
- def ValidAmicusConsentAdmission (L1903)
- structure AmicusApplicationWithoutConsent (L1908)
- def ValidAmicusApplicationWithoutConsent (L1915)
### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Declarations:** 16
- structure Rule30ApplicationNotice (L1929)
- def ValidRule30ApplicationNotice (L1933)
- structure Rule30HearingOutcome (L1936)
- def ValidRule30HearingOutcome (L1942)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1947)
- structure Rule30OrderCompliance (L1953)
- def ValidRule30OrderCompliance (L1960)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1965)
- structure Rule30ADefaultNotice (L2001)
- def ValidRule30ADefaultNotice (L2011)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L2020)
- theorem rule30A_default_notice_must_be_given_by_another_party_to_the_defaulting_party (L2026)
- inductive Rule30ARelief (L2032)
- structure Rule30AApplicationOutcome (L2038)
- def ValidRule30AApplicationOutcome (L2045)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L2050)
### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 20
- inductive CourtFilingChannel (L2066)
- inductive EJusticeActivity (L2072)
- def eJusticeActivities (L2081)
- theorem rule1b_application_scope_has_six_enumerated_activities (L2090)
- theorem rule1b_application_scope_has_no_duplicate_activities (L2093)
- structure EJusticeCourtContext (L2096)
- def EJusticeAppliesByDefault (L2102)
- def ValidChannelForExistingCase (L2105)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L2115)
- theorem ejustice_legacy_case_may_remain_conventional (L2125)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L2135)
- structure EJusticeLegacyCaseTransition2026 (L2149)
- def ValidEJusticeLegacyCaseTransition2026 (L2154)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L2162)
- structure EJusticeServiceContext (L2173)
- def ValidEJusticeService (L2186)
- theorem registered_user_service_uses_ejustice_unless_exception (L2195)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L2203)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2214)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2225)
### lean/RuleSpecificModels.lean — Rule 49 — leave and reasons requests
**Rule/source references:** [Rule 49(1), supplied Rules transcription](../Uniform-Rules-of-Court.md#L4796-L4845); current amendments are tracked in [the Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md) and [amendment register](../AMENDMENT_REGISTER.md).
**Declarations:** 11
- structure Rule49LeaveApplication2026 (L2235)
- def ValidRule49LeaveApplication2026 (L2249)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2261)
- structure Rule49ReasonsRequest2026 (L2279)
- def ValidRule49ReasonsRequest2026 (L2285)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2292)
- def rule49ReasonsRequestDeadlineSpecification (L2474)
- def rule49ReasonsRequestExpiry (L2478)
- structure Rule49ReasonsRequestDateTimeline (L2482)
- def ValidRule49ReasonsRequestDateTimeline (L2490)
- theorem rule49_reasons_request_deadline_is_ten_court_days (L2529)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Declarations:** 22
- structure Rule30ChallengeTimeline (L2306)
- def ValidRule30ChallengeTimeline (L2314)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2323)
- def rule30CourtDayDeadlineSpecification (L2338)
- def rule30NoticeDeadlineSpecification (L2349)
- def rule30CurePeriodSpecification (L2353)
- def rule30ApplicationWindowSpecification (L2357)
- def rule30NoticeExpiry (L2361)
- def rule30CureExpiry (L2365)
- def rule30ApplicationExpiry (L2369)
- def gregorianDateOnOrBefore (L2374)
- def gregorianDateStrictlyAfter (L2379)
- structure Rule30ChallengeDates (L2384)
- def ValidRule30ChallengeDates (L2393)
- theorem rule30_notice_expiry_uses_ten_court_days (L2411)
- theorem rule30_cure_expiry_counts_ten_court_days (L2415)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2419)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2423)
- theorem rule30_date_timeline_rejects_late_notice (L2432)
- theorem rule30_date_timeline_rejects_application_after_window (L2441)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2450)
- def ruleCourtDayDeadlineSpecification (L2458)
### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 9
- def eJusticeContactUpdateDeadlineSpecification (L2573)
- def eJusticeRejectionNoticeDeadlineSpecification (L2583)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2593)
- def eJusticeContactUpdateExpiry (L2603)
- def eJusticeRejectionNoticeExpiry (L2607)
- def eJusticeCorrectedResubmissionExpiry (L2611)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2616)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2621)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2626)
### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)
**Declarations:** 21
- def isRule6SeasonalExclusionDate (L2636)
- def rule6SeasonalExclusionDatesBetween (L2640)
- def rule6SeasonalExclusionDatesForSearch (L2648)
- def rule6CourtDayDeadlineSpecification (L2655)
- def rule6NoticeToOpposeDeadlineSpecification (L2666)
- def rule6MinimumHearingNoticeSpecification (L2670)
- def rule6AnsweringAffidavitDeadlineSpecification (L2674)
- def rule6SetDownApplicationDeadlineSpecification (L2678)
- def rule6SetDownApplicationExpiry (L2682)
- def rule6ReplyingAffidavitDeadlineSpecification (L2687)
- def rule6SeasonalDeadlineExpiry (L2691)
- def rule6MinimumHearingDate (L2699)
- def rule6NoticeToOpposeExpiry (L2703)
- def rule6AnsweringAffidavitExpiry (L2706)
- def rule6ReplyingAffidavitExpiry (L2711)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2716)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2721)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2725)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2729)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2733)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2737)
### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)
**Declarations:** 28
- def rule17CombinedSummonsPleadingDeadlineSpecification (L2751)
- def rule17CombinedSummonsPleadingExpiry (L2755)
- def isRule26SeasonalExclusionDate (L2760)
- def rule26SeasonalExclusionDatesBetween (L2764)
- def rule26SeasonalExclusionDatesForSearch (L2772)
- def rule26BarNoticeDeadlineSpecification (L2779)
- def rule26BarNoticeExpiry (L2789)
- def rule35DiscoveryDeadlineSpecification (L3044)
- def rule35DiscoveryExpiry (L3048)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L3052)
- def rule35AdditionalDocumentResponseExpiry (L3056)
- def rule43RespondentReplyDeadlineSpecification (L3079)
- def rule43RespondentReplyExpiry (L3083)
- def rule43HearingNoticeLeadTimeSpecification (L3088)
- def rule43HearingNoticeLatestDate (L3092)
- def rule58ClaimParticularsMinimumPeriodSpecification (L3097)
- def rule58ClaimParticularsEarliestDate (L3101)
- def rule58CourtApplicationMinimumPeriodSpecification (L3106)
- def rule58CourtApplicationEarliestDate (L3110)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L3115)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L3119)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L3124)
- theorem rule35_discovery_period_is_20_court_days (L3128)
- theorem rule35_additional_document_response_is_10_court_days (L3132)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L3136)
- theorem rule43_hearing_requires_10_court_days_notice (L3140)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L3144)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L3148)
### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
**Declarations:** 54
- def rule28ObjectionDeadlineSpecification (L3157)
- def rule28ObjectionExpiry (L3161)
- def rule28LeaveApplicationDeadlineSpecification (L3165)
- def rule28LeaveApplicationExpiry (L3169)
- def rule28UnopposedAmendmentDeadlineSpecification (L3174)
- def rule28UnopposedAmendmentExpiry (L3178)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L3187)
- def rule28CourtAuthorisedAmendmentExpiry (L3191)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L3196)
- def rule28ConsequentialAdjustmentExpiry (L3200)
- def rule29TrialSetDownNoticeDeadlineSpecification (L3205)
- def rule29TrialSetDownNoticeExpiry (L3209)
- def rule34OfferAcceptanceDeadlineSpecification (L3214)
- def rule34OfferAcceptanceExpiry (L3218)
- def rule34PerformanceDeadlineSpecification (L3223)
- def rule34PerformanceExpiry (L3227)
- def rule34JudgmentApplicationNoticeSpecification (L3232)
- def rule34JudgmentApplicationEarliestDate (L3236)
- def rule37DiscoveryAfterTrialNoticeSpecification (L3241)
- def rule37DiscoveryAfterTrialNoticeExpiry (L3245)
- def rule37PlaintiffPretrialNoticeSpecification (L3250)
- def rule37PlaintiffPretrialNoticeExpiry (L3254)
- def rule37DefendantFallbackPretrialNoticeSpecification (L3259)
- def rule37DefendantFallbackPretrialNoticeExpiry (L3263)
- def rule37ConferenceLatestDateSpecification (L3268)
- def rule37ConferenceLatestDate (L3272)
- def rule37PretrialDocumentsLatestDateSpecification (L3277)
- def rule37PretrialDocumentsLatestDate (L3281)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L3295)
- def rule38WitnessDocumentLodgementExpiry (L3299)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L3304)
- def rule38NoticeOfDocumentAvailabilityExpiry (L3308)
- def rule38ThingLocationResponseDeadlineSpecification (L3313)
- def rule38ThingLocationResponseExpiry (L3317)
- def rule38ThingInspectionNoticeDeadlineSpecification (L3322)
- def rule38ThingInspectionNoticeExpiry (L3326)
- theorem rule28_objection_period_is_10_court_days (L3331)
- theorem rule28_leave_application_period_is_10_court_days (L3335)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L3339)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L3343)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L3347)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L3351)
- theorem rule34_offer_acceptance_period_is_15_court_days (L3355)
- theorem rule34_performance_period_is_10_court_days (L3359)
- theorem rule34_judgment_application_requires_5_court_days_notice (L3363)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L3367)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L3371)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L3375)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L3379)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L3383)
- theorem rule38_document_lodgement_period_is_10_court_days (L3387)
- theorem rule38_document_availability_notice_is_5_court_days (L3391)
- theorem rule38_thing_location_response_is_10_court_days (L3395)
- theorem rule38_thing_inspection_notice_is_5_court_days (L3399)
### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
**Declarations:** 24
- def rule47SecurityFurnishingDeadlineSpecification (L3405)
- def rule47SecurityFurnishingExpiry (L3409)
- def rule48TaxationReviewNoticeDeadlineSpecification (L3414)
- def rule48TaxationReviewNoticeExpiry (L3418)
- def rule48StatedCaseSupplyDeadlineSpecification (L3423)
- def rule48StatedCaseSupplyExpiry (L3427)
- def rule48PartySubmissionsDeadlineSpecification (L3432)
- def rule48PartySubmissionsExpiry (L3436)
- def rule48TaxingMasterReportDeadlineSpecification (L3441)
- def rule48TaxingMasterReportExpiry (L3445)
- def rule48FurtherSubmissionsDeadlineSpecification (L3450)
- def rule48FurtherSubmissionsExpiry (L3454)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L3459)
- def rule49ACriminalAppealNoticeExpiry (L3463)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L3468)
- def rule51CriminalAppealHearingNoticeLatestDate (L3472)
- theorem rule47_security_must_be_furnished_within_10_court_days (L3477)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L3481)
- theorem rule48_stated_case_supply_period_is_20_court_days (L3485)
- theorem rule48_party_submissions_period_is_15_court_days (L3489)
- theorem rule48_taxing_master_report_period_is_20_court_days (L3493)
- theorem rule48_further_submissions_period_is_10_court_days (L3497)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L3501)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L3505)
### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)
**Declarations:** 36
- def rule46ReservePriceStipulationDeadlineSpecification (L3515)
- def rule46ReservePriceStipulationExpiry (L3519)
- def rule46SaleAfterAttachmentMinimumSpecification (L3524)
- def rule46SaleEarliestDate (L3528)
- def rule46SalePublicationEarliestLeadTimeSpecification (L3533)
- def rule46SalePublicationLatestLeadTimeSpecification (L3537)
- def rule46SalePublicationEarliestDate (L3541)
- def rule46SalePublicationLatestDate (L3546)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L3551)
- def rule46SheriffNoticeToCreditorsLatestDate (L3555)
- def rule46ConditionsPreparationLeadTimeSpecification (L3560)
- def rule46ConditionsPreparationLatestDate (L3564)
- def rule46FurtherConditionsLeadTimeSpecification (L3569)
- def rule46FurtherConditionsLatestDate (L3573)
- def rule46ConditionsSettlementLeadTimeSpecification (L3578)
- def rule46ConditionsSettlementLatestDate (L3582)
- def rule46ConditionsInspectionLeadTimeSpecification (L3587)
- def rule46ConditionsInspectionStartDate (L3591)
- def rule46ConditionsServiceLeadTimeSpecification (L3596)
- def rule46ConditionsServiceLatestDate (L3600)
- def rule46ConditionsModificationLeadTimeSpecification (L3605)
- def rule46ConditionsModificationLatestDate (L3609)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3614)
- def rule46ModificationApplicationNoticeExpiry (L3624)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3629)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3633)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3637)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3641)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3645)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3649)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3653)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3657)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3661)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3665)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3669)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3673)
### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
**Declarations:** 120
- def rule36MedicalExaminationLeadTimeSpecification (L3680)
- def rule36MedicalExaminationEarliestDate (L3684)
- def rule36ExaminationObjectionDeadlineSpecification (L3689)
- def rule36ExaminationObjectionExpiry (L3693)
- def rule36MedicalRecordsDeadlineSpecification (L3699)
- def rule36MedicalRecordsExpiry (L3703)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3708)
- def rule36ReportExistenceNoticeExpiry (L3712)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3717)
- def rule36PlaintiffExpertNoticeExpiry (L3721)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3726)
- def rule36DefendantExpertNoticeExpiry (L3730)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3735)
- def rule36PlaintiffExpertSummaryExpiry (L3739)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3744)
- def rule36DefendantExpertSummaryExpiry (L3748)
- def rule36JointExpertMinuteDeadlineSpecification (L3753)
- def rule36JointExpertMinuteExpiry (L3757)
- def rule36PlanNoticeDeadlineSpecification (L3762)
- def rule36PlanNoticeExpiry (L3766)
- def rule36PlanAdmissionDeadlineSpecification (L3771)
- def rule36PlanAdmissionExpiry (L3775)
- def rule41AMediationCompletionDeadlineSpecification (L3780)
- def rule41AMediationCompletionExpiry (L3784)
- def rule41AMediationJointMinuteDeadlineSpecification (L3789)
- def rule41AMediationJointMinuteExpiry (L3793)
- def rule41AExtensionNoticeDeadlineSpecification (L3798)
- def rule41AExtensionNoticeExpiry (L3802)
- def rule45MovableSaleMinimumPeriodSpecification (L3807)
- def rule45MovableSaleEarliestDate (L3811)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3816)
- def rule45SheriffSaleNoticeLatestDate (L3820)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3825)
- def rule45SheriffSecondSaleNoticeLatestDate (L3829)
- def rule46ARespondentOppositionDeadlineSpecification (L3834)
- def rule46ARespondentOppositionExpiry (L3838)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3843)
- def rule46AEarliestHearingDate (L3847)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3853)
- def rule57CuratorAndMasterNoticeLatestDate (L3857)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3862)
- def rule68SheriffAccountTaxationRequestExpiry (L3866)
- def rule70TaxationInspectionPeriodSpecification (L3871)
- def rule70TaxationInspectionPeriodExpiry (L3875)
- def rule70TaxationObjectionDeadlineSpecification (L3883)
- def rule70TaxationObjectionExpiry (L3887)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3895)
- def rule70TaxationHearingNoticeLatestDate (L3899)
- structure Rule70TaxationDateContext (L3904)
- def rule70TaxationDatePermitted (L3912)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3918)
- theorem rule36_exam_objection_period_is_5_court_days (L3922)
- theorem rule36_medical_records_period_is_10_court_days (L3926)
- theorem rule36_report_notice_period_is_5_court_days (L3930)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3934)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3938)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3942)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3946)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3950)
- theorem rule36_plan_notice_period_is_60_court_days (L3954)
- theorem rule36_plan_admission_period_is_10_court_days (L3958)
- theorem rule41a_mediation_period_is_30_court_days (L3962)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3966)
- theorem rule41a_extension_notice_period_is_5_court_days (L3970)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L4005)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L4009)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L4013)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L4017)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L4021)
- theorem rule57_curator_and_master_notice_is_15_court_days (L4025)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L4029)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L4033)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L4037)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L4041)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L4045)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L4053)
- def rule36ExaminationReportDeadlineSpecification (L4081)
- def rule36ExaminationReportExpiry (L4091)
- def rule37BSetDownDeadlineSpecification (L4096)
- def rule37BSetDownExpiry (L4106)
- def rule37BRegistrarNoticeDeadlineSpecification (L4111)
- def rule37BRegistrarNoticeExpiry (L4121)
- theorem gregorian_month_addition_clamps_end_of_short_month (L4126)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L4130)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L4134)
- theorem rule36_examination_report_period_is_two_calendar_months (L4138)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L4142)
- theorem rule37b_registrar_notice_period_is_30_court_days (L4146)
- def rule49AppellantSetDownDeadlineSpecification (L4171)
- def rule49RespondentSetDownDeadlineSpecification (L4175)
- def rule49AppellantSetDownExpiry (L4179)
- def rule49RespondentSetDownExpiry (L4184)
- structure Rule49SetDownDateTimeline (L4190)
- def ValidRule49SetDownDateTimeline (L4197)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L4213)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L4217)
- theorem rule49_appellant_may_set_down_on_day_sixty (L4221)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L4228)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L4235)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L4242)
- def rule49HearingNoticeLeadTimeSpecification (L4253)
- def rule49AppellantHeadsLeadTimeSpecification (L4257)
- def rule49RespondentHeadsLeadTimeSpecification (L4261)
- def rule49HearingNoticeLatestDate (L4265)
- def rule49AppellantHeadsLatestDate (L4270)
- def rule49RespondentHeadsLatestDate (L4275)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L4280)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L4284)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L4288)
- def rule49LeaveApplicationDeadlineSpecification (L4292)
- def rule49LeaveExpiryFromOrder (L4296)
- def rule49LeaveExpiryFromReasons (L4300)
- structure Rule49LeaveApplicationDates (L4304)
- def ValidRule49LeaveApplicationDates (L4312)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L4334)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L4338)
- theorem rule49_leave_application_valid_on_order_deadline (L4342)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L4350)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L4358)
- theorem rule49_leave_application_requires_granted_extension_deadline (L4366)
### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 13
- structure EJusticeDocumentUpload2026 (L4382)
- def ValidEJusticeDocumentUpload2026 (L4402)
- structure EJusticeHyperlinkUse (L4422)
- def ValidEJusticeHyperlinkUse (L4429)
- structure EJusticeTechnicalFailure (L4435)
- def ValidEJusticeTechnicalFailure (L4442)
- structure EJusticeFilingReceipt (L4447)
- def ValidEJusticeFilingReceipt (L4454)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L4460)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L4467)
- structure EJusticeRejectedDocument (L4474)
- def ValidEJusticeRejectedDocument (L4481)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L4487)
### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)
**Declarations:** 48
- structure Rule49SetDown2026 (L4501)
- def ValidRule49SetDown2026 (L4509)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L4520)
- theorem rule49_appellant_setdown_application_within_60_days (L4526)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L4532)
- structure Rule49AppealRecord2026 (L4540)
- def ValidRule49AppealRecord2026 (L4555)
- structure Rule49AppealHeads2026 (L4567)
- def ValidRule49AppealHeads2026 (L4579)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L4588)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L4595)
- structure Rule49LeaveApplicationSetDown2026 (L4605)
- def ValidRule49LeaveApplicationSetDown2026 (L4613)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L4654)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L4668)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L4686)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L4695)
- structure Rule49RegistrarSetDown2026 (L4707)
- def ValidRule49RegistrarSetDown2026 (L4713)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4719)
- structure Rule49LapseConfirmation2026 (L4728)
- def ValidRule49LapseConfirmation2026 (L4733)
- theorem rule49_confirmation_application_requires_lapse (L4741)
- structure Rule49Reinstatement2026 (L4747)
- def ValidRule49Reinstatement2026 (L4753)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4760)
- inductive Rule49IntellectualPropertyAppealAct (L4772)
- inductive Rule49IntellectualPropertyAgentType (L4777)
- structure Rule49IntellectualPropertyAgentService (L4782)
- def ValidRule49IntellectualPropertyAgentService (L4788)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4798)
- structure Rule49StatutoryAppealScope2026 (L4809)
- def ValidRule49StatutoryAppealScope2026 (L4816)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4825)
- structure Rule49UrgentAppealDirection2026 (L4833)
- def ValidRule49UrgentAppealDirection2026 (L4839)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4846)
- structure Rule49SpecialCaseAppeal2026 (L4860)
- def ValidRule49SpecialCaseAppeal2026 (L4868)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4877)
- theorem rule49_court_may_require_whole_record_in_special_case (L4886)
- structure Rule49RecordOmissionAgreement2026 (L4895)
- def ValidRule49RecordOmissionAgreement2026 (L4905)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4917)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4927)
- theorem rule49_court_may_require_whole_record_after_omissions (L4934)
- structure Rule49RespondentCrossAppealSetDown2026 (L35809)
- def ValidRule49RespondentCrossAppealSetDown2026 (L35815)
### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4
- structure EJusticeRegisteredUserDuties (L4946)
- def ValidEJusticeRegisteredUserDuties (L4953)
- structure EJusticeServiceDeskAssistance (L4960)
- def ValidEJusticeServiceDeskAssistance (L4970)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)
**Declarations:** 12
- inductive Rule4AServiceMethod2026 (L4985)
- structure Rule4ASubsequentService2026 (L4992)
- def ValidRule4ASubsequentService2026 (L5003)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L5014)
- structure Rule6UrgentOrderReconsideration2026 (L5035)
- def ValidRule6UrgentOrderReconsideration2026 (L5044)
- theorem rule6_urgent_reconsideration_is_not_automatic (L5050)
- structure Rule37DocumentPreparationAllocation2026 (L5059)
- def ValidRule37DocumentPreparationAllocation2026 (L5065)
- inductive Rule37AConferenceMethod2026 (L5072)
- structure Rule37ACaseManagementConference2026 (L5077)
- def ValidRule37ACaseManagementConference2026 (L5089)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)
**Declarations:** 55
- structure Rule49ACriminalAppealNotice2026 (L5107)
- def ValidRule49ACriminalAppealNotice2026 (L5117)
- structure Rule49ACriminalRecord2026 (L5129)
- def ValidRule49ACriminalRecord2026 (L5152)
- structure Rule50AppealSetDown2026 (L5371)
- def ValidRule50AppealSetDown2026 (L5388)
- theorem rule50_appellant_setdown_application_within_40_days (L5411)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L5419)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L5429)
- def rule50AppellantSetDownDeadlineSpecification (L5439)
- def rule50RespondentSetDownDeadlineSpecification (L5443)
- def rule50AppellantSetDownExpiry (L5447)
- def rule50RespondentSetDownExpiry (L5451)
- structure Rule50SetDownDateTimeline (L5455)
- def ValidRule50SetDownDateTimeline (L5465)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L5484)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L5488)
- theorem rule50_appellant_may_apply_on_day_forty (L5492)
- theorem rule50_appellant_cannot_apply_after_day_forty (L5502)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L5512)
- theorem rule50_respondent_may_apply_on_day_forty_one (L5522)
- theorem rule50_respondent_may_apply_on_day_sixty (L5532)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L5542)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L5552)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L5556)
- inductive Rule51ServiceChannel2026 (L5560)
- structure Rule51NoticeService2026 (L5567)
- def ValidRule51NoticeService2026 (L5577)
- structure Rule51IncarceratedAppellantNotice2026 (L5586)
- def ValidRule51IncarceratedAppellantNotice2026 (L5593)
- structure Rule52ReservedQuestionRecord2026 (L5602)
- def ValidRule52ReservedQuestionRecord2026 (L5616)
- structure Rule53ReviewRecordAccess2026 (L5644)
- def ValidRule53ReviewRecordAccess2026 (L5669)
- def rule53RecordDispatchDeadlineSpecification (L5898)
- def rule53RecordDispatchExpiry (L5902)
- structure Rule53RecordDispatchDates (L5906)
- def ValidRule53RecordDispatchDates (L5913)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L5921)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5925)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5932)
- structure Rule62CourtFileAndBundle2026 (L6220)
- def ValidRule62CourtFileAndBundle2026 (L6242)
- def rule62CourtFileAndBundle2026Fixture (L6268)
- structure EJusticeTrialExhibit2026 (L6361)
- def ValidEJusticeTrialExhibit2026 (L6368)
- structure EJusticeSystemScope2026 (L6376)
- def ValidEJusticeSystemScope2026 (L6385)
- structure EJusticeRegisteredUserReceipt2026 (L6391)
- def ValidEJusticeRegisteredUserReceipt2026 (L6401)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L6412)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L6419)
- theorem ejustice_registered_email_service_is_deemed_service (L6425)
- structure EJusticeAdjudication2026 (L6433)
- def ValidEJusticeAdjudication2026 (L6438)
### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)
**Declarations:** 28
- structure Rule49AppealSecurityApplication2026 (L6447)
- def ValidRule49AppealSecurityApplication2026 (L6454)
- theorem rule49_security_requires_good_cause_application (L6464)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L6472)
- inductive Rule54IndictmentIssuer2026 (L6481)
- inductive Rule54NoticeAndDeliveryActor2026 (L6491)
- structure Rule54IndictmentProcess2026 (L6497)
- def ValidRule54IndictmentProcess2026 (L6511)
- def rule54IndictmentProcessFixture (L6530)
- theorem rule54_indictment_workflow_requires_writ_notice_delivery_and_copies (L6544)
- inductive Rule54SubpoenaIssuer2026 (L6557)
- inductive Rule54SubpoenaServiceMethod2026 (L6563)
- inductive Rule54AgreedCopyTransmission2026 (L6571)
- structure Rule54CriminalSubpoena2026 (L6580)
- def Rule54ServiceMethodConditions2026 (L6613)
- def ValidRule54CriminalSubpoena2026 (L6623)
- theorem rule54_substituted_service_requires_qualified_recipient (L6653)
- theorem rule54_affixing_requires_closed_premises (L6664)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L6676)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L6687)
- structure Rule54ChangeOfTrialPlace2026 (L6698)
- def ValidRule54ChangeOfTrialPlace2026 (L6705)
- def rule54ChangeOfTrialPlaceDeclinedFixture (L6713)
- theorem rule54_change_of_trial_place_application_requires_notice_and_authorised_applicant (L6720)
- structure Rule54CommittedForSentence2026 (L6731)
- def ValidRule54CommittedForSentence2026 (L6736)
- structure Rule54UnpaidContemptFineWarrant2026 (L6741)
- def ValidRule54UnpaidContemptFineWarrant2026 (L6748)
### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504
**Declarations:** 2
- structure ClassActionDefinition2025 (L6761)
- def ValidClassActionDefinition2025 (L6768)
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
**Declarations:** 4
- structure Rule41AMediationElectionNotice2025 (L6781)
- def ValidRule41AMediationElectionNotice2025 (L6798)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L30688)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L30698)
### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.
**Declarations:** 7
- structure Rule8RestitutionSecurityDemand (L1686)
- def ValidRule8RestitutionSecurityDemand (L1692)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1698)
- structure Rule8PrincipalCaseGateway (L1705)
- def MayEnterRule8PrincipalCase (L1712)
- theorem rule8_principal_case_requires_payment_or_security_default (L1717)
- theorem rule8_security_default_is_not_inferred_without_demand (L1724)
### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3
- structure Rule8IssuanceAndDocuments (L1430)
- def ValidRule8IssuanceAndDocuments (L1437)
- theorem rule8_3_requires_all_foundation_documents_served (L1443)
### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3
- structure Rule8PlaintiffSetDown (L1449)
- def ValidRule8PlaintiffSetDown (L1453)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1456)
### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3
- structure Rule8DefendantResponse (L1462)
- def ValidRule8DefendantResponse (L1469)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1476)
### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4
- structure Rule8PrincipalCasePleadingSequence (L1526)
- def ValidRule8PrincipalCasePleadingSequence (L1540)
- theorem rule8_11_timely_notice_deems_combined_summons (L1556)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1565)
### lean/RuleSpecificModels.lean — Rule 8(6) — admission and judgment
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4
- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1594)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1601)
- def Rule8AdmissionJudgmentNormativeForce (L1607)
- theorem rule8_6_judgment_power_is_discretionary (L1609)
### lean/RuleSpecificModels.lean — Rule 8(8) — refusal discretion
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4
- def Rule8RefusalPleaOrderNormativeForce (L1656)
- def Rule8RefusalCostsOrderNormativeForce (L1657)
- theorem rule8_8_plea_order_power_is_discretionary (L1659)
- theorem rule8_8_costs_order_power_is_discretionary (L1662)
### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.
**Declarations:** 7
- structure Rule8OralEvidenceDiscretion (L1624)
- def MayHearRule8OralEvidence (L1628)
- def Rule8OralEvidenceNormativeForce (L1631)
- theorem rule8_oral_evidence_power_is_discretionary (L1633)
- theorem rule8_oral_evidence_requires_relevant_issue (L1636)
- def rule53ReviewProcedureFixture (L41551)
- def rule57APOCAApplicationFixture (L41706)
### Rules 53 and 57A — regression fixtures
**Rule/source references:** [Rule 53 current overlay and procedure](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 57A supplied text](../Uniform-Rules-of-Court.md).
**Declarations:** 0
### lean/RuleSpecificModels.lean — Rule 57 — curatorship, final hearings, attendance, orders and release
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
**Declarations:** 18
- structure Rule57HearingDispensation (L21500)
- def Rule57HearingDispensationCompliant (L21508)
- structure Rule57FinalHearingSetDown (L21517)
- def Rule57FinalHearingSetDownCompliant (L21527)
- structure Rule57HearingAttendance (L21538)
- def Rule57HearingAttendanceCompliant (L21546)
- structure Rule57FinalOrder (L21558)
- def Rule57FinalOrderCompliant (L21572)
- structure Rule57SeparateCuratorAppointments (L21586)
- def Rule57SeparateCuratorAppointmentsCompliant (L21591)
- structure Rule57ReleaseNoticeAndMasterReport (L21599)
- def Rule57ReleaseNoticeAndMasterReportCompliant (L21609)
- def rule57HearingDispensationFixture (L41778)
- def rule57FinalHearingSetDownFixture (L41811)
- def rule57HearingAttendanceFixture (L41862)
- def rule57FinalOrderFixture (L41895)
- def rule57SeparateCuratorAppointmentsFixture (L41935)
- def rule57ReleaseNoticeAndMasterReportFixture (L41969)


**Additional Rule 57 candidate/qualification declarations:** 12
- structure Rule57SuggestedCuratorCandidate (L21269)
- def Rule57SuggestedCuratorCandidateCompliant (L21274)
- structure Rule57ProposedCuratorCandidates (L21280)
- def Rule57ProposedCuratorCandidatesCompliant (L21287)
- def Rule57InitialApplicationWithCandidatesCompliant (L21297)
- theorem rule57_initial_application_requires_ad_litem_candidate_particulars (L21303)
- theorem rule57_person_or_property_candidate_particulars_follow_the_relief_sought (L21310)
- def rule57SuggestedCuratorValidFixture (L21319)
- def rule57ProposedCuratorCandidatesValidFixture (L21324)
- structure Rule57CuratorProfessionalQualification (L21387)
- def Rule57CuratorProfessionalQualificationCompliant (L21393)
- theorem rule57_curator_ad_litem_profession_follows_practicability (L21401)

**Additional proof boundary:** relief-specific curator candidate details are now represented, and professional qualification for curator ad litem is tied to practicability rather than stated as an absolute prerequisite. The wider Rule 57 clause and source audit remains Partial.


### lean/RuleSpecificModels.lean — Rule 68A — calendar and tariff integration

**Rule/source references:** [Rule 68A](../Uniform-Rules-of-Court.md#rule-68a) and Rule 1 court-day definition in [Uniform-Rules-of-Court.md](../Uniform-Rules-of-Court.md).

- def Rule68ATravelAbsenceAllowanceHours (L27668)

### lean/RuleSpecificModels.lean — Rule 69 — calendar and tariff integration

**Rule/source references:** [Rule 69](../Uniform-Rules-of-Court.md#rule-69) and Rule 1 court-day definition in [Uniform-Rules-of-Court.md](../Uniform-Rules-of-Court.md).

- structure Rule69ReservationDateTimeline (L27782)
- def Rule69ReservationCourtDays (L27787)
- def Rule69ReservationDateConsistent (L27799)
- def Rule69CourtDayReservationFeeCompliant (L27804)
- theorem rule69_reservation_claim_uses_rule1_court_day_difference (L27810)
- def Rule69TariffApplicationCompliant (L27848)
- theorem rule69_multiple_practitioners_require_a_claimed_scale_fee (L27857)
- def Rule67A69SelectedScaleCompliant (L28030)
- theorem rule67a69_additional_practitioner_fee_must_use_the_ordered_scale (L28043)
### lean/CivilActionSequenceModels.lean — Rule 19 — notice of intention to defend
**Rule/source references:** [Rule 19, source line 1721](../Uniform-Rules-of-Court.md#L1721); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 6
- structure NoticeToDefend (L15)
- def ValidNoticeToDefend (L26)
- theorem ordinary_notice_to_defend_minimum (L33)
- theorem state_notice_to_defend_has_extended_period_or_authorisation (L41)
- def NoticeWaivesObjection (L50)
- theorem notice_to_defend_does_not_itself_waive_objection (L52)
### lean/CivilActionSequenceModels.lean — Rule 20 — declaration
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)
**Declarations:** 3
- structure DeclarationRequirement (L68)
- def ValidDeclaration (L80)
- theorem declaration_contents_follow_when_delivered (L90)
### lean/CivilActionSequenceModels.lean — Rule 21 — further particulars
**Rule/source references:** [Rule 21, source transcription lines 1801–1830](../Uniform-Rules-of-Court.md#L1801-L1830).
**Declarations:** 10
- abbrev FurtherParticularsRequest (L115)
- def LegacyRule21SignatureCompliant (L117)
- theorem legacy_rule21_signature_model_is_canonical (L121)
- def Rule21CourtRemedyAvailable (L125)
- def LegacyRule21CourtOrderCompliant (L129)
- def LegacyRule21CostsReviewCompliant (L133)
- def LegacyRule21WastedCostsOrderCompliant (L137)
- def LegacyRule21WastedCostsNormativeForce (L141)
- def ValidFurtherParticularsRequest (L144)
- theorem further_particulars_are_confined_to_necessity (L148)

### lean/CivilActionSequenceModels.lean — Rule 22 — plea
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
**Declarations:** 4
- structure PleaContent (L171)
- def ValidPleaContent (L177)
- def DeemedAdmitted (L185)
- theorem unaddressed_allegation_is_deemed_admitted (L188)
### lean/CivilActionSequenceModels.lean — Rule 23 — exceptions and striking out
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
**Declarations:** 4
- structure VaguePleadingException (L195)
- def ValidVaguePleadingException (L202)
- structure ExceptionGround (L209)
- def IsRule23ExceptionGround (L213)
### lean/CivilActionSequenceModels.lean — Rule 24 — claim in reconvention
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
**Declarations:** 4
- structure Reconvention (L218)
- def ValidReconvention (L225)
- structure ThirdPartyReconvention (L230)
- def ValidThirdPartyReconvention (L234)
### lean/CivilActionSequenceModels.lean — Rule 25 — replication and subsequent pleadings
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
**Declarations:** 3
- structure ReplicationTiming (L239)
- def ValidReplicationTiming (L246)
- theorem replication_deadline_is_fifteen_days (L252)
### lean/CivilActionSequenceModels.lean — Rule 26 — barring
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
**Declarations:** 3
- structure PleadingDefault (L260)
- def IsBarredUnderRule26 (L269)
- theorem rule26_notice_default_requires_five_days (L275)
### lean/CivilActionSequenceModels.lean — Rule 27 — extension, abridgement and condonation
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
**Declarations:** 3
- structure Rule27Relief (L286)
- def CourtMayGrantRule27Relief (L292)
- def Rule27ReliefGranted (L296)
### lean/CivilActionSequenceModels.lean — Rule 28 — amendment
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
**Declarations:** 4
- structure ProposedAmendment (L301)
- def UnopposedAmendmentMayBeEffected (L310)
- def OpposedAmendmentMaySeekLeave (L314)
- def CourtAuthorisedAmendmentTimely (L318)
### lean/CivilActionSequenceModels.lean — Rule 29 — close of pleadings and trial set-down
**Rule/source references:** [Rule 29, source line 2050](../Uniform-Rules-of-Court.md#L2050)
**Declarations:** 4
- inductive PleadingsClosureGround (L324)
- structure TrialSetDownNotice (L331)
- def ValidTrialSetDownNotice (L337)
- theorem trial_date_notice_due_within_ten_days (L342)
### lean/CivilActionSequenceModels.lean — Rule 31 — confession and default judgment
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)
**Declarations:** 22
- structure NonLiquidatedDefaultJudgment (L350)
- def MaySeekNonLiquidatedDefaultJudgment (L356)
- structure RescissionForGoodCause (L362)
- def MayApplyForRule31Rescission (L368)
- structure Rule31Confession (L657)
- def ValidRule31Confession (L665)
- theorem rule31_confession_requires_independent_witness_or_affidavit (L673)
- structure Rule31HearingSetDown (L679)
- def ValidRule31HearingSetDown (L688)
- theorem rule31_nonliquidated_default_requires_evidence (L695)
- inductive Rule31RegistrarDisposition (L699)
- structure Rule31RegistrarApplication (L708)
- def ValidRule31RegistrarApplication (L716)
- def Rule31RegistrarMustReferToCourt (L721)
- theorem rule31_residential_execution_must_be_referred (L724)
- structure Rule31RegistrarReconsideration (L729)
- def ValidRule31RegistrarReconsideration (L734)
- structure Rule31ConsentRescission (L739)
- def MaySeekRule31ConsentRescission (L744)
- structure Rule31PaidRescission (L748)
- def MaySeekRule31PaidRescission (L759)
- theorem rule31_paid_rescission_requires_full_payment_and_proof (L767)
### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)
**Declarations:** 31
- inductive SummaryJudgmentClaim (L373)
- structure SummaryJudgmentApplication (L380)
- def MayApplyForSummaryJudgment (L386)
- structure Rule32PlaintiffAffidavit (L389)
- def ValidRule32PlaintiffAffidavit (L398)
- theorem rule32_affidavit_must_verify_cause_and_amount (L403)
- structure Rule32LiquidDocumentSetDown (L407)
- def ValidRule32LiquidDocumentSetDown (L413)
- theorem rule32_liquid_document_requires_copy_and_fifteen_days (L417)
- structure Rule32DefendantSecurity (L424)
- def ValidRule32Security (L428)
- structure Rule32BonaFideDefenceEvidence (L431)
- def ValidRule32DefenceAffidavit (L439)
- theorem rule32_defence_affidavit_requires_five_days_and_full_disclosure (L444)
- structure Rule32OralDefenceEvidence (L451)
- def ValidRule32OralDefenceEvidence (L458)
- def Rule32DefendantHasShownEntitlementToDefend (L463)
- theorem rule32_valid_security_is_defence_route (L470)
- structure Rule32EvidenceLimits (L476)
- def ValidRule32EvidenceLimits (L481)
- def Rule32CourtMayQuestionOralWitness (L484)
- inductive Rule32Disposition (L487)
- structure Rule32PartialClaimDisposition (L495)
- def ValidRule32PartialClaimDisposition (L501)
- structure Rule32LeaveTerms (L572)
- def ValidRule32LeaveTerms (L579)
- inductive Rule32CostOrder (L583)
- structure Rule32Costs (L590)
- def Rule32PlaintiffAbuseCostGround (L598)
- def Rule32PlaintiffPostTrialCostGround (L601)
- inductive Rule32Subrule8AStatus (L651)
### lean/TrialAndRemedialModels.lean — Rule 33 — special cases and separation of issues
**Rule/source references:** [Rule 33, source line 2354](../Uniform-Rules-of-Court.md#L2354)
**Declarations:** 23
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
- structure Rule33SeparateIssueOrder (L101)
- def Rule33CourtMayOrderSeparateIssue (L110)
- def Rule33CourtMustOrderSeparateIssueOnApplication (L116)
- def Rule33StayRequiresSeparateCourtDirection (L122)
- structure Rule33PostDecisionDirections (L125)
- def Rule33PostDecisionPowersAvailable (L130)
- structure Rule33AgreedFactsPointOfLaw (L136)
- def Rule33MayGiveJudgmentWithoutEvidence (L141)
**Proof boundary:** special-case hearing references and factual/legal inferences are optional powers. If exercised, necessary documents must be annexed and any inference is treated as if the facts and documents were proved at trial; annexure alone does not compel either power.
### lean/TrialAndRemedialModels.lean — Rule 34 — offers and tenders
**Rule/source references:** [Rule 34, source line 2398](../Uniform-Rules-of-Court.md#L2398); Rule 34(8) 2023 address amendment is identified in the source text.
**Declarations:** 36
- structure SettlementOffer (L149)
- def ValidSettlementOffer (L158)
- def ValidOfferAcceptance (L163)
- structure AcceptedOfferDefault (L166)
- def MayApplyForJudgmentOnAcceptedOffer (L170)
- def WithoutPrejudiceOfferProtectedBeforeJudgment (L174)
- inductive Rule34OfferCharacter (L179)
- structure Rule34MoneyOffer (L184)
- def ValidRule34MoneyOffer (L191)
- structure Rule34ActTender (L195)
- def ValidRule34ActTender (L203)
- structure Rule34ContributionOffer (L209)
- def ValidRule34ContributionOffer (L216)
- structure Rule34MultipleDefendantOrThirdPartyOffer (L221)
- def ValidRule34MultipleDefendantOrThirdPartyOffer (L227)
- structure Rule34OfferNotice (L233)
- def ValidRule34OfferNotice (L241)
- def Rule34CostsOnlySetDownAvailable (L248)
- structure Rule34Acceptance (L251)
- def ValidRule34Acceptance (L258)
- structure Rule34RegistrarHandover (L264)
- def ValidRule34RegistrarHandover (L269)
- structure Rule34AcceptedOfferDefault (L274)
- def MaySeekRule34JudgmentOnDefault (L282)
- structure Rule34AlternativeNoticeAddress (L288)
- def ValidRule34AlternativeNoticeAddress (L295)
- structure Rule34CostsApplication (L302)
- def MayApplyForRule34Costs (L308)
- structure Rule34WithoutPrejudiceProtection (L312)
- def ValidRule34WithoutPrejudiceProtection (L318)
- def Rule34PostJudgmentDisclosureForCosts (L324)
- structure Rule34CostsReconsideration (L328)
- def ValidRule34CostsReconsideration (L335)
- structure Rule34ImproperDisclosure (L341)
- def Rule34ImproperDisclosureCostConsequence (L346)
- inductive Rule34ExtendedApplication (L351)
### lean/TrialAndRemedialModels.lean — Rule 34A — interim payments
**Rule/source references:** [Rule 34A, source line 2491](../Uniform-Rules-of-Court.md#L2491)
**Declarations:** 3
- structure InterimPaymentApplication (L492)
- def InterimPaymentThreshold (L505)
- def InterimPaymentMayBeOrdered (L513)
### lean/TrialAndRemedialModels.lean — Rule 37 — pre-trial direction amendment
**Rule/source references:** [Rule 37(11), source transcription line 3010](../Uniform-Rules-of-Court.md#L3010).
**Declarations:** 3
- structure Rule37PreTrialDirectionAmendment (L3802)
- def Rule37CourtMayAmendPreTrialDirection (L3806)
- def ValidRule37PreTrialDirectionAmendment (L3810)
**Proof boundary:** represents the court's power to amend a direction made under Rule 37 before commencement of trial. It does not invent a separate deadline for the amendment itself.
### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)
**Declarations:** 11
- structure AdministrativeArchiving (L525)
- def Rule37BArchivingTrigger (L532)
- def RegistrarMayArchive (L537)
- structure ArchivingExtension (L540)
- def ValidArchivingExtension (L546)
- structure Rule37BArchiveTrigger (L553)
- def ValidRule37BArchiveTrigger (L565)
- structure Rule37BExtensionApplication (L580)
- def ValidRule37BExtensionApplication (L587)
- structure Rule37BExtensionOrder (L595)
- def ValidRule37BExtensionOrder (L605)
### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).
**Declarations:** 5
- structure RefereeReferral (L1181)
- def ValidRefereeReferral (L1202)
- structure RefereeInvestigationReport (L1220)
- def ValidRefereeInvestigationReport (L1227)
- def CourtMayDetermineRefereeRemuneration (L1235)
**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.
### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)
**Declarations:** 3
- inductive Rule42Ground (L1340)
- structure Rule42Application (L1346)
- def ValidRule42Application (L1354)
**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.
### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)
**Declarations:** 8
- inductive InterimMatrimonialRelief (L1363)
- structure Rule43Application (L1370)
- def Rule43RespondentBarred (L1388)
- def ValidRule43Papers (L1391)
- structure Rule43SummaryHearing (L1405)
- def ValidRule43SummaryHearing (L1415)
- structure Rule43VariationApplication (L1422)
- def ValidRule43VariationApplication (L1428)
### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service
**Declarations:** 2
- structure MatrimonialProcessService (L1436)
- def ValidMatrimonialProcessService (L1441)
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)
### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
**Declarations:** 4
- structure MedicalExaminationNotice (L1448)
- def ValidMedicalExaminationNotice (L1465)
- structure ExpertEvidenceNotice (L1478)
- def ValidExpertEvidenceNotice (L1491)
### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)
**Declarations:** 42
- structure TrialNonAppearance (L1505)
- def Rule39PlaintiffAbsentRemedy (L1520)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L1523)
- def Rule39DefendantAbsentClaimProof (L1527)
- def Rule39DefaultingDefendantMayAppear (L1535)
- structure TrialAbsolutionApplication (L1542)
- def ValidTrialAbsolutionApplication (L1554)
- structure TrialOnusRuling (L1566)
- def ValidTrialOnusRuling (L1573)
- structure TrialSplitOnusSequence (L1579)
- def ValidTrialSplitOnusSequence (L1594)
- structure TrialThirdPartySequence (L1609)
- def ValidTrialThirdPartySequence (L1618)
- structure TrialClosingAddresses (L1627)
- def ValidTrialClosingAddresses (L1633)
- structure TrialWitnessAdvocateLimit (L1638)
- def ValidTrialWitnessAdvocateLimit (L1643)
- structure TrialProceedingsRecord (L1647)
- def ValidTrialProceedingsRecord (L1662)
- structure TrialStenographerOath (L1674)
- def ValidTrialStenographerOath (L1680)
- structure TrialTransferToMagistratesCourt (L1685)
- def ValidTrialTransferToMagistratesCourt (L1692)
- structure TrialCostsPenalty (L1699)
- def ValidTrialCostsPenalty (L1707)
- structure TrialPlaintiffAbsentOutcome (L1716)
- def ValidTrialPlaintiffAbsentOutcome (L1724)
- def CourtMayGrantFinalJudgmentForDefendant (L1730)
- structure TrialClaimRoleEquivalence (L1735)
- def ValidTrialClaimRoleEquivalence (L1740)
- structure TrialOpeningStatement (L1746)
- def ValidTrialOpeningStatement (L1751)
- structure TrialProcedureVariation (L1755)
- def ValidTrialProcedureVariation (L1759)
- structure TrialJudgeAdvocateConference (L1763)
- def ValidTrialJudgeAdvocateConference (L1768)
- structure Rule39ClosingReplyLimit (L3961)
- def ValidRule39ClosingReplyLimit (L3969)
- structure Rule39ThirdPartyEvidenceOrder (L3977)
- def ValidRule39ThirdPartyEvidenceOrder (L3990)
- structure Rule39RecordCertificationAndTranscript (L4003)
- def ValidRule39RecordCertificationAndTranscript (L4018)
### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)
**Declarations:** 28
- structure WithdrawalOfProceedings (L1776)
- def ValidWithdrawal (L1783)
- structure WrittenSettlementEnforcement (L1787)
- def MayApplyForSettlementJudgment (L1795)
- structure WithdrawalCosts (L1803)
- def ValidWithdrawalCosts (L1811)
- structure AbandonmentOfJudgment (L1820)
- def ValidAbandonmentOfJudgment (L1827)
- structure SettlementOrPostponementNotice (L1835)
- def ValidSettlementOrPostponementNotice (L1839)
- structure Rule42VariationScope (L1845)
- def ValidRule42VariationScope (L1852)
- structure Rule47SecurityOrder (L1859)
- def ValidRule47SecurityOrder (L1876)
- structure ExecutionCostsOnWrit (L1890)
- def ValidExecutionCostsOnWrit (L1897)
- structure MovableExecutionDistribution (L1904)
- def ValidMovableExecutionDistribution (L1916)
- structure MovableAttachmentCustody (L1930)
- def ValidMovableAttachmentCustody (L1938)
- structure SheriffReturnAndInventory (L1947)
- def ValidSheriffReturnAndInventory (L1951)
- structure IncorporealAttachment (L1956)
- def ValidIncorporealAttachment (L1968)
- structure GarnisheeDebtAttachment (L1979)
- def ValidGarnisheeDebtAttachment (L2000)
- structure ResidentialExecutionSafeguards (L2018)
- def ValidResidentialExecutionSafeguards (L2050)
### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)
**Declarations:** 3
- structure MagistratesCivilAppeal (L2081)
- def ValidMagistratesCivilAppeal (L2093)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L2106)
### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice
**Declarations:** 2
- structure ReviewApplication (L2116)
- def ValidReviewApplication (L2124)
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)
### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders
**Declarations:** 2
- structure OrderSuspension (L2134)
- def ValidOrderSuspension (L2140)
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)
### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
**Declarations:** 10
- structure SecurityForCostsDemand (L2147)
- def MayApplyForSecurityOrder (L2154)
- structure Rule47RegistrarAmountDecision (L2163)
- def Rule47RegistrarAmountDecisionCompliant (L2168)
- structure Rule47SecurityApplicationAndRemedy (L2173)
- def Rule47SecurityApplicationAndRemedyCompliant (L2184)
- structure Rule47SecurityFormAndIncrease (L2195)
- def Rule47SecurityFormAndIncreaseCompliant (L2205)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L2216)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L2223)
### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)
**Declarations:** 16
- structure SwornTranslatorAdmission (L2328)
- def ValidSwornTranslatorAdmission (L2334)
- structure ForeignLanguageDocument (L2339)
- def ValidForeignDocumentTranslation (L2346)
- structure CourtInterpreter (L2352)
- def ValidCourtInterpretation (L2357)
- structure Rule59TranslatorAdmissionAndRegistration (L2364)
- def Rule59AdmissionAndRegistrationCompliant (L2377)
- structure Rule60CertifiedTranslationEffect (L2390)
- def Rule60CertifiedTranslationEffectCompliant (L2401)
- theorem rule60_alternative_translation_admission_is_discretionary_and_conditioned (L2410)
- structure Rule61InterpreterSafeguardsAndCosts (L2419)
- def Rule61InterpreterAndCostsCompliant (L2435)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L2452)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L2459)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L2467)
### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents
**Rule/source references:** [Rule 62, source line 5813](../Uniform-Rules-of-Court.md#L5813)
**Declarations:** 6
- structure HearingBundlePreparation (L2476)
- def ValidHearingBundle (L2484)
- structure Rule62FilingAndInspection (L2711)
- def Rule62FilingAndInspectionCompliant (L2738)
- def rule62ReproducedDocumentFixture (L2876)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L2998)
### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)
**Declarations:** 11
- inductive ForeignAuthenticationRoute (L2493)
- def SufficientForeignAuthentication (L2502)
- structure Rule63HagueApostilleRecognition (L2511)
- def Rule63HagueApostilleSufficient (L2515)
- theorem rule63_hague_apostille_requires_convention_party_origin (L2520)
- structure Rule63DiscretionaryActualSignatureAcceptance (L2545)
- def Rule63DiscretionaryActualSignatureAcceptanceCompliant (L2553)
- theorem rule63_discretionary_acceptance_requires_actual_signature_shown_to_authority (L2560)
- structure Rule63ForeignDocumentExceptions (L2762)
- def Rule63ForeignDocumentExceptionsCompliant (L2773)
- theorem rule63_no_seal_requires_officer_certificate (L3004)
### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)
**Declarations:** 4
- structure DocumentDestruction (L2595)
- def RegistrarMayDestroyDocuments (L2608)
- def Rule64DestructionAuthorised (L2617)
- theorem rule64_permission_does_not_compel_authorisation (L2690)
### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)
**Declarations:** 6
- structure Rule65CommissionerAppointmentAndNotice (L2785)
- def Rule65CommissionerAppointmentCompliant (L2795)
- theorem rule65_appointment_confers_cross_division_enrolment (L2812)
- theorem rule65_appointment_makes_person_commissioner_of_high_court (L2822)
- theorem rule65_appointment_triggers_registrar_circulation (L2830)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L3013)
### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)
**Declarations:** 3
- structure Rule66WritPrescriptionStatus (L3101)
- def Rule66ExecutionWithoutRenewalPermitted (L3106)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L3111)
**Proof boundary:** the Rule 66 model treats the express Prescription Act s 11(a)(ii) reference as the uninterpreted proposition `prescriptionActSection11aIIAllowsExecution`. No Prescription Act text, limitation period, interruption rule or case-law interpretation is imported. The referenced Act's substantive test remains unresolved unless its text is already included directly in the permitted Uniform Rules source documentation.
### lean/TrialAndRemedialModels.lean — Rule 67A — costs
**Declarations:** 2
- structure CostsAssessment (L3148)
- def ValidCostsAssessment (L3154)
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)
### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)
**Declarations:** 27
- structure IndigentLitigantApplication (L3162)
- def ValidIndigentLitigantApplication (L3171)
- structure Rule40ContinuationApplication (L4042)
- def ValidRule40ContinuationApplication (L4049)
- structure Rule40RegistrarReferral (L4055)
- def Rule40RegistrarMayRefer (L4062)
- def ValidRule40RegistrarReferral (L4066)
- structure Rule40AttorneyMeritsInquiry (L4069)
- def ValidRule40AttorneyMeritsInquiry (L4078)
- structure Rule40ReplacementPractitioner (L4087)
- def Rule40ReplacementNominationAvailable (L4092)
- structure Rule40RosterRotation (L4097)
- def ValidRule40RosterRotation (L4102)
- structure Rule40PractitionerWithdrawal (L4107)
- def ValidRule40PractitionerWithdrawal (L4113)
- structure Rule40LegacyOpponentChallenge (L4122)
- def Rule40LegacyOpponentMayChallenge (L4129)
- def ValidRule40LegacyOpponentChallenge (L4133)
- structure Rule40GratuitousRepresentationStatement (L4137)
- def ValidRule40GratuitousRepresentationStatement (L4143)
- structure Rule40ProcessWithoutFee (L4150)
- def ValidRule40ProcessWithoutFee (L4162)
- structure Rule40IndigentRecordHeading (L4174)
- def ValidRule40IndigentRecordHeading (L4179)
- structure Rule40LegacyCostsDistribution (L4183)
- def Rule40LegacyAttorneyMayIncludeOrdinaryFeesAndDisbursements (L4192)
- def ValidRule40LegacyCostsDistribution (L4196)
### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption
**Declarations:** 2
- structure LegalAidSecurityPosition (L3181)
- def ExemptFromOpposingPartySecurity (L3185)
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)
### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)
**Declarations:** 4
- structure Rule64ACriminalArchiveScope (L3023)
- def Rule64ATransferRequired (L3031)
- def Rule64ACriminalArchiveTransferCompliant (L3039)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L3044)
### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation
**Declarations:** 2
- structure LegacyRuleDisposition (L3190)
- def ValidRule71Disposition (L3194)
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)
### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).
**Declarations:** 42
- structure ThingProductionSubpoena (L1243)
- def ValidThingProductionSubpoena (L1256)
- structure CommissionEvidenceOrder (L1268)
- def ValidCommissionEvidenceOrder (L1275)
- structure CommissionWitnessSubpoena (L1280)
- def ValidCommissionWitnessSubpoena (L1285)
- structure CommissionerOralEvidenceProcedure (L1289)
- def ValidCommissionerOralEvidenceProcedure (L1297)
- structure CommissionerAdmissibilityObjection (L1305)
- def ValidCommissionerAdmissibilityObjection (L1310)
- structure CommissionEvidenceRecord (L1315)
- def ValidCommissionEvidenceRecord (L1323)
- structure AudiovisualLinkDefinition (L1331)
- def ValidAudiovisualLinkDefinition (L1335)
- structure TrialSubpoena (L3201)
- def ValidTrialSubpoena (L3206)
- structure DocumentProductionSubpoena (L3210)
- def ValidDocumentProduction (L3223)
- structure AffidavitEvidenceException (L3233)
- def AffidavitEvidencePermitted (L3239)
- structure AudiovisualEvidenceApplication (L3243)
- def ValidAudiovisualEvidenceApplication (L3251)
- structure Rule38ThingProductionSubpoena (L3817)
- def ValidRule38ThingProduction (L3831)
- structure Rule38DocumentReturnEntitlement (L3843)
- def ValidRule38DocumentReturnEntitlement (L3848)
- structure Rule38CommissionApplication (L3852)
- def Rule38CommissionOrderAvailable (L3860)
- def ValidRule38CommissionOrder (L3864)
- structure Rule38CommissionSubpoena (L3868)
- def ValidRule38CommissionSubpoena (L3873)
- inductive Rule38CommissionExaminationMode (L3877)
- structure Rule38CommissionExamination (L3882)
- def ValidRule38CommissionExamination (L3888)
- structure Rule38CommissionObjection (L3897)
- def ValidRule38CommissionObjection (L3903)
- structure Rule38CommissionRecord (L3909)
- def ValidRule38CommissionRecord (L3920)
- structure Rule38AudiovisualOrder (L3931)
- def ValidRule38AudiovisualOrder (L3940)
- structure Rule38AudiovisualLinkDefinition (L3947)
- def ValidRule38AudiovisualLinkDefinition (L3953)
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.
### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)
**Declarations:** 30
- structure JudicialCaseManagementDesignation (L3261)
- def SubjectToJudicialCaseManagement (L3266)
- structure TrialReadinessCertification (L3272)
- def ValidTrialReadinessCertification (L3280)
- structure CaseManagementConferencePreparation (L3289)
- def ValidCaseManagementConferencePreparation (L3296)
- structure CaseManagementJudicialSeparation (L3304)
- def ValidCaseManagementJudicialSeparation (L3308)
- structure CaseManagementComplianceLetter (L3314)
- def ValidCaseManagementComplianceLetter (L3321)
- def TrialMayProceedInJudiciallyManagedCase (L3329)
- structure CaseManagementDiscoveryDirection (L3333)
- def ValidCaseManagementDiscoveryDirection (L3337)
- structure CaseManagementConferenceNotice (L3342)
- def ValidCaseManagementConferenceNotice (L3349)
- structure CaseManagementConferenceMinute (L3357)
- def ValidCaseManagementConferenceMinute (L3365)
- structure CaseManagementDetailedIssuesStatement (L3374)
- def ValidCaseManagementDetailedIssuesStatement (L3379)
- structure CaseManagementPreTrialMeetingAgenda (L3384)
- def ValidCaseManagementPreTrialMeetingAgenda (L3396)
- structure CaseManagementConferenceJudgeEngagement (L3409)
- def ValidCaseManagementConferenceJudgeEngagement (L3416)
- structure CaseManagementConferenceDecision (L3424)
- def ValidCaseManagementConferenceDecision (L3439)
- structure CaseManagementRecordForTrial (L3449)
- def ValidCaseManagementRecordForTrial (L3457)
- structure CaseManagementFailureCosts (L3465)
- def ValidCaseManagementFailureCosts (L3469)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L3473)
### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
**Declarations:** 6
- structure HighCourtAppealLeave (L3479)
- def ValidHighCourtAppealLeave (L3485)
- structure HighCourtAppealNotice (L3490)
- def ValidHighCourtAppealNotice (L3497)
- structure HighCourtAppealSetDown (L3503)
- def ValidHighCourtAppealSetDown (L3512)
### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
**Declarations:** 9
- inductive Rule49SecurityForum (L3530)
- structure Rule49AppealSecurity (L3535)
- def ValidRule49AppealSecurity (L3543)
- theorem rule49_security_is_not_automatic (L3549)
- theorem rule49_security_requires_good_cause (L3556)
- theorem rule49_registrar_fixes_ordered_security_amount (L3563)
- structure Rule49RecordSecurityInteraction (L3573)
- def ValidRule49RecordSecurityInteraction (L3579)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L3586)
### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts
**Declarations:** 2
- structure MagistratesCriminalAppealNotice (L3605)
- def ValidMagistratesCriminalAppealNotice (L3610)
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)
### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal
**Declarations:** 2
- structure SupremeCourtCriminalAppealRecord (L3617)
- def ValidSupremeCourtCriminalAppealRecord (L3624)
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)
### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)
**Declarations:** 13
- inductive Rule58SubjectMatter (L2235)
- structure Rule58StakeSecurity (L2241)
- def Rule58StakeSecurityCompliant (L2253)
- structure Rule58ClaimantResponse (L2267)
- def Rule58ClaimantResponseCompliant (L2277)
- structure Rule58CourtDirections (L2286)
- def Rule58CourtDirectionsCompliant (L2295)
- structure Rule58ActionStay (L2301)
- def Rule58ActionStayCompliant (L2306)
- theorem rule58_money_stake_must_be_paid_to_registrar (L2311)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L2318)
- structure InterpleaderNotice (L3634)
- def ValidInterpleaderNotice (L3644)
### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4
- structure LawValidityChallenge (L3656)
- def ValidLawChallengeJoinder (L3660)
- structure RulesBoardChallenge (L3664)
- def ValidRulesBoardChallenge (L3669)
### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)
**Declarations:** 7
- structure ExecutionWritIssue (L3676)
- def ValidExecutionWritIssue (L3681)
- def CostsMayBeIncludedInExecutionProcess (L3684)
- structure MovableAttachment (L3688)
- def ValidMovableAttachment (L3698)
- structure MovableExecutionSale (L3705)
- def ValidMovableExecutionSale (L3714)
### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court
**Declarations:** 2
- structure CriminalFullCourtAppeal (L3725)
- def ValidCriminalFullCourtAppeal (L3736)
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)
### lean/TrialAndRemedialModels.lean — Rule 67 — court fees
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)
**Declarations:** 6
- inductive Rule67FeeItem (L3750)
- def rule67FeeCents (L3757)
- theorem rule67_certificate_fee_is_two_rand (L3761)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L3764)
- structure Rule67FeeClaim (L3767)
- def Rule67FeeClaimCompliant (L3772)
### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions
**Rule/source references:** [Rule 54, baseline transcription line 5324](../Uniform-Rules-of-Court.md#L5324)
**Declarations:** 4
- structure IndictmentProcess (L17)
- def ValidIndictmentProcess (L25)
- structure CriminalSubpoenaService (L31)
- def ValidCriminalSubpoenaService (L41)
### lean/CriminalAndTariffModels.lean — Rule 55 — Circuit Court criminal process
**Rule/source references:** [Rule 55, source line 5387](../Uniform-Rules-of-Court.md#L5387)
**Declarations:** 19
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
**Rule/source references:** [Rule 56, source line 5437](../Uniform-Rules-of-Court.md#L5437)
**Declarations:** 11
- inductive Rule39CriminallyExtendedSubrule (L168)
- def criminallyExtendedRule39Subrules (L176)
- theorem rule56_extends_exactly_five_rule39_subrules (L179)
- structure CriminalRule39Extension (L183)
- def ValidCriminalRule39Extension (L187)
- structure Rule56IntegratedCriminalProceeding (L196)
- def Rule56IntegratedCriminalProceedingCompliant (L200)
- theorem rule56_integrated_contract_joins_criminal_scope_and_rule39_extension (L210)
- theorem rule56_integrated_contract_preserves_optional_police_service (L219)
- def rule56IntegratedCivilFreeFixture (L226)
- def rule56IntegratedCriminalFixture (L237)
### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
**Declarations:** 20
- structure CuratorAdLitemApplication (L309)
- def ValidCuratorAdLitemApplication (L332)
- structure CuratorAdLitemReport (L353)
- def ValidCuratorAdLitemReport (L367)
- structure CuratorshipReleaseNotice (L379)
- def ValidCuratorshipReleaseNotice (L385)
- structure CuratorAdLitemAppointmentDecision (L391)
- def ValidCuratorAdLitemAppointmentDecision (L400)
- structure CuratorshipMasterReferral (L407)
- def ValidCuratorshipMasterReferral (L418)
- structure CuratorshipHearingSetDown (L429)
- def ValidCuratorshipHearingSetDown (L438)
- structure CuratorshipFinalOrder (L446)
- def ValidCuratorshipFinalOrder (L456)
- structure CuratorBonisDisabilityApplication (L463)
- def ValidCuratorBonisDisabilityApplication (L468)
- structure CuratorshipReleaseHearingDecision (L474)
- def ValidCuratorshipReleaseHearingDecision (L485)
- structure Rule57RegressionFixtures (L498)
- def rule57RegressionFixtures (L509)
### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)
**Declarations:** 9
- inductive CuratorOrderApplication (L827)
- structure OrganisedCrimeCuratorApplication (L834)
- def ValidOrganisedCrimeCuratorApplication (L846)
- structure OrganisedCrimeCuratorInterlocutoryApplication (L857)
- def ValidOrganisedCrimeCuratorInterlocutoryApplication (L861)
- structure OrganisedCrimeCuratorPowersConfirmation (L865)
- def ValidOrganisedCrimeCuratorPowersConfirmation (L871)
- structure OrganisedCrimeCuratorCourtDecision (L877)
- def ValidOrganisedCrimeCuratorCourtDecision (L888)
### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 12
- inductive SheriffTariffItem (L896)
- def sheriffTariffCents (L906)
- structure SheriffAccount (L914)
- def ValidSheriffAccount (L927)
- structure SheriffSeparateDocumentFee (L938)
- def ValidSheriffSeparateDocumentFee (L944)
- structure SheriffAttemptedServiceFee (L950)
- def ValidSheriffAttemptedServiceFee (L954)
- def sheriffTravelAllowanceCents (L959)
- def sheriffTravelAllowanceCentsForMetres (L962)
- structure UrgentSheriffInstruction (L965)
- def ValidUrgentSheriffInstruction (L972)
### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 6
- structure IntermediaryCourtFee (L979)
- def ValidIntermediaryCourtFee (L985)
- structure IntermediaryTravelClaim (L990)
- def ValidIntermediaryTravelClaim (L1003)
- structure IntermediarySubsistenceClaim (L1013)
- def ValidIntermediarySubsistenceClaim (L1027)
### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 41
- def rule68PercentOfCents (L1042)
- def rule68ImmovableSaleCommissionCents (L1045)
- def rule68MovableSaleCommissionCents (L1056)
- def rule68MovablePaymentOnPresentationCommissionCents (L1063)
- def rule68MovableWithdrawalAfterAttachmentCommissionCents (L1068)
- def rule68MovablePaymentAfterAttachmentCommissionCents (L1073)
- def rule68MoneyExecutionCommissionCents (L1078)
- theorem rule68_immovable_sale_commission_has_R3000_minimum (L1081)
- theorem rule68_immovable_sale_commission_has_R40000_cap (L1084)
- theorem rule68_movable_sale_commission_has_R14444_cap (L1087)
- theorem rule68_movable_payment_commission_has_R106_minimum (L1090)
- theorem rule68_movable_payment_commission_has_R1032_cap (L1093)
- structure SheriffTravelOrigin (L1096)
- def ValidSheriffTravelOrigin (L1103)
- structure SheriffSharedJourneyAllocation (L1111)
- def ValidSheriffSharedJourneyAllocation (L1116)
- structure SheriffPostageCharge (L1122)
- def ValidSheriffPostageCharge (L1127)
- structure SheriffPossessionCharge (L1131)
- def ValidSheriffPossessionCharge (L1142)
- structure SheriffInventoryCharge (L1149)
- def ValidSheriffInventoryCharge (L1156)
- inductive Rule68ChargeUnit (L1165)
- structure Rule68FixedTariffEntry (L1181)
- def rule68FixedTariffCatalogue (L1188)
- theorem rule68_fixed_tariff_catalogue_has_fifty_one_entries (L1242)
- structure Rule68TariffBlankEntry (L1250)
- def rule68TariffBlankEntries (L1256)
- theorem rule68_tariff_blank_entries_are_source_confirmed (L1261)
- theorem rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs (L1265)
- theorem rule68_tariff_item_10_is_blank_in_both_substituted_tariffs (L1270)
- def rule68TariffSourceGaps (L1275)
- theorem rule68_tariff_source_gaps_are_empty (L1277)
- structure Rule68CriminalCourtAttendance (L1281)
- def ValidRule68CriminalCourtAttendance (L1285)
- structure Rule68InsuranceCharge (L1289)
- def ValidRule68InsuranceCharge (L1294)
- structure Rule68ThirdPartyMovableClaim (L1298)
- def ValidRule68ThirdPartyMovableClaim (L1304)
- structure Rule68BankCharge (L1310)
- def ValidRule68BankCharge (L1315)
### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)
**Declarations:** 6
- inductive PractitionerFeeScale (L1322)
- def practitionerFeePerQuarterHourCents (L1328)
- structure MultiplePractitionerFees (L1333)
- def ValidMultiplePractitionerFees (L1338)
- structure PractitionerReservationFee (L1343)
- def ValidPractitionerReservationFee (L1350)
### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)
**Declarations:** 18
- def rule70CountableDays (L1365)
- structure TaxationNoticeAndObjection (L1368)
- def ValidTaxationNoticeAndObjection (L1381)
- structure TaxingMasterDecision (L1392)
- def ValidTaxingMasterDecision (L1409)
- def Rule70EffectivePageWordCount (L1422)
- def Rule70PageMeetsMinimumWordCount (L1425)
- theorem first_schedule_forms_are_exempt_from_rule70_page_minimum (L1430)
- structure Rule70MultipleAttorneyTaxation (L1436)
- def ValidRule70MultipleAttorneyTaxation (L1441)
- structure Rule70ContemptCostHearing (L1447)
- def ValidRule70ContemptCostHearing (L1452)
- theorem rule69_scale_A_is_R375_per_quarter (L1457)
- theorem rule69_scale_B_is_R750_per_quarter (L1460)
- theorem rule69_scale_C_is_R1125_per_quarter (L1463)
- theorem rule70_excluded_taxation_period_dates_are_not_counted (L1466)
- theorem sheriff_travel_distance_rounds_up_to_next_kilometre (L1470)
- theorem sheriff_travel_exact_kilometres_are_not_rounded_twice (L1474)
### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)
**Declarations:** 47
- inductive Rule70TariffSection (L1486)
- inductive Rule70TariffUnit (L1490)
- structure Rule70TariffEntry (L1504)
- def rule70TariffCatalogue (L1514)
- structure Rule70TaxationJurisdiction (L1546)
- def ValidRule70TaxationJurisdiction (L1555)
- structure Rule70TaxationDocumentRequest (L1563)
- def ValidRule70TaxationDocumentRequest (L1567)
- structure Rule70WitnessPreparationFee (L1572)
- def ValidRule70WitnessPreparationFee (L1577)
- structure Rule70BillDraftingCertificate (L1581)
- def ValidRule70BillDraftingCertificate (L1587)
- structure Rule70BillDraftingTaxingDecision (L1594)
- def ValidRule70BillDraftingTaxingDecision (L1604)
- structure Rule70WastedCosts (L1614)
- def ValidRule70WastedCosts (L1621)
- structure Rule70TaxationMisbehaviour (L1628)
- def ValidRule70TaxationMisbehaviour (L1635)
- inductive Rule70HistoricalTariffRegime (L1653)
- def rule70HistoricalIncreasePercent (L1663)
- def rule70SectionIExcludedFromHistoricalIncrease (L1676)
- def rule70Uses1993Tariff (L1686)
- theorem rule70_1993_tariff_replaces_legacy_percentage_regimes (L1689)
- theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent (L1692)
- theorem rule70_1985_to_november_1987_increase_rate_is_unverified (L1695)
- theorem rule70_1985_to_november_1987_section_i_exclusion_is_unverified (L1698)
- theorem rule70_november_1987_to_march_1989_increase_rate_is_thirty_five_percent (L1701)
- theorem rule70_november_1987_to_march_1989_section_i_is_excluded (L1704)
- theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift (L1707)
- theorem rule70_no_legacy_increase_before_september_1984 (L1710)
- theorem rule70_legacy_increase_after_1989_is_seventy_percent (L1713)
- theorem rule70_legacy_increase_after_1991_is_one_hundred_percent (L1716)
- def rule70BillDrawingPercentage (L1720)
- def rule70TaxationFirstTierPercentage (L1722)
- def rule70TaxationSecondTierPercentage (L1723)
- def rule70TaxationBalancePercentage (L1724)
- def rule70TaxationFirstThresholdCents (L1725)
- def rule70TaxationSecondThresholdCents (L1726)
- def rule70Rule67ACostOrderIncreasePercentage (L1728)
- theorem rule70_bill_drawing_percentage_is_eleven (L1730)
- theorem rule70_taxation_tiers_are_eleven_six_three (L1733)
- theorem rule70_taxation_tiers_each_cover_ten_thousand_rand (L1738)
- theorem rule70_tariff_catalogue_has_twenty_eight_entries (L1742)
- theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions (L1745)
- def rule70SectionAComplexitySensitiveItems (L1749)
- structure Rule70DiscretionaryFeeAssessment (L1752)
- def ValidRule70DiscretionaryFeeAssessment (L1760)
**Proof boundary:** the 13 September 1985–1 November 1987 Rule 70(10) rate and Section I treatment remain unknown pending primary proof of GN R.2094/1985. From 2 November 1987 through 9 March 1989, GN R.2164/1987 clause 42 fixes a 35% uplift excluding Section I; the specific commencement in clause 43(2) is represented separately. Do not carry the unknown 1985–1987 rate into the later verified interval.
### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)
**Declarations:** 5
- def updateRule70TariffEntry2025 (L1777)
- def rule70TariffCatalogueEffective2025 (L1808)
- theorem rule70_effective_2025_tariff_preserves_catalogue_size (L1811)
- theorem rule70_section_d_item4_is_a_deleted_historical_entry (L1821)
- theorem rule70_section_d_item4_is_not_source_omission (L1826)
### lean/ScheduleFormCatalogue.lean — Module-level
**Declarations:** 20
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
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — 2026 First Schedule addition — Form 16B
**Declarations:** 27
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
**Rule/source references:** [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Department-hosted form currency audit
**Declarations:** 10
- inductive DepartmentPortalFormCurrency (L877)
- structure DepartmentPortalFormRecord (L886)
- def departmentPortalFormAudit (L894)
- theorem department_portal_form_audit_has_nineteen_records (L974)
- theorem department_portal_form_audit_has_no_duplicate_form_ids (L977)
- theorem department_portal_audit_has_fourteen_gazette_superseded_pdfs (L980)
- theorem department_portal_audit_marks_form_six_repealed (L984)
- theorem department_portal_audit_has_three_earlier_gazette_superseded_pdfs (L989)
- theorem department_portal_audit_has_no_unresolved_official_copies (L993)
- theorem department_portal_audit_identifies_current_form_twenty_one_version (L997)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage
**Declarations:** 5
- def additionalScheduleTranscriptions (L1013)
- theorem additional_schedule_transcriptions_have_fourteen_entries (L1029)
- theorem additional_schedule_transcriptions_have_no_duplicate_ids (L1032)
- theorem additional_schedule_transcriptions_have_thirteen_first_schedule_forms (L1035)
- theorem additional_schedule_transcriptions_have_one_second_schedule_form (L1039)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue
**Declarations:** 8
- inductive Form25ApplicationType (L1052)
- inductive Form25Field (L1058)
- def form25Fields (L1081)
- theorem form25_field_catalogue_has_twenty_entries (L1091)
- theorem form25_field_catalogue_has_no_duplicate_fields (L1094)
- def form25ApplicationTypes (L1097)
- theorem form25_has_three_alternative_application_types (L1100)
- theorem form25_application_types_have_no_duplicates (L1103)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set
**Declarations:** 8
- def form16BIdentifier (L1115)
- def transcribedActiveScheduleForms (L1118)
- def activeScheduleCatalogueForms (L1122)
- theorem transcribed_active_schedule_forms_have_thirty_eight_entries (L1131)
- theorem transcribed_active_schedule_forms_have_no_duplicate_ids (L1134)
- theorem transcribed_active_schedule_forms_match_active_catalogue (L1137)
- theorem active_first_schedule_catalogue_has_twenty_eight_entries (L1140)
- theorem active_second_schedule_catalogue_has_nine_entries (L1144)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
**Declarations:** 6
- inductive Form27MediationPosition (L1156)
- structure Form27MediationNotice (L1161)
- def ValidForm27MediationNotice (L1169)
- theorem form27_mediation_notice_records_an_election (L1176)
- theorem form27_mediation_notice_requires_reasons (L1181)
- theorem form27_mediation_notice_requires_identified_party_and_case (L1187)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas
**Declarations:** 20
- inductive Form1EdictalCitationField (L1201)
- def form1EdictalCitationFields (L1221)
- theorem form1_edictal_citation_has_seventeen_field_slots (L1227)
- theorem form1_edictal_citation_field_slots_are_unique (L1230)
- inductive Form2AExecutionApplicationField (L1233)
- def form2AExecutionApplicationFields (L1260)
- theorem form2a_execution_application_has_twenty_four_field_slots (L1271)
- theorem form2a_execution_application_field_slots_are_unique (L1274)
- def form2ARespondentAffidavitDeadlineDays (L1279)
- structure Form2ARespondentServiceDetails (L1284)
- def ValidForm2ARespondentServiceDetails (L1293)
- theorem form2a_service_address_must_be_within_25_kilometres (L1302)
- theorem form2a_email_is_required_when_available (L1308)
- theorem form2a_postal_or_facsimile_address_is_required_when_available (L1315)
- def form2ARespondentServiceDetailsWithoutOptionalChannels (L1322)
- theorem form2a_optional_contact_channels_need_not_be_invented (L1332)
- inductive Form3ProvisionalSentenceField (L1338)
- def form3ProvisionalSentenceFields (L1368)
- theorem form3_provisional_sentence_has_twenty_seven_field_slots (L1378)
- theorem form3_provisional_sentence_field_slots_are_unique (L1381)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories
**Declarations:** 49
- inductive GNR3397RemainingFormField (L1393)
- def form7Fields (L1481)
- def form8Fields (L1487)
- def form11Fields (L1492)
- def form12Fields (L1498)
- def form13Fields (L1504)
- def form14Fields (L1509)
- def form15Fields (L1515)
- def form16Fields (L1520)
- def form18Fields (L1528)
- def form19Fields (L1535)
- def form20Fields (L1542)
- def form21Fields (L1549)
- def formAFields (L1562)
- def formBFields (L1569)
- def formCFields (L1576)
- def formEFields (L1583)
- def formFFields (L1588)
- def formHFields (L1595)
- def formIFields (L1601)
- def formJFields (L1607)
- theorem gnr3397_form7_fields_are_complete_and_unique (L1614)
- theorem gnr3397_form8_fields_are_complete_and_unique (L1616)
- theorem gnr3397_form11_fields_are_complete_and_unique (L1618)
- theorem gnr3397_form12_fields_are_complete_and_unique (L1620)
- theorem gnr3397_form13_fields_are_complete_and_unique (L1622)
- theorem gnr3397_form14_fields_are_complete_and_unique (L1624)
- theorem gnr3397_form15_fields_are_complete_and_unique (L1626)
- theorem gnr3397_form16_fields_are_complete_and_unique (L1628)
- theorem gnr3397_form18_fields_are_complete_and_unique (L1630)
- theorem gnr3397_form19_fields_are_complete_and_unique (L1632)
- theorem gnr3397_form20_fields_are_complete_and_unique (L1634)
- theorem gnr3397_form21_fields_are_complete_and_unique (L1636)
- theorem gnr3397_formA_fields_are_complete_and_unique (L1638)
- theorem gnr3397_formB_fields_are_complete_and_unique (L1640)
- theorem gnr3397_formC_fields_are_complete_and_unique (L1642)
- theorem gnr3397_formE_fields_are_complete_and_unique (L1644)
- theorem gnr3397_formF_fields_are_complete_and_unique (L1646)
- theorem gnr3397_formH_fields_are_complete_and_unique (L1648)
- theorem gnr3397_formI_fields_are_complete_and_unique (L1650)
- theorem gnr3397_formJ_fields_are_complete_and_unique (L1652)
- def form8NoticePeriodDays (L1657)
- theorem form8_notice_period_is_ten_days (L1658)
- def form12ProductionPeriodDays (L1660)
- theorem form12_rule35_5_production_period_is_fifteen_days (L1661)
- def form13NoticeToProducePeriodDays (L1664)
- theorem form13_notice_to_produce_period_is_five_days (L1665)
- def form21PurchaserDepositPercent (L1668)
- theorem form21_deposit_is_ten_percent (L1669)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set
**Declarations:** 41
- inductive AdditionalScheduleFormField (L1680)
- def form2Fields (L1747)
- def form2AFields (L1752)
- def form2BFields (L1759)
- def form2CNoticeFields (L1765)
- def form2CAffidavitFields (L1771)
- def form9Fields (L1782)
- def form10Fields (L1789)
- def form16AFields (L1797)
- def form17Fields (L1804)
- def form20AFields (L1809)
- def form21AFields (L1815)
- def form26Fields (L1821)
- def formDFields (L1828)
- theorem additional_form2_fields_are_complete_and_unique (L1835)
- theorem additional_form2a_fields_are_complete_and_unique (L1837)
- theorem additional_form2b_fields_are_complete_and_unique (L1839)
- theorem additional_form2c_notice_fields_are_complete_and_unique (L1841)
- theorem additional_form2c_affidavit_fields_are_complete_and_unique (L1843)
- theorem additional_form9_fields_are_complete_and_unique (L1845)
- theorem additional_form10_fields_are_complete_and_unique (L1847)
- theorem additional_form16a_fields_are_complete_and_unique (L1849)
- theorem additional_form17_fields_are_complete_and_unique (L1851)
- theorem additional_form20a_fields_are_complete_and_unique (L1853)
- theorem additional_form21a_fields_are_complete_and_unique (L1855)
- theorem additional_form26_fields_are_complete_and_unique (L1857)
- theorem additional_formD_fields_are_complete_and_unique (L1859)
- def form2AResponseAffidavitDeadlineDays (L1862)
- theorem form2a_respondent_answer_affidavit_deadline_is_fifteen_days (L1863)
- def form16AProductionDeadlineDays (L1866)
- theorem form16a_document_production_deadline_is_ten_days (L1867)
- def form16APrivilegeNoticeDeadlineDays (L1870)
- theorem form16a_privilege_notice_deadline_is_five_days (L1871)
- def form17ReplyDeadlineDays (L1874)
- theorem form17_rule43_reply_deadline_is_ten_days (L1875)
- def form20AAmendedConditionsMinimumDays (L1878)
- theorem form20a_amended_sale_conditions_require_twenty_five_days (L1879)
- def form26InspectionPeriodDays (L1882)
- theorem form26_bill_inspection_period_is_ten_days (L1883)
- def form26OppositionPeriodAfterInspectionDays (L1886)
- theorem form26_opposition_period_after_inspection_is_ten_days (L1887)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/LocalDivisionDirectiveModels.lean — PD 14 — urgency classification (PDF pp. 10–11)
**Declarations:** 7
- structure NorthWestUrgencyFacts (L21)
- def NorthWestExParteUrgency (L26)
- def NorthWestExtremelyUrgent (L30)
- def NorthWestUrgent (L36)
- def NorthWestSemiUrgent (L41)
- theorem north_west_extremely_urgent_is_under_48_hours (L44)
- theorem north_west_semi_urgent_excludes_exactly_five_days (L48)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 15 — trial-date allocation (PDF pp. 11–12)
**Declarations:** 4
- structure NorthWestTrialDateRequest (L56)
- def ValidNorthWestTrialDateRequest (L67)
- theorem north_west_trial_date_allocation_requires_written_request_and_seven_day_rule (L75)
- theorem north_west_report_requires_prior_enquiry (L82)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 16A — mandatory mediation (PDF p. 13)
**Declarations:** 6
- structure NorthWestMediationRecord (L91)
- def ValidNorthWestMediationRecord (L101)
- theorem north_west_new_proceeding_requires_form27_notice (L110)
- theorem north_west_new_proceeding_requires_response_before_plea_or_opposition (L117)
- theorem north_west_mediation_requires_signed_joint_minute_within_five_days (L124)
- theorem north_west_no_mediation_no_joint_minute_trigger (L134)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 18 — judicial case management (PDF pp. 13–16)
**Declarations:** 7
- structure NorthWestCaseManagementReferral (L142)
- def NorthWestAutomaticCaseManagementReferral (L151)
- structure NorthWestCaseManagementReadiness (L157)
- def ValidNorthWestCaseManagementReadiness (L174)
- theorem north_west_trial_date_requires_readiness_certificate (L192)
- theorem north_west_readiness_certificate_requires_rule37_and_discovery (L199)
- theorem north_west_interlocutory_application_does_not_automatically_suspend_timetable (L207)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 23 — exclusive e-justice filing from 13 April 2026
**Declarations:** 5
- structure NorthWestFilingRecord (L217)
- def ValidNorthWestFilingRecord (L223)
- theorem north_west_post_commencement_filing_requires_ejustice (L227)
- theorem north_west_post_commencement_service_requires_ejustice (L234)
- theorem north_west_non_ejustice_filing_after_commencement_is_noncompliant (L241)
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — Eastern Cape Directive 1 of 2025 — Court Online
**Declarations:** 7
- inductive EasternCapeCourtOnlinePhase (L257)
- structure EasternCapeCourtOnlineMatter (L262)
- def ValidEasternCapeCourtOnlineMatter (L269)
- theorem eastern_cape_phase_two_new_cases_require_court_online (L275)
- structure EasternCapeRollRemoval (L283)
- def ValidEasternCapeRollRemoval (L288)
- theorem eastern_cape_court_online_removal_requires_five_clear_days (L292)
**Rule/source references:** [Eastern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2026/Eastern%20Cape%20Division%20Directive%201%20of%202025%20%E2%80%93%20Court%20Online.pdf)
### lean/LocalDivisionDirectiveModels.lean — Mpumalanga amended Practice Directives and Court Online Directive
**Declarations:** 10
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
**Rule/source references:** [Mpumalanga amended Practice Directives 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/AMENDED_PRACTICE_DIRECTIVES_2025.pdf); [Mpumalanga Court Online Directive 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/Court%20online%20directive%2018-07-2025.pdf)
### lean/LocalDivisionDirectiveModels.lean — KwaZulu-Natal Directive 1 of 2026 — Court Online and CaseLines
**Declarations:** 9
- structure KwaZuluNatalUrgentOnlineApplication (L369)
- def ValidKwaZuluNatalUrgentOnlineApplication (L374)
- theorem kzn_urgent_application_requires_urgency_mark_and_certificate (L380)
- structure KwaZuluNatalTrialCertification (L387)
- def ValidKwaZuluNatalTrialCertification (L394)
- theorem kzn_trial_date_requires_judicial_readiness_certification (L402)
- structure KwaZuluNatalLegacyCaseLinesFile (L409)
- def ValidKwaZuluNatalLegacyCaseLinesFile (L416)
- theorem kzn_legacy_case_lines_file_is_created_by_registrar (L423)
**Rule/source references:** [KZN Directive 1 of 2026](https://www.judiciary.org.za/images/Directives/Directives_2026/KZN%20Court%20Online%20Directives%20%28Final%20June%202026%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Northern Cape Directive 1 of 2025 — Court Online
**Declarations:** 5
- structure NorthernCapeCourtOnlineMatter (L438)
- def ValidNorthernCapeCourtOnlineMatter (L446)
- theorem northern_cape_new_cases_must_be_initiated_online (L453)
- theorem northern_cape_first_phase_is_motion_limited (L460)
- theorem northern_cape_legacy_matters_under_three_years_require_upload (L467)
**Rule/source references:** [Northern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%201%20OF%202025%20%28COURT%20ONLINE%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022
**Declarations:** 8
- inductive NcaDefaultJudgmentLocalRoute (L487)
- def freeStateNcaDefaultJudgmentRoute (L493)
- def limpopoNcaDefaultJudgmentRoute (L496)
- theorem free_state_nca_rule31_5_defaults_are_set_down_on_motion_roll (L500)
- theorem limpopo_nca_rule31_5_default_uses_registrar_without_rule46_property (L503)
- theorem limpopo_nca_residential_property_is_reserved_to_rule46_process (L509)
- def freeStateDirective1_2021EffectiveDate (L512)
- def limpopoDirective6_2022EffectiveDate (L513)
**Rule/source references:** [Free State Practice Directive 1/2021](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Free_State_Division/Judge_President_Practice_Directive_1-2021.pdf); [Limpopo Practice Directive 6/2022](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Limpopo_Division/Limpopo_Division_of_the_High_Court_Judge_Presidents_Practice_Directive_No.6_of_2022.pdf)
### lean/LocalDivisionDirectiveModels.lean — Gauteng Revised Consolidated Practice Directive 1/2024 and 2025 subsidiary directives
**Declarations:** 38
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
**Rule/source references:** [Gauteng Revised Consolidated Practice Directive 1/2024](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Gauteng_Division/2024/Revised_Consolidated_Practice_Directive_1_of_2024_-_Court_Operations_in_the_Gauteng_Division.pdf); [Mandatory Mediation Directive 22 April 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%20ON%20MEDIATION%20IN%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Mediation Protocol](https://www.judiciary.org.za/images/Directives/Directives_2025/MEDIATION%20PROTOCOL%20FOR%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Johannesburg opposed-motion changes](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP182012.20250422lt%20(Changes%20to%20Enrolments'%20Procedure%20and%20Related%20Aspects%20of%20the%20Opposed%20Motion%20Court%20in%20Johannesburg)%20(As%20Amended).pdf); [Johannesburg indexing/pagination directive](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP362012.20251126lt%20(Indexing%20and%20Pagination%20of%20Bundles%20in%20all%20Opposed%20Cases)%2020251203lt%20(as%20amended).pdf)
### lean/RuleSpecificModels.lean — Rule 6(5)(f) — five-court-day set-down and notice deadlines
**Rule/source references:** [Rule 6(5)(f)(i)–(iii), current consolidated text](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf#page=31); [Rule 1 default court-day computation](../Uniform-Rules-of-Court.md#L310); [GN R.3397/2023, GG 48571, Rule 6(5)(f)(iii) amendment](https://www.gov.za/sites/default/files/gcis_document/202305/48571gon3397.pdf)
**Declarations:** 22
- def rule6FiveCourtDayDeadlineSpecification (L25819)
- def rule6NoAnswerSetDownApplicationExpiry (L25823)
- def rule6AfterReplySetDownApplicationExpiry (L25828)
- def rule6NoReplySetDownApplicationExpiry (L25833)
- def rule6QuestionOfLawSetDownApplicationExpiry (L25838)
- def rule6AllocatedDateNoticeExpiry (L25843)
- def rule6FiveDayDeadlineSatisfied (L25848)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L25855)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L25860)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L25865)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L25870)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L25875)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L25880)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L25885)
- theorem rule6_after_reply_accepts_fifth_court_day (L25890)
- theorem rule6_after_reply_rejects_sixth_court_day (L25895)
- theorem rule6_no_reply_accepts_fifth_court_day (L25900)
- theorem rule6_no_reply_rejects_sixth_court_day (L25905)
- theorem rule6_question_of_law_accepts_fifth_court_day (L25910)
- theorem rule6_question_of_law_rejects_sixth_court_day (L25915)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L25920)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L25925)
### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)
**Declarations:** 3
- structure HistoricalRule68TariffAmendment (L1839)
- def gnR8101986Rule68Item3a (L1848)
- theorem gn_r810_1986_rule68_item3a_rate_substitution (L1856)
## Historical Rule 70(10) percentage amendment — GN R.2164/1987
- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.
### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)
**Declarations:** 3
- structure HistoricalRule70PercentageAmendment (L1871)
- def gnR21641987Rule70Subrule10 (L1879)
- theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i (L1886)
### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)
**Declarations:** 31
- structure Rule2CourtSittings (L25948)
- def ValidRule2CourtSittings (L25975)
- theorem rule2_terms_notice_requires_publication_and_posting (L26000)
- theorem rule2_non_court_start_moves_to_next_court_day (L26008)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L26016)
- theorem rule2_recess_preserves_minimum_judicial_availability (L26024)
- theorem rule2_other_time_direction_requires_threshold (L26036)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L26044)
- def Rule2MayDirectAtOtherTime (L26058)
- def Rule2MayDirectAtOtherTimeDuringRecess (L26063)
- def Rule2MayDirectAtOtherPlace (L26067)
- theorem rule2_other_time_threshold_confers_discretionary_power (L26073)
- theorem rule2_directed_business_requires_sitting_and_discharge (L26078)
- theorem rule2_recess_is_within_alternative_time_discretion (L26087)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L26094)
- def rule2AllConditionsWitness (L26104)
- theorem rule2_all_conditions_positive_witness_is_valid (L26128)
- def rule2AdjustedTermBoundaryWitness (L26134)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L26141)
- def rule2StartWithoutForwardAdjustmentWitness (L26145)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L26149)
- def rule2EndWithoutBackwardAdjustmentWitness (L26154)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L26158)
- def rule2RecessWithoutJudgeAvailabilityWitness (L26163)
- theorem rule2_rejects_recess_without_available_judge (L26167)
- def rule2OtherTimeWithoutThresholdWitness (L26172)
- theorem rule2_rejects_other_time_direction_without_threshold (L26176)
- def rule2OtherPlaceWithoutSection6_7Witness (L26181)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L26185)
- def rule2NonRecessIntervalWitness (L26190)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L26194)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.
### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.
**Declarations:** 16
- inductive Rule3DayKind (L6899)
- inductive Rule3Transaction (L6906)
- structure Rule3RegistryAccess (L6913)
- def Rule3OrdinaryOfficeHours (L6920)
- def Rule3RestrictedFilingHours (L6924)
- def Rule3IsRestrictedTransaction (L6928)
- def Rule3OrdinarilyOpen (L6931)
- def Rule3MayAcceptAtAnyTime (L6938)
- def Rule3MustAcceptByJudicialDirection (L6941)
- def Rule3PermittedAccess (L6944)
- theorem rule3_saturday_is_not_ordinary_office_day (L6947)
- theorem rule3_sunday_is_not_ordinary_office_day (L6952)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L6957)
- theorem rule3_process_filing_closes_at_15h (L6962)
- theorem rule3_judicial_direction_requires_acceptance (L6973)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L6978)
**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.
### lean/RuleSpecificModels.lean — Rule 5 — edictal citation
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).
**Declarations:** 12
- structure Rule5InstitutingProcessLeave (L6985)
- def Rule5InstitutingServicePermitted (L6990)
- structure Rule5LeaveApplication (L6994)
- def Rule5ValidLeaveApplication (L7003)
- structure Rule5LeaveOrder (L7010)
- def Rule5ValidPublicationOrder (L7018)
- structure Rule5NonInstitutingDocumentRequest (L7024)
- def Rule5ValidNonInstitutingLeaveRoute (L7032)
- theorem rule5_instituting_process_outside_republic_requires_leave (L7039)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L7048)
- theorem rule5_publication_requires_form1_approval_and_signature (L7055)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L7063)
**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.
### lean/RuleSpecificModels.lean — Rule 10A — validity challenges
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).
**Declarations:** 4
- structure Rule10AValidityChallenge (L7075)
- def Rule10ACompliantChallenge (L7083)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L7091)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L7097)
**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.
### lean/ProceduralFramework.lean — Rule 2 — terms, sessions, recess and special sittings
**Rule/source references:** [Rule 2, Uniform Rules of Court, source transcription lines 358–391](../Uniform-Rules-of-Court.md#L358-L391); the 2021–2036 term-window data is separately represented in the procedural framework.
**Declarations:** 12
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
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 392–399](../Uniform-Rules-of-Court.md#L392-L399).
**Declarations:** 4
- inductive Rule3RegistrarTask (L511)
- structure Rule3RegistrarOfficeHours (L517)
- def Rule3RegistrarOfficeHoursCompliant (L528)
- theorem rule3_judge_direction_requires_registrar_acceptance (L570)
**Proof boundary:** distinguishes ordinary business and notice-of-intention-to-defend hours from the shorter process/other-document filing window, excludes weekends/public holidays from ordinary hours, and preserves exceptional-circumstance and mandatory judge-direction acceptance. Actual registrar practice and division-specific notices remain outside this Rule text model.
### lean/RuleSpecificModels.lean — Rule 4 — service
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).
**Declarations:** 47
- inductive Rule4ServiceMethod (L7188)
- structure Rule4ServiceFacts (L7206)
- def Rule4ValidServiceMethod (L7227)
- theorem rule4_residence_service_requires_adult_in_charge (L7260)
- theorem rule4_employment_service_requires_adult_in_authority (L7267)
- theorem rule4_domicilium_left_only_when_no_person_present (L7274)
- theorem rule4_company_affixing_requires_no_willing_employee (L7281)
- theorem rule4_written_agent_requires_written_authority (L7288)
- theorem rule4_joint_representatives_each_must_be_served (L7295)
- structure Rule4InitiatingApplicationAttorneyService (L7305)
- def Rule4AttorneyOfRecordServicePermitted (L7310)
- inductive Rule4ListedForeignServiceCountry (L7316)
- structure Rule4ForeignServiceAuthority (L7331)
- def Rule4ForeignServiceAuthorityCompliant (L7347)
- structure Rule4ForeignServiceTransmission (L7363)
- def Rule4ForeignServiceTransmissionCompliant (L7372)
- structure Rule4ForeignServiceProof (L7382)
- def Rule4ForeignServiceProofCompliant (L7394)
- structure Rule4IncomingForeignServiceRequest (L7406)
- def Rule4IncomingForeignServiceRequestCompliant (L7421)
- structure Rule4ServiceProofFilingAndStateService (L7438)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L7452)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L7466)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L7474)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L7481)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L7488)
- structure Rule4DomesticServiceReturnDetails (L7498)
- def Rule4DomesticServiceReturnDetailsCompliant (L7502)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L7515)
- inductive Rule4ServiceDocumentKind (L7530)
- inductive Rule4Day (L7537)
- structure Rule4ServiceTiming (L7542)
- def Rule4SundayServicePermitted (L7548)
- def Rule4TimingCompliant (L7553)
- theorem rule4_sunday_civil_process_requires_direction (L7557)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L7568)
- structure Rule4ExplanationAndReturn (L7574)
- def Rule4ExplanationDutySatisfied (L7578)
- theorem rule4_service_requires_explanation_and_record (L7582)
- structure Rule4AlternativeDirections (L7588)
- def Rule4AlternativeDirectionValid (L7595)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L7602)
- inductive Rule4ServiceProof (L7608)
- structure Rule4ProofFacts (L7614)
- def Rule4ProofOfServiceValid (L7622)
- theorem rule4_sheriff_service_proved_by_return (L7630)
- theorem rule4_non_sheriff_service_requires_affidavit (L7637)
**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.
### lean/RuleSpecificModels.lean — Rule 17 — summons
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).
**Declarations:** 26
- inductive Rule17ClaimType (L7813)
- inductive Rule17SummonsForm (L7818)
- def Rule17RequiredSummonsForm (L7823)
- structure Rule17SummonsParticulars (L7828)
- def Rule17SummonsFormCompliant (L7834)
- theorem rule17_liquidated_demand_uses_form9 (L7840)
- theorem rule17_other_claim_uses_form10_with_particulars (L7848)
- structure Rule17SummonsAddressFacts (L7862)
- def Rule17SummonsAddressCompliant (L7877)
- structure Rule17SummonsPartyDetails (L7889)
- def ValidRule17SummonsPartyDetails (L7906)
- theorem rule17_defendant_representative_capacity_must_be_stated (L7922)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L7928)
- structure Rule17ElectronicServiceElection (L7934)
- def Rule17ElectronicExchangePermitted (L7945)
- def Rule17CourtConsentNormativeForce (L7954)
- theorem rule17_court_consent_power_is_discretionary (L7956)
- theorem rule17_alternative_service_election_requires_specified_method (L7959)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L7965)
- inductive Rule17CombinedSummonsResponseKind (L7981)
- def rule17CombinedSummonsResponseDeadline (L7987)
- def rule17ExampleWeekday (L7997)
- def rule17ExampleCourtDayWindow (L8007)
- structure Rule17DefenceSequenceFacts (L8011)
- def Rule17DefenceSequenceCompliant (L8020)
- theorem rule17_combined_summons_response_is_due_within_twenty_court_days (L8028)
**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(1) now models the defendant's notice-of-intention-to-defend trigger and the combined-summons response alternatives, with a 20-court-day deadline computed using the Rule 1 court-day calendar engine; exact 20/21-court-day regression examples are included. Party identity particulars, full clause-level negative coverage, 25-km distance calculation and complete source/version proof remain open.
### lean/RuleSpecificModels.lean — Rule 18 — pleading
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).
**Declarations:** 14
- structure Rule18PleadingFacts (L8055)
- def Rule18SignatureCompliant (L8102)
- def Rule18GeneralPleadingCompliant (L8114)
- def Rule18ContractParticularsCompliant (L8125)
- def Rule18DivorceParticularsCompliant (L8131)
- def Rule18DamagesParticularsCompliant (L8137)
- def Rule18ImpliedTermCircumstancesRequired (L8150)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L8152)
- def Rule18NonComplianceIsIrregularStep (L8156)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L8162)
- theorem rule18_written_contract_requires_copy (L8171)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L8178)
- theorem rule18_death_claim_requires_birth_dates (L8190)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L8196)
**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, field-separated contract nature/time/place/parties and written-copy requirement, divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Signature routes are mutually exclusive and regression-tested. Death-damages representation now requires the deceased's birth date and a proposition covering every claimant's birth date. Exhaustive Rule 18(12) coverage and full clause-level negative/boundary proof remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).
**Declarations:** 17
- structure Rule11ConsolidationApplication (L8307)
- def Rule11CourtMayDirectFurtherProcedure (L8320)
- def Rule11CourtMayGiveSingleJudgment (L8323)
- def Rule11FurtherProcedureDirectionValid (L8326)
- def Rule11SingleJudgmentValid (L8330)
- def Rule11FurtherProcedureNormativeForce (L8334)
- def Rule11SingleJudgmentNormativeForce (L8335)
- theorem rule11_further_procedure_power_is_discretionary (L8337)
- theorem rule11_single_judgment_power_is_discretionary (L8340)
- theorem rule11_further_procedure_direction_requires_consolidation (L8343)
- theorem rule11_single_judgment_requires_consolidation (L8349)
- def Rule11ValidConsolidation (L8355)
- theorem rule11_consolidation_requires_notice_and_party_application (L8363)
- theorem rule11_consolidated_actions_proceed_as_one (L8368)
- theorem rule11_missing_notice_precludes_valid_consolidation (L8379)
- theorem rule11_consolidation_order_requires_judicial_convenience (L8386)
- theorem rule11_no_consolidation_order_without_convenience (L8393)
**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 24
- inductive Rule14EntityKind (L8657)
- structure Rule14EntityProceedingFacts (L8663)
- def Rule14EntityMaySueOrBeSued (L8692)
- def Rule14PartnerParticularsCompliant (L8695)
- def Rule14PartnerNamingCompliant (L8702)
- def Rule14DeemedPartyCompliant (L8707)
- def Rule14StatusDisputeRoute (L8710)
- def Rule14AssociationParticularsCompliant (L8713)
- def Rule14PartnerExecutionSequence (L8719)
- def Rule14DissolutionContinuation (L8724)
- theorem rule14_partner_particulars_due_within_ten_days (L8729)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L8737)
- theorem rule14_dissolution_does_not_terminate_proceedings (L8745)
- def rule20DeclarationFixture (L8821)
- inductive Rule21Party (L8970)
- inductive Rule21WastedCostsBasis (L8975)
- inductive Rule21CourtRemedy (L8980)
- def Rule21ProcedureCompliant (L9114)
- def rule21FurtherParticularsFixture (L9230)
- def Rule22DetailedPleaResponsesCompliant (L10034)
- structure Rule22PleaAuditEvidence (L10038)
- def Rule22PleaEvidenceComplete (L10043)
- def Rule22DetailedPleaAuditComplete (L10050)
- def rule22PleaAuditEvidenceFixture (L10125)
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.
### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).
**Declarations:** 168
- def rule20DeclarationDeadlineSpecification (L8757)
- def Rule20DeclarationDateTimely (L8761)
- structure Rule20DeclarationDuty (L8769)
- def Rule20DeclarationRequired (L8783)
- def Rule20DeclarationCompliant (L8788)
- theorem rule20_declaration_due_within_fifteen_days (L8796)
- theorem rule20_combined_summons_excludes_declaration_duty (L8803)
- theorem rule20_declaration_must_state_claim_nature_legal_conclusions_and_relief (L8810)
- def rule21RequestLeadTimeSpecification (L8950)
- def rule21ReplyDeadlineSpecification (L8953)
- def Rule21RequestDateTimely (L8956)
- def Rule21ReplyDateTimely (L8963)
- structure Rule21FurtherParticulars (L8986)
- def Rule21RequestPermitted (L9014)
- def Rule21SignatureRouteCompliant (L9019)
- def Rule21SignatureCompliant (L9025)
- def Rule21ReplyCompliant (L9033)
- def Rule21CourtApplicationAvailable (L9038)
- def Rule21CourtOrderCompliant (L9041)
- def Rule21CourtOrderNormativeForce (L9045)
- theorem rule21_court_remedy_is_discretionary (L9047)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L9050)
- theorem rule21_reply_due_within_ten_days (L9057)
- theorem rule21_court_order_requires_failure_and_application (L9066)
- def Rule21CostsReviewCompliant (L9092)
- def Rule21WastedCostsOrderCompliant (L9103)
- def Rule21WastedCostsNormativeForce (L9123)
- theorem rule21_wasted_costs_power_is_discretionary (L9125)
- def rule22PleaDeadlineSpecification (L9599)
- def Rule22PleaDateTimely (L9603)
- structure Rule22PleaFacts (L9673)
- def Rule22PleaDue (L9702)
- def Rule22PleaContentCompliant (L9710)
- def Rule22NonComplianceIsIrregularStep (L9720)
- def Rule22ReconventionPostponement (L9723)
- def Rule22PostponementDefaultCompliant (L9727)
- def Rule22CourtOverrideCompliant (L9734)
- def Rule22NonExtinguishedPartJudgmentCompliant (L9739)
- def Rule22OtherOrderCompliant (L9747)
- def Rule22CourtOverrideNormativeForce (L9752)
- theorem rule22_court_override_power_is_discretionary (L9754)
- def Rule22UnansweredAllegationsDeemedAdmitted (L9759)
- def rule22PleaContentFixture (L9770)
- def Rule22Rule30ActionAvailable (L10003)
- inductive Rule22AllegationDisposition (L10012)
- structure Rule22AllegationResponse (L10020)
- def Rule22AllegationResponseCompliant (L10026)
- def Rule22AllegationDeemedAdmitted (L10031)
- def Rule22DetailedPleaContentCompliant (L10046)
- def Rule22DetailedNonComplianceIsIrregularStep (L10054)
- def Rule22DetailedRule30ActionAvailable (L10058)
- theorem rule22_detailed_irregular_plea_entitles_other_party_to_rule30_route (L10062)
- theorem rule22_detailed_allegation_response_is_compliant (L10075)
- theorem rule22_irregular_plea_entitles_other_party_to_rule30_route (L10205)
- theorem rule22_plea_requires_material_facts_and_responses (L10212)
- theorem rule22_default_postponement_follows_when_reconvention_would_extinguish_claim (L10225)
- theorem rule22_court_override_requires_extinguishable_claim_and_postponement (L10232)
- theorem rule22_court_override_requires_interested_person_application (L10240)
- theorem rule22_non_extinguished_part_judgment_requires_no_other_defence (L10247)
- theorem rule22_other_order_requires_extinguishable_claim_and_postponement (L10254)
- theorem rule22_other_order_requires_either_party_application (L10262)
- def Rule23WithinCourtDays (L10269)
- def Rule23PleadingWithinCourtDays (L10280)
- structure Rule23ExceptionOrStrikeOut (L10289)
- def Rule23ExceptionGround (L10328)
- def Rule23VaguenessNoticeCompliant (L10331)
- def Rule23ExceptionTimingCompliant (L10337)
- def Rule23ExceptionCompliant (L10344)
- def Rule6AffidavitDeliveryWithinDeadline (L10351)
- def Rule6DeadlineDateMeetsMinimum (L10360)
- def Rule6OppositionNoticeTimingCompliant (L10366)
- def Rule6QuestionOfLawNoticeTimingCompliant (L10380)
- def Rule6ReplyOrExpiryTriggerCompliant (L10397)
- def Rule6DateNotBeforeMinimum (L10428)
- def Rule6UnopposedRegistrarNoticeTimingCompliant (L10436)
- def Rule6OppositionNoticeTimely (L10481)
- def Rule6NoOppositionSetDownCompliant (L10487)
- inductive Rule6SetDownRoute2027 (L10512)
- structure Rule6SetDownSequence2027 (L10520)
- def Rule6OppositionDeadlineCompliant (L10549)
- def Rule6HearingDateCompliant (L10559)
- def Rule6OppositionNoticeCompliant (L10565)
- def Rule6SetDownTriggerDate (L10578)
- def Rule6AllocationApplicationWithinFiveDays (L10603)
- def rule6RespondentSetDownFallbackDate (L10617)
- def Rule6SetDownAllocationApplicationCompliant (L10621)
- def Rule6RegistrarAllocatedDateNoticeCompliant (L10634)
- def Rule6UnopposedRegistrarNoticeCompliant (L10653)
- def Rule6SetDownSequenceCompliant (L10662)
- def rule6SetDownSequenceBase2027 (L10730)
- def rule6NoAnsweringAffidavitSetDownFixture2027 (L10759)
- def rule6QuestionOfLawSetDownFixture2027 (L10762)
- def rule6AnsweringAndReplyingSetDownFixture2027 (L10771)
- def rule6AnsweringWithoutReplySetDownFixture2027 (L10781)
- def rule6UnopposedSetDownFixture2027 (L10788)
- def rule6RespondentFallbackSetDownFixture2027 (L10805)
- def Rule23StrikeOutCompliant (L10997)
- def Rule23PleadingOverNotRequired (L11017)
- theorem rule23_vague_exception_requires_prior_opportunity (L11020)
- theorem rule23_exception_setdown_requires_fifteen_day_window (L11028)
- theorem rule23_strike_out_requires_application (L11034)
- theorem rule23_strike_out_requires_prejudice (L11039)
- theorem rule23_no_pleading_over_after_exception_or_strikeout (L11046)
- def Rule23StrikeOutNormativeForce (L11053)
- theorem rule23_strike_out_power_is_discretionary (L11055)
- def rule23ExceptionFixture (L11058)
- def rule23StrikeOutFixture (L11097)
- def rule23UnopposedStrikeOutAcceptanceFixture (L11103)
- def rule23LateOppositionNoticeFixture (L11110)
- def rule23NoAnsweringAffidavitTriggerFixture (L11186)
- def rule23NoReplyingAffidavitTriggerFixture (L11195)
- def rule23QuestionOfLawNoticeTriggerFixture (L11260)
- inductive Rule24JoinderMode (L11563)
- def Rule24JoinderLeaveNormativeForce (L11570)
- theorem rule24_joining_other_persons_leave_is_discretionary (L11572)
- structure Rule24ReconventionClaim (L11575)
- def Rule24DeliveryPermitted (L11595)
- def Rule24DocumentFormatCompliant (L11601)
- def Rule24TitleCompliant (L11604)
- def Rule24ReconventionCompliant (L11610)
- def rule24ReconventionFixture (L11620)
- def Rule24NonComplianceIsIrregularStep (L11759)
- def Rule24Rule30ActionAvailable (L11762)
- theorem rule24_later_delivery_after_refusal_requires_court_permission (L11765)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L11776)
- theorem rule24_document_must_be_separate_or_clearly_headed (L11781)
- theorem rule24_joining_other_persons_requires_leave (L11787)
- theorem rule24_joining_other_persons_requires_entitlement_and_terms (L11794)
- theorem rule24_joining_other_persons_requires_additional_title_unless_rule18_proviso (L11803)
- theorem rule24_irregular_claim_entitles_other_party_to_rule30_route (L11812)
- def Rule25WithinCourtDays (L11819)
- structure Rule25ReplicationSequence (L11828)
- def Rule25InitialResponseCompliant (L11854)
- def Rule25FurtherPleadingCompliant (L11863)
- def Rule25BareJoinderNeedsNoReplication (L11873)
- def Rule25IssueJoinedAndPleadingsClosed (L11878)
- def Rule25ReplicationJoinderOfIssueCompliant (L11882)
- structure Rule25MaterialAllegationTreatment (L11890)
- def Rule25DetailedJoinderOfIssueCompliant (L11894)
- def Rule25DetailedReplicationJoinderCompliant (L11904)
- theorem rule25_joinder_of_issue_requires_each_unaddressed_allegation_to_be_denied (L11912)
- theorem rule25_bare_joinder_does_not_require_replication (L11939)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L11947)
- theorem rule25_further_pleadings_require_customary_designation (L11955)
- theorem rule25_joinder_of_issue_operates_as_denial_of_unaddressed_material_facts (L11962)
- def rule25ReplicationFixture (L11969)
- def rule25BareJoinderFixture (L12027)
- theorem rule20_declaration_clock_requires_receipt_of_notice (L12163)
- structure Rule21TrialCostReview (L12168)
- def Rule21TrialCostReviewCompliant (L12176)
- def Rule21WastedCostsOrderNormativeForce (L12182)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L12184)
- theorem rule21_wasted_costs_order_is_discretionary (L12193)
- structure Rule22ReconventionJudgmentDiscretion (L12196)
- def Rule22PostponementApplies (L12205)
- def Rule22NonExtinguishedJudgmentPermitted (L12209)
- def Rule22NonExtinguishedJudgmentNormativeForce (L12214)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L12216)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L12222)
- structure Rule23PleadingOverEffect (L12225)
- def Rule23NoPleadingOverRequired (L12232)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L12237)
- structure Rule24AdditionalTitle (L12244)
- def Rule24AdditionalTitleCompliant (L12250)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L12256)
- structure Rule25JoinderOfIssueEffect (L12264)
- def Rule25JoinderOfIssueCompliant (L12270)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L12275)
**Proof boundary:** covers Rule 20's debt/liquidated-demand declaration trigger, 15-court-day date deadline and conditional separate-claims requirement; Rule 21 strict-necessity, timing, mutually exclusive signature routes, court remedy gateway, mandatory unnecessary-cost disallowance and discretionary wasted costs; Rule 22 trigger-specific 20-court-day date deadline, plea/exception alternatives, content, deemed admissions and reconvention postponement; Rule 23 exception/strike-out gateways and deadlines; Rule 24 reconvention format, Rules 18/20 dependency, third-party leave and title continuation; and Rule 25 replication, reconvention plea, further-pleading deadlines, bare-joinder exception and issue-joined effects. Rule 21/22/23/24/25 source-specific field negatives, court-discretion edge cases and date continuity remain open.
**Proof boundary:** covers Rule 20's debt/liquidated-demand declaration trigger, 15-court-day date deadline and conditional separate-claims requirement; Rule 21 strict-necessity, timing, mutually exclusive signature routes, court remedy gateway, mandatory unnecessary-cost disallowance and discretionary wasted costs; Rule 22 trigger-specific 20-court-day date deadline, plea/exception alternatives, content, deemed admissions, scoped irregular-step consequence and reconvention postponement; Rule 23 exception/strike-out gateways, prejudice gate, no pleading-over effect and discretionary strike-out power; Rule 24 reconvention format, Rules 18/20 dependency, four joinder modes, leave/entitlement/terms, additional title, discretionary leave and scoped irregular-step consequence; and Rule 25 replication, reconvention plea, further-pleading deadlines, bare-joinder exception and issue-joined effects. Rule 21/23/25 date clocks, field negatives and court-discretion countermodels remain open.
### lean/CivilActionSequenceModels.lean — Rule 20 — declaration (legacy supplementary model)
**Declarations:** 1
- def rule20DeclarationDeadline (L58)
**Rule/source references:** [Rule 20, source transcription lines 1784–1800](../Uniform-Rules-of-Court.md#L1784-L1800).
**Proof boundary:** legacy supplementary declaration model with 15-court-day Rule 1 deadline and conditional separate-claims particulars; canonical current model is the RuleSpecificModels group above.

### lean/CivilActionSequenceModels.lean — Rule 21 — further particulars (legacy supplementary model)
**Declarations:** 0
**Rule/source references:** [Rule 21, source transcription lines 1801–1830](../Uniform-Rules-of-Court.md#L1801-L1830).
**Proof boundary:** legacy supplementary model: strict-necessity further-particulars request, signature route abstraction, failure/application gateway and unnecessary/wasted-cost treatment. The canonical RuleSpecificModels group contains the detailed current Rule 21 model; these legacy declarations are not authoritative.

### lean/CivilActionSequenceModels.lean — Rule 22 — plea
**Declarations:** 0
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
### lean/CivilActionSequenceModels.lean — Rule 23 — exceptions and striking out
**Declarations:** 0
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
### lean/CivilActionSequenceModels.lean — Rule 24 — claim in reconvention
**Declarations:** 0
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
### lean/CivilActionSequenceModels.lean — Rule 25 — replication and subsequent pleadings
**Declarations:** 0
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
### lean/CivilActionSequenceModels.lean — Rule 26 — barring
**Declarations:** 0
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
### lean/CivilActionSequenceModels.lean — Rule 27 — extension, abridgement and condonation
**Declarations:** 0
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
### lean/CivilActionSequenceModels.lean — Rule 28 — amendment
**Declarations:** 0
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
### lean/CivilActionSequenceModels.lean — Rule 29 — close of pleadings and trial set-down
**Declarations:** 0
**Rule/source references:** [Rule 29, source line 2050](../Uniform-Rules-of-Court.md#L2050)
### lean/CivilActionSequenceModels.lean — Rule 31 — confession and default judgment
**Declarations:** 0
**Rule/source references:** [Rule 31, source line 2135](../Uniform-Rules-of-Court.md#L2135)
### lean/CivilActionSequenceModels.lean — Rule 32 — summary judgment
**Declarations:** 0
**Rule/source references:** [Rule 32, source line 2252](../Uniform-Rules-of-Court.md#L2252)
### lean/TrialAndRemedialModels.lean — Rule 33 — special cases and separation of issues
**Declarations:** 0
**Rule/source references:** [Rule 33, source line 2354](../Uniform-Rules-of-Court.md#L2354)
### lean/TrialAndRemedialModels.lean — Rule 34 — offers and tenders
**Declarations:** 0
**Rule/source references:** [Rule 34, source line 2398](../Uniform-Rules-of-Court.md#L2398); Rule 34(8) 2023 address amendment is identified in the source text.
### lean/TrialAndRemedialModels.lean — Rule 34A — interim payments
**Declarations:** 0
**Rule/source references:** [Rule 34A, source line 2491](../Uniform-Rules-of-Court.md#L2491)
### lean/TrialAndRemedialModels.lean — Rule 37 — pre-trial direction amendment
**Declarations:** 0
**Rule/source references:** [Rule 37(11), source transcription line 3010](../Uniform-Rules-of-Court.md#L3010).
**Proof boundary:** represents the court's power to amend a direction made under Rule 37 before commencement of trial. It does not invent a separate deadline for the amendment itself.
### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving
**Declarations:** 0
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)
### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee
**Declarations:** 0
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).
**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.
### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission
**Declarations:** 0
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)
**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.
### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief
**Declarations:** 0
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)
### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service
**Declarations:** 0
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)
### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence
**Declarations:** 0
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden
**Declarations:** 0
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)
### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement
**Declarations:** 0
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)
### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts
**Declarations:** 0
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)
### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice
**Declarations:** 0
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)
### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders
**Declarations:** 0
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)
### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs
**Declarations:** 0
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation
**Declarations:** 0
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)
### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents
**Declarations:** 0
**Rule/source references:** [Rule 62, source line 5813](../Uniform-Rules-of-Court.md#L5813)
### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents
**Declarations:** 0
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)
### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents
**Declarations:** 0
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)
### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners
**Declarations:** 0
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)
### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs
**Declarations:** 0
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)
### lean/TrialAndRemedialModels.lean — Rule 67A — costs
**Declarations:** 0
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)
### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants
**Declarations:** 0
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)
### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption
**Declarations:** 0
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)
### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records
**Declarations:** 0
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)
### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation
**Declarations:** 0
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)
### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial
**Declarations:** 0
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.
### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management
**Declarations:** 0
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)
### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court
**Declarations:** 0
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026
**Declarations:** 0
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts
**Declarations:** 0
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)
### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal
**Declarations:** 0
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)
### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader
**Declarations:** 0
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)
### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges
**Declarations:** 0
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables
**Declarations:** 0
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)
### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court
**Declarations:** 0
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)
### lean/TrialAndRemedialModels.lean — Rule 67 — court fees
**Declarations:** 0
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)
### lean/CriminalAndTariffModels.lean — Rule 54 — criminal proceedings in Provincial and Local Divisions
**Declarations:** 0
**Rule/source references:** [Rule 54, baseline transcription line 5324](../Uniform-Rules-of-Court.md#L5324)
### lean/CriminalAndTariffModels.lean — Rule 55 — Circuit Court criminal process
**Declarations:** 0
**Rule/source references:** [Rule 55, source line 5387](../Uniform-Rules-of-Court.md#L5387)
### lean/CriminalAndTariffModels.lean — Rule 56 — general criminal proceedings
**Declarations:** 0
**Rule/source references:** [Rule 56, source line 5437](../Uniform-Rules-of-Court.md#L5437)
### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship
**Declarations:** 0
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
### lean/CriminalAndTariffModels.lean — Rule 57A — curators under the Prevention of Organised Crime Act
**Declarations:** 0
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)
### lean/CriminalAndTariffModels.lean — Rule 68 — sheriff tariff and account taxation
**Declarations:** 0
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68A — intermediary fees in non-criminal proceedings
**Declarations:** 0
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession
**Declarations:** 0
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
### lean/CriminalAndTariffModels.lean — Rule 69 — legal-practitioner appearance tariff
**Declarations:** 0
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)
### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs
**Declarations:** 0
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)
### lean/CriminalAndTariffModels.lean — Rule 70 tariff entries reproduced in the supplied consolidation
**Declarations:** 0
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)
### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025
**Declarations:** 0
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)
### lean/ScheduleFormCatalogue.lean — Module-level
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — 2026 First Schedule addition — Form 16B
**Declarations:** 0
**Rule/source references:** [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Department-hosted form currency audit
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice
**Declarations:** 0
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set
**Declarations:** 0
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/LocalDivisionDirectiveModels.lean — PD 14 — urgency classification (PDF pp. 10–11)
**Declarations:** 0
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 15 — trial-date allocation (PDF pp. 11–12)
**Declarations:** 0
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 16A — mandatory mediation (PDF p. 13)
**Declarations:** 0
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 18 — judicial case management (PDF pp. 13–16)
**Declarations:** 0
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — PD 23 — exclusive e-justice filing from 13 April 2026
**Declarations:** 0
**Rule/source references:** Cross-cutting framework or catalogue section; exact paragraph-level provenance remains open.
### lean/LocalDivisionDirectiveModels.lean — Eastern Cape Directive 1 of 2025 — Court Online
**Declarations:** 0
**Rule/source references:** [Eastern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2026/Eastern%20Cape%20Division%20Directive%201%20of%202025%20%E2%80%93%20Court%20Online.pdf)
### lean/LocalDivisionDirectiveModels.lean — Mpumalanga amended Practice Directives and Court Online Directive
**Declarations:** 0
**Rule/source references:** [Mpumalanga amended Practice Directives 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/AMENDED_PRACTICE_DIRECTIVES_2025.pdf); [Mpumalanga Court Online Directive 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/Court%20online%20directive%2018-07-2025.pdf)
### lean/LocalDivisionDirectiveModels.lean — KwaZulu-Natal Directive 1 of 2026 — Court Online and CaseLines
**Declarations:** 0
**Rule/source references:** [KZN Directive 1 of 2026](https://www.judiciary.org.za/images/Directives/Directives_2026/KZN%20Court%20Online%20Directives%20%28Final%20June%202026%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Northern Cape Directive 1 of 2025 — Court Online
**Declarations:** 0
**Rule/source references:** [Northern Cape Directive 1 of 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%201%20OF%202025%20%28COURT%20ONLINE%29.pdf)
### lean/LocalDivisionDirectiveModels.lean — Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022
**Declarations:** 0
**Rule/source references:** [Free State Practice Directive 1/2021](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Free_State_Division/Judge_President_Practice_Directive_1-2021.pdf); [Limpopo Practice Directive 6/2022](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Limpopo_Division/Limpopo_Division_of_the_High_Court_Judge_Presidents_Practice_Directive_No.6_of_2022.pdf)
### lean/LocalDivisionDirectiveModels.lean — Gauteng Revised Consolidated Practice Directive 1/2024 and 2025 subsidiary directives
**Declarations:** 0
**Rule/source references:** [Gauteng Revised Consolidated Practice Directive 1/2024](https://www.judiciary.org.za/images/Directives/Directives_-_April_2020/High_Court_of_South_Africa/Gauteng_Division/2024/Revised_Consolidated_Practice_Directive_1_of_2024_-_Court_Operations_in_the_Gauteng_Division.pdf); [Mandatory Mediation Directive 22 April 2025](https://www.judiciary.org.za/images/Directives/Directives_2025/DIRECTIVE%20ON%20MEDIATION%20IN%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Mediation Protocol](https://www.judiciary.org.za/images/Directives/Directives_2025/MEDIATION%20PROTOCOL%20FOR%20THE%20GAUTENG%20DIVISION%20-%2022042025.pdf); [Johannesburg opposed-motion changes](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP182012.20250422lt%20(Changes%20to%20Enrolments'%20Procedure%20and%20Related%20Aspects%20of%20the%20Opposed%20Motion%20Court%20in%20Johannesburg)%20(As%20Amended).pdf); [Johannesburg indexing/pagination directive](https://www.judiciary.org.za/images/Directives/Directives_2025/DJP362012.20251126lt%20(Indexing%20and%20Pagination%20of%20Bundles%20in%20all%20Opposed%20Cases)%2020251203lt%20(as%20amended).pdf)
### lean/RuleSpecificModels.lean — Rule 6(5)(f) — five-court-day set-down and notice deadlines
**Declarations:** 0
**Rule/source references:** [Rule 6(5)(f)(i)–(iii), current consolidated text](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf#page=31); [Rule 1 default court-day computation](../Uniform-Rules-of-Court.md#L310); [GN R.3397/2023, GG 48571, Rule 6(5)(f)(iii) amendment](https://www.gov.za/sites/default/files/gcis_document/202305/48571gon3397.pdf)
### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment
**Declarations:** 0
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)
## Historical Rule 70(10) percentage amendment — GN R.2164/1987
- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.
### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment
**Declarations:** 0
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)
### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess
**Declarations:** 0
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.
### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours
**Declarations:** 0
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.
**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.
### lean/RuleSpecificModels.lean — Rule 5 — edictal citation
**Declarations:** 0
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).
**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.
### lean/RuleSpecificModels.lean — Rule 10A — validity challenges
**Declarations:** 0
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).
**Proof boundary:** captures mandatory joinder of responsible provincial/national executive authorities for a validity challenge and contemporaneous Rules Board notice/document service where a Board rule is challenged. It does not model constitutional standing, jurisdiction or substantive validity.
### lean/ProceduralFramework.lean — Rule 2 — terms, sessions, recess and special sittings
**Declarations:** 0
**Rule/source references:** [Rule 2, Uniform Rules of Court, source transcription lines 358–391](../Uniform-Rules-of-Court.md#L358-L391); the 2021–2036 term-window data is separately represented in the procedural framework.
**Proof boundary:** models Gazette/public-board notice, court-day adjustment of term boundaries, recess suspension and judge availability, and Judge President special-time/place directions. The annual term dates are data-backed separately; complete historic Gazette schedule reconciliation remains open.
### lean/ProceduralFramework.lean — Rule 3 — registrar office hours
**Declarations:** 0
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 392–399](../Uniform-Rules-of-Court.md#L392-L399).
**Proof boundary:** distinguishes ordinary business and notice-of-intention-to-defend hours from the shorter process/other-document filing window, excludes weekends/public holidays from ordinary hours, and preserves exceptional-circumstance and mandatory judge-direction acceptance. Actual registrar practice and division-specific notices remain outside this Rule text model.
### lean/RuleSpecificModels.lean — Rule 4 — service
**Declarations:** 0
**Rule/source references:** [Rule 4, Uniform Rules of Court, source transcription lines 461–738](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L461-L738).
**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.
### lean/RuleSpecificModels.lean — Rule 17 — summons
**Declarations:** 0
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).
**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(1) now models the defendant's notice-of-intention-to-defend trigger and the combined-summons response alternatives, with a 20-court-day deadline computed using the Rule 1 court-day calendar engine; exact 20/21-court-day regression examples are included. Party identity particulars, full clause-level negative coverage, 25-km distance calculation and complete source/version proof remain open.
### lean/RuleSpecificModels.lean — Rule 18 — pleading
**Declarations:** 0
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).
**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, field-separated contract nature/time/place/parties and written-copy requirement, divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Signature routes are mutually exclusive and regression-tested. Death-damages representation now requires the deceased's birth date and a proposition covering every claimant's birth date. Exhaustive Rule 18(12) coverage and full clause-level negative/boundary proof remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation
**Declarations:** 0
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).
**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings
**Declarations:** 0
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.
### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention
**Declarations:** 0
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).
**Proof boundary:** captures declaration, further-particulars, plea, exception/strike-out, reconvention and replication triggers and selected deadlines. Complete Rule 21 costs, Rule 22 deemed admissions/postponement, Rule 23 set-down, Rule 24 alternatives and Rule 25 pleading closure require further refinement.
### lean/RuleSpecificModels.lean — Rules 26–30 — barring, condonation, amendment, closure and irregularity
**Rule/source references:** [Rules 26–30, Uniform Rules of Court, source transcription lines 1970–2130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1970-L2130).
**Declarations:** 110
- def rule28UnopposedAmendmentExpiryFromNotice (L3183)
- def Rule26FiveCourtDaysElapsed (L12288)
- structure Rule26BarFacts (L12361)
- def Rule26AutomaticBar (L12373)
- theorem rule26_agreed_further_period_bar_requires_expiry_and_late_delivery (L12385)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L12437)
- theorem rule26_other_pleading_requires_notice_before_bar (L12445)
- inductive Rule26OtherPleadingDeadlineKind (L12602)
- def Rule26PleadingDeadlineExceeded (L12610)
- def Rule8PrincipalCasePleaDeliveryWithinTenDays (L12622)
- def Rule8PrincipalCasePleaDeadlineExpired (L12632)
- structure Rule8PrincipalCasePleaDateSequence (L12639)
- def Rule8PrincipalCasePleaDefault (L12651)
- def ValidRule8PrincipalCasePleaDateSequence (L12661)
- def Rule26OtherPleadingDeadlineElapsed (L12754)
- structure Rule26OtherPleadingBarSequence (L12781)
- def Rule26OtherPleadingBarFacts (L12793)
- def Rule26OtherPleadingAutomaticBar (L12810)
- theorem rule26_other_pleading_clock_bar_requires_expiry_notice_and_late_delivery (L12814)
- def rule26Rule20OtherPleadingFixture (L12829)
- def rule26Rule8CourtOrderedPleaFixture (L12841)
- def rule26Rule22OtherPleadingFixture (L12849)
- def rule26Rule23AfterReplyFixture (L12855)
- def rule26Rule23AfterReplyDueFixture (L12861)
- structure Rule27ExtensionApplication (L12945)
- def Rule27TimeReliefPermitted (L12960)
- theorem rule27_party_agreement_excludes_rule27_one_court_route (L12964)
- def Rule27TimeReliefOrderCompliant (L12970)
- theorem rule27_court_extension_order_requires_notice_and_good_cause (L12973)
- def Rule27TimeReliefNormativeForce (L12981)
- theorem rule27_court_time_relief_power_is_discretionary (L12983)
- def Rule27LateExtensionPermitted (L12986)
- def Rule27ExpiryConsequencesAdjustmentAvailable (L12989)
- def Rule27ExpiryConsequencesAdjustmentCompliant (L12993)
- def Rule27ExpiryConsequencesAdjustmentNormativeForce (L12998)
- theorem rule27_expiry_consequence_adjustment_is_discretionary (L13000)
- def Rule27CondonationPermitted (L13003)
- def Rule27CondonationOrderCompliant (L13006)
- def Rule27CondonationNormativeForce (L13009)
- theorem rule27_condonation_power_is_discretionary (L13011)
- def Rule27RuleNisiRevivalPermitted (L13014)
- def Rule27RuleNisiRevivalOrderCompliant (L13017)
- def Rule27RuleNisiRevivalNormativeForce (L13021)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L13023)
- theorem rule27_condonation_requires_good_cause (L13026)
- theorem rule27_no_reservice_direction_requires_revival (L13033)
- theorem rule27_expiry_adjustment_requires_late_extension_order (L13040)
- theorem rule27_expiry_recall_requires_extension_order (L13047)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L13054)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L13059)
- def Rule28WithinExpiry (L13238)
- structure Rule28AmendmentProcedure (L13244)
- def Rule28NoticeCompliant (L13322)
- def Rule28ObjectionCompliant (L13327)
- def Rule28ValidObjectionDelivered (L13335)
- def Rule28NoObjectionAsContemplated (L13340)
- def Rule28ObjectionPeriodExpired (L13343)
- def Rule28ConsentDeemed (L13348)
- def Rule28UnopposedAmendmentPermitted (L13352)
- theorem rule28_no_valid_objection_after_expiry_deems_consent (L13358)
- theorem rule28_no_written_objection_after_expiry_deems_consent (L13364)
- theorem rule28_unexpired_objection_period_does_not_deem_consent (L13373)
- def Rule28CourtAuthorisedAmendmentCompliant (L13381)
- def Rule28AmendedPagesDeliveryCompliant (L13388)
- def Rule28SwornStatementAmendmentCompliant (L13394)
- def Rule28ConsequentialAdjustmentCompliant (L13398)
- def Rule28Rule23AndRule30RoutesPreserved (L13405)
- def Rule28CostsLiabilityCompliant (L13409)
- def Rule28GeneralLeaveCompliant (L13413)
- theorem rule28_sworn_statement_amendment_requires_court_leave (L13417)
- theorem rule28_objection_application_must_be_lodged_within_ten_days (L13425)
- def Rule28GeneralLeaveNormativeForce (L13435)
- theorem rule28_general_leave_power_is_discretionary (L13437)
- theorem rule28_costs_fall_on_notifying_party_unless_court_directs_otherwise (L13440)
- theorem rule28_court_costs_override_requires_compliance_with_direction (L13447)
- theorem rule28_affected_party_retains_rule23_and_rule30_routes (L13454)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L13461)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L13468)
- theorem rule28_effected_amendment_requires_delivery_of_each_relevant_page (L13477)
- def Rule29TrialNoticeDateTimely (L13638)
- structure Rule29PleadingsClosureFacts (L13644)
- def Rule29PleadingsClosed (L13677)
- def Rule29TrialNoticeCompliant (L13685)
- def Rule29WrittenAgreementClosureCompliant (L13750)
- theorem rule29_joinder_without_new_matter_and_without_further_pleading_closes_pleadings (L13859)
- theorem rule29_expired_unfiled_replication_or_subsequent_pleading_closes_pleadings (L13867)
- theorem rule29_filed_written_agreement_closes_pleadings (L13874)
- theorem rule29_disagreement_application_and_court_order_close_pleadings (L13881)
- theorem rule29_registrar_must_inform_all_parties_of_allocated_trial_dates (L13889)
- theorem rule29_trial_notice_must_be_delivered_to_all_parties_within_ten_days (L13896)
- theorem rule29_written_closure_agreement_must_be_filed (L13904)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L13910)
- def rule29PleadingsOpenFixture (L13928)
- structure Rule30IrregularProceedingRemedy (L14005)
- def Rule30ApplicationAdmissible (L14022)
- def Rule30CourtRemedy (L14030)
- def Rule30FurtherStepProhibited (L14037)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L14043)
- theorem rule30_application_requires_step_taken_by_another_party (L14048)
- theorem rule30_set_aside_requires_hearing_finding_and_defined_scope (L14054)
- theorem rule30_other_order_requires_hearing_and_finding (L14062)
- theorem rule30_only_extension_application_may_be_taken_before_order_compliance (L14069)
- def rule30RemedyFixture (L14081)
- structure Rule41AMediationClockSuspension (L2800)
- def rule41AMediationClockSuspensionValid (L2807)
- def Rule26PleadingDeadlineExceededWithMediation (L2817)
- def Rule26FiveCourtDaysElapsedWithMediation (L2835)
- structure Rule26MediatedBarSequence (L2913)
- def Rule26MediatedAutomaticBar (L2923)
- theorem rule26_mediated_bar_requires_expired_underlying_clock_notice_and_late_delivery (L2932)
**Proof boundary:** models automatic bar for replication/subsequent pleadings and the five-court-day notice route with the 16 December–15 January exclusion integrated into the calendar count; Rule 27 extension/abridgement after expiry, good cause, discretionary consequence adjustment, condonation and rule nisi revival; Rule 28 amendment notice, objection and unopposed/court-authorised routes; Rule 29 pleadings closure and trial notice; and Rule 30 irregular-step gateways and remedies. Remaining work: integrate the same seasonal calendar into every affected pleading deadline, expand Rule 27 order/terms and all court discretion, and add field-level negative/countermodel evidence.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)
**Declarations:** 38
- structure Rule31ConfessionFacts (L14223)
- def Rule31ConfessionPermitted (L14232)
- def Rule31ConfessionJudgmentApplication (L14238)
- theorem rule31_confession_requires_actual_confession_personal_signature_and_independent_verification (L14243)
- structure Rule31DefaultJudgmentFacts (L14251)
- def Rule31NonLiquidatedDefaultRoute (L14264)
- def Rule31DefaultHearingNoticeCompliant (L14270)
- def Rule31RescissionWithinTwentyDays (L14274)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L14278)
- theorem rule31_default_rescission_window_is_twenty_days (L14284)
- structure Rule31BarredDeclarationFacts (L14289)
- def Rule31BarredDeclarationRoute (L14296)
- theorem rule31_barred_declaration_allows_setdown_and_absolution_or_evidence_based_judgment (L14302)
- structure Rule31RegistrarDefaultJudgment (L14310)
- def Rule31RegistrarRouteCompliant (L14324)
- def Rule31RegistrarReconsiderationCompliant (L14333)
- structure Rule31PaidJudgmentRescission (L14339)
- def Rule31PaidRescissionCompliant (L14349)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L14356)
- inductive Rule32EligibleClaim (L14364)
- structure Rule32SummaryJudgmentApplication (L14371)
- def Rule32ApplicationCompliant (L14385)
- structure Rule32DefenceToSummaryJudgment (L14397)
- def Rule32DefenceEstablished (L14408)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L14418)
- structure Rule33SpecialCase (L14433)
- def Rule33SpecialCaseCompliant (L14449)
- structure Rule33SeparateQuestion (L14461)
- def Rule33SeparateQuestionPermitted (L14475)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L14549)
- structure Rule34OfferOrTender (L14557)
- def Rule34OfferValid (L14579)
- def Rule34AcceptanceTimelyOrAuthorised (L14589)
- def Rule34DefaultEnforcementAvailable (L14594)
- def Rule34WithoutPrejudiceConfidentiality (L14599)
- def Rule34CostsReconsiderationWindow (L14603)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L14607)
- theorem rule34_default_enforcement_requires_five_day_notice (L14617)
**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 34A — interim payments
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)
**Declarations:** 11
- structure Rule34AInterimPaymentFacts (L14748)
- def Rule34AApplicationPermitted (L14775)
- def Rule34AApplicationEvidenceCompliant (L14782)
- def Rule34AInterimPaymentOrderPermitted (L14786)
- def Rule34AOrderDecisionCompliant (L14804)
- theorem rule34a_actual_order_requires_full_application_evidence_and_merits (L14807)
- def Rule34AConfidentialityAndWithdrawal (L14825)
- def Rule34AFinalAdjustmentPermitted (L14837)
- theorem rule34a_final_adjustment_requires_payment_or_interim_payment_order (L14841)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L14848)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L14878)
**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.
### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).
**Declarations:** 13
- structure Rule38WitnessSubpoena (L15714)
- def Rule38WitnessSubpoenaCompliant (L15737)
- def Rule38DocumentProductionCompliant (L15742)
- def Rule38ThingProductionCompliant (L15754)
- structure Rule38AffidavitEvidence (L15767)
- def Rule38AffidavitEvidencePermitted (L15775)
- structure Rule38CommissionEvidence (L15780)
- def Rule38CommissionOrderPermitted (L15801)
- def Rule38CommissionRecordCompliant (L15812)
- structure Rule38AudiovisualEvidence (L15820)
- def Rule38AudiovisualOrderCompliant (L15831)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L15844)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L15851)
**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.
### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
**Declarations:** 16
- structure Rule40IndigentApplication (L15877)
- def Rule40ApplicationEligible (L15907)
- def Rule40RegistrarReferralCompliant (L15911)
- theorem rule40_registrar_refers_financially_qualified_indigent_applicant (L15919)
- def Rule40ContinuationApplicationCompliant (L15930)
- def Rule40FinancialQualificationCompliant (L15935)
- def Rule40PractitionerAppointmentCompliant (L15940)
- def Rule40FreeProcessAndControl (L15949)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L15956)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L15961)
- structure Rule40OpponentChallenge (L15968)
- def Rule40OpponentChallengeCompliant (L15976)
- theorem rule40_opponent_remedy_requires_application_on_notice (L15982)
- structure Rule40CostsDistribution (L15991)
- def Rule40CostsDistributionCompliant (L15999)
- theorem rule40_costs_distribution_prioritises_sheriff_then_taxed_practitioner_fees (L16007)
**Proof boundary:** captures natural-person/no-legal-aid eligibility, registrar referral on application and eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Opponent remedies are explicitly represented as an on-notice challenge with a discretionary court outcome; costs distribution captures optional inclusion of fees/disbursements, sheriff-first priority, taxed practitioner fees next and pro-rata allocation where necessary. Detailed adversarial conditions, remaining costs edge cases and complete source/version review remain open.
### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).
**Declarations:** 17
- structure Rule41WithdrawalFacts (L16020)
- def Rule41WithdrawalPermitted (L16032)
- def Rule41WithdrawalCostsEffect (L16037)
- structure Rule41AbandonmentFacts (L16044)
- def Rule41AbandonmentCompliant (L16056)
- structure Rule41SettlementPerformance (L16067)
- def Rule41SettlementNotificationDuty (L16091)
- def Rule41SettlementJudgmentApplication (L16096)
- structure Rule41SettlementNoticeTimeline (L16238)
- def rule41SettlementNoticeDeadlineSpecification (L16243)
- def rule41SettlementNoticeEarliestHearingDate (L16247)
- def Rule41SettlementNoticeTimelineCompliant (L16252)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L16291)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L16302)
- def rule41SettlementDefault (L16079)
- def Rule41SettlementJudgmentOrderCompliant (L16105)
- theorem rule41_settlement_judgment_requires_eligible_application (L16112)
**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.
### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).
**Declarations:** 34
- structure Rule42RescissionVariation (L16419)
- def Rule42GroundForRelief (L16441)
- def Rule42ApplicationAndNoticeCompliant (L16468)
- theorem rule42_ambiguous_order_variation_limited_to_error (L16549)
- theorem rule42_party_application_requires_notice_to_affected_interests (L16555)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L16561)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L16566)
- structure Rule43MatrimonialInterimRelief (L16693)
- def Rule43ReliefWithinScope (L16726)
- def Rule43ApplicationCompliant (L16732)
- def Rule43RespondentReplyCompliant (L16742)
- def Rule43DefaultBar (L16746)
- def Rule43HearingCompliant (L16749)
- structure Rule43RespondentReplyTimeline (L16764)
- def Rule43RespondentReplyTimelineCompliant (L16768)
- structure Rule43HearingNoticeTimeline (L16773)
- def Rule43HearingNoticeTimelineCompliant (L16903)
- def Rule43CourtDiscretionAvailable (L16962)
- def Rule43VariationPermitted (L16968)
- theorem rule43_respondent_reply_due_within_ten_days (L16974)
- theorem rule43_material_change_allows_variation (L16979)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L16987)
- structure Rule43DispositiveOrder (L16997)
- def Rule43DispositiveOrderCompliant (L17002)
- structure Rule43ServiceAddressDistances (L17026)
- def Rule43ServiceAddressDistancesCompliant (L17030)
- structure Rule44DivorceServiceAndContinuation (L17055)
- def Rule44ServiceCompliant (L17063)
- def Rule44ContinuationEligible (L17070)
- def Rule44PostponedUndefendedProceedingMayContinue (L17076)
- theorem rule44_continuation_requires_undefended_postponed_claim (L17080)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L17085)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L17094)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L17100)
**Proof boundary:** models Rule 42's three grounds, including the separate absence-of-affected-party condition in paragraph (a), conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, registrar/notice duties, discretionary evidence/disposition and variation powers, plus a distinct Rule 43(5) requirement that any non-dismissal order ensure a just and expeditious decision; and Rule 44 personal service, the undefended/postponed eligibility gate, permissive continuation before another court and non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 further evidence/costs edges, Rule 44 service exceptions/full divorce procedure and full amendment/source proof remain open.
### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).
**Declarations:** 31
- structure Rule46ImmovableExecution (L17599)
- def rule46ImmovableExecutionDefault (L17674)
- def Rule46WritMayIssue (L17751)
- def Rule46WritContentCompliant (L17756)
- def Rule46PreferentSaleGate (L17772)
- def Rule46SaleNoticeAndTimingCompliant (L17789)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L17806)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L17813)
- def Rule46ConditionsOfSaleCompliant (L17820)
- def Rule46ConditionsModificationRouteCompliant (L17833)
- def Rule46DistributionCompliant (L17841)
- theorem rule46_writ_requires_movable_return_or_special_executability (L17851)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L17858)
- structure Rule46SheriffSaleAdministration (L17871)
- def Rule46SheriffSaleAdministrationCompliant (L17889)
- structure Rule46PurchaserDefaultAndEviction (L17906)
- def Rule46PurchaserDefaultCompliant (L17921)
- structure Rule46DistributionReview (L17936)
- def Rule46DistributionReviewCompliant (L17954)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L17971)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L17978)
- structure Rule46SheriffEntryForImprovements (L35242)
- def Rule46SheriffEntryCompliant (L35249)
- structure Rule46SaleVenueAuthority (L35289)
- def Rule46SaleVenueAuthorityCompliant (L35296)
- structure Rule46ConditionsAmendmentSubmission (L35326)
- def Rule46ConditionsAmendmentSubmissionCompliant (L35332)
- structure Rule46TransferEffect (L35359)
- def Rule46TransferEffectCompliant (L35366)
- structure Rule46PlanInspectionNotice (L35396)
- def Rule46PlanInspectionNoticeCompliant (L35405)
**Proof boundary:** models the writ gateway, identifiers, attachment/service, sheriff inspection/locksmith threshold, preferent-creditor/reserve-price gate, 45-day sale/special leave, sheriff notices, sale notice content/publication, CPA auction, Form 21 staged conditions, written further/amended conditions to sheriff at least 25 days before sale, conditions modification, sale venue/first-attaching sheriff/good-cause route subject to Rule 46(8)(d), purchaser default/loss report/eviction, transfer against payment and performance with sheriff acts legally effective as if owner, and distribution-plan preparation/notice/inspection at both sheriff and registrar offices with the written-concurrence alternative. Rule 46 remains partial pending full Rule 46A integration, unchanged subrules, detailed preference arithmetic, remaining sale and remedy exceptions, source-version proof and independent review.
### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).
**Declarations:** 27
- def Rule46AttachmentCompliant (L17761)
- structure Rule46AResidentialExecution (L18035)
- def rule46AResidentialExecutionDefault (L18115)
- def Rule46AApplicationCompliant (L18197)
- def Rule46APrimaryResidenceOrderPermitted (L18210)
- def Rule46ARespondentAndHearingCompliant (L18221)
- def Rule46ARespondentResponseCompliant (L18230)
- def Rule46AEvidenceCompliant (L18247)
- def Rule46AReservePriceAndAuctionReview (L18258)
- def Rule46ACondonationPermitted (L18278)
- def Rule46ACourtPowers (L18284)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L18469)
- structure Rule46AApplicantNoticeContent (L34844)
- def Rule46AApplicantNoticeContentCompliant (L34854)
- structure Rule46AAdditionalServiceDirection (L34897)
- def Rule46AAdditionalServiceDirectionCompliant (L34903)
- structure Rule46AHighestBidSaleAfterReserveFailure (L34930)
- def Rule46AHighestBidSaleAfterReserveFailureCompliant (L34938)
- structure Rule46AConditionsOfSaleDirection (L34982)
- def Rule46AConditionsOfSaleDirectionCompliant (L34988)
- theorem rule46a_application_requires_primary_residence_and_alternative_means_assessment (L18296)
- theorem rule46a_primary_residence_order_requires_no_alternative_and_relevant_factors (L18305)
- theorem rule46a_registrar_writ_requires_court_execution_order (L18316)
- structure Rule46AHighestBidSaleOrderFacts (L18327)
- def Rule46AHighestBidSaleOrderCompliant (L18345)
- theorem rule46a_reserve_failure_requires_reconsideration_and_execution_direction (L18366)
- theorem rule46a_highest_bid_sale_order_requires_report_and_consideration (L18379)
**Proof boundary:** models primary-residence identification, alternative means and court-order-before-writ gate; Form 2A, affected-party notice and personal service/authorised alternative; notice content including hearing date, appearance and 10-day affidavit instructions, applicant/respondent address and email/postal/fax requirements; respondent opposition/submission alternatives and affidavit contents; set-down timing; supporting valuation/encumbrance documents and court-called documents; court powers and good-cause condonation; reserve-price factors, five-day sheriff report, mandatory reconsideration and conditional highest-bid sale; additional-party service direction and court-initiated/affected-party conditions-of-sale power. Rule 46A remains partial pending full clause-level adversarial tests, integration with Rule 46(5)(a) entities and execution-sale procedure, source-version proof and independent review.
### lean/RuleSpecificModels.lean — Rule 47 — security for costs
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).
**Declarations:** 16
- structure Rule47SecurityForCosts (L18487)
- def Rule47DemandCompliant (L18514)
- def Rule47CourtApplicationAvailable (L18522)
- def Rule47CourtDefaultRemedyAvailable (L18547)
- def Rule47SecurityFormCompliant (L18553)
- def Rule47RegistrarAmountDecisionFinal (L18558)
- def Rule47RegistrarIncreaseAvailable (L18565)
- theorem rule47_security_demand_requires_grounds_and_amount (L18571)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L18603)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L18610)
- def rule47SecurityDefault (L35442)
- def Rule47ActualApplicationCompliant (L18530)
- def Rule47ActualOrderCompliant (L18539)
- theorem rule47_security_application_is_available_but_not_automatic (L18577)
- theorem rule47_actual_application_requires_trigger_and_available_notice_route (L18585)
- theorem rule47_actual_order_requires_application_power_and_stay_until_compliance (L18594)
**Proof boundary:** models entitlement/desire and prompt demand notice with grounds and amount; final registrar amount determination where only the amount is contested; optional on-notice court application/stay route after contested liability or 10-day non-furnishing; discretionary default remedies only after a reasonable time; registrar-directed form/amount/manner unless court or parties direct otherwise; and increase on beneficiary application, notice and insufficiency with final decision. A reusable false-state fixture and positive/negative regression matrix now exercise each branch. Rule 47A remains a separate model for the legal-aid exemption. Entitlement categories, reasonable-time boundaries, costs consequences and complete source-version proof remain open.
### lean/RuleSpecificModels.lean — Rule 48 — review of taxation
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).
**Declarations:** 14
- structure Rule48TaxationReview (L18619)
- def Rule48ReviewNoticeCompliant (L18660)
- def Rule48TaxingMasterCaseCompliant (L18672)
- def Rule48SubmissionsSequenceCompliant (L18680)
- theorem rule48_optional_submission_route_does_not_force_a_report (L18694)
- def Rule48FurtherInformationCompliant (L18702)
- def Rule48JudicialPowersAvailable (L18711)
- def Rule48CostsDiscretionAvailable (L18717)
- theorem rule48_review_notice_due_within_fifteen_days (L18721)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L18726)
- theorem rule48_stated_case_records_any_finding_of_fact (L18732)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L18738)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L18748)
- def rule48TaxationDefault (L35658)
**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. An integrated false-state fixture and positive/negative regression matrix exercises notice, R100, optional submissions, new-ground limits, further information and judicial/cost powers. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).
**Declarations:** 71
- structure Rule45ExecutionWrit (L18763)
- def Rule45WritIssueCompliant (L18793)
- def Rule45CostsDistributionCompliant (L18800)
- def Rule45MovableAttachmentCompliant (L18806)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L18836)
- def Rule45ThirdPartyClaimRetentionRequired (L18845)
- def Rule45SheriffReturnCompliant (L18849)
- structure Rule45MovableSale (L18852)
- def Rule45MovableSaleCompliant (L18868)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L18881)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L18888)
- structure Rule45IncorporealAttachment (L18910)
- def Rule45IncorporealAttachmentComplete (L18926)
- structure Rule45ThirdPartyInterestAttachment (L18980)
- def Rule45ThirdPartyInterestAttachmentComplete (L18987)
- def Rule45ThirdPartyInterestInspectionPower (L18995)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L19000)
- structure Rule45GarnisheeAttachment (L19007)
- def Rule45GarnisheeAttachmentPermitted (L19036)
- def Rule45GarnisheeReceiptEffect (L19041)
- def Rule45GarnisheeDefaultNoticeRequired (L19045)
- def Rule45GarnisheeShowCauseAvailable (L19048)
- def Rule45GarnisheeUncontestedExecutionPower (L19053)
- def Rule45GarnisheePartDisputeRemedy (L19058)
- def Rule45GarnisheeNoAdmissionRemedy (L19062)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L19075)
- def Rule45GarnisheeAlternativeDispositionPower (L19080)
- def Rule45GarnisheeSafeguards (L19085)
- def rule45GarnisheeDefault (L19091)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L19120)
- theorem rule45_garnishee_default_requires_sheriff_notification (L19126)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L19133)
- structure Rule45SecurityUndertaking (L19231)
- def Rule45SecurityUndertakingCompliant (L19240)
- structure Rule45CustodyAndStorage (L19247)
- def Rule45CustodyAndStorageCompliant (L19255)
- structure Rule45MovableDistribution (L19263)
- def Rule45MovableDistributionCompliant (L19281)
- def Rule45IncorporealInspectionPower (L19299)
- structure Rule45LienAttachment (L19303)
- def Rule45LienAttachmentComplete (L19310)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L19315)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L19322)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L19328)
- def Rule45ThirdPartyRightsCompliant (L19336)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L19377)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L19383)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L19390)
- def rule45MovableDistributionDefault (L19707)
- structure Rule45UntaxedCostsException (L34645)
- def Rule45UntaxedCostsExceptionCompliant (L34653)
- structure Rule45GarnisheeDisproportionateCostChoice (L34689)
- def Rule45GarnisheeDisproportionateCostChoiceCompliant (L34697)
- structure Rule45IncorporealPriorApplication (L34731)
- def Rule45IncorporealAttachmentMayProceedWithoutPriorApplication (L34735)
- structure Rule45UndertakingProductionDuty (L34757)
- def Rule45UndertakingProductionCompliant (L34762)
- structure Rule45LienInspection (L34786)
- def Rule45LienInspectionPower (L34791)
- structure Rule45GarnisheeShowCauseRight (L34808)
- def Rule45GarnisheeShowCauseRightCompliant (L34813)
- theorem rule45_movable_attachment_satisfactory_indemnity_requires_retention (L18824)
- theorem rule45_other_incorporeal_attachment_requires_document_or_certified_diligent_search (L18937)
- theorem rule45_garnishee_no_admitted_liability_requires_dispute_and_trial_or_just_order (L19066)
- structure Rule45SaleProtectionFacts (L19345)
- def Rule45SaleProtectionCompliant (L19350)
- theorem rule45_execution_sale_requires_sale_and_third_party_safeguards (L19355)
- theorem rule45_lien_procedure_is_required_only_for_property_subject_to_lien (L19363)
- theorem rule45_real_right_requires_sale_subject_to_right_or_third_party_consent (L19370)
- def rule45MovableSaleValidFixture (L19435)
- def rule45SaleProtectionDefault (L19451)
**Proof boundary:** models writ/costs alternatives and distribution exclusion, including the specified untaxed-cost exception; sheriff location, satisfaction demand, property-pointing/search sequence, inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 surety/custody and the conditional duty to produce property unless attachment is legally removed; ordinary/perishable sale split and inter-sheriff notices; incorporeal, pledged/leased/conditional-sale interest and lien attachment, including no-prior-application and warrant-exhibition inspection powers; garnishee attachment, receipt, default notification, creditor show-cause right, contested/uncontested remedies, court-cost discretion and disproportionate-cost comparison/alternative powers; distribution, prior hypothec, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, complete source-version proof, sale-timing tension and independent practitioner review remain open. Rule 45(12)(h)–(k) are marked repealed in the supplied text; no reconstruction.
### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).
**Declarations:** 3
- structure Rule45ASuspension (L19905)
- def Rule45ASuspensionPermitted (L19912)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L19916)
**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.
### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).
**Declarations:** 3
- structure Rule1AEJusticeOperationalScope (L19966)
- def Rule1AEJusticeApplies (L19970)
- theorem rule1a_ejustice_applies_only_where_operational (L19973)
**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.
### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).
**Declarations:** 9
- def rule30ADefaultNoticeDeadlineSpecification (L1974)
- def Rule30ATenCourtDaysElapsed (L1984)
- def Rule30ACourtOrderNormativeForce (L2057)
- theorem rule30A_court_order_is_discretionary (L2059)
- structure Rule30AComplianceNotice (L19980)
- def Rule30AQualifyingDefault (L19992)
- def Rule30ANoticeAndApplicationPermitted (L19997)
- def Rule30ACourtRemedies (L20003)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L20007)
**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.
### lean/RuleSpecificModels.lean — Rule 58 — clause-level interpleader model
**Rule/source references:** [Rule 58, source transcription lines 5648–5734](../Uniform-Rules-of-Court.md#L5648-L5734); [Rule 1 court-day definition, source transcription lines 310–357](../Uniform-Rules-of-Court.md#L310-L357)
**Declarations:** 11
- structure Rule58Interpleader (L21868)
- def Rule58InterpleaderNoticePower (L21922)
- def Rule58ExecutionInterpleaderRolesCompliant (L21927)
- def Rule58SubjectMatterSecured (L21933)
- def Rule58NoticeAndAffidavitCompliant (L21946)
- def Rule58ClaimantServiceDetailsCompliant (L21959)
- def Rule58ClaimantDefaultRemedy (L21968)
- def Rule58CourtPowersAndStay (L21978)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L21996)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L22005)
- def rule58InterpleaderFixture (L22013)
### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation
**Rule/source references:** [Rules 59–61, supplied Uniform Rules transcription lines 5735–5810](../Uniform-Rules-of-Court.md#L5735-L5810).
**Declarations:** 26
- structure Rule59SwornTranslatorAdmission (L20016)
- def Rule59AdmissionCompliant (L20039)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L20061)
- theorem rule59_cross_division_recognition_requires_scope_and_registrar_notification (L20071)
- def rule59ValidTranslatorFixture (L20177)
- structure Rule60DocumentTranslation (L20245)
- def Rule60SwornTranslationPrimaFacieEffect (L20260)
- def Rule60SwornTranslationRequired (L20266)
- def Rule60AlternativeTranslationPermitted (L20272)
- def Rule60TranslationCompliant (L20280)
- theorem rule60_nonofficial_document_requires_sworn_or_lawful_alternative (L20309)
- theorem rule60_alternative_admission_requires_exception_competence_and_correctness (L20319)
- structure Rule61InterpreterUse (L20551)
- def Rule61InterpreterRequired (L20565)
- def Rule61CompetenceInquiryPower (L20572)
- def Rule61CompetenceInquiryLawful (L20576)
- def Rule61InterpretationCostsCompliant (L20580)
- theorem rule61_reasonable_request_does_not_compel_inquiry (L20614)
- theorem rule61_inquiry_without_rule61_2_trigger_is_not_authorised (L20634)
- theorem rule61_interpreter_must_be_competent_and_sworn (L20644)
- theorem rule61_official_language_request_uses_party_cost_unless_court_orders_otherwise (L20651)
- theorem rule61_costs_are_not_triggered_without_interpreter_service (L20661)
- def Rule60TranslationWithRule59TranslatorCompliant (L20291)
- theorem rule60_sworn_translation_requires_rule59_admission_and_matching_language_pair (L20299)
- def Rule61InterpretationServiceCompliant (L20597)
- theorem rule61_ununderstood_evidence_requires_employed_competent_sworn_interpreter (L20605)
**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.
### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).
**Declarations:** 27
- structure Rule49CivilAppealLifecyclePre2026 (L20834)
- def Rule49Pre2026LeaveApplicationCompliant (L20862)
- def Rule49Pre2026AppealNoticeCompliant (L20868)
- def Rule49Pre2026CrossAppealCompliant (L20872)
- def Rule49Pre2026NoticeParticularsCompliant (L20875)
- def Rule49Pre2026SetDownAndLapseCompliant (L20878)
- def Rule49Pre2026RecordAndHearingCompliant (L20883)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L20892)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L20901)
- structure Rule49ACriminalFullCourtAppealPre2026 (L20908)
- def Rule49APre2026CriminalAppealCompliant (L20923)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L20934)
- structure Rule50MagistratesCivilAppealPre2026 (L20941)
- def Rule50Pre2026AppealProsecutionCompliant (L20960)
- def Rule50Pre2026SetDownCompliant (L20967)
- def Rule50Pre2026RecordCompliant (L20974)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L20978)
- structure Rule51MagistratesCriminalAppealPre2026 (L20988)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L21008)
- def Rule51Pre2026RecordResponsibilityCompliant (L21015)
- def Rule51Pre2026Section309CNoticeCompliant (L21021)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L21027)
- theorem rule51_pre2026_setdown_requires_judge_president_day_and_notice (L21038)
- theorem rule51_pre2026_record_responsibility_is_representation_sensitive (L21048)
- structure Rule52SupremeCourtAppealRecordPre2026 (L21057)
- def Rule52Pre2026RecordTransmissionCompliant (L21069)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L21079)
**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.
### lean/RuleSpecificModels.lean — Rules 55–57A — circuit process and curatorship
**Rule/source references:** [Rules 55–57A, Uniform Rules of Court, source transcription lines 5387–5647](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5647).
**Declarations:** 29
- inductive Rule55SummonsIssuer (L21090)
- structure Rule55CircuitCourtProcess (L21097)
- def Rule55SummonsIssuerAuthorised (L21129)
- def Rule55ProcessDateSignatureAndDirectionCompliant (L21136)
- def Rule55SummonsProcessCompliant (L21147)
- def Rule55ArrestProcessCompliant (L21153)
- def Rule55WarrantListTransmissionCompliant (L21158)
- def Rule55ProvincialExecutionProcessMayIssue (L21162)
- def Rule55UnpaidFineExecutionCompliant (L21168)
- def Rule55FineReturnCompliant (L21171)
- def Rule55MultiDistrictClerkDutiesCompliant (L21184)
- structure Rule56CriminalServiceAndEvidence (L21189)
- def Rule56PoliceServicePermitted (L21196)
- def Rule56Rule39EvidenceProvisionsApply (L21202)
- structure Rule57CuratorshipApplication (L21205)
- def Rule57InitialApplicationCompliant (L21255)
- def Rule57SupportingEvidenceCompliant (L21445)
- def Rule57CuratorAndMasterReportsCompliant (L21461)
- def Rule57ReleaseApplicationCompliant (L21471)
- def Rule57CuratorBonisExtensionCompliant (L21477)
- theorem rule57_subrule13_applies_subrules_one_to_eleven_mutatis_mutandis (L21481)
- def Rule57ReleaseCourtPowersAvailable (L21489)
- theorem rule57_available_medical_evidence_requires_two_recent_reports (L21619)
- theorem rule57_release_requires_at_least_fifteen_days_notice_to_curator_and_master (L21631)
- theorem rule57_release_master_reports_without_delay_and_comments_to_court (L21637)
- def rule57CuratorshipFixture (L21644)
- structure Rule57APOCAApplication (L21837)
- def Rule57APOCAApplicationCompliant (L21854)
- def Rule57AInterlocutoryApplicationCompliant (L21865)
**Proof boundary:** Partial models for Rule 55 Circuit Court process, Rule 56 optional police service and Rule 39 evidence cross-application, Rule 57 initial curatorship applications and qualified witness/medical evidence, the consultation safeguard before withholding information from the patient, numeric 15-day release notice, prompt Master report/comment and the listed discretionary release-hearing powers, and Rule 57A POCA curator applications. Rule 57 subrules (4), (8)–(11), (14)–(15) and other remaining procedural safeguards remain open; subrule (13)'s curator bonis extension now has an explicit necessary-changes predicate and theorem.
### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).
**Declarations:** 40
- inductive Rule63DocumentKind (L22254)
- structure Rule63ForeignDocumentAuthentication (L22263)
- def Rule63DocumentDefinitionCompliant (L22288)
- def Rule63RecognisedAuthenticationRoute (L22294)
- def Rule63CourtOrPublicOfficeAcceptancePower (L22305)
- def Rule63AuthenticationSufficient (L22310)
- def Rule63MagistratesPowerOfAttorneyExemption (L22324)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L22329)
- def rule63OrdinaryAuthenticationFixture (L22334)
- theorem rule63_actual_signature_acceptance_is_discretionary (L22442)
- structure Rule64RecordsRetention (L22632)
- def Rule64CivilFileDestructionPower (L22647)
- def Rule64CivilFileDestructionPermitted (L22652)
- def Rule64CivilFileDestructionAuthorised (L22657)
- def Rule64ACriminalRecordTransferDue (L22660)
- structure Rule64CivilDestructionTimeline (L22668)
- def Rule64CivilDestructionThreeYearAnniversary (L22673)
- def Rule64CivilDestructionThreeYearsElapsed (L22677)
- structure Rule64ACriminalTransferTimeline (L22688)
- def Rule64ACriminalTransferThirtyYearAnniversary (L22693)
- def Rule64ACriminalTransferThirtyYearsElapsed (L22697)
- def Rule64CivilDestructionDateConsistent (L22708)
- def Rule64ACriminalTransferDateConsistent (L22714)
- theorem rule64_destruction_three_year_flag_matches_last_filing_anniversary (L22720)
- theorem rule64a_transfer_thirty_year_flag_matches_case_disposal_anniversary (L22728)
- theorem rule64a_transfer_requires_actual_thirty_year_anniversary (L22736)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L22795)
- theorem rule64_destruction_power_does_not_compel_authorisation (L22805)
- theorem rule64a_transfer_requires_scope_disposal_and_thirty_years (L22824)
- structure Rule65ForeignCommissioner (L22833)
- def Rule65CommissionerEnrolmentCompliant (L22839)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L22844)
- inductive Rule67AScale (L22852)
- inductive Rule67ACostsFactor (L22861)
- structure Rule67ACostsAwardAndTaxation (L22870)
- def Rule67ACostsTariffCompliant (L22901)
- def Rule67AScaleDeterminationCompliant (L22928)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L22932)
- theorem rule67a_taxing_master_guidelines_are_only_available_for_discretionary_items (L22941)
- def rule67ACostsFixture (L22952)
**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.
### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.
**Declarations:** 9
- inductive Rule71PreservedScheduleEntry (L23129)
- def rule71PreservedScheduleEntries (L23172)
- def rule71ScheduleEntryIsPreserved (L23215)
- theorem rule71_every_schedule_entry_is_preserved (L23218)
- structure Rule71RepealScope (L23223)
- def Rule71RepealApplies (L23230)
- theorem rule71_appended_schedule_exception_preserves_rule (L23237)
- theorem rule71_appended_schedule_has_forty_source_rows (L23249)
- theorem rule71_appended_schedule_entries_are_unique (L23253)
- The Rule 71 model separates the section 46 repealed-law route from the section 43(2)(a), as substituted by section 11, route. Its repeal trigger is limited to rules regulating provincial/local division proceedings and excludes rules expressly preserved in the appended Schedule.
**Source boundary:** Rule 71 text and appended Schedule in Uniform-Rules-of-Court.md; no additional authority introduced.
**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.
**Declarations:** 9  
- The Schedule catalogue enumerates all 40 rows printed under Transvaal, Orange Free State, Cape Province, Natal, Eastern Cape and Griqualand West. A grouped rule range remains one source row; no missing historic text is reconstructed.

- The repeal exception is now represented by an optional member of the exact 40-entry Schedule type, rather than an ungrounded boolean. Every constructor is proved to occur in the preserved-entry list.
### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).
**Declarations:** 32
- structure Rule1BSystemScope (L23518)
- def Rule1BSystemScopeCompliant (L23526)
- theorem rule1b_scope_includes_appeals_and_reviews (L23531)
- structure Rule1BRegisteredUser (L23536)
- def Rule1BRegisteredUserCompliant (L23546)
- structure Rule1BPDFUpload (L23555)
- def Rule1BPDFDocumentCompliant (L23570)
- def Rule1BRegistrarOrCourtMaySendDocuments (L23581)
- def Rule1BNonPDFExhibitCompliant (L23585)
- structure Rule1BHyperlinks (L23589)
- def Rule1BHyperlinkCompliant (L23596)
- structure Rule1BHardCopyUpload (L23602)
- def Rule1BHardCopyCompliant (L23613)
- structure Rule1BSizeAndImageHandling (L23623)
- def Rule1BSegmentationCompliant (L23630)
- def Rule1BImageQualityCompliant (L23635)
- structure Rule1BExhibitRecord (L23638)
- def Rule1BExhibitRecordCompliant (L23646)
- structure Rule1BExistingProceedingTransition (L23652)
- def Rule1BExistingProceedingCompliant (L23659)
- structure Rule1BFilingTimeAndOutage (L23668)
- def Rule1BTimeAndFilingCompliant (L23679)
- def Rule1BOutageFallbackCompliant (L23684)
- structure Rule1BRejectionAndService (L23690)
- def Rule1BRejectionCompliant (L23705)
- def Rule1BServiceMethodCompliant (L23711)
- structure Rule1BServiceDeskAndAdjudication (L23719)
- def Rule1BServiceDeskCompliant (L23731)
- def Rule1BAdjudicationRoute (L23740)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L23744)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L23751)
- theorem rule1b_rejected_document_resubmission_is_one_day (L23758)
**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.
### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).
**Declarations:** 39
- structure Rule68SheriffTariffApplication (L23328)
- def Rule68InFormaPauperisServiceCompliant (L23345)
- def Rule68LeastCostMethodCompliant (L23351)
- def Rule68SheriffFeeDisputeCompliant (L23357)
- def Rule68SheriffAccountTaxationTimely (L23361)
- inductive Rule68Item12ChargeKind (L23368)
- structure Rule68Item12FeeClaim (L23375)
- def Rule68Item12FeeClaimCompliant (L23383)
- theorem rule68_sheriff_account_taxation_request_within_ninety_days (L23396)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L23404)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L23411)
- structure Rule68Item3TravelClaim (L24964)
- def Rule68Item3TravelClaimCompliant (L24972)
- structure Rule68Item3SharedJourneyAllocation (L24985)
- def Rule68Item3SharedJourneyAllocationCompliant (L24994)
- structure Rule68Item4PostageClaim (L25004)
- def Rule68Item4PostageClaimCompliant (L25014)
- inductive Rule68Item5aChargeKind (L25115)
- structure Rule68Item5aFeeClaim (L25122)
- def Rule68Item5aFeeClaimCompliant (L25130)
- structure Rule68Item5bEjectmentFeeClaim (L25146)
- def Rule68Item5bEjectmentFeeClaimCompliant (L25152)
- inductive Rule68Item5cFirstCharges (L25227)
- structure Rule68Item5cFirstFeeClaim (L25234)
- def Rule68Item5cFirstFeeClaimCompliant (L25243)
- inductive Rule68Item5cMiddleChargeKind (L25303)
- structure Rule68Item5cMiddleFeeClaim (L25312)
- def Rule68Item5cMiddleFeeClaimCompliant (L25322)
- inductive Rule68Item5cSaleNoticeChargeKind (L25410)
- structure Rule68Item5cSaleNoticeFeeClaim (L25416)
- def Rule68Item5cSaleNoticeFeeClaimCompliant (L25429)
- inductive Rule68Item5cAuctionServiceKind (L25516)
- structure Rule68Item5cAuctionServiceFeeClaim (L25524)
- def Rule68Item5cAuctionServiceFeeClaimCompliant (L25530)
- structure Rule68Item5cImmovableSaleCommission (L25545)
- def Rule68Item5cImmovableSaleCommissionCompliant (L25552)
- inductive Rule68Item5cPostSaleChargeKind (L25639)
- structure Rule68Item5cPostSaleFeeClaim (L25651)
- def Rule68Item5cPostSaleFeeClaimCompliant (L25666)
**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.
### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).
**Declarations:** 46
- structure Rule49CivilAppealCurrent2026 (L26202)
- def Rule49CurrentLeaveApplicationCompliant (L26247)
- def Rule49CurrentSetDownCompliant (L26253)
- def Rule49CurrentLapseCompliant (L26268)
- def Rule49CurrentRecordDeliveryCompliant (L26277)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L26286)
- def Rule49CurrentHeadsAndNoticeCompliant (L26292)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L26299)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L26306)
- theorem rule49_current_no_setdown_means_appeal_lapses (L26322)
- structure Rule49ACriminalAppealCurrent2026 (L26329)
- def Rule49ACurrentAddressNoticeCompliant (L26364)
- def Rule49ACurrentRecordAndFeeCompliant (L26383)
- def Rule49ACurrentWrittenArgumentCompliant (L26399)
- def Rule49ACurrentSetDownCompliant (L26411)
- def Rule49ACurrentRecordResponsibility (L26417)
- theorem rule49a_current_unrepresented_notice_may_be_sent_to_registrar_or_dpp (L26423)
- structure Rule50MagistratesAppealCurrent2026 (L26433)
- def Rule50CurrentSetDownCompliant (L26491)
- def Rule50CurrentRecordCompliant (L26535)
- def Rule50CurrentHeadsCompliant (L26556)
- theorem rule50_current_appellant_setdown_application_is_within_forty_days (L26564)
- theorem rule50_current_respondent_fallback_is_before_sixty_days_and_in_like_manner (L26573)
- theorem rule50_current_appellant_address_requirements (L26586)
- theorem rule50_current_respondent_address_requirements (L26597)
- theorem rule50_current_application_deems_appeal_prosecuted (L26609)
- theorem rule50_current_record_has_2026_ejustice_or_conventional_copy_route (L26620)
- structure Rule51CriminalAppealCurrent2026 (L26628)
- def Rule51CurrentNoticeServiceCompliant (L26700)
- def Rule51CurrentSection309CNoticeCompliant (L26716)
- def Rule51CurrentIntegratedCompliant (L26812)
- theorem rule51_current_integrated_case_requires_all_rule_51_compliance_dimensions (L26819)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L26829)
- structure Rule52SupremeCourtAppealCurrent2026 (L26839)
- def Rule52CurrentAppellantCopyFeeCompliant (L26868)
- def Rule52CurrentRecordTransmissionCompliant (L26879)
- theorem rule52_abbreviated_record_requires_party_consent_sufficient_parts_certification_and_whole_record_power (L26908)
- theorem rule52_registrar_poverty_determination_requires_final_decision (L26919)
- theorem rule52_free_copy_requires_final_poverty_determination (L26927)
- theorem rule52_current_section319_record_has_one_certified_sca_copy (L26935)
- theorem rule52_current_sections316_318_require_six_sca_copies (L26944)
- structure Rule49AAppellantRecordCopyChoice (L35850)
- def Rule49AAppellantRecordCopyChoiceCompliant (L35859)
- def rule49AWrittenArgumentFixture (L35921)
- theorem rule51_current_section309c_notice_requires_ten_days_or_both_agreements (L37371)
- theorem rule51_current_section309c_hand_delivery_requires_registrar_receipt_proof (L37381)
**Rule49 current:**
**Rule49A current:**
**Rule50 current:**
**Rule51 current:**
**Rule52 current:**
**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.
### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).
**Declarations:** 13
- structure Rule53ReviewRecordAccessCurrent2026 (L27052)
- def Rule53CurrentNoticeServiceCompliant (L27073)
- def Rule53CurrentRecordDispatchCompliant (L27077)
- def Rule53CurrentRegistrarAccessCompliant (L27082)
- def Rule53CurrentApplicantRecordPortionsCompliant (L27093)
- def Rule53CurrentTranscriptionCostsCompliant (L27101)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L27106)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L27111)
- def rule53CurrentRecordAccessFixture (L27123)
- theorem rule53_current_transcription_costs_are_allocated_if_incurred (L27144)
- theorem rule53_current_email_access_fallback_requires_chosen_service_address (L27179)
- theorem rule53_current_hardcopy_fallback_requires_charge_and_delivery (L27188)
- theorem rule53_current_applicant_must_return_record_portions_by_permitted_channel (L27197)
**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and conditional transcription-cost allocation only where costs are incurred. Positive and negative branch proofs cover each registrar-to-applicant access route, charge and e-Justice failure, and each applicant-to-registrar return route. Full interactions with access permissions, service and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model
**Rule/source references:** [Rule 3A, source transcription lines 401–460](../Uniform-Rules-of-Court.md#L401-L460).
**Declarations:** 13
- structure Rule3AAdvocateAdmission (L27279)
- def Rule3AInitialApplicationCompliant (L27316)
- def Rule3ASupplementalDocumentsCompliant (L27347)
- def Rule3AOathCompliant (L27352)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L27358)
- theorem rule3a_admission_requires_oath_or_affirmation (L27366)
- theorem rule3a_initial_bundle_must_meet_six_week_deadline (L27373)
- theorem rule3a_prior_attorney_certificate_must_meet_six_week_deadline (L27381)
- theorem rule3a_applicant_affidavit_must_meet_six_week_deadline (L27390)
- theorem rule3a_identity_verification_affidavit_must_meet_six_week_deadline (L27398)
- theorem rule3a_bar_or_society_service_must_meet_six_week_deadline (L27406)
- theorem rule3a_identity_verification_affidavit_requires_qualified_examiner (L27414)
- theorem rule3a_supplemental_service_excludes_paragraph_b_and_ba_material (L27421)
**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The printed amendment/version chain requires further source proof. No external statutory dependency is imported; any dependency outside the permitted source documentation remains unresolved.
### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).
**Declarations:** 10
- structure Rule16AAmicusApplication (L27489)
- def Rule16AConstitutionalNoticeCompliant (L27514)
- def Rule16AConsentAdmissionCompliant (L27521)
- def Rule16AContestedAdmissionCompliant (L27528)
- def Rule16AOppositionCompliant (L27536)
- def Rule16ACourtControl (L27540)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L27546)
- theorem rule16a_contested_route_requires_service_on_all_parties (L27553)
- theorem rule16a_contested_route_requires_inability_to_obtain_consent (L27563)
- theorem rule16a_court_may_amend_only_terms_agreed_in_writing (L27570)
**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.
### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).
**Declarations:** 5
- structure Rule47ALegalAidSecurity (L27579)
- def Rule47ASecurityExemptionApplies (L27588)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L27601)
- def Rule47ASecurityExemptionCompliant (L27595)
- theorem rule47a_demand_alone_does_not_displace_legal_aid_exemption (L27608)
**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.
### lean/RuleSpecificModels.lean — Rule 68 tariff item 5(d)–(e) — movable execution and possession
**Rule/source references:** [Rule 68 tariff items 5(d)–(e), supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
**Declarations:** 5
- def rule68MovablePercentageFeeHundredths (L39296)
- def rule68MovableWritSaleCommissionHundredths (L39299)
- structure Rule68MovablePropertyAndPossessionTariff (L39304)
- def Rule68MovablePropertyAndPossessionTariffCompliant (L39375)
- def rule68MovablePropertyAndPossessionFixture (L39451)
**Proof boundary:** models item 5(d)(i) and (vii) as 9% of the relevant payment with R100 minimum and R974 maximum; (ii) abortive attachment attempt at R100; (iii) withdrawal/stay before attachment at R32; (iv) attachment at R223; (v) R26 first notice and R16 for each additional identical notice; (vi) 3% of the lesser of attached-property value and writ amount, capped at R672; (viii) 9% of money taken in execution, capped at R974; (ix) sale-advertisement preparation at R100; (x) 9% on the first R15,000 or part and 6% thereafter, capped at R634; (xii) third-party claim/release commission protection and the written-direction exception; (xiii) insurance only where necessary and directed in writing, with R53 inclusive fee plus reimbursement of the premium paid. Percentage values are represented in hundredths of a cent to preserve exact arithmetic without inventing a rounding convention. Item 5(d)(xi) is printed as an ellipsis in the supplied source and is deliberately not reconstructed. Item 5(e)(i) requires the continuous and necessary presence of each officer, employed and paid by the sheriff solely to retain possession, and caps a reasonable inclusive fee at R185 per officer per day; (ii) permits only reasonable and necessary removal/storage expenses and reasonable animal stabling/feeding charges; (iii) permits necessary livestock-tending expenses; (iv) permits R8 per day only where no officer is left, no security bond is taken and the attached property remains under sheriff supervision. Positive and negative tests cover the percentage floors/caps, notice aggregation, lesser-value basis, third-party release exception, insurance premium, officer-presence definition, daily cap, ancillary expenses and no-officer/no-bond supervision route. Sole source is the supplied Rule 68 tariff text in Uniform-Rules-of-Court.md; no external source is introduced. Rule 68 remains Partial.

### lean/RuleSpecificModels.lean — Rule 68 tariff items 6–17 — remaining sheriff charges
**Rule/source references:** [Rule 68 tariff items 6–17, supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
**Declarations:** 3
- structure Rule68RemainingTariffItems (L39787)
- def Rule68RemainingTariffItemsCompliant (L39843)
- def rule68RemainingTariffItemsFixture (L39895)
**Proof boundary:** item 6(a) inventory and stocktaking at R185 per hour or part; item 6(b) necessary inventory assistance at a reasonable inclusive daily fee capped at R185; item 7 returns at R61 per original process, limited to one person per original and providing the return copy when requested; item 8 bail/suretyship/indemnity instrument at R36; item 9 models necessity and A4-page count but deliberately leaves the rate unresolved because the supplied text prints the amount as “8,.0”; item 10 is an ellipsis in the supplied text and remains unmodelled; item 11 criminal-session attendance at R148 per hour or part, capped at R672 per day; item 12 necessary non-formal letters/faxes/e-mails at R27 each, excluding formal letters accompanying process or returns; item 13 necessary telephone attendance at R24 each; item 14 necessary fax/e-mail transmission or receipt at R10 per page, represented separately from telephone attendance; item 15 actual bank charges only; item 16 Rule 58 interpleader at R937; item 17 R330 additional urgent/after-hours charge only on the mandator's written instruction for an item 2 or item 5 service/execution, irrespective of success, payable by the mandator unless the court orders otherwise. Urgency is same-day or within 24 hours of written instruction; after-hours means before 07:00 or after 19:00 Monday–Friday, or Saturday, Sunday or public holiday. Tests cover hourly/day caps, per-process person limit, exact fixed charges, formal-letter exclusion, actual bank charges, Rule 58 gate, 24-hour and after-hours boundaries, payer allocation and the fee's independence from service success. Sole source is the supplied Rule 68 tariff in Uniform-Rules-of-Court.md; no external source is introduced.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.
**Declarations:** 7
- structure Rule68AIntermediaryAllowance (L27617)
- def Rule68AAppearanceFeeCompliant (L27644)
- def Rule68ATransportAllowanceCompliant (L27649)
- def Rule68ASubsistenceAllowanceCompliant (L27672)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L27685)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L27691)
- def rule68ARegressionFixture (L41351)
**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain unresolved unless the relevant rate source is already included directly in the permitted Uniform Rules source documentation. Nine new positive/negative regression fixtures test the 9-hour daily appearance cap, least-cost public transport, private-transport mileage conditions, the 24-hour subsistence boundary, and the supporting-document requirement for shorter absences.
### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.
**Declarations:** 17
- structure Rule69AdvocateTariffApplication (L27704)
- def Rule69MultiplePractitionerFeesCompliant (L27734)
- def Rule69ScaleFeeCompliant (L27739)
- def Rule69AppearanceFeeCompliant (L27748)
- def Rule69ReservationFeeCompliant (L27768)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L27867)
- theorem rule69_item_three_work_requires_quarter_hour (L27874)
- theorem rule69_claimed_reservation_fee_requires_charge_and_within_seven_days (L27885)
- def rule69ReservationFeeFixture (L27900)
- def Rule67A69MultiplePractitionerFeesCompliant (L28020)
- theorem rule67a69_multiple_practitioner_fee_claim_requires_rule69_court_authorisation (L28056)
- theorem rule67a69_multiple_practitioner_bill_requires_cost_order_indication (L28064)
- inductive Rule69QuarterHourWorkKind (L27934)
- structure Rule69QuarterHourCharge (L27945)
- def rule69QuarterHourUnitsForMinutes (L27950)
- def Rule69QuarterHourChargeCompliant (L27953)
- theorem rule69_unopposed_application_charge_has_one_hour_minimum (L27959)
**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. Typed charge records round positive elapsed minutes upward to 15-minute units and enforce the unopposed one-hour minimum as at least four units; boundary and underclaim regressions cover the minute conversion. No monetary rate is invented for Rule 69(8)(3). Rule 69(3)–(6) remain ellipses in the supplied transcription, and the full tariff source/version and exception audit remain open.
### lean/RuleSpecificModels.lean — Rule 70(3B)–(4) — taxation inspection and hearing notice
**Rule/source references:** [Rule 70(3B)–(4), supplied source text](../Uniform-Rules-of-Court.md#L6524); [Rule 1 court-day definition, same supplied source](../Uniform-Rules-of-Court.md#L1).
**Declarations:** 6
- structure Rule70TaxationNoticeProcedure (L28460)
- def Rule70TaxationNoticeProcedureCompliant (L28484)
- theorem rule70_taxation_requires_due_notice_and_ten_day_hearing_notice_unless_exception (L28512)
- theorem rule70_pre_enrolment_notice_requires_ten_day_inspection_window (L28525)
- theorem rule70_opposition_notice_requires_items_and_brief_reasons (L28538)
- def rule70TaxationNoticeFixture (L28547)
**Proof boundary:** models the pre-enrolment Form 26-style notice, 10-court-day inspection opportunity, 10-court-day opposition period with item/reason particulars, the always-required due Rule 70(3B) notice, Rule 70(4)'s separate 10-court-day hearing notice and its three exceptions, and the restricted absence-proceeding route. Seasonal taxation restrictions under Rule 70(3C) remain separately modelled. Remaining Rule 70(1)–(10) conditions and full tariff audit remain open.
### lean/RuleSpecificModels.lean — Rule 70(5)–(5A) — taxing-master discretion and misconduct
**Rule/source references:** [Rule 70(5)–(5A), supplied source text and inline annotations](../Uniform-Rules-of-Court.md#L6524).
**Declarations:** 5
- structure Rule70TaxingMasterDiscretionAndMisconduct (L28620)
- def Rule70TaxingMasterDiscretionAndMisconductCompliant (L28645)
- theorem rule70_tariff_departure_requires_exceptional_inequity (L28674)
- theorem rule70_wasted_costs_require_failure_or_withdrawal (L28682)
- def rule70TaxingMasterDiscretionFixture (L28689)
**Proof boundary:** models extraordinary/exceptional and inequitable tariff departure; the enumerated complexity/time/subject-matter/amount factors; wasted-cost triggers and consideration of appropriate facts/circumstances; the de bonis propriis attorney order; and the three misconduct response routes, including judge-in-chambers referral/report and contempt conditions. Remaining Rule 70 subrules and tariff catalogue proof remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.
**Declarations:** 19
- structure Rule16RepresentationStatus (L28810)
- def Rule16InitialRepresentationNoticeCompliant (L28840)
- def Rule16TerminationNoticeCompliant (L28844)
- def Rule16ServiceAddressEffect (L28853)
- def Rule16AttorneyWithdrawalNoticeCompliant (L28860)
- def Rule16FormerClientAddressAndCosts (L28868)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L28876)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L28883)
- theorem rule16_service_address_change_preserves_prior_valid_service (L28895)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L28905)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L28913)
- theorem rule16_no_further_attorney_requires_rule16_2b_address_particulars (L28955)
- structure Rule16Rule40TerminationGateway (L31330)
- def Rule16Rule40TerminationGatewayValid (L31334)
- theorem rule16_party_termination_is_subject_to_rule40 (L31339)
- structure Rule16IntegratedTermination (L31345)
- def Rule16IntegratedTerminationCoherent (L31349)
- def ValidRule16IntegratedTermination (L31354)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L31360)
**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.
### lean/RuleSpecificModels.lean — Rule 7 — current authority-to-act model
**Rule/source references:** [Rule 7, source transcription lines 1019–1060](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1060).
**Declarations:** 13
- structure Rule7AuthorityToAct (L28981)
- def Rule7AuthorityDisputeCompliant (L29004)
- def Rule7AuthorityAfterDisputeCompliant (L29010)
- def Rule7AppealPowerCompliant (L29016)
- def Rule7PowerExecutionCompliant (L29021)
- def Rule7StateAttorneyExemption (L29027)
- def Rule7AppealPowerWithStateAttorneyExemptionCompliant (L29033)
- def CourtMayPostponeRule7HearingToEstablishAuthority (L29037)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L29043)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L29050)
- theorem rule7_no_authority_dispute_means_no_dispute_deadline_condition (L29058)
- theorem rule7_dispute_requires_person_acting_for_party (L29067)
- theorem rule7_state_attorney_exemption_satisfies_appeal_power_gate (L29074)
**Proof boundary:** models the current Rule 7 authority challenge, dispute and post-dispute proof, appeal set-down and advocate-instruction power, power execution, State Attorney exemption, postponement discretion and actor-specific proof consequences. The separate CivilActionSequenceModels Rule 7 declarations remain a legacy parallel abstraction; no outside authority is used.

### lean/RuleSpecificModels.lean — Rule 19 — notice of intention to defend
**Rule/source references:** [Rule 19, source transcription lines 1721–1783](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1783); [Rule 1 court-day definition, lines 310–357](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L310-L357).
**Declarations:** 24
- structure Rule19CalendarDay (L29080)
- def Rule19VacationDay (L29087)
- def Rule19CountableCourtDay (L29091)
- def countRule19NoticeDays (L29097)
- def Rule19OrdinaryNoticeWithinTenDays (L29100)
- def rule19ExampleCalendarWindow (L29103)
- structure Rule19NoticeToDefend (L29112)
- def Rule19OrdinaryNoticeCompliant (L29145)
- def Rule19StateNoticeCompliant (L29150)
- def Rule19ServiceAddressCompliant (L29154)
- def Rule19ServiceMethodCompliant (L29160)
- theorem rule19_address_service_invalid_when_personal_service_required (L29164)
- def Rule19AlternativeServiceCompliant (L29172)
- def Rule19WrittenFaxEmailConsentCompliant (L29176)
- def Rule19CourtMayGrantAlternativeServiceConsent (L29180)
- def Rule19CourtConsentOrderCompliant (L29184)
- def Rule19CourtConsentNormativeForce (L29189)
- theorem rule19_court_consent_power_is_discretionary (L29191)
- theorem rule19_court_grant_requires_request_refusal_application_and_just_terms (L29194)
- def Rule19LateNoticeAndCosts (L29202)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L29207)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L29218)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L29222)
- theorem rule19_late_notice_after_default_application_carries_costs (L29230)
**Proof boundary:** models the Rule 19(1) section 24 opaque exception, executable 10-court-day clock excluding the inclusive 16 December–15 January vacation, defendant/attorney delivery, 20-court-day State minimum and shorter-period authorisation, service address/contact requirements, personal-service override, alternative-service election, defendant-requested written fax/e-mail consent, refusal/failure and discretionary court-consent route on just terms, non-waiver, and late-notice costs. Official-capacity category detail, 25-km calculation, field-level negatives and historical/source-version proof remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).
**Declarations:** 15
- structure Rule38ARefereeReferral (L29271)
- def Rule38AReferralPermitted (L29294)
- def Rule38AWrittenConsentCompliant (L29297)
- def Rule38AReferralApplicationCompliant (L29305)
- def Rule38ARemunerationCompliant (L29311)
- theorem rule38a_referral_requires_written_party_consent (L29314)
- theorem rule38a_referee_powers_require_court_confirmation (L29319)
- def Rule38ACompleteReferralContractCompliant (L29328)
- theorem rule38a_complete_referral_requires_written_consent_and_referee_consent (L29335)
- theorem rule38a_no_remuneration_agreement_requires_court_fixing_route (L29343)
- structure Rule38AReferralDecision (L44960)
- def Rule38AReferralDecisionCompliant (L44964)
- theorem rule38a_actual_referral_order_requires_complete_referral_contract (L44969)
- def rule38AReferralDecisionValidFixture (L44976)
- def rule38ACompleteReferralValidFixture (L29350)
**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.
### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).
**Declarations:** 14
- structure Rule39TrialProcedure (L29419)
- def rule39TrialProcedureDefault (L29492)
- def Rule39PlaintiffDefaultRemedy (L29567)
- def Rule39DefendantDefaultRestriction (L29584)
- def Rule39PlaintiffAbsentRemedyCurrent (L29591)
- def Rule39SplitOnusCompliant (L29602)
- def Rule39TrialRecordCompliant (L29614)
- def Rule39OnusRulingCompliant (L29630)
- theorem rule39_onus_ruling_requires_opening_application_and_argument (L29636)
- theorem rule39_later_onus_change_requires_prior_ruling (L29643)
- def Rule39TranscriptAccessCompliant (L29650)
- def Rule39TransferAndCostsCompliant (L29655)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L29665)
- theorem rule39_trial_record_includes_evidence_and_objections (L29675)
**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.
### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
**Declarations:** 16
- structure Rule40OpponentRemedyAndCosts (L29684)
- def rule40OpponentRemedyAndCostsDefault (L29705)
- def Rule40OpponentApplicationCompliant (L29727)
- def Rule40IndigentCostsDistributionCompliant (L29734)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L29748)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L29756)
- structure Rule40IndigentApplicationAndPractitionerProcess2022 (L29828)
- def rule40IndigentProcessDefault (L29864)
- def Rule40IndigentEligibilityCompliant (L29901)
- def Rule40ContinuationApplicationCompliant2022 (L29906)
- def Rule40PractitionerReferralCompliant (L29914)
- def Rule40ReplacementPractitionerPermitted (L29926)
- def Rule40FinancialLodgementCompliant (L29931)
- def Rule40IndigentDocumentsHeadedCompliant (L29944)
- def Rule40RegistrarRosterCompliant (L29948)
- def Rule40PractitionerConductCompliant (L29954)
**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).
### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.
**Declarations:** 45
- structure Rule41AMediationProcess2025 (L30068)
- inductive Rule41AMediationDirectionActor (L30113)
- structure Rule41AMediationJudicialDirection (L30128)
- def Rule41AMediationJudicialDirectionPermitted (L30132)
- theorem rule41a_judicial_direction_requires_prejudgment (L30136)
- def Rule41AMediationReferralPermitted (L30158)
- def Rule41AMediationConsiderationMayBeDirected (L30161)
- def Rule41AMediationCommencementCompliant (L30166)
- def Rule41AMediationSuspensionAndDurationCompliant (L30173)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L30184)
- def Rule41AMediationConfidentialityCompliant (L30192)
- def Rule41AMediationCompletionAndMinuteCompliant (L30199)
- def Rule41AMediationSettlementAndFeesCompliant (L30223)
- def rule41AMediationDefault (L30495)
- def rule41AMediationNoticeDefault (L30647)
- theorem rule41a_mediation_after_trial_start_requires_leave (L30664)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L30672)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L30679)
- def Rule41AMediationSettlementRule41Bridge (L30978)
- inductive Rule41AMediationExtensionActor (L30122)
- structure Rule41AMediationContract2025 (L30240)
- def Rule41AMediationContractCompliant (L30245)
- theorem rule41a_extension_actor_is_limited_to_judge_or_court (L30262)
- theorem rule41a_contract_binds_directed_consideration_to_authorised_actor_and_prejudgment (L30267)
- theorem rule41a_integrated_contract_preserves_voluntary_referral (L30276)
- def rule41AMediationThirtyDayDeadlineSpecification (L30293)
- def rule41AMediationFiveDayOutcomeMinuteSpecification (L30297)
- def rule41AMediationFiveDayExtensionNoticeSpecification (L30301)
- def rule41AMediationThirtyDayExpiry (L30305)
- def rule41AMediationEventWithinCourtDayDeadline (L30311)
- structure Rule41AMediationCalendarFacts (L30319)
- def Rule41AMediationConclusionWithinThirtyDays (L30332)
- def Rule41AMediationConcludedBeforeThirtyDays (L30338)
- def Rule41AMediationOutcomeMinuteWithinFiveDays (L30347)
- def Rule41AMediationExtensionNoticeWithinFiveDays (L30353)
- def Rule41AMediationCalendarCompliant (L30363)
- def Rule41AMediationCalendarProcessCompliant (L30384)
- def Rule41AMediationContractWithCalendarCompliant (L30403)
- theorem rule41a_unextended_mediation_must_conclude_within_thirty_court_days (L30409)
- theorem rule41a_outcome_minute_must_be_filed_within_five_court_days (L30417)
- def rule41aCalendarOrdinaryFixture (L30424)
- def rule41aCalendarExtensionFixture (L30464)
- def rule41AMediationIntegratedNoReferralFixture (L30577)
- def rule41AMediationDirectedConsiderationNoAgreementFixture (L30603)
- theorem rule41a_mediation_settlement_enforcement_uses_rule41_five_day_notice (L30986)
**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.
### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.
**Declarations:** 4
- structure Rule9RepealStatusEvidence (L31051)
- def Rule9RepealStatusRecorded (L31056)
- def Rule9PrimaryRepealSourceVerified (L31060)
- theorem rule9_is_not_modelled_as_current_operative_text (L31063)
**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.
**Declarations:** 11
- structure Rule8SummonsCall (L23778)
- def ValidRule8SummonsCall (L23783)
- inductive Rule8AppearanceCapacity (L23791)
- structure Rule8DefendantAppearance (L23797)
- def ValidRule8DefendantAppearance (L23802)
- structure Rule8IntegratedCase (L23805)
- def Rule8IntegratedCaseCoherent (L23822)
- def ValidRule8IntegratedCase (L23870)
- theorem rule8_integrated_case_preserves_all_component_obligations (L23886)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L23904)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L23922)
**Proof boundary:** encloses the summons, explicit payment-or-appearance call, typed defendant appearance, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).
**Declarations:** 30
- inductive Rule10ClaimRelationshipMode (L23942)
- structure Rule10PlaintiffJoinder (L23949)
- def Rule10PlaintiffJoinderPermitted (L23958)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L23966)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L23971)
- structure Rule10CauseOfActionJoinder (L23978)
- def Rule10CauseOfActionJoinderPermitted (L23981)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L23985)
- structure Rule10DefendantJoinder (L23990)
- def Rule10DefendantJoinderPermitted (L23996)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L24001)
- structure Rule10TrialDisposition (L24006)
- def Rule10ValidTrialDisposition (L24016)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L24023)
- structure Rule10CostsPowers (L24034)
- def Rule10CostsOrdersAuthorised (L24054)
- def Rule10CostsNormativeForce (L24077)
- theorem rule10_costs_orders_are_discretionary_powers (L24079)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L24082)
- theorem rule10_plaintiff_joinder_uses_any_one_or_more_entitlement (L24091)
- theorem rule10_joint_several_defendant_cost_order_preserves_one_payer_discharge (L24097)
- structure Rule10SeparateTrialApplication (L24104)
- def Rule10SeparateTrialOrderValid (L24112)
- def Rule10SeparateTrialNormativeForce (L24119)
- theorem rule10_separate_trial_power_is_discretionary (L24121)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L24124)
- theorem rule10_successful_defendant_excess_recovery_requires_joint_several_order_and_overpayment (L24147)
- theorem rule10_successful_defendant_shortfall_requires_inability_to_recover (L24155)
- theorem rule10_plaintiff_cost_joint_several_order_preserves_one_payer_discharge (L24162)
- theorem rule10_plaintiff_cost_excess_recovery_requires_overpayment (L24169)
**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.
### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).
**Declarations:** 6
- structure Rule13IntegratedProceeding (L24401)
- def Rule13IntegratedProceedingCoherent (L24409)
- def ValidRule13IntegratedProceeding (L24442)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L24455)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L24469)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L24479)
**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.
### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 27
- structure Rule14Interpretation (L24523)
- def Rule14InterpretationValid (L24532)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L24540)
- structure Rule14PartnerParticularsTimingAndNotice (L24548)
- def Rule14PartnerParticularsTimingValid (L24559)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L24571)
- structure Rule14PartnerStatusAndEstoppel (L24583)
- def Rule14PartnerStatusAndEstoppelValid (L24591)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L24596)
- def Rule14StatusDeterminationNormativeForce (L24600)
- theorem rule14_status_determination_power_is_discretionary (L24602)
- theorem rule14_form8_service_deems_person_a_party (L24605)
- structure Rule14ExecutionAfterEntityAssets (L24611)
- def Rule14ExecutionAfterEntityAssetsValid (L24620)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L24630)
- structure Rule14ReciprocalApplications (L24640)
- def Rule14ReciprocalApplicationsValid (L24650)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L24662)
- structure Rule14AssociationParticularsTiming (L24671)
- def Rule14AssociationParticularsTimingValid (L24679)
- theorem rule14_association_particulars_due_within_ten_days (L24687)
- structure Rule14Rule21CrossReference (L24693)
- def Rule14Rule21CrossReferenceValid (L24698)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L24703)
- structure Rule14DissolutionContinuationFacts (L24710)
- def Rule14DissolutionContinuationForAssociationMemberValid (L24717)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L24725)
**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.
### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 8
- structure Rule14IntegratedProceeding (L24763)
- def Rule14IntegratedProceedingCoherent (L24774)
- def ValidRule14IntegratedProceeding (L24808)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L24831)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L24855)
- theorem rule14_private_execution_requires_completed_entity_execution_and_unpaid_balance (L24886)
- theorem rule14_dissolution_continuation_requires_identified_persons (L24895)
- theorem rule14_entity_kind_matches_partnership_or_firm_flag (L24903)
**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.
### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).
**Declarations:** 25
- structure Rule15SubstitutionNoticeService (L31072)
- def Rule15SubstitutionNoticeValid (L31086)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L31100)
- theorem rule15_post_hearing_notice_requires_leave (L31107)
- structure Rule15SubstitutionConsequences (L31113)
- def Rule15SubstitutionConsequencesValid (L31118)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L31124)
- structure Rule15RepresentativeSuccessionEffect (L31131)
- def Rule15RepresentativeSuccessionEffectValid (L31139)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L31147)
- structure Rule15ReviewApplicationAndOrders (L31156)
- def Rule15ReviewApplicationValid (L31166)
- def Rule15ReviewOrdersValid (L31172)
- theorem rule15_review_orders_require_an_application (L31183)
- theorem rule15_terms_require_a_review_order (L31191)
- def Rule15ReviewNormativeForce (L31199)
- theorem rule15_review_power_is_discretionary (L31201)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L31204)
- structure Rule15IntegratedPartyChange (L31212)
- def Rule15IntegratedPartyChangeCoherent (L31219)
- def ValidRule15IntegratedPartyChange (L31242)
- theorem rule15_integrated_party_change_preserves_component_obligations (L31252)
- theorem rule15_application_bundle_requirement_is_conditional (L31280)
- theorem rule15_trial_bundle_requirement_is_conditional (L31289)
- theorem rule15_review_application_is_valid_on_twentieth_day (L31316)
**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.
### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).
**Declarations:** 9
- structure Rule19ElectronicConsentApplication (L31377)
- def Rule19ElectronicConsentApplicationValid (L31388)
- def Rule19ElectronicConsentNormativeForce (L31400)
- theorem rule19_court_electronic_consent_is_discretionary (L31402)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L31405)
- structure Rule19IntegratedNotice (L31415)
- def Rule19IntegratedNoticeCoherent (L31419)
- def ValidRule19IntegratedNotice (L31428)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L31438)
**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.
### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences
**Rule 20 — declaration receipt condition. Declarations:** 0  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)
**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 3  
- theorem rule21_trial_conclusion_requires_own_motion_necessity_review (L9128)
- theorem rule21_unnecessary_request_costs_must_be_disallowed (L9135)
- theorem rule21_unnecessary_reply_costs_must_be_disallowed (L9143)
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)
**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 2  
- theorem rule22_omitted_factual_allegations_are_deemed_admitted (L9763)
- theorem rule22_detailed_evidence_requires_every_factual_allegation_to_be_represented (L10069)
**Rule/source references:** [Rule 22, source line 1831](../Uniform-Rules-of-Court.md#L1831)
**Rule 23 — no pleading over after exception or strike-out. Declarations:** 0  
**Rule/source references:** [Rule 23, source line 1868](../Uniform-Rules-of-Court.md#L1868)
**Rule 24 — additional title for joined persons. Declarations:** 0  
**Rule/source references:** [Rule 24, source line 1911](../Uniform-Rules-of-Court.md#L1911)
**Rule 25 — joinder of issue as denial. Declarations:** 0  
**Rule/source references:** [Rule 25, source line 1941](../Uniform-Rules-of-Court.md#L1941)
**Proof boundary:** supplements the existing Rule 20–25 models with the receipt condition that starts the Rule 20 declaration period; mandatory post-trial disallowance of unnecessary further-particulars costs and the separate discretion to award wasted costs; Rule 22 postponement and discretionary judgment on any non-extinguished portion where no other defence is raised; Rule 23's no-pleading-over consequence; Rule 24's continuing additional title after leave to join other persons; and Rule 25's effect of a general joinder of issue as a denial of material allegations not specifically addressed. These models remain partial pending exhaustive exceptions, integration and adversarial tests.
### lean/RuleSpecificModels.lean — Rules 26–30 — supplementary consequences
**Rule/source references:** [Rules 26–30, source lines 1970–2111](../Uniform-Rules-of-Court.md#L1970).
**Rule 26 — seasonal pleading-time exclusion. Declarations:** 3
- inductive Rule25PleadingDeadlineKind (L12459)
- def Rule25CourtDaysElapsed (L12465)
- def Rule26Rule25DeadlineElapsed (L12474)
- structure Rule26Rule25BarSequence (L12485)
- def Rule26Rule25AutomaticBar (L12492)
- theorem rule26_rule25_clock_bar_enters_rule26_ipso_facto_branch (L12497)
- def rule26Rule25BarFixture (L12509)
- def rule26BarFactsFromRule25Fixture (L12574)
- def rule28AmendmentFixture (L13283)
- def Rule29Rule25BarClosureCompliant (L13758)
- def Rule25Rule29BareJoinderCompliant (L13774)
- theorem rule25_rule29_bare_joinder_closes_pleadings (L13781)
- def rule29BareJoinderClosureFixture (L13791)
- def rule29Rule25BarClosureFixture (L13809)
- structure Rule26PleadingRecessClock (L14163)
- def Rule26PleadingClockCompliant (L14168)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L14172)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L14178)
- def Rule27ExtensionNormativeForce (L14185)
- structure Rule28AmendmentCostConsequence (L14190)
- def Rule28AmendmentCostsCompliant (L14196)
- def Rule28CourtLeaveNormativeForce (L14200)
- def Rule30CourtRemedyNormativeForce (L14214)
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 1  
- theorem rule27_extension_power_is_discretionary (L14187)
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
**Rule 28 — amendment costs and leave discretion. Declarations:** 2
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L14202)
- theorem rule28_court_leave_to_amend_is_discretionary (L14211)
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 1  
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L14216)
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.
**Rule 29 — Rule 25 closure and trial set-down integration. Declarations:** 1
- theorem rule29_rule25_automatic_bar_closes_pleadings (L13764)
### lean/RuleSpecificModels.lean — Rule 50 — prosecution, cross-appeal lapse and hearing allocation
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 13
- structure Rule50AppealProsecutionAndCrossAppeal2026 (L36179)
- def ValidRule50AppealProsecutionAndCrossAppeal2026 (L36190)
- theorem rule50_appeal_not_prosecuted_within_sixty_days_lapses (L36214)
- theorem rule50_prosecution_of_appeal_prosecutes_noted_cross_appeal (L36223)
- theorem rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application (L36232)
- theorem rule50_timely_cross_appeal_hearing_application_preserves_cross_appeal (L36243)
- structure Rule50HearingAllocationAndReciprocalSetDown2026 (L36251)
- def ValidRule50HearingAllocationAndReciprocalSetDown2026 (L36265)
- theorem rule50_registrar_must_wait_for_record_compliance_before_setdown (L36281)
- theorem rule50_hearing_date_requires_forty_days_or_written_consent (L36288)
- theorem rule50_setdown_notice_requires_twenty_days_to_parties_and_clerk (L36296)
- theorem rule50_appeal_setdown_notice_also_sets_down_pending_cross_appeal (L36304)
- theorem rule50_cross_appeal_setdown_notice_also_sets_down_pending_appeal (L36312)
**Proof boundary:** adds the 60-day appeal prosecution/lapse condition; the automatic prosecution of a duly noted cross-appeal when the main appeal is prosecuted; the 20-day post-lapse cross-appeal hearing-date preservation route; the registrar's prohibition on assigning a hearing date before Rule 50(7)(a)–(c) compliance; the 40-day minimum hearing lead time subject to written consent of all parties; the 20-day written set-down notice to parties and originating clerk; and reciprocal set-down effect for a pending appeal/cross-appeal. This is a source-bounded extension, not completion of Rule 50: record-content/version branches, heads-of-argument edges, urgent directions, full historical amendment proof, integrated date tests and independent review remain open.
### lean/RuleSpecificModels.lean — Rule 50 — current record delivery and omission safeguards
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 11
- structure Rule50CurrentRecordDelivery2026 (L36504)
- def ValidRule50CurrentRecordDelivery2026 (L36518)
- theorem rule50_ejustice_record_must_be_filed_and_served_electronically (L36532)
- theorem rule50_offline_record_requires_two_registrar_copies (L36539)
- theorem rule50_additional_offline_copies_require_registrar_request_and_judge_count (L36546)
- structure Rule50RecordOmissionAndSpecialCase2026 (L36555)
- def ValidRule50RecordOmissionAndSpecialCase2026 (L36571)
- theorem rule50_merits_affecting_formal_documents_cannot_be_omitted (L36589)
- theorem rule50_other_record_omissions_require_no_merits_bearing_and_filed_written_consent (L36597)
- theorem rule50_court_may_require_entire_original_record (L36606)
- theorem rule50_special_case_requires_exclusive_point_of_law_and_party_agreement (L36613)
**Proof boundary:** models the substituted electronic/offline record delivery branches; the registrar-requested additional offline copies for appeals heard by more than two judges; completeness, index, certification and retained record-format requirements; omission of formal documents only where they do not affect the merits and with an omission list; written, signed and filed party consent for other omissions with no bearing on the appeal point; the court's power to require the entire original record; and the exclusive-point-of-law/party-agreement special-case route. This does not close the historical version chain, detailed positive/negative copy-count tests, the heads-of-argument/urgent-direction branches or independent review.
### lean/RuleSpecificModels.lean — Rule 50 — heads of argument and urgent directions
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 9
- structure Rule50HeadsOfArgument2026 (L36643)
- def ValidRule50HeadsOfArgument2026 (L36652)
- theorem rule50_appellant_heads_and_authorities_due_fifteen_days_before_hearing (L36661)
- theorem rule50_respondent_heads_and_authorities_due_ten_days_before_hearing (L36668)
- theorem rule50_three_additional_heads_copies_required_when_ejustice_unavailable (L36675)
- structure Rule50UrgentAppealDirection2026 (L36683)
- def ValidRule50UrgentAppealDirection2026 (L36692)
- theorem rule50_urgent_direction_requires_consultation_and_time_and_manner (L36700)
- theorem rule50_non_merits_formal_documents_must_be_omitted (L36891)
**Proof boundary:** captures the appellant's 15-day and respondent's 10-day heads/authorities delivery requirements; the three additional registrar copies for each party only when e-Justice is not operational; and the Judge President's discretionary urgent-treatment direction, conditioned on consultation and specification of disposal time and manner. This does not certify the full Rule 50 history or close the remaining integrated date, exception, source-image and independent-review work.
### lean/RuleSpecificModels.lean — Rule 49A — historical local-division routing version boundary
**Rule/source references:** [Rule 49A, supplied historical source lines 4986–5041](../Uniform-Rules-of-Court.md#L4986-L5041); [GN R.6975/2025 current-version summary](CURRENT_RULE_SOURCE_BASELINE.md); [GN R.6975/2025 source record](../AMENDMENT_REGISTER.md#L26).
**Declarations:** 6
- inductive Rule49ARoutingVersion2026 (L36994)
- structure Rule49ALocalDivisionRouting2026 (L36999)
- def ValidRule49ALocalDivisionRouting2026 (L37007)
- theorem rule49a_current_2026_version_does_not_carry_historical_local_division_routing (L37020)
- theorem rule49a_historical_full_court_direction_requires_dpp_and_appellant_notice (L37027)
- theorem rule49a_historical_no_full_court_direction_requires_provincial_registrar_notice (L37044)
**Proof boundary:** retains the historical Rule 49A(1)(c) Witwatersrand Local Division routing as a pre-30 January 2026 version, including the Judge President's full-court direction and the alternative registrar notification routes. The 2026 current version explicitly does not carry that historical routing obligation. Positive historical branches and a negative current-version case are executable. This does not complete the remaining Rule 49A statutory exceptions or independent source/practitioner review.
### lean/RuleSpecificModels.lean — Rule 49A(1)(b) — opaque section 316(5)(b) dependency
**Rule/source references:** [GN R.6975/2025 Rule 49A amendment, Gazette p. 34](../AMENDMENT_REGISTER.md#L26); [current Rule 49A version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 3
- structure Rule49ASection3165bRecordGate2026 (L37116)
- def ValidRule49ASection3165bRecordGate2026 (L37120)
- theorem rule49a_section3165b_condition_required_for_full_court_record_route (L37126)
**Proof boundary:** makes the express Rule 49A(1)(b) “subject to section 316(5)(b)” dependency visible as an opaque premise only when the section 315(3) full-court record route is invoked. The contents of the Criminal Procedure Act provision are not imported or assumed. Positive, negative and inapplicable-route examples are included. The external statutory condition remains unresolved within the user's source boundary until that instrument is directly included in the repository's authorised source documentation.
### lean/RuleSpecificModels.lean — Rule 52(1)(c) — section 319 abbreviated/full record boundary
**Rule/source references:** [Rule 52, supplied source lines 5225–5280](../Uniform-Rules-of-Court.md#L5225-L5280); [GN R.6975/2025 Rule 52 current-version overlay](CURRENT_RULE_SOURCE_BASELINE.md); [amendment source record](../AMENDMENT_REGISTER.md#L26).
**Declarations:** 4
- structure Rule52Section319AbbreviationAndWholeRecord2026 (L37427)
- def ValidRule52Section319AbbreviationAndWholeRecord2026 (L37435)
- theorem rule52_section319_without_agreed_abbreviation_transmits_whole_record (L37446)
- theorem rule52_supreme_court_call_for_whole_section319_record_must_be_satisfied (L37453)
**Proof boundary:** models the full-record default where appellant and State have not agreed to an abbreviated record; the agreement, sufficiency and certification conditions for an abbreviated record; the Supreme Court of Appeal's retained power to call for the whole record; and the obligation to transmit the whole record when that power is exercised. The existing six-copy sections 316/318 route is unchanged. Positive and negative branch witnesses are executable. Rule 52 remains Partial pending full historical source/version proof, all copy/fee exceptions and independent review.
### lean/RuleSpecificModels.lean — Rule 54(5) — Circuit Court registrar-office exception
**Declarations:** 1
- def rule54CircuitCourtSubpoenaFixture (L37687)
**Rule/source references:** [repository Rule 54 primary-source proof note](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note), recording GN R.7531/2026, GG 54757, Rule 54(5).
**Proof boundary:** demonstrates that the registrar-office issue requirement is conditional on the subpoena being for a court other than a Circuit Court. A non-Circuit Court route with no registrar-office issue is rejected; the Circuit Court route remains admissible without that condition. Rule 54 remains Partial.
### lean/ScheduleFormCatalogue.lean — Rule 55 — eight-subrule regression fixture
**Declarations:** 1
- def rule55CircuitCourtProcessFixture (L669)
**Rule/source references:** [Rule 55, supplied consolidation lines 5387–5434](../Uniform-Rules-of-Court.md#L5387-L5434).
**Proof boundary:** shared valid baseline fixture for positive and negative witnesses over all eight Rule 55 subrules; test examples are intentionally not counted as declarations.
### lean/RuleSpecificModels.lean — Rule 70(1)–(3A), (6)–(9) — taxation scope, indemnity, VAT, copying and page rules
**Rule/source references:** [Rule 70(1)–(3A), (6)–(9), supplied source lines 6526–6673](../Uniform-Rules-of-Court.md#L6526-L6673).
**Declarations:** 7
- structure Rule70ScopeIndemnityAndCopying (L37883)
- def Rule70ScopeIndemnityAndCopyingCompliant (L37918)
- def rule70ScopeCopyingFixture (L37952)
- theorem rule70_taxing_master_scope_excludes_other_empowered_officer (L37987)
- theorem rule70_earlier_mandate_preserves_prior_taxation_provisions (L37996)
- theorem rule70_requested_taxation_material_must_be_necessary (L38003)
- theorem rule70_vat_addition_requires_chargeability (L38010)
**Proof boundary:** models the bill's litigious-work/attorney-capacity scope and the exclusion where another officer is empowered to tax; preservation of prior taxation provisions for work pursuant to a pre-promulgation mandate; the taxing master's discretionary call for necessary records; the necessary/proper indemnity threshold and enumerated exclusions against the opposing party; VAT only where chargeable; prohibition of unnecessary brief duplication; discretionary copying only for documents reasonably required; reduction/disallowance where printed forms could reasonably reduce copying; separate remuneration for each necessarily engaged attorney for work necessarily done; and the 250-word page minimum excluding First Schedule forms, counting each four figures as one word. Tests cover each conditional boundary, including the 16-figure/246-word and 15-figure/246-word page edge. This does not prove the appended tariff's item rates or historical/current rate transition; those remain separately open. Sole source is Rule 70 and its inline annotations in Uniform-Rules-of-Court.md; no external authority has been added.

### lean/RuleSpecificModels.lean — Rule 70(10) — historical tariff date transitions
**Rule/source references:** [Rule 70(10) and its inline amendment annotations, supplied source lines 6675–6686](../Uniform-Rules-of-Court.md#L6675-L6686).
**Declarations:** 8
- inductive Rule70HistoricalTariffTreatment (L38116)
- def rule70HistoricalTariffTreatmentForAct (L38123)
- theorem rule70_act_on_1989_commencement_date_uses_prior_tariff (L38137)
- theorem rule70_act_after_1989_commencement_receives_seventy_percent_increase (L38141)
- theorem rule70_act_on_1991_commencement_date_remains_in_seventy_percent_period (L38145)
- theorem rule70_act_after_1991_commencement_receives_one_hundred_percent_increase (L38149)
- theorem rule70_act_on_1993_tariff_change_date_remains_in_prior_period (L38153)
- theorem rule70_act_after_1993_tariff_change_uses_r974_tariff_only (L38157)
**Proof boundary:** classifies the historical treatment of an act by the act's date: the prior tariff through 10 March 1989; 70% increase after that commencement date; 100% increase after 1 November 1991; and only the R974 tariff for acts after 1 July 1993. Exact-day and first-day-after boundary theorems prove the transitions. This models the express Rule 70(10) historical treatment only; it does not reconstruct missing tariff schedules or prove the monetary value of any historical item. Sole source is Rule 70(10) and the inline amendment annotations in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff Sections A–D and F — fixed-rate item catalogue
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
**Declarations:** 6
- inductive Rule70AttorneyTariffUnit (L38164)
- inductive Rule70AttorneyTariffFixedItem (L38173)
- def rule70AttorneyTariffFixedRateCents (L38195)
- def rule70AttorneyTariffFixedUnit (L38275)
- theorem rule70_attorney_tariff_fixed_rates_are_source_exact (L38289)
- theorem rule70_attorney_tariff_fixed_units_are_source_exact (L38321)
**Proof boundary:** records the fixed per-unit amounts and charging units for Section A items 1–9; Section B items 1–3; Section C items 1–2; Section D items 1, 2 and 7; and Section F items 1–2. Rates are represented in cents to avoid floating-point ambiguity. The catalogue deliberately does not invent entries for the source's omitted/ellipsis Section D item 4, and does not flatten discretionary, percentage, actual-cost, cross-rule or conditional items into fixed amounts. Those special tariff rules remain outstanding.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff — variable, discretionary and bill-of-costs conditions
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
**Declarations:** 5
- def rule70FiveMinuteUnits (L38356)
- structure Rule70AttorneyTariffSpecialConditions (L38359)
- def Rule70AttorneyTariffSpecialConditionsCompliant (L38428)
- theorem rule70_five_minute_or_part_units_round_up (L38514)
- def rule70AttorneyTariffSpecialFixture (L38526)
**Proof boundary:** formalises the Section A item 11 travel/waiting cap and necessary reasonable conveyance; Section D item 3 actual telephone cost plus attorney/candidate five-minute-or-part units; Section D item 5 witness expense and preparation-fee conditions; Section D item 6 15% increase only under a Rule 67A(4)(a) costs order and as allowed at taxation; Section E item 1's 11% bill-drawing fee and its taxed/untaxed base; Section E item 2's 11%/6%/3% progressive taxation-attendance bands; Section E item 3 third-party drafting certificate, refusal/denial triggers and strict greater-than-20% item-or-amount threshold; and the R322 minimum for each of items 1 and 2. Tests include five-minute rounding, travel caps, telephone arithmetic, witness preparation, 15% uplift, percentage and minimum-fee boundaries. Source is only the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 tariff Rule 69 cross-reference and Section B notes
**Rule/source references:** [Rule 70 appended Tariff, Sections A item 10 and B items 1–3, supplied source lines 6690–6812](../Uniform-Rules-of-Court.md#L6690-L6812).
**Declarations:** 4
- structure Rule70AttorneyTariffCrossReferenceAndSectionB (L38956)
- def Rule70AttorneyTariffCrossReferenceAndSectionBCompliant (L38968)
- theorem rule70_section_b_attorney_work_uses_section_b_not_rule_69 (L38982)
- def rule70AttorneyTariffCrossReferenceFixture (L38989)
**Proof boundary:** Section A item 10 applies the Rule 69 tariff where an attorney appears or performs another advocate function under the Legal Practice Act. Section B Note 2 gives precedence to the Section B fee where an attorney performs work listed in Section B, and excludes the Rule 69 fee for that work. Section B Note 1 requires the number of dispatched letters and total amount charged to be specified; individual particulars need not be itemised, and the underlying papers must be available for inspection by the opposing party and taxing officer if correctness is disputed. Sole source is the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — GN R.6753/2025 Rule 70 replacement tariff overlay — effective 28 November 2025
**Rule/source references:** [GN R.6753/2025, GG 53572, 24 October 2025, as recorded in the repository's amendment/source documentation](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 5
- inductive Rule70AttorneyTariffVersion (L38213)
- def rule70AttorneyTariffRateCents (L38218)
- def rule70TelephoneTimeRateCents (L38239)
- def rule70MinimumBillFeeCents (L38247)
- theorem rule70_november_2025_replacement_tariff_rates_are_source_exact (L39039)
**Proof boundary:** preserves the 4 July 2025 base tariff and adds a separately named 28 November 2025 version. The replacement overlay records Section A attorney/candidate rates R440/R137 per quarter-hour; Section B R177/R440/R177 per page; Section C R89 per page and R440/R137 per quarter-hour; Section D R8 per A4 page, R440/R137 per quarter-hour, R148/R45 per five minutes and R2 per upload page; Section E minimum R350 per item for items 1 and 2; and Section F R874 per warrant and R219 per reissue. The 15% Section D6 uplift and Section E percentage bands are unchanged. Tests prove all fixed-rate item identities, telephone rates, minimum fee, travel cap, telephone calculation and minimum-fee boundary under the November 2025 version. The source-confirmed Section D4 ellipsis remains unfilled. Source is the GN R.6753 amendment fact record already included in AMENDMENT_REGISTER.md and CURRENT_RULE_SOURCE_BASELINE.md; no additional source introduced.




### lean/RuleSpecificModels.lean — Rule 70 tariff item-specific work and document conditions
**Rule/source references:** [Rule 70 appended tariff, Sections B–D](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 4
- structure Rule70AttorneyTariffWorkScope (L39161)
- def Rule70AttorneyTariffWorkScopeCompliant (L39188)
- def rule70AttorneyTariffWorkScopeFixture (L39213)
- theorem rule70_tariff_work_scope_requires_item_specific_work (L39240)
**Proof boundary:** separates necessary-copy, paper-only scanning, arranged translation, checked/verified/described portal upload, formal-document exclusions, necessary-document, letter, perusal and sorting/pagination conditions. The entries are indexed to the existing Rule 70 text and GN R.6753 source facts already documented in the repository.
### lean/RuleSpecificModels.lean — Rule 70 Section E percentage-fee arithmetic
**Rule/source references:** [Rule 70 appended tariff, Section E items 1–2](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 3
- def rule70SectionEBillDrawingFeeHundredthsOfCent (L38255)
- def rule70SectionETaxationAttendanceFeeHundredthsOfCent (L38259)
- theorem rule70_section_e_percentage_fees_are_exact_piecewise_amounts (L38265)
**Proof boundary:** Section E item 1 is represented as exactly 11% of the applicable attorney-fee base (fees as charged when untaxed, or allowed on taxation when taxed). Item 2 is represented as 11% of the first R10,000 or portion, 6% of the next R10,000 or portion, and 3% of the balance. Values are retained in hundredths of a cent, so no rounding convention absent from the source is invented. Boundary evaluations cover zero, both bracket transitions, and amounts immediately beyond each transition.
### lean/SouthAfricanUniformRules.lean — Rules 1–6 foundational and service models
**Rule/source references:** [Uniform Rules transcription, Rules 1–6](../Uniform-Rules-of-Court.md); [Rule 4 clause-closure audit](RULE4_SERVICE_COMPLETION_AUDIT.md); [Rule 5 edictal-citation audit](RULE5_EDICTAL_CITATION_AUDIT.md); [Rule 6 applications audit](RULE6_APPLICATIONS_AUDIT.md)
**Declarations:** 254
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

**Declarations:** 1
- theorem rule32_application_includes_associated_interest_and_costs_if_claimed (L14424)


### lean/CivilActionSequenceModels.lean — Rule 32 and current declaration reconciliation

**Rule/source references:** [Rule 32, supplied source lines 2252–2353](../Uniform-Rules-of-Court.md#L2252-L2353).

**Declarations:** 14
- structure Rule32SummaryJudgmentOutcome (L506)
- def Rule32LeaveToDefendOutcomeCompliant (L512)
- def Rule32SummaryJudgmentPowerAvailable (L517)
- theorem rule32_established_defence_requires_leave_and_action_to_proceed (L521)
- theorem rule32_no_established_defence_allows_summary_judgment_power (L529)
- structure Rule32SplitDefendantDisposition (L536)
- def Rule32SplitDispositionCompliant (L547)
- theorem rule32_mixed_defendant_disposition_requires_both_orders (L557)
- theorem rule32_part_claim_disposition_preserves_paid_balance (L564)
- def Rule32CostsOrderCompliant (L605)
- theorem rule32_evidence_limits_prohibit_cross_examination (L615)
- theorem rule32_leave_terms_are_unconditional_or_court_imposed (L622)
- theorem rule32_cost_stay_or_attorney_client_order_requires_statutory_ground (L630)
- theorem rule32_post_trial_attorney_client_costs_require_refusal_success_and_unreasonable_defence (L642)


**Declarations:** 14


### lean/RuleSpecificModels.lean — Rule 33 separate-question and agreed-law proof inventory

**Rule/source references:** [Rule 33(4)–(6), supplied source lines 2354–2435](../Uniform-Rules-of-Court.md#L2354-L2435).

**Proof boundary:** separates the court's own-motion route from the party-application route, preserving the duty to order separate disposal on application unless separate determination is inconvenient; records post-decision judgment/directions and agreed-facts question-of-law route.

**Declarations:** 6
- theorem rule33_party_application_requires_separate_disposal_unless_inconvenient (L14483)
- theorem rule33_separate_question_requires_pending_action_and_convenience (L14491)
- structure Rule33DecisionConsequences (L14497)
- def Rule33DecisionConsequencesCompliant (L14502)
- structure Rule33AgreedLawQuestion (L14520)
- def Rule33AgreedLawQuestionCompliant (L14527)



### lean/RuleSpecificModels.lean — Rule 34 comprehensive safeguards

**Rule/source references:** [Rule 34, supplied source lines 2398–2490](../Uniform-Rules-of-Court.md#L2397-L2477).

**Proof boundary:** covers the notice content, acceptance, enforcement, alternate notice-address, without-prejudice, costs and disclosure-sanction conditions directly stated in Rule 34.

**Declarations:** 5
- structure Rule34ComprehensiveSafeguards (L14628)
- def Rule34ComprehensiveSafeguardsCompliant (L14668)
- theorem rule34_notice_requires_all_parties_and_costs_disclosure (L14702)
- theorem rule34_late_acceptance_requires_written_consent_or_court_order_and_fair_conditions (L14711)
- theorem rule34_without_prejudice_offer_is_not_disclosed_before_judgment (L14722)


### lean/RuleSpecificModels.lean — Rule 34A further-application and adjustment models

**Rule/source references:** [Rule 34A, supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Proof boundary:** captures good cause for further applications, the reasonable-proportion ceiling on interim payments, and final adjustment/recovery routes in Rule 34A(3)–(10).

**Declarations:** 14
- structure Rule34AFurtherApplication (L14922)
- def Rule34AFurtherApplicationPermitted (L14927)
- theorem rule34a_further_application_requires_good_cause (L14931)
- structure Rule34AQuantifiedPayment (L14938)
- def Rule34AQuantifiedPaymentCompliant (L14948)
- theorem rule34a_interim_payment_must_not_exceed_reasonable_proportion_cap (L14956)
- structure Rule34ACompositeOrderFacts (L14968)
- def Rule34ACompositeOrderCompliant (L14972)
- theorem rule34a_composite_order_enforces_qualifying_application_and_quantified_cap (L14978)
- structure Rule34AFinalAdjustment (L14992)
- def Rule34AFinalAdjustmentCompliant (L15004)
- theorem rule34a_adjustment_requires_prior_payment_or_order_justness_and_permitted_timing (L15017)
- theorem rule34a_court_adjustment_order_must_be_just (L15029)
- def rule34aCompositeOrderFixture (L43890)
**Proof boundary:** captures good cause for further applications, the reasonable-proportion ceiling on interim payments, and final adjustment/recovery routes in Rule 34A(3)–(10).



### lean/RuleSpecificModels.lean — Rule 35 affidavit and Form 15 response proofs

**Rule/source references:** [Rule 35, supplied source lines 2556–2724](../Uniform-Rules-of-Court.md#L2556-L2724).

**Proof boundary:** strengthens the sworn Form 11 discovery affidavit and distinguishes the three Rule 35(12) Form 15 response routes for inspection, objection, and sworn non-possession/whereabouts.

**Declarations:** 2
- theorem rule35_discovery_affidavit_must_be_sworn_and_form11 (L500)
- theorem rule35_pleading_reference_notice_requires_a_defined_response_route (L505)


### lean/RuleSpecificModels.lean — Rule 36 second examination and property inspection

**Rule/source references:** [Rule 36(5), (5A), (6)–(7), supplied source lines 2725–2850](../Uniform-Rules-of-Court.md#L2725-L2850).

**Proof boundary:** models the second/final medical examination trigger, examination of a death-damages claimant on request where health is alleged relevant, and property inspection/examination including the 10-day availability ceiling and judge referral.

**Declarations:** 8
- structure Rule36SecondMedicalExamination (L15125)
- def Rule36SecondMedicalExaminationPermitted (L15131)
- theorem rule36_second_medical_examination_is_final_and_requires_necessity (L15138)
- structure Rule36DeathClaimantExamination (L15147)
- def Rule36DeathClaimantExaminationRequired (L15153)
- structure Rule36PropertyInspection (L15159)
- def Rule36PropertyInspectionCompliant (L15172)
- theorem rule36_property_inspection_availability_is_capped_at_ten_days (L15183)


### lean/RuleSpecificModels.lean — Rule 36 conditional objections and report requirements

**Rule/source references:** [Rule 36(2)–(8), supplied source lines 2725–2850](../Uniform-Rules-of-Court.md#L2725-L2850).

**Proof boundary:** distinguishes objection-specific alternatives and confirms that examination reports are written and state results/opinions.

**Declarations:** 3
- theorem rule36_place_date_or_time_objection_requires_alternative (L15106)
- theorem rule36_expense_objection_requires_increased_amount_particulars (L15114)
- theorem rule36_report_must_be_written_and_contain_results_and_opinions (L15217)


### lean/RuleSpecificModels.lean — Rule 37 pre-trial minutes and judge conference

**Rule/source references:** [Rule 37(2)–(11), supplied source lines 2851–2965](../Uniform-Rules-of-Court.md#L2851-L2965).

**Proof boundary:** corrects defendant notice as a fallback after plaintiff default, routes disagreement over conference arrangements to the Registrar, expands the minutes checklist through Rule 37(6)(l), and represents judge-conference confidentiality, directions and minute filing.

**Declarations:** 12
- theorem rule37_defendant_notice_is_fallback_after_plaintiff_default (L15435)
- theorem rule37_disagreement_on_conference_arrangements_goes_to_registrar (L15443)
- structure Rule37PreTrialMinutesContent (L15482)
- def Rule37PreTrialMinutesContentCompliant (L15497)
- theorem rule37_minutes_require_referee_and_document_proof_record (L15513)
- structure Rule37JudgeConferenceSafeguards (L15521)
- def Rule37JudgeConferenceSafeguardsCompliant (L15537)
- def rule37JudgeConferenceValidFixture (L15562)
- structure Rule37DeviationAndDirectionFacts (L15633)
- def Rule37DeviationAndDirectionCompliant (L15641)
- theorem rule37_time_limit_deviation_requires_judge_in_chambers_without_hearing_parties (L15648)
- theorem rule37_pre_trial_direction_can_only_be_amended_before_trial (L15655)
**Proof boundary:** corrects defendant notice as a fallback after plaintiff default, routes disagreement over conference arrangements to the Registrar, expands the minutes checklist through Rule 37(6)(l), and represents judge-conference confidentiality, directions and minute filing.



### lean/RuleSpecificModels.lean — Rule 38 commission and audiovisual evidence proofs

**Rule/source references:** [Rule 38(2)–(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** records commission subpoenas within the Republic, oral examination and cross-examination alternatives, and the audiovisual court-order gateway.

**Declarations:** 2
- theorem rule38_commission_within_republic_allows_witness_subpoena (L15859)
- theorem rule38_commission_oral_evidence_requires_presence_and_cross_examination (L15866)


### lean/RuleSpecificModels.lean — Rule 38 audiovisual order proof

**Rule/source references:** [Rule 38(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** requires a court order and directions for the taking and recording of audiovisual evidence.

**Declarations:** 1
- theorem rule38_audiovisual_evidence_requires_court_order_and_directions (L15838)


### lean/RuleSpecificModels.lean — Rule 40 registrar, opponent and costs distribution proofs

**Rule/source references:** [Rule 40(1)–(7), supplied source lines 3569–3659](../Uniform-Rules-of-Court.md#L3569-L3659).

**Proof boundary:** separates applicant eligibility from registrar referral, captures opponent's any-time on-notice challenge, and records sheriff-first then taxed practitioner-fee distribution.

**Declarations:** 19
- structure Rule40PractitionerNominationFacts (L44619)
- def Rule40PractitionerNominationCompliant (L44634)
- theorem rule40_nominated_advocate_must_act (L44659)
- theorem rule40_nominated_replacement_practitioner_must_act (L44666)
- theorem rule40_attorney_satisfaction_triggers_request_to_registrar (L44673)
- theorem rule40_replacement_nomination_requires_inability_request_and_actual_service (L44681)
- def rule40NominationValidFixture (L44692)
- structure Rule40InstitutionalProcessFacts (L44751)
- def Rule40InstitutionalProcessCompliant (L44764)
- theorem rule40_instituted_proceedings_require_all_documents_and_fee_free_process (L44784)
- def rule40InstitutionalProcessValidFixture (L44798)
- structure Rule40RosterRotationFacts (L44828)
- def Rule40RosterRotationCompliant (L44834)
- structure Rule40PractitionerConductFacts (L44868)
- def Rule40PractitionerWithdrawalCompliant (L44873)
- def rule40PractitionerConductValidFixture (L44881)
- structure Rule40CostsAllowanceFacts (L44917)
- def Rule40CostsAllowanceCompliant (L44922)
- theorem rule40_costs_awarded_makes_practitioner_fees_permissible (L44929)
**Proof boundary:** separates applicant eligibility from registrar referral, captures opponent's any-time on-notice challenge, and records sheriff-first then taxed practitioner-fee distribution.


### lean/RuleSpecificModels.lean — Rule 10 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 10 text and inline amendment annotations.
**Declarations:** 11
- inductive Rule10ReliefMode (L40102)
- structure Rule10IntegratedJoinderFacts (L40109)
- def Rule10PlaintiffJoinderCompliant (L40125)
- def Rule10DefendantJoinderCompliant (L40131)
- def Rule10SeparateTrialPowerProperlyInvoked (L40135)
- theorem rule10_plaintiff_joinder_requires_individual_entitlement_and_common_question (L40140)
- theorem rule10_integrated_defendant_joinder_requires_common_question (L40149)
- theorem rule10_separate_trial_order_requires_party_application (L40156)
- structure Rule10JoinedProceedingDisposition (L40164)
- def Rule10DispositionWithinExpressPowers (L40181)
- theorem rule10_joined_plaintiff_costs_order_is_limited_to_costs_caused_by_joinder (L40200)

### lean/RuleSpecificModels.lean — Rule 11 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 11 text and inline amendment annotations.
**Declarations:** 5
- structure Rule11ConsolidationFacts (L40210)
- def Rule11ConsolidationGateway (L40221)
- def Rule11ConsolidationConsequences (L40225)
- theorem rule11_consolidation_requires_application_notice_and_convenience (L40230)
- theorem rule11_consolidation_order_makes_actions_proceed_as_one (L40237)

### lean/RuleSpecificModels.lean — Rule 12 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 12 text and inline amendment annotations.
**Declarations:** 6
- structure Rule12InterventionFacts (L40248)
- def Rule12InterventionGateway (L40258)
- def Rule12InterventionOrderValid (L40263)
- theorem rule12_intervention_requires_one_of_the_two_standing_bases (L40266)
- theorem rule12_intervention_requires_notice_to_all_parties (L40273)
- theorem rule12_leave_order_requires_intervention_application (L40279)

### lean/RuleSpecificModels.lean — Rule 13 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 13 text and inline amendment annotations.
**Declarations:** 8
- structure Rule13PleadingRightsFacts (L40289)
- def Rule13PleadingRightsCompliant (L40302)
- def Rule13FurtherPleadingRolesCompliant (L40311)
- theorem rule13_third_party_pleading_preserves_defence_and_contestation_rights (L40318)
- theorem rule13_reconvention_is_confined_to_issuer_unless_rule24_applies (L40326)
- structure Rule13IntegratedSeparationOfThirdPartyIssues (L40338)
- def Rule13IntegratedSeparationOrderCompliant (L40345)
- theorem rule13_integrated_separation_order_requires_application_by_joined_party (L40352)

### lean/RuleSpecificModels.lean — Rule 14 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 14 text and inline amendment annotations.
**Declarations:** 7
- structure Rule14AssociationMemberExtensionFacts (L40363)
- def Rule14AssociationMemberExtensionCompliant (L40378)
- def Rule14AssociationContinuationCompliant (L40390)
- def Rule14Rule21CrossReferenceCompliant (L40395)
- theorem rule14_association_member_liability_requires_form8_and_party_status (L40400)
- theorem rule14_disputed_association_member_status_may_be_determined_in_limine (L40411)
- theorem rule14_association_subrule12_carries_rule21_4_procedure (L40422)

### lean/RuleSpecificModels.lean — Rule 16 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 16 text and inline amendment annotations.
**Declarations:** 16
- structure Rule16RepresentationAndWithdrawalFacts (L40468)
- def Rule16RepresentationCompliant (L40497)
- def Rule16PartyTerminationCompliant (L40503)
- def Rule16ServiceAddressEffectCompliant (L40515)
- def Rule16AttorneyWithdrawalCompliant (L40522)
- theorem rule16_withdrawal_requires_forthwith_notice_and_ten_day_address_period (L40535)
- theorem rule16_no_replacement_attorney_requires_local_service_address (L40545)
- structure Rule16AAmicusComprehensiveFacts (L40556)
- def Rule16AExtendedConstitutionalNoticeCompliant (L40585)
- def Rule16AExtendedConsentAdmissionCompliant (L40594)
- def Rule16AWithoutConsentApplicationCompliant (L40601)
- def Rule16AExtendedOppositionCompliant (L40611)
- def Rule16ACourtAdmissionOutcomeValid (L40617)
- theorem rule16a_constitutional_issue_requires_contemporaneous_notice (L40622)
- theorem rule16a_application_without_consent_requires_service_on_all_parties (L40630)
- theorem rule16a_opposition_requires_five_day_answering_affidavit (L40637)

### lean/RuleSpecificModels.lean — Rule 17 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 17 text and inline amendment annotations.
**Declarations:** 4
- inductive Rule17ClaimKind (L40647)
- structure Rule17SummonsComprehensiveFacts (L40652)
- def Rule17SummonsCompliant (L40693)
- theorem rule17_combined_summons_response_period_is_twenty_days (L40733)

### lean/RuleSpecificModels.lean — Rule 18 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 18 text and inline amendment annotations.
**Declarations:** 7
- structure Rule18PleadingComprehensiveFacts (L40746)
- def Rule18ExtendedSignatureCompliant (L40789)
- def Rule18PleadingContentCompliant (L40795)
- def Rule18NonComplianceConsequence (L40827)
- theorem rule18_contract_pleading_requires_written_copy_when_written (L40832)
- theorem rule18_personal_injury_damages_require_particularised_injury_and_disability (L40841)
- theorem rule18_noncompliance_is_irregular_step_and_engages_rule30 (L40850)

### lean/RuleSpecificModels.lean — Rule 31 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 31 text and inline amendment annotations.
**Declarations:** 13
- structure Rule31ConsentBasedRescissionFacts (L40871)
- def Rule31ConsentBasedRescissionApplication (L40878)
- def Rule31ConsentBasedRescissionOrderCompliant (L40884)
- theorem rule31_form2b_rescission_requires_written_plaintiff_consent (L40889)
- theorem rule31_consent_rescission_order_requires_application (L40895)
- structure Rule31PaidRescissionHearingFacts (L40902)
- def Rule31PaidRescissionHearingCompliant (L40909)
- theorem rule31_paid_rescission_hearing_requires_ten_court_days_notice (L40917)
- inductive Rule31RegistrarPermittedAction (L40923)
- structure Rule31RegistrarDecisionFacts (L40932)
- def Rule31RegistrarDecisionCompliant (L40943)
- theorem rule31_registrar_must_refer_residential_execution_to_court (L40954)
- theorem rule31_registrar_default_judgment_requires_written_application (L40961)

### lean/RuleSpecificModels.lean — Rule 32 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 32 text and inline amendment annotations.
**Declarations:** 15
- def Rule32ClaimClassificationCompliant (L40970)
- def Rule32IntegratedApplicationCompliant (L40974)
- theorem rule32_liquid_document_copy_required_only_for_liquid_document_claim (L40978)
- structure Rule32EvidenceRestrictionsFacts (L40985)
- def Rule32EvidenceRestrictionsCompliant (L40990)
- theorem rule32_plaintiff_evidence_is_confined_to_summary_judgment_affidavit (L40995)
- theorem rule32_cross_examination_is_not_permitted_on_rule32_evidence (L41001)
- structure Rule32HearingOutcomeFacts (L41007)
- def Rule32HearingOutcomeCompliant (L41021)
- theorem rule32_security_or_bona_fide_defence_requires_leave_and_continuation (L41038)
- theorem rule32_partial_defence_requires_leave_for_part (L41046)
- structure Rule32CostsFacts (L41053)
- def Rule32IntegratedCostsOrderCompliant (L41063)
- theorem rule32_stay_for_defendant_costs_requires_improper_application_or_known_defence (L41076)
- theorem rule32_attorney_client_costs_after_trial_require_unreasonable_defence (L41084)

### lean/RuleSpecificModels.lean — Rule 37 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 37 text and inline amendment annotations.
**Declarations:** 15
- structure Rule37BAdministrativeArchivingFacts (L41101)
- def Rule37B24MonthPeriodExpired (L41121)
- def Rule37BWrittenSetDownApplicationWithin24Months (L41127)
- def Rule37BAdministrativeArchivingTrigger (L41135)
- def Rule37BNoticePeriodExpiredByArchiveDate (L41141)
- def Rule37BRegistrarNoticeCompliant (L41148)
- def Rule37BArchiveCompliant (L41154)
- def Rule37BExtensionApplicationPermitted (L41162)
- def Rule37BExtensionOrderCompliant (L41168)
- theorem rule37b_archiving_requires_one_of_the_two_24_month_failures (L41178)
- theorem rule37b_registrar_notice_must_be_written_and_precede_archiving (L41185)
- theorem rule37b_extension_requires_notice_and_no_prior_step (L41193)
- theorem rule37b_extension_order_requires_timetable_and_trial_setdown_deadline (L41201)
- theorem rule37b_extension_grant_requires_rule37a_referral (L41209)
- def rule37BRegressionFixture (L41236)

### lean/CivilActionSequenceModels.lean — Rule 19 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 19 text and inline amendment annotations.
**Declarations:** 4
- structure Rule19LateNotice (L786)
- def ValidRule19LateNotice (L793)
- theorem rule19_late_notice_before_judgment_remains_permitted (L799)
- theorem rule19_late_notice_after_default_judgment_not_within_rule19_5_window (L809)

### lean/CivilActionSequenceModels.lean — Rule 21 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 21 text and inline amendment annotations.
**Declarations:** 4
- structure Rule21PermittedRequest (L818)
- def ValidRule21PermittedRequest (L829)
- theorem rule21_request_requires_close_necessity_and_twenty_day_lead (L836)
- theorem rule21_non_personal_litigant_requires_both_signatures (L844)

### lean/CivilActionSequenceModels.lean — Rule 22 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 22 text and inline amendment annotations.
**Declarations:** 6
- structure Rule22PleaDeadline (L857)
- def ValidRule22PleaDeadline (L864)
- theorem rule22_plea_or_exception_due_within_twenty_days (L869)
- structure Rule22UnaddressedAllegation (L877)
- def Rule22AllegationTreatment (L882)
- theorem rule22_material_allegation_neither_admitted_nor_denied_is_deemed_admitted (L886)

### lean/CivilActionSequenceModels.lean — Rule 23 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 23 text and inline amendment annotations.
**Declarations:** 4
- structure Rule23StrikeOut (L897)
- def ValidRule23StrikeOut (L905)
- theorem rule23_sequence_strike_out_requires_prejudice (L911)
- theorem rule23_sequence_no_prejudice_precludes_grant_in_compliant_model (L918)

### lean/CivilActionSequenceModels.lean — Rule 24 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 24 text and inline amendment annotations.
**Declarations:** 3
- structure Rule24AdditionalPersonCounterclaim (L928)
- def ValidRule24AdditionalPersonCounterclaim (L933)
- theorem rule24_other_person_counterclaim_requires_leave_and_compliance (L938)

### lean/CivilActionSequenceModels.lean — Rule 25 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 25 text and inline amendment annotations.
**Declarations:** 6
- structure Rule25ReplicationInReconvention (L947)
- def ValidRule25ReplicationInReconvention (L952)
- theorem rule25_replication_in_reconvention_has_ten_day_limit (L957)
- structure Rule25FurtherPleading (L964)
- def ValidRule25FurtherPleading (L969)
- theorem rule25_further_pleading_uses_ten_day_period (L973)

### lean/CivilActionSequenceModels.lean — Rule 26 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 26 text and inline amendment annotations.
**Declarations:** 3
- structure Rule26PleadingBarFacts (L982)
- def Rule26IsBarred (L990)
- theorem rule26_non_replication_notice_route_establishes_bar (L996)

### lean/CivilActionSequenceModels.lean — Rule 27 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 27 text and inline amendment annotations.
**Declarations:** 6
- structure Rule27PostExpiryRelief (L1009)
- def ValidRule27PostExpiryRelief (L1017)
- theorem rule27_extension_can_be_ordered_after_expiry_only_on_stated_conditions (L1022)
- structure Rule27Revival (L1030)
- def ValidRule27Revival (L1035)
- theorem rule27_revival_requires_prior_default_discharge (L1039)

### lean/CivilActionSequenceModels.lean — Rule 28 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 28 text and inline amendment annotations.
**Declarations:** 9
- structure Rule28UnopposedAmendment (L1048)
- def ValidRule28UnopposedAmendment (L1054)
- theorem rule28_no_timely_objection_allows_effectuation_within_following_ten_days (L1059)
- structure Rule28OpposedAmendment (L1068)
- def ValidRule28OpposedAmendment (L1073)
- theorem rule28_opposed_amendment_requires_grounded_objection_and_prompt_application (L1077)
- structure Rule28ConsequentialAdjustment (L1084)
- def ValidRule28ConsequentialAdjustment (L1090)
- theorem rule28_consequential_adjustment_has_fifteen_day_or_court_period (L1096)

### lean/CivilActionSequenceModels.lean — Rule 29 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 29 text and inline amendment annotations.
**Declarations:** 4
- inductive Rule29ClosureGround (L1105)
- structure Rule29TrialAllocationNotice (L1112)
- def ValidRule29TrialAllocationNotice (L1117)
- theorem rule29_applicant_notice_due_within_ten_days_of_allocation_notification (L1122)

### lean/CivilActionSequenceModels.lean — Rule 34 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 34 text and inline amendment annotations.
**Declarations:** 18
- structure Rule34OfferAcceptance (L1140)
- def Rule34AcceptanceInTime (L1147)
- theorem rule34_acceptance_after_fifteen_days_requires_consent_or_order (L1153)
- structure Rule34Enforcement (L1165)
- def Rule34EnforcementAvailable (L1172)
- theorem rule34_enforcement_requires_default_and_five_day_notice (L1177)
- structure Rule34WithoutPrejudiceDisclosure (L1186)
- def Rule34DisclosurePermitted (L1191)
- theorem rule34_without_prejudice_offer_not_disclosed_before_judgment (L1195)
- structure Rule34OfferCostsReconsideration (L1206)
- def Rule34OfferCostsReconsiderationCompliant (L1212)
- theorem rule34_ignorant_costs_judgment_reconsidered_on_timely_written_notice (L1216)
- structure Rule34AInterimPayment (L1226)
- def Rule34AInterimPaymentEligible (L1238)
- theorem rule34A_interim_payment_requires_liability_basis_and_means (L1245)
- structure Rule34ADiscontinuance (L1255)
- def Rule34ADiscontinuanceCompliant (L1260)
- theorem rule34A_discontinuance_after_interim_payment_requires_court_consent (L1264)

### lean/CivilActionSequenceModels.lean — Rule 35 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 35 text and inline amendment annotations.
**Declarations:** 11
- structure Rule35DiscoveryNotice (L1276)
- def Rule35DiscoveryNoticeCompliant (L1282)
- theorem rule35_discovery_before_close_requires_judicial_leave (L1287)
- structure Rule35InspectionWindowNotice (L1297)
- def Rule35InspectionCompliant (L1303)
- theorem rule35_inspection_time_and_inspection_each_have_five_day_limits (L1307)
- structure Rule35UndisclosedDocument (L1314)
- def Rule35UndisclosedDocumentUseCompliant (L1321)
- theorem rule35_defaulting_party_needs_leave_to_use_undisclosed_document (L1327)
- structure Rule35DocumentAdmission (L1344)
- def Rule35DocumentAdmissionEffect (L1353)

### lean/CivilActionSequenceModels.lean — Rule 36 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 36 text and inline amendment annotations.
**Declarations:** 17
- structure Rule36DetailedMedicalExaminationNotice (L1388)
- def Rule36DetailedMedicalNoticeCompliant (L1395)
- theorem rule36_medical_notice_requires_fifteen_day_lead_and_expenses (L1401)
- structure Rule36MedicalObjection (L1408)
- def Rule36MedicalObjectionCompliant (L1414)
- theorem rule36_medical_objection_has_five_day_period (L1418)
- structure Rule36MedicalReport (L1425)
- def Rule36MedicalReportCompliant (L1433)
- theorem rule36_report_due_within_two_months_unless_alternative_directed (L1439)
- structure Rule36ExpertEvidenceNotice (L1446)
- def Rule36ExpertEvidenceCompliant (L1457)
- theorem rule36_plaintiff_expert_notice_and_summary_deadlines (L1467)
- structure Rule36JointExpertMinute (L1479)
- def Rule36JointExpertMinuteDeadlineCompliant (L1484)
- theorem rule36_joint_expert_minute_due_within_twenty_days (L1488)
- structure Rule36PlanAdmission (L1501)
- def Rule36PlanAdmissionEffect (L1513)

### lean/CivilActionSequenceModels.lean — Rule 30 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 30 text and inline amendment annotations.
**Declarations:** 3
- structure Rule30ANonCompliance (L1549)
- def Rule30AApplicationCompliant (L1557)
- theorem rule30A_application_requires_notice_and_lapsed_ten_day_cure_period (L1563)

### lean/CivilActionSequenceModels.lean — Rule 33 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 33 text and inline amendment annotations.
**Declarations:** 6
- structure Rule33AgreedSpecialCase (L1574)
- def Rule33AgreedSpecialCaseCompliant (L1582)
- theorem rule33_special_case_requires_agreed_facts_and_particularised_legal_questions (L1588)
- structure Rule33SeverableQuestion (L1597)
- def Rule33SeverableQuestionCompliant (L1603)
- theorem rule33_separate_determination_requires_conveniently_separable_question (L1607)

### lean/CivilActionSequenceModels.lean — Rule 35 admission-response refinements
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 35 text and inline amendment annotations.
**Declarations:** 3
- inductive Rule35AdmissionResponse (L1338)
- theorem rule35_silence_after_ten_day_notice_allows_production_without_further_proof (L1364)
- theorem rule35_express_non_admission_requires_proof_but_preserves_costs_discretion (L1375)

### lean/CivilActionSequenceModels.lean — Rule 36 admission-response refinements
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 36 text and inline amendment annotations.
**Declarations:** 3
- inductive Rule36PlanResponse (L1495)
- theorem rule36_plan_silence_after_ten_day_notice_admits_on_mere_production (L1525)
- theorem rule36_express_non_admission_allows_proof_and_discretionary_costs (L1535)


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 2B and 2C — rescission-document completion checks
**Declarations:** 19
- structure Form2BCompletion2026 (L1897)
- def ValidForm2BCompletion2026 (L1904)
- def form2BCompleteFixture (L1909)
- theorem form2b_completion_accepts_consent_service_and_opposed_costs (L1915)
- theorem form2b_completion_rejects_missing_written_consent (L1918)
- theorem form2b_completion_rejects_missing_service_proof (L1922)
- theorem form2b_completion_rejects_costs_when_not_opposed (L1926)
- inductive Form2CApplicantCapacity (L1930)
- structure Form2CCompletion2026 (L1935)
- def ValidForm2CCompletion2026 (L1955)
- def form2CCompleteFixture (L1973)
- theorem form2c_completion_accepts_judgment_debtor_route (L1992)
- theorem form2c_completion_accepts_affected_person_with_reasons (L1995)
- theorem form2c_completion_rejects_affected_person_without_reasons (L2001)
- theorem form2c_completion_rejects_missing_payment_proof (L2005)
- theorem form2c_completion_rejects_missing_no_consent_reasons (L2009)
- theorem form2c_completion_rejects_both_costs_alternatives (L2013)
- theorem form2c_completion_accepts_costs_with_reasons (L2017)
- theorem form2c_completion_rejects_uncommissioned_affidavit (L2024)
**Rule/source references:** [Forms 2B and 2C, GN R.61/2019 working transcription and source record](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — Rule 31(6)(a) and Rule 31(6)(b) form headings and printed document requirements.
**Proof boundary:** checks only the prescribed form's document-completion statements: respondent written consent and proof of service for Form 2B; the alternative applicant-capacity route, affected-person reasons, judgment/annexure/payment facts, reasons for absent consent, mutually exclusive costs alternatives, sworn/affirmed affidavit, commissioner details and service proof for Form 2C. It does not interpret section 23A, establish statutory entitlement, or replace judicial discretion. The Act remains an opaque dependency under the source-boundary rule.

### lean/ScheduleFormCatalogue.lean — First Schedule Forms 9 and 10 — summons document-completion checks
**Declarations:** 15
- structure Form9SummonsCompletion2026 (L2035)
- def ValidForm9SummonsCompletion2026 (L2045)
- def form9SummonsCompleteFixture (L2054)
- theorem form9_summons_completion_accepts_populated_notice (L2063)
- theorem form9_summons_completion_rejects_blank_notice_period (L2066)
- theorem form9_summons_completion_rejects_post_office_box_service_address (L2070)
- theorem form9_summons_completion_rejects_missing_cause_of_action (L2075)
- structure Form10CombinedSummonsCompletion2026 (L2079)
- def ValidForm10CombinedSummonsCompletion2026 (L2091)
- def form10CombinedSummonsCompleteFixture (L2103)
- theorem form10_combined_summons_completion_accepts_source_periods (L2114)
- theorem form10_combined_summons_completion_rejects_blank_notice_period (L2117)
- theorem form10_combined_summons_completion_rejects_non_twenty_day_pleading_period (L2121)
- theorem form10_combined_summons_completion_rejects_missing_particulars (L2126)
- theorem form10_combined_summons_completion_rejects_invalid_service_address (L2130)
**Rule/source references:** [Forms 9 and 10, GN R.1603/2021 working transcription and source record](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — the summons wording and Rule 19(3) address cross-reference printed in each form.
**Proof boundary:** validates completion of the form's party particulars, cause/relief statements, annexed particulars, positive variable notice-to-defend period, non-PO-box/non-*poste restante* service address, default warnings and sheriff service/return instructions. Form 10 additionally checks the printed 20-day pleading/exception/strike-out/counterclaim period. The variable notice period is deliberately not hard-coded. These are document checks, not a complete model of Rules 17–20 or a determination of whether service, default judgment or a pleading is legally effective.

### lean/ScheduleFormCatalogue.lean — First Schedule Forms 2 and 2(A) — notice-of-motion completion checks
**Declarations:** 14
- structure Form2RegistrarNoticeCompletion2026 (L2141)
- def ValidForm2RegistrarNoticeCompletion2026 (L2149)
- def form2RegistrarNoticeCompleteFixture (L2157)
- theorem form2_registrar_notice_accepts_complete_application_notice (L2164)
- theorem form2_registrar_notice_rejects_missing_order_terms (L2167)
- theorem form2_registrar_notice_rejects_missing_supporting_affidavit (L2171)
- structure Form2ARespondentNoticeCompletion2026 (L2175)
- def ValidForm2ARespondentNoticeCompletion2026 (L2186)
- def form2ARespondentNoticeCompleteFixture (L2197)
- theorem form2a_respondent_notice_accepts_fifteen_day_response_period (L2207)
- theorem form2a_respondent_notice_rejects_wrong_answering_affidavit_period (L2210)
- theorem form2a_respondent_notice_rejects_missing_applicant_service_address (L2214)
- theorem form2a_respondent_notice_rejects_missing_opposition_service_address (L2218)
- theorem form2a_respondent_notice_rejects_missing_unopposed_hearing_details (L2222)
**Rule/source references:** [Current Forms 2 and 2(A), GN R.3/2016 working transcription](../forms/FORM_2_2A_17_CURRENT.md) — Gazette pp. 31–33 and printed Rule 6(5)(b) address cross-reference.
**Proof boundary:** Form 2 checks division/applicant, hearing date, at least one order term, supporting affidavit and applicant/attorney dating. Form 2(A) checks party identity, relief and supporting affidavit or required petition, both Rule 6(5)(b) address slots, opposition deadline, the printed 15-day answering-affidavit period, unopposed hearing details, and respondent/registrar service details. These are form-completion predicates only; no general application procedure or service validity theorem is claimed.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 11–15 — discovery-document completion checks
**Declarations:** 37
- structure Form11DiscoveryAffidavitCompletion2026 (L2233)
- def ValidForm11DiscoveryAffidavitCompletion2026 (L2247)
- def form11DiscoveryAffidavitCompleteFixture (L2260)
- theorem form11_discovery_affidavit_accepts_completed_schedules (L2273)
- theorem form11_discovery_affidavit_rejects_unexplained_objection (L2276)
- theorem form11_discovery_affidavit_allows_no_objection_without_grounds (L2281)
- theorem form11_discovery_affidavit_allows_no_former_documents_when_second_schedule_is_accounted_for (L2287)
- theorem form11_discovery_affidavit_rejects_missing_second_schedule_account (L2294)
- theorem form11_discovery_affidavit_rejects_former_documents_without_disposition (L2299)
- theorem form11_discovery_affidavit_rejects_unsworn_affidavit (L2304)
- structure Form12Rule35NoticeCompletion2026 (L2308)
- def ValidForm12Rule35NoticeCompletion2026 (L2317)
- def form12Rule35NoticeCompleteFixture (L2325)
- theorem form12_rule35_notice_accepts_fifteen_day_notice (L2333)
- theorem form12_rule35_notice_rejects_wrong_response_period (L2336)
- theorem form12_rule35_notice_rejects_missing_custodian_instruction (L2340)
- theorem form12_rule35_notice_rejects_missing_compelling_order_warning (L2345)
- structure Form13NoticeToProduceCompletion2026 (L2350)
- def ValidForm13NoticeToProduceCompletion2026 (L2359)
- def form13NoticeToProduceCompleteFixture (L2367)
- theorem form13_notice_to_produce_accepts_five_day_period (L2375)
- theorem form13_notice_to_produce_rejects_wrong_period (L2378)
- theorem form13_notice_to_produce_rejects_undisclosed_documents (L2382)
- structure Form14InspectionOrObjectionCompletion2026 (L2386)
- def ValidForm14InspectionOrObjectionCompletion2026 (L2394)
- def form14InspectionOfferCompleteFixture (L2401)
- theorem form14_inspection_notice_accepts_inspection_alternative (L2408)
- theorem form14_inspection_notice_accepts_objection_with_grounds (L2411)
- theorem form14_inspection_notice_rejects_both_alternatives (L2419)
- theorem form14_inspection_notice_rejects_objection_without_grounds (L2423)
- theorem form14_inspection_notice_rejects_offer_without_place_hours_days (L2431)
- structure Form15PleadingDocumentNoticeCompletion2026 (L2436)
- def ValidForm15PleadingDocumentNoticeCompletion2026 (L2443)
- def form15PleadingDocumentNoticeCompleteFixture (L2450)
- theorem form15_pleading_document_notice_accepts_described_documents (L2456)
- theorem form15_pleading_document_notice_rejects_missing_source_document (L2459)
- theorem form15_pleading_document_notice_rejects_undisclosed_documents (L2464)
**Rule/source references:** [GN R.3397/2023 Forms 11–15 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md) — Gazette pp. 74–78 and the printed Rule 35(5) reference in Form 12.
**Proof boundary:** Form 11 accounts for both parts of the First Schedule and the Second Schedule, conditionally requires verified objection grounds and former-document date/disposition details, and requires the no-other-documents statement and oath/affirmation. Form 12 checks the printed 15-day response period, document categories, present/former possession details and compelling-order/costs warning. Form 13 checks the printed five-day production period and the affidavit/document/attorney particulars. Form 14 enforces exactly one of inspection offered or objection raised, with the corresponding place/hours/days or objection grounds. Form 15 checks the pleading/affidavit reference, document description and party/attorney details. These are document-completion predicates, not merits rulings or a complete Rule 35 model.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 16 and 18–20 — subpoena and execution-document checks
**Declarations:** 25
- structure Form16CivilSubpoenaCompletion2026 (L2475)
- def ValidForm16CivilSubpoenaCompletion2026 (L2485)
- def form16CivilSubpoenaCompleteFixture (L2494)
- theorem form16_civil_subpoena_accepts_complete_witness_process (L2503)
- theorem form16_civil_subpoena_rejects_missing_privilege_instruction (L2506)
- theorem form16_civil_subpoena_rejects_missing_nonattendance_warning (L2511)
- structure Form18MovableExecutionWritCompletion2026 (L2516)
- def ValidForm18MovableExecutionWritCompletion2026 (L2526)
- def form18MovableExecutionWritCompleteFixture (L2535)
- theorem form18_movable_execution_writ_accepts_complete_warrant (L2544)
- theorem form18_movable_execution_writ_rejects_missing_judgment_amount (L2547)
- theorem form18_movable_execution_writ_rejects_missing_public_auction_direction (L2552)
- structure Form19MovableSecurityBondCompletion2026 (L2557)
- def ValidForm19MovableSecurityBondCompletion2026 (L2569)
- def form19MovableSecurityBondCompleteFixture (L2579)
- theorem form19_security_bond_accepts_unassigned_bond (L2590)
- theorem form19_security_bond_requires_assignment_witnesses_when_assigned (L2593)
- theorem form19_security_bond_accepts_completed_assignment (L2597)
- theorem form19_security_bond_rejects_missing_preservation_undertaking (L2603)
- structure Form20ImmovableAttachmentWritCompletion2026 (L2608)
- def ValidForm20ImmovableAttachmentWritCompletion2026 (L2617)
- def form20ImmovableAttachmentWritCompleteFixture (L2626)
- theorem form20_immovable_attachment_writ_accepts_complete_warrant (L2634)
- theorem form20_immovable_attachment_writ_rejects_missing_prior_writ_return (L2637)
- theorem form20_immovable_attachment_writ_rejects_missing_property_description (L2642)
**Rule/source references:** [GN R.3397/2023 Forms 16 and 18–20 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md) — Gazette pp. 78–82; Form 19 expressly identifies Rule 45(5).
**Proof boundary:** Form 16 checks witness, appearance, production/privilege instructions and the printed non-attendance warning. Form 18 checks the debtor, district, judgment amount/interest/costs, attachment/public-auction direction and payment/return instructions. Form 19 checks the writ/attached goods, debtor/surety, undertaking to preserve and produce the goods, estimated value, execution and conditional assignment/witness details. Form 20 checks the prior movable-writ return, judgment/costs, property description, sheriff district and Rule 45 proceeds direction. These are document-completion checks only; they do not certify the underlying writ, privilege claim, execution prerequisites or sale.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 20A and 21A — immovable-execution notices
**Declarations:** 13
- structure Form20ANoticeOfAttachmentCompletion2026 (L2654)
- def ValidForm20ANoticeOfAttachmentCompletion2026 (L2665)
- def form20ANoticeOfAttachmentCompleteFixture (L2676)
- theorem form20a_notice_accepts_complete_attachment_notice (L2686)
- theorem form20a_notice_rejects_missing_inventory (L2689)
- theorem form20a_notice_rejects_missing_twenty_five_day_rule_notice (L2693)
- structure Form21ACancellationNoticeCompletion2026 (L2698)
- def ValidForm21ACancellationNoticeCompletion2026 (L2711)
- def form21ACancellationNoticeCompleteFixture (L2724)
- theorem form21a_cancellation_notice_accepts_report_and_requested_relief (L2736)
- theorem form21a_cancellation_notice_rejects_missing_sheriff_report (L2739)
- theorem form21a_cancellation_notice_rejects_missing_sale_date (L2743)
- theorem form21a_cancellation_notice_rejects_missing_purchaser_service_details (L2747)
**Rule/source references:** [Forms 20A and 21A, GN R.1272/2017 working transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — Gazette pp. 39–42; Form 20A reproduces Rule 46(8)(a)(iii), and Form 21A identifies Rule 46(11)(a).
**Proof boundary:** Form 20A checks parties, sheriff recipient, attached inventory, warrant/attachment statement, amount/costs, the printed 25-day further-conditions notice, execution-creditor preparation statement and sheriff signature/date. Form 21A checks the parties, property and auction date, judge-in-chambers cancellation/further-sale relief, attached sheriff report, sheriff particulars, and registrar/purchaser service details. These are form-completion checks; no conclusion is drawn that Rule 46 attachment or cancellation prerequisites are met.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 21 — current sale conditions, GN R.5560/2024
**Declarations:** 30
- structure Form21CurrentSaleConditions2024 (L2759)
- def ValidForm21CurrentSaleConditions2024 (L2805)
- def form21CurrentSaleConditionsCompleteFixture (L2846)
- theorem form21_current_2024_accepts_permitted_deposit_and_filled_guarantee_period (L2891)
- theorem form21_current_2024_rejects_deposit_other_than_ten_percent (L2894)
- theorem form21_current_2024_rejects_superseded_bank_guaranteed_cheque_only_method (L2898)
- theorem form21_current_2024_requires_principal_disclosure_for_representative (L2903)
- theorem form21_current_2024_accepts_disclosed_representative_principal (L2907)
- theorem form21_current_2024_rejects_unfilled_guarantee_period (L2913)
- theorem form21_current_2024_requires_ten_day_conveyancer_charge_period (L2917)
- theorem form21_current_2024_rejects_minimum_bid_below_one_thousand_rands (L2922)
- theorem form21_current_2024_rejects_missing_rule46_sale_condition (L2927)
- theorem form21_current_2024_rejects_missing_bid_dispute_retender_condition (L2931)
- theorem form21_current_2024_rejects_missing_sheriff_bidder_solvency_condition (L2936)
- theorem form21_current_2024_rejects_missing_purchaser_default_cancellation_process (L2941)
- theorem form21_current_2024_rejects_missing_default_loss_recovery_condition (L2946)
- theorem form21_current_2024_rejects_missing_sheriff_commission_calculation (L2951)
- theorem form21_current_2024_requires_occupational_rental_if_purchaser_already_in_possession (L2956)
- theorem form21_current_2024_accepts_no_occupational_rental_if_not_in_possession (L2961)
- theorem form21_current_2024_requires_delay_interest_if_transfer_delayed_by_purchaser (L2967)
- theorem form21_current_2024_requires_insurance_terms_when_sheriff_demands (L2972)
- theorem form21_current_2024_requires_eviction_application_notice_when_purchaser_in_possession (L2977)
- theorem form21_current_2024_accepts_eviction_notice_and_rental_terms_when_in_possession (L2984)
- theorem form21_current_2024_rejects_missing_municipal_amounts (L2991)
- theorem form21_current_2024_requires_applicable_body_corporate_or_association_levies (L2996)
- theorem form21_current_2024_accepts_no_body_corporate_levy_when_not_applicable (L3002)
- theorem form21_current_2024_rejects_missing_transfer_costs (L3008)
- theorem form21_current_2024_rejects_missing_sheriff_conveyancer_replacement_condition (L3013)
- theorem form21_current_2024_rejects_missing_title_deed_servitude_terms (L3018)
- theorem form21_current_2024_rejects_missing_no_deficiency_condition (L3023)
**Rule/source references:** [Current Form 21 transcription](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627, effective 27 December 2024.
**Proof boundary:** the predicate now checks document completion across all 14 printed conditions: Rule 46 sale basis; venue/reserve/highest bidder; rand/minimum bid; disputed-bid reauction; sheriff mistake/bidder-solvency powers; purchaser signature/representative; deposit and balance guarantee; default/cancellation/loss recovery; commission and 10-day conveyancer-request charges; possession/occupational rent/risk/warranty; transfer and delay interest; insurance; title/diagram/servitudes/no-deficiency; and conveyancer appointment. Exact numeric and conditional tests are implemented for the specified periods, deposit, minimum bid, representative, possession, delay and insurance branches. The follow-on checklist also requires the purchaser-in-possession eviction application/affected-party notice under 8(c), separate municipal amounts, conditionally applicable body-corporate/association levies and transfer costs under 9(b), and the sheriff's conveyancer-replacement condition under 14. Seven further positive/negative or conditional theorems test those additions. Several conditions remain presence booleans rather than full monetary, rate, discretion or execution models. The positive fixture uses one day only as an arbitrary witness to a completed blank; the Gazette does not prescribe a one-day guarantee period. Separate executable workflow predicates now enforce the prerequisites for judicial cancellation/re-auction and loss-recovery judgment under 8(a)–(b), notice and possession prerequisites for the sheriff's discretionary eviction application under 8(c), and the performance-failure trigger for sheriff replacement of the execution creditor's conveyancer under 14. These event predicates do not turn any permissive power into an automatic duty.




### lean/ScheduleFormCatalogue.lean — Form 21 — executable default, eviction and conveyancer workflows
**Declarations:** 36
- structure Form21DefaultRemedyWorkflow2024 (L3038)
- def ValidForm21DefaultRemedyWorkflow2024 (L3049)
- def form21DefaultRemedyWorkflowCompleteFixture (L3059)
- theorem form21_default_workflow_accepts_notice_report_and_judicial_remedies (L3069)
- theorem form21_default_workflow_rejects_cancellation_without_due_notice (L3073)
- theorem form21_default_workflow_rejects_cancellation_without_sheriff_report (L3078)
- theorem form21_default_workflow_rejects_reauction_without_cancellation (L3083)
- theorem form21_default_workflow_rejects_loss_judgment_without_aggrieved_creditor_application (L3088)
- theorem form21_default_workflow_rejects_loss_judgment_without_written_notice (L3093)
- structure Form21PossessionEvictionWorkflow2024 (L3098)
- def ValidForm21PossessionEvictionWorkflow2024 (L3105)
- theorem form21_eviction_workflow_rejects_application_without_possession (L3111)
- theorem form21_eviction_workflow_rejects_application_without_affected_party_notice (L3118)
- theorem form21_eviction_workflow_accepts_not_applying_when_not_in_possession (L3125)
- structure Form21ConveyancerReplacementWorkflow2024 (L3132)
- def ValidForm21ConveyancerReplacementWorkflow2024 (L3139)
- theorem form21_conveyancer_replacement_requires_original_appointment (L3146)
- theorem form21_conveyancer_replacement_requires_timeous_or_satisfactory_failure (L3153)
- theorem form21_conveyancer_replacement_not_mandatory_when_performance_satisfactory (L3160)
- structure Form21BidAndSheriffSafeguards2024 (L3177)
- def ValidForm21BidAndSheriffSafeguards2024 (L3190)
- def form21BidAndSheriffSafeguardsNeutralFixture (L3202)
- theorem form21_bid_and_sheriff_safeguards_accepts_no_dispute_or_mistake (L3215)
- theorem form21_bid_dispute_does_not_compel_reauction (L3219)
- theorem form21_bid_dispute_allows_reauction (L3224)
- theorem form21_reauction_after_bid_dispute_requires_dispute (L3230)
- theorem form21_sheriff_mistake_is_not_binding (L3235)
- theorem form21_sheriff_mistake_may_be_rectified (L3241)
- theorem form21_rectification_requires_sheriff_mistake (L3247)
- theorem form21_sheriff_may_provisionally_accept_suspect_bid (L3252)
- theorem form21_provisional_acceptance_requires_sheriff_suspicion (L3258)
- theorem form21_refusal_requires_sheriff_suspicion (L3263)
- theorem form21_sheriff_may_refuse_suspect_bid_and_reauction (L3268)
- theorem form21_refused_bid_may_not_be_both_refused_and_provisionally_accepted (L3275)
- theorem form21_provisional_satisfaction_requires_provisional_acceptance (L3282)
- theorem form21_reauction_after_refusal_requires_refusal (L3287)
**Rule/source references:** [GN R.5560/2024, GG 51627, Form 21 conditions 4, 5(a)–(c), 8(a)–(c) and 14](../forms/FORM_21_CURRENT_2024.md); [Rule 46, source transcription](../Uniform-Rules-of-Court.md#L5000)
**Proof boundary:** event predicates preserve the distinction between printed conditions and events actually occurring. Conditions 4 and 5 now encode the optional re-auction after a bid dispute, non-binding effect and optional rectification of a sheriff's selling mistake, the suspicion threshold for refusing/provisionally accepting a bid, and the optional re-auction after refusal. Conditions 8(a)–(c) retain the default/report/notice, creditor-application and eviction-notice prerequisites; condition 14 retains the appointment and performance-failure gate for sheriff replacement. These are executable prerequisites, not predictions that a judge or sheriff will exercise a discretionary power.
### lean/ScheduleFormCatalogue.lean — Second Schedule Forms A, B, C, E, F, H, I and J — writ/bond/certificate completion checks
**Declarations:** 42
- structure SecondScheduleFormACompletion2026 (L3300)
- def ValidSecondScheduleFormACompletion2026 (L3311)
- def secondScheduleFormACompleteFixture (L3321)
- theorem second_schedule_form_a_accepts_complete_provisional_sentence_writ (L3331)
- theorem second_schedule_form_a_rejects_missing_restitution_security_condition (L3334)
- structure SecondScheduleFormBCompletion2026 (L3339)
- def ValidSecondScheduleFormBCompletion2026 (L3350)
- def secondScheduleFormBCompleteFixture (L3360)
- theorem second_schedule_form_b_accepts_complete_immovable_writ (L3370)
- theorem second_schedule_form_b_rejects_missing_special_executable_order (L3373)
- structure SecondScheduleFormCDeRestituendoBond2026 (L3378)
- def ValidSecondScheduleFormCDeRestituendoBond2026 (L3388)
- def secondScheduleFormCCompleteFixture (L3398)
- theorem second_schedule_form_c_accepts_two_month_appearance_condition (L3407)
- theorem second_schedule_form_c_rejects_wrong_appearance_period (L3410)
- theorem second_schedule_form_c_rejects_missing_reversal_condition (L3414)
- structure SecondScheduleFormEjectmentWrit2026 (L3419)
- def ValidSecondScheduleFormEjectmentWrit2026 (L3428)
- def secondScheduleFormEjectmentCompleteFixture (L3436)
- theorem second_schedule_form_e_accepts_complete_ejectment_writ (L3444)
- theorem second_schedule_form_e_rejects_missing_premises (L3447)
- structure SecondScheduleFormFContemptCommitment2026 (L3451)
- def ValidSecondScheduleFormFContemptCommitment2026 (L3461)
- def secondScheduleFormFCompleteFixture (L3471)
- theorem second_schedule_form_f_accepts_complete_commitment_writ (L3480)
- theorem second_schedule_form_f_rejects_missing_contempt_omission (L3483)
- structure SecondScheduleFormHAttachmentJurisdiction2026 (L3488)
- def ValidSecondScheduleFormHAttachmentJurisdiction2026 (L3498)
- def secondScheduleFormHCompleteFixture (L3508)
- theorem second_schedule_form_h_accepts_attachment_writ (L3517)
- theorem second_schedule_form_h_rejects_missing_writ_warning (L3520)
- structure SecondScheduleFormIAuthentication2026 (L3525)
- def ValidSecondScheduleFormIAuthentication2026 (L3535)
- def secondScheduleFormICompleteFixture (L3545)
- theorem second_schedule_form_i_accepts_authentication_certificate (L3554)
- theorem second_schedule_form_i_requires_commissioner_clause_when_applicable (L3557)
- theorem second_schedule_form_i_accepts_commissioner_clause_when_applicable (L3562)
- structure SecondScheduleFormJForeignServiceCertificate2026 (L3568)
- def ValidSecondScheduleFormJForeignServiceCertificate2026 (L3577)
- def secondScheduleFormJCompleteFixture (L3586)
- theorem second_schedule_form_j_accepts_complete_foreign_service_certificate (L3594)
- theorem second_schedule_form_j_rejects_missing_proof_of_service (L3597)
**Rule/source references:** [GN R.3397/2023 Second Schedule Forms A, B, C, E, F, H, I and J working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md), Gazette pp. 85–92.
**Proof boundary:** Form A checks the provisional-sentence movable writ, amounts, costs and restitution-security condition. Form B checks the specially executable immovable property, sentence/date, amounts/costs and restitution-security condition. Form C checks the *de restituendo* bond and the printed two-month appearance condition. Form E checks the ejectment order, parties, premises and peaceable-entry direction. Form F checks the contempt order/decree, omission particulars, detention period, certified writ and prison-custody directions. Form H checks the attachment-for-jurisdiction writ, property/respondent/cause details and the warning that an order alone is insufficient without a writ. Form I checks the registrar's authentication certificate and conditionally includes the Commissioner-for-Oaths clause. Form J checks the foreign-service request, process, proof/verification, division-practice certification and taxing-officer cost certification. No merits or jurisdictional precondition is decided. Second Schedule Form D remains at field-inventory level.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 1, 3, 7 and 8 — civil process completion checks
**Declarations:** 26
- structure Form1EdictalCitationCompletion2026 (L3609)
- def ValidForm1EdictalCitationCompletion2026 (L3619)
- def form1EdictalCitationCompleteFixture (L3628)
- theorem form1_edictal_citation_accepts_populated_publication_period (L3637)
- theorem form1_edictal_citation_rejects_unstated_publication_period (L3640)
- theorem form1_edictal_citation_rejects_missing_unknown_whereabouts_statement (L3644)
- structure Form3ProvisionalSentenceSummonsCompletion2026 (L3649)
- def ValidForm3ProvisionalSentenceSummonsCompletion2026 (L3662)
- def form3ProvisionalSentenceSummonsCompleteFixture (L3675)
- theorem form3_provisional_sentence_summons_accepts_complete_claim_and_hearing (L3687)
- theorem form3_provisional_sentence_summons_rejects_missing_supporting_instrument (L3691)
- theorem form3_provisional_sentence_summons_rejects_missing_restitution_security_right (L3696)
- structure Form7ThirdPartyNoticeCompletion2026 (L3701)
- def ValidForm7ThirdPartyNoticeCompletion2026 (L3712)
- def form7ThirdPartyNoticeCompleteFixture (L3722)
- theorem form7_third_party_notice_accepts_populated_periods (L3732)
- theorem form7_third_party_notice_rejects_missing_annexed_grounds (L3735)
- theorem form7_third_party_notice_rejects_non_twenty_day_plea_period (L3740)
- theorem form7_third_party_notice_rejects_invalid_service_address (L3744)
- structure Form8AllegedPartnerNoticeCompletion2026 (L3749)
- def ValidForm8AllegedPartnerNoticeCompletion2026 (L3760)
- def form8AllegedPartnerNoticeCompleteFixture (L3771)
- theorem form8_alleged_partner_notice_accepts_ten_day_period (L3781)
- theorem form8_alleged_partner_notice_rejects_wrong_notice_period (L3784)
- theorem form8_alleged_partner_notice_rejects_invalid_service_address (L3788)
- theorem form8_alleged_partner_notice_rejects_missing_consequence_warning (L3793)
**Rule/source references:** [GN R.3397/2023 First Schedule Forms 1, 3, 7 and 8 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md), Gazette pp. 68–74.
**Proof boundary:** Form 1 checks edictal-citation identity/unknown-whereabouts wording, summons claims, variable publication period, warning and service address. Form 3 checks provisional-sentence claim/interest/supporting instrument, immediate payment, hearing and affidavit/defence instructions, signature/agent-authority challenge, provisional-sentence warning, restitution security and sheriff return. Form 7 checks the third-party grounds/annexure, variable notice-to-defend period, excluded postal service address and printed 20-day plea period. Form 8 checks alleged partnership period, 10-day notice, filing/service, service address and stated consequences. These are document-completion checks, not a model of edictal-citation authorisation or the substantive provisional-sentence/third-party/partnership liability tests.


### lean/ScheduleFormCatalogue.lean — Second Schedule Form D — ownership and encumbrances certificate
**Declarations:** 10
- structure SecondScheduleFormDOwnershipCertificate2026 (L3806)
- def ValidSecondScheduleFormDOwnershipCertificate2026 (L3820)
- def secondScheduleFormDOwnershipCertificateCompleteFixture (L3833)
- theorem second_schedule_form_d_accepts_complete_ownership_certificate (L3846)
- theorem second_schedule_form_d_rejects_missing_encumbrance_account (L3850)
- theorem second_schedule_form_d_accepts_no_encumbrances_without_separate_list (L3855)
- theorem second_schedule_form_d_requires_details_when_encumbrances_exist (L3861)
- theorem second_schedule_form_d_accepts_listed_encumbrances (L3867)
- theorem second_schedule_form_d_rejects_missing_deed_registration_details (L3873)
- theorem second_schedule_form_d_rejects_missing_group_areas_status (L3878)
**Rule/source references:** [Second Schedule Form D transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) and the Department-hosted original Rules PDF cross-check recorded in [FORM_SOURCE_AUDIT.md](../forms/FORM_SOURCE_AUDIT.md).
**Proof boundary:** checks the sale/case identity, registrar/province, registered owner and farm, district/extent, deed number/date, encumbrances-or-none statement, Group Areas status, search fee and registrar date/signature. The encumbrance clause is conditional: where encumbrances exist, their details must be recorded; where none exist, the form's standard “no encumbrances save and except the following” wording permits an empty exception list. Three additional positive/negative theorems test both branches without adding a separate “None” field not expressly required by the transcription. The historical source and current suitability are not independently established by this predicate; no current deeds-office search is modelled.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 21 — typed financial and conditional amount schema
**Declarations:** 12
- structure Form21TypedFinancialTerms2024 (L3892)
- def ValidForm21TypedFinancialTerms2024 (L3908)
- def form21TypedFinancialTermsCompleteFixture (L3926)
- theorem form21_typed_financial_terms_accepts_completed_conditional_amounts (L3941)
- theorem form21_typed_financial_terms_accepts_zero_municipal_balance (L3945)
- theorem form21_typed_financial_terms_requires_applicable_association_levy_amount (L3950)
- theorem form21_typed_financial_terms_requires_rental_if_already_in_possession (L3956)
- theorem form21_typed_financial_terms_requires_interest_if_purchaser_delays_transfer (L3962)
- theorem form21_typed_financial_terms_rejects_zero_guarantee_period (L3968)
- theorem form21_typed_financial_terms_accepts_occupation_rental_and_start_date (L3976)
- theorem form21_typed_financial_terms_requires_occupation_start_date (L3984)
- theorem form21_typed_financial_terms_rejects_invalid_occupation_start_date (L3991)
**Rule/source references:** [Current Form 21 transcription](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627, effective 27 December 2024.
**Proof boundary:** amounts are represented in integer cents, the deposit percentage is explicitly ten, the blank guarantee period is a positive user-supplied value, and municipal/transfer costs are typed amounts. Association levies, occupational rental and purchaser-delay interest are conditional fields. Zero municipal balance is valid when no amount is due. The model does not impose an unstated rounding rule linking deposit cents to ten per cent of purchase-price cents, does not calculate the sheriff's commission from the source blank, and does not establish that the input amounts are factually correct.


### lean/ScheduleFormCatalogue.lean — Form 21 — possession, transfer, insurance and title safeguards
**Declarations:** 22
- inductive Form21TitleDescriptionBasis2024 (L4008)
- structure Form21TransferInsuranceTitleTerms2024 (L4013)
- def ValidForm21TransferInsuranceTitleTerms2024 (L4037)
- def form21TransferInsuranceTitleTermsCompleteFixture (L4064)
- theorem form21_transfer_insurance_title_accepts_complete_terms (L4088)
- theorem form21_possession_requires_signed_conditions (L4092)
- theorem form21_possession_requires_deposit_and_balance_security (L4099)
- theorem form21_possession_requires_balance_security (L4106)
- theorem form21_possession_transfers_risk_and_profit_to_purchaser (L4113)
- theorem form21_transfer_requires_condition9_compliance (L4119)
- theorem form21_transfer_requires_full_payment_or_conditions7_and9 (L4124)
- theorem form21_transfer_after_full_payment_uses_condition9_route (L4130)
- theorem form21_sheriff_insurance_demand_requires_full_value (L4136)
- theorem form21_sheriff_insurance_demand_requires_positive_full_value (L4142)
- theorem form21_purchaser_insurance_requires_proof_and_continuity (L4148)
- theorem form21_purchaser_insurance_accepts_proof_and_continuity (L4157)
- theorem form21_sheriff_may_insure_after_purchaser_failure (L4166)
- theorem form21_sheriff_insurance_requires_purchaser_failure (L4175)
- theorem form21_insurance_cost_is_for_purchaser_when_sheriff_insures (L4183)
- theorem form21_title_terms_require_title_deed_or_sectional_plan_basis (L4192)
- theorem form21_title_terms_require_servitudes_and_establishment_conditions (L4197)
- theorem form21_title_terms_require_no_deficiency_disclaimer (L4202)
**Rule/source references:** [Current Form 21 conditions 10(a)–(d), 11(a), 12(a)–(b), 13(a)–(b)](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627.
**Proof boundary:** condition 10(a) gates possession on signature, deposit and balance security; risk/profit shifts to the purchaser upon possession, while the no-personal/vacant-occupation warranty is expressly acknowledged. Condition 11(a) gates transfer on condition 9 and either full payment or compliance with conditions 7 and 9. Condition 12 models the sheriff's discretionary insurance demand, full-value basis, purchaser proof/policy-continuity duties and the sheriff's optional replacement insurance after purchaser failure at the purchaser's cost. Condition 13 requires a title-deed/diagram or sectional-plan basis, servitudes/establishment conditions and the no-deficiency disclaimer. These are event/document safeguards, not a title search, insurance valuation or determination of transfer readiness.

### lean/ScheduleFormCatalogue.lean — First Schedule Form 17 — Rule 43 notice and conditional respondent reply
**Rule/source references:** [Current Form 17 transcription](../forms/FORM_2_2A_17_CURRENT.md) — GN R.1318/2018, GG 42064, effective 10 January 2019.
**Declarations:** 10
- structure Form17Rule43NoticeCompletion2026 (L4215)
- def ValidForm17Rule43NoticeCompletion2026 (L4230)
- def form17Rule43NoticeCompleteFixture (L4244)
- theorem form17_rule43_notice_accepts_complete_notice_and_reply (L4258)
- theorem form17_rule43_notice_rejects_wrong_ten_day_period (L4261)
- theorem form17_rule43_reply_requires_filing_when_respondent_intends_to_defend (L4265)
- theorem form17_rule43_reply_requires_rule6_service_address (L4269)
- theorem form17_rule43_reply_requires_service_on_applicant_or_attorney (L4273)
- theorem form17_rule43_reply_requires_admissions_denials_and_concise_defence (L4278)
- theorem form17_rule43_notice_accepts_no_reply_where_respondent_does_not_intend_to_defend (L4283)
**Proof boundary:** validates the notice's parties, orders sought, annexed applicant statement, printed ten-day period and date/attorney details. Where the respondent intends to defend, it requires a reply filed with the Registrar within ten days, a Rule 6(5)(b) service address, service on the applicant/attorney, admissions/denials and a concise defence. The no-defence branch does not demand a reply. The predicate does not calculate the deadline from a service date, determine whether a reply is legally sufficient on its merits, or model an extension/condonation.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 26 — sequential inspection and taxation-opposition windows
**Declarations:** 9
- structure Form26TaxationNoticeWorkflow2026 (L4303)
- def ValidForm26TaxationNoticeWorkflow2026 (L4316)
- def form26TaxationNoticeWorkflowCompleteFixture (L4330)
- theorem form26_taxation_workflow_accepts_opposition_after_inspection (L4342)
- theorem form26_taxation_workflow_rejects_opposition_window_before_inspection_expiry (L4346)
- theorem form26_taxation_workflow_rejects_opposition_without_items (L4351)
- theorem form26_taxation_workflow_rejects_opposition_without_reasons (L4356)
- theorem form26_taxation_workflow_accepts_pending_opposition_window (L4361)
- theorem form26_taxation_workflow_allows_taxation_after_expired_unopposed_window (L4370)
**Rule/source references:** [Form 26 transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — GN R.107/2020, GG 43000, Gazette pp. 35–36, effective 9 March 2020.
**Proof boundary:** enforces the ten-day inspection period followed by a distinct ten-day opposition period, requires the opposition window to open only after inspection expiry, and checks the listed objections and brief reasons where opposition is filed. It allows the unopposed bill to proceed for taxation without further notice only after both windows have expired. The model expresses event order, not date arithmetic; it does not decide calendar-day/court-day counting, weekend extensions, service-date calculation or judicial relief.


### lean/ScheduleFormCatalogue.lean — Form 26 — Rule 1 and Rule 70(3B) date-resolved periods
**Rule/source references:** Rule 1 and Rule 70(3B) in the supplied Rules transcription; GN R.107/2020, GG 43000, effective 9 March 2020; [Form 26 transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md).
**Declarations:** 10
- def rule70YearEndExcludedDatesForYear (L4389)
- def rule70YearEndExcludedDates (L4395)
- def form26InspectionDeadlineSpec (L4401)
- def form26OppositionDeadlineSpec (L4411)
- def resolveForm26Rule70Deadline (L4415)
- theorem form26_unqualified_days_use_rule1_court_days (L4420)
- theorem rule70_year_end_exclusion_includes_16_december_and_15_january (L4424)
- theorem rule70_year_end_exclusion_does_not_include_15_december_or_16_january (L4430)
- theorem form26_inspection_expiry_applies_rule1_and_rule70_exclusions (L4436)
- theorem form26_opposition_expiry_is_ten_court_days_after_inspection_expiry (L4441)
**Proof boundary:** resolves the two ten-day periods using Rule 1's default court-day unit, excluding weekends/public holidays and Rule 70(3B)(b)'s 16 December–15 January period. The regression example with notice received on 10 December 2026 resolves inspection expiry to 26 January 2027 and opposition expiry to 9 February 2027. The resolver uses a bounded one-year exclusion-date set and does not model any case-specific variation or condonation.

### lean/ScheduleFormCatalogue.lean — Form 17 — Rule 43 reply deadline resolved under Rule 1
**Rule/source references:** Rule 1 and Rule 43 in the supplied Rules transcription; [Form 17 transcription](../forms/FORM_2_2A_17_CURRENT.md) — GN R.1318/2018, GG 42064, effective 10 January 2019.
**Declarations:** 4
- def form17ReplyDeadlineSpec (L4454)
- def resolveForm17ReplyDeadline (L4464)
- theorem form17_unqualified_reply_days_use_rule1_court_days (L4469)
- theorem form17_reply_deadline_from_10_december_2026_is_28_december_2026 (L4473)
**Proof boundary:** selects Rule 1's default court-day unit for the unqualified ten-day reply period and resolves the example receipt date using the South African weekend/public-holiday calendar. It does not model case-specific judicial variation, condonation or whether the reply is substantively adequate.

### lean/RuleSpecificModels.lean — Rule 37 minute-filing deadline resolver
**Rule/source references:** [Rule 37(7), supplied source lines 2907–3020](../Uniform-Rules-of-Court.md#L2907-L3020).

**Declarations:** 2
- def rule37MinutesLatestDateSpecification (L3286)
- def rule37MinutesLatestDate (L3290)

**Proof boundary:** resolves the 25-court-day latest filing date for pre-trial conference minutes by counting backwards from the trial date; a cross-year/public-holiday regression is recorded in the Rule 36–37 deadline test block.


### lean/RuleSpecificModels.lean — Rule 35 backward deadline resolvers
**Rule/source references:** [Rule 35(8), (10), supplied source lines 2556–2724](../Uniform-Rules-of-Court.md#L2556-L2724).

**Declarations:** 4
- def rule35TrialDocumentParticularsDeadlineSpecification (L3061)
- def rule35TrialDocumentParticularsLatestDate (L3065)
- def rule35OriginalDocumentProductionDeadlineSpecification (L3070)
- def rule35OriginalDocumentProductionLatestDate (L3074)

**Proof boundary:** resolves the 15-court-day trial-particulars response cut-off and the five-court-day original-document notice cut-off by counting backwards from the trial/hearing date.


### lean/RuleSpecificModels.lean — Rule 34 and Rule 34A adversarial fixture

**Declarations:** 1
- def rule34ComprehensiveValidFixture (L43602)
**Rule/source references:** [Rule 34 and Rule 34A, supplied source lines 2398–2555](../Uniform-Rules-of-Court.md#L2398-L2555).

**Proof boundary:** supplies a baseline compliant Rule 34 notice/acceptance fixture for negative and conditional witnesses covering the 15-day acceptance boundary, alternative-address conditions, without-prejudice confidentiality and enforcement notice. The same regression batch tests Rule 34A's quantified payment cap, good-cause requirement for further applications and final contribution-adjustment scope.


### lean/RuleSpecificModels.lean — Rule 34A confidentiality and withdrawal trigger proofs
**Rule/source references:** [Rule 34A(8)–(9), supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Declarations:** 3
- theorem rule34a_order_requires_non_disclosure_until_quantum_is_determined (L14886)
- theorem rule34a_withdrawal_requires_court_consent_after_payment_or_order (L14900)
- theorem rule34a_no_payment_or_order_does_not_impose_special_withdrawal_consent (L14908)

**Proof boundary:** conditions non-disclosure on an interim-payment order and conditions special withdrawal consent on an interim payment or order. This avoids applying the subrules where neither statutory trigger exists.


### lean/RuleSpecificModels.lean — Rule 34(12) costs-reconsideration date resolver
**Rule/source references:** [Rule 34(12), supplied source lines 2398–2490](../Uniform-Rules-of-Court.md#L2398-L2490).

**Declarations:** 2
- def rule34CostsReconsiderationDeadlineSpecification (L14737)
- def rule34CostsReconsiderationNoticeExpiry (L14741)

**Proof boundary:** resolves the five-court-day period for written notice to the registrar after a costs judgment given in ignorance of the offer/tender.


### lean/RuleSpecificModels.lean — Rule 33 signatures and discretionary consequences
**Rule/source references:** [Rule 33(2), (4)–(6), supplied source lines 2354–2435](../Uniform-Rules-of-Court.md#L2354-L2435).

**Declarations:** 4
- theorem rule33_appropriate_judgment_requires_decided_question (L14506)
- theorem rule33_remaining_issue_directions_require_decided_question (L14513)
- theorem rule33_facts_admitted_at_trial_require_agreed_question_of_law (L14534)
- theorem rule33_judgment_without_evidence_requires_agreed_facts_admitted_at_trial (L14541)

**Proof boundary:** signature duties are conditional on whether parties are represented or personally appearing. Judgment and directions under subrule (5) remain independent discretionary consequences; subrule (6) does not compel admission of agreed facts or judgment without evidence, but constrains either choice when exercised.


### lean/RuleSpecificModels.lean — Rule 34A reconvention and procedural safeguards
**Rule/source references:** [Rule 34A(1)–(11), supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Declarations:** 11
- def Rule34AOrderFullyPermitted (L14796)
- def Rule34APaymentDisbursementCompliant (L14814)
- def Rule34AFurtherProcedureDirectionPermitted (L14820)
- theorem rule34a_application_permits_mutatis_mutandis_reconvention (L14853)
- theorem rule34a_application_requires_medical_costs_or_loss_of_income (L14861)
- def Rule34AReconventionApplicationPermitted (L14867)
- theorem rule34a_reconvention_application_applies_mutatis_mutandis (L14871)
- theorem rule34a_order_must_not_be_pleaded (L14893)
- def rule34aReconventionApplicationFixture (L43761)
- def rule34aInterimPaymentEligibleFixture (L43863)
- theorem rule34a_application_requires_medical_cost_or_income_loss_nexus (L44318)

**Proof boundary:** a reconvention route retains the same personal-injury/death and medical-cost/loss-of-income eligibility limits. Insurance and means are distinct alternatives. Payment disbursement is separate from order eligibility; the full-payment default, procedure-direction gateway, no-pleading/non-disclosure rule, withdrawal consent and all three final-adjustment occasions are modelled independently.



### lean/ScheduleFormCatalogue.lean — Form 17/26 integrated Rule workflow checks

**Declarations:** 9
- def Form17Rule43IntegratedWorkflowCompliant (L4490)
- theorem form17_rule43_integrated_defended_route_resolves_service_deadline (L4498)
- theorem form17_rule43_integrated_rejects_incorrect_resolved_deadline (L4509)
- theorem form17_rule43_integrated_no_defence_route_has_no_reply_deadline_duty (L4519)
- def Form26Rule70IntegratedWorkflowCompliant (L4538)
- theorem form26_rule70_integrated_accepts_opposed_taxation_route (L4557)
- theorem form26_rule70_integrated_rejects_unopposed_taxation_before_both_windows_expire (L4573)
- theorem form26_rule70_integrated_rejects_unexcepted_seasonal_taxation (L4597)
- theorem form26_rule70_integrated_accepts_written_absence_consent_in_season (L4613)
**Rule/source references:** [Rule 43 and Form 17](../Uniform-Rules-of-Court.md#L3856-L3914); [Rule 70(3B)–(4) and Form 26](../Uniform-Rules-of-Court.md#L6524-L6700); Gazette form sources GN R.1318/2018 and GN R.107/2020, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** composes the Form 17 conditional reply schema with the Rule 43 service-date resolver, preserving the no-defence/no-reply route. Composes Form 26's sequential inspection/opposition workflow with Rule 70 taxing-master notice requirements and the Rule 70(3C) seasonal set-down exceptions. The checks do not model extension/condonation, parse filed document text, or certify complete form schemas.



### lean/ScheduleFormCatalogue.lean — Form 21 integrated auction-to-registration workflow

**Declarations:** 10
- structure Form21AuctionToRegistrationWorkflow2024 (L4646)
- def ValidForm21AuctionToRegistrationWorkflow2024 (L4656)
- def form21AuctionToRegistrationCompleteFixture (L4704)
- theorem form21_auction_to_registration_accepts_complete_workflow (L4731)
- theorem form21_auction_to_registration_rejects_deposit_percentage_mismatch (L4735)
- theorem form21_auction_to_registration_rejects_guarantee_period_mismatch (L4742)
- theorem form21_auction_to_registration_rejects_possession_state_mismatch (L4749)
- theorem form21_auction_to_registration_rejects_transfer_after_cancelled_unreauctioned_sale (L4758)
- theorem form21_auction_to_registration_accepts_transfer_after_reauction (L4771)
- theorem form21_auction_to_registration_accepts_conditional_occupation_and_eviction (L4784)
**Rule/source references:** [Rule 46 and current Form 21](../Uniform-Rules-of-Court.md#L4380-L4540); GN R.5560/2024, GG 51627, pp. 24–26, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** composes the current sale-condition checklist, bid/sheriff safeguards, purchaser-default remedies, possession/eviction, conveyancer replacement, typed financial/occupation terms and transfer/insurance/title safeguards. Cross-record equality checks align the deposit percentage, guarantee period, possession state, conveyancer appointment, signatures, deposit, insurance and title terms. A cancelled sale cannot proceed directly to transfer unless it is reauctioned. The commission-completion flag is only a field-presence marker; the Gazette's blank condition 9(a) formula remains unresolved and is not inferred.



### lean/ScheduleFormCatalogue.lean — Form 17 and Form 26 typed field schemas

**Declarations:** 22
- def form17ReplyOnOrBeforeDeadline (L4817)
- structure Form17TypedNoticeSchema2026 (L4825)
- def ValidForm17TypedNoticeSchema2026 (L4843)
- def form17TypedNoticeCompleteFixture (L4866)
- theorem form17_typed_schema_accepts_complete_defended_notice (L4883)
- theorem form17_typed_schema_rejects_missing_applicant_identity (L4894)
- theorem form17_typed_schema_rejects_empty_orders_sought (L4898)
- theorem form17_typed_schema_rejects_reply_after_rule43_deadline (L4902)
- theorem form17_typed_schema_rejects_reply_before_service_date (L4910)
- theorem form17_typed_schema_rejects_missing_reply_service_address (L4918)
- theorem form17_typed_schema_accepts_no_defence_without_reply_fields (L4922)
- theorem form17_typed_schema_rejects_invalid_applicant_signature_date (L4934)
- structure Form26TypedNoticeSchema2026 (L4940)
- def ValidForm26TypedNoticeSchema2026 (L4960)
- def form26TypedNoticeCompleteFixture (L4982)
- theorem form26_typed_schema_accepts_complete_taxation_notice (L5001)
- theorem form26_typed_schema_rejects_missing_case_number (L5004)
- theorem form26_typed_schema_rejects_missing_bill_of_costs (L5008)
- theorem form26_typed_schema_rejects_wrong_inspection_period (L5012)
- theorem form26_typed_schema_rejects_wrong_opposition_period (L5016)
- theorem form26_typed_schema_rejects_missing_inspection_address (L5020)
- theorem form26_typed_schema_rejects_invalid_signed_date (L5024)
**Rule/source references:** [Rule 43 and Form 17](../Uniform-Rules-of-Court.md#L3856-L3914); [Rule 70(3B)–(4) and Form 26](../Uniform-Rules-of-Court.md#L6524-L6700); Gazette form sources GN R.1318/2018 and GN R.107/2020, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** adds typed text/date/requiredness checks to the existing Form 17 and Form 26 Boolean/workflow models. Form 17 validates division and party names, at least one non-empty order, annexed statement, applicant signature/date, and the defended reply's filing, date, Rule 6(5)(b) address, service, admissions/denials and concise defence. The actual reply date is checked against the Rule 43 deadline resolver. The no-defence route leaves reply fields optional. Form 26 validates case/party/party-giving-notice, taxing-master place, inspection address/hours, attached bill, the two printed ten-day periods, attorney/recipient particulars, signature and valid date. Free-text legal sufficiency and complete production schemas remain outside this predicate.



### lean/ScheduleFormCatalogue.lean — Rule 54 / Form 16B typed contact supplement
**Rule/source references:** [Rule 54(8)(d)(iv)–(v)](../Uniform-Rules-of-Court.md#L5324-L5386); [Form 16B source discrepancy](../forms/FORM_16B_CRIMINAL_SUBPOENA.md); GN R.7531/2026, GG 54757.

**Declarations:** 12
- structure Rule54Form16BContactSupplement2026 (L5042)
- def ValidRule54Form16BContactSupplement2026 (L5049)
- def Rule54Form16BTypedContactAlignmentCompliant (L5059)
- def rule54Form16BContactSupplementCompleteFixture (L5066)
- def rule54Form16BAlignmentAudiovisualFixture (L5073)
- theorem rule54_form16b_typed_contact_alignment_accepts_complete_supplement (L5083)
- theorem rule54_form16b_typed_contact_rejects_missing_dpp_name (L5094)
- theorem rule54_form16b_typed_contact_rejects_missing_dpp_contact (L5100)
- theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_name (L5106)
- theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_contact (L5112)
- theorem rule54_form16b_typed_contact_accepts_authorised_audiovisual_route (L5118)
- theorem rule54_form16b_typed_contact_allows_no_coordinator_when_not_authorised (L5130)

**Proof boundary:** introduces a separate typed companion record for the DPP's name/contact details and, when audiovisual testimony is authorised, the coordinator's name/contact details. The compositional predicate requires the existing Form 16B/Rule 54 alignment model plus the typed supplement. Positive/negative checks cover missing DPP identity/contact, missing coordinator identity/contact when required, and the no-coordinator branch when audiovisual testimony is not authorised. This does not add fields to the promulgated form or establish formal acceptance of a supplemental document; the source/form discrepancy remains a legal interpretation/formal-correction gate.



### lean/ScheduleFormCatalogue.lean — Form 17/26 Rule 27(3) late-response condonation bridges
**Rule/source references:** [Rule 27(3)](../Uniform-Rules-of-Court.md#L1984-L2005), [Rule 43/Form 17](../Uniform-Rules-of-Court.md#L3856-L3914), and [Rule 70/Form 26](../Uniform-Rules-of-Court.md#L6524-L6700).

**Declarations:** 8
- def rule27FormDeadlineCondonationGrantedFixture (L5148)
- def rule27FormDeadlineCondonationWithoutGoodCauseFixture (L5163)
- def Form17Rule43LateReplyCondonationRouteCompliant (L5167)
- def Form26Rule70LateOppositionCondonationRouteCompliant (L5177)
- theorem form17_rule43_late_reply_requires_and_accepts_rule27_condonation (L5186)
- theorem form17_rule43_late_reply_without_good_cause_is_not_condoned (L5196)
- theorem form26_rule70_late_opposition_requires_and_accepts_rule27_condonation (L5207)
- theorem form26_rule70_late_opposition_without_good_cause_is_not_condoned (L5217)

**Proof boundary:** the Form 17 bridge identifies a filed reply outside the ten-court-day period; the Form 26 bridge identifies a notice of opposition filed outside its opposition window. Each route requires actual Rule 27(3) condonation, identified non-compliance and good cause. The positive fixture deliberately sets noticeOfApplication to False: Rule 27(3)'s text does not import the Rule 27(1) notice-of-application condition. The negative fixtures reject a purported condonation without good cause. These bridges do not guarantee condonation, decide good cause, or integrate Rule 27 relief with the automatic Rule 26 bar state.



### lean/ScheduleFormCatalogue.lean — Rule 26 automatic bar / Rule 27 relief integration
**Rule/source references:** [Rule 26](../Uniform-Rules-of-Court.md#L1970-L1983), [Rule 27](../Uniform-Rules-of-Court.md#L1984-L2005), and the existing Rule 25 deadline-to-Rule 26 bar bridge in RuleSpecificModels.

**Declarations:** 8
- def rule26BarRule27LateExtensionFixture (L5237)
- def rule26BarRule27ApplicationOnlyFixture (L5245)
- def Rule26BarRule27ReliefCompliant (L5260)
- def Rule26BarLiftedByRule27Relief (L5272)
- theorem rule26_bar_rule27_late_extension_and_expiry_order_lift_bar (L5280)
- theorem rule26_bar_rule27_condonation_order_lifts_bar (L5294)
- theorem rule26_bar_rule27_application_alone_does_not_lift_bar (L5308)
- theorem rule26_bar_rule27_condonation_without_good_cause_does_not_lift_bar (L5322)

**Proof boundary:** the bridge requires an existing Rule 26 bar and a compliant Rule 27 remedy. The Rule 27(2) route requires a late extension/abridgement order and an actual recall/variation/cancellation of expiry consequences; the Rule 27(3) route requires actual condonation, identified non-compliance and good cause. The negative witnesses show that an application alone does not lift the bar and that condonation without good cause is invalid. It does not invent an independent automatic removal mechanism or decide the court's discretion.



### lean/ScheduleFormCatalogue.lean — Form 21 Rule 46(11) chronology and evidence-reference audit
**Rule/source references:** [Rule 46(11)](../Uniform-Rules-of-Court.md#L4379-L4394) and the current Form 21 source record [GN R.5560/2024](../forms/FORM_21_CURRENT_2024.md).

**Declarations:** 37
- inductive Form21AuctionToRegistrationEvent2024 (L5347)
- structure Form21AuctionToRegistrationEventRecord2024 (L5359)
- def Form21GregorianDateBefore (L5365)
- def Form21FindAuctionEventRecord (L5373)
- def Form21AuctionEventOccursBefore (L5383)
- def Form21AuctionEventEvidenceAuditComplete (L5396)
- def Form21AuctionEventDatesValid (L5407)
- def ValidForm21AuctionToRegistrationChronology2024 (L5415)
- def Form21AuctionToRegistrationAuditComplete (L5450)
- def form21CancelledReauctionedWorkflowFixture (L5456)
- def form21SheriffReportEventFixture (L5469)
- def form21PurchaserNoticeEventFixture (L5474)
- def form21JudgeCancellationEventFixture (L5479)
- def form21PropertyReauctionEventFixture (L5484)
- def form21TransferRegisteredEventFixture (L5489)
- def form21CancelledReauctionEventRecordsFixture (L5494)
- def form21CancelledReauctionMissingEvidenceFixture (L5502)
- def form21CancelledReauctionInvalidCalendarDateFixture (L5510)
- theorem form21_auction_to_registration_accepts_chronology_and_evidence_log (L5519)
- theorem form21_auction_to_registration_rejects_notice_after_cancellation (L5524)
- theorem form21_auction_to_registration_rejects_reauction_before_cancellation (L5533)
- theorem form21_auction_to_registration_rejects_transfer_before_reauction (L5542)
- theorem form21_auction_to_registration_evidence_audit_rejects_missing_reference (L5551)
- theorem form21_auction_to_registration_legal_chronology_is_separate_from_evidence_audit (L5555)
- theorem form21_auction_to_registration_rejects_invalid_calendar_date (L5562)
- def form21BidDisputeReauctionedWorkflowFixture (L5687)
- def form21SheriffRefusalReauctionedWorkflowFixture (L5695)
- def form21BidDisputeEventFixture (L5704)
- def form21BidDisputeReauctionEventFixture (L5709)
- def form21SheriffRefusalEventFixture (L5714)
- def form21ImmediateReauctionAfterRefusalEventFixture (L5719)
- def form21BidDisputeReauctionEventRecordsFixture (L5725)
- def form21SheriffRefusalReauctionEventRecordsFixture (L5731)
- theorem form21_auction_to_registration_accepts_bid_dispute_reauction_chronology (L5737)
- theorem form21_auction_to_registration_rejects_reauction_before_bid_dispute (L5742)
- theorem form21_auction_to_registration_accepts_sheriff_refusal_reauction_chronology (L5749)
- theorem form21_auction_to_registration_rejects_reauction_before_sheriff_refusal (L5754)

**Proof boundary:** adds typed event kinds and records with Gregorian dates and evidence-reference strings. The cancellation route requires the sheriff report and purchaser notice to precede judicial cancellation, re-auction to follow cancellation, and transfer after re-auction. The evidence-reference audit is deliberately separate from legal chronology: an empty reference fails the audit-quality predicate but does not by itself invalidate the legal workflow. Fixture references are illustrative, not real document identifiers. Event dates are compared lexicographically by year/month/day and every recorded event date must now pass the shared Gregorian calendar-validity predicate. A negative regression rejects 30 February 2026. Bid-dispute and sheriff-refusal re-auction paths are also ordered by their typed events; the model does not authenticate evidence, identify actors, or model the full event lifecycle.



### lean/ScheduleFormCatalogue.lean — Form 17/Form 26 Rule 27(1)–(2) late-extension routes
**Rule/source references:** [Rule 27(1)–(2)](../Uniform-Rules-of-Court.md#L1984-L2005), [Rule 43/Form 17](../Uniform-Rules-of-Court.md#L3856-L3914), and [Rule 70/Form 26](../Uniform-Rules-of-Court.md#L6524-L6700).

**Declarations:** 9
- def rule27FormDeadlineExtensionWithoutGoodCauseFixture (L5577)
- def Form17Rule43LateReplyExtensionRouteCompliant (L5581)
- def Form26Rule70LateOppositionExtensionRouteCompliant (L5592)
- theorem form17_rule43_late_reply_accepts_rule27_late_extension_order (L5602)
- theorem form26_rule70_late_opposition_accepts_rule27_late_extension_order (L5616)
- theorem form17_rule43_late_reply_rejects_extension_application_without_order (L5630)
- theorem form26_rule70_late_opposition_rejects_extension_application_without_order (L5643)
- theorem form17_rule43_late_reply_rejects_extension_without_good_cause (L5656)
- theorem form26_rule70_late_opposition_rejects_extension_without_good_cause (L5671)

**Proof boundary:** a late Form 17 reply or Form 26 opposition is admitted by this route only with an actual court extension/abridgement grant, the Rule 27(1) covered-time-limit/notice/good-cause gateway, an application after expiry, and a compliant Rule 27(2) expiry-consequence order. Separate negative witnesses reject an application without an order and an order without good cause. This is distinct from the Rule 27(3) condonation route; it does not decide judicial discretion or complete all form schemas.




### lean/RuleSpecificModels.lean — Rule 31(5)(d)–(e) — registrar costs and reconsideration
**Rule/source references:** [Rule 31(5)(d)–(e), supplied source lines 2135–2251](../Uniform-Rules-of-Court.md#L2135-L2251)
**Declarations:** 8
- inductive Rule31RegistrarCostsDisposition (L44372)
- structure Rule31RegistrarCostsFacts (L44378)
- def Rule31RegistrarCostsCompliant (L44385)
- theorem rule31_registrar_cost_scale_uses_claim_value_excluding_consent (L44398)
- theorem rule31_registrar_cost_exception_is_not_filled_by_rule31 (L44405)
- structure Rule31RegistrarReconsiderationFacts (L44417)
- def Rule31RegistrarReconsiderationPermitted (L44424)
- theorem rule31_registrar_reconsideration_requires_dissatisfaction_and_20_day_setdown (L44431)

**Proof boundary:** the ordinary registrar-cost disposition is selected by claim value excluding consent to jurisdiction: Magistrates' Court Table A plus sheriff fees within that value limit, and Rule 70 Section B items 1–2 plus sheriff fees in other cases. When taxation is required or the registrar requires a court decision, the model deliberately records an unresolved disposition rather than inventing a tariff result. Reconsideration is restricted to a dissatisfied party who sets the matter down within 20 days after acquiring knowledge of a registrar judgment or direction. The numeric day-count is not yet integrated with the Rule 1 calendar resolver.

### lean/RuleSpecificModels.lean — Rule 32(6), (9) — split balance and attorney-and-client costs
**Rule/source references:** [Rule 32(6) and (9), supplied source lines 2252–2353](../Uniform-Rules-of-Court.md#L2252-L2353)
**Declarations:** 4
- theorem rule32_partial_defence_requires_leave_and_balance_disposition (L44441)
- theorem rule32_mixed_and_partial_defence_requires_both_orders (L44450)
- theorem rule32_attorney_client_costs_require_stay_and_rule32_9a_ground (L44462)
- theorem rule32_paid_balance_precludes_duplicate_balance_judgment (L44588)

**Proof boundary:** the partial-defence route requires leave for the defended part and exactly one balance disposition: payment without a duplicate judgment, or judgment on the unpaid balance. A paid balance cannot simultaneously attract a duplicate balance judgment. Where the mixed-defendant and partial-claim triggers coexist, both split orders are required. Attorney-and-client costs under Rule 32(9)(a) are linked to the stay and the statutory ground for that stay. The model preserves the Rule's discretionary language; calendar computation, the remaining evidence alternatives and source/version proof remain open.

### lean/TrialAndRemedialModels.lean — Rule 33(2)(b) — selected set-down procedure
**Rule/source references:** [Rule 33(2)(b), supplied source lines 2354–2397](../Uniform-Rules-of-Court.md#L2354-L2397)
**Declarations:** 4
- inductive Rule33SpecialCaseSetDownProcedure (L5407)
- structure Rule33SpecialCaseSetDownChoice (L5412)
- def Rule33SpecialCaseSetDownChoiceCompliant (L5417)
- theorem rule33_selected_setdown_procedure_must_be_convenient (L5423)

**Proof boundary:** set-down is represented as an explicit choice between trial procedure and opposed-application procedure; the chosen mode must be the one identified as convenient. Positive witnesses cover either selected mode and a negative witness rejects selection of a mode that is not convenient. This does not resolve the comparative judgement of convenience, remaining Rule 33 judicial discretion, or the full source/version audit.



### lean/TrialAndRemedialModels.lean — Rule 34(14) — extended application contexts
**Rule/source references:** [Rule 34(14), supplied source transcription line 2484](../Uniform-Rules-of-Court.md#L2484).
**Declarations:** 6
- structure Rule34ExtendedApplicationFacts (L363)
- def Rule34ExtendedApplicationCompliant (L370)
- theorem rule34_extended_application_requires_the_selected_relief_context (L379)
- theorem rule34_extended_application_inherits_the_comprehensive_rule34_safeguards (L388)
- theorem rule34_extended_application_requires_rule34_context_marker (L394)
- def rule34ExtendedApplicationValidSafeguards (L400)

**Proof boundary:** the existing three-way context enum (motion, reconvention, Rule 13 third-party relief) is now connected to the claim actually being advanced. A valid selected context requires the matching relief predicate, the explicit Rule 34 extended-application marker, and the comprehensive Rule 34 notice, acceptance, performance, address, costs and confidentiality safeguards. Three positive context fixtures and two negative fixtures reject a context mismatch or missing extension marker. This is a contract bridge; it does not claim that every underlying Rule 34 exception, remedy or date path is complete.



### lean/RuleSpecificModels.lean — Rule 35(7) — application gateway and discretionary compliance relief
**Rule/source references:** [Rule 35(7), supplied source transcription line 2632](../Uniform-Rules-of-Court.md#L2632).
**Declarations:** 1
- theorem rule35_compliance_order_requires_application_and_initial_default (L365)

**Proof boundary:** a compliance order now requires both an initial discovery/inspection default and an application by the party seeking discovery or inspection. A later dismissal or defence strike-out additionally requires continued default after the compliance order. A positive fixture proves the sanction route; negative fixtures reject an order without an application and a sanction without continued default. A separate positive witness preserves the court's discretion to decline to order compliance or a sanction.

### lean/RuleSpecificModels.lean — Rule 36(2)(c) — conditional expense and remuneration terms
**Rule/source references:** [Rule 36(2)(c)(i)–(iii), supplied source transcription line 2755](../Uniform-Rules-of-Court.md#L2755).
**Declarations:** 5
- def Rule36MedicalExpenseTermsCompliant (L15060)
- theorem rule36_immobility_expenses_follow_actual_need (L15292)
- theorem rule36_actual_lost_remuneration_is_subject_to_daily_ministerial_cap (L15302)
- theorem rule36_paid_examination_expenses_are_costs_in_cause_unless_court_directs_otherwise (L15311)
- def rule36MedicalNoticeValidFixture (L15320)

**Proof boundary:** motor-vehicle travel and attendant expenses are conditional on immobility and the actual need for an attendant; actual remuneration loss triggers both the payment term and the opaque Minister-determined per-day cap; amounts paid under Rule 36 expense provisions are costs in the cause unless the court directs otherwise. Positive and negative fixtures test each trigger and the preserved judicial exception. The model does not invent the external Ministerial amount or tariff.



### lean/RuleSpecificModels.lean — Rule 42 — variation/rescission grounds, notices and actual orders
**Rule/source references:** [Rule 42, supplied source text, lines 3835–3855](../Uniform-Rules-of-Court.md#L3835)
**Declarations:** 8
- def rule42Default (L16430)
- def Rule42ApplicationRouteCompliant (L16451)
- def Rule42ProposedOrderNoticeCompliant (L16458)
- def Rule42OrderIssuable (L16462)
- def rule42JudicialDecisionValidRoute (L16501)
- structure Rule42JudicialDecision (L16512)
- def Rule42JudicialDecisionCompliant (L16516)
- theorem rule42_actual_order_requires_ground_and_both_notice_stages (L16519)

**Proof boundary:** the typed route distinguishes the enumerated ground, affected-party application notice, universal proposed-order notice and actual judicial decision. Mero motu action does not waive the proposed-order notice requirement. Positive/negative witnesses test application and notice routes. Full remedy interactions, every exception, operative-version/source-image proof and independent practitioner review remain open.



### lean/RuleSpecificModels.lean — Rule 43 — respondent default and hearing notice
**Rule/source references:** [Rule 43, supplied source text, lines 3856–3914](../Uniform-Rules-of-Court.md#L3856)
**Declarations:** 2
- theorem rule43_hearing_default_requires_missing_ten_day_reply (L16786)
- theorem rule43_nondefault_respondent_requires_ten_day_hearing_notice (L16793)

**Proof boundary:** the typed route distinguishes the enumerated ground, affected-party application notice, universal proposed-order notice and actual judicial decision. Mero motu action does not waive the proposed-order notice requirement. Positive/negative witnesses test application and notice routes. Full remedy interactions, every exception, operative-version/source-image proof and independent practitioner review remain open.



### lean/RuleSpecificModels.lean — Rule 48(1), (3), (5), (6)(b) and Rule 49(2)–(3) — date-linked review and appeal notices
**Rule/source references:** [Rule 48, supplied source text lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [Rule 49, supplied source text lines 4796–4985](../Uniform-Rules-of-Court.md#L4796-L4985).
**Declarations:** 10
- def rule48FurtherInformationSubmissionDeadlineSpecification (L45015)
- def rule48DeadlineWindowSatisfied (L45019)
- structure Rule48DeadlineTimeline (L45028)
- def Rule48DeadlineTimelineCompliant (L45045)
- def rule48DeadlineTimelineValidFixture (L45094)
- def rule49AppealNoticeDeadlineSpecification (L45208)
- def rule49CrossAppealNoticeDeadlineSpecification (L45212)
- structure Rule49NoticeDateTimeline2026 (L45216)
- def Rule49NoticeDateContractCompliant (L45226)
- def rule49NoticeAndCrossAppealValidFixture (L45254)

**Proof boundary:** Rule 48's date contract joins the existing Rule 1 court-day deadline specifications for the 15-day review notice, 20-day stated case, optional 15-day submissions, conditional 20-day report, optional 10-day further submissions and optional 10-day response to further information. The timeline rejects omitted or misordered trigger events and late stages; it preserves the optionality of party submissions and the further-information response. Rule 49(2)–(3) now binds the 20-court-day notice of appeal and 10-court-day cross-appeal notice to actual Gregorian dates, including on-time, one-day-late and good-cause-extension witnesses. These tests validate the specified calendar paths only; Rule 48/49 remain Partial pending every branch, historical source/version, exceptions, remedies and independent review.


### lean/RuleSpecificModels.lean — Rule 51(1) — registered-post address exception
**Rule/source references:** [Rule 51(1), supplied source lines 5167–5224](../Uniform-Rules-of-Court.md#L5167-L5224)
**Declarations:** 1
- theorem rule51_registered_post_is_expressly_permitted_with_prescribed_address (L26783)

**Proof boundary:** Registered post is an expressly permitted service route only under the current Rule 51 notice-service predicate and requires an address appearing on the notice of appeal or later furnished to the registrar in writing. This replaces the obsolete theorem identifier; the no-other-means condition remains in the parent predicate.

### lean/RuleSpecificModels.lean — Rule 49(2)–(3), (7)(a) — notice dates and current record acceptance
**Rule/source references:** [Rule 49(2)–(3) and current Rule 49(7)(a), supplied source lines 4796–4985](../Uniform-Rules-of-Court.md#L4796-L4985); [GN R.6975/2025 current-version/deletion overlay](../CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 8
- def Rule49NoticeDateAndSemanticContractCompliant (L45240)
- theorem rule49_cross_appeal_date_presence_matches_notice_semantics (L45247)
- structure Rule49CurrentRecordAcceptance2026 (L45315)
- def Rule49CurrentRecordAcceptanceCompliant2026 (L45342)
- def Rule49CurrentRecordAcceptanceRouteCompliant2026 (L45328)
- theorem rule49_current_record_acceptance_requires_current_ejustice_or_paper_route (L45347)
- def rule49CurrentRecordAcceptanceEJusticeFixture2026 (L45355)
- def rule49CurrentRecordAcceptanceOfflineFixture2026 (L45368)

**Proof boundary:** The date contract binds the 20-court-day notice of appeal and the 10-court-day cross-appeal notice to their distinct trigger dates and requires the optional cross-appeal date to be present exactly when that route is used. Current Rule 49(7)(a) record acceptance distinguishes e-Justice delivery, the three-filed/two-served offline route, and the registrar's late-acceptance route supported by written agreement or the prescribed affidavit/condonation indication. No 40-court-day lapse consequence is included in this current contract.

### lean/RuleSpecificModels.lean — Rule 49(7)(c)–(d), historical before 30 January 2026 — record default and lapse
**Rule/source references:** [Former Rule 49(7)(c)–(d), supplied Rule 49 source text lines 4796–4985](../Uniform-Rules-of-Court.md#L4796-L4985); [GN R.6975/2025 deletion effective 30 January 2026](../CURRENT_RULE_SOURCE_BASELINE.md).
**Rule/source references:** Former Rule 49(7)(c)–(d), deleted by GN R.6975/2025, GG 53897, effective 30 January 2026; disposition recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`.
**Declarations:** 12
- structure Rule49Pre30Jan2026RecordDeliveryTimingFacts (L45429)
- def Rule49Pre30Jan2026RecordDeliveryTimingCompliant (L45444)
- theorem rule49_pre30jan2026_accepted_application_requires_record_or_permitted_late_record_route (L45471)
- theorem rule49_pre30jan2026_record_application_lapse_order_requires_other_party_application_after_40_court_days (L45497)
- def rule49Pre30Jan2026RecordDeliveryTimingValidFixture (L45513)
- def rule49Pre30Jan2026RecordLapseDeadlineSpecification (L45798)
- def rule49Pre30Jan2026RecordLapseDeadlineExpiry (L45802)
- structure Rule49Pre30Jan2026RecordLapseDateTimeline (L45807)
- def Rule49Pre30Jan2026RecordLapseDateTimelineCompliant (L45816)
- def rule49Pre30Jan2026RecordLapseValidFixture (L45857)
- structure Rule49Pre30Jan2026RecordDeliveryIntegratedTimeline (L45929)
- def Rule49Pre30Jan2026RecordDeliveryIntegratedTimelineCompliant (L45933)

**Proof boundary:** The historical model retains the former 40-court-day record-filing/service period and other-party application for a lapse order, joined to actual Gregorian dates. It is available for historical/version analysis only and is not composed into `Rule49CivilAppealCurrent2026` or the current Rule 49(7)(a) acceptance contract. No historical state is treated as an active obligation after the 30 January 2026 deletion.


### lean/RuleSpecificModels.lean — Rule 53(1)–(6) — integrated review date timeline
**Rule/source references:** [Rule 53, supplied source lines 5256–5323](../Uniform-Rules-of-Court.md#L5256-L5323) with Rule 1 court-day computation
**Declarations:** 3
- structure Rule53ReviewDateTimeline2026 (L45601)
- def Rule53ReviewDateTimelineCompliant2026 (L45619)
- def rule53ReviewDateTimelineValidFixture2026 (L45694)

**Proof boundary:** The date contract joins record dispatch/availability, amendment, original or amended opposition notice, answering affidavit and reply affidavit to their separate triggers and Rule 1 periods. Lower bounds prevent events from predating receipt/availability and same-day receipt/service is permitted where the source allows it. Existing positive/negative examples exercise core timely and late routes; year/holiday, remaining service and amended-notice combinations remain open.

### lean/RuleSpecificModels.lean — Rule 50(5), (7), (9) — hearing preparation date timeline
**Rule/source references:** [Rule 50, supplied source lines 5043–5165](../Uniform-Rules-of-Court.md#L5043-L5165) and Rule 1 court-day computation
**Declarations:** 8
- def rule50HearingLeadDeadlineSpecification (L46064)
- def rule50SetDownNoticeDeadlineSpecification (L46068)
- def rule50RecordServiceLeadDeadlineSpecification (L46072)
- def rule50AppellantHeadsLeadDeadlineSpecification (L46076)
- def rule50RespondentHeadsLeadDeadlineSpecification (L46080)
- def rule50CourtDayMinimumLeadSatisfied (L46084)
- structure Rule50HearingDateTimeline2026 (L46091)
- def Rule50HearingDateTimelineCompliant2026 (L46102)

**Proof boundary:** The timeline binds simultaneous registrar record lodging, a 40-court-day hearing lead unless all parties consent in writing to an earlier date, 20-court-day set-down notice, 15-court-day certified-record service, appellant heads and 10-court-day respondent heads. Eight regression examples exercise the exact no-consent limits, the written-consent alternative, one-day-late notice/service/heads, and failure to lodge the record at the hearing-date application.