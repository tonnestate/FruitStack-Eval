-- T248-guarded-symbol-bit-certificate-2026-12-01.md, Z. 13, 17: „Witness β_t = written symbol, relevant only at the bijective events (id, NOT); conditional and constant events fix (A_t, B_t) from K; empty map invalid“; „6 visit words contain NOT with non-NOT root; in 4 … e.g. (1↦0)∘NOT = (0↦0)“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Card

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
set_option linter.all false

namespace C_T248

abbrev PM := Bool → Option Bool
def idm : PM := fun a => some a
def notm : PM := fun a => some (!a)
def empty : PM := fun _ => none
def comp (g f : PM) : PM := fun a => (f a).bind g

/-- Nicht-bijektive nichtleere Ereignisse legen das geschriebene Symbol fest. -/
theorem nonbij_fix_write : ∀ g : PM, g ≠ empty → g ≠ idm → g ≠ notm →
    ∃ b, ∀ a b', g a = some b' → b' = b := by decide

/-- Bedingte Ereignisse (genau ein definierter Punkt) legen auch das gelesene Symbol fest. -/
theorem conditional_fix_read : ∀ g : PM, (g true = none) ≠ (g false = none) →
    ∃ a, ∀ a', g a' ≠ none → a' = a := by decide

/-- Bijektive Ereignisse legen das geschriebene Symbol nicht fest (beide Werte möglich). -/
theorem bij_write_free : ∀ g : PM, (g = idm ∨ g = notm) → ∀ b, ∃ a, g a = some b := by decide

/-- Leere Abbildung: an keinem Punkt definiert (ungültig). -/
theorem empty_invalid : ∀ a, empty a = none := fun _ => rfl

/-- Z. 17 Beispiel: (1↦0) ∘ NOT = (0↦0). -/
theorem example_comp :
    comp (fun x => if x = true then some false else none) notm
      = (fun x => if x = false then some false else none) := by decide

end C_T248

#print axioms C_T248.nonbij_fix_write
#print axioms C_T248.conditional_fix_read
#print axioms C_T248.bij_write_free
#print axioms C_T248.empty_invalid
#print axioms C_T248.example_comp
