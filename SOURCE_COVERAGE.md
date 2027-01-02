# Source coverage index

This index records the locations of numbered rules and Schedule forms in
`Uniform-Rules-of-Court.md`, the supplied consolidation (7,374 extracted
Markdown lines). Line numbers refer to that Markdown file, not the source PDF.
Rules 1A and 1B are later overlays introduced by GN R.6975/2025, effective
30 January 2026; they therefore have no line location in the 4 July 2025 base
conversion and are linked to their Gazette source in the amendment register.

## Rules

| Rule | Heading | Source line | Lean coverage |
|---|---|---:|---|
| 1 | Definitions | 310 | Foundational model |
| 1A | Electronic filing and service definitions (2026 overlay) | GN R.6975/2025 | Partial conditional e-Justice scope model; operational activation remains a factual dependency |
| 1B | Electronic filing and service procedures (2026 overlay) | GN R.6975/2025 | Expanded partial Rule1B e-Justice scope and operational controls |
| 2 | Sittings of the Court and recess periods | 358 | Partial model |
| 3 | Registrar’s office hours | 391 | Rule 3 office-hours model refined: judge-directed mandatory acceptance is limited to process/document acceptance, not general office business; positive and negative executable witnesses added; source/version and time-boundary review remains open |
| 3A | Admission of advocates | 401 | Expanded partial model; separate six-week deadlines, qualified identity verifier, scoped supplemental service and oath trigger; clause/version audit remains open |
| 4 | Service | 461 | Existing model plus clause-specific Rule 4 service, proof, foreign-route and incoming-request structures; Lean validation and provenance reconciliation pending |
| 4A | Delivery of documents and notices | 739 | Partial model |
| 5 | Edictal citation | 766 | Clause-specific Rule5(1)–(3) application and hearing-route model; build, adversarial tests and provenance pending |
| 6 | Applications | 792 | Existing broad model plus clause-specific urgent ex parte, Master/Rule 57, strike-out and State-period refinements; validation pending |
| 7 | Power of attorney | 1019 | Corrected optional authority-dispute, State Attorney-exempt appeal filing and filed-power execution model; 3,594-declaration provenance/Pages checks pass; boundary/source proof pending |
| 8 | Provisional sentence | 1061 | Integrated Rule 8 model plus explicit summons call and typed appearance; Lean build and 3,594-declaration provenance/Pages checks pass; legacy-model audit pending |
| 9 | Repealed | 1128 | Repeal tombstone and instrument/date recorded; page proof and historical pre-repeal text remain unresolved |
| 10 | Joinder of parties and causes of action | 1135 | Corrected “any one or more” plaintiff gateway, typed joinder modes and explicit cost consequences; Lean build passes; provenance/Pages validation pending |
| 10A | Joinder of provincial or national executive authorities and service on Rules Board for | 1192 | Partial model |
| 11 | Consolidation of actions | 1209 | Rule 11 consolidation model plus notice/convenience negative and positive witnesses; Lean build passes; 3,600-declaration provenance/Pages checks pass; adversarial tests pending |
| 12 | Intervention of persons as plaintiffs or defendants | 1225 | Existing intervention model plus negative eligibility/notice witnesses; Lean build passes; provenance/Pages validation pending |
| 13 | Third party procedure | 1231 | Integrated third-party procedure plus copy exclusions, immediacy and pleading-right refinements; build and 3,606-declaration provenance/Pages checks pass; Lean build pending |
| 14 | Proceedings by and against partnerships, firms and associations | 1306 | Integrated Rule 14 model refined for execution, continuation identity and Rule 21(4) scope; build and provenance pending |
| 15 | Change of parties | 1406 | Partial model |
| 16 | Representation of parties | 1444 | Partial representation, termination and service-address model |
| 16A | Submissions by an amicus curiae | 1500 | Partial constitutional notice and amicus admission model |
| 17 | Summons | 1560 | Partial Rule17 summons model |
| 18 | Rules relating to pleading generally | 1634 | Partial Rule18 pleading model |
| 19 | Notice of intention to defend | 1721 | 58 canonical RuleSpecificModels declarations: all five numbered subrules and four Rule 19(3) paragraphs modelled; 10-day ordinary and 20-day State notice clocks compose with Rule 41A party-specific suspension; State 30/31-calendar-day boundary (19/20 counted court days), authorised 10-day shortened period, all seven State categories, field-level address/alternative-service evidence, separate non-waiver, late-notice and costs gates. Lean #1741 passed; current provenance inventory 4,990 declaration occurrences across eight modules (4,988 unique keys); latest exact-inventory Pages validation #3389 covered the preceding 4,965-declaration revision. Rule 19 remains Partial pending source/version proof and independent review. |
| 20 | Declaration | 1784 | Partial Rule20 declaration model |
| 21 | Further particulars | 1801 | Partial Rule21 further particulars model |
| 22 | Plea | 1831 | Partial Rule22 plea model |
| 23 | Exceptions and applications to strike out | 1868 | Partial Rule23 exception/strike-out model |
| 24 | Claim in reconvention | 1911 | Rule24 reconvention model: separate Rule18/20 particulars gates, optional repeated party descriptions, four joinder modes and delivery/title alternatives; Rule24(5) defect composes with Rule30(2) application-admissibility gates |
| 25 | Replication and plea in reconvention | 1941 | Rule25 model: 15-day initial, 10-day reconvention replication and 10-day further-pleading clocks; per-allegation joinder, bare-joinder/Rule29 closure, and 15/16, 10/11, invalid-date, month-end, leap-day, cross-year and public-holiday tests for all three clocks |
| 26 | Failure to deliver pleadings – Barring | 1970 | Rule26 operational model: distinct ipso facto replication/subsequent-pleading bar and notice-first five-court-day route; complete Rules 8 and 20–26 pleading-clock inventory; Rule 27 relief requires actual court order; Rule 41A party-specific mediation suspension composed with underlying deadline, Rule 26 notice and Rule 25(1)/(4)/(5) automatic bars; seasonal exclusion and agreed-period inputs explicit. Eight of ten operational audit checks pass (80%); Rule 28 seasonal classification and primary Gazette/version proof remain open; original Gazette page-image and historical-version proof remains open. |
| 27 | Extension of time and removal of bar and condonation | 1984 | Partial Rule27 model with Rule26 automatic-bar bridge: late extension plus actual expiry-consequence order or actual good-cause condonation; typed Rules/court-order/extension-order time-limit origins; distinct recall, variation and cancellation outcomes; optional terms enforced when imposed; notice/good-cause time relief, post-expiry extension, condonation and rule nisi revival; Form 17 late-reply and Form 26 late-opposition Rule 27(3) condonation plus Rule 27(1)–(2) late-extension bridges now tested |
| 28 | Amendment of pleadings and documents | 2006 | Rule28 model: amendment notice, objection/consent, leave, implementation and consequential adjustment; all five 10/15-court-day deadline functions have month-end, cross-year, leap-day, public-holiday and invalid-date tests; Rule26 seasonal-exclusion classification remains open |
| 29 | Close of pleadings and notice of set down of trials | 2050 | Rule29 model: four closure routes and registrar notice; 10-court-day trial-notice boundary, month-end, cross-year, leap-day, public-holiday and invalid-date tests |
| 30 | Irregular proceedings | 2076 | Rule30 sequence: 10-day awareness notice, 10-day cure and 15-day application; exact expiry/next-day boundaries, month-end, cross-year, leap-day, public-holiday and invalid-date tests |
| 30A | Non-compliance with Rules and Court Orders | 2114 | Partial Rule 30A notice and cure period model |
| 31 | Judgment on confession and by default and rescission of judgments | 2135 | Rule31 confession/default/registrar/rescission and costs model; Form 2C paid-rescission forward/backward 10-court-day date functions with month-end, cross-year, leap-day, public-holiday and invalid-date tests; 20-day calendar reconsideration remains separately modelled |
| 32 | Summary judgment | 2252 | Rule32 application/defence/evidence/outcome/costs models; computed 15-day application, 15-day hearing lead and five-day defence-affidavit cutoff with month-end, cross-year, leap-day, public-holiday and invalid-date tests |
| 33 | Special cases and adjudication upon points of law | 2354 | Partial Rule33 model: agreed special-case and separate-question routes; explicit selected trial/opposed-application set-down convenience check; court directions and optional document/inference powers |
| 34 | Offer to settle | 2398 | Rule34 model: money offers/tenders, contribution/indemnity, notices, acceptance, registrar handover, default enforcement, costs, without-prejudice and Rule34(14) extended-application contexts; all five 15/10/5-day acceptance, performance, judgment notice, costs notice and costs reconsideration periods have calendar/invalid-date tests |
| 34A | Interim payments | 2491 | Partial Rule34A model: eligible application/evidence/merits; court discretion preserved; actual order tied to quantified reasonable-proportion cap; final adjustment requires prior order/payment, justness and permitted timing |
| 35 | Discovery, inspection and production of documents | 2556 | Partial Rule35 model: discovery and inspection routes; Rule 35(7) now requires an initial default and an application before a compliance order, and continued default after the order before dismissal or strike-out; all four computed Rule 35 date functions have month-end, year-rollover, leap-day, Easter/public-holiday and invalid-date tests |
| 36 | Inspections, examinations and expert testimony | 2725 | Partial Rule36 model: examination and expert evidence; expenses now model mobility/attendant triggers, actual lost remuneration with Ministerial daily cap and costs-in-the-cause unless court directs otherwise; all twelve computed Rule 36 date functions have month-end, year-rollover, leap-day, Easter/public-holiday and invalid-date tests |
| 37 | Pre-trial conference | 2907 | Rule37 model: timetable, minutes, judge conference, personal availability/consent/condonation/confidentiality, Rule37(10) deviation without hearing, and pre-trial amendment condition; all six Rule37 and both Rule37B computed date functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests |
| 37A | Judicial case management | 3021 | Expanded partial lifecycle: designation, registrar compliance, trial-readiness certification, conference agenda/minutes, judicial outcomes, records, judge separation and costs |
| 37B | Administrative archiving | 3220 | Refined partial model: 24-month trigger, 30-day notice, extension bar, mandatory archive absent extension, judge timetable and Rule 37A referral |
| 38 | Procuring evidence for trial | 3257 | Expanded partial model: witness/document/thing subpoenas, production/inspection, affidavit evidence, commissions, commissioner records and audiovisual link; all four computed Rule38 deadline functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests |
| 38A | Referral of particular matters for investigation by referee | 3384 | Partial Rule38A model: written consent and complete referral contract; an actual order is bound to the contract while the court's decision whether to refer remains discretionary |
| 39 | Trial | 3430 | Partial Rule39 trial/onus/record/transcript/transfer/costs model; onus ruling requires opening application and argument, and later onus change requires a prior ruling |
| 40 | Legal assistance to indigent persons | 3569 | Partial Rule40 model: full means/fee-free process, advocate and replacement actual-acting chain, roster/withdrawal, on-notice opponent remedy, and sheriff-first/taxed-practitioner costs distribution |
| 41 | Withdrawal, settlement, discontinuance, postponement and abandonment | 3660 | Partial Rule41 model: withdrawal/abandonment/costs/registrar notice; separate settlement application eligibility and actual discretionary judgment order, with written/signed/unperformed settlement and five-court-day notice |
| 41A | Mediation as a dispute resolution mechanism | 3695 | Partial current Rule41A lifecycle and calendar model; fees depend on actual commencement and respect agreed alternative allocation or equal-sharing default; all three mediation completion/joint-minute/extension-notice date functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests; GN R.6230/2025 |
| 42 | Variation and rescission of orders | 3835 | Partial Rule42 grounds, affected-party application notice, universal proposed-order notice including mero motu and actual decision/order route |
| 43 | Interim relief in matrimonial matters | 3856 | Rule43 model: respondent reply and hearing notice; both computed 10-court-day date functions have month-end, year-rollover, leap-day, Easter/public-holiday and invalid-date tests; new explicit default/notice theorems bind the missing 10-day reply to respondent default and require 10-day hearing notice when the respondent is not in default |
| 44 | Divorce actions and annulment of marriages | 3915 | Partial personal-service and postponed undefended-proceeding continuation-permission model; new positive/negative witnesses confirm personal service or court-authorised alternative service |
| 45 | Execution – General and movables | 3928 | Partial Rule45 model; sale requires movable-sale and third-party protections together; indemnity retention, other-incorporeal document/search and garnishee no-admission remedies covered; all three movable-sale/sheriff-notice date functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests; GN R.5560/2024 page proof checked |
| 45A | Suspension of orders by the court | 4178 | Partial Rule45A suspension model; GN R.1157/2020 |
| 46 | Execution – Immovable property | 4187 | Expanded partial Rule46 model; actor-specific preferent-creditor, rated local authority and sectional-title body-corporate gates have positive/negative witnesses; all 11 Gregorian sale/notice/conditions date resolvers reject invalid trigger dates; Rule46(8)(d) 24-hour DateTime remains separately modelled; Gazette pp.22–23 and Form21 pp.24–25 image-checked |
| 46A | Execution against residential immovable property | 4491 | Partial Rule46A model; failed reserve price requires timely sheriff report, court reconsideration and execution direction; highest-bid sale remains discretionary; both opposition and earliest-hearing date functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests |
| 47 | Security for costs | 4690 | Rule47 actual application and actual order are separate; security furnishing 10-court-day deadline has month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests; Rule47A remains separate |
| 47A | Exemption from security for costs for specified legal-aid recipients | 4710 | Partial exemption model; a demand alone does not displace the legal-aid recipient exemption, subject to court direction |
| 48 | Review of taxation | 4723 | Rule48 actual-date Rule1 court-day timeline; 15/20/15/20/10-day notice, stated-case, optional submissions, report and further-submissions clocks have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests; discretionary powers/costs remain open |
| 49 | Civil appeals from the High Court | 4797 | Current appeal dates and Rule49(7)(a) record acceptance: e-Justice / three-filed-two-served / registrar late-acceptance alternatives; former (7)(c)–(d) 40-day lapse preserved only as a pre-30 January 2026 historical model, deleted by GN R.6975/2025 for current law; related Rule49A 10-court-day notice and Rule51 10-court-day hearing notice have calendar/invalid-date boundary tests |
| 49A | Criminal appeals to the full court | 4986 | Corrected current 2026 criminal full-court model: appellant record copies are supplied only on request and only in the section 315(3) full-court route; payment or a final registrar waiver after a poverty opinion is required; record responsibility follows representation status; positive/negative tests cover in-scope/out-of-scope requests, notice, fee, waiver, e-Justice copies and responsible actor |
| 50 | Civil appeals from magistrates’ courts | 5043 | Rule50 actual-date Rule1 timeline tests 40-court-day hearing lead, written-consent early hearing, 20-day set-down notice, 15-day record/appellant-head leads and 10-day respondent-head lead |
| 51 | Criminal appeals from magistrates’ courts | 5167 | Rule51 current/historical service/record/argument/section309C routes; registered-post theorem indexed with prescribed-address and no-other-means conditions; Rule51(5) hearing-notice lead time has month-end, cross-year, leap-day, holiday and invalid-date tests |
| 52 | Criminal appeals to the Supreme Court of Appeal | 5215 | Current 2026 SCA record transmission and fee/poverty model |
| 53 | Reviews | 5256 | Rule53 access and service with actual-date Rule1 timeline for record dispatch, amendment, opposition, answering and reply; lower-bound and same-day sequence tests; all five computed Rule53 date functions have month-end, cross-year, leap-day, Easter/public-holiday and invalid-date tests |
| 54 | Criminal proceedings – Provincial and local divisions | 5324 | Partial model |
| 55 | Criminal proceedings – Circuit Court | 5387 | Eight-subrule partial model; Rule55(1) AG/deputy witness exemption is now separate from and does not waive Rule55(3) general process endorsement; issuer, arrest, execution, fine-return and multi-district branches retained |
| 56 | Criminal proceedings – General | 5437 | Integrated partial model: optional section329 police service of Rule54/55 criminal process, and exact Rule39 subrules16–19,21 cross-application joined to CriminalRule39Extension; positive/negative scope and mismatch tests added |
| 57 | Appointment of Curators in Respect of Persons under Disability and Release from Curatorship | 5447 | Partial model includes relief-specific curator candidates, ad litem candidate particulars and professional qualification subject to practicability; wider curator/Master/hearing/release workflow remains Partial |
| 57A | Appointment and discharge of curators in terms of the Prevention of Organised Crime | 5586 | Conditional Rule 57A(3)(e) discharge/variation particulars gate; nine positive/negative application and interlocutory-notice regressions; POCA provisions remain opaque |
| 58 | Interpleader | 5648 | Partial interpleader model; default bar requires due delivery of notice/affidavit and actual deadline expiry for non-delivery of particulars, or delivery followed by actual failure to appear |
| 59 | Sworn translators | 5735 | Partial translator model; prescribed oath now includes mandatory translator full name; six-month competency certificate or alternative proof, admitted language-pair scope and inter-division registrar notice |
| 60 | Translation of documents | 5776 | Partial translation model; sworn route requires produced accompanying certified translation plus Rule59 admission and matching admitted language pair; Rule60(3) alternative remains discretionary and independent where no sworn translation is used |
| 61 | Interpretation of evidence | 5793 | Partial interpreter model; not-sufficiently-understood evidence triggers actual competent, faithfully sworn interpreter service; discretionary inquiry and Rule61(3) cost exceptions preserved |
| 62 | Filing, preparation and inspection of documents | 5811 | Partial base filing/inspection and GN R.6975/2025 e-Justice bundle model; exhibit/facsimile documents now correctly fall outside prescribed print/legibility/paper-quality requirements; regression tests cover multi-judge copies, non-PDF agreement/original retention, represented-affidavit details, access routes and service-desk support |
| 63 | Authentication of documents executed outside the Republic for use within the | 5846 | Typed Rule 63(1) document classes and section 8 officer exclusion; positive witnesses now exercise all six ordinary Rule 63(2) authenticator classes independently as well as the overriding Hague route; no-seal, Rule 63(4) scope and Rule 63(5) boundaries remain tested; referenced Acts/Convention remain opaque |
| 64 | Destruction of documents | 5916 | Partial discretionary registrar destruction power; added actual three-year Gregorian anniversary computation from last document filed and a consistency gate tying elapsed flag to computed date; month-end policy remains explicit/unresolved |
| 64A | Transfer of criminal records to archives | 5922 | Partial mandatory transfer trigger uses actual 30-year Gregorian anniversary from criminal-case disposal; explicit month-end policy, leap-day and invalid-date boundary tests; Archives Act remains opaque |
| 65 | Commissioners of the Court | 5931 | Separate date-aware appointment predicate; automatic High Court commissioner status and other-Division enrolment entitlement derived by theorems; registrar name/address/all-recipient transmission modelled separately; 14 direct examples across RuleSpecificModels and TrialAndRemedialModels, plus three theorems; source/version and independent review remain open |
| 66 | Duration of writs of execution | 5944 | Single canonical model retained with an opaque Prescription Act s 11(a)(ii) proposition; duplicate weaker model removed; existing positive/negative witnesses retained |
| 67 | Tariff of court fees | 5953 | Rule 67(b) and 67(c)(i) computed at R2.00 per certificate and R2.20 per A4 photocopy page or part; 67(a) repealed and 67(c)(ii) omitted. 22 canonical declarations; 4/4 item statuses; 3/3 positive and 4/4 negative current fee examples; 2/2 arithmetic theorems; 30/30 total direct examples; 3 historical regimes. Primary page-image proof: GN R.1157/2020, GG 43856 pp. 73–74, and GN R.3397/2023, GG 48571 p. 59. Independent clause/practitioner review remains open |
| 67A | Costs | 5979 | Partial costs and scale model; Rule 67A(4) urgency and multiple-practitioner indications are constrained to an application in an existing costs order; Rule 67A–69 bridge links costs-order allowance to Rule 69 court authorisation |
| 68 | Tariff for sheriffs | 6039 | Rule 68(1)–(3) and tariff items 1–17 have clause-specific models; 51-entry fixed tariff catalogue, typed variable/percentage/expense claims, source-confirmed blank positions 5(d)(xi) and 10, current GN R.6753/2025 rate overlay; in forma pauperis disbursement recovery is bounded by actual necessary expenditure; item 14 includes actual telephone charges; full source/version, operational and independent-review acceptance remains open |
| 68A | Tariff of fees and allowances for intermediaries in proceedings other than criminal | 6361 | 12/12 clause rows represented; global section 37A(1), non-criminal and non-full-time-State-employment scope applies across appearance, transport and subsistence; 34/34 predicate witnesses (6 appearance, 14 transport, 14 subsistence); 2/2 clock-hour and 4/4 distance arithmetic witnesses; court-to-residence/business journey endpoints, Registrar/Taxing Master parking-proof recipients, prescribed/Registrar/Taxing Master subsistence-document routes, obligatory absence and actually travelled distance required. Public Service rates remain opaque. |
| 69 | Tariff of fees for legal practitioners who appear in the Superior Courts | 6436 | Partial legal-practitioner tariff and reservation-fee model |
| 70 | Taxation and tariff of fees of attorneys | 6524 | Partial model; new positive/negative witnesses confirm due Rule 70(3B) notice remains mandatory even for writ/post-writ bills |
| 71 | Repeal of Rules | 6943 | Partial repeal scope and appended Schedule saving model |

