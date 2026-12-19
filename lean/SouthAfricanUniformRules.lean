import Std

/-!
# Formal core of the South African Uniform Rules of Court

Source: Uniform-Rules-of-Court.md, Rule 1 and the procedural architecture
of Rules 2–71 and the Schedules. The supplied consolidation is updated to
4 July 2025; subsequent Gazette amendments are separately versioned.

This module formalises the Rule 1 definitions and selected structural
invariants. It deliberately does not purport to encode every operative
subrule, external statute, amendment history, or judicial interpretation.
-/

namespace SouthAfricanUniformRules

/-! ## Rule 1: foundational vocabulary -/

/-- The Act named in Rule 1. -/
inductive LegalInstrument
  | superiorCourtsAct2013
  | legalPracticeAct2014
  | administrationOfEstatesAct1965
  | sheriffsAct1986
  deriving DecidableEq, Repr

/-- Rule 1 distinguishes proceedings by their initiating process. -/
inductive ApplicationInitiator
  | noticeOfMotion
  | otherRule6Application
  deriving DecidableEq, Repr

/-- A summons, including the specific combined-summons form. -/
inductive Summons
  | ordinary
  | combined (particularsOfClaim : Bool)
  deriving DecidableEq, Repr

/-- The initiating process of a proceeding. -/
inductive Proceeding
  | action (process : Summons)
  | application (process : ApplicationInitiator)
  deriving DecidableEq, Repr

/-- Actions and applications are distinct proceeding constructors. -/
theorem action_ne_application (s : Summons) (a : ApplicationInitiator) :
    Proceeding.action s ≠ Proceeding.application a := by
  intro h
  cases h

/-- A combined summons is only valid in this model when particulars are annexed. -/
def IsCombinedSummons : Summons → Prop
  | .combined true => True
  | _ => False

theorem combined_summons_has_particulars :
    IsCombinedSummons (.combined true) := by
  trivial

/-- A combined summons with no annexed particulars does not satisfy the definition. -/
theorem combined_summons_requires_particulars :
    ¬ IsCombinedSummons (.combined false) := by
  intro h
  exact h

/-- Weekday classification used for court-day computation. -/
inductive Weekday
  | monday | tuesday | wednesday | thursday | friday | saturday | sunday
  deriving DecidableEq, Repr

structure CalendarDay where
  weekday : Weekday
  isPublicHoliday : Bool
  deriving DecidableEq, Repr

/-- Executable Boolean decision procedure for the Rule 1 court-day test. -/
def isCourtDayBool (d : CalendarDay) : Bool :=
  if d.isPublicHoliday then false else
    match d.weekday with
    | .saturday | .sunday => false
    | _ => true

/-- Rule 1: a court day is neither a public holiday, Saturday nor Sunday. -/
def IsCourtDay (d : CalendarDay) : Prop :=
  d.isPublicHoliday = false ∧
  d.weekday ≠ .saturday ∧
  d.weekday ≠ .sunday

theorem public_holiday_is_not_court_day (d : CalendarDay)
    (h : d.isPublicHoliday = true) : ¬ IsCourtDay d := by
  intro hc
  simp [IsCourtDay, h] at hc

theorem saturday_is_not_court_day (d : CalendarDay)
    (h : d.weekday = .saturday) : ¬ IsCourtDay d := by
  intro hc
  exact hc.2.1 h

theorem sunday_is_not_court_day (d : CalendarDay)
    (h : d.weekday = .sunday) : ¬ IsCourtDay d := by
  intro hc
  exact hc.2.2 h

/-- The legal practitioners expressly named in Rule 1. -/
inductive LegalPractitioner
  | advocate
  | attorney
  deriving DecidableEq, Repr

/-- The source's procedural roles. Roles are not identities of natural persons. -/
inductive ProceduralRole
  | plaintiff
  | defendant
  | applicant
  | respondent
  | thirdParty
  | interveningPerson
  | amicusCuriae
  | appellant
  | judge
  | registrar
  | assistantRegistrar
  | sheriff
  | actingSheriff
  | deputySheriff
  | designatedProcessServer
  | master
  deriving DecidableEq, Repr

/-- Rule 1's registrar inclusion: an assistant registrar is included. -/
def IsRegistrarRole : ProceduralRole → Prop
  | .registrar => True
  | .assistantRegistrar => True
  | _ => False

theorem assistant_registrar_is_registrar :
    IsRegistrarRole .assistantRegistrar := by
  trivial

/-- Rule 1's sheriff inclusion, including acting/deputy/designated servers. -/
def IsSheriffRole : ProceduralRole → Prop
  | .sheriff => True
  | .actingSheriff => True
  | .deputySheriff => True
  | .designatedProcessServer => True
  | _ => False

theorem acting_sheriff_is_included :
    IsSheriffRole .actingSheriff := by
  trivial

theorem deputy_sheriff_is_included :
    IsSheriffRole .deputySheriff := by
  trivial

theorem designated_server_is_included :
    IsSheriffRole .designatedProcessServer := by
  trivial

/-- The party's attorney/advocate is a contextual inclusion, not identity. -/
structure PartyRepresentation where
  partyId : Nat
  attorneyId : Option Nat
  advocateId : Option Nat

/-- A representative may be associated with a party without being that party. -/
def Represents (r : PartyRepresentation) (personId : Nat) : Prop :=
  r.attorneyId = some personId ∨ r.advocateId = some personId

