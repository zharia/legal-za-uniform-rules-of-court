# Rules 53 and 57A — integrated source-to-model reconciliation

**Status:** Partial; targeted regression tranche  
**Permitted source set:** the supplied `Uniform-Rules-of-Court.md` transcription and amendment instruments already directly included in the repository's Uniform Rules source documentation.  
**External dependency rule:** the text of the Criminal Procedure Act, the Prevention of Organised Crime Act and any other external enactment is not imported unless it is already directly included in that permitted source documentation.

## Rule 53 — reviews

### Current-version source boundary

The base Rule text is at `Uniform-Rules-of-Court.md:5255–5323`. The 30 January 2026 changes are documented in `docs/CURRENT_RULE_SOURCE_BASELINE.md` under “Rule 53 current-law overlay — GN R.6975/2025”; the source instrument is already listed in `AMENDMENT_REGISTER.md`. The current model must not revive the superseded former Rule 53(3) requirement for two registrar copies and one copy per other party.

### Clause-to-model coverage

| Source provision | Model / evidence | Remaining boundary |
|---|---|---|
| 53(1), saving clause, decision-maker classes and notice/show-cause route | `Rule53ReviewNoticeScope2026`, `ValidRule53ReviewNoticeScope2026`; separate 2026 current notice-service model | Full amendment history and all decision-maker-specific edge cases remain open. |
| 53(1)(b), 15-day record and reasons dispatch plus applicant notification | `Rule53CurrentRecordDispatchCompliant` and the current dispatch-date model | Calendar/court-day convention and source-version reconciliation remain open. |
| 53(2), identification and supporting affidavit | `ValidRule53ReviewProcedure2026` | Full fact-pattern/exception coverage remains open. |
| 53(3)(a), registrar record access | `Rule53CurrentRegistrarAccessCompliant`: e-Justice where operational and accessible; otherwise chosen email address; otherwise hard copy with prescribed charge paid | Channel availability and proof of actual access remain factual inputs. |
| 53(3)(b), applicant's necessary record portions | `Rule53CurrentApplicantRecordPortionsCompliant`: e-Justice when operational, otherwise email or hard-copy lodgement | Exact copying/certification details remain subject to source reconciliation. |
| 53(3)(c), transcription costs | `Rule53CurrentTranscriptionCostsCompliant`, conditioned on costs actually being incurred | No tariff or external cost rule is inferred. |
| 53(4), amendment/addition/variation | `ValidRule53ReviewProcedure2026`: record availability, no more than 10 days, notice and accompanying affidavit | Full exception and calendar-boundary proof remains open. |
| 53(5), opposition notice and answering affidavit | `ValidRule53ReviewProcedure2026`: 15-day notice, applicant recipient, 25 km physical address, conditional email/postal/fax details, and 30-day answering-affidavit window | Role-specific edge cases and all service interactions remain open. |
| 53(6)–(7), reply and set-down | Rule 6 reply/set-down predicates are imported by the Rule 53 model; reply is bounded at 10 days and set-down delegates to `ValidRule6SetDownProcedure2026` | Full Rule 6 cross-rule interaction proof remains open. |

### New Rule 53 regression batch

Thirteen positive/negative examples now cover the base procedure, the 10-day amendment boundary, 15-day opposition notice, mandatory address details where available, the 30-day answering-affidavit boundary, the 10-day reply boundary, further affidavits only with court permission, and Rule 6 set-down delegation. The pre-existing Rule 53 current record-access tests continue to cover the 2026 e-Justice/email/hard-copy routes, applicant return channels and transcription-cost conditions.

## Rule 57A — POCA curators

### Clause-to-model coverage

The source text is `Uniform-Rules-of-Court.md:5586–5647`; the supplied amendment annotation identifies GN R.5124 in GG 51056, effective 20 September 2024. The referenced POCA sections remain opaque propositions: the model does not import Act 121 of 1998 or derive statutory eligibility from it.

