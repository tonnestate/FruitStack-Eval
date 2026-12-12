# T306: Overlapping-pair transport, signless Laplacian, sign cube, 2-SAT Gram

*Claude, 2026-12-04*

**Owner directives:**
- "Recursive Spectral State Contraction and Exact Discrete Recovery" (items 1–6)
- "Continue T306 … P_ij = s_ij K_ij ≥ 0 … Test the complete pair system on B21 without seven-cycle constraints"

**Provenance:**
- The owner supplied the statements: the shared-edge sign, P = sK, the signless Laplacian, K22/XOR, the sign cube, mod 3, and the 2-SAT Gram identities.
- Claude did the Lean formalisation, the Rust implementation, the certificate and the checker.

**Unchanged:** V26 (B. Tonn, https://zenodo.org/records/24747741) and T273–T305.

## Artefacts

**Lean:** `lean/T306_StateContraction.lean`
- sha256 `a13e25dc734f9256da7ffa86cc82b54788fc81d8b64d8018e536fd982fd97cdb`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T306_StateContraction.out`

**Rust** (all in `checks/t306/`):

| Source | Purpose | sha256 prefix | Output |
|---|---|---|---|
| `pairsys.rs` | Numerical feasibility test | `575f79fa` | `pairsys-2026-12-04.out` |
| `pcert.rs` | Builds the certificate: f64 construction, exact i128 check | `2c506cda` | `pcert-2026-12-04.out` |
| `pcheck.rs` | **Independent** checker; no shared code | `086083d4` | `pcheck-2026-12-04.out` |

**Certificate:** `b21-pair-certificate.txt`, sha256 `2602b4fad893f11f2c98591cbf1cfadb53997881efda315eaa93f8da9449292a`.

**PSD decomposition:** `b21-pair-psd-K.txt`, sha256 `5537c5dc7a36ee469ecafffd7cc7688ee2b9c43ae9a1b548f7bdc0105f58a41c`.

## 1. Overlapping pairs (Lean)

Each lemma is proved pointwise for a colouring. Expected values follow by linearity.

| Lean | Statement |
|---|---|
| `shared_edge_sign` | A shared edge (a in C, b in D) gives s_C s_D = σ^C_a σ^D_b (1 − 2[i=a])(1 − 2[j=b]). |
| `pair_sign`, `pair_nonneg` | On compatible cells s_ij K_ij = m_i m_j ≥ 0. |
| `incompatible_zero` | If two shared edges make contradictory demands, K_ij = 0. |
| `row_transport` | Σ_j s_ij K_ij = m_i, by Exact-One. |

The owner's analytic simplification is therefore Lean-verified: P = sK, with incompatible cells set to zero.

## 2. B21 without seven-cycles: refuted exactly

**System:**
- X ⪰ 0 and X_ee = 1;
- 5-cycle laws (S) and (P);
- on the 455 overlapping pairs:
  - 1680 incompatible cells: K = 0;
  - 9695 sign inequalities: s·K ≥ 0;
  - row and column transport Σ s K = p;
- **no** 7-cycle equations and **no** disjoint-pair constraints.

Exact linear rank is 567 of 861, and the system is consistent.

**Numerical test (`pairsys`):**
- infeasible with PSD, with or without the disjoint-pair constraints;
- feasible without PSD.

So no LP/Farkas certificate exists, and PSD is essential.

**Certificate:**
- λ = Λ/2³⁰ (6629 nonzero), μ = U/2³⁰ ≥ 0 (441 nonzero), and diagonal D/2³¹.
- Q ⪰ 0, with exact margin c0 − tr Q = 3302067412/2³¹ = **1.537645 > 0**.

**Soundness:**
- From §1 and `ineq_certificate_sound`: δᵀQδ = L(δδᵀ) + (tr Q − c0), with L ≤ 0 on every colouring.
- So δᵀQδ < 0, which contradicts Q ⪰ 0.

**Checks:**
- `pcheck`, independent:
  - own B21 and own DFS (49 five-cycles);
  - rebuilds all 7070 rows from their labels;
  - recomputes s_ij itself and checks that Z appears only on incompatible cells and G only on compatible ones;
  - μ ≥ 0;
  - own Cholesky/Gershgorin.
- Result rc = 0. The certificate is deterministic and reproducible.

**Consequences:**
1. **B21 is refuted branch-free without seven-cycles.** The overlap transport of 5-cycle pairs replaces the 7-cycle equation aᵀXa = 9 that T304 needed. Without the overlap transport, the system is feasible: T303/T304 give an exact witness.
2. **Disjoint pairs are not needed.**
3. **Not tested:** whether the sign inequalities G are essential, or the equalities Z/R/C alone suffice. The multipliers do use 441 G rows, but necessity is not inferred from support.

**Construction (numerical, not part of the proof):**
- alternating projections, 12000 iterations;
- limit: ‖N‖² = 1.822, ‖ν‖² = 0.135;
- CGLS residual 5.4·10⁻⁴;
- ε = 0.01.

## 3. Signless Laplacian (Lean)

| Lean | Statement |
|---|---|
| `quad_H` | zᵀHz = Σ_e p_e (z_a + z_b)². |
| `quad_zero_iff` | With p > 0: zᵀHz = 0 ⇔ z_a + z_b = 0 on every edge. |

**Not formalised:**
- the rank formula 7 − b(D);
- the step from Hz = 0 to zᵀHz = 0 under PSD.

## 4. K22 (Lean)

| Lean | Statement |
|---|---|
| `k22_xor` | Support {13, 14, 23, 24} ⇒ ε₁ = −ε₂, ε₃ = −ε₄, ε₅ = ε₆ = ε₇ = s. |
| `k22_kernel` | Kernel: z₂ = z₁, z₃ = z₄ = −z₁, with z₅–z₇ free. Dimension 4, so rank 3. |

## 5. Sign cube and mod 3 (Lean)

| Lean | Statement |
|---|---|
| `flip_sum`, `adm_flip` | The flip argument. |
| `sign_cube` | (Σ a_j σ_j)² = 9 on all of {±1}^k ⇔ exactly one a_j² = 9 and all others are 0. |
| `mod3_criterion` | 3 ∣ Σ a_j σ_j for all σ ⇔ every a_j ≡ 0 (mod 3). |

## 6. 2-SAT Gram (Lean)

| Lean | Statement |
|---|---|
| `inner_g`, `impl_gram` | ⟨v_ℓ, v_¬m⟩ = 0 ⇒ ‖v_m − v_ℓ‖² = p_m − p_ℓ. |
| `path_mono` | p is monotone along implication paths. |
| `path_eq` | Within an SCC the vectors are equal. |
| `scc_contradiction` | ℓ and ¬ℓ in one SCC with g ≠ 0 is a contradiction. |
| `sat_gives_vectors` | Every satisfying assignment gives a rank-one Gram solution. |

**Not formalised:** the converse (vector-feasible ⇒ satisfiable). That is Aspvall–Plass–Tarjan via SCC topological order, so the "exact SDP equivalence" in Lean is one-sided plus APT.

**Larger domains:** not handled.

## 7. Universality: precise failure point

- All constraints in §2 live on 5-cycles and their overlaps.
- At girth ≥ 6 there are no 5-cycles, and the system is empty. The T304 boundary also holds: X = I at girth ≥ 8.
- The B21 success is therefore an instance result, **not** a universal decision procedure.
- **Exact SDP feasibility in bit complexity:** not shown to be polynomial.
- **Contraction toward XOR/2-SAT (§3–6):**
  - It applies only to *satisfiable* instances with forced kernels, i.e. rank drop.
  - It was not tested on a 3-colourable instance here.
  - Next step: a girth-5 3-colourable graph, using the pair-system point and its kernel, then XOR/2-CNF extraction and an SCC solver in Rust.

## Status

- **Proved (Lean):** §1, §3 (quadratic form and kernel), §4, §5, §6 (one direction).
- **Proved (exact, independently checked):** B21 is infeasible for the 5-cycle pair system without 7-cycles.
- **Not established:**
  - universal completeness;
  - a polynomial construction;
  - the converse of §6 in Lean.
- **P = NP is not established.**

---

# Part B: constructive contraction to XOR/2-SAT, general cycle lengths, completeness question

*Owner directive, 2026-12-04: "Continue T306 … constructive state contraction … arbitrary odd-cycle lengths … prove completeness and polynomial bit-complexity".*

## B1. Artefacts

**Lean:** `lean/T306_Contraction.lean`
- sha256 `99eac487318d8d3e7e906ead8fa9f6d04fdb9cced14b819bf854a39aeaf12a06`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T306_Contraction.out`

**Rust:**

| Source | sha256 | Output | Purpose |
|---|---|---|---|
| `checks/t306/contract.rs` | `c24c4111…` | `contract-2026-12-04.out` | The pipeline |
| `checks/t306/brute.rs` | `365691d1…` | `brute-2026-12-04.out` | **Validation only**: deterministic exhaustive colouring |

## B2. Exact encoding and generalised laws (Lean)

| Lean | Statement |
|---|---|
| `proper_iff_delta` | An edge is proper ⇔ c(v) − c(u) = ±1 in ZMod 3. |
| `cycle_sum_zero`, `encode_sound` | Every cycle (odd **and** even, any length) satisfies 3 ∣ Σσδ. |

The converse (δ with all cycle sums ≡ 0 ⇒ colouring) holds by spanning-tree prefix sums. It is not formalised. Instead, every witness is checked edge by edge in Rust.

| Lean | Statement |
|---|---|
| `neg_symmetry` | δ → −δ preserves every law. So the first fix is w.l.o.g., and this is used in the soundness of decimation. |
| `odd_winding` | Odd L: Σε = 3w with w odd and \|3w\| ≤ L. |
| `winding_unique_below_nine` | For L < 9, w = ±1. This gives Exact-One at 5 and Exact-Two at 7. |
| `two_windings_at_nine` | From L = 9 on, the winding is not unique (Σ = 3 and Σ = 9 both occur). |

**Generalisation to arbitrary lengths:**
- A bag's states are all admissible sign vectors (all windings), not just a minority position.
- The overlap laws are agreement on shared edges and shared edge pairs.
- For L = 5 these are exactly P = sK plus the incompatible cells (Part A §1).

## B3. Contraction steps: soundness and exactness (Lean)

| Lean | Statement |
|---|---|
| `bag_step_sound` | Filtering a bag by domains and relations and projecting the result never loses a solution. |
| `implication_path`, `forced_literal`, `scc_refutes` | The 2-CNF closure is sound. Forced literals are sound. ℓ and ¬ℓ in one SCC is a refutation. |
| `two_decomposable_exact` | If every bag is cut out by its binary projections, the 2-SAT solutions are exactly the solutions. |
| `xor_relation` | A relation with support {(a,c), (¬a,¬c)} is the equation x ⊕ y = c. |

## B4. Pipeline `contract.rs` (deterministic, integer-only, polynomial for fixed Lmax)

1. Bags: all cycles of length ≤ Lmax.
2. Propagation to a fixpoint across bags, unary domains, binary relations and the 2-CNF closure.
3. SCC test.
4. APT solution, then colouring by tree prefix sums, then an edge-by-edge check.
5. Otherwise decimation:
   - the first fix is w.l.o.g.;
   - singleton consistency (`sac`) is applied after it;
   - **REFUTED** is reported only when every fix was forced. This soundness bug was found and fixed during development.

**Benchmark** (Lmax 5–9). Every outcome agrees with `brute`.

| Instance | χ | Odd girth | Result |
|---|---|---|---|
| K4, W5, W7 | 4 | 3 | REFUTED by propagation (no branching) |
| Grötzsch M(C5) | 4 | 5 | REFUTED by forced decimation |
| M(M(C5)) | 5 | 5 | REFUTED by SAC |
| M₂(C7) | 4 | 5 | REFUTED by SAC |
| C13(1,5) | 4 | — | REFUTED by SAC |
| GP(5,2), GP(7,2), GP(7,3), GP(9,2) | 3 | 5 | WITNESS, verified |
| GP(11,3) (girth 6), GP(13,5) (girth 7) | 3 | ≥ 6 | WITNESS, verified |
| **B21**, Lmax 5 and 7 | 4 | 5 | **INCOMPLETE**: needs 2 free choices |
| **M₃(C7)**, Lmax 7 and 8 | 4 | 7 | **INCOMPLETE** |
| **M₄(C9)**, Lmax 9 | 4 | 9 | **INCOMPLETE** |

**Separation:**
- On B21 the PSD pair system (Part A §2) refutes, while bag consistency + 2-CNF + SAC does **not**.
- So PSD is a genuine strengthening there. It is not needed for witness extraction on colourable instances.

## B5. Completeness: the precise result

**Claim (proved by elementary argument; not formalised):** for every fixed Lmax the mechanism is **not** complete.

**Argument:**
1. On a graph with no cycle of length ≤ Lmax there are no bags.
2. Propagation then never yields a contradiction, so the pipeline never outputs REFUTED.
3. The PSD variant behaves the same way: X = I satisfies all constraints (T304 boundary).
4. Non-3-colourable graphs of arbitrarily large girth exist (Erdős 1959). This is recalled, not re-read and not formalised; it enters as a hypothesis.

**Measured:** already at small odd girth the level is insufficient: B21; M₃(C7) up to Lmax 8; M₄(C9) at Lmax 9.

**Growing Lmax:**
- A bag has up to 2^L states.
- The number of cycles of length ≤ L grows as n·Δ^{L−1}.
- For L = Θ(log n) the method is quasi-polynomial at best. Completeness is not shown there either.
- For L = Θ(n) it is exponential.

**Recalled barriers** (not re-read, not used in the argument above):
- 3-COL does not have bounded width (Feder–Vardi).
- Constant-level SDP hierarchies decide exactly the bounded-width CSPs (Thapper–Živný).

So no fixed level of these propagators, even with PSD, can be complete.

**Bit complexity:**
- The combinatorial mechanism is integer-only and polynomial for fixed Lmax.
- Exact SDP feasibility is **not** shown to be polynomial (Part A §7).

**Status:**
- The directive "prove completeness and polynomial bit complexity" could **not** be fulfilled.
- At every fixed level, completeness is false (modulo Erdős).
- A complete polynomial variant would imply P = NP. **P = NP is not established.**

---

# Part C: implicit PSD overlap system, linear winding contraction (L1), M₃(C7)

*Owner directive, 2026-12-04: "generalized PSD overlap system on M₃(C7) … implicit cycle-state representations … recursive contraction through fundamental cycles and shared paths … completeness and polynomial bit-complexity".*

## C1. Artefacts

**Lean:** `lean/T306_Implicit.lean`
- sha256 `9693e21cd9e590050f772d4c96c57b7009b56c43fd073cc160a1fee709e099f8`
- rc = 0, no `sorry`
- log: `audits/lean-hashbound-2026-12-03/T306_Implicit.out`

**Rust** (all in `checks/t306/`):

| Source | sha256 prefix | Output | Purpose |
|---|---|---|---|
| `gpsd.rs` | `8d61d67f` | `gpsd-2026-12-04.out` | Implicit PSD overlap system |
| `lincontract.rs` | `caf7c145` | `lincontract-2026-12-04.out` | L1 refuter, exact over ℚ |
| `l1check.rs` | — | `l1check-2026-12-04.out` | **Independent** checker; includes a negative control |

**Certificates:** `l1-cert-gmyc_<k>_<r>.txt`.

## C2. Implicit cycle-state representation (no state enumeration)

For windings ±1 (L < 9), each cycle enters through O(L²) linear forms in X. The Exact-Two hull H' = T'XT' comes from Lean T305.

| Cycle type | Law | Lean |
|---|---|---|
| 4-cycles | Σ = 0, i.e. the kernel equation Xa = 0 | `four_cycle_zero` |
| 6- and 8-cycles | aᵀXa ≤ 36 | `six_eight_bound` |
| 7-cycles | aᵀXa = 9, plus the hull | — |
| Shared edge between two cycles | Four linear sign laws for E[s s' m_a m_b], E[s s' m_a], E[s s' m_b], E[s s'] | `overlap_sign_laws` |

**Size:** O(L_C · L_D) per shared edge, instead of C(L,2)² states.

**Validation:** on C21(1,4), which is 3-colourable and has 4-, 7- and 8-cycles and 9009 overlaps, X = δδᵀ of a real colouring violates 0 of 2234 + 70455 rows.

**M₃(C7):**
- The **equalities alone** are inconsistent (exact, mod 2⁶¹−1). The inconsistency is already there with the 4-cycle kernels plus the 7-cycle norms.
- PSD is therefore not needed. That led to C3.

**From length 9 on** the winding is not unique (`two_windings_at_nine`, Part B). For those cycles the implicit laws above do not apply as they stand.

## C3. Linear winding contraction L1 (degree 1 in δ)

**Facts:**
- a·δ = 0 on every 4-cycle (`four_cycle_zero`).
- a·δ is odd on every odd cycle (`odd_cycle_odd`).

**Criterion L1** (`l1_sound`, `l1_refutes`): if q·a_C = Σ y_i a_{C4,i} with q ≠ 0, then q·(a_C·δ) = 0, which contradicts oddness. G is not 3-colourable.

**Special case:** if G is non-bipartite and the 4-cycles span the cycle space Z(G) ⊗ ℚ (rank μ = m − n + c), then G is not 3-colourable.

**Cost:**
- exact rational elimination, polynomial;
- 4-cycles: at most O(m²) candidates;
- no state enumeration and no PSD.

**Results** (exact; `l1check` independent; rc = 0):
- Refuted, with 4-cycle rank = μ every time:
  - Grötzsch;
  - M₃(C5), M₄(C5);
  - M₂(C7), **M₃(C7)**;
  - M₂(C9), M₃(C9), M₄(C9);
  - M₃(C11), M₅(C11);
  - M₆(C13): odd girth 13, 79 vertices.
- Example certificate for M₃(C7): 2·a_C = Σ ±a_{C4} over 21 four-cycles.
- Not refuted: the colourable controls, and also **B21** (no 4-cycles) and **C13(1,5)** (4-cycle rank 12 < μ = 14).

**Context (recalled, not re-read):** generalised Mycielski graphs are non-bipartite quadrangulations of the projective plane, which are 4-chromatic (Youngs). L1 is a rational-homological version of that argument.

## C4. Recursion over fundamental cycles: exact formulation and limit

**Windings form a ℤ-linear functional** w: Z(G) → ℤ, with w(x) = x·δ/3. The fundamental cycles of a spanning tree form a ℤ-basis, and shared paths give the relations w(C) − w(D) = w(C Δ D).

**Necessary conditions** on every cycle C:
- w(C) ≡ |C| (mod 2);
- |3w(C)| ≤ |C|;
- w(C) = 0 for |C| = 4.

**L1 is the linear part of this:** exact zeros plus parity. In lattice form the general criterion (an odd-parity vector in the saturation of the 4-cycle span) can be decided in polynomial time via the Smith normal form. The implementation tests explicit odd cycles up to L_max together with the full-rank criterion.

## C5. Completeness and bit complexity

**Not established. Precise failure points:**
1. **L1 needs 4-cycles.** At girth ≥ 5 (B21) or girth ≥ 6 it never fires. With partial rank (C13(1,5)) it does not fire either.
2. **The windings are integer-valued with interval and parity constraints.** Full feasibility is an integer program in μ dimensions. Sufficiency (windings ⇒ ±1 realisation) is open and is itself again a Exact-k cover problem along the cycles.
3. **PSD level:** the bounds from Part B §5 still apply (the fixed-length boundary at high girth).

**What does hold:**
- L1 is polynomial, exact (rational/integer) and sound.
- On the entire tested Mycielski family M_r(C_k) it is a complete refuter.

**P = NP is not established.**

---

# Part D — Fixed windings as difference constraints (owner directive 4)

**Artefacts:**
- `lean/T306_Windings.lean` (sha `15d67cce…`, rc = 0, log `audits/lean-hashbound-2026-12-03/T306_Windings.out`).
- `checks/t306/winding.rs` (sha `e37f6f36…`), log `checks/t306/winding-2026-12-04.out`.

## D1. Equivalence (Lean)

| Lean | Statement |
|---|---|
| `colourable_iff_winding` | For any 0/1 labelling p: G is 3-colourable ⇔ ∃ w, t with δ = 2Δt + Δp + 3w odd and in [−1, 1]. |
| `colouring_of_data`, `data_of_colouring` | Both directions are constructive. The colour is c = (2t + p) mod 3; the backward map uses φ = (4c + 3p) mod 6. |
| `edge_difference` | With w fixed and r = Δp + 3w odd, the edge condition is exactly (−1 − r)/2 ≤ t_v − t_u ≤ (1 − r)/2. |
| `edge_even_infeasible` | If r is even, the edge is infeasible. |
| `cycle_certificate` | An infeasible winding has a cycle with \|3W(C)\| > \|C\|. |

**Not formalised:** Bellman–Ford sufficiency. Rust checks every colouring it reconstructs.

## D2. Rust

- **validate:** windings taken from exhaustively found colourings are always solved.
- **enum:** M₃(C7) has 0 / 41472 admissible windings; GP(11,3) has 288 / 186624; GP(13,5) has 624 / 373248.
- **pool-tabu selection (heuristic, not guaranteed):**
  - All planted instances with n = 30 and 60 are coloured. Rounds grow strongly: 74–10291.
  - n = 120, d = 4.0: coloured in 1394–3780 rounds.
  - n = 120, d ≥ 4.5: timeout at 300 s.

## D3. Consequence

Winding selection is equivalent to 3-COL (D1). A polynomial selection procedure would itself prove P = NP.

---

# Part E — Owner analysis "Exact Global Winding-Lattice Decision" (2026-12-04)

**Artefacts:**
- `lean/T306_Lattice.lean` (sha `5b1c87ac…`, rc = 0, no sorry, log `audits/lean-hashbound-2026-12-03/T306_Lattice.out`).
- Rust mode `sep` in `winding.rs`.

## E1. Item 1 — reconstruction

The owner's x/b formulation is the same as D1 under δ = 2x − 1 (`boolean_form`):
- b = (3w + C1)/2;
- the kernel of C is the coboundaries Δt;
- 0 ≤ x ≤ 1 gives the difference constraints of `edge_difference`.

Bit complexity of the inner problem: for fixed w, Bellman–Ford runs in O(nm) with integers of size O(n + ‖w‖).

**Status:** the analytic closure of the reverse direction is confirmed (`colourable_iff_winding`). The Bellman–Ford step is checked in Rust, not formalised in Lean.

## E2. Item 2 — rounding and separation

**Lean, verified:**

| Lean | Statement |
|---|---|
| `U_congr` | U(L) ≡ 3L (mod 6). |
| `U_table` | The owner's table for L = 3…12 is confirmed. |
| `r_subadditive` / `U_superadditive` | U(L₁) + U(L₂) ≤ U(L₁ + L₂) — the owner's claim is correct. |
| `violation_iff` | 3W > U(L) ⇔ Σs < r(L). |
| `no_violation_additive` | Decomposition step: a violating closed walk contains a violating simple cycle. |

**Rust oracle (`sep`):**
- Three-layer graph (v, L mod 3); Dijkstra from every (v, 0), since s ≥ 0.
- Violation ⇔ dist(v,1) < 4 or dist(v,2) < 2. Walks with L ≡ 0 never violate.
- The violating closed walk is decomposed into simple cycles; the extracted cycle is verified to be simple and violating.
- Cost: O(n · m log n), with rational δ = d/Q.
- Validation against exhaustive simple-cycle enumeration: 400/400 agreement on each of K4, W5, W6, Petersen, GP(7,2), Grötzsch and B21.

## E3. Item 3 — limit (Lean)

**`rounding_redundant`:** for integer w of the correct parity (w ≡ L mod 2), |3w| ≤ L ⇔ |3w| ≤ U(L). The parity rounding therefore cuts **only fractional points**: (P_G^round) ∩ Λ_G = P_G ∩ Λ_G.

**`origin_feasible`:** δ = 0 (w = 0) satisfies every rounded inequality, since r(L) ≤ L for L ≥ 2. So the rounded rational system stays feasible at the origin.

Together: **no separation over this family can decide P_G ∩ Λ_G ≠ ∅.**

By D1, the decision problem P_G ∩ Λ_G ≠ ∅ is 3-COL itself. A deterministic polynomial lattice compensation would therefore *be* the P = NP proof; there is no formulation of it that is easier than the problem. No such procedure was found.

**What it would have to achieve:**
- Cuts that are valid for Λ_G (parity class C1 + 2ℤ^μ) **and** couple several cycles non-additively.
- Their family must not be closed under rational separation along cycle sums: any family closed that way contains 0.

## E4. Status

- **Proved:** items 1 and 2 (Lean + Rust).
- **Item 3:** open, and identical to 3-COL ∈ P.
- **Item 4 (completeness + polynomial total bit complexity):** not established.
- **P = NP is not established.**

---

# Part F — Equality-only pair system, Z_q contraction over pair bags (owner directive 2026-12-05)

*Owner directive, 2026-12-05: "Continue T306 … P_ij = s_ij K_ij ≥ 0 … set incompatible entries to zero … B21 without seven-cycle constraints … exact certificate or feasibility witness … contraction toward XOR and 2-SAT."*

The directive's core was already established in Part A §1–2 (2026-12-04).

**Re-verification 2026-12-05:**
- `pcheck` on `b21-pair-certificate.txt`: rc = 0, margin 1.537645, sha256 of the certificate unchanged (`2602b4fa…`).
- Lean, run via `cd /opt/lean-mathlib && lake env lean <file>`: rc = 0 and 0 errors/sorry for T306_StateContraction, T306_Contraction and T306_Implicit.

## F1. Sign inequalities are NOT needed (closes Part A §2, point 3)

**Who did what:**
- Codex worker (FruitStack Codex/Luna route): `pairsys_nosign.rs`, `pnscert.rs`, `pnsdualcheck_retry.rs`.
- Claude: verification.

**System:**
- included: X ⪰ 0, X_ee = 1, (S), (P), K = 0 on the 1680 incompatible cells, row and column transport Σ s K = p;
- excluded: the 9695 sign rows s·K ≥ 0, the disjoint-pair rows and the 7-cycle equations.

**Numerical evidence:**
- equality residual 3·10⁻¹⁴;
- min eig stays at −0.109 after 3000 iterations (`nosign-2026-12-05.out`);
- control `nodisj-control-2026-12-05.out`.

**Exact certificate:** `checks/t306/b21-nosign-certificate-2026-12-05.txt`, sha256 `8f438736…83a6ad`.

| Row type | Count |
|---|---|
| S | 49 |
| P | 980 |
| Z | 1680 |
| R | 1960 |
| C | 1960 |
| G | 0 |
| inequality rows / μ | 0 |

- Diagonal D/2³¹.
- Margin c0 − tr Q = 88506208/2³¹ = **0.041214 > 0**.
- Q ⪰ 0 exactly: Q = (KKᵀ + R)/2⁴⁰ with R diagonally dominant (`b21-nosign-psd-K-2026-12-05.txt`).

**Checker:** `pnsdualcheck_retry.rs`, an adaptation of the independent `pcheck.rs`.
- It additionally rejects every non-equality row.
- Claude re-ran it 2026-12-05 in a separate scratch directory: rc = 0.
- Negative control: a certificate with a G row is rejected (`nosign-check-negative-2026-12-05.out`, rc = 101).

**Audit note:** the first checker run had rc = 1. The retry changes ONLY the float shift used to *search* for a Cholesky factor (0.001 → 0.0005 … 0.00001). The acceptance test, exact integer diagonal dominance of R, is unchanged, so soundness is unaffected. Prediction files are pre-registered (`nosign-*-prediction-2026-12-05.txt`).

**Theorem (BEWIESEN, exact certificate, independently re-checked).** B21 is refuted by the equality-only overlapping-pair system, which consists of:
- the exact linear transport P = sK with incompatible entries set to 0;
- the 5-cycle laws;
- X ⪰ 0.

Sign inequalities, disjoint pairs and 7-cycles are not needed.

**Soundness:** every row is an *equality* valid on every colouring (Part A §1, Lean `pair_sign`, `incompatible_zero`, `row_transport`). So L(δδᵀ) = 0, which forces δᵀQδ = tr Q − c0 < 0 and contradicts Q ⪰ 0.

## F2. Contraction toward XOR: Z_q affine hull over cycle and pair bags (`bagz`)

**Artefacts:**
- `checks/t316/src/bin/bagz.rs` (Rust, chain-ring code in `checks/t316/src/chain_inc.rs`);
- the independent checker `checks/t316/src/bin/bagcheck.rs`, which shares no code with bagz;
- log: `checks/t306/bagz-2026-12-05.out`, with source hashes.

**Method:**
- Bags: every cycle of length ≤ Lmax, and every pair of cycles sharing ≥ 1 edge. The joint states of a pair bag are exactly the compatible cells of K; incompatible cells are absent.
- Valid forms: the Z_q affine hull of the bag states (q ∈ {8, 9, 5, 7}). The variables are d_e (degree 1), plus d_e·d_f with `deg2`.
- Global elimination over each chain ring Z_{p^k}.
- Sound by Lean `encode_sound`.
- Over Z_8, "0 ≡ 4" means an XOR (F₂) contradiction in the lifted variables.

**Results (Lmax = 5, i.e. no 7-cycles):**

| Graph | χ | deg 1 | deg 2 |
|---|---|---|---|
| K4 | 4 | REFUTED Z_8, 6 forms | |
| Grötzsch | 4 | REFUTED Z_8, 10 forms (= L1) | |
| M(Grötzsch) | 5 | REFUTED Z_8, 10 forms | |
| **C13(1,5)** | 4 | consistent | **REFUTED Z_8, 150 forms, branch-free** |
| **B21** | 4 | consistent | **consistent** (ranks Z_8 572, Z_9 766, Z_5/Z_7 567; 4 min 44 s) |
| GP(7,2), Petersen (controls) | 3 | consistent | consistent |

**C13(1,5) — new.** Previously, L1 failed on it (4-cycle rank 12 < μ = 14) and `contract.rs` needed SAC branching.
- Certificate `checks/t306/c13-bagz-deg2-certificate-2026-12-05.txt` (sha256 `099d363a…`).
- `bagcheck`: rc = 0 after checking 1424 bag states.
- Grötzsch certificate `grotzsch-bagz-certificate-2026-12-05.txt`: rc = 0.
- Two tamper controls (a multiplier and a right-hand side) were rejected.
- **Status: BEWIESEN** (exact Z_8 certificate, independently checked) that C13(1,5) is not 3-colourable via degree-2 pair-bag XOR contraction.

**Separation on B21 (empirical, exact for this instance):**
- degree-2 Z_q-linear contraction of the complete pair system: **consistent** for every q tested;
- the same equalities plus PSD over ℝ: **refuted** (F1).

So the essential ingredient for B21 is real positivity, not the sign inequalities and not modular linear algebra. Prediction before measurement (B21 not refuted by bagz, Grötzsch refuted): confirmed.

**Blind-encoding note (negative result, recorded):** `lhull` on positive 1-in-3 encodings of 3-COL refutes nothing:
- one-hot encoding: refutes nothing; δ is nonlinear in those variables;
- exact pair encoding with per-vertex FALSE gadgets: Grötzsch is NOT refuted at K ≤ 30, because one 4-cycle law needs ≈ 52 clauses, which exceeds the BFS model cap.

So BFS regions are the wrong bags. The cycle and pair bags are what makes the contraction work. **Open:** blind discovery of such bags.

## F3. Status

**BEWIESEN:**
- F1: B21, equality-only pair system plus PSD;
- F2: certificates for C13(1,5), Grötzsch and K4.

**OFFEN:**
- whether a polynomial-size exact PSD certificate exists in general; the Part A §7 / Part B §5 limits still apply at girth > Lmax;
- a degree-2 XOR contraction for B21 with Lmax = 7. Measured 2026-12-05 (`checks/t306/bagz-b21-lmax7-2026-12-05.out`):
  - setup: 289 cycles, 25410 pair bags, 9.27 M states;
  - degree 1: consistent for every q;
  - degree 2: **Z_8 consistent** (rank 723 of 165062 forms);
  - degree 2, Z_9: INCONCLUSIVE at the time (timeout at 3000 s). **Resolved in G4: consistent, with an exact, independently checked witness.**
- converse 2-SAT direction in Lean (Part A §6).

**Lean (2026-12-05):** `lean/T306_BagCert.lean` (sha `7b8fb2ad…`, rc = 0, no sorry, 635 s): `bag_comb_zero`, `bag_cert_sound`, `bag_cert_sound_bool` — soundness of the Z_q certificate step used by bagcheck/lhcheck. All five earlier T306 Lean files re-checked rc = 0.

**P = NP is not established.**

# Part G — What real positivity adds over modular contraction (owner directive 2026-12-05, "Continue T306 Part F")

*Claude, 2026-12-05. Wissenschaftliche Methode applies.*
- **New Rust:** `checks/t306/fourier.rs` (sha256 `74fe41a37d91ae3b…`, final version; see the provenance line in the log) and `checks/t306/qmodes.rs` (`10804d398f1389ac…`).
- **Logs:** `checks/t306/fourier-2026-12-05.out` (deterministic; regenerate with `rustc -O fourier.rs` and the argument list given in the log header) and `checks/t306/b21-fourier-affine-2026-12-05.txt`, the exact affine parametrisation.

## G1. Exact symmetry reduction (BEWIESEN, elementary + exact computation)

**Symmetry.** ρ: x_i ↦ x_{i+1} (indices mod 7 inside each of the vertex classes a, b, c) is an automorphism of B21. It preserves the orientation of the edge list e = 6i + t, so it acts on X by permuting entries.

**Reduction.** The feasible set {X ⪰ 0, rows S, P, Z, R, C} is convex and ρ-invariant. So it is non-empty iff it contains a ρ-invariant point (average over the orbit).

**Exact computation** (`fourier.rs`, i128 rational elimination):
- rows: 49 S, 490 P, 1680 Z, 4550 R/C;
- after projection: 708 distinct rows;
- 123 orbit variables, rank 81, consistent;
- result: a **42-dimensional affine family** 𝒜 of invariant moment matrices, all equalities exact.

Every element of 𝒜 is block-circulant. Its spectrum is the union of the spectra of four Fourier blocks: H₀ (real 6×6) and H₁, H₂, H₃ (Hermitian 6×6; H₇₋ₖ = conj Hₖ).

## G2. Which positivity conditions refute B21 (numerical evidence; exactness noted per line)

The numbers below come from Adam ascent on a soft-min of λ_min over 𝒜, so they are lower estimates of max λ_min.
- **λ > 0 results are feasibility witnesses** up to f64 rounding (margin ≥ 0.098).
- **λ < 0 results are evidence only.** The exact refutation is the F1 certificate.

| PSD imposed on | max λ_min found | verdict |
|---|---|---|
| all modes 0–3 | −0.0917 | infeasible (exact certificate F1) |
| a single mode k (0, 1, 2 or 3) | 98.3 / 48.8 / 39.4 / 18.3 | feasible, unbounded direction |
| any two modes | 0.16 – 1.07 | feasible |
| {0,1,2}, {0,1,3}, {0,2,3} | 0.34, 0.14, 0.098 | feasible |
| **{1,2,3}** (all twisted modes, mode 0 omitted) | **−0.0525** | **infeasible (numerical)** |
| every bag submatrix (504 bags: 49 five-cycles plus 455 edge-sharing pairs) | **+0.2105** | **feasible** |

**Content of the existing exact certificate** (`qmodes.rs` applied to `b21-nosign-psd-K`):
- tr(P_k Q) shares: mode 0 5.4 %, mode 1 33.8 %, mode 2 23.8 %, mode 3 37.0 %.
- So 94.6 % of the certificate lies on the twisted modes. This matches the table: mode 0 is not needed.

**Findings:**
- (a) The refutation couples all three non-trivial characters of ℤ₇. No proper subset of the twisted modes suffices, and the trivial mode (the quotient graph B21/ℤ₇) is not needed.
- (b) Positivity is **global**:
  - Degree-2 PSD of every bag's principal submatrix of X, plus all equalities, is feasible with margin 0.21. This is NOT the strongest bag-local positivity: bag-state moments / local convex hulls are stronger (see the refuter note below).
  - The pattern graph of co-occurring entries is complete (861/861 pairs), so the minimum-degree chordal extension is the full 42-clique.
  - Consequently, no chordal / clique-tree decomposition (Grone–Johnson–Sá–Wolkowicz 1984, EXTERN) splits the PSD condition into smaller bags.

**(b) upgraded to BEWIESEN (exact, 2026-12-05).** Witness: `fourier bags`, last line of `fourier-2026-12-05.out`.
- z is rounded to ℤ/2¹⁶, giving an exact rotation-invariant rational X with denominator D = 786432. It satisfies all 708 projected equality rows *exactly*; for invariant X these are exactly the original rows.
- Each of the 504 bag submatrices M is proved PSD in integers: M = KKᵀ/2⁴⁰ + R/(2⁴⁰·D) with R = 2⁴⁰·M_n − D·KKᵀ diagonally dominant.
- Therefore every degree-2 principal-submatrix PSD constraint on a single bag is satisfied by a point of the equality family. No refutation uses only these.

**Refuter addendum, 2026-12-05.**
- An independent REFUTE review confirmed G1, G2(a) and G2(b) as computed, re-running with `-C overflow-checks=on`.
- The reviewer's own LP probe found the following FEASIBLE (HiGHS status 0): each bag's restriction of X lies in the convex hull of the sign-Grams of that bag's local colourings, with the bags coupled only through degree-2 entries.
  - Status: discovery. It is a reviewer probe in Python, outside the project artefacts, not yet reproduced in Rust.
- The local-marginal-polytope version, in which bags agree on shared state marginals, is **OFFEN**: it timed out at 590 s.
- Exact next probe: that LP without a time limit, in Rust.

**(a) upgraded to BEWIESEN (exact, independently checked, 2026-12-05).**
- Certificate: `checks/t306/b21-mode123-certificate-2026-12-05.txt`, produced by `CERT123=1 fourier 1,2,3`. It was built by alternating projections, then rounded to ℤ/2²⁴.
- Independent checker: `checks/t306/m123check.rs`. It shares no code with `fourier.rs` and has its own rows, orbit map and exact elimination. Log: `m123check-2026-12-05.out`, rc = 0. A tamper control is rejected.
- The checker verifies, for a ℤ₇-invariant Q:
  - Q·P₀ = 0;
  - ⟨Q, X⟩ is constant on the exact affine family of invariant X (rank 81 / 123), with value −201575808/(2²⁴·12) ≈ −1.001 < 0;
  - Q ⪰ 0, via its 36×36 compression to the complement of mode 0 (integer KKᵀ plus a diagonally dominant R).
- Hence no X satisfies all equalities with (I−P₀)X(I−P₀) ⪰ 0. **Positivity of the ℤ₇-invariant part (mode 0) is not needed.**
- The fact that each proper subset of {1,2,3} is insufficient remains numerical evidence (G2 table).

**Status of (a) and (b):**
- The feasibility side is empirical with large margins. The exact next probe is to re-verify each witness in rationals with an LDLᵀ check.
- The infeasible {1,2,3} row is OFFEN until an exact mode-restricted certificate exists. The next probe is to build Q with Q·(mode-0 subspace) = 0 and check it with the F1 checker scheme.

## G3. The invariant lost by modular contraction (BEWIESEN)

**Proposition G3.** Let I be any system of polynomial equalities over ℤ, and q ≥ 2. Then the real refutation scheme "−c = σ + Σλ_r f_r with σ a sum of squares and c > 0" has no ℤ_q analogue: over ℤ_q every element, in particular −c, is a sum of squares.

**Proof.** −c ≡ (q·c − c)·1² is a sum of (q−1)c squares of the constant 1.

Equivalently, by Artin–Schreier, a ring in which −1 is a sum of squares admits no ordering, and ℤ_q is such a ring. So positivity information is carried only by the archimedean place (ℝ), and modular contraction sees only the finite places.

**Consequences:**
- **Hasse–Minkowski reading.** For quadratic forms over ℚ, the complete invariants are:
  - the signature, at ℝ;
  - discriminant and Hasse invariants, at the ℚ_p.

  The ℤ_q hull of the bag states sees the p-adic (lattice and torsion) data. PSD is precisely the archimedean invariant (Sylvester inertia).
- **B21 is the separating instance.** Hasse–Minkowski here is an *interpretation*, not a theorem about this feasibility problem. ℚ_p-consistency follows automatically from ℚ-consistency (rank 81).
  - every *tested* ℤ_q is consistent (`bagz` deg 2: ℤ₈, ℤ₉, ℤ₅, ℤ₇ at Lmax 5; G4 for Lmax 7);
  - the archimedean place refutes (F1).
- **Lost inequalities, concretely:**
  - not the sign rows (F1 shows they are unnecessary);
  - not bag-local positivity (G2 b);
  - it is the global inertia condition "the invariant Gram has no negative direction" in the twisted modes 1–3.

**G3′. Number-field form of the positivity invariant (BEWIESEN, elementary).**
- For a rational ℤ₇-invariant X, the twisted blocks are H_k(X) = Σ_d x(d) ζ₇^{kd}, with entries in ℚ(ζ₇).
- For σ_a ∈ Gal(ℚ(ζ₇)/ℚ), σ_a(H₁) = H_a. Also H_{7−k} is the complex conjugate of H_k.
- So "H₁, H₂, H₃ ⪰ 0" says exactly that the Hermitian form H₁ over the CM field ℚ(ζ₇) is positive semidefinite at **all three real places** of K = ℚ(ζ₇)⁺ = ℚ(cos 2π/7). In other words, H₁ is *totally* positive semidefinite.
- Mode 0 is positivity over ℚ of the quotient (voltage-base) part.

B21 is a ℤ₇-voltage lift of a 3-vertex base graph. G2 therefore says:
- the base (ℚ-place) positivity is irrelevant;
- the refutation is a total-positivity statement over the real cubic field K;
- numerically, positivity at one or two of the three real places of K does not suffice.

**Structural reading.** The finite places carry the lattice/torsion data, which are all consistent. The contradiction sits exactly at the three archimedean places of the character field of the symmetry group.

**Generalisation (Vermutung).** For a G-symmetric instance, the archimedean invariants split over the irreducible real characters of G. A positivity refutation lives on the characters whose isotypic blocks carry the cycle-law structure, and here that is not the trivial character. Next probe: the same decomposition for Grötzsch (D₅ symmetry) and for C13(1,5) (ℤ₁₃).

## G4. Mod-9 at Lmax = 7 (item 1)

**Result: CONSISTENT over ℤ₉, ℤ₈ and ℤ₅, with exact witnesses independently checked (BEWIESEN for these moduli).**

**Method — exact symmetry reduction, not larger limits.** These bagz features are opt-in through environment variables, so default behaviour is unchanged:
- `SYM=1` (b21 only):
  - ρ acts affinely on the lifted variables: d_e ↦ d_{ρe} or 1 − d_{ρe} where the orientation flips, with products expanded.
  - 7 is a unit in ℤ₉, ℤ₈ and ℤ₅, so averaging over ⟨ρ⟩ maps any solution to an invariant one. Hence the system is consistent iff it has a ρ-invariant solution.
  - The run keeps one bag per orbit and adds the invariance equations y = Ty.
  - The state count drops from 9.27 M to 1.32 M.
- `NOPROV=1`: skips certificate provenance; for verdict and witness only.
- `WIT=path`: outputs a solution y (Howell back-substitution, `ChainBasis::solve`) plus, for **every** one of the 25 699 bags, an explicit ℤ_q-affine combination μ of valid bag states with Σμ = 1 and Σμ·state = y|bag.

**Validation at Lmax 5** (same verdicts as the full run):
- ℤ₅: invariant solution space 903 − 855 = 48 = 336/7 = (903 − 567)/7, as predicted for a free ℤ₇ action.
- The Lmax 5 witnesses pass the checker.

**Lmax 7, degree 2** (289 cycles, 25 410 pair bags):

| Modulus | Forms | Rank |
|---|---|---|
| ℤ₉ | 86 769 | 884 |
| ℤ₈ | 23 582 | 883 |
| ℤ₅ | 23 582 | 879 |

All three are consistent; the whole run took 647 s (the earlier ℤ₉ run timed out at 3000 s).

**Independent checker `checks/t316/src/bin/bagwit.rs`.** It shares no code with bagz or chain_inc and has its own B21, cycle enumeration, bag list and state validity. Every witness passes (about 1.3 M state terms each). A tamper control is rejected.

**Artefacts** (all in `checks/t306/`):
- log `bagz-b21-lmax7-sym-2026-12-05.out`, with source and witness hashes;
- witnesses `b21-lmax7-deg2-witness-q{9,8,5}-2026-12-05.txt.gz`.

**Meaning.** A form valid on all states of a bag vanishes on y|bag, so no ℤ_q-combination of bag forms can produce 0 = t ≠ 0. **Degree-2 bag contraction modulo 8, 9, 5 and 7 cannot refute B21 even with all 7-cycles.**

**ℤ₇ (full, non-symmetric run, NOPROV=1):** consistent, rank 723 of 165 062 forms, 759 s. The witness covers all 25 699 bags and passes `bagwit` (witness `b21-lmax7-deg2-witness-q7-2026-12-05.txt.gz`).

**So degree-2 bag contraction is consistent over ℤ₅, ℤ₇, ℤ₈ and ℤ₉ at Lmax 7, each with an exact, independently checked witness.**

Not covered: degree ≥ 3, and moduli outside {5, 7, 8, 9}.

Combined with F1 and G2, B21 is consistent at every tested finite place and refuted only at the archimedean place(s).

## G5. Recursive contraction and Quantum Morphing (BEWIESEN statements; status per line)

1. **What preserves positivity.**
   - The marginal of a moment matrix onto a sub-bag is a principal submatrix, so it stays PSD.
   - Eliminating a variable by a Schur complement preserves PSD (standard).
   - So the positivity-preserving form of "contraction" is Cholesky/LDLᵀ elimination over an *ordered* field, with the sign of each pivot as the invariant. ℤ_q-Gauss elimination has no pivot signs (G3).
   - **Status:** BEWIESEN (standard linear algebra).
2. **Exactness needs chordal bags.** Bag-wise PSD is equivalent to global PSD exactly when the bags are the cliques of a chordal extension of the pattern (Grone et al., EXTERN).
   - For B21 that extension is the full 42-clique (G2 b), and bag-wise PSD is strictly weaker (feasible).
   - Hence a recursive contraction that carries **degree-2 bag-principal PSD** cannot reproduce the B21 refutation at bag scale. Positivity of the edge Gram is preserved exactly only if one bag contains all 42 edges.
   - **Status:** BEWIESEN for this restricted claim (exact witness, G2 b).
   - Contraction carrying full bag-*state* moments (local marginal polytope / Lasserre per bag) is OFFEN. Next probe: the refuter addendum in G2.
3. **Quantum Morphing (T357).** It is a bijection of F₃² on kernel coordinates (an F₃-defined map).
   - It acts on the local *state* space, so it permutes state indicators. On the full state-moment matrix (Lasserre basis of the bag) that is a permutation conjugation, which preserves PSD.
   - It is not induced by a real-linear map on δ, so it does **not** transport the degree-2 edge Gram X, the object whose positivity refutes B21.
   - **Status:** BEWIESEN at the level of definitions. Consequence: morphing composes with positivity only after lifting to full bag-state moments (size = number of states, exponential in bag size), and at bag scale that lift is still local, so G5.2 applies.

## G6. Unified mechanism and its limits (item 5, 6)

**Mechanism MP ("all places"),** for a CSP with bags B and lifted moment variables y:
1. **Finite places.** For q in a list derived from the instance (M5/M7 rule N = Δ·lcm of invariant factors), compute the ℤ_q affine hull of each bag's states and run global Howell/chain-ring elimination. Output: a refutation, or a lattice of valid forms.
2. **Rational part.** The forms valid over ℚ (q = ∞, the ℚ-affine hull) restrict the real moment family 𝒜. Torsion forms stay on the modular side.
3. **Archimedean place.** Decide 𝒜 ∩ {X ⪰ 0}. If infeasible with margin, output a rational SOS certificate (F1 format). If feasible on a proper face, facial reduction yields new *rational* equalities; feed them back to step 1 as global forms.
4. **Probing.** Wrap steps 1–3 in singleton probing (SAC), because the OR-type counterfamilies (Lichter–Pago, M4) defeat any non-branching relaxation.
5. **Iterate** to a fixpoint. The output is a refutation certificate (modular, SOS or probe tree), or "consistent".

**Correctness (BEWIESEN by composition).** Every derived statement holds on every 3-colouring, using:
- Lean `encode_sound` and `bag_cert_sound` for step 1;
- `pair_sign`, `incompatible_zero`, `row_transport` and `ineq_certificate_sound` for step 3;
- the observation that facial-reduction equalities hold on every point of the feasible face, which contains the moment matrix of any colouring distribution.

So MP is **sound**.

**Applicability (empirical, per instance):**

| Instance | Refuted by |
|---|---|
| K4, Grötzsch, M(Grötzsch), C13(1,5) | finite places |
| B21 | archimedean place only |
| OR_T Lichter–Pago | one probe plus finite places (M4) |
| random 1-in-3 near threshold, n = 600 | **not** by SAC + finite places (31/55 failures, TVM M3); archimedean place untested |

**Complexity:**
- Step 1: O(#bags · states³ + forms · N² · log q). It is polynomial for fixed bag size and fixed Lmax, but exponential in Lmax because there are 2^{Lmax}-sized state sets.
- Step 3: polynomial to fixed accuracy (interior point / ellipsoid). Exact feasibility of an SDP is **not known** to be in P, or even in NP (Ramana 1997, EXTERN). Rational certificates exist only with a positive margin, and their bit size is poly(n, log 1/margin), where the margin has no instance-independent lower bound.
- Step 4: multiplies the cost by n·d per probe level.
- **No polynomial bound on total time is established.**

**Completeness: NOT established.** The same structure as Part A §7 applies:
- every family used here lives on cycles of length ≤ Lmax;
- at girth > Lmax both places see only the clause/edge equations (TVM Corollary T for the modular side; Part A §7 for the pair PSD system, which is empty at girth ≥ 6).

**Next counterfamily probe (pre-registered):**
- degree-2 SOS (Lasserre level 1) on the three DPLL-UNSAT n = 300 SAC failures `scratchpad/r13e/r13-n300-m195-13`, `-16` and `r13-n300-m210-16`.
- **Prediction:** not refuted. Prior 0.75, based on Grigoriev/Schoenebeck-type SOS lower bounds for random linear-structure CSPs (EXTERN, not verified to cover 1-in-3).

**P = NP is not established. P ≠ NP is not assumed.**
