# T157 - Dependency-driven algebraic extension operator and the three-clock representation (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), personally derived (owner order "Dependency-Driven Algebraic Extension and Temporal Proof Closure").
Continues T155/T156; manuscript v0.6 → v0.7. Computation: `T157/semantic_ident.py`. NOT independently reviewed. P != NP NOT claimed.
The 12-/28-variable control instances were not used: no solver is built here.

## 1. The system and the operator (defined before execution)

**State.** G_t = (V_t, E_t, A_t, D_t).
- Objects V_t are:
  - input objects: the bits of x, and the address bits of (t,p), N = 4n^3 + O(1) of them;
  - constants;
  - defined objects z with a definition z := f(y_1,…,y_k), where f ∈ B and k ≤ k_0.
- Basis B:
  - Boolean gates;
  - F_p-arithmetic gates (+, ×, constants) for a fixed finite set of primes, with bit-encoding maps between characteristics;
  - the cell rule δ of M' (radius 1, finite alphabet).
- E_t: argument edges.
- A_t(z): the function of the inputs computed by z (its semantics).
- D_t(z): the set of output requests that depend on z.

**Operator.** E = E3 ∘ E2 ∘ E1, applied to the current G_t only.
- **E1 (dependency-driven definition).** For every rule r ∈ P (window rule δ; block composition; algebraic identities of B) whose premise pattern matches objects y in V_t: introduce z := f_r(y) iff Adm(G_t,z,f_r) = 1.
- **E2 (identification).** Merge z, z' when
  - (syntactic) they have the same f and the same arguments, or
  - (semantic) A(z) = A(z') is certified (§3).
- **E3 (elimination).** Delete objects with D(z) = ∅.

**Admissibility.** Adm(G,z,f) = 1 iff all of the following hold:
- (i) f ∈ B with arity ≤ k_0;
- (ii) the arguments lie in V_t;
- (iii) no object with the identical (f, arguments) exists (hash-consing);
- (iv) z is dependency-required: some output request reaches z through a rule premise;
- (v) z is fresh.

Adm is uniform and decidable in Õ(|G_t|) per candidate. There are at most |P| · |V_t|^{k_0} candidates per step.

**Semantics preservation (PROVED).**
- E1 is a conservative extension: z is fresh and defined by f, so every assignment of the inputs extends uniquely.
- E3 removes only unrequested objects.
- E2 preserves semantics iff each merge is correct. Syntactic merges are always correct; semantic merges are correct iff certified.

**Special cases.** Factor extraction (f = ×), parity definitions (f = ⊕) and counting definitions (an F_p sum, or a Boolean adder) are instances of E1 with different f ∈ B. They are not separate mechanisms.

## 2. Costs per step (accounted)
| Operation | Cost |
|---|---|
| candidate matching | Õ(\|P\| · \|V_t\|^{k_0}) |
| Adm test | Õ(\|V_t\|) |
| introduction + dependency update | O(k_0) |
| syntactic identification | O(1) per object (hashing) |
| semantic identification | the certificate's verification cost; for exhaustive evaluation Θ(2^{#inputs}), a coNP-type check in general |
| elimination | O(\|V_t\|) per sweep |

Cumulative work W(x) = sum of all of these over the run. Retained size S_t = |V_t|. **W ≥ (#objects ever created) ≥ S_t, and W can exceed S_t by an arbitrary factor (eliminations).**

## 3. Relation to Extended Resolution / Extended Frege (exact)
- **Theorem 157.1 (PROVED).**
  - (a) The fragment {E1, syntactic E2, E3, temporal composition by substitution} is p-simulated by Extended Frege (EF).
    - Each definition z := f(y) is an EF extension axiom z ↔ f(y).
    - F_p gates are first replaced by Boolean circuits on ceil(log p)-bit encodings, poly(log p) gates each.
    - Syntactic identification identifies two extension variables with identical definitions; EF proves z ↔ z' in O(1) lines.
    - Substitution instances of the window rule are EF lines.
  - (b) Semantic identification is an EF step exactly when it carries an EF proof of A(z) ↔ A(z'), and then (a) applies.
    - When it is certified only by computation (exhaustive evaluation, SAT sweeping), it is an algorithmic step that checks a coNP statement.
    - As a proof system, the full mechanism is therefore EF plus coNP-identification, which is p-equivalent to EF iff those identifications have poly-size EF proofs.
  - (c) **Representation (what matters for OBL-155/156).** Every G_t, read as a map from inputs to outputs, is a circuit over B.
    - **Lemma 157.2:** for fixed p, F_p-circuits and Boolean circuits simulate each other with a poly(log p) size factor.
    - Integer circuits with unbounded intermediate values can produce 2^{2^{s}}-bit numbers, which violates T_W = 2^{O(n)}. So any admissible representation is, up to polynomial factors, a **Boolean circuit for the map (t,p) ↦ Tab_x(t,p)**.
- Consequence: the unified mechanism gives **no representational power beyond circuits**. Its possible contribution is an *existence/size argument* for small circuits: a proof that E's output is small, or a construction route. No novelty is claimed for the representation class.

## 4. Growth law (exact) and the retained/cumulative distinction
- **Identity:** S_T = S_0 · Π_{i<T} (1+ε_i), so log(S_T/S_0) = Σ log(1+ε_i).
  - This telescopes: it constrains only the endpoint. Per-step smallness gives nothing without per-step lower bounds.
- **Concentration lemma (PROVED).** Let I+ = {i : ε_i ≥ δ} and let L− = Σ_{ε_i<0} |log(1+ε_i)| (eliminations and identifications).
  - Then |I+| · log(1+δ) ≤ log(S_T/S_0) + L−.
  - For S_T ≤ 2^{cn}: at most (cn + L−)/log(1+δ) steps may grow by a factor ≥ 1+δ. All growth beyond that must be cancelled by L−.
  - Example: over T' = 2^{2n^3} development steps with no eliminations, the average ε is ≤ cn/T'.
- **Theorem 157.3 (cumulative work is forced to the second clock; PROVED).** Let E be uniform and deterministic, and suppose that for every x it outputs a G of size S(x) with access time a(n). Then:
  - D(x) is decidable in time W(x) + a(n);
  - if D ∉ DTIME(2^{n^2}·poly(n)), then max_{|x|=n}(W(x) + a(n)) ≥ 2^{n^2}/poly(n) for infinitely many n.
  - So **construction clock C4 ≥ τ2 is forced. Retained size S ≤ τ1^{O(1)} is NOT excluded** by this argument.
  - The admissible target is W ≤ τ3^{O(1)} with S ≤ τ1^{O(1)}.
- **Theorem 157.4 (online development = streaming with random access to the past; PROVED).** Suppose E develops G along the computation, one step per tableau row, with S_t ≤ 2^{cn} for all t ≤ T'. Then:
  - E is a streaming algorithm with memory 2^{O(n)} over the history, which answers any past-cell query in time a(n);
  - in particular D ∈ DSPACE(2^{O(n)}) (consistent with Lemma 6B.1);
  - the obligation becomes a time–memory trade-off for random access to computation histories.

## 5. Time as an explicit dimension (accounting)
| Resource | Required | Clock |
|---|---|---|
| retained structural size S | 2^{O(n)} | τ1 |
| algebraic size (gates over B) | poly(S) | τ1 (Lemma 157.2) |
| object discovery / cumulative work W | ≥ 2^{n^2}/poly (Thm 157.3), allowed up to τ3^{O(1)} | τ2 ≤ W ≤ τ3^{O(1)} |
| uniform construction C4 | = W for this E | ≥ τ2 |
| projection a(n) (evaluate u at (t,p)) | O(S) | τ1 |
| verification T_R | 4·a(n) + O(n^3) | τ1 |
| execution C3 (one-tape M') | T' = O(2^{2n^3}) | τ3^2 |

- Verification never unfolds the τ3 computation: the ∀ ranges over addresses, and R evaluates u at four addresses.

## 6. Global consistency for the graph representation (PROVED)
- Take u = G, a DAG over B whose inputs are the address bits of (t,p) (x is hard-wired as constants), with a designated output.
- Define W(u,t,p,σ,w) :⇔ w is the gate-by-gate evaluation trace of u on (t,p), and the output is σ.
- W is **syntactically single-valued**: evaluation is deterministic, so a consistent trace has a unique output.
- Lemma 6B.1 case (a) applies: for every u, adversarial ones included, ∀(t,p) ∃v R forces the unique function F_u to be the true tableau. So |j| = O(n^3), T_R = 2^{O(n)}.
- v is a function of (u,j), so the T155 quantifier exchange cannot occur.
- **Global consistency holds for every graph representation.** It requires nothing from E.

## 7. Semantic identification, computed and derived
- **Lemma 157.5 (PROVED).** In the interleaved address order (MSB of t, MSB of p, …), the reduced OBDD nodes at depth 2(k-i) are exactly the distinct aligned space-time blocks of size 2^i × 2^i (non-constant ones).
  - Semantic identification of address-subfunctions = identification of equal space-time blocks.
  - Access time O(N); deterministic, hence single-valued (§6).
- **Computed (exact, `semantic_ident.py`, 1D CA, small random seed):**

| Rule | N = 12 / 14 / 16 / 18 / 20 (interleaved) | t-first order |
|---|---|---|
| 90 (linear) | 60 / 73 / 86 / 99 / 112 | 183 → 2,623 |
| 30 | 380 / 1,019 / 2,853 / 8,484 / 24,715 | 682 → 74,972 |
| 110 | 230 / 488 / 824 / 1,508 / 2,428 | 467 → 11,914 |

  - Laws:
    - rule 90: S = 6.5N − 18, exactly linear;
    - rule 30: S ≈ (2^N)^{0.77};
    - rule 110: S ≈ (2^N)^{0.4}.
  - The order matters by up to a factor of 23 (rule 90, N = 20).
- **Prop 157.6 (algebraic case; PROVED).** For a linear CA over F_2 with a seed of width w, Tab(t,p) = Σ_s seed_s · binom(t, (p−s+t)/2) mod 2 (with the rule-90 parity condition).
  - By Lucas' theorem it is decided digit by digit by a finite automaton with O(w) carry states, reading the interleaved address bits. Hence the OBDD size is O(w·N), matching the computed 6.5N − 18.
  - The automaton is uniformly constructible in O(w·N). So such a D is decidable in time poly(N), i.e. **algebraically closed tableaux are uniformly accessible and cannot be hierarchy-hard**.
  - This is the exact form of the T119-type closure obstruction, now proved.
- **Lemma 157.7 (non-repetition lower bound; PROVED).** Let the run take R steps before halting, with space S', and with no repeated configuration before halting (true for every halting deterministic run). Then the interleaved OBDD size satisfies S ≥ R/S'.
  - Proof: at level 2^i ≥ S', every aligned block contains a full configuration row at times ≡ −1 (mod 2^i). Distinct configurations give distinct blocks, so there are ≥ R/2^i ≥ R/(2S') of them. ∎
  - Consequence: S ≤ 2^{O(n)} forces S' ≥ R/2^{O(n)}, i.e. the machine must use space ≈ time. This is achievable by a write-once (history-appending) normalisation of M'. So the T155 space restriction is reversed for this representation type, and it is compatible with the hierarchy-hard D.
- **Lemma 157.8 (existence vs construction gap; PROVED).** An aligned space-time block is determined by its 1D context of width 3·2^i at its base time. Building the quadtree from contexts (Hashlife-type) costs Õ(Q_1D) ≥ S.
  - Distinct contexts can yield equal blocks, so S ≤ Q_1D, possibly strictly.
  - **This gap, S ≪ Q_1D, is precisely where compact existence can be cheaper than uniform construction. It is NOT excluded by Thm 156.1.**

## 8. The proposition that could not be established
- **P157 (OPEN).** There is D ∈ DTIME(2^{n^3}) \ DTIME(2^{n^2}) such that, for every x, the map (t,p) ↦ Tab_x(t,p) of the normalised one-tape machine has a Boolean circuit (equivalently, by Lemma 157.2, a B-circuit) of size 2^{O(n)}.
  - The stronger variant P157-Q asks for an interleaved space-time quadtree (OBDD) of size 2^{O(n)}. It requires the write-once normalisation (Lemma 157.7) and is not excluded by Thm 156.1 (Lemma 157.8).
- P157 ⇒ Lemma 6B.1(a) ⇒ D ∈ Σ2TIME(2^{O(n)}) ⇒ (with P = NP) D ∈ E, which contradicts the hierarchy. So P157 ⇒ P != NP. P157 ⇒ OBL-156 ⇒ OBL-3C.
- **Attempted derivations and their exact failing lines:**
  - (a) E with syntactic identification only: Thm 156.1 gives S ≥ 2^{n^2}/poly. Failing line: syntactic identification is uniformly decidable, so existence = construction.
  - (b) E with semantic identification (OBDD/quadtree): the representation is valid (§6), and compression is real for structured rules (Prop 157.6, table). Failing line: no derivation bounds the number of distinct aligned blocks of a *universal* (D_U) history by 2^{O(n)}.
    - For D_U the blocks contain histories of arbitrary 2^{n^2}-time machines. A bound would give DTIME(2^{n^2}) ⊆ Σ2E ∩ DSPACE(2^{O(n)}) (§T156 4.2).
    - Prop 157.6 shows the only compressions derived so far (automatic/algebraic) are uniformly constructible and therefore excluded for hard D.
  - (c) Cross-characteristic algebra: Lemma 157.2 gives no size gain beyond poly(log p) for fixed p; unbounded integers violate T_W.
  - (d) Algebraic membership / low-degree extension: compact iff the LDE has an arithmetic circuit of size 2^{O(n)} (OBL-156-alg), which is the same proposition in algebraic form.
- **Non-relativizing check.** E relativizes: adding an oracle gate to B leaves §§1–7 valid. Relative to TQBF, P157^A is false (otherwise D^A ∈ Σ2E^A = E^A).
  - Hence **no property of E as defined is the non-relativizing mechanism**.
  - The only identified candidate is algebraic (arithmetization of δ), whose failing line is (d).
  - Locality, uniformity and consistency tests: passed (§§1, 5, 6).

## 9. Status
- PROVED: §1 semantics preservation, Thm 157.1, Lemma 157.2, the concentration lemma, Thm 157.3, Thm 157.4, the §6 consistency theorem, Lemma 157.5, Prop 157.6, Lemma 157.7, Lemma 157.8.
- OPEN: P157, P157-Q.
- Not reviewed independently. No complete chain. P != NP NOT claimed.
