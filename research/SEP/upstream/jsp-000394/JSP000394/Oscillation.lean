import JSP000394.Epoch

/-! # A single sieve with oscillating logarithmic averages -/

open Finset Filter Real
open scoped Classical
noncomputable section
namespace Sieve

lemma stages : ∃ s : ℕ → Stage, ∀ i, Extends (s i) (s (i+1)) := by
  have empty : Thin (fun _ => ∅) := by
    refine ⟨0, le_rfl, by norm_num, 0, fun n => ?_⟩
    simp [loss, hit]
  choose next good using extend
  let s : ℕ → Stage := Nat.rec ⟨_, empty, 0⟩ (fun _ prev => next prev)
  exact ⟨s, fun i => good (s i)⟩

lemma advance {A B : Stage} (h : Extends A B) : A.last < B.last := by
  obtain ⟨_, n, L, hn, hl, _, he, _⟩ := h
  rw [he]
  exact lt_of_lt_of_le (by omega : A.last < L) (Nat.le_self_pow (by omega) L)

/-- For each recovery cutoff, the decisions at all relevant moduli are final. -/
lemma stable {s : ℕ → Stage} (hs : ∀ i, Extends (s i) (s (i+1)))
    {i n : ℕ} (hn : n ≤ (s (i+1)).last)
    (he : ∀ q, q ≤ n → (s (i+1)).X q = (s i).X q) {q : ℕ} (hq : q ≤ n) :
    (⋃ j, (s j).X q) = (s i).X q := by
  have mono : Monotone (fun j => (s j).X q) :=
    monotone_nat_of_le_succ fun j => (hs j).1 q
  have growth : StrictMono (fun j => (s j).last) :=
    strictMono_nat_of_lt_succ fun j => advance (hs j)
  refine Set.Subset.antisymm (Set.iUnion_subset fun j => ?_)
    (Set.subset_iUnion (fun j => (s j).X q) i)
  rcases le_or_gt j i with hj | hj
  · exact mono hj
  have eq : (s j).X q = (s i).X q := by
    induction j, hj using Nat.le_induction with
    | base => exact he q hq
    | succ j hj ih =>
      obtain ⟨_, u, _, hu, _, _, _, _, _, hfix, _⟩ := hs j
      exact (hfix q ((hq.trans hn).trans ((growth.monotone hj).trans hu.le))).trans ih
  exact eq.subset

lemma high {T U : Set ℕ} {n : ℕ} (hp : 0 < log n)
    (hm : 99/100*log n ≤ mass U n)
    (h : ∀ x ≤ n, x ∈ U → x ∈ T) : 99/100 ≤ avg T n := by
  apply (le_div_iff₀ hp).mpr
  apply hm.trans
  refine sum_le_sum fun i hi => ?_
  have hi' := mem_range.mp hi
  by_cases hu : i+1 ∈ U
  · simp [hu, h _ hi' hu]
  · simp only [hu, ↓reduceIte]
    split <;> positivity

lemma low {T : Set ℕ} {L n : ℕ} (hl : 1 ≤ log L)
    (h : ∀ m ∈ Ioc L (L^(n+1)), m ∉ T) :
    avg T (L^(n+1)) ≤ 2 / ((n : ℝ)+1) := by
  have hb : mass T (L^(n+1)) ≤ harmonic L := by
    rw [mass, ← harmonic_sum, ← sum_filter]
    refine le_trans (sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => by positivity)) le_rfl
    intro i hi
    obtain ⟨hi, ht⟩ := mem_filter.mp hi
    rw [mem_range] at hi ⊢
    by_contra! hle
    exact h (i+1) (mem_Ioc.mpr ⟨by omega, hi⟩) ht
  have hp : 0 < (n : ℝ) + 1 := by positivity
  have hd : log ↑(L^(n+1)) = (↑n+1 : ℝ)*log L := by
    rw [Nat.cast_pow, log_pow, Nat.cast_add, Nat.cast_one]
  rw [avg, hd, div_le_div_iff₀ (mul_pos hp (by linarith)) hp]
  have h₂ : mass T (L^(n+1)) ≤ 2*log L := by linarith [harmonic_le_one_add_log L]
  linarith [mul_le_mul_of_nonneg_right h₂ hp.le]

/-- Every convention between strict and inclusive activation has arbitrarily
late averages at least 0.99 and arbitrarily late averages as close to zero as desired. -/
theorem oscillation : ∃ X : System,
    (∀ i : ℕ, ∃ q, i < q ∧ (X q).Nonempty) ∧
    ∀ T : Set ℕ, inclusive X ⊆ T → T ⊆ strict X →
    ∀ i : ℕ, ∃ n N : ℕ, i < n ∧ n < N ∧
      99/100 ≤ avg T n ∧ avg T N ≤ 2 / ((n : ℝ) + 1) := by
  obtain ⟨s, hs⟩ := stages
  let X : System := fun q => ⋃ j, (s j).X q
  have growth : StrictMono (fun j => (s j).last) :=
    strictMono_nat_of_lt_succ fun j => advance (hs j)
  refine ⟨X, ?_, fun T hi ht i => ?_⟩
  · intro i
    obtain ⟨_, _, _, _, _, _, _, _, _, _, ⟨q, hq, z, hz⟩, _⟩ := hs i
    exact ⟨q, (growth.id_le i).trans_lt hq, z, Set.mem_iUnion.mpr ⟨i+1, hz⟩⟩
  obtain ⟨_, n, L, hn, hl, hlog, he, hp, hrec, hfix, _, hdel⟩ := hs i
  have hn' : n < L^(n+1) := lt_of_lt_of_le (by omega : n < L) (Nat.le_self_pow (by omega) L)
  refine ⟨n, L^(n+1), (growth.id_le i).trans_lt hn, hn', high hp hrec ?_, low hlog ?_⟩
  · intro x hx hinc
    apply hi
    rintro ⟨q, hq, hqx, hmem⟩
    have e : X q = (s i).X q := stable hs (he.symm ▸ hn'.le) hfix (hqx.trans hx)
    exact hinc ⟨q, hq, hqx, e ▸ hmem⟩
  · intro m hm hm'
    rw [← he] at hm
    apply hdel m hm
    intro q hq hqm hmem
    exact ht hm' q hq hqm (Set.mem_iUnion.mpr ⟨i+1, hmem⟩)

end Sieve
