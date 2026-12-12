import Mathlib

/-!
# Multiplication-operator rank in a finite-dimensional local algebra

For a finite-dimensional local commutative `k`-algebra `R`, `x ≠ 0` and any `h`,
the multiplication operator by `x * h` has the same rank as multiplication by `x`
iff `h` is a unit. Specialisation (BSD-001): `R = 𝔽_p[X,Y]/(X^p,Y^p)` (local, maximal ideal `(X,Y)`),
`x = XY`, `rank M_{XY} = (p-1)^2`; then `rank M_{XYH} = (p-1)^2 ↔ H(0,0) ≠ 0`.
Same statement for any number of variables and `x = X₁⋯X_n`.
-/

open Module

set_option linter.unusedSectionVars false

variable {k R : Type*} [Field k] [CommRing R] [Algebra k R] [FiniteDimensional k R]
  [IsLocalRing R]

lemma range_mulLeft_eq (y : R) :
    LinearMap.range (LinearMap.mulLeft k y) = (Ideal.span ({y} : Set R)).restrictScalars k := by
  ext z
  simp only [LinearMap.mem_range, LinearMap.mulLeft_apply, Submodule.restrictScalars_mem,
    Ideal.mem_span_singleton']
  constructor
  · rintro ⟨w, rfl⟩; exact ⟨w, mul_comm w y⟩
  · rintro ⟨w, rfl⟩; exact ⟨w, mul_comm y w⟩

theorem rank_mulLeft_mul_eq_iff (x h : R) (hx : x ≠ 0) :
    finrank k (LinearMap.range (LinearMap.mulLeft k (x * h))) =
      finrank k (LinearMap.range (LinearMap.mulLeft k x)) ↔ IsUnit h := by
  rw [range_mulLeft_eq, range_mulLeft_eq]
  constructor
  · intro heq
    by_contra hu
    have hm : h ∈ IsLocalRing.maximalIdeal R := (IsLocalRing.mem_maximalIdeal h).2 hu
    set N : Submodule R R := Ideal.span ({x} : Set R)
    have hle : Ideal.span ({x * h} : Set R) ≤ IsLocalRing.maximalIdeal R • N := by
      rw [Ideal.span_le, Set.singleton_subset_iff, mul_comm]
      exact Submodule.smul_mem_smul hm (Ideal.subset_span rfl)
    have hNle : (Ideal.span ({x * h} : Set R)) ≤ N := by
      rw [Ideal.span_le, Set.singleton_subset_iff]
      exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)
    have hlt : (Ideal.span ({x * h} : Set R)) < N := by
      refine lt_of_le_of_ne hNle ?_
      intro hEq
      have hbot : N = ⊥ :=
        Submodule.eq_bot_of_le_smul_of_le_jacobson_bot (IsLocalRing.maximalIdeal R) N
          (Submodule.fg_span_singleton x) (hEq ▸ hle) (IsLocalRing.maximalIdeal_le_jacobson ⊥)
      exact hx (by simpa [N, Ideal.span_singleton_eq_bot] using hbot)
    have hltk : (Ideal.span ({x * h} : Set R)).restrictScalars k < N.restrictScalars k :=
      (Submodule.restrictScalars_lt k).2 hlt
    exact (Submodule.finrank_lt_finrank_of_lt hltk).ne heq
  · intro hu
    rw [Ideal.span_singleton_mul_right_unit hu]