/-- The original must be filed with the registrar as one component of delivery. -/
structure Delivery where
  parties : List Nat
  copiesServedOn : Nat → Prop
  originalFiledWithRegistrar : Prop

/-- Rule 1's definition of "deliver" is conjunctive: service on every party
    AND filing the original with the registrar. -/
def IsDelivered (d : Delivery) : Prop :=
  (∀ partyId, partyId ∈ d.parties → d.copiesServedOn partyId) ∧
  d.originalFiledWithRegistrar

theorem delivered_implies_all_parties_served (d : Delivery)
    (h : IsDelivered d) :
    ∀ partyId, partyId ∈ d.parties → d.copiesServedOn partyId :=
  h.1

theorem delivered_implies_original_filed (d : Delivery)
    (h : IsDelivered d) :
    d.originalFiledWithRegistrar :=
  h.2

theorem service_without_filing_is_not_delivery
    (d : Delivery)
    (_hservice : ∀ partyId, partyId ∈ d.parties → d.copiesServedOn partyId)
    (hnotfiled : ¬ d.originalFiledWithRegistrar) :
    ¬ IsDelivered d := by
  intro h
  exact hnotfiled h.2

theorem filing_without_service_is_not_delivery
    (d : Delivery)
    (hnotservice : ∃ partyId, partyId ∈ d.parties ∧ ¬ d.copiesServedOn partyId) :
    ¬ IsDelivered d := by
  intro h
  obtain ⟨partyId, hmember, hnotserved⟩ := hnotservice
  exact hnotserved (h.1 partyId hmember)


/-! ## Rules 2–6: court administration, service, citation and applications -/

/-- Rule 2: a term/session boundary is adjusted to a court day. -/
inductive TermBoundary
  | commencement
  | conclusion
  deriving DecidableEq, Repr

/-- A prescribed non-court commencement moves forward; a non-court conclusion
    moves backward. The date arithmetic itself is supplied by a calendar. -/
def boundaryDirection : TermBoundary → Ordering
  | .commencement => .gt
  | .conclusion => .lt

theorem commencement_moves_forward :
    boundaryDirection .commencement = .gt := rfl

theorem conclusion_moves_backward :
    boundaryDirection .conclusion = .lt := rfl

/-- Rule 2(3): recess suspends ordinary business, subject to directed duties. -/
structure RecessArrangement where
  ordinaryBusinessSuspended : Prop
  atLeastOneJudgeAvailable : Prop
  directedDutiesAssigned : Prop
  judgeAvailableToPerformDirectedDuties : Prop

def ValidRecessArrangement (r : RecessArrangement) : Prop :=
  r.ordinaryBusinessSuspended ∧ r.atLeastOneJudgeAvailable ∧
  (r.directedDutiesAssigned → r.judgeAvailableToPerformDirectedDuties)

/-- Rule 3 office and process windows, represented in minutes after midnight. -/
def registrarOfficeOpen (minute : Nat) (isWeekendOrHoliday : Bool) : Prop :=
  isWeekendOrHoliday = false ∧
    ((9 * 60 ≤ minute ∧ minute < 13 * 60) ∨
     (14 * 60 ≤ minute ∧ minute < 16 * 60))

def registrarProcessWindow (minute : Nat) (isWeekendOrHoliday : Bool)
    (isNoticeOfIntentionToDefend : Bool) : Prop :=
  isWeekendOrHoliday = false ∧
    ((9 * 60 ≤ minute ∧ minute < 13 * 60) ∨
      (14 * 60 ≤ minute ∧
        ((isNoticeOfIntentionToDefend = true ∧ minute < 16 * 60) ∨
          (isNoticeOfIntentionToDefend = false ∧ minute < 15 * 60))))

theorem process_window_excludes_after_15h (minute : Nat)
    (h : registrarProcessWindow minute false false) :
    minute < 15 * 60 := by
  rcases h with ⟨_, hwindow⟩
  rcases hwindow with ⟨_, hmorning⟩ | ⟨_, hafternoon⟩
  · exact Nat.lt_trans hmorning (by decide)
  · rcases hafternoon with ⟨hnotice, _⟩ | ⟨_, hnormal⟩
    · cases hnotice
    · exact hnormal


theorem notice_of_intention_to_defend_may_be_delivered_at_1530 :
    registrarProcessWindow (15 * 60 + 30) false true := by
  constructor
  · rfl
  · right
    constructor
    · decide
    · left
      constructor
      · rfl
      · decide

theorem notice_of_intention_to_defend_window_closes_at_1600 :
    ¬ registrarProcessWindow (16 * 60) false true := by
  intro h
  rcases h with ⟨_, hwindow⟩
  rcases hwindow with ⟨_, hmorning⟩ | ⟨_, hafternoon⟩
  · omega
  · rcases hafternoon with ⟨_, hbeforeSixteen⟩ | ⟨hfalse, _⟩
    · omega
    · cases hfalse

structure RegistrarExceptionalAcceptance where
  acceptedOutsideOrdinaryHours : Prop
  exceptionalCircumstances : Prop
  judgeDirectedAcceptance : Prop
  acceptedAtTimeDirectedByJudge : Prop

