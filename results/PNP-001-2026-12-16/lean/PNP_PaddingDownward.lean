/-
PNP-001 — Padding lemmas, 2026-12-06. Kernel-checked, no `sorry`.
INTERPRETATION (corrected 2026-12-06, see theory/consolidation/PADDING-DOWNWARD-AUDIT-2026-12-06.md, errata E3/E4):
these are upper bounds and properties of ONE padding construction. They are components of the
padding direction of the characterisations E=NE ⇔ NP∩SPARSE⊆P and EXP=NEXP ⇔ NP∩SPARSE⊆QP
(see PNP_DensityTransfer.lean). They do NOT prove any computational lower bound and do NOT
prove that no downward transfer exists.

  §1  back_substitution: an UPPER bound c·N^c ≤ c·2^{c(n^k+n+1)} for N = n+1+2^{n^k}
      (cost of this particular simulation; not a lower bound for any problem).
  §2  two_pow_not_poly: the function 2^n is not bounded by any polynomial (a fact about the
      bounding function only).
  §3  pad_sparse / density_gap: the image of THIS padding map is sparse (≤ N words of length N).
      Used in the (⇐) directions of the sparse-set characterisations; says nothing about other
      transformations.
  §4  proj_pad: t-copy padding X_{v,c} ↦ ∏_i X_{v,i,c} (Proofbook seq 17926) has an exact
      algebraic back-projection, for every polynomial over every commutative ring.
  §5  padding_floor: arithmetic core of the Pieri / horizontal-strip step of T11-O Lemma A.
-/
import Mathlib

namespace PNPPadding

open Finset Filter

/-! ## §1 Back-substitution -/

theorem padded_length_le (n k : ℕ) : n + 1 + 2 ^ (n ^ k) ≤ 2 ^ (n ^ k + n + 1) := by
  have h1 : n + 1 ≤ 2 ^ n := Nat.lt_two_pow_self
  have h2 : 1 ≤ 2 ^ (n ^ k) := Nat.one_le_two_pow
  have : 2 ^ (n ^ k + n + 1) = 2 ^ (n ^ k) * 2 ^ n * 2 := by rw [pow_succ, pow_add]
  rw [this]
  nlinarith [Nat.mul_le_mul h2 h1]

/-- Polynomial time on the padded input is exponential time on the original input. -/
theorem back_substitution (n k c : ℕ) :
    c * (n + 1 + 2 ^ (n ^ k)) ^ c ≤ c * 2 ^ (c * (n ^ k + n + 1)) := by
  apply Nat.mul_le_mul_left
  calc (n + 1 + 2 ^ (n ^ k)) ^ c ≤ (2 ^ (n ^ k + n + 1)) ^ c :=
        Nat.pow_le_pow_left (padded_length_le n k) c
    _ = 2 ^ (c * (n ^ k + n + 1)) := by rw [← pow_mul, mul_comm]

/-! ## §2 Exponential is not polynomially bounded -/

theorem two_pow_not_poly : ¬ ∃ C d : ℕ, ∀ n, 2 ^ n ≤ C * (n + 1) ^ d := by
  rintro ⟨C, d, h⟩
  have ht := (tendsto_pow_const_div_const_pow_of_one_lt d (by norm_num : (1:ℝ) < 2)).comp
    (tendsto_add_atTop_nat 1)
  have hev := ht.eventually (gt_mem_nhds (show (0:ℝ) < 1 / (2 * (C + 1)) by positivity))
  obtain ⟨n, hn⟩ := hev.exists
  simp only [Function.comp, Nat.cast_add, Nat.cast_one] at hn
  have hb : (2:ℝ) ^ n ≤ C * ((n:ℝ) + 1) ^ d := by exact_mod_cast h n
  have hpos : (0:ℝ) < 2 ^ (n + 1) := by positivity
  rw [div_lt_div_iff₀ hpos (by positivity), pow_succ] at hn
  have hC : (C:ℝ) * ((n:ℝ) + 1) ^ d ≤ (C + 1) * ((n:ℝ) + 1) ^ d := by
    have : (0:ℝ) ≤ ((n:ℝ) + 1) ^ d := by positivity
    nlinarith
  nlinarith

