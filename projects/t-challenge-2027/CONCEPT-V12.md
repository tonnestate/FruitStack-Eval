# Concept V12 — Eliminate work before optimizing machine instructions

Date: 2026-12-16. Public, non-confidential reference-model evaluation.
Extends [V11](CONCEPT-V11.md) and [V10](CONCEPT-V10.md). Uses the already public synthetic site-loss model from [V7, sections 43–46](CONCEPT-V7.md). No private implementation or research algorithm is disclosed.

## 1. Architecture decision

RustedDuck is the central mathematical database. Native SIMD and machine-code kernels can accelerate work that remains necessary, but optimizing that work is not the same as eliminating it. The next investigation is decision-preserving compression of the data and constraints consumed by the optimizer, followed by direct computation and incremental reuse in the existing database engine.

The conventional baseline must be competent: native vectorized execution, ordinary predicate simplification, precomputation, caching and incremental optimization when applicable. Do not compare a specialized candidate only against repeated raw SQL joins or a naive solver. Do not claim that changing programming language or instruction selection by itself provides an advantage.

A limited private source inspection confirms the existence of candidate native execution, algebraic encoding, compressed aggregation and incremental-processing facilities. Some of these already combine several stages. Their current branch integration, native build, scheduling semantics and performance remain unverified for this workload. Do not implement another codec, JIT, cache or algebra layer before the V10 reuse gate.

## 2. First work-elimination opportunity: simplify the public reference constraints

Use the four-site model A,B,C,D from V7. Ready counts a,b,c,d are in {0,1,2}; demand rates e,w are nonnegative. Site A serves East with capacity 100a, B serves West with 100b, and C/D provide shared capacity 80c and 60d. Each region has a shared-pool transfer limit of 160 requests/s. The protected contingencies are loss of any one entire compute site, not link or correlated outages.

Let u=max(0,e-100a), v=max(0,w-100b), p=80c, q=60d.

In this specific model the complete set of normal and single-site-loss capacity tests is equivalent to:

- e <= 160 and w <= 160;
- e+v <= p+q;
- w+u <= p+q;
- u+v <= min(p,q).

Reason: loss of A forces the East residual to e, and loss of B forces the West residual to w. These scenarios imply the two strongest regional transfer-limit tests and the two shared-capacity bounds. Loss of C or D requires the unchanged residual sum to fit q or p respectively. Normal-operation bounds are then implied by the contingency bounds. The converse follows by checking each scenario. This is only a simplification of the published toy model; it does not apply to a general network with independent link failures, distinct routing, correlated faults, queues or identity-specific costs.

Exhaustive exact integer checks for every demand pair in [0,160]^2 and all 81 count states: 2,099,601 comparisons between the original and simplified feasibility predicates, zero disagreements. This is a correctness cross-check, not an instruction count or runtime benchmark.

## 3. Second work-elimination opportunity: decision-relevant demand classes

The original V7 slot energy (one-hour slots) is

g(k;e,w) = 80 + 90a + 90b + 65c + 50d + e + w Wh,

for admissible count state k. The e+w term is the same for every state at a given slot. Switching costs are independent of demand in this model.

Define M(e,w) as the exact feasible-state bitmap for the declared model, in a fixed canonical ordering of all 81 count tuples. Two demand pairs with the same bitmap define identical admissible activation choices. If every slot bitmap is unchanged between two traces, the feasible activation trajectories are identical. Every trajectory's total objective changes by the same sum of demand-term differences. Consequently the set of minimizing activation trajectories is unchanged, and the optimum value is translated by that sum. This is a direct consequence of a common additive objective term, not a novel general compression theorem.

This is narrower than preserving all decisions: the actual allocation of workload to servers, residual capacity witness and current snapshot must still be checked for the revised demand. Do not discard raw data needed for original-domain verification, audit, alternative policies or later refinement. Different topology, costs, power models, timing, terminal conditions or policy require a new validity check. A bitmap equality check is exact, not based on a collision-prone hash alone.

## 4. Exact characterization of the reference workload

Enumeration of all 25,921 integer demand pairs (0 through 160 requests/s in each region) gives 87 distinct feasible-state bitmaps in the fixed V7 model. All pairs have at least one feasible state. The largest equivalence class contains 1,770 demand pairs.

| Demand (East,West) | Number of admissible count states | Exact relationship |
|---|---:|---|
| (59,60) | 49 | Same bitmap as (60,60) |
| (60,60) | 49 | Reference |
| (61,60) | 40 | Different bitmap; cannot reuse by this criterion |
| (140,60) | 22 | Reference |
| (141,60) | 17 | Different bitmap |
| (100,100) | 28 | Reference |
| (101,100) | 24 | Different bitmap |

The 87 classes can be represented by 7-bit identifiers after a shared, versioned dictionary is established. This is a cardinality result, not a compression ratio for the complete input. Two raw demand coordinates in this bounded model already fit in two bytes; a bitmap, dictionary, lookup, objective offset, freshness metadata and verification evidence may cost more than those bytes. The class identifier is sufficient for the activation-feasibility component only, not for raw demand reconstruction. The prototype must measure the full accounting and avoid materializing a large dictionary when its cost outweighs reuse.

