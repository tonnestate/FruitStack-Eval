# T149 — Temporary higher-dimensional centers; degree of the complete derivations (2026-11-29)

Status:
- **PROVED:** soundness of the temporary closure and the degree bounds.
- **CONFIRMED:** measurements (checks/T149_temporary_centers.py, T149b_scaling.py).
- **BARRIER (proved for this mechanism):** PC degree ≤ 4, so the T138 limit applies. No claim to overcome the degree barrier.

## Temporary closure
- C₀ = S; C_{t+1} = C_t + span{f·1+v : (f,v) ∈ Z_M, M ⊆ C_t}.
- Invariant: h_S u = 0 for u ∈ C_t.
- 1 ∈ C_t ⇒ h_S = 0.
- Probe S = L̂+⟨a⟩, with a a generator of an existing line center. On success, store (1,a) ∈ Z_L plus the chain certificate. S itself is never stored.

## Degree (PROVED)
- Permanent mechanism: h_L(f+v) = h_L·[h_M(f+v)] + [h_L m]·(f+v), with both brackets known relations of degree 2. So it has PC degree ≤ 3.
- Probe step: h_S = h_L(1+a) has degree 2, so ≤ 4.

## Measurements
- owner28/12 and gadgets n6/7/8/10: REFUTED, with 0 probes.
  - n10: 2209 basis extensions, 1435 couplings, 10 s.
- Scaling gadgets (unsat only w.h.p., not proved):
  | n | probes | probe successes | time |
  |---|---|---|---|
  | 14, 16, 20, 24 | 0 | — | — |
  | 32 | 13 | 3 (max probe degree 4) | 278 s |
  All REFUTED.
- Planted: 0/6 refuted.
- These successes are no evidence against the A–R bound: its constant is small (≈ n/(36·ln 6)·unknown), so it only bites at large n.

## Genuine fixpoint on a provably unsat instance (found in T150)
CNT2_p36 (n=104, d=34): T149 reaches a real fixpoint, i.e. the last probe round had 0 successes and no cap was hit. See T150.
