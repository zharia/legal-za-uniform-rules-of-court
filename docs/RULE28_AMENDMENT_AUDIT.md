# Rule 28 — Amendment of pleadings and documents: clause-by-clause source-proof audit

**Status:** Partial — objection validity and expiry, deemed consent, unopposed amendment effect, court-authorised timing, page delivery, consequential adjustment, Rule 23/30 routes, costs liability and general leave are represented. Sworn-statement leave and deadline boundaries have explicit models/tests. The Rule 26 seasonal overlay for amendment-page delivery remains unresolved pending cross-rule review.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 28, lines 2006–2049, Rule 1, lines 310–357, and Rule 26, lines 1970–1983 solely for the unresolved seasonal-period interaction; only amendment annotations printed in the supplied transcription are admitted. No other legal authority is admitted.

## Source boundary

The source transcription records Rule 28 amendment history: GNR 235 (G. 1375, effective 18 February 1966), GNR 2164 (G. 10958, effective 2 October 1987), GNR 2642 (G. 11045, effective 31 December 1987), GNR 2410 (G. 13558, effective 1 November 1991), and substitution by GNR 181 (G. 15464, effective 1 March 1994). Only these inline annotations are used. References to Rules 23 and 30 are internal cross-references; their contents are not imported here.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 28(1) | Notice all parties and furnish particulars before amending a pleading/document filed in proceedings; notice route excludes sworn statements | `Rule28NoticeCompliant` | Requires non-sworn document, filed-in-proceedings status, all-party notice and particulars. Sworn-statement amendment is handled through leave. |
| 28(2) | Notice states written objection must be delivered within 10 days or amendment will be effected | `Rule28NoticeCompliant`, `rule28ObjectionExpiry` | Notice content and executable 10-day expiry are explicit. |
| 28(3) | Objection must state grounds clearly and concisely | `Rule28ValidObjectionDelivered`, `Rule28ObjectionCompliant` | Clear/concise grounds are part of a valid objection. |
| 28(4) | If compliant objection is delivered within period, party wishing to amend may lodge leave application within 10 days | `Rule28ObjectionCompliant` | Requires objection validity, party wish, lodged application and computed 10-day application window. |
| 28(5) | If no objection is delivered as contemplated, consent deemed; amendment may be effected within 10 days after objection period expiry | `Rule28NoObjectionAsContemplated`, `Rule28ConsentDeemed`, `Rule28UnopposedAmendmentPermitted` | No objection, late objection or defective objection are distinguished; objection expiry and the subsequent 10-day amendment window are computed from the notice date. |
| 28(6) | Court-authorised amendment effected within 10 days after authorisation unless court directs otherwise | `Rule28CourtAuthorisedAmendmentCompliant` | Computed timing and court-directed alternative are explicit. |
| 28(7) | Unless court otherwise directs, deliver each relevant amended page | `Rule28AmendedPagesDeliveryCompliant` | Applies to any amendment actually effected; all relevant pages or court-directed alternative required. |
| 28(8) | Affected party may make consequential adjustments within 15 days or court-determined period and may take Rule 23/30 steps | `Rule28ConsequentialAdjustmentCompliant`, `Rule28Rule23AndRule30RoutesPreserved` | Adjustment deadline and cross-reference routes are represented. |
| 28(9) | Notifying party liable for costs occasioned unless court otherwise directs | `Rule28CostsLiabilityCompliant` | Default liability and court-directed costs terms are distinct. |
| 28(10) | Court may at any stage before judgment grant leave on terms it deems fit | `Rule28GeneralLeaveCompliant`, `Rule28SwornStatementAmendmentCompliant` | General leave is discretionary, pre-judgment and subject to court terms; sworn-statement amendment requires this leave. |

## Executable evidence

- Written objection: tenth court day after notice is accepted; eleventh is rejected.
- Deemed-consent assessment: objection period has not expired on the tenth day and has expired on the following day.
- Unopposed amendment: effect within 10 court days after objection-period expiry is accepted; the next day is rejected.
- Leave application after objection and court-authorised amendment have separate 10-day clocks.
- Consequential adjustment is limited to 15 court days unless the court determines another period.
- Page delivery, costs override and Rule 23/30 route theorems are explicit.

