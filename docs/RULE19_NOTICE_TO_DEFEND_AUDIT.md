# Rule 19 — Notice of intention to defend: clause-by-clause formalisation and source-proof audit

**Status:** Partial — the ordinary deadline, seasonal exclusion, State minimum, consent gateways, personal-service override and non-waiver are now represented; address-distance, official-capacity classification, field-level negatives and source/version proof remain open.  
**Permitted sources:** Uniform-Rules-of-Court.md, Rule 19, lines 1721–1783, and Rule 1, lines 310–357, including only the amendment annotations printed in the source transcription. No other legal authority is admitted.

## Source boundary

Rule 19(1)'s express reference to section 24 of the Act is retained as an opaque cross-reference; the Act's contents are not imported. Rule 1 supplies the court-day definition and unqualified day-computation convention. The Rule 19(1) seasonal exclusion is stated directly in Rule 19 itself. The amendment history is limited to annotations printed beside the Rule in the repository source.

## Clause register

| Provision | Source requirement | Existing formalisation | Closure assessment |
|---|---|---|---|
| 19(1) | Defendant in every civil action gets 10 days after summons service to deliver notice personally or through attorney; exclude 16 December–15 January inclusive; subject to opaque section 24 cross-reference | Rule19CalendarDay, Rule19VacationDay, countRule19NoticeDays and Rule19OrdinaryNoticeWithinTenDays compute the 10-court-day interval from service through delivery, excluding service day and inclusive 16 December–15 January vacation; section 24 remains opaque | Implemented: 10-court-day count, seasonal exclusion, delivery by defendant/attorney and opaque section 24 guard; calendar-sequence continuity validation remains open |
| 19(2) | For listed State/executive defendants sued in official capacity, or the State, time allowed must be at least 20 days after service unless court specially authorises shorter period | Rule19StateNoticeCompliant and courtAuthorisesShorterStatePeriod | Implemented: numeric 20-court-day minimum with specially authorised shorter-period exception; the State/executive category remains a broad proposition and does not enumerate each listed office or official-capacity fact |
| 19(3)(a) | On delivery of notice, give full residential/business address, postal address, and where available fax; appoint service address within 25 km, not PO box/poste restante; e-mail where available; service valid except where court order/practice requires personal service | Rule19ServiceAddressCompliant | Partial: personal-service override is modelled; address facts remain propositions and 25 km is not computed; field-specific negative witnesses absent |
| 19(3)(b) | Defendant may elect subsequent service by another manner, and state preferred manner | Rule19AlternativeServiceCompliant | Implemented: alternative-service election and preferred manner are separate from written fax/e-mail consent |
| 19(3)(c) | At defendant's written request, plaintiff may give written consent to bilateral fax/e-mail exchange/service | Existing model has plaintiff written consent but no defendant written-request trigger | Implemented: defendant's written request is an explicit precondition to the written fax/e-mail consent branch |
| 19(3)(d) | If plaintiff refuses/fails consent, court may, on defendant's application, grant consent on just/appropriate terms including costs | Existing model has court-grant proposition but no refusal/failure, defendant application or terms fields | Implemented: refusal/failure, defendant application, judicial grant and just/appropriate terms are explicit; normative force is marked discretionary |
| 19(4) | Delivery of notice does not deem waiver of jurisdiction objection or procedural irregularity | Existing Rule19NoWaiverOfJurisdictionOrIrregularity | Implemented: delivery plus existence of a right to object implies that the right remains preserved; no actual objection need already have been filed |
| 19(5) | Late notice may be delivered after expiry but before default judgment; if plaintiff already lodged default-judgment application, plaintiff entitled to costs | Existing Rule19LateNoticeAndCosts | Partial: late notice before default judgment and costs after an already-lodged default application are represented; before/after boundary fixtures remain open |

## Model defects and semantic cautions

1. Rule 19(1)'s ten-day clock now uses Rule 1 court days, excludes the service day, and separately excludes the inclusive 16 December–15 January vacation. The input is an ordered calendar-day sequence; continuity/date validity across months and years is not independently verified.
2. Rule 19(2)'s minimum period is represented as a numeric court-day allowance (at least 20), with the specially authorised shorter-period exception distinct.
3. The 19(3)(c) written consent is triggered by the defendant's written request. The 19(3)(d) court route additionally requires plaintiff refusal/failure, defendant application, judicial grant and just/appropriate terms. The power is explicitly discretionary.
4. The address and distance conditions are supplied propositions; do not claim that the model measures 25 km or validates addresses.
5. Rule 19(4) preserves the right to object; it does not require that an objection already have been filed.
6. Rule 19(5)'s costs entitlement is triggered only where late notice is delivered before default judgment and after the plaintiff has lodged the default-judgment application. Do not convert it into costs on every late notice.

## Required acceptance evidence

- [x] Executable 10-court-day ordinary notice calculation from service, excluding trigger day and all days 16 December through 15 January inclusive; exact 10/11 court-day boundary examples pass.
- [ ] Add a continuous-date/calendar-validity predicate and vacation-crossing fixtures across December/January.
- [x] Numeric 20-court-day minimum State period; shorter period is separately permitted only when court authorises it.
- [x] Section 24 remains an explicit opaque exception guard.
- [ ] Refine State/executive defendant category into listed offices and official-capacity/State cases.
- [x] Separate alternative-service election, written request, refusal/failure, court application, court grant and just/appropriate terms; classify court power as discretionary.
- [x] Model personal-service override and right-to-object preservation.
- [ ] Field-specific service-address/contact negatives; preserve available-only fax/e-mail conditions.
- [ ] Defendant written request before plaintiff's written consent; refusal/failure before defendant's court application; judicial grant and just/appropriate terms remain discretionary.
- [x] Model non-waiver as preservation of an existing right to object when notice to defend is delivered.
- [ ] Add negative fixtures for no notice, no right to object and separate jurisdiction/irregularity rights.
- [ ] Late-notice tests before/after default application and before/after default judgment; costs only on the source-defined trigger.
- [ ] Refresh provenance/count guard; run integrated Lean, unfinished-proof/axiom and Pages/source/browser checks.
- [ ] Independent source/version review against the repository's permitted transcription and printed amendment annotations.

**Validation:** integrated Lean build and unfinished-proof/axiom guard passed in [run #52622741075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622741075). The 3,652-declaration provenance/source consistency and Playwright browser acceptance checks passed in [run #52622937311](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622937311).

**Source-proof disposition:** transcription and inline amendment annotations reviewed. Original Gazette page-image proof and complete historical/current version chain are not established by this audit. Rule 19 remains **Partial**.
