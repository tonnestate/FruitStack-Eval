# T363 — Recursive branch contraction (owner directive "Recursive Branch Contraction", 2026-12-05)

Continues TVM note M8 and T306 Part G. The status labels follow /root/.claude/CLAUDE.md (Wissenschaftliche Methode). Literature statements about Kullmann and Gwynne–Kullmann are tagged [K] and are checked against `literature/Kullmann-rk-Strahler-notes-2026-12-05.md`; see §0.

## 0. Literature anchor [K]

Source: `literature/Kullmann-rk-Strahler-notes-2026-12-05.md` (both primary PDFs read; K99 via OCR checked against the page images). The following are ZITAT:

- **[GK Def 4.3]** r_0(F) = {⊥} if ⊥ ∈ F, else F. r_{k+1}(F) = r_{k+1}(⟨x→1⟩*F) if r_k(⟨x→0⟩*F) = {⊥}, else F.
- **[GK Lemma 4.10, 5.3]** For F ∈ USAT: r_k(F) = {⊥} ⇔ there is a tree-resolution refutation of Horton–Strahler number ≤ k. The leaf value is 0, and the number rises only for equal subtrees. The bound is "≤ k", not k+1.
- **[K99 Def 3.3, Def 3.12–3.14, Thm 7.5]** The same holds relative to an oracle U ⊆ USAT that contains U_0 and is stable under partial assignments (and under substitution). This is the hierarchy r_k^U.
- **[K99 Lemma 3.7]** Decision cost O(ℓ^q·n^{2k}).
- **[K99 Cor 4.7, Lemma 7.6, Thm 7.8]** 2^h ≤ #leaves ≤ (n+1)^h, and 2^{h_U(F)} ≤ Comp_{tR(U)}(F) ≤ (n+1)^{h_U(F)}.
- **[GK Thm 7.4, 7.5]** SLUR_k = UC_k. Deciding hd ≤ k is coNP-complete for fixed k ≥ 1.
- **[GK Lemma 6.3]** Adding a fresh v to one copy and ¬v to the other raises the hardness by exactly 1.
- The run-time bound O(ℓ·n^{2(k−1)}) quoted in GK p.17 has not been located in K99; it stays EXTERN.

Consequence for §1: the "≤ k" form holds, so the 34 counterexamples have hardness exactly 3.

## 1. SAC_d is r_{d+1} on the direct encoding (BEWIESEN, by inspection of code and definitions)

**Code.** `checks/t316/src/bin/sacd.rs`:
- `refute(·,0)` is exact-one propagation to a fixpoint, with a conflict when two variables are true or all three are false.
- `refute(·,d)` removes a value of x whenever `refute(·,d−1)` refutes x=b, propagates, and iterates to a fixpoint.

**Claim.** Let D(F) be the direct CNF encoding of a positive 1-in-3 instance F: (a∨b∨c) together with (¬a∨¬b), (¬a∨¬c), (¬b∨¬c) for every clause. Then

    SAC_d refutes F  ⇔  r_{d+1}(D(F)) = {⊥}.

**Proof.**
- (i) Exact-one propagation is unit propagation on D(F). The rule "a true ⇒ b, c false" is UP on the at-most-one clauses. The rule "two false ⇒ the third true" is UP on (a∨b∨c). The two conflicts are exactly the empty at-most-one clause and the empty at-least-one clause. So level 0 of SAC equals r_1.
- (ii) Level d of SAC is failed-literal elimination over level d−1, closed to a fixpoint; this is the defining recursion of r_{d+1}.
- (iii) Both closures are monotone, so the fixpoint does not depend on the order of probes. This is standard for r_k [K]. For SAC it follows from Lemma M below, with A = empty-clause detection.

∎

