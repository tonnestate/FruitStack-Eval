module

public import Erdos702.CoarseBound
public import Mathlib.Data.Nat.Choose.Vandermonde

/-!
# Matching Decomposition and Universal Coarse Bound for Erdős Problem #702

For any `k`-uniform (`k ≥ 4`) 1-avoiding family `𝓕` on ground set `V`, let
`ℋ = kernels 𝓕 V 2 (k + 1)` be the matching of 2-element `(k+1)`-kernels, `VH = ℋ.biUnion id`,
and `R = V \ VH`. This module proves:
1. `decomposition_bound`:
   `𝓕.card ≤ (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) + ℋ.card.choose 2 * R.card.choose (k - 4) + C * V.card ^ (k - 3)`
   for pairwise disjoint exclusive sets `U E ⊆ R`.
2. `universal_coarse_bound`:
   `𝓕.card ≤ D * V.card ^ (k - 2)` for ALL `V` and ALL `k`-uniform 1-avoiding `𝓕` on `V`.
-/

@[expose] public section

open Finset

namespace Erdos702

variable {α : Type*} [DecidableEq α]

/-- Superadditivity of `Nat.choose · d` for `1 ≤ d`: `a.choose d + b.choose d ≤ (a + b).choose d`. -/
lemma choose_add_choose_le {d : ℕ} (hd : 1 ≤ d) (a b : ℕ) :
    a.choose d + b.choose d ≤ (a + b).choose d := by
  rw [Nat.add_choose_eq]
  have h0 : (0, d) ∈ Finset.antidiagonal d := Finset.mem_antidiagonal.mpr (by omega)
  have hd0 : (d, 0) ∈ Finset.antidiagonal d := Finset.mem_antidiagonal.mpr (by omega)
  have hne : (0, d) ≠ (d, 0) := by intro h; have := congrArg Prod.fst h; omega
  have hsub : ({(0, d), (d, 0)} : Finset (ℕ × ℕ)) ⊆ Finset.antidiagonal d := by
    intro p hp
    rcases mem_insert.mp hp with rfl | h
    · exact h0
    · rw [mem_singleton.mp h]; exact hd0
  have hsum := Finset.sum_le_sum_of_subset (f := fun ij : ℕ × ℕ => a.choose ij.1 * b.choose ij.2) hsub
  rw [sum_pair hne] at hsum
  simpa [add_comm] using hsum

/-- Sum of `choose (f i) d` is bounded by `choose (∑ f i) d` for `1 ≤ d`. -/
lemma sum_choose_le_choose_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ) {d : ℕ} (hd : 1 ≤ d) :
    ∑ i ∈ s, (f i).choose d ≤ (∑ i ∈ s, f i).choose d := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha]
    calc (f a).choose d + ∑ i ∈ s, (f i).choose d
        ≤ (f a).choose d + (∑ i ∈ s, f i).choose d := Nat.add_le_add_left ih _
      _ ≤ (f a + ∑ i ∈ s, f i).choose d := choose_add_choose_le hd _ _

/-- The 2-element `(k+1)`-kernels `ℋ = kernels 𝓕 V 2 (k + 1)` are pairwise disjoint. -/
lemma kernels_two_pairwise_disjoint {𝓕 : Finset (Finset α)} {V : Finset α} {k : ℕ}
    (hunif : 𝓕.IsUniform k) (hAvoid : AvoidsOne 𝓕) (hk : 1 ≤ k) :
    Set.Pairwise (kernels 𝓕 V 2 (k + 1) : Set (Finset α)) Disjoint := by
  intro E₁ hE₁ E₂ hE₂ hne
  have h1 : E₁.card = 2 := kernels_isUniform E₁ hE₁
  have h2 : E₂.card = 2 := kernels_isUniform E₂ hE₂
  have hne1 : (E₁ ∩ E₂).card ≠ 1 := kernels_avoidsOne hunif hAvoid hk le_rfl E₁ hE₁ E₂ hE₂
  have hle2 : (E₁ ∩ E₂).card ≤ 2 := (card_le_card inter_subset_left).trans h1.le
  have hne2 : (E₁ ∩ E₂).card ≠ 2 := by
    intro h2'
    have hsub1 : E₁ ∩ E₂ = E₁ := eq_of_subset_of_card_le inter_subset_left (by omega)
    have hsub2 : E₁ ∩ E₂ = E₂ := eq_of_subset_of_card_le inter_subset_right (by omega)
    exact hne (hsub1.symm.trans hsub2)
  have h0 : (E₁ ∩ E₂).card = 0 := by omega
  exact Finset.disjoint_iff_inter_eq_empty.mpr (card_eq_zero.mp h0)

/-- Block property (`Lemma B`): every `F ∈ 𝓕` either contains `E` or is disjoint from `E`,
for every 2-element `(k+1)`-kernel `E` of `𝓕`. -/
lemma subset_or_disjoint_of_kernel_two {𝓕 : Finset (Finset α)} {V E F : Finset α} {k : ℕ}
    (hunif : 𝓕.IsUniform k) (hAvoid : AvoidsOne 𝓕)
    (hE : E ∈ kernels 𝓕 V 2 (k + 1)) (hF : F ∈ 𝓕) :
    E ⊆ F ∨ Disjoint F E := by
  classical
  have hE_card : E.card = 2 := kernels_isUniform E hE
  have hE_kern : IsKernel 𝓕 E (k + 1) := (mem_filter.mp hE).2
  have hne1 : (F ∩ E).card ≠ 1 :=
    card_inter_ne_one_of_isKernel hAvoid (hunif F hF).le hF hE_kern
  have hle2 : (F ∩ E).card ≤ 2 := (card_le_card inter_subset_right).trans hE_card.le
  rcases (by omega : (F ∩ E).card = 0 ∨ (F ∩ E).card = 2) with h0 | h2
  · exact Or.inr (Finset.disjoint_iff_inter_eq_empty.mpr (card_eq_zero.mp h0))
  · left
    have heq : F ∩ E = E := eq_of_subset_of_card_le inter_subset_right (by omega)
    rw [← heq]
    exact inter_subset_left

