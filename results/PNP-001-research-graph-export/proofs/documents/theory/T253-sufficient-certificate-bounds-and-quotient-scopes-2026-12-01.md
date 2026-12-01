# T253 — Sufficient certificate bounds on Ω (owner) checked; scopes of Lemma K quotients; global ANF degree of tableau address functions (2026-12-01)

**Source.** Owner messages of 2026-12-01: "Lemma K beschränkt zeitlich beobachtungserhaltende Quotienten…" and "Dann definieren wir die fehlenden Schranken ausdrücklich…". Read for this note: T186 §3–§6 (l.31–81), T196 §8–§10 (l.152–227), T181 (grep of statements; l.49 Remark 181.4). Independent derivation and measurement: Claude (Opus 5.5).

**Checks:**
- `checks/DEG001/anf_tableau.py` → `.out`;
- `checks/DEG001/rule90_circuit.py` → `.out`.

## 1. Quotient types and the exact scope of Lemma K (definitions; owner precision accepted)

Let F be the step map, h the acceptance observation, and T the clock.

| Type | Defining condition | Covered by Lemma K? | Size |
|---|---|---|---|
| (Q1) Observation congruence | One time-independent partition ~ with z~z' ⇒ Fz~Fz', and h constant on classes. Preserves the whole sequence a_t. | **yes** (T186 §3; T196 §9 corrected form) | > ℓ classes infinitely often, for every construction |
| (Q2) First-hit preserving | Preserves min{t : a_t = 1} | yes, if realised as (Q1); otherwise not covered | ≥ number of distinct hit times needed |
| (Q3) Time-indexed decision congruence | Partitions ~_t with F(~_t) ⊆ ~_{t+1} and h constant on classes of ~_T only | **no** | 2 classes per layer suffice (backward reachability) |
| (Q4) Decision-preserving transformation Ω → Ω′ | D(Ω) = D(Ω′) only, with no temporal compatibility (owner's soap-film direction) | **no** | information-theoretically 2 classes |

- A "decision-compatible congruence" must state which of (Q1)–(Q4) is meant. The general wording was too broad. Lemma K binds (Q1) only.
- For (Q3)/(Q4) the class count is not the obstruction. What matters is the **description size** of the partition or transformation plus the cost of verifying it. That is the quantity bounded below.
- For an explicitly constructible (Q3) partition, T196 §8.2(b) applies, conditional as stated there.
- (Q4) without a cheap construction is OPEN. No existing T excludes it. T196 delimits relational/congruence methods; it does not cover topological transformations of Ω.

## 2. Owner's sufficient bounds (CHECKED; correct as sufficient conditions)

**(i) Budget.** B_max = 2^{n²/(2α^k)}, α = a+δ. Then B_max^{α^k} = 2^{n²/2} < n·2^{n²}.
- This is F1 with ε = 1/(2α^k). The example a = 2, δ = 0.1, k = 2 gives 1/(2·4.41) = 0.113379. Reproduced.

**(ii) ANF.** γ_{i,S} = ⊕_{U⊆S} C_i(1_U). This is the F₂ Möbius transform. Correct, and checked as an involution in `anf_tableau.py`.

**(iii) Cost accounting.**
- B ≤ poly(n)·M(b,d) holds if B includes evaluating C at j and at its premise addresses. That costs ℓ·W·b per evaluation, with W ≤ M.
- The sufficient condition is α^k(log₂ M + O(log n)) ≤ (1−γ)n² for some γ > 0. This matches the owner's condition with the stated slack.

**(iv) Degree.**
- d ≤ n^{3/2} and b = poly(n) give log M ≤ d·log(eb/d) = O(n^{3/2} log n) = o(n²).
- If b < 2d, then log M ≤ b = O(n^{3/2}).
- Correct.

**(v) Support and circuits.** W_Ω(C) ≤ 2^{o(n²)}, or a circuit size of 2^{o(n²)}, also suffices. The correct accounting replaces M by the evaluation cost of C.

**Scope.**
- These are sufficient conditions on a **sound and complete** ∃u∀j∃v format; T171 supplies soundness.
- None of them is necessary (owner, §5).
- Any such C gives D_U ∈ Σ_kTIME(B) and hence the necessary consequence F4.2: D_U ∈ DSPACE(B), with whatever premises the derivation of C has.
- Lemma 183.34 does not apply. Its class requires the ∃-block to list the subclaims explicitly; an algebraically described C does not.

## 3. Measurement: does low local degree transfer to the global ANF degree of the address function? (DEG001)

**Setting.**
- f(t,p) is the cell value of a tableau, with address bits b = τ + w (binary t, p).
- This measures the **canonical trace choice** C = tableau. It does not measure D_U, and it does not measure an arbitrary certificate C.

| System (local rule) | b | Global ANF degree | Support / 2^b |
|---|---|---|---|
| Rule 110, single seed (universal, local degree 2) | 8–18 | 0.90b – b | 0.37–0.41 |
| Rule 110, random row | 8–18 | 0.88b – b | ≈ 0.50 |
| Rule 30 | 8–18 | 0.94b – b | ≈ 0.44 |
| Rule 90 (**local degree 1**, XOR) | 8–18 | **= b** | 0.39–0.56 |
| Binary counter | 8–12 | ≈ b/2 + 1 | 0.14 → 0.05 |

**Findings (PROVED for the instances computed).**
- Low local degree does **not** transfer to low global ANF degree of the trace address function. Even the linear rule 90 has full degree b.
- Rule 90 has a poly(b) circuit (Lucas: cell = [s even] ∧ [(s/2) & ~t = 0], with s = t+p−c). This was verified with 0 mismatches for w = 9, t < W/2.
- So ANF degree and support **overstate** complexity: for trivial systems they are maximal. Their source is the binary address arithmetic (carries), not the computation.
- The meaningful size measure for C is therefore circuit or evaluation cost (owner, §5), not d or W.
- For D_U's trace, b ≈ 2n² + O(log n). If the trace behaves like these instances, its degree is ≈ b ≫ n^{3/2}, so the degree criterion (iv) would fail for the trace choice.
- This is a measurement on analogues, not a proof for D_U, and it excludes nothing (rule 3). C need not be the trace.

## 4. Status

- Owner bounds (i)–(v): CORRECT as sufficient conditions.
- Quotient definitions (Q1)–(Q4): PROVED as classification. Lemma K binds (Q1) only.
- DEG001 measurements: PROVED for the computed instances.
- The transfer "local Ω degree ⇒ small global description of C" is OPEN.
  - It fails for the ANF measure already on rule 90.
  - For the circuit measure it is untested here.
- OBL-Ω OPEN; P ≠ NP not claimed.

COMBINATIONS:
- (Q4) × circuit measure: a decision-preserving transformation Ω → Ω′ whose description is a circuit of size 2^{o(n²)}. Verification follows T186 §4 (Π_1 check over configurations, poly under P = NP). Requirement (ii) of T186 §4, a succinct configuration encoding, is the binding premise.
- Address re-encoding × ANF: re-measure with carry-free address codes (one-hot/unary, Gray, residue). Rule 90 suggests that the degree comes from carries. A certificate whose address code makes C low-degree would satisfy (iv) directly.
- T181 quadratic check × (Q3): use the quadratic coefficient test to verify layer-wise partitions ~_t without listing classes.

## 5. Owner's implicit-resolution certificate for D_U (checked by Claude, 2026-12-01)

**Format.**
- Φ_x is the succinct CNF "M_i accepts x within T steps". D_U(x) = 1 ⇔ Φ_x is unsatisfiable. Correct by the definition of D_U.
- The certificate is circuits (C, R). C(i,ℓ) is clause membership; R(i) gives the rule, the premises p, q and the pivot z.
- The format is ∃(C,R) ∀(i,ℓ) V.
- V must check, for every i:
  - (a) Axiom: C(i,ℓ) = A_x(R(i), ℓ), where A_x is the poly(n)-size clause circuit of Φ_x.
  - (b) Resolution: C(i,ℓ) = (C(p,ℓ) ∧ ℓ≠z) ∨ (C(q,ℓ) ∧ ℓ≠¬z), C(p,z) = C(q,¬z) = 1, and p, q < i.
  - (c) Final clause: C(i_f,ℓ) = 0 for all ℓ.
- V evaluates C and R a constant number of times, so the matrix time is poly(|C|+|R|+n²).

**Results.**
- **Soundness: PROVED**, by induction on i.
- **Completeness: PROVED** with size ≤ the explicit refutation size, 2^{O(n²)}.
- Hence D_U ∈ Σ_2TIME(poly(S_Ω)).
- **Under P = NP (PROVED consequence, a real intermediate statement):** S_Ω(x) ≥ 2^{n²/(c(a+δ)²)} for infinitely many x with D_U(x) = 1. A proof must derive the opposite from P = NP.
- **Canonical refutation:** forward unit propagation derives unit clauses [cell(t,p) = v]. Its C contains the tableau, so |C| ≥ the tableau circuit size (Meyer route). A small S_Ω therefore needs refutations whose clauses are not unit trace facts, i.e. wide clauses or extension variables.
- **Literature** (search results and abstracts read; full texts NOT REVIEWED):
  - Krajíček, "Implicit proofs", JSL 69(2) 2004: iP from P; iEF corresponds to V^1_2.
  - Wang, "Implicit Resolution", LMCS / arXiv 1308.5608: a resolution-based implicit system is p-equivalent to Extended Frege. This holds for explicitly given (poly-size) formulas. Φ_x is exponential and only implicitly given, so this equivalence does not directly apply.
- **OPEN:** a construction of (C,R) of size 2^{o(n²)}, or of the constant-exponent target, from P = NP (for example from the code of the SAT algorithm).
