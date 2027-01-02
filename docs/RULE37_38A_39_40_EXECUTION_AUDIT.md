# Rules 37–40 — pre-trial conference, referee referral, trial sequence and indigent assistance

**Audit date:** 1 January 2027  
**Status:** Partial  
**Source boundary:** supplied \`Uniform-Rules-of-Court.md\` text only. No external case law, commentary or unprovided statutory text is used as a premise.

## Rule 37 — pre-trial conference

The current RuleSpecificModels layer covers the trial-date-notice discovery route, non-managed plaintiff/defendant conference timetable, Registrar resolution of conference-arrangement disagreement, preparation list, conference minutes, Rule 37(6)(a)–(l) content, judge conference, costs/advocate-fee restriction, deviation and pre-trial direction amendment.

The latest correction makes the Rule 37(8) gates independent and conditional:
- a party directed to attend personally must be made available personally;
- a judge direction without formal application requires party consent, must be given at the conference or afterwards, and must promote effective conclusion;
- condonation is subject to that direction/consent/effective-conclusion gate;
- a settlement reaction may not be disclosed to the judge unless the judge and all parties consent, even when no conference trigger is present;
- plaintiff-prepared judge-conference minutes must be signed and filed within five days or the longer period determined by the judge.

Rule 37(10) deviation requires an in-chambers judge order made without hearing the parties. Rule 37(11) amendment requires an existing pre-trial direction and must occur before trial commences. The advocate-fee exception is identified as Rule 37(8)(a), not a nonexistent “8A” subrule.

**Remaining:** all six Rule 37 and both Rule 37B date functions now have month-end, cross-year, leap-day and Easter/public-holiday positive boundary witnesses plus invalid-date rejection, exhaustive agenda/minutes field negatives, all judicial direction and special-costs alternatives, Rule 37A case-management interactions and source/amendment proof.

## Rule 38A — referral to referee

The base referral model represents civil-proceeding and all-party written-consent requirements, referee identity/address/expertise/rates, issues and materials, proposed powers/timeframe, court confirmation of powers, reasons and suitability submissions, referee consent/availability/expertise, and remuneration agreement or court-fixation route.

An explicit decision wrapper now distinguishes the court's choice to refer from the referral's prerequisites: an actual referral order implies the complete referral contract; a complete contract does not oblige the court to refer. Positive and negative cases cover the complete contract, missing written consent and a no-referral decision.

**Remaining:** individual negative cases for every field, report preparation/delivery/objection/remuneration interactions, permitted amendments and source/version proof.

## Rule 39 — trial

The model represents non-appearance and absolution, opening/closing addresses, reply limits, burden/onus, split-onus sequencing, third-party/counterclaim evidence order, witness/advocate limits, record and transcript, transfer, procedure variation and costs. Onus changes require an opening application and argument, and a later change requires a prior ruling. Existing cases cover plaintiff-reply scope and one-advocate limits.

**Remaining:** exhaustive witness and address order, re-examination/recall alternatives, evidentiary and record/transcript remedies, judicial discretion/costs edges, source/version proof and independent review.

## Rule 40 — legal assistance to indigent persons

The models cover natural-person/no-legal-aid eligibility, changed-circumstance continuation and notice, registrar referral after financial qualification, means/merits inquiry, nominated advocate actual service, replacement only after original inability and request with replacement actual service, R640,000 means/property threshold, fee-free process affidavit/statement/certificate, indigent headings, roster rotation where possible, practitioner withdrawal/settlement subject to judge leave, opponent on-notice challenge and costs distribution.

The integrated Rule40(7) costs gate now permits ordinary attorney/advocate fees only where costs are awarded to the indigent litigant; it preserves the sheriff-first and taxed-practitioner-fee sequence with pro-rata allocation only where the available fund is insufficient.

**Remaining:** full negative coverage of continuation/objection and opponent application outcomes, replacement/rotation edge conditions, taxed fee and shortfall arithmetic, cross-rule termination/withdrawal and permitted-source amendment proof.

## Integrated validation

The Rule40 actual-acting/service-chain tranche passed the eight-module Lean build and unfinished-proof guard in [run #1622](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53152075375). The combined Rule 37/38A conference/referral batch passed the same integrated build and guard in [run #1623](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53152340188), code head \`614db8b72dac08047bb1601b889721fd3a92090c\`.

The declaration provenance inventory reconciles against all eight Lean modules: 4,765 declarations, 4,763 unique declaration keys, 412 module/section groups and 411 with explicit source links; no missing/extra names, duplicate-count mismatches or stale line references. Rules 37–40 remain **Partial**. Compilation and inventory consistency do not establish complete legal interpretation, Gazette/page-image proof or independent practitioner review.


## Rule 37/37B invalid-date rejection — 2 January 2027

Added invalid-date rejection witnesses for all six computed Rule 37 deadlines (post-trial-notice discovery, plaintiff and defendant fallback conference notices, conference latest date, pre-trial documents and minutes) and both Rule 37B deadlines (24-month set-down and registrar's 30-court-day notice). All eight reject 30 February 2027. Positive calendar boundary coverage for every clock remains outstanding. Code commit: `1c00c61fdf34a031a5644803505fdecc75777ffe`; integrated Lean validation pending.


## Rule 37/37B complete calendar matrix — 2 January 2027

Added 32 positive date witnesses across all eight computed Rule 37/37B functions. The six Rule 37 clocks (15-day post-trial discovery, 10-day plaintiff notice, 30-day defendant fallback, 30-day conference lead, 10-day pre-trial document delivery and 25-day minutes) and the Rule 37B 24-month set-down / 30-court-day registrar notice functions are each tested from 28 January 2027, 17 December 2026, 28 February 2028 and 17 March 2027. These represent month-end, year rollover, leap-year and Easter/public-holiday crossing cases. Together with the eight invalid-date rejections, all eight computed functions now have 40 targeted calendar examples. Code commit: `94c107afbad967c0e01a237a064dd7f7662ae872`; integrated Lean validation pending.


## Rule 38 invalid-date coverage — 2 January 2027

Added invalid trigger-date rejection for all four Rule 38 computed deadlines: witness-document lodgement, registrar notice of availability, thing-location response and inspection notice. Each rejects 30 February 2027. All four Rule38 deadline functions now have month-end, cross-year, leap-day and Easter/public-holiday positive boundaries in addition to invalid-date rejection. Full clause/source review remains open. Code commit: `3d3e1615e8c8e5a633e85eedc36770e113c261c9`; integrated Lean validation pending.


## Rule 38 complete date matrix — 2 January 2027

Added 16 positive calendar examples across all four Rule 38 computed deadlines, covering 10/5-court-day document/thing lodgement, availability, location and inspection notice periods. Each resolver is tested at month-end, year rollover, leap-day and Easter/public-holiday boundaries; four invalid-date rejections remain alongside these tests. Code commit: `515eee8b91028871f8db01575d3146bcfde1629a`; integrated Lean validation pending.
