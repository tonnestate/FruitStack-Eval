# Cross-session research backlog

States indicate independently verified implementation, not mathematical novelty. Source: session assignments and PNP research register; prior results are pointers, not automatically verified.

| State | Work |
|---|---|
| IMPLEMENTED | Automatic affine direction candidates from the polar kernel, followed by bounded signed-clause witness search and independent direction checks; `pnp_kernel.rs --expand` on T316 found input rank 1 for inputs 5,11. No completeness or solver integration claim. |
| ACTIVE | Connect adaptive fiber kernels to actual PNP Exact-One constraints and certified feasible witnesses |
| IMPLEMENTED | Remove fixed 64-bit support limits in the new circuit representation; existing kernels remain unchanged |
| IMPLEMENTED | Factorized circuit integration and exact integrability checks subject to an explicit expansion budget |
| UNTOUCHED | General Lean theorem for symbolic drift integration |
| UNTOUCHED | Certified adaptive rank-increasing witness discovery |
| VERIFIED | Detect a constant-one vector in the regional transition span; export and independently check a coefficient certificate and feasible witnesses. T316 certificate is a single parity-clause contradiction; it is not evidence of a general speedup. |
| UNTOUCHED | Global completeness certificates for implicit feasible input regions |
| IMPLEMENTED | Projector intersection compression for a certified quadratic affine input region; generic spanning implication Lean-checked; coefficient certificates not yet exported (FIBER_PROOF.md) |
| IMPLEMENTED | Exact intersection cardinality of selected fixed input fibers via existing RustedDuck block contraction, including free-variable multiplicity; bounded states and u128 overflow fail closed. General symbolic partial trace remains open. |
| IMPLEMENTED | Reuse existing RustedDuck quadratic phase sums and compare with contraction on small instances; existing phase kernel has a 128-variable limit. |
| IMPLEMENTED | Complementary non-coordinate parity masks added to existing exact fiber contraction; exhaustive control verifies recombination. Automatic synthesis, general masks, performance and solver comparison remain open. |
| UNTOUCHED | Compress outer phase sums without exhaustive enumeration |
| UNTOUCHED | Automatic nonlinear block detection with exact certificates |
| UNTOUCHED | ZH-inspired rewrites and scalar-semantics checks |
| UNTOUCHED | Stabilizer representations of affine fibers |
| UNTOUCHED | Tensor contraction order and exact counting comparison |
| UNTOUCHED | Exact affine hull from witnessed lower and certified upper spaces |
| UNTOUCHED | Productive conditional certificate discovery and global defect cancellation |
| UNTOUCHED | Exact semantic stabilizers from feasible clause positions |
| UNTOUCHED | Recursive lifting support growth and exact affine consequences |
| UNTOUCHED | Complementary certificate transport and verifier |
| UNTOUCHED | Learned operator selection with exact verification |
| UNTOUCHED | Counterexample-guided residual learning and independent controls |
| UNTOUCHED | Certified model counting and residual uncertainty |
| UNTOUCHED | TRACE-2 / RGB defect transport and reconstruction costs |
| UNTOUCHED | Review T002 correction and defect ledger against original artifacts |
| UNTOUCHED | Recover BTC-02 original metric and classify residuals |
| UNTOUCHED | Audit forward SHA-256 against public test vectors |
| UNTOUCHED | Comparative PNP benchmarks including preprocessing and peak memory |
| UNTOUCHED | Review existing register for remaining session obligations and cross-reference evidence |

Do not infer completion of older assignments from this list. Existing research register: ../../protocol/RESEARCH-REGISTER/register.jsonl.

## Current evidence and limitations

2026-12-15: Two-output parity masks use exact bijective substitution before existing block contraction; a deterministic pair-incidence heuristic proposes candidates. A bounded adaptive fallback is wired into the research fiber-kernel executable and verified on a small synthetic example, not integrated into the general PNP solver. On the existing T316 z4-k4 fixture, a transition contradiction short-circuits the adaptive path; separately, the top pair and unfiltered baseline both exhausted a 256-state budget. No speedup is established. Nonlinear selectors, independent memory accounting, full certificate costs, and optimal selection remain open. Details: `FILTER_RESEARCH.md`.

2026-12-15: A complete-cost comparison on a six-variable synthetic system with no unused variables showed the fallback slower in one local release run (178.6 ms versus 94.0 ms across 2,000 calls). Both results equal exhaustive enumeration. The fallback always tries direct contraction first, so it cannot save work on that first contraction. This is a limitation of that implementation, not a general impossibility result. Details and omitted costs: `FILTER_RESEARCH.md`.

`circuit.rs` has bounded exact ANF verification and tests including 130 variables. Budget exhaustion returns unknown; no general efficient circuit identity test is claimed. `pnp_kernel.rs` reads T316 Exact-One fixtures and checks affine-region feasibility from witnesses at weight at most two. The automatic expansion is greedy; failure is inconclusive. The implementation uses its own bounded search and is not yet integrated with the existing PNP solver. No global proof for arbitrary feasible input regions has been implemented.

Run from `checks/t316`: `cargo test --offline --bin fiber_kernel` and `cargo run --offline --release --bin fiber_kernel -- z4-k4-sat.cnf 5,11 --expand-count`. On the existing fixture the transition span certifies an empty intersection of the two fibers in the discovered rank-one input region. The unshortened contraction exceeded 65,536 states; this is not a global feasibility or performance claim. The output count is restricted to that certified region.

- Identified-form reduction in filtered factors: IMPLEMENTED; exact branch counts VERIFIED on 1,890 small synthetic cases. End-to-end advantage, Lean proof, memory and general PNP solver integration remain UNTOUCHED.
- Identified-form contraction reservation: VERIFIED for a single factor and both parity branches; uncompressed budget 2 versus compressed budget 1. This does not improve the unfiltered baseline, and provides no end-to-end speedup. General block-partition behavior remains open.
