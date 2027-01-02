# High Court main and local seat register

**Research cut-off:** 19 December 2026  
**Legal basis:** Superior Courts Act 10 of 2013, section 6(3), and Government Notice 7648, Government Gazette 54935, 2 July 2026, effective 1 July 2026.  
**Status:** 16/16 main/local seat identities and structured Column D boundary summaries recorded from GN 7648/2026; independent proofreading, geospatial boundary data, circuit courts, per-seat directive applicability, operational arrangements and local calendars remain open.

## Controlling rule

GN 7648 determines the areas under the jurisdiction of the main and local seats of all nine Divisions, effective 1 July 2026. Its Schedule assigns the area to the seat in Columns B and C and describes that area in Column D. It also withdraws the prior jurisdiction notices for Limpopo, Gauteng/North West and Mpumalanga identified in paragraph 1(a)–(c). The instrument's transitional provision preserves the old treatment for matters already placed on the trial roll but not concluded before commencement.

**Primary source:** [GN 7648/2026, Government Gazette 54935, pp. 3–10 (official DOJ PDF)](https://justice.gov.za/legislation/notices/2026/20260702-gg54935gon7648-SupCourts-Jurisdiction.pdf).  
**General court structure reference:** [Department of Justice — Courts in South Africa](https://www.justice.gov.za/about/sa-courts.html). Its seat list still displays Lephalale as a Limpopo local seat; that entry is superseded by GN 7648's express withdrawal of GN 1266/2015 and the current Schedule, which names Thohoyandou as the Limpopo local seat. Do not use the stale webpage entry to select a seat or determine jurisdiction.

## Canonical seat inventory

The following is the current main/local seat inventory established by the 2026 Gazette Schedule. Names are normalised to current place names where the Gazette uses an older spelling; the Gazette spelling is retained in the source note.

| Division | Seat | Type | Gazette page(s) | Current source disposition |
|---|---|---|---:|---|
| Eastern Cape | Makhanda | Main | 4 | Current main seat; proposed relocation to Bhisho is not treated as operative |
| Eastern Cape | Bhisho (Gazette: Bisho) | Local | 4 | Current local seat |
| Eastern Cape | Gqeberha | Local | 5 | Current local seat; Gazette uses Gqeberha |
| Eastern Cape | Mthatha | Local | 5 | Current local seat |
| Free State | Bloemfontein | Main | 6 | Current main seat; no local seat listed in the Schedule |
| Gauteng | Pretoria | Main | 6 | Current main seat |
| Gauteng | Johannesburg | Local | 7 | Current local seat |
| KwaZulu-Natal | Pietermaritzburg | Main | 7–8 | Current main seat |
| KwaZulu-Natal | Durban | Local | 8 | Current local seat |
| Limpopo | Polokwane | Main | 8 | Current main seat |
| Limpopo | Thohoyandou | Local | 8 | Current local seat; supersedes Lephalale |
| Mpumalanga | Mbombela | Main | 8–9 | Current main seat |
| Mpumalanga | Middelburg | Local | 9 | Current local seat |
| Northern Cape | Kimberley | Main | 9 | Current main seat; no local seat listed in the Schedule |
| North West | Mahikeng | Main | 9–10 | Current main seat; no local seat listed in the Schedule |
| Western Cape | Cape Town | Main | 10 | Current main seat; no local seat listed in the Schedule |

**Inventory count:** 9 main seats and 7 local seats (16 seat records across 9 Divisions). The canonical identities, Division mapping, Schedule page references, 9/7/9 counts and uniqueness are also formalised in `lean/LocalDivisionDirectiveModels.lean` under `GN7648Seat2026`.

## Independent current-directory cross-check

The Judiciary's [Annual Judiciary Report 2025/2026, pp. 5–6](https://www.judiciary.org.za/phocadownload/Judiciary-Annual-Report/Annual%20Judiciary%20Report%202025-2026.pdf#page=13) independently lists the nine Divisions and their main/local seats, including Bhisho, Gqeberha, Mthatha, Johannesburg, Durban, Thohoyandou and Middelburg. It corroborates the current 16-seat inventory, although GN 7648/2026 remains the controlling source for territorial jurisdiction and the effective-date transition.

The [Office of the Chief Justice court-directory page](https://www.ocj.gov.za/about/sa-courts.html) still lists Lephalale as a Limpopo local seat alongside Thohoyandou. That entry conflicts with the later GN 7648/2026 withdrawal and current Schedule. The OCJ directory is therefore stale on this legal-status point; its Lephalale row must not be used as proof of a current High Court local seat.

## Seat boundaries and transitional treatment

The structured Column D transcription for all 16 seats is now recorded in [HIGH_COURT_SEAT_BOUNDARIES_2026.md](HIGH_COURT_SEAT_BOUNDARIES_2026.md), with printed Gazette page references and the principal district/sub-district allocations and express exclusions. The digest is not a certified geospatial boundary engine; exact boundary geometry, later amendments and circuit districts remain open. For legal selection of a seat, use the Gazette Schedule rather than geographic proximity or an old division-wide description.

GN 7648 paragraph 2 provides a transitional rule for proceedings already placed on the trial roll but not concluded before commencement: those proceedings must be concluded as if the notice had not been published. Any historical or current case-routing model must preserve this transition.

## Do not conflate seats, circuits and proposed future seats

### Circuit courts

Circuit courts are not local seats. The Department of Justice describes them as courts established by a Judge President through Gazette notice, with a circuit district and scheduled sittings. They require a separate instrument-level inventory: circuit identity, establishing/altering Gazette, territorial scope, sitting places/dates and applicable local practice. They are deliberately excluded from the 16-seat count above.

### Proposed Phase 2 local seats

The Minister's 9 June 2026 statement describes the following as a phased-in Phase 2 programme requiring new court construction or expansion of existing magistrates' courts:

| Division | Proposed locality | Treatment in this register |
|---|---|---|
| Gauteng | Palm Ridge | Proposed additional local seat; not counted as a designated High Court local seat by GN 7648 |
| Free State | Welkom | Proposed additional local seat; not counted as designated |
| North West | Rustenburg | Proposed additional local seat; not counted as designated |
| Northern Cape | Upington | Proposed additional local seat; not counted as designated |
| Western Cape | Thembalethu | Proposed additional local seat; not counted as designated |

The same statement says the proposed relocation of the Eastern Cape main seat from Makhanda to Bhisho remained subject to consultation. Accordingly, Makhanda remains the main seat in the operative 2026 Gazette Schedule. A proposed court near Kempton Park is described as a separate initiative and is not treated as a designated local seat.

**Source:** [Ministerial statement on rationalisation, 9 June 2026](https://justice.gov.za/m_speeches/2026/20260609-Rationalisation-Reports-Min.html). Phase 2 proposals must be promoted to operative status only on verification of the relevant Gazette notice and commencement.

## Work still required

- [x] Produce a structured Column D boundary transcription for all 16 main/local seats from the Gazette page images (see HIGH_COURT_SEAT_BOUNDARIES_2026.md). [ ] Independently proofread the structured transcription and build a validated district/sub-district boundary dataset.
- [ ] Identify every division-specific practice direction, manual, circular, Court Online instrument and local form applicable to each of the 16 seats.
- [ ] Determine whether any instrument applies division-wide, to one seat, to a class of proceedings or only during a specified rollout phase.
- [ ] Build a separate circuit-court register from each establishing/amending Gazette notice.
- [ ] Reconcile seat-specific term, recess, motion, trial and urgent-roll calendars.
- [ ] Audit the Court Online/Caselines operational status and filing channels by seat and date.
- [ ] Monitor Phase 2 proposals and any later Gazette notices; do not treat a ministerial announcement as a seat-establishing instrument.
- [ ] Re-run local procedure and deadline tests against the seat and transition data.

## Source notes

- GN 7648/2026, GG 54935, 2 July 2026: paragraphs 1–2 and Schedule, pp. 3–10. Effective 1 July 2026.
- Superior Courts Act 10 of 2013, section 6(3): statutory authority for determining Division and local-seat jurisdiction.
- Department of Justice, Courts in South Africa: useful official directory, but its Lephalale entry is stale against the later GN 7648 instrument.
- Ministerial statement, 9 June 2026: distinguishes Phase 1 gazetted jurisdiction changes from Phase 2 infrastructure/local-seat proposals.
