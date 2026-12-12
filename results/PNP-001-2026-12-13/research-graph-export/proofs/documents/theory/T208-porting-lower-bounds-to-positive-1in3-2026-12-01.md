# T208 — Why lower bounds from other systems do not port to P ≠ NP, and what does port (2026-12-01)

**Source.** Owner: "positive 1-in-3-SAT is the only attack; why can't we port bounds from the other systems?"

**Worked by** Claude (Opus 5.5).

## 1. What ports (PROVED / CITED)

- Positive 1-in-3-SAT is NP-complete (Schaefer). Local reductions (constant-size gadgets) carry instance families into it: random k-CNF, Tseitin mod p, PHP.
- Proof-complexity lower bounds transfer along a reduction whenever the target system can simulate the gadget locally, with bounded degree or width. CITED, standard.
  - PC degree lower bounds: Buss–Grigoriev–Impagliazzo–Pitassi for Tseitin mod p over characteristic ≠ p; Ben-Sasson–Impagliazzo for random CNF in every characteristic.
  - Resolution width and size.
  - Cutting Planes: random log n-CNF.
- These give exponential lower bounds for the **ported system** on concrete families of positive 1-in-3 instances.

## 2. Why that is not P ≠ NP (PROVED, Cook–Reckhow)

- A lower bound for system S says: S has no short refutations, i.e. algorithms that are S-proof search are slow. It says nothing about algorithms outside S.
- P ≠ NP via proofs needs a superpolynomial lower bound for **every** propositional proof system (that gives NP ≠ coNP, hence P ≠ NP). Under P = NP a polynomially bounded system exists.
- Known lower bounds stop at Res, PC, CP, restricted Res(⊕), and depth-restricted Res(lin). Frege, AC⁰[p]-Frege and Extended Frege are open (Lu–Santhanam–Tzameret 2025).
- So every ported bound limits one method, not all algorithms. That is the reason the earlier diagnoses never met: each bounded a different system.

## 3. The concrete piece we can actually prove: limits of OUR law set

- Our implemented laws (T147–T151, T199–T201) are bounded:
  - PC degree ≤ 3 (T150) plus degree-2 cross-characteristic transfers (T151);
  - F2 and F3 Gaussian elimination;
  - bounded-width projection (T191/T204).
- **Open classification:** which known system simulates this combination?
  - Single-characteristic PC does not: F2 Gaussian elimination refutes Tseitin mod 2, which is hard for PC over F3 and over ℚ.
  - The joint system sits between Res(lin_F2) + Res(lin_F3) and AC⁰[6]-Frege. No lower bound is known for a system that contains it. Pang 2026 [PREPRINT] gives Res(lin_Fp) per prime only.
- **Proposed theorem (target, not proved).** On positive 1-in-3 encodings of random k-CNF (hard for PC in every characteristic, for Res, for CP, and per Pang for Res(lin_Fp)), the bounded-degree, bounded-width version of our law set needs exponential size.
  - Route: show that each bounded rule is simulated by one of the systems with a random-CNF lower bound, and that coupling through support-≤2 facts does not break the hardness. The coupling is the one genuinely new part.
  - This is a fail-fast theorem about our method, not P ≠ NP.

## 4. Status

- §1 and §2: CITED/PROVED.
- §3: the classification and the proposed theorem are OPEN.
- The clocks: only T_2 defines the target; T_1 and T_3 are dropped from further work (owner).

## 5. Williams transfer (external agent result, checked 2026-12-01)

- **Claim.** P = NP ⇒ Circuit-SAT ∈ P ⇒ NEXP ⊄ P/poly (Williams, "Improving exhaustive search implies superpolynomial lower bounds"). With NEXP = EXP under P = NP, this gives EXP ⊄ P/poly.
- **Status: CONFIRMED.**
- **Caveat: nothing new.** The same conclusion already follows by a relativizing route: under P = NP, Σ_2EXP = EXP by padding, and Kannan gives Σ_2EXP ⊄ P/poly. The proof uses a non-relativizing tool, but the conclusion is relativizingly available. It yields a lower bound, not an upper bound, so it gives no contradiction.

## 6. Owner correction (2026-12-01), accepted

§2 is reworded. A superpolynomial lower bound for every Cook–Reckhow system gives NP ≠ coNP, which is **stronger** than P ≠ NP. P ≠ NP does not require it; it is one, stronger, route. What §2 keeps: a lower bound for one system bounds that system's proof search, not all algorithms.
