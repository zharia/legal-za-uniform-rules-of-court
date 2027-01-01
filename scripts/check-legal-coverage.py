from __future__ import annotations

import json
import re
from pathlib import Path

root = Path(".")

# Primary-source URL identity guard: High Court GN R.7531/R.7532 must never
# point to the separate Magistrates' Courts GN R.7530 instrument.
source_urls = {
    "AMENDMENT_REGISTER.md": (root / "AMENDMENT_REGISTER.md").read_text(),
    "docs/CURRENT_RULE_SOURCE_BASELINE.md": (root / "docs/CURRENT_RULE_SOURCE_BASELINE.md").read_text(),
    "forms/FORM_16B_CRIMINAL_SUBPOENA.md": (root / "forms/FORM_16B_CRIMINAL_SUBPOENA.md").read_text(),
    "docs/LEAN_MODEL_PROVENANCE.md": (root / "docs/LEAN_MODEL_PROVENANCE.md").read_text(),
}
high_court_r7531 = "https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf"
high_court_r7532 = "https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf"
magistrates_r7530 = "20260529-gg54757-RG7530-RB-MagistrateCourt.pdf"
# Check only the source-bearing records above; R.7530 is a separate Magistrates' Courts notice.
assert high_court_r7531 in source_urls["forms/FORM_16B_CRIMINAL_SUBPOENA.md"]
assert high_court_r7531 in source_urls["docs/CURRENT_RULE_SOURCE_BASELINE.md"]
assert high_court_r7532 in source_urls["AMENDMENT_REGISTER.md"]
assert high_court_r7532 in source_urls["docs/CURRENT_RULE_SOURCE_BASELINE.md"]
assert high_court_r7531 in source_urls["docs/LEAN_MODEL_PROVENANCE.md"]
assert high_court_r7532 in source_urls["docs/LEAN_MODEL_PROVENANCE.md"]
assert all(magistrates_r7530 not in content for content in source_urls.values()), (
    "High Court R.7531/R.7532 source material must not link to Magistrates' Courts R.7530"
)
rules_data = json.loads((root / "assets/data/rules.json").read_text())
rule_ids = {item["number"] for item in rules_data["rules"]}
form_ids = rules_data["forms"]

coverage = (root / "SOURCE_COVERAGE.md").read_text()
rule_section = coverage.split("## Rules", 1)[1].split("## First Schedule forms", 1)[0]
coverage_ids = {
    match.group(1).strip()
    for line in rule_section.splitlines()
    if (match := re.match(r"^\|\s*([^|]+?)\s*\|", line))
    and match.group(1).strip() not in {"Rule", "---"}
}
assert coverage_ids == rule_ids, (
    f"source/website Rule index mismatch: missing={sorted(rule_ids-coverage_ids)}, "
    f"extra={sorted(coverage_ids-rule_ids)}"
)
assert len(rule_ids) == 91

impact = (root / "docs/AMENDMENT_IMPACT_MAP.md").read_text()
impact_rows = [
    (int(match.group(1)), line)
    for line in impact.splitlines()
    if (match := re.match(r"^\|\s*(\d+)\s*\|", line))
]
impact_numbers = [number for number, _ in impact_rows]
assert len(impact_numbers) == 123, f"expected 123 amendment rows, got {len(impact_numbers)}"
assert sorted(impact_numbers) == list(range(1, 124)), "amendment impact rows are missing or duplicated"
assert not any("Unmapped — Gazette review required" in line for _, line in impact_rows)

boundary = (root / "docs/OUTSTANDING_COMPLETION_BOUNDARY.md").read_text()
boundary_rows = [
    int(match.group(1))
    for line in boundary.splitlines()
    if (match := re.match(r"^\|\s*(\d+)\s*\|", line))
]
assert boundary_rows == list(range(1, 12)), "completion boundary must contain criteria 1–11 exactly once"

directives = (root / "docs/LOCAL_DIVISION_DIRECTIVES.md").read_text()
divisions = [
    "Eastern Cape", "Free State", "Gauteng", "KwaZulu-Natal", "Limpopo",
    "Mpumalanga", "Northern Cape", "North West", "Western Cape"
]
for division in divisions:
    assert f"| {division} |" in directives, f"missing directive index for {division}"

lean = (root / "lean/ScheduleFormCatalogue.lean").read_text()
for theorem in (
    "form1_edictal_citation_has_seventeen_field_slots",
    "form1_edictal_citation_field_slots_are_unique",
    "form2a_execution_application_has_twenty_four_field_slots",
    "form2a_execution_application_field_slots_are_unique",
    "form2a_service_address_must_be_within_25_kilometres",
    "form2a_email_is_required_when_available",
    "form2a_postal_or_facsimile_address_is_required_when_available",
    "form2a_optional_contact_channels_need_not_be_invented",
    "form3_provisional_sentence_has_twenty_seven_field_slots",
    "form3_provisional_sentence_field_slots_are_unique",
):
    assert f"theorem {theorem}" in lean, f"missing form schema theorem: {theorem}"
