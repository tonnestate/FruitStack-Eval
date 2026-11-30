# T153 — Four-Clock Temporal Complexity Conservation and Uniform Diagonalization (Opus 5.5, 2026-11-30)

Register check: the ID T153 was free.

Status overview:
- **PROVED:** §1–§7 (all theorems below, with complete elementary proofs, unless a step is marked [cited]).
- **REFUTED:** three candidate transfers (§5).
- **BARRIER (PROVED):** relativization of the whole four-clock diagonalization (§6).
- **OPEN:** T127.B(b)/(40a) and B. The precise missing transfer is in §8.

No claim about P vs NP. No novelty claim for single steps: tableau, padding, relativization and prefix search are classical. New here is how they are put together, together with Thm 4/5.

Sources:
- MMW STOC19, read in the original (pdftotext, this session):
  - Problem definition: "output a Boolean circuit for T of size at most s(n) … (or report that no such circuit exists)".
  - Thm 1.2, 1.3, 4.1 as recorded in T152.
  - MMW themselves: "our main results are not implications per se, but rather unconditional constructions of fast algorithms and circuits with short calls to Σ3SAT".
- Williams ECCC TR12-059, abstract read in the original:
  - "For every k, P ⊄ P-uniform SIZE(n^k) … if size O(n^k) circuits for L exist, they take super-polynomial time to generate"
  - plus a uniformization lemma for NC¹ ⊆ ACC⁰/TC⁰/poly.
- Murray–Williams CCC 2017, abstract read in the original:
  - Easiness amplification.
  - "problems solvable in n^{1+ε} time which are not in LOGSPACE-uniform n^{1+o(1)} size", explicitly marked **non-relativizing** by them (an oracle where it fails).
- Full texts of TR12-059 and CCC17 were not read in this session. Only these abstract statements are used, and only in §7.
- Internal: T124 (three-clock lemma, OBL-3C), T127, T152, T70, T118.
- The identities "R + Φ = R_max" and "(T−H)C = G" do **not** appear in any PNP-001 document; searched with grep over theory/manuscript/protocol/ledger. They are not used here (see §9).

---

## 0. Model
- n is the parameter, N = 2ⁿ, s = n².
- A one-pass algorithm A = (U, S) consists of a deterministic machine U and space S(n) = poly(n).
- Transition family: q_{t+1} = Δ(n, t, q_t, b_t). The state q contains all persistent information: work tape, head positions, phase, counter t.
- Block merges (MMW Algorithm 1) are covered: steps without a new bit are folded into the next read event; T_t is the total time between two read events.
- Output: Out_A(T) = ψ(q_N). Since A is deterministic, Out_A is a **function of the truth table T**. Correctness: Out_A(T) is a circuit of size ≤ s for T, or ⊥ if none exists.

## 1. The four clocks (definitions)

| Clock | Quantity | Notes |
|---|---|---|
| **C1 structural** | R_t = number of reachable states at time t; structural content log R_t ≤ S | Explicit graph size ≠ semantic structure: two prefixes are semantically equal iff they get the same output for every suffix (residual class). R_t counts the algorithm's classes, which refine the residual classes. |
| **C2 algebraic** | M_t = D_t + J_t on the care set X_t (T152) | Includes the temporal balance Σ M_t = dim V_N − dim V₀ − N + Σ(L_t+J_t). |
| **C3 execution** | T_t = running time of U between read events | C3_total = T_init + Σ_t T_t + T_out. Linear and nonlinear operations, memory access, re-encoding and output are all inside T_t. |
| **C4 uniform construction** | K_t = time to output, given (n, t), a circuit for Δ_{n,t} on {0,1}^S × {0,1} | For a nonuniform family {C_{n,t}}: K = construction time; ∞ if not constructible. Existence of small circuits is **not** C4. |

**No double counting:** C1–C4 are different levels of description. Only the couplings K1–K3 are proved.

## 2. Coupling identities (PROVED)
**K1 (C2 ≤ size ≤ C3²).**
- M_t ≤ size(Δ_{n,t}) ≤ O((T_t + S)²).
- Proof: the computation tableau of U on inputs of length S+O(n) with T_t steps is a circuit of size O(T_t·(T_t+S)) (Cook–Levin construction). By T152 L8, MC ≤ size.

