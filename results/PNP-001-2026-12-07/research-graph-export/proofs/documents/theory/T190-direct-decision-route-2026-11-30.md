# T190 — Direct algorithmic decision of D_U under P = NP without a global certificate obligation (2026-11-30)

Owner orders (2026-11-30): "Direkte algebraische Entscheidung ohne globale Zertifikatspflicht" and the follow-up on the direct decision route. Worked by Claude (Opus 5.5). Recorded separately for independent review; manuscript v0.92 is unchanged; 40A is not touched. No new obligation is introduced; §3 only classifies routes.

## 1. Where the certificate form entered (owner Q1/Q2)

- T155 §C introduced Lemma C1 (Σ_3: ∃u ∀j ∃v, |u| = 2^{O(n)}). It was explicitly labelled "a sufficient route" (T155 l. 86).
- T183 §§ 25–28 and T187.1 used Σ_2 inductive certificates, also as sufficient routes.
- T188 §7 and T189 §5.7 called the existence of a compact invariant "the missing step". Strictly, that was only shown to be missing *for the certificate route*.

The owner's point is correct: the diagonal contradiction needs only P = NP ⇒ D_U ∈ DTIME(2^{o(n²)}), by any algorithm. §3 settles how much generality the certificate form loses.

## 2. Classification of the proved bounds (owner Q1/Q2, Q8)

| Result | Applies to |
|---|---|
| T185 (q).1 (relation count/size) | explicit boundary tables only |
| T185 (q).2 (b + log K) | explicit tables, oracle-free |
| T188 (1b) (interface tuple ≥ 2^{n³−O(n)} bits) | explicit interface tuples only |
| T188 (3) parity: all blocks essential | explicit restriction chains / resolution-type refutations only |
| T183 Lemma 183.10 (2^{n²}/poly sensitive wires) | explicit supports / transversals only |
| T186 Lemma K | linear-recurrence representations only (both worlds) |
| T186 §3 generalisation, T187 §1 simulation | oracle-free explicit algorithms (= the time hierarchy) |
| T187.1, T189 §4 | sufficient certificate mechanisms, no exclusion |
| T184 (M0–M7), T186 §1, T187 §2 | exact, world-independent laws, no exclusion |

**Bounds that hold for adaptive algorithms A^{Σ_k} (PROVED; these are the only ones).**
- (a) Non-trivial oracle use. Replacing the oracle by brute force over witnesses of length w gives time t·2^{O(w)}. So if A runs in t = 2^{o(n²)}, its queries must use witnesses (quantified strings) of length w ≥ ε·n² infinitely often. Otherwise D_U ∈ DTIME(2^{o(n²)}) unconditionally, which is false.
  - Time-address queries ("∃ t ∈ [0, T_2)", n² bits) meet this requirement. So (a) is no obstruction to address-search algorithms such as T188 (4).
- (b) Non-relativisation of the correctness proof (§3, Cor 190.2).
- No other result of T184–T189 excludes an adaptive decision route.

## 3. Equivalence of the direct (black-box) route with exponential-scale PH membership (owner Q7, Q9)

"Black-box use of P = NP" means: the decision algorithm uses a hypothetical polynomial-time algorithm for some fixed PH level only as an input/output subroutine. Its running time and correctness are argued for every such subroutine.

**Lemma 190.1 (PROVED, standard).** For time-constructible t(n) ≥ n and fixed k:
- (i) DTIME^{Σ_k P}(t), with queries of length ≤ t, is contained in Σ_{k+1}TIME(poly t) ∩ Π_{k+1}TIME(poly t). The proof guesses the oracle answers, gives witnesses for the YES answers and checks the NO answers universally; this is the P^{Σ_k} ⊆ Σ_{k+1} ∩ Π_{k+1} argument, padded.
- (ii) Conversely, Σ_{k+1}TIME(t) ⊆ DTIME^{Σ_k P}(poly t). That is a single query after padding.
- (iii) Under P = NP, with PH = P and padding, Σ_kTIME(t) ⊆ DTIME(t^{c_k}). The unknown c_k is harmless at the scale 2^{o(n²)}, because (2^{o(n²)})^{c} = 2^{o(n²)}.

