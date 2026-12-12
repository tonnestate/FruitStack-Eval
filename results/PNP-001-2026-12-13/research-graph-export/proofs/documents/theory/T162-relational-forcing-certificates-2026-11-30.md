# T162 - Relational Algebraic Forcing Certificates (RFC): soundness, semantics, strict local gain, and the class sandwich Σ2E[n³/3] ⊆ LFC ⊆ RFC ⊆ Σ2E (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), derived personally on the owner's proposal of 2026-11-30 ("Preserve dependencies. Eliminate values."). The RFC rule, the XOR example and the Σ∀ extension idea are the owner's. Their verification, the semantics theorem, the machine-level construction and the class consequences are Claude's. NOT independently reviewed. No experiments. No claim that P != NP is proved.
Base: T161, T160 (E_x, gadget level), TEOSC (`formal/temporal/TEOSC.lean`: `xor_via_G`, `gadget_unique`; T130 item 6 `nf_affine`), T150 (Res(⊕) remark), T155 C2, T124.

## 0. Corrections to T161 (accepted from the owner's review)
- **Cor 161.4:** "hardness is provable only for deterministic diagonal D, whose forcing sets admit no OR-shortcut" — the parenthetical claim is WITHDRAWN.
  - Proved: hierarchy-hardness is available for diagonal D.
  - Not proved: that their certificates (LFC or RFC) cannot be compact. Nothing about their shortcuts is established either way.
- **Thm 161.3 lower inclusion:** improved from NE[n³/2] to Σ2E[n³/3] (§3 below, owner §4 worked out at machine level).

## 1. Definition and soundness (owner's rule, verified)
- Variables: the gate variables of G_x (T161 §1), with addresses of length O(n³).
- A certificate is a circuit C_R. On a line address ℓ it returns:
  - a relation R_ℓ on ≤ w variables (w a fixed constant), given by its support addresses and a truth table over F_2 (or over ℤ for Exact-One rows);
  - ≤ k premise line addresses;
  - ≤ k gate addresses whose local equations E_g are used;
  - a rank ρ(ℓ) ∈ ℕ (bit-length O(n³)).
- **Check(ℓ):** every premise has smaller rank, and (∧ premises) ∧ (∧ used E_g) ⇒ R_ℓ holds as a Boolean implication over the ≤ (k+1)w + 3k variables involved.
  - Decided by enumeration in time 2^{O(kw)} = O(1).
  - Input/constant gates are allowed as unit relations matching x.

**Theorem 162.1 (soundness; PROVED).**
- Statement: if Check(ℓ) holds for all ℓ, every R_ℓ is true of the actual computation val_x.
- Proof: induction on ρ. The premises are true by induction, the gate equations are true for val_x, so the implication gives R_ℓ.
- Since a line reaching the halt gate with relation "halt = 1" is true, a certificate exists only for accepted x.

**Theorem 162.2 (Σ2 form and resources; PROVED).**
- x ∈ D ⇔ ∃C_R ∀ℓ [Check(ℓ) ∧ some designated line ℓ_0 states halt = 1].
- Resources: |C_R| ≤ 2^{O(n)}; per-ℓ time poly(m)·|C_R|.
- Unbounded-support F_2-linear relations, with each relation a circuit over coordinates and the check "R_3 = R_1 + R_2" made by a ∀ over coordinates, fit in the same ∀ block. They remain Σ2. This is the Res(⊕)/affine case of T150.
- **OBL-162 (OPEN):** some D ∈ DTIME(2^{n³}) \ DTIME(2^{n²}) has, for every accepted x, an RFC circuit of size 2^{O(n)}. Then OBL-162 ⇒ P ≠ NP.

## 2. What relations can and cannot eliminate
**Proposition 162.3 (strict local gain over LFC; PROVED).** The owner's example at gadget level:
- XOR(c,c) via `xor_via_G`: z = G(G(c,c), G(G(c,c), G(c,c))) = NOR(¬c, c).
- LFC: both predecessors ¬c and c are *. The completion (0,0) gives NOR = 1, the completion (0,1) gives 0. Not forced, so an LFC must label c, i.e. certify H(x).
- RFC uses three lines:
  - line 1: u + c = 1 (from E_{G(c,c)}, NOT);
  - line 2: v + c = 0 (from E of the double negation, NOT∘NOT);
  - line 3: z = 0 (from lines 1, 2 and E_{NOR(u,v)}: for u = 1 − v, NOR(u,v) = 0).
- Width ≤ 3. H(x) disappears from the certificate.

**Theorem 162.4 (semantics of relational elimination; PROVED).**
- Statement: let U be the set of gates whose local equations are used by some line, and S the set of labelled input/constant gates. A valid RFC with conclusion halt = 1 certifies the stronger statement
  - (★) halt = 1 for **every** assignment β of all gates that agrees with x on S and satisfies E_g for g ∈ U, with gates outside U entirely free (their own equations ignored).
