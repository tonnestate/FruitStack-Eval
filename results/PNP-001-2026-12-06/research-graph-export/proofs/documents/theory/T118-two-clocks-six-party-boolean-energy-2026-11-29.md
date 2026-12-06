# T118 - OpenAI two-clock diagonal and the six-party motif: Boolean (cancellation-free) energy bound, pairing obstruction (Opus 5.5, 2026-11-29)

Sources (read in the original, pdftotext, 2026-11-29):
- [EG] "Euclidean geometry in the asymptotic spectrum of tensors", openai/math preprints, 2026-11-24, sec. 12 (Thm 12.1, Lemma 12.2,
  sec. 12.1, pp. 59-62).
- [HC] "Circuit lower bounds for Hamiltonian cycle and the permanent", same repo, 2026-11-24, sec. 12, 14, 15
  (Thm 12.1 Exact batches, Thm 12.2, Thm 14.1 Clock gap, proof in sec. 15).
Not human-checked (per the repo). Novelty of the results below is NOT claimed.
Check script: checks/T118_six_party_boolean_energy_check.py (exact rationals, passed).

## 1. Owner's description checked against the source
- [EG] Lemma 12.2: demand masses r = 1/3 (AB) and 1 (CD). The effective supply coefficients are 1/2, 1/4, 5/6, 1 for
  (AC,BC), (AM,BN), (CM,CN), (DM,DN); divided by 31/16 they give masses of total 4/3 = 1+r per group.
  This gives (12.3) with H = 31/16. A layout saves because H'/2 < 1. [check: masses, group totals 4/3 exact]
  Theorem 12.1 holds over an arbitrary field, with poly(M) outer indices alpha.
- [HC] Thm 14.1: T- = floor(R n^{1-b}), T+ = ceil(R n^{1+b}), private jobs of <= n^{1/2} bits and n^20 steps.
  Sec. 15: Z(D) = 1 + #E(D) = 1 + Z(D) in F_p. Owner's description correct.
  Correction of detail: in [HC] the compressor does NOT compress the hypothesised network B. It compresses the EVALUATOR's
  public simulation (Thm 14.1(2): "the port identities reduce the number of bits that must be guessed and checked jointly").
  B is hypothesised directly at volume k n^{1+delta} (Thm 12.1 Exact batches).
- U*_n is a clocked universal GapP function ([HC] sec. 12.1). The evaluator E counts all wire assignments of B modulo p.

