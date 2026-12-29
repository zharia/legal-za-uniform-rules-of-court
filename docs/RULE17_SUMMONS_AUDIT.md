# Rule 17 — Summons: clause-by-clause formalisation and source-proof audit

**Status:** Partial — source transcription reviewed; model exists; important procedural sequence and adversarial proof remain incomplete.  
**Permitted source:** `Uniform-Rules-of-Court.md`, Rule 17, lines 1560–1633, including only the amendment annotations printed with the Rule. No other legal source is admitted by this audit.

## Source boundary

The operative wording reviewed is the repository's supplied consolidation. Its own annotations identify the amendments to Rule 17(1)(b), Rule 17(2), Rule 17(3)(a)–(c), Rule 17(3)(f), Rule 17(3) generally, and Rule 17(4). Those annotations are recorded as source metadata, not treated as a substitute for independent page-image proof. No external commentary, legislation, case law, Gazette copy or practice direction has been used.

## Clause register

| Provision | Source requirement | Existing formalisation | Closure assessment |
|---|---|---|---|
| 17(1), chapeau | A claimant may sue out summons or combined summons through the registrar, addressed to the sheriff, informing defendant of the defend/notice sequence | No complete process/actor/issue model identified in the Rule17-specific declarations | Open: model claimant, registrar, sheriff, defendant and process type; distinguish permission to sue out from mandatory content |
| 17(1)(a) | Defendant who disputes and wishes to defend gives notice within the time stated in summons | No Rule17-specific theorem models notice-of-intention-to-defend trigger or summons-stated deadline | Open: model dispute/wish-to-defend conditions and a deadline parameter without inventing a period |
| 17(1)(b) | For a combined summons, plea (with/without reconvention), exception or strike-out application within 20 days after notice of intention to defend | No Rule17-specific model of the 20-day post-notice clock or alternative responsive pleading | Material gap: model the four permitted response forms, combined-summons trigger, notice event and exact 20-day boundary; do not conflate with Rule 19 or Rule 22 deadlines |
| 17(2)(a) | Non-debt/liquidated claim uses Form 10; material facts annexed and comply with Rule 18 | `Rule17SummonsFormCompliant`; positive theorem for Form 10 and particulars | Partial: add explicit negative witnesses for wrong form, absent annexure and Rule 18 non-compliance |
| 17(2)(b) | Debt/liquidated demand uses Form 9 | Existing form selector and positive theorem | Partial: add wrong-form negative witness and confirm no Form 10 annexure condition is imported into this route |
| 17(3)(a) | Acting attorney signs; attorney physical address within 25 km; available postal/fax/e-mail addresses | `Rule17SummonsAddressCompliant` | Partial: supplied propositions do not calculate distance; add conditional-contact negative witnesses and source-linked measurement limitation |
| 17(3)(b) | If no attorney acts, plaintiff signs; physical address within 25 km; available postal/fax/e-mail addresses; either address is for subsequent service | Existing address facts distinguish attorney and self-represented routes, but do not separately prove each recipient/contact branch | Partial: add no-attorney signature/address and independent available-channel witnesses; do not require unavailable channels |
| 17(3)(c) | After (a) or (b), registrar signs/issues; sheriff makes summons returnable to court through registrar | Existing address model contains issue/return booleans | Partial: encode ordering as a sequence; negative cases must reject registrar issue before party-signature/address compliance and a non-sheriff return route |
| 17(3)(d) | Plaintiff may elect subsequent service by a manner other than physical/postal address and state preferred manner | Existing `Rule17ElectronicServiceElection` has an election/preferred-manner implication | Partial: distinguish permission/election from actual service method and add missing-preference negative |
| 17(3)(e) | If action defended, plaintiff may request written consent for both parties' subsequent fax/e-mail exchange/service | Existing election model represents defended action and written request | Partial: add explicit route test for consent where no refusal/failure has occurred; retain written-consent requirement |
| 17(3)(f) | If defendant refuses/fails consent, court may grant consent on plaintiff application, on just/appropriate terms | Existing model and discretionary normative-force theorem | Partial: theorem establishes discretion classification, not a grant; add no-application/no-grant and refusal/failure boundary tests |
| 17(4)(a) | Defendant known name, residence/business; occupation/employment address where known; representative capacity if sued as such | Existing `Rule17SummonsPartyDetails` | Partial: add independent negative witnesses for known occupation, known employment address and representative capacity |
| 17(4)(b) | Plaintiff full names, gender if natural person, occupation, residence/business; representative capacity if applicable | Existing `Rule17SummonsPartyDetails` | Partial: add missing-name, conditional-gender, occupation, address and representative-capacity negatives |

## Model defects and semantic cautions

1. The 20-day response sequence in 17(1)(b) is not represented in the Rule17-specific model. This is a substantive gap, not merely missing documentation.
2. The current address predicates encode 25 km as supplied propositions. They do not calculate distance. No geometric or address-normalisation rule may be invented.
3. Rule 17(3)(c) is currently represented by Boolean facts; the statutory ordering ("after paragraph (a) or (b) has been complied with") needs an explicit transition/ordering invariant.
4. The court's Rule 17(3)(f) power is discretionary. A compliance predicate must not imply that consent is automatically granted.
5. The Rule 17(2)(a) cross-reference to Rule 18 is retained as a dependency on the Rule 18 model; no external source is used to elaborate it.

## Required acceptance evidence

- [ ] Positive and negative witnesses for every conditional branch in 17(1)–(4).
- [ ] Combined-summons response sequence with exactly 20 days accepted and 21 days rejected, measured from the notice event under the repository's Rule 1 time-computation model where applicable.
- [ ] Distinguish a summons from a combined summons; distinguish debt/liquidated from other claims.
- [ ] Prove each available-contact condition independently and preserve the non-availability exception.
- [ ] Prove registrar signature/issue occurs only after party signature and applicable address compliance.
- [ ] Preserve the discretionary nature of 17(3)(f), with no theorem that compels the court to grant consent.
- [ ] Refresh provenance and exact declaration-count guard after any Lean change; run integrated Lean, unfinished-proof/axiom and Pages/source-consistency workflows.
- [ ] Independent clause-by-clause legal review against the permitted source transcription and its printed annotations.

**Source-proof disposition:** transcription and printed amendment annotations reviewed. Original Gazette page-image proof and a complete historical/current version chain are not demonstrated by this audit. Rule 17 remains **Partial**.
