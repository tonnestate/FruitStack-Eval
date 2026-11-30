# T155 - Three-Clock Quantified Representation: sound form, explicit costs, smallest obligation (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), personally derived (owner order "Return to the original hypothesis", 2026-11-30). Not delegated.
Base: T124 (original hypothesis); T153 (fourth clock C4, Thm 3 prefix search); T119 (unique affine witnesses); T122 (cut information).
Computation: `T155/swap.py` (check A). Status labels as in the PNP-001 rules. No claim that P != NP is proved.

## 0. Setting (fixed)
- Clocks:
  - tau1 = 2^n, tau2 = 2^{n^2}, tau3 = 2^{n^3};
  - C4 = the uniform construction clock (T153), used only as a cost, never as a free resource.
- Target (T124): D in DTIME(2^{n^3}) \ DTIME(2^{n^2}) with
  - x in D <=> EXISTS u FORALL j EXISTS v R(x,u,j,v);
  - |u|, |v| <= 2^{O(n)}, |j| = O(n^3), T_R = 2^{O(n)}.
- Closing contradiction (T124 sec. 1): **PROVED**. If the representation exists, then P != NP.

## A. The canonical recursive construction is UNSOUND in the form EXISTS u FORALL j EXISTS v (PROVED + computed)
- Natural construction:
  - j = a root-to-leaf path in the midpoint recursion of the 2^{n^3}-step computation (n^3 bits, so |j| fits);
  - v = all midpoint configurations on that path (n^3 * 2^{O(n)} bits, so |v| fits);
  - R = local step checks.
- Failing line: `EXISTS M FORALL b in {L,R} Reach_b` is replaced by `FORALL b EXISTS M Reach_b` (v is chosen per j).
  - For b = R the witness M' is no longer tied to the start configuration.
  - Exact effect: Flat(C,C',2t) = [EXISTS M Flat(C,M,t)] AND [EXISTS M' Flat(M',C',t)]. Hence Flat(s,a,T) holds for every a in the image of f.
- Computation (`swap.py`, random functional graphs, 50 instances each):

| States N | T | Accepted targets (true: 1) | False accepts |
|---|---|---|---|
| 16 | 2^3 | 10.3 | 9.3 |
| 32 | 2^4 | 20.6 | 19.6 |
| 64 | 2^5 | 41.5 | 40.5 |
| 128 | 2^6 | 80.9 | 79.9 |

  - Law: the false-accept count grows like |image(f)| ≈ (1 − 1/e)·N.
  - Proof (general): induction on t, since Flat(C,C',t) = [C has out-degree] AND [C' in image].
- Consequence: the per-j witness v must not carry consistency. Consistency must be FORCED by u (Lemma C).

## B. Space is forced; T124 §3 corrected (PROVED)
- B1. Sigma_k TIME(2^{O(n)}) ⊆ DSPACE(2^{O(n)}): enumerate u, j, v and evaluate R. Hence **any D satisfying the target lies in ESPACE**. A D taken arbitrarily from the time hierarchy (space up to 2^{n^3}) cannot be used.
- B2. **Correction of T124 §3 / H124.1.** The sentence "ESPACE is not in DTIME(2^{n^2}) (space/time hierarchy)" is INVALID as an established fact.
  - Proof: if P = PSPACE, padding gives ESPACE = E ⊆ DTIME(2^{n^2}). So ESPACE ⊄ DTIME(2^{n^2}) implies P != PSPACE, which is open.
  - Downstream: the existence of a usable D (ESPACE \ DTIME(2^{n^2})) is itself part of the open obligation, not a hierarchy fact. The closing contradiction is unaffected.
- B3. The best explicit alternation depth for D in DTISP(2^{n^3}, 2^{an}) at time 2^{O(n)} (PROVED):
  - b-ary checkpoint recursion with branching b = 2^n gives depth k = ceil(log tau3 / log b) = n^2 = log tau2;
  - time per level b·2^{an}·poly = 2^{O(n)};
  - so D ∈ Sigma_{2n^2} TIME(2^{O(n)}).
  - Law (three clocks): the required depth equals log_{tau1} tau3 = n^2 = log tau2.
  - Lowering the depth to a constant requires per-level branching 2^{n^3/k}, which is the third clock.

