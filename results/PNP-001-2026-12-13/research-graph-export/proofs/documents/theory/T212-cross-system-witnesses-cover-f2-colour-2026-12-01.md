# T212 — Cross-system witnesses: weighted cover, F₂ circuit identity, colour parity (2026-12-01)

**Source.** Owner message of 2026-12-01, with runs on 160 random instances, 98 wheels and 5 named instances. The package is NOT on the server, so those runs are NOT REPRODUCED.

**Worked by** Claude (Opus 5.5). Independent re-check of the central witnesses: `checks/T212/witnesses.py` → `witnesses.out`.

## 1. Re-checked (PROVED / CONFIRMED)

**Quadratic cover certificate.**
- Σ_{x∈A}(1 − Σc_i f_i)² = |A| − 2cᵀv + cᵀGc, with G_ij = |E_i∩E_j| and v_i = |E_i|. PROVED: f_i² = f_i, and every entry is a rank count.
- If the value is 0, then Σc_i f_i ≡ 1 on A. Every x lies in some E_i, so the instance is UNSAT (sound).
- Gc = v are the normal equations, so they are always solvable. The residual is 0 iff 1_A ∈ span{f_i}.

**Fano plane.**
- |A| = 8, |E_i| = 2, and the common intersection is the single point 1111111.
- Σf_i − 6f_∩ ≡ 1 holds on A. The quadratic identity gives 0 = 0. CONFIRMED.

**F₂ witness for Fano.** ⊕f_i ≡ 1 on A (every x violates an odd number of clauses). CONFIRMED; it is the same fact as T199 (1 or 7 violated clauses).

**Odd-wheel identity.**
- m mod 2 = Σ(b_ib_{i+1} + c_ic_{i+1}) + Σa_i(b_{i−1} + b_{i+1} + a_{i+1}) over F₂, with c_i = 1 + a_i + b_i.
- CONFIRMED for m = 3..9 by brute force, and even as a Boolean identity without one-hot constraints. Owner: symbolic check for m ≤ 100.
- Every summand vanishes on proper colourings with hub colour a, so odd m gives 0 = 1. The witness has linear size.

## 2. Classification (PROVED)

- **Weighted cover over ℝ.**
  - With only the E_i, the system is incomplete. Fano already needs the extra region f_∩.
  - With all intersections it is the Möbius sum of T211 §2, which is always complete but of lattice size.
  - Witness size = the number of regions needed, so this is the T211 question again.
- **F₂ circuit witness 1 = ⊕p_iq_i, q_i = x_ax_b on A.**
  - This is a Nullstellensatz certificate over F₂ relative to the parity space; the parity part is free.
  - Degree 2–3 on the five instances.
- **Why the colour transfer works on wheels.** An odd wheel is an odd cycle after fixing the hub, i.e. a pure parity contradiction (Tseitin type), and F₂ sees parity for free. The success is expected and says nothing about instances without parity structure.
- **Division of labour:** F₂ sees parity contradictions, F₃ sees mod-3 contradictions (T199, GF(3)-blind instance), and the weighted cover over ℝ sees counting. Hard instances are those visible to none of them at low degree: the joint multi-characteristic system of T151.

## 3. Ported test (proposed; the literature is NOT REVIEWED, from memory)

- Lauria–Nordström (CCC 2017): k-colouring instances with linear Nullstellensatz/PC degree over every field.
- Composed with the local T138 colouring → Exact-One reduction, degree lower bounds survive up to constant factors, since local substitutions preserve degree up to a constant.
- Via Impagliazzo–Pudlák–Sgall, the size is exp(Ω(d²/n)).
- So the F₂ witness system needs linear degree on these instances, and that is the decisive test for the colour transfer.
- Per Cook–Reckhow (T208 §6) this is a per-system statement, not P ≠ NP.

## 4. Verdict

- The three witness types are correct and checkable from overlap ranks without enumerating A.
- The colour transfer is a genuine algebraic identity of linear size on odd wheels.
- Completeness and polynomial size on all UNSAT instances are NOT shown. On hard colouring families a degree lower bound is expected (§3).
- OPEN; P ≠ NP not claimed.
