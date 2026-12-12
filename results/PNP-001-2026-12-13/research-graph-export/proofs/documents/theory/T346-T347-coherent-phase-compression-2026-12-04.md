# T346/T347 — coherent phase compression and adaptive algebraic spectral filtering (Claude, 2026-12-04)

These are two owner directives from 2026-12-04: "Coherent Phase Compression" and "Adaptive Algebraic Spectral Filtering".

- **Lean:** `lean/T346_CoherentPhaseCompression.lean`, 17 theorems, rc=0, no sorry, sha 7a90cd77…. Log in `audits/lean-hashbound-2026-12-03/`.
- **Rust:** `checks/t316/src/bin/t346.rs`. Log `checks/t316/t346-2026-12-04.out`: 7 instances, one run each, all rc=0.
- **RustedDuck:** rev 3c6ae53, **unmodified**. The kernel the directives ask for already exists there (T272):
  - `gf2::phase::gauss_sum` performs symplectic elimination, and a "nontrivial radical character cancels the entire sum",
    which is the phase filter.
  - `count_phases` provides phase-span elimination (the affine quotient), exponent bins (the rank families) and an exact
    2-adic signed power accumulator.
  - `mobius::AffineSpace` provides the windows α = a + Ku.
- **Sources not read:** doi 10.1364/AO.455006, arXiv 1512.06872 / 1512.06879, NIRSpec. They serve as physical analogy
  only. Chirp compensation corresponds to a reversible change of variables in the Gauss sum; the programmable aperture
  corresponds to an affine window.

## Proved (Lean), with χ(x) = (−1)^x
- **Character law and filter.**
  - `char_sum`: Σ_β χ(v·β) = 2^d [v = 0].
  - `phase_filter`: Σ_β χ(αᵀMβ + m·β) = 2^d [αM + m = 0].
- **Diagonal law** (`quad_diag`): over F₂, symmetric M gives xᵀMx = diag(M)·x.
  - `kernel_diag`: diag M ⟂ ker M.
  - `sign_const`: the surviving sign is constant on α₀ + ker M.
  - So an inconsistent mode is discarded before contraction, and a surviving one has amplitude ±2^{dim}.
- **Window filter** (`window_filter`): M(a + Ku) = m ⟺ (MK)u = m + Ma, as in the directive.
- **Phase recombination.**
  - `local_phase` and `zero_iff`: (s·α)(s·β) + s·α + s·β = [L(s)=0] + 1.
  - `diag_rank_one`: diag(s sᵀ) = s.
  - `recombine`: Σ_z Π_s χ(z_s q_s) = 2^{|S|} [∀s q_s = 0].
  - Together these give the exact identity **N₀ = 2^{−|S|} Σ_z χ(|z|) Σ_{α,β} χ(αᵀM(z)β + diag M(z)·(α+β))**, where
    M(z) = Σ z_s s sᵀ.
- **Windows and residue.**
  - `split`: N(A) = N(A₀) + N(A₁).
  - `residue_preserved`: (N₀ + N₁) mod q ≠ 0 implies some child has N_i mod q ≠ 0.
  - `residue_nonzero`.
- **Not formalised:** the rank form Σ_{α,β} χ(αᵀMβ + diag M·(α+β)) = (−1)^{rank M} 2^{2d−rank M}.
  - Proof sketch: the Gauss sum is congruence-invariant because m′ = Pᵀm. By classification, M ≅ I_r ⊕ 0 (giving
    sign (−1)^r) or hyperbolic ⊕ 0 (r even, m = 0).
  - t346 checks the identity against `gauss_sum` on **88,064 matrices M(z)**: all z for |S| ≤ 16, and 4096 deterministic
    z otherwise. No counterexample was found.

## Results (`t346-2026-12-04.out`)
| Instance | \|S\| | phase rank h | N₀ (count_phases = brute force) | signed rank families c_r | witness (gauge window, adaptive modulus) |
|---|---|---|---|---|---|
| K₄ | 10 | 10 | 0 | [1,−5,0,20,−16] | — |
| C₅ | 10 | 10 | 30 | [1,−10,40,−75,64,−20] | verified, v₂ trail [0,0,0], 9 calls |
| W₄ | 13 | 13 | 6 | [1,−9,44,−132,192,−96] | verified, 7 calls |
| W₅ | 16 | 16 | 0 | [1,−11,50,−80,−136,496,−320] | — |
| circ(8;1,4) | 20 | 20 | 48 | (skipped: 2^20 z) | verified, v₂ trail [3,1,0,0,0,0], 13 calls |
| Petersen, Grötzsch | 25, 31 | > 24 | declined (StateBudget 2^24) | — | — |

The witness search works as follows:
- The gauge window gives N = N₀/6, which is checked.
- Each step splits the window into the 3 values L(e_x) ∈ F₂²∖{0}. It keeps a child whose residue modulo 2^{v₂(N(A))+1}
  is nonzero. By `residue_preserved`, such a child always exists.
- The leaf has N = 1, and the colouring is checked on G.

## Precise obstruction (no NP-completeness argument)
1. **No affine quotient.** h = |S| on every instance, and this holds in general:
   - The quadratic monomial α_uβ_v (u ≠ v) occurs only in the phase of edge uv. So the edge phases are independent.
   - After removing them, α_vβ_v occurs only in the domain phase of v.
   - Hence the z ↦ M(z) family is injective and count_phases needs exactly 2^{|S|} = 2^{n+|E|} Gauss sums. Union and
     quotient compression remove nothing.
2. **No 2-adic truncation.**
   - Terms are ±2^{2d−|S|−r(z)}. For |E| ≥ n (every 2-core that is not a cycle) all exponents are ≤ 0, so no term
     vanishes modulo 2^p.
   - Cancellation only becomes visible in the full sum. The division by 2^{|S|} is checked exactly.
3. **The rank-family generating function is the count.**
   - With F(x) = Σ_r c_r x^r, the formula gives N₀ = 2^{2d−|S|} F(−½).
   - The d+1 integers c_r therefore encode #3-colourings exactly. A symbolic evaluation of F(−½) without enumerating z
     would be a polynomial **counting** algorithm, which is a stronger statement than P = NP.
   - The window filter (T347) is polynomial **for fixed M**. The hardness sits entirely in the z-sum.
   - The dual side, a fixed window over α, is T344's latent weight law: an enumeration over consistent α.
4. **Modular witness search.**
   - A fixed modulus 2^p fails when v₂(N₀) ≥ p (T344 `two_adic_blind`). Note 6 | N₀ always.
   - The adaptive modulus 2^{v₂+1} works, but it needs exact low bits, i.e. the count itself.
   - Cost: ≤ 3(d−2) + 1 counts, each 2^{|S|}.

**Next construction (materially different, not implemented).** Make M(z) **not** injective: choose a different form
system S′ (e.g. the T325 θ-space or rank-2 Plücker forms from T344 §5) whose rank-one family has a nontrivial kernel K
with odd weights excluded. Then count_phases would shrink to 2^{|S′| − dim K}. The open question is whether a polynomial
form system exists with dim K ≥ |S′| − O(log n) that preserves N₀.

No P = NP claim.
