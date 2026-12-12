# T341–T342 — certified algebraic autoencoder; quantum Krylov compression and coherent Gauss elimination (Claude, 2026-12-04)

Two owner directives from 2026-12-04, the second extending the first:
- **Certified Algebraic Autoencoder** → T341.
- **Quantum Krylov Compression and Coherent Gaussian Elimination** → T342.

Lean (all rc=0, no sorry; logs in `audits/lean-hashbound-2026-12-03/`):
- `lean/T341_CertifiedAlgebraicAutoencoder.lean`: 9 theorems, sha c5dbae9c….
- `lean/T342_KrylovFilter.lean`: 5 theorems, sha 2a40350e….

Rust:
- `checks/t316/src/bin/t342.rs`, log `checks/t316/t342-2026-12-04.out` (6 instances, rc=0).
- The encoder/decoder of T341 is `t331.rs` (T331): β-elimination is the exact encoder.
- RustedDuck rev 3c6ae53 is used unmodified (`AffineSpace` as the reference for the circuit).

## T341 — proved
H = Σ_{s∈S} Π_{L(s)=0} is diagonal in the colouring basis, with ⟨x,Hx⟩ = Σ E(σ) x_σ².

| Theorem | Statement |
|---|---|
| `gap` / `ground` | λ_min = 0 ⟺ 3-colourable; otherwise ⟨x,Hx⟩ ≥ ‖x‖² (integer threshold). |
| `latent_colourable` | One latent vector with Rayleigh quotient < 1 certifies colourability. |
| `two_by_two`, `schur_criterion` | The owner's Schur criterion: a ≥ ½ + ε²/(γ−½), γ > ½ ⇒ ⟨x,Hx⟩ ≥ ½‖x‖². |
| `half_gap` | With integer energies, a uniform Rayleigh bound ½ forces E ≥ 1 everywhere, i.e. "not colourable". |
| `residual_is_decision` (obstruction) | For coordinate latent spaces (spanned by colouring states) B = 0, and the residual certificate C ⪰ γI with γ > 0 holds **iff** every discarded colouring violates a constraint. Certifying the residual there *is* deciding it; the compression saves nothing. |

The Schur mechanism helps only for latent spaces that are not spanned by basis states. Then B ≠ 0, and C ⪰ γI is
an SOS/spectral certificate over an exponentially large space; no polynomial construction of it is known.

The constructive, training-free encoder that exists is T331:
- encoder: L ↦ α (β eliminated);
- decoder: Gaussian back-substitution for β;
- certificate for the discarded β-block: the odd dependency D, or an explicit β.

It is exact. The latent space is F₂^d (gauge-fixed d−2 bits), so its dimension is linear in d, but it has 2^{d−2}
states. A small compressed size here is not small evaluation cost.

## T342 — proved
| Theorem | Statement |
|---|---|
| `hk_mem`, `krylov_dim` | H^kψ ∈ span{P_jψ : j ≤ m}, so dim K ≤ m+1. The owner's bound is proved, and ⌈log₂(m+1)⌉ latent qubits suffice. |
| `filter` | ∏_{j=1}^m (1 − e/j) = [e = 0] for e ∈ {0..m}, so P₀ = ∏(I − H/j) exactly. |
| `level_norm` | ‖P_j 𝟙‖² = N_j = #{σ : E(σ) = j}. The latent coordinates of the Krylov space *are* the energy histogram, and N₀ is the number of proper 3-colourings. |

## T342 — Rust results (`t342-2026-12-04.out`)
The histogram is computed exactly by frontier dynamic programming (no enumeration of (F₂²)ⁿ). It is checked by
Σ_j N_j = 4ⁿ.

| Instance | m | Krylov dimension | Latent qubits | N₀ | ‖P₀ψ‖² | Amplitude amplification (iterations) |
|---|---|---|---|---|---|---|
| Grötzsch | 31 | 28 | 5 | 0 | 0 | — (P₀ψ = 0) |
| circ(13;1,5) | 39 | 33 | 6 | 0 | 0 | — |
| circ(30;1,4) | 90 | 85 | 7 | 25266 | 2.2·10⁻¹⁴ | ≈ 5.3·10⁶ |
| planted:30:45:1 | 98 | 97 | 7 | 672 | 5.8·10⁻¹⁶ | ≈ 3.3·10⁷ |
| planted:90 / 120 | | | | histogram declined (frontier width 19 / 34) | | |

