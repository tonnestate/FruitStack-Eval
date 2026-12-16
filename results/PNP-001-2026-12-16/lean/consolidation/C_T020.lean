-- T20-degeneration-stability-2026-11-17.md, Z. 68-69: "per(D1 X D2)=det D1 det D2 per X (geprüft m=3)"
/-
Formalisiert allgemein (jede Größe n, jeder kommutative Ring, D1, D2 diagonal) mit Mathlibs `Matrix.permanent`;
m = 3 ist Spezialfall.
-/
import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace C_T020
open Matrix

theorem per_torus {n : Type} [Fintype n] [DecidableEq n] {R : Type} [CommRing R]
    (d1 d2 : n → R) (X : Matrix n n R) :
    (diagonal d1 * X * diagonal d2).permanent = (diagonal d1).det * (diagonal d2).det * X.permanent := by
  simp only [Matrix.permanent, det_diagonal, Matrix.mul_diagonal, Matrix.diagonal_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Equiv.prod_comp σ d1]
  ring

theorem per_torus_m3 {R : Type} [CommRing R] (d1 d2 : Fin 3 → R) (X : Matrix (Fin 3) (Fin 3) R) :
    (diagonal d1 * X * diagonal d2).permanent = (diagonal d1).det * (diagonal d2).det * X.permanent :=
  per_torus d1 d2 X

end C_T020

#print axioms C_T020.per_torus
#print axioms C_T020.per_torus_m3
