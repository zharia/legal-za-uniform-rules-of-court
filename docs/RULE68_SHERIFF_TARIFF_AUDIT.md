# Rule 68 — Sheriff tariff and taxation audit

**Audit date:** 2 January 2027  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 68 and its tariff, with the 28 November 2025 substituted tariff facts recorded in `AMENDMENT_REGISTER.md` under GN R.6753/2025, GG 53572.  
**Source boundary:** The audit uses the Rule 68 text and the Gazette facts already recorded in the repository's direct source documentation. No new external authority or tariff interpretation is introduced.

## Rule-level clauses

| Clause | Source requirement | Model disposition |
|---|---|---|
| 68(1) | Tariff fees/charges allowed; no service fee for in forma pauperis process; necessary service disbursements remain recoverable | `Rule68InFormaPauperisServiceCompliant`; separate fee and disbursement gates |
| 68(2) | Use least expensive available method unless reasonable objection or mandator requests a particular method at own additional cost | `Rule68LeastCostMethodCompliant`; all three exception/choice routes represented |
| 68(3)(a) | Taxing officer determines validity/amount disputes and necessary unprovided work/expenses | `Rule68SheriffFeeDisputeCompliant` |
| 68(3)(b) | Request taxation within 90 days after account rendered | `Rule68SheriffAccountTaxationTimely`; 90 Rule 1 court-day limit and date-expiry resolver |

## Tariff disposition

All monetary values below are from the repository's GN R.6753/2025 tariff extraction. Rand amounts are exact tariff amounts, not estimates.

| Tariff item | Current source amount / condition | Model disposition |
|---|---|---|
| 1 | Registration: R17.00 | Exact per-unit fee |
| 2(a) | Service: R105.00; separate unmentioned/unannexed civil document: R17.00; no separate-document fee in criminal process | Typed service/document kind, criminal and annexure exclusions |
| 2(b) | Attempted service: R78.00; multiple documents on same person treated as one attempted service | Same-person aggregation branch |
| 3 | R8.00 per kilometre or part, forward and return; shared journeys apportioned fairly/equitably; office origin only when within allocated area and nearer than closest courthouse | Typed distance/origin calculation, actual-and-necessary travel, allocation and per-service fee conditions |
| 4 | Civil postage at postal tariff; criminal postage free; optional registrar/magistrate franking route | Civil/criminal split and franking sequence |
| 5(a) | Arrest R132/person; subsequent custody conveyance R157/hour or part; attachment R132; withdrawal/suspension R37 | Typed fee-kind model and boundary witnesses |
| 5(b) | Ejectment R362 first hour/part, R167 each further half-hour/part, plus reasonable necessary expenses | Derived fee and expense reasonableness gate |
| 5(c)(i)–(iii) | Immovable execution R310; notices R29 first/R11 additional; valuation R78/half-hour | Owner/registrar/occupier notice gates and exact fee units |
| 5(c)(iv)–(viii) | Withdrawal/stay and judicial upliftment R310; encumbrance certificate R157; creditor notice R29; preferent-creditor proof R17; Rule 46(6) notice R29 | Typed action-kind model |
| 5(c)(ix)–(x) | Sale-notice consideration and publication verification: inclusive R157 | Combined inclusive charge |
| 5(c)(xi)–(xii) | Creditor/mortgagee copy R29 each; affixing sale notice R66 plus item 3 travel | Per-recipient and travel-linked fee model |
| 5(c)(xiii) | Conditions of sale R157; legally required auction attendance R471; conducting auction R310 only if item (xiv) commission is not claimed | Mutually exclusive auction-fee/commission route |
| 5(c)(xiv) | Immovable commission: 6% first R100,000; 3.5% next R300,000; 1.5% balance; R3,000 minimum/R40,000 maximum; purchaser pays; includes bank/trust-payment expenses | Exact tier arithmetic, floor/cap, purchaser liability and expense inclusion |
| 5(c)(xv)–(xix) | Purchaser notice/report R78; cancellation/Rule 46(11)(c) notices R29; transfer R37; receipt certificate R29; distribution plan R157; inspection notice R29; Rule 46A(9)(d) report R78 | Typed post-sale action model and required-event gates |
| 5(d)(i) | 9% on amount paid, minimum R106, maximum R1,032 | Percentage with floor and cap |
| 5(d)(ii)–(v) | Abortive attempt R106; withdrawal/stay before attachment R34; attachment R236; notices R28 first/R17 additional | Typed action/recipient counts |
| 5(d)(vi) | 3% of lesser of attached-property value or writ amount, capped at R712 | Lesser-value calculation and cap |
| 5(d)(vii) | 9% amount paid after attachment before sale, minimum R106/maximum R1,032 | Percentage with floor and cap |
| 5(d)(viii) | 9% money taken in execution, maximum R1,032 | Percentage and cap |
| 5(d)(ix)–(x) | Sale advertisement R106; sale commission 9% first R15,000, 6% thereafter, maximum R14,444 | Fixed fee and tiered percentage model |
| 5(d)(xi) | Blank in both substituted 2020 and 2025 tariff texts | Explicit source-confirmed blank; no fee invented |
| 5(d)(xii) | Third-party claimed property released: no debtor commission unless creditor expressly directed attachment in writing; creditor then liable | Conditional liability allocation |
| 5(d)(xiii) | Necessary insurance, written creditor direction, R56 fee plus actual premium | Necessity, written direction, fixed fee and exact premium reimbursement |
| 5(e)(i) | Reasonable inclusive fee up to R196/officer/day; continuous necessary presence by person employed and paid by sheriff solely to retain possession | Presence/employment/sole-purpose conditions and per-officer/day cap |
| 5(e)(ii)–(iii) | Reasonable necessary removal/storage; reasonable animal stabling/feeding; necessary livestock tending | Separate reasonableness/necessity gates |
| 5(e)(iv) | R9/day where no officer remains, no security bond is taken, and property remains under sheriff supervision | All three conditions and per-day calculation |
| 6(a)–(b) | Inventory R196/hour or part; necessary assistant at reasonable inclusive fee up to R196/day | Exact inventory rate and capped assistant allowance |
| 7 | Return of service/execution R64 per original process; includes typed original for court and one person per original; requested party copy | Per-process fee, recipient bound and copy-on-request condition |
| 8 | Bail bond/suretyship/indemnity bond R38 each | Exact per-instrument fee |
| 9 | Necessary A4 copies R9/page | Necessity and exact page rate |
| 10 | Blank in both substituted 2020 and 2025 tariff texts | Explicit source-confirmed blank; no fee invented |
| 11 | Criminal-session attendance R157/hour or part, capped at R712/day | Derived hourly amount and daily cap |
| 12 | Necessary letters/messages R29 each, excluding formal letters accompanying process/returns | Necessity and exclusion |
| 13 | Necessary telephone attendance R25 each | Exact per-attendance fee |
| 14 | Necessary fax/e-mail R11/page, **in addition to telephone charges** | Per-page amount plus exact matching of telephone charges actually incurred and claimed |
| 15 | Actual bank charges incurred | Actual-cost equality |
| 16 | Interpleader referred to Rule 58: R993 | Referral condition and fixed fee |
| 17 | Urgent/after-hours additional R350 on written mandator instruction for item 2/5 work; urgent means same day or within 24 hours; after-hours means before 07:00/after 19:00 weekdays or weekend/public holiday; mandator pays unless court orders otherwise; payable irrespective of success | Written instruction, underlying-work, timing, payer and outcome-independent gates |

