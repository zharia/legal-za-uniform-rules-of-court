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
  minuteOfDay : Nat
  isSunday : Bool
  isCivilProcessOrAct : Bool
  isWarrantOfArrest : Bool
  courtAuthorisedSundayService : Bool
  serviceAsNearAsPossibleToPreferredHours : Prop
  initiatingApplicationDocument : Prop
  personAlreadyRepresentedByAttorneyOfRecord : Prop
  contentsExplained : Prop
  explanationRecordedInProof : Prop
  serviceUnderForeignSubrule3Or4 : Prop
  courtAuthorisedOtherServer : Prop

def ValidServiceEvent (s : ServiceEvent) : Prop :=
  s.minuteOfDay < 24 * 60 ∧
  ((7 * 60 ≤ s.minuteOfDay ∧ s.minuteOfDay ≤ 19 * 60) ∨
    ((s.minuteOfDay < 7 * 60 ∨ s.minuteOfDay > 19 * 60) ∧
      s.serviceAsNearAsPossibleToPreferredHours)) ∧
  (s.isSunday = false ∨ s.isCivilProcessOrAct = false ∨
    s.isWarrantOfArrest = true ∨ s.courtAuthorisedSundayService = true) ∧
  (s.agent = .initiatingPartyThroughAttorneyOfRecord →
    (s.initiatingApplicationDocument ∧
      s.personAlreadyRepresentedByAttorneyOfRecord)) ∧
  (s.agent = .otherPermittedServer →
    (s.serviceUnderForeignSubrule3Or4 ∨ s.courtAuthorisedOtherServer)) ∧
  s.contentsExplained ∧ s.explanationRecordedInProof

theorem valid_service_explains_contents (s : ServiceEvent)
    (h : ValidServiceEvent s) : s.contentsExplained := by
  rcases h with ⟨_, _, _, _, _, hcontents, _⟩
  exact hcontents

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


/-!
## Rule 4 — clause-specific service, proof and return semantics

This second-layer model preserves the precise alternatives and triggers visible in
Rule 4 of the supplied Uniform Rules transcription. It deliberately treats
external-law references as unresolved dependencies: no content of an unlisted
foreign or domestic instrument is imported.
-/

/-- The Rule 4(1)(a)(i) disability classes are distinct in the source. -/
inductive Rule4DisabilityClass
  | minor
  | otherLegalDisability
  deriving DecidableEq, Repr

/-- The four recipient capacities expressly named by Rule 4(1)(a)(i). -/
inductive Rule4DisabilityRepresentative
  | guardian
  | tutor
  | curator
  | likeRepresentative
  deriving DecidableEq, Repr

inductive Rule4PersonalRecipient
  | personServed
  | representative (capacity : Rule4DisabilityRepresentative)
  deriving DecidableEq, Repr

def Rule4PersonalRecipientValid
    (disability : Option Rule4DisabilityClass)
    (recipient : Rule4PersonalRecipient) : Prop :=
  match disability with
  | none => recipient = .personServed
  | some _ => recipient ≠ .personServed

theorem rule4_personal_service_to_person_without_disability :
    Rule4PersonalRecipientValid none .personServed := by
  rfl

theorem rule4_personal_service_for_disability_requires_representative
    (d : Rule4DisabilityClass) :
    Rule4PersonalRecipientValid (some d) .personServed → False := by
  intro h
  exact h rfl

inductive Rule4ResidentialBuildingKind
  | ordinaryBuilding
  | hotel
  | boardingHouse
  | hostel
  | similarResidentialBuilding
  deriving DecidableEq, Repr

structure Rule4ResidenceDelivery where
  buildingKind : Rule4ResidentialBuildingKind
  moreThanOneOccupantOrFamily : Prop
  deliveredAtRelevantPremises : Prop
  occupiedPortionIdentified : Prop
  recipientApparentlyInCharge : Prop
  recipientApparentlyAtLeastSixteen : Prop

def ValidRule4ResidenceDelivery (e : Rule4ResidenceDelivery) : Prop :=
  e.deliveredAtRelevantPremises ∧
  e.recipientApparentlyInCharge ∧
  e.recipientApparentlyAtLeastSixteen ∧
  ((e.buildingKind ≠ .ordinaryBuilding ∨
      ¬ e.moreThanOneOccupantOrFamily) ∨ e.occupiedPortionIdentified)

theorem rule4_residence_recipient_must_be_at_least_sixteen
    (e : Rule4ResidenceDelivery)
    (h : ValidRule4ResidenceDelivery e) :
    e.recipientApparentlyAtLeastSixteen := h.2.2.1

structure Rule4EmploymentDelivery where
  deliveredAtEmployment : Prop
  recipientApparentlyAtLeastSixteen : Prop
  recipientApparentlyInAuthorityOverPerson : Prop

def ValidRule4EmploymentDelivery (e : Rule4EmploymentDelivery) : Prop :=
  e.deliveredAtEmployment ∧
  e.recipientApparentlyAtLeastSixteen ∧
  e.recipientApparentlyInAuthorityOverPerson

