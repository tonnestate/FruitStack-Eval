# T358 — integrated execution path and its cost decomposition (Claude, 2026-12-04)

Owner directive "Original Polynomial Execution Objective": build the whole compile→project→filter→morph→join→decode path
and account for every operation, with the rule "do not hide exponential work inside symbolic operators, dictionaries,
quantum preparation or decoders." T349–T357 and V26 unchanged; RustedDuck read-only (own F₃ Gauss here, result-verified).
Artefacts: `lean/T358_ExecutionPath.lean` (6 theorems, rc=0, no sorry), `checks/t316/src/bin/t358.rs`, log
`checks/t316/t358-2026-12-04.out`.

## The system (one uniform algorithm, all six stages wired)
The solution family is carried as a **union of R affine F₃ cosets** — the "algebraic dictionary". Every stage acts on the
compressed cosets directly, never on materialised colourings.
- **Compile** (recognise once): peel degree ≤ 2 exactly (inverse kept), map the |V'| = d live vertices to colour
  variables c ∈ F₃. Cost counted; O(n²).
- **Project** (4K potential): the 3^d potential family is the single top coset — represented, not materialised. Cost 1.
- **Filter + morph + join**: process each edge on the cosets. Over F₃, c_u ≠ c_v is **not** affine: one coset splits into
  exactly two (c_u − c_v = 1) ∪ (c_u − c_v = 2) (T358.edge_split) — the RGB sign families. Each piece is one F₃ Gaussian
  elimination (T358.affine_intersection); compatible cosets (dedup by RREF key) pass unchanged.
- **Decode**: read a point from any surviving coset, invert the morph (defect q := 0, T357) and the peeling, verify on G.

## Cost decomposition (the point of the cycle)
Lean `total_le`, `path_poly`: if every stage costs ≤ K·R·n^k then T_total ≤ 6·K·R·n^k. In `t358` the compile, project,
filter, join and decode op-counts are each polynomial in d and R. **The only quantity that can grow exponentially is R, the
number of cosets in the dictionary.** Measured, one run each:

| Instance | kernel d | R_max | outcome | T_total ops |
|---|---|---|---|---|
| cycle:7, cycle:30 | 7 / 30 | 1 | colourable, witness verified | 78 / 1021 |
| K₄, wheel:5, Grötzsch | 4 / 6 / 11 | 8 / 16 / 384 | not colourable (dictionary empties) | ≤ 7·10⁴ |
| Petersen gp(5,2) | 10 | 320 | colourable, verified | 8.9·10⁴ |
| gp(8,3) | 16 | 22 016 | colourable, verified | 1.5·10⁷ |
| planted:120 d 3.0 | 19 | 6 144 | colourable, verified | 4.2·10⁶ |
| gp(12,5), circ(30;1,4), planted:30, planted:90 | 24–50 | ≥ 2·10⁵ (cap hit) | undecided within cap | — |

R stays 1 on cycles/forests (the family *is* a single coset) and grows like 2^{branching edges} on the dense kernels
(planted:30 reached 2^18 before the cap). No stage operator hides it: the split is a single logged F₃ elimination.

## Why R is forced to blow up (obstruction, Lean)
`triangle_not_coset`, `triangle_needs_two`: a single coset (nonempty affine set) is closed under x − y + z, but the six
proper colourings of a triangle are not (e.g. (0,1,2) − (0,2,1) + (0,1,2) = (0,0,0)). So already K₃ forces R ≥ 2, and in
general the colouring family is a union of exponentially many cosets. Representing it exactly needs R cosets; the
compression keeps R small exactly when the family happens to be (close to) affine — forests, single cycles — and not
otherwise.

This is the precise, honest localisation the directive asked for: **the exponential is the number of affine pieces needed
to represent a non-affine solution family, and this is a property of the family, not of any operator, dictionary,
quantum-preparation or decoder step.** It is the same wall as T344 (the consistent-α set is not closed under XOR),
T350 (the β-family is a point), T355 (affine invariants are complete but do not shrink the registers), restated as an exact
cost identity T_total = poly(n)·R.

## What is and is not achieved
- Achieved: a single uniform algorithm covering all six stages, with a proven per-stage polynomial bound and an exact
  total T_total ≤ 6K·R·n^k; constructive witness recovery, verified on G; exact feasibility preservation (every stage is an
  equivalence). Five of six stages are unconditionally polynomial.
- Not achieved: a polynomial bound on R. It is provably ≥ 2 and measured to grow exponentially. Bounding R polynomially is
  equivalent to the original problem.

## Next lever (unchanged)
A polynomial R requires representing the non-affine colouring family by polynomially many pieces of a richer but still
poly-checkable class. Affine pieces provably do not suffice. The one class not yet exhausted: quadratic F₃ varieties
(T355 §7) — whether the colouring family of a bounded-degree graph is a union of polynomially many quadratic pieces is open.

No P = NP claim.
