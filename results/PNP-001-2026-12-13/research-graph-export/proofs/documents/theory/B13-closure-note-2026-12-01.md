# PNP-001 closure note (2026-12-01)

**Result: P ≠ NP is NOT established.**

## The one open statement
(W) If a fast searcher S_V for a uniform, sound certificate format V exists (fixed number of quantifier blocks, budget B = 2^{o(n²)}), then V is complete on the diagonal input x* of D_U against S_V. Clock: τ₂ = n·2^{n²}.

- (W) is literally equivalent to "no fast searcher exists". It is the whole problem, not a remaining step (T183 §43, T254 §4).

## Proved half (under the assumption)
- 183.59/183.60: every such V is incomplete on its own diagonal. Soundness of the trace format: 183.58, by induction on t.
- External review (3 independent answers, 2026-12-01):
  - (a) Running time of M_k ≤ τ₂ holds, since poly(B)^{c} = 2^{O(n^{3/2})} ≪ τ₂. The objection "τ₂^{(a+δ)^q}" assumes the run is unrolled, which the format excludes (183.58).
  - (b) Soundness is a hypothesis on V; for the trace format it is proved in 183.58.
  - (c) The choice of x_{k,n} is standard.
  - (d) c_k depends on V. The statement is per V; B^{c_k(V)} = 2^{o(n²)} still holds.
  - Verdict: CORRECT.
- The reviewers did not read the text; the check is against the definitions only.

## Novelty of 183.60
- The exact formulation was not found by any of the three reviewers.
- The mechanism is Hartmanis-type diagonalisation against proof search (Hartmanis–Hopcroft 1976; Hartmanis 1978), applied to size-bounded certificates. It is related to time-bounded Kolmogorov complexity (Kt/KT, Allender et al.).
- T183 itself records that 183.59 relativises (TQBF). It is therefore a forced property, not a source of contradiction.
- Assessment: known in its mechanism, formulation not found. It is not a breakthrough.

## Constructed and kept (tools, not proof goals)
- T254 §9–§14:
  - certified affine contraction;
  - guarded affine composition with SLP sharing;
  - addressable invariant and pivot parametrisation;
  - affine hull via ker Qᵀ and loss rank rank(L₂Q₁ | Q₂).
- T256: 256.11–256.17.
- Bounds:
  - L1–L5 (BOUNDS-LEDGER);
  - k ≥ F_m(w)/m;
  - k·d ≥ 2^{Ω(n^{3/2})} for functional inheritance.

## Not reused
- 61 closed-not-reused candidates: all 445 closing nodes are CLAIMED. None concerns (W).
- 61 rerun missions: no PNP contribution so far (the two PNP reruns are pending).
