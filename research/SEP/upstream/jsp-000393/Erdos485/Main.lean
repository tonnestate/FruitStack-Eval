module

public import Erdos485.Defs
public import Erdos485.BasicLemmas
public import Erdos485.Bivariate

/-!
# Proof of Erdős Problem #485 (Schinzel 1987)

This module proves `Erdos485.erdos_485`:
if `f k = sInf {m | ∃ P : ℚ[X], P.support.card = k ∧ (P ^ 2).support.card = m}`,
then `f k → ∞` as `k → ∞`.

We establish an explicit upper bound `schinzelBound` on the number of nonzero terms of any
`g : ℂ[X]` in terms of `(g ^ 2).support.card`, by strong induction on `t = (g ^ 2).support.card`:
* Base cases `t ≤ 3`: handled by `sq_support_card_ge_three` and `card_support_eq_two_of_sq_eq_three`.
* Inductive step `t ≥ 4`: after normalizing `g` to `f₀` (`f₀(0) ≠ 0`, `gcd((f₀ ^ 2).support) = 1`),
  apply Dirichlet simultaneous approximation (`dirichlet_approx` with `Q = 8`) to the exponents of
  `f₀ ^ 2`, lift to a bivariate polynomial `F : (ℂ[X])[X]`, deduce `F = C (C c) * F₀ ^ 2` via
  `bivariate_eq_C_mul_sq`, and specialize `F₀` along one of two complementary projections so that
  the specialized polynomial `G : ℂ[X]` satisfies `G.support.card ^ 2 ≥ f₀.support.card` and
  `(G ^ 2).support.card ≤ t - 1`.
-/

public section

namespace Erdos485

open Filter Polynomial

/-- Recursive upper bound on `g.support.card` in terms of `t = (g ^ 2).support.card`
(for `g : ℂ[X]` with `2 ≤ g.support.card`). -/
def schinzelBound : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | t + 1 => max (1 + 8 ^ (t - 1)) (schinzelBound t ^ 2)

lemma schinzelBound_ge_one (t : ℕ) : 1 ≤ schinzelBound t := by
  match t with
  | 0 | 1 | 2 => decide
  | 3 => decide
  | t + 4 =>
    simp only [schinzelBound]
    exact le_trans (Nat.le_add_right 1 _) (le_max_left _ _)

lemma schinzelBound_mono : Monotone schinzelBound := by
  refine monotone_nat_of_le_succ fun t => ?_
  match t with
  | 0 | 1 | 2 => decide
  | 3 =>
    change 2 ≤ max (1 + 8 ^ (3 - 1)) (2 ^ 2)
    omega
  | t + 4 =>
    have h1 : 1 ≤ schinzelBound (t + 4) := schinzelBound_ge_one (t + 4)
    have hsq : schinzelBound (t + 4) ≤ schinzelBound (t + 4) ^ 2 := by
      rw [sq]; exact Nat.le_mul_of_pos_right _ h1
    change schinzelBound (t + 4) ≤ max (1 + 8 ^ (t + 4 - 1)) (schinzelBound (t + 4) ^ 2)
    exact hsq.trans (le_max_right _ _)

/-- The finite set of `(α, β)` pairs with nonzero coefficient in `F : Biv`. -/
noncomputable def bivSupport (F : Biv) : Finset (ℕ × ℕ) :=
  F.support.biUnion fun α => (F.coeff α).support.image (α, ·)

lemma mem_bivSupport {F : Biv} {p : ℕ × ℕ} :
    p ∈ bivSupport F ↔ (F.coeff p.1).coeff p.2 ≠ 0 := by
  rcases p with ⟨α, β⟩
  simp only [bivSupport, Finset.mem_biUnion, Polynomial.mem_support_iff, Finset.mem_image,
    Prod.mk.injEq]
  constructor
  · rintro ⟨a, _, b, hb, rfl, rfl⟩; exact hb
  · intro h
    refine ⟨α, ?_, β, h, rfl, rfl⟩
    intro h0; rw [h0, coeff_zero] at h; exact h rfl

/-- Given finitely many nonzero polynomials in `ℂ[X]`, there exists a nonzero `ζ : ℂ` that is not
a root of any of them. -/
lemma exists_ne_zero_eval_ne_zero (S : Finset ℂ[X]) (hS : ∀ p ∈ S, p ≠ 0) :
    ∃ ζ : ℂ, ζ ≠ 0 ∧ ∀ p ∈ S, p.eval ζ ≠ 0 := by
  classical
  let Q : ℂ[X] := X * ∏ p ∈ S, p
  have hQ : Q ≠ 0 := mul_ne_zero Polynomial.X_ne_zero (Finset.prod_ne_zero_iff.mpr hS)
  obtain ⟨ζ, _, hζ⟩ := Set.Infinite.exists_notMem_finset (Set.infinite_univ (α := ℂ)) Q.roots.toFinset
  have hQζ : Q.eval ζ ≠ 0 := by
    intro h0
    apply hζ
    rw [Multiset.mem_toFinset, Polynomial.mem_roots hQ]
    exact h0
  refine ⟨ζ, ?_, ?_⟩
  · intro h0; subst h0
    apply hQζ
    simp [Q]
  · intro p hp hp0
    apply hQζ
    simp only [Q, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_prod]
    rw [Finset.prod_eq_zero hp hp0, mul_zero]

/-- Monomial reversal on `ℂ[X]` up to degree `M`, weighted by `ζ` and exponent step `v`:
maps `p` to `∑ β ≤ M, (p.coeff β * ζ ^ β) * X ^ ((M - β) * v)`. -/
noncomputable def revInner (M v : ℕ) (ζ : ℂ) (p : ℂ[X]) : ℂ[X] :=
  ∑ β ∈ Finset.range (M + 1), C (p.coeff β * ζ ^ β) * X ^ ((M - β) * v)

lemma revInner_zero (M v : ℕ) (ζ : ℂ) : revInner M v ζ 0 = 0 := by
  simp [revInner]

lemma revInner_add (M v : ℕ) (ζ : ℂ) (p q : ℂ[X]) :
    revInner M v ζ (p + q) = revInner M v ζ p + revInner M v ζ q := by
  simp only [revInner, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun β _ => ?_
  rw [Polynomial.coeff_add, add_mul, map_add, add_mul]

lemma revInner_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ[X]) (M v : ℕ) (ζ : ℂ) :
    revInner M v ζ (∑ i ∈ s, f i) = ∑ i ∈ s, revInner M v ζ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [revInner_zero]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, revInner_add, ih]

lemma revInner_monomial {M v β : ℕ} (hβ : β ≤ M) (ζ a : ℂ) :
    revInner M v ζ (monomial β a) = C (a * ζ ^ β) * X ^ ((M - β) * v) := by
  unfold revInner
  rw [Finset.sum_eq_single β]
  · simp
  · intro b _ hb
    rw [Polynomial.coeff_monomial, ite_eq_right_iff.mpr (fun h => (hb h.symm).elim)]
    simp
  · intro hnot; exact (hnot (Finset.mem_range.mpr (Nat.lt_succ_of_le hβ))).elim

