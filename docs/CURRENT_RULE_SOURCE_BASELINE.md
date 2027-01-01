# Current Rule source baseline and primary-Gazette overlay register

**Research cut-off:** 19 December 2026  
**Current-law effective cut-off established in this register:** 3 July 2026  
**Scope:** Rules regulating proceedings of the Provincial and Local Divisions of the High Court of South Africa.

## Admissible-source boundary for Rule-by-Rule formalisation

See [UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md](UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md) for the source-disposition ledger and outstanding reconciliation tasks.


The formalisation and its source-proof claims are closed to the source corpus already included directly in this repository's Uniform Rules source documentation. Use the supplied `Uniform-Rules-of-Court.md` text and only those source instruments, Gazette overlays and source records already enumerated in the repository's Uniform Rules source documentation. Do not add case law, practitioner commentary, external legislation, secondary consolidations, search results or other outside material as premises, supporting authority, validation evidence or completion criteria. An express cross-reference to an instrument not present in that corpus may be represented as an opaque dependency; its contents and legal effects must remain unresolved rather than being imported. A missing source blocks only the affected proposition/version and must not halt unrelated formalisation.

## Source hierarchy

1. The promulgated Government Gazette is the controlling primary source for the text of an amendment, its commencement clause and its replacement/insertion instructions.
2. The 4 July 2025 supplied consolidation in `Uniform-Rules-of-Court.md` is a historical consolidated baseline, not the current law by itself.
3. Every later Gazette amendment must be applied as a versioned overlay to the exact provision it changes. A later consolidation or commentary is useful as a cross-check, not a substitute for the amending instrument.
4. A provision is not source-proved merely because its current text appears in a consolidation. The amendment instrument, commencement, superseded text, exact paragraph scope and any consequential Schedule changes must be recorded.

## Primary-source overlay register: 2025–2026

| Instrument | Gazette and date | Commencement | Affected provisions | Primary-source disposition |
|---|---|---|---|---|
| GN R.6230/2025 | GG 52750, 30 May 2025 | 4 July 2025 | Rules 41A, 68A and 70 | Primary Gazette source is recorded in `AMENDMENT_REGISTER.md`; source is part of the operative post-base layer. |
| GN R.6504/2025 | GG 53149, 15 August 2025 | 19 September 2025 | Rule 1 class-action definition | Primary Gazette source is recorded; Rule 1 model is in `lean/RuleSpecificModels.lean`. |
| GN R.6753/2025 | GG 53572, 24 October 2025 | 28 November 2025 | Rules 68 and 70 tariffs | Primary Gazette source is recorded; tariff changes must be read with the express blank/deleted positions, not reconstructed. |
| GN R.6975/2025 | GG 53897, 24 December 2025 | 30 January 2026 | Rule 1 definitions; Rules 1A, 1B, 4A, 6, 37, 37A, 49, 49A, 50, 51, 52, 53 and 62 | Official English Gazette: https://justice.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf. Gazette states commencement at p. 41. The affected provisions must be treated as post-30 January 2026 text. |
| GN R.7531/2026 | GG 54757, 29 May 2026 | 3 July 2026 | Complete substitution of Rule 54; insertion of First Schedule Form 16B | Official English Gazette PDF: https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7531-RB-HighCourt.pdf. High Court notice begins Gazette p. 236; Rule 54 replacement is pp. 238–241; Form 16B is pp. 242–246. |
| GN R.7532/2026 | GG 54757, 29 May 2026 | 3 July 2026 | Rule 49(13)(a)–(b) | Official English Gazette PDF: https://www.justice.gov.za/legislation/notices/2026/20260529-gg54757-RG7532-RB-HighCourt.pdf. High Court notice is at Gazette pp. 260–262. It replaces automatic appellant security with an application by a party desiring security, upon good cause, to the court granting leave or the court of appeal; if ordered, the registrar fixes the amount. |

GN R.7530/2026 in GG 54757 is an amendment to the Magistrates' Courts Rules and is outside this repository's High Court Uniform Rules scope. It must not be conflated with High Court GN R.7531 or R.7532.

## Rule 1B(17) service-channel fidelity note — GN R.6975/2025

The primary Gazette text at GG 53897, pp. 26–27, draws two separate service rules:

- Where both the serving party and recipient are registered users, service other than service by the sheriff or as ordered by the court must be through the e-Justice system (Rule 1B(17)(a)).
- Where service is by or on a party who is not a registered user, service other than service by the sheriff must use the conventional method, with proof of service filed with the registrar or service desk simultaneously with the original (Rule 1B(17)(b)).

The Lean model had incorrectly required conventional service whenever one party was unregistered, including sheriff service. That over-constrained the express sheriff exception. The predicate has been corrected so that the conventional fallback applies only when at least one party is unregistered **and** service is not by the sheriff. Regression theorems now prove both the non-registered conventional route and the sheriff exception. The court-order exception remains specific to the registered-user e-Justice default in paragraph (a), not imported into paragraph (b).

## Additional Rule 1B controls modelled against GN R.6975/2025

The existing Rule 1B implementation now has source-linked predicates for:
- registered-user duties and the service desk assistance categories in subrule (16);
- PDF upload constraints, hard-copy retention, oversized-file segmentation, non-text image resolution and non-PDF attachment handling under subrules (4), (6)–(8); the hard-copy predicate now separates the (6)(a) scan/upload duty when filing is required from the (6)(b)–(d) party-custody, production, availability, court-file-inclusion and no-court-retention rules; the Rule 1B PDF predicate now accepts an oversized original only when it is divided into compliant segments and every segment meets the system limit, rather than incorrectly requiring the original to fit the limit. The standalone Rule 1B(7) segmentation predicate now also requires every segment to meet the maximum, so no weaker parallel route remains.
- exhibit handling under subrule (9): marking and filing where the parties agree and conventional filing is not required, and electronic-record retention only for exhibits both tendered at trial/hearing and capable of electronic maintenance;
- hyperlink source/citation restrictions under subrule (5);
- conventional fallback and registrar upload only when a technical problem prevents uploading or delivery under subrule (12), with Rule 27 relief only where prescribed time limits are missed;
- the filing/deemed-service event when the e-Justice system generates a notification under subrule (13);
- next-court-day treatment for submissions after Rule 3 closing time under subrule (11)(b); and
- rejection notice, reasons, corrected resubmission and the rule that resubmission does not vary prescribed time limits under subrule (14).

A source-fidelity correction reversed an implication in the earlier filing-receipt predicate. The operative Gazette makes a system notification the event at which e-Justice delivery or filing is deemed to occur; the model now requires notification and deemed effect from an e-Justice delivery/filing event, rather than merely requiring notification after a separately asserted deemed effect. It also conditions the next-court-day rule on an e-Justice filing/delivery made after Rule 3 closing time. The weaker duplicate notification implication has been removed from the separate time/outage predicate; `EJusticeFilingReceipt` is the single subrule (13) model, with positive, missing-notification and no-event boundary examples.

Subrule (15) is modelled as a permission to adjudicate a system-issued matter through e-Justice, withdrawn where the court directs otherwise; it is not treated as an unconditional duty to adjudicate through the system, and 'otherwise' is not narrowed to a conventional-method order.

Rule 1B(10)(b) is now separately modelled: where a case commenced before e-Justice operation is moved to the system by party agreement or judicial direction, each party must scan/convert hard-copy documents to PDF and upload them. This is distinct from the default channel rule for new cases and the legacy-case right to remain conventional absent agreement or direction.

## Rule 4A subsequent-document service — GN R.6975/2025

Rule 4A(1), as substituted by GN R.6975, permits one or more service methods for subsequent documents (excluding initiating process under Rule 4(1)(a)): hand at the physical service address; registered post to the postal address; facsimile or electronic mail to the respective addresses provided under the cross-referenced Rules 6(5)(b), 6(5)(d)(i), 17(3), 19(3) or 34(8). The Lean model now represents the Gazette's express allowance of one or more methods, requires at least one method, and binds every selected method to its matching address-presence predicate instead of a generic “correct address” flag. Rule 4A(5) was repealed and is not treated as an operative provision.

Rule 1B(3) is now modelled separately from the general service-channel rule: documents received from other registered users or the registrar are limited to matters in which the registered user is a party or on record; court transmission requires a registered recipient; and service required on a registered user through the user's registered e-Justice email address is deemed service at that address. The model does not conflate the court's permissive transmission power with the registered-user receipt limitation.

