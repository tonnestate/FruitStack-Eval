import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
open scoped BigOperators

-- Algebraic substitution; ring normalization supplies a checkable proof term.
theorem transport_two {R : Type*} [CommRing R]
    (q₁ q₂ r₁ r₂ a₁ a₂ m₁₁ m₁₂ m₂₁ m₂₂ f : R)
    (hr₁ : r₁ = m₁₁*q₁ + m₁₂*q₂)
    (hr₂ : r₂ = m₂₁*q₁ + m₂₂*q₂)
    (hf : f = a₁*r₁ + a₂*r₂) :
    f = (a₁*m₁₁+a₂*m₂₁)*q₁ + (a₁*m₁₂+a₂*m₂₂)*q₂ := by
  rw [hf, hr₁, hr₂]
  ring

-- A resolution step, valid in every Boolean ring, expressed by the local idempotence law.
theorem resolution_transport {R : Type*} [CommRing R]
    (x c d : R) :
    c*d = d*((1-x)*c) + c*(x*d) := by ring

theorem transport_finite {R A B : Type*} [CommRing R] [Fintype A] [Fintype B]
    (q : B → R) (r a : A → R) (M : A → B → R) (f : R)
    (hr : ∀ i, r i = ∑ j, M i j * q j)
    (hf : f = ∑ i, a i * r i) :
    f = ∑ j, (∑ i, a i * M i j) * q j := by
  rw [hf]
  simp_rw [hr, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  congr 1
  ext j
  congr 1
  ext i
  ring