lemma revInner_mul {M₁ M₂ v : ℕ} (ζ : ℂ) {p q : ℂ[X]}
    (hp : p.natDegree ≤ M₁) (hq : q.natDegree ≤ M₂) :
    revInner (M₁ + M₂) v ζ (p * q) = revInner M₁ v ζ p * revInner M₂ v ζ q := by
  have hp_eq : p = ∑ β₁ ∈ Finset.range (M₁ + 1), monomial β₁ (p.coeff β₁) :=
    Polynomial.as_sum_range' p (M₁ + 1) (Nat.lt_succ_of_le hp)
  have hq_eq : q = ∑ β₂ ∈ Finset.range (M₂ + 1), monomial β₂ (q.coeff β₂) :=
    Polynomial.as_sum_range' q (M₂ + 1) (Nat.lt_succ_of_le hq)
  conv_lhs => rw [hp_eq, hq_eq, Finset.sum_mul_sum]
  rw [revInner_sum]
  conv_rhs => rw [hp_eq, hq_eq, revInner_sum, revInner_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun β₁ hβ₁ => ?_
  rw [revInner_sum]
  refine Finset.sum_congr rfl fun β₂ hβ₂ => ?_
  have h1 : β₁ ≤ M₁ := Nat.lt_succ_iff.mp (Finset.mem_range.mp hβ₁)
  have h2 : β₂ ≤ M₂ := Nat.lt_succ_iff.mp (Finset.mem_range.mp hβ₂)
  rw [Polynomial.monomial_mul_monomial, revInner_monomial (Nat.add_le_add h1 h2),
    revInner_monomial h1, revInner_monomial h2]
  have hexp : (M₁ + M₂ - (β₁ + β₂)) * v = (M₁ - β₁) * v + (M₂ - β₂) * v := by
    have : M₁ + M₂ - (β₁ + β₂) = (M₁ - β₁) + (M₂ - β₂) := by omega
    rw [this, add_mul]
  rw [hexp, pow_add, pow_add]
  have hC : C (p.coeff β₁ * q.coeff β₂ * (ζ ^ β₁ * ζ ^ β₂)) =
      C (p.coeff β₁ * ζ ^ β₁) * C (q.coeff β₂ * ζ ^ β₂) := by
    rw [← map_mul]; congr 1; ring
  rw [hC]; ring

/-- Positive-exponent shifted specialization of `P : Biv` (with `zDeg P ≤ M`):
corresponds formally to `X ^ (M * v) * P(X ^ u, ζ * X ^ (-v))`. -/
noncomputable def specPos (M u v : ℕ) (ζ : ℂ) (P : Biv) : ℂ[X] :=
  ∑ α ∈ P.support, revInner M v ζ (P.coeff α) * X ^ (α * u)

lemma specPos_eq_sum_range {M u v N : ℕ} (ζ : ℂ) {P : Biv} (hN : P.natDegree < N) :
    specPos M u v ζ P = ∑ α ∈ Finset.range N, revInner M v ζ (P.coeff α) * X ^ (α * u) := by
  unfold specPos
  refine Finset.sum_subset ?_ ?_
  · intro α hα
    exact Finset.mem_range.mpr ((Polynomial.le_natDegree_of_mem_supp α hα).trans_lt hN)
  · intro α _ hnot
    rw [Polynomial.notMem_support_iff.mp hnot, revInner_zero, zero_mul]

lemma specPos_zero (M u v : ℕ) (ζ : ℂ) : specPos M u v ζ 0 = 0 := by
  simp [specPos]

lemma specPos_add (M u v : ℕ) (ζ : ℂ) (A B : Biv) :
    specPos M u v ζ (A + B) = specPos M u v ζ A + specPos M u v ζ B := by
  let N := max A.natDegree B.natDegree + 1
  have hA : A.natDegree < N := by omega
  have hB : B.natDegree < N := by omega
  have hAB : (A + B).natDegree < N :=
    (Polynomial.natDegree_add_le A B).trans_lt (by omega)
  rw [specPos_eq_sum_range ζ hAB, specPos_eq_sum_range ζ hA, specPos_eq_sum_range ζ hB,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun α _ => ?_
  rw [Polynomial.coeff_add, revInner_add, add_mul]

lemma specPos_sum {ι : Type*} (s : Finset ι) (f : ι → Biv) (M u v : ℕ) (ζ : ℂ) :
    specPos M u v ζ (∑ i ∈ s, f i) = ∑ i ∈ s, specPos M u v ζ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [specPos_zero]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, specPos_add, ih]

lemma specPos_monomial {M u v α : ℕ} (ζ : ℂ) (p : ℂ[X]) :
    specPos M u v ζ (monomial α p) = revInner M v ζ p * X ^ (α * u) := by
  by_cases hp : p = 0
  · subst hp; simp [specPos_zero, revInner_zero]
  · unfold specPos
    rw [Polynomial.support_monomial α hp, Finset.sum_singleton, Polynomial.coeff_monomial_same]

lemma specPos_C_mul_X_pow {M u v α β : ℕ} (hβ : β ≤ M) (ζ a : ℂ) :
    specPos M u v ζ (C (C a * X ^ β) * X ^ α) =
      C (a * ζ ^ β) * X ^ (α * u + (M - β) * v) := by
  have h1 : (C (C a * X ^ β) * X ^ α : Biv) = monomial α (monomial β a) := by
    rw [Polynomial.C_mul_X_pow_eq_monomial, Polynomial.C_mul_X_pow_eq_monomial]
  rw [h1, specPos_monomial, revInner_monomial hβ, pow_add]
  ring

lemma specPos_mul {M₁ M₂ u v : ℕ} (ζ : ℂ) {A B : Biv}
    (hA : zDeg A ≤ M₁) (hB : zDeg B ≤ M₂) :
    specPos (M₁ + M₂) u v ζ (A * B) = specPos M₁ u v ζ A * specPos M₂ u v ζ B := by
  have hA_eq : A = ∑ α₁ ∈ A.support, monomial α₁ (A.coeff α₁) := A.as_sum_support
  have hB_eq : B = ∑ α₂ ∈ B.support, monomial α₂ (B.coeff α₂) := B.as_sum_support
  conv_lhs => rw [hA_eq, hB_eq, Finset.sum_mul_sum]
  rw [specPos_sum]
  conv_rhs => rw [hA_eq, hB_eq, specPos_sum, specPos_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun α₁ _ => ?_
  rw [specPos_sum]
  refine Finset.sum_congr rfl fun α₂ _ => ?_
  rw [Polynomial.monomial_mul_monomial, specPos_monomial, specPos_monomial, specPos_monomial]
  rw [revInner_mul ζ ((coeff_natDegree_le_zDeg A α₁).trans hA)
    ((coeff_natDegree_le_zDeg B α₂).trans hB)]
  rw [add_mul, pow_add]
  ring

lemma specPos_C_C (u v : ℕ) (ζ c : ℂ) : specPos 0 u v ζ (C (C c)) = C c := by
  have h := specPos_C_mul_X_pow (M := 0) (u := u) (v := v) (α := 0) (β := 0) le_rfl ζ c
  simpa using h

/-- Negative-`r` specialization ring homomorphism `Φ_neg ζ : Biv →+* ℂ[X]` sending
`y ↦ X ^ u` and `z ↦ C ζ * X ^ v`. -/
noncomputable def specNegHom (u v : ℕ) (ζ : ℂ) : Biv →+* ℂ[X] :=
  Polynomial.eval₂RingHom
    (Polynomial.eval₂RingHom C (C ζ * X ^ v))
    (X ^ u)

lemma specNegHom_C_C (u v : ℕ) (ζ c : ℂ) : specNegHom u v ζ (C (C c)) = C c := by
  simp [specNegHom]

lemma specNegHom_C_mul_X_pow (u v α β : ℕ) (ζ a : ℂ) :
    specNegHom u v ζ (C (C a * X ^ β) * X ^ α) = C (a * ζ ^ β) * X ^ (α * u + β * v) := by
  simp only [specNegHom, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_mul, Polynomial.eval₂_C,
    Polynomial.eval₂_pow, Polynomial.eval₂_X, mul_pow, ← map_pow, ← pow_mul]
  rw [pow_add, map_mul, mul_comm β v, mul_comm α u]
  ring

lemma specNegHom_eq_sum (u v : ℕ) (ζ : ℂ) (P : Biv) :
    specNegHom u v ζ P =
      ∑ w ∈ bivSupport P, C ((P.coeff w.1).coeff w.2 * ζ ^ w.2) * X ^ (w.1 * u + w.2 * v) := by
  have hP : P = ∑ α ∈ P.support, ∑ β ∈ (P.coeff α).support,
      C (C ((P.coeff α).coeff β) * X ^ β) * X ^ α := by
    conv_lhs => rw [P.as_sum_support]
    refine Finset.sum_congr rfl fun α _ => ?_
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
    conv_lhs => rw [(P.coeff α).as_sum_support]
    rw [map_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun β _ => ?_
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
  conv_lhs => rw [hP, map_sum]
  simp only [map_sum, specNegHom_C_mul_X_pow]
  unfold bivSupport
  rw [Finset.sum_biUnion]
  · refine Finset.sum_congr rfl fun α _ => ?_
    rw [Finset.sum_image]
    intro b₁ _ b₂ _ h
    exact (Prod.mk.inj h).2
  · intro α₁ _ α₂ _ hne
    dsimp only [Function.onFun]
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    obtain ⟨b₁, _, rfl⟩ := Finset.mem_image.mp hx1
    obtain ⟨b₂, _, heq⟩ := Finset.mem_image.mp hx2
    exact hne (Prod.mk.inj heq).1.symm

lemma specPos_eq_sum {M u v : ℕ} (ζ : ℂ) {P : Biv} (hP : zDeg P ≤ M) :
    specPos M u v ζ P =
      ∑ w ∈ bivSupport P, C ((P.coeff w.1).coeff w.2 * ζ ^ w.2) * X ^ (w.1 * u + (M - w.2) * v) := by
  have hP_eq : P = ∑ α ∈ P.support, ∑ β ∈ (P.coeff α).support,
      C (C ((P.coeff α).coeff β) * X ^ β) * X ^ α := by
    conv_lhs => rw [P.as_sum_support]
    refine Finset.sum_congr rfl fun α _ => ?_
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
    conv_lhs => rw [(P.coeff α).as_sum_support]
    rw [map_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun β _ => ?_
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
  conv_lhs => rw [hP_eq, specPos_sum]
  have hinner : ∀ α ∈ P.support,
      specPos M u v ζ (∑ β ∈ (P.coeff α).support, C (C ((P.coeff α).coeff β) * X ^ β) * X ^ α) =
      ∑ β ∈ (P.coeff α).support,
        C ((P.coeff α).coeff β * ζ ^ β) * X ^ (α * u + (M - β) * v) := by
    intro α _
    rw [specPos_sum]
    refine Finset.sum_congr rfl fun β hβ => ?_
    have hβM : β ≤ M :=
      (Polynomial.le_natDegree_of_mem_supp β hβ).trans ((coeff_natDegree_le_zDeg P α).trans hP)
    exact specPos_C_mul_X_pow hβM ζ _
  rw [Finset.sum_congr rfl hinner]
  unfold bivSupport
  rw [Finset.sum_biUnion]
  · refine Finset.sum_congr rfl fun α _ => ?_
    rw [Finset.sum_image]
    intro b₁ _ b₂ _ h
    exact (Prod.mk.inj h).2
  · intro α₁ _ α₂ _ hne
    dsimp only [Function.onFun]
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    obtain ⟨b₁, _, rfl⟩ := Finset.mem_image.mp hx1
    obtain ⟨b₂, _, heq⟩ := Finset.mem_image.mp hx2
    exact hne (Prod.mk.inj heq).1.symm

/-- Given `f₀ : ℂ[X]` with `f₀.coeff 0 ≠ 0`, `p > 0`, `c ≠ 0`, and
`C c * (F₀.eval (X ^ m)) ^ 2 = X ^ s * (f₀.comp (X ^ p)) ^ 2`, we have
`f₀.support.card ≤ (bivSupport F₀).card`. -/
lemma card_support_le_bivSupport_card {f₀ : ℂ[X]} {F₀ : Biv} {m p s : ℕ} {c : ℂ}
    (hf₀0 : f₀.coeff 0 ≠ 0) (hp : 0 < p) (hc : c ≠ 0)
    (heq : C c * (F₀.eval (X ^ m)) ^ 2 = X ^ s * (f₀.comp (X ^ p)) ^ 2) :
    f₀.support.card ≤ (bivSupport F₀).card := by
  set g := F₀.eval (X ^ m)
  set h := f₀.comp (X ^ p)
  have hf₀_ne : f₀ ≠ 0 := by intro h0; subst h0; simp at hf₀0
  have hh0 : h.coeff 0 ≠ 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_comp,
      Polynomial.eval_pow, Polynomial.eval_X, zero_pow (Nat.ne_of_gt hp),
      ← Polynomial.coeff_zero_eq_eval_zero]
    exact hf₀0
  have hh_ne : h ≠ 0 := by intro h0; rw [h0, coeff_zero] at hh0; exact hh0 rfl
  have hg_ne : g ≠ 0 := by
    intro h0
    have hrhs : X ^ s * h ^ 2 = 0 := by rw [← heq, h0]; simp
    have hXs : (X : ℂ[X]) ^ s ≠ 0 := pow_ne_zero s Polynomial.X_ne_zero
    exact (mul_ne_zero hXs (pow_ne_zero 2 hh_ne)) hrhs
  -- Show `s` is even by comparing `rootMultiplicity 0` on both sides
  have hs_even : Even s := by
    have hL : (C c * g ^ 2).rootMultiplicity 0 = 2 * g.rootMultiplicity 0 := by
      rw [Polynomial.rootMultiplicity_mul (mul_ne_zero (Polynomial.C_ne_zero.mpr hc) (pow_ne_zero 2 hg_ne)),
        sq, Polynomial.rootMultiplicity_mul (mul_ne_zero hg_ne hg_ne), two_mul]
      have hC0 : (C c : ℂ[X]).rootMultiplicity 0 = 0 := by
        apply Polynomial.rootMultiplicity_eq_zero
        simp [Polynomial.IsRoot, hc]
      rw [hC0, zero_add]
    have hXs_ne : (X : ℂ[X]) ^ s ≠ 0 := pow_ne_zero s Polynomial.X_ne_zero
    have hR : (X ^ s * h ^ 2).rootMultiplicity 0 = s := by
      rw [Polynomial.rootMultiplicity_mul (mul_ne_zero hXs_ne (pow_ne_zero 2 hh_ne))]
      have hX_mult : ((X : ℂ[X]) ^ s).rootMultiplicity 0 = s := by
        rw [show (X : ℂ[X]) = X - C 0 by simp]
        exact Polynomial.rootMultiplicity_X_sub_C_pow 0 s
      have hh2_mult : (h ^ 2).rootMultiplicity 0 = 0 := by
        apply Polynomial.rootMultiplicity_eq_zero
        simp [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero, hh0]
      rw [hX_mult, hh2_mult, add_zero]
    refine ⟨g.rootMultiplicity 0, ?_⟩
    have : 2 * g.rootMultiplicity 0 = s := by rw [← hL, heq, hR]
    omega
  obtain ⟨k, hk⟩ := hs_even
  -- Take a square root `γ : ℂ` of `c`
  have hroot : ∃ γ : ℂ, γ ^ 2 = c := by
    have hdeg : (X ^ 2 - C c : ℂ[X]).degree ≠ 0 := by
      have h2 : (X ^ 2 - C c : ℂ[X]).natDegree = 2 := by
        have hlt : (C c : ℂ[X]).natDegree < (X ^ 2 : ℂ[X]).natDegree := by simp
        rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt hlt, Polynomial.natDegree_X_pow]
      have hne : (X ^ 2 - C c : ℂ[X]) ≠ 0 := by
        intro h0; rw [h0, natDegree_zero] at h2; omega
      rw [Polynomial.degree_eq_natDegree hne, h2]; decide
    obtain ⟨γ, hγ⟩ := IsAlgClosed.exists_root (X ^ 2 - C c) hdeg
    exact ⟨γ, sub_eq_zero.mp (by simpa [Polynomial.IsRoot] using hγ)⟩
  obtain ⟨γ, hγ⟩ := hroot
  have hγ0 : γ ≠ 0 := by intro h0; subst h0; simp at hγ; exact hc hγ.symm
  -- `(C γ * g) ^ 2 = (X ^ k * h) ^ 2`, so `C γ * g = ± (X ^ k * h)`
  have hsq : (C γ * g) ^ 2 = (X ^ k * h) ^ 2 := by
    calc (C γ * g) ^ 2
        = C (γ ^ 2) * g ^ 2 := by rw [mul_pow, ← map_pow]
      _ = C c * g ^ 2 := by rw [hγ]
      _ = X ^ s * h ^ 2 := heq
      _ = (X ^ k * h) ^ 2 := by rw [hk, ← two_mul, mul_pow, ← pow_mul, mul_comm k 2]
  have hcard_gh : g.support.card = h.support.card := by
    have hcard_Cγ : (C γ * g).support.card = g.support.card := by
      congr 1; ext n
      simp [Polynomial.mem_support_iff, Polynomial.coeff_C_mul, hγ0]
    have hcard_Xk : (X ^ k * h).support.card = h.support.card := by
      have hsupp : (X ^ k * h).support = h.support.image (· + k) := by
        ext n
        simp only [Polynomial.mem_support_iff, Finset.mem_image]
        constructor
        · intro hn
          by_cases hkn : k ≤ n
          · refine ⟨n - k, ?_, Nat.sub_add_cancel hkn⟩
            rw [Polynomial.coeff_X_pow_mul'] at hn
            simpa [hkn] using hn
          · rw [Polynomial.coeff_X_pow_mul'] at hn
            simp [hkn] at hn
        · rintro ⟨m, hm, rfl⟩
          rwa [Polynomial.coeff_X_pow_mul]
      rw [hsupp, Finset.card_image_of_injective _ (fun _ _ h => by omega)]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with hpos | hneg
    · rw [← hcard_Cγ, hpos, hcard_Xk]
    · rw [← hcard_Cγ, hneg, Polynomial.support_neg, hcard_Xk]
  -- `h = f₀.comp (X ^ p)` has the same support cardinality as `f₀`
  have hcard_fh : f₀.support.card = h.support.card := by
    have hsupp : h.support = f₀.support.image (· * p) := by
      ext n
      simp only [h, Polynomial.mem_support_iff, Finset.mem_image]
      have hcomp_eq : f₀.comp (X ^ p) = ∑ m ∈ f₀.support, C (f₀.coeff m) * X ^ (m * p) := by
        conv_lhs => rw [f₀.as_sum_support]
        rw [Polynomial.sum_comp]
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [← Polynomial.C_mul_X_pow_eq_monomial, Polynomial.mul_comp, Polynomial.C_comp,
          Polynomial.pow_comp, Polynomial.X_comp, ← pow_mul, mul_comm p m]
      rw [hcomp_eq, Polynomial.finsetSum_coeff]
      constructor
      · intro hn
        by_contra hnot
        push Not at hnot
        apply hn
        refine Finset.sum_eq_zero fun m hm => ?_
        rw [Polynomial.coeff_C_mul_X_pow]
        split_ifs with heq_m
        · exfalso; exact hnot m (Polynomial.mem_support_iff.mp hm) heq_m.symm
        · rfl
      · rintro ⟨m, hm, rfl⟩
        rw [Finset.sum_eq_single m]
        · rw [Polynomial.coeff_C_mul_X_pow]; simp [hm]
        · intro b _ hbm
          rw [Polynomial.coeff_C_mul_X_pow]
          split_ifs with heq_b
          · exfalso; exact hbm (Nat.eq_of_mul_eq_mul_right hp heq_b.symm)
          · rfl
        · intro hnot; exact (hnot (Polynomial.mem_support_iff.mpr hm)).elim
    rw [hsupp, Finset.card_image_of_injective _ (fun _ _ h => Nat.eq_of_mul_eq_mul_right hp h)]
  -- `g.support ⊆ (bivSupport F₀).image (fun w => m * w.1 + w.2)`
  have hg_sub : g.support ⊆ (bivSupport F₀).image (fun w => m * w.1 + w.2) := by
    have hg_eq : g = ∑ w ∈ bivSupport F₀, C ((F₀.coeff w.1).coeff w.2) * X ^ (m * w.1 + w.2) := by
      have hF : F₀ = ∑ α ∈ F₀.support, ∑ β ∈ (F₀.coeff α).support,
          C (C ((F₀.coeff α).coeff β) * X ^ β) * X ^ α := by
        conv_lhs => rw [F₀.as_sum_support]
        refine Finset.sum_congr rfl fun α _ => ?_
        rw [← Polynomial.C_mul_X_pow_eq_monomial]
        conv_lhs => rw [(F₀.coeff α).as_sum_support]
        rw [map_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun β _ => ?_
        rw [← Polynomial.C_mul_X_pow_eq_monomial]
      dsimp only [g]
      conv_lhs => rw [hF, Polynomial.eval_finsetSum]
      simp only [Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X, ← pow_mul]
      unfold bivSupport
      rw [Finset.sum_biUnion]
      · refine Finset.sum_congr rfl fun α _ => ?_
        rw [Finset.sum_image]
        · refine Finset.sum_congr rfl fun β _ => ?_
          rw [pow_add]; ring
        · intro b₁ _ b₂ _ h; exact (Prod.mk.inj h).2
      · intro α₁ _ α₂ _ hne
        dsimp only [Function.onFun]
        rw [Finset.disjoint_left]
        intro x hx1 hx2
        obtain ⟨b₁, _, rfl⟩ := Finset.mem_image.mp hx1
        obtain ⟨b₂, _, heq⟩ := Finset.mem_image.mp hx2
        exact hne (Prod.mk.inj heq).1.symm
    intro n hn
    rw [Polynomial.mem_support_iff, hg_eq, Polynomial.finsetSum_coeff] at hn
    by_contra hnot
    apply hn
    refine Finset.sum_eq_zero fun w hw => ?_
    rw [Polynomial.coeff_C_mul_X_pow]
    split_ifs with heq_w
    · exfalso; exact hnot (Finset.mem_image.mpr ⟨w, hw, heq_w.symm⟩)
    · rfl
  calc f₀.support.card
      = h.support.card := hcard_fh
    _ = g.support.card := hcard_gh.symm
    _ ≤ ((bivSupport F₀).image (fun w => m * w.1 + w.2)).card := Finset.card_le_card hg_sub
    _ ≤ (bivSupport F₀).card := Finset.card_image_le

/-- Factoring a common multiplier out of `Finset.gcd`. -/
lemma finset_gcd_mul_left (s : Finset ℕ) (pt : ℕ) :
    s.gcd (fun m => pt * m) = pt * s.gcd id := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.gcd_insert, Finset.gcd_insert, ih]
    exact Nat.gcd_mul_left pt a (s.gcd id)

/-- Choosing `ζ : ℂ` so that `specNegHom u v ζ F₀` preserves all distinct exponents
`w.1 * u + w.2 * v` (for `u > 0`). -/
lemma exists_specNeg_card_ge (F₀ : Biv) {u : ℕ} (hu_pos : 0 < u) (v : ℕ) :
    ∃ ζ : ℂ, ((bivSupport F₀).image (fun w => w.1 * u + w.2 * v)).card ≤
      (specNegHom u v ζ F₀).support.card := by
  let expNeg : ℕ × ℕ → ℕ := fun w => w.1 * u + w.2 * v
  let Q : ℕ → ℂ[X] := fun e =>
    ∑ w ∈ (bivSupport F₀).filter (fun w => expNeg w = e),
      C ((F₀.coeff w.1).coeff w.2) * X ^ w.2
  have hQ_ne : ∀ e ∈ (bivSupport F₀).image expNeg, Q e ≠ 0 := by
    intro e he
    obtain ⟨w₀, hw₀, he₀⟩ := Finset.mem_image.mp he
    intro h0
    have hcoeff := congr_arg (fun q => q.coeff w₀.2) h0
    rw [coeff_zero] at hcoeff
    dsimp only [Q] at hcoeff
    rw [Polynomial.finsetSum_coeff, Finset.sum_eq_single w₀] at hcoeff
    · rw [Polynomial.coeff_C_mul_X_pow] at hcoeff
      simp only [↓reduceIte] at hcoeff
      exact (mem_bivSupport.mp hw₀) hcoeff
    · intro w hw hne_w
      rw [Finset.mem_filter] at hw
      rw [Polynomial.coeff_C_mul_X_pow]
      split_ifs with hb
      · exfalso
        have ha : w.1 * u = w₀.1 * u := by
          have : w.1 * u + w.2 * v = w₀.1 * u + w₀.2 * v := hw.2.trans he₀.symm
          rw [hb] at this; omega
        exact hne_w (Prod.ext (Nat.eq_of_mul_eq_mul_right hu_pos ha) hb.symm)
      · rfl
    · intro hnot
      exact (hnot (Finset.mem_filter.mpr ⟨hw₀, he₀⟩)).elim
  let S : Finset ℂ[X] := ((bivSupport F₀).image expNeg).image Q
  have hS : ∀ P ∈ S, P ≠ 0 := by
    intro P hP
    obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hP
    exact hQ_ne e he
  obtain ⟨ζ, _, hζ⟩ := exists_ne_zero_eval_ne_zero S hS
  refine ⟨ζ, Finset.card_le_card fun e he => ?_⟩
  rw [Polynomial.mem_support_iff]
  have hG_coeff : (specNegHom u v ζ F₀).coeff e = (Q e).eval ζ := by
    rw [specNegHom_eq_sum, Polynomial.finsetSum_coeff]
    dsimp only [Q]
    rw [Polynomial.eval_finsetSum, Finset.sum_filter]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [Polynomial.coeff_C_mul_X_pow]
    by_cases hwe : expNeg w = e
    · have hwe' : w.1 * u + w.2 * v = e := hwe
      simp [hwe, hwe', Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
    · have hwe' : ¬ (e = w.1 * u + w.2 * v) := fun h => hwe h.symm
      simp [hwe, hwe']
  rw [hG_coeff]
  exact hζ (Q e) (Finset.mem_image_of_mem Q he)

/-- Choosing `ζ : ℂ` so that `specPos (zDeg F₀) u v ζ F₀` preserves all distinct exponents
`w.1 * u + (zDeg F₀ - w.2) * v` (for `u > 0`). -/
lemma exists_specPos_card_ge (F₀ : Biv) {u : ℕ} (hu_pos : 0 < u) (v : ℕ) :
    ∃ ζ : ℂ, ((bivSupport F₀).image (fun w => w.1 * u + (zDeg F₀ - w.2) * v)).card ≤
      (specPos (zDeg F₀) u v ζ F₀).support.card := by
  let D := zDeg F₀
  let expPos : ℕ × ℕ → ℕ := fun w => w.1 * u + (D - w.2) * v
  let Q : ℕ → ℂ[X] := fun e =>
    ∑ w ∈ (bivSupport F₀).filter (fun w => expPos w = e),
      C ((F₀.coeff w.1).coeff w.2) * X ^ w.2
  have hQ_ne : ∀ e ∈ (bivSupport F₀).image expPos, Q e ≠ 0 := by
    intro e he
    obtain ⟨w₀, hw₀, he₀⟩ := Finset.mem_image.mp he
    intro h0
    have hcoeff := congr_arg (fun q => q.coeff w₀.2) h0
    rw [coeff_zero] at hcoeff
    dsimp only [Q] at hcoeff
    rw [Polynomial.finsetSum_coeff, Finset.sum_eq_single w₀] at hcoeff
    · rw [Polynomial.coeff_C_mul_X_pow] at hcoeff
      simp only [↓reduceIte] at hcoeff
      exact (mem_bivSupport.mp hw₀) hcoeff
    · intro w hw hne_w
      rw [Finset.mem_filter] at hw
      rw [Polynomial.coeff_C_mul_X_pow]
      split_ifs with hb
      · exfalso
        have ha : w.1 * u = w₀.1 * u := by
          have : w.1 * u + (D - w.2) * v = w₀.1 * u + (D - w₀.2) * v := hw.2.trans he₀.symm
          rw [hb] at this; omega
        exact hne_w (Prod.ext (Nat.eq_of_mul_eq_mul_right hu_pos ha) hb.symm)
      · rfl
    · intro hnot
      exact (hnot (Finset.mem_filter.mpr ⟨hw₀, he₀⟩)).elim
  let S : Finset ℂ[X] := ((bivSupport F₀).image expPos).image Q
  have hS : ∀ P ∈ S, P ≠ 0 := by
    intro P hP
    obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hP
    exact hQ_ne e he
  obtain ⟨ζ, _, hζ⟩ := exists_ne_zero_eval_ne_zero S hS
  refine ⟨ζ, Finset.card_le_card fun e he => ?_⟩
  rw [Polynomial.mem_support_iff]
  have hG_coeff : (specPos D u v ζ F₀).coeff e = (Q e).eval ζ := by
    rw [specPos_eq_sum ζ (le_refl D), Polynomial.finsetSum_coeff]
    dsimp only [Q]
    rw [Polynomial.eval_finsetSum, Finset.sum_filter]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [Polynomial.coeff_C_mul_X_pow]
    by_cases hwe : expPos w = e
    · have hwe' : w.1 * u + (D - w.2) * v = e := hwe
      simp [hwe, hwe', Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
    · have hwe' : ¬ (e = w.1 * u + (D - w.2) * v) := fun h => hwe h.symm
      simp [hwe, hwe']
  rw [hG_coeff]
  exact hζ (Q e) (Finset.mem_image_of_mem Q he)

/-- Given `F = ∑ j, C (C (a j) * X ^ q j) * X ^ p j = C (C c) * F₀ ^ 2` with coalescing
conditions at `(j0, jt)` and `(i, j0)`, there exists a univariate specialization `G : ℂ[X]`
satisfying `(bivSupport F₀).card ≤ G.support.card ^ 2` and `(G ^ 2).support.card ≤ t - 1`. -/
lemma exists_specialized_poly {t : ℕ} {a : Fin t → ℂ} {p q : Fin t → ℕ}
    {F F₀ : Biv} {c : ℂ} {j0 jt i : Fin t} {ri : ℤ} {s : ℕ}
    (hc : c ≠ 0) (hF0 : F₀ ≠ 0)
    (hF_def : F = ∑ j : Fin t, C (C (a j) * X ^ q j) * X ^ p j)
    (hF_sq : F = C (C c) * F₀ ^ 2)
    (hq_le : ∀ j : Fin t, q j ≤ zDeg F)
    (hj0_ne_jt : j0 ≠ jt) (hi_ne_j0 : i ≠ j0) (hri_ne : ri ≠ 0)
    (hp_j0 : p j0 = 0) (hq_j0 : q j0 = s) (hq_jt : q jt = s)
    (hqi : (q i : ℤ) = ri + (s : ℤ)) :
    ∃ G : ℂ[X], (bivSupport F₀).card ≤ G.support.card ^ 2 ∧ (G ^ 2).support.card ≤ t - 1 := by
  let π₁ : ℕ × ℕ → ℕ := Prod.snd
  let π₂ : ℕ × ℕ → ℤ := fun w => (w.1 : ℤ) * ri - (w.2 : ℤ) * (p i : ℤ)
  have hprod_le : (bivSupport F₀).card ≤
      ((bivSupport F₀).image π₁).card * ((bivSupport F₀).image π₂).card := by
    have hinj : Function.Injective (fun w : ℕ × ℕ => (π₁ w, π₂ w)) := by
      intro w₁ w₂ h
      have h1 : w₁.2 = w₂.2 := (Prod.mk.inj h).1
      have h2 : (w₁.1 : ℤ) * ri - (w₁.2 : ℤ) * (p i : ℤ) =
          (w₂.1 : ℤ) * ri - (w₂.2 : ℤ) * (p i : ℤ) := (Prod.mk.inj h).2
      rw [h1] at h2
      have h3 : (w₁.1 : ℤ) * ri = (w₂.1 : ℤ) * ri := by linarith
      have h4 : (w₁.1 : ℤ) = (w₂.1 : ℤ) := mul_right_cancel₀ hri_ne h3
      exact Prod.ext (by exact_mod_cast h4) h1
    calc (bivSupport F₀).card
        = ((bivSupport F₀).image (fun w => (π₁ w, π₂ w))).card :=
          (Finset.card_image_of_injective _ hinj).symm
      _ ≤ (((bivSupport F₀).image π₁) ×ˢ ((bivSupport F₀).image π₂)).card := by
          refine Finset.card_le_card fun x hx => ?_
          obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hx
          exact Finset.mem_product.mpr
            ⟨Finset.mem_image_of_mem π₁ hw, Finset.mem_image_of_mem π₂ hw⟩
      _ = ((bivSupport F₀).image π₁).card * ((bivSupport F₀).image π₂).card :=
          Finset.card_product _ _
  have card_image_le_pred : ∀ (φ : Fin t → ℕ) (x y : Fin t), x ≠ y → φ x = φ y →
      (Finset.univ.image φ).card ≤ t - 1 := by
    intro φ x y hxy hφxy
    have hsub : Finset.univ.image φ ⊆ (Finset.univ.erase y).image φ := by
      intro v hv
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hv
      by_cases hzy : z = y
      · subst hzy
        exact Finset.mem_image.mpr ⟨x, Finset.mem_erase.mpr ⟨hxy, Finset.mem_univ x⟩, hφxy⟩
      · exact Finset.mem_image.mpr ⟨z, Finset.mem_erase.mpr ⟨hzy, Finset.mem_univ z⟩, rfl⟩
    calc (Finset.univ.image φ).card
        ≤ ((Finset.univ.erase y).image φ).card := Finset.card_le_card hsub
      _ ≤ (Finset.univ.erase y).card := Finset.card_image_le
      _ = t - 1 := by
          rw [Finset.card_erase_of_mem (Finset.mem_univ y), Finset.card_univ, Fintype.card_fin]
  have support_sq_sub : ∀ (G : ℂ[X]) (b : Fin t → ℂ) (φ : Fin t → ℕ),
      C c * G ^ 2 = ∑ j : Fin t, C (b j) * X ^ φ j → (G ^ 2).support ⊆ Finset.univ.image φ := by
    intro G b φ hG2 d hd
    have hd' : d ∈ (C c * G ^ 2).support := by
      rw [Polynomial.mem_support_iff, Polynomial.coeff_C_mul]
      exact mul_ne_zero hc (Polynomial.mem_support_iff.mp hd)
    rw [hG2, Polynomial.mem_support_iff, Polynomial.finsetSum_coeff] at hd'
    by_contra hnot
    apply hd'
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [Polynomial.coeff_C_mul_X_pow]
    split_ifs with heq_φ
    · exfalso; exact hnot (Finset.mem_image.mpr ⟨j, Finset.mem_univ j, heq_φ.symm⟩)
    · rfl
  by_cases hproj1 : ((bivSupport F₀).image π₂).card ≤ ((bivSupport F₀).image π₁).card
  · -- Case 1: evaluate `y = C η`, keeping `z = X`
    have h1_sq : (bivSupport F₀).card ≤ ((bivSupport F₀).image π₁).card ^ 2 := by
      calc (bivSupport F₀).card
          ≤ ((bivSupport F₀).image π₁).card * ((bivSupport F₀).image π₂).card := hprod_le
        _ ≤ ((bivSupport F₀).image π₁).card * ((bivSupport F₀).image π₁).card :=
            Nat.mul_le_mul_left _ hproj1
        _ = ((bivSupport F₀).image π₁).card ^ 2 := (sq _).symm
    let S : Finset ℂ[X] := ((bivSupport F₀).image π₁).image (topZ F₀)
    have hS : ∀ P ∈ S, P ≠ 0 := by
      intro P hP
      obtain ⟨β, hβ, rfl⟩ := Finset.mem_image.mp hP
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hβ
      intro h0
      have := congr_arg (fun q => q.coeff w.1) h0
      rw [coeff_topZ, coeff_zero] at this
      exact (mem_bivSupport.mp hw) this
    obtain ⟨η, _, hη⟩ := exists_ne_zero_eval_ne_zero S hS
    let G : ℂ[X] := F₀.eval (C η)
    have hG_sub : (bivSupport F₀).image π₁ ⊆ G.support := by
      intro β hβ
      rw [Polynomial.mem_support_iff]
      have hG_coeff : G.coeff β = (topZ F₀ β).eval η := by
        dsimp only [G]
        rw [Polynomial.eval_eq_sum, Polynomial.sum_def, Polynomial.finsetSum_coeff, eval_topZ]
        refine Finset.sum_congr rfl fun α _ => ?_
        rw [← map_pow, Polynomial.coeff_mul_C]
      rw [hG_coeff]
      exact hη (topZ F₀ β) (Finset.mem_image_of_mem _ hβ)
    have hG2_eq : C c * G ^ 2 = ∑ j : Fin t, C (a j * η ^ p j) * X ^ q j := by
      have h1 : C c * G ^ 2 = F.eval (C η) := by
        rw [hF_sq, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow]
      rw [h1, hF_def, Polynomial.eval_finsetSum]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
        Polynomial.eval_X, ← map_pow]
      rw [mul_right_comm, ← map_mul]
    refine ⟨G, h1_sq.trans (Nat.pow_le_pow_left (Finset.card_le_card hG_sub) 2), ?_⟩
    exact (Finset.card_le_card (support_sq_sub G _ q hG2_eq)).trans
      (card_image_le_pred q j0 jt hj0_ne_jt (hq_j0.trans hq_jt.symm))
  · -- Case 2: `|image π₂| ^ 2 ≥ |bivSupport F₀|`
    have hproj2 : ((bivSupport F₀).image π₁).card ≤ ((bivSupport F₀).image π₂).card := by omega
    have h2_sq : (bivSupport F₀).card ≤ ((bivSupport F₀).image π₂).card ^ 2 := by
      calc (bivSupport F₀).card
          ≤ ((bivSupport F₀).image π₁).card * ((bivSupport F₀).image π₂).card := hprod_le
        _ ≤ ((bivSupport F₀).image π₂).card * ((bivSupport F₀).image π₂).card :=
            Nat.mul_le_mul_right _ hproj2
        _ = ((bivSupport F₀).image π₂).card ^ 2 := (sq _).symm
    rcases lt_or_gt_of_ne hri_ne with hri_neg | hri_pos
    · -- Subcase 2a: `ri < 0`
      let u : ℕ := (-ri).toNat
      let v : ℕ := p i
      have hu_cast : (u : ℤ) = -ri := Int.toNat_of_nonneg (by omega)
      have hu_pos : 0 < u := by
        have : (0 : ℤ) < (u : ℤ) := by omega
        exact_mod_cast this
      let expNeg : ℕ × ℕ → ℕ := fun w => w.1 * u + w.2 * v
      have hexpNeg_card : ((bivSupport F₀).image expNeg).card =
          ((bivSupport F₀).image π₂).card := by
        have hrel : ∀ w : ℕ × ℕ, (expNeg w : ℤ) = -π₂ w := by
          intro w; dsimp only [expNeg, π₂, v]; push_cast; rw [hu_cast]; ring
        refine Finset.card_bij (fun e _ => -(e : ℤ)) ?_ ?_ ?_
        · intro e he
          obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp he
          refine Finset.mem_image.mpr ⟨w, hw, ?_⟩
          rw [hrel w]; ring
        · intro e₁ _ e₂ _ h
          have : (e₁ : ℤ) = (e₂ : ℤ) := by omega
          exact_mod_cast this
        · intro z hz
          obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
          refine ⟨expNeg w, Finset.mem_image_of_mem expNeg hw, ?_⟩
          rw [hrel w]; ring
      obtain ⟨ζ, hG_card_ge⟩ := exists_specNeg_card_ge F₀ hu_pos v
      let G : ℂ[X] := specNegHom u v ζ F₀
      let φ : Fin t → ℕ := fun j => p j * u + q j * v
      have hG2_eq : C c * G ^ 2 = ∑ j : Fin t, C (a j * ζ ^ q j) * X ^ φ j := by
        have h1 : C c * G ^ 2 = specNegHom u v ζ F := by
          rw [hF_sq, map_mul, map_pow, specNegHom_C_C]
        rw [h1, hF_def, map_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        exact specNegHom_C_mul_X_pow u v (p j) (q j) ζ (a j)
      have hφ_eq : φ i = φ j0 := by
        have hz : (φ i : ℤ) = (φ j0 : ℤ) := by
          dsimp only [φ, v]
          push_cast
          rw [hu_cast, hqi, hp_j0, hq_j0]
          ring
        exact_mod_cast hz
      refine ⟨G, ?_, (Finset.card_le_card (support_sq_sub G _ φ hG2_eq)).trans
        (card_image_le_pred φ i j0 hi_ne_j0 hφ_eq)⟩
      rw [← hexpNeg_card] at h2_sq
      exact h2_sq.trans (Nat.pow_le_pow_left hG_card_ge 2)
    · -- Subcase 2b: `ri > 0`
      let D : ℕ := zDeg F₀
      let u : ℕ := ri.toNat
      let v : ℕ := p i
      have hu_cast : (u : ℤ) = ri := Int.toNat_of_nonneg (le_of_lt hri_pos)
      have hu_pos : 0 < u := by
        have : (0 : ℤ) < (u : ℤ) := by omega
        exact_mod_cast this
      have hzF_eq : zDeg F = 2 * D := by
        have hC_ne : (C (C c) : Biv) ≠ 0 :=
          Polynomial.C_ne_zero.mpr (Polynomial.C_ne_zero.mpr hc)
        rw [hF_sq, zDeg_mul hC_ne (pow_ne_zero 2 hF0), zDeg_C, Polynomial.natDegree_C,
          zero_add, zDeg_sq]
      have hq_le_2D : ∀ j : Fin t, q j ≤ 2 * D := fun j => hzF_eq ▸ hq_le j
      let expPos : ℕ × ℕ → ℕ := fun w => w.1 * u + (D - w.2) * v
      have hD_ge : ∀ w ∈ bivSupport F₀, w.2 ≤ D := fun w hw =>
        (Polynomial.le_natDegree_of_ne_zero (mem_bivSupport.mp hw)).trans
          (coeff_natDegree_le_zDeg F₀ w.1)
      have hexpPos_card : ((bivSupport F₀).image expPos).card =
          ((bivSupport F₀).image π₂).card := by
        have hrel : ∀ w ∈ bivSupport F₀,
            (expPos w : ℤ) = π₂ w + (D : ℤ) * (v : ℤ) := by
          intro w hw
          have hwD : w.2 ≤ D := hD_ge w hw
          dsimp only [expPos, π₂, v]
          push_cast
          rw [hu_cast, Nat.cast_sub hwD]
          ring
        refine Finset.card_bij (fun e _ => (e : ℤ) - (D : ℤ) * (v : ℤ)) ?_ ?_ ?_
        · intro e he
          obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp he
          refine Finset.mem_image.mpr ⟨w, hw, ?_⟩
          rw [hrel w hw]; ring
        · intro e₁ _ e₂ _ h
          have : (e₁ : ℤ) = (e₂ : ℤ) := by linarith
          exact_mod_cast this
        · intro z hz
          obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
          refine ⟨expPos w, Finset.mem_image_of_mem expPos hw, ?_⟩
          rw [hrel w hw]; ring
      obtain ⟨ζ, hG_card_ge⟩ := exists_specPos_card_ge F₀ hu_pos v
      let G : ℂ[X] := specPos D u v ζ F₀
      let φ : Fin t → ℕ := fun j => p j * u + (2 * D - q j) * v
      have hG2_eq : C c * G ^ 2 = ∑ j : Fin t, C (a j * ζ ^ q j) * X ^ φ j := by
        have h1 : C c * G ^ 2 = specPos (2 * D) u v ζ F := by
          have hC_z : zDeg (C (C c)) ≤ 0 := by simp [zDeg_C]
          have hF02_z : zDeg (F₀ ^ 2) ≤ D + D := by rw [zDeg_sq, two_mul]
          have hm1 := specPos_mul (M₁ := 0) (M₂ := D + D) (u := u) (v := v) ζ hC_z hF02_z
          have hm2 := specPos_mul (M₁ := D) (M₂ := D) (u := u) (v := v) ζ (le_refl D) (le_refl D)
          rw [zero_add, ← two_mul, ← hF_sq, specPos_C_C] at hm1
          rw [← two_mul, ← sq, ← sq] at hm2
          rw [hm1, hm2]
        rw [h1, hF_def, specPos_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        exact specPos_C_mul_X_pow (hq_le_2D j) ζ (a j)
      have hφ_eq : φ i = φ j0 := by
        have hz : (φ i : ℤ) = (φ j0 : ℤ) := by
          dsimp only [φ, v]
          push_cast
          rw [Nat.cast_sub (hq_le_2D i), Nat.cast_sub (hq_le_2D j0)]
          push_cast
          rw [hu_cast, hqi, hp_j0, hq_j0]
          ring
        exact_mod_cast hz
      refine ⟨G, ?_, (Finset.card_le_card (support_sq_sub G _ φ hG2_eq)).trans
        (card_image_le_pred φ i j0 hi_ne_j0 hφ_eq)⟩
      rw [← hexpPos_card] at h2_sq
      exact h2_sq.trans (Nat.pow_le_pow_left hG_card_ge 2)

/-- **Schinzel's Theorem (1987, Theorem 1 specialized to `K = ℂ`, `l = 2`):**
For every `g : ℂ[X]` with `2 ≤ g.support.card`, `g.support.card ≤ schinzelBound (g ^ 2).support.card`. -/
theorem card_support_le_schinzelBound :
    ∀ (t : ℕ) (g : ℂ[X]), 2 ≤ g.support.card → (g ^ 2).support.card = t →
      g.support.card ≤ schinzelBound t := by
  intro t
  induction t using Nat.strong_induction_on with
  | h t ih =>
    intro g hg hsq
    have ht3 : 3 ≤ t := hsq ▸ sq_support_card_ge_three hg
    by_cases ht_eq3 : t = 3
    · subst ht_eq3
      rw [card_support_eq_two_of_sq_eq_three hg hsq]
      decide
    · have ht4 : 4 ≤ t := by omega
      -- Normalize `g` to `f₀` with `f₀.coeff 0 ≠ 0` and `gcd((f₀ ^ 2).support) = 1`
      obtain ⟨f₀, hf₀0, hf₀_card, hf₀_sqcard, hgcd1⟩ := normalize_poly hg
      have hf₀_ge2 : 2 ≤ f₀.support.card := hf₀_card.symm ▸ hg
      have hf₀_sq : (f₀ ^ 2).support.card = t := hf₀_sqcard.trans hsq
      have hf₀_ne : f₀ ≠ 0 := by intro h0; subst h0; simp at hf₀0
      have hf₀2_ne : f₀ ^ 2 ≠ 0 := pow_ne_zero 2 hf₀_ne
      rw [← hf₀_card]
      -- Enumerate `(f₀ ^ 2).support` in strictly increasing order `n : Fin t ↪o ℕ`
      let e : Fin t ≃o (f₀ ^ 2).support := (f₀ ^ 2).support.orderIsoOfFin hf₀_sq
      let n : Fin t → ℕ := fun j => (e j).val
      have hn_strict : StrictMono n := fun a b hab => e.strictMono hab
      have hn_mem : ∀ j : Fin t, n j ∈ (f₀ ^ 2).support := fun j => (e j).property
      have h0_mem : 0 ∈ (f₀ ^ 2).support := by
        rw [Polynomial.mem_support_iff, sq, Polynomial.mul_coeff_zero]
        exact mul_ne_zero hf₀0 hf₀0
      -- `n 0 = 0` and `n (t - 1) = (f₀ ^ 2).natDegree`
      let j0 : Fin t := ⟨0, by omega⟩
      let jt : Fin t := ⟨t - 1, by omega⟩
      have hn0 : n j0 = 0 := by
        have hle : n j0 ≤ 0 := by
          obtain ⟨k, hk⟩ := e.surjective ⟨0, h0_mem⟩
          have h0k : j0 ≤ k := Nat.zero_le k.val
          have : n j0 ≤ n k := hn_strict.monotone h0k
          simpa [n, hk] using this
        omega
      have hnt : n jt = (f₀ ^ 2).natDegree := by
        apply le_antisymm
        · exact Polynomial.le_natDegree_of_mem_supp _ (hn_mem jt)
        · have hdeg_mem : (f₀ ^ 2).natDegree ∈ (f₀ ^ 2).support :=
            Polynomial.mem_support_iff.mpr (Polynomial.leadingCoeff_ne_zero.mpr hf₀2_ne)
          obtain ⟨k, hk⟩ := e.surjective ⟨(f₀ ^ 2).natDegree, hdeg_mem⟩
          have hkt : k ≤ jt := by
            show k.val ≤ t - 1; omega
          have : n k ≤ n jt := hn_strict.monotone hkt
          simpa [n, hk] using this
      have hnt_pos : 0 < n jt := by
        have : j0 < jt := by show (0 : ℕ) < t - 1; omega
        have := hn_strict this
        omega
      -- Apply Dirichlet simultaneous approximation to the `t - 2` intermediate exponents
      let kmid := t - 2
      let nmid : Fin kmid → ℕ := fun l => n ⟨l.val + 1, by omega⟩
      obtain ⟨pt, pmid, hpt_pos, hpt_le, happrox⟩ :=
        dirichlet_approx (N := n jt) (Q := 8) nmid hnt_pos (by decide)
      -- Extend `p` and `r` to all `j : Fin t` with `p 0 = 0`, `p (t - 1) = pt`
      let pInt : Fin t → ℤ := fun j =>
        if h0 : j.val = 0 then 0
        else if ht' : j.val = t - 1 then (pt : ℤ)
        else pmid ⟨j.val - 1, by omega⟩
      let r : Fin t → ℤ := fun j => (pt : ℤ) * (n j : ℤ) - (n jt : ℤ) * pInt j
      have hr_j0 : r j0 = 0 := by
        dsimp only [r, pInt, j0]
        rw [dite_eq_left rfl]
        change (pt : ℤ) * (n j0 : ℤ) - (n jt : ℤ) * 0 = 0
        rw [hn0]; ring
      have hr_jt : r jt = 0 := by
        have hne : t - 1 ≠ 0 := by omega
        dsimp only [r, pInt, jt]
        rw [dite_eq_right hne, dite_eq_left rfl]
        ring
      have hr_bound : ∀ j : Fin t, |r j| * 8 < (n jt : ℤ) := by
        intro j
        by_cases h0 : j.val = 0
        · have hj : j = j0 := Fin.ext h0
          rw [hj, hr_j0, abs_zero, zero_mul]
          exact_mod_cast hnt_pos
        · by_cases ht' : j.val = t - 1
          · have hj : j = jt := Fin.ext ht'
            rw [hj, hr_jt, abs_zero, zero_mul]
            exact_mod_cast hnt_pos
          · have hlt : j.val - 1 < kmid := by omega
            have hidx : (⟨(⟨j.val - 1, hlt⟩ : Fin kmid).val + 1, by omega⟩ : Fin t) = j :=
              Fin.ext (by dsimp only; omega)
            have hr_eq : r j = (pt : ℤ) * (nmid ⟨j.val - 1, hlt⟩ : ℤ) -
                (n jt : ℤ) * pmid ⟨j.val - 1, hlt⟩ := by
              dsimp only [r, pInt, nmid]
              rw [dite_eq_right h0, dite_eq_right ht', hidx]
            rw [hr_eq]
            exact happrox ⟨j.val - 1, hlt⟩
      -- Every `pInt j` is nonnegative (and in fact `≤ pt`)
      have hpInt_nonneg : ∀ j : Fin t, 0 ≤ pInt j := by
        intro j
        by_contra hneg
        push Not at hneg
        have hp_le_neg1 : pInt j ≤ -1 := by omega
        have hrb := hr_bound j
        have hr_ge : (n jt : ℤ) ≤ r j := by
          dsimp only [r]
          have h1 : (0 : ℤ) ≤ (pt : ℤ) * (n j : ℤ) :=
            mul_nonneg (Nat.cast_nonneg pt) (Nat.cast_nonneg (n j))
          have h2 : (n jt : ℤ) ≤ -(n jt : ℤ) * pInt j := by
            calc (n jt : ℤ) = (n jt : ℤ) * 1 := (mul_one _).symm
              _ ≤ (n jt : ℤ) * (-pInt j) :=
                mul_le_mul_of_nonneg_left (by omega) (Nat.cast_nonneg (n jt))
              _ = -(n jt : ℤ) * pInt j := by ring
          linarith
        have hnt_z : (0 : ℤ) < (n jt : ℤ) := by exact_mod_cast hnt_pos
        have habs : |r j| = r j := abs_of_nonneg (by linarith)
        rw [habs] at hrb
        linarith
      let p : Fin t → ℕ := fun j => (pInt j).toNat
      have hp_cast : ∀ j : Fin t, (p j : ℤ) = pInt j := fun j => Int.toNat_of_nonneg (hpInt_nonneg j)
      have hp_j0 : p j0 = 0 := by
        dsimp only [p, pInt, j0]
        rw [dite_eq_left rfl]; rfl
      have hp_jt : p jt = pt := by
        have hne : t - 1 ≠ 0 := by omega
        dsimp only [p, pInt, jt]
        rw [dite_eq_right hne, dite_eq_left rfl]
        exact Int.toNat_natCast pt
      -- Split into Subcase A (`∀ j, r j = 0`) and Subcase B (`∃ i, r i ≠ 0`)
      by_cases hall0 : ∀ j : Fin t, r j = 0
      · -- Subcase A: `n jt ∣ pt * n j` for all `j`, hence `n jt ∣ pt * gcd = pt ≤ 8 ^ (t - 2)`
        have hdvd_all : ∀ m ∈ (f₀ ^ 2).support, n jt ∣ pt * m := by
          intro m hm
          obtain ⟨j, hj⟩ := e.surjective ⟨m, hm⟩
          have hmj : m = n j := by simpa [n] using (congr_arg Subtype.val hj).symm
          rw [hmj]
          have hr0 : (pt : ℤ) * (n j : ℤ) = (n jt : ℤ) * (p j : ℤ) := by
            have := hall0 j
            dsimp only [r] at this
            rw [← hp_cast j] at this
            linarith
          have hnat : pt * n j = n jt * p j := by exact_mod_cast hr0
          exact ⟨p j, hnat⟩
        have hdvd_gcd : n jt ∣ (f₀ ^ 2).support.gcd (fun m => pt * m) :=
          Finset.dvd_gcd hdvd_all
        have hgcd_mul : (f₀ ^ 2).support.gcd (fun m => pt * m) = pt := by
          rw [finset_gcd_mul_left, hgcd1, mul_one]
        rw [hgcd_mul] at hdvd_gcd
        have hnt_le : n jt ≤ pt := Nat.le_of_dvd hpt_pos hdvd_gcd
        have hcard_le : f₀.support.card ≤ f₀.natDegree + 1 := by
          have hsub : f₀.support ⊆ Finset.range (f₀.natDegree + 1) := fun m hm =>
            Finset.mem_range.mpr (Nat.lt_succ_of_le (Polynomial.le_natDegree_of_mem_supp m hm))
          exact (Finset.card_le_card hsub).trans (by rw [Finset.card_range])
        have h2deg : (f₀ ^ 2).natDegree = 2 * f₀.natDegree := by
          rw [sq, Polynomial.natDegree_mul hf₀_ne hf₀_ne, two_mul]
        have hbound_eq : schinzelBound t =
            max (1 + 8 ^ (t - 2)) (schinzelBound (t - 1) ^ 2) := by
          obtain ⟨u, rfl⟩ : ∃ u, t = u + 4 := ⟨t - 4, by omega⟩
          simp only [schinzelBound]
          have h1 : u + 4 - 2 = u + 3 - 1 := by omega
          have h2 : u + 4 - 1 = u + 3 := by omega
          rw [h1, h2]
        rw [hbound_eq]
        have hle1 : f₀.support.card ≤ 1 + 8 ^ (t - 2) := by
          calc f₀.support.card
              ≤ f₀.natDegree + 1 := hcard_le
            _ ≤ 2 * f₀.natDegree + 1 := by omega
            _ = n jt + 1 := by rw [hnt, h2deg]
            _ ≤ pt + 1 := by omega
            _ ≤ 8 ^ kmid + 1 := by omega
            _ = 1 + 8 ^ (t - 2) := by ring
        exact hle1.trans (le_max_left _ _)
      · -- Subcase B: some `r i ≠ 0`
        push Not at hall0
        obtain ⟨i, hri_ne⟩ := hall0
        have hi_ne_j0 : i ≠ j0 := fun h => hri_ne (h ▸ hr_j0)
        -- Minimum `rMin = min_j r j ≤ 0`
        have huniv_ne : (Finset.univ : Finset (Fin t)).Nonempty := ⟨j0, Finset.mem_univ _⟩
        let rMin : ℤ := (Finset.univ.image r).min' (huniv_ne.image r)
        obtain ⟨jMin, _, hjMin_eq⟩ := Finset.mem_image.mp (Finset.min'_mem _ (huniv_ne.image r))
        have hrMin_le : ∀ j : Fin t, rMin ≤ r j := fun j =>
          Finset.min'_le _ _ (Finset.mem_image_of_mem r (Finset.mem_univ j))
        have hrMin_le0 : rMin ≤ 0 := by simpa [hr_j0] using hrMin_le j0
        let s : ℕ := (-rMin).toNat
        have hs_cast : (s : ℤ) = -rMin := Int.toNat_of_nonneg (by omega)
        let q : Fin t → ℕ := fun j => (r j - rMin).toNat
        have hq_cast : ∀ j : Fin t, (q j : ℤ) = r j - rMin := fun j =>
          Int.toNat_of_nonneg (by have := hrMin_le j; omega)
        have hq_j0 : q j0 = s := by
          have : (q j0 : ℤ) = (s : ℤ) := by rw [hq_cast j0, hr_j0, hs_cast]; ring
          exact_mod_cast this
        have hq_jt : q jt = s := by
          have : (q jt : ℤ) = (s : ℤ) := by rw [hq_cast jt, hr_jt, hs_cast]; ring
          exact_mod_cast this
        have hq_jMin : q jMin = 0 := by
          have : (q jMin : ℤ) = 0 := by rw [hq_cast jMin, hjMin_eq, sub_self]
          exact_mod_cast this
        -- Weight identity: `n jt * p j + q j = pt * n j + s`
        have hwt_id : ∀ j : Fin t, n jt * p j + q j = pt * n j + s := by
          intro j
          have hz : ((n jt * p j + q j : ℕ) : ℤ) = ((pt * n j + s : ℕ) : ℤ) := by
            push_cast
            rw [hp_cast j, hq_cast j, hs_cast]
            dsimp only [r]
            ring
          exact_mod_cast hz
        -- Define the bivariate lift `F : Biv`
        let a : Fin t → ℂ := fun j => (f₀ ^ 2).coeff (n j)
        have ha_ne : ∀ j : Fin t, a j ≠ 0 := fun j => Polynomial.mem_support_iff.mp (hn_mem j)
        let F : Biv := ∑ j : Fin t, C (C (a j) * X ^ (q j)) * X ^ (p j)
        -- All `t` index pairs `(p j, q j)` have strictly distinct `(n jt, 1)`-weights
        have hpair_inj : Function.Injective (fun j : Fin t => (p j, q j)) := by
          intro j₁ j₂ h
          have hw : n jt * p j₁ + q j₁ = n jt * p j₂ + q j₂ := by
            have h1 := (Prod.mk.inj h).1
            have h2 := (Prod.mk.inj h).2
            rw [h1, h2]
          rw [hwt_id j₁, hwt_id j₂] at hw
          have hn_eq : n j₁ = n j₂ := Nat.eq_of_mul_eq_mul_left hpt_pos (by omega)
          exact hn_strict.injective hn_eq
        -- Coefficient formula for `F`
        have hF_coeff : ∀ α β : ℕ,
            (F.coeff α).coeff β =
              ∑ j : Fin t, if p j = α ∧ q j = β then a j else 0 := by
          intro α β
          dsimp only [F]
          rw [Polynomial.finsetSum_coeff, Polynomial.finsetSum_coeff]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Polynomial.coeff_C_mul_X_pow]
          by_cases hpj : p j = α
          · rw [ite_eq_left_of_eq_true _ _ (eq_true hpj.symm), Polynomial.coeff_C_mul_X_pow]
            by_cases hqj : q j = β
            · simp [hpj, hqj]
            · have hqj' : β ≠ q j := fun h => hqj h.symm
              simp [hpj, hqj, hqj']
          · have hpj' : α ≠ p j := fun h => hpj h.symm
            rw [ite_eq_right_of_eq_false _ _ (eq_false hpj')]
            simp [hpj]
        have hF_at : ∀ j : Fin t, (F.coeff (p j)).coeff (q j) = a j := by
          intro j
          rw [hF_coeff, Finset.sum_eq_single j]
          · simp
          · intro j' _ hj'
            split_ifs with h
            · exfalso; exact hj' (hpair_inj (Prod.ext h.1 h.2))
            · rfl
          · intro h; exact (h (Finset.mem_univ j)).elim
        have hF_nonzero_iff : ∀ α β : ℕ,
            (F.coeff α).coeff β ≠ 0 → ∃ j : Fin t, p j = α ∧ q j = β := by
          intro α β hne
          by_contra hnot
          push Not at hnot
          apply hne
          rw [hF_coeff]
          refine Finset.sum_eq_zero fun j _ => ?_
          split_ifs with h
          · exact (hnot j h.1 h.2).elim
          · rfl
        -- Check all hypotheses of `bivariate_eq_C_mul_sq`
        have hF_ne : F ≠ 0 := by
          intro h0
          have := hF_at j0
          rw [h0, coeff_zero, coeff_zero] at this
          exact ha_ne j0 this.symm
        have hXy : ¬ (X ∣ F) := by
          rintro ⟨Q, hQ⟩
          have h0 : (F.coeff 0).coeff s = 0 := by
            rw [hQ, mul_comm, Polynomial.coeff_mul_X_zero, coeff_zero]
          have hne := hF_at j0
          rw [hp_j0, hq_j0, h0] at hne
          exact ha_ne j0 hne.symm
        have hXz : ¬ (C X ∣ F) := by
          rintro ⟨Q, hQ⟩
          have h0 : (F.coeff (p jMin)).coeff 0 = 0 := by
            rw [hQ, Polynomial.coeff_C_mul, Polynomial.coeff_X_mul_zero]
          have hne := hF_at jMin
          rw [hq_jMin, h0] at hne
          exact ha_ne jMin hne.symm
        have hzF_bound : 4 * zDeg F < n jt := by
          have hq_lt : ∀ j : Fin t, 4 * q j < n jt := by
            intro j
            have hb1 := hr_bound j
            have hb2 := hr_bound jMin
            rw [hjMin_eq] at hb2
            have h1 : r j * 8 < (n jt : ℤ) := by
              have := le_abs_self (r j); linarith
            have h2 : (-rMin) * 8 < (n jt : ℤ) := by
              have : |rMin| = -rMin := abs_of_nonpos hrMin_le0
              linarith
            have h4z : 4 * (q j : ℤ) < (n jt : ℤ) := by
              rw [hq_cast j]; linarith
            exact_mod_cast h4z
          have hle : zDeg F ≤ Finset.univ.sup q := by
            rw [zDeg_le_iff]
            intro α
            refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun β hβ => ?_
            by_contra hne
            obtain ⟨j, _, rfl⟩ := hF_nonzero_iff α β hne
            have : q j ≤ Finset.univ.sup q := Finset.le_sup (Finset.mem_univ j)
            omega
          obtain ⟨jSup, _, hjSup⟩ := Finset.exists_mem_eq_sup Finset.univ huniv_ne q
          have := hq_lt jSup
          omega
        have hwt_F : HasDistinctWeights (n jt) F := by
          intro α₁ β₁ α₂ β₂ h1 h2 hweq
          obtain ⟨j₁, rfl, rfl⟩ := hF_nonzero_iff α₁ β₁ h1
          obtain ⟨j₂, rfl, rfl⟩ := hF_nonzero_iff α₂ β₂ h2
          rw [hwt_id j₁, hwt_id j₂] at hweq
          have hj : j₁ = j₂ := hn_strict.injective (Nat.eq_of_mul_eq_mul_left hpt_pos (by omega))
          subst hj; exact ⟨rfl, rfl⟩
        have hFeval : F.eval (X ^ n jt) = X ^ s * (f₀.comp (X ^ pt)) ^ 2 := by
          dsimp only [F]
          rw [Polynomial.eval_finsetSum]
          have hterm : ∀ j : Fin t,
              (C (C (a j) * X ^ q j) * X ^ p j).eval (X ^ n jt) =
                X ^ s * (C (a j) * (X ^ pt) ^ n j) := by
            intro j
            simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
              Polynomial.eval_X, ← pow_mul]
            rw [mul_assoc, ← pow_add, add_comm (q j), hwt_id j, pow_add]
            ring
          rw [Finset.sum_congr rfl (fun j _ => hterm j), ← Finset.mul_sum]
          congr 1
          rw [← Polynomial.pow_comp]
          conv_rhs => rw [(f₀ ^ 2).as_sum_support]
          rw [Polynomial.sum_comp]
          have hbij : ∑ j : Fin t, C (a j) * (X ^ pt) ^ n j =
              ∑ m ∈ (f₀ ^ 2).support, (monomial m ((f₀ ^ 2).coeff m)).comp (X ^ pt) := by
            refine Finset.sum_bij (fun j _ => n j) (fun j _ => hn_mem j)
              (fun j₁ _ j₂ _ h => hn_strict.injective h)
              (fun m hm => by
                obtain ⟨j, hj⟩ := e.surjective ⟨m, hm⟩
                exact ⟨j, Finset.mem_univ j, by simpa [n] using congr_arg Subtype.val hj⟩)
              (fun j _ => by
                rw [← Polynomial.C_mul_X_pow_eq_monomial, Polynomial.mul_comp,
                  Polynomial.C_comp, Polynomial.pow_comp, Polynomial.X_comp])
          exact hbij
        -- Apply Main Bivariate Theorem!
        obtain ⟨c, F₀, hc_ne, hF_sq⟩ :=
          bivariate_eq_C_mul_sq hF_ne hXy hXz hzF_bound hwt_F hFeval
        have hF0_ne : F₀ ≠ 0 := by
          intro h0; subst h0; simp at hF_sq; exact hF_ne hF_sq
        -- Relate `f₀.support.card ≤ (bivSupport F₀).card`
        have heq_eval : C c * (F₀.eval (X ^ n jt)) ^ 2 = X ^ s * (f₀.comp (X ^ pt)) ^ 2 := by
          rw [← hFeval, hF_sq, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow]
        have hf0_le_biv : f₀.support.card ≤ (bivSupport F₀).card :=
          card_support_le_bivSupport_card hf₀0 hpt_pos hc_ne heq_eval
        have hq_le_zF : ∀ j : Fin t, q j ≤ zDeg F := by
          intro j
          have hne : (F.coeff (p j)).coeff (q j) ≠ 0 := (hF_at j).symm ▸ ha_ne j
          exact (Polynomial.le_natDegree_of_ne_zero hne).trans (coeff_natDegree_le_zDeg F (p j))
        have hj0_ne_jt : j0 ≠ jt := by
          intro h
          have := congr_arg Fin.val h
          dsimp only [j0, jt] at this; omega
        have hqi : (q i : ℤ) = r i + (s : ℤ) := by
          rw [hq_cast i, hs_cast]; ring
        obtain ⟨G, hG_biv, hG_sq⟩ :=
          exists_specialized_poly hc_ne hF0_ne rfl hF_sq hq_le_zF hj0_ne_jt hi_ne_j0
            hri_ne hp_j0 hq_j0 hq_jt hqi
        have hG_lb : f₀.support.card ≤ G.support.card ^ 2 := hf0_le_biv.trans hG_biv
        have hG_ge2 : 2 ≤ G.support.card := by
          by_contra hlt
          have hle1 : G.support.card ≤ 1 := by omega
          have hsq1 : G.support.card ^ 2 ≤ 1 := by nlinarith
          omega
        have hlt_t : (G ^ 2).support.card < t := by omega
        have hIH : G.support.card ≤ schinzelBound (G ^ 2).support.card :=
          ih (G ^ 2).support.card hlt_t G hG_ge2 rfl
        have hmono : schinzelBound (G ^ 2).support.card ≤ schinzelBound (t - 1) :=
          schinzelBound_mono hG_sq
        have hbound_eq : schinzelBound t =
            max (1 + 8 ^ (t - 2)) (schinzelBound (t - 1) ^ 2) := by
          obtain ⟨u, rfl⟩ : ∃ u, t = u + 4 := ⟨t - 4, by omega⟩
          simp only [schinzelBound]
          have h1 : u + 4 - 2 = u + 3 - 1 := by omega
          have h2 : u + 4 - 1 = u + 3 := by omega
          rw [h1, h2]
        rw [hbound_eq]
        have hle2 : f₀.support.card ≤ schinzelBound (t - 1) ^ 2 :=
          hG_lb.trans (Nat.pow_le_pow_left (hIH.trans hmono) 2)
        exact hle2.trans (le_max_right _ _)

/-- Lifting a polynomial from `ℚ[X]` to `ℂ[X]` preserves the number of nonzero terms. -/
lemma card_support_map_rat_complex (P : ℚ[X]) :
    (P.map (algebraMap ℚ ℂ)).support.card = P.support.card := by
  congr 1
  exact Polynomial.support_map_of_injective P (algebraMap ℚ ℂ).injective

/-- For any `k : ℕ`, there exists a polynomial `P : ℚ[X]` with exactly `k` nonzero terms. -/
lemma exists_rat_poly_support_card (k : ℕ) : ∃ P : ℚ[X], P.support.card = k := by
  refine ⟨∑ i ∈ Finset.range k, X ^ i, ?_⟩
  have hsupp : (∑ i ∈ Finset.range k, (X : ℚ[X]) ^ i).support = Finset.range k := by
    ext n
    simp only [Polynomial.mem_support_iff, Polynomial.finsetSum_coeff, Polynomial.coeff_X_pow,
      Finset.mem_range]
    by_cases hnk : n < k
    · rw [Finset.sum_eq_single n]
      · simp [hnk]
      · intro b _ hbn; simp [hbn.symm]
      · intro h; exact (h (Finset.mem_range.mpr hnk)).elim
    · rw [Finset.sum_eq_zero]
      · simp [hnk]
      · intro b hb
        have hbn : b ≠ n := by have := Finset.mem_range.mp hb; omega
        simp [hbn.symm]
  rw [hsupp, Finset.card_range]

/--
Let $f(k)$ be the minimum number of terms in $P(x)^2$, where $P \in \mathbb{Q}[x]$ ranges over all
polynomials with $k$ terms. Is it true that $f(k) \to \infty$ as $k \to \infty$?

This is proved unconditionally following Schinzel (1987).
-/
theorem erdos_485 : Tendsto f atTop atTop := by
  rw [Filter.tendsto_atTop_atTop]
  intro M
  refine ⟨max 2 (schinzelBound M + 1), fun k hk => ?_⟩
  have hk2 : 2 ≤ k := le_trans (le_max_left _ _) hk
  have hkM : schinzelBound M < k := by
    have := le_trans (le_max_right _ _) hk; omega
  have hne : {m | ∃ P : ℚ[X], P.support.card = k ∧ (P ^ 2).support.card = m}.Nonempty := by
    obtain ⟨P, hP⟩ := exists_rat_poly_support_card k
    exact ⟨(P ^ 2).support.card, P, hP, rfl⟩
  refine le_csInf hne ?_
  rintro m ⟨P, hPk, hP2m⟩
  by_contra hm_lt
  have hm_le : m ≤ M := by omega
  let g : ℂ[X] := P.map (algebraMap ℚ ℂ)
  have hg_card : g.support.card = k := (card_support_map_rat_complex P).trans hPk
  have hg2_card : (g ^ 2).support.card = m := by
    have : g ^ 2 = (P ^ 2).map (algebraMap ℚ ℂ) := by
      dsimp only [g]; rw [Polynomial.map_pow]
    rw [this, card_support_map_rat_complex, hP2m]
  have hle : k ≤ schinzelBound m := by
    rw [← hg_card]
    exact card_support_le_schinzelBound m g (hg_card.symm ▸ hk2) hg2_card
  have hleM : schinzelBound m ≤ schinzelBound M := schinzelBound_mono hm_le
  omega

end Erdos485