def ValidRegistrarExceptionalAcceptance
    (a : RegistrarExceptionalAcceptance) : Prop :=
  (a.acceptedOutsideOrdinaryHours →
    (a.exceptionalCircumstances ∨ a.judgeDirectedAcceptance)) ∧
  (a.judgeDirectedAcceptance → a.acceptedAtTimeDirectedByJudge)

structure Rule2GazetteNotice where
  termsAndSessionsDeterminedByChiefJustice : Prop
  noticePublishedInGazette : Prop
  copyAffixedToRegistrarPublicNoticeBoard : Prop

def ValidRule2GazetteNotice (n : Rule2GazetteNotice) : Prop :=
  n.termsAndSessionsDeterminedByChiefJustice ∧
  n.noticePublishedInGazette ∧ n.copyAffixedToRegistrarPublicNoticeBoard

structure Rule2OutOfTermSitting where
  sittingDuringRecessOrOtherPrescribedTime : Prop
  judgePresidentDirectsSitting : Prop
  expedientOrInterestsOfJustice : Prop

def ValidRule2OutOfTermSitting (s : Rule2OutOfTermSitting) : Prop :=
  s.sittingDuringRecessOrOtherPrescribedTime →
    s.judgePresidentDirectsSitting

structure Rule2AlternativeTimeOrPlaceSitting where
  sittingAtOtherTime : Prop
  sittingAtOtherPlace : Prop
  expedientOrInterestsOfJustice : Prop
  judgePresidentDirectsAlternativeSitting : Prop
  section6Subsection7RequirementsMet : Prop

def ValidRule2AlternativeTimeOrPlaceSitting
    (s : Rule2AlternativeTimeOrPlaceSitting) : Prop :=
  (s.sittingAtOtherTime →
    (s.expedientOrInterestsOfJustice ∧
      s.judgePresidentDirectsAlternativeSitting)) ∧
  (s.sittingAtOtherPlace →
    (s.expedientOrInterestsOfJustice ∧
      s.judgePresidentDirectsAlternativeSitting ∧
      s.section6Subsection7RequirementsMet))

/-- Modes of service expressly enumerated in Rule 4(1)(a). -/
inductive ServiceMethod
  | personal
  | residenceOrBusiness
  | employment
  | domicilium
  | companyRegisteredOffice
  | authorisedAgent
  | partnershipOrAssociation
  | localAuthorityOrStatutoryBody
  | jointRepresentativeParties
  deriving DecidableEq, Repr

/-- Rule 4 distinguishes sheriff service from service permitted on an attorney
    of record for an initiating application document. -/
inductive ServiceAgent
  | sheriff
  | initiatingPartyThroughAttorneyOfRecord
  | otherPermittedServer
  deriving DecidableEq, Repr

structure ServiceEvent where
  method : ServiceMethod
  agent : ServiceAgent
  hour : Nat
  isSunday : Bool
  isCivilProcessOrAct : Bool
  isWarrantOfArrest : Bool
  courtAuthorisedSundayService : Bool
  circumstancesPreventedPreferredServiceHours : Prop
  initiatingApplicationDocument : Prop
  personAlreadyRepresentedByAttorneyOfRecord : Prop
  contentsExplained : Prop
  explanationRecordedInProof : Prop
  serviceUnderForeignSubrule3Or4 : Prop
  courtAuthorisedOtherServer : Prop

def ValidServiceEvent (s : ServiceEvent) : Prop :=
  ((7 ≤ s.hour ∧ s.hour < 19) ∨
    s.circumstancesPreventedPreferredServiceHours) ∧
  (s.isSunday = false ∨ s.isCivilProcessOrAct = false ∨
    s.isWarrantOfArrest = true ∨ s.courtAuthorisedSundayService = true) ∧
  (s.agent = .initiatingPartyThroughAttorneyOfRecord →
    (s.initiatingApplicationDocument ∧
      s.personAlreadyRepresentedByAttorneyOfRecord)) ∧
  (s.agent = .otherPermittedServer →
    (s.serviceUnderForeignSubrule3Or4 ∨ s.courtAuthorisedOtherServer)) ∧
  s.contentsExplained ∧ s.explanationRecordedInProof

theorem valid_service_explains_contents (s : ServiceEvent)
    (h : ValidServiceEvent s) : s.contentsExplained :=
  h.2.2.2.2.1

/-- Rule 4(6): domestic proof of service takes one of the source-recognised forms. -/
inductive DomesticServiceProof
  | sheriffReturn
  | serverAffidavit
  | signedReceipt
  deriving DecidableEq, Repr

/-- Rule 4A subsequent-document service channels. -/
inductive SubsequentServiceChannel
  | hand
  | registeredPost
  | facsimile
  | electronicMail
  deriving DecidableEq, Repr

def mayUseSubsequentServiceChannel (channel : SubsequentServiceChannel) : Prop :=
  channel = .hand ∨ channel = .registeredPost ∨
  channel = .facsimile ∨ channel = .electronicMail

/-- Rule 4A(5): originals of documents governed by Rule 4A are not filed by
    facsimile or electronic mail. -/
def electronicChannel (channel : SubsequentServiceChannel) : Prop :=
  channel = .facsimile ∨ channel = .electronicMail

theorem electronic_service_is_not_original_filing
    (channel : SubsequentServiceChannel)
    (h : electronicChannel channel) :
    ¬ (channel = .hand ∨ channel = .registeredPost) := by
  intro hf
  rcases h with hfax | hmail <;> rcases hf with hhand | hpost
  · cases hfax.symm.trans hhand
  · cases hfax.symm.trans hpost
  · cases hmail.symm.trans hhand
  · cases hmail.symm.trans hpost

