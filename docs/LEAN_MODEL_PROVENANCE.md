# Lean model declaration provenance inventory
**Generated:** 1 January 2027
**Scope:** all declaration-level constants, theorems, structures, inductives and abbreviations in the eight Lean modules included in the formalisation build.
**Inventory size:** 4692 declarations across 406 module/section groups; 405 groups have explicit Rule/Gazette/document source links.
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
- inductive Rule53ReviewDecisionMaker2026 (L5317)
- theorem rule53_review_notice_must_be_served_on_decisionmaker_and_affected_parties (L5381)
- theorem rule53_record_access_follows_current_2026_channel_conditions (L5392)
- theorem rule49_current_lapse_flag_exactly_tracks_absence_of_both_setdown_routes (L23849)
- def Rule51CurrentSetDownCompliant (L24208)
- def Rule51CurrentRecordResponsibilityCompliant (L24215)
- def Rule51CurrentWrittenArgumentCompliant (L24222)
- theorem rule51_current_setdown_requires_eligible_appeal_actor_notice_and_judge_president_day (L24276)
- theorem rule51_current_record_responsibility_follows_representation_status (L24286)
- theorem rule51_current_written_arguments_require_both_parties_and_mutatis_mutandis_content (L24295)
- theorem rule51_current_offline_written_arguments_require_four_simultaneous_copies (L24306)
- theorem rule51_registered_post_requires_no_other_means_and_rule51_address (L24313)
- theorem rule51_current_section309c_notice_requires_both_recipients (L24322)
- theorem rule51_current_shorter_section309c_notice_requires_both_agreements (L24331)
- def rule51CurrentCompliantFixture (L33495)
### lean/RuleSpecificModels.lean — Rule 53(2), (4)–(7) — review procedure
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255); [Rule 6, current replying-affidavit and set-down provisions](../Uniform-Rules-of-Court.md#L792)
**Declarations:** 11  
- inductive Rule53OppositionNoticeTrigger (L5666)
- structure Rule53ReviewProcedure2026 (L5711)
- def ValidRule53ReviewProcedure2026 (L5739)
- theorem rule53_subrule2_requires_identification_and_supporting_affidavit (L5765)
- theorem rule53_subrule4_amendment_is_limited_to_ten_days (L5772)
- theorem rule53_subrule5_opposition_notice_is_limited_to_fifteen_days (L5781)
- theorem rule53_subrule7_imports_rule6_setdown_procedure (L5791)
- def rule53ApplicantAmendmentDeadlineSpecification (L5805)
- def rule53OppositionNoticeDeadlineSpecification (L5809)
- def rule53OppositionAffidavitDeadlineSpecification (L5813)
- def rule53ReplyAffidavitDeadlineSpecification (L5817)
### lean/RuleSpecificModels.lean — Rule 53 deadline arithmetic and regressions
**Rule/source references:** [Rule 53(1)(b), (4)–(6)](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 8  
- def rule53ApplicantAmendmentExpiry (L5821)
- def rule53OppositionNoticeExpiry (L5825)
- def rule53OppositionAffidavitExpiry (L5829)
- def rule53ReplyAffidavitExpiry (L5834)
- theorem rule53_amendment_window_counts_ten_court_days_across_easter (L5886)
- theorem rule53_opposition_notice_counts_fifteen_court_days_across_easter (L5890)
- theorem rule53_opposition_affidavit_counts_thirty_court_days_after_amendment_window (L5894)
- theorem rule53_reply_affidavit_counts_ten_court_days (L5898)
### lean/RuleSpecificModels.lean — Rule 53(1) — scope and show-cause notice
**Rule/source references:** [Rule 53(1), GN R.6975/2025, GG 53897, pp. 38–39](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025)
**Declarations:** 3  
- structure Rule53ReviewNoticeScope2026 (L5629)
- def ValidRule53ReviewNoticeScope2026 (L5639)
- theorem rule53_subrule1_saving_clause_and_show_cause_relief (L5648)
### lean/RuleSpecificModels.lean — Rule 6 set-down routes imported by Rule 53(7)
**Rule/source references:** [Rule 6(5)(c), (f)](../Uniform-Rules-of-Court.md#L792); [Rule 53(7)](../Uniform-Rules-of-Court.md#L5255)
**Declarations:** 7  
- inductive Rule6SetDownRoute2026 (L5674)
- structure Rule6SetDownProcedure2026 (L5681)
- def ValidRule6SetDownProcedure2026 (L5690)
- theorem rule53_subrule7_requires_valid_rule6_setdown_route (L5798)
- theorem rule6_march10_precedes_march24 (L10535)
- theorem rule6_march24_is_on_opposition_deadline (L10541)
- theorem rule6_march25_is_after_march24_deadline (L10547)
### lean/RuleSpecificModels.lean — Rule 53 positive and negative deadline boundary tests
**Rule/source references:** [Rule 53(4)–(6), GN R.6975/2025](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 1 deadline computation](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 9  
- def rule53DeadlineSatisfied (L5839)
- theorem rule53_amendment_deadline_accepts_tenth_court_day (L5846)
- theorem rule53_amendment_deadline_rejects_eleventh_court_day (L5851)
- theorem rule53_opposition_notice_accepts_fifteenth_court_day (L5856)
- theorem rule53_opposition_notice_rejects_sixteenth_court_day (L5861)
- theorem rule53_opposition_affidavit_accepts_thirtieth_court_day (L5866)
- theorem rule53_opposition_affidavit_rejects_thirty_first_court_day (L5871)
- theorem rule53_reply_affidavit_accepts_tenth_court_day (L5876)
- theorem rule53_reply_affidavit_rejects_eleventh_court_day (L5881)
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
- structure Rule10JoinderFacts (L7363)
- def Rule10ValidPlaintiffJoinder (L7372)
- def Rule10ValidDefendantJoinder (L7376)
- def Rule10ConditionalPlaintiffJoinderAvailable (L7380)
- def Rule10SeparateTrialsAreDiscretionary (L7383)
- theorem rule10_plaintiff_joinder_requires_entitlement_and_common_question (L7386)
- theorem rule10_defendant_joinder_requires_common_question (L7392)
**Proof boundary:** models plaintiff and defendant common-question joinder, conditional plaintiff joinder and separate-trial discretion. Full costs discretion and conditional joinder mechanics need further proof.
### lean/RuleSpecificModels.lean — Rule 15 — change of parties
**Rule/source references:** [Rule 15, Uniform Rules of Court, source transcription lines 1406–1443](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1406-L1443).
**Declarations:** 13  
- inductive PartyStatusEvent (L126)
- def StatusEventAloneTerminates (L133)
- theorem rule15_status_event_alone_does_not_terminate (L135)
- structure Rule15PartyChange (L6693)
- def Rule15ProceedingsContinue (L6709)
- def Rule15ValidAdditionOrSubstitution (L6712)
- structure Rule15RepresentativeSuccession (L6725)
- def Rule15ValidRepresentativeSuccession (L6731)
- structure Rule15ReviewOfSubstitution (L6737)
- def Rule15TimelyReviewApplication (L6743)
- theorem rule15_status_change_does_not_terminate_unless_cause_extinguished (L6746)
- theorem rule15_addition_after_opposed_hearing_requires_leave (L6751)
- theorem rule15_substitution_review_is_limited_to_twenty_days (L6757)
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
- structure Rule35DiscoveryScope (L27995)
- def ValidRule35DiscoveryScope (L28005)
- structure Rule35OtherPartyUseOfUndisclosedDocument (L28013)
- def MayUseRule35UndisclosedDocumentAsOtherParty (L28019)
- structure Rule35RAFSection21Discovery (L28024)
- def ValidRule35RAFSection21Discovery (L28032)
- structure Rule35FormerPossessionLocation (L28041)
- def ValidRule35FormerPossessionLocation (L28048)
- structure Rule35CourtProductionDisposition (L28054)
- def ValidRule35CourtProductionDisposition (L28059)
### lean/RuleSpecificModels.lean — Rule 36 — inspections, examinations and expert testimony
**Rule/source references:** [Rule 36, Uniform Rules of Court, source transcription lines 2725–2906](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2725-L2906).
**Declarations:** 45  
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
- structure Rule36MedicalExaminationNotice (L14349)
- def Rule36MedicalNoticeCompliant (L14361)
- structure Rule36MedicalExaminationObjection (L14369)
- def Rule36ObjectionCompliant (L14383)
- def Rule36SilenceMeansAgreement (L14392)
- def Rule36DisputeMayGoToJudge (L14411)
- structure Rule36MedicalReportDuty (L14479)
- def Rule36ReportCompliant (L14492)
- def Rule36MedicalRecordsCompliant (L14502)
- structure Rule36ExpertNoticeAndSummary (L14513)
- def Rule36ExpertDisclosureCompliant (L14530)
- def Rule36SingleJointExpertEffortCompliant (L14543)
- def Rule36JointExpertMinuteCompliant (L14547)
- structure Rule36PlanOrPhotographAdmissionSequence (L14551)
- def Rule36PlanOrPhotographAdmissionEffect (L14559)
- theorem rule36_medical_exam_requires_fifteen_day_notice_and_adviser_right (L14570)
- theorem rule36_expert_notice_deadlines_differ_by_party (L14576)
- structure Rule36MedicalExpenseTreatment (L28142)
- def ValidRule36MedicalExpenseTreatment (L28149)
- structure Rule36ExpertCallingException (L28157)
- def Rule36ExpertMayBeCalledByException (L28161)
- structure Rule36PlanOrPhotographNonAdmission (L28165)
- def ValidRule36PlanOrPhotographNonAdmission (L28173)
- structure Rule36MedicalRecordCopyDuty (L28180)
- def ValidRule36MedicalRecordCopyDuty (L28187)
**Proof boundary:** captures medical examination eligibility/notice/expense/objection, deemed agreement, medical records, examination reports, expert notice and summary deadlines, joint-expert minute, and plan/photo admission. Property examination and every cost/privilege exception remain incomplete.
### lean/RuleSpecificModels.lean — Rule 37 — pre-trial conference
**Rule/source references:** [Rule 37, Uniform Rules of Court, source transcription lines 2907–3010](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2907-L3010).
**Declarations:** 21  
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
- structure Rule37PreTrialSequence (L14593)
- def Rule37DiscoveryAfterTrialNoticeCompliant (L14618)
- def Rule37ConferenceNoticeCompliant (L14622)
- def Rule37ConferencePreparationCompliant (L14646)
- def Rule37JudicialConferenceCompliant (L14653)
- def Rule37CostsAndDeviationPowers (L14657)
- theorem rule37_discovery_due_within_fifteen_days_after_trial_notice (L14664)
- theorem rule37_minutes_must_be_filed_twenty_five_days_before_trial (L14672)
**Proof boundary:** captures discovery after trial-date notice, conference notice, timing, pre-trial lists/minutes, judicial conference record, costs, fee exceptions, deviation powers. The complete minutes catalogue and integration with Rule 37A remain open.
### lean/RuleSpecificModels.lean — Rule 37A — judicial case management
**Rule/source references:** [Rule 37A, source transcription lines 3010–3219](../Uniform-Rules-of-Court.md#L3010-L3219); GN R.6975/2025 overlay declarations are separately listed in the amendment provenance group above.
**Declarations:** 36  
- structure Rule37AManagementTrigger (L28197)
- def ValidRule37AManagementTrigger (L28205)
- structure Rule37APartyResponsibility (L28212)
- def ValidRule37APartyResponsibility (L28217)
- structure Rule37ARegistrarCompliance (L28222)
- def Rule37ARegistrarMayIssueComplianceLetter (L28230)
- def Rule37ARegistrarMayReferToCaseManagementJudge (L28235)
- structure Rule37ATrialReadinessCertification (L28239)
- def ValidRule37ATrialReadinessCertification (L28251)
- def Rule37ACaseMayProceedToTrial (L28260)
- structure Rule37ADiscoveryDirections (L28263)
- def Rule37AMayOrderDiscoveryDirections (L28267)
- structure Rule37AConferenceNotice (L28270)
- def ValidRule37AConferenceNotice (L28283)
- structure Rule37AConferenceMinute (L28293)
- def ValidRule37AConferenceMinute (L28298)
- structure Rule37AStatementOfIssues (L28303)
- def ValidRule37AStatementOfIssues (L28309)
- def Rule37AJudgeMayDispenseWithAppearance (L28314)
- structure Rule37APreTrialAgenda (L28319)
- def ValidRule37APreTrialAgenda (L28331)
- structure Rule37AConferenceJudgeEngagement (L28341)
- def ValidRule37AConferenceJudgeEngagement (L28348)
- inductive Rule37AConferenceDecision (L28356)
- structure Rule37AConferenceOutcome (L28367)
- def ValidRule37AConferenceOutcome (L28371)
- structure Rule37AConferenceRecord (L28374)
- def ValidRule37AConferenceRecord (L28381)
- structure Rule37ATrialJudgeUse (L28386)
- def ValidRule37ATrialJudgeUse (L28392)
- structure Rule37AJudgeSeparation (L28397)
- def ValidRule37AJudgeSeparation (L28401)
- structure Rule37AAdverseCosts (L28404)
- def Rule37AMayPenaliseNonCompliance (L28410)
- def Rule37AAdverseCostsOrderCompliant (L28413)
- def Rule37ADeBonisPropriisCostsCompliant (L28417)
**Proof boundary:** captures designation triggers, continuing party responsibility, registrar compliance-letter/referral powers, certification prerequisites, discovery directions, electronic conference notice, pre-conference file/minute requirements, agenda and issues statements, judicial engagement, conference decision options, record exclusions, trial-judge use, judge separation and adverse-cost exposure. Full interaction with Division directives, every case-management direction, costs discretion and adversarial state-transition tests remain open.
### lean/RuleSpecificModels.lean — Rule 41A — mediation
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
**Declarations:** 21  
- structure Rule41AMediationDefinition (L803)
- def ValidRule41AMediationDefinition (L812)
- inductive MediationPosition (L820)
- structure MediationNotice (L826)
- def ValidMediationNotice (L841)
- theorem mediation_notice_is_not_filed_with_registrar (L852)
- structure MediationReferral (L946)
- def ValidMediationReferral (L953)
- theorem mediation_after_commencement_requires_leave (L960)
- structure MediationElectionMinuteAndAgreement (L976)
- def ValidMediationElectionMinuteAndAgreement (L986)
- structure PartialMediationElection (L998)
- def ValidPartialMediationElection (L1007)
- structure MediationTimeLimitSuspension (L1014)
- def ValidMediationTimeLimitSuspension (L1027)
- structure MediationConfidentiality (L1051)
- def ValidMediationConfidentiality (L1059)
- structure MediationCompletionJointMinute (L1067)
- def ValidMediationCompletionJointMinute (L1078)
- structure MediationFeeAllocation (L1090)
- def ValidMediationFeeAllocation (L1095)
### lean/RuleSpecificModels.lean — Rules 45–46A — execution
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928); [Rule 46A, source line 4491](../Uniform-Rules-of-Court.md#L4491)
**Declarations:** 15  
- structure ImmovableExecutionGate (L1103)
- def ValidOrdinaryImmovableExecution (L1107)
- structure ResidentialExecutionApplication (L1110)
- def ValidResidentialExecutionApplication (L1115)
- theorem residential_execution_requires_court_consideration (L1121)
- structure ImmovableExecutionWrit (L1129)
- def ValidImmovableExecutionWrit (L1139)
- structure ImmovableAttachmentProcedure (L1150)
- def ValidImmovableAttachmentProcedure (L1169)
- structure PreferentCreditorSaleNotice (L1188)
- def ValidPreferentCreditorSaleNotice (L1200)
- structure ImmovableSaleTimetable (L1212)
- def ValidImmovableSaleTimetable (L1238)
- structure ImmovableSaleCompletion (L1265)
- def ValidImmovableSaleCompletion (L1304)
### lean/RuleSpecificModels.lean — Rule 48 — taxation review deadline timetable
**Declarations:** 2  
- structure TaxationReviewTimetable (L1339)
- def ValidTaxationReviewTimetable (L1346)
**Rule/source references:** [Rule 48, source line 4723](../Uniform-Rules-of-Court.md#L4723).
**Proof boundary:** legacy high-level deadline timetable only; the detailed Rule 48 procedural model is indexed separately below.
### lean/RuleSpecificModels.lean — Rule 8 — provisional sentence
**Rule/source references:** [Rule 8, Uniform Rules of Court, source transcription lines 1061–1127](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1061-L1127).
**Declarations:** 37  
- structure ProvisionalSentenceSummons (L1357)
- def ValidProvisionalSentenceSummons (L1366)
- structure ProvisionalSentenceDefence (L1434)
- def ValidProvisionalSentenceDefence (L1440)
- structure PrincipalCaseEntry (L1447)
- def MayEnterPrincipalCase (L1457)
- def ValidPrincipalCaseEntry (L1462)
- structure ProvisionalSentenceAdmission (L1527)
- def ValidProvisionalSentenceAdmission (L1533)
- def CourtMayGiveFinalJudgmentOnProvisionalSentenceAdmission (L1539)
- structure ProvisionalSentenceSignatureEvidence (L1561)
- def ValidProvisionalSentenceSignatureEvidence (L1566)
- structure ProvisionalSentenceRefusal (L1590)
- def ValidProvisionalSentenceRefusal (L1598)
- structure ProvisionalSentenceRestitutionSecurity (L1614)
- def ValidProvisionalSentenceRestitutionSecurity (L1620)
- structure Rule8ProvisionalSentenceSummons (L7234)
- def Rule8ValidSummons (L7242)
- theorem rule8_summons_requires_at_least_ten_days (L7250)
- structure Rule8SetDownAndDefence (L7255)
- def Rule8SetDownCompliant (L7266)
- def Rule8CourtMayHearOralEvidence (L7271)
- def Rule8CourtExercisesOralEvidencePower (L7274)
- theorem rule8_legacy_evidence_permission_does_not_require_exercise (L7277)
- def Rule8ValidDisputeAffidavit (L7282)
- theorem rule8_dispute_affidavit_requires_grounded_timely_delivery (L7287)
- structure Rule8AdmissionForFinalJudgment (L7293)
- def Rule8AdmissionSupportsFinalJudgment (L7300)
- structure Rule8RefusalAndSecurity (L7308)
- def Rule8SecurityCompliant (L7318)
- def Rule8MayEnterPrincipalCase (L7324)
- theorem rule8_principal_case_entry_requires_payment_or_security_default (L7328)
- structure Rule8PrincipalCaseNotice (L7334)
- def Rule8PrincipalCaseCompliance (L7343)
- def Rule8DefaultConsequence (L7348)
- theorem rule8_failure_to_give_notice_or_plea_makes_sentence_final (L7352)
- theorem rule8_11_date_sequence_missed_plea_makes_sentence_final (L12058)
**Proof boundary:** captures summons eligibility/form, minimum appearance period, registrar issue, Rule 17 particulars, founding documents, dispute-affidavit timing/grounds and reply opportunity, admission route, set-down, oral-evidence discretion, security and principal-case/default gates. Some discretion and the complete security de restituendo sequence remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation of actions
**Rule/source references:** [Rule 11, source line 1209](../Uniform-Rules-of-Court.md#L1209); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 6  
- structure ActionConsolidation (L1739)
- def MayConsolidateActions (L1745)
- theorem rule11_no_separate_actions_precludes_consolidation (L7989)
- theorem rule11_nonparty_cannot_apply_for_consolidation (L7996)
- theorem rule11_further_procedure_order_requires_consolidation (L8003)
- theorem rule11_single_judgment_requires_consolidation_order (L8011)
### lean/RuleSpecificModels.lean — Rule 12 — intervention
**Rule/source references:** [Rule 12, Uniform Rules of Court, source transcription lines 1225–1232](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1225-L1232).
**Declarations:** 19  
- structure InterventionApplication (L1751)
- def MayApplyToIntervene (L1756)
- structure Rule12InterventionApplication (L8022)
- def Rule12InterventionEligible (L8030)
- def Rule12CourtMayGrantIntervention (L8035)
- def Rule12LeaveOrderValid (L8038)
- def Rule12AncillaryOrders (L8041)
- def Rule12AncillaryOrdersValid (L8044)
- def Rule12LeaveNormativeForce (L8047)
- def Rule12AncillaryOrdersNormativeForce (L8048)
- theorem rule12_leave_power_is_discretionary (L8050)
- theorem rule12_ancillary_orders_are_discretionary (L8053)
- theorem rule12_leave_order_requires_eligible_application (L8056)
- theorem rule12_ancillary_orders_require_eligible_application (L8062)
- theorem rule12_intervention_requires_eligibility_notice_and_stage (L8068)
- theorem rule12_missing_notice_precludes_intervention_eligibility (L8075)
- theorem rule12_ineligible_person_cannot_receive_intervention_leave (L8082)
- theorem rule12_application_outside_proceedings_precludes_eligibility (L8092)
- theorem rule12_ineligible_person_cannot_receive_ancillary_orders (L8099)
**Proof boundary:** models entitlement/liability to be joined, notice to all parties, an application at any stage, and the court's powers to grant leave and make further-procedure/costs orders. The power to grant leave and ancillary orders is explicitly discretionary: eligibility opens the power but does not compel its exercise. Actual leave or ancillary orders are constrained to follow an eligible application. Detailed procedural consequences and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 13 — third-party procedure
**Rule/source references:** [Rule 13, Uniform Rules of Court, source transcription lines 1233–1305](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1233-L1305).
**Declarations:** 39  
- structure ThirdPartyNotice (L1763)
- def ValidThirdPartyNotice (L1774)
- structure Rule13ThirdPartyProcedure (L8110)
- def Rule13SubstantiveGround (L8138)
- def Rule13ServiceAndTimingCompliant (L8142)
- def Rule13DefendedThirdPartyCompliant (L8151)
- def Rule13PartyStatusCompliant (L8156)
- def Rule13ExistingPartyNoticeCompliant (L8159)
- theorem rule13_third_party_notice_requires_ground_and_form7_service (L8163)
- theorem rule13_after_close_requires_court_leave (L8170)
- theorem rule13_defended_third_party_notice_requires_issuer_notification (L8180)
- theorem rule13_registrar_copy_must_exclude_pleadings (L8190)
- theorem rule13_existing_party_copies_must_exclude_pleadings (L8197)
- theorem rule13_defended_notice_requires_immediate_issuer_notification (L8204)
- theorem rule13_no_qualifying_claim_or_issue_precludes_third_party_notice (L8212)
- theorem rule13_third_party_cannot_become_party_without_service (L8222)
- theorem rule13_service_makes_third_party_a_party (L8232)
- structure Rule13StatementRequirements (L21753)
- def Rule13StatementRequirementsCompliant (L21759)
- theorem rule13_notice_statement_requires_claim_issue_relief_and_pleading_standards (L21766)
- structure Rule13ThirdPartyPleadingRights (L21774)
- def Rule13ThirdPartyPleadingRightsValid (L21782)
- theorem rule13_third_party_may_contest_issuer_liability_on_any_ground (L21792)
- theorem rule13_reconvention_against_other_person_requires_rule24 (L21798)
- theorem rule13_contesting_third_party_may_raise_unraised_ground (L21805)
- structure Rule13FurtherPleadingRoleAllocation (L21814)
- def Rule13FurtherPleadingRolesValid (L21822)
- theorem rule13_issuer_is_plaintiff_on_third_party_claim (L21831)
- theorem rule13_original_plaintiff_pleads_when_third_party_plea_relates_to_original_claim (L21838)
- structure Rule13ExistingPartyThirdPartyNotice (L21845)
- def Rule13ExistingPartyNoticeValid (L21853)
- theorem rule13_existing_party_route_waives_second_notice_to_defend (L21860)
- structure Rule13SeparationApplication (L21868)
- def Rule13SeparationApplicationValid (L21877)
- def Rule13SeparationNormativeForce (L21887)
- theorem rule13_separation_power_is_discretionary (L21889)
- theorem rule13_separation_order_requires_application_by_joined_party (L21892)
- theorem rule13_separate_hearing_order_requires_binding_condition (L21900)
- theorem rule13_separation_application_must_be_by_joined_party (L21907)
**Proof boundary:** captures the substantive gateway, Form 7/sheriff service, copies and filing/service deadline, post-close leave, defended-third-party notice and party status. The added models cover Rule 17/18 statement requirements, third-party plea/exception and liability-contest rights, Rule 24 reconvention restriction, Rule 13(7) role allocation, the existing-party no-second-notice route, and the joined party's separation application with the binding-condition constraint. Separation remains discretionary. Rule 13 is still partial: the models are not yet joined into one stateful third-party proceeding and need adversarial timing, pleading-role and separation tests.
### lean/RuleSpecificModels.lean — Rule 14 — partnerships, firms and associations
**Rule/source references:** [Rule 14, source line 1306](../Uniform-Rules-of-Court.md#L1306); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 5  
- inductive LitigantEntity (L1783)
- structure EntityProceeding (L1789)
- def ValidEntityProceeding (L1793)
- structure PartnerParticularsRequest (L1796)
- def ValidPartnerParticularsResponse (L1801)
### lean/RuleSpecificModels.lean — Rule 16 — representation and change of attorney
**Rule/source references:** [Rule 16, source line 1444](../Uniform-Rules-of-Court.md#L1444); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4  
- structure AttorneyRepresentationNotice (L1807)
- def ValidAttorneyRepresentationNotice (L1812)
- structure AttorneyWithdrawal (L1817)
- def ValidAttorneyWithdrawal (L1824)
### lean/RuleSpecificModels.lean — Rule 16A — amicus curiae
**Rule/source references:** [Rule 16A, source line 1500](../Uniform-Rules-of-Court.md#L1500); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 6  
- structure ConstitutionalIssueNotice (L1831)
- def ValidConstitutionalIssueNotice (L1838)
- structure AmicusConsentAdmission (L1845)
- def ValidAmicusConsentAdmission (L1852)
- structure AmicusApplicationWithoutConsent (L1857)
- def ValidAmicusApplicationWithoutConsent (L1864)
### lean/RuleSpecificModels.lean — Rules 30 and 30A — judicial remedies and procedural consequences
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Declarations:** 16  
- structure Rule30ApplicationNotice (L1878)
- def ValidRule30ApplicationNotice (L1882)
- structure Rule30HearingOutcome (L1885)
- def ValidRule30HearingOutcome (L1891)
- theorem rule30_set_aside_requires_finding_of_irregularity (L1896)
- structure Rule30OrderCompliance (L1902)
- def ValidRule30OrderCompliance (L1909)
- theorem rule30_further_step_before_compliance_requires_extension_application (L1914)
- structure Rule30ADefaultNotice (L1950)
- def ValidRule30ADefaultNotice (L1960)
- theorem rule30A_application_gateway_requires_ten_elapsed_days (L1969)
- theorem rule30A_default_notice_must_be_given_by_another_party_to_the_defaulting_party (L1975)
- inductive Rule30ARelief (L1981)
- structure Rule30AApplicationOutcome (L1987)
- def ValidRule30AApplicationOutcome (L1994)
- theorem rule30A_court_order_requires_valid_notice_and_continuing_default (L1999)
### lean/RuleSpecificModels.lean — 2025 e-Justice amendments — Rules 1, 1A and 1B
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 21–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1, historical base source line 310](../Uniform-Rules-of-Court.md#L310)
**Declarations:** 20  
- inductive CourtFilingChannel (L2015)
- inductive EJusticeActivity (L2021)
- def eJusticeActivities (L2030)
- theorem rule1b_application_scope_has_six_enumerated_activities (L2039)
- theorem rule1b_application_scope_has_no_duplicate_activities (L2042)
- structure EJusticeCourtContext (L2045)
- def EJusticeAppliesByDefault (L2051)
- def ValidChannelForExistingCase (L2054)
- theorem ejustice_operational_court_requires_ejustice_for_new_cases (L2064)
- theorem ejustice_legacy_case_may_remain_conventional (L2074)
- theorem ejustice_legacy_case_requires_agreement_or_judicial_direction (L2084)
- structure EJusticeLegacyCaseTransition2026 (L2098)
- def ValidEJusticeLegacyCaseTransition2026 (L2103)
- theorem ejustice_legacy_case_migration_requires_scan_and_upload (L2111)
- structure EJusticeServiceContext (L2122)
- def ValidEJusticeService (L2135)
- theorem registered_user_service_uses_ejustice_unless_exception (L2144)
- theorem non_registered_party_service_uses_conventional_method_unless_sheriff (L2152)
- theorem ejustice_sheriff_service_is_exempt_from_channel_fallback (L2163)
- theorem rule1b_conventional_fallback_requires_simultaneous_proof (L2174)
### lean/RuleSpecificModels.lean — Rule 49 — leave and reasons requests
**Rule/source references:** [Rule 49(1), supplied Rules transcription](../Uniform-Rules-of-Court.md#L4796-L4845); current amendments are tracked in [the Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md) and [amendment register](../AMENDMENT_REGISTER.md).
**Declarations:** 11  
- structure Rule49LeaveApplication2026 (L2184)
- def ValidRule49LeaveApplication2026 (L2198)
- theorem rule49_leave_application_has_at_judgment_or_correct_fifteen_day_route (L2210)
- structure Rule49ReasonsRequest2026 (L2228)
- def ValidRule49ReasonsRequest2026 (L2234)
- theorem rule49_reasons_request_requires_ten_day_compliance_or_rule27_condonation (L2241)
- def rule49ReasonsRequestDeadlineSpecification (L2423)
- def rule49ReasonsRequestExpiry (L2427)
- structure Rule49ReasonsRequestDateTimeline (L2431)
- def ValidRule49ReasonsRequestDateTimeline (L2439)
- theorem rule49_reasons_request_deadline_is_ten_court_days (L2478)

### lean/RuleSpecificModels.lean — Rule 30 — explicit challenge timetable
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Declarations:** 22  
- structure Rule30ChallengeTimeline (L2255)
- def ValidRule30ChallengeTimeline (L2263)
- theorem rule30_challenge_requires_three_numeric_time_limits (L2272)
- def rule30CourtDayDeadlineSpecification (L2287)
- def rule30NoticeDeadlineSpecification (L2298)
- def rule30CurePeriodSpecification (L2302)
- def rule30ApplicationWindowSpecification (L2306)
- def rule30NoticeExpiry (L2310)
- def rule30CureExpiry (L2314)
- def rule30ApplicationExpiry (L2318)
- def gregorianDateOnOrBefore (L2323)
- def gregorianDateStrictlyAfter (L2328)
- structure Rule30ChallengeDates (L2333)
- def ValidRule30ChallengeDates (L2342)
- theorem rule30_notice_expiry_uses_ten_court_days (L2360)
- theorem rule30_cure_expiry_counts_ten_court_days (L2364)
- theorem rule30_application_expiry_counts_fifteen_court_days_after_cure (L2368)
- theorem rule30_date_timeline_accepts_last_day_of_application_window (L2372)
- theorem rule30_date_timeline_rejects_late_notice (L2381)
- theorem rule30_date_timeline_rejects_application_after_window (L2390)
- theorem rule30_christmas_trigger_counts_ten_court_days (L2399)
- def ruleCourtDayDeadlineSpecification (L2407)
### lean/RuleSpecificModels.lean — Rule 1B exact-hour and court-day deadlines
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 24–27](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 9  
- def eJusticeContactUpdateDeadlineSpecification (L2522)
- def eJusticeRejectionNoticeDeadlineSpecification (L2532)
- def eJusticeCorrectedResubmissionDeadlineSpecification (L2542)
- def eJusticeContactUpdateExpiry (L2552)
- def eJusticeRejectionNoticeExpiry (L2556)
- def eJusticeCorrectedResubmissionExpiry (L2560)
- theorem ejustice_contact_update_deadline_is_exactly_24_elapsed_hours (L2565)
- theorem ejustice_registrar_rejection_notice_deadline_is_exactly_48_elapsed_hours (L2570)
- theorem ejustice_one_day_resubmission_uses_rule1_court_day (L2575)
### lean/RuleSpecificModels.lean — Rule 6 seasonal exclusions and application dates
**Rule/source references:** [Rule 6, source line 792](../Uniform-Rules-of-Court.md#L792)
**Declarations:** 21  
- def isRule6SeasonalExclusionDate (L2585)
- def rule6SeasonalExclusionDatesBetween (L2589)
- def rule6SeasonalExclusionDatesForSearch (L2597)
- def rule6CourtDayDeadlineSpecification (L2604)
- def rule6NoticeToOpposeDeadlineSpecification (L2615)
- def rule6MinimumHearingNoticeSpecification (L2619)
- def rule6AnsweringAffidavitDeadlineSpecification (L2623)
- def rule6SetDownApplicationDeadlineSpecification (L2627)
- def rule6SetDownApplicationExpiry (L2631)
- def rule6ReplyingAffidavitDeadlineSpecification (L2636)
- def rule6SeasonalDeadlineExpiry (L2640)
- def rule6MinimumHearingDate (L2648)
- def rule6NoticeToOpposeExpiry (L2652)
- def rule6AnsweringAffidavitExpiry (L2655)
- def rule6ReplyingAffidavitExpiry (L2660)
- theorem rule6_seasonal_exclusion_covers_21_december_through_7_january (L2665)
- theorem rule6_notice_to_oppose_excludes_year_end_period (L2670)
- theorem rule6_answering_affidavit_excludes_year_end_period (L2674)
- theorem rule6_replying_affidavit_excludes_year_end_period_when_applicable (L2678)
- theorem rule6_setdown_allocation_application_has_five_court_days (L2682)
- theorem rule6_minimum_hearing_notice_does_not_apply_seasonal_exclusion (L2686)
### lean/RuleSpecificModels.lean — Rules 17, 26, 35, 43 and 58 date deadlines
**Rule/source references:** [Rule 17, source line 1560](../Uniform-Rules-of-Court.md#L1560)
**Declarations:** 28  
- def rule17CombinedSummonsPleadingDeadlineSpecification (L2700)
- def rule17CombinedSummonsPleadingExpiry (L2704)
- def isRule26SeasonalExclusionDate (L2709)
- def rule26SeasonalExclusionDatesBetween (L2713)
- def rule26SeasonalExclusionDatesForSearch (L2721)
- def rule26BarNoticeDeadlineSpecification (L2728)
- def rule26BarNoticeExpiry (L2738)
- def rule35DiscoveryDeadlineSpecification (L2745)
- def rule35DiscoveryExpiry (L2749)
- def rule35AdditionalDocumentResponseDeadlineSpecification (L2753)
- def rule35AdditionalDocumentResponseExpiry (L2757)
- def rule43RespondentReplyDeadlineSpecification (L2780)
- def rule43RespondentReplyExpiry (L2784)
- def rule43HearingNoticeLeadTimeSpecification (L2789)
- def rule43HearingNoticeLatestDate (L2793)
- def rule58ClaimParticularsMinimumPeriodSpecification (L2798)
- def rule58ClaimParticularsEarliestDate (L2802)
- def rule58CourtApplicationMinimumPeriodSpecification (L2807)
- def rule58CourtApplicationEarliestDate (L2811)
- theorem rule17_combined_summons_pleading_period_is_20_court_days (L2816)
- theorem rule26_seasonal_exclusion_covers_16_december_through_15_january (L2820)
- theorem rule26_five_day_bar_notice_excludes_16_december_to_15_january (L2825)
- theorem rule35_discovery_period_is_20_court_days (L2829)
- theorem rule35_additional_document_response_is_10_court_days (L2833)
- theorem rule43_respondent_reply_is_due_within_10_court_days (L2837)
- theorem rule43_hearing_requires_10_court_days_notice (L2841)
- theorem rule58_claim_particulars_minimum_period_is_15_court_days (L2845)
- theorem rule58_interpleader_application_minimum_period_is_15_court_days (L2849)
### lean/RuleSpecificModels.lean — Rules 28, 29, 34, 37 and 38 date deadlines
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
**Declarations:** 54  
- def rule28ObjectionDeadlineSpecification (L2858)
- def rule28ObjectionExpiry (L2862)
- def rule28LeaveApplicationDeadlineSpecification (L2866)
- def rule28LeaveApplicationExpiry (L2870)
- def rule28UnopposedAmendmentDeadlineSpecification (L2875)
- def rule28UnopposedAmendmentExpiry (L2879)
- def rule28CourtAuthorisedAmendmentDeadlineSpecification (L2888)
- def rule28CourtAuthorisedAmendmentExpiry (L2892)
- def rule28ConsequentialAdjustmentDeadlineSpecification (L2897)
- def rule28ConsequentialAdjustmentExpiry (L2901)
- def rule29TrialSetDownNoticeDeadlineSpecification (L2906)
- def rule29TrialSetDownNoticeExpiry (L2910)
- def rule34OfferAcceptanceDeadlineSpecification (L2915)
- def rule34OfferAcceptanceExpiry (L2919)
- def rule34PerformanceDeadlineSpecification (L2924)
- def rule34PerformanceExpiry (L2928)
- def rule34JudgmentApplicationNoticeSpecification (L2933)
- def rule34JudgmentApplicationEarliestDate (L2937)
- def rule37DiscoveryAfterTrialNoticeSpecification (L2942)
- def rule37DiscoveryAfterTrialNoticeExpiry (L2946)
- def rule37PlaintiffPretrialNoticeSpecification (L2951)
- def rule37PlaintiffPretrialNoticeExpiry (L2955)
- def rule37DefendantFallbackPretrialNoticeSpecification (L2960)
- def rule37DefendantFallbackPretrialNoticeExpiry (L2964)
- def rule37ConferenceLatestDateSpecification (L2969)
- def rule37ConferenceLatestDate (L2973)
- def rule37PretrialDocumentsLatestDateSpecification (L2978)
- def rule37PretrialDocumentsLatestDate (L2982)
- def rule38WitnessDocumentLodgementDeadlineSpecification (L2996)
- def rule38WitnessDocumentLodgementExpiry (L3000)
- def rule38NoticeOfDocumentAvailabilityDeadlineSpecification (L3005)
- def rule38NoticeOfDocumentAvailabilityExpiry (L3009)
- def rule38ThingLocationResponseDeadlineSpecification (L3014)
- def rule38ThingLocationResponseExpiry (L3018)
- def rule38ThingInspectionNoticeDeadlineSpecification (L3023)
- def rule38ThingInspectionNoticeExpiry (L3027)
- theorem rule28_objection_period_is_10_court_days (L3032)
- theorem rule28_leave_application_period_is_10_court_days (L3036)
- theorem rule28_unopposed_amendment_period_is_10_court_days (L3040)
- theorem rule28_court_authorised_amendment_period_is_10_court_days (L3044)
- theorem rule28_consequential_adjustment_period_is_15_court_days (L3048)
- theorem rule29_trial_setdown_notice_is_due_within_10_court_days (L3052)
- theorem rule34_offer_acceptance_period_is_15_court_days (L3056)
- theorem rule34_performance_period_is_10_court_days (L3060)
- theorem rule34_judgment_application_requires_5_court_days_notice (L3064)
- theorem rule37_discovery_after_trial_notice_is_15_court_days (L3068)
- theorem rule37_plaintiff_pretrial_notice_is_10_court_days (L3072)
- theorem rule37_defendant_fallback_pretrial_notice_is_30_court_days (L3076)
- theorem rule37_pretrial_conference_is_30_court_days_before_hearing (L3080)
- theorem rule37_pretrial_documents_are_due_10_court_days_before_conference (L3084)
- theorem rule38_document_lodgement_period_is_10_court_days (L3088)
- theorem rule38_document_availability_notice_is_5_court_days (L3092)
- theorem rule38_thing_location_response_is_10_court_days (L3096)
- theorem rule38_thing_inspection_notice_is_5_court_days (L3100)
### lean/RuleSpecificModels.lean — Rules 47, 48, 49A and 51 date deadlines
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
**Declarations:** 24  
- def rule47SecurityFurnishingDeadlineSpecification (L3106)
- def rule47SecurityFurnishingExpiry (L3110)
- def rule48TaxationReviewNoticeDeadlineSpecification (L3115)
- def rule48TaxationReviewNoticeExpiry (L3119)
- def rule48StatedCaseSupplyDeadlineSpecification (L3124)
- def rule48StatedCaseSupplyExpiry (L3128)
- def rule48PartySubmissionsDeadlineSpecification (L3133)
- def rule48PartySubmissionsExpiry (L3137)
- def rule48TaxingMasterReportDeadlineSpecification (L3142)
- def rule48TaxingMasterReportExpiry (L3146)
- def rule48FurtherSubmissionsDeadlineSpecification (L3151)
- def rule48FurtherSubmissionsExpiry (L3155)
- def rule49ACriminalAppealNoticeDeadlineSpecification (L3160)
- def rule49ACriminalAppealNoticeExpiry (L3164)
- def rule51CriminalAppealHearingNoticeLeadTimeSpecification (L3169)
- def rule51CriminalAppealHearingNoticeLatestDate (L3173)
- theorem rule47_security_must_be_furnished_within_10_court_days (L3178)
- theorem rule48_taxation_review_notice_period_is_15_court_days (L3182)
- theorem rule48_stated_case_supply_period_is_20_court_days (L3186)
- theorem rule48_party_submissions_period_is_15_court_days (L3190)
- theorem rule48_taxing_master_report_period_is_20_court_days (L3194)
- theorem rule48_further_submissions_period_is_10_court_days (L3198)
- theorem rule49a_criminal_appeal_notice_is_due_within_10_court_days (L3202)
- theorem rule51_criminal_appeal_hearing_requires_10_court_days_notice (L3206)
### lean/RuleSpecificModels.lean — Rule 46 execution-sale calendar
**Rule/source references:** [Rule 46, source line 4187](../Uniform-Rules-of-Court.md#L4187)
**Declarations:** 36  
- def rule46ReservePriceStipulationDeadlineSpecification (L3216)
- def rule46ReservePriceStipulationExpiry (L3220)
- def rule46SaleAfterAttachmentMinimumSpecification (L3225)
- def rule46SaleEarliestDate (L3229)
- def rule46SalePublicationEarliestLeadTimeSpecification (L3234)
- def rule46SalePublicationLatestLeadTimeSpecification (L3238)
- def rule46SalePublicationEarliestDate (L3242)
- def rule46SalePublicationLatestDate (L3247)
- def rule46SheriffNoticeToCreditorsLeadTimeSpecification (L3252)
- def rule46SheriffNoticeToCreditorsLatestDate (L3256)
- def rule46ConditionsPreparationLeadTimeSpecification (L3261)
- def rule46ConditionsPreparationLatestDate (L3265)
- def rule46FurtherConditionsLeadTimeSpecification (L3270)
- def rule46FurtherConditionsLatestDate (L3274)
- def rule46ConditionsSettlementLeadTimeSpecification (L3279)
- def rule46ConditionsSettlementLatestDate (L3283)
- def rule46ConditionsInspectionLeadTimeSpecification (L3288)
- def rule46ConditionsInspectionStartDate (L3292)
- def rule46ConditionsServiceLeadTimeSpecification (L3297)
- def rule46ConditionsServiceLatestDate (L3301)
- def rule46ConditionsModificationLeadTimeSpecification (L3306)
- def rule46ConditionsModificationLatestDate (L3310)
- def rule46ModificationApplicationNoticeDeadlineSpecification (L3315)
- def rule46ModificationApplicationNoticeExpiry (L3325)
- theorem rule46_reserve_price_stipulation_period_is_10_court_days (L3330)
- theorem rule46_sale_must_be_at_least_45_court_days_after_attachment_notice (L3334)
- theorem rule46_publication_window_starts_15_court_days_before_sale (L3338)
- theorem rule46_publication_window_ends_5_court_days_before_sale (L3342)
- theorem rule46_sheriff_notice_to_creditors_is_due_10_court_days_before_sale (L3346)
- theorem rule46_conditions_of_sale_prepared_35_court_days_before_sale (L3350)
- theorem rule46_further_conditions_submitted_25_court_days_before_sale (L3354)
- theorem rule46_conditions_settled_20_court_days_before_sale (L3358)
- theorem rule46_conditions_open_for_inspection_15_court_days_before_sale (L3362)
- theorem rule46_conditions_served_on_debtor_15_court_days_before_sale (L3366)
- theorem rule46_conditions_modification_application_10_court_days_before_sale (L3370)
- theorem rule46_modification_application_notice_is_exactly_24_hours (L3374)
### lean/RuleSpecificModels.lean — Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
**Declarations:** 120  
- def rule36MedicalExaminationLeadTimeSpecification (L3381)
- def rule36MedicalExaminationEarliestDate (L3385)
- def rule36ExaminationObjectionDeadlineSpecification (L3390)
- def rule36ExaminationObjectionExpiry (L3394)
- def rule36MedicalRecordsDeadlineSpecification (L3400)
- def rule36MedicalRecordsExpiry (L3404)
- def rule36ReportExistenceNoticeDeadlineSpecification (L3409)
- def rule36ReportExistenceNoticeExpiry (L3413)
- def rule36PlaintiffExpertNoticeDeadlineSpecification (L3418)
- def rule36PlaintiffExpertNoticeExpiry (L3422)
- def rule36DefendantExpertNoticeDeadlineSpecification (L3427)
- def rule36DefendantExpertNoticeExpiry (L3431)
- def rule36PlaintiffExpertSummaryDeadlineSpecification (L3436)
- def rule36PlaintiffExpertSummaryExpiry (L3440)
- def rule36DefendantExpertSummaryDeadlineSpecification (L3445)
- def rule36DefendantExpertSummaryExpiry (L3449)
- def rule36JointExpertMinuteDeadlineSpecification (L3454)
- def rule36JointExpertMinuteExpiry (L3458)
- def rule36PlanNoticeDeadlineSpecification (L3463)
- def rule36PlanNoticeExpiry (L3467)
- def rule36PlanAdmissionDeadlineSpecification (L3472)
- def rule36PlanAdmissionExpiry (L3476)
- def rule41AMediationCompletionDeadlineSpecification (L3481)
- def rule41AMediationCompletionExpiry (L3485)
- def rule41AMediationJointMinuteDeadlineSpecification (L3490)
- def rule41AMediationJointMinuteExpiry (L3494)
- def rule41AExtensionNoticeDeadlineSpecification (L3499)
- def rule41AExtensionNoticeExpiry (L3503)
- def rule45MovableSaleMinimumPeriodSpecification (L3508)
- def rule45MovableSaleEarliestDate (L3512)
- def rule45SheriffSaleNoticeLeadTimeSpecification (L3517)
- def rule45SheriffSaleNoticeLatestDate (L3521)
- def rule45SheriffSecondSaleNoticeLeadTimeSpecification (L3526)
- def rule45SheriffSecondSaleNoticeLatestDate (L3530)
- def rule46ARespondentOppositionDeadlineSpecification (L3535)
- def rule46ARespondentOppositionExpiry (L3539)
- def rule46AEarliestHearingAfterOppositionPeriodSpecification (L3544)
- def rule46AEarliestHearingDate (L3548)
- def rule57CuratorAndMasterNoticeLeadTimeSpecification (L3554)
- def rule57CuratorAndMasterNoticeLatestDate (L3558)
- def rule68SheriffAccountTaxationRequestDeadlineSpecification (L3563)
- def rule68SheriffAccountTaxationRequestExpiry (L3567)
- def rule70TaxationInspectionPeriodSpecification (L3572)
- def rule70TaxationInspectionPeriodExpiry (L3576)
- def rule70TaxationObjectionDeadlineSpecification (L3584)
- def rule70TaxationObjectionExpiry (L3588)
- def rule70TaxationHearingNoticeLeadTimeSpecification (L3596)
- def rule70TaxationHearingNoticeLatestDate (L3600)
- structure Rule70TaxationDateContext (L3605)
- def rule70TaxationDatePermitted (L3613)
- theorem rule36_medical_examination_notice_requires_15_court_days (L3619)
- theorem rule36_exam_objection_period_is_5_court_days (L3623)
- theorem rule36_medical_records_period_is_10_court_days (L3627)
- theorem rule36_report_notice_period_is_5_court_days (L3631)
- theorem rule36_plaintiff_expert_notice_period_is_30_court_days (L3635)
- theorem rule36_defendant_expert_notice_period_is_60_court_days (L3639)
- theorem rule36_plaintiff_expert_summary_period_is_90_court_days (L3643)
- theorem rule36_defendant_expert_summary_period_is_120_court_days (L3647)
- theorem rule36_joint_expert_minute_period_is_20_court_days (L3651)
- theorem rule36_plan_notice_period_is_60_court_days (L3655)
- theorem rule36_plan_admission_period_is_10_court_days (L3659)
- theorem rule41a_mediation_period_is_30_court_days (L3663)
- theorem rule41a_mediation_joint_minute_period_is_5_court_days (L3667)
- theorem rule41a_extension_notice_period_is_5_court_days (L3671)
- theorem rule45_movable_sale_minimum_period_is_15_court_days (L3706)
- theorem rule45_sheriff_sale_notice_is_15_court_days_before_sale (L3710)
- theorem rule45_sheriff_second_sale_notice_is_10_court_days_before_sale (L3714)
- theorem rule46a_respondent_opposition_period_is_10_court_days (L3718)
- theorem rule46a_hearing_not_less_than_5_court_days_after_opposition_period (L3722)
- theorem rule57_curator_and_master_notice_is_15_court_days (L3726)
- theorem rule68_sheriff_account_taxation_request_period_is_90_court_days (L3730)
- theorem rule70_taxation_inspection_period_observes_seasonal_exclusion (L3734)
- theorem rule70_taxation_objection_period_observes_seasonal_exclusion (L3738)
- theorem rule70_taxation_hearing_notice_is_10_court_days (L3742)
- theorem rule70_taxation_is_restricted_during_seasonal_period (L3746)
- theorem rule70_taxation_seasonal_exception_allows_written_consent (L3754)
- def rule36ExaminationReportDeadlineSpecification (L3766)
- def rule36ExaminationReportExpiry (L3776)
- def rule37BSetDownDeadlineSpecification (L3781)
- def rule37BSetDownExpiry (L3791)
- def rule37BRegistrarNoticeDeadlineSpecification (L3796)
- def rule37BRegistrarNoticeExpiry (L3806)
- theorem gregorian_month_addition_clamps_end_of_short_month (L3811)
- theorem gregorian_month_addition_preserves_leap_day_when_target_allows (L3815)
- theorem gregorian_year_addition_clamps_leap_day_in_non_leap_year (L3819)
- theorem rule36_examination_report_period_is_two_calendar_months (L3823)
- theorem rule37b_summons_setdown_period_is_24_calendar_months (L3827)
- theorem rule37b_registrar_notice_period_is_30_court_days (L3831)
- def rule49AppellantSetDownDeadlineSpecification (L3856)
- def rule49RespondentSetDownDeadlineSpecification (L3860)
- def rule49AppellantSetDownExpiry (L3864)
- def rule49RespondentSetDownExpiry (L3869)
- structure Rule49SetDownDateTimeline (L3875)
- def ValidRule49SetDownDateTimeline (L3882)
- theorem rule49_appellant_setdown_expiry_is_60_court_days (L3898)
- theorem rule49_respondent_setdown_expiry_is_ten_court_days_after_appellant_period (L3902)
- theorem rule49_appellant_may_set_down_on_day_sixty (L3906)
- theorem rule49_respondent_may_set_down_on_first_court_day_after_expiry (L3913)
- theorem rule49_respondent_may_set_down_on_tenth_court_day_after_expiry (L3920)
- theorem rule49_respondent_cannot_set_down_on_eleventh_court_day_after_expiry (L3927)
- def rule49HearingNoticeLeadTimeSpecification (L3938)
- def rule49AppellantHeadsLeadTimeSpecification (L3942)
- def rule49RespondentHeadsLeadTimeSpecification (L3946)
- def rule49HearingNoticeLatestDate (L3950)
- def rule49AppellantHeadsLatestDate (L3955)
- def rule49RespondentHeadsLatestDate (L3960)
- theorem rule49_registrar_must_give_at_least_20_court_days_notice (L3965)
- theorem rule49_appellant_heads_due_15_court_days_before_hearing (L3969)
- theorem rule49_respondent_heads_due_10_court_days_before_hearing (L3973)
- def rule49LeaveApplicationDeadlineSpecification (L3977)
- def rule49LeaveExpiryFromOrder (L3981)
- def rule49LeaveExpiryFromReasons (L3985)
- structure Rule49LeaveApplicationDates (L3989)
- def ValidRule49LeaveApplicationDates (L3997)
- theorem rule49_leave_date_deadline_from_order_is_fifteen_court_days (L4019)
- theorem rule49_leave_date_deadline_from_later_reasons_counts_fifteen_court_days (L4023)
- theorem rule49_leave_application_valid_on_order_deadline (L4027)
- theorem rule49_leave_application_valid_on_later_reasons_deadline (L4035)
- theorem rule49_leave_application_rejects_late_application_after_reasons (L4043)
- theorem rule49_leave_application_requires_granted_extension_deadline (L4051)
### lean/RuleSpecificModels.lean — Rule 1B — upload, hyperlink, outage and rejection controls
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 13  
- structure EJusticeDocumentUpload2026 (L4067)
- def ValidEJusticeDocumentUpload2026 (L4087)
- structure EJusticeHyperlinkUse (L4107)
- def ValidEJusticeHyperlinkUse (L4114)
- structure EJusticeTechnicalFailure (L4120)
- def ValidEJusticeTechnicalFailure (L4127)
- structure EJusticeFilingReceipt (L4132)
- def ValidEJusticeFilingReceipt (L4139)
- theorem ejustice_system_notification_is_the_filing_or_delivery_event (L4145)
- theorem ejustice_after_closing_submission_is_deemed_next_court_day (L4152)
- structure EJusticeRejectedDocument (L4159)
- def ValidEJusticeRejectedDocument (L4166)
- theorem ejustice_rejection_does_not_extend_underlying_rule_deadline (L4172)
### lean/RuleSpecificModels.lean — Rule 49 — appeal set-down and record controls
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796)
**Declarations:** 48  
- structure Rule49SetDown2026 (L4186)
- def ValidRule49SetDown2026 (L4194)
- theorem rule49_appeal_lapses_only_if_neither_party_sets_down (L4205)
- theorem rule49_appellant_setdown_application_within_60_days (L4211)
- theorem rule49_respondent_setdown_application_within_10_days_after_expiry (L4217)
- structure Rule49AppealRecord2026 (L4225)
- def ValidRule49AppealRecord2026 (L4240)
- structure Rule49AppealHeads2026 (L4252)
- def ValidRule49AppealHeads2026 (L4264)
- theorem rule49_appeal_heads_have_distinct_minimum_periods (L4273)
- theorem rule49_appeal_heads_require_three_additional_copies_without_ejustice (L4280)
- structure Rule49LeaveApplicationSetDown2026 (L4290)
- def ValidRule49LeaveApplicationSetDown2026 (L4298)
- structure Rule49NoticeOfAppealAndCrossAppeal2026 (L4339)
- def ValidRule49NoticeOfAppealAndCrossAppeal2026 (L4353)
- theorem rule49_notice_of_appeal_requires_twenty_day_route_or_good_cause_extension (L4371)
- theorem rule49_cross_appeal_requires_ten_day_route_or_good_cause_extension (L4380)
- structure Rule49RegistrarSetDown2026 (L4392)
- def ValidRule49RegistrarSetDown2026 (L4398)
- theorem rule49_registrar_setdown_requires_twenty_days_notice (L4404)
- structure Rule49LapseConfirmation2026 (L4413)
- def ValidRule49LapseConfirmation2026 (L4418)
- theorem rule49_confirmation_application_requires_lapse (L4426)
- structure Rule49Reinstatement2026 (L4432)
- def ValidRule49Reinstatement2026 (L4438)
- theorem rule49_reinstatement_requires_application_and_good_cause (L4445)
- inductive Rule49IntellectualPropertyAppealAct (L4457)
- inductive Rule49IntellectualPropertyAgentType (L4462)
- structure Rule49IntellectualPropertyAgentService (L4467)
- def ValidRule49IntellectualPropertyAgentService (L4473)
- theorem rule49_ip_notice_may_use_relevant_representative_agent (L4483)
- structure Rule49StatutoryAppealScope2026 (L4494)
- def ValidRule49StatutoryAppealScope2026 (L4501)
- theorem rule49_applies_to_statutory_appeal_only_for_unregulated_matter (L4510)
- structure Rule49UrgentAppealDirection2026 (L4518)
- def ValidRule49UrgentAppealDirection2026 (L4524)
- theorem rule49_urgent_direction_requires_consultation_and_time_manner (L4531)
- structure Rule49SpecialCaseAppeal2026 (L4545)
- def ValidRule49SpecialCaseAppeal2026 (L4553)
- theorem rule49_special_case_requires_point_of_law_and_party_agreement (L4562)
- theorem rule49_court_may_require_whole_record_in_special_case (L4571)
- structure Rule49RecordOmissionAgreement2026 (L4580)
- def ValidRule49RecordOmissionAgreement2026 (L4590)
- theorem rule49_omissions_require_no_bearing_or_immateriality_and_signed_recorded_agreement (L4602)
- theorem rule49_omitted_exhibits_must_have_no_bearing_on_appeal_point (L4612)
- theorem rule49_court_may_require_whole_record_after_omissions (L4619)
- structure Rule49RespondentCrossAppealSetDown2026 (L32129)
- def ValidRule49RespondentCrossAppealSetDown2026 (L32135)
### lean/RuleSpecificModels.lean — Rule 1B — registered-user and service-desk duties
**Rule/source references:** Rule 1B: later Gazette overlay; [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4  
- structure EJusticeRegisteredUserDuties (L4631)
- def ValidEJusticeRegisteredUserDuties (L4638)
- structure EJusticeServiceDeskAssistance (L4645)
- def ValidEJusticeServiceDeskAssistance (L4655)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 4A, 6(12)(c), 37(6)(j) and 37A
**Rule/source references:** [GN R.6975/2025, GG 53897, p. 28](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rule 4A, historical base source line 739](../Uniform-Rules-of-Court.md#L739)
**Declarations:** 12  
- inductive Rule4AServiceMethod2026 (L4670)
- structure Rule4ASubsequentService2026 (L4677)
- def ValidRule4ASubsequentService2026 (L4688)
- theorem rule4a_each_service_method_requires_its_corresponding_address (L4699)
- structure Rule6UrgentOrderReconsideration2026 (L4720)
- def ValidRule6UrgentOrderReconsideration2026 (L4729)
- theorem rule6_urgent_reconsideration_is_not_automatic (L4735)
- structure Rule37DocumentPreparationAllocation2026 (L4744)
- def ValidRule37DocumentPreparationAllocation2026 (L4750)
- inductive Rule37AConferenceMethod2026 (L4757)
- structure Rule37ACaseManagementConference2026 (L4762)
- def ValidRule37ACaseManagementConference2026 (L4774)
### lean/RuleSpecificModels.lean — GN R.6975 — Rules 49A, 50, 51, 52, 53 and 62
**Rule/source references:** [GN R.6975/2025, GG 53897, pp. 33–41](https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [Rules 49A, 50–53 and 62, historical base source](../Uniform-Rules-of-Court.md#L4986)
**Declarations:** 54  
- structure Rule49ACriminalAppealNotice2026 (L4792)
- def ValidRule49ACriminalAppealNotice2026 (L4802)
- structure Rule49ACriminalRecord2026 (L4814)
- def ValidRule49ACriminalRecord2026 (L4837)
- structure Rule50AppealSetDown2026 (L5056)
- def ValidRule50AppealSetDown2026 (L5073)
- theorem rule50_appellant_setdown_application_within_40_days (L5096)
- theorem rule50_respondent_setdown_application_before_60_day_expiry (L5104)
- theorem rule50_setdown_application_deems_appeal_duly_prosecuted (L5114)
- def rule50AppellantSetDownDeadlineSpecification (L5124)
- def rule50RespondentSetDownDeadlineSpecification (L5128)
- def rule50AppellantSetDownExpiry (L5132)
- def rule50RespondentSetDownExpiry (L5136)
- structure Rule50SetDownDateTimeline (L5140)
- def ValidRule50SetDownDateTimeline (L5150)
- theorem rule50_appellant_setdown_deadline_is_forty_court_days (L5169)
- theorem rule50_respondent_setdown_deadline_is_sixty_court_days (L5173)
- theorem rule50_appellant_may_apply_on_day_forty (L5177)
- theorem rule50_appellant_cannot_apply_after_day_forty (L5187)
- theorem rule50_respondent_may_apply_before_appellant_deadline (L5197)
- theorem rule50_respondent_may_apply_on_day_forty_one (L5207)
- theorem rule50_respondent_may_apply_on_day_sixty (L5217)
- theorem rule50_respondent_cannot_apply_after_day_sixty (L5227)
- theorem rule50_court_day_count_excludes_holidays_for_appellant_deadline (L5237)
- theorem rule50_court_day_count_excludes_holidays_for_respondent_deadline (L5241)
- inductive Rule51ServiceChannel2026 (L5245)
- structure Rule51NoticeService2026 (L5252)
- def ValidRule51NoticeService2026 (L5259)
- structure Rule51IncarceratedAppellantNotice2026 (L5268)
- def ValidRule51IncarceratedAppellantNotice2026 (L5275)
- structure Rule52ReservedQuestionRecord2026 (L5284)
- def ValidRule52ReservedQuestionRecord2026 (L5298)
- structure Rule53ReviewRecordAccess2026 (L5326)
- def ValidRule53ReviewRecordAccess2026 (L5351)
- def rule53RecordDispatchDeadlineSpecification (L5580)
- def rule53RecordDispatchExpiry (L5584)
- structure Rule53RecordDispatchDates (L5588)
- def ValidRule53RecordDispatchDates (L5595)
- theorem rule53_record_dispatch_counts_fifteen_court_days_across_easter (L5603)
- theorem rule53_record_dispatch_valid_on_court_day_deadline (L5607)
- theorem rule53_record_dispatch_rejects_day_after_court_day_deadline (L5614)
- structure Rule62CourtFileAndBundle2026 (L5902)
- def ValidRule62CourtFileAndBundle2026 (L5923)
- structure EJusticeTrialExhibit2026 (L5947)
- def ValidEJusticeTrialExhibit2026 (L5954)
- structure EJusticeSystemScope2026 (L5962)
- def ValidEJusticeSystemScope2026 (L5971)
- structure EJusticeRegisteredUserReceipt2026 (L5977)
- def ValidEJusticeRegisteredUserReceipt2026 (L5987)
- theorem ejustice_registered_user_receipt_is_limited_to_matter_party_or_on_record (L5998)
- theorem ejustice_registrar_transmission_requires_registered_recipient (L6005)
- theorem ejustice_registered_email_service_is_deemed_service (L6011)
- structure EJusticeAdjudication2026 (L6019)
- def ValidEJusticeAdjudication2026 (L6024)
### lean/RuleSpecificModels.lean — 2026 amendments — Rule 49(13), Rule 54 and Form 16B
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [Rule 54 historical base line 5324](../Uniform-Rules-of-Court.md#L5324); [GN R.7531/2026, GG 54757, pp. 238–246](CURRENT_RULE_SOURCE_BASELINE.md#rule-54-primary-source-proof-note--gn-r75312026); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf); [GN R.7531/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)
**Declarations:** 28  
- structure Rule49AppealSecurityApplication2026 (L6033)
- def ValidRule49AppealSecurityApplication2026 (L6040)
- theorem rule49_security_requires_good_cause_application (L6050)
- theorem rule49_security_order_requires_prior_application_and_registrar_assessment (L6058)
- inductive Rule54IndictmentIssuer2026 (L6067)
- inductive Rule54NoticeAndDeliveryActor2026 (L6077)
- structure Rule54IndictmentProcess2026 (L6083)
- def ValidRule54IndictmentProcess2026 (L6097)
- def rule54IndictmentProcessFixture (L6116)
- theorem rule54_indictment_workflow_requires_writ_notice_delivery_and_copies (L6130)
- inductive Rule54SubpoenaIssuer2026 (L6143)
- inductive Rule54SubpoenaServiceMethod2026 (L6149)
- inductive Rule54AgreedCopyTransmission2026 (L6157)
- structure Rule54CriminalSubpoena2026 (L6166)
- def Rule54ServiceMethodConditions2026 (L6199)
- def ValidRule54CriminalSubpoena2026 (L6209)
- theorem rule54_substituted_service_requires_qualified_recipient (L6239)
- theorem rule54_affixing_requires_closed_premises (L6250)
- theorem rule54_qualified_recipient_route_has_only_recipient_conditions (L6262)
- theorem rule54_audiovisual_link_requires_contact_and_proof (L6273)
- structure Rule54ChangeOfTrialPlace2026 (L6284)
- def ValidRule54ChangeOfTrialPlace2026 (L6291)
- def rule54ChangeOfTrialPlaceDeclinedFixture (L6299)
- theorem rule54_change_of_trial_place_application_requires_notice_and_authorised_applicant (L6306)
- structure Rule54CommittedForSentence2026 (L6317)
- def ValidRule54CommittedForSentence2026 (L6322)
- structure Rule54UnpaidContemptFineWarrant2026 (L6327)
- def ValidRule54UnpaidContemptFineWarrant2026 (L6334)
### lean/RuleSpecificModels.lean — Rule 1 — class action definition inserted by GN R.6504
**Declarations:** 2  
- structure ClassActionDefinition2025 (L6347)
- def ValidClassActionDefinition2025 (L6354)
**Rule/source references:** [Rule 1, source line 310](../Uniform-Rules-of-Court.md#L310); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
### lean/RuleSpecificModels.lean — Rule 41A — mediation election notices
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695)
**Declarations:** 4  
- structure Rule41AMediationElectionNotice2025 (L6367)
- def ValidRule41AMediationElectionNotice2025 (L6384)
- theorem rule41a_plaintiff_notice_requires_form27_and_concise_reasons (L27290)
- theorem rule41a_defendant_notice_requires_form27_and_concise_reasons (L27300)
### lean/RuleSpecificModels.lean — Rule 8(9)–(10) — restitution security and principal-case gateway
**Rule/source references:** [Rule 8(9)–(10)](../Uniform-Rules-of-Court.md), current supplied consolidation; 2023 substitution overlay identified in the Rule semantic register.
**Declarations:** 7  
- structure Rule8RestitutionSecurityDemand (L1635)
- def ValidRule8RestitutionSecurityDemand (L1641)
- theorem rule8_security_demand_requires_payment_and_registrar_satisfaction (L1647)
- structure Rule8PrincipalCaseGateway (L1654)
- def MayEnterRule8PrincipalCase (L1661)
- theorem rule8_principal_case_requires_payment_or_security_default (L1666)
- theorem rule8_security_default_is_not_inferred_without_demand (L1673)
### lean/RuleSpecificModels.lean — Rule 8(2)–(3) — issuance and documents
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3  
- structure Rule8IssuanceAndDocuments (L1379)
- def ValidRule8IssuanceAndDocuments (L1386)
- theorem rule8_3_requires_all_foundation_documents_served (L1392)
### lean/RuleSpecificModels.lean — Rule 8(4) — plaintiff set-down deadline
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3  
- structure Rule8PlaintiffSetDown (L1398)
- def ValidRule8PlaintiffSetDown (L1402)
- theorem rule8_4_setdown_deadline_binds_plaintiff (L1405)
### lean/RuleSpecificModels.lean — Rule 8(5) — defendant response
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 3  
- structure Rule8DefendantResponse (L1411)
- def ValidRule8DefendantResponse (L1418)
- theorem rule8_5_affidavit_requires_deadline_and_reply_opportunity (L1425)
### lean/RuleSpecificModels.lean — Rule 8(11) — principal-case pleading sequence
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4  
- structure Rule8PrincipalCasePleadingSequence (L1475)
- def ValidRule8PrincipalCasePleadingSequence (L1489)
- theorem rule8_11_timely_notice_deems_combined_summons (L1505)
- theorem rule8_11_failure_of_notice_or_plea_makes_sentence_final (L1514)
### lean/RuleSpecificModels.lean — Rule 8(6) — admission and judgment
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4  
- theorem rule8_6_signed_admission_requires_witness_or_affidavit (L1543)
- theorem rule8_6_judgment_gateway_has_two_admission_routes (L1550)
- def Rule8AdmissionJudgmentNormativeForce (L1556)
- theorem rule8_6_judgment_power_is_discretionary (L1558)
### lean/RuleSpecificModels.lean — Rule 8(8) — refusal discretion
**Rule/source references:** [Uniform Rules of Court, Rule 8](../Uniform-Rules-of-Court.md#L1061).
**Declarations:** 4  
- def Rule8RefusalPleaOrderNormativeForce (L1605)
- def Rule8RefusalCostsOrderNormativeForce (L1606)
- theorem rule8_8_plea_order_power_is_discretionary (L1608)
- theorem rule8_8_costs_order_power_is_discretionary (L1611)
### lean/RuleSpecificModels.lean — Rule 8(7) — oral-evidence discretion
**Rule/source references:** [Rule 8(7)](../Uniform-Rules-of-Court.md), supplied current consolidation; historical and current substitution provenance is tracked in the Rule semantic register.
**Declarations:** 7  
- structure Rule8OralEvidenceDiscretion (L1573)
- def MayHearRule8OralEvidence (L1577)
- def Rule8OralEvidenceNormativeForce (L1580)
- theorem rule8_oral_evidence_power_is_discretionary (L1582)
- theorem rule8_oral_evidence_requires_relevant_issue (L1585)
- def rule53ReviewProcedureFixture (L37699)
- def rule57APOCAApplicationFixture (L37854)
### Rules 53 and 57A — regression fixtures
**Rule/source references:** [Rule 53 current overlay and procedure](CURRENT_RULE_SOURCE_BASELINE.md#rule-53-current-law-overlay--gn-r69752025); [Rule 57A supplied text](../Uniform-Rules-of-Court.md).
**Declarations:** 7 shared regression fixtures.
### lean/RuleSpecificModels.lean — Rule 57 — curatorship, final hearings, attendance, orders and release
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
**Declarations:** 18
- structure Rule57HearingDispensation (L19203)
- def Rule57HearingDispensationCompliant (L19211)
- structure Rule57FinalHearingSetDown (L19220)
- def Rule57FinalHearingSetDownCompliant (L19230)
- structure Rule57HearingAttendance (L19241)
- def Rule57HearingAttendanceCompliant (L19249)
- structure Rule57FinalOrder (L19261)
- def Rule57FinalOrderCompliant (L19275)
- structure Rule57SeparateCuratorAppointments (L19289)
- def Rule57SeparateCuratorAppointmentsCompliant (L19294)
- structure Rule57ReleaseNoticeAndMasterReport (L19302)
- def Rule57ReleaseNoticeAndMasterReportCompliant (L19312)
- def rule57HearingDispensationFixture (L37926)
- def rule57FinalHearingSetDownFixture (L37959)
- def rule57HearingAttendanceFixture (L38010)
- def rule57FinalOrderFixture (L38043)
- def rule57SeparateCuratorAppointmentsFixture (L38083)
- def rule57ReleaseNoticeAndMasterReportFixture (L38117)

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
- structure InterimPaymentApplication (L359)
- def InterimPaymentThreshold (L370)
- def InterimPaymentMayBeOrdered (L380)
### lean/TrialAndRemedialModels.lean — Rule 37 — pre-trial direction amendment
**Rule/source references:** [Rule 37(11), source transcription line 3010](../Uniform-Rules-of-Court.md#L3010).
**Declarations:** 3  
- structure Rule37PreTrialDirectionAmendment (L3663)
- def Rule37CourtMayAmendPreTrialDirection (L3667)
- def ValidRule37PreTrialDirectionAmendment (L3671)
**Proof boundary:** represents the court's power to amend a direction made under Rule 37 before commencement of trial. It does not invent a separate deadline for the amendment itself.
### lean/TrialAndRemedialModels.lean — Rule 37B — administrative archiving
**Rule/source references:** [Rule 37B, source line 3220](../Uniform-Rules-of-Court.md#L3220)
**Declarations:** 11  
- structure AdministrativeArchiving (L386)
- def Rule37BArchivingTrigger (L393)
- def RegistrarMayArchive (L398)
- structure ArchivingExtension (L401)
- def ValidArchivingExtension (L407)
- structure Rule37BArchiveTrigger (L414)
- def ValidRule37BArchiveTrigger (L426)
- structure Rule37BExtensionApplication (L441)
- def ValidRule37BExtensionApplication (L448)
- structure Rule37BExtensionOrder (L456)
- def ValidRule37BExtensionOrder (L466)
### lean/TrialAndRemedialModels.lean — Rule 38A — referral to referee
**Rule/source references:** [Rule 38A, source line 3384](../Uniform-Rules-of-Court.md#L3384).
**Declarations:** 5  
- structure RefereeReferral (L1042)
- def ValidRefereeReferral (L1063)
- structure RefereeInvestigationReport (L1081)
- def ValidRefereeInvestigationReport (L1088)
- def CourtMayDetermineRefereeRemuneration (L1096)
**Proof boundary:** captures written unanimous party consent, referee identity/expertise/rates, referred factual issues and materials, powers confirmed by court, report timetable, referral reasons/suitability submissions and referee consent/availability, report delivery, and court determination of remuneration where the parties did not agree.
### lean/TrialAndRemedialModels.lean — Rule 42 — variation and rescission
**Rule/source references:** [Rule 42, source line 3835](../Uniform-Rules-of-Court.md#L3835)
**Declarations:** 3  
- inductive Rule42Ground (L1201)
- structure Rule42Application (L1207)
- def ValidRule42Application (L1215)
**Proof boundary:** this shared model is aligned with the route-specific model in RuleSpecificModels: Rule 42(2) application notice is conditional on an affected-party application; an ambiguous/error/omission variation is confined to the defect; Rule 42(3) notice of the proposed order remains universal.
### lean/TrialAndRemedialModels.lean — Rule 43 — interim matrimonial relief
**Rule/source references:** [Rule 43, source line 3856](../Uniform-Rules-of-Court.md#L3856)
**Declarations:** 8  
- inductive InterimMatrimonialRelief (L1224)
- structure Rule43Application (L1231)
- def Rule43RespondentBarred (L1249)
- def ValidRule43Papers (L1252)
- structure Rule43SummaryHearing (L1266)
- def ValidRule43SummaryHearing (L1276)
- structure Rule43VariationApplication (L1283)
- def ValidRule43VariationApplication (L1289)
### lean/TrialAndRemedialModels.lean — Rule 44 — divorce and nullity service
**Declarations:** 2  
- structure MatrimonialProcessService (L1297)
- def ValidMatrimonialProcessService (L1302)
**Rule/source references:** [Rule 44, source line 3915](../Uniform-Rules-of-Court.md#L3915)
### lean/TrialAndRemedialModels.lean — Rule 36 — medical examination and expert evidence
**Rule/source references:** [Rule 36, source line 2725](../Uniform-Rules-of-Court.md#L2725)
**Declarations:** 4  
- structure MedicalExaminationNotice (L1309)
- def ValidMedicalExaminationNotice (L1326)
- structure ExpertEvidenceNotice (L1339)
- def ValidExpertEvidenceNotice (L1352)
### lean/TrialAndRemedialModels.lean — Rule 39 — trial attendance and burden
**Rule/source references:** [Rule 39, source line 3430](../Uniform-Rules-of-Court.md#L3430)
**Declarations:** 42  
- structure TrialNonAppearance (L1366)
- def Rule39PlaintiffAbsentRemedy (L1381)
- def DefendantEntitledToAbsolutionFromInstanceWithCosts (L1384)
- def Rule39DefendantAbsentClaimProof (L1388)
- def Rule39DefaultingDefendantMayAppear (L1396)
- structure TrialAbsolutionApplication (L1403)
- def ValidTrialAbsolutionApplication (L1415)
- structure TrialOnusRuling (L1427)
- def ValidTrialOnusRuling (L1434)
- structure TrialSplitOnusSequence (L1440)
- def ValidTrialSplitOnusSequence (L1455)
- structure TrialThirdPartySequence (L1470)
- def ValidTrialThirdPartySequence (L1479)
- structure TrialClosingAddresses (L1488)
- def ValidTrialClosingAddresses (L1494)
- structure TrialWitnessAdvocateLimit (L1499)
- def ValidTrialWitnessAdvocateLimit (L1504)
- structure TrialProceedingsRecord (L1508)
- def ValidTrialProceedingsRecord (L1523)
- structure TrialStenographerOath (L1535)
- def ValidTrialStenographerOath (L1541)
- structure TrialTransferToMagistratesCourt (L1546)
- def ValidTrialTransferToMagistratesCourt (L1553)
- structure TrialCostsPenalty (L1560)
- def ValidTrialCostsPenalty (L1568)
- structure TrialPlaintiffAbsentOutcome (L1577)
- def ValidTrialPlaintiffAbsentOutcome (L1585)
- def CourtMayGrantFinalJudgmentForDefendant (L1591)
- structure TrialClaimRoleEquivalence (L1596)
- def ValidTrialClaimRoleEquivalence (L1601)
- structure TrialOpeningStatement (L1607)
- def ValidTrialOpeningStatement (L1612)
- structure TrialProcedureVariation (L1616)
- def ValidTrialProcedureVariation (L1620)
- structure TrialJudgeAdvocateConference (L1624)
- def ValidTrialJudgeAdvocateConference (L1629)
- structure Rule39ClosingReplyLimit (L3822)
- def ValidRule39ClosingReplyLimit (L3830)
- structure Rule39ThirdPartyEvidenceOrder (L3838)
- def ValidRule39ThirdPartyEvidenceOrder (L3851)
- structure Rule39RecordCertificationAndTranscript (L3864)
- def ValidRule39RecordCertificationAndTranscript (L3879)
### lean/TrialAndRemedialModels.lean — Rule 41 — withdrawal and settlement
**Rule/source references:** [Rule 41, source line 3660](../Uniform-Rules-of-Court.md#L3660)
**Declarations:** 28  
- structure WithdrawalOfProceedings (L1637)
- def ValidWithdrawal (L1644)
- structure WrittenSettlementEnforcement (L1648)
- def MayApplyForSettlementJudgment (L1656)
- structure WithdrawalCosts (L1664)
- def ValidWithdrawalCosts (L1672)
- structure AbandonmentOfJudgment (L1681)
- def ValidAbandonmentOfJudgment (L1688)
- structure SettlementOrPostponementNotice (L1696)
- def ValidSettlementOrPostponementNotice (L1700)
- structure Rule42VariationScope (L1706)
- def ValidRule42VariationScope (L1713)
- structure Rule47SecurityOrder (L1720)
- def ValidRule47SecurityOrder (L1737)
- structure ExecutionCostsOnWrit (L1751)
- def ValidExecutionCostsOnWrit (L1758)
- structure MovableExecutionDistribution (L1765)
- def ValidMovableExecutionDistribution (L1777)
- structure MovableAttachmentCustody (L1791)
- def ValidMovableAttachmentCustody (L1799)
- structure SheriffReturnAndInventory (L1808)
- def ValidSheriffReturnAndInventory (L1812)
- structure IncorporealAttachment (L1817)
- def ValidIncorporealAttachment (L1829)
- structure GarnisheeDebtAttachment (L1840)
- def ValidGarnisheeDebtAttachment (L1861)
- structure ResidentialExecutionSafeguards (L1879)
- def ValidResidentialExecutionSafeguards (L1911)
### lean/TrialAndRemedialModels.lean — Rule 50 — civil appeals from magistrates' courts
**Rule/source references:** [Rule 50, source line 5042](../Uniform-Rules-of-Court.md#L5042)
**Declarations:** 3  
- structure MagistratesCivilAppeal (L1942)
- def ValidMagistratesCivilAppeal (L1954)
- theorem unprosecuted_appeal_lapses_after_sixty_days (L1967)
### lean/TrialAndRemedialModels.lean — Rule 53 — review record and notice
**Declarations:** 2  
- structure ReviewApplication (L1977)
- def ValidReviewApplication (L1985)
**Rule/source references:** [Rule 53, source line 5255](../Uniform-Rules-of-Court.md#L5255)
### lean/TrialAndRemedialModels.lean — Rule 45A — suspension of orders
**Declarations:** 2  
- structure OrderSuspension (L1995)
- def ValidOrderSuspension (L2001)
**Rule/source references:** [Rule 45A, source line 4178](../Uniform-Rules-of-Court.md#L4178)
### lean/TrialAndRemedialModels.lean — Rule 47 — security for costs
**Rule/source references:** [Rule 47, source line 4690](../Uniform-Rules-of-Court.md#L4690)
**Declarations:** 10  
- structure SecurityForCostsDemand (L2008)
- def MayApplyForSecurityOrder (L2015)
- structure Rule47RegistrarAmountDecision (L2024)
- def Rule47RegistrarAmountDecisionCompliant (L2029)
- structure Rule47SecurityApplicationAndRemedy (L2034)
- def Rule47SecurityApplicationAndRemedyCompliant (L2045)
- structure Rule47SecurityFormAndIncrease (L2056)
- def Rule47SecurityFormAndIncreaseCompliant (L2066)
- theorem rule47_amount_only_dispute_is_decided_finally_by_registrar (L2077)
- theorem rule47_increased_security_requires_insufficiency_application_and_notice (L2084)
### lean/TrialAndRemedialModels.lean — Rules 59–61 — sworn translators and interpretation
**Rule/source references:** [Rule 59, source line 5735](../Uniform-Rules-of-Court.md#L5735); [Rule 60, source line 5776](../Uniform-Rules-of-Court.md#L5776); [Rule 61, source line 5793](../Uniform-Rules-of-Court.md#L5793)
**Declarations:** 16  
- structure SwornTranslatorAdmission (L2189)
- def ValidSwornTranslatorAdmission (L2195)
- structure ForeignLanguageDocument (L2200)
- def ValidForeignDocumentTranslation (L2207)
- structure CourtInterpreter (L2213)
- def ValidCourtInterpretation (L2218)
- structure Rule59TranslatorAdmissionAndRegistration (L2225)
- def Rule59AdmissionAndRegistrationCompliant (L2238)
- structure Rule60CertifiedTranslationEffect (L2251)
- def Rule60CertifiedTranslationEffectCompliant (L2262)
- theorem rule60_alternative_translation_admission_is_discretionary_and_conditioned (L2271)
- structure Rule61InterpreterSafeguardsAndCosts (L2280)
- def Rule61InterpreterAndCostsCompliant (L2296)
- theorem rule59_translator_must_have_recent_certificate_or_other_proof (L2313)
- theorem rule60_sworn_translation_is_prima_facie_correct_and_admissible (L2320)
- theorem rule61_uncomprehended_evidence_requires_competent_sworn_interpreter (L2328)
### lean/TrialAndRemedialModels.lean — Rule 62 — filing and preparation of documents
**Rule/source references:** [Rule 62, source line 5813](../Uniform-Rules-of-Court.md#L5813)
**Declarations:** 6  
- structure HearingBundlePreparation (L2337)
- def ValidHearingBundle (L2345)
- structure Rule62FilingAndInspection (L2572)
- def Rule62FilingAndInspectionCompliant (L2599)
- def rule62ReproducedDocumentFixture (L2737)
- theorem rule62_multiple_judge_hearing_requires_additional_copies (L2859)
### lean/TrialAndRemedialModels.lean — Rule 63 — authentication of foreign documents
**Rule/source references:** [Rule 63, source line 5846](../Uniform-Rules-of-Court.md#L5846)
**Declarations:** 11  
- inductive ForeignAuthenticationRoute (L2354)
- def SufficientForeignAuthentication (L2363)
- structure Rule63HagueApostilleRecognition (L2372)
- def Rule63HagueApostilleSufficient (L2376)
- theorem rule63_hague_apostille_requires_convention_party_origin (L2381)
- structure Rule63DiscretionaryActualSignatureAcceptance (L2406)
- def Rule63DiscretionaryActualSignatureAcceptanceCompliant (L2414)
- theorem rule63_discretionary_acceptance_requires_actual_signature_shown_to_authority (L2421)
- structure Rule63ForeignDocumentExceptions (L2623)
- def Rule63ForeignDocumentExceptionsCompliant (L2634)
- theorem rule63_no_seal_requires_officer_certificate (L2865)
### lean/TrialAndRemedialModels.lean — Rule 64 — destruction of documents
**Rule/source references:** [Rule 64, source line 5916](../Uniform-Rules-of-Court.md#L5916)
**Declarations:** 4  
- structure DocumentDestruction (L2456)
- def RegistrarMayDestroyDocuments (L2469)
- def Rule64DestructionAuthorised (L2478)
- theorem rule64_permission_does_not_compel_authorisation (L2551)
### lean/TrialAndRemedialModels.lean — Rule 65 — commissioners
**Rule/source references:** [Rule 65, source line 5931](../Uniform-Rules-of-Court.md#L5931)
**Declarations:** 6  
- structure Rule65CommissionerAppointmentAndNotice (L2646)
- def Rule65CommissionerAppointmentCompliant (L2656)
- theorem rule65_appointment_confers_cross_division_enrolment (L2673)
- theorem rule65_appointment_makes_person_commissioner_of_high_court (L2683)
- theorem rule65_appointment_triggers_registrar_circulation (L2691)
- theorem rule65_resident_may_not_be_newly_appointed_foreign_commissioner (L2874)
### lean/TrialAndRemedialModels.lean — Rule 66 — duration of writs
**Rule/source references:** [Rule 66, source line 5944](../Uniform-Rules-of-Court.md#L5944)
**Declarations:** 3  
- structure Rule66WritPrescriptionStatus (L2962)
- def Rule66ExecutionWithoutRenewalPermitted (L2967)
- theorem rule66_unsatisfied_judgment_writ_remains_executable_without_renewal (L2972)
**Proof boundary:** the Rule 66 model treats the express Prescription Act s 11(a)(ii) reference as the uninterpreted proposition `prescriptionActSection11aIIAllowsExecution`. No Prescription Act text, limitation period, interruption rule or case-law interpretation is imported. The referenced Act's substantive test remains unresolved unless its text is already included directly in the permitted Uniform Rules source documentation.
### lean/TrialAndRemedialModels.lean — Rule 67A — costs
**Declarations:** 2  
- structure CostsAssessment (L3009)
- def ValidCostsAssessment (L3015)
**Rule/source references:** [Rule 67A, source line 5979](../Uniform-Rules-of-Court.md#L5979)
### lean/TrialAndRemedialModels.lean — Rule 40 — assistance to indigent litigants
**Rule/source references:** [Rule 40, source line 3569](../Uniform-Rules-of-Court.md#L3569)
**Declarations:** 27  
- structure IndigentLitigantApplication (L3023)
- def ValidIndigentLitigantApplication (L3032)
- structure Rule40ContinuationApplication (L3903)
- def ValidRule40ContinuationApplication (L3910)
- structure Rule40RegistrarReferral (L3916)
- def Rule40RegistrarMayRefer (L3923)
- def ValidRule40RegistrarReferral (L3927)
- structure Rule40AttorneyMeritsInquiry (L3930)
- def ValidRule40AttorneyMeritsInquiry (L3939)
- structure Rule40ReplacementPractitioner (L3948)
- def Rule40ReplacementNominationAvailable (L3953)
- structure Rule40RosterRotation (L3958)
- def ValidRule40RosterRotation (L3963)
- structure Rule40PractitionerWithdrawal (L3968)
- def ValidRule40PractitionerWithdrawal (L3974)
- structure Rule40LegacyOpponentChallenge (L3983)
- def Rule40LegacyOpponentMayChallenge (L3990)
- def ValidRule40LegacyOpponentChallenge (L3994)
- structure Rule40GratuitousRepresentationStatement (L3998)
- def ValidRule40GratuitousRepresentationStatement (L4004)
- structure Rule40ProcessWithoutFee (L4011)
- def ValidRule40ProcessWithoutFee (L4023)
- structure Rule40IndigentRecordHeading (L4035)
- def ValidRule40IndigentRecordHeading (L4040)
- structure Rule40LegacyCostsDistribution (L4044)
- def Rule40LegacyAttorneyMayIncludeOrdinaryFeesAndDisbursements (L4053)
- def ValidRule40LegacyCostsDistribution (L4057)
### lean/TrialAndRemedialModels.lean — Rule 47A — legal-aid security exemption
**Declarations:** 2  
- structure LegalAidSecurityPosition (L3042)
- def ExemptFromOpposingPartySecurity (L3046)
**Rule/source references:** [Rule 47A, source line 4710](../Uniform-Rules-of-Court.md#L4710)
### lean/TrialAndRemedialModels.lean — Rule 64A — archival transfer of criminal records
**Rule/source references:** [Rule 64A, source line 5922](../Uniform-Rules-of-Court.md#L5922)
**Declarations:** 4  
- structure Rule64ACriminalArchiveScope (L2884)
- def Rule64ATransferRequired (L2892)
- def Rule64ACriminalArchiveTransferCompliant (L2900)
- theorem rule64a_criminal_minutes_transfer_after_thirty_years (L2905)
### lean/TrialAndRemedialModels.lean — Rule 71 — repeal and scheduled preservation
**Declarations:** 2  
- structure LegacyRuleDisposition (L3051)
- def ValidRule71Disposition (L3055)
**Rule/source references:** [Rule 71, source line 6943](../Uniform-Rules-of-Court.md#L6943)
### lean/TrialAndRemedialModels.lean — Rule 38 — procuring evidence for trial
**Rule/source references:** [Rule 38, source line 3257](../Uniform-Rules-of-Court.md#L3257).
**Declarations:** 42  
- structure ThingProductionSubpoena (L1104)
- def ValidThingProductionSubpoena (L1117)
- structure CommissionEvidenceOrder (L1129)
- def ValidCommissionEvidenceOrder (L1136)
- structure CommissionWitnessSubpoena (L1141)
- def ValidCommissionWitnessSubpoena (L1146)
- structure CommissionerOralEvidenceProcedure (L1150)
- def ValidCommissionerOralEvidenceProcedure (L1158)
- structure CommissionerAdmissibilityObjection (L1166)
- def ValidCommissionerAdmissibilityObjection (L1171)
- structure CommissionEvidenceRecord (L1176)
- def ValidCommissionEvidenceRecord (L1184)
- structure AudiovisualLinkDefinition (L1192)
- def ValidAudiovisualLinkDefinition (L1196)
- structure TrialSubpoena (L3062)
- def ValidTrialSubpoena (L3067)
- structure DocumentProductionSubpoena (L3071)
- def ValidDocumentProduction (L3084)
- structure AffidavitEvidenceException (L3094)
- def AffidavitEvidencePermitted (L3100)
- structure AudiovisualEvidenceApplication (L3104)
- def ValidAudiovisualEvidenceApplication (L3112)
- structure Rule38ThingProductionSubpoena (L3678)
- def ValidRule38ThingProduction (L3692)
- structure Rule38DocumentReturnEntitlement (L3704)
- def ValidRule38DocumentReturnEntitlement (L3709)
- structure Rule38CommissionApplication (L3713)
- def Rule38CommissionOrderAvailable (L3721)
- def ValidRule38CommissionOrder (L3725)
- structure Rule38CommissionSubpoena (L3729)
- def ValidRule38CommissionSubpoena (L3734)
- inductive Rule38CommissionExaminationMode (L3738)
- structure Rule38CommissionExamination (L3743)
- def ValidRule38CommissionExamination (L3749)
- structure Rule38CommissionObjection (L3758)
- def ValidRule38CommissionObjection (L3764)
- structure Rule38CommissionRecord (L3770)
- def ValidRule38CommissionRecord (L3781)
- structure Rule38AudiovisualOrder (L3792)
- def ValidRule38AudiovisualOrder (L3801)
- structure Rule38AudiovisualLinkDefinition (L3808)
- def ValidRule38AudiovisualLinkDefinition (L3814)
**Proof boundary:** covers trial subpoenas, Form 16/16A, document/thing production and inspection, privilege exceptions, registrar protection, 10-day lodging/location and five-day party notice, return after inspection, oral evidence default and affidavit exception, commission applications/subpoenas/examination modes/objections/recording/return, and audiovisual-link applications/directions/real-time definition. Complete remedies, costs, all commissioner terms and adversarial cases remain open.
### lean/TrialAndRemedialModels.lean — Rule 37A — judicial case management
**Rule/source references:** [Rule 37A, source line 3021](../Uniform-Rules-of-Court.md#L3021)
**Declarations:** 30  
- structure JudicialCaseManagementDesignation (L3122)
- def SubjectToJudicialCaseManagement (L3127)
- structure TrialReadinessCertification (L3133)
- def ValidTrialReadinessCertification (L3141)
- structure CaseManagementConferencePreparation (L3150)
- def ValidCaseManagementConferencePreparation (L3157)
- structure CaseManagementJudicialSeparation (L3165)
- def ValidCaseManagementJudicialSeparation (L3169)
- structure CaseManagementComplianceLetter (L3175)
- def ValidCaseManagementComplianceLetter (L3182)
- def TrialMayProceedInJudiciallyManagedCase (L3190)
- structure CaseManagementDiscoveryDirection (L3194)
- def ValidCaseManagementDiscoveryDirection (L3198)
- structure CaseManagementConferenceNotice (L3203)
- def ValidCaseManagementConferenceNotice (L3210)
- structure CaseManagementConferenceMinute (L3218)
- def ValidCaseManagementConferenceMinute (L3226)
- structure CaseManagementDetailedIssuesStatement (L3235)
- def ValidCaseManagementDetailedIssuesStatement (L3240)
- structure CaseManagementPreTrialMeetingAgenda (L3245)
- def ValidCaseManagementPreTrialMeetingAgenda (L3257)
- structure CaseManagementConferenceJudgeEngagement (L3270)
- def ValidCaseManagementConferenceJudgeEngagement (L3277)
- structure CaseManagementConferenceDecision (L3285)
- def ValidCaseManagementConferenceDecision (L3300)
- structure CaseManagementRecordForTrial (L3310)
- def ValidCaseManagementRecordForTrial (L3318)
- structure CaseManagementFailureCosts (L3326)
- def ValidCaseManagementFailureCosts (L3330)
- def Rule37ARequiresDifferentCaseManagementAndTrialJudges (L3334)
### lean/TrialAndRemedialModels.lean — Rule 49 — civil appeals from the High Court
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
**Declarations:** 6  
- structure HighCourtAppealLeave (L3340)
- def ValidHighCourtAppealLeave (L3346)
- structure HighCourtAppealNotice (L3351)
- def ValidHighCourtAppealNotice (L3358)
- structure HighCourtAppealSetDown (L3364)
- def ValidHighCourtAppealSetDown (L3373)
### lean/TrialAndRemedialModels.lean — Rule 49(13) — appeal security, GN R.7532/2026
**Rule/source references:** [Rule 49, source line 4796](../Uniform-Rules-of-Court.md#L4796); [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf)
**Declarations:** 9  
- inductive Rule49SecurityForum (L3391)
- structure Rule49AppealSecurity (L3396)
- def ValidRule49AppealSecurity (L3404)
- theorem rule49_security_is_not_automatic (L3410)
- theorem rule49_security_requires_good_cause (L3417)
- theorem rule49_registrar_fixes_ordered_security_amount (L3424)
- structure Rule49RecordSecurityInteraction (L3434)
- def ValidRule49RecordSecurityInteraction (L3440)
- theorem rule49_record_lodging_does_not_trigger_automatic_security (L3447)
### lean/TrialAndRemedialModels.lean — Rule 51 — criminal appeals from magistrates' courts
**Declarations:** 2  
- structure MagistratesCriminalAppealNotice (L3466)
- def ValidMagistratesCriminalAppealNotice (L3471)
**Rule/source references:** [Rule 51, source line 5166](../Uniform-Rules-of-Court.md#L5166)
### lean/TrialAndRemedialModels.lean — Rule 52 — criminal appeals to the Supreme Court of Appeal
**Declarations:** 2  
- structure SupremeCourtCriminalAppealRecord (L3478)
- def ValidSupremeCourtCriminalAppealRecord (L3485)
**Rule/source references:** [Rule 52, source line 5215](../Uniform-Rules-of-Court.md#L5215)
### lean/TrialAndRemedialModels.lean — Rule 58 — interpleader
**Rule/source references:** [Rule 58, source line 5648](../Uniform-Rules-of-Court.md#L5648)
**Declarations:** 13  
- inductive Rule58SubjectMatter (L2096)
- structure Rule58StakeSecurity (L2102)
- def Rule58StakeSecurityCompliant (L2114)
- structure Rule58ClaimantResponse (L2128)
- def Rule58ClaimantResponseCompliant (L2138)
- structure Rule58CourtDirections (L2147)
- def Rule58CourtDirectionsCompliant (L2156)
- structure Rule58ActionStay (L2162)
- def Rule58ActionStayCompliant (L2167)
- theorem rule58_money_stake_must_be_paid_to_registrar (L2172)
- theorem rule58_interpleader_stays_existing_action_unless_court_orders_otherwise (L2179)
- structure InterpleaderNotice (L3495)
- def ValidInterpleaderNotice (L3505)
### lean/TrialAndRemedialModels.lean — Rule 10A — constitutional and other validity challenges
**Rule/source references:** [Rule 10A, source line 1192](../Uniform-Rules-of-Court.md#L1192); [Rule 1 / Rule 2 and holiday calendar](PUBLIC_HOLIDAY_CALENDAR.md)
**Declarations:** 4  
- structure LawValidityChallenge (L3517)
- def ValidLawChallengeJoinder (L3521)
- structure RulesBoardChallenge (L3525)
- def ValidRulesBoardChallenge (L3530)
### lean/TrialAndRemedialModels.lean — Rule 45 — execution and attachment of movables
**Rule/source references:** [Rule 45, source line 3928](../Uniform-Rules-of-Court.md#L3928)
**Declarations:** 7  
- structure ExecutionWritIssue (L3537)
- def ValidExecutionWritIssue (L3542)
- def CostsMayBeIncludedInExecutionProcess (L3545)
- structure MovableAttachment (L3549)
- def ValidMovableAttachment (L3559)
- structure MovableExecutionSale (L3566)
- def ValidMovableExecutionSale (L3575)
### lean/TrialAndRemedialModels.lean — Rule 49A — criminal appeals to the full court
**Declarations:** 2  
- structure CriminalFullCourtAppeal (L3586)
- def ValidCriminalFullCourtAppeal (L3597)
**Rule/source references:** [Rule 49A, source line 4986](../Uniform-Rules-of-Court.md#L4986)
### lean/TrialAndRemedialModels.lean — Rule 67 — court fees
**Rule/source references:** [Rule 67, source line 5953](../Uniform-Rules-of-Court.md#L5953)
**Declarations:** 6  
- inductive Rule67FeeItem (L3611)
- def rule67FeeCents (L3618)
- theorem rule67_certificate_fee_is_two_rand (L3622)
- theorem rule67_A4_order_copy_fee_is_two_rand_twenty (L3625)
- structure Rule67FeeClaim (L3628)
- def Rule67FeeClaimCompliant (L3633)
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
**Declarations:** 5  
- inductive Rule39CriminallyExtendedSubrule (L168)
- def criminallyExtendedRule39Subrules (L176)
- theorem rule56_extends_exactly_five_rule39_subrules (L179)
- structure CriminalRule39Extension (L183)
- def ValidCriminalRule39Extension (L187)
### lean/CriminalAndTariffModels.lean — Rule 57 — curatorship and release from curatorship
**Rule/source references:** [Rule 57, source line 5447](../Uniform-Rules-of-Court.md#L5447)
**Declarations:** 20  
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
**Rule/source references:** [Rule 57A, source line 5586](../Uniform-Rules-of-Court.md#L5586)
**Declarations:** 9  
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
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 12  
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
**Rule/source references:** [Rule 68A, source line 6361](../Uniform-Rules-of-Court.md#L6361); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 6  
- structure IntermediaryCourtFee (L863)
- def ValidIntermediaryCourtFee (L869)
- structure IntermediaryTravelClaim (L874)
- def ValidIntermediaryTravelClaim (L887)
- structure IntermediarySubsistenceClaim (L897)
- def ValidIntermediarySubsistenceClaim (L911)
### lean/CriminalAndTariffModels.lean — Rule 68: percentage commissions, travel and possession
**Rule/source references:** [Rule 68, source line 6039](../Uniform-Rules-of-Court.md#L6039); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.858/2020, GG 43592, pp. 22–25](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf)
**Declarations:** 41  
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
**Rule/source references:** [Rule 69, source line 6436](../Uniform-Rules-of-Court.md#L6436)
**Declarations:** 6  
- inductive PractitionerFeeScale (L1206)
- def practitionerFeePerQuarterHourCents (L1212)
- structure MultiplePractitionerFees (L1217)
- def ValidMultiplePractitionerFees (L1222)
- structure PractitionerReservationFee (L1227)
- def ValidPractitionerReservationFee (L1234)
### lean/CriminalAndTariffModels.lean — Rule 70 — taxation of attorney costs
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf)
**Declarations:** 18  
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
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02)
**Declarations:** 47  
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
- inductive Rule70HistoricalTariffRegime (L1537)
- def rule70HistoricalIncreasePercent (L1547)
- def rule70SectionIExcludedFromHistoricalIncrease (L1560)
- def rule70Uses1993Tariff (L1570)
- theorem rule70_1993_tariff_replaces_legacy_percentage_regimes (L1573)
- theorem rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent (L1576)
- theorem rule70_1985_to_november_1987_increase_rate_is_unverified (L1579)
- theorem rule70_1985_to_november_1987_section_i_exclusion_is_unverified (L1582)
- theorem rule70_november_1987_to_march_1989_increase_rate_is_thirty_five_percent (L1585)
- theorem rule70_november_1987_to_march_1989_section_i_is_excluded (L1588)
- theorem rule70_section_i_exclusion_applies_to_initial_1984_uplift (L1591)
- theorem rule70_no_legacy_increase_before_september_1984 (L1594)
- theorem rule70_legacy_increase_after_1989_is_seventy_percent (L1597)
- theorem rule70_legacy_increase_after_1991_is_one_hundred_percent (L1600)
- def rule70BillDrawingPercentage (L1604)
- def rule70TaxationFirstTierPercentage (L1606)
- def rule70TaxationSecondTierPercentage (L1607)
- def rule70TaxationBalancePercentage (L1608)
- def rule70TaxationFirstThresholdCents (L1609)
- def rule70TaxationSecondThresholdCents (L1610)
- def rule70Rule67ACostOrderIncreasePercentage (L1612)
- theorem rule70_bill_drawing_percentage_is_eleven (L1614)
- theorem rule70_taxation_tiers_are_eleven_six_three (L1617)
- theorem rule70_taxation_tiers_each_cover_ten_thousand_rand (L1622)
- theorem rule70_tariff_catalogue_has_twenty_eight_entries (L1626)
- theorem rule70_tariff_catalogue_has_no_unresolved_source_omissions (L1629)
- def rule70SectionAComplexitySensitiveItems (L1633)
- structure Rule70DiscretionaryFeeAssessment (L1636)
- def ValidRule70DiscretionaryFeeAssessment (L1644)
**Proof boundary:** the 13 September 1985–1 November 1987 Rule 70(10) rate and Section I treatment remain unknown pending primary proof of GN R.2094/1985. From 2 November 1987 through 9 March 1989, GN R.2164/1987 clause 42 fixes a 35% uplift excluding Section I; the specific commencement in clause 43(2) is represented separately. Do not carry the unknown 1985–1987 rate into the later verified interval.
### lean/CriminalAndTariffModels.lean — Rule 70 tariff overlay effective 28 November 2025
**Rule/source references:** [Rule 70, source line 6524](../Uniform-Rules-of-Court.md#L6524); [GN R.6753/2025, GG 53572](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1996/1984, GG 9413](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf); [GN R.210/1989, GG 11694](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf); [GN R.1557/1996, GG 17444](https://www.lac.org.na/laws/GGsa/rsagg17444.pdf); [R.2094/1985 amendment history](https://africanlii.org/en/akn/za/act/gn/1985/r2094/eng@1985-09-13); [R.2164/1987 amendment history](https://africanlii.org/en/akn/za/act/gn/1987/2164/eng@1987-10-02); [GN R.1157/2020, GG 43856, D4 deletion](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf)
**Declarations:** 5  
- def updateRule70TariffEntry2025 (L1661)
- def rule70TariffCatalogueEffective2025 (L1692)
- theorem rule70_effective_2025_tariff_preserves_catalogue_size (L1695)
- theorem rule70_section_d_item4_is_a_deleted_historical_entry (L1705)
- theorem rule70_section_d_item4_is_not_source_omission (L1710)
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
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Additional Schedule transcription coverage
**Declarations:** 5  
- def additionalScheduleTranscriptions (L1003)
- theorem additional_schedule_transcriptions_have_fourteen_entries (L1019)
- theorem additional_schedule_transcriptions_have_no_duplicate_ids (L1022)
- theorem additional_schedule_transcriptions_have_thirteen_first_schedule_forms (L1025)
- theorem additional_schedule_transcriptions_have_one_second_schedule_form (L1029)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 25 — primary-source field catalogue
**Declarations:** 8  
- inductive Form25ApplicationType (L1042)
- inductive Form25Field (L1048)
- def form25Fields (L1071)
- theorem form25_field_catalogue_has_twenty_entries (L1081)
- theorem form25_field_catalogue_has_no_duplicate_fields (L1084)
- def form25ApplicationTypes (L1087)
- theorem form25_has_three_alternative_application_types (L1090)
- theorem form25_application_types_have_no_duplicates (L1093)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Complete active Schedule transcription set
**Declarations:** 8  
- def form16BIdentifier (L1105)
- def transcribedActiveScheduleForms (L1108)
- def activeScheduleCatalogueForms (L1112)
- theorem transcribed_active_schedule_forms_have_thirty_eight_entries (L1121)
- theorem transcribed_active_schedule_forms_have_no_duplicate_ids (L1124)
- theorem transcribed_active_schedule_forms_match_active_catalogue (L1127)
- theorem active_first_schedule_catalogue_has_twenty_eight_entries (L1130)
- theorem active_second_schedule_catalogue_has_nine_entries (L1134)
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — First Schedule Form 27 — Rule 41A mediation notice
**Rule/source references:** [Rule 41A, source line 3695](../Uniform-Rules-of-Court.md#L3695); [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md)
**Declarations:** 6  
- inductive Form27MediationPosition (L1146)
- structure Form27MediationNotice (L1151)
- def ValidForm27MediationNotice (L1159)
- theorem form27_mediation_notice_records_an_election (L1166)
- theorem form27_mediation_notice_requires_reasons (L1171)
- theorem form27_mediation_notice_requires_identified_party_and_case (L1177)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 First Schedule Forms 1, 2A and 3 — field schemas
**Declarations:** 20  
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
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
### lean/ScheduleFormCatalogue.lean — GN R.3397/2023 remaining First and Second Schedule form field inventories
**Declarations:** 49  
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
**Rule/source references:** [Schedule form source audit](../forms/FORM_SOURCE_AUDIT.md); [GN R.3397/2023, GG 48571, pp. 68–92](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); [GN R.61/2019, GG 42186](https://www.justice.gov.za/legislation/notices/2019/20190125-gg42186rg10907gon61-Rules-HC.pdf); [GN R.1603/2021, GG 45645](https://www.justice.gov.za/legislation/notices/2021/20211217-gg45645-rg11369-gon1603-RB-HighCourts.pdf); [GN R.4477/2024, GG 50272](https://www.justice.gov.za/legislation/notices/2024/20240308-gg50272rg11675gon4477-RB-HC.pdf); [GN R.1272/2017, GG 41257](https://archive.opengazettes.org.za/archive/ZA/2017/government-gazette-ZA-vol-629-no-41257-regulation-gazette-dated-2017-11-17.pdf); [GN R.107/2020, GG 43000](https://www.gov.za/sites/default/files/gcis_document/202002/43000rg11038gon107.pdf); [Second Schedule Form D source audit](../forms/FORM_SOURCE_AUDIT.md)
### lean/ScheduleFormCatalogue.lean — Remaining active Schedule forms outside the GN R.3397/2023 set
**Declarations:** 41  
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
- def rule6FiveCourtDayDeadlineSpecification (L23354)
- def rule6NoAnswerSetDownApplicationExpiry (L23358)
- def rule6AfterReplySetDownApplicationExpiry (L23363)
- def rule6NoReplySetDownApplicationExpiry (L23368)
- def rule6QuestionOfLawSetDownApplicationExpiry (L23373)
- def rule6AllocatedDateNoticeExpiry (L23378)
- def rule6FiveDayDeadlineSatisfied (L23383)
- theorem rule6_no_answer_setdown_window_is_five_court_days (L23390)
- theorem rule6_after_reply_setdown_window_counts_easter_correctly (L23395)
- theorem rule6_no_reply_setdown_window_is_five_court_days (L23400)
- theorem rule6_question_of_law_setdown_window_is_five_court_days (L23405)
- theorem rule6_allocated_date_notice_window_is_five_court_days (L23410)
- theorem rule6_no_answer_setdown_accepts_fifth_court_day (L23415)
- theorem rule6_no_answer_setdown_rejects_sixth_court_day (L23420)
- theorem rule6_after_reply_accepts_fifth_court_day (L23425)
- theorem rule6_after_reply_rejects_sixth_court_day (L23430)
- theorem rule6_no_reply_accepts_fifth_court_day (L23435)
- theorem rule6_no_reply_rejects_sixth_court_day (L23440)
- theorem rule6_question_of_law_accepts_fifth_court_day (L23445)
- theorem rule6_question_of_law_rejects_sixth_court_day (L23450)
- theorem rule6_allocated_date_notice_accepts_fifth_court_day (L23455)
- theorem rule6_allocated_date_notice_rejects_sixth_court_day (L23460)
### lean/CriminalAndTariffModels.lean — Rule 68 — GN R.810/1986 historical rate amendment
**Rule/source references:** [GN R.810/1986, GG 10212, p. 4](https://media.lawlibrary.org.za/media/legislation/280622/source_file/5e8008b6c618c4ae/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf)
**Declarations:** 3  
- structure HistoricalRule68TariffAmendment (L1723)
- def gnR8101986Rule68Item3a (L1732)
- theorem gn_r810_1986_rule68_item3a_rate_substitution (L1740)
## Historical Rule 70(10) percentage amendment — GN R.2164/1987
- **Model:** `gnR21641987Rule70Subrule10` and theorem `gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i` in `lean/CriminalAndTariffModels.lean`.
- **Primary source:** Government Gazette 10958, 2 October 1987, p. 34, clauses 42 and 43(2). [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf).
- **Verified text/effect:** clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences clause 42 on 2 November 1987.
- **Proof boundary:** this establishes the historical text and commencement of this amendment only. It does not complete the full Rule 70 amendment chain or current tariff proof.
### lean/CriminalAndTariffModels.lean — Rule 70(10) — GN R.2164/1987 historical percentage amendment
**Rule/source references:** [GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2)](https://www.lac.org.na/laws/GGsa/rsagg10958.pdf)
**Declarations:** 3  
- structure HistoricalRule70PercentageAmendment (L1755)
- def gnR21641987Rule70Subrule10 (L1763)
- theorem gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i (L1770)
### lean/RuleSpecificModels.lean — Rule 2 — sittings, term boundaries and recess
**Rule/source references:** [GN R.1343/2019, GG 42773, 18 October 2019, Rule 2(1)–(5), pp. 30–31; commencement date 22 November 2019 per consolidated amendment annotation](https://www.justice.gov.za/legislation/notices/2019/20191018-gg42773rg10994gon1343-RulesBoard-HC.pdf)
**Declarations:** 31  
- structure Rule2CourtSittings (L23483)
- def ValidRule2CourtSittings (L23510)
- theorem rule2_terms_notice_requires_publication_and_posting (L23535)
- theorem rule2_non_court_start_moves_to_next_court_day (L23543)
- theorem rule2_non_court_end_moves_to_preceding_court_day (L23551)
- theorem rule2_recess_preserves_minimum_judicial_availability (L23559)
- theorem rule2_other_time_direction_requires_threshold (L23571)
- theorem rule2_other_place_direction_requires_threshold_and_statutory_route (L23579)
- def Rule2MayDirectAtOtherTime (L23593)
- def Rule2MayDirectAtOtherTimeDuringRecess (L23598)
- def Rule2MayDirectAtOtherPlace (L23602)
- theorem rule2_other_time_threshold_confers_discretionary_power (L23608)
- theorem rule2_directed_business_requires_sitting_and_discharge (L23613)
- theorem rule2_recess_is_within_alternative_time_discretion (L23622)
- theorem rule2_other_place_threshold_and_statutory_route_confers_discretionary_power (L23629)
- def rule2AllConditionsWitness (L23639)
- theorem rule2_all_conditions_positive_witness_is_valid (L23663)
- def rule2AdjustedTermBoundaryWitness (L23669)
- theorem rule2_adjusted_non_court_term_boundaries_are_valid (L23676)
- def rule2StartWithoutForwardAdjustmentWitness (L23680)
- theorem rule2_rejects_non_court_start_without_forward_adjustment (L23684)
- def rule2EndWithoutBackwardAdjustmentWitness (L23689)
- theorem rule2_rejects_non_court_end_without_backward_adjustment (L23693)
- def rule2RecessWithoutJudgeAvailabilityWitness (L23698)
- theorem rule2_rejects_recess_without_available_judge (L23702)
- def rule2OtherTimeWithoutThresholdWitness (L23707)
- theorem rule2_rejects_other_time_direction_without_threshold (L23711)
- def rule2OtherPlaceWithoutSection6_7Witness (L23716)
- theorem rule2_rejects_other_place_direction_without_section6_7_route (L23720)
- def rule2NonRecessIntervalWitness (L23725)
- theorem rule2_rejects_inter_term_interval_not_treated_as_recess (L23729)
**Proof boundary:** the model captures the 2019 substituted Rule 2 text, not the full pre-2019 amendment chain. Court-day computation is delegated to Rule 1 and the public-holiday calendar. The declarations prove only the encoded implications and permissions.
### lean/RuleSpecificModels.lean — Rule 3 — registrar office hours
**Rule/source references:** [Rule 3, Uniform Rules of Court, source transcription lines 391–400](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L391-L400); amendment annotation identifies GN R.2410/1991, G. 13558, effective 1 November 1991.
**Declarations:** 16  
- inductive Rule3DayKind (L6485)
- inductive Rule3Transaction (L6492)
- structure Rule3RegistryAccess (L6499)
- def Rule3OrdinaryOfficeHours (L6506)
- def Rule3RestrictedFilingHours (L6510)
- def Rule3IsRestrictedTransaction (L6514)
- def Rule3OrdinarilyOpen (L6517)
- def Rule3MayAcceptAtAnyTime (L6524)
- def Rule3MustAcceptByJudicialDirection (L6527)
- def Rule3PermittedAccess (L6530)
- theorem rule3_saturday_is_not_ordinary_office_day (L6533)
- theorem rule3_sunday_is_not_ordinary_office_day (L6538)
- theorem rule3_public_holiday_is_not_ordinary_office_day (L6543)
- theorem rule3_process_filing_closes_at_15h (L6548)
- theorem rule3_judicial_direction_requires_acceptance (L6559)
- theorem rule3_exceptional_circumstances_allow_out_of_hours_access (L6564)
**Proof boundary:** represents ordinary weekday opening intervals and the two statutory exceptions. The source text does not settle whether a tender exactly at closing is included; the model uses exclusive closing boundaries. No primary Gazette image audit of the 1991 amendment is claimed.
### lean/RuleSpecificModels.lean — Rule 5 — edictal citation
**Rule/source references:** [Rule 5, Uniform Rules of Court, source transcription lines 766–791](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L766-L791).
**Declarations:** 12  
- structure Rule5InstitutingProcessLeave (L6571)
- def Rule5InstitutingServicePermitted (L6576)
- structure Rule5LeaveApplication (L6580)
- def Rule5ValidLeaveApplication (L6589)
- structure Rule5LeaveOrder (L6596)
- def Rule5ValidPublicationOrder (L6604)
- structure Rule5NonInstitutingDocumentRequest (L6610)
- def Rule5ValidNonInstitutingLeaveRoute (L6618)
- theorem rule5_instituting_process_outside_republic_requires_leave (L6625)
- theorem rule5_nonpersonal_service_requires_whereabouts_and_inquiries (L6634)
- theorem rule5_publication_requires_form1_approval_and_signature (L6641)
- theorem rule5_hearing_route_does_not_require_supporting_papers (L6649)
**Proof boundary:** models the leave requirement for instituting process served outside the Republic; material particulars for leave, including the additional whereabouts/inquiry requirements for non-personal service; publication-form requirements; and the alternative hearing route for other documents. The court's open-ended discretion over service method and directions is not reduced to a deterministic outcome.
### lean/RuleSpecificModels.lean — Rule 10A — validity challenges
**Rule/source references:** [Rule 10A, Uniform Rules of Court, source transcription lines 1192–1208](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1192-L1208).
**Declarations:** 4  
- structure Rule10AValidityChallenge (L6661)
- def Rule10ACompliantChallenge (L6669)
- theorem rule10a_law_validity_challenge_requires_responsible_executive (L6677)
- theorem rule10a_rules_board_challenge_requires_contemporaneous_notice_and_documents (L6683)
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
- inductive Rule4ServiceMethod (L6774)
- structure Rule4ServiceFacts (L6792)
- def Rule4ValidServiceMethod (L6813)
- theorem rule4_residence_service_requires_adult_in_charge (L6846)
- theorem rule4_employment_service_requires_adult_in_authority (L6853)
- theorem rule4_domicilium_left_only_when_no_person_present (L6860)
- theorem rule4_company_affixing_requires_no_willing_employee (L6867)
- theorem rule4_written_agent_requires_written_authority (L6874)
- theorem rule4_joint_representatives_each_must_be_served (L6881)
- structure Rule4InitiatingApplicationAttorneyService (L6891)
- def Rule4AttorneyOfRecordServicePermitted (L6896)
- inductive Rule4ListedForeignServiceCountry (L6902)
- structure Rule4ForeignServiceAuthority (L6917)
- def Rule4ForeignServiceAuthorityCompliant (L6933)
- structure Rule4ForeignServiceTransmission (L6949)
- def Rule4ForeignServiceTransmissionCompliant (L6958)
- structure Rule4ForeignServiceProof (L6968)
- def Rule4ForeignServiceProofCompliant (L6980)
- structure Rule4IncomingForeignServiceRequest (L6992)
- def Rule4IncomingForeignServiceRequestCompliant (L7007)
- structure Rule4ServiceProofFilingAndStateService (L7024)
- def Rule4ServiceProofFilingAndStateServiceCompliant (L7038)
- theorem rule4_foreign_service_requires_sworn_translation_and_certified_copy (L7052)
- theorem rule4_incoming_foreign_request_requires_two_process_copies (L7060)
- theorem rule4_state_service_follows_applicable_state_proceedings_law (L7067)
- theorem rule4_service_proof_filing_trigger_requires_registrar_filing (L7074)
- structure Rule4DomesticServiceReturnDetails (L7084)
- def Rule4DomesticServiceReturnDetailsCompliant (L7088)
- theorem rule4_specified_substituted_domestic_service_requires_detailed_return (L7101)
- inductive Rule4ServiceDocumentKind (L7116)
- inductive Rule4Day (L7123)
- structure Rule4ServiceTiming (L7128)
- def Rule4SundayServicePermitted (L7134)
- def Rule4TimingCompliant (L7139)
- theorem rule4_sunday_civil_process_requires_direction (L7143)
- theorem rule4_warrant_of_arrest_is_sunday_exception (L7154)
- structure Rule4ExplanationAndReturn (L7160)
- def Rule4ExplanationDutySatisfied (L7164)
- theorem rule4_service_requires_explanation_and_record (L7168)
- structure Rule4AlternativeDirections (L7174)
- def Rule4AlternativeDirectionValid (L7181)
- theorem rule4_unavailable_ordinary_service_requires_court_directions (L7188)
- inductive Rule4ServiceProof (L7194)
- structure Rule4ProofFacts (L7200)
- def Rule4ProofOfServiceValid (L7208)
- theorem rule4_sheriff_service_proved_by_return (L7216)
- theorem rule4_non_sheriff_service_requires_affidavit (L7223)
**Proof boundary:** models selected domestic service modes, recipient qualifications, domicilium absence, corporate/partnership routes, Sunday/time restrictions, explanation/return duties, alternative court directions and proof. Foreign service, State service, incoming requests, translation/transmission and full Gazette chain remain incomplete.
### lean/RuleSpecificModels.lean — Rule 17 — summons
**Rule/source references:** [Rule 17, Uniform Rules of Court, source transcription lines 1560–1633](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1560-L1633).
**Declarations:** 26
- inductive Rule17ClaimType (L7399)
- inductive Rule17SummonsForm (L7404)
- def Rule17RequiredSummonsForm (L7409)
- structure Rule17SummonsParticulars (L7414)
- def Rule17SummonsFormCompliant (L7420)
- theorem rule17_liquidated_demand_uses_form9 (L7426)
- theorem rule17_other_claim_uses_form10_with_particulars (L7434)
- structure Rule17SummonsAddressFacts (L7448)
- def Rule17SummonsAddressCompliant (L7463)
- structure Rule17SummonsPartyDetails (L7475)
- def ValidRule17SummonsPartyDetails (L7492)
- theorem rule17_defendant_representative_capacity_must_be_stated (L7508)
- theorem rule17_natural_person_plaintiff_gender_must_be_stated (L7514)
- structure Rule17ElectronicServiceElection (L7520)
- def Rule17ElectronicExchangePermitted (L7531)
- def Rule17CourtConsentNormativeForce (L7540)
- theorem rule17_court_consent_power_is_discretionary (L7542)
- theorem rule17_alternative_service_election_requires_specified_method (L7545)
- theorem rule17_court_ordered_alternative_exchange_requires_application_and_just_terms (L7551)
- inductive Rule17CombinedSummonsResponseKind (L7567)
- def rule17CombinedSummonsResponseDeadline (L7573)
- def rule17ExampleWeekday (L7583)
- def rule17ExampleCourtDayWindow (L7593)
- structure Rule17DefenceSequenceFacts (L7597)
- def Rule17DefenceSequenceCompliant (L7606)
- theorem rule17_combined_summons_response_is_due_within_twenty_court_days (L7614)
**Proof boundary:** captures Form 9/Form 10 selection, annexed material facts for non-liquidated claims, 25 km address, conditionally available contact channels, registrar issue/return and alternative service election/consent. Rule 17(1) now models the defendant's notice-of-intention-to-defend trigger and the combined-summons response alternatives, with a 20-court-day deadline computed using the Rule 1 court-day calendar engine; exact 20/21-court-day regression examples are included. Party identity particulars, full clause-level negative coverage, 25-km distance calculation and complete source/version proof remain open.
### lean/RuleSpecificModels.lean — Rule 18 — pleading
**Rule/source references:** [Rule 18, Uniform Rules of Court, source transcription lines 1634–1720](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1634-L1720).
**Declarations:** 14  
- structure Rule18PleadingFacts (L7641)
- def Rule18SignatureCompliant (L7688)
- def Rule18GeneralPleadingCompliant (L7700)
- def Rule18ContractParticularsCompliant (L7711)
- def Rule18DivorceParticularsCompliant (L7717)
- def Rule18DamagesParticularsCompliant (L7723)
- def Rule18ImpliedTermCircumstancesRequired (L7736)
- theorem rule18_implied_term_inference_circumstances_need_not_be_pleaded (L7738)
- def Rule18NonComplianceIsIrregularStep (L7742)
- theorem rule18_contract_reliance_requires_conclusion_particulars (L7748)
- theorem rule18_written_contract_requires_copy (L7757)
- theorem rule18_injury_claim_requires_injury_and_disability_particulars (L7764)
- theorem rule18_death_claim_requires_birth_dates (L7776)
- theorem rule18_noncompliance_entitles_opponent_to_rule30_route (L7782)
**Proof boundary:** captures signature, title, paragraphing, material-fact particularity, denials, field-separated contract nature/time/place/parties and written-copy requirement, divorce/damages/injury/death particulars, implied-term exception and Rule 30 consequence. Signature routes are mutually exclusive and regression-tested. Death-damages representation now requires the deceased's birth date and a proposition covering every claimant's birth date. Exhaustive Rule 18(12) coverage and full clause-level negative/boundary proof remain open.
### lean/RuleSpecificModels.lean — Rule 11 — consolidation
**Rule/source references:** [Rule 11, Uniform Rules of Court, source transcription lines 1209–1224](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1209-L1224).
**Declarations:** 17  
- structure Rule11ConsolidationApplication (L7893)
- def Rule11CourtMayDirectFurtherProcedure (L7906)
- def Rule11CourtMayGiveSingleJudgment (L7909)
- def Rule11FurtherProcedureDirectionValid (L7912)
- def Rule11SingleJudgmentValid (L7916)
- def Rule11FurtherProcedureNormativeForce (L7920)
- def Rule11SingleJudgmentNormativeForce (L7921)
- theorem rule11_further_procedure_power_is_discretionary (L7923)
- theorem rule11_single_judgment_power_is_discretionary (L7926)
- theorem rule11_further_procedure_direction_requires_consolidation (L7929)
- theorem rule11_single_judgment_requires_consolidation (L7935)
- def Rule11ValidConsolidation (L7941)
- theorem rule11_consolidation_requires_notice_and_party_application (L7949)
- theorem rule11_consolidated_actions_proceed_as_one (L7954)
- theorem rule11_missing_notice_precludes_valid_consolidation (L7965)
- theorem rule11_consolidation_order_requires_judicial_convenience (L7972)
- theorem rule11_no_consolidation_order_without_convenience (L7979)
**Proof boundary:** models separate actions, application by a party, notice to all interested parties, convenience, the consequence that consolidated actions proceed as one, and application of Rule 10 mutatis mutandis. The further-procedure and single-judgment powers are now represented as discretionary availability after consolidation; actual directions/judgments are separately constrained to follow a consolidation order. It does not imply that the court must make either further order. Complete procedural sequencing and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 14 — entity proceedings
**Rule/source references:** [Rule 14, Uniform Rules of Court, source transcription lines 1306–1405](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 24  
- inductive Rule14EntityKind (L8243)
- structure Rule14EntityProceedingFacts (L8249)
- def Rule14EntityMaySueOrBeSued (L8278)
- def Rule14PartnerParticularsCompliant (L8281)
- def Rule14PartnerNamingCompliant (L8288)
- def Rule14DeemedPartyCompliant (L8293)
- def Rule14StatusDisputeRoute (L8296)
- def Rule14AssociationParticularsCompliant (L8299)
- def Rule14PartnerExecutionSequence (L8305)
- def Rule14DissolutionContinuation (L8310)
- theorem rule14_partner_particulars_due_within_ten_days (L8315)
- theorem rule14_execution_reaches_private_partner_assets_only_after_entity_assets (L8323)
- theorem rule14_dissolution_does_not_terminate_proceedings (L8331)
- def rule20DeclarationFixture (L8407)
- inductive Rule21Party (L8544)
- inductive Rule21WastedCostsBasis (L8549)
- inductive Rule21CourtRemedy (L8554)
- def Rule21ProcedureCompliant (L8688)
- def rule21FurtherParticularsFixture (L8804)
- def Rule22DetailedPleaResponsesCompliant (L9470)
- structure Rule22PleaAuditEvidence (L9474)
- def Rule22PleaEvidenceComplete (L9479)
- def Rule22DetailedPleaAuditComplete (L9486)
- def rule22PleaAuditEvidenceFixture (L9561)
**Proof boundary:** models own-name proceedings, selected partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution ordering, status dispute and dissolution continuation. Definitions, estoppel, member/agent liability and reciprocal defendant routes remain open.
### lean/RuleSpecificModels.lean — Rules 20–25 — declaration, particulars, plea, exception and reconvention
**Rule/source references:** [Rules 20–25, Uniform Rules of Court, source transcription lines 1784–1969](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1784-L1969).
**Declarations:** 166
- def rule20DeclarationDeadlineSpecification (L8343)
- def Rule20DeclarationDateTimely (L8347)
- structure Rule20DeclarationDuty (L8355)
- def Rule20DeclarationRequired (L8369)
- def Rule20DeclarationCompliant (L8374)
- theorem rule20_declaration_due_within_fifteen_days (L8382)
- theorem rule20_combined_summons_excludes_declaration_duty (L8389)
- theorem rule20_declaration_must_state_claim_nature_legal_conclusions_and_relief (L8396)
- def rule21RequestLeadTimeSpecification (L8524)
- def rule21ReplyDeadlineSpecification (L8527)
- def Rule21RequestDateTimely (L8530)
- def Rule21ReplyDateTimely (L8537)
- structure Rule21FurtherParticulars (L8560)
- def Rule21RequestPermitted (L8588)
- def Rule21SignatureRouteCompliant (L8593)
- def Rule21SignatureCompliant (L8599)
- def Rule21ReplyCompliant (L8607)
- def Rule21CourtApplicationAvailable (L8612)
- def Rule21CourtOrderCompliant (L8615)
- def Rule21CourtOrderNormativeForce (L8619)
- theorem rule21_court_remedy_is_discretionary (L8621)
- theorem rule21_further_particulars_are_limited_to_strict_trial_necessity (L8624)
- theorem rule21_reply_due_within_ten_days (L8631)
- theorem rule21_court_order_requires_failure_and_application (L8640)
- def Rule21CostsReviewCompliant (L8666)
- def Rule21WastedCostsOrderCompliant (L8677)
- def Rule21WastedCostsNormativeForce (L8697)
- theorem rule21_wasted_costs_power_is_discretionary (L8699)
- def rule22PleaDeadlineSpecification (L9173)
- def Rule22PleaDateTimely (L9177)
- structure Rule22PleaFacts (L9235)
- def Rule22PleaDue (L9264)
- def Rule22PleaContentCompliant (L9272)
- def Rule22NonComplianceIsIrregularStep (L9282)
- def Rule22ReconventionPostponement (L9285)
- def Rule22PostponementDefaultCompliant (L9289)
- def Rule22CourtOverrideCompliant (L9292)
- def Rule22NonExtinguishedPartJudgmentCompliant (L9295)
- def Rule22OtherOrderCompliant (L9300)
- def Rule22CourtOverrideNormativeForce (L9303)
- theorem rule22_court_override_power_is_discretionary (L9305)
- def Rule22UnansweredAllegationsDeemedAdmitted (L9310)
- def rule22PleaContentFixture (L9321)
- def Rule22Rule30ActionAvailable (L9439)
- inductive Rule22AllegationDisposition (L9448)
- structure Rule22AllegationResponse (L9456)
- def Rule22AllegationResponseCompliant (L9462)
- def Rule22AllegationDeemedAdmitted (L9467)
- def Rule22DetailedPleaContentCompliant (L9482)
- def Rule22DetailedNonComplianceIsIrregularStep (L9490)
- def Rule22DetailedRule30ActionAvailable (L9494)
- theorem rule22_detailed_irregular_plea_entitles_other_party_to_rule30_route (L9498)
- theorem rule22_detailed_allegation_response_is_compliant (L9511)
- theorem rule22_irregular_plea_entitles_other_party_to_rule30_route (L9641)
- theorem rule22_plea_requires_material_facts_and_responses (L9648)
- theorem rule22_default_postponement_follows_when_reconvention_would_extinguish_claim (L9661)
- theorem rule22_court_override_requires_interested_person_application (L9668)
- theorem rule22_non_extinguished_part_judgment_requires_no_other_defence (L9675)
- theorem rule22_other_order_requires_either_party_application (L9682)
- def Rule23WithinCourtDays (L9689)
- def Rule23PleadingWithinCourtDays (L9700)
- structure Rule23ExceptionOrStrikeOut (L9709)
- def Rule23ExceptionGround (L9748)
- def Rule23VaguenessNoticeCompliant (L9751)
- def Rule23ExceptionTimingCompliant (L9757)
- def Rule23ExceptionCompliant (L9764)
- def Rule6AffidavitDeliveryWithinDeadline (L9771)
- def Rule6DeadlineDateMeetsMinimum (L9780)
- def Rule6OppositionNoticeTimingCompliant (L9786)
- def Rule6QuestionOfLawNoticeTimingCompliant (L9800)
- def Rule6ReplyOrExpiryTriggerCompliant (L9817)
- def Rule6DateNotBeforeMinimum (L9848)
- def Rule6UnopposedRegistrarNoticeTimingCompliant (L9856)
- def Rule6OppositionNoticeTimely (L9901)
- def Rule6NoOppositionSetDownCompliant (L9907)
- inductive Rule6SetDownRoute2027 (L9932)
- structure Rule6SetDownSequence2027 (L9940)
- def Rule6OppositionDeadlineCompliant (L9969)
- def Rule6HearingDateCompliant (L9979)
- def Rule6OppositionNoticeCompliant (L9985)
- def Rule6SetDownTriggerDate (L9998)
- def Rule6AllocationApplicationWithinFiveDays (L10023)
- def rule6RespondentSetDownFallbackDate (L10037)
- def Rule6SetDownAllocationApplicationCompliant (L10041)
- def Rule6RegistrarAllocatedDateNoticeCompliant (L10054)
- def Rule6UnopposedRegistrarNoticeCompliant (L10073)
- def Rule6SetDownSequenceCompliant (L10082)
- def rule6SetDownSequenceBase2027 (L10150)
- def rule6NoAnsweringAffidavitSetDownFixture2027 (L10179)
- def rule6QuestionOfLawSetDownFixture2027 (L10182)
- def rule6AnsweringAndReplyingSetDownFixture2027 (L10191)
- def rule6AnsweringWithoutReplySetDownFixture2027 (L10201)
- def rule6UnopposedSetDownFixture2027 (L10208)
- def rule6RespondentFallbackSetDownFixture2027 (L10225)
- def Rule23StrikeOutCompliant (L10417)
- def Rule23PleadingOverNotRequired (L10437)
- theorem rule23_vague_exception_requires_prior_opportunity (L10440)
- theorem rule23_exception_setdown_requires_fifteen_day_window (L10448)
- theorem rule23_strike_out_requires_application (L10454)
- theorem rule23_strike_out_requires_prejudice (L10459)
- theorem rule23_no_pleading_over_after_exception_or_strikeout (L10466)
- def Rule23StrikeOutNormativeForce (L10473)
- theorem rule23_strike_out_power_is_discretionary (L10475)
- def rule23ExceptionFixture (L10478)
- def rule23StrikeOutFixture (L10517)
- def rule23UnopposedStrikeOutAcceptanceFixture (L10523)
- def rule23LateOppositionNoticeFixture (L10530)
- def rule23NoAnsweringAffidavitTriggerFixture (L10606)
- def rule23NoReplyingAffidavitTriggerFixture (L10615)
- def rule23QuestionOfLawNoticeTriggerFixture (L10680)
- inductive Rule24JoinderMode (L10983)
- def Rule24JoinderLeaveNormativeForce (L10990)
- theorem rule24_joining_other_persons_leave_is_discretionary (L10992)
- structure Rule24ReconventionClaim (L10995)
- def Rule24DeliveryPermitted (L11015)
- def Rule24DocumentFormatCompliant (L11021)
- def Rule24TitleCompliant (L11024)
- def Rule24ReconventionCompliant (L11030)
- def rule24ReconventionFixture (L11040)
- def Rule24NonComplianceIsIrregularStep (L11179)
- def Rule24Rule30ActionAvailable (L11182)
- theorem rule24_later_delivery_after_refusal_requires_court_permission (L11185)
- theorem rule24_reconvention_requires_rules18_and20_particulars (L11196)
- theorem rule24_document_must_be_separate_or_clearly_headed (L11201)
- theorem rule24_joining_other_persons_requires_leave (L11207)
- theorem rule24_joining_other_persons_requires_entitlement_and_terms (L11214)
- theorem rule24_joining_other_persons_requires_additional_title_unless_rule18_proviso (L11223)
- theorem rule24_irregular_claim_entitles_other_party_to_rule30_route (L11232)
- def Rule25WithinCourtDays (L11239)
- structure Rule25ReplicationSequence (L11248)
- def Rule25InitialResponseCompliant (L11274)
- def Rule25FurtherPleadingCompliant (L11283)
- def Rule25BareJoinderNeedsNoReplication (L11293)
- def Rule25IssueJoinedAndPleadingsClosed (L11298)
- def Rule25ReplicationJoinderOfIssueCompliant (L11302)
- structure Rule25MaterialAllegationTreatment (L11310)
- def Rule25DetailedJoinderOfIssueCompliant (L11314)
- def Rule25DetailedReplicationJoinderCompliant (L11324)
- theorem rule25_joinder_of_issue_requires_each_unaddressed_allegation_to_be_denied (L11332)
- theorem rule25_bare_joinder_does_not_require_replication (L11359)
- theorem rule25_replication_or_plea_in_reconvention_due_within_fifteen_days (L11367)
- theorem rule25_further_pleadings_require_customary_designation (L11375)
- theorem rule25_joinder_of_issue_operates_as_denial_of_unaddressed_material_facts (L11382)
- def rule25ReplicationFixture (L11389)
- def rule25BareJoinderFixture (L11447)
- theorem rule20_declaration_clock_requires_receipt_of_notice (L11549)
- structure Rule21TrialCostReview (L11554)
- def Rule21TrialCostReviewCompliant (L11562)
- def Rule21WastedCostsOrderNormativeForce (L11568)
- theorem rule21_trial_court_must_disallow_unnecessary_particulars_costs (L11570)
- theorem rule21_wasted_costs_order_is_discretionary (L11579)
- structure Rule22ReconventionJudgmentDiscretion (L11582)
- def Rule22PostponementApplies (L11591)
- def Rule22NonExtinguishedJudgmentPermitted (L11595)
- def Rule22NonExtinguishedJudgmentNormativeForce (L11600)
- theorem rule22_requested_postponement_operates_unless_court_orders_otherwise (L11602)
- theorem rule22_non_extinguished_part_judgment_is_discretionary (L11608)
- structure Rule23PleadingOverEffect (L11611)
- def Rule23NoPleadingOverRequired (L11618)
- theorem rule23_exception_or_strike_out_needs_no_pleading_over (L11623)
- structure Rule24AdditionalTitle (L11630)
- def Rule24AdditionalTitleCompliant (L11636)
- theorem rule24_joined_persons_require_corresponding_title_through_later_pleadings (L11642)
- structure Rule25JoinderOfIssueEffect (L11650)
- def Rule25JoinderOfIssueCompliant (L11656)
- theorem rule25_general_joinder_of_issue_operates_as_denial (L11661)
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
**Declarations:** 103  
- def rule28UnopposedAmendmentExpiryFromNotice (L2884)
- def Rule26FiveCourtDaysElapsed (L11674)
- structure Rule26BarFacts (L11747)
- def Rule26AutomaticBar (L11759)
- theorem rule26_agreed_further_period_bar_requires_expiry_and_late_delivery (L11771)
- theorem rule26_replication_or_subsequent_pleading_is_ipso_facto_barred (L11823)
- theorem rule26_other_pleading_requires_notice_before_bar (L11831)
- inductive Rule26OtherPleadingDeadlineKind (L11978)
- def Rule26PleadingDeadlineExceeded (L11986)
- def Rule8PrincipalCasePleaDeliveryWithinTenDays (L11998)
- def Rule8PrincipalCasePleaDeadlineExpired (L12008)
- structure Rule8PrincipalCasePleaDateSequence (L12015)
- def Rule8PrincipalCasePleaDefault (L12027)
- def ValidRule8PrincipalCasePleaDateSequence (L12037)
- def Rule26OtherPleadingDeadlineElapsed (L12130)
- structure Rule26OtherPleadingBarSequence (L12157)
- def Rule26OtherPleadingBarFacts (L12169)
- def Rule26OtherPleadingAutomaticBar (L12186)
- theorem rule26_other_pleading_clock_bar_requires_expiry_notice_and_late_delivery (L12190)
- def rule26Rule20OtherPleadingFixture (L12205)
- def rule26Rule8CourtOrderedPleaFixture (L12217)
- def rule26Rule22OtherPleadingFixture (L12225)
- def rule26Rule23AfterReplyFixture (L12231)
- def rule26Rule23AfterReplyDueFixture (L12237)
- structure Rule27ExtensionApplication (L12321)
- def Rule27TimeReliefPermitted (L12336)
- theorem rule27_party_agreement_excludes_rule27_one_court_route (L12340)
- def Rule27TimeReliefOrderCompliant (L12346)
- theorem rule27_court_extension_order_requires_notice_and_good_cause (L12349)
- def Rule27TimeReliefNormativeForce (L12357)
- theorem rule27_court_time_relief_power_is_discretionary (L12359)
- def Rule27LateExtensionPermitted (L12362)
- def Rule27ExpiryConsequencesAdjustmentAvailable (L12365)
- def Rule27ExpiryConsequencesAdjustmentCompliant (L12369)
- def Rule27ExpiryConsequencesAdjustmentNormativeForce (L12374)
- theorem rule27_expiry_consequence_adjustment_is_discretionary (L12376)
- def Rule27CondonationPermitted (L12379)
- def Rule27CondonationOrderCompliant (L12382)
- def Rule27CondonationNormativeForce (L12385)
- theorem rule27_condonation_power_is_discretionary (L12387)
- def Rule27RuleNisiRevivalPermitted (L12390)
- def Rule27RuleNisiRevivalOrderCompliant (L12393)
- def Rule27RuleNisiRevivalNormativeForce (L12397)
- theorem rule27_rule_nisi_revival_power_is_discretionary (L12399)
- theorem rule27_condonation_requires_good_cause (L12402)
- theorem rule27_no_reservice_direction_requires_revival (L12409)
- theorem rule27_expiry_adjustment_requires_late_extension_order (L12416)
- theorem rule27_expiry_recall_requires_extension_order (L12423)
- theorem rule27_extension_or_abridgement_requires_notice_and_good_cause (L12430)
- theorem rule27_extension_may_be_granted_after_expiry_on_good_cause (L12435)
- def Rule28WithinExpiry (L12614)
- structure Rule28AmendmentProcedure (L12620)
- def Rule28NoticeCompliant (L12698)
- def Rule28ObjectionCompliant (L12703)
- def Rule28ValidObjectionDelivered (L12711)
- def Rule28NoObjectionAsContemplated (L12716)
- def Rule28ObjectionPeriodExpired (L12719)
- def Rule28ConsentDeemed (L12724)
- def Rule28UnopposedAmendmentPermitted (L12728)
- theorem rule28_no_valid_objection_after_expiry_deems_consent (L12734)
- theorem rule28_no_written_objection_after_expiry_deems_consent (L12740)
- theorem rule28_unexpired_objection_period_does_not_deem_consent (L12749)
- def Rule28CourtAuthorisedAmendmentCompliant (L12757)
- def Rule28AmendedPagesDeliveryCompliant (L12764)
- def Rule28SwornStatementAmendmentCompliant (L12770)
- def Rule28ConsequentialAdjustmentCompliant (L12774)
- def Rule28Rule23AndRule30RoutesPreserved (L12781)
- def Rule28CostsLiabilityCompliant (L12785)
- def Rule28GeneralLeaveCompliant (L12789)
- theorem rule28_sworn_statement_amendment_requires_court_leave (L12793)
- theorem rule28_objection_application_must_be_lodged_within_ten_days (L12801)
- def Rule28GeneralLeaveNormativeForce (L12811)
- theorem rule28_general_leave_power_is_discretionary (L12813)
- theorem rule28_costs_fall_on_notifying_party_unless_court_directs_otherwise (L12816)
- theorem rule28_court_costs_override_requires_compliance_with_direction (L12823)
- theorem rule28_affected_party_retains_rule23_and_rule30_routes (L12830)
- theorem rule28_notice_requires_particulars_and_ten_day_objection_period (L12837)
- theorem rule28_no_objection_allows_unopposed_amendment_within_ten_days (L12844)
- theorem rule28_effected_amendment_requires_delivery_of_each_relevant_page (L12853)
- def Rule29TrialNoticeDateTimely (L13014)
- structure Rule29PleadingsClosureFacts (L13020)
- def Rule29PleadingsClosed (L13053)
- def Rule29TrialNoticeCompliant (L13061)
- def Rule29WrittenAgreementClosureCompliant (L13126)
- theorem rule29_joinder_without_new_matter_and_without_further_pleading_closes_pleadings (L13235)
- theorem rule29_expired_unfiled_replication_or_subsequent_pleading_closes_pleadings (L13243)
- theorem rule29_filed_written_agreement_closes_pleadings (L13250)
- theorem rule29_disagreement_application_and_court_order_close_pleadings (L13257)
- theorem rule29_registrar_must_inform_all_parties_of_allocated_trial_dates (L13265)
- theorem rule29_trial_notice_must_be_delivered_to_all_parties_within_ten_days (L13272)
- theorem rule29_written_closure_agreement_must_be_filed (L13280)
- theorem rule29_trial_setdown_notice_due_within_ten_days (L13286)
- def rule29PleadingsOpenFixture (L13304)
- structure Rule30IrregularProceedingRemedy (L13381)
- def Rule30ApplicationAdmissible (L13398)
- def Rule30CourtRemedy (L13406)
- def Rule30FurtherStepProhibited (L13413)
- theorem rule30_irregular_step_application_requires_no_knowing_step_and_notice_sequence (L13419)
- theorem rule30_application_requires_step_taken_by_another_party (L13424)
- theorem rule30_set_aside_requires_hearing_finding_and_defined_scope (L13430)
- theorem rule30_other_order_requires_hearing_and_finding (L13438)
- theorem rule30_only_extension_application_may_be_taken_before_order_compliance (L13445)
- def rule30RemedyFixture (L13457)
**Proof boundary:** models automatic bar for replication/subsequent pleadings and the five-court-day notice route with the 16 December–15 January exclusion integrated into the calendar count; Rule 27 extension/abridgement after expiry, good cause, discretionary consequence adjustment, condonation and rule nisi revival; Rule 28 amendment notice, objection and unopposed/court-authorised routes; Rule 29 pleadings closure and trial notice; and Rule 30 irregular-step gateways and remedies. Remaining work: integrate the same seasonal calendar into every affected pleading deadline, expand Rule 27 order/terms and all court discretion, and add field-level negative/countermodel evidence.

### lean/RuleSpecificModels.lean — Rules 31–34 — confession/default, summary judgment, special cases and settlement offers
**Rule/source references:** [Rules 31–34, Uniform Rules of Court, source transcription lines 2130–2455](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2130-L2455)
**Declarations:** 38  
- structure Rule31ConfessionFacts (L13599)
- def Rule31ConfessionPermitted (L13608)
- def Rule31ConfessionJudgmentApplication (L13614)
- theorem rule31_confession_requires_actual_confession_personal_signature_and_independent_verification (L13619)
- structure Rule31DefaultJudgmentFacts (L13627)
- def Rule31NonLiquidatedDefaultRoute (L13640)
- def Rule31DefaultHearingNoticeCompliant (L13646)
- def Rule31RescissionWithinTwentyDays (L13650)
- theorem rule31_nonliquidated_default_requires_default_and_setdown (L13654)
- theorem rule31_default_rescission_window_is_twenty_days (L13660)
- structure Rule31BarredDeclarationFacts (L13665)
- def Rule31BarredDeclarationRoute (L13672)
- theorem rule31_barred_declaration_allows_setdown_and_absolution_or_evidence_based_judgment (L13678)
- structure Rule31RegistrarDefaultJudgment (L13686)
- def Rule31RegistrarRouteCompliant (L13700)
- def Rule31RegistrarReconsiderationCompliant (L13709)
- structure Rule31PaidJudgmentRescission (L13715)
- def Rule31PaidRescissionCompliant (L13725)
- theorem rule31_paid_rescission_requires_debt_interest_and_costs (L13732)
- inductive Rule32EligibleClaim (L13740)
- structure Rule32SummaryJudgmentApplication (L13747)
- def Rule32ApplicationCompliant (L13761)
- structure Rule32DefenceToSummaryJudgment (L13773)
- def Rule32DefenceEstablished (L13784)
- theorem rule32_summary_judgment_requires_prior_plea_and_timely_affidavit (L13794)
- structure Rule33SpecialCase (L13809)
- def Rule33SpecialCaseCompliant (L13825)
- structure Rule33SeparateQuestion (L13837)
- def Rule33SeparateQuestionPermitted (L13851)
- theorem rule33_special_case_requires_agreed_facts_and_questions_of_law (L13925)
- structure Rule34OfferOrTender (L13933)
- def Rule34OfferValid (L13955)
- def Rule34AcceptanceTimelyOrAuthorised (L13965)
- def Rule34DefaultEnforcementAvailable (L13970)
- def Rule34WithoutPrejudiceConfidentiality (L13975)
- def Rule34CostsReconsiderationWindow (L13979)
- theorem rule34_offer_acceptance_period_is_fifteen_days (L13983)
- theorem rule34_default_enforcement_requires_five_day_notice (L13993)
**Proof boundary:** models confession signatures/exclusions, non-liquidated default routes and rescission, registrar default judgment/reconsideration, paid-judgment rescission, eligible summary-judgment claims and affidavit/security defences, agreed special cases/separate questions, and settlement offers/tenders, acceptance, default enforcement and without-prejudice confidentiality. Full registrar discretion, all rescission routes, partial summary-judgment orders, Rule 34 costs/address particulars and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 34A — interim payments
**Rule/source references:** [Rule 34A, Uniform Rules of Court, source transcription lines 2510–2580](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2510-L2580)
**Declarations:** 8  
- structure Rule34AInterimPaymentFacts (L14124)
- def Rule34AApplicationPermitted (L14151)
- def Rule34AApplicationEvidenceCompliant (L14158)
- def Rule34AInterimPaymentOrderPermitted (L14162)
- def Rule34AConfidentialityAndWithdrawal (L14188)
- def Rule34AFinalAdjustmentPermitted (L14196)
- theorem rule34a_application_requires_expiry_of_notice_to_defend_period (L14199)
- theorem rule34a_order_requires_liability_admission_or_judgment_and_means (L14229)
**Proof boundary:** captures eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit/documentary proof, liability-admission or judgment threshold, means/insurance requirement, payment confidentiality, withdrawal consent and adjustment powers. The model does not yet encode every remedial order, interim-payment calculation or interaction with Rule 6 motion procedure.
### lean/RuleSpecificModels.lean — Rule 38 — procuring evidence for trial
**Rule/source references:** [Rule 38, Uniform Rules of Court, source transcription lines 3257–3439](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3257-L3439).
**Declarations:** 13  
- structure Rule38WitnessSubpoena (L14746)
- def Rule38WitnessSubpoenaCompliant (L14769)
- def Rule38DocumentProductionCompliant (L14774)
- def Rule38ThingProductionCompliant (L14786)
- structure Rule38AffidavitEvidence (L14799)
- def Rule38AffidavitEvidencePermitted (L14807)
- structure Rule38CommissionEvidence (L14812)
- def Rule38CommissionOrderPermitted (L14833)
- def Rule38CommissionRecordCompliant (L14844)
- structure Rule38AudiovisualEvidence (L14852)
- def Rule38AudiovisualOrderCompliant (L14863)
- theorem rule38_subpoena_may_name_no_more_than_four_witnesses (L14876)
- theorem rule38_affidavit_evidence_yielded_to_reasonable_cross_examination (L14883)
**Proof boundary:** captures Form 16 witness subpoenas, four-person limit, sheriff service, Form 16A production, ten-day production/whereabouts, five-day party notification, privilege routes, oral/affidavit evidence cross-examination restriction, commissions and audiovisual-link requirements. All procedural conditions for commission records and evidence handling remain partial.
### lean/RuleSpecificModels.lean — Rule 40 — legal assistance to indigent litigants
**Rule/source references:** [Rule 40, Uniform Rules of Court, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
**Declarations:** 16  
- structure Rule40IndigentApplication (L14909)
- def Rule40ApplicationEligible (L14939)
- def Rule40RegistrarReferralCompliant (L14943)
- theorem rule40_registrar_refers_eligible_indigent_applicant (L14948)
- def Rule40ContinuationApplicationCompliant (L14956)
- def Rule40FinancialQualificationCompliant (L14961)
- def Rule40PractitionerAppointmentCompliant (L14966)
- def Rule40FreeProcessAndControl (L14975)
- theorem rule40_indigent_status_requires_natural_person_and_no_legal_aid (L14982)
- theorem rule40_continuation_requires_changed_circumstances_and_notice (L14987)
- structure Rule40OpponentChallenge (L14994)
- def Rule40OpponentChallengeCompliant (L15002)
- theorem rule40_opponent_remedy_requires_application_on_notice (L15008)
- structure Rule40CostsDistribution (L15017)
- def Rule40CostsDistributionCompliant (L15025)
- theorem rule40_costs_distribution_prioritises_sheriff_then_taxed_practitioner_fees (L15033)
**Proof boundary:** captures natural-person/no-legal-aid eligibility, registrar referral on application and eligibility, continuing-application changed-circumstance and notice route, financial affidavit/property threshold, practitioner means/merits inquiry, gratuitous representation, certificate of probabilis causa, free process, indigent-document heading, roster/rotation and judge-leave control. Opponent remedies are explicitly represented as an on-notice challenge with a discretionary court outcome; costs distribution captures optional inclusion of fees/disbursements, sheriff-first priority, taxed practitioner fees next and pro-rata allocation where necessary. Detailed adversarial conditions, remaining costs edge cases and complete source/version review remain open.
### lean/RuleSpecificModels.lean — Rule 41 — withdrawal, abandonment and settlement
**Rule/source references:** [Rule 41, Uniform Rules of Court, source transcription lines 3660–3694](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3660-L3694).
**Declarations:** 14
- structure Rule41WithdrawalFacts (L15046)
- def Rule41WithdrawalPermitted (L15058)
- def Rule41WithdrawalCostsEffect (L15063)
- structure Rule41AbandonmentFacts (L15070)
- def Rule41AbandonmentCompliant (L15082)
- structure Rule41SettlementPerformance (L15093)
- def Rule41SettlementNotificationDuty (L15104)
- def Rule41SettlementJudgmentApplication (L15108)
- structure Rule41SettlementNoticeTimeline (L15119)
- def rule41SettlementNoticeDeadlineSpecification (L15124)
- def rule41SettlementNoticeEarliestHearingDate (L15128)
- def Rule41SettlementNoticeTimelineCompliant (L15133)
- theorem rule41_post_setdown_withdrawal_requires_consent_or_leave (L15172)
- theorem rule41_settlement_or_postponement_must_be_reported_to_registrar (L15183)
**Proof boundary:** models withdrawal before/after set-down, consent/leave, notice, costs consent/application, abandonment and written settlement enforcement on five days' notice. Postponement and discontinuance edge cases remain incomplete.
### lean/RuleSpecificModels.lean — Rules 42–44 — rescission, matrimonial interim relief and divorce actions
**Rule/source references:** [Rules 42–44, Uniform Rules of Court, source transcription lines 3835–3927](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3835-L3927).
**Declarations:** 34  
- structure Rule42RescissionVariation (L15298)
- def Rule42GroundForRelief (L15309)
- def Rule42ApplicationAndNoticeCompliant (L15318)
- theorem rule42_ambiguous_order_variation_limited_to_error (L15324)
- theorem rule42_party_application_requires_notice_to_affected_interests (L15330)
- theorem rule42_mero_motu_order_still_requires_notice_of_proposed_order (L15336)
- theorem rule42_mero_motu_route_does_not_require_party_application_notice (L15341)
- structure Rule43MatrimonialInterimRelief (L15436)
- def Rule43ReliefWithinScope (L15469)
- def Rule43ApplicationCompliant (L15475)
- def Rule43RespondentReplyCompliant (L15485)
- def Rule43DefaultBar (L15489)
- def Rule43HearingCompliant (L15492)
- structure Rule43RespondentReplyTimeline (L15505)
- def Rule43RespondentReplyTimelineCompliant (L15509)
- structure Rule43HearingNoticeTimeline (L15514)
- def Rule43HearingNoticeTimelineCompliant (L15522)
- def Rule43CourtDiscretionAvailable (L15581)
- def Rule43VariationPermitted (L15587)
- theorem rule43_respondent_reply_due_within_ten_days (L15593)
- theorem rule43_material_change_allows_variation (L15598)
- theorem rule43_6_variation_requires_material_change_or_inadequate_contribution (L15606)
- structure Rule43DispositiveOrder (L15616)
- def Rule43DispositiveOrderCompliant (L15621)
- structure Rule43ServiceAddressDistances (L15645)
- def Rule43ServiceAddressDistancesCompliant (L15649)
- structure Rule44DivorceServiceAndContinuation (L15674)
- def Rule44ServiceCompliant (L15682)
- def Rule44ContinuationEligible (L15689)
- def Rule44PostponedUndefendedProceedingMayContinue (L15695)
- theorem rule44_continuation_requires_undefended_postponed_claim (L15699)
- theorem rule44_continuation_ineligible_if_defended_or_not_postponed (L15704)
- theorem rule44_evidence_already_given_does_not_bar_continuation (L15713)
- theorem rule44_divorce_process_requires_personal_service_or_leave (L15719)
**Proof boundary:** models Rule 42's three grounds, including the separate absence-of-affected-party condition in paragraph (a), conditional Rule 42(2) application notice and universal Rule 42(3) proposed-order notice; Rule 43 relief categories, Form 17 sworn application, service/address, 10-day reply, automatic bar, registrar/notice duties, discretionary evidence/disposition and variation powers, plus a distinct Rule 43(5) requirement that any non-dismissal order ensure a just and expeditious decision; and Rule 44 personal service, the undefended/postponed eligibility gate, permissive continuation before another court and non-disqualification of evidence already given. The separate `TrialAndRemedialModels.lean` Rule 44 entry is a service-only legacy subset. Detailed Rule 42 procedural remedies, Rule 43 further evidence/costs edges, Rule 44 service exceptions/full divorce procedure and full amendment/source proof remain open.
### lean/RuleSpecificModels.lean — Rule 46 — execution against immovable property
**Rule/source references:** [Rule 46, current transcription lines 4187–4490](../Uniform-Rules-of-Court.md#L4187-L4490); [GN R.5560/2024, GG 51627, official Gazette pp.22–23](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); [GN R.3397/2023, GG 48571, official Gazette](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf); clause crosswalk: [GN_R5560_2024_RULE46_RECONCILIATION.md](GN_R5560_2024_RULE46_RECONCILIATION.md).
**Declarations:** 31  
- structure Rule46ImmovableExecution (L16218)
- def rule46ImmovableExecutionDefault (L16293)
- def Rule46WritMayIssue (L16370)
- def Rule46WritContentCompliant (L16375)
- def Rule46PreferentSaleGate (L16391)
- def Rule46SaleNoticeAndTimingCompliant (L16408)
- theorem rule46_sale_before_forty_five_days_requires_magistrate_leave (L16425)
- theorem rule46_execution_auction_requires_consumer_protection_compliance (L16432)
- def Rule46ConditionsOfSaleCompliant (L16439)
- def Rule46ConditionsModificationRouteCompliant (L16452)
- def Rule46DistributionCompliant (L16460)
- theorem rule46_writ_requires_movable_return_or_special_executability (L16470)
- theorem rule46_conditions_of_sale_have_staged_deadlines (L16477)
- structure Rule46SheriffSaleAdministration (L16490)
- def Rule46SheriffSaleAdministrationCompliant (L16508)
- structure Rule46PurchaserDefaultAndEviction (L16525)
- def Rule46PurchaserDefaultCompliant (L16540)
- structure Rule46DistributionReview (L16555)
- def Rule46DistributionReviewCompliant (L16573)
- theorem rule46_locksmith_entry_requires_reasonable_failed_access_attempts (L16590)
- theorem rule46_distribution_payout_requires_final_plan_and_transfer_certificate (L16597)
- structure Rule46SheriffEntryForImprovements (L31640)
- def Rule46SheriffEntryCompliant (L31647)
- structure Rule46SaleVenueAuthority (L31687)
- def Rule46SaleVenueAuthorityCompliant (L31694)
- structure Rule46ConditionsAmendmentSubmission (L31724)
- def Rule46ConditionsAmendmentSubmissionCompliant (L31730)
- structure Rule46TransferEffect (L31757)
- def Rule46TransferEffectCompliant (L31764)
- structure Rule46PlanInspectionNotice (L31794)
- def Rule46PlanInspectionNoticeCompliant (L31803)
**Proof boundary:** models the writ gateway, identifiers, attachment/service, sheriff inspection/locksmith threshold, preferent-creditor/reserve-price gate, 45-day sale/special leave, sheriff notices, sale notice content/publication, CPA auction, Form 21 staged conditions, written further/amended conditions to sheriff at least 25 days before sale, conditions modification, sale venue/first-attaching sheriff/good-cause route subject to Rule 46(8)(d), purchaser default/loss report/eviction, transfer against payment and performance with sheriff acts legally effective as if owner, and distribution-plan preparation/notice/inspection at both sheriff and registrar offices with the written-concurrence alternative. Rule 46 remains partial pending full Rule 46A integration, unchanged subrules, detailed preference arithmetic, remaining sale and remedy exceptions, source-version proof and independent review.
### lean/RuleSpecificModels.lean — Rule 46A — residential immovable property
**Rule/source references:** [Rule 46A, current transcription lines 4491–4689](../Uniform-Rules-of-Court.md#L4491-L4689).
**Declarations:** 21  
- def Rule46AttachmentCompliant (L16380)
- structure Rule46AResidentialExecution (L16654)
- def rule46AResidentialExecutionDefault (L16734)
- def Rule46AApplicationCompliant (L16816)
- def Rule46APrimaryResidenceOrderPermitted (L16824)
- def Rule46ARespondentAndHearingCompliant (L16834)
- def Rule46ARespondentResponseCompliant (L16843)
- def Rule46AEvidenceCompliant (L16860)
- def Rule46AReservePriceAndAuctionReview (L16871)
- def Rule46ACondonationPermitted (L16891)
- def Rule46ACourtPowers (L16897)
- theorem rule46a_primary_residence_execution_requires_court_order_and_alternatives (L16909)
- theorem rule46a_unachieved_reserve_requires_sheriff_report_and_reconsideration (L16921)
- structure Rule46AApplicantNoticeContent (L31257)
- def Rule46AApplicantNoticeContentCompliant (L31267)
- structure Rule46AAdditionalServiceDirection (L31310)
- def Rule46AAdditionalServiceDirectionCompliant (L31316)
- structure Rule46AHighestBidSaleAfterReserveFailure (L31343)
- def Rule46AHighestBidSaleAfterReserveFailureCompliant (L31351)
- structure Rule46AConditionsOfSaleDirection (L31395)
- def Rule46AConditionsOfSaleDirectionCompliant (L31401)
**Proof boundary:** models primary-residence identification, alternative means and court-order-before-writ gate; Form 2A, affected-party notice and personal service/authorised alternative; notice content including hearing date, appearance and 10-day affidavit instructions, applicant/respondent address and email/postal/fax requirements; respondent opposition/submission alternatives and affidavit contents; set-down timing; supporting valuation/encumbrance documents and court-called documents; court powers and good-cause condonation; reserve-price factors, five-day sheriff report, mandatory reconsideration and conditional highest-bid sale; additional-party service direction and court-initiated/affected-party conditions-of-sale power. Rule 46A remains partial pending full clause-level adversarial tests, integration with Rule 46(5)(a) entities and execution-sale procedure, source-version proof and independent review.
### lean/RuleSpecificModels.lean — Rule 47 — security for costs
**Rule/source references:** [Rule 47, current transcription lines 4690–4710](../Uniform-Rules-of-Court.md#L4690-L4710); semantic correction: [RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md](RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md).
**Declarations:** 12  
- structure Rule47SecurityForCosts (L16939)
- def Rule47DemandCompliant (L16963)
- def Rule47CourtApplicationAvailable (L16971)
- def Rule47CourtDefaultRemedyAvailable (L16979)
- def Rule47SecurityFormCompliant (L16983)
- def Rule47RegistrarAmountDecisionFinal (L16988)
- def Rule47RegistrarIncreaseAvailable (L16995)
- theorem rule47_security_demand_requires_grounds_and_amount (L17001)
- theorem rule47_security_application_is_optional_not_an_automatic_stay (L17007)
- theorem rule47_default_remedy_is_discretionary_after_reasonable_time (L17016)
- theorem rule47_registrar_increase_requires_application_notice_and_insufficiency (L17023)
- def rule47SecurityDefault (L31840)
**Proof boundary:** models entitlement/desire and prompt demand notice with grounds and amount; final registrar amount determination where only the amount is contested; optional on-notice court application/stay route after contested liability or 10-day non-furnishing; discretionary default remedies only after a reasonable time; registrar-directed form/amount/manner unless court or parties direct otherwise; and increase on beneficiary application, notice and insufficiency with final decision. A reusable false-state fixture and positive/negative regression matrix now exercise each branch. Rule 47A remains a separate model for the legal-aid exemption. Entitlement categories, reasonable-time boundaries, costs consequences and complete source-version proof remain open.
### lean/RuleSpecificModels.lean — Rule 48 — review of taxation
**Rule/source references:** [Rule 48, current transcription lines 4723–4795](../Uniform-Rules-of-Court.md#L4723-L4795); [GN R.849/2000 substitution](RULE48_TAXATION_REVIEW_RECONCILIATION.md).
**Declarations:** 14  
- structure Rule48TaxationReview (L17032)
- def Rule48ReviewNoticeCompliant (L17073)
- def Rule48TaxingMasterCaseCompliant (L17085)
- def Rule48SubmissionsSequenceCompliant (L17093)
- theorem rule48_optional_submission_route_does_not_force_a_report (L17107)
- def Rule48FurtherInformationCompliant (L17115)
- def Rule48JudicialPowersAvailable (L17124)
- def Rule48CostsDiscretionAvailable (L17130)
- theorem rule48_review_notice_due_within_fifteen_days (L17134)
- theorem rule48_case_requires_r100_or_taxing_master_consent (L17139)
- theorem rule48_stated_case_records_any_finding_of_fact (L17145)
- theorem rule48_new_submission_grounds_are_limited_to_reviewed_items (L17151)
- theorem rule48_further_information_is_circulated_and_referred_forthwith (L17161)
- def rule48TaxationDefault (L31978)
**Proof boundary:** models the 15-day notice after allocatur and delivery to the taxing master, item-level notice contents and factual-challenge grounds, 20-day stated case supplied to each party and fact-finding record, R100 aggregate threshold/consent, optional 15/20/10-day submission/report sequence, new-ground scope, four judicial powers, further-information circulation and optional party submissions, and discretionary review costs. An integrated false-state fixture and positive/negative regression matrix exercises notice, R100, optional submissions, new-ground limits, further information and judicial/cost powers. Historical amendment verification, Rule 70 interaction, case-law and practitioner review remain open.
### lean/RuleSpecificModels.lean — Rule 45 — execution and attachment
**Rule/source references:** [Rule 45, current transcription lines 3928–4177](../Uniform-Rules-of-Court.md#L3928); [GN R.5560/2024, GG 51627, official Department of Justice Gazette PDF, English pp.19–22](https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf); clause crosswalk: [GN_R5560_2024_RULE45_RECONCILIATION.md](GN_R5560_2024_RULE45_RECONCILIATION.md).
**Declarations:** 61  
- structure Rule45ExecutionWrit (L17176)
- def Rule45WritIssueCompliant (L17206)
- def Rule45CostsDistributionCompliant (L17213)
- def Rule45MovableAttachmentCompliant (L17219)
- theorem rule45_nonpersonal_satisfaction_demand_requires_notice_or_unknown_whereabouts (L17236)
- def Rule45ThirdPartyClaimRetentionRequired (L17245)
- def Rule45SheriffReturnCompliant (L17249)
- structure Rule45MovableSale (L17252)
- def Rule45MovableSaleCompliant (L17268)
- theorem rule45_sale_requires_fifteen_day_notice_to_other_sheriffs (L17281)
- theorem rule45_perishable_sale_route_does_not_require_public_auction_or_cpa (L17288)
- structure Rule45IncorporealAttachment (L17310)
- def Rule45IncorporealAttachmentComplete (L17324)
- structure Rule45ThirdPartyInterestAttachment (L17333)
- def Rule45ThirdPartyInterestAttachmentComplete (L17340)
- def Rule45ThirdPartyInterestInspectionPower (L17348)
- theorem rule45_third_party_interest_attachment_requires_both_notices (L17353)
- structure Rule45GarnisheeAttachment (L17360)
- def Rule45GarnisheeAttachmentPermitted (L17389)
- def Rule45GarnisheeReceiptEffect (L17394)
- def Rule45GarnisheeDefaultNoticeRequired (L17398)
- def Rule45GarnisheeShowCauseAvailable (L17401)
- def Rule45GarnisheeUncontestedExecutionPower (L17406)
- def Rule45GarnisheePartDisputeRemedy (L17411)
- def Rule45GarnisheeNoAdmissionRemedy (L17415)
- def Rule45GarnisheeCostsWithinCourtDiscretion (L17419)
- def Rule45GarnisheeAlternativeDispositionPower (L17424)
- def Rule45GarnisheeSafeguards (L17429)
- def rule45GarnisheeDefault (L17435)
- theorem rule45_garnishee_attachment_requires_creditor_request_and_notice (L17464)
- theorem rule45_garnishee_default_requires_sheriff_notification (L17470)
- theorem rule45_garnishee_no_dispute_or_nonappearance_enables_execution_power (L17477)
- structure Rule45SecurityUndertaking (L17557)
- def Rule45SecurityUndertakingCompliant (L17566)
- structure Rule45CustodyAndStorage (L17573)
- def Rule45CustodyAndStorageCompliant (L17581)
- structure Rule45MovableDistribution (L17589)
- def Rule45MovableDistributionCompliant (L17607)
- def Rule45IncorporealInspectionPower (L17625)
- structure Rule45LienAttachment (L17629)
- def Rule45LienAttachmentComplete (L17636)
- theorem rule45_lien_attachment_requires_notice_to_debtor_and_lienholder (L17641)
- theorem rule45_distribution_requires_ten_day_notice_independent_of_writs (L17648)
- structure Rule45ThirdPartyRightsAndSheriffConduct (L17654)
- def Rule45ThirdPartyRightsCompliant (L17661)
- theorem rule45_surety_undertaking_requires_form19_and_sheriff_satisfaction (L17667)
- theorem rule45_writ_distribution_preserves_prior_hypothec (L17673)
- theorem rule45_sheriff_may_not_purchase_at_execution_sale (L17680)
- def rule45MovableDistributionDefault (L17871)
- structure Rule45UntaxedCostsException (L31058)
- def Rule45UntaxedCostsExceptionCompliant (L31066)
- structure Rule45GarnisheeDisproportionateCostChoice (L31102)
- def Rule45GarnisheeDisproportionateCostChoiceCompliant (L31110)
- structure Rule45IncorporealPriorApplication (L31144)
- def Rule45IncorporealAttachmentMayProceedWithoutPriorApplication (L31148)
- structure Rule45UndertakingProductionDuty (L31170)
- def Rule45UndertakingProductionCompliant (L31175)
- structure Rule45LienInspection (L31199)
- def Rule45LienInspectionPower (L31204)
- structure Rule45GarnisheeShowCauseRight (L31221)
- def Rule45GarnisheeShowCauseRightCompliant (L31226)
**Proof boundary:** models writ/costs alternatives and distribution exclusion, including the specified untaxed-cost exception; sheriff location, satisfaction demand, property-pointing/search sequence, inventory, third-party indemnity and personal-demand notice; sheriff return; Form 19 surety/custody and the conditional duty to produce property unless attachment is legally removed; ordinary/perishable sale split and inter-sheriff notices; incorporeal, pledged/leased/conditional-sale interest and lien attachment, including no-prior-application and warrant-exhibition inspection powers; garnishee attachment, receipt, default notification, creditor show-cause right, contested/uncontested remedies, court-cost discretion and disproportionate-cost comparison/alternative powers; distribution, prior hypothec, certificates, surplus/taxation, third-party real rights and sheriff non-purchase. Rule 45 remains partial: unchanged subrules, Rule 46/58 interactions, complete source-version proof, sale-timing tension and independent practitioner review remain open. Rule 45(12)(h)–(k) are marked repealed in the supplied text; no reconstruction.
### lean/RuleSpecificModels.lean — Rule 45A — suspension of orders
**Rule/source references:** [Rule 45A, current transcription lines 4178–4186](../Uniform-Rules-of-Court.md#L4178).
**Declarations:** 3  
- structure Rule45ASuspension (L18059)
- def Rule45ASuspensionPermitted (L18066)
- theorem rule45a_appeal_suspension_requires_section18_compliance (L18070)
**Proof boundary:** models court-ordered suspension on application, period deemed fit and the section 18 Superior Courts Act constraint where an appeal is involved. Complete discretionary and case-law boundaries remain open.
### lean/RuleSpecificModels.lean — Rule 1A — e-Justice operational scope
**Rule/source references:** [Rule 1A, GN R.6975/2025, effective 30 January 2026](https://www.gov.za/documents/notices/rules-regulating-conduct-proceedings-high-court-2025-30-jan-2026).
**Declarations:** 3  
- structure Rule1AEJusticeOperationalScope (L18120)
- def Rule1AEJusticeApplies (L18124)
- theorem rule1a_ejustice_applies_only_where_operational (L18127)
**Proof boundary:** Models that Rule 1A applies only where the e-Justice system has been operationally designated; it does not assert universal activation.
### lean/RuleSpecificModels.lean — Rule 30A — non-compliance with Rules and orders
**Rule/source references:** [Rule 30A, Uniform Rules of Court, source transcription lines 2114–2145](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L2114-L2145).
**Declarations:** 9  
- def rule30ADefaultNoticeDeadlineSpecification (L1923)
- def Rule30ATenCourtDaysElapsed (L1933)
- def Rule30ACourtOrderNormativeForce (L2006)
- theorem rule30A_court_order_is_discretionary (L2008)
- structure Rule30AComplianceNotice (L18134)
- def Rule30AQualifyingDefault (L18146)
- def Rule30ANoticeAndApplicationPermitted (L18151)
- def Rule30ACourtRemedies (L18157)
- theorem rule30a_application_requires_ten_day_notice_and_uncured_default (L18161)
**Proof boundary:** Models qualifying non-compliance, notice and the ten-day opportunity to cure before an application, with the court's remedial discretion.
### lean/RuleSpecificModels.lean — Rule 58 — clause-level interpleader model
**Rule/source references:** [Rule 58, source transcription lines 5648–5734](../Uniform-Rules-of-Court.md#L5648-L5734); [Rule 1 court-day definition, source transcription lines 310–357](../Uniform-Rules-of-Court.md#L310-L357)
**Declarations:** 11  
- structure Rule58Interpleader (L19571)
- def Rule58InterpleaderNoticePower (L19623)
- def Rule58ExecutionInterpleaderRolesCompliant (L19628)
- def Rule58SubjectMatterSecured (L19634)
- def Rule58NoticeAndAffidavitCompliant (L19647)
- def Rule58ClaimantServiceDetailsCompliant (L19660)
- def Rule58ClaimantDefaultRemedy (L19669)
- def Rule58CourtPowersAndStay (L19677)
- theorem rule58_claimant_particulars_minimum_period_is_fifteen_days (L19695)
- theorem rule58_execution_interpleader_treats_sheriff_as_applicant (L19704)
- def rule58InterpleaderFixture (L19712)
### lean/RuleSpecificModels.lean — Rules 59–61 — translators, translations and interpretation
**Rule/source references:** [Rules 59–61, supplied Uniform Rules transcription lines 5735–5810](../Uniform-Rules-of-Court.md#L5735-L5810).
**Declarations:** 22  
- structure Rule59SwornTranslatorAdmission (L18170)
- def Rule59AdmissionCompliant (L18192)
- theorem rule59_competency_requires_recent_certificate_or_other_proof (L18213)
- theorem rule59_cross_division_recognition_requires_scope_and_registrar_notification (L18223)
- def rule59ValidTranslatorFixture (L18325)
- structure Rule60DocumentTranslation (L18386)
- def Rule60SwornTranslationPrimaFacieEffect (L18401)
- def Rule60SwornTranslationRequired (L18407)
- def Rule60AlternativeTranslationPermitted (L18413)
- def Rule60TranslationCompliant (L18421)
- theorem rule60_nonofficial_document_requires_sworn_or_lawful_alternative (L18427)
- theorem rule60_alternative_admission_requires_exception_competence_and_correctness (L18436)
- structure Rule61InterpreterUse (L18565)
- def Rule61InterpreterRequired (L18579)
- def Rule61CompetenceInquiryPower (L18586)
- def Rule61CompetenceInquiryLawful (L18590)
- def Rule61InterpretationCostsCompliant (L18594)
- theorem rule61_reasonable_request_does_not_compel_inquiry (L18607)
- theorem rule61_inquiry_without_rule61_2_trigger_is_not_authorised (L18627)
- theorem rule61_interpreter_must_be_competent_and_sworn (L18637)
- theorem rule61_official_language_request_uses_party_cost_unless_court_orders_otherwise (L18644)
- theorem rule61_costs_are_not_triggered_without_interpreter_service (L18654)
**Proof boundary:** Models competency/enrolment and oath of sworn translators, sworn translation and the court's alternative route, and interpreter competence, oath and cost allocation.
### lean/RuleSpecificModels.lean — Rules 49–52 — pre-2026 civil and criminal appeal baseline
**Rule/source references:** [Rules 49–52, Uniform Rules of Court, source transcription lines 4796–5254](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4796-L5254).
**Declarations:** 27  
- structure Rule49CivilAppealLifecyclePre2026 (L18724)
- def Rule49Pre2026LeaveApplicationCompliant (L18752)
- def Rule49Pre2026AppealNoticeCompliant (L18758)
- def Rule49Pre2026CrossAppealCompliant (L18762)
- def Rule49Pre2026NoticeParticularsCompliant (L18765)
- def Rule49Pre2026SetDownAndLapseCompliant (L18768)
- def Rule49Pre2026RecordAndHearingCompliant (L18773)
- theorem rule49_pre2026_cross_appeal_has_ten_day_default_window (L18782)
- theorem rule49_pre2026_record_deadline_requires_late_record_safeguard_or_timely_filing (L18791)
- structure Rule49ACriminalFullCourtAppealPre2026 (L18798)
- def Rule49APre2026CriminalAppealCompliant (L18813)
- theorem rule49a_pre2026_criminal_appeal_requires_dpp_and_registrar_address_notice (L18824)
- structure Rule50MagistratesCivilAppealPre2026 (L18831)
- def Rule50Pre2026AppealProsecutionCompliant (L18850)
- def Rule50Pre2026SetDownCompliant (L18857)
- def Rule50Pre2026RecordCompliant (L18864)
- theorem rule50_pre2026_appeal_lapses_if_not_prosecuted_within_sixty_days (L18868)
- structure Rule51MagistratesCriminalAppealPre2026 (L18878)
- def Rule51Pre2026CriminalAppealSetDownCompliant (L18898)
- def Rule51Pre2026RecordResponsibilityCompliant (L18905)
- def Rule51Pre2026Section309CNoticeCompliant (L18911)
- theorem rule51_pre2026_section309c_notice_requires_ten_days_or_agreement (L18917)
- theorem rule51_pre2026_setdown_requires_judge_president_day_and_notice (L18928)
- theorem rule51_pre2026_record_responsibility_is_representation_sensitive (L18938)
- structure Rule52SupremeCourtAppealRecordPre2026 (L18947)
- def Rule52Pre2026RecordTransmissionCompliant (L18959)
- theorem rule52_pre2026_abbreviated_record_requires_appellant_and_state_agreement (L18969)
**Proof boundary:** This is explicitly a pre-2026 baseline and must not be used as the current procedure. It captures earlier appeal lifecycle, deadlines, record and heads requirements. The separate current-2026 group below supersedes its operative deadlines, record-copy counts, electronic filing and appeal routes where GN R.6975/2025 changed them.
### lean/RuleSpecificModels.lean — Rules 55–57A — circuit process and curatorship
**Rule/source references:** [Rules 55–57A, Uniform Rules of Court, source transcription lines 5387–5647](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5387-L5647).
**Declarations:** 29  
- inductive Rule55SummonsIssuer (L18980)
- structure Rule55CircuitCourtProcess (L18987)
- def Rule55SummonsIssuerAuthorised (L19019)
- def Rule55ProcessDateSignatureAndDirectionCompliant (L19026)
- def Rule55SummonsProcessCompliant (L19032)
- def Rule55ArrestProcessCompliant (L19040)
- def Rule55WarrantListTransmissionCompliant (L19046)
- def Rule55ProvincialExecutionProcessMayIssue (L19050)
- def Rule55UnpaidFineExecutionCompliant (L19056)
- def Rule55FineReturnCompliant (L19059)
- def Rule55MultiDistrictClerkDutiesCompliant (L19072)
- structure Rule56CriminalServiceAndEvidence (L19077)
- def Rule56PoliceServicePermitted (L19084)
- def Rule56Rule39EvidenceProvisionsApply (L19088)
- structure Rule57CuratorshipApplication (L19091)
- def Rule57InitialApplicationCompliant (L19141)
- def Rule57SupportingEvidenceCompliant (L19148)
- def Rule57CuratorAndMasterReportsCompliant (L19164)
- def Rule57ReleaseApplicationCompliant (L19174)
- def Rule57CuratorBonisExtensionCompliant (L19180)
- theorem rule57_subrule13_applies_subrules_one_to_eleven_mutatis_mutandis (L19184)
- def Rule57ReleaseCourtPowersAvailable (L19192)
- theorem rule57_available_medical_evidence_requires_two_recent_reports (L19322)
- theorem rule57_release_requires_at_least_fifteen_days_notice_to_curator_and_master (L19334)
- theorem rule57_release_master_reports_without_delay_and_comments_to_court (L19340)
- def rule57CuratorshipFixture (L19347)
- structure Rule57APOCAApplication (L19540)
- def Rule57APOCAApplicationCompliant (L19557)
- def Rule57AInterlocutoryApplicationCompliant (L19568)
**Proof boundary:** Partial models for Rule 55 Circuit Court process, Rule 56 optional police service and Rule 39 evidence cross-application, Rule 57 initial curatorship applications and qualified witness/medical evidence, the consultation safeguard before withholding information from the patient, numeric 15-day release notice, prompt Master report/comment and the listed discretionary release-hearing powers, and Rule 57A POCA curator applications. Rule 57 subrules (4), (8)–(11), (14)–(15) and other remaining procedural safeguards remain open; subrule (13)'s curator bonis extension now has an explicit necessary-changes predicate and theorem.
### lean/RuleSpecificModels.lean — Rules 63–67A — authentication, archives, commissioners and costs
**Rule/source references:** [Rules 63–67A, Uniform Rules of Court, source transcription lines 5846–6054](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L5846-L6054).
**Declarations:** 29
- inductive Rule63DocumentKind (L19919)
- structure Rule63ForeignDocumentAuthentication (L19928)
- def Rule63DocumentDefinitionCompliant (L19953)
- def Rule63RecognisedAuthenticationRoute (L19959)
- def Rule63CourtOrPublicOfficeAcceptancePower (L19970)
- def Rule63AuthenticationSufficient (L19975)
- def Rule63MagistratesPowerOfAttorneyExemption (L19989)
- theorem rule63_hague_apostille_is_a_sufficient_authentication_route (L19994)
- def rule63OrdinaryAuthenticationFixture (L19999)
- theorem rule63_actual_signature_acceptance_is_discretionary (L20107)
- structure Rule64RecordsRetention (L20297)
- def Rule64CivilFileDestructionPower (L20312)
- def Rule64CivilFileDestructionPermitted (L20317)
- def Rule64CivilFileDestructionAuthorised (L20322)
- def Rule64ACriminalRecordTransferDue (L20325)
- theorem rule64_destruction_requires_three_years_and_undisposed_matter (L20330)
- theorem rule64_destruction_power_does_not_compel_authorisation (L20340)
- theorem rule64a_transfer_requires_scope_disposal_and_thirty_years (L20359)
- structure Rule65ForeignCommissioner (L20368)
- def Rule65CommissionerEnrolmentCompliant (L20374)
- theorem rule65_foreign_commissioner_must_not_reside_in_republic (L20379)
- inductive Rule67AScale (L20387)
- inductive Rule67ACostsFactor (L20396)
- structure Rule67ACostsAwardAndTaxation (L20405)
- def Rule67ACostsTariffCompliant (L20436)
- def Rule67AScaleDeterminationCompliant (L20463)
- theorem rule67a_unspecified_scale_defaults_to_scale_a (L20467)
- theorem rule67a_taxing_master_guidelines_are_only_available_for_discretionary_items (L20476)
- def rule67ACostsFixture (L20487)
**Proof boundary:** Partial rules models for foreign document authentication/Apostille, civil file destruction and criminal archives transfer, foreign commissioners, writ duration, and costs scales/tariffs and relevant judicial factors. Detailed route evidence and tariff content remain open.
### lean/RuleSpecificModels.lean — Rule 71 — repeal of former rules
**Rule/source references:** [Rule 71, Uniform Rules of Court, source transcription lines 6945–6953](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6945-L6953); substituted by GN R.3397/2023.
**Declarations:** 9  
- inductive Rule71PreservedScheduleEntry (L20664)
- def rule71PreservedScheduleEntries (L20707)
- def rule71ScheduleEntryIsPreserved (L20750)
- theorem rule71_every_schedule_entry_is_preserved (L20753)
- structure Rule71RepealScope (L20758)
- def Rule71RepealApplies (L20765)
- theorem rule71_appended_schedule_exception_preserves_rule (L20772)
- theorem rule71_appended_schedule_has_forty_source_rows (L20784)
- theorem rule71_appended_schedule_entries_are_unique (L20788)
- The Rule 71 model separates the section 46 repealed-law route from the section 43(2)(a), as substituted by section 11, route. Its repeal trigger is limited to rules regulating provincial/local division proceedings and excludes rules expressly preserved in the appended Schedule.
**Source boundary:** Rule 71 text and appended Schedule in Uniform-Rules-of-Court.md; no additional authority introduced.
**Proof boundary:** models the repealing scope and appended-Schedule saving. It does not independently inventory every saved legacy rule or prove the historical statutory repeal chain.
**Declarations:** 9  
- The Schedule catalogue enumerates all 40 rows printed under Transvaal, Orange Free State, Cape Province, Natal, Eastern Cape and Griqualand West. A grouped rule range remains one source row; no missing historic text is reconstructed.

- The repeal exception is now represented by an optional member of the exact 40-entry Schedule type, rather than an ungrounded boolean. Every constructor is proved to occur in the preserved-entry list.
### lean/RuleSpecificModels.lean — Rule 1B — e-Justice system requirements
**Rule/source references:** [GN R.6975/2025, GG 53897, 24 December 2025, Rules 1A and 1B; effective 30 January 2026](https://www.gov.za/sites/default/files/gcis_document/202512/53897rg11922gon6975.pdf).
**Declarations:** 32  
- structure Rule1BSystemScope (L21053)
- def Rule1BSystemScopeCompliant (L21061)
- theorem rule1b_scope_includes_appeals_and_reviews (L21066)
- structure Rule1BRegisteredUser (L21071)
- def Rule1BRegisteredUserCompliant (L21081)
- structure Rule1BPDFUpload (L21090)
- def Rule1BPDFDocumentCompliant (L21105)
- def Rule1BRegistrarOrCourtMaySendDocuments (L21116)
- def Rule1BNonPDFExhibitCompliant (L21120)
- structure Rule1BHyperlinks (L21124)
- def Rule1BHyperlinkCompliant (L21131)
- structure Rule1BHardCopyUpload (L21137)
- def Rule1BHardCopyCompliant (L21148)
- structure Rule1BSizeAndImageHandling (L21158)
- def Rule1BSegmentationCompliant (L21165)
- def Rule1BImageQualityCompliant (L21170)
- structure Rule1BExhibitRecord (L21173)
- def Rule1BExhibitRecordCompliant (L21181)
- structure Rule1BExistingProceedingTransition (L21187)
- def Rule1BExistingProceedingCompliant (L21194)
- structure Rule1BFilingTimeAndOutage (L21203)
- def Rule1BTimeAndFilingCompliant (L21214)
- def Rule1BOutageFallbackCompliant (L21219)
- structure Rule1BRejectionAndService (L21225)
- def Rule1BRejectionCompliant (L21240)
- def Rule1BServiceMethodCompliant (L21246)
- structure Rule1BServiceDeskAndAdjudication (L21254)
- def Rule1BServiceDeskCompliant (L21266)
- def Rule1BAdjudicationRoute (L21275)
- theorem rule1b_registered_user_must_update_contact_within_twenty_four_hours (L21279)
- theorem rule1b_outage_requires_conventional_fallback_and_registrar_upload (L21286)
- theorem rule1b_rejected_document_resubmission_is_one_day (L21293)
**Proof boundary:** models system scope, registered-user responsibilities, PDF and non-PDF filing, hyperlink integrity, hard-copy retention, size segmentation and image quality, exhibit handling, pre-existing proceedings, filing-time and outage fallback, rejection/resubmission, service methods, service-desk functions and electronic adjudication. Full operational rollout schedules, all system-specific technical limits, every exception and all service/deemed-service combinations require further primary-source and implementation verification.
### lean/RuleSpecificModels.lean — Rule 68 — sheriff tariff and taxation
**Rule/source references:** [Rule 68, Uniform Rules of Court, source transcription lines 6039–6130](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6039-L6130).
**Declarations:** 39  
- structure Rule68SheriffTariffApplication (L20863)
- def Rule68InFormaPauperisServiceCompliant (L20880)
- def Rule68LeastCostMethodCompliant (L20886)
- def Rule68SheriffFeeDisputeCompliant (L20892)
- def Rule68SheriffAccountTaxationTimely (L20896)
- inductive Rule68Item12ChargeKind (L20903)
- structure Rule68Item12FeeClaim (L20910)
- def Rule68Item12FeeClaimCompliant (L20918)
- theorem rule68_sheriff_account_taxation_request_within_ninety_days (L20931)
- theorem rule68_in_forma_pauperis_service_fee_is_not_chargeable (L20939)
- theorem rule68_sheriff_fee_dispute_goes_to_taxing_officer (L20946)
- structure Rule68Item3TravelClaim (L22499)
- def Rule68Item3TravelClaimCompliant (L22507)
- structure Rule68Item3SharedJourneyAllocation (L22520)
- def Rule68Item3SharedJourneyAllocationCompliant (L22529)
- structure Rule68Item4PostageClaim (L22539)
- def Rule68Item4PostageClaimCompliant (L22549)
- inductive Rule68Item5aChargeKind (L22650)
- structure Rule68Item5aFeeClaim (L22657)
- def Rule68Item5aFeeClaimCompliant (L22665)
- structure Rule68Item5bEjectmentFeeClaim (L22681)
- def Rule68Item5bEjectmentFeeClaimCompliant (L22687)
- inductive Rule68Item5cFirstCharges (L22762)
- structure Rule68Item5cFirstFeeClaim (L22769)
- def Rule68Item5cFirstFeeClaimCompliant (L22778)
- inductive Rule68Item5cMiddleChargeKind (L22838)
- structure Rule68Item5cMiddleFeeClaim (L22847)
- def Rule68Item5cMiddleFeeClaimCompliant (L22857)
- inductive Rule68Item5cSaleNoticeChargeKind (L22945)
- structure Rule68Item5cSaleNoticeFeeClaim (L22951)
- def Rule68Item5cSaleNoticeFeeClaimCompliant (L22964)
- inductive Rule68Item5cAuctionServiceKind (L23051)
- structure Rule68Item5cAuctionServiceFeeClaim (L23059)
- def Rule68Item5cAuctionServiceFeeClaimCompliant (L23065)
- structure Rule68Item5cImmovableSaleCommission (L23080)
- def Rule68Item5cImmovableSaleCommissionCompliant (L23087)
- inductive Rule68Item5cPostSaleChargeKind (L23174)
- structure Rule68Item5cPostSaleFeeClaim (L23186)
- def Rule68Item5cPostSaleFeeClaimCompliant (L23201)
**Proof boundary:** models in forma pauperis service-fee exemption (while preserving necessary disbursements), least-expensive method with stated exceptions, taxing-officer determination of disputed/unlisted charges, and the 90-day taxation request period. The full current sheriff tariff schedule and all fee item exceptions remain to be formalised.
### lean/RuleSpecificModels.lean — Current 2026 appellate models for Rules 49–52
**Rule/source references:** [GN R.6975/2025, GG 53897, Rules 49, 49A, 50, 51 and 52, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf); [GN R.7532/2026, GG 54757, Rule 49(13), effective 3 July 2026](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf).
**Declarations:** 46  
- structure Rule49CivilAppealCurrent2026 (L23737)
- def Rule49CurrentLeaveApplicationCompliant (L23782)
- def Rule49CurrentSetDownCompliant (L23788)
- def Rule49CurrentLapseCompliant (L23803)
- def Rule49CurrentRecordDeliveryCompliant (L23812)
- def Rule49CurrentOmissionAndSpecialCaseCompliant (L23821)
- def Rule49CurrentHeadsAndNoticeCompliant (L23827)
- theorem rule49_current_ejustice_record_requires_one_electronic_record_route (L23834)
- theorem rule49_current_conventional_record_requires_three_filed_and_two_served (L23841)
- theorem rule49_current_no_setdown_means_appeal_lapses (L23857)
- structure Rule49ACriminalAppealCurrent2026 (L23864)
- def Rule49ACurrentAddressNoticeCompliant (L23899)
- def Rule49ACurrentRecordAndFeeCompliant (L23918)
- def Rule49ACurrentWrittenArgumentCompliant (L23934)
- def Rule49ACurrentSetDownCompliant (L23946)
- def Rule49ACurrentRecordResponsibility (L23952)
- theorem rule49a_current_unrepresented_notice_may_be_sent_to_registrar_or_dpp (L23958)
- structure Rule50MagistratesAppealCurrent2026 (L23968)
- def Rule50CurrentSetDownCompliant (L24026)
- def Rule50CurrentRecordCompliant (L24070)
- def Rule50CurrentHeadsCompliant (L24091)
- theorem rule50_current_appellant_setdown_application_is_within_forty_days (L24099)
- theorem rule50_current_respondent_fallback_is_before_sixty_days_and_in_like_manner (L24108)
- theorem rule50_current_appellant_address_requirements (L24121)
- theorem rule50_current_respondent_address_requirements (L24132)
- theorem rule50_current_application_deems_appeal_prosecuted (L24144)
- theorem rule50_current_record_has_2026_ejustice_or_conventional_copy_route (L24155)
- structure Rule51CriminalAppealCurrent2026 (L24163)
- def Rule51CurrentNoticeServiceCompliant (L24234)
- def Rule51CurrentSection309CNoticeCompliant (L24251)
- def Rule51CurrentIntegratedCompliant (L24343)
- theorem rule51_current_integrated_case_requires_all_rule_51_compliance_dimensions (L24350)
- theorem rule51_current_incarcerated_appellant_receives_hard_copy_via_centre_head (L24360)
- structure Rule52SupremeCourtAppealCurrent2026 (L24370)
- def Rule52CurrentAppellantCopyFeeCompliant (L24399)
- def Rule52CurrentRecordTransmissionCompliant (L24410)
- theorem rule52_abbreviated_record_requires_party_consent_sufficient_parts_certification_and_whole_record_power (L24439)
- theorem rule52_registrar_poverty_determination_requires_final_decision (L24450)
- theorem rule52_free_copy_requires_final_poverty_determination (L24458)
- theorem rule52_current_section319_record_has_one_certified_sca_copy (L24466)
- theorem rule52_current_sections316_318_require_six_sca_copies (L24475)
- structure Rule49AAppellantRecordCopyChoice (L32170)
- def Rule49AAppellantRecordCopyChoiceCompliant (L32179)
- def rule49AWrittenArgumentFixture (L32241)
- theorem rule51_current_section309c_notice_requires_ten_days_or_both_agreements (L33669)
- theorem rule51_current_section309c_hand_delivery_requires_registrar_receipt_proof (L33679)
**Rule49 current:**
**Rule49A current:**
**Rule50 current:**
**Rule51 current:**
**Rule52 current:**
**Proof boundary:** this is the operative 2026 layer for leave, set-down/lapse, e-Justice and conventional record copies, record format/omissions/special-case routes, heads of argument, criminal full-court electronic record and written-argument duties, magistrates' appeal prosecution and record certification, criminal notice service and incarceration, and Supreme Court of Appeal record transmission/poverty treatment. It supplements, and supersedes for current-law use, the explicitly pre-2026 baseline models above. Rule-specific exceptions and all associated procedural interactions remain open.
### lean/RuleSpecificModels.lean — Current 2026 Rule 53 review record routes
**Rule/source references:** [GN R.6975/2025, GG 53897, Rule 53 amendment, effective 30 January 2026](https://www.justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf).
**Declarations:** 13  
- structure Rule53ReviewRecordAccessCurrent2026 (L24583)
- def Rule53CurrentNoticeServiceCompliant (L24604)
- def Rule53CurrentRecordDispatchCompliant (L24608)
- def Rule53CurrentRegistrarAccessCompliant (L24613)
- def Rule53CurrentApplicantRecordPortionsCompliant (L24624)
- def Rule53CurrentTranscriptionCostsCompliant (L24632)
- theorem rule53_current_record_dispatch_due_within_fifteen_days (L24637)
- theorem rule53_current_operative_ejustice_record_is_accessed_through_system (L24642)
- def rule53CurrentRecordAccessFixture (L24654)
- theorem rule53_current_transcription_costs_are_allocated_if_incurred (L24675)
- theorem rule53_current_email_access_fallback_requires_chosen_service_address (L24710)
- theorem rule53_current_hardcopy_fallback_requires_charge_and_delivery (L24719)
- theorem rule53_current_applicant_must_return_record_portions_by_permitted_channel (L24728)
**Proof boundary:** models service of the review notice, 15-day dispatch of the record and reasons, applicant notification, registrar's e-Justice/email/hard-copy access routes, applicant's delivery of relevant record portions, and conditional transcription-cost allocation only where costs are incurred. Positive and negative branch proofs cover each registrar-to-applicant access route, charge and e-Justice failure, and each applicant-to-registrar return route. Full interactions with access permissions, service and all exceptions remain open.
### lean/RuleSpecificModels.lean — Rule 3A — semantic procedure model
**Rule/source references:** [Rule 3A, source transcription lines 401–460](../Uniform-Rules-of-Court.md#L401-L460).
**Declarations:** 13  
- structure Rule3AAdvocateAdmission (L24810)
- def Rule3AInitialApplicationCompliant (L24847)
- def Rule3ASupplementalDocumentsCompliant (L24878)
- def Rule3AOathCompliant (L24883)
- theorem rule3a_prior_attorney_must_supply_fit_and_proper_certificate (L24889)
- theorem rule3a_admission_requires_oath_or_affirmation (L24897)
- theorem rule3a_initial_bundle_must_meet_six_week_deadline (L24904)
- theorem rule3a_prior_attorney_certificate_must_meet_six_week_deadline (L24912)
- theorem rule3a_applicant_affidavit_must_meet_six_week_deadline (L24921)
- theorem rule3a_identity_verification_affidavit_must_meet_six_week_deadline (L24929)
- theorem rule3a_bar_or_society_service_must_meet_six_week_deadline (L24937)
- theorem rule3a_identity_verification_affidavit_requires_qualified_examiner (L24945)
- theorem rule3a_supplemental_service_excludes_paragraph_b_and_ba_material (L24952)
**Proof boundary:** Models the six-week notice, application bundle and identity/disciplinary affidavits, identity verification, prior-attorney fit-and-proper certificate, service on the Bar/Society secretary, supplemental-document service and admission oath. The printed amendment/version chain requires further source proof. No external statutory dependency is imported; any dependency outside the permitted source documentation remains unresolved.
### lean/RuleSpecificModels.lean — Rule 16A — semantic procedure model
**Rule/source references:** [Rule 16A, source transcription lines 1500–1543](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1500-L1543).
**Declarations:** 10  
- structure Rule16AAmicusApplication (L25020)
- def Rule16AConstitutionalNoticeCompliant (L25045)
- def Rule16AConsentAdmissionCompliant (L25052)
- def Rule16AContestedAdmissionCompliant (L25059)
- def Rule16AOppositionCompliant (L25067)
- def Rule16ACourtControl (L25071)
- theorem rule16a_consent_route_requires_lodgement_within_five_days (L25077)
- theorem rule16a_contested_route_requires_service_on_all_parties (L25084)
- theorem rule16a_contested_route_requires_inability_to_obtain_consent (L25094)
- theorem rule16a_court_may_amend_only_terms_agreed_in_writing (L25101)
**Proof boundary:** Models constitutional-issue notice/board publication, 20-day notice period, consensual admission and five-day filing, contested application within five days after the 20-day period, required content/service, opposition and court discretion. All interaction with national legislation and judicial practice remains open.
### lean/RuleSpecificModels.lean — Rule 47A — semantic procedure model
**Rule/source references:** [Rule 47A, source transcription lines 4710–4735](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L4710-L4735).
**Declarations:** 3  
- structure Rule47ALegalAidSecurity (L25110)
- def Rule47ASecurityExemptionApplies (L25115)
- theorem rule47a_legal_aid_recipient_not_compelled_to_give_security (L25120)
**Proof boundary:** Models the statutory legal-aid recipient's exemption from security for the opposing party's costs, subject to contrary court direction. The exact qualifying-board scope and interactions with other security rules require source review.
### lean/RuleSpecificModels.lean — Rule 68 tariff item 5(d)–(e) — movable execution and possession
**Rule/source references:** [Rule 68 tariff items 5(d)–(e), supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
**Declarations:** 5  
- def rule68MovablePercentageFeeHundredths (L35563)
- def rule68MovableWritSaleCommissionHundredths (L35566)
- structure Rule68MovablePropertyAndPossessionTariff (L35571)
- def Rule68MovablePropertyAndPossessionTariffCompliant (L35642)
- def rule68MovablePropertyAndPossessionFixture (L35718)
**Proof boundary:** models item 5(d)(i) and (vii) as 9% of the relevant payment with R100 minimum and R974 maximum; (ii) abortive attachment attempt at R100; (iii) withdrawal/stay before attachment at R32; (iv) attachment at R223; (v) R26 first notice and R16 for each additional identical notice; (vi) 3% of the lesser of attached-property value and writ amount, capped at R672; (viii) 9% of money taken in execution, capped at R974; (ix) sale-advertisement preparation at R100; (x) 9% on the first R15,000 or part and 6% thereafter, capped at R634; (xii) third-party claim/release commission protection and the written-direction exception; (xiii) insurance only where necessary and directed in writing, with R53 inclusive fee plus reimbursement of the premium paid. Percentage values are represented in hundredths of a cent to preserve exact arithmetic without inventing a rounding convention. Item 5(d)(xi) is printed as an ellipsis in the supplied source and is deliberately not reconstructed. Item 5(e)(i) requires the continuous and necessary presence of each officer, employed and paid by the sheriff solely to retain possession, and caps a reasonable inclusive fee at R185 per officer per day; (ii) permits only reasonable and necessary removal/storage expenses and reasonable animal stabling/feeding charges; (iii) permits necessary livestock-tending expenses; (iv) permits R8 per day only where no officer is left, no security bond is taken and the attached property remains under sheriff supervision. Positive and negative tests cover the percentage floors/caps, notice aggregation, lesser-value basis, third-party release exception, insurance premium, officer-presence definition, daily cap, ancillary expenses and no-officer/no-bond supervision route. Sole source is the supplied Rule 68 tariff text in Uniform-Rules-of-Court.md; no external source is introduced. Rule 68 remains Partial.

### lean/RuleSpecificModels.lean — Rule 68 tariff items 6–17 — remaining sheriff charges
**Rule/source references:** [Rule 68 tariff items 6–17, supplied consolidation lines 6039–6435](../Uniform-Rules-of-Court.md#L6039-L6435).
**Declarations:** 3  
- structure Rule68RemainingTariffItems (L36054)
- def Rule68RemainingTariffItemsCompliant (L36110)
- def rule68RemainingTariffItemsFixture (L36162)
**Proof boundary:** item 6(a) inventory and stocktaking at R185 per hour or part; item 6(b) necessary inventory assistance at a reasonable inclusive daily fee capped at R185; item 7 returns at R61 per original process, limited to one person per original and providing the return copy when requested; item 8 bail/suretyship/indemnity instrument at R36; item 9 models necessity and A4-page count but deliberately leaves the rate unresolved because the supplied text prints the amount as “8,.0”; item 10 is an ellipsis in the supplied text and remains unmodelled; item 11 criminal-session attendance at R148 per hour or part, capped at R672 per day; item 12 necessary non-formal letters/faxes/e-mails at R27 each, excluding formal letters accompanying process or returns; item 13 necessary telephone attendance at R24 each; item 14 necessary fax/e-mail transmission or receipt at R10 per page, represented separately from telephone attendance; item 15 actual bank charges only; item 16 Rule 58 interpleader at R937; item 17 R330 additional urgent/after-hours charge only on the mandator's written instruction for an item 2 or item 5 service/execution, irrespective of success, payable by the mandator unless the court orders otherwise. Urgency is same-day or within 24 hours of written instruction; after-hours means before 07:00 or after 19:00 Monday–Friday, or Saturday, Sunday or public holiday. Tests cover hourly/day caps, per-process person limit, exact fixed charges, formal-letter exclusion, actual bank charges, Rule 58 gate, 24-hour and after-hours boundaries, payer allocation and the fee's independence from service success. Sole source is the supplied Rule 68 tariff in Uniform-Rules-of-Court.md; no external source is introduced.

### lean/RuleSpecificModels.lean — Rule 68A — semantic procedure model
**Rule/source references:** [Rule 68A, source transcription lines 6361–6435](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6361-L6435); GN R.6230/2025, effective 4 July 2025.
**Declarations:** 7  
- structure Rule68AIntermediaryAllowance (L25132)
- def Rule68AAppearanceFeeCompliant (L25157)
- def Rule68ATransportAllowanceCompliant (L25162)
- def Rule68ASubsistenceAllowanceCompliant (L25173)
- theorem rule68a_appearance_fee_is_two_hundred_and_ten_per_hour_capped_daily (L25183)
- theorem rule68a_short_absence_requires_actual_expenses_and_supporting_documents (L25189)
- def rule68ARegressionFixture (L37613)
**Proof boundary:** Models R210/hour with R1,680/day cap, least-cost public transport, private transport ceiling, proven parking/tolls, closest residence/business point, subsistence at/over and under 24 hours, full absence period, 600km increments and meal/accommodation exclusion. Annual Public Service rate changes remain unresolved unless the relevant rate source is already included directly in the permitted Uniform Rules source documentation. Nine new positive/negative regression fixtures test the 9-hour daily appearance cap, least-cost public transport, private-transport mileage conditions, the 24-hour subsistence boundary, and the supporting-document requirement for shorter absences.
### lean/RuleSpecificModels.lean — Rule 69 — semantic procedure model
**Rule/source references:** [Rule 69, source transcription lines 6436–6523](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L6436-L6523); GN R.4477/2024, effective 12 April 2024.
**Declarations:** 12  
- structure Rule69AdvocateTariffApplication (L25199)
- def Rule69MultiplePractitionerFeesCompliant (L25229)
- def Rule69ScaleFeeCompliant (L25234)
- def Rule69AppearanceFeeCompliant (L25243)
- def Rule69ReservationFeeCompliant (L25263)
- theorem rule69_multiple_appearing_practitioners_require_court_authorisation (L25274)
- theorem rule69_item_three_work_requires_quarter_hour (L25281)
- theorem rule69_claimed_reservation_fee_requires_charge_and_within_seven_days (L25292)
- def rule69ReservationFeeFixture (L25307)
- def Rule67A69MultiplePractitionerFeesCompliant (L25345)
- theorem rule67a69_multiple_practitioner_fee_claim_requires_rule69_court_authorisation (L25353)
- theorem rule67a69_multiple_practitioner_bill_requires_cost_order_indication (L25361)
**Proof boundary:** Models one-practitioner default, court-authorised additional practitioners and court-directed scales, A/B/C quarter-hour rates, appearance and minimum-hour treatment, and reservation-fee windows. The full tariff line-item catalogue and every fee exception remain open.
### lean/RuleSpecificModels.lean — Rule 70(3B)–(4) — taxation inspection and hearing notice
**Rule/source references:** [Rule 70(3B)–(4), supplied source text](../Uniform-Rules-of-Court.md#L6524); [Rule 1 court-day definition, same supplied source](../Uniform-Rules-of-Court.md#L1).
**Declarations:** 6  
- structure Rule70TaxationNoticeProcedure (L25573)
- def Rule70TaxationNoticeProcedureCompliant (L25597)
- theorem rule70_taxation_requires_due_notice_and_ten_day_hearing_notice_unless_exception (L25625)
- theorem rule70_pre_enrolment_notice_requires_ten_day_inspection_window (L25638)
- theorem rule70_opposition_notice_requires_items_and_brief_reasons (L25651)
- def rule70TaxationNoticeFixture (L25660)
**Proof boundary:** models the pre-enrolment Form 26-style notice, 10-court-day inspection opportunity, 10-court-day opposition period with item/reason particulars, the always-required due Rule 70(3B) notice, Rule 70(4)'s separate 10-court-day hearing notice and its three exceptions, and the restricted absence-proceeding route. Seasonal taxation restrictions under Rule 70(3C) remain separately modelled. Remaining Rule 70(1)–(10) conditions and full tariff audit remain open.
### lean/RuleSpecificModels.lean — Rule 70(5)–(5A) — taxing-master discretion and misconduct
**Rule/source references:** [Rule 70(5)–(5A), supplied source text and inline annotations](../Uniform-Rules-of-Court.md#L6524).
**Declarations:** 5  
- structure Rule70TaxingMasterDiscretionAndMisconduct (L25733)
- def Rule70TaxingMasterDiscretionAndMisconductCompliant (L25758)
- theorem rule70_tariff_departure_requires_exceptional_inequity (L25787)
- theorem rule70_wasted_costs_require_failure_or_withdrawal (L25795)
- def rule70TaxingMasterDiscretionFixture (L25802)
**Proof boundary:** models extraordinary/exceptional and inequitable tariff departure; the enumerated complexity/time/subject-matter/amount factors; wasted-cost triggers and consideration of appropriate facts/circumstances; the de bonis propriis attorney order; and the three misconduct response routes, including judge-in-chambers referral/report and contempt conditions. Remaining Rule 70 subrules and tariff catalogue proof remain open.

### lean/RuleSpecificModels.lean — Rule 16 — semantic procedure model
**Rule/source references:** [Rule 16, source transcription lines 1444–1499](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1444-L1499); GN R.3397/2023, effective 19 June 2023.
**Declarations:** 19  
- structure Rule16RepresentationStatus (L25923)
- def Rule16InitialRepresentationNoticeCompliant (L25953)
- def Rule16TerminationNoticeCompliant (L25957)
- def Rule16ServiceAddressEffect (L25966)
- def Rule16AttorneyWithdrawalNoticeCompliant (L25973)
- def Rule16FormerClientAddressAndCosts (L25981)
- theorem rule16_withdrawing_attorney_must_notify_client_registrar_and_parties (L25989)
- theorem rule16_failed_address_update_makes_subsequent_service_costs_recoverable (L25996)
- theorem rule16_service_address_change_preserves_prior_valid_service (L26008)
- theorem rule16_fax_or_email_withdrawal_notice_requires_rule4a (L26018)
- theorem rule16_timely_new_address_must_be_notified_to_registrar_and_parties (L26026)
- theorem rule16_no_further_attorney_requires_rule16_2b_address_particulars (L26068)
- structure Rule16Rule40TerminationGateway (L27864)
- def Rule16Rule40TerminationGatewayValid (L27868)
- theorem rule16_party_termination_is_subject_to_rule40 (L27873)
- structure Rule16IntegratedTermination (L27879)
- def Rule16IntegratedTerminationCoherent (L27883)
- def ValidRule16IntegratedTermination (L27888)
- theorem rule16_integrated_termination_preserves_notice_and_rule40 (L27894)
**Proof boundary:** Models attorney appearance and service address, party termination, replacement attorney/self-representation address requirements, effective service address and preservation of prior valid service unless the court orders otherwise, attorney withdrawal notices, Rule 4A compliance when fax/e-mail is used, the former client's ten-day notification of a new address to the Registrar and all parties, and subsequent service-cost liability. Three additional theorems and negative boundary examples cover prior-service preservation, Rule 4A withdrawal communications and the ten-day address notification. Interactions with Rule 40 and all exceptional court directions remain open.
### lean/RuleSpecificModels.lean — Rule 7 — current authority-to-act model
**Rule/source references:** [Rule 7, source transcription lines 1019–1060](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1019-L1060).
**Declarations:** 13  
- structure Rule7AuthorityToAct (L26094)
- def Rule7AuthorityDisputeCompliant (L26117)
- def Rule7AuthorityAfterDisputeCompliant (L26123)
- def Rule7AppealPowerCompliant (L26129)
- def Rule7PowerExecutionCompliant (L26134)
- def Rule7StateAttorneyExemption (L26140)
- def Rule7AppealPowerWithStateAttorneyExemptionCompliant (L26146)
- def CourtMayPostponeRule7HearingToEstablishAuthority (L26150)
- theorem rule7_attorney_appeal_setdown_requires_filed_power (L26156)
- theorem rule7_power_signed_for_party_requires_proof_of_signing_authority (L26163)
- theorem rule7_no_authority_dispute_means_no_dispute_deadline_condition (L26171)
- theorem rule7_dispute_requires_person_acting_for_party (L26180)
- theorem rule7_state_attorney_exemption_satisfies_appeal_power_gate (L26187)
**Proof boundary:** models the current Rule 7 authority challenge, dispute and post-dispute proof, appeal set-down and advocate-instruction power, power execution, State Attorney exemption, postponement discretion and actor-specific proof consequences. The separate CivilActionSequenceModels Rule 7 declarations remain a legacy parallel abstraction; no outside authority is used.

### lean/RuleSpecificModels.lean — Rule 19 — notice of intention to defend
**Rule/source references:** [Rule 19, source transcription lines 1721–1783](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1721-L1783); [Rule 1 court-day definition, lines 310–357](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L310-L357).
**Declarations:** 24  
- structure Rule19CalendarDay (L26193)
- def Rule19VacationDay (L26200)
- def Rule19CountableCourtDay (L26204)
- def countRule19NoticeDays (L26210)
- def Rule19OrdinaryNoticeWithinTenDays (L26213)
- def rule19ExampleCalendarWindow (L26216)
- structure Rule19NoticeToDefend (L26225)
- def Rule19OrdinaryNoticeCompliant (L26258)
- def Rule19StateNoticeCompliant (L26263)
- def Rule19ServiceAddressCompliant (L26267)
- def Rule19ServiceMethodCompliant (L26273)
- theorem rule19_address_service_invalid_when_personal_service_required (L26277)
- def Rule19AlternativeServiceCompliant (L26285)
- def Rule19WrittenFaxEmailConsentCompliant (L26289)
- def Rule19CourtMayGrantAlternativeServiceConsent (L26293)
- def Rule19CourtConsentOrderCompliant (L26297)
- def Rule19CourtConsentNormativeForce (L26302)
- theorem rule19_court_consent_power_is_discretionary (L26304)
- theorem rule19_court_grant_requires_request_refusal_application_and_just_terms (L26307)
- def Rule19LateNoticeAndCosts (L26315)
- theorem rule19_state_defendant_gets_twenty_days_unless_court_shortens (L26320)
- def Rule19NoWaiverOfJurisdictionOrIrregularity (L26331)
- theorem rule19_notice_to_defend_does_not_waive_jurisdiction_objection (L26335)
- theorem rule19_late_notice_after_default_application_carries_costs (L26343)
**Proof boundary:** models the Rule 19(1) section 24 opaque exception, executable 10-court-day clock excluding the inclusive 16 December–15 January vacation, defendant/attorney delivery, 20-court-day State minimum and shorter-period authorisation, service address/contact requirements, personal-service override, alternative-service election, defendant-requested written fax/e-mail consent, refusal/failure and discretionary court-consent route on just terms, non-waiver, and late-notice costs. Official-capacity category detail, 25-km calculation, field-level negatives and historical/source-version proof remain open.

### lean/RuleSpecificModels.lean — Rule 38A — semantic procedure model
**Rule/source references:** [Rule 38A, source transcription lines 3384–3429](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3384-L3429).
**Declarations:** 7  
- structure Rule38ARefereeReferral (L26384)
- def Rule38AReferralPermitted (L26407)
- def Rule38AWrittenConsentCompliant (L26410)
- def Rule38AReferralApplicationCompliant (L26418)
- def Rule38ARemunerationCompliant (L26424)
- theorem rule38a_referral_requires_written_party_consent (L26427)
- theorem rule38a_referee_powers_require_court_confirmation (L26432)
**Proof boundary:** Models civil-proceeding/party-consent gateway, written referee particulars, expertise/rates/issues/materials/powers/timeframe, court-confirmed powers, reasons/suitability and referee consent, and remuneration where no party agreement exists. All procedural interactions and detailed report-handling are not exhausted.
### lean/RuleSpecificModels.lean — Rule 39 — semantic procedure model
**Rule/source references:** [Rule 39, source transcription lines 3430–3568](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3430-L3568).
**Declarations:** 11  
- structure Rule39TrialProcedure (L26439)
- def rule39TrialProcedureDefault (L26511)
- def Rule39PlaintiffDefaultRemedy (L26585)
- def Rule39DefendantDefaultRestriction (L26600)
- def Rule39PlaintiffAbsentRemedyCurrent (L26607)
- def Rule39SplitOnusCompliant (L26618)
- def Rule39TrialRecordCompliant (L26628)
- def Rule39TranscriptAccessCompliant (L26642)
- def Rule39TransferAndCostsCompliant (L26647)
- theorem rule39_plaintiff_absence_entitles_defendant_to_absolution_or_proved_judgment (L26657)
- theorem rule39_trial_record_includes_evidence_and_objections (L26667)
**Proof boundary:** Models non-appearance/default outcomes, burden and liquidated-demand exception, absolution, split onus, third-party mutatis mutandis route, trial record, transcript access, transfer to magistrates court and trial-control discretion. Full witness/address order, every reply/re-examination condition, oath and all cost-discretion edge cases remain open.
### lean/RuleSpecificModels.lean — Rule 40 — opponent remedies and costs distribution
**Rule/source references:** [Rule 40, source transcription lines 3569–3659](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3569-L3659).
**Declarations:** 16  
- structure Rule40OpponentRemedyAndCosts (L26676)
- def rule40OpponentRemedyAndCostsDefault (L26697)
- def Rule40OpponentApplicationCompliant (L26719)
- def Rule40IndigentCostsDistributionCompliant (L26726)
- theorem rule40_opponent_may_seek_dismissal_or_debarment_on_notice (L26740)
- theorem rule40_sheriff_charges_have_first_priority_in_indigent_costs (L26748)
- structure Rule40IndigentApplicationAndPractitionerProcess2022 (L26820)
- def rule40IndigentProcessDefault (L26856)
- def Rule40IndigentEligibilityCompliant (L26893)
- def Rule40ContinuationApplicationCompliant2022 (L26898)
- def Rule40PractitionerReferralCompliant (L26906)
- def Rule40ReplacementPractitionerPermitted (L26918)
- def Rule40FinancialLodgementCompliant (L26923)
- def Rule40IndigentDocumentsHeadedCompliant (L26936)
- def Rule40RegistrarRosterCompliant (L26940)
- def Rule40PractitionerConductCompliant (L26946)
**Proof boundary:** adds the opponent's on-notice dismissal/debarment application, court remedial discretion, and costs distribution priority (sheriff first, then taxed attorney/advocate fees pro rata where needed).
### lean/RuleSpecificModels.lean — Rule 41A — complete mediation lifecycle
**Rule/source references:** [Rule 41A, current source transcription lines 3695–3850](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L3695-L3850); GN R.6230/2025, GG 52750, effective 4 July 2025.
**Declarations:** 20
- structure Rule41AMediationProcess2025 (L27060)
- inductive Rule41AMediationDirectionActor (L27102)
- structure Rule41AMediationJudicialDirection (L27108)
- def Rule41AMediationJudicialDirectionPermitted (L27112)
- theorem rule41a_judicial_direction_requires_prejudgment (L27116)
- def Rule41AMediationReferralPermitted (L27138)
- def Rule41AMediationConsiderationMayBeDirected (L27141)
- def Rule41AMediationCommencementCompliant (L27146)
- def Rule41AMediationSuspensionAndDurationCompliant (L27153)
- def Rule41AMediationMultiplePartyAndIssueCompliant (L27164)
- def Rule41AMediationConfidentialityCompliant (L27172)
- def Rule41AMediationCompletionAndMinuteCompliant (L27179)
- def Rule41AMediationSettlementAndFeesCompliant (L27201)
- def rule41AMediationDefault (L27211)
- def rule41AMediationNoticeDefault (L27249)
- theorem rule41a_mediation_after_trial_start_requires_leave (L27266)
- theorem rule41a_willing_parties_may_mediate_despite_other_party_refusal (L27274)
- theorem rule41a_joint_minute_must_be_filed_with_registrar (L27281)
- def Rule41AMediationSettlementRule41Bridge (L27517)
- theorem rule41a_mediation_settlement_enforcement_uses_rule41_four_day_notice (L27525)
**Proof boundary:** models agreement and judicial direction to consider mediation, leave after trial/opposed application starts, signed election minute and mediation agreement, suspension/upliftment, 30-day completion and extension, multi-party/partial-issue mediation, confidentiality exceptions, early completion notice, 5-day extension notice, joint minute/outcome/issues/filing, without-prejudice settlement and Rule 41, and equal mediator fees. Full mediator appointment/qualification and every exceptional route remain open.
### lean/RuleSpecificModels.lean — Rule 9 — repealed-rule status
**Rule/source references:** [Rule 9 repeal annotation, source transcription lines 1128–1132](https://github.com/zharia/legal-za-uniform-rules-of-court/blob/main/Uniform-Rules-of-Court.md#L1128-L1132); the transcription identifies GN 992/2012, effective 1 January 2013.
**Declarations:** 4  
- structure Rule9RepealStatusEvidence (L27585)
- def Rule9RepealStatusRecorded (L27590)
- def Rule9PrimaryRepealSourceVerified (L27594)
- theorem rule9_is_not_modelled_as_current_operative_text (L27597)
**Proof boundary:** Rule 9 is not treated as current operative procedure. The model records the current consolidation's repeal annotation and the identified final repeal instrument. The original Gazette notice image has not yet been independently verified; the Rule9PrimaryRepealSourceVerified predicate is a proof obligation, not a claim that the proof has been supplied. Earlier historical amendment/repeal notices are not reconstructed here.
### lean/RuleSpecificModels.lean — Rule 8 — integrated provisional-sentence case
**Rule/source references:** [Rule 8, source transcription lines 1061–1127](../Uniform-Rules-of-Court.md#L1061-L1127); clause-level source and version qualifications remain in the Rule semantic register.
**Declarations:** 11  
- structure Rule8SummonsCall (L21313)
- def ValidRule8SummonsCall (L21318)
- inductive Rule8AppearanceCapacity (L21326)
- structure Rule8DefendantAppearance (L21332)
- def ValidRule8DefendantAppearance (L21337)
- structure Rule8IntegratedCase (L21340)
- def Rule8IntegratedCaseCoherent (L21357)
- def ValidRule8IntegratedCase (L21405)
- theorem rule8_integrated_case_preserves_all_component_obligations (L21421)
- theorem rule8_integrated_case_uses_one_principal_case_gateway (L21439)
- theorem rule8_integrated_case_aligns_finality_and_security_lapse (L21457)
**Proof boundary:** encloses the summons, explicit payment-or-appearance call, typed defendant appearance, issuance/documents, set-down, defendant response/defence, admission, signature/authority evidence, oral-evidence discretion, refusal, restitution security, principal-case gateway, pleading sequence and entry models. Coherence equations prevent the linked submodels from silently diverging on registrar issuance, incorporated Rule 17 requirements, founding-document service, set-down, affidavit/reply timing, oral-evidence issue/election, principal-case eligibility, payment/security alternative, notice, plea, finality and security lapse. This is a structural integration milestone, not exhaustive Rule 8 semantics; clause exceptions, remedies and adversarial boundary coverage remain open.
### lean/RuleSpecificModels.lean — Rule 10 — detailed joinder, costs and separate trials
**Rule/source references:** [Rule 10, source transcription lines 1135–1191](../Uniform-Rules-of-Court.md#L1135-L1191).
**Declarations:** 30  
- inductive Rule10ClaimRelationshipMode (L21477)
- structure Rule10PlaintiffJoinder (L21484)
- def Rule10PlaintiffJoinderPermitted (L21493)
- theorem rule10_plaintiff_joinder_requires_substantially_same_question (L21501)
- theorem rule10_conditional_plaintiff_joinder_is_tied_to_other_claim_failure (L21506)
- structure Rule10CauseOfActionJoinder (L21513)
- def Rule10CauseOfActionJoinderPermitted (L21516)
- theorem rule10_plaintiff_may_join_several_causes_of_action (L21520)
- structure Rule10DefendantJoinder (L21525)
- def Rule10DefendantJoinderPermitted (L21531)
- theorem rule10_defendant_joinder_requires_substantially_same_question (L21536)
- structure Rule10TrialDisposition (L21541)
- def Rule10ValidTrialDisposition (L21551)
- theorem rule10_conclusion_of_joined_trial_requires_disposition_and_just_costs (L21558)
- structure Rule10CostsPowers (L21569)
- def Rule10CostsOrdersAuthorised (L21589)
- def Rule10CostsNormativeForce (L21612)
- theorem rule10_costs_orders_are_discretionary_powers (L21614)
- theorem rule10_joined_plaintiff_costs_order_requires_failure_and_joinder_costs (L21617)
- theorem rule10_plaintiff_joinder_uses_any_one_or_more_entitlement (L21626)
- theorem rule10_joint_several_defendant_cost_order_preserves_one_payer_discharge (L21632)
- structure Rule10SeparateTrialApplication (L21639)
- def Rule10SeparateTrialOrderValid (L21647)
- def Rule10SeparateTrialNormativeForce (L21654)
- theorem rule10_separate_trial_power_is_discretionary (L21656)
- theorem rule10_separate_trial_order_requires_party_application_and_scope (L21659)
- theorem rule10_successful_defendant_excess_recovery_requires_joint_several_order_and_overpayment (L21682)
- theorem rule10_successful_defendant_shortfall_requires_inability_to_recover (L21690)
- theorem rule10_plaintiff_cost_joint_several_order_preserves_one_payer_discharge (L21697)
- theorem rule10_plaintiff_cost_excess_recovery_requires_overpayment (L21704)
**Proof boundary:** extends the earlier coarse Rule10JoinderFacts summary with separate typed gateways for each joinder route, conditional joinder, multiple causes, trial disposition, costs consequences and separate trials. The cost model preserves the discretionary force of subrule (4)(a)–(c), including joint-and-several orders, contribution between unsuccessful defendants and the plaintiff shortfall route. It does not infer that any discretionary order must be made. Rule 10 remains partial pending exhaustive paragraph-level exception/remedy review and adversarial tests.
### lean/RuleSpecificModels.lean — Rule 13 — integrated third-party proceeding
**Rule/source references:** [Rule 13, source transcription lines 1233–1305](../Uniform-Rules-of-Court.md#L1233-L1305).
**Declarations:** 6  
- structure Rule13IntegratedProceeding (L21936)
- def Rule13IntegratedProceedingCoherent (L21944)
- def ValidRule13IntegratedProceeding (L21977)
- theorem rule13_integrated_proceeding_preserves_component_obligations (L21990)
- theorem rule13_integrated_reconvention_route_requires_rule24 (L22004)
- theorem rule13_integrated_separation_order_requires_joined_applicant (L22014)
**Proof boundary:** unifies the core Form 7/sheriff-service/timing/defended-third-party/party-status/notice predicates with the incorporated Rule 17/18 statement, third-party pleading and Rule 24 reconvention limits, further-pleading role allocation, existing-party notice and separation models. Coherence equations tie the shared notice, party-status, pleading, reconvention, role, and separation facts together. This is an integrated structural model, not a claim of exhaustive Rule 13 semantics.
### lean/RuleSpecificModels.lean — Rule 14 — interpretation, particulars, status, execution and reciprocal routes
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 27  
- structure Rule14Interpretation (L22058)
- def Rule14InterpretationValid (L22067)
- theorem rule14_interpretation_preserves_relevant_date_and_application_scope (L22075)
- structure Rule14PartnerParticularsTimingAndNotice (L22083)
- def Rule14PartnerParticularsTimingValid (L22094)
- theorem rule14_partner_particulars_notice_requires_concurrent_form8_and_affidavit (L22106)
- structure Rule14PartnerStatusAndEstoppel (L22118)
- def Rule14PartnerStatusAndEstoppelValid (L22126)
- def Rule14CourtMayDeterminePartnerStatusInLimine (L22131)
- def Rule14StatusDeterminationNormativeForce (L22135)
- theorem rule14_status_determination_power_is_discretionary (L22137)
- theorem rule14_form8_service_deems_person_a_party (L22140)
- structure Rule14ExecutionAfterEntityAssets (L22146)
- def Rule14ExecutionAfterEntityAssetsValid (L22155)
- theorem rule14_private_execution_requires_prior_entity_execution_and_partner_or_estoppel_status (L22165)
- structure Rule14ReciprocalApplications (L22175)
- def Rule14ReciprocalApplicationsValid (L22185)
- theorem rule14_reciprocal_routes_apply_to_defendants_and_association_members (L22197)
- structure Rule14AssociationParticularsTiming (L22206)
- def Rule14AssociationParticularsTimingValid (L22214)
- theorem rule14_association_particulars_due_within_ten_days (L22222)
- structure Rule14Rule21CrossReference (L22228)
- def Rule14Rule21CrossReferenceValid (L22233)
- theorem rule14_particulars_routes_apply_rule21_subrule_four (L22238)
- structure Rule14DissolutionContinuationFacts (L22245)
- def Rule14DissolutionContinuationForAssociationMemberValid (L22252)
- theorem rule14_association_member_continuation_follows_subrule_ten_a (L22260)
**Proof boundary:** formalises the defined terms and relevant date; partnership/firm particulars notice before or after judgment, ten-day response, concurrent Form 8 service and affidavit; deemed-party status, disputed status and discretionary in-limine determination; execution first against partnership assets and then against private assets where partner/estoppel status is established; reciprocal firm/partnership and association routes; association particulars and ten-day compliance; Rule 21(4) cross-application; and continuation against association members/servants/agents after dissolution/discontinuance. Rule 14 remains partial pending integrated state, full status/estoppel interaction, and adversarial execution/reciprocity tests.
### lean/RuleSpecificModels.lean — Rule 14 — integrated entity proceeding
**Rule/source references:** [Rule 14, source transcription lines 1306–1405](../Uniform-Rules-of-Court.md#L1306-L1405).
**Declarations:** 8  
- structure Rule14IntegratedProceeding (L22298)
- def Rule14IntegratedProceedingCoherent (L22309)
- def ValidRule14IntegratedProceeding (L22343)
- theorem rule14_integrated_proceeding_preserves_component_obligations (L22366)
- theorem rule14_integrated_private_execution_requires_prior_entity_execution (L22390)
- theorem rule14_private_execution_requires_completed_entity_execution_and_unpaid_balance (L22421)
- theorem rule14_dissolution_continuation_requires_identified_persons (L22430)
- theorem rule14_entity_kind_matches_partnership_or_firm_flag (L22438)
**Proof boundary:** joins the core entity facts to interpretation, particulars/Form 8, deemed-party and status-dispute, execution, reciprocal application, association particulars, Rule 21(4), and association-member continuation models. Coherence equations prevent the base proceeding facts and supplementary models from describing divergent particulars, notice, status, execution and association-information states. Rule 14 remains partial pending full status/estoppel evidence and edge-case coverage.
### lean/RuleSpecificModels.lean — Rule 15 — substitution, succession and review
**Rule/source references:** [Rule 15, source transcription lines 1406–1443](../Uniform-Rules-of-Court.md#L1406-L1443).
**Declarations:** 25  
- structure Rule15SubstitutionNoticeService (L27606)
- def Rule15SubstitutionNoticeValid (L27620)
- theorem rule15_substitution_notice_requires_all_recipients_and_sheriff_service (L27634)
- theorem rule15_post_hearing_notice_requires_leave (L27641)
- structure Rule15SubstitutionConsequences (L27647)
- def Rule15SubstitutionConsequencesValid (L27652)
- theorem rule15_addition_preserves_prior_steps_and_commencement_effect (L27658)
- structure Rule15RepresentativeSuccessionEffect (L27665)
- def Rule15RepresentativeSuccessionEffectValid (L27673)
- theorem rule15_representative_is_deemed_substituted_unless_court_orders_otherwise (L27681)
- structure Rule15ReviewApplicationAndOrders (L27690)
- def Rule15ReviewApplicationValid (L27700)
- def Rule15ReviewOrdersValid (L27706)
- theorem rule15_review_orders_require_an_application (L27717)
- theorem rule15_terms_require_a_review_order (L27725)
- def Rule15ReviewNormativeForce (L27733)
- theorem rule15_review_power_is_discretionary (L27735)
- theorem rule15_review_application_requires_party_and_twenty_day_window (L27738)
- structure Rule15IntegratedPartyChange (L27746)
- def Rule15IntegratedPartyChangeCoherent (L27753)
- def ValidRule15IntegratedPartyChange (L27776)
- theorem rule15_integrated_party_change_preserves_component_obligations (L27786)
- theorem rule15_application_bundle_requirement_is_conditional (L27814)
- theorem rule15_trial_bundle_requirement_is_conditional (L27823)
- theorem rule15_review_application_is_valid_on_twentieth_day (L27850)
**Proof boundary:** models notice to the further person, all parties and Registrar; sheriff service; leave after commencement of an opposed hearing; copies of prior application documents or trial pleadings subject to the represented-party exception; continuation as if joined from commencement and preservation of prior valid steps; representative succession by notice unless the court orders otherwise; and a party's review application within 20 days, with the court's remedial power classified as discretionary. An integrated party-change record ties the notice, substitution, succession and review models together. Rule 15 remains partial pending complete interaction with Rule 40 and adversarial timing/remedy cases.
### lean/RuleSpecificModels.lean — Rule 19 — reciprocal electronic-service consent
**Rule/source references:** [Rule 19(3)(b)–(d), source transcription lines 1721–1785](../Uniform-Rules-of-Court.md#L1721-L1785).
**Declarations:** 9  
- structure Rule19ElectronicConsentApplication (L27911)
- def Rule19ElectronicConsentApplicationValid (L27922)
- def Rule19ElectronicConsentNormativeForce (L27934)
- theorem rule19_court_electronic_consent_is_discretionary (L27936)
- theorem rule19_court_consent_requires_defendant_application_after_refusal (L27939)
- structure Rule19IntegratedNotice (L27949)
- def Rule19IntegratedNoticeCoherent (L27953)
- def ValidRule19IntegratedNotice (L27962)
- theorem rule19_integrated_notice_preserves_deadline_service_and_consent_obligations (L27972)
**Proof boundary:** models the defendant's alternative service election, written request for plaintiff consent, plaintiff's written consent or refusal/failure, the defendant's application to court after refusal, court consent on just and appropriate terms, and the discretionary character of the court's power. An integrated Rule19 notice record links the alternative service method and consent state to the ordinary/State notice, address, late-notice and non-waiver predicates.
### lean/RuleSpecificModels.lean — Rules 20–25 — supplementary pleading consequences
**Rule 20 — declaration receipt condition. Declarations:** 0  
**Rule/source references:** [Rule 20, source line 1784](../Uniform-Rules-of-Court.md#L1784)
**Rule 21 — trial cost review and wasted-cost discretion. Declarations:** 3  
- theorem rule21_trial_conclusion_requires_own_motion_necessity_review (L8702)
- theorem rule21_unnecessary_request_costs_must_be_disallowed (L8709)
- theorem rule21_unnecessary_reply_costs_must_be_disallowed (L8717)
**Rule/source references:** [Rule 21, source line 1801](../Uniform-Rules-of-Court.md#L1801)
**Rule 22 — reconvention postponement and non-extinguished judgment. Declarations:** 2  
- theorem rule22_omitted_factual_allegations_are_deemed_admitted (L9314)
- theorem rule22_detailed_evidence_requires_every_factual_allegation_to_be_represented (L9505)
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
- inductive Rule25PleadingDeadlineKind (L11845)
- def Rule25CourtDaysElapsed (L11851)
- def Rule26Rule25DeadlineElapsed (L11860)
- structure Rule26Rule25BarSequence (L11871)
- def Rule26Rule25AutomaticBar (L11878)
- theorem rule26_rule25_clock_bar_enters_rule26_ipso_facto_branch (L11883)
- def rule26Rule25BarFixture (L11895)
- def rule26BarFactsFromRule25Fixture (L11950)
- def rule28AmendmentFixture (L12659)
- def Rule29Rule25BarClosureCompliant (L13134)
- def Rule25Rule29BareJoinderCompliant (L13150)
- theorem rule25_rule29_bare_joinder_closes_pleadings (L13157)
- def rule29BareJoinderClosureFixture (L13167)
- def rule29Rule25BarClosureFixture (L13185)
- structure Rule26PleadingRecessClock (L13539)
- def Rule26PleadingClockCompliant (L13544)
- theorem rule26_recess_days_are_excluded_from_pleading_periods (L13548)
- theorem rule26_counted_days_do_not_exceed_calendar_days (L13554)
- def Rule27ExtensionNormativeForce (L13561)
- structure Rule28AmendmentCostConsequence (L13566)
- def Rule28AmendmentCostsCompliant (L13572)
- def Rule28CourtLeaveNormativeForce (L13576)
- def Rule30CourtRemedyNormativeForce (L13590)
**Rule/source references:** [Rule 26, source line 1970](../Uniform-Rules-of-Court.md#L1970)
**Rule 27 — extension, condonation and rule nisi revival discretion. Declarations:** 1  
- theorem rule27_extension_power_is_discretionary (L13563)
**Rule/source references:** [Rule 27, source line 1984](../Uniform-Rules-of-Court.md#L1984)
**Rule 28 — amendment costs and leave discretion. Declarations:** 2
- theorem rule28_notifying_party_bears_amendment_costs_unless_court_directs_otherwise (L13578)
- theorem rule28_court_leave_to_amend_is_discretionary (L13587)
**Rule/source references:** [Rule 28, source line 2006](../Uniform-Rules-of-Court.md#L2006)
**Rule 30 — irregular-proceeding remedial discretion. Declarations:** 1  
- theorem rule30_set_aside_or_other_remedy_is_discretionary (L13592)
**Rule/source references:** [Rule 30, source line 2076](../Uniform-Rules-of-Court.md#L2076)
**Proof boundary:** makes the 16 December–15 January Rule 26 exclusion explicit as a countable-day arithmetic invariant; records extension, condonation and rule nisi revival as discretionary court powers; records the notifying party's default liability for amendment costs subject to a contrary court direction and the discretionary nature of amendment leave; and expressly classifies Rule 30's set-aside/alternative remedial power as discretionary. Rule 26–30 models remain partial pending integration and adversarial timing/remedy coverage.
**Rule 29 — Rule 25 closure and trial set-down integration. Declarations:** 1
- theorem rule29_rule25_automatic_bar_closes_pleadings (L13140)
### lean/RuleSpecificModels.lean — Rule 50 — prosecution, cross-appeal lapse and hearing allocation
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 13  
- structure Rule50AppealProsecutionAndCrossAppeal2026 (L32499)
- def ValidRule50AppealProsecutionAndCrossAppeal2026 (L32510)
- theorem rule50_appeal_not_prosecuted_within_sixty_days_lapses (L32534)
- theorem rule50_prosecution_of_appeal_prosecutes_noted_cross_appeal (L32543)
- theorem rule50_cross_appeal_lapses_after_twenty_days_without_hearing_application (L32552)
- theorem rule50_timely_cross_appeal_hearing_application_preserves_cross_appeal (L32563)
- structure Rule50HearingAllocationAndReciprocalSetDown2026 (L32571)
- def ValidRule50HearingAllocationAndReciprocalSetDown2026 (L32585)
- theorem rule50_registrar_must_wait_for_record_compliance_before_setdown (L32601)
- theorem rule50_hearing_date_requires_forty_days_or_written_consent (L32608)
- theorem rule50_setdown_notice_requires_twenty_days_to_parties_and_clerk (L32616)
- theorem rule50_appeal_setdown_notice_also_sets_down_pending_cross_appeal (L32624)
- theorem rule50_cross_appeal_setdown_notice_also_sets_down_pending_appeal (L32632)
**Proof boundary:** adds the 60-day appeal prosecution/lapse condition; the automatic prosecution of a duly noted cross-appeal when the main appeal is prosecuted; the 20-day post-lapse cross-appeal hearing-date preservation route; the registrar's prohibition on assigning a hearing date before Rule 50(7)(a)–(c) compliance; the 40-day minimum hearing lead time subject to written consent of all parties; the 20-day written set-down notice to parties and originating clerk; and reciprocal set-down effect for a pending appeal/cross-appeal. This is a source-bounded extension, not completion of Rule 50: record-content/version branches, heads-of-argument edges, urgent directions, full historical amendment proof, integrated date tests and independent review remain open.
### lean/RuleSpecificModels.lean — Rule 50 — current record delivery and omission safeguards
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 11  
- structure Rule50CurrentRecordDelivery2026 (L32824)
- def ValidRule50CurrentRecordDelivery2026 (L32838)
- theorem rule50_ejustice_record_must_be_filed_and_served_electronically (L32852)
- theorem rule50_offline_record_requires_two_registrar_copies (L32859)
- theorem rule50_additional_offline_copies_require_registrar_request_and_judge_count (L32866)
- structure Rule50RecordOmissionAndSpecialCase2026 (L32875)
- def ValidRule50RecordOmissionAndSpecialCase2026 (L32891)
- theorem rule50_merits_affecting_formal_documents_cannot_be_omitted (L32909)
- theorem rule50_other_record_omissions_require_no_merits_bearing_and_filed_written_consent (L32917)
- theorem rule50_court_may_require_entire_original_record (L32926)
- theorem rule50_special_case_requires_exclusive_point_of_law_and_party_agreement (L32933)
**Proof boundary:** models the substituted electronic/offline record delivery branches; the registrar-requested additional offline copies for appeals heard by more than two judges; completeness, index, certification and retained record-format requirements; omission of formal documents only where they do not affect the merits and with an omission list; written, signed and filed party consent for other omissions with no bearing on the appeal point; the court's power to require the entire original record; and the exclusive-point-of-law/party-agreement special-case route. This does not close the historical version chain, detailed positive/negative copy-count tests, the heads-of-argument/urgent-direction branches or independent review.
### lean/RuleSpecificModels.lean — Rule 50 — heads of argument and urgent directions
**Rule/source references:** [Rule 50, supplied source lines 5042–5165](../Uniform-Rules-of-Court.md#L5042-L5165); [GN R.6975/2025 current Rule 50 overlay](../AMENDMENT_REGISTER.md#L26); [current Rule 50 version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 9  
- structure Rule50HeadsOfArgument2026 (L32963)
- def ValidRule50HeadsOfArgument2026 (L32972)
- theorem rule50_appellant_heads_and_authorities_due_fifteen_days_before_hearing (L32981)
- theorem rule50_respondent_heads_and_authorities_due_ten_days_before_hearing (L32988)
- theorem rule50_three_additional_heads_copies_required_when_ejustice_unavailable (L32995)
- structure Rule50UrgentAppealDirection2026 (L33003)
- def ValidRule50UrgentAppealDirection2026 (L33012)
- theorem rule50_urgent_direction_requires_consultation_and_time_and_manner (L33020)
- theorem rule50_non_merits_formal_documents_must_be_omitted (L33211)
**Proof boundary:** captures the appellant's 15-day and respondent's 10-day heads/authorities delivery requirements; the three additional registrar copies for each party only when e-Justice is not operational; and the Judge President's discretionary urgent-treatment direction, conditioned on consultation and specification of disposal time and manner. This does not certify the full Rule 50 history or close the remaining integrated date, exception, source-image and independent-review work.
### lean/RuleSpecificModels.lean — Rule 49A — historical local-division routing version boundary
**Rule/source references:** [Rule 49A, supplied historical source lines 4986–5041](../Uniform-Rules-of-Court.md#L4986-L5041); [GN R.6975/2025 current-version summary](CURRENT_RULE_SOURCE_BASELINE.md); [GN R.6975/2025 source record](../AMENDMENT_REGISTER.md#L26).
**Declarations:** 6  
- inductive Rule49ARoutingVersion2026 (L33314)
- structure Rule49ALocalDivisionRouting2026 (L33319)
- def ValidRule49ALocalDivisionRouting2026 (L33327)
- theorem rule49a_current_2026_version_does_not_carry_historical_local_division_routing (L33340)
- theorem rule49a_historical_full_court_direction_requires_dpp_and_appellant_notice (L33347)
- theorem rule49a_historical_no_full_court_direction_requires_provincial_registrar_notice (L33364)
**Proof boundary:** retains the historical Rule 49A(1)(c) Witwatersrand Local Division routing as a pre-30 January 2026 version, including the Judge President's full-court direction and the alternative registrar notification routes. The 2026 current version explicitly does not carry that historical routing obligation. Positive historical branches and a negative current-version case are executable. This does not complete the remaining Rule 49A statutory exceptions or independent source/practitioner review.
### lean/RuleSpecificModels.lean — Rule 49A(1)(b) — opaque section 316(5)(b) dependency
**Rule/source references:** [GN R.6975/2025 Rule 49A amendment, Gazette p. 34](../AMENDMENT_REGISTER.md#L26); [current Rule 49A version summary](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 3  
- structure Rule49ASection3165bRecordGate2026 (L33436)
- def ValidRule49ASection3165bRecordGate2026 (L33440)
- theorem rule49a_section3165b_condition_required_for_full_court_record_route (L33446)
**Proof boundary:** makes the express Rule 49A(1)(b) “subject to section 316(5)(b)” dependency visible as an opaque premise only when the section 315(3) full-court record route is invoked. The contents of the Criminal Procedure Act provision are not imported or assumed. Positive, negative and inapplicable-route examples are included. The external statutory condition remains unresolved within the user's source boundary until that instrument is directly included in the repository's authorised source documentation.
### lean/RuleSpecificModels.lean — Rule 52(1)(c) — section 319 abbreviated/full record boundary
**Rule/source references:** [Rule 52, supplied source lines 5225–5280](../Uniform-Rules-of-Court.md#L5225-L5280); [GN R.6975/2025 Rule 52 current-version overlay](CURRENT_RULE_SOURCE_BASELINE.md); [amendment source record](../AMENDMENT_REGISTER.md#L26).
**Declarations:** 4  
- structure Rule52Section319AbbreviationAndWholeRecord2026 (L33725)
- def ValidRule52Section319AbbreviationAndWholeRecord2026 (L33733)
- theorem rule52_section319_without_agreed_abbreviation_transmits_whole_record (L33744)
- theorem rule52_supreme_court_call_for_whole_section319_record_must_be_satisfied (L33751)
**Proof boundary:** models the full-record default where appellant and State have not agreed to an abbreviated record; the agreement, sufficiency and certification conditions for an abbreviated record; the Supreme Court of Appeal's retained power to call for the whole record; and the obligation to transmit the whole record when that power is exercised. The existing six-copy sections 316/318 route is unchanged. Positive and negative branch witnesses are executable. Rule 52 remains Partial pending full historical source/version proof, all copy/fee exceptions and independent review.
### lean/RuleSpecificModels.lean — Rule 54(5) — Circuit Court registrar-office exception
**Declarations:** 1  
- def rule54CircuitCourtSubpoenaFixture (L33985)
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
- structure Rule70ScopeIndemnityAndCopying (L34171)
- def Rule70ScopeIndemnityAndCopyingCompliant (L34206)
- def rule70ScopeCopyingFixture (L34240)
- theorem rule70_taxing_master_scope_excludes_other_empowered_officer (L34275)
- theorem rule70_earlier_mandate_preserves_prior_taxation_provisions (L34284)
- theorem rule70_requested_taxation_material_must_be_necessary (L34291)
- theorem rule70_vat_addition_requires_chargeability (L34298)
**Proof boundary:** models the bill's litigious-work/attorney-capacity scope and the exclusion where another officer is empowered to tax; preservation of prior taxation provisions for work pursuant to a pre-promulgation mandate; the taxing master's discretionary call for necessary records; the necessary/proper indemnity threshold and enumerated exclusions against the opposing party; VAT only where chargeable; prohibition of unnecessary brief duplication; discretionary copying only for documents reasonably required; reduction/disallowance where printed forms could reasonably reduce copying; separate remuneration for each necessarily engaged attorney for work necessarily done; and the 250-word page minimum excluding First Schedule forms, counting each four figures as one word. Tests cover each conditional boundary, including the 16-figure/246-word and 15-figure/246-word page edge. This does not prove the appended tariff's item rates or historical/current rate transition; those remain separately open. Sole source is Rule 70 and its inline annotations in Uniform-Rules-of-Court.md; no external authority has been added.

### lean/RuleSpecificModels.lean — Rule 70(10) — historical tariff date transitions
**Rule/source references:** [Rule 70(10) and its inline amendment annotations, supplied source lines 6675–6686](../Uniform-Rules-of-Court.md#L6675-L6686).
**Declarations:** 8  
- inductive Rule70HistoricalTariffTreatment (L34383)
- def rule70HistoricalTariffTreatmentForAct (L34390)
- theorem rule70_act_on_1989_commencement_date_uses_prior_tariff (L34404)
- theorem rule70_act_after_1989_commencement_receives_seventy_percent_increase (L34408)
- theorem rule70_act_on_1991_commencement_date_remains_in_seventy_percent_period (L34412)
- theorem rule70_act_after_1991_commencement_receives_one_hundred_percent_increase (L34416)
- theorem rule70_act_on_1993_tariff_change_date_remains_in_prior_period (L34420)
- theorem rule70_act_after_1993_tariff_change_uses_r974_tariff_only (L34424)
**Proof boundary:** classifies the historical treatment of an act by the act's date: the prior tariff through 10 March 1989; 70% increase after that commencement date; 100% increase after 1 November 1991; and only the R974 tariff for acts after 1 July 1993. Exact-day and first-day-after boundary theorems prove the transitions. This models the express Rule 70(10) historical treatment only; it does not reconstruct missing tariff schedules or prove the monetary value of any historical item. Sole source is Rule 70(10) and the inline amendment annotations in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff Sections A–D and F — fixed-rate item catalogue
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
**Declarations:** 6  
- inductive Rule70AttorneyTariffUnit (L34431)
- inductive Rule70AttorneyTariffFixedItem (L34440)
- def rule70AttorneyTariffFixedRateCents (L34462)
- def rule70AttorneyTariffFixedUnit (L34542)
- theorem rule70_attorney_tariff_fixed_rates_are_source_exact (L34556)
- theorem rule70_attorney_tariff_fixed_units_are_source_exact (L34588)
**Proof boundary:** records the fixed per-unit amounts and charging units for Section A items 1–9; Section B items 1–3; Section C items 1–2; Section D items 1, 2 and 7; and Section F items 1–2. Rates are represented in cents to avoid floating-point ambiguity. The catalogue deliberately does not invent entries for the source's omitted/ellipsis Section D item 4, and does not flatten discretionary, percentage, actual-cost, cross-rule or conditional items into fixed amounts. Those special tariff rules remain outstanding.

### lean/RuleSpecificModels.lean — Rule 70 appended tariff — variable, discretionary and bill-of-costs conditions
**Rule/source references:** [Rule 70 appended Tariff of Fees of Attorneys, supplied source lines 6688–6942](../Uniform-Rules-of-Court.md#L6688-L6942).
**Declarations:** 5  
- def rule70FiveMinuteUnits (L34623)
- structure Rule70AttorneyTariffSpecialConditions (L34626)
- def Rule70AttorneyTariffSpecialConditionsCompliant (L34695)
- theorem rule70_five_minute_or_part_units_round_up (L34781)
- def rule70AttorneyTariffSpecialFixture (L34793)
**Proof boundary:** formalises the Section A item 11 travel/waiting cap and necessary reasonable conveyance; Section D item 3 actual telephone cost plus attorney/candidate five-minute-or-part units; Section D item 5 witness expense and preparation-fee conditions; Section D item 6 15% increase only under a Rule 67A(4)(a) costs order and as allowed at taxation; Section E item 1's 11% bill-drawing fee and its taxed/untaxed base; Section E item 2's 11%/6%/3% progressive taxation-attendance bands; Section E item 3 third-party drafting certificate, refusal/denial triggers and strict greater-than-20% item-or-amount threshold; and the R322 minimum for each of items 1 and 2. Tests include five-minute rounding, travel caps, telephone arithmetic, witness preparation, 15% uplift, percentage and minimum-fee boundaries. Source is only the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — Rule 70 tariff Rule 69 cross-reference and Section B notes
**Rule/source references:** [Rule 70 appended Tariff, Sections A item 10 and B items 1–3, supplied source lines 6690–6812](../Uniform-Rules-of-Court.md#L6690-L6812).
**Declarations:** 4  
- structure Rule70AttorneyTariffCrossReferenceAndSectionB (L35223)
- def Rule70AttorneyTariffCrossReferenceAndSectionBCompliant (L35235)
- theorem rule70_section_b_attorney_work_uses_section_b_not_rule_69 (L35249)
- def rule70AttorneyTariffCrossReferenceFixture (L35256)
**Proof boundary:** Section A item 10 applies the Rule 69 tariff where an attorney appears or performs another advocate function under the Legal Practice Act. Section B Note 2 gives precedence to the Section B fee where an attorney performs work listed in Section B, and excludes the Rule 69 fee for that work. Section B Note 1 requires the number of dispatched letters and total amount charged to be specified; individual particulars need not be itemised, and the underlying papers must be available for inspection by the opposing party and taxing officer if correctness is disputed. Sole source is the appended tariff in Uniform-Rules-of-Court.md.

### lean/RuleSpecificModels.lean — GN R.6753/2025 Rule 70 replacement tariff overlay — effective 28 November 2025
**Rule/source references:** [GN R.6753/2025, GG 53572, 24 October 2025, as recorded in the repository's amendment/source documentation](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 5  
- inductive Rule70AttorneyTariffVersion (L34480)
- def rule70AttorneyTariffRateCents (L34485)
- def rule70TelephoneTimeRateCents (L34506)
- def rule70MinimumBillFeeCents (L34514)
- theorem rule70_november_2025_replacement_tariff_rates_are_source_exact (L35306)
**Proof boundary:** preserves the 4 July 2025 base tariff and adds a separately named 28 November 2025 version. The replacement overlay records Section A attorney/candidate rates R440/R137 per quarter-hour; Section B R177/R440/R177 per page; Section C R89 per page and R440/R137 per quarter-hour; Section D R8 per A4 page, R440/R137 per quarter-hour, R148/R45 per five minutes and R2 per upload page; Section E minimum R350 per item for items 1 and 2; and Section F R874 per warrant and R219 per reissue. The 15% Section D6 uplift and Section E percentage bands are unchanged. Tests prove all fixed-rate item identities, telephone rates, minimum fee, travel cap, telephone calculation and minimum-fee boundary under the November 2025 version. The source-confirmed Section D4 ellipsis remains unfilled. Source is the GN R.6753 amendment fact record already included in AMENDMENT_REGISTER.md and CURRENT_RULE_SOURCE_BASELINE.md; no additional source introduced.




### lean/RuleSpecificModels.lean — Rule 70 tariff item-specific work and document conditions
**Rule/source references:** [Rule 70 appended tariff, Sections B–D](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 4  
- structure Rule70AttorneyTariffWorkScope (L35428)
- def Rule70AttorneyTariffWorkScopeCompliant (L35455)
- def rule70AttorneyTariffWorkScopeFixture (L35480)
- theorem rule70_tariff_work_scope_requires_item_specific_work (L35507)
**Proof boundary:** separates necessary-copy, paper-only scanning, arranged translation, checked/verified/described portal upload, formal-document exclusions, necessary-document, letter, perusal and sorting/pagination conditions. The entries are indexed to the existing Rule 70 text and GN R.6753 source facts already documented in the repository.
### lean/RuleSpecificModels.lean — Rule 70 Section E percentage-fee arithmetic
**Rule/source references:** [Rule 70 appended tariff, Section E items 1–2](../Uniform-Rules-of-Court.md); [GN R.6753/2025 tariff facts](../AMENDMENT_REGISTER.md#gn-r6753-tariff-facts-extracted); [current Rule source baseline](CURRENT_RULE_SOURCE_BASELINE.md).
**Declarations:** 3  
- def rule70SectionEBillDrawingFeeHundredthsOfCent (L34522)
- def rule70SectionETaxationAttendanceFeeHundredthsOfCent (L34526)
- theorem rule70_section_e_percentage_fees_are_exact_piecewise_amounts (L34532)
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
- theorem rule32_application_includes_associated_interest_and_costs_if_claimed (L13800)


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
- theorem rule33_party_application_requires_separate_disposal_unless_inconvenient (L13859)
- theorem rule33_separate_question_requires_pending_action_and_convenience (L13867)
- structure Rule33DecisionConsequences (L13873)
- def Rule33DecisionConsequencesCompliant (L13878)
- structure Rule33AgreedLawQuestion (L13896)
- def Rule33AgreedLawQuestionCompliant (L13903)



### lean/RuleSpecificModels.lean — Rule 34 comprehensive safeguards

**Rule/source references:** [Rule 34, supplied source lines 2398–2490](../Uniform-Rules-of-Court.md#L2397-L2477).

**Proof boundary:** covers the notice content, acceptance, enforcement, alternate notice-address, without-prejudice, costs and disclosure-sanction conditions directly stated in Rule 34.

**Declarations:** 5
- structure Rule34ComprehensiveSafeguards (L14004)
- def Rule34ComprehensiveSafeguardsCompliant (L14044)
- theorem rule34_notice_requires_all_parties_and_costs_disclosure (L14078)
- theorem rule34_late_acceptance_requires_written_consent_or_court_order_and_fair_conditions (L14087)
- theorem rule34_without_prejudice_offer_is_not_disclosed_before_judgment (L14098)


### lean/RuleSpecificModels.lean — Rule 34A further-application and adjustment models

**Rule/source references:** [Rule 34A, supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Proof boundary:** captures good cause for further applications, the reasonable-proportion ceiling on interim payments, and final adjustment/recovery routes in Rule 34A(3)–(10).

**Declarations:** 9
- structure Rule34AFurtherApplication (L14273)
- def Rule34AFurtherApplicationPermitted (L14278)
- theorem rule34a_further_application_requires_good_cause (L14282)
- structure Rule34AQuantifiedPayment (L14289)
- def Rule34AQuantifiedPaymentCompliant (L14299)
- theorem rule34a_interim_payment_must_not_exceed_reasonable_proportion_cap (L14307)
- structure Rule34AFinalAdjustment (L14315)
- def Rule34AFinalAdjustmentCompliant (L14326)
- theorem rule34a_adjustment_requires_prior_payment_or_order_and_court_order (L14336)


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
- structure Rule36SecondMedicalExamination (L14414)
- def Rule36SecondMedicalExaminationPermitted (L14420)
- theorem rule36_second_medical_examination_is_final_and_requires_necessity (L14427)
- structure Rule36DeathClaimantExamination (L14436)
- def Rule36DeathClaimantExaminationRequired (L14442)
- structure Rule36PropertyInspection (L14448)
- def Rule36PropertyInspectionCompliant (L14461)
- theorem rule36_property_inspection_availability_is_capped_at_ten_days (L14472)


### lean/RuleSpecificModels.lean — Rule 36 conditional objections and report requirements

**Rule/source references:** [Rule 36(2)–(8), supplied source lines 2725–2850](../Uniform-Rules-of-Court.md#L2725-L2850).

**Proof boundary:** distinguishes objection-specific alternatives and confirms that examination reports are written and state results/opinions.

**Declarations:** 3
- theorem rule36_place_date_or_time_objection_requires_alternative (L14395)
- theorem rule36_expense_objection_requires_increased_amount_particulars (L14403)
- theorem rule36_report_must_be_written_and_contain_results_and_opinions (L14506)


### lean/RuleSpecificModels.lean — Rule 37 pre-trial minutes and judge conference

**Rule/source references:** [Rule 37(2)–(11), supplied source lines 2851–2965](../Uniform-Rules-of-Court.md#L2851-L2965).

**Proof boundary:** corrects defendant notice as a fallback after plaintiff default, routes disagreement over conference arrangements to the Registrar, expands the minutes checklist through Rule 37(6)(l), and represents judge-conference confidentiality, directions and minute filing.

**Declarations:** 7
- theorem rule37_defendant_notice_is_fallback_after_plaintiff_default (L14630)
- theorem rule37_disagreement_on_conference_arrangements_goes_to_registrar (L14638)
- structure Rule37PreTrialMinutesContent (L14677)
- def Rule37PreTrialMinutesContentCompliant (L14692)
- theorem rule37_minutes_require_referee_and_document_proof_record (L14708)
- structure Rule37JudgeConferenceSafeguards (L14716)
- def Rule37JudgeConferenceSafeguardsCompliant (L14730)


### lean/RuleSpecificModels.lean — Rule 38 commission and audiovisual evidence proofs

**Rule/source references:** [Rule 38(2)–(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** records commission subpoenas within the Republic, oral examination and cross-examination alternatives, and the audiovisual court-order gateway.

**Declarations:** 2
- theorem rule38_commission_within_republic_allows_witness_subpoena (L14891)
- theorem rule38_commission_oral_evidence_requires_presence_and_cross_examination (L14898)


### lean/RuleSpecificModels.lean — Rule 38 audiovisual order proof

**Rule/source references:** [Rule 38(9), supplied source lines 3257–3383](../Uniform-Rules-of-Court.md#L3257-L3383).

**Proof boundary:** requires a court order and directions for the taking and recording of audiovisual evidence.

**Declarations:** 1
- theorem rule38_audiovisual_evidence_requires_court_order_and_directions (L14870)


### lean/RuleSpecificModels.lean — Rule 40 registrar, opponent and costs distribution proofs

**Rule/source references:** [Rule 40(1)–(7), supplied source lines 3569–3659](../Uniform-Rules-of-Court.md#L3569-L3659).

**Proof boundary:** separates applicant eligibility from registrar referral, captures opponent's any-time on-notice challenge, and records sheriff-first then taxed practitioner-fee distribution.

**Declarations:** 0

### lean/RuleSpecificModels.lean — Rule 10 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 10 text and inline amendment annotations.
**Declarations:** 11  
- inductive Rule10ReliefMode (L36369)
- structure Rule10IntegratedJoinderFacts (L36376)
- def Rule10PlaintiffJoinderCompliant (L36392)
- def Rule10DefendantJoinderCompliant (L36398)
- def Rule10SeparateTrialPowerProperlyInvoked (L36402)
- theorem rule10_plaintiff_joinder_requires_individual_entitlement_and_common_question (L36407)
- theorem rule10_integrated_defendant_joinder_requires_common_question (L36416)
- theorem rule10_separate_trial_order_requires_party_application (L36423)
- structure Rule10JoinedProceedingDisposition (L36431)
- def Rule10DispositionWithinExpressPowers (L36448)
- theorem rule10_joined_plaintiff_costs_order_is_limited_to_costs_caused_by_joinder (L36467)

### lean/RuleSpecificModels.lean — Rule 11 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 11 text and inline amendment annotations.
**Declarations:** 5  
- structure Rule11ConsolidationFacts (L36477)
- def Rule11ConsolidationGateway (L36488)
- def Rule11ConsolidationConsequences (L36492)
- theorem rule11_consolidation_requires_application_notice_and_convenience (L36497)
- theorem rule11_consolidation_order_makes_actions_proceed_as_one (L36504)

### lean/RuleSpecificModels.lean — Rule 12 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 12 text and inline amendment annotations.
**Declarations:** 6  
- structure Rule12InterventionFacts (L36515)
- def Rule12InterventionGateway (L36525)
- def Rule12InterventionOrderValid (L36530)
- theorem rule12_intervention_requires_one_of_the_two_standing_bases (L36533)
- theorem rule12_intervention_requires_notice_to_all_parties (L36540)
- theorem rule12_leave_order_requires_intervention_application (L36546)

### lean/RuleSpecificModels.lean — Rule 13 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 13 text and inline amendment annotations.
**Declarations:** 8  
- structure Rule13PleadingRightsFacts (L36556)
- def Rule13PleadingRightsCompliant (L36569)
- def Rule13FurtherPleadingRolesCompliant (L36578)
- theorem rule13_third_party_pleading_preserves_defence_and_contestation_rights (L36585)
- theorem rule13_reconvention_is_confined_to_issuer_unless_rule24_applies (L36593)
- structure Rule13IntegratedSeparationOfThirdPartyIssues (L36605)
- def Rule13IntegratedSeparationOrderCompliant (L36612)
- theorem rule13_integrated_separation_order_requires_application_by_joined_party (L36619)

### lean/RuleSpecificModels.lean — Rule 14 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 14 text and inline amendment annotations.
**Declarations:** 7  
- structure Rule14AssociationMemberExtensionFacts (L36630)
- def Rule14AssociationMemberExtensionCompliant (L36645)
- def Rule14AssociationContinuationCompliant (L36657)
- def Rule14Rule21CrossReferenceCompliant (L36662)
- theorem rule14_association_member_liability_requires_form8_and_party_status (L36667)
- theorem rule14_disputed_association_member_status_may_be_determined_in_limine (L36678)
- theorem rule14_association_subrule12_carries_rule21_4_procedure (L36689)

### lean/RuleSpecificModels.lean — Rule 16 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 16 text and inline amendment annotations.
**Declarations:** 16  
- structure Rule16RepresentationAndWithdrawalFacts (L36735)
- def Rule16RepresentationCompliant (L36764)
- def Rule16PartyTerminationCompliant (L36770)
- def Rule16ServiceAddressEffectCompliant (L36782)
- def Rule16AttorneyWithdrawalCompliant (L36789)
- theorem rule16_withdrawal_requires_forthwith_notice_and_ten_day_address_period (L36802)
- theorem rule16_no_replacement_attorney_requires_local_service_address (L36812)
- structure Rule16AAmicusComprehensiveFacts (L36823)
- def Rule16AExtendedConstitutionalNoticeCompliant (L36852)
- def Rule16AExtendedConsentAdmissionCompliant (L36861)
- def Rule16AWithoutConsentApplicationCompliant (L36868)
- def Rule16AExtendedOppositionCompliant (L36878)
- def Rule16ACourtAdmissionOutcomeValid (L36884)
- theorem rule16a_constitutional_issue_requires_contemporaneous_notice (L36889)
- theorem rule16a_application_without_consent_requires_service_on_all_parties (L36897)
- theorem rule16a_opposition_requires_five_day_answering_affidavit (L36904)

### lean/RuleSpecificModels.lean — Rule 17 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 17 text and inline amendment annotations.
**Declarations:** 4  
- inductive Rule17ClaimKind (L36914)
- structure Rule17SummonsComprehensiveFacts (L36919)
- def Rule17SummonsCompliant (L36960)
- theorem rule17_combined_summons_response_period_is_twenty_days (L37000)

### lean/RuleSpecificModels.lean — Rule 18 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 18 text and inline amendment annotations.
**Declarations:** 7  
- structure Rule18PleadingComprehensiveFacts (L37013)
- def Rule18ExtendedSignatureCompliant (L37056)
- def Rule18PleadingContentCompliant (L37062)
- def Rule18NonComplianceConsequence (L37094)
- theorem rule18_contract_pleading_requires_written_copy_when_written (L37099)
- theorem rule18_personal_injury_damages_require_particularised_injury_and_disability (L37108)
- theorem rule18_noncompliance_is_irregular_step_and_engages_rule30 (L37117)

### lean/RuleSpecificModels.lean — Rule 31 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 31 text and inline amendment annotations.
**Declarations:** 13  
- structure Rule31ConsentBasedRescissionFacts (L37138)
- def Rule31ConsentBasedRescissionApplication (L37145)
- def Rule31ConsentBasedRescissionOrderCompliant (L37151)
- theorem rule31_form2b_rescission_requires_written_plaintiff_consent (L37156)
- theorem rule31_consent_rescission_order_requires_application (L37162)
- structure Rule31PaidRescissionHearingFacts (L37169)
- def Rule31PaidRescissionHearingCompliant (L37176)
- theorem rule31_paid_rescission_hearing_requires_ten_court_days_notice (L37184)
- inductive Rule31RegistrarPermittedAction (L37190)
- structure Rule31RegistrarDecisionFacts (L37199)
- def Rule31RegistrarDecisionCompliant (L37210)
- theorem rule31_registrar_must_refer_residential_execution_to_court (L37221)
- theorem rule31_registrar_default_judgment_requires_written_application (L37228)

### lean/RuleSpecificModels.lean — Rule 32 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 32 text and inline amendment annotations.
**Declarations:** 15  
- def Rule32ClaimClassificationCompliant (L37237)
- def Rule32IntegratedApplicationCompliant (L37241)
- theorem rule32_liquid_document_copy_required_only_for_liquid_document_claim (L37245)
- structure Rule32EvidenceRestrictionsFacts (L37252)
- def Rule32EvidenceRestrictionsCompliant (L37257)
- theorem rule32_plaintiff_evidence_is_confined_to_summary_judgment_affidavit (L37262)
- theorem rule32_cross_examination_is_not_permitted_on_rule32_evidence (L37268)
- structure Rule32HearingOutcomeFacts (L37274)
- def Rule32HearingOutcomeCompliant (L37288)
- theorem rule32_security_or_bona_fide_defence_requires_leave_and_continuation (L37304)
- theorem rule32_partial_defence_requires_leave_for_part (L37312)
- structure Rule32CostsFacts (L37319)
- def Rule32IntegratedCostsOrderCompliant (L37329)
- theorem rule32_stay_for_defendant_costs_requires_improper_application_or_known_defence (L37338)
- theorem rule32_attorney_client_costs_after_trial_require_unreasonable_defence (L37346)

### lean/RuleSpecificModels.lean — Rule 37 integrated additions
**Rule/source references:** [Supplied Uniform Rules of Court transcription](../Uniform-Rules-of-Court.md) — Rule 37 text and inline amendment annotations.
**Declarations:** 15  
- structure Rule37BAdministrativeArchivingFacts (L37363)
- def Rule37B24MonthPeriodExpired (L37383)
- def Rule37BWrittenSetDownApplicationWithin24Months (L37389)
- def Rule37BAdministrativeArchivingTrigger (L37397)
- def Rule37BNoticePeriodExpiredByArchiveDate (L37403)
- def Rule37BRegistrarNoticeCompliant (L37410)
- def Rule37BArchiveCompliant (L37416)
- def Rule37BExtensionApplicationPermitted (L37424)
- def Rule37BExtensionOrderCompliant (L37430)
- theorem rule37b_archiving_requires_one_of_the_two_24_month_failures (L37440)
- theorem rule37b_registrar_notice_must_be_written_and_precede_archiving (L37447)
- theorem rule37b_extension_requires_notice_and_no_prior_step (L37455)
- theorem rule37b_extension_order_requires_timetable_and_trial_setdown_deadline (L37463)
- theorem rule37b_extension_grant_requires_rule37a_referral (L37471)
- def rule37BRegressionFixture (L37498)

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
- structure Form2BCompletion2026 (L1887)
- def ValidForm2BCompletion2026 (L1894)
- def form2BCompleteFixture (L1899)
- theorem form2b_completion_accepts_consent_service_and_opposed_costs (L1905)
- theorem form2b_completion_rejects_missing_written_consent (L1908)
- theorem form2b_completion_rejects_missing_service_proof (L1912)
- theorem form2b_completion_rejects_costs_when_not_opposed (L1916)
- inductive Form2CApplicantCapacity (L1920)
- structure Form2CCompletion2026 (L1925)
- def ValidForm2CCompletion2026 (L1945)
- def form2CCompleteFixture (L1963)
- theorem form2c_completion_accepts_judgment_debtor_route (L1982)
- theorem form2c_completion_accepts_affected_person_with_reasons (L1985)
- theorem form2c_completion_rejects_affected_person_without_reasons (L1991)
- theorem form2c_completion_rejects_missing_payment_proof (L1995)
- theorem form2c_completion_rejects_missing_no_consent_reasons (L1999)
- theorem form2c_completion_rejects_both_costs_alternatives (L2003)
- theorem form2c_completion_accepts_costs_with_reasons (L2007)
- theorem form2c_completion_rejects_uncommissioned_affidavit (L2014)
**Rule/source references:** [Forms 2B and 2C, GN R.61/2019 working transcription and source record](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — Rule 31(6)(a) and Rule 31(6)(b) form headings and printed document requirements.
**Proof boundary:** checks only the prescribed form's document-completion statements: respondent written consent and proof of service for Form 2B; the alternative applicant-capacity route, affected-person reasons, judgment/annexure/payment facts, reasons for absent consent, mutually exclusive costs alternatives, sworn/affirmed affidavit, commissioner details and service proof for Form 2C. It does not interpret section 23A, establish statutory entitlement, or replace judicial discretion. The Act remains an opaque dependency under the source-boundary rule.

### lean/ScheduleFormCatalogue.lean — First Schedule Forms 9 and 10 — summons document-completion checks
**Declarations:** 15  
- structure Form9SummonsCompletion2026 (L2025)
- def ValidForm9SummonsCompletion2026 (L2035)
- def form9SummonsCompleteFixture (L2044)
- theorem form9_summons_completion_accepts_populated_notice (L2053)
- theorem form9_summons_completion_rejects_blank_notice_period (L2056)
- theorem form9_summons_completion_rejects_post_office_box_service_address (L2060)
- theorem form9_summons_completion_rejects_missing_cause_of_action (L2065)
- structure Form10CombinedSummonsCompletion2026 (L2069)
- def ValidForm10CombinedSummonsCompletion2026 (L2081)
- def form10CombinedSummonsCompleteFixture (L2093)
- theorem form10_combined_summons_completion_accepts_source_periods (L2104)
- theorem form10_combined_summons_completion_rejects_blank_notice_period (L2107)
- theorem form10_combined_summons_completion_rejects_non_twenty_day_pleading_period (L2111)
- theorem form10_combined_summons_completion_rejects_missing_particulars (L2116)
- theorem form10_combined_summons_completion_rejects_invalid_service_address (L2120)
**Rule/source references:** [Forms 9 and 10, GN R.1603/2021 working transcription and source record](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — the summons wording and Rule 19(3) address cross-reference printed in each form.
**Proof boundary:** validates completion of the form's party particulars, cause/relief statements, annexed particulars, positive variable notice-to-defend period, non-PO-box/non-*poste restante* service address, default warnings and sheriff service/return instructions. Form 10 additionally checks the printed 20-day pleading/exception/strike-out/counterclaim period. The variable notice period is deliberately not hard-coded. These are document checks, not a complete model of Rules 17–20 or a determination of whether service, default judgment or a pleading is legally effective.

### lean/ScheduleFormCatalogue.lean — First Schedule Forms 2 and 2(A) — notice-of-motion completion checks
**Declarations:** 14  
- structure Form2RegistrarNoticeCompletion2026 (L2131)
- def ValidForm2RegistrarNoticeCompletion2026 (L2139)
- def form2RegistrarNoticeCompleteFixture (L2147)
- theorem form2_registrar_notice_accepts_complete_application_notice (L2154)
- theorem form2_registrar_notice_rejects_missing_order_terms (L2157)
- theorem form2_registrar_notice_rejects_missing_supporting_affidavit (L2161)
- structure Form2ARespondentNoticeCompletion2026 (L2165)
- def ValidForm2ARespondentNoticeCompletion2026 (L2176)
- def form2ARespondentNoticeCompleteFixture (L2187)
- theorem form2a_respondent_notice_accepts_fifteen_day_response_period (L2197)
- theorem form2a_respondent_notice_rejects_wrong_answering_affidavit_period (L2200)
- theorem form2a_respondent_notice_rejects_missing_applicant_service_address (L2204)
- theorem form2a_respondent_notice_rejects_missing_opposition_service_address (L2208)
- theorem form2a_respondent_notice_rejects_missing_unopposed_hearing_details (L2212)
**Rule/source references:** [Current Forms 2 and 2(A), GN R.3/2016 working transcription](../forms/FORM_2_2A_17_CURRENT.md) — Gazette pp. 31–33 and printed Rule 6(5)(b) address cross-reference.
**Proof boundary:** Form 2 checks division/applicant, hearing date, at least one order term, supporting affidavit and applicant/attorney dating. Form 2(A) checks party identity, relief and supporting affidavit or required petition, both Rule 6(5)(b) address slots, opposition deadline, the printed 15-day answering-affidavit period, unopposed hearing details, and respondent/registrar service details. These are form-completion predicates only; no general application procedure or service validity theorem is claimed.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 11–15 — discovery-document completion checks
**Declarations:** 37  
- structure Form11DiscoveryAffidavitCompletion2026 (L2223)
- def ValidForm11DiscoveryAffidavitCompletion2026 (L2237)
- def form11DiscoveryAffidavitCompleteFixture (L2250)
- theorem form11_discovery_affidavit_accepts_completed_schedules (L2263)
- theorem form11_discovery_affidavit_rejects_unexplained_objection (L2266)
- theorem form11_discovery_affidavit_allows_no_objection_without_grounds (L2271)
- theorem form11_discovery_affidavit_allows_no_former_documents_when_second_schedule_is_accounted_for (L2277)
- theorem form11_discovery_affidavit_rejects_missing_second_schedule_account (L2284)
- theorem form11_discovery_affidavit_rejects_former_documents_without_disposition (L2289)
- theorem form11_discovery_affidavit_rejects_unsworn_affidavit (L2294)
- structure Form12Rule35NoticeCompletion2026 (L2298)
- def ValidForm12Rule35NoticeCompletion2026 (L2307)
- def form12Rule35NoticeCompleteFixture (L2315)
- theorem form12_rule35_notice_accepts_fifteen_day_notice (L2323)
- theorem form12_rule35_notice_rejects_wrong_response_period (L2326)
- theorem form12_rule35_notice_rejects_missing_custodian_instruction (L2330)
- theorem form12_rule35_notice_rejects_missing_compelling_order_warning (L2335)
- structure Form13NoticeToProduceCompletion2026 (L2340)
- def ValidForm13NoticeToProduceCompletion2026 (L2349)
- def form13NoticeToProduceCompleteFixture (L2357)
- theorem form13_notice_to_produce_accepts_five_day_period (L2365)
- theorem form13_notice_to_produce_rejects_wrong_period (L2368)
- theorem form13_notice_to_produce_rejects_undisclosed_documents (L2372)
- structure Form14InspectionOrObjectionCompletion2026 (L2376)
- def ValidForm14InspectionOrObjectionCompletion2026 (L2384)
- def form14InspectionOfferCompleteFixture (L2391)
- theorem form14_inspection_notice_accepts_inspection_alternative (L2398)
- theorem form14_inspection_notice_accepts_objection_with_grounds (L2401)
- theorem form14_inspection_notice_rejects_both_alternatives (L2409)
- theorem form14_inspection_notice_rejects_objection_without_grounds (L2413)
- theorem form14_inspection_notice_rejects_offer_without_place_hours_days (L2421)
- structure Form15PleadingDocumentNoticeCompletion2026 (L2426)
- def ValidForm15PleadingDocumentNoticeCompletion2026 (L2433)
- def form15PleadingDocumentNoticeCompleteFixture (L2440)
- theorem form15_pleading_document_notice_accepts_described_documents (L2446)
- theorem form15_pleading_document_notice_rejects_missing_source_document (L2449)
- theorem form15_pleading_document_notice_rejects_undisclosed_documents (L2454)
**Rule/source references:** [GN R.3397/2023 Forms 11–15 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md) — Gazette pp. 74–78 and the printed Rule 35(5) reference in Form 12.
**Proof boundary:** Form 11 accounts for both parts of the First Schedule and the Second Schedule, conditionally requires verified objection grounds and former-document date/disposition details, and requires the no-other-documents statement and oath/affirmation. Form 12 checks the printed 15-day response period, document categories, present/former possession details and compelling-order/costs warning. Form 13 checks the printed five-day production period and the affidavit/document/attorney particulars. Form 14 enforces exactly one of inspection offered or objection raised, with the corresponding place/hours/days or objection grounds. Form 15 checks the pleading/affidavit reference, document description and party/attorney details. These are document-completion predicates, not merits rulings or a complete Rule 35 model.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 16 and 18–20 — subpoena and execution-document checks
**Declarations:** 25  
- structure Form16CivilSubpoenaCompletion2026 (L2465)
- def ValidForm16CivilSubpoenaCompletion2026 (L2475)
- def form16CivilSubpoenaCompleteFixture (L2484)
- theorem form16_civil_subpoena_accepts_complete_witness_process (L2493)
- theorem form16_civil_subpoena_rejects_missing_privilege_instruction (L2496)
- theorem form16_civil_subpoena_rejects_missing_nonattendance_warning (L2501)
- structure Form18MovableExecutionWritCompletion2026 (L2506)
- def ValidForm18MovableExecutionWritCompletion2026 (L2516)
- def form18MovableExecutionWritCompleteFixture (L2525)
- theorem form18_movable_execution_writ_accepts_complete_warrant (L2534)
- theorem form18_movable_execution_writ_rejects_missing_judgment_amount (L2537)
- theorem form18_movable_execution_writ_rejects_missing_public_auction_direction (L2542)
- structure Form19MovableSecurityBondCompletion2026 (L2547)
- def ValidForm19MovableSecurityBondCompletion2026 (L2559)
- def form19MovableSecurityBondCompleteFixture (L2569)
- theorem form19_security_bond_accepts_unassigned_bond (L2580)
- theorem form19_security_bond_requires_assignment_witnesses_when_assigned (L2583)
- theorem form19_security_bond_accepts_completed_assignment (L2587)
- theorem form19_security_bond_rejects_missing_preservation_undertaking (L2593)
- structure Form20ImmovableAttachmentWritCompletion2026 (L2598)
- def ValidForm20ImmovableAttachmentWritCompletion2026 (L2607)
- def form20ImmovableAttachmentWritCompleteFixture (L2616)
- theorem form20_immovable_attachment_writ_accepts_complete_warrant (L2624)
- theorem form20_immovable_attachment_writ_rejects_missing_prior_writ_return (L2627)
- theorem form20_immovable_attachment_writ_rejects_missing_property_description (L2632)
**Rule/source references:** [GN R.3397/2023 Forms 16 and 18–20 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md) — Gazette pp. 78–82; Form 19 expressly identifies Rule 45(5).
**Proof boundary:** Form 16 checks witness, appearance, production/privilege instructions and the printed non-attendance warning. Form 18 checks the debtor, district, judgment amount/interest/costs, attachment/public-auction direction and payment/return instructions. Form 19 checks the writ/attached goods, debtor/surety, undertaking to preserve and produce the goods, estimated value, execution and conditional assignment/witness details. Form 20 checks the prior movable-writ return, judgment/costs, property description, sheriff district and Rule 45 proceeds direction. These are document-completion checks only; they do not certify the underlying writ, privilege claim, execution prerequisites or sale.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 20A and 21A — immovable-execution notices
**Declarations:** 13  
- structure Form20ANoticeOfAttachmentCompletion2026 (L2644)
- def ValidForm20ANoticeOfAttachmentCompletion2026 (L2655)
- def form20ANoticeOfAttachmentCompleteFixture (L2666)
- theorem form20a_notice_accepts_complete_attachment_notice (L2676)
- theorem form20a_notice_rejects_missing_inventory (L2679)
- theorem form20a_notice_rejects_missing_twenty_five_day_rule_notice (L2683)
- structure Form21ACancellationNoticeCompletion2026 (L2688)
- def ValidForm21ACancellationNoticeCompletion2026 (L2701)
- def form21ACancellationNoticeCompleteFixture (L2714)
- theorem form21a_cancellation_notice_accepts_report_and_requested_relief (L2726)
- theorem form21a_cancellation_notice_rejects_missing_sheriff_report (L2729)
- theorem form21a_cancellation_notice_rejects_missing_sale_date (L2733)
- theorem form21a_cancellation_notice_rejects_missing_purchaser_service_details (L2737)
**Rule/source references:** [Forms 20A and 21A, GN R.1272/2017 working transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — Gazette pp. 39–42; Form 20A reproduces Rule 46(8)(a)(iii), and Form 21A identifies Rule 46(11)(a).
**Proof boundary:** Form 20A checks parties, sheriff recipient, attached inventory, warrant/attachment statement, amount/costs, the printed 25-day further-conditions notice, execution-creditor preparation statement and sheriff signature/date. Form 21A checks the parties, property and auction date, judge-in-chambers cancellation/further-sale relief, attached sheriff report, sheriff particulars, and registrar/purchaser service details. These are form-completion checks; no conclusion is drawn that Rule 46 attachment or cancellation prerequisites are met.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 21 — current sale conditions, GN R.5560/2024
**Declarations:** 30  
- structure Form21CurrentSaleConditions2024 (L2749)
- def ValidForm21CurrentSaleConditions2024 (L2795)
- def form21CurrentSaleConditionsCompleteFixture (L2836)
- theorem form21_current_2024_accepts_permitted_deposit_and_filled_guarantee_period (L2881)
- theorem form21_current_2024_rejects_deposit_other_than_ten_percent (L2884)
- theorem form21_current_2024_rejects_superseded_bank_guaranteed_cheque_only_method (L2888)
- theorem form21_current_2024_requires_principal_disclosure_for_representative (L2893)
- theorem form21_current_2024_accepts_disclosed_representative_principal (L2897)
- theorem form21_current_2024_rejects_unfilled_guarantee_period (L2903)
- theorem form21_current_2024_requires_ten_day_conveyancer_charge_period (L2907)
- theorem form21_current_2024_rejects_minimum_bid_below_one_thousand_rands (L2912)
- theorem form21_current_2024_rejects_missing_rule46_sale_condition (L2917)
- theorem form21_current_2024_rejects_missing_bid_dispute_retender_condition (L2921)
- theorem form21_current_2024_rejects_missing_sheriff_bidder_solvency_condition (L2926)
- theorem form21_current_2024_rejects_missing_purchaser_default_cancellation_process (L2931)
- theorem form21_current_2024_rejects_missing_default_loss_recovery_condition (L2936)
- theorem form21_current_2024_rejects_missing_sheriff_commission_calculation (L2941)
- theorem form21_current_2024_requires_occupational_rental_if_purchaser_already_in_possession (L2946)
- theorem form21_current_2024_accepts_no_occupational_rental_if_not_in_possession (L2951)
- theorem form21_current_2024_requires_delay_interest_if_transfer_delayed_by_purchaser (L2957)
- theorem form21_current_2024_requires_insurance_terms_when_sheriff_demands (L2962)
- theorem form21_current_2024_requires_eviction_application_notice_when_purchaser_in_possession (L2967)
- theorem form21_current_2024_accepts_eviction_notice_and_rental_terms_when_in_possession (L2974)
- theorem form21_current_2024_rejects_missing_municipal_amounts (L2981)
- theorem form21_current_2024_requires_applicable_body_corporate_or_association_levies (L2986)
- theorem form21_current_2024_accepts_no_body_corporate_levy_when_not_applicable (L2992)
- theorem form21_current_2024_rejects_missing_transfer_costs (L2998)
- theorem form21_current_2024_rejects_missing_sheriff_conveyancer_replacement_condition (L3003)
- theorem form21_current_2024_rejects_missing_title_deed_servitude_terms (L3008)
- theorem form21_current_2024_rejects_missing_no_deficiency_condition (L3013)
**Rule/source references:** [Current Form 21 transcription](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627, effective 27 December 2024.
**Proof boundary:** the predicate now checks document completion across all 14 printed conditions: Rule 46 sale basis; venue/reserve/highest bidder; rand/minimum bid; disputed-bid reauction; sheriff mistake/bidder-solvency powers; purchaser signature/representative; deposit and balance guarantee; default/cancellation/loss recovery; commission and 10-day conveyancer-request charges; possession/occupational rent/risk/warranty; transfer and delay interest; insurance; title/diagram/servitudes/no-deficiency; and conveyancer appointment. Exact numeric and conditional tests are implemented for the specified periods, deposit, minimum bid, representative, possession, delay and insurance branches. The follow-on checklist also requires the purchaser-in-possession eviction application/affected-party notice under 8(c), separate municipal amounts, conditionally applicable body-corporate/association levies and transfer costs under 9(b), and the sheriff's conveyancer-replacement condition under 14. Seven further positive/negative or conditional theorems test those additions. Several conditions remain presence booleans rather than full monetary, rate, discretion or execution models. The positive fixture uses one day only as an arbitrary witness to a completed blank; the Gazette does not prescribe a one-day guarantee period. Separate executable workflow predicates now enforce the prerequisites for judicial cancellation/re-auction and loss-recovery judgment under 8(a)–(b), notice and possession prerequisites for the sheriff's discretionary eviction application under 8(c), and the performance-failure trigger for sheriff replacement of the execution creditor's conveyancer under 14. These event predicates do not turn any permissive power into an automatic duty.




### lean/ScheduleFormCatalogue.lean — Form 21 — executable default, eviction and conveyancer workflows
**Declarations:** 36  
- structure Form21DefaultRemedyWorkflow2024 (L3028)
- def ValidForm21DefaultRemedyWorkflow2024 (L3039)
- def form21DefaultRemedyWorkflowCompleteFixture (L3049)
- theorem form21_default_workflow_accepts_notice_report_and_judicial_remedies (L3059)
- theorem form21_default_workflow_rejects_cancellation_without_due_notice (L3063)
- theorem form21_default_workflow_rejects_cancellation_without_sheriff_report (L3068)
- theorem form21_default_workflow_rejects_reauction_without_cancellation (L3073)
- theorem form21_default_workflow_rejects_loss_judgment_without_aggrieved_creditor_application (L3078)
- theorem form21_default_workflow_rejects_loss_judgment_without_written_notice (L3083)
- structure Form21PossessionEvictionWorkflow2024 (L3088)
- def ValidForm21PossessionEvictionWorkflow2024 (L3095)
- theorem form21_eviction_workflow_rejects_application_without_possession (L3101)
- theorem form21_eviction_workflow_rejects_application_without_affected_party_notice (L3108)
- theorem form21_eviction_workflow_accepts_not_applying_when_not_in_possession (L3115)
- structure Form21ConveyancerReplacementWorkflow2024 (L3122)
- def ValidForm21ConveyancerReplacementWorkflow2024 (L3129)
- theorem form21_conveyancer_replacement_requires_original_appointment (L3136)
- theorem form21_conveyancer_replacement_requires_timeous_or_satisfactory_failure (L3143)
- theorem form21_conveyancer_replacement_not_mandatory_when_performance_satisfactory (L3150)
- structure Form21BidAndSheriffSafeguards2024 (L3167)
- def ValidForm21BidAndSheriffSafeguards2024 (L3180)
- def form21BidAndSheriffSafeguardsNeutralFixture (L3192)
- theorem form21_bid_and_sheriff_safeguards_accepts_no_dispute_or_mistake (L3205)
- theorem form21_bid_dispute_does_not_compel_reauction (L3209)
- theorem form21_bid_dispute_allows_reauction (L3214)
- theorem form21_reauction_after_bid_dispute_requires_dispute (L3220)
- theorem form21_sheriff_mistake_is_not_binding (L3225)
- theorem form21_sheriff_mistake_may_be_rectified (L3231)
- theorem form21_rectification_requires_sheriff_mistake (L3237)
- theorem form21_sheriff_may_provisionally_accept_suspect_bid (L3242)
- theorem form21_provisional_acceptance_requires_sheriff_suspicion (L3248)
- theorem form21_refusal_requires_sheriff_suspicion (L3253)
- theorem form21_sheriff_may_refuse_suspect_bid_and_reauction (L3258)
- theorem form21_refused_bid_may_not_be_both_refused_and_provisionally_accepted (L3265)
- theorem form21_provisional_satisfaction_requires_provisional_acceptance (L3272)
- theorem form21_reauction_after_refusal_requires_refusal (L3277)
**Rule/source references:** [GN R.5560/2024, GG 51627, Form 21 conditions 4, 5(a)–(c), 8(a)–(c) and 14](../forms/FORM_21_CURRENT_2024.md); [Rule 46, source transcription](../Uniform-Rules-of-Court.md#L5000)
**Proof boundary:** event predicates preserve the distinction between printed conditions and events actually occurring. Conditions 4 and 5 now encode the optional re-auction after a bid dispute, non-binding effect and optional rectification of a sheriff's selling mistake, the suspicion threshold for refusing/provisionally accepting a bid, and the optional re-auction after refusal. Conditions 8(a)–(c) retain the default/report/notice, creditor-application and eviction-notice prerequisites; condition 14 retains the appointment and performance-failure gate for sheriff replacement. These are executable prerequisites, not predictions that a judge or sheriff will exercise a discretionary power.
### lean/ScheduleFormCatalogue.lean — Second Schedule Forms A, B, C, E, F, H, I and J — writ/bond/certificate completion checks
**Declarations:** 42  
- structure SecondScheduleFormACompletion2026 (L3290)
- def ValidSecondScheduleFormACompletion2026 (L3301)
- def secondScheduleFormACompleteFixture (L3311)
- theorem second_schedule_form_a_accepts_complete_provisional_sentence_writ (L3321)
- theorem second_schedule_form_a_rejects_missing_restitution_security_condition (L3324)
- structure SecondScheduleFormBCompletion2026 (L3329)
- def ValidSecondScheduleFormBCompletion2026 (L3340)
- def secondScheduleFormBCompleteFixture (L3350)
- theorem second_schedule_form_b_accepts_complete_immovable_writ (L3360)
- theorem second_schedule_form_b_rejects_missing_special_executable_order (L3363)
- structure SecondScheduleFormCDeRestituendoBond2026 (L3368)
- def ValidSecondScheduleFormCDeRestituendoBond2026 (L3378)
- def secondScheduleFormCCompleteFixture (L3388)
- theorem second_schedule_form_c_accepts_two_month_appearance_condition (L3397)
- theorem second_schedule_form_c_rejects_wrong_appearance_period (L3400)
- theorem second_schedule_form_c_rejects_missing_reversal_condition (L3404)
- structure SecondScheduleFormEjectmentWrit2026 (L3409)
- def ValidSecondScheduleFormEjectmentWrit2026 (L3418)
- def secondScheduleFormEjectmentCompleteFixture (L3426)
- theorem second_schedule_form_e_accepts_complete_ejectment_writ (L3434)
- theorem second_schedule_form_e_rejects_missing_premises (L3437)
- structure SecondScheduleFormFContemptCommitment2026 (L3441)
- def ValidSecondScheduleFormFContemptCommitment2026 (L3451)
- def secondScheduleFormFCompleteFixture (L3461)
- theorem second_schedule_form_f_accepts_complete_commitment_writ (L3470)
- theorem second_schedule_form_f_rejects_missing_contempt_omission (L3473)
- structure SecondScheduleFormHAttachmentJurisdiction2026 (L3478)
- def ValidSecondScheduleFormHAttachmentJurisdiction2026 (L3488)
- def secondScheduleFormHCompleteFixture (L3498)
- theorem second_schedule_form_h_accepts_attachment_writ (L3507)
- theorem second_schedule_form_h_rejects_missing_writ_warning (L3510)
- structure SecondScheduleFormIAuthentication2026 (L3515)
- def ValidSecondScheduleFormIAuthentication2026 (L3525)
- def secondScheduleFormICompleteFixture (L3535)
- theorem second_schedule_form_i_accepts_authentication_certificate (L3544)
- theorem second_schedule_form_i_requires_commissioner_clause_when_applicable (L3547)
- theorem second_schedule_form_i_accepts_commissioner_clause_when_applicable (L3552)
- structure SecondScheduleFormJForeignServiceCertificate2026 (L3558)
- def ValidSecondScheduleFormJForeignServiceCertificate2026 (L3567)
- def secondScheduleFormJCompleteFixture (L3576)
- theorem second_schedule_form_j_accepts_complete_foreign_service_certificate (L3584)
- theorem second_schedule_form_j_rejects_missing_proof_of_service (L3587)
**Rule/source references:** [GN R.3397/2023 Second Schedule Forms A, B, C, E, F, H, I and J working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md), Gazette pp. 85–92.
**Proof boundary:** Form A checks the provisional-sentence movable writ, amounts, costs and restitution-security condition. Form B checks the specially executable immovable property, sentence/date, amounts/costs and restitution-security condition. Form C checks the *de restituendo* bond and the printed two-month appearance condition. Form E checks the ejectment order, parties, premises and peaceable-entry direction. Form F checks the contempt order/decree, omission particulars, detention period, certified writ and prison-custody directions. Form H checks the attachment-for-jurisdiction writ, property/respondent/cause details and the warning that an order alone is insufficient without a writ. Form I checks the registrar's authentication certificate and conditionally includes the Commissioner-for-Oaths clause. Form J checks the foreign-service request, process, proof/verification, division-practice certification and taxing-officer cost certification. No merits or jurisdictional precondition is decided. Second Schedule Form D remains at field-inventory level.


### lean/ScheduleFormCatalogue.lean — First Schedule Forms 1, 3, 7 and 8 — civil process completion checks
**Declarations:** 26  
- structure Form1EdictalCitationCompletion2026 (L3599)
- def ValidForm1EdictalCitationCompletion2026 (L3609)
- def form1EdictalCitationCompleteFixture (L3618)
- theorem form1_edictal_citation_accepts_populated_publication_period (L3627)
- theorem form1_edictal_citation_rejects_unstated_publication_period (L3630)
- theorem form1_edictal_citation_rejects_missing_unknown_whereabouts_statement (L3634)
- structure Form3ProvisionalSentenceSummonsCompletion2026 (L3639)
- def ValidForm3ProvisionalSentenceSummonsCompletion2026 (L3652)
- def form3ProvisionalSentenceSummonsCompleteFixture (L3665)
- theorem form3_provisional_sentence_summons_accepts_complete_claim_and_hearing (L3677)
- theorem form3_provisional_sentence_summons_rejects_missing_supporting_instrument (L3681)
- theorem form3_provisional_sentence_summons_rejects_missing_restitution_security_right (L3686)
- structure Form7ThirdPartyNoticeCompletion2026 (L3691)
- def ValidForm7ThirdPartyNoticeCompletion2026 (L3702)
- def form7ThirdPartyNoticeCompleteFixture (L3712)
- theorem form7_third_party_notice_accepts_populated_periods (L3722)
- theorem form7_third_party_notice_rejects_missing_annexed_grounds (L3725)
- theorem form7_third_party_notice_rejects_non_twenty_day_plea_period (L3730)
- theorem form7_third_party_notice_rejects_invalid_service_address (L3734)
- structure Form8AllegedPartnerNoticeCompletion2026 (L3739)
- def ValidForm8AllegedPartnerNoticeCompletion2026 (L3750)
- def form8AllegedPartnerNoticeCompleteFixture (L3761)
- theorem form8_alleged_partner_notice_accepts_ten_day_period (L3771)
- theorem form8_alleged_partner_notice_rejects_wrong_notice_period (L3774)
- theorem form8_alleged_partner_notice_rejects_invalid_service_address (L3778)
- theorem form8_alleged_partner_notice_rejects_missing_consequence_warning (L3783)
**Rule/source references:** [GN R.3397/2023 First Schedule Forms 1, 3, 7 and 8 working transcription](../forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md), Gazette pp. 68–74.
**Proof boundary:** Form 1 checks edictal-citation identity/unknown-whereabouts wording, summons claims, variable publication period, warning and service address. Form 3 checks provisional-sentence claim/interest/supporting instrument, immediate payment, hearing and affidavit/defence instructions, signature/agent-authority challenge, provisional-sentence warning, restitution security and sheriff return. Form 7 checks the third-party grounds/annexure, variable notice-to-defend period, excluded postal service address and printed 20-day plea period. Form 8 checks alleged partnership period, 10-day notice, filing/service, service address and stated consequences. These are document-completion checks, not a model of edictal-citation authorisation or the substantive provisional-sentence/third-party/partnership liability tests.


### lean/ScheduleFormCatalogue.lean — Second Schedule Form D — ownership and encumbrances certificate
**Declarations:** 10  
- structure SecondScheduleFormDOwnershipCertificate2026 (L3796)
- def ValidSecondScheduleFormDOwnershipCertificate2026 (L3810)
- def secondScheduleFormDOwnershipCertificateCompleteFixture (L3823)
- theorem second_schedule_form_d_accepts_complete_ownership_certificate (L3836)
- theorem second_schedule_form_d_rejects_missing_encumbrance_account (L3840)
- theorem second_schedule_form_d_accepts_no_encumbrances_without_separate_list (L3845)
- theorem second_schedule_form_d_requires_details_when_encumbrances_exist (L3851)
- theorem second_schedule_form_d_accepts_listed_encumbrances (L3857)
- theorem second_schedule_form_d_rejects_missing_deed_registration_details (L3863)
- theorem second_schedule_form_d_rejects_missing_group_areas_status (L3868)
**Rule/source references:** [Second Schedule Form D transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) and the Department-hosted original Rules PDF cross-check recorded in [FORM_SOURCE_AUDIT.md](../forms/FORM_SOURCE_AUDIT.md).
**Proof boundary:** checks the sale/case identity, registrar/province, registered owner and farm, district/extent, deed number/date, encumbrances-or-none statement, Group Areas status, search fee and registrar date/signature. The encumbrance clause is conditional: where encumbrances exist, their details must be recorded; where none exist, the form's standard “no encumbrances save and except the following” wording permits an empty exception list. Three additional positive/negative theorems test both branches without adding a separate “None” field not expressly required by the transcription. The historical source and current suitability are not independently established by this predicate; no current deeds-office search is modelled.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 21 — typed financial and conditional amount schema
**Declarations:** 12  
- structure Form21TypedFinancialTerms2024 (L3882)
- def ValidForm21TypedFinancialTerms2024 (L3898)
- def form21TypedFinancialTermsCompleteFixture (L3916)
- theorem form21_typed_financial_terms_accepts_completed_conditional_amounts (L3931)
- theorem form21_typed_financial_terms_accepts_zero_municipal_balance (L3935)
- theorem form21_typed_financial_terms_requires_applicable_association_levy_amount (L3940)
- theorem form21_typed_financial_terms_requires_rental_if_already_in_possession (L3946)
- theorem form21_typed_financial_terms_requires_interest_if_purchaser_delays_transfer (L3952)
- theorem form21_typed_financial_terms_rejects_zero_guarantee_period (L3958)
- theorem form21_typed_financial_terms_accepts_occupation_rental_and_start_date (L3966)
- theorem form21_typed_financial_terms_requires_occupation_start_date (L3974)
- theorem form21_typed_financial_terms_rejects_invalid_occupation_start_date (L3981)
**Rule/source references:** [Current Form 21 transcription](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627, effective 27 December 2024.
**Proof boundary:** amounts are represented in integer cents, the deposit percentage is explicitly ten, the blank guarantee period is a positive user-supplied value, and municipal/transfer costs are typed amounts. Association levies, occupational rental and purchaser-delay interest are conditional fields. Zero municipal balance is valid when no amount is due. The model does not impose an unstated rounding rule linking deposit cents to ten per cent of purchase-price cents, does not calculate the sheriff's commission from the source blank, and does not establish that the input amounts are factually correct.


### lean/ScheduleFormCatalogue.lean — Form 21 — possession, transfer, insurance and title safeguards
**Declarations:** 22  
- inductive Form21TitleDescriptionBasis2024 (L3998)
- structure Form21TransferInsuranceTitleTerms2024 (L4003)
- def ValidForm21TransferInsuranceTitleTerms2024 (L4027)
- def form21TransferInsuranceTitleTermsCompleteFixture (L4054)
- theorem form21_transfer_insurance_title_accepts_complete_terms (L4078)
- theorem form21_possession_requires_signed_conditions (L4082)
- theorem form21_possession_requires_deposit_and_balance_security (L4089)
- theorem form21_possession_requires_balance_security (L4096)
- theorem form21_possession_transfers_risk_and_profit_to_purchaser (L4103)
- theorem form21_transfer_requires_condition9_compliance (L4109)
- theorem form21_transfer_requires_full_payment_or_conditions7_and9 (L4114)
- theorem form21_transfer_after_full_payment_uses_condition9_route (L4120)
- theorem form21_sheriff_insurance_demand_requires_full_value (L4126)
- theorem form21_sheriff_insurance_demand_requires_positive_full_value (L4132)
- theorem form21_purchaser_insurance_requires_proof_and_continuity (L4138)
- theorem form21_purchaser_insurance_accepts_proof_and_continuity (L4147)
- theorem form21_sheriff_may_insure_after_purchaser_failure (L4156)
- theorem form21_sheriff_insurance_requires_purchaser_failure (L4165)
- theorem form21_insurance_cost_is_for_purchaser_when_sheriff_insures (L4173)
- theorem form21_title_terms_require_title_deed_or_sectional_plan_basis (L4182)
- theorem form21_title_terms_require_servitudes_and_establishment_conditions (L4187)
- theorem form21_title_terms_require_no_deficiency_disclaimer (L4192)
**Rule/source references:** [Current Form 21 conditions 10(a)–(d), 11(a), 12(a)–(b), 13(a)–(b)](../forms/FORM_21_CURRENT_2024.md) — GN R.5560/2024, GG 51627.
**Proof boundary:** condition 10(a) gates possession on signature, deposit and balance security; risk/profit shifts to the purchaser upon possession, while the no-personal/vacant-occupation warranty is expressly acknowledged. Condition 11(a) gates transfer on condition 9 and either full payment or compliance with conditions 7 and 9. Condition 12 models the sheriff's discretionary insurance demand, full-value basis, purchaser proof/policy-continuity duties and the sheriff's optional replacement insurance after purchaser failure at the purchaser's cost. Condition 13 requires a title-deed/diagram or sectional-plan basis, servitudes/establishment conditions and the no-deficiency disclaimer. These are event/document safeguards, not a title search, insurance valuation or determination of transfer readiness.

### lean/ScheduleFormCatalogue.lean — First Schedule Form 17 — Rule 43 notice and conditional respondent reply
**Rule/source references:** [Current Form 17 transcription](../forms/FORM_2_2A_17_CURRENT.md) — GN R.1318/2018, GG 42064, effective 10 January 2019.
**Declarations:** 10  
- structure Form17Rule43NoticeCompletion2026 (L4205)
- def ValidForm17Rule43NoticeCompletion2026 (L4220)
- def form17Rule43NoticeCompleteFixture (L4234)
- theorem form17_rule43_notice_accepts_complete_notice_and_reply (L4248)
- theorem form17_rule43_notice_rejects_wrong_ten_day_period (L4251)
- theorem form17_rule43_reply_requires_filing_when_respondent_intends_to_defend (L4255)
- theorem form17_rule43_reply_requires_rule6_service_address (L4259)
- theorem form17_rule43_reply_requires_service_on_applicant_or_attorney (L4263)
- theorem form17_rule43_reply_requires_admissions_denials_and_concise_defence (L4268)
- theorem form17_rule43_notice_accepts_no_reply_where_respondent_does_not_intend_to_defend (L4273)
**Proof boundary:** validates the notice's parties, orders sought, annexed applicant statement, printed ten-day period and date/attorney details. Where the respondent intends to defend, it requires a reply filed with the Registrar within ten days, a Rule 6(5)(b) service address, service on the applicant/attorney, admissions/denials and a concise defence. The no-defence branch does not demand a reply. The predicate does not calculate the deadline from a service date, determine whether a reply is legally sufficient on its merits, or model an extension/condonation.


### lean/ScheduleFormCatalogue.lean — First Schedule Form 26 — sequential inspection and taxation-opposition windows
**Declarations:** 9  
- structure Form26TaxationNoticeWorkflow2026 (L4293)
- def ValidForm26TaxationNoticeWorkflow2026 (L4306)
- def form26TaxationNoticeWorkflowCompleteFixture (L4320)
- theorem form26_taxation_workflow_accepts_opposition_after_inspection (L4332)
- theorem form26_taxation_workflow_rejects_opposition_window_before_inspection_expiry (L4336)
- theorem form26_taxation_workflow_rejects_opposition_without_items (L4341)
- theorem form26_taxation_workflow_rejects_opposition_without_reasons (L4346)
- theorem form26_taxation_workflow_accepts_pending_opposition_window (L4351)
- theorem form26_taxation_workflow_allows_taxation_after_expired_unopposed_window (L4360)
**Rule/source references:** [Form 26 transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) — GN R.107/2020, GG 43000, Gazette pp. 35–36, effective 9 March 2020.
**Proof boundary:** enforces the ten-day inspection period followed by a distinct ten-day opposition period, requires the opposition window to open only after inspection expiry, and checks the listed objections and brief reasons where opposition is filed. It allows the unopposed bill to proceed for taxation without further notice only after both windows have expired. The model expresses event order, not date arithmetic; it does not decide calendar-day/court-day counting, weekend extensions, service-date calculation or judicial relief.


### lean/ScheduleFormCatalogue.lean — Form 26 — Rule 1 and Rule 70(3B) date-resolved periods
**Rule/source references:** Rule 1 and Rule 70(3B) in the supplied Rules transcription; GN R.107/2020, GG 43000, effective 9 March 2020; [Form 26 transcription](../forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md).
**Declarations:** 10  
- def rule70YearEndExcludedDatesForYear (L4379)
- def rule70YearEndExcludedDates (L4385)
- def form26InspectionDeadlineSpec (L4391)
- def form26OppositionDeadlineSpec (L4401)
- def resolveForm26Rule70Deadline (L4405)
- theorem form26_unqualified_days_use_rule1_court_days (L4410)
- theorem rule70_year_end_exclusion_includes_16_december_and_15_january (L4414)
- theorem rule70_year_end_exclusion_does_not_include_15_december_or_16_january (L4420)
- theorem form26_inspection_expiry_applies_rule1_and_rule70_exclusions (L4426)
- theorem form26_opposition_expiry_is_ten_court_days_after_inspection_expiry (L4431)
**Proof boundary:** resolves the two ten-day periods using Rule 1's default court-day unit, excluding weekends/public holidays and Rule 70(3B)(b)'s 16 December–15 January period. The regression example with notice received on 10 December 2026 resolves inspection expiry to 26 January 2027 and opposition expiry to 9 February 2027. The resolver uses a bounded one-year exclusion-date set and does not model any case-specific variation or condonation.

### lean/ScheduleFormCatalogue.lean — Form 17 — Rule 43 reply deadline resolved under Rule 1
**Rule/source references:** Rule 1 and Rule 43 in the supplied Rules transcription; [Form 17 transcription](../forms/FORM_2_2A_17_CURRENT.md) — GN R.1318/2018, GG 42064, effective 10 January 2019.
**Declarations:** 4  
- def form17ReplyDeadlineSpec (L4444)
- def resolveForm17ReplyDeadline (L4454)
- theorem form17_unqualified_reply_days_use_rule1_court_days (L4459)
- theorem form17_reply_deadline_from_10_december_2026_is_28_december_2026 (L4463)
**Proof boundary:** selects Rule 1's default court-day unit for the unqualified ten-day reply period and resolves the example receipt date using the South African weekend/public-holiday calendar. It does not model case-specific judicial variation, condonation or whether the reply is substantively adequate.

### lean/RuleSpecificModels.lean — Rule 37 minute-filing deadline resolver
**Rule/source references:** [Rule 37(7), supplied source lines 2907–3020](../Uniform-Rules-of-Court.md#L2907-L3020).

**Declarations:** 2  
- def rule37MinutesLatestDateSpecification (L2987)
- def rule37MinutesLatestDate (L2991)

**Proof boundary:** resolves the 25-court-day latest filing date for pre-trial conference minutes by counting backwards from the trial date; a cross-year/public-holiday regression is recorded in the Rule 36–37 deadline test block.


### lean/RuleSpecificModels.lean — Rule 35 backward deadline resolvers
**Rule/source references:** [Rule 35(8), (10), supplied source lines 2556–2724](../Uniform-Rules-of-Court.md#L2556-L2724).

**Declarations:** 4  
- def rule35TrialDocumentParticularsDeadlineSpecification (L2762)
- def rule35TrialDocumentParticularsLatestDate (L2766)
- def rule35OriginalDocumentProductionDeadlineSpecification (L2771)
- def rule35OriginalDocumentProductionLatestDate (L2775)

**Proof boundary:** resolves the 15-court-day trial-particulars response cut-off and the five-court-day original-document notice cut-off by counting backwards from the trial/hearing date.


### lean/RuleSpecificModels.lean — Rule 34 and Rule 34A adversarial fixture

**Declarations:** 1  
- def rule34ComprehensiveValidFixture (L39746)
**Rule/source references:** [Rule 34 and Rule 34A, supplied source lines 2398–2555](../Uniform-Rules-of-Court.md#L2398-L2555).

**Proof boundary:** supplies a baseline compliant Rule 34 notice/acceptance fixture for negative and conditional witnesses covering the 15-day acceptance boundary, alternative-address conditions, without-prejudice confidentiality and enforcement notice. The same regression batch tests Rule 34A's quantified payment cap, good-cause requirement for further applications and final contribution-adjustment scope.


### lean/RuleSpecificModels.lean — Rule 34A confidentiality and withdrawal trigger proofs
**Rule/source references:** [Rule 34A(8)–(9), supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Declarations:** 3  
- theorem rule34a_order_requires_non_disclosure_until_quantum_is_determined (L14237)
- theorem rule34a_withdrawal_requires_court_consent_after_payment_or_order (L14251)
- theorem rule34a_no_payment_or_order_does_not_impose_special_withdrawal_consent (L14259)

**Proof boundary:** conditions non-disclosure on an interim-payment order and conditions special withdrawal consent on an interim payment or order. This avoids applying the subrules where neither statutory trigger exists.


### lean/RuleSpecificModels.lean — Rule 34(12) costs-reconsideration date resolver
**Rule/source references:** [Rule 34(12), supplied source lines 2398–2490](../Uniform-Rules-of-Court.md#L2398-L2490).

**Declarations:** 2  
- def rule34CostsReconsiderationDeadlineSpecification (L14113)
- def rule34CostsReconsiderationNoticeExpiry (L14117)

**Proof boundary:** resolves the five-court-day period for written notice to the registrar after a costs judgment given in ignorance of the offer/tender.


### lean/RuleSpecificModels.lean — Rule 33 signatures and discretionary consequences
**Rule/source references:** [Rule 33(2), (4)–(6), supplied source lines 2354–2435](../Uniform-Rules-of-Court.md#L2354-L2435).

**Declarations:** 4  
- theorem rule33_appropriate_judgment_requires_decided_question (L13882)
- theorem rule33_remaining_issue_directions_require_decided_question (L13889)
- theorem rule33_facts_admitted_at_trial_require_agreed_question_of_law (L13910)
- theorem rule33_judgment_without_evidence_requires_agreed_facts_admitted_at_trial (L13917)

**Proof boundary:** signature duties are conditional on whether parties are represented or personally appearing. Judgment and directions under subrule (5) remain independent discretionary consequences; subrule (6) does not compel admission of agreed facts or judgment without evidence, but constrains either choice when exercised.


### lean/RuleSpecificModels.lean — Rule 34A reconvention and procedural safeguards
**Rule/source references:** [Rule 34A(1)–(11), supplied source lines 2491–2555](../Uniform-Rules-of-Court.md#L2491-L2555).

**Declarations:** 11  
- def Rule34AOrderFullyPermitted (L14172)
- def Rule34APaymentDisbursementCompliant (L14177)
- def Rule34AFurtherProcedureDirectionPermitted (L14183)
- theorem rule34a_application_permits_mutatis_mutandis_reconvention (L14204)
- theorem rule34a_application_requires_medical_costs_or_loss_of_income (L14212)
- def Rule34AReconventionApplicationPermitted (L14218)
- theorem rule34a_reconvention_application_applies_mutatis_mutandis (L14222)
- theorem rule34a_order_must_not_be_pleaded (L14244)
- def rule34aReconventionApplicationFixture (L39904)
- def rule34aInterimPaymentEligibleFixture (L40005)
- theorem rule34a_application_requires_medical_cost_or_income_loss_nexus (L40358)

**Proof boundary:** a reconvention route retains the same personal-injury/death and medical-cost/loss-of-income eligibility limits. Insurance and means are distinct alternatives. Payment disbursement is separate from order eligibility; the full-payment default, procedure-direction gateway, no-pleading/non-disclosure rule, withdrawal consent and all three final-adjustment occasions are modelled independently.



### lean/ScheduleFormCatalogue.lean — Form 17/26 integrated Rule workflow checks

**Declarations:** 9  
- def Form17Rule43IntegratedWorkflowCompliant (L4480)
- theorem form17_rule43_integrated_defended_route_resolves_service_deadline (L4488)
- theorem form17_rule43_integrated_rejects_incorrect_resolved_deadline (L4499)
- theorem form17_rule43_integrated_no_defence_route_has_no_reply_deadline_duty (L4509)
- def Form26Rule70IntegratedWorkflowCompliant (L4528)
- theorem form26_rule70_integrated_accepts_opposed_taxation_route (L4547)
- theorem form26_rule70_integrated_rejects_unopposed_taxation_before_both_windows_expire (L4563)
- theorem form26_rule70_integrated_rejects_unexcepted_seasonal_taxation (L4587)
- theorem form26_rule70_integrated_accepts_written_absence_consent_in_season (L4603)
**Rule/source references:** [Rule 43 and Form 17](../Uniform-Rules-of-Court.md#L3856-L3914); [Rule 70(3B)–(4) and Form 26](../Uniform-Rules-of-Court.md#L6524-L6700); Gazette form sources GN R.1318/2018 and GN R.107/2020, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** composes the Form 17 conditional reply schema with the Rule 43 service-date resolver, preserving the no-defence/no-reply route. Composes Form 26's sequential inspection/opposition workflow with Rule 70 taxing-master notice requirements and the Rule 70(3C) seasonal set-down exceptions. The checks do not model extension/condonation, parse filed document text, or certify complete form schemas.



### lean/ScheduleFormCatalogue.lean — Form 21 integrated auction-to-registration workflow

**Declarations:** 10  
- structure Form21AuctionToRegistrationWorkflow2024 (L4636)
- def ValidForm21AuctionToRegistrationWorkflow2024 (L4646)
- def form21AuctionToRegistrationCompleteFixture (L4694)
- theorem form21_auction_to_registration_accepts_complete_workflow (L4721)
- theorem form21_auction_to_registration_rejects_deposit_percentage_mismatch (L4725)
- theorem form21_auction_to_registration_rejects_guarantee_period_mismatch (L4732)
- theorem form21_auction_to_registration_rejects_possession_state_mismatch (L4739)
- theorem form21_auction_to_registration_rejects_transfer_after_cancelled_unreauctioned_sale (L4748)
- theorem form21_auction_to_registration_accepts_transfer_after_reauction (L4761)
- theorem form21_auction_to_registration_accepts_conditional_occupation_and_eviction (L4774)
**Rule/source references:** [Rule 46 and current Form 21](../Uniform-Rules-of-Court.md#L4380-L4540); GN R.5560/2024, GG 51627, pp. 24–26, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** composes the current sale-condition checklist, bid/sheriff safeguards, purchaser-default remedies, possession/eviction, conveyancer replacement, typed financial/occupation terms and transfer/insurance/title safeguards. Cross-record equality checks align the deposit percentage, guarantee period, possession state, conveyancer appointment, signatures, deposit, insurance and title terms. A cancelled sale cannot proceed directly to transfer unless it is reauctioned. The commission-completion flag is only a field-presence marker; the Gazette's blank condition 9(a) formula remains unresolved and is not inferred.



### lean/ScheduleFormCatalogue.lean — Form 17 and Form 26 typed field schemas

**Declarations:** 22  
- def form17ReplyOnOrBeforeDeadline (L4807)
- structure Form17TypedNoticeSchema2026 (L4815)
- def ValidForm17TypedNoticeSchema2026 (L4833)
- def form17TypedNoticeCompleteFixture (L4856)
- theorem form17_typed_schema_accepts_complete_defended_notice (L4873)
- theorem form17_typed_schema_rejects_missing_applicant_identity (L4884)
- theorem form17_typed_schema_rejects_empty_orders_sought (L4888)
- theorem form17_typed_schema_rejects_reply_after_rule43_deadline (L4892)
- theorem form17_typed_schema_rejects_reply_before_service_date (L4900)
- theorem form17_typed_schema_rejects_missing_reply_service_address (L4908)
- theorem form17_typed_schema_accepts_no_defence_without_reply_fields (L4912)
- theorem form17_typed_schema_rejects_invalid_applicant_signature_date (L4924)
- structure Form26TypedNoticeSchema2026 (L4930)
- def ValidForm26TypedNoticeSchema2026 (L4950)
- def form26TypedNoticeCompleteFixture (L4972)
- theorem form26_typed_schema_accepts_complete_taxation_notice (L4991)
- theorem form26_typed_schema_rejects_missing_case_number (L4994)
- theorem form26_typed_schema_rejects_missing_bill_of_costs (L4998)
- theorem form26_typed_schema_rejects_wrong_inspection_period (L5002)
- theorem form26_typed_schema_rejects_wrong_opposition_period (L5006)
- theorem form26_typed_schema_rejects_missing_inspection_address (L5010)
- theorem form26_typed_schema_rejects_invalid_signed_date (L5014)
**Rule/source references:** [Rule 43 and Form 17](../Uniform-Rules-of-Court.md#L3856-L3914); [Rule 70(3B)–(4) and Form 26](../Uniform-Rules-of-Court.md#L6524-L6700); Gazette form sources GN R.1318/2018 and GN R.107/2020, recorded in [the form source audit](../forms/FORM_SOURCE_AUDIT.md).

**Proof boundary:** adds typed text/date/requiredness checks to the existing Form 17 and Form 26 Boolean/workflow models. Form 17 validates division and party names, at least one non-empty order, annexed statement, applicant signature/date, and the defended reply's filing, date, Rule 6(5)(b) address, service, admissions/denials and concise defence. The actual reply date is checked against the Rule 43 deadline resolver. The no-defence route leaves reply fields optional. Form 26 validates case/party/party-giving-notice, taxing-master place, inspection address/hours, attached bill, the two printed ten-day periods, attorney/recipient particulars, signature and valid date. Free-text legal sufficiency and complete production schemas remain outside this predicate.



### lean/ScheduleFormCatalogue.lean — Rule 54 / Form 16B typed contact supplement
**Rule/source references:** [Rule 54(8)(d)(iv)–(v)](../Uniform-Rules-of-Court.md#L5324-L5386); [Form 16B source discrepancy](../forms/FORM_16B_CRIMINAL_SUBPOENA.md); GN R.7531/2026, GG 54757.

**Declarations:** 12  
- structure Rule54Form16BContactSupplement2026 (L5032)
- def ValidRule54Form16BContactSupplement2026 (L5039)
- def Rule54Form16BTypedContactAlignmentCompliant (L5049)
- def rule54Form16BContactSupplementCompleteFixture (L5056)
- def rule54Form16BAlignmentAudiovisualFixture (L5063)
- theorem rule54_form16b_typed_contact_alignment_accepts_complete_supplement (L5073)
- theorem rule54_form16b_typed_contact_rejects_missing_dpp_name (L5084)
- theorem rule54_form16b_typed_contact_rejects_missing_dpp_contact (L5090)
- theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_name (L5096)
- theorem rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_contact (L5102)
- theorem rule54_form16b_typed_contact_accepts_authorised_audiovisual_route (L5108)
- theorem rule54_form16b_typed_contact_allows_no_coordinator_when_not_authorised (L5120)

**Proof boundary:** introduces a separate typed companion record for the DPP's name/contact details and, when audiovisual testimony is authorised, the coordinator's name/contact details. The compositional predicate requires the existing Form 16B/Rule 54 alignment model plus the typed supplement. Positive/negative checks cover missing DPP identity/contact, missing coordinator identity/contact when required, and the no-coordinator branch when audiovisual testimony is not authorised. This does not add fields to the promulgated form or establish formal acceptance of a supplemental document; the source/form discrepancy remains a legal interpretation/formal-correction gate.



### lean/ScheduleFormCatalogue.lean — Form 17/26 Rule 27(3) late-response condonation bridges
**Rule/source references:** [Rule 27(3)](../Uniform-Rules-of-Court.md#L1984-L2005), [Rule 43/Form 17](../Uniform-Rules-of-Court.md#L3856-L3914), and [Rule 70/Form 26](../Uniform-Rules-of-Court.md#L6524-L6700).

**Declarations:** 8  
- def rule27FormDeadlineCondonationGrantedFixture (L5138)
- def rule27FormDeadlineCondonationWithoutGoodCauseFixture (L5153)
- def Form17Rule43LateReplyCondonationRouteCompliant (L5157)
- def Form26Rule70LateOppositionCondonationRouteCompliant (L5167)
- theorem form17_rule43_late_reply_requires_and_accepts_rule27_condonation (L5176)
- theorem form17_rule43_late_reply_without_good_cause_is_not_condoned (L5186)
- theorem form26_rule70_late_opposition_requires_and_accepts_rule27_condonation (L5197)
- theorem form26_rule70_late_opposition_without_good_cause_is_not_condoned (L5207)

**Proof boundary:** the Form 17 bridge identifies a filed reply outside the ten-court-day period; the Form 26 bridge identifies a notice of opposition filed outside its opposition window. Each route requires actual Rule 27(3) condonation, identified non-compliance and good cause. The positive fixture deliberately sets noticeOfApplication to False: Rule 27(3)'s text does not import the Rule 27(1) notice-of-application condition. The negative fixtures reject a purported condonation without good cause. These bridges do not guarantee condonation, decide good cause, or integrate Rule 27 relief with the automatic Rule 26 bar state.



### lean/ScheduleFormCatalogue.lean — Rule 26 automatic bar / Rule 27 relief integration
**Rule/source references:** [Rule 26](../Uniform-Rules-of-Court.md#L1970-L1983), [Rule 27](../Uniform-Rules-of-Court.md#L1984-L2005), and the existing Rule 25 deadline-to-Rule 26 bar bridge in RuleSpecificModels.

**Declarations:** 8  
- def rule26BarRule27LateExtensionFixture (L5227)
- def rule26BarRule27ApplicationOnlyFixture (L5235)
- def Rule26BarRule27ReliefCompliant (L5250)
- def Rule26BarLiftedByRule27Relief (L5262)
- theorem rule26_bar_rule27_late_extension_and_expiry_order_lift_bar (L5270)
- theorem rule26_bar_rule27_condonation_order_lifts_bar (L5284)
- theorem rule26_bar_rule27_application_alone_does_not_lift_bar (L5298)
- theorem rule26_bar_rule27_condonation_without_good_cause_does_not_lift_bar (L5312)

**Proof boundary:** the bridge requires an existing Rule 26 bar and a compliant Rule 27 remedy. The Rule 27(2) route requires a late extension/abridgement order and an actual recall/variation/cancellation of expiry consequences; the Rule 27(3) route requires actual condonation, identified non-compliance and good cause. The negative witnesses show that an application alone does not lift the bar and that condonation without good cause is invalid. It does not invent an independent automatic removal mechanism or decide the court's discretion.



### lean/ScheduleFormCatalogue.lean — Form 21 Rule 46(11) chronology and evidence-reference audit
**Rule/source references:** [Rule 46(11)](../Uniform-Rules-of-Court.md#L4379-L4394) and the current Form 21 source record [GN R.5560/2024](../forms/FORM_21_CURRENT_2024.md).

**Declarations:** 37  
- inductive Form21AuctionToRegistrationEvent2024 (L5337)
- structure Form21AuctionToRegistrationEventRecord2024 (L5349)
- def Form21GregorianDateBefore (L5355)
- def Form21FindAuctionEventRecord (L5363)
- def Form21AuctionEventOccursBefore (L5373)
- def Form21AuctionEventEvidenceAuditComplete (L5386)
- def Form21AuctionEventDatesValid (L5397)
- def ValidForm21AuctionToRegistrationChronology2024 (L5405)
- def Form21AuctionToRegistrationAuditComplete (L5440)
- def form21CancelledReauctionedWorkflowFixture (L5446)
- def form21SheriffReportEventFixture (L5459)
- def form21PurchaserNoticeEventFixture (L5464)
- def form21JudgeCancellationEventFixture (L5469)
- def form21PropertyReauctionEventFixture (L5474)
- def form21TransferRegisteredEventFixture (L5479)
- def form21CancelledReauctionEventRecordsFixture (L5484)
- def form21CancelledReauctionMissingEvidenceFixture (L5492)
- def form21CancelledReauctionInvalidCalendarDateFixture (L5500)
- theorem form21_auction_to_registration_accepts_chronology_and_evidence_log (L5509)
- theorem form21_auction_to_registration_rejects_notice_after_cancellation (L5514)
- theorem form21_auction_to_registration_rejects_reauction_before_cancellation (L5523)
- theorem form21_auction_to_registration_rejects_transfer_before_reauction (L5532)
- theorem form21_auction_to_registration_evidence_audit_rejects_missing_reference (L5541)
- theorem form21_auction_to_registration_legal_chronology_is_separate_from_evidence_audit (L5545)
- theorem form21_auction_to_registration_rejects_invalid_calendar_date (L5552)
- def form21BidDisputeReauctionedWorkflowFixture (L5677)
- def form21SheriffRefusalReauctionedWorkflowFixture (L5685)
- def form21BidDisputeEventFixture (L5694)
- def form21BidDisputeReauctionEventFixture (L5699)
- def form21SheriffRefusalEventFixture (L5704)
- def form21ImmediateReauctionAfterRefusalEventFixture (L5709)
- def form21BidDisputeReauctionEventRecordsFixture (L5715)
- def form21SheriffRefusalReauctionEventRecordsFixture (L5721)
- theorem form21_auction_to_registration_accepts_bid_dispute_reauction_chronology (L5727)
- theorem form21_auction_to_registration_rejects_reauction_before_bid_dispute (L5732)
- theorem form21_auction_to_registration_accepts_sheriff_refusal_reauction_chronology (L5739)
- theorem form21_auction_to_registration_rejects_reauction_before_sheriff_refusal (L5744)

**Proof boundary:** adds typed event kinds and records with Gregorian dates and evidence-reference strings. The cancellation route requires the sheriff report and purchaser notice to precede judicial cancellation, re-auction to follow cancellation, and transfer after re-auction. The evidence-reference audit is deliberately separate from legal chronology: an empty reference fails the audit-quality predicate but does not by itself invalidate the legal workflow. Fixture references are illustrative, not real document identifiers. Event dates are compared lexicographically by year/month/day and every recorded event date must now pass the shared Gregorian calendar-validity predicate. A negative regression rejects 30 February 2026. Bid-dispute and sheriff-refusal re-auction paths are also ordered by their typed events; the model does not authenticate evidence, identify actors, or model the full event lifecycle.



### lean/ScheduleFormCatalogue.lean — Form 17/Form 26 Rule 27(1)–(2) late-extension routes
**Rule/source references:** [Rule 27(1)–(2)](../Uniform-Rules-of-Court.md#L1984-L2005), [Rule 43/Form 17](../Uniform-Rules-of-Court.md#L3856-L3914), and [Rule 70/Form 26](../Uniform-Rules-of-Court.md#L6524-L6700).

**Declarations:** 9  
- def rule27FormDeadlineExtensionWithoutGoodCauseFixture (L5567)
- def Form17Rule43LateReplyExtensionRouteCompliant (L5571)
- def Form26Rule70LateOppositionExtensionRouteCompliant (L5582)
- theorem form17_rule43_late_reply_accepts_rule27_late_extension_order (L5592)
- theorem form26_rule70_late_opposition_accepts_rule27_late_extension_order (L5606)
- theorem form17_rule43_late_reply_rejects_extension_application_without_order (L5620)
- theorem form26_rule70_late_opposition_rejects_extension_application_without_order (L5633)
- theorem form17_rule43_late_reply_rejects_extension_without_good_cause (L5646)
- theorem form26_rule70_late_opposition_rejects_extension_without_good_cause (L5661)

**Proof boundary:** a late Form 17 reply or Form 26 opposition is admitted by this route only with an actual court extension/abridgement grant, the Rule 27(1) covered-time-limit/notice/good-cause gateway, an application after expiry, and a compliant Rule 27(2) expiry-consequence order. Separate negative witnesses reject an application without an order and an order without good cause. This is distinct from the Rule 27(3) condonation route; it does not decide judicial discretion or complete all form schemas.

