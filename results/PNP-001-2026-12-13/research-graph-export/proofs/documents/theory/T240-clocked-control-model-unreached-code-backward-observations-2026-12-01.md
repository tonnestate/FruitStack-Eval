# T240 — Clocked control model (T232 run): unreached code matters, backward observations are not cheaper (2026-12-01)

**Source.** Owner message of 2026-12-01 with script `T232_clocked_diagonal_control.py` (copied unchanged to `checks/T240/owner/`, run with `python3 -I`).

**Worked by** Claude (Opus 5.5). Checks: `checks/T240/owner_run.out` (owner script, reproduced); `checks/T240/backward.py` → `backward.out` (own extension, reuses the owner's predicate enumeration).

## 1. Owner claims

| Claim | Status |
|---|---|
| Model: T = 2^m, states (t, pc, bit), pc ∈ {0..q−1} ∪ {2 = accept, 3 = reject/timeout}; 2-bit: 4 codes, 30 states, 6 address bits; 4-bit: 16 codes, 136 states, 8 address bits | REPRODUCED |
| Predicates up to 4 gates: 6 170 (m = 2), 44 790 (m = 4) | REPRODUCED (8+33+165+899+5065; 10+60+464+4122+40134) |
| 9 rejected diagonal inputs at m = 4; pointwise ≤ 4 gates: 0000, 0100, 0111; global ≤ 4: 0000 only | REPRODUCED exactly; ">4" are lower bounds only |
| Unreached program parts change witness size | CONFIRMED with a clean pair: 0000 and 1100 have the same start state (b = 0) and the same executed path (accept at pc 0), pointwise size 4 vs > 4. (0100/1000 also differ in the start bit.) Reason: inductivity is required on every state inside the predicate, and F on those states depends on the whole code |
| Ψ_{k,r} = Φ_k ⊕ (ψ_0..ψ_r), ψ_j = [v ∉ B^{(j)}], d_{k,r} = Σ_{j≤k} C(a,j) + r + 1, step bound from T230 | PROVED (T237 with extra coordinates) |

## 2. Own extension (check `backward.out`)

- Backward closure B^{(j)} saturates after 1–4 steps on all 9 rejected codes (accepted programs here do not loop).
- Minimal gate level of the **largest** inductive invariant ¬Pre*(B): 4 for 0000, > 4 for the other 8. Levels of ψ_j: ψ_0 = ¬B costs 2; from j = 1 or 2 on > 4 in 8 of 9 codes.
- So the backward observations are not cheaper than the forward separators on this model; their representation is the whole cost (owner, correct).

## 3. Classification (PROVED)

- **Completeness is trivial, cost is everything.** ψ_∞ = ¬Pre*(B) alone separates whenever the start is safe; it is the largest inductive invariant. On D_U, a circuit for ψ_∞ decides "does configuration v reach rejection/timeout within the clock" for all v: a compact ψ_∞ is (B) itself; under P = NP excluded i.o. (hierarchy), unconditionally OPEN.
- **Unreached code.** The effect is relative inductiveness: invariants must be closed on unreachable states they contain. The standard repair (from memory, NOT REVIEWED) is induction relative to reachability frames (IC3/PDR). In our terms: restricting the inductivity check to B-free predecessors of the reachable set changes nothing for soundness only if the restriction is itself certified — it moves cost, it does not remove it.
- **Model status.** Finite control model, not a universal machine (owner, correct). Gate budgets ≤ 4 only; no asymptotics.

## 4. Verdict

Owner run REPRODUCED exactly. The unreached-code effect is real (clean pair 0000/1100). Backward observations ψ_j and the largest invariant are mostly > 4 gates here; they do not lower the cost. OPEN; P ≠ NP not claimed.
