# BSD-001 — Ledger (opened 2026-12-11)

Goal (owner brief): Lean-verified unconditional proof of BSD over ℚ; fallback = exact remaining
obligations + preserved verified results. Status labels per /root/.claude/CLAUDE.md
(BEWIESEN / BEDINGT / WIDERLEGT / OFFEN / EXTERN / ZITAT).

Layout: `lean/BSD001/*.lean` proofs · `graph/` theorem graph (CSV = source of truth, loaded into
RustedDuck by `graph/load.sh`) · `recovery/` T001 (PNP), T002 (YM), T003 (external literature).

## Hypotheses

| # | Hypothesis | Prediction / H0 | Probe | Verdict |
|---|---|---|---|---|
| H1 | Schur elimination + `S(t)=tG+O(t²)`, `det G≠0` ⇒ `ord det M = r` | H0: counterexample exists | Lean proof `OrderLemma.lean` | ~~CONFIRMED / BEWIESEN~~ (corrected 2026-12-11, refuter): the two pieces are BEWIESEN separately (`det_block_schur` over a field K; `rootMultiplicity_det_eq_card` for polynomial S = t(G+tH)); the composed statement over K[[t]] / analytic families is **OFFEN** (not formalised) |
| H1′ | H1 advances BSD-RANK on its own | H0: H1 holds only given an arithmetic `M(t)` (node O-ID) whose `ord det M` equals `ord_{s=1}L(E,s)` and whose leading block is the NT Gram matrix | logical check: O-ID already contains `ord det M = ord L` and `size G = rank`, so O-ID ⇒ BSD-RANK in one line | **FALSIFIED** — H1 is the trivial last step; O-ID is a reformulation of BSD-RANK, not a reduction. confidence ~0.95 (residual: an O-ID variant with weaker hypotheses not yet formulated) |
| H2 | BSD can be *stated* in Lean/Mathlib today | H0: required objects missing | grep Mathlib 56a00585 (v4.35.0) | **FALSIFIED** — present: group law (`Affine/Point.lean:805`), formal L-series (`EllipticCurve/LFunction.lean`, no analytic continuation), descent lemma (`GroupTheory/Descent.lean`), naive height + finite torsion (`NumberTheory/Height/EllipticCurve.lean`), generic Ш (`ContCohomology/Sha.lean`). Partial: `RingTheory/DedekindDomain/SelmerGroup.lean` (K(S,n), target of the descent map). Missing: weak Mordell–Weil, canonical height, Selmer group of E, analytic continuation of L(E,s) (needs modularity). confidence ~0.9 (residual: Prove2Me catalog unchecked — no credentials) |
| H3 | `r = dim Sel_p − dim Ш[p] − dim E(ℚ)[p]` | H0: sign/term error | algebra + Lean `SelmerCount.lean` (`|T/fT| = |ker f|` for finite T) | **CONFIRMED** — group lemma BEWIESEN; formula BEDINGT on BSD-MW + BSD-SEL (both classical, EXTERN, not in Lean) |
| H4 | An invariant computed from local conditions alone separates E(ℚ)/pE(ℚ) from Ш[p] inside Sel_p | H0: impossible, Ш[p] is by definition everywhere-locally-trivial | definition of Sel_p / Ш | ~~FALSIFIED (by definition)~~ (corrected 2026-12-11, refuter: too strong — Sel_p itself already uses global input H¹(G_S,E[p]); a curve-specific predicate may exist). Correct form: **no functional of the Selmer structure alone separates im E(ℚ)/p from Ш[p]** — CONFIRMED, confidence ~0.85. Used as the filter for T001 |

## Open obligations (smallest first) — see graph/ for edges
1. O-ID: an arithmetic determinant/operator with *proved* `ord = ord_{s=1}L(E,s)` (complex L). OFFEN; equivalent in strength to BSD-RANK.
2. BSD-RANK and BSD-SHA for `r_an ≥ 2`: OFFEN (Clay). For `r_an ≤ 1`: EXTERN (Gross–Zagier, Kolyvagin, BCDT).
3. Lean infrastructure: weak Mordell–Weil, canonical height, E-Selmer, L(E,s) continuation — classical but absent; each a multi-month formalisation, the last requires modularity.

## Falsification log (DO-NOT-RE-ATTACK)
- "Schur/order lemma proves BSD rank" — H1′, 2026-12-11.
- "Local-only invariant detects Ш" — H4, 2026-12-11.

## Reproduce
```
# provenance: 2026-12-11, Lean 4.35.0 (/opt/lean/lean-4.35.0-linux), Mathlib 56a00585, RustedDuck eae42d8c
cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/BSD-001/lean/BSD001/OrderLemma.lean
cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/BSD-001/lean/BSD001/SelmerCount.lean
/root/BSD-001/graph/load.sh
# sha256 prefixes: OrderLemma ff368f53e05e34e3, SelmerCount 56258240f5dfae8f (comment-only change 2026-12-11, recompiled)
```

## Recovery results (2026-12-11) — recovery/T001..T003, refuter-checked
- T001 PNP (32 items): TR 6 / NH 7 / FA 19. None reaches BSD-LAN or BSD-RANK; every NH needs Ш[p]=0, a Ш decision procedure or supplied global points. Refuter: confirmed, 0.85 (inventory, not a theorem).
- T002 YM (16 items): APPLIES 5 (finite-dim Gram bounds only) / NEEDS-OPERATOR 9 / FAILS 2. No operator with dim ker = ord_{s=1}L (node OP-HP OFFEN). Refuter: confirmed, 0.92.
- T003 external: all 5 references exist and were read at source. None proves BSD-RANK for r_an ≥ 2 over ℚ. EXT-OAI26 (OpenAI, 2026-10-08, rank ≤ 1 from Selmer corank ≤ 1): unrefereed, no Lean, depends on two unread companion preprints → EXTERN/OFFEN, DO NOT BUILD ON until refuted-checked. Refuter: confirmed, 0.88.
- H1′ (O-ID is a reformulation): refuter confirmed, 0.93; additionally O-ID ⇔ BSD-RANK via M(t) = tG ⊕ 1.
- Graph statuses: copied corpus "BEWIESEN" relabelled CORPUS-BEWIESEN unless rebuilt here (YM Reconstruction/PhysicalOperator). Edges: OAI26 → claims_unverified; Ulmer, QM-G → does_not_transfer; SEL-COUNT→BSD-SHA removed (formula does not need finite Ш).

