# T344 — reversible algebraic compression and recombination: integrated pipeline (Claude, 2026-12-04)

Three owner directives from 2026-12-04 are merged here:
- "Reversible Algebraic Compression and Recombination";
- "Reversible 2-Adic Compression and Reconstruction";
- "coherent affine autoencoding".

Artefacts:
- **Lean:** `lean/T344_ReversibleRecombination.lean`, 8 theorems, rc=0, no sorry, sha fc9fe77e…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/pnp.rs`, one executable pipeline. Log `checks/t316/pnp-2026-12-04.out`: 6 instances, one run each, all rc=0.
- **Dependencies:** RustedDuck rev 3c6ae53, unmodified. New dependency `brotli` 8.0.4 (BSD-3-Clause/MIT, RFC 7932). Because of it, `Cargo.lock` changed; the sha values in older run logs refer to the previous lock.

## 1. Primary sources (verified 2026-12-04, read only partially)
- **arXiv 2610.22367** (Gu, Kemeny, Yelin, Lukin, 15 Oct 2026), "Discovering state-of-the-art quantum circuits
  with large language models".
  - Reconstruction principle: in reversible Berlekamp–Massey the discrepancy δ is not stored. It is recomputed
    during uncomputation from the constant coefficient of the locator. Verbatim:
    "δ_old = σ0 τ0⁻¹ δ_new".
  - The form "σ₀δ = 1 ⇒ δ = σ₀⁻¹" was not found in the part read.
  - Transfer to this work: β is never stored; it is recomputed from the current α by Gaussian elimination
    (`T344.reconstruct`, `BetaElim` in R).
- **openai/math, "The Exponential Time Hypothesis is False" (Oct 25 2026), `quantitative-contraction.tex`.** Read:
  the proof section only.
  - Statement in that section: every coefficient of the mode monomial Z^β is divisible by 2^{Σ w_Z β_Z}. Modes
    with Σ w_Z β_Z ≥ p vanish modulo 2^p, and #modes ≤ exp(O(√(M p/D))). The 2π constant from the directive is not
    in the file.
  - Claimed total time: exp(O(s/√λ)) · poly, with λ = ⌈log₂ s⌉. That is **2^{O(s/√log s)}: subexponential, not
    polynomial.**
  - The part read references no Lean proof. The theorem statement itself was not in the file. The claim is treated
    as **unverified** here and is not used as a building block.
- **RFC 7932 (Brotli).** The format is implemented through the `brotli` crate.

  **RFC 9841 (Shared Brotli)** was not read; it was not used.

  **NIST FIPS 197 (AES)** was not used, so no cryptographic experiment took place.

  **The Anthropic blog posts** were not read: the directive gave no URL for them.

## 2. Pipeline (`pnp.rs`): encoder → K, R → solver → decoder
| Step | Transformation (dictionary id) | Inverse / reconstruction | Lean |
|---|---|---|---|
| Peel | degree ≤ 2 vertex v; R stores ≤ 2 neighbours (0) | reinsert with a free colour | `peel_free` |
| Core | relabelling (1) | inverse relabelling | bijection |
| Gauge | S₃ gauge on an anchor edge (2) | no inverse needed: a gauged solution is a solution | T332 `gauge_exists/unique` |
| β-elimination | β not stored (3) | **recomputed** from the current α (RustedDuck `AffineSpace`) | T331 `beta_elimination`, T344 `reconstruct` |
| Solver | T331 CEGAR; conflicts = forbidden α-subspaces (4), family (5) | — | T331 `global_conflict` |
| Affine autoencoder | U_α from the reduced echelon form: CNOT/X maps b_α + K_α z to (z, 0); H on the free coordinates (6) | U_α† | `walsh_hadamard`, `latent_weight` |

Facts the pipeline relies on:
- K = (d, S, gauge). G is 3-colourable ⟺ K has a gauged solution (peeling is exact, and the gauge is a simply
  transitive orbit quotient).
- Decoding uses the **deserialized** (K, R), applied in reverse order (`comp_inverse`, `decode_encode`). Every
  witness is checked on G.
- Serialization is a canonical token stream:
  - varints;
  - domain forms implicit (one token);
  - edges delta-coded;
  - R as dictionary ids plus parameters;
  - conflict clauses as shared references into S.

  On top of that, real Brotli (quality 11), with exact round trips for both Brotli and the token stream.

| Instance | Outcome | Naive text → tokens → Brotli |
|---|---|---|
| Grötzsch | refuted (certificates) | 3723 → 214 → 128 B |
| circ(13;1,5) | refuted | 5012 → 279 → 162 B |
| Petersen | witness verified | 400 → 53 → 42 B |
| circ(30;1,4) | witness verified | 8718 → 491 → 264 B |
| planted:30 | witness verified | 9500 → 550 → 325 B |
| planted:90 | witness verified | 17501 → 1122 → 736 B |

planted:120 was not run here; T331 times out there (rc=124).

**Physical vs mathematical compression.**
- The byte reduction is about 25–30× for naive text → Brotli. It changes no computational cost.
- Mathematically, β is eliminated: the search space shrinks from 3ⁿ to 2^{d−2} gauged α, and d coordinates are
  recomputed rather than stored. The CEGAR clauses describe forbidden α-subspaces in compressed form. Their number
  (31–125) is not the evaluation cost: the α-search stays a search.

## 3. Coherent affine autoencoder: result and precise finding
- U_α is constructed exactly: X ≤ r_α, CNOT = nnz of the reduced echelon rows outside the pivots, H = d − r_α. It is
  verified on b_α and on all kernel generators, which by linearity covers the entire affine family. Then
  H^{⊗(d−r_α)} sends the uniform superposition to |0⟩ (`walsh_hadamard`).
- **Finding:** on all witnesses, r_α = d or d − 1. The latent weights 2^{(d−r_α)/2} ∈ {1, √2}.
  - Under the gauge, the β-fibre is a single point or two points.
  - The reason: domain rows fix β_v = 1 for α_v = 0, and gauge plus edge rows fix every bipartite component of
    G − I that is connected to the anchor.
  - So the coherent β-compression removes almost no entropy. **All of the hardness sits in the α-register.**
  - The latent state Σ_α 2^{k_α/2}|α⟩ has norm² = #solutions (`latent_weight`). Preparing it means preparing the
    uniform superposition over consistent α, which is a search/sampling problem of the same difficulty.
- **Controlled version** (α in superposition):
  - coherent Gauss circuit O(m d²) Toffoli and O(m d) qubits (t342; planted:120: 5.85·10⁶ Toffoli, 157 232 qubits);
  - plus ≤ d² controlled-CNOT and d controlled-H;
  - classically simulable only on basis inputs, or in the affine/stabilizer sector without the α-control.

## 4. 2-adic contraction: precise obstruction (Lean `two_adic_decides`, `two_adic_blind`)
- N₀ mod 2^p decides N₀ > 0 only if p > log₂ N₀ (`two_adic_decides`). For every p there is N > 0 with
  N ≡ 0 mod 2^p (`two_adic_blind`).
- N₀ ≤ 3ⁿ and v₂(N₀) is not bounded a priori: N₀ = 6k with v₂(k) arbitrary. A certified decision therefore needs
  p ≈ n log₂ 3.
- With p linear in n, the quoted mode bound exp(O(√(M p/D))) gives exp(O(n/√D)) for M ~ n. That is polynomial only
  if D ~ n/log², which the file does not provide (D grows with log s).
- So the 2-adic law yields at best subexponential, not polynomial, mode counts. This is consistent with the file's
  own claim, 2^{O(s/√log s)}.
- Weighted modular contraction and tapered Hermite reconstruction were **not** implemented: given the obstruction
  above, they cannot deliver a polynomial mode count for the decision problem.

## 5. Remaining obligation: precise obstruction and a materially different next construction
**Obstruction.** After β-elimination the residual is exactly:
- choose I = α⁻¹(0), an independent set (2-SAT part);
- such that every odd cycle of G meets I.

The set of consistent α is not affine and not closed under XOR, and its forbidden family consists of the odd cycles
(T331), which number exponentially in general. Each of the following mechanisms fails at a precisely named point:
- **Linear quotients** (T320/T321): vacuous on triangle-free cores.
- **Fixed θ-space** (T325): residual = the anchored products α_iβ_j.
- **Moments of order < m** (T343 `obstruction`): cannot decide in general.
- **Coordinate latent spaces** (T341 `residual_is_decision`): certifying the residual is deciding it.
- **2-adic truncation** (§4): precision p = Θ(n).

NP-completeness is not used as an argument anywhere here.

**Next construction (materially different, not yet implemented): rank-2 alternating completion.**
- In θ-space (T325), β-elimination and the anchored Pfaffian identity combine. The residual becomes the condition
  "the alternating matrix B = (det(L_i, L_j)) has rank ≤ 2 over F₂". The odd-cycle conditions are then exactly the
  4×4 Pfaffian minors along the cycles.
- Instead of learning odd cycles individually, a CEGAR would learn **Plücker relations** (one minor per conflict)
  and contract them through the cycle space. The cycle space has a linear basis of size |E| − n + 1.
- The open question to test is whether Plücker conflicts along a cycle basis imply all odd-cycle conflicts
  (completeness), and in how many generations.

No P = NP claim.
