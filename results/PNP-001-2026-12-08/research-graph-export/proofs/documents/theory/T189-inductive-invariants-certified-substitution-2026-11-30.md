# T189 — Inductive invariants from certified graph substitution; corrections to T184–T186 (2026-11-30)

Owner order "T188: Inductive Invariants from Certified Graph Substitution". It is numbered T189 here because T188 is already taken by the saturation analysis. Worked by Claude (Opus 5.5); independent review requested. Manuscript v0.92 is unchanged; 40A is not touched.

Evidence:
- `checks/T188/q_check.py` → `q_check.out`;
- `checks/T187/subst.py`;
- `checks/T188/saturation.py`.

## 1. Corrections

**T184 (M5/M6).** M5 is correct as stated (connected, ≥ 1 edge), but the stated scope must be respected. Exact values:

| Graph | |C| | Q |
|---|---|---|
| K1 | 3 | 1 |
| edgeless, n = 3 | 27 | 1 |
| K2 | 6 | 3/4 |
| K3 | 6 | 3/4 |
| K3 + K1 | 18 | 3/4 |
| K3 + K2 | 36 | 9/16 |
| K3 + K3 | 36 | 9/16 |
| P3 | 12 | 9/16 |

General statement (PROVED from M5 + M6, and from Q = 1 for edgeless components because their C is all of F_3^V, which is affine):
- for 3-colourable G with m components that have edges, Q(G) ≤ (3/4)^m;
- equality holds iff every edge-component is uniquely 3-colourable;
- edgeless G has Q = 1.

Hence Q = 3/4 holds iff exactly one component has edges and that component is uniquely 3-colourable; isolated vertices are allowed. K3 + K1 has Q = 3/4 but 18 colourings.

The T184 sentence "the colourable side sits exactly at Q = 3/4" holds only for a connected output instance. In general Q = (3/4)^m.

**T185 (q).1.**
- 2^{(3^k+3)/6} is the number of possible S_3-invariant boundary relations on k terminals, not a representation size.
- One relation needs at most (3^k+3)/6 bits explicitly (one bit per orbit). An implicit description can be much smaller; for example "all terminals pairwise different" has size O(k).
- Correct statement: explicit tables are exponential in k; the class is doubly exponential only in cardinality. Nothing follows about necessary implicit size.

**T185 (q).2 (quantification).** Correct form, PROVED:
- for every pair of time-constructible functions b(n), K(n) with K·3^{c·b} + (construction time of the K elementary relations) ≤ 2^{o(n²)}, every algorithm of that form errs on infinitely many inputs;
- equivalently, no such scheme with b + log K ≤ ε(n)·n² and ε → 0 time-constructible is correct.
- This is an infinitely-often statement, not "for all n", and it concerns explicit tables only.

**T186 Lemma K (separation).**
- (i) Linear complexity L(x) is world-independent. Correct form, PROVED: for every time-constructible ℓ(n) = 2^{o(n²)} there are infinitely many x with L(x) > ℓ(|x|). (Berlekamp–Massey needs a known bound m ≥ L; the earlier wording "L ≥ 2^{Ω(n²)}" omitted the time-constructibility of the bound.) This holds in both worlds.
- (ii) Nonlinear representations: the generalisation in T186 §3 excludes only representations whose construction cost C is bounded in the actual world. It does **NOT** exclude:
  - (a) compact nonlinear representations that exist but are hard to construct;
  - (b) representations constructible quickly only under P = NP.
- Case (b) is exactly what the route needs: under P = NP their construction would yield the contradiction.
- T186 §3's phrase "this includes the nonlinear … types" is therefore limited to unconditionally explicitly constructible representations. The exclusion of all nonlinear representations does not follow.

## 2. Substitution invariance (PROVED)

