# T174 - Local F_3 gate selector and delta-network contraction (owner): verification, and the identity of the three faces of one certificate (forcing labels, backward adjoints, partial contraction) under OBL-Ω (Opus 5.5, 2026-11-30)

Origin:
- The owner's message of 2026-11-30 contributes:
  - the local selector W(a,b,c) = χ(a)χ(b)(1 − (c − ab)²) on F_3³, with χ(z) = (z − 2)²;
  - the elimination Σ_c (1 − (c − ab)²) F(c) = F(ab);
  - the triangular contraction D(x) = Σ_c o(c) ∏_g (1 − (c_g − a_g b_g)²);
  - local coefficient extraction and the two-gate merge c_2 = c_1(1 − a + c_1) = ab;
  - the precision that the lexicographic blow-up is not the tensor power.
- The owner reports checks (27/27, 243/243, 4/4).
- Verification, `T174/delta_contraction.py` and §2: Claude (Opus 5.5). NOT independently reviewed.
- Scope: OBL-Ω only. No claim that P != NP is proved.

## 1. Verification
- **Blow-up precision:** accepted. *Every Basis Sees the Blow-Up* proves the lexicographic statement H_B ⊇ G[K_2]. The tensor power M^{⊗k} is a different construction; its rank 2^k (T173 §1) is correct but is not that theorem.
- **Local selector:** W = χ(a)χ(b)(1 − (c − ab)²) on all of F_3³. Correct: checked by hand case by case, and 27/27 in `delta_contraction.py`.
  - It uses the LP-parametrised gadget (p00 = 1 − a − b + c, p01 = b − c, p10 = a − c, p11 = c; T160 §1), not the h-variant.
- **Elimination:** 1 − (c − ab)² = δ(c, ab) because every non-zero square in F_3 is 1. So Σ_c δ(c, ab) F(c) = F(ab). Correct.
- **Triangular contraction:** exactly one c (the true run) has non-zero product, so D(x) = o(c*). Correct (200 random 5-gate circuits, all agree).
  - Eliminating in reverse topological order is symbolic substitution c_g ↦ a_g b_g; in forward order with numerical x it **is** evaluation. Cost ~ G (owner §10: correct).
- **Two-gate merge:** c_2 = ab − a²b + a²b² = ab under a² = a, b² = b. Correct. This is a semantic redundancy, the relational/RFC case (T162 Thm 162.4).
- **Colour symmetry** (orbits of size 3 for unpinned colourings): correct. It does not occur for TEOSC with fixed inputs.
- **References** (Alon's Combinatorial Nullstellensatz, IPS, GKR, Markov–Shi, Holant 2026): not checked here. As the owner states, none gives the deterministic Σ3 verification with 2^{O(n)} resources.

## 2. One certificate, three faces (PROVED)
- **Lemma 174.1 (partial contraction).** Let T be a set of gates none of whose outputs is used outside T. Then Σ_{c_T} ∏_{g∈T} δ(c_g, a_g b_g) = 1, whatever the values outside T.
  - Proof: sum the gates of T in reverse topological order; each Σ_c δ(c, ·) = 1.
  - Checked: 193 random cases, all equal 1.
- **Forcing.** At an AND gate with a_g fixed to 0, δ(c_g, a_g b_g) = δ(c_g, 0) no longer depends on b_g. The cone feeding only b_g becomes such a set T and contracts to 1 **without evaluation**.
- **Proposition 174.2.** The following certificate formats coincide up to poly(n) factors. In each, the values are needed exactly on a set S, and the gates outside S are certified locally:
  - (i) LFC forcing labels (T161), with S = labelled gates;
  - (ii) backward adjoint refutations with value support S (T172 Prop 172.1);
  - (iii) partial δ-contractions in which every gate outside S lies in a 1-contracting set certified by Lemma 174.1 plus forcing.
  - Semantic merges (owner §7, T172 §1 three-gate identity) form the relational extension (RFC) in all three languages.
- **Consequence:**
  - The local F_3 elimination is the third language for the same Σ2 certificate inside OBL-Ω. It removes the global affine basis B (an advantage for presentation and verification) but leaves the open content unchanged.
  - By T171 Thm 171.2 (⇒), with this Σ2 realisation, OBL-Ω entails DTIME(2^{n²/2}) ⊆ Σ2TIME(2^{O(n)}).

## 3. Status
- Owner identities: VERIFIED (paper + exact finite checks).
- Lemma 174.1, Prop 174.2: PROVED (outline for the format equivalence, as T172).
- **OBL-Ω (OPEN):** a 2^{O(n)} description of the value set S on the universal graph for D_U. That is the set of gates whose values the acceptance actually depends on after forcing and merging.
- P != NP is NOT claimed.

COMBINATIONS: owner-F3-selector+T160-LP-parametrisation -> RESULT (W identity, 27/27); delta-elimination+triangular order -> RESULT (contraction = evaluation); Lemma174.1+forcing -> RESULT (Prop 174.2: LFC = adjoint refutation = partial contraction); owner-merge+T162-Thm162.4 -> RESULT (relational extension); OBL-Ω -> OPEN (compact S for D_U)
