## GN R.7532/2026 — Rule 49(13) semantic model — 19 December 2026

The primary Gazette text has now been translated into a separate typed Lean overlay in `lean/TrialAndRemedialModels.lean`. It represents the application by a party desiring security, the good-cause threshold, the two permitted forums (court granting leave or court of appeal), the requirement for a court order before security is operative, and the registrar's obligation to fix the amount after an order. The model deliberately does not retain the superseded automatic appellant-security condition. Three propositions check these dependencies. The Rule 49(13) overlay and related Rule 70 history are included in a successful full Lean build and unfinished-proof/axiom guard at [CI #50409987403](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50409987403).

Primary source: [GN R.7532/2026, GG 54757](https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf) (English text, Gazette pp. 260–262); commencement 3 July 2026.

# Amendment register — High Court Uniform Rules

**Research cut-off:** 19 December 2026  
**Canonical base text retained in** `Uniform-Rules-of-Court.md`: the supplied SAFLII consolidation updated to 4 July 2025, last reviewed there on 30 May 2025.

This register deliberately keeps the supplied consolidation immutable. Later amendments are separate, source-linked overlays until the complete consolidated text and all operative commencement provisions have been reconciled. The Lean models must not silently mix historical and current law.

**Index freshness limitation:** the Department of Justice public Gazette index labels its 2026 listing "As on 07 Dec 2026". This register was researched through 19 December 2026, including a search for later High Court Uniform Rules notices, but the index itself does not certify Gazette coverage after 7 December. Recheck the Gazette/Rules Board index before relying on this register for a later date.

## Verified later amendments

## Rule 67 primary-source reconciliation — GN R.1157/2020 and GN R.3397/2023

The Rule 67 tariff transition has now been checked against the original Gazette page images, not only the consolidation annotations:

