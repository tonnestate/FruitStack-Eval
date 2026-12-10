# T172 - Backward algebraic refutation of the false final state (owner): verification, IPS/adjoint form, and its exact identity with LFC/RFC certificates under OBL-Ω (Opus 5.5, 2026-11-30)

Origin:
- §1–§6 of the owner's message of 2026-11-30 are the **owner's derivation**:
  - elimination of the TEOSC gadget to ab + c = 0;
  - the three-gate elimination identity;
  - the deviation calculus d_g = z_g + ẑ_g with backward weights λ;
  - the refutation 1 = r_reject + Σ λ_g r_g;
  - SymPy checks (owner script, not in repo).
- Verification and §2–§4: Claude (Opus 5.5). NOT independently reviewed.
- Scope: one obligation (OBL-Ω); no new representation classes.
- No claim that P != NP is proved.

## 1. Verification (paper check)
- **Gadget elimination:**
  - From E(p10, p11, ¬a) and E(p01, p11, ¬b): a = p10 + p11 and b = p01 + p11.
  - Pairwise Exact-One products give p10 p11 = 0 and p01 p11 = 0.
  - From E(p10, p11, ¬h): p10(1+h) = 0. From E(p00, p01, h): p01 h = 0.
  - Then p01·[p10(1+h)] + p10·[p01 h] = p01 p10. With p11² = p11 this gives ab + c ∈ ideal. **Correct** (degree-3 derivation).
