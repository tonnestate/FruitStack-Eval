# T170 - P159-TT ⇔ OBL-168 (owner), the refutation for universal diagonalisers over every field, and the structure theorem for product-compatible observation quotients (T76) (Opus 5.5, 2026-11-30)

Origin:
- The owner's message of 2026-11-30 derives:
  - E_{q,a} = B_{(q,a)} and B_b = A_b + Σ_q E_{q,b}, hence OBL-168 ⇔ P159-TT;
  - the universal-simulation attack with [u=v];
  - the compatibility condition μ(K,V) + μ(V,K) ⊆ K for T76 quotients.
- Verification and §2–§4: Claude (Opus 5.5). NOT independently reviewed.
- No claim that P != NP is proved.

## 0. Corrections (accepted)
- T168 §3 (rank between log K_b and K_b; Hashlife does not linearise) restates T159 §3 (r_b ≤ K_b ≤ q^{r_b}) and T159 Prop 159.6. It is not new. T168's genuine additions are:
  - the deterministic zero-test verifier (NE form);
  - the removal of the 2^d position expansion.
- TT was studied since T2; ATRC/RSC and observation quotients in T76. T167/T168 should have cited them.

## 1. Verification (owner)
- E_{q,a} = B_{(q,a)} and B_b = A_b + Σ_q E_{q,b}: correct.
- With A_b = A_{0,b} + S_t V_b this gives r_E ≤ r_B ≤ O(n + r_E) (same interleaved order, fixed alphabet). **OBL-168 ⇔ P159-TT.** Correct.
- **Owner §5 ([u=v] table): valid only for the natural address order.**
  - Under the interleaved order of the u and v bits, [u=v] has rank 2 (owner §2 of the previous message). Since TT orders may be chosen freely, the identity-matrix argument does not exclude P159-TT.
  - The order-independent version is T169 §2: the hypercube function F_G, pre-composed with the simulation layout.
  - The owner's address maps p′ = b·p + c_j are finite carry transductions (TT rank × O(b)). They are covered there.
- **Over every field.** [[1,1],[1,0]] has rank 2 over every field, so T169 §2 refutes **P159-TT (any fixed field F) for every universal diagonaliser with an efficient layout**, not only the F_2 version.
- **Compatibility condition:** μ(K,V) + μ(V,K) ⊆ K implies π∘μ is well defined. Correct. It says K is an ideal.

## 2. Theorem 170.1 (structure of product-compatible quotients; PROVED)
- Statement: let X be finite, V ⊆ F_2^X a subalgebra under the pointwise product (AND) containing 1, and π: V → Q linear with kernel K. Then the following are equivalent:
  - (a) AND is compatible with π (the owner's condition: K is an ideal of V);
  - (b) there is a partition X = X_1 ⊔ … ⊔ X_k (the atoms of V) and a set Y ⊆ {1, …, k} with Q ≅ F_2^{Y} and π(f) = (value of f on X_i)_{i ∈ Y}.
  - In particular **dim Q = |Y|** is a **number of classes**, not a linear rank.
- Proof:
  - V is a finite Boolean ring (f² = f), hence V ≅ F_2^k (finite Stone representation). Its minimal idempotents e_i are indicators of blocks X_i partitioning X.
  - The ideals of F_2^k are exactly span{e_i : i ∉ Y}.
  - (b) ⇒ (a) is immediate.
- **Consequence:**
  - Exact AND-compatible observation quotients can only **identify** points (partition) and **forget** points (restriction). Every linear saving beyond counting, as in TT rank or T76's rank quotient dim Q = rank(V^T U), is incompatible with AND.
  - Products then multiply the rank (T168 table), and nothing closes (T159 Prop 159.6).
  - Identification is the counting regime (T158 Thm 158.3, T165 Cor 165.2). Restriction is partiality (T161 LFC).

## 3. Corollaries for the T76 route on computations (PROVED)
- **Cor 170.2 (time-shift compatibility).**
  - Statement: let X = [0, T) be time addresses, and let π also be compatible with the pull-back f ↦ f(· + 1) (where defined). Then the partition is shift-compatible. If Accept-type observations such as [t ≥ h] must be preserved, then k ≥ h + 1.
  - This generalises the owner's halting-signal argument (T168 §1) from shift-invariant linear spaces to all exact AND- and shift-compatible quotients.
  - Binary-address operators (S_t, increment automata) avoid this only by being linear and **not** AND-compatible. That is exactly where ranks multiply.
- **Cor 170.3 (the minimal quotient is trivial; all cost lies in π).**
  - On global configurations, the partition {eventually accepts, eventually rejects} is compatible with the step map and preserves Accept: dim Q = 2. So small compatible quotients always **exist**.
  - Applying π to the start configuration is deciding x. By T164 Thm 164.4 it cannot be done in time 2^{εn²} for hierarchy-hard D.
  - Certifying π along the run (single-valued, checkable) is OBL-155.
- **Position of the T76 route (PROVED):** exact observation quotients reduce to one of three already located cases:
  - (i) self-constructing identification: count laws, impossible below 2^{εn²} for hard D (T158/T165);
  - (ii) restriction: LFC (T161), sandwich NE[n³/2] ⊆ LFC ⊆ Σ2E;
  - (iii) certified quotient map: OBL-155, which for universal D implies E ⊆ i.o.-SIZE(2^{O(√N)}) (T169 Thm 169.1).
  - Non-exact (approximate or non-ideal) quotients do not preserve the AND structure. Their soundness would need a separate argument, and none is known.

## 4. Status
- Owner §4 (OBL-168 ⇔ P159-TT) and the compatibility condition: VERIFIED.
- Owner §5: correct only for the natural order; the order-free version is T169 §2.
- P159-TT and OBL-168: REFUTED for universal diagonalisers with efficient layouts, over every field.
- Thm 170.1, Cor 170.2, Cor 170.3: PROVED (finite Boolean rings; standard algebra, new application here).
- Remaining OPEN content is unchanged: OBL-155 in circuit/certified form, which for universal D needs E ⊆ i.o.-SIZE(2^{O(√N)}).
- P != NP is NOT claimed.

COMBINATIONS: owner-E=B+T167-memory -> RESULT (OBL-168 ⇔ P159-TT); T169-F_G+universality -> REFUTED (P159-TT over every field, universal D); owner-compatibility+finite Stone representation -> RESULT (Thm 170.1: compatible quotients = partition+restriction); Thm170.1+shift -> RESULT (Cor 170.2); Thm170.1+Thm164.4 -> RESULT (Cor 170.3: T76 route = counting | LFC | OBL-155)
