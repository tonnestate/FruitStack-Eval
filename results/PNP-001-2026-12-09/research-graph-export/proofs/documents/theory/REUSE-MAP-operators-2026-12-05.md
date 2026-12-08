# REUSE MAP: existing operators as backward maps g_S (2026-12-05)

Read-only retrieval. No code written, no graph/duckdb/proofbook touched. Sources are theory notes under
`/root/fruits/research/PNP-001/theory/` unless stated. Artefact existence checked: Lean under
`/root/fruits/research/PNP-001/lean/`, Rust under `/root/fruits/research/PNP-001/checks/t316/src/bin/`.

## Summary table

| Item | Note (source file) | Reconstructs | Backward map g_S? | Rust | Lean |
|---|---|---|---|---|---|
| T357 | `T357-rgb-morphing-colour-defect-split-2026-12-04.md` | defect half q from colour half c (q := 0) | Only for the defect registers; not for colour cells | `checks/t316/src/bin/t357.rs` | `lean/T357_RGBMorphing.lean` (9 thm + morphEquiv) |
| T352 | `T352-algebraic-decoding-2026-12-04.md` | P = Q/E from N ≥ k+2e observations | Conditional on consistent observations; the N-point input is the search | NONE (planned, not built) | `lean/T352_AlgebraicDecoding.lean` (12 thm) |
| T151 | `T151-cross-characteristic-self-completion-2026-11-30.md` | 2-support facts transferred between F₂/F₃/ℚ/ℤ | No (transfer of facts, not a value map) | checks/T151_cross_characteristic.py (cited in note, not re-verified) | none cited |
| T359 | `T359-reconstruction-vs-enumeration-self-reducibility-2026-12-04.md` | witness via n prefix-oracle calls | Wrapper only; cost = n·T_oracle | `checks/t316/src/bin/t359.rs` | `lean/T359_ReconstructionOperator.lean` (9 thm) |
| T360 | `T360-witness-free-inversion-affine-propagation-2026-12-04.md` | forced clause sides; preimage set on forcing-complete subclass | Yes on forcible subclass (β=0); no on β>0 | `checks/t316/src/bin/t360.rs` | `lean/T360_WitnessFreeInversion.lean` (11 thm) |
| T361 | `T361-pessimistic-estimator-witness-decoder-2026-12-04.md` | witness bit-by-bit when φ_root > 0 | Yes on union-bound slice Σ2^{-c_j} < 1 | `checks/t316/src/bin/t361.rs` | `lean/T361_PessimisticWitnessDecoder.lean` (5 thm) |
| T362 | `T362-selection-vector-universal-reconstruction-2026-12-04.md` | one Gaussian solve given side vector s; s itself open | D(w,s) yes; determining s is the open piece | `checks/t316/src/bin/t362.rs` | `lean/T362_SelectionVectorReconstruction.lean` (8 thm) |
| T306 | `T306-recursive-state-contraction-2026-12-04.md` (§D1) | colouring ↔ data (c = (2t+p) mod 3; φ = (4c+3p) mod 6) | Yes, explicit both directions (3-colouring representation) | `checks/t306/winding.rs` (cited) | cited in §D1 |
| T344 | `T344-reversible-recombination-pipeline-2026-12-04.md` | β recomputed from current α by Gaussian elimination | Yes for eliminated redundant coordinates only | RustedDuck AffineSpace (cited) | T331 `beta_elimination`, T344 `reconstruct` |
| T350 | `T350-algebraic-tunnel-interpolative-reconstruction-2026-12-04.md` | back-substitution of eliminated rows | Yes, stores inverse rows; decision cost not polynomial | (see note) | `lean/T350_AlgebraicTunnel.lean` |
| T174 | `T174-F3-delta-contraction-three-faces-2026-11-30.md` | values on set S via forcing; gates outside S contracted | Partial: local forcing rule only | not checked | not checked |
| T183 / T182 | `T183-global-acceptance-certificate-construction-2026-11-30.md`, `T182-...` | syzygy kernel Syz(r) = ⟨K_ij, A_i⟩ | No: invariance of residual, not a reconstruction (Cor 183.4 WITHDRAWN) | not checked | not checked |

Lookup results: T352 Rust = NOT FOUND (note states none built). T357 Rust: present. T359–T362 Rust: present.
Landau bounds: the notes state Landau only for T360 (T_R = T_propagate + 2^β·O(n³)), T361 (n rank steps), T359
(T_R = n·T_oracle + n·T_verify). T352, T357, T151, T362 state NO asymptotic bound; reported as NOT STATED.

## Per-item entries

**1. T357 (quantum morphing / RGB blow-up).** Provides: an explicit bijection of F₃² on kernel coordinates (a,b),
c = a + 2b, q = b − c(c−1)/2, inverse b = q + c(c−1)/2, a = c − 2b (Lean `morphEquiv`); the valid RGB subspace is
exactly q = 0 (`valid_iff_defect_zero`); the edge condition depends only on c (`colour_determines`,
`edge_depends_only_on_colour`), so the blow-up kernel splits into |V| colour registers ⊕ |V| defect registers and
q := 0 is an exact, reversible elimination. Does NOT: reconstruct any colour value from a support set; the note's own
measurement says it removes the defect half only and leaves the colouring (120 colour registers) untouched. The name
"Quantum Morphing" is the owner's label; the note's title is "RGB blow-up morphing".
Usable as g_S: YES for the defect registers (S = defect, support = colour); NO for the colour cells.

