# T311: Observational winding compression (boundary projection D_B)

*Claude, 2026-12-04*

**Unchanged:** V26 and T273–T310. RustedDuck (ORQ, CONCEPT.md) was used read-only as the source of the mechanism.

## Artefacts

**Lean:** `lean/T311_BoundaryCompression.lean`
- sha256 `6013e0a9a0c44080e7580c0def8ca3f38089491200a6ca3d948b086ae957f329`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T311_BoundaryCompression.out`

**Rust:** `checks/t311/boundary.rs`, log `boundary-2026-12-04.out` (5 runs, all rc = 0).
- No enumeration of classes or colourings.

## 1. Exact projection and reconstruction (Lean)

| Lean | Statement |
|---|---|
| `projection_exact` | The restrictions to B of the feasible potentials of a winding class are **exactly** the solutions of τ_b − τ_a ≤ d(a,b), a, b ∈ B. |
| `reconstruct` | Constructive witness: t_x = min_{a∈B}(τ_a + d(a,x)) is feasible and equals τ on B. |

**Assumption:** the Lean statement uses finite shortest-path distances. In Rust, vertices unreachable from B are covered by min(t₀ + K, …), justified by T308 `feas_min`.

**Cost:** |B| Bellman–Ford runs, O(|B| n m).

**Rust** (planted n = 30, 60, 120):
- The restriction of the potential satisfies D_B.
- Twenty boundary vectors τ each give a feasible reconstruction that equals τ on B and is a proper colouring.

**Common boundary coordinates:**
- A future edge (u,v) with free winding is admissible ⇔ (2Δt + Δp) ≢ 0 (mod 3). So it sees only the boundary colouring c_B = (2t_B + p_B) mod 3.
- Different winding classes are therefore compared through the images of their D_B polyhedra in (ℤ/3)^B.

## 2. Dominance (Lean `dominance_safe`)

D¹ ≤ D² componentwise on B ⇒ every boundary vector of class 1 is realised by class 2, with a reconstruction. Class 1 can be discarded without losing any future extension.

**Rust**, D_B of a class against the classes reached by single Kempe swaps:

| Instance | Pairs | Equal | Incomparable | Dominated |
|---|---|---|---|---|
| n = 30 | 60 | 19 | 41 | 0 |
| n = 60 | 80 | 10 | 70 | 0 |
| n = 120 | 80 | 13 | 65 | 2 |

**Dominance rarely prunes.**

## 3. Limit: no uniform polynomial bound (Lean, unconditional)

| Lean | Statement |
|---|---|
| `c5_classes`, `c5_witnesses` | On C5 with boundary {0, 2} every colouring has winding ±1. Class +1 has c₂ − c₀ ∈ {0, 2}; class −1 has {0, 1}, each value attained. The images are ⊆-incomparable. |
| `product_incomparable` | Products of pairwise ⊆-incomparable nonempty factors are pairwise ⊆-incomparable. |

**Consequence:**
- For k disjoint C5 copies (n = 5k, |B| = 2k), the 2^k winding classes are pairwise nonredundant.
- By `dominance_safe` in contraposition, incomparable images force incomparable D_B. So no dominance or image-containment elimination leaves fewer than **2^{|B|/2}** states.
- Rust confirms the blocks: D_B = [[0,1],[0,0]] versus [[0,3],[−2,0]], with images {0,2} versus {0,1}. For k = 40 that is 2^40 states.

**The bound the owner asked for is false for class-level compression.**

**Remark:** in this family the *union* of images factorises over the components, so a factorised representation stays small here. Whether a polynomial representation of the union exists for all graphs is open. It is not settled by ORQ, dominance, Faraday induction, Kempe moves or YM closure (T307–T310).

## Status

- **Proved:** exact projection, reconstruction, dominance safety, and the exponential lower bound for class-level dominance pruning.
- **P = NP is not established.**