/-- Method-specific service facts under Rule 4(1)(a). The fields keep the
    statutory alternatives distinct instead of treating every recipient as
    interchangeable. -/
structure Rule4ServiceParticulars where
  method : ServiceMethod
  personUnderLegalDisability : Prop
  personallyDeliveredToPerson : Prop
  deliveredToGuardianOrCurator : Prop
  deliveredAtResidenceOrBusiness : Prop
  residenceRecipientApparentlyInCharge : Prop
  residenceRecipientAtLeastSixteen : Prop
  deliveredAtEmployment : Prop
  employmentRecipientAtLeastSixteen : Prop
  employmentRecipientApparentlyInAuthority : Prop
  domiciliumChosen : Prop
  domiciliumRecipientAtLeastSixteen : Prop
  nobodyPresentAtDomicilium : Prop
  copyLeftAtDomicilium : Prop
  companyRegisteredOfficeOrPrincipalPlaceWithinJurisdiction : Prop
  responsibleEmployeeAcceptedService : Prop
  noEmployeeWillingToAccept : Prop
  copyAffixedToMainDoor : Prop
  serviceInAnotherMannerProvidedByLaw : Prop
  writtenAuthorityOfAgent : Prop
  partnershipHasPlaceOfBusiness : Prop
  serviceOnPartnerProprietorChairOrSecretaryInPermittedManner : Prop
  processDirectedToSheriff : Prop
  servedBySheriff : Prop
  foreignServiceUnderSubrule3Or4 : Prop
  courtAuthorisedOtherServer : Prop
  localAuthorityOrBodyPermittedOfficerServed : Prop
  eachJointRepresentativeServed : Prop
  initiatingApplicationDocument : Prop
  partyAlreadyRepresentedByAttorneyOfRecord : Prop
  servedOnAttorneyByInitiatingParty : Prop

def ValidRule4ServiceParticulars (s : Rule4ServiceParticulars) : Prop :=
  (s.method = .personal →
    ((s.personUnderLegalDisability → s.deliveredToGuardianOrCurator) ∧
      (¬ s.personUnderLegalDisability → s.personallyDeliveredToPerson))) ∧
  (s.method = .residenceOrBusiness →
    (s.deliveredAtResidenceOrBusiness ∧
      s.residenceRecipientApparentlyInCharge ∧
      s.residenceRecipientAtLeastSixteen)) ∧
  (s.method = .employment →
    (s.deliveredAtEmployment ∧ s.employmentRecipientAtLeastSixteen ∧
      s.employmentRecipientApparentlyInAuthority)) ∧
  (s.method = .domicilium →
    (s.domiciliumChosen ∧
      (s.domiciliumRecipientAtLeastSixteen ∨
        (s.nobodyPresentAtDomicilium ∧ s.copyLeftAtDomicilium)))) ∧
  (s.method = .companyRegisteredOffice →
    (s.companyRegisteredOfficeOrPrincipalPlaceWithinJurisdiction ∧
      (s.responsibleEmployeeAcceptedService ∨
        (s.noEmployeeWillingToAccept ∧ s.copyAffixedToMainDoor) ∨
        s.serviceInAnotherMannerProvidedByLaw))) ∧
  (s.method = .authorisedAgent → s.writtenAuthorityOfAgent) ∧
  (s.method = .partnershipOrAssociation →
    ((s.partnershipHasPlaceOfBusiness →
        (s.deliveredAtResidenceOrBusiness ∧
          s.residenceRecipientApparentlyInCharge ∧
          s.residenceRecipientAtLeastSixteen)) ∧
      (¬ s.partnershipHasPlaceOfBusiness →
        s.serviceOnPartnerProprietorChairOrSecretaryInPermittedManner))) ∧
  (s.method = .localAuthorityOrStatutoryBody →
    s.localAuthorityOrBodyPermittedOfficerServed) ∧
  (s.method = .jointRepresentativeParties → s.eachJointRepresentativeServed) ∧
  (s.servedOnAttorneyByInitiatingParty →
    (s.initiatingApplicationDocument ∧
      s.partyAlreadyRepresentedByAttorneyOfRecord)) ∧
  (s.processDirectedToSheriff →
    (s.servedBySheriff ∨ s.foreignServiceUnderSubrule3Or4 ∨
      s.courtAuthorisedOtherServer ∨
      (s.servedOnAttorneyByInitiatingParty ∧
        s.initiatingApplicationDocument ∧
        s.partyAlreadyRepresentedByAttorneyOfRecord)))

/-! ## Rule 4A: subsequent document delivery -/

structure Rule4ASubsequentDelivery where
  addressProvidedUnderRules6Or17Or19Or34 : Prop
  channel : SubsequentServiceChannel
  changedAddressUsed : Prop
  noticeOfNewAddressDelivered : Prop
  electronicCommunicationsAndTransactionsActComplied : Prop
  originalFiledByElectronicChannel : Prop

def ValidRule4ASubsequentDelivery (d : Rule4ASubsequentDelivery) : Prop :=
  d.addressProvidedUnderRules6Or17Or19Or34 ∧
  (d.changedAddressUsed → d.noticeOfNewAddressDelivered) ∧
  (electronicChannel d.channel →
    d.electronicCommunicationsAndTransactionsActComplied) ∧
  ¬ (electronicChannel d.channel ∧ d.originalFiledByElectronicChannel)

