/-
BSD-001 · O-LA-1 (generic linear algebra step of the brief's "core strategy").
Status target: BEWIESEN (no sorry/admit/custom axioms; check with #print axioms below).
Scope warning: this is ONLY the elimination/order step. It says nothing about
elliptic curves; constructing an M(t) whose determinant is L(E,s) is the open crux (O-AN-*).
-/
import Mathlib

open Polynomial Matrix

namespace BSD001

variable {K : Type*} [Field K] {n m : Type*} [Fintype n] [DecidableEq n]
  [Fintype m] [DecidableEq m]

/-- Schur-complement factorisation (Mathlib `det_fromBlocks₂₂`), restated as the brief's identity. -/
theorem det_block_schur (A : Matrix n n K) (B : Matrix n m K) (C : Matrix m n K)
    (D : Matrix m m K) [Invertible D] :
    (fromBlocks A B C D).det = D.det * (A - B * ⅟D * C).det :=
  det_fromBlocks₂₂ A B C D

/-- If `S(t) = t•G + t²•H(t)` with `det G ≠ 0`, then `det S` vanishes at `t = 0`
to order exactly `card n` (the size `r` of `G`). -/
theorem rootMultiplicity_det_eq_card (G : Matrix n n K) (H : Matrix n n K[X])
    (hG : G.det ≠ 0) :
    ((X : K[X]) • (G.map C + (X : K[X]) • H)).det.rootMultiplicity 0 = Fintype.card n := by
  set N := G.map C + (X : K[X]) • H
  have hN0 : N.det.eval 0 = G.det := by
    have h := RingHom.map_det (evalRingHom (0 : K)) N
    rw [coe_evalRingHom] at h
    rw [h]; congr 1; ext i j; simp [N]
  have hNne : N.det ≠ 0 := by
    intro h; apply hG; rw [← hN0, h, eval_zero]
  rw [det_smul, rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ X_ne_zero) hNne)]
  have h1 : ((X : K[X]) ^ Fintype.card n).rootMultiplicity 0 = Fintype.card n := by
    simpa using rootMultiplicity_X_sub_C_pow (0 : K) (Fintype.card n)
  have h2 : N.det.rootMultiplicity 0 = 0 := by
    rw [rootMultiplicity_eq_zero_iff]
    intro hroot; exact absurd (hN0 ▸ hroot : G.det = 0) hG
  rw [h1, h2, add_zero]

end BSD001

#print axioms BSD001.det_block_schur
#print axioms BSD001.rootMultiplicity_det_eq_card
