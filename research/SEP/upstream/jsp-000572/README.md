# JSP-000572 / Erdős Problem #702 — Complete Lean 4 Formalization

A complete, zero-`sorry`, zero-`native_decide`, zero-warning Lean 4 (`v4.35.0-rc2` + Mathlib `v4.35.0-rc2`) formalization of **Erdős Problem #702 (`JSP-000572`)**, covering **all statements** from `google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/702.lean`:

1. **Main Theorem (`Erdos702.erdos_702`):** For every $k \ge 4$ and all sufficiently large $n$, if $\mathcal{F}$ is a $k$-uniform family of subsets of $\operatorname{Fin} n$ with $|\mathcal{F}| > \binom{n - 2}{k - 2}$, then there exist $A, B \in \mathcal{F}$ with $|A \cap B| = 1$.
2. **Small-$n$ Counterexample (`Erdos702.erdos_702.variants.all_n_false`):** The bound fails without the large-$n$ assumption (for $k = 4$, $n = 5$, all $4$-subsets of $\operatorname{Fin} 5$ have size $5 > \binom{3}{2} = 3$ and pairwise intersection size $\ge 3$).

- **Lean formalization author:** Ryan Bethencourt (`@rbethencourt`), developed with **Open Recursion Lean (Gen 11)** AI assistance under human direction and multi-kernel verification.
- **Mathematical solver:** Péter Frankl (1977), resolving a conjecture of Paul Erdős and Vera T. Sós *(no mathematical solver claim is made by the formalization author)*.

## Target Statements (`Challenge.lean`)

Matching `google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/702.lean` and `FormalConjecturesForMathlib/Combinatorics/Hypergraph/Finite.lean`:

```lean
def Finset.IsUniform {V : Type*} (H : Finset (Finset V)) (r : ℕ) : Prop :=
  ∀ e ∈ H, e.card = r

theorem erdos_702 (k : ℕ) (hk : 4 ≤ k) :
    ∀ᶠ n in atTop, ∀ 𝓕 : Finset (Finset (Fin n)), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1

theorem erdos_702.variants.all_n_false :
    ¬ ∀ k : ℕ, 4 ≤ k → ∀ (n : ℕ) (𝓕 : Finset (Finset (Fin n))), 𝓕.IsUniform k →
      (n - 2).choose (k - 2) < 𝓕.card → ∃ A ∈ 𝓕, ∃ B ∈ 𝓕, (A ∩ B).card = 1
```

## Proof Architecture (100% Elementary, Pure `Finset` Combinatorics + Pure `ℕ` Arithmetic)

1. **`Erdos702/Defs.lean`**: Defines `Finset.IsUniform`, `AvoidsOne`, `OnGround`, `link`, `HasMatching`, `IsKernel`, and `kernels`, with basic membership and monotonicity API.
2. **`Erdos702/Kernels.lean`**:
   - Vertex-cover bound for uniform families without an $s$-matching (`exists_vertexCover_of_not_hasMatching`).
   - Core exclusion (`card_inter_ne_one_of_isKernel`, `card_ne_one_of_isKernel`, `kernels_avoidsOne`): every $(k+1)$-kernel $K$ of a $k$-uniform 1-avoiding family satisfies $|K| < k$, $|K| \ne 1$, $|A \cap K| \ne 1$ for all $A \in \mathcal{F}$, and $|K \cap K'| \ne 1$ for any two kernels.
   - Greedy matching lifting (`hasMatching_link_of_kernels_matching`) and bounded link size without kernels (`card_link_le_of_no_kernels`).
3. **`Erdos702/CoarseBound.lean`**:
   - $O(M |V|)$ base cases for $t = 3$ and $t = 4$ (`card_le_of_three_not_pair_matching`, `card_le_of_four_not_pair_matching`).
   - Strong induction (`card_le_of_not_pair_matching`): any $t$-uniform ($t \ge 4$) 1-avoiding family on $V$ with no 2-element $M$-kernel has size $\le C(t, M) |V|^{t - 3}$.
4. **`Erdos702/Decomposition.lean`**:
   - Proves that $\mathcal{H} = \operatorname{kernels}(\mathcal{F}, V, 2, k+1)$ is a matching and satisfies the block property ($E \subseteq F$ or $F \cap E = \emptyset$).
   - Proves `decomposition_bound`: $|\mathcal{F}| \le \sum_{E \in \mathcal{H}} \min(|\operatorname{link}(\mathcal{F}, E)|, \binom{|U(E)|}{k-2}) + \binom{|\mathcal{H}|}{2}\binom{|R|}{k-4} + C_{\text{err}} |V|^{k-3}$ for pairwise disjoint exclusive subsets $U(E) \subseteq R$.
   - Deduces `universal_coarse_bound`: $|\mathcal{F}| \le D(k) |V|^{k-2}$ for all $V$.
5. **`Erdos702/Main.lean`**:
   - **Regime I (Near-Star Stability):** If some $E_1 \in \mathcal{H}$ has $(Q-1)\binom{n-2}{d} \le Q |\operatorname{link}(\mathcal{F}, E_1)|$, double-counting missing sets gives $v \binom{n-2-k}{d-1} \le d \cdot |\text{Missing}|$, forcing $Q v \le 2 n$ and $|\mathcal{F}'| \le D v^d \le |\text{Missing}|$.
   - **Regime II (Non-Star):** Splits on $\max_E |U(E)| \le \frac{P-1}{P} n$ (sub-splitting $2Pm \le n$ vs $n < 2Pm$ via an exact binomial expansion gap) vs $\exists E_0, |U(E_0)| > \frac{P-1}{P} n$; every branch leaves a constant-fraction gap $\Omega_k(n^d)$ that dominates $O_k(n^{d-1})$ for $n \ge N_0(k)$.
   - Proves `erdos_702` and `erdos_702.variants.all_n_false` (purely via inclusion-exclusion `card_union_add_card_inter`).

## Reproduction & Verification

```bash
lake build
lake env lean --stdin <<'EOF'
import Erdos702
#print axioms Erdos702.erdos_702
#print axioms Erdos702.erdos_702.variants.all_n_false
EOF
# Expected for both theorems: [propext, Classical.choice, Quot.sound]

python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
lake comparator --inadvisably-no-sandbox --paranoid
```
