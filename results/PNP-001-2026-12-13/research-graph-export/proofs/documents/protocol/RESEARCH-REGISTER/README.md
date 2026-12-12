# PNP-001 Mathematical Research Register (authoritative) — opened 2026-12-04

Owner directive 2026-12-04 (MAXIMUM): one complete, ordered inventory of all PNP-001/BTC-001 results and
operators BEFORE any further theorem. This folder is that register.

## Files
- `register.jsonl` — the ordered BACKBONE: 1176 rows (658 proofbook entries + 313 theory notes + 78 Lean
  proofs + 100 manuscripts + 27 Rust checks), produced deterministically by `checks/t316/src/bin/register.rs`.
  Each row carries the fixed per-result schema with EMPTY analysis fields:
  `required_input · generated_output · dependencies · forward_computation · inverse_computation ·
  requires_original_certificate · proven_complexity · status · assumptions · open_obligations ·
  reversible_key_derivation_vs_unknown_secret`.
- Backbone counts (proofbook kinds): QUESTION 133, NUMERICAL_EVIDENCE 123, APPROACH 121, HYPOTHESIS 113,
  PROOF_STEP 50, CONNECTION 42, KNOWN_RESULT 39, REFUTATION 17, VERIFICATION 15, RETRACTION 4, TARGET 1.

## How the register is filled (binding audit contracts — see `/root/contracts/PNP-RECON-001/`)
The analysis fields are NOT mechanically derivable; they are filled by delegated FruitStack audit packages,
independently verified (FALSIFY + `physalis_verify_claim`), and consolidated by the PI:
- **A (running, mission 39899495…)** — certificate-family generation audit (info classification per family).
- **A1** — proofbook result audit: for each PROOF_STEP / KNOWN_RESULT / VERIFICATION / CONNECTION, fill the
  schema (input, output, forward/inverse, requires-original-certificate, complexity, status/open).
- **A2** — reconstruction-operator DEPENDENCY GRAPH (which operators compose into a backward computation;
  where information is still missing). Seed below.
- **A3** — crypto key/cert generation audit: distinguish REVERSIBLE key derivation from reconstruction of an
  unknown secret (AES KeyExpansion vs unknown-key solve; RSA d from (p,q) vs factoring; EC derive vs DLog).

## Reconstruction-operator dependency-graph SEED (PI-authoritative, 2026-12-04)
These rows are filled by the PI from verified local work; the bulk proofbook rows are delegated.

| operator | input | output | inverse / role | requires orig. cert? | complexity | status |
|---|---|---|---|---|---|---|
| T344 / Lemma 6.5a | residual + a known witness t* | the dependent half of the certificate | reconstruct β=D(w,α) GIVEN α | **yes** (needs t*/α) | poly (Gaussian) | verified, conditional on known witness |
| T350 | solved channels | missing channel values | back-substitution given channels | yes | poly | verified, conditional |
| T352 / T357 | the rest of the data | missing/redundant data | restore given remainder | yes | poly | verified, conditional |
| T360 forcing | product-of-affine residual, no witness | forced vanishing sides; forcing-complete ⇒ full solve | witness-free affine propagation | no | poly; else 2^β branch | verified (Lean); β wall is a Boolean-branch count, NOT a proven time bound |
| T361 φ-descent (T269) | Exact-One residual, no witness | witness on slice Σ2^{-c_j}<1 | pessimistic-estimator conditional-expectation descent | no | poly on the slice | verified (Lean); silent off-slice |
| T362 selection vector | residual, no witness | reduces reconstruction to a globally consistent side-vector s | AUXILIARY representation of the missing info (not the info itself) | no | D(w,s) poly given s; finding s open | verified reduction (Lean); candidate only |
| Contract B repair P_J (pending) | group J sharing factor ℓ | satisfies all J at once | t'=t+ℓ(t)v, v by Gaussian elim | no | poly per repair (claimed; delegated) | UNDELEGATED pending inventory |

**Missing-information nodes (where the graph is not closed):** every "requires orig. cert = yes" operator
needs an upstream source of its given part; the witness-free operators (T360/T361/T362) close only the
forcible / union-bound / known-`s` fragments. The open edge is: produce a globally consistent `s`
(equivalently a consistent elimination order / side assignment) from `R` alone in poly time. Non-affinity
and ambiguity are NOT, by themselves, proofs that this edge is exponential.

## Status
2026-12-04: backbone + seed built. Contract A running. A1/A2/A3 to be delegated (≤1 Aurora slot, sequential)
and consolidated into `register.jsonl`. No new theorem until the register is complete (owner).

