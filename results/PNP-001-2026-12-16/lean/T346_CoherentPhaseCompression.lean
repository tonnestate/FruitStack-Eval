/-
PNP-001 T346/T347 — coherent phase compression and adaptive algebraic spectral filtering
(owner directives 2026-12-04; formalised by Claude). Implementation: checks/t316/src/bin/t346.rs
(RustedDuck rev 3c6ae53 unmodified: gf2::phase::{QuadraticPhase, gauss_sum, count_phases}).
χ(x) = (−1)^x on ZMod 2.
§1 character law Σ_β χ(v·β) = 2^d [v = 0].
§2 phase filter: Σ_β χ(αᵀMβ + m·β) = 2^d [αM + m = 0]; for symmetric M over F₂ the quadratic form is
   diagonal, xᵀMx = diag(M)·x, so diag(M) ⟂ ker M and the surviving sign is constant on every
   solution coset; window filter M(a + Ku) = m ⟺ (MK)u = m + Ma.
§3 phase recombination of 3-colourings: per form s, (s·α)(s·β) + s·α + s·β = [L(s)=0] + 1, and
   Σ_z Π_s χ(z_s q_s) = Π_s 2[q_s = 0] (product law); with M(z) = Σ z_s s sᵀ this is the identity
   N₀ = 2^{-|S|} Σ_z χ(|z|) Σ_{α,β} χ(αᵀM(z)β + diag M(z)·(α+β)).
§4 window splitting N(A) = N(A₀) + N(A₁) and preservation of a nonzero modular residue.
The rank form Σ_{α,β} χ(αᵀMβ + m·(α+β)) = (−1)^{rank M} 2^{2d−rank M} needs the classification of
symmetric bilinear forms over F₂ (congruence to I_r ⊕ 0 or hyperbolic ⊕ 0); it is NOT formalised
here and is checked by t346 against RustedDuck's gauss_sum on every matrix encountered.
-/
import Mathlib

namespace T346

open Finset Matrix

/-- the ±1 character of ZMod 2 -/
def χ (x : ZMod 2) : ℤ := if x = 0 then 1 else -1

theorem chi_add_one : ∀ x : ZMod 2, χ (x + 1) = -χ x := by decide

theorem chi_mul : ∀ x y : ZMod 2, χ (x + y) = χ x * χ y := by decide

/-! ## 1. Character law -/

theorem char_sum {d : ℕ} (v : Fin d → ZMod 2) :
    ∑ β : Fin d → ZMod 2, χ (v ⬝ᵥ β) = if v = 0 then 2 ^ d else 0 := by
  split_ifs with hv
  · subst hv; simp [χ, Fintype.card_fun, ZMod.card]
  · obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
      by_contra h; push_neg at h; exact hv (funext h)
    have hi1 : v i = 1 := by
      revert hi; generalize v i = a; revert a; decide
    set e : Fin d → ZMod 2 := Pi.single i 1
    have hS : ∑ β : Fin d → ZMod 2, χ (v ⬝ᵥ β) = ∑ β : Fin d → ZMod 2, χ (v ⬝ᵥ (β + e)) :=
      (Fintype.sum_equiv (Equiv.addRight e) _ _ (fun _ => rfl)).symm
    have hneg : ∑ β : Fin d → ZMod 2, χ (v ⬝ᵥ (β + e)) = -∑ β : Fin d → ZMod 2, χ (v ⬝ᵥ β) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl (fun β _ => ?_)
      rw [dotProduct_add, show v ⬝ᵥ e = 1 by simp [e, dotProduct_single, hi1], chi_add_one]
    linarith

/-! ## 2. Phase filter, diagonal law, window filter -/

theorem phase_filter {d : ℕ} (M : Matrix (Fin d) (Fin d) (ZMod 2)) (m α : Fin d → ZMod 2) :
    ∑ β : Fin d → ZMod 2, χ (α ⬝ᵥ (M *ᵥ β) + m ⬝ᵥ β) = if α ᵥ* M + m = 0 then 2 ^ d else 0 := by
  rw [← char_sum]
  refine Finset.sum_congr rfl (fun β _ => ?_)
  rw [dotProduct_mulVec, add_dotProduct]

theorem self_mul : ∀ a : ZMod 2, a * a = a := by decide

