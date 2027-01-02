# Rule 19 — Notice of intention to defend: clause-by-clause formalisation and source-proof audit

**Status:** Partial — ordinary and State notice clocks, Rule 41A mediation suspension, date-sequence validation, State defendant classification, field-level service-address evidence, late-notice eligibility and costs triggers are represented. The 25 km distance remains supplied evidence, and cross-rule service integration, complete source/version proof and independent review remain open.  
**Permitted sources:** Uniform-Rules-of-Court.md, Rule 19, lines 1721–1783; Rule 1, lines 310–357; and Rule 41A, lines 3690–3815, limited to subrules (4)(c), (5)(b), (7)(b) and (8)(a) for suspension of notice time limits. Only amendment annotations printed in the source transcription are admitted. No other legal authority is admitted.

## Source boundary

Rule 19(1)'s express reference to section 24 of the Act is retained as an opaque cross-reference; the Act's contents are not imported. Rule 1 supplies the court-day definition and unqualified day-computation convention. The Rule 19(1) seasonal exclusion is stated directly in Rule 19 itself. The amendment history is limited to annotations printed beside the Rule in the repository source.

## Clause register

| Provision | Source requirement | Existing formalisation | Closure assessment |
|---|---|---|---|
| 19(1) | Defendant in every civil action gets 10 days after summons service to deliver notice personally or through attorney; exclude 16 December–15 January inclusive; subject to opaque section 24 cross-reference | Rule19CalendarDay, Rule19VacationDay, countRule19NoticeDays and Rule19OrdinaryNoticeWithinTenDays compute the 10-court-day interval from service through delivery, excluding service day and inclusive 16 December–15 January vacation; Rule19MediatedCalendarDay, Rule19MediatedCalendarDayValid, Rule19MediatedCalendarDaysConsecutive and Rule19MediatedCalendarSequenceValid enforce valid, matching, consecutive dates; Rule19OrdinaryNoticeCompliant applies the party-specific Rule 41A full-day suspension list when mediation applies; section 24 remains opaque | Implemented: 10-court-day count, seasonal exclusion, delivery by defendant/attorney and opaque section 24 guard; calendar-sequence continuity validation remains open |
| 19(2) | For listed State/executive defendants sued in official capacity, or the State, time allowed must be at least 20 days after service unless court specially authorises shorter period | Rule19StateNoticeCompliant and courtAuthorisesShorterStatePeriod; Rule19StateDefendantKind/Rule19StateDefendantClassification enumerate each listed office and State, with official-capacity requirement for offices; Rule19StateNoticePeriodElapsedWithMediation and Rule19StateDefaultJudgmentTimingCompliant ensure the allowed State period (20 days or court-authorised shorter period) actually expires on the mediation-adjusted clock before default judgment timing is treated as satisfied | Implemented: numeric 20-court-day minimum with specially authorised shorter-period exception; the State/executive category remains a broad proposition and does not enumerate each listed office or official-capacity fact |
| 19(3)(a) | On delivery of notice, give full residential/business address, postal address, and where available fax; appoint service address within 25 km, not PO box/poste restante; e-mail where available; service valid except where court order/practice requires personal service | Rule19ServiceAddressCompliant; Rule19ServiceAddressEvidenceValid checks full/postal/registrar address facts and makes e-mail/fax provision conditional on availability | Partial: personal-service override is modelled; address facts remain propositions and 25 km is not computed; field-specific negative witnesses absent |
| 19(3)(b) | Defendant may elect subsequent service by another manner, and state preferred manner | Rule19AlternativeServiceCompliant | Implemented: alternative-service election and preferred manner are separate from written fax/e-mail consent |
| 19(3)(c) | At defendant's written request, plaintiff may give written consent to bilateral fax/e-mail exchange/service | Existing model has plaintiff written consent but no defendant written-request trigger | Implemented: defendant's written request is an explicit precondition to the written fax/e-mail consent branch |
| 19(3)(d) | If plaintiff refuses/fails consent, court may, on defendant's application, grant consent on just/appropriate terms including costs | Existing model has court-grant proposition but no refusal/failure, defendant application or terms fields | Implemented: refusal/failure, defendant application, judicial grant and just/appropriate terms are explicit; normative force is marked discretionary |
| 19(4) | Delivery of notice does not deem waiver of jurisdiction objection or procedural irregularity | Existing Rule19NoWaiverOfJurisdictionOrIrregularity | Implemented: delivery plus existence of a right to object implies that the right remains preserved; no actual objection need already have been filed |
| 19(5) | Late notice may be delivered after expiry but before default judgment; if plaintiff already lodged default-judgment application, plaintiff entitled to costs | Existing Rule19LateNoticeAndCosts; Rule19LateNoticeEventValid and Rule19LateNoticeCostsEntitled enforce expiry-before-late-delivery, no delivery after default judgment, and costs only after an already-lodged default application | Partial: late notice before default judgment and costs after an already-lodged default application are represented; before/after boundary fixtures remain open |

