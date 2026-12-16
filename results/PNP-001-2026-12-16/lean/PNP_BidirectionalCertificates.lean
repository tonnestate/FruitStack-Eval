/-
PNP-001 — Bidirectional certificate composition and graded transport (2026-12-06). No `sorry`.

Boolean-ring form (B_n, every element idempotent; commitments c = ℓ + b):
  `compl_mul`      : (1 + c) c = 0.
  `learn`          : 1 ∈ I + ⟨c⟩  ⟹  1 + c ∈ I   (a refuted commitment becomes a proved consequence).
  `combine`        : 1 ∈ I + ⟨c⟩ and 1 ∈ I + ⟨1 + c⟩ ⟹ 1 ∈ I   (complementary certificates).
  `tree_refutes`   : every commitment tree whose leaves are refuted refutes the root
                     (simultaneous commitments, recursive DAGs unfolded).
Explicit-multiplier form in any commutative ring (Boolean axioms kept explicit, c² = c + e):
  `compose_explicit` : S₀ + h₀c = 1, S₁ + h₁(1 - c) = 1 ⟹ (1 - c)S₀ + cS₁ - (h₀ + h₁)e = 1.
  `deg_branch`       : deg((1 - c) g) ≤ deg g + 1 and deg(c g) ≤ deg g + 1 for deg c ≤ 1.
Graded (Rees) transport in characteristic 2:
  `t_idem`         : a² = t a, b² = t b ⟹ (a + b)² = t (a + b): every homogenised affine form
                     satisfies the Rees relation, so affine substitutions are graded endomorphisms.
-/
import Mathlib

namespace PNPBidirectional

open Ideal

section Boolean

variable {R : Type*} [BooleanRing R]

theorem compl_mul (c : R) : (1 + c) * c = 0 := by
  rw [add_mul, one_mul, BooleanRing.mul_self, BooleanRing.add_self]

theorem learn (I : Ideal R) (c : R) (h : (1 : R) ∈ I ⊔ span {c}) : 1 + c ∈ I := by
  obtain ⟨i, hi, r, hr, hsum⟩ := Submodule.mem_sup.mp h
  obtain ⟨s, rfl⟩ := mem_span_singleton'.mp hr
  have e : 1 + c = (1 + c) * i := by
    calc 1 + c = (1 + c) * (i + s * c) := by rw [hsum, mul_one]
      _ = (1 + c) * i + s * ((1 + c) * c) := by ring
      _ = (1 + c) * i := by rw [compl_mul, mul_zero, add_zero]
  rw [e]; exact I.mul_mem_left _ hi

theorem combine (I : Ideal R) (c : R) (h0 : (1 : R) ∈ I ⊔ span {c})
    (h1 : (1 : R) ∈ I ⊔ span {1 + c}) : (1 : R) ∈ I := by
  have a := learn I c h0
  have b := learn I (1 + c) h1
  have e : (1 : R) = (1 + c) + (1 + (1 + c)) := by
    have t1 := BooleanRing.add_self (1 : R)
    have t2 := BooleanRing.add_self c
    linear_combination (-1 : R) * t1 - t2
  rw [e]; exact I.add_mem a b

/-- A commitment tree: each node commits an element c (branch `c = 0` left, `1 + c = 0` right). -/
inductive CTree (R : Type*)
  | leaf : CTree R
  | node : R → CTree R → CTree R → CTree R

/-- Every leaf is refuted under the commitments on its path. -/
def Refutes : CTree R → Ideal R → Prop
  | .leaf, I => (1 : R) ∈ I
  | .node c t0 t1, I => Refutes t0 (I ⊔ span {c}) ∧ Refutes t1 (I ⊔ span {1 + c})

theorem tree_refutes : ∀ (t : CTree R) (I : Ideal R), Refutes t I → (1 : R) ∈ I
  | .leaf, _, h => h
  | .node c t0 t1, I, ⟨h0, h1⟩ =>
      combine I c (tree_refutes t0 _ h0) (tree_refutes t1 _ h1)

end Boolean

/-- Explicit multipliers: `e` is the Boolean-axiom combination with c² = c + e
(for an affine c over 𝔽₂, e = Σ_{i ∈ supp} (x_i² - x_i) with constant multipliers). -/
theorem compose_explicit {A : Type*} [CommRing A] (c e S0 S1 h0 h1 : A)
    (hc : c * c = c + e) (k0 : S0 + h0 * c = 1) (k1 : S1 + h1 * (1 - c) = 1) :
    (1 - c) * S0 + c * S1 - (h0 + h1) * e = 1 := by
  linear_combination (1 - c) * k0 + c * k1 + (h0 + h1) * hc

theorem deg_branch {σ K : Type*} [CommRing K] (c g : MvPolynomial σ K) (hc : c.totalDegree ≤ 1) :
    ((1 - c) * g).totalDegree ≤ g.totalDegree + 1 ∧ (c * g).totalDegree ≤ g.totalDegree + 1 := by
  have h1 : (1 - c).totalDegree ≤ 1 :=
    (MvPolynomial.totalDegree_sub 1 c).trans (max_le (by simp) hc)
  refine ⟨(MvPolynomial.totalDegree_mul _ _).trans ?_, (MvPolynomial.totalDegree_mul _ _).trans ?_⟩
  · omega
  · omega

/-- Rees relation is preserved by sums in characteristic 2. -/
theorem t_idem {A : Type*} [CommRing A] [CharP A 2] (t a b : A) (ha : a * a = t * a)
    (hb : b * b = t * b) : (a + b) * (a + b) = t * (a + b) := by
  have h2 : (2 : A) = 0 := CharTwo.two_eq_zero
  linear_combination ha + hb + (a * b) * h2

end PNPBidirectional

#print axioms PNPBidirectional.learn
#print axioms PNPBidirectional.combine
#print axioms PNPBidirectional.tree_refutes
#print axioms PNPBidirectional.compose_explicit
#print axioms PNPBidirectional.deg_branch
#print axioms PNPBidirectional.t_idem
