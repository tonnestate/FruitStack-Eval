/-
T369 completion + MI-21′ descent/work skeleton (Claude, 2026-12-08). Reuses T369_Certification
definitions verbatim (copied namespace T369 would duplicate; here only new statements, self-contained).

Machine-checked (unconditional):
  * span preservation under the dummy/colour embedding:  (a,0) ∈ span(inl''S ∪ inr''W) ↔ a ∈ span S;
  * witness reconstruction from span membership over F₂ (subset-sum form of a parity packing);
  * descent bound: strictly decreasing ℕ-component ⇒ at most n₀ productive rounds;
  * V17-type amortised telescoping: (∀i, wᵢ + Ψᵢ₊₁ ≤ Ψᵢ + Q dᵢ) ⇒ Σwᵢ + Ψ_T ≤ Ψ₀ + Q Σdᵢ.
Conditional (premise explicit, NOT discharged): MI-21′ coverage. Not formalized: P/NP statements.
-/
import Mathlib

open Finset

namespace T369X

abbrev F := ZMod 2

/-! ### Span preservation under the parity/dummy embedding -/

/-- Pinned vector embedded as (a,0); real columns as (aₑ,0); colour and dummy vectors in the second
    component. Its span membership equals span membership of the real columns. -/
theorem span_embed_iff {M N : Type*} [AddCommGroup M] [Module F M] [AddCommGroup N] [Module F N]
    (S : Set M) (W : Set N) (a : M) :
    ((a, (0 : N)) ∈ Submodule.span F (LinearMap.inl F M N '' S ∪ LinearMap.inr F M N '' W)) ↔
      a ∈ Submodule.span F S := by
  constructor
  · intro h
    have hle : Submodule.span F (LinearMap.inl F M N '' S ∪ LinearMap.inr F M N '' W) ≤
        (Submodule.span F S).comap (LinearMap.fst F M N) := by
      rw [Submodule.span_le]
      rintro x (⟨y, hy, rfl⟩ | ⟨y, -, rfl⟩)
      · exact Submodule.subset_span hy
      · simp
    exact hle h
  · intro h
    have : (a, (0 : N)) = LinearMap.inl F M N a := rfl
    rw [this]
    have hm := Submodule.mem_map_of_mem (f := LinearMap.inl F M N) h
    rw [Submodule.map_span] at hm
    exact Submodule.span_mono Set.subset_union_left hm

/-! ### Witness reconstruction from span membership (subset-sum form over F₂) -/

/-- Over F₂, membership in the span of a finite family is a subset sum. -/
theorem f2_span_subset_sum {ι V : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup V] [Module F V]
    (v : ι → V) (a : V) (h : a ∈ Submodule.span F (Set.range v)) :
    ∃ S : Finset ι, ∑ i ∈ S, v i = a := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun F).1 h
  refine ⟨univ.filter (fun i => c i = 1), ?_⟩
  rw [← hc, sum_filter]
  refine sum_congr rfl fun i _ => ?_
  have : c i = 0 ∨ c i = 1 := by generalize c i = x; revert x; decide
  rcases this with h0 | h1
  · simp [h0]
  · simp [h1]

/-- Pinned column t, columns col : ι → V. If col t is a subset sum of a rainbow family of columns, then
    S ∪ {t} is a zero-sum set: the cycle that T369.solvable_of_circuit turns into a witness. -/
theorem cycle_of_span {ι V : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup V] [Module F V]
    (col : ι → V) (t : ι) (R : Finset ι) (ht : t ∉ R)
    (h : col t ∈ Submodule.span F (col '' (R : Set ι))) :
    ∃ S ⊆ R, ∑ i ∈ insert t S, col i = 0 := by
  have h' : col t ∈ Submodule.span F (Set.range (fun i : R => col i)) := by
    simpa [Set.image_eq_range] using h
  obtain ⟨S', hS'⟩ := f2_span_subset_sum (fun i : R => col i) (col t) h'
  refine ⟨S'.map (Function.Embedding.subtype _), ?_, ?_⟩
  · intro x hx; simp only [mem_map, Function.Embedding.coe_subtype] at hx
    obtain ⟨y, -, rfl⟩ := hx; exact y.2
  · have htS : t ∉ S'.map (Function.Embedding.subtype _) := by
      intro hx; simp only [mem_map, Function.Embedding.coe_subtype] at hx
      obtain ⟨y, -, hy⟩ := hx; exact ht (hy ▸ y.2)
    rw [sum_insert htS, sum_map]
    simp only [Function.Embedding.coe_subtype]
    rw [hS']
    have h2 : ∀ x : V, x + x = 0 := fun x => by
      rw [← two_smul F x]; simp [show (2 : F) = 0 from rfl]
    exact h2 _

/-! ### MI-21′ skeleton: descent and accumulated work -/

/-- Every productive round lowers n by ≥ 1 (T363 §23.21 (3)); hence ≤ n₀ productive rounds. -/
theorem rounds_le (n : ℕ → ℕ) (T : ℕ) (hstep : ∀ i < T, n (i + 1) < n i) : T ≤ n 0 := by
  have : ∀ i ≤ T, n i + i ≤ n 0 := by
    intro i hi
    induction i with
    | zero => simp
    | succ j ih => have := hstep j (by omega); have := ih (by omega); omega
  have := this T le_rfl; omega

/-- Amortised telescoping (V17 Thm 11.5 shape), including failed attempts inside wᵢ. -/
theorem amortised_work (w Ψ d : ℕ → ℕ) (Q T : ℕ)
    (h : ∀ i < T, w i + Ψ (i + 1) ≤ Ψ i + Q * d i) :
    (∑ i ∈ range T, w i) + Ψ T ≤ Ψ 0 + Q * ∑ i ∈ range T, d i := by
  induction T with
  | zero => simp
  | succ k ih =>
    have ih' := ih (fun i hi => h i (by omega))
    have hk := h k (by omega)
    rw [sum_range_succ, sum_range_succ, mul_add]; omega

/-- Total work bound with a per-round budget W (Cl + pivot search incl. failures) and an endgame
    cost E for the blocked residual: work ≤ n₀·W + E. Unconditional arithmetic; the *premise* that
    the endgame is polynomial (ν₀ = O(log N), i.e. MI-21′ coverage) is NOT discharged here. -/
theorem total_work (n w : ℕ → ℕ) (T W E : ℕ) (hstep : ∀ i < T, n (i + 1) < n i)
    (hw : ∀ i < T, w i ≤ W) : (∑ i ∈ range T, w i) + E ≤ n 0 * W + E := by
  have hT := rounds_le n T hstep
  have : ∑ i ∈ range T, w i ≤ T * W := by
    calc ∑ i ∈ range T, w i ≤ ∑ _i ∈ range T, W := sum_le_sum fun i hi => hw i (mem_range.1 hi)
      _ = T * W := by simp
  have := Nat.mul_le_mul_right W hT; omega

end T369X

#print axioms T369X.span_embed_iff
#print axioms T369X.f2_span_subset_sum
#print axioms T369X.cycle_of_span
#print axioms T369X.rounds_le
#print axioms T369X.amortised_work
#print axioms T369X.total_work
