-- T215-bounds-before-join-factorised-profile-witnesses-2026-12-01.md, Z. 13–17, 24–27: „K₄ diamond: same colour: right side 0; different colours: left side 8/9 < 1, floored to 0; so C ≤ 0“; „⟨L^{⊗m}, R⊗L^{⊗(m−1)}⟩ = 0·5^{m−1} = 0; rank 2^m; solutions 3^m and 4·3^{m−1} (m = 1..8)“ — L = [[2,0],[0,1]], R = [[0,2],[2,0]] aus checks/T215/tensor.py (nicht im Wortlaut)
-- Owner-Auftrag 2026-12-05: Enumeration (rc=137) ersetzt durch allgemeinen Beweis (Distributivität, Bericht §2 „C = Π_i Σ_{k_i} L_i R_i“), alle m.
-- Kodierung: Index­paar (x, y) ∈ {0,1}^n × {0,1}^n als z : Fin n → Fin 2 × Fin 2 (x = fst∘z, y = snd∘z), kanonische Bijektion.
-- L = diag(2,1) (Eintrag (a,b)), R = Nichtdiagonale 2 (Werte aus checks/T215, wie zuvor in dieser Datei). Keine offene Annahme sonst.
import Mathlib.Data.Rat.Floor
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

set_option linter.all false
namespace C_T215

open Finset

/-- Bodengesetz am K₄-Diamanten: C ≤ Σ_k ⌊U_L⌋⌊U_R⌋ mit (gleich: U_R = 0), (verschieden: U_L = 8/9). -/
theorem floor_diamond (UL UR : ℚ) (hUL : 0 ≤ UL) (hUR : 0 ≤ UR) :
    ⌊(UL : ℚ)⌋ * ⌊(0 : ℚ)⌋ + ⌊(8/9 : ℚ)⌋ * ⌊UR⌋ = 0 := by
  have : ⌊(8/9 : ℚ)⌋ = 0 := by rw [Int.floor_eq_iff]; norm_num
  simp [this]

def L (p : Fin 2 × Fin 2) : ℚ := if p.1 = p.2 then (if p.1 = 0 then 2 else 1) else 0
def R (p : Fin 2 × Fin 2) : ℚ := if p.1 = p.2 then 0 else 2
/-- Faktor i von R ⊗ L^{⊗m}: Komponente 0 trägt R, alle anderen L. -/
def F {m : ℕ} (i : Fin (m + 1)) : Fin 2 × Fin 2 → ℚ := if i = 0 then R else L
def Lt (n : ℕ) (z : Fin n → Fin 2 × Fin 2) : ℚ := ∏ i, L (z i)
def RLt (m : ℕ) (z : Fin (m + 1) → Fin 2 × Fin 2) : ℚ := ∏ i, F i (z i)

/-- Faktorisierungsgesetz (Bericht §2, Distributivität), allgemein. -/
theorem factorised_law {n : ℕ} (f : Fin n → Fin 2 × Fin 2 → ℚ) :
    ∑ z : Fin n → Fin 2 × Fin 2, ∏ i, f i (z i) = ∏ i, ∑ p, f i p :=
  (Fintype.prod_sum f).symm

theorem prodF {m : ℕ} (g : (Fin 2 × Fin 2 → ℚ) → ℚ) : ∏ i : Fin (m + 1), g (F i) = g R * g L ^ m := by
  rw [Fin.prod_univ_succ]; simp [F, Fin.succ_ne_zero]

theorem sumL : ∑ p, L p = 3 := by norm_num [L, Fintype.sum_prod_type, Fin.sum_univ_two]
theorem sumR : ∑ p, R p = 4 := by norm_num [R, Fintype.sum_prod_type, Fin.sum_univ_two]
theorem LR_zero : ∑ p, L p * R p = 0 := by norm_num [L, R, Fintype.sum_prod_type, Fin.sum_univ_two]
theorem LL_five : ∑ p, L p * L p = 5 := by norm_num [L, Fintype.sum_prod_type, Fin.sum_univ_two]

/-- ⟨L^{⊗(m+1)}, R ⊗ L^{⊗m}⟩ = 0 · 5^m (alle m). -/
theorem inner_zero (m : ℕ) : ∑ z, Lt (m + 1) z * RLt m z = 0 * 5 ^ m := by
  simp only [Lt, RLt, ← Finset.prod_mul_distrib]
  rw [factorised_law (fun i p => L p * F i p)]
  rw [prodF (fun f => ∑ p, L p * f p), LR_zero, LL_five]
/-- Lösungen: Σ L^{⊗n} = 3^n, Σ R ⊗ L^{⊗m} = 4 · 3^m (alle n, m). -/
theorem sols (n m : ℕ) : ∑ z, Lt n z = 3 ^ n ∧ ∑ z, RLt m z = 4 * 3 ^ m := by
  constructor
  · simp only [Lt]; rw [factorised_law (fun _ p => L p)]; simp [sumL]
  · simp only [RLt]; rw [factorised_law F, prodF (fun f => ∑ p, f p), sumR, sumL]

/-- L^{⊗m} als Matrix über {0,1}^m. -/
def M (m : ℕ) : Matrix (Fin m → Fin 2) (Fin m → Fin 2) ℚ := fun x y => ∏ i, L (x i, y i)
theorem L_ne (a b : Fin 2) : L (a, b) ≠ 0 ↔ a = b := by fin_cases a <;> fin_cases b <;> norm_num [L]
theorem diag_iff {m : ℕ} (x y : Fin m → Fin 2) : M m x y ≠ 0 ↔ x = y := by
  simp only [M, Finset.prod_ne_zero_iff, Finset.mem_univ, true_implies]
  exact ⟨fun h => funext fun i => (L_ne _ _).1 (h i), fun h i => (L_ne _ _).2 (congrFun h i)⟩
/-- Rang L^{⊗m} = 2^m (alle m). -/
theorem rank_full (m : ℕ) : (M m).rank = 2 ^ m := by
  have hd : M m = Matrix.diagonal (fun x => M m x x) := by
    ext x y
    by_cases h : x = y
    · subst h; simp
    · rw [Matrix.diagonal_apply_ne _ h]; by_contra hne; exact h ((diag_iff x y).1 hne)
  have hu : IsUnit (M m) := by
    rw [hd, Matrix.isUnit_iff_isUnit_det, Matrix.det_diagonal, isUnit_iff_ne_zero, Finset.prod_ne_zero_iff]
    intro x _; exact (diag_iff x x).2 rfl
  rw [Matrix.rank_of_isUnit _ hu]; simp

theorem factorised : (2*0 + 0*2 + 0*2 + 1*0) * (2*2 + 1*1) ^ 7 = 0 ∧ 2*2 + 0*0 + 0*0 + 1*1 = 5 := by decide

end C_T215
#print axioms C_T215.floor_diamond
#print axioms C_T215.factorised_law
#print axioms C_T215.inner_zero
#print axioms C_T215.sols
#print axioms C_T215.rank_full
#print axioms C_T215.factorised
