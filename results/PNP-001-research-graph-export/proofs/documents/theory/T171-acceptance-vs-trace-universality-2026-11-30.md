# T171 - Trace universality versus acceptance universality: the almost-everywhere form of Thm 169.1 (owner), the layout correction to T169, and the exact content of the acceptance-certificate route (Opus 5.5, 2026-11-30)

Origin:
- The owner's message of 2026-11-30 contributes:
  - the almost-everywhere strengthening of Thm 169.1 (M_f stores all f(z), |z| ≤ ck², at p(z) = 2^{|z|} + val(z));
  - the Impagliazzo–Wigderson comparison;
  - the separation of the hardness of the computation from the hardness of its acceptance proof;
  - the request to check the T169 layout claim.
- Verification and §2–§3: Claude (Opus 5.5). NOT independently reviewed.
- No claim that P != NP is proved.

## 1. Almost-everywhere form (owner; VERIFIED)
- For f ∈ E, M_f computes f(z) for all |z| ≤ L(k) = ⌊ck²⌋ in time 2^{O(L)}, which fits the budget for small c. It stores them at 2^{|z|} + val(z) and rejects.
- For every N take k = ⌈√(N/c)⌉. Sweep readout (T166) then gives a circuit for f_N of size 2^{O(k)} = 2^{O(√N)}.
- **Theorem 171.1:** OBL-166 for the sweep diagonaliser implies **E ⊆ SIZE(2^{O(√N)}) for all large N**.
  - This contradicts even the infinitely-often hardness hypothesis (some f ∈ E with CC(f_N) ≥ 2^{εN} for infinitely many N), not only the almost-everywhere form of Impagliazzo–Wigderson (STOC 1997).
