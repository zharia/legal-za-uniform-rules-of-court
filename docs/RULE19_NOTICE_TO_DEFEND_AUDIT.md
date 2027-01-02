# Rule 19 — Notice of intention to defend: clause-by-clause formalisation and source-proof audit

**Status:** Implementation coverage is expanded; final acceptance is pending. All five numbered subrules and the four paragraphs in Rule 19(3) have an explicit model disposition. The current batch adds date/weekday validation, all named State-defendant categories, typed address evidence, separate objection preservation and late-notice/cost gates. It does not close M2: independent source/version proof, final Lean/Pages acceptance and review remain open.

**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 19, lines 1721–1783; Rule 1, lines 310–357; Rule 41A, lines 3690–3815, limited to subrules (4)(c), (5)(b), (7)(b) and (8)(a) for the suspension of notice time limits. Only amendment annotations printed in the supplied transcription are admitted. No other legal authority is admitted.

## Source boundary

- Rule 19(1)'s reference to section 24 of the Act remains an opaque cross-reference; the Act's contents are not imported.
- Rule 1 supplies the court-day definition and unqualified day-computation convention.
- The 16 December–15 January exclusion is stated directly in Rule 19(1).
- Rule 41A is used only for its expressly relevant suspension of pleading/notice time limits.
- The 25 km address condition is represented as a supplied fact. No geospatial calculation or external address data is introduced.

## Clause register

| Provision | Source requirement | Canonical model | Implementation disposition |
|---|---|---|---|
| 19(1) | Defendant receives 10 days after summons service to deliver notice personally or through an attorney; service day excluded; 16 December–15 January inclusive excluded; section 24 exception retained | `Rule19OrdinaryNoticeCompliant`, `Rule19OrdinaryNoticeWithinTenDaysWithMediation`, `countRule19NoticeDaysWithMediation`, `Rule19MediatedCalendarSequenceValid` | Ten-court-day clock and vacation exclusion are executable. Mediation-adjusted route is party-specific. Calendar inputs must be non-empty, valid Gregorian dates, match month/day, use the weekday derived from the Gregorian ordinal (1 January 0001 = Monday), and advance by exactly one day. |
| 19(2) | State, Minister, Deputy Minister, Premier, MEC, State officer or State servant sued in official capacity receives at least 20 days after service unless the court authorises a shorter period | `Rule19StateDefendantKind`, `Rule19StateDefendantClassification`, `Rule19StateDefendantCovered`, `Rule19StateNoticeCompliant`, `Rule19StateDefaultJudgmentTimingCompliant` | All seven categories are represented. The six office-holder categories require official capacity; the State is covered directly. The minimum/authorised-shorter-period gate and actual mediation-adjusted elapsed-period gate are separate. |
| 19(3)(a) | Full residential/business and postal addresses; where available fax/e-mail; registrar service address within 25 km and not PO box/poste restante; personal service where required by court order/practice | `Rule19ServiceAddressCompliant`, `Rule19ServiceAddressEvidence`, `Rule19ServiceAddressEvidenceValid` | Typed evidence separates availability from provision for e-mail and fax. Full/postal/registrar/distance/non-PO-box conditions are explicit. Distance and address validity remain supplied evidence, not computed facts. |
| 19(3)(b) | Defendant may elect subsequent service by another manner and specify the preferred manner | `Rule19AlternativeServiceCompliant` | Election and preferred method are distinct conditions. |
| 19(3)(c) | On defendant's written request, plaintiff may give written consent to bilateral e-mail/fax exchange or service | `Rule19ElectronicConsentApplicationValid` | Defendant's written request and plaintiff's written consent are explicit. |
| 19(3)(d) | On refusal/failure to consent, defendant may apply; court may grant consent on just/appropriate terms, including costs | `Rule19ElectronicConsentApplicationValid` | Refusal/failure, defendant application, court grant and just/appropriate terms are separate gates; court power is treated as discretionary. |
| 19(4) | Delivery of notice does not waive jurisdictional or procedural-irregularity rights | `Rule19NoWaiverOfJurisdictionOrIrregularity`, `Rule19ObjectionPreservationEvidence`, `Rule19ObjectionPreservationValid` | Jurisdiction and irregularity/impropriety rights are represented separately. Each existing right must remain preserved; no actual objection need already have been filed. |
| 19(5) | Late notice may be delivered after expiry but before default judgment; where plaintiff has already lodged a default-judgment application, plaintiff is entitled to costs | `Rule19LateNoticeEvent`, `Rule19LateNoticeEventValid`, `Rule19LateNoticeCostsEntitled`, `Rule19LateNoticeAndCosts` | Typed event gates require expiry and delivery before default judgment. Costs follow only where the plaintiff's application was already lodged. |

## Rule 41A mediation suspension

