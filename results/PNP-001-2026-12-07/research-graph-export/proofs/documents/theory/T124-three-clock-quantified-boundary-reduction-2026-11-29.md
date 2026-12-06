# T124 - Three-Clock Quantified Boundary Reduction (owner, 2026-11-29): lemma checked, obligation classified (Opus 5.5, 2026-11-29)

Owner round 2026-11-29, against Gemini's "no". Continues T123.

## 1. Three-clock lemma (owner; CORRECT)
Setting: D in DTIME(2^{n^3}) \ DTIME(2^{n^2}), which exists by the time hierarchy.
Assume x in D <=> EXISTS u FORALL j EXISTS v R(x,u,j,v) with |u|, |v| = 2^{O(n)}, |j| = n^3, and R computable in time 2^{O(n)}.
- Pad to length M = 2^n. All quantified objects and R are poly(M), so the padded language is in Sigma_3 P.
- P=NP gives Sigma_3 P = P, so D is in DTIME(2^{O(n)}), which is inside DTIME(2^{n^2}). Contradiction. So such a representation
  implies P != NP.
- Owner is right that the unknown exponent is harmless: (2^n)^c << 2^{n^2}. The cost-return lemma KR is not triggered.
- Owner is right that T_1 = Omega(T_3 / log T_3) does not follow from the hierarchy theorem. Hopcroft-Paul-Valiant
  (DTIME(t) in DSPACE(t / log t)) [R] shows information size and evaluation cost can differ.
- Form: upward translation by padding ("Sigma_k E is not in E => P != NP"), classical [R]. Novelty not claimed.

## 2. What the open decomposition is, exactly
The resource table says precisely: D is in Sigma_3 TIME(2^{O(n)}) = Sigma_3 E. So the open part is equivalent to
  (OBL-3C)  Sigma_3 E is not contained in DTIME(2^{n^2}),
and any D witnessing OBL-3C can be used (D in DTIME(2^{n^3}) is not needed: Sigma_3 E is in DTIME(2^{2^{O(n)}})).
Classification:
- OBL-3C => P != NP (sec. 1). The converse is NOT known.
- Book (1974) [R]: Sigma_k E = E <=> every tally set in Sigma_k P is in P. OBL-3C implies Sigma_3 E != E, i.e. a TALLY language in
  Sigma_3 P \ P. P != NP is not known to give a sparse/tally separation; e.g. NE = E is consistent with P != NP as far as known.
- So OBL-3C is a STRONGER target than P != NP. Under the owner rules it may be studied as an additional sufficient route; it does
  not replace target B.
- Relativisation: relative to A = TQBF, Sigma_3 E^A = E^A (both equal ESPACE). So OBL-3C fails relative to A; any proof is
  non-relativising.
- Route of construction: put a deterministically hard computation into Sigma_3 at 2^{O(n)} time. For D in DTIME(2^{n^3}) this is an
  alternation speed-up from time t to t^{O(1/n^2)} with 3 quantifier blocks. That is the extreme form of T27 Lemma S
  (DTIME(t) in Sigma_k TIME(t^eps), open). Known alternation trading gives only t^{1/k}-type exponents [R].

## 3. Where T118/T119/T122 enter (synthesis)
- The owner's decomposition (public u, private jobs j with witnesses v) is the Sigma_3 form of the [HC] public/private split
  (Thm 14.1). The difference: [HC] counts paths modulo p; here a FORALL replaces the count. That removes the counting obstacle
  (T50 B2, T118 sec. 3) at the cost of one extra quantifier block.
- T122 transcript lemma, transported: the FORALL j check over private jobs is cancellation-free. So the public state u must carry,
  per layout cut, at least the information that crosses the cut (log L + w >= W_min).
  Consequence: u = 2^{O(n)} bits is affordable only if the cut entropy of the 2^{n^3}-step computation across the job
  decomposition is 2^{O(n)}. For a computation that is hard for DTIME(2^{n^2}), the interface between job blocks is the
  configuration (2^{O(n)} bits if space is 2^{O(n)}). So the decomposition is information-feasible exactly for
  D in DTIME(2^{n^3}) cap DSPACE(2^{O(n)}) (configurations as boundary data, Savitch-style midpoint guessing).
- H124.1 (Savitch-type three clocks). For D in DSPACE(2^{O(n)}) (configurations of 2^{O(n)} bits), Savitch's midpoint recursion
  gives alternating time 2^{O(n)}, but with 2^{O(n)} = poly(M) quantifier ALTERNATIONS, not 3 (ESPACE = AE, alternating
  exponential time) [R]. So the obligation becomes a reduction of the alternation depth from poly(M) to 3 for some D in
  ESPACE \ DTIME(2^{n^2}). Since ESPACE is not in DTIME(2^{n^2}) (space/time hierarchy [R]), a depth reduction to ANY constant
  k for some such D proves OBL-kC and hence P != NP.
  This is the precise form of "compress the global dependencies, not the trajectory": PH vs PSPACE at the exponential scale
  (Sigma_k E vs ESPACE), i.e. a hard alternation-depth collapse, open and non-relativising.
- H124.2 (test, finite). For small circuits, the T119/T84 affine reduction (one z per AND gate, unique solution) turns the job
  predicate R into a quadratic system. Test: is the number of quantifier blocks needed to express "configuration at time t is
  C" (via midpoint recursion with affine-reduced step relations) reducible below log t blocks in exact small models (t <= 2^6)?
  Expected: no in the black-box model; record which algebraic structure (rank, affine dimension) would be required.

## 4. Status
Lemma: correct, classical in form. Open obligation: OBL-3C (equivalently: alternation-depth collapse for some hard ESPACE language,
H124.1). It is stronger than P != NP and non-relativising. No complete chain.

## Correction 2026-11-30 (T155 B2)
Sec. 3 / H124.1 sentence "ESPACE is not in DTIME(2^{n^2}) (space/time hierarchy [R])" is INVALID as an established fact: P = PSPACE would give ESPACE = E. Any D meeting the target lies in ESPACE (T155 B1), so existence of a usable D is part of the open obligation. Sec. 1 lemma unaffected. See T155-three-clock-sound-quantified-representation-2026-11-30.md.

## Addendum 2026-11-30 (T183 §23)
- The three-clock contradiction extends to nonconstant quantifier depth. Under P=NP, Σ_{k(n)}TIME(2^{Cn}) ⊆ DTIME(2^{O(n a^{k})}) (T183 Thm 183.29). So the diagonal clock 2^{nh(n)} is contradicted whenever a^{k(n)} = o(h(n)).
- The requirement is still non-relativizing (T183 Prop 183.30). It still implies DTIME(2^{nh/2}) ⊆ DSPACE(2^{O(n)}) (Lemma 183.31). Configuration-guessing certificates need k = Θ(h) (Lemma 183.32). OPEN.