## C. The SOUND form of the hypothesis (PROVED)
- **Lemma C1 (single-valued projection ⇒ Σ3; PROVED).** Let D ∈ DTISP(2^{n^3}, 2^{an}) on a one-tape machine with tableau cells (t,p).
  - Assumptions:
    - for every x there is u_x with |u_x| ≤ 2^{O(n)};
    - there is a relation W(u,(t,p),σ,w), decidable in time 2^{O(n)} with |w| ≤ 2^{O(n)}, which is **single-valued**: for each (u,(t,p)) at most one σ has a witness;
    - for u = u_x, exactly the true cell symbol σ = Tab_x(t,p) has a witness.
  - Then D ∈ Sigma_3 TIME(2^{O(n)}) with **|j| = n^3 + O(n)**:
    - ∃u: the implicit representation;
    - ∀j = (t,p): the window index;
    - ∃v = (σ_{t,p-1}, σ_{t,p}, σ_{t,p+1}, σ_{t+1,p} plus their witnesses w).
  - R checks:
    - the four witnesses;
    - the transition window δ;
    - the initial row against x for t = 0;
    - the accept state for t = T.
  - Soundness: single-valuedness defines one function F_u(t,p). The window checks for all j make F_u a legal computation from the input row; by induction on t it is the true tableau. This repairs A: consistency comes from u, not from v.
  - Completeness: take u = u_x.
  - Time: 4 witness checks + O(1), so 2^{O(n)} (first clock).
- **Cor C2.** If projection is deterministic (W = evaluate a circuit u of size 2^{O(n)}), then Σ2 suffices (no ∃v). This is the Karp–Lipton–Meyer pattern at the exponential scale.
- Explicit cost table (C1):

| Quantity | Size | Clock |
|---|---|---|
| u (implicit representation) | 2^{O(n)} | tau1^{O(1)} |
| range of j | 2^{n^3 + O(n)} | tau3 (quantifier range only, never enumerated) |
| v (4 values + witnesses) | 2^{O(n)} | tau1^{O(1)} |
| T_R | 2^{O(n)} | tau1^{O(1)} |
| explicit construction of u (run D) | 2^{n^3 + O(n)} | tau3 = C3 |
| construction of u under P = NP (T153 Thm 3, prefix search on the coNP predicate "u valid") | 2^{O(n)} | collapses C4 to tau1 ⇒ contradiction with tau2 |

## D. The smallest remaining obligation (classified)
- **OBL-155 (four-clock separation, single-valued access).**
  - Statement: there exists D ∈ DTISP(2^{n^3}, 2^{O(n)}) \ DTIME(2^{n^2}) whose tableau has, for every x, an implicit representation u_x of size 2^{O(n)} with single-valued NP-access in time 2^{O(n)}.
  - In clock terms: structure clock C1 = tau1^{O(1)}, while construction clock C4 ≥ tau2.
- Chain (each arrow PROVED here or in T124):
  - OBL-155(circuit form) ⇒ OBL-155 ⇒ D ∈ Σ3E \ DTIME(2^{n^2}) ⇒ OBL-3C ⇒ P != NP.
- Status of OBL-155: OPEN.
  - It implies ESPACE ⊄ DTIME(2^{n^2}) (B2) and Σ3E ≠ E (Book: a tally set in Σ3P \ P). So it is at least as strong as OBL-3C and is a sufficient route, not known to be necessary.
- Non-relativizing component (validity check, not a reason to stop): relative to A = TQBF, OBL-155^A is false, since otherwise D^A ∈ Σ3E^A = E^A. Hence a proof must use the concrete structure of D.
  - That structure is **ours to choose**: D only needs to be in ESPACE \ DTIME(2^{n^2}).
- **Prop D1 (where algebraic compression breaks; PROVED).** Suppose the jump maps J_i = Δ^{(2^i)} on configurations have circuits of size ≤ s and are obtained by composition J_{i+1} = J_i ∘ J_i. Composition doubles the size, so keeping size s needs a minimization step: given a circuit of size 2s, find an equivalent one of size s.
  - Uniform algorithm: n^3 squarings, each with one minimization. So C4 ≤ n^3 · Time_min(2s → s) + poly(s).
  - Hence any D satisfying OBL-155 through jump circuits forces: minimizing circuits of size 2^{O(n)} given as circuits cannot be done in time 2^{n^2}/n^3.
    - This is circuit minimization for circuit-given inputs (Σ2-type), not Search-MCSP on truth tables.
    - Under P = NP it is easy, consistent with the closing contradiction.
  - Algebraically closed jumps (e.g. affine Δ, or every iterate of bounded degree) are uniformly squarable without minimization. Then D ∈ E, which contradicts hardness. **So T119-type closure cannot be the mechanism; the compression must be non-compositional.**

## E. Status
- A: PROVED (unsoundness of the flattened recursion; computed).
- B1, B3, C1, C2, D1: PROVED.
- B2: PROVED (correction of T124 §3).
- OBL-155: OPEN, non-relativizing, stronger than or equal to OBL-3C.
- No complete chain to P != NP. P != NP is NOT claimed.

## Corrections 2026-11-30 (T156)
- Table row "explicit construction of u (run D)": withdrawn; running D gives the history, not a compact u (T156 Corr. A).
- Table row "coNP predicate u valid": correct only for deterministic projection; witnessed projection gives Pi_2^P after padding (T156 Corr. B).
- D1 "compression must be non-compositional": too strong; replaced by T156 Thm 156.1 (recursion-compatible block sharing is uniformly constructible).