- **Three-gate identity:** r_e + c r_d + (a+1) r_c + b(a² + a) + (c² + c) = e, expanded term by term. **Correct**, in F_2[a, b, c, d, e] without Boolean quotient.
  - Note: e = c(a + c) = ab·a + ab ≡ 0 is constant. This is the cancelling-dependency case of T162 Thm 162.4 (owner's earlier XOR(c,c) example). No values are needed because the output is constant.
- **Deviation calculus:**
  - AND: d_g = r_g + z_b d_a + ẑ_a d_b, using ẑ_g = ẑ_a ẑ_b. XOR: d_g = r_g + d_a + d_b. **Correct.**
  - The backward recursion gives z_o + ẑ_o = Σ_g λ_g r_g, so 1 = r_reject + Σ_g λ_g r_g when ẑ_o = 1. **Correct.**
- **Prior art (from memory, not re-read):**
  - λ is the reverse-mode adjoint (Baur–Strassen 1983: all partial derivatives at O(size) cost, shared subexpressions). The owner's O(G) count is this.
  - The refutation is an Ideal-Proof-System-type certificate (Grochow–Pitassi 2014) for circuit evaluation.

## 2. Where the true values enter (PROVED)
- The certificate's soundness uses ẑ_g = ẑ_a ẑ_b (AND) and ẑ_g = ẑ_a + ẑ_b (XOR) at every gate whose update reads ẑ, i.e. every AND gate g with λ_g ≢ 0.
- A verifier must therefore check ẑ there.
- **Choice of input order:** at an AND gate with a true input of value 0, put that input in the "a" slot. Then λ_b receives ẑ_a λ_g = 0, and the other branch receives **no** weight and needs **no** value. Only λ_a receives the symbolic factor z_b λ_g.
- So the support S = {g : λ_g ≢ 0} can omit entire subcomputations, exactly where an AND is forced to 0 by one input (or an OR to 1). XOR gates pass λ to both inputs.

## 3. Proposition 172.1 (algebraic refutation ⇔ LFC/RFC; PROVED in outline)
- **(⇐)** From an LFC labelling L (T161):
  - put S = labelled gates and ẑ|_S = L;
  - order each AND so that a labelled forcing input occupies the a-slot;
  - run the owner's backward recursion. Every unlabelled gate receives λ ≡ 0.
  - This gives a valid refutation 1 = r_reject + Σ_{g∈S} λ_g r_g, whose values are needed only on S.
- **(⇒)** From a refutation with support S and values ẑ|_S checked locally:
  - L = ẑ on S, * elsewhere, satisfies LocalForcing (T161 §1);
  - the condition "λ_g ≡ 0 off S" is certified locally by the same forcing pattern (every successor of an unsupported gate is outside S or killed by a 0-valued a-input).
- **Symbolic cancellations** (owner §2, no values at all) are the relational case: RFC (T162 Prop 162.3 / Thm 162.4).
- **Consequence:**
  - Owner-style refutations with locally checked supports form a Σ2 format: ∃(S, ẑ|_S, ordering) ∀g [local check].
  - By T162 Thm 162.6 they lie in Σ2E. By T162 Cor 162.7: Σ2E[n³/3] ⊆ (these certificates) ⊆ Σ2E.
  - The owner's algebra is the **algebraic dual of LFC/RFC**: Nullstellensatz/adjoint form instead of forcing labels. It does not change the class, and it satisfies OBL-Ω's format (the Σ2 form embeds in ∃u∀j∃v).

## 4. Why local checkability is essential (PROVED)
- A compact refutation given **without** local structure would be a succinct sum Σ_g Λ(g, z) r_g(z) over 2^{n³} gates, with Λ a 2^{O(n)}-size circuit.
- Verifying such a sum identity over F_2 is a parity of an exponential sum, a ⊕-type statement, not Σ_k.
- The closing argument (T124) needs a verifier class that collapses under P = NP. ⊕E is not known to collapse under P = NP (Toda gives only PH ⊆ P^{#P}).
- So the backward recursion matters precisely because it turns the global identity into local checks, i.e. into Prop 172.1.

## 5. Status
- Owner §1–§4: VERIFIED.
- Prop 172.1 (algebraic refutation ⇔ LFC/RFC) and §4: PROVED in outline.
- OBL-Ω: unchanged and OPEN.
  - Open content in this language: for the universal diagonaliser, a 2^{O(n)} description of a support S with values ẑ|_S (and symbolic cancellations) whose backward weights reach every gate on which rejection of M_i depends.
  - By T171 Thm 171.2 (⇒), this entails DTIME(2^{n²/2}) ⊆ Σ2TIME(2^{O(n)}).
- P != NP is NOT claimed.

COMBINATIONS: owner-gadget-elimination+TEOSC -> RESULT (ab+c in ideal, degree 3); owner-deviation-calculus+Baur–Strassen adjoint -> RESULT (O(G) refutation); owner-refutation+T161-LFC -> RESULT (Prop 172.1 duality, support = forcing set); owner-§2+T162-Thm162.4 -> RESULT (symbolic case = RFC); succinct sum without locality -> FAILED_AT ⊕-type verification (closing needs Σ_k)

## 6. Owner addendum: UAF on the Universal Blow-Up Graph (2026-11-30) and its exact place in OBL-Ω (PROVED)
- **Owner correction (accepted):** the λ_g should not be derived after the fact on a fixed G_x. They belong to the Universal (Blow-Up) Graph, which is implicit, recursive and may be exponentially large. Self-completion acts there.
- **Dictionary (PROVED; no new object).**
  - Universal (Blow-Up) Graph = the implicitly described address space of the statements j in ∃u ∀j ∃v. Its addresses are O(n³) bits; predecessors, gate types and gadget equations are computable in poly(n), uniformly and independently of x except at the input gates.
  - Universal Algebraic Function (TEOSC/Exact-One rules) = the local relation R.
  - Algebraic self-completion = any procedure producing u.
  - Certified result = the Σ3 statement.
  - So the architecture is OBL-Ω itself. Exponential graph size costs nothing, because only addresses enter R.
- **What the universal graph can and cannot contribute (PROVED).**
  - (a) The x-independent part (graph structure, gadget equations, universal lemmas) is already uniform in R and needs no certificate.
  - (b) Any x-independent completed object W_n that serves all x of length n can be used either:
    - as advice: but then |W_n| ≥ 2^n allows a truth table, and hierarchy hardness says nothing;
    - or computed uniformly: then (time to compute W_n) + (time to specialise to x) ≥ 2^{εn²} by hierarchy hardness (T164 Thm 164.4 argument). This is admissible (owner: construction up to τ3 allowed).
  - (c) In every case the output that enters the Σ3 check for a given x must be 2^{O(n)} bits. By T171 Thm 171.2 (⇒) this entails DTIME(2^{n²/2}) ⊆ Σ3TIME(2^{O(n)}).
  - The universal graph moves the work into the construction phase (allowed). It does not remove the compression requirement on the certified output.
- **The certificate on the universal graph:**
  - by Prop 172.1, a support S of universal-graph addresses, values on S, and backward weights λ (the adjoints), with symbolic cancellations (RFC);
  - self-completion must produce a 2^{O(n)}-size description of S.
- Status: OBL-Ω OPEN, unchanged.
