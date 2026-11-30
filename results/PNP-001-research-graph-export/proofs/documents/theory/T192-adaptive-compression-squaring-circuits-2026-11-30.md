# T192 — Adaptive exact compression under P = NP: squaring circuits C_{i+1} ≡ C_i ∘ C_i (2026-11-30)

Owner order "Implizite adaptive Kompression unter P = NP". Ω is kept. Worked by Claude (Opus 5.5); independent review requested. Manuscript v0.92 is unchanged; 40A is not touched. All size and time bounds are uniform, time-constructible functions of n (see T189 §6.2).

## 1. Mechanism (PROVED, standard)

- **Minimisation.** MinCircuit (given a circuit C and s: ∃C', |C'| ≤ s, ∀z: C'(z) = C(z)) is in Σ_2P. Under P = NP we have PH = P, and search-to-decision constructs a minimum-size C' in poly(|C|) time.
  - At the exponential scale, padding gives time poly(|C| + s) with an unknown fixed exponent. This is harmless at 2^{o(n²)} (T190 Lemma 190.1 (iii)).
- **Iteration without exponent compounding (owner Q3/Q5).** C_{i+1} = Min(C_i ∘ C_i). Each step costs poly(2|C_i|) and its output has size s_{i+1} := min{|C| : C ≡ F^{2^{i+1}}}.
  - Minimisation resets the size, so the cost of step i is poly(2 s_i), with no recursive power.
  - Total: L · poly(s_max), with L = ⌈log_2 B⌉ = n² + O(log n).
  - The joint form ∃(C_0, …, C_L) ∀(i,z) Valid is a single Σ_2 statement and gives the same bound. So both the iterative and the joint forms avoid recursive exponentiation (owner Q4/Q5: YES).
- **Binary counter (owner, correct).** F(x) = x + 1 mod 2^m gives F^t(x) = x + t, so s_i = O(m) for all i.

## 2. Decision semantics (owner Q7)

- It is enough to compress the map x ↦ D_U(x), i.e. C_L applied to the start configuration z_0(x). z_0 is computable by a circuit of size poly(n, S).
- Restricting to reachable configurations or to the acceptance bit cannot make the representation smaller than a circuit for D_U at length n:
  - **s_dec(n) := min circuit size for D_U on inputs of length n ≤ s_L + poly(n, S).**
- Conversely, s_dec is what any decision-semantic compression must reach.

## 3. Existence: the premise s_dec, s_max ≤ 2^{o(n²)} fails in the P = NP world

**Theorem 192.1 (PROVED; Meyer / Karp–Lipton pattern at scale n²).** Assume P = NP. For every time-constructible s(n) = 2^{o(n²)}, D_U has no circuits of size s(n) for infinitely many n. Hence s_max ≥ s_dec > s(n) infinitely often.

Proof.
- Suppose D_U ∈ SIZE(s) for all large n.
- Let Cell(x, t, p) be the tableau cell function of D_U's machine. Its inputs have length m = n + O(n²), and it is computable in time 2^{O(n²)}.
- By the padded reduction of Cell to D_U (input length n' with n'² = Θ(m)), Cell has circuits of size s(n')·poly = 2^{o(n²)}.
- Then D_U ∈ Σ_2TIME(2^{o(n²)}): guess a circuit for Cell of size 2^{o(n²)}, then check universally all local tableau windows (t, p) and the input row, and read the accept cell.
- Under P = NP (T190 Lemma 190.1 (iii)) this gives D_U ∈ DTIME(2^{o(n²)}), contradicting the time hierarchy.

Unconditional reading:
- s_dec is world-independent. If s_dec(n) ≤ 2^{o(n²)} (uniformly) were proved, then P ≠ NP would follow by Theorem 192.1. That is no new route: it is T190 (B) with k = 2 plus the non-uniform premise.
- That premise implies E ⊆ SIZE(2^{o(m)}) on infinitely many lengths, by padding D_U's complete subproblems from length m to n² = Θ(m). This contradicts the standard (unproved) hardness hypothesis E ⊄ SIZE(2^{εm}) (Impagliazzo–Wigderson).
- So the compression route needs a circuit **upper** bound for D_U that is conjectured false. It is not excluded by proof, but it is not a viable working hypothesis. **Fail fast: TERMINATE this route.**

## 4. Remaining answers

- **Q1 (minimal circuits):** yes, constructible under P = NP for every explicitly given operator (§1).
- **Q2 (laws as exact compression steps):**
  - (B)-substitution, folding, degree ≤ 2 elimination (T191 §9), Exact-One kernel reduction and two-terminal relations are exact size-reducing rewrites;
  - they are special cases of Min and do not lower s_dec;
  - degree ≥ 3 elimination creates hyperedges (T191 §9).
- **Q6 (laws that bound the minimal description length):** none of our laws bounds s_i from above for D_U. Theorem 192.1 bounds s_dec from below in the P = NP world.
- **Q8 (decoupling size from duration):** possible for counter-like F (§1). For D_U it is equivalent to the premise of §3, which is conjectured false.
- **Q9 (the four measures):**
  - K(F^{2^i}) ≤ K(F) + O(i) is small;
  - s_i is the minimal circuit size (Theorem 192.1);
  - construction cost is poly(s_i) under P = NP;
  - evaluation cost is s_i.
  - Only s_i matters, and §3 shows it is large under P = NP.
- **Q10 (consequences for T190 and OBL-Ω):** compression is the special case k = 2 of T190 (B) with a non-uniform premise. OBL-Ω (Σ_3 certificates) is unaffected.
- **Q11 (relativisation):**
  - Minimisation, the Meyer argument and the padding all relativise. Theorem 192.1 holds relative to every oracle with P^A = NP^A.
  - Relative to TQBF the compression premise is false (T190 Cor 190.3).
  - Non-relativising content would have to come from specific algebraic properties of D_U's step function. None of our laws (§4 Q2) provides a size bound of that kind.
- **Q12 (total cost on D_U):** L · poly(s_max, S). Under P = NP, s_max > 2^{o(n²)} infinitely often (Theorem 192.1), so the cost is not 2^{o(n²)}. No contradiction; P ≠ NP not claimed.

## 5. Independent review (Codex, 2026-11-30) and correction: Theorem 192.1 RETRACTED

Codex flagged a GAP: no reduction from Cell to D_U at length n' = Θ(√m) was given. Checking it shows the claim is **false**, not just unproven.
- **s_dec(n) ≤ O(2^n / n) holds unconditionally**, because every Boolean function on n bits has such circuits (Shannon–Lupanov). Since 2^n = 2^{o(n²)}, small decision circuits for D_U always exist.
- Where the Meyer argument failed: Cell(x,t,p) has inputs of length Θ(n²). D_U's clock 2^{|x|²} is quadratic in its own input length, so a length-preserving padded reduction from Cell to D_U is impossible: Cell's input must sit inside x, which forces |x| ≥ Θ(n²) and a clock of 2^{Θ(n⁴)}. Circuit bounds for D_U at length n say nothing about Cell. The IW/E-in-SIZE remark is retracted as well.

Corrected §3 (PROVED):
- (a) **Decision semantics.** Existence is trivial (s_dec ≤ 2^n/n), so the whole difficulty is construction. Verifying "C ≡ D_U" requires D_U's values. MinCircuit applies only to explicitly given operators, not to D_U's truth table.
- (b) **Squaring chain over configurations.** If time-constructible s_max(n), S(n) ≤ 2^{o(n²)} bound the chain C_i ≡ F^{2^i} on S-bit configurations, then the chain is a Σ_2 certificate: ∃(C_0..C_L) ∀(i,z) Valid, plus evaluation of C_L on z_0(x). So D_U ∈ Σ_2TIME(2^{o(n²)}). Under P = NP this contradicts the hierarchy.
  - Hence P = NP ⇒ max(s_max, S) exceeds every such bound infinitely often.
  - Unconditionally, small (s_max, S) is an instance of T190 (B) with k = 2. Existence: OPEN.
- (c) The trivial bound s_i ≤ 2^{S}·S gives nothing. D_U needs S ≥ Ω(n²) infinitely often, since DSPACE(S) ⊆ DTIME(2^{O(S)}) and the time hierarchy apply.
- (d) Restricting the chain to configurations reachable from z_0(x) breaks local verifiability. The check would need membership in the reachable set, i.e. succinct reachability, which P = NP does not supply.

The verdict is unchanged: the compression mechanism is exact and optimal, but its premise for D_U is (B) and remains OPEN. TERMINATE this route. The earlier claim that the route "relies on a conjecturally false premise" is withdrawn.

Other review items: T191 items 3, 4/6 and 9 CONFIRMED (scope: uniform oracle-free procedures, operation cost charged in the run-time model). T189 §6.1 (Lemma K via Massey) CONFIRMED.
