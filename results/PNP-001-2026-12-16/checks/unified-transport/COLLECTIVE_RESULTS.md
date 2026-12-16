# Collective affine certification: constructive experiment

## Proven statements

For nonempty affine bounds L_i ⊆ aff(S_i) ⊆ U_i and S = ⋃S_i, monotonicity of affine span gives L = aff(⋃L_i) ⊆ aff(S) ⊆ U = aff(⋃U_i). Therefore L = U certifies the exact global hull without L_i = U_i. Computing both spans by Gaussian elimination and comparing dimensions is sufficient, provided all inclusion and cover certificates are independently valid. Empty branches must be handled separately; arbitrary nonempty lower bounds for them are invalid.

For the proposed k-family, let e_t,e_ai,e_bj denote coordinate vectors. Every solution has z_ij = 0 by the stated polynomial identity over the Boolean function ring. The 2k+2 points 0, e_t, e_ai and e_t+e_bj are solutions; their differences span all t,a,b coordinates. Thus aff(S) = {z_ij=0}, dimension 2k+1, with k² independent affine consequences. In particular e_bj alone is NOT a witness: r_j=1 there.

A concrete example of global closure with strictly incomplete local bounds uses S_0=S∩{t=0}, S_1=S∩{t=1}. Take L_0=span{e_ai}, L_1=e_t+span{e_bj}, U_0={t=0,z=0}, U_1={t=1,z=0}. Both local gaps equal k, while the two global spans coincide at {z=0}. The z upper bounds must themselves be certified; global closure does not provide those certificates for free.

The quadratic monomials ta_i, tb_j, a_i z_ij, b_j z_ij are distinct, so the quadratic coefficient vectors of all original generators are linearly independent. Constant-coefficient phase elimination alone therefore yields no nonzero affine consequence on this family.

## Automatic certificates beyond the one family

Each product of two literals l_a l_b=0 gives implications l_a→¬l_b and l_b→¬l_a. From a literal x, two paths reaching y and ¬y certify x=0. Each edge is checked against its original constraint. This automatically finds conditional certificates and composes them; no solution enumeration is required. The implementation searches these paths independently for every variable and validates the displayed family’s affine witness construction. It works for arbitrary systems of products of two literals, not for arbitrary products of affine forms. For satisfiable 2-CNF systems such propagation is complete for forced-zero variables; on unsatisfiable systems this implementation is sound but not a complete vacuity test.

For n variables, m constraints and E≤2m implication edges, graph construction is O(n+m); independent breadth-first searches cost O(n(n+m)) worst-case time and O(n+m) working space. Checking a path costs its length. The explicit witness checks cost O(wm) here; the code verifies their known independence from this family's structure rather than running generic Gaussian elimination. This is a specialized lower/upper closure check, not an implementation of a general affine-hull solver. Paths are verified during the run, but not serialized as standalone proof files.

For k=100 the search found 10,000 forced variables and verified 202 witnesses. A single measured optimized run including graph construction, searches, path checking and witness checks took 356 ms for k=100, 0.36 s overall and 5196 KiB peak RSS for all five successive instances. These are one-machine, single-run measurements, not comparisons against an existing full PNP solver. The baseline above is an exact limitation of constant-coefficient phase elimination, not a measured runtime improvement against all PNP methods. The generic Rust implementation does not reuse the PNP certificate verifier and the phase comparison was not independently timed.

## Verification

`collective.rs` checks paths against generator indices and all candidate witnesses against every constraint. Its deterministic test compares all 64 assignments on 2,000 generated six-variable systems, retaining satisfiable instances, and checks every forced-zero result against exhaustive enumeration. This tests that finite control population, not arbitrary instances or full affine consequences. No cryptocurrency targets or private data are involved.

Reproduce:

```sh
cd /root/fruits/research/PNP-001/checks/unified-transport
/root/.cargo/bin/rustc --test -O collective.rs -o /tmp/pnp_collective_test
/tmp/pnp_collective_test
/root/.cargo/bin/rustc -O collective.rs -o /tmp/pnp_collective
/usr/bin/time -f 'elapsed=%e peak_kib=%M' /tmp/pnp_collective
```

Lean source `Collective.lean` addresses the local polynomial identity and the generic inclusion-sandwich conclusion only. It does not formalize the graph algorithm, witness construction, full family theorem, or asymptotic bounds. Lean 4.35.0 with Mathlib accepted both theorems without `sorry`; this does not certify the Rust implementation.

## Remaining obligations

Automatic construction and serialization of algebraic multiplier certificates from implication paths, general affine-consequence discovery, general input validation, and a fair end-to-end comparison with existing PNP solvers remain open. The local identity is an instance of the already known resolution transport identity; this experiment adds an automatic graph search and verified global closure for a family, not a new general null test or a general solver speedup. The witness generator uses knowledge of the family, and the experiment does not yet infer arbitrary incomplete local affine bounds or demonstrate algorithmically that their global cancellation saves work over locally complete proofs.
