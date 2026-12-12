import Mathlib

/-! Target algebra for two-prime Kurihara numbers (H-R10-A1, formal core).
In any commutative ring with X² = Y² = 0, the image of the modular element
Σ_a m_a σ_a with σ_a ↦ (1+X)^{u_a}(1+Y)^{v_a} (u,v = discrete logs) has XY-coefficient
Σ_a m_a u_a v_a, i.e. the Kurihara number. Torsion correction: a group-ring map from
Z[(Z/ℓ1)^× × (Z/ℓ2)^×] exists only if (ℓ_i − 1)•X = 0, so the honest target is
Z[X,Y]/(X², Y², (ℓ1−1)X, (ℓ2−1)Y), not Z[X,Y]/(X²,Y²). -/

namespace BSD001

variable {R : Type*} [CommRing R]

theorem one_add_pow_of_sq_zero (X : R) (hX : X ^ 2 = 0) (k : ℕ) :
    (1 + X) ^ k = 1 + (k : R) * X := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ih]; push_cast
    linear_combination (k : R) * hX

theorem theta_proj {ι : Type*} (s : Finset ι) (m : ι → R) (u v : ι → ℕ)
    (X Y : R) (hX : X ^ 2 = 0) (hY : Y ^ 2 = 0) :
    ∑ a ∈ s, m a * ((1 + X) ^ u a * (1 + Y) ^ v a)
      = (∑ a ∈ s, m a) + (∑ a ∈ s, m a * u a) * X + (∑ a ∈ s, m a * v a) * Y
        + (∑ a ∈ s, m a * u a * v a) * (X * Y) := by
  simp only [one_add_pow_of_sq_zero X hX, one_add_pow_of_sq_zero Y hY, Finset.sum_mul,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => by ring

theorem torsion_needed (X : R) (hX : X ^ 2 = 0) (N : ℕ) (h : (1 + X) ^ N = 1) :
    (N : R) * X = 0 := by
  rw [one_add_pow_of_sq_zero X hX] at h
  linear_combination h

end BSD001
