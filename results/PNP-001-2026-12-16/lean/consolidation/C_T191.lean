-- T191-time-separation-graph-operations-2026-11-30.md, Z. 51–56: „Eliminating a vertex v of degree d gives R(N(v)) = ‚N(v) uses ≤ 2 colours‘. d = 1, 2: trivial (3/3 and 9/9). d = 3: 21/27; d = 4: 45/81; d = 5: 93/243 … Degree ≤ 2 is fill-in-free“
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false

namespace C_T191

/-- Projektion nach Elimination von v: Nachbarfärbung x ist fortsetzbar ⇔ es gibt eine freie Farbe für v. -/
def extendable {d : ℕ} (x : Fin d → Fin 3) : Prop := ∃ c : Fin 3, ∀ i, x i ≠ c
instance {d} (x : Fin d → Fin 3) : Decidable (extendable x) := by unfold extendable; infer_instance

theorem ext_iff_not_surj (d : ℕ) (x : Fin d → Fin 3) : extendable x ↔ ¬ Function.Surjective x := by
  unfold extendable Function.Surjective
  constructor
  · rintro ⟨c, hc⟩ hs; obtain ⟨i, hi⟩ := hs c; exact hc i hi
  · intro h; push_neg at h; obtain ⟨c, hc⟩ := h; exact ⟨c, hc⟩

theorem d1 : (Finset.univ.filter fun x : Fin 1 → Fin 3 => extendable x).card = 3 := by decide
theorem d2 : (Finset.univ.filter fun x : Fin 2 → Fin 3 => extendable x).card = 9 := by decide
theorem d3 : (Finset.univ.filter fun x : Fin 3 → Fin 3 => extendable x).card = 21 := by decide +kernel
theorem d4 : (Finset.univ.filter fun x : Fin 4 → Fin 3 => extendable x).card = 45 := by decide +kernel
theorem d5 : (Finset.univ.filter fun x : Fin 5 → Fin 3 => extendable x).card = 93 := by decide +kernel
/-- Gesamtzahlen 3^d. -/
theorem totals : (3:ℕ)^1 = 3 ∧ (3:ℕ)^2 = 9 ∧ (3:ℕ)^3 = 27 ∧ (3:ℕ)^4 = 81 ∧ (3:ℕ)^5 = 243 := by decide

end C_T191
#print axioms C_T191.ext_iff_not_surj
#print axioms C_T191.d1
#print axioms C_T191.d2
#print axioms C_T191.d3
#print axioms C_T191.d4
#print axioms C_T191.d5