- [GN R.1157/2020, GG 43856, official DoJ PDF](https://www.justice.gov.za/legislation/notices/2020/20201030-gg43856rg11190gon1157-RulesBoard_HighCourt.pdf), printed pp. 73–74. Item 5 substitutes the tariff. The previous item 67(a) fee categories are bracketed deletions; item 67(b) is R2.00; item 67(c)(i) is R2.00 per 100 typed words or part; item 67(c)(ii) is R1.00 per A4 photocopy page or part. The notice commences on 1 December 2020.
- [GN R.3397/2023, GG 48571, official DoJ PDF](https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf), printed p. 59, item 17. The replacement removes the typed-word charge, renumbers the prior photocopy paragraph (ii) as paragraph (i), and increases the A4 photocopy charge from R1.00 to R2.20. Commencement is 19 June 2023.

The Rule-specific visual proof closes the Rule 67-specific source/version subtask for these two notices. It does not close either instrument's full audit: both notices affect other Rules and/or Schedule forms, which remain recorded in `docs/AMENDMENT_IMPACT_MAP.md`.


The complete chronology and its current annotation-derived impact map are indexed in [docs/AMENDMENT_CHRONOLOGY.md](docs/AMENDMENT_CHRONOLOGY.md) and [docs/AMENDMENT_IMPACT_MAP.md](docs/AMENDMENT_IMPACT_MAP.md). The latter maps all 123 chronology entries at Rule level: 107 base-source instruments, ten older tariff notices, five later Gazette overlays and the original promulgation. Six older tariff notices have Gazette-reproduction checks (GN R.1546/1978, R.1577/1979, R.1996/1984, R.210/1989, R.810/1986 and R.2164/1987); five Rule-impact attributions remain secondary-source only (GN R.639/1975, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985).

| Gazette | Notice | Publication | Effective date | Subject | Ingestion state |
|---|---|---:|---:|---|---|
| GG 48571, RG 11581 | GN R.3397 | 12 May 2023 | 19 June 2023 | Amendments to Rules 6, 8, 16–19, 21, 34, 36, 43, 46, 46A, 53, 58, 59, 67–71 and First/Second Schedule forms | Primary Gazette inspected; 23 substituted form bodies transcribed in forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md; visual proofreading and field-level modelling remain open |
| GG 52750, RG 11838 | GN R.6230 | 30 May 2025 | 4 July 2025 | Rules 41A, 68A and 70 | Incorporated in the supplied 4 July 2025 base text; Rule 41A notice model and Rule 68A intermediary-fee model are present in Lean. Rule 70 body and tariff require a distinct, exhaustive subrule/tariff audit; do not treat source incorporation as completed semantic modelling |
| GG 53149, RG 11865 | GN R.6504 | 15 August 2025 | 19 September 2025 | Rule 1 class-action definition and Rule 70 taxation procedure (subrules 1–6) | Source history identified; class-action predicate added; taxation procedure models cover core notice, discretion, document request and wasted-cost gateways |
| GG 53572, RG 11899 | GN R.6753 | 24 October 2025 | 28 November 2025 | Rule 68 sheriff tariff; substitution of Rule 70 attorney tariff | Gazette tariff inspected and encoded in separately versioned Rule 68/70 overlays; Rule 68 items 5(d)(xi) and 10 are blank in both the 2020 and 2025 substituted tariffs, while Rule 70 D4 was deleted by GN R.1157/2020; independent item-by-item legal review remains open |
| GG 53897, RG 11922 | GN R.6975 | 24 December 2025 | 30 January 2026 | Definitions in Rule 1; insertion of Rules 1A and 1B; Rules 4A, 6, 37, 37A, 49, 49A, 50, 51, 52, 53 and 62 | Gazette inspected; e-Justice and selected appeal gateways modelled; exhaustive subrule/exception and operational-court review remains open |
| GG 54757, RG 7531 | GN R.7531 | 29 May 2026 | 3 July 2026 | Substitution of Rule 54 and insertion of First Schedule Form 16B (criminal subpoena) | Primary Gazette inspected; Rule 54 and Form 16B field catalogue modelled |
| GG 54757, RG 7532 | GN R.7532 | 29 May 2026 | 3 July 2026 | Rule 49(13): security for appeal costs becomes an application on good cause; registrar fixes security where ordered | Primary Gazette inspected; application and registrar-fixing gateway modelled |
| GG 54757, RG 7530 | GN R.7530 | 29 May 2026 | 3 July 2026 | Magistrates' Court Rules; not an amendment to the High Court Uniform Rules | Excluded from this project's legal scope |

## Source documents

- Department of Justice, Rules Board notices index: https://justice.gov.za/rules_board/RB_Notices.html
- GN R.3397, GG 48571 (12 May 2023), High Court amendments and Schedule forms: https://www.justice.gov.za/legislation/notices/2023/20230512-gg48571rg11581gon3397-RB-HC.pdf
- GN R.6975, GG 53897 (24 December 2025), High Court amendments: https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf
- GN R.6753, GG 53572 (24 October 2025), Rules 68 and 70 tariffs: https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf
- GN R.7532, GG 54757 (29 May 2026), Rule 49(13): https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf
- GN R.7531, GG 54757 (29 May 2026), Rule 54 and Form 16B: https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf
- GN R.6230, GG 52750 (30 May 2025), Rules 41A, 68A and 70: https://justice.gov.za/legislation/notices/2025/20250530-gg52750rg11838gon6230-RB-HC.pdf
- Department of Justice notices archive (2026): https://justice.gov.za/legislation/notices/notice_list.html

The Rules Board index confirms the 2025 and 2026 notices and their subject matter. ProceduralFramework.lean now contains 23 typed dated overlay records covering the affected rule references; this is a recent-amendment ledger, not a complete reconstruction of every historical amendment since 1965. GN R.6975 states commencement on 30 January 2026. GN R.6753 states commencement on 28 November 2025. Both GN R.7531 and GN R.7532 expressly commence on 3 July 2026. The Rule 49(13) amendment replaces the former automatic appellant security requirement with a good-cause application by a party desiring security to either the court granting leave or the appeal court; where security is ordered, the registrar fixes its amount. GN R.7531 substitutes Rule 54 and inserts Form 16B; the instrument is transcribed and modelled in the Rule 54 and Schedule modules.

## Material changes identified in GN R.6975

- Rule 1 now defines conventional method, document, e-Justice system, electronic, electronic communication, electronic mail address, hard copy, hyperlink, PDF, registered user and service desk; it revises deliver, party and registrar, and recognises electronic signatures.
- Rule 1A limits e-Justice application to courts where the system is operational.
- Rule 1B regulates e-Justice scope, registered-user obligations, PDF uploads, file integrity/legibility, hyperlinks, paper originals, oversized documents, technical failures, filing/rejection timestamps, service desk assistance, and the interaction of e-Justice and conventional service.
- Rule 4A changes subsequent-document service methods and repeals subrule (5).
- Rule 6(12)(c) revises reconsideration of urgent orders granted in a person's absence.
- Rule 37(6)(j) allocates responsibility for conventional and electronic trial bundles.
- Rule 37A adjusts case-management conference mode and the case-management record supplied to the trial judge.
- Rule 49 changes leave-to-appeal timing, set-down, record preparation, omitted documents, security, and appeal heads.
- Rules 49A, 50, 51 and 52 revise criminal appeal/review addresses, record delivery and service channels.
- Rule 53 updates review-record delivery and access through e-Justice, email or hard copy.
- Rule 62 updates multi-judge copies, document standards, representative contact details, file access and electronic trial bundles.


GN R.6504 also inserts the Rule 1 definition of "class action" and amends the Rule 70 taxation procedure (including the taxing master's jurisdiction, document requests, indemnity/necessity standard, written consent to taxation in absence, notice exceptions, wasted costs and copying-fee discretion). The current Lean model contains a class-action definition predicate; the Rule 70 module separately models the taxation jurisdiction, document request, notice/objection, discretionary cost allowance, copying and wasted-cost gateways. Full exception-by-exception review remains outstanding.

## GN R.6753 tariff facts extracted

**Primary-source classification of the three Gazette ellipses:** Rule 68 items 5(d)(xi) and 10 are blank in the official 7 August 2020 substituted tariff (GN R.858/2020, GG 43592, pp. 24–25) and remain blank in the 24 October 2025 tariff (GN R.6753/2025, GG 53572, pp. 137–138). They are source-confirmed blank positions, not missing transcription text. Rule 70 Section D item 4 was expressly deleted by GN R.1157/2020, GG 43856, item 8, effective 1 December 2020; its later ellipsis is a historical deletion marker. The Lean model records both blank Rule 68 entries, the Rule 70 D4 deletion and an empty unresolved source-gap list. No fee or description is inferred. Sources: [GN R.858/2020, official Government Gazette](https://www.gov.za/sites/default/files/gcis_document/202008/43592rg11156gon858_0.pdf); [GN R.6753/2025](https://justice.gov.za/legislation/notices/2025/20251024-gg53572rg11899gon6753-RB-HC.pdf); [GN R.1157/2020](https://www.saflii.org/za/gaz/ZAGovGaz/2020/1022.pdf).

Rule 68's replacement tariff includes, among other changes, these amounts (all in rand):

- Item 1 registration: R17.00.
- Item 2(a) service: R105.00; separate document: R17.00.
- Item 2(b) attempted service: R78.00.
- Item 3(a) travel: R8.00/km.
- Item 5(a)(i) personal arrest: R132.00.
- Item 5(b) ejectment: R362.00 first hour; R167.00 each further half-hour.
- Item 5(c)(i) immovable execution: R310.00.
- Item 5(c)(ii) notices: R29.00 first; R11.00 each additional identical notice.
- Item 5(c)(iii) valuation report: R78.00 per half-hour.
- Item 5(c)(xii) affixing sale notice: R66.00 plus travel.
- Item 5(c)(xiv) immovable sale commission: 6% first R100,000; 3.5% R100,001–R400,000; 1.5% balance; R3,000 minimum and R40,000 maximum.
- Item 5(d)(i) payment on presentation: 9%, minimum R106.00, maximum R1,032.00.
- Item 5(d)(x) movable sale commission: 9% first R15,000 then 6%, maximum R14,444.00.
- Item 6(a) inventory: R196.00/hour; item 7 return: R64.00; item 8 bond: R38.00; item 9 copies: R9.00/page.
- Item 11 criminal-session attendance: R157.00/hour, capped at R712.00/day.
- Item 16 interpleader: R993.00; item 17 urgent/after-hours additional fee: R350.00.

GN R.858/2020 already prints Rule 68 items 5(d)(xi) and 10 as blank positions in the substituted tariff; GN R.6753/2025 retains those blanks. The 2025 instrument supplies item 9 as R9.00/page, resolving the earlier malformed amount in the 2025 source text. No operative fee wording exists at the two blank positions in either controlling substituted tariff. Do not invent entries.


## Rule 70 replacement tariff — further extraction

GN R.6753's replacement Rule 70 tariff was inspected through Section F. It confirms that Section D4 is printed as an ellipsis ("4. …") in the Gazette itself; this is not merely a failed text extraction. Section D7 adds an R2.00-per-page online-court-portal upload tariff. Other verified 28 November 2025 values include:

- Section A: attorney R440.00 and candidate attorney R137.00 per quarter-hour or part (items A1–A9 and A11, subject to item-specific scope); A10 cross-refers to Rule 69.
- Section B: formal documents R177.00/page; other specified documents R440.00/page; letters/email R177.00/page.
- Section C: perusal R89.00/page; sorting/pagination R440.00 attorney and R137.00 candidate attorney per quarter-hour.
- Section D: copies R8.00/page; translation arrangement R440.00/R137.00 per quarter-hour; calls R148.00/R45.00 per five minutes; D4 ellipsis; testimony remains reasonable/discretionary; D6 15% uplift where ordered under Rule 67A(4)(a); D7 portal upload R2.00/page.
- Section E: bill-drawing/settlement 11%; taxation arrangement 11% first R10,000, 6% next R10,000, 3% balance; minimum fee R350.00 per item for E1/E2; E3 certificate and taxing-officer consequences.
- Section F: warrant drafting/issue/execution R874.00; reissue R219.00.

The Lean model retains the original 4 July 2025 Rule 70 catalogue and adds a separately named overlay effective 28 November 2025. This preserves historical source values while making the later rates available. The D4 ellipsis is a historical deletion marker under GN R.1157/2020, not a current tariff item.


## 2026 Rule 54 and Form 16B — verified primary text

GN R.7531, GG 54757, effective 3 July 2026, substitutes Rule 54. The new text:

- identifies the Director of Public Prosecutions or private prosecutor/legal representative as the issuer of indictment writs, directed to the sheriff;
- requires a notice of trial endorsed on or annexed to the indictment and copies, specifying court, session and time;
- allocates criminal subpoenas to the registrar's office for issue by the DPP or private prosecutor and service by the sheriff;
- requires the subpoena to correspond substantially with Form 16B;
- specifies personal service, substituted delivery to a person apparently at least 16 at the witness's residence/business/employment, and affixing to the outer/principal door where the premises are kept closed to prevent service;
- requires service as near as possible between 07:00 and 19:00, a return describing the manner of service, and filing of the return and original subpoena in the docket or with the registrar;
- requires court reference/case number, appearance particulars, section 158 information, audiovisual contact where applicable, DPP contact and non-compliance consequences;
- requires remote-testimony links and proof of the link and any response where audiovisual testimony is authorised;
- updates contempt-fine warrant execution and applications to change the place of trial.

Form 16B's field catalogue is now in ScheduleFormCatalogue.lean, including court/accused/witness identifiers, guardian/appropriate-adult details, contact data, evidence-production list, audiovisual testimony, section 158 notices, witness duties and consequences, signature/receipt blocks, service return alternatives and proof of remote-link transmission. An accessible Markdown working transcription is available at forms/FORM_16B_CRIMINAL_SUBPOENA.md; it is not a visual facsimile and the official Gazette form remains authoritative.

GN R.7532, GG 54757, effective 3 July 2026, replaces Rule 49(13): security is no longer an automatic precondition imposed on every appellant. A party seeking security must apply on good cause to the court granting leave or the appeal court; if ordered, the registrar fixes the amount.

## Work required before claiming current-law coverage

1. Rebuild the canonical consolidated text as a dated release or overlay, not by silently editing the historical 4 July 2025 base. GN R.6230 is already reflected in that base: Rule 41A(2)(a), Rule 68A(1)(a) and the amended Rule 70 provisions carry the Gazette annotation. Its ingestion status is therefore closed; its full semantic audit remains open.
2. [x] Reconcile source-visible Rule 68 amounts and percentage caps against GN R.6753; source-confirm that items 5(d)(xi) and 10 are blank in GN R.858/2020 and GN R.6753/2025.
3. [ ] Complete exhaustive subrule/exception review of the Rule 70 taxation body; the tariff has a 28 November 2025 overlay and D4 is a deleted historical item under GN R.1157/2020.
4. [ ] Complete exhaustive subrule-level detail and negative/exception coverage for the selected GN R.6975 Rule 1B and Rules 49A/50–53/62 models. Rule 1B(1)'s six application areas and subrule (10)'s new-case/legacy-case channel distinction are now separately typed and machine-checked. Numeric Rule 30(2), Rule 49 leave/set-down and Rule 50 appellant/respondent set-down windows are explicit in Lean (including Rule 50's 40-court-day appellant period and respondent's right to apply at any time before expiry of the 60-court-day period, if the appellant has not applied). Rule 49 record copies/certification, Rule 50 deemed prosecution and Rule 53 15-day dispatch/reasons obligations are now represented; elapsed-day versus court-day integration remains separate work.
5. [x] Working text transcriptions cover all 38 active Schedule identifiers: 23 forms substituted by GN R.3397/2023, 14 additional active forms outside that set, and Form 16B under GN R.7531/2026. Current Forms 2 and 2(A) are transcribed from GN R.3/2016; current Form 17 from GN R.1318/2018. The legacy DoJ portal PDFs are explicitly not current templates. Form D's working body is transcribed from the [SAFLII one-page PDF](https://www.saflii.org/images/uniformrules/59_1959_supreme_court_2_second_schedule_form_d.pdf); its extracted text agrees with the transcription, but its page image is inaccessible and authoritative body/current-use verification remains open. Form 25 has been checked against the primary GN R.518/2009 Gazette scan, pp. 64–65, and its heading errors corrected. [ ] Independently proofread the other 37 active form texts against primary page images and add field-level schemas and Rule-to-form relationships. Form 6 is repealed despite its portal listing. Form 16B has a 39-field schema and Markdown working transcription, not a visual facsimile; Form 25 now has a 20-field catalogue.
6. [x] GitHub Actions #262 passed the corrected Rule 41A urgent-dispensation predicate. Rule 49/Form 16B and Rule 54 models passed #255, #257 and #259–#260; GitHub Actions #265 passed the Form 16B-after-16A schedule ordering and #266 passed Rule 54 original-on-request/electronic-service-proof refinements. GitHub Actions #267 passed the final Rule 41A field-name clarification; #268 passed the 23-entry typed amendment provenance ledger. GitHub Actions #269 passed the Rule 49 security-order consequence theorem; #270–#271 passed numeric Rule 30 and Rule 49 timelines. GitHub Actions #272–#274 passed the numeric Rule 50 set-down model. GitHub Actions #275 passed the Rule 53 15-day dispatch/reasons, applicant-notification, record-access and transcription-cost predicates. Rule 49 record-copy correction passed #276; merits-sensitive formal-document omission and Rule 51/52 delivery refinements passed #288. The first Rule 50 deemed-prosecution grouping failed #277 and was corrected in #279. Later written-application/address refinements exposed grouping defects in #281–#282; #286 corrected the grouping but exposed a respondent-proof projection error. The final proof projection passed #287. GitHub Actions #289 passed the Rule 30 post-expiry lower-bound refinement. The earlier seven-module build passed GitHub Actions [#371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472), including the Rule 54 service-method conditions, Form 16B 39-field count/uniqueness theorems, South African holiday calendar (including seventeen verified one-off declaration dates across 16 Gazette instruments and Sunday observance), 2021–2036 term/recess windows (64 entries), sixteen Easter recesses, the flagged January 2024 overlap, 123-instrument amendment chronology and date-based Rule 30/49/50/53 deadlines, exact hour/minute arithmetic and explicit month/year arithmetic. That seven-module milestone is superseded by the eight-module build and unfinished-proof/axiom guard in #1449 recorded below. Documentation-only updates do not alter the Lean code commit.
7. [ ] Obtain independent South African High Court procedural-law review.

## Source hierarchy and legal caution

Primary Government Gazette instruments and Department of Justice / Rules Board records take precedence over third-party consolidations. This register is research and engineering provenance, not legal advice. Compilation proves only that the Lean source type-checks; it does not certify legal correctness or completeness.


## Historical instrument chronology

The source consolidation's front matter lists 1965–2025 amendments and effective dates. That list has been normalised into a 123-record chronology, including the original GN R.48, the GN R.841 correction to GN R.645 and five post-consolidation instruments through GN R.7532. See [docs/AMENDMENT_CHRONOLOGY.md](docs/AMENDMENT_CHRONOLOGY.md). The typed Lean record checks chronology count and date validity. This does not yet map every historical instrument to every affected rule/subrule.

## Current proposals — not enacted law (research cut-off 19 December 2026)

The following invitations to comment are published by the Rules Board. They are recorded for horizon scanning only and must **not** be applied as operative Uniform Rules unless and until a final Gazette amendment is published and its commencement date is verified.

| Proposal | Publication | Proposed subject | Comment deadline | Status at cut-off |
|---|---:|---|---:|---|
| [Proposed amendments to Uniform Rules 1 and 4 and Magistrates' Courts Rules 2 and 9 (service of process)](https://www.justice.gov.za/rules_board/invite/20261210-RB-InviteToComment-URC1_URC4_MCR2_MCR9.pdf) | 10 December 2026 | New/changed service definitions; new Rule 4(1A), proposed Rule 4(1B) provisions and Rule 4(1C); access-controlled premises, returns of service, supplementary notification and service at sheriff's office; ancillary changes | 27 February 2027 | Open invitation to comment; proposal only |
| [Proposed online-portal interpleader tariff item for sheriffs](https://www.justice.gov.za/rules_board/RB_Comment.html) | 11 December 2026 | Proposed amendment to Uniform Rule 68 item 16 and Magistrates' Courts tariff Table C item 26 for sheriff registration of interpleaders on an online court portal | 12 February 2027 | Open invitation to comment; proposal only |

The official [Rules Board invitations-to-comment page](https://www.justice.gov.za/rules_board/RB_Comment.html) is the current source for proposal status. These proposals do not alter the effective-law model as at 19 December 2026.


## Calendar provenance update

Local-division calendars and term calendars beyond 2036 remain separate calendar work; Directive 1/2025 now supplies the 2028–2036 national Superior Court terms and Easter recesses. The 2028–2036 schedule is formalised in `ProceduralFramework.lean` and documented in [docs/PUBLIC_HOLIDAY_CALENDAR.md](docs/PUBLIC_HOLIDAY_CALENDAR.md). The 64 combined term/recess windows and 16 Easter recess periods passed Lean CI [#329](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50356772012).


The calendar engine was extended with calendar-month/year arithmetic and explicit month-end handling. Rule 36(8)(a)'s two-month examination report period and Rule 37B's 24-month set-down period plus subsequent 30-court-day registrar notice are date-resolved; the full Lean build passed in [CI #50409987403](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50409987403).

## Latest executable verification — 31 December 2026

The full eight-module Lean build and unfinished-proof/axiom guard passed in [GitHub Actions #1450](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53016536176), commit `3c13b2c799a135d7137dc69846c11a3c703cdc6c`. The provenance inventory records 4,372 declarations across eight Lean modules, including 416 declarations in `ScheduleFormCatalogue.lean` and the full Form 21 conditions 1–14 document-completion checklist. This code update does not alter the 123-instrument chronology or resolve the five older tariff primary-source gaps. Pages/provenance/source/browser validation is tracked separately in the current progress ledger.



## Historical tariff amendments — primary-source checks added 19 December 2026

The 123-instrument impact map has been upgraded with three full Gazette-reproduction checks:

- **GN R.1577, GG 6594 (20 July 1979), p. 3:** Rule 68 item 3(a) replaced “0.15” with “0,25”. [Gazette reproduction](https://media.lawlibrary.org.za/media/legislation/274070/source_file/ff3f874a8426cd1a/rules-regulating-the-conduct-of-the-proceedings-of-the-several-provincial-and-local-divisions-of-the-high-court-of-south-africa-amendment.pdf).
- **GN R.1996, GG 9413 (7 September 1984), p. 15:** inserted Rule 70(10), increasing costs taxed and allowed under the tariff (excluding Section I) by 10%. [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg9413.pdf).
- **GN R.210, GG 11694 (10 February 1989), effective 10 March 1989:** replaced Rule 70(10) with a 70% increase for acts performed after commencement, excluding tariff Section I. Its preamble also lists the earlier Rules amendments. [Gazette reproduction](https://www.lac.org.na/laws/GGsa/rsagg11694.pdf).

Five older tariff impacts (GN R.639/1975, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985) remain attributed to AfricanLII's consolidated amendment annotations pending direct Gazette text checks. GN R.810/1986 is verified against Gazette 10212, p. 4, and is not part of the unresolved five. GN R.1546/1978 has been checked against its original Gazette (GG 6120, 28 July 1978, p. 14): it substituted “100” for “50” in Rule 70(1), a historical amendment distinct from the later Rule 70(10) percentage-uplift sequence. The 1989 GN R.210 preamble independently confirms these notices in the historical amendment chain, but does not by itself establish their exact provision-level effect. The map does not claim a complete subrule/form-version mapping. The Rule 70 historical tariff model records the 10% uplift from GN R.1996/1984 as expressly excluding Section I. It deliberately marks the 13 September 1985–9 March 1989 rate and Section I status unknown because GN R.2094/1985 primary texts have not been obtained. GN R.210/1989 sets 70% excluding Section I; GN R.2410/1991 sets 100%; GN R.974/1993 introduces the tariff regime from 1 July 1993; GN R.1557/1996 deletes the Section I parenthetical. The former pre-February-1989 zero regime was incorrect and has been split into pre-September-1984 (0%), the verified September-1984-to-September-1985 10% regime, and an explicit unknown interval from September 1985 to March 1989 pending GN R.2094/1985 primary texts.


## Form formalisation verification update — 31 December 2026

The eight-module Lean build and unfinished-proof/axiom guard passed in [run #1456](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53021008618) (Form 21 discretionary workflows), [#1457](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53021484774) (Form 21 typed financial terms), [#1458](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022157123) (Form 17 conditional Rule 43 reply) and [#1459](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022507745) (Form 26 sequential taxation windows). The provenance/legal-coverage/site/browser checks passed in [Pages run #2861](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022640436).

The current provenance inventory is **4,431 declarations across eight Lean modules**, including **473 declarations in ScheduleFormCatalogue.lean**. The additions do not resolve the five older tariff primary-source gaps, the 17 active-form image-proof gaps or the Form 16B Rule 54 discrepancy. M5 remains Partial.


## Rule 70(3B) deadline resolver — verification update

The Form 26/Rule 70(3B) date resolver applies Rule 1's default court-day unit and the express 16 December–15 January exclusion in Rule 70(3B)(b). It passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1464](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53024642083), commit 436603f32542ed72872c4b746f58491b8cf51dfd. The current provenance inventory is 4,441 declarations across eight Lean modules, including 483 declarations in ScheduleFormCatalogue.lean. Final provenance, legal-coverage, site and browser validation after line-map correction passed in [Pages run #2895](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53025085475).
