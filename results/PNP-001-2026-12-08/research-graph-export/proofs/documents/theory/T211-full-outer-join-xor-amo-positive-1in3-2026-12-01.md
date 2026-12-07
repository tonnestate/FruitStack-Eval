# T211 — FULL OUTER JOIN of XOR-SAT and AMO-2-SAT for positive 1-in-3 (2026-12-01)

**Source.** Owner message of 2026-12-01: back-transfer of the RustedDuck FULL OUTER JOIN law (28 Nov) to positive 1-in-3. It replaces the INNER JOIN view of T210.

**Worked by** Claude (Opus 5.5). Check: `checks/T211/outer_join.py` → `outer_join.out` (600 brute-force instances, N ≤ 12).

**Scope.** Positive 1-in-3 only (T208). No clocks, no new obligation.

## 1. Owner claims (CONFIRMED)

| Claim | Status |
|---|---|
| Exact-One = XOR(x⊕y⊕z=1) ∧ AMO (three 2-clauses ¬x∨¬y) | PROVED: odd sum with ≤ 1 one is exactly one |
| Four join states; FULL OUTER = A ∪ B | PROVED (definitions) |
| max(0, a+b−2^N) ≤ c ≤ min(a,b) | PROVED (inclusion–exclusion); check: 0 deviations |
| A \ B = ∪_j E_j, E_j = {x∈A : x_{C_j} = 111} | PROVED: inside A a clause sum is 1 or 3 |
| #SAT = 2^{N−r₂} − \|∪E_j\| (A consistent) | PROVED; check: 0 deviations |
| max(0, \|A\|−Σ\|E_j\|) ≤ #SAT ≤ \|A\| − max\|E_j\| | PROVED (Bonferroni order 1); check: 0 deviations |
| Left anti join non-empty: polynomial | PROVED: E_j = A ∩ {x_a = x_b = 1} (x_c forced), Gaussian elimination |
| Right anti join non-empty: polynomial | PROVED, and **trivial**: 0 ∈ B \ A whenever M ≥ 1 (check: never empty) |

## 2. Additions (PROVED)

