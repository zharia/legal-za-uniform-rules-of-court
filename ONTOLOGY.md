# Canonical Ontology — South African Uniform Rules of Court

> **Status:** Source-derived domain ontology  
> **Primary authority:** `Uniform-Rules-of-Court.md`, converted from the supplied 180-page SAFLII PDF  
> **Base source version:** Rules stated to be updated to 4 July 2025; last reviewed for updates on 30 May 2025. **Current-law overlays:** GN R.6975/2025 (effective 30 January 2026), GN R.7531/2026 and GN R.7532/2026 (effective 3 July 2026), as listed in the versioned amendment ontology.  
> **Jurisdictional scope:** Rules regulating the conduct of proceedings of the Provincial and Local Divisions of the High Court of South Africa, as described by the source.

## 1. Purpose and modelling principles

This document defines the canonical vocabulary and conceptual structure for this repository. It is an ontology of the procedural domain represented by the supplied Uniform Rules of Court, not a general ontology of South African law.

The ontology distinguishes:

1. **Expressly defined concepts** — terms defined in Rule 1. Their meanings are controlled by the source wording and its qualification, “unless the context otherwise indicates”.
2. **Rule-established concepts** — procedural actors, artefacts, events, states and mechanisms expressly used or regulated by the Rules, but not separately defined in Rule 1.
3. **Derived relationships** — structural relationships inferred from how the Rules organise and connect those concepts. These are useful for modelling, but must not be misrepresented as verbatim statutory definitions.

The Rules and attached forms are the authority for this ontology. Where a concept is not defined or its relationship is not made clear by the source, the model must preserve that uncertainty rather than silently import a definition from another legal system or general legal knowledge.

## 2. Foundational concepts expressly defined by Rule 1

The following terms are the ontology's root vocabulary. The definitions below preserve the substance and boundaries of Rule 1.

| Canonical term | Source definition / meaning | Ontological kind |
|---|---|---|
| Act | The Superior Courts Act, 2013 (Act 10 of 2013). | Legal instrument |
| action | A proceeding commenced by summons. | Proceeding |
| advocate | A legal practitioner as defined, admitted and enrolled as such, under the Legal Practice Act, 2014 (Act 28 of 2014). | Legal practitioner |
| application | A proceeding commenced by notice of motion or other forms of applications provided for by Rule 6. | Proceeding |
| attorney | A legal practitioner as defined, admitted and enrolled as such, under the Legal Practice Act, 2014 (Act 28 of 2014). | Legal practitioner |
| combined summons | A summons with particulars of plaintiff's claim annexed thereto in terms of Rule 17(2). | Procedural document |
| court | In relation to civil matters, the High Court as referred to in section 6 of the Act. | Institution / adjudicative body |
| conventional method | Filing, service and lodging of hard-copy court processes, pleadings, notices or other documents, court-file administration and hearings in use before the e-Justice system operates. | Procedural method |
| court day | A day that is not a public holiday, Saturday or Sunday. Only court days are included when computing any period expressed in days under the Rules or fixed by court order. | Temporal unit / rule |
| deliver | To serve copies on all parties and file the original with the registrar, either through the e-Justice system or by the conventional method. | Procedural act |
| document | Written, printed or electronic matter, including pleadings, notices, data and data messages as defined in the Electronic Communications and Transactions Act. | Procedural artefact |
| e-Justice system | The electronic system for filing, service or lodging of documents, administration of court case files and adjudication of cases as provided for in the Rules; it applies only in courts where operational. | Procedural system |
| electronic | Technology having electrical, digital, magnetic, wireless, optical, electromagnetic or other intangible form or similar capabilities. | Technical concept |
| electronic communication | Communication by means of data or data messages under the Electronic Communications and Transactions Act. | Communication method |
| electronic mail address | An electronic address to or from which an email under the Electronic Communications and Transactions Act is sent or received. | Address |
| hard copy | Information set forth in paper form. | Procedural artefact |
| hyperlink | A key word or reference in a text providing a link to another text, within the meaning of the Electronic Communications and Transactions Act. | Navigation aid |
| PDF | Portable document format preserving the exact format, including font and colour, irrespective of application platform. | File format |
| registered user | A person or entity registered to use the e-Justice system. | User role |
| service desk | A registrar-controlled service point assisting litigants and members of the public with e-Justice filing, service, lodging or access. | Administrative service |
| sign | Affixing or appending a signature, including a qualifying electronic signature, as defined by Rule 1 and the Electronic Communications and Transactions Act. | Authentication act |
| judge | A judge sitting otherwise than in open court. | Judicial actor / capacity |
| Master | The Master of the High Court as defined in the Administration of Estates Act, 1965 (Act 66 of 1965). | Office-holder / institution |
| mutatis mutandis | “Subject to the necessary changes”. | Interpretive instruction |
| party | A reference to a party, plaintiff or other litigant includes that party's attorney, with or without an advocate, as the context may require. | Procedural participant / contextual inclusion |
| registrar | Includes a senior or chief registrar. | Court officer |
| sheriff | A person appointed under section 2 of the Sheriffs' Act, 1986 (Act 90 of 1986); includes an acting sheriff, deputy sheriff, and a person designated to serve process under section 6A of that Act. | Court officer / process server |

**Important modelling constraints**

- `action` and `application` are distinct proceeding types, distinguished by their mode of commencement. They must not be collapsed into a generic “case” without retaining the subtype.
- `combined summons` is a specific kind of summons, not a synonym for every summons.
- `deliver` is a compound procedural operation: service of copies on all parties **and** filing of the original with the registrar. A generic file upload or dispatch is not equivalent.
- `court day` is a defined counting unit, not simply a calendar day.
- `party` has a context-sensitive inclusion of the party's attorney (with or without an advocate). This does not make the attorney and client the same legal person.
- `registrar` includes a senior or chief registrar under the 2026 amendment; the former assistant-registrar wording is superseded. `sheriff` includes the additional statutory categories stated in Rule 1.
- Rule 1's opening qualification applies to all its definitions: context may indicate otherwise.

## 3. Core ontology: entities and classes

The following class hierarchy is a normalised model of the concepts the Rules regulate. Subclasses not expressly defined in Rule 1 are identified as rule-established or derived from the arrangement and operative provisions.

### 3.1 Legal and institutional actors

- **Actor**
  - **Court**
    - High Court (the relevant court for civil matters, as defined in Rule 1)
    - Division of the High Court
    - Full court (where the Rules refer to full-court proceedings)
  - **Judicial actor**
    - Judge
    - Judge President
    - Case Management Judge
    - Referee
    - Commissioner of the Court
  - **Court officer**
    - Registrar
      - Assistant registrar
    - Sheriff
      - Acting sheriff
      - Deputy sheriff
      - Person designated to serve process
  - **Legal practitioner**
    - Advocate
    - Attorney
  - **Procedural participant**
    - Party
      - Plaintiff
      - Defendant
      - Applicant
      - Respondent
      - Third party
      - Intervening person
      - Amicus curiae
      - Appellant
      - Respondent in appeal
    - Person under legal disability
    - Guardian, tutor or curator
    - Indigent person
  - **Other participating person**
    - Master
    - Witness
    - Expert witness
    - Interpreter
    - Sworn translator
    - Mediator
    - Person holding or controlling discoverable material

The labels above describe roles used by the Rules. A single natural or juristic person may occupy more than one role in different proceedings or procedural contexts. The ontology therefore models roles separately from the underlying person or entity.

### 3.2 Proceedings and procedural tracks

- **Proceeding**
  - **Action** — commenced by summons.
    - Summons-based pleadings and subsequent action steps.
  - **Application** — commenced by notice of motion or another Rule 6 application form.
    - Motion papers, affidavits and application-specific steps.
    - May include interlocutory, incidental, urgent, ex parte, opposed or unopposed applications, as regulated by the Rules.
  - **Appeal proceeding**
    - Civil appeal from the High Court
    - Civil appeal from a magistrates' court
    - Criminal appeal routes identified in the Rules
  - **Review proceeding**
  - **Criminal proceeding** — only to the extent and in the procedural contexts covered by the Rules.
  - **Interpleader proceeding**
  - **Matrimonial proceeding**
    - Divorce action
    - Annulment of marriage
    - Interim matrimonial relief

