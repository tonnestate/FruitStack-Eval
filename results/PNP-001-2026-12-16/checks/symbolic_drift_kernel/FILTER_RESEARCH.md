# Complementary fiber masks — 2026-12-15

## Established result

For a fixed collection of fibers let J be their intersection, and let c be any Boolean function on their common output domain. The integer counts satisfy |J| = |{y in J:c(y)=0}| + |{y in J:c(y)=1}|. In the Boolean function ring, the corresponding multipliers c and 1+c are orthogonal idempotents with sum one. For a common mask, intersection and restriction commute: intersection_x (S_x intersect {c=b}) = J intersect {c=b}. This is a counting identity, not a claim that either branch is cheaper.

The implementation accepts output parities. For exactly two distinct outputs a,b and branch value v, it substitutes b=a XOR v before the existing RustedDuck exact integer block contraction. This is a bijection from assignments to the remaining variables onto the masked branch, so counts and multiplicities are preserved even when both variables occur in the same clause. Other parities use an additional factor. Integer and state budgets remain in force. A deterministic incidence heuristic ranks candidate pairs; it does not certify productivity.

## Adaptive bounded fallback

`--expand-adaptive` tries the original contraction and, only on `StateBudget`, tries up to four incidence-ranked pair filters, calculating both complementary branches before adding their counts with overflow checking. Any other error is propagated; exhaustion is inconclusive. The budget applies independently to every call, so it is not a bound on total work. `successful_states` excludes the baseline and failed attempts. This is connected to the research fiber-kernel executable, not to the existing general PNP solver.

On the reproducible eight-variable synthetic fixture in `adaptive_fallback_solves_both_branches`, the baseline exceeded its 32-state per-call budget; the first automatically chosen filter (2,4) completed both branches using 64 states in aggregate, yielding four solutions, matching independent exhaustive enumeration. This demonstrates bounded fallback, not a time or memory advantage. The fixture has unused variables, and is not evidence of nonlinear performance scaling. The deterministic bounded search that found it is retained as an ignored test.

On the existing `z4-k4-sat.cnf` with inputs 5,11, `--expand-adaptive` reports a zero intersection from the already established transition contradiction in the discovered rank-one input region, so no adaptive filter was invoked. This says nothing about global coverage or filter performance on T316.

## Control and negative result

For Exact-One clauses (0,1,2), (2,3,4), the independently enumerated counts for c=y0 XOR y3 are (3,2), sum 5. The test compares both branches with independently enumerated assignments and rejects duplicate mask variables. This small control establishes correctness for this instance, not a speedup or a benchmark of PNP on its actual workloads. An initially assumed (1,2) was disproved and corrected against enumeration.

The existing quadratic phase implementation supports at most 128 fiber variables. The T316 fixtures z4-k4-sat.cnf, z4-random-10-sat.cnf, and z4-random-12-sat.cnf exceed that width after selecting inputs 5,11. Therefore this existing backend cannot directly evaluate these fixtures; this does not establish a lower bound for other phase implementations. The selected-region T316 empty-intersection certificate is explained by one parity clause, not a demonstrated global solver advantage.

## Automatic pair and bounded real-instance comparison

On `z4-k4-sat.cnf`, with inputs 5 and 11 fixed to zero, the incidence heuristic selected (1,2). With state budget 256, unfiltered contraction and both parity branches all returned `StateBudget`. One release run measured 0.277 ms discovery, 1.947 ms baseline, and 2.998 ms for both attempted branches. These are failed bounded searches, not completed runtimes or evidence that no other filter helps. Process peak memory from a Cargo invocation includes compilation and is not a valid algorithm memory measurement. No complete recombination or end-to-end speedup was obtained on this instance.

## Completed-cost comparison and design obstruction

The ignored `benchmark_adaptive_against_complete_baseline` compares complete exact counts for the same six-variable, eight-clause synthetic instance; every variable occurs. Independent exhaustive enumeration gives one solution. In one release run of 2,000 repetitions the direct contraction took 84.6 ms in total and visited 64 states per invocation. The bounded adaptive path took 167.1 ms and its two completed branches visited 64 states in total; timing includes the failed 32-state baseline attempt, filter selection, both branches and recombination. Proactively selecting the highest-ranked pair and evaluating both branches without the failed baseline took 130.7 ms. These timings are one local run, not a statistically established ratio or a general complexity result. No peak-memory or independent certificate-verification cost was measured; this is not a comparison with the full PNP solver.

For the implemented fallback specifically, filtering is never attempted if the initial contraction succeeds. Consequently, it cannot reduce the backend work of such a successful initial contraction, and when the initial attempt fails its cost is additional to the branch costs. A per-call state budget is not a bound on total states across calls. This rejects the claim that the current fallback by itself establishes an end-to-end acceleration; it does not exclude productive proactive filters or other implementations.

## Reproduction

From `../t316`: `PATH=/root/.cargo/bin:$PATH cargo test --offline --bin fiber_kernel`. The suite passed 21 tests, with the bounded benchmark ignored by default. Run it with `PATH=/root/.cargo/bin:$PATH cargo test --release --bin fiber_kernel benchmark_t316_filter -- --ignored --nocapture`. Small exhaustive checks include branches where both substituted variables occur in a clause and intersections of multiple fibers.