structure Rule4DomiciliumDelivery where
  domiciliumChosen : Prop
  personAtLeastSixteenReceivesCopy : Prop
  nobodyPresent : Prop
  sheriffLeavesCopyAtDomicilium : Prop

def ValidRule4DomiciliumDelivery (e : Rule4DomiciliumDelivery) : Prop :=
  e.domiciliumChosen ∧
  (e.personAtLeastSixteenReceivesCopy ∨
    (e.nobodyPresent ∧ e.sheriffLeavesCopyAtDomicilium))

inductive Rule4PartnershipFallbackRecipient
  | partner
  | proprietor
  | chairperson
  | secretary
  deriving DecidableEq, Repr

structure Rule4PartnershipDelivery where
  hasPlaceOfBusiness : Prop
  servedAtPlaceOfBusinessByParagraphTwoManner : Prop
  noPlaceOfBusiness : Prop
  fallbackRecipient : Option Rule4PartnershipFallbackRecipient
  fallbackServedByMannerSetForthInRule4 : Prop

def ValidRule4PartnershipDelivery (e : Rule4PartnershipDelivery) : Prop :=
  (e.hasPlaceOfBusiness ∨ e.noPlaceOfBusiness) ∧
  ¬ (e.hasPlaceOfBusiness ∧ e.noPlaceOfBusiness) ∧
  (e.hasPlaceOfBusiness →
    e.servedAtPlaceOfBusinessByParagraphTwoManner) ∧
  (e.noPlaceOfBusiness →
    (e.fallbackRecipient.isSome ∧ e.fallbackServedByMannerSetForthInRule4))

inductive Rule4LocalAuthorityRecipient
  | municipalManager
  | personAttendingMunicipalManagersOffice
  deriving DecidableEq, Repr

inductive Rule4StatutoryBodyRecipient
  | secretary
  | similarOfficer
  | boardMember
  | committeeMember
  deriving DecidableEq, Repr

structure Rule4LocalBodyDelivery where
  isLocalAuthority : Prop
  isStatutoryBody : Prop
  localAuthorityRecipient : Option Rule4LocalAuthorityRecipient
  statutoryBodyRecipient : Option Rule4StatutoryBodyRecipient
  mannerProvidedByLaw : Prop

def ValidRule4LocalBodyDelivery (e : Rule4LocalBodyDelivery) : Prop :=
  (e.isLocalAuthority ∨ e.isStatutoryBody) ∧
  (e.isLocalAuthority →
    (e.localAuthorityRecipient.isSome ∨ e.mannerProvidedByLaw)) ∧
  (e.isStatutoryBody →
    (e.statutoryBodyRecipient.isSome ∨ e.mannerProvidedByLaw))

def Rule4ReturnDetailsRequired (m : ServiceMethod) : Prop :=
  m = .residenceOrBusiness ∨
  m = .employment ∨
  m = .domicilium ∨
  m = .companyRegisteredOffice ∨
  m = .partnershipOrAssociation

structure Rule4ReturnOfService where
  method : ServiceMethod
  mannerAndCircumstancesRecorded : Prop

def ValidRule4ReturnOfService (r : Rule4ReturnOfService) : Prop :=
  Rule4ReturnDetailsRequired r.method →
    r.mannerAndCircumstancesRecorded

theorem rule4_return_details_required_for_employment :
    Rule4ReturnDetailsRequired .employment := by
  exact Or.inr (Or.inl rfl)

theorem rule4_return_details_not_required_by_proviso_for_personal_service :
    ¬ Rule4ReturnDetailsRequired .personal := by
  simp [Rule4ReturnDetailsRequired]

structure Rule4ServiceTime where
  hour : Nat
  minute : Nat
  asNearAsPossibleToPreferredWindow : Prop

def WithinRule4PreferredWindow (t : Rule4ServiceTime) : Prop :=
  t.hour < 24 ∧ t.minute < 60 ∧
    7 * 60 ≤ t.hour * 60 + t.minute ∧
    t.hour * 60 + t.minute ≤ 19 * 60

def ValidRule4ServiceTime (t : Rule4ServiceTime) : Prop :=
  t.hour < 24 ∧ t.minute < 60 ∧
  ((WithinRule4PreferredWindow t) ∨
    (¬ WithinRule4PreferredWindow t ∧
      t.asNearAsPossibleToPreferredWindow))

inductive Rule4ExplanationProofInstrument
  | returnOfService
  | affidavit
  | signedReceipt
  deriving DecidableEq, Repr

structure Rule4ExplanationEvidence where
  natureAndContentsExplained : Prop
  instrument : Rule4ExplanationProofInstrument
  recordedInReturn : Prop
  recordedInAffidavit : Prop
  recordedOnSignedReceipt : Prop

def ValidRule4ExplanationEvidence (e : Rule4ExplanationEvidence) : Prop :=
  e.natureAndContentsExplained ∧
  (match e.instrument with
   | .returnOfService => e.recordedInReturn
   | .affidavit => e.recordedInAffidavit
   | .signedReceipt => e.recordedOnSignedReceipt)

