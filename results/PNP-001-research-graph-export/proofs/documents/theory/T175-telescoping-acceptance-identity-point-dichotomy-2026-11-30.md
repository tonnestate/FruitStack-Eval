# T175 - The telescoping acceptance identity: verification, identification, and where its checks must sit (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5). The identity, the recursion and the composition law are the owner's (2026-11-30, "Mathematische Vervollständigung"). Verification, Lemmas 175.1–175.3 and Proposition 175.4 are by Claude. NOT independently reviewed. P != NP is NOT claimed.
Base: T172 (adjoint refutation, Prop 172.1), T173 §2 (sum identities lead to Mod3/interactive verifiers), T174 (Lemma 174.1 partial contraction, Prop 174.2 three faces), T155 B3 / T163 Cor 163.3(iv) (checkpoint cost), T163 corrections.

## 0. Verification of the owner's derivation (PROVED; checked)
- Notation:
  - F_r = o.
  - F_{g-1} = F_g|_{c_g=h_g}.
  - α = F_g(0), β = F_g(2) − F_g(1), γ = −(F_g(0)+F_g(1)+F_g(2)).
  - L_g = β + γ(c_g+h_g).
- Verified claims, all correct over F_3 with c^3 = c:
  - the identity F_g − F_{g-1} = (c_g−h_g)L_g;
  - the telescoping identity o(c) − D_U(x) = Σ_g (c_g−h_g)L_g;
  - soundness at the honest point c*.
- Check script `T175/telescoping.py`:
  - covers 100 random 5-gate AND circuits, with all of F_3^5 checked as functions;
  - checks the coefficient reconstruction, the local factorisation and the full telescoping identity;
  - checks that F_0 is the constant D(x);
  - checks the counterfactual reading of F_g (Lemma 175.1 b).
  - Output: "telescoping checks 244200 bad 0".
