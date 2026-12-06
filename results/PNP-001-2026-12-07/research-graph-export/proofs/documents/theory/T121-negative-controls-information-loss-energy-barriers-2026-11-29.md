# T121 - Negative controls for USCCL-type invariants: information loss, solution count, energy barriers (owner + Gemini round, 2026-11-29)

Owner rounds 2026-11-29 (two messages: Goedel/Bennett/information loss; Ising/Barahona/Hajek/energy barriers).
Checked here: owner's examples. Sources are cited by the owner; read here only as far as stated.

## 1. Owner's points, checked
- Goedel's letter to von Neumann, 20 March 1956: question about the cost of deciding "proof of length <= L", length counted in
  symbols [R, well known]. Formalisation EXISTS pi, |pi| <= L, V(phi, pi) = 1: correct, given poly-time V and unary L.
- AND inversion: 2^n - 1 preimages of 0, one found in O(n). Correct. So information loss / preimage count is no lower bound.
- Bennett 1973: F(x,z) = (x, z XOR f(x)) is an involution. Correct. Reversibility does not give inversion.
- Barahona 1982 [R]: planar zero-field ground state is polynomial; 2D with field and 3D spin glasses are NP-hard.
  Hajek 1988 [R]: the cooling schedule c/log(1+t) needs c >= depth of the deepest non-global local minimum. That is a convergence
  criterion for one algorithm, not a lower bound. Both agree with the owner.
- Curie-Weiss counterexample (owner; VERIFIED, n = 5, 10, 40): H(s) = -sum_{i<j} s_i s_j - (1/2) sum_i s_i.
  With k spins flipped from all-down, Delta H(k) = 2k(n-k) - k. All-down is a single-flip local minimum (Delta H(1) = 2n - 3 > 0).
  The barrier is about n^2/2; the unique ground state is all-up (Delta H(n) = -n), written down in O(n). Correct.
  Classical observation (metastability != hardness); not new.

## 2. Addition: "global dependencies" also fail as a criterion (row of the owner's table that was left open)
Global dependency alone forces nothing:
- PARITY of all n bits: every bit matters globally, linear-size circuit.
- g = "x is exactly the arc set of a Hamiltonian cycle" (T120 C1): global connectivity, in P (logspace). Yet its degree-N
  coefficient is HC_N.
- s-t connectivity, perfect matching (in P).
So the row "global dependencies: not proved in general" can be sharpened to "No (counterexamples PARITY, g, matching)".
The last row ("unavoidable reconstruction effort over all representations") is the DEFINITION of a lower bound. As a criterion it
is a reformulation, not a method (memory rule: reformulation is not reduction).

## 3. What a representation-invariant barrier must satisfy (synthesis with the existing stock)
The owner asks for a barrier that survives changes of representation, direction, algebraic transformation and transitions.
A measure invariant under all poly-time representation changes is a complexity measure; showing it is large IS the lower bound.
The known constraints on such a measure:
- not natural (Razborov-Rudich): not both constructive and large on most functions, if PRFs exist [R];
- not relativizing; for target B also not algebrizing (T93 sec. 11: B fails relative to the multilinear extension of TQBF);
- not localizing (CHOPRS, T93 sec. 11 / T118 H118.4);
- passes the negative controls: small on AND-inversion, Curie-Weiss, PARITY, g (T120), matching, H_n, H'_n, NOR.

## 4. New matched control pair from the owner's table (hypothesis)
- H121.1 (Ising pair = Det/Per pair). Planar zero-field Ising is solvable via Kasteleyn/Fisher: Pfaffian = square root of a
  determinant, perfect matchings of a decorated planar graph [R]. Adding a field (or a non-planar layer) makes it NP-hard
  (Barahona). Same physical representation; complexity flips with one parameter. Structurally this is the rank-1/rank-2 step of
  T119 (Det easy, star operators hard).
  Test: write the planar zero-field partition function as [z^...] det(sum z_k A_k) and check the rank of the local matrices.
  Expected: rank 1 (determinantal). Check whether the field term forces rank-2 star-type terms. If yes, star-operator rank
  (T119 H119.3) gets a physical control pair; if no, the measure fails that control.
- H121.2 (barrier vs. cancellation). Curie-Weiss has a huge single-flip barrier and no algorithmic hardness. In T118 the
  obstruction is not a barrier in configuration space but a cut-capacity bound on cancellation-free identities.
  Prediction: cut-capacity measures (T118 sec. 2) are invariant under the change of dynamics that kills energy barriers.
  Test: Curie-Weiss ground-state verification as a tensor-network identity has O(1) cut capacity per cut.