## Rule 6(12)(c) and Rule 37A discretion — GN R.6975/2025

The Rule 6(12)(c) amendment says a person against whom an order was granted in that person's absence in an urgent application **may** by notice set down the matter for reconsideration. The model now has an express invocation predicate; it does not compel reconsideration merely because an ex parte urgent order exists. A negative regression establishes that no notice/set-down is required where the person does not invoke the route.

The Rule 37A model now records the case-management judge's ability under subrule (9)(b)(i) to dispense with appearance by one or all parties, separately from the judge's choice of conventional or e-Justice conference method. The dispensation remains discretionary rather than a universal requirement. The Rule 37A(7)(a)(ii) notice predicate now separately requires the notice itself to state whether the conference will be held using the conventional method or the e-Justice system. The subrule (9)(b) exercise is now also conditional on the judge having considered the complete statement of issues referred to in paragraph (a).

**Rule 37B source-to-model note:** The 24-month trigger is measured from issue of summons and is activated where either no written application for trial set-down has been made or the matter is not ready for referral to Rule 37A case management. The registrar's written notice must give all parties at least 30 days before archiving. The archive model now prevents archiving while a pending extension application satisfies subrule (2), or while a granted extension order satisfies subrules (3)–(5); it rejects a pending or granted state that is not supported by the relevant compliant application/order. The extension-application predicate now requires the applicant to be a party who received the archive notice and has taken none of the steps in subrule (1); a granted extension order must be made by a judge in chambers and contain the terms, timetable, set-down date and Rule 37A referral requirements. The suspension while an application is pending is an operational reading of subrule (1)'s words “subject to subrule (2)”; the text does not state the suspension in a separate sentence. This is explicitly recorded as a source-bound interpretation, not as a rule text quotation. No authority outside the Uniform Rules source documentation is used.

**Rule 38 source-to-model note:** The current model is grounded only in `Uniform-Rules-of-Court.md:3257–3383`. The witness subpoena model now requires issue from the registrar's office, at least one and no more than four named witnesses, Form 16 and sheriff service under Rule 4. Document/thing production requires the specified item and Form 16A; non-privileged production follows the 10-day lodging/whereabouts and registrar-condition steps, with five-day notice to other parties. Where privilege is claimed, the registrar must not permit inspection or copying of a document, and must not permit inspection, copying or photographing of a thing; the two production predicates now enforce their distinct protections rather than merely bypassing the lodging route. The document producer's return entitlement is triggered after inspection/copying; the thing producer's return entitlement is triggered after inspection/copying/photographing. The two triggers are separately represented. Commission records now distinguish narrative recording from a transcribed/mechanical record requiring both transcriber and commissioner certification, and require the commissioner to return the record with a certificate signed by the commissioner stating that it is a record of the evidence given before the commissioner, so it becomes part of the case record. These are Rule 38 text requirements; no external authorities or sources are added.

**Rule 39 source-to-model note:** The model is grounded only in `Uniform-Rules-of-Court.md:3430–3568`. The liquidated-demand default is no evidence unless the court orders otherwise; the model now requires evidence only when that order is made. The pleading-default appearance restriction applies only where the action is set down and the default is duly proved. Counterclaim/third-party roles are mapped; opening-outline permissions, absolution address sequence and one-advocate-per-party-per-witness limits are represented. Split-onus modelling preserves cross-examination, re-examination and later recall rights. Trial records now require shorthand/mechanical certification and filing when made, transcript preparation/certification/filing when ordered or required by an appealing party, the deemed-correct default absent contrary order, and the recorder's oath. Transfer to the magistrates' court requires consent, written application through the registrar and jurisdiction. Costs penalties are constrained to undue prolongation by unnecessary witnesses, excessive examination/cross-examination or over-elaboration in argument. No source outside the Uniform Rules source documentation is used.

**Rule 40 source-to-model note:** This model is grounded only in `Uniform-Rules-of-Court.md:3569–3659`. It now represents natural-person/legal-aid eligibility; continuation on changed circumstances and notice, with a formal on-notice court application if opposed; registrar referral to attorney/advocate, means-and-merits inquiry, nomination and gratuitous representation; replacement-practitioner permission; the R640,000 non-exempt property threshold and inability-to-provide-from-earnings condition; affidavit, gratuitous undertaking and advocate's probable-cause certificate; fee-free process/document handling; indigent document headings; practitioner roster/rotation; and leave control over practitioner withdrawal/settlement/compromise. Rule 40(6) opponent applications are on notice and do not compel a particular discretionary outcome; Rule 40(7) costs distribution prioritises sheriff charges, then taxed practitioner fees, with pro-rata treatment only where funds are insufficient. No source outside the Uniform Rules source documentation is used.

**Rule 41 source-to-model note:** This model is grounded only in `Uniform-Rules-of-Court.md:3660–3694`. Withdrawal requires delivery of notice in all cases; before set-down no consent/leave gate applies, while after set-down consent of the parties or leave of court is required. A costs undertaking in the notice has the effect of a court order and taxation follows on the other party's request; absent such undertaking, the other party may apply on notice for costs. Abandonment may be whole or part, the decision/judgment remains effective subject to the abandonment, and the Rule 41(1) costs provisions apply mutatis mutandis. A settlement or agreement to postpone/withdraw must be reported immediately by the plaintiff/applicant's attorney to the registrar. Judgment on a distinct settlement (not merely an agreement to postpone or withdraw) requires a written, signed, unperformed settlement, proceedings not withdrawn, at least five days' notice to all interested parties, and the court's discretionary power to grant judgment. No source outside the Uniform Rules source documentation is used.



 The closing-address model now requires plaintiff address first and defendant address second when both cases are closed; any plaintiff reply must follow the defendant's address, be confined to matters arising, and be made by no more than one advocate. The Rule 39(19) transcription-application model now permits a party to apply without compelling the judge to order transcription; prescribed fees are required only where the judge orders transcription and the party seeks the copy.








## Rule 49(7) and (10) appeal-record proof — GN R.6975/2025

The Rule 49 appeal-record model was corrected against the substituted Gazette text (GG 53897, pp. 31–33):

- Where e-Justice is not operational in the appeal division, the appellant files **three** record copies with the registrar and furnishes **two** to the respondent. The earlier model's registrar copy count was wrong and omitted the respondent's two copies.
- The record index must accompany copies of all papers, documents and exhibits, excluding formal and immaterial documents, with each omission identified in the index.
- The model no longer invents a requirement that the record be certified as correct or an extra-copy trigger based on the number of judges; neither requirement appears in the substituted text being modelled.
- Rule 49(10) now has a distinct special-case route: an appeal turning exclusively on a point of law may be submitted as a special case by party agreement, with only necessary record portions delivered, subject to the court's power to require the whole record to be made available.

Rule 49(9) is separately modelled: omission of exhibits/annexures is limited to material having no bearing on the appeal point; immaterial portions of lengthy documents may also be omitted; any omission requires an agreement signed by the parties, specifying the omitted material and included in the appeal record; and the court retains power to require the whole record. This is distinct from Rule 49(7)(a)(ii)'s exclusion of formal and immaterial documents from the initial index/copy set and from Rule 49(10)'s special-case procedure.

Rule 49(7)(b) is now separately modelled: after delivery of the appeal record, the registrar must assign the hearing date, set down the appeal or any condonation application as applicable, and give the parties at least 20 days' written notice. This is not conflated with the appellant's 60-day application deadline or the respondent's 10-day fallback window under Rule 49(6)(a).

Rule 49(11) was repealed by GN R.317/2015, GG 38694, 17 April 2015, effective 22 May 2015. The official Judiciary-hosted Gazette expressly repeals subrule (11): https://www.justice.gov.za/legislation/notices/2015/20150417-gg38694_rg10414_gon317-rules-HC.pdf#page=3. The current source chain therefore treats subrule (11) as repealed, not as a current appeal-suspension rule. The dependent former subrule (12) was subsequently deleted by GN R.6975/2025.

Rule 49(15) is also modelled: appellant heads and authorities are due no later than 15 days before the hearing, respondent heads no later than 10 days before; where e-Justice is not operational, each party must file three additional copies with the registrar. The amendment also deletes Rule 49(5), Rule 49(7)(c)–(d), Rule 49(12) and Rule 49(14); those deleted provisions are not treated as current operative requirements.

