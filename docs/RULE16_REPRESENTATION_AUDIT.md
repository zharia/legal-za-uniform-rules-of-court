# Rule 16 — representation of parties: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling source:** `Uniform-Rules-of-Court.md`, Rule 16(1)–(4), lines 1444–1497.  
**Source boundary:** only the Rule 16 transcription and its inline amendment annotations are used. Rule 40 and Rule 4A remain named cross-references; their contents are not imported from outside the repository's documented source corpus.

## Clause-by-clause closure register

| Clause | Source requirement | Model disposition / outstanding work |
|---|---|---|
| 16(1) | Attorney acting for a party notifies all other parties and supplies an address for service | Existing initial-representation predicate. Add negative witness for omitted address or recipient. |
| 16(2)(a) | Party may terminate attorney authority at any time subject to Rule 40; notice forthwith to Registrar and all other parties; if new attorney appointed, name and address supplied | Existing termination predicate and separate integrated Rule 40 gateway. Add explicit timing/forthwith boundary if source model permits it without inventing a numerical threshold. |
| 16(2)(b) | If no further attorney appointed, termination notice gives service address within 25 km of Registrar; e-mail if available; postal/fax addresses where available | Existing model represented address/optional contact particulars but incorrectly triggered the address requirement only when `partyActsInPerson`. The source trigger is failure to appoint a further attorney. Corrected to `¬ newAttorneyAppointed`; add negative and boundary witnesses. |
| 16(3) | On receipt of notice under (1) or (2), attorney/party address becomes service address; service duly effected elsewhere before receipt remains valid unless court orders otherwise | Existing service-address effect predicate and prior-service protection. Add tests for receipt boundary and court override. |
| 16(4)(a) | Withdrawing attorney forthwith notifies former client, Registrar and all other parties; notice to former client may be by fax/e-mail in accordance with Rule 4A | Existing withdrawal notice predicate; Rule 4A remains opaque cross-reference. |
| 16(4)(b) | Former client must within 10 days after withdrawal notice notify Registrar and all other parties of new service address; if not, liable for subsequent service costs unless court orders otherwise | Existing ten-day and costs predicates. Add day-10/day-11 boundary and distinguish no subsequent costs from costs incurred. |
| 16(4)(c) | Registrar notice states names/addresses of notified parties and date/manner of notice | Existing registrar-notice particulars predicate. |
| 16(4)(d) | Notice to former client informs them of paragraph (b) | Existing former-client warning predicate. |

## Executable correction

The core Rule 16(2)(b) model now triggers the 25-km address, e-mail-if-available and postal/fax-if-available requirements whenever no new attorney is appointed, rather than only when a separate `partyActsInPerson` flag is true. A theorem and negative regression expose the no-new-attorney condition. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52616353022](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52616353022); the 3,629-declaration Pages/provenance run is pending.

## Source/version proof boundary

The supplied Rule 16 text includes amendment annotations from 1966, 1971, 1987, 1994 and substitution in 2019; Rule 16(2)(b) is annotated as substituted by GNR 3397 in G. 48571, effective 19 June 2023. These annotations do not themselves prove Gazette page text or complete historical versions. No outside Gazette, statute, case, commentary or web source has been introduced. The express Rule 40 and Rule 4A references remain opaque unless their contents are directly included in the repository's documented source corpus.

## Acceptance gates

1. Verify Rule 16(2)(b) no-new-attorney trigger and the 25-km/optional-contact conditions.
2. Test initial representation notice, termination notice, new-attorney name/address, and no-new-attorney address alternatives.
3. Test receipt-based service-address change and preservation of prior valid service.
4. Test withdrawal notice recipients, Rule 4A alternative notice, 10-day address deadline, costs on subsequent service and court override.
5. Add explicit 25-km and day-10/day-11 boundary witnesses without importing unsupported time-computation rules.
6. Complete integrated Rule 40 gateway coherence and declaration-level provenance.
7. Integrated Lean build, unfinished-proof/axiom guard, Pages/source checks and independent review.

**Status: Partial.** The no-new-attorney trigger has been corrected; the full adversarial matrix and source/version proof remain open.


## Consolidated adversarial closure matrix — 29 December 2026

The existing canonical model has five explicit predicates and theorem-level consequences. The following matrix separates what the current declarations establish from what remains unproved. A Boolean/Proposition field is not itself evidence that its real-world condition has been correctly sourced or measured.

| Rule clause | Positive route represented | Negative/boundary evidence currently visible | Remaining closure work |
|---|---|---|---|
| 16(1) | Attorney representation notice and service address | No dedicated negative witness for missing notice or address is indexed in this audit | Add missing-notice and missing-address witnesses; verify source-line provenance |
| 16(2)(a) | Termination notice to Registrar and all other parties; new attorney name/address | No dedicated negative witness for each recipient or new-attorney particulars | Add recipient and particulars negatives; keep Rule 40 opaque unless its text is in the permitted corpus |
| 16(2)(b) | No-new-attorney branch requires address within 25 km and available contact particulars | Negative witness rejects missing 25-km address; no independent negative witnesses for each optional contact field | Add 25-km boundary and independent available-email / available-postal-or-fax negatives; do not infer unavailable contact details are mandatory |
| 16(3) | New address takes effect on receipt; prior valid service preserved absent court order | Negative witness rejects loss of prior validity absent court order | Add explicit court-override and receipt/non-receipt boundary witnesses |
| 16(4)(a) | Withdrawing attorney notifies former client, Registrar and all parties; fax/e-mail route cross-refers to Rule 4A | Rule 4A compliance theorem exists; no separate negative witnesses for each recipient | Add recipient omissions; preserve Rule 4A as an opaque cross-reference unless directly documented |
| 16(4)(b) | Former client supplies new address within 10 days; subsequent service costs recoverable on default, subject to court order | Timely-notice theorem and costs implication exist | Add day-10/day-11 tests only after the permitted Rule 1 time-computation text is applied; add court-override and no-cost-incurred negatives |
| 16(4)(c)–(d) | Registrar notice particulars and former-client warning represented | No dedicated negative witness for omitted particulars/warning | Add field-specific negatives |

**Interpretive restraint:** the current model's formerClientNewAddressWithinTenDays and selfRepresentedServiceAddressWithinTwentyFiveKm fields are supplied propositions. They do not calculate elapsed days or geometric distance. Until executable calculations are tied to the permitted Rule 1 text and explicit measurement conventions, the model must not be described as proving the ten-day or 25-km boundary itself.

**Source disposition:** the current Rule 16 audit relies only on Uniform-Rules-of-Court.md:1444–1497 and the inline amendment annotations printed there. Gazette page-image proof and complete historical/current version reconciliation are not established by those annotations alone. No additional authority has been admitted.

**Status remains Partial.** The next Rule 16 increment is to add field-specific negative witnesses and only then connect time/distance calculations to source-supported definitions. Rule 40 and Rule 4A remain opaque cross-references under the user's source restriction.
