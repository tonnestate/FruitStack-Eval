module

public import Erdos702.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Max
public import Mathlib.Tactic

/-!
# Matching, Vertex Cover, and Kernel Lemmas for Erdős Problem #702

This module establishes the core $\Delta$-system / sunflower-kernel machinery:
1. Vertex covers for uniform families without an $s$-matching (`exists_vertexCover_of_not_hasMatching`).
2. Core exclusion for $(k+1)$-kernels of 1-avoiding families (`card_inter_ne_one_of_isKernel`,
   `kernels_avoidsOne`).
3. Greedy matching lifting from $r$-element kernels to smaller sets
   (`hasMatching_link_of_kernels_matching`).
4. Bounded link size for subfamilies avoiding all $S$-kernels above `K`
   (`card_link_le_of_no_kernels`).
-/

@[expose] public section

open Finset

namespace Erdos702

variable {α : Type*} [DecidableEq α]

/-- If `𝒢` is `r`-uniform (`r ≥ 1`) and has no `s`-matching (`s ≥ 1`), then there is a vertex
cover `U` of size at most `(s - 1) * r` intersecting every `G ∈ 𝒢`. -/
lemma exists_vertexCover_of_not_hasMatching {𝒢 : Finset (Finset α)} {r s : ℕ}
    (hunif : 𝒢.IsUniform r) (hr : 1 ≤ r) (hs : 1 ≤ s) (hno : ¬ HasMatching 𝒢 s) :
    ∃ U : Finset α, U.card ≤ (s - 1) * r ∧ ∀ G ∈ 𝒢, ∃ x ∈ U, x ∈ G := by
  classical
  let matchings : Finset (Finset (Finset α)) :=
    𝒢.powerset.filter (fun 𝓜 => Set.Pairwise (𝓜 : Set (Finset α)) Disjoint)
  have hne : matchings.Nonempty := by
    refine ⟨∅, mem_filter.mpr ⟨mem_powerset.mpr (empty_subset _), by simp⟩⟩
  obtain ⟨𝓜, h𝓜_mem, h𝓜_max⟩ := exists_max_image matchings Finset.card hne
  obtain ⟨h𝓜_sub, h𝓜_pw⟩ := mem_filter.mp h𝓜_mem
  rw [mem_powerset] at h𝓜_sub
  have h𝓜_lt : 𝓜.card < s := by
    by_contra hge
    push Not at hge
    exact hno (hasMatching_mono subset_rfl hge ⟨𝓜, h𝓜_sub, rfl, h𝓜_pw⟩)
  refine ⟨𝓜.biUnion id, ?_, ?_⟩
  · calc (𝓜.biUnion id).card
        ≤ ∑ M ∈ 𝓜, M.card := card_biUnion_le
      _ = ∑ _M ∈ 𝓜, r := sum_congr rfl (fun M hM => hunif M (h𝓜_sub hM))
      _ = 𝓜.card * r := by simp
      _ ≤ (s - 1) * r := Nat.mul_le_mul_right r (by omega)
  · intro G hG
    by_contra hno_hit
    push Not at hno_hit
    have hdisj : ∀ M ∈ 𝓜, Disjoint G M := by
      intro M hM
      rw [Finset.disjoint_left]
      intro x hxG hxM
      exact hno_hit x (mem_biUnion.mpr ⟨M, hM, hxM⟩) hxG
    have hG_not_mem : G ∉ 𝓜 := by
      intro hG𝓜
      have hG_empty : G = ∅ := disjoint_self.mp (hdisj G hG𝓜)
      have := hunif G hG
      rw [hG_empty, card_empty] at this
      omega
    have hpw' : Set.Pairwise ((insert G 𝓜 : Finset (Finset α)) : Set (Finset α)) Disjoint := by
      rw [coe_insert]
      refine Set.pairwise_insert.mpr ⟨h𝓜_pw, fun M hM _ => ?_⟩
      exact ⟨hdisj M hM, (hdisj M hM).symm⟩
    have hmem' : insert G 𝓜 ∈ matchings := by
      refine mem_filter.mpr ⟨mem_powerset.mpr (insert_subset hG h𝓜_sub), hpw'⟩
    have hle := h𝓜_max (insert G 𝓜) hmem'
    rw [card_insert_of_notMem hG_not_mem] at hle
    omega

