# Rule 8 — provisional sentence: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling source:** `Uniform-Rules-of-Court.md`, Rule 8(1)–(11), lines 1061–1127.  
**Source restriction:** only the Rule 8 transcription and its inline amendment annotations in that document are used. The Right of Appearance in Courts Act and Rule 17 are represented as named cross-references only; their contents are not imported.

## Clause-by-clause register

| Clause | Source requirement | Model status / remaining proof |
|---|---|---|
| 8(1) | Form 3 summons; call to pay or otherwise appear personally/counsel/qualified attorney; appearance day at least 10 days after service; admit or deny liability | Existing models cover Form 3, eligibility, ten-day period, payment/appearance call and appearance capacity. Integrate call/appearance with summons and prove conditional appearance route. |
| 8(2) | Registrar issues summons; Rule 17(3) and (4) apply mutatis mutandis | Existing issuance model records both. Rule 17 remains a cross-reference; do not import its content. |
| 8(3) | Copies of all claim-founding documents annexed and served with summons | Existing issuance and integrated coherence model; add negative witnesses for each omitted document/annexure/service condition. |
| 8(4) | Plaintiff sets down before noon on the court day but one preceding hearing | Existing set-down model; prove noon boundary and preceding-court-day semantics without substituting calendar-day arithmetic. |
| 8(5) | Defendant may appear in stated capacities, admit/deny, and may deliver a grounds affidavit by noon on the court day but one preceding appearance; plaintiff receives reasonable reply opportunity | Existing response and integrated models; affidavit remains optional and reply opportunity conditional on delivery. Add boundary/negative tests. |
| 8(6) | Final judgment may follow admission at hearing, or prior registrar-filed signed admission witnessed by defendant's attorney not acting for opposite party, or if not so witnessed, verified by affidavit | Existing admission model; add branch tests rejecting unwitnessed and unaffidavited admission and opposing-party attorney witness. |
| 8(7) | Court may hear oral evidence on authenticity of defendant/agent signature or authority of agent | Canonical model correctly treats this as discretionary. A legacy predicate incorrectly makes election a compliance requirement whenever an issue exists; correction recorded below. |
| 8(8) | If provisional sentence refused, court may order plea within stated time and may make just costs order; subsequent pleading/trial rules apply mutatis mutandis | Existing refusal model captures discretionary plea/costs and stated time. Add permission/conditionality tests; preserve cross-reference identity only. |
| 8(9) | On defendant's demand, plaintiff furnishes security de restituendo satisfactory to registrar against payment under judgment | Existing security-demand model; add negative test absent demand and ensure registrar satisfaction is explicit. |
| 8(10) | Entry into principal case only after payment of judgment and taxed costs, or plaintiff's failure on demand to furnish security | Existing gateway and integrated case; verify both branches and reject partial payment/security not demanded. |
| 8(11) | Entitled and wishing defendant gives notice within two months; summons becomes combined summons; plea within 10 days thereafter; failure of either makes provisional sentence ipso facto final and plaintiff security lapses | Existing sequence model; add exact boundary and independent default-branch tests, and ensure only an entitled/wishing defendant enters. |

## Specific semantic correction

The legacy `Rule8CourtMayHearOralEvidence` predicate required the court to elect to hear evidence whenever signature or authority was disputed. That converts a permission into a duty. It has been changed to represent the source's permission gateway; the separate canonical `MayHearRule8OralEvidence` records the court's election where it exercises that power.

## Source/version proof boundary

Rule 8(1), (5), (6), (7), (10) and (11) carry inline amendment annotations in the supplied transcription. Those annotations identify instruments and dates but do not themselves establish Gazette page text or complete historical versions. No outside Gazette, Act, case, commentary or web source has been added. The Right of Appearance in Courts Act and Rule 17 remain opaque named cross-references.

## Acceptance gates

1. Integrated summons-call and appearance semantics.
2. Correct discretionary semantics for Rule 8(7).
3. Positive, negative and boundary witnesses for temporal, filing, admission, security and principal-case branches.
4. Clause-to-predicate provenance for Rules 8(1)–(11).
5. Amendment/version proof limited to the repository's documented corpus.
6. Integrated Lean build, unfinished-proof/axiom guard, provenance and Pages checks.
7. Independent source-to-model review.

**Status: Partial.** The model is broad and integrated, but these gates remain open.


## Executable model update — 29 December 2026

The legacy Rule 8(7) predicate in `lean/RuleSpecificModels.lean` has been corrected. `Rule8CourtMayHearOralEvidence` now expresses the permission gateway (signature/authenticity or agent-authority issue), while `Rule8CourtExercisesOralEvidencePower` separately records actual exercise. The theorem `rule8_legacy_evidence_permission_does_not_require_exercise` witnesses the distinction. The integrated Rule 8(7) model already classifies the power as discretionary.

The provenance inventory has been refreshed to 3,611 declarations, including the three previously unindexed Rule 14 integrated proceedings theorems. The Rule 14 integrated validity predicate was also repaired to include its entity-kind invariant explicitly. The integrated Lean build and unfinished-proof/axiom guard passed in [run #52612063211](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612063211). The 3,611-declaration provenance/source consistency and Pages checks passed in [run #52612110782](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612110782).