inductive Rule4ProofFilingTrigger
  | matterSetDown
  | knowledgeMatterDefended
  | registrarRequestsFiling
  | legalPractitionerMandateTerminated
  deriving DecidableEq, Repr

structure Rule4ProofFilingEvent where
  trigger : Rule4ProofFilingTrigger
  eachProofDocumentFiled : Prop

def ValidRule4ProofFilingEvent (e : Rule4ProofFilingEvent) : Prop :=
  e.eachProofDocumentFiled

theorem each_rule4_filing_trigger_is_independently_represented
    (t : Rule4ProofFilingTrigger) :
    ∃ e : Rule4ProofFilingEvent, e.trigger = t := by
  exact ⟨⟨t, True⟩, rfl⟩

inductive Rule4ForeignCertifier
  | headSouthAfricanMission
  | missionOrTradeOfficePublicServiceOfficer
  | foreignDiplomaticOrConsularOfficerActingForRepublic
  | foreignCountryDiplomaticOrConsularOfficerInRepublic
  | foreignJusticeDepartmentHeadOrDelegate
  deriving DecidableEq, Repr

structure Rule4ForeignServiceThreeA where
  certifier : Rule4ForeignCertifier
  certificateStatesServerAuthorisedUnderCountryLaw : Prop
  serverEffectedService : Prop

def ValidRule4ForeignServiceThreeA (e : Rule4ForeignServiceThreeA) : Prop :=
  e.certificateStatesServerAuthorisedUnderCountryLaw ∧
  e.serverEffectedService

inductive Rule4ThreeBServer
  | headSouthAfricanMission
  | missionPublicServiceOfficer
  deriving DecidableEq, Repr

structure Rule4ForeignServiceThreeB where
  server : Rule4ThreeBServer
  foreignLawPermitsService : Prop
  noForeignLawProhibitsService : Prop
  foreignAuthoritiesHaveNotObjected : Prop

def ValidRule4ForeignServiceThreeB (e : Rule4ForeignServiceThreeB) : Prop :=
  e.foreignLawPermitsService ∨
  (e.noForeignLawProhibitsService ∧
    e.foreignAuthoritiesHaveNotObjected)

inductive Rule4EnumeratedCountry
  | australia | botswana | finland | france | hongKong | lesotho | malawi
  | newZealand | spain | swaziland | unitedKingdom | zimbabwe
  | stateGrantedIndependenceByLaw
  deriving DecidableEq, Repr

structure Rule4ForeignPractitionerRoute where
  country : Rule4EnumeratedCountry
  practitionerIsAttorneySolicitorNotaryOrLegalPractitioner : Prop
  authorisedUnderCountryLawToServe : Prop

def ValidRule4ForeignPractitionerRoute
    (e : Rule4ForeignPractitionerRoute) : Prop :=
  e.practitionerIsAttorneySolicitorNotaryOrLegalPractitioner ∧
  e.authorisedUnderCountryLawToServe

structure Rule4ForeignTranslationBundle where
  translatedIntoOfficialLanguageOfDestinationOrPart : Prop
  translationIsSworn : Prop
  certifiedCopyOfOriginal : Prop
  certifiedCopyOfTranslation : Prop

def ValidRule4ForeignTranslationBundle
    (e : Rule4ForeignTranslationBundle) : Prop :=
  e.translatedIntoOfficialLanguageOfDestinationOrPart ∧
  e.translationIsSworn ∧
  e.certifiedCopyOfOriginal ∧
  e.certifiedCopyOfTranslation

structure Rule4ForeignTransmission where
  serviceUnderSubruleThree : Prop
  deliveredToRegistrar : Prop
  registrarTransmitsToDirectorGeneral : Prop
  destinationIndicatedByDirectorGeneral : Prop
  registrarSatisfiedSufficientTimeForService : Prop
  translationAccompaniesTransmission : Prop

def ValidRule4ForeignTransmission (e : Rule4ForeignTransmission) : Prop :=
  e.serviceUnderSubruleThree →
    (e.deliveredToRegistrar ∧
      e.registrarTransmitsToDirectorGeneral ∧
      e.destinationIndicatedByDirectorGeneral ∧
      e.registrarSatisfiedSufficientTimeForService ∧
      e.translationAccompaniesTransmission)

inductive Rule4DomesticProofRoute
  | sheriffReturn
  | nonSheriffAffidavit
  | signedReceiptForEnumeratedRecipient
  deriving DecidableEq, Repr

structure Rule4DomesticProofEvidence where
  route : Rule4DomesticProofRoute
  proofProduced : Prop

def ValidRule4DomesticProofEvidence (e : Rule4DomesticProofEvidence) : Prop :=
  e.proofProduced

structure Rule4ForeignCertificateA where
  identifiesServer : Prop
  statesAuthorityUnderForeignLaw : Prop
  statesComplianceWithForeignLaw : Prop
  mannerAndDateOfService : Prop
  dulyAuthenticatedForSubruleFour : Prop

