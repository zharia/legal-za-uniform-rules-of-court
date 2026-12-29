# Rule 8 — provisional sentence: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling text:** `Uniform-Rules-of-Court.md`, “Rule 8 — Provisional sentence” (lines 1061–1127).  
**Source boundary:** this audit uses only the Rule 8 transcription and inline amendment annotations in the supplied Uniform Rules source document. The Right of Appearance in Courts Act, 1995 and Rule 17 are retained as references named by Rule 8; no substantive contents of those instruments are imported.

## Disposition

**Status: Partial.** Rule 8 has extensive clause-level predicates and an integrated `Rule8IntegratedCase` model. It covers the Form 3 summons, registrar issuance, Rule 17 cross-reference, founding documents, set-down, defendant response, admission, signature evidence, judicial discretion, refusal, security, principal-case entry and finality. The principal residual risk is model duplication: several early Rule8-specific structures overlap with the later canonical integrated model. The audit requires one authoritative semantic path and explicit source-to-predicate coverage.

## Clause-by-clause closure register

| Clause | Source requirements | Current model / closure work |
|---|---|---|
| 8(1) | Where law permits provisional sentence, Form 3-like summons calls for payment or appearance to admit/deny liability; appearance date at least 10 days after service; defendant may appear personally, by counsel or by an attorney with the stated right of appearance | Existing `ProvisionalSentenceSummons` and `Rule8DefendantResponse` model eligibility, Form 3, 10-day interval and qualified appearance. Explicitly model the summons' pay-or-appear alternatives and preserve the Right of Appearance Act as a named cross-reference only. |
| 8(2) | Summons issued by registrar; Rule 17(3) and (4) apply mutatis mutandis | Existing issuance and integrated coherence predicates. Verify both Rule 17 subrules remain separate and do not import their contents beyond the Rule 17 source material already documented. |
| 8(3) | Copies of all documents founding the claim annexed and served with summons | Existing copy/annex/service predicates. Ensure “all” is represented without an unstated document-count limit. |
| 8(4) | Plaintiff sets down before noon on court day but one preceding hearing | Existing plaintiff set-down predicate; add exact noon/court-day boundary witnesses if not already present. |
| 8(5) | Defendant appears to admit/deny; may deliver affidavit setting out grounds disputing liability by noon on court day but one before appearance; plaintiff receives reasonable opportunity to reply | Existing defendant response and defence predicates. Preserve the discretionary “may” and the separate reply-opportunity condition. |
| 8(6) | Court may give final judgment if liability admitted at hearing or prior admission filed with registrar, signed by defendant and witnessed by attorney acting for defendant and not opposite party, or otherwise verified by affidavit | Existing admission model has both routes and the witness/affidavit alternative; verify prior admission is actually filed and signed. Court power remains discretionary. |
| 8(7) | Court may hear oral evidence on authenticity of defendant/agent signature or authority of agent | Existing signature-evidence and oral-evidence discretion models; ensure issue and election are distinct and not mandatory. |
| 8(8) | If provisional sentence refused, court may order plea within stated time and make just costs order; ordinary pleading/trial rules thereafter apply mutatis mutandis | Existing refusal model; preserve discretionary plea/costs orders and the Rule-text cross-reference. |
| 8(9) | On demand, plaintiff furnishes security de restituendo satisfactory to registrar against payment of amount due under judgment | Existing security-demand model; test demand, payment and registrar satisfaction as separate conditions. |
| 8(10) | Entry into principal case only after judgment amount and taxed costs paid, or plaintiff fails to furnish due security under (9) on demand | Existing principal-case gateway explicitly separates payment from security-default route; ensure security failure cannot be inferred without demand. |
| 8(11) | Entitled defendant wishing to enter principal case gives notice within two months of provisional sentence; summons deemed combined summons; plea within 10 days thereafter; failure of notice or plea makes sentence ipso facto final and security lapses | Existing principal-case sequence model and integrated coherence predicates; verify both deadline boundaries and finality/security-lapse consequences. |

## Canonical-model and duplication audit

The source contains multiple generations of Rule 8 declarations. The integrated model uses `ProvisionalSentenceSummons`, `Rule8IssuanceAndDocuments`, `Rule8PlaintiffSetDown`, `Rule8DefendantResponse`, `ProvisionalSentenceDefence`, `ProvisionalSentenceAdmission`, `ProvisionalSentenceSignatureEvidence`, `ProvisionalSentenceRefusal`, `Rule8RestitutionSecurityDemand`, `Rule8PrincipalCaseGateway`, `Rule8PrincipalCasePleadingSequence` and `PrincipalCaseEntry`. Earlier declarations such as `Rule8ProvisionalSentenceSummons`, `Rule8SetDownAndDefence`, `Rule8AdmissionForFinalJudgment` and `Rule8RefusalAndSecurity` overlap these components. They must either be explicitly classified as legacy/non-canonical or consolidated without losing any source-backed semantics. No result may rely on conflicting duplicate predicates.

## Source/version proof

The Rule 8 transcription contains amendment annotations for subrules (1), (5), (6), (7), (10) and (11). These identify instrument references and effective dates but do not, by themselves, prove Gazette page wording or historical versions. Reconcile only against the repository's documented Uniform Rules source records. The Right of Appearance in Courts Act and Rule 17 are named cross-references; their substantive contents are not imported from outside the documented corpus.

## Acceptance gates

1. One canonical integrated Rule 8 semantic model; duplicate/legacy declarations explicitly classified or consolidated.
2. Complete subrule-to-predicate mapping for 8(1)–(11), including the discretionary powers and all conditional gateways.
3. Positive, negative and boundary witnesses for 10 days, noon set-down/affidavit deadlines, admission witness/affidavit routes, security demand, payment, two-month notice, 10-day plea and ipso facto finality.
4. Exact declaration-to-clause provenance and version qualification.
5. Integrated Lean build, unfinished-proof/axiom guard, provenance guard and Pages/source checks.
6. Rule 8 remains **Partial** until every gate is evidenced.

## Outstanding tasks

- Add the explicit summons pay-or-appear alternative and separate appearance capacities.
- Audit and classify overlapping legacy structures; ensure the integrated case is the only authoritative Rule 8 aggregate.
- Add precise boundary witnesses for all deadlines and the security/entry/finality alternatives.
- Verify coherence between admission, refusal, oral-evidence, security and principal-case components.
- Complete source-page/version proof and independent review using only the documented source corpus.


## Executable refinement — 29 December 2026

A new canonical integrated component now explicitly models the Rule 8(1) summons call for payment of the claimed amount or, failing payment, appearance to acknowledge or contest liability. The defendant appearance route is typed as personal appearance, counsel, or an attorney with the right of appearance specified by the Rule's statutory cross-reference. The new components are included in `Rule8IntegratedCase`, and coherence links the typed appearance to the response model.

The initial build was blocked by the repository's proof-placeholder grep matching the ordinary word “admit” in a new comment. The comment was rephrased; the corrected integrated Lean build and unfinished-proof/axiom guard passed in [run #52604293787](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52604293787), commit `b544b85495b4dc9863095ca72e3dce0c3d4849d1`. The 3,594-declaration provenance/Pages check passed in [run #52604783062](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52604783062). The Right of Appearance in Courts Act is not imported. Earlier parallel Rule 8 declarations remain classified as legacy/overlapping until consolidation is completed.