/-- over F₂ the quadratic form of a symmetric matrix is the linear form diag(M) -/
theorem quad_diag {d : ℕ} (M : Matrix (Fin d) (Fin d) (ZMod 2)) (hM : ∀ i j, M i j = M j i)
    (x : Fin d → ZMod 2) : x ⬝ᵥ (M *ᵥ x) = (fun i => M i i) ⬝ᵥ x := by
  simp only [dotProduct, mulVec, Finset.mul_sum]
  rw [← Finset.sum_product' (f := fun i j => x i * (M i j * x j))]
  rw [← Finset.sum_filter_add_sum_filter_not _ (fun p : Fin d × Fin d => p.1 = p.2)]
  have hoff : ∑ p ∈ (univ ×ˢ univ).filter (fun p : Fin d × Fin d => ¬ p.1 = p.2),
      x p.1 * (M p.1 p.2 * x p.2) = 0 := by
    refine Finset.sum_involution (fun p _ => p.swap) ?_ ?_ ?_ ?_
    · intro p _
      simp only [Prod.fst_swap, Prod.snd_swap]
      rw [hM p.2 p.1]
      have h2 : (2 : ZMod 2) = 0 := rfl
      linear_combination (x p.1 * M p.1 p.2 * x p.2) * h2
    · intro p hp _ h
      rw [Finset.mem_filter] at hp
      exact hp.2 (congrArg Prod.fst h).symm
    · intro p hp
      rw [Finset.mem_filter] at hp ⊢
      exact ⟨by simp, fun h => hp.2 h.symm⟩
    · intro p _; exact Prod.swap_swap p
  rw [hoff, add_zero, Finset.sum_filter, Finset.sum_product]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  linear_combination (M i i) * self_mul (x i)

theorem kernel_diag {d : ℕ} (M : Matrix (Fin d) (Fin d) (ZMod 2)) (hM : ∀ i j, M i j = M j i)
    (x : Fin d → ZMod 2) (hx : M *ᵥ x = 0) : (fun i => M i i) ⬝ᵥ x = 0 := by
  rw [← quad_diag M hM x, hx, dotProduct_zero]

/-- the surviving sign is constant on a solution coset α₀ + ker M -/
theorem sign_const {d : ℕ} (M : Matrix (Fin d) (Fin d) (ZMod 2)) (hM : ∀ i j, M i j = M j i)
    (a y : Fin d → ZMod 2) (hy : M *ᵥ y = 0) :
    (fun i => M i i) ⬝ᵥ (a + y) = (fun i => M i i) ⬝ᵥ a := by
  rw [dotProduct_add, kernel_diag M hM y hy, add_zero]

theorem cancel {d : ℕ} (x y : Fin d → ZMod 2) : x + x + y = y := by
  funext i
  simp only [Pi.add_apply]
  generalize x i = a; generalize y i = b; revert a b; decide

/-- window filter: on α = a + Ku the mode survives iff (MK)u = diag(M) + Ma -/
theorem window_filter {d k : ℕ} (M : Matrix (Fin d) (Fin d) (ZMod 2)) (K : Matrix (Fin d) (Fin k) (ZMod 2))
    (m a : Fin d → ZMod 2) (u : Fin k → ZMod 2) :
    M *ᵥ (a + K *ᵥ u) = m ↔ (M * K) *ᵥ u = m + M *ᵥ a := by
  rw [mulVec_add, ← mulVec_mulVec]
  constructor
  · intro h; rw [← h, add_comm (M *ᵥ a), add_assoc, add_comm, cancel]
  · intro h; rw [h, add_comm m, ← add_assoc, cancel]

/-! ## 3. Phase recombination of colourings -/

/-- per form s with a = s·α, b = s·β: the phase of z_s s sᵀ is [L(s) = 0] + 1 -/
theorem local_phase : ∀ a b : ZMod 2, a * b + a + b = (a + 1) * (b + 1) + 1 := by decide

theorem zero_iff : ∀ a b : ZMod 2, (a + 1) * (b + 1) = 1 ↔ a = 0 ∧ b = 0 := by decide

/-- diag(s sᵀ) = s over F₂ -/
theorem diag_rank_one {d : ℕ} (s : Fin d → ZMod 2) (i : Fin d) : (vecMulVec s s) i i = s i := by
  simp [vecMulVec_apply, self_mul]

/-- product law: summing the phases over all z leaves exactly the points with every q_s = 0 -/
theorem recombine {S : Type*} [Fintype S] [DecidableEq S] (q : S → ZMod 2) :
    ∑ z : S → ZMod 2, ∏ s, χ (z s * q s) = if ∀ s, q s = 0 then 2 ^ Fintype.card S else 0 := by
  rw [← Fintype.prod_sum (fun s (a : ZMod 2) => χ (a * q s))]
  have h1 : ∀ s, ∑ a : ZMod 2, χ (a * q s) = if q s = 0 then 2 else 0 := by
    intro s; generalize q s = b; revert b; decide
  simp_rw [h1]
  split_ifs with h
  · simp [h, Finset.prod_const, Finset.card_univ]
  · push_neg at h; obtain ⟨s, hs⟩ := h
    exact Finset.prod_eq_zero (Finset.mem_univ s) (by simp [hs])

/-! ## 4. Window splitting and modular residue -/

theorem split {X : Type*} (A : Finset X) (P : X → Prop) [DecidablePred P] (w : X → ℕ) :
    ∑ x ∈ A, w x = ∑ x ∈ A.filter P, w x + ∑ x ∈ A.filter (fun x => ¬ P x), w x :=
  (Finset.sum_filter_add_sum_filter_not A P w).symm

theorem residue_preserved (N₀ N₁ q : ℕ) (h : (N₀ + N₁) % q ≠ 0) : N₀ % q ≠ 0 ∨ N₁ % q ≠ 0 := by
  by_contra hc; push_neg at hc
  apply h; rw [Nat.add_mod, hc.1, hc.2]; simp

theorem residue_nonzero (N q : ℕ) (h : N % q ≠ 0) : N ≠ 0 := by
  rintro rfl; simp at h

end T346
