# T193 — Decision-equivalent structures, logical depth and access under P = NP (2026-11-30)

Owner question (2026-11-30): must a developed mathematical state have run through its history, or can a decision-equivalent structure H with a different history be accessed directly under P = NP? D_U and the three clocks are kept. Worked by Claude (Opus 5.5); independent review requested. Manuscript v0.92 is unchanged; 40A is not touched.

## 1. Four separate levels for D_U at input length n (PROVED)

| Level | D_U value | Status |
|---|---|---|
| Object size | the truth table T_n has 2^n bits; a decision circuit has size ≤ O(2^n/n) (Shannon–Lupanov, T192 §5) | trivially small, i.e. 2^{o(n²)} |
| Description size | K(T_n) ≤ O(log n), since T_n is defined by n and the fixed program of D_U | trivially small |
| Logical depth (Bennett) | depth_s(T_n) = min time of programs of length ≤ K(T_n) + s that output T_n | see §3 |
| Uniformly checkable characterisation | a PH predicate Π of size 2^{o(n²)} with Π(x, H) ⇒ D(H) = D_U(x) and ∃H Π(x, H) | open: this is T190 (B) |

The owner's point is correct: existence of a developed state requires neither a history nor a large size (rows 1 and 2). For D_U the developed object exists and is small. The only question is row 4.

## 2. What P = NP gives (PROVED)

- P = NP gives exactly one thing: evaluating fixed-level PH predicates in poly time, and by padding Σ_kTIME(t) ⊆ DTIME(t^{c_k}).
- So it gives access to every object class characterised **uniformly** by a Σ_k predicate whose witness size and check time are bounded by t.
- **Ramsey example (correct):** ∃G ∀S (|S| = k) Valid(G, S) is Σ_2 with witness length O(N²) and check time poly(k). Under P = NP the lexicographically first Ramsey graph can be constructed in poly(N) via search-to-decision. The development history plays no role; what is needed is (a) existence (Erdős' counting argument) and (b) a uniform local characterisation.
- P = NP creates no characterisations. Whether a Σ_k characterisation of size t exists is a fixed mathematical statement about D_U.

## 3. Logical depth under P = NP (PROVED)

- **Lemma 193.1.** Assume P = NP. Suppose y is the lexicographically first object satisfying a Σ_k predicate Π of description length m, with witnesses and check time ≤ t. Then y is computable from (Π, t) in time poly(t, m). Hence depth_{O(m + log t)}(y) ≤ poly(t, m).
- **Consequence ("deep objects have no short PH characterisation").** Apply this to T_n with a uniform family Π_n of size 2^{o(n²)}. Then T_n, and with it D_U, could be computed uniformly in 2^{o(n²)}, contradicting the time hierarchy.
- So under P = NP, T_n has no such uniform characterisation. This is consistent: in the P = NP world the (B) premise fails (as in T192 §5 (b)).
- Bennett depth itself is defined through plain time and is the same in both worlds. P = NP does not make any object shallow; it only makes PH-characterised objects shallow relative to their characterisation.

## 4. Decision-equivalent structures E_x (owner §5)

- E_x = {H : D(H) = D_U(x)} is defined through D_U(x) itself and therefore gives no access (owner, correct).
- Access requires a predicate Π that is independent of D_U(x), checkable in Σ_k, with a soundness proof Π(x, H) ⇒ D(H) = D_U(x) and an existence proof for H. Deciding then reads D_U(x) = 1 ⟺ ∃H [Π(x, H) ∧ D(H) = 1], a Σ_{k+1} procedure.
- So every "alternative development with identical decision semantics" that P = NP could open is a witness in a Σ_k definition of D_U. By T190 Thm 190.2 this is exactly (B). The owner's reframing is equivalent to the direct route; it is neither more general nor more special.
- History-independence is already used: H need not be the tableau and need not have its history. Only Π must be small and uniform.

## 5. Must the existence follow from P = NP? (owner closing remark)

- (B) is a fixed statement about D_U.
- A proof of "P = NP ⇒ (B)" that uses P = NP only as "PH predicates are cheap" would also go through relative to TQBF, where P = NP holds. There (B) is false (T190 Cor 190.3).
- Such a proof is therefore impossible. Two options remain:
  - (i) prove (B) unconditionally, by a non-relativising argument;
  - (ii) a non-black-box use of P = NP: build H from the code or constants of the hypothetical SAT algorithm A, beyond its input/output behaviour.
- The corpus contains no mechanism for (ii).

## 6. Our algebraic laws in this frame

- Exact-One equations, the blow-up kernel, folding, (B)-substitution and the two-terminal relations are uniform local characterisations: Π_1-checkable consistency of local windows, the analogue of the Ramsey check.
- They characterise the explicit graph or tableau, whose size is 2^{Θ(n²)} (T188 (6), T191). They do not characterise any decision-equivalent object of size 2^{o(n²)}.
- A small H would need its own Erdős-type existence argument and a local characterisation. Neither exists in the corpus.

## 7. Verdict

- Developed states exist without their history (T_n is small and simple to describe).
- P = NP opens exactly the uniformly PH-characterised ones (Lemma 193.1).
- For D_U such a characterisation of size 2^{o(n²)} is (B). It cannot be obtained from P = NP used as a black box (§5). It needs a non-relativising unconditional proof or a non-black-box use of A.
- OPEN. No contradiction; P ≠ NP not claimed.

## 8. Independent review (Codex, 2026-12-01)

**Confirmed:** Lemma 193.1 (bounds made explicit), the E_x circularity, all of §5, and history-independence (conditional on Π).

**GAP accepted.** The step "D_U(x) = 1 ⟺ ∃H [Π ∧ D(H) = 1] is Σ_{k+1}", and the equivalence with T190 (B), additionally require that D(H) be decidable within the base class, with time ≤ 2^{o(n²)}, and that Π have uniform size and time bounds. Without that condition the equivalence is only the direction "(B) ⇒ access".