/-! ## §3 Padded languages are sparse -/

/-- Padding x ↦ x 1 0^(2^(|x|^k)). -/
def pad (k : ℕ) (x : List Bool) : List Bool :=
  x ++ true :: List.replicate (2 ^ (x.length ^ k)) false

def g (k ℓ : ℕ) : ℕ := ℓ + 1 + 2 ^ (ℓ ^ k)

theorem pad_length (k : ℕ) (x : List Bool) : (pad k x).length = g k x.length := by
  simp [pad, g]; omega

theorem g_strictMono (k : ℕ) (_hk : 1 ≤ k) : StrictMono (g k) := by
  intro a b hab
  have : a ^ k ≤ b ^ k := Nat.pow_le_pow_left hab.le k
  have : 2 ^ (a ^ k) ≤ 2 ^ (b ^ k) := Nat.pow_le_pow_right (by norm_num) this
  simp [g]; omega

theorem pad_injective (k : ℕ) (hk : 1 ≤ k) : Function.Injective (pad k) := by
  intro x y h
  have hl : x.length = y.length :=
    (g_strictMono k hk).injective (by rw [← pad_length, ← pad_length, h])
  unfold pad at h
  exact List.append_inj_left h hl

theorem two_pow_le_g (k ℓ : ℕ) (hk : 1 ≤ k) : 2 ^ ℓ ≤ g k ℓ := by
  have : ℓ ≤ ℓ ^ k := by
    calc ℓ = ℓ ^ 1 := (pow_one ℓ).symm
      _ ≤ ℓ ^ k := by
        rcases Nat.eq_zero_or_pos ℓ with rfl | hℓ
        · simp
        · exact Nat.pow_le_pow_right hℓ hk
  have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) this
  simp [g]; omega

/-- All Bool-lists of length ℓ, as a finset. -/
def words : ℕ → Finset (List Bool)
  | 0 => {[]}
  | ℓ + 1 => ((Finset.univ : Finset Bool) ×ˢ words ℓ).image (fun p => p.1 :: p.2)

theorem mem_words : ∀ (ℓ : ℕ) (x : List Bool), x ∈ words ℓ ↔ x.length = ℓ
  | 0, x => by cases x <;> simp [words]
  | ℓ + 1, x => by
    cases x with
    | nil => simp [words]
    | cons b x => simp [words, mem_words ℓ x]

theorem card_words : ∀ ℓ, (words ℓ).card = 2 ^ ℓ
  | 0 => by simp [words]
  | ℓ + 1 => by
    rw [words, Finset.card_image_of_injective _ (by intro p q h; simpa [Prod.ext_iff] using h),
      Finset.card_product, card_words ℓ]
    simp [pow_succ, mul_comm]

/-- Sparsity: for every source set `S` and length `N`, at most `N` padded words have length `N`. -/
theorem pad_sparse (k : ℕ) (hk : 1 ≤ k) (S : Set (List Bool)) (N : ℕ) :
    {w | w ∈ pad k '' S ∧ w.length = N}.ncard ≤ N := by
  by_cases hN : ∃ ℓ, g k ℓ = N
  · obtain ⟨ℓ, rfl⟩ := hN
    have hsub : {w | w ∈ pad k '' S ∧ w.length = g k ℓ} ⊆
        ((words ℓ).image (pad k) : Set (List Bool)) := by
      rintro w ⟨⟨x, -, rfl⟩, hw⟩
      rw [pad_length] at hw
      have := (g_strictMono k hk).injective hw
      simp only [Finset.coe_image, Set.mem_image, Finset.mem_coe]
      exact ⟨x, (mem_words ℓ x).2 this, rfl⟩
    calc _ ≤ (((words ℓ).image (pad k) : Finset (List Bool)) : Set (List Bool)).ncard :=
          Set.ncard_le_ncard hsub (Finset.finite_toSet _)
      _ = ((words ℓ).image (pad k)).card := Set.ncard_coe_finset _
      _ ≤ (words ℓ).card := Finset.card_image_le
      _ = 2 ^ ℓ := card_words ℓ
      _ ≤ g k ℓ := two_pow_le_g k ℓ hk
  · have : {w | w ∈ pad k '' S ∧ w.length = N} = ∅ := by
      ext w; simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
      rintro ⟨⟨x, -, rfl⟩, hw⟩
      exact hN ⟨x.length, by rw [← pad_length, hw]⟩
    rw [this]; simp

