# Rules 42 and 43 — order variation/rescission and matrimonial interim relief

**Audit date:** 1 January 2027  
**Status:** Partial  
**Source boundary:** only the current supplied Rule transcription and amendment annotations in \`Uniform-Rules-of-Court.md\` are legal premises.

## Rule 42 — separate grounds and notice stages

The model identifies the three Rule42(1) grounds: an order erroneously sought/granted in the absence of an affected party; ambiguity/patent error/omission with variation confined to that defect; and common mistake. It distinguishes the party-application route and its application notice to affected interests from the universal proposed-order notice stage. The latter remains required even where the court acts mero motu. An actual judicial decision/order is separately constrained by the eligible ground and both notice stages.

## Rule 43 — default and hearing-notice allocation

The model covers spouse and relief scope, Form17 sworn declaration, applicant's service address/email, sheriff service with the attorney-of-record alternative only where the respondent is represented, conditional respondent reply, automatic bar, registrar referral, hearing timetable, judicial evidence/disposition discretion and same-procedure variation.

Two additional implications make the hearing-notice allocation explicit:
- the respondent-default route requires that the respondent failed to deliver the required ten-day reply;
- where the respondent is not in default, the respondent must receive the prescribed ten-day hearing notice.
The applicant's hearing notice remains separately required; respondent default does not erase it.

## Remaining closure work

- Exhaustively test each Rule42 ground against each application/mero-motu route, the limited scope of error correction, affected-interest classes and the court's actual discretion.
- Complete Rule43 Form17 field-by-field current-source proof, conditional defence/reply fields, address/service alternatives, Rule6/Rule27 condonation interactions and all calendar boundary cases. Rule 43's two computed 10-court-day date functions now have month-end, year-rollover, leap-day and Easter/public-holiday boundary pairs plus invalid-date rejection.
- Test Rule43(5) "just and expeditious" purposes against the entire procedural model without converting discretion into automatic outcomes.
- Complete historical amendments, Gazette/page-image proof and cross-rule remedies, then obtain independent practitioner review.

## Validation boundary

The code head \`96132473621ed53f476959245ca775931b9b48ce\` passed the full eight-module Lean build and unfinished-proof/axiom guard in [run #1653](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53185692339). Rules42 and 43 remain **Partial**; no completeness claim is made.


## Rule 43 deadline boundary batch — 2 January 2027

Added eight positive boundary examples for the 10-court-day respondent reply expiry and backward hearing-notice lead time. Both are tested from 28 January 2027, 17 December 2026, 28 February 2028 and 17 March 2027, covering month-end, year rollover, leap-year and Easter/public-holiday sequences. Added invalid-date rejection for both functions. The Rule 42 model has no computed deadline function in this batch. Code commit: `f622ccb0609a5297b7c92e4ce81b60fba794c84f`; integrated Lean validation pending.
