# Rule 16A — submissions by an amicus curiae: clause-closure and source-proof audit

**Audit date:** 29 December 2026  
**Controlling source:** `Uniform-Rules-of-Court.md`, Rule 16A(1)–(9), lines 1500–1557.  
**Source boundary:** only the Rule 16A transcription and its insertion annotation are used. The constitutional/national-legislation qualification in subrule (2) is retained as a named source condition only; no external legislative content is imported.

## Clause-by-clause closure register

| Clause | Source requirement | Model disposition / outstanding work |
|---|---|---|
| 16A(1)(a)–(b) | Person raising constitutional issue in application/action gives Registrar notice when relevant affidavit/pleading is filed; notice clearly and succinctly describes issue | Existing notice model covers trigger, timing and content. |
| 16A(1)(c)–(d) | Registrar forthwith posts notice on designated board, stamps posting date and keeps notice posted for 20 days | Existing model covers board, stamp and 20-day period. “Forthwith” remains qualitative; no invented numeric deadline. |
| 16A(2) | Interested party may be admitted with written consent of all parties no later than 20 days after first constitutional-issue affidavit/pleading; written terms and conditions; subject to named national-legislation and Rules qualification | Existing consent route models all-party written consent, 20-day window and written terms. The external-legislation qualification remains opaque. |
| 16A(3) | Written consent lodged with Registrar within five days of being obtained; amicus complies with agreed written-argument filing times | Existing consent model. Add exact day-five boundary witness. |
| 16A(4) | Court may amend agreed terms and conditions | New explicit `courtAmendsAgreedTerms` field and proof that amendment presupposes written terms agreed under (2). |
| 16A(5) | If interested party is unable to obtain written consent, may apply within five days after expiry of the 20-day period | Corrected contested route to require inability to obtain consent, not merely absence of consent. Add 20-day expiry plus five-day boundary witnesses. |
| 16A(6)(a)–(c) | Application describes interest; states submissions, relevance, assistance to court and difference from other parties; served on all parties | Existing contested-application fields cover all requirements. |
| 16A(7)(a)–(b) | Party wishing to oppose files answering affidavit within five days of service; affidavit clearly and succinctly states opposition grounds | Existing opposition predicate; add day-five/day-six boundary tests. |
| 16A(8) | Court may refuse or grant admission on terms it determines | Existing court-control field records determination; consider separating grant/refusal and terms if needed for complete state-space coverage. |
| 16A(9) | Court may dispense with any Rule 16A requirement in interests of justice | Existing dispensing power. It must remain discretionary and not be mistaken for automatic exemption. |

## Executable corrections

- The contested-admission gateway now requires `unableToObtainWrittenConsent`, rather than merely `noWrittenConsentObtained`. This preserves the express condition in subrule (5).
- The model now records the court's power to amend agreed terms under subrule (4), separately from its admission/dispensing powers.
- Added theorems prove that the contested route is conditioned on inability to obtain consent and that amended terms must be terms agreed in writing.

## Source/version proof boundary

Rule 16A is annotated as inserted by GNR 849 in G. 21499, effective 25 September 2000. This annotation does not itself provide Gazette page-image proof or historical-version text. No external source has been introduced. The Constitution/national-legislation qualification in subrule (2) is not treated as authority to import those instruments' substantive contents.

## Acceptance gates

1. Complete exact 20-day and five-day boundary witnesses for consent, lodging, contested application and opposition.
2. Test the registrar's “forthwith” posting duty without inventing a numeric threshold.
3. Separate the court's grant/refusal, terms-amendment and interests-of-justice dispensing powers.
4. Verify the 16A(2) opaque external-legislation qualification remains non-substantive in this model.
5. Integrated Lean build, exact declaration provenance, Pages/source consistency and independent review.

**Status: Partial.** The consent-failure trigger and terms-amendment power have been corrected; temporal boundary coverage and source/version proof remain open.
