# T75 — OFA-001: literature composition of Observational Factor Algebra (2026-11-28)

Status: CLAIMED (Claude family), PI-verified (`verify-T75/ofa_literature.py`, all sections pass; exact arithmetic mod prime/ints). Sources and what they prove: `literature/sources/ofa001/NOTES.md`.
Retrieved: Kohlas 2017, GRS 2000 (OCR, statements only), Lovasz 2004, FLS 2004, KMW 2017, Marusic-Worrell 2015, FAQ 2016. NOT retrieved: Kohlas-Wilson 2008 (paywall), the truncated factorized-representations source.
**Bottom line: OFA contains no new mathematics beyond a re-assembly of known results (see §7); no PNP-001 obligation is discharged or reduced.**

## 1. Valuation algebras (Kohlas 2017 §7, §11)
Axioms: commutative semigroup with unit, eps_x(eps_x(phi)psi)=eps_x(phi)eps_x(psi) (Shenoy-Shafer), eps_x(1)=1, support. Sum-product factors over finite domains with combination = pointwise product on the union of variables and
extraction = summation over the dropped variables satisfy them. Local computation (Markov/hypertree propagation) projects the combination without forming the joint domain.
Relation to OFA: T74 Lemma 3 (pointwise product compatible only with coordinate ideals) is the statement that congruences of the FULL sum-product algebra relative to combination are trivial for domain-level quotients: any
nontrivial exact quotient must be taken relative to a restricted set of admissible contexts. Quotient-by-congruence (Kohlas §3) = T74's F/O^perp when O is the restricted context family. Established (Kohlas); T74's version is the finite-field instance.
Not used: Kohlas-Wilson semiring-induced algebras (unretrieved).

## 2. Abstract interpretation (GRS 2000)
Backward completeness of abstraction alpha for f: alpha f = alpha f alpha. For the linear abstraction F -> F/O^perp and a linear T this is exactly T(O^perp) in O'^perp = T*(O') in O (T74 Prop 1). The complete shell (least refinement) of the output
space along a family of maps is the reduced product with R_f(B) and, as absolute shell, an iteration to a fixpoint (GRS); for linear T it is the backward closure O* = sum_k (T*)^k O_out.
**Verified (A):** O* is complete, least among complete O' containing O_out, and stabilises in <= n steps (30 random families incl. rank-deficient ones). GRS fixpoint-completeness caveat: for merely monotone (nonlinear: MIN/MAX) maps least shells may not exist; this is where OFA ends.
Also already in the stock: T38 O1-O5: observable space V_F = span{F o delta_w} = smallest subspace containing F and closed under Koopman K_a (this IS the backward closure). **T74 Prop 1 is therefore known twice (GRS, T38); no novelty.**

## 3. Multiplicity tree automata (KMW 2017, MW 2015)
Transitions mu_sigma: V^k -> V multilinear. f recognised with dim n iff Hankel matrix has finite rank; minimal dim = rank(Hankel) = rank(F.B) with F = reachable space (forward closure), B = observable space = stabilising chain {mu(c)gamma}.
**Verified (B):** 4-dimensional automaton with an unreachable and an unobservable coordinate: dim R = 3, dim B = 3, rank(F.B) = 2 = rank of the Hankel matrix (40 trees x 300 contexts). 
**[CORRECTED (Codex audit 2026-11-28): the reachable-relative condition B(O_X^⊥,⟨R_Y⟩)⊆O_Z^⊥ is SUFFICIENT for the compressed step to be well defined, not necessary and not "the right (exact) condition"; see block C75.]** **Correction to T74 Prop 2 (strengthening):** the observation space of a bilinear/multilinear step must be closed only against the REACHABLE factors R_Y, not all of F_Y: the right condition is B(O_X^perp, <R_Y>) in O_Z^perp (and symmetric). T74's total-F_Y condition is sufficient but, for actual computations, far too strong.
**Verified (B2):** with the other factor confined to constants, all 64 sampled subspaces of F_5^3 satisfy the relative condition, versus only 8 under total F_Y (= coordinate ideals, T74 Lemma 3). So the Hadamard "impossibility" of T74 is an impossibility for total factor spaces only; compression comes from small reachable spaces.
**Verified (C):** reachable space of quadratic columns {1, i, C(i,2)} under two products has dimension 7 for N = 12, 40, 200: the dimension is independent of the number of states. This is the structural reason the RustedDuck moments work (reachable polynomial space), refining T74 §4.
Complexity (KMW/MW, quoted): minimisation O(|A|^2 r) under unit-cost arithmetic over Q; the decision version and equivalence are logspace equivalent to polynomial identity testing; bounds do not carry to semirings (NFA minimisation PSPACE-complete). Hence T74's open item "efficient construction of small O" is resolved for multilinear steps over Q in the unit-cost model and is PIT-hard in the bit model.
**Arithmetic vs bit (F):** a 1-dimensional automaton with mu(x,y)=2xy and a DAG of h nodes has a value of > 2^h bits (10588 bits at h = 12, tree size 8191): dimension 1, arithmetic cost h, bit cost exponential. Compressed OFA factors need modular/randomised evaluation or coefficient-size accounting.
DAG vs tree (MW 2015): smallest counterexample TREE may be exponential in the automaton size while DAG counterexamples are polynomial: formally analogous to our tree-unfolding vs shared-DAG accounting (T72 §3, T73 path lemma) but no result transfers.

