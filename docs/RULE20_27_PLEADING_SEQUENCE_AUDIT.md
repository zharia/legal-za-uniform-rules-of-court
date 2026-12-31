# Rules 20–27 — pleading sequence: rule-by-rule formalisation and source-proof audit

**Status:** Partial. Canonical models exist for all eight Rules in RuleSpecificModels.lean; Rule 20 and Rule 22 now use Rule 1 date-based court-day clocks, Rule 21 signature/remedy/cost routes are explicit, and Rule 26's five-day notice clock now integrates the seasonal exclusion. Remaining work is chiefly clause-specific negative evidence, date-engine integration for all other periods, and source/version proof.

**Permitted sources only:** Uniform-Rules-of-Court.md, Rules 20–27, lines 1784–2004, and Rule 1, lines 310–357. The Rules' own internal cross-references are retained as opaque unless their operative text is directly present in that same source documentation. No outside authority is admitted.

## Rule 20 — Declaration (source lines 1784–1800)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 20(1) | Debt/liquidated-demand, non-combined-summons and notice-received trigger; 15-court-day date computation from receipt using Rule 1; 15/16 court-day examples | Validate calendar continuity and every date edge (month/year transitions, holidays); add negative witnesses for each trigger and delivery omission |
| 20(2) | Nature of claim, legal conclusions and relief are separately required | Add independent omission witnesses; ensure legal conclusions are constrained by pleaded material facts rather than only a supplied proposition |
| 20(3) | Separate statement of distinct claims is conditional on several distinct claims founded on separate/distinct facts | Add positive/negative witnesses for zero, one and multiple distinct claims |

## Rule 21 — Further particulars (source lines 1801–1830)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 21(1)–(2) | Request permitted only after pleadings close, at least 20 court days before trial and where strictly necessary; reply within 10 court days; both periods are Gregorian/Rule 1 date-computed with 20/19 and 10/11 boundary fixtures | Add calendar-continuity and holiday/month/year transition fixtures; confirm date-trigger/receipt semantics independently |
| 21(3) | Request and reply signature routes distinguish joint advocate/attorney from sole qualifying right-of-appearance attorney; litigant-in-person exception; mutually exclusive routes | Add negative witnesses for missing/dual signatures and ensure the same party's representation route is consistent across request/reply |
| 21(4) | Failure/insufficient reply is the gateway to application; actual court order requires failure and application; court-order force is discretionary | Add separate witnesses for delivery order, dismissal and striking-out alternatives; prove no order absent application |
| 21(5) | Trial-cost review requires disallowance of costs for unnecessary request/reply; wasted-cost power is discretionary | Add witnesses distinguishing unnecessary request from unnecessary reply and each costs outcome |

## Rule 22 — Plea (source lines 1831–1867)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 22(1) | Trigger-specific 20-court-day date clock: declaration service for ordinary summons, notice delivery for combined summons; plea or exception required; strike-out application only accompanies exception | Add negative tests for missing trigger/response, and explicit plea-with-reconvention vs plea-without-reconvention and exception with/without strike-out fixtures |
| 22(2) | Material facts answered by admission, denial or confession-and-avoidance; unadmitted facts and extent identified; defence facts concise | Add one negative witness per missing answer/defence field and ensure qualification is not conflated with admission |
| 22(3) | Unanswered allegations deemed admitted; necessary explanation/qualification of denial represented | Add per-allegation rather than aggregate witness cases; distinguish stated “not admitted” from silence using the source's exact wording |
| 22(4) | Postponement of judgment on extinguishable portion where requested, unless court orders otherwise; discretionary judgment on non-extinguished part | Add witnesses for extinguishable/non-extinguishable portions, other defence, court override and no-request branch |
| 22(5) | Failure of a delivered plea to comply with Rule 22(2)–(3) is explicitly represented as an irregular step | Add negative witnesses for each failure and retain Rule 30 as an opaque internal cross-reference |

## Rule 23 — Exceptions and applications to strike out (source lines 1868–1910)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 23(1) chapeau | Exception ground, subsequent-pleading period and 15-day set-down represented | Add negative set-down boundary and verify the correct registrar/set-down event |
| 23(1)(a) | Notice within 10 days of receipt and 15-day opportunity to remove vagueness/embarrassment | Add date-computed 10/11 and 15/16 court-day tests |
| 23(1)(b) | Exception within 10 days after reply receipt or 15 days after reply due | Add date-computed alternatives and ensure correct branch selection |
| 23(2) | Scandalous/vexatious/irrelevant ground, notice, removal opportunity, set-down and prejudice gate | Add separate 10/11, 15/16 and 5/6-day tests; demonstrate prejudice is necessary and court grant remains discretionary |
| 23(3) | Grounds must be clear and concise | Add negative witness for unclear/incomplete grounds |
| 23(4) | No pleading over required after exception/strike-out application | Add witnesses for plea, replication and other pleading attempts after application |