Do not infer that every proceeding listed here is a subtype of the Rule 1-defined terms “action” or “application”. Those terms retain their express Rule 1 meanings.

### 3.3 Procedural documents and records

- **Document**
  - **Initiating process**
    - Summons
    - Combined summons
    - Notice of motion
    - Other Rule 6 application forms
    - Edictal citation / short form of process
  - **Pleading**
    - Particulars of claim / declaration
    - Plea
    - Claim in reconvention
    - Replication
    - Plea in reconvention
    - Further particulars
    - Exception
    - Amendment
  - **Notice**
    - Notice of intention to defend
    - Notice of set down
    - Notice to third party
    - Notice to produce or inspect documents
    - Notice relating to mediation
    - Notice of appeal or review, where applicable
  - **Evidence document**
    - Affidavit
    - Discovery affidavit
    - Expert report / testimony record
    - Subpoena
    - Subpoena duces tecum
  - **Court instrument / order**
    - Judgment
    - Order
    - Writ of execution
    - Writ of attachment
    - Writ of ejectment
    - Writ of commitment
  - **Administrative and costs record**
    - Registrar filing record
    - Sheriff return / proof of service
    - Bill of costs
    - Taxation record
  - **Schedule form**
    - First Schedule form
    - Second Schedule form

A document is not itself a proceeding. It may initiate, advance, evidence, record, enforce or conclude a procedural step.

### 3.4 Procedural events and acts

- **Commencement**
  - Commence action by summons
  - Commence application by notice of motion or other Rule 6 form
- **Service**
  - Service by sheriff
  - Service by another method permitted by the Rules or law
  - Edictal citation
- **Delivery**
  - Serve copies on all parties
  - File original with registrar
- **Filing / lodging**
  - File document with registrar
  - Lodge document or record as required
- **Pleading**
  - Deliver pleading
  - Amend pleading
  - Close pleadings
- **Case progression**
  - Set down
  - Pre-trial conference
  - Judicial case management
  - Trial
  - Hearing
- **Evidence**
  - Discover
  - Inspect
  - Produce
  - Subpoena
  - Examine
  - Interpret
  - Translate
  - Procure evidence
- **Dispute resolution**
  - Offer to settle
  - Settle
  - Refer to mediation
  - Mediate
  - Withdraw
  - Discontinue
  - Abandon
  - Postpone
- **Adjudication and enforcement**
  - Give judgment
  - Grant order
  - Vary order
  - Rescind order or judgment
  - Tax costs
  - Execute judgment or order
  - Suspend execution / operation where authorised

These are event or activity classes. The exact preconditions, responsible actor, form, time limit and legal effect are determined by the relevant rule, not by this summary list.

### 3.5 Temporal and procedural control concepts

- **Time unit**
  - Court day
  - Day / period
  - Recess period
  - Court term / session
- **Deadline / time limit**
  - Rule-prescribed period
  - Court-ordered period
  - Period affected by extension, removal of bar, condonation or suspension
- **Procedural state**
  - Pending
  - Served
  - Delivered
  - Filed
  - Pleading stage
  - Closed pleadings
  - Set down
  - Stayed / suspended where the Rules provide
  - Settled
  - Withdrawn
  - Discontinued
  - Abandoned
  - Judgment granted
  - Under appeal or review
  - In execution
  - Archived

These are useful system states, not a claim that the Rules define one exhaustive state machine. State transitions must be tied to the specific operative rule and its conditions.

## 4. Canonical relationships

The following relations express the central structure of the domain.

| Relation | Domain → Range | Meaning |
|---|---|---|
| `commencesBy` | Proceeding → Procedural document | The initiating process by which the proceeding is commenced. |
| `hasType` | Proceeding → Proceeding type | Classifies a proceeding as action, application, appeal, review, etc. |
| `involvesParty` | Proceeding → Party role | Associates a participant with a proceeding in a specified role. |
| `representedBy` | Party → Attorney / advocate | Records legal representation without collapsing representative and represented person. |
| `presidedOverBy` | Proceeding / hearing → Judge / court | Identifies the adjudicative authority. |
| `administeredBy` | Procedural act / record → Registrar | Records registrar administration where the Rules require it. |
| `servedBy` | Process / document → Sheriff / permitted server | Records the person or mechanism effecting service. |
| `servedOn` | Document → Person / party | Identifies the recipient of service. |
| `filedWith` | Document → Registrar | Records filing with the registrar. |
| `deliveredTo` | Document copies → Parties | Records the service component of “deliver”. |
| `annexes` | Summons → Particulars of claim | Expressly relevant to a combined summons. |
| `pleads` | Party → Pleading | Associates a pleading with the party delivering it. |
| `respondsTo` | Pleading / application → Earlier pleading / application | Captures procedural response relationships. |
| `supportedBy` | Application / motion → Affidavit / evidence | Records evidentiary support where required. |
| `setsDown` | Notice / registrar action → Hearing / trial | Records allocation for hearing. |
| `producesEvidence` | Person / process → Evidence / document | Records procurement or production of evidence. |
| `referredToMediation` | Dispute / issue → Mediation | Records consensual or court-directed consideration and referral as allowed by Rule 41A. |
| `determinedBy` | Issue / proceeding → Judgment / order | Records adjudication. |
| `enforcedBy` | Judgment / order → Execution process | Records enforcement through the applicable execution procedure. |
| `governedBy` | Procedural act / object → Rule | Connects each operation to its controlling rule. |
| `usesForm` | Procedural act / document → Schedule form | Connects a prescribed or referenced form to its use. |
| `subjectToDeadline` | Procedural act → Time limit | Associates a procedural step with its applicable time computation. |
| `computedIn` | Time limit → Court day | Records the Rule 1 computation convention where applicable. |

The relations are a modelling vocabulary. A relation should only be instantiated where the source rule supports it.

## 5. Procedural architecture reflected by the Rules

The Arrangement of Rules supplies the principal subject-matter modules. This grouping is a navigational and ontological classification, not a replacement for the source's rule numbering.

| Domain module | Principal rule coverage | Core concepts |
|---|---|---|
| Court administration | Rules 2–3A | Sittings, recess, registrar office hours, admission of advocates |
| Service and citation | Rules 4–5 | Process, service, delivery, edictal citation |
| Applications | Rule 6 | Applicant, respondent, notice of motion, affidavit, urgency, ex parte process, interlocutory applications |
| Authority and provisional relief | Rules 7–9 | Power of attorney, provisional sentence, related process |
| Parties and joinder | Rules 10–16A | Joinder, consolidation, intervention, third parties, partnerships, change of parties, representation, amicus curiae |
| Action commencement and pleadings | Rules 17–29 | Summons, pleadings, defence, declaration, further particulars, plea, exceptions, reconvention, replication, bar, condonation, amendment, close of pleadings, set down |
| Procedural compliance and judgment | Rules 30–34A | Irregular proceedings, non-compliance, default and summary judgment, special cases, settlement offers, interim payments |
| Discovery and evidence | Rules 35–38A | Discovery, inspection, production, examinations, experts, pre-trial conference, case management, procuring evidence, referee |
| Trial and disposition | Rules 39–41A | Trial, legal assistance, withdrawal, settlement, discontinuance, postponement, abandonment, mediation |
| Orders and matrimonial relief | Rules 42–44 | Variation, rescission, interim matrimonial relief, divorce and annulment |

