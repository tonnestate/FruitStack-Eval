# T197 — Graph covers, Z_3 cycle consistency and descent to Ω (2026-12-01)

Owner input (2026-12-01): soap films, covering spaces, graph covers, cycle consistency and group-valued flows.

Literature named by the owner and **NOT REVIEWED** here: Brakke 1995; Marchese–Massaccesi 2014; Vontobel 2013; Carioni–Pluda 2021; Pluda–Pozzetta 2023.

Worked by Claude (Opus 5.5). Evidence: `checks/T197/cover.py` → `cover.out`. Scope as before: D_U, Ω and the three clocks are unchanged; no new obligation; 40A is untouched.

## 1. Three-sheeted cover (owner claim; PROVED)

**Claim.** Every positive 1-in-3-SAT instance has a satisfiable 3-sheeted cover (lift) of its factor graph.

**Proof.**
- Give variable copy 0 the value 1 and copies 1 and 2 the value 0.
- Lift edge k (k = 0, 1, 2) of a clause by the cyclic permutation s ↦ s − k mod 3. Clause copy s then sees exactly one 1, namely from edge k = s.
- This also works for repeated variables, since each edge is lifted independently.

**Check.** 3000 random instances, 2085 of them unsatisfiable: the cover was satisfiable in all 3000.

**Interpretation.** The cover realises the uniform point x ≡ 1/3. That point is feasible for every positive 1-in-3 instance (every clause sum is 1).

**Consequence (PROVED).**
- Satisfiability in covers and the basic LP / Bethe-type relaxations carry **no** information about positive 1-in-3: they are satisfied for every instance.
- For the explicit 1-in-3 encoding of D_U (T138), the decision content lies **entirely in the descent**, i.e. the fibre-constant choice. "Existence in a cover" therefore does not decide D_U at any cost.
- This is a fail-fast stop for cover / LP relaxations as a decision mechanism.

## 2. Descent = trivial holonomy = cycle condition (PROVED, standard)

- A solution x̃ on a regular cover descends iff it is constant on fibres (invariant under the deck group). The descended object is then a solution of the base instance.
- **Z_3 tensions.** Write d_uv = c_v − c_u mod 3. Then d ∈ {±1}^E comes from a colouring iff every cycle sum is 0 mod 3; a cycle basis of dimension m − n + c suffices. Hence 3-colourability ⟺ there is a nowhere-zero Z_3 tension (Tutte / Minty; planar case: nowhere-zero 3-flow in the dual).
- **Check:** 400 random graphs, 0 deviations between the criterion and 3-colourability.
- **Link to our laws.** Over F_3, d ∈ {±1} ⟺ d² = 1, which is the (c_u − c_v)² = 1 law of T184/T186. So:

  **3COL = (linear subspace of tensions) ∩ (pointwise quadric d² = 1).**

  - Each part is easy: Gaussian elimination for the subspace; the quadric holds coordinatewise.
  - Their intersection is NP-complete.
  - The cycle condition is the linear part, "nowhere-zero" is the nonlinear part.

## 3. Relation to Ω, D_U and P = NP

- Cover, blow-up (T138) and the fractional 1/3 point are the same phenomenon: local consistency without descent.
- Descent is the original problem; there is no gain.
- Under P = NP, the existence of a nowhere-zero tension on an explicit graph is decidable in poly(|G|). For D_U's explicit graph, |G| ≥ 2^{Θ(n²)}, so there is no gain; it is the same as T196 §3.
- Cycle bases have size m − n + c, which is linear in the explicit size. An implicit or succinct cycle space would be (B) (T190).
- Group-valued currents (Marchese–Massaccesi) and calibrations (Carioni–Pluda) are, as reported by the owner, convex relaxations with possible fractional gaps. The 1/3 point is exactly such a gap: maximal and present in every instance. Their specific content is NOT REVIEWED.

**Verdict.**
- The owner's two claims are CONFIRMED.
- New consequence: cover / LP relaxations are information-free for positive 1-in-3. The whole difficulty is the descent, i.e. the nonlinear nowhere-zero condition on the linear tension space.
- No subdiagonal bound for D_U. OPEN; no contradiction.

## 4. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- §1 cover construction, including repeated variables;
- §2 descent and the Z_3 tension criterion;
- 3COL = tension subspace ∩ {d² = 1};
- the script, as a bounded plausibility check (not a proof).

**Corrections accepted:**
- **§1 "LP relaxations are information-free": REFUTED as stated.** For (x, x, x) no satisfying local tuple exists, so x ≡ 1/3 is not LP-feasible when a clause repeats a variable.
  - Corrected: the cover claim holds in general.
  - The LP / pseudo-distribution claim holds for instances with **three distinct variables per clause**. T198 uses only such instances.
  - "Bethe-type" is withdrawn as undefined.
- **§3 GAP.** T138 gives an Exact-One system for 3COL with a reduction caveat, not a positive 1-in-3 encoding of D_U.
  - Corrected: D_U's tableau reaches positive 1-in-3 (with distinct variables per clause) only through a standard polynomial reduction (positive 1-in-3 is NP-complete by Schaefer), of size poly(2^{Θ(n²)}).
  - The explicit-size argument stays the same.
