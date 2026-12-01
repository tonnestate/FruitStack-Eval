# T206 — Owner experiment: joint elimination on scaled machine tableaux (2026-12-01)

**Source.** Owner, 2026-12-01. The experiment was run by the owner outside this server.

**Evidence status: NOT REPRODUCED.** The program and the measurement files are not on the server. All numbers below are quoted from the owner's message.

**Analysis** by Claude (Opus 5.5).

## 1. Reported setting and results (quoted)

- **Machine:** a fixed deterministic TM with a binary counter, writes, head moves and an absorbing accept state.
- **Decision:** D^{(k)}_M(x) = 1 ⟺ M does not accept within 2^k steps.
- **Encoding:** positive 1-in-3-SAT, every variable in ≤ 3 clauses.
- **Laws applied jointly:** T201 identification, T151 local transfer, T199 contraction, T200 kernel elimination (weight 5), T191 bucket elimination, final consistency check.
- **Result:** 20 of 20 instances correct (10 SAT, 10 UNSAT), 0 branching.

| T | variables | clauses | SAT residual |
|---|---|---|---|
| 4 | 1,547 | 1,069 | 0 |
| 8 | 4,197 | 2,903 | 23–44 |
| 16 | 10,695 | 7,401 | 210–257 |
| 32 | 26,137 | 18,091 | 810–897 |
| 64 | 61,963 | 42,893 | 2,364–2,523 |

- **Reduction chain, T = 64 (SAT):** 61,963 → 45,140 (T201) → 11,736 (T199) → 11,735 (T200) → 2,364 (T191) → 0 open. Time 6.70 s.
- **Owner caveats:**
  - the machine is a fixed counter, not the universal D_U;
  - T151 is implemented with local rules only;
  - bucket elimination is limited to a chosen width;
  - many contractions only remove the auxiliary variables of the bounded-occurrence gadget.

## 2. Interpretation (PROVED where marked)

- **(a) Zero branching is expected (PROVED, elementary).**
  - For a deterministic machine with a fixed input, every tableau variable of step t+1 is a function of a constant-size window of step t.
  - In a propagation-complete Exact-One encoding, unit propagation (exact-one forcing) therefore derives all values in forward order. The chain implements this forcing among other things.
  - So "0 branches" shows the laws are sound and propagation-complete on the encoding. It says nothing about speed relative to T. The work is at least the number of forced values, i.e. at least the explicit tableau.
- **(b) The residual grows faster than the instance (computed from the table).**
  - Residual / variables: 0.8% (T = 8), 2.2% (16), 3.3% (32), 3.8% (64).
  - Residual growth per doubling of T: ×7, ×3.7, ×2.8. Variable growth: ×2.7, ×2.5, ×2.4.
  - So there is no relative compression; the residual is about T^{1.5} over the measured range.
  - Every explicit run has cost ≥ instance size ≥ T, consistent with Law 205.1.
- **(c) The counter machine is the easy case for joint action (PROVED).**
  - The counter step x ↦ x + 1 is affine over ℤ/2^k. Its joint action F^T(x) = x + T has a representation of dimension O(1) over ℤ/2^k (T205 §1), at cost poly(k).
  - The experiment does not detect this compressibility because it processes the explicit tableau.
  - Hence the counter is not evidence about the universal diagonaliser, whose runs fall under Law 205.1 (d ≥ T^{1/ω} for cheap representations).
- **(d) What the experiment does establish.**
  - The laws compose correctly on an encoded machine computation (I2), with bounded occurrence by construction (I4).
  - The first real values of the former "parameters" exist, for this machine: residual sizes, and kernel weight 5 in every instance.

## 3. The measurement that decides relevance (proposal; no new obligation)

The quantity that matters for T202/T205 is not the residual size. It is the **description size of the identification map** f(t,v) as a function of t: is it periodic or affine in t, so that a circuit of size poly(k) generates all identifications for all T?

1. Log, per instance, the list of identifications (stage, vertex pair, law).
2. Test whether the identifications at time layer t are a translate of those at t − p (periodicity), or affine in t.
3. Repeat with a non-affine machine, e.g. a small universal or random TM with a bounded number of states.

Prediction from Law 205.1:
- the counter shows periodic or affine structure, giving a small circuit;
- the universal machine cannot, uniformly and cheaply, for all T.

A deviation would expose a modelling error immediately.

## 4. Status

- T206: owner experiment recorded; NOT REPRODUCED. Interpretations (a) and (c) PROVED; (b) computed from the reported table.
- I5 (graph obligations): the graph DB is read-only for Claude. Obligations enter only through theory files plus pnp001-graph-sync.
- OPEN; no contradiction; P ≠ NP not claimed.