- **Rule 42 order variation/rescission:** relief grounds comprise an order/judgment erroneously sought or granted in the absence of an affected party, ambiguity/patent error/omission (with variation confined to that defect), or common mistake. Distinguish an affected-party application and its Rule 42(2) notice to interested parties from court-initiated *mero motu* action. Rule 42(3) separately requires the court to be satisfied that all parties whose interests may be affected have notice of the proposed order, regardless of initiation route.
- **Rule 44 divorce/nullity process:** personal service is the default for process claiming divorce or nullity; a non-personal method requires court authorisation. For a postponed undefended divorce/nullity claim, Rule 44(2) permits continuation before another court notwithstanding evidence already given. Model this as eligibility plus permission, not as a mandatory continuation event; prior evidence is not a disqualifying condition.
- **Rule 45 execution:** distinguish the writ/costs gateway, sheriff's demand and search sequence, inventory and conditional custody, third-party claim plus satisfactory indemnity, and the personal-demand trigger for written attachment notice. Keep the two inter-sheriff notices separate: Rule 45(7)(c) requires 15 days before either ordinary or perishable sale; Rule 45(11)(a)(ii) separately requires 10 days before sale. Ordinary public auction and CPA requirements under (7)(a) are distinct from the immediate perishable-goods route under (7)(b), while the (7)(c) notice still applies to both. Distinguish incorporeal attachment completion from inspection powers; the debtor's interest in pledged/leased/conditionally sold property and lien attachment use the (8)(b) notice-with-warrant route. Garnishee attachment, show-cause, no-dispute/non-appearance execution power, admitted-part and no-admission remedies, costs discretion, third-party interests and uneconomic debt-disposal powers are separate procedural states.
- **Rule 46 immovable execution:** the writ gateway is insufficient movables or special executability/registrar judgment, subject to Rule 46A for residential property. The writ must identify the property, title deed, erf or sectional unit, and relevant exclusive-use area. Attachment notices go to owner, registrar and non-owner occupier, with Rule 4 service except the registrar's registered-prepaid-post alternative. Preferent claims invoke conditional notice to creditors, rated-property local authority and sectional-title body corporate, a 10-day reserve/no-reserve process and proof to the sheriff, subject to impossibility/non-response exceptions. The sale timetable includes 45 days after attachment notice unless magistrate special leave, forthwith and 10-day inter-sheriff notices, 5–15 day publication, Form 21 conditions (35/25/20/15-day stages), CPA/auction-law compliance, modification applications on 24-hour notice, purchaser-default remedies, transfer/trust and a post-transfer distribution/review process. Rule 46A must remain a distinct residential-property judicial safeguard and must not be bypassed by the general execution route.
- **Rule 47 security for costs:** a party entitled and wishing to demand security gives prompt post-commencement notice stating grounds and amount. If only the amount is contested, the registrar determines it finally. Contested liability or non-furnishing within 10 days permits an on-notice court application for security and a stay; neither application nor stay is automatic. If security remains unfurnished within a reasonable time, the court has discretionary dismissal/strike/other-order powers. Registrar direction is the default for form, amount and manner unless the court directs otherwise or the parties agree; the registrar may increase insufficient security on the beneficiary party's application, notice to interested parties and satisfaction of insufficiency, with a final decision. The Rule 47A statutory legal-aid exemption remains a separate model.
- **Rule 48 review of taxation:** a dissatisfied party may require a stated case within 15 days after allocatur only for an item/part objected to or disallowed mero motu. The notice identifies each item, states taxation grounds without argument and states any challenged factual finding and challenge ground without argument. The taxing master supplies the case within 20 days and records any factual findings; no case is stated for an aggregate amount sought to be reversed below R100 unless the taxing master consents. Written submissions, further submissions and submissions on further information are optional, with the 15/20/10-day periods and forthwith referrals applying when the relevant step is taken. New grounds in submissions remain tied to reviewable items. Judicial powers to decide, request information, hear parties in chambers or refer to court are discretionary; costs orders, including a fixed review-cost sum, are discretionary. Rule 70 interaction, historical amendment proof and case-law remain open.
- **Rule 43 matrimonial interim relief:** a spouse may seek maintenance pendente lite, a contribution to matrimonial-action costs, interim care of a child or interim contact. The applicant's sworn Form 17 process and service requirements, the respondent's 10-day sworn reply and automatic bar, and the registrar's summary-hearing/notice duties are procedural requirements. The court's evidence, disposition and variation powers are discretionary; variation under Rule 43(6) is tied to material change in a party's/child's circumstances or an inadequate costs contribution, and does not compel the court to vary.
| Execution and security | Rules 45–47A | Execution against movable and immovable property, residential immovable property, suspension of orders, security for costs |
| Appeals and review | Rules 48–53 | Taxation review, civil and criminal appeals, reviews |
| Criminal procedure | Rules 54–56 | Criminal proceedings in the divisions, circuit court and general provisions |
| Curatorship and interpleader | Rules 57–58 | Curators, persons under disability, interpleader |
| Language and interpretation | Rules 59–61 | Sworn translators, translation, interpretation of evidence |
| Court records and process administration | Rules 62–66 | Filing, preparation, inspection, authentication, destruction, commissioners, duration of writs |
| Fees and costs | Rules 67–70 | Court fees, costs, sheriff tariffs, intermediary fees, advocates' and attorneys' fees, taxation |
| Repeal | Rule 71 | Repeal of Rules |

## 6. Schedules as controlled procedural artefacts

The Schedules are part of the source's procedural architecture and must be represented as first-class ontology objects.

### First Schedule

The First Schedule contains forms for procedural notices, summonses, discovery, subpoenas, execution, taxation and mediation. The arrangement identifies, among others:

- Edictal citation: short form of process
- Notices of motion
- Rule 46A application
- Applications for rescission under Rule 31(6)
- Provisional sentence summons
- Notice to third party
- Notice to alleged partner
- Summons and combined summons
- Discovery affidavit and discovery notices
- Subpoena and subpoena duces tecum
- Rule 43 notice
- Writ of execution and attachment-related forms
- Conditions of sale in execution
- Notice relating to taxation of a bill of costs
- Notice of agreement or opposition to mediation
- **Form 16B — Subpoena in criminal proceedings** (inserted by GN R.7531, effective 3 July 2026; follows Form 16A)

### Second Schedule

The Second Schedule contains execution and related instruments, including:

- Writ of execution — movable property, provisional sentence
- Writ of attachment — provisional sentence, immovable property declared executable
- De restituendo bond
- Certificate of ownership and encumbrances
- Writ of ejectment
- Writ of commitment for contempt of court
- Writ of attachment ad fundandam jurisdictionem
- Authentication of signature
- Certificate of service of foreign process

A form is identified by its Schedule and form identifier. The same form number or letter must not be treated as globally unique without its Schedule context.

## 7. Source traceability and provenance

Every ontology term or assertion should be traceable to the source:

- **Rule 1** is the authoritative source for the expressly defined vocabulary.
- The **Arrangement of Rules** supplies the source's declared procedural subject structure.
- The **operative text of each Rule** supplies actor roles, conditions, procedural acts, time limits, document requirements and legal effects.
- The **First and Second Schedules** supply form and instrument identities.
- Amendment annotations and the source's stated update date establish the version context.

Recommended identifiers:

- Rule: `urn:za:high-court:uniform-rules:rule:{rule-number}`
- Subrule: `urn:za:high-court:uniform-rules:rule:{rule-number}:{subrule}`
- First Schedule form: `urn:za:high-court:uniform-rules:first-schedule:form:{form-id}`
- Second Schedule form: `urn:za:high-court:uniform-rules:second-schedule:form:{form-id}`
- Rule 1 term: `urn:za:high-court:uniform-rules:term:{canonical-slug}`

Identifiers are repository-level stable identifiers, not identifiers assigned by the source legislation.

## 8. Modelling invariants

Implementations, indexes and derived datasets must preserve these invariants:

