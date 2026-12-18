# Schedule form source audit

**Research cut-off:** 18 December 2026  
**Scope:** First and Second Schedules to the High Court Uniform Rules.

## Finding

The supplied 4 July 2025 SAFLII consolidation includes the Schedule's form identifiers and titles, but its Schedule section expressly says: **“FOR FORMS PLEASE SEE SEPARATE PDFs”**. The conversion in `Uniform-Rules-of-Court.md` therefore does not contain the operative form bodies for most entries. A title is not a form body, and a field schema inferred from the title would be fabricated.

## Sources checked

1. **Primary Gazette instruments.** GN R.3397, GG 48571 (12 May 2023; effective 19 June 2023) substitutes or amends a number of Schedule forms. GN R.7531, GG 54757 (29 May 2026; effective 3 July 2026) inserts Form 16B. These Gazette instruments control where their contents are available.
   - [GN R.3397, GG 48571 — official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
   - [GN R.7531, GG 54757 — official Gazette PDF](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

2. **Department of Justice High Court forms index.** The Department publishes a limited set of PDF eForms at [High Court Uniform Rules forms](https://www.justice.gov.za/forms/form_hcur.htm). The current index exposes Forms 2, 2(A), 6, 7, 8, 11–15, 17, 19 and 21, plus Second Schedule Forms A, B, C, E, F and H. It also lists Forms 22–24 as repealed. It does not publish all active forms or all Second Schedule instruments.

3. **Secondary consolidation.** The [SAFLII/UWC consolidation](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf) is useful for rule text and form titles, but it also states that the printable forms are separate PDFs. It is not a substitute for the Gazette where a form has been substituted.

## Currency check of Department-hosted PDFs

The existence of a PDF on the Department website does not, by itself, prove that it is the latest operative form. The linked Form 2(A) still uses legacy “Supreme Court” terminology and an older address/service layout, whereas later amendments to Rule 6 and GN R.3397/2023 changed the required contact/address particulars and service framework. The linked Form 7 and Form 11 similarly require a line-by-line reconciliation with the current Gazette forms before they can be adopted as current templates.

Accordingly, these PDFs are catalogued as **officially hosted legacy reference copies**, not presumed current forms. No field-level Lean schema has been inferred from them in this audit.

## Form 16B — verified exception

GN R.7531 supplies the complete Form 16B text in the Gazette itself. The repository contains:
- `forms/FORM_16B_CRIMINAL_SUBPOENA.md`, an accessible working transcription explicitly not represented as a facsimile;
- a 39-entry typed field catalogue in `lean/ScheduleFormCatalogue.lean`, with count and uniqueness theorems;
- Rule 54 service predicates that distinguish personal/substituted/affixed service under Rule 54(6) from the additional agreed electronic copy-transmission record appearing in Form 16B's return-of-service section.

## Outstanding source dependencies

The following cannot responsibly be completed from the currently verified material:

- Full current printable bodies for the remaining active First Schedule forms;
- Full current printable bodies for the remaining active Second Schedule forms;
- Exact current versions of forms where GN R.3397/2023 or later instruments substituted the form;
- Any form whose only available Department-hosted PDF is a legacy copy that has not been reconciled against the Gazette.

A future extraction must record, for every form, the controlling Gazette, publication and commencement dates, page references, exact form identifier, current/repealed status, source file hash, transcription status and independent verification. Where no current official source is available, the entry must remain a documented source gap rather than a reconstructed template.

## Operational rule

Do not label a form “current”, “official template” or “complete” merely because a Department or third-party website hosts a PDF with the matching title. Confirm the operative version against the Gazette amendment history first.