/-- Density gap: {0,1}^N has 2^N > N words; every padded language misses at least 2^N − N of them. -/
theorem density_gap (k : ℕ) (hk : 1 ≤ k) (S : Set (List Bool)) (N : ℕ) :
    {w | w ∈ pad k '' S ∧ w.length = N}.ncard + (2 ^ N - N) ≤ (words N).card := by
  have := pad_sparse k hk S N
  have : N < 2 ^ N := Nat.lt_two_pow_self
  rw [card_words]; omega

/-! ## §4 Proofbook seq 17926: t-copy padding and exact back-projection -/

section BackProjection
variable {R : Type*} [CommRing R] {V C : Type*} (t : ℕ)

open MvPolynomial

/-- t-copy padding: X_{v,c} ↦ ∏_{i ≤ t} X_{v,i,c}. -/
noncomputable def padAlg : MvPolynomial (V × C) R →ₐ[R] MvPolynomial (V × Fin (t+1) × C) R :=
  aeval fun vc => ∏ i : Fin (t+1), X (vc.1, i, vc.2)

/-- Back-projection: X_{v,0,c} ↦ X_{v,c}, X_{v,i,c} ↦ 1 for i ≥ 1. -/
noncomputable def projAlg : MvPolynomial (V × Fin (t+1) × C) R →ₐ[R] MvPolynomial (V × C) R :=
  aeval fun vic => if vic.2.1 = 0 then X (vic.1, vic.2.2) else 1

theorem proj_pad (p : MvPolynomial (V × C) R) : projAlg t (padAlg t p) = p := by
  have : (projAlg (R := R) (V := V) (C := C) t).comp (padAlg t) = AlgHom.id R _ := by
    apply MvPolynomial.algHom_ext
    rintro ⟨v, c⟩
    simp [padAlg, projAlg, map_prod, Fin.prod_univ_succ, Fin.succ_ne_zero]
  exact congrArg (fun φ => φ p) this

theorem padAlg_injective : Function.Injective (padAlg (R := R) (V := V) (C := C) t) :=
  Function.LeftInverse.injective (proj_pad t)

end BackProjection

/-! ## §5 T11-O Lemma A: arithmetic core of the Pieri / horizontal-strip step -/

theorem pieri_core (lam mu : ℕ → ℤ) (L : ℕ) (h : ∀ i < L, lam (i+1) ≤ mu i) :
    ∑ i ∈ range L, (lam i - mu i) ≤ lam 0 - lam L := by
  calc ∑ i ∈ range L, (lam i - mu i) ≤ ∑ i ∈ range L, (lam i - lam (i+1)) :=
        Finset.sum_le_sum fun i hi => by have := h i (Finset.mem_range.1 hi); linarith
    _ = lam 0 - lam L := Finset.sum_range_sub' lam L

/-- With λ_L = 0: the strip size a = |λ| − |μ| is at most λ_1 (paper notation λ_1 = lam 0). -/
theorem padding_floor (lam mu : ℕ → ℤ) (L : ℕ) (h : ∀ i < L, lam (i+1) ≤ mu i)
    (hL : lam L = 0) : ∑ i ∈ range L, (lam i - mu i) ≤ lam 0 := by
  have := pieri_core lam mu L h; rw [hL] at this; simpa using this

end PNPPadding

#print axioms PNPPadding.back_substitution
#print axioms PNPPadding.two_pow_not_poly
#print axioms PNPPadding.pad_sparse
#print axioms PNPPadding.density_gap
#print axioms PNPPadding.proj_pad
#print axioms PNPPadding.padAlg_injective
#print axioms PNPPadding.padding_floor
