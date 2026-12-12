# T350 — asynchronous algebraic tunnel with interpolative reconstruction (Claude, 2026-12-04)

Owner directives of 2026-12-04: "Asynchronous Algebraic Tunnel with Interpolative Reconstruction" and the follow-up
("preserve T349 as the execution baseline; not another constraint solver; replace individual register searches with
transformations of complete state families wherever mathematically possible; no further benchmark cycle").

- **Lean:** `lean/T350_AlgebraicTunnel.lean`, 9 theorems, rc=0, no sorry, sha 8ba95061…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/t350.rs`. Log `checks/t316/t350-2026-12-04.out`: the 7 standard instances, one validation run each, all rc=0. No benchmark cycle.
- **Baseline:** `t349.rs` and its log are untouched.
- **RustedDuck:** rev 3c6ae53, unmodified. `gf2::mobius::AffineSpace` (unique RREF) is the family kernel on the decision path.
- **Source not read:** the JWST wavefront-sensing page. The correction law is taken from the directive.

## Proved (Lean)
| Theorem | Content |
|---|---|
| `solve_iff_path` | the register "m further steps can be completed from s" holds iff a valid choice path of length m exists |
| `pruning_exact` | pruning registers that carry a certificate of failure never changes the answer (exact feasibility preservation) |
| `delta_q` | Δq = (1+β)a + (1+α)b + ab for q = (1+α)(1+β) — the correction law of the directive |
| `correction_additive` | the correction is additive up to the cross term ab′ + a′b, so it is linear where that term vanishes |
| `beta_correction` | on the subspace a = 0: Δq = (1+α)b |
| `amplification` | M′ = M and 2N′ ≤ N give p′ ≥ 2p |
| `halvings_bounded` | with M ≥ 1 at most log₂N₀ such halvings can occur |
| `projection_exact` | eliminating variables of a state family preserves nonemptiness |
| `receiver_unique` | a polynomial of degree < n is determined by n evaluations at distinct points |

The end-to-end statement "G colourable ⟺ Decode(Tunnel(G)) is a valid certificate" is proved only in this abstract
form (`solve_iff_path` + `pruning_exact`). The Rust transition function itself is not verified in Lean; each run is
checked instead (witness on G, or re-derivation of every failed register).

## The tunnel (`t350.rs`): one state, family registers
A register is a complete state family, not a single state:

  R_(k, α|frontier, Π), where Π is the canonical RREF of the affine β-family projected to the frontier.

| Stream | What it does to the register | Mechanism from |
|---|---|---|
| dictionary | the stream program is Brotli-decoded and the decoded program drives every step | T344/T348 |
| affine compression | β is never enumerated; the family is an affine space (the exact affine autoencoder: latent dimension = free variables) | T331/T344 |
| incremental contraction | per step only the new rows are inserted (Δ = rank gained); leaving variables are contracted out; free leaving variables double the family weight | T345/T348/T349 `delta_mul` |
| rank conflict | an inconsistent insertion is an odd dependency (T331 conflict); the family dies as a whole | T331 |
| saturation | colour domains under the register, monotone and order independent | T349 |
| amplification | each rank gain is an exact halving of the β-family with all valid members kept | T350 `amplification` |
| reverse reconstruction | eliminated rows are stored as inverse operators; the decoder back-substitutes in reverse order | T344 |
| certificate | every evaluation emits an atom (R, Δ, W, C); UNSAT only after every failed register is re-derived from the log | T350 `pruning_exact` |
| receiver | certificate bits as P_x over F_p (p = 2^61 − 1), 8 erased channels, exact Lagrange interpolation | T350 `receiver_unique` |
| state correction | 5 aberrated β-bits are repaired by one Gaussian elimination in the subspace a = 0 | T350 `beta_correction` |

## Validation run (`t350-2026-12-04.out`)
| Instance | family transformations | Gaussian eliminations | failed family registers | outcome |
|---|---|---|---|---|
| K₄ | 0 | 0 | 0 | not colourable (root saturation) |
| Grötzsch | 18 | 12 | 9 | not colourable, certificate re-derived |
| circ(13;1,5) | 18 | 12 | 9 | not colourable, certificate re-derived |
| circ(30;1,4) | 36 | 30 | 0 | certificate verified; receiver and correction pass |
| planted:30 | 34 | 26 | 0 | certificate verified; receiver and correction pass |
| planted:90 | 181 | 145 | 61 | certificate verified; receiver and correction pass |
| planted:120 | 4 194 314 | 3 080 794 | 2 097 128 | **undecided** (budget 2^22; 186 s, 7.3 GB) |

The T349 baseline decides planted:120 with 164 evaluations. The family tunnel does not.

## Precise finding
1. **The family is a point.** On every decided colourable instance the reached register is a family of 2^0 members,
   and the rank gained equals the number of steps. Under the gauge, a fixed α determines β on the core. This is the
   T344 finding (r_α ∈ {d, d−1}) on the decision path: the affine family transformation is exact and polynomial per
   step, but it compresses a family of size one.
2. **The α-register is not a family.** The set of consistent α is not affine (T344 §5), so RustedDuck's rank kernel
   cannot carry it. The tunnel therefore still branches on α, one bit per vertex.
3. **Why it loses to T349 on planted:120.** A family register fixes only α on the frontier. An α = 1 vertex keeps two
   colours until a unit row appears, so the colour saturation sees less than in T349, where the frontier colours are
   fixed. Fewer registers are killed early (198 764 by saturation against 722 716 by rank).
4. **Amplification.** The exact halvings (rank gains) preserve M only for the fixed α. The α-decisions do not preserve
   M: 12 of 30, 3 of 26 and 30 of 50 steps are free decisions. A filter with M′ = M and N′ ≤ N/2 on the α-register is
   exactly what is missing; by `halvings_bounded` at most log₂N₀ of them would suffice.
5. **Receiver.** Interpolation reproduces the certificate from N evaluations at cost ≈ 3N² field multiplications
   (N = 2n bits). By `receiver_unique` and T348 `erasure_bound` it needs N independent evaluations of a certificate
   that already exists: it transmits and repairs, it does not find.
6. **Correction.** The a = 0 subspace repairs any β-aberration exactly (one elimination). An α-aberration is outside
   every subspace with vanishing cross term that contains it together with the needed β-change, so it is not a linear
   correction.

## Cumulative cost (per instance, d = core size, w = frontier width, Δ = max degree)
| Component | Cost |
|---|---|
| peel, gauge, order, program | O(n + \|E\|) + O(d²) for the greedy order |
| encoding / decoding | program and atom stream linear in their length; Brotli bytes only |
| one family transformation | one elimination of ≤ w + Δ + 1 rows of 128 bits, O((w + Δ)²) word operations, plus one saturation O(\|E\|) |
| registers | failed family registers; each stores ≤ w α-bits and ≤ w rows |
| decision | (number of requested transformations) × the line above — **not bounded polynomially** |
| reconstruction | ≤ d back-substitution rows, O(d·w) |
| receiver | ≈ 3N² field multiplications, N = 2n |
| correction | one elimination of ≤ n + \|E\| rows |
| critical path | d |

Everything except the number of requested transformations is polynomial. That number was 18–181 on six instances and
exceeded 2^22 on planted:120.

## Not on the decision path
- Gauss-sum phase compression (T346): its family has no quotient (h = |S|), so it would add 2^{|S|} sums.
- 2-adic cancellation: family weights are powers of two (free variables), but in decision mode they are not summed.
- Quantum circuits: only the classical affine autoencoder (RREF) is used; the controlled coherent version (T342) is not.
- Reed–Solomon error correction beyond erasures, and Chinese-remainder reconstruction, are not implemented.

## Next
Carry the T349 colour information inside the family register (fix β on the frontier where the family is a point) so
that the saturation is as strong as in the baseline, and look for an M-preserving halving on the α-register.

No P = NP claim.
