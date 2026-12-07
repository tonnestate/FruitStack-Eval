# T186 — Acceptance-preserving basis transformation and temporal operator closure (2026-11-30)

Owner research order "Acceptance-Preserving Basis Transformation and Temporal Operator Closure". Worked by Claude (Opus 5.5), fail-fast. Recorded separately for independent review; manuscript v0.92 is unchanged; 40A is not reopened.

Evidence: `checks/T186/koopman.py`, output in `koopman.out` (sympy 1.14, exact arithmetic; run with /opt/fruitstack/venv-host/bin/python).

## 1. Exact identities (PROVED, checked)

- **LUV basis.** The map T = [[1,1,1],[1,−1,0],[1,1,−2]] (rows L, U, V) has det T = 6.
  - It is invertible over Q only. Over F_2 and over F_3 its rank is 2, so both small characteristics degenerate.
  - Over Q: T A T^{-1} = diag(2, −1, −1) for A = J_3 − I_3. Exact-One fixes L = 1, and U, V carry the 2 free coordinates per vertex. This is the dim K_G = 2|V| split.
  - The Exact-One points are (L,U,V) = (1,1,1), (1,−1,1), (1,0,−2).
  - Booleanity becomes three quadrics in (U,V), for example V²/9 + V/9 − 2/9 = 0.
  - So the edge operator decouples, and the coupling is transferred to the vertex tensors, not removed. This is Valiant's Holant theorem situation: a basis change preserves the Holant value and moves complexity between edge and vertex signatures.