- **Degree 2.** On A, x_c = 1⊕x_a⊕x_b, so 1_{E_j} = x_a x_b. Hence SAT ⟺ the F₂ function Π_j (1 + x_{a_j} x_{b_j}) is not identically 0 on A (check: 0 failures). This is a system of quadratic conditions on an affine space.
- **Exact formula = arrangement Möbius sum.** Full inclusion–exclusion over clause subsets collapses to #SAT = Σ_{X ∈ L} μ(0̂, X)·|X| over the intersection lattice L of the affine subspaces E_j in A (finite-field method). This is the F₂ counterpart of the F₃ matroid identity T209 I1 (χ_M(3)/2), not an independent computation route. |L| is exponential on hard families, as in T209 §2.
- **b is not available.** b = |B| counts independent sets of the clause graph (monotone #2-SAT), which is #P-complete (Valiant 1979; not re-checked). The bound a+b−2^N therefore cannot be evaluated in general.
- **The first-order lower bound is weak.** If the E_j are in general position, |E_j| ≈ |A|/4, so |A| − Σ|E_j| > 0 needs M ≲ 4. Check: positive in 113/600 instances, all with M/N ≤ 0.75, all SAT. It never certifies anything on dense instances. Higher Bonferroni orders converge to the Möbius sum above.

## 3. Classification (PROVED)

- All bounds in §1 are bounds on the **count** c of one existing finite set. They are consistent by construction (c exists), so they can **never** contradict each other. They do not touch the cost of deciding c > 0.
- What P ≠ NP needs, in this language: no polynomial algorithm decides whether the affine space A is covered by the codim-≤2 affine subspaces E_j. Its UNSAT certificates are proofs of A ⊆ ∪E_j.
- **Natural porting target (NOT REVIEWED, from memory).** Covering an affine space by affine subspaces is the native language of Res(⊕) / Res(lin F₂). Known lower bounds there are per proof system: tree-like Res(⊕) (Itsykson–Sokolov), regular Res(⊕) (Efremenko–Garlík–Itsykson, STOC 2024), bounded-depth Res(⊕). By Cook–Reckhow (T208 §6) these bound proof systems, not algorithms. NP ≠ coNP would be stronger than P ≠ NP.
- **The left anti joins being polynomial does not help.** Each E_j alone is easy, and so is every intersection. The difficulty is the covering question for the union, i.e. the size of L. This is the same localisation as T209/T210, now in F₂ form.

## 4. Verdict

- The FULL OUTER JOIN transfer is CONFIRMED and keeps all information (owner, correct).
- Corrections: the right anti join is trivially non-empty; b is #P-hard; the first-order lower bound is non-zero only for M ≲ 4.
- New identification: positive 1-in-3 = covering of an affine F₂ space by codim-≤2 affine subspaces, indicator degree 2. The exact count is the arrangement Möbius sum, the F₂ twin of T209.
- Upper and lower bounds on c exist, but bounds on a count cannot contradict each other. No cost bound. OPEN; P ≠ NP not claimed.

## 5. Owner follow-up: overlaps as witnesses (2026-12-01)

**Checks.** `checks/T211/tree_witness.py` → `tree_witness.out`; `checks/T211/tree_nontrivial.py` → `tree_nontrivial.out`.

**Confirmed (PROVED):**
- |∩_{j∈J} E_j| = 2^{N−r_J} or 0, from Gaussian elimination.
- **Hunter–Worsley.** For every spanning tree T of the overlap graph, |∪E_i| ≤ Σ|E_i| − Σ_T |E_i∩E_j|. So #SAT ≥ |A| − Σ|E_i| + Σ_T|E_i∩E_j|, and a positive value is a poly-checkable SAT witness without an assignment.
- **Exactness.** Suppose E_i∩E_j ⊆ E_k for every k on the tree path i–j. Then for each point x the sets containing x form a subtree, and the tree formula is exact. If it equals |A|, that is an UNSAT witness. The inclusions are rank checks, O(M³) of them.

**Additions (PROVED):**
- **Exactness test without path conditions.** For each covered x, the tree edges inside {i : x ∈ E_i} form a forest on deg_x nodes. So Σ_T |E_i∩E_j| ≤ Σ_x (deg_x − 1), with equality iff every such set is a subtree.
  - Hence the maximum-weight spanning tree (Kruskal on |E_i∩E_j|) is exact iff **any** exact tree exists.
  - Its existence means the family {E_j} has a junction tree, i.e. it is α-acyclic.
- **Combination with T210.** This is exactly the acyclicity under which Yannakakis evaluates joins in polynomial time. The RustedDuck relational law reappears as the condition on the witness.
- **Incompleteness.** Three failure sets that intersect pairwise but have no common point force a triangle in every per-point structure, so no tree is exact. With the E_j alone, the system is not complete.
  - The general form (abstract tubes, Naiman–Wynn; NOT REVIEWED) allows complexes with per-point Euler characteristic 1. The per-point condition is then no longer a set of pairwise rank inclusions.

**Owner instance (correction).**
- |A| = 2 and |E_{aef}| = 2 = |A|: the XOR system already forces a = e = f = 1. A single failure set covers A, so UNSAT follows from one rank computation.
- The tree witness is correct but not needed. The instance is not a test of the overlap mechanism.

**Measurements (evidence, N ≤ 14, random instances; not a proof).**
- Raw: every UNSAT instance had an exact tree after pruning contained sets. This is mostly trivial: at small N one E_j often equals A.
- Non-trivial UNSAT (no single E_j = A): 185 instances, of which 176 have an exact tree witness. The rate falls with dim A:
  - dim 2: 86/86
  - dim 3: 44/48
  - dim 4: 28/31
  - dim 5: 10/12
  - dim 6: 8/8
- Sizes are too small for any extrapolation.

## 6. Classification

- The witness system "pruned E_j family + junction tree + rank checks" is a sound, poly-verifiable, incomplete Cook–Reckhow-type system.
- Completeness with polynomial witnesses for all UNSAT instances, by this or any extension, would give NP = coNP. Polynomial witnesses plus polynomial search would give P = NP.
- A super-polynomial lower bound for this system is a legitimate per-system result. It is not P ≠ NP (T208 §6).
- Open and measurable: on which families does the cover lose α-acyclicity, and does adding auxiliary subspaces (intersections, refinements as in parity decision trees / tree-like Res(⊕)) restore it at polynomial size?
