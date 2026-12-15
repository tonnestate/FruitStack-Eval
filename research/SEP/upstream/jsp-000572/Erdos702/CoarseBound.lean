module

public import Erdos702.Kernels
public import Mathlib.Data.Nat.Choose.Bounds

/-!
# Coarse Bounds and Matching Decomposition for Erdős Problem #702

This module proves:
1. `card_le_of_not_pair_matching`: any `t`-uniform (`t ≥ 4`) 1-avoiding family on `V` with no
   2-element `M`-kernel has size `≤ C(t, M) * |V| ^ (t - 3)` (with `O(|V|)` base cases for
   `t = 3` and `t = 4`).
2. Matching structure of the 2-element `(k+1)`-kernels `ℋ`, block property for every `F ∈ 𝓕`,
   shared-vertex bound `≤ 2 * k ^ 3 * n ^ (k - 3)`, and `𝓕_{≥2}` bound.
3. `universal_coarse_bound`: every `k`-uniform (`k ≥ 4`) 1-avoiding family on `V` satisfies
   `𝓕.card ≤ D(k) * |V| ^ (k - 2)` for all `|V|`.
-/

@[expose] public section

open Finset

namespace Erdos702

variable {α : Type*} [DecidableEq α]

/-- Elementary bound: `a.choose r ≤ a ^ r`. -/
lemma choose_le_pow (a r : ℕ) : a.choose r ≤ a ^ r := by
  have h1 : r.factorial * a.choose r ≤ a ^ r := by
    rw [← Nat.descFactorial_eq_factorial_mul_choose]
    exact Nat.descFactorial_le_pow a r
  have hpos : 0 < r.factorial := Nat.factorial_pos r
  exact (Nat.le_mul_of_pos_left _ hpos).trans h1

omit [DecidableEq α] in
/-- A 1-uniform family `𝒢` with no `M`-matching has cardinality strictly less than `M`. -/
lemma card_lt_of_isUniform_one_not_hasMatching {𝒢 : Finset (Finset α)} {M : ℕ}
    (hunif : 𝒢.IsUniform 1) (hno : ¬ HasMatching 𝒢 M) : 𝒢.card < M := by
  by_contra hge
  push Not at hge
  have hpw : Set.Pairwise (𝒢 : Set (Finset α)) Disjoint := by
    intro A hA B hB hne
    obtain ⟨a, rfl⟩ := card_eq_one.mp (hunif A hA)
    obtain ⟨b, rfl⟩ := card_eq_one.mp (hunif B hB)
    rw [disjoint_singleton]
    intro hab
    exact hne (congrArg singleton hab)
  exact hno (hasMatching_mono subset_rfl hge ⟨𝒢, subset_rfl, rfl, hpw⟩)

