# T357 — RGB blow-up morphing, colour/defect decoupling, spectral transfer (Claude, 2026-12-04)

Owner directive "Universal RGB Blow-Up Quantum Streaming / 4K Interpolation". Reuses the owner's derived transformation.
T349–T356 and V26 unchanged. RustedDuck not called. Artefacts: `lean/T357_RGBMorphing.lean` (9 theorems + morphEquiv, rc=0, no sorry),
`checks/t316/src/bin/t357.rs`, log `checks/t316/t357-2026-12-04.out`.

## Reused, not restarted
- Edge projector and Fourier form: already T356 (`projector_eigen`); not rebuilt.
- Sign/defect families, reverse feedback, interpolation receiver: T348–T351, T355; reused.
- BTC-001 (owner-CLOSED 2026-12-03): the amplitude identity ⟨0|U|0⟩ = #F/2^d there hit an exponential readout barrier
  (the sign of a cancelling sum). That is the same obstruction as T346/T356 §2; BTC-001 supplies no new poly readout and is
  not reopened.

## 1. The morphing operator (owner's transformation, now proved exact)
On the two F₃ kernel coordinates (a, b): c = a + 2b, q = b − c(c−1)/2 (over F₃, /2 = ·2); inverse b = q + c(c−1)/2,
a = c − 2b. Lean `morphEquiv`: it is a **bijection of F₃²**. Lean `valid_iff_defect_zero`: the valid RGB subspace
{(1,0),(0,1),(0,0)} is **exactly q = 0**. Colours c(R,G,B) = (1,2,0). All verified in `t357` on the 9 states.

## 2. The one clean structural fact: colour/defect decoupling
Lean `colour_determines`, `edge_depends_only_on_colour`: on valid states the proper-colouring edge condition c_u ≠ c_v
depends only on the colour channel c, never on the defect q. Therefore:
- the 2|V|-dimensional blow-up kernel splits as **|V| colour registers (c) ⊕ |V| defect registers (q)**;
- the defect half is eliminated **exactly and for free** by q := 0 (reversible, Lean inverse);
- the residual is the **plain F₃ 3-colouring in the c-variables** — unchanged.

Measured: planted:120 kernel, 380.4 potential bits → 190.2 bits after defect elimination = the plain colouring in 120
colour registers; executed registers stay 120. **The morphing removes the blow-up's redundancy exactly and nothing more.**
This is the precise, provable answer to "does the blow-up/RGB reparametrisation compress the problem": it compresses the
half that was never the problem, and returns the colouring untouched.

## 3. Spectral transfer and 4K interpolation (Lean `spectral_power`, `E_exact_one`)
- RGB transfer identity Aˡ = (2ˡ/3)J + (−1)ˡ(I − J/3) is the spectral form of A = 2·e + (−1)·(1−e) with e = J/3 idempotent.
  Lean `spectral_power`: in any commutative ring, A = a·e + b·(1−e), e²=e ⇒ Aˡ = aˡ·e + bˡ·(1−e). Verified l = 1..8;
  tr Aˡ = 2ˡ + 2(−1)ˡ = number of proper 3-colourings of the cycle C_l.
- Exact-one interpolation E(a,b,c) = a+b+c − 2(ab+ac+bc) + 3abc is the indicator of exactly one argument = 1 (Lean
  `E_exact_one`, verified on 0/1).
- The 4K analogue N_t = N₀·4ᵗ: the generating operator (A, E) stays O(1) while the represented family grows. But the
  transfer operator only **counts** colourings along a path/cycle; it does not **construct** one, and its action on a
  general graph is the same cancelling character sum as T356 §2. Resolution grows for free; the executed colour registers
  do not shrink.

## 4. Where the wall is (unchanged, now sharper)
Every mechanism the directive lists is one of: (i) an exact per-vertex reparametrisation (the morphing — removes the defect
half only); (ii) a counting/transfer identity with an exponential cancelling sum (spectral transfer, Fourier, DQI — T356);
(iii) a local filter capped by the girth (T353–T354). None reduces the |V| colour registers. The open task the owner names —
resolving the **global** colour dependencies with polynomially many executed registers — is exactly the point none of these
reach, because each is either local or a reformulation of the full F₃ colouring.

The honest next lever is the only class not yet exhausted (T355 §7): **higher-degree (quadratic) F₃ invariants of the colour
registers**, certified by probing and falsified by Kempe mobility — i.e. working inside the c-variables, not reparametrising
around them.

No P = NP claim.
