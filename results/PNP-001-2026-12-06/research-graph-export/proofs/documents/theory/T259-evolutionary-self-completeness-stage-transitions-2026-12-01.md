# T259 — Evolutionary self-completeness: stage transitions decided (owner P0 supplementary directive, 2026-12-01)

Labels as in T183. FROM MEMORY marks established results recalled, not re-read here.

## 1. Model

- An evolving system produces decision procedures D_0, D_1, … with G_{t+1} = G_t ∪ E(G_t, S ∪ G_t).
- **Uniform target:** one fixed finite D with D(F) = SAT(F) for all F and T_D(F) ≤ C|F|^k.
- **Not uniform:**
  - eventual convergence per instance (for each F there is a t with D_t(F) correct);
  - families D_n that depend on |F|;
  - lookup tables that grow with n;
  - preprocessing that depends on F and is not counted.
- Cost split for an instance F: T(F) = T_disc + T_adapt(F) + T_dec(F).
  - T_disc is the evolutionary discovery cost. It is spent once and does not depend on F.

## 2. Stage transitions

| Transition | Status | Proof / reason |
|---|---|---|
| 1 → 2 elementary → recursive algebraic expressiveness | PROVED (trivial) | Composition of operators is an operator. |
| 2 → 3 NP-complete representational capability | PROVED | A graph language that can express positive 1-in-3 clauses can express an NP-complete problem (Schaefer 1978, FROM MEMORY; positive 1-in-3 is NP-complete). The graph reaches this as soon as it contains one exact-one hyperedge type. |
| 3 → 4 preserved expressive completeness | PROVED | G_{t+1} ⊇ G_t. Every encoding available at t is available at t+1, so expressiveness is monotone under additive growth. |
| 4 → 5 self-completeness (the graph represents its own architecture) | PROVED, existence only | Any Turing-complete representation contains a description of itself and of its own update rule (Kleene's recursion theorem, FROM MEMORY). This is about representability, not efficiency. |
| 5 → 6 efficient system adaptation | NOT DECIDED | Equivalent to the existence of a polynomial-time adaptation map. See §4. |
| 6 → 7 uniform polynomial decision | ⇔ P = NP | See Theorem 259.2. Neither direction is established. |

## 3. "Evolution × Adaptation = Time": derived meaning and its limits

**Theorem 259.1 (product form is the Levin bound; PROVED from Levin, FROM MEMORY).**
- Universal search U runs all programs p in parallel, giving p a time share 2^{−|p|}, and checks every produced witness.
- It satisfies t_U(F) ≤ 2^{|A|} · (t_A(F) + v(|F|)) for every witness-producing algorithm A (graph node E-LEVIN, row 42 of the n79 audit).
- Read this way:
  - "evolution" is the description-length weight 2^{|A|}, the price of discovering A by search;
  - "adaptation × decision" is t_A(F) + v.
- Their product is the time. The constant 2^{|A|} does not depend on F.

**Refutation of the product law as a general law (PROVED).**
- If A is discovered once offline and then run, then T(F) = T_disc + t_A(F). This is additive, and for |F| → ∞ it is dominated by t_A(F).
- So discovery cost never multiplies the per-instance cost of an already discovered algorithm. The product form holds only for online search without prior discovery (Theorem 259.1).

**Consequence for "maturity reduces later cost" (CORRECTED 2026-12-01 per owner P0).**
- What is proved: the **search overhead** of Levin search is the factor 2^{|A|}. Accumulated laws shrink it, because |A| is measured relative to the library. This is a statement about the overhead only.
- What is NOT proved, and was wrongly suggested by an earlier wording: that evolution can improve only constants.
  - An evolving library that composes operators can contain algorithms that no earlier library member contained.
  - The per-instance exponent is set by the best algorithm currently in the library, and that algorithm can change through discovery.
- Scope of the cited results:
  - Kleene (stage 4→5) gives representability only; it imposes no limit on efficiency.
  - Krajíček–Pudlák non-automatability is conditional (cryptographic assumption) and specific to Extended Frege. It does not transfer to the evolutionary architecture without a simulation proof.
  - Levin's overhead concerns search, not what the discovered algorithm can do.
- No limitation theorem for the evolutionary architecture as a whole is known. Asymptotic effects of evolution are investigated directly in T260.

## 4. The decisive statement

**Theorem 259.2 (evolution cannot create what does not exist; PROVED).**
- A uniform evolutionary process reaches stage 7 for positive Exact-One-SAT if and only if P = NP.
- (⇐, existence) If P = NP, a fixed polynomial decider A exists, and an exhaustive enumeration contains it. Finding it is a separate matter:
  - On satisfiable instances, Levin search is explicit. It runs in time 2^{|A|}·(t_A + v), which is polynomial under P = NP, because every witness is checked.
  - On unsatisfiable instances the same search never halts. A "UNSAT" answer cannot be checked against a fixed verifier unless NP = coNP is witnessed by a known proof system.
  - So under P = NP the process provably contains a uniform polynomial decider, but finite fitness tests cannot recognise which candidate it is. No explicit selection rule is known (Levin-type optimality is known only for search; FROM MEMORY).
  - CORRECTED 2026-12-01: an earlier draft of this line claimed explicit decision on UNSAT as well. That is not proved.
- (⇒) A finite D with T_D ≤ C|F|^k deciding an NP-complete problem is exactly a proof that it lies in P.
- So evolution, adaptation and self-application can find such an algorithm only if it exists. They cannot make it exist.
- The question whether stage 7 is reachable is P vs NP itself. Neither direction is established.

**Corollary 259.3 (what an evolutionary run can and cannot certify).**
- Finite runs give empirical speed on finitely many sizes.
- A polynomial bound needs a proof over all F. The evolution must output A together with a proof of correctness and of T_A ≤ C|F|^k; the run itself is not that proof.
- Self-application does not supply this proof. Any system strong enough to represent itself is subject to incompleteness for statements about itself (Gödel, FROM MEMORY).

## 5. The lightning principle, made precise

- New nodes and edges that make whole pathways unnecessary are derived lemmas, or definitions with their consequences.
- In proof complexity this is the extension rule: new variables defined from old ones. Resolution with extension is Extended Frege (EF), FROM MEMORY.
- "A shortcut for every UNSAT instance" is EF being polynomially bounded. That implies NP = coNP (Cook–Reckhow, FROM MEMORY) and is OPEN.
- "Finding the shortcut efficiently" is automatability of EF. Under standard cryptographic assumptions EF is not automatable (Krajíček–Pudlák, FROM MEMORY).
- For SAT the "lightning rod" is the witness, which is checkable at once. For UNSAT it is a short refutation, and its existence is exactly the open NP vs coNP question.

## 6. Status

- Stages 1–5: PROVED, as representability statements.
- Stage 6: NOT DECIDED.
- Stage 7: ⇔ P = NP (Theorem 259.2).
- The multiplicative time law is derived as the Levin bound (online search) and refuted for offline discovery.
- **P = NP is NOT established. P ≠ NP is NOT established.**
- Computational part (evolution over the verified operator library): see `checks/evolve_pipelines.py`. Results are appended when the run finishes.

## 7. The self-connecting additive graph (owner challenge, 2026-12-01)

Owner statement: "a graph that is evolutionarily additively NP-complete and connects itself". Made precise:
- Nodes are the columns a_i ∈ F₃^m of a positive Exact-One instance.
- Self-connection rule: G_{t+1} = G_t ∪ (G_t + G_t), i.e. every pair of present nodes creates its sum as a new node.

**Theorem 259.4 (the self-connecting closure is the span; PROVED).**
- (a) The closure C = ∪_t G_t equals span_{F₃}(A), and it is reached after ⌈log₂(2n)⌉ rounds.
- (b) b ∈ C ⇔ Ax = b is solvable over F₃. This is decidable by Gaussian elimination in polynomial time.
- (c) SAT ⇒ b ∈ C. The converse is false.
- Proof:
  - (a) G_t contains every sum of at most 2^t generators, by induction. Every element of the span is Σ c_i a_i with c_i ∈ {0,1,2}, so at most 2n summands. A sum-closed subset of a finite group generated by A is the subgroup generated by A, and over F₃ that is the span.
  - (b) This is the definition of the span.
  - (c) A witness x ∈ {0,1}^n gives b = Ax ∈ C. For the counterexamples, see the check below.
- Check (VERIFIED, `checks/self_connect.py`): b ∈ C on G10, F16 and all **28,400 / 28,400** blind cores (n = 9). All of these instances are UNSAT.

**Theorem 259.5 (where NP-hardness sits; PROVED from 259.4 and 258.5/258.6).**
- Self-connection is fast exactly because it forgets the constraint "each original node used at most once, coefficient in {0,1}". Forgetting that constraint makes the closure the F₃-linear relaxation.
- Keeping the constraint means tagging every node with its 0/1 support and allowing only sums of nodes with disjoint support. The tagged closure is then exactly R_n.
- R_n needs ≥ 2^{r − dim H} classes for every coset-based representation, in any order and from any entry point (258.5/258.6).
- So the self-connecting graph is polynomial and inexact, or exact and exponential for this method class. The entire difficulty is the disjointness ("at most once") constraint.

**What is missing, stated as a single question.**
- Is there a polynomial-size invariant strictly between span(A) (too coarse) and R_n (too large) that decides b ∈ R_n?
- Examples of such invariants: degree-d algebraic certificates, decision diagrams, cutting planes.
- Known: degree 2 (NS/PC) fails on G10/F16 (T258).
- The general case is exactly the open question whether positive Exact-One has polynomial proofs or algorithms. OPEN.

## 8. Owner thesis: evolution reaches completeness, possibly after astronomical time (2026-12-01)

Owner thesis: evolution leads to completeness. An NP-complete system can become the evolutionary universal graph. This may take millions of years, and cryptography stays practically secure.

**Precise form (PROVED, conditional, Levin, FROM MEMORY):**
- The never-stopping evolutionary universal search is itself one fixed uniform algorithm U.
- If P = NP via some algorithm A, then U finds witnesses of satisfiable instances in time ≤ 2^{|A|}·(t_A + v), which is polynomial.
- The factor 2^{|A|} does not depend on the instance. It can be astronomically large: this is the "millions of years".
- So, under P = NP:
  - the universal graph **is** a polynomial algorithm on SAT instances;
  - its constant can make it useless in practice;
  - security of concrete cryptographic parameters then rests on the size of that constant and exponent, not on P ≠ NP.
- This reading is consistent and matches the owner thesis.

**What the thesis does not yet give:**
- (i) That P = NP holds at all. The universal graph is fast if and only if a fast A exists (Theorem 259.2).
- (ii) Termination on UNSAT instances. That needs a known proof system with short refutations (§4 correction).
- Being NP-complete "in itself" gives the ability to **pose** every NP question (stages 2–5). It does not give the speed of answering it.