- **F_3 nilpotence.** Over F_3, J² = 3J = 0 and A^t = (−1)^t (I − tJ) (checked t ≤ 12). Over Q, A^t = (−1)^t I + ((2^t − (−1)^t)/3) J. The Boolean power A^{⊙t} = J for t ≥ 2.
  - **Modular cancellation is not satisfiability.** (A³)_{01} = 3 walks exist, but A³ ≡ −I (mod 3) reports 0.
  - F_3-arithmetic computes walk counts mod 3 (Mod_3P-type information). Under P = NP this is not assumed to be efficient (no FP = #P). REJECTED as a decision mechanism.
- **S_3 versus Z_6.** The map f ↦ af + s with a ∈ {±1} and s ∈ F_3 forms AGL(1,3) ≅ S_3.
  - (a,s)∘(b,t) = (ab, at + s) is verified for all 36 pairs and all f. The group is non-abelian, whereas Z_6 is abelian.
  - The shade read as orientation is the a-component of the relative S_3 element between adjacent blocks. These labels form a 1-cochain.
  - Global consistency means a trivial holonomy around every cycle. That is automatic on trees; on cycles it is a constraint equivalent to the colouring itself.
  - At 2 terminals the relation set {0, I, J−I, J} is S_3-invariant, so orientation is invisible there (T185 (q)).
  - The 3 bits per merge of T138 (p.13) are exactly this cochain. No saving.

## 2. Ternary counter (owner §7, PROVED, checked)

- F(z) = z + 1 mod 3^b and h = [z = 0] give d_h = 3^b over Q, F_2 and F_3 (checked b ≤ 4).
- Over F_3 the operator is unipotent: x^{3^b} − 1 = (x − 1)^{3^b}. The nilpotent part has index 3^b, so nilpotence does not shorten the space.
- The linear observable dimension is therefore not the right measure. A modular counter is a compact nonlinear representation (owner, correct).

## 3. Main limitation (PROVED, unconditional, world-independent)

**Lemma K (linear acceptance observables).**
- Let F_U be the step map of the diagonal machine (one step in poly(n) time on a RAM), z_0(x) the start configuration and T = T_2 = n·2^{n²}.
- Let L(x) be the linear complexity, over some finite field, of the sequence a_t = h(F_U^t(z_0(x))). We have L(x) ≤ d_h.
- Then D_U(x) can be computed in time O(L(x)·poly(n) + L(x)² + M(L(x))·log T):
  - simulate 2L(x) steps;
  - run Berlekamp–Massey to obtain the recurrence;
  - evaluate a_T by polynomial powering modulo the characteristic polynomial (Fiduccia).
- Since D_U ∉ DTIME(2^{o(n²)}) by construction, L(x) and hence d_h are not 2^{o(n²)}: for infinitely many n there are inputs with L(x) ≥ 2^{Ω(n²)}.
- L and d_h are properties of F_U and h alone. They are identical in both worlds (filter 183.40), so P = NP cannot make them small.

**Consequence.** Every Koopman/finite-linear representation Φ(F z) = MΦ(z), h = ℓᵀΦ, over a finite field has dimension 2^{Ω(n²)} infinitely often. REJECTED under §11 (exponentially large invariant space).
- Over Q the same holds, plus coefficient bit growth.
- The Koopman over finite fields work (Anantharaman–Sule) computes exactly this d_h. It gives no bound below the state-space size for universal F.

**Generalisation (PROVED).** Take any representation class with explicit size s, constructible together with its step element in time C, and with composition and evaluation in poly(s)·log T. Then s + C ≥ 2^{Ω(n²)} infinitely often, unconditionally. This includes the nonlinear and modular-counter types. This is the time hierarchy itself, not a new obstruction.

## 4. Precise consequence under P = NP (owner §8)

- An explicitly computable compact representation is excluded unconditionally (§3). The only remaining form is a representation R of size s = 2^{o(n²)} whose existence is world-independent but whose construction is efficient only under P = NP.
- Candidate search under P = NP:
  - guess R with |R| = s;
  - verify ∀z: Φ(F z) = M Φ(z) (or the nonlinear analogue) together with global segment consistency. This is a Π_1/Π_2 predicate over configurations z of size S;
  - with PH = P, the cost is poly(s + S + n).
- Requirements:
  - (i) s = 2^{o(n²)};
  - (ii) configuration size S = 2^{o(n²)}, or a succinct configuration encoding of that size. For the standard diagonal machine, S is only bounded by T_2;
  - (iii) an unconditional proof that such an R exists.
- (i)–(iii) together are exactly OBL-Ω / (o) = (p.10) = (p.13). They form a compression statement: verification alone does not supply existence. Status: OPEN.
- Three clocks: T_1 = 2^{Cn} would require s, S = 2^{O(n)}. That is excluded unconditionally for every explicitly constructible representation (§3). There is no derived correspondence between colours and clocks.

## 5. Literature classification (established mathematics; summaries from prior knowledge, not re-read in this session; none is used as a premise)

- Valiant 2008 and Cai–Guo–Williams (arXiv:1307.7430): the Holant theorem and holographic bases. Our LUV transformation is an instance of it (coupling transfer).
- Basis collapse (arXiv:1511.00778), Holant* domain 3 (ICALP 2025), Cai–Young (ITCS 2026): dichotomies for exact counting. They concern counting, not succinct decision. NOT REVIEWED in detail.
- Lovász (math/0408232): connection-matrix rank for hom(·, H). For twin-free H it equals the number of Aut(H)-orbits on V(H)^k. For H = K_3 this is (3^k + 3)/6, so the orbit count in T185 (q).1 is known, not new.
- Benkart–Halverson: S_n-invariants on V^{⊗k} via partition algebras. The same count is set partitions into ≤ 3 blocks.
- Goodall: Fourier/tension expansions on abelian groups. This is our Bernoulli/tension expansion, T138 (p.8).
- Brunton et al. and Anantharaman–Sule: Koopman invariant subspaces. Finite-state Koopman = linear output realisation of dimension d_h; see Lemma K.

New in this architecture: only Lemma K applied to D_U (elementary: Berlekamp–Massey plus hierarchy), and the identification of the shade as an S_3 cochain.

## 6. Verdict

- Central question: an explicitly constructible, acceptance-preserving, composition-closed representation of size 2^{o(n²)} does not exist (unconditional, §3).
- A representation obtainable only under P = NP is equivalent to OBL-Ω (§4), which remains OPEN.
- No contradiction; P ≠ NP not claimed. **TERMINATE**, return to OBL-Ω.

Costs (§9 of the order, for the excluded explicit class): T_construction + T_verification + T_composition + T_evaluation ≥ 2^{Ω(n²)} infinitely often (Lemma K / generalisation). T_reconstruction is not needed (acceptance only).

## Addendum (r): event-driven contraction (owner remarks, 2026-11-30, checked by Claude)

Correct (PROVED, elementary):
- A = J_3 − I_3 has eigenvalues (2, −1, −1) and det 2. So rank A^{⊗m} = 3^m over Q, and (A^{⊗m})^t = (A^t)^{⊗m} by the mixed-product rule. High rank together with an O(1)-size description is possible.
- Σ_t |V_t| = Σ_v (e_v − s_v) (double counting).
- Freezing finished components preserves their boundary relation. Uncomputation (x,0,0) → (x,g,f) → (x,0,f) saves space, not time (Cook–Mertz / Williams).

Limits:
- A^{⊗m} is a product of m independent factors. The transition map of the diagonal machine is not a tensor product (cells interact through the head). A compact description of M alone does not give the evaluation of h(F^T z_0).
- **Jump = fast-forwarding.** Suppose the stream splits into K event intervals, and the next event time τ together with the boundary update costs C_i. Then explicit computability with K·max C_i = 2^{o(n²)} gives D_U ∈ DTIME(2^{o(n²)}) unconditionally. That contradicts the hierarchy (same argument as Lemma K, §3). Hence every explicitly computable event decomposition has K·C ≥ 2^{Ω(n²)} infinitely often.
- Linear runners (constant-velocity counters) can be jumped trivially. That is the counter case of §2, but a universal step map is not composed of such runners.
- Under P = NP: τ_i = min{t : predicate on F^t(z_0)} needs a short checkable witness for "z = F^t(z_0)". For exponential t this is succinct reachability (PSPACE-type), which P = NP does not give. Equivalently, it is the ∃u∀j∃v certificate with |u| = 2^{o(n²)}: OBL-Ω, (o) = (p.10) = (p.13). OPEN.
- (s_i, e_i) for 3 processes versus 3 colour families × 2 shades: an analogy only, with no derived correspondence (as the owner notes).

> Correction note (2026-11-30): see T189 §1 for scope and quantification corrections to this file.
