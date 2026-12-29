# Rule 19 — Notice of intention to defend: clause-by-clause formalisation and source-proof audit

**Status:** Partial — a broad model exists; the written-consent/court-consent sequence, objection condition and exact ordinary deadline computation need refinement.  
**Permitted sources:** Uniform-Rules-of-Court.md, Rule 19, lines 1721–1783, and Rule 1, lines 310–357, including only the amendment annotations printed in the source transcription. No other legal authority is admitted.

## Source boundary

Rule 19(1)'s express reference to section 24 of the Act is retained as an opaque cross-reference; the Act's contents are not imported. Rule 1 supplies the court-day definition and unqualified day-computation convention. The Rule 19(1) seasonal exclusion is stated directly in Rule 19 itself. The amendment history is limited to annotations printed beside the Rule in the repository source.

## Clause register

| Provision | Source requirement | Existing formalisation | Closure assessment |
|---|---|---|---|
| 19(1) | Defendant in every civil action gets 10 days after summons service to deliver notice personally or through attorney; exclude 16 December–15 January inclusive; subject to opaque section 24 cross-reference | Rule19OrdinaryNoticeCompliant uses a supplied proposition ordinaryNoticeWithinTenDaysExcludingVacation | Material gap: 10-day court-day count and seasonal exclusion are not executable; actor/method and section 24 boundary are not represented explicitly |
| 19(2) | For listed State/executive defendants sued in official capacity, or the State, time allowed must be at least 20 days after service unless court specially authorises shorter period | Rule19StateNoticeCompliant and courtAuthorisesShorterStatePeriod | Partial: current stateNoticeAtLeastTwentyDays is a proposition, not a numeric court-day period; State/executive class is a broad boolean and official-capacity distinction is absent |
| 19(3)(a) | On delivery of notice, give full residential/business address, postal address, and where available fax; appoint service address within 25 km, not PO box/poste restante; e-mail where available; service valid except where court order/practice requires personal service | Rule19ServiceAddressCompliant | Partial: address facts are booleans and 25 km is not computed; personal-service override is not modelled; field-specific negative witnesses absent |
| 19(3)(b) | Defendant may elect subsequent service by another manner, and state preferred manner | Rule19AlternativeServiceCompliant | Partial: preference is represented but not cleanly separated from the fax/e-mail consent process |
| 19(3)(c) | At defendant's written request, plaintiff may give written consent to bilateral fax/e-mail exchange/service | Existing model has plaintiff written consent but no defendant written-request trigger | Gap: add written request as a precondition |
| 19(3)(d) | If plaintiff refuses/fails consent, court may, on defendant's application, grant consent on just/appropriate terms including costs | Existing model has court-grant proposition but no refusal/failure, defendant application or terms fields | Material gap: represent the full discretionary gateway and terms; do not imply automatic grant |
| 19(4) | Delivery of notice does not deem waiver of jurisdiction objection or procedural irregularity | Existing Rule19NoWaiverOfJurisdictionOrIrregularity | Partial: implication should be conditioned on an objection being raised; preserve both jurisdiction and irregularity |
| 19(5) | Late notice may be delivered after expiry but before default judgment; if plaintiff already lodged default-judgment application, plaintiff entitled to costs | Existing Rule19LateNoticeAndCosts | Partial: broad trigger and costs implication exist; add explicit expired-period and before/after-application witnesses |

## Model defects and semantic cautions

1. Rule 19(1)'s ten-day clock must use Rule 1 court days and separately exclude the inclusive vacation period. The current model merely accepts a supplied proposition; it does not prove a date calculation.
2. Rule 19(2)'s minimum period should be represented as a numeric court-day allowance (at least 20), with the specially authorised shorter-period exception distinct.
3. The 19(3)(c) written consent is triggered by the defendant's written request. The 19(3)(d) court route additionally requires plaintiff refusal/failure, defendant application, judicial grant and just/appropriate terms. The power is discretionary.
4. The address and distance conditions are supplied propositions; do not claim that the model measures 25 km or validates addresses.
5. Rule 19(4) preserves an objection; it does not create an objection where none is taken.
6. Rule 19(5)'s costs entitlement is triggered only where late notice is delivered before default judgment and after the plaintiff has lodged the default-judgment application. Do not convert it into costs on every late notice.

## Required acceptance evidence

- [ ] Executable 10-court-day ordinary notice calculation from service, excluding trigger day and all days 16 December through 15 January inclusive; test vacation crossing and 10/11 court-day boundaries.
- [ ] Numeric 20-court-day minimum State period; reject 19 unless the court specially authorises shorter time.
- [ ] Explicit official-capacity/State-defendant category and the opaque section 24 exception.
- [ ] Field-specific service-address/contact negatives; preserve available-only fax/e-mail conditions and personal-service override.
- [ ] Defendant written request before plaintiff's written consent; refusal/failure before defendant's court application; judicial grant and just/appropriate terms remain discretionary.
- [ ] Non-waiver tests for jurisdiction and irregularity objections, with and without a notice to defend.
- [ ] Late-notice tests before/after default application and before/after default judgment; costs only on the source-defined trigger.
- [ ] Refresh provenance/count guard; run integrated Lean, unfinished-proof/axiom and Pages/source/browser checks.
- [ ] Independent source/version review against the repository's permitted transcription and printed amendment annotations.

**Source-proof disposition:** transcription and inline amendment annotations reviewed. Original Gazette page-image proof and complete historical/current version chain are not established by this audit. Rule 19 remains **Partial**.
