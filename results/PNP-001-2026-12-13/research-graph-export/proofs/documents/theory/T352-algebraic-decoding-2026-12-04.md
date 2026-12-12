# T352 — algebraic decoding as the decision mechanism (Claude, 2026-12-04)

Artefact: `lean/T352_AlgebraicDecoding.lean` (12 theorems, rc=0, no sorry; hash log in `audits/lean-hashbound-2026-12-03/`).
**No Rust for T352**: the Berlekamp–Welch receiver and a Berlekamp–Massey module were planned but not built, because the
owner's next directive (T353) arrived first. Viterbi (= min-plus frontier, T345) and belief propagation (= saturation, T349)
are identifications only, not new code.

## Literature actually read
- Guruswami–Sudan, ECCC TR98-043: abstract only. Quotes: "find all univariate polynomials p of degree at most k",
  "Our algorithm solves this problem for e < n - sqrt{kn}".
- Gemmell–Sudan (Berlekamp–Welch presentation): **not obtained** (404 / timeout). Massey 1969: PDF is a scan, theorem text
  **not readable**. The Berlekamp–Welch statement below is therefore proved from scratch in Lean, not taken from a source.
  Berlekamp–Massey is not used.

## Proved (Lean)
- `rs_distance`, `unique_decoding`: distinct polynomials of degree < k agree on < k points; N ≥ k + 2e observations with ≤ e
  errors determine P.
- `key_equation`, `locator`, `berlekamp_welch`, `key_solvable`: every solution of Q(tᵢ) = yᵢE(tᵢ), E ≠ 0, deg E ≤ e,
  deg Q < k+e on N ≥ k+2e points gives Q/E = P; a solution exists.
- `rate_bound`, `redundancy_bound`: if a degree < k code on N points contains two words differing in ≤ δ positions, then
  N < k + δ; so N ≥ k + 2e forces 2e < δ.
- `gs_radius`: agreement t with t² > N(N − δ) means fewer than δ errors (list decoding does not pass δ either).
- `erasure_unique`, `blind`, `rejection`: sound (error-free) observations determine the certificate iff the observation
  kernel is trivial; observations that depend on G alone cannot select between two certificates; a rejection needs a sound
  refutation for every value of the missing symbols.

## Answer to "can the tunnel construct N ≥ k + 2e observations without solving the instance?"
- Observations produced by saturation are sound (T349 `sound`): e = 0. Decoding is then erasure decoding; the deficit
  k − rank is exactly the set of free decision symbols, and nothing in §1–§2 supplies them.
- For any polynomial-evaluation encoding of the colouring on vertex positions, δ is the smallest Hamming distance between
  two colourings. One freely recolourable vertex gives δ = 1, hence e = 0 and k = N: no redundancy at all.
- The T351 filters (peel, dominance, sealed components) remove exactly such small-distance pairs; they raise δ of the residual
  family but give no bound.
- Precise obstruction: redundancy is bounded by the minimum distance of the solution family, which the graph does not control.
  This motivated T353 (transformations that remove degrees of freedom instead of correcting them).

No P = NP claim.
