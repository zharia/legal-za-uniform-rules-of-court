# Rule 65 — Commissioners of the Court audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 65, including the substitution annotation for GN R.1157, GG 43856, effective 1 December 2020.  
**Source boundary:** This audit uses only the Rule 65 text and amendment information already included in the repository. It does not import the contents of the Legal Practice Act or any external instrument.

## Clause disposition

| Textual requirement | Model disposition | Executable evidence | Remaining qualification |
|---|---|---|---|
| A person must be duly appointed by a Division as commissioner for taking affidavits outside the Republic | Required appointment-scope fact in `Rule65ForeignCommissioner` | Integrated compliance predicate | Appointment instrument and appointment-record evidence are not modelled |
| By virtue of appointment, the person becomes a commissioner of the High Court | Represented as the legal consequence of the qualifying appointment | Compliance requires the appointment and enrolment-entitlement fields | The model is a rule predicate, not an appointment register |
| The appointee is entitled to enrolment by the registrar of every other Division | Required enrolment entitlement | Positive and negative tests | No actual registry workflow or proof-of-enrolment record |
| Each Division's registrar must transmit the appointees' names and addresses to registrars of all other Divisions | Required each-registrar transmission duty | Positive and negative tests | No operational inter-registrar delivery ledger |
| No person residing within the Republic shall *hereafter* be appointed | Implemented as a prospective restriction from the substitution's commencement, 1 December 2020 | Pre-commencement resident appointment accepted; appointment on commencement rejected; post-commencement resident appointment rejected by the same predicate | No retrospective disqualification is inferred for an appointment made before commencement |

## Date semantics

The former predicate prohibited any Republic-resident commissioner, irrespective of appointment date. That was too broad for the source's prospective word “hereafter”. The revised model adds the appointment date and the Rule 65 substitution commencement date (1 December 2020). It requires a valid Gregorian date and applies the residence prohibition only where the appointment date is on or after commencement. The date is compared through the shared Gregorian ordinal function; no procedural day-counting rule is introduced.

## Acceptance witnesses

1. **Pre-commencement resident appointment:** 30 November 2020 is accepted when the appointment, enrolment entitlement and registrar circulation conditions are satisfied.
2. **Commencement-day resident appointment:** 1 December 2020 is rejected.
3. **Missing registrar circulation:** a post-commencement non-resident appointment is rejected when inter-registrar name/address circulation is absent.
4. **Invalid appointment date:** 30 February 2027 is rejected.
5. The theorem `rule65_resident_commissioner_not_appointed_after_substitution` proves that a compliant appointment on or after commencement cannot be for a person residing within the Republic.

## Current disposition

- Clause requirements represented: **5/5 (100%)**.
- Direct positive/negative acceptance witnesses: **7/7 (100%)**.
- Date-boundary coverage: **2/2 key commencement boundaries** (day before and commencement day), plus invalid-date rejection.
- Rule-specific implementation declarations: **4** (`Rule65ForeignCommissioner`, `rule65SubstitutionCommencementDate`, `Rule65CommissionerEnrolmentCompliant`, and the prospective-residence theorem).
- Rule 65 milestone acceptance: **not accepted**. Gazette page-image/version chain, appointment/registry operational evidence, full independent clause review and independent South African practitioner review remain open.

## Change record

Code commits: `0a5350fe3c926feda927a89129af8ed4c1bc6cd8`, `f08f599a56c8191d602f677cb63fd2e45934b3b8`, `83eaf6d9a1da2cb3f7dfbec6724024cb19b56f6e`, `c0cfbcce316abc74d1340da7911a2dced70c19e8`, theorem repair `bbd8dc8e4dd4489177bdf7f4ea506b736adb21da` and integrated TrialAndRemedialModels fixture repair `f3c1cd8dd9310b26f5cd5ebd5131fa357b5060a1`.  
Final all-module provenance refresh: `ea09edc8042c380d4f6b2af4a40ca98d893b23a7` (4,990 declaration occurrences across eight modules; 4,988 unique declaration keys).  
Validation: full eight-module Lean build passed in run #1803 on `c15fafcef07761e26490a97ffe7b9324a8cb7607`; Pages provenance, source-consistency and browser acceptance passed in run #3542 on `ea09edc8042c380d4f6b2af4a40ca98d893b23a7`.
