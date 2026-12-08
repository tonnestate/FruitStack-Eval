# T176 - Exact algebraic temporal aggregation (owner derivation; Claude verification) (2026-11-30)

Author of the derivation: owner (2026-11-30, "Global Algebraic Temporal Aggregation"). Verification and Remarks 176.1–176.4: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Numbering note: the owner proposed "T175". T175 is already taken by the telescoping identity note (same day), so this note is T176.
Base: T162 Thm 162.1 (ranked soundness), T171 (address-fixed statements), T175 (telescoping identity, Lemma 175.2, final form of OBL-Ω).

## 0. Owner content (recorded)
- Local error term: E_g = F_g − F_{g−1} − (c_g−h_g)L_g.
- Cancellation-free aggregation: 𝒜 = ∏_g (1 − E_g²).
- Space-time form: 𝒜 = ∏_t ∏_g (1−E_{g,t}²)(1−K_{g,t}²), with interval law 𝒜_{s,t} = 𝒜_{s,m}·𝒜_{m,t}.
- Quantifier aggregation:
  - B_j = 1 − ∏_v (1 − R(x,u,j,v));
  - 𝒜(x,u) = ∏_j B_j;
  - D_U(x) = 1 ⇔ ∃u 𝒜(x,u) = 1.
- Constraints: deterministic verification, no randomness, no cryptographic assumptions.

## 1. Verification (PROVED; checked)
- Over F_3, 1 − E² is the indicator of E = 0, since (±1)² = 1.
- Hence ∏(1−E_g²) = 1 ⇔ ∀g E_g = 0, pointwise and therefore as functions.
- Because R ∈ {0,1}, B_j is the OR over v and ∏_j B_j is the AND over j. So 𝒜(x,u) = 1 ⇔ ∀j∃v R.
- The interval law is commutativity and associativity of the product.
- Script `T176/aggregation.py` checks all of this exhaustively for r ≤ 5 and small (J,V). Output: "indicator: True aggregation checks 507 bad 0".
- The equivalence D_U(x) = 1 ⇔ ∃u 𝒜 = 1 has the following status:
  - ⇐ is PROVED by ranked soundness (T162 Thm 162.1; T175 §7).
  - ⇒ with |u| ≤ 2^{Cn} is OBL-Ω.

## 2. Remarks (PROVED)
- **176.1 (restatement, not a reduction).**
  - 𝒜(x,u) is the standard arithmetisation of ∀j∃v R, as in Toda or LFKN.
  - "∃u 𝒜(x,u) = 1" is *the same statement* as the Σ3 form of OBL-Ω; neither is stronger or weaker.
  - Evaluating 𝒜 directly costs 2^{|j|}·2^{|v|}·T_R ≥ 2^{2^{Cn}}, doubly exponential. 𝒜 is therefore a definition, not a verification procedure.
  - Within the τ1 budget, R (one j, one v) remains the verifier. The owner's §8 already states that a single field value does not mean efficient computation; this remark makes the cost exact.
- **176.2 (canonical E_g is identically zero).**
  - With the canonical F_g and L_g of T175, E_g ≡ 0 holds by construction.
  - E_g has content only when F_g and L_g are supplied by the prover. Then T175 Lemma 175.2 applies: at points c ≠ c*, a prover can choose values with E_g = 0 and o = 1 on rejected inputs.
  - Cancellation-freeness removes the F_3 cancellation of §2. It does not remove this unsoundness, which is not caused by cancellation.
- **176.3 (scope of the space-time product).**
  - ∏ over all (g,t) of (1−E²)(1−K²) is a full-trace check: r = 2^{O(n³)} factors.
  - The owner's §8 restricts it to statements in S_u. Then 𝒜 = ∏_{j∈S_u} B_j, and the open part is exactly the description of S_u (T175 §7).
- **176.4 (interval law).**
  - 𝒜_{s,t} = 𝒜_{s,m}𝒜_{m,t} composes validity, but intermediate values carry 1 bit. A certificate for 𝒜_{s,m} = 1 at the boundary m still needs the state at m (T175 Prop 175.3).
  - So the multiplicative law, like the additive one, gives the checkpoint structure.

## 3. Status
- Owner §1–§6 identities: PROVED (507/507 exhaustive).
- Remarks 176.1–176.4: PROVED.
- The algebraic quantifier characterisation is exact and equivalent to the Σ3 form of OBL-Ω. It does not shorten it.
- OBL-Ω (T175 §7 final form): OPEN. P != NP is NOT claimed.

COMBINATIONS: owner-aggregation+F3 indicator -> RESULT (exact cancellation-free AND); B_j/𝒜 + LFKN arithmetisation -> RESULT (equivalent restatement of Σ3, doubly exponential direct cost); canonical E_g + T175-Lemma175.2 -> RESULT (cancellation-freeness does not give soundness off c*); interval law + T175-Prop175.3 -> RESULT (checkpoint structure); S_u description -> OPEN (OBL-Ω)