forms = (root / "forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md").read_text()
assert 'title := "Notice in terms of section 309C(9) of the Criminal Procedure Act"' in lean
assert 'explicitRuleReference := some { number := 51, subrule := some 5 }' in lean
field_block = lean.split("inductive Form25Field", 1)[1].split("deriving DecidableEq, Repr", 1)[0]
field_count = len(re.findall(r"^  \| ", field_block, re.M))
assert field_count == 20, f"expected 20 Form 25 fields, got {field_count}"
assert "309C(6)" not in forms and "309(9)" not in forms
assert "section 309C(9)" in forms

source_audit = (root / "forms/FORM_SOURCE_AUDIT.md").read_text()
assert "32208518rg9081.pdf" in forms
assert "Form 25 is now image-checked" in source_audit
assert len(form_ids) == 46


# The form evidence matrix is a release-gate artefact: require each active
# Schedule identifier exactly once and preserve the 29/9 Schedule split.
form_matrix = (root / "docs/FORM_SCHEMA_COMPLETION_MATRIX.md").read_text()
matrix_rows = [
    (match.group(1), match.group(2).strip())
    for line in form_matrix.splitlines()
    if (match := re.match(r"^\|\s*(First|Second)\s*\|\s*([^|]+?)\s*\|", line))
]
expected_matrix_forms = {
    ("First", form) for form in (
        "1", "2", "2(A)", "2A", "2B", "2C", "3", "7", "8", "9", "10",
        "11", "12", "13", "14", "15", "16", "16A", "16B", "17", "18",
        "19", "20", "20A", "21", "21A", "25", "26", "27"
    )
} | {
    ("Second", form) for form in ("A", "B", "C", "D", "E", "F", "H", "I", "J")
}
assert len(matrix_rows) == 38, f"expected 38 active form evidence rows, got {len(matrix_rows)}"
assert len(set(matrix_rows)) == 38, "duplicate Schedule form evidence row"
assert set(matrix_rows) == expected_matrix_forms, (
    f"Schedule form evidence matrix mismatch: missing={sorted(expected_matrix_forms-set(matrix_rows))}, "
    f"extra={sorted(set(matrix_rows)-expected_matrix_forms)}"
)
assert sum(schedule == "First" for schedule, _ in matrix_rows) == 29
assert sum(schedule == "Second" for schedule, _ in matrix_rows) == 9

# Page-image proof is a separate evidence dimension from legal/schema closure:
# Form 16B is visually checked in full while its Rule 54 contact-field mismatch remains open.
proof_complete = [
    line for line in form_matrix.splitlines()
    if re.match(r"^\|\s*(First|Second)\s*\|", line)
    and ("Full field-by-field visual comparison completed" in line
         or "Full primary Gazette page comparison completed" in line)
]
assert len(proof_complete) == 37, (
    f"expected 37 active forms with full field-by-field page-image proof, got {len(proof_complete)}"
)
proof_open = [line for line in form_matrix.splitlines()
              if re.match(r"^\|\s*(First|Second)\s*\|", line)
              and line not in proof_complete]
assert len(proof_open) == 1, f"expected 1 active form still awaiting full page-image proof, got {len(proof_open)}"
assert proof_open[0].startswith("| Second | D |"), (
    f"Second Schedule Form D must be the sole open page-image proof item, got {proof_open[0]}"
)
form_16b_proof = next(line for line in proof_complete if line.startswith("| First | 16B |"))
assert "Rule 54 contact-field discrepancy remains open" in form_16b_proof, (
    "Form 16B page-image completion must not erase its separate Rule 54 discrepancy"
)
for form in ("2B", "2C", "8", "9", "10", "11", "12", "16A", "20A", "21A", "26", "27", "2", "2(A)", "17", "16B"):
    assert any(re.match(rf"^\|\s*First\s*\|\s*{form}\s*\|", line)
               and "Full field-by-field visual comparison completed" in line
               for line in proof_complete), f"Form {form} Gazette image proof must be recorded"

print(
    "Legal consistency audit passed: 91 Rule identities, 123 mapped amendment rows, "
    "11 boundary criteria, nine Division directive indexes, and the primary-sourced "
    "20-field Form 25 catalogue."
)

rule_inventory = (root / "docs/RULE_SUBRULE_INVENTORY.md").read_text()
inventory_rows = [
    line for line in rule_inventory.splitlines()
    if line.startswith("| ") and len(line.split("|")) > 2
    and line.split("|")[1].strip() in coverage_ids
]
inventory_ids = [line.split("|")[1].strip() for line in inventory_rows]
assert len(inventory_ids) == 91, f"expected 91 Rule inventory rows, got {len(inventory_ids)}"
assert len(set(inventory_ids)) == 91, "duplicate Rule inventory identifier"
assert set(inventory_ids) == coverage_ids, "Rule inventory differs from source coverage"

