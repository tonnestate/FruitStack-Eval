-- T230-integral-lattice-self-completion-index-bounded-closure-2026-12-01.md, Z. 17–18: „Mod-4 case: 6 states, det(J − I) = 4, F₂ hull 16, odd p hull 32, lattice exact (5 ext., 6 states); field hulls follow from det = 4 (eigenvalues 4, −1⁴)“; „Rank-1 chain 8ℤ ⊊ 4ℤ ⊊ 2ℤ ⊊ ℤ“ — Modell aus checks/T230/lattice_dual.py: Zustände = {x ∈ {0,1}^5 : Σx ≡ 0 mod 4} = {0} ∪ {1 − e_i}; da 0 Zustand ist, ist die affine Hülle der Spann der u_i = 1 − e_i
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Fin

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.all false
namespace C_T230

def wt (x : Fin 5 → Bool) : ℕ := (List.finRange 5).foldl (fun s i => s + (x i).toNat) 0
theorem six_states : (Finset.univ.filter fun x : Fin 5 → Bool => wt x % 4 = 0).card = 6 := by decide
theorem states_desc : ∀ x : Fin 5 → Bool, wt x % 4 = 0 ↔ (wt x = 0 ∨ wt x = 4) := by decide

def JI : Matrix (Fin 5) (Fin 5) ℤ := fun i j => if i = j then 0 else 1
theorem det_JI : JI.det = 4 := by
  simp [JI, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]

/-- Z-Gitter: v = Σ c_i u_i (u_i = 1 − e_i) ⇔ Σv ≡ 0 mod 4. -/
theorem lattice_iff (v0 v1 v2 v3 v4 : ℤ) :
    (∃ c0 c1 c2 c3 c4 : ℤ, v0 = c1 + c2 + c3 + c4 ∧ v1 = c0 + c2 + c3 + c4 ∧ v2 = c0 + c1 + c3 + c4 ∧
      v3 = c0 + c1 + c2 + c4 ∧ v4 = c0 + c1 + c2 + c3) ↔ (v0 + v1 + v2 + v3 + v4) % 4 = 0 := by
  constructor
  · rintro ⟨c0, c1, c2, c3, c4, h0, h1, h2, h3, h4⟩; omega
  · intro h
    obtain ⟨S, hS⟩ : ∃ S, v0 + v1 + v2 + v3 + v4 = 4 * S := ⟨(v0 + v1 + v2 + v3 + v4) / 4, by omega⟩
    exact ⟨S - v0, S - v1, S - v2, S - v3, S - v4, by omega, by omega, by omega, by omega, by omega⟩
/-- Gitter trifft {0,1}^5 genau in den 6 Zuständen (exakt). -/
theorem lattice_boolean : (Finset.univ.filter fun x : Fin 5 → Bool => wt x % 4 = 0).card = 6 := six_states

/-- F₂-Hülle: v im Spann ⇔ Σv = 0 in F₂; trifft {0,1}^5 in 16 Punkten. -/
def inSpanF2 (v : Fin 5 → ZMod 2) : Prop :=
  ∃ c : Fin 5 → ZMod 2, ∀ j, v j = ∑ i, (if i = j then 0 else c i)
instance (v) : Decidable (inSpanF2 v) := by unfold inSpanF2; infer_instance
theorem F2_hull : ∀ v : Fin 5 → ZMod 2, inSpanF2 v ↔ ∑ j, v j = 0 := by decide +kernel
theorem F2_hull_card : (Finset.univ.filter fun v : Fin 5 → ZMod 2 => inSpanF2 v).card = 16 := by decide +kernel

/-- Körper mit 4 ≠ 0 (alle ungeraden p und Q): Spann = alles, Hülle trifft alle 32 Boolesche Punkte. -/
theorem odd_hull (K : Type) [Field K] (h4 : (4 : K) ≠ 0) (v : Fin 5 → K) :
    ∃ c : Fin 5 → K, ∀ j, v j = ∑ i, (if i = j then 0 else c i) := by
  refine ⟨fun i => (∑ k, v k) / 4 - v i, fun j => ?_⟩
  fin_cases j <;> simp (config := {decide := true}) [Fin.sum_univ_five] <;> field_simp <;> ring

/-- Rang-1-Kette 8ℤ ⊊ 4ℤ ⊊ 2ℤ ⊊ ℤ (Erzeuger nacheinander 8, 4, 2, 1: ggT-Schritte). -/
theorem chain : (∀ x : ℤ, 8 ∣ x → 4 ∣ x) ∧ (∀ x : ℤ, 4 ∣ x → 2 ∣ x) ∧ ¬ (8 : ℤ) ∣ 4 ∧ ¬ (4 : ℤ) ∣ 2 ∧ ¬ (2 : ℤ) ∣ 1 ∧
    Int.gcd 8 4 = 4 ∧ Int.gcd 4 2 = 2 ∧ Int.gcd 2 1 = 1 := by
  refine ⟨fun x h => ?_, fun x h => ?_, by decide, by decide, by decide, by decide, by decide, by decide⟩
  · exact dvd_trans (by norm_num) h
  · exact dvd_trans (by norm_num) h

end C_T230
#print axioms C_T230.six_states
#print axioms C_T230.states_desc
#print axioms C_T230.det_JI
#print axioms C_T230.lattice_iff
#print axioms C_T230.F2_hull
#print axioms C_T230.F2_hull_card
#print axioms C_T230.odd_hull
#print axioms C_T230.chain