## Semantic cautions and remaining closure work

1. A written objection is “as contemplated” only if delivered within the 10-day period and its grounds are clear and concise. A late or defective objection does not block deemed consent once the objection period has expired.
2. Rule 28(1) excludes sworn statements from the notice route. Rule 28(10) permits court leave for any pleading or document before judgment; the model requires such leave if a sworn-statement amendment is effected.
3. The date helper uses Rule 1 court-day computation. The source's Rule 26 seasonal exclusion applies to time allowed for delivery of pleadings; whether Rule 28(5)–(7) amendment-effect/page-delivery periods are such pleading-delivery periods remains an explicit open interpretive issue. The model does not silently pause those periods.
4. Rule 28(8)'s Rule 23/30 steps remain opaque internal cross-references; this model records their availability, not their full procedure.
5. The rule's amendment annotations are transcribed, but original Gazette page-image proof and a complete historical text chain remain unestablished.

## Acceptance evidence still required

- [x] Add negative witnesses for the sworn-statement notice route, defective objection grounds, late court-authorised effect, missing amended pages, late consequential adjustment, missing Rule 23/30 cross-reference availability, default costs and post-judgment general leave. Non-filed documents, missing notice/particulars, missing leave application and costs-override non-compliance remain to be added.
- [x] Add positive objection-compliance and negative defective-grounds witnesses; existing date fixtures test the objection expiry boundary. An explicit proposition-level test of timely valid objection against deemed consent and late/defective objection after expiry remains open.
- [ ] Resolve Rule 26 seasonal-exclusion interaction for Rule 28(5)–(7) only from the Rule 26 and Rule 28 texts in the repository source documentation; do not infer a blanket pause.
- [ ] Add cross-year, month-end, leap-year, public-holiday and invalid-date fixtures for 10/15-day periods.
- [ ] Verify shared holiday inputs only against source material directly indexed in the repository source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks; record exact successful runs.

**Source-proof disposition:** Rule 28, Rule 1 and Rule 26 transcriptions and the inline amendment annotations have been reviewed. Rule 28 remains **Partial** pending the listed adversarial, seasonal-scope and source/version proof.


## Integrated Rule 27–29 regression batch — 31 December 2026

Added a named Rule 28 amendment fixture with positive witnesses for notice, timely objection and leave application, court-authorised amendment, amended-page delivery, consequential adjustment, Rule 23/30 route preservation, default costs and general leave. Negative witnesses cover sworn-statement notice, defective grounds, late court-authorised amendment, missing pages, late consequential adjustment, missing Rule 30 step, unpaid default costs and post-judgment leave. The suite also adds Rule 27 positive route witnesses for ordinary extension, post-expiry recall, condonation and rule-nisi revival, and Rule 26/29 clock boundaries. Implementation commits: `351e81e5ce28dccb89f55ed8f0c255bd92e79820` and `3083a13fdcf025b4fd00cc03af5397de8d1e358f`; integrated Lean validation pending.


**Latest implementation validation:** the integrated Rule 27–29 suite, including the corrected Rule 28 consequential-adjustment boundary, passed the full Lean build and unfinished-proof/axiom guard in [run #52981372798](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52981372798) for `d485dd2ad8842d1567b92ef80318e40997d35b69`. Provenance now includes 4,128 declarations in commit `29145b69fa2609e8eb70b3337f4db4ce7cf1d0ec`; fresh Pages/source/browser validation is pending.


## Rule 28 calendar boundary expansion — 2 January 2027

Added month-end pairs for the four 10-court-day periods and the 15-court-day consequential-adjustment period; cross-year pairs for the 10- and 15-day clocks; leap-day-crossing pairs for both; and public-holiday crossing pairs spanning Human Rights Day, Good Friday and Family Day. Added invalid-date witnesses for all five expiry functions, not merely the objection clock. The tests use the existing shared Rule 1 court-day resolver and do not import Rule 26's seasonal exclusion. The Rule 26/Rule 28 classification remains open as stated above; these tests establish only the Rule 1 court-day calculation. Provenance remains 4,965 declarations.
