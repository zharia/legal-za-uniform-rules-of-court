# Rule 25 — Replication and plea in reconvention: clause-by-clause formalisation and source-proof audit

**Status:** Partial — the 15-day initial response, 10-day reconvention replication and 10-day further-pleading clocks now use the shared Gregorian court-day engine. Bare-joinder, issue-joined/closed, denial effect, Rule 22 dependency and customary designation are represented. Full branch and countermodel evidence remains open.  
**Permitted sources:** `Uniform-Rules-of-Court.md`, Rule 25, lines 1941–1969, Rule 1, lines 310–357, Rule 26, lines 1970–1983 (for the pleading-only seasonal exclusion), and only amendment annotations printed in those source transcriptions. No other legal authority is admitted.

## Source boundary

Rule 25(1) carries inline substitutions by GNR 2021, GNR 2164 and GNR 2642. Rule 25(4) and (5) carry inline substitutions by GNR 2164 and GNR 2642. The references to Rule 22 and Rule 29(b) are internal cross-references to the supplied Uniform Rules transcription. Their contents are not imported from outside the documented corpus.

## Clause register

| Provision | Source requirement | Canonical model | Closure assessment |
|---|---|---|---|
| 25(1) | Within 15 days after service of plea, where necessary, deliver replication and plea to any claim in reconvention; plea to reconvention must comply with Rule 22 | `Rule25InitialResponseCompliant` | 15-court-day Gregorian deadline; replication and reconvention plea necessity are separate; Rule 22 compliance is explicit. |
| 25(2) | No replication or subsequent pleading is necessary where it would be mere joinder of issue or bare denial; issue deemed joined and pleadings closed under Rule 29(b) | `Rule25BareJoinderNeedsNoReplication`, `Rule25IssueJoinedAndPleadingsClosed` | No-necessity effect, issue joined and closure condition are explicit; Rule 29(b) remains an internal supplied proposition. |
| 25(3) | Where joinder of issue is used, it denies every material allegation not specifically dealt with | `Rule25JoinderOfIssueCompliant` | Explicit conditional denial consequence. |
| 25(4) | Plaintiff in reconvention may deliver replication in reconvention within 10 days after plea in reconvention, subject to (2) | `Rule25FurtherPleadingCompliant` | Optional replication, when delivered, is limited to 10 court days; bare-joinder exception remains separate. |
| 25(5) | Further pleadings may be delivered within 10 days after previous pleading by opposite party and must use customary designation | `Rule25FurtherPleadingCompliant` | Deadline and customary-name condition are explicit. |

## Executable evidence

- Initial response: fifteenth court day after plea service is accepted; sixteenth is rejected.
- All Rule 25 pleading-delivery clocks apply Rule 26's inclusive 16 December–15 January exclusion; a 10 December 2026 trigger pauses over the vacation and resumes after 15 January.
- Reconvention replication: 10-court-day period is executable.
- Further pleading: 10-court-day limit is executable.
- Bare joinder/bare denial makes replication, further pleading and reconvention replication unnecessary.
- If joinder of issue is used, all material allegations not specifically dealt with are treated as denied.
- A plea to a claim in reconvention must be delivered where required and must comply with the Rule 22 predicate.
- A further pleading must use its customary designation.

## Semantic cautions and remaining closure work

1. The model distinguishes necessary pleadings from optional pleadings and applies a deadline to each pleading actually delivered. It does not infer necessity from the content of a real pleading.
2. The Rule 29(b) closure condition is supplied as an internal cross-reference; the separate Rule 29 model contains its own closure sequence.
3. Rule 22 compliance is a supplied predicate from the canonical Rule 22 model; Rule 25 does not duplicate the substantive plea rules.
4. The shared calendar engine uses Rule 1 court days, Rule 26's inclusive seasonal exclusion and the repository's public-holiday data. Its source completeness and every calendar edge case remain outstanding.
5. Inline amendment annotations do not establish original Gazette page-image proof or a complete historical version chain.

## Acceptance evidence still required

- [x] Add separate 15/16-day and 10/11-day boundaries plus invalid-date witnesses for each Rule 25(1), (4) and (5) trigger.
- [x] Add negative witnesses for missing necessary replication, missing plea to reconvention, failure of Rule 22 compliance, missing customary designation and a bare-joinder case that improperly requires replication.
- [x] Add positive and negative tests linking Rule 25(2) closure to the supplied Rule 29(b) closure predicate.
- [x] Add per-allegation joinder-of-issue witnesses for dealt-with and undealt-with material allegations.
- [x] Add month-end, cross-year, leap-year and public-holiday boundary fixtures across the 15-day and both 10-day Rule 25 clocks.
- [ ] Independently verify every shared holiday input against source material directly indexed in the repository's source documentation.
- [ ] Complete Gazette page-image and historical-version proof only from instruments directly included in the repository source documentation.
- [ ] Run integrated Lean, unfinished-proof/axiom, provenance-count, Pages/source-consistency and browser checks; record exact successful runs.

**Source-proof disposition:** Rule 25 and Rule 1 transcriptions and inline annotations have been reviewed. Rule 25 remains **Partial** pending the listed adversarial, calendar and version-proof work.


## Per-allegation joinder-of-issue model — 31 December 2026

Added `Rule25MaterialAllegationTreatment` and a detailed list predicate. Each material allegation marked as not specifically dealt with must be denied by the joinder of issue; an allegation specifically dealt with is not burdened by that default-denial condition. The detailed predicate is paired with the existing aggregate Rule 25 joinder predicate, and positive, negative and no-joinder cases are executable. The implementation passed the full Lean build in run #52955648817. Rule 25 remains Partial pending further trigger/necessity and source/version evidence.

## Rule 25 integrated response and closure suite — 31 December 2026

Added a reusable replication-sequence fixture and positive/negative witnesses for the 15-day initial response, necessary replication, plea to reconvention, Rule 22 compliance of that plea, 10-day replication-in-reconvention and further-pleading windows, and customary designation. A separate bare-joinder fixture proves that no replication/further pleading is required and that issue/pleadings close only when the supplied Rule 29(b) condition is satisfied. The per-allegation Rule 25 model is now tested in conjunction with the existing sequence predicate. Additional calendar cases cover month-end, leap-day and invalid-date boundaries. The batch is committed in `51614c1e70c7461da04573e87d51071b527f95f9`; integrated Lean validation is pending.


**Validation:** the integrated Rule 25 response/closure suite passed the full Lean build and unfinished-proof guard in [run #52959381276](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/52959381276) for commit `51614c1e70c7461da04573e87d51071b527f95f9`. The batch includes positive/negative initial-response and further-pleading routes, Rule 22 compliance for a plea to reconvention, bare-joinder/Rule 29(b) closure, and combined per-allegation joinder. The declaration inventory is now 4,110; provenance was regenerated in `015ef6b093c1d0d1b8f5734fb8212024353c4df6`, with fresh Pages validation pending.


## Rule 25 clock boundary expansion — 2 January 2027

Added invalid-date regressions for each of Rule 25(1), (4) and (5). Added month-end boundary pairs for all three clocks (28 January to 18/19 February for the 15-day period; 28 January to 11/12 February for each 10-day period). Added leap-day-crossing boundary pairs for all three clocks (28 February 2028 to 20/22 March for the 15-day period; 28 February to 13/14 March for each 10-day period), retaining the 21 March public-holiday exclusion. Existing March 2027 tests cover Human Rights Day, Good Friday and Family Day for both ten-day periods. The 10/11 and 15/16 direct Rule25CourtDaysElapsed pairs remain in place. No external holiday source was added during this batch; the source completeness check remains open.

