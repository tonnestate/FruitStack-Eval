# T221 — Energy on Ω; Universal Blow-up × contraction width (2026-12-01)

**Source.** Owner message of 2026-12-01: work on the existing universal graph Ω instead of building new graphs (architecture correction accepted).

**Worked by** Claude (Opus 5.5). Corpus refs: "Every Basis Sees the Blow-Up" (T174 §1: H_B ⊇ G[K₂], min_B tw(H_B) = 2tw(G) + 1); T47 control.

## 1. Accepted / PROVED

- The architecture correction is accepted: Ω is the infrastructure. T218–T220 built auxiliary run graphs, and the potential/flow witnesses of T220 should be stated on Ω's Exact-One system.
- E_Ω(x) = Σ_C (Σ_{v∈C} x_v − 1)² is integer-valued, so SAT ⟺ min E_Ω = 0 and UNSAT ⟺ min E_Ω ≥ 1. PROVED. The T214/T215/T220 integrality rule applies directly on Ω.

## 2. Combination (PROVED, per method)

- **Blow-up × T215.** Every basis B has tw(H_B) ≥ 2tw(G) + 1. Exact contraction, junction-tree, factorised-join and fixed-order methods on Ω therefore cost ≥ 2^{Ω(tw(G))} in their width parameter, **for every basis choice**. A basis change cannot avoid the width.
- For D_U's tableau graph (time × tape), tw(G) = Θ(min(time, space)). Width-based self-completion on Ω therefore costs exp(Ω(space)).
- **Limit (T47 control, owner).** Cubic bipartite expanders have width 2tw(G) + 1 = Ω(v) yet are coloured by BFS in O(v + |E|). A width lower bound bounds width-based methods, not the problem.

## 3. Verdict

- On Ω the blow-up theorem is an unconditional lower bound for every width-based self-completion, independent of the basis. This is a genuine combination of T174 and T215.
- The missing derivation is unchanged: a self-completion on Ω whose cost stays below the hierarchy bound, or a proof that P = NP forces one. That is (B)/(W), non-relativising.
- The self-completion must be **non-width-based**, as BFS is on bipartite graphs. Algebraic cancellation (T199 F₃, T212 F₂) is the corpus's only such mechanism.
- OPEN; P ≠ NP not claimed.
