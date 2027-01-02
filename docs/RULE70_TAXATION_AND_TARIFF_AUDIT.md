# Rule 70 — Taxation and attorney tariff audit

**Audit date:** 2 January 2027  
**Controlling base text:** `Uniform-Rules-of-Court.md`, Rule 70 and appended tariff.  
**Amendment boundary:** GN R.6230/2025, effective 4 July 2025, is already reflected in the supplied base text. GN R.6753/2025, effective 28 November 2025, substitutes the attorney tariff and is represented as a separate versioned overlay using the facts already recorded in `AMENDMENT_REGISTER.md`.  
**Source restriction:** No outside judgment, commentary or legislation is used to interpret Rule 70. Express references to the Legal Practice Act and Rule 67A remain opaque to the extent their contents are not directly included in the permitted source documentation.

## Rule 70 body — clause disposition

| Clause | Source requirement | Model disposition |
|---|---|---|
| 70(1)(a) | Taxing master taxes bills for services actually rendered by an attorney in professional capacity in litigious work, subject to Rule 70(5); not where another officer is empowered | `Rule70ScopeIndemnityAndCopyingCompliant` and `ValidRule70TaxationJurisdiction` |
| 70(1)(b) | Earlier taxation provisions continue for work done/to be done under a mandate accepted before the relevant commencement | Prior-mandate predicate and dated historical tariff treatment |
| 70(2) | Taxing master may request books, documents, papers or accounts necessary in the master's opinion for proper determination | `Rule70TaxationDocumentRequest` |
| 70(3) | Indemnity for costs reasonably incurred; allow necessary/proper costs; specified over-caution, negligence, mistake, special fees and unusual expenses not shifted to opposing party | Necessity/propriety and exclusion predicates |
| 70(3A) | VAT may be added only where chargeable | Explicit chargeability gate |
| 70(3B)(a) | Before enrolment, Form 26-like notice; 10-day inspection opportunity at stated time, by arrangement, normal business hours; 10-day opposition window after inspection expiry with itemised objections and brief reasons | Sequential Form 26/Rule 70 workflow and exact notice fields |
| 70(3B)(b) | 16 December–15 January excluded from inspection and opposition periods | Rule 1 court-day date engine with seasonal exclusion |
| 70(3C) | No taxation set down during 16 December–15 January, subject to expired-unopposed, written-consent and writ/post-writ exceptions | Separate seasonal set-down resolver and exception witnesses |
| 70(4) | Due 3B notice always required; 10-day hearing notice with date/time/place and right to attend unless written absence consent, failure to oppose or writ/post-writ bill; opposition-giver non-appearance permits proceeding in absence | Notice predicate separates mandatory 3B notice from the three hearing-notice exceptions and absence route |
| 70(5)(a) | Departure from tariff only in extraordinary/exceptional case where strict adherence inequitable | Conjunctive discretion gate |
| 70(5)(b) | Listed A/B/C items require consideration of time, complexity, subject matter, amount and other relevant factors | Explicit item list and factor predicate |
| 70(5A)(a)–(c) | Wasted costs may be granted for failure to appear or withdrawal of bill; de bonis propriis only in appropriate circumstances; all appropriate facts considered | Wasted-cost and personal-liability predicates |
| 70(5A)(d)–(e) | Misbehaviour permits expulsion and completion in absence, adjournment for judge directions, or report for possible contempt; contempt proceedings held by judge in chambers at direction | Separate procedural branches and judge-direction gate |
| 70(6)–(7) | No unnecessary duplication; discretionary party-and-party copying only where reasonably required; disallow avoidable copying costs reducible through printed forms | Copying predicates |
| 70(8) | Multiple attorneys may each be remunerated for work necessarily done where engagement was necessary | Per-attorney necessary-work gate |
| 70(9) | At least 250 words/page; every four figures count as a word; First Schedule forms excepted | Integer figure-group calculation and Schedule-form exemption |
| 70(10) | Historical percentage regimes and 1993 tariff transition | Dated historical regimes; unresolved 1985–1987 rate/exclusion is explicitly left unknown |

## Versioned tariff disposition

The July 2025 base catalogue and the November 2025 GN R.6753 replacement tariff are now kept distinct. The current overlay must not rewrite or backdate later tariff items into the base.