## Rule 41A mediation suspension applied to Rule 19 notice clocks

Rule 41A(4)(c) and (5)(b) suspend prescribed time limits for delivery of pleadings and notices for the relevant party/parties from the signed joint minute to conclusion of mediation. Rule 19 notice of intention to defend is a notice. The Rule 19 record now carries:

- a date-linked calendar sequence for the notice interval;
- the same party-specific Rule41AMediationClockSuspension record used by the Rule 26 models;
- an ordinary 10-day compliance route that switches to the mediation-adjusted clock when the suspension applies;
- a State notice-period elapsed-days calculation and a separate default-judgment timing predicate, which requires the allowed period (20 days or a court-authorised shorter period) to have elapsed.

The suspension record requires a complete, valid list of fully suspended calendar dates. If the evidence list is incomplete or inconsistent, the deadline calculation returns no result. The source says suspension runs to the time of conclusion but does not prescribe an intra-day conversion convention; the model does not invent one.

Executable boundaries: ordinary notice 10/11 days; State minimum window 20/21 days; incomplete suspension date list returns no result. The 20-day State function is used to establish expiry of the minimum/authorised notice period before default-judgment timing, not to turn a late notice into an automatic nullity. Rule 19(5)'s late-notice-before-default-judgment and costs route remains separately modelled.

## Model defects and semantic cautions

1. Rule 19(1)'s ten-day clock now uses Rule 1 court days, excludes the service day, and separately excludes the inclusive 16 December–15 January vacation. Mediation-adjusted sequences must be non-empty, contain valid Gregorian dates whose month/day fields match, and advance by exactly one calendar day. Weekday correctness is now computed from the Gregorian ordinal rather than trusted as supplied evidence. The mediation date-set completeness assertion remains an explicit source/evidence input; no intra-day convention is inferred.
2. Rule 19(2)'s minimum period is represented as a numeric court-day allowance (at least 20), with the specially authorised shorter-period exception distinct. The category vocabulary explicitly lists all offices named in the supplied text; official-capacity classification is explicit.
3. The 19(3)(c) written consent is triggered by the defendant's written request. The 19(3)(d) court route additionally requires plaintiff refusal/failure, defendant application, judicial grant and just/appropriate terms. The power is explicitly discretionary.
4. The address and distance conditions are supplied propositions; do not claim that the model measures 25 km or validates addresses. The typed field-evidence model applies the 'where available' condition independently to e-mail and facsimile.
5. Rule 19(4) preserves the right to object; it does not require that an objection already have been filed.
6. Rule 19(5)'s costs entitlement is triggered only where the period has expired, late notice is delivered before default judgment, and the plaintiff had already lodged the default-judgment application. Do not convert it into costs on every late notice.


## 2 January 2027 — typed calendar, address, State-defendant and late-notice batch

The Rule 19 mediation-aware calendar now rejects empty, invalid, mismatched, skipped-date and duplicated-date sequences. The State-defendant model enumerates all six office categories named by Rule 19(2), plus the State; the six office categories are covered only in official capacity. The service-address evidence model separates availability from provision for e-mail and facsimile, while retaining the 25 km/non-PO-box conditions as explicit evidence facts rather than pretending to compute physical geography. The late-notice event model requires expiry and delivery before default judgment; costs are triggered only if the plaintiff's default-judgment application was already lodged.

