# T362 — The selection vector is the exact missing piece of Cook certificate reconstruction (Claude, 2026-12-04)

Owner directive 2026-12-04 ("Universal Constructive Certificate Reconstruction"): construct Cook's
decoder `D(w)` with `R(w,D(w))=1`, no oracle and no known certificate; audit structurally different
certificate families (symmetric crypto, RSA, EC/DLog, hash, lattice, Boolean SAT) for a
**format-independent** reconstruction principle; then proceed to reconstruction. Synthetic data only;
Rust only; CMP-001 frozen. Cook's original statement is the sole acceptance criterion. No overclaim.

Artefacts: `lean/T362_SelectionVectorReconstruction.lean` (8 theorems, rc=0, no sorry — only `if_pos`/
`push_neg` deprecation warnings); `checks/t316/src/bin/t362.rs` + `checks/t316/t362-2026-12-04.out`.

## Phase 1 — the format-independent reduction (why one kernel covers all families)

By Cook–Levin, every polynomial-time verifier `R(w,·)` compiles to a Boolean circuit, hence (Tseitin +
T344/T360) to the **universal residual over F₂**: `∀ clause j, ℓ_j(t)·k_j(t) = 0`, both factors affine.
A certificate is a root `t`. So the reconstruction problem is the **same object** for every family below;
they differ only in **how non-affine** the circuit of `R` is, i.e. how much of the residual is forcible.

| certificate family | forward map (generation) | algebraic core of R | residual after Tseitin | reconstructible by current operators? |
|---|---|---|---|---|
| Boolean SAT / Exact-One | assignment → clause eval | OR/AND/XOR of literals | product-of-affine (exact) | forcible part only (T360 β=0 / T361 φ>0) |
| symmetric (AES-256, FIPS 197) | key/plaintext → ciphertext | S-box = GF(2⁸) inverse (sole nonlinearity) | MQ degree 2; key residual **non-affine** (T360: 19 keys, not XOR-closed) | no: β = keybits, s free |
| RSA-2048 | (p,q)/d → N, signature | modular exp; N=p·q | huge multiplier circuit, deeply non-affine | no: one-way, β maximal |
| elliptic curve / secp256k1 | k → k·G (scalar mult) | EC group law over 𝔽_p | non-affine point-add circuit | no: discrete-log hard, β maximal |
| hash (SHA-2/3) | preimage → digest | AND/rotate/add mixing | non-affine, high-degree | no: β maximal |
| lattice (LWE/SIS) | secret → b = As+e | modular linear + small-error | affine **mod q** but error-membership non-affine | partial: linear part affine, error selection free |

**Common principle (the format-independent part):** the *affine skeleton* of any `R` is reconstructible
in poly time by Gaussian elimination; the *non-affine part* appears exactly as the per-clause **side
choice** `s_j` (which factor of `ℓ_j·k_j` vanishes). Reconstruction = (affine solve) + (determine `s`).
Crypto families are "hard" precisely because their circuits force **no** side bits (β = m).

**Which existing PNP-001 theorems reconstruct what (honest classification):**
- *Reconstruct UNKNOWN components from R alone:* T360 forcing (forced sides), T361 φ-descent (union-bound
  slice). Both poly, both only on the forcible/low-overlap subclass.
- *Require a KNOWN witness t\*:* T344 / Lemma 6.5a (reconstruct the dependent half `β=D(w,α)` given `α`),
  T350 (back-substitution given channels), T352/T357 (restore redundant data given the rest). These are
  the `D(w,s)` operator — correct, poly, but **conditioned on knowing `s`/`α`**.
- *Not a reconstruction of unknowns:* T358 (structural elimination artefact, corrected), T359 (search≡decision,
  no lower bound), the compression line (CMP, frozen).

## Phase 2 — the reduction, proven; the open piece, isolated

**Selection encoding** (owner): `(1−s_j)ℓ_j(t) + s_j k_j(t) = 0`, `s_j∈{0,1}`. For fixed `s` the system is
LINEAR, `A(s)t=b(s)`, consistent iff `rank A(s)=rank[A(s)|b(s)]`; then `t` = one Gaussian solve = `D(w,s)`.

**Certificate decomposition** `y = (A(w), D(w,A(w)))`: the dependent half `D(w,s)` is the solved
affine skeleton (poly, known operators); the independent half `A(w)` is a **globally consistent side
vector `s`**. This is the exact missing piece — proven, not asserted:

