/-
PNP-001 — Homogenised cocircuits, exact exchange and bounded-distance repair (2026-12-06).
No `sorry`.
  §1 Maximal flat avoiding e is a hyperplane (corrected cocircuit construction) + existence.
  §2 Homogenisation: an affine system is consistent ↔ (0,1) ∉ span of its homogenised rows.
  §3 Exact simultaneous exchange criterion (quotient by the retained rows).
  §4 Certified multi-hyperplane contraction (disjointness certificate).
  §5 Circuit hitting and bounded exchange-repair search: soundness and completeness.
-/
import Mathlib

namespace PNPExchange

open Submodule

section Lin
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-! ## §1 Maximal flats avoiding e -/

/-- If `H` is maximal among subsets of `E` avoiding `e` in its span, then every element of `E`
lies in `span (insert e H)`: `span H` is a hyperplane of `span (E ∪ {e})` not containing `e`. -/
theorem maximal_avoiding_is_hyperplane (E H : Set V) (e : V) (_hHE : H ⊆ E)
    (he : e ∉ span K H) (hmax : ∀ x ∈ E, x ∉ H → e ∈ span K (insert x H)) :
    ∀ x ∈ E, x ∈ span K (insert e H) := by
  intro x hx
  by_cases hxH : x ∈ H
  · exact subset_span (Set.mem_insert_of_mem _ hxH)
  · exact mem_span_insert_exchange (hmax x hx hxH) he

/-- Existence (greedy extension) of a maximal avoiding set containing a given avoiding set. -/
theorem exists_maximal_avoiding [DecidableEq V] (E H0 : Finset V) (e : V) (h0 : H0 ⊆ E)
    (he : e ∉ span K (H0 : Set V)) :
    ∃ H : Finset V, H0 ⊆ H ∧ H ⊆ E ∧ e ∉ span K (H : Set V) ∧
      ∀ x ∈ E, x ∉ H → e ∈ span K (insert x (H : Set V)) := by
  classical
  let C := E.powerset.filter (fun H => H0 ⊆ H ∧ e ∉ span K (H : Set V))
  have hC : H0 ∈ C := by simp [C, h0, he]
  obtain ⟨H, hH, hmax⟩ := C.exists_max_image Finset.card ⟨H0, hC⟩
  simp only [C, Finset.mem_filter, Finset.mem_powerset] at hH
  refine ⟨H, hH.2.1, hH.1, hH.2.2, fun x hx hxH => ?_⟩
  by_contra hn
  have hmem : insert x H ∈ C := by
    simp only [C, Finset.mem_filter, Finset.mem_powerset, Finset.coe_insert]
    exact ⟨Finset.insert_subset hx hH.1, hH.2.1.trans (Finset.subset_insert _ _), hn⟩
  have := hmax _ hmem
  rw [Finset.card_insert_of_notMem hxH] at this
  omega

/-! ## §2 Homogenisation -/

