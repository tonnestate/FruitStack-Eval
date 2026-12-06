# T216 — Interface separator witness (interpolant) for positive 1-in-3 (2026-12-01)

**Source.** Owner message of 2026-12-01 (T38 observable spaces, T66, proofbook 17924/17919, external residual search of 29 Nov).

**Worked by** Claude (Opus 5.5). No script: the statements are short proofs. Literature in §3 is from memory and NOT REVIEWED.

## 1. Owner claims (PROVED)

- **Split.** SAT(S ∧ E) ⟺ ∃k: L(k) ∧ R(k), where L = π_k S and R = π_k E.
- **Separator.** S ∧ E is UNSAT ⟺ π_kS ∩ π_kE = ∅ ⟺ some h has h = 0 on π_kS and h = 1 on π_kE (Craig interpolant on the interface). h = 1_{π_kE} always works, so existence is trivial and **size is the only question**.
- **CEGIS bound.**
  - Write h = ⊕_{j≤d} a_j m_j. A counterexample k (S(k,y) with h(k) = 1, or E(k,z) with h(k) = 0) violates the current a. Its equation is therefore not implied by the previous ones, and the affine solution space loses ≥ 1 dimension or becomes empty.
  - So there are ≤ d + 1 rounds: either a separator in span{m_j} is found, or the empty space proves that the basis does not contain one.
- **Counterexample search.** Each search is an NP query. The loop is poly(d) with an NP oracle, so poly(n, d) under P = NP. Unconditionally the oracle calls remain; this is the CEGIS pattern of T207.
- **Floor law (T215) as a separator.** h(k) = [⌊U_R(k)⌋ ≥ 1] works when ⌊U_L⌋⌊U_R⌋ = 0 for every k.

## 2. Size parameters (PROVED)

- d ≤ 2^w for interface width w. Every balanced cut of an expander-type instance has w = Θ(N), the parameter of T209/T210/T215.
- **Under P = NP**, h(k) = ∃z E(k,z) has poly-size circuits for every split. Separator size can therefore not contradict P = NP unless a general circuit lower bound for an NP predicate is proved, which is at least as hard as P ≠ NP.

## 3. Ported bounds (NOT REVIEWED, from memory)

- **Monotone separators: exponential bound exists.** Clique–colouring:
  - interface = the edges of a graph;
  - S = "has a k-clique", E = "is (k−1)-colourable".
  - Every monotone separator needs exponential monotone circuits (Razborov 1985; Alon–Boppana). Via monotone feasible interpolation this gives exponential lower bounds for resolution and cutting planes (Krajíček 1997; Pudlák 1997).
  - This is a genuine separator lower bound, and it comes from the colour system.
- **General separators: small.** Tardos's function (Lovász θ) is computable in polynomial time and separates the same pair. The exponential bound holds only for the monotone model.
- **Interpolation barrier.** Small interpolants in general would give NP ∩ coNP ⊆ P/poly (Mundici). For strong systems, feasible interpolation fails under cryptographic assumptions (Krajíček–Pudlák; Bonet–Pitassi–Raz).

## 4. Verdict

- The external separator is a correct witness type that uses only the interface, and CEGIS constructs it in ≤ d + 1 rounds.
- The colour system supplies the one known exponential separator bound, the monotone one for clique–colouring. Tardos shows it does not carry over to general separators: monotone ≠ general, which is the same per-model gap as everywhere else.
- **For D_U.** Its interface separators are poly-size under P = NP (§2), and the hierarchy then forces large d only in the P = NP world (T207 pattern).
- OPEN; P ≠ NP not claimed.