## Cycle 2 (2026-12-11): route to BSD-MW in Lean — Lake project /root/BSD-001/lean (Mathlib 56a00585)
Build: `cd /root/BSD-001/lean && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake build` (all files; axioms printed per theorem).
| # | Result | File | Status |
|---|---|---|---|
| DESCENT-1 | (x₁−e)(x₂−e)(x(P₁+P₂)−e) = (ℓ(e−x₁)+y₁)² | Descent.lean | BEWIESEN (Lean) |
| DESCENT-2 | x(2P)−e is a square | Descent.lean | BEWIESEN (Lean) |
| DESCENT-3 | δ_e : E(F) → F*/F*² homomorphism, any field, all edge cases (2-torsion, sum = (e,0)) | DescentMap.lean | BEWIESEN (Lean) |
| HALVE | x−eᵢ = sᵢ², y = s₁s₂s₃ ⇒ P = 2Q (explicit Q), char ≠ 2 | Halving.lean | BEWIESEN (Lean) |
| MW-RED | weak MW ⇒ E(K) f.g., every number field K | MordellWeilReduction.lean | BEWIESEN (Lean) |
| KERNEL | δ_{e₁}(P)=δ_{e₂}(P)=1 ⇒ P ∈ 2E(F) (full 2-torsion, char ≠ 2); with `delta_two_nsmul`: ker = 2E | Kernel.lean | BEWIESEN (Lean) |
| IMAGE-Q | x≠e₁ ⇒ [x−e₁] = [±d], d ∣ |(e₁−e₂)(e₁−e₃)| (gcd algebra, no valuations) | ImageQ.lean (`int_sq_class`, `gcd_dvd_G`, `image_class`) | BEWIESEN (Lean) |
| WEAK-MW-2T | 2E(ℚ) has finite index, E: y²=(x−e₁)(x−e₂)(x−e₃), eᵢ ∈ ℤ distinct | MordellWeilQ.lean `weakMW` | BEWIESEN (Lean) |
| **MW-2T** | **Mordell–Weil: E(ℚ) finitely generated for every such curve** | MordellWeilQ.lean `mordellWeil` | **BEWIESEN (Lean)**, clean full rebuild 2026-12-11, 15 theorems, axioms only propext/Classical.choice/Quot.sound |
| **SELMER-FIN** | **K⟮S,n⟯ finite for Dedekind R with finite Cl(R), FG Rˣ, S finite, n>0; corollary for 𝓞_F, F number field (closes the number-field case of the Mathlib TODO 'finiteness for global fields'; function fields not covered)** | SelmerFinite.lean `finite_selmerGroup`, `finite_selmerGroup_numberField` (sha 4e8ebdd9ad3f6b74) | **BEWIESEN (Lean)** 2026-12-11, axioms propext/Choice/Quot.sound; refuter CONFIRMED 0.95 (non-vacuous at ℤ,ℚ,∅,2; number-field instances are Mathlib's own) |
| **MW-NF-2T** | **Mordell–Weil over any number field M for y²=(x−e₁)(x−e₂)(x−e₃), eᵢ∈M distinct** (WEAK-MW-NF via δ-image ⊆ M⟮S,2⟯, S = primes where eᵢ or eᵢ−eⱼ is a non-unit; local parity lemma `sq_val`) | WeakMWNF.lean `weakMW_nf`, `mordellWeil_nf` (sha 8f9efa74728e82a9) | **BEWIESEN (Lean)** 2026-12-11, standard axioms; refuter pending |
| **MW-Q** | **Mordell–Weil over ℚ for every elliptic curve (any Weierstrass model)**: base change to splitting field M of the 2-division cubic (MW-NF-2T), E(ℚ) ↪ E(M) (Mathlib Point.map_injective), subgroup of FG ⇒ FG (ℤ Noetherian); general a₁,a₃ via injective shift hom y′=y−sx−t (built here, not in Mathlib) | MordellWeilGen.lean `mordellWeil_rat` | **BEWIESEN (Lean)** 2026-12-11, standard axioms, full build 9060 jobs; refuter CONFIRMED 0.95 (non-vacuous: y²+y=x³−x, Δ=37, and a model with a₁,a₃≠0; Mathlib tree clean) |
| **CANON-HT** | **Néron–Tate height over number fields**: ĥ=lim h(2ⁿP)/4ⁿ exists, |ĥ−h|≤B, ĥ≥0, ĥ(2P)=4ĥ(P), exact parallelogram law, Fréchet identity (7 parallelogram instances found by exact linear algebra), ℤ-bilinear symmetric pairing ⟨P,Q⟩ with ⟨P,P⟩=ĥ(P), ĥ(nP)=n²ĥ(P), ĥ(P)=0 ⟺ P torsion; `regulator` := det⟨Pᵢ,Pⱼ⟩ defined | CanonicalHeight.lean (sha d34acc8980f70a57) | **BEWIESEN (Lean)** 2026-12-11, standard axioms; refuter CONFIRMED 0.93 (non-vacuous on y²+y=x³−x; negative sorry control detected). NORMALIZATION: canonHeight = [K:ℚ]·ĥ_modern (h = logHeight of x, relative over K) — over ℚ equals the BSD/Cremona ĥ; regulator over K scales by [K:ℚ]^r. Prior art: mathlib4 PR #25986 (open, unmerged), not used |
| **REG-POS** | **Regulator of ℤ-linearly independent points is > 0** (Gram matrix PSD via ĥ≥0 on ℤʳ + homogeneity + rounding + continuity; det≠0 via kernel vector v: points Σ round(K₀k·vᵢ)Pᵢ have bounded ĥ, Northcott + independence ⇒ contradiction; no Minkowski) | RegulatorPos.lean `regulator_pos`, `gram_posSemidef` (sha 6a902b2f6f5ad119) | **BEWIESEN (Lean)** 2026-12-11, standard axioms; refuter pending |
| **BSD-STMT** | Precise Lean statement `BSDRank W` (weak BSD over ℚ): ∀ entire f with f = W.LSeries on Re s>3/2, analyticOrderAt f 1 = finrank ℤ E(ℚ). Plus `card_le_algRank`. Continuation existence = EXTERN (modularity), not formalised → statement is a definition, NOT a theorem | BSDStatement.lean (sha f15a4ffc5ab11d43) | DEFINIERT (Lean, compiles); BSDRank itself OFFEN (Millennium problem) |
| **NONTORS-2** | For y²=x³+a₄x+a₆ over a valued field with v(a₄),v(a₆)≤1, v3=1, 0<v2<1: v(x(Q))>1 ⇒ v(x(2Q))=v(x(Q))/v(2)² > v(x(Q)) ⇒ Q has infinite order (`not_isOfFinAddOrder_of_pole`). Instance: (129/100,383/1000) on y²=x³−2 non-torsion; `regulator_Qm2_pos` ⇒ REG-POS non-vacuous (r=1) | NonTorsion.lean (sha 48a30573e149525f) | BEWIESEN (Lean, build 9064, axioms clean); refuter CONFIRMED 0.95 (point is −2·(3,5); docstring fixed) |
Finding: with Mathlib's height theory (Stoll 2026), **weak Mordell–Weil is the only missing input for BSD-MW in Lean**.
Provenance: all classical (Silverman AEC X.1; Knapp Thm 4.2; Washington Thm 8.14); not found in Mathlib 56a00585 (upstream PR status unsearched).
PNP rebuild (refuter probe 1): QuantumMorpher, T362, T363_* (8 files) rc=0, no sorryAx (Lean 4.35.0) → those nodes may be upgraded to BEWIESEN (Lean rebuilt).
IMAGE-Q proof plan (DONE 2026-12-11; Mathlib K(S,n) finiteness is a TODO, so do ℚ by hand):
x = a/b lowest terms, Aᵢ = a − eᵢb (eᵢ ∈ ℤ), cls(x−eᵢ) = cls(Aᵢ·b); b·A₁A₂A₃ = (y b²)² ∈ ℤ (rational square that is an integer is an integer square);
gcd(b,Aᵢ)=1, gcd(Aᵢ,Aⱼ) | (eᵢ−eⱼ) ⇒ for p ∤ D=∏(eᵢ−eⱼ) at most one factor divisible by p ⇒ v_p(Aᵢb) even (padicValInt additivity);
Nat.sq_mul_squarefree ⇒ squarefree part s | ∏_{p|D} p ⇒ cls(x−eᵢ) ∈ {cls(±s) : s ∣ rad D} (finite). Torsion points: gE(eᵢ) = (eᵢ−eⱼ)(eᵢ−eₖ) | D².
Then WEAK-MW-2T: Φ=(δ₁,δ₂) : E → G², ker Φ = 2E (KERNEL), image finite ⇒ (2•E).FiniteIndex ⇒ MW-RED ⇒ MW-2T.
Old plan: KERNEL (done) → IMAGE-Q (valuation parity: square-free part of x−eᵢ divides ∏(eᵢ−eⱼ)) → WEAK-MW-2T → MW-2T (Mordell–Weil over ℚ, full 2-torsion) → general weak MW (needs number-field descent over ℚ(E[2])).

Hashes (sha256/16, 2026-12-11):
```
869b0d3774e2d844  lean/BSD001/Descent.lean
93649f07f8193261  lean/BSD001/DescentMap.lean
c530d6919583fe77  lean/BSD001/Halving.lean
7ac537140d4a70d7  lean/BSD001/ImageQ.lean
2431dad51126c399  lean/BSD001/Kernel.lean
6350281f9e7184c8  lean/BSD001/MordellWeilQ.lean
d5227699982cbdaf  lean/BSD001/MordellWeilReduction.lean
ff368f53e05e34e3  lean/BSD001/OrderLemma.lean
56258240f5dfae8f  lean/BSD001/SelmerCount.lean
97c5207630eb5e0c  lean/BSD001.lean
d85453d3a11ee99d  lean/lakefile.lean
```
Refuter 2026-12-11 on MW-2T: CONFIRMED 0.93 (axioms propext/Choice/Quot.sound only; W2 coefficients = expanded cubic; Point = Mathlib full group; hypotheses satisfiable (0,1,−1); mordellWeil_of_weak assumes only finite index of 2E). Scope limit: integral model y²=∏(x−eᵢ) only; 'every full-2-torsion curve over ℚ has such a model' NOT formalised. Residual: Mathlib 56a00585 upstream ancestry unchecked.
H2 update 2026-12-11: Mathlib now defines `WeierstrassCurve.LFunction`/`LSeries` (Euler product, Browning 2026, Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean) — formal Dirichlet series only; no convergence/continuation/order at s=1. Still missing for a statement of BSD-RANK: analytic continuation to s=1.
Prior art SELMER-FIN (gh api search 2026-12-11): mathlib4 PR #47080 (open) 'finite generation of S-units' — related, not K(S,n) finiteness. No PR found for K(S,n) finiteness.
Resume next: (1) SELMER-FIN DONE (SelmerFinite.lean). Route changed 2026-12-11 (no Galois descent needed): MW-NF-2T DONE. MW-Q DONE 2026-12-11 (BSD-MW BEWIESEN). Was: MW-Q-GEN — E/ℚ with a₁=a₃=0: base change to M = SplittingField(x³+a₂x²+a₄x+a₆), Point.map injective (Mathlib), E(ℚ) ↪ E(M) FG ⇒ E(ℚ) FG (subgroup of FG abelian group). Then a₁,a₃ ≠ 0 via variable change y ↦ y+(a₁x+a₃)/2.; (2) generalise weak MW beyond full 2-torsion: descent over the cubic field ℚ[x]/(f) (needs Selmer/K(S,2) finiteness for number fields = Mathlib TODO: S-unit theorem + finite class group) — or 2-isogeny descent for curves with one rational 2-torsion point (stays over ℚ); (3) canonical height (limit of naive heights, uses approx_parallelogram_law) → regulator R_E in Lean; (4) then the analytic side (L(E,s) continuation) remains the long pole.

## Next probes
1. Rebuild uncompiled PNP Lean (QuantumMorpher, T362, T363_*) with the Reproduce command; relabel nodes from results.
2. Read OpenAI companion preprints [23]/[24]; refute OAI26 Thm 2.1 at q=2,3 and Eisenstein primes.
3. Finish Sano Cor 3.11 hypotheses.
4. Unify BSD-LAN id/status across recovery CSVs (T001 uses it for "analytic rank").

## Blockers
- Prove2Me: workspace/elan install was refused by the permission check (2026-12-11); API needs owner's account key. Prove2Me pins Lean v4.33.1 / Mathlib 0df444a — local proofs here use v4.35.0 and must be re-checked there before upload.


### Hashes 2026-12-11 (late)
```
25a5ef789c6a81f0  lean/BSD001/MordellWeilGen.lean
8f9efa74728e82a9  lean/BSD001/WeakMWNF.lean
4e8ebdd9ad3f6b74  lean/BSD001/SelmerFinite.lean
384f3a337ae91c13  lean/BSD001.lean
```
Resume next (BSD-MW closed): remaining BSD obligations are all on the analytic/Sha side — (a) analytic continuation of L(E,s) to s=1 (needs modularity; not in Mathlib) so BSD-RANK cannot even be stated with ord_{s=1}; (b) canonical height + regulator (next formal target: Néron–Tate ĥ = lim h(2ⁿP)/4ⁿ via approx_parallelogram_law, positive-definiteness); (c) Ш finiteness — open problem in general (known only for analytic rank ≤ 1, Kolyvagin/Gross–Zagier).

Resume next (after CANON-HT): REG-POS — ĥ is positive definite on E(K)⊗ℝ (Silverman Prop. B? / lattice lemma: quadratic form on a f.g. group with finitely many points of bounded value and zero only on torsion ⇒ positive definite on the real span) ⇒ regulator of a ℤ-basis of E/tors is > 0. Then the BSD *algebraic* side (rank, Reg, Tors, Tamagawa c_p, Ω) is fully definable; L(E,s) continuation + Ш remain the open poles.

H2 update 2026-12-11: H2 ('BSD not statable in Mathlib') FALSIFIED in its weak form — BSD-RANK is now statable in Lean (BSDStatement.lean) modulo quantifying over continuations; MW, ĥ, Reg>0 all BEWIESEN here. Still not statable: strong BSD (needs Ш, Tamagawa c_p, real period Ω — absent from Mathlib).

REG-POS refuter 2026-12-11: CONFIRMED 0.95 (axioms clean; LinearIndependent ℤ excludes torsion; r=0 non-vacuous in Lean; r=1 non-vacuity argued via (3,5) on y²=x³−2, not built in Lean — open probe). BSD-STMT: full build 9063 jobs OK; card_le_algRank axioms [propext, Classical.choice, Quot.sound].

NONTORS-2 2026-12-11: closes the REG-POS residual 'r=1 non-vacuity not built in Lean'. Prior-art: elementary 2-adic doubling argument (cf. Silverman AEC VII formal-group filtration; Nagell–Lutz not in Mathlib) — known math, new formalization here.

## RANK-2 campaign (directive 2026-12-11) — literature baseline
Sources: lit/rank2_castella.md, lit/rank2_kolyvagin_plectic.md (ZITAT/EXTERN labels inside).
State of the art (ZITAT): no paper proves L''(E,1)≠0 ⇒ rank 2. Best known: Selmer-dimension-2 criteria
(Castella Thm B: κ_p≠0 ⇒ dim Sel(Q,V_pE)=2, CM; Fornea–Gehrmann: Q_K≠0 ⇒ Selmer corank 2) and
Ш[p^∞]-finiteness equivalences (Kim Thm 1.1), all conditional on a nonvanishing that is not linked to L''(E,1).
Gap set (OFFEN): G1 complex L''(E,1)≠0 ⇒ some rank-2 class/invariant ≠0 (no rank-2 Gross–Zagier formula);
G2/G3 p-adic height non-degeneracy; G4 Ш[p^∞] finite in rank ≥2 (unknown for every curve); G5 points (not classes).
DO-NOT-RE-ATTACK: "derive rank 2 from Castella Thm B/C or Kim Thm 1.1 alone" — each needs an unproven nonvanishing.

### EXP-R2-1 (pre-registered 2026-12-11): p-adic regulator nonvanishing (gap G2/G3) on rank-2 curves
Hypothesis H-R2-G3: for E=389a1 (rank 2, generators (−1,1),(0,0)) and CM E_D: y²=x³−Dx of analytic rank 2, the cyclotomic p-adic regulator det(⟨Pi,Pj⟩_p) ≠ 0 for every good ordinary p<100. H0: some p gives det ≡ 0 to working precision.
Prediction: nonzero for all (prior 0.97; Schneider-type conjecture). n = all good ordinary p<100 per curve (exhaustive, no sampling).
Outcome→action: all ≠0 → evidence only (not proof) for G3 hypotheses of Castella Thm C on these curves, move to G1; some =0 → anomaly, recompute at higher precision, record as counterexample candidate to Castella Thm C hypothesis.
Baseline (PARI 2.13.3): 389a1 L''(E,1)/2 = 1.518633000576…, Reg_∞ = 0.152460177943…, L*/(Ω·Reg) pipeline ok.
Result EXP-R2-1 (2026-12-11, PARI 2.13.3, ellpadicregulator precision p^12, scripts scratchpad r2p.gp/r2c.gp):
- 389a1 gens (−1,1),(0,0): 24/24 good ordinary p∈[3,97] nonzero; v_p(Reg_p)=2 except p=3 (v=0).
- E: y²=x³+398x (CM, an. rank 2, L''/2=37.8069, Reg_∞=22.7696), gens (18,114),(50/289,40770/4913): 11/11 p≡1(4) in [5,97] nonzero; v=2 except p=5 (v=0).
Verdict H-R2-G3: CONFIRMED as empirical evidence only (35/35, LR small since prior already high; conf. that Reg_p≠0 for these (E,p) ≈0.99 numerically, says nothing for all p or all E). Not a proof of G3.
Anomaly A1 (dispositioned): v=0 exactly at anomalous primes (a_3(389a1)=−2≡1, a_5(E_-398)=−4≡1); v=2 elsewhere. Explained candidate: PARI normalisation divides by p (per point pairing) while the Euler factor (1−1/α)² is a unit except at anomalous p — consistent with Mazur–Tate–Teitelbaum normalisation (EXTERN, not re-derived). No bearing on nonvanishing.
Conclusion: G3 is not the bottleneck numerically; the binding gaps remain G1 (complex L''≠0 ⇒ nonzero rank-2 class) and G4 (Ш[p^∞] finite in rank ≥2) — both open in the literature, no approach found here yet.

### SCOPE CORRECTION 2026-12-11 (owner)
~~G4 "Ш[p^∞] finite in rank ≥2 — not known for any curve of analytic rank ≥2"~~ — WRONG as stated. Stein–Wuthrich (Math. Comp. 82, 2013, Thms 1.1/12.3; EXTERN via Prove2Me mission page, primary not yet read): Ш(389a1)[p]=0 for p=2 and all good ordinary p<48,859 except 16,231; Ш[p]=0 for 1,534,422 pairs (E,p), rank ≥2, p<1000. Open: finiteness of the WHOLE Ш (all p) for any rank-2 curve. EXP-R2-1 (p<100) is redundant with this — DO-NOT-RE-ATTACK numerics of this kind.

## KMT campaign (Prove2Me mission "A rank-2 elliptic curve over Q with finite Ш", curve 389a1) — recovered 2026-12-11
Source: mission page (fetched, paraphrased; EXTERN). Goal (Lean, sorry): 2 ≤ finrank ℤ E.Point ∧ Finite Ш. Reduction (verified on platform): rank≥2 ∧ ∀p Ш[p^∞] finite ∧ Ш[p]=0 for almost all p.
Open leaves: curve389a1_sha_primary_finite, curve389a1_sha_no_p_torsion_of_kuriharaNumber_ne_zero, curve389a1_tameDiscriminant_ne_zero, curve389a1_kurihara_mazurTate.
Chain: K-MT′ (δ_{ℓ1ℓ2}=M(ℓ1,ℓ2) in F_p, almost all p) + CHEB′ (∃ pair with M≠0, p≥5, referee-checked) ⇒ some δ≠0 ⇒ (Kim AJM 2026 Thm 1.8) Sel(Q,E[p^∞])≅(Q_p/Z_p)² ⇒ with rank 2, Ш[p]=0.
δ_{ℓ1ℓ2}=Σ_a [a/ℓ1ℓ2]^+ λ_{ℓ1}(a)λ_{ℓ2}(a); M = tame (Tate–Lichtenbaum) discriminant of P1=(0,0),P2=(−1,1). Numerics: 178 pairs, p≤37 (EXTERN). C_∞ = L''/(2Ω^+Reg) ≈ 1 numerically — NOT to be assumed.

### H-KMT-1 (2026-12-11): tame discriminant is c·D² — BEWIESEN (hand proof, elementary; Lean port pending, needs Tate–Lichtenbaum pairing not in Mathlib)
Setting: ℓ Kolyvagin prime for p (ℓ≡1 mod p, A=E(F_ℓ), A[p]≅Z/p), N=#A. Claim: h_ℓ(P,Q)=c_ℓ·π_ℓ(P)π_ℓ(Q) with c_ℓ∈F_p^× and π_ℓ: E(Q)→A/pA≅F_p (reduction, after fixing a generator). Hence
  M(ℓ1,ℓ2) = c_{ℓ1}c_{ℓ2}·D(ℓ1,ℓ2)²,  D = π_{ℓ1}(P1)π_{ℓ2}(P2) − π_{ℓ1}(P2)π_{ℓ2}(P1).
Proof: A[p] cyclic ⇒ A_p cyclic ⇒ |A/pA| = p. Map μ: A→A, a↦(N/p)a kills pA (since N·a=0) and has image of order p (A_p cyclic of order p^k, N/p = p^{k−1}m, m prime to p), i.e. image = A[p]; so μ induces an iso A/pA ≅ A[p]. Thus h_ℓ(P,Q)=λ(τ(μ̄(P̄),Q̄)) = B(π(P),π(Q)) for a bilinear form B on the 1-dim F_p-space A/pA; B ≠ 0 by nondegeneracy of τ (finite field Tate pairing, μ_p⊂F_ℓ) and λ an iso F_ℓ^×/p ≅ F_p. B(x,y)=c·xy. Then with h_i = c_i u_i u_iᵀ (u_i = (π_i(P1),π_i(P2))):
  M = c1c2[u1₁²u2₂² + u1₂²u2₁² − 2u1₁u1₂u2₁u2₂] = c1c2(u1₁u2₂ − u1₂u2₁)². ∎
Consequences: (i) M≠0 ⇔ D≠0 ⇔ (π_{ℓ1},π_{ℓ2}): E(Q)/p → F_p² injective ⇔ reduction at ℓ1,ℓ2 detects all of E(Q)/p (so `tameDiscriminant_ne_zero` = a Chebotarev statement on the 2-dim Kummer image — consistent with CHEB′). (ii) K-MT′ ⇔ δ_{ℓ1ℓ2} = c_{ℓ1}c_{ℓ2}D(ℓ1,ℓ2)²: the analytic Kurihara number must be a product of local constants times the SQUARE of the 2×2 reduction determinant. (iii) Shape test (normalisation-free): for fixed generators, F(ℓ1,ℓ2)=δ/D² must be a rank-one symmetric matrix c_{ℓ1}c_{ℓ2} over F_p — a falsifier of K-MT′ that does not need C_∞.
Provenance: tame regulator as determinant = Mazur–Tate 1987 (EXTERN); rank-one factorisation via cyclic Kolyvagin p-part: no prior source found yet (search log: alphaXiv query 2026-12-11 "Mazur-Tate refined … tame regulator"), likely folklore.
Lit KMT-1 (lit/kmt_mazur_tate.md, 2026-12-11): K-MT′ for 389a1 is NOT covered. BKS 2103.11535 Thm 1.1 assumes BSD (circular) and excludes Kolyvagin primes (p∤#E(F_ℓ)); Thm 4.1 assumes algebraic GPR. Bullach–Honnor 2511.07203 Thm 1.4 (no BSD): θ_m ∈ I^{r_p+sp(m)+2c}, r_p = Selmer corank, under Hyp 1.2 (p>3, image ⊇ SL2(Z_p) …, holds for almost all p); leading term for r>0 NOT proved (their Rem 1.8b). Useful corollary (OFFEN, to verify): δ_{ℓ1ℓ2}≢0 ⇒ θ ∉ I³ ⇒ r_p ≤ 2 ⇒ corank Ш[p^∞]=0 — same direction as Kim Thm 1.8, so the obligation is exactly NONVANISHING of some δ_{ℓ1ℓ2} mod p, not the full identity.
DO-NOT-RE-ATTACK: deriving K-MT′ from BKS (circular via BSD) or from BH Thm 1.4 (order-of-vanishing only).
Lit KMT-2 (lit/kmt_kurihara_kim.md, 2026-12-11): Kim Thm 1.8 (ZITAT; p≥5, ρ̄ surj., Manin prime to p, ord(δ̃)<∞): cork Sel(Q,E[p^∞]) = ord(δ̃) = min ν(n) with δ̃_n≠0 in Z_p/I_n. Castella–Sano 2601.14504 Thm B/Cor A (ZITAT): ord(δ̃)<∞ (Kurihara's conj.) holds via IMC for good ordinary p and supersingular p with N squarefree — so for 389a1 and all p≥5 with ρ̄ surjective, cork Sel = ord(δ̃) is a known finite number.
Derived (BEDINGT on Kim 1.8 + CS Thm B; agent derivation, re-checked by me):
  Ш(389a1)[p^∞] FINITE ⇔ ∃ n=ℓ1ℓ2 with δ̃_n ≠ 0 in Z_p/I_n;   Ш[p^∞]=0 ⇔ ∃ ℓ1ℓ2 with δ ≢ 0 mod p   (p≥5, ρ̄ surj.).
### H-KMT-2 (2026-12-11): K-MT′ is NOT a reduction of difficulty — verdict CONFIRMED (derivation), conf. 0.75
K-MT′ + CHEB′ ⇒ Ш[p]=0 (mission chain). Conversely the nonvanishing content of K-MT′ (δ≢0 for some pair) is EQUIVALENT to Ш[p]=0 (above). Heuristic structure (Mazur–Rubin: KS(E[p]) free of rank 1 for core rank 1): δ_{ℓ1ℓ2} = K_p·(universal tame expression c1c2D², H-KMT-1) with a single scalar K_p, and K_p≢0 ⇔ Ш[p]=0. So proving K-MT′ for almost all p ≡ proving Ш[p]=0 for almost all p PLUS a normalisation (K_p=1). Residual (0.25): the proportionality δ = K_p·c1c2D² is heuristic (needs explicit Kurihara-number ↔ Kolyvagin-class reciprocity at ν=2; not yet derived in writing).
Consequence for strategy: any attack must supply NEW input that forces dim Sel(Q,E[p]) = 2 for almost all p — Kurihara/Kolyvagin/Mazur–Tate machinery only re-expresses it. Per-prime certificates (finite modular-symbol computations, Stein–Wuthrich) cover individual p but cannot give "almost all p".
DO-NOT-RE-ATTACK: "prove Ш[p]=0 for almost all p by Kurihara/Kolyvagin-system formalism alone" without an independent uniform input.
Open uniform inputs (candidates, OFFEN): (U1) uniform-in-p nonvanishing of a rank-2 analytic invariant (e.g. Fornea–Gehrmann Q_K, Castella κ_p) together with a Gross–Zagier-type formula; (U2) a bound on #Ш[p] via a fixed global object (no rank-2 analogue of Kolyvagin's index bound known).

### H-KMT-3 (2026-12-11): rank-2 reciprocity δ_{ℓ1ℓ2} = K_p·a_{ℓ1}a_{ℓ2}·D² — DERIVED (BEDINGT), refuter pending (mission M-BSD-R3)
Retraction: ~~"stub vanishing gives δ_ℓ≡0 mod p in rank 1" (tension in req-bsd-r1)~~ — my ρ-count was wrong. Correct rule (Poitou–Tate): if ρ(n)=dim H^1_{F(n)*}(E[p])=0 and loc^f_ℓ(H^1_{F(n)})≠0 then (F(n)*)_ℓ=0, hence ρ(nℓ)=0. (Pair x∈(F(n)*)_ℓ with y∈H^1_{F(n)}: only v=ℓ contributes, ⟨x^s,y^f⟩_ℓ=0, perfect pairing H^1_s×H^1_f ⇒ x^s=0 ⇒ x∈F(n)*=0.)
Assumptions: (A1) Kato's Kolyvagin system κ for F_can (relaxed at p), core rank 1, mod p, stub property κ_n∈m^{ρ(n)}H^1_{F(n)} [Mazur–Rubin]; (A2) Kurihara: δ_n = e_p^{-1}·loc^s_p(κ_n) (singular projection at p); (A3) Kolyvagin finite–singular relation loc^s_ℓ κ_{nℓ} = φ_ℓ(loc^f_ℓ κ_n); (A4) Sel(Q,E[p]) = E(Q)/p = ⟨P1,P2⟩ (i.e. Ш[p]=0) and L_p ≠ 0 on it (S := ker L_p a line).
Derivation: ρ(1)=1 ⇒ κ_1≡0. For π_{ℓ1}(S)≠0: ρ(ℓ1)=0, H^1_{F(ℓ1)} = F_p·R1, R1=ker π_{ℓ1} ⇒ κ_{ℓ1}=s_{ℓ1}R1, δ_{ℓ1}=0. For D(ℓ1,ℓ2)≠0: ρ(ℓ1ℓ2)=0. Global reciprocity Σ_v⟨κ_{ℓ1ℓ2},y⟩_v=0, y∈Sel:
  δ e_p L_p(y) + D·(a1 s2 π1(y) − a2 s1 π2(y)) = 0  (a_i = e_{ℓi}φ_{ℓi}; π1(R2)=D, π2(R1)=−D).
 y=S ⇒ a1 s2 π1(S) = a2 s1 π2(S) for every admissible pair ⇒ s_ℓ = t·a_ℓ·π_ℓ(S) with ONE global scalar t. Substituting and using det[y,S] = −L_p(y):
  **δ_{ℓ1ℓ2} = (t/e_p)·a_{ℓ1}a_{ℓ2}·D(ℓ1,ℓ2)²**  — exactly the K-MT′ shape (H-KMT-1) with K_p = t/e_p.
Interpretation: K_p is the mod-p scale of Kato's Kolyvagin system = the "common global invariant" asked for; t≢0 ⇔ κ primitive mod p ⇔ (Castella–Sano Cor A, p∤Tam=1) IMC — KNOWN for 389a1, p≥5 surj. Hence [BEDINGT A1–A3]: Ш[p]=0 ⇒ δ_{ℓ1ℓ2}≢0 for every pair with D≠0. If instead Ш[p]≠0 (dim Sel_p≥4), all ν=2 Kurihara numbers vanish mod p.
Verdict for the C_E objective: the reciprocity CANNOT produce Ш[p]=0 — (A4) is an input. It confirms H-KMT-2 (equivalence, no new uniform input). K-MT′'s remaining content = local constants a_ℓ ≟ c_ℓ (Tate-pairing normalisation) and K_p ≟ 1 (a p-adic BSD-type normalisation of Kato's element) — neither needed for finiteness.
Next direction (logged as missions): (R4) uniform annihilator via a RANK-2 Euler system / derivative of Kato's element (Burns–Sano higher-rank ES, GPR) — does any construction give one global object whose p-adic valuation bounds #Ш[p^∞] for all p at once? (R5) per-p finiteness for ALL p via IMC + Schneider: Ш[p^∞] finite ⇔ ord_T char = 2 ⇔ (given height nondegenerate) ord L_p = 2 — needs a uniform-in-p nonvanishing of L_p''.
Formalpedia recovery 2026-12-11 (public export github.com/prove2me/formalpedia, env 0df444a, Apache-2.0; files copied to BSD-001/prove2me/): Rank2Sha — Proved: curve389a1_rank_ge_two, tateShafarevich_isTorsion, finite_of_isTorsion_of_primary. Open: curve389a1_finite_sha, _sha_primary_finite, _sha_no_p_torsion_almost_all, _sha_no_p_torsion_of_kuriharaNumber_ne_zero, _kuriharaNumber_ne_zero, _tameDiscriminant_ne_zero, _kurihara_mazurTate, **_kuriharaNumber_eq_const_mul_tameDiscriminant** (∀p≥5, p≠389, #E(F_p)≢0,1 mod p: ∃C∈F_p, δ_{ℓ1ℓ2}=C·M(ℓ1,ℓ2) for all Kolyvagin pairs). IsKolyvaginPrime p l := l≠389 ∧ l≡1 (p) ∧ #E(F_l)[p]=p (no separate a_l condition; equivalent here).
H-KMT-3 → eq_const_mul: informal proof plan (BEDINGT on CITED theorems: Kato KS, Mazur–Rubin stub structure, Kurihara δ=loc^s_p κ, Cassels parity):
 case Ш[p]≠0: dim Sel_p ≥ 4 ⇒ ρ(ℓ1ℓ2) ≥ 1 ⇒ all δ ≡ 0 ⇒ C=0. ✓
 case Ш[p]=0, L_p≢0 on E(Q)/p: δ = (t/e_p)a1a2D², M = c1c2D² (H-KMT-1) ⇒ C = (t/e_p)·u if a_ℓ = u·c_ℓ (LOCAL COMPARISON, open sub-lemma: finite–singular map ∘ local Tate pairing vs Tate–Lichtenbaum pairing at Kolyvagin primes). Sub-case D=0 or π_ℓ(S)=0 checked: formula persists.
 case Ш[p]=0, L_p≡0 on E(Q)/p (both points in pE(Q_p)): rel Selmer is 3-dim, κ_{ℓ1}=κ_{ℓ2}=0, κ_{ℓ1ℓ2} ∝ cross-product vector whose new coordinate is D — shape possibly LINEAR in D ⇒ potential COUNTEREXAMPLE to eq_const_mul at such p (none excluded by its hypotheses). Falsifier probe: search p (ordinary, non-anomalous) with N_p·P_i ∈ E_2(Q_p) for i=1,2 (heuristic density ~1/p², expected 0–1 such p overall).
FruitStack mission queue (2026-12-11, requests in BSD-001/missions/req-bsd-*.json, submitted serially via /root/contracts/longrun-2026-11-15/accept.sh; outputs bsd-*.out):
 R1 reciprocity derivation · R2 refute H-KMT-1/CHEB′/H-KMT-2 · R3 refute H-KMT-3 + local comparison + degenerate L_p≡0 case · R4 prove tameDiscriminant_ne_zero (Chebotarev in Q(E[p],p⁻¹E(Q))) · R5 prove sha_no_p_torsion_of_kuriharaNumber_ne_zero from Kim 1.8 (explicit S₁, normalisations) · R6 local comparison a_ℓ=u·c_ℓ · R7 Ш[p^∞] finite per p via IMC+Schneider (ordinary/supersingular/bad) · R8 global scalar K_p as reduction of one rational number (rank-2 Gross–Zagier) · R9 modular-symbol/twisted-L-value route to δ≢0.

## R10 — Alpöge transfer (2026-12-11)

Material: `/root/fruits/research/RH-2026-ALPOEGE/` (remark.txt; audit 2026-11-20; mirror of the Lean archive, head 712a6aef, unbuilt here, no licence: REFERENCE_ONLY).
Scope (verified by reading Statements.lean/Main.lean per audit §2/§9): the claim is GRH for Dirichlet L-functions only. It says nothing about L(E,s); GRH does not imply BSD. Transfer = mechanisms + Lean infrastructure only.

| # | Hypothesis | Status |
|---|---|---|
| H-R10-A1 | δ_{ℓ1ℓ2} mod p is the image under λ_{ℓ1}⊗λ_{ℓ2} of ONE p-independent element A(ℓ1,ℓ2) ∈ G_{ℓ1}⊗G_{ℓ2} (G_ℓ=(Z/ℓ)^×), the projection of the Mazur–Tate element θ_{ℓ1ℓ2} to (Z[G1]/I1²)⊗(Z[G2]/I2²) ⊇ G1⊗G2; no hypothesis θ∈I1I2 needed. | BEWIESEN (hand proof below) |
| H-R10-A2 | K_p ≡ K_E (mod p) for all admissible p ⇐ integral identity A(ℓ1,ℓ2) = K_E·M^int(ℓ1,ℓ2) in G1⊗G2⊗Z[1/S] (= Mazur–Tate refined conjecture, tame level ℓ1ℓ2, r=2). | BEDINGT; the identity is OFFEN (MT 1987 Conj.; not covered by Ota/Kim/BKS, see H-KMT-2) |
| H-R10-N1 | C_p := δ/M mod p (Formalpedia constant) is the reduction of one fixed rational r for p ≥ 101. | OFFEN → EXP-R10-1 |
| H-R10-L1 | Mirror contains Lean (v4.33.1) proofs claimed for LocalTateDualityK, LocalEulerCharK, LocalFinitenessK, Chebotarev Frobenius existence — exactly the formal inputs missing for Kolyvagin-prime existence/Tate pairing in Formalpedia's Rank2Sha. | EXTERN (statements read; proofs not built: 163 GB RAM needed) |

Proof of H-R10-A1: φ(σ_{(x,y)}) := λ1(x)λ2(y) is additive in each variable, so φ vanishes on I1²Z[G] and I2²Z[G], and on the Z, G1, G2 summands of (Z⊕G1)⊗(Z⊕G2) = Z[G1]/I1² ⊗ Z[G2]/I2² (φ((g−1)) = λ1(g)λ2(1)=0, etc.), while φ((g−1)(h−1)) = λ1(g)λ2(h). Hence δ = (λ1⊗λ2)(A). A lives in G1⊗G2 ≅ Z/gcd(ℓ1−1,ℓ2−1), so δ for every p | gcd(ℓ1−1,ℓ2−1) is a reduction of the same integer class. ∎
Mechanism mapping (Alpöge → BSD-001): "integral structure glued across characters (gcd)" ↔ A1; "seesaw period independent of characters" ↔ mission R10b; "function field → number field" ↔ R10c (Tate–Milne one-ℓ-to-all); divisibility of derivatives of CM periods: gives LOWER bounds on valuations (vanishing), wrong direction for δ ≠ 0 — research, not pursued; Vandiver weakening / Bost slope: no identified BSD analogue (ungesucht beyond this reading).

EXP-R10-1 pre-registration (2026-12-11, before running): for primes 101 ≤ p ≤ ~200 with N_p mod p ∉ {0,1}, take the first Kolyvagin pair with M ≠ 0, compute C_p = δ/M (Formalpedia definitions; PARI msfromell symbols, elltatepairing; global normalisations change C_p by one fixed rational only). n = all such p until 8 done (runtime cap).
| Outcome | Meaning | Next |
|---|---|---|
| A: one rational r of small height (bestappr over ∏p stable as primes are added) | strong evidence K_E exists (chance ≈ 0); r is the candidate K_E | mission: prove A = r·M^int integrally (H-R10-A2) |
| B: reconstruction unstable | K_p is not a fixed rational's reduction (p-dependent unit, e.g. Euler/log factor) | falsifies the owner's K_E route in this normalisation; alt. hypotheses |
Prior: A 0.75 (MT refined conjecture predicts A).
EXP-R10-1 WITHDRAWN (2026-12-11, before any result): (i) infeasible for p ≥ 101 — a Kolyvagin prime needs ℓ≡1 (p) and a_ℓ≡2 (p), density ~1/p², so ℓ ~ p²·log, n=ℓ1ℓ2 > 10^9 modular-symbol terms (probe: none found for p=101 with ℓ ≤ 60p); (ii) redundant — the mission page already reports C_p ≈ C_∞ = L''/(2Ω⁺Reg) ≈ 1 for p ≤ 37 (EXTERN, line 149), i.e. outcome A with K_E = 1 is already observed externally. Script kept: scratchpad cp.gp.
Consequence: the R8/R10 obligation is exactly H-R10-A2 with K_E = 1: A(ℓ1,ℓ2) = M^int(ℓ1,ℓ2) in G1⊗G2⊗Z[1/S] for all Kolyvagin pairs. With A1 this is a p-FREE statement (one integer class per pair), i.e. the tame-level rank-2 Mazur–Tate refined conjecture. OFFEN.
Ruled out (DO-NOT-RE-ATTACK): finitely many pairs cannot give Ш[p]=0 for almost all p (each pair is Kolyvagin only for primes p | gcd(ℓ1−1,ℓ2−1)); GRH ⇒ BSD (no implication; GRH only sharpens effective Chebotarev bounds for the least Kolyvagin prime).
Refuter H-R10-A1 (2026-12-11): CONFIRMED 0.90 with corrections: A ∈ (G1⊗G2)⊗Z[1/2] ≅ Z/g_odd (g=gcd(ℓ1−1,ℓ2−1)); δ_p = u_p·(A mod p), u_p ∈ F_p^× from the choice of λ_i — only "δ_p = 0 ⇔ p | A" is choice-free. Not new: restates Mazur–Tate's reading of θ mod I² (bilinear part). Status: BEWIESEN, not novel.

## R11 / R12 (owner 2026-12-11)

S-R11 (own derivation, BEDINGT on Kim Thm 1.8/1.10 hypotheses: p ≥ 5, surjective ρ̄, Kato Kolyvagin system; primary statements to be checked in mission R11):
(a) δ_{ℓ1ℓ2} ≠ 0 ⇒ dim Sel_p ≤ 2 ⇒ Sel_p = E(Q)/p ⇒ Ш[p] = 0. (b) Ш[p] ≠ 0 ⇒ dim Sel_p ≥ 3 ⇒ δ_n = 0 for all ν(n) = 2, while pairs with D ≠ 0 exist (Chebotarev). (c) Ш[p] = 0 ⇒ δ = u·a1a2·D² (H-KMT-3).
Consequence: "D ≠ 0 ⇒ δ ≠ 0" for one pair is EQUIVALENT to Ш[p] = 0, not weaker. The difference between injectivity on E(Q)/p and on Sel_p is exactly Ш[p]; any invariant controlling it uniformly in p controls Ш[p] for almost all p. R11 is a reformulation; it stays as a check of the cited hypotheses.
S-R12 (own, BEWIESEN linear algebra + BEDINGT): a perfect complex C over Z[1/S] with compatible comparisons H^1(C⊗^L F_p) ≅ Sel_p for almost all p has dim Sel_p = rank H^1(C) for p ∤ d_E (torsion of H^*(C) finite) ⇒ Ш[p] = 0 for almost all p; conversely Ш finite gives such C (E(Q) ⊕ Ш). So existence of C alone is equivalent to "Ш[p] = 0 a.a. p": circular unless C and its comparison maps come from a p-independent MOTIVIC source. Known instances: rank 0 Kato (d_E ≈ L(E,1)/Ω⁺, trivialisation by Beilinson–Kato elements), rank 1 Kolyvagin (d_E ≈ Heegner index). Rank 2: OFFEN — needs a rank-2 integral motivic element (candidates: Mazur–Tate tensors A(ℓ1ℓ2); second Kolyvagin derivative of Beilinson–Kato elements at level 389ℓ1ℓ2). Determinant line vs trivialisation (owner's example [Z_p --p^n--> Z_p]) correct and recorded.
Missions: q2-bsd-r11.json, q2-bsd-r12.json queued 2026-12-11.

## R13 — Néron model / integral presentation (owner 2026-12-11)

Primary sources read (alphaXiv, 2026-12-11):
- Česnavičius arXiv 1301.4724v4, Thm 1.1(a)(ii) = Prop 5.4(c) (ZITAT): Sel_φ A = H^1_fppf(O_K, 𝒜[φ]) if A semiabelian at v | deg φ, deg φ prime to ∏ c_{A,v}c_{B,v}, and (2 ∤ deg φ or A(K_v) connected for real v). For 389a1: semistable, c_389 = 1, Δ = 389 > 0 so E(R) has 2 components ⇒ holds for all ODD p and all m: Sel_{p^m}(E) = H^1_fppf(Spec Z, 𝓔[p^m]). Exceptional set {2}.
- Prop 4.5 (ZITAT): X(𝒜) ⊂ H^1_ét(S,𝒜) of index ≤ ∏ c_s (= 1 here); Ш(A) ⊂ X(𝒜) of index ≤ ∏_real #π0 ≤ 2; Ш finite ⇔ H^1_ét(S,𝒜) finite. Hence for 389a1: H^1_ét(Spec Z,𝓔)[p^∞] = Ш[p^∞] for odd p.
- Geisser–Suzuki arXiv 1812.03619 (function fields, ZITAT): Prop 6.4 H^1_W(S,𝒜) f.g. ⇔ all H^*_W f.g. ⇔ Ш finite; Prop 9.1/Cor 9.3: if Ш finite, RΓ_W(S,𝒜)⊗Z_l ≅ ℓ-adic/fppf cohomology for EVERY ℓ (incl. ℓ = p, semistable). This IS the "single finite integral structure realising all coefficient primes"; its existence is proved equivalent to Ш finite. Mechanism of the equivalence: φ−1 invertible on V(H^1_ét(S̄,𝒜)_div) (Frobenius over F_q).

S-R13 (BEWIESEN, elementary): H^1_ét(Spec Z,𝓔) is torsion (⊂ H^1(Q,E) by Prop 4.5(b)); a finitely generated torsion abelian group is finite. So ANY finite integral presentation of H^1 with full torsion control ⇔ Ш finite (Prop 4.5(d)). The meta-question is equivalent to the target, not a reduction. The Néron model gives p-independence of the OBJECT; the content lies entirely in proving finiteness (over F_q: Frobenius/Tate conjecture side; over Q: no Frobenius).
External landscape (EXTERN, unrefereed OpenAI Math Release preprints, Oct–Dec 2026, read: 2612.birch-swinnerton-dyer-low-selmer-corank Thm 1.1, Thm 2.1): full BSD for every E/Q with s_q(E) ∈ {0,1} at SOME prime q; "Selmer converse at every prime" for coranks 0,1. 389a1 has corank 2: NOT covered. Their one-prime-to-all-primes mechanism over Q: corank ≤1 at q ⇒ analytic rank ≤1 ⇒ Gross–Zagier–Kolyvagin (p-independent Heegner point) ⇒ Ш finite; integral work on finite free models over Z_p[[t,u_1..u_m]] with tame variables u_i at moving auxiliary primes.
H-R13-1 (OFFEN, main target): the p-independent bridge for 389a1 must be the analytic rank (=2, EXTERN) as in the corank ≤1 chain: a theorem "a(E)=2 + rank 2 ⇒ Ш finite" (rank-2 GZK). Candidate tools: OpenAI tame-variable determinant method applied with TWO tame variables (second tame derivative = Kurihara numbers, H-R10-A1), Kato's Euler system. Mission R13.
Not done: asking Gemini/DeepSeek the meta-question — answered by S-R13 (proof above), redundant.

## R13b — exponent bound N_E (owner 2026-12-11)
Owner reformulation: find N_E ≥ 1 with N_E·Ш = 0, without assuming finiteness; then Ш = Ш[N_E] is the image of the finite Sel_{N_E} ⇒ |Ш| < ∞. BEWIESEN (Kummer sequence); converse trivial (exponent of finite Ш), so equivalent to the target, as owner states.
Clarification of S-R13 (scope correction, not retraction): the claim used is "finitely generated TORSION abelian group ⇒ finite" (true); not "finitely presented Z-module ⇒ finite" (false). Néron models are smooth by definition (also at bad fibres).
Decomposition for 389a1 (own, BEDINGT on cited results):
(A) Ш[p^∞] finite for each fixed p: provable prime by prime (good ordinary p: Kato divisibility + ord_T L_p = 2 via nonzero p-adic regulator, as in Stein–Wuthrich; EXTERN per p), never uniform.
(B) Ш[p] = 0 for all p outside a finite set: OPEN, uniform in p. Same core as R8/R10-A2, S-R11, S-R12, H-R13-1.
N_E exists ⇔ (A) ∀p and (B). Only (B) is the real gap.
Meta-question "uniform bound on orders of locally trivial torsors from the Néron model's geometry alone": no known method over Q. Function-field contrast: for elliptic surfaces that are rational or K3, Ш is finite by geometry (Artin–Swinnerton-Dyer for K3 pencils; Tate conj. known there) — geometry of the total space, which has no analogue over Spec Z. Not sent to Gemini/DeepSeek: answer is "equivalent to the target, no known geometric source".
Direction check on Alpöge (remark, step 2/10): his divisibility results are LOWER bounds on p-valuations (forcing vanishing). An annihilator needs UPPER bounds on the divisibility of an Euler-system element (Kolyvagin: N_E from the Heegner index). Usable only if dualised; candidate = upper bound on v_p of the p-independent Mazur–Tate tensor A(ℓ1ℓ2) (H-R10-A1) over Kolyvagin pairs for p. OFFEN; folded into R13 Step 2.

## R13c — monovariant meta-question (owner 2026-12-11)
Owner counterexample accepted (BEWIESEN): X = Z, R_n = Z/2^n: finitely presented, coherent, compatible, one generator per stage, |Y_n| = 2^n unbounded. Boundedness needs joint control of (#generators, #primes, torsion depth).
T-MONO (BEWIESEN, standard): for a set of stages with a relation "proper extension" ≻ (stage → larger stage): (i) every chain of proper extensions is finite ⇔ ≻⁻¹ is well-founded ⇔ ∃ rank function ρ into the ordinals with ρ strictly decreasing along every proper extension (rank function of a well-founded relation; converse: an infinite chain gives an infinite descending ordinal sequence). (ii) If each stage has only finitely many proper extensions, finite chains ⇒ finitely many stages (König), and ρ can be taken N-valued. So "an irreversible invariant exists" is EQUIVALENT to termination/boundedness, never weaker.
NO-GO (BEWIESEN): no such invariant can be a function of the common source object alone. Same X = Z, two realisation systems: R_n = Z/2^n (unbounded) and R_n = Z/2 (bounded). Any invariant computed only from X takes the same value for both, so it cannot decide boundedness. The decreasing quantity must use data of the realisation system (for BSD: arithmetic/analytic input).
Where BSD already has such a monovariant (BEDINGT, Kim Thm 1.8, lit/kmt_kurihara_kim.md): for fixed p, M_i := min ord_p δ̃_n over ν(n) = i is non-increasing in i and stabilises; ord_p #Ш_BK = M_ρ − M_∞. Each Kolyvagin depth step "spends" valuation, i.e. exactly the requested irreversible invariant, prime by prime. Rank 1 analogue: v_p(Heegner index) (Kolyvagin). Missing: a p-INDEPENDENT version, i.e. M_ρ^{(p)} = M_∞^{(p)} for almost all p ⇔ (B) of R13b. Candidate: p-independent tensors A(ℓ1ℓ2) (H-R10-A1), but Kolyvagin pairs depend on p. Folded into R13.
PNP/YM link: termination of algebraic reductions and control of infinitely many scale steps are instances of T-MONO; the same no-go applies (a monovariant must use the system's own data).
Not sent to Gemini/DeepSeek: T-MONO and NO-GO answer the question with proofs.

## R14 — integral modular-symbol lattice + PNP/YM defect elimination (owner 2026-12-11)
Defect law (owner): b_{p,m} = log_p|Ш[p^m]/Ш[p^{m−1}]|, multiplication by p gives Ш[p^{m+1}]/Ш[p^m] ↪ Ш[p^m]/Ш[p^{m−1}] (x ↦ px; px ∈ Ш[p^{m−1}] ⇒ x ∈ Ш[p^m]). 0 ≤ b_{m+1} ≤ b_m: BEWIESEN (re-derived). Scope note: a non-increasing sequence of naturals ALWAYS stabilises; the limit b_∞ = Z_p-corank of Ш[p^∞]; b_{p,1} = dim Ш[p]. So "reaches 0" ⇔ Ш[p^∞] finite, "b_{p,1}=0" ⇔ Ш[p]=0. The law is the structure of p-primary groups; it supplies no forcing mechanism (owner says the same).
EXP-R14-1 (computation, 2026-12-11; prediction before run: index divides a power of the modular degree 40 = 2^3·5, prior 0.8): integral cuspidal plus lattice L of modular symbols for Γ0(389) (PARI 2.13.3 msinit(389,2,1), mslattice), rank 32 = genus. T2 integral on L, charpoly factors of degrees 1,2,3,6,20 (all multiplicity 1); f-line = ker(T2+2) rank 1 (a2 = −2), complement = ker(Q(T2)) rank 31. RESULT: [L : L_f ⊕ L_c] = 20 = 2^2·5. Reproduce: gp -q BSD-001/missions/lat389.gp. Status: verified (deterministic exact integer computation, n=1 suffices).
Consequence (BEWIESEN given EXP-R14-1): for p ∤ 20, L⊗F_p = (f-line) ⊕ (complement), Hecke-stable; the Kurihara functional is the f-projection. With W_n := Σ_a λ1(a)λ2(a){∞→a/n} ∈ L⊗F_p (plus part): δ_n = unit · (f-coordinate of W_n). So the lattice gives a p-INDEPENDENT integral invariant c = 20 that controls the DECOMPOSITION/detection step exactly (exceptional primes {2,5}, plus Manin-constant/period-normalisation primes).
What it does not give: "W_n mod p has nonzero f-coordinate for some Kolyvagin n" is equivalent to δ_n ≠ 0 for some n, i.e. to Ш[p] = 0 by S-R11. "Uniform saturation" = (B) of R13b. The lattice shrinks the exceptional set to explicit primes, but nonvanishing is still the open core.
PNP/YM mechanisms read (paths): PNP T222 /root/fruits/research/PNP-001/theory/T222-approximate-potential-to-exact-invariant-2026-12-01.md; T271 …/T271-primal-dual-xor-compensation-2026-12-02.md; T315–T316 …/T315-T316-F2-elimination-ERT-absorption-2026-12-04.md (+ lean/T315_F2Elimination.lean); YM-T063 /root/fruits/research/YM-001/theory/YM-T063-norm-controlled-relaxed-interface-bound-schur-two-sided-criterion-2026-12-03.md; YM-T076 …/YM-T076-mobility-counterwitness-….md. Headers only read by me; mapping in mission R14.

## Architektur konvergierender Beweiswege (2026-12-11)

Ziel-AND: (A) ∀p |Ш[p^∞]|<∞  ∧  (B) ∃P_E ∀p>P_E Ш[p]=0  ⇒ Ш endlich ⇒ Leitkoeffizient (R18). ~~⇒ Rang = 2~~ (Korrektur 2026-12-11: Ш endlich liefert nur Selmer-Korang = algebraischer Rang; Gleichheit analytischer = algebraischer Rang ist eine GETRENNTE Verpflichtung (C). Für 389a1 ist (C) unabhängig erfüllt: Rang 2 via Generatoren + 2-Abstieg; ord_{s=1}=2 via w=+1, L(E,1)=0 exakt (Modulsymbol), L''(E,1)≠0 zertifiziert-numerisch.)
OR-Zweige für (B), jede Mission muss einen *nicht-zirkulären* Mechanismus liefern (Äquivalenzliste in den Premises):
| Mission | Mechanismus | greift an |
|---|---|---|
| R13 (Nutzer: „integrale Symbolrekonstruktion“) = bestehende R13/R14 (LAT389, Index 20) | Gitter + Hecke | (B) Detektion |
| R14 (irreversible Defekt-Elimination) = DEFECT/KIM-MONO | Monovariante b_{p,m}; ord(κ^Hg)∈{1,3,…} | (A) pro p |
| R15 abgeleitete Höhen | Φ-Potential (PNP T222 + YM T063) | (B) |
| R16 höherrangige Euler-/Kolyvagin-Systeme | B_E A_E = N_E I (PNP T315 + YM T072) | (B) |
| R17 Torsor-Geometrie | Ш[p]≠0 ⇒ p | N_E (PNP T271 + Alpöge, nur Struktur) | (B) |
| R18 Leitkoeffizient | Determinantenlinie vs. Trivialisierung | Formel |

### H-ARCH-1 (EXTERN→BEDINGT): Heegner-Kriterium für (A) bei 389a1
Quelle gelesen: C.-H. Kim, arXiv 2609.15328v2, Thm 1.1, 1.4, 1.5, Kor 1.6, Thm 4.1 (Kolyvagin).
Anwendbarkeit 389a1: semistabil, ohne CM, ohne rationale Isogenie ⇒ ρ̄_p surjektiv für alle p (Serre, semistabil); gut für p≠389.
Folgerung (Herleitung, eigene): K mit E^K analytischem Rang 1 (w(E/K)=−1 ⇒ r^-=1 via GZK). Kolyvagin: r^+=ord(κ)+1, ord(κ)−r^- gerade ⇒ ord(κ) ungerade.
Daher **Ш(E/Q)[p^∞] endlich ⇔ ord(κ^Hg)=1** für jedes gute p≥5; Kolyvagins Vermutung (κ^Hg≠0) ist dort Satz (Kim/BCGS).
Status: BEDINGT (fremde Sätze EXTERN, eigene Ableitung einfach). Kein neuer Mechanismus für (B): „ord(κ)=1 mit ∂=0 für fast alle p“ ist wieder ⇔ (B) — auf die Äquivalenzliste gesetzt. Konfidenz der Ableitung 0.8 (Residuum: Wahl von K mit beiden Splitbedingungen für jedes p, gesichert durch FH95 laut Kim §1.5.2, dort ungeprüft).
Neue Literatur 2609.08431 / 2611.38422: CM-Rang-2, p-weise, nicht global — nur REFERENCE_ONLY.

Missionen q2-bsd-r15..r18.json eingereiht (runq, PID 1257943).

## Nutzer-Reformulierung v_E ∈ W_p (2026-12-11)
- (1) P_E ⇔ N_E-Primzahlkontrolle: korrekt (trivial). (2) N_E·Ш=0 ⇔ (A)∧(B); Ш ⊂ Sel_{N_E} endlich: korrekt, deckt sich mit R13b.
- (3) BEWIESEN (eigene Herleitung, p∤20, L = Gitter aus lat389.gp, L⊗F_p = L_f ⊕ L_c, f_E = f-Koordinate):
  a) Ein Element v_E mit f_E(v_E)≠0 existiert immer (Erzeuger von L_f); die Konstruktion von v_E hat keinen Inhalt — der gesamte Inhalt ist die Zugehörigkeit v_E mod p ∈ W_p.
  b) Ist W_p Hecke-stabil, so gilt für p∤20: L_f mod p ⊂ W_p ⇔ f_E(W_p)≠0 ⇔ (S-R11) Ш[p]=0. Dann ist die Bedingung zu (B) äquivalent, nicht schwächer.
  c) Ohne Hecke-Stabilität ist "fester v_E ∈ W_p für fast alle p" strikt stärker als f_E(W_p)≠0.
  → Keine Abschwächung von (B); auf die Äquivalenzliste gesetzt. Offene, nicht-zirkuläre Teilfrage: Hecke-Stabilität bzw. volle Erzeugung W_p = L^+⊗F_p (Chebotarev-Verteilung der Kurihara-Symbole) — stärker als (B), aber strukturell (analog Kolyvagin-Vermutung vs. Nichtverschwinden). Mission R14b.

## R14b-Revision: Cross-Realization (2026-12-11)
- S-HC (BEWIESEN): f_E∘T_r = a_r f_E für r∤389 ⇒ f_E(T·W) = Σ a_r f_E(W) ⊂ F_p·f_E(W), und 1∈T ⇒ f_E(T_p W_p)=0 ⇔ f_E(W_p)=0. Hecke-Hülle erzeugt keine neue Information in der f-Komponente. Nutzerargument bestätigt; ursprüngliche R14b-Frage (i) damit erledigt, (ii) „Chebotarev ⇒ Erzeugung“ gestrichen (unbegründete Uniformität).
- Kim 2609.15328v2 (Volltext gelesen, 24.10.2026): Thm 1.1 braucht non-CM, p≥5 gut, ρ̄_p surjektiv, bei supersingulär semistabil; K: Heegner-Hyp., **p zerfällt in K**, E^K analyt. Rang ≤1 (Rem 1.9 ordinär; §1.5.2 supersingulär zusätzlich D_K ungerade, 2 zerfällt). Kor 1.6: Kolyvagin-Vermutung für semistabile E, alle guten p≥5 mit irreduzibler Restdarstellung.
- Hypothesenprüfung 389a1 (PARI 2.13.3, k.gp, Scratchpad): ellisomat ⇒ keine rationale Isogenie ⇒ (Serre, semistabil) ρ̄_p surjektiv; K=Q(√−7): kronecker(−7,389)=1, 2 zerfällt, E^K analyt. Rang 1 (numerisch, Vorzeichen −1). Weitere: −55. Gilt für jedes p, das in Q(√−7) zerfällt.
- S-KDENS (BEWIESEN, elementar): Für jede endliche Familie K_1..K_m ist die Menge der in allen K_i trägen p von Dichte ≥2^{−m}·(Unabhängigkeit der quadratischen Charaktere) >0. ⇒ Kein fester endlicher Satz Heegner-Körper liefert die (über p-Split bewiesene) Kolyvagin-Eingabe für fast alle p; K muss mit p variieren ⇒ die Heegner-Realisierung ist nicht p-unabhängig. Uniformitäts-Hindernis, DO-NOT-ASSUME.
- S-COMP (BEWIESEN mod. Standardsätze EXTERN): p ungerade ⇒ Sel_p(E/K)=Sel_p(E/Q)⊕Sel_p(E^K/Q). E^K hat analyt. Rang 1 ⇒ (GZK) Ш(E^K) endlich ⇒ Ш(E^K)[p]=0 für fast alle p. Also: der Zusatzdefekt der Heegner-Realisierung ist uniform kontrolliert; ihr verbleibender Defekt ist **genau** Ш(E/Q)[p], derselbe wie bei Kurihara. NO-GO auf Obstruktionsgruppen-Ebene: Beide Realisierungen haben denselben gemeinsamen unentdeckten Anteil; Komplementarität kann nur aus einem Vergleich der Klassen-WERTE (explizites Reziprozitätsgesetz Kato↔Heegner, BDP/Castella; Kims höhere GZ-Formel) kommen, nicht aus Selmer-Strukturen. → Mission R14b2.
- R14b (alte Fassung) war bereits eingereicht (QUEUED) — Ergebnis wird nur im Lichte von S-HC gewertet.

- R14 FruitStack-Ergebnis (a8b27740, 2026-12-11): COMPLETED UNVERIFIED, kein neuer Satz; bestätigt nur LAT389-Daten. Negativbefund, kein Folgeauftrag (durch R14b2 ersetzt).
- R6/R7/R9 FruitStack-Ergebnisse (2026-12-11): alle COMPLETED UNVERIFIED, kein neuer Satz. R7 nennt nur bekannte p-weise Kriterien (Skinner–Urban + nichtdegenerierte p-adische Höhe ⇒ (A) pro p; EXTERN). R9: Twist-Zerlegung δ = Σ τ·L(E,χ,1)^alg (Birch/Manin, Standard), Nichtverschwinden mod p für fast alle p OFFEN. Negativbefunde, kein Folgeauftrag.
- R11/R12 FruitStack-Ergebnisse (2026-12-11): COMPLETED UNVERIFIED; wiederholen nur S-R11/S-R12 (eigene Ledger-Einträge), K_E weiter OFFEN. Negativbefund, kein Folgeauftrag.

## Zwei Detektoren + Bézout (2026-12-11, eigene Ausarbeitung)
Eingang: R3/R4/R5/R8 (und R6/R7/R9/R11/R12/R14) sämtlich COMPLETED UNVERIFIED ohne neuen Satz — keine mathematischen Resultate einzubeziehen.

### S-BEZ (BEWIESEN, modulo EXTERN: Kim Thm 1.8/1.10, Kolyvagin–Zhang Thm 4.1/4.2 in Kim 2609.15328)
Seien a_p, b_p ∈ F_p beliebige Werte zweier Detektoren mit Ш[p]≠0 ⇒ a_p=b_p=0 (p∉E0). Gilt u_p a_p + v_p b_p ≡ N_E (mod p) für alle p∉E0, so folgt für p∤N_E: (a_p,b_p)≠(0,0).
(i) Jeder Beweis der Identität beweist also insbesondere „für p∤N_E nicht beide Null“ — ist der Detektor vollständig (Null ⇔ Ш[p]≠0), ist das exakt (B). Die Identität ist nie schwächer als (B).
(ii) Kurihara (a_p := ∃ zulässiges Paar mit δ≢0) und Heegner (b_p := ∃ℓ mit κ_ℓ≢0 mod p, K fest, p zerfällt) sind beide vollständig außerhalb E0: Kurihara durch S-R11; Heegner durch Kolyvagin 4.2 (∂^(1) = Σ_i(a_i^+ + a_i^-) bis auf Tamagawa-Exponent d) ⇒ b_p≠0 ⇔ Ш(E/K)[p]=0 ⇔ Ш(E/Q)[p]=0 ∧ Ш(E^K)[p]=0, und Ш(E^K) endlich (GZK). ⇒ **Nullstellenmengen identisch** außerhalb E0 = {2,3,389} ∪ {p | 20·#Ш(E^K)·Tam(E/K)} ∪ {Kim-Ausnahmen}; zusätzlich ist b_p nur für in K zerfallende p definiert (S-KDENS).
(iii) Sind a_p = α mod p für ein festes α∈Z (globale Detektoren), folgt Ш[p]≠0 ⇒ p|α direkt; Bézout überflüssig.
⇒ Bézout ist entweder zirkulär (lokale Detektoren) oder überflüssig (globale). Unabhängigkeit der Entartung liegt NICHT vor. Konfidenz 0.85 (Residuum: genaue Ausnahmemenge aus Kims Hypothesen).

### C-BH (BEDINGT; Bullach–Honnor arXiv 2511.07203v1 gelesen, Thm 1.4(a), Kor 1.9) — zweiter, hypothesenärmerer Weg zu (A) pro p
BH: E semistabil, ohne CM, p≥11 ⇒ θ^MT_K ∈ I^{r_p}_{Z_p,G} (r_p = Z_p-Korang Sel_p^∨), ohne Ш-, IMC- oder Tamagawa-Annahme (Weg: eine Inklusion der eTNC, Burns–Bullach).
p-Parität (Dokchitser): r_p ≡ 2 mod 2, r_p≥2 ⇒ Ш[p^∞] unendlich ⇔ r_p≥4 ⇒ θ ∈ I^3 ⇒ gemischte Komponente A(ℓ1,ℓ2) ∈ G1⊗G2 (H-R10-A1, p-UNABHÄNGIG, ganzzahlig) hat p-Teil 0 für ALLE Paare.
Also: **p-Teil von A(ℓ1,ℓ2) ≠ 0 für ein Paar ⇒ Ш(389a1)[p^∞] endlich** (p≥11, p≠389). Neu gegenüber S-R11: ein einziger p-unabhängiger Integer-Tensor, Ausnahmemenge nur {2,3,5,7,389}. Liefert (A) pro p, nicht (B).
BH Rem 1.8(b): Leitkoeffizient mod I^{r+1} für r≥1 nur für r=1 (BKS25) angegangen; für r=2 erst „bis auf Einheit in Z_p^× falls BSD“ erwartet ⇒ genau die p-abhängige Einheit u_p aus S-R11c. Bestätigt: der fehlende Schritt ist in der Literatur offen.

### R-MT (Reduktion, Implikation BEWIESEN gegeben H-R10-A1 + S-R11c; Prämissen OFFEN)
(B) ⇐ [MT2] A(ℓ1,ℓ2) = K_E · Reg_MT(ℓ1,ℓ2) in (G1⊗G2)⊗Z[1/2] für alle zulässigen Paare, festes K_E∈Q^× (Ш-freie, p-freie Form der Mazur–Tate-Leitterm-Vermutung, Rang 2)
     ∧ [CHEB] für p∉E1 existiert ein Kolyvagin-Paar mit Reg_MT(ℓ1,ℓ2)≢0 mod p (Bashmakov–Ribet-Kummertheorie + Chebotarev; BEDINGT, Standardargument, nicht ausgeschrieben).
Dann N_E = Zähler(K_E)·∏(E0∪E1). MT2 ist strikt stärker als (B) (aus (B) folgt nur δ = u_p·a1a2·D² mit p-abhängigem u_p) und enthält weder Ш noch p ⇒ nicht zirkulär. Das ist die präzise Form des fehlenden arithmetischen Schritts: ein Gross–Zagier-Analogon für Mazur–Tate-Elemente in Rang 2.
Provenienz: MT87 Conj. 6/4 (bekannt); Darmon92/BD94 Heegner-Analogon (bekannt, nicht gelesen); BKS25 Rang 1 (EXTERN); Rang-2-Ganzzahlform: keine Vorarbeit gefunden (Suche alphaXiv 2026-12-11, 1 Abfrage) — ungesucht: Bertolini–Darmon „derived heights“.

### Refuter-Ergebnis zu C-BH / S-BEZ (2026-12-11, frischer Kontext)
- C-BH: confirmed als BEDINGT, 0.80 (BH v1 ungerefereed). Korrekturen übernommen: p-Parität unnötig (Korang ≥3 ⇒ θ∈I³, I³ ⊂ I1²+I2² tötet G1⊗G2); r_p über K oder Q egal; F_m statt Realteil genügt; Ausnahmemenge auf {2,3} reduzierbar (ρ̄_p surjektiv ∀p≥5). ~~„Neu gegenüber S-R11“~~ FALSCH: gleicher Detektor (δ_p = u_p·A mod p); neu ist nur der Weg (ℓ_i beliebig ≡1 mod p, keine Kato/Kim-Hypothesen), Schluss schwächer (Ш[p^∞] endlich), nur eine Richtung.
- S-BEZ(i): confirmed 0.90. S-BEZ(ii): ~~„identische Nullstellenmengen außerhalb endlicher Menge“~~ KORRIGIERT: identisch auf den in festem K zerfallenden p außerhalb E0 (0.75); bei variablem K ist E0 ∋ p|#Ш(E^K) nicht als endlich gezeigt. Gesamtschluss (Bézout zirkulär oder überflüssig) bleibt.

## UAK-INNER-JOIN auf BSD (2026-12-11)
Referenzen geprüft: RUSTEDDUCK-UAK-001 (/root/fruits/research/RUSTEDDUCK-UAK-001/…-unified-algebraic-kernel.md, Join-Aggregat Q(x)=Σ_yΠ_j f_j(x,y), Faktor-Engine), ledger 17924 Block-Normalisierung (in RUSTEDDUCK-RESEARCH-001-spec.md), ledger 17919 Hybrid-Elimination: Status dort **CLAIMED** (nicht bewiesen) — nicht als Satz verwendet. PNP T66, T271, YM-T063, YM-T076: Dateien vorhanden.
Modell: Schlüsselraum = Primzahlen p∉E0; K_A = {p: alle Kurihara-Zahlen ≡0}, K_B = {p zerfallend in K=Q(√−7): alle κ_ℓ ≡0 mod p}; S = {p: Ш(E/Q)[p]≠0}.

### S-JOIN (BEWIESEN, nur Soundness-Richtungen nötig; Konfidenz 0.85)
(1) Soundness: Ш[p]≠0 ⇒ p∈K_A (Kim Thm 1.8/S-R11a) und, für zerfallende p, p∈K_B (Kolyvagin 4.1, Refuter bestätigt). Also S ∩ Split(K) ∖ E0 ⊆ J = K_A⋈K_B.
(2) Daher: jedes Zertifikat für |supp J|<∞ enthält einen Beweis von „S∩Split(K) endlich“ — (B) auf einer Menge der Dichte ½. Das Join-Zertifikat ist nie schwächer als (B)|_Split.
(3) Mit Vollständigkeit (S-BEZ(ii)) ist auf Split(K)∖E0 sogar 1_{K_A}=1_{K_B}=1_S, also 1_{K_A}·1_{K_B}=1_S (Idempotenz): der Join reduziert nichts, |J| = |S∩Split| + O(1). Komplementäre Entartung existiert nicht.
(4) ~~Faktorisierte Aggregation … nur über endliches Wörterbuch zertifizierbar~~ (2026-12-11 ZURÜCKGEZOGEN: nicht bewiesen; Nutzerkorrektur berechtigt) — wenn 1_S über ein endliches Wörterbuch d: p↦d(p) mit endlicher Faser über 1 faktorisiert; für Primzahlschlüssel ist das genau ein N mit S⊆{p|N} ⇔ (B). Effiziente Join-Auswertung liefert keine Endlichkeit des Trägers.
(5) Primzahlpotenztiefe: J indiziert nur Ш[p]; N_E·Ш=0 braucht zusätzlich (A) (C-BH/Kim pro p), selbes Uniformitätsproblem.
⇒ KORRIGIERT 2026-12-11: ~~zirkulär~~ → Der STATISCHE Detektor-Join liefert keinen Informationsgewinn (Idempotenz); ein Endlichkeitsbeweis für J wäre ein Beweis von (B) — das ist Ziel, nicht Zirkularität. Dynamische Abschlussverfahren sind dadurch NICHT widerlegt; jede endliche Zertifizierung erfordert einen globalen, Ш- und p-freien Faktor von 1_S. ~~Einziger~~ Ein identifizierter Kandidat: MT2 (A = K_E·Reg_MT). DO-NOT-RE-ATTACK gilt nur für statische Kombinationen identischer Detektoren.
Folgemission: R19 (MT2 über abgeleitete Höhen, Bertolini–Darmon / BKS-Rang-1-Methode → Rang 2).

## Index-Potential Φ_k = ⌊log2[L:R_k]⌋ / dynamische Grundräume (2026-12-11)
### S-PHI (BEWIESEN, Konfidenz 0.85; eigene Herleitung, Instanz von T-MONO + S-R13)
(a) R_k aufsteigend, [L:R_0]<∞ ⇒ Φ_k ∈ Z_{≥0} nicht wachsend, ≤ Φ_0+1 echte Schritte: Terminierung ist automatisch und arithmetikfrei — sie beweist nichts über Ш.
(b) Faserkontrolle: N·Ш=0 aus dem Endzustand braucht einen bewiesenen injektiven Homomorphismus ι: Ш → L/R_∞ (L endlich erzeugt). Existenz eines solchen (L,R_∞,ι) ⇔ Ш endlich (⇐ Präsentation der endlichen Gruppe). Die unabhängige Konstruktion von ι ist das ganze Problem.
(c) Ohne endliche Erzeugung: Kurihara/Kolyvagin-Relationen leben in L⊗Z/g_n mit variierendem g_n; ein gemeinsamer Index [L:R_k] existiert nicht. Das natürliche gemeinsame Objekt (inverser Limes über n) hat „Index“ ∏_p p^{e_p}, endlich ⇔ e_p=0 für fast alle p ⇔ (B). Ein gemeinsames ganzzahliges Gitter braucht kompatible Lifts mod g_n — genau die Konstante K_E von MT2.
(d) Dynamische Basiserzeugung: Hecke-Operatoren liefern nichts Neues (S-HC); Smith-Normalform auf dem Modulsymbol-Gitter (Rang 32) liefert nur den p-unabhängigen Index 20 (Ausnahmen 2, 5) — erschöpft.
⇒ Φ kann die Obstruktion nicht über eine endliche, im festen Gitter sichtbare Ausnahmemenge hinaus reduzieren. Der unendliche Teil braucht eine globale Identität (MT2, Mission R19). DO-NOT-RE-ATTACK.

### PageRank / SCC auf dem BSD-Graphen (Priorisierung, KEIN Beweis)
Wiederverwendet: CherryMe 5a7dadc `cherryme/graphrag.py` (personalized_pagerank) geprüft — an CherryMe-Views gebunden; für den 147-Knoten-Graphen genügte networkx 3.4.2 pagerank (bereits installiert), personalisiert auf OFFEN-Knoten, auf dem umgekehrten Graphen.
Top: BSD-STRONG, M-R9, BSD-RANK, O-ID, KMT-MISSION, LA-ORD, R19.
SCC-Kontraktion: einzige nichttriviale SCC {NE, T-MONO, KIM-MONO} — ein Zyklus von Äquivalenzkanten = eine zirkuläre Umformulierungs-Klasse. Regel abgeleitet: Äquivalenzen werden als Kanten in beide Richtungen geführt; ein neues Ergebnis, dessen Knoten in die (B)-SCC fällt, gilt automatisch als zirkulär.

## Audit S-JOIN: „alle“ vs. Rang-2-Kurihara-Zahlen + Castella–Sano (2026-12-11)
Quelle gelesen: Castella–Sano arXiv 2601.14504v1, §1.1–1.3, Thm A/B, Thm 2.1.3 (Kim26 Thm 3.11 derived reciprocity).
Hypothesen für 389a1: (sur) ρ̄_p surjektiv (keine Isogenie, semistabil; p≥7 sicher nach Serre, p=5 ungeprüft → ausgeschlossen); p∤c_ϕ (optimale Kurve, N quadratfrei, Mazur Cor 4.1); Tam_E = c_389 = 1; Thm B deckt gut-ordinär UND gut-supersingulär (N quadratfrei).
### S-CS (BEDINGT: CS/Kim/Kurihara EXTERN; Ableitung eigene, Konfidenz 0.8)
Für JEDES p ∉ {2,3,5,389}: M_∞(δ) = ord_p(Tam)=0, d.h. es existiert n mit δ_n p-adische Einheit (Thm B, unbedingt — IMC bekannt). Also:
- ~~K_A = {p: alle Kurihara-Zahlen ≡0}~~ → diese Menge ist außerhalb {2,3,5,389} LEER (Satz). S-JOIN war mit „alle“ falsch spezifiziert; gemeint und nur korrekt ist K_A^{(2)} = {p: δ_n ≡0 ∀ ν(n)=2} = {p: Ш[p]≠0} (S-R11).
- Witness-Level λ(p) := min{ν(n): δ̄_n ≠ 0} ist für jedes solche p ENDLICH, gerade, und (Kurihara Thm A / Kim) λ(p) = dim_{F_p} Sel_p(E/Q) = 2 + dim Ш(E/Q)[p].
### Konstruktion G_0 (eigene, BEWIESEN als Definition + S-CS)
D := {δ_n ∈ Z/g_n : n quadratfrei, ℓ|n ⇒ ℓ∤389}, g_n := ggT_{ℓ|n}(ℓ−1, a_ℓ−ℓ−1) — p-UNABHÄNGIGE ganzzahlige Familie (Modulsymbole + diskrete Logarithmen). Für alle p ∉ {2,3,5,389} kodiert D exakt dim Ш[p] = λ(p)−2. Damit ist eine arithmetische Darstellung von Ш[p] für ALLE p gleichzeitig in EINEM festen Objekt unabhängig etabliert (nicht endlich erzeugt, kein BSD, keine Ш-Endlichkeit angenommen).
(B) ⇔ λ(p)=2 für fast alle p. Neue konstruktive Frage (Level-Abstieg): Es gibt stets einen Einheits-Zeugen auf Level λ(p) ≥ 2; gesucht sind Operationen auf D, die einen Einheits-Zeugen auf Level ν+2 in einen auf Level ν überführen, außerhalb einer endlichen Menge von p. Werkzeuge: Kolyvagin-System-Relation (finite-singular), Kurihara-Strukturformel M_{ν}−M_{ν+2} (Längen der Ш-Faktoren), MT-Normrelationen (wirken auf gemischte Komponenten nur über (a_q−2), siehe unten), PNP T271/T315 Absorption.
### S-NORM (BEWIESEN, elementar)
Für q∤ℓ1ℓ2·389: Mazur–Tate-Normrelation π(θ_{ℓ1ℓ2q}) = (a_q − Fr_q − Fr_q^{-1}) θ_{ℓ1ℓ2}; da (Fr−1)+(Fr^{-1}−1) = (Fr−1)(1−Fr^{-1}) ∈ I², gilt auf der gemischten Komponente: A_{12}(θ_{ℓ1ℓ2q}) = (a_q − 2)·A(ℓ1,ℓ2) in G1⊗G2. ⇒ eine p-unabhängige ganzzahlige Relation zwischen Level 2 und Level 3 (ungerades Level; δ dort 0 wegen Vorzeichen, aber gemischte Komponenten nicht). Konsequenz: für q mit p∤(a_q−2) überträgt sich Nichtverschwinden von A(ℓ1,ℓ2) mod p auf die (1,2)-Komponente auf Level 3 und umgekehrt. Ob Relationen dieser Art (homogen!) Nichtverschwinden ERZEUGEN können: nein allein — homogene lineare Relationen werden von der Nullfamilie erfüllt; die Inhomogenität liefert nun Castella–Sano (ein Einheits-Zeuge existiert stets). Der Abstiegsmechanismus muss also Zeugen transportieren, nicht erzeugen. → Mission R20.
### BKS/MT2 (Prüfung wie gefordert)
Bullach–Honnor Rem 1.8(b): die p-Teile der Rang-r-Leitterm-Kongruenz folgen „ohne Mehrdeutigkeit“ aus der verallgemeinerten Perrin-Riou-Vermutung (BKS). MT2 ist daher keine unabhängige Richtung, solange er über BKS geht; unabhängig wäre nur ein Beweis der gPR für 389a1 oder eine Umgehung. MT2 ist EIN Kandidat, nicht der einzige (Korrektur).

## Landschaft L1/L2 (2026-12-11) — Datengetriebene Phase, Vorab-Registrierung
Reproduce: `cd /root/BSD-001/data && gp -q landscape1.gp` / `landscape2.gp` (PARI 2.13.3; Box a1,a3∈{0,1}, a2∈{-1,0,1}, a4,a6∈[-10,10] (L1) bzw. [-40,40] (L2); minimale Modelle, N≤50000, Dedupe über (N,a_p für 15 Primzahlen)). Werte: Ш_an NUMERISCH (BSD-Vorhersage, kein Satz); Manin-Konstante als 1 angenommen; Ω = Realperiode·(#Komponenten).
L1 (Rang 2): Zwischenstand 564 Kurven, alle Ш_an = 1.000 (Sättigung der gefundenen Punkte via HNF der Koordinaten; Kalibrierung 389a1: L''/2 = Ω·Reg). Folgerung: in diesem Bereich ist Rang-2-Ш trivial → kein Divisibilitätssignal; aktives Lernen → Domain mit nichttrivialem Ш (L2, Rang 0, und später größere N).
Vorab-Hypothese H-V (vor Auswertung L2, 2026-12-11): „ungerades p | Ш_an ⇒ p | Modulgrad“. Vorhersage: gilt mehrheitlich (Sichtbarkeit in J_0(N), Agashe–Stein/Cremona–Mazur), Verletzungen existieren; Prior P(Verletzungsrate ≥5%) = 0.6. Ergebnis→Schluss: Rate 0 ⇒ Kandidat für explizites N_E = Modulgrad·… (Folgeprüfung an größeren N); Rate >0 ⇒ Modulgrad allein ist kein Annullator, Verletzer werden auf weitere Invarianten (Kongruenzzahl, Tamagawa, Isogenien) untersucht.
- R13 FruitStack-Ergebnis (2026-12-11): COMPLETED UNVERIFIED; Aussage „OpenAI-Corank≤1-Kette trägt nicht auf Rang 2 (Heegner-Punkt über K ist für 389a1 nicht torsionsfrei-erzeugend in E(Q))“ — deckt sich mit H-R13-1 OFFEN; Kim 2609.15328 umgeht das per abgeleiteten Punkten (siehe KIM-HG). Kein neuer Satz.
- R10a–d FruitStack-Ergebnisse (2026-12-11): alle COMPLETED UNVERIFIED; R10c SYNTHESIS_FAILED; kein neuer Satz. Negativbefund.
L1 Endstand: 564 Rang-2-Kurven (N≤50000), alle Ш_an = 1 → kein Signal. L2 Endstand: 60 Rang-0-Kurven mit Ш_an>1 (55×4, 5×9), alle ganzzahlig.
H-V Ergebnis: 5 Instanzen ungerades p | Ш_an, davon 3 mit p ∤ Modulgrad (N=11059, 14513, 42067; p=3, Ш_an=9). → Modulgrad ist KEIN Annullator von Ш; WIDERLEGT als Kandidat für N_E (Gegenbeispiele, numerisches Ш_an, Manin-Konstante=1 angenommen). n=5, klein; konsistent mit bekannter unsichtbarer Ш (Cremona–Mazur). Kein neuer Satz.

## Fortsetzung 2026-12-11 (abends)
### p=5 Surjektivität (BEWIESEN, Rechnung ist Zertifikat): `gp -q data/sur5.gp` → Frobenius ℓ=19 (t²−4ℓ ≠0 Quadrat mod 5), ℓ=7 (Nichtquadrat), ℓ=13 (u=t²/ℓ ∉{0,1,2,4}, u²−3u+1≠0) + keine 5-Isogenie (ellisomat) ⇒ ρ̄_5 = GL2(F_5) (Serre 1972 Prop. 19, p≥5). Ausnahmemenge in S-CS verkleinert: {2,3,389}.
### S-DESC (BEWIESEN für die definierte Operatorklasse; eigene Herleitung, Konfidenz 0.8)
Sei 𝒪_int die von folgenden ganzzahligen, p-freien Operationen auf dem Mazur–Tate-System {θ_n} erzeugte Klasse: Projektionen π_{nℓ→n}, Hecke/Normrelation (Multiplikation mit a_q−Fr_q−Fr_q^{-1}, Levelerhöhung), Funktionalgleichung θ↦θ^#, Manin-Relationen, Z-Linearkombinationen.
Graduierung: top(θ_n) := gemischte Komponente in ⊗_{ℓ|n} G_ℓ (Bild in I_{ℓ1}⋯I_{ℓν}/höher). Dann:
(i) π_{ℓ} tötet I_ℓ·Z[G_{nℓ}] ⊇ top-Komponenten jedes Levels, das ℓ enthält;
(ii) Hecke/Normrelation: top(π_q θ_{nq}) = (a_q−2)·top(θ_n) (S-NORM verallgemeinert: (Fr−1)(1−Fr^{-1}) ∈ I²);
(iii) Funktionalgleichung bildet top auf ±top ab.
[REFUTER 2026-12-11: Folgerung KILL 0.8 — Klasse nicht erschöpfend (Charakterauswertung χ_ℓχ_ℓ′, Ableitungsfunktionale D_ℓD_ℓ′ sind ganzzahlig, p-frei und bilden top nicht auf 0 ab); (i)–(iii) gelten nur mod g_n (Kreuzterme 2·log_i(q)log_j(q)(a_{ℓi}−2)(a_{ℓj}−2)·top(θ_{n/ℓiℓj})); Klassenaussage trivial. Durchgestrichen:] ~~⇒ Kein Operator aus 𝒪_int bildet top(θ_{nℓℓ'}) (Level ν+2) auf etwas Nichtnull auf Level ν ab; Level-Abstieg von Einheits-Zeugen ist mit p-freien ganzzahligen Operationen unmöglich. Ein Abstiegsmechanismus MUSS einen p-abhängigen, kohomologischen Schritt enthalten (Kolyvagin finite-singular-Isomorphismus φ_ℓ^{fs}, über Kims abgeleitete Reziprozität Thm 3.11 auf δ übertragen). Das ist eine Aussage über die Operatorklasse, keine Unmöglichkeit von (B).~~
Konstruktive Konsequenz für R20: einzige Stelle, an der Uniformität entstehen kann, ist eine p-unabhängige Beschreibung von φ_ℓ^{fs} auf Modulsymbol-Seite. Kandidat: Kuriharas Formel δ_{nℓ} ↔ δ_n über ℓ-adische Logarithmen der Reduktion von a_ℓ-Polynomen — zu prüfen, ob sie ganzzahlig (mod g_{nℓ}) für ALLE p gleichzeitig gilt (dann wäre sie in 𝒪_int-Erweiterung um einen ganzzahligen Operator Φ_ℓ formulierbar).
### Refuter S-CS (2026-12-11): confirmed BEDINGT 0.85. Korrekturen: Quelle für λ(p)=dim Sel_p ist Kim Thm 1.8(2) (Fitt_i(Sel^∨)=p^{∂(i)−∂(∞)}; Hyp.: p≥5, (sur), p∤Manin, ord<∞; KEINE Ordinär-/Nicht-anomal-Bedingung) — nicht Kim Thm 1.10 (scheitert an anomalen p: a_p=1 bei p=859,1213,1493,1951,2521,12697). Neuheit von G_0 überzogen: δ_n sind bereits bei Kurihara p-unabhängig ganzzahlig. Lücke: Ganzzahligkeit von [a/n]^+ für Néron-Ω^+ (2 Komponenten) nur p-lokal geprüft → D evtl. Z[1/2]-Familie. sur5: BEWIESEN (Serre Prop. 19 aus Gedächtnis des Refuters, nicht nachgelesen).

## Multiplikationsalgebra + Kriz–Nordentoft (2026-12-11, spät)
### MR (BEWIESEN, Lean): `lean/BSD001/MulRank.lean` `rank_mulLeft_mul_eq_iff`
Für lokale endlich-dim. k-Algebra R, x≠0: rank(M_{xh}) = rank(M_x) ⇔ h Einheit. `lake build BSD001.MulRank` ok; `#print axioms`: propext, Classical.choice, Quot.sound; 0 sorry.
Spezialisierung (nicht formalisiert, elementar): R=F_p[X1..Xn]/(Xi^p), x=X1⋯Xn, rank M_x=(p−1)^n ⇒ rank M_{x·H}=(p−1)^n ⇔ H(0)≠0. Fehlt in Lean: finrank(x·R)=(p−1)^n.
### KN (ZITAT, arXiv 2310.20678v2 gelesen): Kriz–Nordentoft, Horizontal p-adic L-functions
- Prop 2.22: ν∈Z_p⟦(Z/p)^N⟧, ν(1)=0 ⇒ r_aug(ν) = (p−1)·v_p(ν) (v_p = min über Charaktere).
- Prop 2.21/Rem 2.8 + Cor 5.16: in Amice-Koordinaten T_i=[ζ_i]−1 ist der Koeffizient von T1⋯Tr (Kato–Kolyvagin-Ableitung) ≡ c_E·#E_tors·δ_Q mod p.
- Thm 5.13/5.14 (Kim; Burungale–Castella–Grossi–Skinner): p≥5, ρ̄_p surj., p∤c_E, E[p](Q_p)=0, p∤Tam, gut ordinär, p∤∏_{ℓ|N}(1−a_ℓ/ℓ) ⇒ mod-p-Kurihara, Kato-Kolyvagin-System ≠0 mod p, zyklotomische IMC bei p. Rem 5.2: minimales r mit δ_Q≢0 = r_str(E) (BCGS Cor C).
- Alle Nichtverschwindungs-Sätze: p FEST, Charaktere variabel. Keine Gleichmäßigkeit in p. Analytischer Rang 0 nur für die Startwert-Variante; Rang r über Kurihara.
### KN∘MR (BEDINGT; eigene Verknüpfung; Refuter s.u.)
389a1: c_E=1 (EXTERN Cremona), #tors=1, Tam=1, a_389=+1 (gp: ellak) ⇒ ∏(1−a_ℓ/ℓ)=388/389, Zähler 2²·97.
BCGS-Ausnahmen für 389a1: p∈{2,3,97,389} ∪ supersingulär (<547: 2,107) ∪ anomal (3,389,859,1213,1493,1951,2521,…). Surjektiv für alle p: semistabil + keine Q-Isogenie (ellisomat) ⇒ Serre 1972 Prop 21 (EXTERN). p=97 nur für BCGS-(5.33)-Route nötig.
Für alle übrigen p und Kato-Paare q1,q2: θ̄ := Bild von θ_{q1q2} in F_p[T1,T2]/(T1^p,T2^p), G := gemischter Teil = T1T2·H, H(0,0) ≡ δ_{q1q2}.
⇒ rank M_G = (p−1)² ⇔ δ_{q1q2}≢0 (MR+KN; reine Umformulierung „T1T2-Koeffizient ≠0“, MR liefert keine Information) ; ~~∃ solches Paar ⇔ r_str(E)≤2 (BCGS) ⇔ (mit Kim 1.8(2)) Ш[p]=0.~~ [Korrektur 2026-12-11: r_str = Z_p-Korang der feinen Selmergruppe (BCGS Cor C, Aussage über κ, nicht δ); Korang sieht Ш[p] nicht. Richtig (Kim Thm 1.10): Ш[p]=0 ⇔ ∃ Paar STRIKTER Kato-Primzahlen (E(F_q)[p]≅Z/p) mit δ≢0; braucht ord δ^(1)=2 (Kim Prop 3.14, ungeprüft).]
Status: Äquivalenz, kein Fortschritt bei (B). Gleichmäßigkeit in p bleibt die einzige Lücke.
### (A) über KN/BCGS: IMC bei p (für obige p) + Schneider ⇒ ord_T L_p ≥ 2 mit Gleichheit ⇔ (R_p ≠ 0 ∧ #Ш[p^∞]<∞). Konstruktive Hälfte (nur Kato-Teilbarkeit): ord_T L_p = 2 ⇒ Ш[p^∞] endlich (Stein–Wuthrich-Methode, EXTERN). ~~(A)∀p reduziert auf Nichtverschwinden aller p-adischen Regulatoren~~ [Korrektur: R_p≠0 ist nur notwendig. Richtig: (A)_p ⇔ ord_T L_p = 2 (gut ordinär, nicht anomal).] Klassisch, nicht neu.
### Missionen R14b, R14b2, R15–R20: alle COMPLETED UNVERIFIED, kein neuer Satz. Negativbefund.
### deg.gp (Scratch, läuft): Primzahlen p≤4001, an denen ein Erzeuger von 389a1 im Formalgruppen-Level ≥2 liegt: 223, 419, 499 (je nur ein Punkt). Bezug: v_p(R_p/p²)>0-Kandidaten. Kein Schluss.
### Refuter KN∘MR (2026-12-11): Gesamturteil research. (1) confirmed 0.85 als Umformulierung; (2) confirmed mit Korrekturen 0.85; (3) KILL wie formuliert 0.8 → korrigiert oben; (4) research 0.7 → korrigiert oben. Vorgeschlagene Probe p=5/7 verletzt Owner-Regel „keine Numerik p<100“ → nicht ausgeführt.

## Zyklus 2026-12-11 (Nacht): Kurihara-Engine (Rust) + Zertifikate p≥101
### deg.gp-Analyse: 7,5 h CPU, letzte Ausgabe bei p=4001 (09:55); Ausgabe nur bei Treffern bzw. p≡0,1 mod 2000 (nächste Primzahl dieser Form >4001 nicht ≤ 20000 erreicht) → kein Manifest, Fortschritt unbestimmbar. Per PID beendet. Befund bis 4001: Ein-Punkt-Entartung bei 223, 419, 499; Zufallsmodell (2 Punkte, je Wkt. 1/p) erwartet ≈3,3 → beobachtet 3. Konsistent mit „keine Struktur“ (empirisch, n=1 Lauf).
### Kurihara-Engine `kurihara/` (Rust: src/kur.rs, ohne cargo per rustc gebaut, da parallel RustedDuck-cargo lief)
- manin.gp (PARI 2.17 /opt/sage/env/bin/gp-2.17): x⁺ auf P¹(Z/389), normiert F = x⁺Ω⁺ + …, Ω⁺=E.omega[1]; Werte ganz, ggT 1. Kalibrierung: Σ(5|a)x⁺(a/5) = 8 = √5·L(E⁽⁵⁾,1)/Ω⁺ (exakt). Kims Ω⁺ (über E(R), c_∞=2) unterscheidet sich um Faktor 2 → für p≥5 irrelevant.
- Kontrolle 1: x⁺(a/n) Rust vs PARI mseval, 187 Zufallsbrüche n≤10⁷: 187/187.
- Kontrolle 2: δ für Nicht-Kato-Paar (607·809, p=101) Rust vs PARI-Brute-Force: beide 57.
- Kontrolle 3 (negativ, Kim Prop 3.14, w=+1): δ_ℓ für einzelne Kato-Primzahl 15959, 36563 (p=101): 0, 0.
- Kato-Listen kato2.txt (p∈[101,200], ℓ<2·10⁶; strikt = E(F_ℓ)[p] zyklisch). Kleinste strikte Paarprodukte meist 10¹⁰–10¹¹ ⇒ O(n)-Summe nur für p=101 (5,8·10⁸) und p=139 (6,0·10⁸) billig.
### H-DET (Vorab, 2026-12-11): für strikte Kato-Paare und p mit Ш[p]=0: δ_{q1q2}≢0 ⇔ det M≢0, M_ij = Bild von P_j∈{(0,0),(−1,1)} in E(F_{q_i})/p. Richtung „δ≢0 ⇒ det≢0“ folgt aus Kim 1.10 (Kontrolle); „det≢0 ⇒ δ≢0“ ist der informative Teil. detm.gp: p=101: 105 Paare, 0 mit det≡0; p=139: 78 Paare, 1 mit det≡0 (6673·617717). Vorhersage für (15959,36563)@101 (det=4) und (6673,90073)@139 (det=35): δ≢0.
### Missions-Ursache: FruitStack prüft nur rechnerische Behauptungen („CHECK MAIN_THESIS NOT_COMPUTATIONAL UNKNOWN“); Missionen R3–R20 verlangten Beweise offener Thesen ⇒ strukturell immer UNVERIFIED. Zusätzlich enthielt R19-Text bereits zurückgenommene Aussagen (S-JOIN „zirkulär“, „einziges Ziel MT2“). Korrektur für künftige Verträge: nur prüfbare Rechen-/Lean-Artefakte als Auftrag; keine Thesenbeweise. Missionen sind als www-data blind für /root (bekannt) ⇒ Kurihara-Engine dort nicht nutzbar; keine neue Mission eingereicht.
### Z-101 (BEDINGT auf Kim Thm 1.10 + Serre-Surjektivität, beide EXTERN; Refuter: prototype 0.8 → nach Reproduktion s.u.)
**Ш(389a1)[101^∞] = 0.** δ^(1)_{15959·36563} ≡ 92 (η=11,2) bzw. 3 (η=13,2; Einheitsumskalierung) ≢ 0 mod 101. ord(δ^(1))=2: δ_1=[0]⁺=0 exakt, ν=1 durch Parität (w=+1, Kim Prop 3.14). Beide ℓ strikt (E(F_15959)≅Z/15756, E(F_36563)≅Z/36562, v_101=1) ⇒ Sel(Q,E[101]) ≅ (Z/101)² (Kim 1.10) = E(Q)/101 ⇒ Ш[101]=0 ⇒ Ш[101^∞]=0. Hypothesen: a_101=−4 (E(Q_101)[101]=0), Tam_389=1, Manin vakuos (Kim §1.4.1, semistabil), surj. via Serre (semistabil, keine Isogenie; EXTERN).
H-DET-Datenpunkt: det M=4≢0, δ≢0 (Vorhersage bestätigt).
Reproduce: `cd /root/BSD-001/kurihara && ./kur2 rawpair 101 15959 11 36563 2` → 92 (cert101.txt, 2026-12-11T16:21 +01:00; Erstlauf ./kur scan 101 1 → 92, 673 s). md5 manin.txt 5a27da25e3aaab4331949fd4874c775e, src/kur.rs bd01de66c140af7dd2dbdcd3f1e38237 (kur2 = optimierte Fassung: volle 389²-Tabelle, Threads). Toolchain: rustc stable (~/.rustup), PARI 2.17.3 (/opt/sage/env/bin/gp-2.17).
Literatur: Stein–Wuthrich (2013) deckt vermutlich ordinäre p<1000 ab (ungeprüft) ⇒ neue Methode, wahrscheinlich keine neue Tatsache.
### Z-139 (BEDINGT, gleiche Kette wie Z-101): δ^(1)_{6673·90073} ≡ 123 ≢ 0 mod 139 (η per kato.txt/prim). E(F_6673)≅Z/6672, E(F_90073)≅Z/90211 (zyklisch, v_139=1), a_139=16 ⇒ **Ш(389a1)[139^∞]=0**. H-DET: det=35≢0, δ≢0 (2/2 bestätigt). Reproduce: `cd kurihara && ./kur pair 139 6673 90073` (cert139.txt, Lauf mit kur, md5 wie Z-101).

## H-DET Global Closure (Auftrag 2026-12-11 abends)
### Satz K (Umkehrung, BEDINGT; eigene Herleitung, Refuter ausstehend): Hyp. Kim 1.10 bei p (p≥5, ρ̄ surj., E(Q_p)[p]=0, p∤Tam, Manin), IMC bei p (⇒ κ^{Kato,(1)} ≠ 0, primitiv; MR04 Thm 4.4.1: KS₁=KS₁^reg), Ш[p]=0, E(Q)_tors=0, n=q1q2 strikte Kato-Primzahlen, D_p(n)≢0 ⇒ δ^(1)_n ≢ 0.
Beweisskizze: (a) Sel(Q,E[p])=E(Q)/p, loc_n: Sel→⊕E(F_q)/p iso (D≠0, strikt). (b) Poitou–Tate: Bild von Sel_{rel n} in ⊕H¹(Q_q) maximal isotrop (dim 2) ⊇ ⊕H¹_f ⇒ = ⊕H¹_f ⇒ Sel_n (transversal an n) = Sel_{(n)strikt} = 0; Sel_{0,n} ⊆ Sel_n = 0. (c) n Kernknoten für F_can (relaxiert an p): dim H¹_{F_can(n)}(T/p)=1, primitives κ ⇒ κ_n Erzeuger ≠0 (MR04 Thm 4.4.1/Stark-Regulator). (d) Sel_n=0 ⇒ loc^s_p injektiv auf H¹_{F_can(n)} ⇒ loc^s_p κ_n ≠0 ⇒ p^t δ_n ≠0 mod p ⇒ δ^(1)_n ≠ 0 (Kim (5.2)).
Folgerung (keine Umformulierung, sondern Schranke): Für Ш[p]≠0 (endlich, ord=2) ist ∂^(2)≥1 (Kim 1.8(3)) ⇒ ALLE δ^(1)_{ν=2} ≡ 0, während D≠0-Paare existieren (Kummer+Chebotarev, s.u.). ⇒ „D≠0 ⇒ δ≠0“ bei p ⇔ Ш[p]=0 (unter IMC_p). Die globale Implikation für fast alle p IST (B); sie ist ohne Beweis von (B) nicht beweisbar. Gleichmäßige Existenz von D≠0-Paaren (Kummer/Ribet–Bashmakov: Gal(Q(E[p],p⁻¹E(Q))/Q(E[p])) = Hom(E(Q)/p,E[p]) für fast alle p, EXTERN; dann Chebotarev für Frobenius-Bedingungen strikter Kato-Primzahlen mit vorgeschriebenen Kummer-Bildern) ist daher nicht der Engpass.
### Satz S (Determinanten-/Plücker-Struktur, BEDINGT, Herleitung aus Burns–Sano 1612.06187 Prop 4.3 + MR04 Thm 4.4.1/MR16 Thm 12.4, EXTERN): κ_n = ±(∧_{q|n}φ^fs_q)(ε_n), ε Stark-System. In einem Kernknoten m ⊇ n sind alle δ_n (n|m) maximale Minoren EINER Matrix (Zeilen loc^s_p, φ_q, v_q) ⇒ Plücker-Relationen bei festem p. Mit Ш[p]=0 und globaler Reziprozität (Σ_v ⟨x,P_j⟩_v=0, p als „0-te Primzahl“ mit Koordinate π_p(P_j)∈E(Q_p)/p) folgt
  **δ^(1)_{q_iq_j} = μ_p · f_{q_i} f_{q_j} · Δ_{ij}²**,  Δ_ij = det der Reduktionskoordinaten (= D_p), f_q lokale Normierung, μ_p nur von p abhängig.
  Konsistenz: Mazur–Tate-Regulator, gemischte Komponente: det[[2x1y1, x1y2+x2y1],[·,2x2y2]] = −Δ². Also gemischte MT-Formel mod p.
### Vorab-Registrierung H-SQ (2026-12-11T16:40:46+01:00=2026-12-11T16:40:46+01:00): p=101, a,b,c,d = 15959, 36563, 212909, 546613 (Koordinaten detm_101.txt: (33,7),(9,51),(2,60),(84,99); Plücker der Δ geprüft: 0).
  X = Δ_acΔ_bd/(Δ_adΔ_bc) = 47·41/(53·34) ≡ 50. Vorhersage H-SQ: δ_acδ_bd/(δ_adδ_bc) ≡ X² = 76. Alternative H-LIN: ≡ 50. Nullhypothese (keine Struktur): gleichverteilt auf F_101^× (P(76 zufällig) ≈ 1%). Per-Primzahl-Normierungen (η, Sylow-Erzeuger) kürzen sich.
  Ergebnis → Schluss: 76 ⇒ H-SQ bestätigt (LR ≈ 100) ⇒ fixed-prime-Identität; 50 ⇒ lineare Form, Herleitung fehlerhaft; sonst ⇒ Satz S falsch/Implementierungsfehler, Herleitung prüfen. Lauf: kurihara/crq.sh → manifest_cr.tsv (n=1, deterministisch).
  Scope-Korrektur VOR Ergebnis (2026-12-11T16:42:05+01:00): Laplace-Vorzeichen der Paare nicht festgelegt ⇒ H-SQ sagt ±X² = {76, 25} voraus, H-LIN ±X = {50, 51}. Zufallstreffer-Wkt. je ≈2%. Symbolische Prüfung (sympy, /opt/sage/env/bin/python3): unter den Reziprozitätsrelationen gilt α1[s,v3] + Δ12[v2,v3] = 0 identisch, und D_ij·[s,v_k] = ±Δ_ij²·[v2,v3]/(−α1) für alle drei Paare (gemeinsamer Faktor).
### Refuter Satz K/S (2026-12-11): Satz K confirmed BEDINGT 0.85 (Korrektur: Zitat MR04 Thm 5.1.1(ii) wie Kim §6, nicht 4.4.1; Restrisiko: Definition von t in Kim Thm 3.11; Provenienz: im Kern bereits in Kims Beweis von Thm 1.10 enthalten → nicht neu). Folgerung „D≠0⇒δ≠0 bei p ⇔ Ш[p]=0“ bestätigt (Kim 1.8(6)); braucht Existenz strikter D≠0-Paare (Kummer/Chebotarev, EXTERN).
Satz S prototype 0.75. Korrekturen: (1) nicht durch α_i teilen — π_p(P_j) können beide verschwinden; Formel überlebt via Plücker/Hodge-Dualität [s,v_k] ∝ [v_i v_j]_A ∝ Δ_ij. (2) Vorzeichen zerlegbar ((−1)^{pos_i+pos_j}·const) ⇒ kürzen sich im Kreuzverhältnis; Ergebnis 25 = „Δ² mit Vorzeichenkonvention“. (3) MT-Gemischtkoeffizient +Δ² (Vorzeichen in μ). Provenienz ungesucht: Burns–Kurihara–Sano arXiv 1910.07404 vor Neuheitsbehauptung prüfen.

### Provenienz Satz S (2026-12-11, gelesen: BKS arXiv 1910.07404v2, S. 1–59 Auszüge)
- BKS formulieren Generalized Perrin-Riou (Conj. 1.1/2.12/4.9) und Refined Mazur–Tate (Conj. 2.19): N_{F/Q}(z_F) mod I^r = Boc_F(η^BSD) — KONJEKTURAL. Thm 1.13/7.6: BSD_p unter Ш endlich + IMC + GPR + R^Boc≠0.
- Eine explizite Aussage „Kurihara-Zahl δ_{q1q2} mod p = Einheit·Δ(q1,q2)²“ wurde in den gelesenen Seiten NICHT gefunden.
- Partition Satz S: Rahmen bekannt (MT87 gemischter Regulator, BKS Conj. 2.19, Burns–Sano Stark-Systeme Prop. 4.3 Plücker); explizite Δ²-Form: keine Vorarbeit gefunden (Suchlog: 1910.07404, 1612.06187, 2203.12159, 2310.20678); ungesucht: BKS „II“ (Mazur–Tate-Teil), Kataoka, Sakamoto.

### Vorregistrierung Negativkontrolle det=0 (2026-12-11T16:48:10+01:00)
Paar p=139, n=6673·617717 (strict, Δ=0 laut detm_139.txt). Vorhersage (Kim Thm 1.10 kontraponiert UND Satz S): δ_n ≡ 0 mod 139. δ≠0 ⇒ Satz S WIDERLEGT bzw. Engine-/Koordinatenfehler (dann detm_139-Koordinaten prüfen). n=1 Lauf (deterministische exakte Rechnung; Wiederholung nur mit zweitem η). Start nach Ende crq.sh (CPU-Budget).

### DetSq Lean (2026-12-11T16:50:20+01:00): BEWIESEN
lake build BSD001.DetSq erfolgreich (Lean 4.35.0, 425 s), 0 sorry; #print axioms für mixed_regulator, plucker, reciprocity_elim: nur [propext, Quot.sound]. Algebraischer Kern von Satz S (gemischter Regulator = −Δ², Plücker, Reziprozitäts-Elimination) formal; Satz S selbst bleibt BEDINGT (arithmetische Eingaben EXTERN).

### Refuter Z-139 (2026-12-11T16:50:53+01:00): confirmed BEDINGT, 0.88
- Strict-Kato-Bedingungen, Kim-Hypothesen (a_139=16, nicht anomal, Isogenieklasse trivial, c_389=1) mit gp-2.17 nachgeprüft; Surjektivität via Serre (EXTERN).
- ord(δ)=2 auch ohne Parität: Rang 2 unbedingt ⇒ Korang ≥2; δ^(2)≠0 ⇒ ord ≤2.
- Provenienzlücke: cert139 mit Binary kur (16:01) erzeugt, Quelle danach geändert; ~~Reproduce "md5 wie Z-101"~~ (Korrektur 2026-12-11): reproduziert mit aktueller Quelle via `./kur2 rawpair 139 6673 4722 90073 9927` (η'=η^7, η^5): vorhergesagt 123·35⁻¹ ≡ 75, gemessen **75** (kurihara/cert139_eta2.txt). Gilt auch als η-Skalierungstest der Engine.
- Residuum: Kim Thm 1.10/§1.4.3 nicht zeilengenau gegen delta2() in src/kur.rs abgeglichen.

### Z-181 (2026-12-11T17:02:13+01:00): δ_{36563·468067} ≡ 133 mod 181 (kur2, 2098 s, manifest.tsv). Vorhersage det≠0 ⇒ δ≠0 (Satz S/H-DET, det=163) eingetroffen. ⇒ Ш(389a1)[181^∞]=0, BEDINGT wie Z-101/139; Refuter/η-Zweitlauf ausstehend.

### Z-157 (2026-12-11T17:48:14+01:00): δ_{150721·159199} ≡ 92 mod 157 (kur2, 2771 s, manifest.tsv). det=66≠0, Vorhersage δ≠0 eingetroffen ⇒ Ш(389a1)[157^∞]=0, BEDINGT (Kim 1.10 + Serre); η-Zweitlauf ausstehend.

### H-SQ Ergebnis (2026-12-11T18:29:54+01:00): CONFIRMED (vorregistriert), Konfidenz 0.8
Messung (kurihara/manifest_cr.tsv, kur2): δ_ac=40, δ_bd=61, δ_ad=68, δ_bc=96 (a,b,c,d = 15959, 36563, 212909, 546613; p=101).
δ_acδ_bd/(δ_adδ_bc) ≡ **76** mod 101 = X² (X=Δ_acΔ_bd/(Δ_adΔ_bc)=50). Vorhersage H-SQ {76,25} getroffen, H-LIN {50,51} FALSIFIZIERT.
Eichinvarianz: jede Primzahl erscheint je einmal in Zähler und Nenner ⇒ Wahl von η (546613: prim()-Fallback, nicht in kato.txt) und Sylow-Generator kürzt sich; Test hängt nur an Satz S.
Herleitung: Zufallstreffer-Wkt. ≈ 2/100 ⇒ LR ≈ 50 gegenüber „keine Struktur“; Prior Satz S ≈ 0.4 (refuter prototype 0.75 an der Herleitung, aber Vorzeichen/Normierung unsicher) ⇒ Posterior ≈ 0.97 für „quadratische Form trifft bei p=101“; heruntergesetzt auf 0.8, da n=1 Kreuzverhältnis an EINEM p (fixed-prime Evidenz, kein Beweis) und Satz S BEDINGT auf EXTERN-Eingaben bleibt.
Status Satz S: BEDINGT (Herleitung) + empirische Evidenz p=101. Nächster Probe: zweites Kreuzverhältnis bei anderem p (z.B. 139 mit 4 strict Primzahlen aus detm_139.txt).

### Z-131 (2026-12-11T18:34:40+01:00): δ_{67073·367849} ≡ 9 mod 131 (kur2, 2789 s, manifest.tsv). det=20≠0, Vorhersage δ≠0 eingetroffen ⇒ Ш(389a1)[131^∞]=0, BEDINGT (Kim 1.10 + Serre); η-Zweitlauf ausstehend.

### Negativkontrolle det=0 (2026-12-11T18:40:19+01:00): CONFIRMED
δ_{6673·617717} ≡ **0** mod 139 (kur2, 615 s, kurihara/manifest_neg.tsv), wie vorregistriert. Zufallstreffer 1/139 ⇒ LR ≈ 139. Bestätigt Engine + Koordinaten aus detm_139.txt; logisch bereits durch Kim 1.10 (δ≠0 ⇒ Reduktionsabbildung iso ⇒ det≠0) erzwungen, daher keine eigenständige Evidenz für Satz S über die Vorwärtsrichtung hinaus. H-DET-Landschaft jetzt: 6 det≠0-Paare alle δ≠0 (p=101,131,139,157,181 + 607·809-Kontrolle), 1 det=0-Paar δ=0.

### Vorregistrierung H-SQ-2 bei p=139 (2026-12-11T18:48:15+01:00)
Zweites Primzahl-Niveau (Test auf p-Unabhängigkeit der quadratischen Form). a,b,c,d = 6673, 90073, 444523, 450083 (alle strict, detm_139.txt). Δ_ac=120, Δ_bd=8, Δ_ad=1, Δ_bc=18 (alle ≠0). X=7.
Vorhersage H-SQ: δ_acδ_bd/(δ_adδ_bc) ∈ {49, 90} (±X²); H-LIN: {7, 132}; sonst: Implementierungsfehler oder Satz S falsch. Zufallstreffer ≈ 2/138. n=1 (exakte deterministische Rechnung). Lauf: kurihara/crq139.sh → manifest_cr139.tsv.

## Globaler rationaler Abstieg von μ_p (2026-12-11T19:53:21+01:00)
### Befund N (Normierung, p=101): kanonische zahme Normierung gefunden
Definition (kurihara/tame.gp): für strict Kato-Primzahl ℓ sei S Erzeuger von E(F_ℓ)[p] (wie detm.gp), G mit (m/p)G=S, c_ℓ := log_η(t_p(S,G)) mod p (t_p Tate-Paarung, PARI elltatepairing; η = in kur2 verwendete Primitivwurzel). Koordinaten x(P_j) wie detm.gp. Diese Größe ist eichinvariant: G→sG ⇒ x→x/s, c→s²c; η→η^k ⇒ c→c/k wie die δ-Gewichte.
Messung: μ⁰_ij := δ_ij/(c_i c_j Δ_ij²) mod 101 für ALLE 5 berechneten Paare (15959·36563, 15959·212909, 36563·546613, 15959·546613, 36563·212909) = **2, 2, 2, 2, 2**. c wurden unabhängig berechnet, nicht angepasst ⇒ 4 unabhängige Prüfungen, Zufallswkt. ≈ 101⁻⁴. Varianten mit (m/p)^{±1}-Faktor oder ohne c: nicht konstant (FALSIFIZIERT).
⇒ empirisch: δ_ij ≡ 2·c_i c_j Δ_ij² (mod 101), d.h. μ_101 = 2 in kanonischer Normierung. Erwartung nach Mazur–Tate (Tan-Form, vgl. Jaswal Q.5.5): μ = ±(Normierungsfaktor)·#Ш·Tam/#tors² = ±2^k·1 für 389a1.
### Vorregistrierung H-M2 (vor Rechnung): μ⁰_p ≡ 2 mod p für die Zertifikatspaare p=131,139,157,181 (und 103 falls fertig). Alternativen: −2 (Vorzeichen p-abhängig) ⇒ teilweise; sonstiger Wert ⇒ H-M2 FALSIFIZIERT bei diesem p. Zufallstreffer je p ≈ 1/p. Dies ist ein Falsifikationstest einer festen vorhergesagten Zahl, KEINE CRT-Rekonstruktion; ein Bestehen ist Evidenz, kein Beweis der p-Unabhängigkeit.
### H-M2 Ergebnis (2026-12-11T19:54:26+01:00): CONFIRMED an allen 5 Primzahlen (Evidenz, kein Beweis)
μ⁰_p = δ/(c_1 c_2 Δ²) mod p: p=101 → 2 (5 Paare), 131 → 2, 139 → 2, 157 → 2, 181 → 2. Skript /tmp/…/tall2.gp ⇒ kurihara/tame_check.gp. Erzeuger in PARI ellgroup sind pro Aufruf zufällig: zwei Läufe bei p=139 mit verschiedenen S,G (c=113,120 bzw. 77,55; D=6 bzw. 45) ergeben beide 2 ⇒ Eichinvarianz empirisch bestätigt. Anmerkung: Δ aus detm_*.txt (andere Erzeuger) ist nur zusammen mit c aus DEMSELBEN Lauf sinnvoll; ~~det=35 (p=139) als Invariante~~ (Korrektur 2026-12-11): Δ allein ist nicht eichinvariant, nur Δ≠0 ist es.
Zufallswkt. ≈ 101⁻⁵·131⁻¹·139⁻¹·157⁻¹·181⁻¹ < 10⁻¹⁹. Wert passt zu M = c_∞(E)·#Ш_an·Tam/#E(Q)²_tors = 2·1·1/1 (389a1: Δ_E=389>0 ⇒ c_∞=2; vgl. Jaswal Remark 5.4/Question 5.5 mit Faktor c_∞).
Status: empirische Evidenz für das Gesetz μ_p ≡ 2 (p-unabhängig); KEIN Beweis (keine CRT-Folgerung, nur Falsifikationstest einer vorhergesagten festen Zahl).

### FruitStack R21/R22 (2026-12-11T19:55:16+01:00): FEHLGESCHLAGEN (negativer Befund)
R21 (konkretes Rechenergebnis δ mod 101 für 15959·36563 und Kontrolle 607·809) lieferte "0, 0" — falsch (wahr: 92 bzw. 57, zweifach reproduziert). Verifikator: COMPLETED UNVERIFIED, 0 Belege. R22 (Zitatprüfung MR04) ohne einen einzigen geprüften Beleg. Ursache (Hypothese, discovery): Missionsläufe haben keine Rechenumgebung (PARI/Rust) und keinen Zugriff auf /root (www-data) ⇒ erfinden Zahlen. Nächster Probe: in einer Mission `gp --version` und `ls /root/BSD-001` ausgeben lassen. Bis dahin keine weiteren Rechenmissionen (DO-NOT-RE-ATTACK ohne Infrastrukturfix).

### R8 — Globaler Abstieg von μ_p: Struktur und präzise Obstruktion (Herleitung, Stand 2026-12-11)
Quellen gelesen (ZITAT): Jaswal, Zenodo 10.5281/zenodo.24993588 (9.12.2026), Thm 1.1, Cor 1.4, Rem 5.4, Question 5.5, Beweisskizze §1; BKS arXiv 2103.11535 Thm 1.1, Cor 1.2, Conj 2.3, Rem 2.7–2.8, Lemma 5.5, §5.6.
**Drei Verpflichtungen (Nutzertabelle) — Status:**
1. Unabhängigkeit von Hilfsprimzahlen (fixes p): Satz S, BEDINGT (Ш[p]=0 + Kim-Fitting). Jaswals Lemma 5.1/Prop 5.2 („eine Konstante für alle Konduktoren“ via zweiter Konduktor und Fitting-Ideal zweier zyklischer Moduln) ist der CM-Analogbeweis — Übertragung auf Kato/Kim-Setting: OFFEN (Hypothese H-J: Beweis überträgt sich mit Kim Thm 1.8 statt Kataoka; nächster Schritt: Lemma 5.1 für R=F_p[G_q×G_ℓ] nachrechnen).
2. Kanonische Normierung: GEFUNDEN (Befund N): c_ℓ = log_η t_p(S,G) (Tate-Paarung). Eichinvarianz: Lean BSD001/Gauge.lean (Build läuft). Theoretische Identifikation mit der Mazur–Tate-Paarung ⟨,⟩_F: BKS 2103.11535 §5.3 zitieren Burns–Macias Castillo [3, Th. 10.3] (Bockstein = MT-Paarung) — EXTERN, Abgleich der Tate-Paarungsform: OFFEN.
3. p-Unabhängigkeit μ_p ≡ M: empirisch M=2 an 5 Primzahlen (H-M2). Beweis: OFFEN. Präzise Obstruktion siehe unten.
**Satz O (Reduktion, Herleitung):** Für 389a1, admissible p (Hypothesis 2.2 BKS) und n=q1q2 strict: In kanonischer Normierung ist μ_p ≡ M mod p mit M = (−1)^{ν(n)} c_∞·L^alg_S-Faktor ⇔ die p-Komponente der Mazur–Tate-Vermutung (BKS Conj 2.3, Leitterm, r=2) für F = Teilkörper vom p-Grad in Q(ζ_n)^+ (gemischter Koeffizient von I²/I³ ≅ F_{q1}^×⊗F_{q2}^× ⊗ F_p). Grund: Kurihara-Gewicht log_{η1}·log_{η2} ist genau die Projektion I²/I³ → F_p auf den gemischten Koeffizienten; MT-Regulator-Mischkoeffizient = −c1c2Δ² (Lean DetSq.mixed_regulator).
**Obstruktion (präzise):** Alle bekannten Methoden (Kato-ES, Kim, Kataoka, Ota, Jaswal) bestimmen θ_n nur als Erzeuger eines Fitting-Ideals in Z_p[G], d.h. bis auf eine Einheit u_p ∈ Z_p[G]^× — für den Mischkoeffizienten bis auf u_p ∈ F_p^×, und zwar für jedes p separat. Genau diese Einheit ist μ_p/M. Der Abstieg verlangt eine Gleichheit von ELEMENTEN, nicht von Idealen. BKS Thm 1.1/4.1: Element-Gleichheit folgt aus (d) BSD über Q + (e) GPR (algebraisch, Conj 3.4) bei p. Im Rang 1 liefert JSW (Jetchev–Skinner–Wan) die globale rationale Zahl u = L^an_S/L^alg_S und Büyükboduk GPR ⇒ MT bis auf u (Cor 1.2) — DAS ist der bekannte globale rationale Abstiegsmechanismus, und er existiert nur in Rang 1 (Gross–Zagier/Kolyvagin + Perrin-Riou-Vermutung bewiesen). Für Rang 2 fehlt: (G) GPR = „p-adische Beilinson-Formel im Rang 2“ (BKS 1910.07404 Cor 1.10: L_p^{(2)} ~ L''(E,1)/(Ω R_∞)·R_p). Kein Gross–Zagier-Analogon für L'' ist bekannt.
**Härtebeleg:** Ein Beweis von μ_p ≡ M ≠ 0 für alle p ∉ T (T endlich) impliziert via Satz K Ш(389a1)[p]=0 für fast alle p. Für KEINE Kurve analytischen Rangs ≥2 ist das bekannt: Jaswal Cor 1.4(iv) lässt genau dies für E_34 offen („Ш(E34)=0 iff C_{34,p}≠0 for every prime p > 840,000“), BKS 2103.11535 §1: Leitterm-Komponente für r>0 „stubbornly mysterious … no theoretical evidence“ außer r=1.
**Konsequenz für R8:** (B) ⇐ [GPR(389a1, p) für fast alle p] (BEDINGT, Kette: GPR ⇒ (BKS Thm 4.1, braucht zusätzlich BSD-Konstante; ohne BSD: Version mit L^an, Hypothese H-AN) ⇒ MT_p ⇒ μ_p = M_an mod p ⇒ μ_p≠0 für p∤Zähler(M_an) ⇒ Ш[p]=0). Offene Unterhypothese H-AN: BKS Thm 4.1 gilt mit L^an statt L^alg ohne BSD-Annahme (Lemma 5.5 benutzt nur η^alg-Definition; Ersatz durch analytisches η^BSD aus 1910.07404 Def 2.4). Prüfung: Lemma 5.5 mit η^BSD nachrechnen.
**Nicht anwendbar (Suchlog):** PNP-„integrale Rekonstruktion“ = Rekonstruktion aus Residuen (vom Owner für diesen Zweck ausgeschlossen, CRT); YM-Komplementkontrolle: kein Analogon einer Einheitenfixierung gefunden. Alpöge-Material (REFERENCE_ONLY): Durchschnittsaussagen über Familien, nicht einzelne Kurven — keine Einheitenfixierung.

### Vorregistrierung H-M2-out-of-sample (2026-12-11T19:56:00+01:00), vor Vorliegen der δ-Werte
Für die 4 laufenden Paare bei p=139 (6673·444523, 90073·450083, 6673·450083, 90073·444523; crq139.sh) und das p=103-Zertifikat (147703·172217, η 5,3): Vorhersage μ⁰ = δ/(c1c2Δ²) ≡ 2 mod p für JEDES Paar (nicht nur Kreuzverhältnis). Abweichung bei einem Paar ⇒ H-M2 bzw. Normierung N FALSIFIZIERT (dann Δ-/η-Konsistenz prüfen).
### Provenienz Befund N/H-M2: bekannt — MT-Leitterm-Vermutung (MT87 Conj 4; BKS 2103.11535 Conj 2.3), numerische Evidenz bisher nur r=1 (BKS 2021 §1, Portillo-Bobadilla) und r=2 CM bei kleinen p (Jaswal 2026 Rem 5.4, nicht zertifiziert). Keine Vorarbeit gefunden für: r=2 Nicht-CM, Kato-/Kurihara-Primzahlen (E(F_q)[p]≠0), p>100, exakte Rechnung (Suchlog: 1910.07404, 2103.11535, 2203.12159, 2310.20678, 1612.06187, Jaswal 2026). Ungesucht: Ota 2018 (Amer. J. Math.) Numerik, Kurihara [46] §5.3.

### Refuter H-M2 (2026-12-11T19:56:18+01:00): confirmed (Evidenz, auf getestete p beschränkt), 0.93
Nicht zirkulär (tame.gp liest δ nie); Negativkontrollen δ+1 → 75,101,13; fremdes δ → 15; η-Tausch bei festem δ → exakt 2·k1k2 (Eichgesetz). Residuen: Absolutnormierung (ω1 vs Ω_E, Vorzeichen Tate-Paarung) nicht hergeleitet ⇒ „2 = c_∞·L^alg“ ist konsistente Übereinstimmung, keine Ableitung; p-Unabhängigkeit OFFEN.
### Out-of-sample (vorregistriert) (2026-12-11T19:56:18+01:00): μ⁰=2 bestätigt
- p=103: tame.gp für nicht-zyklisches E(F_q) gepatcht (G := (m/p)⁻¹·S, E(F_147703) ≅ Z/73748×Z/2); δ=21 ⇒ μ⁰ = **2**.
- p=139, 6673·444523: δ=1 ⇒ μ⁰ = **2** (Refuter-Rechnung).
Stand: μ⁰=2 an p ∈ {101,103,131,139,157,181}, 11 Paare, 0 Abweichungen.

## Zweite Hilfsprimzahl-Familie: zulässige Konduktoren q (p ∤ #E(F_q)), BKS-Hyp. 2.2(iii)/Ota/Jaswal-Setting
### Vorregistrierung H-ADM (2026-12-11T20:02:30+01:00)
Setup: p∈{101,103,131}, zulässige q: q≡1 mod p, p∤#E(F_q), q∤389. θ_q = Σ_a [a/q]^+ σ_a; t=σ_g−1 (g=kleinste Primitivwurzel mod q); M_k = Koeffizient von t^k (Engine kur3 adm, Quelle src/kur.rs, Rust). Zahme MT-Paarung nach Jaswal Def. 4.1, übertragen auf Q: h_q(X) = log_g(Ψ_p(Y)/d_X) mod p, pY=X in E(Q_q) (Y via E(F_q)), d_X = Nenner (x=a/d²); B(X,Z)=h(X+Z)−h(X)−h(Z); Regulator R_q = det B(P_i,P_j). (adm.gp, PARI)
Vorhersagen: (a) M0=M1=0 für alle q (Ota Thm 1.2, Ordnung ≥2). (b) Quadratik-Kontrolle h(2X)=4h(X) (sonst Normierung von d_X falsch ⇒ erst korrigieren, nicht interpretieren). (c) K_q := M2/(#E(F_q)·R_q) ist bei festem p konstant in q (nicht-CM-Analogon von Jaswal Thm 1.1(i)). (d) K_p ist p-unabhängig (fester Wert, an p=101 abgelesen, an 103/131 out-of-sample geprüft). (e) Familienvergleich: K = ±2^j·μ (μ=2) für kleines j (Normierungsfaktoren 1/4 aus Bilinearisierung, c_∞).
Ausgang → Schluss: (c) falsch ⇒ Übertragung der Normierung/Def. 4.1 auf Q fehlerhaft oder MT-Form falsch; (c) wahr,(d) falsch ⇒ Konstante p-abhängig (gegen MT); alles wahr ⇒ zweite unabhängige Familie bestätigt dieselbe p-unabhängige Konstante (Evidenz, kein Beweis). n: alle zulässigen q < 30p (≥ 5 je p).
### H-ADM Ergebnis (2026-12-11T20:03:30+01:00): (a)–(e) CONFIRMED (Evidenz)
Daten: kurihara/adm_reg.txt (PARI adm.gp, md5 d8fa7b72…), adm_theta.txt (Rust kur3 adm, src/kur3.rs md5 7be1087a…; Engine-Kontrollen check 187/187, 607·809→57 unverändert), adm_join.txt.
(a) M0=M1=0 bei allen 23 q. (b) h(2P1)=4h(P1) bei allen 23 q (Quadratik bestätigt ⇒ Def.-4.1-Übertragung mit d_X^1 konsistent). (c) K_q = M2/(#E(F_q)·R_q): p=101: 7/7 q → 99 ≡ −2; p=103: 7/7 → 101 ≡ −2; p=131: 8/8 → 129 ≡ −2. (Negativkontrolle) p=103, q=1031: R=0 ⇒ M2=0 vorhergesagt, gemessen 0.
(d) p-unabhängig: K ≡ −2 an allen drei p. (e) Familienvergleich: Kato-Paare (ν=2): μ=+2; zulässige q (ν=1): K=−2 ⇒ gemeinsames Gesetz
  **θ_n ≡ (−1)^{ν(n)}·2·Reg_MT(n) mod I^{3} (gemischter/quadratischer Koeffizient), 2 = c_∞·#Ш_an·Tam/#tors²**
  — exakt die Form der Mazur–Tate-Vermutung (BKS 2103.11535 Conj 2.3: (−1)^{ν(m)} L^alg_S R_F) in Darmons division-freier Form (8) für Kato-Primzahlen.
Zufallswkt. (c)+(d): ≈ ∏ p^{-(#q)} < 10^{-40}. Status: empirische Evidenz für p-unabhängige Konstante in BEIDEN Hilfsprimzahl-Familien; KEIN Beweis.
### Auflösung der Inkompatibilität BKS Hyp. 2.2(iii) ↔ Kolyvagin-Primzahlen (Herleitung)
BKS benötigen p∤#E(F_ℓ) nur, um Eul_{F/Q,N} invertierbar zu machen und zwischen Darmons Form (8) θ = (−1)^ν #Ш·J_S·R_S und Conj 2.3 (Division durch ∏#E(F_ℓ)) zu wechseln (BKS Rem 2.7, Gl. (9)). Für Kolyvagin-ℓ ist ∏#E(F_ℓ) ≡ 0 mod p (singulärer lokaler Beitrag) und Conj 2.3 entartet (0·∞); Form (8) ist division-frei und bleibt sinnvoll: J_S = #coker(E(Q)→⊕E(F_ℓ)) trägt Δ (Δ≠0 ⇔ p∤J_S-Anteil), R_S die zahmen Paarungen c_ℓ. Das ist die Struktur der YM-T072-Methode (Division durch Heben der Unbekannten entfernen; am singulären Stratum Zusatzbedingung). Befund N (μ=2, Δ², c_ℓ) ist die p-Komponente von (8) für Kato-Paare; H-ADM die von Conj 2.3 für zulässige q. Provenienz: Darmon 1994 Conj 2.4 (bekannt); numerische Bestätigung beider Familien mit gleicher Konstante bei r=2 nicht-CM: keine Vorarbeit gefunden (Suchlog wie oben).
### ZITAT Härte (Jaswal 2026, §1): „No curve of analytic rank at least two is known to have finite Ш, and for none is Ш[p] known to vanish for infinitely many primes p.“
### Refuter H-ADM (2026-12-11T20:05:46+01:00): confirmed (empirisch), 0.97
Reproduktion exakt; Negativkontrollen: gemischtes manin.txt ⇒ M0,M1≠0, K zufällig; ψ_5 statt ψ_p ⇒ K zufällig. Eichgesetz g→g^u: M2'=u⁻²M2 (23/23), R'=u⁻²R, K'=−2. Bilinearität (4 Identitäten) an 23/23 q. Out-of-sample vom Refuter: p=101 (q>5657), 107, 109, 113, 137 (107,137 neu): 53/53 q mit M0=M1=0 und K=−2.
Residuen: h = MT-Paarung nur bis auf universelle Konstante nicht bewiesen; R=0⇒M2=0 nur 1 Fall; Kato-Hälfte und Lesart 2=c_∞·L^alg vom Refuter nicht nachgeprüft. Korrektur: ~~md5 d8fa7b72 = adm_reg.txt~~ → das ist adm.gp; adm_reg.txt md5 6846c60d6336….
Gesamtstand H-M2 + H-ADM: Konstante ±2 an p ∈ {101,103,107,109,113,131,137,139,157,181}, 11 Kato-Paare + 75 zulässige q, 0 Abweichungen.

## Global Divisibility Budget — Stand 2026-12-11 (Abend)
### ~~Satz Λ (Konstanz über Konduktoren, non-CM): BEDINGT auf ZITAT BKS 2103.11535 §5 (gelesen)~~ [KORREKTUR 2026-12-11: nur für BKS-zulässige Konduktoren (p ∤ #E(F_ℓ) für ℓ|m); NICHT für Kurihara-/Kolyvagin-Paare, siehe Abschnitt „Audit H-R10-A2“]
Für p mit BKS Hyp. 2.2 (insb. (iii) p∤6mN·Tam·∏_{ℓ|pmN}#E_ns(F_ℓ), (iv) surjektiv) und #G p-Potenz gilt nach Cor 5.3 + Prop 5.4(ii) (Gl. (27)), OHNE Endlichkeit von Ш:
  θ_{F,S} ≡ Reg_F(λ_p·x⊗x) mod I^{r+1}, λ_p·x⊗x := π_{Q,f}(φ_Q(z_Q)),
z_Q = Kato-Zeta-Element über Q im Determinantenmodul (Kataoka Lemma 4.2). λ_p hängt NICHT von F ab. ⇒ Nicht-CM-Analogon von Jaswal Thm 1.1(i) („eine Konstante pro p“) ist für zulässige Konduktoren bereits in BKS enthalten (Stark-/Kolyvagin-Systeme statt Jaswals Lemma 5.1). Mit (10): θ_{F,S} = m⁻¹∏_{ℓ|N}(#E_ns(F_ℓ)/ℓ)θ_{F,m}; für 389a1: Faktor 388/389·q⁻¹ ≡ 388/389 (q≡1). Unsere Messung K≡−2 ⇔ λ_p ≡ (−1)·L^alg·(Periodenfaktor 2 = Ω⁺_BKS/ω1) ⇔ z_Q ≡ η^alg in dieser Projektion, an 8 p (101,103,107,109,113,131,137 + Kato-Familie 139,157,181).
Konsequenz: Die EINZIGE p-abhängige Unbekannte ist λ_p (Q-Ebene). (B) ⇔ λ_p ≢ 0 mod p für fast alle p (mit Jaswal-Cor-1.4(i)-Analogon: λ_p Einheit ⇔ Ш[p]=0, EXTERN via Kim/Kurihara-Fitting; Lücke: für zulässige q nachzuweisen — OFFEN, H-J2).
### Präzise Obstruktion (Herleitung): z_Q = M·η^alg (mod p) für fast alle p = algebraische GPR auf Q-Ebene (BKS Conj 3.4 / Prop 4.4), Rang 2. Bekannt nur für r=1 bis auf rationale Einheit u (BKS Cor 1.2 via JSW + Büyükboduk).
### Alpöge-VWin (Korpus /root/fruits/research/RH-2026-ALPOEGE, REFERENCE_ONLY, nicht kernel-geprüft, 17 Mio. Zeilen): Struktur gelesen
- Def. (ExistsPageN.lean): VVle E t B :⇔ Sha(Q_l/Z_l(−e)) endlich für 0<e<t und ∀S: Σ_{l∈S} log l · Σ_{e<t} len Sha¹(Q_l/Z_l(−e)) ≤ B; VWin := ∀ψ, VWinAt ψ 401 (Zahlkörper = Teilkörper von Q(ζ_N) zu Charakterboxen).
- Kette (statisch): Main.everyCharacter ← every_character_of_literature_of_vWin ⟨…⟩ (One.vwin_of_row h) ← Row0b (Galois-lokal-global, „literature“-Eingaben als In-Repo-Definitionen; Audit: semantische Prüfung OFFEN). Mechanismus der Länge: VFormula (Statement.lean) = Poitou–Tate-Euler-Charakteristik: VLen + len H⁰ = shaLen + Σ lokale H⁰ ⇒ len Sha¹(Q_l/Z_l(−e)) ≤ len H²(O_F[1/l], Z_l(e+1)) + len H⁰.
- Unabhängiger arithmetischer Grund (Literatur, nicht aus Korpus verifiziert): H²(Z_l(e+1)) endlich, ∏_l #H² = |w_{e+1}(F)·ζ_F(−e)| (Lichtenbaum/eTNC für abelsche F: Burns–Greither, Huber–Kings; Main Conj. Mazur–Wiles) — EINE rationale Zahl (Siegel–Klingen) kontrolliert alle l. Das Budget ist log dieser Zahl.
- Übertragung auf E[p], T_pE: SCHEITERT an drei benannten Stellen: (T1) H²(Z_Σ, T_pE) hat Z_p-Rang ≥ rk H¹ − 1 = 1 (Euler-Charakteristik, eine reelle Stelle) ⇒ unendliche Länge, kein Budget aus H² allein; nur H²_tors relevant, dessen Größe genau BSD_p ist (BKS 1910.07404 Prop 2.6). (T2) Keine a-priori-Rationalität: L''(E,1)/(Ω R_∞) ist nicht als rational bekannt (für Tate-Twists liefert Siegel–Klingen ζ_F(−e)∈Q). (T3) Das globale Element (zyklotomische Einheiten/Beilinson-Elemente ↔ Kato z_Q) existiert, aber seine Identifikation mit η^alg ist im Rang 2 die GPR. ⇒ Tate-Twists ≠ elliptisches Motiv; DO-NOT-RE-ATTACK: VWin direkt auf E übertragen.
### Lean BSD001/Budget.lean (abstraktes Budget-Prinzip): Ist d_p ≤ v_p(N) für EIN N≠0 an allen p∈F, so Σ d_p log p ≤ log N, gleichmäßig in F. Bedeutung: Ein B_E wie gefordert folgt genau dann aus lokalen Daten, wenn ein globales N existiert; Kandidat N = Zähler(M)=2 ⇔ λ_p ≡ M. (Build-Status siehe unten.)
### PNP/YM-Bezüge (gelesen, Status ehrlich): YM-T072 (division-frei durch Heben der Unbekannten; Zusatzbedingung am singulären Stratum) ↔ Darmon-Form (8) für Kolyvagin-ℓ (verwendet, s.o.). PNP-T315 (Elimination ∃x ⇔ Produktbedingungen) ↔ Δ²-Elimination (Lean DetSq.reciprocity_elim; bereits verwendet). PNP-T222 (lokale Schrittbudgets ⇒ exakte Invariante) ↔ Budget.lean: liefert die Form, nicht die globale Zahl. PNP-T271, YM-T063: kein arithmetischer Transfer gefunden (Suchlog: Lesen der Sätze; kein Gegenstück zu Fitting-Einheiten).

### Lean-Abschluss Budget/Gauge — 2026-12-11 20:12
- `lake build BSD001.Budget BSD001.Gauge` (Lean 4.35.0, /opt/lean/lean-4.35.0-linux): Build completed successfully (9048 jobs).
- `#print axioms`: BSD001.budget, BSD001.prod_pow_dvd_of_le, BSD001.gauge_generator, BSD001.gauge_eta → nur [propext, Classical.choice, Quot.sound]; `grep -c sorry` = 0 in beiden Dateien.
- Status: **BEWIESEN** (abstrakte Form). Inhalt: Aus d_p ≤ v_p(N) für ein festes N≠0 folgt Σ_{p∈F} d_p log p ≤ log N für jedes endliche F. Das ist die Form des Budgets, nicht seine Existenz: ein globales N_E mit dim Ш(E)[p] ≤ v_p(N_E) ist OFFEN und äquivalent zu |Ш(E)| < ∞ (für dim: Ш[p]≠0 nur für p | N_E).
- Reproduce: `cd /root/BSD-001/lean && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake build BSD001.Budget BSD001.Gauge && lake env lean <ax.lean mit #print axioms BSD001.budget …>`.

### FruitStack R23 (Infrastruktur-Diagnose) — 2026-12-11 20:09
- Mission a408a78d-9eec-5bbe-8c89-efd766fe471f: COMPLETED UNVERIFIED, Antwort wörtlich `NO_EXECUTION`, CHECK NOT_CHECKABLE (missions/out-r23.txt).
- Befund (verified): FruitStack-Missionen haben in diesem Pfad keine Shell/kein gp/keinen Zugriff auf /root/BSD-001. R21-Ausgabe „0, 0“ (wahr 92, 57) war daher halluziniert, nicht gerechnet. Konfidenz 0.85 (LR: ehrliches NO_EXECUTION ist unter „kein Executor“ viel wahrscheinlicher als unter „Executor vorhanden“; Residuum: anderes Ausführungsprofil könnte Werkzeuge haben).
- Konsequenz: FruitStack nur für Literatur/Argumentprüfung nutzen; jede Rechnung lokal (Rust/gp) mit Reproduce-Block. Rechenergebnisse aus Missionen: DO-NOT-USE ohne lokale Reproduktion.

### Owner-Vorschlag „Polynomrelation statt rationaler Zahl“ — 2026-12-11
- Elementare Implikation BEWIESEN in Lean: `BSD001.poly_root_zero` (P∈ℤ[X], P(0)≡0 mod p ⇒ p | a₀) und `BSD001.pencil_zero` (det(A−0·B)≡0 mod p ⇒ p | det A); lean/BSD001/Pencil.lean, Achsen nur propext/Classical.choice/Quot.sound, 0 sorry.
- Analyse (bewiesene elementare Fakten, Hand-Herleitung):
  (a) Echte Abschwächung im Ziel: Für p ∤ disc·lc(P) gilt P(μ_p)≡0 genau dann, wenn μ_p = α mod 𝔭 für eine Wurzel α und ein Primideal 𝔭|p vom Grad 1 („algebraischer statt rationaler Abstieg“, Wahl von 𝔭 darf mit p variieren).
  (b) Vakuität bei p-abhängigen Relationen: Jede Familie (μ_p) erfüllt lokal X−μ_p. Der Satz hat nur Inhalt, wenn P bzw. (A,B) p-unabhängig sind. Die Konstruktion fester ganzzahliger A,B ist damit dieselbe globale Eingabe, die Googles Beweis voraussetzt.
  (c) Wohldefiniertheit: P muss auf die eichinvariante Größe μ⁰ (Gauge.lean, Befund N) angewendet werden, sonst ist P(μ_p) nicht wohldefiniert.
  (d) Stärke: Jedes solche P mit a₀≠0 liefert zusammen mit Kim Thm 1.10 (und f_i, Δ ≠ 0) Ш[p]=0 für fast alle p. Das ist genau die Aussage, die laut Jaswal §1 für keine Kurve vom Rang ≥2 bekannt ist. Die Abschwächung senkt also das Ziel, nicht die Schwierigkeit.
  (e) Empirie: P(X)=X−2 (a₀=−2) ist mit allen Daten verträglich (10 Primzahlen, zwei Hilfsprimzahl-Familien, 0 Abweichungen). Status: OFFEN/Vermutung.
- Nächster konstruktiver Kandidat: (A,B) aus dem BKS-Paar (θ_{F,S}, Reg_F) mit p-unabhängiger ganzzahliger Struktur. Die Lücke ist weiterhin die rang-2-GPR z_Q = η^alg.

### Owner-Vorschlag „Nullstellensatz-Zertifikat“ — 2026-12-11
- Implikation BEWIESEN in Lean: `BSD001.nss_cert`. Aus C(D) = Σ G_i F_i + T·H in ℤ[σ] und einem Ringhomomorphismus φ: ℤ[σ] → 𝔽_p mit φ(F_i)=0 und φ(T)=0 folgt p | D. Dazu `BSD001.nss_taut`. Beide in lean/BSD001/Pencil.lean, nur Standardaxiome, 0 sorry.
- Echte Verallgemeinerung gegenüber der Polynomform: Das Bild von V(F) auf der T-Achse darf dicht sein, solange die Faser über 0 leer ist. Beispiel: TY − 1.
- Strukturbefund (BEWIESEN, trivial): Der Formalismus ist zum Ziel **äquivalent**, nicht schwächer. Wenn μ_p ≠ 0 für fast alle p gilt, löst (μ_p, μ_p⁻¹) das feste System TY − 1 = 0. Dessen Faser über 0 ist leer, mit Zertifikat D = 1. Die Unlösbarkeit der Faser ist daher nie das Problem. Der gesamte Inhalt steckt in der Existenz lokaler Lösungen eines p-UNABHÄNGIGEN Systems mit fester Variablenzahl und festen Graden.
- ~~Präzise Obstruktion: Die natürlichen lokalen Zeugen (…) haben eine mit p wachsende Komplexität, denn q > 2p. Ein p-uniformer Zeuge … ist genau ein p-uniformer Vergleichssatz, also die GPR-Lücke.~~ **Scope-Korrektur 2026-12-11 (Owner):** Die wachsende Größe der Ausgangsdarstellung ist KEINE untere Schranke für eine komprimierte Darstellung. Gegenbeispiel: Σ_{a<p} a² ≡ 0 mod p für p>3. Gültig bleibt nur: Kein bekannter Satz liefert einen p-uniformen Zeugen. Status: OFFEN, keine Unmöglichkeit. DO-NOT-RE-ATTACK: „Zertifikatsseite konstruieren“ – sie ist trivial.

### BSD-001 Integral Obstruction Certificate — 2026-12-11
**Prüfung der Google-Korrekturen (Owner):** alle bestätigt.
- Macaulay-Dualität 1∈L_d ⇔ ∀Λ∈L_d^⊥: Λ(1)=0 gilt (Doppelannullator, endliche Dimension).
- Fehler 1: Lösungen im Unendlichen verhindern kein affines Zertifikat. Gegenbeispiel: x, x−1 haben projektiv [0:1:0] gemeinsam, affin gilt F1−F2=1.
- Fehler 2: Bei positivem homogenem Grad ist der Ursprung stets eine Lösung.
- Fehler 3: D_min liefert nur eine obere Schranke. Gegenbeispiel: 2x+1 hat in Grad 1 kein ganzzahliges Zertifikat, mod 2 aber 2x+1≡1.

**Konkretes System S_389 (aus vorhandenen Objekten):** Variablen Y=(δ,c1,c2,Δ,w).
- F1 = δ − T·c1·c2·Δ². Das ist Satz S mit Befund N (μ⁰ = δ/(c1c2Δ²)), Status wie im Ledger.
- F2 = δ·w − 1 (Zeuge für δ≠0).
- Zertifikat: w·F1(0,Y) − F2(0,Y) = 1, also D = 1. BEWIESEN in Lean als `BSD001.s389_cert` (lean/BSD001/Pencil.lean; Axiome [propext]).
- Variante mit F1' = T − 2 (empirisches Gesetz): D = 2 = c_∞·#Ш_an·Tam/tors².

**Mitgliedschaft (der eigentliche Inhalt):**
- F1 gilt für jede zulässige Realisierung nach Satz S/N.
- F2 gilt genau dann, wenn für p ein Kato-Paar mit δ≠0 existiert.
- Richtung „⇒ Ш[p]=0“: Kim Thm 1.10 (BEDINGT).
- Richtung „Ш[p]=0 ⇒ ∃δ≠0“: braucht Kim Thm 1.8 mit ∂^(∞)=0 (Primitivität des Kato-Kolyvagin-Systems mod p). EXTERN, nicht selbst geprüft; vermutlich aus der IMC (Skinner–Urban) unter Bildbedingungen. Probe: Kim 2203.12159 §1 lesen (Kolyvagin-Konjektur für Kato ⇐ IMC).
- Konfidenz für „Mitgliedschaft für fast alle p ⇔ Ш(389a1)[p]=0 für fast alle p“: 0.75.

**Elimination verliert nichts:** Die einzige nichttriviale Bedingung des Systems ist F2. Sie ist exakt die Ш[p]-Bedingung. Spezialisierung T=0 ist durch D=1 abgedeckt.

**Präzise arithmetische Obstruktion:** Es gibt keinen bekannten p-unabhängigen ganzzahligen Zeugen für δ_p≠0.
- Alle bekannten Mechanismen sind p-lokal und benutzen je p ein eigenes Objekt:
  - Jaswal Thm 1.2: V_1 = p·u·π_f^{p−1}L_f(ψ̄^{p+2},p+1)/Ω^{p+2}, also ein anderer kritischer Wert für jedes p (ZITAT, j.txt Z.117–122).
  - Chang–Xiao: T²-Koeffizient des plus-p-adischen L, je p.
  - Coates–Liang–Sujatha, Ota Thm 1.5, Kim (abgeleitete Heegner-Punkte): ebenfalls je p.
- Ein fester Zeuge wäre ein globales ganzzahliges Objekt N_E mit Ш[p]≠0 ⇒ p | N_E. Der einzige Kandidat ist #Ш selbst (BSD), also zirkulär. Laut Jaswal §1 ist das für keine Kurve vom Rang ≥2 bekannt.
- DO-NOT-RE-ATTACK: Zertifikatsseite, Macaulay-Rang, Büschel- und Normalformen.
- Offen bleibt einzig ein p-uniformer Satz für die Kato-Kolyvagin-Systeme von 389a1 (Primitivität und ∂^(2)=0 für fast alle p).

### Kompression vs. untere Schranke — 2026-12-11 (Owner-Korrektur übernommen)
- Bestätigt (Hand-Herleitung):
  - Σ a² = (p−1)p(2p−1)/6 ≡ 0 mod p für p>3.
  - In 𝔽_p[𝔽_p^×] ist die Gruppenordnung invertierbar. Der Ring ist halbeinfach, I wird von einem Idempotent erzeugt, also I = I², und I²/I³ = 0.
  - Die Kurihara- und Mazur–Tate-Elemente leben dagegen in 𝔽_p[G_q] mit G_q = (ℤ/q)^×⊗ℤ/p und p | q−1. Dort gilt I^k/I^{k+1} ≅ 𝔽_p für k < p. Unsere Konstruktion ist davon nicht betroffen.
- Eine echte untere Schranke ist NICHT bekannt. Die Behauptung „unmöglich“ wird nicht übernommen. DO-NOT-RE-ATTACK: Komplexitätsbarriere aus der Summandenzahl.
- Vorhandene Kompression (bekannt, Birch–Manin; keine neue Aussage): Für q ≡ 1 mod p und χ_q der Ordnung p gilt Σ_a [a/q]^+ χ_q(a) = L(E,χ_q,1)·τ(χ_q)/Ω^+ ∈ ℤ[ζ_p]. Mit (1−ζ_p) ↦ t und ℤ[ζ_p]/(1−ζ_p)³ ≅ 𝔽_p[t]/t³ sind M0, M1, M2 die ersten drei (1−ζ_p)-adischen Koeffizienten EINER algebraischen Zahl L^alg(E,χ_q). Die O(q)-Summe ist damit auf ein Element komprimiert. q und ζ_p bleiben aber p-abhängig. Strukturgleich mit Jaswals V_1 (je p ein kritischer Wert).
- Offene Kompressionsfrage (OFFEN): Eine p-unabhängige Formel für den (1−ζ_p)²-Koeffizienten von L^alg(E,χ_q)/(Reg-Term). Mittel: Verteilungs- und Hecke-Relationen der Mazur–Tate-Elemente (Normrelation θ_{nℓ} ↦ (a_ℓ − σ_ℓ − σ_ℓ⁻¹)θ_n) und die motivische, p-unabhängige Herkunft der Beilinson–Kato-Elemente in K₂(Y(N)). Für Rang 2 ist der zugehörige derived/higher-rank Teil nicht als Realisierung EINER motivischen Klasse bekannt. Das ist der konkrete Ansatzpunkt, keine Unmöglichkeit.
- Nächste Probe (discovery): Kato 2004 §13 und Kim 2203.12159 §1 gezielt lesen. Frage: Ist die rang-2-Komponente (λ_p in BKS (27)) als p-adische Realisierung einer festen Klasse in K₂ ⊗ ℚ bzw. ∧² H¹_M ausdrückbar? Falls ja, ist das die gesuchte Kompression.

### Primärquellen gelesen: BKS 2103.11535 §§2–5, Kim 2203.12159 §§1–2, 6 — 2026-12-11
ZITAT (selbst gelesen, alphaXiv-Volltext):
- BKS Def 4.3: z_Q ist das determinantale Zeta-Element aus Katos Euler-System. Es existiert unbedingt und wird p-adisch je p konstruiert.
- BKS Prop 4.4: Aus Conj 3.4 (algebraische GPR, je p) folgt z_Q = η^alg.
- BKS (27): θ_{F,S} = Reg_F(π_{Q,f}ν_fϕ_F(z_F)) unbedingt unter Hyp 2.2.
- BKS Hyp 2.2(iii): p ∤ 6mN·#tors·Tam·∏_{ℓ|pmN}#E_ns(F_ℓ).
- Kim Thm 1.10: Seien p≥5, ρ̄ surjektiv, Manin-Konstante prim zu p, E(Q_p)[p]=0 und alle Tamagawa-Zahlen prim zu p. Dann sind äquivalent: (1) ∃n, ν(n)=ord(δ̃^(1)), δ̃^(1)_n≠0; (2) Kato-KS mod p nichttrivial; (3) IMC. In diesem Fall ist Sel(Q,E[p]) → ⊕_{ℓ|n}E(F_ℓ)/p ein Isomorphismus.
- Kim Cor 1.5: Bei gut gewöhnlichem p mit surjektivem ρ̄ gilt die IMC nach Kato, Skinner–Urban und Wan; die Voraussetzung von (3) ist dann erfüllt.
- Kim Thm 1.8: Aus ord(δ̃)<∞ folgt length Sel/div = ∂^(ord) − ∂^(∞).
- Kim §1.4: δ̃_n = Σ[a/n]^+ ∏ log_{η_ℓ}(a) ∈ Z_p/I_n mit I_n = Σ(ℓ−1, a_ℓ−ℓ−1). Die Definition ist p-frei, p geht nur über die Zulässigkeit p | I_n ein.

**Satz F (Faktorisierung der Obstruktion), BEDINGT:** Annahmen sind Satz S, Kim Thm 1.10/Cor 1.5 und Rang E(Q)=2. Für 389a1 und jedes gut gewöhnliche p≥5 mit a_p≠1 (ρ̄ surjektiv, Tam=1, Manin=1) gilt:
  μ_p ≠ 0 ⇔ Ш(E)[p] = 0.
- Beweis ⇐: Aus Ш[p]=0 folgt dim Sel(E[p]) = 2. Nach Thm 1.10 (3)⇒(1) mit bekannter IMC gibt es n mit ν(n)=2 und δ_n≠0, nach Satz S also μ_p≠0.
- Beweis ⇒: Ist Ш[p]≠0, dann ist dim Sel ≥ 4 (Cassels–Tate, gerade). Damit ist ord(δ̃^(1)) ≥ 4 und alle δ_n mit ν(n)=2 verschwinden mod p. Nach Chebotarev gibt es ein Paar mit f_i, Δ ≠ 0, also μ_p = 0.
- Folgerung: Die Euler-System-Seite ist für gewöhnliche p KEINE Obstruktion mehr, denn die Nichttrivialität von Kato-KS mod p ist durch die IMC bekannt. Jedes Zertifikat D (`nss_cert`) ist wörtlich ein Beweis von Ш[p]=0 für p ∤ D. Die gesuchte Kompression ist daher exakt eine p-uniforme Schranke für Ш(389a1)[p], also das Budget B_E. Die GPR z_Q = η^alg wird nur für den WERT μ⁰=2 gebraucht, nicht für μ_p≠0. Das korrigiert die frühere Lokalisierung „Obstruktion = GPR“ für die Nichtverschwindungsfrage.
- Konfidenz 0.85. LR: alle Schritte sind zitierte Sätze. Residuum: Satz S im Fall δ=0 und die genaue Anwendbarkeit von Cor 1.5 (Manin-Konstante, ρ̄-Surjektivität für alle p≥5 bei 389a1) sind nicht nachgeprüft. Probe: `ellisomat` und Bildberechnung für 389a1 sowie Kim Prop 3.13.

**Eingeschränkte untere Schranke (BEWIESEN, trivial):** Kein Zeuge aus ENDLICH vielen Kurihara-Zahlen δ_n deckt unendlich viele p ab. Grund: p muss ℓ−1 für alle ℓ|n teilen, also p | I_n, und das gilt nur für endlich viele p. Das ist eine Schranke nur für diese Zeugenklasse, keine allgemeine Unmöglichkeit.

**Multi-Primzahl-Zeugen (BEDINGT, wie Satz F, plus Unabhängigkeit der Teilungskörper):** Eine einzige Kurihara-Zahl δ_n mit n=ℓ1ℓ2, ℓ_i ≡ 1 und a_{ℓ_i} ≡ 2 mod ∏_{p∈F}p, testet Ш[p] für alle p∈F gleichzeitig. Für endliche F ist das eine echte Kompression, aber ihre Größe wächst mit F. Kein Durchbruch.

**Offen:** Ein p-uniformes Ш-Budget für 389a1. Unter IMC und p-adischer BSD gilt length Ш[p^∞] = v_p(L_p^*/Reg_p^norm) je p. Es ist kein Mechanismus bekannt, der ∏_p p^{v_p(·)} beschränkt.
- Residuum-Probe zu Satz F: `ellisomat` liefert die Isogenieklasse {E} (Größe 1), also ist ρ̄ für alle p irreduzibel. Für semistabiles E und p≥7 folgt daraus Surjektivität (Serre Prop. 21; EXTERN). Tam=1, tors=1. Anomale p (a_p=1) bis 10^5: 389 (schlechte Primzahl, ohnehin ausgeschlossen), 859, 1213, 1493, 1951, 2521, 12697, 26821, 38747, 78787. Diese sind von Satz F ausgenommen. Supersinguläre p sind ebenfalls ausgenommen (IMC dort EXTERN).

## 2026-12-11 — Fitting-Konsolidierung (Kim Thm 1.8 + Castella–Sano Thm B), Ziel D ∈ Fitt₂, präzise Obstruktion

**Owner-Auftrag:** Architektur auf Kim 2203.12159 Thm 1.8 + Castella–Sano 2601.14504 Thm B konsolidieren; GPR, Quadratidentität, rationale Normierungsabstieg entfernen; D ≠ 0 mit D ∈ Fitt_{2,Z_p}(X_p), X_p = Sel_{p^∞}(E/Q)^∨, für alle zulässigen p konstruieren oder präzise Obstruktion.

1. **FITT2 (BEDINGT auf Kim 1.8 + C–S Thm B, ZITAT beider gelesen).** Für 389a1 und jede gute Primzahl p ≥ 5, p ≠ 389, mit ρ̄_p surjektiv und p ∤ Manin-Konstante: Fitt₂(X_p) = p^{M₂(p)} Z_p.
   - C–S Thm B (N=389 quadratfrei, Tam=1) liefert M_∞ = 0, also ord(δ̃) < ∞; damit ist Kim 1.8 anwendbar.
   - Gilt einschließlich supersingulärer und anomaler p (Kim 1.8 hat keine E(Q_p)[p]=0-Annahme). Anomale p ≤ 10^5: 389, 859, 1213, 1493, 1951, 2521, 12697, 26821, 38747, 78787.
   - **Ersetzt Satz F** (0.85) auf dem kritischen Pfad. Satz S, algebraische GPR, μ_p und der p-adische Regulator sind nicht mehr nötig.
   - Restannahmen EXTERN: ρ̄_p surjektiv (Serre, 389a1 ohne CM; Ausnahmen nur kleine p), Manin c=1.
2. **Elementar (BEWIESEN, Kummer + Rang 2):** Fitt₂(X_p) = Z_p ⇔ Ш[p^∞] = 0 ⇔ Ш[p] = 0.
   - Grund: X_p ≅ Z_p^{2} ⊕ T (corank 2 wegen Rang 2 und finitem Ш[p^∞] unter 1.), und für M = Z_p^r ⊕ T gilt Fitt_r = Fitt₀(T).
3. **D-Äquivalenz (BEWIESEN, elementar):** Existiert D mit D ∈ Fitt₂(X_p) für alle p ∉ {2,3,389} ∪ S_exc, dann gilt:
   - für p ∤ D ist Ш[p^∞] = 0;
   - für p | D ist #Ш[p^∞] ≤ p^{v_p(D)};
   - zusammen #Ш' | D (Ш ohne die Ausnahmeprimzahlen).
   - Umgekehrt liefert jede solche Schranke D. Das Ziel ist also exakt äquivalent zu „Ш' endlich mit #Ш' | D“.
   - Mit Budget.lean (BEWIESEN, Lean) ist das dasselbe wie Σ_p M₂(p)·log p ≤ log|D|.
   - Primärendlichkeit (A) und endlicher Primträger (B) bleiben getrennte Verpflichtungen. D liefert beide zugleich, aber nur, wenn D existiert.
4. **Kim §8 Ex 1 (ZITAT, p=5 nicht nachgerechnet, Owner-Regel p<100):** δ̃^{(1)}_{41·61} ≠ 0 in F_5. Daraus Fitt₂(X_5) = Z_5 und Ш[5^∞] = 0.
5. **Präzise Obstruktion (OFFEN, keine Unmöglichkeitsaussage):**
   - Fitt₂(X_p) wird von {δ_n : ν(n)=2, p | I_n} erzeugt. Jedes feste n ist nur für die endlich vielen p | I_n zulässig (eingeschränkte untere Schranke, BEWIESEN, DO-NOT-RE-ATTACK). Also liefert keine endliche Menge von Kurihara-Zahlen ein D.
   - Ein D erfordert eine über unendlich viele n gleichmäßige Aussage. Bekannte Kandidaten sind genau zwei:
     - H-R10-A2: tame Rang-2-Mazur–Tate-Ganzidentität A_n = K·M^int(n), was D = K gäbe;
     - S-R13: Endlichkeit von H¹_ét(Spec Z, 𝓔) (Česnavičius Prop 4.5).
   - PNP-Elimination braucht ein endliches System. YM-T-MONO braucht systemeigene Daten (R13c NO-GO). Beide reduzieren auf dieselbe Gleichmäßigkeit.
   - Česnavičius Rem 1.10: E[p]-Daten bestimmen Ш[p] nicht. Darum scheitert Frobenius-Kompression exakt an einem Frobenius-unabhängigen Skalar μ_p pro p.
6. **Zielalgebra-Korrektur (BEWIESEN, Lean `BSD001/Theta.lean`):**
   - Z[G₁×G₂] → Z[X,Y]/(X²,Y²) existiert nicht. `torsion_needed` zeigt: aus (1+X)^N = 1 und X² = 0 folgt N·X = 0.
   - Die korrekte Zielalgebra ist A_n = Z[X,Y]/(X², Y², (ℓ₁−1)X, (ℓ₂−1)Y), mit XY-Komponente Z/gcd(ℓ₁−1, ℓ₂−1).
   - `theta_proj` zeigt: Der XY-Koeffizient des projizierten Elements ist Σ m_a·u_a·v_a = δ_n.
   - `lake build BSD001.Theta` OK. Axiome: theta_proj [propext, Classical.choice, Quot.sound], torsion_needed [propext]. 0 sorry.
7. **Owner-Korrekturen an Googles Text (bestätigt, WIDERLEGT dort):**
   - I²/I³ ⊗ F_p = 0 für G_p = F_p^× (Ordnung p−1 ist teilerfremd zu p).
   - Dichte 1 bedeutet nicht „endliche Ausnahmemenge“.
   - Ш[p^∞] = 0 für fast alle p bedeutet nicht, dass Ш endlich ist.
   - Koeffizientenprimzahl ≠ Leiter des Mazur–Tate-Elements.
   - Googles Regulator-/Komplexitätsargument wird nicht übernommen.

Ergebnis: D ist nicht konstruiert. Die Obstruktion ist präzise und keine Unmöglichkeit: Es fehlt eine über n gleichmäßige Ganzidentität (H-R10-A2) bzw. die Endlichkeit von H¹_ét(Spec Z, 𝓔). Konfidenz der Reduktion 0.8; Residuum ist die Surjektivitäts-Ausnahmemenge von ρ̄_p.

## 2026-12-11 (spät) — Surjektivität geschlossen, Quellen gepinnt, H-R10-A2 zerlegt

### SURJ (BEWIESEN, Handbeweis; klassische Eingaben EXTERN: Serre 1972 Prop 15/§5.4, Raynaud)
Aussage: Für 389a1 ist ρ̄_p: G_Q → GL₂(F_p) für jedes p ≥ 5 surjektiv, p = 389 eingeschlossen.
- Punktzahlen geprüft: #E(F₂)=5, #E(F₃)=6. Geprüft mit gp `ellap` und unabhängig per Python-Brute-Force über y²+y=x³+x²−2x; es sind triviale Zählungen, keine Kurihara-Rechnung.
- Schritt (i): Angenommen ρ̄_p ist reduzibel. E ist semistabil (N=389 quadratfrei). Dann ist ρ̄_p^ss = 1 ⊕ χ_p.
  - Die Charaktere sind unramifiziert außerhalb p (unipotente Trägheit bei 389).
  - Auf I_p sind sie trivial oder zyklotomisch (Raynaud bzw. Tate-Kurve).
  - Q hat keine unverzweigte Erweiterung.
  - Daraus folgt a_ℓ ≡ 1+ℓ, also p | #E(F_ℓ) für ℓ ∈ {2,3}. Also p | gcd(5,6) = 1, Widerspruch. ρ̄_p ist irreduzibel.
- Schritt (ii): v_389(Δ_E) = 1 ist nicht durch p teilbar. Die Tate-Kurve bei 389 liefert daher eine Transvektion im Bild, für p = 389 über wilde Trägheit.
  - Eine irreduzible Untergruppe von GL₂(F_p), p ≥ 5, mit Transvektion enthält SL₂(F_p) (Serre Prop 15).
  - det = χ_p ist surjektiv, also ist das Bild ganz GL₂(F_p).
- Manin-Konstante: p ∤ c gilt für p ≥ 3 mit p² ∤ N (Mazur; Abbes–Ullmo, EXTERN, nicht gelesen). LMFDB nennt c = 1 (EXTERN).
- ⇒ **Ausnahmemenge des Fitting-Vergleichs fixiert: S = {2, 3, 389}.**
  - p = 389 bleibt ausgeschlossen, weil C–S Thm B gute Reduktion verlangt.
  - Supersinguläre und anomale p brauchen keine Sonderbehandlung.
- Residuum: Die zitierten Lemmata (Serre Prop 15, Raynaud) sind nicht nachgelesen. Konfidenz 0.93.

### Quellen gepinnt (Primärquellen geprüft 2026-12-11 über arxiv.org/abs + HTML-Volltext)
- Kim, arXiv 2203.12159 **v6** (14 May 2025, letzte Version, „to appear Amer. J. Math.“):
  - Fitting-Strukturtheorem = **Theorem 1.8** (§1.5.2); dort ist 1.9 eine Vermutung.
  - Die Owner-Angabe „Thm 1.9“ wird an der Primärquelle **nicht bestätigt**. Ledger bleibt bei 1.8 (v6).
  - Äquivalenz δ̃^(1) ≠ 0 ⇔ Kato-KS mod p nichttrivial ⇔ IMC = Theorem 1.10 (§1.6.1).
- Castella–Sano, arXiv 2601.14504 **v1** (20 Jan 2026, einzige Version):
  - **Theorem B** (§1.1.4), Hypothesen p > 3, (sur), p ∤ c_φ.
  - Fälle: gut gewöhnlich, oder gut supersingulär bei N quadratfrei.
- Česnavičius, arXiv 1301.4724 **v4** (10 Jul 2015):
  - Ш(A) endlich ⇔ H¹_ét(S, 𝒜) endlich ist **Proposition 4.5(d)** (Owner-Angabe „4.3“ nicht bestätigt).
  - Der inhaltliche Punkt des Owners ist korrekt: Das ist eine Äquivalenz, kein unabhängiger Mechanismus. S-R13 wird entsprechend **herabgestuft zu „äquivalente Formulierung“**.

### H-R10-A2 — Herleitungsversuch aus unabhängigen Relationen (Ergebnis: zerlegt; ein Teil bewiesen, ein Teil = Ziel)
Identität: A(ℓ₁,ℓ₂) = K·M^int(ℓ₁,ℓ₂) in G₁⊗G₂⊗Z[1/S], mit M^int ↔ c₁c₂Δ² (Befund N).
1. ~~**Konduktor-Gleichmäßigkeit bei festem p (BEDINGT, ZITAT BKS 2103.11535 Cor 5.3 + Prop 5.4(ii), Gl. (27)):**~~ [KORREKTUR 2026-12-11: BKS Hyp 2.2(iii) schließt Kolyvagin-Primzahlen im Leiter aus; nicht anwendbar]
   - θ_F ≡ Reg_F(λ_p·x⊗x) mod I³, mit λ_p unabhängig von F (Satz Λ).
   - Gilt nur unter Hyp 2.2. Diese schließt anomale p aus und verlangt p ∤ #E_ns(F_ℓ) für ℓ | m.
2. **Unit-Spezialisierung der Regulatorfaktoren (BEWIESEN modulo klassischer EXTERN-Eingaben):**
   - Behauptung: Für jedes p ≥ 5, p ≠ 389, gibt es unendlich viele zulässige strikte Paare (ℓ₁,ℓ₂) mit c₁c₂Δ² ∈ F_p^×.
   - Eingaben:
     - SURJ, mit Serres Hebung auf GL₂(Z/p²) für p ≥ 5;
     - Sah: H¹(Gal(Q(E[p²])/Q), E[p]) = 0, denn ein Skalar ≠ 1 liegt im Bild;
     - damit Gal(Q(E[p²], p⁻¹E(Q))/Q) ≅ E[p]² ⋊ GL₂(Z/p²);
     - P₁, P₂ erzeugen E(Q) (EXTERN, LMFDB-Saturierung), also unabhängig mod p.
   - Chebotarev wählt Frob_{ℓ₁} = (u; v₁ ∉ im(u−1), v₂ ∈ im(u−1)) mit u unipotent mod p und p-Teil von E(F_ℓ) exakt Z/p. Für ℓ₂ symmetrisch.
   - Folgen:
     - Die Lokalisierungsmatrix ist diagonal invertierbar, also Δ ≠ 0.
     - c_ℓ = log t_p(S,G) ≠ 0, denn die Tate-Paarung E(F_ℓ)[p] × E(F_ℓ)/p → μ_p ist perfekt.
   - Restlücke: schriftliche Prüfung der Strikt-Bedingung in GL₂(Z/p²). Konfidenz 0.85.
3. **p-Gleichmäßigkeit (OFFEN, und genau das Ziel):**
   - ~~Aus 1.+2. und~~ Aus 2. und Satz S allein (BEDINGT, Stark-/Kolyvagin-Systeme) folgt bei festem p: δ_n ≡ μ_p·c₁c₂Δ², mit μ_p ∈ F_p unabhängig von n.
   - H-R10-A2 ⇔ μ_p ≡ K (mod p) für ein festes K ≠ 0 und fast alle p.
   - Mit 2. und Kim Thm 1.10/1.8: μ_p ≠ 0 ⇔ Ш[p] = 0.
   - ~~Also liefert H-R10-A2 genau **D = K**~~ [KORREKTUR 2026-12-11, nach Refuter: die mod-p-Form liefert nur endlichen Primträger außerhalb K; die INTEGRALE Form (Z.195) liefert D = K nur BEDINGT auf (a) Paare bei jedem p | K mit M^int p-Einheit und k_n > v_p(K), (b) p ∤ S] (Prüfung: für p ∤ K ist δ_n an einem Paar aus 2. eine Einheit, also Fitt₂ = Z_p). Umgekehrt folgt aus der Existenz von D aber nicht K.
   - **D ≠ 0 lässt sich nicht verifizieren, ohne die Identität zu haben.** Die empirische Evidenz μ_p ≡ 2 (H-M2, 5 Primzahlen) ist kein Beweis.
4. **Exakte Bruchstelle der Herleitung:**
   - Beide Seiten der Identität sind p-frei: A ist die Projektion von θ_n (H-R10-A1), M^int kommt aus Reduktionen der Punkte.
   - Der einzige bekannte Vergleich läuft über κ_n = (Stark-System-Erzeuger)·(∧φ^fs)(Punkte) (Satz S).
   - Der Vergleich Erzeuger ↔ Punkte identifiziert Sel(E[p]) mit E(Q)/p und benutzt damit Ш[p] = 0, ist also zirkulär.
   - Kato-Elemente sind p-adische Realisierungen globaler Beilinson-Elemente in K₂(Y₁(N)⊗Q(μ_n)). Gebraucht wird, dass die Bockstein-/Ableitungskomponente λ_p die Realisierung **einer** festen rationalen Klasse ist. Das ist BKS Conj 3.4 (algebraische GPR, Rang 2), deren Annahme verboten ist.
   - Nicht gefunden: eine p-freie Relation zwischen Beilinson–Kato-Element und ∧²E(Q), die nicht über Sel(E[p]) läuft.
   - Nächste Probe (discovery): Kato 2004 §13–14 und Kings/Loeffler–Zerbes auf eine motivische Regulatorformel prüfen, die ∧²E(Q) direkt mit der zweiten Ableitung verbindet (Rang-2-Analogon der Gross–Zagier/Kato-Rang-1-Formel). Suchlog bisher: BKS 1910.07404, 2103.11535; Burns–Sano 1612.06187; Kim 2203.12159; C–S 2601.14504.

## 2026-12-11 (Nacht) — Klassengruppen-Weg (Prasad–Shekhar), Stein–Wuthrich importiert

### Owner-Punkte geprüft
- **Lücke min_j M_j = 0 vs. M₂ = 0: bestätigt.**
  - C–S Thm B liefert M_∞ = 0, aber keine Tiefe 2. Szenarien wie M₂(p)=2, M₄(p)=0 für unendlich viele p sind mit allen zitierten Sätzen verträglich.
  - Ergänzung: Nach Kim 1.8 ist sogar cork Sel = ord(δ̃) ∈ {2,4,…} pro p offen; endliches Ш[p^∞] ist für allgemeines p nicht bekannt.
- **Ẑ/(p²)_p ≅ ∏ Z/p² (BEWIESEN, trivial):** Endliche Präsentation über Ẑ plus kompatible lokale Daten liefern keine globale Schranke.
  - Bestätigt die DO-NOT-RE-ATTACK-Notiz: Feste Ausgabedimension ist keine beschränkte Zertifikatskomplexität.
- **Kim-Nummerierung:** Thm 1.8 ist in v5 und v6 gleich. Die Owner-Korrektur ist zurückgenommen, Ledger konsistent.

### Stein–Wuthrich Thm 12.3 (ZITAT, gelesen: wstein.org/papers/shark/shark.pdf, Math. Comp. 82 (2013))
- Wortlaut: „Let E be the rank 2 elliptic curve of conductor 389. Then for 2 and all 5,005 good ordinary primes p < 48,859 except p = 16,231 we have Ш(E/Q)[p] = 0.“
- Ausgeschlossene schlechte bzw. supersinguläre p: 107, 389, 599, 1049, 2957, 6661, 8263, 9397, 9551, 14633, 15101, 28591, 30671, 30869, 31799, 34781, 36263, 45161.
- Bei 16231 ist ord_p(Reg_p) = 3 (Remark 12.4).
- Methode: Kato (Thm 17.4/12.4), Perrin-Riou/Schneider (Thm 8.1, 9.1), berechnete p-adische Regulatoren und L-Reihen. Es ist eine Rechnung, Wochen CPU.
- ⇒ Unsere Zertifikate bei 101/131/139/157/181 (alle gut gewöhnlich < 48859) sind **nur Engine-Validierungen**, keine neuen Endlichkeitsresultate.
  - Prime-by-prime-Läufe eingestellt.
  - Der H-SQ-2-Kreuzverhältnislauf (crq139.sh, PID 3090807) wurde 2026-12-11 abgebrochen, Grund: Quadratidentität nicht mehr auf dem kritischen Pfad. Teilergebnisse in kurihara/manifest_cr139.tsv (3 von 4 δ-Werten), H-SQ-2 bleibt **unausgewertet** (INCONCLUSIVE, nicht vollständig gemessen).

### Prasad–Shekhar arXiv 1912.12928v1 (ZITAT, Volltext gelesen)
Definition: K_p = Q(E[p]), h_p := dim Hom_G(Cl(K_p)/p, E[p]).

**Thm 3.1**
- Hypothesen:
  - (a) gute Reduktion bei p;
  - (b) wenn gewöhnlich, a_p ≡ 1 mod p und kein CM, dann ρ̄ wild verzweigt bei p;
  - (c) p ∤ c_v für v ≠ p;
  - (d) E[p] irreduzibel.
- Aussage: dim ker(res^ur_p) ≥ dim Sel_p − 1, und ker(res^ur_p) ↪ Hom_G(Cl_K, E[p]).

**Thm 4.1** (gleiche (a)–(d)): h_p ≤ dim R_p + #T ≤ dim Sel_p + #T.
- R_p = überall unverzweigte Klassen über Q_v^ur.
- T = multiplikative v ≠ p mit dim E(Q_v^ur)[p] = 1.

**Anwendung auf 389a1 (BEWIESEN aus ZITAT + SURJ; Tam=1, E(Q)[p]=0):**
- Für p ≥ 5, p ≠ 389, mit p nicht anomal oder (anomal und ρ̄|_{I_p} wild) gilt **1 + dim Ш[p] ≤ h_p ≤ 3 + dim Ш[p]**.
- Das obere Ende kommt aus Thm 4.1 mit #T = 1: Bei 389 ist v(q_Tate) = 1, also E(Q_389^ur)[p] = μ_p eindimensional, also 389 ∈ T.
- Die Owner-Ungleichung dim Ш[p] ≤ h_p − 1 ist bestätigt.
- **Anomale p** (859, 1213, 1493, … ≤ 10^5) brauchen pro p die Wildheit von ρ̄|_{I_p}. Das ist pro p prüfbar, eine allgemeine Aussage gibt es nicht. Unendlich viele anomale p sind heuristisch zu erwarten.

**Struktur von h_p (BEWIESEN, aus dem Beweis von Thm 3.1):** h_p = 1 ⇒ dim Ш[p] = 0 und ε_p = 1.
- ε_p := dim Bild(Sel_p → E(Q_p^ur)/p) ∈ {0,1}.
- Bei Ш[p] = 0 heißt ε_p = 0: beide Erzeuger P₁, P₂ liegen in pE(Q_p^ur). Das ist eine Wieferich-artige Bedingung an die p-adischen Logarithmen; heuristische Häufigkeit ~1/p², also endlich viele erwartet, aber unbewiesen.
- ⇒ h_p ≤ 1 für fast alle p ist **mindestens so stark wie** Ш[p] = 0 für fast alle p, und zusätzlich mit einer p-adischen Logarithmusbedingung belastet. Damit kehrt genau die p-abhängige lokale Größe zurück, die der Fitt₂-Weg eliminiert hatte.

**Unabhängige obere Schranke für h_p — Obstruktion (OFFEN, keine Unmöglichkeitsaussage):**
1. Die einzige bekannte obere Schranke für h_p ist Thm 4.1, also die Selmer-Gruppe selbst (zirkulär).
2. Analytische Schranken (Minkowski/Brauer–Siegel: log h_K ≍ ½ log d_K mit [K:Q] = |GL₂(F_p)| ≈ p⁴) geben dim Cl[p] ≲ p⁴·log p, weit entfernt von 1.
3. **GL₁-Vergleich (Alpöge-Mechanismus, wiederhergestellt):**
   - In Q(μ_p) ist die ω^{1−k}-Komponente für festes k nur für p | B_k nichttrivial (Herbrand: Stickelberger-Annihilator, unbedingt).
   - Das liefert D = Zähler(B_k). Der Mechanismus braucht (i) einen expliziten Annihilator und (ii) dessen Rationalität (Siegel–Klingen).
   - GL₂-Analogon für Cl(K_p)[E[p]]: (i) Annihilatoren für nichtabelsches K_p/Q sind nur unter der äquivarianten Tamagawazahl-Vermutung für K_p/Q bekannt (EXTERN, offen). (ii) Prasads Heuristik (§1–2) sagt den Annihilator als algebraischen Teil von L^{(r)}(E,1) voraus. Für r = 2 ist L''(E,1)/(Ω·R_∞) nicht als rational bekannt; das ist dieselbe Bruchstelle (T2) wie beim Alpöge-Transfer (Budget-Abschnitt).
   - ⇒ Der Klassengruppenweg verschiebt die Obstruktion auf einen nichtabelschen Stickelberger-Satz mit rationalem Rang-2-Wert. Er ist kein unabhängiger Zugang zu einem festen D.
4. PNP-Annihilator-Konstruktion: Ein fester ganzzahliger Annihilator von Cl(K_p)[E[p]] für alle p wäre genau D. Bekannte Kandidaten: Stickelberger/Fitting aus eTNC (offen) oder der Kato-Zeta-Element-Fitting (= FITT2-Weg, Gleichmäßigkeit in p offen). YM-Komplementkontrolle: keine systemeigene Monovariante gefunden (R13c NO-GO gilt weiter).

Konfidenz der Reduktion „Klassengruppenweg ⇒ gleiche Gleichmäßigkeitslücke plus Logarithmusbedingung“: 0.8.
- LR: Die Ungleichungen sind direkt aus den zitierten Beweisen gelesen.
- Residuum: Möglicherweise gibt es Annihilator-Resultate für GL₂-Teilungskörper (Mazur–Rubin / Burns–Kurihara–Sano „Fitting ideals of class groups“), die nicht durchsucht wurden.
- Nächste Probe (discovery): alphaXiv-Suche „Fitting ideal class group Q(E[p]) annihilator elliptic curve“ und Burns–Kurihara–Sano „On Iwasawa theory, zeta elements for G_m and the equivariant Tamagawa number conjecture“ auf eine unbedingte GL₂-Annihilatoraussage prüfen.
- Suchlog 2026-12-11 (alphaXiv discover, Begriffe: „class group“, „Q(E[p])“, „Tate-Shafarevich“, „annihilator“, „Fitting ideal“):
  - Kein unbedingter Annihilator- oder Fitting-Satz für Cl(Q(E[p]))[E[p]] gefunden.
  - Treffer betreffen andere Situationen: 2504.15428 und 2412.13022 (spezielle Familien, 3-Isogenie bzw. j=0/1728), 2609.15328 (= H-ARCH-1), 2612.06070 (Tori).
  - Provenienz: Klassengruppenweg = bekannt (Prasad–Shekhar). Unbedingte GL₂-Annihilatoren: keine Vorarbeit gefunden.

## 2026-12-11 — Audit H-R10-A2 (Owner-Einwand BKS 2.2(iii)) + Bullach–Honnor 2511.07203v1

Primärquellen gelesen: BKS 2103.11535v1 S. 3, 6–9, 12–15, 18–24; BH 2511.07203v1 S. 1–5, 8, 11–12, 22, 34, 49. Unabhängiger Refuter (frischer Kontext, liest die Quellen selbst): keine Kills; Urteile unten.

1. **BKS ist für Kurihara-Paare nicht anwendbar (BEWIESEN als Quellenlesung; Refuter confirmed 0.93).**
   - BKS Hyp 2.2(iii) verlangt p ∤ #E_ns(F_ℓ) für alle ℓ | pmN. Gl. (20) benutzt das für E(F_ℓ)[p] = 0, also Azyklizität von RΓ_/f(F_ℓ,T).
   - Kolyvagin-Primzahlen haben p | #E(F_ℓ). Satz Λ und Punkt 1 des H-R10-A2-Abschnitts sind daher durchgestrichen.
   - Die n-Unabhängigkeit von μ_p bei festem p hängt jetzt **nur an Satz S** (BEDINGT, prototype 0.75) und an der Evidenz H-M2.
2. **Bullach–Honnor, Hyp 1.2 gilt für 389a1 (BEDINGT auf SURJ; Refuter confirmed 0.85):**
   - für jedes p ≥ 5 und jedes K ⊂ Q(ζ_m) mit p ∤ m, also auch für Kolyvagin-Leiter;
   - (i): Bild ⊇ SL₂(Z_p), aus SURJ plus Serres Hebung für p ≥ 5;
   - (ii)(a): ζ_p ∉ Q(ζ_m).
   - Unbedingt erhältlich:
     - Thm 1.4(b): θ_K ∈ Fitt₀^{Z_p[G]}(Sel^∨_{p,E/K}). Das # entfällt, weil E semistabil ist (Rem 1.5(a)).
     - Thm 1.4(a): θ_K ∈ I^{r_p}. Kolyvagin-ℓ liegen nicht in C_× (Lemma 4.8: ℓ·Eul_ℓ hat Augmentation #E(F_ℓ) ≡ 0), also c(K) = 0.
   - Das ist die einseitige ganzzahlige Fitting-Inklusion **mit** den singulären lokalen Beiträgen. BH ersetzen (20) durch modifizierte Nekovář–Selmer-Strukturen, Det = ℓ·Eul_ℓ und ν^{(ℓ)} (Thm 2.10(d), §4).
   - Abstieg (EXTERN, Kurihara/Kim-Standardlemma): δ_n ∈ Fitt₂(X_p) mod I_n für ν(n) = 2. Für jedes p erreichbare Paare, die bisher an Kims Hypothesen hingen, sind damit unabhängig von Kim 1.8 eingeschlossen; nur die Hypothesen von BH werden gebraucht.
3. **Warum die Inklusion kein D liefert (Refuter confirmed 0.80):**
   - Die Inklusion liefert nur „δ_n ist eine p-Einheit ⇒ Fitt₂(X_p) = Z_p“ (hinreichende Richtung).
   - Jedes feste n ist nur für p | gcd(ℓ₁−1, ℓ₂−1) zulässig. Also braucht man pro p einen Zeugen n(p) mit δ_{n(p)} ≢ 0.
   - Dessen Existenz ist M₂(p) = 0. Die Richtung Ш[p] = 0 ⇒ Zeuge existiert ist Kurihara-Vermutung bzw. Kim Thm 1.10, also **BEDINGT** und keine reine Äquivalenz.
4. **Exakte fehlende Vergleiche für eine Rang-2-Leittermidentität an Kolyvagin-Leitern (Refuter prototype 0.70, um M4/M5 ergänzt):**
   - M1 (lokal): Azyklizität bei ℓ | m. Von BH für die Inklusion **repariert**, nicht für den Leitterm.
   - M2 (Bockstein = Mazur–Tate-Paarung): Burns–Macías Castillo Thm 10.3 fehlt in Hyp-1.2-Allgemeinheit (BH Rem 1.8(b)). **OFFEN.**
   - M3 (Leitkonstante): z_Q = L^alg·η^alg (algebraische GPR, BKS Conj 3.4/Prop 4.4). **OFFEN, Annahme verboten.**
   - M4 (Regulatordefinitionsbereich): Z_p⊗E_S(Q) = Z_p⊗E(Q) braucht 2.2(iii). Bei p | #E(F_ℓ) schrumpft E_S, und der MT-Regulator selbst ändert sich (Faktor J_S, BKS (9)). **OFFEN.**
   - M5 (Normierung): Der Vergleich θ_{F,m} ↔ θ_{F,S} (BKS (10)) nutzt Euler-Faktoren bei ℓ | m. An Kolyvagin-Primzahlen sind das Nicht-Einheiten. **OFFEN.**
   - Nächste Probe (discovery): M4/M5 für ein Paar n = ℓ₁ℓ₂ ausschreiben, also J_S und Eul_ℓ explizit im Z/g-Rahmen von H-R10-A1. Vorhersage: Der Faktor ∏#E(F_ℓ)/ℓ aus (9) erzeugt genau die c₁c₂-Normierung aus Befund N.
5. **Taxonomie (fixiert; die vier Ziele sind nicht austauschbar):**
   - (T-a) **Endlicher Primträger**: Ш[p] = 0 für fast alle p.
   - (T-b) **Endliche Primärtiefe** bei einem p: Ш[p^∞] endlich, also cork = 2, also ein Tiefe-2-δ_n ≠ 0 in Z_p (Kim 1.8).
   - (T-c) **Rationaler Abstieg mod p**: μ_p ≡ K (mod p) mit festem K ≠ 0 für fast alle p. Das ergibt (T-a) außerhalb K, aber nicht umgekehrt, und keine Tiefe bei p | K.
   - (T-d) **Voller integraler Abstieg**: A(n) = K·M^int(n) in G₁⊗G₂⊗Z[1/S]. Das ergibt (T-a) und, BEDINGT auf tiefe Paare mit M^int p-Einheit bei p | K, auch (T-b) mit Tiefe ≤ v_p(K). Dann ist D = K·∏_{p∈S} (separat).
   - Stand: (T-b) ist bei 5005 p bekannt (Stein–Wuthrich, ZITAT) und bei p = 5 (Kim, ZITAT). (T-a), (T-c) und (T-d) sind OFFEN.

**Ergebnis:** D ist nicht konstruiert.
- Die erreichbare einseitige Inklusion (BH 1.4(b)) ist jetzt an Kolyvagin-Leitern gültig, liefert aber nur die hinreichende Richtung pro p.
- Fehlende arithmetische Vergleiche: M2 und M4 (Höhenpaarungsvergleich mit verkleinertem E_S an singulären ℓ), M5 (Euler-Faktor-Normierung) und M3 (GPR-Konstante). M2, M4 und M5 sind lokale bzw. Pairing-Vergleiche ohne Vermutungsgehalt, aber unbewiesen. M3 ist genau die globale Gleichmäßigkeit.

## 2026-12-11 — Owner-Entscheid + Sichtbarkeit (Agashe–Stein, Jetchev–Stein, Tamiozzo 2402.07317v1)

**Kritischer Pfad:** Der Klassengruppenweg (PS-CL) ist **entfernt**. Er bleibt nur als Literaturknoten, Status „Umformulierung + Zusatzbedingung“.

**Quellen:**
- Tamiozzo 2402.07317v1, Volltext §1–4 gelesen.
- Modulgrad 40 und a_389 = +1 aus PARI `ellmoddegree`/`ellap`; das ist eine triviale Invariantenabfrage, kein Experiment. Damit ist die Reduktion bei 389 **split multiplikativ** (ε = a_389 = +1, Rang 2).

### VIS-1 (BEWIESEN, elementar; verallgemeinert Owner-Punkt 1)
- Aussage: Sei ι: E ↪ A über Q und n(ι) ≥ 1 der Erzeuger des Ideals {ψ∘ι : ψ ∈ Hom_Q(A,E)} ⊂ End(E) = Z (E ohne CM). Dann wird jede über ι sichtbare Klasse c ∈ H¹(Q,E) von n(ι) annulliert.
- Beweis: Wähle ψ mit ψι = n. Aus ι_*c = 0 folgt n·c = ψ_*ι_*c = 0. ∎
- Spezialfall A = J₀(389), ι = π^*, ψ = π_*: n | 40. Also gilt **Ш_vis(J₀(389)) ⊂ Ш[40]**, was mit Tamiozzo §3.3 / Cremona–Mazur übereinstimmt.
- **Korrektur zur Owner-Formulierung:** 40 annulliert nur den **sichtbaren** Teil. Für p ∤ 10 ist Ш[p] in J₀(389) gar nicht sichtbar, statt „injektiv“ abgebildet zu werden. Eine Aussage über den unsichtbaren Teil folgt nicht.

### Tamiozzo, Anwendbarkeit auf 389a1 (ZITAT + Prüfung)
- Cor 4.1.2 verlangt N quadratfrei und kein CM, p > 3, p ∤ N, sowie:
  - (1) ρ̄ surjektiv: SURJ ✓.
  - (2) Wenn q | N und q ≡ ±1 mod p, muss ρ̄ bei q verzweigt sein: v_389(Δ) = 1 ⇒ immer verzweigt ✓.
  - (3) Bei supersingulärem p braucht es ein q | N mit **nicht-split** multiplikativer Struktur (ramifizierte Erweiterung von μ durch μχ, μ unverzweigt quadratisch). 389a1 ist bei 389 **split** (a_389 = +1), also ✗.
- ⇒ Jedes c ∈ Ш(E)[p] ist modular für **gut gewöhnliche** p ≥ 5, p ≠ 389 (BEDINGT, ZITAT). **Supersinguläre p sind nicht abgedeckt.**
- Die Stufe ist N·l mit l = ℓ₁⋯ℓ_r, r = dim Sel(K, E[p]) ≥ 2 (Rem 4.2.6; r lässt sich nicht auf dim Ш[p] reduzieren). Die ℓ sind p-zulässige Level-Raising-Primzahlen.
- Im Beweis gilt Φ = E[p] = E ∩ E^⊥ und damit n(ι) ≡ 0 mod p **per Konstruktion**.

### VIS-2 (Abstieg auf feste Stufe) — Ergebnis: präzise Obstruktion, kein neuer Mechanismus
- Behauptung (BEDINGT 0.75; EXTERN: Faltings' ganzzahlige Tate-Isomorphie Hom(A,E)⊗Z_p ≅ Hom_G(T_pA,T_pE), Brauer–Nesbitt, Carayol-Gitterlemma bei absolut irreduziblem ρ̄, Ribet-Level-Raising):
  - Für jedes feste M gibt es eine endliche Menge P_M von Primzahlen p mit folgender Eigenschaft: f ≡ g mod 𝔭 für eine Eigenform g ≠ f der Stufe | 389M, oder p | 40·∏_{q|M}((q+1)² − a_q²), oder p ∈ {2,3}.
  - Für p ∉ P_M ist keine Klasse ≠ 0 in Ш(E)[p] in irgendeiner J₀(389M)-modularen abelschen Varietät sichtbar.
- Beweisskizze:
  - Sichtbar mit p-Teil ≠ 0 heißt nach VIS-1, dass p | n(ι) gilt.
  - Nach Faltings ganzzahlig ist das gleichbedeutend damit, dass T_pE kein Galois-Retrakt von T_pA ist. Dann gilt E[p] ⊂ E^⊥ (E[p] ist irreduzibel), und ρ̄_f ist ein JH-Faktor von A_g[𝔭] für eine Komponente g von E^⊥.
  - Für g = f (isotypischer Teil) liefert das Gitterlemma T⊗L mit saturiertem T_pE, also einen Retrakt; Widerspruch.
  - Für g ≠ f liefert das eine Kongruenz. Bei fester Stufe gibt es nur endlich viele Kongruenzprimzahlen, nämlich Kongruenzmodul plus Ihara/Ribet-Matrix [[q+1, a_q], [a_q, q+1]].
- **Folge (BEDINGT wie oben):** „Ш[p] ist für alle p auf einer festen Stufe 389M sichtbar“ ⇔ Ш[p] = 0 für alle p ∉ P_M.
  - Ein Abstieg auf feste Stufe ist also **äquivalent zum Ziel**, kein Mechanismus.
  - Die Indizes beim Level-Lowering sind genau n(ι). Sie werden durch p | (ℓ+1)² − a_ℓ² erzwungen, und jede feste Level-Raising-Primzahl ℓ ist nur für endlich viele p zulässig.
  - Das ist **dieselbe Struktur wie die eingeschränkte untere Schranke** bei Kurihara-Hilfsleitern (R10, DO-NOT-RE-ATTACK): Hilfsobjekte gelten pro p, kein festes Objekt deckt unendlich viele p.
- **DO-NOT-RE-ATTACK:** Abstieg sichtbarer Klassen auf feste Stufe über Degenerations-/Hecke-Korrespondenzen als unabhängiger Weg zu D.
- Offen bleibt nur die bekannte Gleichmäßigkeit. Sichtbarkeit liefert pro p (gut gewöhnlich) eine geometrische Realisierung, aber keine Größenschranke.
- Nächste Probe (discovery): die Schritte „Faltings ganzzahlig ⇒ Retrakt“ und „isotypischer Teil ⇒ T⊗L“ schriftlich gegen Jetchev–Stein 2007 §3–4 prüfen.
- **Refuter-Urteil VIS (frischer Kontext, 2026-12-11):**
  - **VIS-1: confirmed 0.93.** n(π^*) ist genau 40: E ist optimal, ker π_* ist zusammenhängend, und E kommt in J₀(389) nur einmal vor, also ist jede Einbettung ±π^*.
  - **T: confirmed 0.90.** Hypothese (3) scheitert auch dann, wenn 389 ≡ −1 mod p, weil die Reihenfolge der Erweiterung umgekehrt ist. Supersinguläre p (107, 599, 1049, 2957, …) sind nicht abgedeckt.
  - **VIS-2: prototype 0.80.**
    - Korrektur eingearbeitet: statt „E[p] ⊂ E^⊥“ gilt „p | n(ι) ⇒ (A_E ∩ B′)[p] ≠ 0“, mit A_E dem f-isotypischen Teil und B′ dem Komplement ohne f-Faktor. Daraus folgt ρ̄_f ⊂ B′[p]^{ss}, also eine Kongruenz mit g ≠ f.
    - Der Faktor ∏((q+1)² − a_q²) ist redundant.
    - Die Endlichkeit von P_M folgt aus starker Multiplizität eins.
  - Gewinn für das Ziel D: **keiner** (Klärungslemmata).

## 2026-12-11 — ACC-1: Kurihara-Kern kur4 / eval389.S (native Beschleunigung)

**Status: empirische Evidenz (Rechenwerkzeug), kein Beweisbeitrag.** Keine neue mathematische Aussage; Beschleunigung dient nur künftigen Zertifikaten.

Änderungen gegenüber kur2/kur3:
- (a) Mathematische Elimination: Nach H-R10-A1 genügt EIN Lauf mod g_odd = odd(gcd(ℓ1−1, ℓ2−1)). Er liefert δ für alle p | g_odd zugleich, statt einen Lauf je p.
- (b) Divisionsfreie Reduktion mod 389 (Magic-Multiplikation) und eine inv-Tabelle statt einer 389²-Tabelle.
- (c) Zähler a mod ℓ1, a mod ℓ2 statt Division; Akkumulation ohne Reduktion je Term.
- (d) Handgeschriebener x86-64-Kern `src/eval389.S`:
  - Kettenbruch-Auswertung mit branchless cmov für Quotienten 0..3;
  - f64-Division mit ±1-Korrektur, sonst seltener `div`-Pfad.

Kein AVX-512 und keine GPU auf dem Host (Broadwell, 8 Kerne). PTX/SASS ist daher nicht anwendbar.

| # | Hypothese | Probe | Ergebnis | Urteil |
|---|---|---|---|---|
| ACC-1a | kur4/kur4a liefern dieselben Symbolwerte wie die Referenz | `check` (187 Fälle) | ok=187 bad=0 (beide) | CONFIRMED |
| ACC-1b | asm ≡ Rust-Evaluator | `equiv 20000000` (Zufalls-a,n bis 2^36) | bad=0 | CONFIRMED (Stichprobe, kein Beweis) |
| ACC-1c | δ end-to-end ≡ kur2 | Paar 15959·36563 (p=101) | kur4=kur4a=kur2=92 | CONFIRMED |
| ACC-1d | δ end-to-end ≡ Manifest | Paar 15959·212909 (p=101) | 40 = manifest_cr.tsv | CONFIRMED |
| ACC-1e | asm schneller als Rust | `bench 1000000000 5000000 17113933721`, 5× verschränkt | Rust 285–314 ns/eval, asm 225–271 ns/eval | CONFIRMED (+15–20 %) |
| ACC-1f | kur4a schneller als kur2 end-to-end | 15959·36563, 3 Threads, n=3 verschränkt | kur4a 20.2/20.9/21.2 s vs kur2 46.1/47.6/47.0 s | CONFIRMED (×2.25, Spanne ×2.17–2.35) |

Anmerkungen:
- Störgröße: geteilte Maschine, Load 5–8. Spannen sind oben angegeben.
- Der Zusatzgewinn aus (a) kommt hinzu, wenn g_odd mehrere Primzahlen enthält. Bei den gemessenen Paaren ist g_odd=101, also gibt es hier keinen Zusatzgewinn.
- Restkosten ≈ 500 Zyklen/eval, vermutlich Sprungfehlvorhersagen und serielle Mod-Ketten. Das ist nicht mit Zählern gemessen (keine HW-Counter auf dem Host).

Reproduce (Commit-Basis 544c9aa, rustc 1.100.1, GNU as 2.38, 2026-12-11):
sha256-Präfixe: kur4.rs 2fcca0e372f84e34, eval389.S 66cb7f80f5af6204, manin.txt 1483d0ad1b25ee60, check.txt 39f4e55a55c7626a.
```
cd /root/BSD-001/kurihara
~/.cargo/bin/rustc -O -C target-cpu=native -o kur4 src/kur4.rs
as -o eval389.o src/eval389.S && ~/.cargo/bin/rustc -O -C target-cpu=native --cfg asm -C link-arg=eval389.o -o kur4a src/kur4.rs
./kur4a check && ./kur4a equiv 20000000
./kur4a pair 15959 11 36563 2 3     # erwartet delta[101]=92
./kur4a pair 15959 11 212909 2 6    # erwartet delta[101]=40
```

### ACC-1 Refuter (2026-12-11): confirmed, 0.88
- Zusammengesetztes g_odd=105 (Paare 211·421, 631·1051, 211·1051): kur4a δ_3,δ_5,δ_7 = kur3 rawpair in 9/9 Fällen. Damit ist die Bündelung über alle p | g_odd geprüft.
- asm gegen i128-Referenz: 1.8 Mio. Fälle mit n in 2^39–2^40.6 plus Fibonacci-Paare bis 2^50, 0 Abweichungen. Testprogramm: Scratchpad `t.rs`, nicht dauerhaft gespeichert.
- Magic-Mod versagt erst bei x=269576; die Grenze 269513 ist also konservativ.
- **Korrektur zu ACC-1e:** Die Angabe „asm +15–20 %“ ist nur ein Mikrobenchmark. End-to-end bringt der asm-Kern nur ≈12 % (kur4 25.1 s vs. kur4a 22.0 s). Der Großteil des Faktors 2.2 (≈1.93×) stammt aus den Rust-seitigen Eliminationen (b)–(c).
- Offen: End-to-end-Zeitmessung mit n≥3 bei Load <2.

## 2026-12-11 — XY-1: Die unbeobachtete Mischkomponente F_p·XY (Owner-Auftrag)

**Scope-Korrektur (Owner, 2026-12-11):** M2, M4 und M5 sind aus dem kritischen Pfad entfernt. Selbst wenn sie geschlossen werden, liefern sie kein globales Nichtverschwinden (Bullach–Honnor Rem. 1.8(b), Angabe des Owners). M3 war schon zuvor kein Pfad mehr.

**XY-0 (BEWIESEN, elementar).**
- Setting: A_p = F_p[X,Y]/(X²,Y²), π₁: Y↦0, π₂: X↦0.
- Es gilt ker π₁ = (Y) = ⟨Y, XY⟩ und ker π₂ = ⟨X, XY⟩, also ker π₁ ∩ ker π₂ = F_p·XY.
- Für den XY-Koeffizienten c_XY gilt c_XY(Z + tXY) = c_XY(Z) + t.
- Korrektur am Owner-Text: Dort steht „XY(Z+tXY) = XYZ+t“. Das ist falsch notiert, denn XY·XY = 0. Gemeint ist der Koeffizient c_XY.
- Für das Bild θ_n = a + bX + cY + dXY mit n = ℓ₁ℓ₂ ∈ N₁ ist d bis auf eine Einheit gleich δ̃_n^(1).
- Analogon im PNP-Korpus: T84 Thm 3 (/root/fruits/research/PNP-001/theory/T84-…). Ein Zustand der Form ψ∘L mit linearem L kann ker L nicht trennen.
- Analogon in YM: T082 Thm 1. Dort steckt die Information vollständig im Schur-Komplement, und dieses Komplement braucht eine eigene Kontrolle.

**XY-1 Rekonstruktionsidentität (BEDINGT).** Quelle: ZITAT Kim 2203.12159v6, Thm 1.10 und der Beweis in §6 auf S. 33. Primärtext gelesen am 2026-12-11.

Hypothesen:
- p ≥ 5, ρ̄ surjektiv (SURJ);
- Manin-Konstante: für semistabiles E ohne Bedingung;
- ~~E(Q_p)[p] = 0, das heißt a_p ≠ 1 (nicht-anomal); diese Ausnahmemenge ist möglicherweise unendlich, aber dünn;~~
- Tamagawa-Zahl = 1;
- p ≠ 389.

Dann gilt für n = ℓ₁ℓ₂ ∈ N₁:
- (⇒, Kim S. 33) Aus δ̃_n^(1) ≠ 0 folgt Sel_n(Q,E[p]) = 0. Also ist loc_n: Sel(Q,E[p]) → ⊕_{ℓ|n} E(F_ℓ)⊗F_p injektiv. Daraus folgt dim Sel = 2, also Ш[p] = 0, und R_n(p) ≠ 0.
  Dabei ist R_n(p) := det(λ_{ℓ_i}(P_j)), mit λ_ℓ: E(Q)/p → E(F_ℓ)/p ≅ F_p und einer Basis P₁, P₂ von E(Q) ≅ Z².
- (⇐, eigene Lesart von Kim Lem. 2.4, (5.1), (5.3) und MR04 Thm 5.1.1; zusätzlich bedingt auf κ^{Kato,(1)} ≠ 0):
  - Aus Ш[p] = 0 und R_n(p) ≠ 0 folgt, dass loc_n bijektiv ist.
  - Mit Lem. 2.4 zweimal angewandt folgt Sel_n(Q,E[p]) = 0, also Sel_{0,n} = 0 und coker = 0.
  - Dann ist ord κ_n = 0, und nach (5.3) ist ord δ̃_n = 0.
- **Zusammen:** δ̃_n^(1) ≠ 0 ⟺ [Ш(E/Q)[p] = 0] ∧ [R_n(p) ≠ 0].

**XY-2 Uniforme Kontrolle des Regulatoranteils (BEWIESEN, eigener Beweis; Refuter ausstehend).** Für jedes p ≥ 5 gibt es unendlich viele Paare n = ℓ₁ℓ₂ ∈ N₁ mit R_n(p) ≠ 0.

Beweis:
- Es ist E(Q)/p ≅ F_p², weil E(Q) ≅ Z² torsionsfrei ist.
- Setze L = Q(E[p], p⁻¹E(Q)). Nach Sah ist H¹(GL₂(F_p), E[p]) = 0, weil Skalare ≠ 1 enthalten sind. Mit Surjektivität und absoluter Irreduzibilität folgt Gal(L/Q(E[p])) ≅ Hom(E(Q)/p, E[p]) (Bashmakov–Ribet).
- Wähle τ ∈ Gal(Q(E[p])/Q) unipotent und ≠ 1. Dann ist det τ = 1, also ℓ ≡ 1 mod p, und tr τ = 2, also a_ℓ ≡ 2. Außerdem ist E[p]/(τ−1) ≅ F_p.
- Die Lifts von τ in Gal(L/Q) bilden eine Nebenklasse φ₀ + Hom(E(Q)/p, E[p]). Der Kummerwert λ_ℓ(P) ist das Bild von φ(P) in E[p]/(τ−1).
- Damit sind λ(P₁) ≠ 0, λ(P₂) = 0 für ℓ₁ wählbar und λ(P₁) = 0, λ(P₂) ≠ 0 für ℓ₂.
- Chebotarev liefert unendlich viele solche ℓ₁ ≠ ℓ₂. Für sie ist det = λ₁(P₁)·λ₂(P₂) ≠ 0. ∎

**Folgerung und präzise Obstruktion (Stand 2026-12-11):**
- Der Lokalisierungsanteil der XY-Komponente (R_n) ist für alle p ≥ 5 uniform kontrolliert.
- Der verbleibende, unkontrollierte Anteil ist genau das Bit [Ш(E/Q)[p] = 0].
- ~~Es gilt Ш[p] = ⋂_v ker(loc_v | Sel). Deshalb kann keine Observable, die nur aus Lokalisierungen und Frobenius-Daten gebaut ist, diesen Anteil sehen. Dazu gehören Normrelationen, alle Chebotarev-Wahlen und R_n. Das ist das Gegenstück zu T84 Thm 3.~~
- ~~Ein explizites D ≠ 0 mit „δ̃_n^(1) ≠ 0 für ein n, für alle p ∤ D“ ist damit äquivalent zu „Ш(E/Q)[p] = 0 für fast alle p“ für die Rang-2-Kurve 389a1. Das gilt unter den Hypothesen oben, nicht-anomale p ausgenommen.~~
- Diese Aussage ist eine bekannte offene Frage (EXTERN: Für keine Kurve vom Rang ≥ 2 ist sie bewiesen). Wir behaupten keine Unmöglichkeit.
- **D ist nicht konstruiert.** Diese Route liefert eine Faktorisierung, kein D.

## 2026-12-11 — INF-1: Schwächeres Zwischenziel #{p : Ш(389a1)[p] = 0} = ∞ (Owner)

**Quellenlage:**
- LMFDB 389a1: Ш_an ≈ 1. Das ist eine analytische Ordnung, nicht die bewiesene Gruppenordnung. Die Gegenbehauptung von Gemini, „Ш ist trivial, verifiziert“, ist damit nicht belegt.
- Die folgenden Angaben sind EXTERN, die Primärtexte habe ich nicht selbst gelesen:
  - Jaswal (9.12.2026): Für keine Kurve vom analytischen Rang ≥ 2 ist Ш[p] = 0 auch nur für unendlich viele p bewiesen.
  - Die Prove2Me-Mission zu 389a1 führt beide Endlichkeitsfragen als offen.
- Beides ist konsistent mit der Folgerung in XY-1.

**GAL-H (BEWIESEN, klassisch; Owner-Punkt 3 geprüft):**
- Sei G = Gal(Q(E[p])/Q) = GL₂(F_p) für p ≥ 5. Das Zentrum enthält z = 2·I.
- Die Abbildung (c_z, z·) induziert auf H^i(G, M) die Identität. Da c_z auf G trivial ist, folgt (2−1)·H^i = 0, also H^i(G, E[p]) = 0 für alle i ≥ 0 (Sah).
- Die Fünf-Term-Sequenz mit H¹ = H² = 0 ergibt H¹(Q, E[p]) ≅ Hom_G(G_K^ab, E[p]) mit K = Q(E[p]). Für H¹ unverzweigt außerhalb von S gilt das analog.
- Das ist Standard und bereits in XY-2 benutzt. Es ist keine neue Kontrolle über Ш.

**Mechanismusanalyse für INF-1** (Obstruktion; keine Unmöglichkeitsbehauptung):
- Jedes bekannte hinreichende Kriterium für Ш[p] = 0 ist eine Nicht-Teilbarkeitsbedingung „Q(p) ≢ 0 mod p“ an eine Größe Q(p), die selbst von p abhängt:
  1. Kim/Kurihara: δ̃_n mit n = ℓ₁ℓ₂ ∈ N₁(p), wobei ℓ_i ≡ 1 mod p gilt, also ℓ_i > p. Ein festes Paar bedient nach H-R10-A1 nur die endlich vielen p | g_odd.
  2. Kato + Schneider/Perrin-Riou (benutzt in Stein–Wuthrich): Normierte p-adische L-Leitkoeffizienten gegen den p-adischen Regulator Reg_p. Reg_p hängt über p-adische Logarithmen bzw. σ-Funktionen von p ab.
- Die Unendlichkeit der Primzahlen, die eine solche Bedingung erfüllen, ist schon im einfachsten Fall G_m offen. Dort geht es um nicht-Wieferich-Primzahlen, also q_p(2) ≢ 0 mod p.
  - Diese sind unbedingt nicht als unendlich bewiesen.
  - Bekannt ist es nur unter abc (Silverman 1988, J. Number Theory 30). Die Quelle ist aus dem Gedächtnis zitiert, also EXTERN.
- Folgerung:
  - ~~INF-1 verlangt auf allen bekannten Wegen mindestens einen Wieferich-artigen Unendlichkeitssatz für die Familie Q(p).~~
  - Die Struktur wie in XY-1 bleibt: Q(p) zerfällt in einen lokal kontrollierten Anteil und den globalen Ш-Anteil.
  - Für INF-1 liegt kein Mechanismus vor. Es wird kein neuer Forschungszweig eröffnet.

### XY-1 Refuter-Urteil und Korrekturen (2026-12-11)

Urteile: XY-1 (⇒) confirmed 0.85; XY-1 (⇐) confirmed 0.80; XY-2 confirmed 0.85. Die Folgerung ist teilweise widerlegt (kill 0.85). Die durchgestrichenen Zeilen oben werden wie folgt ersetzt:

- **Hypothesen korrigiert:**
  - Statt „a_p ≠ 1“ gilt die Bedingung E(Q_p)[p] = 0, also t = 0 (Kim Lem. 3.3). a_p ≢ 1 mod p ist hinreichend, aber nicht notwendig. Für p = 5 ist auch a_5 = −4 anomal.
  - Zusätzlich muss Frob_ℓ für ℓ | n nichttrivial unipotent sein. Kims P₁ erlaubt Frob = id; dann ist E(F_ℓ)⊗F_p zweidimensional.
  - XY-2 braucht SURJ (bzw. absolute Irreduzibilität) explizit.
- **Bedingung κ^(1) ≠ 0 (für ⇐):** Sie folgt aus ord δ̃^(1) < ∞, also aus M_∞ = 0. Das liefert Castella–Sano Thm B (Ledger, gelesen) für gute gewöhnliche p und für gute supersinguläre p (N quadratfrei). Damit ist (⇐) für alle guten p ≥ 5 mit SURJ und t = 0 BEDINGT nur auf SURJ und C–S Thm B.
- **Ш-Beschreibung falsch:** ⋂_v ker loc_v ist Ш¹(Q,E[p]). Ш[p] ist dagegen Sel/(E(Q)/p).
  - Korrekt ist: Keine Observable, die nur aus E(Q) und Frobenius-Daten gebaut ist (z. B. R_n), kann Ш[p] sehen.
  - loc_n auf Sel selbst sieht Ш[p] dagegen über dim Sel.
- **„Äquivalent zu Ш[p] = 0 für fast alle p“ war überzogen.**
  - Ein explizites D liefert Ш[p] = 0 nur für p ∤ D außerhalb der möglicherweise unendlichen Menge der anomalen p.
  - Umgekehrt liefert Ш[p] = 0 für fast alle p nur die Existenz eines D, kein explizites.

## 2026-12-11 — DESC-1: Quadratische Erweiterungen und feste Abstiege (Owner-Prüfung)

Vom Owner hereingereichte Fremdantwort: „Sel_p(E/K) ≅ E(K)/p für fast alle p unter milden Voraussetzungen (Serre-Offenheit), also Ш[p] = 0 bis auf endlich viele p, bewiesen“. **WIDERLEGT als Beleg.**
- Offene Galoisbilder kontrollieren H¹(G, E[p]) (GAL-H), nicht aber Sel/(E(K)/p).
- Für Rang ≤ 1 gilt die Aussage (Gross–Zagier–Kolyvagin). Für Rang ≥ 2 ist sie offen (INF-1; Jaswal EXTERN).
- DO-NOT-RE-ATTACK.

Owner-Punkte, geprüft (alle BEWIESEN, klassisch):
- **(Q1)** L(E/K,s) = L(E,s)·L(E^(d),s), also r_an(E/K) = 2 + r_an(E^(d)) ≥ 2. Kein quadratischer Körper aktiviert Gross–Zagier–Kolyvagin für die Rang-2-Komponente.
- **(Q2)** Für ungerades p gilt Ш(E/K)[p^∞] ≅ Ш(E)[p^∞] ⊕ Ш(E^(d))[p^∞]. Das ist die ±-Eigenraumzerlegung unter Gal(K/Q), da 2 invertierbar ist. Die Rang-2-Komponente bleibt unverändert.
- **(Q3)** cor∘res = [K:Q] = d, also d·ker(res) = 0. Ein fester Körper K kann p-primäre Ш-Klassen nur für p | d töten, und res ist für p ∤ d injektiv. Damit ist kein uniformer Annihilator durch einen festen Basiswechsel möglich.

Kim (Sep. 2026, abgeleitete Heegner-Punkte) und Jetchev–Lauter–Stein (2009) sind EXTERN, nicht gelesen. Auch dort liegt keine Kontrolle über alle Primzahlen vor (Owner-Angabe).

### INF-1 Refuter-Urteil (2026-12-11)

Urteile:
- GAL-H: confirmed, 0.92.
- Mechanismusanalyse: research, 0.6 (heuristisch).
- Wieferich-Fakten: 0.85. Die Analogie ist aber überzogen.

Korrekturen:
- **GAL-H:**
  - Gilt für jedes ungerade p, sofern das Bild von ρ̄_p einen Skalar ≠ 1 enthält (z. B. bei SURJ). „G = GL₂(F_p)“ ist eine Annahme.
- **Durchgestrichener Satz zu INF-1 („verlangt auf allen bekannten Wegen mindestens …“):**
  - Er ist ein unbewiesener Notwendigkeitsanspruch und wird neu eingestuft: **OFFEN/heuristisch**.
  - Eine Reduktion in irgendeiner Richtung zwischen INF-1 und dem Wieferich-Problem ist nicht gezeigt. Die Silverman-Angabe bleibt EXTERN.
- **Formulierung „jedes bekannte Kriterium“:**
  - Gemeint ist: jedes heute *verifizierbare* Kriterium.
  - Die Endlichkeit von Ш ist p-unabhängig und impliziert Ш[p] = 0 für fast alle p. Sie ist aber selbst offen.
- **Liste der Wege ergänzt:**
  - Heegner/Kolyvagin ist nicht auf Rang ≤ 1 beschränkt. Kolyvagins Strukturtheorem und W. Zhangs Beweis der Kolyvagin-Vermutung (EXTERN, nicht gelesen) bestimmen die Selmerstruktur auch in höherem Rang.
  - Dieser Weg liefert aber wieder eine p-abhängige Bedingung κ_n ≢ 0 mod p.
- **Stein–Wuthrich-Weg:**
  - Zusätzlich offen ist, ob Reg_p ≠ 0 gilt (Schneider-Vermutung).
  - Für supersinguläre p sind Kobayashi bzw. Sprung nötig.

## 2026-12-11 — INF-2: Revision von INF-1 nach Matsusaka/Bachmann (Determinantenmethode)

**Scope-Korrektur zu INF-1 (2026-12-11):**
- Die Aussage „unendlich viele Nicht-Wieferich-Primzahlen sind unbedingt offen, nur unter abc bekannt“ ist **überholt**.
- Bachmann, arXiv 2612.09531v1 (6.12.2026), beansprucht einen unbedingten Beweis. ZITAT: Primärtext vollständig gelesen am 2026-12-11.
- Die Methode stammt aus Matsusaka, arXiv 2611.36287v1 (26.11.2026). Dort wird bewiesen: Z_A(3) ≠ 0 oder Z_A(5) ≠ 0. ZITAT, gelesen.
- Die Wieferich-Analogie in INF-1 entfällt damit als Barriere-Argument. Sie war ohnehin nur als OFFEN/heuristisch eingestuft.

**Nachvollzug des Arguments (Bachmann, Wieferich-Fall; Hand-Check):**
- **(B1) Seki-Formel (Lemma 1):** p > 5 ist genau dann Wieferich, wenn Σ_{p/3<n<p/2} (−1)^{n−1}/n ≡ 0 mod p.
- **(B2) p-unabhängige Matrix K_m:** K_m ∈ M_{2m}(Q) entsteht aus Partialbrüchen von E_{a,r}(t)·O_{b,s}(t).
  - Die Kerne sind 1/(t±u)^k und damit verschiebungsinvariant.
  - Die Summe über das Intervall S_p reduziert sich auf Randterme F(α), F(β), die nicht von p abhängen (Lemma 2).
  - Unter (B1) gilt K_m ≡ Σ_{t∈S_p} (Spalte E(t))·(Zeile O(t)) mod p. Also ist rank_{F_p} K_m ≤ |S_p| ≤ p/12 + 1 für alle 6m < p < 24m.
- **(B3) Nichtverschwinden:** Für die Primzahl q = 24m+1 hat K_m mod q vollen Rang (Interpolationsargument, Lemma 3). Also ist det A_m ≠ 0.
- **(B4) Archimedische Schranke:** log|det A_m| ≤ (13+o(1))m², denn die Nennerbereinigung über lcm-Faktoren ergibt nach dem PNT log L(N) = N + o(N) (Lemma 4).
- **(B5) Akkumulierte Teilbarkeit:** p^{2m−rank} | det A_m. Summiert über 6m < p < 24m ergibt das ≥ (27/2+o(1))m² (Matsusaka Lemma 4.2). Widerspruch.
- Hand-Check der Struktur: keine Lücke gefunden. Konfidenz 0.8; Rest: Lemma 3 und die Integralität in Lemma 4 habe ich nur gelesen, nicht nachgerechnet.
- Lean-Check läuft: Repo henrik3141/NonWolstenholmeWieferichLean, Lean v4.36.0, Mathlib fc4f59e5. Vorbefund:
  - 4516 Zeilen, grep findet kein sorry/axiom/admit/native_decide.
  - main_theorem ist mit Mathlib-Standardbegriffen formuliert: ¬ p² ∣ 2^(p−1) − 1.

**Übertragung auf 389a1 — Prüfung der vier Pflichten:**
- Der Mechanismus braucht als Kernzutat **(T2)** eine **p-unabhängige** Familie A_m.
- Die schlechte Bedingung bei p muss über eine exakte Identität vom Typ (B1) erzwingen, dass A_m mod p über einen Raum der Dimension R(m,p) < 2m faktorisiert.
- Und es muss Σ_p (2m − R) log p ≫ log|det A_m| gelten.

Stand für Ш(E)[p] ≠ 0 bei 389a1 (OFFEN; keine Unmöglichkeitsbehauptung):
1. **Kim/Kurihara (Fitting):**
   - Ш[p] ≠ 0 ergibt nach XY-1 δ̃_n ≡ 0 mod p für alle n = ℓ₁ℓ₂ ∈ N₁(p).
   - Hier ist ℓ_i ≡ 1 mod p, also ℓ_i > p. Die Summen laufen über (Z/n)^× mit n > p² und tragen diskrete Logarithmen als Gewichte.
   - Weder Indexmenge noch Gewicht sind p-unabhängig. Eine (B2)-artige Randreduktion ist nicht in Sicht.
2. **Kato + p-adisches BSD:**
   - Ш[p] ≠ 0 erzwingt Teilbarkeit von L_p^*/Reg_p. Das enthält Modularsymbole [a/p^k]^+ und elliptische p-adische Logarithmen von N_p·P_i.
   - Der p-adische Regulator ist das elliptische Gegenstück zum Fermat-Quotienten (elliptische Wieferich-Bedingung). Für G_m liefert (B1) eine Intervallsumme mit dem rationalen Kern 1/n.
   - Für den formalen Logarithmus von E hat der Kern nach Honda die Form a_n/n. Er ist multiplikativ, aber **nicht verschiebungsinvariant**.
   - Damit fällt der Indexwechsel j = t ± u aus Lemma 2. Eine (B1)/(B2)-Identität für 389a1 ist nicht bekannt (Suchlog: keine; nur Hand-Analyse).
   - Selbst mit ihr wäre nur der Regulatoranteil kontrolliert. Der Anteil L_p^* bliebe getrennt zu behandeln, analog zur Zerlegung R_n × Ш in XY-1.
3. ~~**Pflichten 1, 2 und 4 (det ≠ 0, archimedische Schranke, Widerspruch) sind nachrangig:**~~ Sie setzen eine p-unabhängige Familie A_m aus (T2) voraus, die es noch nicht gibt.

**Urteil INF-2:**
- ~~Die Methode ist echt, und sie widerlegt die Barriere-Heuristik von INF-1.~~
- ~~Die Übertragung auf 389a1 scheitert vorerst an genau **einer** fehlenden Identität:~~ einer Seki-artigen Formel, die „Ш[p] ≠ 0“ (oder eine hinreichende Teilbedingung) als Kongruenz einer Summe eines festen, verschiebungsinvarianten Kerns über ein Intervall der Länge Θ(p) ausdrückt.
- Diese Rangdefekt-Implikation ist **nicht bewiesen**. Sie wird hier nicht angenommen.
- Ein A_m(E) ist nicht konstruiert, und für 389a1 gibt es kein neues Resultat.

### INF-2 Refuter-Urteil (2026-12-11)

Urteile:
- B1–B5: confirmed, 0.85.
- „Genau eine fehlende Identität“: kill, 0.8.
- Übertragung auf 389a1: research.

Korrekturen:
- **B3:** Lemma 3 braucht, dass q = 24m+1 selbst Wieferich ist. Das ist unter der Widerspruchsannahme erfüllt, und Dirichlet liefert unendlich viele solche q. det A_m ≠ 0 gilt also nur unter dieser Hypothese; als Teil eines Widerspruchsbeweises ist das korrekt.
- **Nur G_m:** Die Barriere-Heuristik ist allein für G_m widerlegt. Für elliptische Nicht-Wieferich-Primzahlen ist kein unbedingtes Resultat bekannt (EXTERN, nicht gesucht).
- **Diagnose zu eng:**
  - Verschiebungsinvarianz ist hinreichend, aber nicht notwendig. Matsusaka nutzt stattdessen Momente über n = 1..p mit Binomialbasis b_i(n−1) und abgeschnittenen MZVs ζ_n(u). Die p-unabhängigen Werte entstehen dort über das Funktional Λ (Pascal-Regel, Sakugawa–Seki).
  - Korrekte Abstraktion: Unter der schlechten Hypothese müssen wachsend viele Momente Σ_{n∈S_p} f_i(n)·g_j(n) mod p kongruent zu p-unabhängigen rationalen Zahlen sein, wobei |S_p| kleiner als die Matrixgröße ist.
  - Für 389a1 ist das eigentliche Hindernis: Die Hecke-Eigenwerte a_n tragen keine Polynom- bzw. Momentstruktur.
- **Eigenständige Hindernisse:** Die Pflichten 1, 2 und 4 sind nicht nachrangig, sondern erstrangig.
  - Die Margen sind hauchdünn: 13 gegen 13,5 (Bachmann) und 24·log 4 ≈ 33,27 gegen 133/4 = 33,25 (Matsusaka).
  - Das Nichtverschwinden ist fallspezifisch: Nullstellenzählung bei Bachmann, det K₄ ≡ 6 mod 17 mit Lucas-Selbstähnlichkeit bei Matsusaka.
- **Kato-Route:** Sie braucht für jedes p im Fenster zusätzlich p gewöhnlich, Reg_p ≠ 0 (offen) und Surjektivität.

**Nächste Probe (discovery, ungesucht):**
- Gesucht ist eine Glaisher/Seki-artige Darstellung mod p für die Mazur–Tate–Teitelbaum-Summen Σ_a [a/p]^+ q_p(a)^k. Dabei ist q_p der Fermat-Quotient; für Rang 2 ist der Grad k = 2 relevant.
- Suchbefehle: alphaXiv-Suche „Mazur-Tate-Teitelbaum Fermat quotient modular symbols congruence“; danach `research_graph`.
- **Probe ausgeführt (2026-12-11):** alphaXiv-Suche mit den Begriffen MTT, Fermat-Quotient, Modularsymbole, Determinantenmethode und Matsusaka.
  - Ergebnis: Keine Seki/Glaisher-artige mod-p-Darstellung von Σ_a [a/p]^+ q_p(a)^k gefunden.
  - Treffer 2609.08431 (zweite Ableitungen p-adischer L-Funktionen und Ш bei Rang 2): Er gilt nur für CM-Kurven. 389a1 ist nicht CM, also nicht anwendbar (nur Abstract gelesen).
  - Status: Für 389a1 gibt es keine Vorarbeit (Suchlog oben). Die Übertragung bleibt research.
- **Lean-Verifikation (2026-12-11), BEWIESEN (Lean):**
  - Setup: Repo henrik3141/NonWolstenholmeWieferichLean, Commit f4299ce, Lean 4.36.0, Mathlib fc4f59e5 (Cache).
  - Ergebnis: `lake build` erfolgreich (18288 Jobs).
  - `main_theorem`: {p prim, 5 ≤ p, p ∤ num B_{p−3}} und {p prim, p > 2, p² ∤ 2^{p−1} − 1} sind beide unendlich.
  - Axiome: nur [propext, Classical.choice, Quot.sound], kein sorryAx. Der Quelltext-grep fand weder sorry noch axiom noch native_decide.
  - Reproduce:
    ```
    git clone https://github.com/henrik3141/NonWolstenholmeWieferichLean && cd NonWolstenholmeWieferichLean
    PATH=/opt/lean/lean-4.36.0-linux/bin:$PATH lake exe cache get && lake build && lake env lean Check.lean
    ```
  - Für BSD-001 ist das nur ein G_m-Resultat. Es gibt keine Aussage über 389a1.

### INF-2 Abschluss-Status (2026-12-11): untersucht, nicht geschlossen (OFFEN)

Owner-Lemmata, von mir nachgerechnet (BEWIESEN, elementar):
- **(K) Mindestgröße der Hilfsleiter:**
  - Aus ℓ = 1 + kp mit ℓ und p ungerade folgt, dass k gerade ist. Für verschiedene ℓ₁ < ℓ₂ ergibt das ℓ₁ ≥ 2p+1 und ℓ₂ ≥ 4p+1.
  - Also ist n ≥ (2p+1)(4p+1) = 8p² + 6p + 1 > 8p², im Fenster p > 6m also n > 288m².
  - Das ist keine Unmöglichkeitsaussage.
- **(T) Tensorpotenzen sind neutral:**
  - Für A ∈ M_d gilt det(A^{⊗k}) = (det A)^{k·d^{k−1}} (Induktion über det(A⊗B) = det(A)^n·det(B)^d) und rank(A^{⊗k}) = r^k.
  - Der Rangdefekt ist d^k − r^k = (d−r)·Σ d^i r^{k−1−i} ≤ k·d^{k−1}(d−r).
  - Die archimedische Höhe skaliert exakt mit dem Faktor k·d^{k−1}, die tatsächliche p-Bewertung ebenfalls exakt. Die Rangdefekt-Schranke skaliert höchstens mit diesem Faktor.
  - Tensorieren verbessert das Verhältnis aus Teilbarkeitsbudget und Höhe also nie; die Rangdefekt-Abschätzung wird dabei eher schwächer.
  - DO-NOT-RE-ATTACK: reine Tensorverstärkung als Ersatz für arithmetische Information.

Offene Pflicht:
- Gesucht ist eine p-unabhängige Matrixfamilie A_m(E), bei der Ш(E)[p] ≠ 0 viele unabhängige lineare Relationen mod p erzwingt.
- Dabei muss Σ_p Rangdefekt·log p schneller wachsen als log|det A_m|.
- Für 389a1 ist kein solcher Mechanismus bekannt. Es werden keine weiteren numerischen Zertifikate erstellt und keine neuen Äquivalenzzweige eröffnet.

## 2026-12-11 — INF-3: Batch-Kopplung und Kompression (Owner-Vorschlag) — Einordnung

- **(a) Batch-Kopplung ist bereits H-R10-A1 (Ledger Z. 194–211, Refuter 0.90).**
  - Für ℓ₁, ℓ₂ ≡ 1 mod P mit P = ∏p und Kato-Bedingung bei jedem p | P liefert EIN Element A ∈ G₁⊗G₂ ≅ Z/g_odd alle Tests δ_p ≡ 0 ⇔ p | A.
  - Implementiert ist das als kur4 `pair` (ACC-1): ein Lauf ergibt δ für alle p | g_odd.
  - Neu ist allein die Chebotarev-Wahl im Kompositum der Q(E[p]). Für p ≥ 5 mit SURJ ist sie ohne Bedingung möglich, über Linear-Disjunktheit (Goursat; Standard, nicht neu geprüft).
- **(b) Korrektur zu „gemeinsame ganze Zahl“ (folgt aus H-R10-A1):**
  - A ist kanonisch nur als Element der endlichen Gruppe Z/g_odd, denn diskrete Logarithmen sind nur mod ℓ−1 definiert.
  - Jeder ganzzahlige Lift hängt von der Wahl der Repräsentanten ab. Seine archimedische Größe und seine Reduktion mod q für q ∤ g sind bedeutungslos.
  - Bachmanns Budget braucht aber eine **kanonische** ganze Zahl ≠ 0 mit archimedischer Schranke. Der Kurihara-Batch liefert sie nicht, und zwar unabhängig vom Größenwachstum.
- **(c) Endlicher Automat existiert bereits:**
  - [a/n]^+ wird in kur4/eval389.S als Pfad über die Kettenbruchziffern berechnet, mit 389+1 Manin-Symbolen als endlicher Ausgabetabelle (Lee–Sun-Setting; EXTERN, nicht gelesen).
  - Die Kurihara-Gewichte log_η(a) sind aber Homomorphismen auf (Z/ℓ)^×, keine Funktionen des Kettenbruchpfads.
  - Eine Kompression, die diese Gewichte und die Teilbarkeit mod p erhält, entspricht der Kontrolle der getwisteten Werte χ(θ_n) ~ L(E,χ,1) für Charaktere χ der Ordnung p. Das ist das Ausgangsobjekt; die Kompression liefert keinen neuen Hebel.
- **(d) Hypothese H-INF3 (OFFEN, ungeprüft, eigene Herleitung):**
  - Kanonisch ist erst das Mazur–Tate-Element θ_n ∈ Z[G_n], etwa mit der Resultante ∏_χ χ(θ_n) ∈ Z.
  - Kims Kriterium für Ш[p] ≠ 0 erzwingt mod p nur das Verschwinden EINES Koeffizienten, c_XY (XY-0/XY-1).
  - Für χ = (a, b) gilt χ(θ) ≡ π²(c_XX a² + c_XY ab + c_YY b²) mod π³ mit π = 1−ζ_p. Ist c_XY = 0, so verschwindet diese Form für generische (a, b) nicht.
  - Vorhersage: Kims Kriterium allein erzwingt in keiner Norm- oder Resultanten-Konstruktion zusätzliche p-Teilbarkeit. Dann hätte das Bachmann-Budget aus δ keinen Gewinn.
  - H0: Aus Ш[p] ≠ 0 folgt auch c_XX ≡ c_YY ≡ 0 mod p (zum Beispiel über Fitt₂ oder die Mazur–Tate-Struktur).
  - Probe: Kim §5 und Mazur–Tate 1987 auf Aussagen über die Koeffizienten von X², Y² prüfen (Primärtext), danach Refuter.

## 2026-12-11 — INF-4: PNP-Bausteine T74/T230/T214 (+T237/T133/T343) — Primärdateien geprüft

Gelesen: /root/fruits/research/PNP-001/theory/T74-…, T214-…, T230-…, T237-… (Kopf), T343-… (Kopf).

| Baustein | Inhalt laut Datei | Status laut Datei | Rolle bei Bachmann |
|---|---|---|---|
| T74 | Kompression F_X/O^⊥; T ist kompatibel ⇔ T*O_Y ⊆ O_X (lineare Algebra über einem Körper) | CLAIMED, PI-verifiziert (F_5); Vorarbeit: Kohlas, Hankel-Rang | Rangdefekt mod p = Faktorisierung über einen kleinen Beobachtungsraum (Bachmann Lemma 2) |
| T230 | Strikte Gittererweiterungen in Z^d mit Koordinaten ≤ H: K ≤ d + ⌊d·log₂(√d·H)⌋ | PROVED (Claude), Skriptcheck | Budget = Hadamard-Indexschranke (Bachmann Lemma 4) |
| T214 | Wertfenster: obere Schranke plus Kongruenz ⇒ Widerspruch | PROVED (pro System) | „ganze Zahl ≠ 0 mit \|x\| < M ist nicht durch M teilbar“ (Bachmann §4) |
| T237/T343 | k-lokaler Abschluss (T237); Momentkompression mit 14 Lean-Sätzen ohne sorry (T343) | CONFIRMED bzw. Lean | Abschluss des Beobachtungsraums bzw. Momentmethode (Matsusaka) |

**Urteil (verified, Abgleich mit den Primärdateien):**
- T74, T230 und T214 bilden zusammen genau das **abstrakte Gerüst** der Determinantenmethode: Faktorisierung mod p, dann Index- bzw. Höhenbudget, dann Widerspruch durch Teilbarkeit.
- Das Gerüst ist korrekt. Sein Inhalt ist Standard: Hadamard-Schranke, Wertfenster, Beobachtbarkeit/Hankel-Rang.
- Der arithmetische Kern, der bei Bachmann in Lemma 1–3 steckt, fehlt in allen sechs Dateien. Die Dateien behaupten ihn auch nicht.

**Offenes Lemma L* (identisch mit der offenen Pflicht aus INF-2 und INF-3, keine neue Reformulierung):**
- Gesucht ist ein **p-unabhängiges, kanonisches** Gitter Λ_m ⊆ Z^{d(m)} (bzw. eine Matrix A_m) mit Höhe H(m), sodass Ш(E)[p] ≠ 0 für p im Fenster eine echte Erweiterung bzw. einen Rangdefekt ≥ D(m,p) mod p erzwingt.
- Zusätzlich muss Σ_p D·log p > d·log(√d·H) gelten.

Hindernisse (aus INF-3):
- **(i) Keine Kanonizität:** Kurihara-Daten sind nur in Z/g_odd kanonisch, nicht in Z^d.
- **(ii) Wachsende Höhe:** Die Hilfsleiter erfüllen n > 8p². Würde man sie als Koordinaten verwenden, wüchse H mit p. Dann wächst das T230-Budget mit, und es entsteht kein Widerspruch.
- **(iii) H-INF3 (offen):** Kims Kriterium erzwingt nur c_XY ≡ 0, keine zusätzliche Teilbarkeit in Normen oder Resultanten.

**Folgerung:**
- T74+T230+T214 ersetzt L* nicht. Ohne L* bleibt der Zweig im Status research.
- Kein neuer Zweig wird eröffnet. Die nächste Probe bleibt die H-INF3-Probe (Kim §5 und Mazur–Tate 1987: Koeffizienten von X², Y²).
- ~~**Zusatz zu H-INF3 (Lesart, ungeprüft; Refuter ausstehend):**~~
  ~~Die Mazur–Tate-Leitkoeffizientenvermutung sagt θ_n ∈ I² voraus, mit Leitterm ≐ #Ш·Tam·(Regulator-Quadratform in a, b). Unter ihr erzwingt Ш[p] ≠ 0 c_XX ≡ c_XY ≡ c_YY ≡ 0. Das wäre die gesuchte Zusatzteilbarkeit aller Charakterwerte.~~
  ~~Das H0 von H-INF3 ist also genau die Aussage der Leitkoeffizientenvermutung, also der vom Owner entfernten Komparatoren M2/M3. Unbedingt ist dafür kein Satz bekannt.~~
  ~~Damit führt die Normen- bzw. Resultantenroute auf eine vom Owner verbotene Annahme zurück.~~

## 2026-12-11 — X4: Normrelationen widerlegen H-INF3 (Owner-Herleitung, von mir nachgerechnet)

**H-INF3 WIDERLEGT** (DO-NOT-RE-ATTACK). Meine Annahme, c_XX und c_YY seien generisch ≠ 0, war falsch.

Setting:
- G_p = G₁ × G₂ mit G_i = p-Quotient von (Z/ℓ_i)^× (zyklisch), F_p[G_p] = F_p[X,Y]/(X^p, Y^p).
- Kato-Primzahlen: ℓ_i ≡ 1, a_{ℓ_i} ≡ 2 mod p. θ̄ ist die Reduktion des Bildes von θ_{ℓ₁ℓ₂}.

- **(N) c_{i0} ≡ c_{0j} ≡ 0 für i, j ≤ 2.** Unbedingt bis auf L(E,1) = 0 (BEWIESEN, nachgerechnet):
  - Normrelation (MT 1987; Bullach–Honnor Prop. 2.4, EXTERN, Owner-Zitat): pr_{ℓ₁} θ_{ℓ₁ℓ₂} = (a_{ℓ₂} − σ − σ⁻¹)·θ_{ℓ₁}.
  - Mod p gilt 2 − σ − σ⁻¹ = −σ⁻¹(σ−1)² ∈ I₁².
  - Weiter ist ε(θ_{ℓ₁}) = (a_{ℓ₁} − 2)·[0]⁺ = 0 wegen L(E,1) = 0, also θ_{ℓ₁} ∈ I₁.
  - Damit gilt θ̄(X,0) ∈ I₁³, und symmetrisch θ̄(0,Y) ∈ I₂³. Also θ̄ ∈ I² mit Leitterm c_XY·XY.
- **(K) Ш[p] ≠ 0 ⇒ c_XY ≡ 0:** Das ist die Vorwärtsrichtung von XY-1, kontrapositiv (Kim; Hypothesen SURJ und t = 0). Also θ̄ ∈ I³.
- **(F) I³ ⇒ I⁴ über die Funktionalgleichung (BEDINGT, Lesart; Refuter ausstehend):**
  - Die Involution ι: g ↦ g⁻¹ wirkt auf I^k/I^{k+1} durch (−1)^k.
  - Mit θ^ι = ε·σ_{−N}·θ und σ_{−N} ≡ 1 mod I sind Leitterme ungeraden Grades 0, falls ε = +1.
  - Konsistenzcheck für ε = +1: Gemessene δ ≠ 0 (Grad 2), etwa p = 101, 103, 131, 157, 181, sind sonst unmöglich. Vgl. Kim Prop. 3.14.
- **Zusammen:** Ш[p] ≠ 0 ⇒ θ̄ ∈ I⁴. Für ψ = (ψ₁, ψ₂) mit ψ_i ≠ 1 gilt dann v_π(ψ(θ)) ≥ 4 statt 2 (p ≥ 5, π = 1 − ζ_p).

**Budget-Abschätzung (eigene Rechnung, heuristisch; Refuter ausstehend):**
- Ein Orbit ψ unter Gal(Q(ζ_p)/Q) liefert N = N(ψ(θ)) ∈ Z mit v_p(N) ≥ 2 generisch bzw. ≥ 4, falls Ш[p] ≠ 0. Der Gewinn ist also +2·log p.
- Größe: |ψ(θ)| = |τ(ψ)|·|L(E,ψ̄,1)|/Ω ≈ √n·L mit n > 8p². Damit ist log|N| ≈ (p−1)(log p + O(1)).
- Ein Widerspruch verlangt |N| < p⁴, also |ψ(θ)| ≲ p^{4/(p−1)} → 1. Das ist mit √n ≫ p unverträglich, sofern die L-Werte nicht winzig sind, und dafür gibt es keinen Mechanismus.
- Batch-Variante: Resultante über (Z/P)² mit P = ∏p. Größe ≈ P²·log n, Gewinn ≈ Σ_p 4(p−1)·log p, exponentiell kleiner.
- Zusätzlich gilt: Ш(E/Q)[p] steuert nur die Komponente mit trivialem Twist am Prim-zu-p-Teil.
- Zusätzlich offen: Nichtverschwinden von L(E,ψ,1) für diese ψ.
- **Ergebnis:** Die Normteilbarkeit wächst um O(1) Potenzen von p pro Orbit, die Höhe dagegen um Θ(p·log p). Das Bachmann-Budget schließt in dieser Form nicht. Das ist keine Unmöglichkeitsaussage, sondern betrifft nur diese Normalisierung.

### X4 Refuter-Urteil (2026-12-11)

Urteile:
- (N): confirmed, 0.88.
- (K): confirmed als BEDINGT, 0.80.
- (F): confirmed, 0.80.
- H-INF3-kill: confirmed, 0.88. Schon (N)+(K) liefern v_π ≥ 3; (F) wird für den Kill nicht gebraucht.
- Budget: confirmed als eingeschränkt formuliert, 0.75.

Korrekturen:
- **(N):** Status ist BEDINGT auf MTT (4.2) bzw. BH Prop. 2.4 (ZITAT, Refuter hat den Text gelesen), nicht „unbedingt“. Es ist konsistent mit BH Thm 1.4(a) (p-Teil von θ ∈ I^{r_p}).
- **(K) Hypothesen vollständig:**
  - p ≥ 5, SURJ, E(Q_p)[p] = 0;
  - Manin-Konstante und Tamagawa-Zahlen prim zu p;
  - (ℓ, Np) = 1 und a_ℓ ≡ ℓ+1 mod p.
- **(F):** ε = Wurzelzahl (BH Rem. 2.5); für 389a1 ist ε = +1. Rest: Kim Prop. 3.14 und Gl. (3.5) sind nicht gelesen.
- **INF-4-Zusatz durchgestrichen:** „H0 = MT-Leitkoeffizientenvermutung, unbedingt nichts bekannt“ ist falsch. X4 und BH Thm 1.4(a) liefern den p-Teil.
- **Größe von n (Korrektur des Refuters abgelehnt, mit Begründung):** Er schlug n ≥ (2p+1)² vor. Weil ℓ₁ ≠ ℓ₂ gilt, bleibt n ≥ (2p+1)(4p+1) > 8p² korrekt (INF-2 (K)).
- **Budget:**
  - Die alternativen Normalisierungen ändern nichts: Gauß-Summe herausteilen, Determinante über viele n (die Charaktere sind verschieden, also gibt es keinen Rangdefekt), ganzzahliger Lift von c_XY.
  - Bindend sind die Kosten der Norm über die p−1 Konjugierten.

## 2026-12-11 — INF-5: „Beschränkter Erzeugungsoperator“ (Owner, 4K/8K-Idee) — Einordnung

**Befund (verified, durch Codestruktur belegt):** Der ganze Kurihara-Datenstrom hat bereits einen Erzeuger mit beschränktem Rang.
- Sei t ∈ Z^{390} der Vektor der Manin-Symbolwerte (manin.txt, Zeilen 2 bis 391).
- Jedes [a/n]^+ ist eine ganzzahlige Linearform in t: die Summe der t-Einträge entlang des Kettenbruchpfads (kur4 `eval`, eval389.S).
- Daraus folgt δ̃_n^{(p)} = λ_{n,p}(t) mod p, wobei λ_{n,p} = Σ_a (Pfadform von a/n)·log₁(a)·log₂(a).
- ~~Alle Kurihara-Werte für alle (n, p) sind also Auswertungen p-abhängiger Linearformen auf EINEM festen Vektor. Der Rang des Stroms ist 1 bzw. ≤ 390.~~ Korrektur (Owner, 2026-12-11): Alle Werte sind Auswertungen auf EINEM festen Vektor t; die Eingabe ist also eindimensional, auf der Eigenlinie. Die Familie der Messfunktionale {λ_{n,p}} hat dagegen keinen Rang 1: Ihr Q-Spann hat Dimension ≤ 390, mod p ist er unkontrolliert.
- Die Rekonstruktion des Erzeugers ist trivial und bereits implementiert. Multilineare oder Tensor-Train-Rekonstruktion liefert hier nichts Neues.

**Wo das Problem tatsächlich sitzt:**
- p ist genau dann schlecht, wenn t̄ ∈ K_p := ⋂_n ker(λ_{n,p} mod p).
- Wäre K_p die Reduktion eines festen rationalen Unterraums K mit t ∉ K, so wäre p für fast alle p gut. Das wäre ein fester Annihilator.
- Die Kerne K_p hängen aber unkontrolliert von p ab: über die Kato-Primzahlen ℓ > p und die diskreten Logarithmen.
- Dieselbe Gestalt hat das Wieferich-Problem: eine feste Zahl 2 und eine p-abhängige Bedingung. Bachmann hat es gelöst, indem er die p-abhängige Bedingung in eine p-unabhängige lineare Struktur übersetzt (Lemma 2).

**Urteil:**
- Die Komplexität der Erzeugungsregel ist nicht das Hindernis. Sie ist minimal, und das ist bewiesen.
- Daten mit niedriger Komplexität machen ihre Eigenschaften nicht beweisbar.
- Offen bleibt L* (INF-4): eine p-unabhängige Struktur, die die Familie K_p kontrolliert.
- DO-NOT-RE-ATTACK: Rangbeschränkung oder Kompression des Erzeugers als Hebel.

## 2026-12-11 — INF-6: Exakte interpolative Rekonstruktion (Owner-Auftrag) — Ergebnis: explizite Obstruktion

PNP-Quellen gelesen: T74, T133, T230, T237, T343 (Köpfe, Kernaussagen) und T350 (Kopf; affine GF(2)-Familien, PNP-spezifisch).
- Keine neue Rechnung nötig. Kein neuer Rust-Code.
- RustedDuck nicht benutzt: Regel „ein cargo-Build“, außerdem keine Rechenaufgabe.
- Lean: `lean/BSD001/Interp.lean`, sha256 c881454417c8d9a6…, `lake build BSD001.Interp` OK, 6 Sätze, 0 sorry.
- Axiome: [propext, Classical.choice, Quot.sound]; bei euler_factor_sq nur [propext, Quot.sound].

| Punkt | Ergebnis | Status |
|---|---|---|
| 1. Charakteristikunabhängige Darstellung | Siehe Erläuterung (1) | BEWIESEN (Konstruktion; Lamé klassisch) |
| 2. Abhängigkeiten der Spezialisierungen | Siehe Erläuterung (2) | ZITAT bzw. BEDINGT, siehe X4/INF-3 |
| 3. Interpolationsoperator mit Rangschranke | t ↦ (θ_n)_n ist linear, Rang ≤ 390, auf der Eigenlinie Rang 1; Höhe wie in Punkt 1 | BEWIESEN (INF-5) |
| 4. Erhaltung des Ш-Rangdefekts | Siehe Erläuterung (4) | BEDINGT (X4, Refuter 0.80–0.88) |
| 5. Rekursive Erweiterung von endlich vielen Beobachtungen auf beliebig große p | **Obstruktion O1** | ~~BEWIESEN (Lean)~~ trivial, Lean (Korrektur 2026-12-11, Refuter: Bemerkung, keine Obstruktion) |
| 6. Kombination mit dem Bachmann-Budget | **Obstruktion O2** | ~~BEWIESEN für diese Konstruktion (Lean-Kern)~~ triviale Schranke versagt (Lean: nur Exponentenungleichung p⁴<p^{p−1}; B handschriftlich); allgemeines Scheitern Vermutung; zusätzlich N≠0 (L(E,ψ,1)≠0) offen (Korrektur 2026-12-11) |

Erläuterungen zu den Punkten:
- **(1)** Der Vektor t ∈ Z^{390} mit |t_i| ≤ 2 trägt die Daten. [a/n]^+ ist die Summe der t-Werte entlang des Kettenbruchpfads; daraus |[a/n]^+| ≤ 2(log_φ n + 2). Das kanonische Objekt ist θ_n = Σ [a/n]^+ σ_a ∈ Z[G_n].
- **(2)** Es gibt drei Abhängigkeiten:
  - die Normrelation pr θ_{nℓ} = (a_ℓ − σ − σ⁻¹)θ_n;
  - die Funktionalgleichung θ = ε·σ_{−N}⁻¹·θ^# mit ε = +1;
  - die Spezialisierung mod p, die nur für p | g(n) existiert (H-R10-A1).
- **(4)** Aus Ш[p] ≠ 0 folgt θ̄_n ∈ I_p⁴. Für die (p−1)² Charaktere ψ von G_p mit beiden Komponenten ≠ 1 folgt v_π(ψ(θ_n)) ≥ 4 statt 2. Kern in Lean: euler_factor_sq und mem_pow_three.

**O1 (BEWIESEN, Lean `tested_primes_finite`, `kato_level_ge`, `kato_pair_ge`):**
- Eine endliche Menge von Kato-Leitern testet nur Primzahlen p ≤ max ℓ, also endlich viele.
- Jede Kurihara-Beobachtung zu p braucht eine neue Leiter n ≥ (2p+1)(4p+1).
- Endlich viele zertifizierte Beobachtungen machen deshalb logisch keine Aussage über neue p.
- Rekursive „Auflösungserhöhung“ ist nur auf der Ebene des Erzeugers t möglich. Der ist bekannt, und die Rechnung ist dort trivial; daraus folgt aber keine Zertifizierung.
- Eine Erweiterung auf unendlich viele p braucht einen Satz über die Kerne K_p (Lemma L*, INF-4/5). Keine Interpolation der Beobachtungen ersetzt ihn.

**O2 (Budget-Lücke dieser Konstruktion):**
- Pro p und Galois-Orbit ψ ist die erzwungene Teilbarkeit v_p(N(ψ(θ_n))) ≥ 4.
- Die beweisbare obere Schranke ist |N(ψ(θ_n))| ≤ B := (2φ(n)(log_φ n + 2))^{p−1}.
- Da φ(n) ≥ (2p)(4p) > p, folgt B > p^{p−1} > p⁴ für p ≥ 7 (Lean `budget_gap`). Der Widerspruch „0 < |N| < p⁴“ ist mit beweisbaren Schranken nicht erreichbar.
- Produkte über Orbits bzw. über p: Die Schranken multiplizieren sich, die Teilbarkeiten addieren sich. Jeder Faktor verfehlt sein Ziel, also verfehlt es auch das Produkt.
- Der Widerspruch bräuchte |ψ(θ_n)| < p^{4/(p−1)} → 1, also Auslöschung weit unter der erwarteten Größe √n·|L(E,ψ̄,1)|/Ω ≥ p·L. Diese Abschätzung ist Vermutung (Heuristik): Ein Beweis des Gegenteils würde untere Schranken für L-Werte brauchen. Hier wird keine Unmöglichkeit behauptet.
- Zusätzlich gilt: Ш(E/Q)[p] steuert nur die Komponente ohne Twist auf den Prim-zu-p-Teil (Refuter INF-2). Daher gibt es kein gemeinsames Objekt für viele p, wie es bei Bachmann die eine Matrix A_m ist.

**Gesamturteil INF-6:**
- Ein arithmetisches Rekonstruktionsgesetz ist vorhanden, mit Rang ≤ 390 (Eigenlinie: Rang 1) und Höhe |[a/n]^+| ≤ 2(log_φ n + 2).
- Es erhält den Ш-Defekt (X4, BEDINGT).
- ~~Die Interpolationsmethode scheitert aber nachweisbar an O1 (Erweiterung) und O2 (Budget pro Orbit).~~
- Korrektur 2026-12-11 (Refuter INF-6, Urteil research 0.80): Die Methode scheitert *für diese Konstruktion mit trivialen Schranken*. O1 ist eine Bemerkung (Beobachtungen decken endlich viele p ab; jede Erweiterung ist ein Satz = L*). O2: Lean kodiert nur den Exponenten; ein allgemeines Scheitern bräuchte L-Wert-Unterschranken (Vermutung). Darstellung (1): BEWIESEN modulo Manin-Kettenbruchsatz (EXTERN) + Implementierung (Evidenz ACC-1). Punkte 1/3 wiederholen INF-5.
- Offen bleibt allein L*. Kein neuer Zweig.

## 2026-12-11 — INF-7: Hankel-Grenze und evolutionärer Hypergraph (Owner) — Einordnung

**(H) Hankel-Identität (BEWIESEN, nachgerechnet):**
- Für z ∈ Q(ζ_p) mit H_ij = Tr(z·ζ^{i+j}), 0 ≤ i, j ≤ p−2, gilt H = Vᵀ·diag(σ_k z)·V mit V_{k,i} = σ_k(ζ)^i.
- Daraus folgt det H = det(V)²·N(z) = disc(1, ζ, …, ζ^{p−2})·N(z) = ±p^{p−2}·N(z).
- Korrektur 2026-12-11 (Refuter INF-7, (H) confirmed 0.92): Die Konsequenz ist eine äquivalente Umformulierung, keine neue Obstruktion: rang H = p−1 ist trivial, die Hankel-Route liefert genau N(z) = Norm-Route = O2. DO-NOT-RE-ATTACK lautet: „Hankel = Norm-Route, auf O2 reduziert“.
- ~~Konsequenz:~~ (ursprünglich:) Eine beschränkte lineare Krylov- bzw. Hankel-Kompression der Spurfolge eines einzelnen Charakterwerts ist ausgeschlossen. Entfernt man den Diskriminantenfaktor, bleibt die Norm, also das Problem aus O2.
- Die direkte Kompression von Charakterwerten wird aus dem Auftrag gestrichen (Owner). DO-NOT-RE-ATTACK.

**(R) Korrektur „Rang 1“ (Owner, berechtigt):** In INF-5 entsprechend durchgestrichen und ersetzt.

**(G) Evolutionärer gefärbter Hypergraph (Owner-Vorschlag) — Lesart, Refuter ausstehend:**
- INF-5 schließt ihn nicht aus. Der Owner hat recht: INF-5 betrifft nur die Kompression des Erzeugers.
- O1 betrifft nur Erweiterungen aus endlich vielen *numerischen* Beobachtungen, nicht Schlüsse aus allquantifizierten Sätzen.
- Präzisierung als notwendige Bedingung an die Architektur (keine Unmöglichkeit):
  - Ist jede Schlussregel *pro p korrekt* (eine Regelinstanz arbeitet bei festem p), dann liegt der zertifizierte Gültigkeitsbereich jeder erzeugten Relation in der Booleschen Algebra, die von den Gültigkeitsbereichen der Eingaben erzeugt wird. Grund: Durchschnitt bei Konjunktion, Vereinigung bei Fallunterscheidung.
  - Eine Relation, die für unendlich viele p gilt und auf Ш reagiert, braucht daher entweder eine Eingabe, die schon für unendlich viele p gilt und auf Ш reagiert, oder eine **primzahlübergreifende Schlussregel**.
  - Die bekannten Eingaben dieser Art sind allquantifizierte Sätze: Kim Thm 1.8/1.10, die Normrelation und die Funktionalgleichung (X4). Der Hypergraph muss auf solchen Sätzen arbeiten, nicht auf berechneten Kurihara-Werten.
  - Primzahlübergreifende Regeln gibt es: die Produktformel bzw. Höhe (Bachmann), kompatible Systeme ρ_ℓ, Chebotarev, Reziprozität.
  - ~~Getestet ist bisher nur die Kombination X4 + Produktformel. Sie scheitert an O2.~~ Korrektur 2026-12-11 (Refuter): falsch laut Ledger; getestet waren auch Bachmann-Determinante (INF-2), Batch/Resultante (INF-3), Chebotarev (INF-3a, R4/CHEB), Reziprozität (R1, R14b2), Visibility (VIS-1/2), Prasad–Shekhar.
  - Korrektur 2026-12-11 (Refuter, (G) kill als Satz, research als Heuristik 0.80): „Boolesche Algebra“ ist nicht wohldefiniert und in der naheliegenden Lesart falsch: pro-p-Regeln mit arithmetischen Nebenbedingungen (N≠0 ∧ p⁴|N ⇒ p ≤ |N|^{1/4}, Bachmann) erzeugen neue kofinite Mengen; die Produktformel ist pro p korrekt, nicht primzahlübergreifend; Chebotarev/Reziprozität/kompatible Systeme sind Eingabesätze, keine Regeln. Die präzise Fassung ist INF-8 (Unabhängigkeit über Modelle).
- Korrektur 2026-12-11 (Refuter 0.70): Übertragbar ist nur Kor. 259.3 (endlicher Lauf ≠ Beweis) = O1; 259.2 ist eine P=NP-Äquivalenz ohne arithmetischen Gehalt.
- (ursprünglich:) Eigener PNP-Satz, übertragbar: T259 Thm 259.2 / Kor. 259.3 (/root/fruits/research/PNP-001/theory/T259-…, gelesen).
  - Evolution findet eine Relation nur, wenn sie existiert, und eine endliche Evolution zertifiziert sie nicht.
  - Der Hypergraph muss also eine Relation *mit Beweis* ausgeben.
- PNP Thm 9.13 (Manuskript V5 ff., laut RECON-EVOLUTIONARY-GRAPH Z. 31–35): Ich habe nur den Verweis gesehen, nicht den Inhalt. Er betrifft die rekursive Auswertung einer wachsenden Zustandsdimension, nicht die Gültigkeit arithmetischer Relationen über verschiedene p (EXTERN zum Ledger, nicht übertragen).

**Stand:**
- Der Hypergraph ist zulässig, wenn seine Knoten allquantifizierte Sätze sind und er eine primzahlübergreifende Regel enthält, die auf Ш-sensitive Daten wirkt.
- Eine solche Regel jenseits der Produktformel ist für 389a1 nicht bekannt. Das ist das offene Lemma L*, in Regel-Form. Es wird kein neuer Zweig eröffnet.

## 2026-12-11 — INF-8: Kernzerlegung (Owner), Niveau-2-Koeffizient, Unabhängigkeit, evolvierende Operatoren

Setzung: S endliche Menge von Kato-Primzahlen, G_S = ∏_{ℓ∈S} G_ℓ, Einbettung Z[G_T] → Z[G_S] durch x ↦ x⊗1, pr_ℓ = Augmentation im Faktor G_ℓ, F_{ℓ,S} = a_ℓ − Fr_ℓ − Fr_ℓ⁻¹ ∈ Z[G_{S∖ℓ}] mit pr_{ℓ'}F_{ℓ,S} = F_{ℓ,S∖ℓ'}. Normrelation: pr_ℓ U_S = F_{ℓ,S}·U_{S∖ℓ} (Form wie X4, BEDINGT auf MTT (4.2) / BH Prop 2.4).

**(K) Kernzerlegung (Owner-Formel), nachgerechnet:** (U_S) erfüllt alle Normrelationen ⟺ U_S = Σ_{T⊆S} B_T·∏_{ℓ∈S∖T} F_{ℓ,S} mit B_T ∈ ⋂_{ℓ∈T} ker pr_ℓ; die B_T sind eindeutig, ganzzahlig, ohne Division.
- Beweis (⇐): pr_ℓ tötet die Terme mit ℓ∈T; die Terme mit ℓ∉T tragen F_{ℓ,S} und ergeben F_{ℓ,S}·U_{S∖ℓ}.
- Beweis (⇒): rekursiv B_S := U_S − Σ_{T⊊S}(…); dann pr_ℓ B_S = F_{ℓ,S}U_{S∖ℓ} − F_{ℓ,S}Σ_{T⊆S∖ℓ}(…) = 0.
- Status: BEWIESEN (handschriftlich) modulo Form der Normrelation (BEDINGT wie X4). Refuter 2026-12-11: confirmed 0.85. Korrektur: ~~eindeutig~~ eindeutig nur als Familie (Induktion über |S|), nicht punktweise (Nullteiler). Randfall: F_{ℓ,{ℓ}} = a_ℓ−2; θ_1=0 ⇒ B_∅=0, B_ℓ=θ_ℓ.

**(C) Niveau-2-Kurihara-Koeffizient = Koeffizient des eigenen Kerns:** Korrektur 2026-12-11 (Refuter confirmed 0.92): auf Niveau 2 *unbedingt*, ohne mod p und ohne a_ℓ≡2, durch Variablentrennung (B_{ℓ₁}F_{ℓ₂,S} ∈ Z[G_{ℓ₁}] enthält kein Y; a−g^m−g^{−m} hat keinen linearen Term). a_ℓ≡2 mod p nötig erst für den multilinearen Koeffizienten bei |S|≥3. Ursprüngliche Begründung: ~~mod p, a_ℓ ≡ 2:~~ F_{ℓ₂,S} ∈ I₁², B_{ℓ₁} ∈ I₁ ⇒ B_{ℓ₁}F_{ℓ₂,S} ∈ I₁³; symmetrisch; B_∅F F ∈ I₁²I₂². Also c_XY(U_S) = c_XY(B_S). Status: BEWIESEN unter denselben Annahmen; macht X4 transparent (Abschirmung der niedrigeren Ebenen).

**(U) Unabhängigkeit (Owner-Behauptung, nachgerechnet):** ⋂ker pr = I₁⊗I₂ (freie Moduln); B = c·[(σ₁−1)(σ₂−1) + Funktionalgleichungs-Spiegelbild] hat c_XY ≡ 2c (p ungerade). Daher gibt es ganzzahlige Familien, die alle quadratfreien Normrelationen und die Funktionalgleichung (ε=+1) erfüllen und auf Niveau 2 jedes vorgegebene Muster „gut/schlecht“ realisieren (CRT für mehrere p | g(S)).
- Folgerung (Korrektheit = Wahrheit in allen Modellen): Kein korrekter Kalkül, ob mit festen oder evolvierenden Operatoren, kann aus {Normrelationen, Funktionalgleichung, Ganzzahligkeit} allein δ̃^(1) ≢ 0 für ein bestimmtes p ableiten. Dies ersetzt die zurückgezogene (G)-Fassung aus INF-7 als präzise Aussage.
- Kein Gegenbeispiel zu BSD: die Familien müssen nicht von modularen Symbolen kommen.
- Korrektur 2026-12-11 (Refuter): Die Skizze prüfte nur Niveau 2; B_T=0 für |T|≥3 verletzt die Funktionalgleichung. Reparatur (verifiziert): Δ_R = B·∏_{ℓ∈R∖S₀}F_{ℓ,R}τ_ℓ⁻¹ mit τ_ℓ² = σ_{−N}^{(ℓ)} (G_ℓ ungerader Ordnung, p-Quotient), Δ_R=0 für R⊉S₀; Familien addieren sich.
- Trivialer Zeuge: U ≡ 0 erfüllt alle Prämissen (sogar Manin mit t=0); daher braucht „δ̃^(1)≢0 nicht ableitbar“ keine Konstruktion. Die c-Konstruktion zeigt die Gegenrichtung (auch δ̃≡0 nicht ableitbar).
- Status: ~~BEWIESEN (Skizze)~~ BEWIESEN (handschriftlich, Refuter 0.85), auf p-Quotienten; die Folgerung ist korrekt, aber trivial (0.95).

**(M) Manin-Relationen als Kopplung:** Die Dreiterm-Relationen sind bereits im Erzeuger t ∈ Z^390 kodiert (alle θ_n = Λ_n(t), INF-5). „Kerne über Manin-Relationen koppeln“ heißt also: die Realisierbarkeitsbedingung B_S = Λ_S^ker(t) für einen festen Hecke-Eigenvektor t nutzen. Nach (U) ist das ~~die *einzige* Stelle~~ einer der Ansatzpunkte, neben Kato-Euler-System/IMC (Castella–Sano)/Kim Thm 1.10 (Korrektur 2026-12-11, Refuter research 0.75); inhaltlich L* (INF-4/5) in Kernform, keine neue Route. Jede erfolgreiche Prämisse muss eine Nicht-Entartungsaussage enthalten (konkretes t, L″(E,1)≠0), nicht nur Struktur (Nullmodell).

**(E) Evolvierende Operatoren (Owner-Rekonstruktion 02.–08.12.):**
- Abschirmung/Schnittstellen entsprechen exakt (K)+(C): niedrigere Kerne sind für c_XY abgeschirmt, Schnittstellen sind die pr_ℓ.
- Evolution der Operatoren ändert, *welche* Folgerungen gezogen werden, nicht die Prämissen; nach (U) hilft sie nur, wenn sie Prämissen ~~aus dem modularen Ursprung~~ modularen oder arithmetischen Ursprungs (t, Hecke, Kato/IMC/Selmer) einbezieht (Refuter: Tautologie, confirmed 0.85).
- PNP-Ergebnis vom 07.12. (Rang exponentiell, Baumweite 2, Kontraktion linear) betrifft Rechenaufwand. Rechenaufwand ist hier nicht der Engpass (ACC-1); der Engpass ist Zertifizierung für unendlich viele p. Keine Übertragung als Gültigkeitsaussage. Chatpassagen selbst nicht gelesen (EXTERN, Owner-Zitat).

## 2026-12-11 — INF-9: Evolutionärer gefärbter Hypergraph auf den Kurihara-Relationen — Kopplungsdichotomie

**Abbildung der PNP-Architektur (T259, INF-8) auf 389a1:**
- Knoten: Relationen mit Gültigkeitsfarbe V ⊆ Primzahlen (Normrelation, Funktionalgleichung, X4, (K), (C), Kim 1.10).
- Felder: F_p = {S : p | g(S), S Kato für p}, gefärbt mit p. Überlappung F_p ∩ F_q = {S : pq | g(S)}, nach Dirichlet unendlich.
- Expansion/Kontraktion = Kernrekursion (K); Abschirmung = (C) (niedrigere Kerne tragen nicht zu c_XY bei); Schnittstellen = pr_ℓ; Reaktivierung = neue Normrelation auf größerem S ändert die Randbedingung.
- Operatoren: alle zertifizierten Kompositionen aus Ringoperationen auf ganzzahligen Gruppenringelementen, Reduktion, (K)-Rekursion und AND/OR/XOR auf Gültigkeitsmengen; sie dürfen sich beliebig entwickeln.

**Satz (Kopplungsdichotomie), Lean `BSD001/CrossPrime.lean` (sha256 1e4bac7893422a93, 0 sorry, Axiome [propext, Classical.choice, Quot.sound]):**
- (L) `reduction_local`: Polynomiale Operatoren vertauschen mit Reduktion mod p. Jede evolvierte Komposition aus Ringoperationen ist pro p lokal; Kopplung zwischen p und q entsteht nicht durch die Operatoren.
- (A) `int_budget`: Ist x ∈ Z, x ≠ 0, und p | x für alle p ∈ P, dann ∏P ≤ |x|. Ein ganzzahliger, nicht-torsionswertiger Knoten koppelt alle Primzahlen über die archimedische Stelle: Σ_{p∈P} log p ≤ log|x|.
- (T) `torsion_pattern`: In Z/g realisiert das explizite Element ∏P jedes Verschwindungsmuster über den Primteilern von g. Ein torsionswertiger Knoten trägt kein Budget.
- Lean deckt (L) nur für univariate Z-Polynome ab; die Verallgemeinerung auf Gruppenringe ist Standard (Reduktion ist ein Ringhomomorphismus), nicht formalisiert.

**Anwendung auf die Kurihara-Knoten:**
- Der kanonische Niveau-2-Wert lebt in I₁I₂/(I₁²I₂+I₁I₂²) ≅ G₁⊗G₂ ≅ Z/g (H-R10-A1, (C)); der Isomorphismus ist nicht kanonisch (bis auf Einheiten von Z/g), wahlfrei ist nur „p | A“; 2-Anteil gemäß H-R10-A1 (Z/g_odd). ~~Nach (T) erzeugt Feldkompensation … keine Abhängigkeit. Schritt 6 ist für diese Knoten *negativ entschieden*, nicht offen.~~
- Korrektur 2026-12-11 (Refuter, kill 0.85): Für ein einzelnes S gibt die Torsionsprojektion A_S trivialerweise kein Budget (getestete Primzahlen ⊂ Primteiler von g_S). Die Familie (θ_S)_S ist ganzzahlig und nicht torsionswertig und durch ganzzahlige Normrelationen verbunden; Schritt 6 bleibt OFFEN.
- Nicht-torsionswertige Knoten, auf die (A) greift: Charakterwerte ψ(θ_S) ∈ Z[ζ] (O2: triviale Schranke versagt), globale Klassen (Heegner-Punkt y_ℓ ∈ E(K[ℓ]), Kato-Element; EXTERN, nicht gelesen).
- Ergebnis zum Abnahmekriterium: Ein Evolutionsgesetz mit nichttrivialer primzahlübergreifender Abhängigkeit existiert genau über (A). Ein effektives Budget entsteht nur aus einem nicht-torsionswertigen ganzzahligen Knoten, dessen Höhe kleiner ist als das Produkt der durch Ш[p]≠0 erzwungenen Teiler. Für 389a1 ist kein solcher Knoten bekannt. Kein Budget erzielt; keine Behauptung, dass es keins gibt.
- ~~Status: (L),(A),(T) BEWIESEN (Lean). Anwendung BEDINGT auf (C)/H-R10-A1.~~
- Status (Refuter 2026-12-11): (L),(A),(T) BEWIESEN (Lean, trivial; (T) in ZMod q bewiesen, q∣g unbenutzt, nur quadratfreie Muster; confirmed 0.97). Die Dichotomie als Aussage über die Operatorklasse: WIDERLEGT (exakte Division, v_p, gcd, Wahl ganzzahliger Lifts/diskreter Logarithmen, CRT und Ordnung sind nicht lokal; die Klassifikation Torsion/Z ist nicht erschöpfend: Z[ζ], Gitter, Z_p-Moduln, Selmer-Gruppen fehlen). (A) ist die bekannte Produktformel.
- Neuheit (Refuter, kill als Fortschritt 0.85): Umformulierung von L*/O2/INF-3; keine neue Route. Vorgeschlagene numerische Probe (Lifts Ã_S gegen ∏p) wird gemäß Owner-Verbot numerischer Zyklen nicht ausgeführt.
- Abnahmekriterium „unabhängig bewiesenes Evolutionsgesetz mit nichttrivialer primzahlübergreifender Abhängigkeit“: NICHT erfüllt.

## 2026-12-11 — INF-8 Nachtrag (Owner, Primärquellen vom Owner gelesen)

- **FE-Konvention:** BH Rem 2.5: θ_n = ε_f·σ_{−389}⁻¹·θ_n^# für (n,389)=1. Auf dem Anteil ungerader Ordnung ist Quadrieren bijektiv, die Wurzel τ also eindeutig; die (U)-Reparatur ist zulässig. Status: ZITAT (Owner), Algebra von mir geprüft. Keine weiteren Konventionsprüfungen.
- **X4 für anomale p (Owner-Herleitung):** Kim v6 Thm 1.8 verlangt E(Q_p)[p]=0 nicht (erst Thm 1.10). Niveau-2-Wert p-Einheit ⇒ Fitt₂(X_p) = Z_p (Korang ≥ 2, Wert begrenzt auf ≤ 2) ⇒ Ш[p^∞]=0; Kontraposition erweitert die Teilbarkeit aus X4 auf anomale p unter den übrigen Voraussetzungen. Status: BEDINGT auf Kim Thm 1.8 (Owner hat die Quelle gelesen; ich habe Thm 1.8 nicht selbst nachgelesen, daher Owner-ZITAT).
- **(U) Korrektur zur Refuter-Bewertung:** ~~„trivial: Nullfamilie genügt“~~ gilt nur für die Prämissenmenge ohne Nichtverschwindung. Mit der Zusatzprämisse „ein Kurihara-Wert höherer Stufe ≠ 0“ (allgemeines Nichtverschwindungsergebnis) ist die Nullfamilie ausgeschlossen. Die reparierte Konstruktion erfüllt sie: Familien addieren sich, und ein Stufe-3-Summand Δ_R mit S₀ von Größe 3 verschwindet auf allen R ⊉ S₀, ändert Stufe 2 also nicht. Damit: Normrelationen + FE + Nichtverschwindung höherer Stufe bestimmen Stufe 2 nicht. Nichttriviale Abgrenzung (Owner, angenommen).

## 2026-12-11 — H-RES (Owner-Vorschlag): Widerstandsnetz / Critical Group — Einordnung, kein neuer Zweig

- Owner-Rechenbeispiele nachgerechnet: Dreieck 1∥2 = 2/3 Ω; K₈: 2/n = 1/4 Ω; |Critical Group| = Anzahl Spannbäume (Kirchhoff). Korrekt.
- Bekannte arithmetische Realisierung (EXTERN, nicht nachgelesen): Raynaud/Grothendieck — Komponentengruppe des Néron-Modells = Critical Group des gewichteten dualen Graphen der speziellen Faser. Für X₀(389) ist das der Graph mit zwei Ecken und den supersingulären Punkten als Kanten. Das erfasst *lokale* Daten bei 389 (für 389a1: Tamagawa c₃₈₉ = 1, also leer), nicht Ш.
- Das zugehörige globale Netz ist der Brandt-/Supersingulär-Graph zur Stufe 389 (Hecke-Operatoren T_ℓ als Adjazenz). Gross' Formel verknüpft ihn mit L-Werten im Rang-0-Fall über K; für Rang 2 und Ш ist keine solche Verknüpfung bekannt (Vermutung/OFFEN).
- Strukturell ist H-RES genau die von L* verlangte Form: eine p-unabhängige ganzzahlige Matrix, deren Kokern-p-Torsion (Smith-Form) Ш[p] enthalten müsste; Budget dann via det = |Kokern| und Hadamard. Die fehlende Aussage ist die Abbildung Ш[p] ↪ coker(L)[p] für unendlich viele p.
- Hypothese H-RES: Es gibt eine aus Hecke-Daten von 389a1 gebildete ganzzahlige Laplace-artige Matrix L mit Ш(E)[p] ↪ coker(L)[p] für fast alle p. H0: keine solche Einbettung (Ш global, Critical Groups von Hecke-Graphen messen Komponenten-/Kongruenzmoduln). Status OFFEN; nächste Prüfung: Literatur zu Kongruenzmodul vs. Ш (Ribet/Zagier: Kongruenzmodul = Grad der Modularparametrisierung, für 389a1 = 40) lesen, keine Rechnung.

## 2026-12-12 — TR-1: Arithmetischer Transfer aus RH (Alpöge/Bost) + PNP T230 — Prüfung

Quellen gelesen: /root/fruits/research/RH-2026-ALPOEGE/sources/remark.txt (Zeitlinie Punkte 1–20), RH-EVIDENCE-AUDIT.md §6; frühere Einträge R10, Alpöge-VWin (T1–T3), INF-3/4. Die 17-Mio.-Zeilen-Lean-Korpus ist nicht gebaut (REFERENCE_ONLY, 163 GB RAM); „verifizieren“ heißt hier: Mechanismus gelesen, nicht kernel-geprüft. Status der RH-Mechanismen: EXTERN.

**(1) Alpöge-Mechanismen (Remark Pkt. 8–10, 12, 15, 17–18):** iterierte Theta-Lifts U(X₀)→…→U(X_m) (Multiplizität m), Teilbarkeit der Lifts über Chowla–Selberg/Weyl/Siegel-Masse (untere Schranke an p-Bewertungen), Seesaw (Bessel-Periode unabhängig von den Hecke-Charakteren), „gcd“-Integralstruktur über Charaktere, Kovolumen. Das gemeinsame Budget ist dort Σ_ℓ log ℓ·len Ш¹(Q_ℓ/Z_ℓ(−e)) ≤ B, gespeist aus Lichtenbaum ∏#H² = |w·ζ_F(−e)| mit ζ_F(−e) ∈ Q (Siegel–Klingen). Für E schon geprüft und gescheitert an T1–T3 (R10/VWin). Kein neuer Befund; DO-NOT-RE-ATTACK bleibt.

**(2) Bost-Steigungsungleichung, auf 389a1 angewendet (neu geprüft):** deg Ē ≤ Σ_i rk(gr_i)(μ_max(F̄_i) + h(φ_i)), h(φ) = Σ_p log‖φ‖_p + log‖φ‖_∞; Teilbarkeit φ ≡ 0 mod p senkt ‖φ‖_p ≤ 1/p.
- ~~Die durch Ш[p]≠0 erzwungene Teilbarkeit betrifft den einen Vektor t ∈ Z^390. Das Hecke-erzeugte Gitter Z[T]·t hat Rang 1.~~ Korrektur 2026-12-12 (Refuter 0.80): 390 = #P¹(F_389) ist die Zahl der Manin-Symbole; Hecke wirkt dort nicht. Richtiger Rahmen: (M_2(Γ0(389))^+)^∨ ≅ Z^33 (PARI msdim = 33); dort Z[T]·t = Z·t (Multiplizität eins, a_n ∈ Z); mit beiden Vorzeichen ⟨t⁺,t⁻⟩, Rang 2; Twists vergrößern nicht. Erzwungen ist λ_{n,p}(t) ≡ 0 mod p, nicht t ≡ 0; das p-freie A(ℓ1,ℓ2) lebt nur in Z/g_odd. Auf Rang 1 ist die Steigungsungleichung genau die Produktformel (Lean `int_budget`) ⇒ O2.
- Höherer Rang nur über eine Familie φ = (ev_S)_S. ‖φ‖_p = max_S ‖ev_S‖_p, und ev_S ≡ 0 mod p ist nur für S ∈ F_p (p | g(S)) erzwungen; für S ∉ F_p ist ‖ev_S‖_p = 1. Damit gibt die Familie keinen p-Gewinn; eine Zielfamilie, die von p abhängt, macht die Ungleichung wieder pro p.
- Befund B1: Bost liefert ein Budget nur aus einer **p-unabhängigen injektiven Auswertungsabbildung**, die bei Ш[p]≠0 mod p verschwindet. Für die Kurihara-Daten ist ~~keine existent~~ keine bekannt (Korrektur 2026-12-12, Refuter 0.85: Nichtexistenz unbewiesen; B1 ≡ L*/H-R10-A2, Umformulierung, keine neue Obstruktion; Status OFFEN).

**(3) PNP T230 (K ≤ d + ⌊d·log₂(√d·H)⌋):** Die ganzzahligen Pfadvektoren μ_{a,n} ∈ Z^390 haben Koordinaten ≤ log_φ n + 2, also d = 390 fest und H nur logarithmisch. Aber die durch Ш[p] erzwungenen Bedingungen sind Σ_a w_{a,p}⟨μ_{a,n},t⟩ ≡ 0 mit p-abhängigen Gewichten w_{a,p}; sie sind keine Gittererweiterungen in Z^390. In Z[G_n] (Gewichte ganzzahlig) ist d = φ(n) ≥ 8p² (INF-4 (ii)). T230 ist in keiner der beiden Lesarten anwendbar. Befund B2.

**(4) Fehlender Transferoperator, präzise:** ein p-unabhängiges ganzzahliges Objekt für die *zweite* Ableitung (Rang 2), dessen Index Ш[p] für alle p kontrolliert — das Rang-2-Analogon von Kolyvagins Heegner-Index. ~~Bekannt nur über Funktionenkörpern (Yun–Zhang …).~~ Korrektur 2026-12-12 (Refuter 0.75): Yun–Zhang (Annals 2017, arXiv 1512.02683, nicht gelesen, EXTERN) ist ein Rang-r-Analogon von *Gross–Zagier* (Schnittzahl von Heegner–Drinfeld-Zyklen, π unverzweigt auf PGL₂, Basiswechsel L(π_{F'})), nicht von Kolyvagins Index; es gibt auch dort keine Ш-Schranke. Ein Rang-2-Euler-System-Index ist nirgends bekannt.

**Refuter 2026-12-12:** research; B2 confirmed 0.85 (Ш[p]-Bedingungen sind Index-p-Kongruenzhyperebenen durch t, existieren trivial für jedes p, erzeugen keine Kette); Urteil ehrlich 0.85; realer Gewinn: nur eine negative Anwendbarkeitsprüfung.
**Urteil:** Abnahmekriterium NICHT erfüllt. Kein zertifizierter Transfer, kein Budget, kein Annihilator, keine wachsende Determinantenfamilie. Neu ist nur B2 (negative Anwendbarkeitsprüfung); B1 ist L*. Keine neue Lean-Formalisierung nötig: Rang 1 = `int_budget` (BSD001/CrossPrime.lean:13).

## 2026-12-12 — H-SEESAW (Owner): erhaltene Periode statt Primzahlkopplung — Einordnung

- Alpöge Remark S. 4, Pkt. 12–16 (gelesen): Seesaw (Bessel-Periode des iterierten Lifts unabhängig von den Hecke-Charakteren, Rallis), Bost-Steigung, Kosten pro Lift, „gcd“-Integralstruktur über Charaktere, relative Spurformel. Owner-Lesart korrekt.
- Abbildung auf 389a1 (bestehende Einträge): Die charakterunabhängige Invariante ist der Symbolvektor t (INF-5); die über alle Dirichlet-Charaktere geklebte Integralstruktur ist θ_n (Birch-Formel ψ(θ_n) ~ L(E,ψ̄,1)); deren Kurihara-/Darmon-Ableitung in Tame-Richtung ist bereits eine „abgeleitete Periode“; ihre Identifikation mit dem Regulator ist H-R10-A2 (MT-refined, OFFEN).
- Nichtverschwinden ist nicht der Engpass: L''(E,1) ≠ 0 ist für 389a1 rigoros berechenbar (EXTERN/LMFDB). Fehlend ist ein *ganzzahliges* Avatar der zweiten s-Ableitung mit Ш-Kontrolle.
- Bekannte Seesaw-/Kudla-Formeln (aus dem Gedächtnis, EXTERN, nicht gelesen): Ichino–Ikeda/GGP für zentrale Werte; arithmetisches Siegel–Weil, Kudla–Rapoport (Li–Liu), arithmetisches GGP für *erste* Ableitungen; zweite Ableitungen nur über Funktionenkörpern (Yun–Zhang). Über Q keine Formel für L'' als Periode/Schnittzahl.
- Hypothese H-SEESAW: Es gibt ein Seesaw-Paar, in dem L''(E,1) (oder die Kurihara-Ableitung) als Periode eines ganzzahligen Objekts erscheint, dessen Index Ш[p] für fast alle p beschränkt. H0: keine solche Identität (zweite-Ableitungs-Gross–Zagier über Q offen). Status OFFEN. Nächste Prüfung (Literatur, keine Rechnung): Alpöge-Korpus `Seesaw`/`Bessel`-Dateien auf die genaue Identität lesen und prüfen, ob sie eine Ableitung in s oder nur Werte transportiert.
- Prüfung 2026-12-12 (gelesen): Korpus `mirror/src/Formalism/PeriodIntegrals/BesselDeriv.lean` (50 Z.) — `BesselDeriv` ist eine Aussage über die Lie-Algebra-Ableitung dσ eines (θ-äquivarianten) Bessel-Funktionals unter einem unipotenten Einparameter-Element von U(H_{p,k}) (Darstellungstheorie über C), *keine* Ableitung in s und kein L''-Bezug. Die „Ableitung“ im Korpus transportiert Werte, nicht zentrale Ableitungen. Stützt H0 schwach (LR ~2); H-SEESAW bleibt OFFEN.

## 2026-12-12 — LIFT-1 (Owner, Transfer PNP T151): kurze ganzzahlige Repräsentanten der Kurihara-Funktionale

Gelesen: PNP T151 §1 (beschränkter Wertebereich ⇒ modulare Relation exakt), T203 §1, Köpfe von T70, T291.

**Satz (Lean `BSD001/Lift.lean`, sha256 a47c8a938807f889, 0 sorry, Axiome [propext, Classical.choice, Quot.sound]):**
- `short_lift`: Für λ ∈ Z^d und p ≤ s·q, q^d < p gibt es 0 < c < p und b ≡ c·λ (mod p) mit |b_i| < s (Schubfach über die Vielfachen c·λ). Mit q ≈ p^{1/d}: ‖b‖_∞ = O(p^{1−1/d}) (Owner-Schranke bestätigt).
- `exact_of_small`: p | x ∧ |x| < p ⇒ x = 0.
- Folgerung (Owner): Für jedes Kurihara-Funktional λ_{n,p} (Vektor auf den Manin-Symbolen, d = 390, oder auf (M₂^+)^∨, d = 33) und jede kurze Anhebung b gilt |b·t| ≤ ‖b‖_∞‖t‖₁ < p, sobald p^{1/d} ≳ ‖t‖₁ (also p ≳ ‖t‖₁^d, astronomisch, aber endlich). Dann λ_{n,p}(t) ≡ 0 ⇔ b·t = 0, für *jede* Wahl der kurzen Anhebung.
- Damit: p schlecht ⇔ alle kurzen Anhebungen b_{n,p} liegen in der festen ganzzahligen Hyperebene t^⊥ ⊂ Z^d. Die Hyperebene ist p-unabhängig; die Vektoren b_{n,p} sind es nicht.

**Einordnung:**
- BEWIESEN (Lean) und elementar; ohne Ш-Endlichkeit, ohne Leiterschranke.
- Kein Budget: ‖b_{n,p}‖_∞ wächst wie p^{1−1/d}; T230 mit H = p^{1−1/d} gibt eine mit p wachsende Schranke (wie TR-1 B2).
- Offene Frage (Owner, OFFEN): ob die arithmetischen Transformationen (Normrelation, (K)-Rekursion, Hecke; PNP T70 Koordinatenwechsel, T291 Teleskopierung) die Lage der Mengen {b_{n,p}} relativ zu t^⊥ gleichmäßig in p kontrollieren. Eine solche Kontrolle für unendlich viele p wäre ein Beweis von Ш[p]=0 für unendlich viele p.
- Refuter 2026-12-12: Lean confirmed 0.95 (Lemma klassisch: kürzester Vektor von Zλ+pZ^d, Dirichlet/Minkowski; O(p^{1−1/d}) nicht in Lean, folgt erst mit q=⌊(p−1)^{1/d}⌋, s=⌈p/q⌉; sichere Schwelle p > (2‖t‖₁)^d). Folgerung confirmed als Tautologie 0.90. Korrekturen: (a) „p schlecht ⇔ λ_{n,p}(t)≡0 ∀n“ ist BEDINGT auf Kim/Kurihara-Hypothesen; (b) ‖t‖₁ nur für die 390 Manin-Werte definiert, für d=33 basisabhängig; (c) im Rang-1-Gitter Z·t kollabiert die Aussage zu „δ≡0 ⇔ δ=0 nach zentrierter Hebung“; t^⊥ war immer p-unabhängig (λ̄ ∈ t̄^⊥).
- Urteil: ~~Offene Frage …~~ Als Hebel kill 0.85: Umformulierung von INF-5 (K_p) über Z, keine p-gleichmäßige Information; die T151-Analogie trägt nur auf Lemma-Ebene (dort sind die gehobenen Relationen p-unabhängig, hier nicht). DO-NOT-RE-ATTACK als Hebel; Lemma bleibt BEWIESEN. Wortlaut korrigiert: Ш[p]=0 für unendlich viele p gibt nicht die Endlichkeit von Ш.

## 2026-12-12 — H-GRAPH (Owner): Primfaktor-Hypergraph als erzeugende Struktur — Einordnung

- Struktur: (N, |) mit Gewichten log p ist das freie kommutative Monoid ⊕_p N (Gitter von Ketten); „verschiedene Pfade zu 12“ sind kommutierende Quadrate dieses Gitters. Euler-Produkt und explizite Formel (Λ-Gewichte) sind Erzeugendenfunktionen darüber. Korrekt.
- Gegenbeispiel-Kandidat (EXTERN, aus dem Gedächtnis, nicht gelesen): Beurling-verallgemeinerte Primzahlsysteme haben exakt dieselbe multiplikative Graphenstruktur (freies Monoid, log-Gewichte), aber RH kann dort scheitern (Diamond–Montgomery–Vorhauer, Math. Ann. 2006). Falls bestätigt: die multiplikative Struktur allein erzwingt die kritische Gerade nicht; entscheidend ist die *additive* Struktur (n ↦ n+1), die der Teilbarkeitsgraph nicht enthält. Prüfung: DMV 2006 lesen.
- BSD-Analogon (bewiesen in INF-8 (U)): Familien mit allen multiplikativen/Normrelationen und FE realisieren beliebige Ш-Muster. Gleiche Lehre.
- Die additive Struktur für 389a1 ist bereits konkret vorhanden: Manin-Symbole = Nebenklassen Γ0(389)\SL₂(Z) ↔ P¹(F_389), 390 Stück = Kanten der Farey-Triangulierung modulo Γ0(389). t ist eine 1-Kokette darauf mit Zwei-Term- (Orientierung) und Drei-Term-Relation (Summe um jedes Dreieck = 0), also ein Kozyklus auf einem endlichen Graphen; die Kettenbruchpfade von [a/n]^+ sind Wege in diesem Graphen (Mediantenbildung = Addition).
- Hypothese H-GRAPH: Der erzeugende Graph für BSD ist der Farey-Quotientengraph zu Γ0(389) (additiv) zusammen mit den Hecke-Korrespondenzen (multiplikativ); Ш-Information müsste in der Wechselwirkung beider liegen, nicht im Teilbarkeitsgraphen allein. H0: auch die Kombination erzwingt nichts über unendlich viele p (L*). Status OFFEN; kein neuer Zweig, Verbindung zu H-RES (Kozyklen/Critical Group auf demselben Graphen).

## 2026-12-12 — H-BOHR (Owner): Bohr-Lift + Kronecker-Fluss — Einordnung

- Korrekt (Standard, EXTERN): log p sind über Q linear unabhängig (eindeutige Primfaktorzerlegung) ⇒ t ↦ (p^{−it})_p ist dicht in jedem endlichen Torus T^k (Kronecker); Bohr-Lift Σa_n n^{−s} ↔ Potenzreihe in z_p = p^{−s}, gültig im Gebiet absoluter Konvergenz.
- Präzise Antwort auf die Owner-Frage „welche Invarianten erhält der Fluss“: Der Kronecker-Fluss mit Q-unabhängigen Frequenzen ist eindeutig ergodisch (Weyl) ⇒ jede stetige (sogar jede L²-) flussinvariante Funktion auf dem Torus ist konstant. Der Fluss selbst erhält keine nichttriviale Invariante; Information steckt nur in der Funktion (Koeffizienten a_p), nicht in der Dynamik. Standardsatz, EXTERN.
- Für L(E,s) (389a1): Bohr-Lift gilt für Re s > 3/2; die BSD-relevante Stelle s = 1 ist ein Punkt (keine Gerade) außerhalb der Euler-Produkt-Konvergenz. Die Unabhängigkeit der Torusvariablen ist genau die Freiheit des multiplikativen Monoids (H-GRAPH); dieselbe Beurling-/(U)-Einschränkung gilt.
- Ш[p] ist eine mod-p-Größe; der Bohr-Torus ist archimedisch. Eine Übertragung ist nicht bekannt. H-BOHR: OFFEN; kein neuer Zweig.

## 2026-12-12 — H-SPEC (Owner): Phasenoperator auf dem Bohr-Torus + YM-Werkzeuge — Einordnung

- Nachgerechnet: H = −iΣ_j log p_j ∂_{θ_j} auf T^r, Eigenfunktionen e^{ik·θ}, Eigenwerte λ_k = Σ k_j log p_j = log(∏p_j^{k_j}), k ∈ Z^r. Jeder Eigenwert einfach (eindeutige Primfaktorzerlegung); Spektrum = log der S-Einheitengruppe, rein punktförmig, für r ≥ 2 dicht in R (log 2/log 3 irrational); ker H = Konstanten (= Ergodizität, H-BOHR). Owner-Schluss „kein Massengap übertragen“ korrekt.
- Inhalt: H und sein Spektrum hängen nur von den Primzahlen ab, nicht von E. Die Kurve tritt nur als Zustandsvektor auf (Bohr-Lift: Koeffizienten a_n auf den Eigenvektoren). Spektrale Rekonstruktion = Ablesen der a_n; die a_n bestimmen f, also t (Eichler–Shimura) — keine Information über das hinaus, was t schon trägt (INF-5).
- YM T058/T059/T046/T062: vom Owner ausgewertet, von mir nicht gelesen (EXTERN). Feshbach–Schur/Kron-Reduktion ist dieselbe Operation wie in H-RES.
- Fehlend (Owner benennt es selbst): Einbettung der Selmer-Information. H ist archimedisch, Ш[p] ist eine mod-p-Größe; keine bekannte Abbildung. H-SPEC OFFEN, kein neuer Zweig.

## 2026-12-12 — H-CONS (Owner): projektübergreifende Konsolidierung BSD/YM/PNP

- Geprüft: YM `formal/YM001/HSProjection.lean` existiert (172 Z.): endlichdimensionale Diagonalform, Gewichte c_i, Eigenwerte λ_i des positiven Transferoperators T, ψ_m = T^{m/2}u/‖…‖, Zertifikat proj = Tr Tⁿ·A(m)/A(m+n) − 1, Sätze proj_valid/proj_antitone/proj_rate. Übergang Operator ↔ Diagonalform: Spektralsatz (Handschritt). Owner-Zusammenfassung korrekt.
- Wörtlicher Transfer nach BSD: Die Hecke-Operatoren sind bzgl. Petersson selbstadjungiert; Potenziteration mit einem geeignet positiv gemachten Hecke-Operator rekonstruiert den Eigenvektor t. t ist bekannt (INF-5); Ш-Information entsteht dadurch nicht.
- Strukturelle Gemeinsamkeit (Owner, zutreffend): beide Programme scheitern an Gleichmäßigkeit in einem Parameter (YM: Gitterabstand a → 0; BSD: Restklassencharakteristik p → ∞). Schranken übertragen sich nicht automatisch: YM-Schranken sind archimedische Spektral-/Positivitätsaussagen, BSD braucht mod-p-Aussagen über alle p; eine Brücke ist nicht bekannt (OFFEN).
- Konsolidierungsmaßnahme (erledigt): `/root/BSD-001/CROSS-PROJECT-LEAN-INDEX.md` — eine Zeile pro Lean-Datei aus BSD-001 (25), YM-001 (45), PNP-001 (~~134~~ 257; Korrektur 2026-12-12: 134 war die Zahl der Einträge der obersten Ebene, der Index erfasst auch Unterordner) mit erster Kopfkommentarzeile, damit vorhandene formalisierte Methoden vor Neuentwicklung gefunden werden (grep). 16 Dateien ohne Kopfkommentar.

## 2026-12-12 — Abgleich Castella–Hsieh / verallgemeinerte Kato-Klassen (Owner) mit dem Bestand

- Bereits im Korpus: lit/rank2_castella.md (Castella arXiv 2204.09608v3, verallgemeinerte Kato-Klassen aus Diagonalzyklen, CM-Kurven; Hsiehs p-adische Tripelprodukt-L-Funktion als Eingabe; DR16 nur erste Zeile gelesen); Ledger RANK-2-Baseline (Z. ~122–128) mit DO-NOT-RE-ATTACK „Rang 2 aus Castella Thm B/C oder Kim Thm 1.1 allein ableiten“; Fitting-Konsolidierung mit Castella–Sano Thm B. Castella–Hsieh (Nichtverschwinden verallgemeinerter Kato-Klassen) selbst: nicht gelesen.
- Zerlegung V_{fgg*} ≅ V_pE ⊕ (V_pE ⊗ ad⁰V_p(g)): korrekt (g⊗g* = 1 ⊕ ad⁰).
- Abgleich mit den Ausschlussresultaten:
  - 389a1 ist nicht CM; Castella 2204.09608 deckt sie nicht ab (Hypothesen dort).
  - Ergebnisse sind pro p (p gewöhnlich, Zusatzhypothesen) und kontrollieren dim Sel(Q,V_pE), nicht die Torsion: gleiche Lücke G4/U1, wie vom Owner festgestellt.
  - Einziger Punkt, der über INF-9/TR-1 hinausginge: ein *globales* algebraisches Objekt, dessen Bilder alle p gleichzeitig steuern (wie ein Heegner-Punkt). Der Diagonalzyklus in X³ ist global; aber die für Rang 2 relevante Klasse κ(f,g,g*) mit Gewicht (2,1,1) liegt außerhalb des geometrischen Bereichs und entsteht als p-adischer Grenzwert in einer Hida-Familie (Darmon–Rotger; aus dem Gedächtnis, EXTERN). Sie ist daher pro p definiert, nicht Bild eines festen Zyklus — die primzahlübergreifende Gleichmäßigkeit geht genau dort verloren.
- Urteil: kein neuer Zugang über den Bestand hinaus; fällt unter RANK-2-Baseline + L*. Nächste Prüfung (Literatur): Castella–Hsieh §1 lesen, ob für weight (2,1,1) eine von p unabhängige globale Herkunft existiert. Status OFFEN.

## 2026-12-12 — H-CONS-2: Index mit Ausschlussresultaten verknüpft; Zielunterscheidung

- `/root/BSD-001/CROSS-PROJECT-LEAN-INDEX.md` erweitert um alle DO-NOT-RE-ATTACK-Fundstellen (Datei:Zeile + Auszug) aus BSD-001/EXPERIMENTS.md (26), YM-001 (16 Dateien) und PNP-001 (13 Dateien) sowie die BSD-Hebel, die 2026-12-11/12 als WIDERLEGT/kill markiert wurden. Erzeugung: `grep -rn DO-NOT-RE-ATTACK <projekt> --include=*.md` je Projekt, Auszug ±150 Zeichen; Lean-Teil: erste Kopfkommentarzeile je `*.lean`.
- Zielunterscheidung (Owner, korrekt): (Z1) dim_{Q_p} Sel(Q,V_pE) = 2 ⇔ Ш[p^∞] endlich (Rang 2 bekannt). (Z2) dim_{F_p} Sel_p(E) = 2 ⇔ Ш[p] = 0 (E(Q)/p 2-dim., Torsion trivial) ⇒ Ш[p^∞] = 0. Z2 ⇒ Z1, nicht umgekehrt. Castella–Sano/Castella/Kim-Kriterien sind Z1-Aussagen pro p oder bedingt; Ziel „Ш[p]=0 für unendlich viele p“ ist Z2.
- Castella–Hsieh §5.7 (Owner gelesen): Verbindung verallgemeinerte Kato-Klasse ↔ Rang-2-Regulator ausdrücklich vermutet. Übernommen als ZITAT (Owner); bestätigt die Einordnung im vorigen Abschnitt.
- Owner-Hinweis: BSD-Repository über GitHub nicht erreichbar; der Korpus liegt lokal unter /root/BSD-001 (Ledger, lit/, lean/, graph/).
- Korrektur 2026-12-12: Ausschluss-Teil des Index = 137 Fundstellen (BSD 26, YM 43 in 16 Dateien, PNP 68 in 13 Dateien); Index gesamt 464 Zeilen = 327 Lean-Dateien + 137 Fundstellen (nicht „204 Lean-Dateien“).