1. **Source primacy:** no external legal definition may overwrite a Rule 1 definition.
2. **Context qualification:** Rule 1 definitions retain the qualification “unless the context otherwise indicates”.
3. **Action/application distinction:** commencement by summons and commencement by Rule 6 application process remain distinct.
4. **Compound delivery:** “deliver” requires both service of copies on all parties and filing of the original with the registrar.
5. **Court-day arithmetic:** time calculations governed by the Rules must exclude Saturdays, Sundays and public holidays as Rule 1 directs.
6. **Role separation:** party, attorney, advocate, judge, registrar, sheriff and Master are distinct concepts even where one person may occupy multiple roles.
7. **Document/proceeding separation:** initiating process and other documents are not themselves the proceedings they commence or advance.
8. **Rule traceability:** every procedural requirement, transition or relation must cite its governing rule or Schedule form.
9. **Version awareness:** source-derived statements must retain the source version and amendment context from which they were extracted.
10. **No invented completion:** ellipses, omitted provisions, blank rule entries and incomplete forms in the source conversion must remain marked as omissions; they must not be reconstructed by inference.

## 9. Explicit exclusions and unresolved boundaries

This ontology does not, by itself:

- define substantive causes of action, defences, rights or remedies beyond what the Rules state;
- provide a complete ontology of the Superior Courts Act, Legal Practice Act, Sheriffs' Act, Administration of Estates Act or other referenced legislation;
- resolve conflicts between the Rules and legislation or case law;
- infer procedural consequences not stated in the operative provisions;
- treat the Rules' arrangement headings as exhaustive definitions;
- fill the source's ellipses or missing/blank entries;
- assert that the source is the latest law after its stated update date.

Where these matters are required, they must be added as separately sourced extensions with explicit provenance and must not be conflated with the canonical ontology extracted from this repository's supplied source.

## 10. Primary source

- [Uniform Rules of Court](Uniform-Rules-of-Court.md) — supplied SAFLII consolidation, 180 pages, stated as updated to 4 July 2025.


## 11. Versioned amendment ontology (2025–2026)

The 4 July 2025 consolidation remains the immutable base text. The current-law extension is a sequence of dated overlays recorded in [AMENDMENT_REGISTER.md](AMENDMENT_REGISTER.md), not a silently rewritten consolidation.

| Instrument | Effective date | Ontology impact |
|---|---:|---|
| GN R.6230, GG 52750 | 4 July 2025 | Rule 41A mediation election notices and urgent dispensation; Rule 68A intermediary remuneration/travel/subsistence; Rule 70 tariff additions for scanning and portal upload |
| GN R.6504, GG 53149 | 19 September 2025 | Rule 1 class-action definition; Rule 70 taxation procedure |
| GN R.6753, GG 53572 | 28 November 2025 | Rule 68 sheriff tariff and Rule 70 attorney tariff replacement |
| GN R.6975, GG 53897 | 30 January 2026 | E-Justice vocabulary and Rules 1A/1B, 4A, 6, 37, 37A, 49, 49A, 50, 51, 52, 53 and 62 |
| GN R.7531, GG 54757 | 3 July 2026 | Rule 54 substitution and First Schedule Form 16B insertion |
| GN R.7532, GG 54757 | 3 July 2026 | Rule 49(13) security-for-appeal-costs application on good cause |

### E-Justice concepts

The amendment vocabulary introduces or operationalises:

- **E-Justice system:** court-specific electronic process environment; applicability depends on operational status in the relevant court.
- **Registered user:** a person registered for the system, with maintained email/contact details and update duties.
- **Electronic communication / electronic mail address:** defined channels for filing, service and notifications.
- **PDF document:** the standard electronic filing format, subject to express exceptions for exhibits/attachments and oversized documents capable of compliant segmentation.
- **Filing receipt / system notification:** evidence used to determine deemed delivery or filing.
- **Conventional method:** the defined pre-e-Justice method for hard-copy process, service, lodging, court-file administration and hearings.
- **Rejected document:** a filing rejected by the registrar with reasons and a prescribed correction path; rejection does not itself extend underlying rule deadlines.
- **Service desk:** assistance for registration, scanning/PDF conversion, filing/lodging, access and copying.
- **Conventional fallback:** the required path where the system is unavailable or a rule/exemption directs a non-electronic method.

These are not universal assumptions that every division has an operational system. Local implementation status remains external, versioned data.



### Review decision and record-access concepts — Rule 53 (2026)

GN R.6975/2025, GG 53897, pp. 38–39, effective 30 January 2026, substituted the opening of Rule 53(1), paragraph (1)(b), and all of subrule (3). The ontology must represent the following concepts without carrying forward the superseded copy-count/certification procedure:

- **Reviewable decision or proceedings:** a decision or proceedings of a lower court, tribunal, board or officer performing judicial, quasi-judicial or administrative functions.
- **Review decision-maker:** the magistrate, presiding officer, chairperson or relevant officer to whom the notice of motion is directed and served.
- **Affected party:** every other party affected by the review, who must also be served with the notice of motion.
- **Review record and reasons:** the record of the proceedings sought to be corrected or set aside, together with reasons the decision-maker is required or desires to give or make.
- **Record dispatch:** the decision-maker's obligation to send the record and reasons to the registrar within 15 days after receipt of the notice of motion and notify the applicant that this has been done.
- **Record-access channel:** the registrar's provision of a copy of the record to the applicant through (i) e-Justice where operational and the applicant or legal representative has access; (ii) the chosen email address where the applicant or legal representative lacks e-Justice access but has chosen an email address for service; or (iii) a hard copy upon payment of the prescribed copy charge.
- **Necessary record portions:** the portions required for the review, which the applicant must furnish to the registrar through e-Justice where operational, by email or by lodging a hard copy.
- **Transcription costs:** costs, if any, borne by the applicant and treated as costs in the cause.

**Canonical relationships**

| Relation | Domain → Range | Meaning |
|---|---|---|
| `seeksReviewOf` | Review proceeding → Decision / proceedings | Identifies the decision or proceedings challenged. |
| `noticeServedOnDecisionMaker` | Notice of motion → Review decision-maker | Records service on the magistrate, presiding officer, chairperson or officer. |
| `noticeServedOnAffectedParty` | Notice of motion → Affected party | Records service on each other affected party. |
| `recordSentToRegistrar` | Review decision-maker → Review record | Records dispatch of the record and reasons within 15 days. |
| `recordMadeAvailableThrough` | Registrar → Record-access channel | Records the applicable access route under Rule 53(3)(a). |
| `necessaryPortionsFurnishedBy` | Applicant → Registrar | Records return of necessary portions through a permitted channel under Rule 53(3)(b). |
| `transcriptionCostsBorneBy` | Transcription costs → Applicant | Records the express cost allocation under Rule 53(3)(c). |

The access route and return route are separate relationships. The e-Justice/email eligibility conditions in paragraph (3)(a) must not be imported into paragraph (3)(b), whose text permits e-Justice where operational, email or hard-copy lodgement. The 2026 Gazette image proof for Rule 53(1) and (3) appears in the source baseline. The Rule 53 model remains partial: this ontology entry does not establish that every Rule 53 subrule or historical amendment has been formally validated.

### Class-action concept

The Rule 1 class-action definition inserted by GN R.6504 requires a representative action for a class with substantially similar common issues of fact or law, with class members bound by the outcome of those common issues. The representative may also be a class member; that possibility is not a mandatory condition.

### Criminal subpoena and Form 16B concepts

GN R.7531 substitutes Rule 54 and inserts Form 16B after Form 16A. The resulting ontology includes:

- indictment issuer (DPP or private prosecutor/legal representative);
- criminal subpoena issuer, registrar issue, sheriff service and return of service;
- personal, substituted, affixed-door and witness-agreed electronic service;
- unique court reference/case number, appearance particulars and witness identifiers;
- witness/guardian contact information and production-of-evidence list;
- section 158 audiovisual testimony option, link transmission and proof;
- address-change and attendance duties, witness fees and non-compliance consequences.

