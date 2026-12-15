module

public import Erdos485.BasicLemmas
public import Mathlib.RingTheory.Polynomial.GaussLemma
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.RingTheory.UniqueFactorizationDomain.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.EuclideanDomain
public import Mathlib.Algebra.Polynomial.FieldDivision

/-!
# Bivariate Polynomial Machinery for Erdős Problem #485

This module implements the bivariate squarefree-factorization and resultant-degree
argument from Schinzel (1987), specialized to `Biv := (ℂ[X])[X]` (outer variable `y = X`,
inner variable `z = C X`).

## Main Result

* `Erdos485.bivariate_eq_C_mul_sq`: If `F : (ℂ[X])[X]` is nonzero, not divisible by `y` or `z`,
  has `4 * zDeg F < m`, has pairwise distinct `(m, 1)`-weights on all nonzero monomials, and
  satisfies `F.eval (X ^ m) = X ^ s * g ^ 2`, then `F = C (C c) * F₀ ^ 2` for some nonzero `c : ℂ`
  and `F₀ : (ℂ[X])[X]`.
-/

public section

namespace Erdos485

open Polynomial

/-- Bivariate polynomials over `ℂ`, represented as `(ℂ[X])[X]` where the outer variable is `y = X`
and the inner variable is `z = C X`. -/
abbrev Biv := (ℂ[X])[X]

/-- The `z`-degree of a bivariate polynomial `F : (ℂ[X])[X]`: the maximum `natDegree` among
its `y`-coefficients. -/
noncomputable def zDeg (F : Biv) : ℕ :=
  F.support.sup (fun i => (F.coeff i).natDegree)

@[simp]
lemma zDeg_zero : zDeg 0 = 0 := by
  simp [zDeg]

lemma zDeg_C (p : ℂ[X]) : zDeg (C p) = p.natDegree := by
  by_cases hp : p = 0
  · subst hp; simp [zDeg]
  · simp [zDeg, Polynomial.support_C hp]

lemma coeff_natDegree_le_zDeg (F : Biv) (i : ℕ) : (F.coeff i).natDegree ≤ zDeg F := by
  by_cases hi : i ∈ F.support
  · exact Finset.le_sup (f := fun j => (F.coeff j).natDegree) hi
  · rw [Polynomial.notMem_support_iff.mp hi, natDegree_zero]
    exact Nat.zero_le _

lemma zDeg_le_iff {F : Biv} {d : ℕ} : zDeg F ≤ d ↔ ∀ i, (F.coeff i).natDegree ≤ d := by
  constructor
  · intro h i
    exact (coeff_natDegree_le_zDeg F i).trans h
  · intro h
    exact Finset.sup_le fun i _ => h i

lemma coeff_coeff_eq_zero_of_gt_zDeg {F : Biv} {i j : ℕ} (hj : zDeg F < j) :
    (F.coeff i).coeff j = 0 :=
  Polynomial.coeff_eq_zero_of_natDegree_lt ((coeff_natDegree_le_zDeg F i).trans_lt hj)

lemma zDeg_mul_le (A B : Biv) : zDeg (A * B) ≤ zDeg A + zDeg B := by
  rw [zDeg_le_iff]
  intro k
  rw [Polynomial.coeff_mul]
  refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun x _ => ?_
  exact Polynomial.natDegree_mul_le.trans
    (Nat.add_le_add (coeff_natDegree_le_zDeg A x.1) (coeff_natDegree_le_zDeg B x.2))

/-- Slice extracting the coefficient of `z ^ d` as a univariate polynomial in `y`. -/
noncomputable def topZ (F : Biv) (d : ℕ) : ℂ[X] :=
  ∑ i ∈ F.support, monomial i ((F.coeff i).coeff d)

lemma coeff_topZ (F : Biv) (d i : ℕ) : (topZ F d).coeff i = (F.coeff i).coeff d := by
  classical
  simp only [topZ, Polynomial.finsetSum_coeff, Polynomial.coeff_monomial]
  by_cases hi : i ∈ F.support
  · rw [Finset.sum_eq_single i]
    · simp
    · intro b _ hbi; simp [hbi]
    · intro h; exact (h hi).elim
  · rw [Finset.sum_eq_zero]
    · simp [Polynomial.notMem_support_iff.mp hi]
    · intro b hb; simp [show b ≠ i from fun h => hi (h ▸ hb)]

lemma eval_topZ (F : Biv) (β : ℕ) (η : ℂ) :
    (topZ F β).eval η = ∑ α ∈ F.support, ((F.coeff α).coeff β) * η ^ α := by
  unfold topZ
  rw [Polynomial.eval_finsetSum]
  refine Finset.sum_congr rfl fun α _ => ?_
  rw [Polynomial.eval_monomial]

lemma topZ_zDeg_ne_zero {F : Biv} (hF : F ≠ 0) : topZ F (zDeg F) ≠ 0 := by
  have hne : F.support.Nonempty := Polynomial.support_nonempty.mpr hF
  obtain ⟨i, hi, hmax⟩ := Finset.exists_mem_eq_sup F.support hne (fun j => (F.coeff j).natDegree)
  have hci : F.coeff i ≠ 0 := Polynomial.mem_support_iff.mp hi
  have hlead : (F.coeff i).coeff (zDeg F) ≠ 0 := by
    rw [show zDeg F = (F.coeff i).natDegree from hmax]
    exact Polynomial.leadingCoeff_ne_zero.mpr hci
  intro h0
  have := congr_arg (fun p => p.coeff i) h0
  rw [coeff_topZ, coeff_zero] at this
  exact hlead this

lemma zDeg_mul {A B : Biv} (hA : A ≠ 0) (hB : B ≠ 0) : zDeg (A * B) = zDeg A + zDeg B := by
  apply le_antisymm (zDeg_mul_le A B)
  have hprod : topZ A (zDeg A) * topZ B (zDeg B) ≠ 0 :=
    mul_ne_zero (topZ_zDeg_ne_zero hA) (topZ_zDeg_ne_zero hB)
  have hne : ∃ k, (topZ A (zDeg A) * topZ B (zDeg B)).coeff k ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hprod (Polynomial.ext fun k => by rw [hall k, coeff_zero])
  obtain ⟨k, hk⟩ := hne
  have heq : ((A * B).coeff k).coeff (zDeg A + zDeg B) =
      (topZ A (zDeg A) * topZ B (zDeg B)).coeff k := by
    rw [Polynomial.coeff_mul, Polynomial.finsetSum_coeff, Polynomial.coeff_mul]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Polynomial.coeff_mul, coeff_topZ, coeff_topZ]
    rw [Finset.sum_eq_single (zDeg A, zDeg B)]
    · intro y hy hne_y
      rw [Finset.mem_antidiagonal] at hy
      by_cases hy1 : zDeg A < y.1
      · rw [coeff_coeff_eq_zero_of_gt_zDeg hy1, zero_mul]
      · have hy2 : zDeg B < y.2 := by
          have : y.1 ≤ zDeg A := Nat.le_of_not_lt hy1
          have : y.1 ≠ zDeg A ∨ y.2 ≠ zDeg B := by
            by_contra h; push Not at h; exact hne_y (Prod.ext h.1 h.2)
          omega
        rw [coeff_coeff_eq_zero_of_gt_zDeg hy2, mul_zero]
    · intro hnot
      exact (hnot (Finset.mem_antidiagonal.mpr rfl)).elim
  have hnonzero : ((A * B).coeff k).coeff (zDeg A + zDeg B) ≠ 0 := heq ▸ hk
  exact (Polynomial.le_natDegree_of_ne_zero hnonzero).trans (coeff_natDegree_le_zDeg (A * B) k)

lemma zDeg_le_of_dvd {A B : Biv} (hB : B ≠ 0) (hdvd : A ∣ B) : zDeg A ≤ zDeg B := by
  obtain ⟨Q, rfl⟩ := hdvd
  have hA : A ≠ 0 := left_ne_zero_of_mul hB
  have hQ : Q ≠ 0 := right_ne_zero_of_mul hB
  rw [zDeg_mul hA hQ]
  exact Nat.le_add_right _ _

lemma zDeg_sq {A : Biv} : zDeg (A ^ 2) = 2 * zDeg A := by
  by_cases hA : A = 0
  · subst hA; simp
  · rw [sq, zDeg_mul hA hA, two_mul]

/-- The `(m, 1)`-weighted Euler differential operator `m * y * ∂/∂y + z * ∂/∂z` on `Biv`. -/
noncomputable def mapZEuler (H : Biv) : Biv :=
  ∑ i ∈ H.support, monomial i (X * (H.coeff i).derivative)