## 2. Boolean energy bound (owner's result; verified exactly)
Setting: an identity W_D(b) = sum_{alpha <= L} (network of local maps on W_S(c_alpha)) over the Boolean semiring
(cancellation-free = every summand's support lies in the support of W_D, the diagonal).
- Cut constraints. Cut {A} meets only G1 edges AC, AM; cut {B,C,N} | {A,M,D} meets only G1 edges AC, CM, DN and both demands.
  So a+b >= B and a+c+d >= 2B use G1 only, and symmetrically for G2. The four constraints decouple by group.
- Why one summand must satisfy all cuts (the cancellation-free step). Some summand covers >= 2^{2B}/L diagonal points. Its support,
  a partial permutation, has flattening rank (Boolean and over any field) >= 2^{2B}/L across a 2-demand cut, >= 2^B/L across
  a 1-demand cut. Hence ONE c_alpha satisfies all cuts minus l = log2 L.
  Over a field this fails: rank subadditivity only gives for EACH cut SOME summand. Different summands can serve different cuts.
  This is the exact arithmetic/Boolean difference inside [EG]. The cut inequalities themselves hold over every field.
- Exact optimum per group: min 31a^2/8 + 31b^2/4 + 93c^2/40 + 31d^2/16 s.t. a+b >= r1, a+c+d >= r2.
  Multipliers mu = (93 r2 - 62 r1)/48, lambda = (31 r1 - 4 mu)/6. At r = (B, 2B): (a,b,c,d) = B(7/9, 2/9, 5/9, 2/3), E_G = 155/36 B^2.
  E_S/E_D = 155/72 > 2, so no layout saving. With l = log2 L: E_G = (1240 B^2 - 1736 B l + 775 l^2)/288, valid for l <= 248B/341.
  This is >= 155/36 (B - 0.7 l)^2 (owner's bound holds; the exact l^2 coefficient is 0.625 instead of 0.49).
- Matching routing (single summand, exact). AB: A-C-B 7/9 B, A-M-D-N-B 1/6 B, A-M-C-N-B 1/18 B; CD: C-M-D 1/2 B, C-N-D 1/2 B.
  Edge loads equal the optimal widths; all 31 cuts hold. So 155/72 is exact for this motif.
- Weight-independent form. With b = (B, 3B): the cut {B,C,N} needs 4B on three G1 edges. Any masses with group total 4/3 give
  E_G >= (4B)^2/(4/3) = 12B^2 = E_D, so H_Bool >= 2. The value 4/3 is the source's normalisation (supply mass = demand mass per group).
- Consistency: (12.3) holds at all 31 cut pseudometrics (flattening ranks are spectral points) [check]. So the source is not
  contradicted; the Boolean bound uses the single-summand covering, which the arithmetic identity does not have.

## 3. Where a Boolean version of the [HC] diagonal breaks (synthesis)
- The "+1" step is not the obstacle. Over F_2, if all counts are in {0,1}, then 1 + Z = NOT Z. The decision diagonal
  "accept iff E rejects" is the same equation. What a Boolean/decision version needs is that the counts stay 0/1 (unambiguity).
- Break point 1 (clock gap, Thm 14.1(2)). The simulation of E inside o(T-) ticks uses the compressor identities, i.e. arithmetic
  cancellation. A decision- or uniqueness-preserving simulation needs cancellation-free identities. For the six-party motif sec. 2
  gives H_Bool >= 155/72 > 2: no saving, no clock gap from this motif. Other motifs of [HC] sec. 13 (D-port motif, port blocks) are
  NOT checked.
- Break point 2 (hypothesis source). The diagonal refutes networks of volume k n^{1+delta} for batches of the universal GapP
  function. P=NP gives (i) only polynomial, clock-dependent size; (ii) only decision, not GapP / Mod_p counts (= T50 B2, T93 16.3).
  Replacing U* by an unambiguous universal function would make (ii) disappear under P=NP (UP in P). But E then has to evaluate B
  unambiguously, which needs B and the compressed simulation to be cancellation-free: back to break point 1.
- Net: both obstacles of the Boolean route meet in one place, cancellation-free compression of the evaluator's simulation.
  The owner's 155/72 is the exact obstruction there for the six-party motif.

## 4. Product pairing lemma and the pairing obstruction
- Product pairing lemma (owner; elementary/classical: product of sign-reversing involutions, "first non-fixed coordinate"; cf.
  involution proofs of Gessel-Viennot type). Fix(sigma) = product of the Fix(sigma_i). Correct.
- Obstruction (new here, conditional on the model). Suppose the terms of the [EG] motif identity over F_2 are paired by an
  involution whose fixed-point indicator is a product of local maps at the six parties, using extra width w_e on the supply wires,
  and there are poly(B) outer indices. Then restricting each summand to its fixed points gives a cancellation-free identity of
  widths c + w. By sec. 2 its group energy is >= 155/36 (B - O(log B))^2 > E_D. So the local pairing must add width that more than
  undoes the arithmetic saving: per group from (31/32) E_D up to (155/144) E_D. Chaining the pairing across motif occurrences
  (carry bit) does not help: fixed points of the product are products of per-motif fixed points, and the bound applies per motif.
- Answer to the owner's question in sec. 10 ("pairing during compression without restoring the saved connections"):
  NO for locally checkable pairing in the six-party motif. Open: (a) pairings whose fixed points are not locally checkable;
  (b) other motifs; (c) superpolynomially many summands L (l = log L comparable to B), where the bound degrades.

## 5. Hypotheses (testable)
- H118.1 (motif search). Does any finite motif (demand graph + supply graph + two layouts) have cancellation-free energy factor H < 2?
  Test: the same cut-decoupled quadratic program over small graphs (<= 8 parties), exact KKT plus a routing certificate.
  A motif with H_Bool < 2 would reopen break point 1.
- H118.2 (degradation regime). The Boolean bound loses its force once l = log2 L reaches about 0.0519 B (computed: E_G(l) = E_D = 4B^2
  at l/B = 0.05186). So L = 2^{0.052 B} cancellation-free summands could in principle permit a layout saving.
  Test: can the [HC] simulation afford that many outer terms per motif inside T-? Each term costs public guesses of l bits.
  The guesses are the selector bits of [EG] Thm 12.1, already charged there as width; check whether that charge eats the gain.
- H118.3 (non-local pairing). Pairings whose fixed points are certified by a short private job ([HC] sec. 14: jobs of n^{1/2} bits).
  Check whether a private job can decide "this term is the fixed point" with a public claim of O(1) bits per motif.
  This is the only route to uniqueness that sec. 4 leaves open, and it uses exactly the public/private split of Thm 14.1.
- H118.4 (magnification check). The step from batch bound k n^{1+delta} (Thm 12.1) to L_F(P*_n) > 2^{n^sigma} (Thm 12.2) is a
  magnification. Test it against the localization barrier (Chen-Hirahara-Oliveira-Pich-Rajgopal-Santhanam). Does the argument
  survive oracle gates of fan-in n^{o(1)} in B? If yes, record why: arithmetic contraction is not a local oracle gate.
  Relevance to target B: MMW Thm 1.3 is a Boolean magnification of the same shape.