/-- In a `k`-uniform family `𝓕`, if `K.card < k` and `K` is not an `s`-kernel (`s ≥ 1`), then
there is a set `U` disjoint from `K` of size `≤ (s - 1) * (k - K.card)` meeting `F \ K` for
every `F ∈ 𝓕` with `K ⊆ F`. -/
lemma exists_cover_of_not_isKernel {𝓕 : Finset (Finset α)} {K : Finset α} {k s : ℕ}
    (hunif : 𝓕.IsUniform k) (hK : K.card < k) (hs : 1 ≤ s) (hno : ¬ IsKernel 𝓕 K s) :
    ∃ U : Finset α, Disjoint U K ∧ U.card ≤ (s - 1) * (k - K.card) ∧
      ∀ F ∈ 𝓕, K ⊆ F → ∃ x ∈ U, insert x K ⊆ F := by
  obtain ⟨U, hUcard, hUhit⟩ :=
    exists_vertexCover_of_not_hasMatching (link_isUniform hunif) (by omega) hs hno
  refine ⟨U \ K, disjoint_sdiff_self_left, (card_le_card sdiff_subset).trans hUcard, ?_⟩
  intro F hF hKF
  have hmem : F \ K ∈ link 𝓕 K :=
    mem_link.mpr ⟨disjoint_sdiff_self_left, by rwa [sdiff_union_of_subset hKF]⟩
  obtain ⟨x, hxU, hxFK⟩ := hUhit (F \ K) hmem
  rw [mem_sdiff] at hxFK
  refine ⟨x, mem_sdiff.mpr ⟨hxU, hxFK.2⟩, insert_subset hxFK.1 hKF⟩

/-- Covering a subfamily's link `link 𝓕₀ K` by a vertex cover `U` disjoint from `K`. -/
lemma card_link_le_sum_insert {𝓕₀ : Finset (Finset α)} {K U : Finset α}
    (hcover : ∀ F ∈ 𝓕₀, K ⊆ F → ∃ x ∈ U, insert x K ⊆ F) :
    (link 𝓕₀ K).card ≤ ∑ x ∈ U, (link 𝓕₀ (insert x K)).card := by
  rw [card_link_eq]
  have hsub : 𝓕₀.filter (fun F => K ⊆ F) ⊆ U.biUnion (fun x => 𝓕₀.filter (fun F => insert x K ⊆ F)) := by
    intro F hF
    rw [mem_filter] at hF
    obtain ⟨x, hxU, hxF⟩ := hcover F hF.1 hF.2
    exact mem_biUnion.mpr ⟨x, hxU, mem_filter.mpr ⟨hF.1, hxF⟩⟩
  calc (𝓕₀.filter (fun F => K ⊆ F)).card
      ≤ (U.biUnion (fun x => 𝓕₀.filter (fun F => insert x K ⊆ F))).card := card_le_card hsub
    _ ≤ ∑ x ∈ U, (𝓕₀.filter (fun F => insert x K ⊆ F)).card := card_biUnion_le
    _ = ∑ x ∈ U, (link 𝓕₀ (insert x K)).card := sum_congr rfl (fun _ _ => card_link_eq.symm)

/-- Any `s`-kernel with `s ≥ 2` of a `k`-uniform family has cardinality strictly less than `k`. -/
lemma card_lt_of_isKernel {𝓕 : Finset (Finset α)} {K : Finset α} {k s : ℕ}
    (hunif : 𝓕.IsUniform k) (hs : 2 ≤ s) (hK : IsKernel 𝓕 K s) : K.card < k := by
  by_contra hge
  push Not at hge
  obtain ⟨𝓜, h𝓜_sub, h𝓜_card, _⟩ := hK
  have hsub_empty : 𝓜 ⊆ {∅} := by
    intro P hP
    rw [mem_singleton]
    have hPc := link_isUniform hunif P (h𝓜_sub hP)
    rw [Nat.sub_eq_zero_of_le hge] at hPc
    exact card_eq_zero.mp hPc
  have hle : 𝓜.card ≤ 1 := (card_le_card hsub_empty).trans (by simp)
  omega

