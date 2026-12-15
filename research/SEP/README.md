# SEP

Project initialized 2026-12-15. SEP is a separate public mathematical learning and evaluation collection in FruitStack-Eval. JSP-001 remains the award-screening project. SEP reuses public proof artifacts under their original licenses; it does not appropriate authorship or establish prize priority.

## Imported source assets

255 upstream files plus thirteen SOURCE.json provenance manifests. All 255 copied Git blob SHA values were compared with the original pinned blobs and matched exactly. This is a byte-identity check, not a Lean kernel check.

| Source | Imported files | Scope | License | Learning target |
|---|---:|---|---|---|
| [JSP-000653](upstream/jsp-000653/) | 9 | Lean proof, audit, statement, attribution, build metadata and license | MIT | Coprime decomposition of exact product constraints; finite certificate checking |
| [JSP-000513](upstream/jsp-000513/) | 29 | All project Lean modules, pinned build metadata, README, attribution and license | Apache-2.0 | Palette equivalence, finite constraint representation, graph-coloring witnesses |
| [JSP-000399](upstream/jsp-000399/) | 23 | All 19 problem-specific Lean modules, toolchain, dependency manifest, license and NOTICE | Apache-2.0 | Fixed-order sum moments, power-sum recovery and recursive reconstruction |
| [JSP-000266](upstream/jsp-000266/) | 23 | Finite rational arithmetic and denominator modules, selected analytic prerequisites, pinned dependency metadata, attribution and license | Apache-2.0 | Denominator grouping, exact rational subset-sum representation and combinatorial reductions |
| [JSP-000572](upstream/jsp-000572/) | 15 | Problem-specific Lean sources, build and attribution metadata, comparator and license | Apache-2.0 | Sunflower kernels, matching/transversal certificates and set family reduction |
| [JSP-000393](upstream/jsp-000393/) | 14 | Problem-specific Lean sources, build and attribution metadata, comparator and license | Apache-2.0 | Sparse polynomial support normalization, root multiplicity and bivariate factorization |
| [JSP-000710](upstream/jsp-000710/) | 12 | All problem-specific Lean modules, audit, README and pinned build metadata | MIT | Common-feature tensor rank, successive interpolation and vector sunflower bounds |
| [JSP-000429](upstream/jsp-000429/) | 17 | Earlier credited problem-specific Lean sources, build metadata, original audit logs and reference statement | Apache-2.0 | Prime-power incidence, GCD lattice, divisor aggregation |
| [JSP-000270](upstream/jsp-000270/) | 15 | Local proof sources, build metadata and OAI dependency provenance; external OAI Lean closure not copied | Apache-2.0 | Conditional height-bound transfer and collision-free moment encoding |
| [JSP-000847](upstream/jsp-000847/) | 39 | Complete pinned text source tree, including original logs, attribution and build metadata | Apache-2.0 | Cyclic matching classes, exact clique partition and graph join contraction |
| [JSP-000237](upstream/jsp-000237/) | 35 | Earlier Onishi formalization, complete problem-specific Lean modules and pinned build metadata; paper and scripts excluded | MIT | Interaction-modulus compression, coprime components, sparse separation-mask DP and exact coverage histogram |
| [JSP-000394](upstream/jsp-000394/) | 13 | All problem-specific Lean modules, original licenses, NOTICE and pinned build metadata; CI excluded | MIT / Apache-2.0 | Periodic tensor contraction and prefix budgets |
| [JSP-000912](upstream/jsp-000912/) | 11 | All problem-specific Lean modules, audit and pinned build metadata | MIT | Dyadic divisor bracketing and reflection compression |

The original repository, full commit SHA, original blob SHAs, award PR and scope are recorded in each SOURCE.json. All original licenses and attribution/NOTICE files selected for these imports are retained. The source files are unmodified. Two imports remain reference collections rather than standalone verified builds: JSP-000399 now contains all problem-specific modules but not the full parent-project build configuration; JSP-000266 retains selected modules rather than the complete asymptotic proof. Fetch missing dependencies from the pinned upstream repository under its terms. The JSP-000653 package includes the main proof and audit files plus build metadata, not every upstream ancillary file. JSP-000513 includes all project Lean modules and build metadata but not all auxiliary audit scripts. None of the builds has been executed in SEP. JSP-000429 retains original verification logs but not external dependencies or ancillary scripts. JSP-000270 is a partial reference collection: 850 OAI Lean dependency files are not included; Challenge.lean is a statement placeholder. Its external height theorem has not been independently validated in SEP.