The repository's [Form 16B working transcription](forms/FORM_16B_CRIMINAL_SUBPOENA.md) is an accessible Markdown template, not an official facsimile. The Gazette form remains authoritative.

### Appeal-security concept

GN R.7532 replaces the automatic Rule 49(13) appellant-security requirement with an application by a party desiring security, on good cause, to the court granting leave or the appeal court. If security is ordered, the registrar fixes its amount. The ontology must not encode security as an automatic condition precedent to every appeal.

### Special-case adjudication and separation of issues — Rule 33

Rule 33 supplies two related but distinct mechanisms: a party-agreed special case, and judicial separation of a question arising in pending proceedings.

- **Special case:** after proceedings have been instituted, the parties may agree to a written statement of facts for adjudication. It identifies agreed facts, disputed questions of law and each party's contentions; uses consecutively numbered paragraphs; annexes documents necessary to decide the questions; and carries the prescribed signatures (advocate and attorney for represented parties, or the party personally when self-represented).
- **Special-case set-down:** the matter is set down using the trial or opposed-application procedure, whichever is more convenient.
- **Protected-party verification:** where a minor or person of unsound mind is a party, the court may require proof of the truth of the statements concerning that person. This is a judicial discretion, not an automatic evidential prerequisite in every case.
- **Documents and inferences:** at the special-case hearing, the court and parties may refer to the whole contents of annexed documents; the court may draw factual or legal inferences as if the facts and documents had been proved at trial.
- **Separate determination:** in a pending action, a question of law or fact may be decided before evidence or separately from other questions where convenient. The court may act mero motu; on a party's application it must make the order unless separate determination is not convenient. A stay of further proceedings is a separate discretionary direction.
- **Consequences:** after deciding the separated question, the court may give the appropriate judgment and directions for hearing remaining issues.
- **Agreed facts and point of law:** where the dispute is a question of law and the facts are agreed, the facts may be admitted and recorded at trial and judgment may be given without hearing evidence.

**Canonical relationships:** `agreesSpecialCaseWith`, `recordsAgreedFactsIn`, `statesDisputedQuestionOfLaw`, `supportsByNecessaryDocuments`, `signedOnBehalfOfPartyBy`, `setDownAsTrialOrOpposedApplication`, `requiresProtectedPartyTruthProof`, `refersToAnnexedDocumentContents`, `separatesQuestionForDetermination`, `staysFurtherProceedingsByOrder`, and `directsRemainingIssuesAfterDecision`.

The formal model distinguishes judicial powers from mandatory consequences. The separate-issue application route is modelled independently from the court's mero motu power; convenience remains the limiting criterion. The Rule 33 model remains partial pending full discretion, cost, cross-rule, amendment and adversarial coverage.

### Summary-judgment concepts — Rule 32

Rule 32 creates a post-plea, claim-specific summary-judgment procedure. Its ontology must preserve the distinct application, evidentiary and disposition stages:

- **Eligible claim:** a claim founded on a liquid document, for a liquidated monetary amount, delivery of specified movable property, or ejectment. Interest and costs may accompany the eligible claim; they are not independent eligibility classes.
- **Summary-judgment application:** plaintiff's application delivered within 15 days after delivery of the plea.
- **Plaintiff's supporting affidavit:** made by the plaintiff or another deponent able to swear positively; verifies the cause of action and amount, identifies relied-on points of law and material facts, and explains why the pleaded defence raises no issue for trial.
- **Liquid-document annexure and hearing notice:** where the claim is founded on a liquid document, a copy is annexed and the notice specifies a hearing date at least 15 days after delivery of the notice.
- **Defendant's answer:** either security satisfactory to the court, or evidence of a bona fide defence. The affidavit route requires delivery five days before hearing and full disclosure of the nature and grounds of defence and material facts. Oral evidence requires leave of court and a competent deponent.
- **Evidence constraints:** plaintiff evidence is confined to the Rule 32(2) affidavit; cross-examination is prohibited, subject to the court's power to put elucidating questions to a person giving oral evidence.
- **Disposition:** the court may enter summary judgment where the defendant establishes neither security nor a qualifying defence; it must grant leave where the defendant satisfies Rule 32(3). Where entitlement differs between defendants or only part of a claim is defensible, the court makes the corresponding separate or partial orders. Leave may be unconditional or subject to terms.
- **Costs:** ordinary costs remain discretionary. Rule 32(9) provides distinct potential adverse costs consequences for an ineligible/abusive application or for an unreasonable defence after the plaintiff substantially succeeds at trial.
- **Historical provision:** Rule 32(8A) is repealed with effect from 1 July 2019 and must not be treated as operative text.

**Canonical relationships:** `followsPlea`, `seeksSummaryJudgmentOn`, `supportedByPlaintiffAffidavit`, `annexesLiquidDocument`, `setDownAfterNoticePeriod`, `opposesBySecurity`, `opposesByBonaFideDefence`, `grantsLeaveToDefend`, `entersJudgmentOnUndefendedBalance`, and `allocatesRule32Costs`.

The Lean model distinguishes these routes, but remains partial. In particular, every exception, discretionary factor, cross-rule interaction, and amendment-source detail has not yet been exhaustively formalised or independently verified.

### Inspections, examinations and expert testimony — Rule 36

Rule 36 regulates medical and property examinations, medical information, expert evidence and demonstrative exhibits.

- **Medical examination:** in a bodily-injury or compensation claim, a party may require examination where the claimant's health is relevant. Notice specifies the examination, examiner, place/date/time at least 15 days later, and the right to have the claimant's own medical adviser present.
- **Attendance expenses:** reasonable expenses are tendered. Where the claimant is immobile, travel and necessary attendant costs are included. Actual lost remuneration is addressed subject to the Ministerial witness-amount ceiling; amounts paid are costs in the cause unless the court directs otherwise.
- **Objections:** the recipient has five days to state the nature and grounds of objection, and must provide alternatives for time/place objections or particulars for increased expenses. Silence is deemed agreement. An unfounded objection may be referred to a judge on notice.
- **Medical records:** relevant medical reports, hospital records, imaging and similar information are made available within 10 days where the claimant is able, with copies/records on request.
- **Further examinations:** a further examination may be required where necessary or desirable for full information; the rule describes it as the second and final examination. A claimant seeking damages for another's death may also be examined where their own health is alleged relevant and examination requested.
- **Property examination:** relevant movable or immovable property, or a fair sample, may be made available for inspection/examination for no more than 10 days. The recipient may request particulars and may object where examination would materially prejudice the property; disputes go to a judge on notice.
- **Reports:** the examiner supplies a full written report within two months (or a judge-directed period), parties are notified within five days after receipt, copies are furnished on request, and the party causing the examination bears the expense as part of costs.
- **Expert witnesses:** absent court leave or consent of all parties, plaintiff notice is due within 30 days and defendant notice within 60 days after close of pleadings; summaries are due within 90 and 120 days respectively, before the first case-management conference or as directed. The expert compiles the summary in their own words, for the court's assistance, with a statement of truth. Parties endeavour to appoint a single joint expert and file a joint minute within 20 days after the last report.
- **Plans, diagrams, models and photographs:** notice is due within 60 days after close of pleadings, offers inspection and requires admission within 10 days. Non-response permits receipt on mere production; express non-admission requires proof and may carry proof costs. Court leave or all-party consent remains an exception.

**Canonical relationships:** `requiresMedicalExaminationOf`, `notifiesExaminationTermsTo`, `tendersAttendanceExpensesTo`, `objectsToExaminationOn`, `disclosesMedicalRecordsTo`, `requiresFurtherExaminationOf`, `makesPropertyAvailableForInspection`, `reportsExaminationResultsTo`, `disclosesExpertOpinionBy`, `appointsJointExpertWith`, and `tendersDemonstrativeExhibitWith`.

The Rule 36 model remains partial. Full discretionary conditions, detailed property prejudice and cost disputes, all expert exceptions, cross-rule case-management effects, and amendment-source verification remain open.

