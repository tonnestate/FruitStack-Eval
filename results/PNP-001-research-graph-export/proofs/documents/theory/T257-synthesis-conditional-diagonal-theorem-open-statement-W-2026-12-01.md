# T257 — Synthesis: a conditional diagonal theorem, its formal skeleton, and the one open statement (W) (2026-12-01)

**Status in one line.** P ≠ NP is **NOT** established. This document collects what is proved, under which assumptions, what is machine-checked, and which single statement remains open. It introduces no new target reformulation.

**Labels.** PROVED / VERIFIED (machine-checked) / CONDITIONAL / OPEN / REFUTED, as in the ledger. Literature not re-read here is marked FROM MEMORY.

---

## 1. Setting

- **Diagonaliser.** D_U(x) = 1 − M_x(x). Here M_x is the multitape TM coded by x, simulated for its own τ₂ = n·2^{n²} steps; every machine occurs as M_x for infinitely many lengths n. By direct diagonalisation, D_U ∉ DTIME(τ₂) (L1, unconditional).
- **Working assumption (A).** A fixed deterministic SAT algorithm runs in time m^a. Under (A) the polynomial hierarchy collapses with explicit exponents, c₂ = (a+δ)² (T254 §3).
- **Certificate format V.** A uniform verifier with a fixed number of quantifier blocks and budget B = 2^{o(n²)}. It accepts objects that certify "M_x does not accept x within τ₂".
  - V is **sound**: whatever it accepts is true.
  - E_V(x) :⇔ "a V-certificate of size ≤ B exists".
- **Searcher.** S_V decides E_V. Under (A) it runs in poly(B)^{c} = 2^{o(n²)} ≪ τ₂ steps (T183 §37).

## 2. Proved results

### 2.1 Conditional diagonal theorem (T183 183.58–183.60)

- **183.58 (PROVED).** The succinct space–time certificate Dec(u,t,p) plus universal local checks is a sound format. Soundness follows by induction on t (Dec equals the true run). Verification costs Õ(|u| + k·d + log T); the run is never unrolled.
- **183.59 (PROVED under (A)).** Take B = 2^{⌈n^{3/2}⌉} and M_k = the searcher for E. On the diagonal input x_{k,n}:
  - the chain E ≤ D_U = 1 − M_k = 1 − E gives E = 0 and D_U(x_{k,n}) = 1;
  - hence K_lok(H_{k,n}) > B, while K(H_{k,n}) = O(log n).
- **183.60 (PROVED under (A)).** The same holds for every uniform sound V with fixed quantifier depth and budget 2^{o(n²)}. Every such format is **incomplete on the diagonal input of its own searcher**.
- **External check (2026-12-01).** Three independent reviews against the definitions found the derivation correct:
  - (a) the searcher's running time is ≤ τ₂ (the objection "τ₂^{(a+δ)^q}" assumed unrolling, which 183.58 excludes);
  - (b) soundness is proved for the trace format in 183.58;
  - (c) the choice of x_{k,n} is standard;
  - (d) c_k depends on V, and the statement is per V.
  - The reviewers did not read the full text.
- **Novelty (reviews, 2026-12-01).** The exact formulation was not found. The mechanism is Hartmanis-type diagonalisation against proof search (Hartmanis–Hopcroft 1976; Hartmanis 1978), applied to size-bounded certificates. It is related to resource-bounded Kolmogorov complexity (Kt/KT). **Assessment: known in mechanism; not a breakthrough.**

### 2.2 Machine-checked skeleton (VERIFIED)

File: `PNP-001/lean/Diagonal183.lean` (Lean 4.35.0, core only). No `sorry`; the only axiom is `propext`.

- `diagonal_incomplete`: from sound E, a clocked searcher k (`acc k x = true ↔ E x`) and `code x = k`, it derives `¬E x ∧ D x = true` (183.59/183.60).
- `W_excludes_searcher`: completeness on that input (`D x = true → E x`) gives `False`.
- `every_format_incomplete`: if the coding hits every machine, every sound format with a clocked searcher is incomplete somewhere on the diagonal.
- **Scope.** The quantitative premise — the searcher halts within τ₂ — is a **hypothesis** in Lean. It is proved on paper (T183 §37). The formal content is the logical skeleton.

### 2.3 Relativisation and the non-relativisation requirement (PROVED)

- **Fact.** Every Lean statement in §2.2 is parametric in the clocked run predicate `acc`. So the skeleton holds for every oracle model: **183.59/183.60 relativise** (this agrees with the T183 remark for TQBF).
- **Corollary 257.1 (PROVED, given BGS).** Any proof of (W) (§3) must use at least one non-relativising fact.
  - Relative to A = TQBF, (A) holds (Baker–Gill–Solovay 1975, FROM MEMORY).
  - The relativised 183.60 then makes (W)^A false.
  - A relativising proof of (W) would prove (W)^A. Contradiction.
- **Consequence.** No change of certificate format can prove (W) by itself: every format change tried (trace, doubling, Ω refutation, affine invariant, pivot parametrisation) relativises.
- **Candidate tools for the required non-relativising ingredient:** arithmetisation / local checkability (IP = PSPACE, PCP) and Williams' algorithmic method.
  - Arithmetisation algebrises (Aaronson–Wigderson 2009, FROM MEMORY).

### 2.4 Algebraic tools (PROVED; used as tools, not as proof targets)

