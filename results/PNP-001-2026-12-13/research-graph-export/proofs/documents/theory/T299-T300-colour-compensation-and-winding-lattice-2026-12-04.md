# T299 / T300: Global colour compensation (Z₂ potential) and the winding lattice (Z-lift)

*Claude, 2026-12-04*

- **Owner directives:** "Global Colour Compensation and Polynomial Implicit Recognition" and "Continue T299 Without Interruption".
- **Provenance of the mechanism:** the compensation idea, the state graph on oriented edges and the use of the parity cover come from the owner.
- **Girth obstruction:** found by Claude; the owner confirmed the analysis and gave the two-case proof structure.
- **Baselines:** V26 (B. Tonn, https://zenodo.org/records/24747741) is unchanged, and T290–T298 are unchanged.
- **One correction to T298:** the level-1 run on M₄ hit its 900 s timeout, so that question is undecided.

## Artefacts

### Lean

Both files compile with rc = 0, with 0 errors, 0 warnings and no `sorry`. Axioms ⊆ {propext, Classical.choice, Quot.sound}. The logs are in `audits/lean-hashbound-2026-12-03/`.

| File | sha256 |
|---|---|
| `lean/T299_ColourCompensation.lean` | `6ebf702e190091d4912e330332aa235a22f89b4df8eb604b5f8842a69030975e` |
| `lean/T300_WindingLattice.lean` | `fb244df9736360df4bde0647cbb115417ee53d89c98f2bceefbfafc6d1b85a59` |

### Rust

Every output file records the sha256 of its source in its first line. All programs are deterministic.

| Source | Output | Purpose |
|---|---|---|
| `checks/t299/comp.rs` | `checks/t299/comp-2026-12-04.out` | T299 recogniser and probe closure |
| `checks/t300/wind.rs` | `checks/t300/wind-2026-12-04.out` | T300 winding certificate and probe closure |
| `checks/t300/g5.rs` | `checks/t300/g5-2026-12-04.out` | Search for girth-5 test instances |
| `checks/t300/both.rs` | `checks/t300/both-2026-12-04.out` | Probe closure with T299 ∨ T300 as base |

Every positive answer is re-checked by a checker that is independent of the search. Ground truth comes from an exhaustive count of 3-colourings (n ≤ 32).

## T299: kernel-checked results

The proof is constructive. The compensated colour φ(u,v) is a **state potential**:
- for v ≠ k, φ(u,v) = c(v);
- otherwise φ(u,v) is the third colour, which differs from both k and c(u).

φ flips along every certified transition. As a_e = [φ(e) = A] this gives a_e + a_e′ = 1. Around an odd closed walk, 2Σa = odd, which is impossible (`parity_sum_odd`).

| Id | Statement |
|---|---|
| 299.1 `key`, `compensation` | Generalised form. Allowed inputs are any sound disequality relation `ne` and any certified exclusion `D` of colour k, not only N(w). Under them every closed walk in the certified state graph has even length. |
| 299.2 `parity_sum`, `parity_sum_odd` | The owner's integer form: a_i + a_{i+1} = 1 cyclically gives 2Σa = L, so L odd is impossible. |
| 299.3 `odd_cycle_iff`, `recognise_sound` | An odd closed walk through e exists ⇔ (e,0) reaches (e,1) in the double cover. Reachability refutes 3-colourability. |
| 299.4 `decode`, `eo_refuted` | A Boolean solution of the T297 Positive Exact-One encoding decodes to a proper colouring. So the certificate refutes the **actual EO instance**, without any search over colourings. |
| 299.5 `myc_fires`, `iterated_rejected` | For every symmetric G with an odd closed walk, M(G) is rejected (centre = apex, t = shadow vertex). The whole family M^{k+1}(C₅) is rejected, starting with the Grötzsch graph. |
| 299.6 `girth_bipartite`, `girth_never_fires` | Girth obstruction. Assume the graph is loop-free and symmetric, has no triangles and no C₄. Then f(u,v) = 1 if v ∈ N(w); 0 if u ∈ N(w); otherwise [u < v]. This f is a flipping potential, so T299 never fires. The two cases of the owner's argument appear as the two branches of f. |
| 299.7 `merge_sound`, `add_sound`, `step_ne`, `step_eq` | Soundness of the probe closure. Every proper colouring of the input survives every closure step, so any final certificate refutes the input. |

### Complexity (paper bound, elementary)

**Per centre w:**
- Witnesses W[u][s]: O(n²·|N(w)|).
- States: 2|E|.
- Transitions: ≤ Σ_v deg(v)² ≤ 2|E|·n.
- Kosaraju on the double cover: O(n|E|) ≤ O(n³).

**Total:**
- O(n⁴) graph operations over all centres.
- Every number involved is an index, so the bit complexity is O(n⁴ log n).
- Certificate length: ≤ 4|E| states (a BFS path in the double cover).

**Probe closure:**
- ≤ n² changes, each found among ≤ 2n² probes of cost O(n⁴).
- Total O(n⁸).

## T300: the winding lattice (new mechanism)

**Idea.** A proper 3-colouring is a nowhere-zero Z₃-tension. Its Z-lift δ(u,v) = d(c u, c v) ∈ {±1} has two properties:
- (i) every δ is odd;
- (ii) around every 4-cycle the signed sum is exactly 0. Four values ±1 summing to a multiple of 3 must sum to 0.

| Id | Statement |
|---|---|
| 300.1 `winding_abstract` | Let λ be integer multipliers on 4-cycles with Σλ_s ∂s = 2z, z integral, and Σz odd. Then 2Σzδ = 0, so Σzδ = 0. But Σzδ ≡ Σz ≡ 1 (mod 2). Contradiction. |
| 300.2 `square_zero` | Under a proper colouring, every 4-cycle has δ-sum 0. Proved via `d_square` (kernel `decide`) and `step_val` (orientation u < v). |
| 300.3 `winding_cert` | The certificate refutes 3-colourability. Combined with 299.4 it refutes the EO instance. |

**No branching.** For λ ∈ {0,1}^S the existence question is GF(2) linear algebra:
- every edge must be covered by an even number of chosen squares;
- Σ_s σ_s/2 must be odd, where σ_s is the signed orientation sum of square s.

A λ exists ⇔ the vector g = (σ_s/2 mod 2) does not lie in the row space of the square–edge incidence matrix mod 2. Gaussian elimination over GF(2) costs O(S²·|E|/64) with S ≤ n⁴. The certificate check is a parity count.

**Integration with earlier work:**
- T293 integer-lattice compensation: T300 is a congruence certificate in exactly the T297 form (an integer combination, then a parity contradiction).
- T298 parity cover: the cover is now lifted from Z₂ to Z.
- T299: compensation is the Z₂ shadow of the winding. A square flip v ↦ t across the 4-cycle v_{i−1} v t v_{i+1} preserves the winding (`square_zero`).

## Measurements (deterministic; all certificates self-checked)

**Base tests:**

| Instance | n | T299 base | T299 closure | T300 winding |
|---|---|---|---|---|
| C₅, Petersen, Q₃, prisms C₅×K₂ / C₇×K₂, grid 4×5 (all 3-colourable) | ≤ 20 | no | no | no |
| W₃, W₅, W₇ | ≤ 8 | yes | yes | yes |
| M₄ (Grötzsch), M₅ | 11, 23 | yes | yes | yes |
| μ₂(C₅) | 16 | no | yes (4 steps) | yes |
| μ₂(C₇), μ₃(C₇), μ₂(C₉) | 22–29 | no | **no** | yes |
| μ₄(C₉), μ₆(C₁₃), μ₁₀(C₂₁) | 46, 92, 232 | no | no (μ₆, μ₁₀ not run) | yes |
| B21 (Z₇ three-orbit family, 4-regular, girth 5, 0 colourings) | 21 | no (299.6) | no | no |

**Probe closure with T299 ∨ T300 as base (B21):**
- Depth 1: no.
- Depth 2: no (5 min 08 s).

**Remarks:**
- Every μ_r(C_k) is refuted by a T300 certificate with |λ| = |S| = (r+1)k − 1 squares.
- The generalised Mycielskians are known to need topological lower-bound arguments (Stiebitz; recalled, not re-read). T300 is a combinatorial-algebraic certificate for them.
- B21 is verified directly: girth = 5 by BFS, and the exhaustive count finds 0 three-colourings. That it is the Brinkmann graph is plausible but not checked.

## Answer to the owner's question: propagation beyond the neighbourhood without branching

**Yes, in the following precise sense.**
- T300 propagates colour information globally through the square complex. There is no case split; the whole cost is GF(2) elimination.
- Certified exclusions D (299.1) and the ne/eq propagation (299.7) compose soundly with it.
- With certified exclusions, the requirement of direct adjacency to w becomes a parameter in Lean (`compensation` with arbitrary `ne`, `D`, k).

**Limit (proved, and measured).**
- Both mechanisms are blind on graphs without C₃/C₄ structure (girth ≥ 5):
  - T299 by 299.6;
  - T300 trivially, since S = ∅.
- The depth-1 and depth-2 probe closures add nothing measurable on B21.

**Mathematical reason.** The Z-lift of a 3-colouring carries exact linear information only on cycles whose winding is forced:
- 4-cycles have w = 0;
- 5-cycles have w = ±1, which is Boolean;
- 6-cycles have w ∈ {0, ±2}.

From girth 5 on, every cycle constraint is a finite disjunction. That disjunction is exactly the point where product lifting would have to start.

## Next constructive step (direction, not established)

- **Cycle winding variables.** Introduce winding variables for 5- and 6-cycles: w_C = 2b_C − 1 with b_C Boolean (T294 product lift on b_C).
- **Linear relations.** Windings are linear on the cycle space: w_{C₁+C₂} = w_{C₁} + w_{C₂} over Z. This is exact, with no branching.
- **Target certificate.** A lattice-plus-Boolean contradiction in the variables (δ, b): the linear relations from the cycle space, the bounds |w_C| ≤ |C|/3, and the parities.
- **Open questions:**
  - whether B21 has such a certificate at low degree;
  - whether its size stays polynomial in general.
- **Lower bounds (recalled, not re-read, not relied on).** Known proof-complexity lower bounds for 3-colourability (Nullstellensatz/PC degree; Lauria–Nordström) indicate that a fixed lift degree is not enough for every graph. Whether that transfers to the combination lattice + winding + lift is unexamined.

## Status

- **Proved:** T299 items 1–7 and T300 items 1–3 (Lean).
- **Measured:** T300 strictly extends T299 and the T299 closure (μ₂(C₇), μ₃(C₇), μ₂(C₉)).
- **Proved obstruction:** girth ≥ 5 (B21) for T299, T300 and the depth-1 and depth-2 closures.
- **Not established:** universal completeness, or polynomial size of any complete combination.
- **P = NP is not established.**
