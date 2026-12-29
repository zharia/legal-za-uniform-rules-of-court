# Rule 18 — Rules relating to pleading generally: clause-by-clause formalisation and source-proof audit

**Status:** Partial — substantial predicate coverage exists; the signature exclusivity defect has been corrected and regression-tested in the Lean source; other clause-specific adversarial evidence remains incomplete.  
**Permitted source:** `Uniform-Rules-of-Court.md`, Rule 18, lines 1634–1720, including only the amendment annotations printed with the Rule. No other legal source is admitted by this audit.

## Source boundary

This audit uses only the repository's supplied Rule 18 consolidation and the amendment annotations printed beside subrules (1), (4), (5), (6), (8), (9) and (10), together with the insertion annotations for (11) and (12). Named legislation and other Rules appearing in the text are retained only as opaque statutory/rule cross-references; their contents are not imported.

## Clause register

| Provision | Source requirement | Existing formalisation | Closure assessment |
|---|---|---|---|
| 18(1) | Combined summons and pleadings other than summons require advocate and attorney signatures; a qualifying right-of-appearance attorney signs alone; personally litigating party signs | `Rule18SignatureCompliant` distinguishes combined/other pleading, joint signature, right-of-appearance attorney and personal signature | Corrected in Lean: mutually exclusive joint advocate/attorney, sole qualifying right-of-appearance attorney and personally acting party routes; regression examples reject joint signature on the sole-attorney route and accept the exclusive route. Remaining source/interpretation review is open |
| 18(2) | Action title, parties and registrar-assigned number at head; reasonably possible abbreviation where parties numerous/title lengthy | Existing title/number and conditional abbreviation fields | Partial: add negative witnesses for missing title/number and failure to abbreviate when reasonably possible |
| 18(3) | Consecutively numbered paragraphs/subparagraphs, each as nearly as possible a distinct averment | Existing numbering/distinct-averment fields | Partial: add independent negative witnesses; retain "as nearly as possible" as qualified standard, not absolute logical separability |
| 18(4) | Clear, concise material facts with sufficient particularity to enable reply | Existing material-facts and reply-particularity fields | Partial: add independent failures and do not substitute evidence/legal argument for material facts |
| 18(5) | Denial of fact in preceding pleading must answer point of substance, not be evasive | Existing conditional denial field | Partial: add negative witness for evasive denial and vacuous case where no denial is made |
| 18(6) | Contract relied on: state written/oral and when, where, by whom concluded; if written, annex true copy or relied-on part | Contract nature, conclusion time, place and parties now have separate fields; written-copy condition remains separate | Partial: current single conclusion-particulars proposition should be decomposed into written/oral nature, time, place and parties; test each omission independently |
| 18(7) | No need to state circumstances from which alleged implied term can be inferred | Existing constant `Rule18ImpliedTermCircumstancesRequired = False` and theorem | Represented, but add a pleading fixture demonstrating an implied-term allegation remains compliant when inference circumstances are omitted |
| 18(8) | Divorce claim/reconvention: where time, date, place or persons are relevant/involved, give details | Existing relevance and details fields | Partial: test each relevant dimension independently and ensure irrelevant/inapplicable details are not made mandatory |
| 18(9) | Out-of-community divorce asset division/transfer/forfeiture claim: state grounds of entitlement | Existing claim-trigger and grounds fields | Partial: add negative witness for missing grounds and ensure the duty is conditional on the specified marriage/property-relief class |
| 18(10) chapeau | Damages set out so defendant can reasonably assess quantum | Existing damages quantum-particularity field | Partial: add negative witness for inadequate quantum particulars |
| 18(10), personal injury proviso | Date of birth, nature/extent of injuries, nature/effects/duration of disability; practicable itemised particulars for medical expenses, pain/suffering, earning disability, amenities and disfigurement | Existing fields and conditional practicability gates | Partial: add independent omission witnesses for each mandatory core item and each practicable subcategory; do not require impracticable particulars |
| 18(11) | Death damages: date of birth of deceased and each person claiming damages | Existing deceased birth-date field plus `allClaimantsDateOfBirthStated`, a universal proposition covering every claimant | Partial: claimant field must represent every claimant, not merely one claimant; add multiple-claimant coverage or mark unresolved |
| 18(12) | Failure to comply with any Rule 18 provision makes pleading an irregular step; opponent may act under Rule 30 | Existing disjunction across four aggregate compliance predicates and theorem | Material coverage gap: current irregular-step definition is only as exhaustive as its aggregate predicates; ensure every subrule is included, then test Rule 30 route without modelling relief as automatic |

## Model defects and semantic cautions

1. **Signature exclusivity — corrected:** `Rule18SignatureCompliant` now rejects simultaneous selection of the joint advocate/attorney and sole right-of-appearance attorney routes, and rejects mixing either represented route with personal signature. Positive/negative regression examples are included. This proves exclusivity of the encoded routes, not the underlying qualification of an attorney under the named external Act, which remains an opaque cross-reference under the source restriction.
2. **Contract particulars — decomposed:** the model now separates whether the contract's nature, conclusion time, conclusion place and contracting parties are stated; the written-contract true-copy condition remains independent. The existing implication theorem returns all four required particulars. Independent negative witnesses for each omission remain open.
3. **Death claim plurality — represented abstractly:** the field is now `allClaimantsDateOfBirthStated`, making the requirement apply to every claimant rather than one unnamed claimant. The model does not yet enumerate claimant identities or test an empty/multiple claimant collection; that remains a precision limitation.
4. **Rule 18(12) exhaustiveness:** the irregular-step predicate currently aggregates general, contract, divorce and damages predicates. The audit must establish that every requirement in 18(1)–(11) is represented in those aggregates before the consequence can be treated as exhaustive.
5. The exception in 18(7) is a negative pleading obligation: the model must not require inference circumstances. It does not establish that an implied term exists.

## Required acceptance evidence

- [x] Mutually exclusive signature routes: joint advocate/attorney; sole qualifying right-of-appearance attorney; personally acting party; summons excluded (Lean regression examples added; integrated Lean build and unfinished-proof/axiom guard passed in [#52618619503](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52618619503)).
- [x] Decompose contract nature, conclusion time, conclusion place and parties into independent fields; preserve written-copy condition separately.
- [ ] Add negative witnesses for each missing contract field and missing true copy.
- [x] Rename the claimant birth-date requirement to `allClaimantsDateOfBirthStated`, applying it to every claimant.
- [ ] Replace the universal proposition with an enumerated claimant collection and test multiple/empty claimant cases.
- [ ] Clause-specific positive/negative tests for 18(2)–(10), including each practicability-conditioned damages head.
- [ ] Prove 18(12) covers every failure under 18(1)–(11), and that Rule 30 is an available route rather than an automatic substantive remedy.
- [ ] Refresh provenance and exact declaration-count guard after any Lean change; run integrated Lean, unfinished-proof/axiom and Pages/source-consistency workflows.
- [ ] Independent clause-by-clause legal review against the permitted source transcription and its printed annotations.

**Source-proof disposition:** transcription and printed amendment annotations reviewed. Original Gazette page-image proof and a complete historical/current version chain are not demonstrated by this audit. Rule 18 remains **Partial**.