**Theorem 190.2 (characterisation; PROVED).** The following are equivalent:
- (A) There is a black-box algorithm that, under P = NP, decides D_U in time 2^{o(n²)}.
- (B) D_U ∈ Σ_kTIME(2^{o(n²)}) for some fixed k, unconditionally.

Proof.
- (B ⇒ A): Lemma 190.1 (ii)/(iii).
- (A ⇒ B): the black-box algorithm with a Σ_{k−1}-oracle replacing the subroutine runs in time 2^{o(n²)}. Its query lengths are bounded by its running time, and Lemma 190.1 (i) applies. Since the argument must hold for every subroutine, it holds for the oracle.

**Consequences.**
- OBL-Ω in its certificate form (T155 C1: Σ_3, |u| = 2^{O(n)}; or the 2^{o(n²)} variant (o)) is a **special case of (B)** with k = 3 and a fixed shape. It is therefore sufficient but not necessary.
- The necessary and sufficient condition for every black-box direct route is (B), for *some* k, with *any* shape of the computation.
- So the certificate form loses only (1) the fixed alternation level and (2) the single-valued/inductive shape. It does not lose the requirement that D_U lie in the exponential-scale PH at time 2^{o(n²)}.
- (B) for some fixed k is equivalent, given P = NP, to the original goal. This is not a new obligation: it is Lemma 190.1 applied to the goal itself.

**Corollary 190.3 (relativisation; PROVED).** (B) is false relative to A = TQBF:
- P^A = NP^A gives Σ_k^A TIME(t) ⊆ DTIME^A(poly t);
- the time hierarchy relativises: D_U^A ∉ DTIME^A(2^{o(n²)}).

So every proof of (B) for D_U must be non-relativising. This agrees with T183 §15 / T154. Our proved laws (exact graph substitutions, kernel identities, counting) are statements about explicit finite structures. They are not by themselves non-relativising arguments about D_U.

**Non-black-box routes** use properties of a P = NP algorithm beyond input/output, for example its code length or its own circuit structure. They are not covered by Theorem 190.2. No such route is present in the corpus. The corpus contains no law that would produce one.

## 4. Escalating graph with local SAT/PH decisions (owner Q3–Q6)

- **Q3 (control only by local SAT/PH decisions, without a compact global boundary operator):**
  - Yes as a model. EGC-001 with oracle events is DTIME^{Σ_k}, by the T187 §1 simulation with oracle steps.
  - No explicit boundary operator is required; the boundary information is implicit in the query answers.
  - Whether such a graph decides D_U within 2^{o(n²)} is exactly (B).
- **Q4 (substitution laws as decision operations):** yes, each (B)-substitution, folding step or total expansion is an exact, decision-preserving operation (T187 §2, T189 §2).
  - On the tableau of D_U they reduce nothing: time cuts have width S, there are no bridges or 2-cuts, and the parity family has no redundant blocks (T188 (6)).
  - Their application points in the uniform tableau are found in poly(n), because the structure is x-independent except for the input cells. Their effect is nil, so they do not shorten the computation.
- **Q5 (global correctness without reconstructing intermediate states):** yes, in principle.
  - Correctness of an adaptive oracle algorithm is a proof about the algorithm: each query is an exact statement and the combination is deterministic. Witnesses and intermediate states are never materialised.
  - The constraint is that each query must speak about D_U's computation through objects of size 2^{o(n²)}.
  - A query "the configuration at time t has property P" is not an NP question at that scale. Its witness (the trace up to t) has length t·S.
  - So queries can refer to the computation only via short objects: the step circuit, the program of M_i, address bits, and implicit descriptions. That is the content of (B).