def ValidRule4ForeignCertificateA (e : Rule4ForeignCertificateA)
    (serviceUnderSubruleFour : Prop) : Prop :=
  e.identifiesServer ∧
  e.statesAuthorityUnderForeignLaw ∧
  e.statesComplianceWithForeignLaw ∧
  e.mannerAndDateOfService ∧
  (serviceUnderSubruleFour → e.dulyAuthenticatedForSubruleFour)

structure Rule4ForeignCertificateB where
  statesServiceEffected : Prop
  mannerAndDateOfService : Prop
  affirmsForeignLawPermissionOrNoProhibition : Prop
  affirmsNoForeignAuthorityObjection : Prop

def ValidRule4ForeignCertificateB (e : Rule4ForeignCertificateB) : Prop :=
  e.statesServiceEffected ∧
  e.mannerAndDateOfService ∧
  e.affirmsForeignLawPermissionOrNoProhibition ∧
  e.affirmsNoForeignAuthorityObjection

def Rule4SheriffReturnAuthenticationRequired
    (servedWithinRepublic : Prop)
    (sheriffOutsideIssuingCourtJurisdiction : Prop) : Prop :=
  ¬ (servedWithinRepublic ∧ sheriffOutsideIssuingCourtJurisdiction)

structure Rule4ProofFurnishing where
  proofAndServedDocumentFurnishedWithoutDelayToRequester : Prop

def ValidRule4ProofFurnishing (e : Rule4ProofFurnishing) : Prop :=
  e.proofAndServedDocumentFurnishedWithoutDelayToRequester

structure Rule4IncomingForeignRequest where
  qualifyingRequestReceivedAndTransmittedToRegistrar : Prop
  processCopiesSentToServer : Nat
  translationRequired : Prop
  translationCopiesSentToServer : Nat

def ValidRule4IncomingForeignRequest (e : Rule4IncomingForeignRequest) : Prop :=
  e.qualifyingRequestReceivedAndTransmittedToRegistrar →
    (e.processCopiesSentToServer = 2 ∧
      (e.translationRequired → e.translationCopiesSentToServer = 2))

structure Rule4IncomingServiceDelivery where
  oneProcessOrCitationCopyDelivered : Prop
  translationExists : Prop
  oneTranslationCopyDeliveredWhenPresent : Prop

def ValidRule4IncomingServiceDelivery (e : Rule4IncomingServiceDelivery) : Prop :=
  e.oneProcessOrCitationCopyDelivered ∧
  (e.translationExists → e.oneTranslationCopyDeliveredWhenPresent)

structure Rule4IncomingServiceReturn where
  oneProcessOrCitationCopyReturnedToRegistrar : Prop
  affidavitBeforeSpecifiedOfficer : Prop
  proofVerifiedBySheriffSealOrRegistrarSealAsApplicable : Prop
  costParticularsReturned : Prop

def ValidRule4IncomingServiceReturn (e : Rule4IncomingServiceReturn) : Prop :=
  e.oneProcessOrCitationCopyReturnedToRegistrar ∧
  e.affidavitBeforeSpecifiedOfficer ∧
  e.proofVerifiedBySheriffSealOrRegistrarSealAsApplicable ∧
  e.costParticularsReturned

structure Rule4IncomingServiceTaxation where
  chargesSubmittedToTaxingMaster : Prop
  taxingMasterCertifiesCorrectChargesOrAmount : Prop

def ValidRule4IncomingServiceTaxation (e : Rule4IncomingServiceTaxation) : Prop :=
  e.chargesSubmittedToTaxingMaster →
    e.taxingMasterCertifiesCorrectChargesOrAmount

structure Rule4IncomingServiceFormJReturn where
  requestReturnedToDirectorGeneral : Prop
  proofReturnedWithFormJCertificate : Prop
  formJSealedWithDivisionSeal : Prop
  costParticularsReturned : Prop
  taxingMasterCertificateOrCopyReturned : Prop

def ValidRule4IncomingServiceFormJReturn
    (e : Rule4IncomingServiceFormJReturn) : Prop :=
  e.requestReturnedToDirectorGeneral ∧
  e.proofReturnedWithFormJCertificate ∧
  e.formJSealedWithDivisionSeal ∧
  e.costParticularsReturned ∧
  e.taxingMasterCertificateOrCopyReturned



/-- Rule 4(2): alternative directions are available only when the listed
    methods cannot be used and an application is made; the Rule 5(2) cross-
    reference is retained without importing material beyond that Rule's text. -/
structure Rule4AlternativeServiceDirection where
  listedMethodsImpossible : Prop
  applicationByPersonWishingService : Prop
  courtGivesDirections : Prop
  personKnownOrBelievedWithinRepublic : Prop
  whereaboutsCannotBeAscertained : Prop
  Rule5SubruleTwoAppliedMutatisMutandis : Prop