lemma coeff_mapZEuler (H : Biv) (α : ℕ) :
    (mapZEuler H).coeff α = X * (H.coeff α).derivative := by
  classical
  simp only [mapZEuler, Polynomial.finsetSum_coeff, Polynomial.coeff_monomial]
  by_cases hα : α ∈ H.support
  · rw [Finset.sum_eq_single α]
    · simp
    · intro b _ hb; simp [hb]
    · intro h; exact (h hα).elim
  · rw [Finset.sum_eq_zero]
    · rw [Polynomial.notMem_support_iff.mp hα, derivative_zero, mul_zero]
    · intro b hb; simp [show b ≠ α from fun h => hα (h ▸ hb)]

/-- The weighted Euler operator `eulerOp m H = m * y * ∂H/∂y + z * ∂H/∂z`. -/
noncomputable def eulerOp (m : ℕ) (H : Biv) : Biv :=
  (m : Biv) * (X * H.derivative) + mapZEuler H

lemma coeff_X_mul_derivative (p : ℂ[X]) (β : ℕ) :
    (X * p.derivative).coeff β = (β : ℂ) * p.coeff β := by
  cases β with
  | zero => simp
  | succ k =>
    rw [Polynomial.coeff_X_mul, Polynomial.coeff_derivative]
    push_cast
    ring

lemma coeff_eulerOp_outer (m : ℕ) (H : Biv) (α : ℕ) :
    (eulerOp m H).coeff α =
      C ((m * α : ℕ) : ℂ) * H.coeff α + X * (H.coeff α).derivative := by
  rw [eulerOp, Polynomial.coeff_add, coeff_mapZEuler]
  congr 1
  have hm : (m : Biv) = C (C (m : ℂ)) := by simp
  rw [hm, Polynomial.coeff_C_mul]
  cases α with
  | zero => simp
  | succ k =>
    rw [Polynomial.coeff_X_mul, Polynomial.coeff_derivative]
    rw [show ((k : ℂ[X]) + 1) = C ((k + 1 : ℕ) : ℂ) by simp]
    rw [← mul_assoc, mul_right_comm, ← map_mul, Nat.cast_mul]

lemma coeff_coeff_eulerOp (m : ℕ) (H : Biv) (α β : ℕ) :
    ((eulerOp m H).coeff α).coeff β = ((m * α + β : ℕ) : ℂ) * (H.coeff α).coeff β := by
  rw [coeff_eulerOp_outer, Polynomial.coeff_add, Polynomial.coeff_C_mul, coeff_X_mul_derivative]
  push_cast
  ring

lemma eulerOp_add (m : ℕ) (A B : Biv) :
    eulerOp m (A + B) = eulerOp m A + eulerOp m B := by
  ext α β
  simp only [Polynomial.coeff_add, coeff_coeff_eulerOp]
  ring

lemma eulerOp_mul (m : ℕ) (A B : Biv) :
    eulerOp m (A * B) = eulerOp m A * B + A * eulerOp m B := by
  ext α β
  rw [coeff_coeff_eulerOp, Polynomial.coeff_add, Polynomial.coeff_add]
  rw [Polynomial.coeff_mul, Polynomial.coeff_mul, Polynomial.coeff_mul]
  simp only [Polynomial.finsetSum_coeff]
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Finset.mem_antidiagonal] at hx
  rw [Polynomial.coeff_mul, Polynomial.coeff_mul, Polynomial.coeff_mul]
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun y hy => ?_
  rw [Finset.mem_antidiagonal] at hy
  rw [coeff_coeff_eulerOp, coeff_coeff_eulerOp]
  have hwt : ((m * α + β : ℕ) : ℂ) =
      ((m * x.1 + y.1 : ℕ) : ℂ) + ((m * x.2 + y.2 : ℕ) : ℂ) := by
    have hnat : m * α + β = (m * x.1 + y.1) + (m * x.2 + y.2) := by
      rw [← hx, ← hy]; ring
    exact_mod_cast hnat
  rw [hwt]
  ring

lemma natDegree_eulerOp_le (m : ℕ) (H : Biv) : (eulerOp m H).natDegree ≤ H.natDegree := by
  refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun α hα => ?_
  ext β
  rw [coeff_coeff_eulerOp, Polynomial.coeff_eq_zero_of_natDegree_lt hα, coeff_zero, mul_zero]

lemma zDeg_eulerOp_le (m : ℕ) (H : Biv) : zDeg (eulerOp m H) ≤ zDeg H := by
  rw [zDeg_le_iff]
  intro α
  refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun β hβ => ?_
  rw [coeff_coeff_eulerOp, coeff_coeff_eq_zero_of_gt_zDeg hβ, mul_zero]

lemma natDegree_eulerOp_eq {m : ℕ} (hm : 0 < m) {H : Biv} (hH : 0 < H.natDegree) :
    (eulerOp m H).natDegree = H.natDegree := by
  apply le_antisymm (natDegree_eulerOp_le m H)
  have hne : H.coeff H.natDegree ≠ 0 := by
    intro h0
    have hH0 : H = 0 := Polynomial.leadingCoeff_eq_zero.mp h0
    subst hH0
    simp at hH
  have hβ : ∃ β, (H.coeff H.natDegree).coeff β ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hne (Polynomial.ext fun β => by rw [hall β, coeff_zero])
  obtain ⟨β, hβ⟩ := hβ
  have hcoeff_ne : (eulerOp m H).coeff H.natDegree ≠ 0 := by
    intro h0
    have := congr_arg (fun p => p.coeff β) h0
    rw [coeff_coeff_eulerOp, coeff_zero] at this
    have hpos : 0 < m * H.natDegree + β := by nlinarith
    exact mul_ne_zero (Nat.cast_ne_zero.mpr (Nat.ne_of_gt hpos)) hβ this
  exact Polynomial.le_natDegree_of_ne_zero hcoeff_ne