Rule 49(1)(a)–(b) is modelled as two distinct leave-to-appeal routes: leave may be requested at the time of judgment/order on a statement of grounds; if it was not requested then, the application and grounds must be delivered within 15 days after the order, or within 15 days after later reasons/full reasons, subject to the court's good-cause extension power. The at-judgment route is not incorrectly forced into the post-order 15-day calculation.

## Rule 49(2)–(4) notice of appeal and cross-appeal

The model now encodes the 20-day notice-of-appeal period after leave to appeal to the full court, with a longer period only upon good cause; the 10-day cross-appeal period after delivery of the notice of appeal, likewise extendable for good cause; and the mandatory contents of every notice of appeal and cross-appeal (the part of the judgment/order appealed and the particular variation sought).

Primary Gazette proof is now complete for these provisions:
- **Rule 49(2):** GN R.2642/1987, GG 11045, 27 November 1987, p. 28, expressly substitutes the 20-day notice-of-appeal rule with a good-cause extension. The Gazette also states that it repeals the relevant Rule amendments in GN R.2164/1987 with effect from 31 December 1987. Page-image source: https://www.lac.org.na/laws/GGsa/rsagg11045.pdf (Government Gazette scan reproduced by Sabinet under Government Printer authority).
- **Rule 49(3)–(4):** GN R.472/2013, GG 36638, 12 July 2013, pp. 11–12, substitutes the 10-day cross-appeal rule and notice-content requirements. Official Judiciary-hosted source: https://www.justice.gov.za/legislation/notices/2013/20130712-gg36638-no472-rules-mc.pdf.

Rule 49(6)(a)(iii)–(b) is now modelled separately from the automatic lapsing predicate: either party may apply for an order confirming lapsing; and an appeal or cross-appeal that has lapsed may be reinstated by the court on application by the appellant or cross-appellant and upon good cause shown. The model does not turn either application into an automatic step.

Rule 49(16)–(18) are now modelled against GN R.2642/1987, GG 11045, pp. 28–29: (16) permits notice of appeal under the Patents Act 1978 or Trade Marks Act 1963 to be served on the relevant agent who represented the respondent; (17) applies Rule 49 to statutory appeals from the Supreme Court only to the extent that the statute does not regulate the matter; and (18) preserves the Judge President's discretionary urgent-appeal direction power, conditional on consultation with the parties and specification of the disposal time and manner.

Rule 49(1)(c) is now separately modelled: where the court declares that reasons will be furnished on application, the application for reasons must be delivered within 10 days after the order. This is distinct from the 15-day period for an application for leave to appeal under Rule 49(1)(b), including the later-reasons and good-cause extension routes. Primary source: GN R.2642/1987, GG 11045, p. 28.

## Rule 49 current-rule coverage assessment

The Rule 49 implementation now has typed predicates for all currently operative subrules (1)–(10), (13), and (15)–(18). The repeal/deletion state is separately recorded for subrule (5), subrule (7)(c)–(d), subrule (11), subrule (12) and subrule (14); none is carried forward as a current obligation. The source chain for the relevant amendments is cross-checked against primary Gazette instruments GN R.2642/1987 (GG 11045), GN R.472/2013 (GG 36638), GN R.317/2015 (GG 38694), GN R.6975/2025 (GG 53897) and GN R.7532/2026 (GG 54757).

This closes the Rule 49 implementation/source-overlay workstream at the current-rule level, subject to two limitations: (1) the original 1965 Rule 49 text has not been independently page-image proofed paragraph by paragraph; and (2) the implementation has not yet undergone independent practitioner validation. Those limitations are not hidden by the model-coverage claim.


**Version guard:** the 40-court-day record-filing/service default and other-party lapse-order mechanism formerly found in Rule49(7)(c)–(d) is retained in Lean only as a historical pre-30 January 2026 version. GN R.6975/2025 deleted those paragraphs with effect from 30 January 2026. The current Rule49(7)(a) record-acceptance contract is separate and covers e-Justice delivery, the three-registrar/two-respondent offline copy route, and the written-agreement or affidavit/condonation-indication basis on which the registrar may accept an application without copies. The current Rule49CivilAppealCurrent2026 model does not depend on the historical 40-day branch.

## Rule 53 current-law overlay — GN R.6975/2025

GN R.6975/2025, GG 53897, 24 December 2025, effective 30 January 2026, amends Rule 53 at Gazette pp. 38–39:

- **Rule 53(1), opening words:** “inferior court” becomes “lower court”; the notice is directed and **served** on the magistrate, presiding officer, chairperson or officer, and **on all other parties affected**. The amendment therefore requires the model to preserve both recipient classes and the service modality.
- **Rule 53(1)(b):** “despatch” is replaced by “send”; the decision-maker must send the record and reasons to the registrar within 15 days after receipt of the notice and notify the applicant that this has been done.
- **Rule 53(3):** the former registrar-safety / applicant-certified multi-copy process is deleted and replaced. Under paragraph (a), the registrar makes a copy of the record available through e-Justice where operational and the applicant or legal representative has access; by email where there is no e-Justice access but an email address has been chosen for service; or as a hard copy upon payment of the prescribed copy charge. Under paragraph (b), the applicant furnishes the registrar a copy of necessary portions through e-Justice where operational, by email, or by lodging a hard copy. Paragraph (c) retains applicant-borne transcription costs as costs in the cause, but only where transcription costs are incurred.

The Lean model now represents the 2026 decision-maker categories, the two service-recipient classes, the 15-day dispatch and notice, the three registrar-to-applicant access channels, and the applicant-to-registrar return channels, and conditions the paragraph (3)(c) cost allocation on transcription costs actually being incurred. It deliberately does not carry forward the superseded two-registrar-copy / one-copy-per-party requirement from the former Rule 53(3). The return-channel model conditions e-Justice use on operational availability but does not import paragraph (3)(a)'s no-access/email condition into paragraph (3)(b).

**Scope limitation:** only the specified parts of Rule 53(1) and (3) have been updated here. Rule 53(1)(a), subrule (2), the 10-day amendment right in subrule (4), opposition notice/address and affidavit periods in subrule (5), and subrules (6)–(7) still require paragraph-level source proofing and semantic/negative tests. Earlier amendment instruments and commencement/supersession must also be fully reconciled.

