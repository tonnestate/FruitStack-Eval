# T195 — Access problems of size 2^{o(n²)} for D_U: what P = NP forces to exist (2026-12-01)

Owner order (2026-12-01): decouple the developed state from the cost of access, without compression and without rebuilding history. Four separate levels; witness classes; the gap between poly(B,S) and poly(log B,S).

Constraints kept: no padding inversion, no new certificate obligation, Ω is not replaced, no tensor-rank or treewidth campaign, 40A is untouched, manuscript v0.92 is unchanged.

Worked by Claude (Opus 5.5). Literature is cited from prior knowledge and was not re-read here.

Notation: B = T_2 = 2^{n²} is D_U's clock; S is the space of the simulated run. The owner's "n·2^{n²}" is T_2 up to the factor n, which changes nothing below.

The text of "Google's four witness classes" is not in this session. §3 uses the four standard classes; mapping Google's own classes onto them is still to do.

## 1. Four levels

| Level | Status for D_U |
|---|---|
| Developed object | T_n exists, 2^n bits; circuits of size O(2^n/n) (T193 §1) |
| Description | K(T_n) = O(log n) |
| Existence of a smaller access problem | **non-uniform: trivial.** For each x, φ_x ∈ {TRUE, FALSE} has size O(1). Uniform form: see §2 |
| Construction and evaluation | everything happens here. The access problem has to be produced by a map x ↦ Q_x of cost 2^{o(n²)} |

So "existence of a small access problem" is only meaningful uniformly: a reduction x ↦ Q_x computable in 2^{o(n²)}, where Q_x is an instance of a fixed problem class. Without uniformity the problem is trivial and gives nothing (PROVED).

## 2. Uniform access problems: an exact equivalence (PROVED)

- D_U is DTIME(2^{m²})-hard under linear-size reductions L ↦ (i_L, x, pad), with no padding inversion.
- An access problem with a fixed alternation level k, constructible in 2^{o(n²)} ⟺ D_U ∈ Σ_kTIME(2^{o(n²)}). This is T190 (B), via Cook–Levin at that scale.
- An access problem with unbounded alternation ⟺ D_U ∈ ATIME(2^{o(n²)}) ⟺ **D_U ∈ DSPACE(2^{o(n²)})**. Proof: Chandra–Kozen–Stockmeyer give ATIME(t) ⊆ DSPACE(t) ⊆ ATIME(t²), and squaring preserves 2^{o(n²)}.
- **Necessary existence condition for every access problem of size 2^{o(n²)}, of any form: D_U ∈ DSPACE(2^{o(n²)})** (Σ_kTIME(t) ⊆ ATIME(t) ⊆ DSPACE(t)). Because D_U is hard for DTIME(2^{m²}), this means time 2^{m²} is simulable in space 2^{o(m²)}.
- Best known bound: DTIME(t) ⊆ DSPACE(√(t log t)) (R. Williams 2025, multitape), so D_U ∈ DSPACE(2^{(1/2+o(1))n²}). The gap between exponent 1/2 and o(1) is OPEN. Exponent 1/2 gives no gain through ATIME(s²) = 2^{(1+o(1))n²}.

## 3. Witness classes and the gap poly(B,S) vs poly(log B,S) (PROVED unless marked)

| Class | Witness / structure | Alternation | Size | Under P = NP |
|---|---|---|---|---|
| W1 trace | full run | Σ_1 | poly(B,S) | accessible, no gain (≥ B) |
| W2 checkpoints (alternation trading) | ℓ levels of k checkpoints | Σ_{2ℓ} | S·k·ℓ + B/k^ℓ, about S·B^{1/ℓ} | gain eaten by exponent growth (below) |
| W3 recursive midpoints (Savitch) | midpoints, depth log B | log B alternations | poly(log B, S) | **not collapsed**: P = NP collapses only fixed levels; P = PSPACE is not assumed |
| W4 squaring circuits (T192) | C_i ≡ F^{2^i} | Σ_2 | poly(s_max, S) | = (B) with k = 2; under P = NP, s_max is large (T192 §5b) |

**Size of the gap.**
- poly(log B, S) exists only as an alternating object of depth Θ(log B) (W3), which is the DSPACE condition of §2.
- At fixed level the best general form is W2, S·B^{1/ℓ}.