/-- Chain rule: evaluating `eulerOp m H` at `y = X ^ m` yields `X * (H.eval (X ^ m))'`. -/
lemma eval_eulerOp_X_pow (m : ℕ) (H : Biv) :
    (eulerOp m H).eval (X ^ m) = X * (H.eval (X ^ m)).derivative := by
  induction H using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [eulerOp_add, Polynomial.eval_add, Polynomial.eval_add, Polynomial.derivative_add,
      mul_add, hp, hq]
  | monomial α p =>
    have h1 : (monomial α p : Biv).eval (X ^ m) = p * X ^ (m * α) := by
      rw [Polynomial.eval_monomial, ← pow_mul]
    have h2 : eulerOp m (monomial α p) =
        monomial α (C ((m * α : ℕ) : ℂ) * p + X * p.derivative) := by
      ext i
      rw [coeff_eulerOp_outer, Polynomial.coeff_monomial, Polynomial.coeff_monomial]
      split_ifs with h
      · subst h; rfl
      · simp
    rw [h2, h1, Polynomial.eval_monomial, ← pow_mul]
    rw [Polynomial.derivative_mul, Polynomial.derivative_X_pow]
    cases hma : m * α with
    | zero =>
      simp only [Nat.cast_zero, map_zero, zero_mul, zero_add, pow_zero, mul_one, mul_zero,
        add_zero]
    | succ k =>
      have hX : (X : ℂ[X]) * X ^ k = X ^ (k + 1) := by rw [← pow_succ']
      simp only [Nat.add_sub_cancel]
      calc (C ((k + 1 : ℕ) : ℂ) * p + X * p.derivative) * X ^ (k + 1)
          = X * p.derivative * X ^ (k + 1) + p * C ((k + 1 : ℕ) : ℂ) * (X * X ^ k) := by
              rw [hX]; ring
        _ = X * (p.derivative * X ^ (k + 1) + p * (C ((k + 1 : ℕ) : ℂ) * X ^ k)) := by ring

/-- Distinct `(m, 1)`-weights on all nonzero monomials of `F`. -/
@[expose] def HasDistinctWeights (m : ℕ) (F : Biv) : Prop :=
  ∀ α₁ β₁ α₂ β₂,
    (F.coeff α₁).coeff β₁ ≠ 0 → (F.coeff α₂).coeff β₂ ≠ 0 →
    m * α₁ + β₁ = m * α₂ + β₂ → α₁ = α₂ ∧ β₁ = β₂

/-- Every nonzero polynomial in `Biv` factors as `F₀ ^ 2 * H` with `H` squarefree. -/
lemma exists_sq_mul_squarefree (F : Biv) (hF : F ≠ 0) :
    ∃ F₀ H : Biv, F = F₀ ^ 2 * H ∧ Squarefree H := by
  induction F using (wellFounded_dvdNotUnit (α := Biv)).induction with
  | h F ih =>
    by_cases hsq : Squarefree F
    · exact ⟨1, F, by ring, hsq⟩
    · simp only [Squarefree, not_forall] at hsq
      obtain ⟨x, hx⟩ := hsq
      obtain ⟨⟨G, hFG⟩, hxu⟩ := hx
      have hx0 : x ≠ 0 := by
        intro h0; subst h0; simp at hFG; exact hF hFG
      have hG0 : G ≠ 0 := by
        intro h0; subst h0; simp at hFG; exact hF hFG
      have hxxu : ¬ IsUnit (x * x) := fun hu => hxu (isUnit_of_mul_isUnit_left hu)
      have hdvd : DvdNotUnit G F := ⟨hG0, x * x, hxxu, by rw [hFG]; ring⟩
      obtain ⟨F₁, H, hGH, hH⟩ := ih G hdvd hG0
      refine ⟨x * F₁, H, ?_, hH⟩
      rw [hFG, hGH]
      ring

/-- If `X ∤ F` and `C X ∤ F` and `F` has distinct `(m, 1)`-weights, then no irreducible factor
`G` of `F` can be isobaric with weights `(m, 1)`. -/
lemma not_isobaric_of_irreducible_dvd {m : ℕ} {F G : Biv}
    (hF : F ≠ 0) (hXy : ¬ (X ∣ F)) (hXz : ¬ (C X ∣ F))
    (hwt : HasDistinctWeights m F)
    (hGirr : Irreducible G) (hGF : G ∣ F)
    (w : ℕ) (hiso : ∀ α β, (G.coeff α).coeff β ≠ 0 → m * α + β = w) : False := by
  obtain ⟨R, hFR⟩ := hGF
  have hG0 : G ≠ 0 := hGirr.ne_zero
  have hR0 : R ≠ 0 := right_ne_zero_of_mul (hFR ▸ hF)
  -- Collect the nonzero monomial indices `(α, β)` of `G` and `R`
  let suppG : Finset (ℕ × ℕ) := G.support.biUnion fun α => (G.coeff α).support.image (α, ·)
  let suppR : Finset (ℕ × ℕ) := R.support.biUnion fun γ => (R.coeff γ).support.image (γ, ·)
  have hmemG : ∀ p : ℕ × ℕ, p ∈ suppG ↔ (G.coeff p.1).coeff p.2 ≠ 0 := by
    intro ⟨α, β⟩
    simp only [suppG, Finset.mem_biUnion, Polynomial.mem_support_iff, Finset.mem_image,
      Prod.mk.injEq]
    constructor
    · rintro ⟨a, _, b, hb, rfl, rfl⟩; exact hb
    · intro h
      refine ⟨α, ?_, β, h, rfl, rfl⟩
      intro h0; rw [h0, coeff_zero] at h; exact h rfl
  have hmemR : ∀ p : ℕ × ℕ, p ∈ suppR ↔ (R.coeff p.1).coeff p.2 ≠ 0 := by
    intro ⟨γ, δ⟩
    simp only [suppR, Finset.mem_biUnion, Polynomial.mem_support_iff, Finset.mem_image,
      Prod.mk.injEq]
    constructor
    · rintro ⟨a, _, b, hb, rfl, rfl⟩; exact hb
    · intro h
      refine ⟨γ, ?_, δ, h, rfl, rfl⟩
      intro h0; rw [h0, coeff_zero] at h; exact h rfl
  have hGne : suppG.Nonempty := by
    have ⟨α, hα⟩ := Polynomial.support_nonempty.mpr hG0
    have ⟨β, hβ⟩ := Polynomial.support_nonempty.mpr (Polynomial.mem_support_iff.mp hα)
    exact ⟨(α, β), (hmemG _).mpr (Polynomial.mem_support_iff.mp hβ)⟩
  have hRne : suppR.Nonempty := by
    have ⟨γ, hγ⟩ := Polynomial.support_nonempty.mpr hR0
    have ⟨δ, hδ⟩ := Polynomial.support_nonempty.mpr (Polynomial.mem_support_iff.mp hγ)
    exact ⟨(γ, δ), (hmemR _).mpr (Polynomial.mem_support_iff.mp hδ)⟩
  -- `G` has at least two nonzero monomials with different `y`-degrees
  have hG_two : ∃ p₁ ∈ suppG, ∃ p₂ ∈ suppG, p₁.1 < p₂.1 := by
    by_contra hnot
    push Not at hnot
    obtain ⟨p₀, hp₀⟩ := hGne
    have hall : ∀ p ∈ suppG, p = p₀ := by
      intro p hp
      have h1 : p.1 = p₀.1 := le_antisymm (hnot p₀ hp₀ p hp) (hnot p hp p₀ hp₀)
      have hw1 := hiso p.1 p.2 ((hmemG p).mp hp)
      have hw0 := hiso p₀.1 p₀.2 ((hmemG p₀).mp hp₀)
      rw [h1] at hw1
      have h2 : p.2 = p₀.2 := by omega
      exact Prod.ext h1 h2
    -- Then `G` is a single monomial `C (C c * X ^ p₀.2) * X ^ p₀.1`
    have hG_mono : G = C (C ((G.coeff p₀.1).coeff p₀.2) * X ^ p₀.2) * X ^ p₀.1 := by
      ext α β
      by_cases h : (α, β) = p₀
      · rcases h with rfl
        simp only [Polynomial.coeff_C_mul_X_pow, ↓reduceIte]
      · have h0 : (G.coeff α).coeff β = 0 := by
          by_contra hne
          exact h (hall (α, β) ((hmemG _).mpr hne))
        rw [h0]
        rw [Polynomial.coeff_C_mul_X_pow]
        split_ifs with hα
        · rw [Polynomial.coeff_C_mul_X_pow]
          split_ifs with hβ
          · exfalso; exact h (Prod.ext hα hβ)
          · rfl
        · simp
    by_cases h1 : 0 < p₀.1
    · apply hXy
      rw [hFR, hG_mono]
      refine ⟨C (C ((G.coeff p₀.1).coeff p₀.2) * X ^ p₀.2) * X ^ (p₀.1 - 1) * R, ?_⟩
      have hpow : (X : Biv) ^ p₀.1 = X * X ^ (p₀.1 - 1) := by
        rw [← pow_succ', Nat.sub_add_cancel h1]
      rw [hpow]; ring
    · by_cases h2 : 0 < p₀.2
      · apply hXz
        rw [hFR, hG_mono]
        refine ⟨C (C ((G.coeff p₀.1).coeff p₀.2) * X ^ (p₀.2 - 1)) * X ^ p₀.1 * R, ?_⟩
        have hpow : (X : ℂ[X]) ^ p₀.2 = X * X ^ (p₀.2 - 1) := by
          rw [← pow_succ', Nat.sub_add_cancel h2]
        rw [hpow]
        have : C (C ((G.coeff p₀.1).coeff p₀.2) * (X * X ^ (p₀.2 - 1))) =
            C X * C (C ((G.coeff p₀.1).coeff p₀.2) * X ^ (p₀.2 - 1)) := by
          rw [← map_mul]; congr 1; ring
        rw [this]; ring
      · have hp1 : p₀.1 = 0 := Nat.eq_zero_of_not_pos h1
        have hp2 : p₀.2 = 0 := Nat.eq_zero_of_not_pos h2
        rw [hp1, hp2, pow_zero, mul_one, pow_zero, mul_one] at hG_mono
        have hc0 : (G.coeff 0).coeff 0 ≠ 0 := by
          have := (hmemG p₀).mp hp₀
          rwa [hp1, hp2] at this
        have hu : IsUnit G := by
          rw [hG_mono]
          exact Polynomial.isUnit_C.mpr (Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hc0))
        exact hGirr.not_isUnit hu
  -- Minimum and maximum `y`-degree in `suppG`
  let αMin := (suppG.image Prod.fst).min' (hGne.image _)
  let αMax := (suppG.image Prod.fst).max' (hGne.image _)
  have hαMin_mem : αMin ∈ suppG.image Prod.fst := Finset.min'_mem _ _
  have hαMax_mem : αMax ∈ suppG.image Prod.fst := Finset.max'_mem _ _
  obtain ⟨⟨α₁, β₁⟩, h1_mem, hα₁_eq⟩ := Finset.mem_image.mp hαMin_mem
  obtain ⟨⟨α₂, β₂⟩, h2_mem, hα₂_eq⟩ := Finset.mem_image.mp hαMax_mem
  dsimp only at hα₁_eq hα₂_eq
  have hα₁₂ : α₁ < α₂ := by
    obtain ⟨p₁, hp₁, p₂, hp₂, hlt⟩ := hG_two
    have hle1 : α₁ ≤ p₁.1 := hα₁_eq ▸ Finset.min'_le _ _ (Finset.mem_image_of_mem _ hp₁)
    have hle2 : p₂.1 ≤ α₂ := hα₂_eq ▸ Finset.le_max' _ _ (Finset.mem_image_of_mem _ hp₂)
    omega
  -- Minimum weight `wR` in `suppR`, and minimum/maximum `y`-degree among weight-`wR` terms of `R`
  let wR := (suppR.image (fun p => m * p.1 + p.2)).min' (hRne.image _)
  let suppRMin := suppR.filter (fun p => m * p.1 + p.2 = wR)
  have hRMin_ne : suppRMin.Nonempty := by
    obtain ⟨p, hp, hpw⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hRne.image (fun p => m * p.1 + p.2)))
    exact ⟨p, Finset.mem_filter.mpr ⟨hp, hpw⟩⟩
  let γMin := (suppRMin.image Prod.fst).min' (hRMin_ne.image _)
  let γMax := (suppRMin.image Prod.fst).max' (hRMin_ne.image _)
  obtain ⟨⟨γ₁, δ₁⟩, hr1_mem, hγ₁_eq⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hRMin_ne.image Prod.fst))
  obtain ⟨⟨γ₂, δ₂⟩, hr2_mem, hγ₂_eq⟩ := Finset.mem_image.mp (Finset.max'_mem _ (hRMin_ne.image Prod.fst))
  dsimp only at hγ₁_eq hγ₂_eq
  have hr1_supp : (γ₁, δ₁) ∈ suppR := (Finset.mem_filter.mp hr1_mem).1
  have hr1_wt : m * γ₁ + δ₁ = wR := (Finset.mem_filter.mp hr1_mem).2
  have hr2_supp : (γ₂, δ₂) ∈ suppR := (Finset.mem_filter.mp hr2_mem).1
  have hr2_wt : m * γ₂ + δ₂ = wR := (Finset.mem_filter.mp hr2_mem).2
  have hγ₁₂ : γ₁ ≤ γ₂ := by
    rw [hγ₁_eq]
    exact Finset.min'_le _ _ (Finset.mem_image_of_mem Prod.fst hr2_mem)
  have hw1 : m * α₁ + β₁ = w := hiso α₁ β₁ ((hmemG _).mp h1_mem)
  have hw2 : m * α₂ + β₂ = w := hiso α₂ β₂ ((hmemG _).mp h2_mem)
  -- Show `(F.coeff (α₁ + γ₁)).coeff (β₁ + δ₁) ≠ 0`
  have hF_min_ne : (F.coeff (α₁ + γ₁)).coeff (β₁ + δ₁) ≠ 0 := by
    rw [hFR, Polynomial.coeff_mul, Polynomial.finsetSum_coeff]
    rw [Finset.sum_eq_single (α₁, γ₁)]
    · rw [Polynomial.coeff_mul, Finset.sum_eq_single (β₁, δ₁)]
      · exact mul_ne_zero ((hmemG _).mp h1_mem) ((hmemR _).mp hr1_supp)
      · intro y hy hne_y
        rw [Finset.mem_antidiagonal] at hy
        by_cases hg : (G.coeff α₁).coeff y.1 = 0
        · rw [hg, zero_mul]
        · have hy1 : y.1 = β₁ := by
            have := hiso α₁ y.1 hg
            omega
          have hy2 : y.2 = δ₁ := by omega
          exact (hne_y (Prod.ext hy1 hy2)).elim
      · intro hnot; exact (hnot (Finset.mem_antidiagonal.mpr rfl)).elim
    · intro x hx hne_x
      rw [Finset.mem_antidiagonal] at hx
      rw [Polynomial.coeff_mul]
      refine Finset.sum_eq_zero fun y hy => ?_
      rw [Finset.mem_antidiagonal] at hy
      by_cases hg : (G.coeff x.1).coeff y.1 = 0
      · rw [hg, zero_mul]
      · by_cases hr : (R.coeff x.2).coeff y.2 = 0
        · rw [hr, mul_zero]
        · exfalso
          have hgx : m * x.1 + y.1 = w := hiso x.1 y.1 hg
          have hrx_ge : wR ≤ m * x.2 + y.2 :=
            Finset.min'_le _ _
              (Finset.mem_image_of_mem (fun p : ℕ × ℕ => m * p.1 + p.2)
                ((hmemR (x.2, y.2)).mpr hr))
          have hsum : (m * x.1 + y.1) + (m * x.2 + y.2) = w + wR := by
            calc (m * x.1 + y.1) + (m * x.2 + y.2)
                = m * (x.1 + x.2) + (y.1 + y.2) := by ring
              _ = m * (α₁ + γ₁) + (β₁ + δ₁) := by rw [hx, hy]
              _ = (m * α₁ + β₁) + (m * γ₁ + δ₁) := by ring
              _ = w + wR := by rw [hw1, hr1_wt]
          have hrx_eq : m * x.2 + y.2 = wR := by omega
          have hx1_ge : α₁ ≤ x.1 :=
            hα₁_eq ▸ Finset.min'_le _ _ (Finset.mem_image_of_mem Prod.fst ((hmemG (x.1, y.1)).mpr hg))
          have hx2_ge : γ₁ ≤ x.2 :=
            hγ₁_eq ▸ Finset.min'_le _ _ (Finset.mem_image_of_mem Prod.fst
              (Finset.mem_filter.mpr ⟨(hmemR (x.2, y.2)).mpr hr, hrx_eq⟩))
          have hx1 : x.1 = α₁ := by omega
          have hx2 : x.2 = γ₁ := by omega
          exact hne_x (Prod.ext hx1 hx2)
    · intro hnot; exact (hnot (Finset.mem_antidiagonal.mpr rfl)).elim
  -- Show `(F.coeff (α₂ + γ₂)).coeff (β₂ + δ₂) ≠ 0`
  have hF_max_ne : (F.coeff (α₂ + γ₂)).coeff (β₂ + δ₂) ≠ 0 := by
    rw [hFR, Polynomial.coeff_mul, Polynomial.finsetSum_coeff]
    rw [Finset.sum_eq_single (α₂, γ₂)]
    · rw [Polynomial.coeff_mul, Finset.sum_eq_single (β₂, δ₂)]
      · exact mul_ne_zero ((hmemG _).mp h2_mem) ((hmemR _).mp hr2_supp)
      · intro y hy hne_y
        rw [Finset.mem_antidiagonal] at hy
        by_cases hg : (G.coeff α₂).coeff y.1 = 0
        · rw [hg, zero_mul]
        · have hy1 : y.1 = β₂ := by
            have := hiso α₂ y.1 hg
            omega
          have hy2 : y.2 = δ₂ := by omega
          exact (hne_y (Prod.ext hy1 hy2)).elim
      · intro hnot; exact (hnot (Finset.mem_antidiagonal.mpr rfl)).elim
    · intro x hx hne_x
      rw [Finset.mem_antidiagonal] at hx
      rw [Polynomial.coeff_mul]
      refine Finset.sum_eq_zero fun y hy => ?_
      rw [Finset.mem_antidiagonal] at hy
      by_cases hg : (G.coeff x.1).coeff y.1 = 0
      · rw [hg, zero_mul]
      · by_cases hr : (R.coeff x.2).coeff y.2 = 0
        · rw [hr, mul_zero]
        · exfalso
          have hgx : m * x.1 + y.1 = w := hiso x.1 y.1 hg
          have hrx_ge : wR ≤ m * x.2 + y.2 :=
            Finset.min'_le _ _
              (Finset.mem_image_of_mem (fun p : ℕ × ℕ => m * p.1 + p.2)
                ((hmemR (x.2, y.2)).mpr hr))
          have hsum : (m * x.1 + y.1) + (m * x.2 + y.2) = w + wR := by
            calc (m * x.1 + y.1) + (m * x.2 + y.2)
                = m * (x.1 + x.2) + (y.1 + y.2) := by ring
              _ = m * (α₂ + γ₂) + (β₂ + δ₂) := by rw [hx, hy]
              _ = (m * α₂ + β₂) + (m * γ₂ + δ₂) := by ring
              _ = w + wR := by rw [hw2, hr2_wt]
          have hrx_eq : m * x.2 + y.2 = wR := by omega
          have hx1_le : x.1 ≤ α₂ :=
            hα₂_eq ▸ Finset.le_max' _ _ (Finset.mem_image_of_mem Prod.fst ((hmemG (x.1, y.1)).mpr hg))
          have hx2_le : x.2 ≤ γ₂ :=
            hγ₂_eq ▸ Finset.le_max' _ _ (Finset.mem_image_of_mem Prod.fst
              (Finset.mem_filter.mpr ⟨(hmemR (x.2, y.2)).mpr hr, hrx_eq⟩))
          have hx1 : x.1 = α₂ := by omega
          have hx2 : x.2 = γ₂ := by omega
          exact hne_x (Prod.ext hx1 hx2)
    · intro hnot; exact (hnot (Finset.mem_antidiagonal.mpr rfl)).elim
  -- Both positions have the same weight `w + wR`, yet `α₁ + γ₁ < α₂ + γ₂`
  have hsame : m * (α₁ + γ₁) + (β₁ + δ₁) = m * (α₂ + γ₂) + (β₂ + δ₂) := by
    calc m * (α₁ + γ₁) + (β₁ + δ₁)
        = (m * α₁ + β₁) + (m * γ₁ + δ₁) := by ring
      _ = w + wR := by rw [hw1, hr1_wt]
      _ = (m * α₂ + β₂) + (m * γ₂ + δ₂) := by rw [hw2, hr2_wt]
      _ = m * (α₂ + γ₂) + (β₂ + δ₂) := by ring
  have heq := (hwt _ _ _ _ hF_min_ne hF_max_ne hsame).1
  omega