Coherent conditional Gauss elimination is an explicit reversible circuit built from X, CNOT and Toffoli gates:
- α-controlled row selection (α(s) = 0) and reversible echelon insertion;
- flag = rhs column becomes a pivot, i.e. inconsistent;
- planted:120: 157 232 qubits, 5.85·10⁶ Toffoli gates, doubled by Bennett uncomputation;
- size O(m·d²) Toffoli gates and O(m·d) qubits.

It was checked on basis inputs against RustedDuck `AffineSpace`:
- 8 pseudo-random α plus α ≡ 1 agree everywhere;
- the planted α agrees and is consistent on all three planted graphs.

Preparing β: inside a consistent α the β-space is affine, so H on the free variables plus CNOT/X substitution
prepares it. Because the pivot pattern depends on α, these gates are controlled by the basis register; they become
Toffoli and controlled-H gates and leave the Clifford group.

## Complete cost accounting (owner's required items)
1. **Encoder construction.** A Schumacher encoder K → C^{m+1} maps |P_jψ⟩/‖P_jψ‖ ↦ |j⟩. Its amplitudes
   √(N_j/4ⁿ) are the histogram. Coherently computing E(σ) into a k-bit register (≈ 2(2n + 5|E| + 2mk) gates)
   produces Σ_j √(N_j/4ⁿ)|j⟩|φ_j⟩ in polynomial time. The data register stays entangled, though. Disentangling
   |φ_j⟩ ↦ |0⟩ requires uncomputing the uniform superposition over each energy level, which for j = 0 is preparing
   |proper colourings⟩. If that were efficient, measuring would yield a colouring, putting 3-COL in BQP. So the
   small latent dimension does not give an efficient encoder.
2. **Initial overlap.** ‖P₀ψ‖² = N₀/4ⁿ: 2.2·10⁻¹⁴ and 5.8·10⁻¹⁶ on 30-vertex instances, and as small as ~6/4ⁿ
   (one colour class up to S₃) in general.
3. **Measurement probability and amplitude amplification.** The success probability per filter application is
   N₀/4ⁿ, so O(√(4ⁿ/N₀)) = O(2ⁿ) Grover iterations are needed. The α-level variant (Grover over α with the coherent
   Gauss oracle) needs O(√(2^{d−2}/#good α)) iterations. That is a square-root speedup over exhaustive search and
   still exponential. A matching lower bound for unstructured search exists in the literature (BBBV); it is not
   formalised here.
4. **QSVT.** Since |∏(1 − e/j)| ≤ 1 for e ∈ [0, m] (argument: on (k, k+1), ∏_{j≤k}(e−j)/j ≤ 1 and
   ∏_{j>k}(j−e)/j ≤ 1), the filter of degree m is admissible on the spectral interval. However, it is no better
   than reversible energy computation plus a zero test, which already costs O(mk) gates. The bottleneck is
   item 3, not the filter.
5. **Classical simulation via RustedDuck.**
   - Exactly simulable in polynomial time:
     - stabilizer states without phase, i.e. uniform superpositions over affine spaces: `AffineSpace`, Gaussian
       elimination;
     - their measurements and projections onto affine subspaces;
     - tensor networks of bounded width: `contract_blockwise`, 4^{frontier} as above.
   - Not simulable: the Toffoli-controlled oracle (energy test or α-controlled Gauss) breaks the affine/stabilizer
     class. A generic exact simulation costs 2^{treewidth}. Here that is the frontier width (planted:120: 34).

## Open
- **Q1.** An efficient encoder for the Krylov space: open, and as hard as preparing ground states (item 1).
- **Q2.** Polynomial amplitude amplification would need N₀/4ⁿ ≥ 1/poly. That is false on the instances above.
- **Q3.** A polynomial deterministic classical simulation of the filter circuit would, by `level_norm`, compute N₀,
  which is #P information. No result in this cycle points toward it.

A polynomial quantum algorithm for 3-COL has not been constructed. No P = NP claim.