local_directive = (root / "docs/LOCAL_DIRECTIVE_NORTH_WEST_2026.md").read_text()
local_lean = (root / "lean/LocalDivisionDirectiveModels.lean").read_text()
assert "Practice Directives Amendment 1 of 2026" in local_directive
assert "13 April 2026" in local_directive
assert "PD 16A — Mandatory mediation" in local_directive
assert "PD 18 — Judicial case management" in local_directive
assert "north_west_new_proceeding_requires_form27_notice" in local_lean
assert "north_west_trial_date_requires_readiness_certificate" in local_lean
assert "north_west_post_commencement_filing_requires_ejustice" in local_lean
assert "eastern_cape_phase_two_new_cases_require_court_online" in local_lean
assert "eastern_cape_court_online_removal_requires_five_clear_days" in local_lean
assert "mpumalanga_daily_issue_cap_is_fifteen_except_rule6_12" not in local_lean
assert "mpumalanga_nonurgent_daily_issue_cap_is_fifteen" in local_lean
assert "mpumalanga_stale_unopposed_application_requires_notice" in local_lean
assert "kzn_urgent_application_requires_urgency_mark_and_certificate" in local_lean
assert "kzn_trial_date_requires_judicial_readiness_certification" in local_lean
assert "kzn_legacy_case_lines_file_is_created_by_registrar" in local_lean
assert "northern_cape_new_cases_must_be_initiated_online" in local_lean
assert "northern_cape_first_phase_is_motion_limited" in local_lean
assert "northern_cape_legacy_matters_under_three_years_require_upload" in local_lean
assert "limpopo_nca_residential_property_is_reserved_to_rule46_process" in local_lean
assert "gauteng_rule315_requires_complete_checklist_and_registrar_invitation" in local_lean
assert "gauteng_rule31_2_default_routes_to_unopposed_motion" in local_lean
assert "gauteng_rule31_5_default_routes_to_registrar" in local_lean
assert "gauteng_party_feedback_due_within_ten_court_days" in local_lean
assert "gauteng_mediation_fees_paid_ten_days_before" in local_lean
assert "gauteng_agreement_to_mediate_signed_seven_days_before" in local_lean
assert "gauteng_mediator_report_due_within_five_days" in local_lean
assert "gauteng_trial_dates_from_1_january_2027_require_fresh_enrolment" in local_lean
assert "gauteng_non_trial_date_is_not_subject_to_mandatory_trial_mediation" in local_lean
assert "gauteng_civil_trial_date_requires_mediation_report" in local_lean
assert "limpopo_nca_rule31_5_default_uses_registrar_without_rule46_property" in local_lean
assert "free_state_nca_rule31_5_defaults_are_set_down_on_motion_roll" in local_lean
directive_digest = (root / "docs/LOCAL_DIRECTIVE_DIGEST_2025_2026.md").read_text()
for marker in ("Eastern Cape — Directive 1 of 2025", "Mpumalanga — Amended Practice Directives", "KwaZulu-Natal — Directive 1 of 2026", "Northern Cape — Court Online Practice Directives 1 of 2025"):
    assert marker in directive_digest, f"missing local directive digest section: {marker}"

impact_text = impact
assert "Rule 68 item 3(a): 0.15 replaced by 0.25" in impact_text
assert "Rule 70(10): 10% uplift" in impact_text
assert "Rule 70(10) (substituted with effect from 2 November 1987)" in impact_text
assert "70% uplift" in impact_text
assert "rsagg11694.pdf" in impact_text

tariff_lean = (root / "lean/CriminalAndTariffModels.lean").read_text()
assert "rule68_tariff_blank_entries_are_source_confirmed" in tariff_lean
assert "rule68_tariff_item_5d_xi_is_blank_in_both_substituted_tariffs" in tariff_lean
assert "rule68_tariff_item_10_is_blank_in_both_substituted_tariffs" in tariff_lean
assert "rule68_tariff_source_gaps_are_empty" in tariff_lean
assert "rule70_legacy_increase_from_september_1984_to_september_1985_is_ten_percent" in tariff_lean
assert "rule70_legacy_increase_from_september_1985_to_march_1989_is_ten_percent" not in tariff_lean
assert "rule70_1985_to_november_1987_increase_rate_is_unverified" in tariff_lean
assert "rule70_1985_to_november_1987_section_i_exclusion_is_unverified" in tariff_lean
assert "rule70_november_1987_to_march_1989_increase_rate_is_thirty_five_percent" in tariff_lean
assert "rule70_november_1987_to_march_1989_section_i_is_excluded" in tariff_lean
assert "gn_r2164_1987_rule70_10_is_35_percent_excluding_section_i" in tariff_lean
assert "rule70_section_i_exclusion_applies_to_initial_1984_uplift" in tariff_lean
assert "rule70_legacy_increase_after_1989_is_seventy_percent" in tariff_lean
assert "rule70_section_d_item4_is_a_deleted_historical_entry" in tariff_lean
assert "rule70_tariff_catalogue_has_no_unresolved_source_omissions" in tariff_lean
assert "GN R.1157/2020" in tariff_lean
assert "GN R.2094/1985" in tariff_lean
assert "GN R.2164/1987 clause 42" in tariff_lean