/-- Rule 5 leave is required before instituting process/documents are served
    outside the Republic. -/
structure EdictalCitationApplication where
  institutedProceedings : Bool
  serviceOutsideRepublic : Bool
  courtLeaveGranted : Bool
  claimAndJurisdictionSetOut : Prop
  serviceMethodRequested : Prop
  serviceByMethodOtherThanPersonal : Prop
  lastKnownWhereaboutsSetOut : Prop
  inquiriesToAscertainPresentWhereaboutsSetOut : Prop
  courtOrderSetsTimeForDefenceOrOtherStep : Prop
  serviceByPublication : Prop
  publicationFormNearFirstScheduleForm1 : Prop
  publicationFormApprovedAndSignedByRegistrar : Prop

def ValidEdictalCitation (a : EdictalCitationApplication) : Prop :=
  (a.institutedProceedings = false ∨ a.serviceOutsideRepublic = false ∨
    a.courtLeaveGranted = true) ∧
  (a.courtLeaveGranted = false ∨
    (a.claimAndJurisdictionSetOut ∧ a.serviceMethodRequested ∧
      (a.serviceByMethodOtherThanPersonal = false ∨
        (a.lastKnownWhereaboutsSetOut ∧
          a.inquiriesToAscertainPresentWhereaboutsSetOut)) ∧
      a.courtOrderSetsTimeForDefenceOrOtherStep ∧
      (a.serviceByPublication = false ∨
        (a.publicationFormNearFirstScheduleForm1 ∧
          a.publicationFormApprovedAndSignedByRegistrar))))

theorem instituted_process_outside_republic_requires_leave
    (a : EdictalCitationApplication)
    (houtside : a.institutedProceedings = true)
    (hforeign : a.serviceOutsideRepublic = true)
    (hvalid : ValidEdictalCitation a) :
    a.courtLeaveGranted = true := by
  rcases hvalid with ⟨hgate, _⟩
  rcases hgate with hnotinstituted | hnotforeign | hleave
  · cases houtside.symm.trans hnotinstituted
  · cases hforeign.symm.trans hnotforeign
  · exact hleave

/-- Rule 5(3): leave for a document that does not institute proceedings may
    be sought on notice/papers or requested at a hearing without filed papers. -/
structure OtherDocumentForeignServiceLeave where
  documentDoesNotInstituteProceedings : Prop
  leaveRequestedAtHearing : Prop
  applicationUnderRule5Subrule2 : Prop
  papersFiled : Prop
  courtMayActOnInformationFromBarOrOtherManner : Prop
  courtOrderMade : Prop

def ValidOtherDocumentForeignServiceLeave
    (a : OtherDocumentForeignServiceLeave) : Prop :=
  a.documentDoesNotInstituteProceedings ∧
  (a.applicationUnderRule5Subrule2 ∨
    (a.leaveRequestedAtHearing ∧ ¬ a.papersFiled ∧
      a.courtMayActOnInformationFromBarOrOtherManner)) ∧
  a.courtOrderMade

/-- Rule 6 application paper requirements. -/
structure ApplicationPapers where
  noticeOfMotion : Prop
  supportingAffidavit : Prop
  filedWithRegistrar : Prop
  servedOnRequiredPersons : Prop

def ValidApplicationPapers (p : ApplicationPapers) : Prop :=
  p.noticeOfMotion ∧ p.supportingAffidavit ∧
  p.filedWithRegistrar ∧ p.servedOnRequiredPersons

theorem every_application_requires_notice_and_affidavit
    (p : ApplicationPapers) (h : ValidApplicationPapers p) :
    p.noticeOfMotion ∧ p.supportingAffidavit := ⟨h.1, h.2.1⟩

/-- Rule 6(4): an ex parte application is filed before noon on the court day
    but one preceding the hearing day. Calendar distance is intentionally
    external; this predicate captures the source's ordering requirement. -/
structure ExParteApplication where
  filedBeforeNoon : Prop
  filedOnCourtDayButOneBeforeHearing : Prop
  registrarNotified : Prop
  affidavitFiled : Prop

def ValidExParteApplication (a : ExParteApplication) : Prop :=
  a.filedBeforeNoon ∧ a.filedOnCourtDayButOneBeforeHearing ∧
  a.registrarNotified ∧ a.affidavitFiled

theorem ex_parte_requires_prior_court_day_filing
    (a : ExParteApplication) (h : ValidExParteApplication a) :
    a.filedBeforeNoon ∧ a.filedOnCourtDayButOneBeforeHearing :=
  ⟨h.1, h.2.1⟩

/-- Rule 6(5) notice periods: the rule's stated 10-day and 15-day intervals
    are kept as source units here; a separate calendar policy computes them. -/
structure ApplicationTimetable where
  respondentNoticeDays : Nat
  hearingNoticeDays : Nat
  answeringAffidavitDays : Nat
  replyingAffidavitDays : Nat

def Rule6TimetableMinimums (t : ApplicationTimetable) : Prop :=
  t.respondentNoticeDays ≥ 10 ∧
  t.hearingNoticeDays ≥ 10 ∧
  t.answeringAffidavitDays = 15 ∧
  t.replyingAffidavitDays = 10