- The three-clock closing argument (§10 of the owner's text) under OBL-Ω is unchanged from T155/T163 and correct.

## 1. Identification with T172/T174 (PROVED)
- **F_g is the partial contraction of Lemma 174.1.** Gates g+1..r are δ-eliminated. F_g(x,c_{≤g}) is the output of the circuit when gates ≤ g are *planted* to c and every later gate is recomputed.
- **L_g is the finite-difference adjoint of T172.**
  - Off the trajectory: L_g = (F_g(c_g) − F_g(h_g))/(c_g−h_g).
  - On the diagonal c_g = h_g: the formal derivative ∂F_g/∂c_g.
  - Hence the owner's identity is the adjoint-refutation face of Prop 174.2 with *canonical, explicit* multipliers.
- New relative to T172: the closed formula for λ_g = −L_g, and the composition law written as a cocycle C_{s,t} = F_t − F_s.

## 2. Lemma 175.1 (point dichotomy; PROVED)
- **(a) On the trajectory, the checks are vacuous.**
  - Every F_g(c*_{≤g}) equals D(x), so every local check F_g = F_{g-1} + (c_g−h_g)L_g reads D(x) = D(x) at c*.
  - The only informative check is the boundary F_r = o, i.e. o(c*) = 1. Binding it requires the values c* on a support S: the LFC face (T174).
- **(b) Off the trajectory, F_g(c) is a counterfactual run.**
  - F_g(c) is the acceptance bit of U restarted at time g from the planted configuration encoded by c_{≤g}, with the remaining budget.
  - For the universal diagonaliser, planted configurations include starting configurations of arbitrary machines. So evaluating F_g or L_g at arbitrary points is the universal acceptance problem itself, of cost up to τ3, unless it is certified again (a recursion).
- Proof: (a) is immediate from F_{g-1} = F_g|_{c_g=h_g} and c*_g = h_g(c*). (b) is the definition of δ-elimination (Lemma 174.1); the planted-start claim follows from universality (T163 Lemma 163.1).

## 3. Lemma 175.2 (pointwise checks off c* are unsound; PROVED)
- Setting: R checks the identity 1 − o(c) = Σ_g (h_g(c)−c_g)λ_g(c) only at points of a set P with c* ∉ P, and the multipliers at those points are supplied locally (via u or v) without a global constraint.
- Then a prover can pass on rejected inputs.
- Proof:
  - For c ≠ c*, let g be the first gate with c_g ≠ h_g(c), which exists by determinism.
  - Set λ_g(c) = (1 − o(c))/(h_g(c) − c_g) and λ_{g'}(c) = 0 for g' ≠ g.
  - This satisfies the identity at c regardless of D(x).
- **Consequence.** A sound verifier must either
  - (i) check at c* itself, which needs the support S (LFC, T174); or
  - (ii) impose a *global* constraint on λ that is checkable in τ1, for example "λ_g are the coefficients of a committed low-degree object", and then test the identity off c*.
- Route (ii) with random points over an extension F_{3^k} is identity testing for the arithmetised suffix. That is the T173 §2 route: sum-check/GKR type, which needs randomness and interaction or commitments. Deterministic Σ_k gives no binding for an adaptive ∃v.

## 4. Proposition 175.3 (the composition law is the checkpoint structure; PROVED)
- C_{s,t} = C_{s,m} + C_{m,t} holds by definition (C_{s,t} = F_t − F_s). On the trajectory every C_{s,t}(c*) = 0 (Lemma 175.1 a).
- So the interval pieces carry no information at c*. A certificate that uses the split must instead carry the planted state at the split point m, i.e. the frontier configuration c*_{front(m)}.
- Two regimes:
  - With ∀ choosing a half recursively: alternation depth log r = O(n³). This is Savitch-type certification and lies outside fixed Σ_k.
  - At fixed depth j: this is T155 B3, with cost τ^{1/j}·s.
- So the composition law yields no compression beyond the checkpoint construction. Per the T163 correction, this is a statement about this construction, not a lower bound.

## 5. Proposition 175.4 (exact location of Ω(n); PROVED)
- **(a) Description is not the obstacle.** The canonical certificate {F_g, L_g} has a *uniform* description of size poly(n): the suffix of the uniform circuit of U. So the |u| term of the owner's Ω(n) is satisfied trivially, and all of Ω(n) lies in T_R, the cost of the values R must check.
- **(b) The certificate space.**
  - Z(x) = {λ : 1 − o = Σ_g (h_g−c_g)λ_g in F_3[c]/(c^3−c)}.
  - When D(x) = 1, Z(x) is nonempty. It is the affine space −L + Syz, where Syz is the module of syzygies of (c_g−h_g) modulo the field equations.
  - The variety of (c_g−h_g, c_g^3−c_g) is the single point c*. With field equations the ideal is radical, so every function vanishing at c* lies in it.
- **(c) Sharpened OBL-Ω (equivalent to the owner's §11 within this format).** There exist λ ∈ Z(x) and a global constraint Φ on λ such that:
  - Φ is checkable in time 2^{O(n)} from u;
  - Φ forces the identity at c* without listing c* (Lemma 175.2 (ii));
  - the values of λ queried by R cost 2^{O(n)} each.
- Status: OPEN. No candidate Φ satisfying the first two items is known. Natural candidates (low degree, interval cocycles) reduce to T173 §2 or to Prop 175.3.

## 6. Status
- Owner identities §3–§8: PROVED and checked (244200/244200).
- Lemma 175.1, Lemma 175.2, Prop 175.3, Prop 175.4 (a)(b): PROVED.
- OBL-Ω in the form of Prop 175.4 (c): OPEN. It remains the only central obligation.
- Correction of the owner's §7 wording: "ohne vorauszusetzen, dass der Akzeptanzbeweis die gesamte Berechnungsspur enthält".
  - Correct for the *identity*.
  - Not correct for its *verification*: by Lemma 175.2 a sound check needs c* on a support S, or a global constraint Φ.
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-telescoping+T174-Lemma174.1 -> RESULT (F_g = partial contraction, L_g = finite-difference adjoint); owner-identity+determinism -> RESULT (Lemma 175.2 off-trajectory checks unsound); owner-§8+T155-B3 -> RESULT (composition = checkpoint/Savitch); Nullstellensatz-with-field-equations+owner-identity -> RESULT (certificate space Z(x) affine); Z(x)+global constraint Φ -> OPEN (sharpened OBL-Ω); random-point Φ -> T173-§2 (interactive, not Σ_k)

## 7. Addendum: owner's subgraph elimination and ranked statement set (owner message 2026-11-30, after febd92b)
- §2, verified (PROVED): H_T(b) = o_T(c*_T(b), b), and "b_i eliminable ⇔ Δ_i H_T ≡ 0". This is the algebraic form of T162 Thm 162.4. No new certificate class.
- §3, verified (PROVED): q_A = (∏_{i∈A} Δ_i) H_T |_{b_J=0}, by Möbius inversion on the Boolean cube.
- **Remark 175.5 (PROVED): joint elimination has no joint criterion.**
  - The following are equivalent:
    - all q_A ≡ 0 for A ≠ ∅;
    - H_T is independent of b_J;
    - Δ_i H_T ≡ 0 for every i ∈ J individually.
  - Proof: Δ_i H ≡ 0 for every i makes every higher difference vanish. Conversely, independence makes all Δ_i vanish.
  - Consequence: the gain of eliminating many dependencies at once lies only in the *description* of the set of eliminable variables, not in a stronger algebraic criterion.
- §4, verified (PROVED): the ranked set u = (S_u, ρ_u) with ∃v local EO derivations from lower-ranked members, plus j_acc ∈ S_u, is sound by induction on ρ (T162 Thm 162.1 and T171 address-fixed statements).
  - In the terms of Lemma 175.2 this is branch (i): address-fixed statements are statements about the honest point c* on the support S_u.
  - Branch (ii) (a global Φ without c*) leads to T173 §2. So the owner's form is the right one within Σ_k.
- OBL-Ω, final form (OPEN): for D_U(⟨i,y⟩) = 1, a ranked statement set (S_u, ρ_u) exists such that membership and rank are decidable from u in time 2^{O(n)}, and each local EO derivation has a witness v of size 2^{O(n)}.

## Correction 2026-11-30 (T183 §0)
- Prop 175.4(b): the sign is CORRECTED. From o − D = Σ(c_g−h_g)L_g, for accepted x we get 1 − o = Σ(h_g−c_g)L_g. So Z(x) = **+L** + Syz, not −L + Syz. In §1, "λ_g = −L_g" refers to the T172 sign convention and is unaffected.
