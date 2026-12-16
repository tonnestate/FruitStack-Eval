/-
T363 §14–§15 (owner directives 2026-12-05 "Constructive Nullity Reduction" and
"Compact Conditional Representations"), Claude.

(N1) Coordinate reconstruction: if the coordinates J separate the kernel of the linear map f
     (ker f ⊓ ker π_J = ⊥), every solution of f x = b is determined by x|_J.
(N2) Counting: hence at most 2^|J| solutions with all coordinates in {0,1}.
(D)  Exact conditioning-defect theorem: M = M₀ ∪ M₁ with a linear functional φ constant = a on
     M₀ and = c ≠ a on M₁; H₀ = {φ = a}.  Then
        affineSpan M₀ = affineSpan M ⊓ H₀  ↔  vectorSpan M₁ ≤ vectorSpan M₀.
     (Coordinate fibre: φ = x_i, a = b, c = 1-b.)
-/
import Mathlib

namespace T363N

open Finset

/-- (N1) -/
theorem coord_determines {k V W ι : Type*} [Field k] [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W] (f : V →ₗ[k] W) (π : V →ₗ[k] (ι → k))
    (hsep : LinearMap.ker f ⊓ LinearMap.ker π = ⊥) {x y : V}
    (hf : f x = f y) (hπ : π x = π y) : x = y := by
  have hmem : x - y ∈ LinearMap.ker f ⊓ LinearMap.ker π :=
    ⟨by simp [LinearMap.mem_ker, hf], by simp [LinearMap.mem_ker, hπ]⟩
  rw [hsep, Submodule.mem_bot] at hmem
  exact sub_eq_zero.mp hmem

/-- (N2) At most 2^|J| Boolean solutions when the coordinates J determine solutions. -/
theorem boolean_solutions_le {k : Type*} [Field k] [DecidableEq k] {n : ℕ}
    (J : Finset (Fin n)) (S : Finset (Fin n → k))
    (hbool : ∀ x ∈ S, ∀ i, x i = 0 ∨ x i = 1)
    (hdet : ∀ x ∈ S, ∀ y ∈ S, (∀ j ∈ J, x j = y j) → x = y) :
    S.card ≤ 2 ^ J.card := by
  classical
  let T : Finset (J → k) := Fintype.piFinset (fun _ => ({0, 1} : Finset k))
  have hT : T.card = 2 ^ J.card := by
    simp only [T, Fintype.card_piFinset, prod_const, card_univ, Fintype.card_coe]
    rw [card_pair zero_ne_one]
  rw [← hT]
  refine card_le_card_of_injOn (fun x j => x j) ?_ ?_
  · intro x hx
    simp only [T, coe_piFinset, Set.mem_pi, Set.mem_univ, mem_coe, mem_insert, mem_singleton, true_implies]
    exact fun j => hbool x hx j
  · intro x hx y hy hxy
    exact hdet x hx y hy (fun j hj => congrFun hxy ⟨j, hj⟩)

/-- (D) Exact conditioning-defect theorem. -/
theorem conditioning_lossless {k V : Type*} [Field k] [AddCommGroup V] [Module k V]
    (φ : V →ₗ[k] k) (M₀ M₁ : Set V) (a c : k) (hac : a ≠ c)
    (h₀ : ∀ x ∈ M₀, φ x = a) (h₁ : ∀ x ∈ M₁, φ x = c)
    {m₀ m₁ : V} (hm₀ : m₀ ∈ M₀) (hm₁ : m₁ ∈ M₁) :
    affineSpan k M₀ = affineSpan k (M₀ ∪ M₁) ⊓ AffineSubspace.mk' m₀ (LinearMap.ker φ) ↔
      vectorSpan k M₁ ≤ vectorSpan k M₀ := by
  set H := AffineSubspace.mk' m₀ (LinearMap.ker φ)
  -- the fibre directions lie in ker φ
  have hL : ∀ (N : Set V) (e : k), (∀ x ∈ N, φ x = e) → vectorSpan k N ≤ LinearMap.ker φ := by
    intro N e hN
    rw [vectorSpan_def, Submodule.span_le]
    rintro _ ⟨u, hu, v, hv, rfl⟩
    simp [LinearMap.mem_ker, hN u hu, hN v hv]
  have hL0 := hL M₀ a h₀
  have hL1 := hL M₁ c h₁
  have hm₀A : m₀ ∈ affineSpan k (M₀ ∪ M₁) := subset_affineSpan k _ (Or.inl hm₀)
  have hm₀H : m₀ ∈ H := AffineSubspace.self_mem_mk' _ _
  -- direction of the conditioned span
  have hdir : (affineSpan k (M₀ ∪ M₁) ⊓ H).direction = vectorSpan k M₀ ⊔ vectorSpan k M₁ := by
    rw [AffineSubspace.direction_inf_of_mem hm₀A hm₀H, AffineSubspace.direction_mk',
      direction_affineSpan, AffineSubspace.span_union, AffineSubspace.direction_sup
        (subset_affineSpan k _ hm₀) (subset_affineSpan k _ hm₁),
      direction_affineSpan, direction_affineSpan]
    apply le_antisymm
    · intro z ⟨hz, hzk⟩
      obtain ⟨l, hl, t, ht, rfl⟩ := Submodule.mem_sup.mp hz
      obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp ht
      have hφl : φ l = 0 := by
        obtain ⟨l0, hl0, l1, hl1, rfl⟩ := Submodule.mem_sup.mp hl
        simp [LinearMap.mem_ker.mp (hL0 hl0), LinearMap.mem_ker.mp (hL1 hl1)]
      have hr : r = 0 := by
        have h := LinearMap.mem_ker.mp hzk
        simp only [map_add, map_smul, hφl, vsub_eq_sub, map_sub, h₁ m₁ hm₁, h₀ m₀ hm₀,
          smul_eq_mul, zero_add] at h
        rcases mul_eq_zero.mp h with h | h
        · exact h
        · exact absurd (sub_eq_zero.mp h).symm hac
      simp [hr, hl]
    · exact le_inf (le_sup_left) (sup_le hL0 hL1)
  have hle : affineSpan k M₀ ≤ affineSpan k (M₀ ∪ M₁) ⊓ H := by
    refine le_inf (affineSpan_mono k Set.subset_union_left) (affineSpan_le.mpr ?_)
    intro x hx
    rw [AffineSubspace.mem_mk', vsub_eq_sub, LinearMap.mem_ker, map_sub, h₀ x hx, h₀ m₀ hm₀, sub_self]
  constructor
  · intro heq
    have := congrArg AffineSubspace.direction heq
    rw [direction_affineSpan, hdir] at this
    rw [this]; exact le_sup_right
  · intro hsub
    apply AffineSubspace.eq_of_direction_eq_of_nonempty_of_le _
      ⟨m₀, subset_affineSpan k _ hm₀⟩ hle
    rw [direction_affineSpan, hdir, sup_eq_left.mpr hsub]

end T363N
