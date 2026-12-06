# T246 — Control trace, reset and parity: elimination of the read symbols (2026-12-01)

**Source.** Owner message 2026-12-01 (event algebra T245 on the T241 machines). Owner script `T246_event_projection.py` received in a follow-up message (SHA-256 740f5760…1644, identical to the resend); stored unchanged in `checks/T246/owner/`, run isolated (`python3 -I`) → `checks/T246/owner/owner_run.out`, rc 0.

**Worked by** Claude (Opus 5.5). Own check: `checks/T246/reset_parity.py` → `reset_parity.out` (all 1 522 accepting q = 2 runs of T241).

## 1. Owner claims

| Claim | Status |
|---|---|
| Control trace K(t) = (p_t, q_t, q_{t+1}, d_t); partial symbol map g_t(a) = b iff δ(q_t,a) = (q_{t+1},b,d_t) | PROVED (definition) |
| Exactly 9 partial maps on {0,1} | PROVED (3² partial functions) |
| Classes: identity, negation, reset (constant or conditional) | PROVED: every map defined on ≤ 1 point or constant fixes its output |
| a_t = b_{r(t)} ⊕ (parity of NOT events at p_t after the last reset r(t)), else initial content | PROVED (induction over the visits of a cell); check: 0 failures over all reads of 1 522 runs |
| 1 522 runs, 1 494 without NOT events, 28 with | REPRODUCED (28 runs contain a NOT event) |
| 24 552 corrupted control traces, 0 undetected | REPRODUCED (single (q_{t+1},d_t) mutations; checker replays reset/parity explicitly) |
| Formula/circuit table (1 032 → 937; 352 → 257, −26.99 % for t = 4..6) | REPRODUCED exactly (DAG totals 0/400/280/92/36/129 vs 0/400/280/128/49/175). Per-bit XOR/AND tree minima exact; shared DAGs upper bounds |
| Without NOT: consistency is ∃/∀ only, no counting | PROVED (with the pointer to the last reset, as in T245: Π₁ check) |
| With q_NOT NOT events found by repeated NP queries: C ≤ (q_NOT+1)·poly(s_K + n²) | PROVED with precision: the queries contain the list found so far, so poly(s_K + n² + q_NOT·n²) |

## 2. Precisions (PROVED / measured)

- **Only 6 of the 28 runs actually use the parity.** In 22 runs the NOT event hits a cell that is never read again. Measured: NOT on a later re-read cell in 6/1 522 runs.
- **The parity is no counting obstacle.** Add one witness bit-circuit π(t) = parity since the last reset, checked locally along the visit chain: π(t) = π(L(t)) ⊕ [g_{L(t)} = NOT] if g_{L(t)} is not a reset, else 0. This is a ∀t check with the pointer L from T245 (Π₁). So general control traces stay in the Σ₂ search form ∃K,L,π ∀ — no ⊕-quantifier, no FP = #P assumption, and the q_NOT bound is not needed. Cost: s_K + s_L + s_π instead of s_K.
- **Total maps carry no read constraint.** If g_t is identity, negation or constant, K(t) is consistent with both read values; only conditional events (4 of the 9 maps) impose a check "value ∈ dom g_t". Measured event mix: conditional 1 836 (incl. 1 496 of type 0↦0 only), identity 166, constant 56, NOT 30.

## 2a. Fair size comparison (measured, `checks/T246/fair.py` → `fair.out`)

The owner's 'skeleton' K is checked by explicit replay of reset and parity; the 'full' column J+L is Π₁-checkable. The Π₁-checkable counterpart of K is K + r(t) (last-reset pointer) + π(t) (parity bit).

| t | runs | DAG K | DAG K+r+π | DAG J+L |
|---|---|---|---|---|
| 4 | 28 | 92 | 118 | 128 |
| 5 | 4 | 36 | 44 | 49 |
| 6 | 10 | 129 | 153 | 175 |
| Σ t ≥ 4 | 42 | 257 | 315 | 352 |

Like-for-like saving: 352 → 315 = −10.5 % (not −27 %). Same metric and encoding as the owner (DAG upper bounds).

## 3. Classification (PROVED)

- K → J needs, per read, the last reset (NP search) and the parity. **Corrected (owner, 2026-12-01; accepted):** the earlier line "under P = NP: s_J ≤ poly(s_K + n²)" was wrong in general. The parity of NOT events over an exponential time range is a ⊕-count; P = NP is not assumed to give ⊕P ⊆ P (FP = #P not assumed). Correct statements:
  - unconditionally: s_J ≤ poly(s_K + s_r + s_π + n²), since a_t = b_{r(t)} ⊕ π(t) is a direct circuit;
  - under P = NP: s_J ≤ poly(s_K + n²) only for traces without NOT events, or with q_NOT NOT events found by search: (q_NOT+1)·poly(s_K + n² + q_NOT·n²);
  - the witness π removes the counting obstacle for verification, not for constructing the witness.
  The projection removes identity events from the description but not from the open quantity.
- s_K(n) = 2^{o(n²)} for all accepting D_U runs is (B), exactly as in T245 (with π: ∃K,L,π ∀, Σ₂). Under P = NP false infinitely often (T183.65); unconditionally OPEN.
- The measured gate saving (−27 % on t = 4..6, owner, not reproduced) is a constant factor on runs of length ≤ 6.

## 4. Verdict

- Reset/parity law PROVED and checked (0 failures); counts 1 522 / 1 494 / 28 REPRODUCED.
- Precisions: only 6 runs really need the parity; the parity is locally checkable by one witness bit, so no counting is needed in general.
- Circuit table REPRODUCED; fair comparison (§2a) reduces the saving from 27 % to 10.5 %. (B) OPEN; P ≠ NP not claimed.
