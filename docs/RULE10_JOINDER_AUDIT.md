# Rule 10 — joinder, trial disposition, costs and separate trials audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, Rule 10(1)–(5) (lines 1135–1191).  
**Source boundary:** this audit uses only Rule 10 in the supplied Uniform Rules transcription. No case law, external procedural commentary or other authority is imported.

## Disposition

**Status: Partial.** The repository has detailed Rule 10 models for plaintiff/defendant joinder, causes of action, trial disposition, costs and separate trials. Direct comparison exposed a material overrestriction: the plaintiff-joinder predicate requires every proposed plaintiff to be separately entitled to sue, whereas Rule 10(1) says “any one or more” of them must be entitled. The model also omits the expressly enumerated joinder relationship modes and some express cost-order consequences.

## Clause-by-clause closure register

| Clause | Source requirement | Current model / required correction |
|---|---|---|
| 10(1) | Each proposed plaintiff has a claim; claims may be joint, joint and several, separate or alternative; same defendant(s); any one or more proposed plaintiffs would be entitled to sue separately; substantially same question of law/fact; conditional joinder if another plaintiff's claim fails | Existing model captures claims, same defendants, common question and conditional joinder, but incorrectly requires each plaintiff to be separately entitled. Change to “one or more”. Type the four relationship modes. |
| 10(2) | A plaintiff may join several causes of action in the same action | Existing cause-joinder predicate is present; add explicit boundary witness for multiple causes. |
| 10(3) | Several defendants may be sued jointly, jointly and severally, separately or alternatively where the question between defendants/any defendant and plaintiff(s) is substantially the same | Existing model captures same-question gateway; type the four relationship modes. |
| 10(4), disposition | At conclusion of joined trial, judgment for parties entitled to relief or absolution from instance; just costs order | Existing model requires judgment OR absolution. Refine so the outcomes can coexist where different joined parties have different dispositions. |
| 10(4)(a) | Unsuccessful joined plaintiff may be ordered to pay any other party costs occasioned by joinder | Existing model has unsuccessful plaintiff and joinder costs; add the other-party recipient condition. |
| 10(4)(b)(i) | Successful/absolved defendant may recover costs from plaintiff | Existing model present. |
| 10(4)(b)(ii) | Unsuccessful defendants may be jointly and severally liable to successful defendant; one paying absolves others; excess over pro rata share recoverable from others; plaintiff may bear unrecovered shortfall if successful defendant cannot recover from unsuccessful defendants | Existing model captures joint/several and pro-rata/shortfall conditions; make the one-paying-absolves-others consequence explicit. |
| 10(4)(c) | Defendants against whom judgment is given may be jointly and severally liable for plaintiff costs; one paying absolves others; excess over pro rata share recoverable | Existing model captures joint/several and pro-rata recovery; make the one-paying-absolves-others consequence explicit. |
| 10(5) | On any party's application at any time, court may order separate trials for some/all causes or parties and make a further order | Existing model present; preserve discretionary force and test application/time/scope branches. |

## Acceptance gates

1. Correct “any one or more” plaintiff entitlement condition.
2. Explicit four-way joinder relationship modes for plaintiffs and defendants.
3. Trial disposition supports judgment and absolution where appropriate, without forcing a false exclusive choice.
4. Every express cost-order consequence in 10(4)(a)–(c) has a distinct predicate.
5. Positive, negative and boundary witnesses for joinder gateways, conditional joinder, cost allocation and separate-trial discretion.
6. Exact declaration-to-clause provenance and integrated Lean/Pages checks.
7. Rule 10 remains **Partial** until source/version proof and independent review are complete.

## Outstanding tasks

- Replace the overrestrictive “each plaintiff separately entitled” predicate with “one or more proposed plaintiffs entitled”.
- Type the joint/joint-and-several/separate/alternative relationship alternatives.
- Refine trial disposition and the one-paying-absolves-others cost consequences.
- Add adversarial witnesses for each clause and cost route.
- Reconcile Rule 10's source/version status only against the repository's existing source documentation.


## Executable correction — 29 December 2026

The Rule 10 model now:
- uses the source's “one or more” entitlement test for proposed plaintiffs rather than requiring every plaintiff to be separately entitled;
- gives plaintiff and defendant joinder a typed four-way relationship mode (joint, joint and several, separate, alternative);
- separates parties entitled to judgment from parties for whom absolution is appropriate, allowing both outcomes where the joined action requires them;
- records the other-party recipient of joinder costs; and
- makes the one-paying-absolves-others consequence explicit for both defendant-cost and plaintiff-cost joint/several orders.

Positive/negative witnesses have been added for the corrected entitlement and cost consequences. The corrected model passed the integrated Lean build and unfinished-proof/axiom guard in [run #52605772633](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52605772633), commit `ea763df0755799ff3125c8b560f8a8d4487ec003`. The exact 3,597-declaration provenance inventory has been regenerated; Pages/provenance validation is pending.


## Cost-branch proof refinement — 29 December 2026

Added four explicit Lean theorems to `lean/RuleSpecificModels.lean`:

- Recovery of excess costs by a successful defendant requires the authorised joint-and-several unsuccessful-defendant order and actual payment above the pro-rata share.
- A plaintiff shortfall order requires the successful defendant's inability to recover the whole costs from unsuccessful defendants.
- The Rule 10(4)(c) joint-and-several plaintiff-cost route preserves the one-paying-defendant discharges the others consequence.
- Contribution of excess plaintiff costs requires actual overpayment above the pro-rata share.

The integrated Lean build and unfinished-proof/axiom guard passed in [run #52612719314](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612719314). The provenance inventory has been extended to 3,615 declarations; Pages/source consistency and exact declaration provenance passed in [run #52613022255](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52613022255). Rule 10 remains Partial pending further adversarial branch tests and source/version proof.
