# T359 — Constructive reconstruction vs enumeration: search↔decision self-reducibility (Claude, 2026-12-04)

Owner directive "PNP-001 — Fundamental Research Redirection": stop compressing state spaces; ask
whether a **reconstruction operator** `R((Pᵢ,Cᵢ)) = K'` can recover a consistent key *without
enumerating the key space*. AES-256 known-plaintext recovery as the reference instance.

Artefacts:
- **Lean:** `lean/T359_ReconstructionOperator.lean`, 9 theorems + 4 defs/instances, rc=0, no sorry.
- **Rust:** `checks/t316/src/bin/t359.rs`, log `checks/t316/t359-2026-12-04.out` (one run).
- No new dependency; RustedDuck not touched; V26 unchanged.

## 1. The core answer: reconstruction is not asymptotically easier than enumeration

The directive's hope is that *constructive inversion* might beat *enumeration*. For every
NP-consistency predicate this is provably false, via self-reducibility. Let the key be `n` bits,
`valid K := (∀ i, F K Pᵢ = Cᵢ)`.

- **Verification is cheap** (Lean `verify_decidable`): `valid` is decided by one forward evaluation
  per pair — this is ordinary decryption with a known key, and it is *not* key recovery.
- **The problem is always decidable** (`exists_decidable`): the key space is finite, so brute force
  terminates. P vs NP is entirely about the *polynomial* cost, which finiteness does not supply.
- **Reconstruction ⟹ decision** (`decision_of_reconstruction`): an operator that returns a valid key
  whenever one exists answers the existence question with one extra verification. A polynomial `R`
  gives a polynomial decision procedure.
- **Decision ⟹ reconstruction** (`start`, `step`, `terminal`, `reconstruct`): a prefix-existence
  oracle `O(v,i) = "∃ valid K agreeing with the first i committed bits of v"` builds a witness one
  bit at a time. `step` commits bit `i` using the witness's own bit; `terminal` shows the fully
  committed vector is itself valid; `reconstruct` runs the induction to produce the witness in
  **exactly `n` oracle calls**.

Hence `R` polynomial ⟺ the decision oracle polynomial. Reconstruction and decision are polynomially
interchangeable: the reframing from "compression/enumeration" to "reconstruction" is a change of
*view*, not of *complexity*. This directly refutes the hoped-for asymmetry.

## 2. The honest cost identity

`reconstruct` gives the exact decomposition
```
T_R(n) = n · T_oracle(n) + n · T_verify(n)
```
The wrapper is **linear** in the key length (n oracle calls, n verifications). Every bit of the
hardness is inside `T_oracle` = the decision problem. This is the T358 finding restated in the
reconstruction frame: T358 localised the exponential in `R` = #affine cosets representing the
non-affine solution family; T359 localises it in `T_oracle` = deciding prefix-feasibility. Same wall.

**Measured** (`t359.rs`, 20-bit-key SPN, 16-bit block, 4 rounds, local keys):
- one consistency check ≈ 368 ns (cheap, as predicted);
- recovery: **20 oracle calls** (= KEYBITS, linear), recovered key = secret, verified consistent;
- total keys examined 319 521 vs pure enumeration 2²⁰ = 1 048 576 → ratio **0.305×**.
  The sub-1 ratio is only the constant-factor saving of a *find-first* oracle that stops at the first
  consistent completion; the first bit's oracle alone is already Θ(2ⁿ⁻¹), so the asymptotics are
  unchanged. Self-reduction removes no exponent.

## 3. Consistent key vs unique key (§4, measured)

- `unique_of_injective`: if `K ↦ (F K Pᵢ)ᵢ` is injective, at most one key is consistent.
- `nonunique_of_collision`: a collision exhibits two distinct consistent keys — the under-determined
  regime (too few pairs).
- **Measured** uniqueness threshold with a 16-bit block and a 20-bit key: m=1 pair (16 constraint
  bits) → 14 consistent keys (≈ 2²⁰⁻¹⁶); m=2 (32 bits) → unique. Prediction ⌈key/block⌉ = 2 pairs,
  confirmed. "Recover a consistent key" and "identify the original key" coincide only above the
  information threshold; below it, reconstruction is intrinsically set-valued.

## 4. AES as a reference instance (§5)

- `sbox_quadratic`: the AES S-box inner map is the GF(2⁸) multiplicative inverse, cut out by the
  quadratic relation `x·y = 1` (x ≠ 0). SubBytes is the **sole** nonlinearity; ShiftRows,
  MixColumns, AddRoundKey and the S-box affine shell are F₂-affine. So AES key recovery is a
  **multivariate-quadratic (MQ) system of degree 2** over GF(2⁸) — a structured instance.
- `inv_involutive_on_units`: the inverse is a bijection, so the cipher is a permutation for each key
  (known-key decryption is exact).

**Relationship to the Clay problem.** AES-KPA ≤ MQ-solving over a finite field; MQ-solving is
NP-complete. A polynomial reconstruction operator for arbitrary MQ systems would, by §1–§2, give a
polynomial decision procedure for an NP-complete family ⇒ P = NP. AES-256 is one *structured*
instance (fixed width 256, degree-2 relations, high diffusion). Its structure gives **no known
collapse** of `T_oracle`: best public key recovery is biclique ≈ 2²⁵⁴·⁴, not polynomial. AES is a
reference instance, never a sufficient asymptotic proof — the directive says so.

## 5. Which existing PNP-001 results are genuine reconstruction operators

Re-read under the reconstruction lens:
- **T344 β-elimination / `reconstruct`, T331 AffineSpace**: *genuine* constructive recovery — β is
  recomputed, not stored (the `x = Decode(R', x')` pattern). But it recovers the *eliminated-redundant*
  coordinates only; the hard α-register is not reconstructed, it is searched.
- **T352 Berlekamp–Welch (`berlekamp_welch`, `key_solvable`)**: a *true* algebraic reconstruction
  operator — `P = Q/E` from `N ≥ k+2e` sound observations. The barrier is §T352.4: observations that
  depend on the instance alone (blind) cannot single out a certificate; a reconstruction needs
  `N ≥ k+2e` *consistent* observations, and producing them is the search.
- **T354 gauged probing (`forced_merge`)**: reconstructs forced relations locally; capped by girth.
- **T357 RGB morphing (`morphEquiv`, `valid_iff_defect_zero`)**: an *exact bijective* reconstruction
  of the colour channel from the defect channel — but it is a per-vertex reparametrisation, removing
  only the redundant defect d.o.f. (T344/T350 wall).
- **T358 execution path**: `T_total ≤ 6K·R·n^k`, exponential localised in `R`.

Common verdict: each is a reconstruction operator for the *redundant/affine* part of the information;
none reconstructs the *decision-bearing* part without the enumerating oracle. This is exactly §2.

## 6. Precise open obligation

Identical in content to T358/T344, now in reconstruction language: find a representation class that
(a) represents the solution family of a bounded-degree MQ / 3-COL instance, (b) is polynomially
checkable, and (c) supports a prefix-feasibility oracle `O(v,i)` in polynomial time. Affine cosets
fail (c) (R exponential, T358.triangle_not_coset). The only class not yet refuted: **quadratic F₃
varieties** (T355 §7) — whether `O(v,i)` is polynomial when the family is a union of polynomially
many quadratic pieces. A polynomial `O` would be P = NP; no such operator is claimed.

No P = NP claim.