- The single-valued witnessed version (OBL-155) gives E ⊆ SV-NSIZE(2^{O(√N)}) almost everywhere. It conflicts only with the stronger nondeterministic hardness hypothesis used for AM derandomisation. That hypothesis is not implied by IW. (Owner's distinction; correct.)

## 2. Correction to T169 §2 (layout claim)
- "Refuted for every universal diagonaliser with any efficient layout": OVERSTATED for TT.
  - Composition with an arbitrary polynomial-time address map L can change TT rank arbitrarily.
- What is proved:
  - **(a) Circuits (Thm 169.1/171.1):** layout-free. Circuits compose with any polynomial-time L; M_i only needs L forward to write F(L(j)).
  - **(b) TT / P159-TT, every bit order:** for block layouts y = c + 2^s·j + track, with c aligned to 2^s. Fixing the track bits restricts G to F_G in the j bits, and any order of y induces an order of j.
    - D_sp may be defined with such a layout, since we choose its encoding (pad blocks to powers of two). So P159-TT/OBL-168 is refuted for that D_sp.
  - **(c) b not a power of two:** affine maps are finite carry transductions, so rank changes by a factor poly(b) — **for the natural MSB order only**. Order independence for such layouts is not established.

## 3. Acceptance certificates: what universality actually forces (PROVED)
- The owner's DAG example (arbitrary history H, acceptance A ≡ 1) is correct. For M_f, rejection does not depend on the table, so a partial certificate (LFC/RFC/WRFC) can leave the table unlabelled (*).
  - T169 does **not** transfer to T160–T163 certificates. This matches T170 Thm 170.1: a product-compatible observation quotient that forces only Accept is a restriction, i.e. a partial certificate.
- Universality still acts, but on **decisions** rather than traces. Let M_i reject iff g(table) = 0 for an arbitrary E-computable g. Then the certificate must establish g's value, with dependencies covered (T162 Thm 162.4).
- **Theorem 171.2 (binary-input form of T163 Thm 163.2).**
  - Statement: let D_U(⟨i, y⟩) = 1 iff M_i does not accept ⟨i, y⟩ within 2^{n²}·n steps (|i| ≤ log |y|). D_U is hierarchy-hard. If accepted inputs of D_U have sound certificates of size 2^{O(n)} in any Σ_k format (T162 Thm 162.6), then **DTIME(2^{n²/2}) ⊆ Σ_kTIME(2^{O(n)})** on binary inputs, with no tally restriction.
  - Proof: for L ∈ DTIME(2^{n²/2}), fix M_i deciding the complement of L on y. Then y ∈ L ⇔ D_U(⟨i, y⟩) = 1, and |⟨i, y⟩| = |y| + O(1).
- **Meaning:**
  - The acceptance-certificate route for a universal D is **exactly** the statement DTIME(τ2^{1/2}) ⊆ Σ_kTIME(τ1^{O(1)}). Conversely, DTIME(2^{n²}·n) ⊆ Σ_kE puts D_U in Σ_kE and closes (T124). So route ⇔ speedup statement, up to constants in the exponent.
  - Unlike Thm 171.1, this is not known to conflict with any standard hardness hypothesis. Σ_kE contains functions of maximal circuit complexity (Kannan-type results, from memory), so circuit hardness gives no contradiction.
  - It implies P ≠ NP by itself (T163 Cor 163.3 iii) and DTIME(2^{n²/2}) ⊆ ESPACE.
- No hierarchy-hard D other than diagonal/universal ones is available. The owner's remark that the time hierarchy theorem does not force universality is correct, but no non-universal source of hardness is known.

## 4. Status
- Thm 171.1 (owner's a.e. strengthening): VERIFIED. The full-trace circuit route conflicts with i.o. circuit hardness of E.
- T169 §2: corrected as in §2.
- Thm 171.2: PROVED. The acceptance-certificate route ⇔ DTIME(2^{n²}·n) ⊆ Σ_kE (OPEN). It is untouched by T169 and does not conflict with known conjectures.
- P != NP is NOT claimed.

COMBINATIONS: owner-a.e.-construction+T166-readout -> RESULT (Thm 171.1: E ⊆ SIZE(2^{O(√N)}) a.e.); T169+composition with layouts -> CORRECTED (TT order-free only for power-of-two block layouts); owner-acceptance-vs-trace+T170-Thm170.1 -> RESULT (Accept-only quotients = partial certificates; T169 inapplicable); universal D_U+T162-Thm162.6 -> RESULT (Thm 171.2: route ⇔ DTIME(2^{n²}·n) ⊆ Σ_kE)

## Addendum 2026-11-30 (owner review: OBL-Ω as the single obligation)
- **Construction cost (correction).**
  - "Existence must be non-constructive" (T164 Thm 164.4 consequence, T168/T170/T171 wording): IMPRECISE.
  - Thm 164.4 excludes only constructions in time 2^{εn²} with efficient read-out. A construction of u in time τ3 = 2^{n³}, or more, is admissible. The owner is correct.
  - Read every "non-constructive" in T164–T171 as "not constructible in time below 2^{n²}".
- **Non-unique derivations (owner scheme; VERIFIED).**
  - Setup: u describes a set S_u of statement addresses, with membership and rank ρ efficiently computable from u, and acc ∈ S_u. The statement φ_j is fixed by its address j, not chosen by a witness. For j ∈ S_u, v supplies premise addresses j_1..j_k ∈ S_u with ρ(j_i) < ρ(j) and an Exact-One derivation φ_{j_1}, …, φ_{j_k} ⊢ φ_j.
  - Soundness: induction on ρ. Different j may use different derivations.
  - No single-valuedness check is needed, because statements are not witness-chosen. This removes the SV ∀-block of the WRFC (T163 §0 b).
  - Form: ∃u ∀j ∃v, with j of O(n³) bits and v of 2^{O(n)} bits. This is OBL-Ω.
- **Thm 171.2, precision of "iff".**
  - (⇒) holds for every sound format with a 2^{O(n)} verifier and blocks of length ≤ 2^{O(n)}, including the Exact-One format with O(n³)-bit addresses: OBL-Ω for D_U ⇒ DTIME(2^{n²/2}) ⊆ Σ3TIME(2^{O(n)}).
  - (⇐) is proved only for formats that may encode an arbitrary 2^{O(n)}-time verifier, e.g. TEOSC compilation of V(x,a,b,c). For statements restricted to D_U's **own** computation graph, (⇐) is not proved.
  - Only (⇒) is used: the speedup is a **necessary consequence** of OBL-Ω, not an additional obligation.

## Addendum 2026-11-30 (T183 §23)
- Thm 171.2 (⇒) holds verbatim with Σ_{k(n)} in place of Σ_k: OBL-Ω with depth k(n) for D_U^{(h)} ⇒ DTIME(2^{nh/2}) ⊆ Σ_{k(n)}TIME(2^{O(n)}). Under P=NP this is contradictory when a^{k} = o(h) (T183 Thm 183.29).
- Unconditionally it implies DTIME(2^{nh/2}) ⊆ DSPACE(2^{O(n)}) (T183 Lemma 183.31). OPEN.
