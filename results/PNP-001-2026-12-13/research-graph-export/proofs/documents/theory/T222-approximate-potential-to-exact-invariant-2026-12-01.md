# T222 — Approximate potential + prefix budget ⇒ exact inductive invariant (2026-12-01)

**Source.** Owner message of 2026-12-01 (T66, Bingo search, prefix aggregation). It answers the open question of T220 §2.

**Worked by** Claude (Opus 5.5).

## 1. Owner's transformation (PROVED)

- **Edge bound.** 2|δ| ≤ Tδ² + 1/T (AM–GM), and Tδ² ≤ e_t for edges of layer t, so δ ≤ (e_t + 1/T)/2 = h(t+1) − h(t), with h(t) = (B(t) + t/T)/2.
- **Monotone residual.** R(t,x) = u(t,x) − h(t) satisfies R(t+1, F(x)) ≤ R(t,x) on every edge.
- **Invariant.** I = {(t,x) : R ≤ 0}:
  - contains (0, x₀), since u(x₀) = 0 and h(0) = 0;
  - is closed under F;
  - excludes accepting ends, where R = 1 − (U+1)/2 = (1−U)/2 > 0.
- So I is an **exact inductive invariant** certifying rejection.
- **Budget form.** Any B with B(0) = 0, B(T) < 1 and B(t+1) − B(t) ≥ Tδ² on layer t works. These are local ∀-checks (Π₁); no global SUM is needed.
- **Owner's numeric example** (T = 4, U = 9/16, h-step 25/128, h(4) = 25/32). Arithmetic CONFIRMED. The listed potentials 1/4 … 1 belong to the accepting component, which x₀ does not reach.

## 2. Consequence for T220 / T183.65 (PROVED)

- A compact approximate potential (size s_u) plus a compact budget (size s_B) gives a compact exact invariant of size O(s_u + s_B + log T).
- Hence **approximate potentials give no more power than exact invariants**, up to an additive budget circuit. T220 §2's question is answered negatively.
- T183.65 therefore extends: under P = NP there is no compact approximate potential with U < 1 on M_k's diagonal either (size ≤ B − O(s_B)).
- Unconditionally, existence of compact (u, B) for D_U's rejecting instances is (B) on the reject side. OPEN; non-relativising (Cor 190.3).

## 3. Note

- The construction is a Lyapunov/ranking-function argument: Σ g(t) < 1 bounds the total rise along any run. Energy is one way to supply g; any locally checkable step bound g with Σg < 1 works.
- Bingo export: the owner reports T66 / koopman–lucas period duality found; the full live set (379 syntheses) was not accessible to the owner. NOT REVIEWED here.

P ≠ NP not claimed.

## 4. Owner follow-up: one constant suffices (PROVED; supersedes the budget form of §1)

- Use h_b(t) = b + t/(2T), with b ∈ [0, ½).
- Edge v = (t,x) → w = (t+1, F(x)) crosses upward ⟺ b ∈ J_vw = [u(v) − t/(2T), u(w) − (t+1)/(2T)). Its length is max(0, δ − 1/(2T)).
- **Interval bound.** δ − 1/(2T) ≤ (T/2)δ², since (T/2)δ² − δ + 1/(2T) = (T/2)(δ − 1/T)² ≥ 0.
- **Union.** |∪J_vw| ≤ Σ|J_vw| ≤ U/2 < ½. So some b ∈ [0, ½) lies in no J_vw.
- **Boundary.** u(x₀) = 0 ≤ b, and at an accepting end u = 1 > b + ½. So I_b = {u ≤ h_b} is an exact inductive invariant.
- **Choice of b.** b can be taken as 0 or as a right endpoint of some J_vw, so it has the bit length of u-values plus O(log T). Finding b is ∃b ∀edges (Σ₂): poly(s, m, log T) under P = NP. The owner's run (312/312) is NOT REPRODUCED, but the proof is complete.
- **Consequence (as §2, now without the budget circuit).** A compact approximate potential of size s gives a compact exact invariant of size s + O(s + log T). On M_k's diagonal under P = NP, both are excluded (183.65). Unconditional existence of a compact u for D_U's rejecting instances = (B), reject side. OPEN.
