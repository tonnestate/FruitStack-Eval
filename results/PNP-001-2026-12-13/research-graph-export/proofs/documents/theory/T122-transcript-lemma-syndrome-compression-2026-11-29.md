# T122 - T118 continued: transcript lemma, syndrome compression, and why H118.5 fails in its cancellation-free form (Opus 5.5, 2026-11-29)

Owner round 2026-11-29 (read T118 at commit 1040d47). Check script: checks/T122_syndrome_transcript_check.py (passed).

## 1. Owner's lemmas, checked
- Transcript lemma (owner; CORRECT). In both layouts of [EG] sec. 12.1, AB and CD join different positions:
  layout 1 {ACM},{DN},{B}; layout 2 {BCN},{DM},{A}. After fixing alpha and the public bits, the accepted set is a product of local
  relations. A product set inside the equality relation covers <= 1 diagonal point (checked exhaustively for B = 3).
  So sum_alpha 2^{w_alpha} >= 2^{2B} and log2 L + w_max >= 2B. Provenance: the fooling-set / rectangle bound, i.e. the
  nondeterministic communication complexity of EQUALITY [R, classical]. Novelty not claimed.
  Generalisation sum_alpha 2^{w_alpha - W_alpha} >= 1: correct by the same counting.
- Relevance: the HC clock counts public bits LINEARLY (one tick per guessed bit, [HC] sec. 14). So linear accounting is the right
  measure for the clock gap. The statement "a cancellation-free motif saves zero public bits, whatever the energy" is therefore the
  relevant strengthening of T118 sec. 2. H118.2 is answered for the isolated cancellation-free motif.
  Arithmetic contrast: rank subadditivity gives sum_alpha 2^{w_alpha(X)} >= 2^{b(X)} only per bipartition X of the positions.
  Different summands may serve different bipartitions; that is the arithmetic saving.
- Syndrome lemma (owner; CORRECT). If wt(d) <= r, then d = 0 iff s_0 = ... = s_{r-1} = 0, by Vandermonde invertibility.
  Checked: 96,748 nonzero vectors of weight <= r, W = 16, 32, 64; 0 undetected. The 4-error collision {0,1,2,3} at r = 2 is confirmed.
  Improvement (checked): over F_2, s_{2j} = s_j^2, so s_0 and the odd s_j (j < r) suffice: 1 + floor(r/2) k bits instead of
  1 + (r-1) k (binary BCH, designed distance r+1 [R]). Example: r = 3 needs 1 + k, not 1 + 2k.

## 2. Promise-rectangle bound (unifies T118 and the syndrome lemma)
For a candidate relation K (the pairs of linked ends that can reach the check) and the diagonal set D' that must be covered,
every cancellation-free, locally factorising scheme satisfies sum_alpha 2^{w_alpha} >= |D'| / c(K).
Here c(K) is the largest diagonal part of a rectangle U x V with (U x V) cap K inside the diagonal.
- K = all pairs: c = 1, which is the transcript lemma.
- K = {wt(u XOR v) <= r}: U = V = a coset of a distance-(r+1) code is K-safe, c ~ 2^{B - O(r log B)}. This matches the syndrome scheme.

## 3. H118.5 as stated is refuted by the transcript lemma; surviving forms
- Refutation. Restricting the candidates first and then checking syndromes is itself a cancellation-free scheme: transcript
  (t1, t2), local factorisation after fixing both. Its accepted set must cover all of D' and lie in the diagonal.
  The transcript lemma applies to the COMPOSITE scheme: |t1| + |t2| + l >= log2 |D'|. Generating the low-weight promise costs
  the bits the syndrome saves. Directly: a rectangle inside K = {wt <= r} has diagonal part <= 2^{O(r log B)}, so generating K
  needs B - O(r log B) public bits per wire.
  Owner's condition "without restoring the saved connections": impossible in this model.
- Surviving form (a): small D'. Only the values the concrete evaluator actually needs must be covered. If log2 |D'| = o(B) per motif,
  the bound is harmless. But then the wire is not information-saturated and a narrower wire already suffices without compression.
  Test: the cut entropy of the [HC] evaluator's trace across a layout cut.
- Surviving form (b): cancellation only in candidate generation. This is arithmetic again (allowed in the F_p diagonal), and the
  unambiguity needed for a decision diagonal (T118 sec. 3) is lost.
- Surviving form (c): public-coin fingerprinting. Randomised EQ costs O(log B) with one-sided error. A sum over seeds gives a
  GAP count (all seeds vs <= eps fraction), not 0/nonzero. Under P=NP, approximate counting is in P (Stockmeyer) [R], so a gap
  count is decidable. This is the first form that fits a decision diagonal under P=NP. Obstacle: the P=NP simulation has
  polynomial overhead, and the clock gap of [HC] Thm 14.1 is n^{2b} with b < 1/20.
  -> H122.1: can the gap decision be done privately (inside jobs of n^{1/2} bits, n^20 steps), so that the overhead lands in the
  private budget, not in the public clock?

## 4. Status table (owner's sec. 8, corrected)
- H118.1: general transcript condition derived (owner). Any new motif must beat log2 L + w >= W_min cancellation-free: impossible
  for saturated wires. Only arithmetic motifs remain.
- H118.2: answered for the isolated cancellation-free motif (no linear saving).
- H118.3: syndrome check exact under the promise; generating the promise costs the saving (sec. 3). Refuted in the
  cancellation-free model; open in forms (a)-(c).
- H118.4: open.
- H118.5: refuted as stated; replaced by H122.1 (private gap decision via fingerprints + approximate counting under P=NP).
