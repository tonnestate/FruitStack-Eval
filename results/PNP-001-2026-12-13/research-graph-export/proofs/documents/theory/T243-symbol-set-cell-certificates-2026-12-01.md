# T243 — Symbol-set cell certificates on the T240/T241 machine class (2026-12-01)

**Source.** Owner script `T242_symbol_set_certificates.py` (owner numbering T242; stored as T243 because T242 is the support law). It implements the combination T241+T238 proposed in the T241 answer: replace "fixed symbol or Σ" by arbitrary symbol sets R(t,p).

**Worked by** Claude (Opus 5.5).
- Owner script unchanged: `checks/T243/owner/T242_symbol_set_certificates.py` (imports the unchanged `checks/T243/owner/T240_local_causal_certificates.py`), run isolated (`python3 -I`, owner dir on sys.path) → `checks/T243/owner/owner_run.out` (15.1 s).
- Own check: `checks/T243/rows.py` → `rows.out` (per-machine exact optima for t ≤ 3, row coverage, |W| ≥ t+1).

## 1. Certificate class

- Cells: the light cone of the accepting head cell (t, p). A certificate is a support W; cells outside W carry Σ, row-0 cells in W carry their actual symbol, other cells in W carry the forward image of their three parents' sets.
- Soundness: `verify` asserts the closure f(a,b,c) ∈ R(cell) for all parent triples, and the target set ⊆ goal. Taking images is w.l.o.g.: any sound set assignment on W contains the propagated images, so minimising |W| is exact within the class.
- Goal "exact": target set = actual accepting symbol. Goal "accept": any symbol with the accept tag.

## 2. Results (reproduced, 0 deviations from the owner run)

| t | machines | T241 exact-symbol |W| | symbol-set |W| | improved | status |
|---|---|---|---|---|---|
| 1 | 1000 | 2000 | 2000 | 0 | optimal |
| 2 | 400 | 1672 | 1672 | 0 | optimal |
| 3 | 80 | 576 | 538 | 24 | optimal |
| 4 | 28 | 350 | 279 | 28 | upper bound |
| 5 | 4 | 82 | 64 | 4 | upper bound |
| 6 | 10 | 286 | 205 | 10 | upper bound |
| Σ | 1522 | 4966 | 4758 | 66 | — |

- Saving: 4.2 % overall; per t ≥ 3: 6.6 %, 20.3 %, 22.0 %, 28.3 %. For t ≥ 4 these are lower bounds on the saving (greedy with 12 orders).
- Goal "accept" never beats goal "exact" (identical sums in every row).
- Σ is over the q = 2 class only (1522 machines), the same set as the T241 table and its 4966 total; the 6 accepting q = 1 machines are not part of either sum.

## 3. Explicit bound survives (PROVED; check 0 violations)

**Claim.** In the symbol-set class every row 0..t contains a restricted cell, so |W| ≥ t+1.

**Proof.** Suppose row j is all Σ. Every headless symbol (b,−1) is produced from three headless parents (rule copies c), so each cell of row j+1 contains all headless symbols; by the same copy rule this persists to row t. The target set then contains (b,−1), which carries no accept tag — contradicting target ⊆ goal. ∎

Check (`rows.out`): t ≤ 3 exact optima, all 1480 certificates use every row; minimum supports 2, 4, 6 for t = 1, 2, 3; never above the T241 value.

## 4. Classification (PROVED)

- Symbol sets are the cell-wise relations R(t,p) of T238 restricted to the causal cone. They strictly beat single symbols from t = 3 on, and the relative saving grows with t on this range (0 → 28 %). The data cover t ≤ 6 only; no growth order can be read off.
- The gap measured is the T220 flow-vs-potential gap on real machines: potential-style (set) witnesses are smaller, but still explicit lists of cells.
- By §3, explicit symbol-set certificates for runs of length 2^{Θ(n²)} have size 2^{Θ(n²)}. A subdiagonal route needs a succinct description s(n) = 2^{o(n²)} of W and R — this is (B), as in T241. Excluded infinitely often under P = NP (T183.65), unconditionally OPEN.

## 5. Verdict

- Owner run CONFIRMED and reproduced; sums consistent with T241 (4966).
- New: |W| ≥ t+1 holds also for symbol sets (proof §3); the "accept" goal adds nothing.
- Constant-factor/method-level result. P ≠ NP not claimed; (B) OPEN.