## 4. Graph connection algebras (Lovasz 2004, FLS 2004)
M(k,G) = N^T A N, rank <= |V|^k; for twin-free weighted G: rank = number of Aut(G)-orbits on ordered k-tuples (Thm 2.2); twins quotient preserves hom counts. In OFA terms: F_X = functions on maps [k] -> V(G), observation space spanned by the hom_phi vectors;
automorphism-induced compression of the state space is exact and sharp.
**Verified (D):** C5: connection ranks 1 and 3 for k=1,2 (= orbit counts of D5; columns from all k-labelled graphs with <=2 unlabelled nodes); an asymmetric weighted K4 reaches rank 2, 8, 16 for 0,1,2 unlabelled nodes (bound |V|^2 = 16; equality needs all F, Lovasz). Established in the source; check only confirms ours.
FLS: reflection positivity + exponential rank-connectivity characterise hom functions: the rank-connectivity growth is the OFA dimension of the composed (glued) factors. Relevance to OFA: gives a necessary/sufficient characterisation when a combinatorial parameter is a finite-dimensional OFA composition; not used further.

## 5. FAQ / InsideOut (Abo Khamis-Ngo-Rudra)
SumProd queries evaluate by variable elimination in O~(N^{faqw(sigma)}); all orderings give the same value for SumProd. Mixed aggregates (sum/max, exist/forall) are valid only for semantically equivalent orderings EVO(phi); optimal order NP-hard, approximations known.
**Verified (E):** chain SumProd gives equal values for three orders with max intermediate table 9 vs 27; swapping sum/max changes the value (18 vs 12). OFA reading: variable elimination = the linear T = sum_y with T* o = o (x) 1; the compression of intermediate tables to the observation space is what the width faqw bounds when O is the separator space. MIN/MAX/forall are outside the linear OFA: no dual, order matters (EVO) — consistent with RustedDuck's refusal to infer MIN/MAX.

## 6. Where OFA fails (collected)
Semirings without subtraction/duals (MIN/MAX, (min,+), Boolean): no quotient by O^perp; minimality can be PSPACE-hard (NFA). Z: O^perp perp may exceed O (saturation). Bit model: coefficient growth (F); minimal-O is PIT-hard. Checked i64/i128 arithmetic and SQL NULL: not linear, need explicit guards.
Total factor spaces: Hadamard compatible only with coordinate ideals (T74 L3). Fixpoint completeness for monotone nonlinear maps: least shells need not exist (GRS).

## 7. Novelty and status register
ESTABLISHED (known): Prop 1 (GRS backward completeness; T38 Koopman closure; KMW observable space), minimal dim = Hankel rank (Fliess/Carlyle-Paz/Berstel-Reutenauer/KMW), connection rank = orbit count (Lovasz), variable elimination (FAQ/Kohlas).
**[CORRECTED: "reachable-relative form" is a sufficient criterion only; see block C75.]** NEW (modest, verified here): the reachable-relative form of T74 Prop 2 stated for finite-dimensional compressed factors and the explicit observation that T74 L3 concerns total spaces only (B2); the independence of the quadratic-column reachable dimension from N (C) as an instance. Both are corollaries of the cited theory; novelty NOT claimed.
CONJECTURAL / OPEN: a common OFA axiomatisation over semirings; a transfer of the PIT-equivalence to our uniform decision problems; any link to MMW merge formula sizes.
SUPERSEDED (not refuted as a theorem): T74 Prop 2 with total F_Y as the working criterion (sufficient, too strong in practice; replaced by the reachable-relative form). No claim of T74 was found false; T74 Prop 1 is known, as T74 already said.
## 8. Obligations
OBL-UNIFORM-QE, OBL-R10-CJW-BRIDGE, OBL-W-C, OBL-W-FG, OBL-READJUDICATE: NOT discharged, NOT reduced, no new implication proved. T38/T52/T66/T73 are consistent with OFA as special cases/instances (T38 = backward closure; T52/T48 elimination = linear/functional T; T66 composition = chaining of compatible maps) but OFA adds no bound.
The only structural analogies (DAG vs tree counterexamples; PIT equivalence of minimisation) are analogies; nothing is transferred. Not counted as progress.

## CORRECTIONS (Codex audit 2026-11-28) — block C75
(D) The "reachable-relative" criterion (observation space of a bilinear/multilinear step closed against the REACHABLE factors R_Y only: B(O_X^⊥,⟨R_Y⟩)⊆O_Z^⊥ and symmetric) is a SUFFICIENT condition: if it holds the step descends to the compressed spaces. It is not shown necessary: a step can descend to compressed spaces for other reasons (e.g. the reachable set R_Y is not a subspace and ⟨R_Y⟩ overestimates; the action may factor through a different quotient). Every sentence of T75 reading "the right condition", "exact" or "iff" for this criterion is to be read as "sufficient". T74's total-F_Y condition remains sufficient and stronger. Status: CONDITIONAL (sufficient criterion; proof is the cited literature, author-read only).