/-- Main Matching Decomposition Theorem (`decomposition_bound`):
For every `k ≥ 4`, there is a constant `C_err` such that for any ground set `V` and any
`k`-uniform 1-avoiding family `𝓕` on `V`, letting `ℋ = kernels 𝓕 V 2 (k + 1)` and
`R = V \ ℋ.biUnion id`, there exist pairwise disjoint subsets `U E ⊆ R` (`E ∈ ℋ`) with:
`𝓕.card ≤ (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) + ℋ.card.choose 2 * R.card.choose (k - 4) + C_err * V.card ^ (k - 3)`. -/
theorem decomposition_bound.{u} (k : ℕ) (hk : 4 ≤ k) :
    ∃ C_err : ℕ, ∀ {α : Type u} [DecidableEq α] (V : Finset α) (𝓕 : Finset (Finset α)),
      𝓕.IsUniform k → AvoidsOne 𝓕 → OnGround 𝓕 V →
      let ℋ := kernels 𝓕 V 2 (k + 1)
      let R := V \ ℋ.biUnion id
      ∃ U : Finset α → Finset α,
        (∀ E ∈ ℋ, U E ⊆ R) ∧
        Set.Pairwise (ℋ : Set (Finset α)) (fun E₁ E₂ => Disjoint (U E₁) (U E₂)) ∧
        𝓕.card ≤
          (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) +
          ℋ.card.choose 2 * R.card.choose (k - 4) +
          C_err * V.card ^ (k - 3) := by
  obtain ⟨C₁, hC₁⟩ := card_le_of_not_pair_matching.{u} k hk (k + 1) (by omega)
  refine ⟨C₁ + 2 * k ^ 3 + k, ?_⟩
  intro α _ V 𝓕 hunif hAvoid hV
  classical
  let ℋ : Finset (Finset α) := kernels 𝓕 V 2 (k + 1)
  let VH : Finset α := ℋ.biUnion id
  let R : Finset α := V \ VH
  let m : ℕ := ℋ.card
  let r : ℕ := R.card
  -- Basic facts about `ℋ`, `VH`, `R`
  have hℋ_pw : Set.Pairwise (ℋ : Set (Finset α)) Disjoint :=
    kernels_two_pairwise_disjoint hunif hAvoid (by omega)
  have hℋ_unif : ℋ.IsUniform 2 := kernels_isUniform
  have hVH_sub : VH ⊆ V := biUnion_subset.mpr (fun E hE => kernels_onGround E hE)
  have hVH_card : VH.card = 2 * m := by
    dsimp only [VH]
    rw [card_biUnion (t := id) (fun E₁ hE₁ E₂ hE₂ hne => hℋ_pw hE₁ hE₂ hne)]
    calc ∑ E ∈ ℋ, E.card = ∑ _E ∈ ℋ, 2 := sum_congr rfl (fun E hE => hℋ_unif E hE)
      _ = 2 * m := by simp [m, mul_comm]
  have hm_le : m ≤ V.card := by
    have : VH.card ≤ V.card := card_le_card hVH_sub
    omega
  have hr_le : r ≤ V.card := card_le_card sdiff_subset
  have hblock : ∀ F ∈ 𝓕, ∀ E ∈ ℋ, E ⊆ F ∨ Disjoint F E :=
    fun F hF E hE => subset_or_disjoint_of_kernel_two hunif hAvoid hE hF
  -- Handle `V.card = 0` separately so `1 ≤ V.card` below
  by_cases hV0 : V.card = 0
  · refine ⟨fun _ => ∅, fun _ _ => empty_subset _, fun _ _ _ _ _ => disjoint_empty_left _, ?_⟩
    have h𝓕0 : 𝓕.card = 0 := by
      rw [card_eq_zero]
      ext F; simp only [notMem_empty, iff_false]; intro hF
      have := hunif F hF; have := card_le_card (hV F hF); omega
    rw [h𝓕0]; exact Nat.zero_le _
  have hVpos : 1 ≤ V.card := by omega
  -- Helper: every `F ∈ 𝓕` splits as `(H_F.biUnion id) ∪ (F ∩ R)`
  let HF (F : Finset α) : Finset (Finset α) := ℋ.filter (fun E => E ⊆ F)
  have hF_decomp : ∀ F ∈ 𝓕, F = (HF F).biUnion id ∪ (F ∩ R) := by
    intro F hF
    ext x
    simp only [mem_union, mem_biUnion, id_eq, mem_inter, HF, mem_filter]
    constructor
    · intro hxF
      by_cases hxVH : x ∈ VH
      · obtain ⟨E, hEℋ, hxE⟩ := mem_biUnion.mp hxVH
        rcases hblock F hF E hEℋ with hEF | hdisj
        · exact Or.inl ⟨E, ⟨hEℋ, hEF⟩, hxE⟩
        · exact (Finset.disjoint_left.mp hdisj hxF hxE).elim
      · exact Or.inr ⟨hxF, mem_sdiff.mpr ⟨hV F hF hxF, hxVH⟩⟩
    · rintro (⟨E, ⟨_, hEF⟩, hxE⟩ | ⟨hxF, _⟩)
      · exact hEF hxE
      · exact hxF
  have hF_disj : ∀ F ∈ 𝓕, Disjoint ((HF F).biUnion id) (F ∩ R) := by
    intro F _
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    obtain ⟨E, hE, hxE⟩ := mem_biUnion.mp hx1
    have hEℋ : E ∈ ℋ := (mem_filter.mp hE).1
    have hxVH : x ∈ VH := mem_biUnion.mpr ⟨E, hEℋ, hxE⟩
    exact (mem_sdiff.mp (mem_inter.mp hx2).2).2 hxVH
  have hF_card_eq : ∀ F ∈ 𝓕, 2 * (HF F).card + (F ∩ R).card = k := by
    intro F hF
    have h1 := congrArg Finset.card (hF_decomp F hF)
    rw [hunif F hF, card_union_of_disjoint (hF_disj F hF)] at h1
    have h2 : ((HF F).biUnion id).card = 2 * (HF F).card := by
      rw [card_biUnion (t := id) (fun E₁ hE₁ E₂ hE₂ hne => (hℋ_pw.mono (coe_subset.mpr (filter_subset _ _))) hE₁ hE₂ hne)]
      calc ∑ E ∈ HF F, E.card = ∑ _E ∈ HF F, 2 :=
            sum_congr rfl (fun E hE => hℋ_unif E (mem_filter.mp hE).1)
        _ = 2 * (HF F).card := by simp [mul_comm]
    omega
  -- Partition `𝓕` into `𝓕₀`, `𝓕₁`, `𝓕₂`
  let 𝓕₀ : Finset (Finset α) := 𝓕.filter (fun F => (HF F).card = 0)
  let 𝓕₁ : Finset (Finset α) := 𝓕.filter (fun F => (HF F).card = 1)
  let 𝓕₂ : Finset (Finset α) := 𝓕.filter (fun F => 2 ≤ (HF F).card)
  have hpart : 𝓕.card ≤ 𝓕₀.card + 𝓕₁.card + 𝓕₂.card := by
    have hsub : 𝓕 ⊆ 𝓕₀ ∪ 𝓕₁ ∪ 𝓕₂ := by
      intro F hF
      have hcases : (HF F).card = 0 ∨ (HF F).card = 1 ∨ 2 ≤ (HF F).card := by omega
      rcases hcases with h0 | h1 | h2
      · exact mem_union_left _ (mem_union_left _ (mem_filter.mpr ⟨hF, h0⟩))
      · exact mem_union_left _ (mem_union_right _ (mem_filter.mpr ⟨hF, h1⟩))
      · exact mem_union_right _ (mem_filter.mpr ⟨hF, h2⟩)
    calc 𝓕.card ≤ (𝓕₀ ∪ 𝓕₁ ∪ 𝓕₂).card := card_le_card hsub
      _ ≤ (𝓕₀ ∪ 𝓕₁).card + 𝓕₂.card := card_union_le _ _
      _ ≤ 𝓕₀.card + 𝓕₁.card + 𝓕₂.card := Nat.add_le_add_right (card_union_le _ _) _
  -- =========================================================================
  -- PART 1: Bound `𝓕₀.card ≤ C₁ * V.card ^ (k - 3)`
  -- =========================================================================
  have h𝓕₀_le : 𝓕₀.card ≤ C₁ * V.card ^ (k - 3) := by
    apply hC₁ V 𝓕₀
      (fun F hF => hunif F (mem_filter.mp hF).1)
      (avoidsOne_subset (filter_subset _ _) hAvoid)
      (fun F hF => hV F (mem_filter.mp hF).1)
    intro E hE hkern₀
    have hkern : IsKernel 𝓕 E (k + 1) :=
      hasMatching_mono (link_mono (filter_subset _ _)) le_rfl hkern₀
    obtain ⟨𝓜, h𝓜_sub, h𝓜_card, _⟩ := hkern₀
    obtain ⟨P, hP⟩ := card_pos.mp (by omega : 0 < 𝓜.card)
    have hPE : P ∪ E ∈ 𝓕₀ := (mem_link.mp (h𝓜_sub hP)).2
    have hPE_𝓕 : P ∪ E ∈ 𝓕 := (mem_filter.mp hPE).1
    have hE_sub : E ⊆ P ∪ E := subset_union_right
    have hEℋ : E ∈ ℋ := by
      simp only [ℋ, kernels, mem_filter, mem_powersetCard]
      exact ⟨⟨hE_sub.trans (hV _ hPE_𝓕), hE⟩, hkern⟩
    have hE_in_HF : E ∈ HF (P ∪ E) := mem_filter.mpr ⟨hEℋ, hE_sub⟩
    have hcard0 : (HF (P ∪ E)).card = 0 := (mem_filter.mp hPE).2
    have hpos : 0 < (HF (P ∪ E)).card := card_pos.mpr ⟨E, hE_in_HF⟩
    omega
  -- =========================================================================
  -- PART 2: Bound `𝓕₂.card ≤ m.choose 2 * r.choose (k - 4) + k * V.card ^ (k - 3)`
  -- =========================================================================
  have h𝓕₂_le : 𝓕₂.card ≤ m.choose 2 * r.choose (k - 4) + k * V.card ^ (k - 3) := by
    let 𝓕₂_t (t : ℕ) : Finset (Finset α) := 𝓕₂.filter (fun F => (HF F).card = t)
    have hcov₂ : 𝓕₂ ⊆ (Finset.Icc 2 (k / 2)).biUnion 𝓕₂_t := by
      intro F hF
      have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF).1
      have hge2 : 2 ≤ (HF F).card := (mem_filter.mp hF).2
      have h2le : 2 * (HF F).card ≤ k := by have := hF_card_eq F hF_𝓕; omega
      exact mem_biUnion.mpr ⟨(HF F).card, mem_Icc.mpr ⟨hge2, by omega⟩, mem_filter.mpr ⟨hF, rfl⟩⟩
    have hslice : ∀ t ∈ Finset.Icc 2 (k / 2), (𝓕₂_t t).card ≤ m.choose t * r.choose (k - 2 * t) := by
      intro t ht
      have h2t : 2 * t ≤ k := by have := (mem_Icc.mp ht).2; omega
      let f : Finset α → Finset (Finset α) × Finset α := fun F => (HF F, F ∩ R)
      have hmaps : (𝓕₂_t t).image f ⊆ ℋ.powersetCard t ×ˢ R.powersetCard (k - 2 * t) := by
        intro p hp
        obtain ⟨F, hF, rfl⟩ := mem_image.mp hp
        have hF₂ : F ∈ 𝓕₂ := (mem_filter.mp hF).1
        have hFt : (HF F).card = t := (mem_filter.mp hF).2
        have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF₂).1
        have hFR : (F ∩ R).card = k - 2 * t := by have := hF_card_eq F hF_𝓕; omega
        exact mem_product.mpr ⟨mem_powersetCard.mpr ⟨filter_subset _ _, hFt⟩,
          mem_powersetCard.mpr ⟨inter_subset_right, hFR⟩⟩
      have hinj : Set.InjOn f (𝓕₂_t t : Set (Finset α)) := by
        intro F₁ hF₁ F₂ hF₂ hEq
        have hF₁_𝓕 : F₁ ∈ 𝓕 := (mem_filter.mp (mem_filter.mp hF₁).1).1
        have hF₂_𝓕 : F₂ ∈ 𝓕 := (mem_filter.mp (mem_filter.mp hF₂).1).1
        have h1 : HF F₁ = HF F₂ := congrArg Prod.fst hEq
        have h2 : F₁ ∩ R = F₂ ∩ R := congrArg Prod.snd hEq
        rw [hF_decomp F₁ hF₁_𝓕, hF_decomp F₂ hF₂_𝓕, h1, h2]
      calc (𝓕₂_t t).card
          = ((𝓕₂_t t).image f).card := (card_image_of_injOn hinj).symm
        _ ≤ (ℋ.powersetCard t ×ˢ R.powersetCard (k - 2 * t)).card := card_le_card hmaps
        _ = m.choose t * r.choose (k - 2 * t) := by
            rw [card_product, card_powersetCard, card_powersetCard]
    have h2_mem : 2 ∈ Finset.Icc 2 (k / 2) := mem_Icc.mpr ⟨le_rfl, by omega⟩
    have hsplit : Finset.Icc 2 (k / 2) = insert 2 (Finset.Icc 3 (k / 2)) := by
      ext t; simp only [mem_Icc, mem_insert]; omega
    have h2_not_mem : 2 ∉ Finset.Icc 3 (k / 2) := by simp
    calc 𝓕₂.card
        ≤ ((Finset.Icc 2 (k / 2)).biUnion 𝓕₂_t).card := card_le_card hcov₂
      _ ≤ ∑ t ∈ Finset.Icc 2 (k / 2), (𝓕₂_t t).card := card_biUnion_le
      _ ≤ ∑ t ∈ Finset.Icc 2 (k / 2), m.choose t * r.choose (k - 2 * t) := sum_le_sum hslice
      _ = m.choose 2 * r.choose (k - 4) +
            ∑ t ∈ Finset.Icc 3 (k / 2), m.choose t * r.choose (k - 2 * t) := by
          rw [hsplit, sum_insert h2_not_mem]
      _ ≤ m.choose 2 * r.choose (k - 4) + ∑ _t ∈ Finset.Icc 3 (k / 2), V.card ^ (k - 3) := by
          refine Nat.add_le_add_left (sum_le_sum fun t ht => ?_) _
          have ht3 : 3 ≤ t := (mem_Icc.mp ht).1
          have h2t : 2 * t ≤ k := by have := (mem_Icc.mp ht).2; omega
          calc m.choose t * r.choose (k - 2 * t)
              ≤ m ^ t * r ^ (k - 2 * t) := Nat.mul_le_mul (choose_le_pow _ _) (choose_le_pow _ _)
            _ ≤ V.card ^ t * V.card ^ (k - 2 * t) :=
                Nat.mul_le_mul (Nat.pow_le_pow_left hm_le _) (Nat.pow_le_pow_left hr_le _)
            _ = V.card ^ (t + (k - 2 * t)) := (pow_add _ _ _).symm
            _ ≤ V.card ^ (k - 3) := Nat.pow_le_pow_right hVpos (by omega)
      _ ≤ m.choose 2 * r.choose (k - 4) + k * V.card ^ (k - 3) := by
          refine Nat.add_le_add_left ?_ _
          rw [sum_const, smul_eq_mul]
          refine Nat.mul_le_mul_right _ ?_
          rw [Nat.card_Icc]; omega
  -- =========================================================================
  -- PART 3: Exclusive sets `U E` and shared bound on `𝓕₁`
  -- =========================================================================
  let 𝓛 (E : Finset α) : Finset (Finset α) := (𝓕₁.filter (fun F => E ⊆ F)).image (fun F => F \ E)
  have h𝓛_mem : ∀ E ∈ ℋ, ∀ S ∈ 𝓛 E, S ⊆ R ∧ S.card = k - 2 ∧ Disjoint S E ∧ S ∪ E ∈ 𝓕₁ := by
    intro E hE S hS
    obtain ⟨F, hF, rfl⟩ := mem_image.mp hS
    obtain ⟨hF₁, hEF⟩ := mem_filter.mp hF
    have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF₁).1
    have hHF1 : (HF F).card = 1 := (mem_filter.mp hF₁).2
    have hHF_eq : HF F = {E} := by
      have hE_in : E ∈ HF F := mem_filter.mpr ⟨hE, hEF⟩
      exact (eq_singleton_iff_unique_mem.mpr ⟨hE_in, fun E' hE' => by
        obtain ⟨a, ha⟩ := card_eq_one.mp hHF1
        rw [ha, mem_singleton] at hE_in hE'
        exact hE'.trans hE_in.symm⟩)
    have hFE_eq : F \ E = F ∩ R := by
      have hdecomp := hF_decomp F hF_𝓕
      rw [hHF_eq, singleton_biUnion, id_eq] at hdecomp
      have hdisj := hF_disj F hF_𝓕
      rw [hHF_eq, singleton_biUnion, id_eq] at hdisj
      conv_lhs => rw [hdecomp]
      exact union_sdiff_cancel_left hdisj
    have hcard_S : (F \ E).card = k - 2 := by
      rw [card_sdiff_of_subset hEF, hunif F hF_𝓕, hℋ_unif E hE]
    refine ⟨by rw [hFE_eq]; exact inter_subset_right, hcard_S, disjoint_sdiff_self_left, ?_⟩
    rwa [sdiff_union_of_subset hEF]
  have h𝓛_sub_link : ∀ E ∈ ℋ, 𝓛 E ⊆ link 𝓕 E := by
    intro E hE S hS
    obtain ⟨_, _, hdisj, hSE₁⟩ := h𝓛_mem E hE S hS
    exact mem_link.mpr ⟨hdisj, (mem_filter.mp hSE₁).1⟩
  have h𝓛_cross : ∀ E₁ ∈ ℋ, ∀ E₂ ∈ ℋ, E₁ ≠ E₂ →
      ∀ S₁ ∈ 𝓛 E₁, ∀ S₂ ∈ 𝓛 E₂, (S₁ ∩ S₂).card ≠ 1 := by
    intro E₁ hE₁ E₂ hE₂ hne S₁ hS₁ S₂ hS₂
    obtain ⟨hS₁R, _, _, hSE₁⟩ := h𝓛_mem E₁ hE₁ S₁ hS₁
    obtain ⟨hS₂R, _, _, hSE₂⟩ := h𝓛_mem E₂ hE₂ S₂ hS₂
    have hF₁_𝓕 : S₁ ∪ E₁ ∈ 𝓕 := (mem_filter.mp hSE₁).1
    have hF₂_𝓕 : S₂ ∪ E₂ ∈ 𝓕 := (mem_filter.mp hSE₂).1
    have hd12 : Disjoint E₁ E₂ := hℋ_pw hE₁ hE₂ hne
    have hdS₁E₂ : Disjoint S₁ E₂ := by
      rw [Finset.disjoint_left]; intro x hxS hxE
      exact (mem_sdiff.mp (hS₁R hxS)).2 (mem_biUnion.mpr ⟨E₂, hE₂, hxE⟩)
    have hdE₁S₂ : Disjoint E₁ S₂ := by
      rw [Finset.disjoint_left]; intro x hxE hxS
      exact (mem_sdiff.mp (hS₂R hxS)).2 (mem_biUnion.mpr ⟨E₁, hE₁, hxE⟩)
    have hinter : (S₁ ∪ E₁) ∩ (S₂ ∪ E₂) = S₁ ∩ S₂ := by
      ext x
      simp only [mem_inter, mem_union]
      constructor
      · rintro ⟨hxS₁ | hxE₁, hxS₂ | hxE₂⟩
        · exact ⟨hxS₁, hxS₂⟩
        · exact (Finset.disjoint_left.mp hdS₁E₂ hxS₁ hxE₂).elim
        · exact (Finset.disjoint_left.mp hdE₁S₂ hxE₁ hxS₂).elim
        · exact (Finset.disjoint_left.mp hd12 hxE₁ hxE₂).elim
      · rintro ⟨hxS₁, hxS₂⟩
        exact ⟨Or.inl hxS₁, Or.inl hxS₂⟩
    rw [← hinter]
    exact hAvoid _ hF₁_𝓕 _ hF₂_𝓕
  -- Shared vertices `W` and exclusive vertices `U E`
  let W : Finset α := R.filter (fun x => 2 ≤ (ℋ.filter (fun E => ∃ S ∈ 𝓛 E, x ∈ S)).card)
  let U (E : Finset α) : Finset α := (R \ W).filter (fun x => ∃ S ∈ 𝓛 E, x ∈ S)
  have hU_sub : ∀ E ∈ ℋ, U E ⊆ R := fun E _ => (filter_subset _ _).trans sdiff_subset
  have hU_pw : Set.Pairwise (ℋ : Set (Finset α)) (fun E₁ E₂ => Disjoint (U E₁) (U E₂)) := by
    intro E₁ hE₁ E₂ hE₂ hne
    rw [Finset.disjoint_left]
    intro x hx₁ hx₂
    obtain ⟨hxRW, hex₁⟩ := mem_filter.mp hx₁
    obtain ⟨_, hex₂⟩ := mem_filter.mp hx₂
    have hxR : x ∈ R := (mem_sdiff.mp hxRW).1
    have hxnotW : x ∉ W := (mem_sdiff.mp hxRW).2
    have hsub2 : ({E₁, E₂} : Finset (Finset α)) ⊆ ℋ.filter (fun E => ∃ S ∈ 𝓛 E, x ∈ S) := by
      intro E hE
      rcases mem_insert.mp hE with rfl | h
      · exact mem_filter.mpr ⟨hE₁, hex₁⟩
      · rw [mem_singleton.mp h]; exact mem_filter.mpr ⟨hE₂, hex₂⟩
    have hge2 : 2 ≤ (ℋ.filter (fun E => ∃ S ∈ 𝓛 E, x ∈ S)).card := by
      calc 2 = ({E₁, E₂} : Finset (Finset α)).card := (card_pair hne).symm
        _ ≤ (ℋ.filter (fun E => ∃ S ∈ 𝓛 E, x ∈ S)).card := card_le_card hsub2
    exact hxnotW (mem_filter.mpr ⟨hxR, hge2⟩)
  -- Split `𝓕₁` into `𝓕₁_excl` (disjoint from `W`) and `𝓕₁_sh` (meets `W`)
  let 𝓕₁_excl : Finset (Finset α) := 𝓕₁.filter (fun F => Disjoint F W)
  let 𝓕₁_sh : Finset (Finset α) := 𝓕₁.filter (fun F => (F ∩ W).Nonempty)
  have h𝓕₁_split : 𝓕₁.card ≤ 𝓕₁_excl.card + 𝓕₁_sh.card := by
    have hsub : 𝓕₁ ⊆ 𝓕₁_excl ∪ 𝓕₁_sh := by
      intro F hF
      by_cases h : Disjoint F W
      · exact mem_union_left _ (mem_filter.mpr ⟨hF, h⟩)
      · exact mem_union_right _ (mem_filter.mpr ⟨hF, not_disjoint_iff_nonempty_inter.mp h⟩)
    exact (card_le_card hsub).trans (card_union_le _ _)
  -- Bound `𝓕₁_excl.card ≤ ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))`
  have h𝓕₁_excl_le : 𝓕₁_excl.card ≤
      ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2)) := by
    have hcov : 𝓕₁_excl ⊆ ℋ.biUnion (fun E => 𝓕₁_excl.filter (fun F => E ⊆ F)) := by
      intro F hF
      have hF₁ : F ∈ 𝓕₁ := (mem_filter.mp hF).1
      have hHF1 : (HF F).card = 1 := (mem_filter.mp hF₁).2
      obtain ⟨E, hE⟩ := card_pos.mp (by omega : 0 < (HF F).card)
      obtain ⟨hEℋ, hEF⟩ := mem_filter.mp hE
      exact mem_biUnion.mpr ⟨E, hEℋ, mem_filter.mpr ⟨hF, hEF⟩⟩
    calc 𝓕₁_excl.card
        ≤ (ℋ.biUnion (fun E => 𝓕₁_excl.filter (fun F => E ⊆ F))).card := card_le_card hcov
      _ ≤ ∑ E ∈ ℋ, (𝓕₁_excl.filter (fun F => E ⊆ F)).card := card_biUnion_le
      _ ≤ ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2)) := by
          refine sum_le_sum (fun E hE => ?_)
          have hcard_img : (𝓕₁_excl.filter (fun F => E ⊆ F)).card =
              (link 𝓕₁_excl E).card := card_link_eq.symm
          rw [hcard_img]
          refine le_min ?_ ?_
          · exact card_le_card (link_mono ((filter_subset _ _).trans (filter_subset _ _)))
          · have hsubU : link 𝓕₁_excl E ⊆ (U E).powersetCard (k - 2) := by
              intro S hS
              obtain ⟨hdisj, hSE⟩ := mem_link.mp hS
              obtain ⟨hSE₁, hSE_disjW⟩ := mem_filter.mp hSE
              have hS_𝓛 : S ∈ 𝓛 E := by
                refine mem_image.mpr ⟨S ∪ E, mem_filter.mpr ⟨hSE₁, subset_union_right⟩, ?_⟩
                exact union_sdiff_cancel_right hdisj
              obtain ⟨hSR, hScard, _, _⟩ := h𝓛_mem E hE S hS_𝓛
              refine mem_powersetCard.mpr ⟨fun x hxS => ?_, hScard⟩
              have hxnotW : x ∉ W :=
                Finset.disjoint_left.mp hSE_disjW (mem_union_left E hxS)
              exact mem_filter.mpr ⟨mem_sdiff.mpr ⟨hSR hxS, hxnotW⟩, ⟨S, hS_𝓛, hxS⟩⟩
            calc (link 𝓕₁_excl E).card
                ≤ ((U E).powersetCard (k - 2)).card := card_le_card hsubU
              _ = (U E).card.choose (k - 2) := card_powersetCard _ _
  -- Bound `𝓕₁_sh.card ≤ 2 * k ^ 3 * V.card ^ (k - 3)`
  have h𝓕₁_sh_le : 𝓕₁_sh.card ≤ 2 * k ^ 3 * V.card ^ (k - 3) := by
    -- Helper: for any 2-set `P ⊆ R`, `{F ∈ 𝓕₁ | P ⊆ F}.card ≤ k ^ 2 * V.card ^ (k - 4)`
    have hpair_le : ∀ P : Finset α, P ⊆ R → P.card = 2 →
        (𝓕₁.filter (fun F => P ⊆ F)).card ≤ k ^ 2 * V.card ^ (k - 4) := by
      intro P hPR hPcard
      have hP_not_ℋ : P ∉ ℋ := by
        intro hPℋ
        obtain ⟨p, hp⟩ := card_pos.mp (by omega : 0 < P.card)
        exact (mem_sdiff.mp (hPR hp)).2 (mem_biUnion.mpr ⟨P, hPℋ, hp⟩)
      have hnotK : ¬ IsKernel 𝓕 P (k + 1) := by
        intro hkern
        apply hP_not_ℋ
        simp only [ℋ, kernels, mem_filter, mem_powersetCard]
        exact ⟨⟨hPR.trans sdiff_subset, hPcard⟩, hkern⟩
      obtain ⟨Z, hZdisj, hZcard, hZcov⟩ :=
        exists_cover_of_not_isKernel hunif (by omega) (by omega) hnotK
      have hcovZ : 𝓕₁.filter (fun F => P ⊆ F) ⊆
          Z.biUnion (fun z => 𝓕₁.filter (fun F => insert z P ⊆ F)) := by
        intro F hF
        obtain ⟨hF₁, hPF⟩ := mem_filter.mp hF
        obtain ⟨z, hzZ, hzF⟩ := hZcov F (mem_filter.mp hF₁).1 hPF
        exact mem_biUnion.mpr ⟨z, hzZ, mem_filter.mpr ⟨hF₁, hzF⟩⟩
      have hperZ : ∀ z ∈ Z, (𝓕₁.filter (fun F => insert z P ⊆ F)).card ≤ V.card ^ (k - 4) := by
        intro z hzZ
        have hz_not_P : z ∉ P := Finset.disjoint_left.mp hZdisj hzZ
        by_cases hzVH : z ∈ VH
        · -- `z` belongs to a unique `E_z ∈ ℋ`
          obtain ⟨E_z, hEzℋ, hzEz⟩ := mem_biUnion.mp hzVH
          have hmaps : (𝓕₁.filter (fun F => insert z P ⊆ F)).image (fun F => (F ∩ R) \ P) ⊆
              R.powersetCard (k - 4) := by
            intro T hT
            obtain ⟨F, hF, rfl⟩ := mem_image.mp hT
            obtain ⟨hF₁, hzPF⟩ := mem_filter.mp hF
            have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF₁).1
            have hPF : P ⊆ F := (subset_insert z P).trans hzPF
            have hPR_sub : P ⊆ F ∩ R := subset_inter hPF hPR
            have hFR_card : (F ∩ R).card = k - 2 := by
              have h1 := hF_card_eq F hF_𝓕
              have h2 := (mem_filter.mp hF₁).2
              omega
            refine mem_powersetCard.mpr ⟨sdiff_subset.trans inter_subset_right, ?_⟩
            rw [card_sdiff_of_subset hPR_sub, hFR_card, hPcard]; omega
          have hinj : Set.InjOn (fun F => (F ∩ R) \ P)
              ((𝓕₁.filter (fun F => insert z P ⊆ F)) : Set (Finset α)) := by
            intro F₁ hF₁ F₂ hF₂ hEq
            dsimp only at hEq
            obtain ⟨hF₁₁, hzPF₁⟩ := mem_filter.mp hF₁
            obtain ⟨hF₂₁, hzPF₂⟩ := mem_filter.mp hF₂
            have hF₁_𝓕 : F₁ ∈ 𝓕 := (mem_filter.mp hF₁₁).1
            have hF₂_𝓕 : F₂ ∈ 𝓕 := (mem_filter.mp hF₂₁).1
            -- Both `F₁` and `F₂` contain `E_z`, hence `HF F₁ = {E_z} = HF F₂`
            have hHF_eq : ∀ F ∈ 𝓕₁, insert z P ⊆ F → HF F = {E_z} := by
              intro F hF₁' hzPF'
              have hF' : F ∈ 𝓕 := (mem_filter.mp hF₁').1
              have hzF : z ∈ F := hzPF' (mem_insert_self z P)
              have hEzF : E_z ⊆ F := by
                rcases hblock F hF' E_z hEzℋ with h | hdisj
                · exact h
                · exact (Finset.disjoint_left.mp hdisj hzF hzEz).elim
              have hEz_in : E_z ∈ HF F := mem_filter.mpr ⟨hEzℋ, hEzF⟩
              obtain ⟨a, ha⟩ := card_eq_one.mp (mem_filter.mp hF₁').2
              have : a = E_z := by rw [ha, mem_singleton] at hEz_in; exact hEz_in.symm
              rw [ha, this]
            have hP_sub₁ : P ⊆ F₁ ∩ R := subset_inter ((subset_insert z P).trans hzPF₁) hPR
            have hP_sub₂ : P ⊆ F₂ ∩ R := subset_inter ((subset_insert z P).trans hzPF₂) hPR
            have hR_eq : F₁ ∩ R = F₂ ∩ R := by
              rw [← sdiff_union_of_subset hP_sub₁, hEq, sdiff_union_of_subset hP_sub₂]
            rw [hF_decomp F₁ hF₁_𝓕, hF_decomp F₂ hF₂_𝓕,
                hHF_eq F₁ hF₁₁ hzPF₁, hHF_eq F₂ hF₂₁ hzPF₂, hR_eq]
          calc (𝓕₁.filter (fun F => insert z P ⊆ F)).card
              = ((𝓕₁.filter (fun F => insert z P ⊆ F)).image (fun F => (F ∩ R) \ P)).card :=
                (card_image_of_injOn hinj).symm
            _ ≤ (R.powersetCard (k - 4)).card := card_le_card hmaps
            _ = r.choose (k - 4) := card_powersetCard _ _
            _ ≤ r ^ (k - 4) := choose_le_pow _ _
            _ ≤ V.card ^ (k - 4) := Nat.pow_le_pow_left hr_le _
        · -- `z ∉ VH`: so `insert z P ⊆ F ∩ R`, impossible if `k = 4`, else `(HF F, (F ∩ R) \ insert z P)`
          by_cases hk4 : k = 4
          · have hempty : 𝓕₁.filter (fun F => insert z P ⊆ F) = ∅ := by
              ext F; simp only [notMem_empty, iff_false]; intro hF
              obtain ⟨hF₁, hzPF⟩ := mem_filter.mp hF
              have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF₁).1
              have hzP_sub : insert z P ⊆ F ∩ R := by
                refine subset_inter hzPF (insert_subset ?_ hPR)
                exact mem_sdiff.mpr ⟨hV F hF_𝓕 (hzPF (mem_insert_self z P)), hzVH⟩
              have hcard_ins : (insert z P).card = 3 := by
                rw [card_insert_of_notMem hz_not_P, hPcard]
              have hFR_card : (F ∩ R).card = 2 := by
                have h1 := hF_card_eq F hF_𝓕
                have h2 := (mem_filter.mp hF₁).2
                omega
              have hle := card_le_card hzP_sub
              omega
            rw [hempty, card_empty]; exact Nat.zero_le _
          · have hk5 : 5 ≤ k := by omega
            let g : Finset α → Finset (Finset α) × Finset α :=
              fun F => (HF F, (F ∩ R) \ insert z P)
            have hmaps : (𝓕₁.filter (fun F => insert z P ⊆ F)).image g ⊆
                ℋ.powersetCard 1 ×ˢ R.powersetCard (k - 5) := by
              intro p hp
              obtain ⟨F, hF, rfl⟩ := mem_image.mp hp
              obtain ⟨hF₁, hzPF⟩ := mem_filter.mp hF
              have hF_𝓕 : F ∈ 𝓕 := (mem_filter.mp hF₁).1
              have hzP_sub : insert z P ⊆ F ∩ R := by
                refine subset_inter hzPF (insert_subset ?_ hPR)
                exact mem_sdiff.mpr ⟨hV F hF_𝓕 (hzPF (mem_insert_self z P)), hzVH⟩
              have hcard_ins : (insert z P).card = 3 := by
                rw [card_insert_of_notMem hz_not_P, hPcard]
              have hFR_card : (F ∩ R).card = k - 2 := by
                have h1 := hF_card_eq F hF_𝓕
                have h2 := (mem_filter.mp hF₁).2
                omega
              refine mem_product.mpr ⟨mem_powersetCard.mpr ⟨filter_subset _ _, (mem_filter.mp hF₁).2⟩,
                mem_powersetCard.mpr ⟨sdiff_subset.trans inter_subset_right, ?_⟩⟩
              rw [card_sdiff_of_subset hzP_sub, hFR_card, hcard_ins]; omega
            have hinj : Set.InjOn g ((𝓕₁.filter (fun F => insert z P ⊆ F)) : Set (Finset α)) := by
              intro F₁ hF₁ F₂ hF₂ hEq
              obtain ⟨hF₁₁, hzPF₁⟩ := mem_filter.mp hF₁
              obtain ⟨hF₂₁, hzPF₂⟩ := mem_filter.mp hF₂
              have hF₁_𝓕 : F₁ ∈ 𝓕 := (mem_filter.mp hF₁₁).1
              have hF₂_𝓕 : F₂ ∈ 𝓕 := (mem_filter.mp hF₂₁).1
              have h1 : HF F₁ = HF F₂ := congrArg Prod.fst hEq
              have h2 : (F₁ ∩ R) \ insert z P = (F₂ ∩ R) \ insert z P := congrArg Prod.snd hEq
              have hzP_sub₁ : insert z P ⊆ F₁ ∩ R := subset_inter hzPF₁
                (insert_subset (mem_sdiff.mpr ⟨hV F₁ hF₁_𝓕 (hzPF₁ (mem_insert_self z P)), hzVH⟩) hPR)
              have hzP_sub₂ : insert z P ⊆ F₂ ∩ R := subset_inter hzPF₂
                (insert_subset (mem_sdiff.mpr ⟨hV F₂ hF₂_𝓕 (hzPF₂ (mem_insert_self z P)), hzVH⟩) hPR)
              have hR_eq : F₁ ∩ R = F₂ ∩ R := by
                rw [← sdiff_union_of_subset hzP_sub₁, h2, sdiff_union_of_subset hzP_sub₂]
              rw [hF_decomp F₁ hF₁_𝓕, hF_decomp F₂ hF₂_𝓕, h1, hR_eq]
            calc (𝓕₁.filter (fun F => insert z P ⊆ F)).card
                = ((𝓕₁.filter (fun F => insert z P ⊆ F)).image g).card :=
                  (card_image_of_injOn hinj).symm
              _ ≤ (ℋ.powersetCard 1 ×ˢ R.powersetCard (k - 5)).card := card_le_card hmaps
              _ = m.choose 1 * r.choose (k - 5) := by
                  rw [card_product, card_powersetCard, card_powersetCard]
              _ ≤ V.card * V.card ^ (k - 5) := by
                  rw [Nat.choose_one_right]
                  exact Nat.mul_le_mul hm_le ((choose_le_pow _ _).trans (Nat.pow_le_pow_left hr_le _))
              _ = V.card ^ (k - 4) := by
                  have hsub : k - 4 = (k - 5) + 1 := by omega
                  rw [hsub, pow_succ']
      calc (𝓕₁.filter (fun F => P ⊆ F)).card
          ≤ (Z.biUnion (fun z => 𝓕₁.filter (fun F => insert z P ⊆ F))).card := card_le_card hcovZ
        _ ≤ ∑ z ∈ Z, (𝓕₁.filter (fun F => insert z P ⊆ F)).card := card_biUnion_le
        _ ≤ ∑ _z ∈ Z, V.card ^ (k - 4) := sum_le_sum hperZ
        _ = Z.card * V.card ^ (k - 4) := by simp
        _ ≤ k ^ 2 * V.card ^ (k - 4) := by
            refine Nat.mul_le_mul_right _ ?_
            have : Z.card ≤ k * (k - 2) := by simpa [hPcard] using hZcard
            have : k * (k - 2) ≤ k * k := Nat.mul_le_mul_left k (Nat.sub_le k 2)
            nlinarith
    -- Now bound `𝓕₁_sh` by summing over `x ∈ W`
    have hcovW : 𝓕₁_sh ⊆ W.biUnion (fun x => 𝓕₁.filter (fun F => x ∈ F)) := by
      intro F hF
      obtain ⟨hF₁, ⟨x, hx⟩⟩ := mem_filter.mp hF
      obtain ⟨hxF, hxW⟩ := mem_inter.mp hx
      exact mem_biUnion.mpr ⟨x, hxW, mem_filter.mpr ⟨hF₁, hxF⟩⟩
    have hperW : ∀ x ∈ W, (𝓕₁.filter (fun F => x ∈ F)).card ≤ 2 * k ^ 3 * V.card ^ (k - 4) := by
      intro x hxW
      obtain ⟨hxR, hxge2⟩ := mem_filter.mp hxW
      obtain ⟨E₁, hE₁, E₂, hE₂, hne12⟩ := one_lt_card.mp (by omega : 1 < (ℋ.filter (fun E => ∃ S ∈ 𝓛 E, x ∈ S)).card)
      obtain ⟨hE₁ℋ, S₁, hS₁, hxS₁⟩ := mem_filter.mp hE₁
      obtain ⟨hE₂ℋ, S₂, hS₂, hxS₂⟩ := mem_filter.mp hE₂
      let Y : Finset α := (S₁ ∪ S₂).erase x
      have hY_card : Y.card ≤ 2 * k := by
        have h1 := (h𝓛_mem E₁ hE₁ℋ S₁ hS₁).2.1
        have h2 := (h𝓛_mem E₂ hE₂ℋ S₂ hS₂).2.1
        calc Y.card ≤ (S₁ ∪ S₂).card := card_le_card (erase_subset _ _)
          _ ≤ S₁.card + S₂.card := card_union_le _ _
          _ ≤ 2 * k := by omega
      have hcovY : 𝓕₁.filter (fun F => x ∈ F) ⊆ Y.biUnion (fun y => 𝓕₁.filter (fun F => {x, y} ⊆ F)) := by
        intro F hF
        obtain ⟨hF₁, hxF⟩ := mem_filter.mp hF
        obtain ⟨E, hE⟩ := card_pos.mp (by have := (mem_filter.mp hF₁).2; omega : 0 < (HF F).card)
        obtain ⟨hEℋ, hEF⟩ := mem_filter.mp hE
        have hxnotE : x ∉ E := fun hxE => (mem_sdiff.mp hxR).2 (mem_biUnion.mpr ⟨E, hEℋ, hxE⟩)
        let S := F \ E
        have hS_𝓛 : S ∈ 𝓛 E := mem_image.mpr ⟨F, mem_filter.mpr ⟨hF₁, hEF⟩, rfl⟩
        have hxS : x ∈ S := mem_sdiff.mpr ⟨hxF, hxnotE⟩
        have hex_y : ∃ y ∈ Y, y ∈ S := by
          by_cases hEE₁ : E = E₁
          · have hne : E ≠ E₂ := by rw [hEE₁]; exact hne12
            have hne1 := h𝓛_cross E hEℋ E₂ hE₂ℋ hne S hS_𝓛 S₂ hS₂
            have hx_in : x ∈ S ∩ S₂ := mem_inter.mpr ⟨hxS, hxS₂⟩
            have hgt1 : 1 < (S ∩ S₂).card := by
              have := card_pos.mpr ⟨x, hx_in⟩; omega
            obtain ⟨y, hy_in, hy_ne⟩ := exists_mem_ne hgt1 x
            exact ⟨y, mem_erase.mpr ⟨hy_ne, mem_union_right S₁ (mem_inter.mp hy_in).2⟩, (mem_inter.mp hy_in).1⟩
          · have hne1 := h𝓛_cross E hEℋ E₁ hE₁ℋ hEE₁ S hS_𝓛 S₁ hS₁
            have hx_in : x ∈ S ∩ S₁ := mem_inter.mpr ⟨hxS, hxS₁⟩
            have hgt1 : 1 < (S ∩ S₁).card := by
              have := card_pos.mpr ⟨x, hx_in⟩; omega
            obtain ⟨y, hy_in, hy_ne⟩ := exists_mem_ne hgt1 x
            exact ⟨y, mem_erase.mpr ⟨hy_ne, mem_union_left S₂ (mem_inter.mp hy_in).2⟩, (mem_inter.mp hy_in).1⟩
        obtain ⟨y, hyY, hyS⟩ := hex_y
        have hyF : y ∈ F := sdiff_subset hyS
        exact mem_biUnion.mpr ⟨y, hyY, mem_filter.mpr ⟨hF₁, insert_subset hxF (singleton_subset_iff.mpr hyF)⟩⟩
      calc (𝓕₁.filter (fun F => x ∈ F)).card
          ≤ (Y.biUnion (fun y => 𝓕₁.filter (fun F => {x, y} ⊆ F))).card := card_le_card hcovY
        _ ≤ ∑ y ∈ Y, (𝓕₁.filter (fun F => {x, y} ⊆ F)).card := card_biUnion_le
        _ ≤ ∑ _y ∈ Y, (k ^ 2 * V.card ^ (k - 4)) := by
            refine sum_le_sum (fun y hyY => ?_)
            have hyx : y ≠ x := (mem_erase.mp hyY).1
            have hyR : y ∈ R := by
              rcases mem_union.mp (mem_erase.mp hyY).2 with hy1 | hy2
              · exact (h𝓛_mem E₁ hE₁ℋ S₁ hS₁).1 hy1
              · exact (h𝓛_mem E₂ hE₂ℋ S₂ hS₂).1 hy2
            have hP_sub : ({x, y} : Finset α) ⊆ R := insert_subset hxR (singleton_subset_iff.mpr hyR)
            have hP_card : ({x, y} : Finset α).card = 2 := card_pair hyx.symm
            exact hpair_le {x, y} hP_sub hP_card
        _ = Y.card * (k ^ 2 * V.card ^ (k - 4)) := by simp
        _ ≤ (2 * k) * (k ^ 2 * V.card ^ (k - 4)) := Nat.mul_le_mul_right _ hY_card
        _ = 2 * k ^ 3 * V.card ^ (k - 4) := by ring
    calc 𝓕₁_sh.card
        ≤ (W.biUnion (fun x => 𝓕₁.filter (fun F => x ∈ F))).card := card_le_card hcovW
      _ ≤ ∑ x ∈ W, (𝓕₁.filter (fun F => x ∈ F)).card := card_biUnion_le
      _ ≤ ∑ _x ∈ W, (2 * k ^ 3 * V.card ^ (k - 4)) := sum_le_sum hperW
      _ = W.card * (2 * k ^ 3 * V.card ^ (k - 4)) := by simp
      _ ≤ V.card * (2 * k ^ 3 * V.card ^ (k - 4)) :=
          Nat.mul_le_mul_right _ ((card_le_card (filter_subset _ _)).trans hr_le)
      _ = 2 * k ^ 3 * V.card ^ (k - 3) := by
          have hexp : k - 3 = (k - 4) + 1 := by omega
          rw [hexp, pow_succ']; ring
  -- =========================================================================
  -- Combine all three parts!
  -- =========================================================================
  refine ⟨U, hU_sub, hU_pw, ?_⟩
  have h𝓕₁_le : 𝓕₁.card ≤
      (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) +
      2 * k ^ 3 * V.card ^ (k - 3) :=
    h𝓕₁_split.trans (Nat.add_le_add h𝓕₁_excl_le h𝓕₁_sh_le)
  calc 𝓕.card
      ≤ 𝓕₀.card + 𝓕₁.card + 𝓕₂.card := hpart
    _ ≤ C₁ * V.card ^ (k - 3) +
        ((∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) + 2 * k ^ 3 * V.card ^ (k - 3)) +
        (m.choose 2 * r.choose (k - 4) + k * V.card ^ (k - 3)) :=
        Nat.add_le_add (Nat.add_le_add h𝓕₀_le h𝓕₁_le) h𝓕₂_le
    _ = (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) +
        m.choose 2 * r.choose (k - 4) +
        (C₁ + 2 * k ^ 3 + k) * V.card ^ (k - 3) := by ring

/-- Universal Coarse Bound: for every `k ≥ 4`, there is a constant `D` such that EVERY
`k`-uniform 1-avoiding family `𝓕` on ANY ground set `V` satisfies `𝓕.card ≤ D * V.card ^ (k - 2)`. -/
theorem universal_coarse_bound.{u} (k : ℕ) (hk : 4 ≤ k) :
    ∃ D : ℕ, ∀ {α : Type u} [DecidableEq α] (V : Finset α) (𝓕 : Finset (Finset α)),
      𝓕.IsUniform k → AvoidsOne 𝓕 → OnGround 𝓕 V →
      𝓕.card ≤ D * V.card ^ (k - 2) := by
  obtain ⟨C_err, hdec⟩ := decomposition_bound.{u} k hk
  refine ⟨C_err + 2, ?_⟩
  intro α _ V 𝓕 hunif hAvoid hV
  by_cases hV0 : V.card = 0
  · have h𝓕0 : 𝓕.card = 0 := by
      rw [card_eq_zero]
      ext F; simp only [notMem_empty, iff_false]; intro hF
      have := hunif F hF; have := card_le_card (hV F hF); omega
    rw [h𝓕0]; exact Nat.zero_le _
  have hVpos : 1 ≤ V.card := by omega
  obtain ⟨U, hU_sub, hU_pw, hbound⟩ := hdec V 𝓕 hunif hAvoid hV
  let ℋ := kernels 𝓕 V 2 (k + 1)
  let R := V \ ℋ.biUnion id
  have hr_le : R.card ≤ V.card := card_le_card sdiff_subset
  have hm_le : ℋ.card ≤ V.card := by
    have hVH_sub : ℋ.biUnion id ⊆ V := biUnion_subset.mpr (fun E hE => kernels_onGround E hE)
    have hℋ_pw : Set.Pairwise (ℋ : Set (Finset α)) Disjoint :=
      kernels_two_pairwise_disjoint hunif hAvoid (by omega)
    have hVH_card : (ℋ.biUnion id).card = 2 * ℋ.card := by
      rw [card_biUnion (t := id) (fun E₁ hE₁ E₂ hE₂ hne => hℋ_pw hE₁ hE₂ hne)]
      calc ∑ E ∈ ℋ, E.card = ∑ _E ∈ ℋ, 2 := sum_congr rfl (fun E hE => kernels_isUniform E hE)
        _ = 2 * ℋ.card := by simp [mul_comm]
    have := card_le_card hVH_sub
    omega
  have hsumU_le : ∑ E ∈ ℋ, (U E).card ≤ R.card := by
    rw [← card_biUnion hU_pw]
    exact card_le_card (biUnion_subset.mpr hU_sub)
  have hterm1 : ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2)) ≤ V.card ^ (k - 2) := by
    calc ∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))
        ≤ ∑ E ∈ ℋ, (U E).card.choose (k - 2) := sum_le_sum (fun _ _ => min_le_right _ _)
      _ ≤ (∑ E ∈ ℋ, (U E).card).choose (k - 2) := sum_choose_le_choose_sum _ _ (by omega)
      _ ≤ R.card.choose (k - 2) := Nat.choose_le_choose _ hsumU_le
      _ ≤ R.card ^ (k - 2) := choose_le_pow _ _
      _ ≤ V.card ^ (k - 2) := Nat.pow_le_pow_left hr_le _
  have hterm2 : ℋ.card.choose 2 * R.card.choose (k - 4) ≤ V.card ^ (k - 2) := by
    calc ℋ.card.choose 2 * R.card.choose (k - 4)
        ≤ ℋ.card ^ 2 * R.card ^ (k - 4) := Nat.mul_le_mul (choose_le_pow _ _) (choose_le_pow _ _)
      _ ≤ V.card ^ 2 * V.card ^ (k - 4) :=
          Nat.mul_le_mul (Nat.pow_le_pow_left hm_le _) (Nat.pow_le_pow_left hr_le _)
      _ = V.card ^ (2 + (k - 4)) := (pow_add _ _ _).symm
      _ = V.card ^ (k - 2) := by congr 1; omega
  have hterm3 : C_err * V.card ^ (k - 3) ≤ C_err * V.card ^ (k - 2) :=
    Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hVpos (by omega))
  calc 𝓕.card
      ≤ (∑ E ∈ ℋ, min (link 𝓕 E).card ((U E).card.choose (k - 2))) +
        ℋ.card.choose 2 * R.card.choose (k - 4) +
        C_err * V.card ^ (k - 3) := hbound
    _ ≤ V.card ^ (k - 2) + V.card ^ (k - 2) + C_err * V.card ^ (k - 2) :=
        Nat.add_le_add (Nat.add_le_add hterm1 hterm2) hterm3
    _ = (C_err + 2) * V.card ^ (k - 2) := by ring

end Erdos702