### Administrative archiving — Rule 37B

Rule 37B is an administrative inactivity mechanism, not a merits determination or dismissal of the underlying action.

- **Trigger:** 24 months after summons issue, either no written application for trial set-down has been made to the registrar, or the matter is not ready for referral to Rule 37A case management.
- **Notice and archive:** the registrar gives 30 days' written notice, then removes the file from the administrative pending record and archives it, subject to the extension mechanism.
- **Extension application:** a party who has not taken the required steps may, after receiving the notice, apply to a judge in chambers for more time to render the matter ready for a trial-setdown application.
- **Extension order:** the judge may grant an extension on terms and conditions, including costs. A granted order must contain a timetable for further conduct and a date by which the written trial-setdown application must be made.
- **Return to case management:** where extension is granted, the registrar refers the matter to a case-management judge and Rule 37A applies mutatis mutandis.

The model distinguishes a pending extension application and a granted extension from the archive state. Once the 24-month trigger and 30-day notice conditions are met, archiving is represented as the required consequence if neither extension protection applies. The model remains partial pending full live-state integration, extension-condition coverage, cost discretion and adversarial transition tests.

### Legal assistance to indigent persons — Rule 40

Rule 40 establishes a court-supervised route for a natural person who cannot qualify for legal aid and cannot meet the prescribed means threshold to bring or defend proceedings with gratuitous attorney and advocate assistance.

- **Eligibility and means:** the applicant is a natural person who does not qualify for legal aid, files a full financial affidavit, excludes household goods, clothing and tools of trade from the property calculation, holds property below R640,000 and cannot provide that amount from earnings within a reasonable time.
- **Initial referral:** the registrar refers a qualifying applicant to an attorney and advocate. The attorney investigates means and merits; if satisfied the matter is proper for assistance, the attorney requests nomination of an advocate who is willing and able.
- **Continuation:** a person already litigating may apply to continue as indigent after explaining the change in circumstances and notifying the opponent. If the opponent objects, the applicant must make a formal court application after proper notice.
- **Documents and fees:** the registrar receives the financial affidavit, signed statement by attorney and advocate that they cannot pay fees and act gratuitously, and advocate's certificate of probabilis causa. Process is issued and documents accepted without office fees. Pleadings, process and filed documents are headed as indigent.
- **Practitioner continuity:** the registrar maintains a roster and refers practitioners as far as possible in rotation. A replacement may be nominated if a practitioner becomes unable to act. Attorney/advocate may not withdraw, settle, compromise or discontinue assistance without a judge's leave; the judge may direct substitutes.
- **Opponent challenge:** the opponent may at any time apply on notice for dismissal of the claim/defence or to debar continuation as an indigent litigant; the court may make an appropriate order including costs.
- **Costs:** where the indigent litigant is awarded costs, ordinary attorney fees/disbursements may be included. Receipts are distributed first to sheriff service/execution charges, then to attorney and advocate taxed fees, pro rata if necessary.

**Canonical relationships:** `appliesForIndigentStatus`, `provesFinancialMeansByAffidavit`, `isReferredToPractitionersByRegistrar`, `isAssessedForMeritsByAttorney`, `receivesWillingAdvocateNomination`, `continuesProceedingsAsIndigent`, `receivesGratuitousRepresentationFrom`, `isDebarredFromIndigentStatusByCourt`, and `distributesRecoveredCostsByPriority`.

The Rule 40 model remains partial pending detailed registrar process timing, full judicial discretion, all costs consequences and adversarial review.

### Trial procedure — Rule 39

Rule 39 formalises the conduct of the trial from non-appearance through evidence, addresses, record-keeping, transfer and costs.

- **Non-appearance:** where the plaintiff appears and defendant does not, the plaintiff proves the claim to the extent of its burden; a debt/liquidated demand ordinarily requires no evidence unless ordered. A defendant barred from pleading and duly proved in default may not appear unless the court permits it in the interests of justice. Where the plaintiff is absent and defendant appears, the defendant is entitled to absolution with costs, but may lead evidence for final judgment.
- **Claim-role equivalence:** the plaintiff/defendant rules apply correspondingly to claimants and respondents in reconvention, third-party claims and other claims.
- **Opening, absolution and closing addresses:** the party bearing the onus may briefly outline its case; the defendant may apply for absolution after the plaintiff closes, with the prescribed address/reply sequence. If absolution is not granted and defendant's case remains open, the defendant may outline and lead evidence. Closing addresses follow the prescribed plaintiff/defendant/reply order, with only one plaintiff advocate for reply on matters arising.
- **Witness examination:** for a represented party, each witness is examined, cross-examined or re-examined by only one advocate for that party.
- **Onus and third parties:** either party may seek an opening-of-trial ruling on the burden of adducing evidence, alterable later to prevent injustice. Third parties and non-plaintiff counterclaim defendants have opening and evidence-order rights; court may set a convenient order where onus falls on a claimant against a third party/counterclaim defendant.
- **Split onus:** plaintiff leads first on issues where plaintiff bears onus; defendant then leads on defendant-onus issues; rebuttal and later cross/re-examination rights are preserved with the bar on repeating plaintiff evidence already led before closing.
- **Record:** judgments/rulings, evidence, objections, general proceedings/inspections and specially ordered matters are recorded. Shorthand/mechanical records are certified and filed; transcripts are prepared when ordered or required on appeal, certified by the transcriber, filed with the original record and deemed correct unless the court orders otherwise. A party may apply through the registrar for transcription and obtain a copy on payment.
- **Other powers:** court may vary trial procedure where convenient, judge may confer with advocates on address form/duration after evidence, parties may transfer a matter to the magistrates' court by written consent/application before trial if within jurisdiction, and a successful party may be penalised in costs for unnecessary witnesses, excessive examination or over-elaborate argument.

The Rule 39 model remains partial pending full third-party evidence-order cases, every transcript remedy, statutory and local transfer conditions, and adversarial tests.

### Referral to referee — Rule 38A

Rule 38A creates a consensual route for referral of a factual matter in civil proceedings to an independent referee for investigation and report to the court.

- **Consent:** all parties consent in writing, with signatures.
- **Referral specification:** the consent records the referee's full name, work address and expertise; hourly/daily rates and other remuneration arrangements; succinct factual issues; documents/material to be considered; powers proposed for court approval; and any appropriate report timeframe.
- **Court application:** the parties provide the original written consent, reasons why referral is appropriate, submissions on the nominated referee's suitability, and the referee's written consent confirming availability and expertise.
- **Powers:** the referee's powers are case-specific and confirmed by the court.
- **Remuneration:** the parties agree rates before appointment; if there is no agreement, the court may determine remuneration on request.
- **Report:** the referee investigates the referred issues and reports to the court within the agreed or court-directed period.

**Canonical relationships:** `consentsToRefereeReferral`, `nominatesRefereeFor`, `definesIssuesForInvestigation`, `suppliesMaterialsToReferee`, `confirmsRefereePowersByCourtOrder`, `setsRefereeRemuneration`, and `receivesRefereeReportFrom`.

The Rule 38A model remains partial pending detailed referee powers, report evaluation/objection procedures and adversarial testing. It is kept distinct from Rule 38 commission evidence, despite the shared commissioner/referee terminology.

### Procuring evidence for trial — Rule 38

Rule 38 distinguishes compulsory attendance, production of documents or things, evidence on affidavit, commissions and audiovisual testimony.

