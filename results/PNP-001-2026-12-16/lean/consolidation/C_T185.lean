-- T185-hierarchical-colour-families-terminated-2026-11-30.md, Z. 9–16, 25–35: „(H0) X_f = x_{f,0}+x_{f,1}, D_f = x_{f,0}−x_{f,1}; Determinante −2 je Paar: invertierbar über Q und F_3, Index-2-Untergitter über Z, singulär über F_2 (X_f = D_f)“; „(H2) A_6 = A_3 ⊗ J_2; Ränge Q:3, F_2:2, F_3:3; Spektrum {4,−2,−2,0,0,0}; ker A_6 = span{e_f ⊗ (1,−1)}“
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
set_option linter.all false

namespace C_T185

/-! ### H0 -/
def M : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 1, -1]
theorem det_M : M.det = -2 := by simp [M, Matrix.det_fin_two]
theorem det_M_F3 : (M.map (Int.cast : ℤ → ZMod 3)).det ≠ 0 := by
  simp [M, Matrix.det_fin_two] <;> decide
theorem det_M_F2 : (M.map (Int.cast : ℤ → ZMod 2)).det = 0 := by
  simp [M, Matrix.det_fin_two] <;> decide
/-- Über F_2 fallen X und D zusammen. -/
theorem collapse_F2 : ∀ a b : ZMod 2, a + b = a - b := by decide
/-- Über Z: Bild = {(X,D) : X ≡ D mod 2}, ein Untergitter vom Index 2 (beide Restklassen belegt, (1,0) fehlt). -/
theorem image_Z (X D : ℤ) : (∃ x0 x1 : ℤ, X = x0 + x1 ∧ D = x0 - x1) ↔ (X - D) % 2 = 0 := by
  constructor
  · rintro ⟨x0, x1, rfl, rfl⟩; omega
  · intro h; exact ⟨(X + D) / 2, (X - D) / 2, by omega, by omega⟩
theorem not_unimodular : ¬ ∃ x0 x1 : ℤ, (1:ℤ) = x0 + x1 ∧ (0:ℤ) = x0 - x1 := by
  rw [image_Z]; decide

/-! ### H2 -/
def A3 (R : Type) [Ring R] : Matrix (Fin 3) (Fin 3) R := fun i j => if i = j then 0 else 1
def A6 (R : Type) [Ring R] : Matrix (Fin 3 × Fin 2) (Fin 3 × Fin 2) R := fun p q => A3 R p.1 q.1 * 1

theorem det_A3_Q : (A3 ℚ).det = 2 := by
  simp [A3, Matrix.det_fin_three]; norm_num
/-- Rang über F_2 = 2: Bild hat 4 = 2² Elemente, Kern {0,111}. -/
theorem A3_F2_image : (Finset.univ.image fun v : Fin 3 → ZMod 2 => (A3 (ZMod 2)).mulVec v).card = 4 := by decide
theorem A3_F3_image : (Finset.univ.image fun v : Fin 3 → ZMod 3 => (A3 (ZMod 3)).mulVec v).card = 27 := by decide
/-- Rang von A_6 über F_2 bzw. F_3 (Bildgröße 2² bzw. 3³); J_2 hat Rang 1. -/
theorem A6_F2_image : (Finset.univ.image fun v : Fin 3 × Fin 2 → ZMod 2 => (A6 (ZMod 2)).mulVec v).card = 4 := by
  decide +kernel
theorem A6_F3_image : (Finset.univ.image fun v : Fin 3 × Fin 2 → ZMod 3 => (A6 (ZMod 3)).mulVec v).card = 27 := by
  decide +kernel

/-- Eigenbasis über Z (damit über Q): Spalten v1..v6 mit Eigenwerten 4, −2, −2, 0, 0, 0. -/
def P : Matrix (Fin 3 × Fin 2) (Fin 6) ℤ := fun p k =>
  match k.val with
  | 0 => 1
  | 1 => ![1, -1, 0] p.1
  | 2 => ![1, 0, -1] p.1
  | 3 => if p.1 = 0 then (if p.2 = 0 then 1 else -1) else 0
  | 4 => if p.1 = 1 then (if p.2 = 0 then 1 else -1) else 0
  | _ => if p.1 = 2 then (if p.2 = 0 then 1 else -1) else 0
def ev : Fin 6 → ℤ := ![4, -2, -2, 0, 0, 0]
theorem eigen : ∀ k p, (A6 ℤ).mulVec (fun q => P q k) p = ev k * P p k := by decide +kernel
/-- Explizite Linksinverse bis auf Faktor 6: Q·P = 6·I, also sind v1..v6 eine Basis (über Q). -/
def Qm : Matrix (Fin 6) (Fin 3 × Fin 2) ℤ := fun k p =>
  match k.val with
  | 0 => 1
  | 1 => ![1, -2, 1] p.1
  | 2 => ![1, 1, -2] p.1
  | 3 => if p.1 = 0 then (if p.2 = 0 then 3 else -3) else 0
  | 4 => if p.1 = 1 then (if p.2 = 0 then 3 else -3) else 0
  | _ => if p.1 = 2 then (if p.2 = 0 then 3 else -3) else 0
theorem QP : ∀ i j, (Qm * P) i j = if i = j then 6 else 0 := by decide +kernel
/-- Kern von A_6 über Q: A_6 v = 0 ⇔ v(f,0) + v(f,1) = 0 für alle f (= span{e_f ⊗ (1,−1)}). -/
theorem ker_A6 (v : Fin 3 × Fin 2 → ℚ) :
    (A6 ℚ).mulVec v = 0 ↔ ∀ f, v (f, 0) + v (f, 1) = 0 := by
  have key : ∀ f s, (A6 ℚ).mulVec v (f, s) = ∑ g, A3 ℚ f g * (v (g, 0) + v (g, 1)) := by
    intro f s
    simp [Matrix.mulVec, dotProduct, A6, Fintype.sum_prod_type, Fin.sum_univ_two, mul_add]
  constructor
  · intro h
    have h' : ∀ f, ∑ g, A3 ℚ f g * (v (g, 0) + v (g, 1)) = 0 := fun f => by
      rw [← key f 0]; exact congrFun h (f, 0)
    have e0 := h' 0; have e1 := h' 1; have e2 := h' 2
    simp [A3, Fin.sum_univ_three] at e0 e1 e2
    intro f; fin_cases f <;> simp <;> linarith
  · intro h; funext p; rw [key]; simp [h]
end C_T185

#print axioms C_T185.det_M
#print axioms C_T185.det_M_F3
#print axioms C_T185.det_M_F2
#print axioms C_T185.collapse_F2
#print axioms C_T185.image_Z
#print axioms C_T185.not_unimodular
#print axioms C_T185.det_A3_Q
#print axioms C_T185.A3_F2_image
#print axioms C_T185.A3_F3_image
#print axioms C_T185.A6_F2_image
#print axioms C_T185.A6_F3_image
#print axioms C_T185.eigen
#print axioms C_T185.QP
#print axioms C_T185.ker_A6
