# Concept V10 — Integration discipline and falsifiable compression evaluation

Date: 2026-12-16. Public, non-confidential specification. Extends [V9](CONCEPT-V9.md). Retains the requirements, safety and IP gates and reference fixtures in [V8](CONCEPT-V8.md). No performance projection is an acceptance result.

## 1. Engineering correction

A reduction in represented states, bytes, rank, factors or arithmetic operations is not necessarily a reduction in elapsed time, memory, energy or token consumption. Combining individually successful operators can make the complete pipeline worse. Duplicate implementations, repeated encoding/decoding, additional copies, incompatible formats, redundant validation and repeated analysis may eliminate the entire gain.

The research objective is therefore the smallest integrated, independently verified decision path with lower measured total resource cost than the strongest applicable baseline. Do not select an operator merely because a theoretical compression factor is large. Do not multiply individual speedup or compression ratios unless the corresponding denominators, workload and actual sequential dependencies justify the calculation.

## 2. Mandatory reuse gate (before every new implementation)

1. State the operation as an input/output contract, including original-domain invariants, units, representation, mutability, exactness and witness semantics.
2. Inspect the current main branch and relevant other branches of existing implementations. Search by semantics and callers, not just filenames. Identify existing tests, limitations, pending integration and competing implementations.
3. Classify each match as reusable unchanged, reusable after integration/correction, incompatible, or unverified. Keep private repository references and unpublished research in the owner-controlled inventory, not this public repository.
4. Choose one canonical production owner for each operation. Integrate and repair existing code before introducing another implementation. New implementation requires evidence of a genuine uncovered contract.
5. Check native Rust interfaces, data ownership, buffer lifetimes and representation compatibility. Account for all conversions, allocations and duplicated state. Do not build a parallel codec, optimizer, cache or algebra layer solely for this challenge.
6. Re-run existing relevant correctness tests and independent reference checks before and after integration. Do not run CI until explicitly authorized. Keep any independent test oracle separate from production logic; it is a correctness reference, not a second production path.
7. Record the decision, version and evidence. A module found in a repository is not proof of working integration or speed.

A limited source inspection confirmed that candidate mathematical processing, structural encoding, change tracking and reusable execution infrastructure exist. Some existing components already combine several of the mathematical operations under consideration. Their contracts and applicability differ; the full relevant branch/call-site audit and runnable tests remain open. No private implementation detail or performance claim is published.

## 3. One end-to-end execution contract

Define a single authoritative input snapshot and policy version. Every stage must consume a compatible representation or explicitly charge conversion cost. Preserve original-domain identity and semantics needed for independent validation. A compressed representation that is correct for one operator is not automatically suitable for a later operator.

The public functional boundary is: input snapshot and intent -> admitted compressed representation -> candidate computation -> independent decision verification -> result and accounting. This does not prescribe proprietary stage internals. Choose the simplest path meeting the correctness and resource constraints. Avoid materialization between stages unless an operation demonstrably requires it. Any necessary materialization, reconstruction, format adaptation or refinement must be measured and attributable.

Reject any path that loses required information, admits unsafe actions, silently changes the objective or relies on stale versions. Fallback or explicit UNKNOWN is a correctness obligation where assumptions fail, not a competing production implementation created for convenience. Use an existing supported reference path when available; account for its cost.

## 4. Exact accounting rather than projected gains

For a fixed workload, define B_in as the bytes actually transmitted by the baseline under its own protocol and C_out as the bytes actually transmitted by the candidate, including representation, dictionaries, metadata, certificates, update messages and retransmission/refinement. Report B_in/C_out only for equivalent delivered service; report storage footprint and peak live memory separately. Distinguish shared setup amortized across a declared number of uses from per-request overhead.

End-to-end controller time is measured directly from the same boundary for both paths. For serial disjoint stages, accounting may partition it into ingest, preparation, computation, conversion, verification and response. For parallel execution do not sum overlapping durations as elapsed time. Measure process CPU time, allocations and copied bytes separately; count failed attempts and cleanup.

For infrastructure and controller energy, compare E_baseline - E_candidate using the same scope and time horizon. Energy includes actual controller and communication costs where measured or calibrated; do not infer joules from tokens, byte counts or arithmetic operations alone. Do not add controller energy twice when it is included in system measurements.

### Illustrative counterexample (not measured)

Two independent isolated tests each reduce a 100-unit reference computation to 60 units. If their savings overlap, the combined core may still cost 60 units rather than 36. If conversions, duplicate checks and reconstruction cost 45 units, the combined path costs 105 units, a 5% regression. The assumed numbers illustrate non-compositionality, not a forecast.

For a serial path whose affected fraction of original runtime is f, and whose affected part is accelerated by factor s, with added overhead h expressed as a fraction of original runtime, the total runtime ratio is (1-f)+f/s+h. For example f=0.20, s=100, h=0.25 gives 1.052: a 5.2% slowdown despite the 100-fold local speedup. This identity is valid for the stated partition model, not an estimate of actual hardware behavior.

