# T343 — certified adaptive moment compression (Claude, 2026-12-04; extends T342)

- **Lean:** `lean/T343_AdaptiveMomentCompression.lean`, 14 theorems, rc=0, no sorry, sha 9d173e2d…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/t343.rs`. Log `checks/t316/t343-2026-12-04.out`: 6 small instances, one run each, work budget 2^22.
- **RustedDuck:** rev 3c6ae53, unmodified. `AffineSpace::from_equations` provides the rank of each α- and β-system.

## Setting
p_e is the number of S₃-gauged maps L with energy e, where E = number of violated projectors and e ≤ m. The
**binomial moments** are

b_r = Σ_e p_e C(e,r) = Σ_{|A|=r} #{L gauged : L|_A = 0} = Σ_{|A|=r} 2^{dim α-space(A) + dim β-space(A)}.

Each term is one rank computation (a Krylov moment in rank form). Power moments μ_k = ⟨ψ, H^k ψ⟩ and b_r differ by
an invertible Stirling transform, so they carry the same information; this transform is not formalised.
**No histogram is built.**

## Proved (Lean)
| Theorem | Content |
|---|---|
| `q_zero`, `q_succ` | The Bonferroni polynomials are q_K(e) = Σ_{r≤K} (−1)^r C(e,r), with q_K(0) = 1 and q_K(e) = (−1)^K C(e−1, K) for e ≥ 1. |
| `q_minorant` / `q_majorant` | q_K ≤ [e=0] for K odd and q_K ≥ [e=0] for K even. These are exact polynomial minorants and majorants of the zero-energy projector P₀ = [H = 0]. They are the explicit dual (SOS-type) certificates of the moment problem on {0..m}, and they are checked in integers. |
| `moments_eq`, `lower_bound`, `upper_bound` | Σ_{r≤K} (−1)^r b_r ≤ p₀ (K odd) and ≥ p₀ (K even), for every nonnegative p. |
| `q_exact` | Termination: q_m = [e=0] on {0..m}, so order m is always exact. |
| `alt_binom`, `obstruction`, `P_nonneg`, `Q_nonneg`, `P_zero`, `Q_zero` | For every r < m, the distributions P(e) = C(m,e)(1 + (−1)^e) and Q(e) = C(m,e)(1 − (−1)^e) are both nonnegative and have **identical binomial moments**, but P(0) = 2 and Q(0) = 0. |

The obstruction means that no certificate built only from moments of order < m and nonnegativity can decide p₀ > 0
in general. That covers every LP and every SDP/Hankel relaxation of the moment problem: on finite support the exact
moment problem is an LP, and the SOS/Hankel conditions relax it. The theorem is about abstract distributions;
whether P and Q are realised as energy histograms of graphs is not shown.

## Adaptive algorithm (`t343.rs`)
- Compute level K only if the levels < K do not decide.
- K odd: Σ ≥ 1 certifies colourable. K even: Σ < 1 certifies N₀ = 0.
- Rank reduction: the 2-core plus the S₃ gauge.
- Conflict learning (in the style of T331): an inconsistent A, i.e. one where the gauge is contradicted on span A,
  is a learned conflict and prunes all supersets.
- Exact early termination: if all K-subsets are inconsistent, then B_r = 0 for all r ≥ K, so the sum is exact.

## Results (`t343-2026-12-04.out`)
| Instance | m | Decided at order K | Outcome | Consistent subsets / learned conflicts |
|---|---|---|---|---|
| K₄ | 10 | 4 | not colourable | 25 / 31 |
| W₅ (wheel:5) | 16 | 10 | not colourable | ≈ 1.1·10³ / 518 |
| Petersen (gp:5:2) | 25 | 17 | colourable | ≈ 5.2·10⁵ / 1.1·10⁵ |
| Grötzsch | 31 | — (budget at K = 9) | undecided | 2.1·10⁶ / 6.9·10⁵ |
| circ(13;1,5) | 39 | — (budget at K = 7) | undecided | 1.9·10⁶ / 1.8·10⁵ |
| planted:30:45:1 | 86 | — (budget at K = 5) | undecided | 1.9·10⁶ / 3.0·10⁴ |

Observations:
- The Bonferroni sums grow in magnitude up to the middle levels; for example, Grötzsch reaches 2^23.5 against the
  decision threshold 1.
- Decisions happen only near the depth K* at which all subsets become inconsistent: K*/m = 0.4, 0.63 and 0.68 on the
  three decided instances.
- This is the behaviour predicted by `obstruction`.

## Termination and cumulative complexity
- **Uniform termination** is proved: decided at K ≤ K* ≤ m (`q_exact`, plus monotone pruning).
- **Cost:** Σ_{r≤K} #{consistent r-subsets} · O(r·d²/64) rank operations.
  - With pruning, this equals the number of nonempty faces of the "consistency complex" up to level K. That number
    is exponential in K: Petersen ≈ 5·10⁵ subsets for m = 25.
  - No polynomial bound. By `obstruction`, a polynomial bound would require deciding at order K = O(1), or a
    representation of the levels not enumerated by subsets.
- **Numerical precision:** none is needed. Everything is integer (i128, with exact 2^{dim}). The bounds require
  resolution 1 against quantities of size 4^{d−2}, i.e. 2(d−2) bits. This is the same precision as the Potts
  threshold of T332.
- **Multiplicity growth:** the number of consistent subsets per level peaks near m/3 (Petersen: 1.0·10⁵ at K = 8).

## Integration status
| Component | Where it enters |
|---|---|
| RustedDuck rank reduction | every moment term |
| Krylov compression | binomial moments = Krylov moments up to Stirling |
| T331 conflict learning | inconsistent subsets prune supersets |
| S₃ gauge | T332 |

The LP-optimal minorants and majorants (as opposed to Bonferroni) were not implemented. By `obstruction`, they
cannot remove the need for order ~m in general.

No P = NP claim.