- **Witness subpoena:** a party may obtain a registrar-issued subpoena without prior proceedings; each subpoena names no more than four persons, uses Form 16 substantially, and is served by the sheriff under Rule 4.
- **Document subpoena (Form 16A):** the subpoena identifies the document. Unless privilege is claimed, it is lodged with the registrar within 10 days. The registrar sets protective inspection/copying conditions; other parties are notified within five days after lodgement, and the producer is entitled to return after inspection/copying.
- **Thing subpoena (Form 16A):** unless privilege is claimed, the person gives the registrar the thing's whereabouts and makes it available within 10 days. The registrar sets protective conditions for inspection/copying/photography; other parties are notified within five days after registrar notification; the producer is entitled to return after inspection.
- **Evidence mode:** oral examination is the default. A court may order affidavit evidence for sufficient reason, but not where another party reasonably requires cross-examination and the witness can be produced.
- **Commission:** on notice and where convenient or necessary for justice, the court may order evidence before a commissioner before or during trial, on terms and conditions, including sequencing after pleadings, discovery or particulars. A witness before a commissioner within the Republic may be subpoenaed as if for trial.
- **Commission examination:** unless the court directs interrogatories/cross-interrogatories, evidence is taken orally in the presence of parties or representatives, with cross-examination and re-examination. The commissioner records admissibility objections but does not decide them; the trial court decides.
- **Commission record:** evidence is recorded as in court; transcripts/mechanical records are certified by the transcriber and commissioner, narrative form is permitted, and the commissioner returns the record with a certificate to the registrar, where it becomes part of the case record.
- **Audiovisual evidence:** on notice and where convenient or in the interests of justice, the court may order real-time two-way audio and visual evidence. The application includes a draft order identifying the witness and the sending/receiving premises; the court gives directions for taking and recording the evidence.

**Canonical relationships:** `subpoenasWitnessToAttend`, `requiresWitnessToProduce`, `lodgesDocumentWithRegistrar`, `setsProtectiveInspectionConditions`, `notifiesPartiesOfAvailableEvidence`, `ordersEvidenceOnAffidavit`, `commissionsWitnessEvidence`, `subpoenasWitnessBeforeCommissioner`, `recordsCommissionObjectionsForTrialCourt`, `returnsCertifiedCommissionRecord`, and `ordersAudiovisualEvidence`.

The model remains partial pending all commission terms, remedies/costs, detailed privilege disputes, and adversarial procedural tests.

### Pre-trial conference — Rule 37

Rule 37 coordinates the parties' preparation for trial, the formal pre-trial conference and judicial intervention where needed.

- A party receiving notice of the trial date must complete outstanding Rule 35 discovery within 15 days.
- In matters not subject to Rule 37A judicial case management, the plaintiff appoints the conference date/time/place within 10 days; if the plaintiff defaults, the defendant may do so within 30 days after that period expires. The conference must occur at least 30 days before hearing.
- Each party supplies admissions sought, trial enquiries and other preparation matters at least 10 days before the conference. Minutes record the prescribed issues, are signed and filed at least 25 days before trial.
- A judge may convene or continue a chambers conference, require personal availability, and—with party consent—give directions to promote effective disposal, including condonation. Settlement reactions are not disclosed without consent of the judge and all parties.
- The court considers special costs orders for non-attendance or material failure to promote effective disposal. Advocate party-and-party fees are restricted for conferences more than 10 days before hearing, except Rule 37(8)(a) attendance. A judge in chambers may deviate from time limits without hearing the parties.
- A pre-trial direction made before commencement of trial may be amended.

The model remains partial pending full minute content and interactions with Rule 37A and local directives.

### Judicial case management — Rule 37A

Rule 37A creates a judicial case-management track after a notice of intention to defend has been filed. It supplements rather than displaces the parties' primary responsibility for preparation and compliance.

- **Designation:** applies to defended-action categories designated by the Judge President in a practice note/directive, and to other proceedings the Judge President determines appropriate, on the Judge President's own accord or a party's request.
- **Registrar compliance:** before close of pleadings in designated matters, the registrar may issue compliance letters for missed rule time limits and may refer continued non-adherence to a designated case-management judge.
- **Trial-readiness gate:** a managed case cannot proceed to trial merely because a date has been allocated. A case-management judge must certify trial readiness after a conference, having addressed readiness, issues capable of resolution without trial, definition of remaining issues, applicable Rule 35/36(9) compliance and practical pre-emption of delay.
- **Conference notice:** after close of pleadings and an application for a trial date in a designated defended action, the registrar issues electronic notice to the Rule 17/19 addresses. It identifies the conference date/time/place and judge if available, requires a pre-trial meeting, and requires the plaintiff at least two days beforehand to organise, secure, paginate and index the court file and deliver an agreed minute or signed minute with an explanation for disagreement.
- **Minute and issues statement:** the minute records agreement or each party's position on all agenda items, remaining steps and a mutually binding timetable. The parties also state undisputed and disputed issues and their respective contentions; the judge may dispense with appearances.
- **Pre-trial agenda:** includes Rules 35, 36 and 37(6), admissions/enquiries, outstanding steps and time periods, expert evidence and single-joint-expert feasibility, witnesses, referee referral, electronic discovery, video evidence, trial dates/duration and other trial-readiness matters.
- **Judicial engagement:** the judge explores settlement/mediation, endeavours to limit witnesses and repetition, and identifies the issues to be tried.
- **Conference outcomes:** the judge may certify or refuse readiness, impose terms and a further conference, strike the matter from the case-management roll pending cure, expedite interlocutory applications, separate issues without party agreement, record decisions/direct a minute, and make costs orders including de bonis propriis where justified.
- **Record and judicial independence:** the court file contains minutes, directions and trial issues but excludes settlement discussions/offers. The trial judge may consider the record for trial conduct, postponement and costs. The case-management judge and trial judge must differ unless the parties agree in writing.
- **Non-compliance:** failure to adhere to Rule 37A may attract adverse costs.

**Canonical relationships:** `designatesForJudicialManagement`, `retainsPartyPreparationResponsibility`, `issuesComplianceLetterTo`, `refersNonComplianceToJudge`, `certifiesTrialReady`, `setsCaseManagementConference`, `recordsPositionsAndTimetable`, `narrowsIssuesForTrial`, `ordersDiscoveryDirections`, `excludesSettlementMaterialFromTrialFile`, `separatesCaseManagementAndTrialJudges`, and `penalisesNonComplianceByCosts`.

The formal model preserves the registrar's "may" powers and the Judge's certification/discretionary options separately from mandatory trial-readiness gates. It remains partial pending Division-specific directive integration, complete case-management state transitions and adversarial tests.

### Discovery, inspection and production — Rule 35

Rule 35 establishes staged documentary discovery and production duties. The ontology distinguishes initial discovery from later inspection, trial-document particulars, authenticity notices, original production and targeted production requests.

