# T349 — asynchronous bidirectional algebraic streaming (Claude, 2026-12-04)

Owner directive "Asynchronous Bidirectional Algebraic Streaming" (2026-12-04), plus the owner's remark that the
recombination of the algorithms is what matters.

- **Lean:** `lean/T349_AsynchronousSaturation.lean`, 7 theorems, rc=0, no sorry, sha 3df2d2c6…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/t349.rs`. Log `checks/t316/t349-2026-12-04.out`: 7 instances, one run each, all rc=0.
- **RustedDuck:** rev 3c6ae53, unmodified. `gf2::mobius::AffineSpace` recomputes β from the witness α (T331/T344). Brotli 8.0.4.
- **Source not read:** differential-dataflow. Only the incremental identity quoted in the directive is used.

## Proved (Lean)
| Theorem | Content |
|---|---|
| `delta_mul` | Δ(AB) = (ΔA)B + A(ΔB) + (ΔA)(ΔB) in every ring |
| `reach_le`, `sound` | for monotone, deflationary operators, every reachable state stays above every common fixed point below the start: no solution is lost |
| `order_independent` | two asynchronous schedules that both end in a common fixed point end in the same state |
| `run_reach`, `termination` | with a measure μ that drops on every changing step, any schedule has at most μ(x₀) changing steps |
| `parallel_rounds` | W operations on p processors need at least W/p rounds: parallelism removes no work |

## One architecture (`t349.rs`) — the recombination
| Stage | Mechanism | From |
|---|---|---|
| 1 | exact 2-core peeling, reversible | T321/T344 |
| 2 | S₃ gauge on an anchor edge | T332 |
| 3 | stream program with register references and shared signatures; serialized, Brotli-coded, decoded, and the decoded program is executed | T344/T348 |
| 4 | asynchronous saturation of colour domains; only changes are propagated (worklist); run under FIFO and LIFO | T349 |
| 5 | demand-driven bidirectional stream: a register R_(k,state) = Future("steps k.. can be completed from this frontier state") is evaluated only when the backward reconstruction requests it | T348 made lazy |
| 6 | conflict learning: a failed register is stored and never recomputed | T331 |
| 7 | saturation is re-run under each requested frontier state; an emptied domain fails the register without descending | 4 + 5 + 6 coupled |
| 8 | witness along the request path, peel reinsertion, check on G | T344/T348 |
| 9 | β recomputed from α through RustedDuck; rank and latent dimension k_α reported | T331/T344 |

The memo in stage 7 stays sound because the saturated domains of the not-yet-eliminated vertices depend only on the
frontier state: every forcing of such a vertex traces back to eliminated neighbours, and those are in the frontier.

## Results (`t349-2026-12-04.out`)
| Instance | d | w | forward evaluations | registers materialised (by saturation) | dense bound d·3^w | outcome |
|---|---|---|---|---|---|---|
| K₄ | 4 | 3 | 0 | 0 | — | not colourable (saturation alone) |
| Grötzsch | 11 | 6 | 8 | 9 (4) | 2^13.0 | not colourable |
| circ(13;1,5) | 13 | 7 | 10 | 11 (5) | 2^14.8 | not colourable |
| circ(30;1,4) | 30 | 8 | 30 | 0 | 2^17.6 | witness verified, k_α = 4 |
| planted:30 | 26 | 11 | 26 | 0 | 2^22.1 | witness verified, k_α = 4 |
| planted:90 | 50 | 20 | 50 | 0 | 2^37.3 | witness verified, k_α = 10 |
| **planted:120** | 94 | 35 | 164 | 70 (38) | 2^62.0 | **witness verified**, k_α = 13, 0.02 s |

- planted:120 was undecided by every earlier method: T321 (3000 s timeout), T331 (1200 s timeout, both modes), T348
  (registers > 2^22).
- Without stage 7 the same stream needed 4599 evaluations on planted:90 and exceeded 2^28 evaluations (96.7 million
  registers, 9.2 GB) on planted:120. The coupling is what decides it.
- circ(30;1,4), planted:30 and planted:90 are backtrack-free: the evaluations equal d.

## Order independence: the hypothesis is needed
The first version of the saturation was **not** order independent: on K₄, FIFO and LIFO ended in different fixed points
([1,2,4,0] vs [1,2,0,4]). The operator "remove the colour of a singleton neighbour" is not monotone at the empty domain.
Making the empty domain absorbing (⊥: all domains empty) restores monotonicity, and both schedules agree on every
instance. This is exactly the monotonicity hypothesis of `order_independent`.

## Complexity accounting (separate, as requested)
| Quantity | Value |
|---|---|
| active registers | failed registers + the request path (≤ d) |
| independent information growth | one bit per failed register; no register is stored twice |
| arithmetic work | evaluations × one saturation, O(\|E\|) each |
| memory | failed registers × frontier width bytes |
| communication / encoding | program 29–2843 B tokens → 19–691 B Brotli; decoding linear in the program |
| reconstruction | d steps along the request path + peel + one Gaussian elimination for β |
| critical path | d steps (each register depends on the previous step); requests for different colours of one vertex are independent |

By `parallel_rounds`, running the colour branches in parallel shortens rounds but removes no evaluation.

## What is and is not shown
- **Shown:** soundness, termination and order independence of the saturation (Lean); exact feasibility preservation and
  constructive decoding of the whole pipeline on the instances run (every witness checked on G, every refutation by
  exhaustion of the requested registers).
- **Not shown:** a polynomial bound on the number of requested registers. The worst case is the number of reachable
  frontier states, at most d·3^w. All colourable instances here are planted or circulant; planted graphs of this density
  are known to be easy for propagation-based search. No hard instance family (large non-colourable graphs without short
  propagation refutations) was run in this cycle, so the measured counts say nothing about the worst case.
- The differential identity `delta_mul` is proved, but the stream propagates domain changes (set differences), not
  bilinear tensor deltas. Quantum, phase and 2-adic mechanisms (T344, T346) are not on the decision path of t349; only
  the affine β reconstruction is.

## Next
Run the same architecture on one hard non-colourable family and record the growth of requested registers; then replace
the domain saturation by the stronger T331 odd-dependency conflicts inside stage 7.

No P = NP claim.