def CourtMayGiveRule4AlternativeServiceDirections
    (e : Rule4AlternativeServiceDirection) : Prop :=
  e.listedMethodsImpossible ∧ e.applicationByPersonWishingService

def ValidRule4AlternativeServiceDirection
    (e : Rule4AlternativeServiceDirection) : Prop :=
  (e.courtGivesDirections →
    CourtMayGiveRule4AlternativeServiceDirections e) ∧
  ((e.personKnownOrBelievedWithinRepublic ∧
      e.whereaboutsCannotBeAscertained ∧ e.courtGivesDirections) →
    e.Rule5SubruleTwoAppliedMutatisMutandis)

theorem rule4_alternative_directions_require_impossibility_and_application
    (e : Rule4AlternativeServiceDirection)
    (h : ValidRule4AlternativeServiceDirection e)
    (hd : e.courtGivesDirections) :
    e.listedMethodsImpossible ∧ e.applicationByPersonWishingService :=
  h.1 hd

/-- Rule 4(9) is represented as a referral to the governing service law only.
    No content of that law is imported by this model. -/
structure Rule4StateServiceCrossReference where
  defendantOrRespondentIsStateOrganOrNamedOfficialInOfficialCapacity : Prop
  initiatingSummonsOrNotice : Prop
  serviceUnderGoverningLawCrossReference : Prop

def ValidRule4StateServiceCrossReference
    (e : Rule4StateServiceCrossReference) : Prop :=
  (e.defendantOrRespondentIsStateOrganOrNamedOfficialInOfficialCapacity ∧
      e.initiatingSummonsOrNotice) →
    e.serviceUnderGoverningLawCrossReference

/-- Rule 4(10) confers a power, not an automatic further-step duty. -/
structure Rule4FurtherServiceSteps where
  courtNotSatisfiedWithEffectiveness : Prop
  courtOrdersFurtherSteps : Prop

def CourtMayOrderFurtherRule4ServiceSteps
    (e : Rule4FurtherServiceSteps) : Prop :=
  e.courtNotSatisfiedWithEffectiveness

def ValidRule4FurtherServiceSteps (e : Rule4FurtherServiceSteps) : Prop :=
  e.courtOrdersFurtherSteps →
    CourtMayOrderFurtherRule4ServiceSteps e

theorem rule4_further_steps_are_not_automatic
    (e : Rule4FurtherServiceSteps)
    (h : ValidRule4FurtherServiceSteps e)
    (hsatisfied : ¬ e.courtNotSatisfiedWithEffectiveness) :
    ¬ e.courtOrdersFurtherSteps := by
  intro horder
  exact hsatisfied (h horder)

/-- Rule 4(13) requires the proof affidavit to be sworn before one of the
    expressly named officers. -/
inductive Rule4IncomingProofAttestingOfficer
  | magistrate
  | justiceOfThePeace
  | commissionerOfOaths
  deriving DecidableEq, Repr

structure Rule4IncomingProofAttestation where
  officer : Rule4IncomingProofAttestingOfficer
  affidavitMadeBeforeOfficer : Prop
  sheriffCertificateAndSealWhenSheriffServed : Prop
  registrarCertificateAndSealWhenJudgeAppointedPersonServed : Prop
  serviceBySheriffOrSheriff : Prop
  serviceByJudgeAppointedPerson : Prop

def ValidRule4IncomingProofAttestation
    (e : Rule4IncomingProofAttestation) : Prop :=
  (e.serviceBySheriffOrSheriff ∨ e.serviceByJudgeAppointedPerson) ∧
  ¬ (e.serviceBySheriffOrSheriff ∧ e.serviceByJudgeAppointedPerson) ∧
  e.affidavitMadeBeforeOfficer ∧
  (e.serviceBySheriffOrSheriff →
    e.sheriffCertificateAndSealWhenSheriffServed) ∧
  (e.serviceByJudgeAppointedPerson →
    e.registrarCertificateAndSealWhenJudgeAppointedPersonServed)




theorem rule4_personal_service_to_minor_via_guardian :
    Rule4PersonalRecipientValid (some .minor) (.representative .guardian) := by
  simp [Rule4PersonalRecipientValid]

theorem rule4_personal_service_to_person_under_disability_via_tutor :
    Rule4PersonalRecipientValid (some .otherLegalDisability) (.representative .tutor) := by
  simp [Rule4PersonalRecipientValid]

theorem rule4_personal_service_via_curator :
    Rule4PersonalRecipientValid (some .otherLegalDisability) (.representative .curator) := by
  simp [Rule4PersonalRecipientValid]

theorem rule4_personal_service_via_like_representative :
    Rule4PersonalRecipientValid (some .otherLegalDisability) (.representative .likeRepresentative) := by
  simp [Rule4PersonalRecipientValid]

theorem rule4_preferred_service_window_includes_0700 :
    WithinRule4PreferredWindow ⟨7, 0, True⟩ := by
  simp [WithinRule4PreferredWindow]