theorem rule6_timetable_minima (t : ApplicationTimetable)
    (h : Rule6TimetableMinimums t) :
    t.respondentNoticeDays ≥ 10 ∧ t.hearingNoticeDays ≥ 10 :=
  ⟨h.1, h.2.1⟩


/-! ## Procedural artefacts and source traceability -/

/-- Rule identifiers are represented independently of their textual titles. -/
structure RuleReference where
  number : Nat
  subrule : Option Nat := none
  suffix : String := ""
  deriving DecidableEq, Repr

inductive Schedule
  | first
  | second
  deriving DecidableEq, Repr

structure ScheduleForm where
  schedule : Schedule
  identifier : String
  deriving DecidableEq, Repr

/-- A source-backed requirement must identify its governing rule. -/
structure RuleBacked (α : Type) where
  value : α
  authority : RuleReference

/-- Court-day counting is represented by filtering to court days. -/
def countCourtDays (days : List CalendarDay) : Nat :=
  (days.filter isCourtDayBool).length

theorem court_day_count_le_calendar_day_count (days : List CalendarDay) :
    countCourtDays days ≤ days.length := by
  simp [countCourtDays]
  exact List.length_filter_le _ _


/-! Additional source-specific Rule 6 application pathways -/

/-- true marks a date between 21 December and 7 January inclusive. -/
def rule6CountableDays (period : List Bool) (exceptionApplies : Bool) : Nat :=
  if exceptionApplies then period.length
  else (period.filter (fun excluded => !excluded)).length

structure OrdinaryApplicationNotice where
  reliefClaimedAgainstPerson : Prop
  noticeToPersonNecessaryOrProper : Prop
  addressedToRegistrar : Prop
  addressedToAffectedPerson : Prop
  trueCopiesAndAnnexuresServed : Prop
  noticeNearFirstScheduleForm2A : Prop
  applicantAddressWithinTwentyFiveKilometres : Prop
  applicantEmailAvailable : Prop
  applicantEmailAddressProvided : Prop
  applicantPostalOrFaxAvailable : Prop
  applicantPostalOrFaxAddressProvided : Prop
  intentionToOpposePeriodDates : List Bool
  hearingNoticePeriodDates : List Bool
  rule6UrgentOrRule43Exception : Bool

def ValidOrdinaryApplicationNotice (n : OrdinaryApplicationNotice) : Prop :=
  n.addressedToRegistrar ∧
  ((n.reliefClaimedAgainstPerson ∨ n.noticeToPersonNecessaryOrProper) →
    n.addressedToAffectedPerson) ∧
  (¬ (n.reliefClaimedAgainstPerson ∨ n.noticeToPersonNecessaryOrProper) →
    ¬ n.addressedToAffectedPerson) ∧
  n.trueCopiesAndAnnexuresServed ∧ n.noticeNearFirstScheduleForm2A ∧
  n.applicantAddressWithinTwentyFiveKilometres ∧
  (n.applicantEmailAvailable → n.applicantEmailAddressProvided) ∧
  (n.applicantPostalOrFaxAvailable → n.applicantPostalOrFaxAddressProvided) ∧
  rule6CountableDays n.intentionToOpposePeriodDates
    n.rule6UrgentOrRule43Exception ≥ 10 ∧
  rule6CountableDays n.hearingNoticePeriodDates true ≥ 10

structure StateApplicationNoticePeriod where
  periodDays : Nat
  courtAuthorisedShorterPeriod : Prop

def ValidStateApplicationNoticePeriod (p : StateApplicationNoticePeriod) : Prop :=
  p.periodDays ≥ 15 ∨ p.courtAuthorisedShorterPeriod

structure ExParteApplicationParticulars where
  noticeToRegistrar : Prop
  supportingAffidavit : Prop
  filedAndSetDownBeforeNoonCourtDayButOne : Prop
  formOfOrderSpecified : Prop
  supportingAffidavitIdentified : Prop
  registrarRequestedToPlaceMatterOnRoll : Prop
  formNearFirstScheduleForm2 : Prop
  urgent : Prop
  urgencyBasisAndApplicableLawStated : Prop

def ValidExParteApplicationParticulars
    (a : ExParteApplicationParticulars) : Prop :=
  a.noticeToRegistrar ∧ a.supportingAffidavit ∧
  a.filedAndSetDownBeforeNoonCourtDayButOne ∧
  a.formOfOrderSpecified ∧ a.supportingAffidavitIdentified ∧
  a.registrarRequestedToPlaceMatterOnRoll ∧
  a.formNearFirstScheduleForm2 ∧
  (a.urgent → a.urgencyBasisAndApplicableLawStated)

structure ExParteLeaveToOppose where
  personInterestMayBeAffected : Prop
  noticeForLeaveToOpposeDelivered : Prop
  affidavitStatesNatureOfInterestAndGrounds : Prop
  registrarSetsDownWithInitialApplication : Prop

def ValidExParteLeaveToOppose (a : ExParteLeaveToOppose) : Prop :=
  a.personInterestMayBeAffected →
    (a.noticeForLeaveToOpposeDelivered ∧
      a.affidavitStatesNatureOfInterestAndGrounds ∧
      a.registrarSetsDownWithInitialApplication)