/-- Base case `t = 3` (link bound): in a 3-uniform 1-avoiding family `𝒜` with no 2-element
`M`-kernel, every vertex `x` has `(link 𝒜 {x}).card ≤ 2 * M`. -/
lemma card_link_singleton_le_of_three {𝒜 : Finset (Finset α)} {M : ℕ}
    (hunif : 𝒜.IsUniform 3) (hAvoid : AvoidsOne 𝒜)
    (hno2 : ∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝒜 E M) (x : α) :
    (link 𝒜 {x}).card ≤ 2 * M := by
  by_cases hempty : (link 𝒜 {x}).card = 0
  · rw [hempty]; exact Nat.zero_le _
  · obtain ⟨P₀, hP₀⟩ := card_pos.mp (Nat.pos_of_ne_zero hempty)
    have hP₀_card : P₀.card = 2 := by simpa using link_isUniform hunif P₀ hP₀
    obtain ⟨hP₀_disj, hP₀_mem⟩ := mem_link.mp hP₀
    have hcover : ∀ F ∈ 𝒜, {x} ⊆ F → ∃ y ∈ P₀, insert y {x} ⊆ F := by
      intro F hF hxF
      have hxF' : x ∈ F := singleton_subset_iff.mp hxF
      have hne1 : (F ∩ (P₀ ∪ {x})).card ≠ 1 := hAvoid F hF (P₀ ∪ {x}) hP₀_mem
      have hx_in : x ∈ F ∩ (P₀ ∪ {x}) := mem_inter.mpr ⟨hxF', mem_union_right P₀ (mem_singleton_self x)⟩
      have hgt1 : 1 < (F ∩ (P₀ ∪ {x})).card := by
        have hpos : 0 < (F ∩ (P₀ ∪ {x})).card := card_pos.mpr ⟨x, hx_in⟩
        omega
      obtain ⟨y, hy_in, hy_ne⟩ := exists_mem_ne hgt1 x
      have hyF : y ∈ F := (mem_inter.mp hy_in).1
      have hyP₀ : y ∈ P₀ := by
        rcases mem_union.mp (mem_inter.mp hy_in).2 with h | h
        · exact h
        · exact (hy_ne (mem_singleton.mp h)).elim
      exact ⟨y, hyP₀, insert_subset hyF hxF⟩
    calc (link 𝒜 {x}).card
        ≤ ∑ y ∈ P₀, (link 𝒜 (insert y {x})).card := card_link_le_sum_insert hcover
      _ ≤ ∑ _y ∈ P₀, M := by
          refine sum_le_sum (fun y hyP₀ => ?_)
          have hyx : y ≠ x := fun h =>
            Finset.disjoint_left.mp hP₀_disj hyP₀ (by rw [h]; exact mem_singleton_self x)
          have hpair : (insert y ({x} : Finset α)).card = 2 := by
            rw [card_insert_of_notMem (by simp [hyx]), card_singleton]
          have h1 : (link 𝒜 (insert y ({x} : Finset α))).IsUniform 1 := by
            have := link_isUniform hunif (K := insert y ({x} : Finset α))
            rw [hpair] at this
            exact this
          exact (card_lt_of_isUniform_one_not_hasMatching h1 (hno2 _ hpair)).le
      _ = P₀.card * M := by simp
      _ = 2 * M := by rw [hP₀_card]

/-- Base case `t = 3`: a 3-uniform 1-avoiding family on `V` with no 2-element `M`-kernel has
size `≤ 2 * M * V.card`. -/
lemma card_le_of_three_not_pair_matching {𝒜 : Finset (Finset α)} {V : Finset α} {M : ℕ}
    (hunif : 𝒜.IsUniform 3) (hAvoid : AvoidsOne 𝒜) (hV : OnGround 𝒜 V)
    (hno2 : ∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝒜 E M) :
    𝒜.card ≤ 2 * M * V.card := by
  have hcover : 𝒜 ⊆ V.biUnion (fun x => 𝒜.filter (fun A => {x} ⊆ A)) := by
    intro A hA
    obtain ⟨x, hxA⟩ := card_pos.mp (by rw [hunif A hA]; omega)
    exact mem_biUnion.mpr ⟨x, hV A hA hxA, mem_filter.mpr ⟨hA, singleton_subset_iff.mpr hxA⟩⟩
  calc 𝒜.card
      ≤ (V.biUnion (fun x => 𝒜.filter (fun A => {x} ⊆ A))).card := card_le_card hcover
    _ ≤ ∑ x ∈ V, (𝒜.filter (fun A => {x} ⊆ A)).card := card_biUnion_le
    _ = ∑ x ∈ V, (link 𝒜 {x}).card := sum_congr rfl (fun _ _ => card_link_eq.symm)
    _ ≤ ∑ _x ∈ V, (2 * M) := sum_le_sum (fun x _ => card_link_singleton_le_of_three hunif hAvoid hno2 x)
    _ = 2 * M * V.card := by simp [mul_comm]