**2. T352 (Berlekamp–Welch).** Provides: unique decoding (N ≥ k+2e observations with ≤ e errors determine P),
Berlekamp–Welch key equation Q(t_i) = y_i E(t_i), solution Q/E = P (`berlekamp_welch`, `key_solvable`), a
rate/redundancy bound, and erasure/blind/rejection lemmas. Lean only; no Rust (Berlekamp–Massey and BW receiver were
planned, not built). Inputs: N points (t_i, y_i), degree bound k, error bound e. Landau: NOT STATED. Literature
sources not obtained; the BW statement was proved from scratch in Lean. Does NOT: produce the N ≥ k+2e consistent
observations; with sound (e = 0) observations it is erasure decoding, and blind observations cannot select a
certificate. The note's conclusion: redundancy is bounded by the minimum distance of the solution family, which the
graph does not control.
Usable as g_S: CONDITIONALLY. The algebra is an exact reconstruction once the consistent observations exist; producing them is the search.

**3. T151 (cross-characteristic coupling over {0,1} ⊂ ℤ).** Provides: the F₃ equivalence Ax ≡ 1 (mod 3) ∧ x² = x ⇔
positive 1-in-3-SAT; transfer of 2-support relations (x_v = c, x_u − x_w ∈ {0,1}-type facts, contradictions) from one
characteristic into ℤ and hence every F_p and ℚ, since {0,1} embeds injectively and range length 3 = p makes the lift
exact for p = 3. Coupling refutes UW4_p36_s1 (n=122) that every isolated closure reaches a fixpoint on. Does NOT: lift
relations of support > 2 with coefficient range ≥ p; provide a new proof class (the note's §6 gives a short CP
refutation of the decisive instance); reconstruct values. Each transfer step is PC degree ≤ 2.
Usable as g_S: NO. It is a fact-propagation coupling, not a value map.

