# Rules 20–27 — pleading sequence: rule-by-rule formalisation and source-proof audit

**Status:** Partial across all eight Rules. Existing Lean declarations are concentrated in the legacy CivilActionSequenceModels module; these are not yet a complete clause-by-clause proof of the source text.  
**Permitted source:** Uniform-Rules-of-Court.md, Rules 20–27, lines 1784–2004, and Rule 1's court-day/time-computation text at lines 310–357, including only amendment annotations printed in the source transcription. No other legal authority is admitted.

## Rule 20 — Declaration (source lines 1784–1800)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 20(1) | Debt/liquidated demand; notice to defend received; not a combined summons; plaintiff delivers declaration within 15 days of receipt | DeclarationRequirement has claim class, combined-summons flag, notice received, days after receipt and delivery | Timing is a supplied integer rather than a Rule 1 court-day calculation; add 15/16 court-day boundaries |
| 20(2) | Declaration states nature of claim, legal conclusions deducible from pleaded facts and prayer for relief | Three fields in ValidDeclaration | Present at high level; add independent missing-field negatives and ensure conclusions derive from stated facts rather than an ungrounded Boolean |
| 20(3) | Several distinct claims founded on separate/distinct facts must be stated separately and distinctly | distinctClaimsSeparatelyStated is currently required whenever a declaration is delivered | Overconstraint: make separate statement conditional on there being several distinct claims founded on separate/distinct facts |

## Rule 21 — Further particulars (source lines 1801–1830)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 21(1) | Further particulars shall not be requested except within subrules (2)–(4) | No default prohibition model | Add a general prohibition/exception gateway |
| 21(2) | After close of pleadings; request at least 20 days before trial; only strictly necessary particulars; reply within 10 days after receipt | FurtherParticularsRequest covers close, days before trial, strict necessity, request and 10-day reply | Timing is supplied integer; add Rule 1 court-day boundaries and request/reply trigger |
| 21(3) | Request and reply signed by advocate and attorney, or sole qualifying right-of-appearance attorney; exception for litigant in person | No signature model | Add mutually exclusive signature routes and personal litigant exception |
| 21(4) | Failure to deliver timeously or sufficiently permits application for delivery, dismissal of action or striking out defence; court may make appropriate order | No failure/remedy model | Add failure/sufficiency distinction, applicant choice and discretionary court order |
| 21(5) | At trial end court considers necessity; disallows costs of unnecessary request/reply; may order wasted costs on attorney-client basis or otherwise | No costs model | Add mandatory disallowance and discretionary wasted-cost order; do not conflate with ordinary costs |

## Rule 22 — Plea (source lines 1831–1867)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 22(1) | After notice to defend: 20 days after declaration service, or 20 days after notice for combined summons; plea with/without reconvention or exception with/without strike-out application | PleaContent has no deadline or response-kind field | Add trigger-specific 20-court-day deadline and typed alternatives |
| 22(2) | Answer all material facts by admission, denial, confession-and-avoidance, or stating what is not admitted and to what extent; state material defence facts clearly/concisely | PleaContent uses broad Booleans | Decompose answer classes and require qualification extent where not admitted; add field-specific negatives |
| 22(3) | Allegation not stated to be denied or admitted is deemed admitted; necessary explanation/qualification of denial stated | DeemedAdmitted takes a single Bool; explanation field exists | Model per-allegation answer status and qualified-denial trigger, not a global Bool |
| 22(4) | Reconvention that may extinguish claim permits request to postpone judgment on extinguishable part; postponement follows unless court otherwise orders; non-extinguished part may be dealt with where no other defence; court may make other order | No model | Add extinguishable portion, postponement request/default consequence, court override and non-extinguished remainder route |
| 22(5) | Failure under 22(2) or (3) is irregular step; other party may act under Rule 30 | No consequence predicate | Add breach-to-irregular-step theorem; Rule 30 remains opaque |

## Rule 23 — Exceptions and applications to strike out (source lines 1868–1910)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 23(1) chapeau | Vague/embarrassing or lacks necessary averments; exception within subsequent-pleading period; registrar set-down within 15 days after exception | VaguePleadingException covers ground and exception within subsequent pleading period | Add 15-day set-down condition |
| 23(1)(a) | Vague/embarrassing exception: notice within 10 days of receipt; opportunity to remove within 15 days | Existing notice/opportunity fields | Add actual trigger dates and boundary tests |
| 23(1)(b) | Exception within 10 days after reply received, or within 15 days after reply due | Existing model has only broad subsequent-pleading-period field | Add reply-received/reply-due alternatives and correct deadline trigger |
| 23(2) chapeau | Scandalous, vexatious or irrelevant averments; strike-out application within subsequent-pleading period; set down within five days after relevant affidavit deadline/filing | No strike-out model | Add distinct strike-out route and both set-down branches |
| 23(2)(a) | Notice within 10 days of receipt; opportunity to remove within 15 days | No model | Add notice/removal gateway and boundaries |
| 23(2)(b) | Court may not grant unless applicant will be prejudiced if relief refused | No prejudice gate | Add mandatory prejudice precondition and discretionary grant |
| 23(3) | Exception grounds clearly and concisely stated | ExceptionGround only lists grounds | Add clarity/conciseness field |
| 23(4) | No plea, replication or other pleading over necessary after exception or strike-out application | No model | Add pleading-over suspension consequence |

