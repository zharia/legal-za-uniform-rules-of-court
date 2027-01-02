# 2 January 2027 — GN 7648/2026 seat boundaries and transition

## 2 January 2027 — Rule 69 separate general/additional-practitioner scale correction

The pricing bridge now distinguishes the Rule 67A(3)(a) general scale from the separate additional-practitioner scale specified under Rule 67A(4)(b). For a single-practitioner fee the general order scale applies, defaulting to Scale A when omitted. For an additional-practitioner fee the claimed Rule 69 scale must match the separate Rule 67A(4)(b) indication. Added one positive and one negative cross-rule witness for this distinction.

**Final direct pricing evidence:** 17/17 examples; 2/2 pricing/scale theorems; 3/3 scale-rate constants; 3/3 fee-at-ceiling positives; 3/3 over-ceiling rejections; 1/1 application scale match and 2/2 application rejections; 2/2 single-practitioner general/default scale cases; 1/1 additional-practitioner scale match and 1/1 mismatch rejection. The exact eight-module inventory is 5,048 declaration occurrences / 5,046 unique keys.

Code: `cfccc35128935716a72916b3c69f108a1b57b4d1`. Provenance: `2b6ac72053d962e88b0bf08355169b31e5d05bd1`. Lean #1835 and Pages #3651 pending.


## 2 January 2027 — Rule 69 scale-priced quarter-hour fee and Rule 67A integration

The Rule 69 tariff already derived quarter-hour units from elapsed minutes and represented the three Scale A/B/C unit rates, but did not connect the time units to a claimed amount or force the charged scale to match the costs order. Added a typed priced-charge record and a cap predicate: claimed cents must be positive and no greater than the derived quarter-hour units multiplied by the selected scale's maximum. The Rule 67A bridge now checks the costs-award/party-and-party context, the Rule 67A scale determination, the Rule 69 application selection and the amount charged. An omitted costs-order scale resolves to A; an expressly selected scale must be honoured.

**Acceptance evidence for this increment:** 15/15 direct pricing examples; 3/3 A/B/C maximum-rate constants; 3/3 at-cap positives; 3/3 over-cap rejections; 1/1 application-scale positive; 2/2 application-scale negatives; 2/2 Rule 67A cost-order positives (express C and default A); 1/1 rejection of Scale B where Rule 67A defaults to A; 2/2 theorems (price ceiling and cost-order scale identity).

- Code: `6ddd0f718bb21cc5339593d49a5029461c946d70` and `b22312e125350aabd17985fee90d8f24e57454cc`.
- Provenance: `c96993dd1f947644de40af3a6d79a0a74a04aa26`; exact inventory **5,048 occurrences / 5,046 unique declaration keys across eight modules**.
- Audit: `docs/RULE69_TARIFF_PRICING_AUDIT.md`; matrix, semantic register, source coverage and M4 dashboard updated.
- Lean #1833 and Pages #3645 are acceptance gates. Failed/pending runs are not counted as passes. Rule 69 remains unaccepted pending primary Gazette/source-version proof, its four explicit source ellipses, full exception audit and independent practitioner review.


## 2 January 2027 — Rule 67 primary Gazette reconciliation and historical tariff model

Visually inspected the original Government Gazette pages for both Rule 67 tariff amendments. GN R.1157/2020 (GG 43856) printed pp. 73–74 confirms the full tariff substitution, the deletion of the four item 67(a) charges, item 67(b) at R2.00, typed-word item 67(c)(i) at R2.00 per 100 words, A4-copy item 67(c)(ii) at R1.00 and commencement on 1 December 2020. GN R.3397/2023 (GG 48571) printed p. 59, item 17, removes the typed-word fee, renumbers the A4-copy fee from c(ii) to c(i), raises it from R1.00 to R2.20, and commences 19 June 2023.

- Added an executable three-regime date resolver and historical fee schedule, including the four legacy 67(a) rates and in-forma-pauperis initial-document exemption.
- Added exact date cases for 30 November/1 December 2020 and 18/19 June 2023; invalid-date rejection; historic 67(a) rates; typed-word presence/absence; pre-/post-2023 A4 rates and subitem numbering.
- Rule 67 section now has **30/30 direct examples**, **22 canonical declarations**, and **3 date-resolved tariff regimes**. Current item status remains 4/4; current fee arithmetic remains 3/3 positive, 4/4 negative, and 2/2 theorems.
- Removed the superseded duplicate Rule67 fee model from `TrialAndRemedialModels.lean`; only the richer canonical model in `RuleSpecificModels.lean` remains.
- Code: duplicate removal `473176fdaa7c1b6e954c4331cecb8e9eb0cd525e`; historical tariff model `37f5cfc4a673ba37d675e41646bd709d27aff0b8`.
- Provenance: `c7d844cc4b4ca3a22fcd58ef0785c7ee536e4b11`; live inventory **5,041 occurrences / 5,039 unique module-qualified keys**.
- Pages #3635 passed provenance/source/browser validation. Lean #1831 is still the acceptance gate for the new historical-version code. Rule 67 source-page proof is closed; independent clause and practitioner review remain outstanding.


## 2 January 2027 — Rule 68A proof recipients and subsistence document standards

The source text requires parking/toll proof to be produced to the Registrar or Taxing Master, and permits short-absence subsistence documentation to follow the Public Service prescribed-document route or satisfy the Registrar/Taxing Master. The model now represents those destinations and alternatives as closed Lean inductive types rather than unqualified booleans.

- Added `Rule68AProofRecipient` with Registrar/Taxing Master choices and `Rule68ASubsistenceDocumentRoute` with Public Service/Registrar/Taxing Master choices.
- Parking/toll claims require satisfactory proof, an actual/necessary court-to-residence/business journey, a reasonable actual expense and a permitted proof recipient.
- Under-24-hour subsistence claims require reasonable actual expenses, corroborative documents and one valid documentation route.
- Added **6** direct witnesses: 2 positive parking recipient cases + 1 missing-recipient rejection; 2 positive alternate document-route cases + 1 missing-route rejection.
- Rule 68A predicate coverage is now **34/34** (appearance 6/6, transport 14/14, subsistence 14/14); 2/2 clock-hour and 4/4 distance arithmetic boundaries remain.
- Code: `2f62f11afa4d7961a46c1e4303d7c7ea327a0b72` and theorem repair `a89c8a0a148dc4c12d3670e80bc9f34d5eedc976`.
- Provenance: `aa4e71029b1e0e073c859ac5ceb215a373d6d871`; live inventory **5,036 occurrences / 5,034 unique keys**.
- Integrated Lean and final Pages validation pending; do not count the increment as validated until both pass.


## 2 January 2027 — Rule 67 full item-status disposition

The current Rule 67 source has four positions, not three: 67(a) repealed; 67(b) operative; 67(c)(i) operative; and 67(c)(ii) omitted. The model already derived the two operative charges, but did not give item 67(b) an explicit status declaration. Added `rule67ItemBStatus = .operative` and a direct equality witness. The audit and provenance register now enumerate all four positions.

- Rule 67 status witnesses: **4/4**.
- Rule 67-specific declarations: **11/11**.
- Existing arithmetic acceptance: positive **3/3**, negative **4/4**, theorems **2/2**.
- Code: `76e453779f8cf4b00c5ead6b71b710a49c573bdd`.
- Provenance refresh: `ad353f467eca2abc01ca801a10b06a8f2b8b06e5`; current inventory **5,034 declaration occurrences / 5,032 unique declaration keys**.
- **Lean #1827 passed** the full eight-module build and unfinished-proof/axiom guard on the exact code head. **Pages #3622 passed** provenance, legal-source consistency, navigation/accessibility, public guide and browser acceptance on the exact documentation head. Pages #3618–#3621 failed because the Rule 67 provenance group had lost the second arithmetic theorem row; commit `245bd8db494b5623e699630e409ac8c259093803` restored the complete 11-row group and removed the duplicate proof-boundary block. Rule 67 remains unaccepted until original Gazette source/version proof and independent workflow/review requirements close.


- Produced `docs/HIGH_COURT_SEAT_BOUNDARIES_2026.md`: structured Column D jurisdiction summaries for **16/16** gazetted main/local seats across **9/9** Divisions, with printed Gazette page references, principal magisterial districts/sub-districts and express exclusions. Linked the digest from the canonical seat register and local-directive inventory.
- Added the GN 7648 paragraph 2 trial-roll transition to `lean/LocalDivisionDirectiveModels.lean`: proceedings placed on the trial roll before 1 July 2026 and not concluded before commencement must retain the prior seat allocation. Positive, negative and non-applicable examples added.
- Code: `57ad9eb5052c6eab7b7ea93a98efe4a15110a4e3`; **Lean #1825 passed** the full eight-module build and unfinished-proof/axiom guard.
- Provenance: `bcbfef337f698cc5f4812a270db14c237fe99e52`; live inventory **5,019 declaration occurrences / 5,017 unique declaration keys**.
- **Pages #3607 passed** the complete provenance, legal-source consistency and browser acceptance pipeline.
- The three earlier Pages failures (#3604–#3606) occurred before the provenance group was added; #3607 is the passing run against the corrected provenance head.
- M7 acceptance remains 0/9 Divisions. Independent boundary proofreading/geospatial data, circuit-court Gazette inventory, complete subsidiary/seat-specific directive archive, per-seat applicability, local calendars and operational Court Online status remain open.

# 2 January 2027 — Rule 68A global-scope and allowance-boundary correction

A further audit of the source's opening paragraph found that its applicability limits govern the entire tariff, not only the appearance fee. The transport and subsistence predicates now also require non-criminal proceedings, a section 37A(1) appointment and no full-time State employment. Transport claims now require an actually and necessarily taken journey between court and the intermediary's residence/business. Subsistence claims require an obligatory service-related absence and evidence that any claimed travel distance was actually travelled.

**Regression inventory:** 28/28 predicate witnesses (6 appearance, 11 transport, 11 subsistence); 2/2 exact clock-hour function boundaries; 4/4 travel-distance allowance boundaries (0, 1, 600 and 601 km). New negative witnesses cover criminal proceedings, missing appointment, full-time State employment, wrong journey endpoints, non-obligatory absence and unsupported distance.

**Validation history:** Lean #1822 and #1823 failed on the first implementation attempts (proof conjunction projection, adversarial examples placed before their fixture, and a stale positive journey fixture). Those failures are not counted. The proof projection, test placement and fixture were corrected in code commit `531be0f64665d233bc222bf43c9d10ca1c66c6c3`; **Lean #1824 passed** the full eight-module build and unfinished-proof/axiom guard. Provenance line map `41a4aa2b0f17f8c84ca7ff97cf2937d8620a3471`; **Pages #3597 passed** provenance, source consistency and browser acceptance.

Rule 68A remains unaccepted pending primary Gazette page-image/version proof, permitted-corpus rate reconciliation, operational claim workflow and independent practitioner review.

# 2 January 2027 — Rule 68A and Rule 70 integrated validation closure

- The Rule 68A scope and derived clock-hour fee changes are covered by the integrated eight-module Lean build and unfinished-proof/axiom guard. **Lean #1821 passed** on descendant code head `68c10828d12a5aae4d1a8b91d2666c8571780f31`.
- The Rule 70 portal-upload catalogue/version-presence correction is included in that same passing build. July 2025 absence and November 2025 presence are represented distinctly; the zero value is an absence sentinel, not a chargeable zero-rate tariff.
- **Pages #3589 passed** on documentation head `b808c887118983ea2710423964318cf26bdf69ce`: declaration provenance, legal-source/coverage consistency, navigation/index/accessibility hooks, static assets/controls, public procedural-guide coverage and browser acceptance all passed.
- Exact live inventory: **5,016 declaration occurrences / 5,014 unique declaration keys** across eight modules.
- This closes the implementation-validation gate for these increments only. Rule 68A and Rule 70 remain unaccepted pending Gazette page-image/version reconciliation, complete amendment/source proof, remaining exceptions and cross-rule effects, operational workflows, independent legal review and practitioner sign-off.

# Integrated multi-Rule execution checkpoint — 2 January 2027

## 2 January 2027 — Rule 68 in forma pauperis disbursement control

- Strengthened Rule 68(1): when service disbursements are recovered in an in forma pauperis matter, the model now requires that they exist, be necessary, be greater than zero and not exceed the amount actually incurred.
- Preserved the separate prohibition on charging a service fee. Seven existing fixture records were migrated; added **1 positive exact-recovery witness** and **1 negative over-recovery witness**.
- Code: `d2f4cc3e3359ca0e15b434f6ed2691627e3162cc`. Provenance line map refreshed without declaration-count change: `40233d4047da906c1d5922f514833e4e0cc48164`; 5,009 occurrences / 5,007 unique keys.
- Lean #1818 passed on `d2f4cc3e3359ca0e15b434f6ed2691627e3162cc`; Pages #3584 passed on documentation commit `020005287d108120fd928754cd842bf8f7edac56`. Provenance line map: `40233d4047da906c1d5922f514833e4e0cc48164`.


## 2 January 2027 — Rule 68 tariff audit and item 14 correction

- Added `docs/RULE68_SHERIFF_TARIFF_AUDIT.md`, reconciling Rule 68(1)–(3) and tariff items 1–17 against the source transcription and the GN R.6753/2025 tariff facts already recorded in `AMENDMENT_REGISTER.md`.
- Confirmed the fixed tariff catalogue has **51 entries** and a uniqueness theorem. Items 5(d)(xi) and 10 remain explicit source-confirmed blank positions; no missing tariff language is invented.
- Corrected Rule 68 item 14: R11/page fax/e-mail fees now include actual telephone charges. The model requires telephone charges claimed to equal charges incurred. Added **1 positive and 1 negative witness**.
- Corrected three stale Rule 68 witnesses: item 3 travel now uses R8/km; item 5(d)(x) uses the tiered 9%/6% commission.
- **Lean:** #1816 passed on `e2c61f7f233c5c98393860b7977f499e14a3392d`; #1817 passed on `f69b53bc0477b26f02b420a40ac4bb53080b9ab4`.
- **Provenance:** #3571 passed after adding three missing declaration entries; 5,009 declaration occurrences / 5,007 unique declaration keys across eight modules. Provenance commit `31f96be4964cdd1f147f8adaaf60e6bdc8a0aa67`.
- **Acceptance:** Rule 68 remains unaccepted. Gazette page-image/version chain, operational claim workflow, exhaustive independent review and practitioner sign-off remain open.


## 2 January 2027 — Rule 68A scope and clock-hour correction

- **Source:** `Uniform-Rules-of-Court.md:6361–6435`. The appearance-fee predicate now requires all three opening-scope conditions: section 37A(1) appointment, non-criminal proceedings and no full-time State employment. A negative witness rejects criminal proceedings.
- **Fee calculation:** the former caller-supplied hour count is removed. The model derives chargeable clock-hour blocks from the required-appearance minute and excusal minute; each block is R210, capped at R1,680 per day. It rejects reversed and out-of-range times.
- **Tests:** 12/12 textual clause rows represented; 8/8 direct witnesses across scope, appearance, transport and subsistence; 2/2 exact clock-hour function boundary examples. This is model coverage, not full Rule acceptance.
- **Outstanding:** Gazette page-image/version proof, Public Service rates where the permitted corpus contains them, operational claim workflow, exhaustive independent review and practitioner review.
- **Code:** `7e21b267608fe8bb30c90f890775b298039a3f76` (non-criminal scope); `1ae4b6cd948109c266e363da6b0ef521cf09ddbe` (fee theorem projection).
- **Provenance:** `c65cc0c1cf29354ddf2ce9eeeaff67403fbe9d55`; live inventory 5,006 declaration occurrences / 5,004 unique keys.
- **Validation:** current code and documentation checks pending; earlier full Lean #1809 validates Rule 67 code, not these later Rule 68A commits.


**Rule 65 integrated fixture repair — 2 January 2027:** the first build after the duty-field refinement found two older integrated witnesses in `TrialAndRemedialModels.lean` still using the former structure fields. Both witnesses now use the explicit appointment/status/enrolment/registrar-transmission fields and a post-commencement date. The integrated positive fixture is a non-resident appointment; the negative fixture is a resident appointment after commencement. All eight provenance module line maps have been refreshed in place; declaration inventory remains exactly **4,989**. Code: `f3c1cd8dd9310b26f5cd5ebd5131fa357b5060a1`; provenance: `ab076abdf591f4b94ee189b51a1ae343e14788fc`. The subsequent full Lean build is the acceptance gate.


**Rule 65 proof-repair checkpoint — 2 January 2027:** the first integrated build exposed an incorrect conjunction projection in the new prospective-residence theorem. The theorem was rewritten to expose the full predicate before destructuring its final disjunction; this is a proof repair, not a semantic change. Code head `bbd8dc8e4dd4489177bdf7f4ea506b736adb21da`; Lean #1798 is the acceptance run. Provenance line map refreshed at `1e09dac8ca049d3e5b0b48a74d9dc6656e6d8c8c`. The failed runs #1795–#1797 remain recorded as failures and are not counted as validation.


## 2 January 2027 — Rule 65 duty decomposition and adversarial witnesses

Refined the Rule 65 model beyond the initial date correction. It now represents separately: appointment by a Division for taking affidavits outside the Republic; the legal consequence that the appointee becomes a commissioner of the High Court; entitlement to enrolment in every other Division; and the duty of each Division's registrar to transmit that Division's appointee names and addresses to every other Division's registrars. The prospective residence bar remains date-derived from 1 December 2020.

Added negative witnesses for an appointment outside the permitted purpose, failure to acquire High Court commissioner status, and failure of enrolment entitlement, in addition to the commencement, circulation and invalid-date boundaries. The Rule 65 audit now records **5/5 textual requirements represented** and **7/7 direct positive/negative witnesses**. The four Rule-specific declarations remain unchanged; the provenance inventory remains 4,989. Code's final test-only refinement: `c0cfbcce316abc74d1340da7911a2dced70c19e8`; line map refresh: `4724c23dfb9891866607e7a221758b47e6c2573e`. Final Lean and Pages validation pending.


## 2 January 2027 — Rule 65 prospective appointment restriction corrected

The previous Rule 65 predicate excluded every Republic-resident commissioner, irrespective of when appointed. That did not preserve the prospective force of the source wording “shall hereafter be appointed”. The model now carries the appointment date and applies the residence prohibition only on or after the substituted Rule's 1 December 2020 commencement. A valid pre-commencement resident appointment remains admissible; a resident appointment on commencement is rejected. The predicate also rejects invalid appointment dates and missing inter-registrar name/address circulation.

**Rule 65 acceptance evidence:** 5/5 textual requirements represented; 4/4 direct positive/negative regression witnesses; commencement-day proof theorem added. This is clause-coverage evidence, not full Rule acceptance. Gazette page-image/version chain, appointment/registry operational evidence and independent review remain open.

- Code: `0a5350fe3c926feda927a89129af8ed4c1bc6cd8`.
- Provenance: `734f9e8573e6fad91921184ecd4ce6a69661c3ff`; inventory **4,989 declarations across eight modules**. RuleSpecificModels module count: 2,874.
- Rule 65 audit: `8f00c74c35ff239e62a8f4d8b5419afc25e3ce08`; matrix, semantic register, M4 dashboard and source coverage updated.
- Lean #1794 and the final Pages documentation batch are pending. Do not count this change as verified until the exact code head passes Lean and the final documentation head passes Pages.


## 2 January 2027 — Rule 61 actor/timing integration

Added `Rule61ActorScopedInterpretationServiceCompliant` to compose the separate court/party/representative understanding triggers and pre-employment inquiry constraints with the existing interpreter service, competence, oath and costs contract. Three integrated witnesses accept a valid actor-triggered service route, reject missing service where a party does not understand the evidence, and reject a competence inquiry conducted after employment. The actor and timing models are now part of the integrated compliance predicate rather than detached helper structures.

- Code: `f989727b7f2ba7d3ae8f883d309f558825a4c90e`.
- Provenance: `8ed2b760536dced2c81d37e1b7a0b3a90b434d86`; inventory **4,988 declaration occurrences across eight modules**.
- Rule58–61 audit: `fdc29be07230a921e534ba8e553f30c1ee9d61b9`; semantic register: `50d8c6cd6408a585ddfb52db04176a4f9cc35aef`; matrix: `45c90457daa94fe46882c7a4c770d87f50482283`.
- Lean/Pages validation pending. Rule61 still requires source/version and inquiry evidence-record proof plus independent review.


## 2 January 2027 — Rule 62 base filing and inspection matrix

Added ten direct positive/negative Rule 62(3)–(7) witnesses: concise consecutive paragraph numbering; exact five-day bundle timing with secured pages and complete index; attorney particulars on a represented respondent's affidavit; registrar rejection only where non-compliance exists; and registrar-office inspection/copy permission only for a party or personally interested person with leave on good cause. Existing tests cover additional-judge copies, printing/reproduction, and the exhibit/facsimile exception.

- Code: `ad95e04dda0aec06cca934989d7468242e2424fc`.
- Provenance: `37c0d0cf157b307d09b60d9ae205893e8d4259b9`; inventory remains 4,987 declaration occurrences.
- Rule62–64 audit: `f5c3e96774f35e0ae85deca3fff7294e3620be2c`; semantic register: `5ef2f42790cc5bd0f2a87eb2f22d94eb95f355fa`; matrix: `7b2d18b823ebbbeeb018917e19e319ac9234cd18`.
- Lean/Pages validation pending. The e-Justice overlay's exact clause mapping, remaining service/access exceptions, source/version proof and independent review remain open.


## 2 January 2027 — Rule 63 underlying document signature scope

Separated the underlying document's purported signatory from the authenticator's own signature. Added `Rule63SignedDocumentScope`, an integrated ordinary-authentication predicate and a signed-document court/public-office discretion predicate. Four witnesses accept a signed ordinary document, reject an unsigned document, accept discretionary Rule 63(4) treatment for a signed document, and reject it for an unsigned document. This closes the prior model gap in which authentication signature and underlying document signature were not separately represented.

- Code: `1b1087f3aa754bc48263dba7d5ccbebddb49ee8d`.
- Provenance: `4d2dc6ef7e7c9d072ac7bcced20e26f5e1f07db3`; inventory **4,987 declaration occurrences across eight modules**.
- Rule63 audit: `2bebb460da8472c6bf90ad27fe9099dc6dcc8741`; semantic register: `9fea08ccbbacffaedbce295449391f52499b75dd`; matrix: `a990d4a8102dccf561e44ab88b69e16698af45f4`.
- Lean/Pages validation pending. Remaining Rule 63 boundaries are context interpretation, opaque section 8 officer definition, Convention/source/version proof and independent review.


## 2 January 2027 — Rule 61 actor-specific interpreter and pre-employment inquiry model

Rule 61(1) now has a separate actor model for the court, a party and that party's representative. Each actor independently triggers interpretation when not sufficiently conversant; each has a positive and negative witness, plus a no-trigger control. Rule 61(2) now has an explicit pre-employment inquiry model: if the court conducts the inquiry, it must occur before employment and be grounded in judicial expediency or a party's reasonable request. Both lawful triggers and both invalid cases are tested. Rule 61(3) adds explicit costs-in-the-cause default, missing-default rejection and court-ordered alternative treatment tests alongside the official-language/requesting-party expense branch.

- Code commits: `a482ee1beda3fa68544cc8c1c9215bedb99e8981`, `31ed85c2c3cc7482201bad7158124ffa0cf3dc8e`.
- Provenance: `6f26967e995fed97b551a82d6086a3aed057f18c`, `a29728748cafee26366d5291292f3023d1bb90d5`; inventory **4,984 declaration occurrences across eight modules**.
- Rule58–61 audit: `c74f1c30bc1f8c5c4844269b3cd276716d9edec6`; semantic register: `fcbe9740c16145f35635ee83cb99397fe92cb4df`; matrix: `7984e60be97eaf7295a38603bef88f9c3394a6b2`.
- Lean/Pages validation pending. Rule61 remains unaccepted pending source/version proof, inquiry evidence-record details and independent review.


## 2 January 2027 — Rule 57 hearing and release workflow tests

Added 13 positive/negative Rule 57 witnesses across subrules (4), (8)–(11) and (14)–(15): cause/reason for dispensation; Master-report and curator-notice preconditions for set-down; conditional patient notification; court-required attendance; consideration of adduced evidence; costs-from-assets discretion; independent compliance for separate person/property curators; and service on both curator and Master with the 15-day minimum and prompt report/comment. Negative witnesses cover missing cause, report, attendance, evidence consideration, fit-cost determination, incomplete second curator and 14-day notice.

- Code commit: `1a9eb314d7f4f4e3f022fb813f9cb7b9b19222c6`.
- Provenance refresh: `82b4fafd5e317701247bb66010def9b9cbc81d03`; inventory remains 4,980 declaration occurrences.
- Rule57 audit: `37e5f31c7c78c03522298293fcd00a1d474e88f3`; semantic register: `c121d792dd959048c16f94c4ab2fab39277e0b20`; master matrix: `c632c49e0ad7b117c276eb5efc9dfa9e38fc47d8`.
- Lean/Pages validation pending. Rule57 still requires full clause/source/version reconciliation and independent review; this batch closes only the enumerated executable workflow gaps.


## 2 January 2027 — Rule 55 all-eight-subrule operational witness closure

Extended the Rule 55 suite by 11 positive/negative witnesses for subrules (4)–(8): mandatory closing warrant-list transmission; execution-process permission after record deposit; unpaid-fine particulars and warrant delivery; immediate circuit-town fine return with all required fields and conditional warrant-delivery date; and multi-district clerk duties. Together with the preceding 14 issuer/formality/arrest witnesses, every one of Rule 55's eight subrules now has direct operational test coverage. The audit's outstanding Rule 55 items are now source/version/Gazette proof and independent practitioner review, not untested operational branches.

- Code commit: `47a8a2acb81debb1a8192d3a07c6f386b496ebc7`.
- Provenance refresh: `b63dcca83e8300ed1ef5aca6f0d90e0c2bcf9987`; inventory **4,980 declaration occurrences across eight modules**.
- Rule55 audit: `e63b5c2fdba8f06db7efc9861bfa2c990fa0a625`; semantic register: `cb929849b39e59dfabf644d9214157475dda6982`; master matrix: `b35896d71799ed9274a7a004b7dc56f90f72e98e`.
- Lean/Pages validation pending. Rule 55 is not promoted to full Rule acceptance while source/version and independent-review gates remain open.


## 2 January 2027 — Rule 55 issuer and process-formality matrix

Added 14 direct Rule 55 witnesses: all four permitted summons-issuer routes; both prohibited fallback-clerk cases when a Circuit Court registrar is present at the place of sitting; the AG/deputy witness exception with and without Rule 55(3) general endorsement; separate negative cases for missing issue-date, issuing-officer signature, general endorsement and sheriff direction; and positive/negative arrest-and-bail issuer cases (magistrate/judge required). Added a reusable typed fixture. The Rule 55 audit, semantic register and master matrix now reflect this narrower outstanding boundary.

- Code: `1efb825a23c087864a1c2cdd342c423e9ae6cb94`.
- Provenance: `01fff5fff2a224b9e81a198bc7f1f4015ac62556`; 4,980 declaration occurrences across eight modules.
- Rule 55 documentation: `e2da73a3f126cc7e86c16e3fc6840848116e56ce`, `6cc8fd22e20ab9eac28fd8e28421d2d649436a16`, `61f29e383359040f26b5e9fe1ed794451df5a407`.
- Lean and Pages acceptance for the code/documentation batch pending. Rule 55 remains unaccepted until fine-return/execution completeness, source/version proof and independent review close.


## 2 January 2027 — Rule 60(3) alternative grounds separated by regression

Added three executable Rule 60(3) witnesses: (1) the interests-of-justice-not-required plus expense/inconvenience/delay route succeeds independently of sworn-translator unavailability; (2) that route fails without the expense/inconvenience/delay condition; and (3) it fails where the alternative translator is not competent to the court's satisfaction. The existing no-sworn-translator route remains independently tested. Actual court admission and correctness certification remain required; judicial discretion is not converted into a mandatory power.

- Code commit: `7dc1f1e03f930caf665fd31aaadf417faaf993e4`.
- Provenance line refresh: `f7bac6a8228c10cc1946c2c71a2fcce979f2164f`; inventory remains **4,979 declaration occurrences / 4,977 unique keys**.
- Rule 58–61 audit, Rule 60 semantic register row and master matrix row updated.
- Lean and Pages checks for this batch are pending. Rule 60 remains unaccepted at the milestone level until its complete source/version, evidence interaction and independent review gates pass.


## 2 January 2027 — exact all-module provenance reconciliation and integrated acceptance

Reconciled the provenance index by **ordered declaration occurrence**, not a one-name-to-one-line map. This matters for dotted Lean declarations: the source checker recognises multiple occurrences of the same captured identifier, and each must retain its own source line. All eight modules now match the checker exactly: **4,979 declaration occurrences, 4,977 unique module/kind/name keys, zero missing keys, zero extra keys, and zero multiplicity mismatches**. Corrected 4,979 recorded line references. The provenance count is 4,979.

- Provenance repair commit: `fcdee841590141a89cb324467cc02af18cb43b7e` (docs commit).
- Full eight-module Lean build and unfinished-proof/axiom guard: [#1781 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53311716279) on implementation head `54a6f4e22e71977a3da8cf9dd07a7d58ddc8f81d`.
- Current Pages/source/provenance/site/browser gate: [#3477 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53313186386) on provenance repair head `fcdee841590141a89cb324467cc02af18cb43b7e`.
- Current main documentation checkpoint: `0ba824c5bcd05c2e5bcdf5e2d2e05088e4636d9c`.

This closes the current provenance-line defect. It does **not** close Rule semantic/source/version audits, form acceptance, amendment impact proof, local directive mapping, integrated assurance or independent audits. The milestone acceptance denominators remain those in `docs/COMPLETION_MILESTONE_PLAN.md`; no Rule is promoted merely because Lean and Pages pass.


## 2 January 2027 — Rules 35–53 integrated date acceptance

Integrated Lean acceptance evidence:
- [#1772](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53309910314) passed the Rule 35–37/37B calendar suite: 64 Rule 35–36 positive cases, 16 Rule 35–36 invalid-date rejections, 32 Rule 37/37B positive cases and 8 Rule 37/37B invalid-date rejections.
- [#1773](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53310058463) passed the Rule 43 reply/hearing-notice boundary suite.
- [#1774](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53310170838) passed the Rule 47–48 calendar suite.
- [#1775](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53310391698) passed Rule 49A/51 appeal notice boundaries.
- [#1776](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53310572689) passed invalid-date rejection across 11 Rule 46 and two Rule 46A Gregorian date functions.
- [#1778](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53311103525) passed Rule 53's full current review deadline matrix after increasing the 30-court-day answering-affidavit resolver's search horizon to 60 calendar days.

Further Rule 38, 41A and 45 positive date matrices are in [#1780](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53311323165), currently running. These date suites are implementation/verification evidence only; they do not close full Rule source, clause, version, discretion, form and independent-review exit criteria.


## 2 January 2027 — provenance acceptance defect repaired

Pages runs #3426–#3432 exposed one remaining exact-key mismatch: the RuleSpecificModels Lean source contained `rule34CostsApplicationEarliestDate` but the provenance inventory omitted it (source keys 4,977; inventory keys 4,976). Added the missing declaration at its actual source line 15682, corrected the Rule 31–34 section declaration count to 49, and reconciled the global inventory to 4,977. This is a direct source-to-inventory repair, not a blanket count adjustment. Pages run #3433 is the validation gate for the fix.


## 2 January 2027 — Rule 29/30 and Rule 31/32 integrated Lean acceptance

The Rule 29/30 and Rule 31/32 date batch passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1763](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53306423294). This includes Rule 29 trial-notice expiry and direct last-day/next-day witnesses; Rule 30 notice, cure and application boundaries; Rule 31 Form 2C paid-rescission forward/backward 10-court-day functions; and Rule 32 15-day application/hearing and five-day affidavit cutoffs, with calendar/invalid-date coverage. Rule34's later date batch is being validated separately in #1764.


## 2 January 2027 — Rule 34 calendar and costs-notice completion

Rule 34's 15-day offer-acceptance, 10-day performance, 5-day judgment-application notice and 5-day costs-reconsideration periods now have month-end, cross-year, leap-day, public-holiday and invalid-date witnesses. Added the previously missing Rule 34(9) five-day costs-application notice resolver and the same boundary suite. One named declaration added; provenance now 4,978 declarations across eight modules. Rule34 audit, semantic register, matrix, M3 plan and source coverage have been updated.

Code commit 822e40b64859d8ffa52120b9742deb0f1f3102e5; provenance commit 09b7fd20d8ec2e489f283a2948d84dc2cda2a835. Lean #1764 and Pages validation are pending. Rule34 clause interactions, acceptance conditions, costs discretion, amendment/version proof and independent review remain open.


## 2 January 2027 — Rule 29 deadline test placement repair

Lean #1762 exposed a forward-reference in the Rule 29 calendar suite: the trial-notice expiry witnesses were authored before rule29TrialSetDownNoticeExpiry was defined. The four calendar witnesses and invalid-date witness have now been moved after that definition; the direct Rule29TrialNoticeDateTimely last-day/next-day pair remains after its own definition. No declaration count change. Code commit fd157c05dd27d84c35c5052908097a96e0a23198; provenance line refresh efdd0ec714cf5f4bb1cb1865455cb6c32df1296b. Lean #1763 is the current full-build gate.


## 2 January 2027 — Rule 31 and Rule 32 computed deadline batch

Added nine named date-model declarations: Rule 31(6)(c)–(d) Form 2C paid-rescission forward/backward ten-court-day resolvers; Rule 32(2)(a) 15-court-day application expiry; Rule 32(2)(c) 15-court-day minimum hearing lead time; and Rule 32(3)(b) latest five-court-day affidavit delivery date. Each function has month-end, cross-year, leap-day, public-holiday and invalid-date witnesses. Rule 31's 20-day reconsideration remains calendar-day counting, as distinct from the express ten-day paid-rescission court-day interval.

Code commit 0446b00846492f8e2e2d4d992ff45b8becebb423; provenance commit 58dcf5669bdf641782cdbf7c6fd56af2966441c3. The exact provenance inventory is now 4,977 declarations across eight modules. Rule31/32 audit, semantic register, master matrix and source coverage have been updated. Lean #1762 and Pages validation are pending.


## 2 January 2027 — Rule 29 test placement correction

Lean #1759 rejected the new Rule 29 timeliness examples because they were placed before the Rule29TrialNoticeDateTimely definition. The expiry-function boundary tests were valid; the two direct timeliness witnesses have now been moved to immediately after their predicate definition. No semantic change and no declaration-count change. Code commit 4317c545416938da15fd2992c39ebd4ab651bfd7; provenance line refresh 4f3144cdde9e921d0078e15abfab9eff9e7a18ba. Lean #1760 is the current full-build gate.


## 2 January 2027 — Rule 29/30 expanded sequence and calendar suite

The Rule 29 and Rule 30 date suite now includes exact last-day/next-day trial-notice witnesses, a Rule 30 cure-expiry same-day rejection and next-day acceptance, and acceptance on the exact fifteenth application day. All three Rule 30 sequential periods and the Rule 29 trial-notice deadline have month-end, cross-year, leap-day, public-holiday and invalid-date fixtures. Three named Rule 30 timeline theorems were added; provenance is now 4,968 declarations across eight modules. M3's Rule 29/30 row, semantic register, audit and source coverage have been updated. The Rule 29 closure-route and Rule 30 actor/remedy/source-version gaps remain open.

Code commit bb4e4f1ac7077b55b76d9b44c32968d2e5ba35b1; provenance commit 54164e42f6aeb103ccc858ef6be6f2b7218c90ea. Lean #1759 is the current integrated acceptance gate; fresh Pages checks for the 4,968-declaration inventory are pending.


## 2 January 2027 — Rule 29/30 calendar and sequence boundary batch

Added Rule 29 trial-notice last-day/next-day witnesses and Rule 30 sequential timeline tests for the 10-day awareness notice, 10-day cure period and 15-day application window. The suite now rejects an application on the cure expiry date, accepts the following day, accepts the exact fifteenth application day and rejects the late day. Month-end, cross-year, leap-day, public-holiday and invalid-date witnesses cover the Rule 29 deadline and all three Rule 30 date functions. The Rule 29/30 audit, semantic register, master matrix and source coverage are updated. Rule 29 closure-route completeness, Rule 30 actor/remedy countermodels and source/version proof remain open.

Code commit bb4e4f1ac7077b55b76d9b44c32968d2e5ba35b1; provenance commit 1c3f341045905c9d6bf0a8d1786e781276b0af87; audit commit 0c250b599fe0ca1329080d08fd2e9477c6f19299. Lean #1758 and Pages validation are pending.


## 2 January 2027 — source coverage reconciliation

Updated SOURCE_COVERAGE.md to reflect the newly validated Rule 24/25/27/28 implementation evidence: Rule 24/30 compositional gate; all three Rule 25 clock boundaries; typed Rule 27 time-limit origins and remedy branches; and all five Rule 28 deadline-function calendar boundaries. The Rule 26/Rule 28 seasonal classification remains explicitly open and is not represented as solved.


## 2 January 2027 — Rule 28 calendar acceptance passed

The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1757](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53304903434) for the Rule 28 calendar batch. The accepted witnesses cover all five deadline functions: month-end, year rollover, leap day, public-holiday crossings and invalid dates. The tests use the Rule 1 court-day resolver and deliberately do not apply Rule 26's seasonal exclusion; the Rule 26/Rule 28 legal classification remains open. Rule 28 calendar implementation validation is complete; source/version and seasonal-classification acceptance remain open.


## 2 January 2027 — Rule 28 calendar boundary suite

Added month-end, year-rollover, leap-day and public-holiday boundary pairs to the Rule 28 amendment clocks: the four 10-court-day periods (objection, leave application, unopposed amendment and court-authorised amendment) and the 15-court-day consequential-adjustment period. Added invalid-date rejection tests for all five expiry functions. These tests exercise the shared Rule 1 court-day resolver only; they do not silently apply Rule 26's seasonal exclusion to Rule 28, whose classification remains an explicit open issue. Rule 28 audit checkbox is now closed for calendar boundary coverage.

Code commits: cd13f5446f33fa8c2148a1049f0ffc890f4ceeeb and 33c542bb23362608307c8f740feabcd366a9bed3. Provenance line-map refresh: 58b0dbe8ab968582ba9d12bc8d94cc392368397e. Audit update: 45fdd6fc72e0897ef7e34fca3c37e5e1d4056d4c. Lean #1756 and Pages validation are pending.


## 2 January 2027 — Rule 24/27/25 integrated Lean acceptance

The reconciled Rule 24, Rule 27 and Rule 25 code head d29d2cd5795af4412764c84c3621769b565fe82c passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1755](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53304369305). The run includes the Rule 24/Rule 30 composition, typed Rule 27 time-limit origins, separate recall/variation/cancellation, general and expiry-adjustment terms, Form 17/Form 26 bridge reconciliation, and the Rule 25 three-clock boundary suite. Pages #3389 passed the provenance/source/browser checks for the current 4,965-declaration inventory; Pages #3390–#3393 are validating the subsequent boundary/source-count documentation commits.


## 2 January 2027 — Rule 25/Rule 27 validation checkpoint

- Rule 25 boundary batch: invalid-date tests now cover each of the three clocks; month-end and leap-day pairs cover the 15-day and both 10-day clocks; public-holiday tests cover the 2027 March holiday sequence. The audit checklist now separates completed boundary tests from the still-open holiday-source verification.
- Rule 27/Form bridge integration: the form catalogue uses typed Rule 27 time-limit sources and separate recall/variation/cancellation/terms fields. All affected Rule27TimeReliefPermitted simp lists now unfold Rule27TimeLimitSourceInScope.
- Pages/provenance: [run #3389](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53304462057) passed the current provenance, source-consistency, site and browser checks after the ScheduleFormCatalogue line-map refresh.
- Lean: #1752/#1753 failed on earlier code heads; #1754 failed on three Rule 27 typed-source simp goals in ScheduleFormCatalogue. The proof lists were repaired in d29d2cd5795af4412764c84c3621769b565fe82c; [run #1755](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53304369305) is the current full eight-module acceptance gate.


## 2 January 2027 — Rule 27 integration proof repair in the form catalogue

The full build found that the Rule 27 type change also affects Form 17/Form 26 and Rule 26 relief witnesses in ScheduleFormCatalogue. Those witnesses now unfold Rule27TimeLimitSourceInScope explicitly, matching the canonical Rule 27 tests. Code commit d29d2cd5795af4412764c84c3621769b565fe82c; ScheduleFormCatalogue provenance refresh 8bb453b5bf09e8ab3ee8c11f5d3297b06bc593e9. This repairs the integration gap rather than weakening or bypassing the typed Rule 27 gate. Lean #1755 is the acceptance gate for this code head.


## 2 January 2027 — Form 17/Form 26 Rule 27 bridge reconciliation

Lean #1751 exposed stale Rule 27 structure fields in the Form 17/Form 26 bridge fixtures and the Rule 26 relief composition in ScheduleFormCatalogue. Updated both fixtures to use the typed Rule27TimeLimitSource and separate recall/variation/cancellation/terms fields, and changed the Rule 26 composition to preserve the distinct outcomes. Refreshed ScheduleFormCatalogue provenance in 9e9c0eda8dc33d97e246d17f0e8fc8d46b15dd2a. The first Pages run #3386 failed on the now-stale ScheduleFormCatalogue line references; those references were refreshed, and Pages #3387 is pending. Lean #1754 validates the reconciled full eight-module build.


## 2 January 2027 — Rule 25 complete clock-boundary batch

Added invalid-date witnesses for each of the three Rule 25 clocks. Added month-end boundary pairs for Rule 25(1) (15 days) and Rule 25(4)/(5) (10 days each), plus leap-day-crossing pairs for all three. The leap-year fixtures retain the 21 March 2028 public-holiday exclusion. Existing March 2027 cases continue to exercise Human Rights Day, Good Friday and Family Day; the direct 15/16, 10/11 and 10/11 elapsed-day boundaries remain. The holiday-source audit remains open; no new external holiday material was introduced.

Code commit: 2cfd3fe07aa7ed14ccf5c6cced26553558f03f54. Provenance line-map refresh: 6ec140c04ea5ca9d8c46db2fbb321a911a72991f. Rule 25 audit checklist now records the boundary tests as complete. Lean #1752 and Pages validation are pending.


## 2 January 2027 — Rule 26 clock-inventory boundary correction

A full scan of the supplied Rules transcription identified Rule 28(5)–(7) amendment-effecting periods and Rule 28(8) consequential-adjustment time as a possible boundary outside the current Rule 8/20–26 pleading-delivery clock inventory. The source does not expressly classify these periods as time allowed for delivery of a pleading, so the Rule 26 seasonal exclusion is not silently applied. This is now a separately enumerated unresolved acceptance item. The Rule 26 audit denominator has been corrected from 9 to 10: **8/10 (80%)** checks pass; two remain open (Rule 28 classification and primary Gazette page-image/historical-version proof). The M2 dashboard, semantic register, master matrix and boundary ledger have been reconciled.


## 2 January 2027 — Rule 27 typed-source proof repair

Lean #1749 identified six unsolved witnesses because the new Rule27TimeLimitSourceInScope definition was not unfolded by the older Rule 27 simp lists, plus one stale theorem projection after the general order-term predicate was strengthened. The theorem projection was corrected in f53327a18c215a58a7e2d44d6ac91ce9ddf03bf2; the affected Rule 27 witnesses now explicitly unfold Rule27TimeLimitSourceInScope in 9e2f20475d209e1497c89e3cb3805aeb8316bce3. No declaration count change in the latter repair. The latest integrated Lean build is #1751; #1750 is the earlier attempt and is not counted as accepted.


## 2 January 2027 — Rule 27 order-term enforcement refinement

The Rule 27(1) extension/abridgement order predicate now enforces optional terms generally, not merely when a Rule 27(2) expiry consequence is recalled, varied or cancelled. If no terms are imposed, no additional term-compliance condition is introduced; if terms are imposed, compliance is required. Added a theorem extracting that obligation. Code commit f53327a18c215a58a7e2d44d6ac91ce9ddf03bf2; provenance commit 0ecad95bf9785ef4eecaef8aa0c5e6e10774233c; total provenance 4,965 declarations. Lean acceptance for this latest code is pending.


## 2 January 2027 — Rule 27 typed time-limit origins

Replaced the generic Rule 27 scope Boolean with Rule27TimeLimitSource, distinguishing time prescribed by the Rules, fixed by court order, fixed by an extension/abridgement order, and outside scope. The first three source classes are admitted by Rule 27(1); the outside-scope constructor is rejected. Added positive court-order and extension/abridgement-order witnesses. The source classification is now explicit rather than hidden in an undifferentiated Boolean.

Code commit: 689494a7ad83d623bf8c297932515b7446e8c8b8. Provenance commit: 925eb0376d6fc496296252422ccf63c63ec6b3b6. The provenance inventory is 4,964 declarations. Lean #1747 and Pages validation are pending.


## 2 January 2027 — Rule 24(5)/Rule 30(2) compositional gate

Added Rule24Rule30ApplicationAdmissible and a projection theorem. The composed route requires (1) a Rule 24 non-compliant reconvention, (2) the Rule 24 permission for the other party to act, (3) an irregular step, and (4) Rule 30 application admissibility. Positive and negative witnesses prove that a Rule 24 defect can enter the Rule 30 route only when Rule 30's independent party, notice, particulars and date gates are met; a compliant reconvention cannot use the Rule 24(5) route.

Code commit: 83eb1f5baedd36224b4c0d79e792881a357e08ba. Provenance commit: 19a15bf9f02764044a9adb87306096410afcfda7; exact inventory is now 4,962 declarations across eight modules. Audit documentation updated in 3c856c42957c4476644cc7c92a9c694ecd9ad81b.

Validation history: Lean #1742 failed on stale Rule 24 projections after the Rules 18/20 split; #1743 also included those stale projections and five malformed Rule 27 fixture field indentations. Both defects were corrected in commits bc6e89afbf8ddb375a0d8e371f56496bdebf7c40 and 5840b69cdf88f9f4f64a864d201a2b4f1ed4e903. Lean #1744/#1745 are the subsequent code gates; the Rule 24/Rule 30 composition is newer and requires a fresh Lean run. Pages #3359–#3361 passed for the earlier provenance/Rule 24 documentation; #3362 is the Rule 27 documentation run; the latest Rule 24 composition Pages run is pending.


## 2 January 2027 — Rule 24 particulars separation and Rule 27 remedy alternatives

- **Rule 24 implementation:** split the combined Rules 18/20 particulars proposition into two independently testable predicates; added independent negative witnesses for each, and a positive witness confirming that repeating party names/descriptions is permitted just as omitting them is. Existing negative witnesses continue to cover no permitted delivery route, plaintiff refusal without court permission, defective heading, missing title and omitted subsequent title.
- **Rule 27 implementation:** replaced the combined variation/cancellation outcome with separate recall, variation and cancellation branches. Court terms are optional; where imposed, compliance is required. Added witnesses for variation alone, cancellation alone, recall with complied-with terms, and cancellation with uncomplied-with terms.
- **Rule 24 proof repair:** the first build (#1742) failed because the old Rule 24 theorem projections still referred to the former combined Rules 18/20 field and the old conjunction shape. Corrected the theorem return type and all affected tuple projections in commit bc6e89afbf8ddb375a0d8e371f56496bdebf7c40.
- **Code commits:** Rule 24 field split a5bbbdccd96facce23b0346ed41fc7f684ca5b72; Rule 27 remedy alternatives 3e080932c5fbd16f3a4858f38713a46a5c3f255d; Rule 24 proof repair bc6e89afbf8ddb375a0d8e371f56496bdebf7c40.
- **Provenance:** RuleSpecificModels declaration line references refreshed in e9e5a74703ddc280ad98a3e181c5ca6771d0cf93. Declaration count is unchanged; the changes add anonymous test examples and modify existing structures/predicates.
- **Validation:** #1742 failed on the stale Rule 24 projections; this failure is recorded, not hidden. #1743 is validating the Rule 27 change. #1744 is queued for the corrected Rule 24 proof head. Pages #3359 and #3360 passed provenance/source/browser checks; #3361 passed the Rule 24 audit update. Pages #3362 is running for the Rule 27 audit update.
- **Remaining Rule 24 work:** compositional link from a non-compliant reconvention claim to the Rule 30 notice/cure/application admissibility model.
- **Remaining Rule 27 work:** explicit typed coverage of the three time-limit origins (Rules, court order, extension/abridgement order), then source/version and independent review.


## 2 January 2027 — Rule 69 quarter-hour tariff arithmetic

Added a typed charge-kind vocabulary and a typed quarter-hour charge record for subsequent opposed-application days, unopposed applications and each of the six Rule 69(8)(3) work categories. The calculator rounds any positive number of elapsed minutes upward to complete 15-minute units. Unopposed applications apply the tariff's one-hour minimum as at least four units, without inventing a monetary rate for item 3. Regressions cover 1, 15, 16, 30, 31, 60 and 61 minutes, correct and underclaimed units, and the unopposed minimum. Five declarations were added to the Rule 69 semantic group; provenance is refreshed to 4,952 declarations.

Implementation commit: 8e0e529de495ed398b6ec721a9000da138bd7d77. Provenance commit: 6994866e05d6a50a60f856998283bbfbdf7ec09e. Lean run #1702 exposed six missing Decidable instances in the charge-compliance examples because the predicate was not unfolded for computation; the examples now use explicit simplification in code commit 44733427fd50ddf9cabcd891ebb581d0f7236a8e. Pages #3245 found one omitted theorem row in the Rule 69 provenance group; that row and the declaration total were corrected in commit cb78f728f97180c32c2cdb2f7e2f43e571761. Lean run #1703 passed after the simplification repair; Pages run #3248 passed the exact 4,915-declaration inventory, and run #3249 passed the refreshed provenance/source/browser checks. Rule 69 and M4 remain open for omitted source subrules (3)–(6), historical amendment proof and independent review.

## 2 January 2027 — Rule 70 page-count boundary batch

Added three Rule 70(9) regressions to the existing effective-word-count model: 249 words plus four figures meets the 250-word minimum; 249 words plus three figures does not; First Schedule forms remain exempt even with zero words/figures. This supplements the existing 246-word plus 16/15-figure boundary pair. No source wording or count convention has been invented; the model follows the supplied rule that four figures count as one word.

Code commit: c93c4f489a3d7579b41bcfd0a59bc21545bc9c76. Provenance line-map refresh: e84c525486623c92b6bd09a2a23ba5d45289f28c. Lean run #1704 passed the full eight-module build and unfinished-proof/axiom guard. Pages run #3251 passed the refreshed declaration line map, run #3252 passed the semantic register update, and run #3253 passed the Rule matrix and browser checks. Rule 70's remaining blockers are primary-source/version proof and unresolved historical tariff attribution, not absence of a Rule 70(1)–(9) model.

## 2 January 2027 — Rule 26 pleading-deadline inventory and Rule 25(5) boundary

The supplied Rules transcription has been scanned for pleading-delivery periods. The explicit clocks are now inventoried in the Rule 26 audit: Rule 8(11), Rule 20(1), Rule 22(1), Rule 23(1)(b), Rule 25(1), (4) and (5), with Rule 24(1)'s counterclaim delivered with the plea and therefore inheriting the Rule 22 route. Rule 21 further-particulars periods and Rule 23 notice/cure/set-down periods are distinguished as non-pleading periods. Rule 41A(4)(c)/(5)(b) is recorded as a suspension modifier, not a new deadline.

Added direct Rule 25(5) ten/eleven-court-day boundary tests. Lean #1705 passed; Pages #3256 passed the refreshed 4,915-declaration provenance. Rule 26 cross-rule clock integration is now complete: Rule 41A suspension is composed with the underlying pleading clock and five-day notice, and with Rule 25(1)/(4)/(5) automatic-bar clocks. The remaining source gap is original Gazette page-image and complete historical-version proof; no intra-day conclusion convention is inferred.

Code commit: 24624eee74d892e25225f6dec78e4ff2386642f1. Provenance refresh: b7ac72a3b97135a51604361e2c715df04d0f87cc.

## 2 January 2027 — Rule 41A/Rule 26 mediated bar composition

The date-aware Rule 41A suspension modifier is now composed with the Rule 26 underlying pleading deadline and five-court-day notice stage in Rule26MediatedBarSequence. It uses a party-specific, evidence-backed list of fully suspended dates, validates the interval and date-list completeness, and returns no result rather than infer expiry from incomplete evidence. The model deliberately does not invent how a part-day mediation conclusion is converted into a full suspended calendar day.

Implementation commit: 4700927978187e71eb6673dcc79d531b4b9aa992. Provenance commit: 657be6c2720050d9a1c48afb3bfe28837dab4f3e. Rule 41A modifier Lean #1706 passed. Mediated-bar Lean #1707 exposed four invalid simp-list entries for a deadline-specification value; the proof lists were narrowed to the reducible predicates in code commit a9bb542c048a2173e13cd38803065405ed123eb3. Lean #1708 exposed a forward reference to the Rule 20 deadline specification in four fixtures; the fixtures now construct the exact Rule 20(1) specification inline in code commit cf255f60ca686a7f9ed4b83ada64827e1a436d77, with line references refreshed in provenance commit ef044d3243f4f6f21fd7f83cab69abfe2614a0fc. Pages #3266 found stale RuleSpecificModels line references after proof-list simplification shortened the code by 16 lines; all affected references were refreshed in commit 910bb1b2b122730ab5d6e32e767752b2ecd3b58c. Lean #1709 passed the full eight-module build and unfinished-proof/axiom guard; Pages #3269–#3271 passed provenance, legal-source consistency, and browser acceptance. Pages #3260 passed the prior provenance validation; #3263–#3265 passed the audit, semantic register and matrix updates.

## 2 January 2027 — Rule 25 automatic bar under Rule 41A suspension

Extended the Rule 41A date-suspension integration to Rule 25(1), (4) and (5) automatic-bar clocks. The model retains the distinction between Rule 25's ipso facto bar and Rule 26's notice-first route; it does not impose the five-day notice on Rule 25. Rule 25(5) ten/eleven-day tests cover the three-day mediation pause. Code commit 4342478a8a4afa684c700920d455b36d4801b41f; provenance commit 77bfc487d511ffca71222795eb3f451874c389fe. Lean #1710 and Pages #3276 are pending.

## 2 January 2027 — Rule 25 mediated deadline coverage expanded

Added direct mediation-adjusted boundary pairs for all three Rule 25 automatic-bar clocks: subrule (1) 15/16 days; subrule (4) 10/11 days; subrule (5) 10/11 days. The negative delivered-pleading witness now tests after expiry, so it isolates delivery as the defeating condition. Code commit a1ddc815c59a16d0e894f42d532d8cd18397800d; provenance refresh 9343bfb6cba38d3047cdddbd6cb48c859e5bdefd. Lean #1711 and Pages validation are pending.

## 2 January 2027 — Rule 19 notice clocks under Rule 41A mediation suspension

The Rule19NoticeToDefend model now carries a date-linked mediated calendar and party-specific Rule41AMediationClockSuspension. Ordinary notice compliance switches to the mediation-adjusted 10-day clock when suspension applies. State default-judgment timing separately checks that the actual allowed notice period (20 days or court-authorised shorter period) has elapsed under the adjusted clock. Regressions cover ordinary 10/11 days, State 20/21 days, authorised shorter State periods and incomplete suspension evidence. Code commit 6760218b081aac867dfcbc5ddfdc6c39ef0204ed; provenance commit b08e1acb3e66bf0ab18997bf1b1f99b042a294c5. Lean #1713 and Pages validation are pending.

## 2 January 2027 — Rule 19 validation expansion

The Rule 19 implementation was further expanded in commit 4ba0ee3bb2b5ff0ae876e17ce91674362008d9c6: mediated notice calendar entries now require valid Gregorian dates and consecutive, non-duplicated sequence; State defendant categories are explicit with official-capacity gating for the listed offices; address evidence checks required fields and conditional e-mail/fax availability; late-notice event validation requires expiry, pre-default-judgment delivery and the costs trigger. Provenance refresh d81564d70346c6c0e216075d05ce2114dd2761b9 indexes 4,946 declarations. Lean #1714 and Pages validation are pending; Pages #3291–#3292 exposed the missing provenance rows and are not counted as passes.

## 2 January 2027 — Rule 19 clause and adversarial evidence batch

Expanded Rule 19 beyond the earlier deadline/consent model. The mediated calendar now validates non-empty, valid Gregorian dates, matching month/day fields and strict one-day continuity; boundary fixtures cover invalid leap dates, skipped/duplicate dates, year rollover and the inclusive 16 December–15 January exclusion. Rule 19(2) now enumerates Minister, Deputy Minister, Premier, MEC, State officer, State servant and the State, with official-capacity gating for officeholders. Rule 19(3)(a) has typed field-level address evidence and conditional e-mail/fax obligations; the 25 km and PO-box facts remain supplied evidence, not a false geospatial calculation. Rule 19(4) now preserves jurisdiction and irregularity/impropriety rights separately. Rule 19(5) has typed period-expiry/default-judgment/application gates and costs only on the source-defined trigger. These typed records are linked into the integrated Rule 19 validity predicate.

New declarations in this batch: 18 (11 calendar/State/address/late-notice, two integrated-evidence, three objection-preservation, one Gregorian-weekday and one Bool-backed State timing declaration). Current provenance: 4,953 declarations across eight modules, with exact declaration names, multiplicities and line references.

Code changes culminated in `79ffe3fafad25a376ca802cf9767ca247ac31de3`; intermediate commits are recorded in the Git history. Provenance refresh culminated in `332757ff843b2ec85576e38ad807d50834f9ed88`. The first two Lean attempts exposed missing simp unfolding, malformed fixtures and an incorrectly associated integrated conjunction; each is corrected in later commits. Final Lean/Pages acceptance is pending at this checkpoint.

## 2 January 2027 — Rule 20 deadline and canonical-model reconciliation

Added Rule 20 date-boundary regressions for trigger-day exclusion (same-day delivery rejected; next court day accepted), month-end (28 January–18/19 February 2027), and leap-day/holiday crossing (29 February–22/23 March 2028). The existing suite already covered all three missing trigger elements, combined-summons exclusion, delivery/content negatives, separate-claim conditions, fifteenth/sixteenth-day boundaries, cross-year pleading-season exclusion and the March 2027 statutory holiday. Replaced the independent list-of-calendar-days Rule 20 implementation in CivilActionSequenceModels with compatibility aliases to the canonical Gregorian-date RuleSpecificModels model; the old divergent clock no longer exists.

Code commits: `00cffc177b4012494be2a61148d25084eb89c809` (deadline boundaries), `ce630bf273070b49ebffeef22aa2f8a2530ac784` (canonical aliases). Provenance refresh: `b0698a8efd7f1d61255f8dc7304ecff7e13ae191`. Current inventory remains 4,953 declarations across eight modules. Rule 20's holiday-source audit and historical Gazette image/version proof remain outstanding. Integrated Lean and Pages acceptance for the combined Rule 19/20 batch is pending.


## 2 January 2027 — Rule 22 adversarial and date-boundary completion batch

The existing Rule 22 model already contained the ordinary/combined summons deadline branches, plea/exception alternatives, strike-out-only-with-exception guard, all Rule 22(4) postponement/override/non-extinguished-part/other-order gateways, per-allegation response inventory and detailed Rule 30 consequence theorem. Added the missing direct month-end and invalid-date regressions (28 January–25/26 February 2027; 30 February 2027 rejected), plus direct confessed-and-avoided and non-deemed-admission witnesses. The full test suite now covers each checklist branch; only shared holiday-source verification, primary Gazette/version proof and final independent review remain.

Code commit: `0101ed5060f8280eafbfe7184148ea3f5cbce232`. Provenance line-map refresh: `b7ddbdbd8d726e67996b7613aea1f2cdb28bbacd`. Inventory remains 4,953 declarations across eight modules. Final Lean and Pages acceptance for the combined Rule 19/20/22 work is pending.

## 2 January 2027 — Rule 19 state-notice proposition repair

Lean run #1732 exposed a type-level defect in the new State default-judgment timing witnesses: a computable Bool predicate attempted to decide proposition-valued fields of the notice record. Replaced that representation with the direct Prop implication and conjunction; no classical decision or non-kernel shortcut is used. The five original State/ordinary mediation witnesses remain in place. Code commit: c1da5dd8d7e60b0ca66168e2524a66d91b7e5a29. Provenance now points to the corrected declaration at RuleSpecificModels.lean line 29539 (commit a89c49062245e0e577f66fc336ae1067bb76afe2). Lean #1733 failed because the proposition-valued match still required an unreduced Gregorian calendar proof; #1734 failed on the remaining opaque date-ordinal reductions. Explicit reductions for Gregorian validity, ordinal calculation, date ordering and mediated-day classification were added in code commit 0b32a5703577509093e20c29fb4c405c59370753. Lean #1735 and the refreshed Pages provenance checks are pending; do not count the correction as validated until both pass. Rule 19 remains short of full M2 acceptance for service-method interactions, vacation-crossing/adversarial cases and primary source/version review.

## Latest validated code and documentation state — 2 January 2027 (current)

- **Code head:** a1ddc815c59a16d0e894f42d532d8cd18397800d.
- **Lean:** [run #1711](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216441898) passed the full eight-module build and unfinished-proof/axiom guard.
- **Provenance:** [run #3281](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216470426) passed exact 4,926-declaration provenance.
- **Documentation/site:** Pages [#3282](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216509644), [#3283](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216515209), [#3284](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216524791) and [#3285](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53216531600) passed audit, semantic-register, completion-matrix, milestone-plan and browser acceptance.
- **M0:** Complete, 7/7 (100%); frozen baseline SHA 914bb71f101d7dbb2520f3195585f140285af9b5.
- **Rule 69–70:** endpoint-exclusive reservation dates; quarter-hour and one-hour-minimum charge arithmetic; page-count/figure boundary tests.
- **Rule 26/41A:** source-defined pleading clocks inventoried; mediation suspension composes with the Rule 26 notice-first route and Rule 25(1)/(4)/(5) automatic-bar routes. Direct mediated boundaries cover 15/16, 10/11 and 10/11 court days. Full-day suspension dates are evidence inputs; no intra-day convention is invented.
- **Milestone acceptance:** M1–M4 0/24, 0/23, 0/23, 0/21 fully accepted Rule units; M5 0/38 forms; M6 0/123 instruments; M7 0/9 Divisions; M8 0/1; M9 0/1. M0 is 7/7. Supporting implementation indicators are separately enumerated in COMPLETION_MILESTONE_PLAN.md.

## Latest validated batch — Rules 69–70 and milestone baseline

- **Code head:** 914bb71f101d7dbb2520f3195585f140285af9b5 on main.
- **Rule 69 correction:** the reservation-fee calendar excludes both cancellation and set-down dates and counts only intervening Rule 1 court days. Corrected all linked positive/negative fee witnesses: 7 January to 12 January 2027 resolves to two court days; 8 January to 12 January resolves to one. The negative fixtures deliberately retain mismatched supplied counts, while the positive fixtures use the computed count.
- **Rule 70:** the 15/16 January 2027 inclusive seasonal boundary regressions remain in place.
- **Lean:** full eight-module build and unfinished-proof/axiom guard passed in [run #1701](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53211608394), exact code SHA above.
- **Provenance/site:** inventory reconciles to 4,910 declarations across the eight Lean modules; Pages provenance, legal-source consistency, site and browser acceptance passed in [run #3241](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53211594769).
- **M0:** closed at 7/7 accepted baseline deliverables (100%). Stable inventories: 91 Rule identifiers, 38 active forms, 123 amendment instruments, nine Divisions and 16 main/local seats. Baseline code SHA is frozen at 914bb71f101d7dbb2520f3195585f140285af9b5. Circuit-district research is M7; older tariff and Gazette 2543 proof are M6; clause-level Rule/form completion is M1–M5.
- **Quantitative reporting:** the milestone plan now records each milestone's acceptance numerator, denominator and percentage. A unit counts only when it satisfies the full milestone exit criteria; partial implementation and declaration counts are reported separately and are not mistaken for completion.
- **Commits:** Rule 69 proof corrections e62e589b86dd983da001180abb0dc94f9a897ebe and 914bb71f101d7dbb2520f3195585f140285af9b5; provenance total 6275c1e6039f722bef173084f0cc05cb7dd60fcd; M0 closure 288ca65f68390b964c884a69086176e6d72a5c93; quantitative milestone dashboard 8445115f8762a9bdc41582ba6aba0ee04fdc7dea.

## Historical execution log — 1 January 2027

## Latest validated integrated batch — 1 January 2027

- **Code head:** `614db8b72dac08047bb1601b889721fd3a92090c`.
- **Lean/guard:** full eight-module build and unfinished-proof/axiom guard passed in [run #1623](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53152340188); Rule40 service-chain changes independently passed in run #1622.
- **Rule batch:** Rule34A application/order discretion, composite quantified cap and final-adjustment justness; Rule37(8) personal attendance, direction/condonation consent, independent settlement-confidentiality gate, Rule37(10) no-hearing deviation and Rule37(8)(a) advocate-fee exception; Rule38A actual referral decision bound to complete referral contract while referral remains discretionary; Rule40 nominated/replacement practitioner actual-acting obligations and fee-free institutional process/costs gates.
- **Cross-rule work:** Rule 6(5)(c) now distinguishes timely opposition by the stated deadline and feeds the Rule 23 no-opposition branch; Rule 8(11) uses the inclusive Rule 26 seasonal pleading exclusion, with 26 January 2027 accepted and 27 January rejected for the tested 10 December 2026 notice; Rule 26 has an explicit court-ordered Rule 8(8) plea route; Rule 21 legacy definitions are compatibility aliases to the canonical date-based model and have further application/costs countermodels; Rule 20 has positive distinct-claim and non-trigger witnesses.
- **Provenance:** exact inventory of 4,765 declarations across eight modules and 412 module/section groups, 411 with explicit Rule/Gazette/document source links, regenerated in commit `34950b082401891daecf501de1f5b4b54b04e7fc`.
- **Documentation:** Rule 6, Rule 21, Rule 23, Rules 20–27, Rule 26, the semantic register and master matrix have been refreshed in follow-on commits. Pages run #3215 reached the declaration-provenance gate but failed on a stale line reference for the pre-existing Rule 34A declaration after the Rule 34(14) insertion; that entire module's line map has now been reconciled and the Pages pipeline must be rerun.
- **Disposition:** Rules 6, 8 and 20–27 remain Partial. The full Rule 26 deadline inventory, remaining adversarial branches, Rule34A/37/38A/39/40 source/version proof and independent practitioner review remain outstanding.

## 1 January 2027 — Rules 22, 24 and 26 integrated pleading correction batch

Corrected three source-to-model defects across the pleading sequence. Rule 22(2) no longer makes an unadmitted-fact extent declaration or a necessary denial explanation unconditional; its compliance predicate now separates those conditional obligations. Rule 22(3)'s deemed-admission effect is modelled as a consequence of an omitted material allegation rather than as text that a compliant plea must itself assert. The aggregate record distinguishes a complete allegation-disposition ledger from an obligation to answer every allegation.

Rule 24(2)'s actor is corrected: the source predicates the additional-person route on the **defendant's** entitlement to take action against the plaintiff and other person(s), not the other persons' entitlement to sue the defendant. Rule 24(1) also no longer forbids repeating party names/descriptions; the source says there is no need to repeat them, which is permissive rather than prohibitory. A positive regression expressly accepts a reconvention that repeats them.

Rule 26 now has date-derived original-deadline inputs for selected Rule 20 declaration, Rule 22 plea/exception and Rule 23 exception-after-reply/reply-due periods. The computed expiry is composed with the existing five-day notice route and its 16 December–15 January exclusion. Positive and negative witnesses cover each selected clock, early notice, missing notice, timely delivery, an unexpired agreed further period and the notice-period boundary. This enum is intentionally not claimed to exhaust every pleading-delivery period in the Rules.

Code commits: `68afb462dab68b678deb44f7eba71d85a2308233`, `a885c89425b2e8b702b3ea9c8a69bdba06a57a60`, and `07a636d94411a93fead3108a462542bbe3b6c785`. The first Lean attempt, run #1549, found an incorrect projection in the revised Rule 22 consequence theorem. The theorem was corrected in the third commit. The subsequent integrated eight-module Lean build and unfinished-proof/axiom guard passed in [run #1599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53115318796) on `111d06ec60127affa21e2797ab2ed7ac0477d4f9`. The exact provenance inventory was regenerated to 4,692 declarations across eight modules and 406 module/section groups in commit `34950b082401891daecf501de1f5b4b54b04e7fc`; Pages/source/browser validation of the refreshed documentation remains pending. Rule 20–27 audit, semantic register and master matrix updates are committed separately; source/version, extended adversarial/calendar and independent review gates remain open. Rules 20–27 and M2 remain Partial.


## 1 January 2027 — Form 21 chronology calendar-validity batch

Added a recursive event-date validity predicate, integrated it into the Rule 46(11) chronology gate, and added an invalid-date fixture plus a negative regression rejecting 30 February 2026. The existing cancellation, bid-dispute and sheriff-refusal event-ordering routes now reject malformed calendar dates rather than merely comparing year/month/day components. This is a data-integrity check; it does not authenticate evidence or identify event actors. Code commit 7c832ec46573284b1d54c7cb7054e9cbf16018b5; Lean and Pages validation are running. The provenance inventory was regenerated against all eight source modules to correct stale line mappings and include the three new declarations.

## 1 January 2027 — Form 21 bid-dispute and sheriff-refusal chronology batch

Extended the typed Form 21 event vocabulary and chronology predicate to cover the two remaining re-auction branches: a bid dispute must precede the re-auction triggered by that dispute, and a sheriff's refusal must precede the immediate re-auction. Both routes also require the re-auction to precede transfer where transfer is recorded. Added two workflow fixtures, four typed event records, two event-sequence fixtures and four positive/negative regressions. Implementation commit 180c420f234a7febeafc65631211c7649aab109b; the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1547](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53059176110). Pages run #3179 caught a stale source line in the Rule 53 provenance entry (the declaration is at L5576, not L5594); this line map is corrected in the current documentation batch and Pages validation must pass before the tranche is considered fully validated. Event actor identity, evidence authenticity, full event lifecycle and calendar-date validity remain outside this increment.


## 1 January 2027 — Form 17/Form 26 Rule 27(1)–(2) late-extension batch

Added nine Lean declarations: one no-good-cause extension fixture, two form-specific late-extension bridge predicates, and six positive/negative regressions. A late Form 17 reply or Form 26 opposition now has two separately modelled Rule 27 remedial paths: Rule 27(3) condonation on good cause, or Rule 27(1)–(2) extension/abridgement after expiry with an actual expiry-consequence order. The latter requires the covered-time-limit, application-on-notice and good-cause gateway, a court grant, and actual recall/variation/cancellation of expiry consequences. This is not automatic acceptance and does not decide judicial discretion. Implementation code commit c7f817ae93a683d70b47df5ad98398b899f410cc; the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1546](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058750694); provenance, legal-source consistency and browser acceptance passed in [Pages run #3174](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058892998).


## 1 January 2027 — Form 21 typed chronology and evidence-reference batch

Added a typed event vocabulary and records carrying Gregorian dates and evidence-reference strings for the Rule 46(11) cancellation route. The chronology predicate requires the sheriff report and purchaser notice to precede judicial cancellation, re-auction to follow cancellation, and transfer after re-auction. A separate evidence-reference audit rejects empty references while explicitly remaining distinct from legal validity; event dates are ordered lexicographically but calendar validity is not checked, and references are not authenticated. The model does not impose evidence-reference presence as an additional legal precondition. Positive/negative regressions cover the valid chronology, notice after cancellation, re-auction before cancellation, transfer before re-auction, and missing evidence references. Implementation commits: d87831064f88f71303f4f8f90f435a35256bdd78 (model), 138064e271b1cfad4d3880b7a878d839f5eacdc1 (named fixtures). The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1545](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058027735); provenance, legal-source consistency and browser acceptance passed in [Pages run #3161](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058339989).


## 1 January 2027 — Rule 26 bar / Rule 27 remedial integration batch

Added eight Lean declarations in ScheduleFormCatalogue.lean. The new bridge joins an existing Rule 26 automatic-bar fact to the two distinct Rule 27 routes: (1) a post-expiry extension/abridgement with an actual expiry-consequence recall/variation/cancellation order, and (2) an actual Rule 27(3) condonation order supported by identified non-compliance and good cause. Four regressions prove both valid relief routes and reject an application without an order and condonation without good cause. The model does not invent an automatic bar-removal effect or decide judicial discretion.

Implementation code commit: 337fcd1e0e2c950230004937c1942d98bf4ae725. Full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1543](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53057231780); provenance, legal-source consistency and browser acceptance passed in [Pages run #3144](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53057231767). Rule 26 and Rule 27 remain Partial for their other open source/version, agreed-period, adversarial and practitioner-review gates.


## 1 January 2027 — Form 17/Form 26 Rule 27(3) condonation bridge batch

Added eight Lean declarations to lean/ScheduleFormCatalogue.lean: two Rule 27 condonation fixtures, two form-specific late-response bridge predicates, and four positive/negative regressions. A late Form 17 respondent reply and a late Form 26 taxation opposition are not treated as automatically cured; each requires actual Rule 27(3) condonation, identified non-compliance and good cause. The positive fixture intentionally has no application notice, reflecting that Rule 27(3) does not state Rule 27(1)'s notice gateway. Negative witnesses reject purported condonation without good cause.

Implementation commit: 35c0a5e21b5c2780e3ccb2245a0cae30aa13b720. The separate Form 17/Form 26 Rule 27(3) bridge passed Lean #1537 and Pages #3126; the broader Rule 26 automatic-bar bridge passed Lean #1543 and Pages #3144. The separate Rule 26 automatic-bar integration remains open; these are Form 17/Form 26 late-response routes only. M5 and Rule 27 remain Partial.


## 1 January 2027 — Rule 54 / Form 16B typed contact supplement batch

Added 12 Lean declarations for a typed companion record containing the Director of Public Prosecutions' name/contact details and, when audiovisual testimony is authorised, the audiovisual coordinator's name/contact details. The new compositional predicate joins this typed record to the existing 39-field Form 16B alignment and Rule 54 subpoena/link/proof predicates. Seven positive/negative tests cover complete contact data, missing DPP name/contact, missing coordinator name/contact when required, the authorised audiovisual route, and the no-coordinator branch when audiovisual testimony is not authorised.

The Gazette Form 16B remains unchanged. This is a typed companion-record validation only; it does not establish that a supplement is procedurally sufficient or resolve the need for formal Rules Board correction/legal interpretation. The substantive Rule 54(8)(d)(iv)–(v) discrepancy remains open. Code commit: `7495c75059919f356754aa102e456c937c440cb7`. Lean run #1531 and Pages/provenance run #3102 were in progress when this checkpoint was written; validation remains pending.


## 1 January 2027 — Form 17 and Form 26 typed schema tranche

Added 22 Lean declarations to `lean/ScheduleFormCatalogue.lean`:

- **Form 17:** typed division/party/order particulars; annexed applicant statement; valid applicant signature date; conditional respondent reply fields; actual reply date checked against the Rule 43 service-date deadline resolver; no-defence route does not require reply fields.
- **Form 26:** typed division/case/party/notice-giver, taxing-master place, inspection address and hours, attached bill, exact ten-day inspection and subsequent ten-day opposition periods, attorney/recipient particulars, signature and valid date.
- Positive/negative regressions cover complete notices, missing identity/order/case/bill/address, invalid dates, wrong periods, replies both before service and after the Rule 43 deadline, and the no-defence branch.
- These schemas validate required presence and selected types/conditions; they do not parse the legal sufficiency of free-text orders, defences or objections, and do not complete all governing-Rule relationships.

Implementation evolved through proof corrections: an initial duplicate declaration was removed in favour of the shared Gregorian date comparator; expensive whole-predicate date evaluation was isolated into a direct Rule 43 date-boundary proof, and the typed field schema was separated from that deadline proposition while the complete defended-notice theorem composes both. Lean runs #1523–#1527 exposed the duplicate helper, stale source mapping and proof-evaluation issues; the corrected full eight-module build passed in [run #1528](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053209913). Pages runs #3085–#3096 exposed and drove correction of the exact provenance line map; the final provenance, legal-coverage, site and browser checks passed in [run #3097](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53053275652).

**Disposition:** Forms 17 and 26 remain Partial; M5 remains Partial.


## 1 January 2027 — Form 21 auction-to-registration integration batch

Added a single compositional workflow over seven existing Form 21 models: current sale conditions; bid/sheriff safeguards; purchaser-default remedies; possession/eviction; conveyancer replacement; typed financial/occupation terms; and transfer/insurance/title terms. The new predicate enforces cross-record consistency for the deposit percentage, guarantee period, purchaser-possession state, conveyancer appointment, sale signature, deposit payment, insurance demand, servitudes/title terms and no-deficiency disclaimer. It also rejects direct transfer after cancellation unless the property has been reauctioned.

Seven positive/negative regressions cover the complete path, mismatched deposit percentage, mismatched guarantee period, inconsistent possession state, transfer after cancellation without reauction, transfer after reauction, and conditional occupation/eviction. The condition 9(a) commission field remains a completion flag only; no formula or amount has been invented.

Implementation commit: `b81e887b51babde5cdad1c356cbddd2bfa68d415`. The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1522](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051128720). The exact provenance, legal-coverage, site and browser checks passed in [Pages run #3083](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53051453585). An intermediate Pages run #3079 correctly exposed the not-yet-updated provenance inventory; the exact inventory was added and the duplicate group introduced during that reconciliation was removed before the successful #3083 run.

**Disposition:** Form 21 remains Partial. The integrated workflow closes the previously separate-model composition gap, not the blank commission formula, full field schema, source/version reconciliation or independent-review gates.


## 1 January 2027 — Form 17/26 integrated workflow batch

Added two compositional Lean predicates and seven positive/negative regression theorems in `lean/ScheduleFormCatalogue.lean` (nine declarations total):

- **Form 17 / Rule 43:** the defended-reply route now composes the conditional form predicate with the Rule 43 ten-court-day deadline resolver from the service date. A positive date fixture resolves service on 10 December 2026 to 28 December 2026; an incorrect resolved date is rejected. The no-defence route is tested without imposing a reply-deadline duty.
- **Form 26 / Rule 70:** the Form 26 sequential inspection/opposition workflow is composed with Rule 70(3B)–(4) taxing-master notice requirements and the Rule 70(3C) seasonal set-down exception. Regressions cover an opposed route, rejection of unopposed taxation before both windows expire, rejection of unexcepted seasonal set-down, and the written-consent seasonal exception.
- No new legal source was introduced. The model uses the repository's supplied Rule transcription and the already recorded Gazette sources GN R.1318/2018 and GN R.107/2020. It does not decide extension/condonation, parse document contents, or complete all form schemas.
- Code commit: `381ea76ca3b9ac246136bf1410cf6f8d06466983`. The first Pages run #3073 correctly failed at the provenance gate because the nine new declarations had not yet been added to the exact inventory. Lean run #1520 then exposed two proof attempts that unfolded the shared date resolver instead of reusing its established date theorem; those proofs were corrected. Pages runs #3074–#3076 exposed, respectively, the stale provenance inventory and a coverage-script declaration-kind assumption; both were corrected. The final integrated Lean build passed in [run #1521](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050687593), and the exact provenance/legal-coverage/site/browser checks passed in [Pages run #3077](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53050782571).

**Disposition:** Form 17 and Form 26 remain Partial; M5 remains Partial. This closes a specific cross-form/Rule workflow gap, not the complete-schema, source-image, amendment-history or independent-review gates.


## M5 form-source evidence batch — 1 January 2027

**Form D provenance correction:** the earlier claim that its operative body had been checked against a Department-hosted original Rules PDF was too strong. The Department-linked 4 July 2025 consolidation explicitly says that forms are supplied separately and lists only Form D's title; the working transcription is from a SAFLII-hosted form reproduction. Corrected the source audit, additional-form transcription, Rule traceability, source coverage, amendment register, schema/master matrices, README and outstanding boundary. Located the exact one-page SAFLII Form D PDF and cross-checked its extracted text against the working transcription; the material wording agrees. Its page-image endpoint is inaccessible, so no image proof is claimed. Form D remains the only open page-image comparison and its authoritative body/current-use status is unresolved. The 37/38 count is unchanged. The reconciled matrix and legal-coverage assertions passed in Pages run [#3071](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53048951573), including declaration provenance, legal-source consistency and browser acceptance. The Form D URL/provenance refinements are included in that run. An intermediate Pages run #3058 caught a stale Lean declaration line after a comment-only expansion; the comments were compressed to preserve the line map, and the corrected Lean build passed in #1519.

**Fifth batch — Form 16B:** completed full page-image comparison of all five Gazette pages, 242–246, in GN R.7531/2026, GG 54757. Checked the court/case/venue/URN fields, service methods, witness identity/contact fields, audiovisual section, State Advocate/Court Manager fields, production items, statutory warnings, acknowledgement/signature blocks, reverse-side return of service and audiovisual-link proof. Recorded the transcription's editorial checkbox/qualifier adaptations separately from Gazette wording. Updated the Form 16B source record, source audit, form matrix, outstanding boundary, milestone plan, master matrix, README and CI legal-coverage assertion. Page-image coverage advances from 36/38 to 37/38; only Second Schedule Form D remains. The Rule 54(8)(d)(iv)–(v) missing DPP/audiovisual-coordinator contact-field discrepancy remains open and is not cured by this source comparison. This is not a Lean implementation or validation claim.

**Fourth batch — Forms 2, 2(A) and 17:** completed full page-image comparison against GN R.3/2016, GG 39715, pp. 31–33, and GN R.1318/2018, GG 42064, pp. 37–38. Checked the court/party fields, order terms, supporting affidavits, service addresses, opposition/answering-affidavit sequence, hearing details, Rule 43 reply and automatic-bar wording. No transcription discrepancy was identified; the redline deletion of “[SUPREME]” is correctly reflected in the operative wording. Updated the source audit, per-form matrix, outstanding boundary, milestone plan, master matrix, README and CI legal-coverage assertion. Coverage advances from 33/38 to 36/38; only Form 16B and Second Schedule Form D remain. This is a source-evidence batch only, not a Lean implementation or validation claim.

**Third batch — Forms 26 and 27:** completed full page-image comparison against GN R.107/2020, GG 43000. Form 26: pp. 35–36. Form 27: pp. 36–37. Checked the case/party fields, sequential taxation periods, itemised objections, default route, mediation election alternatives, reasons, signature/attorney blocks and Registrar recipient. No transcription discrepancy was identified; p. 37 confirms commencement on 9 March 2020. Updated the source audit, per-form matrix, outstanding boundary, milestone plan, master matrix, README and CI legal-coverage assertion. Coverage advances from 31/38 to 33/38; five remain (Forms 2, 2(A), 17, 16B and Second Schedule Form D). This is a source-evidence batch only, not a Lean implementation or validation claim.

**Second batch — Forms 20A and 21A:** completed full page-image comparison against GN R.1272/2017, GG 41257. Form 20A: pp. 39–40. Form 21A: pp. 40–42. Checked the form headings, parties, warrant/attachment particulars, Rule 46(8)(a)(iii) extract, cancellation request, attached sheriff report, signature and service blocks. No transcription discrepancy was identified; p. 42 confirms commencement on 22 December 2017. Updated the source audit, per-form matrix, outstanding boundary, milestone plan, master matrix, README and CI legal-coverage assertion. Coverage advances from 29/38 to 31/38; seven remain (Forms 2, 2(A), 17, 26, 27, 16B and Second Schedule Form D). This is a source-evidence batch only, not a Lean implementation or validation claim.

Completed full page-image comparison of First Schedule Forms 2B and 2C against the primary English Gazette pages in GN R.61/2019, GG 42186. Form 2B: pp. 18–19. Form 2C and its prescribed supporting affidavit: pp. 20–25. Compared headings, party/case fields, operative notices and relief, annexures, alternative applicant routes, payment evidence, costs alternatives, signature/oath and commissioner blocks. No transcription discrepancy was identified. Updated `forms/FORM_SOURCE_AUDIT.md`, `docs/FORM_SCHEMA_COMPLETION_MATRIX.md`, `docs/OUTSTANDING_COMPLETION_BOUNDARY.md` and `docs/COMPLETION_MILESTONE_PLAN.md` in this batch. Visual source-proof coverage advances from 27/38 to 29/38; nine remain (Forms 2, 2(A), 17, 20A, 21A, 26, 27, 16B and Second Schedule Form D). This is not a Lean implementation or validation claim; schemas, procedural workflows, Rule cross-reconciliation and M5 remain Partial.

# Integrated multi-Rule execution checkpoint — 31 December 2026

> **Active deadline and execution plan:** complete a repository-backed candidate within the next 24 hours. The canonical work sequence, definition of done, validation gates and deliverables are in [docs/ONE_DAY_COMPLETION_PLAN.md](docs/ONE_DAY_COMPLETION_PLAN.md). The previous multi-month estimate is superseded. Work remains batched across Rule families; declaration counts do not establish completion.


**Latest validated Lean code head:** `c7f817ae93a683d70b47df5ad98398b899f410cc`; [full eight-module Lean build and unfinished-proof/axiom guard passed in run #1546](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058750694). This includes the Form 17/Rule 43 and Form 26/Rule 70 workflows, both Rule 27(3) condonation and Rule 27(1)–(2) late-extension bridges for Form 17/Form 26, the Rule 26 automatic-bar/Rule 27(2)/(3) remedial bridge, and Form 21's seven-model auction-to-registration composition plus Rule 46(11) typed chronology/evidence-reference audit.
**Latest completed provenance/site validation:** [Pages/source-consistency/browser validation passed in run #3174](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53058892998), with the 4,611-declaration inventory, exact line provenance, legal-source/coverage consistency and browser acceptance.
**Live declaration inventory:** 4,611 declarations across eight Lean modules and 405 module/section groups, all 405 source-linked. This is traceability metadata, not legal completeness evidence.


## Integrated implementation tranche

- **Rules 34–36:** latest validated commit `a967853f2d3fa42e5b1545102205968cbf2f1461` adds positive, negative and boundary fixtures for Rule 34 offer acceptance/enforcement and Rule 34A interim payments/discontinuance; Rule 35 discovery notice timing and prerequisites; and Rule 36 medical-notice, objection, expert-notice and joint-minute deadlines.
- **Rules 37–39:** implementation commit `56a18094ed26454349626f644668014062d645e2` adds nine executable positive/negative regression fixtures: Rule 37 pre-trial direction amendment before commencement of trial; Rule 38 commission objections remain for the trial court rather than the commissioner, and audiovisual orders require both premises to be specified; Rule 39 plaintiff reply is confined to matters arising from the defendant's address and one advocate. The corrected Lean run #52677864102 passed; earlier failed attempts are retained above as failure history, not success evidence.
- **Rules 42–44:** validated implementation commit `18a8f7f79a593f3b27cbff628953f41e702cdcd2` adds eight positive/negative fixtures for Rule 42 affected-party notice and limited correction of ambiguity/error/omission; Rule 43 variation on material change/cost-contribution inadequacy using the same Rule 43 procedure; and Rule 44 personal service or court-authorised alternative service. [Lean run #52678286417 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52678286417).
- **Rules 47 and 58:** validated implementation commit `5008e7b1548921660dfea7327e7766658b73f08b` adds twelve positive/negative fixtures for Rule 47 registrar amount-finality, on-notice security applications, stays and increase conditions; and Rule 58 money/thing stake security, sheriff claimant status and claimant-bar prerequisites. [Lean run #52678946564 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52678946564).
- **Rules 59–62:** validated implementation commit `514eb78304ea684f068614766bab5af1d89908ee` adds eleven positive/negative fixtures for Rule 59 translator admission and six-month certificate limits; Rule 60 sworn and alternative translation routes; Rule 61 interpreter competence/oath; and Rule 62 five-day hearing-bundle preparation and non-applicant scope. [Lean run #52679340196 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52679340196).
- **Rules 68A and 70:** validated implementation commit `924329a9498252999d770d8083fd3f3bf9f28824` adds nine positive/negative fixtures for Rule 68A's capped daily appearance fee, public/private transport conditions, and 24-hour subsistence/documentation boundary; and Rule 70's due-notice prerequisite, including writ/post-writ bills. [Lean run #52680757944 passed](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52680757944).
- These are integrated multi-Rule changes in the existing canonical models. No new legal source was introduced: the fixtures are constrained by the corresponding Rule text in `Uniform-Rules-of-Court.md`.

## Source-boundary enforcement

- The corpus-wide disposition tracker is `docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md`. It records the Rule 45, 47, 48 and 49 corrections, the circuit-court/local-directive exclusions, and the remaining full-repository scan.

- Rule 48's reconciliation previously retained case-law crosschecks as review leads. Those references have now been quarantined and removed from the Rule-by-Rule evidence narrative. Case law, commentary, external legislation and web-derived assertions are not admitted as premises, supporting authority, validation evidence or completion criteria unless already included directly in the repository's Uniform Rules source documentation.
- The permitted corpus remains the supplied Uniform Rules transcription plus source instruments and amendment overlays already directly recorded in the repository's Uniform Rules source documentation. An unprovided express cross-reference is recorded only as an opaque dependency; its contents are not imported.

## Live inventory and completion boundary

- The live provenance inventory records **4,089 declarations across eight Lean modules and 373 module/section groups**, with 352 groups carrying explicit Rule/Gazette/document links. This is traceability inventory, not legal completeness evidence.
- All Rule identifiers remain partial or repealed as applicable. No Rule or milestone is promoted to Complete by these regression batches.
- M0–M4 remain in progress. M5–M9 remain outstanding. A1–A8 remain gated behind the frozen M9 candidate.
- Outstanding: clause-by-clause source-to-predicate disposition for all 91 Rule identifiers; semantic and adversarial coverage of all branches; amendment/version and page-image proof within the admitted corpus; all 38 active forms and their schemas; all Division/seat source dispositions; integrated cross-Rule/ontology assurance; candidate freeze; then independent audit and practitioner review.

## Validation discipline
- **Rule 68A/70 test repair:** initial Rule 68A fixtures failed Lean parsing because the local `let`/record-update form was invalid; a shared typed fixture replaced that syntax. The corrected implementation passed run #52680757944. The new fixture was added to provenance and the live declaration inventory reconciled to 4,066 (RuleSpecificModels: 2,419); the first provenance check failure on commit 7bf was caused by the stale pre-refresh count and passed after the inventory refresh.

The latest successful Lean run is #52676619641 on `a967853`. Earlier Pages/source/browser checks passed on prior commits, but the provenance line references for all affected TrialAndRemedial declarations were regenerated; the latest Pages/provenance check passed in run #52681240244 on commit `3979163`. Earlier Pages/provenance checks for the source-boundary, matrix and milestone-plan updates also passed. Intermediate failures remain recorded and are not represented as successful validation.

---

# Integrated multi-Rule execution checkpoint — 30 December 2026

**Current validated Lean head:** f1f7ead1a65c3dcf7f84d852050aa3ab4a3a56c9.  
**Validation:** [GitHub Actions run #52675733911](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52675733911) passed the unfinished-proof-placeholder guard and full Lean formalisation build.

## Substantive integrated batches

- **Rules 10–14:** joinder, consolidation, intervention, third-party procedure and entity proceedings; commit 8a5aedbf2140cd5344be1b9d3e91d512d69931a2 and subsequent Rule-specific refinements.
- **Rules 16–18:** representation, amicus procedure, summons and pleading models; commit c855665afea20067d18e5886df73759b13ac3a72 and follow-up proof repairs.
- **Rules 19 and 21–29:** late notice, trial-preparation requests, plea/exception timing, deemed admissions, strike-out prejudice, additional-person counterclaims, further pleadings, barring, post-expiry relief, amendments and trial-allocation notice; corrected implementation is in CivilActionSequenceModels.lean.
- **Rules 30A and 33:** non-compliance cure notice and special-case/separate-question procedures.
- **Rules 31–32:** rescission and registrar default-judgment routes; summary-judgment claim classification, evidence limits, hearing outcomes, partial leave and costs consequences.
- **Rules 34–36:** settlement offers and acceptance/enforcement, interim payments, discovery/inspection, medical examinations, expert evidence and related deadlines. Rule 35 and Rule 36 now distinguish admission, silence through the response period and express non-admission, with separate evidential and costs consequences. Regression fixtures cover positive, negative and deadline-boundary cases.
- **Rule 37B:** administrative archiving triggers, written notice, court-day notice period, archive conditions, chambers extension prerequisites, timetable and Rule 37A referral.

## Validation and correction record

- The latest Lean build passed on commit f1f7ead1a65c3dcf7f84d852050aa3ab4a3a56c9.
- The public-site, provenance, legal-source consistency and browser-acceptance checks passed in run #52674648723.
- The live-tree provenance reconciliation now finds **4066 declarations** across the eight Lean modules; the Rule 68A regression fixture adds one declaration; the previous 3,849-entry inventory was stale and has been replaced with the reconciled inventory.

## Completion boundary

- Rules remain **Partial**. Compilation is not proof of legal completeness, clause-level source fidelity or exhaustive negative/boundary coverage.
- The source constraint remains absolute: use only the Uniform Rules transcription and source documentation already included in this repository. Do not import external cases, commentary, legislation or other materials as premises or validation.
- Outstanding work includes clause-by-clause source-to-predicate traceability, field-specific countermodels and boundary tests across all Rules, amendment/version reconciliation, Gazette/page-image verification where repository evidence exists, all remaining Rule and Schedule gaps, provenance/Pages consistency and independent South African practitioner review.
- Continue in integrated multi-Rule batches; do not revert to one-Rule-at-a-time delivery. Do not substitute documentation for executable implementation and tests. Work directly on main; no branches or pull requests.

**Disposition:** substantial integrated implementation and successful Lean and Pages validation are recorded. Full project completion is not claimed.

---

## Rule 21 date-clock validation — 29 December 2026

- [x] Request lead time is computed backwards from trial date using 20 Rule 1 court days; 20/19-day fixtures are included.
- [x] Reply period is computed forwards from receipt using 10 Rule 1 court days; 10/11-day fixtures are included.
- [x] Signature routes are mutually exclusive and the litigant-in-person exception is explicit.
- [ ] Add continuous-calendar and holiday/month/year transition fixtures; add independent negative witnesses for each signature, remedy and cost route.
- **Rule 21 remains Partial.**

## Rules 20–27 — latest closure update (29 December 2026)

- [x] Rule 22(5): added a scoped irregular-step predicate for a delivered plea that fails Rule 22(2)–(3).
- [x] Rule 24(2): added the four joinder modes, entitlement, leave and court-term compliance; court leave is classified as discretionary.
- [x] Rule 24(5): added a scoped irregular-step predicate for a delivered counterclaim that fails Rule 24.
- [x] Rule 23: classified strike-out relief as discretionary, subject to the prejudice gate.
- [x] Refreshed the provenance inventory to 3,683 declarations; Pages source consistency passed in the latest completed site-check run.
- [ ] Add field-specific negative witnesses for the new Rule 22/24 irregularity and joinder conditions; date-compute Rule 21/23/25 deadlines; complete Rule 26 underlying-deadline integration and source/version proof.
- **Rules 20–27 remain Partial.**

## Rules 20–27 — canonical pleading-sequence refinement (29 December 2026)

- [x] Rule 20: connected the 15-day declaration duty to a Rule 1 Gregorian court-day calculation; added 15/16-day regression examples; separate-claim requirement remains conditional on several distinct claims.
- [x] Rule 21: made request/reply signature routes mutually exclusive; distinguished court application availability from an actual court order; classified court remedy and wasted-cost powers as discretionary; legacy supplementary theorem now projects the signature condition correctly.
- [x] Rule 22: connected the 20-day plea/exception clock to Rule 1 dates and selected the correct trigger for ordinary vs combined summons; added plea/exception alternatives and tests for 20/21 court days; content requirements apply only when a plea is delivered.
- [x] Rule 26: integrated the five-court-day barring notice with the inclusive 16 December–15 January exclusion and added 5/6-day examples.
- [x] Rule 27: separated availability of post-expiry extension, consequence adjustment, condonation and rule nisi revival; court powers are represented as discretionary, not mandatory.
- [x] Reconciled the declaration provenance inventory to 3,683 named declarations across eight modules.
- [ ] Confirm the corrected Lean build after the legacy Rule 21 theorem projection fix and Pages/source consistency after the latest provenance/documentation updates.
- [ ] Complete date-based Rule 23/25 clocks; integrate Rule 26's seasonal calendar into all underlying pleading deadlines; add clause-level negative/countermodel tests and finish source/version proof.
- **Rules 20–27 remain Partial.** See docs/RULE20_27_PLEADING_SEQUENCE_AUDIT.md for the complete clause-level outstanding register.

## Rule 19 — validation completed (29 December 2026)

- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52622741075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622741075).
- [x] 3,652-declaration provenance inventory and source-consistency audit passed in [run #52622937311](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622937311).
- [x] Public guide and Playwright browser acceptance smoke tests passed in [run #52622937311](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52622937311).
- **Rule 19 remains Partial** for the documented legal/source gaps; passing CI validates compilation and project guards, not complete legal proof.

## Rule 19 — notice-to-defend formalisation and source-boundary tranche (29 December 2026)

- [x] Replaced the supplied ordinary ten-day proposition with an executable calendar-day list and court-day counter; service day excluded; 16 December–15 January inclusive excluded; notice-delivery day included.
- [x] Added exact 10/11 court-day boundary examples and direct seasonal-boundary examples.
- [x] Replaced the State 20-day proposition with a numeric minimum of 20 court days, preserving the specially authorised shorter-period exception.
- [x] Added defendant/attorney delivery and an explicit opaque section 24 exception guard.
- [x] Separated alternative-service election from the defendant written request, plaintiff written consent/refusal, court application, judicial grant and just/appropriate terms; court power classified as discretionary.
- [x] Added personal-service override and non-waiver of an existing jurisdiction/irregularity right.
- [x] Reconciled 24 canonical Rule19 declarations in RuleSpecificModels provenance; 3,652 total named declarations; 6 legacy parallel Rule19 declarations remain in CivilActionSequenceModels and are not counted as the canonical Rule19 model.
- [ ] Confirm corrected Lean build after State-category field rename and Pages/source consistency for the 3,652 inventory.
- [ ] Add continuous calendar validation, State category enumeration, 25-km computation, field-level negatives, late-notice boundaries, complete amendment proof and independent review.
- **Rule 19 remains Partial.**

## Rule 18 — field-level particulars and validation closure update (29 December 2026)

- [x] Corrected the nested conjunction proofs for the four decomposed contract particulars and the written true-copy condition.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52620522577](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52620522577).
- [x] 3,638-declaration provenance/source consistency, public-guide checks and browser acceptance passed in [run #52620561136](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52620561136).
- [x] Rule 18(12) aggregate groups are explicitly mapped to 18(1)–(11); Rule 30 remains an opaque cross-reference, not an imported authority.
- **Rule 18 remains Partial.** Field-specific negative tests, enumerated claimant identities, complete amendment/version proof and independent legal review remain open.

## Rule 18 — contract particulars and death-claim claimant coverage (29 December 2026)

- [x] Replaced the compressed contract conclusion-details proposition with four distinct requirements: contract nature (written/oral), conclusion time, conclusion place and contracting parties; the written true-copy condition remains separate.
- [x] Updated the contract implication theorem to return all four independent particulars.
- [x] Renamed the claimant birth-date field to `allClaimantsDateOfBirthStated`, preventing the model from describing a single claimant as sufficient for Rule 18(11).
- [x] Refreshed RuleSpecificModels declaration source line references; no named declaration count change.
- [ ] Confirm Lean build for commit `2aa12ac9974ec7dd8890e9b0d83af04e462704aa` and Pages/provenance consistency for `ecb4727c1a9fd21b6fa7d1228df85dbd7260c7be`.
- **Rule 18 remains Partial.** Independent missing-field tests, enumerated claimant identity coverage, exhaustive Rule 18(12) proof and complete clause-level adversarial review remain open.

## Rule 17 — corrected deadline regression and validation state (29 December 2026)

- [x] Corrected the inverted 21-day rejection regression discovered by the first build; exact 20-court-day acceptance and 21-court-day rejection are now executable.
- [x] Corrected integrated Lean build and unfinished-proof/axiom guard passed in [run #52619729706](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52619729706).
- [x] Added the missing Rule 17 combined-summons theorem to the declaration provenance inventory; total is 3,638 named declarations, including 2,122 in RuleSpecificModels.
- [x] Updated the exact declaration-count assertion from 3,631 to 3,638 in `scripts/check-lean-provenance.py`.
- [ ] Confirm the Pages/source consistency workflow after the count-guard correction (commit `47b17c6f54a883b554116737a0287fac8838e720`).

## Rule 17 — defendant notice and combined-summons response sequence (29 December 2026)

- [x] Added typed response alternatives: plea with or without reconvention, exception, and application to strike out.
- [x] Modelled Rule 17(1)(a): where defendant disputes and wishes to defend, notice must be given within the time stated in the summons.
- [x] Modelled Rule 17(1)(b): after notice, a combined summons requires a response within 20 court days; uses Rule 1's court-day engine, excludes the trigger day and includes the response day.
- [x] Added executable 20-court-day acceptance and 21-court-day rejection examples.
- [x] Updated Rule 17's specialist audit, matrix, declaration provenance and outstanding-boundary ledger; named declaration inventory is 3,638 across eight modules.
- [x] First integrated Lean run [#52619224950](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52619224950) found an inverted 21-day rejection assertion; corrected it in commit `4eb0bd53a1261e72f470dbdeccbd64500e35a17b`.
- [ ] Confirm corrected integrated Lean build and unfinished-proof/axiom guard.
- [ ] Confirm Pages/provenance validation for the 3,638-declaration inventory after the theorem-index correction.
- **Rule 17 remains Partial.** The claimant/registrar/sheriff process in the 17(1) chapeau, address-distance calculation, registrar sequencing, field-level 17(4) negatives, source/version proof and independent review remain open.

## Rule 18 — exclusive signature-route correction (29 December 2026)

- [x] Corrected `Rule18SignatureCompliant` so the joint advocate/attorney, sole right-of-appearance attorney and personal-party routes are mutually exclusive; the summons exception remains unchanged.
- [x] Added negative regression rejecting simultaneous joint and sole-attorney signature routes, plus a positive regression accepting the exclusive sole-attorney route.
- [x] Refreshed all RuleSpecificModels declaration source line references in `LEAN_MODEL_PROVENANCE.md`; the named declaration inventory remains 3,631 because the existing definition was corrected in place and the new regression examples are anonymous.
- [ ] Confirm integrated Lean build in run [#52618619503](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52618619503).
- [ ] Run Pages/provenance source consistency after the refreshed line map.
- **Rule 18 remains Partial.** Contract-field granularity, multiple-claimant birth dates, exhaustive Rule 18(12) coverage and complete clause-level adversarial tests remain open.

## Rules 17–18 — source-bounded clause audits and model gap classification (29 December 2026)

- [x] Re-read the complete Rule 17 text at `Uniform-Rules-of-Court.md:1560–1633`, including the amendment annotations printed there; admitted no authority outside the source documentation.
- [x] Re-read the complete Rule 18 text at `Uniform-Rules-of-Court.md:1634–1720`, including the amendment annotations printed there; named external statutes/Rules remain opaque cross-references only.
- [x] Added `docs/RULE17_SUMMONS_AUDIT.md`: clause-by-clause map of 17(1)–(4), existing Lean declarations, precise gaps, source limitations and acceptance tests.
- [x] Added `docs/RULE18_PLEADING_AUDIT.md`: clause-by-clause map of 18(1)–(12), signature exclusivity defect, contract-field granularity, multiple-claimant birth-date coverage and Rule 18(12) exhaustiveness gaps.
- [x] Reconciled Rules 17 and 18 in the master completion matrix; both remain Partial and the specialist audit documents are now the authoritative outstanding-work lists for these Rules.
- [ ] Rule 17: formalise the summons/combined-summons procedural sequence, defendant's intention-to-defend trigger, and combined-summons 20-day response window; model the allowed response alternatives and test 20/21-day boundaries using only the repository's Rule 1 time-computation source.
- [ ] Rule 17: add negative witnesses for wrong Form 9/Form 10, absent Form 10 particulars, each party/address/contact field, registrar sequencing, alternative-service election, written consent and all Rule 17(4) particulars.
- [ ] Rule 18: replace the non-exclusive signature disjunction with mutually exclusive routes; decompose contract particulars; represent every claimant's birth date; prove every 18(1)–(11) breach reaches the irregular-step predicate.
- [ ] Rule 18: add field-level positive/negative witnesses for title, numbering, material facts, denials, divorce relevance/grounds, damages quantum and each practicable injury-damages head.
- [ ] Update `LEAN_MODEL_PROVENANCE.md` and exact declaration-count guard after Lean changes; run integrated Lean build, unfinished-proof/axiom guard and Pages/source consistency checks.
- [ ] Complete source/version proof and independent review only from material included directly in the repository's Uniform Rules source documentation. The audits do not claim primary Gazette page-image verification.
- **Disposition:** documentation and gap classification are complete for this tranche; legal formalisation of Rules 17 and 18 remains incomplete. No declaration-count or validation claim is made for these documentation-only commits.

## Rule 16 representation — Rule 16(2)(b) no-new-attorney trigger (29 December 2026)

- [x] Added `docs/RULE16_REPRESENTATION_AUDIT.md` with clause-level closure for Rule 16(1)–(4), amendment annotations and source restrictions.
- [x] Corrected the Rule 16(2)(b) address gateway: the 25-km service address and available electronic/postal/fax particulars are required when the party does not appoint a further attorney, not merely when a separate `partyActsInPerson` flag is set.
- [x] Added a theorem and negative regression for the no-new-attorney trigger.
- [x] Added the new theorem to declaration-level provenance; the exact-count guard now targets 3,629 declarations across eight modules.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52616353022](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52616353022), commit `a345bcf9e3aa7b8ce6061df5553b20029e3e1cc1`.
- [ ] 3,629-declaration Pages/source consistency validation is pending.
- **Rule 16 remains Partial.** Full 25-km and 10-day boundary witnesses, Rule 40 interaction, withdrawal-cost alternatives, source/version proof and independent review remain open.

## Rule 15 change of parties — conditional document-bundle correction (29 December 2026)

- [x] Added `docs/RULE15_CHANGE_OF_PARTIES_AUDIT.md` with the Rule 15(1)–(4) clause-closure and source-proof register.
- [x] Corrected the core Rule 15(2) copy requirement: application proceedings require the prior application bundle; trial matters require prior pleadings; the represented-party/attorney-in-possession exception applies to each relevant route. The core model no longer demands both bundles in every case.
- [x] Added conditional-bundle theorems, a positive trial-only regression with no application bundle, and an exact 20-day review acceptance theorem; the existing 21-day rejection regression remains.
- [x] Updated the eight-module declaration provenance and exact-count guard to 3,628 declarations.
- [ ] Integrated Lean build and unfinished-proof/axiom guard for commit `4aab7995748f4397194f1b9ddf996352e1ba1442`, and 3,628-declaration Pages/source validation, are pending.
- **Rule 15 remains Partial.** Complete Rule 40 interaction, all notice/document negative branches, source/version proof and independent review remain open.

## Rule 13 third-party procedure — conditional party status and boundary proofs (29 December 2026)

- [x] Corrected `Rule13PartyStatusCompliant` to an equivalence: sheriff service makes the third party a party, and the third party cannot acquire party status before service.
- [x] Added negative/positive theorems for absence of both substantive grounds, party status without service, and the joined-party condition for a separation application.
- [x] Indexed all three new declarations; exact provenance guard now targets 3,624 declarations across eight modules.
- [ ] Integrated Lean build and unfinished-proof/axiom guard for commit `4c1844e2a5c643ba227d9b5028eed5229f2a9044`, and 3,624-declaration Pages/source validation, are pending.
- **Rule 13 remains Partial.** Complete clause-level negative/boundary coverage, source/version proof and independent review remain open.

## Rule 12 intervention — any-stage and ancillary-order boundary proofs (29 December 2026)

- [x] Added negative Lean theorems: an application not made at any stage of the proceedings cannot satisfy eligibility; an ineligible applicant cannot receive ancillary costs/further-procedure orders.
- [x] Indexed both new declarations; provenance inventory and exact-count guard now target 3,621 declarations.
- [ ] Integrated Lean build and unfinished-proof/axiom guard for commit `ded0e4a0bfd1f3557b258f9a4337337a4d4a66c8`, plus 3,621-declaration Pages/source validation, are pending.
- **Rule 12 remains Partial** pending complete positive/negative boundary matrix, source/version proof and independent review.

## Rule 11 consolidation — additional negative boundary witnesses (29 December 2026)

- [x] Added four Lean theorems: separate actions are a necessary gateway; non-parties cannot apply; further-procedure directions require consolidation; one judgment disposing all disputes requires consolidation.
- [x] Added all four declarations to `docs/LEAN_MODEL_PROVENANCE.md`; exact-count guard now targets 3,619 declarations across eight modules.
- [ ] Integrated Lean build and unfinished-proof/axiom guard for commit `b03f917286848e794800213904769b8dd899475d`, plus Pages/provenance validation for the updated inventory, are pending.
- **Rule 11 remains Partial.** Full positive/negative/boundary matrix, source/version proof and independent review remain open.

## Rule 10 joinder — cost-allocation branch proofs (29 December 2026)

- [x] Re-read Rule 10(1)–(5) in `Uniform-Rules-of-Court.md:1135–1191`; source audit uses only that transcription.
- [x] Added four explicit theorems for successful-defendant pro-rata excess recovery, plaintiff shortfall conditions, one-paying-defendant discharge under 10(4)(c), and plaintiff-cost pro-rata excess recovery.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52612719314](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612719314), commit `96fb6e071a5cbdd096157dcdb7cee6ffd3a087e1`.
- [x] Refreshed declaration-level provenance and exact-count guard to 3,615 declarations, including all four new Rule 10 theorems.
- [ ] Pages/source consistency validation for the 3,615-declaration inventory is pending.
- **Rule 10 remains Partial.** Additional negative/boundary witnesses, complete paragraph-level cost allocation review, amendment/version proof and independent review remain outstanding.

## Rule 8 provisional sentence — discretion correction and clause-closure audit (29 December 2026)

- [x] Re-read Rule 8(1)–(11) in `Uniform-Rules-of-Court.md:1061–1127`; no external sources used. Rule 17 and the Right of Appearance in Courts Act are retained as opaque named cross-references only.
- [x] Replaced `docs/RULE8_PROVISIONAL_SENTENCE_AUDIT.md` with a clause-by-clause requirements and acceptance register.
- [x] Corrected the legacy Rule 8(7) predicate: the court's ability to hear oral evidence is a permission when authenticity/authority is in issue; actual exercise is represented separately.
- [x] Refreshed the eight-module declaration inventory and exact-count guard to 3,611 declarations, including five declarations previously absent from the inventory (two Rule 8 and three Rule 14).
- [x] Integrated Lean build and unfinished-proof/axiom guard passed for Rule 14 invariant repair in [run #52612063211](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612063211), commit `8f293a7417c10c473c98445f19f20028fce1ccd0`.
- [x] The 3,611-declaration provenance/source consistency and Pages checks passed in [run #52612110782](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52612110782), commit `6cb573290bdb0144af760c4563c031f4f2c3ad31`.
- [ ] Complete Rule 14's negative/boundary witnesses and source/version proof.
- **Rule 8 remains Partial.** Boundary tests for each of the 11 subrules, duplicate legacy/canonical model consolidation, amendment/version proof and independent review remain open.

## Rule 14 entity proceedings — execution and identity refinements (29 December 2026)

- [x] Re-read Rule 14(1)–(12) in `Uniform-Rules-of-Court.md:1306–1450`, including inline amendment annotations; no external source used.
- [x] Added `docs/RULE14_ENTITY_PROCEEDINGS_AUDIT.md` with clause closure and identified precision gaps.
- [x] Added entity-kind/partnership-or-firm consistency, explicit completed entity-asset execution and unpaid-balance conditions before private execution, and identification of persons alleged/stated as partners/proprietor in dissolution/discontinuance continuation.
- [x] Narrowed the Rule 21(4) cross-reference trigger to Rule 14(5)(a)/(b) or (9).
- [ ] Integrated Lean build, provenance refresh and Pages validation pending.
- **Rule 14 remains Partial** pending complete negative/boundary witnesses, source/version proof and independent review.

## Rule 13 third-party procedure — copy, timing and pleading-rights corrections (29 December 2026)

- [x] Re-read Rule 13(1)–(9) in `Uniform-Rules-of-Court.md:1231–1305`, including the Rule 13(3) amendment annotations; no outside source used.
- [x] Added `docs/RULE13_THIRD_PARTY_PROCEDURE_AUDIT.md` with clause-by-clause coverage and the identified model gaps.
- [x] Corrected Rule 13(2)'s over-specific Rule 17/18 reference to the generic pleading-and-summonses cross-reference in the text.
- [x] Distinguished the pleadings bundle served on the third party from the registrar/existing-party copies without pleadings; added immediate notification upon receipt under 13(4); made the unraised-ground permission explicit under 13(6).
- [x] Added Lean theorems for copy exclusions, immediate notification and the ability to raise an unraised ground.
- [ ] Integrated Lean build, exact provenance refresh and Pages/source validation pending.
- **Rule 13 remains Partial** pending the complete adversarial matrix, source/version proof and independent review.

## Rule 12 intervention — eligibility and notice boundary witnesses (29 December 2026)

- [x] Re-read the complete Rule 12 text in `Uniform-Rules-of-Court.md:1225–1230`; no external source used.
- [x] Added `docs/RULE12_INTERVENTION_AUDIT.md` with clause-level disposition and outstanding gates.
- [x] Added negative Lean theorems showing missing notice precludes eligibility and an ineligible person cannot receive intervention leave.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52607576676](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52607576676).
- [ ] The 3,606-declaration provenance/Pages validation passed in [run #52608343825](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52608343825).
- **Rule 12 remains Partial** pending complete negative witnesses for the any-stage condition, full source/version proof and independent review.

## Rule 11 consolidation — negative and convenience witnesses (29 December 2026)

- [x] Audited Rule 11 main paragraph and clauses (a)–(c) in `Uniform-Rules-of-Court.md:1209–1224`; no outside source used.
- [x] Added `docs/RULE11_CONSOLIDATION_AUDIT.md` with clause closure and source boundary.
- [x] Added Lean theorems showing missing notice precludes consolidation, an actual order requires convenience, and no order is permitted without convenience.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52606436271](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52606436271).
- [x] Updated exact eight-module inventory to 3,600 declarations and indexed the three new Rule 11 theorems; Pages/provenance validation passed in [run #52606854829](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52606854829).
- **Rule 11 remains Partial** pending the full negative/positive test matrix, source/version proof and independent review.

## Rule 10 joinder and costs — source fidelity correction (29 December 2026)

- [x] Re-read Rule 10(1)–(5) in `Uniform-Rules-of-Court.md:1135–1191`; no external source used.
- [x] Added `docs/RULE10_JOINDER_AUDIT.md`, recording the clause-by-clause requirements and the over-restriction in the former plaintiff-joinder predicate.
- [x] Corrected the plaintiff entitlement gateway from “each plaintiff separately entitled” to the source's “any one or more”; added typed joint/joint-and-several/separate/alternative modes for both plaintiff and defendant joinder.
- [x] Refined trial disposition to support judgment and absolution for different parties where appropriate; added explicit other-party joinder-cost recipient and one-paying-absolves-others conditions for both cost routes.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52605772633](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52605772633), commit `ea763df0755799ff3125c8b560f8a8d4487ec003`.
- [x] Updated the exact eight-module declaration inventory to 3,597 and indexed the three new Rule 10 declarations; final Pages/provenance validation is pending.
- [ ] Add cost-allocation and conditional-joinder boundary witnesses and complete Rule 10 source/version proof.
- **Rule 10 remains Partial.** Amendment/version proof and independent review remain open.

## Rule 9 repeal tombstone — historical disposition (29 December 2026)

- [x] Confirmed the supplied transcription contains only the Rule 9 heading and repeal annotation: GN 992 in G. 35932, effective 1 January 2013.
- [x] Added `docs/RULE9_REPEAL_AUDIT.md`; preserved the repeal identity/date and explicitly prohibited inventing operative predicates from the ellipsis heading.
- [ ] Historical pre-repeal text and Gazette page proof remain unresolved unless those materials are already directly included in the repository's Uniform Rules source documentation.
- **Rule 9 status: Repealed.** No outside source used.

**Current indexed Lean inventory:** 3,606 declarations across eight modules. The inventory includes the core Rules 1–6 module and is guarded by the exact-count provenance check.

## Rule 8 provisional sentence — canonical summons and appearance integration (29 December 2026)

- [x] Re-read Rule 8(1)–(11) and all inline amendment annotations in `Uniform-Rules-of-Court.md:1061–1127`; no source outside the repository's Uniform Rules documentation was used.
- [x] Added `docs/RULE8_PROVISIONAL_SENTENCE_AUDIT.md`, including clause closure, duplicate-model risk, source/version proof and outstanding tests.
- [x] Added explicit payment-or-appearance summons-call semantics and typed appearance capacities (personal, counsel, attorney with the right-of-appearance cross-reference); integrated both into `Rule8IntegratedCase` and linked them to the defendant response.
- [x] The initial build's proof-placeholder guard matched the ordinary word “admit” in a comment; the comment was corrected. Corrected integrated Lean build and unfinished-proof guard passed in [run #52604293787](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52604293787).
- [ ] Classify or consolidate duplicate legacy Rule 8 structures; add 10-day, noon, two-month, security-demand and plea deadline boundary tests; complete source/version proof and provenance.
- **Rule 8 remains Partial.** The named Rule 17 and Right of Appearance Act references are not treated as permission to import their contents from outside the documented source corpus.

## Rule 7 power of attorney — semantic correction and source audit (29 December 2026)

- [x] Re-read Rule 7(1)–(5) and the inline amendment annotations in `Uniform-Rules-of-Court.md:1019–1060`; no external source used.
- [x] Added `docs/RULE7_POWER_OF_ATTORNEY_AUDIT.md` with clause-level requirements, transcription ambiguity and source-proof gates.
- [x] Corrected the existing Rule 7 model: authority dispute is optional and only available for a person acting for a party; timing/leave conditions apply only when disputed; post-dispute cessation/authority proof is conditional; court postponement is a permission; appeal filing is State-Attorney-exemption-aware; written instruction by or on behalf is represented; execution conditions apply only when a power is filed.
- [x] Added negative/positive theorems for no-dispute optionality and State Attorney exemption.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52602638603](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52602638603), commit `f220f27b5a578bc79a2087a279665867d58fb626`.
- [ ] The 3,594-declaration provenance/Pages validation passed in [run #52604783062](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52604783062); complete, add the telegram wording/source proof resolution if the documented corpus permits it, and complete Rule 7 boundary tests.
- **Rule 7 remains Partial.** The “telegramended” transcription is preserved as unresolved; no content from the State Attorney Act has been imported.

## Rule 6 applications — source audit and executable refinement (29 December 2026)

- [x] Re-read Rule 6(1)–(15) in `Uniform-Rules-of-Court.md:792–1018`, including deleted subrules and inline amendment annotations; no outside source was introduced.
- [x] Added `docs/RULE6_APPLICATIONS_AUDIT.md` with a clause-by-clause model disposition and remaining fidelity/source-proof work.
- [x] Added explicit Rule 6 urgent ex parte supplements, Master-submission categories and Rule 57 exception, affidavit strike-out matter/prejudice/costs semantics, and State-service 15-day scope to `lean/SouthAfricanUniformRules.lean`.
- [x] Integrated Lean build and unfinished-proof/axiom guard passed in [run #52601195360](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52601195360), commit `f9cc3fb4d2625fc12ca77e8a26a3d7a56e899506`.
- [x] Added negative/boundary witnesses for the Rule 57 exception, affidavit prejudice threshold, State 14/15-day boundary and 23/24-hour return-day boundary.
- [x] The eight-module provenance inventory and exact-count guard now cover 3,584 declarations; Pages/source/provenance checks passed in [run #52601938223](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52601938223).
- [ ] Complete the remaining clause-to-model crosswalk, amendment/source-page proof and independent audit.
- [x] Refreshed the eight-module provenance inventory to 3,578 declarations and updated the exact-count guard; Pages/source/provenance validation is in progress.
- **Rule 6 remains Partial.** Existing models for notice, opposition, replies, deadlines, urgent applications, set-down, renewal and counter-applications remain subject to the clause-closure audit.

## Rule 5 edictal citation — clause-level model and audit (29 December 2026)

- [x] Re-read Rule 5(1)–(3) in `Uniform-Rules-of-Court.md:766–790`; no outside source was used.
- [x] Added `docs/RULE5_EDICTAL_CITATION_AUDIT.md` with clause-level requirements, source boundary, acceptance gates and outstanding tasks.
- [x] Added `Rule5InstitutingProcessApplication` and `Rule5OtherDocumentForeignService` models in `lean/SouthAfricanUniformRules.lean`. The models separate instituting process from later documents, expose each Rule 5(2) application particular, preserve the non-personal-service inquiry condition, make publication-form approval/signature conditional, and distinguish an application from a request at a hearing without filed papers.
- [x] The first build of commit `93b48ee231225aefec895834b06b75393d0019e5` exposed two proof-shape errors in the conditional non-personal/publication theorems; the predicates were corrected to use negated propositions and explicit disjunction elimination in commit `932ccaa7f5fa238e9f780b2b901f42b648c7749d`.
- [ ] Integrated Lean validation for the corrected commit is queued; no successful result is claimed yet.
- [x] Refreshed the eight-module provenance inventory to 3,558 declarations and exact source line references; Pages/source/provenance/browser checks passed in [run #52600608432](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52600608432).
- [ ] Add further negative/boundary witnesses and complete the Rule 5 source/version chronology and Rule 4/Rule 6 integration.
- **Rule 5 remains Partial.** The base transcription is the only source used; its amendment/version chronology remains open within the repository's documented source corpus.

# Formalisation progress

## Rule 4 service — clause-closure audit and Lean fidelity inspection (29 December 2026)

- [x] Re-read the complete Rule 4(1)–(15) transcription and its inline amendment annotations in `Uniform-Rules-of-Court.md`; did not add any source outside the repository's documented Uniform Rules source corpus.
- [x] Added [`docs/RULE4_SERVICE_COMPLETION_AUDIT.md`](docs/RULE4_SERVICE_COMPLETION_AUDIT.md), a clause-by-clause closure register for every subrule and paragraph, including all nine domestic service modes, the exact return-detail proviso, attorney-of-record service, Sunday/time controls, foreign service routes, proof, filing triggers, State service, incoming foreign requests and Form J return bundle.
- [x] Identified specific model-closure requirements rather than treating the existing broad Rule 4 model summary as proof of completeness. In particular, foreign authority/certification, translation and transmission, proof certificate variants, 6A filing triggers, incoming-request copy counts, route-specific verification and Form J dependencies need explicit predicates and adversarial tests.
- [x] Recorded source-version work against the instruments already named in Rule 4's inline annotations. The annotations are not treated as Gazette page proof; unavailable primary-page evidence remains an explicit blocker.
- [x] Added a clause-specific Rule 4 semantic layer in `lean/SouthAfricanUniformRules.lean`: disability recipient classes; residence-building boundaries; employment and domicilium conditions; partnership fallback recipients; local-authority/statutory-body recipient alternatives; exact five-method return-detail scope; qualitative service-time proximity; explanation-proof instruments; four independent Rule 4(6A)(b) filing triggers; foreign service (3)(a)/(3)(b) and practitioner routes; translation/transmission; foreign proof certificates; domestic proof route identities; incoming request copy counts; incoming delivery/return; taxation; and Form J return dependencies.
- [x] Initial clause-specific Rule 4 tranche compiled in [Lean run #52598197505](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598197505), commit `7f85acbe7670ac25a0d31b6a46944776c61c0386`.
- [x] Extended the tranche with Rule 4(2) alternative directions, the Rule 4(9) governing-law referral, the Rule 4(10) discretionary further-steps power, the independence-granted-state practitioner route and explicit incoming-proof attesting-officer classes; the integrated Lean build passed in [run #52598770484](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598770484), commit `440f6e2b21999a63f596bd2663fd92685c7bad56`.
- [x] Expanded the exact provenance guard to include the core module and regenerated the declaration-to-source line inventory: 3,542 declarations across eight modules. The prior 3,529-declaration check passed in [Pages run #52598665353](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52598665353); the 3,542-declaration check is queued by the latest provenance/guard commits.
- [x] Replaced the earlier generic service-hours safe-harbour with the source's exact qualitative 'as near as possible' proposition; tied explanation proof to the selected return/affidavit/signed-receipt instrument; added positive representative-recipient and 07:00/19:00 boundary theorems; made the incoming proof attestation route and its sheriff/registrar seal conditional and exclusive.
- [ ] Add adversarial positive/negative/boundary witnesses for every new route, refine residual clause-to-predicate gaps and complete the Rule 4 amendment/page proof.
- [ ] Reconcile every inline amendment annotation to the source documentation and exact effective/version text; page-proof where the repository source documentation supplies the primary Gazette material.
- [ ] Run and record the final integrated provenance and Pages/source-consistency checks for the 3,542-declaration inventory; the Rule 4 build for commit `a899c7dcf879801aef78d63cc2626cf7519e40bf` is pending run #52599253821.
- **Status remains Partial.** This audit is a coverage specification, not a claim that Rule 4 has now been formally completed.

**Audit date:** 29 December 2026  
**Rule coverage:** 91/91 canonical Rule identifiers have at least one typed semantic/procedural model recorded in `docs/RULE_SEMANTIC_FORMALISATION_REGISTER.md`. This is model presence, not completion: no Rule is currently certified as exhaustively formalised. Rules 49A, 50, 51, 52, 53, 54, 55, 56, 57 and 58 have received targeted current/historical version work; each remains Partial.  
**Lean inventory:** 3,584 declarations across eight source modules, including the previously omitted core `SouthAfricanUniformRules.lean` module. The exact declaration inventory and provenance guard now include all eight modules. The Rule 3A increment is included in the refreshed provenance inventory and exact-count guard. Rule 68 items 5(d)–(e) and 6–17 were added to the executable tariff model; the integrated Lean build passed in [run #52589706293](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589706293), commit `7c37dfa4979b499f38ede4180b27f889b0e218fb`. The exact declaration/provenance and source checks passed in [run #52589139655](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589139655), commit `6ccd0679799ec22c84f85710cd3a3cacc70e9445`; the later Lean change added no declarations and did not alter provenance line locations. The current Rule 70 and Rule 71 increments pass the integrated Lean build (Rule 70: run #52553496809 and #52553683139; Rule 71: run #52554071811). The 3,275 exact-count guard and refreshed source provenance are committed; Pages/source/provenance checks passed in run #52557211076 and #52557132254, with the latest documentation-only check in run #52557264587 pending. This is an implementation inventory, not a measure of legal completeness.
**Outstanding closure:** M0 source/commencement inventory; clause-by-clause semantics and exceptions; primary Gazette page-image and amendment-chain proof; complete forms audit; local-division directives/calendars; comprehensive negative/boundary tests; independent practitioner review; dated current-law release.

---

---

---

---

---

## Rule 49 — civil appeals from the High Court — milestone opened (19 December 2026)

- [x] Reconciled the live Rule 49 implementation baseline: existing models cover leave/set-down, lapse/reinstatement, record and heads controls, statutory appeals, urgent directions, special cases, omissions and the post-3 July 2026 security application.
- [x] Inspected the current 3 July 2026 consolidated Rule 49 against the supplied historical text and identified the GN R.6975/2025 and GN R.7532/2026 version transitions.
- [x] Created `docs/RULE49_CIVIL_APPEALS_RECONCILIATION.md` with a clause-by-clause work programme for subrules (1)–(18), historical deletions, current legal effect, cross-rule dependencies and acceptance gates.
- [x] Audited the existing Rule 49 model before extension. A redundant second `Rule49LeaveApplication2026` definition was caught by Lean CI (#720); removed the duplicate block rather than creating competing representations. Restored the provenance inventory to 3,017 declarations and documented the correction in `RULE49_CIVIL_APPEALS_RECONCILIATION.md`.
- [x] Seven-module Lean build and unfinished-proof/axiom guard passed on the corrected record-model source in [#50535767933](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535767933) (run #729). Exact 3,017-declaration provenance, legal-source consistency and Chromium desktop/mobile checks passed in [#50535781782](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535781782) (run #1039).

- [x] Identified material stale-version risks requiring audit: Rule 49(5), Rule 49(7)(c)–(d), Rule 49(12) and Rule 49(14) are deleted from 30 January 2026; Rule 49(8)–(10) were substituted; Rule 49(15)'s three additional copies are conditional on e-Justice non-operation.
- [x] Inspected GN R.6975 Gazette page images pp. 30–33 and reconciled the visible amendment markup/deletions. GN R.7532 official notice text and Gazette page image p. 262 were inspected; its 3 July 2026 commencement was confirmed.
- [x] Produced a declaration-to-clause crosswalk for all current and deleted Rule 49 provisions, identifying the existing dual-version declarations and historical-only paths. Remaining stale-predicate/version validation and adversarial testing stay open.
- [ ] Add missing current-clause predicates and adversarial positive/negative/boundary tests, including the 49(1)(c) reasons-request route, 49(4) notice content, 49(7) e-Justice copy branch and 49(15) conditional copies.
- [x] Kept the exact provenance inventory at 3,017 (no new declarations); updated the Rule 49 reconciliation crosswalk, completion matrix, README, website guidance and progress ledger. Pages checks and deployed Chromium verification passed in #1038/#1039 and deployment #35 attempt 2.
- [ ] Extend positive/negative/boundary witnesses for omitted-record limits, special-case court override and remaining discretionary powers; visually inspect the relevant GN R.2642/1987 Gazette pages; complete source-only semantic review and independent practitioner review constrained to the permitted corpus.
- **Status remains Partial.** Opening the milestone and recording existing declarations does not establish legal completeness.

## Repository SOP and milestone tracking — 19 December 2026

- [x] Updated the root `AGENTS.md` with an explicit task-sequencing protocol: identify the earliest unblocked milestone, consult the canonical matrix and specialist evidence, keep one status per object, and record blockers/next actions.
- [x] Updated `.github/AGENTS.md`, `docs/AGENTS.md`, `forms/AGENTS.md`, `lean/AGENTS.md` and `scripts/AGENTS.md` with subtree-specific milestone gates and evidence requirements.
- [x] Consolidated the README repository inventory so the canonical matrix, seat register, circuit register and older-tariff source register are listed in the main repository contents table.
- [x] Confirmed the six AGENTS files are the complete set in the repository tree; no additional nested instruction files were left unaligned.
- [x] Added all six AGENTS instruction files to the README repository index so contributors can find the applicable SOP by work area.
- [x] Preserved the two-phase delivery sequence: M0–M9 initial completion, then A1–A8 independent audit only after M9's candidate SHA is frozen.

## M0 — canonical inventory baseline — 19 December 2026

- [x] Created `docs/MASTER_COMPLETION_MATRIX.md` as the object-level M0 index, reconciled directly against the existing specialist registers.
- [x] Matrix contains 91 canonical Rule identifiers, 38 active Schedule forms, 123 amendment chronology/impact rows and all nine High Court Division indexes.
- [x] Expanded every object-class table with explicit test-evidence and open-work fields (and a seat-register/source field for Divisions). Where test coverage is not yet reconciled at object level, the matrix says so explicitly rather than implying coverage.
- [x] Each Rule row carries its structural source location, marker count, existing semantic-model summary and source/version qualification. All 90 operative identifiers remain Partial; Rule 9 is recorded as repealed. No Rule is certified semantically complete.
- [x] Each active form row records Schedule, identifier, explicit Rule references, controlling source/version and working transcription location. Form 25's narrow primary-page proof and the Form 16B field discrepancy are distinguished; all other full page-image/schema work remains open.
- [x] Each amendment row joins chronology identity/publication/effective-date data to its impact-map status. Five older tariff instruments remain identified as secondary-source-only impact mappings.
- [x] Each Division row records the official index, material identified and current coverage qualification. The 16 main/local seat identities are separately enumerated; seat-level directive/registry/calendar mapping remains open.
- [x] Initially recorded the GN R.2170/R.2171 and GN R.3553 date issues without silently resolving them; the subsequent primary-source reconciliation below resolves the notice identity and separates the two GN R.3553 dates.
- [x] Subsequently inspected the Gazette 8405 scan reproduction: GN R.2170 is the separate Appellate Division rules notice; GN R.2171 is the Uniform Rules amendment inserting Rule 43(8) and substituting Rule 70. Corrected the chronology and impact map from R.2170 to R.2171.
- [x] Reconciled GN R.3553's 17 October 1969 notice/publication date with its 1 November 1969 commencement date; these are distinct dates, not a contradiction. Original Gazette 2543 page-image proof remains open.
- [x] Corrected the stale Western Cape retrieval statement in `docs/LOCAL_DIVISION_DIRECTIVES.md`: the official 16-page PDF is retrieved and digested; page proof and prior-text comparison remain open.
- [x] Enumerated all 16 main/local seats across the nine Divisions from GN 7648/2026; see `docs/HIGH_COURT_SEAT_REGISTER.md`.
- [ ] Reconcile each seat to its registry, local directive set, Court Online/Caselines status, circuit sittings and local calendars.
- [ ] Complete the section 7 circuit-district Gazette inventory for all nine Divisions. Current source leads cover Eastern Cape, Free State, Gauteng, Limpopo, Mpumalanga, North West and Western Cape. Direct primary section 7/related Gazette texts are verified for Free State Phuthaditjhaba (Proclamation 35/2015), Western Cape Eastern Circuit District (Notice 62/2020) and Mpumalanga Mbombela/Middelburg circuit districts (GN 956 / Notice 1 of 2017, GG 41090). Eastern Cape Notice 48/1988 remains case-corroborated; Western Cape correctional-circuit notices 11/2021 and 561/2021 need original Gazette proof; North West has historical sitting leads only. Gauteng's Palm Ridge has documented historical/current circuit operation, but its section 7 Gazette district chain remains unverified; GN 617/2012 and GN 615/2012 are magistrates/regional-court notices, not the High Court circuit notice. KwaZulu-Natal has no verified section 7 district inventory; GN 2020/2020, GG 43861, is excluded as a regional-division civil-court instrument. Do not infer a no-district finding from missing directory entries.
- [ ] Independently verify the full inventory against the live repository tree and reconcile primary-source availability, version dates and exact impacts.
- [ ] Retrieve and page-proof original Gazette 2543 for GN R.3553's operative text; retain its publication and commencement dates as separate fields.
- [x] Updated circuit evidence across six Divisions in `docs/CIRCUIT_COURT_REGISTER.md`: Eastern Cape Notice 48/1988 remains case-corroborated; Free State Proclamation 35/2015, GG 39106, directly establishes the Phuthaditjhaba circuit venue/service area; Western Cape Notice 62/2020, GG 43015, directly amends the Eastern Circuit District (Thembalethu/George) and specifies its five magisterial districts; Western Cape correctional-centre circuit notices 11/2021 and 561/2021 remain case-corroborated but need original Gazette page proof; and Mpumalanga GN 956 / Notice 1 of 2017, GG 41090, directly establishes/defines Mbombela and Middelburg circuit districts and lists their magisterial-district schedules. The 2024 Delmas roll corroborates a sitting at Victor Khanye (Delmas), which is expressly listed in the Mpumalanga Gazette's Part B. North West remains historical sitting leads at Klerksdorp, Potchefstroom, Ga-Rankuwa and Mogwase. The Judiciary directory also identifies East London and Polokwane Circuit Courts. These mixed-evidence leads are not an exhaustive nine-Division inventory.
- [x] Strengthened the five older tariff identity/date records with the official 2013 GN R.114 and 2020 GN R.1157 amendment-chain recitals. These independently identify the five notices and dates; they do not prove the historical tariff clauses or impacts.
- [x] Added an independent Sabinet Discover rule-level cross-check for all five older notices.
- [x] Inspected dated LawLibrary/AfricanLII annotated consolidations as at 5 December 1980 and 23 April 1982. R.2527/1980 is recorded as substituting Rule 68; R.500/1982 as substituting Rule 63(2)(a), Rule 68(1) and Rule 68 tariff 5(d)(viii); GN R.773/1982 separately inserted Rule 64A; GN R.775/1982 then substituted Rule 63(2)(a), Rule 68(1) and tariff paragraph 5(b)(viii). R.639/1975 is recorded as amending Rule 68 (exact item unresolved); R.1077/1983 is recorded as substituting Rule 68 (exact tariff item deltas unresolved). R.2094/1985 remains recorded against Rule 70; the Rule 70(10) attribution is provisional. These intermediate consolidations materially refine the impact map but do not replace the five original Gazettes.
- [ ] Retrieve and page-proof the five older tariff instruments still attributed through secondary sources.
- [ ] Freeze the M0 baseline SHA only after all M0 exit conditions are met.

### High Court seat jurisdiction baseline — GN 7648/2026 — 19 December 2026

- [x] Inspected the primary GN 7648/2026, Government Gazette 54935, 2 July 2026, effective 1 July 2026. Paragraph 1 withdraws the prior Limpopo, Gauteng/North West and Mpumalanga jurisdiction notices identified there; paragraph 2 preserves the old treatment for proceedings already on the trial roll and not concluded at commencement.
- [x] Added `docs/HIGH_COURT_SEAT_REGISTER.md` with all 9 main seats and 7 local seats from the Gazette Schedule: Eastern Cape (Makhanda, Bhisho, Gqeberha, Mthatha); Free State (Bloemfontein); Gauteng (Pretoria, Johannesburg); KwaZulu-Natal (Pietermaritzburg, Durban); Limpopo (Polokwane, Thohoyandou); Mpumalanga (Mbombela, Middelburg); Northern Cape (Kimberley); North West (Mahikeng); Western Cape (Cape Town).
- [x] Correctly treated Lephalale as no longer a Limpopo local seat from 1 July 2026: GN 7648 expressly withdraws GN 1266/2015 and its Schedule names Thohoyandou. The Office of the Chief Justice (OCJ) court-directory page still displays Lephalale and is stale against the later Gazette; the 2026 Gazette controls. The 2023 rationalisation report also records that Lephalale had historically operated as a circuit court served by Polokwane, but this historical description is not a substitute for verifying a current section 7 circuit-district Gazette chain.
- [x] Separated the five announced Phase 2 local-seat proposals (Palm Ridge, Welkom, Rustenburg, Upington and Thembalethu), the proposed Eastern Cape main-seat relocation and the separate Kempton Park initiative from seats established by the operative Gazette.
- [ ] Transcribe and page-proof every Column D territorial boundary; enumerate circuit courts separately; reconcile each seat to its local directives, registry arrangements, Court Online status and calendars.

### M0 source-scope extensions — circuit courts and older tariffs — 19 December 2026

- [x] Added `docs/CIRCUIT_COURT_REGISTER.md` to distinguish section 7 circuit districts from the section 6(3) main/local seat register. It defines the Gazette-chain evidence required for each of the nine Divisions and separates district boundaries from sitting venues/calendars.
- [x] Added `docs/OLDER_TARIFF_SOURCE_RECONCILIATION.md` for the five older tariff notices still lacking primary impact proof. Later official Gazette recitals corroborate their identities and publication dates: R.639/1975 (4 April 1975), R.2527/1980 (5 December 1980), R.500/1982 (12 March 1982), R.1077/1983 (20 May 1983) and R.2094/1985 (13 September 1985). This does not prove their Rule 68/70 impact; original instruments and operative clauses remain outstanding. The R.500/1982 instrument is explicitly distinguished from the separate R.500/2010 notice.
- [ ] Retrieve and page-proof the five original tariff instruments and update their impact rows only from the operative text.
- [ ] Complete the circuit-district Gazette inventory for all nine Divisions; no complete current circuit list is yet claimed.

## Completion milestone plan — adopted 19 December 2026

- [x] Added `docs/COMPLETION_MILESTONE_PLAN.md`, dividing the remaining work into M0–M9 (initial completion) and A1–A8 (independent post-completion audit).
- [x] The implementation phase explicitly covers all 91 Rule identifiers, every Schedule and active form, the complete amendment chronology, all nine Divisions and seats, the ontology, tests and public product.
- [x] The separate audit phase is gated on a frozen initial completion candidate and re-audits all pre-existing and newly completed work, not merely recent changes. It includes independent source/version, all-Rule semantic, Lean proof/provenance/adversarial, forms/workflow, local-practice/calendar, public accessibility, practitioner and final-release audits.
- [x] Added explicit deliverables and exit gates for every milestone. All milestones begin as Not started; the existing partial work is evidence to be reconciled within each milestone, not an automatic completion credit.

## Rule 53 subrules (2), (4)–(7) — targeted procedural formalisation

- [x] Formalised Rule 53(1)'s saving clause (unless another law provides otherwise), decision-maker class, service on both recipient classes, show-cause requirement and review/correction/set-aside relief.
- [x] Added typed predicates for review-decision identification and supporting affidavit content (subrule 2).
- [x] Modelled the applicant's 10-day amendment window after record availability and the required notice plus accompanying affidavit (subrule 4). A subsequent negative-condition audit corrected the implication so an amendment cannot validate unless the registrar has first made the record available.
- [x] Modelled opposition notice within 15 days after the original or amended notice, including the 25 km physical address and conditional email/postal/facsimile particulars (subrule 5(a)).
- [x] Modelled optional answering affidavits within 30 days after expiry of the Rule 53(4) period (subrule 5(b)).
- [x] Modelled the Rule 6 replying-affidavit cross-reference, including the 10-day response window and court discretion for further affidavits (subrule 6).
- [x] Modelled the Rule 6 set-down cross-reference (mutatis mutandis) (subrule 7), including distinct unopposed, replying-affidavit, no-reply and question-of-law routes; respondent fallback on applicant default; and five-day notice of the allocated date.
- [x] Added paired positive/negative date-boundary witnesses for the 10-day amendment, 15-day opposition notice, 30-day answering-affidavit and 10-day replying-affidavit windows.
- [x] Added exact date-calculation witnesses and paired positive/negative boundary tests for every Rule 6(5)(f) five-court-day trigger and the allocated-date notice window.
- [x] Added date-calculation functions and Easter-period regression witnesses for the 10-day amendment, 15-day opposition notice, 30-day answering-affidavit and 10-day replying-affidavit periods, using the Rule 1 default day unit and next-court-day adjustment.
- [x] Added paired positive/negative deadline boundary witnesses for the four Rule 53 periods; detailed Rule 6 set-down routes are represented separately. The latest Rule 53(4) precondition correction is included in the successful Lean run below.
- [x] Formalised five distinct Rule 6(5)(f) trigger routes as date-based five-court-day expiries, with Easter-period regression and paired fifth-/sixth-court-day acceptance/rejection witnesses for all five routes.
- [ ] Complete primary Gazette page-image proofing and historical amendment-chain reconciliation.
- [x] Expanded Rule 53 model, set-down branches and positive/negative deadline witnesses passed the integrated Lean build in [run #50430816509](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50430816509). The provenance inventory and complete Pages/browser acceptance checks passed in [run #50430912693](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50430912693). The later 1,768-declaration provenance inventory, source-consistency checks and Chromium browser acceptance suite passed in [Pages run #50433757561](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50433757561).
- [x] Re-ran the Lean build after the final Rule 53(4) negative-condition correction; [run #50431008366](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50431008366) passed.

## Rule 6(5)(f) exact five-court-day deadlines — 19 December 2026

- [x] Added distinct date resolvers for the applicant's five-day set-down application after no answering affidavit/notice; after a replying affidavit; after expiry of the replying-affidavit period where no reply is delivered; after a question-of-law notice; and the written notice of an allocated date after registrar notification.
- [x] Added exact date regressions for each trigger, including an Easter-period case, using Rule 1 court-day counting and the next-court-day adjustment.
- [x] Added paired positive and negative fifth-/sixth-court-day witnesses for each of the five routes.
- [x] Added 22 declarations to `lean/RuleSpecificModels.lean`; provenance inventory and CI declaration guard updated to 1,768 declarations.
- [ ] Independent primary-Gazette page-image proofing and legal review of the full Rule 6 amendment history remain open.

## Rule 53 current-law correction — GN R.6975/2025 — 19 December 2026

- [x] Verified the primary Gazette, GN R.6975/2025, GG 53897, 24 December 2025, Rule 53 amendment at Gazette pp. 38–39; effective 30 January 2026.
- [x] Image-compared Gazette pp. 38–39 against the extracted text for the complete substituted Rule 53(1) opening and paragraph (b), and the complete replacement Rule 53(3)(a)–(c). The visible amendment markings, recipients, 15-day dispatch requirement, three access channels, applicant return route and transcription-cost clause match the transcription.
- [x] Updated the Rule 53(1) decision-maker scope to distinguish lower courts, tribunals, boards and officers performing judicial, quasi-judicial or administrative functions.
- [x] Preserved the express requirement that the notice of motion be directed to and served on the decision-maker and all affected parties; the focused service theorem remains in place.
- [x] Replaced the obsolete Rule 53(3) access abstraction with the 2026 three-channel copy-of-record model: e-Justice where operational and accessible; email where there is no e-Justice access and an email address has been chosen for service; or hard copy on payment of the prescribed copy charge.
- [x] Modelled the applicant's return of necessary record portions to the registrar through e-Justice where operational, email or hard-copy lodgement. The return-channel model does not import the separate paragraph (3)(a) access/selected-email conditions into paragraph (3)(b). Transcription costs remain applicant-borne and costs in the cause.
- [x] Added a theorem extracting the 2026 record-access channel conditions.
- [x] Added positive executable witnesses for each of the three record-access channels and negative witnesses for absent channel selection, unpaid hard-copy charges and failure to provide the selected e-Justice channel. Tightened validity so the registrar must make a copy available through at least one permitted channel. The combined Rule 53 channel-witness and Rule 6 five-day deadline additions passed the Lean build in [run #50433485885](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50433485885).
- [ ] Audit whether any transitional/operational exceptions require further state; proof the remaining historical Rule 53 amendment instruments and reconcile the 1967/1987/2015/2023/2026 amendment chain.
- [x] Added typed models for Rule 53(1)'s saving clause, decision-maker, service recipients and show-cause relief; subrules (2), (4)–(7); detailed Rule 6 set-down routes; and positive/negative deadline witnesses. Latest Lean build passed in run #50431008366.
- [x] Complete primary Gazette image proofing for the 2026 Rule 53(1) and replacement (3) text on pp. 38–39.
- [x] Complete exact Rule 6(5)(f) five-day date arithmetic and paired boundary witnesses for all five trigger routes.
- [ ] Proof the remaining historical Rule 53 amendment instruments and reconcile the 1967/1987/2015/2023/2026 amendment chain. Rule 53 remains partial pending those source and legal-fidelity checks.
- [x] Updated the Lean provenance inventory and source baseline for the new Rule 53 and Rule 6 declarations.
- [x] Reconciled the covered 2026 Rule 53 concepts with `ONTOLOGY.md`: added review-decision-maker and affected-party roles, record/reasons dispatch, the three access channels, applicant return of necessary portions and transcription-cost relationships. Updated the Rule 1 ontology for the GN R.6975 e-Justice vocabulary, amended `deliver` and registrar definition, and the signature concept. Confirmed the public Rule 53 index entry retains its GN R.6975 source link and correctly remains labelled Partial model.

**Primary source:** [GN R.6975/2025, GG 53897](https://www.ocj.gov.za/legislation/notices/2025/20251224-gg53897rg11922gon6975-RB-HC.pdf), Rule 53 amendment, Gazette pp. 38–39. Rule 53(1) wording and paragraph (b) were substituted; subrule (3) was replaced. Effective date: 30 January 2026. The model is limited to the specified requirements and is not an independent legal opinion.


# Lean formalisation progress
## Continuation audit — 18 December 2026

- [x] Reconciled GN R.6230's Rule 41A(2)(a), Rule 68A(1)(a) and Rule 70 amendments against the supplied 4 July 2025 source. These amendments are already present in that base; the amendment register no longer misstates them as unincorporated. Full Rule 70 semantic coverage remains open.
- [x] Corrected the public guide's priority-Rule count from eleven to twelve and added CI assertions for all twelve explanations' six-section structure, review boundary, navigation link and process-map cross-link.
- [x] Added the missing direct Rule 37 explanation link to the pre-trial roadmap stage.
- [x] Retrieved the official GN R.518/2009 Gazette scan and compared Form 25 against Gazette pp. 64–65. Corrected two material transcription errors: the form heading and acknowledgement both refer to section 309C(9). The primary-source proof criterion for Form 25 is closed.
- [x] Added executable regression theorems for the 4 November 2026 proclaimed public holiday; the final seven-module Lean build and unfinished-proof/axiom guard passed on [CI #50395318946](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50395318946).
- [x] Pages site checks [#50394988582](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50394988582) and deployment [#50394988508](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50394988508) passed for the public-guide changes.
- [ ] Primary-source page-image proofing of all active form transcriptions, exhaustive Rule/subrule semantic modelling, the three Gazette tariff ellipses, complete historical instrument-to-rule mapping, local-division directives, independent legal review and human visual/keyboard/mobile verification remain open. See the acceptance register above for the full boundary.


## Current consolidated status — 18 December 2026

This section supersedes earlier milestone snapshots below where their point-in-time statements differ. Historical entries are retained as an audit trail.

### Closed in this continuation

- [x] Added current Gazette-derived transcriptions for First Schedule Forms 2 and 2(A) from GN R.3/2016 and Form 17 from GN R.1318/2018. The linked Department portal PDFs are classified as legacy copies, not current templates.
- [x] Verified Second Schedule Form D against the Department-hosted original Rules PDF; the latest 3 July 2026 consolidated expression records no later Form D substitution.
- [x] Corrected the Lean portal-currency model: the 19 Department PDFs are classified as 14 superseded by GN R.3397/2023, three superseded by earlier Gazette instruments, one repealed, and one current Gazette-backed Form 21. The three earlier supersessions are now machine-checked separately.
- [x] Renamed the 14-form Lean set from “forms still needing primary source” to “forms outside GN R.3397/2023”; these 14 have working text, and their source quality is separately qualified.
- [x] Added a source-coverage table, linked the operative transcriptions from the public form directory and README, corrected a literal newline in the glossary HTML, and removed the obsolete date-engine “known arithmetic gap” note.
- [x] Lean CI [#50383045143](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50383045143) passed the full seven-module build and unfinished-proof/axiom guard. GitHub Pages checks [#50383158680](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50383158680) and deployment [#50383158535](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50383158535) passed.

### Remaining work and acceptance criteria

- [x] Added selected Gauteng models for the 2024 consolidated Practice Directive and 2025 mandatory-mediation instruments: Court Online initiation, filing/service distinction, hearing-date caps, compliance statement, Rule 31(5)/31(2) default routing, trial-date mediation report, 2027 trial-roll reset, mediation report/agreement/fee/feedback deadlines and Rule 31(5) checklist. The 2025 Johannesburg opposed-motion and indexing/pagination directives are digested; their complete operational requirements are not yet fully modelled.

- [x] Transcribed and modelled Free State Practice Directive 1/2021 and Limpopo Practice Directive 6/2022 for NCA-related Rule 31(5) default judgments. The Divisions adopt opposite routing: Free State requires motion-court set-down; Limpopo returns ordinary NCA defaults to the Registrar except residential-property cases under Rule 46. The local model and source links are in docs/LOCAL_DIRECTIVE_DIGEST_2025_2026.md and lean/LocalDivisionDirectiveModels.lean.

- [x] Added field-slot inventories for the remaining GN R.3397/2023 forms (7, 8, 11–16, 18–21, A–C, E, F, H–J) and for the remaining additional Schedule forms (2, 2(A), 2B, 2C notice/affidavit, 9, 10, 16A, 17, 20A, 21A, 26 and D). Together with Forms 1, 2A, 3, 16B, 25 and 27, all 38 identifiers now have field inventories. CI asserts the field counts and uniqueness. Field inventory counts and uniqueness plus the selected deadline predicates passed the integrated Pages/Playwright suite in [#50418705428](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50418705428); full Lean build passed [#50418535723](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50418535723). Full data types, conditional requiredness and cross-field validation still require legal review.

- [x] Added typed field inventories for GN R.3397/2023 Forms 1, 2A and 3. Form 2A now has a conditional service-channel predicate: a service address within 25 km is required; email is required when available; at least one postal/facsimile channel is required where either is available. The 2023 Gazette source is pp. 68–72. Full field schemas and conditional validation for the remaining forms are still open.

- [x] Added page-referenced digests and selected formal models for the 2025 Eastern Cape, Mpumalanga and Northern Cape Court Online directives and KZN Directive 1 of 2026. Four Division-specific sections were added to the Lean local-directive module; the Northern Cape source is image-only and full page-image transcription remains open. See docs/LOCAL_DIRECTIVE_DIGEST_2025_2026.md.
- [x] Corrected the Rule 70 Section D4 false gap: GN R.1157/2020 expressly deleted item 4 effective 1 December 2020; Lean now treats it as a deleted historical entry. The two Rule 68 positions are blank in both GN R.858/2020 and GN R.6753/2025; no current fee wording is missing at those positions.
- [x] Added the historical Rule 70 Section I exclusion as a separate predicate from the percentage uplift. GN R.210/1989 expressly includes the exclusion; GN R.1557/1996 deletes it. The exact GN R.2094/1985 text still needs primary Gazette verification.

- [x] Added a six-declaration Form 27 schema to `lean/ScheduleFormCatalogue.lean`, capturing party/capacity, case number, division, mediation election, reasons and signature/date. The Form 27 schema passed the full Lean build and unfinished-proof/axiom guard in [CI #50411636684](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50411636684).
- [x] The refreshed 1,650-declaration Lean provenance inventory and 38-form crosswalk passed all legal consistency checks and Chromium browser acceptance tests in [Pages CI #50412030749](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50412030749).

- [x] Added `docs/FORM_RULE_TRACEABILITY.md`, a 38-form explicit Rule-reference crosswalk with current-version source mapping (29 First Schedule, 9 Second Schedule). Pages CI now checks the complete active-form count and Schedule split. This is a textual crosswalk, not a complete governing-Rule analysis or field-level validation schema.

- [x] Latest Pages CI run [#50410744584](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50410744584) passed JavaScript/site validation, all legal-coverage and provenance assertions, Chromium installation, local server startup and the full browser acceptance smoke suite. The deployed-site Chromium check remains separately recorded in [#50407595954](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50407595954).

- [x] The 1,454-declaration Lean provenance inventory, 91-rule structural inventory, 123-row amendment map, 11 boundary criteria, nine Division indexes, North West directive evidence and Form 25 catalogue all passed the legal consistency check. Pages CI also passed the local Chromium browser suite in [#50410509115](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50410509115).

- [x] Added `docs/LEAN_MODEL_PROVENANCE.md`, inventorying all 1,454 declarations across the seven Lean build modules and linking rule-specific groups to source-line/Gazette references where identified. `scripts/check-lean-provenance.py` compares the inventory against the actual module declarations and line numbers; the checker is part of the legal-coverage CI. The inventory is a first-pass crosswalk, not proof that every declaration has an exact paragraph-level primary-source citation.

- [x] Prepared `docs/INDEPENDENT_LEGAL_REVIEW_PACK.md` for a suitably qualified independent South African High Court procedural-law reviewer. It defines scope, source cut-off, review method, findings schema and sign-off requirements. No reviewer has been engaged; this acceptance criterion remains externally blocked.
- [x] Prepared `docs/DEPLOYED_SITE_HUMAN_ACCEPTANCE.md` with the manual visual, keyboard, screen-reader, contrast, zoom, cross-browser and link-review matrix. The actual human inspection and sign-off remain outstanding.

- [x] Corrected a historical Rule 70 tariff-model defect discovered during primary Gazette verification: GN R.1996/1984 inserted a 10% uplift from 7 September 1984, and GN R.210/1989 replaced it with 70% from 10 March 1989. The former model incorrectly treated the entire pre-February-1989 period as 0%. `lean/CriminalAndTariffModels.lean` now separates pre-September-1984 (0%), September-1984–March-1989 (10%), March-1989–October-1991 (70%), November-1991–June-1993 (100%) and post-July-1993 (0%) regimes.

- [x] Image-reviewed the complete English GN R.3397/2023 Gazette viewer-page sequence (PDF pages 21–44) for the 23 substituted forms; checked titles, sequence and major structure against the transcription. This was not line-by-line field proofing; body-level transcription audit remains open.

- [x] Ingested the North West Division's Judiciary-hosted Practice Directives Amendment 1 of 2026, effective 13 April 2026, into `docs/LOCAL_DIRECTIVE_NORTH_WEST_2026.md`, with rule crosswalk, operative deadline catalogue, source-page references and a documented source-file provenance discrepancy. Added selected Lean models for PD 14 urgency, PD 15 trial-date allocation, PD 16A mandatory mediation, PD 18 judicial case management and PD 23 e-justice filing. This does not complete the other eight Divisions or all North West sub-directives.

- [x] Added `docs/RULE_SUBRULE_INVENTORY.md`, a structural inventory for all 91 Rule identifiers with source ranges and extracted numbered-paragraph markers. `scripts/check-legal-coverage.py` checks that its identifier set matches `SOURCE_COVERAGE.md`. This does not close the substantive Rule semantic-coverage criterion.

1. **Form 25 primary source:** **closed**. The official GN R.518/2009 Gazette scan was retrieved; Form 25 on pp. 64–65 was image-compared and two section-reference errors were corrected. See `forms/FORM_SOURCE_AUDIT.md` and `forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md`.
2. **Form proofing:** independently compare all 38 active-form working texts with the controlling Gazette/original source page images, recording proofed version, page range, reviewer and corrections. A successful Lean catalogue proof is not a transcription proof.
3. **Rule coverage:** complete subrule, exception, proviso, discretion, actor, precondition, deadline and consequence mapping across all 91 Rule identifiers; add negative tests for prohibited or missing conditions. “Partial model” remains the honest status for most Rules.
4. **Tariffs:** the three previously identified ellipses are source-classified. Rule 68 items 5(d)(xi) and 10 are blank in GN R.858/2020 and GN R.6753/2025; Rule 70 Section D4 was expressly deleted by GN R.1157/2020. No fee amounts are inferred.
5. **Form semantics:** add field-level schemas, conditional requirements, validation predicates and Rule-to-form traceability for all active forms; keep text transcription, visual proofing and semantic modelling as separate statuses.
6. **Amendment chronology:** an annotation-derived impact index now maps all 123 instruments at Rule level: 107 from the supplied consolidation, six older tariff instruments from AfricanLII's consolidated amendment annotations; GN R.1546/1978, R.1577/1979, R.1996/1984 and R.210/1989 have Gazette-reproduction checks, and five later Gazette overlays. Six secondary-source mappings still require primary Gazette verification; complete affected-subrule/form-version mapping and proof of arbitrary historical-version selection against the effective-date sequence remain open.
7. **Calendars and deadlines:** add verified local-division term/recess calendars and local court-day definitions; verify public-holiday declarations and all rule-specific deadline specifications against current official sources.
8. **Source integrity and tests:** complete predicate-level source citations, ontology/source/code consistency checks, semantic boundary tests and negative tests; audit all model assumptions against source wording.
9. **Legal review:** obtain independent South African High Court procedural-law review of the consolidated model and the public guide. Automated compilation is not legal validation.
10. **Published site:** perform a human visual inspection across desktop/mobile widths and verify all interactive rule/form links in the deployed site. CI checks and successful deployment do not establish visual or substantive correctness.
11. **Current-law release:** produce a dated, fully reconciled consolidated text or a rigorously complete overlay set, with commencement dates and supersession rules proved. The supplied 4 July 2025 consolidation plus selected overlays is not yet a complete consolidated statement of current law.

### Current completion boundary

All 38 active Schedule identifiers have working-text coverage (29 First Schedule, including Form 16B, and 9 Second Schedule). The Department portal's 19 PDFs have no unresolved currency classification. Form 25's primary Gazette source and page-image comparison are now closed; the remaining form work is full-set proofreading and semantic modelling. The repository as a whole is not complete until the remaining criteria above are satisfied. The item-by-item evidence, dispositions and external dependencies are tracked in [docs/OUTSTANDING_COMPLETION_BOUNDARY.md](docs/OUTSTANDING_COMPLETION_BOUNDARY.md).


**Status:** Active formalisation; initial executable core in place  
**Primary source:** `Uniform-Rules-of-Court.md`  
**Base source version represented:** supplied text updated to 4 July 2025; last reviewed there for updates 30 May 2025. Later Gazette amendments are tracked separately in AMENDMENT_REGISTER.md (research cut-off 19 December 2026).  
**Implementation:** Lean 4 / Lake, built from the repository root  
**Working branch:** `main` (no auxiliary branches)

This file is the authoritative work ledger for the formalisation. A topic is not marked complete merely because it appears in the ontology or has a descriptive note: completion requires a source-linked Lean model, meaningful propositions, and a successful CI build.

## 1. Completed repository groundwork

- [x] Converted the supplied 180-page source PDF into `Uniform-Rules-of-Court.md`, retaining rule numbering, amendment annotations and schedules.
- [x] Recorded the source's stated update/review dates and conversion limitations.
- [x] Created `ONTOLOGY.md`, distinguishing Rule 1 express definitions, rule-established concepts and derived relationships.
- [x] Established the root Lake project and Lean toolchain.
- [x] Added a GitHub Actions workflow for Lean compilation.
- [x] Added this progress ledger.

## 2. Formalisation completed to date

The executable model is split across seven Lean modules: foundational rules, procedural infrastructure, selected rule-specific models, civil-action sequences, trial/remedial models, criminal/tariff models and the Schedule catalogue.

### Rule 1 — foundational vocabulary

- [x] Distinct action and application proceeding constructors, with a proof that the constructors are disjoint.
- [x] Summons and combined summons; combined summons requires particulars of claim.
- [x] Court-day predicate excludes public holidays, Saturdays and Sundays.
- [x] Legal practitioner, advocate and attorney categories.
- [x] Procedural role vocabulary for parties, judicial officers, registrar, sheriff and related statutory inclusions.
- [x] Registrar includes assistant registrar.
- [x] Sheriff includes acting sheriff, deputy sheriff and designated process server.
- [x] Party representation is modelled without identifying representative and represented party.
- [x] “Deliver” is a conjunction: copies served on every party **and** original filed with registrar; omission of either limb defeats delivery.
- [x] Rule and Schedule identifiers; rule-backed values; court-day list counting and a count upper-bound theorem.

### Rules 2–3A — court administration

- [x] Rule 2 term/session boundary direction and executable adjustment against a supplied date-ordered calendar, excluding weekends and public holidays.
- [x] Rule 2 Gazette notice, recess suspension, minimum judge availability, directed duties and Judge President alternative-time/place powers.
- [x] Rule 3 registrar office hours, distinct process windows (including notice of intention to defend until 16:00), and exceptional/judge-directed out-of-hours acceptance are represented.
- [x] Rule 3A has a partial six-week notice and supporting-material model; remaining subrules are outstanding.

### Rules 4–5 — service and citation

- [x] Rule 4 method-specific alternatives for personal, residence/business, employment, domicilium, corporate, agent, partnership, local-authority and joint-representative service.
- [x] Rule 4 Sunday prohibition is limited to civil process/acts other than issue or execution of a warrant of arrest; court/judge direction is retained as an exception.
- [x] Rule 4 preferred 07:00–19:00 service window is represented as a preference with a circumstance-based exception, not an absolute validity condition.
- [x] Rule 4 explanation of process contents and recording that explanation in the return, affidavit or signed receipt.
- [x] Rule 4 domestic proof categories and foreign-service server/certificate channels.
- [x] Rule 4A subsequent-document service addresses and channels are modelled; GN R.6975's repeal of subrule (5) is recorded in the amendment register. No current prohibition on electronic filing of originals is asserted. Current e-Justice service/fallback requirements are modelled separately.
- [x] Rule 5 initiating-process foreign-service leave, claim/jurisdiction/method particulars, non-personal-service whereabouts and inquiry particulars, court-ordered next-step period and publication-form requirements.
- [x] Rule 5(3) alternative hearing-based leave request for foreign service of documents that do not institute proceedings.

### Rule 6 — applications

- [x] Ordinary and ex parte notice-of-motion requirements, including First Schedule Forms 2(A) and 2 respectively.
- [x] Ordinary application notice recipient logic, address within 25 km, available electronic/postal/facsimile addresses, and minimum notice periods.
- [x] Seasonal exclusion from 21 December to 7 January for the specified opposition/affidavit periods, with the Rule 6(12) and Rule 43 exceptions.
- [x] Respondent notice of opposition, address particulars, answering affidavit and question-of-law-only notice; applicant replying affidavit and further-affidavit discretion.
- [x] Five-day hearing-allocation and registrar-notification sequence; no-opposition set-down before noon on the court day but one.
- [x] Ex parte leave-to-oppose, urgent affidavit contents, State-defendant 15-day minimum, 24-hour return-day anticipation, Master pre-filing submission, interlocutory applications, renewal, counter-applications, oral-evidence/referral and affidavit strike-out gates.

### Additional source-specific formal models

- [x] Rule 3A: six-week advance notice and supporting affidavit/document predicates.
- [x] Rule 7: authority challenge timing/consequences, appeal set-down and advocate-instruction powers, execution/signature requirements, the State Attorney exception and express repeal of subrule 7(5)(b).
- [x] Rule 10: plaintiff joinder predicates, including common substantial questions of law or fact.
- [x] Rule 15: proceedings do not terminate solely because of death, marriage or another change of party status.
- [x] Rule 8: modelled Form 3 summons/registrar issue, ten-day appearance minimum, annexures, set-down, Rule 17 cross-application, affidavit defence and reply, admissions, signature evidence, refusal/plea, security de restituendo, principal-case entry, ipso facto final judgment and security lapse.
- [x] Rule 57: modelled ex parte curator applications and medical evidence, curator ad litem appointment/report, Master referral, hearing, curator bonis extension, release notice/report and final-order pathways; recorded subrules 12 and 16 as repealed by GNR 1603 effective 1 February 2022.
- [x] Rules 11–14: added selected consolidation, intervention, third-party notice and partnership/firm/association procedure models.
- [x] Rules 16 and 16A: added selected attorney representation/withdrawal and amicus curiae notice/admission gates.
- [x] Rules 17–18: selected combined-summons response timing and material-facts/numbered-paragraph pleading constraints.
- [x] Rules 19–29: added source-specific partial models for notice to defend (including the stated recess exclusion and State-defendant extension), declarations, further particulars, pleas/deemed admissions, exceptions, reconvention, replication, barring, Rule 27 relief, amendments, closure of pleadings and trial set-down. These models do not yet cover every subrule or exception.
- [x] Rules 31–32: added selected models for non-liquidated default judgment/rescission and the enumerated summary-judgment claim classes.
- [x] Rules 33–34A: added partial models for agreed special cases/separate issues, settlement offers and tenders, acceptance/default enforcement, without-prejudice protection, and interim-payment thresholds/discretion.
- [x] Rules 37B and 38A: added selected administrative-archiving triggers/extensions and referee-referral consent/particulars.
- [x] Rule 41: withdrawal before/after set-down gates, abandonment of favourable judgments in whole or part, withdrawal/abandonment costs, immediate registrar notification of settlement/postponement/withdrawal, and written-settlement judgment application.
- [x] Rule 42: rescission/variation grounds, mero motu or affected-party initiation, notice to affected parties, and limited correction of ambiguity/patent error/omission.
- [x] Rule 43: four interim matrimonial relief categories, Form 17 sworn application, signature/address/email, sheriff/attorney service, ten-day sworn reply and 15-km address, automatic bar, summary hearing and notice, judicial evidence/order and variation for material change or inadequate contribution.
- [x] Rule 44: personal service of divorce/nullity process unless court authorises an alternative, and continuation before another court after postponement of an undefended matter.
- [x] Rule 36: added partial medical-examination notice and expert-evidence notice models.
- [x] Rule 39: added selected trial non-appearance and proof/burden gates.
- [x] Rule 41: added withdrawal and written-settlement enforcement gates.
- [x] Rule 50: added selected civil-appeal prosecution and hearing-date timing constraints.
- [x] Rule 10A: added the mandatory joinder and notice requirements for law and Rules Board validity challenges.
- [x] Rule 45: added selected writ, movable attachment, inventory and sale requirements.
- [x] Rules 49, 49A, 50, 51, 52 and 53: selected civil and criminal appeal timelines, criminal notice/record responsibility, appeal set-down, service hierarchy (including the incarcerated-appellant hard-copy route), reserved-law record copies/electronic-copy fee exemption and review-record access; Rule 49(13)'s 2026 good-cause security application is separately modelled.
- [x] Rule 58: added selected interpleader notice, minimum claim periods and applicant affidavit requirements.
- [x] Rule 53: added selected review notice, supporting-affidavit and record-dispatch/availability constraints, including the 2026 15-day record dispatch and e-Justice/email/hard-copy access routes.
- [x] Rules 45A and 47: added selected order-suspension and security-for-costs demand/application gates.
- [x] Rules 59–66: added selected sworn-translator admission, certified/alternative translation, interpretation, hearing-bundle, foreign-document authentication, document-destruction, commissioner-enrolment and writ-duration models.
- [x] Rule 67: encoded the two extant court-fee entries in cents, exactly as stated in the supplied consolidation.
- [x] Rule 67A: added selected costs-scale default and taxation predicates.
- [x] Rule 38: added selected subpoena, document-production, affidavit-evidence and audiovisual-link predicates.
- [x] Rule 40: added the source-stated indigent-litigant eligibility and supporting-document gates.
- [x] Rule 37A: added selected judicial-case-management designation, trial-readiness certification, conference-preparation and judicial-separation gates.
- [x] Rules 47A and 64A: added the legal-aid security exemption and 30-year criminal-record archival-transfer requirements.
- [x] Rule 71: represented repeal subject to the appended Schedule preservation exception.
- [x] Amendment provenance: recorded 15 express rule/subrule/historical-tariff repeal entries, three omitted provisions and Rule 37A's 2019 reinstatement, including Rule 3A, 6, 7, 9, 30, 32, 37A historical version, 41A, 45, 49, 57, 67 and 69.
- [x] Rules 54–56: base-snapshot criminal procedure models; Rule 54 is now overlaid with GN R.7531's 2026 DPP/private-prosecutor indictment and subpoena process, Form 16B, service/return particulars, audiovisual link evidence, contempt-fine warrants and trial-place applications.
- [x] Rule 57: expanded ex parte curator application, medical evidence, curator ad litem report, Master referral, hearing, curator bonis extension, release notice/report and final-order pathways; subrules 12 and 16 are recorded as repealed.
- [x] Rule 57A: modelled POCA application types, Rule 6/First Schedule form requirements, combined property-order applications, particulars/draft order, interlocutory applications, curator powers and court outcomes.
- [x] Rule 68: 51 source-visible fixed sheriff tariff entries, including the updated November 2025 rates and Rule 68 item 9 at R9.00 per A4 page, separate percentage commissions, travel origin/apportionment, postage, insurance, bank charges, possession, inventory, urgent and criminal-attendance constraints. Items 5(d)(xi) and 10 are blank in both the 2020 and 2025 substituted tariffs; no current fee wording is present and no values are invented.
- [x] Rule 69: practitioner appearance scales and reservation-fee percentages.
- [x] Rule 70: 28 base-snapshot attorney tariff entries, percentage tiers, historical tariff periods, taxation jurisdiction, bills/certificates, wasted costs, misbehaviour, page-count and taxation-period rules; separate 28 November 2025 overlay updates changed rates. Section D4 is a deleted historical tombstone under GN R.1157/2020, not a current fee item.
- [x] Schedule catalogue: all 35 base First Schedule and 10 Second Schedule titles, express repeal status and eight dated repeal records; Form 2(A) is distinguished from Form 2A. Current 2026 overlay adds First Schedule Form 16B, with a 39-field schema and an accessible Markdown working transcription. A Lean theorem checks the effective 2026 list has 36 entries.
- [x] Rules 26–27: five-day bar notice, default condition, extension and good-cause condonation model.
- [x] Rules 30/30A: irregular-step challenge windows and ten-day non-compliance notice; numeric Rule 30(2) limits (10-day notice, minimum 10-day cure period, 15-day application window), set-aside scope/remedy predicates, enumerated Rule 30A default sources (including Rule 37A judicial case management), and continuing-default enforcement gateway.
- [x] Rule 35: discovery demand and twenty-day discovery-on-oath period.
- [x] Rule 37: selected discovery, pre-trial conference and minutes timing requirements.
- [x] Rule 41A: mediation notice, urgent dispensation, pre-judgment referral and leave after commencement, signed minute/agreement, suspension/uplift and 30-day deemed completion, extension notice, partial-party/issue mediation, confidentiality, completion minute, without-prejudice offer protection and equal fee allocation. Subrules 9(a) and 9(b) are expressly omitted from the 4 July 2025 text.
- [x] Rules 46/46A: ordinary immovable execution gate and residential-property court-consideration predicates.
- [x] Rule 48: taxation-review time sequence represented as a typed timetable.
- [x] Added a complete identifier catalogue for the 71 base rules and lettered rules, with conservative coverage statuses.
- [x] Added typed cross-cutting models for normative modality, actors, procedural artefacts, procedural stages, source-backed transitions, deadline conventions, source version and Schedule-qualified form identities.
- [x] Added a source-line coverage index for operative rule headings and all First/Second Schedule form identifiers.
- [x] Added a typed GN R.3397/2023 substitution set for all 23 forms (15 First Schedule and 8 Second Schedule), with Lean proofs for the per-schedule counts, total count, uniqueness and exclusion of the later Form 16B insertion.

### Build and proof quality

- [x] Removed two vacuous reflexivity theorems from the initial core and replaced them with a meaningful action/application constructor-disjointness theorem.
- [x] CI failure diagnosed: `lean-action` auto-configuration required a Lake manifest that the repository did not contain.
- [x] CI workflow changed to install the declared toolchain, run `lake update`, then run `lake build`.
- [x] Diagnosed that earlier green CI runs were false assurance: Lake reported `Nothing to build` because the package had no default target. The workflow exit code alone did not prove compilation.
- [x] Declared the Lean library with `@[default_target]` and explicitly listed all module roots, including the civil-action sequence and trial/remedial models.
- [x] Expanded seven-module Lake target compiles the formalisation roots in CI; each new module is part of the default target. Latest verification is recorded in the coverage assessment below.

## 3. Outstanding formalisation work

### Current coverage boundary

The base consolidation contains 89 rule identifiers (71 base Rules and 18 lettered Rules). The current catalogue adds Rules 1A and 1B from GN R.6975/2025, so it contains 91 identifiers (71 base Rules and 20 lettered Rules).
Rule 1 has foundational coverage; 87 identifiers have at least one partial
source-derived Lean model; Rule 9 is explicitly repealed because its
heading/content is ellipsised in the supplied consolidation. No identifier is
now left catalogue-only. This is a coverage milestone, not a claim that all
subrules of those 87 Rules have been formalised.

Selected models now exist across Rules 2–8, 10–71, including the additional
criminal-process, curatorship, sheriff, intermediary, practitioner-fee and
taxation models in `CriminalAndTariffModels.lean`. The present catalogue
therefore has 89 partial source-derived models, Rule 1 foundational coverage,
and Rule 9 expressly repealed; the 91 identifiers are all accounted for. The models remain partial
where the source contains unrepresented subrules, exceptions, procedural
alternatives or discretionary outcomes.

The historical source catalogue contains 35 First Schedule entries and 10 Second
Schedule entries, including express repeal status. The current 2026 overlay
adds Form 16B after Form 16A, bringing the current First Schedule to 36 entries.
Form 16B has a 39-field Lean schema and Markdown working transcription. Working text is available for all 38 active Schedule identifiers: the 23 forms substituted by GN R.3397/2023, 14 additional active forms, and Form 16B under GN R.7531/2026. Current Forms 2 and 2(A) are sourced to GN R.3/2016 and current Form 17 to GN R.1318/2018; the Department portal copies are legacy versions. Form D's body is verified against the Department-hosted original Rules PDF. Line-by-line proofreading of the active forms, complete field-level schemas and Rule-to-form validation remain outstanding. Form 25's primary Gazette retrieval and page-image comparison were closed on 19 December 2026.

### A. Rule-by-rule semantic completion

- [ ] Rules 2–6: complete all term/session publication and judicial-direction
  variants, calendar-version data, registrar exceptional acceptance, remaining
  domestic/foreign service proof and transmission, and every ordinary,
  ex parte, urgent and interlocutory application outcome. Executable core
  models now cover Rule 2 boundary adjustment/recess/directions, Rule 3 windows,
  Rule 4 method-specific service, Rule 5 leave and Rule 6 principal pathways.
- [ ] Rules 7–18: complete authority and representation requirements, provisional
  sentence, remaining joinder and party-substitution cases, partnership/entity
  variants, and all summons/pleading content and service alternatives.
- [ ] Rules 19–29: complete every notice-to-defend calculation and exception,
  pleading variant, further-particulars pathway, exception/strike-out outcome,
  bar/condonation route, amendment objection/leave, close-of-pleadings trigger
  and trial set-down condition.
- [ ] Rules 30–48: remaining gaps are subrule-specific: Rule 30/30A sanctions and exceptions; Rules 31–34A full judgment/settlement alternatives; Rules 35–36 third-party discovery and expert/cost variants; Rules 37/37A complete conference and judicial directions; Rule 38 commissions and evidence admissibility; Rule 39 evidentiary order and judicial discretion; Rule 41 residual costs/postponement consequences; Rules 45–46 residual incorporeal attachment and sale/distribution exceptions; Rule 46A discretionary court powers; Rule 47 security form and default consequences; and the remaining execution-sale and taxation-review exceptions.
- [ ] Rules 48–53: complete taxation review, civil appeal and criminal appeal/
  review procedures, including all record, prosecution, set-down and
  reinstatement alternatives.
- [ ] Rules 54–57A: complete all criminal process, service, circuit-court
  administrative returns, mutatis-mutandis provisions, curator reports,
  judicial discretion and POCA curator application outcomes.
- [ ] Rules 58–67A: complete interpleader claimant responses and hearing
  outcomes, translation/interpretation, records, authentication, destruction,
  commissioner enrolment, writ duration, court fees and costs-scale rules.
- [x] Rules 68–70: classify Rule 68 items 5(d)(xi) and 10 as blank in both GN R.858/2020 and GN R.6753/2025; classify Rule 70 Section D4 as expressly deleted by GN R.1157/2020.
  independently verify all encoded amounts, disbursements, caps and historical
  amendment dates against the Gazette. Complete any omitted item-level
  exceptions and practitioner tariff updates.
- [ ] Rule 71: complete the retained legacy-rule schedule and legal effect of
  the repeal provision.
- [x] Rule 9: verified the source's express repeal by GN 992 in G. 35932 with effect from 1 January 2013; encoded repeal status and provenance rather than inventing the former rule text.

### Rule 30/30A refinement (18 December 2026)

- [x] Replaced the Rule 30 timetable's purely descriptive timing flags with a
  numeric refinement preserving all three independent limits in Rule 30(2).
- [x] Modelled the scope alternatives for setting aside an irregular step and
  conditioned remedial orders on the court's irregularity/impropriety finding.
- [x] Enumerated Rule 30A default sources separately: Rules, requests, notices,
  court orders, court directions and Rule 37A judicial case-management
  directions.
- [x] Required a continuing default after the notice period and an application
  on notice before the Rule 30A enforcement gateway is valid.
- [x] Full seven-module Lean build and unfinished-proof/axiom guard passed
  in CI #371 on 18 December 2026.

### Current-law source audit (18 December 2026)

- [x] Checked the Department of Justice / Rules Board Gazette index rather than assuming the supplied 2025 consolidation remained current.
- [x] Reconciled GN R.6230 against the supplied 4 July 2025 base: its Rule 41A(2)(a), Rule 68A(1)(a) and Rule 70 amendments are present in the source text. Rule 41A notice and Rule 68A fee models exist; exhaustive Rule 70 subrule/tariff semantics remain open. The amendment register now records ingestion as closed rather than implying the instrument is absent.
- [x] Identified GN R.6753 (GG 53572, 24 October 2025; effective 28 November 2025), replacing the Rule 68 sheriff tariff and Rule 70 attorney tariff.
- [x] Identified GN R.6504 (GG 53149; effective 19 September 2025) Rule 1 class-action definition and Rule 70 taxation procedure amendments; added the class-action definition predicate and confirmed Rule 70 notice, jurisdiction, discretion, document-request and wasted-cost models.
- [x] Identified GN R.6975 (GG 53897, 24 December 2025; effective 30 January 2026), amending Rules 1, 1A, 1B, 4A, 6, 37, 37A, 49, 49A, 50, 51, 52, 53 and 62.
- [x] Identified 2026 notices for Rule 54/Form 16B and Rule 49(13) security for appeal costs in GG 54757.
- [x] Added AMENDMENT_REGISTER.md with primary source links, commencement metadata, extracted tariff values, scope exclusions and remaining ingestion tasks.
- [x] Reconciled visible Rule 68 fixed rates and percentage caps against GN R.6753; item 9 is R9.00/page; items 5(d)(xi) and 10 are source-confirmed blank entries in both the 2020 and 2025 tariff. Rule 70 now has an effective-2025 overlay; D4 is a deleted historical marker under GN R.1157/2020.
- [x] Obtained and transcribed the primary texts of GG 54757 RG 7531 and RG 7532; both expressly commence 3 July 2026. Rule 54/Form 16B and Rule 49(13) are modelled; CI #255, #257 and #259–#260 passed, The subsequent Rule 54 service-condition refinement passed CI #290; the corrected Form 16B 39-field theorem passed CI #291.
- [x] Extract the source consolidation's 1965–2025 amendment chronology and append the five verified post-consolidation instruments through July 2026. A 123-record chronology is stored in `docs/AMENDMENT_CHRONOLOGY.md` and in a typed Lean list with date-validity/count theorems. Rule-by-rule mapping of every historical instrument remains incomplete; the 4 July 2025 base snapshot remains unchanged and is not a current-law consolidation.
- [x] Added Rule 1B registered-user contact maintenance, service-desk assistance and upload/outage/rejection paths; added GN R.6975 changes for Rules 4A, 6(12)(c), 37(6)(j) and 37A conference mode/record inclusion.
- [x] Added selected source-backed GN R.6975 gateways for Rules 49A, 50, 51, 52, 53 and 62: criminal appeal address notice/record responsibility, appeal set-down, service hierarchy, reserved-law record copies, review record access, and court-file/electronic-bundle requirements.
- [x] Expanded Rule 1B for PDF segmentation, image-resolution controls, original-format and hard-copy retention, electronic exhibits, late-after-closing filing, service scope, registered-user receipt limits and electronic adjudication.
- [ ] Complete remaining subrule-level details and exceptions in Rules 49A, 50–53 and 62; these models are not exhaustive.
- [x] Lean CI #234 passed the Rule 68/70 tariff overlay; #239–#240 passed e-Justice registration and Rules 4A/6/37/37A; #255–#262 passed Rule 49A/50–54, Rule 49(13), Form 16B, Rule 54 refinements and Rule 41A urgent-dispensation logic. The later Rule 54 service proof and Form 16B field-count corrections passed CI #290–#291.

### Current amendment ingestion progress (18 December 2026)

- [x] Added source-linked e-Justice foundations for Rules 1A/1B: court-operation applicability, the pre-existing-case conventional-method exception, registered-user service channels subject to sheriff/court-order exceptions, PDF/legibility/password/file-size controls, the non-PDF exhibit exception, hyperlink restrictions, outage fallback, filing receipt, registrar rejection notice and one-day correction path.
- [x] Tightened Rule 1B(10): in an operational court, new cases must use e-Justice; cases commenced before activation continue conventionally unless the parties agree or the presiding judge directs e-Justice; where the system is not operational, the conventional method applies. Machine-checked the new-case, legacy-case and consent/direction branches.
- [x] Added the six Rule 1B(1) application areas as a typed catalogue and proved its six-entry count and duplicate-free status. Rules 1A and 1B are now distinct identifiers in the 91-entry current rule catalogue, with distinct A/B suffixes.
- [x] Added GN R.6975 Rule 49 leave-to-appeal timing alternatives (15 days from order, later reasons, or good-cause extension), numeric 15-day leave-to-appeal alternatives, 60-day appellant / 10-day respondent set-down windows, lapse condition, appeal record delivery and formatting (including two registrar copies when e-Justice is unavailable, additional copies only on registrar request, certification, service on all parties and the merits exception for omitted formal documents), and 15-/10-day heads-of-argument timing; Rule 50 distinguishes the appellant's 40-court-day deadline from the respondent's right to apply at any time before the 60-court-day expiry if the appellant has not applied, requires written application, simultaneous notice and representation-sensitive address particulars, and deems the appeal duly prosecuted on application.
- [x] Added an explicit Rule 30(2) predicate with numeric 10-day notice, minimum 10-day cure period and 15-day application limits, plus the knowing-further-step bar.
- [x] Added GN R.7532 Rule 49(13) security-for-costs application gateway: good cause, application to the court granting leave or appeal court, and registrar fixes amount only if ordered.
- [x] Added GN R.7531 Rule 54 criminal indictment/subpoena process, Form 16B field catalogue, 3 July 2026 commencement, and current First Schedule overlay (36 entries including Form 16B).
- [x] Updated all 50 previously catalogued Rule 68 fixed-entry amounts to the rates in GN R.6753, and added item 9 at R9.00/page. The catalogue now has 51 entries.
- [x] Removed Rule 68 item 9 from the source-gap list; items 5(d)(xi) and 10 are confirmed blank in GN R.858/2020 and GN R.6753/2025.
- [x] GN R.6753 Rule 70 tariff fully extracted through Sections A–F; added a separately versioned effective-2025 overlay for all changed fees, the R350 minimum E1/E2 item, and R2 portal upload fee. Section D4 is explicitly deleted by GN R.1157/2020 and is not a current source gap.
- [x] Corrected Rule 68 movable-sale commission cap to R14,444, payment caps/minima to R1,032/R106, withdrawal cap to R712, criminal attendance cap/rate to R712/R157 per hour, insurance to R56, sheriff possession/inventory amounts, and travel to R8/km.
- [x] Rule 1B core upload, system-failure, rejected-document, service-desk, registration, service, exhibit, file-size, hyperlink and deadline paths are represented. [ ] Exhaustive exception and local operational-status review remains.
- [x] Selected GN R.6975 models now cover Rules 49A, 50–53 and 62. [ ] Exhaustive subrule/exception coverage remains.
- [x] Primary text for Rule 54/Form 16B (GG 54757 RG 7531) and Rule 49(13) security (RG 7532) has been ingested and modelled; both commenced 3 July 2026. [ ] Visual facsimile of Form 16B and independent legal review remain.
- [x] GitHub Actions #239 passed for e-Justice registration/service-desk additions; #240 passed for Rules 4A, 6, 37 and 37A. #234 passed the Rule 68/70 tariff overlay. GitHub Actions #255 is green: Rule 49A/50–54, Rule 49(13), Form 16B field catalogue and 2026 schedule identity all passed the unfinished-proof guard and full seven-module Lake build. GitHub Actions #257 passed the Rule 54 issuer, service-return, committed-for-sentence and contempt-warrant refinements. GitHub Actions #259 passed the 2026 Form 16B/Rule 54 schema and current schedule mapping. GitHub Actions #260 passed the good-cause Rule 49 security predicate. GitHub Actions #261 passed the initial Rule 41A mediation-election notice model. GitHub Actions #262 passed the corrected Rule 41A predicate, including urgent-court dispensation of both notice requirements. GitHub Actions #265 passed the Form 16B-after-16A schedule ordering and #266 passed Rule 54 original-on-request/electronic-service proof requirements. GitHub Actions #267 passed the final Rule 41A field-name clarification. #268 passed the 23-entry typed 2025–2026 amendment provenance ledger. GitHub Actions #269 passed the Rule 49 security-order consequence theorem. The latest Lean source through the 23-entry dated amendment ledger and Rule 49/54/41A models passes the unfinished-proof guard and full seven-module Lake build.

### B. Schedules and source traceability

- [x] Transcribe the 15 First Schedule and 8 Second Schedule forms in GN R.3397/2023; independent proofreading and field-level modelling remain open.
- [x] Transcribe all 14 active forms outside GN R.3397/2023, including the five additional First Schedule forms and Second Schedule Form D. Form 25's primary Gazette comparison was completed on 19 December 2026; 17 active forms still require full field-by-field page-image proof.
- [x] Transcribe and model Form 16B from GN R.7531/2026. Form G remains expressly repealed.
- [x] Add current Gazette-derived working transcriptions for Forms 2 and 2(A) (GN R.3/2016) and Form 17 (GN R.1318/2018); identify the DoJ portal PDFs as legacy copies.
- [x] Verify Second Schedule Form D against the Department-hosted original Rules PDF.
- [x] Catalogue all Schedule form/instrument identifiers, titles and express
  repeal status; distinguish First Schedule Form 2(A) from Form 2A.
- [ ] Extend source-location metadata from rule headings to every Lean
  predicate, structure field, theorem and source paragraph.
- [x] Parse and type the 123-instrument effective-date chronology from the supplied consolidation and post-consolidation Gazette overlays. [ ] Complete rule-by-rule subject mapping for every historical instrument and arbitrary historical-version queries.

### C. Temporal semantics and verification

- [x] Provide an executable deadline-window counter with rule-configured
  trigger-day, expiry-day, weekday, public-holiday and special weekday
  exclusions, plus court-day regression examples.
- [x] Represent the Rule 70 16 December–15 January excluded days in its
  inspection/objection period model and the taxation-set-down exceptions.
- [x] Add Gregorian elapsed-day arithmetic, leap-year handling, month/year
  shifts and explicit clamp-to-month-end versus same-day-number policies.
- [x] Integrate Gregorian date arithmetic with the selected source-linked
  trigger/expiry specifications; implement hour/minute arithmetic and
  clear-day/court-day date generation with explicit per-specification units.
- [ ] Extend this integration to every remaining deadline-bearing rule/subrule;
  verify triggers, exceptions, court-fixed periods and local civil-time anchors.
  The selected date specifications are not an exhaustive deadline catalogue.
- [x] Add a computable South African statutory public-holiday calendar: fixed holidays, Gregorian Easter/Good Friday/Family Day, Sunday observance, seventeen verified nationwide one-off declaration dates across 16 Gazette instruments (1999–2026), and caller-supplied future/limited declarations.
- [x] Generate inclusive, date-ordered South African calendar data for deadline counting and Rule 2 term-boundary calculations.
- [x] Encode all 64 published national Superior Court term/recess windows (28 for 2021–2027 under Directive 2/2019; 36 for 2028–2036 under Directive 1/2025) and all 16 Easter recesses; prove date validity and term/recess boundaries, and flag the 22 January 2024 overlap.
- [ ] Extend term/recess data beyond 2036 and incorporate division-specific practice directives, local recess-duty schedules and later one-off holiday declarations as separately versioned inputs.
- [ ] Add source-linked negative tests for omitted service, notice, filing,
  authority, time and supporting-document requirements.
- [ ] Audit all models for over-strong implications, omitted alternatives,
  vacuous predicates and theorem statements that merely restate assumptions.
- [ ] Add an explicit consistency layer comparing ontology terms, source
  paragraphs, coverage entries and Lean declarations.
- [ ] Obtain independent South African procedural-law review. CI compilation
  cannot establish legal correctness, completeness or current legal effect.

## 4. Formalisation discipline

1. **Source fidelity:** encode the supplied consolidation, not an assumed later version. Any later legal update must be a separately recorded source revision.
2. **No silent legal supplementation:** only sources already included directly in the repository's Uniform Rules source documentation may be used; no outside source is admitted by separate supply or web discovery.
3. **Modal precision:** distinguish mandatory language, permissions, discretions, prohibitions and conditions.
4. **Temporal precision:** do not treat every number of “days” as court days. The relevant rule controls the unit and exclusions.
5. **No vacuous theorem inflation:** reflexivity, restatement of a definition, or a theorem whose assumptions already contain its conclusion is not meaningful progress.
6. **Traceability:** every substantive proposition must identify its source rule and subrule in its documentation/comment.
7. **Honest coverage:** only a successful CI build validates compilation. It does not establish that the model is a complete statement of South African law or that every legal interpretation is correct.

## 5. Definition of completion

The source formalisation is complete only when:

- every operative rule and subrule in the supplied consolidation has either a source-linked Lean representation or a documented reason why it is not formalizable;
- every Schedule form/instrument is represented and cross-referenced;
- key preconditions, procedural transitions, time calculations, exceptions and legal effects have machine-checked propositions;
- source-version metadata and traceability are complete;
- the complete project builds in CI; and
- an independent legal/source review has checked the encoding against the supplied text.

**Current coverage assessment (18 December 2026):** the catalogue contains 91 Rule identifiers (71 base Rules and 20 lettered Rules, including Rules 1A and 1B). Of these, 89 have partial Lean models, Rule 1 has foundational coverage, Rule 9 is expressly repealed, and no identifier is catalogue-only. The latest seven-module Lean build and unfinished-proof/axiom guard passed in [GitHub Actions run #376](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50379253834) on Lean source commit `c948519ae568c7643ded0d561736f2b100db9cfe`. The run compiled the combined 38-entry active Schedule coverage theorem. Subsequent commits in this tranche changed documentation only. The passing run confirms compilation of the configured Lake targets and the new 14-form catalogue proofs; it does not validate legal interpretation, form currency or exhaustive coverage.

The deadline engine now includes Gregorian date/time arithmetic, court-day and clear-day counting, rule-specific excluded dates, month/year arithmetic with explicit month-end policy, forward and backward resolution, and source-linked date specifications for selected periods in Rules 1B, 6, 17, 26, 28–30, 34–38, 43, 45–48, 49A, 50, 51, 53, 57, 58, 68 and 70. It is not yet a complete deadline catalogue: many operative subrules and court-fixed periods remain unconfigured, and the trigger/expiry convention for every existing model still requires source audit.

The Schedule catalogue contains 35 historical First Schedule identities and 10 Second Schedule identities; the current First Schedule overlay contains 36 identities after insertion of Form 16B. Working text is now available for all 38 active Schedule identifiers: 15 First Schedule and 8 Second Schedule forms from GN R.3397/2023, 13 additional active forms outside that instrument, and Form 16B under GN R.7531/2026. The 38-entry Lean catalogue proves identifier coverage and uniqueness, not the correctness, currency or field semantics of each transcription. Remaining form work is line-by-line body/field proofreading of all 38 active transcriptions (a heading/sequence image pass was completed for the 23 GN R.3397 forms), field-level schemas and Rule-to-form traceability. The Department portal's 19 PDFs have been classified for currency; Forms 2, 2(A) and 17 are confirmed legacy copies with operative Gazette-derived versions separately transcribed. Form 25's primary Gazette comparison is closed. All three previously identified tariff ellipses are source-classified: Rule 68 items 5(d)(xi) and 10 are blank in GN R.858/2020 and GN R.6753/2025; Rule 70 Section D4 was deleted by GN R.1157/2020. No current fee text is inferred.

The source snapshot remains the 4 July 2025 consolidation with selected later overlays, not a complete current-law consolidation. Material outstanding work includes exhaustive subrule/exception coverage; transcription and validation of Schedule forms; full rule-by-rule mapping of the 123-instrument amendment chronology; local-division calendars and future term schedules; additional one-off public-holiday proclamations; source-location metadata at predicate level; semantic/negative-test audits; ontology/source/code consistency checks; and independent South African procedural-law review. These are substantive source and legal-review dependencies, not tasks that can be closed by a green compiler run.

## 6. Latest completion work — Rules 30 and 30A

- [x] Expanded Rule 30: notice to all parties and particulars of the
  irregularity are explicit; the Rule 30(3) hearing outcome distinguishes a
  judicial finding of irregularity from the discretionary remedies of setting
  aside, leave to amend and another appropriate order; Rule 30(4)'s restriction
  on further steps pending compliance, including the extension-application
  exception, is modelled.
- [x] Expanded Rule 30A: qualifying default categories, delivered notice,
  ten-day minimum period, continuing default, on-notice application and
  discretionary court order are represented. Striking out is not automatic.
- [x] Added machine-checked consequence theorems for the Rule 30 and 30A
  remedy gateways.
- [ ] Remaining work in Sections 3A–3C remains open: line-by-line body/field proofreading of all 38 active forms (Form 25's primary Gazette pages are checked; the 23 GN R.3397 forms have had a heading/sequence image pass); field-level form schemas and Rule-to-form relationships; complete local-division directives/calendars; and independent legal review. The three tariff ellipses are source-classified as published blanks/deletion; the Lean model proves no unresolved Rule 68/70 tariff text gaps remain (Lean CI #50416531558). Forms 2, 2(A) and 17 have current Gazette-derived transcriptions; Form D's official body source is verified. Form 6 remains expressly repealed.


## 10. Further source audit — Forms and proposed amendments (18 December 2026)

- [x] Confirmed that the supplied 4 July 2025 consolidation's Schedule pages contain form identifiers/titles and expressly direct readers to separate PDFs; they do not supply the complete printable form bodies.
- [x] Located the Department of Justice High Court Uniform Rules forms index. It publishes 19 PDFs (First Schedule Forms 2, 2(A), 6, 7, 8, 11–15, 17, 19, 21; Second Schedule A, B, C, E, F, H) and lists Forms 22–24 as repealed. All 19 PDFs are now classified: 14 were superseded by GN R.3397/2023, Forms 2 and 2(A) by GN R.3/2016, Form 17 by GN R.1318/2018, Form 6 is repealed, and Form 21 matches GN R.5560/2024.
- [x] Visually audited the English pages of GN R.3397/2023, GG 48571 (Gazette pages 69–92; internal form pages 21–44). It contains 15 First Schedule forms (1, 2A, 3, 7, 8, 11–16, 18–21) and 8 Second Schedule forms (A, B, C, E, F, H, I and J). The Gazette versions, not older DoJ portal copies, control for these forms.
- [x] Confirmed that DoJ portal copies of Forms 2(A), 7, 17, A, B, C and E retain legacy Supreme Court wording/layout; Form 21 is a later 22 November 2024 version reflecting the subsequent execution-sale amendments. No unresolved portal-PDF currency classification remains; source and field semantics remain distinct from portal status.
- [x] Verified the full Form 16B text and service-return alternatives directly against GN R.7531, GG 54757, pages 6–10. Its 39-field catalogue is machine-checked for count and uniqueness; its Markdown transcription remains explicitly a working template, not a facsimile.
- [x] Added a form-source audit explaining the primary-source boundary, portal coverage and why the remaining form bodies are not safely reconstructible from titles or legacy PDFs.
- [x] Added the Rules Board's 10 and 11 December 2026 proposals to the amendment register as proposals only: proposed Rule 1/4 service-of-process amendments (comments due 27 February 2027) and proposed online-portal sheriff interpleader tariff item (comments due 12 February 2027). Neither is treated as enacted law.
- [x] Transcribe the 23 GN R.3397/2023 form bodies and all 14 additional active Schedule form bodies; working texts are linked in the form-source audit.
- [x] Reconcile current First Schedule Form 21 to GN R.5560/2024; retain the 2023 text as historical.
- [x] Prove by Lean that all 38 active Schedule identifiers (including separately inserted Form 16B) are represented exactly once in the transcription catalogue.
- [ ] Independently proofread all 37 Schedule form transcriptions and the separate Form 16B transcription against source page images.
- [ ] Retrieve the GN R.518/2009 Gazette form page for Form 25 and compare it with the existing working transcription.
- [ ] Complete field-level schemas, validation predicates and rule-to-form traceability. The current Lean proofs establish identity and transcription availability, not form semantics.


## 11. Calendar and historical chronology extension (18 December 2026)

- [x] Implemented Gregorian weekday derivation and Meeus/Jones/Butcher Easter computus for Gregorian years from 1583 onward.
- [x] Implemented the 12 recurring South African statutory public holidays, Good Friday/Family Day and automatic Monday observance when a holiday falls on Sunday.
- [x] Added seventeen verified nationwide one-off dates across 16 section 2A Gazette instruments (1999–2026), including the 1999 election day and the 2004, 2006, 2008, 2009 and 2011 declarations previously omitted, and 4 November 2026 election day. Future, older-unverified and geographically limited proclamations remain explicit inputs.
- [x] Generated inclusive, date-ordered South African calendar ranges and used them in a Rule 2 term-boundary example and deadline-calendar regression.
- [x] Added all 64 national Superior Court term/recess windows for 2021–2036 and sixteen Easter recesses from the Judiciary's published determination; the 22 January 2024 source overlap is explicitly flagged.
- [x] Added 2027 regression proofs for Easter, Good Friday, Family Day and observed Human Rights Day; added tests for the 2026 election-day public holiday and its generated calendar classification, the 2027 Day of Goodwill Sunday observance and the observed Monday after a caller-supplied declared holiday.
- [x] Extracted 117 unique amendment/correction entries from the supplied consolidation, retained GN R.841 as the correction to GN R.645, added original GN R.48 and five later instruments, and produced a typed 123-record chronology.
- [ ] Complete local-division sitting schedules, future annual term schedules and rule-by-rule historical amendment subject mapping.


## 12. One-off public holiday proclamations (18 December 2026)

- [x] Added seventeen verified nationwide section 2A declaration dates spanning 1999–2026 to the default calendar; the catalogue remains explicitly non-exhaustive.
- [x] Added the 4 November 2026 local-government election public holiday (Proclamation Notice 346, GG 55352) and a proof that it reaches the generated court calendar.
- [x] Added [docs/PUBLIC_HOLIDAY_CALENDAR.md](docs/PUBLIC_HOLIDAY_CALENDAR.md) with the statutory basis, proclamation sources, 2021–2036 term and Easter recess schedule and remaining jurisdictional limitations.
- [ ] Extend the proclamation catalogue to all historical one-off public holidays and jurisdiction-specific declarations; add future proclamations when gazetted.


## 13. Date-based deadline engine (18 December 2026)

- [x] Connected rule-configured calendar/court/clear-day specifications to actual Gregorian dates and the generated South African calendar.
- [x] Added a bounded resolver that returns the earliest expiry date satisfying the configured day count.
- [x] Made the Rule 1 next-court-day adjustment an explicit policy choice rather than silently applying it to every rule.
- [x] Proved Easter-period court-day counting and 2026/2027 weekend/public-holiday expiry adjustment examples.
- [x] Added date-level deadlines for Rule 30(2) (10/10/15 days), Rule 49(3) (15 days from order or later reasons, with dated extension), Rule 50 (40/60-day appellant/respondent windows) and Rule 53(1) (15-day record dispatch).
- [x] Added [docs/DEADLINE_CALENDAR_MODEL.md](docs/DEADLINE_CALENDAR_MODEL.md).
- [x] Added exact local civil hour/minute arithmetic and month/year arithmetic with explicit month-end policy (`clampToMonthEnd` or `requireSameDayNumber`).
- [ ] Add source-verified trigger and expiry specifications for every rule/subrule and implement court-fixed periods.


## 14. Deadline resolver boundary and failure-path regression (18 December 2026)

- [x] Added explicit regression cases for clear calendar days (excluding both interval boundaries), clear court days, rule-specific weekday exclusions and caller-declared one-off holidays.
- [x] Added failure-path cases for invalid Gregorian dates, insufficient bounded search fuel and insufficient Rule 1 adjustment fuel.
- [x] Added leap-day validity and invalid-month checks.
- [x] Made `startsAfterTrigger` operative in interval trimming and the calendar-day fast path; added regression proofs for both counting and resolved expiry (verified in CI #339).
- [x] Verified the expanded Lean suite, including the unfinished-proof/axiom guard, in [CI #338](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50362775362).


## 15. Rule 1 court-day computation correction (18 December 2026)

- [x] Rechecked the date-based Rules 30, 49, 50 and 53 periods against Rule 1's express definition: an unqualified period expressed in days is computed in court days (excluding public holidays, Saturdays and Sundays), unless context indicates otherwise.
- [x] Corrected the date-level specifications for Rules 49, 50 and 53 from calendar-day to court-day units; Rule 30's underlying specification was already court-day based, but its date examples and comments were inconsistent and have now been corrected.
- [x] Recomputed 2026 regression dates: Rule 30 (10/10/15 court-day sequence), Rule 49 (15 court days from order or later reasons), Rule 50 (40/60 court days), and Rule 53 (15 court days).
- [x] Corrected Rule 50(4)(b): the respondent may apply at any time before expiry of the 60-court-day period if the appellant has not applied; this is not restricted to days 41–60. Added an early-respondent-application date proof and renamed the precondition to `appellantHasNotApplied`.
- [x] Renamed theorem labels that had incorrectly described court-day calculations as calendar days or Rule 1 extensions.
- [x] Verified the corrected model and revised date theorems in [CI #348](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50364207644).
- [ ] Audit every remaining rule-specific number expressed as “days” against Rule 1 and any contextual exception before adding date-based specifications.


## 16. Rule 1B deadline integration (18 December 2026)

- [x] Added exact elapsed-hour specifications for the registered-user 24-hour contact update (Rule 1B(2)(c)) and registrar's 48-hour rejection notice (Rule 1B(14)(b)(i)).
- [x] Added a Rule 1B(14)(b)(ii) one-court-day resubmission deadline, preserving Rule 1's default meaning of unqualified “day”.
- [x] Added timestamp and holiday-boundary regression proofs; verified in [CI #349](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50364404677).


## 17. Rule 6 seasonal deadline integration (18 December 2026)

- [x] Added rule-scoped excluded-date support to the deadline resolver, distinct from the global public-holiday calendar.
- [x] Added a regression proof that caller-supplied excluded dates bypass the direct calendar-day fast path and are honoured by the general resolver.
- [x] Modelled Rule 6(5)(b)(iii)(aa)'s 21 December–7 January exclusion for notice of intention to oppose, answering affidavits and replying affidavits.
- [x] Added Rule 6(5)(f)'s five-court-day application-to-set-down period after the applicable affidavit/notice trigger.
- [x] Kept the separate 10-court-day minimum hearing notice period free of that seasonal exclusion, as the proviso does not extend it.
- [x] Added year-boundary regression dates for notice to oppose, answering affidavit, replying affidavit, hearing minimum and five-day set-down application; the new five-day theorem passed the full build and unfinished-proof/axiom guard in [CI #353](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50365043504); the additional excluded-date fast-path regression passed [CI #357](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50365586632).


## 18. Rule 49(6) appeal set-down date windows (18 December 2026)

- [x] Added a 60-court-day appellant set-down deadline from delivery of the notice of appeal.
- [x] Added the respondent's distinct 10-court-day window beginning after expiry of the appellant's 60-court-day period; this differs from Rule 50(4)(b), where the respondent may apply earlier.
- [x] Added 2026 proofs for appellant day 60, respondent day 1 and day 10 after expiry, and rejection on day 11; verified in [CI #358](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50365740251).


## 19. Backward deadline resolver and Rule 49 lead times (18 December 2026)

- [x] Added Gregorian date subtraction and a bounded backward resolver for the latest permissible date before a hearing.
- [x] Added leap-day, pre-Gregorian-epoch and invalid-date boundary proofs for date subtraction.
- [x] Added Rule 49(7)(b)'s 20-court-day minimum hearing notice and Rule 49(15)'s 15-/10-court-day appellant/respondent heads-of-argument lead times.
- [x] Added an August 2026 example crossing the observed Women's Day holiday; verified with the backward arithmetic boundary tests in [CI #362](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50366384392).


## 20. Additional date-level deadlines across Rules 17, 26, 35, 43 and 58 (18 December 2026)

- [x] Rule 17(1)(b): 20-court-day combined-summons pleading period after notice of intention to defend.
- [x] Rule 26: five-court-day bar notice with the distinct 16 December–15 January non-counting interval for pleading delivery.
- [x] Rule 35(2) and (3): 20-court-day discovery and 10-court-day further-document response periods.
- [x] Rule 43(3) and (4): 10-court-day respondent reply and 10-court-day hearing-notice lead time.
- [x] Rule 58(3)(b) and (c): 15-court-day minimum claim particulars period and second 15-court-day minimum before the interpleader application.
- [x] Verified all new examples and the Rule 26 seasonal interval in [CI #363](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50366746237).


## 21. Additional date-level deadlines across Rules 28, 29, 34, 37 and 38 (18 December 2026)

- [x] Rule 28: objection, leave application, unopposed amendment, court-authorised amendment and consequential-adjustment periods.
- [x] Rule 29: 10-court-day trial set-down notice after registrar notification.
- [x] Rule 34: 15-day offer acceptance, 10-day performance, and five-day notice before judgment application.
- [x] Rule 37: post-trial-notice discovery, plaintiff and defendant pre-trial notice windows, conference lead time and pre-trial document lead time.
- [x] Rule 38: 10-day witness document/thing response and five-day notice of availability/inspection periods.
- [x] Verified the new Rule 28/29/34/37/38 examples in [CI #364](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50367128984).


## 22. Rules 47, 48, 49A and 51 date deadlines (18 December 2026)

- [x] Rule 47(3): 10-court-day period to furnish security after demand or registrar's decision.
- [x] Rule 48: 15-day taxation review notice, 20-day stated case, 15-day submissions, 20-day taxing master report and 10-day further submissions.
- [x] Rule 49A(1)(a): 10-court-day criminal appeal notice after leave to appeal.
- [x] Rule 51(5)(a): 10-court-day hearing-notice lead time for section 309C applications.
- [x] Verified the new date examples in [CI #365](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50367274353).


## 23. Rule 46 immovable-execution sale calendar (18 December 2026)

- [x] Modelled the 45-court-day minimum between service of attachment notice and sale.
- [x] Modelled the 10-court-day reserve-price stipulation period for preferent creditors and other entities.
- [x] Modelled the 5–15-court-day publication window and the 10/15/20/25/35-court-day sheriff/execution-creditor sale-preparation milestones.
- [x] Added the 24-hour notice period for applications to modify conditions of sale.
- [x] Verified all Rule 46 date examples and the unfinished-proof/axiom guard in [CI #366](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50367624669).


## 24. Rules 36, 41A, 45, 46A, 57, 68 and 70 date deadlines (18 December 2026)

- [x] Rule 36: 5/10/15-day medical-examination, objection, records and report-notice periods; 30/60/90/120-day expert deadlines; 20-day joint minute; 60/10-day plan/photo notice and admission periods.
- [x] Rule 41A: 30-day mediation completion and 5-day post-mediation/extension notices.
- [x] Rule 45: 15-day minimum after movable seizure and 15/10-day sheriff sale notices.
- [x] Rule 46A: 10-day respondent opposition and five-day minimum after expiry before hearing.
- [x] Rule 57: 15-day curator/Master notice.
- [x] Rule 68: 90-day sheriff account taxation request.
- [x] Rule 70: 10-day inspection and objection periods, 16 December–15 January exclusion, 10-day taxation notice and seasonal taxation exceptions.
- [x] Verified all day-based examples, the month/year arithmetic, Rule 36(8)(a)'s two-month expert report deadline and Rule 37B's 24-month set-down / 30-court-day registrar notice sequence in [CI #371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472).


## 25. Calendar-month deadlines and month-end policy (18 December 2026)

- [x] Added calendar-month and calendar-year date arithmetic with an explicit month-end policy; the current deadline resolver uses end-of-month clamping where the rule states a month-based period and no contrary method is specified.
- [x] Added leap-year and short-month regression propositions.
- [x] Added Rule 36(8)(a)'s two-calendar-month medical/property examination report period.
- [x] Added Rule 37B(1)'s 24-calendar-month summons-to-set-down period and the subsequent 30-court-day registrar notice period.
- [x] Corrected the missing explicit month-end policy arguments in the resolver and regression theorems; the full build and unfinished-proof/axiom guard passed in [CI #371](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50370660472).
- [ ] Review whether each month-based provision requires a specific statutory anniversary/rollover rule rather than the general clamp policy; retain explicit per-rule policy when source text or interpretation dictates.


## 7. Schedule-form transcription milestone — 18 December 2026

- [x] Transcribed the 15 First Schedule and 8 Second Schedule form bodies expressly substituted by GN R.3397/2023 into `forms/GN_R3397_2023_FORMS_TRANSCRIPTION.md`.
- [x] Added Gazette paragraph and page provenance for each form, with a statement of the 19 June 2023 commencement date.
- [x] Preserved source anomalies and incomplete fields; no missing content was invented.
- [ ] Compare every transcription against the Gazette page images and correct any OCR/transcription errors.
- [ ] Model the form fields and Rule-to-form relationships in Lean; the existing catalogue currently establishes identifiers and source provenance, not complete form schemas.
- [ ] Reconcile the later Form 21 portal/Gazette version and audit subsequent changes before publishing it as a current form.

This is a completed transcription pass, not a completed visual-proofreading or field-modelling pass. The 14 additional active forms and Form 16B now have working text. Form 25's primary Gazette comparison was closed on 19 December 2026; independent line-by-line proofreading of the other forms and legal review remain open.


## 8. Additional First Schedule source-transcription milestone — 18 December 2026

- [x] Added `forms/ADDITIONAL_FIRST_SCHEDULE_FORMS.md` with working transcriptions of Forms 2, 2(A), 2B, 2C, 9, 10, 16A and 17.
- [x] Used GN R.61/2019 for Forms 2B and 2C, including the complete prescribed supporting affidavit; GN R.1603/2021 for Forms 9 and 10; and GN R.4477/2024 for the substituted Form 16A.
- [x] Retain Department portal Forms 2, 2(A) and 17 as legacy source copies; current Gazette-derived versions are separately transcribed in FORM_2_2A_17_CURRENT.md.
- [x] Added a Lean list and proofs for all 14 additional active transcription identifiers. This is source/transcription coverage, not a claim of complete form schemas.
- [x] Completed working-text transcriptions for all active Schedule form bodies; no active form body remains wholly unsourced.
- [ ] Independently proofread all 37 Schedule transcriptions and the separate Form 16B transcription against page images; obtain the primary Gazette page for Form 25.

The working-text availability gap is closed. The operative versions of Forms 2, 2(A) and 17 are now sourced to GN R.3/2016 and GN R.1318/2018; Form D's body source is verified. Form 25's primary Gazette comparison was closed on 19 December 2026. Field-level form modelling, Rule-to-form validation and independent legal review remain open.


## 9. Form 21 currency reconciliation — 18 December 2026

- [x] Verified the later substitution in GN R.5560/2024, effective 27 December 2024.
- [x] Compared the Department's 22 November 2024 eForm with the Gazette form and recorded the current working transcription in `forms/FORM_21_CURRENT_2024.md`.
- [x] Updated the Lean form-currency record and theorem to identify Form 21 as the current Gazette-backed portal version, rather than a version awaiting reconciliation.
- [ ] Independent page-image proofreading remains outstanding.


## 12. Schedule form transcription coverage completed — 18 December 2026

- [x] Completed working transcriptions for the 23 forms substituted by GN R.3397/2023.
- [x] Completed working transcriptions for all 14 other active Schedule forms: First Schedule Forms 2, 2(A), 2B, 2C, 9, 10, 16A, 17, 20A, 21A, 25, 26 and 27, plus Second Schedule Form D.
- [x] Updated the Lean catalogue with a 14-entry transcription-availability list and machine-checked the 13 First Schedule / 1 Second Schedule split and uniqueness.
- [x] Reconciled Form 21 to GN R.5560/2024 and recorded the 2024 working form separately from the historical 2023 Gazette transcription.
- [ ] Independently proofread all 37 transcriptions against page images.
- [ ] Obtain and compare the GN R.518/2009 Gazette form page for Form 25.
- [ ] Complete field-level schemas, form validation predicates and rule-to-form traceability. Current Lean proofs establish catalogue identity and transcription availability only.


## 13. Active Schedule catalogue coverage proof — 18 December 2026

- [x] Added a combined typed identifier set for the 23 GN R.3397/2023 substitutions, 14 additional active forms and Form 16B.
- [x] Proved by Lean that the combined set contains 38 unique identifiers and is a permutation of the active Schedule catalogue.
- [x] Proved the active catalogue split: 28 active First Schedule entries before separately inserted Form 16B, plus 9 active Second Schedule entries; with Form 16B the current total is 29 + 9 = 38.
- [ ] This is an identity/availability proof only. It does not establish source currency, exact field transcription, rule compliance, or legal correctness. The source qualifications in forms/FORM_SOURCE_AUDIT.md remain operative.


## Continued completion pass — 19 December 2026

- [x] Extended the 38-form work from identifier presence to typed field-slot inventories for every active Schedule form; selected conditional predicates now cover Forms 2A, 8, 12, 13, 16A, 17, 20A, 21, 26 and 27, alongside the dedicated Form 16B and Form 25 models. The remaining gap is complete data typing, requiredness, allowed values, cross-field validation and full Rule semantics for every form.
- [x] Expanded local directive work beyond the earlier four-Division digest: Free State and Limpopo NCA Rule 31(5) routing, Gauteng 2024 consolidated operations and 2025 mandatory mediation/subsidiary directives have been inventoried and selected requirements modelled. The latest declaration inventory now covers 1,650 Lean declarations across seven modules.
- [x] Corrected a Gauteng Rule 31(2) route constructor reference that caused the first integrated Lean build to fail. The corrected full seven-module Lean build and unfinished-proof/axiom guard passed in [CI #50423371842](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50423371842).
- [x] Reconciled the completion boundary with the 38-form field inventories and current local-directive coverage. Updated the Division inventory to record the Western Cape Judge President's 21 August 2026 replacement/addition directions (effective 5 October 2026) and the additional 2026 Gauteng subsidiary directions now present on the official Judiciary index.
- [ ] The newly identified Western Cape 2026 replacement directions and the remaining 2026 Gauteng subsidiary instruments require primary-source archival, full page transcription and Rule-level modelling. All other open items remain tracked in docs/OUTSTANDING_COMPLETION_BOUNDARY.md.


## Rule 54 primary-source fidelity correction — GN R.7531/2026

- [x] Compared the substituted Rule 54 against the official English Gazette text, GG 54757, pp. 238–241, and Form 16B against pp. 242–246. The current source overlay is GN R.7531/2026, effective 3 July 2026; the 4 July 2025 Rule 54 text is superseded in full.
- [x] Removed an unsupported condition from Rule 54(6)(b): delivery to a qualified person at the witness's residence/business/employment is not textually conditional on first being unable to find the witness. That inability condition is not added to the operative service-method predicate.
- [x] Added the missing conditional contact-detail requirement under Rule 54(8)(d)(iv), alongside audiovisual link transmission and proof requirements under Rule 54(8)(e).
- [x] Added Lean regression theorems proving the qualified-recipient route has only the two recipient qualifications, door-affixing requires premises kept closed to prevent service, and authorised audiovisual link transmission requires coordinator contact details and proof.
- [x] Corrected Rule 49/Rule 54 Gazette provenance headings and replaced invalid Gazette URLs with the official Judiciary-hosted Gazette bundle. Added `docs/CURRENT_RULE_SOURCE_BASELINE.md` and reconciled the Rule/subrule inventory with the 2026 overlays.
- [ ] Full Rule 54 legal review still requires line-by-line review of every paragraph, transitional interaction, Form 16B field and the Criminal Procedure Act cross-references. The new theorems establish only the stated model invariants, not complete legal validation.


## Rule 1B(17) service-channel source-fidelity correction — GN R.6975/2025

- [x] Compared Rule 1B(17)(a)–(b) against the official English Gazette, GG 53897, pp. 26–27. The existing model incorrectly required conventional service whenever either party was not registered, even where service was effected by the sheriff.
- [x] Corrected the model: paragraph (a) requires e-Justice only where both parties are registered and the sheriff/court-order exceptions do not apply; paragraph (b) requires conventional service for non-registered-party service only where service is not by the sheriff.
- [x] Added positive and negative Lean regression theorems for the non-registered conventional route and sheriff-service exception. Updated the current Rule source baseline and the provenance inventory to 1,654 declarations.
- [ ] The Rule 1B audit remains partial: every subrule (2)–(16), all interaction with Rule 3 and 27, service desk duties, legacy cases and all technical failure pathways still require full paragraph-level modelling and source/legal validation.


## Rule 1B(17)(b) proof-of-service requirement — 19 December 2026

- [x] Extended the corrected Rule 1B service model to require proof of conventional service to be filed with the registrar or service desk simultaneously with the original document, exactly as paragraph (17)(b) provides.
- [x] Added a theorem extracting the simultaneous proof requirement from a valid non-registered, non-sheriff service route. The sheriff exception regression remains explicit.
- [x] Updated the declaration provenance inventory and CI count to 1,655 Lean declarations across seven modules.
- [ ] Full Rule 1B subrules (2)–(16), all related timing/technical fallback/retention/filing effects and Rule 3 interactions remain outstanding.


## Rule 54 / Form 16B primary-source cross-check — 19 December 2026

- [x] Compared the complete Rule 54 replacement and Form 16B pages in GN R.7531/2026, GG 54757, pp. 238–246. Corrected the official Gazette link in the Form 16B transcription.
- [x] Identified a substantive Rule-to-form mismatch: Rule 54(8)(d)(iv)–(v) requires audiovisual-coordinator contact details and DPP name/contact details, while Form 16B expressly labels State Advocate and Court Manager contact fields but no DPP or audiovisual coordinator field.
- [x] Preserved the promulgated form transcription without silently inserting unpromulgated fields. Recorded the discrepancy in the form source audit and current Rule source baseline. The Rule model separately encodes the Rule's contact requirements.
- [ ] The mismatch requires independent practitioner interpretation and may require a Rules Board correction. The 39-field transcription is not a substitute for resolving this legal inconsistency.


## Rule 1B broader source proofing — GN R.6975/2025

- [x] Audited the existing upload/hyperlink/outage/rejection model against Gazette Rule 1B(4)–(14) and confirmed the existing upload structure already models PDF-only uploads, formatting, locked files, maximum size/segmentation, legibility, image resolution, retention of converted originals, hard-copy custody/production and non-PDF exhibit fallback/listing.
- [x] Corrected the Rule 1B(13) filing-receipt predicate: an e-Justice delivery/filing event now requires the system-generated notification and is deemed effective at that notification. The after-closing next-court-day rule is conditional on an e-Justice delivery/filing event.
- [x] Expanded Rule 1B(16) service-desk predicates to include assistance with service through e-Justice of non-initiating hard copies on registered users and other required system assistance.
- [x] Consolidated duplicate provisional models into the existing source-linked Rule 1B models; the provenance guard now targets 1,657 declarations across seven Lean modules.
- [ ] Remaining Rule 1B legal audit: exact scope and conditionality of service desk assistance, all legacy-case conversion responsibilities in subrule (10), Rule 3 closing-time interactions, technical outage evidence and Rule 27 remedial interaction require complete negative/exception testing and independent source review.


## Rule 1B(10)(b) legacy-case migration duty — GN R.6975/2025

- [x] Added a distinct transition predicate for pre-existing cases moved to e-Justice by party agreement or judicial direction. It requires parties to scan/convert hard-copy documents to PDF and upload them, as Rule 1B(10)(b) provides.
- [x] Added a theorem extracting both migration duties from a valid transition. Updated the provenance inventory and guard to 1,660 Lean declarations.
- [ ] The entire Rule 1B subrule suite still requires exhaustive boundary/exception testing, particularly service desk operational scope and interplay with Rules 3 and 27.


## Rule 4A subsequent-document service channel proof — GN R.6975/2025

- [x] Replaced the generic address-compliance flag with method-specific address predicates for hand service, registered post, facsimile and email, tied to the address categories in the substituted Rule 4A(1).
- [x] Added a theorem that the selected service method entails its corresponding address being provided. The model excludes initiating process and does not treat repealed Rule 4A(5) as operative.
- [x] Updated source-baseline and declaration-provenance documentation; the inventory now contains 1,661 declarations.
- [ ] Cross-reference proofing remains open for each address under Rules 6(5), 17(3), 19(3) and 34(8), including how changed/invalid addresses affect the Rule 4A service route.


## Rule 54 audiovisual authorisation dependency correction — GN R.7531/2026

- [x] Corrected the Rule 54 audiovisual model to distinguish court authorisation from the later act of sending the link. Where the court authorises audiovisual testimony, the subpoena must include coordinator contact details and the link must be sent with proof of the link and any response submitted. The earlier model incorrectly made the contact/proof obligations depend on the link already having been sent.
- [x] Updated the source-linked theorem and declaration line provenance. This is a dependency correction within the existing model and does not change the declaration count.
- [ ] Form 16B's missing express DPP/audiovisual coordinator fields remain an unresolved Gazette Rule-to-form discrepancy requiring legal interpretation/Rules Board action.


## Rule 4A one-or-more service channels — 19 December 2026

- [x] Corrected the Rule 4A model to represent the Gazette's express permission to use one or more subsequent-document service methods. A valid service record must select at least one method and must have the matching physical, postal, facsimile or email address available for every selected method.
- [x] Replaced the singular-channel theorem with a universal theorem over each selected method. This avoids under-modelling simultaneous/multiple permitted service channels.


## Rule 1B(3) registered-user receipt and deemed-service semantics — GN R.6975/2025

- [x] Expanded the receipt model to distinguish documents received from other registered users, registrar transmission and court transmission. Registered-user/registrar receipts are limited to matters in which the recipient is a party or on record; court transmission is separately constrained to a registered recipient.
- [x] Added the Rule 1B(3)(b) deemed-service predicate for service through the registered user's e-Justice email address, with the relevant extraction theorems.
- [x] Updated primary-source baseline and declaration provenance; the inventory now contains 1,663 declarations.


## GN R.6975 discretion corrections — Rules 6(12)(c) and 37A(9)(b)

- [x] Corrected the Rule 6(12)(c) model so reconsideration is conditional on the affected person invoking the statutory option. Added a negative theorem proving an urgent ex parte order alone does not force notice or set-down.
- [x] Added an explicit Rule 37A field for the case-management judge's discretionary power to dispense with appearance by one or all parties, separate from the conference-method decision.
- [x] Updated the source baseline and provenance inventory; total 1,664 Lean declarations.


## Rule 49 appeal-record and special-case source correction — GN R.6975/2025

- [x] Corrected the non-e-Justice record copy count to three copies for the registrar and two for the respondent. The prior model had an incorrect two-copy registrar requirement and no respondent-copy field.
- [x] Removed unsupported certification and additional-copy preconditions not found in the substituted Gazette text. Split formal and immaterial omissions, each of which must be identified in the index.
- [x] Added a Rule 49(10) special-case model for appeals turning exclusively on a point of law, requiring party agreement, submission as a special case and only necessary record portions, while preserving the court's power to require the whole record.
- [x] Updated primary-source baseline and provenance guard to 1,668 declarations.


## Rule 49(9) consensual omission of appeal-record material — GN R.6975/2025

- [x] Added a separate model for omissions of exhibits/annexures having no bearing on the appeal point and immaterial portions of lengthy documents.
- [x] Required a signed agreement identifying the omitted material and inclusion of that agreement in the appeal record; preserved the court's power to require the whole record.
- [x] Kept this route distinct from Rule 49(7)(a)(ii) initial formal/immaterial document exclusions and Rule 49(10) special-case appeals. Provenance guard now tracks 1,673 Lean declarations.


## Rule 49(7)(b) registrar set-down and notice — GN R.6975/2025

- [x] Added a distinct registrar-stage model triggered after appeal-record delivery. It requires date assignment, set-down of the appeal/condonation application as applicable, and at least 20 days' written notice to the parties.
- [x] Kept the registrar's 20-day notice obligation distinct from the appellant's 60-day and respondent's 10-day set-down application windows.
- [x] Updated the Rule 49 source baseline and provenance guard to 1,676 declarations.


## Rule 49(15) offline appeal-head copies and repeal chain — GN R.6975/2025

- [x] Extended the appeal-head model to require appellant heads/authorities at least 15 days before hearing and respondent heads at least 10 days before hearing; where e-Justice is not operational, three additional copies for each party must be filed with the registrar.
- [x] Recorded the GN R.6975 deletion of Rule 49(5), Rule 49(7)(c)–(d), Rule 49(12) and Rule 49(14), so superseded procedural steps are not carried forward as current obligations.
- [x] Updated the provenance inventory to 1,677 declarations.


## Rule 49(2)–(4) notice and cross-appeal formalisation — 19 December 2026

- [x] Added the 20-day notice-of-appeal route after leave, including good-cause extension; the 10-day cross-appeal route after notice, including good-cause extension; and mandatory contents for both notices.
- [x] Verified Rule 49(3)–(4) against the primary GN R.472/2013 Gazette, GG 36638, pp. 11–12.
- [ ] Rule 49(2)'s amendment chain points to GN R.2164/1987 and R.2642/1987. The operative text is modelled from the supplied consolidation, but the 1987 primary Gazette pages remain to be retrieved and proofed. This source gap is explicitly recorded.
- [x] Provenance inventory updated to 1,681 declarations.


## Rule 49(6)(a)(iii)–(b) lapse confirmation and reinstatement

- [x] Added a distinct optional application route for either party to seek an order confirming lapse where neither party applies for set-down.
- [x] Added reinstatement of a lapsed appeal/cross-appeal only on application by the appellant or cross-appellant and upon good cause shown; the model does not treat reinstatement as automatic.
- [x] Updated the Rule 49 source baseline and declaration provenance to 1,687 declarations.


## Rule 49(2) primary Gazette proof completed — GN R.2642/1987

- [x] Retrieved and compared the primary Gazette scan for GN R.2642/1987, GG 11045, 27 November 1987, p. 28. It substitutes the current 20-day notice-of-appeal rule with a good-cause extension and expressly repeals the relevant earlier R.2164/1987 amendments from 31 December 1987.
- [x] Closed the previously open Rule 49(2) source gap. Rule 49(3)–(4) were already verified against GN R.472/2013, GG 36638, pp. 11–12.
- [x] Updated the current Rule source baseline with both primary Gazette locators.


## Rule 49(16)–(18) final current subrules — GN R.2642/1987

- [x] Modelled the intellectual-property appeal special-service route for Patents Act and Trade Marks Act appeals where the respondent was represented by the relevant agent.
- [x] Modelled the statutory-appeal scope rule: Rule 49 fills matters not regulated by the statute, while statutory procedure governs matters it does regulate.
- [x] Modelled the Judge President's discretionary urgent-appeal direction, requiring consultation with the parties and specification of disposal time and manner.
- [x] Compared these provisions with the primary Gazette scan GN R.2642/1987, GG 11045, pp. 28–29; updated the source baseline and declaration guard to 1,697 declarations.


## Rule 49(16) statute-to-agent matching refinement

- [x] Tightened the special-service model so a Patents Act appeal can use only the patent agent category, and a Trade Marks Act appeal only the Trade Marks Act agent category; service on a mismatched agent type is invalid in the model.
- [x] Updated the declaration provenance inventory and CI guard to 1,698 declarations.


## Rule 49(1)(c) request for reasons — GN R.2642/1987

- [x] Added a distinct 10-day request-for-reasons model where the court declares that reasons will be furnished on application. This is separate from the 15-day leave-to-appeal application period and later-reasons extension route.
- [x] Verified the operative wording against GN R.2642/1987, GG 11045, p. 28, and updated provenance to 1,739 declarations.


## Rule 49(1)(a) at-judgment leave request route

- [x] Added an explicit route for leave to appeal to be requested at the time of judgment/order on a statement of grounds, distinct from the 15-day post-order/later-reasons route and good-cause extension.
- [x] Updated the Rule 49 theorem and provenance entry; declaration count remains 1,701.


## Rule 49(11) repeal primary-source proof completed — GN R.317/2015

- [x] Retrieved the official Judiciary-hosted GN R.317/2015 Gazette, GG 38694, 17 April 2015, and verified the express repeal of Rule 49(11), effective 22 May 2015.
- [x] Recorded the repeal as a primary-source fact and linked it to the later GN R.6975/2025 deletion of former subrule (12), which depended on the repealed subrule.


## Rule 49 current-rule coverage boundary closed

- [x] All currently operative Rule 49 subrules (1)–(10), (13), and (15)–(18) now have typed procedural predicates; deleted/repealed (5), (7)(c)–(d), (11), (12) and (14) are recorded as non-operative.
- [x] The relevant amendment chain is source-cross-checked against primary Gazettes R.2642/1987, R.472/2013, R.317/2015, R.6975/2025 and R.7532/2026.
- [ ] Original 1965 Rule 49 text still requires independent page-image proofing paragraph by paragraph; independent South African practitioner validation also remains outstanding. The current-rule model/overlay work is closed subject to these explicit limitations.


## Repository consistency and directive-source audit — 19 December 2026

- [x] Recomputed the declaration totals directly from all seven Lean build modules: 251 `ProceduralFramework`, 745 `RuleSpecificModels`, 48 `CivilActionSequenceModels`, 235 `TrialAndRemedialModels`, 188 `CriminalAndTariffModels`, 188 `ScheduleFormCatalogue` and 106 `LocalDivisionDirectiveModels` declarations, total 1,768. Corrected the provenance inventory summary and README, which had retained stale 1,739/1,456/1,448 figures. The provenance checker itself already enforced 1,768 and exact declaration/line correspondence.
- [x] Verified Pages run [#50465316130](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465316130): provenance/legal-source consistency checks and the full local Chromium browser acceptance smoke suite passed.
- [x] Corrected the Western Cape directive digest: the official Judiciary High Court directives index lists the 21 August 2026 replacement/addition Practice Directions. The Western Cape High Court recorded their 5 October 2026 commencement in *Purple Rain Properties 403 (Pty) Ltd v Whale Rock Coastal Reserve Homeowners Association and Another* [2026] ZAWCHC 798 (1 December 2026). The PDF is still not archived or page-proofed; no operative requirements have been inferred from a secondary reproduction.
- [x] Follow-up Pages run [#50465398028](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465398028) completed successfully: all source/provenance consistency checks and the complete local Chromium browser acceptance smoke suite passed. The preceding run [#50465394737](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465394737) also passed.

## High Court Gazette source identity regression closed — 19 December 2026

- [x] Corrected GN R.7531/2026 (Rule 54/Form 16B) and GN R.7532/2026 (Rule 49(13)) references to their distinct official High Court Gazette PDFs, removing the cross-link to Magistrates' Courts GN R.7530.
- [x] Added a regression assertion in `scripts/check-legal-coverage.py` for the four source-bearing records.
- [x] Verified passing Pages run [#50465622167](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50465622167): source/coverage consistency and all Chromium browser smoke steps passed.
- [ ] No broader criterion is implied: the remaining 91-Rule semantics, 38-form visual proofing, 123-instrument subrule/form mapping, complete Division directive ingestion, independent practitioner review, and human visual/accessibility acceptance remain open as set out in `docs/OUTSTANDING_COMPLETION_BOUNDARY.md`.

## Rule 1B(3)(a)/(c) scope correction — 19 December 2026

- [x] Read GN R.6975/2025, GG 53897, p. 25, against the Rule 1B registered-user receipt model.
- [x] Separate the matter-scoped receipt rule in subrule (3)(a) from registrar/court transmission authority in subrule (3)(c); retain the deemed-service rule as its own predicate.
- [x] Lean build and unfinished-proof guard passed in [#50467509225](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50467509225).
- [x] Updated the exact declaration inventory and count guard to 1,762; Pages provenance line-location retest is pending on the corrected inventory commit.


## Historical tariff amendment source verification — GN R.810/1986

- [x] Retrieved the Gazette 10212 reproduction and inspected the English operative amendment on printed p. 4. GN R.810/1986, dated 2 May 1986, expressly substitutes “0,35” for “0,30” in paragraph (a) of item 3 of the Rule 68 tariff. The amendment impact map now records the exact tariff item and primary Gazette reproduction rather than attributing this impact solely to a later consolidated annotation.
- [ ] Five other older tariff impact attributions still require primary Gazette proof: GN R.639/1975, R.2527/1980, R.500/1982 and R.1077/1983 (Rule 68), and R.2094/1985 (Rule 70(10)).


## GN R.810/1986 historical tariff model — 19 December 2026

- [x] Added a source-specific Lean record for GN R.810/1986, GG 10212, p. 4, preserving the exact Rule 68 item 3(a) substitution from 0.30 to 0.35 (35 cents). The historical event is explicitly separated from the current 2025 sheriff tariff rates.
- [x] Added a theorem fixing the old/new rate pair and updated the provenance guard and inventory to 1,768 declarations. Full Lean build and unfinished-proof guard passed in [run #50467757612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50467757612). Pages source/provenance and browser acceptance checks passed in [run #50467839614](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50467839614), including the complete Chromium browser acceptance suite. A preceding run #50467835005 also passed.
- [ ] Six older tariff amendment instruments remain to be verified against primary Gazette texts: GN R.639/1975, R.1546/1978, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985.


## 91-Rule semantic formalisation register (19 December 2026)

Created `docs/RULE_SEMANTIC_FORMALISATION_REGISTER.md` as a complete inventory of all 91 canonical Rule identifiers. It links each identifier to the consolidated source location or later Gazette overlay, structural subrule inventory, existing Lean coverage, and source-version qualification. It defines a clause-level acceptance contract covering actors, normative force, logic, deadlines, exceptions, procedural artefacts, consequences, cross-rule dependencies, executable positive/negative/boundary tests, and independent review.

**This is not completion of semantic formalisation.** The existing Lean code has focused models for selected provisions; even where a Rule-specific section exists, the register labels it partial and does not imply complete clause coverage. Rules without a Rule-specific section remain explicitly unmodelled. The 4 July 2025 consolidated text is a located baseline, not proof of every historical amendment chain. Current overlays are separately recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; historical Gazette gaps remain in the amendment impact map and completion boundary.


### GN R.2164/1987 primary-source closure

Inspected the English text of Government Gazette 10958, 2 October 1987, p. 34. Clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) expressly commences that clause on 2 November 1987. Added a typed historical model and theorem to `lean/CriminalAndTariffModels.lean`, with provenance in `docs/LEAN_MODEL_PROVENANCE.md` and corrected the amendment impact/completion records. This is a historical source closure, not a claim that Rule 70's entire historical or current tariff has been audited.


### 91-Rule scope and GN R.2164/1987 source verification update

The 91-identifier semantic register is now committed at `docs/RULE_SEMANTIC_FORMALISATION_REGISTER.md`. It is an inventory and acceptance contract, not a claim that the 91 Rules are complete. It records each Rule's baseline source location/overlay, structural marker inventory, existing Lean coverage (partial only), and version qualification. The register makes explicit that no Rule may be marked complete without clause-level source traceability, exception/deadline/consequence modelling, negative and boundary tests, and independent practitioner review.

GN R.2164/1987 has been primary-source verified and modelled: Gazette 10958, p. 34, clause 42 substitutes Rule 70(10) with a 35% increase excluding tariff Section I; clause 43(2) makes that substitution effective 2 November 1987. The remaining historical tariff-source gaps are five: R.639/1975, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985. This does not close full amendment-chain verification across all 91 Rules.


### Rule 2 semantic formalisation and source verification — 19 December 2026

- [x] Checked the current substituted Rule 2(1)–(5) text against GN R.1343/2019, GG 42773, Gazette pp. 30–31, using the official Department of Justice Gazette PDF. The consolidated amendment annotation gives 22 November 2019 as the commencement date; the retrieved Gazette PDF text itself did not independently expose that date.
- [x] Added `Rule2CourtSittings` and `ValidRule2CourtSittings` in `lean/RuleSpecificModels.lean`. The model distinguishes Chief Justice determination and cumulative notice duties; forward commencement and backward expiry adjustment on non-court days; recess suspension with minimum judicial availability; Judge President-directed sittings; and conditional time/place powers, including recess and the Superior Courts Act 2013 s 6(7) route.
- [x] Added theorem projections for each major obligation/power and explicit discretionary-power predicates. Court-day arithmetic is deliberately delegated to Rule 1 and the public-holiday calendar rather than duplicated.
- [x] Updated the 91-Rule semantic register, declaration-level provenance inventory, module README, completion boundary and CI count guard. The seven-module Lean declaration inventory now contains 1,799 declarations, including 777 in `RuleSpecificModels.lean`.
- [x] Added constructive positive witnesses for a valid Rule 2 scenario and adjusted term boundaries, plus negative witnesses rejecting non-court boundaries without the correct directional adjustment, recess without an available judge, time directions without the threshold, and an out-of-seat direction without the statutory route.
- [ ] Rule 2 remains partial: verify the pre-2019 amendment chain (including GN R.235/1966) from each original Gazette and integrate the term-date adjustment with the shared court-day calculator. Do not mark Rule 2 complete.
- [ ] Full semantic formalisation and source verification for the other Rule identifiers remains outstanding.


### Additional Rule semantic implementation — 19 December 2026

- [x] Rule 3: encoded ordinary registry hours (09:00–13:00 and 14:00–16:00), restricted process/document filing hours (09:00–13:00 and 14:00–15:00), exclusion of Saturdays/Sundays/public holidays, exceptional out-of-hours acceptance and mandatory acceptance when directed by a judge.
- [x] Rule 5: encoded leave requirement for instituting process served outside the Republic; the material particulars for leave; extra last-known whereabouts and inquiry requirements for non-personal service; publication in a Form 1-near form approved and signed by the registrar; and the alternative hearing route for leave to serve other documents without supporting papers.
- [x] Rule 10A: encoded mandatory joinder of responsible provincial/national executive authorities when validity of a law is challenged, and contemporaneous service on the Rules Board of the challenge basis and all challenge documents where a Board rule is challenged.
- [x] Rule 15: expanded the existing status-change model to cover addition/substitution notice recipients, the post-commencement-of-opposed-hearing leave restriction, sheriff service, accompanying record copies, legal-representative succession and the 20-day set-aside/vary application period.
- [x] Added 42 Lean declarations, positive logical projections and selected boundary/exception proofs. Updated the semantic register, declaration provenance inventory, CI count guard and completion boundary.
- [ ] These are targeted models, not completion certificates. Rule 3's 1991 amendment and Rules 5, 10A and 15 require full Gazette chain/image proofing; the models still need exhaustive actor/exception/remedy cross-checks and stronger countermodel suites. Rules 4, 8, 17, 18 and the remaining Rules are not thereby completed.


### Further Rule semantic implementation — 19 December 2026

- [x] Rule 4: modelled selected domestic sheriff service routes (personal/guardian, residence or business, employment, domicilium, company, agent, partnership, local authority and joint representatives); adult-recipient conditions; Sunday and near-7:00–19:00 requirements; explanation/return duty; alternative court directions; and proof by sheriff return or affidavit. Foreign service, State service and incoming foreign requests remain open.
- [x] Rule 8: modelled Form 3 summons and ten-day minimum, registrar issue, Rule 17(3)–(4) incorporation, annexed founding documents, dispute affidavit timing/grounds and reply opportunity, admission routes, principal-case entry conditions and default conversion to final judgment.
- [x] Rule 10: expanded plaintiff joinder and added defendant common-question joinder and separate-trial discretion.
- [x] Rule 17: modelled Form 9/Form 10 selection, non-liquidated claim particulars, physical address within 25 km, conditionally available contact addresses, registrar issue/return, and alternative service elections/consent.
- [x] Rule 18: modelled pleading signatures, titles, numbering, distinct averments, material-fact particularity, substantive denials, written/oral contract particulars, divorce particulars, damages and injury/death details, implied-term pleading exception, and Rule 30 irregular-step consequence. Corrected the model so damage component particulars are conditional on practicability and optional contact details are conditional on availability.
- [x] Added 74 Lean declarations; updated the provenance inventory and source-line references. Total inventory now 1,915 declarations, including 893 in `RuleSpecificModels.lean`.
- [ ] The new Rules 4, 8, 10, 17 and 18 models remain partial. Rule 4 foreign/State routes, Rule 8 set-down and security details, Rule 10 conditional joinder and cost orders, Rule 17(4) party particulars, and exhaustive Rule 18 validation remain outstanding, alongside full primary-Gazette amendment/image verification.


### Further procedural Rules formalisation — 19 December 2026

- [x] Rule 11: modelled separate actions, party application, notice to interested parties, convenience threshold and consolidated-action consequences.
- [x] Rule 12: added an explicit any-stage intervention application and leave predicate alongside the earlier entitlement/notice model.
- [x] Rule 13: modelled third-party claim grounds, Form 7, sheriff service, copies of pleadings, registrar and existing-party notice, before/after close-of-pleadings routes, leave after close, and defended-third-party notification.
- [x] Rule 14: modelled own-name entity proceedings, partner/firm particulars, ten-day response, Form 8 service/proof, association information, execution sequence and continuation after dissolution/discontinuance.
- [x] Rules 20–25: modelled declaration trigger/content, trial particulars, plea timing/content, exception and strike-out gates, reconvention, and replication/further-pleading deadlines.
- [x] Added 58 declarations; declaration inventory now 1,973 total and 951 in `RuleSpecificModels.lean`. Provenance and the CI total guard have been updated.
- [ ] These Rules remain partial. Rule 13 party-status/pleading rights, Rule 14 all entity definitions and status/estoppel routes, Rule 21 costs, Rule 22 deemed admissions and reconvention postponement, Rule 23 set-down clocks, Rule 24 conditional counterclaims, and Rule 25 full closure mechanics require further modelling and negative tests.


### Further procedural Rules formalisation — Rules 26–30 — 19 December 2026

- [x] Rule 26: encoded ipso facto bar for replication/subsequent pleadings and the five-day notice/cure route for other pleadings, including the requirement that any agreed further period must expire before bar.
- [x] Rule 27: encoded good-cause/notice gate for extension or abridgement, post-expiry extension, condonation, and rule nisi revival after applicant default.
- [x] Rule 28: encoded amendment notice and particulars, ten-day objection, conditional leave application, deemed consent/unopposed amendment, court-authorised amendment, page replacement and fifteen-day consequential adjustment.
- [x] Rule 29: encoded the four pleadings-closure routes, written filing requirement, Registrar notice to all parties and ten-day trial set-down notice.
- [x] Rule 30: expanded the irregular-step application gateway, no-knowing-further-step condition, notice/cure/application periods, court remedial power and restriction on further steps pending compliance.
- [x] Added 30 declarations. Inventory now 2,019 declarations, including 997 in `RuleSpecificModels.lean`.
- [ ] Remaining Rule 26–30 work: fully connect each deadline to the shared Rule 1 calendar and seasonal exclusions; encode every cost consequence, remedial alternative and exception; verify amendment histories and add boundary/countermodel suites.


### Further procedural Rules formalisation — Rules 31–34 — 19 December 2026

- [x] Rule 31: modelled confession exclusion/signature/verification, non-liquidated default, hearing notice, rescission period, registrar default judgment/reconsideration and paid-judgment rescission requirements.
- [x] Rule 32: modelled eligible claim categories, application after plea, plaintiff affidavit contents, liquid-document attachment/hearing period, security or bona fide defence, and full defence particulars.
- [x] Rule 33: modelled agreed special-case statement, facts/law/contentions/documents/signatures, hearing route and separate determination of a question of law or fact.
- [x] Rule 34: modelled written offers/tenders, signing authority, performance powers, contribution/indemnity, notice to parties, acceptance period, default enforcement, without-prejudice confidentiality and costs reconsideration.
- [x] Added 36 declarations; inventory now 2,054 declarations, including 1,032 in `RuleSpecificModels.lean`.
- [ ] These Rules remain partial: Rule 31 registrar discretion/costs and consent rescission, Rule 32 cross-examination/partial judgments/costs, Rule 33 all directions/evidence powers, and Rule 34 costs/address requirements and full confidentiality sanctions require completion and negative tests.


### Rule 34A interim payments — 19 December 2026

- [x] Modelled eligible personal-injury/death claims, expiry of the notice-to-defend period, affidavit amount/grounds and documentary proof, liability admission or judgment threshold, reasonable-proportion/mitigation factors, insurance or means requirement, payment/confidentiality safeguards, court consent to withdrawal, and adjustment powers.
- [x] Added nine declarations; inventory now 2,063 declarations, including 1,041 in `RuleSpecificModels.lean`.
- [ ] Complete the exact interim-amount cap, further applications on good cause, all subrule (10) repayment/variation/contribution alternatives, and Rule 6 procedure interactions.


### Rules 36 and 37 — medical examinations, experts and pre-trial procedure — 19 December 2026

- [x] Rule 36: modelled examination notice and 15-day lead time, own medical adviser and expense requirements, five-day objection/deemed-agreement route, medical-record production, examination report timing and party notification, expert notices/summaries (plaintiff 30/90 days; defendant 60/120 days), joint expert minute and plan/photo admission.
- [x] Rule 37: modelled discovery within 15 days after trial-date notice, plaintiff/defendant conference notice routes, conference timing, pre-trial preparation lists, signed minutes/filed 25 days before trial, judicial conference record, costs and deviation powers.
- [x] Added 24 declarations; inventory now 2,087 declarations, including 1,065 in `RuleSpecificModels.lean`.
- [ ] Remaining: Rule 36 property inspection, second/final examination, detailed cost treatment and all privilege/consent exceptions; Rule 37 exhaustive minute content, every judicial direction, fee exceptions and integration with Rule 37A.


### Rules 38 and 40 — evidence procurement and indigent representation — 19 December 2026

- [x] Rule 38: modelled Form 16 witness subpoenas (maximum four names), sheriff service, Form 16A document/thing production, ten-day lodge/whereabouts routes, registrar inspection conditions, five-day notice to parties, privilege exception, oral evidence default and affidavit/cross-examination restriction, commission and audiovisual-link routes.
- [x] Rule 40: modelled natural-person/no-legal-aid eligibility, continuation application and notice, means/property threshold, attorney means/merits inquiry, registrar advocate nomination, gratuitous representation, certificate of probabilis causa, free process and indigent pleading labels.
- [x] Added 21 declarations; inventory now 2,108 declarations, including 1,086 in `RuleSpecificModels.lean`.
- [ ] Remaining: Rule 38 commission evidence record/certification and audiovisual directions require fuller negative tests; Rule 40 opponent applications, judge review, costs distribution, practitioner withdrawal and edge cases require full modelling and source review.


### Rules 41–44 — withdrawal, rescission, matrimonial interim relief and divorce — 19 December 2026

- [x] Rule 41: modelled withdrawal before/after set-down, consent or leave, notice, costs routes, abandonment and enforcement of written settlement on five days' notice.
- [x] Rule 42: modelled erroneous order in absence, ambiguity/patent error/omission limited variation, common mistake and notice to all affected parties.
- [x] Rule 43: modelled matrimonial interim-relief categories, sworn Form 17 application, 25 km/email contact, service, respondent 10-day reply and automatic bar, registrar hearing, judicial order and variation on material change.
- [x] Rule 44: modelled personal service for divorce/nullity process unless court authorises another method, and continuation of postponed undefended proceedings before another court.
- [x] Added 27 declarations; inventory now 2,135 declarations, including 1,113 in `RuleSpecificModels.lean`.
- [ ] Remaining: Rule 41 discontinuance/postponement nuances and costs; Rule 42 complete remedy/notice mechanics; Rule 43 evidence/costs and detailed procedural edge cases; Rule 44 service exceptions and full divorce-action procedure.


### Rules 46 and 46A — immovable and residential execution — 19 December 2026

- [x] Rule 46: modelled writ gateway (movables exhausted or special executability/registrar judgment), property/title identifiers, sheriff attachment and notices, occupier service, preferential-creditor notice/reserve gate, 45-day minimum sale period, 5–15 day publication window, 10/15/20/25/35-day sale-condition milestones, trust retention, distribution plan and objection/review timing.
- [x] Rule 46A: modelled residential-property application, primary-residence determination, alternative means, judicial order before writ, Form 2A notice, personal service, respondent 10-day affidavit, 25 km and conditional email addresses, five-day hearing buffer, valuation/encumbrance evidence, reserve-price factors and five-day sheriff report if reserve is not achieved.
- [x] Added 19 declarations; inventory now 2,154 declarations, including 1,132 in `RuleSpecificModels.lean`.
- [ ] Remaining: Rule 46 sale cancellation, eviction, conveyancing, distribution priority and review mechanics; Rule 46A complete affected-party evidence, judicial discretion and post-auction remedies; full historical source verification.


### Rules 47 and 48 — security for costs and review of taxation — 19 December 2026

- [x] Rule 47: modelled prompt security-demand notice, grounds/amount, registrar determination/finality where amount alone disputed, 10-day non-compliance route and stay, dismissal/strike-out remedy, registrar form/amount/manner, increase of insufficient security, and Rule 47A legal-aid exception unless court directs otherwise.
- [x] Rule 48: modelled 15-day review notice after allocatur, item/grounds/factual challenge contents, taxing-master stated case within 20 days, R100 threshold or consent, 15-day party submissions, 20-day report, 10-day further submissions, further-information route and costs discretion.
- [x] Added 15 declarations; inventory now 2,169 declarations, including 1,147 in `RuleSpecificModels.lean`.
- [ ] Remaining: security-for-costs application/cost outcomes and all review procedure variants; full historical amendment chain and negative boundary tests.

### Rules 45 and 45A — execution and suspension — 19 December 2026

- [x] Added partial semantic models for execution writs and taxed/fixed costs, movable attachment, third-party claims and notice, sheriff returns/inventories, movable/perishable sales, incorporeal attachment, garnishee attachment/default/dispute safeguards, and court suspension of orders.
- [x] Added two garnishee route theorems and a Rule 45A section 18 appeal-constraint theorem.
- [x] Added 17 declarations; inventory now 2,186 declarations, including 1,164 in `RuleSpecificModels.lean`.
- [x] Reconciled GN R.5560/2024 against the Department of Justice Gazette PDF and visually checked English Gazette pp.19–22. The amendment is effective 27 December 2024; the official Rules Board notice index was checked through 19 December 2026 for later Rule 45 amendments.
- [x] Corrected Rule 45(2) costs/distribution alternatives, Rule 45(3) personal-demand notice trigger and creditor-directed asset location; added indemnified third-party claim retention.
- [x] Split ordinary auction and perishable sale routes; preserved the 15-day notice applying to either route; kept the separate 10-day notice under Rule 45(11)(a)(ii) independent of competing writs being lodged.
- [x] Added the Rule 45(8)(b) pledged/leased/conditional-sale interest route and Rule 45(9) lien notices with warrant; separated inspection powers from attachment completion.
- [x] Expanded garnishee models for notice/payment, receipt discharge, sheriff's mandatory notification, non-dispute/non-appearance execution power, admitted-part/no-admission remedies, costs discretion and discretionary uneconomic-debt disposal.
- [x] Added a detailed clause-by-clause source reconciliation at `docs/GN_R5560_2024_RULE45_RECONCILIATION.md`; updated ontology, semantic register, matrix, source coverage, impact map and provenance.
- [ ] Remaining: verify unchanged subrules and pre-2024 amendment chain; resolve operational tension between immediate perishable sale and Rule 45(7)(c)'s 15-day other-sheriff notice; full Rule 46/58 source-text interaction; complete negative tests and independent practitioner review.

### Rules 49–67A — appellate, criminal, curatorship and evidentiary procedure — 19 December 2026

- [x] Added partial Rule 49 civil appeal lifecycle, Rule 49A criminal full-court appeal, Rule 50 civil magistrates appeal, Rule 51 criminal magistrates appeal, and Rule 52 Supreme Court of Appeal record models.
- [x] Added partial Rules 55–58 Circuit Court process, criminal police service, curatorship and POCA curatorship, and interpleader models.
- [x] Added/recorded partial Rules 59–61 sworn translators, translation and interpretation; Rules 63–67A authentication, archives, foreign commissioners, writ duration and costs models.
- [x] Added 69 declarations for these groups; total inventory now 2,277 declarations across seven Lean modules.
- [ ] Remaining: full paragraph-level and exception coverage, historical Gazette verification, full costs/tariff reconciliation, all negative/boundary tests, and independent legal review.

### Rule 71 — repeal scope — 19 December 2026

- [x] Modelled the repeal trigger for former provincial/local division rules and the express saving for rules listed in the appended Schedule.
- [x] Added three declarations; the seven-module Lean inventory now contains 2,280 declarations.
- [ ] Remaining: exhaustive inventory of saved legacy rules and proof of the historical statutory repeal chain.

### Rules 1B and 68 — e-Justice and sheriff tariff — 19 December 2026

- [x] Rule 1B models system scope, registered-user duties, PDF/non-PDF submissions, hyperlinks, hard-copy retention, size/image handling, exhibits, existing proceedings, filing times, outages, rejection/resubmission, service methods, service-desk functions and electronic adjudication.
- [x] Rule 68 models in-forma-pauperis service-fee exemption, necessary disbursements, least-expensive execution method, taxing-officer dispute determination and 90-day sheriff-account taxation request.
- [x] Current seven-module inventory: 2,319 Lean declarations.
- [ ] Remaining: Rule 1B rollout/technical limits and all edge cases; complete Rule 68 tariff-item schedule and exceptions; independent legal review.


### Rule 1B e-Justice system — full subrule-structure pass — 19 December 2026

- [x] Modelled the complete scope list in subrule (1) and the operational Rule 1A dependency.
- [x] Added registered-user duties, permitted receipt scope, registrar/court delivery, PDF format and content constraints, non-PDF exhibits, hyperlinks, hard-copy retention, file-size segmentation, image resolution, agreed exhibits, legacy-case transition, time limits, outage fallback, notification timestamp, rejection and resubmission, service methods, adjudication route and each service-desk assistance category.
- [x] Added explicit Rule 1B theorem projections for appeals/reviews scope, 24-hour contact update, outage fallback and one-day corrected resubmission.
- [x] Source checked against official GN R.6975/2025, GG 53897, 24 December 2025, pp. 22–29; commencement clause at p. 41 states 30 January 2026.
- [ ] Remaining: live division-by-division operational deployment map, system-configured maximum upload sizes and availability evidence, court-specific directions, outage evidence, service exceptions and comprehensive countermodel tests.


### Current 2026 appellate and review record models — Rules 49–53 — 19 December 2026

- [x] Added current-version Rule49 civil appeal leave/notice/cross-appeal/lapse/record routes, including e-Justice single electronic record and conventional filed/served copy paths.
- [x] Added current Rule49A criminal appeal address/notice/record/fee/written-argument requirements.
- [x] Added current Rule50 magistrates' civil appeal prosecution, set-down and record paths.
- [x] Added current Rule51 criminal appeal notice, section 309C, record responsibility and incarcerated-appellant hard-copy route.
- [x] Added current Rule52 SCA certified record transmission and abbreviated-record agreement route.
- [x] Added current Rule53 review notice/service, 15-day record dispatch, registrar access, applicant record portions and transcription-cost route.
- [x] Retained prior models with explicit Pre2026 names; added 37 declarations in the current-version overlay. Inventory now 2,356 declarations, including 1,334 in RuleSpecificModels.lean.
- [ ] Remaining: transitional cases, extension/condonation, record omission, judicial directions, all appeal-specific variants and external practitioner review.

### Current 2026 appellate amendments — Rules 49–53 — 19 December 2026

- [x] Preserved earlier Rules 49–52 models as explicitly pre-2026 baselines.
- [x] Added current models reflecting GN R.6975/2025 (effective 30 January 2026): Rule 49 leave, set-down/lapse, record copies and format, omissions/special case, heads; Rule 49A electronic address/record/fee/argument/responsibility; Rule 50 40/60-day set-down, addresses, record certification/copies and heads; Rule 51 notice service and incarcerated-appellant routes; Rule 52 current SCA record copies, poverty and incarceration.
- [x] Added Rule 53 current record service, dispatch and registrar/applicant e-Justice/email/hard-copy access routes.
- [x] Rule 49(13) security-for-costs model reflects GN R.7532/2026 (effective 3 July 2026).
- [x] Added 37 declarations; total Lean inventory now 2,356.
- [ ] Remaining: all exceptions, condonation and urgent appeal routes, full negative/boundary tests, and independent legal review.

### Rules 3A, 7, 16, 16A, 19 and 47A — representation and admission — 19 December 2026

- [x] Rule 3A advocate admission: six-week notice, supporting/identity affidavits, prior-attorney certificate, service and oath.
- [x] Rule 7 powers of attorney: authority dispute, appeal filing, execution and State Attorney exemption.
- [x] Rule 16 representation, address changes, attorney termination/withdrawal and subsequent service-cost liability.
- [x] Rule 16A constitutional issue notice, amicus consent/contested application, opposition and court control.
- [x] Rule 19 ordinary/State notice periods, service addresses, alternative service, late notice and non-waiver.
- [x] Rule 47A legal-aid security exemption.
- [x] Rule 68A intermediary fee/allowance tariff and Rule 69 practitioner fees/reservation fees.
- [x] Added 38 declarations; total Lean inventory now 2,412.
- [ ] Remaining: full exception/negative tests, source-chain verification, annual rate updates and independent legal review.

### Rules 38A, 39 and 40 — referee, trial and indigent litigant procedure — 19 December 2026

- [x] Rule 38A: party consent, referee identity/expertise/rates/powers, written reasons, referee suitability/availability and remuneration.
- [x] Rule 39: plaintiff/defendant non-appearance, default, liquidated-demand evidence exception, absolution, split onus, trial record, transcript access and transfer.
- [x] Rule 40: opponent on-notice dismissal/debarment application, court remedies and priority distribution of awarded costs.
- [x] Added 22 declarations; total Lean inventory now 2,434.
- [ ] Remaining: complete Rule 39 witness sequence, all Rule 38A report/implementation details, every Rule 40 exception, negative tests and independent legal review.

### Rule 41A — current mediation lifecycle — 19 December 2026

- [x] Added current GN R.6230/2025 mediation process: agreement/referral, leave after trial start, joint minute and mediation agreement, suspension/upliftment, 30-day completion/extension, multi-party/issue mediation, confidentiality, completion notice, five-day joint minute, settlement and fee allocation.
- [x] Added 14 declarations including two proved Form 27 notice theorems; total Lean inventory now 2,448.
- [ ] Remaining: mediator appointment/qualification, all exceptions and complete Rule 37A/Rule 41 interactions.


### Rule 9 — repealed status and primary-source boundary — 19 December 2026

- [x] Added a four-declaration status model so Rule 9 cannot be mistaken for current operative procedure.
- [x] Corrected the final repeal instrument in the semantic register: GN 992/2012, effective 1 January 2013.
- [x] Added the declarations to the provenance inventory and raised the build guard to 2,452.
- [ ] Remaining: inspect the original Gazette notice image and reconstruct the earlier Rule 9 amendment/repeal chain. The primary-source predicate is intentionally not asserted as proved.


### Rule 45 — execution safeguards and distribution — 19 December 2026

- [x] Added Form 19 undertaking and sufficient-means/sheriff-approval requirements for surety.
- [x] Added custody and storage expense consequences where no undertaking is furnished and the creditor gives no contrary direction.
- [x] Added prior hypothec and Rule 46 preference preservation, 10-day inter-sheriff sale notice, attachment/creditor-ranking certificates, surplus payment, sheriff account and debtor taxation route.
- [x] Added lien procedure, third-party real-right preservation and the sheriff/non-agent purchase prohibition.
- [x] Added 11 declarations; total Lean inventory now 2,463.
- [ ] Remaining: full sale-notice/Consumer Protection Act edge cases, garnishee cost/dispute adjudication, and full Rule 46/46A cross-rule proof.


### Rule 46 — immovable execution lifecycle — 19 December 2026

- [x] Added locksmith-entry preconditions and first-attaching-sheriff/good-cause venue rules.
- [x] Added encumbrance investigation, creditor notification, title-document demand and conveyancer replacement authority.
- [x] Added purchaser-default notice/report/Form 21A, discretionary cancellation and loss routes, and notice-based eviction application.
- [x] Added post-transfer plan preparation/inspection, preference ordering, objection/review deadlines and transfer-certificate payout gate.
- [x] Added 8 declarations; total Lean inventory now 2,471.
- [ ] Remaining: exhaustive Rule 46(5) preference/reserve exceptions, detailed distribution arithmetic, Rule 46A discretion factors and full primary-source amendment-chain review.


### Rules 59–63 and 65 — translation, filing and foreign documents — 19 December 2026

- [x] Rule 59: competency certificate within six months or other proof to court; oath/affirmation before admitting judge, endorsement and inter-division registrar notice.
- [x] Rule 60: sworn translation prima facie effect/admissibility; alternative competent certified translation only on the no-sworn-translator/interests-of-justice routes and court admission.
- [x] Rule 61: interpreter competence and oath; discretionary competence/integrity inquiry; interpretation-cost default and official-language representative-request exception.
- [x] Rule 62: additional judge copies, physical document standards, numbered paragraphs, represented respondent affidavit details, registrar rejection and inspection leave/good cause.
- [x] Rule 63: no-seal certificate and specified Lesotho/Botswana/Eswatini magistrates power-of-attorney exception.
- [x] Rule 65: foreign commissioner appointment/residence restriction and inter-division registrar notification.
- [x] Added 18 declarations; total Lean inventory now 2,489.
- [ ] Remaining: exhaustive statutory/Convention version proof, Rule 64/64A archive scope, Rule 66 prescription interaction and independent legal review.


### Rule 58 — interpleader lifecycle — 19 December 2026

- [x] Added money, deliverable-thing and immovable-property stake handling; registrar payment/tender/security and title-deed/transfer undertaking.
- [x] Added sheriff-as-applicant and execution-creditor-as-claimant roles, 15-day claim and hearing intervals, affidavit assurances, claimant default bar, 25-km address/email, court direction alternatives and action stay.
- [x] Added 11 declarations; total Lean inventory now 2,500.
- [ ] Remaining: full costs/expenses discretion, every claimant contestation route, source-chain verification and independent legal review.


### Rules 64A and 66 — archive transfer and writ duration — 19 December 2026

- [x] Rule 64A: scoped the 30-year transfer obligation to minutes of evidence and proceedings in criminal cases and Archives Act section 5 archives depots.
- [x] Rule 66: made the Prescription Act 1969 section 11(a)(ii) qualification explicit in the non-renewal writ-duration model.
- [x] Added 6 declarations; total Lean inventory now 2,506.
- [ ] Remaining: archive custody/exception detail and full Prescription Act interruption/limitation analysis.


### Rule 54 — current 2026 criminal procedure — 19 December 2026

- [x] Audited the canonical current Rule 54 implementation in RuleSpecificModels.lean against GN R.7531/2026 (GG 54757, effective 3 July 2026).
- [x] Confirmed it models DPP/private-prosecution issuer routes, Form 16B, service methods and hours, service returns, required subpoena particulars, audiovisual link/contact/proof, contempt-fine warrants and section 149 venue changes.
- [x] Removed a duplicate attempted model from CriminalAndTariffModels.lean; the older four-declaration baseline model remains distinct.
- [x] Reconciled provenance attribution; total Lean inventory remains 2,506.
- [ ] Remaining: reconcile Form 16B field labels against Rule 54(8)(d)(iv)–(v), complete field-by-field source audit and negative tests, and obtain independent legal review.


### Rule 47 — security for costs — 19 December 2026

- [x] Added registrar final determination where only amount is contested.
- [x] Added on-notice application, security/stay order, and discretionary dismissal/striking/other remedy after failure to furnish security within a reasonable time.
- [x] Added default registrar direction of form/amount/manner and increase procedure requiring insufficiency, beneficiary application and notice to interested parties.
- [x] Added 8 declarations; total Lean inventory now 2,514.
- [ ] Remaining: costs discretion, what constitutes reasonable time, interaction with Rule 47A legal-aid exemption and independent legal review.


### Rule 1 — definitions — 19 December 2026

- [x] Added the complete baseline definition set: Act, action, advocate, application, attorney, combined summons, civil court, court day, deliver, judge, Master, mutatis mutandis, party, registrar and sheriff.
- [x] Added proofs for delivery (copies served and original filed), party/attorney scope, registrar/assistant registrar scope and court-day exclusions.
- [x] Retained the existing deadline engine and separately versioned class-action overlay.
- [x] Added 6 declarations; total Lean inventory now 2,520.
- [ ] Remaining: reconcile all GN R.6504/2025 and R.6975/2025 changes to definitions and prove downstream use across every Rule.


### Rule 4 — cross-border, State and incoming-request service — 19 December 2026

- [x] Added service on an attorney of record for initiating application proceedings.
- [x] Added Rule 4(3)(a)/(b) foreign-service authority routes and Rule 4(4) enumerated-country legal-practitioner route.
- [x] Added sworn translation/certified-copy, registrar-to-DIRCO transmission, foreign proof certificates and conditional authentication.
- [x] Added incoming foreign requests, two-copy/translation delivery, proof affidavit/seal, taxing-master charges and Form J return.
- [x] Added State-service statutory routing, Rule 4(6A) proof filing triggers and cross-jurisdiction sheriff return treatment.
- [x] Added 17 declarations; total Lean inventory now 2,537.
- [ ] Remaining: foreign-law detail for each country, full State-service statutes, exhaustive amendment chain and independent legal review.


### Rule 4 — detailed domestic service returns — 19 December 2026

- [x] Added the Rule 4(1) proviso for detailed sheriff returns on residence/business, employment, domicilium, company and partnership service routes.
- [x] Added 3 declarations; total Lean inventory now 2,540.


### Rules 2 and 3 — court terms, recess and registrar office hours — 19 December 2026

- [x] Rule 2: Gazette and public-board notice, court-day term boundary adjustments, recess business suspension/judge availability and Judge President special-time/place powers.
- [x] Rule 3: ordinary office hours, shorter process/document filing window, notice-of-intention-to-defend exception, exceptional-hours acceptance and mandatory judicial direction.
- [x] Added 16 declarations; total Lean inventory now 2,556.
- [ ] Remaining: reconcile historical term Gazette schedules and division-specific practice notices; verify exceptional registrar-hour practice.


## Repository continuation checkpoint — 19 December 2026, 15:14 SAST

- [x] Reconciled the opening status block with the live repository: 2,556 Lean declarations, seven build modules, and all 91 Rule identifiers represented by at least one targeted model. Earlier 2,448/193-group figures were stale and have been removed from the current summary.
- [x] Verified the current `main` head is `8116d9cd4705524dc247d02c7b9595e4249813eb`; latest full Lean build recorded at this checkpoint is [#50488950267](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50488950267), successful; latest Pages legal-coverage/provenance/Chromium suite is [#50489049878](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50489049878), successful.
- [x] Confirmed the recent Rules 1–3 implementation and provenance/documentation updates are present on `main`; no feature branch or pull request is outstanding.
- [ ] The outstanding legal and technical work remains governed by the eleven criteria in `docs/OUTSTANDING_COMPLETION_BOUNDARY.md`. No status is promoted to closed merely because the repository now has a typed model for every Rule identifier.



## Circuit-district source audit continuation — 19 December 2026

- [x] Retrieved the official Government Gazette copy of **GN 956 / Notice 1 of 2017**, GG 41090 (1 September 2017), and verified that it is a Judge President's section 7(1) notice establishing/defining the Mbombela and Middelburg circuit districts. Transcribed the Part A and Part B magisterial-district lists and the concurrent Emakhazeni rule into `docs/CIRCUIT_COURT_REGISTER.md`.
- [x] Corrected the Mpumalanga legal-source chain: the 2016 Practice Directive No. 1 reproduction is distinct from (i) GN 956/2017, the section 7 circuit-boundary notice, and (ii) GN 955/2017, the Chief Justice's section 8(3) procedural directive. GN 615/2019 established the separate Mpumalanga Division effective 1 May 2019; GN 7648/2026 separately identifies Mbombela and Middelburg as main/local seats.
- [x] Corrected the description of *Mhlongo v Mokoena* [2022] ZASCA 78. The SCA declared clause 1.5's attempted exclusion of Gauteng jurisdiction before 1 May 2019 invalid; it did not invalidate the whole GN 956/2017 section 7 notice or its circuit-district schedules. The Court confirmed concurrent jurisdiction during the interim period.
- [x] Updated the circuit register's Division row and legal analysis. Mpumalanga now has primary-source section 7 establishment evidence, rather than being described merely as an unresolved 2016 practice-directive lead.
- [ ] Inspect Gazette 41090 page images to verify the tabular schedule transcription; search for every later section 7 amendment/withdrawal and reconcile the current sitting calendar. Do not infer that the 2017 districts were withdrawn merely because Mbombela and Middelburg later became statutory main/local seats.
- [ ] Continue the nine-Division circuit-district search; Gauteng and KwaZulu-Natal still lack a verified section 7 district inventory, and the Eastern Cape/Western Cape correctional circuit chains remain incomplete.

## Gauteng and KwaZulu-Natal circuit classification — 19 December 2026

- [x] Refined Gauteng/Palm Ridge evidence: the Minister's 2012 opening statement expressly described Palm Ridge as a Circuit Court for the then South Gauteng High Court; the 2022 official rationalisation report describes Palm Ridge as a court served on circuit by the Gauteng Division; the current Gauteng Judiciary page confirms High Court criminal sittings there. The evidence supports historical and operational circuit use, not a proven current section 7 district boundary. The located 2012 GN 617 (GG 35569) appoints Palm Ridge as a magistrates' court place; GN 615 (GG 35567) appoints it as a regional-division civil-court venue. Neither is the High Court circuit-establishing instrument. The separate High Court circuit authority and any post-2013 section 7 continuation/replacement remain to be retrieved.
- [x] Identified and excluded a KwaZulu-Natal false positive: GN 2020/2020, GG 43861, lists Dundee, Empangeni, Eshowe, Ingwavuma, Ixopo, Kokstad, Ladysmith, Madadeni, Mtubatuba and Newcastle for regional-division civil courts. These are not section 7 High Court circuit districts and are not entered as such. The current KZN roll index surfaces Durban motion rolls but is not an exhaustive Gazette inventory.
- [ ] Continue the KZN section 7 Gazette search and retrieve Palm Ridge's original/continuing legal instrument; preserve the distinction between High Court circuits, regional-division courts, local seats and ordinary sittings.

## 1982 Gazette sequence correction — 19 December 2026

- [x] Reconciled the dated 23 April 1982 consolidation against the amendment-history index: GN R.773/1982 inserted Rule 64A; GN R.775/1982 substituted Rule 63(2)(a), Rule 68(1) and tariff paragraph 5(b)(viii). This is distinct from GN R.500/1982, which had earlier substituted Rule 63(2)(a), Rule 68(1) and tariff paragraph 5(d)(viii). Corrected the amendment impact map, older-tariff reconciliation and master matrix. The prior description of R.775 as merely “further amending the same provisions” was imprecise and is superseded.
- [x] Located the original Gazette 8169 scan and its index: both R.773 and R.775 are listed under Justice on page 6; the Gazette index appears on page 22. Located the original Gazette 8088 scan as the R.500/1982 source.
- [ ] Inspect the operative Gazette page images for GG 8088 and GG 8169, transcribe each notice and commencement clause, and reconcile every tariff character/paragraph against the intermediate consolidations before primary-source certification.

## GN R.3553/1969 impact refinement — 19 December 2026

- [x] Refined amendment-impact row #4 using the LawLibrary/AfricanLII annotated 1965 consolidation: Rule 34(10) added (insurance-company guarantee in lieu of payment into court); Rule 70(11) added (tariff uplift, subsequently amended by GN R.1546/1978); attorney tariff B(1)(a), D(7) and F(8) amended; subpart F amended; section H deleted; notarial tariff I(a) substituted.
- [x] Cross-checked the historical Rule 70(11) amount against two annotated consolidation snapshots: an earlier version records 50%, while a later version records 100% and identifies GN R.1546/1978 as an intervening amendment. This is a useful transition lead, not primary proof of the original or amending clauses.
- [ ] Retrieve original Gazette 2543 and GN R.3553 to verify exact wording, commencement, the initial uplift, all affected tariff text and the section-by-section amendments. Keep impact status provisional until that primary source is inspected.

## Historical tariff and Gazette source retrieval — 19 December 2026

- [x] Added a lower-authority granular amendment-history transcription as a discovery lead for R.639/1975, R.2527/1980 and R.500/1982; it suggests Rule 68(1), Rule 68, and Rule 63(2)(a)/Rule 68(1)/Tariff paragraph 5(d)(viii), respectively. The source is explicitly labelled low-authority secondary material and has not been used to certify the impact map.
- [x] Recorded that targeted exact-number searches for original Gazette 2543 / GN R.3553 did not locate a retrievable original scan. The notice/effective dates remain separately recorded from later official recitals; original text proof remains open.
- [ ] Continue retrieving original 1969, 1975, 1980, 1982, 1983 and 1985 Gazette texts; verify exact operative clauses, commencement and tariff supersession against the preceding/following versions.

## Western Cape 2026 directive source ingestion — 19 December 2026

- [x] Retrieved the primary 16-page PDF from the official Judiciary Western Cape directives index; confirmed the express commencement date of 5 October 2026.
- [x] Added a page-referenced digest of PD 24M/24S, PD 40A deletion, PD 41 changes, PD 42, PD 43 deletion, PD 44 and new criminal PD 51A/51B.
- [x] Updated the Division inventory and completion boundary to remove the obsolete statement that the primary PDF had not been retrieved.
- [ ] Remaining: full page-image proofreading, comparison against prior consolidated Western Cape directions, subsequent-instrument search, formal predicates/negative tests, and complete Division/seat calendars.


## Continuation audit — 19 December 2026, source reconciliation

- [x] Confirmed the latest Pages/site-check workflow for documentation head `148691094300bf6449910deb35ef5548ce623100` completed successfully: [run #50491945613](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50491945613).
- [x] Reconciled `AMENDMENT_REGISTER.md`'s stale historical-source verification tally with the detailed impact map: six older notices have Gazette-reproduction checks and five remain secondary-source-only. No primary-source status was promoted without evidence.
- [x] Added two explicit historical identity discrepancies to `docs/AMENDMENT_CHRONOLOGY.md`: GN R.2170/R.2171 (Gazette 8405) and the distinction between GN R.3553's recorded effective date and the later Gazette preamble's notice date. The underlying 1982 and 1969 Gazettes still require inspection; no silent normalisation was made.
- [ ] The remaining completion boundary is unchanged in substance: full primary-source reconciliation, all-form image proofing, exhaustive Rule/subrule semantics, complete local directives, practitioner review and manual deployed-site acceptance are not self-certifiable from this documentation-only batch.


## Circuit-court jurisdiction research — SCA control and targeted search — 19 December 2026

- [x] Read and incorporated the Supreme Court of Appeal's Mhlongo v Mokoena [2022] ZASCA 78, paras 9–16, as a controlling distinction between section 6(3) Division jurisdiction, section 7(1) circuit-district establishment/boundaries, and administrative/sitting powers under sections 6(7) and 8(6).
- [x] Recorded that the SCA declared clause 1 of Gauteng Division Practice Directive No. 1 of 2015 null and void ab initio; a practice directive cannot displace the Minister's statutory determination of a Division's territorial area. Kept the directive, the earlier Gauteng circuit arrangements, and the later GN 956/2017 section 7 notice as distinct instruments.
- [x] Reaffirmed the evidential rule for all nine Divisions: speeches, court directories, court rolls, practice directives and operational reports can identify leads or sitting venues, but do not prove a section 7 district boundary without the establishing/amending Gazette notice.
- [x] Ran another targeted search for Palm Ridge's High Court circuit Gazette authority, KZN Judge President section 7 notices and Northern Cape circuit notices. No new primary Gazette instrument was located; no absence/no-district conclusion is drawn.
- [x] Updated docs/CIRCUIT_COURT_REGISTER.md with the SCA control, its effect on the evidence hierarchy and the search disposition.
- [ ] Retrieve the missing Palm Ridge and KZN Gazette instruments (or obtain a documented archive/registrar search response); enumerate Northern Cape; page-proof all previously identified Gazette notices and reconcile subsequent amendments/current sitting calendars.
- [ ] M0 remains In progress. The circuit register is not exhaustive and no circuit inventory exit criterion is closed by this search batch.


## Palm Ridge — additional official confirmation and 2026 seat distinction — 19 December 2026

- [x] Located the Department of Justice's July 2019 Justice Today publication, which independently describes Palm Ridge as a “Circuit seat of the High Court”. This strengthens the operational/historical evidence beyond the 2012 Ministerial opening speech.
- [x] Cross-checked GN 7648/2026: Ekurhuleni Magisterial District, with its seat at Palm Ridge, falls within the area assigned to the Johannesburg local seat. This does not make Palm Ridge a separate High Court local seat and does not prove a section 7 circuit district.
- [x] Updated the circuit register to distinguish High Court operational circuit-seat evidence, section 6 local-seat jurisdiction, and section 7 circuit-district establishment/boundaries.
- [ ] The Palm Ridge section 7 establishing/continuation instrument and territorial boundary remain unverified; no completion credit is claimed.


## Formalisation-first execution and Rule 8(9)–(10) — 19 December 2026

- [x] Reasserted the project golden path: complete executable formalisation is the primary deliverable. M0 is a minimum viable inventory/baseline, not a demand to complete every historical Gazette fact-check before Lean work can proceed.
- [x] Updated the milestone plan and repository SOP: M1–M4 modelling proceeds wherever the operative working text is available; a source gap blocks only the affected predicate/version. Uncertain premises must remain explicit assumptions or variants. Bounded source reconstruction continues in parallel and the independent audit remains after M9.
- [x] Extended lean/RuleSpecificModels.lean with explicit Rule 8(9) restitution-security demand semantics and the Rule 8(10) principal-case gateway. The model distinguishes payment of judgment and taxed costs from the alternative where demanded security is not furnished; it does not collapse the two routes into one Boolean.
- [x] Added theorems for the security-on-demand conditions, the alternative principal-case gateway, and the negative case where security default cannot be inferred absent a demand.
- [x] Updated the Rule 8 semantic register and canonical matrix.
- [x] Lean build and unfinished-proof/axiom guard passed: [Lean CI #50503028168](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503028168).
- [ ] Continue Rule 8 clause closure, then proceed through the remaining M1 Rules in order. Do not divert the main workstream into exhaustive Gazette or circuit-district research while formalisation work remains.

- [x] CI exposed and the code proof error was corrected; the provenance guard now expects the observed 2,568 declarations and the inventory includes all seven Rule 8 additions. The legal consistency/provenance checks and browser acceptance suite passed: [Pages CI #50503134868](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503134868). Earlier failed runs were caused by the initial proof projection error and stale provenance count; both were corrected before the successful runs.

- [x] Continued Rule 8 formalisation by making the Rule 8(7) oral-evidence power explicitly discretionary, rather than treating the existence of an authenticity/authority issue as a mandatory hearing. Added a source-linked predicate and theorems preserving the discretion/issue condition. Provenance inventory and guard now cover 2,568 declarations.
- [x] Rule 8(7) increment passed the full Lean build and placeholder/axiom guard: [Lean CI #50503254499](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503254499). The Pages provenance guard initially required the new Rule 8 group to carry a direct source link; that was added. The latest Pages run is queued as of this update; the preceding Pages suite passed at [#50503134868](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503134868).


## Rule 8(2)–(5) and Rule 8(11) formalisation — 19 December 2026

- [x] Split the Rule 8 procedural chain into explicit obligations for registrar issuance and Rule 17(3)–(4) cross-application, copies/annexures/service of every founding document, the plaintiff's set-down deadline, and the defendant's appearance/admission-or-denial and affidavit/reply sequence.
- [x] Added theorems proving the document-service conjunction, plaintiff set-down deadline and defendant affidavit timing/reply opportunity.
- [x] Added a separate Rule 8(11) model for timely notice deeming the summons a combined summons, the ten-day plea step, ipso facto finality on failure, and lapse of plaintiff security.
- [x] Updated the Rule 8 semantic register, canonical completion matrix and declaration-level provenance inventory; the inventory now contains 2,581 declarations, including 13 new Rule 8 declarations.
- [x] Corrected the Rule 8(11) implication structure after CI caught a Lean parser/type error. The corrected combined Rule 8(11) build passed: [Lean CI #50503685102](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503685102). Pages/provenance validation passed at [#50503700706](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503700706).
- [x] Added Rule 8(6) theorems for witness/affidavit validation and the two admission routes to the court's discretionary final-judgment power; added explicit discretionary normative-force declarations for the Rule 8(8) plea and costs powers.
- [x] Updated semantic register, canonical matrix, README, completion boundary, provenance inventory and CI declaration guard to 2,589 declarations.
- [x] Rule 8(6)/(8) increment passed the Lean build and unfinished-proof guard: [Lean CI #50503837254](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503837254). The Pages source/provenance suite passed after the updated matrix at [#50503884268](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50503884268).
- [x] Added five executable Lean boundary examples: principal-case entry is impossible without payment or demanded-security default; failure to give notice or to plead makes provisional sentence final and lapses plaintiff security; an unwitnessed admission without affidavit verification is invalid; and an out-of-time dispute affidavit cannot satisfy Rule 8(5). CI caught a projection error in the final example; corrected to project the deadline component from the conjunction.
- [x] Added `Rule8IntegratedCase`, `Rule8IntegratedCaseCoherent` and `ValidRule8IntegratedCase`, enclosing the existing Rule 8 submodels and enforcing shared facts across summons issuance/documents/set-down, defendant affidavit/reply, oral-evidence election and principal-case payment/security/notice/plea/finality. Added projection and cross-component consistency theorems. This is structural integration, not a completeness claim.
- [ ] Validate the integrated model and existing boundary examples in Lean CI; then add adversarial cross-component cases. Rule 8 remains Partial until clause-level semantics and boundary coverage are complete.
- [x] CI exposed an ordering mismatch between the principal-case gateway conjunctions; the equivalence proof now explicitly commutes the payment/security and defendant-intention components. The next Lean run validates this correction.


## Rule 8 integrated case model — 19 December 2026

- [x] Integrated the Rule 8 submodels into one `Rule8IntegratedCase` record.
- [x] Added coherence equations so separately modelled steps cannot describe conflicting facts about summons issuance, incorporated Rule 17 requirements, founding documents, set-down, defendant affidavit/reply, oral evidence, principal-case eligibility, payment/security, notice, plea, finality or security lapse.
- [x] Added theorems exposing all component obligations, equating the two principal-case entry gateways, and aligning finality/security-lapse outcomes.
- [x] Updated the semantic register, master matrix, provenance inventory, declaration guard, README and completion-boundary ledger to 2,595 declarations.
- [ ] Validate the integrated Lean model and refreshed provenance/Pages checks. The preceding Rule 8 boundary suite passed at [Lean CI #50504199879](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504199879); integrated-model runs are [#50504526962](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504526962), [#50504556856](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504556856) and [#50504574762](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50504574762).


## Rule 10 detailed joinder and costs model — 19 December 2026

- [x] Expanded the earlier coarse Rule10JoinderFacts summary into distinct models for plaintiff joinder, conditional joinder, multiple causes of action, defendant joinder, trial disposition, costs and separate trials.
- [x] Preserved the mandatory trial-disposition/just-costs requirement separately from discretionary costs powers; modelled joint-and-several costs, contribution between unsuccessful defendants and the plaintiff shortfall route without converting discretion into duty.
- [x] Added executable boundary examples for a missing common-question gateway and a separate-trial order without a valid party application.
- [x] Updated semantic register, master matrix, provenance inventory and declaration guard to 2,618 declarations.
- [ ] Validate Rule 10 additions in Lean CI and the updated provenance checker; Rule 10 remains partial pending complete paragraph-level costs/remedy edge cases and adversarial tests.


## Rule 11 discretion correction — 19 December 2026

- [x] Corrected the semantics of the Rule 11(1)(c) powers. Consolidation makes further-procedure directions and a single judgment available; it does not compel either outcome.
- [x] Added explicit discretionary normative-force declarations and consistency predicates requiring any actual further direction or single judgment to follow a consolidation order.
- [x] The corrected Rule 11 model and convenience/discretion boundary examples passed Lean CI: [#50505679978](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505679978). Pages/provenance passed at [#50505593013](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50505593013). Rule 11 remains partial.


## Rule 12 leave and ancillary-order discretion — 19 December 2026

- [x] Corrected the leave model: eligibility and notice make an intervention application eligible; they do not force the court to grant leave.
- [x] Classified leave, further-procedure directions and costs orders as discretionary powers. Added validity predicates requiring actual leave/ancillary orders to arise from an eligible application.
- [x] Added a boundary example demonstrating that an eligible application can remain without leave being granted.
- [ ] Validate Rule 12 in Lean CI and refresh the declaration/provenance/site checks. The eight new declarations bring the inventory to 2,634.


## Rule 13 pleading rights and separation — 19 December 2026

- [x] Added subrule (2) statement requirements, including the Rule 17/18 pleading and summons provisions applied mutatis mutandis.
- [x] Formalised subrule (6) third-party pleading/exception and liability-contest rights, including the Rule 24 boundary on reconvention against other persons.
- [x] Formalised subrule (7) role allocation for further pleadings, subrule (8) existing-party notice without a second notice to defend, and subrule (9) separation applications with the binding-condition requirement.
- [x] Classified separation as discretionary and added negative examples for impermissible reconvention and an unbound separate hearing.
- [ ] Validate the 20 new declarations in Lean CI and refresh provenance/site checks. Declaration inventory: 2,654. Rule 13 remains partial pending integrated state and adversarial sequence coverage.


## Rule 13 integrated proceeding — 19 December 2026

- [x] Added `Rule13IntegratedProceeding` to enclose the core notice/service sequence and all supplementary Rule 13 statement, pleading, role-allocation, existing-party and separation models.
- [x] Added coherence equations linking claim/issue/relief particulars and Rules 17/18, party status on service, pleading/exception and liability contest, Rule 24 reconvention, subrule (7) role allocation, existing-party notice and separation application/order.
- [x] Added projection theorems for component obligations, the Rule 24 reconvention condition and the joined-party separation gateway, plus cross-component negative examples.
- [ ] Validate integrated Rule 13 Lean build and refreshed provenance/site checks. Declaration inventory: 2660.
- [ ] Rule 13 remains partial pending complete clause-level exception/remedy coverage and further adversarial timing tests.


## Rule 14 interpretation, execution and reciprocal routes — 19 December 2026

- [x] Added the defined-term and relevant-date model.
- [x] Added particulars notices before or after judgment, ten-day response, concurrent Form 8 service, affidavit proof and notice to an alleged proprietor/partner.
- [x] Added deemed-party status, discretionary in-limine status determination, and the private-execution gateway after execution against partnership assets and proof of partner/estoppel status.
- [x] Added reciprocal firm/partnership and association routes, association particulars timing, Rule 21(4) cross-reference and continuation against association members/servants/agents after dissolution/discontinuance.
- [x] Added a negative execution-order boundary example.
- [x] Rule 14 Lean build passed in [#50506814375](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506814375); refreshed provenance/Pages checks passed in [#50506839049](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50506839049). The 27 new declarations bring the global inventory to 2687.
- [ ] Rule 14 remains partial pending integrated case state, explicit status/estoppel proof linkage and adversarial timing/execution/reciprocity tests.


## Rule 14 integrated entity proceeding — 19 December 2026

- [x] Added `Rule14IntegratedProceeding` to enclose the core entity facts and supplementary interpretation, particulars, Form 8, status, execution, reciprocal, association-particulars, Rule 21 and continuation models.
- [x] Added coherence equations linking particulars, ten-day response, Form 8/affidavit service, deemed-party status, status dispute/in-limine decision, partnership execution sequence and association particulars.
- [x] Added projection theorem for component obligations and a negative boundary example preventing private execution before partnership assets are proceeded against.
- [ ] Validate the integrated Rule 14 Lean build and refreshed provenance/site checks. Global declaration inventory: 2692.
- [ ] Rule 14 remains partial pending complete status/estoppel evidentiary linkage, remaining subrule exceptions and adversarial tests.


## Rule 15 substitution, representative succession and review — 19 December 2026

- [x] Modelled notice to the further person, every other party and Registrar, sheriff service, and leave where an opposed hearing has commenced.
- [x] Modelled copies of prior application documents/trial pleadings, with the represented-party/attorney-possession exception.
- [x] Modelled relation-back to commencement and preservation of prior valid steps following addition/substitution.
- [x] Modelled representative succession by notice to parties and Registrar, with deemed substitution unless the court orders otherwise.
- [x] Modelled a party's review application within 20 days after service, made court review orders conditional on an application, and constrained ancillary terms to a review disposition while preserving discretionary remedial power.
- [x] Added `Rule15IntegratedPartyChange` with coherence conditions and negative examples for post-hearing notice without leave and late review.
- [x] Rule 15's initial integrated model and the preceding Rule 14 integrated model passed the Lean build at [#50507199637](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50507199637). The updated 2,711-declaration provenance inventory and Pages checks passed at [#50507452863](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50507452863). A subsequent Rule 14 completeness addition (partnership/firm dissolution continuation) is undergoing its own Lean validation.
- [ ] Rule 15 remains partial pending complete Rule 40 interaction, costs/adjournment/remedial alternatives and adversarial timing tests.

- [x] Added application-gated review orders and linked ancillary terms to an actual review disposition; current integrated build is being revalidated.


## Rule 16 representation, service address and withdrawal — 19 December 2026

- [x] Expanded the service-address model: notice changes the address for service, but service duly effected elsewhere before receipt remains valid unless the court orders otherwise.
- [x] Added the Rule 4A condition when withdrawal notice to the former client is sent by fax or e-mail.
- [x] Added the former client's obligation to notify the Registrar and all other parties of a new address within ten days after withdrawal notice.
- [x] Retained the subsequent-service cost consequence where the former client fails to provide an address, subject to a contrary court order.
- [x] Added three theorems and three negative boundary examples for prior-service preservation, Rule 4A communication and timely address notification.
- [ ] Validate the Rule 16 expansion and Rule 14 integrated projection correction in Lean CI. The three new theorems bring the global declaration inventory to 2717.
- [ ] Rule 16 remains partial pending complete Rule 40 interaction and further clause-level service/remedy cases.


## Rules 16–19 — representation, summons, pleadings and notice — 19 December 2026

- [x] Rule 16: linked termination of attorney authority to the Rule 40 gateway; the integrated record now requires Rule 40 termination conditions whenever the party terminates authority.
- [x] Rule 17: added the Rule 17(4) party-identity particulars, including known defendant occupation/employment address and plaintiff gender when a natural person, plus representative-capacity particulars.
- [x] Rule 17: added the court-consent normative modality and required an application after refusal/failure, with just and appropriate terms.
- [x] Rule 18: retained the existing detailed model for signatures, headings, numbered averments, particularity, denials, contracts, implied terms, divorce, damages, injury/death and Rule 30 consequences.
- [x] Rule 19: added reciprocal defendant electronic-service consent, application after plaintiff refusal/failure, just terms, discretionary court power and an integrated notice/consent record.
- [x] Lean validation passed for Rule16 Rule40 integration and Rule17/18 core models at [#50508719444](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508719444); Rule17 court-consent extension passed at [#50508756677](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508756677); Rule19 electronic-consent integration passed at [#50508970974](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508970974); Rule17(4) party-detail additions passed at [#50508996830](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50508996830).
- [ ] Refresh and validate provenance/site checks for the 2,740-declaration inventory.
- [ ] Rules 16–19 remain partial pending integrated sequence, Rule17/4A interactions, Rule18 adversarial special-damages cases and remaining exceptions/remedies.


## Rules 20–25 — supplementary pleading consequences — 19 December 2026

- [x] Corrected the Rule 20 declaration trigger so the 15-day period is measured only after the plaintiff has received the defendant's notice of intention to defend; the non-combined-summons and debt/liquidated-demand conditions remain explicit.
- [x] Rule 21: modelled the mandatory post-trial disallowance of costs attributable to unnecessary requests/replies and separated the court's discretionary wasted-costs order.
- [x] Rule 22: modelled the requested postponement of any claim portion that would be extinguished by reconvention, subject to a contrary court order, and the discretionary judgment route for a non-extinguished portion where no other defence is raised.
- [x] Rule 23: formalised that an exception or strike-out application removes the need for a plea, replication or other pleading over.
- [x] Rule 24: formalised the additional title required after leave to join other persons and its continuation on subsequent pleadings.
- [x] Rule 25: formalised the effect of a general joinder of issue as a denial of material allegations not specifically dealt with.
- [ ] Add integrated cross-rule pleading-sequence model and adversarial boundary tests; Rules 20–25 remain partial.
- [ ] Lean CI and refreshed provenance/site validation pending. Declaration inventory: 2,761.


## Rules 26–30 — time, amendment and irregularity consequences — 19 December 2026

- [x] Rule 26: added an explicit arithmetic model for excluding days between 16 December and 15 January from pleading periods; the model exposes counted days and proves they cannot exceed calendar days.
- [x] Rule 27: classified extension/abridgement, condonation and rule nisi revival as discretionary court powers.
- [x] Rule 28: modelled the notifying party's liability for amendment costs where costs are occasioned, subject to a contrary court direction; amendment leave is expressly discretionary.
- [x] Rule 30: expressly classified the court's set-aside/alternative remedial power as discretionary.
- [ ] Integrate the Rule 26 recess clock with both bar routes, connect Rule 27 relief to the bar state, and add adversarial amendment/remedy tests. Rules 26–30 remain partial.
- [x] Lean formalisation passed at [#50509712834](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509712834), including the 17 new declarations. [Pages/provenance validation](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50509825006) is still running. Declaration inventory: 2,778.


## Rule 31 — confession, default judgment and rescission — 19 December 2026

- [x] Expanded the existing Rule 31 model to represent the personal-signature and independent-witness/affidavit requirements for confession, and exclude divorce/nullity actions from that route.
- [x] Added the non-liquidated default-hearing route, evidence requirement and the five-day set-down notice rule, retaining the express no-notice exception for default in delivering notice of intention to defend.
- [x] Added the liquidated-claim registrar route, its available disposition classes, and the mandatory referral where residential property is sought to be declared specially executable.
- [x] Added the 20-day reconsideration window following knowledge of a registrar decision and separated the Form 2B written-consent rescission route from the Form 2C paid-judgment route.
- [x] The paid-rescission predicate requires payment of judgment debt, interest and costs, proof of payment, proof of service, and keeps the two distinct qualifying 10-day periods separate.
- [x] Updated the Rule 31 semantic register, M0 matrix, declaration provenance and exact-count provenance guard. The declared Lean inventory is now 2,796 declarations.
- [x] Lean compilation passed in [run #50510255877](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50510255877), including the unfinished-proof guard and formalisation build.
- [x] Pages/provenance/browser validation passed in [run #50510319079](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50510319079), including source/coverage consistency and Chromium browser acceptance smoke tests.
- [ ] Rule 31 remains Partial: registrar cost allocation/recording details, complete exceptions and discretion, full source-chain reconstruction, clause-level negative/boundary coverage and independent review remain open.


## Rule 32 — summary judgment — 19 December 2026

- [x] Expanded the Rule 32 model from the three-item claim/application skeleton to a staged model covering eligible claim classes, application timing, plaintiff affidavit contents and competence, liquid-document annexure and set-down, defendant security, bona fide defence by affidavit or oral evidence, evidence restrictions, split-claim outcomes, leave terms, costs grounds and the repealed historical subrule (8A).
- [x] Kept the two distinct 15-day periods separate: the plaintiff's application deadline after plea and the minimum hearing interval for a liquid-document claim. The defendant affidavit's five-day pre-hearing period remains a third, separate clock.
- [x] Updated the canonical ontology, Rule 32 semantic register, M0 matrix, declaration-level provenance and exact-count provenance guard. The current inventory is 2,824 declarations across seven modules.
- [ ] Lean compilation and Pages/provenance/browser validation for the Rule 32 implementation are pending. Do not treat this model as validated until those runs complete.
- [ ] Rule 32 remains Partial: full discretionary-factor coverage, all clause-level interactions, complete exception/remedy analysis, Gazette page-image/commencement proof and adversarial negative/boundary tests remain open.


## Rule 33 — special cases and separation of issues — 19 December 2026

- [x] Expanded the model to cover written special-case contents, signatures for represented and self-represented parties, hearing set-down alternatives, protected-party truth-verification discretion, document and inference powers, separate-issue determination, stay discretion, post-decision directions, and the agreed-facts/question-of-law route.
- [x] Corrected a prior semantic overstatement: convenience of separate determination is a threshold for judicial power, not an automatic command that the court must order separation. The model now distinguishes the court's mero motu power from the mandatory response to a party application where separate determination is convenient.
- [x] Preserved discretionary language for protected-party proof, document inferences, stays and post-decision powers; the model does not turn every "may" into a duty.
- [x] Added an executable negative-boundary theorem proving that convenience alone does not compel the court to order separate determination.
- [x] Updated the canonical ontology, Rule 33 semantic register, M0 matrix and declaration-level provenance. The exact inventory is now 2,843 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50511038256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511038256).
- [ ] Pages/provenance/browser validation for Rule 33 remains pending.
- [ ] Rule 33 remains Partial: complete discretion/cost coverage, source/version reconstruction, cross-rule interactions and adversarial negative/boundary tests remain open.


## Rule 34 — offers and tenders — 19 December 2026

- [x] Expanded the previous basic written-offer/acceptance model to distinguish money offers, act tenders and irrevocable powers of attorney, contribution and indemnity offers, offer notice contents, late acceptance, registrar handover and enforcement after non-performance.
- [x] Added the separate clocks and notice rules: 15-day ordinary acceptance; 10 days to pay/perform after acceptance notice; five days' written notice before an enforcement application; at least five days' notice for costs-only applications; and five days for post-judgment costs reconsideration.
- [x] Modelled the Rule 34(8) alternative service address constraints, without-prejudice confidentiality, post-judgment disclosure, improper-disclosure cost consequence and mutatis-mutandis scope.
- [x] Updated the canonical ontology, Rule 34 semantic register, M0 matrix, declaration provenance and exact-count guard. Inventory: 2,873 declarations across seven modules.
- [x] Rule 34 Lean build, including the mixed-party offer and fair late-acceptance/address refinements, passed in [run #50511387160](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511387160).
- [x] Pages/provenance/browser validation passed in [run #50511867158](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511867158), including source/coverage consistency and browser acceptance. The two earlier diagnostic failures exposed six omitted Rule 34 rows and one omitted Rule 33 declaration; both are repaired, and the provenance inventory now matches all 2,883 declarations.
- [x] Rule 33 Lean compilation passed in [run #50511038256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511038256); Pages/browser validation remains outstanding.
- [ ] Rule 34 remains Partial: all offeror/offeree combinations, detailed cost discretion, cross-rule effects, amendment history and adversarial tests remain open.


## Rule 35 — discovery, inspection and production — 19 December 2026

- [x] Audited the existing 30-declaration Rule 35 model against the complete supplied Rule 35 text (subrules (1)–(15)).
- [x] Added explicit discovery scope covering relevant documents and recordings, matters not necessarily between the two parties, and possession/control now or previously; added explicit other-party use of undisclosed material, the Road Accident Fund Act section 21 route, former-possession whereabouts and court control over produced documents.
- [x] Preserved the existing Form 11–15, 20-day discovery, 10-day further-discovery, 5-day inspection, 15-day trial-particulars, authenticity, original-production and post-appearance targeted-production models.
- [x] Updated the ontology, Rule 35 semantic register, M0 matrix, declaration provenance and exact-count guard. Inventory: 2,883 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50511615449](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511615449).
- [x] Pages/provenance/browser validation passed in [run #50511867158](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511867158), including the corrected 2,883-row provenance inventory and browser acceptance.
- [ ] Rule 35 remains Partial: full privilege boundaries, every discretionary exception, costs, all third-party/cross-rule interactions, Gazette history and adversarial tests remain open.


## Rule 36 — inspections, examinations and expert testimony — 19 December 2026

- [x] Audited the existing Rule 36 models across the civil-sequence and rule-specific modules against subrules (1)–(10), including the 2023 amendments to medical-record disclosure and expert summaries.
- [x] Added explicit medical-expense treatment (immobility travel/attendant costs, actual lost remuneration subject to the ministerial witness scale, costs-in-cause rule), expert-calling exceptions (court leave or unanimous party consent), plan/photo non-admission consequences, and medical-record copy duties.
- [x] Preserved the existing 15-day medical examination notice, five-day objection/deemed agreement, 10-day medical-record and property-availability periods, two-month report period, five-day report notice, party-specific 30/60-day expert notices, 90/120-day expert summaries, 20-day joint minute and 60/10-day plan/photo route.
- [x] Updated ontology, Rule 36 semantic register, matrix, provenance and exact-count guard. Inventory: 2,891 declarations.
- [x] Lean compilation and unfinished-proof checks passed in [run #50511968509](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50511968509).
- [ ] Pages/provenance/browser validation is running in [run #50512040140](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512040140).
- [ ] Rule 36 remains Partial: full discretion, property prejudice/cost edge cases, expert exceptions, case-management interactions, Gazette chain and adversarial tests remain open.


## Rule 37A — judicial case management — 19 December 2026

- [x] Added 34 declarations for management designation, continuing party responsibility, registrar compliance-letter/referral powers, trial-readiness certification, discovery directions, conference notice and file preparation, minutes/timetables, issue statements, agenda, judicial engagement, decision options, record confidentiality, trial-judge use, judge separation and adverse-cost exposure.
- [x] Preserved discretionary powers: registrar compliance letters/referral, discovery directions, dispensing with appearance and conference outcomes are represented as available powers, not automatic commands.
- [x] Updated ontology, Rule 37A semantic register, M0 matrix, provenance and exact-count guard. Inventory: 2,925 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50512267263](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512267263).
- [x] Pages/provenance/browser validation passed in [run #50512356395](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512356395), including source consistency and browser acceptance.
- [ ] Rule 37A remains Partial: Division directive integration, complete procedural state transitions, all judicial directions/costs factors, source-history proof and adversarial tests remain open.


## Rule 37B — administrative archiving — 19 December 2026

- [x] Refined the archive-state predicate to reflect the rule's mandatory consequence: after the 24-month trigger and 30-day written notice, archiving is blocked while an extension application is pending or an extension has been granted; absent either protection, the file must be archived.
- [x] Preserved the separate judge-in-chambers extension route, required timetable and written trial-setdown application date, and referral to a Rule 37A case-management judge after extension.
- [x] Updated the ontology, Rule 37B semantic register and M0 matrix. No new declarations were added; inventory remains 2,925.
- [x] Lean compilation and unfinished-proof checks passed in [run #50512655786](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512655786). The model deliberately does not impose an amendment deadline absent express wording.
- [x] Pages/provenance/browser validation passed in [run #50512771928](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512771928).
- [ ] Rule 37B remains Partial pending integration with actual file state, all extension conditions/costs and adversarial state-transition tests.


## Rule 37 — pre-trial conference refinement — 19 December 2026

- [x] Added an explicit model of the Rule 37(11) power to amend a pre-trial direction made before commencement of trial, including the timing boundary.
- [x] Updated the Rule 37 semantic register, M0 matrix, ontology, provenance and exact-count guard. Inventory: 2,928 declarations.
- [x] Rule 37B Lean compilation passed in [run #50512447753](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512447753); the archive-state correction is also included in later successful Rule 37 builds.
- [ ] Pages/provenance/browser validation is being rerun after [run #50512613613](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512613613) found that the three Rule 37(11) declarations had been assigned to the wrong Lean module in the provenance file. They are now correctly recorded under `TrialAndRemedialModels.lean`.
- [ ] Rule 37 remains Partial pending full minute-content and Rule 37A/local-directive integration and adversarial tests.


## Rule 38 — procuring evidence for trial — 19 December 2026

- [x] Expanded the existing Rule 38 model to cover document and thing subpoenas, registrar-held production, inspection and return, privilege exceptions, commission applications and subpoenas, examination modes, admissibility objections, certified commission records and audiovisual evidence orders.
- [x] Corrected two conditions: affidavit evidence now requires sufficient reason as well as the cross-examination safeguard; document/thing return is tied to completion of inspection and copying rather than imposed prematurely.
- [x] Updated the ontology, Rule 38 semantic register, M0 matrix, declaration provenance and exact-count guard. Inventory: 2,948 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50512964623](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50512964623).
- [x] Pages/provenance/browser validation passed in [run #50513085948](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513085948), including source consistency and browser acceptance before the later Rule 38/38A provenance regrouping.
- [x] Pages/provenance/browser validation passed in [run #50513327787](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513327787), validating the corrected Rule 38/38A module grouping.
- [ ] Rule 38 remains Partial: commission terms, remedies/costs, privilege disputes, cross-rule dependencies and adversarial tests remain open.


## Rule 38 / Rule 38A provenance reconciliation — 19 December 2026

- [x] Separated the Rule 38 thing-production, commission and audiovisual declarations from the Rule 38A referee group. Fourteen existing declarations were reassigned to Rule 38; Rule 38A now correctly contains the five referee-specific declarations.
- [x] Added a dedicated Rule 38A ontology section distinguishing referee referral from Rule 38 commission evidence. No Lean declarations were added or removed; inventory remains 2,948.
- [ ] Pages/provenance/browser validation is still running for the Rule 38 and Rule 38A boundary correction.


## Rule 39 — trial procedure refinement — 19 December 2026

- [x] Audited the existing 36-declaration trial model against Rule 39(1)–(24).
- [x] Added explicit limits on the plaintiff's closing reply, the sequencing of non-plaintiff counterclaim defendants and third parties, and the full certification/filing/deemed-correctness path for shorthand/mechanical records and transcripts.
- [x] Updated the ontology, Rule 39 semantic register, M0 matrix, provenance and exact-count guard. Inventory: 2,954 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50513533908](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513533908), including the final transcript-order refinement.
- [ ] Final Pages/provenance/browser validation is queued in [run #50513982539](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513982539); it covers the final transcript-order refinement and the subsequent Rule 40 additions.
- [ ] Rule 39 remains Partial pending complete third-party order edge cases, all transcript remedies, statutory/local transfer conditions and adversarial tests.


### Rule 39 transcript sequence qualification — 19 December 2026

- [x] Refined the Rule 39 transcript application model: a party's written application through the registrar to a judge is not treated as though a transcription order already exists. The copy-on-payment entitlement follows where transcription is ordered.
- [x] No declaration-count change; inventory remains 2,954.


## Rule 40 — legal assistance to indigent persons — 19 December 2026

- [x] Expanded the existing threshold/affidavit model to cover continuation after changed circumstances and opponent notice, registrar referral, attorney means/merits inquiry, willing/able advocate nomination, replacement and roster rotation, signed gratuitous representation, indigent file headings, leave-controlled withdrawal/settlement, opponent challenge and sheriff-first costs distribution.
- [x] Updated the canonical ontology, Rule 40 semantic register, M0 matrix, provenance and exact-count guard. Inventory: 2,974 declarations across seven modules.
- [x] Lean compilation and unfinished-proof checks passed in [run #50513747388](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513747388).
- [ ] Pages/provenance/browser validation is queued in [run #50513982539](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50513982539).
- [ ] Rule 40 remains Partial pending full registrar workflow, judicial discretion, detailed costs and adversarial tests.


## Rule 41 — withdrawal, abandonment and settlement refinement — 19 December 2026

- [x] Re-audited the model against Rule 41(1)–(4) in the supplied consolidation (source lines 3660–3694).
- [x] Corrected the abandonment compliance predicate to require the stated legal effect: the abandoned part of the decision or judgment has no further effect.
- [x] Reconciled the two costs routes: costs consent in the withdrawal notice leads to taxation on the other party's request; absent consent, the other party has a permissive on-notice court application. The latter is not modelled as an automatic or mandatory order.
- [x] Kept settlement enforcement conditional on a written, signed and unperformed settlement and at least five days' notice to all interested parties.
- [x] Added Rule 41 concepts and relationships to the canonical ontology; updated the Rule semantic register and completion matrix.
- [ ] The precise court-order effect of costs consent, the interaction of settlement enforcement with prior withdrawal, and discontinuance/postponement edge cases still require additional predicates and tests. Rule 41 remains Partial.


## Rule 41A — mediation suspension expiry correction — 19 December 2026

- [x] Rechecked Rule 41A(7)(b) and (8)(a) against the 2025 current text (source lines 3787–3803).
- [x] Corrected a semantic defect: early conclusion of mediation now requires completion notice to the registrar and all other parties and models suspension expiry at actual completion; the separate no-early-completion route models deemed completion and expiry at 30 days.
- [x] Preserved the separate five-day notice requirement for a judicial extension and the joint completion-minute requirements.
- [x] Updated the Lean model, ontology, Rule semantic register, completion matrix and outstanding boundary.
- [ ] Rule 41A remains Partial pending mediator/party-role scope, full clause/source-image review, interaction with Rule 37A and adversarial deadline tests.

## Rule 42 — application and mero motu notice routes — 19 December 2026

- [x] Re-audited the three grounds in Rule 42(1): erroneous order/judgment in the absence of an affected party; ambiguity, patent error or omission with variation confined to that defect; and common mistake.
- [x] Corrected a semantic conflation in the prior model. Rule 42(2)'s notice duty attaches to an application by an affected party; it is no longer imposed as though a court-initiated *mero motu* step were a party application.
- [x] Modelled Rule 42(3) as a distinct mandatory court-satisfaction gate: all parties whose interests may be affected must have notice of the proposed order regardless of whether relief is initiated by a party or by the court.
- [x] Added a positive application-route witness, a separate universal proposed-order-notice theorem, and a mero motu route witness that demonstrates the Rule 42(2) application-notice condition is not imported into that route.
- [x] Reconciled the earlier shared Rule 42 model in `TrialAndRemedialModels.lean` to the same route-specific notice semantics and added the ambiguity/error/omission variation-limit condition, eliminating a conflicting duplicate abstraction.
- [x] Updated the canonical ontology, Rule 42 semantic register, M0 matrix, declaration provenance and exact-count guard. Inventory: 2,977 declarations across seven modules.
- [x] Lean formalisation and unfinished-proof guard passed in [run #50517152719](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517152719) against the Rule 42 code changes.
- [x] Corrected the Rule 42 public explanation in `index.html`: it now states all three Rule 42(1) grounds, the limited scope of ambiguity/error/omission correction, and the distinct Rule 42(2) application notice and Rule 42(3) proposed-order notice safeguards.
- [x] Reconciled all shifted declaration line references in both affected Lean modules (576 RuleSpecificModels references and 282 TrialAndRemedialModels references). The exact-count guard remains 2,977.
- [x] Pages legal-source consistency, public-guide coverage, static-asset checks and Chromium browser smoke tests passed in [run #50517488321](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517488321). The updated public site was deployed and the deployed-site Chromium verification passed in [deployment #50517385779](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517385779).
- [ ] Rule 42 remains Partial: source-image proof, complete amendment-chain verification, all remedial/exception interactions, and adversarial legal review remain open.

## Rule 43 — discretionary evidence, disposition and variation powers — 19 December 2026

- [x] Re-audited Rule 43(1)–(6) against the supplied consolidation, retaining spouse eligibility, four interim-relief categories, Form 17 sworn application, applicant service particulars, 10-day respondent reply, automatic bar, registrar summary-hearing referral and 10-day notice (subject to the default exception).
- [x] Corrected an overstatement: Rule 43(5) gives the court discretion whether to hear evidence it considers necessary and whether to dismiss the application or make an order it deems fit. Those are now represented as discretionary powers, not mandatory steps in every hearing.
- [x] Corrected Rule 43(6): a material change in either party's or a child's circumstances, or an inadequate costs contribution, is a ground for discretionary variation on the same procedure; it does not compel variation. Added a negative witness for absence of the stated trigger.
- [x] Updated the canonical ontology, Rule 43 semantic register, M0 matrix, declaration provenance and exact-count guard. Inventory: 2,979 declarations across seven modules.
- [x] Lean formalisation and unfinished-proof guard passed in [run #50517676534](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517676534).
- [ ] Pages/provenance/browser validation is running in [run #50517765910](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50517765910); do not close the site-validation item until it completes.
- [ ] Rule 43 remains Partial: the attorney-of-record service exception, exact registrar timing, detailed judicial discretion/remedy boundaries, complete amendment-chain and Gazette page-image proof, and independent practitioner review remain open.
## Rule 44 — divorce actions and annulment — 19 December 2026

**Milestone:** M3 — trial, remedies, appeal and review.  
**Source basis:** supplied 4 July 2025 consolidation, Rule 44(1)–(2), source transcription lines 3915–3927. The source annotation identifies substitutions by GN R.2164/1987 (GG 10958), GN R.2642/1987 (GG 11045) and GN R.781/2015 (GG 39148). These instrument identities and annotations are recorded as supplied-source evidence; the operative Gazette clauses, page images, commencement/supersession chain and any transitional effect have not been independently verified in this batch.

- [x] Retained the default rule that process claiming divorce or nullity must be served personally unless the court authorises another method.
- [x] Separated Rule 44(2) eligibility (an undefended divorce/nullity claim **and** postponement) from the consequence.
- [x] Corrected the consequence from an asserted actual continuation to permission for continuation before another court. The rule says proceedings *may* continue; the model no longer treats continuation as compulsory.
- [x] Added a negative eligibility theorem: a defended claim or a claim that has not been postponed does not satisfy the Rule 44(2) gateway.
- [x] Added an evidence-independence theorem: where the claim is eligible, permission remains available notwithstanding that evidence has already been given.
- [x] Updated the canonical ontology, semantic register, M0 matrix, source coverage index, Lean declaration provenance and exact-count guard. The seven-module inventory is now 2,983 declarations.
- [x] Lean build, unfinished-proof/axiom guard and full 19-job Lake build passed in [#50519223687](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50519223687). Pages JavaScript/index/navigation/guide/static-asset/legal-source checks and Chromium browser acceptance tests passed in [#50519246607](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50519246607). The Rule 44-specific unused-variable warning was removed; one unrelated pre-existing `hrefused` linter warning remains at RuleSpecificModels.lean:6772.
- [ ] Verify GN R.2164/1987, GN R.2642/1987 and GN R.781/2015 against primary Gazette pages; confirm exact amendment scope and effective/supersession history.
- [ ] Complete Rule 44 service exception and full divorce-action cross-rule procedure review; add broader negative/boundary cases and independent practitioner review.

**Model boundary:** lean/RuleSpecificModels.lean contains the integrated service/continuation model. The older MatrimonialProcessService in lean/TrialAndRemedialModels.lean is retained as a service-only legacy subset and is separately provenance-indexed. Neither model purports to encode all divorce procedure, substantive matrimonial law or every service exception.

### Rule 45 — GN R.5560/2024 reconciliation and semantic correction — 19 December 2026

**Source basis:** GN R.5560, GG 51627, published 22 November 2024; commencement 27 December 2024. Department of Justice official PDF: https://www.justice.gov.za/legislation/notices/2024/20241122-gg51627rg11767gon5560-RB-HighCourt.pdf. English Gazette pages 19–22 visually checked against the OCR/text layer. The official Rules Board notices index was checked through 19 December 2026; the later High Court notices found do not list Rule 45. This is a bounded index search, not an absolute proof that no other instrument exists.

- [x] Corrected the writ costs gate: costs may be omitted, taxed, agreed in writing in a fixed sum, or included as specified untaxed costs under the proviso; distribution of the latter is separately conditional on taxation or lodging the original allocated bill before sale.
- [x] Corrected Rule 45(3)(ii): notice depends on whether satisfaction was demanded personally, not whether the debtor was personally served. Added default/alternative sheriff location and the creditor's different-location instruction.
- [x] Added third-party claim/indemnity retention; Rule 45(5) premises retention under a valid Form 19 undertaking; Rule 45(6) custody/storage consequences.
- [x] Kept the 15-day Rule 45(7)(c) notice and 10-day Rule 45(11)(a)(ii) notice distinct. The 10-day notice is independent of competing writ lodgement; electronic simultaneous auctions carry the additional CPA-compliant sale-notice condition; certificate acceptance is conditional on presentation.
- [x] Added the debtor-interest attachment route under Rule 45(8)(b), a distinct lien procedure under (9), and inspection powers as separate from attachment completion.
- [x] Corrected garnishee routes so sheriff notification is mandatory after refusal/neglect, court execution is a discretionary power where the debt is not disputed or the garnishee does not appear, and admitted-part/no-admission dispute remedies are separately represented.
- [x] Added a perishable-route boundary theorem showing that the ordinary public-auction and CPA conditions are not imposed by the model on the distinct Rule 45(7)(b) route. The 15-day (7)(c) notice still remains in the predicate for both routes; the operational interaction with an immediate sale is expressly left for legal review.
- [x] Full seven-module Lean build and unfinished-proof/axiom guard passed in [#50526097324](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526097324) (19 Lake jobs). Pages JavaScript/index/navigation/guide/static-asset/legal-source checks, exact 3,005-declaration provenance check and Chromium desktop/mobile browser acceptance passed in [#50526177927](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526177927). The only Lean warning is the unrelated pre-existing unused `hrefused` binder at `RuleSpecificModels.lean:6772`.
- [x] Updated the public Rule 45 guide to explain the ordinary/perishable sale distinction, separate 15-day and 10-day sheriff notices, CPA notice condition for electronic simultaneous auctions, and unresolved perishable-sale timing tension. Pages source/browser checks passed in [#50526440923](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440923); deployment and deployed Chromium verification passed in [#50526440906](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50526440906).
- [ ] Rule 45 remains Partial: unchanged text, earlier amendment chain, Rule 46/58 integration, source-only interpretive boundaries, complete exception coverage and independent practitioner review remain open.

### Rule 46 — GN R.5560/2024 immovable-execution reconciliation — 19 December 2026

**Source basis:** GN R.5560, GG 51627, published 22 November 2024, effective 27 December 2024. English Gazette pages 22–23 were inspected for the Rule 46 amendments; pages 24–25 were inspected for substituted Form 21. The current consolidated text identifies GN R.3397, GG 48571, effective 19 June 2023, as the source of Rule 46(1)(b)'s title/erf/unit/exclusive-use identifiers. The official GN R.3397 PDF has been located, but the exact Rule 46(1)(b) page-image verification remains open.

- [x] Refined Rule 46(1)(b) writ content into title deed number, erf/sectional unit number and conditional exclusive-use-area identifier.
- [x] Corrected Rule 46(3)(b) service: owner/occupier remain on Rule 4 service; registrar may alternatively be served by registered prepaid post.
- [x] Replaced coarse Rule 46(5) preferent-sale gate with party-specific notices, rated-property/local-authority and sectional-title/body-corporate triggers, 10-day reserve/no-reserve process, proof to sheriff and separate impossibility/non-response exceptions.
- [x] Added Rule 46(7)(a) magistrate special-leave exception to 45-day sale period, forthwith notice to other sheriffs and CPA auction compliance; added sale-notice content/copies and publication-proof conditions under (7)(b)–(d).
- [x] Added Rule 46(8) Form21 submission, court-ordered conditions, staged deadlines, CPA/auction-law compliance, three-copy/inspection/other-sheriff circulation, debtor service and 10-day/24-hour modification route.
- [x] Added purchaser-loss written report and Rule 46(13)(b) transfer/registration powers.
- [x] Added boundary theorems: a sale earlier than 45 days requires magistrate special leave; auction route requires CPA compliance.
- [x] Updated Rule46/Rule46A provenance sections, ontology, semantic register, M0 matrix, source coverage and amendment impact map; inventory is now 3,008 declarations across seven modules.
- [x] Pages legal-consistency, exact 3,008-declaration provenance and Chromium desktop/mobile browser acceptance passed in [#50527699400](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699400); public Rule 46 guide deployment and deployed Chromium verification passed in [#50527699363](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50527699363).
- [ ] Verify GN R.3397/2023 Rule 46(1)(b) page images; complete Rule46A integration, unchanged subrules, preference arithmetic, purchaser remedies and independent practitioner review. Rule 46 remains Partial.
### Rule 47 — security for costs — 19 December 2026

- [x] Corrected Rule 47(1) demand notice to require a party entitled and desiring security, commencement, prompt delivery, grounds and amount.
- [x] Kept Rule 47(2) amount-only dispute as a final registrar determination.
- [x] Corrected Rule 47(3): contested liability or non-furnishing within 10 days creates an option to apply on notice for security and a stay; it does not automatically compel an application or stay.
- [x] Separated Rule 47(4)'s discretionary dismissal/strike/other-order power after security is not given within a reasonable time.
- [x] Separated court direction and party agreement from the registrar's default form/amount/manner role under (5).
- [x] Refined Rule 47(6) increase conditions: beneficiary-party application, notice to interested parties, registrar satisfaction that original security is insufficient, and finality of the registrar's decision.
- [x] Removed duplicate Rule 47A legal-aid fields/theorem from the Rule 47 structure; Rule 47A remains separately modelled.
- [x] Added a focused semantic reconciliation at docs/RULE47_SECURITY_FOR_COSTS_RECONCILIATION.md; split Rule47/Rule48 provenance groups and regenerated declaration line references. Inventory is 3,011 declarations across seven modules.
- [x] Full seven-module Lean build and unfinished-proof/axiom guard passed in [#50528151712](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528151712) (19 Lake jobs). The only warning remains the unrelated unused hrefused binder in RuleSpecificModels.
- [x] Pages legal-consistency, exact 3,011-declaration provenance and Chromium desktop/mobile browser acceptance passed in [#50528588044](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50528588044).
- [ ] Resolve reasonable-time and entitlement interpretation from the permitted Rule text only, costs, historical amendment chain, exceptions and independent practitioner review. Rule 47 remains Partial.


### Rule 48 — review of taxation — 19 December 2026

- [x] Refined the review notice: each item/part must be identified; the notice alleges prior objection or mero motu disallowance; taxation grounds are stated without argument; any challenged factual finding and its challenge ground are separately stated without argument.
- [x] Corrected the stated-case requirements: taxing master supplies it within 20 days and records any finding of fact; the R100 bar is measured by the aggregate amount sought to be reversed, subject to taxing-master consent for a smaller amount.
- [x] Corrected Rule 48(5) optionality: parties may, but need not, submit written submissions within 15 days; the 20-day taxing-master report duty follows receipt of submissions; further submissions within 10 days are optional, with forthwith referral when elected. Added a negative boundary theorem proving that a no-submission path does not force a report.
- [x] Added the four distinct judicial powers under (6)(a), and the further-information route under (6)(b), including circulation to parties, optional 10-day submissions and forthwith return to the judge.
- [x] Separated the judge/court's discretionary costs order from its power to fix review costs as a sum.
- [x] Made delivery of the review notice to the taxing master, stated-case supply to each party, and report supply to each party explicit.
- [x] Added `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md`; refreshed Rule48 provenance and exact declaration inventory to 3,017 across seven modules.
- [x] Inspected the GN R.849/2000 Gazette substitution pages; recorded the 25 September 2000 commencement, R100 threshold and earlier amendment references. Earlier case-law review leads were subsequently quarantined under the strict source boundary and are not used as evidence.
- [x] Seven-module Lean build and unfinished-proof guard passed in [#50531817075](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50531817075) (19 Lake jobs). Pages legal-source consistency, exact 3,017-declaration provenance and Chromium desktop/mobile acceptance passed in [#50532041138](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50532041138).
- [ ] Remaining: primary Gazette page-image audit of the 1966/1967/1987 amendments and transitional/version effects of the 2000 substitution; Rule 70 interaction; reviewable-error and costs questions not settled by the permitted source text; deadline exceptions; adversarial negative/boundary tests and independent practitioner review. Rule 48 remains Partial.

- [x] Corrected a substantive Rule 49 semantic defect in `Rule49CurrentOmissionAndSpecialCaseCompliant`: the court's discretionary power to require the whole record was incorrectly encoded as a mandatory compliance condition. The predicate now preserves the power without forcing its exercise. Source commit `4f380d0e9f7ce0364131d28f3f05c3cd77c18b9a`; no declaration-count change.

- [x] Corrected Rule 49(6)(a)(ii): the respondent's 10-day post-default set-down application is an option, not a mandatory step. The integrated predicate now constrains the option only if exercised; lapse remains tied to neither party applying. Source commit `8e9c02a921b53d711efb7545e09066e594fd3c87`.

- [x] Strengthened Rule 49(7)(a)–(8) record predicates: the integrated current model now requires simultaneous record delivery with set-down, service on all other parties, clearly typed record, double spacing, consecutive pagination and every-tenth-line numbering. No new declarations; provenance remains 3,017. Source commit `1b0dcd4c8308b4c399f87349e3d589a195159962`.

- [x] Completed an explicit declaration-to-clause crosswalk for Rule 49(1)–(18), including the 2026 deleted provisions and the separate 2015 repeal marker. Recorded exact existing model names, coverage disposition and remaining primary-source, coherence, adversarial-test, source-only interpretation and public-guide gaps in `docs/RULE49_CIVIL_APPEALS_RECONCILIATION.md`.

- [x] Seven-module Lean build and unfinished-proof/axiom guard passed after duplicate removal and Rule 49 predicate corrections in runs [#50535064712](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535064712), [#50535181711](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535181711), [#50535227986](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535227986) and [#50535283324](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535283324). These runs validate successive corrected Lean states; the latest record-model state compiled in #50535283324.
- [x] Investigated Pages check [#50535326502](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535326502): JavaScript, index, navigation, accessibility, public guide and static asset checks passed; provenance check found stale source line references caused by the new Rule 49 fields/predicate layout. Restored the original line offsets without changing declaration inventory or model semantics; rerun Pages provenance/browser validation remains pending.

- [x] Expanded the public appeal/review situation finder with a version-aware Rule 49 overview covering leave/reasons, full-court notice, cross-appeal, set-down/lapse, record/e-Justice, heads and the post-3 July 2026 good-cause security route; added the explicit day-counting caution. Updated `WEBSITE.md`. Source commit `4ce17ae91073e22881fe852d3f42b9038ba77d53`.

- [x] Corrected the failed grouped-field attempt in Rule 49 record structures. Lean rejected the attempted syntax; replaced it with explicit composite field names while retaining separate detailed delivery-with-set-down and service-on-all-parties conditions. No declaration-count change. Source commit `8c2c44d16fec865bada8daafe54b17d4e1234eef`; validation pending.
- [x] Pages site checks passed in [#50535565535](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535565535), including legal-source/provenance consistency and Chromium desktop/mobile acceptance. Deployment run [#50535565577](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535565577) succeeded on retry through the Pages deployment step; deployed Chromium verification also passed on retry.

- [x] Rule 49 appeal orientation is deployed to GitHub Pages; deployment run #50535565577 passed the deployment action and deployed Chromium verification on retry. Site checks #50535565535 passed the full source/provenance and local browser suite.

- [x] Final corrected Rule 49 record-model source passed the seven-module Lean build and unfinished-proof/axiom guard in [#50535767933](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535767933) (run #729); only the unrelated existing `hrefused` warning remains.
- [x] Pages legal-source/provenance and Chromium desktop/mobile checks passed in [#50535565535](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535565535) and again in [#50535781782](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535781782). Public appeal-guide deployment and deployed Chromium verification passed on retry in [#50535565577](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50535565577), attempt 2.

- [x] Corrected Rule 49(13) security semantics: an application on good cause is discretionary, does not compel an order, and only an order triggers registrar amount-setting. Added two executable negative witnesses; corrected inaccurate security-model names in the crosswalk.
- [x] Audited Rule 1 deadline definition: periods expressed in days under the Uniform Rules are computed in court days unless context indicates otherwise. Corrected the public appeal situation-finder and documented Rule 27's separate general extension/condonation route. Rule 49 model comments now explicitly mark its day fields as court-day periods and disclaim calendar arithmetic.
- [x] Inspected official GN R.7532/2026 Gazette page image p. 262; primary-source visual confirmation of Rule 49(13) amendment and 3 July 2026 commencement recorded in the reconciliation.
- [ ] Obtain and inspect the actual GN R.2642/1987 Gazette pages affecting Rule 49(2) and any relevant later amendment chain; the citation in later Gazette definitions is not a substitute for the original source.

- [x] Corrected Rule 49 security semantics and added executable counterexamples: applications may be refused and security is not automatic. Lean build passed in [#50536764376](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50536764376) (run #735) after namespace correction; the final additional set-down witnesses are in the next build run.
- [x] Added positive/negative Rule 49(6) set-down witnesses for optional respondent action and lapse/wasted-cost rights; no new declarations, provenance remains 3,017.
- [x] Verified the court-day rule against the primary GN R.1343/2019 Gazette text (GG 42773, p. 31, effective 22 November 2019): periods expressed in days under the Rules are computed in court days unless context indicates otherwise. Also verified Rule 1's definition of delivery as service on all parties plus filing the original with the registrar; GN R.6975/2025 adds the e-Justice/conventional alternatives.
- [x] Corrected the website appeal guide's deadline statement and documented Rule 27's general extension/abridgment/condonation power alongside Rule 49-specific routes.
- [x] Recovered and reconciled the extracted English text of GN R.2642/1987, GG 11045, item 34, pp. 27–28, against Rule 49(1)(b)–(c), (2), (4), (6)(a), (7)(c), (15) and (18). Gazette scan: `https://www.lac.org.na/laws/GGsa/rsagg11045.pdf` (Sabinet reproduction under Government Printer authority). PDF screenshot access was refused by the host, so visual page-image inspection remains open.

- [x] Refined `Rule49AppealRecord2026` to name explicitly the Rule 1 requirement that the original appeal record be filed with the registrar at the same time as the set-down application, while copies are served on all other parties. No new declaration; declaration count and provenance line offsets unchanged.

- [x] Recovered primary Gazette scan text for GN R.2642/1987 (GG 11045, 27 November 1987) and reconciled Rule 49 amendment item 34: Rule 49(1)(b)–(c), (2), (4), (6)(a), (7)(c), (15) and (18). Source scan and detailed amendment map are recorded in `docs/RULE49_CIVIL_APPEALS_RECONCILIATION.md`; screenshot inspection remains blocked by the host's inaccessible PDF image endpoint.

- [x] Added executable Rule 49(4), (7)(a) and (15) boundary witnesses: appeal/cross-appeal notice particulars; e-Justice versus conventional appeal-record copy requirements; and conditional additional heads copies. Includes positive and negative cases; no new declarations, provenance remains 3,017. Lean validation passed in [#50537341289](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50537341289) (run #742).

- [x] Final expanded Rule 49 Lean build passed in [#50537341289](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50537341289) (run #742), including all security, set-down, notice-content, e-Justice record-copy and conditional heads-copy witnesses. No `sorry`/unfinished proof placeholders; declaration inventory remains 3,017.
- [x] Latest Pages checks passed in [#50537365797](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50537365797) (run #1049): source/provenance consistency, JavaScript/index/navigation/accessibility checks, procedural guide coverage and Chromium browser acceptance all green.
- [x] Corrected Rule 49 court-day guidance is deployed; GitHub Pages deployment [run #36](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50536511517) succeeded on source commit `b31e17e09279f04be83faa065809506540f33b10`.


- [x] Tightened Rule 49(10) formal semantics: a special-case submission now requires that the appeal turn exclusively on a point of law, that the parties agree, and that only the record portions necessary for proper decision are delivered. Corrected the former implication that a legal point plus agreement compels the parties to elect the special-case route. Added positive and negative executable witnesses for the valid route and each missing prerequisite.
- [x] Added Rule 49(9) positive/negative witnesses for immaterial/no-bearing omissions, a signed agreement identifying omissions included in the appeal record, and the court's continuing power to require the whole record. These are Lean example witnesses; declaration inventory remains 3,017.
- [x] Latest Pages/browser validation runs [#50537588136](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50537588136) and [#50537631356](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50537631356) completed successfully, including the final Rule 49 documentation/source state before this new formal-model correction. Lean validation for the new special-case semantics and witnesses is pending.


- [x] Audited Rule 49(1)(b) against GN R.6975/2025: the post-judgment leave application must itself state its grounds; the 15-day period runs from the order unless reasons/full reasons are delivered later, in which case it runs from that later date. Corrected the model so the later-reasons route displaces, rather than merely supplements, the order-date route.
- [x] Integrated Rule 49(1)(c) with Rule 27(3): where the court declares reasons will be furnished on application, the request is due within 10 days; a late request is not silently accepted but requires Rule 27 condonation. Added positive/negative Lean witnesses for late reasons after condonation, missing grounds, the wrong 15-day trigger, and an uncondoned late reasons request.
- [x] Historical case-law citation for the Rule 49(1)(c)/Rule 27(3) interaction quarantined and removed from the Rule 49 reconciliation. The modelled cross-Rule reading must be justified solely from the supplied Rule 49/Rule 27 text and directly documented source materials; otherwise it remains unresolved.

- [x] Strengthened the late Rule 49(1)(c) request path so the embedded Rule 27 relief is not a bare Boolean: it must satisfy the existing Rule 27 model's application-on-notice, good-cause and court-grant conditions. The cross-rule witness now proves that a late request fails without all three. The corrected Rule 49 leave/reasons model and all five new boundary witnesses passed the seven-module Lean build and unfinished-proof guard in [run #749](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50538835157). The declaration inventory remains 3,017.


- [x] Historical practitioner case-law citation concerning Rule 49(9) quarantined and removed from the Rule 49 reconciliation. No case-derived proposition or costs consequence is used in the formalisation.

- [x] Further tightened Rule 49(1)(a)–(b): if leave is requested at the time of judgment/order, its grounds must be stated then; otherwise the later application must state its grounds and meet the correct 15-day trigger. Added a negative witness for an at-judgment request without grounds. This final refinement is in commit `4481d835ca9260f4c557418452ee436b19efb042`; its namespace correction is in `57972bf5b90b19272f564b793ae4fc7dfcda463`, and the corrected source and all Rule 49 witnesses passed the seven-module Lean build and unfinished-proof guard in [#751](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50539121933), so this last refinement is not yet marked validated.


### 29 December 2026 — Rule 1B(17) sheriff exception regression

A further review of the already-recorded GN R.6975/2025 Rule 1B(17) source note exposed a residual defect in the service predicate: the non-registered-user branch required conventional service and simultaneous proof even where service was effected by the sheriff. The Rule expressly excludes sheriff service from that conventional-method/proof condition.

- Split the combined `sheriffServiceOrCourtOrderedMethod` flag into distinct `sheriffService` and `serviceMethodOrderedByCourt` facts.
- Registered-user service through the system is required only where both parties are registered and service is neither by sheriff nor by a court-ordered method.
- For a matter involving an unregistered party, conventional service and simultaneous filing of proof are required only where service is not by the sheriff. The court-ordered-method exception is not incorrectly imported into this separate paragraph (b) route.
- Added four executable regression examples: unregistered-party sheriff service without conventional proof; non-sheriff conventional service with simultaneous proof; rejection of non-sheriff service without simultaneous proof; and the registered-user court-ordered-method exception.
- No new named Lean declarations were added; the declaration inventory remains 3,017. Provenance line offsets after the changed structure move by one line only, within the current guard's tolerance.
- Controlling source pointer: the Rule 1B(17) service-channel fidelity note in `docs/CURRENT_RULE_SOURCE_BASELINE.md`, recording GN R.6975/2025, GG 53897, pp. 26–27. No authority outside the repository's Uniform Rules source documentation was introduced.
- Lean and Pages validation for commit `c56063d7bb7fb50a8d517e97814cf81464c01f6d` is pending.


- [x] First Lean run on the Rule 1B sheriff-exception patch exposed a fixture-construction omission: the four new service examples had not populated the five unrelated rejection-state fields in the shared record. Added explicit `False` values for those fields; no legal predicate was weakened and no declaration count changed. Corrected Lean validation is running against `e3990257e5294434dd097061a3946c867f1bf379`.


### 29 December 2026 — Rule 4A and Rule 54 boundary regressions

- Rule 4A: added executable examples confirming that the model permits selection of more than one service channel, requires the address corresponding to each selected method, and rejects an empty method list. The predicates remain anchored to the existing GN R.6975/2025 source record; no new source was introduced.
- Rule 54: added executable examples confirming that, absent court authorisation, audiovisual coordinator-contact/link/proof duties are not activated, and that authorisation with a missing coordinator contact fails the subpoena-validity predicate. This directly guards the court-authorisation trigger against accidental substitution by a link-sent condition. The controlling source is the already-recorded GN R.7531/2026 replacement in `docs/CURRENT_RULE_SOURCE_BASELINE.md`, pp. 238–241; the Form 16B discrepancy remains separately documented and unaltered.
- No named Lean declarations were added; declaration inventory remains 3,017. Lean build for `ed49d4e534d53bff94340bab2edde79e122631b3` is pending.


- [x] The corrected Rule 1B service-channel model and all four sheriff/conventional/court-ordered regression examples passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52414240705](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414240705) on commit `e3990257e5294434dd097061a3946c867f1bf379`. This validation applies to that exact Rule 1B state; the later Rule 4A/Rule 54 test extension is being validated separately.


- [x] Rule 4A's multiple-channel/address-boundary examples and Rule 54's court-authorisation audiovisual examples passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52414335935](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414335935) on commit `ed49d4e534d53bff94340bab2edde79e122631b3`. The inventory remains 3,017 named declarations; no provenance declarations were added.


### 29 December 2026 — Rule 1B registration-state consistency

The Rule 1B(17) service predicate now also enforces that the two registration-state facts are mutually exclusive and exhaustive: both parties registered if and only if neither party is unregistered. This prevents contradictory or unclassified input states from bypassing both service-channel routes or activating both at once. Added a negative Lean witness for contradictory registration flags. The source is the existing Rule 1B(17)(a)–(b) text recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; no external authority was added. Code commit `0c7317581062a5c02c0e2bb02f6dc4e8990a0cdc`; Lean validation pending.


- [x] The Rule 1B registration-state equivalence invariant and contradictory-state negative witness passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52414599307](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52414599307), commit `0c7317581062a5c02c0e2bb02f6dc4e8990a0cdc`.
- [x] Pages validation exposed stale RuleSpecificModels provenance line references after the two-line Rule 1B refinement. Regenerated the affected module's declaration line references (374 rows) in commit `6df0547e1a90eaf4f05f08cea43781df279c7518`; the declaration inventory remains 3,017. The provenance/site check is rerunning against the refreshed ledger.


### 29 December 2026 — Rule 54 indictment actor and costs-timing correction

A source-to-model comparison of GN R.7531/2026, GG 54757, p. 239, exposed a conflation in the indictment process model. Rule 54(1) governs who sues out the writ; Rules 54(3)–(4) separately permit the DPP, another prosecutor or that prosecutor's legal representative to endorse the trial notice and deliver the process to the sheriff. The former single `issuer` field incorrectly restricted the latter roles to the writ-issuer branch. The model now separates `writIssuer`, `trialNoticeIssuer` and `sheriffDeliveryIssuer`.

The same comparison identified that Rule 54(4) requires private-prosecution costs and charges to be handed to the sheriff **at the same time** as delivery. The field now encodes that temporal relationship (`privateProsecutionServiceCostsPaidToSheriffAtDelivery`), with a negative witness proving that payment not made at delivery fails. Two positive examples demonstrate independent notice/delivery actors for DPP and private-prosecution writ routes.

The primary source is the already-listed GN R.7531/2026 source record in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; no external authority was added. One new Lean inductive records the permitted Rule 54(3)–(4) actor class. The current declaration inventory is 3,030 across seven modules. Lean and provenance validation are pending.


### 29 December 2026 — Rule 1B(4)/(7) oversized-document correction

The clause-level source review found that the older `Rule1BPDFDocumentCompliant` predicate required every uploaded PDF to fit the maximum system file size. That incorrectly rejected the express Rule 1B(7) route for documents larger than the maximum, which may be submitted in separate segments if each segment complies with the system size restriction. The predicate now distinguishes an in-limit original from an oversized original and accepts the latter only when it is divided into compliant segments and every segment is within the limit. Added positive and negative regression examples, including rejection of contradictory size-state facts. The separate Rule 1B(7) source and image-quality predicates remain in place. Source: GN R.6975/2025, GG 53897, pp. 24–26, already recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`. No new authority or named Lean declaration was added; declaration inventory remains 3,018. Code commit `98eeb2da5fee7a6c74ebeb841a6723b31ec7accb`; provenance line references refreshed in `72cf62e509690d4a390c4e33052f3ec3c355d14e`. Lean and Pages validation pending.


- [x] Rule 54's separate writ/notice/delivery actors and same-time private-prosecution cost payment passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415086624](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415086624), commit `48bec576abc2b9be390124d9beeaed161aac275b`. The provenance script and inventory now expect 3,018 named declarations, including the new `Rule54NoticeAndDeliveryActor2026` inductive. Pages source/provenance/browser validation passed on [run #52415045633](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415045633), commit `449202fbd23fcb936b617b46f5693f87f1d3dd46`.


### 29 December 2026 — Rule 1B(13) receipt-model consolidation

The audit found a weaker duplicate of the filing/deemed-delivery notification rule embedded in the Rule 1B time/outage structure. It only stated that if a notification was generated, filing was deemed at notification; it did not encode the operative event-triggered rule. Removed those duplicate fields and made the scope explicit: the time/outage model covers subrules (11)–(12), while `EJusticeFilingReceipt` is the sole subrule (13) model. Added three regressions: a completed delivery/filing requires system notification and deemed effect; an event without notification is invalid; and no notification duty arises where no delivery/filing event occurred. Source: GN R.6975/2025, GG 53897, p. 27, already recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`. No named declarations added; inventory remains 3,018. Code commit `7aceb035f6cfd2ae1b3fab251ee769731e4c8b1c`; provenance refreshed in `ef8e7c42656f4ffd040f17474c38605da1245e1b`. Lean and Pages validation pending.


- [x] Rule 1B(4)/(7) oversized-PDF segmentation now passes the seven-module Lean build and unfinished-proof/axiom guard in [run #52415303431](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415303431), commit `98eeb2da5fee7a6c74ebeb841a6723b31ec7accb`. The provenance/source consistency check passed after refreshing the affected line references in [run #52415323178](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415323178), commit `72cf62e509690d4a390c4e33052f3ec3c355d14e`; the source baseline update also passed in [run #52415344556](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415344556), commit `728b2dd8b5d1efd58007ee4820afed9e31705617`.


### 29 December 2026 — Rule 1B(9)(b) exhibit-retention scope

The Rule 1B(9)(b) predicate previously required every electronically maintainable exhibit to be retained in the electronic court record, even if it had not been tendered at a trial or hearing. The Gazette's trigger is conjunctive: the exhibit must be tendered at a trial/hearing and be capable of electronic maintenance. Added an explicit `exhibitsTenderedAtTrialOrHearing` fact and conditioned electronic retention on both elements. Added positive, negative and non-trigger regression examples. Source: GN R.6975/2025, GG 53897, p. 27, already included in the source baseline. No named declarations added; inventory remains 3,018. Code commit `1e97e3a49e756ef53a10347a9d99843ce972a8f0`; provenance refreshed in `3be41ab309e5395177714a539b213a33aa4c4178`. Validation pending.


- [x] Rule 1B(13) receipt-model consolidation passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415465229](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415465229), commit `7aceb035f6cfd2ae1b3fab251ee769731e4c8b1c`. The Pages source/provenance check passed after the receipt cleanup in [run #52415483983](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415483983), commit `ef8e7c42656f4ffd040f17474c38605da1245e1b`; source-baseline/register/matrix updates also passed in [runs #52415505376](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415505376), [#52415509781](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415509781) and [#52415516549](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415516549).


- [x] Rule 1B(9)(b) exhibit-retention scope passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415621416](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415621416), commit `1e97e3a49e756ef53a10347a9d99843ce972a8f0`. The Rule 1B source/register consistency check passed in [run #52415672525](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415672525), commit `128f0212e7fdb963373bd89b1097e59a73113b3f`; remaining matrix/boundary browser checks are queued or running.


### 29 December 2026 — Rule 54 Form 16B contact/proof boundary tests

Added two further negative regressions against GN R.7531/2026: a subpoena cannot satisfy Rule 54 merely by substantially corresponding with Form 16B if it omits the DPP name/contact particulars expressly required by Rule 54(8)(d)(v); and where the court authorises audiovisual testimony, the subpoena is not valid if proof of the link and any response is omitted. These tests preserve the documented Rule-to-Form discrepancy rather than silently changing the promulgated form. The working transcription in `forms/FORM_16B_CRIMINAL_SUBPOENA.md` remains unchanged. No named declarations added; inventory remains 3,018. Code commit `1b0d87e4e6a358438503c2195fdbe2f0ba9d406c`; Lean validation pending.


### 29 December 2026 — Form 16B transcription/source distinction audit

The official GN R.7531/2026 Form 16B was rechecked against the Rule 54 replacement. The working Markdown transcription remains unchanged, but its accompanying discrepancy note now expressly distinguishes editorial aids from printed Gazette content and records four further source tensions: (1) the form's audiovisual paragraph is phrased as though the court has authorised remote testimony, while Rule 54(8)(d)(iv)–(e) makes the related contact/link/proof duties conditional; (2) the form's front-side affixing option omits the Rule's closed-premises qualifier; (3) the return-of-service section records prior unsuccessful attempts although Rule 54(6)(b) does not expressly make a prior attempt a precondition; and (4) agreed e-mail/cellphone copy transmission is a supplemental return entry, not a replacement for the Rule's enumerated service methods. No fields were added to the transcription to cure the DPP/coordinator contact gap. Source: GN R.7531/2026, GG 54757, pp. 243–246, already in the source documentation. Documentation commit `82c8a9a6c8332eace2ca8c7874c6b3adf1af8746`; Lean validation of the preceding Rule 54 contact/proof regressions is pending.


### 29 December 2026 — Rule 1B(7) standalone segment-size invariant

A second, separate Rule 1B(7) predicate (`Rule1BSegmentationCompliant`) still required only that an oversized document be divided, without requiring each segment to meet the maximum size. Tightened it to require both division and per-segment compliance, and added positive, negative and non-trigger examples. This removes the weaker parallel route left after the PDF-upload predicate correction. Source: GN R.6975/2025, GG 53897, p. 26, already in the source baseline. No named declarations added; inventory remains 3,018. Code commit `ce5e8ccb8ef651a5aaea65a58b330bfe7d1ab87c`; provenance refreshed in `bbbddd6d578c525ec2d4fc143b8fe482fdccf330`. Validation pending.


- [x] Rule 54's Form 16B boundary regressions passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52415845066](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415845066), commit `1b0d87e4e6a358438503c2195fdbe2f0ba9d406c`. The expanded Form 16B source/transcription note passed the Pages check in [run #52415918209](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415918209), commit `82c8a9a6c8332eace2ca8c7874c6b3adf1af8746`; source/register consistency also passed in [run #52415954913](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52415954913).


### 29 December 2026 — Rule 1B(6)(a)–(d) hard-copy duty separation

The prior `hardCopyRequiredOrFiled` trigger conflated distinct obligations. Rule 1B(6)(a) applies where a party is required to file a hard copy and requires scan/conversion/upload. Subrules (b)–(c) apply to a party who files a hard copy through e-Justice and require custody, production if ordered, availability to the court for the matter's duration and retention until finalisation. Subrule (d) requires the uploaded hard copy to form part of the court file but does not require the court itself to maintain or retain the physical copy. The model now has separate `hardCopyRequiredToBeFiled` and `hardCopyFiledThroughEJustice` triggers, and explicitly records court-file inclusion and the absence of a court-retention duty. Four regressions cover required upload, failure to upload, failure of party custody, and failure of court-file inclusion. Source: GN R.6975/2025, GG 53897, pp. 25–26, already in the source baseline. No named declarations added; inventory remains 3,018. Code commit `d33c760d462f75c6d5bf3c8a93ebf4e08b7851fe`; provenance refreshed in `e75299ff33cdb79141775f155a404cb9aac88fd3`. Validation pending.


- [x] Rule 1B(7)'s standalone per-segment size invariant passed Lean and unfinished-proof checks in [run #52416015522](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416015522), commit `ce5e8ccb8ef651a5aaea65a58b330bfe7d1ab87c`. The provenance/source consistency check passed in [run #52416032362](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416032362), and the source baseline, semantic register, matrix and boundary checks passed in [runs #52416050524](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416050524), [#52416057099](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416057099), [#52416063559](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416063559) and [#52416077191](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416077191).


- [x] A further hard-copy consistency invariant now requires the scanned/uploaded fact to agree with the e-Justice filing fact, and requires filing/upload when the hard copy is required. A negative regression rejects contradictory upload/file state. No named declarations added; inventory remains 3,018. Code commit `ea655d12606d082734181cf06f06bb32ee107e42`; provenance refreshed in `12d83456d765068356152c0a1d69b790f4eae527`. Validation pending.


- [x] The Rule 1B(6)(a)–(d) hard-copy trigger separation passed Lean and unfinished-proof checks in [run #52416196611](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416196611), commit `d33c760d462f75c6d5bf3c8a93ebf4e08b7851fe`. The provenance, source baseline and semantic-register checks passed in [runs #52416214980](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416214980), [#52416238809](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416238809) and [#52416245680](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416245680). The subsequent hard-copy state-equivalence invariant is being validated separately.


### 29 December 2026 — Rule 1B(12) trigger and (15) permission semantics

The outage predicate now triggers only where a technical problem prevents uploading or delivery, matching subrule (12)'s express threshold; a non-blocking technical issue does not activate conventional fallback. The adjudication predicate for subrule (15) has been corrected from an apparent mandatory route choice to a permission model: system adjudication is permitted for a system-issued matter unless the court directs otherwise, and the court's direction is not restricted to a conventional-method order. Added boundary examples for non-blocking technical problems, the default permission, the court-direction exception and contradictory permission state. Source: GN R.6975/2025, GG 53897, pp. 26–27, already in the source baseline. No named declarations added; inventory remains 3,018. Code commit `953af678fd35fd6c286d2afc805bf9b3edf8cf0c`; validation pending.


- [x] Rule 1B(6) hard-copy state consistency passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52416353950](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416353950), commit `ea655d12606d082734181cf06f06bb32ee107e42`. The refreshed provenance, source baseline, semantic register, matrix and boundary checks passed in [runs #52416373913](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416373913), [#52416392038](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416392038), [#52416396897](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416396897) and [#52416411392](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416411392).


- [x] Rule 1B(12)'s blocking-failure trigger passed Lean and unfinished-proof checks in [run #52416519357](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416519357), commit `de90f53658e3fc22fdbfc3dfaa6104f66001fdba`. The source baseline and semantic-register checks passed in [runs #52416601441](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416601441) and [#52416606681](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416606681). Rule 1B(15)'s permission-modality model is validating separately.


- [x] Rule 1B(15)'s permission-modality predicate passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52416577488](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416577488), commit `953af678fd35fd6c286d2afc805bf9b3edf8cf0c`. The source baseline, semantic register, matrix and boundary checks passed in [runs #52416601441](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416601441), [#52416606681](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416606681), [#52416614661](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416614661) and [#52416626257](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52416626257).


### 29 December 2026 — Rule 37A(7)(a)(ii) conference-mode notice

The Rule 37A conference notice predicate omitted the amended requirement that the registrar's notice state whether the conference is to be held using the conventional method or the e-Justice system. Added optional typed `conferenceMethod : Option Rule37AConferenceMethod2026` to `Rule37AConferenceNotice` and made it mandatory whenever the notice is required. Added positive and negative regression examples. The case-management judge's separate discretion under subrule (9)(b)(i) remains optional and is not made a universal requirement. Source: GN R.6975/2025, GG 53897, p. 29, already included in the source baseline. No named declarations added; inventory remains 3,018. Code commit `42440100f43b8f6ed00da71986becfdc62122063`; provenance refreshed in `200bd670b2c851954fcc5f8acfe590936d42dc18`. Validation pending.


- [x] The Rule 37A notice mode is represented as an optional typed `Rule37AConferenceMethod2026` value (rather than a bare boolean), so the notice must specify one of the two Gazette modes. Additional regressions confirm that both conventional and e-Justice conferences are valid with or without an exercised appearance dispensation, while failure to determine a method is invalid. Code commit `929a1749754430cc6628bd699e36d526b68e9b5e`; Lean validation pending.


### 29 December 2026 — Rule 37A(9)(b) statement-consideration precondition

The amended Rule 37A(9)(b) authorises the case-management judge to dispense with appearance only upon considering the statement of issues referred to in paragraph (a). The 2026 conference model previously recorded whether appearance had been dispensed with but did not encode that express precondition. Added `completeStatementOfIssuesConsidered` and made it a condition only when the judge exercises the dispensation power. The judge remains free not to dispense; the statement-consideration field is not required merely because the power exists. Added a negative regression for dispensation without consideration. Source: GN R.6975/2025, GG 53897, p. 29, already in the source baseline. No named declarations added; inventory remains 3,018. Code commit `84275f0a9ff8142f4981aa6b3644019ccf11a3a7`; provenance refreshed in `d1923ebc53f8791342dde9213a4e86f8d30fe163`. Validation pending.


- [x] The first Rule 37A notice-test build exposed incomplete fixtures: the test notices omitted the mandatory pre-trial meeting and the associated two-day file/minute steps under the existing Rule 37A(7)(c)–(d) model. The fixtures were corrected to include those requirements; the missing-mode negative remains the only failure condition. The corrected notice build passed in [run #52417201760](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417201760), commit `abed4280ccbde97a878760eee0eb7f485798006f`.
- [x] The typed optional conference-mode value passed Lean in [run #52417260858](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417260858), commit `7685e4178c205032884be4223b9e07145e8e5df3`. The conventional/e-Justice and optional-dispensation regressions passed in [run #52417319898](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52417319898), commit `929a1749754430cc6628bd699e36d526b68e9b5e`. The additional statement-consideration precondition is pending in run #52417500630.


### 29 December 2026 — Rule 37B extension validity and archive hold

The Rule 37B archive model previously allowed any asserted pending extension application or granted extension to block archiving, without requiring that the application or order satisfy the Rule 37B conditions. Added `pendingApplicationMeetsRule37B2` and `grantedOrderMeetsRule37B3To5`; pending/granted states now suspend archive only when supported by a compliant application/order. Added a mutual-exclusion invariant for pending and granted states, and six regressions covering valid/invalid pending applications, valid/invalid orders, the ordinary archive path and contradictory pending/granted state. The 24-month trigger remains measured from summons issue; the 30-day written notice remains required. The hold during a pending application is explicitly documented as an operational reading of subrule (1)'s “subject to subrule (2)” wording, not as an express standalone sentence. Source: `Uniform-Rules-of-Court.md`, Rule 37B(1)–(5), already in the source documentation. No named declarations added; inventory remains 3,018. Code commit `8887bebe73ce4a008491151e314da138f6f34193`; provenance refreshed in `974b1f5c0ade48a01a146aae6364b610ca10a1fd`. Validation pending.


### 29 December 2026 — Rule 37B extension applicant and judge-in-chambers conditions

The extension-application predicate did not explicitly require the applicant to be a party to the case, although Rule 37B(2) grants the route only to a party who has received the archive notice and has taken none of the steps referred to in subrule (1). Added `applicantIsPartyToCase` and require it alongside notice receipt, the no-steps condition and the extension request. The extension-order predicate now also requires the granting judge to act in chambers, while preserving the optional nature of a costs order. Added positive and negative application examples and valid/invalid order examples. Source: `Uniform-Rules-of-Court.md`, Rule 37B(2)–(5), already in the source documentation. No named declarations added; inventory remains 3,018. Code commit `91dba4af2dce767a0a0a07dae7a34ee295120b65`; provenance refreshed in `200aabe1f9161ef9d2af516c5af47dc60ad418d5`. Validation pending.


- [x] Rule 37B archive notice is now explicitly modelled as written notice to **all parties**, not merely a generic registrar notice. Added a negative regression where the 30-day period is stated but notice has not been given to all parties. No named declarations added; inventory remains 3,018. Code commit `b5e588f2b2cea6d4bac10e9ee68366d5569c3a2a`; Lean validation pending.


- [x] Rule 37A's statement-consideration precondition and all current notice/mode/dispensation regressions passed the seven-module Lean build in [run #52418217693](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418217693), commit `f60f69bcd17bca3d26c6e791a0135d63f1643d95`. The preceding build failure was a missing field in one negative fixture; the fixture was completed and the full build passed.
- [x] Rule 37B's extension-applicant eligibility, judge-in-chambers order, valid/invalid pending and granted states, alternative trigger branch, 24-month threshold, 30-day notice and extension-order regressions passed in [run #52418333791](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418333791), commit `645c4e06bf6e35cc5bf4a1ccd0e770573f3a12dc`. The subsequent explicit all-parties notice requirement is awaiting its own build.


- [x] Rule 37B's explicit all-parties archive notice passed Lean and unfinished-proof checks in [run #52418411839](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52418411839), commit `b5e588f2b2cea6d4bac10e9ee68366d5569c3a2a`. Pages validation then identified stale TrialAndRemedialModels declaration offsets after the new regression examples were inserted before later declarations; refreshed 303 provenance rows in `5bbb8363f99f588f8202c726832e03cff4cf9a00`. The provenance/site check is rerunning.


### 29 December 2026 — Rule 38 subpoena and commission-record source audit

The Rule 38 witness subpoena predicate omitted issue from the registrar's office and allowed zero named witnesses; replaced the boolean four-name flag with a numeric witness count constrained to 1–4 and added registrar issue. Both document and thing production predicates now require the item to be specified, production required at trial, and Form 16A; the thing route previously omitted Form 16A. Both routes now require return to the producer after inspection/copying/photographing. The commission-record predicates previously allowed a transcript without transcriber certification, treated commissioner certification as conditional on transcriber certification, and allowed the commissioner not to return the record at all. They now distinguish narrative form from a transcript/mechanical record (which must be certified by both transcriber and commissioner) and require return with certificate and inclusion in the case record. Added positive/negative boundary examples. Source: `Uniform-Rules-of-Court.md:3257–3383`, already the direct source documentation. No named declarations added; inventory remains 3,018. Code commits `dda0065672cdb7ad92e0e803ce762b21f3e34428` and `85c0afcb358bb46eb6756f31db9ef6c30064785f`; provenance refreshed in `8055f626f6cd439200d1e88b44e649f43da13be6`. Lean and provenance validation passed.


- [x] Rule 38 subpoena and production predicates passed Lean in [run #52419075749](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419075749), commit `dda0065672cdb7ad92e0e803ce762b21f3e34428`. Rule 38 commission-record narrative/transcript and mandatory-return predicates passed in [run #52419045593](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419045593), commit `85c0afcb358bb46eb6756f31db9ef6c30064785f`. The 683-row provenance refresh passed in [run #52419104319](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419104319); source baseline, semantic register, matrix and boundary Pages checks are running.


- [x] Rule 38 document and thing production predicates now enforce the registrar's mandatory protection when privilege is claimed: inspection/copying/photographing must not be permitted. The privilege route no longer merely bypasses the 10-day production steps without recording the registrar's duty. Added positive document-privilege and negative thing-privilege regressions. No named declarations added; inventory remains 3,018. Code commit `c9b9768ccd48a987da2fea7bdc0d1d9ff8349434`; provenance refreshed in `488a8c5c50a2de99a8a7b182987b41b21a1864b8`. Validation pending.


- [x] Rule 38 privilege handling passed Lean in [run #52419350766](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419350766), commit `c9b9768ccd48a987da2fea7bdc0d1d9ff8349434`. The refreshed 659-row RuleSpecificModels provenance check passed in [run #52419373346](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419373346), commit `488a8c5c50a2de99a8a7b182987b41b21a1864b8`; the source baseline, semantic register, matrix and boundary checks are running.


### Document Rule 38(8) signed certificate content correction

The Rule 38 commission-return certificate must now be signed by the commissioner and expressly state that it is a record of the evidence given before the commissioner. Both commission-record models enforce the signature and content separately, with negative regressions for each omission. Source: `Uniform-Rules-of-Court.md:3257–3383`, Rule 38(8). No named declarations added; inventory remains 3,018. Code commits `f09b4207a12df99ab8d8de7c07216772b343fcd3` and `dfefc48e35d764606b0b93b6bc98f2f4ff7f8c5c`; provenance refreshed in `859fa98f15ea8ee869208f4998202f804935ba9e`. Validation pending.


- [x] Rule 38(8) commission-certificate signature/content requirements passed Lean in [runs #52419599445](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419599445) and [#52419629968](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419629968), commits `f09b4207a12df99ab8d8de7c07216772b343fcd3` and `dfefc48e35d764606b0b93b6bc98f2f4ff7f8c5c`. The 684-row provenance refresh passed in [run #52419656018](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52419656018), commit `859fa98f15ea8ee869208f4998202f804935ba9e`; source baseline/register/matrix checks are still running.


- [x] Rule 38 privilege protection is now method-specific: document privilege requires the registrar to prohibit inspection/copying; thing privilege requires prohibition of inspection, copying **and photographing**. The two predicates no longer share a less precise prohibition. Added positive and negative thing-privilege regressions. No named declarations added; inventory remains 3,018. Code commit `0e83aaa253c14e23a29e5d6b9bc62348f04a8ada`; provenance refreshed in `efddbce6e77c5cf82b14b122d3bbcff8ed176d5f`. Validation pending.


- [x] Rule 38 producer-return triggers are now differentiated: document return follows inspection/copying; thing return follows inspection/copying/photographing. The previous shared trigger incorrectly imported the thing-specific photographing route into the document model. Added positive and negative thing-return regressions. No named declarations added; inventory remains 3,018. Code commits `e52fd56fbddf69339c80b7b3bb075d4075c19848` and `73ae273c0f8a97dbedba420be6246ea0eadd3383`; provenance refreshed in `7dd91cb0f71cf885700ecd800a21648087305ddd`. Validation pending.


### 29 December 2026 — Rule 39 trial procedure and record audit

Corrected the liquidated-demand default: evidence is not required unless the court orders it, and the model now requires evidence only when ordered. Limited the pleading-default appearance bar to cases set down for hearing with default duly proved. Added counterclaim/third-party role mapping, plaintiff/defendant opening-outline permissions, absolution address sequence, one-advocate-per-witness limit, split-onus cross-examination/re-examination/later-recall rights, recorder oath, written transfer application through registrar, and cost-penalty trigger conditions. Trial-record compliance now requires certification/filing of shorthand or mechanical records when made and transcript preparation/certification/filing when ordered or required by an appealing party. The transcript supplement now enforces the deemed-correct default only where certified and no contrary court order exists. Added positive/negative regressions for default, split onus, record, transfer and costs, plus transcript certification/deeming. Source: `Uniform-Rules-of-Court.md:3430–3568` only. No named declarations added; inventory remains 3,018. Code commits `4dcc80a8951eabe62260a574c14418f0765441c8`, `742ad55f59b9860c59ca6b280f4cc6bcddbc3cd3`, `745a83bc8013a8de7de08abc4345e29e6a9a6cbd`, and `89286a5e569c30d93f5a7f1986b0ffee78153b22`; provenance refreshed in `ada4534261aa11e21ded11ba77cdcb7c11a48d78`. Validation pending.


### 29 December 2026 — Rule 39 closing addresses and transcript application

The Rule 39(10) closing-address model now requires the plaintiff to address first and the defendant second once both cases are closed; a plaintiff reply must follow the defendant's address, concern only matters arising, and involve no more than one advocate. Rule 39(19) transcript access previously made a party's application imply that the judge must order transcription. The predicate now treats the application as a request only; if the judge orders transcription, the prescribed-fee condition applies to supply of the copy. Added positive/negative regressions for address order, reply scope/advocate limit and the discretionary transcript-order path. Source: `Uniform-Rules-of-Court.md:3430–3568`. No named declarations added; inventory remains 3,018. Code commits `8e934c0b3034e1a104e87a7721212ca43f307085` and `a78794c0b53af8394c8f34f9f98fa00cde060963`; provenance refreshed in `3b8d2059c3cacdfc5d9580f6568896d5ded9da65`. Validation pending.


- [x] Added one private `Rule39TrialProcedure` fixture definition so the Rule 39 regression examples reduce deterministically without relying on an opaque derived default. The provenance inventory now explicitly includes it and the guard script expects 3,019 declarations. Code commit `5feb2512cf5e1b29978d55d6c44ce745df87e222`; provenance updated in `92bcc2b296eaa7a19c1261b1c8c7fbb5f16417fd`; guard updated in `13023e9b7a1fc8dee314c4d503dfdda64e82956d`. Lean validation pending.


- [x] Rule 39's default, set-down, split-onus, trial-record, recorder-oath, transfer, costs, transcript-access and closing-address regressions now pass the seven-module Lean build in [run #52421688628](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52421688628), commit `5feb2512cf5e1b29978d55d6c44ce745df87e222`. The preceding failed runs exposed the derived `Inhabited` fixture not reducing definitionally and one theorem projection; replaced it with an explicit private fixture and corrected the projection. The 3,019-declaration provenance/guard check passed in [run #52421757902](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52421757902), commit `13023e9b7a1fc8dee314c4d503dfdda64e82956d`. Final boundary/site check is running.


- [x] Rule 40's detailed 2022 indigent-application/practitioner lifecycle model and refined opponent/cost-distribution predicates add 11 named declarations (one structure, eight predicates, two private regression fixtures). The provenance inventory and guard now expect 3,030 declarations. Rule 40 source proof and Lean validation are pending.


### 29 December 2026 — Rule 40 detailed source-to-model formalisation

Expanded Rule 40(1)–(5) beyond the earlier coarse eligibility model: natural-person/legal-aid gateway; continuation changed-circumstances and notice; formal on-notice court application if opposed; registrar referral; attorney means/merits inquiry; advocate nomination and gratuitous work; replacement-practitioner permission; R640,000 non-exempt property threshold and earnings inability; affidavit, undertaking and probable-cause certificate; fee-free process; indigent document headings; roster/rotation; and leave control over withdrawal/settlement/compromise. Corrected Rule 40(6) so an on-notice opponent application does not force a particular judicial outcome, and constrained any order power to a well-founded application. Corrected Rule 40(7) to pay sheriff charges first, then taxed practitioner fees, with pro-rata only if remaining funds are insufficient. Also corrected the older coarse model's practitioner-leave condition to apply only when withdrawal/settlement/compromise occurs. Added positive/negative regressions. Source: `Uniform-Rules-of-Court.md:3569–3659` only. Added 11 named declarations; inventory now 3,030. Code commits `54050665477f59bfab7e2ca2bea639ca3863c679`, `2b11ca31951c8280838fad0d862c88a045462773`, `9ec2cc258060d91f5fc331d7f86f01884a44ca5f`, `388706a2b902f3b3057b48cb4670468815c9cc3f` and `9ec2cc258060d91f5fc331d7f86f01884a44ca5f`; provenance restored/reconciled in `db2632c88007b202cce4b2bced35c9a56caa624d`; guard expects 3,030 in `336371e3ed9c2aa162833aad9f000bc9de929eff`. Lean validation pending.


- [x] Rule 40 detailed application/practitioner, opponent and costs models passed the seven-module Lean build in [run #52423096451](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52423096451), commit `388706a2b902f3b3057b48cb4670468815c9cc3f`. The 3,030-declaration provenance inventory passed in [run #52422972116](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52422972116), commit `db2632c88007b202cce4b2bced35c9a56caa624d`; the declaration-count guard expects 3,030 in `336371e3ed9c2aa162833aad9f000bc9de929eff`. The earlier provenance failures were caused by duplicate rows introduced while adding new declarations; the prior structured section layout was restored and reconciled. Source-baseline, semantic-register, matrix and boundary Pages checks remain in progress.


### 29 December 2026 — Rule 41 withdrawal, abandonment and settlement audit

Corrected withdrawal scope: notice is required in every withdrawal; consent or leave is required only after set-down. Costs consent in the notice now has explicit court-order effect, taxation is conditional on the other party's request, and absence of consent preserves the other party's on-notice costs application route. Abandonment now models the decision/judgment as having effect subject to whole/part abandonment and applies Rule 41(1) costs provisions mutatis mutandis. Settlement judgment application now requires a written and signed settlement not carried out, proceedings not withdrawn, five days' notice to all interested parties and the court's discretionary power to grant judgment. Rule 41(3) immediate registrar notification remains represented. Added positive/negative edge regressions. Source: `Uniform-Rules-of-Court.md:3660–3694` only. No named declarations added; inventory remains 3,030. Code commits `e17e5c3de938c8ff688ebfe63fd710cb114d8940`, `0f6c99e0f9f680812a95507f51d21f6ad9079df4`, and `79a9fc6dc65fbaaaa6d98c03b252b0789c97b991`; provenance refreshed in `88df53326ba1337c3c3f685eadba257a5973e974`. Validation pending.


### 29 December 2026 — Rule 41(3)–(4) settlement trigger audit

A semantic defect was found: the Rule 41(4) enforcement predicate reused Rule 41(3)'s broader `settlementOrAgreementToPostponeOrWithdrawReached` event. The source distinguishes these: Rule 41(3) requires immediate registrar notification when a settlement or agreement to postpone/withdraw is reached; Rule 41(4) permits an application for judgment only where a settlement has been reduced to writing and signed, has not been carried out, proceedings have not been withdrawn, and at least five days' notice is given to all interested parties. Added a distinct `settlementReached` fact and a negative regression rejecting enforcement based solely on a postponement/withdrawal agreement. Refreshed 645 RuleSpecificModels provenance line references. Source used exclusively: `Uniform-Rules-of-Court.md`, Rule 41(3)–(4), lines 3680–3694. No new declarations. Lean validation pending.


### 29 December 2026 — Rules 43–44 procedural boundary audit

Rule 43's service model was too permissive: it allowed service on an attorney even where the respondent was unrepresented. It now requires sheriff service, or service on the attorney of record only where the respondent is represented. The hearing model now separates the registrar's prompt referral, the applicant's 10-day notice, and the respondent's 10-day notice unless the respondent is in default. The variation model now requires both the material-change/inadequate-contribution trigger and use of the same procedure. Added positive and negative tests for service, hearing notice and variation. Rule 44's current model was checked against the directly documented text: personal service unless court-authorised alternative, and continuation permission limited to postponed undefended divorce/nullity claims even where evidence has already been given. Refreshed 899 RuleSpecificModels provenance references. Source exclusively `Uniform-Rules-of-Court.md:3856–3927` for Rules 43–44; no outside source introduced. Lean validation pending.


### 29 December 2026 — Rule 45(2), (3) and (7) execution-sequence audit

Found three defects in the Rule 45 model. Rule 45(2) now permits the source's actual exclusion route: specified untaxed costs not taxed and not supported by an allocated bill lodged with the sheriff before sale must be excluded from the sheriff's account and distribution plan, rather than treating taxation/lodgement as an absolute prerequisite to the later distribution model. Rule 45(3) now models the procedural sequence: demand satisfaction first; only on non-satisfaction demand sufficient movable property be pointed out; search if sufficient property is not pointed out; inventory attached property; and give written notice plus inventory where attachment followed a non-personal satisfaction demand unless whereabouts are unknown. Rule 45(7) now rejects an electronic-platform auction that is not simultaneous with a physical auction. Added positive/negative boundary tests. Refreshed 615 RuleSpecificModels provenance offsets. Source exclusively `Uniform-Rules-of-Court.md:3928–4177`; no outside authority used. Lean validation pending.


### 29 December 2026 — Rules 46–48 further source audit

Rule 46: separated a reasonable reserve-price stipulation from a written no-reserve agreement; ensured the notified-creditor failure alternative retains conditional local-authority/body-corporate notice; made electronic auction use conditional on simultaneous physical auction; and corrected the Rule 46(14)(b)(ii) exception so a 15-day inspection period is required unless all writ parties signify written agreement to the plan. Added positive/negative distribution inspection regressions.

Rule 46A: expanded the model to cover respondent opposition/submission alternatives, affidavit content and deadlines, the registrar's roll placement, conditional postal/fax addresses, all Rule 46A(8) powers, good-cause condonation, the no-other-satisfactory-means condition for primary-residence execution, all nine reserve-price factors, and the five-day sheriff report's required contents and subsequent court order. The model now separates powers from actual condonation events. Further boundary tests remain outstanding.

Rule 47A's separate legal-aid exemption predicate was verified against its direct source text. Rule 48's detailed stated-case and submissions lifecycle was checked against the direct source text. Provenance refreshed (614 RuleSpecificModels line references). Source used exclusively: `Uniform-Rules-of-Court.md:4187–4795`. Lean validation pending.


### 29 December 2026 — Rule 49(1)(d)–(e) and (6)(a) audit

Added a distinct leave-application set-down model: the registrar arranges the date and gives written notice; the trial judge hears the application if available, otherwise another judge of the same division. Added positive and negative judge-allocation witnesses. Refined current Rule 49(6)(a) to require a written set-down application to the registrar of the hearing division and to carry the required address and other-party particulars for both the appellant's 60-day route and respondent's 10-day fallback route. The lapse model now explicitly includes both appeal and cross-appeal. Provenance and the declaration guard were updated; total inventory 3,045. Sources restricted to the supplied Uniform Rules transcription and amendment instruments already documented in this repository (GN R.6975/2025; GN R.7532/2026). Lean validation pending.


### 29 December 2026 — Rules 49A–52 current-law source correction

Reconciled the current models to GN R.6975/2025 (GG 53897, effective 30 January 2026), already listed in the repository's source documentation. Rule 49A now requires the 10-day notice, both recipients for represented appellants but either registrar or DPP for unrepresented appellants, registrar set-down notice, and the conditional four-copy offline argument route. Rule 50 now matches the substituted e-Justice one-copy/offline two-copy record branches, removes the superseded 15-day two-copy service requirement deleted by GN R.6975, and makes the three additional heads copies conditional on e-Justice not operating. Rule 51 adds the section 309C 10-day/Form 25 requirement or agreed shorter period and the precise e-Justice/email and incarcerated hard-copy routes. Rule 52 now separates unchanged sections 316/318 six-copy transmission from the amended section 319 one-certified-copy/State-copy/electronic-appellant-copy route, with fee/poverty, incarceration and Circuit Local Division registrar conditions. Positive/negative Rule 52 examples added. Source restricted to the supplied Rules text and GN R.6975/2025 as already listed in `AMENDMENT_REGISTER.md`; no new source introduced. Lean validation pending.


### 29 December 2026 — Integrated validation of Rules 43–52 refinements

The integrated Lean formalisation build passed in [run #52428998758](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52428998758), commit `c34f02e22525ce911c4e46382e96b625f32949e8`. This includes the Rule 43 service/hearing/variation corrections, Rule 44 personal-service and continuation tests, Rule 45 execution-sequence tests, Rule 46/46A model expansions, Rule 49 leave-hearing/set-down corrections, and the GN R.6975/2025-aligned Rules 49A–52 changes. Provenance guard and inventory reconcile at 3,045 declarations. This is a successful integrated Lean build, not certification that the entire 91-rule source-proofing programme is complete; outstanding clause-level boundary tests, instrument/version reconciliation and independent review remain open. Source scope remains limited to the Uniform Rules transcription and instruments already directly listed in the repository's source documentation.


### 29 December 2026 — Rules 59–61 source-to-model refinement

Source-checked Rules 59–61 against the exact supplied transcription at `Uniform-Rules-of-Court.md:5735–5810` only. Rule 59 now encodes the permitted language-pair scope, certificate issuer qualification, examination coverage of languages from and into, six-month limit, alternative proof route, enrolment/registrar cross-division notice, and the prescribed oath/affirmation before commencement with judicial endorsement. Rule 61(2) was corrected: a reasonable party request or the court's expediency view creates a discretionary inquiry power; it does not force an inquiry. Added negative certificate-qualification/recency/direction tests and positive/negative inquiry-discretion theorems. Provenance refreshed (507 source-line references). Source citations and amendment annotations are limited to those printed in the supplied Rules transcription; no external source has been introduced. Lean validation pending.


- [x] Rule 62(4) now models the applicant/plaintiff's duty to collate and consecutively number and secure the hearing papers, and prepare/deliver a complete index at least five days before the hearing. Added negative tests for four-day collation and missing index. Exact source: `Uniform-Rules-of-Court.md:5811–5845`. Validation pending.


- [x] Rule 63 now distinguishes the deemed-sufficient subrule (2)/(2A) routes from the discretionary actual-signature acceptance power in subrule (4). Recognised routes require foreign-place authentication by signature and seal, or the no-seal certificate under signature; the special magistrates-court power-of-attorney exemption preserves the source's “Swaziland” wording and two-witness condition. Added no-seal and discretionary-acceptance regressions. Exact source: `Uniform-Rules-of-Court.md:5846–5915`. Lean validation pending.


- [x] Rule 64 separates the registrar's discretionary destruction power from its exercise, and Rule 64A's mandatory 30-year transfer predicate is expressly scoped to minutes of evidence and proceedings in criminal cases. Added non-compulsion and scope/deadline theorems. Exact source: `Uniform-Rules-of-Court.md:5916–5930`. Validation pending.


### 29 December 2026 — Rule 39(1), (6), (11)–(18), (21) and (24) source audit

Re-audited Rule 39 directly against `Uniform-Rules-of-Court.md:3430–3568` only. Corrected the defendant-absent proof predicate so it no longer demands proof of the entire claim before any judgment; any judgment is constrained to the extent of the burden discharged, and evidence on a liquidated demand is required only where the court orders it. The defendant's reply after the plaintiff's response to an absolution application is now expressly limited to matters arising. Rule 39(11) was over-constrained: the court may give an onus ruling after an application and argument, but is not compelled to rule; later alteration remains tied to preventing injustice. Split-onus sequencing now gates the defendant's evidence on the defendant not having closed and absolution not having been granted, prohibits further plaintiff evidence on an issue already addressed before closing, and retains cross-examination/re-examination/recall. Third-party/counterclaim evidence remains after plaintiff/defendant evidence and before closing addresses even where the court directs a different order among those parties. Rule 39(16) specifically ordered record portions are conditional; the record must be kept by means the court considers appropriate. Rule 39(21) expressly models recorder status as an officer of the court and the oath before duties. Rule 39(24) now requires undue prolongation by the successful party before a costs penalty is valid. Added positive/negative regressions. Provenance refreshed (266 line references). No external source added; sole operative text used: `Uniform-Rules-of-Court.md:3430–3568`. Validation pending.


- [x] Rule 39 onus discretion, split-burden conditions, third-party sequencing constraints, conditional recording, recorder status/oath and undue-prolongation costs regressions passed the integrated Lean build in [run #52433462766](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52433462766), commit `284372de00c9975b8018e474265346c3e5ea009d`. Provenance refresh passed in Pages run #52433576900, commit `f116f6c5fab86d5d8a6d47df44a0a43f7289b906`; updated semantic register, matrix and boundary documentation are under Pages validation.


### 29 December 2026 — Rule 40(1)–(7) source audit

Re-audited Rule 40 against `Uniform-Rules-of-Court.md:3569–3659` only. Added the mandatory registrar referral consequence once the eligibility/indigence criteria are satisfied; completed the attorney means-and-merits inquiry and advocate request/registrar nomination/willing-and-able/acting chain; and corrected replacement nomination as a discretionary registrar power available on inability and request. The subrule (2) model now explicitly requires the three documentary components (financial-position affidavit and required threshold statements, signed attorney/advocate gratuitous-representation statement, and advocate's certificate of probabilis causa) before the registrar's mandatory fee-free issue/acceptance duties arise. Roster rotation is now required only so far as it is possible. The appointed practitioners' gratuitous duty is explicit, with withdrawal/settlement/compromise/discontinuance requiring judge leave and substitute directions conditional on that event. The opponent's on-notice challenge remains a right to apply at any time, not a compelled court outcome. Rule 40(7) was over-constrained: inclusion of ordinary fees/disbursements is permissive, not mandatory; the waterfall is sheriff service/execution charges first, taxed practitioner fees next, and pro-rata only where funds are insufficient. Added positive/negative boundary regressions. Provenance refreshed (16 line references). No external source introduced; sole operative text: `Uniform-Rules-of-Court.md:3569–3659`. Lean validation pending.


### 29 December 2026 — Rule 41(1)–(4) source audit

Re-audited Rule 41 directly against `Uniform-Rules-of-Court.md:3660–3694` only. The earlier costs predicate incorrectly made taxation mandatory whenever the withdrawal notice included a costs undertaking and incorrectly treated the opponent's application as mandatory whenever no undertaking was included. The corrected model gives the undertaking its court-order effect, requires taxation only on the other party's request, and treats the on-notice costs application as an optional right available only where no undertaking was included. Part-abandonment now records that the judgment has effect subject to the abandonment rather than incorrectly saying the abandoned part simply ceases to have effect. Rule 41(4) now requires at least five days' notice to all interested parties, not merely an unspecified five-day notice. Added positive/negative tests for withdrawal after set-down, optional costs paths, taxation request, partial abandonment and notice recipients. Provenance refreshed (233 line references). No external sources introduced; sole source: `Uniform-Rules-of-Court.md:3660–3694`. Validation pending.


### 29 December 2026 — Rule 42(1)–(3) clause-level source audit

Re-audited the entire Rule 42 text in the repository's direct source document, `Uniform-Rules-of-Court.md` (source-document lines 3835–3855) and used no source outside the repository's Uniform Rules source documentation. Tightened Rule 42(1)(a): the model now separately requires both the erroneous seeking/grant and the absence of a party affected by the order; a regression rejects an erroneous order where no affected party was absent. Rule 42(1)(b) remains expressly conjunctive: an ambiguity/patent error/omission must exist and relief must be limited to its extent. Rule 42(1)(c) common mistake is covered by a positive boundary witness. Rule 42(2)'s party-application notice to all parties whose interests may be affected by the variation sought is distinguished from a mero motu route. Rule 42(3)'s proposed-order notice condition applies to either route; a negative test rejects a mero motu order without it. Added negative tests for failure of application notice. Provenance regenerated for 655 changed declaration line references. This remains **partial**, not complete: the supplied consolidated source includes the 1966 substitution annotation for paragraph (a), but a full amendment-chain/source-image proof, complete adversarial tests and independent legal review remain outstanding. No external authorities, legislation, commentary or web sources were introduced.


### 29 December 2026 — Rule 43(1)–(6) source audit refinement

The Rule 43 source text at `Uniform-Rules-of-Court.md` lines 3856–3914 remains the sole source for this pass. The existing model already represented the spouse/relief scope, Form 17 sworn initiating material, applicant 25 km service address and email where available, sheriff/represented-attorney service alternatives, respondent's 10-day sworn reply and 15 km address, automatic bar, registrar referral, hearing notice and the discretionary powers in subrules (5) and (6). A clause-level gap remained in Rule 43(5): the text constrains any non-dismissal order to a purpose of ensuring a just and expeditious decision. Added a separate `Rule43DispositiveOrder` model so dismissal remains a permitted alternative without incorrectly imposing that purpose on dismissal, while every other order must satisfy the express purpose. Added positive and negative tests. The existing Rule 43(6) model continues to require material change in either party's or a child's circumstances, or an inadequate costs contribution, and the same procedure; variation remains discretionary. Provenance refreshed (638 shifted declaration references). Rule 43 remains partial pending source-version proof within the repository's source documentation, full edge-case tests and independent legal review. No external sources used.


### 29 December 2026 — Rule 45(2), (8) and (12)(f) source refinement

Audited the relevant provisions against the direct consolidated source at `Uniform-Rules-of-Court.md` lines 3928–4177 only. Added a separate Rule 45(2) untaxed-cost exception model: the exception is available only for specified costs already awarded to the judgment creditor, carries the due-taxation condition, and requires exclusion from the sheriff's account/distribution plan where the costs remain untaxed and the original duly allocated bill was not lodged before the sale. Positive and negative boundary tests cover the awarded-cost gateway and both downstream requirements. Added a numeric comparison model for Rule 45(12)(f), requiring the sheriff's disproportionate-cost opinion to correspond to expected application/order costs exceeding the amount expected to be recovered; nominal-value cession is conditioned on creditor consent. Added a separate statement of Rule 45(8)'s no-prior-court-application route for available incorporeal property. Provenance now includes six declarations and was refreshed. The consolidated source expressly marks Rule 45(12)(h)–(k) repealed; no text is reconstructed. Rule 45 remains partial pending complete clause-by-clause edge tests, interactions with Rules 46/58, source-version proof within the existing documentation and independent review. No external source introduced.


### Validation record — Rule 41A, Rule 42, Rule 43 and Rule 45

- [x] Rule 41A notice-predicate and theorem-proof repairs passed the integrated Lean build in [run #52501813218](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52501813218), commit `e3d8127455fcae0570d298c0218404b3eb13093e`.
- [x] Rule 42(1)(a) absence-of-affected-party condition, the Rule 42(2) party-application notice route, Rule 42(3) universal proposed-order notice, and Rule 43(5) just-and-expeditious order-purpose regressions passed in [run #52501862309](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52501862309), commit `1eceef5eef535551455f2773f86138a9b3eee5c6`.
- [x] Rule 45(2), (8) and (12)(f) supplementary models and positive/negative tests passed the integrated Lean build in [run #52502283566](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52502283566), commit `a52b3e634b5fb8a1ca37c71195a22648c9082d2b`.
- [ ] Provenance Pages validation after adding the Rule 43 and Rule 45 declarations and correcting the declaration-count baseline is pending. The previous Pages failures exposed an incomplete declaration inventory and stale expected total; the inventory has since been reconciled to 3,062 declarations across the seven formalisation modules and the checker now expects 3,062. The latest Pages runs are #52502695490 and #52502709776.


### Rule 45 additional edge completion — 29 December 2026

A further pass against `Uniform-Rules-of-Court.md:3928–4177` identified three under-specified consequences. Rule 45(5)'s undertaking to produce attached goods is now conditional on the attachment not having been legally removed before the sale date. Rule 45(9)'s incorporation of Rule 45(8)(b) now separately represents the sheriff's warrant-exhibition inspection/inventory power for lien-affected property. Rule 45(12)(b) now expressly represents the judgment creditor's right to call upon the garnishee to show cause after the sheriff's mandatory notification. Added six declarations and positive/negative boundary regressions; provenance inventory now records 59 Rule 45 declarations. Lean validation pending. No source beyond the repository's direct Uniform Rules transcription was used.


### 29 December 2026 — Rule 46A(3), (4), (8) and (9) source audit

Re-audited the complete Rule 46A source text at `Uniform-Rules-of-Court.md:4491–4689` only. The existing model covered the primary-residence safeguard, court-order-before-writ gate, Form 2A, affected-party notice, personal service/authorised alternative, respondent options and 10-day affidavit response, address requirements, set-down timing, supporting valuation documents, condonation, court powers and reserve-price/reconsideration procedure. Added explicit applicant-notice content for the hearing date, attendance requirement and 10-day affidavit instructions to respondents who intend to oppose or make submissions. Added the court's discretion to order service on an additional party it considers necessary, and separately formalised Rule 46A(8)(a)'s court-initiated or affected-party-requested conditions-of-sale power. Added Rule 46A(9)(e)'s conditional power to order sale to the highest bidder only after considering the sheriff's report factors and other relevant factors, alongside the mandatory report/reconsideration branch. Added positive and negative boundary tests and eight provenance declarations. Rule 46A remains partial; the source contains a complex interaction with Rule 46(5)(a), Rule 46 execution-sale procedure and related sale/eviction/transfer matters which still require a full integrated audit. No external sources introduced.


- [x] Rule 45(5), (9) and (12)(b) additional undertaking-production, lien-inspection and garnishee show-cause models passed the integrated Lean build in [run #52502896641](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52502896641), commit `35e7c7f004bb74e33dfad9f1cde58e720ca85b55`.
- [x] Rule 46A(3)(b), (4)(a), (8)(a) and (9)(e) applicant-notice, additional-party service, conditions-of-sale and highest-bid boundary models passed Lean in [run #52503203279](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52503203279), commit `53964965a6f0bbf634ba1266c315f7d9d7aeb602`; the subsequent conditions-of-sale power also passed in [run #52503246085](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52503246085), commit `864efbb4e0ac5e31ca8c7f0e14292922b45688ea`.
- [ ] Pages/provenance validation for the 59-declaration Rule 45 group and 28-declaration Rule 46A group remains pending in runs #52503375046, #52503386088 and #52503399944. The previous run failed because the eight newly added Rule 46A declarations had not yet been inserted into provenance; they are now recorded and the refreshed runs are queued.


### 29 December 2026 — Rule 46(4)(a) inspection and locksmith source refinement

Audited Rule 46(4)(a) against the direct source at `Uniform-Rules-of-Court.md:4187–4490` only. The existing Rule 46 sheriff-administration model already required the property/structure to be locked and reasonable attempts to gain access to have failed before a locksmith is used. It did not independently constrain the purpose of the sheriff's entry. Added a dedicated model requiring entry to be for ascertaining improvements to the immovable property and their condition, and retaining the locksmith threshold as a separate conditional gate. Added positive and negative regressions for the entry purpose and failed-access threshold. Two declarations were added to provenance. Rule 46 remains partial; the full preference/notice, sale-conditions, purchaser-default, distribution and Rule 46A integration audits remain open. No external source introduced.


### 29 December 2026 — Rule 46(4)(b), (8)(a)(iii), (13)(b) and (14)(b)(ii) source audit

A further clause-level comparison against `Uniform-Rules-of-Court.md:4187–4490` identified four under-specified effects. The sale-venue exception now requires good cause, sheriff authorisation and compliance with the Rule 46(8)(d) route when sale is outside the property district or by a sheriff other than the first attaching sheriff. Further/amended conditions of sale now require written submission to the sheriff at least 25 days before sale. Transfer now expressly requires payment of the purchase money and performance of the conditions, and gives the sheriff's necessary registration acts the same validity/effect as if the sheriff were owner. The distribution-plan notice model now requires immediate notice to all writ parties and the execution debtor, with the 15-day inspection period available at both the sheriff's office and the registrar's office unless written concurrence is signified. Added eight declarations and positive/negative tests; Rule 46 provenance group now contains 30 declarations. Lean validation pending. No external sources introduced.


- [x] Rule 46(4)(a) sheriff-entry purpose and locksmith-threshold model passed Lean in [run #52503595350](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52503595350), commit `a0b1b80f86da87e953eebde51c543c6558924f5f`.
- [x] Provenance inventory and Pages validation passed after reconciliation to **3,086 declarations** in [run #52504130534](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52504130534), commit `b2c1c2b71849cc437d422f896f1c7654e384252e`. The two subsequent Rule 46 venue/conditions/transfer/plan-inspection declarations are in the next validation cycle.


### 29 December 2026 — Rule 47(1)–(6) and Rule 47A regression completion

Re-audited Rule 47's direct source transcription at `Uniform-Rules-of-Court.md:4690–4735` only. The semantic predicates already represented the six subrules, but the Rule 47 group lacked an integrated positive/negative regression matrix. Added a reusable default state and examples covering: demand entitlement, timing, grounds and amount; final registrar determination when only amount is contested; optional court application and stay after contested liability or 10-day non-furnishing, including a no-trigger case showing that the application is not automatic; discretionary default remedy after reasonable time; registrar default form/amount/manner and court/party alternatives; and registrar increase on beneficiary application, notice and insufficiency with final decision. Added Rule 47A exemption tests for legal-aid recipient, no court direction, and the contrary court-direction exception. Provenance now includes the reusable fixture; declaration inventory is 3,087. Rule 47 remains partial pending entitlement and reasonable-time boundary analysis within the supplied text, historical source proof and independent review. No external source introduced.


### 29 December 2026 — Rule 48(1)–(7) integrated regression pass

Re-audited Rule 48 against `Uniform-Rules-of-Court.md:4723–4795` only. The existing model already represented the 15-day allocatur notice, item/part identification, objection/mero motu basis, grounds without argument, challenged findings of fact, 20-day stated case and report, R100 threshold or taxing-master consent, optional written submissions with new-ground scope, 10-day further submissions, judicial powers, further information to judge and parties, and costs discretion. Added a reusable false-state fixture and positive/negative regressions for the notice, stated-case/R100 gateway, optional submissions/report sequence, restriction of new grounds to items under review, further-information circulation, judicial powers and costs powers. Provenance includes the fixture; declaration total is 3,088. Rule 48 remains partial pending historical version proof contained in the repository documentation, Rule 70 interaction review within the source text, deadline exceptions and independent legal review. No external source introduced.


- [x] Rule 47 and Rule 47A regression matrix passed Lean in [run #52504895152](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52504895152), commit `9fd1ca4de8072a6a81a3df2c5e6c652b8515bfa5`.
- [x] Rule 48 integrated positive/negative regression matrix passed Lean in [run #52505047337](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52505047337), commit `f6b6820db4c23cae57feae8362913cf141f95210`.
- [ ] Provenance inventory and Pages validation at 3,090 declarations is in progress: script run #52505121659 and documentation run #52505138821. The previous Pages failure was the expected-count assertion lagging behind the new Rule 48 fixture; the checker and inventory have now both been updated to 3,088.


### 29 December 2026 — Rule 49(6)(a) respondent cross-appeal fallback refinement

The Rule 49(6)(a) current-version source and the existing repository crosswalk were reviewed without adding any new source. The general 60-day appellant/10-day respondent set-down model did not distinguish a respondent applying to set down the appeal from a respondent applying to set down a cross-appeal that the respondent had actually noted. Added a dedicated current-version predicate: the cross-appeal fallback requires that a cross-appeal was noted, the appellant failed to apply within 60 days, and the respondent applies within 10 days after expiry. Added positive and negative tests for the noted-cross-appeal and 10-day conditions. Provenance now records 48 declarations for the Rule49 set-down/record group and 3,090 declarations overall. Rule 49 remains partial pending full current/historical clause reconciliation, source-page proof within the existing source documentation, deadline/exception tests and independent review. No source outside the repository's already documented Rule49 source set was introduced.


### Validation — Rules 46–49

- [x] Rule 46 venue, written condition amendments, transfer legal effect and distribution-plan inspection-location models passed the integrated Lean build in [run #52504055144](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52504055144), commit `5540534a0f55313d66f0a9fe6e3e6642ce2d6f76`.
- [x] Rule 47/47A clause regression matrix passed Lean in [run #52504895152](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52504895152), commit `9fd1ca4de8072a6a81a3df2c5e6c652b8515bfa5`.
- [x] Rule 48 integrated subrule regression matrix passed Lean in [run #52505047337](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52505047337), commit `f6b6820db4c23cae57feae8362913cf141f95210`.
- [x] Rule 49(6)(a) respondent cross-appeal set-down gate passed Lean in [run #52505663121](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52505663121), commit `88570404c650a25cd2b594c1cfd71f223730f49b`.
- [ ] Provenance validation for the Rule 49 addition is pending in [Pages run #52506083823](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52506083823). The first attempt placed the two new declarations under the wrong provenance module; this was corrected by moving them into the Rule 49 group, and the corrected Pages run is in progress. Current declaration inventory: 3,090.


### 29 December 2026 — Rule 49A(1)(b) applicability and copy-supply refinement

Re-audited Rule 49A against the supplied Rule text at `Uniform-Rules-of-Court.md:4986–5041` and the existing GN R.6975 current-version summary in `docs/CURRENT_RULE_SOURCE_BASELINE.md`. The model previously applied the electronic record and fee/poverty requirements to every Rule 49A appeal. The source limits subrule (1)(b) to an appeal under section 315(3) to the full court. Added an explicit `appealUnderSection3153ToFullCourt` gate to the current model. Added a separate appellant-copy-choice predicate: where the appellant requests copies in that route, copies must be furnished after payment of the prescribed fee or, if the registrar considers the appellant too poor, without payment under the registrar's final decision. Positive and negative tests cover non-applicability outside the section 315(3) route, fee-paid supply, poverty-based no-fee supply and missing finality. Two declarations were added to the combined current appellate provenance group; total inventory 3,091. Rule 49A remains partial pending full clause-by-clause testing, the other recipients/record/argument branches, source-version proof and independent review. No source beyond the existing source documentation was introduced.



## 29 December 2026 — continuation checkpoint and strict source boundary

**Execution rule for this continuation:** Rule-by-Rule legal formalisation and source proofing may use only material already included directly in this repository's Uniform Rules source documentation. Do not introduce a new case, statute, commentary, website, Gazette, circular, directive or other authority. A source already documented in the repository may be used only within its recorded scope. The consolidated text in Uniform-Rules-of-Court.md is the working text; where the repository's source documentation does not establish a version, amendment, commencement, exception or transition, mark that issue unresolved. Do not fill the gap by inference or external research.

**Current verified state:** 91/91 canonical Rule identifiers have at least one typed model entry. This is model presence only. The matrix still records 90 Rules as Partial and Rule 9 as Repealed; no Rule is certified complete. The current Lean declaration inventory is 3,091 across the existing source modules. The Rule 49A(1)(b) applicability/copy-supply refinement passed the integrated Lean workflow in [run #52506427087](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52506427087), commit 219a7eee7695c5db536dacf29670a87086afb0f0. A subsequent provenance refresh corrected 265 shifted RuleSpecificModels line references in docs/LEAN_MODEL_PROVENANCE.md, commit 7915d7e8a357fba19bed01dd01b79002033588dc; the Pages provenance/site check is running as [#52508393758](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52508393758).

**Rule 49A work recorded in this continuation:** its electronic-record and fee/poverty requirements are now limited to the source-defined section 315(3) full-court appeal route. A requested appellant copy is supplied on prescribed-fee payment or, where the registrar determines the appellant too poor, without payment under the registrar's final decision. Positive and negative boundary tests were added. This remains a partial Rule model: other recipients, record-preparation and service branches, written-argument requirements, set-down/notice branches, complete historical/current version reconciliation and legal review remain open.

### Outstanding Rule-by-Rule completion work

1. **All 91 identifiers:** replace the current generic model-presence assurance with a clause-level reconciliation. For each operative subrule, paragraph, proviso, exception, cross-reference and form reference, record the exact supplied-source location; the Lean declaration(s) encoding it; positive, negative and boundary tests; and any ambiguity or omission. A blank or repealed provision must be explicitly accounted for rather than treated as a successful zero-marker count.
2. **Current and historical text:** reconcile only the amendment/version material already present in the repository's source documentation. Identify which version governs each clause and record unresolved commencement, transition, substitution or deletion evidence as a blocker. Do not import an undocumented source to close it.
3. **Semantic accuracy:** test conditions, actors, recipients, service/delivery method, deadlines, discretion, mandatory consequences, exceptions, legal effects and dependencies separately. Reject models that turn a discretion into a duty, a permission into an automatic consequence, or an incomplete condition into a complete rule.
4. **Cross-rule consistency:** reconcile definitions, court days, service, filing, pleadings, trial, execution, appeals, costs and tariffs wherever the supplied text expressly links them. Do not invent dependencies not expressed in the documented Rules.
5. **Schedules and forms:** reconcile every active form field and instruction to its direct Rule/form source text already documented in the repository. Preserve transcription discrepancies and source ellipses; do not silently repair or reconstruct missing wording.
6. **Lean proof quality:** add positive, negative, edge and counterexample tests for every material branch; ensure no admitted theorem or unapproved axiom; run the integrated build and exact provenance check after each coherent batch.
7. **Final acceptance:** every Rule remains Partial until the above evidence is complete, provenance and CI pass, source gaps are either closed from already documented material or expressly disclosed, and independent legal review is recorded. Do not report the project complete merely because every Rule has a model or the compiler passes.

### Next execution order

Continue from the current appellate work without changing scope: finish Rule 49A's remaining branches and version reconciliation; then complete Rule 49's outstanding subrules and cross-rule interactions; proceed sequentially through the remaining Rules and forms using the canonical matrix and semantic register as the work queue. For each batch, update the Lean model, exact provenance, semantic register, completion matrix, and this progress ledger together. No branch or pull request is authorised; continue on main.


### Rule 49A(2) — appellant and DPP written-argument duties

The supplied Rule 49A(2)(a)–(c) text imposes written-argument duties on behalf of both the appellant and the Director of Public Prosecutions. The current predicate previously represented these as one undifferentiated set of booleans, which could accept a model where one party's deadline or content obligation was absent. Replaced those fields with separate appellant and DPP deadline, record/authority-reference and list-of-authorities fields. The filing branch now expressly requires e-Justice filing when operational, or four copies filed simultaneously when it is not operational, consistent with the current-version summary already in CURRENT_RULE_SOURCE_BASELINE.md. Added positive, missing-DPP-deadline, missing-DPP-content, valid offline and invalid offline regressions. Sole source set: the supplied Rule 49A(2)(a)–(c) transcription and the already documented Rule 49A current-version note; no new source introduced. Code commit 290443cdcf766538e65856410c0c5eafda05735e; provenance refresh b4185d0165590c8fbe1dc3bb0e60e644933435f1. Lean and Pages validation pending. Rule 49A remains Partial.


- [x] Rule 49A(2) split-argument model passed the integrated Lean build and unfinished-proof guard in [run #52508863971](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52508863971), commit `290443cdcf766538e65856410c0c5eafda05735e`. The first Pages attempt exposed one omitted declaration in the exact provenance index (`rule49AWrittenArgumentFixture`); added it at source line 19554 in provenance commit `90a4fd252e43a6b842d0f3a626ae51b5ee2b953f`. Current inventory: 3,093 declarations. Pages validation is pending.


### Rule 49A(1)(b) — fee or final poverty determination

The current Rule 49A record-and-fee predicate had compressed two legally distinct routes into one boolean ("fee paid or registrar finds unable to pay"). That admitted an under-specified poverty route without separately requiring the registrar's decision to furnish copies without a fee and the finality expressly recorded in the repository's Rule 49A source documentation. Replaced it with an explicit disjunction: prescribed fee paid; or registrar considers the appellant too poor, decides to furnish without fee, and that decision is final. Added positive tests for each route and negative tests for a non-final poverty decision and for neither route being satisfied. The section 315(3) full-court applicability gate remains. Source set is restricted to the Rule 49A(1)(b) text and existing current-version note already in the repository; no new source introduced. Code commits e366d4359c499c33981d3b48d073c10d53e084d3, 08f18f003f053d860b9f97cd0d979c4456c7e9dd and 5da755ffee3e6653ad6ca9375bfa4e69c7b34e68; provenance refresh d31ffe782f1ae74fb9c083d1b336b7748fbd555a. Lean and Pages validation pending.


### Rule 49A(4) — attorney-specific record responsibility

The supplied Rule 49A(4) text places responsibility on the appellant or attorney, but transfers it to the Director of Public Prosecutions where the appellant is not represented by an attorney. The current model had used the broader legalRepresentativeExists fact, which did not faithfully encode the source's attorney-specific trigger. Added appellantRepresentedByAttorney and made that the responsibility branch condition, independently of the representative-existence fact used for the notice route. Added positive and negative tests for both branches, including the case where a legal representative exists but the appellant is not represented by an attorney. Sole source: supplied Rule 49A(4) text in Uniform-Rules-of-Court.md; no external source introduced. Code commits 02ab67a09f5d2e2a84416d60d66e652476ebad31 and a7d44717da85b0bf5d283011b5678d268ec9d914; provenance refresh 625466336c818d567ddcf90aa7bec14c61f20b0b. Validation pending.


### Rule 49A(1)(a) — represented and unrepresented notice regressions

Added direct boundary tests for the current notice predicate: represented-appellant notice to both registrar and DPP; failure when either recipient is omitted; the unrepresented either-recipient route with residential/postal address and email where available; missing-address rejection; and the 10-day maximum. The tests use only the supplied Rule 49A source text and existing current-version note. Lean validation pending in run #52510326784 (commit f5bcca813a29d97480eac3a54fbbdcf278b8399e). The model remains partial pending remaining Rule 49A branch/version reconciliation and legal review.


### Rule 49A(1)(b), (3) — record and set-down regressions

Added further positive/negative boundary coverage for the section 315(3) record route and the registrar's set-down duty: the record/fee predicate is inapplicable outside that route; it rejects omission of registrar preparation or State supply within the route; set-down requires both assignment of a hearing date and written notice to the DPP and appellant/representative. These tests use only the supplied Rule 49A text and the current-version summary already documented in the repository. Lean validation pending in run #52510507100 (commit 25be1145498762fc8410799935de1bfadb0b44eb). Rule 49A remains Partial pending full version reconciliation and review.


- [x] Rule 49A notice, record, set-down, written-argument, fee/poverty and attorney-specific responsibility regression batch passed Lean in [run #52510507100](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52510507100), commit `25be1145498762fc8410799935de1bfadb0b44eb`. The source/legal-consistency and exact provenance Pages check passed in [run #52510567587](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52510567587), commit `214dfde34f89c6df582421b6df2da5e04874f336`. Later documentation-only Pages checks are running; no additional model declarations were added in this test batch. Rule 49A remains Partial.


### Rule 50(4)(a)–(b) — numerical set-down windows and respondent fallback

The current Rule 50 set-down model previously encoded the appellant's 40-day and respondent's pre-expiry 60-day windows as bare propositions. It also applied the notice/address particulars only to the appellant route, despite subrule (4)(b) permitting the respondent to apply “in like manner”. Replaced the boolean timing facts with elapsed-day fields and encoded the appellant's ≤40-day window and respondent's <60-day window. The respondent route now also requires that the appellant has not applied and that the same notice-to-all-parties and representation-sensitive address particulars are satisfied. Added two theorems deriving these exact conditions from the integrated predicate. Sole source: supplied Rule 50(4)(a)–(b) text in Uniform-Rules-of-Court.md; the current-version note already in CURRENT_RULE_SOURCE_BASELINE.md confirms the retained 40-day appellant and optional respondent fallback. No new source introduced. Code commits cd456c5a862f8314746641e1df9a2fb52353e999 and 6ae3507d5c7ead206cffb75c888dd4f14e10a7dd; provenance refresh 21b5770e99ab97c7ec85d8d05505e0b3b5c7d96f; exact-count guard update f4e54536488873405580529f48abfe9a68306605. Validation pending.


- [x] Rule 50(4)(a)–(b) appellant/respondent set-down timing and the respondent's “in like manner” notice/address obligations passed the integrated Lean build in [run #52511102435](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52511102435), commit `6ae3507d5c7ead206cffb75c888dd4f14e10a7dd`. Exact 3,095-declaration provenance and source/legal-consistency checks passed in [run #52511177395](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52511177395), commit `f4e54536488873405580529f48abfe9a68306605`. Rule 50 remains Partial; its remaining prosecution/lapse timing, cross-appeal deadline edges, current/historical source reconciliation, other exceptions and independent review remain open.

## 29 December 2026 — Rule 50 prosecution, cross-appeal and hearing allocation extension

**Status: In progress — validation pending.**

Extended the Rule 50 model beyond the previously completed subrule (4) set-down window work. The new source-bounded model covers:

- the 60-day period to prosecute the appeal and the deemed-lapse consequence where it is not prosecuted;
- automatic prosecution of a duly noted cross-appeal when the main appeal is prosecuted;
- the cross-appeal's 20-day post-lapse application to the registrar for a hearing date, including the consequence of failure to apply within that period;
- the registrar's subrule (5)(a) gate against assigning a hearing date before Rule 50(7)(a)–(c) compliance;
- the 40-day minimum between receipt of the hearing-date application and hearing, subject to written consent of all parties to an earlier date;
- at least 20 days' written set-down notice to the parties and originating clerk; and
- reciprocal set-down effect for pending appeals and cross-appeals.

**Source boundary:** only the supplied Rule 50 text at Uniform-Rules-of-Court.md:5042–5165 and the current-version summary already present in docs/CURRENT_RULE_SOURCE_BASELINE.md were used. No source was added.

**Code commit:** 8160d1d2ffea59e717b5cee474fe31d8e4e018d2. Thirteen declarations were added at the end of lean/RuleSpecificModels.lean, preserving the existing source-line references. The provenance index and exact-count guard have been updated to 3,108 declarations. The Rule 50 row in the master matrix now records the added semantic coverage.

**Validation:** Lean compilation, unfinished-proof/axiom guard, exact provenance validation and Pages checks are pending for the new commit sequence. No claim of successful validation is made yet.

**Remaining Rule 50 work:** verify the exact current and historical branches for record copies, record formatting/content/certification, formal-document omission, party-agreed omissions, special-case records, heads-of-argument deadlines/copies, urgent directions and all exceptions; add integrated positive/negative/boundary date tests; reconcile amendment/version evidence; and obtain independent legal review. Rule 50 remains Partial.

## 29 December 2026 — Rule 50 record delivery and omission extension

**Status: In progress — validation pending.**

Added 11 declarations in commit acf9f235745847ffd05a4e712a76d0f4c0256c41. The new current-version record model distinguishes the GN R.6975/2025 e-Justice filed-and-served copy from the offline two-registrar-copy route, and requires registrar-requested additional copies for each judge above two. It also models completeness, indexing, certification and retained record formatting. A separate record-omission model captures the merits exception for formal documents, the no-bearing/written-consent/signed-and-filed conditions for other omissions, the court's power to call for the full original record, and the exclusive-point-of-law special-case route by party agreement.

**Source boundary:** the supplied Rule 50 text at Uniform-Rules-of-Court.md:5042–5165 and GN R.6975/2025 already directly listed in AMENDMENT_REGISTER.md and summarised in CURRENT_RULE_SOURCE_BASELINE.md. No new source introduced.

The provenance index and exact declaration guard have been updated to **3,120 declarations**. The new Lean and Pages workflows are pending; the preceding Rule 50 prosecution/hearing model's Lean workflow passed on commit 8160d1d2ffea59e717b5cee474fe31d8e4e018d2. Rule 50 remains Partial. Outstanding work includes historical copy/version reconciliation, detailed copy-count and format negative/boundary tests, heads-of-argument deadlines/copies, urgent directions, amendment-chain proof, integrated date regressions and independent legal review.

## 29 December 2026 — Rule 50 heads of argument and urgent-direction extension

**Status: In progress — validation pending.**

Commit 5259976af2dc2a58b68dd8b46022b73c2a3a0d10 adds eight declarations. The model now captures the appellant's 15-day and respondent's 10-day heads/authorities deadlines; the three additional registrar copies for each party only when e-Justice is unavailable; and the Judge President's discretionary urgent-treatment direction, requiring consultation with the parties and specification of disposal time and manner.

**Source boundary:** supplied Rule 50 text at Uniform-Rules-of-Court.md:5042–5165 and the GN R.6975/2025 overlay already included in the repository's source documentation. No source introduced.

The exact declaration guard and provenance index are updated to **3,128 declarations**. Lean and Pages validation are pending for this latest addition. Rule 50 remains Partial pending validation, integrated deadline/copy-count negative tests, complete current/historical amendment reconciliation, remaining source proof and independent legal review.

## 29 December 2026 — Rule 50 semantic precision correction

A source-fidelity review identified two over-strong encodings in the latest Rule 50 extension. The heads-of-argument model had treated the absence of an e-Justice copy requirement as a prohibition on voluntarily lodging additional copies, and required exactly three copies offline. It now imposes the source-supported minimum of three additional copies when e-Justice is unavailable and imposes no prohibition on additional copies when it is operational. The formal-document omission model now also requires non-merits formal documents to be omitted, while retaining the express exception for documents affecting the appeal merits. Added the corresponding theorem and refreshed provenance. Commit: ab751cc0c188ffad089b6a52249e4dd10e5fae76. The exact declaration count is now 3,129. Lean and Pages validation are pending. This correction does not close Rule 50.

The first Lean validation of the formal-document-presence refinement failed because five existing record-omission fixtures had not initialised the new field. All five fixtures now explicitly state whether the formal document is present; the legal predicate is unchanged. Correction commit: 9081b032abb9426f0fe267ef76c3d7f9b78bc25f. Re-run Lean validation is pending.

## 29 December 2026 — Rule 50 record-format, omission and urgent-direction adversarial refinement

A further source-fidelity pass refined the Rule 50(7) record format to clearly typed A4 standard paper and double spacing; refined the other-omission consent condition to require signature by or on behalf of the parties and filing with the incomplete record; and extended the urgent-direction model to include the time and manner of appeal prosecution as well as disposal. Added positive and negative Rule 50(9) deadline/copy witnesses and an urgent-direction negative witness. The follow-up Lean run identified tuple-projection and minimum-versus-exact-copy mismatches; these were corrected in commits 24f9ba29afd69821714b80c8ab5aa83ab98eaac2, deda78087a874590cdaf020592be4ff4e4bb34f6 and a7396d72d876bbceb8bdd9add70db9429a4feb2f. The three-copy offline condition is a minimum, not an exact prohibition on additional copies. Current exact declaration inventory remains 3,129. Latest Lean validation is pending; previous attempts and their failures are retained here rather than erased. Rule 50 remains Partial.

## 29 December 2026 — Rule 49A(1)(c) historical/current version boundary

Added a version-tagged historical routing model in commit 286bfef23d2736b5692c7daf7a6ff620b86070f2. It preserves the supplied Rule 49A(1)(c) Witwatersrand Local Division route before 30 January 2026, distinguishes the Judge President's full-court direction from the provincial-division referral route, and prevents the historical routing obligation from being carried into the current version under the GN R.6975/2025 current-version summary already documented in the repository. Added positive historical branch witnesses and negative current-version/wrong-division cases. No source beyond Uniform-Rules-of-Court.md and the existing GN R.6975 source documentation was used.

The provenance inventory and exact-count guard are updated to **3,135 declarations**. The semantic register and master matrix now record the historical/current disposition. Lean and Pages validation are pending. Rule 49A remains Partial pending complete statutory exception/version reconciliation and independent review.

## 29 December 2026 — Rule 49A routing proof correction

The first Lean run for the six-declaration historical/current routing model failed because `rw` did not reduce the version-indexed match in three theorem proofs. The model predicate and test cases were not rejected; the proof scripts were using a rewrite tactic that did not expose the match. Replaced those rewrites with explicit `simpa` reductions under the version equality and a named historical branch hypothesis. Correction commit: 792bb9c2bbbbc9ecbf79f89d8ae6c63465362945. Revalidation is pending. No declaration count or provenance names changed; inventory remains 3,135.

## 29 December 2026 — handover-count reconciliation

The prior conversational handover cited a 720-unit source register (394 accepted / 326 unresolved), a historical 676-row generator input and a 93-row ActRule crosswalk (75 awaiting exact active-module mapping). Those exact artefacts and identifiers are not present in the live repository tree or searchable repository text: no ActRule crosswalk, 720-unit register or 676-row generator input was found. They are therefore retained as **unverified handover figures**, not imported as facts or silently substituted into the current project inventory. The live repository's authoritative delivery sequence is M0–M9 followed by A1–A8; its M0 object index covers 91 Rule identifiers, 38 active forms, 123 amendment rows and nine Division indexes. M0 remains In progress; the M0 exit gate is not met. Continue using the canonical plan/matrix and keep the prior counts unresolved until their exact source artefacts can be identified within the authorised project scope.

## 29 December 2026 — Rule 49A(1)(b) express statutory dependency

Added a three-declaration gate in commit 478ce20cb1a97efedc447a3833d73351b58c4607. The amended Rule 49A(1)(b) makes the section 315(3) full-court electronic-record route subject to Criminal Procedure Act section 316(5)(b). The model now requires that condition as an opaque premise only when the full-court route is invoked; it does not import or invent the contents of the external Act. Positive, negative and non-applicable-route examples are included. The current-source baseline now records GN R.6975/2025 §9(b)'s deletion of Rule 49A(1)(c), and the historical-routing model preserves that provision only before 30 January 2026. Provenance and exact-count guard are updated to **3,138 declarations**. Lean and Pages validation are pending. Rule 49A remains Partial because the external statutory condition and remaining statutory exceptions are unresolved under the authorised source boundary.

## 29 December 2026 — Rule 51 current-version implementation and provenance

A current-version Rule 51 extension added 11 declarations in commit fd1837fc191cdf0c28816a31fdb6feeff10508af. It models the Judge President's hearing day and eligible set-down actors; legal-representative versus DPP responsibility for the record; written argument by both appellant and DPP within registrar-set periods, with Rule 49A(2)(b)–(c) applied mutatis mutandis; four simultaneous hard copies only when e-Justice is unavailable; both recipients for section 309C(9) notice; the mutually agreed shorter-notice exception; and the incarcerated-appellant hard-copy route. The new declarations have been added to the provenance index in commit 72d206382784e0b6a5112b2bc11ce2fbbc2f5a36. The exact Lean inventory is expected to be **3,149 declarations**; Lean and Pages validation are pending. Rule 51 remains Partial pending full clause/version audit and independent review.

## 29 December 2026 — Rule 51 provenance de-duplication correction

The first Rule 51 provenance refresh appended a second block for declarations already indexed in the existing current-appellate and Rule 53 module groups. The Pages consistency check correctly detected a duplicate declaration entry. Removed the redundant block in commit d6b668b42aedc6d85e9659731c59ba06abf0b67e; the existing source-line entries remain and cover the Rule 51 declarations, including the incarcerated-appellant theorem. No Lean code or declaration count changed; the inventory remains 3,149. Pages validation is rerunning. This is a provenance-index correction, not a change in legal model scope.

## 29 December 2026 — Rule 51 section 309C hand-delivery and proof-of-receipt completion

Source review of the supplied Rule 51 text and the already documented GN R.6975/2025 amendment identified an omitted alternative: Rule 51(5)(b)(i) still permits hand-delivery to both the appellant/legal representative and DPP/designated person, with proof of receipt marked on a copy retained by the registrar. The substituted (5)(b)(ii) e-Justice/email route did not displace (i). The current model had incorrectly required e-Justice/email in all cases, excluding the retained hand-delivery route. Added two fields, restored the alternative route, added a theorem requiring registrar-retained receipt proof, and added positive/negative hand-delivery plus numeric 10-day/shorter-agreement tests. Code commit ea9dd7eeec502d1a5f14b90184067f09a8614786. Provenance lines were refreshed across RuleSpecificModels and the exact declaration guard is now **3,151** (provenance commit ce6acc0aa7b529c7fd1d94af0459cd7d3d94d1e6; guard commit aea806d0f0500fd38afa415d9952894ecd178fa5). Lean and Pages validation are pending. This is a substantive correction to Rule 51 current-version coverage; Rule 51 remains Partial.

## 29 December 2026 — Rule 51 integrated and historical compliance gates

A further Rule 51 code increment added an integrated current-version predicate and theorem requiring the set-down, record-responsibility, written-argument, notice-service and section 309C dimensions to hold together. It also added explicit historical pre-2026 set-down and representation-sensitive record-responsibility theorems. Code commits 6fee0c5e7517c9765f3808639d6892cc14bd1983 and 9de3217009af59a3e8af46a1fd350d2a92442ba5; the subsequent hand-delivery correction remains under validation. Provenance was reconciled in commit 242c734bfea52c7a673060699704d8b81422d715 and the exact count guard raised to **3,155** in e2765ce49e577f3054b1995862ff676e29f57ac2. Rule 51 remains Partial.

## 29 December 2026 — Rule 52 section 319 full-record/default branch

Added a four-declaration supplement in commit 6d59b887732ff01aeaef6a933b6e98b2553b8d6d. It now distinguishes the full-record default where appellant and State have not agreed to abbreviate; the agreed, sufficient and certified abbreviated-record path; the SCA's retained whole-record call-up power; and the obligation to transmit the whole record when called for. The existing six-copy sections 316/318 route is unchanged. Provenance and exact-count guard are updated to **3,159 declarations**. Lean and Pages validation are pending. Rule 52 remains Partial pending historical source/version proof, all copy/fee exceptions and independent review.

## 29 December 2026 — Rule 52 fixture correction and provenance validation

The first Lean attempt on commit da1454f1d1d2130d8caf34c840d33112ae96e46a failed because three existing Rule 52 record fixtures had not initialised the newly added `abbreviatedRecordUsed`, `questionArisesAsToInabilityToPay` and `appellantReceivesCopiesWithoutFee` fields. Commit 3114d06bbc621f94c86f94a36118b166f3a25cc9 completed those fixtures and added positive/negative abbreviated-record and poverty/free-copy boundary tests. Exact provenance, source consistency and Pages checks passed in [run #52519079492](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519079492). The corrected Lean build is pending in [run #52519279027](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519279027). The exact inventory remains **3,162 declarations**. Rule 52 remains Partial.

## 29 December 2026 — Rule 52 copy-fee fixture proof correction

The first Lean run after adding the explicit poverty/free-copy predicate failed in two positive fixtures because `simp` did not unfold the nested `Rule52CurrentAppellantCopyFeeCompliant` definition. The fixtures already supplied the required fee-paid facts; the proof scripts now unfold both predicates explicitly. Correction commit: 9a86252b8938ecc32ce400ef93e0885c6b3ecabf. Revalidation is pending. No declarations changed; the exact inventory remains 3,162.

## 29 December 2026 — Rule 52 provenance line refresh

The Pages audit correctly detected that the Rule 52 current-model field additions had shifted downstream Rule 53 declaration locations by nine lines. Refreshed all **297** RuleSpecificModels provenance line references against the current source file in commit f330fb05f58a9f1b8bfea249390f89a3e7dee91f. No declaration names or counts changed; inventory remains 3,162. Pages revalidation is pending.

## 29 December 2026 — Rule 52 discretionary poverty-copy correction

A source-fidelity review found that the first Rule 52 poverty model forced a free copy whenever the registrar determined inability to pay. The rule confers discretion: the appellant may pay the prescribed fee or receive a no-fee copy if the registrar grants it; any poverty determination/free-copy grant must be final. The predicate now permits both routes and separately proves that a free-copy grant requires a final registrar determination. Code commit e10ea035f83e57792e3d39017f1554c5628ecf34; provenance commit 080af713808eda289ab3c84c84da49d8795e95f9; exact-count guard 3,163 in 5a56ef5ed5ccd4a93fe0fc8d727c7bb73cf7895c. Lean and Pages validation are pending. Rule 52 remains Partial.

The discretionary poverty-copy correction passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52519932147](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519932147). Exact provenance/Pages validation is still running; no Pages success is claimed yet.

## 29 December 2026 — Rule 53(5)(a) opposition-notice recipient precision

The supplied operative Rule 53(5)(a) says the opponent must deliver the notice of intention to oppose **to the applicant**. The existing `oppositionNoticeDelivered` field did not encode the recipient and could be satisfied by delivery to an unspecified person. Renamed it to `oppositionNoticeDeliveredToApplicant` and made the validity predicate and the 15-day extraction theorem depend on that exact proposition. No external source was introduced; the sole legal source is `Uniform-Rules-of-Court.md`, Rule 53(5)(a), within the repository's source documentation. Code commit b2c903f6792e356d58d05efd1dfe66d076c21420; provenance index remains exact, no declaration count change. Lean run #52520580845 is in progress. Rule 53 remains Partial: full historical amendment-chain reconciliation, comprehensive exception/boundary tests and independent review remain outstanding.

**Validation disposition:** Lean build and unfinished-proof guard passed in [run #52520580845](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52520580845). Exact source/provenance, legal consistency, Pages and browser checks passed in [run #52520696385](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52520696385). The recipient-specific change is validated; Rule 53 remains Partial for the separately listed legal/source/review gaps.

## 29 December 2026 — Rule 54(5) Circuit Court registrar-office exception

Source-to-model review found that the Rule 54(5) registrar-office issue requirement is expressly limited to superior courts **other than a Circuit Court**. The existing predicate required `issuedFromRegistrarOffice` unconditionally and therefore overconstrained the Circuit Court route. Added `courtIsCircuitCourt` and changed the condition to `courtIsCircuitCourt ∨ issuedFromRegistrarOffice`; existing non-Circuit Court fixtures explicitly set the new field to false. Added a Circuit Court positive witness with no registrar-office issue and a negative non-Circuit Court witness on the same facts. Sole source: GN R.7531/2026 Rule 54(5), already recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; no external source introduced. Code commit 0771ac0db18f07c3faae28a28e36169984d1ed9c; provenance commit e7fa763763459dd347ed771182a3a17a4d45cfe6; exact Lean inventory guard **3,164** in b20c655de565f0801a7383b9b5272db78d7d9bd7. Lean and Pages validation pending. Rule 54 remains Partial; complete service-method/return edge cases, form consistency and independent review remain outstanding.

## 29 December 2026 — Rule 54 / Form 16B 39-field alignment

Added a six-declaration alignment model in `lean/ScheduleFormCatalogue.lean` (commit 91474e891d23081617a38dbe912d0c8f050dfa90). It links the exact 39-field Form 16B catalogue to the operative Rule 54 subpoena predicate; requires completion of court/case/witness/production/rights/contact/receipt/return sections; applies guardian details only for child witnesses; applies substitute-service and affixing return details only for those methods; and explicitly requires a separate DPP contact supplement plus a separate audiovisual-coordinator contact supplement when court-authorised, because the Gazette form lacks those labelled fields. Ten positive/negative witnesses cover baseline validity, missing DPP contact, authorised audiovisual contact, substitute service, affixing and child-witness details. Provenance commit ef88dd338657a80c52ea4d4fa4a6627f34334e04; exact-count guard 3,169 in 4c2138b8fee56176b6a9d19840adb357d9dd1659. Lean and Pages validation pending. This formalises the source mismatch; it does not resolve the Rules Board/legal interpretation question or complete every Rule 54 return/service edge.


## Rule 53(3)(c) — conditional transcription-cost allocation

A source-to-predicate audit found that the current 2026 Rule 53 model required the applicant to bear transcription costs and required those costs to be costs in the cause even where no transcription costs had been incurred. The supplied Rule 53(3)(c) text says “The costs of transcription, if any”, making the allocation conditional. Added an explicit `transcriptionCostsIncurred` trigger and made both allocation consequences conditional on that trigger. Added a positive no-cost example, a positive incurred-cost example, and separate negative examples for failure to allocate either consequence. The exact source is only `Uniform-Rules-of-Court.md`, Rule 53(3)(c), within the repository's source documentation; no additional source was used.

Code commit: `4b631333cdc1041cbfc3c734bd1fb8dff19e553b`. Provenance refresh: `bb9ee4c1cec7a7df7d1c278a2bc177995e090e37` (1,181 RuleSpecificModels line references refreshed). Exact declaration guard: `08fdfccfb59a5bc4f5c35ea0d01b19e1c920a95f`, now 3,165 named Lean declarations across seven modules. The preceding 3,163-declaration Lean build passed in [run #52519932147](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52519932147); validation of this increment is pending. Rule 53 remains Partial.

## 29 December 2026 — Rule 54 Form 16B proof correction

The first Lean build for the new Form 16B alignment model found two proof/fixture defects: the current Rule 54 subpoena type includes an explicit Circuit Court applicability field, which the fixture omitted, and the DPP-supplement theorem destructured one conjunction too many. Added `courtIsCircuitCourt := False` to the High Court fixture and corrected the projection. Commit adb2c924fd7cecc9ac5d6b80ffc9daa808c1a5da. No declarations changed; the inventory remains 3,169. Revalidation is pending.

## 29 December 2026 — Rule 54 discretionary powers and core branch tests

Corrected two permissive provisions that had been represented as mandatory outcomes: the section 121 committed-for-sentence clause is now a power to bring the person up at any criminal-business sitting, and the section 149 venue-change clause is a court discretion to make an order, not a requirement that an order actually be granted. Added 13 positive/negative witnesses for DPP/private indictment issuer and delivery-cost routes, section 121 listing, section 149 application, unpaid contempt fine warrant, witness request for original, agreed electronic-copy transmission, and the Circuit Court exception. Code commits 87b3d2f49eb66a880b556c518b8091e5e0655b53 and 01deaeb48dba0da7353f0e92f288f4eeefd9f04f. ScheduleFormCatalogue provenance refreshed in a09b37d2a0003fed2d545bade3c0a8f6729200a3. Lean/Pages validation pending. No new declarations; inventory remains 3,169.


- [x] Rule 53(3)(c) now conditions the applicant-borne / costs-in-the-cause consequences on transcription costs actually being incurred. Four executable examples cover no costs, compliant incurred costs, and each missing allocation. The 3,172-declaration seven-module Lean build passed [run #52521737359](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521737359); exact provenance and Pages/source checks passed [run #52521908067](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521908067). The next Rule 54 amendment-model increment is in validation runs [#52521946089](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521946089) and [#52521952172](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52521952172).

## 29 December 2026 — Rule 53 current record-access channel proofs

Added three theorems to the current Rule 53 model: email fallback requires a chosen service address where e-Justice access is unavailable; hard-copy fallback requires both copy availability and payment of the prescribed charge where neither e-Justice access nor a chosen email address is available; and the applicant's return of necessary record portions must use an allowed channel (e-Justice when operational, otherwise email or hard copy). Added positive/negative examples for all registrar access routes, unpaid hard-copy charge, failed e-Justice delivery, and each return route. Source boundary: the repository's documented GN R.6975/2025 Rule 53(3)(a)–(b) overlay only. Code commit db2a54b80a56897f527de6674b16736128a3eb46. Seven-module Lean build and unfinished-proof guard passed in [run #52522409027](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52522409027). Current exact inventory: **3,175 declarations**. Rule 53 remains Partial pending full historical amendment-chain reconciliation, comprehensive cross-rule exceptions and independent legal review.


## Rule 56(1)–(2) — optional police service and criminal-evidence cross-application

A source-to-model audit identified that the original Rule 56(1) predicate encoded the police-officer service route as though it were mandatory whenever a Rule 54/55 process or document existed. The source says such process or document `may` be served by a section 329 police officer. Added an explicit `policeOfficerServiceSelected` state and changed the predicate so that only when this optional route is selected must the document be within Rules 54/55 and the server be a qualifying police officer. Added positive and negative examples proving that non-selection remains valid, selection is constrained to eligible process, and an unqualified server is rejected. Added direct examples for Rule 56(2): Rule 39 subrules (16)–(19) and (21) apply to criminal proceedings, while the cross-application predicate is not triggered for non-criminal proceedings. The sole legal source is `Uniform-Rules-of-Court.md`, Rule 56(1)–(2), and the referenced Rule 39 provisions already present in that same source document. The section 329 statutory definition is not expanded or supplemented; it remains an opaque qualification in the model. No external source was introduced.

Code commits: `58b5a0880bf8e52be0d1eb740a32d0073fef45dd` and `ca326017518c8f6ca1149e9b1604fe759b2ca6bd`. No named Lean declarations were added; regression witnesses are examples. The structure gained one explicit route-selection field. The seven-module Lean build passed in [run #52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729). The Pages/provenance check is still blocked by the separate incomplete Rule 55 provenance group; Rule 56's source locations have been refreshed. Rule 56 remains Partial pending the full Rule 39 cross-reference audit, amendment-chain proof and independent review.

## 29 December 2026 — Rule 55 all-eight-subrule formalisation

Expanded the former four-declaration partial model to cover all eight Rule 55 subrules. Added issuer/location conditions for Provincial Division registrar, Circuit Court registrar, magistrates' court clerk and judge's clerk; the Attorney-General/deputy witness endorsement exception; issue irrespective of whether the sitting date has been appointed; arrest/bail issuer; common process date/signature/endorsement/sheriff-direction formalities; warrant-list transmission at closing; the Provincial Division's discretionary execution-process power after records deposit; unpaid contempt-fine particulars/warrant; immediate circuit-town fine returns with every prescribed data item; and the multi-district clerk duty. The fine-return warrant date is conditional on an actual warrant, while paid-without-warrant status remains mandatory. Added 21 positive/negative witnesses. Code commits 0e8fa08285cd9a96645589d3d19e2f6026843d3e, 2c16526b40582908a7973560c533cfde2f1d92d4, cdd6b15b7e2c4cd13e0dac56ba6fc32f5e08de6e and 11b654b621f54926f70867ccde11b17d88b10e2f; provenance commit 7bdebc465acef08fc1d8cdafd5bfc8795bfafcd4; exact-count guard 3,177 in 8daf80b8250279679c8e025e939e92c4a3ded2c8. Lean/Pages validation pending. Rule 55 remains Partial pending full source-chain/current-law proof and independent review.

**Rule 55 validation disposition:** the eight-subrule Circuit Court process model, common date/signature/endorsement/sheriff-direction requirements and conditional fine-return warrant date passed the seven-module Lean build in [run #52523140748](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523140748). Exact declaration provenance, source consistency, Pages and browser checks passed in [run #52523413110](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523413110). Current inventory: **3,183 declarations**. Rule 55 remains Partial pending full historical source chain, local circuit practice interactions and independent review.

## 29 December 2026 — Rule 55/56 Lean validation

The complete Rule 55 eight-subrule model and 21 positive/negative branch witnesses passed the seven-module Lean build and unfinished-proof/axiom guard in [run #52523140748](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523140748). Rule 56's optional police-service selection and criminal-only Rule 39 subrule cross-application witnesses passed in [run #52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729). The exact declaration inventory is now **3,183**; the source/provenance/Pages gate is pending on the corrected exact-count commit. Rules 55 and 56 remain Partial for source-chain, residual cross-reference and independent legal review.


## Rule 56(1)–(2) — optional police service and criminal-evidence cross-application

The original Rule 56(1) predicate encoded the police-officer service route as though it were mandatory whenever a Rule 54/55 process or document existed. The source says such process or document may be served by a section 329 police officer. Added an explicit `policeOfficerServiceSelected` state and changed the predicate so that only when this optional route is selected must the document be within Rules 54/55 and the server be a qualifying police officer. Positive and negative examples establish that non-selection remains valid, selection is constrained to eligible process, and an unqualified server is rejected. Rule 56(2) tests confirm that Rule 39 subrules (16)–(19) and (21) apply to criminal proceedings and are not triggered for non-criminal proceedings. The section 329 qualification remains opaque; its statutory contents were not imported. Sole source: `Uniform-Rules-of-Court.md`, Rule 56(1)–(2) and the referenced Rule 39 provisions. No external source introduced. Code commits `58b5a0880bf8e52be0d1eb740a32d0073fef45dd` and `ca326017518c8f6ca1149e9b1604fe759b2ca6bd`. Lean passed [run #52523126729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523126729); refreshed Rule 56 provenance and the combined Rule 55–58 source inventory passed Pages validation in [run #52523729469](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523729469). Rule 56 remains Partial pending the full Rule 39 cross-reference audit, amendment-chain proof and independent review.


## Rule 57(3) and (5) — qualified evidence and patient-disclosure safeguard

The source-to-model audit found two material omissions. First, subrule (3) qualifies supporting affidavits with “as far as possible”; the previous predicate treated familiar-witness and medical-practitioner affidavits as unconditional. The revised model records whether each category of evidence can be obtained, requires the relevant affidavits and report contents when it can, requires disclosure of a familiar witness's relationship or interest where applicable, and requires a psychiatrist/appropriately expert practitioner where one is available and practicable. Medical reports now separately account for recent examinations, observed facts, nature/extent/probable duration and reasons, and the opinion on capacity to manage affairs. Second, subrule (5) permits withholding the purpose and nature of the application only where the curator has consulted a medical practitioner and is satisfied disclosure would be detrimental to the patient's health. The predicate now requires both conditions on the withholding branch. Positive and negative tests cover the evidence-possible and evidence-unavailable branches, relationship/interest disclosure, expert availability, and consultation/detriment before withholding.

Sole source: `Uniform-Rules-of-Court.md`, Rule 57(3) and (5), within the repository's source documentation. No external authority was introduced. Code commit: `23d46c214ce4f711aaa1b67383baff96fec1129e`. Provenance refresh: `bd1f205c4520212459a94094ff0e5a99c41cba39`. Exact declaration guard: `3360ff2ab3807282859530235089a6ce13aee822`, 3,184 declarations across seven modules. Lean passed [run #52523947967](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523947967); provenance and Pages checks passed [run #52524283612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524283612). Rule 57 remains Partial: subrules (4), (8)–(11), (13)–(15) and (17), full court discretion, remaining procedural safeguards, historical source chain and independent review remain open.

## 29 December 2026 — Rule 57 cross-model boundary tests and source reconciliation

Added a shared fixture and 21 positive/negative witnesses for the detailed Rule 57 curator, Master, hearing, final-order, curator bonis and release structures, plus four initial-application and 15-day release tests. The existing qualified-evidence and patient-consultation refinement remains in force. The seven-module Lean build passed [#52523947967](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52523947967); exact provenance, source consistency and Pages checks passed [#52524283612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524283612). Inventory: 3,184 declarations. Rule 57 remains Partial pending complete Gazette page-image/amendment-chain proof, cross-structure exception audit, current-law confirmation and independent review.


- [x] Rule 57 initial-application and release-application boundary tests were added after the earlier 3,184-declaration validated state; the seven-module build passed in [run #52524423219](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52524423219). Two further named declarations in the criminal/tariff module are now included in the exact source inventory; current count is 3,186. Exact provenance/Pages validation for this count is pending.

## 29 December 2026 — Rule 58 conditional interpleader and defendant-stay correction

A source-to-predicate audit corrected four Rule 58 distinctions. First, the interpleader notice is a permissive power where the applicant faces two or more adverse claims, not a mandatory act. Second, stake security is conditional on the type of claim: money is paid to the registrar; a deliverable thing is tendered or secured; immovable title deeds are lodged if available, together with the transfer-document undertaking. Third, claimant particulars require a service address within 25 kilometres, specified simultaneously, and an email address where available. Fourth, the claimant-default bar and court remedies are powers, not mandatory outcomes, and the stay applies to a defendant-issued notice unless the court orders otherwise on application. Added three named predicates and corresponding proof boundaries. Source limited to `Uniform-Rules-of-Court.md`, Rule 58(1)–(7), and the existing Rule 6 reference in that same source documentation. Code commit `191f663d72c47b6b971c116095a46b36962ca6b8`; Rule 57 release follow-up commits `78df9a8264cc1f13457055ff788e7b1e9fc28d16`, `a08d9d0f67b9262ed376adb07692c8e61536f06`, `21008c330cb36de7143fa24b03bf8dadb6727fc4` and `2d7af3d827e905fb09848a1ca68a5974a1ddb99f`. The integrated seven-module Lean build passed in [run #52525509249](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52525509249). Current inventory: **3,191 declarations**. The Pages checker found a stale Rule 57A source line after the Rule 58 insertions; refreshed 583 RuleSpecificModels provenance references in `bb96f7e973814385dc70af35ede18280ec7b6898`; the subsequent Rule 57(13) and Rule 50 additions were indexed and line-reconciled; exact declaration provenance, source consistency, Pages and browser checks passed in [run #52526640112](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52526640112). Rule 58 remains Partial pending full historical source-chain, cross-rule and independent review.


## 29 December 2026 — Rule 50(4)(a)–(b) address particulars corrected to source

A direct comparison with the supplied Rule 50(4)(a)–(b) text found that the current model had imported an email-address condition not stated in Rule 50, and its represented-appellant branch did not require the appellant's own full residential and postal addresses. The source requires the appellant's full residential and postal addresses in all cases, plus the address of the attorney if represented; subrule (4)(b) allows the respondent to apply “in like manner”, carrying the same particulars. Removed the email-specific model fields from the Rule 50 structure, added explicit facts for the appellant's full residential/postal addresses and conditional attorney address, and applied that exact requirement to both appellant and respondent applications. Added two theorems deriving the required address particulars from each application route. Rule 49A's separate email-address model was not changed.

**Sole source:** `Uniform-Rules-of-Court.md`, Rule 50(4)(a)–(b), lines 5042–5165. The existing source summary was used only as an index; no external source was introduced. Code commit: `5da984e4a012c99589d789518fdc33932cd2aa83`. Provenance refresh: `269f03ae934650d917ee33a287752a6a097def3a`. Exact seven-module declaration inventory: **3,195**; exact-count guard update: `d88f806b6023d7ada08bbaf276d481cb21ec4b8d`. Lean and Pages validation pending. Rule 50 remains Partial; complete clause/version reconciliation, exception coverage, integrated timing tests and independent review remain outstanding.

## 29 December 2026 — Rule 54 indictment workflow completeness

Added a canonical positive fixture and a named theorem deriving the six core consequences of an indictment being presented: writ issuance and direction to the sheriff; notice endorsement/annexation; court/session/time particulars; delivery of the writ, indictment and notice to the sheriff; and copies for each accused. Added negative regression witnesses rejecting omission of each of the four separately testable notice/delivery/copy requirements. The fixture deliberately keeps the Rule 54(1) writ issuer separate from the Rule 54(3)–(4) trial-notice and sheriff-delivery actors; no unsupported identity constraint has been added.

**Source boundary:** GN R.7531/2026, GG 54757, Rule 54(1), (3)–(4), as recorded in the repository amendment register and source baseline. No external authority added. Code commits: `efd04edbb1cb0a82504a9aa62aa765aee7d3a33c` and proof correction `1f12809bd1898c1146c0ca8d76092de7902ee435`. Provenance commit: `4260be826c89dab7bca0b4664cf95303934d979e`; exact declaration guard: `4b2872745a287ec440c9db4bfd513f011c420c18`; inventory: **3,197**. Pages/provenance/count validation passed [#52528760036](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52528760036). Seven-module Lean validation is pending in [#52528868035](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52528868035). Rule 54 remains Partial.

## 29 December 2026 — Rule 54(10) discretion corrected

The source says an application to change the place of trial may be made on notice by/on behalf of the DPP or accused, and the court may then make an appropriate order. The earlier predicate bundled the court's power into the application's validity condition, obscuring the distinction between a procedurally valid application and the court's discretionary decision. The model now separates (i) application validity (notice and authorised applicant) from (ii) an actual court order, which is optional and permitted only where an application exists and the court has the relevant power. Added a named valid-but-declined fixture, a theorem deriving the application requirements, and five positive/negative witnesses including refusal to make an order and an order without authority.

**Sole source:** GN R.7531/2026, GG 54757, Rule 54(10), as recorded in the repository's source documentation. Code commit `66057a8816a8b8d0d3cccfeac8d17a007e7470a3`; provenance `bf03b295fffa4e9f28673727597528418698bd91`; exact-count guard `5903fc6e09d07313576a1f426edef1c8e7d24123`; inventory **3,199**. Pages/provenance/count checks are pending for this increment; Lean run #52529177770 is queued. Rule 54 remains Partial.

## Rule 54 validation disposition — 29 December 2026

The Rule 54 indictment workflow and section 149 change-of-trial-place discretion corrections are validated. Lean passed in [#52529452309](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52529452309). The exact declaration count (3,199), provenance inventory, source consistency, Pages and browser checks passed in [#52529684965](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52529684965). Two intermediate validation defects were corrected before this disposition: the Form 16B fixtures were updated for the new discretionary-order field, and 148 shifted ScheduleFormCatalogue provenance references were refreshed. Rule 54 remains Partial; the full GN R.7531 page-image/exception audit, service-return edge cases, Rules Board interpretation of the Form 16B contact mismatch and independent practitioner review remain open.


## 29 December 2026 — Rule 58 clause-level correction and regression expansion

A second Rule 58 source-to-predicate pass found that several existing propositions were encoded in the wrong logical direction: permissive powers were being treated as mandatory exercise rather than permissions whose exercise is confined by statutory conditions. Corrected the interpleader-notice power, claimant-default bar and Rule 58(6) court powers to gate the power itself. Added the applicant's underlying liability and two-or-more adverse-claim facts; registrar-directed security steps for a deliverable thing; registrar custody of money until claims are decided; applicant-available title deeds; the required notice calls/date/purpose and accompanying affidavit; claimant service acceptance at the physical address and email where available; the full default-bar scope; and the existing-action condition for joining a claimant as defendant. Corrected the no-particulars branch so a claimant cannot satisfy the in-time flag without actually delivering particulars.

Sole source boundary: `Uniform-Rules-of-Court.md`, Rule 58(1)–(7) and the Rule 1 “court day” definition in that same document. The source itself says only court days count for periods expressed in days; the 15-day Rule 58 periods remain 15 court days. No outside source was added. Code commits: `d2ee0c59f6d0679424add3eecddb9114778a767a`, `23ca5dd9de1076326c6d827a31693ec3701bb9b5`, `085f9a4425ff8e7cf3f0f3432d3a4232ff22406e`, `76ffe6c830f6f2d1ee561c4f3f017c27b7664b69`, `a76d59f91602aeda4a06ca1a3b00708bec28b48d`, `db7d7cd2b92ad235d40044c2f7a8eadb5870d3fc` and `1097fb25cf1150b8a9a264dde4042e76fe1d92bc`. Provenance refreshed across all seven Lean modules in `4249003e1e3b74e6bf3cc483e074e77fd610ebfe`; exact declaration guard is 3,201 in `c7b452a24664aaafecb7982df4b9794a55821284`.

Validation status: Rule 58 build/regression validation is pending for the latest source commit. Earlier intermediate builds failed on syntax/fixture-field mismatches during this correction; those failures were inspected and the source was corrected. Do not treat an intermediate failure as a passing result. Rule 58 remains Partial until the latest integrated Lean run and source/provenance/Pages checks pass, and the remaining historical source and legal-review tasks are completed.

## 29 December 2026 — Rule 59 cross-division recognition; Rule 58 integrated repair

Rule 59(3) now has an explicit, bounded recognition requirement: the translator is deemed sworn for all High Court divisions only within the admitted language pairs, and the admitting registrar must notify the other registrars and furnish the translator's address. A named theorem derives all three requirements; a negative witness rejects admission without cross-division recognition. The existing Rule 59 model continues to require the specified language pair, court satisfaction, the recent qualified-translator certificate or alternative proof, admission/enrolment, the prescribed oath before commencing work, and judicial endorsement.

The same integrated audit exposed a Rule 58 defect in the RuleSpecificModels branch: the execution fixture had stale field names, two negative notice examples disabled the very notice trigger they were meant to test, the claimant-default and joinder tests referenced obsolete field names, and the 15-day theorem selected the wrong conjunct. Corrected the field references and test triggers, indexed the interpleader fixture in provenance, and corrected the theorem projection.

**Validation:** seven-module Lean build passed [#52531774898](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52531774898). Exact provenance, source consistency, Pages and browser checks passed [#52531750126](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52531750126). Exact inventory: **3,200** declarations. Rule 58 and Rule 59 remain Partial pending full clause/version audit, complete adversarial coverage and independent legal review.


## 29 December 2026 — Rule 59 oath and competency-route refinement

Expanded Rule 59(4)'s oath/affirmation from a single generic undertaking into explicit source components: translator subscription; capacity as translator of the High Court of South Africa; faithful/correct translation to best knowledge and ability; translation into an official language from an admitted language; oath before a judge of the admitting division; and judicial endorsement of fact, date and signature. Preserved the alternative competency route under Rule 59(2) and added a positive witness showing that other proof to the court's satisfaction can satisfy competency without the written certificate/examination route, plus negative witnesses for each oath component.

Sole source: `Uniform-Rules-of-Court.md`, Rule 59(1)–(4), lines 5735–5775. The amendment annotations in that same source identify the stated 1997 and 2023 substitutions; they are recorded as supplied source annotations, not as independently verified Gazette materials. No source outside the repository's Uniform Rules source documentation has been added. Code commits: `dde635a5fb83c2881ae69f11851d02798d6819cd` and `7a28b85a2c9f7f024d36a1af62027bf45a5e1265`. Rule 59 remains Partial pending historical source proof, full registrar-notification timing coverage, cross-rule integration and independent legal review.

Current Lean declaration inventory: **3,204** across seven modules. The provenance index now contains a dedicated Rule 58 group and the Rule 59 translator fixture within the Rules 59–61 group. The exact-count guard is set to 3,204. Latest source/provenance validation is pending; prior Pages failures were caused by the new Rule 58 fixture being placed under the wrong rule-specific provenance group and by the stale exact-count guard. These were corrected; no external source was added.

## 29 December 2026 — Rule 60 alternative translation discretion corrected

The Rule 60(3) alternative-translation route was previously represented as though the court had to admit an alternative translation whenever an exception ground existed. The source makes admission discretionary. The model now treats the exception grounds, the alternative translator's competence and certification of correctness as conditions on an actual admission, rather than as a trigger compelling admission. Rule 60(1) compliance now permits either the ordinary sworn-translation route or an actually admitted, lawfully qualified alternative route. Added positive and negative witnesses for no-sworn-translator availability, the ordinary sworn route, missing alternative certification and absence of an exception ground. The parallel Rule 60 effect model in TrialAndRemedialModels was corrected to preserve the same discretion.

**Source:** supplied Rule 60(1)–(3) transcription in `Uniform-Rules-of-Court.md`, lines 5776–5792; no external source introduced. Code commits `bb3a8744175eab4e18b511dd3545aa057f7cf7f3` and `ac61278dcd197c486447638c2f404acfdc0410f5`; provenance commit `6033a6c66de90b71879e7de20816becae9f43f73`; exact-count guard is 3,204. Seven-module Lean build passed [#52532389445](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52532389445). The duplicate cross-group Rule 58/59 provenance rows were removed; exact provenance, source consistency, Pages and browser checks passed [#52534588612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52534588612). Rule 60 remains Partial.

## 29 December 2026 — Rule 61 interpretation-cost trigger corrected

The Rule 61(3) cost predicate previously applied the party-requested official-language cost consequence without requiring that interpreter services had actually been employed, and did not separately identify whether the evidence was given in an official language. The model now gates both cost branches on actual interpretation service, separates the official-language evidence condition from the representative's request, and preserves the court's power to order a different allocation. A named theorem derives the party-cost/default-order alternative; a second theorem proves that no interpretation-cost duty is triggered when no service was employed. Positive/negative witnesses cover no service, party-paid cost, court-ordered alternative allocation and failure to allocate the party cost when required.

**Source:** supplied Rule 61(1)–(3) transcription in `Uniform-Rules-of-Court.md`, lines 5793–5810; no external source introduced. Code commit `087a1de0040b55d8718c522e3412b39a55e2b754`; provenance `a657483f711b2eff7512c62dd53a2534bfeab3bd`; exact-count guard `6aaa71c83374d1ad0eb9258b7d29b5bc97a5f87c`; inventory **3,205**. Seven-module Lean passed [#52534525436](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52534525436); exact provenance, source consistency, Pages and browser checks passed [#52534588612](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52534588612). Rule 61 remains Partial.

## 29 December 2026 — Rule 62 CI repair and Rule 54 follow-through

The previously failing Lean build exposed a Rule 62 negative witness placed before the declarations it referenced. Moved the witness below the Rule 62 model and fixture declarations (commit `6ffccd6a1ed1cdb61d8ab67f1add4ddf2a1d971b`). The Pages legal-coverage check also exposed a missing Rule 62 source link and a duplicated declaration-count line in the provenance index; repaired both and recorded the exact source heading at `Uniform-Rules-of-Court.md#L5813` (commit `bd445c6acc4046a7ffd66095ee5a13815df9391b`). The prior failed Lean run was #52535421955; the prior Pages run was #52535480365. New CI triggered by these repairs is pending. No completion claim is made.

Rule 54/Form 16B work remains in the ledger above: exact 39-field catalogue alignment, separate DPP contact supplement, conditional audiovisual-coordinator supplement, and conditional child-witness/substitute-service/affixing detail. The earlier six-declaration alignment commit is `91474e891d23081617a38dbe912d0c8f050dfa90`; its provenance/count follow-ups are recorded in the relevant commit history. These changes still require a clean full Lean and Pages run before being marked validated.
The follow-up Pages run #52535951444 passed the Rule/source consistency stage but exposed a stale exact Lean inventory guard: actual 3,207 declarations versus guard 3,206. Updated the guard to 3,207 in commit `e743f54d86ceaea6a47fb18136dea3e03abe7d3e`. The Rule 62 source link and TrialAndRemedialModels line references are now current. Re-run of Pages validation is pending; the Rule 62 Lean build passed in #52535776161 and the broader Lean run #52535805182 also passed.

## 29 December 2026 — Rule 62 reproduction and paper-quality branch

Rule 62(2) now represents the supplied transcription's express deeming route for reproduced documents: a reproduction may satisfy the typewritten requirement where it is clear and legible and on suitable paper, rather than being forced through the permanent-ink route. The model separately requires legibility, good-quality paper, A4 and one-sided format for non-exhibit/non-facsimile documents. Added a positive reproduction witness and negative witnesses for unsuitable reproduction paper and failure of the good-quality-paper condition. Existing applicant/plaintiff five-day collation/index tests remain intact.

**Source:** supplied Rule 62(1)–(7) transcription in `Uniform-Rules-of-Court.md`, lines 5811–5845; no external source introduced. Code commits `39607d3a21f3b4d8b1abb4a837a8e9ea1788ed03`, `56f9b8313d4bd8912013963921f26bab71d157ce` and fixture-order correction `d4497b9497ca61187cdf477cd110754b67f90824`; provenance commit `ba6e313f2d836ed44feaf8772a9d4ff5eb42437e`; exact-count guard `e743f54d86ceaea6a47fb18136dea3e03abe7d3e`; inventory **3,207**. Seven-module Lean passed [#52535805182](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52535805182); exact provenance, source consistency, Pages and browser checks passed [#52536181606](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52536181606). Rule 62 remains Partial.
The Rule 54/62 matrix and outstanding-boundary updates were then checked by the full Pages pipeline, including exact Lean provenance, source consistency, static-site checks and Playwright browser acceptance: [run #52536360411](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52536360411) passed. No branch or pull request was created. The project remains incomplete; the 11-stage completion plan and its remaining source-reconciliation, semantic, historical-version, form, directive, negative-test and independent-review gates remain controlling.


## Rule 64 — destruction eligibility versus discretionary authorisation — 29 December 2026

- [x] Reconciled the operative Rule 64 sentence against the existing model: the destruction power is confined to a matter not adjudicated and not withdrawn, after three years from the last filing, subject to the Archives Act.
- [x] Added the document-scope conditions expressly present in the Rule: the documents must have been filed in the registrar's office and must relate to the qualifying matter.
- [x] Separated the registrar's power to authorise destruction from the registrar's actual exercise of that discretion. Eligibility does not itself authorise or compel destruction.
- [x] Added positive and negative witnesses for the three-year threshold, adjudication, withdrawal, Archives Act compliance, registrar-office custody, matter relationship, and non-compulsion of authorisation.
- [x] Updated declaration provenance and the exact-count guard to 3,215 declarations across seven modules.
- [ ] Await and inspect the seven-module Lean build and exact provenance/Pages/browser checks for the Rule 64 commit; repair any failure before proceeding.
- [ ] Continue the M4 Rule 64A–71 audit, then return to the earliest unclosed M1–M3 clauses. Rule 64 remains Partial pending full source/version, cross-reference, historical and independent legal review.


## Rule 64A — criminal-record archival transfer — 29 December 2026

- [x] Removed the earlier weak duplicate transfer structure so there is one canonical Rule 64A scope model.
- [x] Made the mandatory trigger explicit: the record must be minutes of evidence or proceedings in a criminal case, the case must have been disposed of, and 30 years must have elapsed after disposal.
- [x] Added positive and negative witnesses for in-scope records, non-criminal records, undisposed cases, the pre-30-year boundary, and failure to transfer after the full trigger.
- [x] Updated the declaration provenance and exact-count guard to 3,214 declarations across seven modules.
- [ ] Await and inspect the Lean build and Pages/provenance/browser checks for commit d0d19b1; no pass is claimed before completion.
- [ ] Continue Rule 65–71 clause audit, then reconcile the earliest unclosed M1–M3 clauses. Rule 64A remains Partial pending exact elapsed-time computation, full Archives Act source proof, archive custody workflow and independent review.


## Rule 65 — remove weak duplicate and complete appointment consequence — 29 December 2026

- [x] Removed the two-declaration ForeignCommissioner / CommissionerEligibleForOtherDivisionEnrolment stub. The detailed Rule65CommissionerAppointmentAndNotice model is now the sole operative Rule 65 model.
- [x] Added the express consequence that a person duly appointed by a Division for taking affidavits outside the Republic thereby becomes a commissioner of the High Court, in addition to the existing cross-Division enrolment entitlement.
- [x] Preserved the prospective bar on newly appointing a person resident within the Republic and the registrar's circulation of each appointee's name and address to registrars of all other Divisions.
- [x] Added a theorem deriving the High Court commissioner status from the appointment and purpose conditions; updated positive/negative fixtures.
- [x] Refreshed Rule 65 declaration provenance and exact inventory guard to 3,213 declarations across seven modules.
- [ ] Validate the complete seven-module Lean build and Pages/source/provenance/browser pipeline; repair any failures before proceeding.
- [ ] Rule 65 remains Partial pending source-version/historical appointment transition reconciliation and independent review. No external source has been added; the sole source remains Rule 65 in Uniform-Rules-of-Court.md.


## Rule 66 — consolidate writ-duration model and test statutory qualification — 29 December 2026

- [x] Removed the duplicate two-declaration generic ExecutionWrit/WritRemainsExecutable stub; retained Rule66WritPrescriptionStatus as the sole source-specific model.
- [x] Preserved all three express conditions: a writ issued for judgment, judgment not satisfied in full, and the condition imposed by the source's express cross-reference to section 11(a)(ii) of the Prescription Act, 1969.
- [x] Added positive and negative witnesses for non-issued writs, satisfied judgments and failure of the incorporated statutory condition.
- [x] Refreshed all TrialAndRemedialModels provenance line references and exact declaration counts; repository inventory now 3,211 declarations across seven modules.
- [ ] Validate the integrated Lean and Pages/source/provenance/browser pipelines; repair any failures before proceeding.
- [ ] Rule 66 remains Partial: the referenced statutory provision is named by the Rule but its text is not included in the Uniform Rules source documentation; its legal content is therefore opaque and is not imported. The exact condition, source/version proof and independent review remain open.


## Rule 68 — permissive disbursements and numeric taxation deadline — 29 December 2026

- [x] Corrected Rule 68(1)'s in forma pauperis service condition. The earlier model incorrectly required necessary service disbursements to be recovered whenever they existed. The source says such disbursements may be recovered, not that they must be recovered. The model now permits non-recovery and rejects recovery where no necessary service disbursement exists; the service fee itself remains prohibited.
- [x] Replaced the opaque boolean for the Rule 68(3)(b) taxation request period with an elapsed court-day count. A request is timely when no more than 90 court days have elapsed after the sheriff's account was rendered.
- [x] The court-day basis is grounded solely in Rule 1's definition within the same Uniform-Rules-of-Court.md source document, which directs that only court days be included in computation of time expressed in days under these Rules.
- [x] Added positive and negative regressions for optional disbursement recovery, recovery without a necessary disbursement, the service-fee prohibition, and the 90/91 court-day boundary.
- [x] Refreshed RuleSpecificModels provenance and exact declaration guard to 3,214 declarations across seven modules.
- [ ] Validate Lean and the full Pages/source/provenance/browser pipeline; repair any failures before proceeding.
- [ ] Rule 68 remains Partial: tariff-item catalogue proof, every conditional tariff charge and exception, historical/current rate transition proof, and independent review remain outstanding. No source beyond the Uniform Rules document and its own annotations has been introduced.


## Rule 69 — scale exclusivity, work categories and permissive reservation fees — 29 December 2026

- [x] Added a claimed-scale trigger and require exactly one of Scale A, B or C, at the source's respective R375, R750 or R1,125 per quarter-hour rates. A claimed scale fee with no selected scale or multiple selected scales is rejected.
- [x] Enumerated all six Rule 69(8) item 3 work categories: preparation before hearing; pre-trial/case-management conferences; drafting/setting affidavits, pleadings, heads and other necessary documents; necessary consultations; necessary perusal; and inspections in loco/in situ/otherwise. Each category triggers quarter-hour charging.
- [x] Made first-day opposed-application fees require the inclusive preparation, consultation and same-day appearance treatment; retained the minimum one-hour rule for unopposed applications.
- [x] Corrected reservation fees from mandatory timing outcomes to a permissive claimed-fee model. A claimed fee now requires the source's cancellation-charge, trial/opposed-application and party-instance conditions; the amount is numerically capped at a full first-day fee for cancellation within two days and two-thirds for three to seven days. Claims beyond seven court days are rejected.
- [x] Added positive/negative regressions for all three scales, absent/multiple scale selection, item 3 work charging, opposed and unopposed appearance conditions, reservation-fee eligibility and the 2/7/8-day boundaries.
- [x] Refreshed Rule 69 provenance and exact declaration inventory to 3,215 declarations across seven modules.
- [ ] Validate the complete Lean and Pages/source/provenance/browser pipelines; repair any failure before proceeding.
- [ ] Rule 69 remains Partial pending full line-item tariff proof, remaining exceptions, historical/current tariff reconciliation and independent review. The source boundary remains the Rule 69 text and inline amendment annotations in Uniform-Rules-of-Court.md; no external authority added.


### Rule 69 — further appearance and multiple-practitioner closure

The Rule 69(8)(1)(a) trial appearance condition is now separately triggered and requires the day fee to include preparation, consultation and appearance on the same day. The unopposed application route now requires both the minimum one-hour charge and quarter-hour charging units. The Rule 69(8)(3) predicate covers all six enumerated work classes. Added a theorem deriving quarter-hour charging from any of those work classes and positive/negative regressions for trial appearance content, unopposed minimum/unit charging, and multiple-practitioner authorisation/directed-scale requirements. Sole source remains Rule 69(1), (2), (7) and (8) in Uniform-Rules-of-Court.md, including its inline amendment annotations. No external source introduced.


## Rule 70(3B)–(4) — inspection, opposition, due notice and hearing notice — 29 December 2026

- [x] Added a structured Rule 70(3B)–(4) model with exact 10-court-day inspection and opposition windows, prior arrangement, normal business hours, availability on one or more days, Form 26 substantial compliance, and objection particulars/reasons.
- [x] Encoded Rule 70(4)'s requirement that due Rule 70(3B) notice must always have been received before taxation proceeds.
- [x] Encoded the distinct exceptions to the additional 10-court-day hearing notice: written consent to taxation in absence, failure to give notice of intention to oppose, and writ/post-writ bills. Where no exception applies, the notice must state date, time, place and the right to be present.
- [x] Constrained proceeding in a party's absence to a party who delivered opposition notice and then failed to appear. Contradictory opposition and failure-to-oppose facts are rejected.
- [x] Added positive/negative tests for inspection length, opposition deadline, due notice, the hearing-notice exception, contradictory opposition status and absence proceeding.
- [x] Added theorems deriving the 10-day inspection and opposition requirements and the hearing-notice rule.
- [x] Updated exact declaration inventory to 3,222 declarations across seven modules.
- [ ] Validate the full Lean and Pages/source/provenance/browser pipelines; repair any failures.
- [ ] Rule 70 remains Partial pending the remaining subrules (1)–(10), all tariff sections A–F and item-specific exceptions, historic transition rules and independent review. Sole source remains Rule 70 and Rule 1 in Uniform-Rules-of-Court.md; no external authority added.


## Rule 70(5)–(5A) — tariff discretion, wasted costs and misconduct — 29 December 2026

- [x] Modelled tariff departure only where the case is extraordinary or exceptional and strict adherence would be inequitable.
- [x] Required the specified time, complexity, nature of subject matter, amount in dispute and other relevant factors to be considered for the Rule 70(5)(b) items.
- [x] Modelled wasted costs as discretionary and conditional on the taxing party or attorney failing to appear or the bill being withdrawn; required consideration of appropriate facts and circumstances.
- [x] Modelled a de bonis propriis order only where wasted costs are granted, the attorney is ordered to pay and appropriate circumstances exist.
- [x] Modelled all three Rule 70(5A)(d) misconduct responses: expulsion with completion in absence; adjournment and referral to a judge in chambers for taxation directions; or adjournment with written report to a judge in chambers. Contempt proceedings require the judge's direction and are held in chambers.
- [x] Added positive/negative regression cases for tariff departure, factor consideration, wasted-cost triggers, personal costs, referral and contempt pathways.
- [x] Updated exact declaration inventory to 3,227 declarations across seven modules.
- [ ] Validate full Lean and Pages/source/provenance/browser checks; repair any failures.
- [ ] Rule 70 remains Partial pending Rules 70(1)–(10) remaining details, copying/printed-form provisions, multi-attorney entitlement, page-count rule, all tariff sections A–F and historic rate transitions, and independent review. Sole source remains the supplied Rule 70 text and its inline annotations in Uniform-Rules-of-Court.md.


## Rule 70(1)–(3A), (6)–(9) — taxation scope, indemnity, VAT, copying and page rules — 29 December 2026

- [x] Formalised the bill jurisdiction gate: attorney services in the attorney's capacity, litigious work, tariff subject to Rule 70(5), and exclusion where another officer is empowered to tax.
- [x] Preserved the pre-promulgation mandate transition: prior taxation provisions continue for work done or to be done pursuant to a mandate accepted before the relevant promulgation.
- [x] Constrained the taxing master's call for books, documents, papers or accounts to material considered necessary to enable proper determination of a taxation issue.
- [x] Formalised the Rule 70(3) necessary/proper indemnity threshold and exclusions for over-caution, negligence, mistake, special advocate fees, special witness/other-person charges and unusual expenses against the opposing party, preserving the source's "save as against the party who incurred the same" qualification.
- [x] Made VAT addition conditional on VAT being chargeable on the relevant item.
- [x] Prohibited allowance of unnecessary duplication in advocate briefs; copying fees under Rule 70(6)(b) require a document reasonably required for proceedings; copying charges must be disallowed to the extent reasonably reducible by printed forms.
- [x] Formalised Rule 70(8): where more than one attorney was necessarily engaged, each is remunerated under the tariff for the work necessarily done by that attorney.
- [x] Formalised Rule 70(9): except First Schedule forms, a page must contain at least 250 words; each four figures count as one word. Added boundary tests at 246 words plus 16 figures (passes) and 246 words plus 15 figures (fails).
- [x] Added seven named Lean declarations, positive/negative regression tests and a provenance section with exact source and line references. Exact declaration inventory updated to 3,234 across seven modules.
- [ ] Validate the integrated Lean build and full Pages/source/provenance/browser pipeline; repair any failures.
- [ ] Rule 70 remains Partial: tariff items and rates, every conditional tariff charge/exception, historical/current rate transition proof, full Rule 70(1) mandate transition interpretation and independent review remain outstanding. Sole source remains Rule 70 and its inline annotations in Uniform-Rules-of-Court.md; no external source introduced.


### Rule 70 integrated-build correction — 29 December 2026

- [x] First build exposed a duplicated field-name suffix in the immediately preceding Rule 70(5A) model; corrected the structure field to match its predicate and fixture references.
- [x] Removed an invalid DecidableEq derivation from the new Rule 70 structure because its fields include propositions.
- [x] Corrected the Rule 70 wasted-cost theorem to project the first component of the conjunction, preserving the additional requirement that appropriate facts and circumstances were considered.
- [ ] Confirm the latest integrated Lean run and repair any remaining build errors before treating this Rule 70 increment as validated.

- [x] Integrated seven-module Lean build passed in [run #52546529784](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52546529784), commit dbe79821386f40c1cbaab69a0f20ecd878a314a3. The Rule 70(5A) field-name and wasted-cost theorem projection corrections are included in that validated build. Rule 70(1)–(3A), (6)–(9) remains Partial pending independent source review and the outstanding tariff/version work.


## Rule 70(10) — historical tariff date transitions — 29 December 2026

- [x] Replaced the unformalised historical rate-transition boundary with a date-indexed classification of tariff treatment by the date the act was performed.
- [x] Encoded the source's 70% increase for acts after the 10 March 1989 commencement date, 100% increase for acts after the 1 November 1991 commencement date, and exclusive R974 tariff treatment for acts after 1 July 1993.
- [x] Added six exact-date and first-day-after boundary theorems, including the 1 July 1993 boundary where the prior 100% period still applies on that date and the R974-only treatment begins after it.
- [x] Updated provenance and the exact declaration guard to 3,242 declarations across seven modules.
- [ ] Validate the integrated Lean build and Pages/source/provenance/browser pipeline.
- [ ] Rule 70 remains Partial: the appended tariff's item-by-item rate and charge proof, source-version reconciliation and independent legal review remain outstanding. No source outside Rule 70 and its inline annotations in Uniform-Rules-of-Court.md has been introduced.


## Rule 70 appended tariff — fixed-rate item catalogue — 29 December 2026

- [x] Added typed item and charging-unit identities for fixed tariff items in Sections A–D and F.
- [x] Recorded all fixed rates in cents, avoiding floating-point representation: R417/R130 quarter-hour units; Section B page rates R168/R417/R168; Section C R84 per page and R417/R130 per quarter-hour; Section D R7 per A4 page, R417/R130 per quarter-hour and R2 per upload page; Section F R828 per warrant and R208 per reissue.
- [x] Added source-exact Lean theorems for all 29 fixed-rate item/role combinations and all 28 charging-unit assignments.
- [x] Did not invent a tariff entry for the source's ellipsis at Section D item 4. Variable, discretionary, percentage, actual-cost and conditional entries are not misrepresented as fixed rates.
- [x] Updated exact declaration inventory to 3,248 across seven modules and indexed exact source line references.
- [ ] Validate the integrated Lean and Pages/source/provenance/browser pipelines.
- [ ] Remaining tariff work: Section A item 10 Rule 69 cross-reference; Section A item 11 travel/waiting and conveyance; Section D item 3 telephone charges and item 5 testimony; Section D item 6 Rule 67A uplift; Section E items 1–3 including percentages, certification, denial and minimum fees; full amendment/current-rate reconciliation; independent review. No external source added.


## Rule 70 appended tariff — variable and bill-of-costs conditions — 29 December 2026

- [x] Formalised Section A item 11 travel/waiting remuneration: necessary time, taxing-officer fairness/reasonableness discretion, attorney/candidate quarter-hour caps, and necessary reasonable conveyance.
- [x] Formalised Section D item 3 telephone charges as actual cost plus attorney R140 or candidate attorney R43 for every five minutes or part; added minute-unit rounding and arithmetic regressions.
- [x] Formalised Section D item 5 testimony expenses as fair, reasonable and duly incurred where witness fees are allowed; preparation fees require a court order or consent of all interested parties.
- [x] Formalised Section D item 6's 15% uplift only where a Rule 67A(4)(a) costs order exists and the increase is allowed at taxation.
- [x] Formalised Section E item 1's 11% bill-drawing fee with the source's taxed/untaxed base distinction and required bill preparation, necessary copies and settlement attendance.
- [x] Formalised Section E item 2's additional progressive 11%/6%/3% taxation-attendance bands and the first/second R10,000 caps.
- [x] Formalised Section E item 3 certificate requirements for third-party bill drafting; conditional refusal to tax; denial of items 1 and 2 only on the source's party-and-party bill defects plus a strictly greater-than-20% item-count or total-amount threshold; and the R322 minimum for each of items 1 and 2.
- [x] Added regression tests for five-minute rounding, attorney/candidate exclusivity, travel caps, phone arithmetic, witness preparation, the 15% uplift, taxation fee conditions, exact 20% boundary and minimum fee.
- [x] Updated exact Lean declaration inventory to 3,253 across seven modules.
- [ ] Validate the integrated Lean build and Pages/source/provenance/browser pipelines; repair any failures.
- [ ] Rule 70 remains Partial: independent item-by-item audit of the complete tariff transcription, Section A item 10 cross-reference and Section B note precedence, amendment/current-rate proof (including the 2025 tariff changes), omitted entries and independent legal review remain outstanding. The source's ellipsis at Section D item 4 is deliberately preserved, not filled by inference. No external source introduced.


## Rule 70 tariff — Rule 69 cross-reference and Section B notes — 29 December 2026

- [x] Formalised Section A item 10: attorney appearances and other advocate functions under the Legal Practice Act use the Rule 69 tariff.
- [x] Formalised Section B Note 2 precedence: where an attorney performs work listed in Section B, the Section B tariff applies and the Rule 69 tariff does not apply to that work.
- [x] Formalised Section B Note 1: the number of dispatched letters and total amount charged must be specified; individual particulars need not be itemised; if correctness is disputed, the underlying papers must be available for inspection by the opposing party and taxing officer.
- [x] Added positive and negative tests for tariff precedence, missing letter totals and disputed-letter inspection.
- [x] Updated exact declaration inventory to 3,257 across seven modules.
- [ ] Confirm the integrated Lean build for this increment and complete Pages/source/provenance checks.
- [ ] Rule 70 remains Partial pending full item-by-item tariff source audit, current-rate amendment reconciliation and independent legal review. No external source introduced.


## GN R.6753/2025 — current Rule 70 tariff overlay — effective 28 November 2025

- [x] Added a separately versioned replacement tariff; the 4 July 2025 base tariff remains preserved for historical analysis.
- [x] Encoded GN R.6753 fixed rates for Sections A, B, C, D and F, the revised D3 telephone rates, and the Section E minimum fee of R350 per item.
- [x] Updated the Rule 70 travel/waiting caps, telephone calculation and E1/E2 minimum-fee checks to use the selected tariff version.
- [x] Added a source-exact theorem for all 29 fixed-rate item/role values, both telephone rates and the E1/E2 minimum fee, plus versioned positive/negative regressions.
- [x] Preserved the source-confirmed Section D4 ellipsis as a deleted/omitted item; no fee or description was invented.
- [x] Updated exact declaration inventory to 3,262 across seven modules and refreshed all affected RuleSpecificModels provenance line references.
- [ ] Validate the integrated Lean build and full Pages/source/provenance/browser pipeline.
- [ ] Rule 70 remains Partial pending independent source-image review of the complete GN R.6753 tariff, exact amendment/version reconciliation for every tariff item, and independent legal review. Only the GN R.6753 source facts already recorded in AMENDMENT_REGISTER.md and CURRENT_RULE_SOURCE_BASELINE.md are used.


## Rule 70 — Section E percentage-fee arithmetic and proof repair — 29 December 2026

- [x] Repaired the versioned July 2025 / November 2025 tariff regression proof strategy. The prior simplification did not consistently reduce the base tariff's fixed-rate helper after introducing the version selector; a first attempt using decide was invalid for structures containing proposition-valued fields. Restored proposition-aware simp proofs with the base-rate helper explicitly unfolded.
- [x] Integrated Lean build passed after the proof repair in [run #52551505248](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52551505248), commit e457f5decb680f424ec7cd94d18996e8e0e522e0.
- [x] Added exact Section E item 1 and item 2 percentage arithmetic. Item 1 is represented as 11% of the source-defined fee base; item 2 is represented as 11% of the first R10,000 or portion, 6% of the next R10,000 or portion, and 3% of the balance.
- [x] Used hundredths of a cent as the exact output unit so the model does not invent a rounding convention absent from the source. Added evaluations at zero, both R10,000 bracket boundaries and immediately after each boundary.
- [x] Integrated Lean build passed with the percentage arithmetic in [run #52551643020](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52551643020), commit ac771884fa84d29a9d6254c62b6ed59600174c19.
- [x] Added all three declarations to docs/LEAN_MODEL_PROVENANCE.md, refreshed RuleSpecificModels line references, and updated the exact seven-module declaration guard to 3,269.
- [ ] Final Pages/source/provenance check for the 3,269-declaration update; a previous Pages run failed only because the new provenance group lacked a Markdown source link. That link has since been corrected; the rerun is pending.
- [ ] Rule 70 remains Partial. Still outstanding: independent source-image review of the complete GN R.6753/2025 tariff, exact amendment/version reconciliation for every item, further negative and boundary tests, integrated cross-rule tariff checks and independent legal review.
- [ ] No source outside the existing source documentation in this repository was added. The Rule 70 calculations rely on Section E of Uniform-Rules-of-Court.md and the already-recorded GN R.6753/2025 source facts in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


## Rule 70 — Section E fee calculations integrated into compliance predicate — 29 December 2026

- [x] Extended the Rule 70 tariff condition record to carry the Section E item 1 attorney-fee base and claimed fee amount, and the Section E item 2 total bill amount and claimed taxation-attendance fee amount.
- [x] The integrated compliance predicate now rejects an item 1 amount unless it equals exactly 11% of the correct base (taxed fees allowed or untaxed fees charged, selected by the source condition).
- [x] The integrated compliance predicate now rejects an item 2 amount unless it equals the exact progressive 11% / 6% / 3% calculation over the first R10,000, next R10,000 and remaining balance.
- [x] Added negative regressions for an item 1 amount one hundredth of a cent above the calculated value and an item 2 amount one hundredth of a cent below the calculated value.
- [x] Refreshed all RuleSpecificModels provenance line references. The seven-module declaration inventory remains 3,269; the exact-count guard remains 3,269.
- [x] Lean validation for the integrated compliance predicate and new negative regressions passed in [run #52553496809](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52553496809), commit 4b3f949594a26345f6f568b1a4be14c6913a892b; and [run #52553683139](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52553683139), commit 5cc298cd1248ff619840953f11b37f6825825096. The later Rule 71 Schedule catalogue also passed in run #52554071811.
- [ ] Rule 70 remains Partial. Complete item-by-item amendment proof, source-image verification, remaining tariff exceptions, cross-rule consistency and independent legal review remain outstanding.
- [ ] The only legal source basis is Rule 70 and its appended tariff in Uniform-Rules-of-Court.md, together with GN R.6753/2025 facts already present in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md. No new authority has been added.


## Rule 71 — separate statutory repeal routes and complete Schedule row inventory — 29 December 2026

- [x] Replaced the compressed single statutory-origin boolean with the two separate source routes: rules made under a law repealed by section 46 of the Act; and rules made under section 43(2)(a), as substituted by section 11 of the Supreme Court Amendment Act, 1963.
- [x] Kept the provincial/local division proceedings scope and the appended-Schedule exception as separate conditions.
- [x] Added positive and negative regression cases for each statutory route, the Schedule exception, rules outside the provincial/local division scope, rules outside both statutory-origin routes, and failure to mark an in-scope unsaved rule as repealed.
- [x] Enumerated all 40 preserved Schedule rows printed in the supplied source across Transvaal, Orange Free State, Cape Province, Natal, Eastern Cape and Griqualand West. Grouped ranges remain single source rows; no historical rule text or missing dates/notices have been inferred.
- [x] Added exact row-count and uniqueness theorems for the 40-entry catalogue.
- [x] Updated Rule 71 source provenance and the exact seven-module Lean declaration inventory to 3,273.
- [x] Integrated Lean build passed in [run #52554071811](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554071811), commit 4e41a554c9f14d332ee1409729ae09b9afdd4b45.
- [ ] Rule 71 remains **Partial**: instrument-by-instrument proof of the historic Schedule entries, reconciliation of the Schedule's 1966/1991 amendments and the 2023 substitution, and independent legal review remain outstanding.
- [ ] Source boundary: Rule 71 and its appended Schedule in Uniform-Rules-of-Court.md and the amendment annotations already present there. No external authority or new source has been introduced.


## Rule 71 — Schedule-backed repeal exception — 29 December 2026

- [x] Replaced the free-standing preservation boolean in the Rule 71 repeal scope with an optional value of the exact 40-constructor appended-Schedule type.
- [x] Added a membership predicate and a theorem establishing that every Schedule constructor occurs in the source-extracted preserved-entry list.
- [x] The repeal trigger now tests absence of an enumerated Schedule entry; a preserved entry is no longer represented by an ungrounded boolean.
- [x] The Schedule catalogue remains 40 source rows and is proved duplicate-free.
- [x] Integrated Lean validation for the Option-backed Schedule exception and exhaustive membership theorem passed in [run #52555448185](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52555448185), commit a4ac2663ff190cd70a83c009772cb8a35eb48d52. The preceding attempt failed because the proof did not unfold list membership; the proof was corrected to simplify against the explicit list.
- [ ] Rule 71 remains Partial pending primary-source proof of every historical Schedule entry and its amendments, plus independent legal review. The typed Schedule catalogue is a transcription index, not a reconstruction of the historical rules.
- [ ] No source beyond Rule 71 and its appended Schedule in Uniform-Rules-of-Court.md has been added.

## Rule 70 — Section E item 1 base-source equality — 29 December 2026

- [x] Added separate numeric values for attorney fees as charged in an untaxed bill and attorney fees allowed on taxation.
- [x] The item 1 fee base must now equal the charged-fee amount when the bill is untaxed, or the allowed-fee amount when taxed, before the exact 11% calculation is accepted.
- [x] Added positive coverage for both taxed and untaxed routes, plus separate negative regressions for an incorrect source base and an incorrect percentage amount.
- [ ] Integrated Lean validation is running in [run #52554806266](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554806266) and [run #52554866428](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52554866428). The latter covers the Rule 70 E1 base equality and mismatch regressions.
- [ ] Rule 70 remains Partial; full tariff item/version proof and independent legal review remain outstanding.
- [ ] Source boundary remains Rule 70 and its appended tariff in Uniform-Rules-of-Court.md, with GN R.6753/2025 facts only as already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


## Rule 70 — Section E minimum-fee enforcement and regression repair — 29 December 2026

- [x] Kept the Section E item 1 and item 2 percentage calculations exact in hundredths of a cent, and enforced the GN R.6753/2025 minimum fee of R350.00 separately for each of items 1 and 2 in the final claimed-amount fields.
- [x] Added a current-version positive regression showing both items meet the R350.00 minimum when their percentage bases are zero, and a negative regression rejecting an item 1 claim one cent below the minimum.
- [x] Corrected the Lean regression proofs to unfold the two exact percentage functions as well as the versioned minimum; earlier CI failures exposed stale test field names and incomplete simplification, not a source ambiguity. The stale field names have been removed from the current source.
- [x] Refreshed RuleSpecificModels declaration provenance; exact seven-module inventory remains 3,275 declarations. No new declaration was introduced by the regression correction.
- [ ] Integrated Lean build for the corrected minimum-fee regressions is running after commit 5aaa95421999446f3400c9ded69d4cf94f771b18; provenance refresh is commit eb0fc9b2bf23c647dc7c0737dea1ff06a2308e8d.
- [ ] Rule 70 remains Partial. Outstanding: exhaustive item-by-item review of the full GN R.6753/2025 tariff against its Gazette page images; exact source/version mapping for every item and exception; all remaining negative/boundary tests; cross-rule fee interactions; and independent South African procedural-law review.
- [ ] Source boundary: Section E items 1–3 in Uniform-Rules-of-Court.md and the GN R.6753/2025 tariff facts already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md. No source has been added beyond the repository's existing source documentation.


## Rule 70 — exact item 1 and item 2 charges, including minimums — 29 December 2026

- [x] Replaced whole-cent fee fields with hundredths-of-a-cent amounts, avoiding an unstated rounding rule.
- [x] Enforced the exact item 1 charge as the greater of the 11% calculated fee and the applicable minimum fee (R322 under the base tariff; R350 under the November 2025 overlay).
- [x] Enforced the exact item 2 charge as the greater of the progressive 11%/6%/3% calculation and the applicable minimum fee.
- [x] Coupled the item 1 and item 2 fee-claim flags to the corresponding bill-drawing and taxation-attendance conditions. Item 2 now also requires item 1, as the source says it is charged in addition to item 1.
- [x] Added positive/negative tests for taxed and untaxed item 1 bases, fee-base mismatch, percentage mismatch, item 2 calculation mismatch, and both tariff-version minimums.
- [x] Integrated Lean build passed in [run #52557058213](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557058213), commit 5aaa95421999446f3400c9ded69d4cf94f771b18.
- [ ] Rule 70 remains Partial pending full item-by-item amendment reconciliation, source-image proof of the complete tariff, remaining discretionary/conditional tariff cases, cross-rule checks and independent legal review.
- [ ] Sole source basis: Rule 70 and its appended tariff in Uniform-Rules-of-Court.md; GN R.6753/2025 facts only as already recorded in AMENDMENT_REGISTER.md and docs/CURRENT_RULE_SOURCE_BASELINE.md.


### Rule 70 Section E item 3 — certificate, refusal and 20% threshold boundaries

- [x] Added positive and negative tests for the third-party bill-drafter certificate: the attorney's perusal/correctness certification and consistency of descriptions with necessary work, time and figures.
- [x] Added tests constraining the taxing officer's actual refusal-to-tax outcome to a third-party-drafted bill with at least one unsatisfied certificate requirement; refusal is not encoded as mandatory.
- [x] Added positive threshold tests for denial of items 1 and 2 remuneration where a party-and-party bill includes work not done or attorney-and-client work, and either the taxed-off item count or amount exceeds 20% including expenses.
- [x] Added negative boundary test proving exactly 20% is insufficient; the source says “more than 20 per cent”.
- [x] Refreshed RuleSpecificModels provenance line references. The tests add no declarations; the exact declaration count remains 3,275.
- [ ] Integrated Lean validation is pending for commit 7a90f8630df607614ec3295a8025992b306df6b9; provenance refresh is commit c7dd261c1ee89dae49fd8e1120817fce5824b8c3.
- [ ] Rule 70 remains Partial pending full tariff item/version reconciliation, remaining negative and exception cases, cross-rule fee interactions, Gazette page-image audit and independent practitioner review.
- [ ] Source boundary: Rule 70 Section E item 3 in Uniform-Rules-of-Court.md; no new source or external authority.


### Rule 70 Section E item 3 — refusal-to-tax is the permitted response to a defective certificate

A regression exposed a substantive contradiction in the first item 3 encoding: it required every third-party-drafted bill to carry a fully compliant certificate while simultaneously modelling the taxing officer's express power to refuse taxation when that certificate requirement is not met. The integrated predicate now admits either (a) a complete accompanying certificate with both prescribed attorney certifications, or (b) the taxing officer's refusal to tax; the refusal branch is itself gated by a third-party-drafted bill and at least one actual certificate defect. Positive/negative tests cover both compliant certificate and refusal routes, and reject refusal outside the third-party-drafted-bill case. This preserves the source's “shall accompany” duty and “may ... refuse to tax” consequence without forcing the impossible state. The integrated Lean build is pending after code commit 05635c730c96e5843175d27cf950bf9af547d639; provenance refresh commit ecf2ad2d01f51c767c12e6bdd71c03a811c38698. Rule 70 remains Partial. Sole source: Rule 70 Section E item 3(a)–(b) in Uniform-Rules-of-Court.md.


- [x] The Rule 70 Section E item 3 certificate/refusal correction and its positive/negative 20% boundary regression batch passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52557851941](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557851941), commit `05635c730c96e5843175d27cf950bf9af547d639`. The subsequent one-line test-classification correction is separately running in [run #52557959140](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52557959140), commit `d95904388b80213447e89329c797f229a93e6cf7`; do not treat that run as passed until it completes.


- [x] CI exposed that the refusal-with-defective-certificate regression had accidentally been classified as a negative example even though Rule 70(3)(b)(i) expressly permits the taxing officer to refuse taxation on that defect. The model's refusal route was already correctly encoded; the test polarity is now corrected to positive in commit `502e4a97f5b36f974eb6113f63f9e18d0517078a`. The non-third-party refusal case remains a negative regression. Provenance was refreshed in `a9cdd98c4e66eb3c72feedf7582a9e77f2269e07`. Integrated validation for this final correction is pending.


- [x] The final Rule 70 item 3 regression polarity correction passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52558593761](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52558593761), commit `502e4a97f5b36f974eb6113f63f9e18d0517078a`. The earlier failure at run #52557959140 was the deliberately over-negative classification; this correction restores the positive refusal route required by the source while retaining the negative test for refusal where no third-party bill was drafted.


- [x] Expanded Rule 70 Section E item 3(b) regression coverage: the “excessively high” fee ground independently supports denial when the amount taxed off exceeds 20%; a denial with the threshold met but none of the three source-listed fee grounds is rejected; and refusal to tax is rejected when the third-party bill certificate is complete (no refusal ground). The tests preserve the distinction between the taxing officer's permissive power and a mandatory outcome. Declaration count remains 3,275; provenance line references refreshed in commit `d6de859da434f5b4d57cf87906de50e0da449927`. Lean validation pending for code commit `8bcc980272017b6d055d22b0d5bd0fa478c98d62`. Sole source: Rule 70 Section E item 3(a)–(b) in Uniform-Rules-of-Court.md.


- [x] The corrected Rule 70 item 3(b) refusal-discretion and “excessively high” ground regressions passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52559358256](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52559358256), commit `046aa162dca015514f4d1f227848724271e3a8c6`. This includes the positive refusal outcome for a defective third-party bill certificate, the negative refusal outcome where the certificate is complete, the independent excessive-fee ground, and rejection where the 20% threshold is met without a source-listed ground. The exact provenance register has also been reconciled to the Rule 68 theorem's current name; the Pages rerun is pending.


## Rule 67 — quantity-exact current registrar fee claims — 29 December 2026

- [x] Extended the canonical Rule 67 model in TrialAndRemedialModels.lean rather than creating a duplicate model in RuleSpecificModels.lean.
- [x] The fee-item type now distinguishes the registrar's certificate on a certified copy (R2.00 each) from a photocopy of an A4-size page or part thereof of a registrar-made court order (R2.20 per page or part).
- [x] Added a typed fee claim with a positive unit count and exact amount equality; added positive tests for three certificates and four A4 page/part units, and negative tests for an undercharge and a zero-unit claim.
- [x] Existing Rule 67(a) repealed and Rule 67(c)(ii) omitted positions remain excluded from the operative fee type; no fee is invented for either.
- [x] Updated exact declaration inventory from 3,275 to 3,277 and indexed the two new declarations in the provenance ledger. Source line references refreshed for the affected Lean modules.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit 88bc278709e702daf48c95df706e31760a94fea0, provenance commit b19e49fd3284e27fbc42ff5b759cf6f83445b8ce, and count-guard commit 078931b0c4013a1c3eddd0512e16a042476672ad.
- [ ] Rule 67 remains Partial pending source-image proof for its historical substitutions, complete amendment-chain reconciliation, interactions with actual registrar fee claims, and independent legal review.
- [ ] Sole legal source: Rule 67 and its printed amendment annotations in Uniform-Rules-of-Court.md, lines 5953 onward. No external source has been introduced.


- [x] Rule 67's quantity-exact registrar fee claims passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52561332891](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52561332891), commit `b1b633f2b11105c9d1d57eab392e3245691edd8a`. The exact seven-module inventory is 3,277 declarations; the provenance inventory and count guard agree. The README's displayed count was also refreshed to 3,277 in commit `b08696c7f3a6e12bbb80378c52ceafb5e6e04a9d`.


## Rule 67A — category-specific costs and taxation model — 29 December 2026

- [x] Replaced the former over-broad tariff predicate, which required attorney, advocate and ordinary-attorney-work routes together whenever costs were awarded, with independent claimed-category implications tied to the court costs award and party-and-party bill.
- [x] The appearing-attorney route now separately requires both a right to appear in the Superior Courts and actual appearance, then applies Rules 69 and 70 where applicable.
- [x] Represented Rule 67A(2)'s six factors as a closed optional list. The source says the court may have regard to them; no all-factor checklist is imposed.
- [x] Replaced the loose scale booleans with a typed A/B/C scale. The applied scale must match the scale specified in the order, or default to A when no scale is specified.
- [x] Added application gates for urgent-portion indications and multiple-practitioner fee/scale indications; the latter also requires more than one eligible practitioner actually appearing.
- [x] Party-and-party taxation now requires the taxing-master route under Rules 69 and 70. Legal Practice Council guidelines are available only where the tariff item requires discretion.
- [x] Added positive/negative tests for fee-category routes, appearance qualification, costs-award gate, taxation route, urgency and multiple-practitioner applications, guideline discretion and scale defaults.
- [x] Updated the exact seven-module inventory to 3,280 declarations and refreshed the declaration-by-declaration provenance lines and guard.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit `e9d2799917569103722624694fd174805d916e89`, theorem correction `7f4628f36de1e99329d775b6de226a2454802c06`, provenance `675ee34da7d01e06c5cc6d139f3cd22a287a7baa`, and exact-count guard `596a735e770eb8ed7b9955fa4faeec505cc9d148`.
- [ ] Rule 67A remains Partial: full insertion-instrument/page-image proof is not present in the allowed source documentation; complete Rules 69/70 cross-tariff reconciliation, remaining Rule 67A(4) combinations and independent review remain open.
- [ ] Sole source: Rule 67A(1)–(6) and the insertion annotation reproduced in `Uniform-Rules-of-Court.md`, lines 5979–6038. No external authority added.


### Rule 67A(1)(c) — section 34 advocate qualification and work classification

The section 34(2)(a)(ii) exception is now represented with two independent source conditions: the advocate must fall within the described section 34 category, and the particular work must be work ordinarily performed by an attorney. Only then does the claimed fee route to Rule 70. Added positive and negative regressions, including a negative case where the advocate qualifies but the work does not. Sole source remains Rule 67A(1)(c) and its reproduced section 34 cross-reference in `Uniform-Rules-of-Court.md`; no external source was added. Lean validation is pending in run #52566629936 after code commit `583a674b99abc3f703efbdb2fcf74bda513bb2b2`; provenance line refresh is `26c741e5c996a3f69251dd64f9d507866275edf9`.


## Rule 68 — request-triggered 90-court-day deadline correction — 29 December 2026

- [x] Reconciled Rule 68(3)(b) with Rule 1's directly reproduced definition: the 90-day period is a court-day period, not a calendar-day period.
- [x] Renamed the elapsed-time field from `calendarDaysFromAccountToTaxationRequest` to `courtDaysFromAccountToTaxationRequest`.
- [x] Corrected the trigger: the 90-day constraint applies only if a taxation request is actually made. Merely rendering an account does not require it to be taxed within 90 days.
- [x] The request predicate now requires both a rendered account and no more than 90 elapsed court days. The theorem returns both requirements.
- [x] Retained the separate date-based Rule 68 deadline specification, which already uses the Rule 1 court-day specification, and its explicit 90-court-day expiry witness.
- [x] Added positive/negative tests for a request on day 90, a request on day 91, no request after an account has been rendered, and a purported request without a rendered account.
- [ ] Integrated Lean and Pages/provenance validation pending after code commit `44f1eaf1fd3e0b63eb0204c506ff9e78bfe7ffb1`, court-day field rename commit `79318330c7ae628862718627fe137fdf495ac630`, and provenance refresh `0a1588597f9267a180bc29952bfd3a4ee822dc6c`.
- [ ] Rule 68 remains Partial: complete tariff items 1–17, all sub-item exceptions, amendment-chain proof and independent review remain outstanding.
- [ ] Sole sources: Rule 68(1)–(3) and tariff in `Uniform-Rules-of-Court.md`, plus Rule 1's definition of “court day” in that same file. No outside source introduced.


## Rule 68 tariff items 1–2 — registration, service and attempted service — 29 December 2026

- [x] Added a typed charge-kind enumeration for registration, service, separate-document service and attempted service.
- [x] Formalised item 1 at R16,00 per document and item 2(a) service at R99,00 per process.
- [x] Formalised the separate-document R16,00 charge only where the document is neither mentioned in the process nor annexed to it; the separate-document charge is prohibited for criminal process.
- [x] Formalised item 2(b) attempted service at R74,00 and the same-person rule that multiple documents attempted on one person count as one attempted service.
- [x] Added positive and negative regressions for exact amounts, undercharge, mentioned/annexed documents, criminal-process exemption and same-person aggregation.
- [ ] Integrated Lean and provenance validation pending after model commit 993c4989a1e71b5993454e8ce41fbd688e928f2c. The exact seven-module declaration guard is 3,280; the Rule 68 provenance section is updated to 11 declarations.
- [ ] Rule 68 remains Partial. Items 3–17, their exceptions and calculations, full amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff items 1, 2(a) and 2(b), reproduced in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


- [x] Corrected the Rule 68 tariff item 1–2 model after the first integrated run exposed two implementation issues: a conditional over a proposition lacked a decidability witness, and the first test tactic was not imported by the Lean target. The model now expresses the attempted-service same-person alternative propositionally and uses simplifier-checked regression proofs. The provenance refresh also reconciled all 2,028 declarations in RuleSpecificModels.lean after the inserted block shifted later source lines.
- [ ] Exact declaration count guard and integrated validation updated to 3,283 after the three new declarations (inductive, structure, predicate); run #52570902413 pending.


## Rule 68 tariff items 3–4 — travel and postage — 29 December 2026

- [x] Item 3(a): represented actual and necessary forward/return travel, distance measured in kilometres or parts, and the R7,50 rate.
- [x] Items 3(c)–(d): represented the sheriff-office baseline only when the office is within the allocated jurisdiction and nearer than the closest courthouse; otherwise the closest-courthouse baseline applies.
- [x] Item 3(b): represented fair and equitable apportionment of a shared journey by reference to each party's distance from the sheriff's office, while retaining a service fee for each service made or attempted.
- [x] Item 4: distinguished civil postage at the postal tariff from free criminal postage; represented the optional official-franking route through the registrar or, where no registrar exists in the sheriff's town or city, the magistrate.
- [x] Added positive/negative tests for both distance baselines, unnecessary travel, shared-journey allocation, per-service fees, criminal postage and the franking route.
- [ ] Integrated Lean and source/provenance validation pending after model commit 8db4a6158a0ef81e36d4d5ac46cbbef62afd4acf. Exact declaration inventory is 3,289; Rule 68 provenance now records 17 declarations.
- [ ] Rule 68 remains Partial. Items 5–17, their detailed sub-item conditions and calculations, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff items 3 and 4 in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(a)–(b) — arrest, attachment and ejectment — 29 December 2026

- [x] Item 5(a)(i): personal arrest, including conveyance, is R124,00 per person.
- [x] Item 5(a)(ii): subsequent-day conveyance from custody and court attendance is R148,00 per hour or part thereof.
- [x] Item 5(a)(iii)–(iv): attachment is R124,00; withdrawal or suspension of that attachment is R35,00 and is gated by the prior attachment.
- [x] Item 5(b): ejectment is R342,00 for the first hour or part and R158,00 for each further half-hour or part, plus reasonable expenses necessarily incurred.
- [x] Added positive/negative regressions for all four 5(a) charge routes, the prior-attachment condition, ejectment time arithmetic and the reasonable/necessary expense gate.
- [ ] Integrated Lean and source/provenance validation pending after model commit 7ce29c04122ab3542b09417424fbfa905241edb3. Exact declaration inventory is 3,294; Rule 68 provenance now records 22 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)–(e), items 6–17, detailed exceptions/calculations, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(a)–(b) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(i)–(iii) — immovable-property execution notices — 29 December 2026

- [x] Item 5(c)(i): R293,00 execution fee requires notice to the owner and registrar; where a non-owner occupies the property, notice to that occupier is also required.
- [x] Item 5(c)(ii): R27,00 for a single lessee/occupier notice; R10,50 for each additional identical notice after the first.
- [x] Item 5(c)(iii): R74,00 per half-hour or part for a valuation report.
- [x] Added positive/negative tests for mandatory notice recipients, additional identical notices and valuation-report arithmetic.
- [ ] Integrated Lean and source/provenance validation pending after model commit c60c2f5ad6d91bedfe6103fbf1f183b7feb8a30e. Exact declaration inventory is 3,297; Rule 68 provenance now records 25 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(iv)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(i)–(iii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(iv)–(viii) — immovable-property execution notices and encumbrances — 29 December 2026

- [x] Item 5(c)(iv)(aa)–(bb): R293,00 for the specified notice after an authorised sale is not held because attachment is withdrawn/stayed, and R293,00 for upliftment of judicial attachment.
- [x] Item 5(c)(v): R148,00 for ascertaining/recording bonds and encumbrances, plus only reasonable and necessary expenses.
- [x] Item 5(c)(vi)–(viii): R27,00 for notifying the execution creditor; R16,00 for considering preferent-creditor proof under Rule 46(5)(a); R27,00 for the Rule 46(6) notice.
- [x] Added positive/negative tests for the authorised-sale and withdrawal/stay conditions, judicial upliftment, reasonable-expense gate and each fixed fee.
- [ ] Integrated Lean and source/provenance validation pending after model commit 6117f145398a0c544d49acc5b4c31ca8d40cdeb9. Exact declaration inventory is 3,300; Rule 68 provenance now records 28 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(ix)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(iv)–(viii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(ix)–(xii) — sale notice, copies and affixing — 29 December 2026

- [x] Item 5(c)(ix)–(x): combined R148,00 fee requires creditor-prepared sale notice in consultation with sheriff and verification of publication in the specified newspapers and Gazette.
- [x] Item 5(c)(xi): R27,00 per copy forwarded to each judgment creditor who caused attachment and each mortgagee whose address is known; the model requires all known recipients to be served with a copy.
- [x] Item 5(c)(xii): R62,00 inclusive fee requires affixing at both the magistrates' court notice board and at or near the place of sale, plus item 3-compliant travel costs where claimed.
- [x] Added positive/negative tests for consultation, publication, recipient completeness, both affixing locations and the travel-cost condition.
- [ ] Integrated Lean and source/provenance validation pending after model commit 8fe3a2eb2d6538937599d4711cc76e9ea4b02e78. Exact declaration inventory is 3,303; Rule 68 provenance now records 31 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(xiii)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(ix)–(xii) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(xiii)–(xiv) — auction services and immovable-sale commission — 29 December 2026

- [x] Item 5(c)(xiii)(aa)–(cc): R148,00 each for considering original conditions, further/amended conditions and settling conditions of sale.
- [x] Item 5(c)(xiii)(dd): R445,00 for all necessary attendances prescribed by law in relation to auctions.
- [x] Item 5(c)(xiii)(ee): R293,00 for conducting the auction, but not where commission under item (xiv) is claimed.
- [x] Item 5(c)(xiv): exact tier calculation uses 6% on first R100,000, 3.5% on next R300,000 and 1.5% on the balance; floor R3,000, cap R40,000. Calculation uses ten-thousandths of a cent to preserve exact percentage results without imposing an unprovided rounding rule.
- [x] Commission must include sheriff bank charges and expenses of paying proceeds into trust, and is payable by the purchaser; commission and the separate auction-conducting fee cannot both be claimed.
- [x] Added positive/negative tests for fee categories, minimum, percentage tier, maximum, payer, inclusive expenses and no-double-charge rule.
- [ ] Integrated Lean and source/provenance validation pending after model commit 557f4f46bb2b2cfdce001e4d7a33b65aea0da80e and tactic correction 25be3a0a4dcf37224e0a81490ab3f56d16101029. Exact declaration inventory is 3,308; Rule 68 provenance now records 36 declarations.
- [ ] Rule 68 remains Partial. Item 5(c)(xv)–(xix), item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(xiii)–(xiv) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(c)(xv)–(xix) — post-sale notices, transfer and distribution — 29 December 2026

- [x] Item 5(c)(xv)(aa)–(dd): purchaser-default notice and Rule 46(11) report at R74,00; specified debtor cancellation notice and Rule 46(11)(c) notice at R27,00.
- [x] Item 5(c)(xvi): transfer to purchaser at R35,00.
- [x] Item 5(c)(xvii)(aa)–(bb): receipt of Rule 46(14)(a) certificate at R27,00; distribution plan including necessary copies and forwarding to registrar at R148,00.
- [x] Item 5(c)(xviii): R27,00 per notice to each party who lodged a writ and the execution debtor that the distribution plan lies for inspection.
- [x] Item 5(c)(xix): Rule 46A(9)(d) report at R74,00.
- [x] Added positive/negative tests for event gates, exact fee rates, plan preparation/forwarding and notice recipient coverage.
- [ ] Integrated Lean and source/provenance validation pending after model commit 13b011a0850a234b31836d78d56041c4feb97f1d. Exact declaration inventory is 3,311; Rule 68 provenance now records 39 declarations.
- [ ] Rule 68 remains Partial. Item 5(d)–(e), items 6–17, amendment/version reconciliation and independent review remain open.
- [ ] Sole source: Rule 68 tariff item 5(c)(xv)–(xix) in Uniform-Rules-of-Court.md, lines 6039–6360. No external source or authority has been added.


## Rule 68 tariff item 5(d)–(e) — movable execution and possession — 29 December 2026

- [x] Item 5(d)(i), (vii): percentage charge is 9% of the amount paid, with R100 minimum and R974 maximum.
- [x] Item 5(d)(ii)–(iv): R100 abortive attachment attempt; R32 withdrawal/stay before attachment; R223 attachment.
- [x] Item 5(d)(v): R26 for the first attachment notice and R16 for each additional identical notice.
- [x] Item 5(d)(vi): 3% of the lesser of attached-property value and writ amount, capped at R672.
- [x] Item 5(d)(viii)–(x): 9% of money taken in execution capped at R974; R100 sale-advertisement preparation; movable-sale commission of 9% on the first R15,000 or part and 6% thereafter, capped at R634.
- [x] Item 5(d)(xii): third-party claim/release commission protection; written express direction by the judgment creditor shifts liability to that creditor.
- [x] Item 5(d)(xiii): insurance must be necessary and directed in writing; R53 inclusive fee plus the premium actually paid.
- [x] Item 5(e)(i)–(iv): continuous necessary officer presence and employment/purpose definition; reasonable inclusive fee capped at R185 per officer per day; reasonable/necessary removal and storage; reasonable animal stabling/feeding; necessary livestock tending; and R8 per day only with no officer, no security bond and continuing sheriff supervision.
- [x] Added positive/negative regressions for percentage floors and caps, notice count, lesser-value calculation, third-party release, insurance premium, officer definition/cap, expense reasonableness and the no-officer supervision route.
- [ ] Item 5(d)(xi) is printed as an ellipsis in the supplied source. It is intentionally left unmodelled and recorded as a source gap; no missing tariff item is inferred.
- [ ] Integrated Lean and source/provenance validation pending. Declaration inventory after this addition: 3,316 across the seven tracked Lean modules; Rule 68 item 5(d)–(e) contributes five declarations.
- [ ] Rule 68 remains Partial. Items 6–17, full fee exception combinations, amendment/version proof and independent review remain outstanding.
- [ ] Sole source: Rule 68 tariff items 5(d)–(e), Uniform-Rules-of-Court.md, source lines 6039–6435. No external source or authority has been added.


## Rule 68 tariff items 6–17 — remaining sheriff charges — 29 December 2026

- [x] Item 6(a): inventory and stocktaking at R185 per hour or part; item 6(b): necessary assistance at a reasonable inclusive daily fee capped at R185.
- [x] Item 7: R61 per original process return; no more than one person per original; provide the copy when requested.
- [x] Item 8: R36 per bail bond, deed of suretyship or indemnity bond.
- [x] Item 9: necessity and A4 page-count gate modelled; rate deliberately left unresolved because the supplied source text prints “8,.0”. No rate has been inferred.
- [x] Item 11: criminal-session attendance at R148 per hour or part, capped at R672 per day.
- [x] Item 12: R27 per necessary non-formal letter/fax/e-mail; formal letters accompanying process or returns excluded.
- [x] Item 13: R24 per necessary telephone attendance.
- [x] Item 14: R10 per necessary fax/e-mail page, separate from telephone attendance charges.
- [x] Item 15: actual bank charges incurred only.
- [x] Item 16: R937 for interpleaders referred to Rule 58.
- [x] Item 17: R330 additional urgent/after-hours fee on written mandator instruction for item 2 or 5 service/execution, irrespective of success; mandator pays unless court orders otherwise. Model includes same-day/24-hour urgency and weekday/weekend/public-holiday after-hours boundaries.
- [ ] Item 10 is an ellipsis in the supplied text and remains an explicit source gap. Item 9's rate also remains a source-transcription gap. No external source has been consulted to fill either gap.
- [x] Integrated Lean build passed in [run #52589706293](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589706293), commit `7c37dfa4979b499f38ede4180b27f889b0e218fb`; exact provenance/source checks passed in [run #52589139655](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52589139655), commit `6ccd0679799ec22c84f85710cd3a3cacc70e9445`. Exact declaration inventory: 3,319; Rule 68 items 6–17 contribute three declarations.
- [ ] Rule 68 remains Partial pending full tariff interaction tests, historical amendment/version reconciliation, source-image proof where available within the repository's source documentation, and independent review.
- [ ] Sole source: Rule 68 tariff items 6–17, Uniform-Rules-of-Court.md, lines 6039–6435. No external source or authority has been added.


## Rule 1 — typed executable definitions — 29 December 2026

- [x] Added typed commencement categories for action (summons) and application (notice of motion or another Rule 6 application).
- [x] Added legal-practitioner status fields and required admitted/enrolled status and the exact Legal Practice Act reference for both advocate and attorney.
- [x] Formalised combined summons as a summons with the Rule 17(2) particulars annexed; civil court as the High Court/section 6 reference; “deliver” as service of copies on all parties plus filing the original with the registrar.
- [x] Formalised judge sitting otherwise than in open court; Master and Administration of Estates Act identity; necessary changes for mutatis mutandis; context-sensitive inclusion of an attorney as a party; registrar/assistant registrar; sheriff appointment routes under sections 2, 5, 6 and 6A; and exclusion of Saturdays, Sundays and public holidays from court-day computation.
- [x] Added twelve positive/negative executable witnesses covering initiation types, practitioner enrolment, combined-summons content, original filing, contextual party inclusion, registrar identity, sheriff category, open-court status, public holidays and day-unit selection.
- [x] External Acts are represented only by exact instrument identity tokens. Their substantive provisions are not imported as premises.
- [ ] Integrated Lean and exact provenance validation pending. Seven declarations added; target inventory 3,326 across seven modules.
- [ ] Rule 1 remains Partial pending full current/historical definition overlay reconciliation, downstream use of each definition across all Rules, remaining exceptions and independent review.
- [ ] Sole source for this batch: Rule 1, Uniform-Rules-of-Court.md, lines 310–357. No new source introduced.


## Rule 3A — six-week scope and identity-verification fidelity — 29 December 2026

- [x] Re-read the complete supplied Rule 3A text at `Uniform-Rules-of-Court.md:401–460`, including its amendment annotations and repealed subrules.
- [x] Corrected the model's under-specified six-week condition. The chapeau applies to each operative step in subrule (1), not merely the written notice: the model now separately requires timely delivery of the original/copy application bundle, timely conditional delivery of the prior-attorney Law Society certificate, and timely service on the Bar/Society secretary.
- [x] Made the identity-verification affidavit's prescribed maker explicit: the person who examined the identity document must be an attorney or commissioner of oaths.
- [x] Narrowed Rule 3A(3)'s forthwith-service trigger to documents/declarations outside the initial subrule (1)(b)/(bA) bundle, preserving the express exclusion in the supplied text.
- [x] Added Lean theorems and negative regression examples for the six-week bundle deadline and qualified identity verifier; added theorem-level checks for the conditional certificate deadline, Bar/Society service deadline and supplemental-service scope.
- [x] Updated the Rule semantic register, source-coverage index and README Rule 3A matrix row. Source basis remains exclusively Rule 3A and amendment annotations already printed in `Uniform-Rules-of-Court.md`.
- [x] Integrated seven-module Lean build and unfinished-proof/axiom guard passed in [run #52592351070](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52592351070), commit `d85cc539f913419ef26d9f636ca61762de7f163a`. The earlier failures #52591926588 and #52591980462 exposed an obsolete conjunction projection in the prior-attorney certificate theorem; the projection was corrected and the final build passed.
- [x] Regenerated `docs/LEAN_MODEL_PROVENANCE.md` with current module totals, declaration names and line references; updated the exact-count guard to 3,331. Pages/source/provenance validation remains to be inspected.
- [ ] Rule 3A remains Partial. Outstanding: exact six-week date arithmetic under the Rule 1 time-computation model; complete amendment/version proof for GNR 2164/1987, GNR 2642/1987, GNR 608/1989 and GNR 2410/1991 using only source records already included in the repository; proof of every clause's current operative status; remaining negative/boundary tests; reconcile the earlier compact Rule 3A abstraction at `RuleSpecificModels.lean:18–33` with the detailed model so there is one authoritative semantic representation; independent legal review.
- [ ] No Legal Practice Act provisions or external legal material have been imported. Any dependency not established by the permitted Rule source documentation remains unresolved.


### Rule 3A — six-week deadline completeness and precise subrule (3) exclusion — 29 December 2026

- [x] Extended the six-week chapeau coverage to both affidavits required by subrule (1)(b): the applicant's identity/disciplinary affidavit and the attorney/commissioner identity-verification affidavit. Both must be delivered within the six-week window, separately from the supporting-document bundle.
- [x] Refined the subrule (3) exception. It excludes only the documents or affidavit identified in subrule (1)(b) and (bA); the model no longer over-excludes all material in the initial bundle.
- [x] Added theorem-level deadline checks and negative regressions for each affidavit's six-week requirement. The model still distinguishes the conditional prior-attorney certificate and Bar/Society service deadlines.
- [ ] Validate the latest Lean build, provenance guard and Pages/browser checks for commit `bc2c6c9e6fb1c48e8cd7d57123dbe71ef4a6501e`. No result is claimed until the run completes.
- [ ] Rule 3A remains Partial; reconcile the compact duplicate abstraction at `RuleSpecificModels.lean:18–33`, complete exact six-week date arithmetic, amendment/version proof and independent legal review.


### Rule 3A — canonical model consolidation — 29 December 2026

- [x] Removed the earlier three-declaration compact Rule 3A abstraction, which duplicated and under-specified the detailed semantic model. No other source declaration referenced that compact structure or theorem.
- [x] Retained one canonical detailed Rule3AAdvocateAdmission model covering every operative requirement in the supplied subrules (1), (3) and (5), including each six-week timing condition and the precise (b)/(bA) exception.
- [x] Removed the obsolete provenance group and regenerated all Lean declaration line references, module totals and the exact declaration count.
- [x] The consolidated canonical model passed the integrated seven-module Lean build and unfinished-proof/axiom guard in [run #52593594648](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52593594648), commit `eac1e3587014bfb488b180248cc11c6616794928`.
- [x] Refreshed provenance and the 3,330 exact declaration guard; legal-source consistency, static-site checks and Chromium browser acceptance passed in [run #52593715837](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52593715837), provenance/count commit `adf69b5e9f9298b7bd3474d2a217880af62a63be`.


## Rule 4 Lean fidelity inspection — 29 December 2026

- [x] Inspected the canonical Rule 4 block in `lean/SouthAfricanUniformRules.lean` against the source transcription and clause-closure audit.
- [x] Recorded concrete mismatches in `docs/RULE4_SERVICE_COMPLETION_AUDIT.md`: over-broad service-hours fallback; collapsed disability-recipient classes; missing multi-occupant residence boundary; collapsed partnership and local-authority recipient alternatives; missing exact return-detail, explanation-proof and filing-trigger predicates; and absent clause-level foreign/incoming-request/cost-return models.
- [ ] Replace the over-broad service-hours fallback and expand domestic recipient/building/return predicates in the canonical Lean model.
- [ ] Add explicit Rule 4(2)–(15) models, including foreign service routes, certificates, filing triggers, incoming request copy counts, Form J and cost certification.
- [ ] Add positive, negative and boundary witnesses; update declaration-to-source provenance and exact-count checks.
- [ ] Run Lean build, unfinished-proof/axiom guard and Pages/source consistency checks; record the exact successful run.
- **Rule 4 remains Partial.** No source outside the repository's documented Uniform Rules source corpus was used.


### Rule 4 audit-document validation — 29 December 2026

- [x] Confirmed GitHub Pages/site checks passed for the Rule 4 Lean-fidelity audit update in [run #1903](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52596887121), commit `a0819daa5b93299124e6c078c39b419a949c8bda`.
- [ ] The subsequent outstanding-boundary update is under validation in [run #1904](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52596934962), commit `4e2246cd664c6fc6371513f543665c7085920495`; its result has not yet been confirmed.
- [ ] The next implementation increment remains executable Rule 4 clause coverage, beginning with the domestic fidelity defects and then the distinct foreign-service and incoming-request pathways. Documentation validation is not a substitute for the Lean implementation or source proof.
- **Scope restriction reaffirmed:** only the Uniform Rules text and source documents already directly recorded in the repository's Uniform Rules source documentation may support the work. An express reference to an external law may be represented as a dependency, but its contents must not be imported unless that instrument is already in the documented corpus.


## Rule 16 — adversarial closure matrix and source-boundary disposition — 29 December 2026

- [x] Re-inspected the live canonical Rule16RepresentationStatus model and its five operative predicates in lean/RuleSpecificModels.lean; confirmed the no-new-attorney trigger correction is present.
- [x] Expanded docs/RULE16_REPRESENTATION_AUDIT.md into a clause-by-clause adversarial closure matrix covering Rules 16(1)–(4), separating represented routes from actual negative/boundary evidence.
- [x] Explicitly recorded that the 10-day and 25-km inputs are propositions, not executable date/distance calculations; no claim of mathematical boundary proof is made.
- [x] Reaffirmed that Rule 40 and Rule 4A remain opaque cross-references and that the only Rule 16 source is the supplied transcription and its inline amendment annotations.
- [ ] Add field-specific negative witnesses for all notice recipients, service-address particulars, optional contact routes, withdrawal notices and registrar/former-client notices.
- [ ] Add receipt/non-receipt, court-override, no-cost-incurred and 10-day boundary tests; derive date arithmetic only from the permitted Rule 1 source text.
- [ ] Add an explicit 25-km boundary representation only with a source-supported measurement convention; otherwise retain the distance condition as an unresolved supplied proposition.
- [ ] Reconcile Rule 16 historical/current amendments only against instruments already included in the repository's Uniform Rules source documentation; obtain primary-page proof only from that corpus or mark the relevant version unresolved.
- [ ] Refresh provenance/count guards and run integrated Lean, unfinished-proof/axiom, Pages/source consistency and browser checks after implementation.
- **Rule 16 remains Partial.** Documentation now states the exact gap between encoded implications and demonstrated legal/time/distance boundary completeness.



## Rule 19 — notice of intention to defend: executable clock and consent-gateway increment — 30 December 2026

- [x] Inspected the Rule 19 source transcription at `Uniform-Rules-of-Court.md:1721–1783` and the Rule 1 court-day/time-computation provisions at `:310–357`. The express section 24 reference remains opaque; no external Act or authority was imported.
- [x] Added an ordered calendar-day input and executable count of countable court days, excluding the summons-service day and the inclusive 16 December–15 January vacation; added 10/11 court-day, vacation-boundary and seasonal exclusion regression examples.
- [x] Replaced the State defendant's boolean 20-day assertion with a numeric court-day allowance and explicit court-shortening alternative; the theorem now derives the 20-day floor when no shortening order exists.
- [x] Refined the alternative-service route: defendant election and preferred method; written request for fax/e-mail consent; plaintiff consent or refusal/failure; defendant court application; discretionary court grant on just/appropriate terms.
- [x] Added personal-service override logic and a theorem rejecting appointed-address service where personal service is required; constrained non-waiver to a notice plus an existing right to object.
- [x] Added `docs/RULE19_NOTICE_TO_DEFEND_AUDIT.md`, updated the Rule 19 master matrix row and indexed the 24 canonical declarations in `docs/LEAN_MODEL_PROVENANCE.md`.
- [x] Reconciled provenance inventory against all eight Lean modules: exact declaration inventory now records **3,673 declarations**. Removed duplicated provenance rows and one stale declaration row; updated source line numbers and the exact-count guard.
- [x] Identified and removed four duplicate Rule 27 normative declarations that caused Lean name collisions in an earlier CI run. The unique Rule 27 extension declaration remains.
- [ ] Calendar input still trusts the supplied weekday/holiday sequence; it does not derive Gregorian date continuity or public-holiday identity. Add a validated calendar construction layer before claiming complete date arithmetic.
- [ ] The State/executive defendant class is still a supplied proposition; 25-km distance and the exact measurement convention remain uncomputed; field-specific negative witnesses for all Rule 19(3)(a) particulars and Rule 19(5) temporal boundaries remain outstanding.
- [ ] Complete Gazette/page-image/version proof only from instruments already directly recorded in the repository's Uniform Rules source documentation. The Act named in Rule 19(1), Rule 4A and other cross-references remain opaque unless their text is itself in the documented corpus.
- [ ] Run and record the final Lean build, unfinished-proof/axiom guard, Pages source consistency and browser acceptance checks after the latest provenance reconciliation.
- **Rule 19 remains Partial.** The clock is executable over a supplied ordered calendar; it is not yet a self-validating civil-calendar engine or exhaustive clause proof.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 20 — declaration: executable deadline and clause closure increment — 30 December 2026

- [x] Re-inspected the Rule 20 source transcription at `Uniform-Rules-of-Court.md:1784–1800` and the Rule 1 court-day definition at `:310–357`. The inline Rule 20(1) substitution annotations are the only amendment history admitted for this audit.
- [x] Audited the canonical Rule 20(1)–(3) model: debt/liquidated-demand trigger, notice receipt, combined-summons exclusion, 15-court-day Gregorian deadline, declaration content and conditional separation of distinct claims.
- [x] Added canonical deadline boundary examples: fifteenth court day accepted; sixteenth rejected; invalid Gregorian date rejected.
- [x] Added theorem proving combined summons excludes the duty and theorem deriving all required declaration content from compliance.
- [x] Added `docs/RULE20_DECLARATION_AUDIT.md`, updated the master matrix and indexed the eight canonical Rule 20 declarations.
- [ ] Add negative witnesses for each trigger and content omission; broaden calendar fixtures and validate public-holiday inputs solely against the repository's documented source corpus.
- [ ] Reconcile the legacy CivilActionSequence Rule 20 abstraction with the canonical RuleSpecificModels representation and document whether it remains supplementary.
- [ ] Complete primary-page and historical-version proof only from instruments already directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance, Pages/source consistency and browser acceptance checks after the latest Rule 20 commits.
- **Rule 20 remains Partial.** No remedy or judicial discretion has been invented beyond the three subrules in the supplied source.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.


- [x] Rule 20 canonical Lean regressions passed in [Lean formalisation run #52627888555](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52627888555), commit `c6215b4b732850e6d1671d7720d640201b5022aa`. This validates the build, including compiled evaluation of the Gregorian deadline fixtures; it does not close the source/version audit.



## Rule 21 — further particulars: executable deadlines, signatures and costs — 30 December 2026

- [x] Re-inspected Rule 21(1)–(5) at `Uniform-Rules-of-Court.md:1801–1830` and the Rule 1 court-day definition at `:310–357`; no external authority was imported. The Right of Appearance in Courts Act reference remains opaque.
- [x] Replaced supplied 20-day and 10-day propositions in the canonical model with Gregorian court-day calculations: 20-day backward lead time before trial and 10-day forward reply period after receipt.
- [x] Added 20/19-day and 10/11-day boundary regressions using native evaluation.
- [x] Separated requesting-party and replying-party in-person exceptions and signature routes; the permitted joint advocate/attorney and qualifying-attorney-alone routes are mutually exclusive.
- [x] Tightened the Rule 21(4) court-order gateway to require failure/insufficient reply and an application; marked court order power discretionary.
- [x] Added Rule 21(5) mandatory disallowance of costs for unnecessary requests/replies after trial conclusion and a separate discretionary wasted-cost order model.
- [x] Added `docs/RULE21_FURTHER_PARTICULARS_AUDIT.md`, updated the master matrix, repaired the malformed legacy Rule 21 provenance block and reconciled all eight Lean modules to **3,695 declarations**.
- [ ] Add month-end, cross-year, leap-year, holiday and invalid-date fixtures; verify shared holiday inputs only against the permitted source documentation.
- [ ] Add field-specific negative witnesses for each signature route, request/application condition, remedy alternative and costs condition; identify which party pays and the applicable basis.
- [ ] Reconcile the legacy Rule 21 abstraction with the canonical model and prevent semantic divergence.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance, Pages/source consistency and browser acceptance after the latest commits.
- **Rule 21 remains Partial.** The deadlines are executable over the shared calendar; complete calendar-source proof and all adversarial cases remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 22 — plea: reconvention gateways and irregular-step consequences — 30 December 2026

- [x] Re-inspected Rule 22(1)–(5) at `Uniform-Rules-of-Court.md:1831–1867` and the Rule 1 court-day definition at `:310–357`. Only the inline substitution/insertion annotations in the supplied transcription were used.
- [x] Confirmed the canonical 20-court-day date calculation and distinct triggers for ordinary summons (declaration service) and combined summons (notice-to-defend delivery).
- [x] Refined Rule 22(4): default postponement where the reconvention would extinguish the plaintiff's claim; interested-person application for court override; no-other-defence condition for judgment on the non-extinguished part; either-party application for another court order.
- [x] Separated mandatory default postponement from discretionary court override; added application-gateway theorems.
- [x] Added Rule 22(5) irregular-plea to other-party Rule 30 route.
- [x] Added `docs/RULE22_PLEA_AUDIT.md`, updated the master matrix and indexed the new declarations. The eight-module provenance ledger now records **3,711 declarations**.
- [ ] Add per-allegation tests for admission, denial, confession-and-avoidance, non-admission/extent, omission/deemed admission and qualified denials.
- [ ] Add positive/negative witnesses for both deadline branches, plea/exception/strike-out alternatives, all reconvention applications and orders, and the Rule 30 entitlement.
- [ ] Add month-end, cross-year, leap-year, public-holiday and invalid-date fixtures; validate shared holiday inputs only against the repository's permitted source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance, Pages/source consistency and browser acceptance after the latest Rule 22 commits.
- **Rule 22 remains Partial.** Court powers and application gateways are now distinct; allegation-level pleading semantics and exhaustive boundary evidence remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 23 — exceptions and strike-out applications: executable court-day periods — 30 December 2026

- [x] Re-inspected Rule 23(1)–(4) at `Uniform-Rules-of-Court.md:1868–1910` and Rule 1 court-day definition at `:310–357`. Rule 6(5)(f) remains an internal cross-reference; its trigger is supplied, not imported from outside the repository corpus.
- [x] Replaced supplied time-window propositions with Gregorian court-day calculations for the vague-pleading notice (10 days), removal opportunity (15 days), exception after reply (10 days) or reply due (15 days), exception set-down (15 days), strike-out notice (10 days), removal opportunity (15 days) and set-down (5 days after the Rule 6 trigger).
- [x] Added 10/11-day and 5/6-day executable boundary fixtures.
- [x] Added explicit application requirement for strike-out and no-pleading-over consequence after exception or strike-out application.
- [x] Added `docs/RULE23_EXCEPTIONS_STRIKE_OUT_AUDIT.md`, updated the Rule 23 master matrix and indexed the new declarations. Provenance now records **3,722 declarations** across eight Lean modules.
- [ ] Add 15/16-day boundaries for each removal/set-down/exception branch, including reply received and reply overdue branches.
- [ ] Add cross-year, month-end, leap-year, public-holiday and invalid-date fixtures for all Rule 23 periods.
- [ ] Add negative witnesses for each exception/strike-out ground, subsequent-pleading period, prejudice, set-down trigger and no-pleading-over condition.
- [ ] Validate the Rule 6(5)(f) trigger and holiday inputs only against the corresponding source material already included in the repository documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest commits.
- **Rule 23 remains Partial.** Date arithmetic is executable; legal/factual characterisation and exhaustive adversarial proof remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 24 — claim in reconvention: delivery, title and Rule 30 route — 30 December 2026

- [x] Re-inspected Rule 24(1)–(5) at `Uniform-Rules-of-Court.md:1911–1940`; only the inline GNR 2164/GNR 2642 annotations and internal Rule 18(2)/Rule 30 references were used.
- [x] Tightened later delivery: plaintiff agreement is distinct from refusal followed by court permission; a bare court permission no longer substitutes for the refusal condition.
- [x] Added separate-document/clear-heading and no-repeated-party-description conditions.
- [x] Added additional title and all-further-pleadings title, with the Rule 18(2) proviso retained as an opaque internal exception.
- [x] Added Rule 24(5) irregular-step to other-party Rule 30 route and theorems for delivery, document form, joinder leave/entitlement/terms and title.
- [x] Added `docs/RULE24_RECONVENTION_AUDIT.md`, updated the matrix and reconciled the eight-module provenance ledger to **3,728 declarations**.
- [ ] Add independent positive/negative witnesses for all four joinder modes, each delivery branch, title/format conditions and conditional counterclaim.
- [ ] Integrate Rule 30's actual notice/cure/application requirements through the existing Rule 30 model, without external sources.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest commits.
- **Rule 24 remains Partial.** The main operative gateways are explicit; independent countermodels and complete source/version proof remain outstanding.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 25 — replication and further pleadings: executable deadlines and issue-joinder effects — 30 December 2026

- [x] Re-inspected Rule 25(1)–(5) at `Uniform-Rules-of-Court.md:1941–1969` and Rule 1 court-day definition at `:310–357`; only the inline amendment annotations and internal Rule 22/Rule 29(b) cross-references were used.
- [x] Replaced supplied day counts with Gregorian court-day calculations: 15 days after plea service; 10 days after plea in reconvention; 10 days after the previous opposing pleading.
- [x] Added 15/16-day and 10-day deadline regression fixtures.
- [x] Separated necessary replication, necessary plea to reconvention and optional later pleadings; the plea to reconvention is explicitly required to satisfy Rule 22.
- [x] Added Rule 25(2) bare-joinder/no-necessity and Rule 29(b) closure condition; added Rule 25(3) denial effect for material allegations not specifically dealt with; added customary designation for further pleadings.
- [x] Added `docs/RULE25_REPLICATION_AUDIT.md`, updated the matrix and reconciled the eight-module provenance ledger to **3,732 declarations**.
- [ ] Add separate 15/16-day, 10/11-day and invalid-date tests for each trigger; broaden month-end, cross-year, leap-year and holiday cases.
- [ ] Add negative witnesses for necessary replication, plea to reconvention, Rule 22 compliance, customary designation, bare-joinder and Rule 29(b) closure.
- [ ] Add per-allegation tests for issue-joinder denial and explicit linkage to Rule 29(b) closure.
- [ ] Verify shared holiday inputs only against source material directly indexed in the repository source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest Rule 25 commits.
- **Rule 25 remains Partial.** The operative deadlines and pleading effects are now explicit; exhaustive adversarial and source-version proof remains open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 26 — pleading bar and seasonal-exclusion integration — 30 December 2026

- [x] Re-inspected Rule 26 at `Uniform-Rules-of-Court.md:1970–1983` and Rule 1 at `:310–357`; only the source's inline substitution annotation was used.
- [x] Confirmed the two bar routes: replication/subsequent pleading is ipso facto barred after its Rule 25 deadline; other pleadings require notice and five court days (or expiry of an agreed further period).
- [x] Added inclusive seasonal-boundary witnesses: 16 December and 15 January excluded; 15 December and 16 January not excluded; five-day notice period pauses over the seasonal interval.
- [x] Integrated Rule 26's pleading-only seasonal exclusion into Rule 20 declaration, Rule 22 plea/exception, Rule 23 exception-delivery and Rule 25 replication/reconvention/further-pleading clocks. Rule 21 request/response periods and non-pleading Rule 23 notice/removal/set-down periods remain unpaused.
- [x] Added `docs/RULE26_BARRING_AND_SEASONAL_EXCLUSION_AUDIT.md`, updated Rules 20/22/23/25 audits and master matrix, and reconciled provenance to **3,733 declarations**.
- [ ] Add a full cross-rule vacation-crossing regression for each affected deadline, including boundary dates and post-15-January resumption.
- [ ] Replace the remaining supplied underlying-deadline and agreed-further-period expiry propositions with linked date evidence where the relevant rule model supplies a computable date.
- [ ] Add negative witnesses for missing notice, delivery on the final day, delivery after the final day, and agreed-period extension failure.
- [ ] Audit all remaining pleading deadlines in the 91-rule corpus against Rule 26; ensure the exclusion is not incorrectly applied to non-pleading notices, applications or requests.
- [ ] Verify holiday and seasonal calendar inputs only against source material directly indexed in the repository source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest commits.
- **Rule 26 remains Partial.** Its seasonal exclusion is now applied across the identified pleading clocks, but not every pleading deadline in the 91-rule set has yet been reconciled.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 27 — extension, condonation and rule nisi revival — 30 December 2026

- [x] Re-inspected Rule 27(1)–(4) at `Uniform-Rules-of-Court.md:1984–2005`; only the GNR 235, GNR 2164 and GNR 2642 annotations printed in the source transcription were used.
- [x] Added the independent party-agreement route and distinguished it from the court route, which requires absence of agreement, application on notice and good cause.
- [x] Added a court-order compliance gateway for extension/abridgement and retained the post-expiry application route.
- [x] Expanded expiry consequences to include recall, variation and cancellation; each requires the qualifying late extension order.
- [x] Refined Rule 27(4) to include either court or judge as decision-maker; no-re-service direction remains conditional on revival.
- [x] Added theorems for court-order gateway, agreement route, expiry recall, condonation good cause, revival after applicant default and no-re-service after revival.
- [x] Added `docs/RULE27_EXTENSION_AND_CONDONATION_AUDIT.md`, updated the master matrix and reconciled provenance to **3,742 declarations**.
- [ ] Add negative witnesses for no agreement/notice/good cause, party agreement, after-expiry extension, each recall/variation/cancellation action, condonation and revival.
- [ ] Specify order-term alternatives without inventing a closed list; identify when the court has made an extension order versus a consequence-adjustment order.
- [ ] Integrate Rule 27 relief with Rule 26 bar state without assuming automatic removal of a bar.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest commits.
- **Rule 27 remains Partial.** The agreement/court routes and discretionary consequences are explicit; terms and adversarial evidence remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 27 — extension, condonation and rule nisi revival — 30 December 2026

- [x] Re-inspected `Uniform-Rules-of-Court.md:1984–2005`; only Rule 27 and its inline amendment annotations were admitted.
- [x] Separated party agreement from the court-application route under Rule 27(1).
- [x] Made the court route expressly depend on a time limit prescribed by the Rules or an order of court, absence of party agreement, application on notice and good cause.
- [x] Preserved post-expiry extension and made recall/variation/cancellation of expiry consequences dependent on a late extension/abridgement order.
- [x] Added explicit good-cause condition for condonation without importing Rule 27(1)'s notice requirement into Rule 27(3).
- [x] Added rule nisi revival precondition (discharge by applicant's default) and made no-reservice direction conditional on revival.
- [x] Added `docs/RULE27_EXTENSION_CONDONATION_AUDIT.md`, updated the master matrix and reconciled provenance. The eight-module inventory now records **3,742 declarations**.
- [ ] Add positive and negative witnesses for agreement/application, time-limit scope, notice, good cause, post-expiry relief, each expiry-consequence remedy, condonation, revival and no-reservice.
- [ ] Integrate Rule 26 bar facts with Rule 27 extension and condonation without treating relief as automatic.
- [ ] Test Rules-prescribed, court-order-fixed and prior-extension-order-fixed time limits separately.
- [ ] Add explicit judicial-term and recall/variation/cancellation outcome tests.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm latest Lean, unfinished-proof/axiom, provenance, Pages/source-consistency and browser acceptance.
- **Rule 27 remains Partial.** Gateways and consequences are now explicit; exhaustive adversarial and source-version proof remains open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.


- [x] Rule 27's integrated Lean build and unfinished-proof guard passed in [Lean formalisation run #52634444828](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52634444828), commit `cdccbe3dbda3698b40d3ea450b06b9389973d58f`. The provenance inventory was subsequently reconciled to the current source count of 3,742 declarations; Pages/source-consistency validation is pending for that exact count.



## Rule 27 — extension, condonation and rule nisi revival — 30 December 2026

- [x] Rechecked Rule 27(1)–(4) against `Uniform-Rules-of-Court.md:1984–2005`; retained only the inline amendment annotations in that source.
- [x] Corrected a semantic overstatement: party agreement is not represented as a Rule 27(1) court-relief route. It is the condition that excludes the court's Rule 27(1) power; no independent legal effect of the agreement is inferred.
- [x] Preserved the distinction between time extension/abridgement, adjustment of expiry consequences, condonation of non-compliance, and revival of a rule nisi.
- [x] Added negative Lean countermodels for agreement, time outside the prescribed/ordered scope, missing notice, missing good cause, and absence of non-compliance for condonation.
- [x] Updated the Rule 27 clause audit and master matrix; reconciled the eight-module provenance inventory to **3,742 declarations** and refreshed all source line references.
- [ ] Add separate negative witnesses for absence of extension order before recall, variation or cancellation; test each remedy independently.
- [ ] Add rule nisi negative witnesses for no applicant-default discharge, revival without discharge, and no-reservice direction without revival; exercise both court and judge actor routes.
- [ ] Integrate Rule 26 barred-pleading state with Rule 27 extension and condonation, proving that application alone does not lift a bar.
- [ ] Test the three time-limit sources expressly: prescribed by the Rules, fixed by a court order, and fixed by an order extending/abridging time; use only source text in this repository.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run final Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance on the same final commit.
- **Rule 27 remains Partial.** The agreement gateway correction and first adversarial witnesses are in Lean; integrated bar/remedy proof and source-version evidence remain outstanding.
- **Source restriction:** no authority outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 28 — amendment procedure, deemed consent and consequential adjustment — 30 December 2026

- [x] Re-inspected Rule 28(1)–(10) at `Uniform-Rules-of-Court.md:2006–2049`, Rule 1 court-day convention and the Rule 26 seasonal proviso. Only sources and inline annotations in the repository transcription were used.
- [x] Tightened notice eligibility: notice route is for a non-sworn document filed in proceedings, with all-party notice, particulars, ten-day objection period and stated consequence.
- [x] Replaced the broad “no objection” proposition with a valid-objection test: objection must be written, timely and state clear/concise grounds. Late or defective objections do not block deemed consent after expiry.
- [x] Computed objection-period expiry from the notice date; unopposed amendment effect has a separate 10-day window after that expiry.
- [x] Added the leave-application-lodged condition and 10-day application window after a valid objection.
- [x] Separated court-authorised timing from page-delivery compliance; all relevant amended pages must be delivered unless court otherwise directs.
- [x] Added sworn-statement amendment leave requirement, costs-liability/override, affected-party Rule 23/30 routes, and discretionary pre-judgment general leave.
- [x] Added boundary regressions for objection expiry and unopposed amendment effect; added `docs/RULE28_AMENDMENT_AUDIT.md`, updated the master matrix and reconciled provenance to **3,760 declarations**.
- [ ] Add negative witnesses for sworn-statement notice route, non-filed documents, missing notice/particulars, defective/late objection, missing leave application, late effect, missing amended pages, consequential adjustment and costs override.
- [ ] Resolve Rule 26 seasonal-exclusion interaction for Rule 28(5)–(7) amendment-effect/page-delivery periods strictly from Rules 26 and 28 as transcribed; do not infer a blanket pause.
- [ ] Add cross-year, month-end, leap-year, public-holiday and invalid-date fixtures for all Rule 28 10/15-day periods.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance after the latest Rule 28 commits.
- **Rule 28 remains Partial.** The primary routes and deadlines are explicit; seasonal scope, countermodels and source/version proof remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 29 — closure of pleadings and trial set-down notice — 30 December 2026

- [x] Rechecked Rule 29(1)(a)–(d) and (2)(a)–(b) against `Uniform-Rules-of-Court.md:2050–2075`; no external source admitted.
- [x] Added explicit positive theorems for all four closure routes: joinder without new matter/further pleading; expiry of last day for replication/subsequent pleading without filing; written agreement filed with Registrar; inability to agree followed by party application and court declaration.
- [x] Added theorems requiring Registrar notification to all parties and trial-set-down notice to all parties by the party who applied for the date within the Rule 29(2)(b) period.
- [x] Preserved the executable 10/11-court-day trial-notice boundary fixtures.
- [x] Updated the clause audit, master matrix and eight-module provenance inventory to **3,766 declarations**; exact provenance-count guard refreshed.
- [ ] Add negative countermodels for each closure route, including written agreement not filed, joined issue with new matter/further pleading, and court closure without application or inability to agree.
- [ ] Add cross-year, leap-year, public-holiday and invalid-date fixtures for Rule 29(2)(b).
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance on the same final commit.
- **Rule 29 remains Partial.** All six positive route/recipient theorems compile; negative branch evidence and source-version proof remain open.
- **Source restriction:** only Rule 29 and Rule 1 text directly included in the repository source documentation was used.



## Rule 29 — pleadings closure and trial set-down notice — 30 December 2026

- [x] Re-inspected `Uniform-Rules-of-Court.md:2050–2075`; no source outside the directly documented Rule 29 text and Rule 1 calendar was used.
- [x] Split Rule 29(1)(a) into joined issue, no new matter and no further pleading.
- [x] Split Rule 29(1)(b) into expiry of the last allowed day and non-filing of the further pleading.
- [x] Retained the filed-written-agreement route and the disagreement/application/court-declaration route as separate alternatives.
- [x] Added negative witnesses for each missing closure condition, unfiled agreement, absent application/declaration, registrar failure, applicant failure to notify, and invalid trial-notice date.
- [x] Retained the executable 10-court-day trial set-down notice period and existing positive route theorems.
- [x] Updated the combined Rules 28–30A audit, master matrix and provenance. The eight-module inventory now records **3,767 declarations**.
- [ ] Add positive fixture coverage for each of the four closure routes.
- [ ] Confirm 10/11-day and invalid-date boundaries in the integrated Lean run; add month-end, cross-year, leap-year and public-holiday fixtures.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance, Pages/source-consistency and browser acceptance after the latest Rule 29 commits.
- **Rule 29 remains Partial.** Closure conditions are now granular and adversarial negatives are present; positive route and source-version evidence remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rules 30 and 30A — irregular proceedings and default notice — 30 December 2026

- [x] Rechecked Rule 30(1)–(5) at `Uniform-Rules-of-Court.md:2076–2113` and Rule 30A(1)–(2) at `:2114–2134`; the repealed Rule 30(5) remains non-operative.
- [x] Rule 30 now expressly requires the irregular step to have been taken by another party; applicant standing remains separate.
- [x] Rule 30(3) now models the hearing, finding of irregularity/impropriety and all/some-party whole/part scope for set-aside relief; dedicated theorems extract the hearing/finding/scope and other-order gateway.
- [x] Rule 30(4) now restricts the exception to a court-order compliance stay to an extension application as the only further step; both the principal and supplementary predicates align.
- [x] Rule 30A notice now expressly requires it to be given by another party and delivered to the defaulting party; theorem extracts both requirements.
- [x] Reconciled eight-module provenance to **3,773 declarations** and refreshed exact declaration-count guard.
- [ ] Add Rule 30 10/11, 10/11, 15/16 sequential boundary and invalid-date tests; negative witnesses for applicant step, standing, other-party step, hearing, irregularity finding and scope.
- [ ] Add Rule 30(4) negative case where a non-extension further step accompanies an extension application.
- [ ] Add Rule 30A actor/recipient negative cases, 10/9-day boundary, cured/continuing-default and compliance/strike-out/other-order alternatives.
- [ ] Confirm Rule 30A default notice actor/recipient and timing against all permitted source versions and annotations in the repository only.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance on the same final commit.
- **Rules 30 and 30A remain Partial.** Their key actor, hearing and exception semantics are now explicit; full adversarial and source-version proof remains open.
- **Source restriction:** no legal source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 30 — irregular proceedings and remedy sequence — 30 December 2026

- [x] Re-inspected `Uniform-Rules-of-Court.md:2076–2113`; only Rule 30, Rule 1 and inline amendment/repeal annotations in the supplied transcription were admitted.
- [x] Preserved the three sequential court-day periods: 10 days from awareness to written notice; 10 days for the opponent to cure; 15 days after expiry of the cure period for the application.
- [x] Required the irregular step to be taken by another party and the applicant to be a party to the cause; retained notice to all parties, particulars and no-knowing-further-step conditions.
- [x] Added a hearing prerequisite for Rule 30(3) remedies, together with the irregularity finding and set-aside scope.
- [x] Made the Rule 30(4) extension application the only permitted further step before compliance with the court order.
- [x] Added positive/negative remedy and extension-only witnesses; date tests reject application on the cure expiry date and invalid dates, and accept the next day.
- [x] Updated the combined audit and master matrix; reconciled the eight-module provenance inventory to **3,773 declarations**.
- [ ] Add full 10/11-day and 15/16-day boundary matrices for each sequential clock, including cure expiry and post-expiry application.
- [ ] Add explicit negative witnesses for applicant's knowing further step and remedy scope alternatives; broaden cross-year, month-end, leap-year and holiday fixtures.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Confirm integrated Lean, unfinished-proof/axiom, provenance, Pages/source-consistency and browser acceptance after the latest Rule 30 commits.
- **Rule 30 remains Partial.** The standing, sequence, hearing, remedy and extension-only rules are explicit; exhaustive boundaries and source-version proof remain open.
- **Scope rule:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 31 — confession, default judgment, registrar route and rescission — 30 December 2026

- [x] Rechecked Rule 31(1)–(6) against `Uniform-Rules-of-Court.md:2135–2251`; only the source transcription and its inline amendment annotations were used.
- [x] Corrected the confession predicate so it requires an actual whole/part confession, excludes divorce/nullity relief, and requires personal signature plus independent attorney witness or affidavit verification.
- [x] Added a distinct Rule 31(3) model for a plaintiff barred from delivering a declaration: defendant sets the action down and applies either for absolution from the instance or, after adducing evidence, for judgment.
- [x] Corrected the registrar default route so five-day notice is conditional on plea default; it is not imposed on the separate failure-to-deliver-notice-of-intention-to-defend route.
- [x] Updated the master matrix and reconciled provenance to **3,776 declarations** across eight Lean modules.
- [ ] Complete Rule 31(5)(b) registrar disposition alternatives, open-court referral option, recording duty and residential-special-execution mandatory referral.
- [ ] Formalise Rule 31(5)(e) costs bands and conditions strictly from the supplied Rule 31 and referenced Rule 70 text in this same source document; do not import any external tariff.
- [ ] Complete Rule 31(5)(d) reconsideration application/set-down date calculation and all 20/21-day boundaries.
- [ ] Complete Rule 31(6)(a) consent-based rescission and Rule 31(6)(b)–(d) paid-debt rescission, including separate 10-day service and hearing lead times and Form 2B/2C fields.
- [ ] Add 5/6-day, 10/11-day, 20/21-day and invalid-date fixtures; add negative witnesses for each confession/default/rescission branch.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser acceptance on the same final commit.
- **Rule 31 remains Partial.** The confession, barred-declaration and plea-default notice omissions have been corrected; registrar alternatives, rescission and source-version proof remain outstanding.
- **Source restriction:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 32 — summary judgment — 30 December 2026

- [x] Re-read the complete supplied Rule 32 text at `Uniform-Rules-of-Court.md:2252–2353`, including amendment annotations and repealed subrule (8A). No external legal source was consulted or added.
- [x] Tightened the application model so interest/costs associated with an eligible claim are included when claimed.
- [x] Corrected the defence model's alternative routes: satisfactory security; or bona fide defence supported by a timely affidavit with full disclosure; or bona fide defence supported by oral evidence only where the court grants leave and the oral evidence itself fully discloses the grounds and material facts.
- [x] Removed an unsound implication that oral-evidence route must also satisfy affidavit-only disclosure fields.
- [x] Added theorem-level extraction for the permitted defence route, Rule 32(4) plaintiff-evidence/cross-examination limits, leave terms, and the conditional cost-order grounds under subrule (9).
- [x] Reconciled the eight-module declaration inventory to **3,803 declarations across 336 module/section groups** and refreshed the exact-count CI guard. The provenance append includes previously unindexed Rule 32 declarations and the newly added declarations.
- [ ] Add executable date arithmetic for 15 days after plea, 15 days from delivery of liquid-document notice to hearing, and five days before hearing; include exact-boundary, one-day-short/late and invalid-date cases.
- [ ] Add independent negative witnesses for each affidavit field, security satisfaction, bona fide defence, oral leave, oral disclosure, plaintiff evidence limitation, cross-examination, split-defendant orders, partial-claim paid-balance exception, leave terms and each costs ground.
- [ ] Model and test the court's express power to put elucidating questions to oral witnesses without turning it into cross-examination.
- [ ] Check Rule 32 claim eligibility exhaustively against the existing typed eligible-claim enumeration and the source's "only" restriction.
- [ ] Complete source/version proof, including Gazette page-image verification and historical text, strictly from instruments and source material already included in this repository's source documentation.
- [ ] Run integrated Lean, no-sorry/axiom, provenance, source-consistency, Pages and browser acceptance on the same final commit.
- **Rule 32 remains Partial.** The affidavit/oral-evidence branch has been corrected; date arithmetic, adversarial negative coverage and source proof remain open.
- **Source restriction:** no source outside the repository's directly documented Uniform Rules source corpus was used.



## Rule 33 — special cases and separate questions — 30 December 2026

- [x] Re-read Rule 33(1)–(6) in the repository's supplied consolidation at `Uniform-Rules-of-Court.md:2354–2435`; no source outside the documented corpus was used.
- [x] Replaced the over-compressed Rule 33(4) condition with separate pending-action, question, convenience, own-motion, party-application and inconvenient-separation conditions.
- [x] The party-application route now captures the rule's mandatory-order default unless the question cannot conveniently be decided separately; the court's own-motion route remains distinct.
- [x] Added Rule 33(5) decision consequences (appropriate judgment and directions for remaining issues) and Rule 33(6) agreed-facts question-of-law route (facts admitted/recorded and judgment without evidence).
- [x] Added source-linked provenance entries and reconciled the declaration inventory to **3,798 declarations**.
- [ ] Add negative witnesses for no pending action, no convenience, no separate-disposal direction, party application barred by inconvenience, and the distinct own-motion route.
- [ ] Model the optional stay of further proceedings and court discretion over disposal manner without making a stay mandatory.
- [ ] Add negative/positive tests for Rule 33(5) judgment/directions and Rule 33(6) fact admission and no-evidence judgment.
- [ ] Complete source/version and Gazette proof only from source material directly included in the repository's source documentation.
- **Rule 33 remains Partial.** The main own-motion/application distinction and agreed-law route are now explicit; adversarial coverage and source proof remain open.



## Rule 34 — offers and tenders to settle — 30 December 2026

- [x] Re-read Rule 34(1)–(14) in the supplied source at `Uniform-Rules-of-Court.md:2397–2477`, including the 2012/2023 amendment annotations. No external legal source was consulted.
- [x] Added a comprehensive safeguard record covering notice to all parties; unconditional/without-prejudice status; all/part costs and claim scope; cost-disclaimer reasons; 15-day acceptance and authorised late acceptance; registrar handover of power of attorney; 10-day payment/performance default and five-day written enforcement notice; registrar-to-judge application and costs.
- [x] Added alternative address conditions (not PO box/poste restante; within 25km of Registrar; email if available; delivery at a permitted address), costs-only application notice, without-prejudice confidentiality, post-judgment costs relevance, five-day written reconsideration notice, preserved court discretion and improper-disclosure costs sanction.
- [x] Reconciled the eight Lean modules to **3,814 declarations across 338 provenance groups** and refreshed the exact declaration-count guard.
- [ ] Correct permissive/discretionary wording and add negative witnesses for each condition, especially costs-only application, cost-disclaimer set-down, registrar handover and the court's costs discretion.
- [ ] Add executable 15-day acceptance, 10-day performance and five-day enforcement/reconsideration date calculations with exact-boundary, late and invalid-date cases.
- [ ] Add a complete Rule 34(14) mutatis-mutandis route for motion proceedings, counterclaims and Rule 13 third-party relief.
- [ ] Verify 25km/address/email alternatives and each offeror/recipient category against the exact supplied subrules.
- [ ] Complete amendment/version proof strictly from Gazette instruments already present in repository source documentation; do not import external sources.
- **Rule 34 remains Partial.** Comprehensive conditions are now represented, but adversarial testing, date arithmetic and source/version proof remain open.



## Rule 34A — interim payments — 30 December 2026

- [x] Re-read Rule 34A(1)–(11) at `Uniform-Rules-of-Court.md:2491–2555`; only the repository's supplied source text and inline annotations were used.
- [x] Added the good-cause gate for further interim-payment applications, whether the earlier application was granted or refused.
- [x] Added a quantified ceiling: payment must not exceed a reasonable proportion cap, which itself cannot exceed likely recoverable damages; contributory negligence, set-off and counterclaim are explicitly represented.
- [x] Added final adjustment routes for repayment, variation/discharge and contribution/indemnity from another defendant; scoped full payment to the plaintiff unless the court orders otherwise.
- [x] Reconciled the eight Lean modules to **3,814 declarations across 338 provenance groups**.
- [ ] Add executable arithmetic and adversarial boundary tests for the amount cap and repeat-application good-cause gate.
- [ ] Distinguish discretionary judicial decisions from mandatory preconditions and add negative witnesses for missing insurance/means, liability/judgment gateway, no proof, premature disclosure and discontinuance without consent.
- [ ] Test each repayment, variation, discharge and contribution/indemnity route separately, including recovery limits.
- [ ] Formalise and test the Rule 34A(11) mutatis-mutandis application to claims in reconvention.
- [ ] Complete source/version proof from instruments directly included in repository source documentation only.
- **Rule 34A remains Partial.** Good cause, a quantified reasonable-proportion cap and adjustment alternatives are now explicit; discretion, adversarial tests and source/version proof remain open.



## Rule 35 — discovery, inspection and production — 30 December 2026

- [x] Re-read Rule 35(1)–(15) against the supplied source at `Uniform-Rules-of-Court.md:2556–2724`; no external authority was used.
- [x] Tightened the initial discovery-demand model to require relevance to a matter in question, possession/control and coverage of copies and tape recordings.
- [x] Made the Form 11 discovery affidavit explicitly sworn, in addition to the 20-day/court-ordered period and separate held/objected/formerly-held schedules.
- [x] Corrected the Form 15 pleading-reference notice to distinguish the three statutory response routes: inspection/copy; written objection with grounds within 10 days; or sworn non-possession statement within 10 days with known whereabouts.
- [x] Added theorem-level checks for sworn Form 11 and existence of a defined Form 15 response route.
- [x] Reconciled provenance to **3,843 declarations across 344 module/section groups**.
- [ ] Add negative witnesses for missing relevance, possession/control, copies/tapes, oath, each affidavit schedule, privilege exclusions and the bundle description rule.
- [ ] Add exact-day and late-day fixtures for 20-day discovery, 10-day further-discovery/Form 15 responses, 5-day Form 13/14 inspection, 15-day trial particulars and 10-day admission.
- [ ] Test non-disclosure consequences, court leave, court-ordered production, compliance/dismissal/strike-out discretion, and third-party/RAF/cessionary routes.
- [ ] Add adversarial tests for each of the three Form 15 responses and for post-appearance pleading inspection.
- [ ] Complete source/version and amendment proof only from Gazette instruments and source material already included in the repository source documentation.
- **Rule 35 remains Partial.** Core subrules 1–15 are represented; adversarial boundary coverage and independent source proof remain open.



## Rule 36 — inspections, examinations and expert testimony — 30 December 2026

- [x] Re-read Rule 36(1)–(8) and the visible continuation at `Uniform-Rules-of-Court.md:2725–2850`; no external source was consulted.
- [x] Added a distinct second-and-final medical examination gateway, requiring a prior examination and that further examination be necessary or desirable for full information.
- [x] Added the death-damages claimant examination route where the claimant's health is alleged relevant and an examination is requested.
- [x] Added a property inspection/examination model with relevant condition, notice at any stage, possession/control or reliance, a maximum 10-day availability period, and prejudice/judge-dispute conditions.
- [x] Reconciled provenance to **3,843 declarations across 344 module/section groups**.
- [ ] Add exact-day tests for 15-day examination notice, five-day objections, 10-day medical records/property availability, two-month reports, five-day report notice and expert disclosure periods.
- [ ] Add expense calculations and caps for immobility, attendant, actual lost remuneration and witness-scale expenses; preserve costs-in-cause unless court directs otherwise.
- [ ] Add negative witnesses for each medical notice field, objection ground/alternative, deemed agreement, judge application, records inability, second/final exam and death-claimant trigger.
- [ ] Model property material-prejudice refusal and judge's full range of appropriate orders.
- [ ] Inspect and formalise Rule 36(9) onward from the permitted source text; current targeted model coverage must not be mistaken for complete Rule 36 coverage.
- [ ] Complete expert notice/report and joint expert deadline boundary tests and permitted-corpus source/version proof.
- **Rule 36 remains Partial.** Further examination, death-claimant and property inspection branches are now explicit; remaining subrules, adversarial tests and source proof remain open.


## Rule 36 — objection and report precision — 30 December 2026

- [x] Corrected Rule 36(3) objection handling so alternative place/date/time particulars are required only for objections on those grounds, and increased expense particulars only for expense objections.
- [x] Made the written report and statement of examination results/relevant opinions explicit in Rule 36(8), with theorem-level extraction.
- [x] Added the corresponding provenance entries; inventory now **3,843 declarations across 344 module/section groups**.
- [ ] Add independent negative witnesses for each objection category, report content and deadline boundary; complete the outstanding Rule 36 source/version proof.



## Rule 37 — pre-trial conference — 30 December 2026

- [x] Re-read Rule 37(1)–(11) at `Uniform-Rules-of-Court.md:2851–2965`; no outside source was used.
- [x] Corrected the non-case-managed conference notice model: defendant's 30-day notice is a fallback only after plaintiff's 10-day default; disagreement on date/time/place goes to the Registrar.
- [x] Added an explicit Rule 37(6)(a)–(l) minutes-content checklist, including proof agreements, document copying/proof and Rule 38A referee issues.
- [x] Added judge-conference safeguards for own-motion/party request, consent-based directions and condonation, confidentiality of settlement reactions, and signed minutes filed within five days or a longer judge-directed period.
- [x] Corrected the advocate-fee exclusion to preserve the express Rule 37(8)(a) judge-conference exception.
- [x] Reconciled provenance to **3,843 declarations across 344 module/section groups**.
- [ ] Add exact 10/30/30/10/25/5/10-day boundary fixtures and invalid-date cases.
- [ ] Add negative witnesses for every Rule 37(6) minutes item and the judge-conference consent/confidentiality/direction branches.
- [ ] Model the full costs consideration as a court duty and the advocate-fee exception with adversarial tests.
- [ ] Complete integration with Rule 37A, including the non-application of Rule 37 except where Rule 37A expressly provides.
- [ ] Complete permitted-source Gazette/version proof and independent review.
- **Rule 37 remains Partial.** Fallback, registrar referral, minutes content and judge-conference safeguards are more explicit; integrated Rule 37A coverage, adversarial tests and source proof remain open.



## Rules 38 and 38A — procuring evidence and referee referrals — 30 December 2026

- [x] Re-read the complete supplied Rule 38 and Rule 38A text at `Uniform-Rules-of-Court.md:3257–3429`; no external sources were used.
- [x] Rule 38 commission model now distinguishes evidence taken before/during trial, court terms for use of deposition, the within-Republic commissioner subpoena route, and oral examination in the parties' presence with cross-examination/re-examination unless interrogatories are directed.
- [x] Rule 38 affidavit evidence now expressly includes court-set terms and conditions; audiovisual evidence now requires a court order as well as the application, draft order, witness/premises particulars, real-time audio/video and court directions.
- [x] Reconciled provenance to **3,843 declarations across 344 module/section groups**.
- [x] Rechecked the existing Rule 38A model: it already covers written party consent and signature, referee identity/work address/expertise/rates, issues/materials/powers/timeframe, court confirmation, reasons/suitability, referee consent/availability/expertise and remuneration alternatives.
- [ ] Add adversarial negative witnesses for privilege, document/thing production deadlines, commission oral/interrogatory routes, commissioner objections, transcript certification, audiovisual order fields and Rule 38A consent/application fields.
- [ ] Add exact 10/5-day Rule 38 production/notice fixtures and Rule 38A remuneration/timeframe boundary tests.
- [ ] Complete source-version proof from source material directly included in the repository documentation only.
- **Rules 38 and 38A remain Partial.** Main evidence/commission/audiovisual and referee consent/application structures are represented; adversarial testing and source proof remain open.


## Rule 38 — audiovisual order gateway — 30 December 2026

- [x] Added a theorem extracting the requirement for an actual court order and directions governing the taking and recording of audiovisual evidence under Rule 38(9).
- [x] Reconciled the declaration inventory to **3,835 declarations across 343 provenance groups**.
- [ ] Add negative witnesses for missing court order, draft order fields, real-time audio/video and directions; finish all Rule 38 deadline/privilege/commission tests.


## Rule 41 — adversarial withdrawal and settlement regression tranche — 30 December 2026

- [x] Re-read Rule 41(1)–(4) in the repository's supplied consolidation at `Uniform-Rules-of-Court.md:3660–3694`; no source outside the repository's directly documented Uniform Rules corpus was used.
- [x] Added independent positive witnesses for withdrawal before set-down and the two separate post-set-down gateways (party consent and court leave).
- [x] Added a negative witness showing that delivery of a withdrawal notice remains required even before set-down.
- [x] Added costs witnesses for the court-order effect of a costs undertaking, request-triggered taxation, and the exclusion of a costs application where consent was included.
- [x] Added whole/partial abandonment positive and missing-notice negative witnesses.
- [x] Added Rule 41(3) positive, negative and no-trigger witnesses for immediate registrar notification.
- [x] Added independent settlement-enforcement negatives for proceedings already withdrawn, insufficient notice, and failure to notify all interested parties.
- [x] Committed the regression tranche to `main` in commit `a24f779ec8911d3a38004c1e27a0d2a0d908922d`.
- [x] Lean build passed in [run 52653315004](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52653315004); subsequent Pages/source-consistency checks passed in [run 52657199066](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52657199066).
- [ ] Expand Rule 41's semantic audit to postponement and discontinuance edge cases, confirm the complete amendment chain from the repository's admitted source records, and obtain independent legal review.
- **Rule 41 remains Partial.** The new tests improve the branch evidence but do not establish complete source/version fidelity or exhaust every legal effect.
- **Source boundary:** no external case law, commentary, legislation, or web-search source was introduced.



## Rule 40 — legal assistance to indigent persons — 30 December 2026

- [x] Re-read Rule 40(1)–(7) at `Uniform-Rules-of-Court.md:3569–3659`; no outside legal sources were used.
- [x] Separated applicant eligibility from the registrar's referral duty: the registrar referral is conditional on application and the applicant appearing to meet the Rule 40(2)(a) means threshold.
- [x] Added the discretionary replacement-practitioner route where an attorney or advocate becomes unable to act.
- [x] Added the signed statement of gratuitous representation and preserved judge-leave control over practitioner withdrawal, settlement, compromise or discontinuance.
- [x] Added the opponent's any-time on-notice application and the court's dismissal/debarment/costs outcomes.
- [x] Added Rule 40(7) costs distribution: sheriff process/execution charges first, then attorney/advocate fees allowed on taxation, pro rata if needed.
- [x] Reconciled provenance to **3,843 declarations across 344 module/section groups**.
- [ ] Add negative witnesses for registrar eligibility/referral, means affidavit threshold, signed undertaking, rotation/replacement discretion, judge leave and opponent remedies.
- [ ] Add cost-distribution tests for no costs award, partial recovery and pro-rata insufficiency; preserve court discretion on opponent application.
- [ ] Complete amendment/version proof strictly from the repository's directly documented source corpus.
- **Rule 40 remains Partial.** Subrules (1)–(7) now have explicit targeted structures, but negative coverage, source proof and independent review remain open.


## Rule 41A — adversarial mediation lifecycle regressions — 30 December 2026

- [x] Re-read Rule 41A(1)–(9) against the supplied current Rule text and the directly documented GN R.6230/2025 overlay; no source outside the repository's documented source corpus was introduced.
- [x] Added positive and negative commencement witnesses for the voluntary agreement route, post-commencement leave and the joint signed election minute.
- [x] Added good-cause extension and missing-good-cause negative witnesses for the 30-day mediation period.
- [x] Added multiple-party continuation and multiple-issue litigation witnesses, including the negative refusal branch.
- [x] Added confidentiality exception witnesses, completion/minute filing witnesses, and settlement/without-prejudice/mediator-fee witnesses.
- [x] Committed the test tranche to `main` in commit `e0836977b4ac888f2e9d50535720f62b42314e3e`.
- [x] Corrected the completion fixtures to satisfy the actual/deemed suspension-expiry branch; the integrated Lean build passed for the corrected Rule 41A test commit `e7ea3a682ea96b5b7d5c59921edcd4e7e5341234` ([run 52654954917](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52654954917)).
- [ ] Add executable date-boundary tests for the 30-day completion, five-day extension notice and five-day joint minute; reconcile every notice and suspension route with Rule 37A and the exact 2025 amendment text.
- [ ] Complete independent source/version review and human legal review.
- **Rule 41A remains Partial.** The new tests cover key lifecycle branches but do not establish all deadlines, role/recipient conditions or amendment fidelity.
- **Source boundary:** only Rule 41A in the supplied consolidation and its already documented GN R.6230/2025 overlay were used.


## Rule 43 — exact service-address distance boundaries — 30 December 2026

- [x] Re-read Rule 43(2)(b) and Rule 43(3)(b) in the supplied consolidation at `Uniform-Rules-of-Court.md:3856–3914`; no external authority was used.
- [x] Added a numeric metre-based predicate for the applicant's 25km service address and the respondent's 15km address.
- [x] Added inclusive-boundary witnesses at exactly 25,000m and 15,000m, plus negative witnesses at 25,001m and 15,001m.
- [x] Indexed the model in `LEAN_MODEL_PROVENANCE.md`, the semantic register, source coverage and README.
- [x] Lean build passed in [run 52655728345](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52655728345); Pages/source-consistency checks passed in [run 52656429566](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52656429566).
- [ ] Continue Rule 43 with precise deadline boundaries, applicant/respondent notice exceptions, default-bar and registrar-hearing transitions, and the judicial remedy limits.
- **Rule 43 remains Partial.** The address-distance limits are now numerically executable; other subrule and source-version gaps remain.


## Rule 44 — personal service and continuation regression tranche — 30 December 2026

- [x] Re-read Rule 44(1)–(2) in the supplied consolidation at `Uniform-Rules-of-Court.md:3915–3927`; no outside source was used.
- [x] Added positive witnesses for personal service and the court-authorised alternative service route.
- [x] Added a negative witness where neither personal service nor court authorisation exists.
- [x] Added a continuation witness for an undefended postponed divorce/nullity claim even though evidence has already been given, and separate negatives for defended and non-postponed claims.
- [x] Committed the regression tranche to `main` in commit `42afa3a6110828c3bb0ee40006d03ffd5b3253b2`.
- [x] Integrated Lean build for both the Rule 43 distance and Rule 44 service/continuation witnesses passed in [run 52655728345](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52655728345); Pages/source checks passed in [run 52656429566](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52656429566).
- [ ] Complete the source amendment chain and any source-image proof strictly from the repository's documented source material; obtain independent legal review.
- **Rule 44 remains Partial.** The two operative subrules now have direct positive/negative witnesses; source/version proof remains open.


## Rule 45 — garnishee and sale-condition adversarial tranche — 30 December 2026

- [x] Re-read the directly supplied Rule 45(7), 45(11) and 45(12)(b)–(g) text at `Uniform-Rules-of-Court.md:3928–4177`; no outside legal authority was introduced.
- [x] Added a reusable neutral garnishee fixture and positive/negative witnesses for partial admission, no-admission trial/other-just-order route, court costs discretion, disproportionate-cost auction or cession, creditor-consent condition, preservation of third-party cession/preference/retention and writ withdrawal after payment.
- [x] Added ordinary movable-sale witnesses for the Consumer Protection Act condition and electronic-auction distribution witnesses requiring compliant electronic sale notice.
- [x] Updated the Rule 45 semantic register, source coverage, README and provenance inventory; declaration inventory now **3,847 declarations**.
- [x] Integrated Lean builds passed for the garnishee and auction regression commits in [run 52656123423](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52656123423) and [run 52656257604](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52656257604); source/provenance/browser checks passed in [run 52656355314](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52656355314).
- [ ] Continue the Rule 45(8) incorporeal attachment alternatives and Rule 45(11) ranking/distribution edge cases; complete Rule 46/58 cross-rule proofs and unchanged-text/version proof.
- **Rule 45 remains Partial.** The new tests strengthen the garnishee and auction branches but do not close the cross-rule, amendment-chain or independent-review requirements.
- **Source boundary:** only the repository's supplied Rule 45 consolidation and its directly documented GN R.5560/2024 Gazette crosswalk were used.


## Rule 46A — primary-residence and reserve-price adversarial tranche — 30 December 2026

- [x] Re-read Rule 46A(1)–(9) in the repository's supplied consolidation at `Uniform-Rules-of-Court.md:4491–4689`; no source outside the documented Uniform Rules corpus was introduced.
- [x] Added a complete neutral fixture for the 78-field residential-execution record.
- [x] Added positive/negative witnesses for the primary-residence no-other-satisfactory-means gate, non-primary-residence distinction, and registrar writ only after court order.
- [x] Added reserve-price review witnesses requiring all enumerated factors, including mortgage amounts; added a negative witness for a missing factor and for an unachieved reserve without the required sheriff report.
- [x] Added positive/negative good-cause condonation witnesses for missing Rule 46A documents and late respondent affidavits.
- [x] Updated the semantic register, README, source coverage and provenance inventory; declaration inventory now **3,848 declarations**.
- [x] Integrated Lean build passed for the corrected Rule 46A regression commit `57918bb0ac4eebaf182f0c89c8d566c2af7b3af3` ([run 52657780591](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52657780591)); Pages/source-provenance checks passed on the same fixture/namespace baseline in [run 52657597250](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52657597250). The final unused-simp-argument cleanup also passed in [run 52657874868](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52657874868).
- [x] Completed Rule 46(5)(a) actor-specific notice predicates and positive/negative witnesses for preferent creditors, rated-property local authorities, sectional-title body corporates, sheriff-impossibility and notified-creditor failure routes.
- [ ] Complete response/service-role edge cases, Rule 46A sale/eviction/transfer cross-rule proof, and source/version reconciliation from the repository's documented sources only.
- **Rule 46A remains Partial.** The central primary-residence and reserve-price judicial safeguards now have adversarial witnesses; the remaining procedural integration and source proof are open.


## Rule 45(8)–(11) — incorporeal attachment and distribution regressions — 30 December 2026

- [x] Added direct positive/negative witnesses for lease/money-security attachment, registered-right Registrar of Deeds notice, other incorporeal rights, title-document/diligent-search requirement and immovable-rights Deeds Registry notice.
- [x] Added third-party pledged/leased/conditional-sale interest notice witnesses, separately proving the original-warrant inspection power is not an additional attachment prerequisite.
- [x] Added distribution witnesses for prior-hypothec preservation, pro-rata ranking of writs lodged by sale day subject to Rule 46 preference, mandatory 10-day inter-sheriff notice, taxation on debtor application and refund of costs disallowed on taxation.
- [x] Updated Rule 45 semantic register, README, source coverage and declaration line references. No new named declarations; inventory remains **3,848**.
- [x] Lean build passed in [run 52658861731](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52658861731); Pages/source-consistency checks passed in [run 52658921323](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52658921323).
- [ ] Complete Rule 46/58 cross-rule proof and remaining amendment/version reconciliation from the repository's documented source material only.


## Rule 46(5)(a) — preferent-creditor notice actors and reserve-price gateway — 30 December 2026

- [x] Re-read Rule 46(5)(a)–(b) directly in the supplied consolidation at `Uniform-Rules-of-Court.md:4240–4260`.
- [x] Added a 73-field neutral Rule 46 immovable-execution fixture and seven positive/negative witnesses.
- [x] Tested the conditional notice recipients separately: preferent creditors; local authority where the property is rated; body corporate where the property is sectional title.
- [x] Tested both statutory alternatives: proof of a reasonable reserve price or written no-reserve agreement within ten days; or the sheriff's satisfaction that notification is impossible / that a notified preferent creditor failed to stipulate or agree within the notice period.
- [x] Updated Rule 46 semantic register, README, source coverage, provenance and exact declaration-count guard; inventory at that historical checkpoint **3,849 declarations** (superseded by the current 4,066-declaration inventory).
- [x] Lean build passed in [run 52659300263](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52659300263); Pages/provenance checks passed in [run 52659493315](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52659493315). The final source-coverage check is running in [run 52659500650](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52659500650).
- **Rule 46 remains Partial.** Rule 46(5)(a) actor/condition branches now have direct witnesses; GN R.3397/2023 page proof, detailed distribution arithmetic, Rule 46A sale-order integration and independent review remain open.


## Continuation audit — repository baseline, source-boundary and register reconciliation — 30 December 2026

- [x] Re-read the live repository instructions, milestone plan, source baseline, source coverage index, amendment register, Rule semantic register, subrule inventory, Lean provenance inventory, progress ledger and outstanding-boundary ledger at the current `main` head.
- [x] Confirmed the live `main` head is `72a7a24e0629568244f92001399d0ed22bacd631`; this matches the supplied checkpoint. No branch or pull request was created.
- [x] Confirmed the formalisation programme is still in Phase I. M0–M4 remain in progress; M5–M9 remain outstanding. The independent A1–A8 audit has a formal entry gate: M9 candidate SHA must first be frozen. Do not describe the current work as having completed the independent audit.
- [x] Reconciled the current provenance header against the live `docs/LEAN_MODEL_PROVENANCE.md`: 3,849 declarations across eight Lean modules and 344 module/section groups at that historical checkpoint (superseded by the current 4,066 / 372 inventory), of which 323 groups have explicit Rule/Gazette/document source links. The previous 3,843 / 335 figures in this boundary header were stale.
- [x] Reaffirmed the controlling user-imposed source restriction: Rule formalisation may rely only on `Uniform-Rules-of-Court.md` and source material already included directly in the repository's Uniform Rules source documentation. An express external-instrument cross-reference may be recorded as a dependency, but its contents must not be imported unless that instrument is already in the documented source corpus.
- [x] Identified a source-scope contamination risk in `docs/RULE48_TAXATION_REVIEW_RECONCILIATION.md`: its “Proof boundary and open work” section lists case-law authorities as review leads. Those authorities are not to be used as premises, validation sources or supporting authority for this Rule-by-Rule formalisation under the present source restriction. The Rule 48 model must be assessed only against the supplied Rule text and the directly documented Uniform Rules source materials. The existing case-law references are not treated as evidence of Rule 48 completion.
- [x] Confirmed the current milestone sequencing remains M0–M9 first, then A1–A8 after candidate freeze. A source gap blocks only the affected proposition/version; it must not stall unrelated formalisation.
- [ ] Reconcile every specialist Rule audit against the same source-boundary rule; identify and quarantine any non-admitted case law, commentary, external legislation, secondary consolidations or web-derived assertions from Rule formalisation evidence.
- [ ] Complete M1–M4 clause-by-clause source-to-predicate closure and adversarial test coverage across all 91 Rule identifiers; all current “Partial” statuses remain unchanged.
- [ ] Complete M5–M8: Schedules/forms, amendment history, Division/seat directives, integrated ontology and cross-rule assurance.
- [ ] Complete M9 and freeze the initial candidate SHA before commencing A1–A8.
- **Disposition:** no Rule or milestone is promoted to Complete by this audit. The audit is a register-integrity and source-boundary correction only; Lean was not built in this GitHub-API-only pass, so no new compilation claim is made.


## Rule 3 — directed registrar acceptance scope (30 December 2026)

Substantive Lean refinement committed directly to `main`. The Rule 3 compliance predicate previously allowed a judge-directed mandatory-acceptance route to apply to `ordinaryOfficeBusiness`, although the operative sentence concerns issuing process and accepting documents. The predicate now excludes general office business from that directed-acceptance route while retaining the mandatory acceptance consequence for the process/document task. Added an executable negative witness for general office business and a positive witness for directed acceptance of process/documents outside ordinary hours. The source used is exclusively `Uniform-Rules-of-Court.md`, Rule 3 (pinned source text in this repository).

The Rule remains Partial. This change does not resolve exact time-boundary conventions, historic amendment/source-page proof, or all exceptions. No Rule status was promoted. The provenance declaration inventory is unchanged because only an existing predicate was refined and anonymous `example` witnesses were added; the CI build and guards must still verify this.



## Integrated Rules 63–65 regression tranche and Rule 66 duplicate-model removal — 30 December 2026

- [x] Re-read Rule 63(1)–(5), Rule 64, Rule 64A, Rule 65 and Rule 66 directly in `Uniform-Rules-of-Court.md:5846–5952`. No source outside the supplied Rules transcription and the repository's already documented Uniform Rules source corpus was used.
- [x] Added six Rule 63 positive/negative regression witnesses: ordinary recognised route with a compliant no-seal certificate; no-seal route without the certificate; no recognised route; Rule 63(5) two-witness exception with and without its required witness condition; and the Rule 63(2A) overriding Convention route without ordinary subrule (2) place/signature/seal conditions.
- [x] Corrected a substantive Rule 63 semantic defect. The earlier predicate incorrectly conjoined subrule (2)'s ordinary authentication formalities with subrule (2A). The new disjunction respects the express “Notwithstanding anything in this rule” wording. The Convention authentication and Convention-party origin remain one opaque proposition; no Convention procedures or country-status material has been imported.
- [x] Added Rule 64 positive/negative witnesses separating the registrar's three-year destruction power from actual authorisation; added a Rule 64A negative witness for the criminal-record class/disposal/30-year trigger; and added Rule 65 positive/negative witnesses for the residence prohibition and compliant cross-Division commissioner route.
- [x] Removed the weaker duplicate Rule 66 writ model from `RuleSpecificModels.lean`. The canonical `Rule66WritPrescriptionStatus` model remains in `TrialAndRemedialModels.lean`, with the uninterpreted `prescriptionActSection11aIIAllowsExecution` proposition. No Prescription Act test or contents have been imported.
- [x] Added [`docs/RULE63_AUTHENTICATION_RECONCILIATION.md`](docs/RULE63_AUTHENTICATION_RECONCILIATION.md), mapping each Rule 63 subrule to its model and identifying definition/source gaps.
- [x] Updated the semantic register, master matrix and source coverage for Rules 63–66. The Lean declaration inventory is now 4,063 after removal of the three duplicate Rule 66 declarations; no Rule or milestone was promoted to Complete.
- [x] The first two Lean attempts (#52683477922 and #52683554840) failed because the initial Rule 66 test block referred to an identifier not available in the test module. The job logs were inspected; the tests were corrected to use the canonical imported model, then the duplicate weaker model was removed. The final Lean build and unfinished-proof guard passed on `a6417098c6c9a2b2ab8124b040297054a36fd48c` in [run #52684227033](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52684227033).
- [x] Regenerated the declaration line-reference inventory directly from all eight current Lean source files: 4,063 declarations across 372 groups, with 351 source-linked groups. Reconciled the Rule and amendment-instrument rows separately. The Pages provenance, source-consistency and browser-acceptance checks all passed on documentation commit `4667225fa4eaecabfbb63d71e402d4fc1bcf6c1e` in [run #52684974632](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52684974632). Earlier Pages attempts exposed stale line references; the inventory was regenerated from the source files and the full check was rerun successfully.
- [ ] Complete remaining Rule 63 document-definition typing and source-version proof; exact calendar handling and external opaque dependencies for Rules 64–66 remain open.
- **Disposition:** Rules 63–66 remain Partial. This is a validated integrated regression tranche and one semantic correction, not completion of M0–M9 or A1–A8.


## Integrated Rules 53 and 57A regression tranche — 30 December 2026

- [x] Reconciled Rule 53(2), (4), (5), (6) and (7) procedure against the supplied Rule text and the GN R.6975/2025 Rule 53 overlay already directly recorded in `docs/CURRENT_RULE_SOURCE_BASELINE.md`; no external source was introduced.
- [x] Added thirteen Rule 53 positive/negative examples covering the base review route, 10-day amendment boundary, 15-day opposition notice, conditional email/postal/fax service particulars, 30-day answering-affidavit boundary, 10-day reply boundary, court permission for further affidavits, and Rule 6 set-down delegation.
- [x] Added nine Rule 57A positive/negative examples covering the application particulars, optional combination with preservation/restraint relief, statutory provision and draft-order gates, and conditional Rule 6(11) interlocutory notice.
- [x] Corrected an over-broad Rule 57A(3)(e) predicate: discharge/variation/rescission grounds are now required only where that relief is actually sought. Appointment-only applications are not forced to plead unrelated discharge grounds. Added positive/negative regression witnesses for both branches.
- [x] POCA sections referenced by Rule 57A remain opaque; no Prevention of Organised Crime Act content was imported. Rule 53 uses only the supplied Rules transcription and the 2025 Gazette overlay already included in the repository's source documentation.
- [x] Added `docs/RULE53_57A_RECONCILIATION.md`; updated the current source baseline, source coverage, semantic register and master completion matrix. The new named fixtures are included in the Lean provenance inventory (4,065 declarations).
- [x] The Rule 53/57A regression batch passed the full Lean build and unfinished-proof guard on commit `7dd21581636c64c3ea43481b336f8988e320a91c` in [run #52685582263](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52685582263). The Rule 57A conditional-particulars correction passed on `d80e0d3a2f841e2495322f071da95d8835b98a94` in [run #52685870503](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52685870503).
- [ ] Regenerate exact declaration line references and rerun provenance/source-consistency/Pages/browser checks against the latest documentation commit.
- [ ] Continue full clause-level source proof and exception/discretion testing for Rules 53 and 57A; neither Rule is Complete.
- **Disposition:** both Rules remain Partial. This tranche is a tested expansion and one conditional-semantics correction, not completion of M0–M9 or A1–A8.


## Rule 63(1) document taxonomy and scoped discretionary acceptance — 30 December 2026

- [x] Added `Rule63DocumentKind` for deeds, contracts, powers of attorney, affidavits, solemn/attested declarations and other writings.
- [x] Added `Rule63DocumentDefinitionCompliant`: affidavits and solemn/attested declarations purporting to have been made before a section 8 officer are excluded from the Rule's document definition. The officer's statutory description remains opaque; no Justices of the Peace and Commissioners of Oaths Act text was imported.
- [x] Integrated the definition gate into ordinary authentication and the Rule 63(4) discretionary actual-signature acceptance power. The latter is also scoped to documents executed outside the Republic for use within it.
- [x] Kept Rule 63(2A)'s overriding effect limited to ordinary authentication formalities: it does not bypass the Rule 63(1) definition exclusion. Added a negative apostille/excluded-affidavit interaction witness.
- [x] Restricted the Rule 63(5) exception to a document typed as a power of attorney as well as the source's two-competent-witness condition.
- [x] Added nine additional positive/negative witnesses across document taxonomy, section 8 exclusion, Rule 63(2A), Rule 63(4) scope and Rule 63(5) document type.
- [x] The initial attempts exposed record-field indentation and an omitted simp unfolding for the new definition predicate. Both were corrected; the final integrated Lean build and unfinished-proof guard passed on `8f08935a632e33d45e1adc50cd2a808706598cb9` in [run #52687729600](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52687729600).
- [x] Regenerated exact provenance from all eight Lean modules: 4,067 declarations, with the Rule 63 document-kind inductive and definition predicate added to the Rules 63–67A provenance group. Provenance validation passed in [run #52688016599](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52688016599); the Rule 63 source-document and Pages/source-consistency checks passed in [run #52688217700](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52688217700).
- **Disposition:** Rule 63 remains Partial. The Rule 63(1) document classes are now typed, but section 8 officer identity, context exceptions, Convention content/status and complete source/version proof remain open.


## Rule 49A — fee-waiver discretion and representation-sensitive responsibility — 31 December 2026

- [x] Reconciled the current GN R.6975/2025 Rule 49A(1)(b) record-copy route against the amendment material already included in the repository's source documentation.
- [x] Corrected the fee model: appellant access to record copies requires payment of the prescribed fee or the registrar's actual discretionary no-fee decision after forming the opinion that the appellant is too poor. Poverty alone does not waive the fee; a waiver decision must result in no-fee provision.
- [x] Corrected Rule 49A(4) responsibility: the legal representative is responsible where the appellant is represented by an attorney; the DPP is responsible where the appellant is unrepresented. The model no longer accepts an untyped disjunction that can assign both or neither actor.
- [x] Added sixteen positive/negative witnesses across the 10-day notice boundary, represented/unrepresented notice channels, email-if-available condition, fee payment, poverty without waiver, waiver without the poverty opinion, no-fee provision following waiver, conditional record-copy request, offline four-copy requirement and representation-specific record responsibility. Both the secondary 2026 model and the integrated current-version model now apply the request gate.
- [x] The fee-waiver/representation correction passed in [Lean run #52946107958](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52946107958); the secondary request-scope refinement passed in [Lean run #52947417713](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52947417713); the integrated current-version predicate and its statutory-gate witnesses passed in [Lean run #52949520713](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52949520713). An initial canonical-model test run failed because two existing statutory-gate fixtures did not yet mark the copy request; those fixtures were corrected and the final build passed.
- [x] Regenerated the 4,085-declaration provenance line references after the request-scope refinement; the provenance and source-consistency checks passed in [Pages run #52949609566](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52949609566).
- [ ] Continue source-boundary-limited proof of the remaining Rule 49A subrules, interactions and historical transitions; the Rule remains Partial.
- **Disposition:** this closes two identified semantic defects and adds adversarial tests. It does not complete Rule 49A or the project milestones.


## Rule 64A — complete trigger-boundary regression batch — 31 December 2026

- [x] Added a positive witness where the defined criminal-record class, disposal and 30-year period are all present and transfer has occurred.
- [x] Added three separate vacuity-boundary witnesses showing that no transfer duty is activated by a non-criminal record, an undisposed criminal case, or a case short of the 30-year threshold.
- [x] Retained the negative compliance witness showing that failure to transfer when all three trigger conditions are present is non-compliant.
- [x] The full Lean build and unfinished-proof guard passed on commit `8bc68bf3996740d3ae09b7e636803bf45553a2ec` in [run #52947163038](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52947163038).
- [ ] Refresh Pages/browser/source checks against the latest code and progress entry.
- **Disposition:** Rule 64A remains Partial. Archives Act content, custody mechanics, exact time computation and source/version proof remain open.


## Rule 64 — registrar-filed document scope — 31 December 2026

- [x] Corrected the destruction-power predicate to include the express source condition that the documents are filed in the registrar's office and relate to the qualifying matter.
- [x] Added a negative witness showing that the three-year, undisposed, unwithdrawn and Archives Act conditions do not confer the power where no qualifying registrar-filed documents are present.
- [x] Updated all Rule 64 and Rule 64A fixtures to make the newly explicit document-scope field visible; the Rule 64A criminal-record transfer trigger remains independent of Rule 64 civil-file destruction.
- [x] Regenerated exact declaration line references for the 4,085-declaration inventory; Pages provenance/source checks passed in [run #52948437028](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52948437028).
- [x] The full Lean build and unfinished-proof guard passed after correcting the missing/duplicate fixture fields in [run #52948620710](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52948620710).
- **Disposition:** Rule 64 remains Partial. Archives Act content, exact anniversary computation and source/version proof remain open.


## Rule 49A — section 315(3) scope boundary for appellant record copies — 31 December 2026

- [x] Corrected both Rule 49A current-version record-copy predicates so that an appellant copy request is valid only in an appeal under section 315(3) to the full court.
- [x] Added a negative witness rejecting an appellant record-copy request outside the section 315(3) full-court route.
- [x] Updated the existing section 316(5)(b) gate witnesses and record-applicability tests to declare their copy request explicitly; otherwise those tests would fail for an unrelated omitted request condition.
- [x] The integrated Lean build and unfinished-proof guard passed in [run #52950031714](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52950031714).
- [ ] Verify exact provenance/source consistency and Pages/browser checks after the new scope witness.
- **Disposition:** Rule 49A remains Partial. This closes the model's request-scope overreach but not the complete source/version and statutory interaction audit.


## M1 source-boundary inventory — Act-reference identity guard — 31 December 2026

- [x] Scanned the supplied Uniform-Rules-of-Court.md transcription for Act-number citations and reconciled the complete set of 22 distinct identifiers against docs/UNIFORM_RULES_SOURCE_BOUNDARY_AUDIT.md.
- [x] Added the omitted Constitution identifier, Act 108 of 1996, to the audit table.
- [x] Added a deterministic guard to scripts/check-legal-coverage.py comparing the Act-number set in the supplied Rules text with the audit table; the check includes a negative fixture proving that an omitted identifier is detected.
- [x] The check is limited to citation identity/coverage. It does not import or interpret the contents of any external Act.
- [x] The legal-coverage, source-boundary, provenance, static-site and browser-acceptance checks passed after the checker/audit update in [Pages run #52951630241](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52951630241).
- **Disposition:** M1 source inventory control strengthened; clause-to-predicate dispositions and semantic/source proof remain open.


## Rule 67A(4) — costs-order scope for urgency and multiple practitioners — 31 December 2026

- [x] Corrected the Rule 67A(4) compliance predicate so that an urgency indication or multiple-practitioner fee allowance cannot exist independently of an actual costs award. The source says a *cost order* may, upon application, indicate these matters; the former predicate checked the application and practitioner conditions but omitted the costs-order prerequisite.
- [x] Added two negative Lean witnesses: an application to indicate urgent portions without an awarded costs order is insufficient; and an application for multiple-practitioner fees, with multiple eligible practitioners and a scale selected, is still insufficient absent the costs order.
- [x] Updated the positive combined Rule 67A(4) witness to include the underlying costs award. No other tariff route or Rule 67A(2) discretionary factor was converted into a mandatory condition.
- [x] The integrated Lean build and unfinished-proof guard passed for commit `82f993c38e8704ca2776ff6a2669ff2068485e62` in [run #52951783839](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52951783839).
- [x] Regenerated the exact declaration line-reference inventory: 4,086 declarations across 373 groups in eight Lean modules. Provenance, source consistency, legal coverage and browser acceptance passed in [Pages run #52951913932](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52951913932).
- **Disposition:** Rule 67A remains Partial. This closes one identified scope overreach, not the full Rule 67A source/version and cross-tariff audit. Source: supplied `Uniform-Rules-of-Court.md`, Rule 67A(4), lines 5979–6038.


## Rules 67A and 69 — integrated multiple-practitioner costs assurance — 31 December 2026

- [x] Added `Rule67A69MultiplePractitionerFeesCompliant`, joining Rule 67A(4)(b)'s costs-order indication to Rule 69's bill-level multiple-practitioner route.
- [x] Added theorems proving that a multiple-practitioner bill requires Rule 69 court authorisation and that the bill's inclusion of multiple practitioners requires the corresponding Rule 67A costs-order indication.
- [x] Added one positive and two negative regression witnesses: the valid combined order/bill route; rejection where the bill lacks court authorisation; and rejection where multiple practitioners appear in the bill but the costs order does not allow their fees.
- [x] The first integrated build exposed an invalid projection in the second bridge theorem. The proof was corrected to use the `Iff.mpr` direction directly; the corrected full Lean build and unfinished-proof guard passed on commit `cd9c15c4efebd3a725a1a76598e5580efd598b68` in [run #52952317663](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52952317663).
- [x] Added the Rule 67A clause-to-model crosswalk at `docs/RULE67A_COSTS_RECONCILIATION.md`. Regenerated exact provenance for 4,089 declarations across eight Lean modules; provenance, legal source consistency and browser acceptance passed in [run #52952472737](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52952472737). The subsequent README/register/matrix/progress documentation refresh is undergoing its own Pages checks.
- **Disposition:** Rules 67A and 69 remain Partial. The bridge closes one cross-rule consistency gap; it does not complete their full tariff, amendment/version or independent review audits.


## Rule 67A–69 cross-rule directionality correction — 31 December 2026

- [x] Re-examined the bridge against the supplied Rule 67A(4)(b) and Rule 69 text. Rule 67A permits a costs order to indicate an allowance for multiple-practitioner fees; Rule 69 imposes additional conditions when a bill actually includes more than one appearing practitioner.
- [x] Corrected `Rule67A69MultiplePractitionerFeesCompliant` from a biconditional to the source-supported implication: a multiple-practitioner bill requires the corresponding Rule 67A costs-order indication. The reverse implication was too strong because an authorised allowance need not ultimately be used in the bill.
- [x] Updated the bridge theorem to derive the costs-order indication from the bill-side multiple-practitioner fact.
- [x] Added a positive regression witness in which the costs order validly authorises multiple-practitioner fees but the eventual bill includes no multiple-practitioner claim.
- [x] Updated `docs/RULE67A_COSTS_RECONCILIATION.md` to explain the one-way dependency and the unused-allowance state.
- [ ] Integrated Lean build and unfinished-proof guard for implementation commit `cbc933b4c0c52c3abf3effb0c82e5cbe64f9f8db` are queued; inspect the result and repair any failure before treating this batch as validated.
- [ ] Regenerate exact declaration provenance and run source-consistency, legal-coverage, Pages and browser checks against the final implementation/documentation heads.
- **Disposition:** Rules 67A and 69 remain Partial. The correction narrows an over-strong cross-rule constraint; it does not complete their clause, tariff, amendment/version or independent review audits.



## Rule 67A–69 CI repair — 31 December 2026

- The first Lean run for the one-way bridge correction (#52953406238) failed because the newly added unused-allowance `example` had been appended after `end SouthAfricanUniformRules`; the models and fixture names were therefore out of scope. This was a placement/namespace defect, not a counterexample to the corrected implication.
- Moved the regression example into the existing namespace in commit `7bd8d90823fbdfed9ff03b81b89a712a5f4555e2`. Corrected full Lean build is queued as run #52953821527. No pass is claimed until it completes.


## Rules 20–22 and 26 integrated calendar tranche — 31 December 2026

- Added leap-year deadline boundary fixtures for Rules 20 and 22, Rule 21's backward 20-court-day request window and forward 10-court-day reply window, and Rule 26's five/six-court-day bar-notice threshold spanning 29 February 2028.
- Added Rule 21 positive witnesses for each permitted signature route (litigant in person, joint advocate/attorney, qualifying attorney alone) and a negative witness rejecting simultaneous joint/sole routes.
- The first Rule 21 leap-year backward-boundary expectation was reversed. The compiler exposed it; the fixture was corrected to match the existing engine convention (trial date excluded, request date included). The corrected complete build, including signature regressions, passed in run #52954577349 on `c92acac5f3346f222cef9759c0d84fb652090622`.
- The anonymous examples do not change the 4,089 named-declaration inventory. Provenance line references were regenerated in `71c66417286171a506072756562b7b63124bf130`; fresh Pages validation remains queued as #52954907395.


## Integrated pleadings and costs-deadline tranche — 31 December 2026

- Rule 22 now has typed per-allegation dispositions and conditions for extent of non-admission, necessary denial explanations, and deemed admissions. Its detailed list-level predicate is linked to the Rule 22(5) irregular-step and Rule 30 route. Core per-allegation build passed #52955648817; the consequence integration passed #52956145864; final combined build passed #52956345593.
- Rule 25 now has per-allegation joinder-of-issue treatment: every material allegation not specifically dealt with must be denied, while dealt-with allegations are not forced into the default-denial route. Positive, negative and no-joinder cases passed #52955648817.
- Rule 26 now has an explicit theorem and positive/negative witnesses for the agreed-further-period route: the agreed period must expire and delivery must remain outstanding before the notice-first bar can arise. The agreed expiry date remains a supplied fact because the Rule specifies no uniform duration. Full build passed #52956345593.
- Rule 21 cross-year tests establish that its request/reply clocks do not inherit Rule 26's pleading-only seasonal exclusion; Rule 23 tests distinguish ordinary notice/set-down periods from exception-delivery pleading periods. Both passed #52955329253.
- The provenance inventory has been regenerated to 4,105 named declarations in `af92452cfc0dd8e1c325f0aafcb1d0e4cd8e6823`; the fresh Pages/source/browser check remains queued.


## Rule 24 joinder and reconvention branch tranche — 31 December 2026

- Added a reusable compliant Rule 24 fixture and positive witnesses for all four subrule (2) modes. The constructor name now matches the source phrase `jointlyAndSeverally` rather than the narrower `severally`.
- Added negative witnesses for missing entitlement, leave, court terms, title and further-pleading title; positive witness for the Rule 18(2) proviso; and delivery-route witnesses for plaintiff agreement, court permission after refusal, and refusal without permission. This first batch passed run #52957116555.
- Follow-up negatives cover no delivery route, missing Rules 18/20 particulars, defective document heading/separate-document form, repeated party descriptions and the optional conditional counterclaim. These are committed in `b5d747bced656cbe431cfa1a84405348e548a97d`; full Lean validation is pending run #52957473175.


## Rule 24 regression closure update — 31 December 2026

The follow-up Rule 24 negatives now pass in run #52957473175: no delivery route; missing Rules 18/20 material-fact compliance; defective separate-document/heading form; repeated party descriptions; and optional conditional counterclaim. The full set also covers the four permitted joinder modes, entitlement, leave, court terms, additional title, Rule 18(2) proviso, and later delivery by agreement or court permission. Rule 24 remains Partial pending Rule 30 integration review, source/version proof and independent audit. The provenance line map has been regenerated to 4,106 declarations; Pages validation is running as #52957647472.


## Rule 23 exception and strike-out tranche — 31 December 2026

- Added reusable exception and strike-out fixtures covering both exception grounds, vagueness notice, removal opportunity, reply-received and no-reply exception deadlines, subsequent-pleading period, set-down, grounds clarity, prejudice, application, and no-pleading-over.
- Corrected the boundary dates against the South African public-holiday calendar: Human Rights Day is observed on Monday 22 March 2027; Good Friday and Family Day are excluded. The 10th day after the reply-receipt trigger is 23 March; the 15th no-reply deadline is 1 April; the 15-day set-down boundary is tested at 15/16.
- The full Rule 23 structured suite passed in runs #52958333805 and #52958628819. Month-end, leap-year and invalid-date fixtures for every Rule 23 clock remain open, as does explicit reconciliation of the Rule 6(5)(f) trigger.
- Provenance regenerated to 4,108 declarations in `7a61d275c2217d5fd88e641648830b738e6cd283`; fresh Pages/source/browser validation pending.


## Rule 23 calendar closure — 31 December 2026

The month-end, leap-year, public-holiday and invalid-date fixture batch passed in Lean run #52958999188. Rule 23 ordinary and pleading-delivery clocks now have positive/negative boundaries at 10/11 and 15/16 days across month/year boundaries and leap day; invalid Gregorian inputs are rejected. The explicit Rule 6(5)(f) trigger reconciliation and source/version proof remain outstanding. Provenance was regenerated to 4,108 declarations in `91d69ec949cbea837d2a300b905934de20f961b2`; fresh Pages validation pending.


## Rule 25 response and closure tranche — 31 December 2026

- Added a full replication-sequence fixture and executable positive/negative witnesses for necessary replication, plea to reconvention, Rule 22 compliance, 15-day initial response, 10-day replication-in-reconvention, 10-day further pleading and customary designation.
- Added bare-joinder witnesses proving that no replication/further pleading is required and that the Rule 29(b) closure condition is required; the negative case rejects closure when that condition is absent.
- Paired the existing aggregate joinder-of-issue predicate with the per-allegation treatment model and tested dealt-with versus undealt-with allegations.
- Added month-end, leap-year and invalid-date deadline cases; cross-year Rule 26 seasonal-pause cases were already present. Full build passed #52959381276. Provenance now records 4,110 declarations in `015ef6b093c1d0d1b8f5734fb8212024353c4df6`; Pages check pending.


## Rule 26–29 integrated implementation batch — 31 December 2026

The batch expands Rule 26 notice-bar and Rule 29 trial-notice boundary coverage, adds positive Rule 27 ordinary/late extension, expiry-consequence recall, condonation and rule-nisi revival witnesses, and introduces a reusable Rule 28 amendment fixture with positive and negative checks across notice, objection, leave, court authorisation, page delivery, consequential adjustment, cross-references, costs and general leave. Rule 25–26 cross-rule proof repair passed in Lean run #52980511364 for `9e23611fb60e45c963db15d88d870604373496f8`. The larger Rule 27–29 batch is in commits `351e81e5ce28dccb89f55ed8f0c255bd92e79820` and `3083a13fdcf025b4fd00cc03af5397de8d1e358f`; integrated validation is pending. The Rule 28 seasonal-exclusion interpretation and source/version proof remain open; no Rule status is promoted.


## Rule 26–29 validation checkpoint — 31 December 2026

- Rule 25–26 cross-rule bridge proof repair passed run #52980511364.
- Rule 27–29 implementation batch passed run #52981372798. A first attempted Rule 28 negative consequential-adjustment fixture was corrected: the negative date must fall after the 15-court-day period measured from the actual amendment-effected date, not before that date. The corrected March 25 fixture is validated.
- Provenance is reconciled to 4,128 named declarations across eight modules in `29145b69fa2609e8eb70b3337f4db4ce7cf1d0ec`; fresh Pages/source/browser validation pending.
- Rule 28 seasonal-exclusion scope, source/version proof, and remaining negative/combined objection cases remain open. No Rule is promoted to Complete.


## Rules 30–32 integrated regression batch — 31 December 2026

Added executable witnesses across Rule 30 application admissibility and the no-knowing-step gate, Rule 30(4)'s restricted further-step exception, Rule 30A's three independent default sources, ten-day cure period, unremedied-default requirement and court-remedy alternatives, Rule 31 confession/default/registrar/rescission routes, and Rule 32 summary-judgment eligibility, affidavit, liquid-document and defence routes. The implementation is committed in `39fd36ef856a82172309012572a848cefcfc8a08`; Lean validation is pending. The provenance inventory remains 4,128 named declarations because the batch adds anonymous examples only.


## Rules 30–32 validation — 31 December 2026

The Rules 30/30A, 31 and 32 regression batch passed full Lean build and unfinished-proof/axiom guard in run #52982614936. The Rule 30 challenge fixture now uses 13 May 2026 as the final day of the represented application window; 14 May is correctly outside the 15-court-day limit. The batch adds no named declarations. The provenance line map was refreshed in `c9b4db491ee4579677904b00b21c19edf477d77d`; fresh Pages/source/browser validation pending.


## Rule 31–32 cross-model validation — 31 December 2026

The follow-up Rule 31–32 cross-model assurance suite passed run #52983175196 for `1dbf34147d72749f586d0e90977de7bd3bb7710a`. It closes the gap between the first predicate-level tests and integrated Form 2B/Form 2C rescission, registrar decision, liquid-document classification, evidence restrictions, partial defence and costs consequences. Rules 31–32 remain Partial pending the audit's remaining source, calendar and clause-closure items.


## Rule 33–34A validation and signature correction — 31 December 2026

The initial Rule 33/34A positive/negative batch passed Lean run #52983373067. Review identified a mixed-representation weakness in Rule 33(2)(a): the old disjunction between representative signatures and personal-party signatures could accept one missing category. The model now represents the two per-party obligations independently and requires both, with separate negative witnesses. The correction is committed in `413c7b2c6495a1b761e0ceaf1d2394db30fdadca` and `2472bf93edbfa72cab0b1a2b115d9965d2cf3a76`; integrated validation pending.


## Rule 33 signature correction validation — 31 December 2026

The mixed-representation signature correction passed Lean run #52983788596. The intermediate failed commit was due to two stale fixture field names, not a semantic/proof failure; both were migrated before the successful build. The Rule 33 special-case predicate now separately requires signatures for represented parties and personally represented parties. Rule 33/34A remain Partial.


## Rule 37A, Rule 40 and Rule 41A integrated regression batch — 31 December 2026

- Added Rule 37A(12)(h)/(16) positive and negative witnesses distinguishing general adverse-cost exposure for non-compliance from de bonis propriis costs, which require conduct unreasonably frustrating case-management objectives.
- Added Rule 40(1)–(2) eligibility, continuation-notice/formal-objection, and strict R640,000 financial-property boundary witnesses. The financial route separately requires a full affidavit, inability to provide the threshold from earnings within a reasonable time, gratuitous practitioner statements, the advocate's certificate, and registrar fee/process treatment.
- Added Rule 41A(2) ordinary Form 27 notice and urgent dispensation routes, with negative witnesses for omitted service/Form 27 and non-urgent dispensation.
- Implementation commits: `8c888634e8c38d84f0ed9f2ff4884edfc3a85533` and corrective fixture commit `7adc7b5f9fcc4f118057665d9075067293eac17c`. Full Lean build pending. No Rule status is promoted.

## Pages/provenance recovery — 31 December 2026

The Pages run #52994100637 failed at declaration provenance because the live source contained two Rule 37A definitions absent from the then-current inventory. Both definitions are now present in the 4,132-entry provenance file. The subsequent full Pages/source/browser run #52994423227 passed, including the provenance check. This is the current validated publication check; the newest Rule 37A/40/41A anonymous examples do not change declaration counts.


## Rule 40 and Rule 41A batch validation correction — 31 December 2026

The first Rule 37A/40/41A batch passed full Lean build and unfinished-proof guard in run #52996576855. The additional Rule 41A lifecycle witnesses initially failed because they were inserted before the later Rule41AMediationProcess2025 declarations; this was a declaration-order placement error, not a defect in the encoded predicates. The suite was moved after its declarations in `f0dca110101d9e6d2585a4f2cd0a8e4797760d43`. The Rule41A test batch covers mediation referral, leave after commencement, multiple-party/issue routes, confidentiality and settlement/fees. Lean validation #52997129987 and Pages/provenance/browser validation #52997176751 both passed. Provenance is regenerated to 4,132 declarations with exact line references in `4f4442d2ee99ac05e1dab37a11ffcc93823ab90f`.


## Rule 40(6)–(7) opponent challenge and costs distribution — 31 December 2026

Added positive and negative witnesses for the opponent's on-notice challenge, the court's consideration and well-foundedness gate, sheriff service/execution charge priority, practitioner fee payment where funds suffice, and pro-rata distribution where funds are insufficient. A negative witness rejects distribution that omits the sheriff-first priority; another rejects failure to apply pro-rata treatment when funds are insufficient. Implementation commit `6dd40d6c59617acdefc4961135afe51e953e51ef`; full Lean build passed in run #52997508127. Provenance line map regenerated to 4,132 declarations in `47cf5af1fc0f1b33027e21ba8d09a3299969ead3`; fresh Pages check pending.


## Rule 40(6)–(7) validation — 31 December 2026

The opponent challenge and costs-distribution regression suite passed the full Lean build and unfinished-proof guard in run #52997508127. A provenance check initially failed because the new anonymous examples shifted 378 downstream source-line references; the 4,132-entry provenance map was regenerated in `47cf5af1fc0f1b33027e21ba8d09a3299969ead3`. Fresh Pages/source/browser validation is pending.


## Rule 37B calendar closure follow-up — 31 December 2026

Added 24-month deadline examples for a month-end summons date, a leap-day summons date (with month-end clamping at expiry), and invalid Gregorian trigger dates. Invalid dates are rejected for both the 24-month set-down expiry and the registrar notice expiry. The 30-court-day notice fixture remains in place. Implementation commit `7ea3917d9e923e5556b5a48892c54c4ba2fbfe8b` passed full Lean build and unfinished-proof guard in run #52997975217. Pages/provenance/source/browser validation passed in run #52998015029 for the regenerated 4,132-entry map; the subsequent public-site module-count correction is undergoing Pages checks in run #52998187432. Provenance was regenerated to 4,132 declarations with exact line references in `a49c633e9ba07c5b868e11b2a8ac82fc0059683e`.


## Public site inventory correction — 31 December 2026

Corrected the public landing-page statistic from seven to eight Lean modules, matching the actual eight-module formalisation build and provenance inventory. Change `d6725fc5e5a96ca692eeec65a2a6a8ab827a0614`; Pages acceptance and deployment checks are in progress.


## Rule 41 withdrawal, abandonment and settlement batch — 31 December 2026

Added positive/negative witnesses for withdrawal before set-down without consent, withdrawal after set-down with leave, rejection of post-set-down withdrawal without consent or leave, the costs-consent effect and taxation consequence, abandonment with the required notice and mutatis mutandis costs route, immediate registrar notification duty, and judgment on an unperformed written/signed settlement after at least five days' notice. Implementation commit `4fd5f6466230b858663ae5b582ea985b19f7b742` passed full Lean build and unfinished-proof guard in run #52998485477. Pages/provenance/source/browser validation passed in run #52998545029 for the 4,132-entry inventory. The current documentation checkpoint is committed in `34531b44bd723de2df92a7ef7efed768f0498dd7`; fresh Pages check is queued. Provenance refreshed to 4,132 declarations in `07e481abb34064a48f3a541f424d468de663fc5c`.


## Rule 41 validation — 31 December 2026

The Rule 41(1)–(4) withdrawal, abandonment, registrar notification and settlement-enforcement regression batch passed full Lean build and unfinished-proof guard in run #52998485477. The refreshed 4,132-entry provenance map passed Pages/provenance/source/browser validation in run #52998545029. Rule 41 remains Partial: postponement/discontinuance edge cases, full amendment chain, deeper date-boundary and cross-rule tests, and independent legal review remain outstanding.


## Rule 41A–Rule 41 settlement enforcement bridge — 31 December 2026

Added a scoped cross-rule predicate for Rule 41A(8)(e) and Rule 41(4). When a mediation settlement is reached, the Rule 41A model must record that Rule 41 applies mutatis mutandis and the Rule 41 settlement state must identify the settlement. Where a party actually applies for judgment on an unperformed mediation settlement, the Rule 41(4) written/signed settlement, non-withdrawal, non-performance, five-day notice and court-discretion premises are enforced. The bridge does not require every mediation settlement to generate an enforcement application. Positive and negative examples plus a theorem extracting the five-day notice condition are included. Implementation commit `629510bdd87ceddcbefce32166b011d8a0812985` passed full Lean build and unfinished-proof/axiom guard in run #52999932639. Pages/provenance/source/browser validation passed in run #53000003941. The new bridge and theorem increase the inventory to 4,134 declarations. The new named declaration requires provenance inventory regeneration.


## Rule 41A–Rule 41 bridge proof correction — 31 December 2026

The first bridge build exposed a Lean proof-shape issue: the Rule 41(4) application predicate is itself an implication, so the theorem had to apply the application premise a second time before projecting the five-day notice conjunct. The correction is committed in `deada1af0f27f9bf8fa119ca0d91b043b9dae657`; full Lean validation is pending. The 4,134-entry provenance inventory already includes both the bridge definition and theorem; the correction does not change declaration count or line positions.


## Rule 41A–Rule 41 settlement enforcement bridge validation — 31 December 2026

The cross-rule bridge and theorem passed full Lean build and unfinished-proof/axiom guard in run #52999413845. The theorem extracts Rule 41(4)'s five-day notice requirement only when a party actually applies for judgment on an unperformed mediation settlement; the bridge does not force an enforcement application for every mediation settlement. The implementation adds one definition and one theorem, bringing the named declaration inventory to 4,134. Provenance includes both declarations and their exact source lines; the first Pages attempt exposed a machine-readable count formatting issue (comma-separated `4,134` was not parsed), now corrected to `4134`. Fresh Pages/source/browser validation is running in #52999699667.


## Rule 41A mediator-definition and notice-route coverage — 31 December 2026

Added positive/negative witnesses for the Rule 41A(1) definition: voluntary agreement-based mediation, impartiality and independence of the mediator, and facilitation/assistance functions. Added ordinary Form 27 notice and urgent dispensation witnesses, including a negative case proving urgency does not waive the without-prejudice/non-filing status, plus a negative responding-party notice deadline case. Implementation commit `30da39c6e3e207df813660a06528638461d975de`; Lean validation pending. Provenance line references regenerated to 4,134 declarations in `3ff9ff6fc60020ba9d6b7e71cbdf7a6f7bd73398`.


## Rule 41A deadline boundary tranche — 31 December 2026

Added six date regressions for the 30-court-day mediation completion period and 5-court-day joint-minute/extension-notice periods: cross-year public-holiday counting, Christmas/New Year transition, leap-day start, month-end start and invalid Gregorian dates. Implementation commit `c667b89d13fd90b4ab9c4f040b68b5d1ac6674e7` passed full Lean build and unfinished-proof/axiom guard in run #53000520444. The first fixture's 14 January expected date was corrected to 15 January because 16 December is a South African public holiday; the corrected result is validated. Exact 4,134-entry provenance lines refreshed in `03818eb5411c2fc1f2359a105970155cba12f8e3`.


## Rule 41A cross-year court-day correction — 31 December 2026

Calendar review identified that 16 December (Day of Reconciliation) must be excluded from the 30-court-day cross-year fixture. The 30th court day from 1 December 2026 is therefore 15 January 2027, not 14 January. The expected date has been corrected in `c667b89d13fd90b4ab9c4f040b68b5d1ac6674e7`; the integrated Lean run for the prior date fixture is superseded, and validation of the corrected calendar suite is pending. No source text was changed.


## Rule 41A calendar batch validation — 31 December 2026

The Rule 41A deadline-boundary suite passed in Lean run #53000520444. The initial cross-year expected date (14 January 2027) was one court day early because 16 December (Day of Reconciliation) was not excluded in the hand calculation. It was corrected to 15 January 2027 in commit `c667b89d13fd90b4ab9c4f040b68b5d1ac6674e7`; the full suite now passes. The other cases validate the 5-court-day period across Christmas/New Year, a leap-day start, a month-end start, and invalid Gregorian dates. Provenance remains 4,134 declarations, with refreshed line references in `03818eb5411c2fc1f2359a105970155cba12f8e3`; Pages/source/browser validation passed in #53000308068.


## Rule 41A judicial-direction authority typing — 31 December 2026

Added a typed authority domain for Rule 41A(3)(b): Judge, Rule 37A Case Management Judge, or the court. A direction is permitted only before judgment. Positive witnesses exercise all three authorised actors; a negative witness rejects a post-judgment direction. This closes the prior ambiguity in the generic `judgeOrCaseManagementJudgeDirectsConsideration` flag without importing external Rule 37A content. Implementation commit `d957c7277f9c6f0ff713a2553fcb7f2e01e44cb4` passed full Lean build and unfinished-proof/axiom guard in run #53000989164. Pages/provenance/source/browser validation passed in run #53001041079. Provenance now records 4,138 declarations in `f8366826a93f3eace267a4f4691ddaf2a68bfa66`.


## Rule 41A judicial-direction authority validation — 31 December 2026

The typed authority model for Judge, Rule 37A Case Management Judge and court, with a pre-judgment gate, passed full Lean build and unfinished-proof/axiom guard in run #53000989164. Pages/provenance/source/browser checks passed in run #53001041079. The declaration inventory is 4,138 across eight modules.


## Rule 41(4) five-court-day notice timeline — 31 December 2026

Added a typed Rule 41(4) notice timeline using the shared Rule 1 court-day deadline engine. The date fixtures cover a Christmas/public-holiday and year-boundary transition, an insufficient notice period, failure to serve all interested parties, and an invalid Gregorian date. The first Lean run (#1427, commit `f474c3b`) exposed a decidability defect: the service-to-all-parties field was represented as an arbitrary proposition, preventing executable evaluation of the regression fixtures. Corrected the field to a Boolean fact and made the compliance predicate test it explicitly; the correction is commit `f57af750351f84582ef0d7eb93b98d669150bbb5`. The corrected integrated Lean run #1428 is pending; do not treat the timeline as validated until it passes. No legal source or declaration count was changed. Rule 41 remains Partial; postponement/discontinuance, full amendment chain, remaining cross-rule and independent-review work remain open.


## Rules 41 and 43 — court-day timeline integration batch — 31 December 2026

- Added a Rule 41(4) typed settlement-notice timeline using the canonical Rule 1 five-court-day specification. The first CI attempt exposed a Prop-valued service flag; changing it to Bool alone did not make the compound predicate executable, so the compliance function and fixtures were changed to Bool-valued checks. The correction is in the later Rule 41/43 batch below; earlier failures #1427 and #1428 are retained as failure history, not success evidence.
- Added Rule 43(3)(a) and Rule 43(4) timeline structures that connect the respondent's 10-court-day reply period and the 10-court-day hearing-notice period to actual dates. Hearing notice is required for the applicant in all cases and for the respondent unless the respondent is in default. The new timeline predicates reuse the existing canonical Rule 43 deadline specifications and backward/forward date resolvers rather than defining duplicate clocks.
- Added positive/negative fixtures for the exact 10-court-day reply threshold, a one-day-short reply, the 10-court-day hearing threshold, a one-day-short hearing notice, the respondent-in-default exception, and the continuing applicant-notice requirement.
- Code commits: Rule 41/43 timeline integration `14de636b23e90b1448fb69ec2ddb89778de473c1`; Bool-valued executable predicates `f9477922758da35ae9a9e6922124a1ec9c680402`; canonical Rule 43 deadline reuse `c7b6fcf7a6d66465e5f05d114372ebef3b7d4de7`. The integrated Lean build passed in [run #1432](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53002389530). Pages/provenance/source/browser validation passed in [run #2666](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53002451251). The intermediate failed attempts remain recorded as failure history.
- **Disposition:** Rules 41 and 43 remain Partial. Existing semantic/source gaps, amendment history, all remaining exceptions/remedies, and independent review remain open. No source outside the admitted repository corpus was used.


## Rules 41 and 43 — CI correction and provenance reconciliation — 31 December 2026

- Lean runs #1427–#1431 exposed three distinct defects in the new timeline batch: Prop-valued compliance predicates were not executable by native_decide; the first Rule 43 patch redeclared the existing canonical reply-deadline specification; and one short-hearing-notice negative fixture accidentally negated an equality-to-false proposition rather than asserting the Bool result was false.
- Corrected both timeline compliance functions to return Bool and changed fixtures to assert = true / = false; removed the duplicate Rule 43 deadline specification and reused the existing rule43RespondentReplyDeadlineSpecification and rule43HearingNoticeLeadTimeSpecification; corrected the short-notice assertion. These are committed in f947792, c7b6fcf and 3e1317d respectively.
- The additional four named Rule 43 timeline declarations and shifted RuleSpecificModels line references required a provenance regeneration. docs/LEAN_MODEL_PROVENANCE.md now matches all 4,146 declarations across eight modules, including exact line positions; commit e373a8123ee3a9cb3e93d55d45a1c9c7f29c5e23. Earlier Pages checks failed on stale Rule43 line positions; the corrected provenance check is running in #2666.
- Integrated Lean run #1432 passed in [run #53002389530](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53002389530). Pages/provenance/source/browser validation passed in [run #53002451251](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53002451251). The Bool-predicate, duplicate-specification, malformed-negative-fixture and stale-line-map failures were corrected. Rules 41 and 43 remain Partial because the broader semantic/source and independent-review gates remain open.


## Rule 49(1)(c) — optional reasons request and court-day deadline — 31 December 2026

Review of the existing predicate against the supplied Rule text found an over-strong condition: it required a party to apply for reasons whenever the court declared that reasons would be furnished on application. Rule 49(1)(c) regulates the deadline if an application is made; it does not compel a party to request reasons. Corrected the predicate so the ten-day requirement is conditional on an actual request, and revised the theorem to state that conditional requirement. Added a typed date timeline using Rule 1 court days, with fixtures for no request, the tenth court day, the eleventh court day without condonation, and the late-request Rule 27(3) condonation route. The source is Rule 49(1)(c) in Uniform-Rules-of-Court.md; no external authority was used. Code commit: 4cf3f6a3e9855ddeb88336304df5f67d487e1b67. Integrated Lean validation is pending; the Rule49/RuleSpecificModels provenance line map must be regenerated before Pages validation. Rule 49 remains Partial.


## Rule 49(1)(c) — declaration-order correction — 31 December 2026

The first build of the new date-level reasons-request model failed because it was inserted before the shared Rule 1 court-day specification and Gregorian date comparison helpers. Moved the model and its fixtures after those shared helpers; no duplicated deadline engine or local date-comparison implementation was introduced. The correction is commit aa1d88698a71e2971af92878fd2f6bc9d3d11a45. Regenerated the full declaration provenance line map and count after the move: 4,151 declarations, with RuleSpecificModels at 2,504; commit 3b1f33dac37f7d39b08c2fa3020701b070433103. The corrected Lean build #1434 and Pages provenance/source/browser check #2675 are pending. The earlier #1433 failure is retained as failure history.


## Rule 49 reasons-request fixture syntax repair — 31 December 2026

The first post-ordering build (#1435) exposed four parser errors in nested Rule 27 condonation fixture records: multiple nested field assignments were not separated explicitly. Rewrote the nested record literals with explicit field separators; no predicate or legal premise changed. Repair commit: 8dd56efdcef751724e61a0dc65973b29b96bb7ee. Regenerated the exact provenance line map at 4,151 declarations in commit 9223bf6ee9c300a32a772316ae45281d6e034d01. Corrected Lean run #1436 passed in [run #53003688753](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53003688753); Pages/provenance/source/browser validation passed in [run #53004031693](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53004177893), after the milestone-status and progress documentation updates. The earlier failures remain recorded as failure history.


## Milestone status reconciliation — 31 December 2026

Reconciled the tracking table in docs/COMPLETION_MILESTONE_PLAN.md with the evidence already present in the repository. M5 (forms), M6 (amendments), M7 (Division/seat material) and M8 (ontology/integrated assurance) are now Partial rather than Not started: substantive inventories, transcriptions, source mappings and formalisation work exist, but their exit gates remain open. M0–M4 remain In progress; M9 has not been frozen; A1–A8 remain blocked behind the M9 candidate. This is a status correction, not a promotion of any milestone to Complete.


## M5 — 38-form schema/evidence matrix — 31 December 2026

- Added \`docs/FORM_SCHEMA_COMPLETION_MATRIX.md\`, a per-identifier ledger for all 38 active forms (29 First Schedule; 9 Second Schedule).
- The matrix distinguishes field-slot inventory from full schema validation. All 38 identifiers have typed field-slot catalogues; conditional/data-type/allowed-value/cross-field validation is selective, not complete.
- Recorded existing validation coverage precisely: Forms 2A, 8, 12, 13, 16A, 17, 20A, 21, 26 and 27; dedicated field-level models for Forms 16B and 25; slot-count/uniqueness theorems for Forms 1 and 3.
- Recorded source-proof status without overstating it: 21 active forms have full field-by-field visual comparison recorded; 17 remain open (Forms 8, 11 and 12 due to unrenderable Gazette p. 75, plus 14 forms from other instruments). Form 16B has targeted comparison and a Rule 54(8)(d)(iv)–(v) discrepancy.
- Updated \`forms/FORM_SOURCE_AUDIT.md\`, \`docs/FORM_RULE_TRACEABILITY.md\` and \`docs/COMPLETION_MILESTONE_PLAN.md\` to point to the matrix. M5 remains Partial.
- Next M5 batch: summons/notices (Forms 2, 2(A), 2B, 2C, 9, 10 and 17), then discovery/subpoena forms, execution/writ forms, and Second Schedule forms. The source-boundary restriction remains in force.


## M5 — summons forms batch: Forms 9 and 10 — 31 December 2026

- Added executable document-completion predicates for Forms 9 and 10 in \`lean/ScheduleFormCatalogue.lean\`.
- Form 9 checks party particulars, concise cause of action, a populated but variable notice-to-defend period, registrar address, the printed Rule 19(3) exclusion of PO-box/\`poste restante\` service addresses, default warning, and sheriff service/return instructions.
- Form 10 checks party particulars, relief/grounds and annexed particulars, the populated variable notice-to-defend period, the printed 20-day subsequent pleading period, address exclusion, both default-warning routes, and sheriff service/return instructions.
- Added nine positive/negative regression theorems, including blank periods, invalid service addresses, missing particulars and incorrect 20-day period. The notice-to-defend period remains variable rather than being guessed.
- Updated the per-form schema matrix, Lean provenance inventory and CI theorem-presence guard. These predicates validate document completion only; they do not certify the whole Rules 17–20 workflow.
- Next M5 tranche: finish Forms 2, 2(A), 2B, 2C and 17, then discovery/subpoena and execution/writ families.


## M5 — rescission and summons form batch — 31 December 2026

- Forms 2B and 2C now have document-completion predicates: Form 2B enforces the printed respondent-consent and service-proof requirements and limits its costs request to an opposed application; Form 2C distinguishes applicant capacity, requires affected-person reasons on that route, checks the judgment and payment annexures, reasons for absent consent, the mutually exclusive costs alternatives, and affidavit commissioning.
- Forms 9 and 10 now have document-completion predicates. Form 9 keeps the notice-to-defend period variable but requires it to be populated; Form 10 also enforces the printed 20-day subsequent pleading period. Both check the printed service-address exclusion, default warning(s), and sheriff return instructions.
- The predicates are document-completion checks, not statutory eligibility determinations or a complete model of the surrounding procedural Rules. Statutory text remains opaque where not included in the permitted source corpus.
- The full Lean build and unfinished-proof/axiom guard passed for the Form 2B/2C code commit in [run #1437](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53009556549). The Form 9/10 code commit passed in [run #1438](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53009983533). Pages provenance checks exposed stale declaration totals; the inventory and module total were corrected to 4,185 / 229 and a fresh Pages run is pending.
- Next: Forms 2 and 2(A), then discovery/subpoena forms. Full image proof and complete type/requiredness schemas remain open.


## M5 — notice-of-motion forms batch: Forms 2 and 2(A) — 31 December 2026

- Added document-completion predicates for current Forms 2 and 2(A) from GN R.3/2016.
- Form 2 checks division/applicant, hearing date, at least one order term, supporting affidavit and attorney/date details.
- Form 2(A) checks the applicant/respondent, relief and supporting affidavit or required petition, both Rule 6(5)(b) address requirements, opposition deadline, the printed 15-day answering-affidavit period, unopposed hearing details and respondent/registrar service particulars.
- The model names Form 2(A) distinctly from Form 2A (the Rule 46A application). Added eight positive/negative regression theorems, provenance entries and CI theorem-presence guards.
- Next tranche: discovery/subpoena forms. Complete schemas and page-image proof remain outstanding.


## M5 — discovery forms batch: Forms 11–15 — 31 December 2026

- Added document-completion predicates for Forms 11–15 from the GN R.3397/2023 transcriptions.
- Form 11 distinguishes objections and former-document disclosures; it requires a reason/verification only when an objection exists and date/disposition details only when former documents exist, while still requiring the Second Schedule to be accounted for.
- Form 12 checks the printed 15-day response period, document categories, present/former possession and current-custodian instructions, and the compelling-order/costs warning.
- Form 13 checks the printed five-day production period, affidavit reference, document description, inspection instruction and attorney/address details.
- Form 14 enforces the two printed alternatives as mutually exclusive: inspection offer with place/hours/days, or objection with grounds.
- Form 15 checks the pleading/affidavit reference, document description, issuing party and attorney/addressee details.
- Added 22 positive/negative theorems, provenance entries and CI theorem-presence guards. Full Lean and Pages validation are pending.
- Next batch: subpoena and execution/writ forms; full source-image proof and full type/conditional schemas remain open.


## M5 — subpoena and execution-form batch: Forms 16 and 18–20 — 31 December 2026

- Added document-completion predicates for civil Form 16, movable execution Form 18, Rule 45(5) security bond Form 19, and immovable attachment Form 20.
- Form 16 checks witness identity, appearance details, production/privilege instructions and the printed non-attendance warning.
- Form 18 checks the debtor and sheriff district, judgment amount/interest/costs, attachment and public-auction direction, and payment/return instructions.
- Form 19 models the debtor/surety undertaking and conditionally requires assignment/witness details only when assignment occurs.
- Form 20 checks the prior movable-writ return, judgment/costs, immovable property description, sheriff district and Rule 45 proceeds direction.
- Added 13 positive/negative theorems, provenance records and CI theorem-presence guards. Full Lean and Pages validation are pending.
- Next: Forms 20A/21/21A and remaining writ/Second Schedule forms. Full schemas and source-image proof remain open.


## M5 — immovable-execution notice batch: Forms 20A and 21A — 31 December 2026

- Added Form 20A completion checks for execution parties, sheriff, attached inventory, warrant/attachment statement, amount/costs, the printed 25-day further-conditions notice and sheriff execution.
- Added Form 21A completion checks for the sheriff/purchaser and execution parties, property/sale date, cancellation and further-sale relief, attached sheriff report, and registrar/purchaser service details.
- Added seven positive/negative theorems, provenance records and CI theorem-presence guards. Full Lean and Pages validation are pending.
- The next form tranche is the current Form 21 sale conditions and remaining Second Schedule writ/certificate forms.


## M5 — current Form 21 sale conditions — 31 December 2026

- Added a version-specific Form 21 predicate tied to GN R.5560/2024 (effective 27 December 2024), not the superseded 2023 text.
- Encoded the current cash/EFT 10% deposit, R1,000 minimum bid, representative-principal disclosure, approved financial-institution guarantee with a completed positive period, and the 10-day conveyancer-request payment period for municipal/levy/transfer amounts.
- The guarantee period remains a user-completed blank. The positive test uses one day only as a witness, not as a prescribed legal period.
- Added eight positive/negative theorems, provenance entries and CI theorem-presence guards. Remaining Form 21 conditions still need separate validation; this is not full form completion.


## M5 — Second Schedule writs, bonds and certificates — 31 December 2026

- Added document-completion predicates for Second Schedule Forms A, B, C, E, F, H, I and J.
- Form A covers provisional-sentence movable execution; Form B the specially executable immovable writ; Form C the *de restituendo* bond and two-month appearance condition; Form E ejectment; Form F contempt commitment; Form H attachment *ad fundandam jurisdictionem*; Form I registrar authentication with conditional Commissioner-for-Oaths wording; and Form J the certificate of service of foreign process.
- Added 18 positive/negative theorems and corresponding provenance and CI guards. Second Schedule Form D remains field-inventory only.
- The models check the printed documents; they do not decide jurisdictional predicates, contempt validity, foreign-service validity or the merits of provisional sentence.
- Full Lean and Pages validation are pending.


## Validation checkpoint — cumulative form batches — 31 December 2026

- The cumulative form-model code through the Second Schedule batch is validated by [Lean run #1447](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53012213181): full build and unfinished-proof/axiom guard passed at commit \`c1a237e7e40df598bc1a8a01ac2abe1acb2dfe9b\`.
- The declaration provenance, source consistency, public-guide and browser checks passed in [Pages run #2729](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53012409393).
- The provenance inventory now records 4,327 declarations across eight Lean modules; \`lean/ScheduleFormCatalogue.lean\` contains 371 declarations.
- Documentation and the per-form matrix have been refreshed. M5 remains Partial: field-slot presence is not full schema completion; 21 active forms have full field-by-field visual comparison recorded; 17 remain open (Forms 8, 11, 12 and 14 forms from other instruments). Form 16B's targeted Rule 54 discrepancy remains open.


## M5 — civil process forms batch: Forms 1, 3, 7 and 8 — 31 December 2026

- Added Form 1 edictal-citation completion checks while retaining the publication-response period as a variable input.
- Added Form 3 provisional-sentence summons checks for the claim/instrument, immediate payment demand, hearing and affidavit/defence instructions, signature/agent-authority challenge, restitution-security notice and sheriff return.
- Added Form 7 third-party notice checks for annexed grounds, variable notice period, valid service-address type and the printed 20-day plea period.
- Added Form 8 alleged-partner notice checks for the partnership period, 10-day notice, filing/service, address type and consequence warning.
- Added 14 positive/negative theorems, provenance entries and CI theorem-presence guards. Full Lean and Pages validation are pending.


## Validation checkpoint — expanded Schedule coverage — 31 December 2026

- The expanded First and Second Schedule document-completion code passed the full Lean build and unfinished-proof/axiom guard in [run #1448](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53012882050), commit \`c0da158fffdefb4369e15524d6c7efe5652eec31\`.
- The updated provenance, source consistency, public-guide and browser checks passed in [Pages run #2750](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53014172567).
- The declaration inventory now records 4,353 declarations across eight Lean modules, including 397 declarations in \`ScheduleFormCatalogue.lean\`.
- The matrix now records selected document-completion predicates across the First Schedule and eight Second Schedule forms; Forms 16B and 25 have dedicated field-level models. Second Schedule Form D now has a document-completion predicate, but its historical currency remains unverified. Several other forms still have only limited selected constraints, and none of these increments constitutes a complete schema.


## M5 — Second Schedule Form D — 31 December 2026

- Added a document-completion predicate for the certificate of ownership and encumbrances in sale in execution.
- It checks the sale/case, Registrar of Deeds/province, registered owner and farm, district/extent, deed number/date, encumbrances-or-none statement, Group Areas status, search fee and registrar date/signature.
- Added four positive/negative theorems, provenance and CI theorem-presence guard.
- The source is a historical form transcription cross-checked against the Department-hosted original Rules PDF. This predicate does not establish present-day currency or replace a current deeds-office search.


## M5 — Form 21 full-clause reconciliation — 31 December 2026

- Reconciled the complete 2024 Form 21 transcription (conditions 1–14, heading, sale certificate and purchaser undertaking) against the existing `Form21CurrentSaleConditions2024` predicate.
- Recorded each clause's existing executable coverage and unimplemented schema/workflow obligations in [FORM_SCHEMA_COMPLETION_MATRIX.md](docs/FORM_SCHEMA_COMPLETION_MATRIX.md).
- The reconciliation confirms that the existing predicate is selective: in particular it does not yet model the sheriff's bid discretion and re-auction routes, purchaser-default/judicial remedies, possession/occupation, transfer alternatives, insurance, title qualifications or conveyancer replacement.
- No Lean declarations were added in this documentation batch; no new Lean validation is claimed. The latest existing integrated Lean evidence remains run #1449 and the latest existing Pages evidence remains run #2750, both preceding this batch.
- M5 remains **Partial**. Current Form 21 now has full field-by-field visual comparison recorded against GN R.5560/2024, GG 51627, pp. 24–26. Its schema remains selective; clauses 4–5 and 8, then 9–14, remain implementation targets. Preserve the distinction between permissive powers and mandatory duties.


## CI and source-ledger integrity refinements — 31 December 2026

- Extended \`scripts/check-legal-coverage.py\` to compare \`docs/FORM_SCHEMA_COMPLETION_MATRIX.md\` against the exact 38 active Schedule identifiers, reject duplicate/missing rows, and enforce the 29 First Schedule / 9 Second Schedule split. This passed in [Pages run #2755](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53015328714).
- Reconciled the amendment chronology's status wording: the ten older source-gap instruments are mapped at Rule level; five still lack primary Gazette verification; the chronology is no longer described as having ten unmapped instruments. The impact map distinguishes the five unresolved primary-source gaps from Gazette-checked older tariff instruments.
- Added the Form D document-completion predicate and retained its historical-currency qualification. The Form D source note remains explicit: the predicate does not establish that this old form is suitable for current use.
- The eight-module Lean build remains green at [run #1449](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53013685446). Pages/provenance/site checks for the amendment-map reconciliation passed in [run #2758](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53015428978); later documentation-only updates are running separately.


## M5 — Form 21 source-proof status reconciliation — 31 December 2026

- Resolved a documentation inconsistency: the amendment impact map records GN R.5560/2024 Gazette pp. 24–25 as visually image-checked, while the Form 21 source-audit checklist still marked all image inspection as outstanding.
- The source audit and working transcription now distinguish page-level visual inspection from independent line-by-line field/clause/signature/acknowledgement proof. The latter remains open; no facsimile or full proofreading claim is made.
- The schema matrix and M5 milestone plan use the same distinction. Form 21 remains Partial for schema coverage and source transcription proof.
- Documentation-only changes; no Lean declarations changed. The pages checks for the earlier Form 21 clause-map and matrix changes passed in #2754, #2757 and #2759. Validation of the latest source-proof reconciliation commits is pending in #2762–#2765.


## M6 — amendment-impact status reconciliation — 31 December 2026

- Audited the instrument rows against the existing primary-source findings already recorded in the amendment map's source notes.
- Corrected GN R.1546/1978: the row now records the verified Rule 70(1) substitution of “100” for “50” from Gazette 6120, 28 July 1978, p. 14, rather than leaving it labelled as AfricanLII-only.
- Corrected GN R.2164/1987: the row now records Gazette 10958, 2 October 1987, p. 34, clause 42 (Rule 70(10), 35% uplift excluding Section I) and clause 43(2) commencement on 2 November 1987, rather than the stale generic source-annotation label.
- The five older tariff source gaps remain GN R.639/1975, R.2527/1980, R.500/1982, R.1077/1983 and R.2094/1985. The separate GN R.773/R.775 1982 page-image/transcription gap and GN R.3553/1969 original-Gazette gap remain explicit; no gap has been closed by a later recital.
- Documentation-only correction; no Lean code changed. Pages validation is pending for the latest source-row commit and subsequent progress updates.


## Primary-source image audit checkpoint — 31 December 2026

- Inspected the official GN R.3397/2023 Gazette form pages (pp. 69–92) and completed field-by-field visual comparison for 19 active form bodies. Forms 8, 11 and 12 remain open because printed page 75 (PDF page index 26) could not be rendered.
- Inspected current Form 21 against GN R.5560/2024, GG 51627, pp. 24–26. Confirmed the 10% cash/EFT deposit (bank-guaranteed-cheque wording struck out), R1,000 minimum bid, representative-principal disclosure and 10-day conveyancer-request payment period.
- Together with the previously completed Form 25 comparison, 21 of 38 active forms now have full field-by-field visual comparison recorded; 17 remain open. Form 16B is targeted only, with the Rule 54 contact-field discrepancy unresolved.
- Confirmed from the GN R.3397/2023 image that Rule 46A Form 2A uses a 10-day respondent-affidavit deadline. The Lean predicate already used 10 days; the matrix's prior 15-day label was corrected. Form 2(A) under GN R.3/2016 remains the separate 15-day notice-of-motion form.


## M5 — Form 21 conditions 1–14 completion batch — 31 December 2026

- Expanded the current GN R.5560/2024 Form 21 predicate from selected deposit/payment fields to a document-completion checklist covering all 14 printed conditions.
- Added explicit presence checks for Rule 46 sale basis, highest bidder/reserve, disputed-bid reauction, sheriff mistake/bidder-solvency powers, purchaser default/cancellation/loss recovery, sheriff commission, possession/occupational rent/risk/warranty, transfer/delay interest, insurance, title/servitudes/no-deficiency and conveyancer appointment.
- Added conditional branches for purchaser already in possession (occupational rental), transfer delay caused by purchaser (interest rate), and sheriff-demanded insurance (full-value cover/proof). Existing exact checks remain for 10% cash/EFT deposit, R1,000 minimum bid, positive guarantee period, and 10-day conveyancer-request payment period.
- Added 12 positive/negative regression theorems and extended the provenance/CI theorem-presence guard. Several conditions remain presence booleans rather than complete monetary, rate, discretion or sale-workflow models.
- Full Lean and Pages validation are pending.


## M5 — reconciliation of Form 21 image-proof checkpoint — 31 December 2026

The later source-audit pass completed full field-by-field visual comparison of current Form 21 against GN R.5560/2024, GG 51627, pp. 24–26. This supersedes the earlier note that only page-level inspection was recorded. The current proof count is 21/38 active forms, with 17 open. Form 21 remains Partial because its executable schema and workflow coverage are selective, not because its Gazette image comparison is outstanding.


## M5 — Form 21 conditions 1–14 document checklist — 31 December 2026

- Expanded `Form21CurrentSaleConditions2024` with document-presence fields spanning conditions 1–14, the heading, sale certificate and purchaser undertaking.
- Added 12 positive/negative or conditional regressions for missing Rule 46/bid-dispute/solvency/default/commission/title/liability conditions, conditional occupational rent, purchaser-delay interest and insurance requirements.
- Full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1450](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53016536176), code commit `3c13b2c799a135d7137dc69846c11a3c703cdc6c`.
- This is a document-presence checklist, not a fully typed or event-driven procedural model. Clause 8(c), the sheriff's conveyancer-replacement power in clause 14, itemised/conditional 9(b) costs, and actual typed amounts/dates/rates remain open. Preserve judicial and sheriff discretion; a Boolean that says a condition is printed does not prove the process was performed.
- Updated the Form 21 schema matrix and M5 plan to reflect the new implementation. Full field-by-field visual comparison remains recorded for current Form 21 (GN R.5560/2024, pp. 24–26).

## CI repair — active form image-proof guard — 31 December 2026

- Pages runs #2780–#2788 exposed a documentation/guard mismatch: the three unresolved GN R.3397 forms used the abbreviation “p. 75”, while the new CI assertion requires the literal “page 75”. The matrix now spells out “printed page 75 (PDF page index 26)” for Forms 8, 11 and 12.
- The latest run #2788 passed the 4,372-declaration provenance check but still failed the Form 8 page-75 assertion before this correction. Earlier run #2787 also caught a transient 12-declaration provenance mismatch while the Form 21 code/provenance update was being reconciled; the latest provenance check is green.
- Corrected the provenance module totals: seven module rows summed to 4,266; the omitted `LocalDivisionDirectiveModels.lean` contributes 106, bringing the eight-module total to 4,372. The acceptance boundary now reports the same live count.
- A fresh Pages run is required to verify the guard correction and all documentation changes; no success is claimed until it passes.


## M5 — Form 21 remaining condition fields — 31 December 2026

- Added explicit conditional checklist fields for the Rule 46(14)(c) purchaser-in-possession eviction application/affected-party notice route (Form 21 condition 8(c)); separately represented municipal amounts, conditionally applicable body-corporate/association levies and transfer costs under 9(b); and added the sheriff's conveyancer-replacement condition under clause 14.
- Added seven positive/negative or conditional regressions, including the two branches for purchaser possession and the applicability/non-applicability of body-corporate or association levies.
- Full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1451](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53018008261), commit `33b9ff149ac2d17cd6b1aefa0d5eb75a9a8f93fe`.
- Updated the 8-module provenance inventory with all seven declarations; the provenance and site checks passed in [Pages run #2797](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53018153664). The checklist remains Boolean/presence-oriented; actual notice/application/order state transitions and typed amounts/dates/rates remain open.

## M5 — Form D conditional encumbrance accounting — 31 December 2026

- Refined the historical Second Schedule Form D predicate. Where encumbrances exist, their particulars must be completed; where none exist, the form's standard “no encumbrances save and except the following” wording permits an empty exception list. Three theorems test the no-encumbrance branch, reject missing particulars when encumbrances exist, and accept listed encumbrances.
- The initial four-theorem version was corrected because requiring a separate express “None” entry would add a requirement not stated in the transcription. The current model avoids that overconstraint.
- The earlier eight-module Lean build passed in [run #1452](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53018566564); the corrected model's final build passed in [run #1454](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53019545619).
- Updated the provenance inventory to the corrected three-theorem model; [Pages run #2813](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53019651278) passed provenance and site checks; subsequent documentation updates also passed through [run #2817](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53019766501).
- Form D remains a historical source transcription. Its present legal currency and suitability for current deeds-office use remain unverified; this predicate does not replace a current deeds-office search.


## M6 — GN R.1546/1978 impact separation — 31 December 2026

- A cross-register audit identified two distinct Rule 70 attributions that must not be conflated. Gazette 6120 p. 14 supports the verified Rule 70(1) substitution of “100” for “50”. The annotated-consolidation history separately attributes the Rule 70(11) general uplift transition from 50% to 100% to GN R.1546/1978.
- Updated the impact map and older-tariff reconciliation register to state explicitly that the Rule 70(11) effect is still secondary-consolidation evidence only; the Rule 70(1) page-image check does not prove the separate Rule 70(11) clause.
- The R.3553/1969–R.1546/1978 Rule 70(11) historical interval and exact operative clause remain open pending primary-source reconciliation. No percentage transition is promoted to proved law on the strength of the separate Rule 70(1) check.


## M6 — Rule 70(10) historical interval refinement — 31 December 2026

- Reconciled the existing Rule 70 historical-rate model with the primary-source finding already recorded for GN R.2164/1987, GG 10958, p. 34, clauses 42 and 43(2).
- Split the formerly undifferentiated 13 September 1985–9 March 1989 unknown interval: 13 September 1985–1 November 1987 remains unknown pending GN R.2094/1985; 2 November 1987–9 March 1989 is now modelled as a 35% uplift excluding Section I.
- Replaced the overbroad “1985–1989 unknown” theorems with an unknown early-period assertion and two verified later-period assertions. The specific 2 November 1987 commencement is preserved.
- Updated the Rule 70 model, provenance index and older-tariff reconciliation register. The primary-source gap for GN R.2094/1985 remains open; the 1987 Gazette proof is not being used to infer the 1985–1987 interval.
- Lean validation is running in [run #1455](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53020566505); provenance validation is queued in [Pages run #2826](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53020792857).


## M5 — Form 21 default, possession and conveyancer workflows — 31 December 2026

- Added separate executable event models for the judicial remedies in current Form 21 condition 8(a)–(b), the purchaser-in-possession eviction route in 8(c), and the sheriff's conveyancer-replacement power in condition 14.
- The default/remedy model rejects judicial cancellation without purchaser default, the sheriff's written report and due notice; rejects re-auction without cancellation; and rejects a loss-recovery judgment without an aggrieved creditor's application, sheriff's written report and written notice to the purchaser.
- The eviction model requires purchaser possession and notice to affected parties before the sheriff applies; a judge's order cannot exist without the application. It permits no application where the purchaser is not in possession.
- The conveyancer model preserves the sheriff's discretion but rejects replacement where the execution creditor did not appoint the original conveyancer or where the original conveyancer is both timeous and satisfactory.
- Added 19 declarations: three structures, three predicates/fixtures and 13 positive/negative regression theorems. Provenance inventory updated to 4,403 declarations across eight modules.
- **M5 remains Partial.** These additions close discrete workflow gaps, not the remaining typed monetary/rate fields, complete end-to-end auction/transfer workflow, 17 outstanding form image comparisons, Form 16B discrepancy or independent legal review.
- Lean build and Pages/provenance validation for this batch are pending; no success is claimed until both runs finish.


## M5 — Form 21 typed financial fields — 31 December 2026

- Added a typed financial-term structure using integer cents for purchase price, deposit, municipal charges, transfer costs and conditional amounts; basis points for annual delay interest; and an explicit positive day count for the source's blank guarantee period.
- Enforced the printed 10% deposit percentage, populated municipal/transfer amounts, and conditional association levies, occupational rental and purchaser-delay interest. A zero municipal balance is accepted as a valid recorded amount.
- Added six positive/negative theorems. Provenance now includes the nine declarations for this typed schema and records the 4,412-declaration inventory.
- Rounding boundary: the model deliberately does not assert an exact integer-cent equation between deposit and purchase price; the Gazette gives the 10% rate but no rounding convention. It also does not invent a sheriff-commission formula for the printed blank.
- M5 remains Partial. The new model advances typed field coverage, but does not establish factual correctness of user-entered amounts or close the remaining 17 form image comparisons, Form 16B discrepancy, end-to-end auction/transfer process or independent review.
- Lean and Pages validation for the typed-field tranche are pending.


## M5 — First Schedule Form 17 Rule 43 workflow — 31 December 2026

- Replaced the prior deadline-constant-only treatment with a typed-structure/Boolean-completion predicate for Form 17's notice and the respondent's conditional reply.
- The model requires the parties, orders sought, annexed applicant statement, printed ten-day period and applicant/attorney particulars. If the respondent intends to defend, it additionally requires filing with the Registrar within ten days, a Rule 6(5)(b) service address, service of the reply on the applicant/attorney, admissions/denials and a concise defence.
- Added a distinct no-defence branch: it does not require a reply where the respondent does not intend to defend.
- Added ten declarations, including seven positive/negative witnesses, and registered them in the provenance inventory.
- The model does not calculate the deadline from the service date, determine substantive sufficiency of the defence, or model an extension/condonation. Form 17 remains short of full schema/workflow and page-image proof.
- The eight-module Lean build and unfinished-proof/axiom guard passed in [run #1458](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022157123). Provenance and site checks passed in [Pages run #2854](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022326716). Form 17 remains Partial because the source-image proof, service-date calculation, extension/condonation and substantive defence sufficiency remain open.


## M5 — First Schedule Form 26 sequential taxation windows — 31 December 2026

- Added an executable event-sequence model for the substituted Form 26 timing: ten days for inspection, then a separate ten-day opposition window beginning only after the inspection period expires.
- Opposition requires a timely notice, identification of the items objected to and brief reasons. The unopposed route permits submission to the taxing master without further notice only after both windows have expired.
- Added nine declarations, including six positive/negative state regressions, and registered them in the provenance inventory.
- The model does not resolve calendar-day versus court-day computation, service-date arithmetic, weekend extensions or judicial relief. It tests sequence and conditions, not a calculated deadline.
- The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1459](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022507745); provenance and site checks passed in [Pages run #2860](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53022618769). Form 26 remains Partial pending source-image proof, exact service-date computation and complete typed schema.
- M5 remains Partial; primary page-image proof for Form 26 and independent legal review remain open. Lean and Pages validation are pending.


## M5/M4 — Form 26 Rule 70(3B)(b) date-resolution correction — 31 December 2026

A source-to-model review found that the earlier Form 26 event model stopped at sequencing and did not yet resolve the periods. The supplied Rules transcription establishes two further controlling facts: Rule 1's default unit for an unqualified period expressed in days is court days; Rule 70(3B)(b) excludes 16 December through 15 January, inclusive, from both the inspection and opposition periods. The Form 26 crosswalk was also corrected: Form 26 is the Rule 70(3B) taxation notice; Form 27 is the Rule 41A mediation notice.

Added a date resolver that applies the Rule 1 court-day calendar, public holidays and the Rule 70 year-end exclusion. Regression examples assert that notice received on 10 December 2026 expires for inspection on 26 January 2027, and the subsequent opposition period expires on 9 February 2027. The model remains bounded to a one-year exclusion-date set and does not model court-ordered variation or condonation. **Lean validation is pending; no pass is claimed yet.**


## Form 26 Rule 70(3B) date resolver — verification result

The corrected date resolver compiled in the full eight-module Lean build and passed the unfinished-proof/axiom guard in [run #1464](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53024642083), commit 436603f32542ed72872c4b746f58491b8cf51dfd. The two date examples, Rule 1 court-day selection and year-end exclusion boundary regressions are therefore kernel-checked. The exact provenance line map was corrected after Pages validation identified two stale line references; provenance, legal-coverage, site and browser validation passed in [Pages run #2895](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53025085475), commit 0d721dee7c45d417ba73e206c5ba292a05764425.


## M2 — Rules 35–37 adversarial regression batch — 31 December 2026

Added six executable positive/negative witnesses to the existing Rule 35–37 models:

- **Rule 35:** a compliant Form 11 discovery affidavit is accepted; an affidavit not made on oath is rejected.
- **Rule 36:** a place/date/time objection is accepted when its corresponding alternative particulars are supplied and no expense objection is raised; an expense objection without increased-expense particulars is rejected.
- **Rule 37:** the complete pre-trial minutes checklist is accepted; omission of the parties' signatures is rejected; disclosure of a settlement reaction to the judge without the judge's and all parties' consent is rejected.

The full Lean build and unfinished-proof/axiom guard passed in [run #1466](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53026633277), commit `c8315948e14dba7bd75cb37a876682210c4d787a`.

This batch closes only these regression cases. Rules 35, 36 and 37 remain Partial: complete clause/source-version reconciliation, all remaining exceptions and discretionary outcomes, exact date arithmetic and independent review remain open. Next implementation batch: deepen the linked Rule 35–37 procedural transitions and deadline boundaries, then continue into the next unblocked Rule group rather than treating this test increment as a milestone exit.


## M2 — Rules 36–37 court-day deadline regressions — 31 December 2026

Added six date-level Lean examples using the shared South African deadline engine and Rule 1's default court-day unit. The cases exercise a 15-court-day medical-examination notice (including rejection one court day short across the Easter/Freedom Day holiday interval), a five-court-day medical-objection period, the ten-court-day plaintiff pre-trial notice, and the sequential thirty-court-day defendant fallback period. The example dates resolve to 28 April 2026, 13 April 2026, 20 April 2026 and 3 June 2026 respectively.

The first build attempt exposed deterministic heartbeat exhaustion from kernel reduction of the full date resolver. The six examples were changed to `native_decide`, retaining kernel-checked evaluation while avoiding the interpreter heartbeat ceiling. The corrected full eight-module build and unfinished-proof/axiom guard passed in [run #1468](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53027388580), commit `88f8ae45b3fa376f63d1942a758993402cdf57c8`.

These are selected date regressions, not complete deadline closure. Rule 36's remaining report, expert, joint-minute and plan/photo clocks, and Rule 37's 15-day discovery, 10-day preparation, 25-day minute and backward conference cut-offs still require their own boundary fixtures. Rules 36–37 remain Partial.


## M2 — Rule 36/37 named date resolvers and backward cut-offs — 31 December 2026

Extended the operative date layer rather than leaving the 15-day medical-examination period as an inline test. The Rule 36 example now exercises the existing named medical-examination earliest-date resolver. Added a named Rule 37(7) 25-court-day backward resolver for the pre-trial minute filing cut-off. Four additional regressions verify:

- Rule 36 medical examination earliest date: 2 April 2026 → 28 April 2026.
- Rule 37 conference latest date: 30 June 2026 → 18 May 2026.
- Rule 37 party preparation list latest date: 18 May 2026 → 4 May 2026.
- Rule 37 minutes latest date: 30 June 2026 → 25 May 2026.

The first implementation attempt duplicated an existing Rule 36 resolver and was rejected by Lean as an already-declared name. The duplicate was removed; the existing resolver is reused. The corrected full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1470](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028056422), commit `454896ffc72d3fd368e1cf62803bb0e4eb31d1bd`. The exact 4,447-declaration, eight-module provenance and site checks passed in [Pages run #2911](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028131910), provenance commit `20a32f13b8d02fface684118c8a90b639d44c9f3`.

Remaining Rule 36/37 clocks and all other M2 clause/source gates remain open. Neither Rule nor M2 is Complete.


## M2 — Rule 35–36 discovery and expert-evidence date suite — 31 December 2026

Added twelve date-level regressions against the existing named deadline resolvers:

- Rule 35 discovery response: 20 court days, 2 April → 6 May 2026.
- Rule 35 further-document response: 10 court days, 2 April → 20 April 2026.
- Rule 36 medical records: 10 court days, 2 April → 20 April 2026.
- Rule 36 examination-report existence notice: five court days, 2 April → 13 April 2026.
- Rule 36 joint expert minute: 20 court days, 2 April → 6 May 2026.
- Rule 36 plaintiff/defendant expert notices: 30/60 court days, 2 April → 20 May / 2 July 2026.
- Rule 36 plaintiff/defendant expert summaries: 90/120 court days, 2 April → 14 August / 28 September 2026.
- Rule 36 plan/photo notice and admission: 60/10 court days, 2 April → 2 July / 20 April 2026.
- Rule 36 medical/property examination report: two months, 2 April → 2 June 2026.

The first CI run (#1471) rejected four expected dates. Inspection of the repository's actual statutory holiday implementation showed that 9 August 2026 is Sunday and 10 August is the observed public holiday; the original hand-calculated fixtures had omitted that observed Monday. The expected dates were corrected to the dates produced by the repository's holiday model. The full eight-module Lean build and unfinished-proof/axiom guard then passed in [run #1472](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53028790094), commit `a2cd584d514e6fa6eac90b39fb3a64b986641885`.

This closes selected Rule 35/36 date examples, not all subrules or source/version proof. Rule 35's trial-particulars and original-document notice cut-offs, Rule 36's remaining exceptions/expenses/property-dispute routes, and the complete clause-level audit remain open.


## M2 — Rule 35 backward cut-offs and Rule 37 post-trial-notice discovery — 31 December 2026

Added named Rule 35 date resolvers for the 15-court-day trial-document-particulars response cut-off and the five-court-day original-document production notice cut-off. Added date regressions for both backward periods and for Rule 37(1)'s 15-court-day discovery-after-trial-notice period.

For a trial/hearing on 30 June 2026, the Rule 35 latest dates resolve to 8 June (15 court days) and 23 June (five court days). Rule 37 discovery notice received on 2 April 2026 resolves to 28 April 2026. The full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1473](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53029182184), commit `6a7b59b9997bf3b061c6d1cff59aed325790d444`. The four new Rule 35 declarations were added to the exact provenance inventory; the 4,451-declaration, eight-module provenance/site check passed in [Pages run #2918](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53029256233), commit `00793c9e84c089c5b5b4203026a8b82b20786210`.

These additions close the selected Rule 35/37 date-calculation gaps only. The Rule 35/36 semantic, privilege, costs, discretion, amendment and source-version gates remain open; Rules 35–37 remain Partial.


## M2 — Rules 34 and 34A adversarial safeguards — 31 December 2026

Added a reusable valid Rule 34 offer/notice fixture and positive/negative witnesses for the 15-day acceptance boundary, authorised late acceptance, the 25 km/non-PO-box/email alternative-address conditions, without-prejudice confidentiality before judgment, and the five-day written enforcement notice following non-performance. Rule 34A witnesses cover a quantified interim payment within its reasonable-proportion cap, rejection above the cap, rejection of a further application without good cause, and rejection of a contribution adjustment unrelated to the claim/remedy.

The batch exposed a substantive overconstraint in Rule 34A: the confidentiality predicate required non-disclosure even where no interim-payment order existed, and the withdrawal predicate required court consent even where neither payment nor order existed. The source text limits those requirements to the statutory triggers. Added an explicit `interimPaymentMade` fact, conditioned non-disclosure on an order, and conditioned withdrawal consent on an interim payment or order. Added theorems proving both trigger boundaries. The full Lean build passed in [run #1475](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53030182930), commit `d3863139da6b58e11a17c7b20b17bb62163e30db`.

The one-fixture provenance update and exact 4,454-declaration inventory passed in [Pages run #2923](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53030356256), commit `54964735616c0219a930052dcf5e3e3b078be754`.

Rules 34 and 34A remain Partial: exact date arithmetic for the 15/10/5-day Rule 34 periods, full discretion/remedy analysis, all Rule 34A adjustment pathways, amendment/source-version proof and independent review remain open.


## M2 — Rule 34 acceptance, performance and costs-notice dates — 31 December 2026

Added date regressions for the existing Rule 34 acceptance, performance and enforcement-notice resolvers, plus a new five-court-day costs-reconsideration notice resolver under subrule (12). Tests verify 15 court days after receipt of an offer notice (2 April → 28 April 2026), rejection one court day short, ten court days after acceptance notice (2 April → 20 April), five court days after enforcement notice (2 April → 13 April), and five court days after a costs judgment (2 April → 13 April).

The first implementation duplicated pre-existing acceptance/performance/enforcement resolvers; inspection identified the existing canonical functions. The redundant definitions were removed, the original performance resolver was restored before its existing theorem use, and only the missing Rule 34(12) date resolver was added. The corrected full eight-module Lean build passed in [run #1478](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53031282864), commit `2a5aac7bcab39cde1b9a3d1b4ba7f581782a9703`. Exact 4,456-declaration provenance and site checks passed in [Pages run #2928](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53031351262), provenance commit `cc80a811a25ddd2695699154a55086ebd17637c8`.

Rule 34 remains Partial pending remaining costs/discretion and Rule 34(14) application variants, source/version proof and independent review. Rule 34A remains Partial pending remaining means/discretion and final-adjustment pathways, source/version proof and independent review.


## M5 — Forms 11 and 12 primary Gazette image reconciliation — 31 December 2026

The previously unavailable Gazette image for printed page 75 is now readable. Form 11 was compared across printed pp. 74–75 (PDF viewer pp. 25–26), and Form 12 across printed pp. 75–76 (PDF viewer pp. 26–27). The comparison covers every operative field and instruction in each form, including Form 11's two First Schedule parts, Second Schedule, conditional objection particulars, former-document chronology/custodian, no-other-documents statement and oath/signature; and Form 12's addressee, 15-day response, four document categories, possession/custodian particulars, compelling-order/costs warning and attorney/address block. Existing Form 11/12 Lean predicates and transcriptions agree with the rendered Gazette pages. forms/FORM_SOURCE_AUDIT.md and docs/FORM_SCHEMA_COMPLETION_MATRIX.md now record the completed proof.

This closes the specific Form 11/12 primary page-image blocker; it does not certify independent practitioner review or close M5. The form matrix now has 11 of 38 active form rows without full field-by-field image proof (previously reported as 17). Form 8 remains separately open, along with the other listed forms and the Form 16B source/form discrepancy.


## 1 January 2027 — Form D source conflict discovered

The SAFLII one-page Form D reproduction used for the working transcription agrees with the transcription, but a second current-facing secondary portal, SA Court Rules, displays a variant: its date placeholders use 20… rather than 19…, and it says “This property/ies” rather than “The property/ies”. The Department-hosted consolidation records Form D's title but omits its body. The second portal's “no amendment history recorded” statement is not a Gazette or Rules Board instrument. The transcription has not been changed. The primary form body, current wording and full page-image comparison remain unresolved; Form D remains 37/38.


## 1 January 2027 — Form 21 calendar-validity validation closure

- The Form 21 Rule 46(11) calendar-validity implementation at `7c832ec46573284b1d54c7cb7054e9cbf16018b5` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1548](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53100732147).
- The associated provenance and source-consistency documentation at `6e3c7b8c034ee3777168bdc95713f267761a1469` passed the complete Pages pipeline in [run #3192](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53101087639): declaration provenance, legal-source/coverage consistency, dependency installation, site startup and Playwright browser acceptance all succeeded.
- Pages run #3189 had failed at declaration provenance before the line-map reconciliation; #3192 is the successful rerun against the reconciled documentation. The earlier failure is retained as history, not treated as a current failure.
- This closes validation for the calendar-date increment only. It does not close Form 21's actor identity, evidence authentication, full event lifecycle, blank condition 9(a) commission formula, remaining Rule 46/46A interactions, or M5.
- The current validated Lean code head is `7c832ec46573284b1d54c7cb7054e9cbf16018b5`; the latest Pages-validated documentation head is `6e3c7b8c034ee3777168bdc95713f267761a1469`. No branch or pull request was created.


## 1 January 2027 — validated-head and outstanding-boundary reconciliation

Reconciled the outstanding-boundary ledger with the validated integrated code head `111d06ec60127affa21e2797ab2ed7ac0477d4f9` and Lean/unfinished-proof/axiom guard run #1599. The ledger now records the Rule 6/23 opposition path, Rule 8/26 seasonal deadline composition, Rule 26/Rule 8(8) plea route, Rule 21 canonical compatibility/countermodels and Rule 20 distinct-claim witnesses, together with the exact 4,692-declaration / 406-group provenance inventory. It expressly distinguishes the passing Lean build from the still-unverified consolidated Pages/source-consistency/browser pipeline on the refreshed documentation head.

The same reconciliation makes the remaining gates explicit: exhaustive semantic and source/version proof, full Rule 26 pleading-deadline inventory, 37/38 form image comparisons with Form D still unresolved, Form 16B/Rule 54 discrepancy, Form 21 condition 9(a) source blank, remaining amendment/tariff/Division evidence, consolidated Pages validation, and independent practitioner/accessibility review. No Rule or milestone is promoted to Complete. This was a documentation correction only; it adds no legal premise and makes no claim of new Lean validation.

Documentation commit: `e9da322a2be410bb70afd703299d8b97d5f09c62`.


## 1 January 2027 — Completion-plan control reconciliation

A live-repository review found that `docs/ONE_DAY_COMPLETION_PLAN.md` defined a second, incompatible status vocabulary (`Implemented`, `Verified`, `Source blocked`, etc.) despite `AGENTS.md` requiring the canonical statuses `Not started`, `In progress`, `Partial`, `Blocked` and `Complete`. The plan now uses the repository-wide vocabulary and records historical/repealed and out-of-scope classifications as separate disposition fields. It also states the complete evidence threshold, including source/version traceability, cross-Rule assurance and independent review.

- Documentation commit: `9701f6710707442d680f9842418602a03d52f9ea`.
- Scope: process-control correction only; no legal premise, Lean declaration, test or Rule status was changed.
- Validation: exact replacement was checked against the live file before update. No CI result is claimed for this documentation commit.
- Remaining work: all substantive M1–M8 completion gates remain open as recorded in the milestone plan and outstanding-boundary ledger. In particular, this correction does not satisfy the mandatory integrated Lean implementation batch or the consolidated Pages/source/browser validation.


## Integrated Rule 31–33 implementation batch — 1 January 2027

**Current code head:** `6b8517bb171bceb5ff13c193ba6e864de82d075d` on `main`.

- Rule 31(5)(d): added a knowledge-triggered 20-day reconsideration predicate and 20/21-day plus dissatisfaction regressions.
- Rule 31(5)(e): added the value-based costs disposition, preserving the Magistrates' Table A and Rule 70 Section B items 1–2 branches and representing the taxation/court-decision exceptions as unresolved by Rule 31 itself rather than inventing a result.
- Rule 32(6)(b)(ii): corrected the previous reversed conditional. A partial defence now requires leave for the defended part and exactly one balance result: payment without a duplicate judgment, or judgment where the balance remains unpaid. A mixed-defendant/partial-claim theorem proves both branches together.
- Rule 32(9)(a): attorney-and-client costs now require the stay and one of the Rule's two stated grounds; positive proof and a negative unsupported-costs witness are included.
- Rule 33(2)(b): introduced an explicit trial/opposed-application selection; the selected mode must be designated convenient. Both positive modes and an invalid selected mode are tested.
- An initial build exposed a stale Rule 32 positive fixture in which the balance was unpaid but no balance judgment was recorded. The fixture was corrected to match the supplied text; intermediate failed runs are not treated as validation.

**New Lean declarations:** 16 across `RuleSpecificModels.lean` and `TrialAndRemedialModels.lean`. The provenance inventory is updated to 4,710 declarations, 409 groups, 408 explicit source-linked groups. Rules 31–33 remain **Partial**; source/version completion, calendar integration, full discretion/exception coverage and independent review remain open.

**Validation:** the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1609](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53145871588) for exact code head `6b8517bb171bceb5ff13c193ba6e864de82d075d`. Intermediate runs #1607 and #1608 failed on the stale partial-balance fixture; the fixture was corrected before run #1609. The Pages/provenance/legal-source/browser pipeline still requires a run against the updated documentation head.


## Rule 34(14) cross-context implementation — 1 January 2027

**Code head:** `b1f42a38f55b3027f03bc8189099ecc7d646d669`.

- Connected the existing motion / claim-in-reconvention / Rule 13 enum to a typed Rule 34(14) facts record.
- A valid extension now requires the selected context to match the actual relief claim, the explicit Rule 34 extended-application marker, and the comprehensive Rule 34 offer/notice/acceptance/performance/address/costs/confidentiality safeguards.
- Added theorem projections for the selected context and inherited safeguards, three positive context fixtures, and negative fixtures for a context mismatch and missing marker.
- Added six declarations and a dedicated provenance group with source line 2484. The reconciled inventory is now 4,716 declarations across 410 groups, 409 source-linked.
- Rule 34 remains **Partial**: complete subrule interactions, the precise effect of fairness conditions on late acceptance routes, every costs/discretion/remedy alternative, date resolution, Gazette/version proof and independent review remain open.

**Validation:** the full eight-module Lean build and unfinished-proof/axiom guard passed for this exact code head in [run #1610](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53146741422). Pages run #3215 failed solely at the provenance-line gate because the Rule 34 insertion shifted the pre-existing Rule 34A declarations; the entire TrialAndRemedialModels line map has been corrected. A new Pages run is required to validate the refreshed docs.


## Rule 35(7) / Rule 36(2)(c) validation record — 1 January 2027

The integrated eight-module Lean build and unfinished-proof/axiom guard **passed** for code head `289c2a70c31789c34b823836506b1056ba483285` in [run #1611](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53147605101). The declaration inventory has been regenerated and independently compared against all eight Lean modules: 4,722 declarations, with no missing/extra names, duplicate-count mismatches or stale line references. The exact total is 412 groups, 411 with explicit Rule/Gazette/document source links. Pages run #3215's provenance failure was traced to stale source-line entries after the Rule 34 insertion; the Rule 34, Rule 35 and Rule 36 module line maps now reconcile. Pages/source/browser revalidation against the refreshed documentation commit remains pending.


## Rule 34A / Rules 37–40 integrated implementation — 1 January 2027

**Validated code head:** `614db8b72dac08047bb1601b889721fd3a92090c`.

- **Rule 34A:** separated application eligibility from the court's order decision. A qualifying application does not compel payment; any actual order must satisfy the full application/evidence/merits gateway. A composite predicate joins that order to the quantified amount cap. Final adjustment now requires a prior order/payment, a just adjustment order and one of the rule's permitted procedural occasions. Positive/negative fixtures reject missing affidavit/documents, unsupported order, over-cap payment, order/cap mismatch, unjust adjustment and adjustment without prior payment/order.
- **Rule 37:** personal availability follows a judge's personal-attendance direction; a judge direction without formal application requires party consent and effective-conclusion purpose; condonation uses the same gate; settlement-reaction disclosure requires consent of the judge and all parties independently of conference trigger; deviation requires a judge in chambers without hearing parties; pre-trial directions may be amended only before trial. Corrected advocate-fee exception to Rule 37(8)(a).
- **Rule 38A:** actual referral order now requires the complete referral contract; a complete contract does not compel referral. Tests cover complete contract, missing written consent and court declining referral.
- **Rule 39:** existing trial, onus, evidence-order, transcript/record and costs models remain Partial; no completion status is claimed.
- **Rule 40:** nominee and replacement practitioner must actually act; replacement also requires original inability and request. Financial affidavit/property threshold, fee-free process, certificate/gratuitous statement, roster/rotation, judge-leave, opponent challenge and sheriff-first/taxed-practitioner costs models are integrated.
- Provenance inventory independently reconciles all eight modules at 4,765 declarations / 4,763 unique declaration keys / 412 section groups / 411 source-linked groups; all names, counts and line references match exactly.

**Validation:** run #1622 passed on Rule40 service-chain code head `fe85fae9d44df6b949ada3775153f2f4a16437c4`; run #1623 passed the combined code head `614db8b72dac08047bb1601b889721fd3a92090c` (full eight-module Lean build and unfinished-proof/axiom guard). The refreshed Pages/provenance/legal-source/browser checks are pending on the documentation commit. Rules 34A and 37–40 remain **Partial**; no Rule is promoted to Complete by compilation alone.


## Rule 41 / 41A / 42 / 43 / 45 / 46A / 47 / 47A implementation and provenance batch — 1 January 2027

**Code head:** `96132473621ed53f476959245ca775931b9b48ce`.

- **Rule 41:** added a default settlement record, a predicate for an eligible judgment application, and a distinct actual-order predicate requiring an eligible application plus the court's power to grant judgment. The application does not compel the court's discretionary order.
- **Rule 41A:** retained the typed Judge / Rule37A Case Management Judge / court actor gate for pre-judgment direction; the lifecycle contract joins the actor, voluntary-referral and calendar conditions. The 30-court-day completion and five-court-day minute/extension notices have exact deadline functions and regression fixtures. Mediator fees now require actual commencement; agreed alternative allocation is applied where present, equal sharing is the default otherwise.
- **Rule 42:** added typed application/notice/order route objects and an actual judicial decision contract. The proposed-order notice stage remains required even for mero motu action.
- **Rule 43:** added explicit implications that the respondent-default hearing route requires absence of the 10-day reply, and a respondent who is not in default must receive the 10-day hearing notice. Applicant notice remains separately required.
- **Rule 45:** added missing theorem and fixture coverage for satisfactory-indemnity retention, the document/certified-search alternatives for incorporeal attachment, and the garnishee no-admission remedy; the sale aggregate now conjoins the movable-sale and third-party-rights safeguards.
- **Rule 46A:** corrected the primary-residence proof; an actual highest-bid sale requires the reserve-price failure, a complete sheriff report within five days, court consideration of the report and other relevant factors. Failure to reach reserve independently requires reconsideration and a direction on how execution proceeds; the highest-bid sale remains a discretionary alternative.
- **Rule 47 / 47A:** added distinct actual-application and actual-order predicates; an actual security/stay order requires an eligible on-notice application, court power and a stay lasting until compliance. A demand alone does not displace the separate legal-aid exemption.
- The provenance register has been regenerated against all eight modules: **4,825 declarations / 4,823 unique declaration keys / 414 module/section groups / 413 source-linked groups**. This includes all 63 previously omitted declarations, removes three obsolete declaration names and refreshes all stale line references. The inventory now has no missing or extra declarations, no multiplicity mismatch and no line mismatch.

**Validation:** the full eight-module Lean build and unfinished-proof/axiom guard passed in [run #1653](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53185692339) for the exact code head above. The refreshed Pages/provenance/legal-source/browser acceptance pipeline remains pending against this documentation commit. Rules 41, 41A, 42, 43, 45, 46A, 47 and 47A remain **Partial**; compilation and inventory consistency do not close amendment/source proof, every exception/remedy or independent practitioner review.


## Rule 48 / Rule 49 date-integrated appeal and review batch — 1 January 2027

**Code head:** \`1949857005d968a7cf86489464c495f43618317b\`.

- Rule 48: introduced one actual-date timeline for the 15-court-day review notice, 20-court-day stated case, optional 15-court-day party submissions, conditional 20-court-day taxing-master report, optional 10-court-day further submissions, and optional 10-court-day further-information response. The timeline joins each period to its own receipt/notice trigger and checks delivery to both the judge and parties when further information is requested.
- Rule 48 regressions: full no-submissions path; positive complete submissions/report/further-submissions path; positive further-information route; negative late review notice, late stated case, late report, late further submission, late further-information response and missing party delivery.
- Rule 49: date bridge binds actual Gregorian dates to the Rule49(2) 20-court-day notice after leave and Rule49(3) 10-court-day cross-appeal notice. Positive last-day witnesses and one-day-late negative witnesses exercise each. A separate positive branch preserves the good-cause extension route and no-cross-appeal state.
- Added ten declarations. The full eight-module inventory target is **4,835 declarations / 4,833 unique declaration keys / 415 provenance groups / 414 source-linked groups**. No old declaration line references shifted because the new code is appended at the module end.
- Rules 48 and 49 remain **Partial**. Still open: full event/receipt permutations and year/holiday boundaries; actual date of the court-authorised extension; GN R.2642 page-image proof; historic amendment/version, Rule70/Rule27 interactions within the admitted source corpus; independent practitioner review.

**Validation:** full eight-module Lean run #1655 is pending for this exact code head. The Pages/provenance pipeline must be rerun against the updated 4,835-entry declaration inventory and documentation.


## Rule 48–53 actual-date and record-delivery batch — 1 January 2027

**Current code head:** cba560b2225f3bb68c7b961bf0a320219a78cd85.

- **Rule 48:** Rule1 Gregorian court-day timeline binds review notice (15), stated case (20), optional submissions (15), conditional report (20), optional further submissions (10) and optional further-information response (10).
- **Rule 49(2)–(3):** actual-date 20-court-day appeal notice and 10-court-day cross-appeal notice, with good-cause/no-cross-appeal branches.
- **Rule 49(7)(a)/(d):** an accepted hearing application requires either record ready with three copies filed/two served simultaneously or registrar acceptance without copies supported by agreement or the prescribed affidavit/condonation indication. Forty-day lapse is in court days. The aggregate joins Boolean record status to Gregorian copy dates, Rule1 elapsed court-day count, other-party application and court order.
- **Rule 50(5), (7), (9):** eight actual-date examples test exact 40/20/15/10-court-day limits, written-consent early hearing, rejection without consent, late notice/service/heads and simultaneous registrar record lodging.
- **Rule 51(1):** registered-post theorem restored under the current service predicate and prescribed-address condition; the no-other-means condition remains.
- **Rule 53(1), (4)–(6):** actual-date sequence joins record dispatch/availability, amendment, original/amended opposition notice, answering affidavit and reply to their triggers.

**Validation history:** #1667 passed the eight-module build for 24df0e5465f58f1ff648b7d2feb5c02373339d6f; #1668 passed Rule50 date fixtures; #1669 passed first Rule49 accepted-record logic. #1670 failed on absent within-40-court-day facts; those were added. #1671 then failed because proposition-valued state prevented executable decidability; the model and aggregate were converted to Boolean state/results without removing legal gateways. Run #1672 is pending for this code head.

**Exact provenance:** 4,860 declaration occurrences / 4,858 unique keys / 420 groups / 419 explicitly source-linked. All eight modules reconcile exactly: no missing/extra declaration names, count mismatches or stale line references. Rules 48–53 remain **Partial**. Year/holiday/extension matrices, service/remedy alternatives, source/Gazette page-image proof and independent practitioner review remain open.


## Rule 49 current/historical record branch correction and Rule 57 provenance reconciliation — 1 January 2027

**Prior validated head:** 763cc486768e49b193f13e57e6f62cde0be39179; full eight-module Lean run #1679 passed for that head. Its 40-court-day Rule49 record-lapse route was labelled as 2026/current, despite the repository's admitted GN R.6975/2025 source baseline recording deletion of former Rule49(7)(c)–(d), effective 30 January 2026. That version-label defect is now corrected.

- Current Rule49(7)(a) has a distinct contract: an accepted hearing-date application with ready record copies uses the e-Justice route when operational or three registrar copies plus two respondent copies when unavailable; non-ready record acceptance requires registrar acceptance and either a written agreement or affidavit explaining omission and stating that condonation will be sought.
- The previous 40-court-day record-filing/service and other-party lapse-order logic is preserved under Rule49Pre30Jan2026 identifiers and explicitly marked historical. It is not composed into the current Rule49CivilAppealCurrent2026 contract.
- Added five declaration-level entries (record-acceptance facts, predicate, projection theorem and two fixtures) and positive/negative tests for e-Justice, offline copies, written agreement, affidavit/condonation, missing copies and missing late-acceptance authority.
- Reconciled 12 pre-existing Rule57 candidate/qualification declarations that had been present in Lean but omitted from the provenance ledger. Their source-linked section now records relief-specific candidate particulars and the professional-qualification/practicability condition.
- The exact inventory is **4,877 declaration occurrences / 4,875 unique declaration keys / 421 module-section groups / 420 explicitly source-linked groups**, with duplicate provenance rows removed and all line references refreshed against eight modules.

**Validation:** run #1679 validates only the preceding code head. The current changes require a fresh full Lean build and unfinished-proof/axiom guard, then Pages provenance/source/browser validation on the resulting docs commit. Rules49 and 57 remain **Partial**; the version correction does not close every Rule49 clause, amendment source, page-image issue or independent practitioner review.


### Provenance-gate correction for the Rule 49 split — 1 January 2027

Pages run #3224 passed JavaScript, Rule/form index, navigation/accessibility, public-guide and interactive-control checks, then failed at the declaration-provenance gate because the two new Rule 49 source-reference lines were plain paths rather than Markdown links. The declaration content itself was not rejected. The references now link directly to the supplied Rule 49 transcription and the repository's GN R.6975/2025 current-version baseline. A superseded empty Rule49(7)(a)/(d) provenance stub was removed; the declarations now have one current or historical source-linked home. Inventory remains 4,877 occurrences / 4,875 unique keys, across 420 groups (419 explicitly source-linked). Lean run #1680 is still pending for the code head; a new Pages run is required against this corrected provenance commit.


### Lean correction: Rule 49 current record acceptance executable contract — 1 January 2027

Run #1680 exposed that proposition-valued Rule 49(7)(a) event fields could not support executable branching/decidability. The current record-acceptance facts are now Boolean, the route predicate and accepted-application aggregate are Boolean, and a theorem projects the route requirement from an accepted compliant application. Six executable witnesses cover e-Justice, offline 3/2 copies, written agreement for late delivery, affidavit/condonation intention, missing offline service copies, and absence of a valid late-acceptance basis. The legal branches were retained; the event-state representation now matches the repository's executable date-test convention.

The refreshed provenance has been checked against all eight Lean modules: **4,878 declaration occurrences / 4,876 unique keys / 420 module-section groups / 419 explicitly source-linked groups**. Declaration names, multiplicities and line references match exactly; all Rule-specific groups carry a Markdown source link. Run #1680 is a failed intermediate attempt and is not treated as validation. The Boolean correction and provenance are committed in the next code/documentation head and require a new full eight-module Lean run, unfinished-proof/axiom guard and Pages provenance/source/browser run.


## Rule 55(1)/(3) endorsement correction and Rule 56 integration boundary — 1 January 2027

**Code head:** 120cf21ffbefa31bd66e8174f5d3f71e163cf52c.

- Found and corrected an overbroad Rule55(1) Attorney-General/deputy witness exception. The former predicate used an OR that let that exception waive Rule55(3)'s general requirement that all Circuit Court process be endorsed by the person suing it out. The shared Rule55(3) process-formality predicate now requires date-of-issue, issuing-officer signature, general endorsement and sheriff direction. The AG exception is no longer a substitute for endorsement.
- Updated the positive AG-witness route to retain general endorsement and added a negative regression rejecting the route when the general endorsement is absent.
- Eight Rule55 subrules remain separately represented. Rule56's police-service route remains optional, and its criminal cross-application remains limited to Rule39 subrules (16)–(19) and (21).
- Full eight-module Lean build passed in run #1682 (https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53199059287). Pages run #3227 failed only on the stale Rule55 declaration line map: Rule55SummonsProcessCompliant is now source line 20513 rather than inventory line 20508. The exact eight-module provenance refresh is committed in this documentation tranche; Pages provenance/source/browser validation must pass against the refreshed head.
- No new Lean declarations were added by this semantic correction; inventory stays at 4,878 occurrences / 4,876 unique keys / 420 groups / 419 source-linked groups. Rule55 and Rule56 remain Partial pending Rule56 integrated wrapper, full source/version and independent review.


## Rule 56 integrated criminal-service and evidence-extension contract — 1 January 2027

**Code head:** 4e816f7cf53bb464921b9b59fcc5d8f8f471672b.

- Police-officer service is still optional; when selected, the record must concern a criminal proceeding, involve a process/document under Rule54 or Rule55, and use a section329-qualified police officer.
- The Rule56(2) criminal application flag is now explicitly joined to the shared CriminalRule39Extension record. The criminal-proceeding flags and the Rule39-extension-applied flags must agree on both sides.
- The five-subrule enum/list remains exactly Rule39(16)–(19) and (21); the integrated contract does not add or subtract any Rule39 subrule.
- Added six declarations in CriminalAndTariffModels and positive/negative examples for the criminal no-police-service route, valid police service, non-criminal selected police service, and mismatched extension flags.
- Provenance is refreshed against all eight Lean modules: **4,884 declaration occurrences / 4,882 unique keys / 420 groups / 419 source-linked groups**, no missing/extra names or stale line references.
- Rule55 correction code passed full Lean run #1682; the Rule56 integrated code head is awaiting full eight-module Lean run #1683. The updated Pages provenance/source/browser pipeline will run after committing the corresponding inventory and audit updates.

Rules55–56 remain **Partial**; this batch closes the component-linking gap, not Gazette/version and independent-review requirements.


## Rule 56 integrated validation record — 1 January 2027

The integrated Rule56 criminal-service/evidence-extension contract at code head 4e816f7cf53bb464921b9b59fcc5d8f8f471672b passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1683](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53199878217). The complete documentation/provenance update at head fd7c4837538725062343f4d06fd76296d63f08c9 passed Pages [run #3229](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53200162090), including the source, provenance and browser gates. The all-module provenance inventory reconciles exactly at 4,884 occurrences / 4,882 unique keys / 420 groups / 419 source-linked groups. Rules55–56 remain Partial for source/version proof and independent review.


## Rule 58 default-remedy correction and Rules 59–61 translation/interpreter integration — 1 January 2027

**Rule58 code head:** `cd580023232e184512fd2fd143fc325c6da81e0a`  
**Rules59–61 corrected code head:** `dffa28aaa7b54d6f291bbd0dff483150ee52555d`

- **Rule58(5):** corrected the two statutory failure routes. A no-particulars bar requires actual expiry of the stated particulars deadline and due delivery of the interpleader notice and accompanying affidavit; the separate route requires delivered particulars and actual failure to appear in court in support. Positive/negative fixtures distinguish deadline expiry, due service, no/late particulars and post-delivery nonappearance.
- **Rule59(4)(a):** the prescribed oath/affirmation must state the translator's full name; a negative witness rejects omission.
- **Rule60(1):** a sworn translation must actually be produced, accompany the document and be certified. The cross-Rule contract requires the certifying translator to satisfy Rule59 admission/enrolment and the document language pair to be within the admitted scope. Negative tests reject no production, unadmitted translator and mismatched language pair.
- **Rule60(3):** the alternative-translation route remains independent of Rule59 admission where no sworn translation is used; no-sworn-translator and interests-of-justice/expense/inconvenience/delay grounds remain conditional and the court's power remains discretionary.
- **Rule61(1)–(3):** the integrated service predicate links the not-sufficiently-understood evidence trigger to actual interpreter employment and competent, faithfully sworn interpretation. It retains the Rule61(2) discretionary inquiry gate and Rule61(3) costs allocation, with positive/negative tests for service, competence, no-trigger/no-service, party expense and court-directed allocation.
- Four new declarations were added to the Rule59–61 provenance group. The refreshed eight-module inventory is 4,888 declarations / 4,886 unique declaration keys / 420 provenance groups / 419 source-linked groups. All existing RuleSpecificModels line references were regenerated (1,070 updated); exact name, multiplicity and line comparison now passes across all eight modules.

**Validation:** Rule58 code head `cd580023232e184512fd2fd143fc325c6da81e0a` passed full eight-module Lean run #1685. Rules59–61 head `dffa28aaa7b54d6f291bbd0dff483150ee52555d` corrected two errors from failed run #1686 (Rule60 projection result and Rule61 comment syntax); corrected full build #1687 is in progress. Pages/provenance/source/browser validation follows this documentation commit. Rules58–61 remain **Partial**.


## Rule62 exhibit exception and Rules64/64A archive-date computation — 1 January 2027

**Code head:** a7bb7d3550ce7d7e1c28d75469345ba8d032c2ec.

- **Rule62(2):** the 2026 e-Justice filing/bundle contract now expressly records whether the document is an exhibit or facsimile. Legibility and print/paper standards are enforced only for non-exhibits/non-facsimiles, preserving the source exception. New positive/negative fixtures cover the exception, non-exhibit legibility, additional-judge copies, PDF/non-PDF conversion agreement and original retention, represented-respondent affidavit details, public file-access route and service-desk support.
- **Rule64:** replaced reliance on an unsupported elapsed-three-years flag with a Gregorian anniversary resolver from the date of the last document filed. The date-consistency predicate forces the retained procedural flag to agree with the computed result.
- **Rule64A:** added a separate Gregorian 30-year anniversary from disposal of the criminal case and a consistency gate tying the transfer trigger to that date.
- Eight date structures/functions plus three projection theorems have been added; the Rule62 e-Justice fixture adds one declaration, 12 new declarations overall. Eight calendar witnesses cover before/on anniversaries, leap-day month-end clamping, strict same-day rejection and invalid input dates.
- The date helper requires a caller-supplied MonthEndPolicy; because the supplied Rules do not specify leap-day month-end treatment, the model does not pick a legal convention. The Archives Act remains an opaque dependency; no external statutory text is imported.

**Inventory:** 4,900 declarations across eight Lean modules, 4,898 unique declaration keys, 420 provenance groups and 419 explicitly source-linked groups. All RuleSpecificModels provenance references have been regenerated; exact name, multiplicity and line checks pass.

**Validation:** Rules59–61 passed the full eight-module Lean build in run #1688 for 62f84f568b287e14c490c0177c5712999e9a83e3. The combined Rule62/64/64A code head a7bb7d3550ce7d7e1c28d75469345ba8d032c2ec is under integrated Lean run #1690. Pages/provenance/source/browser validation follows the updated documentation commit. Rules62, 64 and 64A remain Partial.


## Rules 69–70 reservation and taxation-calendar correction — 2 January 2027

A source-to-model review found an endpoint defect in the Rule 69(4) reservation-fee calendar: the prior court-day difference counted the set-down date itself, although the tariff measures days **before** set-down. The resolver now excludes both the cancellation date (trigger) and set-down date (endpoint), counting only intervening court days under Rule 1. This prevents same-day and next-court-day cancellations from being misclassified as one/two days before set-down. Four anonymous Lean regressions cover same-day, adjacent-court-day, two intervening court days, and a Friday-to-Monday interval.

The same batch adds Rule 70(3C) inclusive seasonal-boundary regressions: 15 January remains within the restricted period, while 16 January is outside it. Existing Rule 70(3B)–(4) date-window and notice models are unchanged. Controlling text is limited to `Uniform-Rules-of-Court.md` Rule 69(4) and Rule 70(3C), read with the supplied Rule 1 definition of court days; no external authority is used.

Implementation commits: `e2dd8da55f7eb7f1a60554fc640b7629690e134c` (Rule 69 endpoint correction) and `29b1b9b264b1c97123bcedd25e566fe5f1ae3db6` (Rule 70 seasonal boundary regressions). The integrated Lean run triggered by the second commit must be checked before validation is claimed. Rules 69–70 and M4 remain Partial: tariff clause/version reconciliation, source image verification, remaining discretion/exception branches and independent practitioner review are still outstanding.


**Validation repair note — 2 January 2027:** the first integrated Lean attempt (#1696) correctly exposed seven stale Rule 69 calendar expectations that had counted the set-down date; those fixtures and the linked integrated witnesses have been recalculated to exclude the endpoint. The first provenance refresh also exposed that the register's 183 RuleSpecificModels grouping/source-link headings must be retained; the refresh was corrected by changing declaration line references in place rather than rebuilding the module section. The corrected Lean run #1698 and Pages run #3237 are the validation gates; no success is claimed until both finish successfully.


**Follow-up proof repair — 2 January 2027:** Lean run #1698 exposed four integrated reservation-fee witnesses whose local `hcount` proofs still used the pre-correction endpoint-inclusive values. Those witnesses have now been recalculated to match the endpoint-exclusive resolver. The corrected code head is `cc03f03c0334ff6f95b4371739f2885c197e983f`; provenance line references are refreshed at `f22c578a8cd46c20ea1f42f68bbaeba9f5a0e530`. The subsequent Lean and Pages runs are the acceptance gates; earlier failed runs remain failures and are not counted as validation.


## Rule 65 and provenance acceptance — 2 January 2027

**Rule 65 implementation:** five textual requirements represented in the predicate; seven direct positive/negative witnesses plus two integrated witnesses; prospective residence restriction is dated from 1 December 2020. This is model/fixture coverage, not full Rule acceptance: original Gazette image/version proof, appointment-register and inter-registrar operational evidence, full independent clause review and independent practitioner review remain open.

**Rule 68A proof repair:** the first build after the Rule 65 batch exposed an over-deep conjunction projection in the Rule 68A clock-hour fee theorem. The theorem now projects the equality from the correct final conjunct. The eight-module Lean build passed in run #1803 on c15fafcef07761e26490a97ffe7b9324a8cb7607.

**Provenance correction:** Pages run #3540 exposed a missing rule68ARegressionFixture provenance row; the next pass exposed stale duplicate declaration line references because the refresh routine had not updated every occurrence of repeated declarations. The inventory was rebuilt against the exact eight-module checker semantics, preserving duplicate occurrences and all provenance groups. Final register: **4,990 declaration occurrences / 4,988 unique keys**, with exact declaration multiplicity and line references. Pages run #3542 passed all steps, including provenance, legal-source consistency and Playwright browser acceptance, on ea09edc8042c380d4f6b2af4a40ca98d893b23a7.

**Measured M4 work item — Rule 65:** clause representation 5/5 (100%); direct witnesses 7/7 (100%); integrated witnesses 2/2 (100%); full Rule acceptance 0/1 (0%) because source/version, operational and independent-review gates remain outstanding. No milestone-level percentage is inferred from this clause-specific work item.


## Rule 65 semantic decomposition — 2 January 2027

The Rule 65 model has been corrected at the semantic level, not merely renamed. The former record incorrectly made commissioner status, enrolment entitlement and registrar transmission caller-supplied preconditions to appointment compliance. The revised model derives High Court commissioner status and every-other-Division enrolment entitlement from a valid appointment. It separates the registrar's own transmission obligation into a distinct record requiring names, addresses and delivery to every other Division's registrars. The prospective residence restriction remains date-derived from the 1 December 2020 substitution commencement.

**Measured implementation:** 5/5 textual requirements represented; 6/6 appointment/date examples; 4/4 registrar-duty examples; 2/2 derived-consequence examples; 2/2 integrated examples; 3/3 theorems. Total direct examples across two modules: 14/14. Rule-specific declarations: 10, indexed in the 50-declaration Rule 63–67A provenance group. Full Rule acceptance remains 0/1 until source/version proof, appointment-record authentication, operational registry evidence and independent review are complete.

**Validation:** the full eight-module Lean build passed in run #1808 on code head d082e36a397885dde403ac352bf7e041c115a90a. Provenance at 8d9a8c46794bb6fa7b8e79073dcca0044309d1c3 reconciles 4,996 declaration occurrences / 4,994 unique keys. Pages validation for the new semantic model and refreshed documentation is pending.


## Rule 67 current court-fee model — 2 January 2027

Added a typed claim model for the operative fee items in the supplied Rule 67 transcription: R2.00 per registrar certificate on certified copies (item 67(b)) and R2.20 per A4 photocopy page or part of a registrar-made order (item 67(c)(i)). Item 67(a) is explicitly marked repealed; item 67(c)(ii) is explicitly marked omitted. Claimed amounts are derived from integer counts of chargeable units rather than caller-selected rates. Added three item-status witnesses, three positive quantity examples, four negative under-/overcharge examples and two arithmetic theorems. Rule 67 audit: 10/10 declarations indexed; 10/10 examples and proofs represented in the formalisation; full Rule acceptance remains 0/1 pending Gazette page-image/version proof, full clause audit, registrar workflow evidence and independent review.

Implementation: 90704af887c160f1c360378b2988b915d51030f1. Provenance: 5a89b444908d5ba58a6a33e4e9405c9d4788e61f; exact current inventory 5,006 declaration occurrences / 5,004 unique keys across eight modules. Lean run #1809 and Pages run after the latest provenance/documentation commits are the acceptance gates; no success is claimed until they complete.


**Rule 67 validation closure — 2 January 2027:** full eight-module Lean build passed in run #1809 on code commit 90704af887c160f1c360378b2988b915d51030f1. Provenance, source consistency, static-site checks and Playwright browser acceptance passed in Pages run #3559 on documentation head 05759c7f746cc41b866e6712af72354822dbcd3a. Rule 67 implementation evidence is recorded as 10/10 declarations, 3/3 item-status witnesses, 3/3 positive examples, 4/4 negative examples and 2/2 arithmetic theorems. This does not close Rule 67's primary Gazette/version or independent-review gates.