review_pack = (root / "docs/INDEPENDENT_LEGAL_REVIEW_PACK.md").read_text()
site_review = (root / "docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md").read_text()
assert "No reviewer has been engaged" in review_pack
assert "Reviewer declaration" in review_pack
assert "Screen reader" in site_review
assert "Closure rule" in site_review

exec((root / "scripts/check-lean-provenance.py").read_text(), {})

schedule_forms = (root / "lean/ScheduleFormCatalogue.lean").read_text()
for theorem in (
    "form1_edictal_citation_has_seventeen_field_slots",
    "form1_edictal_citation_field_slots_are_unique",
    "form2a_execution_application_has_twenty_four_field_slots",
    "form2a_execution_application_field_slots_are_unique",
    "form2a_service_address_must_be_within_25_kilometres",
    "form2a_email_is_required_when_available",
    "form2a_postal_or_facsimile_address_is_required_when_available",
    "form2a_optional_contact_channels_need_not_be_invented",
    "form3_provisional_sentence_has_twenty_seven_field_slots",
    "form3_provisional_sentence_field_slots_are_unique",
    "gnr3397_form7_fields_are_complete_and_unique",
    "gnr3397_form8_fields_are_complete_and_unique",
    "gnr3397_form11_fields_are_complete_and_unique",
    "gnr3397_form12_fields_are_complete_and_unique",
    "gnr3397_form13_fields_are_complete_and_unique",
    "gnr3397_form14_fields_are_complete_and_unique",
    "gnr3397_form15_fields_are_complete_and_unique",
    "gnr3397_form16_fields_are_complete_and_unique",
    "gnr3397_form18_fields_are_complete_and_unique",
    "gnr3397_form19_fields_are_complete_and_unique",
    "gnr3397_form20_fields_are_complete_and_unique",
    "gnr3397_form21_fields_are_complete_and_unique",
    "gnr3397_formA_fields_are_complete_and_unique",
    "gnr3397_formB_fields_are_complete_and_unique",
    "gnr3397_formC_fields_are_complete_and_unique",
    "gnr3397_formE_fields_are_complete_and_unique",
    "gnr3397_formF_fields_are_complete_and_unique",
    "gnr3397_formH_fields_are_complete_and_unique",
    "gnr3397_formI_fields_are_complete_and_unique",
    "gnr3397_formJ_fields_are_complete_and_unique",
    "additional_form2_fields_are_complete_and_unique",
    "additional_form2a_fields_are_complete_and_unique",
    "additional_form2b_fields_are_complete_and_unique",
    "additional_form2c_notice_fields_are_complete_and_unique",
    "additional_form2c_affidavit_fields_are_complete_and_unique",
    "additional_form9_fields_are_complete_and_unique",
    "additional_form10_fields_are_complete_and_unique",
    "additional_form16a_fields_are_complete_and_unique",
    "additional_form17_fields_are_complete_and_unique",
    "additional_form20a_fields_are_complete_and_unique",
    "additional_form21a_fields_are_complete_and_unique",
    "additional_form26_fields_are_complete_and_unique",
    "additional_formD_fields_are_complete_and_unique",
    "form8_notice_period_is_ten_days",
    "form12_rule35_5_production_period_is_fifteen_days",
    "form13_notice_to_produce_period_is_five_days",
    "form21_deposit_is_ten_percent",
    "form2a_respondent_answer_affidavit_deadline_is_fifteen_days",
    "form16a_document_production_deadline_is_ten_days",
    "form16a_privilege_notice_deadline_is_five_days",
    "form17_rule43_reply_deadline_is_ten_days",
    "form20a_amended_sale_conditions_require_twenty_five_days",
    "form26_bill_inspection_period_is_ten_days",
    "form26_opposition_period_after_inspection_is_ten_days",
    "form26_unqualified_days_use_rule1_court_days",
    "rule70_year_end_exclusion_includes_16_december_and_15_january",
    "rule70_year_end_exclusion_does_not_include_15_december_or_16_january",
    "form26_inspection_expiry_applies_rule1_and_rule70_exclusions",
    "form26_opposition_expiry_is_ten_court_days_after_inspection_expiry",
    "form17_rule43_integrated_defended_route_resolves_service_deadline",
    "form17_rule43_integrated_rejects_incorrect_resolved_deadline",
    "form17_rule43_integrated_no_defence_route_has_no_reply_deadline_duty",
    "form26_rule70_integrated_accepts_opposed_taxation_route",
    "form26_rule70_integrated_rejects_unopposed_taxation_before_both_windows_expire",
    "form26_rule70_integrated_rejects_unexcepted_seasonal_taxation",
    "form26_rule70_integrated_accepts_written_absence_consent_in_season",
    "form17_rule43_late_reply_requires_and_accepts_rule27_condonation",
    "form17_rule43_late_reply_without_good_cause_is_not_condoned",
    "form26_rule70_late_opposition_requires_and_accepts_rule27_condonation",
    "form26_rule70_late_opposition_without_good_cause_is_not_condoned",
    "rule26_bar_rule27_late_extension_and_expiry_order_lift_bar",
    "rule26_bar_rule27_condonation_order_lifts_bar",
    "rule26_bar_rule27_application_alone_does_not_lift_bar",
    "rule26_bar_rule27_condonation_without_good_cause_does_not_lift_bar",
    "form21_auction_to_registration_accepts_complete_workflow",
    "form21_auction_to_registration_rejects_deposit_percentage_mismatch",
    "form21_auction_to_registration_rejects_guarantee_period_mismatch",
    "form21_auction_to_registration_rejects_possession_state_mismatch",
    "form21_auction_to_registration_rejects_transfer_after_cancelled_unreauctioned_sale",
    "form21_auction_to_registration_accepts_transfer_after_reauction",
    "form21_auction_to_registration_accepts_conditional_occupation_and_eviction",
    "form21_auction_to_registration_accepts_chronology_and_evidence_log",
    "form21_auction_to_registration_rejects_notice_after_cancellation",
    "form21_auction_to_registration_rejects_reauction_before_cancellation",
    "form21_auction_to_registration_rejects_transfer_before_reauction",
    "form21_auction_to_registration_evidence_audit_rejects_missing_reference",
    "form21_auction_to_registration_legal_chronology_is_separate_from_evidence_audit",
    "form17_rule43_late_reply_accepts_rule27_late_extension_order",
    "form26_rule70_late_opposition_accepts_rule27_late_extension_order",
    "form17_rule43_late_reply_rejects_extension_application_without_order",
    "form26_rule70_late_opposition_rejects_extension_application_without_order",
    "form17_rule43_late_reply_rejects_extension_without_good_cause",
    "form26_rule70_late_opposition_rejects_extension_without_good_cause",
    "form21_auction_to_registration_accepts_bid_dispute_reauction_chronology",
    "form21_auction_to_registration_rejects_reauction_before_bid_dispute",
    "form21_auction_to_registration_accepts_sheriff_refusal_reauction_chronology",
    "form21_auction_to_registration_rejects_reauction_before_sheriff_refusal",
    "form17_typed_schema_accepts_complete_defended_notice",
    "form17_typed_schema_rejects_missing_applicant_identity",
    "form17_typed_schema_rejects_empty_orders_sought",
    "form17_typed_schema_rejects_reply_after_rule43_deadline",
    "form17_typed_schema_rejects_reply_before_service_date",
    "form17_typed_schema_rejects_missing_reply_service_address",
    "form17_typed_schema_accepts_no_defence_without_reply_fields",
    "form17_typed_schema_rejects_invalid_applicant_signature_date",
    "rule54_form16b_typed_contact_alignment_accepts_complete_supplement",
    "rule54_form16b_typed_contact_rejects_missing_dpp_name",
    "rule54_form16b_typed_contact_rejects_missing_dpp_contact",
    "rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_name",
    "rule54_form16b_typed_contact_rejects_missing_audiovisual_coordinator_contact",
    "rule54_form16b_typed_contact_accepts_authorised_audiovisual_route",
    "rule54_form16b_typed_contact_allows_no_coordinator_when_not_authorised",
    "form26_typed_schema_accepts_complete_taxation_notice",
    "form26_typed_schema_rejects_missing_case_number",
    "form26_typed_schema_rejects_missing_bill_of_costs",
    "form26_typed_schema_rejects_wrong_inspection_period",
    "form26_typed_schema_rejects_wrong_opposition_period",
    "form26_typed_schema_rejects_missing_inspection_address",
    "form26_typed_schema_rejects_invalid_signed_date",
    "form16B_field_catalogue_has_thirty_nine_entries",
    "form16B_field_catalogue_has_no_duplicate_fields",
    "form25_field_catalogue_has_twenty_entries",
    "form25_field_catalogue_has_no_duplicate_fields",
    "form25_has_three_alternative_application_types",
    "form25_application_types_have_no_duplicates",
    "form27_mediation_notice_requires_reasons",
    "form27_mediation_notice_requires_identified_party_and_case",
    "form2b_completion_accepts_consent_service_and_opposed_costs",
    "form2b_completion_rejects_missing_written_consent",
    "form2b_completion_rejects_missing_service_proof",
    "form2b_completion_rejects_costs_when_not_opposed",
    "form2c_completion_accepts_judgment_debtor_route",
    "form2c_completion_accepts_affected_person_with_reasons",
    "form2c_completion_rejects_affected_person_without_reasons",
    "form2c_completion_rejects_missing_payment_proof",
    "form2c_completion_rejects_missing_no_consent_reasons",
    "form2c_completion_rejects_both_costs_alternatives",
    "form2c_completion_accepts_costs_with_reasons",
    "form2c_completion_rejects_uncommissioned_affidavit",
    "form9_summons_completion_accepts_populated_notice",
    "form9_summons_completion_rejects_blank_notice_period",
    "form9_summons_completion_rejects_post_office_box_service_address",
    "form9_summons_completion_rejects_missing_cause_of_action",
    "form10_combined_summons_completion_accepts_source_periods",
    "form10_combined_summons_completion_rejects_blank_notice_period",
    "form10_combined_summons_completion_rejects_non_twenty_day_pleading_period",
    "form10_combined_summons_completion_rejects_missing_particulars",
    "form10_combined_summons_completion_rejects_invalid_service_address",
    "form2_registrar_notice_accepts_complete_application_notice",
    "form2_registrar_notice_rejects_missing_order_terms",
    "form2_registrar_notice_rejects_missing_supporting_affidavit",
    "form2a_respondent_notice_accepts_fifteen_day_response_period",
    "form2a_respondent_notice_rejects_wrong_answering_affidavit_period",
    "form2a_respondent_notice_rejects_missing_applicant_service_address",
    "form2a_respondent_notice_rejects_missing_opposition_service_address",
    "form2a_respondent_notice_rejects_missing_unopposed_hearing_details",
    "form11_discovery_affidavit_accepts_completed_schedules",
    "form11_discovery_affidavit_rejects_unexplained_objection",
    "form11_discovery_affidavit_allows_no_objection_without_grounds",
    "form11_discovery_affidavit_allows_no_former_documents_when_second_schedule_is_accounted_for",
    "form11_discovery_affidavit_rejects_missing_second_schedule_account",
    "form11_discovery_affidavit_rejects_former_documents_without_disposition",
    "form11_discovery_affidavit_rejects_unsworn_affidavit",
    "form12_rule35_notice_accepts_fifteen_day_notice",
    "form12_rule35_notice_rejects_wrong_response_period",
    "form12_rule35_notice_rejects_missing_custodian_instruction",
    "form12_rule35_notice_rejects_missing_compelling_order_warning",
    "form13_notice_to_produce_accepts_five_day_period",
    "form13_notice_to_produce_rejects_wrong_period",
    "form13_notice_to_produce_rejects_undisclosed_documents",
    "form14_inspection_notice_accepts_inspection_alternative",
    "form14_inspection_notice_accepts_objection_with_grounds",
    "form14_inspection_notice_rejects_both_alternatives",
    "form14_inspection_notice_rejects_objection_without_grounds",
    "form14_inspection_notice_rejects_offer_without_place_hours_days",
    "form15_pleading_document_notice_accepts_described_documents",
    "form15_pleading_document_notice_rejects_missing_source_document",
    "form15_pleading_document_notice_rejects_undisclosed_documents",
    "form16_civil_subpoena_accepts_complete_witness_process",
    "form16_civil_subpoena_rejects_missing_privilege_instruction",
    "form16_civil_subpoena_rejects_missing_nonattendance_warning",
    "form18_movable_execution_writ_accepts_complete_warrant",
    "form18_movable_execution_writ_rejects_missing_judgment_amount",
    "form18_movable_execution_writ_rejects_missing_public_auction_direction",
    "form19_security_bond_accepts_unassigned_bond",
    "form19_security_bond_requires_assignment_witnesses_when_assigned",
    "form19_security_bond_accepts_completed_assignment",
    "form19_security_bond_rejects_missing_preservation_undertaking",
    "form20_immovable_attachment_writ_accepts_complete_warrant",
    "form20_immovable_attachment_writ_rejects_missing_prior_writ_return",
    "form20_immovable_attachment_writ_rejects_missing_property_description",
    "form20a_notice_accepts_complete_attachment_notice",
    "form20a_notice_rejects_missing_inventory",
    "form20a_notice_rejects_missing_twenty_five_day_rule_notice",
    "form21a_cancellation_notice_accepts_report_and_requested_relief",
    "form21a_cancellation_notice_rejects_missing_sheriff_report",
    "form21a_cancellation_notice_rejects_missing_sale_date",
    "form21a_cancellation_notice_rejects_missing_purchaser_service_details",
    "form21_current_2024_accepts_permitted_deposit_and_filled_guarantee_period",
    "form21_current_2024_rejects_deposit_other_than_ten_percent",
    "form21_current_2024_rejects_superseded_bank_guaranteed_cheque_only_method",
    "form21_current_2024_requires_principal_disclosure_for_representative",
    "form21_current_2024_accepts_disclosed_representative_principal",
    "form21_current_2024_rejects_unfilled_guarantee_period",
    "form21_current_2024_requires_ten_day_conveyancer_charge_period",
    "form21_current_2024_rejects_minimum_bid_below_one_thousand_rands",
    "form21_current_2024_rejects_missing_rule46_sale_condition",
    "form21_current_2024_rejects_missing_bid_dispute_retender_condition",
    "form21_current_2024_rejects_missing_sheriff_bidder_solvency_condition",
    "form21_current_2024_rejects_missing_purchaser_default_cancellation_process",
    "form21_current_2024_rejects_missing_default_loss_recovery_condition",
    "form21_current_2024_rejects_missing_sheriff_commission_calculation",
    "form21_current_2024_requires_occupational_rental_if_purchaser_already_in_possession",
    "form21_current_2024_accepts_no_occupational_rental_if_not_in_possession",
    "form21_current_2024_requires_delay_interest_if_transfer_delayed_by_purchaser",
    "form21_current_2024_requires_insurance_terms_when_sheriff_demands",
    "form21_current_2024_rejects_missing_title_deed_servitude_terms",
    "form21_current_2024_rejects_missing_no_deficiency_condition",
    "second_schedule_form_a_accepts_complete_provisional_sentence_writ",
    "second_schedule_form_a_rejects_missing_restitution_security_condition",
    "second_schedule_form_b_accepts_complete_immovable_writ",
    "second_schedule_form_b_rejects_missing_special_executable_order",
    "second_schedule_form_c_accepts_two_month_appearance_condition",
    "second_schedule_form_c_rejects_wrong_appearance_period",
    "second_schedule_form_c_rejects_missing_reversal_condition",
    "second_schedule_form_e_accepts_complete_ejectment_writ",
    "second_schedule_form_e_rejects_missing_premises",
    "second_schedule_form_f_accepts_complete_commitment_writ",
    "second_schedule_form_f_rejects_missing_contempt_omission",
    "second_schedule_form_h_accepts_attachment_writ",
    "second_schedule_form_h_rejects_missing_writ_warning",
    "second_schedule_form_i_accepts_authentication_certificate",
    "second_schedule_form_i_requires_commissioner_clause_when_applicable",
    "second_schedule_form_i_accepts_commissioner_clause_when_applicable",
    "second_schedule_form_j_accepts_complete_foreign_service_certificate",
    "second_schedule_form_j_rejects_missing_proof_of_service",
    "form1_edictal_citation_accepts_populated_publication_period",
    "form1_edictal_citation_rejects_unstated_publication_period",
    "form1_edictal_citation_rejects_missing_unknown_whereabouts_statement",
    "form3_provisional_sentence_summons_accepts_complete_claim_and_hearing",
    "form3_provisional_sentence_summons_rejects_missing_supporting_instrument",
    "form3_provisional_sentence_summons_rejects_missing_restitution_security_right",
    "form7_third_party_notice_accepts_populated_periods",
    "form7_third_party_notice_rejects_missing_annexed_grounds",
    "form7_third_party_notice_rejects_non_twenty_day_plea_period",
    "form7_third_party_notice_rejects_invalid_service_address",
    "form8_alleged_partner_notice_accepts_ten_day_period",
    "form8_alleged_partner_notice_rejects_wrong_notice_period",
    "form8_alleged_partner_notice_rejects_invalid_service_address",
    "form8_alleged_partner_notice_rejects_missing_consequence_warning",
    "second_schedule_form_d_accepts_complete_ownership_certificate",
    "second_schedule_form_d_rejects_missing_encumbrance_account",
    "second_schedule_form_d_rejects_missing_deed_registration_details",
    "second_schedule_form_d_rejects_missing_group_areas_status",
):
    assert f"theorem {theorem}" in schedule_forms, f"missing Schedule form schema theorem: {theorem}"

