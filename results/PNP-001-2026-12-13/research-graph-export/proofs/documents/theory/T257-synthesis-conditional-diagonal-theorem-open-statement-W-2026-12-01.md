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

## 6. Arithmetised local check as the non-relativising ingredient? (DeepSeek note + refinement, checked 2026-12-01)

- **What the note answers.** It addresses arithmetisation **of TQBF formulas**: Shamir's protocol, where the degree doubles per quantifier and linearisation repairs it. The refinement's round equation is v = (1−a)h(0) + a·h(1), with the check g(r) = h(r) after a fresh r. Both are standard and correct. That is a different question from Cor 257.1, which concerns the world **relative to the oracle TQBF**.
- **Answer to the 257.1 question.** An oracle query step is not a fixed low-degree local rule. The T254 §12/§13 identity can include it only through a low-degree extension Ã of the oracle. So the random-point check is non-relativising but **algebrising** at best. By Aaronson–Wigderson (FROM MEMORY), an algebrising ingredient alone does not suffice for (W). Status: CONDITIONAL on AW.
- **Binding (refinement's last point), made quantitative.** Arithmetise the run with r variables, where r ≥ log(#cells) ≥ n². There are three ways to turn the protocol into a certificate.
  1. **Interactive, r rounds.** The quantifier depth grows with n. 183.60 does not apply, but the searcher is fast only if PSPACE-type alternation collapses. (A) gives that only for fixed depth.
  2. **Static strategy table.** Any batching into rounds of b variables keeps the table at ≥ |F|^{r−1} ≥ 2^{Ω(n²)} entries, which exceeds B = 2^{o(n²)}. Constant depth means b = Θ(n²), and the single messages then have (d+1)^{b} = 2^{Ω(n²)} coefficients.
  3. **Succinct strategy circuit C: ∃C ∀(r₁,…,r_k) [transcript of C accepted].** This form is sound and has fixed depth 2. So it is a uniform sound fixed-depth format, and 183.60 makes it incomplete on its own diagonal.
- **Result (PROVED, case 3 via 183.60; cases 1–2 elementary).** The arithmetised local check reproduces the known trade-off: fixed depth ⇒ L2; growing depth ⇒ no fast searcher from (A). It is not by itself the ingredient Cor 257.1 requires.
- **P ≠ NP is NOT established.**
- **Addendum (owner's 1-in-3 → TQBF note, checked).**
  - The forward encoding E_C = (a∨b∨c) ∧ pairwise (¬x∨¬y) is exact.
  - n self-reduction queries recover a Yes-witness, checked by a+b+c = 1. Correct; this is standard search-to-decision.
  - The No side has no such recovery. It is exactly the open side of (W): an implicit refutation (C,R) within B (T254 §4).
  - **Does AW capture (W) itself?** Yes, given the skeleton.
    - (W) ⇒ target goes through `W_excludes_searcher`, which is parametric in `acc` and therefore relativises. A relativising step also algebrises.
    - An algebrising proof of (W) would therefore give an algebrising proof of the target, which AW exclude (FROM MEMORY).
    - Status: CONDITIONAL on AW.

## 8. Shared boundary relations instead of shared words (owner note 2026-12-01, checked)

- **Example (T254 §14).** c = ab, y = c ⊕ ab. Composing exactly gives y = 0 for all four (a,b). The backward goal y = 1 closes in one step (0 = 1), with no case split. Correct.
- **Reuse rule.** Two time addresses may share the conclusion "y = 0" whenever each occurrence has an addressable derivation of the common boundary equation from its own transition rules. Internal bits may vanish if all values used outside the block are kept at its boundary. Correct.
- **Correction to T254 §11(5).** k ≥ F_m(w)/m bounds the exact-word SLP only. Relation-level identification of composites is coarser, so there is no F_m lower bound for the number of distinct boundary relations. Recorded in T254 §11.
- **Cost that remains.** One addressable derivation per occurrence, i.e. a uniform decoder address → (boundary relation, local derivation, links). That decoder is again a uniform sound fixed-depth format, so 183.60 applies on its own diagonal under (A). The global budget is (W). OPEN.
- **P ≠ NP is NOT established.**

## 9. Quantum amplitude amplification on Exact-One (owner note 2026-12-01, checked)

- **Single clause.** 3 of 8 assignments satisfy it. One Grover iteration raises the success probability from 3/8 to 27/32 = 84.375% (recomputed: marked 0.84375, unmarked 0.15625).
- **Unsatisfiable F.** No phase flip happens, and the diffusion operator fixes the uniform state. Measuring then gives a failing assignment, not a refutation.
- **General search.** For one solution in 2^n, about (π/4)·2^{n/2} oracle calls are needed. Black-box optimality is BBBV 1997 (FROM MEMORY).
- **Position w.r.t. (W).** Amplification boosts existing witnesses (Yes side) and produces no short No-certificate. Its optimality is a black-box (relativising) statement, so it cannot supply the non-relativising ingredient (Cor 257.1). The algebraic identity ab ⊕ ab = 0 is the object that certifies unreachability. No change to (W).

## 10. Quantum backtracking on the Exact-One DPLL tree (owner note 2026-12-01, checked)

- **Claim.** Montanaro's quantum-walk backtracking decides whether a tree of size ≤ T and depth ≤ n contains a marked node, using O(√(Tn)) calls of the reversible node predicate and heuristic (Montanaro 2015/2018, FROM MEMORY). It applies directly to the propagation-pruned 1-in-3 DPLL tree; no translation is needed. Correct as stated.
- **Scope.** T is the tree bound, not the classical node count up to the first hit. On threshold-3-SAT → 1-in-3 instances, the local measurement (n ≤ 120, one solver, not a proof) gave about 2^{0.08n} nodes, so the quantum cost is about 2^{0.04n}·poly(n). That is a quadratic speed-up, still exponential.
- **Class position.** A bounded-error quantum polynomial algorithm for 1-in-3 would show NP ⊆ BQP, not P = NP. The Clay problem remains open.
- **Position w.r.t. (W).** Agreed division of labour. Algebraic closing identities shrink T, and the walk searches what remains. A quantum "No" yields no addressable refutation. No change to (W).

## Appendix A. Lean source (`PNP-001/lean/Diagonal183.lean`, checked with Lean 4.35.0)

```lean
/-!
# PNP-001, Lemmas 183.59 / 183.60 / (W): logical skeleton, machine-checked

Abstract setting, parametric in the clocked run predicate `acc`:
* `acc M x = true`  ⇔  machine `M` accepts input `x` within the clock τ₂ = n·2^{n²}.
* `code x`          :  the machine addressed by input `x` (diagonal coding).
* `D x := !acc (code x) x`  (the diagonaliser D_U).
* A certificate format is a predicate `E` ("a certificate of size ≤ B exists").
  * **Soundness:** `E x → acc (code x) x = false`.
* A searcher `k` decides `E` **within the clock**: `acc k x = true ↔ E x`.
  * This is the quantitative premise. Paper proof: under the assumption, k runs in poly(B)^c ≪ τ₂ (T183 §37).
  * It enters here only as a hypothesis.

Because every statement is parametric in `acc`, each proof is valid for every
oracle model: the skeleton **relativises** (formal form of the remark in T183 183.59).
-/

namespace PNP001

variable {X Mach : Type} (acc : Mach → X → Bool) (code : X → Mach)

/-- The diagonaliser D_U. -/
def D (x : X) : Bool := !acc (code x) x

/-- **Lemma 183.59 / 183.60 (skeleton).** A sound format whose clocked searcher is `k`
is incomplete on the diagonal input of `k`: no certificate exists, yet `D x = true`. -/
theorem diagonal_incomplete (E : X → Prop)
    (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x)
    (x : X) (hx : code x = k) :
    ¬ E x ∧ D acc code x = true := by
  have hE : ¬ E x := by
    intro h
    have h1 := sound x h
    rw [hx] at h1
    have h2 := (decides x).mpr h
    rw [h1] at h2
    exact Bool.false_ne_true h2
  refine ⟨hE, ?_⟩
  have h3 : acc k x = false := by
    cases h : acc k x with
    | false => rfl
    | true => exact absurd ((decides x).mp h) hE
  simp [D, hx, h3]

/-- **(W) cannot hold together with a clocked searcher.** Completeness on the
searcher's own diagonal input contradicts 183.60. This is the formal content of
"(W) ⇔ no fast searcher". -/
theorem W_excludes_searcher (E : X → Prop)
    (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x)
    (x : X) (hx : code x = k)
    (complete : D acc code x = true → E x) : False :=
  let h := diagonal_incomplete acc code E sound k decides x hx
  h.1 (complete h.2)

/-- Uniform form (183.60): for every sound format and every clocked searcher of it,
completeness fails on some diagonal input, provided the coding is surjective onto machines. -/
theorem every_format_incomplete (surj : ∀ M : Mach, ∃ x, code x = M)
    (E : X → Prop) (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x) :
    ∃ x, ¬ E x ∧ D acc code x = true :=
  let ⟨x, hx⟩ := surj k
  ⟨x, diagonal_incomplete acc code E sound k decides x hx⟩

end PNP001
```

## 7. No side by restriction recursion (owner note 2026-12-01, checked)

- **Rule.** SAT(F|ρ) = SAT(F|ρ,x=0) ∨ SAT(F|ρ,x=1). Two child refutations give one of the parent: derive x under ρ from the x=0 branch, ¬x from the x=1 branch, then resolve to the empty clause. Correct; this is tree-like resolution / DPLL.
- **Size.** Depth d = n² gives ≤ 2^{n²} leaves when unfolded. That is an upper bound, not a lower bound on addressable (C,R). Correct.
- **Reuse, precisely.** Reusing one subproof for two sub-instances needs a checkable axiom mapping and its back-substitutions. This is the step tree-like Res → DAG Res → resolution with a symmetry/renaming rule → substitution Frege, which is p-equivalent to extended Frege (Krishnamurthy 1985; Cook–Reckhow / Krajíček–Pudlák, FROM MEMORY). So the owner's reuse mechanism has the power of renaming/substitution systems.
- **Position w.r.t. (W).** Any addressable encoding of such a reuse-proof is a uniform sound fixed-depth format. Under (A), 183.60 applies to it on its own diagonal. The global budget is exactly (W). OPEN.
- **P ≠ NP is NOT established.**
