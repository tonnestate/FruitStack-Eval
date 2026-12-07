import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic

/-! PNP-001 T126/T127: COMPRESS barrier (Formalization A) and temporal tableau lower bound (Formalization B).

LAYERS (addendum sec. 3):
* Abstract logical formalization: PROVED here (`compress_barrier`, `temporal_lower_bound_abstract`).
* Conditional computational formalization: PROVED here under the hypotheses of `ComplexityModel`.
  These are hypotheses (structure fields), NOT Lean axioms. `#print axioms` must show only the standard ones.
* Complete computational formalization: NOT STARTED. Mathlib has `Turing` machines but no DTIME, P, NP, Sigma_2,
  circuits-as-tableaux, padding or time hierarchy theorem. Stage 1 for it needs that model first; nothing is claimed for it.
  The fields of `ComplexityModel` and the hypothesis `hpad` are exactly the remaining imported assumptions.
* Arithmetic side condition (n + 2^n)^c <= 2^(n^2) for n >= c+1: PROVED here (`clock_absorb`). -/

namespace PNP001.Temporal

abbrev Word := List Bool
abbrev Lang := Set Word

/-- Abstract complexity facts used by the two lemmas. Each field is an imported assumption. -/
structure ComplexityModel where
  DTIME : (ℕ → ℕ) → Set Lang
  P : Set Lang
  NP : Set Lang
  Sigma2 : Set Lang
  /-- PH collapse (Case II, F03): P = NP gives Sigma_2 P = P. -/
  collapse : P = NP → Sigma2 = P
  /-- Monotonicity of DTIME under eventual domination. -/
  mono : ∀ f g : ℕ → ℕ, (∀ᶠ n in Filter.atTop, f n ≤ g n) → DTIME f ⊆ DTIME g

/-- Formalization A, abstract: COMP(D) => D in Sigma_2, D not in P, hence P = NP => not COMP(D). -/
theorem compress_barrier (M : ComplexityModel) (D : Lang) (COMP : Prop)
    (hcomp : COMP → D ∈ M.Sigma2) (hD : D ∉ M.P) : M.P = M.NP → ¬ COMP := by
  intro hH hc
  have := hcomp hc
  rw [M.collapse hH] at this
  exact hD this

/-- Clock absorption: (n + 2^n)^c <= 2^(n^2) once n >= c + 1. -/
theorem clock_absorb (c n : ℕ) (hn : c + 1 ≤ n) : (n + 2 ^ n) ^ c ≤ 2 ^ (n ^ 2) := by
  have h1 : n + 2 ^ n ≤ 2 ^ (n + 1) := by
    have := Nat.lt_two_pow_self (n := n)
    rw [pow_succ]; omega
  have h2 : c * (n + 1) ≤ n ^ 2 := by nlinarith
  calc (n + 2 ^ n) ^ c ≤ (2 ^ (n + 1)) ^ c := Nat.pow_le_pow_left h1 c
    _ = 2 ^ ((n + 1) * c) := by rw [← pow_mul]
    _ ≤ 2 ^ (n ^ 2) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)

/-- Formalization B, conditional computational form.
`sM x` = minimal tableau circuit size of the fixed decider on x; `B` = budget; `c` = the fixed exponent from H.
`hpad` is the imported computational step (padding + Sigma_2 encoding + tableau uniqueness + H):
if all but finitely many accepted x have sM x <= B |x|, then D in DTIME((n + B n)^c).
Conclusion: infinitely many accepted x have sM x > B |x|. It follows from the finite-exception contradiction. -/
theorem temporal_lower_bound_abstract (M : ComplexityModel) (D : Lang) (T2 B : ℕ → ℕ) (sM : Word → ℕ) (c : ℕ)
    (hD : D ∉ M.DTIME T2)
    (hpad : M.P = M.NP → {x | x ∈ D ∧ B x.length < sM x}.Finite → D ∈ M.DTIME (fun n => (n + B n) ^ c))
    (hclock : ∀ᶠ n in Filter.atTop, (n + B n) ^ c ≤ T2 n) :
    M.P = M.NP → {x | x ∈ D ∧ B x.length < sM x}.Infinite := by
  intro hH hfin
  exact hD (M.mono _ _ hclock (hpad hH hfin))

/-- The concrete clocks T1 = 2^n, T2 = 2^(n^2): the side condition holds for every fixed c. -/
theorem temporal_lower_bound_T1 (M : ComplexityModel) (D : Lang) (sM : Word → ℕ) (c : ℕ)
    (hD : D ∉ M.DTIME (fun n => 2 ^ (n ^ 2)))
    (hpad : M.P = M.NP → {x | x ∈ D ∧ 2 ^ x.length < sM x}.Finite →
      D ∈ M.DTIME (fun n => (n + 2 ^ n) ^ c)) :
    M.P = M.NP → {x | x ∈ D ∧ 2 ^ x.length < sM x}.Infinite :=
  temporal_lower_bound_abstract M D (fun n => 2 ^ (n ^ 2)) (fun n => 2 ^ n) sM c hD hpad
    (Filter.eventually_atTop.2 ⟨c + 1, fun n hn => clock_absorb c n hn⟩)

end PNP001.Temporal

#print axioms PNP001.Temporal.compress_barrier
#print axioms PNP001.Temporal.clock_absorb
#print axioms PNP001.Temporal.temporal_lower_bound_abstract
#print axioms PNP001.Temporal.temporal_lower_bound_T1