for declaration in ("Form17Rule43IntegratedWorkflowCompliant", "Form26Rule70IntegratedWorkflowCompliant", "rule27FormDeadlineCondonationGrantedFixture", "rule27FormDeadlineCondonationWithoutGoodCauseFixture", "Form17Rule43LateReplyCondonationRouteCompliant", "Form26Rule70LateOppositionCondonationRouteCompliant", "rule27FormDeadlineExtensionWithoutGoodCauseFixture", "Form17Rule43LateReplyExtensionRouteCompliant", "Form26Rule70LateOppositionExtensionRouteCompliant", "rule26BarRule27LateExtensionFixture", "rule26BarRule27ApplicationOnlyFixture", "Rule26BarRule27ReliefCompliant", "Rule26BarLiftedByRule27Relief", "Form21GregorianDateBefore", "Form21FindAuctionEventRecord", "Form21AuctionEventOccursBefore", "Form21AuctionEventEvidenceAuditComplete", "ValidForm21AuctionToRegistrationChronology2024", "Form21AuctionToRegistrationAuditComplete", "form21CancelledReauctionedWorkflowFixture", "form21SheriffReportEventFixture", "form21PurchaserNoticeEventFixture", "form21JudgeCancellationEventFixture", "form21PropertyReauctionEventFixture", "form21TransferRegisteredEventFixture", "form21CancelledReauctionEventRecordsFixture", "form21CancelledReauctionMissingEvidenceFixture", "form21BidDisputeReauctionedWorkflowFixture", "form21SheriffRefusalReauctionedWorkflowFixture", "form21BidDisputeEventFixture", "form21BidDisputeReauctionEventFixture", "form21SheriffRefusalEventFixture", "form21ImmediateReauctionAfterRefusalEventFixture", "form21BidDisputeReauctionEventRecordsFixture", "form21SheriffRefusalReauctionEventRecordsFixture", "ValidForm21AuctionToRegistrationWorkflow2024", "ValidForm17TypedNoticeSchema2026", "ValidForm26TypedNoticeSchema2026", "form17ReplyOnOrBeforeDeadline", "ValidRule54Form16BContactSupplement2026", "Rule54Form16BTypedContactAlignmentCompliant"):
    assert f"def {declaration}" in schedule_forms, f"missing integrated Schedule form predicate: {declaration}"
