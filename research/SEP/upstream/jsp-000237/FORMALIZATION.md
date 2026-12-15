# Formalization scope and theorem map

All theorem names below are in namespace Erdos278. The main entry point is [verified_maximum_density](Erdos278/Main.lean). Its assumptions are positivity of all moduli and a distinguished index witnessing nonemptiness. It does not assume distinctness, realizability of an optimal graph, or correctness of the model.

Version 1.1 adds the DP entry point [verified_dp_maximum_density](Erdos278/PrimeDP.lean). Its assumptions are `0 < r` and positivity of the original moduli. It proves an attained maximum over DP states and original residue choices, with the ordinary natural-density limit. Version 1.2 adds 18 sparse-interaction theorems. In total the release audits 165 theorems in 26 modules.

| Paper statement | Lean theorem | Source |
|---|---|---|
| CRT and intersection modulus | generalized_crt; solution_iff_modEq_lcm | [Core](Erdos278/Core.lean) |
| Density from the intersection graph | density_eq_graphValue; graph_optimization_exact | [Density](Erdos278/Density.lean) |
| Natural-density limit | density_is_natural_density | [AsymptoticDensity](Erdos278/AsymptoticDensity.lean) |
| Compression and minimality | interaction_compression; interaction_minimal | [Core](Erdos278/Core.lean) |
| Existing pair-period quantity | interaction_eq_gcd_pair_period | [FixedGraph](Erdos278/FixedGraph.lean) |
| Prescribed graph and integer count | fixed_graph_feasible_iff; fixed_graph_integer_count | [FixedGraph](Erdos278/FixedGraph.lean) |
| Pair constraints and continuous indicators | pair_constraint_exact; continuous_clique_indicator | [MILP](Erdos278/MILP.lean) |
| Completeness and sound objective | model_complete; model_objective_correct | [Model](Erdos278/Model.lean) |
| Equality of attainable values | mixed_integer_optimization_exact | [Model](Erdos278/Model.lean) |
| Integer count and coefficient scaling | integer_variable_count; objective_coefficients_integral | [Dimension](Erdos278/Dimension.lean) |
| Attainment of optima | model_maximum_attained | [Dimension](Erdos278/Dimension.lean) |
| Independent components, two-family form | uncovered_component_factorization; component_optima_glue | [Components](Erdos278/Components.lean) |
| Vertices incident to interaction edges | interacting_vertices_bound | [Dimension](Erdos278/Dimension.lean) |
| Common-GCD product optimization | common_gcd_product_optimization; common_gcd_optimum_product_formula | [CommonGCDFull](Erdos278/CommonGCDFull.lean) |
| Local tower including the root | corrected_tower_realizability | [Towers](Erdos278/Towers.lean) |
| Exact example (2,6,10) | example_global_maximum | [Examples](Erdos278/Examples.lean) |
| Local digit partitions and recurrence invariant | local_masks_exact; separation_dp_exact | [PartitionDP](Erdos278/PartitionDP.lean) |
| Finite coordinate schedule and digit witnesses | finite_separation_dp_exact; coordinate_dp_exact | [FiniteDP](Erdos278/FiniteDP.lean) |
| Radix prefixes and shared-digit modular equality | radix_prefix_represents; radix_prefix_modEq_iff | [RadixCoordinates](Erdos278/RadixCoordinates.lean) |
| CRT reconstruction, encoding, and compatibility | radix_digits_reconstruct; radix_residues_encode; radix_compatible_iff | [RadixModel](Erdos278/RadixModel.lean) |
| Reachable masks are exactly realizable masks | radix_dp_realizable_exact | [RadixDP](Erdos278/RadixDP.lean) |
| DP density values and global maximum | radix_dp_density_exact; radix_dp_maximum | [DPOptimization](Erdos278/DPOptimization.lean) |
| Unconditional DP maximum and natural density | prime_dp_density_exact; verified_dp_maximum_density | [PrimeDP](Erdos278/PrimeDP.lean) |
| Coordinate and state counts for every positive input | prime_dp_coordinate_bound; prime_dp_state_bound | [PrimeDP](Erdos278/PrimeDP.lean) |
| Local partition and transition candidate counts | local_masks_card_bound; separation_step_candidate_bound | [PartitionDP](Erdos278/PartitionDP.lean) |
| Coordinate count and explicit exponential transition bound | radix_coordinate_count_le_bit_bound; separation_total_exponential_bound | [DPBounds](Erdos278/DPBounds.lean) |
| Removing isolated moduli and lifting the optimum | isolated_vertices_factorization; isolated_optimum_lift | [SparseDP](Erdos278/SparseDP.lean) |
| Local masks and all intermediate states use permitted edges | local_masks_supported; separation_dp_supported | [SparseDP](Erdos278/SparseDP.lean) |
| Shared digit supports lie in the interaction graph | radix_support_interaction | [SparseDP](Erdos278/SparseDP.lean) |
| Sparse state and transition counts for general radix representations | radix_dp_sparse_state_bound; radix_dp_sparse_candidate_bound | [SparseDP](Erdos278/SparseDP.lean) |
| Sparse bounds for every positive input, including objective candidates | prime_dp_sparse_bounds; sparse_objective_candidate_bound | [SparseDP](Erdos278/SparseDP.lean) |