Rule 41A(4)(c) and (5)(b) suspend the relevant party's prescribed time limits for pleadings and notices from the signed joint minute to conclusion of mediation. The Rule 19 record carries the same party-specific `Rule41AMediationClockSuspension` used by the Rule 26 models. The suspension record includes the joint-minute date, mediation-completion date, the explicit list of fully suspended dates and a completeness assertion. The date-only model deliberately does not invent an intra-day convention where mediation concludes part-way through a day.

The Rule 19 elapsed-day count rejects the mediation-adjusted route when the suspension record is invalid or the calendar sequence is invalid. State default-judgment timing requires the authorised notice period to have elapsed on that adjusted clock.

## Adversarial and boundary evidence added

The current Lean source contains witnesses for:

- Calendar sequence: valid sequence, skipped date, duplicated date, invalid 29 February 2027, weekday mismatch, and 31 December 2026–2 January 2027 rollover.
- Vacation boundary: 15/16 January and 15/16 December.
- State categories: Minister, Deputy Minister, Premier, MEC, State officer, State servant and State; official-capacity positives and personal-capacity negatives.
- Service address: unavailable e-mail/fax accepted; available e-mail/fax omitted rejected; over-25-km and PO-box/poste-restante facts rejected.
- Late notice: valid after expiry/before judgment; invalid after judgment or before expiry; costs with a prior default application and no costs without it.
- Objection preservation: jurisdiction and irregularity rights independently preserved, including the branch where one right does not exist.
- Mediation-adjusted notice periods: ordinary 10-day 17/18-calendar-day boundary; State 20-day 30/31-calendar-day boundary (19/20 counted court days after the three-day suspension); authorised shorter 10-day State period reached at 10 counted court days; incomplete suspended-date set rejected.

The integrated `Rule19IntegratedNotice` predicate links the typed State classification, service-address evidence, late-notice event and objection-preservation evidence back to the core Rule 19 propositions. It rejects contradictory duplicate evidence rather than silently accepting either representation.

## Remaining closure work

1. Final Lean build and unfinished-proof/axiom guard for the latest Rule 19/20/22 code.
2. Final provenance-count, legal-source consistency, Pages build and browser acceptance for the latest documentation and line map.
3. Source/version audit of Rule 19 and its inline amendment annotations, restricted to the materials already included in the repository's Uniform Rules source documentation.
4. Independent clause-by-clause review and cross-rule service integration. The 25 km and non-PO-box/address facts remain supplied evidence; this model does not geocode or parse actual addresses.
5. Confirm that the shared Gregorian weekday epoch and statutory holiday inputs are evidenced by the repository's directly indexed source documentation. Do not import an external holiday calendar.
6. Preserve section 24 as opaque unless its text is directly included in the permitted source documentation.

## Current quantitative disposition

| Measure | Completed | Total | Result |
|---|---:|---:|---:|
| Rule 19 numbered subrules modelled | 5 | 5 | 100% implementation coverage |
| Rule 19(3) lettered paragraphs modelled | 4 | 4 | 100% implementation coverage |
| Named State-defendant categories represented | 7 | 7 | 100% category coverage |
| Rule 19 fully accepted against M2 exit gate | 0 | 1 | 0% milestone acceptance |

The first three rows measure representation only. They do not override the final validation, source/version and independent-review gates. M2 remains 0/23 Rule identifiers fully accepted.

## 2 January 2027 — implementation and validation ledger

The Rule 19 implementation batch adds 26 declarations across calendar validation, State classification, typed address evidence, late-notice timing/costs, integrated evidence coherence, objection preservation, weekday derivation and State notice expiry. The live provenance inventory is exactly 4,990 declaration occurrences across eight Lean modules (4,988 unique keys); the Rule 19 group has 58 declarations with one canonical State-timing definition. The State timing predicate remains proposition-valued because the notice record intentionally carries proposition-valued legal facts. Its elapsed-day subcalculation is represented as `Option Bool`, so incomplete/invalid calendar evidence yields `none` rather than an inferred result.

Lean #1732–#1740 exposed, in sequence, the invalid Bool encoding of proposition-valued facts, unreduced finite Gregorian calendar guards, and a mismatch between the Option result and Prop witness. The final repair factors finite calendar/suspension and State elapsed results into kernel-checked witnesses, then proves the State timing implications directly. Code commit `1b7428f0a8911787cba379b47db21058486d0a6b` passed the full eight-module build and unfinished-proof/axiom guard in Lean #1741. The suite proves the 20-court-day State period at 20 counted days, rejects it at 19, and accepts a court-authorised 10-day period at 10 counted days. Pages #3345 passed the earlier 4,960-declaration inventory; #3346 passed the Rule 19 line map; #3347 validated the corrected boundary wording. The current 4,979-declaration inventory passed Pages #3389. Source/version proof and independent practitioner review remain open.
