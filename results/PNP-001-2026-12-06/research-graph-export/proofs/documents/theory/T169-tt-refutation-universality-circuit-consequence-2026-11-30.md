# T169 - Owner's order-independent TT lower bound, its universality transfer (OBL-167/168 refuted for the diagonaliser), and the circuit consequence of OBL-166 (Opus 5.5, 2026-11-30)

Origin:
- §1–§6 of the owner's message of 2026-11-30 are the **owner's derivation**:
  - rank +1 per write;
  - the equality kernel under different orders;
  - F_G for the hypercube Q_h, with N = 2^h = Θ(n²);
  - the induced-matching / Kronecker lower bound for every variable order;
  - the transfer to the final tape state.
- Verification and §2–§4: Claude (Opus 5.5). NOT independently reviewed.
- Sanity check `T169/hypercube_tt.py` (h = 4: maximal cut rank 26–30 under 4 random orders; illustration only).
- No claim that P != NP is proved.

## 0. Owner corrections (accepted)
- Clocks: τ1 = 2^n is the budget of the compact representation and its verification; the computation may run to τ3 = 2^{n³}. T165–T168 use exactly this (R = 2^{O(n)} = τ1^{O(1)}, runs ≤ τ3). Any formulation that suggested otherwise is to be read this way.
- The rank of a single write event (rank 1, an increase of ≤ 1) must be distinguished from the rank of the joint tensor of all events.

## 1. Verification (owner)
- r(δ_p) = 1 under every order, and r(A_{t+1}) ≤ r(A_t) + 1. Correct.
- Equality kernel: rank 2^k grouped, 2 interleaved, 1 pairwise. Correct; consistent with T167 Lemma 167.1 (ii).
- **F_G lower bound.** Correct:
  - every balanced cut of Q_h has ≥ N/2 crossing edges (edge isoperimetry);
  - greedy selection gives an induced matching of k = Ω(N/h²) crossing edges;
  - the zero-restriction gives ∏(1 + a_i b_i), whose matrix is B^{⊗k} = [[1,1],[1,0]]^{⊗k}, of rank 2^k;
  - a restriction is a submatrix, so the rank does not increase.
  - Hence r_TT(F_G) ≥ 2^{Ω(N/log² N)} for **every** order. (Standard technique: induced matchings / disjointness rank; cf. the owner's Razgon reference, not checked here.)
- **Transfer.** Summing out variables does not increase TT rank. So r(A(T,·)) ≤ r(A_0) + c·r_E gives r_E ≥ 2^{Ω(n²/log² n)}, for every interleaving of t and p bits. Correct.

## 2. Universality transfer: OBL-167/168 REFUTED for the diagonaliser (PROVED)
- Take D_sp (T163), or D_sw (T166), with any simulation layout L: (simulated cell j) ↦ (D-cell) computable in time poly(n).
- Let M_i write the table of F_G ∘ L′ in its own tape and then reject. L′ is chosen so that the stored D-tape function, restricted to the simulation track, is F_G in the address bits:
  - for block layouts with b_i a power of two, fix the track bits;
  - for a region offset, translation changes TT rank by a factor ≤ 2.
- Parameters: N = n²/2. Time 2^{N}·poly ≤ the 2^{n²}·n budget.
- For all large k, w = ⟨i, 1^k⟩ is **accepted** by D_sp, and its run has joint event tensor rank ≥ 2^{Ω(n²/log² n)} > 2^{cn}.
- Hence OBL-167 and OBL-168 are **REFUTED** for every universal diagonaliser with a uniform polynomial-time layout. Universality defeats every fixed efficient re-addressing, because M_i can pre-compose with it.
- Not refuted: low-rank existence for some non-universal hierarchy-hard D. Every hardness proof available to us is diagonal, i.e. universal (T163 Lemma 163.1), so this case has no known source of hardness.

## 3. The same argument for circuits: what OBL-166 really asserts (PROVED)
- Replace F_G by an arbitrary f ∈ DTIME(2^{O(N)}) on N bits. M_i writes the table of f with N = n²/(2c) and rejects.
- In sweep normal form (T166), the final content of cell p is δ_w(σ(ℓ(T, p))), with ℓ uniform. A circuit of size S for σ_x therefore yields a circuit of size S + poly(n) for the table of f.
- **Theorem 169.1.** OBL-166 for D_sw (CC(σ_x) ≤ 2^{O(n)} on all accepted x) implies **E ⊆ i.o.-SIZE(2^{O(√N)})**.
  - The analogue for OBL-155 (single-valued witnessed access) gives E ⊆ i.o.-SV-nondeterministic SIZE(2^{O(√N)}).
- **Meaning:**
  - The universal diagonal route requires E to have sub-exponential (2^{O(√N)}) circuits infinitely often. That contradicts the standard hardness hypothesis "E requires 2^{εN} circuits" (Impagliazzo–Wigderson; the nondeterministic version is used for AM derandomisation).
  - Not refuted: those hypotheses are unproved, and Theorem 169.1's conclusion also implies P ≠ NP (as T163 Cor 163.3 iii).
  - But the route now needs a statement that the standard derandomisation programme expects to be false. It is the same circuit-smallness for E that refutes TT for F_G ∈ P, merely not yet provable for circuits.
- Exact boundary:
  - TT (efficient zero test, NE form): refuted unconditionally (§2).
  - General circuits (Σ2 form): reduced to E ⊆ i.o.-SIZE(2^{O(√N)}) — OPEN, believed false.
  - Intermediate classes with randomized zero test (MA form) are subject to the same universality transfer. Any class C with a P-computable function of high C-complexity on its truth table is refuted the same way.

## 4. Consequence for "recursive mixed factor compression" (owner §6)
- F_G has an O(N log N)-gate factor form, so general algebraic circuits survive F_G. This is correct and agrees with §3.
- But by Theorem 169.1, any compact factor representation of the universal diagonaliser's history must compress the tables of **all** f ∈ E to 2^{O(√N)}.
- Factor compression must therefore beat the circuit complexity of E itself. This is exactly the content of OBL-155/166 with universal D, now stated without certificate language.

## 5. Status
- Owner §1–§5: VERIFIED. §0 corrections: accepted.
- §2 (refutation of OBL-167/168 for universal D) and Theorem 169.1: PROVED.
- The general-circuit route: OPEN, but it requires E ⊆ i.o.-SIZE(2^{O(√N)}) (believed false).
- P != NP is NOT claimed.

COMBINATIONS: owner-F_G-bound+T168-contraction -> RESULT (r_E ≥ 2^{Ω(n²/log²n)}); owner-F_G+T163-Lemma163.1 universality -> REFUTED (OBL-167/168 for universal diagonalisers, every efficient layout); universality+T166-sweep readout -> RESULT (Thm 169.1: OBL-166 ⇒ E ⊆ i.o.-SIZE(2^{O(√N)})); Thm169.1+Impagliazzo–Wigderson hypothesis -> CONFLICT (route needs a believed-false statement; not a refutation)

## Corrections 2026-11-30 (owner review; T171)
- §2 "every efficient layout": OVERSTATED for TT. Order-free TT refutation holds for power-of-two block layouts (which D_sp may use); for affine layouts with other b only in natural MSB order. Circuit statements (Thm 169.1) are layout-free. See T171 §2.
- Thm 169.1 strengthened to almost-everywhere: E ⊆ SIZE(2^{O(√N)}) for all large N (owner; T171 Thm 171.1).
- T169 concerns full traces only. Acceptance certificates are not affected (T171 §3).
