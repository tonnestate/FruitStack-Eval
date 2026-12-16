-- theory/T133-ctoc-krylov-rustedduck-reverse-transfer-2026-11-29.md Z.12: "Krylov-Rang über Q != über F_2 (M=[[0,1,0],[1,1,1],[1,0,0]], b=e0: 3 vs 2)".
-- Krylov-Vektoren b, Mb, M²b. Über ℚ: det [b, Mb, M²b] = -2 ≠ 0 (Rang 3). Über F_2: M²b = b, b und Mb linear unabhängig (Rang 2).
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases

namespace C_T133

def M {R : Type} [CommRing R] : Matrix (Fin 3) (Fin 3) R := !![0, 1, 0; 1, 1, 1; 1, 0, 0]
def b {R : Type} [CommRing R] : Fin 3 → R := ![1, 0, 0]

def K {R : Type} [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun i j => ![b, M.mulVec b, M.mulVec (M.mulVec b)] j i

theorem krylov_Q : (K : Matrix (Fin 3) (Fin 3) ℚ).det = -2 := by
  simp [K, M, b, Matrix.det_fin_three, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; norm_num

theorem krylov_F2 : (M : Matrix (Fin 3) (Fin 3) (ZMod 2)).mulVec ((M : Matrix (Fin 3) (Fin 3) (ZMod 2)).mulVec b) = b ∧
    ∀ c d : ZMod 2, c • (b : Fin 3 → ZMod 2) + d • (M : Matrix (Fin 3) (Fin 3) (ZMod 2)).mulVec b = 0 → c = 0 ∧ d = 0 := by
  refine ⟨?_, ?_⟩
  · funext i; fin_cases i <;> decide
  · intro c d h
    have h0 := congrFun h 0; have h1 := congrFun h 1
    simp [M, b, Matrix.mulVec, dotProduct, Fin.sum_univ_three] at h0 h1
    exact ⟨h0, h1⟩

end C_T133

#print axioms C_T133.krylov_Q
#print axioms C_T133.krylov_F2
