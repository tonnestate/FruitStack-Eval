# T119 - Rooted rank-two determinant identity for HC in characteristic 2 (owner lemma; check and placement) (Opus 5.5, 2026-11-29)

Owner round 2026-11-29. Continues T93 sec. 16 (H16.5) and T118.
Independent check: checks/T119_rooted_rank2_det_check.py (new code, not the owner's script). Results:
- all permutations m = 2..8: coefficient of prod_{i != r} z_i in prod_{i != r}(z_i + z_{pi(i)}) mod 2 equals [pi is an m-cycle]. 0 mismatches.
- 66,964 digraphs (m <= 4 exhaustive, m = 5..7 random 300 each): sum over z in {0,1}^{m-1} of det M(X,z) over F_2 equals parity(#HC).
  The same holds with the sum restricted to |z| = floor(m/2). 0 mismatches.
- every single-Hamiltonian-cycle digraph, m = 3..7: exactly one z has det != 0, and it is balanced.

## 1. Statements and status
- L1 (identity; owner, VERIFIED). Over char 2, with root r and z_r = 0: M_rj = x_rj, M_ij = x_ij (z_i + z_j) for i != r.
  Then HC_m(X) = [prod_{i != r} z_i] det M. A non-root cycle can be traversed in two ways, so its contribution cancels mod 2.
  Provenance: the same cancellation as Cut&Count (Cygan et al., FOCS 2011) and Bjorklund's determinant sums (FOCS 2010) [R, from memory].
  The concrete form is not claimed as new (owner agrees).
- L2 (rank structure; VERIFIED by inspection). With z_r homogenised only in the root row: M = sum_k z_k A_k.
  A_r = e_r x_r^T has rank 1. For k != r, A_k = e_k x_k^T + (column k restricted to rows != r) has rank <= 2 ("star" matrices).
  So HC_m = [z_1 ... z_m] det(sum_k z_k A_k) is the MIXED DISCRIMINANT D(A_1, ..., A_m) of rank-<=2 matrices.
- L3 (rank 1; classical). det(sum z_i u_i v_i^T) = det U det V prod z_i.
  The dichotomy "rank 1 easy, rank 2 #P-hard" for mixed discriminants is Gurvits (MFCS 2005) [R, from memory, to be quoted].
  L1 gives its char-2 / ParityP version.
- L4 (matching control is exactly rank 1). In char 2, Per = Det = [z_1 ... z_m] det(sum_i z_i e_i x_i^T): row matrices of rank 1.
  So the H16.4 control has an exact form here: rank-1 operators correspond to matching, rank-2 star operators to connectivity.
  The connectivity condition of HC sits in the column part of A_k.
- L5 (model-restricted lower bound; owner, VERIFIED for m <= 7). A fixed linear combination of det M(X,z) at Boolean z computing
  parity(#HC) for all X needs all K_m = C(m-1, floor(m/2)) balanced z. Reason: each single-cycle graph is non-zero at exactly one z.
  Scope: only Boolean evaluation points and fixed coefficients. Calibration: shared computation beats it.
  Bjorklund-Husfeldt (FOCS 2013) compute the parity of directed Hamiltonian cycles in O(1.619^m), which is < K_m ~ 2^m/sqrt m
  [R, from memory, to be checked]. So L5 is a model boundary, not a complexity statement.

## 2. What L1-L5 do and do not change for O-ML (T50 MT)
- The object is the same VNP-complete polynomial, written as a mixed discriminant. Equivalent rewriting, not a reduction of difficulty.
  The gain is localisation: the difficulty sits in the rank-2 column parts of the star matrices; rank-1 parts are det-computable.
- Counting step (owner sec. 6, agreed). Evaluation over F_2 is parity(#HC), which is ParityP-complete. The owner's black-box argument
  (existence queries with witness output cannot fix the parity without many queries) is correct in its model.
- Promise variant (calibration; reformulation, not reduction). Under P=NP plus Valiant-Vazirani isolation, a Boolean circuit for HAM
  equals parity(#HC) on inputs with <= 1 Hamiltonian cycle. An algebraic lower bound for every polynomial that agrees with HC_m on
  that promise set would transfer. But arithmetising the Boolean circuit already gives such a polynomial of poly size and unbounded
  degree. So that lower bound is equivalent to a Boolean lower bound for promise-unique HAM, which is stronger than target B.
  Do not substitute.

## 3. Hypotheses (testable)
- H119.1 (shared computation in the star operator). Which mechanism of Bjorklund-Husfeldt 2013 beats K_m?
  Is it a compression of the rank-2 column parts (grouping of z-assignments)? Test: read the paper; express their algorithm as
  sharing across det M(X,z) evaluations. Then check whether the sharing survives the T118 cancellation-free requirement.
  It probably does not, since the sharing is algebraic.
- H119.2 (rank-2 to rank-1 splitting). Write A_k = R_k + C_k (row part rank 1, column part rank 1).
  Then D(A_1..A_m) = sum over S of D(R_S, C_{S^c}): 2^m mixed terms, each a mixed discriminant of rank-1 matrices.
  Each such term is a det-product, but only if the u/v systems of the term are consistent.
  Test: for small m, compute which S give non-zero terms and whether they group into poly-many det-computable families.
  Expected: cancellation across S is exactly the non-root-cycle cancellation of L1.
  This is the place where pairing (T118 sec. 4) and the matching control meet concretely.
- H119.3 (degree test, T117 sec. 5). Star matrices give a global step whose gates are linear in z with constant degree in x.
  Check whether collapsing a sub-circuit into one gate of degree poly(n) destroys the rank-<=2 structure (it should: rank is not
  invariant under substitution). If yes, star-operator rank is a T117-sec.-5 candidate measure.
  Next step: test it on the control classes H_n, H'_n, NOR and matching.
- Precisification accepted (owner): T52, T66 and OFA/RSC failing the matching control singly does not exclude them inside a joint
  construction with USCCL. T93 16.6 says "by itself"; the joint construction stays open research.
