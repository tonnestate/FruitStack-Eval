-- T246-control-trace-reset-parity-read-elimination-2026-12-01.md, Z. 12–13, 25: „Exactly 9 partial maps on {0,1} (3² partial functions)“; „Classes: identity, negation, reset (constant or conditional) — every map defined on ≤ 1 point or constant fixes its output“; „only conditional events (4 of the 9 maps) impose a check ‚value ∈ dom g_t‘“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Card

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
set_option linter.all false

namespace C_T246

/-- Partielle Symbolabbildung {0,1} ⇀ {0,1}. -/
abbrev PM := Bool → Option Bool

def idm : PM := fun a => some a
def notm : PM := fun a => some (!a)
def total (g : PM) : Prop := ∀ a, g a ≠ none
instance (g : PM) : Decidable (total g) := by unfold total; infer_instance
/-- „Reset“: Ausgabe fest (auf dem Definitionsbereich nur ein Ausgabewert). -/
def reset (g : PM) : Prop := ∃ b, ∀ a b', g a = some b' → b' = b
instance (g : PM) : Decidable (reset g) := by unfold reset; infer_instance
/-- bedingt = genau auf einem Punkt definiert. -/
def conditional (g : PM) : Prop := (g true = none ∧ g false ≠ none) ∨ (g true ≠ none ∧ g false = none)
instance (g : PM) : Decidable (conditional g) := by unfold conditional; infer_instance

/-- Z. 12: genau 9 partielle Abbildungen. -/
theorem card_PM : Fintype.card PM = 9 := by decide

/-- Z. 13: jede Abbildung ist Identität, Negation oder Reset (konstant oder bedingt, inkl. leer). -/
theorem classes : ∀ g : PM, g = idm ∨ g = notm ∨ reset g := by decide

/-- Reset-Klasse = konstant (total) oder auf ≤ 1 Punkt definiert. -/
theorem reset_iff : ∀ g : PM, g ≠ idm → g ≠ notm → (reset g ↔ ((total g ∧ g true = g false) ∨ ¬ total g)) := by decide

/-- Z. 25: genau 4 der 9 Abbildungen sind bedingt (auf genau einem Punkt definiert); total sind 4, leer 1. -/
theorem card_conditional : (Finset.univ.filter fun g : PM => conditional g).card = 4 := by decide
theorem card_total : (Finset.univ.filter fun g : PM => total g).card = 4 := by decide

end C_T246

#print axioms C_T246.card_PM
#print axioms C_T246.classes
#print axioms C_T246.reset_iff
#print axioms C_T246.card_conditional
#print axioms C_T246.card_total