/-- Base case `t = 4`: a 4-uniform 1-avoiding family on `V` with no 2-element `M`-kernel (`M ≥ 1`)
has size `≤ ((4 * (4 * M + 5)) ^ 3 + 6 * M) * V.card`. -/
lemma card_le_of_four_not_pair_matching {𝒜 : Finset (Finset α)} {V : Finset α} {M : ℕ}
    (hunif : 𝒜.IsUniform 4) (hAvoid : AvoidsOne 𝒜) (hV : OnGround 𝒜 V) (hM : 1 ≤ M)
    (hno2 : ∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝒜 E M) :
    𝒜.card ≤ ((4 * (4 * M + 5)) ^ 3 + 6 * M) * V.card := by
  classical
  let s₃ : ℕ := 4 * M + 5
  let 𝓣 : Finset (Finset α) := kernels 𝒜 V 3 s₃
  let 𝒜_no : Finset (Finset α) := 𝒜.filter (fun A => ∀ T ∈ 𝓣, ¬ T ⊆ A)
  let 𝒜_yes : Finset (Finset α) := 𝒜.filter (fun A => ∃ T ∈ 𝓣, T ⊆ A)
  have hpart : 𝒜.card ≤ 𝒜_no.card + 𝒜_yes.card := by
    have hsub : 𝒜 ⊆ 𝒜_no ∪ 𝒜_yes := by
      intro A hA
      by_cases h : ∃ T ∈ 𝓣, T ⊆ A
      · exact mem_union_right _ (mem_filter.mpr ⟨hA, h⟩)
      · push Not at h
        exact mem_union_left _ (mem_filter.mpr ⟨hA, h⟩)
    exact (card_le_card hsub).trans (card_union_le _ _)
  -- 1) Bound `𝒜_no`: contains no nonempty `s₃`-kernel of `𝒜`
  have hno_bound : 𝒜_no.card ≤ (4 * s₃) ^ 3 * V.card := by
    apply card_le_of_no_nonempty_kernels hunif (filter_subset _ _)
      (fun A hA => hV A (mem_filter.mp hA).1) (by omega) (by omega)
    rintro K' hK'ne hK'lt ⟨A, hA_no, hK'A⟩ hkern
    have hA_mem : A ∈ 𝒜 := (mem_filter.mp hA_no).1
    have hK'pos : 1 ≤ K'.card := card_pos.mpr hK'ne
    have hcases : K'.card = 1 ∨ K'.card = 2 ∨ K'.card = 3 := by omega
    rcases hcases with h1 | h2 | h3
    · exact card_ne_one_of_isKernel hAvoid (by omega) hkern h1
    · exact hno2 K' h2 (hasMatching_mono subset_rfl (by omega) hkern)
    · have hK'T : K' ∈ 𝓣 := by
        simp only [𝓣, kernels, mem_filter, mem_powersetCard]
        exact ⟨⟨hK'A.trans (hV A hA_mem), h3⟩, hkern⟩
      exact (mem_filter.mp hA_no).2 K' hK'T hK'A
  -- 2) Bound `𝒜_yes` via `𝓣`
  have h𝓣_unif : 𝓣.IsUniform 3 := kernels_isUniform
  have h𝓣_avoid : AvoidsOne 𝓣 := kernels_avoidsOne hunif hAvoid (by omega) (by omega)
  have h𝓣_no2 : ∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝓣 E M := by
    intro E hE hM_𝓣
    apply hno2 E hE
    exact hasMatching_link_of_kernels_matching hunif h𝓣_unif
      (fun K hK => (mem_filter.mp hK).2) (by omega) (by omega) hM_𝓣
  have hyes_bound : 𝒜_yes.card ≤ 6 * M * V.card := by
    let extOf (w : α) : Finset (Finset α) := 𝓣.filter (fun T => w ∉ T ∧ insert w T ∈ 𝒜)
    have hsub : 𝒜_yes ⊆ V.biUnion (fun w => (extOf w).image (insert w)) := by
      intro A hA
      obtain ⟨hA_mem, T, hT, hTA⟩ := mem_filter.mp hA
      have hcard_sdiff : (A \ T).card = 1 := by
        rw [card_sdiff_of_subset hTA, hunif A hA_mem, h𝓣_unif T hT]
      obtain ⟨w, hw⟩ := card_eq_one.mp hcard_sdiff
      have hw_sdiff : w ∈ A \ T := by rw [hw]; exact mem_singleton_self w
      have hwA : w ∈ A := (mem_sdiff.mp hw_sdiff).1
      have hwT : w ∉ T := (mem_sdiff.mp hw_sdiff).2
      have hA_eq : insert w T = A := by
        ext z
        simp only [mem_insert]
        constructor
        · rintro (rfl | hzT)
          · exact hwA
          · exact hTA hzT
        · intro hzA
          by_cases hzT : z ∈ T
          · exact Or.inr hzT
          · left
            have : z ∈ A \ T := mem_sdiff.mpr ⟨hzA, hzT⟩
            rw [hw, mem_singleton] at this
            exact this
      refine mem_biUnion.mpr ⟨w, hV A hA_mem hwA, mem_image.mpr ⟨T, ?_, hA_eq⟩⟩
      exact mem_filter.mpr ⟨hT, hwT, by rw [hA_eq]; exact hA_mem⟩
    have hext_le : ∀ w ∈ V, (extOf w).card ≤ 6 * M := by
      intro w _
      by_cases h0 : (extOf w).card = 0
      · rw [h0]; exact Nat.zero_le _
      · obtain ⟨T₀, hT₀⟩ := card_pos.mp (Nat.pos_of_ne_zero h0)
        obtain ⟨hT₀_mem, _, hT₀_ins⟩ := mem_filter.mp hT₀
        have hT₀_card : T₀.card = 3 := h𝓣_unif T₀ hT₀_mem
        have hcov : extOf w ⊆ T₀.biUnion (fun x => 𝓣.filter (fun T => {x} ⊆ T)) := by
          intro T hT
          obtain ⟨hT_mem, _, hT_ins⟩ := mem_filter.mp hT
          have hne1 : ((insert w T) ∩ (insert w T₀)).card ≠ 1 :=
            hAvoid _ hT_ins _ hT₀_ins
          have hw_in : w ∈ (insert w T) ∩ (insert w T₀) :=
            mem_inter.mpr ⟨mem_insert_self w T, mem_insert_self w T₀⟩
          have hgt1 : 1 < ((insert w T) ∩ (insert w T₀)).card := by
            have hpos : 0 < ((insert w T) ∩ (insert w T₀)).card := card_pos.mpr ⟨w, hw_in⟩
            omega
          obtain ⟨x, hx_in, hx_ne⟩ := exists_mem_ne hgt1 w
          have hxT : x ∈ T := by
            rcases mem_insert.mp (mem_inter.mp hx_in).1 with rfl | h
            · exact (hx_ne rfl).elim
            · exact h
          have hxT₀ : x ∈ T₀ := by
            rcases mem_insert.mp (mem_inter.mp hx_in).2 with rfl | h
            · exact (hx_ne rfl).elim
            · exact h
          exact mem_biUnion.mpr ⟨x, hxT₀, mem_filter.mpr ⟨hT_mem, singleton_subset_iff.mpr hxT⟩⟩
        calc (extOf w).card
            ≤ (T₀.biUnion (fun x => 𝓣.filter (fun T => {x} ⊆ T))).card := card_le_card hcov
          _ ≤ ∑ x ∈ T₀, (𝓣.filter (fun T => {x} ⊆ T)).card := card_biUnion_le
          _ = ∑ x ∈ T₀, (link 𝓣 {x}).card := sum_congr rfl (fun _ _ => card_link_eq.symm)
          _ ≤ ∑ _x ∈ T₀, (2 * M) :=
              sum_le_sum (fun x _ => card_link_singleton_le_of_three h𝓣_unif h𝓣_avoid h𝓣_no2 x)
          _ = T₀.card * (2 * M) := by simp
          _ = 6 * M := by rw [hT₀_card]; ring
    calc 𝒜_yes.card
        ≤ (V.biUnion (fun w => (extOf w).image (insert w))).card := card_le_card hsub
      _ ≤ ∑ w ∈ V, ((extOf w).image (insert w)).card := card_biUnion_le
      _ ≤ ∑ w ∈ V, (extOf w).card := sum_le_sum (fun w _ => card_image_le)
      _ ≤ ∑ _w ∈ V, (6 * M) := sum_le_sum hext_le
      _ = 6 * M * V.card := by simp [mul_comm]
  calc 𝒜.card ≤ 𝒜_no.card + 𝒜_yes.card := hpart
    _ ≤ (4 * s₃) ^ 3 * V.card + 6 * M * V.card := Nat.add_le_add hno_bound hyes_bound
    _ = ((4 * (4 * M + 5)) ^ 3 + 6 * M) * V.card := by ring

