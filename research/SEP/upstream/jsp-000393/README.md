# JSP-000393 / Erdős Problem #485 — Complete Lean 4 Formalization

A complete, clean-room, zero-`sorry`, zero-`native_decide`, zero-warning Lean 4 (`v4.35.0-rc2` + Mathlib `v4.35.0-rc2`) formalization of **Erdős Problem #485 (`JSP-000393`)**, proving the exact theorem from `google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/485.lean` (commit `9c07ad104a66d835e6318480010d5c17f940adec`):

> Let $f(k)$ be the minimum number of nonzero terms in $P(x)^2$, where $P \in \mathbb{Q}[x]$ ranges over all polynomials with exactly $k$ nonzero terms. Then $f(k) \to \infty$ as $k \to \infty$.

- **Lean formalization author:** Ryan Bethencourt (`@rbethencourt`), developed with **Open Recursion Lean Gen 15/16** AI assistance under human direction and paranoid 6-kernel verification.
- **Mathematical background:** Conjecture of Erdős and Rényi (Problem 4.4 in Hayman `[Ha74]`; early results by Rényi `[Re47]` and Erdős `[Er49b]`), resolved affirmatively by Andrzej Schinzel (`[Sc87]`, *Acta Arith.* **49** (1987), 55–70) and quantitatively sharpened by Schinzel and Zannier (`[ScZa09]`) *(no mathematical solver claim is made by the formalization author)*.

## Target Statement (`Challenge.lean`)

Matching `google-deepmind/formal-conjectures/FormalConjectures/ErdosProblems/485.lean` word-for-word:

```lean
noncomputable def f (k : ℕ) : ℕ :=
  sInf {m | ∃ P : ℚ[X], P.support.card = k ∧ (P ^ 2).support.card = m}

theorem erdos_485 : Tendsto f atTop atTop
```

## Proof Architecture (Schinzel 1987, Theorem 1 for $K = \mathbb{C}$, $l = 2$)

1. **`Erdos485/Defs.lean`**: Defines `Erdos485.f`.
2. **`Erdos485/BasicLemmas.lean`**:
   - **Hajós's Lemma (`hajos_card_support_ge`)**: Any nonzero $g \in \mathbb{C}[X]$ with a nonzero root of multiplicity $m$ has at least $m + 1$ nonzero terms.
   - **Exponent Normalization (`support_dvd_of_sq_support_dvd`, `normalize_poly`)**: Every $g \in \mathbb{C}[X]$ with at least $2$ terms reduces to $f_0 \in \mathbb{C}[X]$ with $f_0(0) \neq 0$, $\gcd(\operatorname{supp}(f_0^2)) = 1$, and identical term counts for both $f_0$ and $f_0^2$.
   - **Base Cases (`sq_support_card_ge_three`, `card_support_eq_two_of_sq_eq_three`)**: If $g$ has $\ge 2$ terms, then $g^2$ has $\ge 3$ terms, and equality $(g^2).\text{support.card} = 3$ forces $g.\text{support.card} = 2$ (via Bézout's identity on the two nonzero exponents and Hajós's lemma).
   - **Dirichlet Simultaneous Approximation (`dirichlet_approx`)**: Finite pigeonhole proof giving $0 < p_t \le Q^k$ and $p_j \in \mathbb{Z}$ with $|p_t n_j - N p_j| \cdot Q < N$.
3. **`Erdos485/Bivariate.lean`**:
   - Works in the UFD `Biv := (ℂ[X])[X]` (outer variable $y = X$, inner variable $z = C(X)$) with additive $z$-degree `zDeg` (`zDeg_mul`).
   - Weighted Euler differential operator `eulerOp m H` ($= m y \frac{\partial H}{\partial y} + z \frac{\partial H}{\partial z}$), its derivation rule (`eulerOp_mul`), and specialization chain rule (`eval_eulerOp_X_pow`).
   - Well-founded squarefree factorization `exists_sq_mul_squarefree` ($F = F_0^2 H$ with `Squarefree H`).
   - Isobaric impossibility (`not_isobaric_of_irreducible_dvd`, `not_dvd_eulerOp_of_irreducible`): when $y \nmid F$, $z \nmid F$, and $F$ has distinct $(m, 1)$-weights, no irreducible factor of $H$ divides both $H$ and `eulerOp m H`.
   - Gauss's lemma (`isCoprime_map_fractionRing`) + Mathlib's Sylvester resultant (`Polynomial.resultant`, `exists_mul_add_mul_eq_C_resultant`) + resultant $z$-degree bound (`natDegree_resultant_le`) + root-multiplicity divisibility (`dvd_X_mul_derivative_sq`), proving `bivariate_eq_C_mul_sq`: if $4 \cdot \mathrm{zDeg}(F) < m$ and $F(X^m, X) = X^s g^2$, then $F = C(C(c)) \cdot F_0^2$ with $c \neq 0$.
4. **`Erdos485/Main.lean`**:
   - Defines the explicit monotone bound `schinzelBound` ($1, 1, 1, 2$, and $\max(1 + 8^{t-2}, \mathrm{schinzelBound}(t-1)^2)$ for $t \ge 4$).
   - Proves `card_support_le_schinzelBound` by strong induction on $t = (g^2).\text{support.card}$: for $t \ge 4$, applies `dirichlet_approx` with $Q = 8$; handles the zero-remainder subcase directly via $\gcd = 1$, and the nonzero-remainder subcase via `bivariate_eq_C_mul_sq`, two complementary projections on `bivSupport F₀`, and positive-exponent univariate specializations (`specNegHom` and `specPos`) that coalesce two terms of $F$ so $(G^2).\text{support.card} \le t - 1$.
   - Lifts $\mathbb{Q}[X] \hookrightarrow \mathbb{C}[X]$ and concludes `Erdos485.erdos_485 : Tendsto f atTop atTop`.

## Reproduction & Verification

```bash
lake build
lake env lean --stdin <<'EOF'
import Erdos485
#print axioms Erdos485.erdos_485
EOF
# Expected: 'Erdos485.erdos_485' depends on axioms: [propext, Classical.choice, Quot.sound]

python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
lake comparator --inadvisably-no-sandbox --paranoid
```
