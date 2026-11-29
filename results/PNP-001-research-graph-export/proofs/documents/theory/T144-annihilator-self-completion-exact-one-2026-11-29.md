# T144 — Recursive algebraic self-completion of Positive Exact-One by annihilator spaces (2026-11-29)

Status:
- **PROVED (elementary): the mechanism is sound, and it refutes the confirmed owner instance n=28/m=21 with 22 couplings, 8 units and 79,664 bit operations.**
- **PROVED: every run of this mechanism is a dynamic PC derivation of degree ≤ 3 over B_y. By T138 §4–§5 it therefore cannot refute sufficiently large instances of the T138 degree family (w.h.p., unconditional).** This limit concerns only this mechanism.
- The extension by nonlinear objects (§5) is OPEN.
- T127.B(b), (40a), (8) remain OPEN. Not independently verified. The ID T144 was checked free.
- Check: checks/T144_affine_self_completion.py → T144_affine_self_completion_results.json (all events, certificates, spans).
- The superseded run T143 (it contained solver comparisons) was stopped by the owner's directive; no results from it are used.

## 1. Mechanism (owner §2–§7)
**Universe** (T138 §1). Parity is resolved, x_v = ℓ_v(y) are affine forms on F₂^d, and the residual relations are x_a x_b = 0.

**Centers and planets.**
- A **center (star)** is an affine form f.
- Its **annihilator space** A_f = {g : fg = 0} is **linear**: fg = fh = 0 ⇒ f(g+h) = 0.
- The planets of f are the elements of A_f.
- The relation fg = 0 is a permanent highway.
- Symmetry: g ∈ A_f ⇔ f ∈ A_g. Every new planet is therefore a new center at the same time, belonging to several structures, with no root.
- **New objects** arise as sums inside A_f, e.g. y2+y4+y5 or y0+y2+y4+y6. These are not original variables.

**Rules**, deterministic (FIFO over centers in creation order). All checks are linear algebra over forms; no assignments are used.
- **S, start:** clause (a,b,c) gives x_a x_b = x_a x_c = x_b x_c = 0.
- **L, linear:** A_f is closed under sums (kept as a basis).
- **C, coupling (owner example, generalized):** 1+c ∈ A_h ⇒ A_c ⊆ A_h. Certificate for g ∈ A_c: hg = h(1+c)g + hcg, exact in char 2. The owner example ab = 0, (1+a)c = 0 ⇒ bc = 0 is the case h = b, c = a, g = c.
- **U, unit:** 1 ∈ A_f or f ∈ A_f ⇒ f = 0 (using f·1 = f and f² = f). A unit u lies in every A_g, and the centers f and f+u merge, since fg = (f+u)g + ug.
- **Refutation:** 1 = 0.

## 2. Self-completions on the instance n=28 (owner §8, §10)
d = 7; 63 start relations (54 distinct, 25 duplicates). Full chain with certificates: in the JSON, events 38–61.

Representative steps:

| step | original objects / memberships | triggering interaction | derivation | new relation / object | enabled next |
|---|---|---|---|---|---|
| 38 | 1+x1 ∈ span A[x26] (linear combination of start relations; basis in the JSON), x7 ∈ A[x1] (clause (1,7,8)) | C on center x1 | x26x7 = x26(1+x1)x7 + x26x1x7 | x26x7 = 0; x7 becomes a planet of x26 and x26 a planet of x7 | couplings at x7 |
| 39 | same, y2+y4+y5 ∈ A[x1] | C on x1 | analogous | new object y2+y4+y5 (a sum in A[x1]) joins A[x26] | new center y2+y4+y5 |
| 45→46 | 1+x4 ∈ A[x1], y1+y2+y4+y6 ∈ A[x4] | C on x4 | x1·g = x1(1+x4)g + x1x4g | x1(y1+y2+y4+y6) = 0, after which 1 ∈ span A[x1] | **unit x1 = 0** (x1·1 = Σ x1·g_i) |
| 48, 49 | 1+x9 ∈ A[1+x2], {y1+y4+y5+y6, x3} ⊆ A[x9] | C on x9 | (1+x2)g = (1+x2)(1+x9)g + (1+x2)x9g | new center 1+x2 with planets x3, y1+y4+y5+y6 | 51 |
| 51→52 | 1+x2 ∈ A[x3], 1+x23 ∈ A[x2] | C on x2 | x3(1+x23) = x3(1+x2)(1+x23) + x3x2(1+x23) | 1 ∈ span A[x3] | **unit x3 = 0** |
| 53→54 | 1+x2 ∈ A[x6], x22 ∈ A[x2] | C on x2 | analogous | **unit x6 = 0** | |
| 55→58 | center 1+x2, planets y4+y6, x4 | C on 1+x2 | analogous | units y4+y6 = 0, y3+y4 = 0 | merge |
| 59–61 | units span U | U-merge | f = f+u | 1+x9 = 0, x2 = 0, then 1 ∈ span(U) | **refutation 1 = 0** |

