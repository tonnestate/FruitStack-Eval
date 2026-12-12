# T298 — Polynomial odd-wheel separation; an obstruction for the whole separable family (Claude, 2026-12-04)

- Owner directive: "Constructive Polynomial Hypergraph Separation".
- The separation mechanism is the owner's: the weights w_uv = 1 − z − x_u − x_v, the parity double cover, and
  cycle extraction. Notation k = 2m + 1, as the owner agreed.
- Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged. T290–T297 unchanged.

## Artefacts

**Lean:** `lean/T298_OddWheelSeparation.lean`, sha256 `4420661fbde5df50311d3ec8b7b9a80c2d4920dd9007ca41069f071125e782de`.
- rc = 0; 0 errors, 0 warnings, no `sorry`.
- Axioms ⊆ {propext, Classical.choice, Quot.sound}.
- Log: `audits/lean-hashbound-2026-12-03/T298_OddWheelSeparation.out`.

**Rust:** `checks/t298/sep.rs`. Output in `checks/t298/sep-2026-12-04.out`, which records the sha256 of `sep.rs`
in its first line.
- Exact rationals (i128 with checked operations).
- Deterministic; no randomness.
- Every result is self-checked:
  - a violation comes with an explicit simple odd cycle;
  - no violation comes with a potential certificate for each (hub, source).

## Kernel-checked (the owner's derivation, now verified)

| Id | Statement |
|---|---|
| 298.1 `closed_weight`, `wheel_iff_weight` | For a closed walk with 2m+1 edges: W = (2m+1)(1−z) − 2Σx, and m z + Σx ≤ m ⇔ W ≥ 1 − z. |
| 298.2 `extract_odd` | With w ≥ 0, every odd closed walk contains a simple odd cycle of weight ≤ W. Constructive: split at a repeated vertex and keep the odd part. `sep.rs/extract` implements exactly this. |
| 298.2 `simple_len_ge_three` | For irreflexive H, such a cycle has length ≥ 3. |
| 298.3 `separation_exact` | A violated odd-wheel inequality with hub z exists ⇔ some odd closed walk in G[N(z)] has W < 1 − z. The right-hand side is min_v dist((v,0),(v,1)) < 1 − z, by definition of dist on the double cover. |
| 298.4 `potential_bound`, `no_violation_of_potential` | A potential p with p(b, ¬q) ≤ p(a, q) + w_ab and p(s,1) − p(s,0) ≥ 1 − z certifies that no violated cycle passes through s. Dijkstra therefore never has to be trusted: both outcomes carry a certificate. |
| 298.5 `bipartite_no_odd` | If G[N(z)] has a 2-colouring, hub z has no odd closed walk, hence no odd wheel. |

**Condition w ≥ 0.** This holds exactly when the triangle inequalities z + x_u + x_v ≤ 1 hold. `sep.rs` checks them
first; a negative weight is returned as a violated triangle cut.

## Bit complexity of the separation (paper bound; the proof is elementary, not formalised)

Setting:
- x has b bits with a common denominator D;
- n is the number of variables, and k = |N(z)| ≤ n.

Bounds:
- Weights have denominator D and numerators of O(b) bits.
- Distances are sums of ≤ 2k weights, so they have O(b + log n) bits.
- One Dijkstra run on the double cover costs O(k²) operations. Over all hubs and sources that is n · k · O(k²) ≤
  O(n⁴) additions and comparisons on O(b + log n)-bit numbers.
- Extraction costs ≤ n splits of O(n²) each.
- Certificate size: one potential of O(k) numbers per (hub, source).

**Result:** complete separation over all hubs takes O(n⁴ (b + log n)²) bit operations. That is polynomial.

## Item 3: optimisation over the implicit relaxation

- Recalled, not re-read and not formalised: Grötschel–Lovász–Schrijver (ellipsoid; equivalence of separation and
  optimisation). With polynomial separation and facet complexity O(n log n) (coefficients ≤ m ≤ n), it yields a
  polynomial feasibility test of P_OW = {x ≥ 0, EO equalities, triangles, odd wheels}.