/-- Key Lemma 1a: If `K` is a `(k+1)`-kernel of a `k`-uniform 1-avoiding family `𝓕`,
then every set `A ∈ 𝓕` satisfies `(A ∩ K).card ≠ 1`. -/
lemma card_inter_ne_one_of_isKernel {𝓕 : Finset (Finset α)} {K A : Finset α} {k : ℕ}
    (hAvoid : AvoidsOne 𝓕) (hA_card : A.card ≤ k) (hA : A ∈ 𝓕) (hK : IsKernel 𝓕 K (k + 1)) :
    (A ∩ K).card ≠ 1 := by
  obtain ⟨𝓜, h𝓜_sub, h𝓜_card, h𝓜_pw⟩ := hK
  -- Find a petal `P ∈ 𝓜` disjoint from `A`
  have hex : ∃ P ∈ 𝓜, Disjoint A P := by
    by_contra hall
    push Not at hall
    have hhit : ∀ P ∈ 𝓜, (A ∩ P).Nonempty := fun P hP => not_disjoint_iff_nonempty_inter.mp (hall P hP)
    have hsum : 𝓜.card ≤ (𝓜.biUnion (fun P => A ∩ P)).card := by
      rw [card_biUnion]
      · calc 𝓜.card = ∑ _P ∈ 𝓜, 1 := by simp
          _ ≤ ∑ P ∈ 𝓜, (A ∩ P).card := sum_le_sum (fun P hP => card_pos.mpr (hhit P hP))
      · intro P₁ hP₁ P₂ hP₂ hne
        exact (h𝓜_pw hP₁ hP₂ hne).mono inter_subset_right inter_subset_right
    have hleA : (𝓜.biUnion (fun P => A ∩ P)).card ≤ A.card :=
      card_le_card (biUnion_subset.mpr (fun _ _ => inter_subset_left))
    omega
  obtain ⟨P, hP𝓜, hdisjAP⟩ := hex
  obtain ⟨_, hPK_mem⟩ := mem_link.mp (h𝓜_sub hP𝓜)
  have hinter : A ∩ (P ∪ K) = A ∩ K := by
    rw [inter_union_distrib_left, Finset.disjoint_iff_inter_eq_empty.mp hdisjAP, empty_union]
  rw [← hinter]
  exact hAvoid A hA (P ∪ K) hPK_mem

/-- Key Lemma 1b: No singleton `{x}` can be a `2`-kernel (hence not a `(k+1)`-kernel)
of a 1-avoiding family `𝓕`. -/
lemma card_ne_one_of_isKernel {𝓕 : Finset (Finset α)} {K : Finset α} {s : ℕ}
    (hAvoid : AvoidsOne 𝓕) (hs : 2 ≤ s) (hK : IsKernel 𝓕 K s) : K.card ≠ 1 := by
  intro hK1
  obtain ⟨𝓜, h𝓜_sub, h𝓜_card, h𝓜_pw⟩ := hK
  have h1lt : 1 < 𝓜.card := by omega
  obtain ⟨P₁, hP₁, P₂, hP₂, hne⟩ := one_lt_card.mp h1lt
  obtain ⟨hd₁, hmem₁⟩ := mem_link.mp (h𝓜_sub hP₁)
  obtain ⟨hd₂, hmem₂⟩ := mem_link.mp (h𝓜_sub hP₂)
  have hd12 : Disjoint P₁ P₂ := h𝓜_pw hP₁ hP₂ hne
  have hinter : (P₁ ∪ K) ∩ (P₂ ∪ K) = K := by
    ext x
    simp only [mem_inter, mem_union]
    constructor
    · rintro ⟨hx₁ | hxK, hx₂ | hxK'⟩
      · exact (Finset.disjoint_left.mp hd12 hx₁ hx₂).elim
      · exact hxK'
      · exact hxK
      · exact hxK
    · intro hxK
      exact ⟨Or.inr hxK, Or.inr hxK⟩
  have hbad := hAvoid (P₁ ∪ K) hmem₁ (P₂ ∪ K) hmem₂
  rw [hinter] at hbad
  exact hbad hK1

lemma not_isKernel_singleton {𝓕 : Finset (Finset α)} {x : α} {s : ℕ}
    (hAvoid : AvoidsOne 𝓕) (hs : 2 ≤ s) : ¬ IsKernel 𝓕 {x} s := by
  intro hK
  exact card_ne_one_of_isKernel hAvoid hs hK (card_singleton x)

