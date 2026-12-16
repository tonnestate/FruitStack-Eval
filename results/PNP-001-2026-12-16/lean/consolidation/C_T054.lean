-- T54-graded-rees-deformation-boolean-ternary-2026-11-27.md, Z. 46-52: "Umkehrung FALSCH (Gegenbsp. Q=x³z², d=1: formaler Grad 3=e, aber C_Q=x³=t²x≡0 bei t=0; reduziertes F=-x)"
/-
Formalisiert: F = Σ_{z∈F3} x³z² = −x³ in F3[x] (formaler Grad 3); modulo x³ − x ist F ≡ −x (Grad 1);
in einem Ring mit x³ = t²x gilt bei t = 0: x³ = 0 (C_Q = x³ verschwindet in der t=0-Faser).
Dass e = 3 der T52-Grenzwert ist, wird aus dem Bericht übernommen (nicht formalisiert).
-/
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Data.ZMod.Basic

namespace C_T054
open Polynomial

theorem sum_z_sq : (0 : ZMod 3) ^ 2 + 1 ^ 2 + 2 ^ 2 = -1 := by decide
theorem F_formal : ((0 : ZMod 3) ^ 2 + 1 ^ 2 + 2 ^ 2) • (X ^ 3 : (ZMod 3)[X]) = -X ^ 3 := by
  rw [sum_z_sq]; simp
theorem F_formal_degree : (-X ^ 3 : (ZMod 3)[X]).natDegree = 3 := by
  rw [natDegree_neg, natDegree_X_pow]
theorem F_reduced : (-X ^ 3 : (ZMod 3)[X]) - (-X) = -(X ^ 3 - X) := by ring
theorem t0_fibre {R : Type} [CommRing R] (x t : R) (h : x ^ 3 = t ^ 2 * x) (ht : t = 0) : x ^ 3 = 0 := by
  rw [h, ht]; ring

end C_T054

#print axioms C_T054.sum_z_sq
#print axioms C_T054.F_formal
#print axioms C_T054.F_formal_degree
#print axioms C_T054.F_reduced
#print axioms C_T054.t0_fibre