## In forma pauperis disbursement boundary

Rule 68(1) expressly preserves recovery of necessary disbursements incurred for service while prohibiting a service fee in in forma pauperis proceedings. The predicate now requires any recovered disbursement to be positive, necessary, actually incurred and no greater than the amount incurred. This closes the prior weakness where a Boolean “disbursement exists” flag could permit an unbounded recovery amount.

Direct witnesses:
- An actual necessary disbursement of R25.00 recovered at R25.00 is accepted.
- Recovery of R25.01 against R25.00 incurred is rejected.

## Specific source-to-model correction

The item 14 predicate previously calculated only the R11-per-page fax/e-mail amount. It did not account for the source's express addition of telephone charges. The model now carries separate telephone charges actually incurred and claimed, requires those amounts to agree, and includes them in the total item 14 amount.

Direct witnesses:
- Four pages at R11/page plus R2.50 telephone charges produce R46.50.
- A claim omitting R2.50 telephone charges actually incurred is rejected.

## Quantified model coverage and acceptance boundary

- Rule-level subrules: **3/3 represented**.
- Tariff item numbers: **17/17 inventoried**; items 5(d)(xi) and 10 are source-confirmed blank positions, not missing tariff text.
- Fixed tariff catalogue: **51 entries**, with uniqueness theorem.
- Clause-specific groups cover items 1–2, 3–4, 5(a)–(e), 6–9 and 11–17; variable percentage/actual-expense items use derived predicates.
- Item 14 additional telephone-charge rule: **2/2 direct witnesses** (correct inclusion and omitted-charge rejection).
- Rule 68 acceptance: **not accepted**. Primary Gazette image/page and version reconciliation, complete operational workflow review, independent clause-by-clause review and practitioner review remain open. The model proves consequences of encoded predicates; it does not itself certify the legal interpretation.

## Validation evidence

- Lean formalisation run **#1816** passed on code commit `e2c61f7f233c5c98393860b7977f499e14a3392d`; **#1817** passed the full eight-module build and unfinished-proof/axiom guard on item 14 correction commit `f69b53bc0477b26f02b420a40ac4bb53080b9ab4`.
- Pages/provenance run **#3571** passed on documentation/provenance commit `31f96be4964cdd1f147f8adaaf60e6bdc8a0aa67`; inventory is 5,009 declaration occurrences / 5,007 unique keys across eight modules.
- The three stale Rule 68 witness values were corrected in `e2c61f7f233c5c98393860b7977f499e14a3392d`: item 3 amounts now match R8/km; item 5(d)(x) uses the tiered 9%/6% commission. Item 14's actual telephone charges are now modelled separately and included in the total.