Operations:
- (B)-substitution (R_H = R_{H'} on the interface);
- exact contraction (folding of bridges and 2-edge cuts, T138 (p.8); this is a (B)-substitution);
- reordering (the relation is order-independent);
- reconnection only when it is a (B)-substitution (arbitrary reconnection is not invariant, T187 counterexample);
- expansion by a component X attached at interface I.

Results:
- **Invariant:** the projection R_G|_O onto the designated output/decision interface O, and with it the decision bit.
- **Expansion law:** adding X preserves R_G|_O for every current state iff the projection of X onto I is total (relation J). Sufficiency: by projection composition. Necessity: if X's projection onto I is not total, some admissible assignment on I is removed. The decision bit is then preserved only by global accident; on the T187 context (edge a–b) it actually changes.
- Hence unbounded growth is allowed exactly with total attachments, interleaved with (B)-steps. The decision is invariant along any such sequence.

## 3. Structure → computation → decision

- **Structural invariant:** equal boundary relations of components (static).
- **Computation invariant:** a family Inv_t over time-cut configurations with Inv_t(z) → Inv_{t+1}(U_t z) (T177 Lemma 177.2, T179).
- **Decision invariant:** Inv_T ⊆ {h = d}, with z*_0 ∈ Inv_0.

Constructive extension (PROVED):
- A finished time block [s,e) is a component with interface (z_s, z_e). Its boundary relation is the graph of U_{[s,e)} (deterministic).
- A (B)-substitution of the block therefore preserves the computation exactly. The structural invariant of a frozen block is a computation invariant for that segment.
- Concatenation gives the full computation invariant: the relation chain.
- The exact decision invariant is the sandwich orbit_t ⊆ Inv_t ⊆ Q_t, with Q_t = U_t^{-1}(Q_{t+1}) (T179).
- Three clocks and process intervals: freezing processes with intervals [s_v, e_v) is the same block substitution. No further derivation exists.

What does **not** follow: compactness. The relation of a block is the full step function on 2^S configurations. The laws preserve exactness, not size.

## 4. P = NP (one item at a time)

- **Verification (PROVED):** a candidate Inv given by a circuit of size s over configurations of size S is checked by Π_1 predicates (base, step, decision). Under P = NP with padding this costs poly(s, S, n).
- **Construction (PROVED, conditional on existence):** "∃Inv of size s with ∀-checks" is a Σ_2 computation of time poly(s, S). Under P = NP, padding gives DTIME(poly(s, S)), i.e. 2^{o(n²)} if s, S are 2^{o(n²)}.
- **Inductive closure and acceptance preservation:** these are guaranteed by the checks, provided they are correct.
- **Existence:** world-independent. NOT derivable from P = NP, nor from our laws:
  - (B)-substitution, folding, blow-up kernel, S_3 two-terminal closure and F_3 identities are exact transformations of explicit graphs. They reduce size only by eliminating bridges, 2-edge cuts and redundant components.
  - The explicit tableau of D_U contains no redundant blocks for the parity family (T188 (3), Lemma 183.10). Time cuts have width S, with no 2-cut reduction.
- **Total cost:** poly(s, S) under P = NP, which is subdiagonal iff s, S = 2^{o(n²)}.
  - For T155's D, S = 2^{an}.
  - s is unknown. Explicitly constructed invariants are ≥ 2^{Ω(n²)} infinitely often (corrected Lemma K / 183.10).

## 5. Required answers

1. **Inductive invariants we already have:**
   - the T177/T179 relation chains;
   - the exact invariant Q_t;
   - T180 cut predicates;
   - the T187 (C0)–(C3) scheme;
   - the (B)-substitution invariant R_G|_O.
2. **Valid for D_U:** all of them, exactly, but only in explicit form of size ≥ 2^{Ω(n²)} infinitely often (parity family).
3. **Additional invariants under P = NP:** none newly in existence. P = NP adds construction and verification in poly(s, S) for every invariant that exists with size s.
4. **Composable:** yes, temporally (relation concatenation) and algebraically ((B)-substitution, total expansion).
5. **Permanent decision while the graph grows:** yes, under total attachments and (B)-steps (§2).
6. **Total cost below diagonal time:** only if a sandwich invariant of size 2^{o(n²)} exists; not established.
7. **Missing step:** a size bound. Some time-uniform family Inv_t with orbit_t ⊆ Inv_t ⊆ Q_t must have a description of size 2^{o(n²)} for D_U. This is the open T180 item "compact cut predicates"; it is not a new obligation. None of our laws bounds the size of implicit objects; all of them act size-preservingly or size-reducingly on explicit graphs only.

No contradiction; P ≠ NP not claimed.

## 6. Independent review (Codex, read-only, 2026-11-30) and resulting corrections

Raw output: session scratchpad `codex-review-T184-189.out` (not part of the corpus).

- CONFIRMED: T184 M0–M7 (M5 as scoped; M6: Q is undefined without colourings); T185 H0–H2, H4, (q) identities, (q).1 correction; T186 §1–§2, the generalisation, (r); T187 §1 (word operations; bit time adds a polylog factor), §2, §3; T188 (1), (3) counting and parity essentiality, (4), (5), (7), P1–P3 as scoped; T189 §1 (T184/T185 q.1), §2 (over all contexts), §3, §4 verification and construction.
- Skipped by the reviewer: the long exhaustive T184/T185 runs, and the asymptotic inputs from T155/T183.

Corrections (accepted):

1. **T186 Lemma K (GAP → closed, PROVED).**
   - The sequence a_t = h(F^t z_0) is eventually periodic (padded terminal states), so its linear complexity L(x) is finite.
   - Massey's theorem: if L(x) ≤ ℓ, then Berlekamp–Massey on any prefix of length ≥ 2ℓ returns the unique minimal LFSR of the whole sequence. Two LFSRs of length ≤ ℓ that agree on 2ℓ terms generate the same sequence. Hence the recurrence is valid through T.
   - Uniform algorithm, for a time-constructible ℓ(n): compute ℓ(n), simulate 2ℓ(n) steps, run BM, then compute a_T by Fiduccia. It is correct on every x with L(x) ≤ ℓ(|x|).
   - Hence, PROVED: for every time-constructible ℓ = 2^{o(n²)} there are infinitely many x with L(x) > ℓ(|x|). This also closes the T189 §1 gap.
2. **T187 Theorem 187.1, T186 §4, T189 §4, T190 Thm 190.2 (GAP → hypothesis made explicit).** The bounds on τ, |Inv|, s, S and on running time must be uniform: time-constructible functions of n that are 2^{o(n²)}. Pointwise per-input existence does not suffice. All four statements are to be read with this uniform hypothesis.
3. **T187 §4:** the upper bound is T_total = O((W + S_graph)·polylog S_graph), not Θ. The 2^{Ω(n²)} statement concerns uniform deciders (infinitely often, time hierarchy).
4. **T188 (2) (REFUTED as a necessity claim, accepted).** Single-valuedness of the *projected* value is sufficient for soundness, not necessary. Witnesses may carry multiple junk components, and soundness only needs every witnessed choice to lead to the correct decision. The text "PROVED necessary" is withdrawn; it now reads "sufficient (T155 C1)".
5. **T188 (6) (GAP, accepted):** "none" refers to the listed laws only (blow-up kernel, folding, two-terminal relations, cut reduction, Mal'tsev/F_3). It is not a statement about all possible laws.
6. **T185 H3 (GAP, accepted):** the restriction on shades must involve shades only and be satisfiable. Restrictions coupling shades to families can change the projection (see H4).
7. **T185 (q).2 (GAP, accepted):** the equivalent formulation keeps the construction-time bound of the elementary relations.
8. **T189 §4 total cost:** "subdiagonal iff s, S = 2^{o(n²)}" is corrected to "if"; the converse is not proved.
