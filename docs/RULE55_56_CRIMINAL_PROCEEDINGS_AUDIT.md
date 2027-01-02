# Rules 55–56 — Circuit Court criminal process and general criminal provisions

**Audit date:** 1 January 2027  
**Status:** Partial  
**Source boundary:** the controlling text and annotations in Uniform-Rules-of-Court.md:5387–5446; statutory references not reproduced in that corpus remain opaque.

## Rule 55 — eight-subrule Circuit Court process

The current model represents: (1) summons process for accused or witnesses, issuer eligibility, issue before a circuit date is appointed, and the AG/deputy witness exception; (2) arrest-and-bail process issued by the district magistrate or a judge; (3) all Circuit Court process dated on issue, signed by the issuing officer, endorsed by the person suing it out and directed to the sheriff; (4) registrar transmission to the sheriff of the closing list of criminal execution warrants; (5) the Provincial Division's permission to issue execution process to a party after the Circuit Court record is deposited with the Provincial registrar; (6) sheriff delivery of fine particulars and a completed warrant when a contempt fine remains unpaid; (7) immediate closing return for each circuit town, including party names, amounts, imposition date, warrant-delivery date where a warrant was delivered, remission extent and paid-without-warrant status; and (8) district-clerk duties in a Circuit Court district comprising more than one magisterial district.

### Corrected Rule 55(1)/(3) interaction

The former summons predicate used the Attorney-General/deputy witness exception as an alternative to the process endorsement field. This was too broad. Rule55(1)'s exception concerns endorsement/formal issue by or on behalf of the Attorney-General for that witness process. Rule55(3) separately directs that all Circuit Court process be endorsed by the person suing it out. The shared process predicate now requires general endorsement unconditionally, including on the AG/deputy witness route. The AG-specific exception is not used to waive that separate requirement.

A positive witness exercises the AG/deputy witness route while retaining general endorsement. A negative witness rejects AG/deputy witness process when that general endorsement is absent. The shared predicate also continues to require date, signature and direction to the sheriff. The new issuer matrix accepts all four authorised issuer branches (Provincial registrar, Circuit Court registrar, magistrates' court clerk where no Circuit Court registrar is present, and clerk to a judge where no Circuit Court registrar is present) and rejects both fallback clerks when a Circuit Court registrar is present. Four separate negative witnesses reject missing date, issuing-officer signature, general endorsement or sheriff direction. Arrest-and-bail process accepts magistrate/judge issue and rejects an unqualified issuer.

All eight Rule 55 subrules now have positive/negative operational witnesses. Rules 55(4)–(8) specifically test warrant-list transmission on court closure; execution-process permission only after record deposit; unpaid-fine particulars and warrant delivery; the immediate circuit-town return and its required fields (including the conditional warrant-delivery date); and the multi-magisterial-district clerk duty. Missing party names and missing warrant-delivery date when a warrant was delivered are rejected. **Remaining Rule55 work:** exact source/version/Gazette proof and independent practitioner review.

## Rule 56 — general criminal proceedings

The Rule56 model keeps police-officer service optional. Where selected, the proceeding must be criminal, the process/document must be one governed by Rule54 or Rule55 and the server must be a police officer within section329. Rule56(2) enumerates exactly Rule39 subrules (16)–(19) and (21) for criminal proceedings.

A new integrated contract in CriminalAndTariffModels joins RuleSpecificModels' criminal-scope and Rule39-application flags to the shared CriminalRule39Extension record. The paired criminal-proceeding flags and applied-extension flags must agree. Positive cases cover criminal proceedings with police service not selected and a valid selected police-service route. Negative cases reject selected police service outside criminal-proceeding scope and mismatched Rule39-extension flags.

**Remaining Rule56 work:** confirm the five-subrule set stays exact under the admitted current source; audit conditional criminal application of each included Rule39 provision; Gazette/current-version proof and independent review.

## Validation boundary

The endorsement correction is in code head 120cf21ffbefa31bd66e8174f5d3f71e163cf52c. Full eight-module Lean build passed in run #1682 (https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/53199059287). The recalculated all-module provenance is committed with this audit/matrix update. Pages run #3227 failed at the stale Rule55 line entry before the refresh; the refreshed provenance now includes the exact Rule55 declaration lines and six Rule56 integration declarations. The next Pages/source/browser run must pass on the resulting documentation head. Rule55 correction Lean #1682 passed; Rule56 Lean #1683 is pending. Rules55–56 remain Partial.


## Rule 55 issuer and process-formality regression — 2 January 2027

Added a reusable process fixture and 14 direct Lean examples: all four permitted issuer routes; both negative fallback cases where a Circuit Court registrar is present; the AG/deputy witness exception with and without Rule 55(3) general endorsement; separate rejection of missing issue-date, issuer signature, general endorsement and sheriff direction; and positive/negative magistrate-or-judge arrest-and-bail issue. The model's issuer fallback is now tested against the exact place-of-sitting condition in Rule 55(1). The remaining Rule 55 open work is narrowed to execution/fine-return field completeness, source/version and independent review.

Code commit `1efb825a23c087864a1c2cdd342c423e9ae6cb94`; provenance refresh `01fff5fff2a224b9e81a198bc7f1f4015ac62556`. Lean and Pages validation pending.


## Rule 55(4)–(8) execution and return matrix — 2 January 2027

Added 11 positive/negative witnesses for the remaining operational clauses: close-of-court warrant-list transmission; Provincial Division execution-process permission after record deposit; sheriff delivery of unpaid-fine particulars/warrant; complete immediate circuit-town fine return; conditional inclusion of warrant-delivery date where a warrant was delivered; and clerk duties within each magisterial district of a multi-district circuit. Together with the prior 14 issuer/formality/arrest tests, all eight Rule 55 subrules now have direct operational witness coverage. This does not establish the accuracy of the underlying source/version interpretation or Gazette history.

Code commit `47a8a2acb81debb1a8192d3a07c6f386b496ebc7`; provenance refresh `b63dcca83e8300ed1ef5aca6f0d90e0c2bcf9987`. Lean and Pages validation pending.
