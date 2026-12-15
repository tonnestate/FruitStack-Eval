module

public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Data.Rat.Defs
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Core Definitions: JSP-000393 / Erdős Problem #485
-/

@[expose] public section

open Filter Polynomial

namespace Erdos485

/-- The minimum number of terms of the square of a rational polynomial with exactly `k` nonzero
terms, where the number of terms of `P` is `P.support.card`. -/
noncomputable def f (k : ℕ) : ℕ :=
  sInf {m | ∃ P : ℚ[X], P.support.card = k ∧ (P ^ 2).support.card = m}

end Erdos485