## 5. Exact 400-slot update experiment (arithmetic reference)

Repeat the V7 demand block (60,60), (140,60), (60,140), (100,100) one hundred times. Retain the same initial state (2,2,2,2), one-hour slots, transition costs and unrestricted terminal state.

For each block position (e,w), form the 16 lexicographically ordered pairs (e-i,w-j) with i,j in {0,1,2,3}. Each pair has the same feasible-state bitmap as its block-position reference; this was checked directly. For zero-based slot t select the pair at index t mod 16 from that position's ordered list. The edited trace differs in 375 of 400 demand pairs.

| Quantity | Original trace | Edited trace |
|---|---:|---:|
| Sum of demand-dependent energy terms (Wh) | 72,000 | 70,800 |
| Exact offline minimum objective (Wh) | 217,095 | 215,895 |
| Normalized objective with common demand term removed (Wh) | 145,095 | 145,095 |
| Feasible predecessor-target pairs in sparse count-state DP | 353,677 | 353,677 |

Both full dynamic-programming calculations were performed at concept creation in temporary local arithmetic; a separate normalized calculation agrees. Every slot bitmap is identical between the two traces. Hence the same optimal activation schedule remains optimal and the exact objective changes by -1,200 Wh. In a cached implementation, after checking equality of all revised bitmaps and accumulating the demand offset, zero activation Bellman rows need recomputing for this particular edit. Actual allocation witnesses must still be refreshed and verified where needed. Cold-cache calculation, bitmap generation, matching, metadata, offset aggregation, version handling and verification costs are not zero.

For a counterexample, changing the first V7 demand from (60,60) to (61,60) changes the bitmap from 49 to 40 states. The cached activation solution cannot be certified by the unchanged-bitmap argument. Changing (60,60) to (59,60) preserves the bitmap and shifts the four-slot optimum from 2,265 to 2,264 Wh, confirmed by full DP.

The edited demand trace contains slightly less work; its lower energy objective is not an efficiency saving. The experiment demonstrates reuse of the optimization result, not an infrastructure-energy reduction at equivalent delivered work. Offline traces are not a claim of future demand knowledge.

## 6. Where the database-centered research can add value

| Target | Work to avoid | Required evidence |
|---|---|---|
| Constraint evaluation | Repeating equivalent contingency and eligibility tests | Equivalent feasibility; measure full predicate and compilation cost |
| Decision-state compression | Reconstructing identical feasibility sets from every raw observation | Exact task-scoped equivalence and dictionary/lookup cost |
| Objective processing | Re-evaluating state-independent terms for every candidate | Exact objective accounting and witness validity |
| Incremental computation | Re-solving unchanged optimization problems after observation updates | Valid version and decision cache, boundary-crossing tests |
| Intermediate representation | Expanding factorized or compressed telemetry before supported computation | Native execution trace and no duplicated materialization |
| Native residual execution | Expensive operations that cannot be eliminated mathematically | Profile first; measure existing SIMD/native kernels in the complete path |

These are priorities, not claims about existing runtime capabilities. In particular, a known bitmap or cached answer is a standard strong baseline; merely reproducing the arithmetic result does not distinguish the research engine. The further hypothesis is whether the existing database representation and mathematical operators can avoid duplicated predicate evaluation, state expansion, cache construction and conversion across a richer changing workload at lower measured end-to-end cost.

## 7. Benchmark design and immediate work package

Freeze one decision/update workload, the original model and its checker. Compare the unmodified existing database pipeline, a competent conventional analytical database with a specialized incremental solver, and the integrated candidate under the same information, resource limits and decision semantics. Include a conventional precomputed feasible-state bitmap and objective-offset reuse in the baseline for this restricted model. Do not add a redundant production optimization engine.

Measure the whole path: snapshot ingest, changed records, predicate evaluation, representation lookup/build, allocations, copies, serialization, cache memory, exact solver work, witness reconstruction, independent verification, latency, CPU and energy status. Include warm and cold requests, threshold-crossing and policy/topology changes, high-entropy inputs and no-equivalence cases. Reuse is not admitted on approximate equality or stale versions.

Before new Rust code, audit the current main and relevant branches privately for existing implementations of compressed predicate evaluation, structural representations, exact factorization, shared caches and incremental invalidation. Identify actual integration gaps; benchmark existing composition before adding any additional operation. Hardware/native optimization is reserved for measured residual hotspots. No new CI, implementation, RustedDuck benchmark or hardware measurement was performed in this concept revision.

The synthetic model, standard equivalence arguments and exact arithmetic above are non-confidential reference material; internal algorithms and source remain private. The demand range, fault model and workload are evaluation assumptions, not Telekom specifications. Realistic data, exact integration and a measured advantage over strong baselines remain open, as do organizer acceptance of a closed-source demonstration and IP terms.
