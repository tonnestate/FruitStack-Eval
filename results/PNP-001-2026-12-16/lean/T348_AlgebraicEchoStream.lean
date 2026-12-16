/-
PNP-001 T348 — algebraic streaming and echo reconstruction (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t348.rs (forward contraction stream + reverse differentiation stream).
§1 echo law: Z(t) = Σ_{x∈Sol} Π_i t_{i,x_i} is affine in each t_{i,a};
   Z(probe i a h) = #{x : x_i ≠ a} + h · #{x : x_i = a}, hence ∂Z/∂t_{i,a} at t = 1 is the exact number of
   solutions with x_i = a; marginals sum to |Sol|; a positive marginal yields a witness.
§2 quantifiers as aggregation: ∃ ⟺ count > 0, ∀ ⟺ count = |Sol|.
§3 time reversal T = KᵀK: T x = 0 ⟺ K x = 0 — a mode may be discarded exactly when K annihilates it.
§4 information recovery: k erased F₂ symbols are recoverable from r syndrome bits only if k ≤ r.
-/
import Mathlib

namespace T348

open Finset Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {C : Type*} [DecidableEq C]

/-- weighted solution polynomial -/
def Z (Sol : Finset (ι → C)) (t : ι → C → ℝ) : ℝ := ∑ x ∈ Sol, ∏ i, t i (x i)

/-- all weights 1 except t_{i0,a} = h -/
def probe (i0 : ι) (a : C) (h : ℝ) : ι → C → ℝ := fun i c => if i = i0 ∧ c = a then h else 1

/-! ## 1. Echo law -/

theorem Z_one (Sol : Finset (ι → C)) : Z Sol (fun _ _ => 1) = Sol.card := by
  simp [Z]

theorem probe_one (i0 : ι) (a : C) : probe i0 a 1 = fun _ _ => 1 := by
  funext i c; simp [probe]

theorem echo_affine (Sol : Finset (ι → C)) (i0 : ι) (a : C) (h : ℝ) :
    Z Sol (probe i0 a h) =
      ((Sol.filter (fun x => ¬ x i0 = a)).card : ℝ) + h * (Sol.filter (fun x => x i0 = a)).card := by
  have hp : ∀ x : ι → C, ∏ i, probe i0 a h i (x i) = if x i0 = a then h else 1 := by
    intro x
    rw [Finset.prod_eq_single i0]
    · simp [probe]
    · intro i _ hi; simp [probe, hi]
    · simp
  unfold Z
  simp_rw [hp]
  rw [Finset.sum_ite, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
  ring

/-- the derivative with respect to t_{i,a} at t = 1 is the number of solutions with x_i = a -/
theorem echo_deriv (Sol : Finset (ι → C)) (i0 : ι) (a : C) :
    deriv (fun h => Z Sol (probe i0 a h)) 1 = (Sol.filter (fun x => x i0 = a)).card := by
  have : (fun h => Z Sol (probe i0 a h)) = fun h : ℝ =>
      ((Sol.filter (fun x => ¬ x i0 = a)).card : ℝ) + h * (Sol.filter (fun x => x i0 = a)).card :=
    funext (echo_affine Sol i0 a)
  rw [this]; simp

theorem marginal_sum [Fintype C] (Sol : Finset (ι → C)) (i0 : ι) :
    ∑ a : C, (Sol.filter (fun x => x i0 = a)).card = Sol.card :=
  (Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (x i0))).symm

theorem echo_witness (Sol : Finset (ι → C)) (i0 : ι) (a : C)
    (h : 0 < (Sol.filter (fun x => x i0 = a)).card) : ∃ x ∈ Sol, x i0 = a := by
  obtain ⟨x, hx⟩ := Finset.card_pos.mp h
  exact ⟨x, (Finset.mem_filter.mp hx).1, (Finset.mem_filter.mp hx).2⟩

/-! ## 2. Quantifiers as aggregation -/

theorem exists_agg {X : Type*} (Sol : Finset X) (P : X → Prop) [DecidablePred P] :
    (∃ x ∈ Sol, P x) ↔ 0 < (Sol.filter P).card := by
  rw [Finset.card_pos]
  constructor
  · rintro ⟨x, hx, hp⟩; exact ⟨x, Finset.mem_filter.mpr ⟨hx, hp⟩⟩
  · rintro ⟨x, hx⟩; exact ⟨x, (Finset.mem_filter.mp hx).1, (Finset.mem_filter.mp hx).2⟩

theorem forall_agg {X : Type*} (Sol : Finset X) (P : X → Prop) [DecidablePred P] :
    (∀ x ∈ Sol, P x) ↔ (Sol.filter P).card = Sol.card := by
  constructor
  · intro h; rw [Finset.filter_true_of_mem h]
  · intro h x hx
    have := Finset.eq_of_subset_of_card_le (Finset.filter_subset P Sol) (le_of_eq h.symm)
    rw [← this] at hx
    exact (Finset.mem_filter.mp hx).2

/-! ## 3. Time-reversal operator -/

theorem time_reversal_kernel {m n : ℕ} (K : Matrix (Fin m) (Fin n) ℝ) (x : Fin n → ℝ) :
    (Kᵀ * K) *ᵥ x = 0 ↔ K *ᵥ x = 0 := by
  constructor
  · intro h
    have h1 : x ⬝ᵥ ((Kᵀ * K) *ᵥ x) = (K *ᵥ x) ⬝ᵥ (K *ᵥ x) := by
      rw [← mulVec_mulVec, dotProduct_mulVec x Kᵀ (K *ᵥ x), vecMul_transpose]
    rw [h, dotProduct_zero] at h1
    exact dotProduct_self_eq_zero.mp h1.symm
  · intro h; rw [← mulVec_mulVec, h, mulVec_zero]

/-! ## 4. Information recovery bound -/

theorem erasure_bound {k r : ℕ} (f : (Fin k → ZMod 2) → (Fin r → ZMod 2)) (hf : Function.Injective f) :
    k ≤ r := by
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_fun, Fintype.card_fun, ZMod.card, Fintype.card_fin, Fintype.card_fin] at h
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp h

end T348
