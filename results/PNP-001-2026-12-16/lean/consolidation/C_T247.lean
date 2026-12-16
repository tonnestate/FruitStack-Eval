-- T247-interval-composition-partial-map-monoid-2026-12-01.md, Z. 11, 13, 14: „The 9 partial maps {0,1} ⇀ {0,1} form a monoid under composition“; „One interval result = 4 bits, independent of interval length“; „Reconstruction from first read a, last write b and the first non-bijective map: none → id/NOT by a = b; conditional → {a ↦ b}; constant → const b“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Card

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
set_option linter.all false

namespace C_T247

abbrev PM := Bool → Option Bool
def idm : PM := fun a => some a
def notm : PM := fun a => some (!a)
/-- comp g f = „erst f, dann g“. -/
def comp (g f : PM) : PM := fun a => (f a).bind g

/-- Z. 11: Monoid (Abschluss ist durch den Typ gegeben; Assoziativität über alle 9³ Tripel, neutrales Element). -/
theorem comp_assoc : ∀ f g h : PM, comp (comp h g) f = comp h (comp g f) := by decide
theorem comp_id : ∀ f : PM, comp f idm = f ∧ comp idm f = f := by decide
theorem card_PM : Fintype.card PM = 9 := by decide

/-- Z. 13: 9 Elemente: 3 Bit reichen nicht, 4 Bit reichen. -/
theorem four_bits : 2 ^ 3 < Fintype.card PM ∧ Fintype.card PM ≤ 2 ^ 4 := by decide

/-! Z. 14: Rekonstruktionsgesetz, allgemein für Wörter beliebiger Länge. -/

def bij (g : PM) : Bool := decide (g = idm) || decide (g = notm)
def isTotal (g : PM) : Bool := (g true).isSome && (g false).isSome

/-- Produkt eines Wortes (erstes Element zuerst angewandt). -/
def prod : List PM → PM
  | [] => idm
  | g :: w => comp (prod w) g

/-- erste nicht-bijektive Abbildung. -/
def fnb : List PM → Option PM
  | [] => none
  | g :: w => if bij g then fnb w else some g

/-- Rekonstruktion aus a, b und erster nicht-bijektiver Abbildung. -/
def R (a b : Bool) : Option PM → PM
  | none => if a = b then idm else notm
  | some h => if isTotal h then (fun _ => some b) else (fun x => if x = a then some b else none)

/-- Endlicher Schritt (Voranstellen einer Abbildung g vor ein Wort mit Rekonstruktion R c b o). -/
theorem step : ∀ (a c b : Bool) (o : Option PM) (g : PM),
    (∀ h, o = some h → bij h = false) →
    g a = some c → R c b o c = some b →
    comp (R c b o) g = R a b (if bij g then o else some g) := by decide

theorem fnb_nonbij : ∀ (w : List PM) h, fnb w = some h → bij h = false := by
  intro w; induction w with
  | nil => intro h e; cases e
  | cons g w ih =>
    intro h e; simp only [fnb] at e
    split at e
    · exact ih h e
    · cases e; simpa using ‹¬ bij g = true›

theorem reconstruction : ∀ (w : List PM) (a b : Bool), prod w a = some b → prod w = R a b (fnb w) := by
  intro w; induction w with
  | nil =>
    intro a b h; simp [prod, idm] at h; subst h; funext x; simp [prod, fnb, R, idm]
  | cons g w ih =>
    intro a b h
    simp only [prod, comp] at h
    cases hg : g a with
    | none => simp [hg] at h
    | some c =>
      simp [hg] at h
      have e := ih c b h
      have hc : R c b (fnb w) c = some b := by rw [← e]; exact h
      have := step a c b (fnb w) g (fnb_nonbij w) hg hc
      simp only [prod, fnb]; rw [e]; exact this

end C_T247

#print axioms C_T247.comp_assoc
#print axioms C_T247.comp_id
#print axioms C_T247.card_PM
#print axioms C_T247.four_bits
#print axioms C_T247.step
#print axioms C_T247.reconstruction