/-- Strong induction (`Step 2`): for every `t ≥ 4` and `M ≥ 1`, there is a constant `C` such that
every `t`-uniform 1-avoiding family `𝒜` on `V` with no 2-element `M`-kernel has size
`≤ C * V.card ^ (t - 3)`. -/
theorem card_le_of_not_pair_matching.{u} :
    ∀ t : ℕ, 4 ≤ t → ∀ M : ℕ, 1 ≤ M → ∃ C : ℕ, ∀ {α : Type u} [DecidableEq α]
      (V : Finset α) (𝒜 : Finset (Finset α)),
      𝒜.IsUniform t → AvoidsOne 𝒜 → OnGround 𝒜 V →
      (∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝒜 E M) →
      𝒜.card ≤ C * V.card ^ (t - 3) := by
  intro t
  induction t using Nat.strong_induction_on with
  | h t ih =>
    intro ht M hM
    by_cases ht4 : t = 4
    · subst ht4
      refine ⟨(4 * (4 * M + 5)) ^ 3 + 6 * M, ?_⟩
      intro α _ V 𝒜 hunif hAvoid hV hno2
      simpa using card_le_of_four_not_pair_matching hunif hAvoid hV hM hno2
    · have ht5 : 5 ≤ t := by omega
      -- Collect IH constants for `r ∈ {3, ..., t - 1}`
      have hC_r : ∀ r, 3 ≤ r → r < t → ∃ C : ℕ, ∀ {α : Type u} [DecidableEq α]
          (V : Finset α) (𝓑 : Finset (Finset α)),
          𝓑.IsUniform r → AvoidsOne 𝓑 → OnGround 𝓑 V →
          (∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝓑 E M) →
          𝓑.card ≤ C * V.card ^ (max 1 (r - 3)) := by
        intro r hr3 hrt
        by_cases hr3' : r = 3
        · subst hr3'
          refine ⟨2 * M, ?_⟩
          intro α _ V 𝓑 hunif hAvoid hV hno2
          simpa using card_le_of_three_not_pair_matching hunif hAvoid hV hno2
        · have hr4 : 4 ≤ r := by omega
          obtain ⟨C, hC⟩ := ih r hrt hr4 M hM
          refine ⟨C, ?_⟩
          intro α _ V 𝓑 hunif hAvoid hV hno2
          have hmax : max 1 (r - 3) = r - 3 := by omega
          rw [hmax]
          exact hC V 𝓑 hunif hAvoid hV hno2
      let Cfun : ∀ r, 3 ≤ r → r < t → ℕ := fun r h1 h2 => Classical.choose (hC_r r h1 h2)
      have hCfun : ∀ r (h1 : 3 ≤ r) (h2 : r < t) {α : Type u} [DecidableEq α]
          (V : Finset α) (𝓑 : Finset (Finset α)),
          𝓑.IsUniform r → AvoidsOne 𝓑 → OnGround 𝓑 V →
          (∀ E : Finset α, E.card = 2 → ¬ IsKernel 𝓑 E M) →
          𝓑.card ≤ Cfun r h1 h2 * V.card ^ (max 1 (r - 3)) :=
        fun r h1 h2 => Classical.choose_spec (hC_r r h1 h2)
      let s : ℕ := t * M + t + 1
      have hMs : M ≤ s := by dsimp [s]; nlinarith
      have hts : t + 1 ≤ s := by dsimp [s]; nlinarith
      have hMts : M * t < s := by dsimp [s]; nlinarith
      let C_tot : ℕ := (t * s) ^ (t - 1) +
        ∑ r ∈ Finset.Ico 3 t, (if h : 3 ≤ r ∧ r < t then Cfun r h.1 h.2 else 0) * (t * s) ^ t
      refine ⟨C_tot, ?_⟩
      intro α _ V 𝒜 hunif hAvoid hV hno2
      classical
      -- Handle `V = ∅` separately
      by_cases hV0 : V.card = 0
      · have h𝒜0 : 𝒜.card = 0 := by
          rw [card_eq_zero]
          ext A
          simp only [notMem_empty, iff_false]
          intro hA
          have hA_card := hunif A hA
          have hA_le := card_le_card (hV A hA)
          omega
        rw [h𝒜0]; exact Nat.zero_le _
      have hVpos : 1 ≤ V.card := by omega
      -- Define `H r = kernels 𝒜 V r s` for each `r`
      let H (r : ℕ) : Finset (Finset α) := kernels 𝒜 V r s
      let 𝒜_none : Finset (Finset α) :=
        𝒜.filter (fun A => ∀ r ∈ Finset.Ico 3 t, ∀ K ∈ H r, ¬ K ⊆ A)
      let 𝒜_max (r : ℕ) : Finset (Finset α) :=
        𝒜.filter (fun A => (∃ K ∈ H r, K ⊆ A) ∧ ∀ r' ∈ Finset.Ico (r + 1) t, ∀ K' ∈ H r', ¬ K' ⊆ A)
      have hmem_none : ∀ A, A ∈ 𝒜_none ↔ A ∈ 𝒜 ∧ ∀ r ∈ Finset.Ico 3 t, ∀ K ∈ H r, ¬ K ⊆ A :=
        fun A => by simp [𝒜_none]
      have hmem_max : ∀ r A, A ∈ 𝒜_max r ↔
          A ∈ 𝒜 ∧ (∃ K ∈ H r, K ⊆ A) ∧ ∀ r' ∈ Finset.Ico (r + 1) t, ∀ K' ∈ H r', ¬ K' ⊆ A :=
        fun r A => by simp [𝒜_max]
      -- Every `A ∈ 𝒜` lies in `𝒜_none` or `𝒜_max r` for some `r ∈ Ico 3 t`
      have hpart : 𝒜 ⊆ 𝒜_none ∪ (Finset.Ico 3 t).biUnion 𝒜_max := by
        intro A hA
        let R_A : Finset ℕ := (Finset.Ico 3 t).filter (fun r => ∃ K ∈ H r, K ⊆ A)
        by_cases hRA : R_A.Nonempty
        · refine mem_union_right _ ?_
          let r_max := R_A.max' hRA
          have hr_mem : r_max ∈ R_A := max'_mem R_A hRA
          obtain ⟨hr_ico, hK_ex⟩ := mem_filter.mp hr_mem
          refine mem_biUnion.mpr ⟨r_max, hr_ico, (hmem_max r_max A).mpr ⟨hA, hK_ex, ?_⟩⟩
          intro r' hr' K' hK' hK'A
          have hr'_in : r' ∈ R_A := mem_filter.mpr
            ⟨mem_Ico.mpr ⟨by have := (mem_Ico.mp hr_ico).1; have := (mem_Ico.mp hr').1; omega,
                          (mem_Ico.mp hr').2⟩, ⟨K', hK', hK'A⟩⟩
          have hle := le_max' R_A r' hr'_in
          have := (mem_Ico.mp hr').1
          omega
        · refine mem_union_left _ ((hmem_none A).mpr ⟨hA, ?_⟩)
          intro r hr K hK hKA
          exact hRA ⟨r, mem_filter.mpr ⟨hr, ⟨K, hK, hKA⟩⟩⟩
      -- Bound `𝒜_none`
      have hnone_le : 𝒜_none.card ≤ (t * s) ^ (t - 1) * V.card ^ (t - 3) := by
        have h1 : 𝒜_none.card ≤ (t * s) ^ (t - 1) * V.card := by
          apply card_le_of_no_nonempty_kernels hunif (fun A hA => ((hmem_none A).mp hA).1)
            (fun A hA => hV A ((hmem_none A).mp hA).1) (by omega) (by omega)
          rintro K' hK'ne hK'lt ⟨A, hA_none, hK'A⟩ hkern
          have hA_mem : A ∈ 𝒜 := ((hmem_none A).mp hA_none).1
          have hK'pos : 1 ≤ K'.card := card_pos.mpr hK'ne
          by_cases h1 : K'.card = 1
          · exact card_ne_one_of_isKernel hAvoid (by omega) hkern h1
          · by_cases h2 : K'.card = 2
            · exact hno2 K' h2 (hasMatching_mono subset_rfl hMs hkern)
            · have hr_ico : K'.card ∈ Finset.Ico 3 t := mem_Ico.mpr ⟨by omega, hK'lt⟩
              have hK'H : K' ∈ H K'.card := by
                simp only [H, kernels, mem_filter, mem_powersetCard]
                exact ⟨⟨hK'A.trans (hV A hA_mem), trivial⟩, hkern⟩
              exact ((hmem_none A).mp hA_none).2 K'.card hr_ico K' hK'H hK'A
        have hpow : V.card ≤ V.card ^ (t - 3) := by
          calc V.card = V.card ^ 1 := (pow_one _).symm
            _ ≤ V.card ^ (t - 3) := Nat.pow_le_pow_right hVpos (by omega)
        exact h1.trans (Nat.mul_le_mul_left _ hpow)
      -- Bound each `𝒜_max r` for `r ∈ Ico 3 t`
      have hmax_le : ∀ r ∈ Finset.Ico 3 t,
          (𝒜_max r).card ≤
            ((if h : 3 ≤ r ∧ r < t then Cfun r h.1 h.2 else 0) * (t * s) ^ t) * V.card ^ (t - 3) := by
        intro r hr_ico
        obtain ⟨hr3, hrt⟩ := mem_Ico.mp hr_ico
        simp only [hr3, hrt, and_self, ↓reduceDIte]
        -- Bound `(H r).card` via `hCfun`
        have hHr_card : (H r).card ≤ Cfun r hr3 hrt * V.card ^ (max 1 (r - 3)) := by
          apply hCfun r hr3 hrt V (H r) kernels_isUniform
            (kernels_avoidsOne hunif hAvoid (by omega) hts) kernels_onGround
          intro E hE hM_H
          apply hno2 E hE
          have hH_kern : ∀ K ∈ H r, IsKernel 𝒜 K s := by
            intro K hK
            exact (mem_filter.mp hK).2
          exact hasMatching_link_of_kernels_matching hunif kernels_isUniform
            hH_kern (by omega) hMts hM_H
        -- For each `K ∈ H r`, bound `{A ∈ 𝒜_max r | K ⊆ A}` by `(t * s) ^ t * V.card`
        have hperK : ∀ K ∈ H r, ((𝒜_max r).filter (fun A => K ⊆ A)).card ≤ (t * s) ^ t * V.card := by
          intro K hK
          have hK_card : K.card = r := kernels_isUniform K hK
          let 𝓕K := (𝒜_max r).filter (fun A => K ⊆ A)
          have hsub_x : 𝓕K ⊆ (V \ K).biUnion (fun x => 𝓕K.filter (fun A => insert x K ⊆ A)) := by
            intro A hA
            obtain ⟨hA_max, hKA⟩ := mem_filter.mp hA
            have hA_mem : A ∈ 𝒜 := ((hmem_max r A).mp hA_max).1
            have hcard_sdiff : (A \ K).card = t - r := by
              rw [card_sdiff_of_subset hKA, hunif A hA_mem, hK_card]
            obtain ⟨x, hx⟩ := card_pos.mp (by omega : 0 < (A \ K).card)
            obtain ⟨hxA, hxK⟩ := mem_sdiff.mp hx
            exact mem_biUnion.mpr
              ⟨x, mem_sdiff.mpr ⟨hV A hA_mem hxA, hxK⟩, mem_filter.mpr ⟨hA, insert_subset hxA hKA⟩⟩
          have h𝓕K_sub : 𝓕K ⊆ 𝒜 := fun A hA => ((hmem_max r A).mp (mem_filter.mp hA).1).1
          calc 𝓕K.card
              ≤ ((V \ K).biUnion (fun x => 𝓕K.filter (fun A => insert x K ⊆ A))).card :=
                card_le_card hsub_x
            _ ≤ ∑ x ∈ V \ K, (𝓕K.filter (fun A => insert x K ⊆ A)).card := card_biUnion_le
            _ = ∑ x ∈ V \ K, (link 𝓕K (insert x K)).card :=
                sum_congr rfl (fun _ _ => card_link_eq.symm)
            _ ≤ ∑ _x ∈ V \ K, (t * s) ^ t := by
                refine sum_le_sum (fun x hxVK => ?_)
                have hxK : x ∉ K := (mem_sdiff.mp hxVK).2
                have hcard_ins : (insert x K).card = r + 1 := by
                  rw [card_insert_of_notMem hxK, hK_card]
                have hle_d : (link 𝓕K (insert x K)).card ≤ (t * s) ^ (t - (r + 1)) := by
                  apply card_link_le_of_no_kernels hunif h𝓕K_sub (by omega) (t - (r + 1))
                    (insert x K) (by rw [hcard_ins])
                  rintro K' hK' hK'lt ⟨A, hA_𝓕K, hK'A⟩ hkern
                  have hA_max : A ∈ 𝒜_max r := (mem_filter.mp hA_𝓕K).1
                  have hA_mem : A ∈ 𝒜 := ((hmem_max r A).mp hA_max).1
                  have hK'ge : r + 1 ≤ K'.card := by
                    rw [← hcard_ins]; exact card_le_card hK'
                  have hK'H : K' ∈ H K'.card := by
                    simp only [H, kernels, mem_filter, mem_powersetCard]
                    exact ⟨⟨hK'A.trans (hV A hA_mem), trivial⟩, hkern⟩
                  exact ((hmem_max r A).mp hA_max).2.2 K'.card (mem_Ico.mpr ⟨hK'ge, hK'lt⟩) K' hK'H hK'A
                exact hle_d.trans (Nat.pow_le_pow_right (by nlinarith) (Nat.sub_le t _))
            _ = (t * s) ^ t * (V \ K).card := by simp [mul_comm]
            _ ≤ (t * s) ^ t * V.card := Nat.mul_le_mul_left _ (card_le_card sdiff_subset)
        -- Put together
        have hcovK : 𝒜_max r ⊆ (H r).biUnion (fun K => (𝒜_max r).filter (fun A => K ⊆ A)) := by
          intro A hA
          obtain ⟨_, ⟨K, hK, hKA⟩, _⟩ := (hmem_max r A).mp hA
          exact mem_biUnion.mpr ⟨K, hK, mem_filter.mpr ⟨hA, hKA⟩⟩
        have hexp : max 1 (r - 3) + 1 ≤ t - 3 := by omega
        have hpow_le : V.card ^ (max 1 (r - 3)) * V.card ≤ V.card ^ (t - 3) := by
          rw [← pow_succ]
          exact Nat.pow_le_pow_right hVpos hexp
        calc (𝒜_max r).card
            ≤ ((H r).biUnion (fun K => (𝒜_max r).filter (fun A => K ⊆ A))).card := card_le_card hcovK
          _ ≤ ∑ K ∈ H r, ((𝒜_max r).filter (fun A => K ⊆ A)).card := card_biUnion_le
          _ ≤ ∑ _K ∈ H r, ((t * s) ^ t * V.card) := sum_le_sum hperK
          _ = (H r).card * ((t * s) ^ t * V.card) := by simp
          _ ≤ (Cfun r hr3 hrt * V.card ^ (max 1 (r - 3))) * ((t * s) ^ t * V.card) :=
              Nat.mul_le_mul_right _ hHr_card
          _ = (Cfun r hr3 hrt * (t * s) ^ t) * (V.card ^ (max 1 (r - 3)) * V.card) := by ring
          _ ≤ (Cfun r hr3 hrt * (t * s) ^ t) * V.card ^ (t - 3) := Nat.mul_le_mul_left _ hpow_le
      calc 𝒜.card
          ≤ (𝒜_none ∪ (Finset.Ico 3 t).biUnion 𝒜_max).card := card_le_card hpart
        _ ≤ 𝒜_none.card + ((Finset.Ico 3 t).biUnion 𝒜_max).card := card_union_le _ _
        _ ≤ 𝒜_none.card + ∑ r ∈ Finset.Ico 3 t, (𝒜_max r).card := Nat.add_le_add_left card_biUnion_le _
        _ ≤ (t * s) ^ (t - 1) * V.card ^ (t - 3) +
              ∑ r ∈ Finset.Ico 3 t,
                ((if h : 3 ≤ r ∧ r < t then Cfun r h.1 h.2 else 0) * (t * s) ^ t) * V.card ^ (t - 3) :=
            Nat.add_le_add hnone_le (sum_le_sum hmax_le)
        _ = C_tot * V.card ^ (t - 3) := by
            simp only [C_tot, ← sum_mul, ← add_mul]

end Erdos702
