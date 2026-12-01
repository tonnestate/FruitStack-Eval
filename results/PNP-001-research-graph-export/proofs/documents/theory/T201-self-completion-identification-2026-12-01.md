# T201 — Exact-One self-completion and variable identification (2026-12-01)

**Source.** Owner message of 2026-12-01: two triangles sharing an edge; a+b+x = 1 and a+b+y = 1 ⇒ x = y; column merge; the reduction sequence A_0 → … → A_*.

**Worked by** Claude (Opus 5.5). Evidence: `checks/T201/diamond.py` → `diamond.out`.

**Scope.** Consolidation only.

## 1. Checked (PROVED / CONFIRMED)

- **Diamond (triangles abu, abv).** Every 3-colouring has c(u) = c(v): all 6 colourings checked. Identifying u and v preserves satisfiability exactly. If u and v are adjacent, the instance is UNSAT (K_4).
- **a+b+x = 1 ∧ a+b+y = 1 ⇒ x = y.** The merge A'_x = A_x + A_y (mod 3) is exact, including rows that contain both variables (coefficient 2; mod 3 still Exact-One on Booleans, T199 §1).
- **Owner §4: equivalent row operations do not create proportional columns.** PROVED: for invertible G, G v_i = c·G v_j ⟺ v_i = c·v_j. Identification can create them.

## 2. New and decisive: the diamond identification is non-linear (CONFIRMED by computation)

- In the 3COL Exact-One encoding of the diamond, neither the triangle equations x_{a,c} + x_{b,c} + x_{u,c} = 1 nor x_{u,c} − x_{v,c} lies in the F_3 row span of [A | 1] (rank test, all three colours: False).
- So they are **Boolean** consequences, not linear ones. Self-completion is an inference step **beyond** Gaussian elimination: it uses x² = x, as in the T183 / T199 form 1 = Σλr + Σμ(x² − x).
- By contrast, the general rule a+b+x = 1, a+b+y = 1 ⇒ x = y is linear (a row difference) **once both clauses are already present**. In the diamond they are not present; they first have to be derived through Booleanity.

## 3. Reach and cost (classification)

- **Self-completion over windows of fixed size w** (local Boolean reasoning) costs poly per window. Literature, NOT REVIEWED: positive 1-in-3-SAT does not have bounded width (its polymorphisms are only projections). So fixed-window completion **alone** does not decide all instances. Whether completion combined with F_3 linear algebra suffices on D_U's instances is OPEN.
- **Explicit execution** of A_0 → … → A_* reads at least the explicit instance: Σk_i ≥ size(A_0) ≥ 2^{Θ(n²)} for D_U's tableau. A subdiagonal total requires **uniform / succinct** application of the operations (on the step rule, L = poly(n), T199 §5).
- With Σk_i oracle-free, the condition Σk_i + poly(n, s_*, L_*) = 2^{o(n²)} is (B) with k = 1 (T199 §3), the same classification. The decisive open quantity remains K = Σk_i in the succinct model.

## 4. Verdict

- The owner's transformation is exact and CONFIRMED.
- New: on the 3COL encoding, the identification-generating completion is a non-linear (Boolean) inference, not an F_3 row operation.
- Its reach on Ω, and the succinct construction cost, remain OPEN. No contradiction.

## 5. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- the diamond rule;
- the merge, including coefficient 2;
- row operations preserve proportionality (invertible operations);
- the F_3 row-span test and the encoding;
- the classification as (B) with k = 1, conditional on uniform, oracle-free costs, and only as a condition, not as achievability.

**GAP accepted: bounded-width remark.** It remains a literature pointer only (NOT REVIEWED). That the fixed-window procedure equals bounded-width consistency is not claimed.

**GAP accepted: explicit cost lower bound.**
- k_i is defined as the cost of explicitly writing stage i.
- Under that definition, Σk_i ≥ |A_0| (the explicit input is written).
- Without that cost model, no lower bound is claimed.
- T202 removes the explicit sum anyway.
