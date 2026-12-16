/-
T363 §15–§16 (Claude, 2026-12-05): the algebraic steps of the factor-selection composition.

(E)  Lemma E: S consistent, new rows independent modulo row(S)  ⇒  S plus the new rows is consistent
     for every right-hand side.  (Used by Theorem 15.2 for the non-core rest R.)
(R2) Rank-2 phase forms over F₂: u·v + 1 = 0 forces u = v = 1; u·v + u = 0 is the 2-option defect u = 0 ∨ v = 1.
(B)  Affine barrier: an affine equation valid on all solutions holds on their affine span.  Hence every
     sound rule that only adds affine equations (Thm 5.1 propagation, forcing, phase cancellation, low-rank
     "uv+1" forms) is stationary once S = aff(Sol).
(C)  Free commitment at a hull-exact closure.
-/
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace T363S

/-- (E) Lemma E.  `hind`: g restricted to ker f is onto (= the rows of g are independent mod row(f)). -/
theorem lemmaE {K V W U : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    [AddCommGroup U] [Module K U] (f : V →ₗ[K] W) (g : V →ₗ[K] U)
    (hind : ∀ c : U, ∃ y, f y = 0 ∧ g y = c) {b : W} (hb : ∃ x₀, f x₀ = b) (c : U) :
    ∃ x, f x = b ∧ g x = c := by
  obtain ⟨x₀, hx₀⟩ := hb
  obtain ⟨y, hy, hgy⟩ := hind (c - g x₀)
  exact ⟨x₀ + y, by simp [hx₀, hy], by simp [hgy]⟩

/-- (R2a) -/
theorem rank2_one : ∀ u v : ZMod 2, u * v + 1 = 0 → u = 1 ∧ v = 1 := by decide

/-- (R2b) -/
theorem rank2_defect : ∀ u v : ZMod 2, u * v + u = 0 ↔ (u = 0 ∨ v = 1) := by decide

/-- (B) Affine barrier. -/
theorem affine_barrier {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (φ : V →ₗ[k] k) (c : k) (Sol : Set V) (h : ∀ x ∈ Sol, φ x = c) :
    ∀ x ∈ affineSpan k Sol, φ x = c := by
  intro x hx
  rcases Sol.eq_empty_or_nonempty with he | ⟨x₀, hx₀⟩
  · subst he
    rw [AffineSubspace.span_empty] at hx
    exact absurd hx (AffineSubspace.notMem_bot k V x)
  · have hle : affineSpan k Sol ≤ AffineSubspace.mk' x₀ (LinearMap.ker φ) := by
      refine affineSpan_le.mpr ?_
      intro y hy
      rw [SetLike.mem_coe, AffineSubspace.mem_mk', vsub_eq_sub, LinearMap.mem_ker, map_sub,
        h y hy, h x₀ hx₀, sub_self]
    have hm := hle hx
    rw [AffineSubspace.mem_mk', vsub_eq_sub, LinearMap.mem_ker, map_sub, sub_eq_zero] at hm
    rw [hm, h x₀ hx₀]

/-- (C) Free commitment (Thm 16.3): if every solution satisfies option 0 or option 1 of a defect and option 1
    is not implied on aff(Sol), then option 0 contains a solution.  At a hull-exact closure S = aff(Sol) every
    option of every active codim-2 defect is non-implied, hence every single commitment preserves satisfiability. -/
theorem free_commit {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (φ₀ φ₁ : V →ₗ[k] k) (c₀ c₁ : k) (Sol : Set V)
    (hcov : ∀ x ∈ Sol, φ₀ x = c₀ ∨ φ₁ x = c₁)
    (hnot : ∃ s ∈ affineSpan k Sol, φ₁ s ≠ c₁) : ∃ x ∈ Sol, φ₀ x = c₀ := by
  by_contra hno
  obtain ⟨s, hs, hne⟩ := hnot
  apply hne
  refine affine_barrier φ₁ c₁ Sol ?_ s hs
  intro x hx
  rcases hcov x hx with h0 | h1
  · exact absurd ⟨x, hx, h0⟩ hno
  · exact h1

/-- (U1) The u·v-membership operator (owner 2026-12-05): if 1 + u·v is a combination of the phases q_j, every
    solution has u = 1 and v = 1. -/
theorem uv_forces {X ι : Type*} (Sol : Set X) (q : ι → X → ZMod 2) (J : Finset ι) (u v : X → ZMod 2)
    (hcomb : ∀ x, 1 + u x * v x = ∑ j ∈ J, q j x) (hq : ∀ x ∈ Sol, ∀ j ∈ J, q j x = 0) :
    ∀ x ∈ Sol, u x = 1 ∧ v x = 1 := by
  intro x hx
  have h := hcomb x
  rw [Finset.sum_eq_zero (fun j hj => hq x hx j hj)] at h
  exact rank2_one (u x) (v x) (by rw [mul_comm] at h ⊢; rw [add_comm]; exact h)

/-- (U2) Subsumption: on the hypothesis branch \{u = 0\} the SAME combination is the constant 1, i.e. a
    combination with zero quadratic part and constant 1 — exactly what phase-cancellation extraction (§16.1)
    detects as a refutation.  Hence the operator for direction u is contained in Cl-forcing on the literal u = 0. -/
theorem uv_branch_const {X ι : Type*} (q : ι → X → ZMod 2) (J : Finset ι) (u v : X → ZMod 2)
    (hcomb : ∀ x, 1 + u x * v x = ∑ j ∈ J, q j x) : ∀ x, u x = 0 → ∑ j ∈ J, q j x = 1 := by
  intro x hu
  rw [← hcomb x, hu, zero_mul, add_zero]

/-- (R1) Retraction identity (owner's formula, verified): ℓ_j(Rz) = ℓ_j + ℓα, k_j(Rz) = k_j + ℓβ, ℓ² = ℓ. -/
theorem retract_identity : ∀ L Lj Kj α β : ZMod 2,
    (Lj + L * α) * (Kj + L * β) = Lj * Kj + L * (α * Kj + β * Lj + α * β) := by decide

/-- (R2) Safe retraction: if R moves only points with ℓ = 1, each q_j changes by ℓ·r_j, and every r_j vanishes on
    Sol ∩ \{ℓ = 1\}, then R maps Sol into Sol; with ℓ ∘ R = 0 the commitment ℓ = 0 preserves satisfiability. -/
theorem retract_safe {X ι : Type*} (q r : ι → X → ZMod 2) (ℓ : X → ZMod 2) (R : X → X)
    (hid : ∀ j x, q j (R x) = q j x + ℓ x * r j x)
    (hres : ∀ x, (∀ j, q j x = 0) → ℓ x = 1 → ∀ j, r j x = 0) :
    ∀ x, (∀ j, q j x = 0) → ∀ j, q j (R x) = 0 := by
  intro x hx j
  rw [hid, hx j, zero_add]
  rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (ℓ x) with h0 | h1
  · rw [h0, zero_mul]
  · rw [hres x hx h1 j, mul_zero]

theorem retract_commit {X ι : Type*} (q r : ι → X → ZMod 2) (ℓ : X → ZMod 2) (R : X → X)
    (hid : ∀ j x, q j (R x) = q j x + ℓ x * r j x)
    (hres : ∀ x, (∀ j, q j x = 0) → ℓ x = 1 → ∀ j, r j x = 0) (hℓ : ∀ x, ℓ (R x) = 0)
    (hsat : ∃ x, ∀ j, q j x = 0) : ∃ y, (∀ j, q j y = 0) ∧ ℓ y = 0 :=
  let ⟨x, hx⟩ := hsat
  ⟨R x, retract_safe q r ℓ R hid hres x hx, hℓ x⟩

end T363S
