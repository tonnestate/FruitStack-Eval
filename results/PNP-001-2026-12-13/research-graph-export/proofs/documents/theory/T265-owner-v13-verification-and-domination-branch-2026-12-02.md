# T265 — Verification of owner V13 §9.22–9.24 and the domination branch (2026-12-02)

Labels as in T183. Source: owner V13 (`manuscript/PNP-001-V13-owner-2026-12-02.md`). Successor: `manuscript/PNP-001-V14-2026-12-02.md`.

## Verification of owner V13

| Owner result | Verdict |
|---|---|
| Prop 9.23 (K(b) = (3^b + 3)/6; orbit size (3)_j) | PROVED; identical to T264.1, VERIFIED for n ≤ 10 |
| Thm 9.24 (relative-permutation contraction, (3−k)! alignments) | PROVED; identical to T264.2, VERIFIED on 300 graphs |
| Cor 9.25 (clique interfaces of size ≤ 3) | PROVED. Gluing 3-colourable graphs along a clique preserves 3-colourability (standard, FROM MEMORY). Local decisions remain separate costs, as V13 itself states. |
| Thm 9.26 (dominating triangle → 2-SAT) | PROVED. Lists of size ≤ 2 → 2-SAT (Edwards 1986 / Erdős–Rubin–Taylor 1979, FROM MEMORY). Novelty: standard technique. |

Note: my earlier draft `PNP-001-V13-claude-draft-SUPERSEDED-2026-12-02.md` used conflicting theorem numbers. It is superseded by the owner's V13 and by V14.

## T265.1 Domination branch (PROVED; VERIFIED 400/400 graphs, `checks/rgb_domination.py`)

**Statement.** For every dominating set D of G, 3-COL(G) is decided with a witness in time K(|D|)·poly(N).

*Proof.* Enumerate one representative per S₃-orbit of the colourings of D that are proper on G[D]. Every vertex outside D then has a list of at most 2 colours, and list colouring with such lists is 2-SAT. ∎

Consequences:
- Owner Thm 9.26 is the case |D| = 3, D a triangle: one orbit.
- Ore: any graph without isolated vertices has γ ≤ v/2, and a greedy D of that size is found in poly time. This gives T ≤ 3^{v/2}·poly. Known 3-COL algorithms are faster (Beigel–Eppstein O(1.3289^n), FROM MEMORY), so no novelty is claimed.
- Bounded degree: γ ≥ v/(deg + 1). The branch is exponential on expanders. ETH (T261.6) predicts no 2^{o(v)} algorithm by any method.

## Integration into V14

| V14 item | Content | Source |
|---|---|---|
| §9.25, Thm 9.27 | rank surplus | T263 |
| §9.26, Thm 9.28 | RGB work law and interface bound | T264.3–264.6 |
| §9.26, Thm 9.29 | domination branch | T265.1 |
| Prop 11.8 | UB-4 is equivalent to polynomial time | T263.6 |

The introduction (three paragraphs) is unchanged.

**P = NP is NOT established. P ≠ NP is NOT established.**

The unresolved inference is unchanged: realised RGB signatures, or the step-4 work, must be polynomial on bounded-degree expanders and on the 3-SAT reduction images. There Δ, d, the interface width and γ are all linear.
