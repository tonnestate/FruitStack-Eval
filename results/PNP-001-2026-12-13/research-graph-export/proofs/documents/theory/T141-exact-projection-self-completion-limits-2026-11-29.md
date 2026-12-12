# T141: Exact projection, adaptive self-completion with defined objects, OBDD vs. circuit (2026-11-29)

Status: **PROVED (elementary)**:
- the elimination identity;
- the OBDD counterexample;
- an unconditional width lower bound Ω(N) for one concrete mechanism class (adaptive exact projection over truth tables, with or without defined objects in the full-run form) on the T138 family.

**OPEN**: the compact-circuit variant and the general mechanism with partial derivations plus extensions (Extended-Resolution-like). Here a lower bound for the mechanism concerns only this mechanism, not P ≠ NP. T127.B(b), (40a), (8) OPEN. Not independently verified. The ID T141 was checked free in theory/.

Owner missions: "Certified Recursive Algebraic Self-Completion" and "Adaptive Algebraic Self-Completion" (both 2026-11-29). Checks:
- checks/T141_recursive_elimination.py → T141_recursive_elimination_results.json (Fable's baseline);
- checks/T142_adaptive_self_completion.py → T142_adaptive_self_completion_results.json.

## 1. Exact projection (owner §3–§5 of the first mission): PROVED
Setting: q_i(a,y) is Boolean with u_i = q_i(0,y) and v_i = q_i(1,y).

- **Equivalence.** ∃a ∀i q_i = 0 ⇔ (∀i u_i = 0) ∨ (∀i v_i = 0) ⇔ ∀i,j u_i v_j = 0, pointwise on {0,1}^d.
- **Identity in the polynomial ring F₂[a,y]** (q_i = u_i + a(u_i+v_i), linear in a):
  u_i v_j = (1+a) v_j q_i + a u_i q_j + (a²+a)(u_i u_j + v_i v_j).
  The Boolean-axiom multiplier is explicit: u_i u_j + v_i v_j. This was checked by exact expansion in F₂[a,u_i,v_i,u_j,v_j] and by exhaustive check.
- **U·V compression.** U = 1+∏(1+u_i) and V = 1+∏(1+v_j) are the ORs of the u_i and the v_j, so UV = 0 ⇔ all u_i v_j = 0.
  - Cost: given the q_i circuits, it takes 2k+1 extra gates plus the copies q(a=0), q(a=1). Sharing is possible for gates that do not depend on a.
- **Known.** This is Davis–Putnam / bucket elimination, i.e. the existential quantification ∃a, in algebraic form (Dechter 1999: recalled, the PDF was not retrievable). In knowledge compilation it is "forgetting" (Darwiche–Marquis, JAIR 17 (2002), read: Def. 5.6/5.7, Prop. 5.1/Table 7). Polytime forgetting of multiple variables holds only for DNNF, DNF, PI and MODS, not for FBDD, OBDD or OBDD<.

## 2. OBDD counterexample (owner §4 of the second mission): PROVED, counts checked for n ≤ 6
F(x,y) = ∏(1+x_i+y_i) = [x = y].
- **Order x₁..xₙ,y₁..yₙ.** After the x-prefix the 2ⁿ subfunctions [y = x] are pairwise distinct, so the OBDD width is 2ⁿ (counted: 2, 4, …, 64).
- **Interleaved order.** The maximum number of distinct subfunctions per cut is ≤ 3.
- **Explicit monomials:** 3ⁿ (the factors are on disjoint variables).
- **Algebraic circuit:** 3n − 1 gates.
- **Induced width:** 1 for the factor system {1+x_i+y_i}, but 2n if F is treated as one constraint.

The four measures (OBDD width, induced width, explicit polynomial size, DAG size) separate pairwise. No lower bound is transferred between them below; every bound below names its model.

## 3. Mechanism class M and its limit: PROVED
M is defined by three operations:
- (i) definitional objects z = f(existing objects), with the originals kept (owner rule);
- (ii) exact projection of a variable by joining all tables containing it and taking ∃ (§1);
- (iii) an arbitrary adaptive choice at every step.

Cost is at least 2^w, where w is the largest joint scope.

- **PC simulation.** Everything on a scope J is PC-derivable from constraints on J in degree ≤ |J|+1, and the projection step is the §1 identity in degree ≤ |J|+1. So a run of M **without** definitions that derives a contradiction gives a PC refutation (over B_y, or over B_x for the original encoding) of degree ≤ w+1.
- **Consequence with T138 §4–§5** (Alekhnovich–Razborov Cor. 4.7, k=3, Δ ≥ 6): on Φ_F, w ≥ ⌈deg_PC(F)/2⌉ − 1 = Ω(N), w.h.p. and unconditionally.
- **With definitions (full-run form, as implemented).** The run eliminates every object of the component, so its elimination graph contains the primal graph of the kept originals. By subgraph monotonicity, w ≥ tw(G_orig) + 1. The PC bound applied to the best order of the originals alone gives tw(G_orig) + 1 ≥ Ω(N).
  - Defined objects therefore cannot lower the width of M below Ω(N).
  - Only projections that discard objects with a cheaper operator (e.g. Gaussian parity resolution X → Y) changed the width, and Y is still Ω(N) by the PC argument.
- **Not covered (OPEN):**
  - (a) Partial derivations that use extension variables: this is the Extended-Resolution/EF regime, for which no superpolynomial lower bounds are known (recalled).
  - (b) Compact DAG projection without tables (U·V circuits). The final object is a constant circuit, and deciding the constant for all instances is SAT. T140 shows the corresponding identity check is coNP-complete, and an IPS lifting meets VP ≠ VNP (Grochow–Pitassi, read).

## 4. Measurements (same confirmed instances, T138 gadget family from random 3-CNF, Δ = 6)
Every run gave the correct verdict: it matched brute force (owner instances) or the CNF truth table (gadgets).

| instance | d | w(Y) | w(X) | w(EXT) | certificate entries Y / X / EXT | defs built / reused |
|---|---|---|---|---|---|---|
| owner12 | 3 | 3 | 6 | 3 | 210 / 534 / 262 | 3 / 2 |
| owner28 | 7 | 7 | 10 | 12 | 5.4e3 / 7.4e3 / 9.1e4 | 30 / 11 |
| gadget n=3 | 40 | 5 | 7 | 7 | 5.5e3 / 4.0e3 / 1.1e4 | 91 / 20 |
| gadget n=6 | 79 | 7 | 11 | 10 | 2.2e4 / 5.3e4 / 6.1e4 | 188 / 49 |
| gadget n=8 | 105 | 9 | 12 | 12 | 6.3e4 / 1.1e5 / 2.0e5 | 253 / 76 |
| gadget n=10 | 131 | 11 | 15 | 16 | 2.3e5 / 1.3e6 / 2.3e6 | 318 / 84 |
| gadget n=12 | 157 | 12 | 16 | 17 | 5.2e5 / 2.4e6 / 4.5e6 | 379 / 108 |

Universes:
- **Y:** parity-resolved residual.
- **X:** original Exact-One.
- **EXT:** Y plus hash-consed XOR definitions with shared prefixes, residuals rewritten as z_i z_j = 0.

Recorded per run in the JSON: detection (candidate evaluations), construction, storage, certificate, steps, time. Wall time at n=12: 0.9 s (Y), 5.7 s (X), 14.3 s (EXT).

Baseline T141 (pair-product mode E vs compact UV mode C, min-fill width 2…8 for n ≤ 8): products 22 → 14714, compact circuit size 105 → 173777.

Reading:
- Shared definitions were reused (108 reuses at n=12) but never reduced w. That is consistent with §3.
- The finite data are only consistent with §3 and are not used as proof. The proof is §3.

## 5. Comparison (owner §7)
- **Polynomial Calculus:** simulates M without definitions in degree w+1 (§3).
- **Extended systems:** definitions are extension variables. M with partial derivations plus extensions lies in the ER/EF regime, where no lower bounds are known.
- **Knowledge compilation:** forgetting is polytime only on DNNF-type targets (Darwiche–Marquis Table 7). Compiling into them costs exp(width) in known algorithms (recalled).
- **Equality saturation:** hash-consing = the shared definitions of EXT. Recognising identities modulo the Boolean ideal is the coNP-complete check of T140.

Possible shortcut not excluded: cheaper non-table projection operators (like Gaussian elimination for XOR) for further constraint types. These exist only where a polymorphism exists (T137 B: E has projections only), recalled CSP theory.

## 6. PNP-001 back-transfer
§3 is a filter: any algorithm that is a run of M is unconditionally exponential on Φ_F. The open part is exactly §3 (a)/(b), which needs EF-strength or algebraic-circuit lower bounds. The obligation for B is unchanged.
