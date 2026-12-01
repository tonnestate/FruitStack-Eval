# PNP-001 — Corrected exclusion ledger (2026-12-01)

**Source.** Owner instruction "Mandatory Correction of Barrier Arguments and Excluded Proof Routes" (2026-12-01).
**Worked by** Claude (Opus 5.5).
**Status.** For owner review. The research stop holds and no new research was done. This is not a register entry. Statements are taken from T171, T183, T190, T221 and T251/T252 as written there.

Throughout, "a" is the exponent of a SAT algorithm assumed under P = NP (time m^a), and a' = a + 1.

## A. Rigorously established negative results (kept, with exact scope)

| # | Statement (source, status) | Assumptions | What it excludes | What it does NOT exclude |
|---|---|---|---|---|
| A1 | Time hierarchy: D_U ∉ DTIME(2^{(1−δ)n²}) for every δ > 0 (T171; standard, PROVED) | none | Deterministic algorithms deciding D_U in time 2^{(1−δ)n²} | Existence proofs and certificates of any kind. A1 is the **target** of the contradiction, not an exclusion of methods |
| A2 | BGS (standard): every proof of P ≠ NP is non-relativising. Hence the **complete** argument must contain at least one step that fails relative to some oracle. T183.6(a) and Cor 190.3: (B) is false relative to TQBF (PROVED) | none | Arguments in which **every** step relativises | Any argument that contains one non-relativising step. No proof exists that the Ω framework as a whole relativises (see C2) |
| A3 | Thm 190.2 (PROVED): a **black-box** use of the P = NP algorithm decides D_U in 2^{o(n²)} ⟺ (B): D_U ∈ Σ_kTIME(2^{o(n²)}) unconditionally | the P = NP algorithm is used only through input/output | Black-box conditional routes that do not prove (B) | **Non-black-box** routes that use the code, length or circuit structure of the P = NP algorithm (190.2 explicitly) |
| A4 | Lemma 183.32 (PROVED for its class): configuration-listing certificates (Kannan / Nepomnjaščiĭ / Savitch / Williams-type) need depth k ≥ (h − O(1))/C, which violates a'^k = o(h) | messages ≤ 2^{Cn}; the certificate lists boundary configurations explicitly | That class only | Certificates that do not list configurations, and implicit or algebraic witnesses. Extension to messages 2^{εn²}: see B3 |
| A5 | T221 (PROVED): width-based methods on Ω (exact contraction, junction tree, factorised join, fixed-order) cost 2^{Ω(tw(G))} for every basis | width-based evaluation | Width-parameterised evaluation | Non-width mechanisms (T47 control: BFS 2-colours expanders; algebraic cancellation T199/T212) |
| A6 | T183.4 (PROVED): Syz transformations leave the residual (1 − D)·δ_{c*} invariant | the certificate space λ* + Syz | The idea that re-choosing θ, μ alone changes *what* must be verified | Verifiers that check λ through a propagating or invariant class (183.5 (ii)) |
| A7 | T183 line 281 bound and Remark 183.14 (PROVED): black-box bit-query access to the parity stream | queries to the stream only | Black-box stream certificates | Certificates using the concrete generator's gate structure |
| A8 | T251/T252 (PROVED, computed): degree-1 NulLA, 4-consistency and diamond quotient fail on named finite instances | those instances | The named finite procedures as decision procedures | Nothing about general certificate existence (representation-specific) |

## B. Exclusions that hold only under additional assumptions

