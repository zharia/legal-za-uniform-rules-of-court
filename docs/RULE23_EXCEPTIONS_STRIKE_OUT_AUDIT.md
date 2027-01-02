# Rule 23 — Exceptions and applications to strike out: clause-by-clause formalisation and source-proof audit

**Status:** 4/4 numbered subrules have a model disposition and the enumerated adversarial/calendar test matrix is implemented. Rule 23 remains 0/1 accepted as an M2 Rule pending shared-holiday-source verification, primary Gazette/version proof, final integrated CI and independent review. Rule 23(1)/(2) use executable Gregorian clocks; the vague-pleading notice is mandatory in integrated exception compliance; and the Rule 23(2) five-day set-down trigger derives from the Rule 6(5)(f) affidavit sequence.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 1, lines 310–357, Rule 6(5)(d)–(f), lines 900–930, Rule 23, lines 1868–1910, Rule 26, lines 1970–1983 (for the pleading-only seasonal exclusion), and only amendment annotations printed in the supplied transcriptions. No other legal authority is admitted.

## Source boundary

Rule 23(1) carries inline amendment/substitution annotations for GNR 2164, GNR 2642, GNR 1262 and GNR 1343. Rule 23(2) carries the inline substitution annotation for GNR 1343. Only those annotations are used. The Rule 23(2) reference to Rule 6(5)(f) is now represented through the repository's own Rule 6 deadline functions. No external legal material is imported.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 23(1) | Exception for vague/embarrassing pleading or lack of necessary averments, within subsequent-pleading period; set down within 15 days after delivery | `Rule23ExceptionGround`, `Rule23ExceptionCompliant`, `Rule23WithinCourtDays` | Exception ground, subsequent-pleading period, 15-day set-down clock and clear/concise grounds are represented. |
| 23(1)(a) | For vague/embarrassing exception, notice within 10 days of receipt; allow 15 days from notice to remove complaint | `Rule23VaguenessNoticeCompliant` | Both periods now use Gregorian court-day calculations, and the integrated exception predicate requires proof that the notice was delivered. |
| 23(1)(b) | Exception within 10 days after reply received, or 15 days after reply is due | `Rule23ExceptionTimingCompliant` | The received-reply and no-reply-by-due-date branches are distinct and date-computed. |
| 23(2) | Strike out scandalous/vexatious/irrelevant matter within subsequent-pleading period; set down within five days after Rule 6(5)(f) trigger; give 10-day notice and 15-day opportunity to remove; applicant must show prejudice | `Rule23StrikeOutCompliant`, `Rule6ReplyOrExpiryTriggerCompliant` | The notice/removal/set-down clocks are date-computed; the trigger must equal (i) the Rule 6 answering-affidavit deadline if no answer is delivered, (ii) actual replying-affidavit delivery if delivered, or (iii) the Rule 6 replying-affidavit deadline if no reply is delivered; prejudice and delivery of the strike-out notice are mandatory. |
| 23(3) | Exception grounds must be clearly and concisely stated | `Rule23ExceptionCompliant` | Explicit. |
| 23(4) | No plea, replication or other pleading over is necessary after an exception or strike-out application | `Rule23PleadingOverNotRequired` | Trigger and consequence are explicit. |

## Executable evidence

- Ten-court-day notice boundary: the tenth countable court day is accepted; the eleventh is rejected.
- Five-court-day strike-out set-down boundary: the fifth countable court day is accepted; the sixth is rejected.
- Exception timing selects the 10-day reply-received branch or the 15-day reply-due branch.
- Only the exception-delivery period inherits Rule 26's 16 December–15 January exclusion; notice, removal-opportunity and set-down periods remain ordinary Rule 1 periods because they are not pleading-delivery deadlines.
- Exception set-down is limited to 15 court days after exception delivery.
- Strike-out compliance requires the pleading category, subsequent-pleading period, proof of notice delivery, notice/removal windows, a Rule 6(5)(f) trigger derived from the answering/replying affidavit sequence, the five-court-day set-down window and prejudice.
- The no-pleading-over predicate applies after either an exception or strike-out application.

## Semantic cautions and remaining closure work

