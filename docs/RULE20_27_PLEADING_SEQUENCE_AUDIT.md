# Rules 20–27 — pleading sequence: rule-by-rule formalisation and source-proof audit

**Status:** Partial. Canonical models exist for all eight Rules in RuleSpecificModels.lean. The current integrated batch adds Rule 6(5)(c)-relative Rule 23 route selection, Rule 8(11)'s Rule 26 seasonal-deadline clock and court-ordered Rule 8 plea bar bridge, Rule 21 legacy/canonical consolidation and application/costs countermodels, and Rule 20 separate-claim positive witnesses. Rule 20/22/23-exception/25 pleading-delivery clocks use the Rule 26 seasonal exclusion; Rule 21's request/reply periods do not. The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. Remaining work includes the exhaustive Rule 26 universe of pleading deadlines, remaining adversarial branches, complete source/version reconciliation and wider M2 cross-rule closure.

**Permitted sources only:** Uniform-Rules-of-Court.md, Rules 20–27, lines 1784–2004, and Rule 1, lines 310–357. The Rules' own internal cross-references are retained as opaque unless their operative text is directly present in that same source documentation. No outside authority is admitted.

## Rule 20 — Declaration (source lines 1784–1800)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 20(1) | Debt/liquidated-demand, non-combined-summons and notice-received trigger; 15-court-day date computation from receipt using Rule 1 and Rule 26's pleading-only seasonal exclusion; 15/16 boundaries plus 2026–27 year-end and 2028 leap-year pairs | Remaining: complete Rule 1 delivery-event/source mapping, full holiday-source proof, further invalid-date and broader month/year countermodels |
| 20(2) | Nature of claim, legal conclusions and relief are separately required; independent omission witnesses reject each missing field | The relationship between supplied legal-conclusion facts and pleaded material facts is not yet derived; keep this dependency explicit rather than inferring it |
| 20(3) | Separate statement of distinct claims is conditional on several distinct claims founded on separate/distinct facts; positive and negative witnesses now accept correctly separated multiple claims, reject unseparated distinct claims, and show the field is immaterial when the trigger is absent | Further fact-pattern granularity and source/version proof remain open |

## Rule 21 — Further particulars (source lines 1801–1830)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 21(1)–(2) | Request permitted only after pleadings close, at least 20 court days before trial and where strictly necessary; reply within 10 court days; Gregorian/Rule 1 date calculations now include 20/19 and 10/11 boundaries, month-end, cross-year, leap-year, invalid-date and 2027 holiday fixtures; Rule 26 seasonal exclusion is correctly not applied | Independent review of request-date inclusion/receipt semantics, full calendar-source proof and Gazette/version proof remain open |
| 21(3) | Request and reply signature routes distinguish joint advocate/attorney from sole qualifying right-of-appearance attorney; litigant-in-person exception; mutually exclusive routes | Positive and negative witnesses cover personal litigants, both permitted represented-party routes, missing/dual route failures; independent party-identity/representation consistency and the opaque statutory qualification remain open |
| 21(4) | Failure/insufficient reply is the gateway to application; actual court order requires failure and application; the three remedies are typed and discretionary | Positive witnesses cover delivery, dismissal and striking out; negative witnesses reject absent failure or absent applicant application |
| 21(5) | Trial-cost review requires disallowance of costs for unnecessary request/reply; wasted-cost power is discretionary | Separate request/reply disallowance witnesses and wasted-cost payer/basis witnesses now cover both parties and attorney-and-client/other bases; absent basis is rejected |

## Rule 22 — Plea (source lines 1831–1867)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 22(1) | Trigger-specific 20-court-day date clock: declaration service for ordinary summons, notice delivery for combined summons; plea or exception required; strike-out application only accompanies exception | Add negative tests for missing trigger/response, and explicit plea-with-reconvention vs plea-without-reconvention and exception with/without strike-out fixtures |
| 22(2) | Plea-content predicate now treats material-fact response as either admission/denial/confession-and-avoidance or identification of facts not admitted; extent is required only where facts are not admitted; defendant's material facts must be clear/concise; a necessary explanation/qualification is conditional | Add per-allegation adversarial witnesses for each permitted disposition and ensure the audit's disposition ledger is not misread as a duty to answer an allegation whose omission has the Rule 22(3) deeming effect |
| 22(3) | An omission is separately represented as triggering the deemed-admission consequence; this consequence is no longer a precondition for a content-compliant plea; explanation/qualification is required only when necessary | Continue per-allegation witnesses distinguishing an express non-admission, an omitted allegation and a necessary explanation/qualification; reconcile the detailed and aggregate ledgers |
| 22(4) | Postponement of judgment on extinguishable portion where requested, unless court orders otherwise; discretionary judgment on non-extinguished part | Add witnesses for extinguishable/non-extinguishable portions, other defence, court override and no-request branch |
| 22(5) | Failure of a delivered plea to comply with Rule 22(2)–(3) is explicitly represented as an irregular step | Add negative witnesses for each failure and retain Rule 30 as an opaque internal cross-reference |

