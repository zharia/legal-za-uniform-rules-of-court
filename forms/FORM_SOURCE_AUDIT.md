# Schedule form source audit

**Research cut-off:** 18 December 2026  
**Scope:** First and Second Schedules to the High Court Uniform Rules.

## Finding

The supplied 4 July 2025 SAFLII consolidation includes the Schedule's form identifiers and titles, but its Schedule section expressly says: **“FOR FORMS PLEASE SEE SEPARATE PDFs”**. The conversion in `Uniform-Rules-of-Court.md` therefore does not contain the operative form bodies for most entries. A title is not a form body, and a field schema inferred from the title would be fabricated.

## Sources checked

1. **Primary Gazette instruments.** GN R.3397, GG 48571 (12 May 2023; effective 19 June 2023) substitutes or amends a number of Schedule forms. GN R.7531, GG 54757 (29 May 2026; effective 3 July 2026) inserts Form 16B. These Gazette instruments control where their contents are available.
   - [GN R.3397, GG 48571 — official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf)
   - [GN R.7531, GG 54757 — official Gazette PDF](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf)

2. **Department of Justice High Court forms index.** The Department publishes a limited set of PDF eForms at [High Court Uniform Rules forms](https://www.justice.gov.za/forms/form_hcur.htm). The current index exposes 19 forms: First Schedule Forms 2, 2(A), 6, 7, 8, 11–15, 17, 19 and 21, plus Second Schedule Forms A, B, C, E, F and H. It also lists Forms 22–24 as repealed. It does not publish all active forms or all Second Schedule instruments.

3. **Secondary consolidation.** The [SAFLII/UWC consolidation](https://www.uwc.ac.za/files/files/Uniform-Rules-of-Court-F.pdf) is useful for rule text and form titles, but it also states that the printable forms are separate PDFs. It is not a substitute for the Gazette where a form has been substituted.

## GN R.3397/2023 — primary form text now located

The English portion of GN R.3397, GG 48571, contains complete form text on Gazette pages 69–88 (internal form pages 21–40). The forms substituted there are:

- **First Schedule (15):** Forms 1, 2(A), 3, 7, 8, 11, 12, 13, 14, 15, 16, 18, 19, 20 and 21.
- **Second Schedule (5):** Forms A, B, C, E and J.

The Gazette itself is the controlling source for these substituted forms. The 4 July 2025 consolidation omits their bodies, but the official 2023 Gazette PDF contains them. The 19 other active First Schedule forms and 5 other Second Schedule forms are not supplied by this Gazette. Five have active Department portal PDFs (Forms 2, 2(A), 17, F and H) whose currency is unresolved; the remaining 19 need their primary source located. The portal's Form 6 PDF is excluded because that form is repealed.

## Currency check of all Department-hosted PDFs

The Department portal is mixed-currency, not a reliable version selector. All 19 linked PDFs were opened and checked against the Gazette form substitutions:

- **Superseded by GN R.3397/2023:** First Schedule Forms 2(A), 7, 8, 11, 12, 13, 14, 15 and 19; Second Schedule Forms A, B, C and E. Their portal copies retain pre-amendment “Supreme Court” wording/layout and must not be used instead of the 2023 Gazette forms. The Gazette's Form 2A (Rule 46A application) is distinct from the portal's Form 2(A) notice of motion.
- **Official portal copy; later replacement not yet located:** First Schedule Forms 2 and 17; Second Schedule Forms F and H. These four active forms retain “Supreme Court” wording. They were not among the forms substituted by GN R.3397/2023, so the wording alone does not prove that the PDFs are legally superseded. Their currency must be checked against later Gazette instruments before they are adopted as current templates.
- **Repealed portal copy:** Form 6 (Assignment of Bail Bond) is marked repealed in the First Schedule catalogue by GN R.373 of 2001. The Department index still links a PDF for it; that PDF is not an operative form and must not be used.
- **Later portal version:** Form 21 is explicitly dated 22 November 2024 and reflects later execution-sale amendments. It is later than the 2023 Gazette Form 21 and must be reconciled with GN R.5560/2024 and the current Rule 46 text.

Thus the portal is not uniformly stale: 13 PDFs are positively superseded by the 2023 Gazette, Form 6 is expressly repealed, four active PDFs are official but unresolved references, and Form 21 is a later version requiring source reconciliation. No field-level Lean schema is inferred from a PDF merely because it is hosted by the Department.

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
