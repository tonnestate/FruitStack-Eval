# T345 — certified multiscale residual compression (Claude, 2026-12-04)

- **Lean:** `lean/T345_CertifiedMultiscaleResidual.lean`, 6 theorems, rc=0, no sorry, sha 309dffd6…. Log `audits/lean-hashbound-2026-12-03/T345_CertifiedMultiscaleResidual.out`.
- **Rust:** `checks/t316/src/bin/t345.rs`. Log `checks/t316/t345-2026-12-04.out`: 6 instances, one run each, all rc=0.
- **RustedDuck:** rev 3c6ae53, unmodified. Min-plus is tropical, so t345 calls no RustedDuck kernel. Brotli 8.0.4.
- **Sources:** arXiv 2111.02925 (SZ3), arXiv 1805.00546, astro-ph/9911102 (starlet), doi 10.1051/0004-6361/201834933. These
  were **not re-read** in this cycle. Only the formulas quoted in the directive are used.

## Proved (Lean)
| Theorem | Content |
|---|---|
| `sz3` | pred + (x − pred) = x |
| `starlet` | c₀ = c_J + Σ_{j<J} (c_j − c_{j+1}) |
| `minplus_lipschitz` | ‖min(A+B) − min(A′+B′)‖ ≤ ε_A + ε_B |
| `decide_zero` | F ∈ ℕ and \|F̃ − F\| < ½ give F = 0 ⟺ F̃ < ½ |
| `witness_exact` | if 2ε < 1, an ε-approximate argmin is an exact argmin |
| `budget_injective` | two integer tables with a common ε-approximation, ε < ½, are equal |

## Pipeline (`t345.rs`)
1. Exact 2-core, then a greedy min-frontier elimination order.
2. Min-plus contraction of the energy E (the number of violated edges): F(x,z) = min_y [A + B].
3. Each table is encoded as an SZ3-Lorenzo residual and as a starlet hierarchy (J = 3), then Brotli-encoded and decoded
   back. **The decoded table drives the next step.**
4. E_min = λ_min(H) decides via `decide_zero`. Argmin backtracking through the decoded tables gives an optimal witness,
   which is checked on G.

| Instance | w | E_min | max states / S₃ orbits / zero-energy states | raw → Lorenzo → starlet (B) |
|---|---|---|---|---|
| K₄ | 3 | 1 | 27 / 5 / 6 | 42 → 46 → 67 |
| Grötzsch | 6 | 1 | 729 / 122 / 48 | 687 → 626 → 1697 |
| circ(13;1,5) | 7 | 1 | 2187 / 365 / 108 | 2440 → 1630 → 5607 |
| circ(30;1,4) | 8 | 0 (witness verified) | 6561 / 1094 / 576 | 11763 → 9654 → 30024 |
| planted:30 | 11 | 0 (witness verified) | 177147 / 29525 / 3888 | 134596 → 73148 → 293566 |
| planted:90 | 20 | declined (3^w > 2^20) | — | — |

## Precise obstruction
- **Error budget.** By `budget_injective`, every certified ε-encoding with ε < ½ of integer tables is injective. So a lossy
  budget below ½ carries exactly as much information as a lossless encoding. The budget Σεᵢ < ½ preserves exactness
  (`decide_zero`, `witness_exact`) but **saves no information**. That is why t345 stores residuals exactly (ε = 0).
- **Residual measure.** SZ3 residuals save up to 46 % physical bytes (planted:30). Starlet costs (J+1)× as much. Neither
  changes the number of states.
- **Lower bound.** The number of distinct table rows is bounded below by the Myhill–Nerode classes of the frontier. The
  measured state counts are 3^w, or 3^w/6 orbits under S₃. Demand-driven restriction to zero-energy states gives
  6–3888 states, which is still exponential in w.
- Polynomially bounded residual information would require frontier width O(log n). That is not given for 2-cores of
  general graphs (planted:90 has w = 20).

No P = NP claim.