## Rule 24 — Claim in reconvention (source lines 1911–1940)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 24(1) | Counterclaim with plea; later delivery by plaintiff agreement or court leave; Rules 18/20 material-fact dependency; separate document or headed portion | Add negative tests for each alternative delivery/form requirement and ensure no repetition of party names is not treated as mandatory |
| 24(2) | Entitlement, court leave, four joinder modes (jointly, severally, separately, alternatively), court-term compliance and discretionary leave are explicit | Add independent witnesses for each mode, missing entitlement/leave/terms, and alternative court-term outcomes |
| 24(3) | Corresponding additional title and continuing title through later pleadings | Add title mismatch and omitted-later-title witnesses; retain Rule 18(2) proviso as an internal cross-reference |
| 24(4) | Conditional counterclaim if claim/defence in convention fails | Add both failure triggers and non-trigger counterexamples |
| 24(5) | Failure to comply with an operative reconvention is explicitly represented as an irregular step | Add negative witnesses for each subrule and retain Rule 30 as an opaque internal cross-reference |

## Rule 25 — Replication and plea in reconvention (source lines 1941–1969)

- Initial replication and plea in reconvention are modelled within 15 days after plea service; Rule 22 compliance dependency is represented.
- Plaintiff-in-reconvention replication and further pleadings use 10-day periods.
- Mere joinder of issue/bare denial does not require replication; issue is deemed joined and pleadings closed; remaining allegations operate as denial.
- Customary pleading designation is represented.
- Outstanding: convert the 15/10-day facts to date-computed Rule 1 deadlines; add positive/negative boundary fixtures for each trigger, necessity and Rule 22 dependency.

## Rule 26 — Barring (source lines 1970–1983)

- Replication/subsequent pleadings are automatically barred when their deadline expires and they were not delivered in time.
- Other pleadings use a notice route; the five-court-day period is now computed from notice to assessment date using Rule 1 and the inclusive 16 December–15 January seasonal exclusion.
- An agreed further period is distinguished from its expiry; timely delivery within the notice/agreed period prevents barring.
- Outstanding: integrate the same seasonal calendar into every underlying pleading deadline (not merely the five-day notice); add 5/6-day, vacation-crossing, agreed-period-expiry and timely-delivery witnesses.

## Rule 27 — Extension, removal of bar, condonation and rule nisi revival (source lines 1984–2004)

- Extension/abridgement gateway requires no party agreement, application notice and good cause; late extension additionally requires application after original expiry.
- Court may recall/vary/cancel consequences of expiry only within the represented late-extension/grant gateway; the power is explicitly discretionary.
- Condonation is modelled as available on non-compliance plus good cause; an actual condonation order must satisfy that gateway and is discretionary.
- Rule nisi revival is modelled as discretionary after discharge for applicant's default; a direction that it need not be served again is permitted only if revived.
- Outstanding: add explicit negative/countermodel witnesses for every gateway, terms of order and independent legal review of the discretionary distinctions.

## Cross-rule and source-proof constraints

1. All references to Rules 1, 6, 18, 20, 22, 29 and 30 are internal cross-references. Do not import their contents from outside the repository's source documentation.
2. Rule 1 court-day calculations must be used wherever the Rules specify an unqualified number of days. Rule 26's inclusive 16 December–15 January exclusion applies to the time allowed for delivery of any pleading.
3. Rule 30 and any statute named only by cross-reference remain opaque unless their operative text is directly included in Uniform-Rules-of-Court.md.
4. Only amendment annotations printed in the source transcription are admitted. Primary Gazette page-image proof and complete historical/current version reconciliation remain open.

**Acceptance status:** Rules 20–27 remain **Partial**. The existing canonical models are materially developed but still require the outstanding date, negative-test and source-proof work above.


## Rule 26–29 integrated deadline and discretionary-relief batch — 31 December 2026

- Rule 26: added positive/negative five-court-day notice-bar boundaries, including the inclusive 16 December–15 January exclusion, alongside the existing Rule 25 ipso facto bridge.
- Rule 27: added positive fixtures for ordinary extension/abridgement, post-expiry recall of expiry consequences, condonation and rule-nisi revival/no-reservice; a negative witness prevents no-reservice direction absent revival. Existing negative gateway tests remain.
- Rule 28: added a reusable amendment fixture and positive/negative witnesses across notice, objection, leave, court-authorised timing, page delivery, consequential adjustment, Rule 23/30 steps, costs and general leave.
- Rule 29: added 10-court-day trial set-down notice boundary and conditionality witnesses, including registrar notification to all parties and the applicant's separate notice duty when the applicant applied for the trial date.
- Source scope: the batch is grounded in the Rule 26–29 transcription at lines 1970–2073; Rule 28's seasonal-pause question remains explicitly open. No external legal material was introduced.
- Implementation commits `351e81e5ce28dccb89f55ed8f0c255bd92e79820` and `3083a13fdcf025b4fd00cc03af5397de8d1e358f`; Lean and source/provenance validation pending.


**Rule 27 positive-path validation:** ordinary extension/abridgement, post-expiry extension with recall of expiry consequences, condonation and rule-nisi revival/no-reservice now have executable positive witnesses. The integrated build passed in [run #52981372798](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52981372798). The existing negative gateway witnesses remain. Rule 27 remains Partial pending exhaustive clause reconciliation and independent review of the discretionary distinctions.