## Rule 23 — Exceptions and applications to strike out (source lines 1868–1910)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 23(1) chapeau | Exception ground, subsequent-pleading period and 15-day set-down represented with date-derived court-day tests | Rule 6(5)(c) opposition notice is now selected by actual date versus stated deadline; continue broader source/version and event-evidence review |
| 23(1)(a) | Notice within 10 days of receipt and 15-day opportunity to remove vagueness/embarrassment | Date-computed 10/11 and 15/16 boundary, month-end, cross-year, leap-year, public-holiday and invalid-date witnesses are present; source/version proof remains open |
| 23(1)(b) | Exception within 10 days after reply receipt or 15 days after reply due | Both alternatives are date-computed and tested at the respective boundaries; seasonal exclusion applies only to the exception-delivery pleading clock |
| 23(2) | Scandalous/vexatious/irrelevant ground, notice, removal opportunity, Rule 6(5)(f)-derived set-down and prejudice gate | Court-day boundaries, Rule 6 answering/replying-affidavit trigger branches, late-vs-timely opposition selection, prejudice and clear-ground conditions have executable witnesses; source/version and broader discretion review remain open |
| 23(3) | Grounds must be clear and concise | Add negative witness for unclear/incomplete grounds |
| 23(4) | No pleading over required after exception/strike-out application | Add witnesses for plea, replication and other pleading attempts after application |

## Rule 24 — Claim in reconvention (source lines 1911–1940)

| Clause | Formalisation now present | Outstanding work |
|---|---|---|
| 24(1) | Counterclaim with plea; later delivery by plaintiff agreement or, on refusal, court permission; Rules 18/20 particulars; separate document or headed portion. The model no longer treats repetition of party names/descriptions as prohibited: the source says they need not be repeated | Add further negative tests for each alternative delivery/form requirement and confirm the optional repetition field has no effect on legal compliance |
| 24(2) | Defendant's entitlement to take action against the plaintiff and other person(s) is the gateway; court leave, all four expressly permitted joinder modes, court terms and discretionary leave are represented | Positive witnesses accept jointly, jointly-and-severally, separately and alternatively; negative witnesses reject missing defendant entitlement, leave or compliance with court terms. The mode is descriptive choice among four permitted routes, not a further exclusionary precondition |
| 24(3) | Corresponding additional title and continuing title through later pleadings | Add title mismatch and omitted-later-title witnesses; retain Rule 18(2) proviso as an internal cross-reference |
| 24(4) | Conditional counterclaim if claim/defence in convention fails | Add both failure triggers and non-trigger counterexamples |
| 24(5) | Failure to comply with an operative reconvention is explicitly represented as an irregular step | Add negative witnesses for each subrule and retain Rule 30 as an opaque internal cross-reference |

## Rule 25 — Replication and plea in reconvention (source lines 1941–1969)

- Initial replication and plea in reconvention are date-computed within 15 court days after plea service; the Rule 22 compliance dependency is represented.
- Plaintiff-in-reconvention replication and further pleadings use date-computed 10-court-day periods; all three periods use Rule 26's inclusive seasonal exclusion.
- Mere joinder of issue/bare denial does not require replication; issue is deemed joined and pleadings are closed subject to the Rule 29(b) condition; each material allegation not specifically dealt with is treated as denied.
- Customary pleading designation is represented.
- Outstanding: add further positive/negative boundary fixtures for each trigger, necessity and Rule 22/Rule 29(b) dependency, including invalid dates and calendar/year-end crossings.
## Rule 26 — Barring (source lines 1970–1983)

- Replication/subsequent pleadings are automatically barred when a Rule 25 deadline expires and they were not delivered in time; the Rule 25(1), (4) and (5) periods are date-computed.
- The other-pleading notice route now derives the original expiry date for the selected Rule 20 declaration, Rule 22 plea/exception, and Rule 23 exception-after-reply/reply-due periods rather than accepting an arbitrary expired-deadline Boolean. Those periods use the same 16 December–15 January exclusion; the subsequent five-court-day notice period also uses it.
- An agreed further period is distinguished from its expiry; timely delivery within the notice/agreed period prevents barring. Positive and negative witnesses cover the selected deadline types, a notice served before deadline expiry, notice absence, timely delivery, an unexpired agreed further period and the five-day assessment boundary.
- Rule 8(8)'s court-ordered plea deadline now has a date-derived Rule 26 route: the deadline must be supplied, the bar notice must follow rather than coincide with the ordered deadline, and the subsequent five-court-day notice clock remains distinct. Positive and negative witnesses reject an absent ordered date and a notice served on the deadline itself.
- Outstanding: audit the entire Rules corpus to determine every other pleading-delivery period covered by Rule 26, add seasonal-crossing/holiday cases for each applicable route, and test all agreed-period expiry and invalid-date boundaries. The enum is deliberately limited to currently source-mapped periods; it is not asserted to be an exhaustive list.
## Rule 27 — Extension, removal of bar, condonation and rule nisi revival (source lines 1984–2004)