**Exponent law (R2 / T128 F13).**
- Assume Σ_jTIME(t) ⊆ DTIME(t^{c^j}), the naive collapse with SAT ∈ DTIME(m^c).
- W2 then gives time (S·B^{1/ℓ})^{c^{2ℓ}} ≥ B^{c^{2ℓ}/ℓ}.
- c^{2ℓ} ≥ ℓ for all ℓ ≥ 1 once c ≥ e^{1/(2e)} ≈ 1.20. In that case alternation trading yields **no** speedup at all.
- With W3 (ℓ ≈ log B) the cost is B^{Θ(log c)}.
- So the gap poly(B,S) ↔ poly(log B,S) is exactly the exponent growth under nesting. P = NP closes it only if the collapse exponent grows sublinearly in the level.

## 4. Properties inside A that would give the decoupling (known framework; status OPEN)

- **(I1) Sublinear exponent growth**: Σ_jTIME(t) ⊆ DTIME(t^{e_j}) with e_{2ℓ} < ℓ for some ℓ. Then W2 gives DTISP(B, S) ⊆ DTIME(B^{1−ε}) for small S. That alone is no contradiction: DTISP(B, small) ⊄ DTIME(B^{1−ε}) is not known. A non-deterministic hard side is needed (next item).
- **(I2) Small space of A**: SAT ∈ DTISP(m^c, m^{o(1)}) with c < 2cos(π/7) ≈ 1.80 contradicts known time-space lower bounds for SAT (Fortnow; Williams; alternation trading against the NTIME hierarchy).
- P = NP forces neither I1 nor I2. A may use space ≈ time, and its collapse exponents may grow like c^j. No mechanism in the corpus derives I1 or I2 from A's code.
- These are the only A-internal properties found that would make a W2/W3 access usable.

## 5. Answers to the order

1. **Existences forced by P = NP:**
   - all of Σ_kTIME(t) ⊆ DTIME(t^{c_k}) (T190 Lemma 190.1), with W1, W2 and W4 accessible;
   - the standard consequences in T194 R1–R12.
   - P = NP does **not** force D_U ∈ DSPACE(2^{o(n²)}), or I1, or I2.
2. **An access problem of size 2^{o(n²)}:**
   - non-uniformly it exists trivially;
   - uniformly it exists ⟺ D_U ∈ DSPACE(2^{o(n²)}) (any alternation) or ⟺ (B) (fixed k);
   - accessible under P = NP only in the second case, which contradicts the hierarchy. So under P = NP no fixed-level access problem exists (PROVED). A possible small access problem would have to use unbounded alternation (W3), which P = NP cannot evaluate.
3. **Separation of the four levels:** §1. Object and description are trivially small. Existence is either trivial or an open space bound. Construction and evaluation are the crux.
4. **poly(B,S) vs poly(log B,S):** §3. The gap equals the depth of alternation; under P = NP it is paid for by exponent growth. Using it would require the A-internal properties I1/I2, which do not follow from P = NP.

**Verdict: OPEN. No contradiction; P ≠ NP not claimed.** The precise new necessary condition for any small access is D_U ∈ DSPACE(2^{o(n²)}). It is world-independent; the best known bound is exponent 1/2.

## 6. Existence algebra: Pre operator, Boolean semiring, absorbing zero state (owner, 2026-12-01)

Setting: R ⊆ X × X is a poly-time checkable transition relation with states of S bits; Pre(Y) = {x : ∃y ∈ Y, R(x,y)}.

**6.1 Algebraic facts (PROVED, elementary).**
- Pre(∅) = ∅, Pre(A ∪ B) = Pre(A) ∪ Pre(B), and Pre_{R∘R'} = Pre_R ∘ Pre_{R'}.
- So Pre^t is the t-th power of the adjacency matrix over the Boolean semiring ({0,1}, ∨, ∧).
- **Existence is the Boolean shadow of counting.** The map N → {0,1}, n ↦ [n ≠ 0], is a semiring homomorphism, so existence is the image of counting and ignores multiplicity.
- **F_3 is not such a shadow.** No semiring homomorphism F_3 → B exists: 1+1+1 = 0 in F_3 but ≠ 0 in B. Three origins count as 0 mod 3. So our F_3 / Exact-One laws (T184, T186) do not decide existence directly. Only laws formulated over B, i.e. boundary relations and (B)-substitution, preserve existence.
- **Existence under compression.** (B)-substitution preserves the boundary relation, hence every Boolean existence statement in every context (T187 §2). Satisfiability-preserving substitution does not (diamond vs empty, T187).
- **Absorbing ⊥.** With F(⊥) = ⊥, "reaches ⊥ within t" ⟺ "F^t(x) = ⊥", so the set Pre^{≤t}({⊥}) is monotone in t. That is exactly D_U's halting convention (accepting and rejecting states are absorbing). The empty graph is not automatically ⊥: the transition rules decide that.