## Knowledge-graph navigation + currency + CONTENT audit (2026-12-04, PI; supersedes the earlier keyword/DIRECTION framing)
Primary navigation system: `graph/research_graph.duckdb` (DuckDB, read-only; 675 MB). Schema v7.
- **Scale:** 47,869 graph_nodes, 10,408 edges, 3,537 hyperedges (premises→conclusions), 2,180 OBLIGATION
  nodes, 34 in `obligation_register`, 13 `established_results`, 2,245 validations, 42 synthesis_export.
  Node types: APPROACH 12634, PREMISE 11456, SUBSTEP 6602, LEMMA 4327, OBLIGATION 2180, ALGORITHM 148,
  KNOWN_RESULT 101, PROOF_STEP 401, RETRACTION 74 …
- **Import mechanism (established, verified):** the graph is written ONLY by its own ingesters
  `pnp_graph.ingest_proofbook` / `ingest_proofstate` (append-only, idempotent, single flock writer;
  `PNP_GRAPH_HOME=/root/fruits/research/PNP-001/graph`), driven by the oneshot `graph_sync.py`
  (ingest → `build_export.py` → publish to FruitStack-Eval) under `pnp001-graph-sync.timer`. **Do NOT
  hand-edit the duckdb, and do NOT ingest an arbitrary proofbook.** The graph's CANONICAL source is the
  staging snapshot `PNP_SYNC_PROOFBOOK=/var/backups/pnp001-staging/canonical-2026-12-03/proofbook.jsonl`
  (~21,671 rows via `/etc/pnp001-graph-sync.env`) — NOT the cherryme desk proofbook
  `/var/lib/cherryme/knowledge/proofs/p_vs_np.jsonl` (658 rows; divergent lineage).
- **Currency + cause:** nodes last updated **2026-12-02 08:00**; `pnp001-graph-sync.timer` is **disabled/dead**
  (last success 2026-12-02 12:01) — that is why the graph is stale, not a missing importer. The 2026-12-03/04
  reconstruction line (BTC-001, T359–T362) is current in the desk proofbook/ledger (authoritative); bringing
  the graph current is a bounded maintenance step: promote those entries into the canonical staging proofbook,
  then run `graph_sync.py` (or re-enable the timer). It must run against the canonical source, verified.
- **CONTENT audit of the 148 ALGORITHM nodes (owner directive: judge by mathematics, not origin):** a real
  **constructive layer** exists and is reusable regardless of its P≠NP-program origin — witness transducers
  (e.g. S0840 layered deterministic transducer for a finite R), exact-counting / model-counting DP on
  structured subclasses (disjoint-support, bounded-overlap, window/bandwidth, rank-r), the
  **direction/repair lemma S0010 (LEMMA-DIR, SURVIVED_INDEPENDENT_REVIEW)** — the affine-direction mechanism
  Contract B builds on — and selectors. Validation spread: 74 SURVIVED_INDEPENDENT_REVIEW, 46 NOT_REVIEWED,
  13 REFUTED, rest minor; **all `math_status = CLAIMED`** (review ≠ kernel proof — reuse requires
  re-verification; S0840 NOT_REVIEWED, S0003 selector REFUTED). The earlier "only the 9-seed set is reusable,
  everything else is orthogonal P≠NP" framing was a keyword artefact and is **retracted**.
- **1-in-3 / hypergraph architecture is CENTRAL (owner right):** 1287 nodes touch Positive-1-in-3-SAT, plus
  Exact-One (60), hypergraph (53), Universal Blow-Up (69), recursive contraction. This is the corpus's core
  object, not a periphery; it is the native structure a reconstruction target must be transformed *into*.
- The 34 obligations / 13 established_results are still to be re-read by content for constructive implications
  (A1 delegated); do not pre-classify them as P≠NP-only.

## THE MISSING IMPLICATION (constructive P = NP / Cook line — NOT restricted to the selection vector)
Candidate reconstruction targets are plural; the open edge is to transform an arbitrary satisfiable `R`, in
deterministic poly time and poly size, into the **precondition of one existing constructive subclass-solver**:
a globally consistent selection vector `s` (T362, one candidate), OR a consistent elimination/dependency
**order** / triangular form (owner's `a=x₁, b=x₂⊕x₁x₃, c=x₃`; WP7/Contract C), OR a disjoint-support /
bounded-overlap / rank-r structured residual (exact-counting DP), OR a non-blowup composition of
affine-repair operators `P_J` built on the direction lemma S0010 (Contract B). Given any one precondition,
`D(w,·)` is one Gaussian/back-substitution solve (T344/T350/T360). The gap is the poly-time, poly-size
*transformation into* such a precondition; none of the four routes is yet proven, and non-affinity/ambiguity
are NOT proofs that it is exponential. Contracts B/C/D and WP7 target exactly this.