theorem rule4_preferred_service_window_includes_1900 :
    WithinRule4PreferredWindow ⟨19, 0, True⟩ := by
  simp [WithinRule4PreferredWindow]



/-!
## Rule 5 — edictal citation and leave for foreign service

The model separates instituting process from later documents, the required
application particulars, non-personal-service inquiries, publication-form
conditions and the distinct hearing request route. It does not import foreign
service law or any material outside the documented Uniform Rules corpus.
-/

structure Rule5InstitutingProcessApplication where
  processInstitutesProceedings : Prop
  serviceOutsideRepublic : Prop
  applicationMadeToCourt : Prop
  courtLeaveGranted : Prop
  natureAndExtentOfClaimSetOutConcisely : Prop
  groundsOfClaimSetOut : Prop
  jurisdictionGroundsSetOut : Prop
  mannerOfServiceRequested : Prop
  serviceOtherThanPersonalRequested : Prop
  lastKnownWhereaboutsSetOut : Prop
  inquiriesToAscertainPresentWhereaboutsSetOut : Prop
  courtOrdersMannerOfService : Prop
  courtOrdersTimeForNoticeToDefendOrOtherStep : Prop
  serviceByPublicationOrdered : Prop
  publicationFormNearFirstScheduleForm1 : Prop
  publicationFormApprovedByRegistrar : Prop
  publicationFormSignedByRegistrar : Prop

def Rule5LeaveRequired (a : Rule5InstitutingProcessApplication) : Prop :=
  a.processInstitutesProceedings ∧ a.serviceOutsideRepublic

def ValidRule5InstitutingProcessApplication
    (a : Rule5InstitutingProcessApplication) : Prop :=
  (Rule5LeaveRequired a →
    (a.applicationMadeToCourt ∧ a.courtLeaveGranted)) ∧
  (a.courtLeaveGranted →
    (a.natureAndExtentOfClaimSetOutConcisely ∧
      a.groundsOfClaimSetOut ∧
      a.jurisdictionGroundsSetOut ∧
      a.mannerOfServiceRequested ∧
      a.courtOrdersMannerOfService ∧
      a.courtOrdersTimeForNoticeToDefendOrOtherStep ∧
      (¬ a.serviceOtherThanPersonalRequested ∨
        (a.lastKnownWhereaboutsSetOut ∧
          a.inquiriesToAscertainPresentWhereaboutsSetOut)) ∧
      (¬ a.serviceByPublicationOrdered ∨
        (a.publicationFormNearFirstScheduleForm1 ∧
          a.publicationFormApprovedByRegistrar ∧
          a.publicationFormSignedByRegistrar))))

theorem rule5_instituting_process_abroad_requires_leave
    (a : Rule5InstitutingProcessApplication)
    (h : ValidRule5InstitutingProcessApplication a)
    (hi : a.processInstitutesProceedings)
    (hf : a.serviceOutsideRepublic) :
    a.courtLeaveGranted := by
  exact (h.1 ⟨hi, hf⟩).2

theorem rule5_instituting_process_nonpersonal_route_requires_whereabouts_and_inquiries
    (a : Rule5InstitutingProcessApplication)
    (h : ValidRule5InstitutingProcessApplication a)
    (hleave : a.courtLeaveGranted)
    (hnonpersonal : a.serviceOtherThanPersonalRequested) :
    a.lastKnownWhereaboutsSetOut ∧
      a.inquiriesToAscertainPresentWhereaboutsSetOut := by
  have hdetails := h.2 hleave
  rcases hdetails with ⟨_, _, _, _, _, _, hservice, _⟩
  rcases hservice with hpersonal | hfacts
  · exact False.elim (hpersonal hnonpersonal)
  · exact hfacts

theorem rule5_publication_requires_form_and_registrar_approval_and_signature
    (a : Rule5InstitutingProcessApplication)
    (h : ValidRule5InstitutingProcessApplication a)
    (hleave : a.courtLeaveGranted)
    (hpublication : a.serviceByPublicationOrdered) :
    a.publicationFormNearFirstScheduleForm1 ∧
      a.publicationFormApprovedByRegistrar ∧
      a.publicationFormSignedByRegistrar := by
  have hdetails := h.2 hleave
  rcases hdetails with ⟨_, _, _, _, _, _, _, hpublication⟩
  rcases hpublication with hnot | hform
  · exact False.elim (hnot hpublication)
  · exact hform

inductive Rule5OtherDocumentLeaveRoute
  | applicationUnderSubruleTwo
  | requestAtHearing
  deriving DecidableEq, Repr

structure Rule5OtherDocumentForeignService where
  documentDoesNotInstituteProceedings : Prop
  serviceOutsideRepublic : Prop
  leaveRequested : Prop
  route : Rule5OtherDocumentLeaveRoute
  applicationPapersFiled : Prop
  courtMayActOnInformationFromBarOrOtherManner : Prop
  courtLeaveGranted : Prop
  courtOrdersMannerOfService : Prop

