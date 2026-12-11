# T134 — CRGDL: cut-rank growth deceleration law (2026-11-29)

Status: **PROVED in the explicit rank-one-update model R1 (exact characterization of the stage cost); REFUTED as a universal law for implicit, tensor, observation-only or parallel computation; the transfer to arbitrary algorithms is OPEN (same obligation as T127.B(b)).** Predecessors: T131 UCGRL, T132 UCRPML, T133 CTOC. Novelty: KNOWN ingredients (rank subadditivity, rank decomposition); the stage-cost characterization is a direct corollary, not claimed as new.

## 1. Definitions (owner §3–§7)

- Three clocks, never identified without proof: development clock k (stage index), compute clock τ(k) with T_k = τ(k+1) − τ(k), observation clock j (request Q_j).
- Compatible cut: side of a vertex is fixed by its permanent label, so G_k ⊆ G_{k+1} induces A_k as a padded submatrix of A_{k+1}. Δ_k := A_{k+1} − pad(A_k). Cut moves are not rank growth.
- Sprouting: a_V, a_E (set differences), a_ρ(k) = ρ_{k+1} − ρ_k, a_obs = dim(U_{k+1}/(U_k ∩ U_{k+1})) (T132 `innovation_eq_quot`).
- Cost models, stated explicitly: **R1** one op = add a rank-one matrix to the cut matrix; **EF** one op = flip one entry; **NE** one op = insert one node or edge. Stage cost T*_M(k) = minimal number of ops of model M from A_k to A_{k+1}.

## 1a. Scope of the exact cost theorem (owner approval 2026-11-29, point 8)

- T*_R1(k) = rank(Δ_k) holds **only** in model R1, where one operation may add an **arbitrary** rank-one matrix u vᵀ (over F₂: XOR-toggle of an arbitrary combinatorial rectangle) to the cut matrix. The minimal number of XOR rectangles equals the F₂ rank (KNOWN).
- It does **not** transfer automatically to single edge operations: in EF/NE one op changes one entry, cost = |supp Δ_k| ≥ rank Δ_k, strict e.g. all-ones d×d (rank 1, cost d²).
- It does **not** transfer to semantically constrained intermediate states (e.g. every intermediate graph must be a valid stage, stay monotone, or respect an OR/navigation view): a minimal rank-one decomposition may pass through invalid states, so the constrained cost is only ≥ rank Δ_k; no matching upper bound is claimed.

## 2. Results

| Item | Statement | Status | Lean (formal/cutrank/CutRank.lean) / check |
|---|---|---|---|
| L04/L05 CRGDL-1 | T rank-one ops change ρ by ≤ T, so T_k ≥ \|a_ρ(k)\| (c = 1) | PROVED | `stage_lower`, `rank_one_update` |
| exact R1 | **T*_R1(k) = rank(Δ_k)**: lower `min_updates_lower`, upper `rank_one_decomp` | PROVED | + BFS check 2×3, 3×3, 3×4: 0 mismatches over 4672 matrices |
| exact EF | T*_EF(k) = \|supp Δ_k\| ≥ rank Δ_k | PROVED (trivial) / checked | assertion over all stages |
| L06 | v_k = 1/T_k ≤ c/a_ρ(k) | PROVED | `speed_bound` |
| L07 CRGDL-2 | ρ_k = 2^k − 1 ⇒ a_ρ = 2^k ⇒ v_k ≤ 2^(−k) in R1 | PROVED | `exp_sprout`, `Lcut_rank` |
| overlap family | exact R1 cost 3, 7, 15, …, 2^(k+1) − 1 (k ≤ 10): strictly increasing, real slowdown D_k > 0 | checked (no general proof) | T134 data |
| L08 CRGDL-3 | τ(K) − τ(0) ≥ ρ_K − ρ_0 (monotone); P + L ≤ work (non-monotone) | PROVED | `cumulative_time`, `atomic_bound` |
| L11 CRGDL-4 | lower bound alone does not force slowdown: ρ increasing, T decreasing (ρ = 0,5,6; T = 5,1) | PROVED (witness) | `lower_bound_not_slowdown` |
| L11 sufficient | a_ρ(k+1) > T_k ⇒ T_{k+1} > T_k (any model with T ≥ a) | PROVED | `slowdown_suff`; never violated in data |
| L11 exact (R1) | D_k > 0 ⇔ rank Δ_{k+1} > rank Δ_k | PROVED (from exact R1) | condition is not necessary: binary tree has 1 slowdown without it |
| L12 / CRGDL-9 | constant rank, growing explicit cost: all-ones d×d has ρ ≤ 1, EF cost d² | PROVED | `allOnes_rank_le` |
| CRGDL-6/8 | certified closure lets observations skip stages: cost O(r² log t) arithmetic | CONDITIONAL (bit cost grows) | T133 |
| CRGDL-7 | T*_C ≥ f(sprout) for every algorithm class C containing implicit ops | REFUTED for C = {tensor, closed forms}; OPEN for general uniform algorithms | probes P1, P4 |
| L01/L02/L03/L09 | compatible cuts / monotone growth / sprout / innovation | definitions + T131/T132 lemmas | — |
| L10 | closure preserves observations | OPEN in Lean (Krylov.lean pending) | T133 numeric |