/-- No irreducible factor of `H` divides both `H` and `eulerOp m H`. -/
lemma not_dvd_eulerOp_of_irreducible {m : ℕ} (hm : 0 < m) {F H G : Biv}
    (hF : F ≠ 0) (hXy : ¬ (X ∣ F)) (hXz : ¬ (C X ∣ F))
    (hwt : HasDistinctWeights m F)
    (hHF : H ∣ F) (hHsq : Squarefree H)
    (hGirr : Irreducible G) (hGH : G ∣ H) (hGH1 : G ∣ eulerOp m H) : False := by
  obtain ⟨Q, hHQ⟩ := hGH
  have hGprime : Prime G := UniqueFactorizationMonoid.irreducible_iff_prime.mp hGirr
  have hG_not_dvd_Q : ¬ (G ∣ Q) := by
    intro hGQ
    obtain ⟨Q', rfl⟩ := hGQ
    have hGG : G * G ∣ H := ⟨Q', by rw [hHQ]; ring⟩
    exact hGirr.not_isUnit (hHsq G hGG)
  have hmul : G ∣ eulerOp m G * Q := by
    have hder : eulerOp m H = eulerOp m G * Q + G * eulerOp m Q := by
      rw [hHQ, eulerOp_mul]
    rw [hder] at hGH1
    have hsub : G ∣ (eulerOp m G * Q + G * eulerOp m Q) - G * eulerOp m Q :=
      dvd_sub hGH1 (dvd_mul_right G _)
    simpa using hsub
  have hGG1 : G ∣ eulerOp m G :=
    (hGprime.dvd_or_dvd hmul).resolve_right hG_not_dvd_Q
  obtain ⟨U, hU⟩ := hGG1
  -- Show `eulerOp m G ≠ 0`
  have hG1_ne : eulerOp m G ≠ 0 := by
    intro h0
    have hconst : ∀ α β, (G.coeff α).coeff β ≠ 0 → α = 0 ∧ β = 0 := by
      intro α β hne
      have := congr_arg (fun p => (p.coeff α).coeff β) h0
      rw [coeff_coeff_eulerOp, coeff_zero, coeff_zero] at this
      have hwt0 : m * α + β = 0 := Nat.cast_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hne)
      have hα0 : α = 0 := by nlinarith
      have hβ0 : β = 0 := by omega
      exact ⟨hα0, hβ0⟩
    have hG_eq : G = C (C ((G.coeff 0).coeff 0)) := by
      ext α β
      by_cases h : α = 0 ∧ β = 0
      · rcases h with ⟨rfl, rfl⟩; simp
      · have h0 : (G.coeff α).coeff β = 0 := by
          by_contra hne; exact h (hconst α β hne)
        rw [h0]
        by_cases hα : α = 0
        · subst hα
          have hβ : β ≠ 0 := fun hb => h ⟨rfl, hb⟩
          simp [Polynomial.coeff_C, hβ]
        · simp [Polynomial.coeff_C, hα]
    have hc0 : (G.coeff 0).coeff 0 ≠ 0 := by
      intro hc
      rw [hc, map_zero, map_zero] at hG_eq
      exact hGirr.ne_zero hG_eq
    exact hGirr.not_isUnit (hG_eq ▸ Polynomial.isUnit_C.mpr
      (Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hc0)))
  have hU_ne : U ≠ 0 := right_ne_zero_of_mul (hU ▸ hG1_ne)
  have hU_y : U.natDegree = 0 := by
    have hle : (G * U).natDegree ≤ G.natDegree := hU ▸ natDegree_eulerOp_le m G
    rw [Polynomial.natDegree_mul hGirr.ne_zero hU_ne] at hle
    omega
  have hU_z : zDeg U = 0 := by
    have hle : zDeg (G * U) ≤ zDeg G := hU ▸ zDeg_eulerOp_le m G
    rw [zDeg_mul hGirr.ne_zero hU_ne] at hle
    omega
  let c : ℂ := (U.coeff 0).coeff 0
  have hU_eq : U = C (C c) := by
    have h1 : U = C (U.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hU_y
    have h2 : U.coeff 0 = C ((U.coeff 0).coeff 0) :=
      Polynomial.eq_C_of_natDegree_eq_zero (Nat.eq_zero_of_le_zero (hU_z ▸ coeff_natDegree_le_zDeg U 0))
    rw [h1, h2]
  -- Pick one nonzero monomial of `G` to get its weight `w`
  have ⟨α₀, hα₀⟩ := Polynomial.support_nonempty.mpr hGirr.ne_zero
  have ⟨β₀, hβ₀⟩ := Polynomial.support_nonempty.mpr (Polynomial.mem_support_iff.mp hα₀)
  have h0ne : (G.coeff α₀).coeff β₀ ≠ 0 := Polynomial.mem_support_iff.mp hβ₀
  have hc_eq : c = ((m * α₀ + β₀ : ℕ) : ℂ) := by
    have := congr_arg (fun p => (p.coeff α₀).coeff β₀) hU
    rw [coeff_coeff_eulerOp, hU_eq, Polynomial.coeff_mul_C, Polynomial.coeff_mul_C] at this
    exact mul_left_cancel₀ h0ne (by linear_combination -this)
  have hiso : ∀ α β, (G.coeff α).coeff β ≠ 0 → m * α + β = m * α₀ + β₀ := by
    intro α β hne
    have := congr_arg (fun p => (p.coeff α).coeff β) hU
    rw [coeff_coeff_eulerOp, hU_eq, Polynomial.coeff_mul_C, Polynomial.coeff_mul_C, hc_eq] at this
    exact Nat.cast_injective (mul_left_cancel₀ hne (by linear_combination this))
  exact not_isobaric_of_irreducible_dvd hF hXy hXz hwt hGirr (dvd_trans (⟨Q, hHQ⟩ : G ∣ H) hHF)
    (m * α₀ + β₀) hiso

/-- If `H` and `H₁` share no irreducible factor in `Biv = (ℂ[X])[X]`, then their images in
`(FractionRing ℂ[X])[X]` are coprime. -/
lemma isCoprime_map_fractionRing {H H₁ : Biv} (hH : H ≠ 0)
    (hno : ∀ G : Biv, Irreducible G → G ∣ H → ¬ (G ∣ H₁)) :
    IsCoprime (H.map (algebraMap ℂ[X] (FractionRing ℂ[X])))
      (H₁.map (algebraMap ℂ[X] (FractionRing ℂ[X]))) := by
  classical
  let K := FractionRing ℂ[X]
  let : EuclideanDomain K[X] := Polynomial.instEuclideanDomain
  let : IsPrincipalIdealRing K[X] := EuclideanDomain.instIsPrincipalIdealRing
  let ι : ℂ[X] →+* K := algebraMap ℂ[X] K
  have hι : Function.Injective ι := IsFractionRing.injective ℂ[X] K
  have hHK_ne : H.map ι ≠ 0 := by
    intro h0
    exact hH (Polynomial.map_injective ι hι (by rw [h0, Polynomial.map_zero]))
  refine isCoprime_of_irreducible_dvd (fun h => hHK_ne h.1) fun p hp hpH hpH1 => ?_
  -- Lift `p` via `integerNormalization` and take `primPart`
  set pInt : Biv := IsLocalization.integerNormalization (nonZeroDivisors ℂ[X]) p
  obtain ⟨b, hb_mem, hb_spec⟩ :=
    IsLocalization.integerNormalization_spec (nonZeroDivisors ℂ[X]) p
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb_mem
  have hpInt_ne : pInt ≠ 0 := by
    intro h0
    change pInt.map ι = b • p at hb_spec
    rw [h0, Polynomial.map_zero] at hb_spec
    have hιb : ι b ≠ 0 := fun h => hb0 (hι (by simpa using h))
    rw [Algebra.smul_def, Polynomial.algebraMap_apply] at hb_spec
    have hp0 : p = 0 := by
      have : C (ι b) * p = 0 := hb_spec.symm
      exact (mul_eq_zero.mp this).resolve_left (Polynomial.C_ne_zero.mpr hιb)
    exact hp.ne_zero hp0
  let q : Biv := pInt.primPart
  have hq_prim : q.IsPrimitive := Polynomial.isPrimitive_primPart pInt
  have hcont_ne : pInt.content ≠ 0 := Polynomial.content_eq_zero_iff.not.mpr hpInt_ne
  have hEq : C (ι b) * p = C (ι pInt.content) * q.map ι := by
    have hfac : pInt = C pInt.content * q := pInt.eq_C_content_mul_primPart
    have hmap : pInt.map ι = C (ι pInt.content) * q.map ι := by
      conv_lhs => rw [hfac]
      rw [Polynomial.map_mul, Polynomial.map_C]
    change pInt.map ι = b • p at hb_spec
    rw [← hmap, hb_spec, Algebra.smul_def, Polynomial.algebraMap_apply]
  have hιb_unit : IsUnit (C (ι b) : K[X]) :=
    Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr (fun h => hb0 (hι (by simpa using h))))
  have hιc_unit : IsUnit (C (ι pInt.content) : K[X]) :=
    Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr (fun h => hcont_ne (hι (by simpa using h))))
  have hassoc : Associated p (q.map ι) := by
    have h1 : Associated p (C (ι b) * p) := (associated_unit_mul_left p _ hιb_unit).symm
    have h2 : Associated (C (ι pInt.content) * q.map ι) (q.map ι) :=
      associated_unit_mul_left (q.map ι) _ hιc_unit
    exact h1.trans (hEq ▸ h2)
  have hq_irr_K : Irreducible (q.map ι) := hassoc.irreducible hp
  have hq_irr : Irreducible q :=
    (hq_prim.irreducible_iff_irreducible_map_fraction_map (K := K)).mpr hq_irr_K
  have hqH : q ∣ H :=
    hq_prim.dvd_of_fraction_map_dvd_fraction_map (hassoc.symm.dvd.trans hpH)
  have hqH1 : q ∣ H₁ :=
    hq_prim.dvd_of_fraction_map_dvd_fraction_map (hassoc.symm.dvd.trans hpH1)
  exact hno q hq_irr hqH hqH1