1. All periods use the Rule 1 court-day definition through the shared Gregorian calendar. The exception-delivery clock additionally applies Rule 26's inclusive seasonal exclusion; non-pleading notice, removal and set-down periods do not. Public-holiday input provenance and all month/year edge cases require broader verification.
2. The Rule 6(5)(f) trigger is now cross-checked against the Rule 6 deadline functions. The no-answer branch uses `rule6AnsweringAffidavitExpiry`; the answer-plus-reply branch uses the actual replying-affidavit delivery date; the answer-without-reply branch uses `rule6ReplyingAffidavitExpiry`. The latter functions apply Rule 6's 21 December–7 January exclusion.
3. The “period allowed for filing any subsequent pleading” is represented as a supplied proposition because its length depends on the preceding pleading route; no generic period is invented.
4. The model records grounds and prejudice as propositions; it does not decide whether a real pleading is vague, embarrassing, scandalous, vexatious, irrelevant, or prejudicial.
5. Rule 23(1)(b)'s “reply is due” date is an explicit input constrained by the 15-day removal window. The model does not infer whether a particular reply is legally due on a given day beyond that encoded condition.
6. Inline amendment annotations do not establish original Gazette page-image proof or a complete historical text chain.

## Acceptance evidence still required

- [x] Add separate 10/11 and 15/16 boundary tests for both exception timing branches and for the 15-day exception set-down window.
- [x] Add month-end, cross-year, leap-year, public-holiday and invalid-date fixtures for the ordinary and pleading-delivery Rule 23 clocks.
- [x] Add negative witnesses for exception grounds, subsequent-pleading period, notice, removal opportunity, reply/no-reply branch, set-down condition, prejudice and no-pleading-over trigger.
- [x] Validate the Rule 6(5)(f) trigger against the corresponding Rule 6 text and existing Rule 6 expiry functions in the repository source documentation.
- [ ] Verify shared holiday inputs only against source material directly indexed in the repository's source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Complete the latest integrated Lean run for the additional cross-year and alternative-ground witnesses; regenerate exact provenance line references and pass Pages/source-consistency/browser checks for the latest code head.

**Source-proof disposition:** Rule 23 and Rule 1 transcriptions and their inline annotations have been reviewed. Rule 23 has 4/4 numbered subrules represented and its listed adversarial/calendar implementation work is complete; it remains 0/1 accepted as an M2 Rule pending holiday-source, Gazette/version, integrated CI and independent-review gates.


## Cross-year clock separation — 31 December 2026

Added cross-year boundary witnesses distinguishing Rule 23's ordinary notice/set-down clock from its exception-delivery pleading clock. The ordinary 15-court-day period runs through the December/January holidays without Rule 26's seasonal pause; the exception-delivery 15-court-day period pauses from 16 December through 15 January and resumes thereafter. The positive/negative boundary pairs passed in full Lean run #52955329253.

## Structured exception and strike-out regression suite — 31 December 2026

Added reusable Rule 23 exception and strike-out fixtures. The exception suite covers the vague/embarrassing notice route, 10-day notice boundary, 15-day opportunity-to-remove boundary, reply-received 10-day exception window, no-reply 15-day exception window, subsequent-pleading-period condition, exception grounds, clear statement of grounds, 15-day set-down boundary, and no-pleading-over consequence. The strike-out suite covers the application requirement, scandalous/vexatious/irrelevant ground, 10-day notice, 15-day removal opportunity, Rule 6(5)(f) five-day set-down window, and prejudice condition, with negative witnesses for each principal failure route.

The fixtures use February–April 2027 dates and the repository's South African court-day/public-holiday engine, including Human Rights Day observed on Monday 22 March, Good Friday and Family Day where the set-down periods cross them. The exception delivery boundary was aligned to the tenth countable day after the 22 March public holiday. The initial structured suite, with corrected public-holiday boundaries and explicit reduction of closed court-day propositions, passed the full Lean build in run #52958333805. The supplementary witnesses for the alternative exception ground, unclear grounds, the 16th day in the no-reply branch, strike-out-only no-pleading-over, missing strike-out ground and expired subsequent-pleading period passed the full Lean build and unfinished-proof guard in [run #52958628819](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52958628819) on `b8015c7f45cc42773ef09b88d402d74e94303e7d`.