## 5. Smallest meaningful first experiment

Choose one declared decision task from the existing reference fixtures: recover an admissible activation decision and exact objective after a versioned telemetry update. Start with one common raw/typed input and one authoritative policy. Test compression and direct execution on the same input without changing the optimization problem. Compare against conventional typed representation, appropriate lossless encoding, direct aggregation and incremental reference methods, selecting the strongest relevant composition rather than only an uncompressed naive implementation.

The first candidate is intentionally limited to an existing, verified mathematical compression/processing capability plus the required existing update mechanism, if the private audit confirms that the combination is not already implemented. If an integrated implementation already exists, benchmark it first and change nothing until evidence identifies a bottleneck. If no compatible existing implementation is established, stop at the documented gap and select the minimum necessary integration work.

Do not add AI context compression, additional mathematical families or another scheduler during this first experiment. Add a capability only after a measured remaining bottleneck and preserved correctness justify it.

## 6. Isolation and interaction protocol

Freeze exact inputs, versions, seed, policy, output equivalence rules, measurement boundary and resource budget before tuning. Evaluate existing integrated behavior before introducing changes. For two independently switchable research treatments A and B, use a test-only factorial comparison if their contracts permit it:

| Test | Configuration |
|---|---|
| R00 | Strong conventional/reference path |
| R10 | A alone |
| R01 | B alone |
| R11 | A and B integrated |

These are experimental configurations, not four permanent production implementations. If a treatment cannot operate alone, report that dependency and compare only valid configurations. Include setup, cold and warm runs, repeated updates, and adverse inputs. Control thread count, machine, build flags, cache state, load, and measurement ordering; pair runs by workload and alternate/randomize ordering using a recorded seed where appropriate. Retain unfavorable runs. Report median and dispersion, per-trace paired differences and uncertainty; do not pick the fastest run.

For positive elapsed times t00, t10, t01, t11, the absolute additive interaction is I=t11-t10-t01+t00. A positive I indicates less combined time reduction than predicted by adding the two isolated reductions; it does not by itself prove a regression against R00. Independently test t11 against the best valid single-treatment configuration and the strongest baseline. Do not infer independence from this statistic alone.

Record complete bytes, time, peak live memory, allocations, copy volume, verification time, cache construction and invalidation, update work, fallback frequency, verified output and energy status. If stage timing and end-to-end timing disagree, investigate rather than extrapolate.

## 7. Mandatory negative controls

- Random/high-entropy input that offers no useful structural compression.
- Inputs whose metadata, certificate or dictionary cost exceeds saved payload.
- Policy-boundary crossings where omitted information becomes relevant.
- Multiple operators exploiting the same redundancy, yielding no marginal benefit.
- Frequent updates that invalidate caches or require repeated recompression.
- Dense coupling, incompatible representations and worst-case reconstruction.
- Cold start and short-lived requests for which setup cannot be amortized.
- Stale or corrupted state, unsupported domains, overflow and incorrect witnesses.

On every run compare accepted decisions to an independent original-model check; an incorrect answer is not a faster answer. Include rejected/unknown cases and equal service delivery in the comparison. Never count fewer delivered requests or weaker fault requirements as compression gains.

## 8. Acceptance and stop rules

| Gate | Mandatory evidence |
|---|---|
| G10-01 Reuse | Semantic inventory and one canonical implementation per operation; relevant branches considered |
| G10-02 Correctness | Original-model checks, exact reference agreement on tractable cases, valid witness and invalidation |
| G10-03 Individual cost | Measured full-path impact of each valid isolated change |
| G10-04 Integration cost | Measured marginal effect of the combination against best valid simpler path, with conversions and verification included |
| G10-05 Robustness | Negative controls and realistic update distributions; no cherry-picking |
| G10-06 Resource benefit | Positive measured advantage on predeclared primary metric, with uncertainty and secondary resource regressions disclosed |
| G10-07 Disclosure | Owner clearance and organizer agreement on black-box demonstration and IP terms before any submission |

If two treatments together are no better than one, keep the simpler correct production path unless a separately approved objective justifies the additional cost. If the combined path is slower or larger, localize the measured bottleneck, remove redundant operations or stop the combination. If the baseline wins, record the result; do not claim an innovation based on theoretical compression alone. Numeric acceptance thresholds and tolerated trade-offs require a frozen baseline and user approval, not invented target values.

## 9. Next deliverable

Private capability and integration inventory, followed by one reproducible baseline experiment against an existing integrated path. No new Rust implementation before the reuse gate. No further speculative compression-ratio or speed projections. Actual Rust execution and measured end-to-end validation are still outstanding; no benchmark was run for V10. The initial experiment scope and test design are proposed internal decisions. No CI, external application, source publication, licensing commitment or private IP disclosure.
