# PNP-AFFINE-TRANSPORT-001: certificate transport and exact null certification

## 1. Executive conclusion

Different certificate languages can contribute to one correct proof when their claims are translated soundly into a common semantics and an explicit valid composition establishes the target. Translation of local claims alone does not establish that the collection proves the target. The proposed cover implication is valid over every commutative unital ring; in a Boolean function ring, a cover only of the common solution set is sufficient. Neither statement supplies an efficient way to find or verify the requisite certificates in general.

The transport and cover results below are unconditional. They are algebraic composition results, not a new general null-testing algorithm or a measured performance advantage.

## 2. Formal theorem: heterogeneous certificate transport

**Theorem.** Let R be a commutative ring and let q₁,…,qₘ,r₁,…,rₜ,f,Mᵢⱼ,aᵢ ∈ R. Suppose

\[
r_i=\sum_{j=1}^m M_{ij}q_j,\qquad
f=\sum_{i=1}^t a_i r_i.
\]

Then, with pⱼ=∑ᵢaᵢMᵢⱼ,

\[
f=\sum_i a_i\sum_j M_{ij}q_j
 =\sum_j\left(\sum_i a_iM_{ij}\right)q_j
 =\sum_j p_jq_j\in(q_1,\ldots,q_m).
\]

**Proof.** Substitute the first identity into the second and interchange the finite sums. The argument does not refer to a zero set and remains valid when that set is empty. ∎

This transports already valid identities. It does not construct them, bound their shortest representations, verify arbitrary circuit identities efficiently, or establish superiority to another solver. The existing Lean theorem `Transport.lean:transport_finite` formalizes this ring identity.

For Bₙ=F₂[x₁,…,xₙ]/(xᵢ²−xᵢ), define G₀=1 and Gⱼ=Gⱼ₋₁(1+qⱼ). Boolean idempotence gives qⱼGₘ=0, and telescoping gives

\[
1+G_m=\sum_jq_jG_{j-1},\quad
f=fG_m+\sum_j(fG_{j-1})q_j.
\]

Thus `f∈(q₁,…,qₘ) ⇔ fGₘ=0 ⇔ f|S=0`, where S is the common zero set. The last equivalence holds because Bₙ is the ring of all functions F₂ⁿ→F₂. If S is empty, Gₘ=0 and the ideal is the whole ring. The shared multiplier circuit is polynomial in the input circuit size, but confirming its claimed identity still requires the exact test fGₘ=0.

## 3. Precise answer: different certificate types

Let each local verifier accept claims in its own language. Suppose every accepted claim actually used in a derivation is equipped with a sound translation into identities or predicates in one specified ring and under the same base assumptions; suppose further that every composition step is sound and that the final derivation proves the desired identity. Then the assembled proof is sound. In the multiplier instance, the explicit hypotheses are precisely the two displayed identity families in Section 2; verifier soundness must establish those identities, not merely assert them.

This is a sufficient condition, not an unrestricted “if and only if.” A global proof may ignore an untranslatable local certificate, or use a different common semantics. Even individually sound translations do not imply that a requested conclusion follows: in F₂[x], take I=(x), a valid local certificate r=x∈I, and target f=1. The target is not in I. An explicit connecting identity, or an independently certified cover as in Section 7, is indispensable. Quotient-based translations also need justified map and lift hypotheses; equality in an unrelated quotient alone cannot be lifted to equality in R.

## 4. What is already proved

* The transport identity is proved above and in the existing Lean artifact; PNP manuscript §5.5 develops certificate transport, affine substitution and lifting with specific hypotheses and costs. Its implementations are reusable in their documented settings.
* The universal telescoping multiplier expression shares prefix products in a compact circuit. Its semantic validity for a proposed f is equivalent to the null test, not a substitute for it.
* For the graph family, the full affine consequence space and, in fact, the full ideal have the proofs in Section 6.
* For a certified surjective observation map π:F₂ⁿ→F₂ᵈ, if f and every qⱼ are certified pullbacks along π, then fG=0 can be checked on all 2ᵈ quotient points. This includes constructing and validating the factorization and any section. The existing synthetic check tests particular instances; it does not automatically discover such a map.

