# T348 — algebraic streaming and echo reconstruction (Claude, 2026-12-04)

Owner directive "Algebraic Streaming, Quantum Compression and Echo Reconstruction" (2026-12-04).

- **Lean:** `lean/T348_AlgebraicEchoStream.lean`, 10 theorems, rc=0, no sorry, sha bea6365a…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/t348.rs`. Log `checks/t316/t348-2026-12-04.out`: 7 instances, one run each, all rc=0.
- **RustedDuck:** rev 3c6ae53, unmodified, not called (sum-product over ℕ on colour frontiers is outside its GF(2) kernels). Brotli 8.0.4.
- **Sources not read in this cycle:** RFC 9841, egg, arXiv 1903.08699, 1504.04044, 1905.01330, 1906.06329, tnco,
  PMC7763956, PubMed 19206794, arXiv 1301.3847, RFC 6330. Only the principles named in the directive are used.

## Proved (Lean)
| Theorem | Content |
|---|---|
| `echo_affine` | Z(t) = Σ_{x∈Sol} Π t_{i,x_i} with t_{i,a} = h and all other weights 1 equals #{x_i ≠ a} + h·#{x_i = a} |
| `echo_deriv` | ∂Z/∂t_{i,a} at t = 1 is exactly #{x ∈ Sol : x_i = a} (the statement requested in the directive) |
| `Z_one`, `probe_one` | Z(1) = \|Sol\| |
| `marginal_sum` | Σ_a N_{i,a} = \|Sol\| |
| `echo_witness` | N_{i,a} > 0 gives a solution with x_i = a (conditional restriction is constructive) |
| `exists_agg`, `forall_agg` | ∃ ⟺ count > 0; ∀ ⟺ count = \|Sol\| (quantifiers as aggregation) |
| `time_reversal_kernel` | (KᵀK)x = 0 ⟺ Kx = 0: a mode may be discarded exactly when K annihilates it |
| `erasure_bound` | k erased F₂ symbols are recoverable from r syndrome bits only if k ≤ r |

## Architecture (`t348.rs`)
1. Exact 2-core, then the S₃ gauge window on an anchor edge (without the gauge every marginal is N/3 and the echo is void).
2. **Stream program:** per step the vertex, its neighbour registers in the frontier and the registers kept. Identical
   step signatures are shared (one DAG node). The program is serialized, Brotli-coded and decoded; **the decoded program
   is executed**.
3. **Forward contraction stream:** sum-product over the frontier. Sparse support: only proper partial states are stored.
4. **Reverse differentiation stream:** one backward sweep over the same transitions gives all 3d derivatives.
5. Checks on the weakest nonzero mode: the weight probe Z(t = 2) − Z(1) and the conditional restriction both equal the echo.
6. **Decoder:** reverse walk through the forward registers, then peel reinsertion; the witness is checked on G.

## Results (`t348-2026-12-04.out`)
| Instance | w | N (gauged core) | forward ops = reverse ops | registers max (dense 3^w) | frozen vertices | outcome |
|---|---|---|---|---|---|---|
| K₄ | 3 | 0 | 8 | 1 (27) | — | not colourable |
| Grötzsch | 6 | 0 | 134 | 9 (729) | — | not colourable |
| circ(13;1,5) | 7 | 0 | 296 | 19 (2187) | — | not colourable |
| circ(30;1,4) | 8 | 4211 | 5546 | 120 (6561) | 2 of 30 | witness verified |
| planted:30 | 11 | 23 | 8080 | 648 (177147) | 11 of 26 | witness verified |
| planted:90 | 20 | — | — | > 2^22 at step 21 of 50 | — | declined |
| planted:120 | 35 | — | — | > 2^22 at step 20 of 94 | — | declined |

- The reverse stream costs exactly as many operations as the forward stream (ratio 1.00).
- Sparse support cuts registers by 55× to 270× against the dense tables of T345 (planted:30: 648 vs 177147).
- 6·4211 = 25266 agrees with N₀ of circ(30;1,4) from T342.
- Byte compression of the program is 2–4× (e.g. 2843 → 691 B). It changes no operation count. Signature sharing helps
  only on the circulants (22 of 30 signatures); planted graphs share nothing.

## Precise obstruction
- **Registers.** The register count at step k is the number of frontier restrictions of proper colourings of the
  eliminated part. It is bounded by min(3^{w_k}, #colourings of the past). On planted:90 and planted:120 it exceeds 2^22
  about 20 steps in, before enough constraints close. No polynomial bound.
- **Echo.** The derivatives are exact, but they are produced by the same stream. The reverse stream adds no cost and
  removes none.
- **Weak modes.** By `time_reversal_kernel`, a mode can be dropped only if K annihilates it. In the count stream every
  register with a nonzero backward value carries solutions, so no nonzero register is discardable.
- **Information recovery.** By `erasure_bound`, recovering k eliminated bits needs k independent syndrome bits. Erasure
  codes (Reed–Solomon, RaptorQ) therefore cannot recover an eliminated frontier from fewer constraints than it has bits.

## Not implemented
- Equality saturation with egg (only hash-consed signature sharing).
- RaptorQ / Reed–Solomon coding (only the counting bound).
- Tensor-network contraction ordering (tnco); the order is the greedy min-frontier order.
- The quantum part was not extended; the affine autoencoder and reversible Gauss circuit remain as in T342/T344.

## Next recombination (not implemented)
Drive the T331 CEGAR search with the stream: run the forward stream until the register budget is hit, hand the frozen
and forbidden frontier colours to CEGAR as learned clauses, and let CEGAR's conflicts prune the stream's registers.
T331 is the only method here that decided planted:90.

No P = NP claim.