JSP-000632 / PR #5508 is reference-only: its pinned repository license could not be established. No source code copied. https://github.com/TheJustinSunPrize/awards/pull/5508

JSP-000573 / PR #4562 is also reference-only: no LICENSE file could be retrieved at the pinned revision; no code was copied. The modular Frankl–Wilson theorem remains a relevant reading target. https://github.com/TheJustinSunPrize/awards/pull/4562

JSP-000070 / PR #5060 is reference-only: LICENSE could not be retrieved at the pinned revision of CreizyLabs/bounty_solves. No code copied. https://github.com/TheJustinSunPrize/awards/pull/5060

## Research reuse gates

1. Read exact theorem and proof assumptions; distinguish finite witness, asymptotic theorem, and claim of novelty.
2. Compare with existing algebraic kernels and research before implementing anything. Extract mathematical identities rather than duplicating a solver.
3. For each reusable method record domain, invariants, counterexamples, complexity bounds, dependencies, and test fixtures.
4. For eventual software implementation use Rust only; Lean remains the proof format. No production software is added to FruitStack-Eval, which is an evidence repository. No CI or paid run authorized.
5. For proof evaluation separate proof-visible verification and repair from blind solving. Audit axioms and reproduce kernel checks; a copied proof is not a new scientific result.
6. Keep author attribution, license notices, and original priority evidence; do not claim others' work or upload proprietary results to this public branch.

## Method extraction and source inventory

- [Exact reduction identities and counterexample fixtures](methods/SEP-001-exact-reduction-identities.md): subset-sum moment recurrence, finite palette normalization, exact rational grid and quotient-fiber aggregation.
- [555 open PR source inventory](open-pr-source-index-2026-12-15.csv): all open PRs, public source repository and commit candidates extracted from their descriptions. These are unverified metadata; topic hints use title keywords and are not exhaustive.

- [Prime-layer certificate](methods/SEP-002-prime-layer-certificate.md): exact modular peeling criterion, sufficient-condition proof and counterexamples.

- [Sparse normalization and sunflower certificates](methods/SEP-003-sparse-normalization-and-sunflower-certificates.md): four exact mathematical derivations with assumptions and counterexample fixtures.

- [Diagonal tensor rank certificates](methods/SEP-004-diagonal-tensor-rank-certificates.md): common-feature rank obstruction, modular intersection rank bound and quantitative sunflower feature count.

- [Divisor aggregation and collision certificates](methods/SEP-005-divisor-aggregation-and-collision-certificates.md): prime-power incidence, exact GCD join aggregation and histogram inversion, bounded moment encoding and conditional height-bound transfer.

- [Exact clique factorization and edge ownership](methods/SEP-006-exact-clique-factorization.md): cyclic matching classes, certified triangle packing, and exact bilinear graph join contraction.

- [Interaction moduli and exact residue histograms](methods/SEP-007-interaction-moduli-and-residue-histograms.md): interaction-modulus compression, coprime component factorization, sparse separation-mask DP and binomial histogram inversion.

- [Periodic contraction and dyadic divisor certificates](methods/SEP-008-periodic-contraction-and-dyadic-divisor-certificates.md): strided CRT orbit contraction, monotone prefix-budget transfer, constructive dyadic bracketing and divisor-gap reflection.

- [Polynomial bound audit](methods/SEP-009-polynomial-bound-audit.md): tighter Schinzel–Zannier sparsity bound, 2026 high-power deterministic PIT/reconstruction, updated output-sensitive sparse multiplication literature, elementary hitting certificates and complexity barriers. Literature review only; no new source import.

## Domain research

- [Physics](physics/README.md): mathematical physics and rigorous transfer bounds.
- [YM-001 mass-gap frontier](physics/yang-mills/STATUS.md): public source-pinned snapshot through D270; no new research cycle.
- [Prime numbers](number-theory/primes/README.md): exact arithmetic, prime-counting bounds and polynomial/subexponential complexity audit.

## Existing screening evidence

- [Competition/PR index](../JSP-001/open-pr-screen-2026-12-15.csv): title screening of 555 open PRs against 293 JSP candidates.
- [Initial reuse audit](../JSP-001/pr-reuse-audit-2026-12-15.md): license/priority review of the five initial PRs.
- [Proof reconstruction](../JSP-001/competition-audit-and-proof-653-2026-12-15.md): known lower-bound construction and remaining asymptotic obligation.

Status: expanded import completed and byte-identity verified (255/255 source files). No Lean compilation, new mathematical prize result, or Rust integration claimed. The other PRs have not all been individually audited.
