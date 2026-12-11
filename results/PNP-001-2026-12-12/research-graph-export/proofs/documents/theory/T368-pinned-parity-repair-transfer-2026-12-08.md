# T368 — Constructive polynomial repair transfer via pinned linear matroid parity (owner order, 2026-12-08; Claude)

Derivation only: no experiments, no agents, no literature survey. Builds on FINAL Thm 9.13 (§9.8), §10.5d–§10.5f and T363 §23.8.

## 0. Inputs as found
- **T368–T370 did not exist** before this note. The repository ends at T367.
- Not found in the corpus, so not verified:
  - "exact witness-preserving reduction to pinned rainbow circuits";
  - "R_max ≤ 2k";
  - the criterion D(J) = rank B_J − 2k.
- Verified in the corpus:
  - FINAL Thm 9.13: ½ max_λ rank B(λ) = ν*;
  - Thms 10.6y–10.6z (pivot bounds);
  - Thm 10.6za/zb (T367).

## 1. Constructive part — BEWIESEN (corollary of classical results)
**Satz 368.1.** Let lines L_j = {a_j, b_j} ⊂ F₂^r (j ≤ m) and a pinned line t be given. Deciding whether a parity family of size k
containing t exists, i.e. whether D = rank B_J − 2k = 0 is attainable with t ∈ J, takes deterministic time poly(m, r). The same
holds for constructing such a family. This accounts for both failed attempts and bit complexity.

*Construction.*
1. If a_t, b_t are dependent, the answer is no. Otherwise compute the quotient map π : F₂^r → F₂^r / ⟨a_t, b_t⟩ by Gaussian
   elimination in O(r² m) bit operations.
2. Run a deterministic linear matroid parity algorithm on {π a_j, π b_j}_{j≠t}. Sources (EXTERN, cited in FINAL):
   - Lovász 1980;
   - Gabow–Stallmann;
   - Orlin;
   - IK22;
   - HI26 reports O(n r² log r) arithmetic over F₂; this is not independently verified.
3. Answer yes iff ν*(quotient) ≥ k − 1. Output J = J′ ∪ {t}.
4. Check: B_J has rank 2k by the first half of the proof of Thm 9.13 (direct sum of 2×2 blocks), in O(r³).

*Proof of correctness.* Since t ∈ J, J is independent iff J∖t is independent in the quotient (contraction).

There is no enumeration of packings or of exchange sequences, and no operator selection beyond step 2. Over F₂ there is no
bit growth. So **∃J ∋ t: D(J) = 0 ⇒ T_construct ≤ T_parity(m, r) + O(r² m + r³)**, which is polynomial.

## 2. Transfer part — WIDERLEGT as stated
**Claim tested.** D(J) = 0 implies a successful repair of the compensation system (a witness).

**Counterexample.** Take one product x·y = 0 and the affine conditions x = 1, y = 1. The lines {x, y} are independent, so
ν* = 1 and D = 0 is attained, pinned or not. Yet the system is unsatisfiable.

**Precise failure.**
- D(J), and every quantity of Thm 9.13, depends only on the linear parts. FINAL §9.8 states that affine constants do not affect
  either side.
- Repair existence depends on the constants and on the nonlinear choice of which factor vanishes in each product. This is the
  selection d of Thm 10.6x.
- Matroid parity chooses pairs (whole lines). A repair chooses one option per row (transversal) under the shared-row condition
  of Thm 10.6za: R independent, a ∉ span R, m_i ∈ span R. That is a three-matroid problem with two linear quotients M/a and
  M/(a + m_i) plus a partition. It is not a parity problem.
- No conditional or reformulated substitute is offered.

**Converse direction (repair ⇒ parity), BEWIESEN, trivial.** A minimal repair gives an independent selection by Thm 10.6v(1).
So its lines form a parity family. The transfer fails only in the direction needed.

## 3. Continuation with existing mechanisms
The obligation after T368 is unchanged: the polynomial selection of the vanishing factors. This is the single-pin query
∃z: z ⊙ Pz = 0, z₁ = 1 (Thm 10.6zb). The following are already established:
- Witness recovery from a decider is polynomial (10.6zb(2)).
- The symmetric case is polynomial (10.6u(3)–(5)).
- The rectangular pivot compresses a *given* repair (10.6z).
- The single pin cannot express conjunctions through a linear interface (10.6zb(3)).

So the open crux is exactly: a polynomial decider for single pinning with asymmetric P (OFFEN), or compressing k affine
conditions into one pin (Hypothese).

## 4. Status
- 368.1 BEWIESEN, modulo the EXTERN parity algorithm.
- Transfer D = 0 ⇒ repair WIDERLEGT (affine constants).
- Single-pin decider OFFEN.
- Not integrated into FINAL: the required construction was not obtained.
- P = NP OFFEN, nicht WIDERLEGT.

## Ledger
- 2026-12-08 T368: pinned parity construction polynomial (368.1, corollary); transfer D(J) = 0 ⇒ repair refuted by x·y = 0,
  x = y = 1 (parity blind to affine constants and to the factor choice). Crux remains the single-pin selection (Thm 10.6zb).