**Calendar closure disposition:** the current individual Rule 23 clocks have month-end, cross-year, leap-year, public-holiday and invalid-date witnesses. The Rule 6(5)(f) trigger is checked against the canonical Rule 6 answering/replying-affidavit expiry functions; the additional Rule 6(5)(c) no-timely-opposition branch is now date-derived from the stated opposition deadline. Broader clause/version proof and remaining adversarial countermodels remain open.


## Rule 23 calendar closure follow-up — 31 December 2026

Added month-end boundary pairs for 10- and 15-court-day ordinary periods, leap-year boundary pairs spanning 29 February 2028 for ordinary and pleading-delivery clocks, and invalid Gregorian-date rejection cases. These close the previously recorded Rule 23 month-end/leap-year/invalid-date gap if the integrated build passes. Implementation commit `d4b6aa1406d535d698f973d0078f88cffebb2aa7` passed the full Lean build and unfinished-proof guard in [run #52958999188](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52958999188). The month-end, leap-year and invalid-date fixtures now execute successfully.


**Remaining Rule 23 closure:** explicit Rule 6(5)(f) trigger reconciliation and source-version proof remain open. The Rule 23 date suite now covers month-end, cross-year, leap-year, public-holiday and invalid-date cases for both ordinary and pleading-delivery clocks.


## Rule 6(5)(f) trigger and mandatory notice integration — 31 December 2026

The Rule 23(2) five-court-day clock no longer trusts an unconstrained trigger date. `Rule6ReplyOrExpiryTriggerCompliant` checks three mutually exclusive procedural routes: no answering affidavit (use the Rule 6 answering-affidavit expiry), answering affidavit plus replying affidavit (use the actual reply delivery date), or answering affidavit without reply (use the Rule 6 replying-affidavit expiry). The Rule 6 expiry functions supply the seasonal exclusion. Regression fixtures cover all three routes and reject dates that do not match the relevant Rule 6 event. The strike-out predicate now also requires delivery of the 10-day notice. Separately, `Rule23ExceptionCompliant` now includes `Rule23VaguenessNoticeCompliant`, and the vague-pleading route requires actual notice delivery; a negative integrated witness rejects a vague exception without that notice. Source basis: Rule 1 definition of court day (lines 332–334), Rule 6(5)(d)–(f) (lines 900–930), and Rule 23(1)–(4) (lines 1870–1908). Full Lean build and unfinished-proof/axiom guard passed for the integrated trigger and notice predicates in run #52971922796 (`6c58668a6dc8c3dca4a2380035cf5d5774990656`); the additional non-vague/no-notice and cross-year trigger witnesses passed in run #52972268793 (`a0a0cf85c27caba3c91268903015c160fc6c4cbe`). Exact provenance line map regenerated in `23829480748366a48c58a0a5f11df52ddbdf08ca`; Pages validation #52972591118 is in progress.


**Latest integrated validation:** the Rule 6 trigger derivation, mandatory notice delivery and integrated exception prerequisite passed Lean run #52971922796 on commit `6c58668a6dc8c3dca4a2380035cf5d5774990656`. The additional non-vague/no-notice and cross-year Rule 6 trigger witnesses passed in Lean run #52972268793 on `a0a0cf85c27caba3c91268903015c160fc6c4cbe`. The 4,113-entry provenance line map is regenerated in `23829480748366a48c58a0a5f11df52ddbdf08ca`; Pages validation #52972591118 remains in progress.

## Rule 6(5)(c) opposition-date selection in the Rule 23 strike-out sequence — 1 January 2027

The integrated Rule 23 predicate now selects the no-opposition set-down route only when no notice of intention to oppose was delivered on or before the stated opposition deadline. A notice delivered after that date is not treated as timely opposition for this branch. The fixture and three closed Gregorian facts exercise dates before, on and after the 24 March 2027 deadline. The no-opposition route also checks the minimum deadline derived from notice-of-motion service, the absence of question-of-law notice and the separate answering/replying affidavit conditions.

The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The exact 4,692-declaration provenance map is recorded in `34950b082401891daecf501de1f5b4b54b04e7fc`; Pages/source/browser validation of the current documentation commit remains pending. Rule 23 remains **Partial** pending exhaustive source/version review, all branch countermodels and independent practitioner review.