/-- Degree bound for the resultant of two bivariate polynomials in `Biv`. -/
lemma natDegree_resultant_le (H H₁ : Biv) (d : ℕ) (hH : zDeg H ≤ d) (hH₁ : zDeg H₁ ≤ d) :
    (H.resultant H₁).natDegree ≤ (H.natDegree + H₁.natDegree) * d := by
  unfold Polynomial.resultant
  rw [Matrix.det_apply]
  refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun σ _ => ?_
  -- `Equiv.Perm.sign σ : ℤˣ` acts as `± 1`, preserving `natDegree`
  have hsmul : (Equiv.Perm.sign σ •
      ∏ i : Fin (H.natDegree + H₁.natDegree),
        Polynomial.sylvester H H₁ H.natDegree H₁.natDegree (σ i) i).natDegree ≤
      (∏ i : Fin (H.natDegree + H₁.natDegree),
        Polynomial.sylvester H H₁ H.natDegree H₁.natDegree (σ i) i).natDegree := by
    rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h1 | h1
    · rw [h1, one_smul]
    · rw [h1, Units.neg_smul, one_smul, Polynomial.natDegree_neg]
  refine hsmul.trans ?_
  refine (Polynomial.natDegree_prod_le _ _).trans ?_
  calc ∑ i : Fin (H.natDegree + H₁.natDegree),
        (Polynomial.sylvester H H₁ H.natDegree H₁.natDegree (σ i) i).natDegree
      ≤ ∑ _i : Fin (H.natDegree + H₁.natDegree), d := by
        refine Finset.sum_le_sum fun i _ => ?_
        unfold Polynomial.sylvester
        rw [Matrix.of_apply]
        induction i using Fin.addCases with
        | left j₁ =>
          rw [Fin.addCases_left]
          split_ifs
          · exact (coeff_natDegree_le_zDeg H₁ _).trans hH₁
          · simp
        | right j₁ =>
          rw [Fin.addCases_right]
          split_ifs
          · exact (coeff_natDegree_le_zDeg H _).trans hH
          · simp
    _ = (H.natDegree + H₁.natDegree) * d := by simp