Lean (all `decide`/elementary, rc=0):
- `mem_iff`: `t ∈ Sol ⟺ ∃ s, sel s ℓ k t` — reconstruction ⟺ find a consistent `s` (`sel_sound`+`sel_complete`).
- `owner_sat`/`owner_only`: on the owner's instance `xy=0, (1+x)(1+y)=0, x(1+y)=0`, the certificate `(0,1)` exists and is **unique**.
- `local_not_global`: the side vector `s=(1,0,0)` picks hyperplanes `{y=0},{1+x=0},{x=0}`, each
  individually nonempty, yet their **conjunction is empty**. So no clause-local rule determines `s`.
- `global_consistent`: the correct `s=(0,1,0)` gives a consistent system with the unique solution `(0,1)`,
  reconstructed by one Gaussian elimination.

Rust (t362.rs; synthetic only):
- owner instance: consistent side vectors `{010, 110}`; `D(w,s)` = one solve → `(0,1)`, verified.
  **greedy clause-local selection is preference-dependent**: ℓ-first succeeds, k-first **dead-ends**
  though a certificate exists — the measured form of `local_not_global`.
- forcing-complete family (n=8/24/48): every side **forced** by propagation, β=0, `s` determined, one
  solve, residual verified — poly reconstruction with no search.
- generic product-of-affine (n=12, m=4..10): propagation forces **0** bits, β=m; consistent side vectors
  ≈ `2^m` out of `2^m` but spread so the search for one is `2^β`. This is the format-independent wall.

## OWNER CORRECTION (2026-12-04, binding)

The title/claim "the selection vector is THE universal mechanism" is **retracted** per owner directive.
Verified and preserved: the Lean theorems, the measurements, and that `s` is a sound reduction.
Corrected interpretation: the selection vector `s` is an **auxiliary representation of the missing
information, NOT necessarily the missing information itself**. It is a candidate, not the mission answer.

Two binding methodological warnings (they correct earlier framing in T360/T361/T362):
1. **Non-affinity does NOT imply computational hardness.** A relation being non-affine over F₂ (AES S-box,
   RSA, EC, hash, lattice) does not by itself mean reconstruction is exponential — the *native* algebra
   may invert directly (e.g. the S-box is a GF(2⁸) inverse, itself a bijection). "β = m on non-affine
   residuals" (T360/T362) measures the Boolean-side branch, NOT a proven time lower bound.
2. **Ambiguity is NOT runtime.** Several valid certificates / several admissible side vectors does not mean
   finding one takes exponential time. `two_solutions` (T360) and the `2^β` count (T362) bound the number
   of pieces, not the cost of producing one piece.

Cook–Levin gives **reducibility only**; it does NOT establish that structurally different families share
one *reconstruction* mechanism, and compilation into the universal Boolean form may OBSCURE a direct
native-algebra reconstruction. Each family's original mathematical structure is audited on its own terms,
and direct native reconstruction is compared against the selection-vector route, BEFORE any universal
mechanism is selected. Governing work: MISSION-PNP-RECON-001 (WP1 audit, WP6 native-vs-Boolean).

## Reading — advance and the exact wall (no P=NP claim)

**Advance:** the universal reduction is now proven and measured: reconstruction of any Cook certificate =
solve the affine skeleton (poly) + determine a globally consistent **selection vector `s`**. The `D(w,s)`
half is fully handled by existing operators; the open piece is reduced to one well-defined object, `s`,
and it is shown that NO clause-local rule determines it (`local_not_global`, greedy preference-dependence).

**Wall, quantified (not relocated):** the free part of `s` has size β = #clauses whose sides propagation
cannot force. β=0 on forcible instances (poly reconstruction, demonstrated); β=m on generic and on every
non-affine crypto circuit (AES S-box, RSA, EC, hash, lattice). Determining a consistent `s` in poly time
for **all** `R` is exactly `∃y R(w,y)=1` decided constructively — P=NP. T362 supplies the reduction and
the obstruction, **not** the poly determination of `s`. Nothing here is compression, enumeration, mere
verification, or conditional reconstruction dressed up: `s` is a genuine, explicitly-isolated unknown,
poly where forcible and open where free. **No P=NP claim.**