assert "structure Form21AuctionToRegistrationWorkflow2024" in schedule_forms, "missing integrated Form 21 workflow record"
assert "structure Form21AuctionToRegistrationEventRecord2024" in schedule_forms, "missing typed Form 21 event record"
assert "def ValidForm21AuctionToRegistrationChronology2024" in schedule_forms, "missing Form 21 chronology predicate"
assert "structure Form17TypedNoticeSchema2026" in schedule_forms, "missing typed Form 17 schema"
assert "structure Form26TypedNoticeSchema2026" in schedule_forms, "missing typed Form 26 schema"
assert "structure Rule54Form16BContactSupplement2026" in schedule_forms, "missing typed Rule 54/Form 16B contact supplement"

form_traceability = (root / "docs/FORM_RULE_TRACEABILITY.md").read_text()
form_rows = [
    line for line in form_traceability.splitlines()
    if line.startswith("| First |") or line.startswith("| Second |")
]
assert len(form_rows) == 38, f"expected 38 active form crosswalk rows, got {len(form_rows)}"
assert sum(line.startswith("| First |") for line in form_rows) == 29
assert sum(line.startswith("| Second |") for line in form_rows) == 9
assert any("| 16B |" in line for line in form_rows)
assert any("| 21 |" in line and "GN R.5560/2024" in line for line in form_rows)

