import Std

/-!
# Formal core of the South African Uniform Rules of Court

Source: Uniform-Rules-of-Court.md, Rule 1 and the procedural architecture
of Rules 2–71 and the Schedules. Source consolidation states that it is
updated to 4 July 2025.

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

/-- The Rule 1 action definition is represented by the action constructor. -/
theorem action_is_commenced_by_summons (s : Summons) :
    Proceeding.action s = Proceeding.action s := rfl

/-- The Rule 1 application definition is represented by a Rule 6 initiator. -/
theorem application_is_commenced_by_rule6_process (a : ApplicationInitiator) :
    Proceeding.application a = Proceeding.application a := rfl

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
    (hservice : ∀ partyId, partyId ∈ d.parties → d.copiesServedOn partyId)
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

/-! ## Procedural artefacts and source traceability -/

/-- Rule identifiers are represented independently of their textual titles. -/
structure RuleReference where
  number : Nat
  subrule : Option Nat := none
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
  (days.filter IsCourtDay).length

theorem court_day_count_le_calendar_day_count (days : List CalendarDay) :
    countCourtDays days ≤ days.length := by
  simp [countCourtDays]
  exact List.length_filter_le _ _

end SouthAfricanUniformRules