| Section | November 2025 tariff facts | Model coverage |
|---|---|---|
| A | A1–A9 and A11: attorney R440/candidate R137 per quarter-hour or part; A10 cross-refers to Rule 69 | Versioned rates, quarter-hour units, A10 Rule 69 route |
| B | B1 formal documents R177/page; B2 other specified documents R440/page; B3 letters/fax/e-mail R177/page | Versioned page rates and item-specific work/exclusion rules |
| C | C1 perusal R89/page; C2 sorting/pagination R440 attorney/R137 candidate per quarter-hour | Versioned rates and perusal/sorting conditions |
| D | D1 copies R8/page; D2 translation R440/R137 per quarter-hour; D3 telephone R148/R45 per five minutes plus actual call cost; D4 deleted; D5 reasonable witness procurement/attendance; D6 15% uplift when the Rule 67A(4)(a) costs-order condition is met; D7 portal upload R2/page | Versioned rates, five-minute rounding, actual telephone cost, witness, uplift and upload predicates |
| E | E1 bill drawing 11%; E2 taxation arrangement 11% first R10,000, 6% next R10,000, 3% balance; minimum R350 per item for E1/E2; E3 certificate and taxing-officer refusal/remuneration-denial conditions | Exact percentage arithmetic in hundredths of a cent, per-item minimum, bill base depends on taxed/untaxed status, certificate and >20% disallowance tests |
| F | F1 warrant drafting/issue/execution R874; F2 reissue R219 | Versioned fixed rates and unit types |

### Version-boundary defect corrected

The initial model had placed Section D7 (portal upload at R2/page) in the July 2025 base catalogue and base fixed-rate function, even though the repository's GN R.6753/2025 source record identifies D7 as an addition in the 28 November 2025 replacement tariff. This contaminated the historical version.

The correction:
- removes D7 from the July 2025 base catalogue (27 entries, retaining the D4 historical deletion marker);
- appends D7 only to the GN R.6753/2025 effective catalogue (28 entries);
- makes the July 2025 D7 rate absent/zero in the versioned fixed-rate function;
- retains R2/page only in the November 2025 version;
- adds positive version-boundary theorems for the absent July item, present November rate, and single D7 catalogue entry.

The zero value is an absence sentinel for the July 2025 version, not a chargeable zero-rate item.

## Quantified coverage and open acceptance

- Rule body: **14/14 top-level subrules represented**, including 3B/3C and 5A.
- Current tariff: Sections **A–F** represented; 28 effective catalogue entries in November 2025, including D7; D4 retained only as deleted historical marker.
- Section E: exact 11% bill-drawing and 11%/6%/3% progressive taxation arithmetic, R350 per-item minimum, taxed/untaxed fee-base distinction, certificate and strict greater-than-20% denial threshold.
- Rule 70(3B)–(4): Form 26 workflow, 10-day inspection/opposition/hearing periods and seasonal exceptions are composed and regression-tested.
- Historical Rule 70(10): the 1985–1987 increase rate and Section I exclusion remain unknown; the model does not invent them. The 1993 tariff-only rule is separately represented.
- Rule 70 acceptance: **not accepted**. Primary Gazette page/image reconciliation, complete amendment/version chain, independent item-by-item legal review, practitioner review and whole-system cross-rule assurance remain open.

## Validation evidence

- Rule 70 portal-upload version correction code commits: `0e398debd6b9d161f4c3dc0cd8cddc27d78c08f9` (catalogue overlay) and `c92e725f04b8416f6d235cf9cc3b26199cb82d11` (versioned rate).
- Provenance refreshed in `7fe04e1776725ed2ce394804041116bf5d5ce647`; inventory: 5,016 declaration occurrences / 5,014 unique declaration keys across eight modules.
- Lean runs #1819 and #1820 passed the preceding Rule 70 portal-upload changes. The final version-presence proof passed the full eight-module Lean build in [run #1821](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53340114664), exact code head `68c10828d12a5aae4d1a8b91d2666c8571780f31`. The complete Pages/provenance/legal-source/browser pipeline passed in [run #3589](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53340189928), documentation head `b808c887118983ea2710423964318cf26bdf69ce`.