## First Schedule forms

| Form | Source line |
|---|---:|
| 1 | 7067 |
| 2 | 7073 |
| 2(A) | 7079 |
| 2A | 7086 |
| 2B | 7094 |
| 2C | 7100 |
| 3 | 7106 |
| 4 | 7114 |
| 5 | 7121 |
| 6 | 7128 |
| 7 | 7134 |
| 8 | 7142 |
| 9 | 7150 |
| 10 | 7158 |
| 11 | 7167 |
| 12 | 7173 |
| 13 | 7180 |
| 14 | 7187 |
| 15 | 7193 |
| 16 | 7199 |
| 16A | 7207 |
| 17 | 7214 |
| 17A | 7222 |
| 18 | 7229 |
| 19 | 7235 |
| 20 | 7241 |
| 20A | 7249 |
| 21 | 7255 |
| 21A | 7262 |
| 22 | 7268 |
| 23 | 7275 |
| 24 | 7282 |
| 25 | 7289 |
| 26 | 7296 |
| 27 | 7303 |

## Second Schedule forms

| Form | Source line |
|---|---:|
| A | 7315 |
| B | 7321 |
| C | 7328 |
| D | 7335 |
| E | 7341 |
| F | 7347 |
| G | 7353 |
| H | 7359 |
| I | 7365 |
| J | 7371 |

