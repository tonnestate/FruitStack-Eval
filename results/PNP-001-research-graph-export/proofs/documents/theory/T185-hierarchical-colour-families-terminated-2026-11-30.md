# T185 — Hierarchical colour families F_3 × F_2: verified limits, investigation TERMINATED (2026-11-30)

Owner research order "Hierarchical Colour Families and Double Blow-Up Elimination". This investigation is subordinate to OBL-Ω. Worked by Claude (Opus 5.5), fail-fast. Recorded separately; manuscript v0.92 is unchanged.

Evidence: `checks/T185/hierarchical.py`, output in `hierarchical.out`. All arithmetic is exact (Fractions, or arithmetic mod p).

## Verified identities

**(H0) Kernel decomposition 5N = 2N + 3N.**
- Exact-One over the 6 refined colours of a vertex is one linear equation in 6 variables, so the per-vertex affine kernel has dimension 5.
- In the coordinates X_f = x_{f,0} + x_{f,1} and D_f = x_{f,0} − x_{f,1}, the X-part carries Σ_f X_f = 1 (dimension 2) and the D-part is free (dimension 3).
- The change of coordinates has determinant −2 per pair. It is therefore:
  - invertible over Q and over F_3;
  - an index-2 sublattice over Z (not unimodular);
  - singular over F_2, where X_f = D_f and the decomposition collapses.
- Boolean degrees of freedom: 6 points per vertex, i.e. log₂ 6 ≈ 2.585 bits, against 5 linear dimensions.

**(H1) Projection.** With unrestricted shades, Z_{3×2}(G) = 2^N Z_3(G), so Z_{3×2} = 0 iff Z_3 = 0, and the probabilities agree:

  Z_{3×2}/6^N = Z_3/3^N.

- Proof: an edge constrains families only.
- Exact check: all 1,099 labelled graphs with n ≤ 5, 0 mismatches.

**(H2) Compatibility tensor A_6 = A_3 ⊗ J_2.**

| Domain | rank A_3 | rank J_2 | rank A_6 |
|---|---|---|---|
| Q | 3 | 1 | 3 |
| F_2 | 2 | 1 | 2 |
| F_3 | 3 | 1 | 3 |

- Spectrum over Q: A_3 has {2, −1, −1}, J_2 has {2, 0}, so A_6 has {4, −2, −2, 0, 0, 0}.
- ker A_6 over Q = span{e_f ⊗ (1, −1)}. This is exactly the internal-difference channel D.
- So the shade channel lies in the kernel of the compatibility operator: no edge constraint sees it.

## Limitation theorem

**(H3)** Take any cut of k edges between sides A and B, with shades unrestricted (or restricted by any relation that does not involve the cut). The refined boundary compatibility matrix is

  M_6 = M_3 ⊗ J  (up to the shade multiplicities),

so rank M_6 = rank M_3, and the refined admissible boundary patterns project exactly onto the original ones.
- No previously incompatible pattern becomes compatible.
- No boundary rank shrinks.
- The two-edge-cut bound 6 − 2 − 2 = 2 permutations does not extend: for k = 3 the family part gives 6 − 2·3 = 0. Shade flips act trivially on compatibility, so they are not additional family permutations.
- Exact check: 5,717 cuts with k = 3, 4, 5 between connected sides of ≤ 3 vertices. The rank pairs (original, refined) are always equal, namely (0,0), (3,3), (6,6), (9,9) and (12,12). Projection mismatches: 0.

**(H4) Coupled shades are not automatically projection-preserving.**
- Test coupling: b_u + b_v = [d_uv = +1], with orientation u < v.
- It changes the problem:
  - on 636 of the 1,099 labelled graphs with n ≤ 5 it removes proper colourings;
  - on 168 colourable graphs it removes all of them, turning 3COL into UNSAT.
- An already-oriented triangle shows the mechanism: its proper tensions have 0 or 3 (+1)-edges around the cycle. So the parity coupling acts on the cycle space and is a different problem.
- General fact: a coupling Φ with the pointwise projection property (f ∈ COL_3 iff ∃b Φ(f, b)) leaves the family-level problem unchanged. Then b is an auxiliary witness extension. It can store, for example, the permutation bits of the witness composition (3 bits per merge, T138 (p.13)), but computing b is part of the search. Any time saving would have to come from b being cheaper to compute than f. That is a compression/advice assumption, which the order excludes.

