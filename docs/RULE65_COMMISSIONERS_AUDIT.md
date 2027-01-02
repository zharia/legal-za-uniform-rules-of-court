# Rule 65 — Commissioners of the Court audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 65, including the substitution annotation for GN R.1157, GG 43856, effective 1 December 2020.  
**Source boundary:** This audit uses only the Rule 65 text and amendment information already included in the repository. It does not import the contents of the Legal Practice Act or any external instrument.

## Clause disposition

| Textual requirement | Model disposition | Executable evidence | Remaining qualification |
|---|---|---|---|
| A person must be duly appointed by a Division as commissioner for taking affidavits outside the Republic | `Rule65AppointmentCompliant` requires appointment by a Division for that exact purpose and a valid Gregorian appointment date | Positive pre-/post-commencement witnesses; negative missing-appointment witness | Appointment instrument and appointment-record evidence are not modelled |
| By virtue of appointment, the person becomes a commissioner of the High Court | Derived predicate `Rule65CommissionerOfHighCourtByAppointment`; not an independently caller-asserted Boolean | `rule65_appointment_confers_high_court_commissioner_status` | The theorem proves the encoded consequence; it does not authenticate an appointment instrument |
| The appointee is entitled to enrolment by the registrar of every other Division | Derived predicate `Rule65EnrolmentEntitlementInEveryOtherDivision` follows from the compliant appointment | `rule65_appointment_confers_enrolment_entitlement_in_every_other_division` | Actual enrolment and registry execution records are not modelled |
| Each Division's registrar must transmit the names and addresses of its appointees to all other Divisions' registrars | Separate `Rule65RegistrarTransmission` record and `Rule65RegistrarTransmissionCompliant` predicate; names, addresses and all-recipient transmission are independent mandatory components | One positive and three negative witnesses | The record is a per-registrar contract; a live nine-Division delivery ledger is not represented |
| No person residing within the Republic shall *hereafter* be appointed | Prospective restriction applied from the substitution's commencement, 1 December 2020 | Pre-commencement resident accepted; commencement-day and post-commencement resident rejected; post-commencement non-resident accepted; invalid date rejected; general theorem | No retrospective disqualification is inferred for a valid appointment made before commencement |

## Date semantics

The former predicate prohibited every Republic-resident commissioner, irrespective of appointment date, and therefore over-read the prospective word “hereafter”. The revised appointment model compares the appointment date with the Rule 65 substitution commencement date (1 December 2020). It requires a valid Gregorian date, an appointment for the stated extra-territorial affidavit-taking purpose, and compliance with the prospective residence bar. A Republic-resident appointee appointed before commencement remains admissible; a resident appointment on or after commencement is rejected.

The registrar transmission obligation is modelled separately. Failure by a registrar to transmit names, addresses or the transmission to every other Division does not erase the appointee's status or entitlement conferred by a valid appointment.

## Acceptance witnesses and proofs

- **Appointment/date examples:** 6 direct examples — pre-commencement resident appointment accepted; commencement-day resident appointment rejected; post-commencement non-resident appointment accepted; post-commencement resident appointment rejected; invalid Gregorian date rejected; appointment outside the permitted purpose rejected.
- **Registrar examples:** 4 direct examples — complete transmission accepted; missing names rejected; missing addresses rejected; failure to transmit to all other Division registrars rejected.
- **Derived-consequence examples:** 2 direct examples demonstrate that a compliant appointment entails High Court commissioner status and enrolment entitlement.
- **Integrated examples:** 2 cross-module examples cover a post-commencement resident rejection and non-resident acceptance.
- **Proofs:** 2 appointment-consequence theorems and 1 general prospective-residence theorem.

**Measured Rule 65 implementation:** 5/5 textual requirements represented (100%); 14/14 direct examples across the two Lean modules (100%); 3/3 theorems (100%); 10 Rule-specific declarations (100% indexed in the Rule 63–67A provenance group).

## Remaining Rule 65 acceptance work

Rule 65 is **not accepted as a complete Rule**. Outstanding items:

1. Verify the original GN R.1157 Gazette page image and exact substitution/version chain using source material already included in the repository; if absent, record the primary-source gap rather than importing outside semantic authority.
2. Authenticate actual appointment-record requirements and any appointment register evidence available in the repository.
3. Design and validate an operational per-Division registrar transmission ledger, with traceable names, addresses, recipient Divisions, transmission dates and delivery evidence.
4. Complete independent clause-by-clause review against the permitted in-repository source.
5. Obtain independent South African High Court practitioner review.

## Change and validation record

Code commits: `0a5350fe3c926feda927a89129af8ed4c1bc6cd8`, `f08f599a56c8191d602f677cb63fd2e45934b3b8`, `83eaf6d9a1da2cb3f7dfbec6724024cb19b56f6e`, `c0cfbcce316abc74d1340da7911a2dced70c19e8`, `bbd8dc8e4dd4489177bdf7f4ea506b736adb21da`, `f3c1cd8dd9310b26f5cd5ebd5131fa357b5060a1`, `c15fafcef07761e26490a97ffe7b9324a8cb7607`, `87c7b9806d8a16962e15369fc984e2a38d3ce933`, `dacf603218fb0ffb9d49fcc90300c64840c499dd`, `fa8ff013bcf4f613c390299b73433f5792617d23`, `40c852b5d51e67a283bf662765eccca9657b99bc`, `fa8ff013bcf4f613c390299b73433f5792617d23`, and final Rule 65 refinement `d082e36a397885dde403ac352bf7e041c115a90a`.

The Rule 65 semantic decomposition passed the full eight-module Lean build in run #1808 on `d082e36a397885dde403ac352bf7e041c115a90a`; Pages run #3552 passed the corresponding documentation/provenance/source/browser checks. The subsequent Rule 67 increment passed the full eight-module Lean build in run #1809 on `90704af887c160f1c360378b2988b915d51030f1`; the refreshed provenance and documentation passed Pages run #3559 on `05759c7f746cc41b866e6712af72354822dbcd3a`. Current provenance inventory: 5,006 declaration occurrences across eight modules (5,004 unique keys).
