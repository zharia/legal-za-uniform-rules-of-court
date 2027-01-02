# Rule 27 — Extension of time, removal of bar and condonation: clause-by-clause formalisation audit

**Status:** Partial — agreement and court-application routes are separated; court relief is scoped to a time limit prescribed by the Rules or an order; good-cause, post-expiry, expiry-consequence, condonation and rule nisi revival gateways are represented. Form 17 late replies and Form 26 late opposition now have explicit Rule 27(3) condonation bridges and Rule 27(1)–(2) late-extension/expiry-consequence bridges; the Rule 26 automatic-bar state now has an explicit Rule 27(2)/(3) relief bridge; exhaustive term/order alternatives and further adversarial cases remain open.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 27, lines 1984–2005, including only the inline amendment annotations printed in that transcription. No other legal authority is admitted.

## Source boundary

Rule 27(3) records the inline substitution by GNR 235 in G. 1375, effective 18 February 1966. Rule 27(4) records the inline insertion by GNR 2164 and GNR 2642, with the stated effective dates. Rule 27(1)–(4) are modelled only from the supplied Rule 27 transcription. Rule 26 is referenced only where the surrounding model describes the consequence of a pleading bar; no outside source is used.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 27(1) | In absence of party agreement, court may on application on notice and good cause extend or abridge time prescribed by Rules or court order, on terms it considers appropriate | `Rule27TimeReliefPermitted`, `Rule27TimeReliefOrderCompliant`, `rule27_party_agreement_excludes_rule27_one_court_route` | Party agreement is a negative gateway condition for the Rule 27(1) court route; it is not represented as a Rule 27 court-order route. Court relief requires absence of agreement, covered time-limit source, notice and good cause. Court power is marked discretionary. The terms on which a particular order is made remain a supplied judicial outcome. |
| 27(2) | Extension may be granted after expiry; court may recall, vary or cancel expiry consequences | `Rule27LateExtensionPermitted`, `Rule27ExpiryConsequencesAdjustmentAvailable`, `Rule27ExpiryConsequencesAdjustmentCompliant` | Post-expiry application and extension order are both required before expiry consequences can be adjusted. Recall/variation/cancellation is discretionary. |
| 27(3) | Court may condone any non-compliance on good cause shown | `Rule27CondonationPermitted`, `Rule27CondonationOrderCompliant` | Non-compliance and good cause are explicit prerequisites; court power is discretionary. |
| 27(4) | After rule nisi discharged by applicant's default of appearance, court or judge may revive it and direct that revived rule need not be served again | `Rule27RuleNisiRevivalPermitted`, `Rule27RuleNisiRevivalOrderCompliant` | Revival requires prior discharge by applicant default. A no-reservice direction is conditional on revival. Power is discretionary. |

## Theorem evidence

- A court extension/abridgement order requires absence of party agreement, a covered time-limit source, notice and good cause.
- Where the parties have agreed, the Rule 27(1) court route is excluded. The model does not infer the independent legal effect of that agreement.
- A late extension is permitted after original expiry when the ordinary court-relief gateway is met.
- Expiry-consequence recall, variation or cancellation requires a late extension route and a court extension/abridgement order.
- Condonation requires non-compliance and good cause.
- Revival requires discharge of the rule nisi by the applicant's default of appearance.
- A direction that the revived rule need not be served again requires revival.

## Semantic cautions and remaining closure work

1. The model does not decide whether good cause exists; it records the required proposition.
2. Party agreement is modelled only as the condition that excludes the Rule 27(1) court route. The rule does not specify the agreement's content or independently state that agreement itself is a court order; no such legal effect is inferred.
3. The court's chosen terms under Rule 27(1), and the precise form of recall, variation or cancellation under (2), remain judicial-outcome inputs rather than invented mandatory terms.
4. The Rule 27(2) expiry adjustment is conditioned on a late extension/abridgement order. Whether a particular consequence is recallable, variable or cancellable remains for the court's order.
5. Rule 27(3) does not prescribe an application-notice gateway in its text; the model therefore does not import Rule 27(1)'s notice condition into condonation.
6. Rule 27(4) is limited to a rule nisi discharged by default of appearance by the applicant. The model does not infer other grounds for revival.
7. Inline amendment annotations do not establish Gazette page-image proof or a complete historical text chain.

## Acceptance evidence still required