/-- Key Lemma 1c: Any two `(k+1)`-kernels of a `k`-uniform 1-avoiding family do not intersect
in size `1`. -/
lemma card_inter_ne_one_of_isKernel_isKernel {𝓕 : Finset (Finset α)} {K₁ K₂ : Finset α} {k : ℕ}
    (hunif : 𝓕.IsUniform k) (hAvoid : AvoidsOne 𝓕) (hk : 1 ≤ k)
    (hK₁ : IsKernel 𝓕 K₁ (k + 1)) (hK₂ : IsKernel 𝓕 K₂ (k + 1)) :
    (K₁ ∩ K₂).card ≠ 1 := by
  have hK₂_lt : K₂.card < k := card_lt_of_isKernel hunif (by omega) hK₂
  obtain ⟨𝓜, h𝓜_sub, h𝓜_card, h𝓜_pw⟩ := hK₁
  -- Find a petal `P ∈ 𝓜` disjoint from `K₂`
  have hex : ∃ P ∈ 𝓜, Disjoint K₂ P := by
    by_contra hall
    push Not at hall
    have hhit : ∀ P ∈ 𝓜, (K₂ ∩ P).Nonempty := fun P hP => not_disjoint_iff_nonempty_inter.mp (hall P hP)
    have hsum : 𝓜.card ≤ (𝓜.biUnion (fun P => K₂ ∩ P)).card := by
      rw [card_biUnion]
      · calc 𝓜.card = ∑ _P ∈ 𝓜, 1 := by simp
          _ ≤ ∑ P ∈ 𝓜, (K₂ ∩ P).card := sum_le_sum (fun P hP => card_pos.mpr (hhit P hP))
      · intro P₁ hP₁ P₂ hP₂ hne
        exact (h𝓜_pw hP₁ hP₂ hne).mono inter_subset_right inter_subset_right
    have hle : (𝓜.biUnion (fun P => K₂ ∩ P)).card ≤ K₂.card :=
      card_le_card (biUnion_subset.mpr (fun _ _ => inter_subset_left))
    omega
  obtain ⟨P, hP𝓜, hdisj⟩ := hex
  obtain ⟨_, hPK₁_mem⟩ := mem_link.mp (h𝓜_sub hP𝓜)
  have hinter : (P ∪ K₁) ∩ K₂ = K₁ ∩ K₂ := by
    rw [union_inter_distrib_right, Finset.disjoint_iff_inter_eq_empty.mp hdisj.symm, empty_union]
  rw [← hinter]
  exact card_inter_ne_one_of_isKernel hAvoid (hunif _ hPK₁_mem).le hPK₁_mem hK₂

/-- `kernels 𝓕 V r s` is `r`-uniform, supported on `V`, and (for `s ≥ k + 1`) 1-avoiding. -/
lemma kernels_isUniform {𝓕 : Finset (Finset α)} {V : Finset α} {r s : ℕ} :
    (kernels 𝓕 V r s).IsUniform r := by
  classical
  intro K hK
  simp only [kernels, mem_filter, mem_powersetCard] at hK
  exact hK.1.2

lemma kernels_onGround {𝓕 : Finset (Finset α)} {V : Finset α} {r s : ℕ} :
    OnGround (kernels 𝓕 V r s) V := by
  classical
  intro K hK
  simp only [kernels, mem_filter, mem_powersetCard] at hK
  exact hK.1.1

lemma kernels_avoidsOne {𝓕 : Finset (Finset α)} {V : Finset α} {k r s : ℕ}
    (hunif : 𝓕.IsUniform k) (hAvoid : AvoidsOne 𝓕) (hk : 1 ≤ k) (hs : k + 1 ≤ s) :
    AvoidsOne (kernels 𝓕 V r s) := by
  classical
  intro K₁ hK₁ K₂ hK₂
  simp only [kernels, mem_filter] at hK₁ hK₂
  exact card_inter_ne_one_of_isKernel_isKernel hunif hAvoid hk
    (hasMatching_mono subset_rfl hs hK₁.2) (hasMatching_mono subset_rfl hs hK₂.2)

