# Rule 6 — applications: clause-closure and source-proof audit

**Audit date:** 1 January 2027  
**Controlling text:** `Uniform-Rules-of-Court.md`, “Rule 6 — Applications” (lines 792–1018).  
**Source boundary:** this audit uses only the Rule 6 transcription and inline amendment annotations in the supplied Uniform Rules source document. It introduces no outside statute, case law, commentary or foreign legal source.

## Disposition

**Status: Partial.** The existing Lean module already models a substantial portion of Rule 6: application papers, ex parte filing, ordinary notice, address particulars, time periods, opposition/reply, set-down allocation, urgent applications, Master submissions, affidavit referrals, renewal, interlocutory applications, counter-applications, return-day anticipation, State notice periods and the Rule 10–14 cross-reference. This is not yet exhaustive. The present audit isolates the remaining clause-level fidelity and source-proof work.

## Clause-by-clause closure register

| Clause | Source requirements | Current model / closure work |
|---|---|---|
| 6(1) | Every application by notice of motion supported by affidavit of facts | Existing `ApplicationPapers`; verify every operative route inherits this baseline or an express exception. |
| 6(2) | Notice addressed to registrar and affected/necessary person; otherwise registrar only | Existing `OrdinaryApplicationNotice`; retain conditional addressee rule and test both branches. |
| 6(3) | Repealed | Preserve as a historical tombstone; do not model as operative. |
| 6(4)(a)(i)–(iii) | Ex parte notice to registrar, supporting affidavit, filing/set-down before noon on court day but one before hearing, order/affidavit identification, registrar roll request and Form 2 proximity | Existing `ExParteApplication` and `ExParteApplicationParticulars`; test every separate condition and the noon boundary. |
| 6(4)(a), urgent proviso | Urgent ex parte applicant states urgency basis and relied-on law; matter may be heard in chambers; Rule 6(12) may apply as necessary | Existing urgency basis field, but chambers and the Rule 6(12) permissive cross-reference need explicit representation. |
| 6(4)(b)(i) | Interested person may seek leave to oppose by notice and affidavit stating interest and grounds; registrar sets down with initial application | Existing `ExParteLeaveToOppose`; retain permission and the same-time set-down consequence. |
| 6(4)(b)(ii) | Court may grant/dismiss either or both applications, or adjourn on terms for further affidavits | Existing `ExParteHearingDecision`; ensure the model permits all source-authorised combinations and does not collapse the two applications. |
| 6(4)(c) | Deleted | Historical tombstone only. |
| 6(5)(a) | Ordinary application by Form 2(a)-like notice; true copies and annexures served on every party entitled to notice | Existing `OrdinaryApplicationNotice`; recipient cardinality and the form/copy conditions need adversarial witnesses. |
| 6(5)(b)(i)–(iii) | Applicant address within 25 km; email if available; postal/fax if available; at least 10 days to oppose and at least 10 days' hearing notice | Existing address and period fields; confirm day-count boundary and service-trigger semantics. |
| 6(5)(b) proviso | 21 December–7 January inclusive excluded for intention-to-oppose and affidavit delivery, but not Rule 6(12) urgent or Rule 43 applications | Existing `rule6CountableDays`; verify exception is applied only to the specified periods and not to hearing notice. |
| 6(5)(c) | If no intention to oppose by stated day, applicant may set down after registrar notice before noon on court day but one before hearing | Existing `Rule6NoOppositionSetDown`; test exact noon and court-day boundaries. |
| 6(5)(d)(i)–(iii) | Opponent's notice/address; answering affidavit and documents within 15 days; question-of-law-only notice within answering period and question stated | Existing `Rule6RespondentOpposition`; keep the affidavit and question-of-law routes independent. |
| 6(5)(e) | Applicant may reply within 10 days after service of answering affidavit/documents; further affidavits only with court permission | Existing `Rule6ApplicantReply`; bind the 10-day clock to service and preserve discretion. |
| 6(5)(f)(i)–(iii) | Applicant allocation application within five days after the correct branch trigger; if applicant defaults, respondent may apply immediately; allocation date notice within five days | Existing `ApplicationAllocationTrigger` and `ApplicationHearingAllocation`; audit branch-specific trigger-to-deadline mapping and applicant-default semantics. |
| 6(5)(g) | If affidavit decision is unsuitable, court may dismiss or make a just/expeditious order, including oral evidence, witness attendance/subpoena or trial referral | Existing `ApplicationAffidavitReferral`; test alternatives and discretionary scope. |
| 6(5)(h) | Repealed | Historical tombstone only. |
| 6(6) | Court may grant leave to renew on same papers, supplemented by further affidavits as required | Existing `ApplicationRenewalPermission`; test that renewal is permissive and further affidavits are conditional. |
| 6(7)(a)–(b) | Counter-application/joinder to extent competent in action; Rule 10 applies to joinder; application periods apply; court may postpone on good cause | Existing `ApplicationCounterProceeding`; preserve Rule 10 cross-reference and discretionary postponement. |
| 6(8) | Ex parte respondent may anticipate return day on at least 24 hours' notice | Existing `ApplicationReturnDayAnticipation`; test exactly 24 hours and less than 24 hours. |
| 6(9)–(10) | Master pre-filing report for deceased estate, alleged prodigal, legal disability, curator suggestion, and specified trust administrator/trustee applications; Rule 57 exception unless Rule 57 otherwise provides | Existing `MasterPreFilingReport` is too coarse: alleged prodigal, Rule 57 exception, and the distinct trust classes need explicit predicates. |
| 6(11) | Incidental/interlocutory application on notice with affidavits as case requires; set-down at registrar time or judge direction | Existing `InterlocutoryApplication`; test registrar and judge alternatives. |
| 6(12)(a)–(c) | Court may dispense with forms/service and vary time/place/manner/procedure; urgency affidavit states circumstances and lack of substantial redress; affected person may set down reconsideration | Existing urgency and reconsideration models; test permission versus obligation and the separate reconsideration trigger. |
| 6(13) | State/official application and rule-nisi periods at least 15 days after service unless court specially authorises shorter | Existing `StateApplicationNoticePeriod`; tie period to service and distinguish covered State/official classes and rule-nisi return. |
| 6(14) | Rules 10–14 apply to all applications | Existing explicit list/theorem; test every member of the cross-reference list. |
| 6(15) | Court may strike scandalous, vexatious or irrelevant affidavit matter on application, only if applicant would be prejudiced; appropriate costs order available | Existing `AffidavitStrikeOutApplication`; explicit application trigger, matter classes and discretionary costs power need separate representation. |