- Extension/abridgement gateway requires no party agreement, application notice and good cause; late extension additionally requires application after original expiry.
- Court may recall/vary/cancel consequences of expiry only within the represented late-extension/grant gateway; the power is explicitly discretionary.
- Condonation is modelled as available on non-compliance plus good cause; an actual condonation order must satisfy that gateway and is discretionary.
- Rule nisi revival is modelled as discretionary after discharge for applicant's default; a direction that it need not be served again is permitted only if revived.
- Outstanding: add explicit negative/countermodel witnesses for every gateway, terms of order and independent legal review of the discretionary distinctions.

## Cross-rule and source-proof constraints

1. All references to Rules 1, 6, 18, 20, 22, 29 and 30 are internal cross-references. Do not import their contents from outside the repository's source documentation.
2. Rule 1 court-day calculations must be used wherever the Rules specify an unqualified number of days. Rule 26's inclusive 16 December–15 January exclusion applies to the time allowed for delivery of any pleading; the current date-derived Rule 26 wrapper covers selected Rules 20, 22 and 23 periods, not yet every possible pleading period.
3. Rule 30 and any statute named only by cross-reference remain opaque unless their operative text is directly included in Uniform-Rules-of-Court.md.
4. Only amendment annotations printed in the source transcription are admitted. Primary Gazette page-image proof and complete historical/current version reconciliation remain open.

**Acceptance status:** Rules 20–27 remain **Partial**. The current code head passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The exact 4,692-declaration inventory is regenerated in `34950b082401891daecf501de1f5b4b54b04e7fc`; current Pages/source-consistency/browser validation remains pending. The listed calendar/adversarial/source-version gaps and the wider Rule 26 pleading-period inventory must close before any Rule is promoted.


## Rule 26–29 integrated deadline and discretionary-relief batch — 31 December 2026

- Rule 26: added positive/negative five-court-day notice-bar boundaries, including the inclusive 16 December–15 January exclusion, alongside the existing Rule 25 ipso facto bridge.
- Rule 27: added positive fixtures for ordinary extension/abridgement, post-expiry recall of expiry consequences, condonation and rule-nisi revival/no-reservice; a negative witness prevents no-reservice direction absent revival. Existing negative gateway tests remain.
- Rule 28: added a reusable amendment fixture and positive/negative witnesses across notice, objection, leave, court-authorised timing, page delivery, consequential adjustment, Rule 23/30 steps, costs and general leave.
- Rule 29: added 10-court-day trial set-down notice boundary and conditionality witnesses, including registrar notification to all parties and the applicant's separate notice duty when the applicant applied for the trial date.
- Source scope: the batch is grounded in the Rule 26–29 transcription at lines 1970–2073; Rule 28's seasonal-pause question remains explicitly open. No external legal material was introduced.
- Implementation commits `351e81e5ce28dccb89f55ed8f0c255bd92e79820` and `3083a13fdcf025b4fd00cc03af5397de8d1e358f`; Lean and source/provenance validation pending.


**Rule 27 positive-path validation:** ordinary extension/abridgement, post-expiry extension with recall of expiry consequences, condonation and rule-nisi revival/no-reservice now have executable positive witnesses. The integrated build passed in [run #52981372798](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52981372798). The existing negative gateway witnesses remain. Rule 27 remains Partial pending exhaustive clause reconciliation and independent review of the discretionary distinctions.

## Integrated Rule 6/8/20/21/23/24/26 correction batch — 1 January 2027

The current code batch consolidates the Rule 21 legacy model into a canonical date-based alias, extends Rule 21 application/remedy and trial-cost countermodels, adds Rule 20 separate-claim positive and non-trigger witnesses, and integrates the Rule 6(5)(c) timely-opposition date into the Rule 23 unopposed route. Rule 8(11)'s ten-court-day plea period now uses the Rule 26 seasonal exclusion with the year-end boundary corrected to 26 January 2027 (27 January rejected) from a 10 December 2026 notice date. Rule 26 also tests its Rule 8(8) court-ordered plea route.

The sequence passed the integrated Lean build and unfinished-proof/axiom guard in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The exact provenance inventory now contains 4,692 declarations across eight modules and 406 module/section groups in `34950b082401891daecf501de1f5b4b54b04e7fc`. Rules 20–27 and M2 remain **Partial**: the full Rule 26 deadline universe, complete subrule/version proof, remaining adversarial branches and independent practitioner review are not closed.
