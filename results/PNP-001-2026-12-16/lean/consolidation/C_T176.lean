-- theory/T176-exact-algebraic-temporal-aggregation-2026-11-30.md (§1): "Über F₃: 1−E² Indikator von E=0 ((±1)²=1); ∏(1−E_g²)=1 ⇔ ∀gE_g=0; B_j = OR über v, ∏_jB_j = AND über j: 𝒜=1 ⇔ ∀j∃vR".
-- Formalisiert: die ersten beiden Aussagen (beliebige endliche Indexmenge) und ∏_j B_j = 1 ⇔ ∀ j B_j = 1 für 0/1-wertige B_j,
-- mit B_j = 1 − ∏_v (1 − R_{j,v}) als OR (R 0/1-wertig). Die konkrete Definition von B_j im Bericht ist nicht wiedergegeben.
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin

namespace C_T176

theorem indicator : ∀ E : ZMod 3, 1 - E ^ 2 = if E = 0 then 1 else 0 := by decide

theorem prod_indicator {ι : Type} [Fintype ι] (E : ι → ZMod 3) :
    ∏ g, (1 - E g ^ 2) = 1 ↔ ∀ g, E g = 0 := by
  simp only [indicator]
  constructor
  · intro h g; by_contra hg
    rw [Finset.prod_eq_zero (Finset.mem_univ g) (if_neg hg)] at h; exact absurd h (by decide)
  · intro h; exact Finset.prod_eq_one (fun g _ => if_pos (h g))

/-- Mit 0/1-wertigem R: B_j = 1 − ∏_v (1 − R_{j,v}) ist OR über v, und ∏_j B_j = 1 ⇔ ∀ j ∃ v, R_{j,v} = 1. -/
theorem aggregation {J V : Type} [Fintype J] [Fintype V] (R : J → V → Bool) :
    ∏ j, (1 - ∏ v, (1 - (if R j v then 1 else 0 : ZMod 3))) = 1 ↔ ∀ j, ∃ v, R j v = true := by
  have hB : ∀ j, (1 - ∏ v, (1 - (if R j v then 1 else 0 : ZMod 3))) = if ∃ v, R j v = true then 1 else 0 := by
    intro j
    split_ifs with h
    · obtain ⟨v, hv⟩ := h
      rw [Finset.prod_eq_zero (Finset.mem_univ v) (by simp [hv])]; simp
    · push_neg at h
      rw [Finset.prod_eq_one (fun v _ => by simp [h v])]; simp
  simp only [hB]
  constructor
  · intro h j; by_contra hj
    rw [Finset.prod_eq_zero (Finset.mem_univ j) (if_neg hj)] at h; exact absurd h (by decide)
  · intro h; exact Finset.prod_eq_one (fun j _ => if_pos (h j))

end C_T176

#print axioms C_T176.indicator
#print axioms C_T176.prod_indicator
#print axioms C_T176.aggregation