**K2 (C4 ≤ poly(C3) for uniform algorithms).**
- If U is clocked with time bound p(n), the tableau circuit from K1 can be written down from (n, t) in time O(p(n)²·log p(n)).
- So K_t ≤ poly(p(n)).

**K3 (C3 ≤ C4 + size, after switching algorithms).**
- Given a family constructible in time K and of size σ, the algorithm "construct C_{n,t}, evaluate it on (q, b)" has T'_t ≤ K + O(σ log σ).
- Consequence: inf_A max_t T_t and inf_{uniform families} (K + σ) are polynomially equivalent.

**Corollary K (collapse of the fourth clock).**
- For uniform algorithms, C4 is no separate resource: every uniform lower bound is a C3 lower bound and vice versa, up to polynomials.
- C4 differs from C3 only against **nonuniform** families. That is exactly the gap between stress test 1 (P=NP: uniform) and stress test 2 (NP ⊆ P/poly: only existence).

## 3. Four exponential horizons (PROVED)
τ_i(n) = 2^{n^i}.

**Lemma H1.** For every fixed c > 0, τ_i^c = o(τ_{i+1}): τ_i^c/τ_{i+1} = 2^{−n^i(n−c)} → 0.

**Lemma H2.** DTIME(τ_i^c) ⊊ DTIME(τ_{i+1}) by the deterministic time hierarchy: τ_{i+1} is time-constructible and τ_i^c·log τ_i^c = o(τ_{i+1}).

**Lemma H3 (what fits where).**
- (a) A circuit of size s on n inputs has a description of ℓ(s) ≤ s(2⌈log₂(n+s+1)⌉+2) bits. For s = n²: ℓ ≤ 4n² log n + O(n²).
- (b) Enumerating all such descriptions and evaluating each on all 2ⁿ points costs ≤ 2^{ℓ}·2ⁿ·poly(n) = 2^{O(n² log n)}.
  - That is o(τ₃) by H1, since n² log n = o(n³).
  - It is **not** shown to fit inside τ₂: the upper bound 2^{4n² log n} exceeds τ₂. Fitting would need a smaller count; the classical count of 2^{Θ(s log s)} distinct functions [cited] rules that out.
- (c) Certificate check (circuit C against a truth table): 2ⁿ·poly(n) ≤ τ₁·poly.
- (d) Diagonalization against all machines of description length ≤ log n with budget τ_i^c: inside τ_{i+1}, by H2.
- (e) Moving between budgets: padding from length n to 2^{n^i} costs exactly the padding length (T124 §1).

**Theorem 1 (unconditional placement of B).** search-MCSP[n²] has a deterministic one-pass algorithm with poly(n) space and update time 2^{O(n² polylog n)} ⊆ τ₃^{o(1)}.

Proof:
- MMW Thm 1.2 with A = ∅ gives update time Õ(s²) plus Σ₃SAT queries of length m = Õ(s).
- Each query can be answered by brute force over all three quantifier blocks in O(m) space and 2^{O(m)} time.
- Õ(s) = n²·polylog n = o(n³).

So B is a question **inside** the horizons: per-update cost lies between poly(n) and 2^{Õ(n²)}, total time between N and N·2^{Õ(n²)}.

H1–H3 alone (pure staggering of the clocks) give neither compression nor contradiction, because every quantity above is an upper bound.

## 4. Reference theorem and uniform algebraic construction (PROVED)
**Theorem 2 (reference).**
- Let H be decidable with H ∉ P; for concreteness H ∈ DTIME(τ₂) \ DTIME(τ₁^{O(1)}), which exists by H2.
- Define δ_t(q, b) = χ_H(t), where t is read in binary with n bits.
- (i) Each δ_t is constant, so M(δ_t) = 0, size O(1), and on every care set D = J = 0.
- (ii) Δ(n, t, q, b) = χ_H(t) is not in FP. If it were, run x ↦ Δ(|x|, x, 0, 0) in poly(|x|) time; that decides H ∈ P, a contradiction.
- (iii) Built into a correct algorithm: let A be any correct algorithm (e.g. Thm 1) and add a register that writes χ_H(t) at every step and that the output ignores. A' stays correct. C2 is unchanged up to O(1) per step (the χ_H bit is constant for each t). C3 and C4 become non-polynomial.