inductive ApplicationAllocationTrigger
  | noAnsweringAffidavitOrQuestionOfLawNotice
  | replyingAffidavitDelivered
  | replyingPeriodExpiredWithoutReply
  | noticeOfQuestionOfLawDelivered
  deriving DecidableEq, Repr


structure Rule6RespondentOpposition where
  intentionToOpposeDeliveredWithinStatedPeriod : Prop
  addressWithinTwentyFiveKilometres : Prop
  emailAddressProvidedIfAvailable : Prop
  postalOrFaxAddressProvidedIfAvailable : Prop
  answeringAffidavitDelivered : Prop
  answeringAffidavitWithinFifteenCountedDays : Prop
  relevantDocumentsDelivered : Prop
  raisesQuestionOfLawOnly : Prop
  questionOfLawNoticeWithinAnsweringPeriod : Prop
  questionOfLawSetOut : Prop

def ValidRule6RespondentOpposition (r : Rule6RespondentOpposition) : Prop :=
  r.intentionToOpposeDeliveredWithinStatedPeriod ∧
  r.addressWithinTwentyFiveKilometres ∧
  r.emailAddressProvidedIfAvailable ∧
  r.postalOrFaxAddressProvidedIfAvailable ∧
  (r.answeringAffidavitDelivered →
    (r.answeringAffidavitWithinFifteenCountedDays ∧
      r.relevantDocumentsDelivered)) ∧
  (r.raisesQuestionOfLawOnly →
    (r.questionOfLawNoticeWithinAnsweringPeriod ∧ r.questionOfLawSetOut))

structure Rule6ApplicantReply where
  answeringAffidavitAndDocumentsServed : Prop
  replyingAffidavitDelivered : Prop
  replyingAffidavitWithinTenCountedDays : Prop
  furtherAffidavitsDelivered : Prop
  furtherAffidavitsPermittedByCourt : Prop

def ValidRule6ApplicantReply (r : Rule6ApplicantReply) : Prop :=
  (r.replyingAffidavitDelivered →
    (r.answeringAffidavitAndDocumentsServed ∧
      r.replyingAffidavitWithinTenCountedDays)) ∧
  (r.furtherAffidavitsDelivered → r.furtherAffidavitsPermittedByCourt)

structure Rule6NoOppositionSetDown where
  noIntentionToOpposeDeliveredByStatedDate : Prop
  applicantSetsDownMatter : Prop
  registrarNotifiedBeforeNoonCourtDayButOne : Prop

def ValidRule6NoOppositionSetDown (s : Rule6NoOppositionSetDown) : Prop :=
  s.applicantSetsDownMatter →
    (s.noIntentionToOpposeDeliveredByStatedDate ∧
      s.registrarNotifiedBeforeNoonCourtDayButOne)

structure ApplicationHearingAllocation where
  trigger : ApplicationAllocationTrigger
  daysAfterTrigger : Nat
  applicantApplied : Prop
  respondentAppliedImmediatelyAfterApplicantDefault : Prop
  applicantDefaultPeriodExpired : Prop
  daysToNotifyOppositePartyAfterRegistrarAllocation : Nat

def ValidApplicationHearingAllocation
    (a : ApplicationHearingAllocation) : Prop :=
  (a.applicantApplied → a.daysAfterTrigger ≤ 5) ∧
  (a.respondentAppliedImmediatelyAfterApplicantDefault →
    (¬ a.applicantApplied ∧ a.applicantDefaultPeriodExpired)) ∧
  (a.applicantApplied ∨ a.respondentAppliedImmediatelyAfterApplicantDefault →
    a.daysToNotifyOppositePartyAfterRegistrarAllocation ≤ 5)

structure UrgentApplicationAffidavit where
  circumstancesRenderingMatterUrgentSetOut : Prop
  reasonsSubstantialRedressCannotBeObtainedInDueCourseSetOut : Prop

def ValidUrgentApplicationAffidavit (a : UrgentApplicationAffidavit) : Prop :=
  a.circumstancesRenderingMatterUrgentSetOut ∧
  a.reasonsSubstantialRedressCannotBeObtainedInDueCourseSetOut

def CourtMayDispenseWithOrdinaryFormsAndService
    (a : UrgentApplicationAffidavit) : Prop :=
  ValidUrgentApplicationAffidavit a

def CourtMayDisposeOfUrgentMatterAtOtherTimePlaceOrManner
    (a : UrgentApplicationAffidavit) : Prop :=
  ValidUrgentApplicationAffidavit a


structure ExParteHearingDecision where
  initialApplicationGranted : Prop
  initialApplicationDismissed : Prop
  leaveToOpposeGranted : Prop
  leaveToOpposeDismissed : Prop
  matterAdjourned : Prop
  furtherAffidavitTermsSet : Prop

def ValidExParteHearingDecision (d : ExParteHearingDecision) : Prop :=
  ¬ (d.initialApplicationGranted ∧ d.initialApplicationDismissed) ∧
  ¬ (d.leaveToOpposeGranted ∧ d.leaveToOpposeDismissed) ∧
  (d.matterAdjourned → d.furtherAffidavitTermsSet)

structure ApplicationReturnDayAnticipation where
  orderGrantedExParte : Prop
  returnDayAnticipated : Prop
  noticeHoursBeforeAnticipatedReturnDay : Nat