def ValidRule5OtherDocumentForeignService
    (e : Rule5OtherDocumentForeignService) : Prop :=
  (e.documentDoesNotInstituteProceedings ∧
    e.serviceOutsideRepublic ∧ e.leaveRequested) →
    (match e.route with
     | .applicationUnderSubruleTwo =>
         e.applicationPapersFiled ∧ e.courtLeaveGranted
     | .requestAtHearing =>
         (¬ e.applicationPapersFiled ∧
           e.courtMayActOnInformationFromBarOrOtherManner ∧
           e.courtLeaveGranted)) ∧
      e.courtOrdersMannerOfService

theorem rule5_hearing_request_for_other_document_needs_no_filed_papers
    (e : Rule5OtherDocumentForeignService)
    (h : ValidRule5OtherDocumentForeignService e)
    (htrigger : e.documentDoesNotInstituteProceedings ∧
      e.serviceOutsideRepublic ∧ e.leaveRequested)
    (hroute : e.route = .requestAtHearing) :
    ¬ e.applicationPapersFiled := by
  have hvalid := h htrigger
  rw [hroute] at hvalid
  exact hvalid.1.1



/-!
## Rule 6 — clause-specific urgent ex parte, Master and affidavit safeguards

These refinements preserve the exact conditional routes in Rule 6(4), (9)–(10)
and (15). Rule 57 and trust references remain cross-reference identities;
no substantive external instrument content is imported.
-/

structure Rule6UrgentExParteSupplement where
  exParteApplicationIsUrgent : Prop
  urgencyBasisAndReliedOnLawSetOut : Prop

def ValidRule6UrgentExParteSupplement
    (e : Rule6UrgentExParteSupplement) : Prop :=
  e.exParteApplicationIsUrgent →
    e.urgencyBasisAndReliedOnLawSetOut

def CourtMayHearUrgentExParteApplicationInChambers
    (e : Rule6UrgentExParteSupplement) : Prop :=
  e.exParteApplicationIsUrgent

def Rule6SubruleTwelveMayApplyToUrgentExParteApplication
    (e : Rule6UrgentExParteSupplement) : Prop :=
  e.exParteApplicationIsUrgent

theorem rule6_urgent_ex_parte_requires_basis_and_relied_on_law
    (e : Rule6UrgentExParteSupplement)
    (h : ValidRule6UrgentExParteSupplement e)
    (hu : e.exParteApplicationIsUrgent) :
    e.urgencyBasisAndReliedOnLawSetOut :=
  h hu

inductive Rule6MasterSubmissionKind
  | deceasedEstate
  | allegedProdigal
  | personUnderLegalDisability
  | proposedCurator
  | trustAdministratorOrTrusteeUnderDeedOrContract
  | testamentaryTrustAdministratorOrTrustee
  deriving DecidableEq, Repr

structure Rule6MasterSubmission where
  kind : Rule6MasterSubmissionKind
  applicationUnderRule57 : Prop
  Rule57OtherwiseRequiresMasterSubmission : Prop
  applicationCopySubmittedToMasterBeforeRegistrarFiling : Prop
  curatorOrOtherPersonSuggestedForAppointment : Prop
  suggestedPersonSubmittedToMasterForReport : Prop

def Rule6MasterSubmissionRequired (e : Rule6MasterSubmission) : Prop :=
  ¬ e.applicationUnderRule57 ∨
    e.Rule57OtherwiseRequiresMasterSubmission

def ValidRule6MasterSubmission (e : Rule6MasterSubmission) : Prop :=
  (Rule6MasterSubmissionRequired e →
    e.applicationCopySubmittedToMasterBeforeRegistrarFiling) ∧
  ((Rule6MasterSubmissionRequired e ∧
      e.curatorOrOtherPersonSuggestedForAppointment) →
    e.suggestedPersonSubmittedToMasterForReport)

theorem rule6_master_submission_required_for_alleged_prodigal
    (e : Rule6MasterSubmission)
    (hnot57 : ¬ e.applicationUnderRule57) :
    Rule6MasterSubmissionRequired e :=
  Or.inl hnot57

theorem rule6_rule57_master_exception_applies_only_when_rule57_does_not_require
    (e : Rule6MasterSubmission)
    (h57 : e.applicationUnderRule57)
    (hnototherwise : ¬ e.Rule57OtherwiseRequiresMasterSubmission) :
    ¬ Rule6MasterSubmissionRequired e := by
  intro h
  rcases h with hnot57 | hotherwise
  · exact hnot57 h57
  · exact hnototherwise hotherwise

inductive Rule6AffidavitMatterClass
  | scandalous
  | vexatious
  | irrelevant
  deriving DecidableEq, Repr

structure Rule6AffidavitStrikeOutDisposition where
  applicationMade : Prop
  matterClass : Rule6AffidavitMatterClass
  applicantWouldBePrejudicedIfNotStruckOut : Prop
  courtOrdersStrikeOut : Prop
  courtOrdersCosts : Prop
  costsOnAttorneyAndClientScale : Prop

