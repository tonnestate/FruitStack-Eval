module

public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Data.Rat.Defs
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Formal Statement: JSP-000393 / Erdős Problem #485

Self-contained Mathlib-only formal statement matching
`google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/485.lean`
at commit `9c07ad104a66d835e6318480010d5c17f940adec`.
-/

@[expose] public section

open Filter Polynomial

namespace Erdos485

/-- The minimum number of terms of the square of a rational polynomial with exactly `k` nonzero
terms, where the number of terms of `P` is `P.support.card`. -/
noncomputable def f (k : ℕ) : ℕ :=
  sInf {m | ∃ P : ℚ[X], P.support.card = k ∧ (P ^ 2).support.card = m}

/--
Let $f(k)$ be the minimum number of terms in $P(x)^2$, where $P \in \mathbb{Q}[x]$ ranges over all
polynomials with exactly $k$ non-zero terms. Is it true that $f(k) \to \infty$ as $k \to \infty$?

A conjecture of Erdős and Rényi (Problem 4.4 in Hayman [Ha74], attributed to Erdős), resolved
affirmatively by Schinzel [Sc87] and sharpened by Schinzel and Zannier [ScZa09].
-/
theorem erdos_485 : Tendsto f atTop atTop := by
  sorry

end Erdos485
