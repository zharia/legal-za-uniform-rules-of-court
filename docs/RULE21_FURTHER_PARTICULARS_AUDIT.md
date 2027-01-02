# Rule 21 — Further particulars: clause-by-clause formalisation and source-proof audit

**Status:** 5/5 numbered subrules have a model disposition; request/reply deadlines use the shared Gregorian court-day engine; month-end, cross-year, leap-year, holiday and invalid-date witnesses are present; the legacy civil-sequence abstraction aliases the canonical date-based model; application/remedy and costs countermodels are present. Rule 21 remains 0/1 accepted as an M2 Rule pending holiday-source verification, primary Gazette/version proof and independent practitioner review.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 21, lines 1801–1830, and Rule 1, lines 310–357, including only amendment annotations printed in the supplied transcription. No other legal authority is admitted.

## Source boundary

Rule 21(2) and (3) contain inline substitution annotations for GNR 3397 (effective 19 June 2023) and GNR 873 (effective 1 July 1996). Rule 21 as a whole also carries the inline substitution history for GNR 2164 and GNR 2642. This audit records only those annotations. The reference in Rule 21(3) to section 4(2) of the Right of Appearance in Courts Act is retained as an opaque statutory condition; the Act's contents are not imported.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 21(1) | Further particulars are not to be requested except as permitted by subrules (2)–(4) | `Rule21RequestPermitted` | Encodes the positive permitted route; add exhaustive negative witnesses for each excluded precondition. |
| 21(2) | After pleadings close, any party may deliver a request not less than 20 days before trial, only for particulars strictly necessary to prepare for trial; comply within 10 days after receipt | `Rule21RequestDateTimely`, `Rule21ReplyDateTimely`, `Rule21RequestPermitted`, `Rule21ReplyCompliant` | Both periods now use Gregorian court-day calculations through the shared Rule 1 engine. Boundary fixtures prove 20/19 days before trial and 10/11 days after receipt. |
| 21(3) | Request and reply signatures: unless the relevant party litigates in person, both advocate and attorney sign, or a qualifying attorney with right of appearance signs alone | `Rule21SignatureRouteCompliant`, `Rule21SignatureCompliant` | Requesting and replying parties are separated; each has a distinct in-person exception and mutually exclusive joint/sole signature route. The referenced Act remains opaque. |
| 21(4) | On failure to deliver timeously or sufficiently, requesting party may apply for delivery, dismissal or striking out of defence; court may make appropriate order | `Rule21CourtApplicationAvailable`, `Rule21CourtOrderCompliant` | Failure and application are required before a court order; court power is marked discretionary. |
| 21(5) | At trial conclusion court considers necessity of its own accord; disallows all costs of and flowing from unnecessary request/reply; may order either party to pay wasted costs on attorney-and-client basis or otherwise | `Rule21CostsReviewCompliant`, `Rule21WastedCostsOrderCompliant` | Mandatory disallowance and discretionary wasted-cost power are separate predicates; basis and liable-party conditions are explicit. |

## Executable evidence

- Request lead time: 20 court days from the request date through the day before trial is accepted; 19 is rejected.
- Reply time: 10 court days after request receipt is accepted; 11 is rejected.
- Signature route rejects a non-personal litigant with neither permitted signature route.
- Court order theorem requires failure/insufficient response and an application by the requesting party.
- Own-motion cost theorem derives mandatory disallowance after trial where request or reply was unnecessary.
- The shared calendar engine excludes Saturdays, Sundays and public holidays under the Rule 1 definition. The Rule-specific fixtures use February 2026 dates without an identified public holiday.

## Semantic cautions and remaining closure work

1. The 20-day backward computation excludes the trial date and includes the request date, as represented by the shared backward deadline helper. The convention is documented and testable; an independent legal review of this interpretation remains part of the outstanding audit.
2. The exact status of a qualifying attorney is represented as a supplied proposition, not independently adjudicated; the referenced Act remains opaque.
3. The model separates the requesting and replying parties for the in-person exception. Real-world party identity and representation facts are supplied inputs, not inferred.
4. The court's Rule 21(4) and Rule 21(5) powers remain discretionary. The model does not convert a power to make an appropriate order into an automatic entitlement to a particular remedy.
5. The own-motion duty is represented as a consequence when the trial has concluded and an unnecessary request/reply is identified. The model does not determine factual necessity of a real request.
6. Amendment annotations are not original Gazette page-image proof. No external Act, case, practice directive or other source has been added.