Consequences:
- Lower bounds on C2 do not reach C3 (C2 = 0 while C3 is not poly).
- Uniform hardness of one algorithm says nothing about B. B is a statement about **inf over all correct algorithms**, and an artificial time function can always be dropped again.

**Theorem 3 (uniform construction under P=NP).** Hypotheses, uniform in (n, t):
- (a) the care-set membership X_{n,t} ∈ PH;
- (b) the graph relation R_{n,t} ⊆ X × states (allowed successors) ∈ PH;
- (c) there is a circuit of size ≤ p(n) with (x, C(x)) ∈ R for all x ∈ X.

Then P = NP implies that such a circuit can be constructed in poly(n) time. Uniqueness of the transition is not needed.

Proof:
- Good(n, t, w) :⇔ ∃C ⊒ w, |C| ≤ p(n): ∀x [x ∈ X_{n,t} ⇒ (x, C(x)) ∈ R_{n,t}].
- This is ∃∀ over PH predicates, so it is in PH. P = NP gives PH = P.
- Fix C bit by bit (prefix search, ≤ |C| = O(p log p) queries). Each query is in P.
- Verification of the result is the same Π predicate, hence also in P.

The six levels from the order:

| Level | Content | Cost |
|---|---|---|
| 1. Existence of E | (c), nonuniform | — |
| 2. Description of E | span of the gates of C | — |
| 3. Construction of E | prefix search | P under P=NP |
| 4. Chain | the gate order of C | P under P=NP |
| 5. Execution | size(C) | — |
| 6. Verification | Π predicate | P under P=NP |