## 5. What remains open

No general efficient exact null test for arbitrary fG, automatic construction of a complete affine consequence basis, or fair end-to-end comparison against existing PNP operators is established by these artifacts. A general independently verified protocol checker for full heterogeneous transported derivations is also absent from the inspected artifacts. A particular quotient test and a particular certificate-transport implementation do not establish such a checker.

## 6. Graph-family audit

For a finite simple graph G=(V,E), introduce xᵥ and zₑ and, for e={u,v}, define qₑ=xᵤxᵥ, aₑ=(1+xᵤ)zₑ, bₑ=(1+xᵥ)zₑ. In Bₙ,

\[
z_e=z_eq_e+x_ub_e+a_e.
\]

Indeed expansion gives zₑxᵤxᵥ+xᵤzₑ+xᵤxᵥzₑ+zₑ+xᵤzₑ=zₑ. Hence every zₑ belongs to I. Conversely, all original generators belong to J=(zₑ, xᵤxᵥ:e={u,v}∈E), and the reverse inclusion follows from the identity and qₑ∈I. Therefore I=J.

The zero assignment and every unit assignment of an x-variable, all with z=0, satisfy the constraints. If an affine polynomial c+∑ᵥαᵥxᵥ+∑ₑβₑzₑ vanishes on all solutions, the zero witness forces c=0 and the unit witnesses force each αᵥ=0. Conversely each zₑ vanishes on all solutions. The zₑ are distinct Boolean coordinates, hence linearly independent; therefore `I∩Aₙ=span{zₑ:e∈E}` and `aff(S)={zₑ=0 ∀e}`.

For the clique family Kₜ, the primal graph contains Kₜ, so treewidth is at least t−1. The polar forms of the qₑ have independent distinct off-diagonal edge coordinates, so their **span dimension** is |E|. These facts show unbounded primal treewidth and unbounded polar-span dimension for that family; they do not prove an unbounded minimum rank, packing parameter, automatic recognition, or an end-to-end advantage over existing algorithms. The quotient has a basis indexed by independent vertex subsets and may still be exponentially large.

## 7. Observation-quotient composition theorem

Let R be any commutative unital ring, h,b₁,…,bᵣ∈R, and P=∏ᵢ(1+bᵢ). If bᵢh=0 for every i, then

\[
hP=h,\qquad\text{hence}\qquad h=0\iff hP=0.
\]

**Proof.** Since h(1+bᵢ)=h for each i, multiply these equalities successively. ∎

In particular P=0 implies h=0, including for h=fG. This needs neither characteristic two nor a Boolean ring. P=0 is sufficient but not necessary for a particular h: take h=0, b₁=0 in any nonzero ring. More generally, 1∈(b₁,…,bᵣ) also suffices; P=0 implies that ideal condition by expanding 1−P into a sum of multiples of the bᵢ. For all h in an arbitrary ring, the exact condition is `∩ᵢ Ann(bᵢ)={0}`; 1∈(bᵢ) is not necessary in general (R=Z and b₁=2).

In Bₙ with G=∏ⱼ(1+qⱼ), the weaker **relative cover** GP=0 suffices: for h=fG, the hypothesis gives h=hP=fGP=0. It says that every solution has some bᵢ=1; it does not require covering assignments outside S. Conversely, in Bₙ this relative cover is necessary for the local-to-global implication to hold for every f: if a solution x is uncovered, choose f as the point-indicator of x. Then all bᵢfG=0 but fG≠0. The empty solution set is included automatically.