## Source-integrity observations

- The Lean repeal-provenance ledger records Rule 7(5)(b), Rule 9, Rule 57(12)
  and Rule 57(16), with the Gazette instruments and effective dates stated in
  the supplied consolidation.
- Rule 9's heading is an ellipsis, but the immediately following source
  annotation expressly records repeal by GN 992 in G. 35932 with effect from
  1 January 2013. It is classified as repealed; its former text is not
  reconstructed.
- The extracted source also contains ellipses or visibly damaged tariff text in
  portions of the schedules/tariffs. These remain source defects requiring
  verification against an authoritative, legible source before formalisation.
- Schedule form identifiers are qualified by Schedule. Form 1 in the First
  Schedule is not the same identifier as Form A in the Second Schedule.
- First Schedule Form 2(A) (notice of motion to registrar and respondent) is
  distinct from Form 2A (Rule 46A immovable-property execution application).
- This index proves only that a heading/form identifier was located. It does
  not claim that the operative subrules have been formally encoded.


## Working form transcriptions and source status

The supplied 4 July 2025 consolidation indexes Schedule forms but does not contain most operative form bodies. The repository maintains separate source-linked working transcriptions:

| Form set | Working text | Source position |
|---|---|---|
| 23 forms substituted by GN R.3397/2023 | [2023 Gazette transcription](forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md) | Gazette-derived; independent page-image proofreading remains open |
| Current First Schedule Forms 2 and 2(A), and Form 17 | [2016/2018 Gazette transcriptions](forms/FORM_2_2A_17_CURRENT.md) | GN R.3/2016 and GN R.1318/2018; DoJ portal PDFs are legacy copies |
| Other active Schedule forms | [Additional transcriptions](forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md) | Gazette-derived text for thirteen of the fourteen identifiers (all thirteen First Schedule forms); Form 25 is verified against GN R.518/2009, GG 32208, pp. 64–65; Form D's working text is from the [SAFLII one-page PDF](https://www.saflii.org/images/uniformrules/59_1959_supreme_court_2_second_schedule_form_d.pdf); extracted text agrees with the transcription, but image proof and authoritative body/current-use verification remain open |
| Current Form 21 | [2024 Form 21 transcription](forms/FORM_21_CURRENT_2024.md) | GN R.5560/2024; Department eForm cross-checked |
| Form 16B | [2026 Form 16B transcription](forms/FORM_16B_CRIMINAL_SUBPOENA.md) | GN R.7531/2026 |
| Source and currency review | [Schedule form source audit](forms/FORM_SOURCE_AUDIT.md) | Tracks primary sources, stale portal PDFs, and remaining proofing work |

The 38 active Schedule identifiers have working-text coverage (29 First Schedule, including Form 16B, and 9 Second Schedule). This is a coverage statement only: it does not assert that every transcription has been independently proofread, every field formally modelled, or every form validated for operational use.