theorem consistent_iff_homogeneous {ι : Type*} (a : ι → V) (η : ι → K) :
    (∃ g : Module.Dual K V, ∀ i, g (a i) = η i) ↔
      ((0, 1) : V × K) ∉ span K (Set.range fun i => (a i, -η i)) := by
  constructor
  · rintro ⟨g, hg⟩ hmem
    let f : Module.Dual K (V × K) := g.comp (LinearMap.fst K V K) + LinearMap.snd K V K
    have hz : ∀ v ∈ span K (Set.range fun i => (a i, -η i)), f v = 0 := by
      intro v hv
      induction hv using Submodule.span_induction with
      | mem x hx => obtain ⟨i, rfl⟩ := hx; simp [f, hg]
      | zero => simp
      | add x y _ _ hx hy => simp [hx, hy]
      | smul c x _ hx => simp [hx]
    have := hz _ hmem
    simp [f] at this
  · intro hn
    classical
    have hspan : ((0, 1) : V × K) ∉ span K (Set.range fun i => (a i, -η i)) := hn
    obtain ⟨f, hf1, hf⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hspan inferInstance
    let f' := (f (0, 1))⁻¹ • f
    have h1 : f' (0, 1) = 1 := by simp [f', hf1]
    have h0 : ∀ i, f' (a i, -η i) = 0 := by
      intro i
      have hm : f (a i, -η i) ∈ (span K (Set.range fun i => (a i, -η i))).map f :=
        mem_map_of_mem (subset_span ⟨i, rfl⟩)
      rw [hf] at hm
      simp [f', (mem_bot K).mp hm]
    refine ⟨f'.comp (LinearMap.inl K V K), fun i => ?_⟩
    have hsplit : (a i, -η i) = (a i, (0 : K)) + (-η i) • ((0 : V), (1 : K)) := by
      ext <;> simp
    have := h0 i
    rw [hsplit, map_add, map_smul, h1] at this
    simp only [LinearMap.comp_apply, LinearMap.inl_apply, smul_eq_mul, mul_one] at this ⊢
    linear_combination this

/-! ## §3 Exact simultaneous exchange criterion -/

/-- `e ∈ span (A ∪ G)` iff the class of `e` modulo `span A` lies in the span of the classes of
`G`. With `A` the retained rows and `G` the exchanged-in rows, this is one rank test. -/
theorem exchange_criterion (A G : Set V) (e : V) :
    e ∈ span K (A ∪ G) ↔
      (span K A).mkQ e ∈ span K ((span K A).mkQ '' G) := by
  rw [span_union, ← Submodule.comap_map_mkQ, ← Submodule.map_span, Submodule.mem_comap]

/-! ## §4 Certified multi-hyperplane contraction -/

/-- If the imposed rows `P` span a space disjoint from `Q ⊇ span (T ∪ {e})`, then imposing
`P` cannot create the contradiction `e`: `e ∈ span (T ∪ P) → e ∈ span T`. -/
theorem contraction_preserves (T P : Set V) (e : V) (Q : Submodule K V)
    (hT : span K T ≤ Q) (he : e ∈ Q) (hdisj : Disjoint (span K P) Q)
    (h : e ∈ span K (T ∪ P)) : e ∈ span K T := by
  rw [span_union, mem_sup] at h
  obtain ⟨y, hy, z, hz, rfl⟩ := h
  have hzQ : z ∈ Q := by
    have : z = (y + z) - y := by abel
    rw [this]; exact Q.sub_mem he (hT hy)
  have : z = 0 := (Submodule.disjoint_def.mp hdisj) z hz hzQ
  simpa [this] using hy

/-- Circuit hitting: if `e` lies in the span of the options selected by `c` on `Λ`, a selection
`c'` that agrees with `c` on `Λ` also spans `e`. -/
theorem circuit_hit {ι : Type*} (opt : ι → Bool → V) (e : V) (Λ : Set ι) (c c' : ι → Bool)
    (hΛ : e ∈ span K ((fun j => opt j (c j)) '' Λ)) (hagree : ∀ j ∈ Λ, c j = c' j) :
    e ∈ span K (Set.range fun j => opt j (c' j)) := by
  refine span_mono ?_ hΛ
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨j, by simp [hagree j hj]⟩

end Lin

/-! ## §5 Bounded exchange-repair search -/

section Search
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def flip (c : ι → Bool) (j : ι) : ι → Bool := Function.update c j (!c j)

def hdist (c c' : ι → Bool) : ℕ := (Finset.univ.filter fun j => c j ≠ c' j).card

theorem hdist_flip (c c' : ι → Bool) (j : ι) (hj : c j ≠ c' j) :
    hdist (flip c j) c' + 1 = hdist c c' := by
  unfold hdist flip
  have hsub : (Finset.univ.filter fun i => Function.update c j (!c j) i ≠ c' i) =
      (Finset.univ.filter fun i => c i ≠ c' i).erase j := by
    ext i
    by_cases hij : i = j
    · subst hij; simp [Function.update_self]; cases h : c i <;> cases h' : c' i <;> simp_all
    · simp [Function.update_of_ne hij, hij]
  rw [hsub, Finset.card_erase_add_one (by simp [hj])]

theorem hdist_zero (c c' : ι → Bool) (h : hdist c c' = 0) : c = c' := by
  funext j
  by_contra hj
  have : j ∈ Finset.univ.filter fun j => c j ≠ c' j := by simp [hj]
  unfold hdist at h
  rw [Finset.card_eq_zero] at h
  simp [h] at this

/-- Depth-bounded search: test feasibility; otherwise branch on the defects of a conflict
circuit `Λ c` by flipping one selection. -/
def search (feas : (ι → Bool) → Bool) (Λ : (ι → Bool) → List ι) :
    ℕ → (ι → Bool) → Option (ι → Bool)
  | 0, c => if feas c then some c else none
  | k + 1, c => if feas c then some c else (Λ c).findSome? (fun j => search feas Λ k (flip c j))

theorem search_sound (feas : (ι → Bool) → Bool) (Λ : (ι → Bool) → List ι) :
    ∀ k c d, search feas Λ k c = some d → feas d = true := by
  intro k
  induction k with
  | zero => intro c d h; simp only [search] at h; split_ifs at h with hf; cases h; exact hf
  | succ k ih =>
    intro c d h
    simp only [search] at h
    split_ifs at h with hf
    · cases h; exact hf
    · obtain ⟨j, _, hj⟩ := List.exists_of_findSome?_eq_some h
      exact ih _ _ hj

/-- Completeness: if every infeasible selection has a conflict list hit by every feasible
selection, the search of depth `k` succeeds whenever a feasible selection lies within
Hamming distance `k`. -/
theorem search_complete (feas : (ι → Bool) → Bool) (Λ : (ι → Bool) → List ι)
    (hΛ : ∀ c c', feas c = false → feas c' = true → ∃ j ∈ Λ c, c j ≠ c' j) :
    ∀ k c c', feas c' = true → hdist c c' ≤ k → (search feas Λ k c).isSome := by
  intro k
  induction k with
  | zero =>
    intro c c' hc' hd
    have := hdist_zero c c' (by omega)
    subst this; simp [search, hc']
  | succ k ih =>
    intro c c' hc' hd
    simp only [search]
    by_cases hf : feas c = true
    · simp [hf]
    · simp only [hf, Bool.false_eq_true, ↓reduceIte]
      obtain ⟨j, hjΛ, hj⟩ := hΛ c c' (by simpa using hf) hc'
      have hdj := hdist_flip c c' j hj
      have := ih (flip c j) c' hc' (by omega)
      rw [List.findSome?_isSome_iff]
      exact ⟨j, hjΛ, this⟩

end Search
end PNPExchange

#print axioms PNPExchange.maximal_avoiding_is_hyperplane
#print axioms PNPExchange.exists_maximal_avoiding
#print axioms PNPExchange.consistent_iff_homogeneous
#print axioms PNPExchange.exchange_criterion
#print axioms PNPExchange.contraction_preserves
#print axioms PNPExchange.circuit_hit
#print axioms PNPExchange.search_sound
#print axioms PNPExchange.search_complete
