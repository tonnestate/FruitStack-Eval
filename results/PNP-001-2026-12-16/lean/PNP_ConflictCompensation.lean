/-
PNP-001 — Constructive conflict compensation (2026-12-06). No `sorry`.
  §1 Disjoint conflict-circuit packing bound on the exchange distance.
  §2 Ordered commitment branching: completeness and disjointness of branches.
  §3 Forced exchanges by quotient propagation (soundness).
  §4 Overlapping circuits: removing one row kills every conflict iff it is essential.
  §5 Independent components: feasibility is conjunctive (additive search).
-/
import Mathlib

namespace PNPConflict

open Submodule

/-! ## §1 Packing bound -/

section Packing
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def diffSet (c c' : ι → Bool) : Finset ι := Finset.univ.filter fun j => c j ≠ c' j

/-- If `p` pairwise disjoint defect sets each contain a defect where `c` and `c'` differ,
then `c` and `c'` differ in at least `p` defects. -/
theorem packing_bound {p : ℕ} (Λ : Fin p → Finset ι)
    (hdisj : ∀ i i', i ≠ i' → Disjoint (Λ i) (Λ i')) (c c' : ι → Bool)
    (hhit : ∀ i, ∃ j ∈ Λ i, c j ≠ c' j) : p ≤ (diffSet c c').card := by
  classical
  choose g hgΛ hgd using hhit
  have hinj : Function.Injective g := by
    intro i i' h
    by_contra hne
    exact Finset.disjoint_left.mp (hdisj i i' hne) (hgΛ i) (h ▸ hgΛ i')
  calc p = (Finset.univ.image g).card := by
        rw [Finset.card_image_of_injective _ hinj]; simp
    _ ≤ (diffSet c c').card := by
        apply Finset.card_le_card
        intro j hj
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hj
        simp [diffSet, hgd i]

end Packing

/-! ## §2 Ordered commitment branching -/

/-- For a list `l` on which `c` and `c'` differ somewhere, there is a first index `i` where they
differ; `c'` agrees with `c` on all earlier entries. Branch `i` (keep `l[<i]`, flip `l[i]`)
therefore contains `c'`, and distinct branches are disjoint. -/
theorem first_difference {ι : Type*} (l : List ι) (c c' : ι → Bool)
    (h : ∃ j ∈ l, c j ≠ c' j) :
    ∃ i : Fin l.length, c l[i] ≠ c' l[i] ∧ ∀ i' : Fin l.length, i' < i → c l[i'] = c' l[i'] := by
  classical
  have hex : ∃ n, ∃ hn : n < l.length, c l[n] ≠ c' l[n] := by
    obtain ⟨j, hj, hd⟩ := h
    obtain ⟨n, hn, rfl⟩ := List.getElem_of_mem hj
    exact ⟨n, hn, hd⟩
  let n := Nat.find hex
  obtain ⟨hn, hd⟩ := Nat.find_spec hex
  refine ⟨⟨n, hn⟩, hd, fun i' hi' => ?_⟩
  by_contra hne
  exact Nat.find_min hex (show i'.val < n from hi') ⟨i'.isLt, hne⟩

theorem branches_disjoint {ι : Type*} (l : List ι) (c c' : ι → Bool)
    (i k : Fin l.length) (hik : i < k)
    (hi : c l[i] ≠ c' l[i]) (hk : ∀ i' : Fin l.length, i' < k → c l[i'] = c' l[i']) : False :=
  hi (hk i hik)

/-! ## §3–§5 Linear algebra -/

section Lin
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- Forced exchange: if every selection in the branch contains the committed rows `C`, and
`ε ∈ span (C ∪ {r})`, then no feasible selection of the branch selects the row `r`. -/
theorem forced_exclusion (C S : Set V) (r ε : V) (hC : C ⊆ S) (hr : r ∈ S)
    (hspan : ε ∈ span K (insert r C)) : ε ∈ span K S :=
  span_mono (Set.insert_subset hr hC) hspan

/-- Quotient form of the forced-exclusion test (the exact quotient update). -/
theorem forced_iff_quotient (C : Set V) (r ε : V) :
    ε ∈ span K (insert r C) ↔ (span K C).mkQ ε ∈ span K {(span K C).mkQ r} := by
  rw [← Set.singleton_union, span_union, sup_comm, ← Submodule.comap_map_mkQ,
    Submodule.mem_comap, Submodule.map_span, Set.image_singleton]

/-- Overlapping conflicts. Removing the row `r` from `S` eliminates every representation of `ε`
iff `r` is essential: `ε ∈ span (insert r S')` but `ε ∉ span S'`. Exchange form: then
`r ∈ span (insert ε S')`, i.e. `r` and `ε` are interchangeable modulo `S'`. -/
theorem essential_exchange (S' : Set V) (r ε : V) (hin : ε ∈ span K (insert r S'))
    (hout : ε ∉ span K S') : r ∈ span K (insert ε S') :=
  mem_span_insert_exchange hin hout

/-- Independent components. If the classes of the two row groups modulo `ε` span disjoint
subspaces, then `ε` lies in the span of the union iff it lies in the span of one group. -/
theorem components_conjunctive (R₁ R₂ : Set V) (ε : V)
    (hdisj : Disjoint (span K ((K ∙ ε).mkQ '' R₁)) (span K ((K ∙ ε).mkQ '' R₂))) :
    ε ∈ span K (R₁ ∪ R₂) ↔ ε ∈ span K R₁ ∨ ε ∈ span K R₂ := by
  constructor
  · intro h
    rw [span_union, mem_sup] at h
    obtain ⟨y, hy, z, hz, hyz⟩ := h
    have hπy : (K ∙ ε).mkQ y ∈ span K ((K ∙ ε).mkQ '' R₁) := by
      rw [← Submodule.map_span]; exact mem_map_of_mem hy
    have hπz : (K ∙ ε).mkQ z ∈ span K ((K ∙ ε).mkQ '' R₂) := by
      rw [← Submodule.map_span]; exact mem_map_of_mem hz
    have hsum : (K ∙ ε).mkQ y + (K ∙ ε).mkQ z = 0 := by
      rw [← map_add, hyz]
      exact (Submodule.Quotient.mk_eq_zero _).mpr (mem_span_singleton_self ε)
    have hy0 : (K ∙ ε).mkQ y = 0 := by
      have hneg : (K ∙ ε).mkQ y = -(K ∙ ε).mkQ z := eq_neg_of_add_eq_zero_left hsum
      have h2 : (K ∙ ε).mkQ y ∈ span K ((K ∙ ε).mkQ '' R₂) := by
        rw [hneg]; exact neg_mem hπz
      exact (Submodule.disjoint_def.mp hdisj) _ hπy h2
    obtain ⟨a, ha⟩ := mem_span_singleton.mp ((Submodule.Quotient.mk_eq_zero _).mp hy0)
    by_cases ha0 : a = 0
    · right
      have : z = ε := by rw [← hyz, ← ha, ha0, zero_smul, zero_add]
      rw [← this]; exact hz
    · left
      have : ε = a⁻¹ • y := by rw [← ha, smul_smul, inv_mul_cancel₀ ha0, one_smul]
      rw [this]; exact smul_mem _ _ hy
  · rintro (h | h)
    · exact span_mono Set.subset_union_left h
    · exact span_mono Set.subset_union_right h

end Lin
end PNPConflict

#print axioms PNPConflict.packing_bound
#print axioms PNPConflict.first_difference
#print axioms PNPConflict.forced_exclusion
#print axioms PNPConflict.forced_iff_quotient
#print axioms PNPConflict.essential_exchange
#print axioms PNPConflict.components_conjunctive