## 3. Falsification (owner §23), each a valid counterexample to the unrestricted law

- P1 implicit tensor op: D_{k+1} = D_k ⊗ d2, so ρ = 2^k after k ops (`Dm_rank`). One op per stage with a_ρ = 2^(k−1).
- P2/L12 constant rank, growing cost: J_d; native DuckDB 1.5.5 one-key join: F₂ join rank 1, output 4194304 rows at n = 2048; materialization 0.236 s vs 0.003 s for distinct keys (rank 2048, 2048 rows). Output size, not rank, drives this cost.
- P3 rank up, cost down: `lower_bound_not_slowdown`.
- P4 one observation of exponential rank in O(k): an entry of L_k is one AND of k bits; rank of L_k is the closed form 2^k − 1.
- P5/P6 time jumps with growing bit cost: T133 (61 multiplications at t = 2^60; Fibonacci bit size ≈ 0.69 t).
- P7 parallel: rank-one updates commute, so the bound is on work; depth can be 1.

## 4. Growth direction (owner §8): same node increment, base cut V_0 vs new nodes

Base: binary tree of depth 3 (15 nodes), 4 new nodes per stage, 8 stages (nodes 19 … 47):
- basitonic (attach to base): ρ = 4, 8, 12, 15, 15, … — grows, then **saturates at |V_0| = 15** (ρ ≤ min(|X|, |Y|)).
- mesotonic (attach to the 4 middle nodes): ρ = 4 constant.
- acrotonic (attach to the newest tip): ρ = 1 constant, stage cost 0 after stage 0.
Same node growth, three different cut-rank profiles: direction matters, but only through which X-rows receive new independent columns. No biological law is claimed.

## 5. Family table (checks/T134_crgdl_check.py; raw data checks/T134_crgdl.duckdb tables `stages`, `duckdb_join`; JSON T134_crgdl_results.json)

Constant ρ with growing size: star, K_n, K_{n,n}, universal blow-up C5[K_d] (ρ = 2 for all d), demand-driven blow-up, min-expansion. Linear ρ: path, cycle, matching, uneven tree (R1 cost 1 per stage). Exponential ρ: binary/ternary tree (depth-parity cut, R1 cost 2^k / 3^k), tensor I ⊗ A, overlap graph. Family 14 (closed transition systems) = T133. Python timings are reference values only; native RustedDuck does not build at 9498f90 / 7a758d1 (T133).

## 6. Answer to the central obligation (owner §27)

- In R1 the exact statement holds: A_k := rank Δ_k is the minimal cost of the next stage, and real slowdown holds iff A_{k+1} > A_k. The unavoidable sprout in R1 is rank Δ_k, which can exceed a_ρ(k) (rotation inside the same rank).
- Any class with implicit tensor ops, closed forms, certified closure or reuse refutes a sprout-based lower bound (P1, P4, T133). A lower bound for all uniform algorithms would need a measure that every algorithm must build explicitly. That is the RECHENZEIT obligation of T127.B(b), which stays OPEN. No transfer to target B is claimed.