## Source/version proof

The supplied Rule 6 transcription includes inline amendment annotations for the operative changes and deleted subrules. These annotations identify source instruments and effective dates but are not, by themselves, page-image proof of each Gazette amendment. The instrument identities and source records must be reconciled only against the repository's existing Uniform Rules source documentation. Do not introduce any external source to resolve an absent Gazette page or uncertain version; mark the affected proposition/version unresolved.

## Acceptance gates

1. One canonical model with a clause-level disposition for every subrule and paragraph, including deleted provisions.
2. Explicit separation of mandatory duties, permissions, discretion, exceptions, cross-references and remedies.
3. Positive, negative and boundary witnesses for each deadline, route, recipient, discretion and exception.
4. Exact declaration-to-clause provenance and version qualification.
5. Integrated Lean build, unfinished-proof/axiom guard, provenance guard and Pages/source checks.
6. Rule 6 remains **Partial** until all gates and the source-version review are evidenced.

## Outstanding tasks

- Add typed Rule 6(4)(a) urgent ex parte supplements for chambers and Rule 6(12) cross-reference.
- Refine Master pre-filing categories, including alleged prodigal, Rule 57 exception and trust administrator/trustee classes.
- Refine Rule 6(15) strike-out application, matter categories, prejudice condition and costs discretion.
- Audit the exact trigger mapping in Rule 6(5)(f), service-triggered periods, 24-hour return-day boundary and State 15-day service period.
- Add negative/boundary tests and update the semantic register, matrix, provenance and progress/boundary ledgers.
- Reconcile the Rule 6 inline amendment annotations to the repository's documented source materials; no outside source is permitted.


## Executable model refinement — 29 December 2026

A new clause-specific tranche has been added to `lean/SouthAfricanUniformRules.lean`:

- `Rule6UrgentExParteSupplement` separates the urgent ex parte basis/reliance-on-law requirement from the permissions to hear in chambers and apply Rule 6(12) as necessary.
- `Rule6MasterSubmission` separates deceased-estate, alleged-prodigal, disability, curator and trust administrator/trustee categories, and makes the Rule 57 exception conditional on whether Rule 57 otherwise provides for Master submission.
- `Rule6AffidavitStrikeOutDisposition` distinguishes the application, matter class, prejudice threshold, strike-out order and costs discretion.
- `Rule6StateServicePeriod` ties the 15-day default (or specially authorised shorter period) to the State/official and Rule 6(5)(b)/rule-nisi scope.

The Rule 6 refinement and its negative/boundary witnesses passed the integrated Lean build and unfinished-proof/axiom guard in [run #52601702788](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52601702788). The 3,584-declaration provenance and Pages/source checks passed in [run #52601938223](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52601938223). A subsequent Rule 4 minute-precision change required a separate proof correction; the current integrated rerun is pending. The audit remains Partial; the new structures require negative/boundary witnesses, full source-to-predicate mapping and validation. No external source has been used.

## Rule 6(5)(c) deadline-relative opposition and Rule 23 allocation integration — 1 January 2027

The Rule 23 integration now evaluates Rule 6(5)(c)'s "within the time stated" condition against the actual notice date and the stated opposition deadline. `Rule6OppositionNoticeTimely` compares those Gregorian dates; `Rule6NoOppositionSetDownCompliant` accepts the no-timely-opposition route only where the stated deadline also meets the minimum derived from notice-of-motion service, while retaining the independent question-of-law and affidavit-sequence restrictions.

The new Rule 23 fixture distinguishes an opposition notice delivered after the stated deadline from one delivered on or before it. Closed calendar witnesses establish the 10 March, 24 March and 25 March 2027 comparisons against a 24 March deadline. The no-opposition fixture also retains the registrar-notice and hearing-date checks. This does not make a late notice equivalent to timely opposition and does not dispense with the separate affidavit requirements.

**Validation:** the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The provenance inventory was regenerated in commit `34950b082401891daecf501de1f5b4b54b04e7fc`; Pages/source-consistency/browser validation for the new documentation head remains pending. Rule 6 remains **Partial**. Remaining work includes full clause-to-predicate/source-version reconciliation, exhaustive Rule 6 recipient/service/deadline branches and independent review. No outside legal source was introduced.
