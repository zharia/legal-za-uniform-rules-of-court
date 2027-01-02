# Rules 58–61 — interpleader, sworn translators, translations and interpretation

**Audit date:** 1 January 2027  
**Disposition:** Partial  
**Source boundary:** only the admitted Rules transcription and its amendment annotations at \`Uniform-Rules-of-Court.md:5648–5810\`. No outside legal premise is imported.

## Rule 58(5): claimant default and bar

The model distinguishes the two statutory failure routes. A claimant who fails to deliver particulars may be barred only after the stated deadline expires and only where the interpleader notice and accompanying affidavit were duly delivered. A claimant who delivers particulars but fails to appear in court in support is a separate default route; the model no longer approximates that route as a generic lack of appearance.

Positive and negative fixtures reject a bar before deadline expiry, a bar without due delivery of notice/affidavit, and a bar where claimant particulars were delivered on time and the claimant did appear. A valid no-particulars route requires deadline expiry; the separate appearance route requires delivered particulars and actual failure to appear. Full Rule58 subrule/source/version and actual calendar-boundary proof remain open.

## Rule 59(1)–(4): sworn translator admission and oath

The prescribed oath/affirmation in subrule (4)(a) begins with the translator's full name. The model now makes that a mandatory field in addition to admission capacity, faithful/correct translation, language direction, subscription and judicial endorsement. A negative witness rejects an oath that omits the full name.

Remaining work: finite/typed language-pair inventory; every certificate/alternative competency branch; timing of oath, commencement of functions, registrar notification and circulation; exact amendment/source-page version reconciliation; independent practitioner review.

## Rule 60(1)–(3): sworn translation and alternative admission

Rule60(1)'s sworn route now requires an accompanying translation that has actually been produced and certified correct. New \`Rule60TranslationWithRule59TranslatorCompliant\` connects that route to a translator admitted/enrolled under Rule59 and requires the relevant document language pair to fall within the translator's admission. Tests reject a missing produced translation, an unadmitted purported sworn translator and a language pair outside the admission.

Rule60(3)'s alternative route is deliberately not made dependent on Rule59 admission when no sworn translation is used. It still requires actual judicial admission, the no-sworn-translator or interests-of-justice/expense/inconvenience/delay ground, and a competent person who certifies correctness. The court's power remains discretionary; a qualifying ground does not compel admission.

The alternative grounds are now tested independently. One positive witness admits a competent, correct alternative translator on the interests-of-justice-not-required plus expense/inconvenience/delay route without relying on unavailability of a sworn translator. Negative witnesses reject that route when the expense/inconvenience/delay condition is absent or the alternative translator is not competent. The existing no-sworn-translator route remains independently tested. These are three additional executable witnesses; the source interpretation and evidentiary interaction remain subject to clause-level review.

Remaining work: reconcile the exact phrasing and scope of both alternative grounds against the supplied Rule 60 text, all translation/admissibility interactions, amendment/source version and independent review.

## Rule 61(1)–(3): interpreter service, inquiry discretion and costs

The integrated service contract joins three distinct subrules. Where evidence is not sufficiently understood by the court, a party or its representative, the interpreter service must actually be used and the interpreter must be competent in the languages concerned and sworn to interpret faithfully. The separate Rule61(2) competence/integrity inquiry is not turned into a mandatory step: the court may inquire where expedient or on a party's reasonable request. Rule61(3)'s costs-in-the-cause default and the official-language/representative-request party-expense proviso remain subject to the court's power to direct otherwise.

Positive/negative fixtures test the need-to-service trigger, competency/oath, no-trigger/no-service state, party-expense branch and court-directed alternative allocation.

Remaining work: refine the three distinct understanding actors, pre-employment inquiry timing and evidence/competence records, test every cost allocation and court-direction branch, source/version audit and independent review.

## Validation record

- Rule58 code head \`cd580023232e184512fd2fd143fc325c6da81e0a\` passed the full eight-module Lean build and unfinished-proof/axiom guard in run #1685.
- Rules59–61 corrected implementation head \`dffa28aaa7b54d6f291bbd0dff483150ee52555d\` has full Lean run #1687 in progress. Failed intermediate run #1686 identified a stale Rule60 projection and nested Rule61 doc comment; both were corrected before #1687.
- The refreshed declaration/provenance inventory is 4,888 occurrences, 4,886 unique keys, 420 provenance groups and 419 explicitly source-linked groups. Names, multiplicities and line references match all eight Lean modules.
- Pages, source-consistency and browser checks have not yet been rerun for this documentation head.

Rules58–61 remain **Partial**. Compilation and provenance do not certify legal source completeness or substitute for independent review.


## Rule 60(3) independent alternative-ground regression — 2 January 2027

Added three Lean witnesses proving that the no-sworn-translator route is not a prerequisite to the distinct interests-of-justice/expense/inconvenience/delay route, and that the latter fails without its expense/inconvenience/delay condition or a competent alternative translator. The model still requires actual court admission and certification of correctness; it does not turn the court's discretion into a duty. Code commit 7dc1f1e03f930caf665fd31aaadf417faaf993e4; provenance line refresh f7bac6a8228c10cc1946c2c71a2fcce979f2164f. Lean and Pages validation pending.
