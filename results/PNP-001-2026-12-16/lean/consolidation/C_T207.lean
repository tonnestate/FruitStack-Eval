-- T207-observation-space-decision-relevant-action-2026-12-01.md, Z. 30–37: „Lemma 207.1 (acceptance time ⇒ dimension). Let Q be absorbing (Q(x) = 1 ⇒ Q(F x) = 1). Let H_max be the largest finite first-acceptance time over all states. Then r_Q ≥ H_max + 1. Proof: Take states y_0, …, y_H with first acceptance at exactly j. Then q_i(y_j) = [i ≥ j], a triangular 0/1 matrix of full rank.“
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.Rat.Defs

set_option linter.all false
namespace C_T207

variable {S : Type} (F : S → S) (Q : S → Bool)

theorem absorbing_iter (habs : ∀ x, Q x = true → Q (F x) = true) (k : ℕ) (x : S) (hx : Q x = true) :
    Q (F^[k] x) = true := by
  induction k with
  | zero => exact hx
  | succ k ih => rw [Function.iterate_succ_apply']; exact habs _ ih

/-- q_i(y_j) = [i ≥ j]. -/
theorem obs_triangular (habs : ∀ x, Q x = true → Q (F x) = true) (H : ℕ) (y : Fin (H + 1) → S)
    (hfirst : ∀ j : Fin (H + 1), Q (F^[j] (y j)) = true ∧ ∀ i < (j : ℕ), Q (F^[i] (y j)) = false)
    (i j : Fin (H + 1)) : Q (F^[i] (y j)) = true ↔ j ≤ i := by
  constructor
  · intro h; by_contra hlt; push_neg at hlt
    have := (hfirst j).2 i hlt; rw [this] at h; exact Bool.false_ne_true h
  · intro hle
    obtain ⟨d, hd⟩ : ∃ d, (i : ℕ) = d + j := ⟨i - j, by omega⟩
    rw [hd, Function.iterate_add_apply]
    exact absorbing_iter F Q habs d _ (hfirst j).1

/-- Die (H+1)×(H+1)-Beobachtungsmatrix ist untere Dreiecksmatrix mit Einsen: det = 1, Rang H + 1. -/
theorem obs_rank (habs : ∀ x, Q x = true → Q (F x) = true) (H : ℕ) (y : Fin (H + 1) → S)
    (hfirst : ∀ j : Fin (H + 1), Q (F^[j] (y j)) = true ∧ ∀ i < (j : ℕ), Q (F^[i] (y j)) = false) :
    let M : Matrix (Fin (H + 1)) (Fin (H + 1)) ℚ := fun i j => if Q (F^[i] (y j)) then 1 else 0
    M.det = 1 ∧ M.rank = H + 1 := by
  intro M
  have hM : ∀ i j, M i j = if j ≤ i then 1 else 0 := by
    intro i j; simp only [M]
    by_cases h : j ≤ i
    · rw [if_pos ((obs_triangular F Q habs H y hfirst i j).2 h), if_pos h]
    · have : Q (F^[i] (y j)) = false := by
        cases hq : Q (F^[i] (y j))
        · rfl
        · exact absurd ((obs_triangular F Q habs H y hfirst i j).1 hq) h
      rw [this, if_neg h]; simp
  have hdet : M.det = 1 := by
    rw [Matrix.det_of_lowerTriangular M (by
      intro i j hij; rw [hM]; simp only [OrderDual.toDual_lt_toDual] at hij; rw [if_neg (not_le.2 hij)])]
    simp [hM]
  refine ⟨hdet, ?_⟩
  rw [Matrix.rank_of_isUnit M ((Matrix.isUnit_iff_isUnit_det M).2 (by rw [hdet]; exact isUnit_one))]
  simp

end C_T207
#print axioms C_T207.absorbing_iter
#print axioms C_T207.obs_triangular
#print axioms C_T207.obs_rank
