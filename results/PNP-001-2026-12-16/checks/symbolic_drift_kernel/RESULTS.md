# Symbolic drift integration and quadratic fiber kernels

## Symbolic integration — proved

For functions g_i:F₂^k→F₂ there exists F with Δ_i F=g_i for every i iff Δ_i g_i=0 and Δ_j g_i=Δ_i g_j for all i,j. It is then unique up to a constant and

F(t)=F(0)+Σ_i t_i g_i(t₁,…,t_{i−1},0,…,0).

Necessity follows from Δ_i²=0 and commuting derivatives. For sufficiency, Δ_i g_i=0 gives equal labels on opposite orientations of a cube edge. The second identity gives equal path sums around every square. Any two cube paths with the same endpoints differ by swaps of adjacent coordinate flips and deletion of repeated flips, so their sums agree. The displayed sum is the path in ascending coordinate order. The k=0 case is the arbitrary constant F(0).

If the g_i are explicitly sparse algebraic normal forms (ANFs), the implementation checks the identities by differentiation and exact set comparison and constructs F by prefix restriction. If the total input has s explicitly listed monomials, the output has at most s+1 monomials and construction uses O(s log(s+1)) set operations; checking all derivatives costs O(k s log(s+1)) under a bit-mask monomial model. No truth table is formed. This is not a polynomial bound in the size of an arbitrary compact factorized circuit: its expanded ANF can be exponentially larger.

For shared Boolean circuits, a symbolic reconstruction circuit follows by wiring k prefix restrictions and adding their gated outputs; size is polynomial in the given circuit DAG and k. The identities still require exact circuit equivalence certification. Circuit identity checking is coNP-complete in general: arbitrary circuit unsatisfiability reduces to identity with zero. A compact circuit or matching sampled values is not an efficient general correctness certificate. The implemented code accepts explicit ANFs only, not factorized DAGs.

## Quadratic affine-region fiber kernel — proved under explicit assumptions

Let x(t)=x₀+Σ_i t_i h_i, t∈F₂^k, parametrize the *entire* feasible input set X, with a known feasible reference fiber. Assume this representation is injective or discard redundant h_i. For q_j(x,y)=Q_j(y)+xᵀB_j y+P_j(x), P_j quadratic, define a_j(t) as the coefficient vector of the affine-y difference q_j(x(t),y)+q_j(x₀,y). Thus a_j(0)=0, and a_j has ANF degree at most two in t. Let

T={0,e_i,e_i+e_l : 1≤l<i≤k}.

For every j,

a_j(t)=Σ_i t_i a_j(e_i)+Σ_{l<i} t_l t_i [a_j(e_i+e_l)+a_j(e_i)+a_j(e_l)].

Thus span{a_j(t):t∈F₂^k,j}=span{a_j(t):t∈T,j}. Scan T and retain a point only when at least one of its transition rows enlarges the accumulated span W. Retain the reference point 0 regardless. For each y,

∀x∈X: q_j(x,y)=0 for all j
iff y∈Sₓ₀ and w·(y,1)=0 for every w∈W.

Therefore the retained fibers have exactly the same intersection as all feasible fibers. Since W has dimension at most n_y+1, the selected kernel has at most n_y+2 fibers. If (0,…,0,1)∈W, that intersection is already empty. In that case early termination gives a valid emptiness kernel without spanning all transitions.

This takes 1+k+k(k−1)/2 candidate input evaluations and at most n_y+1 productive extensions. With m constraints, transition-evaluation cost E and dense Gaussian insertion cost O((n_y+1)²) bit operations per row, a conservative upper bound is O(k²m(E+(n_y+1)²)); memory is polynomial in the supplied transition representation, the basis, and selected points. These bounds exclude the construction and independent verification of the assumptions described next.

**Feasibility is essential.** A compact description of an affine region alone does not establish that its points belong to X, nor that it covers X. A sufficient certificate consists of (i) a polynomial/circuit witness z(t) with checked identities q_j(x(t),z(t))=0 for all t,j and (ii) a checked certificate that no solution exists outside the region. When X is the entire input cube, (ii) is immediate. Verification may itself be difficult for compact circuits. Neither certificate is synthesized by the implementation. For a strict feasible subregion, the same method computes only that region's intersection, which can be larger than the global intersection.

In particular, this theorem proves a polynomial number of targeted evaluations *conditional on verified region structure*; it does not produce a general polynomial feasible-projection constructor, a SAT oracle, or a full global certificate on arbitrary input. The implementation operates on supplied transition ANFs, not original PNP constraint syntax or PNP's T363 parser. It reuses the row-insertion method of `../recexchange/src/main.rs`, adapted to 64 bits. Its declared bound is k≤63, n_y≤62.

## Checking and remaining work

`main.rs` tests sparse exact integration and two inconsistent derivative inputs, a 50-variable high-degree single-monomial case without truth-table expansion, full transition-space agreement on an independently enumerated small quadratic cube, early contradiction, and rejection of cubic transitions. Command:

```sh
/root/.cargo/bin/rustc --test /root/fruits/research/PNP-001/checks/symbolic_drift_kernel/main.rs -O -o /tmp/symbolic_drift_test
/tmp/symbolic_drift_test
```

Three tests passed. `Integration.lean` formally checks a Boolean square identity and a two-coordinate quadratic interpolation identity using exhaustive Boolean cases. It does **not** formalize the general k-dimensional integration or kernel theorem. Check with `/opt/lean/lean-4.35.0-linux/bin/lean /root/fruits/research/PNP-001/checks/symbolic_drift_kernel/Integration.lean`.

Not yet implemented: synthesis and proof checking of feasible-region certificates, extraction from actual PNP polynomial data, general symbolic-circuit identity proofs, comparison with PNP solver runtime or memory, and formal proofs of the general theorems. No end-to-end speedup or general solution is claimed. The next substantive step is to connect the extracted transition ANFs to a concrete existing PNP system and a separately verified feasibility witness, then compare complete construction and verification against the existing solver. Prior reported Rust/Lean checks outside this directory were not independently rerun in this work.