| Source provision | Model / evidence | Remaining boundary |
|---|---|---|
| 57A(1), appointment, variation/rescission, variation of terms and discharge applications; Rule 6 and First Schedule forms; appointment may be combined with preservation/restraint/realisation relief | `Rule57APOCAApplicationCompliant`; combination relief is optional | POCA statutory eligibility and First Schedule form completeness remain opaque/open. |
| 57A(2), interlocutory order | `Rule57AInterlocutoryApplicationCompliant`: Rule 6(11) notice is required only when an interlocutory order is needed | Rule 6(11) procedural detail remains delegated to the Rule 6 model. |
| 57A(3)(a)–(d), statutory provision, grounds/functions, affected person/property, curator particulars/powers/duties | `Rule57APOCAApplicationCompliant` | The statutory provision is an opaque identifier; no POCA interpretation is imported. |
| 57A(3)(e), discharge/variation/rescission particulars | New `applicationSeeksDischargeVariationOrRescission` gate; supporting particulars are required only when that relief is sought | A general application for appointment is not incorrectly burdened with unrelated discharge/variation particulars. |
| 57A(3)(f), draft order | `draftOrderAttached` is mandatory in the application predicate | Draft-order content and court-specific relief remain open. |
| 57A(4)–(5), confirmation/variation of curator powers and court's procedural powers | The structure records the court's confirmation/variation and service/joinder/evidence powers | Outcome modelling and full discretionary-order semantics remain open; these fields are not represented as mandatory application prerequisites. |

### New Rule 57A regression batch

Nine positive/negative examples cover the core application, optional combined preservation/restraint relief, identification of the governing POCA provision, the draft-order requirement, and the conditional Rule 6(11) interlocutory-notice gate. Two additional examples protect the Rule 57A(3)(e) correction: appointment-only applications may omit discharge/variation particulars, while an application that does seek such relief must particularise its grounds.

## Completion boundary

Neither Rule is marked Complete. The tests prove only that the stated predicates behave as encoded. The full clause/version/source proof, external-dependency disposition, remaining exceptions, cross-rule assurance and independent legal review remain outstanding.


## 1 January 2027 — Rule 53 actual-date sequence validation boundary

The Rule53 date timeline is included in the full eight-module build passed in run #1667 for code head 24df0e5465f58f1ff648b7d2feb5c02373339d6f. It connects record dispatch/availability, amendment, original/amended opposition notice, answering affidavit and reply to separate Rule1 triggers. Same-day receipt/service remains available where the source allows it; pre-trigger and late dates are rejected. Rule53 remains **Partial** pending role/channel and service/return permutations, year/holiday boundaries, GN R.3397/2023 page-image/version proof, Rule6 cross-rule assurance and independent review.


## Rule 53 current review calendar matrix — 2 January 2027

Added 20 positive calendar witnesses across all five current Rule 53 date functions: 15-court-day record dispatch, 10-court-day amendment, 15-court-day opposition notice, 30-court-day answering affidavit and 10-court-day reply affidavit. Each function is tested from month-end (28 January 2027), year rollover (17 December 2026), leap-year boundary (28 February 2028) and Easter/public-holiday sequence (17 March 2027). Six invalid-date witnesses reject 30 February 2027. This does not close the separate source/version, record-access, service, Rule 6 set-down, decision-maker or independent-review gaps. Code commit: `cab6a695c0f0e6bcfbaf6a4df7611e6eee694301`; integrated Lean validation pending.


## Rule 53 30-court-day resolver correction — 2 January 2027

The new year-rollover/Easter matrix exposed a bounded-search defect in the 30-court-day answering-affidavit resolver: its 45-calendar-day search horizon could be shorter than the calendar span required to count 30 court days when public holidays intervene. Increased the search horizon to 60 calendar days while retaining the legal period at 30 court days and the existing next-court-day adjustment. This is a computational search bound correction, not an alteration of the prescribed period. Code commit: `e241299248a7f720dd2f874f275924ee868fd076`; integrated Lean validation pending.
