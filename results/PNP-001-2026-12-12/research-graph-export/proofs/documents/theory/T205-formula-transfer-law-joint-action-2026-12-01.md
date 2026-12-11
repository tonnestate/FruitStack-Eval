# T205 — Formula, transfer and law of the joint action (2026-12-01)

**Source.** Owner, 2026-12-01: "Formel, Transfer, Gesetz" from T204.

**Worked by** Claude (Opus 5.5).

**Check.** checks/T205/koopman.py → koopman.out: 300 random maps with S ≤ 8 and T ≤ 10^6; K^T by squaring = T-fold iteration, and K^T = K^{T−b} K^b; 0 deviations.

## 1. Representation of a joint action (definition)

- Let F: {0,1}^N → {0,1}^N, x_0, T, and an observable Q.
- A **representation** R = (φ, K, w) over a field 𝔽 consists of:
  - φ: {0,1}^N → 𝔽^d with φ(F(x)) = K φ(x) for all x (the step identity);
  - Q(x) = ⟨w, φ(x)⟩.
- Then Q(x_T) = ⟨w, K^T φ(x_0)⟩, and F_{a,c} = F_{b,c} ∘ F_{a,b} becomes K^{c−a} = K^{c−b} K^{b−a}. This is the joint action of every interval in one law, for all three clocks alike.
- The trivial representation (one-hot states, d = 2^S) always exists. This is Koopman (T204 2a).
- **Parameters:**
  - d = dimension;
  - s_φ = circuit size of φ;
  - P(R, T) = cost of computing ⟨w, K^T v⟩;
  - B(R) = cost of constructing R.
- These are defined quantities of a given R, not free slots.

## 2. Formula (PROVED)

**Cost(Q(x_T)) ≤ min over R of [ B(R) + s_φ + P(R, T) ], with P(R, T) ≤ d^ω · ⌈log₂ T⌉ (repeated squaring).**

- With the trivial R, d ≤ 2^S, so Cost ≤ 2^{ωS} log T + poly. Together with direct development: Cost ≤ min(T, 2^{ωS} log T)·poly.

## 3. Law (PROVED, unconditional; time hierarchy)

**Law 205.1 (dimension–time law).** Let a uniform deterministic procedure produce, for the diagonaliser's runs (length T = T_2), a representation R with B(R) + s_φ ≤ T^{1−δ}. Then, for infinitely many n:

  **d^ω · log T ≥ T/polylog T**, i.e. **d ≥ T^{(1−o(1))/ω}**.

- Proof: otherwise Formula 2 gives a deterministic algorithm for D_U in time o(T/log T), contradicting D_U ∉ DTIME(o(T_2/log T_2)) (T191 §2.4).
- **Corollary (space).** The trivial R has d ≤ 2^S. So every such run uses S ≥ (1 − o(1)) log₂ T / ω on those inputs, or R is not cheap. This is the Savitch/Koopman boundary.
- **Status.** This is the hierarchy theorem expressed in representation dimension: true, but not new information.

## 4. Transfer under P = NP (PROVED, conditional)

**Transfer 205.2.**
- Assume P = NP. Suppose R = (φ, K, w) exists with φ a circuit of size s_φ and dimension d.
- Checking the step identity ∀x: φ(F x) = K φ(x) and ∀x: Q(x) = ⟨w, φ(x)⟩ is Π_1 of size poly(N, s, s_φ, d), hence in P.
- Searching for R is Σ_2 (∃R ∀x), hence also in P. So B(R) ≤ poly(N, s, s_φ, d).

**Combined with Law 205.1 (P = NP world).** For D_U's diagonal runs, every representation satisfies:

  **max(s_φ, d) ≥ T^{Ω(1)} infinitely often.**

So under P = NP, compact representations of the joint action do not exist for those runs.

## 5. The single statement that would close the argument (OPEN)

**(R*)** For the run of the P = NP solver M_k on its own diagonal input (length T = B^a), there is a representation with max(s_φ, d) = T^{o(1)}.

- **(R*) together with 205.2 and 205.1 gives a contradiction**, hence P ≠ NP. The proof is the chain itself.
- **A sufficient condition for (R*):** S(M_k) = o(log T) (trivial R). That is the space bound of T183.46 / T204.
- **Status of (R*):**
  - (R*) is equivalent in difficulty to the goal (T183 §43, T204 2e).
  - (R*) is false relative to TQBF, so a proof must be non-relativising.
  - No tool in the corpus or the reviewed literature supplies it (T204, deep-research report 2026-12-01).

## 6. Classification

| Item | Status |
|---|---|
| Formula 2 | PROVED |
| Law 205.1 | PROVED unconditional; a reformulation of the hierarchy |
| Transfer 205.2 | PROVED under P = NP |
| (R*) | OPEN; at least as strong as P ≠ NP; non-relativising |

No contradiction. P ≠ NP is not claimed.

## 7. Owner: "turn the witnesses around and build the bound from them" (2026-12-01)

Three readings, all already decided.

- **(i) Non-existence as a bound.**
  - Law 205.1 and Transfer 205.2 are exactly this inversion: "no cheap witness" ⇒ d ≥ T^{1/ω}, and under P = NP max(s_φ, d) ≥ T^{Ω(1)}.
  - These bounds hold, but they are lower bounds. They are consistent with the P = NP world (T183 Lemma 183.67: the decision value is constant 1 on the diagonal, while the certificate is large; different objects, no conflict).
- **(ii) Counter-witness.**
  - x_{k,n} is a counter-witness to M_k's completeness (183.60). Inverting it into an acceptance witness, V' = V ∨ [x = x_{k,n}], is sound. But it creates a new solver with a new diagonal (183.68 reflection chain).
  - The limit V^ω is unsound (Löb-type).
- **(iii) Dual witness.**
  - The witness for D_U = 1 is M_k's rejecting run. Its length B^a exceeds the budget B (183.45).
  - Inverting the polarity (refutation ↔ acceptance) does not change the length.

**Logical reason (PROVED, elementary).**
- A contradiction needs: an upper bound U on a witness size, together with a lower bound L > U.
- Inversion turns "a witness exists" into "no witness exists", i.e. it produces L-type statements only.
- Every L proved so far holds in the P = NP world without contradiction. So the required U must come from a separate, non-inverted construction. That U is (R*).

Status: no new bound beyond 205.1 and 205.2. OPEN.

## 8. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED conditionally:**
- Law 205.1, given a uniform construction and a cost model in which Formula 2 yields a deterministic o(T/log T) algorithm;
- the P = NP-world bound, given uniform encoding bounds.

**REFUTED as stated: space corollary.** A lower bound on d does not bound S. It bounds S only for the trivial one-hot representation. The corollary is restricted accordingly, and this is consistent with the owner correction in T207: the observation dimension r_Q, not the space S, is the relevant quantity.

**GAPs accepted:**
- **Formula 2.** Field bit costs and the costs of evaluating φ(x_0) and encoding R are omitted.
- **Transfer 205.2.** Explicit finite-field encodings and size bounds for (φ, K, w) are needed for the Π_1/Σ_2 classification.
- **(R*).** "Equivalent in difficulty" is a reformulation (T183 §43), not a separately proved equivalence.
- **Definition.** The "visited part" must be aligned with the all-x identity; T207 does this.