| # | Statement | Extra assumption | Status |
|---|---|---|---|
| B1 | T171 Thm 171.1: the trace route ⇒ E ⊆ SIZE(2^{O(√N)}) a.e. | that route is believed false only under hardness conjectures (Impagliazzo–Wigderson type) | an implication (PROVED); the exclusion is CONDITIONAL on a hardness conjecture |
| B2 | T183.6(b): algebrization | its premise (the implication holds relative to every AW oracle pair) is **NOT CHECKED**; algebrization is not known to compose | **HEURISTIC ONLY.** Not an exclusion |
| B3 | Extension of A4 to messages 2^{εn²} (Claude, corrected in §F): with k levels, each level lowers the exponent by at most εn², so k ≥ (1−ε)/ε, i.e. ε ≥ 1/(k+1). Then ε·a'^k ≥ a'^k/(k+1) ≥ 1 **only if a' ≥ 2**. Cook–Levin gives a' = a + δ for every δ > 0, not a + 1 | configuration-listing class, **and** a ≥ 2 (or a proof that must work for every a) | CORRECTED. Configuration listing is excluded only for proofs uniform in a; for a near-linear SAT algorithm (a' < 2) it is not excluded by this count. Also needs configuration size ≤ 2^{εn²}, which D_U's space does not guarantee |
| B4 | Claude's statement of today: OBL-Ω ⇒ time t in space 2^{O(√log t)} | applies only to the **unconditional** route with |u| ≤ 2^{Cn}. With 2^{εn²} the consequence is only space t^{ε}. A conditional route P = NP ⇒ X has no unconditional consequences except P ≠ NP | DOWNGRADED. Valid only as a measure of strength of the unconditional route. Excludes nothing |

## C. Unjustified generalisations (WITHDRAWN)

| # | Withdrawn statement (Claude, 2026-12-01 chat) | Why it overreached |
|---|---|---|
| C1 | "OBL-Ω must be proved unconditionally" | Correct only for **black-box** use of P = NP (A3). Prop 183.18 is an equivalence, not a prohibition: (P = NP ⇒ H) ⟺ P ≠ NP holds for every proof by contradiction. Non-black-box conditional routes are open |
| C2 | "Composition of the combinatorial Ω operators relativises, so it cannot close OBL-Ω" | Never proved. Cost bounds may use bounded fan-in or degree of the concrete gates, and identities may use concrete gate tables. Whether a given complete argument relativises must be proved, not assumed |
| C3 | "Arithmetisation (T119, T174, NulLA) is excluded by T183.6(b)" | Arithmetisation ≠ algebrization, and B2 is heuristic. Whether the Ω identities hold relative to (A, Ã) is unclassified |
| C4 | "The bound 2^{Cn} is needed" (implicit in C2/C4 of mission 26 and the gap table) | 2^{o(n²)} suffices (Thm 190.2). Under non-black-box P = NP with a known exponent a, Thm 183.29 even gives: D_U ∈ Σ_kTIME(2^{εn²}) with ε·a'^k < 1 suffices, i.e. a **constant-factor** exponent reduction |
| C5 | "The elimination order cannot achieve it; only witness length counts" | A1 bounds deterministic **evaluation** only. Existence proofs of certificates, in any order and with any algebra, are not restricted by A1 |

## D. Restored routes and the exact implication each still needs

| Route | Exact open implication | Barrier that applies (from A) |
|---|---|---|
| R1 Non-black-box conditional route | Under P = NP with a SAT algorithm S of exponent a, use S's code or structure (not only its input/output) to show D_U ∈ Σ_kTIME(2^{εn²}) with ε·(a+1)^k < 1, with sound and complete certificates | A2 (some step must be non-relativising); A3 does not apply |
| R2 Weakened unconditional route (B) | D_U ∈ Σ_kTIME(2^{o(n²)}) for a fixed k | A2; A4 for configuration-listing witnesses; B1 for trace witnesses |
| R3 Acceptance / existence certificates (not traces) | Thm 171.2 acceptance route at 2^{o(n²)} or 2^{εn²} (R1/R2 bounds), avoiding determination of c* (T183 line 167) | A2, A6 |
| R4 Non-relativising content of Ω | Identify one step of the Ω argument that provably fails relative to TQBF, e.g. one using concrete bounded-fan-in gate identities (T119, T174, Lemma 181.1). Prove that it holds for D_U | none yet. This is a classification task |
| R5 Algebraic routes | Decide whether the concrete Ω identities hold relative to AW pairs (A, Ã), i.e. algebrize, or not | B2 heuristic only |
| R6 Non-width self-completion on Ω | A non-width mechanism (algebraic cancellation T199/T212) with certificate cost meeting R1 or R2 | A5 applies only to width-based mechanisms |
| R7 Implicit (non-listing) witnesses | A per-level exponent reduction by a factor > a' (R1), or by an ω(1) total factor at fixed k (R2), without listing configurations | A4 applies only to listing witnesses |

None of R1–R7 is claimed to succeed, and none is shown impossible.

## E. Effect on running work

Mission 26 (`/root/contracts/longrun-2026-11-15/req-pnp-iter26.json`) was submitted before this correction. Its claims C3 and C4 are superseded by C1/C4 and B4 of this ledger. C1, C2, C5 and C6 remain valid review targets. Its result will be read against this ledger.

## F. Work after the owner's go (2026-12-01, same day)

**F1. Verification of the constant-factor target (C4) — PROVED.**
- Assume P = NP with SAT ∈ DTIME(m^a).
- Cook–Levin gives NTIME(t) ⊆ DTIME(t^{a'}) with a' = a + δ, for any δ > 0.
- By Thm 183.29, a Σ_k predicate whose matrix runs in time t is decided deterministically in time 2^{a'^k (log t + O(1))}.
- Let t = 2^{εn²} be the **total** matrix time, verification included.
- D_U ∉ DTIME(T') for every T' ≤ n·2^{n²}, almost everywhere on the inputs ⟨i, y⟩ of a fixed i. Reason: if M_i decided D_U within n·2^{n²}, then on ⟨i, y⟩ it accepts ⟺ D_U = 0 ⟺ M_i accepts. This is T171's diagonal; it needs no slack beyond the clock.
- So D_U ∈ Σ_kTIME(2^{εn²}) with ε·a'^k < 1 (sound and complete, uniform) contradicts P = NP. The target is a constant-factor exponent reduction, not 2^{o(n²)}.

**F2. Relativisation and algebrization status of Ω's arity property — R4/R5 (PROVED as stated; scope below).**

*Lemma F2.*
- (i) For the unrelativised D_U, with U fixed, every local relation of Ω (the transition table of U, Exact-One, the gate residuals of T119/T174) has arity ≤ c_U and degree ≤ c_U. Here c_U is a constant independent of n.
- (ii) For D_U^A with any oracle A, the query step relates a query string of length up to T to one answer bit. Its local relation has arity unbounded in n.
- (iii) For an AW pair (A, Ã), the query relation is replaced by Ã. That is a polynomial of degree ≥ its number of variables in the multilinear case, hence also unbounded.

*Proof.*
- (i): U is a fixed machine, and T119/T174 act gate by gate on fan-in ≤ 2.
- (ii), (iii): by the definition of oracle and algebraic-oracle computation, the query is one step.

*Consequence (PROVED).*
- Any argument step whose correctness or cost bound uses a uniform constant bound on arity or degree of **all** local relations does not go through relative to A.
- If the bound is used super-polynomially (for example 2^{arity} or c^{degree}), it does not go through relative to (A, Ã) either.
- Such steps are therefore candidates for the non-relativising step that A2 demands, and for a non-algebrizing step (B2).
- This refutes the withdrawn claim C2 constructively: Ω has at least one concrete property, constant arity, that fails relative to every oracle.

*Scope.*
- This is a necessary-condition result only. Escaping A2/B2 is required for a proof, not sufficient.
- It does not show that some current Ω cost bound actually uses constant arity in an essential way. Checking T119, T174, T221 and T251 for that is the next item, F3.

**F3. Next (in progress):** for each Ω cost bound, determine whether it depends on constant arity or degree (non-relativising candidate) or holds for arbitrary local relations (relativising). Then combine the constant-arity candidates with R1: under P = NP, use S's code to bound the alternation exponent.

**F3. First classification of Ω cost bounds by arity dependence (Claude, from the T-files as written; to be checked).**

| Ω statement | Uses constant arity or degree? | Relativised analogue (oracle step = one gate) |
|---|---|---|
| T174 triangular contraction, forward evaluation, cost ~G | no | holds: an oracle gate is evaluated or checked in one query → **relativises** |
| T174 Prop 174.2 local certification outside S | no | holds: check c_g = A(q) in one query → **relativises** |
| T174 symbolic substitution c_g ↦ a_g·b_g (polynomial expansion, degree bookkeeping) | **yes** (degree 2 per gate) | an oracle gate gives degree up to the query length, with up to 2^{|q|} monomials → **fails relative to A**; relative to Ã the degree is poly but unbounded |
| T119 rank-2 / affine elimination with constant degree in x (H119.3) | **yes** | collapsing into one high-degree gate destroys the structure (T119 line 52) → candidate non-relativising |
| T221 width bound 2^{Ω(tw)} | no (a hypergraph statement) | holds with hyperedges → **relativises** |
| T251 Nullstellensatz degree, T252 diamond quotient | **yes** (3COL arity 2/3) | an oracle relation of large arity changes degree and cliques → candidate non-relativising |

*Reading.* The evaluation and certification statements of Ω relativise. The non-relativising candidates are exactly the statements about **algebraic degree and symbolic structure** of constant-arity relations (T119, symbolic T174, T251/T252). R4/R5 therefore narrow to: a certificate for D_U whose size bound comes from **low symbolic degree** of U's constant-arity relations, not from evaluation. OPEN.

**F4. Rule-4 audit of F1 (Claude, 2026-12-01, after the research stop was lifted) — F1 CONFIRMED.**

Every cost term of ε·a'^k < 1, re-derived:

| Cost term | Where it enters | Effect |
|---|---|---|
| Cook–Levin reduction size | T183.29 uses NTIME(t) ⊆ DTIME(c(t log t)^a). This needs a quasi-linear reduction for multitape TMs (Schnorr / Pippenger–Fischer; FROM MEMORY, NOT REVIEWED). | a' = a+δ. **Robust:** with any reduction of size t^r, F1 holds verbatim with a' = r·a+δ. |
| Reduction running time | O(t·polylog t) ≤ t^{a'} | absorbed |
| Witness lengths | each block ≤ t; level-j input length ≤ (k+1)t ≤ formula size | absorbed in t^{a'} per level |
| Constants | log T_k ≤ a'^k (log t + log c) (T183.29) | factor c^{a'^k} = O(1) for fixed k |
| Verification | t = **total** matrix time incl. verification | counted |
| Diagonal | T171 l.33: D_U's clock counts M_i's **own** steps | Collapsed machine M_j with time C·2^{εa'^k n²} ≤ n·2^{n²} (large n) is diagonalised on ⟨j,y⟩, |j| ≤ log|y|. No universal-simulation overhead enters. |
| Uniformity | M_j is one fixed machine for fixed k | ✓ |

Strict inequality ε·a'^k < 1 suffices; δ can always be shrunk. **Status: F1 PROVED, independently re-derived.**

**Lemma F4.2 (necessary condition for the F1 target; PROVED, unconditional).**
- *Scope:* every argument that closes P ≠ NP through F1, i.e. derives D_U ∈ Σ_kTIME(2^{εn²}) with ε·a'^k < 1 and then uses the black-box collapse T183.29. It does **not** cover routes that bypass F1, such as R1 non-black-box use of the SAT algorithm.
- *Statement:* Σ_kTIME(s) ⊆ DSPACE(O(k·s)), by depth-first evaluation with witness reuse. So the F1 target implies D_U ∈ DSPACE(2^{εn²+O(1)}) with ε < 1/a'^k ≤ 1/a'.
- *Comparison:* unconditionally, D_U ∈ DTIME(2^{n²+O(log n)}) ⊆ DSPACE(2^{n²/2+O(log n)}). This is Williams, STOC 2025, arXiv 2502.17779: TIME[t] ⊆ SPACE[O(√(t log t))] for multitape TMs. Claude checked the abstract; the proof is NOT REVIEWED.
- *Reading:*
  - For k = 1 and a < 2 (a'^k < 2), the space condition is already satisfied unconditionally.
  - For a'^k ≥ 2 it demands a space bound for D_U below Williams.
  - This is a **barrier statement with this scope, not an impossibility** (rule 3). Necessary, not sufficient.
- *Consequence for the search:* the cheapest F1 target is k = 1, i.e. D_U ∈ NTIME(2^{εn²}) with ε < 1/a'. Larger k buys expressiveness at the price a'^k. Combinations must weigh both; no k is excluded (rule 5).

**F5. Combination: Williams' SPACE[s] ⊄ TIME[s^{2−ε}] × P = NP (Claude, 2026-12-01) — no contradiction from this combination. Scope below.**
- *Scope:* this pair of facts with black-box use of P = NP (T183.29) only, nothing else added.
- *Derivation:* a contradiction would need P = NP ⇒ SPACE[s] ⊆ TIME[s^{2−ε}].
  - Black-box P = NP reaches only Σ_k for fixed or slowly growing k (T183.29).
  - Space-s computations need alternation depth Θ(s/log b) in the configuration-guessing class (T183.32 pattern), so a'^k is unbounded.
  - Hence this pair alone yields nothing.
- *Not excluded (rules 3 and 5):* Williams' result combined with additional Ω structure (F2, constant arity) or with R1. Those are open.

**G. Owner precision 2026-12-01: scope of T171 Thm 171.2 and T183's corrections (checked against the original files).**
- **T171 l.59–62:**
  - (⇒) OBL-Ω ⇒ DTIME(2^{n²/2}) ⊆ Σ_3TIME(2^{O(n)}) holds for every sound format.
  - (⇐) is proved only for formats that may encode an arbitrary 2^{O(n)} verifier. For certificates using **only D_U's own Ω graph**, (⇐) is NOT proved.
  - Correction: the assignment §3 called the two "equivalent". This is corrected in `/root/contracts/PNP001-final-proof-assignment-2026-12-01.md`.
- **Consequences, with scope:**
  - (a) Necessary conditions derived from the inclusion transfer to own-graph OBL-Ω via (⇒), and only as necessary conditions: Lemma 183.31 space, F4.2.
  - (b) A failure of own-graph certificates (for example the classes of Lemmas 183.32 and 183.34) does **not** refute membership of D_U in Σ_kTIME(·) via general verifiers. The converse failure gives no exclusion either.
  - (c) F1 and F4 concern membership of D_U, which is format-free. They are unaffected.
- **T183 corrections, as written there, binding for syntheses:**
  - Cor 183.4 is withdrawn, weakened per l.106ff.
  - 183.5 is a reformulation only.
  - 183.6(b) is a heuristic, conditional barrier (l.100).
  - §16: "equivalently ⊕CircuitSAT…" is replaced by "implies" (l.304, 310).
  - The brute force on v is within budget only for |v| = o(n²) (l.478).
  - |z| ≤ 2^{O(n)} is NOT proved for the concrete D_U of T171 (l.62).
  - None of these may be cited in its pre-correction form.
- **Mission texts:**
  - 26: claim C2 is a membership statement; unaffected. C3/C4 were already superseded.
  - 27: does not use the equivalence.

**H. F4.2 under conditional derivation (Claude, 2026-12-01; first version WITHDRAWN after owner objection).**
- *Withdrawn:* "if the membership is derived from P = NP, F4.2 imposes nothing". That argument presupposed that P = NP is contradictory, i.e. the result being proved. It is circular.
- *Correct (PROVED):* the chain P = NP ⇒ D_U ∈ Σ_kTIME(2^{εn²}) ⇒ D_U ∈ DSPACE(2^{εn²+O(1)}) holds with the premises of the derivation.
  - Every proof through the black-box collapse must therefore establish, along the way, **P = NP ⇒ D_U ∈ DSPACE(2^{εn²})** with ε < 1/(a+δ)^k.
  - For (a+δ)^k > 2 this is a conditional space speedup beyond Williams' √(t log t). None is known under P = NP.
  - It is a non-vacuous intermediate statement and a test for every proposed construction. It is not a prohibition (rule 3). Unconditional derivations give the unconditional version.

**Related fact (PROVED; Meyer's tableau argument, from memory, verification requested in the deep research):**
- If, for every input, D_U's computation tableau (address (t,p) ↦ cell content) has a circuit of size s, then D_U ∈ Σ_2TIME(poly(s, n)): guess the circuit, then check all local windows, the input row and the accept bit with ∀.
- Under P = NP with exponent a, this gives D_U ∈ DTIME(poly(s)^{a'^2}). By the hierarchy, s ≥ 2^{n²/(c·a'^2)} for infinitely many n.
- So in a P = NP world a small tableau circuit for D_U provably does not exist. Deriving one from P = NP is exactly the contradiction sought, not an easier sub-step.