## Rule 24 — Claim in reconvention (source lines 1911–1940)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 24(1) | Counterclaim with plea; material facts comply with Rules 18 and 20; later delivery only by plaintiff agreement or court leave; separate document or headed section; no need to repeat party names/descriptions | Reconvention has timing, material facts and broad compliance | Add document/heading form and exact later-delivery gateway; keep Rules 18/20 as model dependencies |
| 24(2) | Defendant entitled to sue other person and plaintiff jointly/severally/separately/alternatively; court leave; court-directed manner/terms | ThirdPartyReconvention only requires other person and court leave | Add entitlement, plaintiff joinder and mode/terms |
| 24(3) | Further title corresponding to action against counterclaim defendants; all later pleadings bear title, subject to Rule 18(2) proviso | No model | Add title and continuing-title fields; Rule 18 proviso opaque unless directly modelled |
| 24(4) | Conditional counterclaim if claim or defence in convention fails | No model | Add conditional counterclaim trigger |
| 24(5) | Failure to comply with Rule 24 is irregular step; Rule 30 route | No consequence predicate | Add breach-to-irregular-step theorem; Rule 30 opaque |

## Rule 25 — Replication and plea in reconvention (source lines 1941–1969)

| Clause | Source requirement | Existing model | Gap / acceptance work |
|---|---|---|---|
| 25(1) | Where necessary, replication and plea to reconvention within 15 days after service of plea; plea to reconvention complies with Rule 22 | ReplicationTiming covers 15-day replication and delivery | Add separate plea-in-reconvention response and Rule 22 dependency |
| 25(2) | No mere joinder of issue or bare denial required; issue deemed joined and pleadings closed under Rule 29(1)(b) | No model | Add no-need and deemed-closure route |
| 25(3) | Joinder of issue permitted; allegations not specifically addressed operate as denial of every material fact | No model | Add scope of deemed denial |
| 25(4) | Plaintiff in reconvention may replicate within 10 days after plea in reconvention, subject to 25(2) | Timing field exists | Add necessity/25(2) condition and correct trigger |
| 25(5) | Further pleadings may be delivered within 10 days after previous pleading, subject to 25(2), using customary names | No model | Add optional further-pleading timing and designation |

## Rule 26 — Failure to deliver pleadings / barring (source lines 1970–1983)

- Rule 26 distinguishes automatic barring for a missed replication/subsequent pleading deadline from the five-day notice procedure for other pleadings.
- The 16 December–15 January inclusive exclusion applies to time allowed for delivery of any pleading.
- Existing PleadingDefault uses an arbitrary recessDaysExcluded integer and adds it to daysAfterNotice. This is not a source-derived calendar calculation.
- Existing model also makes any agreed further period an absolute bar to barring, even if that agreed period has elapsed. Replace with an explicit agreed-period-expired fact or computed period.
- Required: compute five court days using the Rule 1 calendar engine plus Rule 26 seasonal exclusion; prove automatic and notice routes separately; test 5/6-day boundaries, vacation crossing, agreed extension expiry and timely delivery.

## Rule 27 — Extension of time, removal of bar and condonation (source lines 1984–2004)

- Existing Rule27Relief covers application on notice, no party agreement, good cause and court grant.
- Rule 27(2) permits extension after expiry and permits court to recall, vary or cancel consequences of expiry; absent.
- Rule 27(3) separately permits condonation of any non-compliance on good cause; absent.
- Rule 27(4) permits revival of a rule nisi discharged by applicant's default of appearance, and court may direct no re-service; absent.
- Required: distinguish extension/abridgement, post-expiry relief, consequence reversal, condonation and rule nisi revival; preserve judicial discretion and terms.

## Cross-rule and source-proof constraints

1. All references to Rules 1, 6, 18, 20, 22, 29 and 30 are internal cross-references; do not import their contents from outside the repository source documentation.
2. Every day-based deadline must use the Rule 1 court-day definition and the explicit Rule 26 vacation exclusion where applicable. Do not treat raw integer inputs as computed date proofs.
3. Rule 30 and the Right of Appearance in Courts Act remain opaque cross-references unless their operative text is directly included in the repository's Uniform Rules source documentation.
4. Printed amendment annotations in Uniform-Rules-of-Court.md are the only admitted amendment metadata. Primary Gazette page-image proof and complete historical/current version reconciliation remain open.

**Acceptance status:** Rules 20–27 remain Partial. This audit is the clause-level outstanding-work register; it does not treat the existing legacy models as complete legal formalisation.
