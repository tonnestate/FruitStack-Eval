import Mathlib.Data.Finset.Max
import Mathlib.Tactic

/-! PNP-001 T128: canonical semantic jump function, abstract layer (owner mission sec. 4, 10, 15).
`S` = the finite set of circuits of size <= s, totally ordered by (size, lex) (the `LinearOrder`);
`eval D i` = value of circuit D on the i-th input in lexicographic order. Truth tables are `ℕ → Bool`.
Everything here is pure combinatorics (level L5 for these statements). Circuit sizes, the Sigma_2 placement and
H are NOT in this file. -/

set_option linter.unusedSectionVars false

namespace PNP001.Jump

variable {Circ : Type} [LinearOrder Circ] (S : Finset Circ) (eval : Circ → ℕ → Bool)

/-- K_t(T): circuits in S consistent with T on the first t positions. -/
def K (T : ℕ → Bool) (t : ℕ) : Finset Circ := S.filter (fun D => ∀ i < t, eval D i = T i)

/-- J(T,t): the order-minimal element of K_t(T), or none (the absorbing error state). -/
noncomputable def J (T : ℕ → Bool) (t : ℕ) : Option Circ :=
  if h : (K S eval T t).Nonempty then some ((K S eval T t).min' h) else none

variable {S eval}

theorem K_mono (T : ℕ → Bool) {t t' : ℕ} (h : t ≤ t') : K S eval T t' ⊆ K S eval T t := by
  intro D hD; simp only [K, Finset.mem_filter] at *
  exact ⟨hD.1, fun i hi => hD.2 i (lt_of_lt_of_le hi h)⟩

/-- Only the prefix matters. -/
theorem K_congr {T T' : ℕ → Bool} {t : ℕ} (h : ∀ i < t, T i = T' i) : K S eval T t = K S eval T' t := by
  ext D; simp only [K, Finset.mem_filter]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, fun i hi => (h2 i hi).trans (h i hi)⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, fun i hi => (h2 i hi).trans (h i hi).symm⟩

/-- Path independence: any consistent circuit replaces the prefix it has seen. -/
theorem K_path {T : ℕ → Bool} {t : ℕ} {D : Circ} (hD : D ∈ K S eval T t) :
    K S eval T t = K S eval (eval D) t := by
  apply K_congr; intro i hi
  simp only [K, Finset.mem_filter] at hD; exact (hD.2 i hi).symm

/-- Block update (MMW Stream-Merge form): state D at time t plus the next b bits determine K at t+b. -/
theorem K_block {T : ℕ → Bool} {t : ℕ} (b : ℕ) {D : Circ} (hD : D ∈ K S eval T t) :
    K S eval T (t + b) =
      (K S eval (eval D) t).filter (fun E => ∀ j < b, eval E (t + j) = T (t + j)) := by
  rw [← K_path hD]; ext E; simp only [K, Finset.mem_filter]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨⟨h1, fun i hi => h2 i (by omega)⟩, fun j hj => h2 (t + j) (by omega)⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨h1, fun i hi => ?_⟩
    by_cases hit : i < t
    · exact h2 i hit
    · have := h3 (i - t) (by omega); rwa [Nat.add_sub_cancel' (by omega)] at this

/-- The error state is absorbing. -/
theorem J_none_mono {T : ℕ → Bool} {t t' : ℕ} (h : t ≤ t') (hn : J S eval T t = none) :
    J S eval T t' = none := by
  unfold J at *
  split_ifs at hn with h1
  have : ¬ (K S eval T t').Nonempty := fun ⟨D, hD⟩ => h1 ⟨D, K_mono T h hD⟩
  simp [this]

/-- Monotone jumps: J(T,t) <= J(T,t') for t <= t' while both exist (minimum over a shrinking set). -/
theorem J_monotone {T : ℕ → Bool} {t t' : ℕ} (h : t ≤ t') (h1 : (K S eval T t).Nonempty)
    (h2 : (K S eval T t').Nonempty) : (K S eval T t).min' h1 ≤ (K S eval T t').min' h2 :=
  Finset.min'_le _ _ (K_mono T h (Finset.min'_mem _ h2))

/-- First inconsistent prefix. -/
theorem first_empty {T : ℕ → Bool} {N : ℕ} (h0 : (K S eval T 0).Nonempty)
    (hN : ¬ (K S eval T N).Nonempty) :
    ∃ t, 0 < t ∧ t ≤ N ∧ (K S eval T (t - 1)).Nonempty ∧ ¬ (K S eval T t).Nonempty := by
  classical
  have hex : ∃ t, ¬ (K S eval T t).Nonempty := ⟨N, hN⟩
  refine ⟨Nat.find hex, ?_, Nat.find_min' hex hN, ?_, Nat.find_spec hex⟩
  · rcases Nat.eq_zero_or_pos (Nat.find hex) with h | h
    · exact absurd (h ▸ Nat.find_spec hex) (not_not.2 h0)
    · exact h
  · by_contra hc
    have hpos : 0 < Nat.find hex := by
      rcases Nat.eq_zero_or_pos (Nat.find hex) with h | h
      · exact absurd (h ▸ Nat.find_spec hex) (not_not.2 h0)
      · exact h
    exact Nat.find_min hex (by omega : Nat.find hex - 1 < Nat.find hex) hc

/-- Diagonal flip (sec. 10): D consistent up to t-1, nothing consistent up to t. Then D errs at t-1,
the flipped function D* agrees with T on [0,t), and NO circuit of S agrees with D* on [0,t):
abstract form of CC(D*) > s. -/
theorem diagonal_flip {T : ℕ → Bool} {t : ℕ} (ht : 0 < t) {D : Circ}
    (hD : D ∈ K S eval T (t - 1)) (hE : ¬ (K S eval T t).Nonempty) :
    eval D (t - 1) ≠ T (t - 1) ∧
    (∀ i < t, (fun i => xor (eval D i) (decide (i = t - 1))) i = T i) ∧
    ¬ (K S eval (fun i => xor (eval D i) (decide (i = t - 1))) t).Nonempty := by
  have hD' := hD; simp only [K, Finset.mem_filter] at hD'
  have herr : eval D (t - 1) ≠ T (t - 1) := by
    intro heq; apply hE; refine ⟨D, ?_⟩; simp only [K, Finset.mem_filter]
    refine ⟨hD'.1, fun i hi => ?_⟩
    by_cases h : i < t - 1
    · exact hD'.2 i h
    · have : i = t - 1 := by omega
      subst this; exact heq
  have hagree : ∀ i < t, (fun i => xor (eval D i) (decide (i = t - 1))) i = T i := by
    intro i hi
    by_cases h : i = t - 1
    · subst h; simp only [decide_true]
      revert herr; cases eval D (t - 1) <;> cases T (t - 1) <;> simp
    · simp only [h, decide_false, Bool.xor_false]; exact hD'.2 i (by omega)
  refine ⟨herr, hagree, ?_⟩
  rw [K_congr hagree]; exact hE

end PNP001.Jump

#print axioms PNP001.Jump.K_block
#print axioms PNP001.Jump.J_none_mono
#print axioms PNP001.Jump.J_monotone
#print axioms PNP001.Jump.first_empty
#print axioms PNP001.Jump.diagonal_flip

namespace PNP001.Jump
open Finset

/-- Hard-prefix lemma (T129, Package B), combinatorial core: if the circuit set S has fewer than 2^k
elements, some prefix of length k is consistent with no circuit in S (counting / range avoidance). -/
theorem hard_prefix {Circ : Type} [DecidableEq Circ] (S : Finset Circ) (eval : Circ → ℕ → Bool) (k : ℕ)
    (hS : S.card < 2 ^ k) : ∃ p : Fin k → Bool, ∀ D ∈ S, ∃ i : Fin k, eval D i ≠ p i := by
  classical
  let img : Finset (Fin k → Bool) := S.image (fun D i => eval D i)
  have hcard : img.card < (Finset.univ : Finset (Fin k → Bool)).card := by
    simp only [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    exact lt_of_le_of_lt Finset.card_image_le hS
  obtain ⟨p, -, hp⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  refine ⟨p, fun D hD => ?_⟩
  by_contra h; push Not at h
  exact hp (Finset.mem_image.2 ⟨D, hD, funext fun i => h i⟩)

/-- Zero padding keeps the prefix hard: every function agreeing with p on [0,k) avoids all of S. -/
theorem hard_prefix_padded {Circ : Type} [DecidableEq Circ] (S : Finset Circ) (eval : Circ → ℕ → Bool) (k : ℕ)
    (p : Fin k → Bool) (hp : ∀ D ∈ S, ∃ i : Fin k, eval D i ≠ p i) :
    ∀ D ∈ S, eval D ≠ (fun x => if h : x < k then p ⟨x, h⟩ else false) := by
  intro D hD heq
  obtain ⟨i, hi⟩ := hp D hD
  apply hi; have := congrFun heq i; simp [i.isLt] at this; exact this

end PNP001.Jump

#print axioms PNP001.Jump.hard_prefix
#print axioms PNP001.Jump.hard_prefix_padded
