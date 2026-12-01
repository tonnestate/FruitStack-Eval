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

**Consequence for "maturity reduces later cost".**
- Accumulated laws shorten later searches, because |A| is measured relative to the library.
- They change the constant 2^{|A|}, not the exponent of t_A(F).
- Asymptotic per-instance cost is set solely by the best algorithm in the library.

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
