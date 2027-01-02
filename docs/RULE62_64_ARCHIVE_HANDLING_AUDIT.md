# Rules 62, 64 and 64A — filing/e-Justice bundles and archival time limits

**Audit date:** 1 January 2027  
**Disposition:** Partial  
**Source boundary:** Rule62 base text at Uniform-Rules-of-Court.md:5811–5845; its GN R.6975/2025 e-Justice overlay is referenced only as recorded in the repository's AMENDMENT_REGISTER.md; Rules64/64A at Uniform-Rules-of-Court.md:5916–5930. No outside statutory or commentary premise is imported.

## Rule 62(1)–(7) and GN R.6975/2025 e-Justice filing/bundle overlay

The base Rule62 model covers additional judge copies, document legibility/quality/format and the reproduction route, concise consecutively numbered paragraphs, applicant/plaintiff collation and index at least five days before hearing, attorney name/address on a represented respondent affidavit, registrar's discretionary rejection, and good-cause permission for parties or personally interested persons to inspect/copy at the registrar's office.

The 2026 e-Justice model additionally covers file-access routes, electronic trial bundles, PDF/non-PDF handling, original retention where a non-PDF is used by agreement, represented-affidavit contact details and service-desk assistance for non-e-Justice users. The Rule62(2) exception is now explicit: exhibits/facsimiles do not inherit the ordinary document paper/printing/legibility requirements. Positive/negative cases reject non-exhibit illegibility, missing multi-judge copies, non-PDF without inability/conversion agreement/original retention, missing represented-affidavit details, absent file-access route and unassisted non-E-Justice users.

New base-Rule 62 witnesses now cover (3) concise consecutively numbered paragraphs, (4) the exact five-day bundle boundary and secured pages/index, (5) the represented respondent affidavit's first-page attorney particulars, (6) rejection only where the document is non-compliant, and (7) inspection/copy access only for a party or personally interested person with registrar leave on good cause. **Remaining:** complete every GN R.6975/2025 e-Justice clause-to-model/source-line mapping and amendments/commencement; connect paper and electronic bundle rules where operative text requires; complete service-channel and registrar-access exception coverage; independent practitioner review.

## Rule 64: destruction of documents

The model separates eligibility for the registrar's power from actual discretionary authorisation. Eligibility requires: matter not adjudicated; matter not withdrawn; related documents filed in the registrar's office; three years elapsed from the last filing; and destruction subject to the Archives Act.

The new Rule64CivilDestructionTimeline takes the actual last-document filing date, assessment date and an explicit MonthEndPolicy. Rule64CivilDestructionThreeYearsElapsed calculates the third calendar anniversary using the existing Gregorian helper. Rule64CivilDestructionDateConsistent ties the former elapsed boolean to the computed result. Fixtures cover the day before and the anniversary for a 29 February trigger, strict same-day rejection where that date does not exist, and invalid dates.

**Remaining:** the supplied Rule64 text does not state how a leap-day filing anniversary should be handled in a non-leap year. The implementation exposes clamp-to-month-end and strict-same-day choices as explicit parameters and does not choose between them. Archives Act conditions remain opaque until the directly supplied source corpus contains the operative text; complete source/version reconciliation and independent review.

## Rule 64A: transfer of criminal evidence records

Transfer is mandatory only for minutes of evidence or proceedings in criminal cases, and the 30-year clock runs from disposal of the criminal case. Rule64ACriminalTransferTimeline uses the disposal date—not the date of last filing—and the assessment date plus explicit month-end policy. The date-consistency predicate ties the existing 30-year flag to the calculated anniversary. Tests cover before/on the 30-year leap-day anniversary, strict same-day rejection and invalid dates.

**Remaining:** exact month-end treatment is not specified in the supplied Rule64A text. The Archives Act section 5 depot and custody content remains opaque; source/version and independent review remain open.

## Validation boundary

Rules59–61 passed the full eight-module Lean build in run #1688 for code head 62f84f568b287e14c490c0177c5712999e9a83e3. The Rule62/64/64A combined code at a7bb7d3550ce7d7e1c28d75469345ba8d032c2ec is pending integrated Lean run #1690. Provenance target: 4,900 declaration occurrences, 4,898 unique keys, 420 groups, 419 source-linked; exact module-to-provenance comparison has passed. Pages/source/browser checks pending after documentation commit.

Rules62, 64 and 64A remain **Partial**.


## Rule 62 base filing and inspection regression — 2 January 2027

Added ten witnesses for the remaining base Rule 62(3)–(7) branches: positive/negative concise consecutive paragraph numbering; five-day bundle acceptance and secured-page/index rejection; represented respondent affidavit attorney particulars; registrar rejection only where a document is non-compliant; and inspection/copy permission for a party or interested person only with leave on good cause. This supplements the existing multiple-judge copy, document-format and exhibit/facsimile exception tests.

Code commit `ad95e04dda0aec06cca934989d7468242e2424fc`; provenance refresh `37c0d0cf157b307d09b60d9ae205893e8d4259b9`. Lean/Pages validation pending. The current e-Justice overlay's clause-to-source mapping, service-channel exceptions and independent review remain open.
