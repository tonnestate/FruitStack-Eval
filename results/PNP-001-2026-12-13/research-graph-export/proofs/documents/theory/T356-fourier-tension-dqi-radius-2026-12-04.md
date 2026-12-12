# T356 — qutrit projector, Fourier/cycle-space form, DQI decoding radius (Claude, 2026-12-04)

Owner directive "Adaptive Quantum Morphing and Reconstruction Tunnel". T349–T355 unchanged.
Artefacts: `lean/T356_FourierTensionTunnel.lean` (9 theorems, rc=0, no sorry), `checks/t316/src/bin/t356.rs`
(analysis instrument, not a solver), log `checks/t316/t356-2026-12-04.out` (16 instances, one run each, all rc=0).
RustedDuck rev 3c6ae53 unmodified (`gf2::dynamic::{BitVector, DynamicBasis}` for the incidence rank).

## What was built and what was not
- Built: the exact algebra of the projector product, its Fourier (cycle-space) form, the sign-family (stabilizer-branch)
  decomposition with recovery, the DQI reduction with its decoding-radius bound, and the classical content of Petz recovery.
- **Not built:** QSP/QSVT circuits, an adaptive feedback loop, a streaming receiver. Reason (below): every operator in the
  tunnel is diagonal in the colour basis, so on the uniform state the measurement stream is classical sampling; a simulated
  "coherent" layer on top would be decoration. No quantum advantage is claimed or found.

## 1. Projector and sign families (Lean `projector_eigen`, `sign_split`, `proper_iff_family`, `family_affine`, `recover_step`)
- Pₑ = (2I − Z_uZ_v† − Z_u†Z_v)/3 has eigenvalue (2 − ω^d − ω^{2d})/3 = [d ≠ 0] on colour difference d = c_u − c_v.
- Pₑ = Π_{d=1} + Π_{d=2}, each a stabilizer projector (eigenspace of Z_uZ_v†). Hence
  ΠₑPₑ = Σ_{s ∈ {1,2}^E} Π_s, and Π_s is the affine F₃ family {c : Bc = s} (empty or a coset of the constants).
- One family is transformed, tested and decoded as a whole by one elimination over F₃; recovery is c_u = c_v + s_uv along a
  spanning forest.
- Degrees of freedom: n·log₂3 colour bits → n − (#components) sign bits, one per forest edge, with β₁ = m − n + c checks
  "path sum ≠ 0" on the co-tree edges. This removes log₂3 − 1 ≈ 0.585 bits per vertex exactly and no more: the checks are
  non-linear (≠ 0), and the family count stays 2^{n−c}.
- Measuring all Z_uZ_v† on the uniform state returns the tension of a uniformly random colouring. Without an adaptive step
  that is not diagonal, the tunnel equals classical random sampling.

## 2. Fourier form and cycle-space interference
Expanding Pₑ = ⅓ Σ_k w_k (Z_uZ_v†)^k with w₀ = 2, w₁ = w₂ = −1 and taking the trace gives
N = #colourings = 3^{n−m} Σ_{f ∈ Z₁(G;F₃)} (−1)^{|supp f|} 2^{m−|supp f|}.
The sum runs over the ternary cycle code (symbols = edges, checks = vertices; its Tanner graph is G itself).
This identity is derived in prose (character orthogonality); it is **not** formalised in Lean. `t356` checks it against a
direct count on every instance with β₁ ≤ 13:

| Instance | β₁ | N from the flow sum = direct count | Leading bits cancelled |
|---|---|---|---|
| K₄, wheel:5, Grötzsch | 3, 5, 10 | 0 = 0 | all (6.5, 11.4, 23.5) |
| Petersen | 6 | 120 | 1.1 of 15.9 |
| gp(8,3) | 9 | 5 634 | 0.3 of 25.4 |
| gp(12,5) | 13 | 292 866 | 0.3 of 37.5 |

Cost is 3^{β₁} terms. On the colourable high-girth instances the positive mass dominates (0.3 bits cancel); on uncolourable
ones the cancellation is total. No polynomial evaluation of the sign of the sum is known; this is the F₃ analogue of T346.

## 3. DQI as decoding of the cycle code
Source read: Jordan et al., arXiv:2408.08292v5, Theorem 4.1 and Eq. 9 verbatim; the finite-size Lemma 9.2 only in summary,
so it is not used.
- 3-COL is max-LINSAT over F₃ with B = incidence matrix and allowed set {1, 2} on every edge: r/p = 2/3.
- The code DQI must decode is C⊥ = {d : Bᵀd = 0} = the ternary cycle code; its minimum distance is the girth g.
- Hypothesis of the theorem: 2ℓ + 1 < d⊥ = g. Semicircle law (asymptotic):
  ⟨s⟩/m = (√((ℓ/m)/3) + √(2(1 − ℓ/m)/3))² for ℓ/m ≤ 1/3, and 1 otherwise.
- Lean `radius_bound`: g ≤ n and 3n ≤ 2m (minimum degree 3 after peeling) force 3ℓ < m. Lean `semicircle_strict`: the value
  is < 1 for ℓ/m ≠ 1/3. So DQI with a distance-limited decoder never satisfies all edges of a kernel.

| Instance (kernel) | m | girth | ℓ | Semicircle ⟨s⟩/m | ℓ needed (m/3) |
|---|---|---|---|---|---|
| gp(8,3) | 24 | 6 | 2 | 0.8995 | 8 |
| Petersen | 15 | 5 | 1 | 0.8796 | 5 |
| gp(12,5) | 36 | 6 | 2 | 0.8641 | 12 |
| Grötzsch / circ(13;1,5) / circ(30;1,4) | 20 / 26 / 60 | 4 | 1 | 0.8555 / 0.8352 / 0.7818 | 7 / 9 / 20 |
| all planted and rand kernels, K₄, K₃,₃,₃, wheel:5 | 6–396 | 3 | 0 | 0.6667 (= random) | m/3 |

The semicircle values are the asymptotic law evaluated at finite m; they are indicative, not exact expectations.
The bound concerns DQI with a decoder limited by the minimum distance; it is not a bound on all quantum algorithms.

## 4. Petz recovery and backward smoothing (Lean `petz_recovers`)
For diagonal (commuting) reference state π and channel N, the Petz map is Bayes inversion and returns π exactly. In this
tunnel it coincides with the reverse stream of T348; it adds no information beyond the classical backward pass.

## 5. Obstruction, common to T353 and T356
Local merge certificates (T353) and the DQI decoding radius are both capped by the girth, while a decision needs reach
Θ(m). Triangles (girth 3) give DQI radius 0 although they are what makes T353/T354 strong: the two mechanisms fail on
opposite graph classes, and neither covers density-4.5 kernels.

## Next construction
A decoder for the cycle code beyond half the minimum distance: the error patterns DQI needs are ternary edge chains of
weight ≤ m/3, and decoding them is a minimum-weight chain problem with prescribed boundary on G. Open: whether the
structured (graphic) code admits efficient decoding beyond g/2 for the specific syndromes DQI produces.

No P = NP claim.