/-- Helper: given `s` pairwise disjoint sets in `𝒢` and a forbidden vertex set `W` of size `< s`,
there exists a set `Q ∈ 𝒢` disjoint from `W`. -/
lemma exists_disjoint_of_hasMatching {𝒢 : Finset (Finset α)} {W : Finset α} {s : ℕ}
    (hM : HasMatching 𝒢 s) (hW : W.card < s) : ∃ Q ∈ 𝒢, Disjoint Q W := by
  obtain ⟨𝓜, h𝓜_sub, h𝓜_card, h𝓜_pw⟩ := hM
  by_contra hall
  push Not at hall
  have hhit : ∀ Q ∈ 𝓜, (W ∩ Q).Nonempty := fun Q hQ =>
    not_disjoint_iff_nonempty_inter.mp (fun h => hall Q (h𝓜_sub hQ) h.symm)
  have hsum : 𝓜.card ≤ (𝓜.biUnion (fun Q => W ∩ Q)).card := by
    rw [card_biUnion]
    · calc 𝓜.card = ∑ _Q ∈ 𝓜, 1 := by simp
        _ ≤ ∑ Q ∈ 𝓜, (W ∩ Q).card := sum_le_sum (fun Q hQ => card_pos.mpr (hhit Q hQ))
    · intro Q₁ hQ₁ Q₂ hQ₂ hne
      exact (h𝓜_pw hQ₁ hQ₂ hne).mono inter_subset_right inter_subset_right
  have hle : (𝓜.biUnion (fun Q => W ∩ Q)).card ≤ W.card :=
    card_le_card (biUnion_subset.mpr (fun _ _ => inter_subset_left))
  omega