**Consequence for the 34 counterexamples (BEWIESEN modulo §0's exact form):** SAC₁ fails and SAC₂ refutes, so r_2 fails and r_3 succeeds. The hardness is therefore exactly 3 in Kullmann's sense. Assuming the theorem in §0, the minimum Horton–Strahler number of a tree-resolution refutation of D(F) is exactly 3.

## 2. The oracle hierarchy r_k^A and the combined operator Ω_d

**Setting.** A CSP instance I with variables V and finite domains. A *state* is a domain map D (D(v) ⊆ dom(v)). An oracle A maps a state to ⊥ or "?". Conditions:

- (A1) **soundness:** A(I,D)=⊥ ⇒ I has no solution inside D.
- (A2) **monotone:** D′ ⊆ D pointwise and A(I,D)=⊥ ⇒ A(I,D′)=⊥.
- (A3) **local:** if J is the sub-instance induced on W ⊆ V (all constraints with scope ⊆ W) and A(J,D|W)=⊥, then A(I,D)=⊥.
- (A4) **closed under arc consistency:** A(I,D) = A(I,AC(D)), where AC is generalised arc consistency.
- (A5) **domain-relative:** A(I,D) depends only on the relations intersected with the D-tuples.

**Definition.**
- r_0^A(I,D) = ⊥ iff A(I,D)=⊥ or some D(v)=∅.
- r_k^A: repeat until nothing changes: if r_{k−1}^A(I, D[v:={a}]) = ⊥, delete a from D(v). Answer ⊥ iff the fixpoint state is ⊥ for r_0^A.

**Lemma M (monotonicity).** D′ ⊆ D and r_k^A(I,D)=⊥ ⇒ r_k^A(I,D′)=⊥. Also: level monotonicity (r_k refutes ⇒ r_{k+1} refutes) and confluence (the fixpoint is independent of the probe order).

*Proof.* Induction on k.
- k=0 is (A2).
- Step: every deletion performed from D is also valid from D′, because D′[v:={a}] ⊆ D[v:={a}] and the induction hypothesis applies; if a ∉ D′(v) the deletion is vacuous. Hence the fixpoint from D′ is contained in the fixpoint from D, and (A2) finishes.
- Level monotonicity: if r_{k} refutes (I,D), then by Lemma M every probe D[v:={a}] is refuted at level k. So r_{k+1} empties D(v).
- Confluence: the fixpoint is the greatest state reachable by valid deletions (Knaster–Tarski on the finite lattice of states), and valid deletions are preserved under further deletions by monotonicity.

∎ (BEWIESEN)

**Lemma L (locality).** If J is induced on W and r_k^A(J,D|W)=⊥, then r_k^A(I,D)=⊥.
*Proof.* Induction on k. k=0 is (A3). Each deletion on W found in J is also found in I by the induction hypothesis, and (A3) applies at the fixpoint. ∎ (BEWIESEN)

**Lemma AC.** r_k^A(I,D)=⊥ ⇔ r_k^A(I,AC(D))=⊥.
*Proof.* Induction on k, using (A4) and AC(D[v:={a}]) = AC(AC(D)[v:={a}]). The latter holds because AC is the greatest arc-consistent sub-state, which makes it monotone and idempotent. ∎ (BEWIESEN)

**Which oracles satisfy A1–A5:**

| Oracle | A1 | A2 | A3 | A4 | A5 | Notes |
|---|---|---|---|---|---|---|
| Empty clause (A = r_0) | ✓ | ✓ | ✓ | with AC: ✓ | ✓ | |
| ℤ-affine k-consistency, k ≥ 2 | ✓ | ✓ | ✓ | ✓ | ✓ | (A2): zero-extension of solutions. (A3): restriction of a solution to subsets (Lichter–Pago Lemma 3.13 pattern). (A4): k-consistency includes AC. |
| lhull (region hulls over ℤ_q) | ✓ | ✓ only if hulls are recomputed on the restricted model sets (FIXPROP; §4) | ✓ only for **all** connected regions of size ≤ K, not BFS-truncated ones; a truncated BFS in I may cut J's regions | | | |
| Fourier/Lasserre PSD | ✓ | ✓ (restriction adds equalities) | ✓ (principal submatrix) | combined with AC | | |
| A ∨ B (refute if either does) | ✓ | ✓ | ✓ | ✓ | ✓ | Preserves A1–A5 whenever A and B do. |

**Ω_d formalised:** Ω_d := r_d^{A_mod ∨ A_psd ∨ AC} (the definition in M8.4, now precise). Hence SAC_d = r_{d+1}^{∅} ⊆ Ω_{d+1}, where ⊆ means "refutes at least as much".

## 3. Nested OR: syntactic nesting depth is not the required level (Theorem S, BEWIESEN under A1–A5)

**OR-trees.**
- A leaf is an instance L with A(L, dom)=⊥ (level h=0).
- An internal node t with children X, Y is the Lichter–Pago intractable OR (§3.2), applied recursively:
  - every variable of X gets the extra value c_X (wildcard); every variable of Y gets c_Y;
  - every relation of X (resp. Y) additionally allows every tuple containing c_X (resp. c_Y);
  - S is complete on V_X × V_Y and forbids only (c_X, c_Y).
- The child instance I_X is the instance of X itself, without c_X.

**Theorem S.** If r_{h_X}^A refutes I_X and r_{h_Y}^A refutes I_Y, then r_h^A refutes I_t, where

    h = max(h_X, h_Y)  if h_X ≠ h_Y,     h = h_X + 1  if h_X = h_Y.

So the level needed for the root is at most the Horton–Strahler number s(T) of the OR-tree, with leaves = 0.

**Provenance (2026-12-05).** Theorem S is an instance of known theory, not a new principle. It is Kullmann's oracle hierarchy r_k^U (K99 Thm 7.5) together with Strahler composition, which GK Lemma 6.3 shows for the selector construction (+1 for equal hardness). Our contribution is only the instantiation for the Lichter–Pago wildcard OR without selector variables, where the "selector" is spread over the |V_X| literals u=c_X, plus the A1–A5 check for the concrete oracles. No novelty is claimed. A full literature search (CSP-level Strahler or branch-width results for OR or join constructions) has not been done: *ungesucht*.

*Proof.* WLOG h_Y ≤ h_X, and let k := max(h_Y+1, h_X); this equals h above.

1. Fix u ∈ V_X and the probe D[u:={c_X}]. Since S ⊇ {u}×V_Y forbids (c_X,c_Y), AC removes c_Y from every w ∈ V_Y. On domains ⊆ dom_Y, the sub-instance induced on V_Y has exactly the relations of I_Y (A5).
2. By Lemmas AC, L and M, r_{h_Y}^A refutes the probe. Since h_Y ≤ k−1, level monotonicity gives that r_{k−1}^A refutes it too. So r_k deletes c_X from every u ∈ V_X.
3. Now the sub-instance on V_X is I_X restricted to D (A5). By Lemmas L and M, r_{h_X}^A refutes it, and since h_X ≤ k, so does r_k^A (confluence lets the fixpoint continue from the reduced state).

∎

**Corollaries (BEWIESEN):**
1. The case h_X = h_Y = 0 is P-NPC (M8.2), which therefore holds for every oracle satisfying A1–A5. It is no longer conditional on the specific ℤ-affine argument beyond the oracle table above.
2. A caterpillar nesting (one child is always a leaf) of any depth d needs only level 1.
3. Since s(T) ≤ ⌊log₂ L⌋ for an OR-tree with L leaves, nested ORs of total size n force at most level O(log n). By §6 the cost is then n^{O(log n)}: quasi-polynomial, **not** polynomial.

**Open (Hypothesis H-S-tight).** For balanced trees with ℤ-Tseitin leaves over pairwise coprime moduli, level s(T)−1 does NOT suffice. H0: some fixed level works for all depths. The lower-bound direction needs fooling arguments for r_{s−1}^A, generalising Lichter–Pago Thm 5.9 one level up. Probe: build a depth-2 balanced OR-tree (L=4) with a generalised ortseit and test r_1 vs r_2. Status OFFEN.

## 4. Contracting conditional contradictions (items 4 and 5)

**(a) The contraction law (BEWIESEN, Lemma M).** A conditional contradiction "r_{k−1}^A refutes D[v:={a}]" is contracted to the single domain deletion a ∉ D(v). Its whole branching history is discarded. Soundness needs only (A1) and Lemma M. Two complementary conditional contradictions (all values of v deleted) become the unconditional ⊥. In lifted indicator variables a deletion is the linear equation x_{v,a} = 0. This is the shared interface every component accepts: modular hulls, PSD and logical restrictions.

**(b) Affine hulls are not restriction-compatible (Proposition H — corrected 2026-12-05 after owner review; BEWIESEN, Lean `T363.propH`).**

~~aff(M ∩ {x=b}) ⊋ aff(M) + {x=b}~~ *(withdrawn: the inclusion was stated in the wrong direction)*.

Correct statement: for a model set M and the affine hyperplane H = {x=b},

    aff(M ∩ H)  ⊆  aff(M) ∩ H,       and the inclusion can be strict.

Dually, the module of forms valid on M ∩ H **contains** the forms valid on M together with x−b, and it can contain more. That surplus is the information lost when one only appends x=b to stored forms.

Example of strictness: M = {(0,0,0), (0,1,1), (1,0,0), (1,1,0)} and H = {x=0}.
- aff(M) is all of the 3-space, so aff(M) ∩ H = {x=0}.
- M ∩ H = {(0,0,0), (0,1,1)}, so aff(M ∩ H) = {x=0, y=z}.

The lost form is y−z ≡ 0, which is valid only on the restriction.

Lean: `propH` in `lean/T363_Compose.lean` (rc=0, no sorry) proves the inclusion for arbitrary affine spaces. The strictness example is not formalised.

The exact recovery goes one degree up: g ≡ β holds on M ∩ {x=b} ⇔ (1−x)(g−β) ≡ 0 on M for b=0, resp. x(g−β) ≡ 0 for b=1. So one level of conditioning equals one degree of multilinear lifting.

This explains the void runs in M8.5: FIX added x=b to the hull of M, not the hull of M ∩ {x=b}. It also explains why the degree-2 bag lift (bagz) is the restriction-compatible closure for one level. Consequence: an oracle used inside r_k^A must recompute its hulls on the restricted model sets (A2 in the strong sense). Appending the restriction to stored forms is not enough.

**(c) Exact state contraction measured on the 34 counterexamples (empirical evidence).** Tool: `sacd` with `STATS=1` (hash of the post-propagation state per level).
- 3 n=300 instances, the SAC₂ run:
  - level-0 calls 1423 / 2363 / 802, of which 0.6 / 3.2 / 1.2 % repeated states;
  - level-1 calls 12–16, 0 % repeated;
  - outer learned literals: 20 / 16 / 16.
- 31 n=600 instances: mean level-0 repetition 6.7 % (max 30.2 %), level-1 repetition 0.0 %, mean 25.2 outer learned literals.
- Logs: `scratchpad/sacd-stats.out`, `scratchpad/sacd-stats600.out`.

**Verdict (CONFIRMED on this sample, confidence 0.8):** exact merging of identical conditional states gives almost no contraction on these instances. The contraction is already realised by the deletion law (a); each refuted branch shrinks to one literal.

Contrast: on satisfiable instances that SAC₂ does not refute, level-0 repetition reaches 39–92 %. That is redundancy in failing searches, not in refutations.

**(d) "Quantum Morphing" for conditional states (definition plus status).**
- Two states D, D′ are *equivalent* for level k if they give the same r_k^A outcome.
- Sufficient exact criteria: (i) equality after propagation (measured above; small); (ii) an instance automorphism σ with σD = D′. This is the B21 SYM mechanism (T306 G4) lifted to states.
- Subsumption (D′ ⊆ D, D refuted ⇒ D′ refuted) is Lemma M. Storing minimal refuted states is clause learning, so it inherits resolution lower bounds (EXTERN, standard).
- For random instances, Aut(I) is expected to be trivial (unmeasured; probe: compute Aut via a nauty-equivalent in Rust). Morphing then reduces to (i).
- Status: OFFEN whether there is a non-trivial equivalence beyond (i) and (ii) that is computable in polynomial time.

## 5. Unified composition and contraction law (item 6)

All three components (ℤ_q identities, Fourier PSD, logical restriction) are oracles satisfying A1–A5, after the recomputation caveat for hulls. Composition is A ∨ B, which preserves A1–A5. Contraction is the deletion law (§4a), and r_k^A is the unique closure combining the two.

Composition interface: in the operator r_k^{A∨B}, components exchange **only domain deletions**. Domain deletions are the common language in which a modular refutation of one branch feeds a PSD refutation of another.

~~A joint certificate mixing ℤ_q and ℝ in one linear system does not exist (Artin–Schreier).~~ **Withdrawn 2026-12-05 (owner review).** Artin–Schreier only shows that ℤ_q has no ordering, i.e. that positivity cannot be expressed inside ℤ_q (T306 G3). It does **not** exclude mixed certificates. For example, an identity over ℤ ⊂ ℝ of the form Σ λ_i g_i + Σ_j σ_j = −c has integral λ_i and real SOS terms σ_j; its integral part reduces mod q and its SOS part lives over ℝ. Whether such mixed certificates exist and are stronger than r_k^{A∨B} is **OFFEN**. Hypothesis H-mix: a mixed certificate refutes some instance that neither component refutes after any sequence of domain-deletion exchanges at level ≤ 1. Probe: search for an instance where the B21-type Fourier PSD and a ℤ_q hull must share one non-deletion witness.

Status: BEWIESEN as a closure law. Whether it is *complete* is the open gap; it is no stronger than its oracles at bounded k.

## 6. Constructive backward reconstruction (item 7)

**Operator R_k^A — complete failure semantics (corrected 2026-12-05 after owner review).**

0. If r_k^A(I, dom) = ⊥, output **UNSAT** (certified by the refutation). Otherwise set D := dom. Invariant: r_k^A(I,D) ≠ ⊥.
1. While some |D(v)| > 1: if some a ∈ D(v) has r_k^A(I, D[v:={a}]) ≠ ⊥, set D := D[v:={a}] (the invariant is kept). Otherwise output **FAIL_LEVEL(k, D, v)**.
2. D is now total, i.e. an assignment α. Check α against every constraint of I. If it passes, output **SAT(α)**. Otherwise output **FAIL_VERIFY(k, α, violated constraint)**.

**Semantics of the four outcomes (BEWIESEN):**
- **SAT(α):** α is a checked solution, so there are no false SAT outputs.
- **UNSAT:** sound by (A1) and Lemma M.
- **FAIL_LEVEL(k,D,v):** every value of v is refuted at level k, so by (A1) the state D is unsatisfiable, while r_k^A(I,D) ≠ ⊥. An unsatisfiable state has escaped level k. Note r_{k+1}^A(I,D) = ⊥.
  - This does **not** imply that I is unsatisfiable: an earlier choice may have led out of the solution set.
  - It is the only way an incorrect *path* shows up. The operator then escalates (k+1 from the start, or backtracking with a stated cost) and never reports UNSAT on the basis of a FAIL.
- **FAIL_VERIFY:** possible only if A does not refute total states that violate a constraint.
  - **Lemma V:** if A satisfies (A4), FAIL_VERIFY never occurs.
  - Proof: on a total state, AC empties the domain of a variable in a violated constraint, so A gives ⊥ by (A4). Level monotonicity then gives r_k^A = ⊥, contradicting the invariant. ∎
  - For oracles without (A4) (e.g. a pure ℤ_q hull), FAIL_VERIFY is a real outcome and is reported with the violated constraint.

**Success guarantee (BEWIESEN):** R_k^A outputs SAT(α) on satisfiable I whenever every unsatisfiable state reachable by step 1 is refuted by r_k^A. This is the oracle analogue of Gwynne–Kullmann UC_k = SLUR_k (GK Thm 7.4; constructive self-reduction on GK p.29: ZITAT via `literature/Kullmann-rk-Strahler-notes-2026-12-05.md`). Outside that class only FAIL_LEVEL or FAIL_VERIFY can occur, never a wrong answer.

**Cost:** ≤ Σ|dom(v)| calls of r_k^A. The refutation direction and the reconstruction direction share one completeness gap.

## 7. Complexity (item 9; BEWIESEN by recursion, crude bounds)

Let N = Σ_v |D(v)| and T_A be the oracle cost.
- r_k^A makes at most N rounds × N probes per level, so C_k ≤ N²·C_{k−1} and C_k ≤ N^{2k}·T_A. ([K] gives sharper bounds for r_k; insert from the notes file.)
- Memory: depth-first evaluation keeps one state per level, O(k·N) + memory(A).
- Certificate: a probe tree with ≤ N^{2k} oracle leaves, each carrying A's certificate; verification is ≤ N^{2k}·V_A.
- Polynomial for fixed k. For k = s(T) = Θ(log n) (balanced nested OR) it is quasi-polynomial n^{O(log n)}. For k = Θ(n) it is exponential.
- Polynomial certificate size does not imply polynomial generation, and the bound above is on generation.

The Chan–Ng Ω(n) k-consistency lower bound (M8.3) is the named obstacle to bounded k on random positive 1-in-3, pending the containment of r_k in O(k)-consistency (Vermutung).

## 8. Item 10 — OR_NPC memory bottleneck

**Cause (measured):** lhull stored every hull form dense (n+1 = 4816 i64) for certificate provenance. At stride 1 that is ≈ 7× the 750 MB measured at stride 7.

**Fix in `checks/t316/src/bin/lhull.rs`, 2026-12-05:**
- forms stored sparse;
- duplicate regions skipped;
- under FIXPROP, clauses satisfied by the propagated literals are dropped as seeds and from the BFS (sound: they add nothing beyond the fixed literals);
- the fixed-literal filter uses a hash map.

**Regression (ℤ₃-Tseitin N=6, stride 1):** still REFUTED over ℤ₉ (165 regions instead of 199), certificate VALID by the independent `lhcheck` (89 forms, 26516 region models), 4.6 MB peak.

The OR_NPC runs now go one at a time under `ulimit -v 4 GB`; results are in §9.

**RustedDuck reuse decision: REFERENCE only.** Rev eae42d8c has no ℤ_q/Howell kernel. Its `affine::reduce_i64` works over ℚ, is pub(crate), and is unsuitable for modular hulls. `join_tree`/`separator` provide decomposition ideas, but region-locality (A3) only needs connected-region enumeration. No code was taken.

**Separation of obligations, as the owner requested:**
- (i) **ℤ₇ consistency witness:** full (non-SYM) Lmax-7 run, preserved unchanged (`checks/t306/b21-lmax7-deg2-witness-q7-2026-12-05.txt.gz`).
- (ii) **ℤ₉:** the full non-SYM degree-2 Lmax-7 run timed out at 3000 s (`bagz-b21-lmax7-2026-12-05.out`). The ℤ₉ witness relies on the SYM reduction (averaging over ρ; 7 is a unit mod 9). That is an argument, not an unreduced computation, so ℤ₉ is kept as a separate obligation.
- (iii) **OR_NPC encoding check:** §9.

## 9. OR_NPC results

Filled in §10.3–§10.4 (composed refutation on the encoding, N = 6…12, all certificates independently checked). No separate run pending; this section is kept only as a pointer (2026-12-05).

## 10. Bottom-up composition: Theorem S′ (owner directive 2026-12-05, second part)

**The question:** does the n^{O(log n)} bound of Theorem S drop to polynomial when the OR-tree is given explicitly?

**Diagnosis.** The quasi-polynomial cost is a property of *memoryless tree-like* evaluation. r_k recomputes the refutation of Y for each probe u = c_X; this matches K99 Thm 7.8, where tree-resolution size is (n+1)^{h_U}. In DAG form, one refutation of Y serves all u.

**Theorem S′ (BEWIESEN under A1–A5 plus certificate monotonicity C below).** Let T be an OR-tree with explicit decomposition, n variables and leaves L_1…L_m, where each leaf has an A-certificate of size c_j that can be checked in time V_j and generated in time G_j. Then I_T has a refutation DAG with:

- size ≤ Σ_j c_j + O(Σ_{t internal} |V_X(t)|·|V_Y(t)|) ≤ Σ_j c_j + n²/2;
- generation time Σ_j G_j + O(n²·δ), where δ is the cost of checking one binary S-constraint;
- verification time Σ_j V_j + O(n²·δ).

None of these depends on the Strahler number.

*Construction*, bottom-up at a node t with children X and Y:
- (i) **shared:** cert(Y), refuting I_Y under the hypothesis H_Y = "no V_Y variable takes c_Y";
- (ii) **glue**, for each u ∈ V_X: u = c_X ⇒ (AC through the S-edges {u}×V_Y) ⇒ H_Y ⇒ ⊥ by the shared cert(Y). This yields the deletion c_X ∉ D(u). Cost O(|V_Y|) per u;
- (iii) cert(X) under H_X = "no V_X variable takes c_X", which is exactly the conjunction of the |V_X| deletions from (ii).

Every pair of variables meets at exactly one lowest common ancestor, so Σ_t |V_X||V_Y| ≤ C(n,2).

*Soundness:* Lean `T363.or_unsat` and `T363.y_step` (`lean/T363_Compose.lean`, rc=0). `y_step` is exactly the reusable step: one Y refutation excludes the X-wildcard at every u simultaneously. Induction over the tree uses the fact that the genuine instance of a node is the "option-free" image of its children (semantic Lemma 3.1 pattern).

**(C) Certificate monotonicity.** A certificate valid for (J, D_J) is valid for (I, D) whenever J is induced in I and D|_W ⊆ D_J. For lhull branch certificates this is checked mechanically: `lhcheck` with hypotheses filters region models by the hypothesis closure, and a smaller model set keeps every form valid. For ℤ-affine dual certificates it follows from zero-extension (A2 pattern).

**Empirical confirmation on the 1-in-3 encoding** (npc6 = `ortseit 6 7 1 1 npc`, 4815 vars). Measured, so this is evidence that the construction runs, not a proof of the theorem:

- **Y side.** H* = the intersection of the unit-propagation closures of all 9 probes u = c₁ (915 literals). One ℤ₉ certificate (228 forms, order 3) refutes CNF ∧ H*. `lhcheck <cnf> <cert> u=1` accepts it for **all 9** u, each check using its own propagation, so the same certificate is reused 9×.
- **X side.** Root literals {all c₁-indicators = 0} plus the gadget constants f = g = 0. These constants are forced in every 0/1 model: from (a,b,f), (a,b,g), (f,g,h) we get a+b+f = a+b+g = 1 ⇒ f = g, and f+g+h = 1 ⇒ 2f+h = 1 ⇒ f = 0. Unit propagation cannot derive them. One ℤ₈ certificate (114 forms, order 2) is VALID under the 843-literal closure.
- **Controls:** the gadget constants alone are not refuted. The x₇=0 branch is not refuted. The ctrl2 branch (x₇=1 with satisfiable B₂) is not refuted. Branch certificates are rejected when checked without their root, or with the wrong root.
- **Cost:** 2 hull computations (55 s + 10 s, ≤ 245 MB) instead of 10 for naive r_1. Scaling to N = 8, 10, 12 is in §10.4.

### 10.1 Separating the four complexity components

| Component | OR-tree family (explicit CSP) | 1-in-3 encoding | General positive 1-in-3 |
|---|---|---|---|
| Decomposition recognition | O(n²+m) (§10.2) | OFFEN (§10.3) | not defined; no decomposition need exist |
| Certificate generation | Σ G_j + O(n²) (Theorem S′) | measured as above | open: r_k^A is n^{O(k)}, k unbounded |
| Certificate verification | Σ V_j + O(n²) | lhcheck, measured | as generation |
| Total | **polynomial** (leaf oracle polynomial, e.g. ℤ-affine solves abelian Tseitin, Lichter–Pago Thm 1.2(1), EXTERN) | polynomial if recognition is | **open: this is the main problem** |

This does not contradict NP-hardness. The OR-tree family with Tseitin leaves is a special instance family. NP-hard OR_NPC instances (from the Lichter–Pago Lemma 3.18/3.19 reduction) have no such tree structure.

### 10.2 Recognition at CSP level (algorithm; BEWIESEN for correctness of the split test, Rust implementation pending)

- An **S-edge** is a binary constraint whose relation is D(u)×D(w) minus exactly one pair (c(u), c(w)).
- Let G₀ be the graph of all non-S constraints; its components ("atoms") must each lie inside one leaf.
- A set U of atoms **splits** into (X,Y) iff every cross pair is an S-edge and the forbidden values are uniform: c(u) depends only on u, the same for all partners in Y. Then c_X(u) := c(u).
- Splits are found recursively through the complement graph on atoms (adjacent = *not* completely S-joined): its connected components are the candidate sides. This is the cotree / modular-decomposition pattern, so recognition is polynomial.
- **Uniqueness:** different decompositions give certificates of the same size bound. Correctness of the composed certificate does not depend on the decomposition, because every piece is checked.

### 10.3 Recognition from the 1-in-3 CNF (OFFEN; hypothesis plus probe)

**What the encoding experiment shows.** The reusable hypothesis appears without knowing the tree, as the **common consequence core** H* of a probe family. A probe family is a set of literals whose propagation closures share a large core whose assumption makes the rest of the instance decompose.

**Hypothesis H-core.** Compute the closure of every literal (n unit-propagation runs, O(n·m)) and cluster literals by pairwise closure intersection. On OR-tree encodings this recovers the C_X families of every internal node. H0: the clusters do not align with the nodes.

Probe: implement `coreclust` in Rust and run it on npc6 to see whether C1 is recovered. Note that the gadget constants f = g = 0 also have to be recovered; they are forced by integral reasoning, and a ℤ hull of each 3-clause gadget suffices.

**Distinguishing hidden tractable structure from arbitrary NP instances.** Recognition succeeds only when such cores exist. For random positive 1-in-3, measured closures are small: SAC₁ fixes 0 variables on the counterexample cores. So H-core predicts **no** decomposition there, consistent with M8.

### 10.4 Scaling of the composed refutation (filled in from the run log)

Command for each N: `ortseit N 7 1 1 npc` → closures of all c₁-probes (`lhull` FIXPROP + FIXDUMP + DUMPONLY) → H* = intersection → `lhull` FIX=H* CERT → `lhcheck` per probe root → X side `lhull` FIX = c₁-indicators=0 ∪ gadget constants → `lhcheck`. Everything runs one at a time under `ulimit -v 6 GB`.

| N | vars | \|H*\| | Y cert (ℤ₉, order 3) | reuse valid | X cert (ℤ₈, order 2) | wall |
|---|---|---|---|---|---|---|
| 6 | 4815 | 915 | 228 forms, 56 s, 244 MB | 9/9 | 114 forms, 10 s | ≈ 70 s |
| 8 | 7392 | 1292 | 306 forms, 57 s, 500 MB | 12/12 | 165 forms, 13 s, VALID | 180 s |
| 10 | 10455 | 1705 | 377 forms, 104 s, 883 MB | 15/15 | 209 forms, 21 s, VALID | 299 s |
| 12 | 14004 | 2154 | 457 forms, 137 s, 1.44 GB | 18/18 | 238 forms, 34 s, VALID | 398 s |

Certificate sizes grow roughly linearly (≈ 38·N forms). Memory grows superlinearly because ChainBasis keeps dense rows of length n+1. The next streaming target is a sparse ChainBasis. This is evidence for Theorem S′ on this family only.

**§10.3 probe result (empirical evidence, 2026-12-05).** `coreclust` (greedy closure-Jaccard clustering, Rust, `checks/t316/src/bin/coreclust.rs`) on npc6 at θ ∈ {0.5, 0.7, 0.9}:
- C1 is found only inside oversized clusters: recall 9/9 but precision 9/563 at θ=0.5, and 9/190 at θ=0.7.
- At θ=0.9 it fragments (1/9).

**Verdict: H-core in this realisation is FALSIFIED (confidence 0.85).** Closure *similarity* does not single out probe families, because selector and gadget literals share the same closures. **DO-NOT-RE-ATTACK:** similarity clustering of unit-propagation closures as an OR-node recogniser.

Remaining candidate (H-core′, OFFEN): recognise by *function*, not similarity. A family P is a node if CNF ∧ ⋂_{u∈P} C(u) is refuted by the oracle while each C(u) separately is small relative to the core. Probe: a greedy search for literal sets whose core is oracle-refutable, which costs one oracle call per candidate core.

## 11. Generalisation beyond OR-trees (T306, T357, recursive hypergraph) — statement and status

**Composition law (general form).** Theorem S′ uses exactly two things:
- (a) a family of conditional states whose consequences share a core H*;
- (b) a refutation of the core that is valid under every member's closure (certificate monotonicity C).

In general, a refutation DAG has one node per distinct (sub-instance, projected boundary state). Its size is the number of distinct such pairs times the per-node glue.

**Instances of this law:**
- **OR-trees:** pairs = tree nodes, size O(n² + Σ leaf certificates).
- **T306 bag contraction (B21):** sub-instance = bag, boundary state = bag state. The degree-2 bag hull is the component certificate, and invariance under ρ (SYM) is the state equivalence (§4d). Size = number of distinct bag states, polynomial for fixed Lmax.
- **T357 morphing:** coordinate changes that identify boundary states; these are equivalence (ii) of §4d.
- **DPLL with component caching / decision-DNNF:** the same pattern with resolution leaves (EXTERN; Bacchus–Dalmao–Pitassi, Darwiche; standard, not re-read).

**What limits it (BEWIESEN as a counting statement, not as a lower bound):** the DAG is polynomial iff the number of distinct (component, boundary-state) pairs that are actually needed is polynomial. On expanding instances (random positive 1-in-3; B21's complete pattern graph, T306 G2) no small separators exist, so boundary states are large.

Whether some *algebraic* state equivalence (hull identity instead of literal identity) keeps the count polynomial there is the open core question. Its measured shadow: level-1 states repeat 0 % on the 34 counterexamples (§4c).

**Status:** OFFEN. Next probe: on B21 and on a SAC₂ core, count distinct *hull-equivalent* boundary states (equal ℤ_q hull of the projected model set) against distinct literal states.

## 12. Explicit OR-trees: bottom-up decision, blind recognition, certificates (directive A/B, 2026-12-05)

Code: `checks/t316/src/bin/ortree.rs` (sha256 508501ab2ad02c06 before the `perm` mode; gen / perm / solve), independent checker `checks/t316/src/bin/orcheck.rs` (900168057e321874; shares no code). Scratch runs: `scratchpad/ort/` (PREDICTIONS.txt pre-registered).

**Semantics (nested Lichter–Pago OR, W = A).** Node at depth δ: wildcard label p_v+δ for every variable below it; leaf relations allow their genuine ℤ_p tuples and every tuple containing a wildcard value; S-edge (u∈X, w∈Y) forbids exactly (c_u, c_w). I_t := instance on the variables of t, domains minus the labels of the strict ancestors of t, constraints inside t.

**Theorem 12.1 (OR equivalence, BEWIESEN by hand; UNSAT direction also Lean `T363.or_unsat`).** For a node t with children X, Y and a split validated on *all* crossing pairs (each pair has a binary constraint forbidding (c_u, c_w)):
(⇒) SAT(I_t) ⇒ SAT(I_X) ∨ SAT(I_Y): if some w∈Y takes c_w then, by S, no u∈X takes c_u, so the X part is a solution of I_X; otherwise the Y part is a solution of I_Y. This direction uses only the validated split, **not** that the split is the generator's — recognition errors can cost completeness, never soundness of UNSAT.
(⇐) SAT(I_X) ⇒ SAT(I_t) by σ_X ∪ {w ↦ c_w}: crossing S forbids only (c_u,c_w) and σ_X is genuine; every Y-internal leaf tuple contains a wildcard; deeper S-edges in Y forbid labels p+δ′ (δ′>δ) ≠ p+δ; ancestor labels are excluded. Needs the W = A leaf semantics; therefore every SAT output is checked against all constraints (orcheck) and never trusted from the derivation alone.

**Theorem 12.2 (complexity, BEWIESEN).** With a leaf oracle of cost T_O(ℓ) that is sound (UNSAT ⇒ unsatisfiable; SAT ⇒ returns a genuine solution) and three-valued, `decide` evaluates every leaf at most once and costs Σ_leaves T_O(ℓ) + O(Σ_nodes |X||Y|) = Σ T_O + O(n²) (each variable pair is checked once, at its LCA) + O(n·depth) bookkeeping. Output UNKNOWN only if some evaluated leaf is UNKNOWN and no SAT branch was found (UNKNOWN ∨ SAT = SAT, UNKNOWN ∧ UNSAT = UNKNOWN). Non-refutation is never reported as SAT. Polynomial leaves ⇒ polynomial total; this is separate from the generic r_k / Ω_d bound of §7 (no probes at all). Leaf oracle used: ℤ_p-affine detection + Gaussian elimination with combination tracking, O(m³) per leaf, complete for affine leaves, UNKNOWN otherwise.

**Theorem 12.3 (recognition, BEWIESEN for the generator family; OFFEN in general).** S-edges = binary constraints missing exactly one pair; blocks = components of the non-S constraints, merged while two blocks lack a crossing S-edge; recursive split: seed u, group the other blocks by the label u forbids, try groups in increasing label, validate all crossing pairs. On the generator family the smallest label is p_u (depth 0) and its group is exactly the opposite side (deeper labels p_u+δ, δ≥1, are distinct), so the first candidate validates: recognition is complete. Cost O(B·n² + |input|) (B = #blocks). Labels may differ per variable (validation stores c per variable), so wildcard relabelling is tolerated; **genuine-value relabelling is not** (leaf oracle needs genuine domain 0..p−1) — detecting ℤ_p-affinity under an unknown value bijection: OFFEN. Leaves containing genuine binary constraints that miss exactly one pair would be misread as S: OFFEN (completeness only; soundness unaffected by 12.1).

**Empirical evidence (n = 1 seed per cell; pre-registered P1 prior 0.85).** bal/cat, depth 1–4, N ∈ {4,8,16} per leaf graph, masks all-U and last-leaf-S, every instance *variable-relabelled and constraint/scope-shuffled* (`ortree perm`): 48/48 correct verdicts, 24 UNSAT certified + 24 SAT verified by orcheck. Largest: bal depth 4, N=16: 384 vars, 69 376 constraints, parse 3.2 s, blocks 0.3 s, recognition 0.09 s, decide 1.1 s. Controls: forged label in an N line, dropped leaf equation, UUUU-certificate on the UUSU instance → all rejected (orcheck panics at the respective check). Non-affine leaf (one genuine tuple removed): UU → UNKNOWN (not SAT); US → SAT (UNKNOWN ∨ SAT), assignment verified. Verdict P1: CONFIRMED on this family (confidence 0.9 for "order-independent on the generator family"; general instances not covered).

**Complexity separation (directive item).**

| stage | cost | status |
|---|---|---|
| recognition (CSP level) | O(B·n² + input) | BEWIESEN on generator family |
| certificate generation | Σ_leaves O(m_ℓ³) + O(n²) | BEWIESEN |
| certificate verification (orcheck) | O(n² + Σ eqs·tuples) | BEWIESEN |
| recognition from the Boolean exact-one encoding | — | OFFEN (H-core FALSIFIED §10.3; one-hot blocks must be decoded first, backdoor notes (b)) |

**Literature boundary (backdoors; notes `literature/Backdoor-heterogeneous-notes-2026-12-05.md`, agent read primary texts; I have not re-checked them).** Dreier–Ordyniak–Szeider (Constraints 2023): a given component backdoor tree of depth d is evaluated in O((δ^d m)^c) (Lemma 2); detection only 2^{O(d)}-approximate (Thm 21) and only for finite languages; heterogeneous backdoor depth listed as future work (§7). Our exact recognition is not a backdoor-detection result: it exploits the S fingerprint and is polynomial only for this explicit-OR family. No novelty claimed beyond that.

## 13. Strong sparsification (BNOZ), BLP+AIP, Zhuk/BHZ — interfaces to contraction and integer modules (2026-12-05)

Sources (notes; key statements spot-checked by me in the cached text): `literature/BNOZ-strong-sparsification-notes-2026-12-05.md` (arXiv 2507.17878v3, sha 2ec12713a7e249fe), `literature/Zhuk-BHZ-Kullmann04-notes-2026-12-05.md`.

**13.1 What BNOZ does (ZITAT).** Strong sparsification merges x~y only if x=y in all solutions; no constraint deleted; solutions correspond bijectively (exact backward reconstruction). Polynomial algorithm to O(n^{2−ε}) clauses (Thm 1.2); PFR (GGMT) and BSG enter only the size analysis, not the algorithm. Merge rules: F₂-twins (x̂=ŷ in all solutions of the mod-2 relaxation A_X, Def 3.25, checked by linear algebra, line 314–316 of the text) and cycles of the relation x≽y ("x=1 ⇒ y=1" derived by F₂ propagation, Lemma 3.30). Output: equalities only; nothing over ℤ or ℤ_q, q≠2; no BLP/AIP (0 hits).

**13.2 Placement in our hierarchy (BEWIESEN, short).** x≽y is a singleton probe (x=1) followed by an F₂-affine oracle; a ≽-cycle merge is therefore an r₁^{A_{F₂}} consequence stored as an *equality* rather than a deletion. Generalisations, all sound because a relaxation's solution set contains the true one:
- (a) ℤ_q- and ℤ-twins: x=y on all solutions of the ℤ_q (resp. ℤ) affine relaxation ⇒ x=y on all solutions. ℤ case via HNF (Kannan–Bachem), polynomial.
- (b) Conditional (state-dependent) merges: inside a branch state σ, merges valid for I|σ are exact for that branch; with the deletion law (§4a) the branch subtree simply works on the merged instance. Reconstruction exact per branch.
- (c) General affine dependencies (x = Σ a_i y_i + b valid on the relaxation): sound and exactly reconstructible (x is a function of the rest), but substitution leaves the 1-in-3 language; it is integer-module reduction (§C / Theorem C), not sparsification.
Exactness of reconstruction is preserved in (a)–(c); total cost = (#states) × (one HNF/SNF or ℤ_q elimination).

**13.3 BLP+AIP on unconditioned Positive 1-in-3 (BEWIESEN; BLP+AIP definition EXTERN, Brakensiek–Guruswami–Wrochna–Živný).** x ≡ 1/3 with uniform tuple weights on {100,010,001} is BLP-feasible and has full support, so the relative-interior support is everything and BLP+AIP = AIP. AIP ⇔ ∃ x ∈ ℤⁿ with x_a+x_b+x_c = 1 for every clause: (⇐) λ_C(100)=x_a, λ_C(010)=x_b, λ_C(001)=x_c sum to 1 and have consistent marginals; (⇒) take marginals λ_v(1). Hence unconditioned BLP+AIP is exactly the level-0 ℤ-module test (no regions) and prunes nothing beyond it. Non-trivial support pruning needs conditioning: Singl(BLP+AIP) = r₁^{BLP+AIP} (Zhuk §3.4, ZITAT: SinglAlg fixes x=a, removes a on "No"; level 1 only, no nesting). Our r_k^A (k ≥ 2) and the region hulls (lhull) are strictly beyond what Zhuk analyses; whether lhull at region radius ≥1 is strictly stronger than Singl(BLP+AIP) on 1-in-3 instances: OFFEN (needs a separating instance).

**13.4 Prime powers (ZITAT BHZ Prop 4.6, line 406 of text).** Level p of the ℤ_p relaxation has a minion homomorphism to ℤ_{p²}, i.e. solves equations mod p²; V₂-ℤ₂ → ℤ₈ does not exist (Prop 4.7). Our observed ℤ₈ / ℤ₉ refutations (§10.3) are consistent with needing q = p^k directly; Theorem C (per-row exponent k = v_p(c_i)+1) is the module-side statement; equivalence to BHZ levels: OFFEN.

**13.5 Combined law — status, no overclaim.** Each ingredient is sound and exact-reconstructing: OR-composition (12.1), conditional twins/affine merges (13.2), region ℤ_q hulls (lhull/Theorem C), PSD certificate (B21). Their composition is sound (each step preserves the solution set or refutes it). **Completeness of the composition for all Positive 1-in-3 instances is OFFEN**; no argument here shows that combining these incomplete operators is complete ("do not assume that combining individually incomplete operators produces a complete algorithm"). Known lower bounds for fixed relaxation hierarchies (e.g. Lichter–Pago, Zhuk Cor 4.5) are statements about those hierarchies and are not used as evidence for P ≠ NP.

**13.6 Probes (pre-registered in §14 when run).** (i) ℤ_q-twins for q = 2, 3, ℤ on npc6 / SAC counterexamples / planted random: count merges and conditional refutations F₂ misses. (ii) BNOZ ≽ as conditioned module rule: x=1 + exact-one neighbours, solve mod q, record forced y or refutation; compare with UP closure H*. (iii) Conditioned twins inside contraction-tree states: does merging lower the Strahler level r_k?

## 14. Ledger entries 2026-12-05 (late)

- **modtwins (ℤ₂/ℤ₃ twins + SAC₁ with UP+ℤ_q oracle) on the 34 SAC counterexamples** (`checks/t316/src/bin/modtwins.rs`; scratch `mt/run2.out`, pre-registration `mt/PREDICTIONS.txt`). Run 1 VOID: sign error in the ℤ₃ constant update produced spurious refutations; fixed; brute-force selftest 400 instances / 18 258 probes passes and detects the reintroduced bug. Results: Q1 (systems consistent) CONFIRMED 34/34; Q2 (ℤ₃ twins beyond ℤ₂) FALSIFIED — identical twin counts on all 34; Q3 (UP-only SAC₁ refutes none) CONFIRMED; Q4 (SAC₁^{UP+ℤ₂/ℤ₃/both} refutes ≥1) FALSIFIED — 0/34 in every mode. DO-NOT-RE-ATTACK: level-1 ℤ₂/ℤ₃ module probing on this family.
- **Mal'tsev / few-subpowers branch CLOSED** (owner 2026-12-05): reproduces V26 Thm 5.1 content; Exact-One has only projections as polymorphisms (standard). Notes kept at `literature/Lagerkvist-Maltsev-fewsubpowers-notes-2026-12-05.md`; no new consequence recorded.
- `lean/T363_Nullity.lean`: never compiled (interrupted); overlaps V26 Thm 5.1 / standard linear algebra — not part of the record.
- **External dependency analysis (ChatGPT, owner-relayed 2026-12-05) — EXTERN, witnesses independently VERIFIED.** File `scratchpad/dep/in.json` (sha256 952f780e60abdad5…, 3 764 142 B; its `input_sha256` = our export `checks/export/pnp001-sac-counterexamples-34-2026-12-05.min.json`). Our verifier `checks/t316/src/bin/depcheck.rs` (sha 5f594839d8474c0c, shares no code with the producer, ground truth = our clause lists): **68/68 contradiction witnesses VERIFIED** — each selected variable lies in its clause, the XOR of the listed parity rows equals exactly the selected set with RHS 1 (odd row count), and the set is an inclusion-minimal circuit (rank |C|−1 mod row space). Sizes 5…37, median 15. Controls: dropped parity row and foreign variable both rejected. Example r13-n300-m195-13 order-5 witness = {7,19,24,26,62,74,121,133,161} as relayed. NOT verified by us: the counts (order-3/5 circuits, ranks, deficits) and the claim that the order-3/5 relaxations are SAT.
- **Odd-circuit law (BEWIESEN, short):** for 3-uniform positive instances 1 ∈ {Ax=1}; a choice "x_v=0" is g_v·z=1 in x=1+Gz; a dependency Σ_C g_v=0 is contradictory iff |C| odd (after V26 Thm 5.1 rank-one eliminations: iff Σ_C rhs = 1). Equivalently **F SAT ⇔ ∃ S hitting every clause with 1 ∈ colspan_F₂(A_{[n]∖S})** (zeros of a solution give S; conversely parity + a zero per clause = weight 1). This is an exact restatement of T362's selection problem in binary-matroid form — NP-complete, **no complexity progress** (owner and ChatGPT concur).
- **Quadratic-coefficient extraction (Google proposal, evaluated by ChatGPT; owner-relayed 2026-12-05) — EXTERN.** Claim: with q_i = Q_i + L_i + c_i, h = dim span{q_i}, h₂ = dim span{Q_i}, the affine equations obtainable by constant combinations form a space of dim exactly h − h₂ (kernel of the projection span{q} → span{Q}: correct linear algebra). Reported: 34/34 instances, 0 constant refutations, 32 with d_aff = 0, 2 with d_aff = 1, no further equations after substitution — counts NOT verified by us. The two equations ARE verified against our export: `r13-n600-m390-13-unl` clauses #161 {102,264,588}, #180 {115,469,588}, #335 {303,582,588}, #159 {102,115,303} force x₅₈₈ = 0; `r13-n600-m390-17-unl` clauses #48, #102, #182, #47 force x₁₁₇ = 0 (setting the hub to 1 zeroes all three other variables of a fourth clause). Both are SAC₁ failed literals, so nothing new over SAC. Degree-2 Polynomial Calculus as a whole is NOT evaluated by this.
- **Exact matroid reformulation (BEWIESEN, short; interface found by ChatGPT):** y = 1 + x gives Hy = 0 (rows have weight 3), i.e. y is a cycle of the binary matroid M[H]. With weights w_v = number of occurrences of v, w(y) = Σ_j |y ∩ C_j| ≤ 2m, and every cycle meets each clause in 0 or 2 variables. So **F SAT ⇔ the maximum-weight cycle of M[H] has weight 2m**. Barahona–Grötschel 1986 (JCTB 40, doi 10.1016/0095-8956(86)90063-8; EXTERN, not read): max-weight cycle is polynomial for binary matroids with no F₇*, R₁₀ or M*(K₅) minor. That gives a tractable SUBCLASS only. Whether our instances (or constructive pieces of them) avoid these minors is OFFEN and untested. In general the problem stays NP-hard (it includes max-cut via cographic matroids), so this is no universality claim.
- **Low-rank forms in span Q (ChatGPT §7) — OFFEN, with literature boundary.** Seeking q ∈ span Q with q = uv + 1 (⇒ u = v = 1) is a rank-constrained search in a linear space of alternating matrices, i.e. MinRank. MinRank is NP-complete in general (Buss–Frandsen–Shallit; from memory, not read). For fixed target rank r with k ≤ n matrices, the Kipnis–Shamir kernel guessing costs ~q^{r⌈k/n⌉}, randomized; from memory, unverified. Additional condition: the linear part must lie in span{u,v}, otherwise there is only one equation. Every q_j = ℓ_j k_j already has rank ≤ 2, and rank-2 combinations arise from shared factors (ℓk₁ + ℓk₂ = ℓ(k₁+k₂)); this is exactly the T362/pivot structure. Before any implementation: check the Proofbook for phase compression (V26 Thm 6.2 / T346) and check MinRank for fixed r deterministically.
- Google errors per ChatGPT checked by us: alternating matrices over F₂ have even rank ✓; (y₁+1)(y₂+1) = 0 removes exactly 1/4 ✓; regular ≠ tractable optimisation (max-cut on graphic/cographic) ✓. Hybrid Macaulay with z ≡ direct Macaulay on Hx = 1, x_a x_b = 0: plausible (x = x₀ + Gz is a bijective parametrisation of the affine space), not checked line by line.

## 15. Factor selection: composition theorem (V26 Thm 5.1/7.1, T269.4/T361, T360, T362) — 2026-12-05

Setting: S = affine hull after V26 Thm 5.1 propagation; active defects j with q_j = f_{e0}·f_{e1} (two option equations e0, e1, each "satisfy the defect by this factor"). Tool `checks/t316/src/bin/factorsel.rs`.

- **Lemma E (BEWIESEN, Lean `T363S.lemmaE`, `lean/T363_Select.lean`, rc=0, no sorry).** If S is consistent and the new rows are independent modulo row(S), then S plus those rows is consistent for every right-hand side.
- **Theorem 15.2 (Rado core reduction, BEWIESEN by hand, self-certified at runtime by `factorsel` asserts).** Take a maximum independent transversal in (partition matroid of the defects) × (linear matroid of the options mod S). Let S* be the defects reached in the final exchange graph. Then rank(V_{S*} mod S) = |S*| − δ, and the rest R has an independent transversal modulo S + span V_{S*}. Hence SAT(F) ⇔ SAT(core S*); the rest is reconstructed by one Gaussian solve (Lemma E). For δ = 0, F is SAT in polynomial time.
- **Composition (BEWIESEN).** FORCING (T360) → INDEPENDENCE (15.2) → COMMITTING (T269.4 descent per V26-7.1 block of the core) is sound; it runs in polynomial time for a fixed Bonferroni order K. It decides F whenever δ = 0, or every core block has φ_K > 0. Otherwise it stalls (not an UNSAT certificate, not a lower bound).

## 16. The missing implication is hull-exactness; selection itself is free (2026-12-05)

**16.1 Phase-cancellation closure (BEWIESEN sound; poly).** Restrict each q_j to S, as a polynomial in the free coordinates z of S. Every combination Σλ_j q_j whose quadratic part cancels is an affine function that vanishes on Sol, so add it to S; the constant 1 is a refutation. The space of such combinations has dimension h − h₂ (V26 Thm 6.2's Q; cf. the §14 ledger). `Cl` denotes the fixpoint of {Thm 5.1 propagation, this extraction}, used inside FORCING as well (`factorsel`, `PHASE=1`).
- This is strictly stronger than Thm 5.1 plus forcing. Example: q₁ = xy and q₂ = (1+x)(1+y) give q₁ + q₂ = 1 + x + y, i.e. x + y = 1, while forcing on either factor refutes nothing.
- Selftest (600 brute-force instances, n ≤ 18): SAT stalls drop from 94 to 75, 396 equations are extracted, and there are no unsound answers. The first identical-looking run was VOID: a stale binary was used because cargo is not on PATH.

**16.2 Affine barrier (BEWIESEN, Lean `T363S.affine_barrier`).** An affine equation that holds on all solutions holds on aff(Sol). Hence every sound rule that only adds affine equations is stationary once S = aff(Sol). This covers Thm 5.1 propagation, forcing, phase cancellation, and the low-rank forms uv + 1 (which give u = v = 1; Lean `rank2_one`).
- Measured, with a pre-registered prediction that was FALSIFIED (I had predicted the opposite): on 74 of the 75 residual SAT stalls, dim Cl = dim aff(Sol) exactly; the gap is 0 (scratch `fs/affgap.out`).
- So at the remaining stalls no inference of the low-rank kind can progress. **The low-rank phase direction is closed for this gap (DO-NOT-RE-ATTACK at hull-exact stalls).** The only remaining rank-2 type is uv + u = 0, which merely re-expresses a 2-option defect (Lean `rank2_defect`).

**16.3 Free commitment (BEWIESEN, Lean `T363S.free_commit`).** If every solution satisfies option 0 or option 1, and option 1 is not implied on aff(Sol), then option 0 contains a solution.
- At a hull-exact closure (S = aff(Sol)), no option of an active codim-2 defect is implied, since it would otherwise be Half/Empty. Therefore **every** single commitment preserves satisfiability, and no selection rule is needed.

**16.4 Corollary (exact location of the gap; BEWIESEN from 16.2/16.3).** COMMIT := run Cl and the composition; on a stall, add option 0 of a stalled defect and recurse. This takes at most n commitments, each in polynomial time; only verified witnesses are accepted, and failed branches return Stall, never UNSAT. It decides F correctly whenever Cl is hull-exact on F and on every committed restriction along the chain. For UNSAT F, hull-exact means Cl derives 0 = 1.
- Hence a polynomial, globally consistent factor selection without enumeration follows from, and reduces to, **hull-exactness of Cl on the class "positive 1-in-3 + affine side constraints"**. Selection adds no difficulty beyond computing aff(Sol).
- Conversely, computing aff(Sol) on that class decides SAT: aff(∅) = ∅. So the missing implication is not a lemma-sized gap. It is SAT itself, in inference form. This is an exact reformulation and NOT a complexity advance; it has the same status as the odd-circuit law in §14.
- Demonstrated non-hull-exactness: the 34 SAC counterexamples, e.g. `r13-n300-m195-13`. With and without PHASE: forced = 0, δ = 138, one core block of 184 defects with span rank 46. Sol = ∅ but Cl ≠ ∅.

## 17. The u·v-membership operator (owner 2026-12-05): exact position relative to V26 / T360–T363

**Op(u).** Fix an affine form u on S. Decide whether ∃ an affine v such that 1 + u·v ∈ Q|_S = span{q_j|_S}. For fixed u, the map v ↦ u·v is linear on multilinear functions on S, so this is one linear system in (v, λ). It is deterministic and polynomial; it needs neither general MinRank nor enumeration of the phase space. If Op(u) fires, every solution has u = v = 1 (Lean `T363S.uv_forces`, rc=0).
- Owner's MinRank encoding: M = [[1, xᵀ], [x, Y]] has rank 1 ⇔ Y = xxᵀ, and the alternating embedding doubles the rank. So general affine MinRank is NP-hard for fixed target rank 2. The general MinRank route is CLOSED; this implies no lower bound for our Q.

**Theorem 17.1 (Op is exactly one-round phase forcing on a literal; BEWIESEN).** Op(u) fires ⇔ the first phase-cancellation round (§16.1) refutes the branch S ∧ {u = 0}.
- (⇒) On {u = 0}, the same combination equals the constant 1 (Lean `T363S.uv_branch_const`). Its restriction has quadratic part 0 and constant 1, by uniqueness of the multilinear representation on S ∧ {u = 0}. Defects that become inactive on the branch vanish identically and drop out.
- (⇐) Suppose g = Σλ_j q_j − 1 vanishes on S ∧ {u = 0}. Take u as a coordinate z₁ (u is non-constant on S). Multilinearity gives g = z₁·∂g/∂z₁ + g|_{z₁=0} = u·w with w = ∂g/∂z₁ of degree ≤ deg g − 1 ≤ 1, i.e. affine. So v := w.
- Consequences:
  - For the factor directions u = f_e (hypothesis "option e holds"), Op ⊆ the existing T360 forcing with the Cl oracle (`PHASE=1`). Here it is **not** stronger.
  - The new part is the complement directions u = f_e + 1 (hypothesis "option e fails"). On that branch V26-5.1 propagation adds the other option, so the branch is S ∧ {f_e = 1, f_{e'} = 0}. This is strictly smaller than the branch "e' holds" that forcing tests, and therefore potentially strictly stronger. Implemented as `FORCE2=1` (`factorsel`), using the full Cl rather than one round, which is ⊇ Op.

**Theorem 17.2 (compression of the admissible directions; BEWIESEN from `uv_forces` + `affine_barrier`).** Let U = {u : Op(u) or Cl-forcing on {u = 0} fires}. Then every u ∈ U satisfies u ≡ 1 on aff(Sol). Modulo the equations already in S, U therefore lies in an affine space of dimension g = dim S − dim aff(Sol) (the hull gap).
- At a hull-exact S, U contains only directions already constant on S. This matches §16: no new information there, and commitment is free.
- Producing U constructively in full means computing aff(Sol), which is the hull problem of §16.4. No constructive compression stronger than "test the literal set we can afford" follows from the existing results. The literal set ±f_e (2 per option) is polynomial and is exactly what FORCE2 tests.

**Evidence (pre-registered in scratch `fs/PRED-phase.txt`).**
- Selftest with PHASE+FORCE2: forcing2 = 0 fires, outcomes unchanged (75 stalls without COMMIT, 0 with COMMIT). This is consistent with 17.2: these stalls are hull-exact.
- Non-hull-exact SAT instance `r13-n150-m97-17` (DPLL-SAT): PHASE+COMMIT gives **Stall**; adding FORCE2 gives **Sat** (verified witness) with 38 forcing2 steps, 1.5 s. The prediction was P = 0.25, and it happened. So the complement-direction operator strictly strengthens the forcing-plus-commit procedure on a real instance.
- Further targets: see the entries below.

## 18. Affine retractions: safe commitment and degree-preserving elimination (owner 2026-12-05; Aranda-Corral et al. 2009 / Järvisalo–Biere 2010 EXTERN, not read)

Proofbook/theory check before implementation:
- `proofbook.jsonl` (Nov 27 snapshot): "retract" 126 hits, all in the claim-retraction sense; "autark" 0; "model reconstruction" 0; "Boolean derivative" 0.
- theory/: no affine retraction, no blocked-clause notion.
- Provenance: the affine retraction certificate below has no prior work in our corpus. BCE and conservative retractions are EXTERN; their sources were not read by me.

**18.1 Identity (BEWIESEN, Lean `T363S.retract_identity`, by `decide`).** Setting: R(z) = z + ℓ(z)·d with a·d = 1, α_j = a_j·d, β_j = b_j·d. Then q_j(Rz) = q_j(z) + ℓ(z)·r_j(z), where r_j = α_j k_j + β_j ℓ_j + α_jβ_j. This is the owner's formula, confirmed. For fixed (α_j, β_j), **r_j is affine**.

**18.2 Safe-commitment certificate (BEWIESEN, Lean `retract_safe`, `retract_commit`).** If every r_j vanishes on Sol ∩ {ℓ = 1}, then R maps Sol into Sol ∩ {ℓ = 0}. Hence committing ℓ = 0 preserves satisfiability (SAT(F) ⇔ SAT(F ∧ ℓ = 0)), and witnesses are reconstructed by the identity map.

Decidable sufficient test, polynomial, one Gaussian system (`factorsel` `retract`, env `RETRACT=1`):
1. Compute S₁ = Cl(S ∧ {ℓ = 1}). This contains Sol ∩ {ℓ = 1}; if S₁ is refuted, the commitment is trivially safe (this is FORCE2).
2. Per defect, the admissible pairs (α_j, β_j) are (0,0) plus those for which r_j ∈ {k_j, ℓ_j, k_j + ℓ_j + 1} is implied on S₁. Keep a linear subset of these:
   - none implied → α = β = 0;
   - only k_j → β = 0;
   - only ℓ_j → α = 0;
   - only k_j + ℓ_j + 1 → α = β;
   - two implied → the corresponding single linear row.
3. Solve for d in dir(S) with a·d = 1.

Factor preservation is not required, only that the zero products survive (owner's relaxation). Certified commitments are equisatisfiable steps. Therefore **an UNSAT derived after certified commitments only is a sound UNSAT of F**; uncertified (blind) commitments still yield only Stall.

**18.3 Complexity control of existential elimination (BEWIESEN, short).** If a certificate d exists for ℓ, then the projection along d satisfies π_d(Sol) = π_d(Sol ∩ {ℓ = 0}), because Rz − z ∈ span d and R(Sol) ⊆ Sol ∩ {ℓ = 0}. π_d is bijective on {ℓ = 0} because a·d = 1. So existential elimination of this coordinate **equals restriction to a hyperplane**: each q_j stays a product of two affine forms, no degree growth occurs, and the effective dimension drops by 1.
- Owner's degree-growth example, (p+x)(p+y) = 0 and (1+p)z = 0 with ℓ = p and d = e_p: r₂ = z is not implied on {p = 1}, where z is free. So no certificate exists, consistent with the growth to degree 3 under Aranda-Corral-type projection.
- Certified directions are thus exactly the safe, degree-preserving eliminations (a sufficient condition). Composition of certified retractions is certified, since commitments are sequential.

**18.4 BCE relation (OFFEN).** With d = e_v (flip one variable) and S₁ = S ∧ {ℓ = 1} without closure, the test is a literal-flip repair, analogous to BCE's model reconstruction. Whether it coincides exactly with clause-level blocking (all resolvents tautological) on the 1-in-3 CNF is not proven.

**18.5 Evidence (predictions pre-registered in scratch `fs/PRED-phase.txt`).**
- Selftest with PHASE+RETRACT, no blind commit: 0 unsound; 46 certified commits; SAT stalls 75 → 59. The prediction of ≥ 50 solved was FALSIFIED: the linear certificate is strictly weaker than "commitment is free" at hull-exact points (§16.3), which shows it is only sufficient.
- `r13-n150-m97-17`: RETRACT alone gives Stall (FORCE2 is what solves it, §17).
- `r13-n300-m195-13` with PHASE+RETRACT (no FORCE2): **UNSAT reached after certified commitments only**, so sound by 18.2. It is also refuted by PHASE+FORCE2 (§17). `retract()` treats "branch ℓ=1 refuted" as a trivial certificate, so this run does not isolate the d-certificate from the FORCE2 effect. Both targets that are SAT but not hull-exact stall under RETRACT alone.
- Soundness controls for the FORCE2 path, which brute force never exercised:
  - C2: planted n = 40/60/100, 30 instances, 69 FORCE2 steps, all verified Sat.
  - C1: DPLL-SAT r13 n150/n300 with PHASE+FORCE2+COMMIT: 15/15 completed runs verified Sat, 0 Unsat; the rest still running.
  - C3: the 34 with FORCE2 — pending.
  - Until C1 and C3 complete, "#13 refuted" is CONFIRMED only as a sound-by-construction run (the label is independently UNSAT by DPLL + treecheck MUS); the method's soundness rests on the Lean lemmas plus C1/C2.

## 19. Discarding solution information (owner question 2026-12-05)

**19.1 Exact one-variable elimination (BEWIESEN, Lean `T363E.elim_exact`, `lean/T363_Elim.lean`, rc=0).** For q_i = b_i + p·c_i: ∃p with all q_i = 0 ⇔ b_i(1 + c_i) = 0 for all i, and b_i c_j + b_j c_i = 0 for all i, j. The owner's formula is confirmed; the result is cubic, and m² equations appear per step. Greve et al. 2019: EXTERN, not read (owner reports degree +1 per eliminated variable).

**19.2 Which results allow discarding solutions without knowing any?**
- **(a) Isolation, Valiant–Vazirani 1986 (EXTERN, from memory, not read).** Adding k random affine equations over F₂ — exactly our side-constraint language S — leaves exactly one solution with probability ≥ 1/8 for a suitable k ∈ {2,…,n+1}. So almost all solutions can be destroyed while existence survives with polynomial probability. It is randomized; deterministic isolation is known only for special classes.
- **(b) Certified redundancy: RAT / SPR / PR (Heule–Kiesl–Biere 2017, satisfaction-driven clause learning; EXTERN, from memory, not read).** Adding a constraint C is safe when a witness assignment repairs every solution that violates C. This is deterministic, and it progresses after the fixpoint of equivalence-preserving reasoning. **§18 is the affine instance**: witness map R = z + ℓ·d, with the Cl oracle in place of unit propagation. Deciding PR-membership in general is NP-hard (EXTERN), so only fragments are polynomial; §18's linear certificate is such a fragment.
- **(c) Symmetry breaking (lex-leader):** keep one representative per orbit. It needs a known symmetry group; random instances have trivial groups in general.
- **(d) §16.3 free commitment:** at a hull-exact Cl, every single commitment is safe.

**19.3 Theorem (destruction of multiplicity does not remove the difficulty; BEWIESEN given 19.2(a), EXTERN).** Consider the class C = positive 1-in-3 with affine side constraints, which is closed under adding affine equations. Suppose some deterministic polynomial algorithm A finds a witness for every C-instance that has exactly one solution. Then NP ⊆ RP. Proof: for F ∈ C, add VV-random affine equations, run A, verify the output, and repeat polynomially often. **Corollary:** a solution-discarding procedure that reaches uniqueness without any solving power leaves a residual problem that is as hard as SAT under randomized reductions. Any gain must therefore come from the destruction step itself constructing information, as a certified step in the §18 sense — not from having fewer solutions.

**19.4 Consequence for the programme (status OFFEN; nothing new is assumed).** Of the four mechanisms, only (b) and (d) act deterministically past the Cl fixpoint. (d) needs hull-exactness, which is the §16.4 gap. (b) needs the certificate to exist. For the affine fragment it is polynomially decidable, but it is only sufficient: in the selftest, 59 hull-exact SAT stalls had no linear certificate although every commitment is safe there.

The precise next object is therefore the **completeness question for affine-witness redundancy**: for which classes does a Cl-fixpoint SAT instance always admit a certified affine retraction? A counterexample family would show the fragment is incomplete. A proof would give a deterministic, isolation-free route for that class. Neither is claimed here.

## 20. Repair directions, conditional autarkies, and the self-reduction of certificate search (owner 2026-12-05)

Source read via fetch agent: Bonacina, Bonet, Kolokolova, Lauria, "Conditional Autarkies: Hard Formulas Made Easy", SAT 2026, LIPIcs 377, 8:1–8:18 (HTML text read up to the proof of Thm 3.2; the remainder unverified).
- Def. 2.3: α → β is a conditional autarky if β is an autarky for φ|α. By Lemma 2.5 (from Kiesl et al.), adding ¬α ∨ β is equisatisfiable (set-blocked, ⊆ PR⁻).
- They give polynomial SBC⁻ refutations of PHP-matching (O(n³)), counting mod 3 (O(n⁷)), grid matching and the mutilated chessboard (O(n³)), and relativized PHP.
- **No algorithm for finding conditional autarkies is given** ("finding redundant clauses ... requires a SAT solver to call itself").

**20.1 ker(H) repair at clause level (BEWIESEN, Lean `T363R.flip_two`).** For d ∈ ker H, every clause meets supp d in 0 or 2 variables. Flipping the two variables of an exact-one clause keeps it exact-one ⇔ its third variable is 0. So x ↦ x + d is an involution of Sol ∩ Z_d, where Z_d = {x_c = 0 for the third variable c of every touched clause}.
- This is the special case of §18 with ℓ = x_v and d ∈ dir(S) ⊆ ker H. §18 is weaker in its demands: it requires the condition only on Sol ∩ {ℓ = 1}, and only for active defects (inactive ones vanish on S).

**20.2 Case-split (conditional) retraction (BEWIESEN, Lean `T363R.split_commit`).** Let γ be an affine literal. If each branch S ∧ γ and S ∧ ¬γ has a §18 certificate for ℓ, with d in that branch's direction space, then committing ℓ = 0 is safe. This is the affine form of a conditional autarky: each condition carries its own repair direction. Implemented as `CSPLIT=1`; γ ranges over the option literals.

**20.3 Theorem (certificate search is again factor selection; BEWIESEN).** For fixed ℓ (and exact branch information), each defect's admissible set A_j ⊆ F₂² of pairs (α_j, β_j) = (a_j·d, b_j·d) contains (0,0) and has size ≤ 3. Size 4 would need k_j ≡ ℓ_j ≡ 0 and k_j + ℓ_j + 1 ≡ 0 on the branch, which is impossible.
- Size 1 or 2 gives linear rows. Size 3 gives a **product-zero constraint between two linear forms of d**.
- Hence an affine retraction for ℓ exists ⇔ the system {a·d = 1, linear rows, products = 0} is solvable in the direction space. This is the same class as the original residual (T362 / odd-circuit form).
- **Retraction does not escape the difficulty; it relocates it into direction space.** Progress occurs exactly when the meta-instance is easy. `factorsel` now solves the meta-instance by greedy choice with a consistency check: sound, not complete.

**20.4 Do all operators block simultaneously? (BEWIESEN by certified finite computation, n ≤ 18).** The chain of certified commitments in the selftest reaches a residual with exactly 6 solutions (bitmasks 146, 4368, 8770, 12384, 17568, 18176) and hull dimension 4. Exhaustive search finds **no single-direction affine retraction for any affine ℓ**; scratch `fs/greedy.out`; the reproduction is the `ORACLE=1` selftest. So the single-direction affine family is incomplete: there is a concrete residual where forcing, phase cancellation, FORCE2 and every single affine retraction all block at once.
- Case split (20.2) resolves the selftest. All 600 instances are decided by certified commitments only (no blind commit): 442 SAT, 158 UNSAT, 0 unsound.
- Progression of the selftest stalls (pre-registered predictions in scratch `fs/PRED-phase.txt`):
  - linear certificate, option candidates: 75 → 59;
  - all variable literals as candidates: 58;
  - greedy choice for the NAND-type sets: **1**;
  - plus case split: **0**.
- Diagnosis (exact oracle at stalls): with the linear subset, 57/58 residual stalls had an exact retraction that the test missed. The loss was the NAND-type admissible sets, as 20.3 predicts.

**20.5 What a guarantee would mean (BEWIESEN, standard).** Suppose for every residual of class C with dim S ≥ 1 a certified commitment could be found in polynomial time. Then at most n equisatisfiable steps reach a point, which is verified, so SAT ∈ P. For UNSAT inputs, the certificates would form a polynomial-size proof system for unsatisfiability. Hence a general guarantee is equivalent in strength to P = NP. It is not claimed. 20.4 shows the single-direction family cannot provide it. Whether multi-direction or conditional families of bounded depth do is OFFEN.
- **20.6 Evidence beyond the selftest.**
  - Certified commitments only (PHASE+FORCE2+RETRACT+ALLV, no blind commit), DPLL-SAT r13 n150: **11/12 verified Sat**, 1 Stall (`m97-2`), 0 Unsat. The prediction ≥ 10 was confirmed.
  - C1 (FORCE2 with blind commit, n150/n300 DPLL-SAT): 18/18 verified Sat, 0 Unsat.
  - C3 (FORCE2, the 34 UNSAT SAC counterexamples, timeout 600 s; run stopped by the host for low memory at `n600-m420-15`, 19 of 34 processed): **8 refuted** (all 3 n300; n600 `m390-6`, `-11`, `-13`, `m420-12`, `-14`), **7 stall** (`m390-3`, `-7`, `-9`, `-14`, `-17`, `-18`, `m420-0`), **4 timeout** (`m390-8`, `-10`, `-12`, `-15`), 15 not run. No unsound result.
  - Every refutation is by forcing, i.e. sound by construction (Lean `uv_forces`, `uv_branch_const`, `affine_barrier`). The labels are independently UNSAT (DPLL; treecheck MUS for the n300 instances).

## 21. From the V26 §6.4–6.5 amplitude to evaluation: the rank filtration of the phase space (owner 2026-12-05)

Original text read: V26 §6.2 (Thm 6.2 and its proof), §6.4 (Prop 6.4), §6.5 (Prop 6.5, Lemma 6.5a, comparison paragraph); T346/T347 "Proved" and "Precise obstruction"; T356 §2 and §5; T357 §4; T344 §5.
The rule "no hardness from representation size, linear parameters or stalled operators" applies throughout. Nothing below infers hardness.

**21.1 The transition already exists as an identity (ZITAT, own V26).**
- Prop 6.5 states ⟨0|U|0⟩ = #F/2^d.
- Expanding over s gives exactly Thm 6.2: #F = 2^{d−ρ−h} Σ_{s∈F₂^h} G(q_s), where q_s = Σ s_j q_j and G(q) = Σ_t (−1)^{q(t)}.
- Each G(q) is evaluated in polynomial time (proof of Thm 6.2): G = ±2^{ρ−r/2} or 0, where r is the rank of the polar form B_q.
- T346 §obstruction 3 records the same fact in the colouring setting: the rank generating function *is* the count.
- **So no identity is missing between the quantum representation and exact evaluation.** What is missing is a polynomial evaluation of the sign or positivity of a sum over 2^h elements.
- The phase is linear in s and quadratic in t. Its circuit has CCZ gates only because of the s·(quadratic) terms, which is why it is not a stabilizer circuit (V26 l. 893).
- The derivation planned at the start of this section was exactly this identity and is **not new**. It is withdrawn as a contribution.

**21.2 Rank-0 layer = phase cancellation, exactly (BEWIESEN, Lean `T363Q.sub_char`, `T363Q.coset_sum`, rc=0, no sorry).**
- Let Q₀ = {q ∈ Q : B_q = 0}, the affine members of Q. This is a subspace, because B is linear in q.
- Let Z = {t : a(t) = 0 for all a ∈ Q₀}. Then Σ_{a∈Q₀} G(q+a) = |Q₀|·Σ_{t∈Z} (−1)^{q(t)}.
- Hence **#Sol = |Q/Q₀|^{−1} Σ_{[q]∈Q/Q₀} G_Z(q|_Z)**.
- If 1 ∈ Q₀, then Z = ∅ and the sum is 0. This is the Fano certificate Σ_{j=1}^7 q_j ≡ 1 (the owner's point): a rank-0 element that cancels G(0) against G(1) = −G(0).
- Restricting to Z can create new affine members. Iterating the quotient is the closure Cl of §16, and its fixpoint is the hull S.
- Thus phase cancellation computes the exact quotient of the s-register by its rank-0 subgroup. No information is lost and none is approximated.
- In circuit terms: the Hadamard/sum over the s-directions in Q₀ collapses deterministically, so that part of Prop 6.5 needs no amplitude amplification.

**21.3 Theorem (rank ≤ 2 phase spaces are decided in polynomial time; BEWIESEN in prose, Rust control `rank2`).**
Let S be an affine subspace and V = {B_q : q ∈ Q|_S} the space of polar forms on dir(S). Suppose every element of V has rank ≤ 2. Then:
- (a) Either all images Im B (B ∈ V, B ≠ 0) contain a common nonzero vector u, or all lie in one 3-dimensional space W.
- (b) The system is decided, with a witness, by at most 2 (case (i)) or 8 (case (ii)) affine linear systems.
- (c) The condition "all of V has rank ≤ 2" is checkable in polynomial time from a basis. It holds iff every basis element has rank ≤ 2 and (∩ Im B_i ≠ 0 or dim Σ Im B_i ≤ 3).

*Proof.*
1. **Lemma 1.** If a∧b and c∧d are nonzero and their sum has rank ≤ 2, then span(a,b) ∩ span(c,d) ≠ 0. Otherwise a, b, c, d are independent and the sum has rank 4.
2. **Lemma 2.** Planes that pairwise meet nontrivially all contain a common line or all lie in one 3-space.
   - Take distinct P₁, P₂ with P₁ ∩ P₂ = ⟨u⟩ and W = P₁ + P₂.
   - A plane P ∌ u meets P₁ and P₂ in distinct vectors outside ⟨u⟩, so P ⊆ W.
   - If P₃ ∌ u and P₄ ⊄ W, then P₃ ∩ P₄ ⊆ W ∩ P₄ = ⟨u⟩, which contradicts u ∉ P₃.
   - Both lemmas hold over every field. For rank-2 forms, Im B is the plane of the bivector, so (a) follows.
3. **Step (b).** Over F₂, a quadratic Boolean function with zero polar form is affine (it has no t_i t_j monomial). So in case (i), q = u·x_q + λ_q.
   - Fixing u ∈ {0,1} makes every q affine.
   - In case (ii), q is a quadratic polynomial in the three linear forms spanning W, plus an affine part. Fixing those three forms makes every q affine.
4. **Step (c).** The direction ⇐ holds because both configurations are closed under sums and keep rank ≤ 2 (Λ²W with dim W = 3 has rank ≤ 2). The direction ⇒ is (a). ∎

Control: `checks/t316/src/bin/rank2.rs`, pre-registered in `fs/PRED-phase.txt`.
- Scope: every space spanned by up to 3 forms on F₂⁴ (43,680 spaces, 1,610 of rank ≤ 2), and every pair on F₂⁵ (523,776 spaces, 3,410).
- Result: 0 classification violations and 0 converse violations, as predicted.
- 200k pseudo-random triples on F₂⁵/F₂⁶ are a weak control: only 67 and 0 of them are low-rank spaces.

**21.4 The rank filtration aligns the existing operators (BEWIESEN as a correspondence, using §16–§18 and 21.2/21.3).**

| layer of Q\|_S | element shape | solution constraint | operator that computes it |
|---|---|---|---|
| rank 0 | affine a | a = 0 | PHASE / Cl (§16), exact quotient (21.2) |
| rank 2, λ = 1 | 1 + u·v | u = v = 1 | Op(u) (§17); single-round FORCE2 with u = option literal |
| rank 2, λ ∈ span{1,u,v} | u·v + λ | 2-clause between affine forms (the defect type of Thm 5.1) | generators and derived defects; T363 factor selection |
| rank 2, λ ∉ span{1,u,v} | u·v + λ | λ = u·v, an AND definition | not used by any current operator |
| all of V rank ≤ 2 | 21.3 (i)/(ii) | ≤ 8 linear systems | **new**: decided completely |
| rank ≥ 4 present | two defects with disjoint factor planes | — | §18 retraction / §20 case split (partial, 20.4) |

- Affine retraction along a certified d (§18) is a restriction to a hyperplane. It can only lower ranks, and it moves elements down the filtration.
- Elimination then continues in the lower layers without degree growth (§18).

**21.5 Do the existing proofs compose into a general construction? No, and the gap is now one statement.**
- Composition is sound: 21.2 is exact, §18/§20 commits are equisatisfiable, and 21.3 is complete on its class.
- It is complete exactly when the certified restrictions drive V below rank 4, i.e. into the class of 21.3.
- **Missing implication (MI-21).** For every hull-closed (S, Q|_S) whose polar space V contains an element of rank ≥ 4, there is a polynomially findable, equisatisfiable affine restriction (certified retraction or case split) that strictly lowers a well-founded rank measure of V. Examples: the number of planes outside a common star or 3-space, or max rank.
- 20.4 shows that one-direction retraction alone does not supply it. With case splits the selftest is fully resolved, but that is finite evidence (n ≤ 18), not MI-21.
- By 20.5, MI-21 with polynomial bounds would place the class in P. No claim of P = NP is made in either direction.
- A bounded-branching variant (**H-21, BEWIESEN 2026-12-05, see 21.6**; earlier status: OFFEN): if all of V has rank ≤ 2k, then some g(k) linear forms make Q|_S affine after fixing. For k = 1, g ≤ 3 by 21.3.
  - If H-21 holds, the cost is 2^{g(k)}·poly. That is polynomial only for bounded k, and does not by itself give MI-21.
  - Literature on bounded-rank matrix spaces (Atkinson–Lloyd type) is EXTERN and not read; field-size conditions over F₂ are unknown to me.
  - Next probe: extend `rank2.rs` to k = 2 on F₂⁵/F₂⁶. Enumerate spaces with all ranks ≤ 4 and compute the minimal number of linear forms whose fixing makes all forms vanish on the remaining subspace.

## 22. Reverse direction: refuted necessity claims and the mechanism that bypassed each (owner 2026-12-05)

Coverage, stated honestly:
- Read: T65 (audit of the 32 Proofbook REFUTATION rows, 2026-11-28), T189 §(2), T272 §8, V26 §6, T346 obstruction, T363 §§10–20, and the grep hits for refuted/necessary across `theory/*.md` (8 lines).
- Not read: the remaining Proofbook rows. Live graph dumps were not retried, per the provider safeguard.
- This is therefore a register of the refutations read, not of all 4,620 negative nodes.

| refuted necessity claim | source | bypassing mechanism | layer in 21.4 |
|---|---|---|---|
| exponential tensor / representation size ⇒ hardness (V0.14–V0.21) | owner, V26 Thm 6.2 | linear phase quotient: 2^m terms → 2^h, then → \|Q/Q₀\| (21.2) | rank 0 |
| width or phase parameters are necessary | T272 §8, V22 Thm 4.1 | exact counting in the extremal class independent of width | rank 0 / count |
| single-valued projected value necessary for soundness | T189 (2) | set-valued witnesses; sufficiency only | case split (§20.2) |
| survivors sign-free after one cancellation round (seq 91) | T65 / T4 | iterated cancellation | iterated Cl (21.2) |
| non-port ⇒ superpolynomial (seq 947) | T65 | 2-SAT decided without port structure (implication graph) | rank 2, 2-clauses |
| a single certified direction is needed for progress | T363 20.4 | case split with branch-local directions (conditional autarky) | rank ≥ 4 → lower |
| u·v operator stronger than forcing | T363 §17 | subsumed by forcing; complement directions (FORCE2) give the strength | rank 2, λ = 1 |
| one-step drop always (Lemma D1, seq 11359) | T65 | holds off the output gate | — (circuit side) |
| H-core recognition from Boolean encoding | T363 §10.3 | decode one-hot blocks first | encoding |

**Unification.** Every bypass in this register is one of three moves:
1. an exact quotient by a linear character subgroup (phase quotient, rank-0 quotient, iterated cancellation);
2. a restriction to an affine hyperplane or branch that lowers rank (retraction, case split, decoding);
3. a complete decision on a low-rank class (2-SAT, 21.3).

- These are exactly the three rows of 21.4, and the framework is: iterate (1) to a fixpoint, apply (2) while certificates exist, and finish with (3).
- Witness reconstruction: (1) is lossless; (2) only restricts (each commit equisatisfiable; the repair map R of §18 is needed in the proof, not at reconstruction), so a witness of the final restriction is a witness of the original; (3) returns that witness from at most 8 linear solves.
- **Whether the proofs compose into the general construction is exactly MI-21 (§21.5). Everything else composes.**

**21.6 Theorem H-21 (bounded-rank linearization; BEWIESEN, Lean `lean/T363_H21.lean`: `H21.h21`, `H21.h21_gf`; rc=0, no sorry, axioms propext/Classical.choice/Quot.sound).** Owner's route via extension fields.

Statement:
- Let V be an F₂-linear space of symmetric (in particular alternating) n×n forms with every rank ≤ 2k.
- Let s ≥ 1 with 2ks + 2 < 2^s.
- Then there is a subspace W ≤ F₂ⁿ of codimension ≤ g(k) = 2ks² that is totally isotropic for every C ∈ V.
- Consequence: fixing the ≤ g(k) linear forms that cut out W leaves q affine on every coset t₀ + W. This uses the polar identity q(t₀+u) = q(t₀) + q(u) + q(0) + B_q(t₀,u) (V26 §6.2) together with B_q|_{W×W} = 0.
- So Q|_S is decided by 2^{g(k)} affine linear systems, with witness.

Proof (each step is a Lean lemma):
1. **Rank over the extension** (`rank_sum_le`, `rank_smul_le'`, `rank_map_le`). Fix an F₂-basis β₁..β_s of F = GF(2^s).
   - Every element of V⊗F is Σ_i β_i·C_i with C_i ∈ V.
   - Rank does not grow under field extension, so its rank is ≤ 2ks.
2. **Maximal form.** Pick B ∈ V⊗F of maximal rank r ≤ 2ks. In Lean this uses finiteness of V⊗F.
   - Algorithmically: start from B = 0 and replace B by B + tC_j whenever some basis element C_j and some t ∈ F raise the rank.
   - The loop stops after ≤ 2ks + 1 rounds, each with h·2^s rank computations.
   - The stopping condition is exactly the hypothesis of step 3, per basis direction. Isotropy then extends to the span by bilinearity.
3. **Pencil lemma** (`pencil`, `block_iso`, `iso`). If rank(B + tC) ≤ rank B for all t ∈ F and |F| > r + 2, then y·C·x = 0 for all x ∈ ker B and y ∈ ker Bᵀ.
   - Mathlib `exists_rank_normal_form` puts B in the form [[I_r,0],[0,0]].
   - Border I_r by one zero-block row and one zero-block column. After factoring t out of the bordered row, the determinant of this (r+1)-minor is t·q(t), where q(0) = C₂₂(i,j) and deg q ≤ r + 1.
   - If C₂₂(i,j) ≠ 0, then q has a nonzero value at some t ≠ 0, because |F| − 1 > r + 1. That gives rank(B + tC) ≥ r + 1, a contradiction.
   - This is the owner's "order-two coefficient": in the principal (r+2)-minor = Pf², the same entry enters at order t² as C_ij².
4. **Descent** (`h21`). W = {x ∈ F₂ⁿ : B·x = 0}, the kernel of the F₂-linear map x ↦ Bx into range_F(B).
   - That range has F₂-dimension s·r ≤ 2ks² (`Module.finrank_mul_finrank`).
   - So codim W ≤ 2ks². Since B is symmetric, x, y ∈ W are in both kernels, and step 3 with injectivity of F₂ → F gives yᵀCx = 0.
5. **Choice of field** (`h21_gf`). Use GF(2^s) with |F| = 2^s and [F:F₂] = s.
   - Example values: k = 1 → s = 4, g = 32 (the elementary bound 21.3 gives 3); k = 2 → s = 5, g = 100. In general g(k) = O(k log² k).

**21.7 Sharper bound for our phase spaces (BEWIESEN, prose; Boolean step Lean `prod_affine`).** For Q spanned by products q_j = ℓ_j·k_j (V26 Thm 5.1):
- Choose greedily a maximal set J₀ of defects whose 2|J₀| factor directions are linearly independent. Let ν₀ = |J₀| and W₀ the span of those directions.
- Every other defect has a nonzero factor combination a·ℓ_j + b·k_j in W₀ (otherwise J₀ was not maximal).
- Fix the 2ν₀ forms of W₀ (2^{2ν₀} branches). Then ℓ_j or k_j is constant, or k_j = ℓ_j + c, and ℓ_j(ℓ_j + c) = (1+c)ℓ_j. So every defect is affine.
- Hence the system is decided by **4^{ν₀}** linear systems, and the bound is computable greedily in polynomial time. *(Sharpened to 3^{ν₀} in 21.9.)*
- Parameter equivalence: q_{J₀} ∈ Q has rank 2ν₀, so ν₀ ≤ k. The polar forms vanish on the annihilator of W₀ (codim 2ν₀), so k ≤ 2ν₀. Hence **ν₀ ≤ k ≤ 2ν₀**.
- For product-generated Q this gives g ≤ 2ν₀ ≤ 2k. Theorem 21.6 is the version for arbitrary linear spaces of forms.
- Comparison with V26 Thm 6.3 (φ^ρ): since 2ν₀ ≤ ρ, 4^{ν₀} is the better bound when ν₀ < 0.347ρ.
- Provenance: classical background is the theory of bounded-rank matrix spaces (Flanders, Atkinson–Lloyd: EXTERN, not read). No prior use of the ν₀ parameter was found in the parts of V26, T344, T346 or T363 that were read; the rest of the corpus was not searched.

**21.8 Connection to MI-21.** H-21 converts MI-21 from "reach rank ≤ 2" into a parametrized target:
- **MI-21′ (equivalent up to polynomial factors).** Certified restrictions (§18 retraction, §20 case split, 21.2 quotient) must drive ν₀ of Q|_S to O(log n). After that, 21.7 decides in 4^{ν₀}·poly = poly.
- ~~Each hyperplane restriction lowers every rank by ≤ 2, so k by ≤ 1 and ν₀ by ≤ 2. Reaching O(log n) from ν₀ therefore needs ≥ (ν₀ − O(log n))/2 certified restrictions. Polynomially many are allowed; the open part is still their existence and findability.~~ **Correction 2026-12-05 (§21.9):** "ν₀ by ≤ 2" was not proved for the greedy ν₀. The proved law is for the maximum packing: ν* drops by ≤ 1 per hyperplane (Lean `nu_contraction`). For ν₀ only ν₀(S′) ≥ (ν₀(S) − 1)/2 follows. The required number of commits is ≥ ν* − O(log n), each hitting the current core (21.10).
- In the s-sum of Thm 6.2: on each of the 2^{g} cosets of W, every element of Q has rank 0 (B_q|_{W×W} = 0). So the rank filtration of 21.4 collapses completely after conditioning on g linear forms.
- Bounded ν₀ is the exactly solvable class. **MI-21 remains OFFEN.** No hardness is inferred from large ν₀: "ν₀ = ω(log n) at the stalls" would be a parameter statement, not a lower bound.
- Next probe (a measurement, not an enumeration of H-21): ν₀ (greedy) at the factorsel stalls of the 34 SAC counterexamples and the n150 stall `m97-2`.
  - Pre-register: ν₀ ≥ 10 at every n300/n600 stall, P = 0.8.
  - If small ν₀ appears, 21.7 decides those stalls directly.

**21.9 3^ν, maximal vs maximum packings, monotonicity and contraction (BEWIESEN, Lean `lean/T363_Pack.lean`, rc=0, no sorry, standard axioms only).**
Setting: defects q_j = ℓ_j·k_j on S. A *packing* is a set J of defects whose 2|J| factor directions are linearly independent (`Indep`).

- **3^ν branching** (`linearize`, `allowed_card`, `branches_card`, `branch_decomp`).
  - On J₀ only the three values (ℓ_j, k_j) ∈ {00, 01, 10} are allowed; (1,1) violates q_j = 0.
  - Each of the 3^{|J₀|} branch values turns every other defect into an affine constraint, *exactly* (pointwise iff, `branch_decomp`).
  - Branches are disjoint, so this also counts: #Sol = Σ_branches #(affine system).
  - Combined with 21.7 (every non-packing defect has a factor combination in W₀): **decision and counting in 3^{ν₀}·poly** for any maximal packing.
  - Comparison with V26 φ^ρ (2ν₀ ≤ ρ): 3^{ν₀} is better iff ν₀ < 0.438ρ. In the worst case ν₀ = ρ/2 it is worse (1.732^ρ vs 1.618^ρ).
- **Maximal vs maximum** (`maximum_le_two_maximal`). ν₀ is any maximal (e.g. greedy) packing size; ν\* is the maximum (`nu`).
  - ν₀ ≤ ν\* ≤ 2ν₀. The upper bound is tight: P₀ = ⟨e₁,e₂⟩ blocks P₂ = ⟨e₁,e₃⟩ and P₃ = ⟨e₂,e₄⟩, which are independent of each other; this appeared 2,938 times in the search.
  - ν\* is a linear matroid parity optimum. Polynomial algorithms (Lovász; Gabow–Stallmann; Orlin) are **EXTERN, not read**, and are not used here. Branching needs only a maximal packing; the best one, a minimum maximal packing, is not computed.
- **Monotonicity** (`nu_mono`): for every linear map f, ν\*(f∘p) ≤ ν\*(p). Affine restriction never increases ν\*.
- **Contraction** (`nu_contraction`): if ker f lies on a line ⟨λ⟩ (one hyperplane restriction), then ν\*(p) ≤ ν\*(f∘p) + 1.
- **Core law** (`nu_drop_iff`): for λ ≠ 0 with ker f = ⟨λ⟩, ν\* drops ⇔ λ lies in the span of **every** maximum packing. The core is C\* := ∩_{J maximum} span(J).
- Pre-registered counterexample search (`checks/t316/src/bin/pack.rs`, 200k random systems, n = 4..8, m = 2..8, random hyperplane each):
  - A (ν₀ ≤ ν\* ≤ 2ν₀), B (3^{ν₀} count = brute-force count), C (contraction), D (core law): **0 violations each**, as predicted.
  - E (greedy ν₀ monotone under restriction, same order): I predicted violations (P = 0.6) and found **none**, neither in random search nor exhaustively. The exhaustive runs covered all ordered sequences of 3 or 4 planes in F₂⁴ (23.2M checks) and of 3 planes in F₂⁵ (115M checks).
  - E stays a **Vermutung, OFFEN**. My proof attempt fails because the span inclusion span(G′) ⊆ π(span G) is not invariant. Nothing below uses E.

**21.10 MI-21 constructively, with these laws.**
1. **Necessary condition for progress (BEWIESEN, core law).** A single certified commit ℓ = c lowers ν\* iff ℓ′ ∈ C\*, and then by exactly 1. MI-21′ therefore needs ≥ ν\* − O(log n) certified commits, each lying in the current core at its time.
   - Commits outside the core still cut dimension. By monotonicity they never increase ν\*, but they do not lower it.
2. **Cores can be trivial (BEWIESEN, Lean `trivial_core`).** For the three coordinate planes of F₂³, ν\* = 1 and C\* = 0: no single hyperplane lowers ν\*.
   - In the random search the core was trivial with ν\* > 0 in 32,054 of 200,000 systems (16%). This was an unregistered observation, not a test.
   - So "a single ν\*-lowering commit always exists" is **WIDERLEGT** as a strategy. Progress can require commits along two or more hyperplanes simultaneously, e.g. FORCE2/Op(u) forcing u = v = 1 (§17), or a §20 case split.
3. **Core test (constructive, given a ν\* oracle).** By the core law, ℓ′ ∈ C\* ⇔ ν\*(S ∩ {ℓ = c}) < ν\*(S). Candidate commit directions (option literals, retraction directions ℓ) can thus be screened for ν\*-progress before a §18 certificate is searched.
   - ν\* itself is a matroid parity optimum: polynomial only by EXTERN results. Without them, use the bounds ν₀ ≤ ν\* ≤ 2ν₀.
4. **What remains open (MI-21, OFFEN, sharpened).** For hull-closed residuals with ν\* = ω(log n), one needs a polynomially findable sequence of equisatisfiable restrictions (single or multi-hyperplane) lowering ν\* to O(log n).
   - By (1) and (2), single commits must hit the core, and the core can be trivial.
   - By §20.3, finding a certificate for a given direction is itself a factor-selection problem.
   - None of the proved laws guarantees existence. They fix the measure (ν\*), its exact one-step behaviour, and the endgame (3^{ν}).
   - No hardness is inferred from large ν\*.
- Next probe (pre-registered, not run): at the factorsel stalls, compute greedy ν₀, an upper bound for ν\*, and whether the stall's candidate commit directions lie in C\* (via the drop test with exact ν\* where m is small).

## 23. Zhuk / Barto–Hadek–Zhuk / Kullmann04 against H-21, §21.7, retractions: closure, absorption, representation change (owner 2026-12-05)

Sources: `literature/Zhuk-BHZ-Kullmann04-notes-2026-12-05.md` (ZITAT locations there). K04 full text unavailable → everything on fipa-systems stays EXTERN. Lean: `lean/T363_Alg.lean` (rc=0, no sorry; axioms ⊆ propext/Classical.choice/Quot.sound).

**23.1 ℤ₄ (= what level 2 of ℤ₂ adds, BHZ Prop 4.6, p=2) lies inside Cl (BEWIESEN).** Over Booleans, exact-one ⇔ clause sum ≡ 1 mod 3 ⇔ mod 4 ⇔ over ℤ; mod 2 admits 111 (Lean `one3_mod`, `mod2_weak`). Write x ∈ ℤ₄ⁿ as x₀+2x₁ with x₀ ∈ {0,1}ⁿ. Then Ax ≡ 1 (mod 4) ⇔ x₀ ∈ S and the carry vector t(x₀) = ((Ax₀)_ℤ − 1)/2 lies in col_{F₂}(A) ⇔ y·t(x₀) = 0 for all y ∈ L := ker_{F₂}Aᵀ. Carry identity: t_j ≡ e₂(clause j) = q_j|_S (Lean `carry`; q_j|_S is the unique function that vanishes on 100/010/001 and equals 1 on 111). For y ∈ L, Σ_j y_j t_j = Σ_i d_i x_i − |y|/2 with 2d = yᵀA (Lean `lk_affine`): **affine on S**. So the ℤ₄ relaxation equals S plus the equations Σ_j y_j q_j = 0 (y ∈ L), whose quadratic part cancels on S. Those are phase-cancellation equations (16.1). Hence a ℤ₄ refutation implies a Cl refutation. The inclusion can be strict: Cl also uses non-left-kernel λ (the 16.1 example). ℤ₈ is not reached by level 2 of ℤ₂ (BHZ 4.7); whether its Boolean shadow is affine is OFFEN.

**23.2 Every implied-consequence operator in this literature stops at aff(Sol) (BEWIESEN from 16.2, Lean `T363S.affine_barrier`).** SinglAlg/CSinglAlg (Zhuk §3.4), AIP and its levels, ℤ_q/ℤ twins (13.2a), BNOZ merges, and k-consistency levels (BHZ Thm 6.7) all output only *implied* facts: deleted values, merges, units, affine equations. In our F₂ representation these are affine equations valid on Sol. At a hull-exact state (S = aff(Sol)) none of them adds anything; on SAT states they cannot lower ν* below ν*(aff(Sol)). Their only remaining effect is refutation, which on UNSAT states is hull-exactness itself (16.4). **Consequence for MI-21:** algebraic closure is a mechanism for MI-21 exactly when ν*(aff(Sol)) = O(log n) on the reachable restrictions (hypothesis H-23a below). Otherwise, progress needs *non-implied* equisatisfiable commits, i.e. §18/§20 retractions.

**23.3 Absorption is not available at template level (BEWIESEN for projections, Lean `proj_absorb`; Pol(1-in-3) = projections is EXTERN/Schaefer–Post).** If B ⊆ A is nonempty and absorbs A with respect to a projection, then B = A. Adding affine side constraints (our residual class) leaves no non-projection polymorphism, since 1-in-3 is still pp-definable. So the Barto–Kozik/Zhuk absorption reductions are vacuous here. The structural analogue lives at *instance* level: a conditional retraction R: Sol → Sol ∩ {ℓ = 0} (§18; `split_commit` §20) is a self-map of the solution set onto a subset, i.e. an instance endomorphism. Template theory (Z, BHZ) does not treat such endomorphisms, so it neither supplies nor excludes them. **This is the only one of the three routes not closed by 23.1–23.2.**

**23.4 Representation change = levels; trivial core forces codim ≥ 2 (BEWIESEN from `nu_drop_iff`, `nu_contraction`; BHZ Thm 3.3/6.7 ZITAT).** pow_k / lvl_k fix k-tuples, i.e. they probe codim-k restrictions. Per hyperplane ν* drops by ≤ 1, and only if λ lies in the core C*. When C* is trivial (`trivial_core`, ~16% of random systems), no codim-1 commit (singleton, CSingl, unit) lowers ν*, so a level ≥ 2 pair commit is necessary for any drop. pp-constructions preserve the minion class (Barto–Opršal–Pinsker, EXTERN), so representation change cannot create polymorphisms (23.3). For a fixed level k of a minion R, "solves CSP(1-in-3)" ⇔ lvl_k R → Pol (BHZ Cor 6.12, EXTERN). That is a restatement, not evidence in either direction for P vs NP.

**23.5 Link to H-21 / §21.7.** BHZ Prop 4.6 turns char-2 *rank-0* quadratic information into linear information (23.1). H-21 does the same for bounded rank ≤ 2k at the cost of codim 2ks² (branching 2^{2ks²}). §21.7/21.9 cover packing rank ν via 3^ν. None of Zhuk/BHZ/K04 addresses unbounded ν; the unbounded part is exactly MI-21′.

**23.6 Verdict (calibrated).**
- "Zhuk/BHZ supply a constructive MI-21 mechanism via closure or representation change": **FALSIFIED for implied-consequence operators at hull-exact states** (23.2, proof). It stays only conditional on H-23a.
- Absorption: **FALSIFIED at template level** (23.3).
- Instance endomorphisms/retractions: **OFFEN**. This is the remaining route, outside the scope of these sources.
- Confidence that these sources contain no further MI-21 mechanism: 0.8. Residual: K04 unread (fipa oracle axioms) and BHZ's announced recursive AIP (not published).

**H-23a (Hypothesis; H0: ν*(aff(Sol)) = O(log n) at hull-exact SAT stalls).** Prediction: H0 false; P(ν₀ ≥ 10 on the n150 stalls) = 0.7. Probe, not run (memory constraint; no stall dump hook yet): dump Cl-residual systems at the 74 hull-exact stalls of `fs/affgap.out`, then run `checks/t316/target/release/pack` (greedy ν₀ ≤ ν* ≤ 2ν₀). Outcome → conclusion: ν₀ = O(log n) on all → closure suffices on this class, test at n300; ν₀ grows linearly → closure route is DO-NOT-RE-ATTACK, retractions only.

**23.7 ℤ_{2^k} for every k: the Boolean shadow is affine (BEWIESEN; Lean `lk_affine_gen`, duality step standard).** This answers the ℤ₈ question from 23.1, for every power of two.
- **Shadow.** Write x = x₀ + 2x′ with x₀ ∈ {0,1}ⁿ. Then Ax ≡ 1 (mod 2^k) ⇔ x₀ ∈ S and t(x₀) ∈ col_{ℤ_N}(A), where N = 2^{k−1} and Ax₀ = 2t + 1 with t ∈ {0,1}^m.
- **Duality.** The dot-product pairing on ℤ_N^m is perfect, so H = H^⊥⊥. Hence t ∈ col ⇔ y·t ≡ 0 (mod N) for every y with yᵀA ≡ 0 (mod N).
- **Affinity.** Lift such a y to integers, so yᵀA = N·d. Then 2·y·t = N·(d·x₀) − Σy over ℤ (Lean). Therefore y·t ≡ 0 (mod N) ⇔ N·(d·x₀ mod 2) ≡ Σy (mod 2N). This is one F₂-affine equation in x₀, or a refutation when Σy ≢ 0 (mod N).
- **Consequence.** The shadow is S ∩ (affine subspace). It contains Sol, so it lies inside aff(Sol) only via valid equations, and the barrier 16.2 applies: **no ℤ_{2^k} relaxation, for any k, and no singleton version of one, adds anything at a hull-exact state.** By CRT an odd modulus r contributes only a yes/no refutation, never an F₂ equation.
- **Still OFFEN:** whether the k ≥ 3 equations already lie in Cl. The derivation assumed nothing about it, and it does not matter for the barrier.
- **Prediction before the Lean step:** P(compiles) = 0.9. Result: rc = 0.

**23.8 Vermutung E closed for single contractions; the core is the matroid-parity kernel (2026-12-05).**
- **Identification (BEWIESEN by definition, Lean `T363P.Indep`).** ν* is the linear matroid parity number of the lines {ℓ_j, k_j} over F₂. Contraction by λ = restriction to a hyperplane in direction λ.
- **Greedy law (BEWIESEN, Lean `lean/T363_Greedy.lean` `T363G.greedy_contraction`, rc=0, axioms propext/Classical.choice/Quot.sound).** For a fixed order, any field and λ ≠ 0: g(A/λ) ∈ {g(A), g(A) − 1}. Proof idea from an external model answer, checked by hand and formalised here: run both greedy passes in parallel; one span always contains the other with codim 1.
  - Consequence: ν₀ never increases under restrictions and drops by ≤ 1 per hyperplane. **Vermutung E → BEWIESEN** (for a fixed processing order). This agrees with the exhaustive search (0 increases).
- **Core = kernel (BEWIESEN, our `nu_drop_iff`; literature EXTERN).** C* = ∩ span(M) over all maximum parity sets M. This is Vande Vate's "kernel" (DAM 39 (1992) 69–85, DOI 10.1016/0166-218X(92)90115-Q resolves; §4 p.75 per the external answer, not read by me). λ ∈ C* ⇔ ν*(A/λ) < ν*(A).
- **Computing C* (BEWIESEN in prose, given a parity oracle that returns an optimum).**
  - Start with C = span(M₀) for one optimum M₀.
  - For each basis vector b of C: if ν*(A/b) = ν*(A), the optimum of A/b lifts to an optimum M′ with b ∉ span(M′); set C ← C ∩ span(M′).
  - Stop when every basis vector passes. Then C ⊆ C* ⊆ C, using ≤ 2ν* + dim shrinks and tests.
  - Linear matroid parity is deterministic polynomial (Lovász 1980; Gabow–Stallmann 1986; Orlin 2008; Hamada–Iwata arXiv:2610.03030, existence verified, content not read). All EXTERN, classical.
  - **So C*, and the question "which hyperplane lowers ν*", is polynomial.**
- **Consequence for MI-21.** The selection half of 21.10 is solved. What remains:
  - (i) **certification:** a commit λ·x = c with λ ∈ C* must be equisatisfiable (retraction/autarky, §18/§20);
  - (ii) **trivial core:** codim-2 moves, 23.4;
  - (iii) iterating to ν* = O(log n). Contraction gives ≤ 1 per step, so at least ν* − O(log n) certified core commits are needed.
- **Gwynne thesis (2013) Def 8.2.1, p.138 (EXTERN, reported by the external model, not read).** An oracle U satisfies U ⊆ USAT, {⊥} ∈ U, and is stable under partial assignments; it is "strong" if U₀ ⊆ U. Mapping:
  - A1 ↔ U ⊆ USAT;
  - A2 ↔ stability (Boolean case);
  - A3–A5 have no counterpart there, so our axiom set is stronger.
  - Lemma M uses only A2 and therefore matches their setting.

**23.9 Trivial core and number of steps (BEWIESEN from `nu_drop_iff`, `nu_contraction`; answers the second external question ourselves).**
- **Codim-2 drop.** Let the core be trivial (primitive) and U = ⟨u₁, u₂⟩. Since ν*(A/u₁) = ν*, the contraction A/U lowers ν* ⇔ u₂ ∈ C*(A/u₁), and this holds for **every** choice of u₁ ∈ U \ {0}. So the codim-2 drops are exactly the pairs (u₁, kernel of A/u₁). For a fixed u₁ they are polynomial via §23.8. ~~Searching over u₁ is not polynomial without further structure (OFFEN).~~ *Correction 2026-12-05 (23.10): U = span(ℓ_j, k_j) for any pair j of an optimum always works.*
- **Number of steps is not the obstacle.** Contracting the full span of one optimum M (2ν* vectors) gives ν* = 0, and each contraction lowers ν* by ≤ 1. Reaching ν* ≤ t therefore needs between ν* − t and 2(ν* − t) contractions, i.e. linearly many either way.
- **Remaining crux of MI-21 = certification alone:** every contraction step must be an equisatisfiable commit λ·x = c with a polynomially checkable certificate.
  - External survey (DeepSeek, 2026-12-05) on autarkies, conditional autarkies, Kullmann's satisfiability-preserving/safe assignments and symmetry: polynomial checking yes, polynomial finding or existence for 1-in-3 not known (EXTERN; consistent with §20).

**23.10 External answer (ChatGPT, 2026-12-05), checked.**
- **Codim-2 drop always exists (BEWIESEN in prose, checked by me; Lean OFFEN).** Let M be an optimum and j ∈ M. Then ν*(A/span(ℓ_j, k_j)) = ν* − 1.
  - ≥: M \ {j} stays independent mod the span.
  - ≤: a parity set of size ν* in the quotient, plus the pair j, would be a parity set of size ν* + 1 in A.
  - General criterion: ν*(A/U) < ν* ⇔ every optimum's span meets U nontrivially.
  - **Interpretation in our setting:** contracting span(ℓ_j, k_j) means fixing pair j to one of its 3 allowed values, i.e. one branch of 3^ν (21.9). The codim-2 move *is* branching, and certifying it is choosing the right branch. So MI-21 = polynomially certified branch choice on packing pairs (or on core directions). This is self-reduction in packing coordinates.
- **Step count sharp.** Take all pairs {e_i, e_j} in F₂^{2p+1}: the core is trivial and ν*(A/U) = ⌊(2p+1−d)/2⌋. So 2(p−q) one-dimensional contractions can be necessary. Θ(p) as in 23.9.
- **Linear autarkies are useless for the standard CNF of 1-in-3 (BEWIESEN, Lean `T363A.lin_autarky_trivial`).** The clauses force u_x = u_y = u_z = 0 on every variable in a clause.
- **A valid special commit (BEWIESEN, prose).** If two variables lie in exactly the same clauses, swapping them is an automorphism, so x = 0 can be committed without losing satisfiability.
- **Named certificate systems (EXTERN, not read):** PR clauses (Heule–Kiesl–Biere 2020), certified dominance breaking (Bogaerts–Gocht–McCreesh–Nordström, JAIR 77, 2023), Kimura–Makino linear satisfiability-preserving assignments (JAIR 61, 2018, Thm 7). All are polynomially checkable; finding them is polynomial only for bounded witness size. None gives an existence theorem for 1-in-3.

**23.11 The certification question was already answered in the research graph (read-only copy, content search 2026-12-05). DO-NOT-RE-ASK.**
- Graph nodes, all CLAIMED:
  - `Q-1c841c90f7:S0006`: prefix-extension self-reduction.
  - `Q-1c841c90f7:S0013`: black-box prefix-query lower bound.
  - `Q-88090df9cf:S0146`: EXCLUSION E-AUTOMATE, "resolution not automatable ⇔ P ≠ NP", Atserias–Müller.
  - `PB:cc79bb…`: "short proofs are not found proofs".
- Applied to 23.10, a polynomial *certified branch choice* on packing pairs is exactly S0006 with extension predicate E(F, commit) = SAT(F ∧ commit). It is therefore SAT decision in packing coordinates. This is a reformulation of equal strength, the same status as 16.4. It is not a new gap.
- External round 3 (DeepSeek/ChatGPT, 2026-12-05) adds only:
  - Heule–Kiesl–Seidl–Biere 2018, Thm 1 (EXTERN): deciding PR for a single unit clause is NP-complete even for satisfiable F. This is the PR form of the same statement.
  - The "rank-isolated pair" transformation T_{a,b}(x) = x + (ℓ_j(x)+a)d₁ + (k_j(x)+b)d₂ is the §18 affine retraction with two directions, so it is not new.
  - The "PR witness = the solution" remark is trivial: it is S0006 with the witness in hand.
- **Consequence:** after 23.8–23.10, MI-21 has no remaining *structural* subquestion. Selection (core/pairs) and step count are polynomial or linear. Certification ⇔ SAT. Further literature questions on certificates or automatability will return the same; do not ask them.
- Open items that are not reformulations of SAT: H-23a (an empirical property of the reachable states), and whether a *specific* polynomial certificate family (e.g. §18/§20 retractions) suffices on a *named* instance class.

**23.12 Merging T218 / T288 / T363-OR with the matroid-parity structure (owner 2026-12-05).** Sources read: T218 (stream index witnesses), `lean/T288_SelectionConflicts.lean` (288.1 `sat_iff_selection`, 288.2 `cover_lower`), T363 §3/§10/§12 (OR-decomposition with backward reconstruction). Lean for this subsection: `lean/T363_PairDrop.lean` `T363P.pair_drop` (rc = 0, no sorry, propext/Classical.choice/Quot.sound). This is the §23.10 pair lemma, now kernel-checked.

- **(a) Constructive OR-decomposition from matroid parity (BEWIESEN from `pair_drop`, `nu_drop_iff`, `branch_decomp`; the parity algorithm is EXTERN).** At each node, split along either a core vector λ (2 branches λ·x = 0/1; both restrictions have ν* − 1 by `nu_drop_iff`) or, if the core is trivial, along a pair j of an optimum (3 allowed values; ν* − 1 by `pair_drop`). At ν* = 0 all products are affine on the node, so the leaf is decided by Gauss, and a witness is reconstructed exactly as in T363 §6. Size ≤ 2^a·3^b with a + b = ν*(root), poly-time per node. This is the T363 OR-decomposition with a canonical, polynomially constructible split rule. **It is polynomial iff ν* = O(log n).**
- **(b) Format lower bound (BEWIESEN, prose; Lean OFFEN).** Take any OR-decomposition by affine splits whose leaves make all products affine (an *affine-leaf decomposition*), applied to the pure packing instance: ν independent pairs, Sol projected onto the 2ν packing coordinates = T^ν with T = {00, 01, 10}.
  - On a leaf, Sol ∩ L is affine, and so is its projection, which is contained in T^ν.
  - An affine subset of T^ν has ≤ 2^ν points: the projection to the first pair is affine ⊆ T, hence of size ≤ 2; the fibres are affine ⊆ T^{ν−1}; induct.
  - The leaves cover Sol, so **#leaves ≥ (3/2)^ν**.
  - Same type as T288 `cover_lower` (≥ 2^k conflicts). Both are certificate-*format* bounds, not evaluation lower bounds (cf. the manifest note on T288). They say nothing about P vs NP.
- **(c) T218 stream jumps.** Certified interval skipping in a fixed basis order is fixed-order backtracking (T218 §2). Putting the packing directions lowest makes each pair's runs explicit, but the number of valid intervals still grows like 3^ν on T^ν. No gain beyond (a).
- **(d) What the merger shows.** All three mechanisms (T363-OR with affine leaves, T288 conflict covers, T218 jumps) are polynomial exactly on states with ν* = O(log n). The measure that decides them is the same: the packing number measured in H-23a′. To beat (b), an OR-decomposition needs **non-affine leaves that are still polynomially decidable**, with exact reconstruction. Candidates: H-21 bounded rank (but rank ≤ 2k ⇔ ν ≤ k on packings, so the same measure); **matching-type leaves**, e.g. sub-instances where every variable occurs in ≤ 2 clauses, which is perfect matching (Edmonds, EXTERN) and not an affine set. Next probe (OFFEN): do the measured stalls contain large sub-blocks of occurrence ≤ 2 that a matching leaf could absorb?
- **Note on the owner's table:** graph node `Q-1c841c90f7:S0006` is the prefix-extension self-reduction (statement read 2026-12-05), not a compact-state representation. If another S0006 is meant, its question id is needed.

**23.13 H-23a′ measured (pre-registered in `scratchpad/fs/PRED-phase.txt`; hook `DUMPNU` in `checks/t316/src/bin/factorsel.rs`).**
- **Dated correction of H-23a:** hull-exactness cannot be checked at n ≥ 150, so ν₀ is measured at the first Cl-stall.
- **Config:** PHASE + FORCE2, no commits. r13 n150/n300: 120 instances, 0 timeouts; 102 Unsat (sound), 12 Sat (verified), 6 Stall.
- **ν₀ at the stalls:**
  - n150: 4, 5, 6, 15 (dimS 32–50).
  - n300: 32, 32 (dimS 105/103), so ν* ≥ 32 ≫ log₂ n ≈ 8.
- **Predictions:**
  - "ν₀ ≥ 10 on ≥ 70%": not met (3/6).
  - "ν₀/dimS ≈ 0.3": met at n300 (0.30, 0.31).
- **Verdict:** lean towards ν₀ = Θ(dimS) at stalls, confidence 0.7. Residual: only 6 stalls, 2 at n300, one instance family.
- **Consequence via 23.12(b):** on these stalls any affine-leaf OR-decomposition needs ≥ (3/2)^{32} ≈ 4·10⁵ leaves at n300, growing with n. **The closure/affine-leaf route is DO-NOT-RE-ATTACK on r13** unless leaves become non-affine (23.12(d)).
- **Next probe (OFFEN):** at the 6 stalls, measure the share of active defects in occurrence-≤2 blocks (matching-leaf candidates). Repeat at n600 only if memory allows; C3 is not restarted.

---

## §23.14–23.16 Wertabhängige Translationsretraktion (MI-21, konstruktiv) — Claude, 2026-12-05

Lean: `lean/T363_Retr3.lean`. Kompiliert mit rc = 0 und ohne sorry. Axiome ⊆ {propext, Classical.choice, Quot.sound}.

Die Untersuchung fragt nicht, welcher Ast erfüllbar ist. Gefragt ist eine Abbildung, deren Korrektheit ohne Kenntnis des Erfüllbarkeitsstatus zertifiziert wird.

**Setting.**
- S ist ein affiner Raum mit freien Koordinaten z ∈ F₂^d.
- Für jedes Paar j sind ℓ_j = a_j·z + α_j und k_j = b_j·z + β_j affine Formen.
- Sol = {z ∈ S : ℓ_j k_j = 0 für alle j}.
- val_j(z) = (ℓ_j, k_j) ∈ T = {00, 01, 10} für z ∈ Sol.
- Sol_v = Sol ∩ {val_{j0} = v}.
- S_v = Cl(S ∧ val_{j0} = v) ⊇ Sol_v ist die berechenbare affine Obermenge (Phasen-Abschluss, §16).

### 23.14 Satz (Dreiwert-Translationsretraktion) — BEWIESEN (Soundness), Lean `retract3`, `sat_iff_commit`

**Transformationsvorschrift.**
- Gewählt werden ein Paar j0, ein Ziel t ∈ T und für jedes v ∈ T eine Richtung d_v (mit d_t = 0).
- R(z) = z + d_{val_{j0}(z)}.

**Hinreichende Bedingungen.** Für jedes v ∈ T \ {t} mit S_v ≠ ∅ gilt:
- (C1) a_{j0}·d_v = v₁ + t₁ und b_{j0}·d_v = v₂ + t₂.
- (C2) Für j ≠ j0 liegt (a_j·d_v, b_j·d_v) ∈ G_j(v). Dabei ist G_j(v) die von zertifizierten Verschiebungen gebildete Gruppe:
  - 00 ist immer zulässig.
  - 10 ist zulässig, wenn k_j ≡ 0 auf S_v.
  - 01 ist zulässig, wenn ℓ_j ≡ 0 auf S_v.
  - 11 ist zulässig, wenn ℓ_j + k_j ≡ 1 auf S_v.

  Jede einzelne Regel ist punktweise korrekt (Lean `shift_rule`, folgt aus (x+α)(y+β) = xy + αy + βx + αβ, `shift_prod`).

**Soundness.** Aus z ∈ Sol folgt R(z) ∈ Sol und val_{j0}(R z) = t.

Daraus folgt SAT(F) ⇔ SAT(F ∧ val_{j0} = t), und zwar ohne Kenntnis von Sol. Die Bedingungen werden auf S_v ⊇ Sol_v geprüft, und das genügt, weil `retract3` die Zulässigkeit nur auf Sol_v verlangt.

**Linearität (Lemma, BEWIESEN, Lean `adm_closed`).**
- Die exakte Menge Adm der zulässigen Verschiebungen auf einer Klasse ist genau dann additiv abgeschlossen, also eine Untergruppe von F₂², wenn das Paar auf der Klasse mindestens zwei Wertpaare annimmt.
- Ist das Paar konstant mit Wert c, so ist Adm = c + T. Diese Menge hat 3 Elemente und ist keine Gruppe.
- Für ein auf S_v nicht-konstantes Paar ist die zertifizierte Menge {00} oder {00, s}, also eine Gruppe. Höchstens eine der drei Tatsachen kann dann gelten, sonst wäre das Paar konstant.
- Für ein konstantes Paar wird G_j(v) = {00} gesetzt. Der Ansatz ist konservativ, aber linear.
- (C1)+(C2) ist damit pro v ein lineares Gleichungssystem in d_v.

**Kostenschranke.**
- 2 Abschlüsse Cl (für v ∈ T \ {t}).
- Pro Klasse ein Formtest je Paar und Regel: 3m affine Konstanzprüfungen auf S_v, das sind Rangtests in O(m·d²).
- 2 Gauß-Systeme mit höchstens 2 + 2(m−1) Zeilen und d Unbekannten, O(m·d²).
- Insgesamt: 2·cost(Cl) + O(m·d²) je Commit-Versuch, also O(m)·(…) über alle (j0, t).

**Verbindungen.**
- *Zweidimensionale packungszahlsenkende Kontraktion:* Der Commit val_{j0} = t ist die Kontraktion von span(ℓ_{j0}, k_{j0}) (Kodimension ≤ 2). Liegt j0 in einem Optimum, gilt ν*(neu) = ν* − 1 (Lean `pair_drop`, §23.10).
- *Matroid-Parity-Kerngesetz:* Ein Kernvektor λ ∈ C* (`nu_drop_iff`) liefert den einwertigen Spezialfall (§18). Dort hängt d nur vom Bit λ·z ab.
- *§20 `split_commit`:* Das ist die zweiwertige Fallunterscheidung. `retract3` ist die dreiwertige Version, bei der die Fallunterscheidung durch den Wert des Paars selbst gegeben ist.
- *H-21/Unterraum-Linearisierung:* Blätter mit ν* = 0 sind Nebenklassen von W und werden per Gauß entschieden.

### 23.15 Satz (zertifizierter Abstieg) — BEDINGT

**Annahme (A).** In jedem Knoten existiert ein Paar j0, das in einem Optimum liegt, und ein Ziel t, für die (C1)+(C2) lösbar sind.

**Aussage.** Unter (A) entscheidet folgende Schleife SAT samt Zeuge mit höchstens ν* Commits (jeweils ν* − 1 nach `pair_drop`):
- committen;
- Cl;
- wiederholen, bis ν* = 0;
- dann Gauß.

Die Kosten betragen ν*·3m·(2·cost(Cl) + O(m·d²)). Ein Blatt-Zeuge ist direkt Zeuge von F, weil Commits nur einschränken.

**Beweis.** Iteration von `sat_iff_commit`. Die Rekursion selbst ist nicht in Lean formalisiert, nur der Einzelschritt.

**Status: BEDINGT.** Die Annahme (A) gilt nicht universell, siehe 23.16.

### 23.16 Gegenbeispiel im primitiven, vollständig gekoppelten Fall — WIDERLEGT: universelle Gültigkeit von (A)

**Instanz.** d = 5, vier Paare (a, α, b, β), Bitmasken in z:
- (00110, 1, 10111, 1)
- (00011, 1, 11000, 1)
- (00100, 0, 10110, 1)
- (01100, 0, 01110, 0)

**Eigenschaften, Lean per Kernel-`decide`:**
- `cex_sat`: |Sol| = 12, erfüllbar.
- `cex_nu_le2`, `cex_core_trivial`: ν* = 2 und Kern C* = 0. Damit gibt es keine Kernrichtung.
- `cex_no_retract3`: Für **kein** Paar j, **kein** Ziel t und keine Wahl der d_v existiert eine wertabhängige Translationsretraktion, selbst mit **exakten** Klassen Sol_v statt S_v.
- `cex_no_retract1`: Keine Ein-Richtungs-Retraktion vom Typ §18 für irgendein λ ≠ 0 und c.

Gefunden wurde die Instanz mit `checks/t316/src/bin/retr3.rs` (Brute-Force). Bei d = 4 (m = 3, 4) und d = 6, m = 5 fand die Suche in 2·10⁵ Versuchen nichts; das ist eine Anekdote, keine Schranke.

**Mathematische Ursache.**
- *Datierte Korrektur der Vorhersage:* Vermutet war „unvergleichbare Richtungsräume der Klassen“. Das ist **WIDERLEGT**. Gemessen per `#eval` haben alle drei Klassen jedes Paars denselben 3-dimensionalen Richtungsraum W_j, und jede Klasse hat Größe 4.
- Jede Klasse ist ein *Rahmen*, also 4 affin unabhängige Punkte einer 8-Punkt-Ebene AG(3,2). Sie ist keine affine Ebene, denn ihre XOR-Summe ist ≠ 0.
- **Invariante (Lean `moment_invariant`):** In Charakteristik 2 gilt für eine Menge C gerader Größe σ(C + d) = σ(C), mit σ = Summe der Punkte.
- Bei gleicher Größe verlangt Sol_v + d ⊆ Sol_t schon Sol_v + d = Sol_t, also σ(Sol_v) = σ(Sol_t).
- Die Momente sind je Paar paarweise verschieden (`cex_moments`): (23, 14, 25), (3, 7, 4), (19, 26, 9), (16, 29, 13).
- Damit ist die Nicht-Existenz vollständig erklärt.

**Allgemeine notwendige Bedingung (BEWIESEN).** Existiert für Paar j und Ziel t eine Translationsretraktion, so gilt für jede nichtleere Klasse v:
- |Sol_v| ≤ |Sol_t|;
- dir aff(Sol_v) ⊆ dir aff(Sol_t);
- bei |Sol_v| = |Sol_t| gerade zusätzlich σ(Sol_v) = σ(Sol_t).

**Bedeutung.**
- Translationen sind die größte lösungsfreie Abbildungsklasse dieses Ansatzes.
- Affine Abbildungen mit nichttrivialem Linearteil wirken transitiv auf Rahmen. Ihre bloße Existenz ist bei erfüllbaren Instanzen daher trivial, und ihre Angabe setzt Lösungspunkte voraus (vgl. die konstante Abbildung).
- Die Moment-Obstruktion ist somit die genaue Grenze der translationsbasierten MI-21-Konstruktion. Sie ist ein Hindernis zweiter Ordnung, das weder Größe noch Richtungsraum sieht.

**Offen (OFFEN, H-23b).** Gibt es eine zertifizierbare Klasse wertabhängiger affiner Abbildungen mit Linearteil (z. B. Linearteil, der alle ℓ_j, k_j bis auf Konstanten erhält, also Automorphismen der Formenkonfiguration), die die Moment-Obstruktion überwindet?
- Falsifizierender Test: Gegenbeispiel 23.16 mit der Automorphismengruppe der 8 Formen. Existiert keine solche Abbildung, ist H-23b für dieses Beispiel FALSIFIED.

### 23.17 Operatorportfolio: Auswahl ist trivial, Coverage ist der Kern — Claude, 2026-12-05

**Owner-Korrektur.** Die einzige notwendige Verpflichtung ist R(F) mit Polynomialzeit. MI-21, PolyElim, PolyShared, Größen- und Breitenschranken sind Wege dorthin, keine Voraussetzungen.

**Satz (BEWIESEN, elementare Herleitung).** Gegeben ist ein endliches Portfolio O = {o₁, …, o_k}. Jeder Operator läuft in Polynomialzeit und liefert entweder FAIL oder (F′, Zertifikat). Es gelte:
- (i) SAT(F) ⇔ SAT(F′), und ein Zeuge von F′ ist in Polynomialzeit zu einem Zeugen von F rückführbar;
- (ii) ein Maß μ ≤ poly(|F|) sinkt strikt, etwa ν* oder dim S.

Dann gilt für folgendes Verfahren: Ist F ein Blatt (affin oder trivial), wird es entschieden; sonst wird der erste Operator angewendet, der nicht FAIL liefert. Dieses Verfahren ist deterministisch, korrekt und läuft in μ·k·poly. Voraussetzung ist **Coverage**: An jedem erreichbaren Nicht-Blatt greift mindestens ein Operator.

**Beweis.**
- Wegen (i) gibt es keine Sackgassen. Jede erfolgreiche Anwendung ist erfüllbarkeitserhaltend, das Verfahren ist also konfluent und braucht kein Backtracking.
- Wegen (ii) gibt es höchstens μ Schritte.
- Pro Schritt sind höchstens k Versuche nötig. ∎

**Folgerungen.**
- Bei erfüllbarkeitserhaltenden Operatoren (`retract3`, `split_commit`, Kontraktion mit Rückrekonstruktion) kostet die Auswahl höchstens den Faktor k. Ein Contextual Bandit (Dudík et al. 2011, EXTERN) kann nur die mittlere Laufzeit senken, nicht die Worst-Case-Schranke. Außerdem ist RandomizedUCB randomisiert und liefert Regret-Schranken, keine deterministische Laufzeitschranke.
- Das Verfahren erreicht genau dann Polynomialzeit, wenn das Portfolio Coverage hat. Die gesamte offene Frage ist **Coverage**.
- Lernen ist nur für nicht erfüllbarkeitserhaltende Operatoren, also echte Astwahl, relevant. Dort reduziert es auf S0006 (§23.11).
- Der Rangisolations-Operator T_{a,b} des Owners (Bedingung rank B − rank B_{−j} = 2) ist der Spezialfall G_j(v) = {00} von 23.14. Coverage hat er nicht: Am Gegenbeispiel 23.16 versagen T_{a,b}, die Dreiwert-Translationen und §18 gemeinsam (Lean `cex_no_retract3`, `cex_no_retract1`), obwohl die Instanz erfüllbar ist.
- Ein vollständiges Portfolio braucht also einen Operator, der die Moment-Obstruktion σ überwindet (H-23b) oder anders als durch Translation arbeitet.

**Nachtrag 2026-12-05.** Der Kostenteil dieses Satzes ist ein Spezialfall von V17 Theorem 11.5 (`manuscript/PNP-001-V17-2026-12-02.md:2098`, Ψ = 0, u = μ) und wird nicht als neues Resultat geführt. Neu ist nur die Beobachtung zur Konfluenz bzw. Auswahl.

**Nächste Prüfung (OFFEN).** Coverage-Audit des vorhandenen Portfolios: Phase, Kontraktion, Rado-Kern, Packung, XOR/Gauß, Nullstellensatz niedrigen Grades und Translationsretraktionen. Getestet wird an Familien von 23.16-artigen Instanzen (d = 5 → 7 → 9). Eine Instanz ohne greifenden Operator ist ein Coverage-Gegenbeispiel, jede neue Operatorklasse wird daran gemessen.

### 23.18 AND-Definition elimination (owner derivation, §21.4) — Claude, 2026-12-05

Lean: `lean/T363_AndDef.lean`, rc = 0, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}.

- **(E) BEWIESEN (`elim_and`).** Let q* = uv + p = 0 and q_j = b_j + p·c_j with b_j, c_j, u, v free of p. Then
  (∃p: q* = 0 ∧ ∀j q_j = 0) ⇔ ∀j: b_j + uv·c_j = 0.
  The witness is p = uv. The map is a bijection on solutions: satisfiability and solution count are preserved exactly, without branching. It is the special case c* = 1 of §19 `elim_exact`.
- **(D) BEWIESEN (`deg_control`).** If c_j ∈ span{1, u, v}, then uv·c_j = (α+β+γ)·uv by Boolean idempotence, so the degree stays ≤ 2.
- **Not formalised (OFFEN):**
  - the owner's claim that the factor structure of non-degenerate product equations is preserved ("affine on the line");
  - the linear system for choosing the direction d;
  - existence and efficient discoverability of an AND-definition in every residual system;
  - the effect on ν*.
- **Note.** Because (E) is solution-bijective, it removes one coordinate but never removes solutions. A rank drop in the sense of MI-21 therefore follows from (E) only if ν* also drops. Whether it does is the next proof question; no experiment was run.
- **T9 cross-reference (EXTERN).** Graham–Lehmer 1976, "On the permanent of Schur's matrix": perm(F_p) ≡ p! (mod p³). This independently corroborates the Lean result perm(F₅) = −5. The paper was not read here.

## 23.19 Polar contractions: degree-preserving nonlinear elimination (owner 2026-12-05)

Lean: `lean/T363_Polar.lean`, rc=0, no sorry/native_decide, axioms ⊆ {propext, Classical.choice, Quot.sound}. All statements are general. Its `decide` calls are only pointwise identities in ≤ 7 ZMod 2 scalars.

**Setting.**
- Work on S in free coordinates, with Q|_S = span{q_j}, q_j = a_j·b_j, a_j, b_j affine, linear parts A_j, B_j.
- A *polar contraction* is a triple (d, λ, q⋆):
  - d is a direction and λ a linear form with λ(d) = 1;
  - q⋆ = Σ λ_j q_j ∈ Q|_S with Δ_d q⋆ ≡ 1, i.e. q⋆(x+d) = q⋆(x) + 1.
- The substitution is x = y + q⋆(y)·d with y ∈ H = ker λ. It maps q_j to q_j' = q_j + s·c_j, where s = q⋆|_H and c_j = Δ_d q_j.

**(A) Product generators (BEWIESEN, `prod_polar`, `prod_shift`).**
- c_j = A_j(d)·b_j + B_j(d)·a_j + A_j(d)B_j(d), so lin c_j = B_j d ∈ {0, A_j, B_j, A_j+B_j}.
- q_j(y + s d) = (a_j + A_j(d)s)(b_j + B_j(d)s): the factors are substituted individually.

**(B) Exact cubic criterion (BEWIESEN, `third_diff`).**
- Let s have constant second difference B (its polar form) and let c be affine with linear part C.
- Then the third difference is Δ_aΔ_bΔ_e(s·c) = B(a,b)C(e) + B(a,e)C(b) + B(b,e)C(a) = (B∧C)(a,b,e).
- Standard fact (EXTERN, not formalized here): a Boolean function has degree ≤ 2 ⇔ all third differences vanish.
- Hence q_j' has degree ≤ 2 for all j ⇔ **B_s ∧ c = 0 for every c ∈ C_d := span{lin c_j}**. Since B_s ∧ c is linear in c, it suffices to check generators.
- Special case: §23.18 (s = uv + p, c_j ∈ span{1,u,v}).

**(C) Classification (BEWIESEN).** Independence is formulated via dual witnesses z_i with c_i(z_k) = δ_ik. This is equivalent to linear independence in finite dimension; that equivalence is not formalized.

| dim C_d | admissible B_s | Lean |
|---|---|---|
| 0 | any | – |
| 1, C_d = ⟨c⟩ | B_s = c ∧ w, w = B_s(z,·): common linear factor, s = c·w + affine | `division`, `wedge_self` |
| 2, ⟨c₁,c₂⟩ | B_s = μ·(c₁∧c₂), μ = B_s(z₁,z₂): determined rank-2 form | `dim_two`, `dim_two_conv` |
| ≥ 3 | B_s = 0, so s is affine (only affine substitutions) | `dim_three` |

Consequence: every degree-preserving polar contraction with C_d ≠ 0 has rank B_s ≤ 2.

**(D) Contraction, count, witness (BEWIESEN).**
- `contract`: Equiv Sol{q⋆ = 0, q_j = 0} ≃ Sol'{y ∈ ker λ, q_j(y + q⋆(y)d) = 0}. The forward map is x ↦ x + λ(x)d.
- `contract_witness`: the witness is x = y + q⋆(y)·d, one evaluation of q⋆. Hence #Sol = #Sol'.
- n' = dim ker λ = n − 1.
- `qs_killed`, `phase_drop`: q⋆ ↦ 0 under the linear substitution map σ = funLeft ρ. With q⋆ ∈ Q and q⋆ ≠ 0 this gives **h' = dim σ(Q) ≤ h − 1**.
- Because q⋆ ∈ Q|_S vanishes on all solutions, the full system is equisatisfiable with Sol.
- The equivalence needs no degree condition. Degree preservation is exactly (B).

**(E) Preservation of the product-generated representation (BEWIESEN pointwise, `uv_affine_on_slice`, `product_preserved`, `both_factors`).**
- Let s = u·v + ℓ, as in the cases dim C_d ∈ {1, 2} of (C).
- Pattern (A_j(d), B_j(d)) = (1,0): q_j' = b_j·(a_j + s). If lin b_j ∈ span{u,v}\{0}, then on {b_j = 1} the product uv is an affine form L, so q_j' = b_j·(a_j + ℓ + L) is again a product of affine forms. (0,1) is symmetric.
- Pattern (1,1): q_j' = (a_j+b_j+1)(a_j+s). The same argument applies with g = a_j+b_j+1.
- Pattern (0,0): q_j' = q_j.
- **Hull-closed hypothesis used:** whenever c_j ≠ 0, lin c_j ≠ 0. A constant factor would make q_j affine, i.e. an element of Q₀, which Cl has already absorbed (§16, 21.2). Under it, the representation is preserved for all j.
- If dim C_d ≥ 3, then s is affine and preservation is trivial by (A).
- Not shown: that the contracted system is again hull-closed. Cl must run again (§16); this is OFFEN as a property of the composition, though not needed for soundness.

**(F) Complete polynomial-time search within the class (BEWIESEN in prose from (B)/(C)).**
- For fixed d, both conditions are linear in λ ∈ F₂^m:
  - (i) Σ λ_j c_j = 1 as affine functions: n+1 equations;
  - (ii) (Σ λ_j (A_j∧B_j)|_H) ∧ c_k = 0 for a basis c_k of C_d: O(n⁴) equations.
- By (B), the solution set of (i)+(ii) is *exactly* the set of degree-preserving polar contractions along d.
- One Gaussian elimination decides existence and returns q⋆.
- Over the coordinate directions d = e_i (n' = n−1 as a variable elimination) this gives n systems, so the search is polynomial and complete for this class.
- **OFFEN:** the search over all 2^n directions d. Here (i) is bilinear in (d, λ), and the pattern vector (A_j(d), B_j(d))_j can take exponentially many values. No polynomial completeness claim is made for it.

**(G) Comparison with Andraschko–Kreuzer–Long (EXTERN; arXiv:2412.18369, DOI 10.1007/s11786-025-00616-2).** Read verbatim: Abstract, §1–§3 (Def 2.2, Prop 2.3, Alg 3.1/3.2, Prop 3.3). §4–§7 are known only from a summary and were not read.
- d = e_i with Δ_{e_i} q⋆ ≡ 1 ⇔ q⋆ = x_i − h, h ∈ K[X∖{x_i}]. This is exactly a *coherently Z-separating* polynomial with Z = (x_i) (Def 2.2(c)). The contraction (D) is their Z-separating re-embedding (Prop 2.3(a)); its F₂ form with field equations gives the solution bijection.
- Their Alg 3.2 decides via linear interreduction whether the K-span of the generators contains a Z-separating tuple (Prop 3.3). That corresponds to our condition (i).
- **Difference:** our condition (ii) keeps degree ≤ 2 and the product representation as an additional linear constraint. Per the summary (not verified), AKL allow degree growth (Remark 5.4, δ²).
- They work with indeterminates only; our general directions d correspond to a preceding linear change of coordinates.
- Provenance partition:
  - known: re-embedding, separating check (AKL);
  - no prior work found: the polar criterion B_s∧c = 0 and its dimension classification as a degree condition. Searched: research graph — 0 hits for "separating indetermin", "Kreuzer", "Greve", "Raddum", "AND-defin"; "polar form" has 9 nodes, not inspected individually. AKL §1–3 do not contain it.
  - not searched: Greve–Raddum–Fløystad–Ytrehus 2017/2019, AKL §4–7.

**Relation to MI-21/H-21 (no claim).**
- A contraction lowers n and h by 1 each and preserves #Sol and the product representation.
- It is *not* shown that it lowers ν* or the max rank of V. Since rank B_s ≤ 2, the substitution can raise ranks in V' (q_j' = q_j + s·c_j).
- MI-21 remains OFFEN. The global existence of contractions on hull-closed residuals with ν* = ω(log n) is OFFEN. Whether the owner's "Faktorstruktur auf der Geraden" claim follows from this is OFFEN.

## 23.20 Completing the AND elimination (owner 2026-12-05): factors, rank law, counterexample, pivot search, lexicographic potential

Lean: `lean/T363_AndRank.lean`.
- rc=0; no sorry or native_decide.
- Axioms ⊆ {propext, Classical.choice, Quot.sound}.
- `decide` is used only for pointwise identities in ≤ 9 ZMod 2 scalars and for the finite counts in (3).

**(1) Factor preservation (BEWIESEN: `xy_normal`, `both_p`, `L_uv`, `subst_product`; together with §23.19 (E)).**
- Every affected defect (A+ap)(B+bp) with (a,b) ≠ (0,0) has the form (A'+p)·L with L free of p:
  - (1,0): L = B;
  - (0,1): L = A;
  - (1,1): (A+p)(B+p) = (A+p)(A+B+1), so L = A+B+1 (XY = X(X+Y+1)).
- Degree control gives L = αu+βv+γ. For nonconstant L ((α,β) ≠ 0), take
  f_L = α(1+β)(1+γ)·v + β(1+α)(1+γ)·u + αβγ·u.
  Then L·uv = L·f_L holds everywhere. Hence q' = L(A+uv) = **L·(A+f_L)**.

| L | f_L | L | f_L |
|---|---|---|---|
| u | v | v | u |
| u+1 | 0 | v+1 | 0 |
| u+v | 0 | u+v+1 | u |

- L constant:
  - L = 0 is trivial.
  - L = 1 means q = A'+p is affine. That is excluded at a hull-closed fixpoint (§16, 21.2).

**(2) Rank contraction law (BEWIESEN at the matrix level: `decomp`, `rank_law`, `rank_restrict`).**
- Write q = b + p·c with c = α+βu+γv. Then q' = b + η·uv, where η = α+β+γ (deg_control, §23.18).
- **Lower bound.**
  - B_q − B_q' = p∧(βu+γv) + η·u∧v.
  - This 2-form lies in Λ²⟨p,u,v⟩ and is decomposable, with factors given explicitly in `decomp`.
  - Therefore |rank B_q − rank B_q'| ≤ 2.
- **Upper bound.**
  - B_q' = P(B_q + η B⋆)P, where P projects away the p coordinate and B⋆ = u∧v is the polar form of q⋆ = p+uv.
  - Since q + ηq⋆ ∈ Q, rank B_q' ≤ max_{Q} rank.
  - The identity B_q' = P(B_q+ηB⋆)P is derived in prose from q' = b+η·uv; Lean proves the rank step.
- With k := ½·max_{q∈Q} rank B_q, this gives **k − 1 ≤ k' ≤ k (BEWIESEN)**. Ranks are even, so the drop is 0 or 2.
- **ν\* version: BEDINGT.**
  - 2ν\* ≤ 2k holds directly: the packing J\* gives rank 2ν\*.
  - 2k ≤ 2ν\* needs Lovász's theorem "generic rank of Σ x_j a_j∧b_j = 2ν" (EXTERN, not read). Specialising to F₂ cannot raise the rank.
  - Under that theorem, **ν\* − 1 ≤ ν\*' ≤ ν\***.

**(3) Owner counterexample (BEWIESEN: `cex_pivot`, `cex_killed`, `cex_count`; ranks by hand).**
- The system is q₁ = p(1+u), q₂ = (p+v)u, q₃ = uw, q₄ = vt.
- q₁+q₂ = p+uv. After p := uv, q₁ and q₂ vanish identically, leaving uw = 0, vt = 0.
- #Sol = 9 before and after.
- Max rank 4 before:
  - B_{q₁+q₃+q₄} = u∧(p+w) + v∧t, with independent factors.
  - Rank ≤ 4 because the dimension is 5 (odd).
- Max rank 4 after (uw+vt).
- n: 5 → 4. h: 4 → 2 (q₁…q₄ independent; q₃, q₄ independent). k = ν\* = 2 is unchanged.
- **ν\* does not have to drop.** This is consistent with (2).

**(4) Complete pivot search over all directions (BEWIESEN: `pivot_exists`, `two_kernels`, `search_complete`, `L_additive`; closes the OFFEN item in §23.19 (F) for hull-closed systems).**
- Each lin c_j(d) ∈ {0, A_j, B_j, A_j+B_j}, so C_d is spanned by candidate vectors.
  - dim C_d = 1: C_d is one of ≤ 3m lines.
  - dim C_d = 2: C_d is one of ≤ (3m)² planes.
- **Hull-closed excludes the other cases.**
  - dim 0: for genuine products, a constant c_j is 0; then Δ_d q⋆ = 0 ≠ 1.
  - dim ≥ 3: B_q⋆ = 0, so q⋆ is a nonzero affine member of Q|_S, which is excluded.
- For each candidate C:
  - D_C = {d : lin c_j(d) ∈ C ∀j, d ∈ C^⊥} and the pivot space P_C = {q ∈ Q : B_q ∧ c = 0 ∀c ∈ C} are both linear, so Gaussian elimination computes them.
  - On P_C we have B_q(·,d) = A_d(q)·c (dim 1; A_d ≡ 0 in dim 2) and L_d(q) = q(d)+q(0).
  - Both are linear in d on D_C. For L_d this uses B_q(d,d') = 0 on C^⊥ (`L_additive`).
- A pivot exists ⇔ L_d ≠ 0 and L_d ≠ A_d (`pivot_exists`).
- A suitable direction exists ⇔ some basis vector b_i has L ≠ 0 and some b_j has L ≠ A. A witness is then among b_i, b_j, b_i+b_j (`two_kernels`, `search_complete`). This rests on the fact that two proper subspaces do not cover the space.
- **Cost:** O(m²) candidates × poly(n, m). The search is complete for degree-preserving AND pivots on hull-closed systems.
- Not formalized: the soundness of the candidate list. It is the prose argument just given, via §23.19 (A)/(C).

**(5) MI-21 with the lexicographic potential Φ = (ν\*, h, n) (prose; existence OFFEN).**
- **Monotonicity (BEWIESEN, from (2), §23.19 (D) and §20/§18).**
  - Certified affine restriction: ν\* does not increase, because restricting to a hyperplane does not raise rank. h and n do not increase; n drops.
  - AND elimination: ν\* does not increase, h' ≤ h−1, n' = n−1.
  - So every operator step lowers Φ strictly in lexicographic order. At most n + m steps follow without branching.
- **MI-21′ (OFFEN, weaker than MI-21).**
  - Statement: every hull-closed residual with ν\* = ω(log n) admits a polynomially findable, equisatisfiable step that strictly lowers Φ, using AND pivots, certified retractions, or bounded case splits.
  - Then after ≤ n+m unbranched steps, ν\* = O(log n), and 21.7 (3^{ν₀}) decides in polynomial time.
  - MI-21′ removes the requirement that ν\* drop at every step, as the counterexample (3) suggests.
- **What remains open: Coverage.** Every such residual must admit at least one of the operators.
  - §20.4 shows that one-direction retraction alone does not suffice.
  - Whether AND pivots fire on the §20.4 residual is unchecked (the owner rule forbids new experiments).
  - Next probe (discovery, *not run*): run `search_complete` as a Rust implementation on the §20.4 residual (n ≤ 18).
- ρ from V26 Thm 6.2 is not included, because its monotonicity under AND elimination has not been shown.

**Relation to the literature.**
- AKL Prop 2.3 (Z-separating re-embedding) is the algebra isomorphism behind (D). EXTERN; §1–3 read.
- Greve–Raddum–Fløystad–Ytrehus (controlled degree growth): not read; the owner only named it.
- Provenance: rank law (2) and pivot search (4) — no prior work found in the corpus graph or in AKL §1–3. Other sources not searched.

## 23.21 Hull closure is not preserved; the recursive cycle Polar ⇄ PHASE ⇄ XOR with explicit Landau bounds (owner 2026-12-05)

Lean: `lean/T363_HullCex.lean` (rc=0, no sorry, axioms ⊆ {propext, Classical.choice, Quot.sound}).

**(1) Owner counterexample (BEWIESEN: `no_affine_member`, `pivot`, `subst`, `new_affine`).**
- System: q₁ = p(1+u), q₂ = (p+v)u, q₃ = (p+u+1)v.
- No combination λ ≠ 0 has vanishing second differences. So Q₀ = 0 and the system is hull-closed (S = F₂³).
- Pivot q₁+q₂ = p+uv. After p := uv: q₁' = q₂' = 0 and q₃' = v.
- Hence v = 0 is a new affine consequence, and it holds on all solutions.
- This confirms §23.19 (E), "not shown": hull closure is **not** preserved. Cl must run again after every contraction.

**(2) All-direction search.** Already contained in §23.20 (4) (`search_complete`, `two_kernels`, `pivot_exists`): candidate spaces C, D_C, A_d, L_d, and the two-proper-subspaces lemma. No new work is needed.

**(3) The recursive cycle (BEWIESEN in prose from formalized parts; N = |F|, n, m ≤ N).**
- One round:
  1. Cl/PHASE (§16, poly; affine barrier 16.2);
  2. XOR/Gauss: eliminate the new affine equations;
  3. pivot search (§23.20 (4));
  4. if a pivot exists: polar contraction (§23.19 (D)), then go back to step 1.
- **Invariants.** The representation stays product-generated with m' ≤ m generators and affine factors in ≤ n variables, by §23.19 (E), §23.20 (1), and the fact that affine substitution preserves products. **The input size does not grow.**
- **Strict potential.** Every productive round lowers n by ≥ 1:
  - Cl lowers dim S;
  - AND lowers n by 1.
  - So there are ≤ n productive rounds.
  - Φ = (ν\*, h, n) is lexicographically monotone (§23.20 (5)).
- **Costs per round.**
  - T_Cl = O(N^{c₁}): Gaussian elimination on the phase space.
  - T_pivot = O(m²)·T_Gauss = O(m²·N^{c₂}).
- **Reduction phase:** T_reduction(N) ≤ n·(T_Cl + T_pivot) = O(n·m²·N^c) = **O(N^{c+3})**, with c = max(c₁, c₂) fixed. **BEWIESEN** as polynomial; the exponents c₁, c₂ are not computed exactly (OFFEN, mechanical: Gaussian elimination on O(n⁴)×m systems).
- **Result of the cycle:** a *blocked residual*. It is hull-closed, has no degree-preserving AND pivot in any direction, and is equisatisfiable with F. The witness is reconstructed backwards through the contractions in O(n·N) steps (`contract_witness`).
- **Evaluation of blocked residuals.**
  - If ν₀ = O(log N), then 3^{ν₀}·poly (§21.7/21.9).
  - Otherwise **OFFEN**. This is the only open step, the Coverage of MI-21′.

**Provenienz-Korrektur 2026-12-05 (aus `theory/consolidation/DEPGRAPH-FORMAL-T000-T272-2026-12-05.md`, K2/K3; an der Quelle geprüft).**
- Tabellenzeile Z. 577 („AND definition – not used by any current operator“) ist überholt. Die AND-Definition q⋆ = p+uv ist jetzt der Pivot der AND-Elimination (§23.18–23.20).
- Die Slice-Linearisierung L·uv = L·f_L (§23.20 (1), `uv_affine_on_slice`) ist **nicht neu**. Sie ist der Inhalt von `C_T254.contraction_rule` (T254 §9, 2026-12-01): Unter einer 2-Klausel ¬(a=α ∧ b=β) ist a∧b gleich einer affinen Ersetzung.
- Der Polar-Schritt für Produkte (`prod_polar`, `T363R3.shift_prod`) ist ein Spezialfall von `C_T070.residual_conservation` (T70 Thm 2, char 2).
- Neu bleiben aus §23.19–23.21:
  - das kubische Kriterium und seine Klassifikation;
  - das Rang-Kontraktionsgesetz;
  - die vollständige Pivot-Suche über alle Richtungen;
  - das Gegenbeispiel zur Hull-Closure;
  - die Zyklusbilanz.

## 23.22 DNNF-Familie in Exact-One-Sprache (Owner 2026-12-05) — Claude, 2026-12-05

**Lean:** `lean/T363_DnnfFamily.lean`, rc = 0. Axiome nur propext, Classical.choice, Quot.sound; kein sorry, kein native_decide.

**System.** H_G = ∧_{e=uv} E(z_u, z_v, s_e). Nach Elimination von s_e (affin, s_e = 1+z_u+z_v) bleibt Q_G = {z_u z_v : uv ∈ E} auf F₂ⁿ.

| Aussage | Status | Beleg |
|---|---|---|
| (a) E(z_u,z_v,s) ⇔ z_u z_v = 0 ∧ s = 1+z_u+z_v | BEWIESEN (Lean) | `DNNF.encode` |
| (b) z ≡ 0, s ≡ 1 ist Zeuge für jeden Graphen, T = O(n+\|E\|) | BEWIESEN (Lean) | `DNNF.zero_witness` |
| (c) Retraktion z_v := 0 (s neu gelöst) erhält jede Lösung als Lösung; zertifiziert im Sinn von §18.2 | BEWIESEN (Lean) | `DNNF.clear_keeps` |
| (d) d_v = 1, Nachbarn w_i ≠ v paarweise verschieden ⇒ e_{w_i} + d_{w_i} e_v linear unabhängig ⇒ dim C_d ≥ deg(v) | BEWIESEN (Lean) | `DNNF.polar_indep` |
| (e) deg(v) ≥ 3 für ein v mit d_v = 1 ⇒ kein graderhaltender Pivot in Richtung d (dim ≥ 3 ⇒ B = 0, §23.19) | BEDINGT auf (d) + Kubik-Kriterium §23.19 | Papier |
| (f) Q_G hull-closed, Q₀ = 0 (Produkte verschiedener Kanten linear unabhängig, kein affines Element) | BEWIESEN (Papier) | – |
| (g) max rank B_{Σλq} = Rang einer Teilgraph-Adjazenz über F₂; ≥ 2\|M\| für ein Matching M, also k = n/2 bei perfektem Matching | BEWIESEN (Papier, Blockdiagonale) | – |
| (h) ν* = n/2 bei perfektem Matching | OFFEN (nicht geprüft; Lovász-Bedingung wie §23.20) | – |
| (i) DNNF(F_G) = 2^{Ω(n)} auf Expandern | EXTERN (Bova–Capelli–Mengel–Slivovsky) | nicht gelesen |
| (j) DNNF(H_G) ≥ DNNF(F_G): Projektion ∃s und Literal-Umbenennung x = 1+z laufen auf DNNF in Linearzeit | EXTERN (Darwiche) | nicht gelesen |

**Einordnung (Register Zeile 23).**
- Die Familie trennt Darstellungsgröße (DNNF, Zählen/Kompilieren) von der Entscheidung.
- Die Entscheidung ist trivial: Monotone 2-CNF ist immer erfüllbar, und (b) gibt den Zeugen ohne Suche.
- Die Trennung zeigt also nur „S groß ⇏ T groß“. Über BRL sagt sie nichts: Die Instanz endet nach Retraktion (c) bei z = 0 ohne blockierten Rest, ν₀ = 0.
- (e) bestätigt die Owner-Aussage nur für Richtungen, die einen Knoten vom Grad ≥ 3 treffen.
  - Die Owner-Schranke „dim C_d ≥ 4“ braucht Grad ≥ 4.
  - Richtungen, deren Träger nur Knoten vom Grad ≤ 2 trifft, sind nicht abgedeckt; auf d-regulären Expandern mit d ≥ 3 gibt es keine solchen.
  - Für die 4-reguläre bipartite V26-Familie gilt deg ≡ 4, also dim C_d ≥ 4 für jedes d ≠ 0 — die Owner-Aussage ist dort korrekt. Ob diese Familie die Expander-Voraussetzung von Bova et al. erfüllt, ist EXTERN/ungeprüft.

**Lichter–Pago 2025 / §12.** EXTERN, das Papier ist nicht gelesen.
- Der Bezug zu §12 geht nur über die OR-Rekursion SAT(I_t) = SAT(I_X) ∨ SAT(I_Y).
- Theorem S (§3) ist bekannte Kullmann-Theorie (K99 Thm 7.5, siehe Kopf dieser Datei).
- Die von Lichter–Pago betrachteten CSPs mit endlichem Template sind nach Bulatov–Zhuk ohnehin polynomiell (EXTERN). Eine Widerlegung von BLP+AIP-Vollständigkeit ist deshalb keine Untergrenze für die Entscheidung.

**Weitere Owner-Einträge.**
- Arvind–Guruswami O*(1.5^r) für 2-SUB-SAT: EXTERN, ungeprüft. Es ist eine Laufzeitaussage, keine widerlegte Notwendigkeit (so auch CROSS-LAYER-A).
- Cheraghchi et al. MCSP / T90: T90 existiert (Cheraghchi–Hirahara–Myrisiotis–Yoshida, ECCC TR20-103, lokales `paper.txt`); laut T90 vom PI nicht verifiziert. Es ist eine Magnifikations-Implikation (Untergrenze ⇒ P ≠ NP), keine Notwendigkeitsbehauptung über unsere Operatoren. Sie berührt BRL nicht.
