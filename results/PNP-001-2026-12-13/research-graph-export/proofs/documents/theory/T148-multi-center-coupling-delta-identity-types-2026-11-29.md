# T148 — k-center coupling, δ-rules, identity types (2026-11-29)

Status: **PROVED** (rules), **CONFIRMED** (measurements, checks/T148_multi_center_coupling.py, T148b_identity_types.py). Not FruitStack-verified.

## Rules
- **K:** (1,0) ∈ Z_{L1}+…+Z_{Lk} ⇒ h_{L1+…+Lk} = 0.
  - Detected per anchor center by Gauss elimination with provenance masks.
  - No combination enumeration.
- **δ(W,L) = dim(W+L̂) − dim L̂:**
  - δ=0: h_L = 0.
  - δ=1: (1,w) ∈ Z_L.
  - δ≥2: kept factorized; re-examined when L̂ grows.

## Identity classification (T148b)
1. **Ordinary identities in F2[y]:**
   - sum-1 certificate core;
   - R2 with concatenated bases;
   - δ1 identity h_{L+⟨w⟩} = h_L(1+w);
   - resolution step.
2. **Only in B_y (Boolean reduction):**
   - overlap idempotence;
   - basis independence of h_L;
   - h_L·l = 0.
3. **Only modulo the initial conditions:** all derived relations.

## Degree
The δ-cascade is width-2 Res(⊕), so it has PC degree ≤ 3.

## Measurements
| Instance | Result | Basis extensions | Detail |
|---|---|---|---|
| owner28 | REFUTED | 172 | 26 centers, δ0 216, δ1 831, δ≥2 329, 569 pending activated |
| owner12 | REFUTED | | |
| gadget n3, n4, n6 (n6: 8874 ext.) | REFUTED | | |
| gadget n5 (satisfiable) | not refuted | | 192 k-detections |
| gadget n7, n8 | not refuted within cap | | run ended by PID 1676746 after 1770 s (no more scaling runs) |
| planted | 0/12 refuted | | |