- **Q6 (number, size and total cost of queries ≤ 2^{o(n²)}):** this is not derivable from our laws, because no law shortens the computation (Q4). It is equivalent to (B).
- **Q7 (what drops when only deciding):**
  - Explicit boundary width, tensor rank, explicit representation size, full reconstruction of witnesses or traces, linear closure: all of these drop (classification in §2).
  - What remains: total query length and number of queries 2^{o(n²)}, quantified witnesses of length ≥ εn² infinitely often (§2 (a)), and a non-relativising correctness proof (Cor 190.3).

## 5. Verdict

- The direct route is strictly more general than the certificate form of OBL-Ω in shape and alternation level.
- For black-box use of P = NP it is equivalent to (B): D_U ∈ Σ_kTIME(2^{o(n²)}) for some fixed k, which must be proved non-relativisingly.
- Only explicit, linear and oracle-free bounds have been proved. None of them excludes the direct route.
- No law in the corpus provides (B). Under P = NP, the diagonal time is not undercut directly; the missing step is (B) via the direct route.
- No contradiction; P ≠ NP not claimed.

## 6. Addendum: chronological age vs semantic progress (owner remark, 2026-11-30)

Checked (PROVED, elementary):
- H(t) = log_2 |S_t| is non-increasing along monotone restrictions. ΔH = 0 iff the restriction is redundant (T188 (3)).
- Equal boundary relations make components interchangeable regardless of their age (T187 §2, (B)-substitution).
- min_c E_G(c) = 0 ⟺ G is 3-colourable.
- References, as background only (not used as premises): Aaronson 2005 (a conjecture), Landauer 1961, Bennett 1973, Barahona 1982.

Exact check: `checks/T188/entropy.py` → `entropy.out`, on the parity restriction chain (T188 (3)) with L = 3, 6, 10.
- Every step block lowers H by **exactly 1 bit**. In the accept-consistent case the final block is redundant (ΔH = 0); in the reject case the final block empties S (ΔH = −∞).
- So in D_U's explicit boundary, semantic progress equals chronological age for the parity family. Every one of the 2^{n²}/poly accumulator steps carries one bit (consistent with Lemma 183.10).

Limits (PROVED):
- (a) The entropy budget gives no step bound below |A|: a non-redundant step can lower H by as little as log_2(|S|/(|S|−1)).
- (b) H depends on the representation (the choice of A). A smaller drop rate per block is possible only with implicit boundaries, i.e. T190 (B).
- (c) Measuring progress directly under P = NP:
  - deciding "ΔH ≠ 0" for an explicit S_t is an NP question (T188 (4));
  - exact H is a counting quantity (FP = #P is not assumed);
  - approximate counting (Stockmeyer, available under P = NP) resolves H only to ±log(1+ε). It cannot detect individual steps with ΔH < ε.
- So semantic time-invariance is real (the (B)-substitution law). It does not shorten D_U's explicit chain. Skipping chronological age requires an implicit representation, which is (B) of §3. No contradiction.

> Review note (2026-11-30): see T189 §6 for the independent review and accepted corrections.

## 7. Review fix (Codex GAP on Theorem 190.2)

Precise definition: a black-box route is a proof that D_U ∈ DTIME^{O_k}(t) for a fixed Σ_k-complete oracle O_k (Σ_kSAT) and a time-constructible t = 2^{o(n²)}, with query lengths ≤ t. Under P = NP we have O_k ∈ P.

With this definition, (A) ⇔ (B) is Lemma 190.1 (i)/(ii): DTIME^{Σ_kSAT}(t) ⊆ Σ_{k+1}TIME(poly t), and conversely Σ_{k+1}TIME(t) ⊆ DTIME^{Σ_kSAT}(poly t). Lemma 190.1 and Cor 190.3 were CONFIRMED by the review.
