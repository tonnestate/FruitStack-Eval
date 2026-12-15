module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Order.Filter.AtTopBot.Defs

/-!
# Formal Statement: JSP-000572 / Erdős Problem #702

Self-contained Mathlib-only formal statement matching
`google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/702.lean`
and `FormalConjecturesForMathlib/Combinatorics/Hypergraph/Finite.lean`.
-/

@[expose] public section

namespace Finset

/-- Every edge has exactly `r` vertices. -/
def IsUniform {V : Type*} (H : Finset (Finset V)) (r : ℕ) : Prop :=
  ∀ e ∈ H, e.card = r

end Finset

open Filter Finset

namespace Erdos702

/--
Erdős Problem #702 (`JSP-000572`, Erdős–Sós conjecture, proved by Frankl [Fr77]):
Let $k \ge 4$. For all sufficiently large $n$, if $\mathcal{F}$ is a $k$-uniform family of subsets
of $\{1, \ldots, n\}$ with $|\mathcal{F}| > \binom{n - 2}{k - 2}$, then there exist
$A, B \in \mathcal{F}$ such that $|A \cap B| = 1$.
-/
theorem erdos_702 (k : ℕ) (hk : 4 ≤ k) :
    ∀ᶠ n in atTop, ∀ 𝓕 : Finset (Finset (Fin n)), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1 := by
  sorry

/--
The statement does not hold for all $n$. For $k = 4$ and $n = 5$, the family of all $4$-subsets
of $\{1, \ldots, 5\}$ has $5 > \binom{3}{2}$ members, and any two of them meet in at least $3$
elements.
-/
theorem erdos_702.variants.all_n_false :
    ¬ ∀ k : ℕ, 4 ≤ k → ∀ (n : ℕ) (𝓕 : Finset (Finset (Fin n))), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1 := by
  sorry

end Erdos702