This is standard annihilator/ideal and Boolean cover reasoning, not evidence of a new efficient composition algorithm. A certified relative cover and all local null identities must themselves be constructed and checked. Without a verified cover, take B₁, G=1, f=1 and b₁=0: the local equation holds but fG≠0.

## 8. Complexity and limits

**Formal correctness.** If the identities are given as checked proofs, the transport is valid regardless of instance size. With E explicitly represented nonzero Mᵢⱼ entries, a shared arithmetic DAG for the pⱼ adds O(E+t+m) arithmetic nodes, subject to the supplied representation and indexing. This node count is not a bound for discovering identities or checking arbitrary polynomial-circuit equality. Checking individual proof steps has the costs of their specified verifiers plus the cost of checking the connecting steps.

**Conditional usefulness.** If local certificates, sound translations, the linking identity or cover, and their verifiers are available cheaply, the construction reuses their shared DAGs. End-to-end accounting must include unsuccessful searches, conversion, checking, evaluation and reconstruction. Explicit multilinear expansion may contain up to 2ⁿ monomials, and naive polynomial multiplication can incur a product of input support sizes.

**Not proved.** There is no general polynomial-time constructor here for all affine consequences, no general polynomial-time exact null certifier, and no general runtime dominance over PNP methods. For explicit Boolean quadratic inputs, the special test G=0 expresses unsatisfiability; encoding positive Exact-One clauses by the parity equation and pairwise products shows coNP-hardness, while a satisfying assignment witnesses nonzero G. Thus a deterministic polynomial-time exact test for this general family would imply P=NP; this is a conditional complexity barrier, not an unconditional lower bound on every restricted family.

## 9. Lean/Rust evidence actually checked

* `checks/unified-transport/Transport.lean`: independently compiled with Lean 4.35.0 using `lake env lean` in `/opt/lean-mathlib`, exit 0. It proves transport under supplied hypotheses and a small resolution identity; it does not prove a general efficient null test or full protocol verification.
* `BTC-03/sha256d-baseline/mi21-recombination/multiplier_closure/Identity.lean`: compiled the same way, exit 0. It proves the local Boolean gadget identity, not the general graph theorem or complexity claims.
* `zero_certification/check.rs`: compiled with `rustc -O` and executed. Output: 64 cases, n=10, d=4, 57 nonzero and 7 zero; full versus projection agreement and XOR cancellation. This is finite test evidence, not full affine consequence computation or a general complexity result.
* `multiplier_closure/check.rs`: compiled with `rustc -O` and executed. Output confirms K2–K4 exact small-instance solution and C₀/C₁ counts; K5 checks 10 local identities and 6 witnesses. It does not enumerate all K5 assignments or demonstrate scaling superiority.
* `checks/certtransport/` and PNP manuscript §5.5 were inspected for the existing substitution/lifting framework. Their scope is not a complete heterogeneous protocol verifier.

Reproduce the Rust checks from their respective directories using `/root/.cargo/bin/rustc -O check.rs -o /tmp/pnp_check && /tmp/pnp_check`. The two directories are `BTC-03/sha256d-baseline/mi21-recombination/zero_certification` and `BTC-03/sha256d-baseline/mi21-recombination/multiplier_closure`, relative to `/root/fruits/research/`.

## 10. Minimal next-step research plan

Specify a checkable derivation grammar for the existing §5.5 transport rules and relative covers, with each rule's exact premises and a counterexample suite for invalid lifts. On the same coupled synthetic instances, measure the full cost of constructing and checking local certificates and covers against the existing PNP solver, including unsuccessful searches. A positive result would apply only to the tested or proved structural family.

\[
\boxed{\begin{gathered}
\text{Yes: different local certificate systems can be composed soundly}\\
\text{when their used claims have sound translations into a common semantics}\\
\text{and a verified connecting derivation proves the target.}\\
\text{The open problem begins with efficiently finding and checking}\\
\text{those claims and the connection, including the exact test }fG=0.
\end{gathered}}
\]