- It is not implemented here.
- An iterated simplex with successive cuts has no polynomial bound, as the owner notes.
- **This point is overtaken by the result below:** P_OW is nonempty for unsatisfiable instances, so even an exact
  polynomial feasibility test of P_OW does not decide.

## New result — an obstruction to the whole level-0 family

**Instance.** The 3-colouring of the **Grötzsch graph** M₄ (Mycielski of C₅): 11 vertices, 20 edges, triangle-free,
χ = 4. As Positive Exact-One in the T297 encoding: 93 variables, 71 clauses.
- `sep chi3 4` exhaustively finds 0 proper 3-colourings, so the instance is **UNSAT**.
- `sep chi3 3`: C₅ has 30 colourings (control).

**At the point x ≡ 1/3** (it satisfies every 3-clause equality, so it is LP-feasible):
1. **Odd wheel and triangle inequalities:** all satisfied. `sep` gives 426 self-checked potential certificates for
   M₄ and 1416 for M₅.
2. **Paper argument, for every triangle-free G:**
   - In the conflict graph, every triangle is a clause, and two clauses share at most one variable.
   - So N(z) is a matching: for an edge uv in N(z), the triangle {z,u,v} is a clause; a second neighbour w of v
     in N(z) would put z,u,v,w into one clause.
   - A matching is bipartite, so by 298.5 there is no odd wheel.
   - Cliques have size ≤ 3 and value 1. Odd cycles: (2m+1)/3 ≤ m.
3. **Lattice forcing is immune** (generalising T297 `colourSol`):
   - Every map col: V → {0,1,2} gives an integer solution, with slack 1 − v − v ∈ {−1, 0, 1}.
   - Every coordinate attains 0 and 1, so all g_i = 1.
   - `plift eval 0` confirms SURVIVE on M₄.
4. **Positivity at level 0:** the LP is feasible (x ≡ 1/3), so there is no Farkas certificate.

**Consequence.** The combination {lattice forcing, level-0 LP/Farkas, triangle, odd-wheel, odd-cycle and
3-clique cuts} is **incomplete**, even with exact polynomial optimisation over all of it.
- The odd-wheel family certifies wheels (T297) but not triangle-free χ > 3 instances.
- Mycielski graphs M_k are triangle-free with χ = k, so the obstruction exists in every size.
- Level-1 product lift + lattice + Farkas on M₄ (`plift eval 1`): the run hit its 900 s limit without a result.
  The question is **undecided**. (Addendum 2026-12-04: M₄ is refuted by T299/T300 without a lift.)

## Item 4: generalisation

**General principle (paper level).** A family F of valid inequalities with polynomial separation and polynomial
facet complexity gives a polynomial feasibility test of P_F (GLS, recalled). F suffices exactly when P_F = ∅ for
every UNSAT instance.

Status of the separable families:

| Family | Polynomial separation | Complete for EO? |
|---|---|---|
| Triangle (clique-3) | O(n³) enumeration | No (M₄) |
| Odd cycle | Same double cover, w = 1 − x_u − x_v | No (M₄) |
| Odd wheel | 298.3 | No (M₄) |
| Lattice forcing / coordinate gcd | Polynomial normal form, recalled (Kannan–Bachem) | No (G10/F16, T293; M₄) |
| Product lift level d + Farkas | LP of size n^{d+1} | Open; M₄ at d = 1 undecided (900 s timeout) |
| General CG rounding (T297 `cut`) | Separation is NP-hard in general (recalled: Eisenbrand 1999) | — |

**Next mathematical step.** M₄/M_k is the test family for every further relation class. A candidate class is useful
only if it refutes M_k with polynomial separation. What is needed is an implicitly evaluable relation that captures
χ > 3 in triangle-free graphs. That is the "global" counting argument of the Mycielski construction, which no local
cut family sees.

## Status

- Separation: polynomial, constructive, certified on both sides (298.1–298.5).
- Not established: a complete algorithm. M₄ is a proved obstruction (exhaustive count, self-checked certificates) for
  the whole level-0 family including lattice forcing.
- **P = NP is not established.**