**4. T359 (search ↔ decision).** Provides: reconstruction ⇒ decision (`decision_of_reconstruction`) and
decision ⇒ reconstruction in exactly n oracle calls (`reconstruct`, prefix oracle O(v,i) = "∃ valid K agreeing with the
first i bits"). Lean 9 theorems; Rust `t359.rs`. Landau: T_R(n) = n·T_oracle(n) + n·T_verify(n). Does NOT: remove any
exponent; the note states T_oracle carries all the hardness. Its measured 0.305× ratio is a constant factor only.
Usable as g_S: only as a generic wrapper around an oracle; it does not supply a cheaper g_S.

**5. T360 (affine-propagation inversion, witness-free).** Provides: sound propagation `force` (forced clause sides
using only ℓ_j ≡ 1 on the current affine region A, no witness, no oracle); `forcing_complete`: if propagation makes every
clause identically satisfied on A, every point of A is a preimage, solved by one Gaussian elimination in O(n³). Residual
exactly 2^β affine pieces, β = #ambiguous clauses at the fixpoint; `no_force_x/y` and `two_solutions` show x·y = 0 on F₂²
is the local obstruction. Landau: T_R = T_propagate (O(m·n²)) + 2^β·O(n³); β = O(log n) gives polynomial. Open
obligation: make β poly-bounded without the 2^β branch. Does NOT: resolve ambiguous clauses (note measures β = m on
random and AES residuals). Caveat in the T362 owner correction: non-affinity does not by itself imply hardness, and β
measures the Boolean branch, not a proven time lower bound.
Usable as g_S: YES on the forcing-complete subclass (β = 0); NO elsewhere.

**6. T361 (pessimistic-estimator decoder, T269 Prop 269.4).** Provides: φ(A) = |A| − Σ_j |A ∩ B_j| (first-Bonferroni
lower bound, computed by rank); `boole`: φ(A) ≤ |Sol|; `sound`: φ > 0 ⇒ Sol ≠ ∅; `phi_additive`; `descent`: a positive child
always exists, so n rank steps reconstruct a verified witness. Landau: n Gaussian-elimination steps. Does NOT: cover the
gap. `phi_not_necessary` shows φ ≤ 0 on a satisfiable instance; random satisfiable instances lie mostly in the gap for m ≳ 8.
Closing it needs the full inclusion–exclusion correction (T269 Prop 269.5), which the owner acknowledged is
P = NP-equivalent. The note makes no P = NP claim.
Usable as g_S: YES on the slice Σ_j 2^{-c_j} < 1 (φ_root > 0); NO in general. The descent step is a valid backward map there.

**7. T362 (selection vector).** Provides: reduction of any Cook certificate to the universal residual ∀j ℓ_j·k_j = 0 over
F₂; selection encoding (1−s_j)ℓ_j(t) + s_j k_j(t) = 0, so for fixed s one Gaussian solve gives D(w,s) (`mem_iff`,
`sel_sound`, `sel_complete`); `local_not_global` (clause-local choice of s is insufficient); `global_consistent`. Owner
correction (binding): s is an auxiliary representation, NOT the universal mechanism. Does NOT: determine s in polynomial
time in general. The note explicitly states this is the P = NP wall. Landau: one Gaussian solve per s (poly); the cost of
finding consistent s is OPEN.
Usable as g_S: YES for D(w,s) given s; NO for the determination of s. Retain only as the reduction.

**8. T306 (colouring ↔ data, backward map).** Provides: `colouring_of_data` and `data_of_colouring` (Lean §D1), both
constructive: colour c = (2t + p) mod 3; backward map φ = (4c + 3p) mod 6; `colourable_iff_winding`, `cycle_certificate`.
Rust checks every reconstructed colouring (`checks/t306/winding.rs`, cited). Bellman–Ford sufficiency not formalised. Does
NOT: state a Landau bound; the reconstruction is for a 3-colouring winding representation, not 1-in-3 cells.
Usable as g_S: YES, explicit and invertible, but only for the winding/colour representation; reuse as a pattern for
an explicit backward formula with Lean proof.

**9. T344 (β-elimination reconstruct).** Provides: β is not stored; it is recomputed from the current α by Gaussian
elimination (`BetaElim` in R; Lean T331 `beta_elimination`, T344 `reconstruct`). Reconstruction principle: a discrepancy δ
is recomputed during uncomputation (the arXiv 2610.22367 idea, cited in the note). Does NOT: reconstruct the hard α-register;
per T359 §5 it recovers only eliminated redundant coordinates. Weighted modular contraction and tapered Hermite
reconstruction were not implemented.
Usable as g_S: YES for eliminated redundant coordinates given support α; this is the closest existing "recompute from
support" operator.

**10. T350 (reverse reconstruction by back-substitution).** Provides: eliminated rows stored as inverse operators; decoder
back-substitutes in reverse order (O(d·w), d ≤ w back-substitution rows); Lean `T350_AlgebraicTunnel.lean`. Does NOT:
bound the decision (note: "not bounded polynomially"); reed–solomon and CRT reconstruction not implemented.
Usable as g_S: YES as a pattern (stored inverse rows give a backward map); cost is the storage of the inverses.

**11. T174 (forcing / backward adjoint / partial contraction).** Provides: at an AND gate with a_g = 0, the cone feeding
only b_g contracts without evaluation (forcing); Prop 174.2 says LFC forcing labels, backward adjoint refutations and partial
δ-contractions coincide up to poly(n) factors. Does NOT: give a general map beyond the forced cone. Not verified in Lean/Rust
in this read.
Usable as g_S: PARTIAL, a local forcing rule only.

**12. T183 / T182 (syzygy).** Provides: complete generators Syz(r) = ⟨K_ij = r_i e_j − r_j e_i, A_i = (1−r_i²) e_i⟩_R (T183
owner statement with a pointwise proof); T182 Thm 182.1 invariant multipliers in Z(x). Does NOT: reconstruct values. Every
syzygy transformation leaves the residual unchanged, so the syzygy direction is a kernel of invariance, not a backward map.
Cor 183.4 ("syzygy compression is powerless") is WITHDRAWN per the note.
Usable as g_S: NO. Use only as an analysis of which representatives are equivalent.

## Other keyword hits (not reviewed as operators)

- Keyword counts (backward lift / reconstruct / syzygy / kernel direction / contraction / bijection / invert / column contraction) are highest in
  `TVM-hyperplane-avoidance-2026-12-04.md`, `T359`, `T362`, `TVM-hyperplane-avoidance-2026-12-05.md`, `T183`, `T306`, `T25`, `T41`, `T344`,
  `T31`, `T199`. T25, T41, T31, T199, T270, T254, T97, T93, T57 were NOT READ; treat their hits as unverified.
- `DOM` / `LOW`: referenced only in `TVM-hyperplane-avoidance-2026-12-05.md` (DOM fold, LOW lift, reduce.rs). No T-number entry found.
- `BROOKS`: no operator entry; `T317-constructive-DLC-gallai-contraction-2026-12-04.md` mentions Brooks/Lovász as `lovasz_step`
  (constructive degree-list colouring), a candidate for a colouring backward step, not checked further.

## Reuse verdict

- Directly reusable as backward maps (explicit, proved or measured): T344 β-recompute, T350 inverse-row back-substitution, T306 colouring/data
  maps, T360 forcing (on β=0 subclass), T361 descent (on φ_root > 0 slice), T357 defect elimination (defect registers only), T362 D(w,s) given s.
- Conditional or not reusable: T352 (needs consistent observations, no Rust), T359 (wrapper, no speedup), T362 s-determination (open),
  T361 general φ (gap), T360 β > 0 (open).
- Not backward maps: T151 (fact coupling), T183/T182 (syzygy invariance), T174 (local forcing only).
- NOT FOUND: T-entry labels for "Quantum Morphing" beyond the T357 note title; T352 Rust; Landau for T151, T352, T357, T362.
