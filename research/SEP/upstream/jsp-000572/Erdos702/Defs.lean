module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Order.Filter.AtTopBot.Defs

/-!
# Definitions for Erdős Problem #702 (`JSP-000572`)

Core definitions for $k$-uniform set families, singleton-intersection avoidance,
links, matchings, and $(k+1)$-kernels.
-/

@[expose] public section

namespace Finset

/-- Every edge has exactly `r` vertices. -/
def IsUniform {V : Type*} (H : Finset (Finset V)) (r : ℕ) : Prop :=
  ∀ e ∈ H, e.card = r

end Finset

open Finset

namespace Erdos702

variable {α : Type*} [DecidableEq α]

/-- A set family `𝓕` avoids singleton intersections if no two members meet in size `1`. -/
def AvoidsOne (𝓕 : Finset (Finset α)) : Prop :=
  ∀ A ∈ 𝓕, ∀ B ∈ 𝓕, (A ∩ B).card ≠ 1

/-- Every set in `𝓕` is contained in the ground set `V`. -/
def OnGround (𝓕 : Finset (Finset α)) (V : Finset α) : Prop :=
  ∀ A ∈ 𝓕, A ⊆ V

/-- The link family of `K` in `𝓕`: `{F \ K | K ⊆ F ∈ 𝓕}`. -/
def link (𝓕 : Finset (Finset α)) (K : Finset α) : Finset (Finset α) :=
  (𝓕.filter (fun F => K ⊆ F)).image (fun F => F \ K)

/-- `HasMatching 𝒢 s` asserts that `𝒢` contains `s` pairwise disjoint sets. -/
def HasMatching (𝒢 : Finset (Finset α)) (s : ℕ) : Prop :=
  ∃ 𝓜 : Finset (Finset α), 𝓜 ⊆ 𝒢 ∧ 𝓜.card = s ∧
    Set.Pairwise (𝓜 : Set (Finset α)) Disjoint

/-- `IsKernel 𝓕 K s` means `K` is an `s`-kernel of `𝓕`, i.e., `link 𝓕 K` has an `s`-matching. -/
def IsKernel (𝓕 : Finset (Finset α)) (K : Finset α) (s : ℕ) : Prop :=
  HasMatching (link 𝓕 K) s

/-- The family of all `r`-element `s`-kernels of `𝓕` inside ground set `V`. -/
noncomputable def kernels (𝓕 : Finset (Finset α)) (V : Finset α) (r s : ℕ) :
    Finset (Finset α) := by
  classical
  exact (V.powersetCard r).filter (fun K => IsKernel 𝓕 K s)

lemma mem_link {𝓕 : Finset (Finset α)} {K P : Finset α} :
    P ∈ link 𝓕 K ↔ Disjoint P K ∧ P ∪ K ∈ 𝓕 := by
  simp only [link, mem_image, mem_filter]
  constructor
  · rintro ⟨F, ⟨hF, hKF⟩, rfl⟩
    refine ⟨disjoint_sdiff_self_left, ?_⟩
    rwa [sdiff_union_of_subset hKF]
  · rintro ⟨hdisj, hPK⟩
    refine ⟨P ∪ K, ⟨hPK, subset_union_right⟩, ?_⟩
    rw [union_sdiff_cancel_right hdisj]

lemma card_link_eq {𝓕 : Finset (Finset α)} {K : Finset α} :
    (link 𝓕 K).card = (𝓕.filter (fun F => K ⊆ F)).card := by
  unfold link
  apply Finset.card_image_of_injOn
  intro A hA B hB hEq
  simp only [mem_coe, mem_filter] at hA hB
  dsimp only at hEq
  rw [← sdiff_union_of_subset hA.2, hEq, sdiff_union_of_subset hB.2]

lemma link_isUniform {𝓕 : Finset (Finset α)} {K : Finset α} {k : ℕ}
    (hunif : 𝓕.IsUniform k) : (link 𝓕 K).IsUniform (k - K.card) := by
  intro P hP
  obtain ⟨hdisj, hPK⟩ := mem_link.mp hP
  have hcard := hunif (P ∪ K) hPK
  rw [card_union_of_disjoint hdisj] at hcard
  omega

lemma link_onGround {𝓕 : Finset (Finset α)} {V K : Finset α}
    (hV : OnGround 𝓕 V) : OnGround (link 𝓕 K) (V \ K) := by
  intro P hP
  obtain ⟨hdisj, hPK⟩ := mem_link.mp hP
  have hsub := hV (P ∪ K) hPK
  intro x hx
  exact mem_sdiff.mpr ⟨hsub (mem_union_left K hx), Finset.disjoint_left.mp hdisj hx⟩

lemma link_mono {𝓕₁ 𝓕₂ : Finset (Finset α)} {K : Finset α} (h : 𝓕₁ ⊆ 𝓕₂) :
    link 𝓕₁ K ⊆ link 𝓕₂ K := by
  intro P hP
  obtain ⟨hd, hPK⟩ := mem_link.mp hP
  exact mem_link.mpr ⟨hd, h hPK⟩

omit [DecidableEq α] in
lemma hasMatching_mono {𝒢₁ 𝒢₂ : Finset (Finset α)} {s₁ s₂ : ℕ}
    (h𝒢 : 𝒢₁ ⊆ 𝒢₂) (hs : s₂ ≤ s₁) (h : HasMatching 𝒢₁ s₁) : HasMatching 𝒢₂ s₂ := by
  obtain ⟨𝓜, h𝓜, hcard, hpw⟩ := h
  obtain ⟨𝓜', h𝓜', hcard'⟩ := exists_subset_card_eq (hs.trans_eq hcard.symm)
  exact ⟨𝓜', h𝓜'.trans (h𝓜.trans h𝒢), hcard', hpw.mono (coe_subset.mpr h𝓜')⟩

lemma avoidsOne_subset {𝓕₁ 𝓕₂ : Finset (Finset α)} (hsub : 𝓕₁ ⊆ 𝓕₂) (h : AvoidsOne 𝓕₂) :
    AvoidsOne 𝓕₁ :=
  fun A hA B hB => h A (hsub hA) B (hsub hB)

end Erdos702