**6.2 Existence at time B is the decision itself (PROVED).**
- For D_U's deterministic step function F: D_U(x) = 1 ⟺ start(x) ∈ Pre^B(Acc), with B = 2^{n²}.
- Existence of an origin from x after B steps and the decision of D_U are therefore the same statement. Multiple origins do not occur: the start is fixed and F is single-valued.
- So existence gives no decoupling unless Pre^B is accessible at cost 2^{o(n²)}.

**6.3 The three forms of Pre^B (PROVED; Stockmeyer–Meyer pattern).**
- **(a) Existential only (∃ and ∧).** Pre^{2t}(x) ⟺ ∃z [Pre^t(x,z) ∧ Pre^t(z,Y)]. Both recursive copies stay explicit, so the formula size doubles per level and reaches poly(B, S). This is W1.
- **(b) Sharing with ∀.** ∃z ∀(u,v) ∈ {(x,z), (z,Y)}: Pre^t(u,v). The size is poly(log B, S), but every level adds an alternation, so there are log B = n² alternations. This is W3, QBF / PSPACE type. P = NP does not evaluate it (FP=#P and P=PSPACE are not assumed).
- **(c) Fixed level k.** Blocks of length B^{1/ℓ}, giving W2.
- So the owner's existence algebra reproduces T195 §3 exactly: the gap poly(B,S) vs poly(log B,S) is the gap between Boolean powering without sharing and with ∀-sharing.

**6.4 Under P = NP (PROVED).**
- Existence of an origin over one step, over constantly many steps, and every fixed-level combination of existence, compression (minimal gadgets, T194 R6), inversion (R1/R9) and decision equivalence is decidable in poly time. Each such combination is a fixed-level Σ_k procedure.
- **Hence every combination of Existence + Compression + Inversion + Decision equivalence with constant nesting depth is a black-box route.** By T190 Thm 190.2 and Cor 190.3 it is equivalent to (B) and relativises.
- Nesting that grows with n leads to (b), i.e. to the DSPACE condition of §2.
- Inverting a single F is NP-search and in P. Inverting F^B is NTIME(B·poly)-search; under P = NP padding gives time B^{c}, which is no gain (owner, correct).
- Minimal origin H* = argmin{|H| : F(H) = G}: Σ_2, in P for poly-time F. For F^B the check itself costs B steps.

**6.5 Remaining question, stated precisely.** Which laws decide membership in Pre^B(Acc) without powering?
- Known types: invariants and potentials. An invariant I with Pre(I) ⊆ I and start ∉ I gives non-existence; a ranking function gives existence. These are exactly inductive certificates, and requiring them would be a certificate obligation, which the owner excluded; therefore not pursued.
- Without certificates the answer is the §2 condition (DSPACE) or (B).
- No contradiction; P ≠ NP not claimed. The distinction Existence ≠ Development ≠ Age ≠ Size is CONFIRMED (§1, 6.1). For D_U, existence at time B coincides with the decision (6.2).

## 7. Independent review (Codex, 2026-12-01) and corrections

Source: scratchpad `codex-review-T195.out`.

**CONFIRMED:**
- §1 (all four levels);
- linear-size hardness of D_U without padding inversion;
- fixed-k access ⟺ Σ_kTIME(2^{o(n²)}), and unbounded alternation ⟺ DSPACE(2^{o(n²)}) (CKS);
- the Williams 2025 √(t log t) bound;
- W1 and W2, and the arithmetic threshold c ≥ e^{1/(2e)};
- "no fixed-level access under P = NP";
- 6.1 (including: no semiring homomorphism F_3 → B), 6.2, 6.3 and the inversion and minimal-origin items in 6.4.

**Corrections accepted:**
- **"Necessary for every access problem of any form" (§2): GAP.** Valid for uniform access procedures whose construction, witness lengths and checking fit in alternating time 2^{o(n²)}. Read §2's "any form" in this sense.
- **W3 "exists only in this form": GAP.** Too strong. The DSPACE condition allows unbounded alternation in any shape, not only midpoint recursion.
- **W4: GAP.** T192 §5(b) shows that max(s_max, S) is large under P = NP, not that s_max alone is large.
- **I1 / I2: GAP.** I1 needs explicit uniform bounds on S, the overhead and ε. I2 needs Williams' model (random access, subpolynomial space, exponent strictly below 2cos(π/7)).
- **6.4 "constant nesting ⇒ black-box Σ_k": GAP as a universal claim.** Holds when every operation has uniformly polynomially bounded witnesses and checks, and the total nesting and alternation depth are fixed.
- **6.5 ranking functions: REFUTED as stated.** A ranking function proves termination, not reaching the target state; an additional reachability premise is needed. Irrelevant to the conclusion, since certificates are excluded.

No change to the verdict: OPEN.
