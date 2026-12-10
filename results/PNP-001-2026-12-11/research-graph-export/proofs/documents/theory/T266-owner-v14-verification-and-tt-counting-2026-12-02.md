# T266 — Verification of owner V14 §9.25–9.29 and the counting strength of exact tensor trains (2026-12-02)

Source: owner V14 (`manuscript/PNP-001-V14-owner-2026-12-02.md`). Successor: `manuscript/PNP-001-V15-2026-12-02.md`.
Claude's own V14 draft is superseded: `PNP-001-V14-claude-draft-SUPERSEDED-2026-12-02.md`. Its sections were renumbered into V15 as §9.30–9.31 and Prop 11.8.

## Verification (by hand)

| Owner result | Verdict |
|---|---|
| Prop 9.27 (MI-1) | PROVED. The three one-hot products sum to a+b+c−2(ab+ac+bc)+3abc; reduced mod 2 this is a⊕b⊕c⊕abc. |
| (MI-3) | PROVED. The centre of the cube gives 2⁻ⁿ·#F. |
| Prop 9.28 (MI-4) | PROVED. Condition on the shared variables. |
| Thm 9.29 (MI-5) | PROVED. A = J − I = 2P − Q with complementary idempotents P = J/3 and Q = I − J/3. |
| Thm 9.30 (MI-7, MI-8) | PROVED (standard TT contraction). |
| Equality TT-rank example | PROVED: rank 2ᵏ in the sequential order, ≤ 2 in the interleaved order. |
| Prop 9.31 (χ(G[K̄_s]) = χ(G)) | PROVED. |

Novelty: the multilinear extension, sum-check, TT and lexicographic products are standard, and V14 cites them as such.

## T266.1 (PROVED)

**Statement.** Exact polynomial TTs for every instance would give polynomial-time computation of #F (MI-8).

#Positive-1-in-3-SAT is #P-complete (Creignou–Hermann 1996, FROM MEMORY). Such TTs would therefore give FP = #P, which is stronger than P = NP. The decision needs only the Boolean support.

## Measurement (VERIFIED finite, `checks/tt_rank.py`)

- Random positive 1-in-3 instances, n ∈ {10, 12, 13}, all cuts of the natural order.
- At every cut, rank over GF(2³¹−1) equals the number of distinct nonzero rows, i.e. the explicit relation size q.
- No rational compression beyond explicit relations was observed. TT gains come from the variable order, not from the field.

**P = NP is NOT established. P ≠ NP is NOT established.**

The open inference is unchanged: polynomial realised interface signatures (or TT ranks in some uniformly computable order) on bounded-degree expanders and on the 3-SAT reduction images.