/-- Greedy matching lifting (`Lemma D`): if `H` is a family of `r`-element `s`-kernels of a
`k`-uniform family `𝓕`, `E.card < k`, `M * k < s`, and `link H E` has an `M`-matching,
then `link 𝓕 E` also has an `M`-matching. -/
lemma hasMatching_link_of_kernels_matching {𝓕 H : Finset (Finset α)} {E : Finset α}
    {k r s M : ℕ} (hunif : 𝓕.IsUniform k) (hH_unif : H.IsUniform r)
    (hH_kern : ∀ K ∈ H, IsKernel 𝓕 K s) (hEk : E.card < k) (hs : M * k < s)
    (hHM : HasMatching (link H E) M) : HasMatching (link 𝓕 E) M := by
  obtain ⟨𝓓, h𝓓_sub, h𝓓_card, h𝓓_pw⟩ := hHM
  -- Order `𝓓` as a list `L` of length `M` with no duplicates
  let L : List (Finset α) := 𝓓.toList
  have hL_nodup : L.Nodup := Finset.nodup_toList 𝓓
  have hL_len : L.length = M := by rw [Finset.length_toList, h𝓓_card]
  have hL_mem : ∀ D ∈ L, D ∈ 𝓓 := fun D hD => Finset.mem_toList.mp hD
  -- Total vertices in `𝓓`
  let W₀ : Finset α := 𝓓.biUnion id
  have hW₀_card : W₀.card ≤ M * (r - E.card) := by
    calc W₀.card ≤ ∑ D ∈ 𝓓, D.card := card_biUnion_le
      _ = ∑ _D ∈ 𝓓, (r - E.card) := sum_congr rfl (fun D hD => link_isUniform hH_unif D (h𝓓_sub hD))
      _ = M * (r - E.card) := by simp [h𝓓_card]
  -- Greedily choose `Q_i ∈ link 𝓕 (D_i ∪ E)` for each prefix of `L`
  have hbuild : ∀ (j : ℕ) (_hj : j ≤ M),
      ∃ (Q : Fin j → Finset α),
        (∀ i : Fin j, Q i ∈ link 𝓕 (L[i.1]'(by omega) ∪ E)) ∧
        (∀ i : Fin j, Disjoint (Q i) W₀) ∧
        (∀ i₁ i₂ : Fin j, i₁ ≠ i₂ → Disjoint (Q i₁) (Q i₂)) := by
    intro j hj
    induction j with
    | zero => exact ⟨fun i => i.elim0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩
    | succ j ih =>
      obtain ⟨Q, hQ_mem, hQ_W₀, hQ_pw⟩ := ih (by omega)
      let D_j := L[j]'(by omega)
      have hDj_mem : D_j ∈ 𝓓 := hL_mem D_j (List.getElem_mem _)
      have hDj_link : D_j ∈ link H E := h𝓓_sub hDj_mem
      have hDjE_H : D_j ∪ E ∈ H := (mem_link.mp hDj_link).2
      have hDjE_card : (D_j ∪ E).card = r := hH_unif _ hDjE_H
      have hkern : IsKernel 𝓕 (D_j ∪ E) s := hH_kern _ hDjE_H
      let W : Finset α := W₀ ∪ (Finset.univ : Finset (Fin j)).biUnion Q
      have hW_card : W.card < s := by
        have hQ_sum : ((Finset.univ : Finset (Fin j)).biUnion Q).card ≤ j * (k - r) := by
          calc ((Finset.univ : Finset (Fin j)).biUnion Q).card
              ≤ ∑ i : Fin j, (Q i).card := card_biUnion_le
            _ = ∑ _i : Fin j, (k - r) := by
                refine sum_congr rfl (fun i _ => ?_)
                have hQi := link_isUniform hunif (Q i) (hQ_mem i)
                have hDiE_H : L[i.1]'(by omega) ∪ E ∈ H :=
                  (mem_link.mp (h𝓓_sub (hL_mem _ (List.getElem_mem _)))).2
                rw [hH_unif _ hDiE_H] at hQi
                exact hQi
            _ = j * (k - r) := by simp
        have hr_le : r ≤ k := by
          by_contra hgt
          push Not at hgt
          have h2s : 2 ≤ s := by
            have hM1 : 1 ≤ M := by omega
            have hk1 : 1 ≤ k := by omega
            nlinarith
          have hlt := card_lt_of_isKernel hunif h2s hkern
          rw [hDjE_card] at hlt
          omega
        calc W.card ≤ W₀.card + ((Finset.univ : Finset (Fin j)).biUnion Q).card := card_union_le _ _
          _ ≤ M * (r - E.card) + j * (k - r) := Nat.add_le_add hW₀_card hQ_sum
          _ ≤ M * r + M * (k - r) := by
              have h1 : M * (r - E.card) ≤ M * r := Nat.mul_le_mul_left M (Nat.sub_le r _)
              have h2 : j * (k - r) ≤ M * (k - r) := Nat.mul_le_mul_right _ (by omega)
              omega
          _ = M * k := by rw [← Nat.mul_add, Nat.add_sub_of_le hr_le]
          _ < s := hs
      obtain ⟨Q_new, hQ_new_mem, hQ_new_disj⟩ := exists_disjoint_of_hasMatching hkern hW_card
      refine ⟨fun i => if h : i.1 < j then Q ⟨i.1, h⟩ else Q_new, ?_, ?_, ?_⟩
      · intro i
        by_cases h : i.1 < j
        · simp only [h, ↓reduceDIte]
          exact hQ_mem ⟨i.1, h⟩
        · simp only [h, ↓reduceDIte]
          have hi : i.1 = j := by omega
          simpa [D_j, hi] using hQ_new_mem
      · intro i
        by_cases h : i.1 < j
        · simp only [h, ↓reduceDIte]
          exact hQ_W₀ ⟨i.1, h⟩
        · simp only [h, ↓reduceDIte]
          exact hQ_new_disj.mono_right subset_union_left
      · intro i₁ i₂ hne
        by_cases h₁ : i₁.1 < j <;> by_cases h₂ : i₂.1 < j
        · simp only [h₁, h₂, ↓reduceDIte]
          exact hQ_pw ⟨i₁.1, h₁⟩ ⟨i₂.1, h₂⟩ (fun heq => hne (Fin.ext (by simpa using congrArg Fin.val heq)))
        · simp only [h₁, h₂, ↓reduceDIte]
          exact (hQ_new_disj.mono_right ((subset_biUnion_of_mem Q (mem_univ ⟨i₁.1, h₁⟩)).trans subset_union_right)).symm
        · simp only [h₁, h₂, ↓reduceDIte]
          exact hQ_new_disj.mono_right ((subset_biUnion_of_mem Q (mem_univ ⟨i₂.1, h₂⟩)).trans subset_union_right)
        · exfalso
          exact hne (Fin.ext (by omega))
  obtain ⟨Q, hQ_mem, hQ_W₀, hQ_pw⟩ := hbuild M le_rfl
  let f : Fin M → Finset α := fun i => L[i.1]'(by omega) ∪ Q i
  have hf_mem : ∀ i : Fin M, f i ∈ link 𝓕 E := by
    intro i
    have hDi_link : L[i.1]'(by omega) ∈ link H E := h𝓓_sub (hL_mem _ (List.getElem_mem _))
    obtain ⟨hdDiE, _⟩ := mem_link.mp hDi_link
    obtain ⟨hdQi, hQi_mem⟩ := mem_link.mp (hQ_mem i)
    rw [mem_link]
    refine ⟨Finset.disjoint_union_left.mpr ⟨hdDiE, hdQi.mono_right subset_union_right⟩, ?_⟩
    have heq : (L[i.1]'(by omega) ∪ Q i) ∪ E = Q i ∪ (L[i.1]'(by omega) ∪ E) := by
      ext x; simp only [mem_union]; tauto
    rw [heq]
    exact hQi_mem
  have hf_pw : ∀ i₁ i₂ : Fin M, i₁ ≠ i₂ → Disjoint (f i₁) (f i₂) := by
    intro i₁ i₂ hne
    have hD_ne : L[i₁.1]'(by omega) ≠ L[i₂.1]'(by omega) := by
      intro heq
      have := (List.Nodup.getElem_inj_iff hL_nodup).mp heq
      exact hne (Fin.ext this)
    have hDD : Disjoint (L[i₁.1]'(by omega)) (L[i₂.1]'(by omega)) :=
      h𝓓_pw (hL_mem _ (List.getElem_mem _)) (hL_mem _ (List.getElem_mem _)) hD_ne
    have hDQ : Disjoint (L[i₁.1]'(by omega)) (Q i₂) :=
      (hQ_W₀ i₂).symm.mono_left (subset_biUnion_of_mem id (hL_mem _ (List.getElem_mem _)))
    have hQD : Disjoint (Q i₁) (L[i₂.1]'(by omega)) :=
      (hQ_W₀ i₁).mono_right (subset_biUnion_of_mem id (hL_mem _ (List.getElem_mem _)))
    have hQQ : Disjoint (Q i₁) (Q i₂) := hQ_pw i₁ i₂ hne
    exact Finset.disjoint_union_left.mpr
      ⟨Finset.disjoint_union_right.mpr ⟨hDD, hDQ⟩,
       Finset.disjoint_union_right.mpr ⟨hQD, hQQ⟩⟩
  have hf_inj : Function.Injective f := by
    intro i₁ i₂ heq
    by_contra hne
    have hd := hf_pw i₁ i₂ hne
    rw [heq, disjoint_self] at hd
    have hcard := link_isUniform hunif (f i₂) (hf_mem i₂)
    rw [hd, Finset.bot_eq_empty, card_empty] at hcard
    omega
  refine ⟨Finset.univ.image f, ?_, ?_, ?_⟩
  · intro P hP
    obtain ⟨i, _, rfl⟩ := mem_image.mp hP
    exact hf_mem i
  · rw [card_image_of_injective _ hf_inj, card_fin]
  · intro P₁ hP₁ P₂ hP₂ hne
    obtain ⟨i₁, _, rfl⟩ := mem_image.mp (mem_coe.mp hP₁)
    obtain ⟨i₂, _, rfl⟩ := mem_image.mp (mem_coe.mp hP₂)
    exact hf_pw i₁ i₂ (fun h => hne (congrArg f h))

/-- No-heavy-extension bound (`Lemma 3`): if `𝓕₀ ⊆ 𝓕` (`𝓕` `k`-uniform) has the property that
no `K'` with `K ⊆ K'` and `K'.card < k` appearing inside any `F ∈ 𝓕₀` is an `S`-kernel of `𝓕`
(`S ≥ 1`), then `(link 𝓕₀ K).card ≤ (k * S) ^ (k - K.card)`. -/
lemma card_link_le_of_no_kernels {𝓕 𝓕₀ : Finset (Finset α)} {k S : ℕ}
    (hunif : 𝓕.IsUniform k) (hsub : 𝓕₀ ⊆ 𝓕) (hS : 1 ≤ S) :
    ∀ d (K : Finset α), k - K.card = d →
      (∀ K', K ⊆ K' → K'.card < k → (∃ F ∈ 𝓕₀, K' ⊆ F) → ¬ IsKernel 𝓕 K' S) →
      (link 𝓕₀ K).card ≤ (k * S) ^ d := by
  intro d
  induction d with
  | zero =>
    intro K hKd _
    have hsub_empty : link 𝓕₀ K ⊆ {∅} := by
      intro P hP
      rw [mem_singleton]
      have hPc := link_isUniform (fun F hF => hunif F (hsub hF)) P hP
      rw [hKd] at hPc
      exact card_eq_zero.mp hPc
    exact (card_le_card hsub_empty).trans (by simp)
  | succ d ih =>
    intro K hKd hno
    by_cases hempty : (link 𝓕₀ K).card = 0
    · rw [hempty]; exact Nat.zero_le _
    · have hne : (link 𝓕₀ K).Nonempty := card_pos.mp (Nat.pos_of_ne_zero hempty)
      obtain ⟨P, hP⟩ := hne
      have hF : ∃ F ∈ 𝓕₀, K ⊆ F := ⟨P ∪ K, (mem_link.mp hP).2, subset_union_right⟩
      have hKlt : K.card < k := by omega
      have hnotK : ¬ IsKernel 𝓕 K S := hno K subset_rfl hKlt hF
      obtain ⟨U, hUdisj, hUcard, hUcov⟩ := exists_cover_of_not_isKernel hunif hKlt hS hnotK
      have hcover0 : ∀ F ∈ 𝓕₀, K ⊆ F → ∃ x ∈ U, insert x K ⊆ F :=
        fun F hF₀ hKF => hUcov F (hsub hF₀) hKF
      calc (link 𝓕₀ K).card
          ≤ ∑ x ∈ U, (link 𝓕₀ (insert x K)).card := card_link_le_sum_insert hcover0
        _ ≤ ∑ _x ∈ U, (k * S) ^ d := by
            refine sum_le_sum (fun x hxU => ?_)
            have hx_not_K : x ∉ K := Finset.disjoint_left.mp hUdisj hxU
            apply ih (insert x K)
            · rw [card_insert_of_notMem hx_not_K]; omega
            · intro K' hK' hK'lt hF'
              exact hno K' ((subset_insert x K).trans hK') hK'lt hF'
        _ = U.card * (k * S) ^ d := by simp
        _ ≤ (k * S) * (k * S) ^ d := by
            refine Nat.mul_le_mul_right _ ?_
            have h1 : (S - 1) * (k - K.card) ≤ S * k :=
              Nat.mul_le_mul (Nat.sub_le S 1) (Nat.sub_le k _)
            linarith
        _ = (k * S) ^ (d + 1) := by rw [pow_succ']

/-- Immediate consequence for a subfamily `𝓕₀ ⊆ 𝓕` on ground set `V` containing no nonempty
`S`-kernels of `𝓕` (with `S ≥ 2`, `AvoidsOne 𝓕`): `𝓕₀.card ≤ (k * S) ^ k * V.card`. -/
lemma card_le_of_no_nonempty_kernels {𝓕 𝓕₀ : Finset (Finset α)} {V : Finset α} {k S : ℕ}
    (hunif : 𝓕.IsUniform k) (hsub : 𝓕₀ ⊆ 𝓕) (hV : OnGround 𝓕₀ V)
    (hk : 1 ≤ k) (hS : 1 ≤ S)
    (hno : ∀ K', K'.Nonempty → K'.card < k → (∃ F ∈ 𝓕₀, K' ⊆ F) → ¬ IsKernel 𝓕 K' S) :
    𝓕₀.card ≤ (k * S) ^ (k - 1) * V.card := by
  have hcover : 𝓕₀ ⊆ V.biUnion (fun x => 𝓕₀.filter (fun F => ({x} : Finset α) ⊆ F)) := by
    intro F hF
    have hFne : F.Nonempty := card_pos.mp (by rw [hunif F (hsub hF)]; omega)
    obtain ⟨x, hxF⟩ := hFne
    exact mem_biUnion.mpr ⟨x, hV F hF hxF, mem_filter.mpr ⟨hF, singleton_subset_iff.mpr hxF⟩⟩
  calc 𝓕₀.card
      ≤ (V.biUnion (fun x => 𝓕₀.filter (fun F => ({x} : Finset α) ⊆ F))).card := card_le_card hcover
    _ ≤ ∑ x ∈ V, (𝓕₀.filter (fun F => ({x} : Finset α) ⊆ F)).card := card_biUnion_le
    _ = ∑ x ∈ V, (link 𝓕₀ {x}).card := sum_congr rfl (fun _ _ => card_link_eq.symm)
    _ ≤ ∑ _x ∈ V, (k * S) ^ (k - 1) := by
        refine sum_le_sum (fun x _ => ?_)
        apply card_link_le_of_no_kernels hunif hsub (by omega) (k - 1) {x} (by simp)
        intro K' hK' hK'lt hF'
        exact hno K' (Nonempty.mono hK' (singleton_nonempty x)) hK'lt hF'
    _ = (k * S) ^ (k - 1) * V.card := by simp [mul_comm]

end Erdos702