/-- In `ℂ[X]`, if every root multiplicity of `h` is at most that of `q` (with `q ≠ 0`), then `h ∣ q`. -/
lemma dvd_of_forall_rootMultiplicity_le :
    ∀ (d : ℕ) (h q : ℂ[X]), h.natDegree ≤ d → h ≠ 0 → q ≠ 0 →
      (∀ ξ : ℂ, h.rootMultiplicity ξ ≤ q.rootMultiplicity ξ) → h ∣ q := by
  intro d
  induction d with
  | zero =>
    intro h q hd hh _ _
    have hdeg0 : h.natDegree = 0 := Nat.eq_zero_of_le_zero hd
    have hC : h = C (h.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hdeg0
    have hc0 : h.coeff 0 ≠ 0 := by intro hc; rw [hc, map_zero] at hC; exact hh hC
    rw [hC]
    exact (Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hc0)).dvd
  | succ d ih =>
    intro h q hd hh hq hmult
    by_cases hdeg0 : h.natDegree = 0
    · exact ih h q (by omega) hh hq hmult
    · have hdeg_ne : h.degree ≠ 0 := by
        rw [Polynomial.degree_eq_natDegree hh]
        exact_mod_cast hdeg0
      obtain ⟨ξ, hξ⟩ := IsAlgClosed.exists_root h hdeg_ne
      have hξh : X - C ξ ∣ h := Polynomial.dvd_iff_isRoot.mpr hξ
      have h1_le : 1 ≤ q.rootMultiplicity ξ :=
        ((Polynomial.rootMultiplicity_pos hh).mpr hξ).trans_le (hmult ξ)
      have hξq : X - C ξ ∣ q :=
        Polynomial.dvd_iff_isRoot.mpr ((Polynomial.rootMultiplicity_pos hq).mp (by omega))
      obtain ⟨h', hh'⟩ := hξh
      obtain ⟨q', hq'⟩ := hξq
      have hh'_ne : h' ≠ 0 := right_ne_zero_of_mul (hh' ▸ hh)
      have hq'_ne : q' ≠ 0 := right_ne_zero_of_mul (hq' ▸ hq)
      have hdeg_lt : h'.natDegree ≤ d := by
        have hmul_deg := Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero ξ) hh'_ne
        rw [← hh', Polynomial.natDegree_X_sub_C] at hmul_deg
        omega
      have hmult' : ∀ ζ : ℂ, h'.rootMultiplicity ζ ≤ q'.rootMultiplicity ζ := by
        intro ζ
        have hm := hmult ζ
        rw [hh', hq',
          Polynomial.rootMultiplicity_mul (hh' ▸ hh),
          Polynomial.rootMultiplicity_mul (hq' ▸ hq)] at hm
        omega
      obtain ⟨u, hu⟩ := ih h' q' hdeg_lt hh'_ne hq'_ne hmult'
      exact ⟨u, by rw [hq', hu, hh']; ring⟩

/-- If `zDeg H < m`, then `m * H.natDegree ≤ (H.eval (X ^ m)).natDegree`. -/
lemma mul_natDegree_le_eval_X_pow {m : ℕ} {H : Biv} (hH : H ≠ 0) (hz : zDeg H < m) :
    m * H.natDegree ≤ (H.eval (X ^ m)).natDegree := by
  let d := H.natDegree
  let p := H.coeff d
  have hp : p ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hH
  let e := p.natDegree
  have he : p.coeff e ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hp
  have hcoeff : (H.eval (X ^ m)).coeff (m * d + e) = p.coeff e := by
    rw [Polynomial.eval_eq_sum_range, Polynomial.finsetSum_coeff]
    rw [Finset.sum_eq_single d]
    · rw [← pow_mul, mul_comm, add_comm (m * d) e, Polynomial.coeff_X_pow_mul]
    · intro i hi hid
      have hilt : i < d := by
        have := Finset.mem_range.mp hi; omega
      rw [← pow_mul, mul_comm]
      have hle : m * i ≤ m * d + e := by
        have : m * i ≤ m * d := Nat.mul_le_mul_left m (le_of_lt hilt)
        omega
      rw [Polynomial.coeff_X_pow_mul']
      simp only [hle, ↓reduceIte]
      refine Polynomial.coeff_eq_zero_of_natDegree_lt ?_
      have hzi : (H.coeff i).natDegree ≤ zDeg H := coeff_natDegree_le_zDeg H i
      have hgap : m ≤ m * d + e - m * i := by
        have : m * i + m ≤ m * d := by
          calc m * i + m = m * (i + 1) := by ring
            _ ≤ m * d := Nat.mul_le_mul_left m (Nat.succ_le_of_lt hilt)
        omega
      omega
    · intro hdnot; exact (hdnot (Finset.mem_range.mpr (Nat.lt_succ_self d))).elim
  have hne : (H.eval (X ^ m)).coeff (m * d + e) ≠ 0 := hcoeff ▸ he
  exact (Nat.le_add_right _ e).trans (Polynomial.le_natDegree_of_ne_zero hne)

/-- If `h = H.eval (X ^ m)` has even multiplicity at every nonzero `ξ : ℂ`, then
`h ∣ (X * h.derivative) ^ 2`. -/
lemma dvd_X_mul_derivative_sq {h : ℂ[X]} (hh : h ≠ 0)
    (heven : ∀ ξ : ℂ, ξ ≠ 0 → Even (h.rootMultiplicity ξ)) :
    h ∣ (X * h.derivative) ^ 2 := by
  by_cases hder0 : h.derivative = 0
  · have hdeg0 : h.natDegree = 0 := Polynomial.derivative_eq_zero.mp hder0
    have hC : h = C (h.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hdeg0
    have hc0 : h.coeff 0 ≠ 0 := by intro hc; rw [hc, map_zero] at hC; exact hh hC
    rw [hC]
    exact (Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hc0)).dvd
  · have hq0 : (X * h.derivative) ^ 2 ≠ 0 :=
      pow_ne_zero 2 (mul_ne_zero Polynomial.X_ne_zero hder0)
    refine dvd_of_forall_rootMultiplicity_le h.natDegree h _ le_rfl hh hq0 fun ξ => ?_
    have hXh_ne : X * h.derivative ≠ 0 := mul_ne_zero Polynomial.X_ne_zero hder0
    rw [sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hXh_ne hXh_ne), ← two_mul,
      Polynomial.rootMultiplicity_mul hXh_ne]
    by_cases hξ : ξ = 0
    · subst hξ
      have hX1 : (X : ℂ[X]).rootMultiplicity 0 = 1 := by
        rw [show (X : ℂ[X]) = X - C 0 by simp]
        exact Polynomial.rootMultiplicity_X_sub_C_self
      rw [hX1]
      cases hm : h.rootMultiplicity 0 with
      | zero => omega
      | succ k =>
        have hdvd : (X - C 0) ^ (k + 1) ∣ h := by
          rw [← hm]; exact Polynomial.pow_rootMultiplicity_dvd h 0
        have hdvd' : (X - C 0) ^ k ∣ h.derivative := pow_dvd_derivative_of_pow_succ_dvd hdvd
        have hkle : k ≤ h.derivative.rootMultiplicity 0 :=
          (Polynomial.le_rootMultiplicity_iff hder0).mpr hdvd'
        omega
    · cases hm : h.rootMultiplicity ξ with
      | zero => omega
      | succ k =>
        obtain ⟨r, hr⟩ := heven ξ hξ
        rw [hm] at hr
        have hk1 : 1 ≤ k := by omega
        have hdvd : (X - C ξ) ^ (k + 1) ∣ h := by
          rw [← hm]; exact Polynomial.pow_rootMultiplicity_dvd h ξ
        have hdvd' : (X - C ξ) ^ k ∣ h.derivative := pow_dvd_derivative_of_pow_succ_dvd hdvd
        have hkle : k ≤ h.derivative.rootMultiplicity ξ :=
          (Polynomial.le_rootMultiplicity_iff hder0).mpr hdvd'
        omega

/-- **Main Bivariate Theorem (Schinzel 1987, Lemma 3 specialized to `l = 2`):**
If `F : (ℂ[X])[X]` is nonzero, not divisible by `y` or `z`, has `4 * zDeg F < m`, has distinct
`(m, 1)`-weights on all nonzero terms, and `F(X ^ m, X) = X ^ s * g ^ 2`, then
`F = C (C c) * F₀ ^ 2` for some nonzero `c : ℂ` and `F₀ : (ℂ[X])[X]`. -/
theorem bivariate_eq_C_mul_sq {m s : ℕ} {F : Biv} {g : ℂ[X]}
    (hF : F ≠ 0) (hXy : ¬ (X ∣ F)) (hXz : ¬ (C X ∣ F))
    (hdeg : 4 * zDeg F < m)
    (hwt : HasDistinctWeights m F)
    (heval : F.eval (X ^ m) = X ^ s * g ^ 2) :
    ∃ (c : ℂ) (F₀ : Biv), c ≠ 0 ∧ F = C (C c) * F₀ ^ 2 := by
  have hm_pos : 0 < m := by omega
  obtain ⟨F₀, H, hFF, hHsq⟩ := exists_sq_mul_squarefree F hF
  have hF0_ne : F₀ ≠ 0 := by
    intro h0; subst h0; simp at hFF; exact hF hFF
  have hH_ne : H ≠ 0 := right_ne_zero_of_mul (hFF ▸ hF)
  have hHF : H ∣ F := ⟨F₀ ^ 2, by rw [hFF, mul_comm]⟩
  have hzH : zDeg H ≤ zDeg F := zDeg_le_of_dvd hF hHF
  have hzH_lt_m : zDeg H < m := by omega
  have hFeval_ne : F.eval (X ^ m) ≠ 0 := by
    have hzF_lt_m : zDeg F < m := by omega
    intro h0
    have hle := mul_natDegree_le_eval_X_pow hF hzF_lt_m
    -- Even if `F.natDegree = 0`, `F.eval (X ^ m) = F.coeff 0 ≠ 0`
    by_cases hd0 : F.natDegree = 0
    · have hFC : F = C (F.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hd0
      have hFc : F.coeff 0 ≠ 0 := by intro hc; rw [hc, map_zero] at hFC; exact hF hFC
      rw [hFC, Polynomial.eval_C] at h0
      exact hFc h0
    · rw [h0, natDegree_zero] at hle
      have : 0 < m * F.natDegree := Nat.mul_pos hm_pos (Nat.pos_of_ne_zero hd0)
      omega
  have hg_ne : g ≠ 0 := by
    intro h0; subst h0; simp at heval; exact hFeval_ne heval
  have heval_fac : (F₀.eval (X ^ m)) ^ 2 * H.eval (X ^ m) = X ^ s * g ^ 2 := by
    rw [← heval, hFF, Polynomial.eval_mul, Polynomial.eval_pow]
  have hLne : (F₀.eval (X ^ m)) ^ 2 * H.eval (X ^ m) ≠ 0 := by
    rw [heval_fac, ← heval]; exact hFeval_ne
  have hh_ne : H.eval (X ^ m) ≠ 0 := right_ne_zero_of_mul hLne
  have hf0eval_ne : F₀.eval (X ^ m) ≠ 0 := by
    intro h0; rw [h0, zero_pow (by norm_num), zero_mul] at heval_fac
    exact hFeval_ne (heval.trans heval_fac.symm)
  -- Every nonzero root of `h := H.eval (X ^ m)` has even multiplicity
  have hh_even : ∀ ξ : ℂ, ξ ≠ 0 → Even ((H.eval (X ^ m)).rootMultiplicity ξ) := by
    intro ξ hξ
    have hL : ((F₀.eval (X ^ m)) ^ 2 * H.eval (X ^ m)).rootMultiplicity ξ =
        2 * (F₀.eval (X ^ m)).rootMultiplicity ξ + (H.eval (X ^ m)).rootMultiplicity ξ := by
      rw [Polynomial.rootMultiplicity_mul (mul_ne_zero (pow_ne_zero 2 hf0eval_ne) hh_ne),
        sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hf0eval_ne hf0eval_ne), two_mul]
    have hXs_ne : (X : ℂ[X]) ^ s ≠ 0 := pow_ne_zero s Polynomial.X_ne_zero
    have hR : (X ^ s * g ^ 2).rootMultiplicity ξ = 2 * g.rootMultiplicity ξ := by
      rw [Polynomial.rootMultiplicity_mul (mul_ne_zero hXs_ne (pow_ne_zero 2 hg_ne)),
        sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hg_ne hg_ne), two_mul]
      have hXs0 : ((X : ℂ[X]) ^ s).rootMultiplicity ξ = 0 := by
        apply Polynomial.rootMultiplicity_eq_zero
        simp [Polynomial.IsRoot, hξ]
      rw [hXs0, zero_add]
    have heq : 2 * (F₀.eval (X ^ m)).rootMultiplicity ξ + (H.eval (X ^ m)).rootMultiplicity ξ =
        2 * g.rootMultiplicity ξ := by
      rw [← hL, heval_fac, hR]
    refine ⟨g.rootMultiplicity ξ - (F₀.eval (X ^ m)).rootMultiplicity ξ, ?_⟩
    omega
  -- Show `H.natDegree = 0` by contradiction using the resultant of `H` and `eulerOp m H`
  have hH_deg0 : H.natDegree = 0 := by
    by_contra hH_deg_ne
    have hH_pos : 0 < H.natDegree := Nat.pos_of_ne_zero hH_deg_ne
    let H₁ := eulerOp m H
    have hH₁_deg : H₁.natDegree = H.natDegree := natDegree_eulerOp_eq hm_pos hH_pos
    have hzH₁ : zDeg H₁ ≤ zDeg H := zDeg_eulerOp_le m H
    -- `H` and `H₁` share no irreducible factor in `Biv`
    have hno : ∀ G : Biv, Irreducible G → G ∣ H → ¬ (G ∣ H₁) := fun G hGirr hGH hGH1 =>
      not_dvd_eulerOp_of_irreducible hm_pos hF hXy hXz hwt hHF hHsq hGirr hGH hGH1
    -- Therefore their resultant `R := H.resultant H₁` in `ℂ[X]` is nonzero
    let R : ℂ[X] := H.resultant H₁
    have hR_ne : R ≠ 0 := by
      let K := FractionRing ℂ[X]
      let ι : ℂ[X] →+* K := algebraMap ℂ[X] K
      have hι : Function.Injective ι := IsFractionRing.injective ℂ[X] K
      have hcop := isCoprime_map_fractionRing hH_ne hno
      have hresK_ne : (H.map ι).resultant (H₁.map ι) ≠ 0 := by
        rw [ne_eq, Polynomial.resultant_eq_zero_iff]
        intro ⟨_, hncop⟩
        exact hncop hcop
      have hdegH_map : (H.map ι).natDegree = H.natDegree :=
        Polynomial.natDegree_map_eq_of_injective hι H
      have hdegH1_map : (H₁.map ι).natDegree = H₁.natDegree :=
        Polynomial.natDegree_map_eq_of_injective hι H₁
      have hmap : ι R = (H.map ι).resultant (H₁.map ι) := by
        dsimp only [R]
        rw [← Polynomial.resultant_map_map (φ := ι), hdegH_map, hdegH1_map]
      intro hR0
      rw [hR0, map_zero] at hmap
      exact hresK_ne hmap.symm
    -- Degree bound on `R`
    have hR_deg : R.natDegree ≤ 2 * H.natDegree * zDeg H := by
      calc R.natDegree
          ≤ (H.natDegree + H₁.natDegree) * zDeg H :=
            natDegree_resultant_le H H₁ (zDeg H) le_rfl hzH₁
        _ = 2 * H.natDegree * zDeg H := by rw [hH₁_deg]; ring
    -- Bézout identity `H * A + H₁ * B = C R`
    obtain ⟨A, B, _, _, hbez⟩ :=
      Polynomial.exists_mul_add_mul_eq_C_resultant H H₁ le_rfl le_rfl (Or.inl hH_deg_ne)
    -- Evaluate at `y = X ^ m`
    have hbez_eval : H.eval (X ^ m) * A.eval (X ^ m) +
        (X * (H.eval (X ^ m)).derivative) * B.eval (X ^ m) = R := by
      have := congr_arg (Polynomial.eval (X ^ m)) hbez
      simpa [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
        H₁, eval_eulerOp_X_pow] using this
    -- Since `h ∣ (X * h') ^ 2`, squaring gives `h ∣ R ^ 2`
    have hdvd_der : H.eval (X ^ m) ∣ (X * (H.eval (X ^ m)).derivative) ^ 2 :=
      dvd_X_mul_derivative_sq hh_ne hh_even
    have hdvd_R2 : H.eval (X ^ m) ∣ R ^ 2 := by
      rw [← hbez_eval]
      have hsq_exp :
          (H.eval (X ^ m) * A.eval (X ^ m) +
            (X * (H.eval (X ^ m)).derivative) * B.eval (X ^ m)) ^ 2 =
          H.eval (X ^ m) * (H.eval (X ^ m) * (A.eval (X ^ m)) ^ 2 +
            2 * A.eval (X ^ m) * (X * (H.eval (X ^ m)).derivative) * B.eval (X ^ m)) +
          (X * (H.eval (X ^ m)).derivative) ^ 2 * (B.eval (X ^ m)) ^ 2 := by ring
      rw [hsq_exp]
      exact dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_left hdvd_der _)
    -- Compare degrees: `m * H.natDegree ≤ h.natDegree ≤ 2 * R.natDegree ≤ 4 * H.natDegree * zDeg H`
    have hlo : m * H.natDegree ≤ (H.eval (X ^ m)).natDegree :=
      mul_natDegree_le_eval_X_pow hH_ne hzH_lt_m
    have hhi : (H.eval (X ^ m)).natDegree ≤ (R ^ 2).natDegree :=
      Polynomial.natDegree_le_of_dvd hdvd_R2 (pow_ne_zero 2 hR_ne)
    have hR2_deg : (R ^ 2).natDegree = 2 * R.natDegree := by
      rw [sq, Polynomial.natDegree_mul hR_ne hR_ne, two_mul]
    have hcontra : m * H.natDegree ≤ 4 * zDeg F * H.natDegree := by
      calc m * H.natDegree
          ≤ (H.eval (X ^ m)).natDegree := hlo
        _ ≤ 2 * R.natDegree := hR2_deg ▸ hhi
        _ ≤ 2 * (2 * H.natDegree * zDeg H) := Nat.mul_le_mul_left 2 hR_deg
        _ ≤ 2 * (2 * H.natDegree * zDeg F) := by nlinarith
        _ = 4 * zDeg F * H.natDegree := by ring
    nlinarith
  -- Now `H.natDegree = 0`, so `H = C h` for a squarefree `h : ℂ[X]` with `¬ (X ∣ h)`
  let h : ℂ[X] := H.coeff 0
  have hHC : H = C h := Polynomial.eq_C_of_natDegree_eq_zero hH_deg0
  have hh0 : h ≠ 0 := by intro hc; rw [hc, map_zero] at hHC; exact hH_ne hHC
  have hh_sq : Squarefree h := by
    intro u hu
    have hCu : C u * C u ∣ H := by
      rw [hHC, ← map_mul]
      exact map_dvd C hu
    have hunit : IsUnit (C u : Biv) := hHsq (C u) hCu
    exact Polynomial.isUnit_C.mp hunit
  have hnot_Xh : ¬ (X ∣ h) := by
    intro hXh
    apply hXz
    have : C X ∣ H := by rw [hHC]; exact map_dvd C hXh
    exact dvd_trans this hHF
  -- `h` has no roots in `ℂ`: `0` is not a root since `¬ (X ∣ h)`, and any `ξ ≠ 0` has
  -- root multiplicity both even and `≤ 1`, hence `0`.
  have hh_deg0 : h.natDegree = 0 := by
    by_contra hdeg_ne
    have hdeg_ne' : h.degree ≠ 0 := by
      rw [Polynomial.degree_eq_natDegree hh0]
      exact_mod_cast hdeg_ne
    obtain ⟨ξ, hξ⟩ := IsAlgClosed.exists_root h hdeg_ne'
    by_cases hξ0 : ξ = 0
    · subst hξ0
      exact hnot_Xh (by simpa using Polynomial.dvd_iff_isRoot.mpr hξ)
    · have hev : Even (h.rootMultiplicity ξ) := by
        have := hh_even ξ hξ0
        rwa [hHC, Polynomial.eval_C] at this
      have hpos : 0 < h.rootMultiplicity ξ := (Polynomial.rootMultiplicity_pos hh0).mpr hξ
      have hle1 : h.rootMultiplicity ξ ≤ 1 := by
        by_contra hgt
        have h2 : 2 ≤ h.rootMultiplicity ξ := by omega
        have hdvd2 : (X - C ξ) * (X - C ξ) ∣ h := by
          rw [← sq]
          exact dvd_trans (pow_dvd_pow _ h2) (Polynomial.pow_rootMultiplicity_dvd h ξ)
        have hu : IsUnit (X - C ξ) := hh_sq (X - C ξ) hdvd2
        have hd0 : (X - C ξ).natDegree = 0 := Polynomial.natDegree_eq_zero_of_isUnit hu
        rw [Polynomial.natDegree_X_sub_C] at hd0
        omega
      obtain ⟨r, hr⟩ := hev
      omega
  let c : ℂ := h.coeff 0
  have hhC : h = C c := Polynomial.eq_C_of_natDegree_eq_zero hh_deg0
  have hc0 : c ≠ 0 := by intro hc; rw [hc, map_zero] at hhC; exact hh0 hhC
  refine ⟨c, F₀, hc0, ?_⟩
  rw [hFF, hHC, hhC, mul_comm]

end Erdos485