## Assessment

1. Identities H0–H2: PROVED and checked.
2. Explicit couplings: the trivial coupling is exact and redundant. The parity coupling is not projection-preserving (H4, counterexample).
3. Projection proofs: H1 and H3.
4. Computational savings: none. The enlargement is redundant (factor 2^N), and every boundary rank is unchanged (H3).
5. Relevance to OBL-Ω: none beyond witness storage, which T138 (p.13) already provides.
6. **Decision: TERMINATE.**

Valid mathematics is preserved here. Work returns to the OBL-Ω route: the residual / representation of size 2^{o(n²)} reachable from the succinct description, (o) = (p.10) = (p.13).

Note on the owner's follow-up remarks (2026-11-30):
- **Three clocks / ternary time addresses.**
  - R_{3t}(a,d) ⟺ ∃b,c: R_t(a,b) ∧ R_t(b,c) ∧ R_t(c,d) is correct. A time address needs only Θ(n²) ternary digits.
  - The owner's counterexample F(s) = s is correct: locally valid segment witnesses need not glue.
  - ∃u ∀j ∃v R is the existing (W) / OBL-Ω form. Using colours for the digits of j is an encoding, not a new mechanism.
- **Linear algebra.**
  - Q_G = (A 0; C I_{3M}) has rank N + 3M and a kernel of dimension 2N, read off from the pivots. This is correct.
  - It equals r_Q in value only: (p.1) is the rank of the quadratic residues, a different matrix.
  - The pair K4 + isolated vertex versus K_{2,3} (both 23 / 10, colourability no / yes) is correct.
  - The external bound "ω ≤ 9/4" (repository claim) is NOT REVIEWED and not used. The published bound is about 2.371.

## Addendum (q): owner's composition algebra (2026-11-30, checked by Claude)

All of the owner's identities are correct (PROVED, elementary):
- R∘R ≡ TRUE for R(a,b) ⟺ (a−b)² = 1 over three colours.
- x^{2^T} = x² as functions on F_3 for T ≥ 1. The reduced degree in F_3[x]/(x³−x)^b is ≤ 2b, independent of T.
- A_3^T = (−1)^T I + ((2^T − (−1)^T)/3) J. The Boolean power A_3^{⊙T} = J for T ≥ 2.
- A_6^T = A_3^T ⊗ 2^{T−1} J_2.
- Two-terminal relations: under S_3 there are exactly the 4 relations {0, I, J−I, J}, closed under series composition (∘) and parallel composition (∧). This is the classical finite-state reduction for two-terminal / series-parallel graphs.

Limits (PROVED):
1. **Terminal growth.** The S_3-invariant relations on [3]^k are unions of S_3-orbits. The number of orbits is S(k,1) + S(k,2) + S(k,3) = (3^k + 3)/6 (k ≥ 1), giving 1, 2 and 5 orbits for k = 1, 2, 3. So there are 2^{(3^k+3)/6} invariant relations. The closed class is finite and small only for bounded k; for k interface variables it is doubly exponential in k.
2. **Hierarchy bound on the interface width.** Suppose D_U were decided by composing explicit interface relations of width b (3^b × 3^b Boolean tables), with K types and cost K · 3^{O(b)}. Then D_U ∈ TIME(K · 3^{O(b)}). Because D_U ∉ TIME(2^{o(n²)}) unconditionally (by construction / time hierarchy), b + log K = Ω(n²).
   - In particular K = 2^{O(n)} and b = O(n) is impossible for D_U. It would also give D_U ∈ SPACE(O(n)) ⊆ TIME(2^{O(n)}).
3. **Fast-forwarding.** R_s ∘ R_t = R_{s+t} with a small closed operator set is fast-forwarding of the transition map. No such set of size 2^{o(n²)} exists for D_U unconditionally, by 2.
   - The only remaining route is that P = NP supplies a succinct, non-tabular representation. This is exactly the open requirement (o) = (p.10) = (p.13): OBL-Ω. No new mechanism; no contradiction.

> Correction note (2026-11-30): see T189 §1 for scope and quantification corrections to this file.