Units in this order: x1, x3, x6, y4+y6, y3+y4, 1+x9, x2, then 1.

**Actual cost (all included, unsuccessful attempts too):**
- 972 membership tests (each a linear reduction over 8-bit forms) = 79,664 bit operations;
- 54 planets inserted, 25 duplicates rejected;
- 22 couplings, each certificate verified as a multilinear identity over y (552 monomial operations in total);
- 8 units, 7 merges;
- 0.006 s.

Comparison with the static closure of T139 on the same instance: W₃ needed dimension 64 (all polynomials of degree ≤ 3). Here 22 targeted couplings suffice, without materializing degree-3 polynomials.

Owner instance n=12 (d=3): refuted with no coupling at all, by L + U alone. A[x7] contains a combination equal to 1, then units y1+y2, x1, x3 follow, then 1 = 0. This is consistent with T138c (1 ∉ W₂ statically): the unit step multiplies a unit by forms dynamically.

## 3. Soundness: PROVED
Each rule is an identity in B_y (char 2, with f² = f for Boolean forms):
- S comes from the Exact-One encoding.
- L is addition.
- C uses hg = h(1+c)g + hcg.
- U uses f = f·1 = Σ f g_i, f = f², and fg = (f+u)g + ug.

Hence every derived relation holds on every Exact-One solution, and a refutation proves unsatisfiability. Coupling certificates were checked by machine.

## 4. Limit of exactly this mechanism: PROVED
Every relation is a product of two affine forms (degree ≤ 2 in y).
- Coupling multiplies a known relation h(1+c) = 0 (a linear combination of degree-2 relations) by an affine form g, giving degree ≤ 3.
- Units are linear combinations, giving degree ≤ 2.
- A merge multiplies a unit by a form, giving degree ≤ 2.

So every run is a dynamic PC derivation over B_y of degree ≤ 3. By T138 §4–§5 (Alekhnovich–Razborov Cor. 4.7 with the degree-2 substitution), the Exact-One encodings Φ_F of the A–R family need degree Ω(N), w.h.p. Therefore, for all sufficiently large instances of the family, the mechanism ends without refutation. The constant is not determined.
- A fixpoint is **not** a proof of satisfiability.
- This is no statement about general algorithms.
- Novelty: the steps are width-2 instances of resolution over linear forms (Res(⊕) / Res(lin)); the classification was recalled, no literature review.

## 5. Next development step (owner §7): OPEN
Leaving the degree-3 bound requires centers that are **nonlinear objects**: conjunctions of affine forms z = f₁⋯f_k, whose annihilators are again linear spaces, with coupling 1+c ∈ A_h ⇒ A_c ⊆ A_h unchanged. Then:
- each run is a PC derivation of degree ≤ 2k+1, so T138 forces k = Ω(N) on the family;
- **unlike T143**, products of affine forms are **not** monomials. The back-substitution does not preserve the number of monomials, so the PC size bound does not transfer.

Existence of short derivations, how to find them, and how to verify them stay separate questions here; none of them is decided. Verifying a single step stays local and cheap. The algorithmic question (do the needed conjunction objects arise from the memberships in polynomially many steps?) is the open research point of this route.
