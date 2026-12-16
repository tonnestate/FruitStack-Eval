-- T363_PairDrop.lean (2026-12-05): self-contained copy of T363_Pack.lean (Part B) + §23.10 `pair_drop` at the end.
/-
T363 §21.9 (Claude, 2026-12-05): independent defect packings.
Part A (Boolean): 3^ν branching. Part B (linear algebra over any field): maximal vs maximum packings,
monotonicity, contraction and the core law under a one-dimensional quotient.
Indep p s : the 2|s| factor directions p j e (j ∈ s, e : Fin 2) are linearly independent (sum form).
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finrank

open Finset

namespace T363P

/-! ## Part A: 3^ν branching (Boolean) -/

/-- linearized defect inside a branch: a·ℓ + b·k = c fixed -/
def lin (a b c l k : ZMod 2) : ZMod 2 := if b = 0 then c * k else if a = 0 then c * l else (1 + c) * l

theorem linearize : ∀ a b c l k : ZMod 2, ¬(a = 0 ∧ b = 0) → a * l + b * k = c → l * k = lin a b c l k := by
  decide

theorem allowed_card : Fintype.card {p : ZMod 2 × ZMod 2 // p.1 * p.2 = 0} = 3 := by decide

theorem branches_card (J : Type*) [Fintype J] [DecidableEq J] :
    Fintype.card (J → {p : ZMod 2 × ZMod 2 // p.1 * p.2 = 0}) = 3 ^ Fintype.card J := by
  rw [Fintype.card_fun, allowed_card]

/-- Branch decomposition: a point solves all defects iff its branch value is allowed and every
other defect equals its branch-wise linearization. ℓ k : J → X → ZMod 2 (packing), ℓ' k' : I → X → ZMod 2
(the rest); hcomb: a nontrivial factor combination of each other defect is a function γ of the branch value. -/
theorem branch_decomp {X J I : Type*} (ℓ k : J → X → ZMod 2) (ℓ' k' : I → X → ZMod 2)
    (a b : I → ZMod 2) (hab : ∀ i, ¬(a i = 0 ∧ b i = 0)) (γ : I → (J → ZMod 2 × ZMod 2) → ZMod 2)
    (hcomb : ∀ i x, a i * ℓ' i x + b i * k' i x = γ i (fun j => (ℓ j x, k j x))) (x : X) :
    ((∀ j, ℓ j x * k j x = 0) ∧ (∀ i, ℓ' i x * k' i x = 0)) ↔
      ((∀ j, ℓ j x * k j x = 0) ∧
        ∀ i, lin (a i) (b i) (γ i (fun j => (ℓ j x, k j x))) (ℓ' i x) (k' i x) = 0) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun i => by rw [← linearize _ _ _ _ _ (hab i) (hcomb i x)]; exact h2 i⟩
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun i => by rw [linearize _ _ _ _ _ (hab i) (hcomb i x)]; exact h2 i⟩

/-! ## Part B: packings over a field -/

variable {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- the 2|s| directions of the defects in s are independent -/
def Indep (p : ι → Fin 2 → V) (s : Finset ι) : Prop :=
  ∀ g : ι × Fin 2 → K, (∀ x, x.1 ∉ s → g x = 0) → ∑ x, g x • p x.1 x.2 = 0 → g = 0

/-- v lies in the span of the directions of s -/
def InSpan (p : ι → Fin 2 → V) (s : Finset ι) (v : V) : Prop :=
  ∃ g : ι × Fin 2 → K, (∀ x, x.1 ∉ s → g x = 0) ∧ ∑ x, g x • p x.1 x.2 = v

open Classical in
/-- maximum packing number ν* -/
noncomputable def nu (p : ι → Fin 2 → V) : ℕ := ((univ : Finset (Finset ι)).filter (Indep (K := K) p)).sup card

lemma indep_empty (p : ι → Fin 2 → V) : Indep (K := K) p ∅ := by
  intro g hg _; funext x; exact hg x (by simp)

lemma le_nu {p : ι → Fin 2 → V} {s : Finset ι} (h : Indep (K := K) p s) : s.card ≤ nu (K := K) p := by
  classical
  unfold nu; exact le_sup (f := card) (by simp [h])

lemma exists_max (p : ι → Fin 2 → V) : ∃ s, Indep (K := K) p s ∧ s.card = nu (K := K) p := by
  classical
  obtain ⟨s, hs, he⟩ := exists_mem_eq_sup ((univ : Finset (Finset ι)).filter (Indep (K := K) p))
    ⟨∅, by simp [indep_empty]⟩ card
  exact ⟨s, (mem_filter.1 hs).2, by unfold nu; rw [he]⟩

/-- Monotonicity: independence after any linear map implies independence before. -/
lemma indep_of_comp (f : V →ₗ[K] W) {p : ι → Fin 2 → V} {s : Finset ι}
    (h : Indep (K := K) (fun j e => f (p j e)) s) : Indep (K := K) p s := by
  intro g hg hsum
  exact h g hg (by rw [← map_zero f, ← hsum, map_sum]; simp [map_smul])

theorem nu_mono (f : V →ₗ[K] W) (p : ι → Fin 2 → V) :
    nu (K := K) (fun j e => f (p j e)) ≤ nu (K := K) p := by
  obtain ⟨s, hs, he⟩ := exists_max (K := K) (fun j e => f (p j e))
  rw [← he]; exact le_nu (indep_of_comp f hs)

/-- quotient-type hypothesis: the kernel of f is contained in the line through λ -/
def KerLine (f : V →ₗ[K] W) (lam : V) : Prop := ∀ v, f v = 0 → ∃ a : K, v = a • lam

/-- Survival: an independent packing whose span misses λ stays independent after f. -/
lemma indep_comp_of_not_inSpan (f : V →ₗ[K] W) {lam : V} (hf : KerLine f lam) {p : ι → Fin 2 → V}
    {s : Finset ι} (h : Indep (K := K) p s) (hl : ¬ InSpan (K := K) p s lam) :
    Indep (K := K) (fun j e => f (p j e)) s := by
  intro g hg hsum
  have h0 : f (∑ x, g x • p x.1 x.2) = 0 := by rw [map_sum]; simpa [map_smul] using hsum
  obtain ⟨a, ha⟩ := hf _ h0
  by_cases ha0 : a = 0
  · exact h g hg (by rw [ha, ha0, zero_smul])
  · exact absurd ⟨fun x => a⁻¹ * g x, fun x hx => by simp [hg x hx], by
      simp_rw [mul_smul, ← smul_sum, ha, smul_smul, inv_mul_cancel₀ ha0, one_smul]⟩ hl

/-- Contraction: dropping one defect of the packing restores independence after f. -/
lemma contraction_step (f : V →ₗ[K] W) {lam : V} (hf : KerLine f lam) {p : ι → Fin 2 → V}
    {s : Finset ι} (h : Indep (K := K) p s) (hl : InSpan (K := K) p s lam) :
    (∃ j ∈ s, Indep (K := K) (fun j e => f (p j e)) (s.erase j)) ∨
      Indep (K := K) (fun j e => f (p j e)) s := by
  classical
  obtain ⟨c, hcs, hc⟩ := hl
  by_cases hc0 : c = 0
  · -- λ = 0: f is injective
    have hlam : lam = 0 := by rw [← hc, hc0]; simp
    refine Or.inr ?_
    intro g hg hsum
    have h0 : f (∑ x, g x • p x.1 x.2) = 0 := by rw [map_sum]; simpa [map_smul] using hsum
    obtain ⟨a, ha⟩ := hf _ h0
    exact h g hg (by rw [ha, hlam, smul_zero])
  · obtain ⟨x0, hx0⟩ : ∃ x0, c x0 ≠ 0 := by
      by_contra hn; push_neg at hn; exact hc0 (funext hn)
    have hx0s : x0.1 ∈ s := by by_contra hn; exact hx0 (hcs x0 hn)
    refine Or.inl ⟨x0.1, hx0s, ?_⟩
    intro g hg hsum
    have h0 : f (∑ x, g x • p x.1 x.2) = 0 := by rw [map_sum]; simpa [map_smul] using hsum
    obtain ⟨a, ha⟩ := hf _ h0
    have hdiff : (fun x => g x - a * c x) = 0 := by
      refine h _ (fun x hx => ?_) ?_
      · have : x.1 ∉ s.erase x0.1 := fun h' => hx (mem_of_mem_erase h')
        simp [hg x this, hcs x hx]
      · simp_rw [sub_smul, sum_sub_distrib, mul_smul, ← smul_sum, hc, ha, sub_self]
    have hg0 : g x0 = 0 := hg x0 (by simp)
    have ha0 : a = 0 := by
      have := congrFun hdiff x0
      simp only [hg0, zero_sub, Pi.zero_apply, neg_eq_zero, mul_eq_zero] at this
      exact this.resolve_right hx0
    funext x
    have := congrFun hdiff x
    simpa [ha0] using this

lemma indep_mono_set {p : ι → Fin 2 → V} {s t : Finset ι} (hst : t ⊆ s) (h : Indep (K := K) p s) :
    Indep (K := K) p t := fun g hg hsum => h g (fun x hx => hg x (fun h' => hx (hst h'))) hsum

/-- Contraction law: ν* drops by at most one under a map whose kernel is (inside) a line. -/
theorem nu_contraction (f : V →ₗ[K] W) {lam : V} (hf : KerLine f lam) (p : ι → Fin 2 → V) :
    nu (K := K) p ≤ nu (K := K) (fun j e => f (p j e)) + 1 := by
  classical
  obtain ⟨s, hs, he⟩ := exists_max (K := K) p
  rw [← he]
  by_cases hl : InSpan (K := K) p s lam
  · rcases contraction_step f hf hs hl with ⟨j, hj, h⟩ | h
    · have := le_nu h; rw [card_erase_of_mem hj] at this; omega
    · have := le_nu h; omega
  · have := le_nu (indep_comp_of_not_inSpan f hf hs hl); omega

/-- Core law: for λ ≠ 0 with ker f = K·λ, ν* drops iff λ lies in the span of every maximum packing. -/
theorem nu_drop_iff (f : V →ₗ[K] W) {lam : V} (hlam : lam ≠ 0) (hfl : f lam = 0) (hf : KerLine f lam)
    (p : ι → Fin 2 → V) :
    nu (K := K) (fun j e => f (p j e)) < nu (K := K) p ↔
      ∀ s, Indep (K := K) p s → s.card = nu (K := K) p → InSpan (K := K) p s lam := by
  constructor
  · intro hlt s hs hc
    by_contra hn
    have := le_nu (indep_comp_of_not_inSpan f hf hs hn); omega
  · intro hall
    by_contra hge
    push_neg at hge
    obtain ⟨s, hs, he⟩ := exists_max (K := K) (fun j e => f (p j e))
    have hs' := indep_of_comp f hs
    have hmax : s.card = nu (K := K) p := le_antisymm (le_nu hs') (he ▸ hge)
    obtain ⟨c, hcs, hc⟩ := hall s hs' hmax
    have : c = 0 := hs c hcs (by
      have := congrArg f hc; rw [map_sum, hfl] at this; simpa [map_smul] using this)
    exact hlam (by rw [← hc, this]; simp)

/-- Maximal vs maximum: if s₀ is a maximal packing, every packing has size ≤ 2|s₀|. -/
theorem maximum_le_two_maximal [FiniteDimensional K V] (p : ι → Fin 2 → V) (s0 : Finset ι)
    (hs0 : Indep (K := K) p s0) (hmax : ∀ j ∉ s0, ¬ Indep (K := K) p (insert j s0))
    (s : Finset ι) (hs : Indep (K := K) p s) : s.card ≤ 2 * s0.card := by
  classical
  -- W0 = span of the directions of s0
  set W0 : Submodule K V := Submodule.span K (Set.range fun x : s0 × Fin 2 => p x.1 x.2)
  -- for every j ∈ s a nonzero pair combination (α j, β j) lies in W0
  have hw : ∀ j ∈ s, ∃ α β : K, ¬(α = 0 ∧ β = 0) ∧ α • p j 0 + β • p j 1 ∈ W0 := by
    intro j hj
    by_cases hj0 : j ∈ s0
    · refine ⟨1, 0, by simp, ?_⟩
      simp only [one_smul, zero_smul, add_zero]
      exact Submodule.subset_span (Set.mem_range.2 ⟨(⟨j, hj0⟩, 0), rfl⟩)
    · have hn := hmax j hj0
      simp only [Indep, not_forall] at hn
      obtain ⟨g, hg, hsum, hg0⟩ := hn
      refine ⟨g (j, 0), g (j, 1), ?_, ?_⟩
      · rintro ⟨h0, h1⟩
        apply hg0
        refine hs0 g (fun x hx => ?_) hsum
        by_cases hxj : x.1 = j
        · rcases x with ⟨x1, x2⟩
          simp only at hxj; subst hxj
          fin_cases x2 <;> simp [h0, h1]
        · exact hg x (by simp [hxj, hx])
      · -- α p j 0 + β p j 1 = - Σ_{s0} g • p ∈ W0
        have hsplit : ∑ x, g x • p x.1 x.2 =
            (g (j, 0) • p j 0 + g (j, 1) • p j 1) +
              ∑ x ∈ univ.filter (fun x : ι × Fin 2 => x.1 ≠ j), g x • p x.1 x.2 := by
          rw [← sum_filter_add_sum_filter_not univ (fun x : ι × Fin 2 => x.1 = j)]
          congr 1
          have : univ.filter (fun x : ι × Fin 2 => x.1 = j) = {(j, 0), (j, 1)} := by
            ext ⟨a, e⟩; fin_cases e <;> simp [eq_comm]
          rw [this, sum_pair (by simp)]
        have hrest : ∑ x ∈ univ.filter (fun x : ι × Fin 2 => x.1 ≠ j), g x • p x.1 x.2 ∈ W0 := by
          refine Submodule.sum_mem _ fun x hx => ?_
          have hxj : x.1 ≠ j := (mem_filter.1 hx).2
          by_cases hxs : x.1 ∈ s0
          · exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_range.2 ⟨(⟨x.1, hxs⟩, x.2), rfl⟩))
          · rw [hg x (by simp [hxj, hxs]), zero_smul]; exact W0.zero_mem
        have : g (j, 0) • p j 0 + g (j, 1) • p j 1 =
            -(∑ x ∈ univ.filter (fun x : ι × Fin 2 => x.1 ≠ j), g x • p x.1 x.2) := by
          rw [eq_neg_iff_add_eq_zero, ← hsplit, hsum]
        rw [this]; exact W0.neg_mem hrest
  choose α β hαβ hmem using hw
  -- the combinations are linearly independent in W0
  let w : s → W0 := fun j => ⟨α j.1 j.2 • p j.1 0 + β j.1 j.2 • p j.1 1, hmem j.1 j.2⟩
  have hli : LinearIndependent K w := by
    rw [Fintype.linearIndependent_iff]
    intro h hsum
    have hsum' : ∑ j : s, h j • (α j.1 j.2 • p j.1 0 + β j.1 j.2 • p j.1 1) = 0 := by
      have := congrArg Subtype.val hsum; simpa [w, Submodule.coe_sum] using this
    let g : ι × Fin 2 → K := fun x =>
      if hx : x.1 ∈ s then h ⟨x.1, hx⟩ * (if x.2 = 0 then α x.1 hx else β x.1 hx) else 0
    have hg0 : g = 0 := by
      refine hs g (fun x hx => by simp [g, hx]) ?_
      rw [← hsum', Fintype.sum_prod_type]
      rw [← sum_subset (subset_univ s) (fun j _ hj => by simp [g, hj])]
      rw [← sum_coe_sort s]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp [g, Fin.sum_univ_two, smul_add, mul_smul, j.2]
    intro j
    have e0 := congrFun hg0 (j.1, 0)
    have e1 := congrFun hg0 (j.1, 1)
    simp only [g, j.2, dite_true, Pi.zero_apply, mul_eq_zero] at e0 e1
    by_contra hj
    exact hαβ j.1 j.2 ⟨(e0.resolve_left hj), by simpa using e1.resolve_left hj⟩
  have h1 := hli.fintype_card_le_finrank
  have h2 : Module.finrank K W0 ≤ Fintype.card (s0 × Fin 2) := finrank_range_le_card _
  simp only [Fintype.card_coe, Fintype.card_prod, Fintype.card_fin] at h1 h2
  omega


/-- kernel of f inside the span of the pair j -/
def KerPair (f : V →ₗ[K] W) (p : ι → Fin 2 → V) (j : ι) : Prop :=
  ∀ v, f v = 0 → ∃ a b : K, v = a • p j 0 + b • p j 1

theorem pair_drop (f : V →ₗ[K] W) (p : ι → Fin 2 → V) (j : ι)
    (hfj : ∀ e, f (p j e) = 0) (hker : KerPair f p j)
    (s : Finset ι) (hs : Indep (K := K) p s) (hsn : s.card = nu (K := K) p) (hj : j ∈ s) :
    nu (K := K) (fun i e => f (p i e)) + 1 = nu (K := K) p := by
  classical
  -- (≥): s.erase j survives
  have hge : (s.erase j).card ≤ nu (K := K) (fun i e => f (p i e)) := by
    apply le_nu
    intro g hg hsum
    have h0 : f (∑ x, g x • p x.1 x.2) = 0 := by rw [map_sum]; simpa [map_smul] using hsum
    obtain ⟨a, b, hab⟩ := hker _ h0
    let g' : ι × Fin 2 → K := fun x =>
      if x = (j, 0) then g x - a else if x = (j, 1) then g x - b else g x
    have hgj : ∀ e, g (j, e) = 0 := fun e => hg (j, e) (by simp)
    have hsum' : ∑ x, g' x • p x.1 x.2 = 0 := by
      have e1 : ∑ x, g' x • p x.1 x.2 = ∑ x, g x • p x.1 x.2
          - (∑ x : ι × Fin 2, (if x = (j, 0) then a else 0) • p x.1 x.2)
          - (∑ x : ι × Fin 2, (if x = (j, 1) then b else 0) • p x.1 x.2) := by
        rw [← sum_sub_distrib, ← sum_sub_distrib]
        refine sum_congr rfl (fun x _ => ?_)
        simp only [g']
        by_cases h0 : x = (j, 0)
        · subst h0; simp [sub_smul]
        · by_cases h1 : x = (j, 1)
          · subst h1; simp [sub_smul]
          · simp [h0, h1]
      rw [e1, hab]; simp [ite_smul]
    have hz := hs g' (fun x hx => by
      simp only [g']
      have hxj : x.1 ≠ j := fun h => hx (h ▸ hj)
      have h0 : x ≠ (j, 0) := fun h => hxj (by rw [h])
      have h1 : x ≠ (j, 1) := fun h => hxj (by rw [h])
      simp only [h0, h1, if_false]
      exact hg x (by simp [hxj, hx])) hsum'
    funext x
    by_cases hx : x.1 = j
    · obtain ⟨i, e⟩ := x; simp only at hx; subst hx; exact hgj e
    · have h0 : x ≠ (j, 0) := fun h => hx (by rw [h])
      have h1 : x ≠ (j, 1) := fun h => hx (by rw [h])
      have := congrFun hz x
      simpa [g', h0, h1] using this
  rw [card_erase_of_mem hj, hsn] at hge
  -- (≤): an optimum t of the contraction plus j would be a packing of size nu+1
  obtain ⟨t, ht, htc⟩ := exists_max (K := K) (fun i e => f (p i e))
  have hjt : j ∉ t := by
    intro hjt
    have := ht (fun x => if x = (j, 0) then 1 else 0) (fun x hx => by
      have : x ≠ (j, 0) := fun h => hx (by rw [h]; exact hjt)
      simp [this]) (by simp [ite_smul, hfj])
    have := congrFun this (j, 0); simp at this
  have hins : Indep (K := K) p (insert j t) := by
    intro g hg hsum
    let g1 : ι × Fin 2 → K := fun x => if x.1 = j then 0 else g x
    have hf1 : ∑ x, g1 x • f (p x.1 x.2) = 0 := by
      have : ∑ x, g1 x • f (p x.1 x.2) = f (∑ x, g x • p x.1 x.2) := by
        rw [map_sum]; refine sum_congr rfl (fun x _ => ?_)
        simp only [g1, map_smul]
        by_cases hx : x.1 = j
        · obtain ⟨i, e⟩ := x; simp only at hx; subst hx; simp [hfj]
        · simp [hx]
      rw [this, hsum, map_zero]
    have hz1 := ht g1 (fun x hx => by
      simp only [g1]; by_cases h : x.1 = j
      · simp [h]
      · simp only [h, if_false]; exact hg x (by simp [h, hx])) hf1
    have hoff : ∀ x, x.1 ≠ j → g x = 0 := fun x hx => by
      have := congrFun hz1 x; simpa [g1, hx] using this
    -- remaining relation only on the pair j; use independence of s
    let g2 : ι × Fin 2 → K := fun x => if x.1 = j then g x else 0
    have hg2 : ∀ x, g2 x = g x := fun x => by
      simp only [g2]; by_cases h : x.1 = j
      · simp [h]
      · simp [h, hoff x h]
    have := hs g2 (fun x hx => by
      have : x.1 ≠ j := fun h => hx (h ▸ hj)
      simp [g2, this]) (by simpa [hg2] using hsum)
    funext x; rw [← hg2 x, this]
  have := le_nu hins
  rw [card_insert_of_notMem hjt, htc] at this
  omega

end T363P

#print axioms T363P.pair_drop