def CourtMayStrikeOutRule6AffidavitMatter
    (e : Rule6AffidavitStrikeOutDisposition) : Prop :=
  e.applicationMade ∧
    e.applicantWouldBePrejudicedIfNotStruckOut

def CourtMayMakeRule6AffidavitStrikeOutCostsOrder
    (e : Rule6AffidavitStrikeOutDisposition) : Prop :=
  e.courtOrdersStrikeOut

def ValidRule6AffidavitStrikeOutDisposition
    (e : Rule6AffidavitStrikeOutDisposition) : Prop :=
  (e.courtOrdersStrikeOut →
    CourtMayStrikeOutRule6AffidavitMatter e) ∧
  (e.costsOnAttorneyAndClientScale → e.courtOrdersCosts) ∧
  (e.courtOrdersCosts → e.courtOrdersStrikeOut)

theorem rule6_affidavit_strike_out_requires_application_and_prejudice
    (e : Rule6AffidavitStrikeOutDisposition)
    (h : ValidRule6AffidavitStrikeOutDisposition e)
    (horder : e.courtOrdersStrikeOut) :
    e.applicationMade ∧
      e.applicantWouldBePrejudicedIfNotStruckOut :=
  h.1 horder

structure Rule6StateServicePeriod where
  appliesToStateOrNamedOfficialInOfficialCapacity : Prop
  periodIsForRule6SubruleFiveParagraphBOrRuleNisiReturn : Prop
  daysAfterService : Nat
  courtSpeciallyAuthorisesShorterPeriod : Prop

def ValidRule6StateServicePeriod (e : Rule6StateServicePeriod) : Prop :=
  (e.appliesToStateOrNamedOfficialInOfficialCapacity ∧
      e.periodIsForRule6SubruleFiveParagraphBOrRuleNisiReturn) →
    (e.daysAfterService ≥ 15 ∨
      e.courtSpeciallyAuthorisesShorterPeriod)

theorem rule6_state_service_period_has_fifteen_day_default
    (e : Rule6StateServicePeriod)
    (h : ValidRule6StateServicePeriod e)
    (hscope : e.appliesToStateOrNamedOfficialInOfficialCapacity ∧
      e.periodIsForRule6SubruleFiveParagraphBOrRuleNisiReturn)
    (hnoShorter : ¬ e.courtSpeciallyAuthorisesShorterPeriod) :
    e.daysAfterService ≥ 15 := by
  rcases h hscope with hdays | hshorter
  · exact hdays
  · exact False.elim (hnoShorter hshorter)




theorem rule6_master_submission_required_when_rule57_so_provides
    (e : Rule6MasterSubmission)
    (hotherwise : e.Rule57OtherwiseRequiresMasterSubmission) :
    Rule6MasterSubmissionRequired e :=
  Or.inr hotherwise

theorem rule6_strike_out_cannot_be_ordered_without_prejudice
    (e : Rule6AffidavitStrikeOutDisposition)
    (h : ValidRule6AffidavitStrikeOutDisposition e)
    (hnoPrejudice : ¬ e.applicantWouldBePrejudicedIfNotStruckOut) :
    ¬ e.courtOrdersStrikeOut := by
  intro horder
  exact hnoPrejudice (h.1 horder).2

theorem rule6_fourteen_day_state_period_requires_shorter_period_authorisation
    (e : Rule6StateServicePeriod)
    (h : ValidRule6StateServicePeriod e)
    (hscope : e.appliesToStateOrNamedOfficialInOfficialCapacity ∧
      e.periodIsForRule6SubruleFiveParagraphBOrRuleNisiReturn)
    (hdays : e.daysAfterService = 14) :
    e.courtSpeciallyAuthorisesShorterPeriod := by
  rcases h hscope with hminimum | hauthorised
  · omega
  · exact hauthorised

theorem rule6_fifteen_day_state_period_satisfies_default
    (e : Rule6StateServicePeriod)
    (_hscope : e.appliesToStateOrNamedOfficialInOfficialCapacity ∧
      e.periodIsForRule6SubruleFiveParagraphBOrRuleNisiReturn)
    (hdays : e.daysAfterService ≥ 15) :
    ValidRule6StateServicePeriod e := by
  intro _
  exact Or.inl hdays

theorem rule6_twenty_three_hour_return_day_notice_is_insufficient
    (a : ApplicationReturnDayAnticipation)
    (horder : a.orderGrantedExParte)
    (hreturn : a.returnDayAnticipated)
    (hnotice : a.noticeHoursBeforeAnticipatedReturnDay = 23) :
    ¬ ValidApplicationReturnDayAnticipation a := by
  intro hvalid
  have hminimum := hvalid ⟨horder, hreturn⟩
  omega




theorem rule4_invalid_service_clock_time_rejected
    (t : Rule4ServiceTime)
    (hhour : t.hour ≥ 24) :
    ¬ ValidRule4ServiceTime t := by
  intro h
  exact (Nat.not_lt_of_ge hhour) h.1


end SouthAfricanUniformRules