- Proof: the soundness induction uses only E_g for g ∈ U and the S-values, so it goes through verbatim for any such β.
- Consequences:
  - (a) **Values are eliminated exactly where (★) holds.** A subcomputation H whose gates are outside U can be cut out iff the output is constant over all β that leave H's result free. In the example, z is constant in c.
  - (b) For a gate h on which halt **semantically depends** given the rest of U (two β differing only in h's free value give different halt), h ∈ U or its value is pinned through relations reaching S. **Dependencies cannot be eliminated, only cancelling ones can.**
  - (c) Affine elimination (TEOSC `nf_affine`) is the linear instance. XOR networks are absorbed into linear relations, and the irreducible content sits at the AND (gadget p11) gates on which halt depends. The certificate lives on the **multiplicative skeleton of the semantic dependency** of halt.
- **Exact open point for hierarchy-hard D:** whether the semantic dependency of halt on the AND gates of a hierarchy-hard computation admits a description by a 2^{O(n)}-size relation circuit. Theorem 162.4 says what must be described. It says nothing about the size. OPEN.

## 3. Class position (owner §4 at machine level)
**Theorem 162.5 (Σ2E[n³/3] ⊆ LFC-class; PROVED in outline).**
- Definition: Σ2E[g] = {D : x ∈ D ⇔ ∃y ∀z, |y|,|z| ≤ g(n), V(x,y,z)}, with V ∈ DTIME(2^{O(n)}).
- Machine M (T161 §2 design: oblivious, clocked control, multiplexer cell circuits):
  - outer loop over y with acc_or;
  - inner loop over z with acc_and := acc_and ∧ V(x,y,z), V padded to exact time P = 2^{O(n)};
  - time 2^{2n³/3}·2^{O(n)} ≤ 2^{n³}.
- For accepted x, fix y* with ∀z V(x,y*,z). Label:
  - head, clock and counter bits and input cells at all times: uniform formulas in t;
  - **every** V(x,y*,z) run, for all 2^{n³/3} values of z. C_L(z, local address) evaluates the tableau cell of V on (x,y*,z) by simulating V, a circuit of size 2^{O(n)} with x, y* hard-wired. The z-blocks are addressed uniformly by the oblivious schedule.
  - acc_and = 1 throughout iteration y* (AND = 1 forced by both labelled inputs);
  - acc_or from y* on = 1 (OR forced by one input);
  - the final transition.
- All other runs are *. Forcing holds at every gate. |C_L| = 2^{O(n)}.
- **Exact limit:** a third quantifier ∃y′ inside ∀z needs a Skolem labelling z ↦ y′(z) inside C_L. A compact circuit for it is not available in general, so the construction stops at Σ2.

**Theorem 162.6 (format independence; PROVED).**
- Statement: every certificate format with
  - (i) a certificate given as a circuit of size 2^{O(n)};
  - (ii) validity = ∀ (address of length O(n³)) of a predicate computable in time 2^{O(n)} from (x, certificate, address);
  - (iii) unconditional soundness
  yields only languages in Σ2E.
- Proof: the definition gives the Σ2 form, after padding Σ2^P.
- **Corollary 162.7:** Σ2E[n³/3] ⊆ LFC-class ⊆ RFC-class ⊆ Σ2E, and hence
  - Σ2E[n³/3] ⊄ DTIME(2^{n²}) ⇒ OBL-161 ⇒ OBL-162 ⇒ Σ2E ⊄ DTIME(2^{n²}).
  - Both ends are OPEN, and both imply P ≠ NP (Σ2E = E under P = NP).
  - The two ends now differ only in the witness length (n³/3 versus 2^{O(n)}).
  - Padding does not identify them: reducing witness length 2^{cn} to N³ needs N ≈ 2^{cn/3}, and the hardness bound 2^{n²} then becomes only quasi-polynomial in N.
- **Meaning for the program.** Making certificates more expressive (values → relations → linear relations of unbounded support) moves OBL-16x only **within** this sandwich. The mathematical content of every such route is a separation of a Σ2-exponential class, with witness length between n³/3 and 2^{O(n)}, from DTIME(2^{n²}).
  - Relational elimination supplies the certificate. It does not supply the lower bound against DTIME(2^{n²}).
- **Relativisation:** Thm 162.1, 162.2 and 162.6 relativize (oracle gates are checked with all query bits labelled). The separation at both ends fails relative to TQBF. A proof must use a non-relativizing property of D, not of the format.

## 4. Status
- Corrections §0: applied.
- Thm 162.1, 162.2, Prop 162.3, Thm 162.4, Thm 162.6, Cor 162.7: PROVED.
- Thm 162.5: PROVED in outline (machine-level write-up outstanding, as for T161 Thm 161.3).
- OBL-162: OPEN.
- Exact open point: compact description of the multiplicative skeleton of halt's semantic dependency for a hierarchy-hard D (Thm 162.4 (c)), equivalently a separation inside the Σ2E-sandwich (Cor 162.7).
- No complete chain to P != NP. P != NP is NOT claimed.

COMBINATIONS: owner-RFC+T161-LFC -> RESULT (Prop 162.3 strict local gain, Thm 162.1/162.2); RFC+TEOSC-nf_affine -> RESULT (Thm 162.4 (c), multiplicative skeleton); owner-§4+T161-Thm161.3 -> RESULT (Thm 162.5 Σ2E[n³/3] ⊆ LFC); Thm162.6+T124 -> RESULT (Cor 162.7 sandwich); Σ3 extension -> FAILED_AT Skolem labelling z ↦ y′(z); diagonal D + RFC -> NOT_EXAMINED beyond Thm 162.4 (no claim either way)