def ValidApplicationReturnDayAnticipation
    (a : ApplicationReturnDayAnticipation) : Prop :=
  (a.orderGrantedExParte ∧ a.returnDayAnticipated) →
    a.noticeHoursBeforeAnticipatedReturnDay ≥ 24

structure MasterPreFilingReport where
  applicationConcernsEstateOrPersonUnderDisabilityOrTrust : Prop
  applicationCopySubmittedToMasterBeforeRegistrarFiling : Prop
  proposedCuratorOrTrustOfficer : Prop
  proposedPersonSubmittedToMasterBeforeRegistrarFiling : Prop

def ValidMasterPreFilingReport (a : MasterPreFilingReport) : Prop :=
  a.applicationConcernsEstateOrPersonUnderDisabilityOrTrust →
    (a.applicationCopySubmittedToMasterBeforeRegistrarFiling ∧
      (a.proposedCuratorOrTrustOfficer →
        a.proposedPersonSubmittedToMasterBeforeRegistrarFiling))

structure AffidavitStrikeOutApplication where
  matterScandalousVexatiousOrIrrelevant : Prop
  applicantWouldBePrejudicedIfNotStruckOut : Prop
  courtOrdersStrikingOut : Prop

def ValidAffidavitStrikeOutApplication
    (a : AffidavitStrikeOutApplication) : Prop :=
  a.courtOrdersStrikingOut →
    (a.matterScandalousVexatiousOrIrrelevant ∧
      a.applicantWouldBePrejudicedIfNotStruckOut)


structure Rule6AffidavitPeriods where
  answeringAffidavitPeriodDates : List Bool
  replyingAffidavitPeriodDates : List Bool
  urgentOrRule43Exception : Bool

def ValidRule6AffidavitPeriods (p : Rule6AffidavitPeriods) : Prop :=
  rule6CountableDays p.answeringAffidavitPeriodDates
    p.urgentOrRule43Exception ≥ 15 ∧
  rule6CountableDays p.replyingAffidavitPeriodDates
    p.urgentOrRule43Exception ≥ 10

structure UrgentOrderReconsideration where
  orderGrantedInAbsence : Prop
  affectedPersonChoosesReconsideration : Prop
  noticeOfReconsiderationDelivered : Prop

def ValidUrgentOrderReconsideration
    (r : UrgentOrderReconsideration) : Prop :=
  r.affectedPersonChoosesReconsideration →
    (r.orderGrantedInAbsence ∧ r.noticeOfReconsiderationDelivered)

structure ApplicationAffidavitReferral where
  cannotProperlyBeDecidedOnAffidavit : Prop
  applicationDismissed : Prop
  oralEvidenceDirectedOnSpecifiedIssues : Prop
  deponentOrOtherWitnessMayBeSubpoenaed : Prop
  matterReferredToTrialWithDirections : Prop
  otherJustAndExpeditiousOrderMade : Prop

def ValidApplicationAffidavitReferral
    (r : ApplicationAffidavitReferral) : Prop :=
  r.cannotProperlyBeDecidedOnAffidavit →
    (r.applicationDismissed ∨ r.oralEvidenceDirectedOnSpecifiedIssues ∨
      r.deponentOrOtherWitnessMayBeSubpoenaed ∨
      r.matterReferredToTrialWithDirections ∨
      r.otherJustAndExpeditiousOrderMade)

structure ApplicationRenewalPermission where
  courtGrantsLeaveToRenew : Prop
  renewedOnSamePapers : Prop
  furtherAffidavitsRequired : Prop
  furtherAffidavitsAdded : Prop

def ValidApplicationRenewalPermission
    (r : ApplicationRenewalPermission) : Prop :=
  r.courtGrantsLeaveToRenew →
    (r.renewedOnSamePapers ∧
      (r.furtherAffidavitsRequired → r.furtherAffidavitsAdded))

structure InterlocutoryApplication where
  incidentalToPendingProceedings : Prop
  noticeGiven : Prop
  supportingAffidavitsAsCaseRequires : Prop
  setDownAtRegistrarAssignedTimeOrJudgeDirection : Prop

def ValidInterlocutoryApplication (a : InterlocutoryApplication) : Prop :=
  a.incidentalToPendingProceedings →
    (a.noticeGiven ∧ a.supportingAffidavitsAsCaseRequires ∧
      a.setDownAtRegistrarAssignedTimeOrJudgeDirection)

structure ApplicationCounterProceeding where
  counterApplicationBrought : Prop
  partyJoined : Prop
  competentToSameExtentAsActionDefendant : Prop
  applicationPeriodsApplied : Prop
  courtPostponesForGoodCause : Prop

def ValidApplicationCounterProceeding
    (p : ApplicationCounterProceeding) : Prop :=
  (p.counterApplicationBrought ∨ p.partyJoined) →
    (p.competentToSameExtentAsActionDefendant ∧
      p.applicationPeriodsApplied)

def rulesAppliedToAllApplicationProceedings : List Nat := [10, 11, 12, 13, 14]

theorem rule6_applies_rules_10_through_14 :
    rulesAppliedToAllApplicationProceedings = [10, 11, 12, 13, 14] := rfl

theorem rule6_excluded_recess_dates_are_not_counted :
    rule6CountableDays [false, true, false] false = 2 := by
  decide

theorem rule6_urgent_and_rule43_exception_counts_all_dates :
    rule6CountableDays [false, true, false] true = 3 := by
  decide

end SouthAfricanUniformRules