Primary source: [GN R.6975/2025, official English Gazette](https://www.ocj.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf), Rule 53 amendment, Gazette pp. 38–39.

## Rule 53 remaining procedural clauses — targeted model extension

The Rule 53 procedure model now represents the statutory saving clause and show-cause relief in subrule (1), and the unchanged procedural provisions in subrules (2), (4), (5), (6) and (7), read with the current Rule 6 provisions:

- **Subrule (1) and paragraph (a):** where no other law provides otherwise, review proceedings use notice of motion; the notice is directed and served on the decision-maker and affected parties, calls on them to show cause, and seeks review and correction or setting aside. The decision-maker class is typed separately.
- **Subrule (2):** the notice must identify the decision/proceedings under review and be supported by an affidavit stating the grounds, facts and circumstances relied upon.
- **Subrule (4):** the applicant may amend, add to or vary the notice and supplement the affidavit within 10 days after the registrar makes the record available, by delivery of a notice and accompanying affidavit.
- **Subrule (5)(a):** an opposing decision-maker or affected party must give notice of intention to oppose within 15 days after receipt of the notice of motion or any amendment; the notice must appoint a physical address within 25 km of the registrar, an email address where available, and postal or facsimile details where available.
- **Subrule (5)(b):** any answering affidavits desired by the opponent are due within 30 days after expiry of the Rule 53(4) period.
- **Subrule (6):** the applicant's replying-affidavit rights and obligations are imported from Rule 6. The model uses Rule 6(5)(e)'s 10-day period after service of the answering affidavit and preserves the court's discretion to permit further affidavits.
- **Subrule (7):** Rule 6 set-down provisions apply mutatis mutandis to review proceedings. The imported Rule 6(5)(c), (f) routes now distinguish unopposed set-down, allocation after a replying affidavit, allocation after expiry of the reply period without a reply, and allocation after a question-of-law notice; they preserve the respondent's fallback application and five-day notice of the allocated date.

The new Lean structure and extraction theorems are in lean/RuleSpecificModels.lean; declaration provenance is recorded in docs/LEAN_MODEL_PROVENANCE.md.

**Scope qualification:** this is a focused predicate model, not a declaration that Rule 53 is complete. It now includes exact Rule 6(5)(f) five-court-day date arithmetic and paired positive/negative boundary witnesses for all five trigger routes. Complete primary Gazette page-image proofing of the 2026 substitution is closed; the earlier Rule 53 amendment-history reconciliation and exhaustive semantic coverage remain open. The 2026 Gazette substitution of Rule 53(1) and (3) remains the current-law overlay for those clauses.

## Rule 54 primary-source proof note — GN R.7531/2026

The former Rule 54 in the 4 July 2025 base consolidation is superseded in full from 3 July 2026. The replacement:

- changes the initiating criminal-indictment writ issuer to the Director of Public Prosecutions, with a private-prosecution route through the prosecutor or legal representative;
- updates the terminology and institutional references in the indictment and trial-notice provisions;
- allocates criminal witness subpoena issue to the registrar's office, by the DPP or private party / legal representative, for superior courts other than a Circuit Court (the express Circuit Court exception is retained);
- requires the subpoena to correspond substantially with Form 16B;
- specifies personal and qualified substitute-recipient service, and permits affixing to the outer/principal door where premises are kept closed to prevent service;
- requires service as near as possible between 07:00 and 19:00;
- prescribes return-of-service, docket/registrar filing, subpoena content and audiovisual-link requirements;
- permits a person committed for sentence under section 121 and indicted before the High Court to be brought up at any sitting for criminal business (a discretionary listing power);
- regulates unpaid contempt-fine warrants; and
- permits an application on notice by or for the DPP or accused to change the trial venue; the court may make such order as it deems meet (discretionary power, not an automatic grant).

The first implementation review found two fidelity issues and corrected them in the Lean model:

1. **Qualified substitute-recipient service:** GN R.7531 Rule 54(6)(b) does not make prior inability to find the witness an express precondition. The model no longer imposes that extra condition. The recipient must appear at least 16 years old and apparently reside or work at the relevant premises.
2. **Audiovisual testimony:** Rule 54(8)(d)(iv) requires the contact details of the person with whom the witness must arrange audiovisual testimony when the court has authorised it. The model now has a dedicated conditional contact-detail predicate in addition to link transmission and proof of the link/response.

3. **Indictment actor separation and costs timing:** Rule 54(1) identifies who sues out the writ (the DPP, or in private prosecution the prosecutor or legal representative). Rules 54(3)–(4) separately authorise the DPP or another prosecutor or that prosecutor's legal representative to endorse the trial notice and deliver the writ, indictment and notice to the sheriff. The earlier model reused one issuer field and therefore restricted the notice/delivery actor to the writ-issuer branch. It now models the writ issuer, trial-notice issuer and sheriff-delivery issuer separately. Rule 54(4) also requires private-prosecution costs and charges to be handed to the sheriff at the same time as delivery; the model now binds the payment fact to that delivery event. Source locator: GN R.7531/2026, GG 54757, p. 239.

The Form 16B source comparison has also been expanded without changing the working transcription: the Gazette form's audiovisual paragraph is phrased as though authorisation has been granted, whereas Rule 54(8)(d)(iv)–(e) makes the associated contact/link/proof duties conditional on court authorisation; the form's front-side affixing option does not repeat the Rule's closed-premises condition; its return section records prior unsuccessful attempts even though Rule 54(6)(b) does not expressly make prior failure a precondition; and the form records agreed e-mail/cellphone copy transmission as an additional return entry, not as a replacement for the Rule's service methods. These are transcription/source distinctions, not silently amended legal requirements. See `forms/FORM_16B_CRIMINAL_SUBPOENA.md`.

The Rule 54/Form 16B alignment model now requires the exact 39-field catalogue, completion of the form's court/case/witness/production/rights/contact/receipt/return sections, child-witness guardian details, conditional substitute/affixing return details, a separate DPP-contact supplement, and a separate audiovisual-coordinator contact supplement when court-authorised. Positive and negative witnesses cover the DPP/AV contact mismatch and conditional service details. Thirteen additional branch witnesses cover DPP/private indictment issuers and delivery costs, the section 121 sentence-listing power, the discretionary section 149 venue-change power, unpaid contempt-fine warrant execution, witness access to the original, agreed electronic-copy transmission, and the Circuit Court exception. The remaining Rule 54 source-to-model audit must still check every proposition and exception against the complete Gazette pages, test all service-method/return edge cases and obtain independent legal review. This note does not declare the entire Rule 54 model independently legally validated.

## Rule 49(13) primary-source proof note — GN R.7532/2026

From 3 July 2026:

- automatic appellant security before lodging the appeal record is removed;
- a party desiring security may apply upon good cause;
- the application may be made to the court granting leave to appeal or the court of appeal;
- the registrar fixes the amount only where the court orders security.

The superseded automatic-security requirement must not remain as a current-law precondition. The model in `lean/TrialAndRemedialModels.lean` encodes the application, good-cause, forum, court-order and registrar-fixing sequence.

## Rule-by-Rule proofing protocol

The 91-identifier structural inventory in `RULE_SUBRULE_INVENTORY.md` is the denominator, not evidence of complete semantic formalisation. For every Rule identifier and every operative subrule, paragraph, proviso, exception, table, tariff item and Schedule cross-reference, the proofing record must contain:

1. the exact current source version and primary Gazette locator;
2. the text status: original, substituted, amended, inserted, repealed or unaffected;
3. the responsible actor and legal capacity;
4. triggering facts, preconditions and scope limitations;
5. the normative modality (must, may, may not, court discretion);
6. all alternative routes, provisos, exceptions and saving/transitional clauses;
7. the time limit and the exact computation convention;
8. the procedural consequence, cure, relief or discretion;
9. any prescribed form and its exact current version;
10. a Lean model or an explicit reason why executable modelling is unsuitable;
11. positive and negative tests for each material condition; and
12. an independent legal review status.

A structural marker count, a theorem that merely repeats a field definition, a source annotation in a secondary consolidation, or a successful Lean build is not a substitute for this legal proofing record.

## Known source-boundary limitations

- The supplied 4 July 2025 text remains the baseline conversion and is not regenerated from all later Gazette scans.
- The complete historical Gazette chain has not yet been collated as a page-image source set for all 123 instruments.
- The Rule-by-Rule source proofing and semantic model remain incomplete. In particular, the 89 active Rule identifiers marked partial must not be represented as complete merely because declarations exist for them.
- No independent practitioner review is represented by this register.


## Rule 54 / Form 16B consistency exception

The primary-source comparison reveals that Rule 54(8)(d)(iv)–(v) expressly requires audiovisual-coordinator contact details and DPP name/contact details, while the printed Form 16B provides State Advocate and Court Manager contact fields without expressly labelling either required category. The Rule model encodes the Rule's express requirements; the form transcription preserves the Gazette form. This is an unresolved Rule-to-form inconsistency, not a licence to amend the promulgated form by editorial fiat. Independent practitioner interpretation and possible Rules Board correction are required.


## Rule 6(5)(f) — five-court-day date computation

The Rule 6 set-down model now has five distinct date triggers and corresponding five-court-day resolvers:

1. expiry of the answering-affidavit period where no answering affidavit or question-of-law notice is delivered;
2. delivery of a replying affidavit;
3. expiry of the replying-affidavit period where no reply is delivered;
4. delivery of a question-of-law notice; and
5. registrar notification of the allocated hearing date, for the written notice to the opposite party.

Each resolver uses the Rule 1 default court-day unit, excludes the trigger day, counts public holidays/weekends as non-court days, and applies the next-court-day adjustment. The Lean model includes exact date regressions and paired fifth-/sixth-court-day witnesses for each route. An Easter-period regression is included. The respondent's fallback right remains represented as an immediate application after the applicant's applicable window expires; the five-day date arithmetic does not convert "immediately" into a further five-day grace period.

Source cross-check: the current consolidated Rule 6(5)(f)(i)–(iii) text and the 2023 substitution note for paragraph (iii) were checked against the consolidated text and GN R.3397/2023. This is a targeted date-computation formalisation, not exhaustive Rule 6 legal/source proofing.


## Rule 53(3)(a) — record-access channel completeness

The validity predicate now requires the registrar actually to make a copy of the record available through at least one of the three channels in GN R.6975/2025, Rule 53(3)(a). Conditional requirements are separately tested:

- e-Justice: where operational and the applicant or legal representative has access, the copy must be made available through e-Justice;
- email: where there is no e-Justice access but an email address has been chosen for service, the copy must be emailed;
- hard copy: where requested, the prescribed copy charge must be paid and the hard copy made available.

Positive executable examples cover all three channels. Negative examples reject no channel selected, an unpaid hard-copy charge, and a failure to provide the selected e-Justice route. Rule 53(3)(b)'s return of necessary portions remains a separate obligation and permits e-Justice where operational, email or hard-copy lodgement. Source: GN R.6975/2025, GG 53897, p. 39.


## Rule 53 — GN R.6975/2025 page-image proof

**Closed for the 2026 amendment text:** Gazette pp. 38–39 were inspected as page images and compared with the extracted text and current Rule 53 model. Page 38 confirms the substituted Rule 53(1) scope, service recipients, and the opening of paragraph (1)(b)'s 15-day record-and-reasons dispatch obligation. Page 39 confirms the completion of paragraph (1)(b), the replacement Rule 53(3)(a)(i)–(iii) e-Justice/email/hard-copy channels, the applicant's return of necessary record portions under (3)(b), and the transcription-cost allocation under (3)(c). The superseded bracketed text is distinguished from the inserted operative text. No discrepancy was identified in these two pages between the Gazette image and the working transcription/model.

This closes only the page-image comparison for the 2026 amendment text on pp. 38–39. It does not close the historical 1967/1987/2015/2023 amendment chain or independent legal review.


## Rule 41 — source-bound settlement enforcement correction

The Rule 41(4) enforcement trigger is a settlement reduced to writing and signed by the parties or their legal representatives, not merely an agreement to postpone or withdraw (the distinct Rule 41(3) notification trigger). The model now represents `settlementReached` separately and requires it, non-withdrawal of the proceedings, written signature, non-performance and at least five days' notice to all interested parties before an application for judgment in terms of the settlement is treated as compliant. A negative regression rejects an agreement to postpone/withdraw without a settlement. Source: `Uniform-Rules-of-Court.md`, Rule 41(3)–(4), lines 3680–3694. No source outside the repository's directly documented Uniform Rules text was used.


## Rules 42–44 — source-bound current-text proofing

Rules 42–44 were audited against the operative text in `Uniform-Rules-of-Court.md:3835–3927` only. Rule 42 retains the three express grounds, distinguishes affected-party notice under subrule (2) from the court's proposed-order notice condition under subrule (3), and does not impose the application-notice route on mero motu action. Rule 43 now distinguishes sheriff service from the attorney-of-record alternative (available only where the respondent is represented), requires the applicant's 25-kilometre service address and email where available, the respondent's 10-day signed reply and 15-kilometre service address, automatic bar on default, prompt registrar referral, 10-day notice to the applicant and to the respondent unless in default, and variation on material change/inadequate contribution using the same procedure. Rule 44 retains personal service unless the court authorises another method, and the permissive continuation route for postponed undefended divorce/nullity proceedings notwithstanding evidence already given. These are transcriptions of the directly documented Rules, not external legal conclusions. Gazette-chain verification and independent review remain open.


## Rule 45 — execution sequence and sale conditions source proof

Rule 45's current model was checked against `Uniform-Rules-of-Court.md:3928–4177`. Two semantic corrections were made. First, Rule 45(2)'s proviso does not require an untaxed costs item to be taxed or the bill lodged in every case: if it remains untaxed and the original allocated bill is not lodged with the sheriff before sale, the costs must be excluded from the sheriff's account and distribution plan. Second, Rule 45(3)'s sequence now distinguishes satisfaction on demand from attachment: only where the writ is not satisfied does the sheriff demand that sufficient movable property be pointed out, search if sufficient property is not pointed out, and inventory attached property; the written notice/inventory duty is tied to attachment where satisfaction was not demanded from the debtor personally, unless whereabouts are unknown. The sale predicate also makes the electronic-platform route conditional on simultaneous physical auction and preserves the separate Rule 45(7)(c) 15-day notice and Rule 45(11)(a)(ii) 10-day notice obligations. Source used: the directly documented Rule 45 text only. Historical amendment chain and independent review remain separate open gates.


**Rule 43 source-to-model note:** This model is grounded only in `Uniform-Rules-of-Court.md:3856–3914`. The applicant's address must be within 25 kilometres and service accepted at either address; an email address is required where available. Service may be by sheriff, or on the respondent's attorney of record only where the respondent is represented. The respondent's reply must be delivered within 10 days, sworn in the nature of a plea, signed and accompanied by an address within 15 kilometres; failure to reply triggers the automatic bar. The registrar must bring the matter before court as soon as possible after the reply period for a summary hearing; the applicant receives 10 days' notice and the respondent receives notice unless in default. The court may hear necessary evidence and dismiss or make an appropriate order. Variation is available on the same procedure for either a material change in the circumstances of either party or a child, or an inadequate contribution towards costs; these are modelled as distinct triggers. No source outside the Uniform Rules source documentation is used.



## Rules 46, 46A, 47, 47A and 48 — further source-bound audit

The Rule 46 model now distinguishes the preferent-creditor route's reasonable reserve-price stipulation from a written agreement to sell without reserve; the notified-creditor failure alternative retains the conditional local-authority/body-corporate notices. Electronic-platform use is explicitly conditioned on simultaneous physical auction. Rule 46(14)(b)(ii) now permits the 15-day inspection period to be omitted where all writ parties signify written agreement to the plan, while preserving the notice to parties and debtor. Rule 46A's current model has been expanded to represent the respondent's three response options and affidavit content, the registrar's roll placement, conditional postal/fax particulars, Rule 46A(8) powers and good-cause condonation, the no-other-satisfactory-means gate for primary-residence execution, all nine reserve-price considerations, and the required sheriff report contents and post-failure reconsideration/order. Rule 47A is separately modelled as a statutory legal-aid exemption unless the court directs otherwise. Rule 48's stated-case, R100, optional submissions, report, further-information and judicial powers models were checked against the source text. Sources: `Uniform-Rules-of-Court.md:4187–4795` only. No outside source has been added. These models remain partial pending exhaustive negative/boundary testing, historical Gazette-chain proof and independent review.


## Rule 49(1)(d)–(e) and (6)(a) — current appeal set-down source correction

The Rule 49 current-version model now includes the registrar's duty to arrange a hearing date for an application under Rule 49(1)(b), give written notice to the parties, and the hearing allocation rule: the judge who presided at trial hears the application, or another judge of the same division if that judge is unavailable. Added positive and negative tests for the correct judge allocation. The 2026 current set-down model now separately requires the appellant's written application to the registrar of the hearing division within 60 days and the respondent's written fallback application within 10 days after expiry of that period where the appellant has not applied; the respondent route carries the same representative/unrepresented address and other-party particulars. The lapse predicate now expressly covers both appeal and cross-appeal. Sources are the supplied Rule 49 transcription and the amendment instruments already directly listed in this repository's source baseline: GN R.6975/2025 and GN R.7532/2026. No additional source has been introduced.


## GN R.6975/2025 — Rules 49A, 50, 51 and 52 current-version corrections

The current appeal models have been reconciled to the amendment clauses already listed in `AMENDMENT_REGISTER.md` and the official GN R.6975/2025 Gazette linked there (GG 53897, effective 30 January 2026; Gazette pages 14–19):

- **Rule 49A:** GN R.6975/2025 §9(a) substitutes subrule (1)(a)–(b), §9(b) deletes former subrule (1)(c), and §9(c)–(d) substitute subrule (2)(c) and (4) (Gazette p. 34). The former Witwatersrand Local Division routing is retained only as a pre-30 January 2026 historical branch. Current leave notice is due within 10 days; a represented appellant's legal representative electronically notifies both registrar and DPP; an unrepresented appellant electronically forwards or serves notice on the registrar or DPP (either recipient), with residential/postal address and email if available. For section 315(3) appeals, the registrar prepares the electronic record and furnishes the State with the number it requires. Appellant copies are supplied only when requested within the section 315(3) full-court route; a request requires payment of the prescribed fee unless the registrar forms the opinion that the appellant is too poor and exercises the discretionary no-fee power. The model distinguishes the poverty opinion from the waiver decision, requires a waiver to result in no-fee provision, and does not infer waiver from poverty alone. The Rule 49A(1)(b) route remains subject to Criminal Procedure Act s 316(5)(b), represented as an opaque dependency. Written argument follows the registrar's timetable and references record/authorities; four copies are required only when e-Justice is not operational. Record responsibility is assigned to the attorney where represented and to the DPP where unrepresented. Registrar set-down and written notice to DPP and appellant/representative are separately modelled.
- **Rule 50:** 60-day prosecution/lapse, cross-appeal prosecution/lapse, 40-day appellant set-down and optional respondent fallback are modelled. Under substituted Rule 50(7)(a), e-Justice operational means one record copy filed and served; offline means two registrar copies, plus further copies on registrar request for more than two judges. The former 15-day two-copy service paragraph (7)(d) was deleted. Record formatting/contents/certification, formal-document omission, written omission agreement, special-case route and court power to require the whole record remain. Under substituted Rule 50(9), the three additional registrar copies are required only when e-Justice is not operational.
- **Rule 51:** registered post is available only where no other means is available; the other service routes are e-Justice where operational/access exists, email where provided, and sheriff/State-authorised service at the supplied address. Section 309C notice retains the 10-day period unless appellant/representative and DPP agree to a shorter period, and must substantially follow Form 25. Subrule (5)(b)(i) hand-delivery to both recipients remains available with proof of receipt marked on a copy kept by the registrar; substituted subparagraph (ii) permits e-Justice where operational or email as applicable. An incarcerated appellant receives a hard copy through the correctional-centre head.
- **Rule 52:** sections 316/318 retain six copies to the SCA (one certified) and State copies as considered necessary, with appellant copies subject to the prescribed fee, but the registrar may allow copies without fee where inability to pay is established; the registrar's decision is final. The substituted section 319 reserved-question route requires one certified record copy to the SCA and one to the State; the full record is the default unless the appellant and State agree to an abbreviated record of sufficient agreed parts, certified, and the SCA may nevertheless call for the whole record. The appellant may obtain an electronic copy subject to fee/poverty determination; an incarcerated appellant receives a hard copy through the correctional-centre head. The Circuit Local Division registrar definition is separately modelled.

No source beyond the Uniform Rules transcription and GN R.6975/2025 already directly listed in the repository's source documentation has been added.


## Rules 59–61 — source-to-model audit boundary

The Rule 59–61 model refinement uses only the supplied transcription at `Uniform-Rules-of-Court.md:5735–5810`. Its printed amendment annotations are retained as annotations, not treated as independently verified Gazette-page evidence. No external case law, commentary, Gazette page, website or other source has been added to this rule-by-rule source proofing pass.


Rule 62(4) was explicitly checked against the supplied transcription and is now modelled as a five-day-before-hearing applicant/plaintiff duty to collate, consecutively number and secure the documents, and prepare/deliver a complete index. This source-only refinement does not rely on external material.


Rule 63 source-to-model refinement: Rule 63(1)'s document-kind taxonomy is typed, including the exclusion for affidavits and solemn/attested declarations purporting to have been made before a section 8 officer; the Act's officer definition remains opaque. Subrules (2)/(2A) deemed-sufficient routes are separated, and the Convention route does not bypass the Rule 63(1) definition. Subrule (4)'s discretionary actual-signature acceptance is restricted to documents executed outside the Republic for use within it. No-seal certification and the source's Swaziland/two-witness magistrates-court power-of-attorney exception are expressly represented. Source restricted to `Uniform-Rules-of-Court.md:5846–5915`.


Rules 64/64A are now modelled directly from `Uniform-Rules-of-Court.md:5916–5930`: Rule 64's discretionary authorisation is separated from eligibility, and Rule 64A's mandatory transfer is limited to criminal minutes of evidence and proceedings 30 years after disposal. No external source added.


**Rule-by-rule source boundary:** Rule 42's current audit and model use only the direct consolidated Uniform Rules source text at `Uniform-Rules-of-Court.md:3835–3855`. Do not add external authorities, legislation, commentary, case law, Gazette documents or web material unless they are already directly included in this repository's Uniform Rules source documentation. Where that documentation does not establish an amendment, commencement, exception or transition, record the gap as unresolved rather than importing another source.

## Rule 55 — Criminal proceedings – Circuit Court

**Source boundary:** the supplied consolidation at [Rule 55, lines 5387–5434](../Uniform-Rules-of-Court.md#L5387-L5434), including its inline amendment annotations: subrule (3) substituted by GNR 2004 in G. 1915 (effective 15 December 1967) and amended by GNR 2410 in G. 13558 (effective 1 November 1991); subrules (6) and (7) amended by GNR 2410 in G. 13558 (effective 1 November 1991).

The model now covers all eight subrules: summons-process issuers and the conditional magistrates' clerk/judge-clerk route; the Attorney-General/deputy witness endorsement exception; issue irrespective of whether the sitting date has been appointed; arrest-and-bail process by magistrate or judge; common dating/signature/endorsement/direction formalities; execution-warrant list transmission at court closing; the Provincial Division's power to issue execution process after circuit records are deposited; unpaid contempt-fine particulars and warrant; immediate circuit-town fine returns with all prescribed contents; and the multi-magisterial-district clerk duty. The date-of-warrant-delivery return field is conditional on a warrant actually having been delivered; the paid-without-warrant status remains a required return item.

The model treats the subrule (5) Provincial Division route as a discretionary power, not an assertion that process is always issued. The source-chain, commencement/current-law status and independent legal review remain open; this is not a declaration of complete Rule 55 validation.

## Rule 56 — Criminal proceedings – General

**Source boundary:** the supplied consolidation at [Rule 56, lines 5437–5446](../Uniform-Rules-of-Court.md#L5437-L5446), with its direct cross-reference to Rule 39 subrules (16)–(19) and (21), also contained in the supplied consolidation.

Rule 56(1) makes police-officer service an optional route for process or documents issued under Rules 54 or 55; the model therefore requires eligibility and a qualifying section 329 police officer only when that route is selected. The section 329 definition is kept opaque and is not supplemented from an external statute. Rule 56(2) applies the five enumerated Rule 39 subrules to criminal proceedings; the model enumerates those exact five subrules and does not extend the cross-application to non-criminal proceedings. Full Rule 39 interaction audit, amendment-chain/current-law proof and independent legal review remain open.

## Rule 57 — Appointment of curators and release from curatorship

**Source boundary:** the supplied consolidation at [Rule 57, lines 5447–5585](../Uniform-Rules-of-Court.md#L5447-L5585). The source annotation records the full substitution by GNR 1603/2022 with effect from 1 February 2022; subrules (12) and (16) are marked repealed and are not modelled as operative duties.

The formalisation represents the operative initial ex parte application and supporting particulars; the qualified “as far as possible” familiar-witness and medical evidence routes; two recent medical-practitioner reports where obtainable; independence and appropriate expertise where practicable; curator ad litem appointment, patient interview and the medical-consultation safeguard before withholding information; Master referral and report; same-paper hearing and attendance/evidence directions; final capacity/curator orders; the curator bonis disability extension; and the 15-day curator/Master release notice, report and release-hearing outcomes.

Positive and negative witnesses now cover the principal conditional evidence, consultation, appointment/dispensation, Master, hearing, final-order, disability-extension and release branches. The remaining boundary is complete Gazette page-image and amendment-chain proof, full cross-structure/exception audit, current-law confirmation and independent legal review. This is not a declaration of exhaustive Rule 57 validation.


## Rule 58 — interpleader source-to-model proof boundary

**Permitted source:** `Uniform-Rules-of-Court.md`, Rule 58(1)–(7), together with the definition of “court day” in Rule 1 of that same source document. No external source is used or admitted.

The Rule 58 model has been refined to distinguish: (1) the applicant's liability/expected suit from the adverse claims of at least two claimants; (2) the sheriff's applicant rights and execution creditor's claimant rights where property is attached in execution; (3) payment and continued registrar custody of money; (4) tender of a deliverable thing or registrar-directed steps to secure its availability; and (5) title deeds available to the applicant, lodging and the transfer-document undertaking for immovable property.

The notice predicate now represents the required nature-of-dispute statement, call for claim particulars, further court-application date and stated purpose, both 15-day minimum periods, and an applicant affidavit delivered with the notice containing all three assurances. The periods are modelled as court days because Rule 1 of this same source document expressly defines “court day” and directs that only court days are included in computation of time expressed in days. The existing deadline specifications therefore retain 15 court days; this is not an imported calendar or external computation rule.

The claimant-service predicate requires the within-25-kilometre address, simultaneous specification with particulars, acceptance of service at that physical address, and email specification/acceptance where available. The default-bar power is limited to a claimant duly served with notice and affidavit who fails to deliver particulars within time or, having delivered them, fails to appear; the possible bar includes persons claiming under the claimant and operates as against the applicant. The Rule 58(6) court powers are represented as permissive powers gated by delivery of particulars and appearance; the join-as-defendant power additionally requires an already-commenced action. A defendant-issued notice requires a stay unless the court orders otherwise on an application by another party to the action.

Added a named fixture and positive/negative witnesses for the standing trigger, security alternatives, registrar custody, notice/affidavit requirements, claimant service acceptance, default-bar preconditions and scope, court-power gates and stay exception. The implementation inventory is 3,204 Lean declarations across seven modules; provenance line references have been refreshed. Rule 58 remains **Partial**: full historical amendment-chain/source-page proof, all remaining edge cases, cross-rule consistency and independent practitioner review remain outstanding. This status is not a claim of exhaustive legal certification.


## Rule 59 — sworn-translator oath and enrolment proof boundary

**Sole permitted source:** `Uniform-Rules-of-Court.md`, Rule 59(1)–(4), lines 5735–5775. No external source is included or relied upon.

The current model distinguishes the two alternative competency routes: (a) written certification after examination within six months before the application by an appropriately qualified sworn translator, covering both languages from and into which the applicant intends to translate; or (b) competency otherwise proved to the court's satisfaction. It also represents admission/enrolment by a High Court division, cross-division recognition only to the extent of the admission/enrolment, and the admitting registrar's duty to notify all other divisional registrars and furnish the translator's address.

The oath/affirmation model has been expanded to represent each express component of Rule 59(4): it must be taken before commencing the functions; be subscribed by the translator; identify the translator's capacity as a translator of the High Court of South Africa; undertake faithful and correct translation to the best of the translator's knowledge and ability; cover documents translated into an official language from a language in respect of which the translator has been admitted and enrolled; be taken/made before a judge of the admitting division; and carry the judge's endorsement of the fact, date and signature. Added a valid alternative-competency-route witness and negative witnesses for missing oath content, subscription, admitting-division judge and endorsement.

Rule 59 remains **Partial**. The source's amendment annotations identify the 1997 and 2023 substitutions, but complete instrument-level proof, historical version snapshots, all admission/notification timing edge cases, integrated translation/interpretation cross-rule checks and independent legal review remain outstanding. No external legal sources are to be added; any proposition not established by this supplied Rule text must remain an explicit source gap.


## Rule 67 — quantity-exact current registrar fee claims — 29 December 2026

- [x] The current tariff model distinguishes the registrar's certificate on certified copies (R2.00 each) from a photocopy of an A4-size page or part thereof of a registrar-made court order (R2.20 per page or part).
- [x] Typed fee claims require a positive unit count and exact amount equality; positive and negative quantity/undercharge tests pass.
- [x] Rule 67(a) repealed and Rule 67(c)(ii) omitted positions remain excluded; no fee is invented for either.
- [x] Integrated seven-module Lean build passed in [run #52561332891](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52561332891), commit `b1b633f2b11105c9d1d57eab392e3245691edd8a`.
- [ ] Rule 67 remains Partial pending source-image proof for historical substitutions, complete amendment-chain reconciliation, interaction with actual registrar fee claims and independent legal review.
- [ ] Sole legal source: Rule 67 and its printed amendment annotations in `Uniform-Rules-of-Court.md`, source lines 5953 onward. No external source introduced.

- [x] Extended the canonical Rule 67 model in TrialAndRemedialModels.lean rather than creating a duplicate model in RuleSpecificModels.lean.
- [x] The fee-item type now distinguishes the registrar's certificate on a certified copy (R2.00 each) from a photocopy of an A4-size page or part thereof of a registrar-made court order (R2.20 per page or part).
- [x] Added a typed fee claim with a positive unit count and exact amount equality; added positive tests for three certificates and four A4 page/part units, and negative tests for an undercharge and a zero-unit claim.
- [x] Existing Rule 67(a) repealed and Rule 67(c)(ii) omitted positions remain excluded from the operative fee type; no fee is invented for either.
- [x] Updated exact declaration inventory from 3,275 to 3,277 and indexed the two new declarations in the provenance ledger. Source line references refreshed for the affected Lean modules.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit 88bc278709e702daf48c95df706e31760a94fea0, provenance commit b19e49fd3284e27fbc42ff5b759cf6f83445b8ce, and count-guard commit 078931b0c4013a1c3eddd0512e16a042476672ad.
- [ ] Rule 67 remains Partial pending source-image proof for its historical substitutions, complete amendment-chain reconciliation, interactions with actual registrar fee claims, and independent legal review.
- [ ] Sole legal source: Rule 67 and its printed amendment annotations in Uniform-Rules-of-Court.md, lines 5953 onward. No external source has been introduced.


## Rule 67A — costs, fee categories, scale, discretion and taxation

**Sole legal source:** `Uniform-Rules-of-Court.md`, Rule 67A(1)–(6), source lines 5979–6038, including the directly reproduced insertion annotation: Rule 67A inserted by GNR 4477 in G. 50272 with effect from 12 April 2024. No source outside this document is used.

The model now distinguishes the four operative fee routes in subrule (1): attorney fees under Rule 70; fees for an attorney with a right to appear in the Superior Courts who actually appears, under Rules 69 and 70 where applicable; advocate fees under Rule 69; and services by an advocate within section 34(2)(a)(ii) for work ordinarily performed by an attorney, under Rule 70. The predicate separately requires both the advocate's section 34 status and the ordinary-attorney character of the work. A claimed party-and-party fee/disbursement must be within a court costs award and included in the party-and-party bill; a claimed appearing-attorney route separately requires the right to appear and actual appearance.

Subrule (2)'s six considerations are represented by a closed factor type and an optional list. The model does not require every factor to be considered: the source says the court *may* have regard to them. Subrule (3) uses a typed A/B/C scale and requires the applied scale to match the scale specified in the order, defaulting to A only when no scale is specified. The complexity/value-or-importance consideration remains discretionary.

Subrule (4) distinguishes an application by any party for urgent portions from the court's indication of those portions. Multiple-practitioner fees are permitted only where an application exists, more than one eligible practitioner appears, and the order specifies the applicable Rule 69 scale. Subrule (5) requires party-and-party bill taxation to be effected by the taxing master under Rules 69 and 70. Subrule (6) gates the taxing master's ability to have regard to Legal Practice Council guidelines to tariff items that require discretion.

Positive and negative regressions cover independent fee categories, appearing-attorney qualifications, absence of a costs award, taxing-master route, application gates, multiple-practitioner scale indication, guideline discretion and default-A versus expressly specified scales.

**Outstanding:** Rule 67A remains Partial. The consolidation reproduces an insertion annotation but does not itself supply the Gazette page image or the full instrument-level source proof. Remaining work includes independent proof of the insertion/version boundary using only documentation already included here, exhaustive cross-rule tariff consistency for Rules 69 and 70, all exceptional combinations under subrule (4), and independent practitioner review. If the permitted source documentation cannot prove an item, it remains an explicit source gap.

## Rule 68 — sheriff tariff, least-cost method and taxation request deadline

**Sole legal source:** `Uniform-Rules-of-Court.md`, Rule 68(1)–(3), tariff items 1–17 and the amendment annotations reproduced with Rule 68, source lines 6039–6435. The computation of “days” is read with Rule 1's directly reproduced definition of “court day” in the same document. No external authority is used.

Rule 68(1) prohibits charging a service fee for process in in forma pauperis proceedings; necessary service disbursements may be recovered only where they are necessary. Rule 68(2) requires the least expensive available method unless there is a reasonable objection or the mandator requests a particular method at the mandator's expense. Rule 68(3)(a) sends disputes about validity/amount and necessary work or expenditure without a tariff provision to the taxing officer of the court whose process is in question.

Rule 68(3)(b) is a limit on a request to tax a sheriff's account: if a request is made, it must be made within 90 days after the account was rendered. The Rule 1 definition means the period is computed in court days. The model now represents an actual taxation-request event separately from account rendering; an account can be rendered without any request, and no taxation request is compelled by this deadline provision. The request route requires an account to have been rendered and no more than 90 court days to have elapsed. The date-based deadline specification also uses Rule 1 court days and has a concrete expiry witness.

**Outstanding:** Rule 68 remains Partial. Items 1 and 2 now have a typed fee-claim model: item 1 registration at R16,00 per document; item 2(a) service at R99,00 per process, with a separate-document fee of R16,00 only where the document is neither mentioned in the process nor annexed to it and no separate-document fee in criminal cases; item 2(b) attempted service at R74,00, with multiple documents attempted on the same person treated as one attempted service. Positive and negative tests cover exact amounts, annexure/mention exemption, criminal-process exemption and same-person aggregation. Items 3 and 4 now have dedicated models. Item 3 represents the actual-and-necessary forward/return journey, the conditional sheriff-office versus nearest-courthouse distance baseline, the R7,50 per kilometre-or-part rate, and fair/equitable shared-journey allocation with distance-sensitive apportionment while retaining a service fee for every service made or attempted. Item 4 distinguishes civil postage at the postal tariff from free criminal postage and models the optional official-franking route through the registrar, or magistrate where no registrar exists in the sheriff's town or city. Regression tests cover both distance baselines, non-necessary travel, shared-journey allocation and service-count boundaries, and the postage/franking routes. Item 5(a) now distinguishes personal arrest (R124,00 per person), subsequent-day conveyance from custody (R148,00 per hour or part), attachment under item 5(a)(iii) (R124,00), and withdrawal or suspension of that attachment (R35,00, conditioned on the prior attachment). Item 5(b) now models ejectment at R342,00 for the first hour or part and R158,00 for each subsequent half-hour or part, plus only reasonable and necessary expenses. Positive and negative regressions cover the per-person and per-time bases, the attachment-withdrawal prerequisite, the ejectment time calculation and expense qualification. Item 5(c)(i)–(iii) now models execution of an immovable-property writ at R293,00 with the source-required notices to the owner and registrar and, where a non-owner occupies the property, that occupier; single-lessee/occupier notices at R27,00; each additional identical notice after the first at R10,50; and valuation reports at R74,00 per half-hour or part. Tests reject missing mandatory notice to the non-owner occupier and incorrect valuation arithmetic. Item 5(c)(iv)–(viii) now models the R293,00 notices required after an authorised sale is not held because attachment is withdrawn or stayed, and upliftment of judicial attachment; the R148,00 bond/encumbrance search-and-record fee plus only reasonable and necessary expenses; R27,00 notice to the execution creditor; R16,00 consideration of preferent-creditor proof under Rule 46(5)(a); and the R27,00 Rule 46(6) notice. The model gates the sale-withdrawal notice on both authorisation to sell and the stated reason the sale did not proceed, and gates the additional expenses on reasonableness and necessity. Item 5(c)(ix)–(x) now requires the sale notice to have been prepared by the execution creditor in consultation with the sheriff and its publication verified in the newspapers and Gazette; the combined fee is R148,00. Item 5(c)(xi) requires forwarding a copy to every judgment creditor who caused attachment and every mortgagee whose address is known, at R27,00 per copy. Item 5(c)(xii) requires affixing a copy both to the specified magistrates' court notice board and at or near the sale place, for R62,00 plus travel costs governed by item 3. Tests cover consultation, publication verification, recipient completeness, both affixing locations and the item 3 travel-cost gate. Item 5(c)(xiii)(aa)–(ee) now distinguishes consideration of original and amended conditions of sale (R148,00 each), settlement of conditions (R148,00), legally required auction attendances (R445,00), and conducting the auction (R293,00 only when item (xiv) commission is not claimed). Item 5(c)(xiv) models the graduated commission: 6% of the first R100,000, 3.5% of the next R300,000, and 1.5% of the balance, subject to the R3,000 minimum and R40,000 maximum. The calculation is retained in ten-thousandths of a cent to avoid inventing a rounding convention not stated in the source. The model requires the commission to include the sheriff's bank charges and expenses of paying proceeds into trust, to be paid by the purchaser, and bars a separate auction-conducting fee when commission is claimed. Tests cover each service rate, the minimum, percentage tier and cap, purchaser payment and fee exclusivity. Item 5(c)(xv)–(xix) now models the purchaser-default notice and Rule 46 reports/notices; debtor notice of the specified cancellation; transfer to purchaser; receipt of the Rule 46(14)(a) certificate; preparation of the distribution plan with necessary copies and forwarding to the registrar; notices to all writ-lodging parties and the execution debtor that the plan lies for inspection; and the Rule 46A(9)(d) report. The fixed fees are represented at their printed amounts and gated by the corresponding source-described event; the distribution-plan route requires both preparation and forwarding. Items 5(d)(i)–(x), (xii)–(xiii) and 5(e)(i)–(iv) now have clause-specific models and positive/negative regressions. Item 5(d)(i) and (vii) use 9% of the relevant payment with R100 minimum and R974 maximum; (ii) R100 abortive attempt; (iii) R32 withdrawal/stay before attachment; (iv) R223 attachment; (v) R26 first notice and R16 each additional identical notice; (vi) 3% of the lesser of attached-property value and writ amount, capped at R672; (viii) 9% of money taken in execution, capped at R974; (ix) R100 sale-advertisement preparation; (x) 9% on the first R15,000 or part and 6% thereafter, capped at R634; (xii) third-party claim/release commission protection with written-direction exception; and (xiii) necessary insurance directed in writing, R53 inclusive fee plus premium reimbursement. Percentage values are retained in hundredths of a cent, with no unprovided rounding convention. Item 5(d)(xi) is an ellipsis in the supplied consolidation and remains an explicit gap. Item 5(e)(i) models continuous necessary officer presence, sheriff employment/payment and sole possession-retention purpose, with a reasonable fee capped at R185 per officer per day; (ii) reasonable and necessary removal/storage expenses and reasonable animal stabling/feeding charges; (iii) necessary livestock-tending expenses; and (iv) R8 per day only where no officer is left, no security bond is taken and property remains under sheriff supervision. Items 6–8 and 11–17 now have clause-specific models and positive/negative regressions. Item 9's necessity and page-count condition is modelled, but its printed rate is “8,.0”; no R8.00 interpretation is adopted until the supplied source documentation resolves that transcription. Item 10 is an ellipsis in the supplied text and remains an explicit gap. Item 6(a) is R185 per hour or part; 6(b) is necessary assistance at a reasonable inclusive daily fee capped at R185. Item 7 is R61 per original process return, limited to one person per original and with a copy supplied when requested; item 8 is R36 per bail/suretyship/indemnity instrument. Item 11 is R148 per criminal-session hour or part, capped at R672 per day; item 12 is R27 per necessary non-formal letter/fax/e-mail, excluding formal letters accompanying process or returns; item 13 is R24 per necessary telephone attendance; item 14 is R10 per necessary fax/e-mail page, separate from telephone charges; item 15 is actual bank charges only; item 16 is R937 for an interpleader referred to Rule 58. Item 17 is a R330 additional charge on the mandator's written instruction for urgent or after-hours item 2 or item 5 service/execution, irrespective of success, payable by the mandator unless the court orders otherwise. Urgent means same day or within 24 hours; after-hours means before 07:00 or after 19:00 on weekdays, or on Saturday, Sunday or public holiday. Items 6–17 still require remaining branch/version proof and independent review.

The printed amendment annotations are not a substitute for instrument/page-image proof where that proof is absent from the permitted documentation. All unresolved source propositions must remain explicit gaps. No external sources are to be added.


## Rule 57A(3)(e) — relief-specific particulars

The supplied Rule 57A text at `Uniform-Rules-of-Court.md:5586–5647` requires particulars in support of an application for discharge, variation or rescission so that the court can consider that application. The model now represents this as a conditional gate: `applicationSeeksDischargeVariationOrRescission` implies `dischargeVariationOrRescissionGroundsParticularised`. An appointment-only application is not required to plead grounds for relief it does not seek. The POCA provisions in Rule 57A(1) remain opaque; no content of Act 121 of 1998 has been imported. See `docs/RULE53_57A_RECONCILIATION.md` for the complete clause-to-model map and regression evidence.
