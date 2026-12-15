# SEP

Project initialized 2026-12-15. SEP is a separate public mathematical learning and evaluation collection in FruitStack-Eval. JSP-001 remains the award-screening project. SEP reuses public proof artifacts under their original licenses; it does not appropriate authorship or establish prize priority.

## Imported source assets

30 upstream files plus four SOURCE.json provenance manifests. All 30 copied Git blob SHA values were compared with the original pinned blobs and matched exactly. This is a byte-identity check, not a Lean kernel check.

| Source | Imported files | Scope | License | Learning target |
|---|---:|---|---|---|
| [JSP-000653](upstream/jsp-000653/) | 9 | Lean proof, audit, statement, attribution, build metadata and license | MIT | Coprime decomposition of exact product constraints; finite certificate checking |
| [JSP-000513](upstream/jsp-000513/) | 7 | Selected graph/list-coloring modules, attribution and license | Apache-2.0 | Palette equivalence, finite constraint representation, graph-coloring witnesses |
| [JSP-000399](upstream/jsp-000399/) | 7 | Selected reconstruction modules, license and NOTICE | Apache-2.0 | Fixed-order sum moments, power-sum recovery and recursive reconstruction |
| [JSP-000266](upstream/jsp-000266/) | 7 | Selected exact rational arithmetic and denominator modules, attribution and license | Apache-2.0 | Denominator grouping, exact rational subset-sum representation and combinatorial reductions |

The original repository, full commit SHA, original blob SHAs, award PR and scope are recorded in each SOURCE.json. All original licenses and attribution/NOTICE files selected for these imports are retained. The source files are unmodified. Three imports are deliberately partial reference collections and are not independently buildable projects; fetch missing dependencies from the pinned upstream repository under its terms. The JSP-000653 package includes the main proof and audit files plus build metadata, not every upstream ancillary file.

JSP-000632 / PR #5508 is reference-only: its pinned repository license could not be established. No source code copied. https://github.com/TheJustinSunPrize/awards/pull/5508

## Research reuse gates

1. Read exact theorem and proof assumptions; distinguish finite witness, asymptotic theorem, and claim of novelty.
2. Compare with existing algebraic kernels and research before implementing anything. Extract mathematical identities rather than duplicating a solver.
3. For each reusable method record domain, invariants, counterexamples, complexity bounds, dependencies, and test fixtures.
4. For eventual software implementation use Rust only; Lean remains the proof format. No production software is added to FruitStack-Eval, which is an evidence repository. No CI or paid run authorized.
5. For proof evaluation separate proof-visible verification and repair from blind solving. Audit axioms and reproduce kernel checks; a copied proof is not a new scientific result.
6. Keep author attribution, license notices, and original priority evidence; do not claim others' work or upload proprietary results to this public branch.

## Existing screening evidence

- [Competition/PR index](../JSP-001/open-pr-screen-2026-12-15.csv): title screening of 555 open PRs against 293 JSP candidates.
- [Initial reuse audit](../JSP-001/pr-reuse-audit-2026-12-15.md): license/priority review of the five initial PRs.
- [Proof reconstruction](../JSP-001/competition-audit-and-proof-653-2026-12-15.md): known lower-bound construction and remaining asymptotic obligation.

Status: initial import completed and byte-identity verified. No Lean compilation, new mathematical prize result, or Rust integration claimed. The other PRs have not all been individually audited.