## Representation

The Lean model has integer residues, fixes one to zero, and uses interaction-modulus bounds. Quotient and edge variables are integers; a constraint forces each edge variable to zero or one. Clique variables range over the real numbers.

A continuous variable is included for every nonempty subset. Singleton indicators are forced to one and pair indicators equal their edge variables, so they can be eliminated without adding integer variables.

Density is a rational number obtained by counting covered points in one period. The natural-number count ratio is then proved to converge to that number as a real limit. The optimization formula is not the definition of density.

The component theorems concern two coprime finite subfamilies; iteration gives the many-component result. The original tower theorem uses finite blocks and parent maps. The new DP development instead uses independent digit equality patterns, and includes their global CRT reconstruction.

## DP representation and bounds

The recurrence starts from the empty separation mask and unions a previous mask with a permitted local mask. Local partitions are represented by maps into `Fin r`, filtered by the number of labels used on the support. Finset deduplicates equal masks. The proof shows these masks are exactly those induced by digits from the specified alphabet; it does not assume an encoder is correct.

`radix_dp_realizable_exact` proves both directions between reachable masks and actual integer residues for a finite family of pairwise coprime positive bases. `radix_dp_density_exact` accepts a proved representation of each original modulus by those radix powers. The prime-factor specialization proves this representation for every positive input, so the public theorem has no extra realizability or factorization-certificate assumption. This specialization is an existence construction, not a polynomial-time factorization claim.

The following are kernel-checked cardinality bounds, where `q = r*(r-1)/2` and `d` is the coordinate count:

- At most `r^r` local masks and `2^q` states.
- At most `d * 2^q * r^r`, and hence `d * 2^(2*r*r)`, candidate transitions before deduplication.
- For pairwise coprime bases at least two, `d` is at most the sum of the ceiling binary logarithms of the moduli, hence at most the paper's input-size measure `B`.

These count mathematical objects. The finite coordinate enumeration and witness selection use classical choice; this is a verified specification, not extracted executable Lean code. The proof supplies digit and integer witnesses, but does not verify the Python backpointer data structure or its canonical restricted-growth partition enumeration.

For `m = (interactionPairs n).card`, version 1.2 verifies at most `2^m` states and distinct local masks, and at most `d * 2^(2*m)` candidate transitions. `finiteSeparationCandidateCount` counts the actual finite-set recurrence's candidate pairs before deduplication. The general radix result assumes bases at least two and a proved representation; the unconditional prime specialization discharges those assumptions for all positive inputs and substitutes the input logarithmic bound for `d`.

There are at most `2*m` vertices incident to interaction edges. The product of the DP state family with the powerset of those vertices has at most `2^(3*m)` elements. `isolated_vertices_factorization` identifies the factor contributed by the remaining moduli, and `isolated_optimum_lift` proves that maximizing on the nonisolated vertices suffices. The full component decomposition in Python uses the existing two-family component theorem iteratively; the Python implementation itself is not formally verified.

The cardinality bound on distinct local masks does not certify that enumerating all `Fin r` label maps is fast. The paper and Python implementation use canonical restricted-growth partitions to enumerate each local equality pattern with polynomial overhead. That refinement and its bit-cost proof remain outside Lean.

## Outside Lean

- The GCD preprocessing algorithm, including its computation of digit multiplicities.
- Refinement from the verified DP specification to the Python implementation.
- The full bit-complexity bounds, including arithmetic, data structures, preprocessing, and objective evaluation costs.
- Historical novelty or acceptance as a resolution of Erdős Problem 278.

The remaining algorithmic claims have mathematical proofs in the paper and finite implementation checks. These are distinct from the kernel proofs of DP correctness and combinatorial bounds.

## Additional verified material

PrivateFactors.lean gives an arithmetic construction making moduli distinct while preserving compatibility. DisjointBound.lean relates attaining the reciprocal-sum bound to disjointness. These do not constitute a Lean proof of NP-hardness.

Audit.lean is generated from all top-level theorem declarations. Each is checked with <code>#print axioms</code>. Only <code>propext</code>, <code>Classical.choice</code>, and <code>Quot.sound</code> are allowed by the checker. Exact source hashes and dependency revisions are recorded in the release JSON.
