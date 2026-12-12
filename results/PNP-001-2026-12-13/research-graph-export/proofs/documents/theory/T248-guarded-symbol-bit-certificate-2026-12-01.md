# T248 — Selective event witness: one guarded symbol bit (2026-12-01)

**Source.** Owner message + script `T248_guarded_event_certificate.py` (2026-12-01).

**Worked by** Claude (Opus 5.5).
- Owner script unchanged in `checks/T248/owner/` with the unchanged `T246_event_projection.py` and `T247_interval_event_algebra_original.py`; run isolated → `checks/T248/owner/owner_run.out`, rc 0.
- Own check: `checks/T248/pi1.py` → `pi1.out` (Π₁ counterpart with pointer).

## 1. Owner claims

| Claim | Status |
|---|---|
| Witness β_t = written symbol, relevant only at the bijective events (id, NOT); conditional and constant events fix (A_t, B_t) from K; empty map invalid | PROVED (descriptor table) |
| Accepting control trace valid ⇔ ∃β satisfying laws A/B of T245 on (A,B) | PROVED (induction; constant events need no read since both inputs give the same transition and output) |
| 1 522 runs; 5 456 β assignments (5 120 accepted) all classified correctly; 196/196 relevant bit flips and 24 552/24 552 control mutations (∀β) detected | REPRODUCED |
| Gate table: K 937, J+L 1 032, J 984, K+β 939; long runs (t ≥ 4) K 257, K+β 259, J 304, J+L 352 | REPRODUCED exactly (owner metric, DAG upper bounds) |
| 6 visit words contain NOT with non-NOT root; in 4 an odd NOT parity decides a later guarded transition, e.g. (1↦0)∘NOT = (0↦0) | REPRODUCED; **corrects my T247 answer** ("only on the 22 NOT-root cells does Z₂ act") — accepted |
| Under P=NP: C_{D_U} ≤ poly(s_K + s_β + n²) | PROVED: ∃K,β ∀t,u ∃v is Σ₃ in s + n², collapses under P=NP; β is a witness, so no ⊕-count is needed for the decision |

## 2. Precision: like-for-like comparison (measured)

The owner compares K+β (checked by ∀t,u ∃v, Π₂) with K+r+π (T246, checked Π₁). Same quantifier level:

| Form | Check | Long-run gates |
|---|---|---|
| J+L | Π₁ | 352 |
| K+β+L (`pi1.out`) | Π₁ | 319 |
| K+r+π (T246) | Π₁ | 315 |
| J | Π₂ | 304 |
| K+β | Π₂ | 259 |

- Π₂ like-for-like: J 304 → K+β 259 = −14.8 %. Π₁ like-for-like: K+β+L 319 ≈ K+r+π 315.
- The −17.8 % against 315 comes mainly from dropping the pointer (one more quantifier), not from β. Under P=NP both levels cost poly, so for the D_U cost the Π₂ form is legitimate; for the (B) shape it is k = 3 instead of k = 2 (same class of statement, T171).
- Only 8 relevant β events occur in the 42 long runs (196 in all); β's formula cost there is 2.

## 3. Classification (PROVED)

- s_K + s_β = 2^{o(n²)} for all accepting D_U runs is (B). Under P=NP false infinitely often (T183.65); unconditionally OPEN.
- β removes the parity from verification and from the decision (witness, not constructed from K); whether β has a small circuit on universal runs is the open quantity — the NOT parity along each cell's visit word is exactly what β must encode at bijective events.
- Gains are constant factors on runs of length ≤ 6.

## 4. Verdict

- Owner run REPRODUCED in full; equivalence theorem PROVED; owner correction on hidden NOT effects ACCEPTED.
- Precision: equal-quantifier comparison gives −14.8 % (Π₂) and ≈ 0 % (Π₁).
- (B) OPEN; P ≠ NP not claimed.