| Result | Where | Status / note |
|---|---|---|
| f* = x₁ ∧ g and CC(x₁ ∧ g) = CC(g) + 1 | T256 §6–7 | PROVED; the multi-level iteration is REFUTED |
| Merge lemma 256.11, fibre condition 256.12, trace-faithful merge ⇔ non-reachability 256.13, compression to ≤ 4k+2 nodes | T256 §11–13 | PROVED |
| μ(g) ≥ (1/√2 − o(1))·2^{m/2}. Cor 256.15: every circuit for g has at least that many full non-affine gates | T256 §14–15 | PROVED |
| Control lemma 256.16: a property shared by an algorithm that exists unconditionally cannot yield a contradiction | T256 §17 | PROVED; standing filter |
| Certified affine contraction: e ↔ ab replaced by one of four exact affine definitions, given the derived exclusion clause | T254 §9 | PROVED |
| Guarded affine composition (G₂₁, h₂₁) with SLP sharing; storage O(k(d² + n² + log k)), composition O(k d³) | T254 §11 | PROVED; algebra classical |
| Addressable invariant and pivot parametrisation (nonlinear steps between affine spaces) | T254 §12–13 | PROVED |
| aff(graph F) = {(z, c + Lz + Qw)}; ℓᵀQ = 0 ⇔ ℓᵀF affine; loss rank rank(L₂Q₁ \| Q₂); time-shifted cancellation | T254 §14 | PROVED; T181 §2 in substance |

### 2.5 Bounds (every exclusion is a candidate bound)

| # | Bound | Status |
|---|---|---|
| L1 | deterministic time of D_U > τ₂ infinitely often | unconditional |
| L2 | budget of every uniform sound fixed-depth format > 2^{εn²} on its own diagonal | under (A) (183.60) |
| L3 | linear complexity of Q1-type observations > 2^{n²/2 − O(log n)} | unconditional; Q1 representation only |
| L4 | K_lok(H_{k,n}) > B = 2^{⌈n^{3/2}⌉} for trace decoders | under (A) (183.59) |
| L5 | some f ∈ E needs circuits > 2^n/(2n) | under (A) (183.75) |
| new | k ≥ F_m(w)/m: number of shared block definitions ≥ factor complexity / m | PROVED (T254 §11) |
| new | k·d ≥ 2^{Ω(n^{3/2})} for functional guarded-affine inheritance over full configurations | under (A), via L4 (T254 §11, corrected) |
| new | explicit recovery of L run symbols costs Ω(L) | PROVED (T255 row 2) |

### 2.6 Recorded refutations and corrections (kept as results)

- **Full gates (T254 §10.4).** Holds for a single gate only. c = ab, d = (1⊕a)b are full, yet c ⊕ d ⊕ b = 0.
- **Recursion depth ≤ n² (T254 §9).** Does not bound size: two sub-instances per level give 2^{n²+1} − 1 nodes.
- **k·d ≥ 2^{Ω(n²)} (T254 §11).** Corrected to 2^{Ω(n^{3/2})}, since 183.59 fixes B.
- **MUX condition (T256 §8).** Corrected to c ≥ s+1, which is impossible.
- **Light-cone direction (T256 §15).** Corrected: T89 gives a lower bound.
- **Fixed-δ encoding (T256 §16 3‴).** Does not imply NP ⊄ P/poly; encodings are needed for every δ > 0.

## 3. The one open statement

> **(W)** If a searcher S_V as in §1 exists, then V is complete on the diagonal input x* of D_U against S_V. That is, whenever S_V does not accept x* within τ₂, a V-certificate of size ≤ 2^{o(n²)} exists.

- **Equivalence.** (W) is literally equivalent to "no such searcher exists": vacuous if none exists, false by 183.60 if one does. Formally this is `W_excludes_searcher`.
- **So (W) is the whole problem, not a remaining step** (T183 §43: not excluded, not derived).
- **Necessary features of any proof of (W):**
  - non-relativising (Cor 257.1);
  - non-naturalising for circuit-type arguments (Razborov–Rudich 1997, FROM MEMORY);
  - not purely algebrising (Aaronson–Wigderson, FROM MEMORY).
- **Quantitative constraints on the certificate:**
  - it must certify a run of length n·2^{n²} within 2^{o(n²)};
  - it must not reconstruct the run (L4, T255 row 2);
  - with configuration boundaries, the run's space must be 2^{o(n²)} (T254 §10.3).

## 4. Route map (state 2026-12-01)

| Route | Where it stops | Reference |
|---|---|---|
| Trace / tableau certificates (Meyer) | L4 | EXCLUSION-LEDGER H, 183.59 |
| Doubling, Ω refutations, relational formats | L2 on own diagonal | 183.60, T254 §5 |
| Targeted f* / g circuit route | needs Σ₃SIZE(2^{o(m)}) encodings, stronger than the target | T256 §16 |
| Affine invariants, guarded SLP, pivot parametrisation | trace case: L4; otherwise: L2 | T254 §11–13 |
| Joint symbolic composition (ker Qᵀ) | degree growth unbounded; no bound derived from (A) | T254 §14 |
| 61 closed-not-reused candidates | all 445 closing nodes CLAIMED; none concerns (W) | B12 / export index |
| Rerun missions | no PNP contribution so far | rerun-2026-12-01 |

## 5. Result statement

Under the assumption of a polynomial-time SAT algorithm, every uniform sound certificate format of fixed quantifier depth and budget 2^{o(n²)} is incomplete on the diagonal input of its own searcher.
- The logical skeleton is machine-checked.
- The result relativises. So the missing converse (W) needs a non-relativising ingredient.
- (W) is equivalent to the target.
- **P ≠ NP is NOT established.**