New declarations: 11. Provenance total: 4,946 declarations across eight modules. Code commit `4ba0ee3bb2b5ff0ae876e17ce91674362008d9c6`; proof repair commit `29df779aefbfb46a5c5d2055742b9e79166d4611`; provenance repair commit `5dbf6635b2fe91c66bd3d02bfa2cb7cbd6b24b88`; exact line-map refresh `2673271ea839ec7274b49b616150b97cbbfd0236`. The first Lean attempt (#1714) exposed missing simp unfolding for the new calendar guard and two malformed list fixtures; those are corrected in the subsequent code commit. Final Lean and Pages acceptance remain pending.

## Required acceptance evidence

- [x] Executable 10-court-day ordinary notice calculation from service, excluding trigger day and all days 16 December through 15 January inclusive; exact 10/11 court-day boundary examples pass.
- [x] Add continuous-date/calendar-validity checks for mediated Rule19 notice intervals, including rejection of skipped/duplicate dates; vacation-crossing fixtures across December/January remain open.
- [x] Compose Rule 41A party-specific suspension with Rule 19 ordinary 10-day and State 20-day notice clocks; 10/11 and 20/21 boundaries pass in the model, and incomplete date evidence is rejected.
- [x] Numeric 20-court-day minimum State period; shorter period is separately permitted only when court authorises it.
- [x] Section 24 remains an explicit opaque exception guard.
- [x] Refine State/executive defendant category into listed offices and official-capacity/State cases.
- [x] Separate alternative-service election, written request, refusal/failure, court application, court grant and just/appropriate terms; classify court power as discretionary.
- [x] Model personal-service override and right-to-object preservation.
- [x] Add field-level service-address evidence and available-only fax/e-mail conditions; 25 km remains a supplied measurement fact, not a computed distance.
- [ ] Defendant written request before plaintiff's written consent; refusal/failure before defendant's court application; judicial grant and just/appropriate terms remain discretionary.
- [x] Model non-waiver as preservation of an existing right to object when notice to defend is delivered.
- [x] Add separate typed jurisdiction and irregularity/impropriety preservation evidence; positive/negative tests verify that each existing right is preserved independently. Legacy no-notice/no-right implications remain represented by the original guarded predicate.
- [x] Add late-notice event validation: expiry required, default judgment must not already have been granted, and costs require a prior default application.
- [ ] Refresh provenance/count guard; run integrated Lean, unfinished-proof/axiom and Pages/source/browser checks for the concurrent Rule 19 validation batch.
- [ ] Independent source/version review against the repository's permitted transcription and printed amendment annotations.

**Validation:** integrated Lean build and unfinished-proof/axiom guard passed in [run #52622741075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622741075). The 3,652-declaration provenance/source consistency and Playwright browser acceptance checks passed in [run #52622937311](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622937311).

**Source-proof disposition:** transcription and inline amendment annotations reviewed. Original Gazette page-image proof and complete historical/current version chain are not established by this audit. Rule 19 remains **Partial**.


## Rule 41A suspension in Rule 19 notice compliance — 2 January 2027

The Rule19NoticeToDefend record now carries a mediation-adjusted calendar sequence and party-specific Rule41AMediationClockSuspension. Rule19OrdinaryNoticeCompliant uses the adjusted 10-day clock when suspension applies. Rule19StateDefaultJudgmentTimingCompliant requires the actual mediation-adjusted elapsed period to reach the allowed State notice period (20 days or a court-authorised shorter period) before default-judgment timing is satisfied. Regressions cover ordinary 10/11 days, State 20/21 days, court-authorised shorter State periods, and incomplete suspension-date evidence. Code commit 6760218b081aac867dfcbc5ddfdc6c39ef0204ed; provenance commit b08e1acb3e66bf0ab18997bf1b1f99b042a294c5. Lean #1713 and Pages validation are pending.


## Rule 19 validation expansion — 2 January 2027

A concurrent Rule 19 implementation increment added: consecutive/valid Gregorian date-sequence validation for mediated notice calendars; explicit State defendant kinds (Minister, Deputy Minister, Premier, MEC, State officer, State servant and State) with official-capacity gating except for the State; field-level address evidence with conditional e-mail/fax availability; and late-notice event/cost validators. These close several previously open acceptance items. Code commit 4ba0ee3bb2b5ff0ae876e17ce91674362008d9c6; provenance refresh d81564d70346c6c0e216075d05ce2114dd2761b9. Lean #1714 and Pages provenance/browser validation are pending.
