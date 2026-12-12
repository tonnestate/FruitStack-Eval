# T137 — Exact-One: coupling-only arguments refuted by the parity twin (2026-11-29)

Status: **REFUTED (approach A, elementary proof); BARRIER (approach B, relativization); CONDITIONAL / KNOWN (approach C, Grohe 2007). No lower bound, no closure.** T127.B(b), (40a), (8) stay OPEN. Novelty: none claimed (folklore / standard CSP theory); this is a filter for the owner question of 2026-11-29.

Owner question: which global coupling property of Positive 1-in-3-SAT forces work that no alternative representation, factorization, implicit structure or temporal closure can reduce to polynomial?

## A. Coupling structure alone (incidence hypergraph H) — REFUTED as a proof route
Twin construction: for an instance Φ with incidence hypergraph H (clauses = hyperedges of size 3), let X_H be the system x_a + x_b + x_c ≡ 1 (mod 2) on the same hyperedges.
- Φ and X_H share every property of H: degrees, multiple couplings per variable, cycles, expansion, treewidth, cut ranks, recursive structure, blow-ups of H, the separated dependency layer D of T136.
- X_H is decided (and solved) by Gaussian elimination over F₂ in O(n·m²) time.
- Hence every argument whose steps depend only on H (and on "every clause couples its three variables") proves the same bound for X_H, which is false. **Any valid lower-bound argument must use a property of the relation E = {100, 010, 001} that parity lacks.**
- Also refutes the "global consistency of local decisions" heuristic: X_H has exactly the same consistency propagation pattern.

## B. Relation alone — BARRIER
The relevant difference between E and parity is algebraic: parity has the Maltsev polymorphism x − y + z; E has only projections (the standard reason 1-in-3-SAT is NP-complete; Schaefer 1978, Bulatov–Jeavons–Krokhin). [Citations recalled, not re-read this round.]
- "E has only projection polymorphisms" is a finite combinatorial fact that mentions no computation. Relative to A = TQBF, CSP(E) ∈ P^A. So the implication "projection-only ⇒ CSP(E) ∉ P" needs a step that fails for oracle machines (non-relativizing).
- On bounded-treewidth instance classes CSP(E) is polynomial (dynamic programming). So the relation alone does not force hardness either.

## C. Relation + unbounded treewidth — survives only conditionally
Grohe (JACM 2007) [recalled, not re-read]: for bounded arity, CSP restricted to a class of instance structures is in P iff the cores have bounded treewidth, unless FPT = W[1]. This combines A and B correctly, but the direction "unbounded treewidth ⇒ not in P" is conditional on FPT ≠ W[1], which already implies P ≠ NP. Making it unconditional for one NP-hard family is P ≠ NP itself.

## Consequence for the mission
The minimal correct shape of a proof: a step that (i) is sensitive to E versus parity (uses the absence of polymorphisms), (ii) needs unbounded treewidth of the instance family, and (iii) is non-relativizing, non-natural and non-algebrizing. No existing PNP-001 result (T130, T134–T136, CTOC, USCCL, Blow-Up Graph) satisfies (i): all of them are relation-insensitive, so all of them are refuted as proof steps by the twin in A.
