# T241 — Minimal causal cell witnesses on enumerated one-tape machines (2026-12-01)

**Source.** Owner message of 2026-12-01 with script `T240_local_causal_certificates.py` (owner called it T240; T240 was already used for the clocked control model, so this is T241). Script copied unchanged to `checks/T241/owner/`, run with `python3 -I`.

**Worked by** Claude (Opus 5.5). Check: `checks/T241/owner_run.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| Sufficient window subsets J: ∀z ∈ Σ³: z_J = c_J ⇒ f(z) = f(c); exact elimination | PROVED (definition; minimal masks suffice since supersets only enlarge unions) |
| C(t, S) = \|S\| + min_{J_p} C(t−1, ∪_p J_{t,p}), C(0, S) = \|S\|: exact optimum within the class "fixed symbol or Σ" | PROVED (the script's DP enumerates all minimal-support choices with dominance pruning) |
| 36 one-state + 10 000 two-state machines, T = 16; 1 528 accepting (6 + 1 522); independent simulator, 0 mismatches | REPRODUCED |
| Two-state table (time: count, cone, min–max witness): 1: 1000, 4, 2 · 2: 400, 9, 4–5 · 3: 80, 16, 6–9 · 4: 28, 25, 11–14 · 5: 4, 36, 18–23 · 6: 10, 49, 25–33 | REPRODUCED exactly |
| Total 10 214 cone cells → 5 000 witness cells (−51.05 %) | CORRECTED: the run gives 4 966 witness cells (sum of the per-time sums 2000+1672+576+350+82+286), i.e. −51.38 %. Cone total 10 214 confirmed |
| R(t,p) = {c_{t,p}} on W, Σ elsewhere: a sound T238 cell relation for the **accept** side | PROVED. Polarity (owner, correct): D_U(⟨i,y⟩) = 0 ⟺ M_i accepts, so these are certificates for D_U's reject side via forced acceptance of M_i |

## 2. Classification (PROVED)

- **Constant-factor saving.** All accepting runs here stop by t = 6. The minimal witness is about half the cone (25–33 of 49 at t = 6); the data show no change of growth order. Each row needs ≥ 1 witness cell (the head chain), so |W| ≥ t + 1; explicit witnesses for runs of length 2^{Θ(n²)} are 2^{Θ(n²)}.
- **What remains is succinctness.** The owner's s(n) is the size of a compact, addressable description of W and its symbols: a succinct partial tableau. That is the T220 flow witness / T155 C1 form restricted to the causal cone; the condition s(n) = 2^{o(n²)} uniformly for D_U is (B) (T171: acceptance-certificate route ⟺ DTIME(τ) ⊆ Σ_k-time). Under P = NP excluded i.o. (hierarchy); unconditionally OPEN.
- **Idempotent union** W ∪ W = W allows sharing of identically addressed sub-witnesses; it is the T215 factorisation/reuse principle and gives savings only where the run itself repeats (compressible runs).
- Restrictions (owner, correct): only singleton-or-Σ relations, not general symbol sets or circuits.

## 3. Verdict

Owner enumeration REPRODUCED (one total corrected: 4 966, −51.38 %). Causal elimination is exact and halves the explicit cone on these machines; asymptotically the open quantity is the succinct description size s(n) — (B). OPEN; P ≠ NP not claimed.
