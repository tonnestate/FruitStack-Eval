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
