# Rule 68A — Non-criminal intermediary tariff audit

**Audit date:** 2 January 2027  
**Controlling in-repository text:** `Uniform-Rules-of-Court.md`, Rule 68A, with the substituted paragraphs identified as GN R.6230, GG 52750, effective 4 July 2025.  
**Source boundary:** The model and this audit use only the Rule 68A transcription and amendment annotation already present in the repository. Public Service rates remain opaque where the permitted source text refers to rates “prescribed from time to time”.

## Clause disposition

| Clause | Required condition | Model disposition |
|---|---|---|
| Opening scope | Intermediary appointed under section 37A(1), appearing in non-criminal proceedings, not in full-time State employment | All three opening-scope conditions are required by appearance, transport and subsistence predicates; negative witnesses reject criminal proceedings, missing section 37A(1) appointment and full-time State employment; Public Service rates remain opaque |
| 68A(1)(a) | R210 per hour or part, capped at R1,680 per day | Exact integer-cent daily fee is calculated and capped |
| 68A(1)(b) | Count from the beginning of the required appearance hour to the end of the hour in which excused | Replaced caller-supplied hour count with a derived clock-hour block calculation |
| 68A(2)(a)(i) | Public transport: least expensive fare along shortest route for each actually and necessarily taken journey | Requires an actually and necessarily taken journey specifically between court and the intermediary's residence or place of business; positive/negative route and journey tests |
| 68A(2)(a)(ii) | Private transport: Public Service allowance, capped at the 1551–1750 cc band | Allowance-rate and engine-band conditions are explicit |
| 68A(2)(b) | Parking/tolls: satisfactory proof must be produced to the Registrar or Taxing Master, with reasonable actual expense | Typed recipient is restricted to Registrar or Taxing Master; proof, reasonableness and actual/necessary journey are required |
| 68A(2) proviso | If residence and business are at different locations, use the closer location or a court-directed alternative | Explicit conditional location-selection gate |
| 68A(3)(a)(i) | Absence of 24 hours or longer: Public Service subsistence allowance | Requires an absence both actual and obligatory for intermediary service; claimed distance must be actually travelled; threshold selects the prescribed-rate branch |
| 68A(3)(a)(ii) | Absence shorter than 24 hours: reasonable actual expenses with necessary corroborative documents, either as prescribed for the Public Service or to the satisfaction of the Registrar/Taxing Master | Typed document route is restricted to Public Service prescribed documents, Registrar satisfaction or Taxing Master satisfaction |
| 68A(3)(b) | Allowance payable for the full absence period | Full-period claim condition |
| 68A(3)(c) | Add 24 hours for each 600 km or part thereof travelled | Derived ceiling division; no caller-supplied travel-time assertion |
| 68A(3)(d) | No allowance where fare includes meals and accommodation | Explicit exclusion |

## Clock-hour calculation correction

The former model accepted `hoursOrPartAppearedInCourt` as an input. That could undercount the source's clock-hour rule. For example, a required appearance at 09:15 and excusal at 10:05 spans only 50 elapsed minutes, but the tariff counts from the beginning of the 09:00 hour through the end of the 10:00 hour: **two chargeable hours**, not one.

The new `rule68AClockHourBlocks` function derives the count from minute-of-day inputs:
`floor(excusalMinute / 60) + 1 - floor(requiredMinute / 60)`.
It rejects reversed times and values outside the same-day minute range. The per-day amount is then `min(blocks × R210, R1,680)`. The model deliberately represents one daily appearance interval; separate daily records are required for a multi-day appearance so that the daily cap is not silently treated as a multi-day cap.

## Executable acceptance evidence

- 09:15–10:05 derives **2 hours** and R420.
- 09:00–09:59 derives **1 hour**.
- 09:00–10:00 derives **2 hours**.
- 09:00–17:00 derives 9 hours but the payable daily fee remains capped at R1,680.
- A claimed R210 for 09:59–10:00 is rejected because the source clock-hour rule requires 2 blocks.
- Reversed and out-of-range time inputs are rejected.
- Parking/toll claims now carry a typed proof recipient; positive examples accept the Registrar and Taxing Master, while a missing recipient is rejected. Short-absence subsistence claims now carry one of three typed documentation routes: Public Service prescribed, Registrar satisfaction or Taxing Master satisfaction. Positive cases cover all three; documents without a valid route are rejected.
- Existing transport and subsistence regressions remain: mutually exclusive transport modes, actual/necessary journey, least-cost public transport, private-vehicle ceiling, closer-location rule, 24-hour threshold, full absence, 600 km increments, actual travel evidence and meals/accommodation exclusion.

## Quantitative disposition

- Textual clause markers: **12/12 represented (100%)**.
- Predicate regression coverage: **34/34** (appearance 6/6, transport 14/14, subsistence 14/14).
- Derived arithmetic: **2/2** exact clock-hour function boundaries and **4/4** travel-distance allowance boundaries (0, 1, 600 and 601 km).
- Adversarial negatives explicitly cover criminal scope, missing appointment, full-time State employment, non-court/residence/business route, absence not obligatory for intermediary service, and unsupported claimed travel distance.
- Rule 68A acceptance milestone: **not accepted**. Gazette page-image/version proof, rate evidence where it exists in the permitted corpus, exhaustive independent review and practitioner review remain open.

## Change record

Code: `ece64e3d3ae2093e1da74759f1626c1e789efa85` (clock-hour calculation), `7683a71028b3f15deb2c6f44facca6a175154166` (declaration scanner alignment), `5c4763b97b46ec9013aff4bf00df203a08909c76` (exact-boundary witnesses), `7e21b267608fe8bb30c90f890775b298039a3f76` (non-criminal scope gate), `7246c962474c40c79856fb606c8298a5135f7563` (global scope, journey endpoint, obligatory absence and distance evidence), `4dbb9b47d363e5b91077f7d1cc55ab3c7622fdc3` (additional transport/scope witnesses) and `531be0f64665d233bc222bf43c9d10ca1c66c6c3` (proof projection and witness placement repair).  
Latest provenance group reconciliation before recipient/document-route refinement: `41a4aa2b0f17f8c84ca7ff97cf2937d8620a3471`; after refinement, provenance commit `aa4e71029b1e0e073c859ac5ceb215a373d6d871` records **5,036 declaration occurrences / 5,034 unique declaration keys**. The integrated eight-module Lean build and unfinished-proof/axiom guard passed in [run #1824](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53348808655) on code head `531be0f64665d233bc222bf43c9d10ca1c66c6c3`. The complete Pages pipeline passed in [run #3597](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53348876913) on provenance head `41a4aa2b0f17f8c84ca7ff97cf2937d8620a3471`, including provenance, legal-source consistency and browser acceptance. The earlier #1822/#1823 failures are retained as failed attempts; #1824 is the passing correction. Rule 68A remains unaccepted pending Gazette page-image/version proof, permitted-corpus rate reconciliation, operational claim workflow, exhaustive independent review and practitioner review. The proof-recipient/document-route refinement is in code commits `2f62f11afa4d7961a46c1e4303d7c7ea327a0b72` and `a89c8a0a148dc4c12d3670e80bc9f34d5eedc976`; Lean/Pages validation for this refinement is pending.