## Open

Construct and certify useful nonlinear masks, synthesize them automatically, evaluate actual end-to-end search and recombination costs on PNP fixtures, and establish whether any advantage survives comparison with existing solvers. A proof that a compact filter exists does not certify its discovery cost or simplify either branch. No Lean proof or general performance claim is made here.

## Identified-form factor reduction

After a parity substitution, a local factor can contain repeated identical linear forms. For forms `l_i = u_{map(i)}` and table `w`, replacing it by the distinct forms `u` and table `w'(v) = w(v_{map(1)}, ..., v_{map(r)})` preserves the factor pointwise, including complemented occurrences already encoded in `w`. It therefore preserves the full integer contraction and free-variable multiplicity. This is a local representation reduction; it does not imply a smaller global contraction or faster solver.

The Rust research kernel now applies this reduction before block contraction. An independent exhaustive check covers all 63 nonempty subsets of six coupled clauses, all 15 two-variable filters and both branches, 1,890 branch counts in total. The complete debug test suite passed 24 tests, with 3 manual benchmarks ignored. No Lean certificate was added.

A release run on the previously documented six-variable fixture (2,000 repetitions) measured direct 93.9 ms, adaptive 170.3 ms and proactive 128.6 ms. Both complete branches and selection are included as described above; this single run does not establish a speedup or a statistically controlled before/after comparison. The adaptive path remains slower in this test. Peak memory, certificate verification and comparison with the main PNP solver remain unmeasured.

## State-budget countercheck

For one three-variable Exact-One clause split by `x0 XOR x1`, the uncompressed local form lists `(x0,x0,z)` in either branch, with a branch-dependent truth table. The tested RustedDuck contractor rejects each uncompressed factor at budget 1 and accepts it at budget 2. Identifying equal forms yields `(x0,z)` and succeeds at budget 1; the exact branch counts are respectively 1 and 2. The actual filtered implementation returns these same counts at budget 1. This is a local budget reduction, not a measured runtime improvement: the original unfiltered clause also contracts with a budget of 1.

For one fixed block, if identifying repeated forms preserves its rank `r` and reduces its number of form occurrences from `c` to `c-d`, the contractor's initial state reservation changes from `2^min(r,c-r)` to `2^min(r,c-d-r)` and cannot increase. This bound concerns the contractor's reservation, not the total runtime, allocation, certificate cost, or unrestricted solver complexity. It assumes the same block; changes in block partition and fallback arithmetic behavior require separate analysis.

Reproduction: `cargo test --offline --bin fiber_kernel identified_forms_reduce_the_dual_state_budget` from `checks/t316`. The complete test suite passed 25 tests; 3 manual benchmarks remained ignored. No Lean proof or global speedup is claimed.

## Conditional local affine contradiction

For each factor table after the parity substitution, every bit that is constant across the table's nonzero entries yields a necessary affine equation. The equations from all selected fibers are inserted into RustedDuck's dynamic GF(2) basis with an augmented constant coordinate. If their span contains `(0,...,0,1)`, no assignment satisfies every factor, so the branch count is exactly zero. An empty table is also an immediate contradiction. This is a sufficient test only; it is not a complete solver and the current implementation does not export a standalone proof trace. The unfiltered baseline does not run this additional test.

The test `complementary_branch_conflict_is_detected_before_contraction` exercises two overlapping Exact-One clauses: the parity-one branch is proved empty with zero contraction budget, and the other branch and unsplit system both count one model. The full debug suite passed 26 tests; four manual experiments were ignored. Existing exhaustive tests also exercise the changed filtered count.

`benchmark_t316_filter_portfolio` reads the three existing z4 K4, random SAT and random UNSAT fixtures, converting their one-based variables to zero-based indices. In a release run with per-call state budget 1024, the baseline and both branches of each of the top six incidence-ranked filters returned `StateBudget` on all three fixtures, including with the new contradiction check. Discovery took 0.32–0.53 ms; baseline attempts 1.26–2.56 ms; each pair of branch attempts 2.20–4.29 ms. These are failed bounded attempts, not completed solver times or proof that other filters cannot work. No memory, external certificate verification or full PNP solver comparison was measured.

Reproduce: `PATH=/root/.cargo/bin:$PATH cargo test --offline --release --bin fiber_kernel benchmark_t316_filter_portfolio -- --ignored --nocapture` from `checks/t316`.

## Clause-level conflict certificate

For two-variable parity branches, `discover_conflict` now returns clause and fiber references for an empty local factor or two contradictory forced output bits. `verify_conflict` independently recomputes local satisfying assignments from the input clauses and rejects invalid indices, false facts and altered branch values. The filtered counter verifies this proof before using the early zero result. This proof object is available through the Rust API; it is not yet a standalone serialized certificate, and the separate general affine-basis shortcut still has no exported proof trace.

The debug suite passed 26 tests (four ignored). The conflict test checks valid and forged certificates. In a release rerun on the same three z4 fixtures with state budget 1024, all six candidate pairs again left both branches and the baseline at `StateBudget`: selection was 0.30–0.49 ms, baseline 1.19–2.51 ms and two branch attempts 2.23–4.32 ms. These incomplete runs establish no end-to-end speedup. Memory, independent process verification, Lean formalization and full solver integration remain open.
