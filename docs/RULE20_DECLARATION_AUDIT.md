# Rule 20 — Declaration: clause-by-clause formalisation and source-proof audit

**Status:** Clause and deadline implementation coverage complete; independent source/version acceptance remains open. All three Rule 20 subrules are represented; trigger negatives, content negatives, separate-claim conditions, trigger-day, weekend, public-holiday, month-end, cross-year seasonal and leap-day boundaries are now executable. The public-holiday input source audit and Gazette page-image/version proof remain open.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 20, lines 1784–1800, Rule 1, lines 310–357, Rule 26, lines 1970–1983 (for the pleading-only seasonal exclusion), and only the amendment annotations printed in those source transcriptions. No other legal authority is admitted.

## Source boundary and amendment treatment

Rule 20(1) contains inline substitution history for GNR 235, GNR 2021, GNR 2164 and GNR 2642, with the stated Gazette identifiers and effective dates. This audit treats those annotations as the repository's source record; it does not claim independent Gazette page-image verification or reconstruct superseded text. The Rule 1 definition of “court day” is the sole basis for treating the 15-day period as court days. No external authority or source outside the documented Uniform Rules corpus has been used.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 20(1) | In an action for debt or liquidated demand, after defendant delivers notice to defend and plaintiff receives it, plaintiff must deliver a declaration within 15 days; exception for combined summons | `Rule20DeclarationRequired`, `Rule20DeclarationCompliant`, `rule20DeclarationDeadlineSpecification`, `Rule20DeclarationDateTimely` | Trigger and combined-summons exception are explicit. Deadline is computed over Gregorian dates through the shared South African court-day calendar, excluding trigger day and non-court days under Rule 1. |
| 20(2) | Declaration states nature of claim, legal conclusions deduced from stated facts, and prayer for relief | `Rule20DeclarationCompliant` | All three required content elements are explicit and exposed by a theorem. |
| 20(3) | Several distinct claims founded on separate and distinct facts must be stated separately and distinctly | `Rule20DeclarationCompliant` | Conditional separate-statement obligation is explicit. |

## Executable evidence

- Canonical 15-court-day calculation is tested on a valid Gregorian interval: receipt 2 February 2026, delivery on the fifteenth countable court day (23 February) is timely; delivery on the sixteenth (24 February) is not.
- The Rule 26 inclusive 16 December–15 January pleading exclusion is applied to the declaration clock; receipt 10 December 2026 yields a fifteenth countable day on 2 February 2027, with 3 February outside the period.
- Invalid Gregorian dates are rejected by the canonical deadline predicate.
- A combined summons is proved to exclude the Rule 20 declaration duty.
- The content theorem derives delivery, nature of claim, legal conclusions, prayer for relief, and conditional separation of distinct claims from compliance.
- The former `CivilActionSequenceModels.lean` list-of-calendar-days model has been replaced by compatibility aliases to the canonical Gregorian-date RuleSpecificModels predicates; it no longer maintains a separate deadline clock.

## Semantic cautions and remaining closure work

1. The deadline computation depends on the shared Gregorian calendar, South African public-holiday classification and Rule 26's inclusive seasonal exclusion for pleadings. The calculation is executable; independent proof of every holiday source entry and every historic calendar variant is not part of this Rule-specific audit.
2. The source says “deliver”; the model records delivery as a proposition. The legal definition of delivery is present in Rule 1, but Rule 20-specific proof of service on every party and filing of the original is not separately decomposed here.
3. The model records the three content obligations and separate-claim trigger, but does not parse declaration text or verify factual/legal sufficiency of a real pleading.
4. No additional remedy, sanction or judicial discretion is inferred where Rule 20 itself does not state one. Procedural consequences elsewhere remain separate rule models and opaque cross-references unless directly sourced in the permitted corpus.
5. The inline amendment annotations are recorded, but original Gazette page-image proof and a complete clause-by-clause historical version chain remain unestablished.

## Acceptance evidence still required

- [x] Add negative witnesses for each missing trigger element (not a debt/liquidated demand; no notice to defend; no plaintiff receipt) and each omitted content element (delivery, claim nature, legal conclusions and relief); separate-claims positive/negative cases are present.
- [x] Add explicit public-holiday/weekend, leap-year, month-end and cross-year deadline fixtures, including trigger-day exclusion from the count (same-day delivery is timely with zero elapsed days), next-court-day acceptance, Jan 28–Feb 18/19 month-end pair and 29 Feb–22/23 March 2028 leap-day/holiday pair.
- [ ] Verify the shared calendar's holiday inputs only against source material already directly indexed in the repository's source documentation; do not import external holiday calendars.
- [x] Replaced the independent list-of-calendar-days Rule 20 implementation in CivilActionSequenceModels with compatibility aliases to the canonical RuleSpecificModels deadline and content predicate; no divergent legacy semantics remain.
- [ ] Complete Gazette page-image and historical-version proof only from instruments already directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks for the latest Rule 19/20 code and documentation commits; record exact successful runs.

**Source-proof disposition:** the Rule 20 transcription and its inline amendment annotations have been checked against the permitted repository source. Rule 20 has 3/3 subrules represented and its implementation boundary suite is complete; it remains 0/1 accepted as an M2 Rule because holiday-source verification, primary Gazette/version proof, final CI and independent review remain open.