- [x] Add positive and negative witnesses for party agreement excluding the court route versus a valid court application; missing scope, notice or good cause; pre-expiry/post-expiry; separate recall, variation and cancellation outcomes; optional terms; condonation; revival and no-reservice.
- [x] Add Form 17 late-reply and Form 26 late-opposition bridges to Rule 27(3), with positive good-cause/court-condonation and negative no-good-cause witnesses. The positive fixture confirms that Rule 27(3) does not import Rule 27(1)'s notice gateway.
- [x] Add Form 17 and Form 26 late-extension bridges under Rule 27(1)–(2), with positive actual-order routes and negative application-only/no-good-cause witnesses.
- [x] Add a cross-rule test showing how a Rule 26 bar can be addressed through the Rule 27 extension/condonation routes without treating either as automatic: late extension plus an expiry-consequence order, or actual good-cause condonation; an application alone does not lift the bar.
- [x] Add typed time-limit origins for a period prescribed by the Rules, a period fixed by court order, and a period fixed by an extension/abridgement order; positive witnesses cover the latter two and the existing suite covers the Rules route; an explicit outside-scope constructor is rejected.
- [x] Add explicit tests for optional court terms (no terms imposed, terms imposed and complied with, terms imposed but not complied with) and distinct recall, variation and cancellation outcomes without treating any as mandatory.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [x] Run the full Lean, unfinished-proof/axiom, provenance, Pages/source-consistency and browser acceptance suite after the latest Rule 27 changes: Lean #1543 and Pages #3144 passed on implementation code commit 337fcd1e0e2c950230004937c1942d98bf4ae725.

**Source-proof disposition:** Rule 27's supplied transcription and its inline amendment annotations have been reviewed. Rule 27 remains **Partial** pending remaining adversarial term/order witnesses and source-version proof; the Form 17/Form 26 and Rule 26 bar integrations are now validated by Lean #1546 and Pages #3174.


## Form 17/Form 26 late-response integration — 1 January 2027

The new bridge predicates Form17Rule43LateReplyCondonationRouteCompliant and Form26Rule70LateOppositionCondonationRouteCompliant connect the form-specific late-response states to Rule27CondonationOrderCompliant. Both require the non-compliance to be identified, actual court condonation and good cause. The positive Rule 27(3) fixture sets noticeOfApplication to False to guard against incorrectly importing Rule 27(1)'s notice gateway into Rule 27(3). Four regression theorems cover the Form 17 and Form 26 positive/negative cases. The Rule 26 automatic-bar state remains a distinct, outstanding integration target.


## Rule 26 automatic-bar integration — 1 January 2027

The new Rule26BarRule27ReliefCompliant and Rule26BarLiftedByRule27Relief predicates compose Rule26AutomaticBar with the existing Rule 27 order predicates. A bar is treated as relieved only when the Rule 27(2) route has a compliant post-expiry extension and actual expiry-consequence order, or the Rule 27(3) route has an actual condonation order supported by non-compliance and good cause. Four regressions accept both valid remedial routes and reject (a) an application without an order and (b) condonation without good cause. The model does not treat an application as a bar-lifting event and does not decide judicial discretion.


## Form 17/Form 26 Rule 27(1)–(2) late-extension integration — 1 January 2027

The new predicates Form17Rule43LateReplyExtensionRouteCompliant and Form26Rule70LateOppositionExtensionRouteCompliant require an actual extension/abridgement grant, application after expiry, Rule 27(1)'s covered-time-limit/notice/good-cause gateway and a compliant Rule 27(2) expiry-consequence order. Six regressions cover both positive routes and reject application without order and order without good cause for each form. These are distinct from the Rule 27(3) condonation predicates. The combined Form 17/Form 26 Rule 27(1)–(3) tranche passed the full eight-module Lean build and unfinished-proof/axiom guard in run #1546 and Pages provenance/legal-source/browser checks in run #3174.


## Rule 27 optional terms and expiry-consequence alternatives — 2 January 2027

The extension/abridgement model now represents recall, variation and cancellation as three separate court outcomes rather than collapsing variation and cancellation into one Boolean. Court-imposed terms are optional; where the model records that terms were imposed, the terms must be complied with. Regressions cover variation alone, cancellation alone, recall with complied-with terms, cancellation with imposed but uncomplied-with terms, and a general extension order with terms imposed/complied versus imposed/not complied. The model continues to require the post-expiry extension route and actual court order before an expiry consequence can be adjusted. Lean run #1743 is the acceptance gate for this code batch; provenance line references were refreshed in commit e9e5a74703ddc280ad98a3e181c5ca6771d0cf93.


## Rule 27 typed time-limit origins — 2 January 2027

Replaced the undifferentiated in-scope Boolean with Rule27TimeLimitSource: prescribed by the Rules, fixed by court order, fixed by an extension/abridgement order, or outside scope. The first three are accepted source classes; outside scope is rejected. Added positive witnesses for court-order and extension/abridgement-order origins. This preserves Rule 27(1)'s three express time-limit origins without treating an arbitrary deadline as covered. Code commit 689494a7ad83d623bf8c297932515b7446e8c8b8; provenance commit 925eb0376d6fc496296252422ccf63c63ec6b3b6; Lean/Pages validation pending.


The Rule 27(1) order predicate now independently enforces optional terms: no terms are required if none are imposed; terms are mandatory only when the court imposes them. The theorem rule27_extension_order_enforces_terms_only_when_imposed exposes this condition. Code commit f53327a18c215a58a7e2d44d6ac91ce9ddf03bf2; provenance commit 0ecad95bf9785ef4eecaef8aa0c5e6e10774233c.
