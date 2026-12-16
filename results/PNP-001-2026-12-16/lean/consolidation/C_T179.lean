-- theory/T179-bidirectional-invariants-boundary-block-checks-2026-11-30.md Z.66-69: "On the Boolean boundary cube, the selectors Δ_b(z) = ∏(1−(z_i−b_i)²) are complete (Σ_b Δ_b = 1), orthogonal and idempotent, and Δ_b(z) = 1 ⇔ z = b. On non-Boolean z every Δ_b vanishes".
-- Formalisiert für beliebiges k über F3 (b ∈ {0,1}^k, z ∈ F3^k).
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi

namespace C_T179

def cast (b : Bool) : ZMod 3 := if b then 1 else 0

def Δ {k : ℕ} (b : Fin k → Bool) (z : Fin k → ZMod 3) : ZMod 3 := ∏ i, (1 - (z i - cast (b i)) ^ 2)

lemma local_ind : ∀ x y : ZMod 3, 1 - (x - y) ^ 2 = if x = y then 1 else 0 := by decide

theorem delta_ind {k : ℕ} (b : Fin k → Bool) (z : Fin k → ZMod 3) :
    Δ b z = if z = (fun i => cast (b i)) then 1 else 0 := by
  unfold Δ; simp only [local_ind]
  split_ifs with h
  · exact Finset.prod_eq_one (fun i _ => if_pos (congrFun h i))
  · obtain ⟨i, hi⟩ : ∃ i, z i ≠ cast (b i) := by by_contra hc; push_neg at hc; exact h (funext hc)
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

lemma cast_inj : Function.Injective cast := by intro a b; cases a <;> cases b <;> decide

theorem eq_one_iff {k : ℕ} (b : Fin k → Bool) (z : Fin k → ZMod 3) : Δ b z = 1 ↔ z = fun i => cast (b i) := by
  rw [delta_ind]; split_ifs with h <;> simp [h]

theorem idempotent {k : ℕ} (b : Fin k → Bool) (z : Fin k → ZMod 3) : Δ b z * Δ b z = Δ b z := by
  rw [delta_ind]; split_ifs <;> simp

theorem orthogonal {k : ℕ} (b b' : Fin k → Bool) (hb : b ≠ b') (z : Fin k → ZMod 3) : Δ b z * Δ b' z = 0 := by
  rw [delta_ind, delta_ind]
  split_ifs with h h'
  · exact absurd (funext fun i => cast_inj (by rw [← congrFun h i, ← congrFun h' i])) hb
  all_goals simp

theorem nonbool_zero {k : ℕ} (z : Fin k → ZMod 3) (hz : ∃ i, z i ≠ 0 ∧ z i ≠ 1) (b : Fin k → Bool) : Δ b z = 0 := by
  rw [delta_ind, if_neg]; rintro rfl; obtain ⟨i, h0, h1⟩ := hz; simp [cast] at h0 h1; simp_all

theorem complete {k : ℕ} (c : Fin k → Bool) : ∑ b : Fin k → Bool, Δ b (fun i => cast (c i)) = 1 := by
  simp only [delta_ind]
  have : ∀ b : Fin k → Bool, ((fun i => cast (c i)) = fun i => cast (b i)) ↔ c = b := by
    intro b; constructor
    · intro h; funext i; exact cast_inj (congrFun h i)
    · rintro rfl; rfl
  simp only [this, Finset.sum_ite_eq, Finset.mem_univ, if_true]

end C_T179

#print axioms C_T179.delta_ind
#print axioms C_T179.eq_one_iff
#print axioms C_T179.idempotent
#print axioms C_T179.orthogonal
#print axioms C_T179.nonbool_zero
#print axioms C_T179.complete
