# T184 — Mal'tsev closure of 3-colourings and the two-to-three transition (2026-11-30)

Owner research order "Probabilistic Geometry of the Blow-Up Kernel and the Mal'tsev Transition". Worked by Claude (Opus 5.5). This file is recorded separately for independent review. Manuscript v0.92 is unchanged.

Evidence:
- `checks/T184/maltsev_blowup.py`: exact integers and Fractions. The FFT over Z_3^n is rounded and asserted integral, and it is cross-checked against direct triple enumeration for every graph with n ≤ 4.
- Outputs: `maltsev_results.json` and `maltsev_run.log`.

Notation:
- C = proper 3-colourings of G, as a subset of F_3^V.
- X, Y, Z are independent and uniform on C, and M = X − Y + Z.
- I_e = [M_u = M_v].
- d_e = c_v − c_u ∈ {±1} (orientation u < v).
- ρ_ef = E[d_e d_f].

## Results (all PROVED; exact check without mismatch)

**(M0) Symmetry.** Negation x ↦ −x (colours 1 ↔ 2) permutes C and maps d to −d. Hence E[d_e] = 0 and p_A(−s) = p_A(s).

**(M1) Edge law.** M_v − M_u = d_e(X) − d_e(Y) + d_e(Z) is a sum of three ±1 terms, so it is ≡ 0 (mod 3) only if all three terms are equal. Therefore:
- Pr(I_e = 1) = Σ_s Pr(d_e(X) = s) Pr(d_e(Y) = −s) Pr(d_e(Z) = s) = 2 · (1/2)³ = 1/4;
- E viol(M) = |E|/4 for every 3-colourable G.

This first moment is structure-blind: it depends on |E| only.

**(M2) Covariance.** By (M0), p_ef(s) = (1 + s_e s_f ρ_ef)/4. Then
- E[I_e I_f] = Σ_s p_ef(s)³ = (1 + 3ρ²)/16;
- Cov(I_e, I_f) = 3ρ_ef²/16 and corr(I_e, I_f) = ρ_ef².

**(M3) All orders.** Pr(∧_{e∈A} I_e = 1) = Σ_s p_A(s)³ holds coordinatewise by the argument of (M1). In Fourier form, with ρ_B = E[∏_{e∈B} d_e] (which is 0 for odd |B|):

  Pr(∧_A I_e) = 4^{−|A|} Σ_{B_1, B_2 ⊆ A} ρ_{B_1} ρ_{B_2} ρ_{B_1 Δ B_2}.

**(M4) Energy.** Q(C) := Pr(M ∈ C) = E_add(C)/|C|³ (put d = a − b + c). This is immediate.

**(M5) Extremal law.** Let G be connected with ≥ 1 edge and 3-colourable. Then Q(C) ≤ 3/4, with equality iff G is uniquely 3-colourable (|C| = 6).
- Proof of the bound: M valid requires I_e = 0 for a fixed e, and Pr(I_e = 1) = 1/4.
- Equality forces I_e = I_f almost surely for all e, f. Hence ρ_ef² = 1 by (M2), so d_e = ±d_f is constant over C.
- On a connected graph one sign then fixes the tension, and the colouring is fixed up to the 3 translations. So |C| = 6.
- Conversely, C = {a·c + b : a = ±1, b ∈ F_3} = AGL(1,3)·c. Then M = (a_1 − a_2 + a_3)c + const, which is constant with probability 2/8 = 1/4 and proper otherwise.

**(M6) Products.** C and Q factor over components: Q(G) = ∏ Q(G_i). Hence Q ≤ (3/4)^{#components with edges}.

**(M7) Missing colours.**
- P_1 = 3·[E = ∅].
- P_2 = 3(2^k − 2[E = ∅])·[G bipartite], where k is the number of components including isolated vertices.
- So P_1 and P_2 are computable in polynomial time, and all hardness sits in P_3.
- Three things must be kept apart:
  - a missing colour (the colourings with ≤ 2 colours form the affine F_2 world);
  - a zero edge difference (an event of M, (M1));
  - a zero global probability (C = ∅).

Run (exact, 0 mismatches for M1–M7):
- all labelled simple graphs with n ≤ 6: 33,867 graphs, of which 28,586 are 3-colourable and 7,526 have a nonempty 3-core. This reproduces the owner's counts;
- 17 families: C5–C9, K_{3,3}, K_{2,2,2}, K_{3,3,3}, Petersen, Grötzsch, odd wheel W5, K4, the triangle strip on 8 vertices (uniquely 3-colourable), C4[K2] (blow-up, contains K4) and the owner's two-K4−e graph.

| Family | Q(C) |
|---|---|
| C5 | 27/100 |
| K_{3,3} | 321/1372 |
| Petersen | 123/1600 |
| two-K4−e graph | 27/64 |
| K_{2,2,2}, K_{3,3,3}, triangle strip | 3/4 |
| K4, Grötzsch, W5, C4[K2] | no colouring |

## The two-to-three transition

- **Two colours, over F_2.** The solution set is affine, so it is closed under x + y + z: Q = 1 and E viol = 0.
- **Three colours.** The Mal'tsev closure fails with a fixed per-edge defect of exactly 1/4 (M1), and Q ≤ 3/4 per nontrivial component (M5, M6).
- What disappears is closure under the affine Mal'tsev operation.
- What survives is a conservation law: E viol(M) = |E|/4, independent of G.
- The instance structure enters only through the second and higher moments (M2, M3).
- The extreme of maximal closure (Q = 3/4) is exactly unique 3-colourability.

**Interaction with the Blow-Up Theorem and (p.4).**
- In the (a, b) coordinates, the largest affine family inside C has dimension max cc(G[D]) ≤ α(G).
- In F_3 coordinates, a switch cube {c + Σ_S δ_C} is a {0,1}-cube, not an F_3-subspace. Its third point c + 2δ produces an improper edge at every boundary edge of D.
- Its own energy ratio is (6/8)^k = (3/4)^k.

No further restriction of E_add follows from the Blow-Up Theorem beyond (M5), (M6) and this cube structure.

## Consequences under P = NP (order item 8)

Efficient for explicit instances, in time poly(|G|):
- decision and search (conditional colourings by self-reduction);
- detection of invariant violations that are NP-checkable;
- approximate counting within (1 ± 1/poly) (Stockmeyer in FP^{Σ2}, and Σ2 = P);
- approximate sampling (Jerrum–Valiant–Vazirani: almost-uniform generation, randomised);
- hence Q(C), ρ_ef and (M3)-moments to within a 1 ± 1/poly factor (randomised for the sampled ones).

Exact counting is NOT assumed (#P is not assumed to collapse).

**Failure point for D_U.**
- Every one of these operations costs poly(explicit size), and the explicit diagonal instance has size about n·2^{n²}. So they give 2^{O(n²)}, not 2^{o(n²)}.
- The D_U question is decided by "C ≠ ∅ versus C = ∅" on the output-fixed instance. If the reduction is parsimonious up to colour permutations, the colourable side sits exactly at the extreme Q = 3/4 (M5), and there is no probabilistic gradation between the two cases.
- The laws above hold in both worlds (filter 183.40). They yield no incompatible consequence with P = NP.
- Unsupported inference: transferring any of these explicit-instance operations to the succinct diagonal instance at cost 2^{o(n²)}. This is the existing requirement (o) / (p.10) / (p.13): a residual or representation of size 2^{o(n²)} reachable from the succinct description. It remains OPEN, and no contradiction is obtained.

> Correction note (2026-11-30): see T189 §1 for scope and quantification corrections to this file.