## Acceptance evidence still required

- [x] Add separate negative witnesses for pleadings not closed, fewer than 20 court days before trial, non-necessity, late reply and missing/dual signature routes.
- [x] Add month-end, cross-year, leap-year, public-holiday and invalid-date fixtures for both forward and backward deadlines; Rule 21 periods remain on the ordinary Rule 1 clock and do not inherit Rule 26's pleading-only recess.
- [x] Add negative and positive Rule 21(4) application/remedy witnesses for delivery, dismissal and striking out, including rejection of an order without the applicant's application.
- [x] Add Rule 21(5) countermodels for mandatory request/reply cost disallowance, wasted-cost party, and attorney-and-client/other basis, including rejection of a missing basis.
- [ ] Verify shared public-holiday inputs only against source material already directly indexed in the repository's source documentation.
- [x] Reconcile the legacy `CivilActionSequenceModels.lean` Rule 21 abstraction as a compatibility alias to the canonical date-based model; no parallel elapsed-day shadow model remains.
- [ ] Complete Gazette page-image and historical-version proof only from instruments already directly included in the repository source documentation.
- [x] Run integrated Lean and unfinished-proof/axiom guard: [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796); regenerate exact provenance in commit `34950b082401891daecf501de1f5b4b54b04e7fc`.
- [ ] Run Pages/source-consistency and browser checks against the current documentation commit.

**Source-proof disposition:** the Rule 21 transcription and inline amendment annotations have been reviewed. Rule 21 has 5/5 numbered subrules represented and the listed adversarial/calendar implementation work is complete; it remains 0/1 accepted as an M2 Rule pending holiday-source, Gazette/version and independent-review gates.


## Batched calendar and signature regressions — 31 December 2026

The shared deadline tranche now adds Rule 21 forward/backward leap-year boundary fixtures (including 29 February 2028), exact 10/11-day reply limits, and separate positive witnesses for the litigant-in-person, joint advocate/attorney, and qualifying-attorney-alone routes, plus a negative witness rejecting simultaneous signature routes. The same batch extends Rules 20 and 22 with leap-year deadline boundaries and Rule 26 with a five/six-court-day boundary spanning leap day. These are executable regressions against the existing Gregorian court-day engine; they do not import additional legal sources or treat Rule 26's seasonal pleading exclusion as a general deadline rule.

**Validation:** the corrected full Lean build and unfinished-proof guard passed in [run #52954577349](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52954577349) for commit `c92acac5f3346f222cef9759c0d84fb652090622`. The first run exposed one incorrectly oriented Rule 21 backward-boundary expectation; the request date was corrected against the engine's established convention (trial date excluded, request date included). The later signature-route additions are included in the passing run. Provenance line references were regenerated in `71c66417286171a506072756562b7b63124bf130`; Pages/source/browser validation is pending run #52954907395.


## Cross-year separation from Rule 26 seasonal exclusion — 31 December 2026

Added cross-year tests spanning December 2026–January 2027. Rule 21's 20-court-day backward request window and 10-court-day reply period continue on the ordinary Rule 1 court-day clock; they do not inherit Rule 26's pleading-only 16 December–15 January exclusion. The request and reply boundary witnesses passed in full Lean run #52955329253. This guards against accidentally pausing non-pleading Rule 21 periods.

## Integrated legacy, application and costs regression batch — 1 January 2027

The old `FurtherParticularsRequest` structure in `CivilActionSequenceModels.lean` has been replaced with an abbreviation of `Rule21FurtherParticulars`. Legacy signature, remedy, costs and overall validity names delegate to the canonical date-based predicates. The compatibility example now proves the canonical procedure rather than treating a fixture value as a proof.

Additional adversarial witnesses reject a court order without an application, reject a wasted-cost order without a stated basis, accept the no-unnecessary-costs branch without inventing a wasted-cost order, and accept a permitted alternative costs payer/basis. The date suite also includes 2027 public-holiday intervals, the 2028 leap-year boundary, cross-year separation from Rule 26's pleading-only exclusion and invalid Gregorian dates.

The integrated eight-module Lean build passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`; the exact 4,692-declaration inventory is in `34950b082401891daecf501de1f5b4b54b04e7fc`. Rule 21 remains **Partial** because the qualifying-attorney statute reference remains opaque, Gazette/version proof and independent practitioner review remain outstanding, and the new provenance/documentation head still requires Pages validation.
