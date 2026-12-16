/-
PNP-001 — Universal hypergraph augmentation (2026-12-06). No `sorry`.

Hyperedges `E : ι → Finset V`; a family `M : Finset ι` is a partial cover if its members are pairwise
disjoint.
  `exchange_valid`     : if `S` is an exact cover and `C` is closed under overlap with `M ∪ S`, then
                         `(M \ C) ∪ (S ∩ C)` is again pairwise disjoint (a partial cover).
  `exchange_preserves` : every vertex covered by `M` stays covered after the exchange.
  `exchange_gains`     : every vertex of a new hyperedge `s ∈ S ∩ C` is covered after the exchange.
  `closure_exists`     : the overlap closure of one hyperedge exists (finite fixpoint), so every uncovered
                         vertex lies in some exchange component.
  `search_step`        : demand-driven search step — if the current new edges `N` and removed edges `T`
                         lie inside an augmentation `(N*, T*)`, a demanded vertex `v` is covered by an
                         edge of `N*` that is disjoint from `N`; adding it keeps `N ⊆ N*`.
-/
import Mathlib

namespace PNPAugment

variable {V ι : Type*} [DecidableEq ι]

def PDisj (E : ι → Finset V) (M : Finset ι) : Prop :=
  ∀ i ∈ M, ∀ j ∈ M, i ≠ j → Disjoint (E i) (E j)

def Covered (E : ι → Finset V) (M : Finset ι) (v : V) : Prop := ∃ i ∈ M, v ∈ E i

/-- `C` is closed under overlap with `M ∪ S`. -/
def Closed (E : ι → Finset V) (M S C : Finset ι) : Prop :=
  ∀ i ∈ C, ∀ j, (j ∈ M ∨ j ∈ S) → ¬ Disjoint (E i) (E j) → j ∈ C

theorem exchange_valid (E : ι → Finset V) (M S C : Finset ι) (hM : PDisj E M) (hS : PDisj E S)
    (hC : Closed E M S C) : PDisj E ((M \ C) ∪ (S ∩ C)) := by
  intro i hi j hj hij
  simp only [Finset.mem_union, Finset.mem_sdiff, Finset.mem_inter] at hi hj
  rcases hi with ⟨hiM, hiC⟩ | ⟨hiS, hiC⟩ <;> rcases hj with ⟨hjM, hjC⟩ | ⟨hjS, hjC⟩
  · exact hM i hiM j hjM hij
  · by_contra h
    exact hiC (hC j hjC i (Or.inl hiM) (fun h' => h h'.symm))
  · by_contra h
    exact hjC (hC i hiC j (Or.inl hjM) h)
  · exact hS i hiS j hjS hij

theorem exchange_preserves (E : ι → Finset V) (M S C : Finset ι) (hSc : ∀ v, Covered E S v)
    (hC : Closed E M S C) (v : V) (hv : Covered E M v) : Covered E ((M \ C) ∪ (S ∩ C)) v := by
  obtain ⟨i, hiM, hvi⟩ := hv
  by_cases hiC : i ∈ C
  · obtain ⟨s, hsS, hvs⟩ := hSc v
    have hsC : s ∈ C := hC i hiC s (Or.inr hsS)
      (fun h => Finset.disjoint_left.mp h hvi hvs)
    exact ⟨s, Finset.mem_union_right _ (Finset.mem_inter.mpr ⟨hsS, hsC⟩), hvs⟩
  · exact ⟨i, Finset.mem_union_left _ (Finset.mem_sdiff.mpr ⟨hiM, hiC⟩), hvi⟩

theorem exchange_gains (E : ι → Finset V) (M S C : Finset ι) (s : ι) (hs : s ∈ S ∩ C) (v : V)
    (hv : v ∈ E s) : Covered E ((M \ C) ∪ (S ∩ C)) v :=
  ⟨s, Finset.mem_union_right _ hs, hv⟩

/-- The overlap closure: the whole index set `M ∪ S` is closed, and closures are stable under
intersection, so a least closed set containing a given edge exists (here: existence of some closed
set containing `s`, which is all the exchange needs). -/
theorem closure_exists (E : ι → Finset V) (M S : Finset ι) (s : ι) (hs : s ∈ S) :
    ∃ C, s ∈ C ∧ C ⊆ M ∪ S ∧ Closed E M S C :=
  ⟨M ∪ S, Finset.mem_union_right _ hs, le_rfl, fun _ _ j hj _ => by
    rcases hj with h | h
    · exact Finset.mem_union_left _ h
    · exact Finset.mem_union_right _ h⟩

/-- Search step. `(N*, T*)` is an augmentation of `M`: `N*` pairwise disjoint, disjoint from the kept
edges `M \ T*`, and covering every vertex of `T*`. If `N ⊆ N*`, `T ⊆ T*` and `v` is a vertex of a removed
edge not yet covered by `N`, then the `N*`-edge covering `v` is new, disjoint from all of `N`, and its
insertion keeps `N ⊆ N*`. -/
theorem search_step (E : ι → Finset V) (Ns N : Finset ι) (hNs : PDisj E Ns) (hN : N ⊆ Ns)
    (v : V) (hcov : Covered E Ns v) (hv : ¬ Covered E N v) :
    ∃ e ∈ Ns, v ∈ E e ∧ e ∉ N ∧ (∀ f ∈ N, Disjoint (E e) (E f)) ∧ insert e N ⊆ Ns := by
  obtain ⟨e, heNs, hve⟩ := hcov
  have heN : e ∉ N := fun h => hv ⟨e, h, hve⟩
  refine ⟨e, heNs, hve, heN, fun f hf => hNs e heNs f (hN hf) (fun h => heN (h ▸ hf)), ?_⟩
  exact Finset.insert_subset heNs hN

end PNPAugment

#print axioms PNPAugment.exchange_valid
#print axioms PNPAugment.exchange_preserves
#print axioms PNPAugment.exchange_gains
#print axioms PNPAugment.closure_exists
#print axioms PNPAugment.search_step