# Source-boundary Act-reference identity guard. This verifies that every Act
# number cited in the supplied Rules transcription has an explicit row in
# the repository's permitted-source inventory. It does not validate the
# content or interpretation of any referenced Act.
def act_reference_ids(text: str) -> set[str]:
    return {
        f"{match.group(1)}:{match.group(2)}"
        for match in re.finditer(
            r"\bAct\s+(?:No\.?\s*)?(\d+)\s+of\s+(\d{4})",
            text,
            re.IGNORECASE,
        )
    }


def missing_act_references(source: str, inventory: str) -> set[str]:
    return act_reference_ids(source) - act_reference_ids(inventory)


uniform_rules_source = (root / "Uniform-Rules-of-Court.md").read_text()
source_boundary_audit = (root / "docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md").read_text()
inventory_table = source_boundary_audit.split("| Supplied-text location | Expressly named instrument/reference |", 1)[1].split(
    "This is an initial cross-reference inventory", 1
)[0]
source_act_ids = act_reference_ids(uniform_rules_source)
inventory_act_ids = act_reference_ids(inventory_table)
assert source_act_ids == inventory_act_ids, (
    f"Act-reference inventory mismatch: missing={sorted(source_act_ids-inventory_act_ids)}, "
    f"extra={sorted(inventory_act_ids-source_act_ids)}"
)
assert missing_act_references("Rule cites Act 999 of 2099.", "") == {"999:2099"}, (
    "Act-reference guard negative fixture did not detect an omitted source identifier"
)
print(f"Source-boundary Act-reference identity check passed: {len(source_act_ids)} distinct Act numbers.")