- **Discovery demand:** in an action, a party may give written notice after close of pleadings (or with a judge's leave) requiring discovery on oath within 20 days of documents and tape recordings relevant to any matter in question, including material not confined to an issue between the demanding and disclosing parties, if in the other's possession or control now or previously.
- **Discovery affidavit (Form 11):** the affidavit separately schedules documents in possession/control, documents subject to a valid objection to produce, and documents formerly held but no longer held. Bundles may be specified by nature if initialled and consecutively numbered. Witness statements taken for the proceedings, attorney-client and attorney-advocate communications, pleadings, affidavits and notices in the action are omitted from the schedules.
- **Further discovery:** a party believing additional relevant material exists may require inspection under subrule (6), or an oath within 10 days that it is not held, with known whereabouts stated.
- **Non-disclosure:** the defaulting party may not use an undisclosed document at trial without leave on appropriate terms; another party is not barred from using it.
- **Special discovery routes:** Road Accident Fund actions permit Form 12 discovery against the specified driver/owner/insurer/employer categories, including the section 21 extension; a cessionary plaintiff's defendant has corresponding rights against the cedent.
- **Inspection (Forms 13 and 14):** Form 13 notice triggers a Form 14 time notice within five days; inspection is arranged within five days after that notice and may occur over five days during normal business hours, with copying/transcription rights. Bankers' and constantly used business books are inspected at usual custody. Failure to produce bars trial use absent good cause.
- **Default and sanctions:** a court may order compliance; continued non-compliance may result in dismissal of a claim or striking out a defence.
- **Trial particulars and authenticity:** Rule 35(8) requires document particulars not less than 15 days before trial. Rule 35(9) permits a 10-day notice to admit execution/authenticity; failure to admit can affect proof and costs.
- **Original and judicial production:** non-privileged originals may be required on at least five days' notice (or during hearing with leave). The court may order production under oath and determine how produced material is dealt with.
- **Pleading references and targeted production:** Form 15 may require production/inspection, a reasoned objection within 10 days, or sworn non-possession/whereabouts within 10 days. After appearance to defend, clearly specified documents relevant to reasonably anticipated issues may be sought for inspection within five days or an objection/non-possession response within 10 days.
- **Applications and definitions:** discovery provisions apply to applications as the court directs. For Rules 35 and 38, "document" includes electronic matter and ECTA data messages; "tape recording" includes audio, film, magnetic and other visual/sound/information recordings.

**Canonical relationships:** `demandsDiscoveryOf`, `disclosesUnderOath`, `schedulesDocumentsByStatus`, `objectsToProductionOf`, `identifiesFormerPossessionOf`, `requestsFurtherDiscoveryFrom`, `makesAvailableForInspection`, `admitsAuthenticityOf`, `producesOriginalAtHearing`, `ordersProductionUnderOath`, and `precludesUseAfterNonCompliance`.

The current models are partial. Privilege boundaries, all discretionary exceptions, costs, the full cross-rule and third-party interactions, and amendment-source verification remain open.

### Offers, tenders and settlement consequences — Rule 34

Rule 34 formalises settlement offers and tenders across actions, including specified third-party and contribution situations. The ontology distinguishes the offer, its notice, acceptance, performance and later cost consequences:

- **Money offer:** in an action claiming a sum of money, the defendant may make a written unconditional or without-prejudice offer, signed by the defendant or an attorney authorised in writing.
- **Act tender:** where performance of an act is claimed, the defendant may tender performance. Unless the act must be performed personally, an irrevocable power of attorney is executed and delivered to the registrar with the tender.
- **Contribution or indemnity:** a party potentially liable to contribute, or a Rule 13 third party from whom relief is claimed, may offer a specific sum/proportion or a written indemnity whose conditions are fully stated. Multiple defendants and third parties may also offer settlement or performance in respect of claims between parties.
- **Notice to all parties:** the notice identifies whether the offer is unconditional or without prejudice, the costs offered and conditions, whether claim and costs or claim only are covered, and reasons where the defendant disclaims costs liability. Such a disclaimer permits a costs-only set-down.
- **Acceptance:** acceptance is ordinarily within 15 days after receipt of notice; later acceptance requires written consent or court order on fair conditions.
- **Registrar handover:** after acceptance of a tender accompanied by a power of attorney, the registrar hands it to the plaintiff or attorney once satisfied that the requirements are met.
- **Enforcement after non-performance:** failure to pay or perform within 10 days after notice of acceptance permits an application through the registrar to a judge, on five days' written notice, for judgment under the offer/tender and application costs.
- **Notice address:** where the address differs from Rule 19(3), it must include a physical address (not a post office box or poste restante) within 25 km of the registrar and an email address if available; notice is delivered at either permitted address.
- **Costs after acceptance:** where the offer is not in satisfaction of claim and costs, a costs order may be sought on at least five days' notice.
- **Without-prejudice confidentiality:** the offer must not be disclosed to the court before judgment or appear on the registrar's case file; after judgment it may be relevant to costs.
- **Reconsideration and sanction:** where a costs judgment was made in ignorance of the offer, written notice to the registrar within five days triggers fresh consideration, without removing judicial costs discretion. Improper pre-judgment disclosure may result in costs against the disclosing party even if successful.
- **Extended application:** Rule 34 applies mutatis mutandis to motion relief, reconvention and Rule 13 third-party relief.

**Canonical relationships:** `makesSettlementOffer`, `tendersPerformanceOf`, `securesPerformanceByIrrevocablePowerOfAttorney`, `offersContributionTo`, `indemnifiesOnStatedConditions`, `notifiesAllPartiesOfOffer`, `acceptsWithinOrAfterFifteenDays`, `handsOverTenderAuthorityThroughRegistrar`, `enforcesAcceptedOfferAfterDefault`, `protectsWithoutPrejudiceDisclosure`, `reconsidersCostsAfterLateNotice`, and `appliesMutatisMutandisTo`.

The Rule 34 model remains partial. The detailed combinations of offeror, offeree, claim type, tendered act and cost allocation require further clause-level modelling and adversarial testing.

### Version and legal-effect invariant

A current-law query must select the base text plus all overlays effective on the relevant date and jurisdiction. Historical rules, repeals, replacement tariffs and operational e-Justice status must remain separately addressable. The amendment register is a research index, not a substitute for a consolidated official rule text or independent legal review.



### Rule 41 — withdrawal, abandonment and settlement

**Proceeding withdrawal:** the initiating party may withdraw before set-down; after set-down, withdrawal requires either party consent or leave of court. Withdrawal is effected by delivery of a notice. A notice may include consent to pay costs; that consent has the effect of a costs order, and the taxing master taxes those costs at the other party's request. If the notice contains no costs consent, the other party may apply to court on notice for a costs order. This is a permission, not an automatic costs order or a mandatory application.

**Abandonment:** a party in whose favour a decision or judgment has been given may abandon it wholly or partly by delivering notice. The abandoned part ceases to have effect; the Rule 41(1) costs provisions apply mutatis mutandis.

**Settlement / postponement / withdrawal agreement:** once reached, the plaintiff/applicant's attorney must immediately inform the registrar. A party to a written settlement signed by the parties or their legal representatives, not carried out, and not withdrawn may apply for judgment in its terms on at least five days' notice to all interested parties. The application is permissive; the notice condition qualifies the application route.

**Canonical relationships:** `withdrawsProceedings`, `requiresConsentOrLeaveAfterSetDown`, `deliversWithdrawalNotice`, `consentsToCostsAsCourtOrder`, `requestsTaxationOfConsentedCosts`, `appliesForCostsOrderWithoutConsent`, `abandonsJudgmentInWholeOrPart`, `immediatelyNotifiesRegistrarOfSettlementOrPostponement`, and `seeksJudgmentOnUnperformedWrittenSettlement`.

**Formalisation boundary:** the Lean model captures the set-down gate, notice, costs alternatives, abandonment notice/effect and written-settlement enforcement notice. The costs consent's statutory court-order effect, the exact interaction between withdrawal and settlement enforcement, discontinuance/postponement edge cases, and the amendment chain still require explicit source-backed predicates and tests. The current baseline text does not use the word “discontinuance” as a separate operative mechanism; do not infer one from the heading.


### Rule 41A — mediation completion and suspension expiry

The suspension of procedural time limits is tied to the actual or deemed completion event, not invariably to the thirtieth day. Where mediation concludes before 30 days, the parties who mediated must notify the registrar and all other parties; the suspension then lapses on that earlier completion. If mediation is not completed earlier, it is deemed completed within 30 days from signature of the joint minute and the suspension lapses at that 30-day point. A judicial extension preserves the extended period only where notice of the extension is given to all parties within five days of the order. The completion minute remains a separate joint obligation of the parties and mediator, due within five days after conclusion and filed with the registrar.

**Canonical relationships:** `concludesMediationBeforeThirtyDays`, `notifiesCompletionToRegistrarAndParties`, `lapsesSuspensionAtActualOrDeemedCompletion`, `deemsMediationCompleteAtThirtyDays`, and `notifiesAllPartiesOfExtensionWithinFiveDays`.

**Formalisation correction:** the earlier predicate coupled every conclusion within 30 days to lapse only at day 30. That erased the express earlier-completion route in Rule 41A(8)(a). The revised predicate distinguishes early completion from the 30-day deemed-completion route. Rule 41A remains Partial pending complete clause-by-clause source proof, mediator and party-role edge cases, and adversarial deadline tests.
