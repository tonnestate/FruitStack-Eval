import T281_FactorizedElimination

/-!
# PNP-001 · T282 — For the factorized representation, nesting depth is the exact criterion

Provenance: V26 (https://zenodo.org/records/24747741, unchanged); builds on T279, T281.
NEW (Claude, 2026-12-03), kernel-verified:
* 282.1 `low_step`: every factor satisfies `2^lev ≤ size + 1`, preserved by elimination.
* 282.2 `cost_ge`: every stage costs at least `2^{maxLev} − 1`.
With T281.3 (`cost ≤ 2^{maxLev}·2(W₀+2k)`): for `facRep`, T279 `PolyElim` holds iff
`2^{maxLev}` is polynomially bounded on all stages, i.e. iff the factor nesting depth
(height of the elimination forest) is O(log N). No claim about other representations.
-/

namespace PNP001.T282

open PNP001.T279 PNP001.T281

def Low (f : Fac) : Prop := 2 ^ f.lev ≤ f.c.size + 1

theorem term_le_sz {r : List Fac} {f : Fac} (h : f ∈ r) : f.c.size + 1 ≤ sz r := by
  induction r with
  | nil => simp at h
  | cons g r ih =>
    simp only [sz, List.map_cons, List.sum_cons] at ih ⊢
    rcases List.mem_cons.1 h with rfl | h
    · omega
    · have := ih h; omega

theorem maxLev_attained (r : List Fac) : maxLev r = 0 ∨ ∃ f ∈ r, f.lev = maxLev r := by
  induction r with
  | nil => left; rfl
  | cons g r ih =>
    simp only [maxLev, List.map_cons, List.foldr_cons] at ih ⊢
    rcases le_total g.lev ((r.map (·.lev)).foldr max 0) with h | h
    · rw [max_eq_right h]
      rcases ih with h0 | ⟨f, hf, he⟩
      · left; exact h0
      · right; exact ⟨f, by simp [hf], he⟩
    · rw [max_eq_left h]; right; exact ⟨g, by simp, rfl⟩

theorem low_step (i : ℕ) (r : List Fac) (hL : ∀ f ∈ r, Low f) : ∀ f ∈ step i r, Low f := by
  intro f hf
  simp only [step, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with hf | rfl
  · exact hL f (List.mem_filter.1 hf).1
  · set B := r.filter (fun f => mentions i f.c)
    have hA : (andAll (B.map (·.c))).size = sz B + 1 := by
      rw [size_andAll]; simp [sz, Function.comp_def]
    have key : 2 ^ maxLev B ≤ sz B + 2 := by
      rcases maxLev_attained B with h0 | ⟨g, hg, he⟩
      · rw [h0]; omega
      · have := hL g (List.mem_filter.1 hg).1
        have := term_le_sz hg
        unfold Low at *; rw [← he]; omega
    simp only [Low, Circ.size, Circ.size_subst, hA, pow_succ]
    omega

theorem low_stage (vs : List ℕ) (r : List Fac) (hL : ∀ f ∈ r, Low f) :
    ∀ f ∈ (elimAll facRep vs r : List Fac), Low f := by
  induction vs with
  | nil => exact hL
  | cons i vs ih => exact low_step i _ ih

/-- 282.2 Every stage costs at least `2^{maxLev} − 1`. -/
theorem cost_ge (vs : List ℕ) (r : List Fac) (hL : ∀ f ∈ r, Low f) :
    2 ^ maxLev (elimAll facRep vs r : List Fac) ≤ sz (elimAll facRep vs r : List Fac) + 1 := by
  have hs := low_stage vs r hL
  rcases maxLev_attained (elimAll facRep vs r : List Fac) with h0 | ⟨g, hg, he⟩
  · rw [h0]; omega
  · rw [← he]; exact (hs g hg).trans (by have := term_le_sz hg; omega)

theorem encF_low (F : Inst) : ∀ f ∈ encF F, Low f := by
  intro f hf
  obtain ⟨cl, -, rfl⟩ := List.mem_map.1 hf
  simp [Low]

end PNP001.T282

#print axioms PNP001.T282.low_step
#print axioms PNP001.T282.cost_ge