**Which hypotheses hold for arbitrary correct algorithms:**
- **(c)** holds for every uniform algorithm by K1. It is relevant only for nonuniform families, e.g. MMW under NP ⊆ P/poly.
- **(b)** holds for MMW transitions. Their states carry local semantics: the circuit for the prefix read so far, and Circuit-Min-Merge is a Σ-predicate on the state alone. So MMW satisfies (a)–(c) with X = all states.
- **(a) fails in general. Proposition 3a (PROVED):** there is a correct algorithm A' with poly overhead whose care sets are not in PH unless PH = PSPACE.
  - Construction: A' = A × side register. The first n stream bits w are copied into the side register. From then on it runs, one step per stream bit, a fixed poly-space TQBF machine M on w; the output ignores the side register.
  - The projection {c : ∃q (q, c) ∈ X_{n,t}} contains an accepting halting configuration on w iff w ∈ TQBF (hypotheses made explicit 2026-11-30 after the CherryMe iteration-18 objection: M is a TQBF machine in space p(n') and time exactly T(n') = 2^{p(n')} on every input of length n', which erases its work tape before halting so that the accepting halting configuration c_acc(w) is unique and computable from w in poly time; choose n with n' + T(n') ≤ 2ⁿ, e.g. n = p(n')+1; t := n' + T(n'). Then w ↦ (n, t, c_acc(w)) is a poly-time reduction from TQBF to the projection).
  - Projection over poly-length q preserves PH. So X ∈ PH ⇒ TQBF ∈ PH ⇒ PH = PSPACE.
  - Therefore Thm 3 cannot be applied to arbitrary correct algorithms without assuming efficient reachability. The required form is: **there exists** an encoding with PH-definable state semantics. MMW provides one under P=NP; unconditionally, existence is open.

## 5. Temporal transfer: what correctness forces and what it does not (PROVED / REFUTED)
**Theorem 4 (no-skip theorem — the global hardness forced by correctness).**
- Let A be any correct deterministic algorithm for search-MCSP[n²], with arbitrary space and time. Suppose Skip_A: D ↦ Out_A(tt(D)) is computable in poly(n) time for circuits D on n inputs with |D| ≤ n²/2. Then P = NP.
- Proof:
  - SAT for formulas φ on n variables of size ≤ n²/4 is NP-complete (pad with dummy variables until n ≥ 2√|ψ|). Each such φ is a circuit of size ≤ n²/2.
  - **Claim:** φ unsat ⇔ Out_A(tt(φ)) = Out_A(0^N) as strings.
    - (⇒) The inputs are equal, and A is deterministic.
    - (⇐) If φ is sat, both truth tables have circuits of size ≤ n², so both outputs are circuits for **different** functions, hence different strings.
  - Out_A(0^N) = Skip_A(constant-0 circuit). So two skip calls decide SAT in poly time.
- Converse: under P=NP there is a correct one-pass algorithm with poly space and poly update that is skippable.
  - It is MMW followed by a final step "lexicographically first circuit of size ≤ s equivalent to the final circuit". That is Σ₂ prefix search, in P.
  - Its output is lexmin(T), and lexmin(tt(D)) is computable from D by the same Σ₂ prefix search.
- **Corollary 4:** P ≠ NP ⇔ no correct search-MCSP[n²] algorithm (of any resources) is poly-skippable on succinct inputs. This is an exact characterization: the exponential horizon τ₁ of the input stream cannot be bypassed by a compact description of the prefix unless P = NP.

**Theorem 5 (composite hardness does not transfer to the steps — REFUTED).** Candidate transfer AL: "if the succinct composite of a one-pass function is NP-hard, every one-pass algorithm for it needs superpolynomial update time". Counterexamples:
- **OR:** 1-bit state, O(1) update; the succinct composite OR(tt(φ)) = SAT is NP-complete (deterministic, PROVED).
- **Popcount:** (n+1)-bit state, O(n) update; the composite #SAT is #P-complete (PROVED).
- **Iterated S₅ product:** O(1) state; the succinct composite is PSPACE-complete [cited: succinct versions of NC¹-complete problems; not re-proved].

So the hardness forced by Thm 4 lives entirely in the composite of N steps. It does not distribute to the steps.

Quantitatively, ¬B together with Thm 4 decides SAT on n variables in 2·N·poly(n) time (generate tt(φ) on the fly), which is exactly the brute-force time. A per-step lower bound from Thm 4 would need SAT for n-variable formulas of size ≤ n² to require 2ⁿ·n^{ω(1)}, which is false.

**Theorem 5b (generic temporal speedup — REFUTED).** Candidate transfer: "poly-update streaming ⇒ poly-skippable".
- It fails for OR unless P = NP, and for parity unless ⊕CircuitSAT ∈ P.
- Even under P = NP, generic skippability is not given, since ⊕P ⊆ P is not known to follow.
- So any skip transfer must use MCSP-specific structure: Thm 3 with PH-definable state semantics.

**Theorem 5c (sufficient route through a succinct problem — PROVED reduction, stronger target).**
- **Correction 2026-11-30 (manuscript v0.3 §7.5, boundary case):** with the promise |D| ≤ n² the search relation is trivial (copy D), so the version below is vacuous. Corrected version: input D with |D| ≤ n^3 (any fixed polynomial larger than n²).
- ¬B ⇒ SuccSearchMCSP[n²; n³] (input D, |D| ≤ n³ on n inputs; output a circuit of size ≤ n² for tt(D) or ⊥) ∈ DTIME(2ⁿ·poly(n)). Proof: generate the stream from D and run A; total N·poly(n).
- So "SuccSearchMCSP[n²; n³] ∉ DTIME(2ⁿ·poly(n))" ⇒ B.
- This target is **stronger than B and than P ≠ NP**: a Σ₂P problem with input length m = n² would need time 2^{√m}·m^{ω(1)}, which gives Σ₂P ⊄ P. It is recorded only as a sufficient route, like OBL-3C (T124). It is not a replacement for B.

## 6. Diagonalization transfer and its barrier (PROVED)
**Accounting lemma (C1/C3 of the transfer).**
- A reduction R that uses a hypothetical poly-update algorithm A on k streams of lengths N_i = 2^{n_i} pays ≥ Σ N_i to generate the inputs (one-pass, with no skip unless P = NP by Thm 4). It gains per stream a factor of at most 2^{Õ(n_i²)}/poly(n_i) = N_i^{Õ(log N_i)} over Theorem 1.
- A contradiction with H2 therefore needs a language L that is hard for DTIME(τ) and decided by R with search-MCSP answers within cost(R) + Σ N_i·poly(n_i).
- The answers lie in FP^{Σ₃P} on queries of length Õ(n_i²) (MMW). So the required hardness would be an EXP-type hardness for short Σ₃ queries. That is the shape of OBL-3C (T124), which is stronger than P ≠ NP.
- Requirements from the order, all checked:
  - Reduction cost and input generation ≥ N (one pass, no skip).
  - Number of transitions: N per stream.
  - Description length: a succinct D does not help (Thm 4).
  - Check cost: N·poly.
  - Reconstruction of the result: output ψ, poly.
  - Alternative encodings and algorithms: K3 and Thm 2 show only inf_A matters.

**Theorem 6 (relativization barrier for the four-clock transfer).** Let O = TQBF (PSPACE-complete).
- (i) Relative to O, B fails. Σ₃SAT ≤_p TQBF, so the MMW algorithm (Thm 1.2, oracle-independent) runs with poly(n) update time and space and O-queries of length Õ(n²). If search-MCSP is also relativized to MCSP^O (circuits with O-gates): Σ₃SAT^O ∈ PSPACE = P^O, same result.
- (ii) Time hierarchy H2, K1–K3, H1/H3, Thm 2, Thm 3 and Thm 4 all hold relative to every oracle; the proofs only use simulation, counting and prefix search.
- Hence **no proof of B can consist only of the four clocks, the time hierarchy, simulation and padding**: it would relativize, and B is false relative to TQBF.
- This matches MMW's own remark that their constructions are "unconditional constructions with short Σ₃SAT calls", and T124 §2 (OBL-3C fails relative to TQBF).

## 7. Uniformity literature: what transfers and what does not
- **Williams TR12-059:** "P ⊄ P-uniform SIZE(n^k)" for every k, but with a language L_k that **depends on k**.
  - For B the problem is fixed (search-MCSP[n²]). B = ∀k: search-MCSP[n²] ∉ Streaming[n^k, n^k] is a statement "fixed problem vs all polynomials", the same type as P ≠ NP.
  - Fixed-polynomial diagonalization with a k-dependent problem does not transfer.
- **Murray–Williams CCC17:** a uniform lower bound for **one** natural problem (General Circuit n^ε-Composition) against LOGSPACE-uniform n^{1+o(1)} size, **non-relativizing** (stated by the authors).
  - This is the only kind of statement that gets past Thm 6.
  - It is fixed-polynomial (n^{1+o(1)}) and the uniformity is weak (LOGSPACE preprocessing).
  - Transfer to B would need a composition problem whose easiness follows from poly-update streaming for search-MCSP, with a lower bound against P-uniform poly size. That is not available. The CCC17 bound goes up to n^{1+o(1)}, not all poly.
- **Williams uniformization lemma (NC¹ → ACC⁰/TC⁰):** turns nonuniform simulations into uniform ones with small advice. It is the counterpart of Thm 3 for circuit classes.
  - For stress test 2 (NP ⊆ P/poly) it gives only: the MMW transitions exist nonuniformly, and their construction is the C4 question.
  - Under NP ⊆ P/poly, constructing SAT circuits succeeds in ZPP^NP [cited: Bshouty et al./Köbler–Watanabe; not re-read]. So C4 separates the two stress tests exactly by the gap P vs ZPP^NP for circuit learning.

## 8. Result for T127.B(b)/(40a) and Theorem 1.3
- **Proved:**
  - C4 collapses into C3 (K).
  - C2 does not reach C3 (Thm 2).
  - The hardness forced by correctness is global (Thm 4: exactly ⇔ P ≠ NP) and provably not distributable over steps (Thm 5, counterexamples OR/popcount/S₅).
  - Generic temporal speedup is refuted (5b).
  - Every pure four-clock/hierarchy proof relativizes and fails against TQBF (Thm 6).
- **Link to MMW Thm 1.3:**
  - B ⇒ P ≠ NP (MMW).
  - P ≠ NP ⇔ NonSkip(all correct algorithms) (Cor 4).
  - So B ⇒ NonSkip. The converse NonSkip ⇒ B is exactly the converse of Thm 1.3 for A = ∅, and is open.
- **The concrete missing transfer statement (OBL-153):** a property Π of search-MCSP[n²] such that
  - (i) every correct one-pass algorithm with poly(n) space and poly(n) update time has **a uniformly computable encoding with PH-definable state semantics** (hypothesis (a) of Thm 3 for some encoding, not for the given one). Then under P = NP, skip follows; unconditionally, (i) alone gives nothing.
  - (ii) Π is not shared by monoid-composable functions (OR/popcount/S₅; Thm 5).
  - (iii) Π fails relative to TQBF (Thm 6). So Π must be non-relativizing, in the style of Murray–Williams CCC17.
- **Check of (i) by counterexample:** Prop 3a shows that a **given** correct algorithm can have care sets outside PH. (i) therefore asks for re-encodability. For uniform poly-update algorithms that is equivalent to asking whether the reachable state set of A can be described in PH after an FP re-encoding. Prop 3a's side register can be removed by re-encoding (the output ignores it), so it does not refute (i). (i) remains OPEN; no counterexample is known.
- **Status:** B, T127.B(b) and (40a) stay **OPEN**. The obligation is not merely renamed:
  - Three concrete transfer candidates are refuted (AL, generic speedup, hierarchy transfer without non-relativizing ingredients).
  - One exact equivalence is proved (Cor 4).
  - One sufficient but stronger route is recorded (5c).
  - What remains is (i)+(ii)+(iii).

## 9. Conservation law extended by C4 (answer to §9 of the order)
For uniform algorithms, combining K1, T152 and Thm 1:
- Σ_t M_t = dim V_N − dim V₀ − N + Σ(L_t + J_t) ≤ Σ_t O((T_t + S)²).
- N ≤ C3_total ≤ N·2^{Õ(n²)} (unconditional).
- C4 = C3^{Θ(1)} (K2/K3).

Nontrivial couplings:
- **Lower bound transfer:** none for the steps; Thm 5 shows it is impossible via the composite.
- **Upper bound:** Thm 1.
- **Exact global statement:** Cor 4.

The bookkeeping identities R + Φ = R_max and (T−H)C = G are not documented in PNP-001. Under any reading as bookkeeping identities, they hold by definition of their terms and carry no lower bound (order §9). They were therefore not used.

No claim about P vs NP.

## 10. Owner 2026-11-30: closure synthesis — the four clocks with UGR, UAF, USCCL and TACCL, and the transfer to the time hierarchy
Adopted results with their validity conditions. These are not re-examined; the sources are given for each.
- **USCCL** (T86 §2, T95 E9, statements 17585/17920/17924):
  - Validity: a representation-width invariant min_B μ(H_B) = μ(G K_2). It is invariant only under block-local recodings (17924 (4)).
  - Lower bound content: none. The only quantity is an output-counting bound (USCCL-GATE s_min = n+3m).
  - The only law that holds across arbitrary encodings is the counting law L4 (register bits ≥ log₂ Z_i), which is a space law.
  - Proof relativizes (17920 (3)).
- **UGR / Universal Blow-Up Graph** (T136 §27 layer rule):
  - Statements about A_D alone; a merged view must name its layer.
  - Time-free: T93 §12 TEST 2 shows that time-free measures see K(X) = O(log m) as trivial.
- **UAF / TACCL** (T152):
  - Function-level F₂ measures on care sets: M = D + J, temporal balance, caps D_t, cod ≤ S+1.
  - Encoding shift only under uniformly computable re-encodings (L7 plus order §12).
- **Four clocks:** K1–K3, H1–H3, Thm 1–5 (§2–§5).

**Theorem 7 (two-sided structure of every proof of B; PROVED).** Any proof of B via a measure μ on transition families must establish:
- **(α) Upper side:** μ(Δ) ≤ poly for every Δ ∈ FP.
- **(β) Lower side:** μ(Δ) is superpolynomial for every correct transition family.

(β) also applies to the correct family MMW^{TQBF}, which lies in FP^{TQBF} (Thm 6(i)). Hence μ separates FP from FP^{TQBF} on that family, and **(α) must fail relative to TQBF**: (α) is non-relativizing.

**Corollary 7 (classification of the PNP-001 tools).** None of the adopted tools can supply (α):
- **USCCL:** no lower bound; relativizes; representation class only.
- **UGR/Blow-Up:** time-free (T93 TEST 2); statements per layer.
- **UAF/TACCL:** function-level. A measure on functions does not see how they are computed: μ(Δ) is the same for Δ ∈ FP^{TQBF} and for an FP function with the same table. An FP-upper bound for a function-level μ that is to fail for FP^{TQBF} must be at least as strong as superpolynomial circuit size for some FP^{TQBF} function. With the (β) side this is the stronger target NP ⊄ P/poly (T152 §5).
- **Four clocks / time hierarchy:** relativize (Thm 6(ii)).

This is not a matter of missing effort. It is proved: (α) cannot be built from these tools. The existing PNP-001 results therefore **cannot** close the transfer search-MCSP ↔ time hierarchy.

**Use of the time hierarchy that remains possible (checked).** The hierarchy can only enter as the final step, after a non-relativizing collapse. The pattern is Williams' algorithmic method: algorithm + non-relativizing structure ⇒ collapse ⇒ contradiction with a hierarchy.

For B the collapse would have to be: ¬B ⇒ C ⊆ DTIME(t) for a class C with C ⊄ DTIME(t) provable by the hierarchy. Candidates from ¬B (all PROVED or [cited]):
- **(a) Natural property.** ¬B gives a deterministic N·polylog N-time, polylog N-space test "T has a circuit of size ≤ n²". It is large: a random T fails it, by the counting of H3(a) (2^{ℓ(n²)} ≪ 2^N). It is useful against SIZE(n²).
  - Consequence [Razborov–Rudich, cited]: no PRF family in SIZE(n²) on n inputs is secure against uniform one-pass distinguishers with polylog N space and polylog N update.
  - That is a consequence of ¬B believed to be false, but no contradiction: such PRF security is not provable, since it implies P ≠ NP.
- **(b) Easiness amplification (MW CCC17).** It needs as premise that **time-bounded computations have small circuits** (nonuniform compression). ¬B is a search algorithm; it finds circuits only if they exist and creates no existence. So the MW premise does not follow from ¬B (no implication known; the MCSP search delivers no circuits for tableau functions with large circuit complexity).
- **(c) Composite route (Thm 4/5c).** It gives SAT and SuccSearchMCSP in N·poly(n) time, which is brute-force level, so no hierarchy collapse. This is the accounting lemma of §6.

**Result of the closure attempt.** No implication ¬B ⇒ (collapse that contradicts a hierarchy) exists among (a)–(c) or in the PNP-001 tools. Theorem 7 shows why: the collapse step must be non-relativizing.

The exact remaining mathematical transfer statement, stated in the form of the algorithmic method:
- **OBL-153′ (OPEN):** there are a class C and a time bound t with C ⊄ DTIME(t) by the hierarchy theorem, and a proof of "search-MCSP[n²] ∈ Streaming[poly, poly] ⇒ C ⊆ DTIME(t)" that does not relativize. Necessarily it fails relative to TQBF, where the premise holds.
- Necessary conditions (PROVED above):
  - it uses more than OR/popcount/S₅-type composite hardness (Thm 5);
  - it uses no generic skip (5b);
  - it uses no function-level measure (Cor 7);
  - it is not a nonuniform lower bound (T152 §5).
- The closest documented ingredient of the right type is the non-relativizing uniform lower bound of Murray–Williams CCC17 (fixed-polynomial, LOGSPACE uniformity).
- A transfer from fixed-polynomial to all polynomials for a fixed problem is again "fixed problem vs all polynomials" (§7), the same type as P ≠ NP.

**Status (final for T153):**
- PROVED: Thm 1–7, K1–K3, H1–H3, Cor 4, Cor 7, Prop 3a.
- REFUTED: AL, generic temporal speedup, hierarchy transfer from relativizing or function-level ingredients.
- OPEN: B, T127.B(b), (40a), OBL-153′.
- No proof of P ≠ NP and no claim of one.
