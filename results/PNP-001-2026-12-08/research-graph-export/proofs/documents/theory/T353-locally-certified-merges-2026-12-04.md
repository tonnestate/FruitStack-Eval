# T353 — locally certified merges: an elimination law and its obstruction (Claude, 2026-12-04)

Owner directive "Evidence-Driven Discovery of Universal Algebraic Elimination".
Artefacts: `lean/T353_CertifiedMerge.lean` (7 theorems, rc=0, no sorry), `checks/t316/src/bin/t353.rs`,
log `checks/t316/t353-2026-12-04.out` (17 instances, one run each, all rc=0). `t349.rs` unchanged; RustedDuck not called.

## The law (Lean `certified_relation`, `certified_merge`, `local_refutation`)
Let W ⊆ V, ∂W = vertices of W with a neighbour outside W, u, v ∈ W. If every proper colouring φ of G[W] can be replaced by a
proper colouring ψ of G[W] with ψ = φ on ∂W and ψ(u) = ψ(v), then
G is 3-colourable ⟺ G/uv is 3-colourable, and Decode is c(u) := c(v).
With ψ(u) ≠ ψ(v) instead, the edge uv may be added. If G[W] has no proper colouring, G is refuted.
- Degrees of freedom removed: one vertex (log₂3 bits) per merge. Φ = |V| drops by 1.
- Satisfiability preserved; full witness reconstructible; nothing is moved to another register (inverse = one copy).
- Cost of one certificate ≤ 3^{|W|}; with |W| ≤ 13 the whole transformation phase is polynomial.
- Special cases: degree ≤ 2 peeling, dominance (T351), diamond identification.

## Existence (Lean `merge_exists`)
Every 3-colouring of more than 3 vertices has two non-adjacent vertices of equal colour. So on a colourable graph a
solution-preserving merge always exists and Φ can be driven to ≤ 3. The whole difficulty is the size of the certificate W.

## Obstruction (Lean `tree_force`, `tree_no_relation`; general statement proved in prose only)
On a tree with fixed leaf colours, two children coloured t+1, t+2 force the parent to t; by induction any colour can be
forced on any node. Hence if G[W] is a forest whose inner vertices have ≥ 2 leaf-side children, both ψ(u) = ψ(v) and
ψ(u) ≠ ψ(v) can be excluded by a boundary pattern: W certifies nothing. A certificate must contain a cycle, so graphs of
minimum degree 3 and girth > |W| have no certificate of that size. (That 4-chromatic graphs of arbitrary girth exist is
Erdős 1959, cited from memory, not re-read.)

## Experiment (predictions written into the log header before the run)
- P1: girth ≥ 5, min degree 3 ⇒ no certificate with W = N[u] ∪ N[v]. **Confirmed** (Petersen, gp(8,3), gp(12,5): 0 of 300 checks).
- P2: planted instances lose a large part of their vertices. **Refuted in general**: it depends on density.

| Instance | Peeled | Merges | Edges | Kernel | Outcome |
|---|---|---|---|---|---|
| planted:30 (d 4.5) | 12 | 18 | 15 | 0 | decided by transformations alone, verified |
| planted:120 (d 3.0) | 117 | 3 | 1 | 0 | decided by transformations alone, verified |
| wheel:6 | 5 | 2 | 0 | 0 | decided by transformations alone, verified |
| planted:90 (d 3.6) | 53 | 2 | 1 | 35 | kernel closed by search |
| planted:120 (d 4.5) | 26 | 0 | 0 | 94 | no certificate found; 831 pairs over the size cap |
| planted:120 (d 6.0) | 5 | 3 | 1 | 112 | kernel closed by search |
| rand:60 (d 4.0) | 21 | 10 | 8 | 29 | colourable, kernel closed by search |
| rand:60 (d 4.6), rand:60 (d 5.2) | 14 / 13 | 9 / 1 | 10 / 1 | 37 / 46 | **refuted locally**, \|W\| = 12 |
| Grötzsch | 0 | 0 | 3 | 11 | **refuted locally** after 3 certified edges, \|W\| = 10 |
| wheel:5 | 0 | 0 | 0 | 6 | refuted locally |
| circ(13;1,5), circ(30;1,4) | 0 | 0 | 0 | all | nothing certified (girth 4) |
| Petersen, gp(8,3), gp(12,5) | 0 | 0 | 0 | all | nothing certified (girth 5–6) |

Kernels are closed by plain backtracking (budget 2²⁶); that search is not part of the effect.

## What is and is not established
- Established: an exact, reversible, polynomial-time transformation family with a strictly decreasing integer potential;
  it decides some instances completely and refutes Grötzsch and two non-planted random graphs by a local certificate.
- Not established: that every unresolved state admits a certificate of bounded size. The tree obstruction shows it does not
  for bounded |W|; planted:120 at density 4.5 and the circulants are measured examples without one.
- So "every unresolved state admits such a transformation at polynomial cost" fails for local certificates. The existence
  statement holds only with unbounded W, where checking the certificate is the original problem.

## Materially different next construction
Replace the enumerated local certificate by a non-local algebraic one: certify a merge by a bounded-degree polynomial identity
(x_u − x_v, or its (α, β) form, in the colouring ideal) found by linear algebra, so that cycles of unbounded length can enter
the certificate through the cycle space instead of through W. Open: which degree suffices, and whether merges that are safe
but not forced have such certificates.

No P = NP claim.
