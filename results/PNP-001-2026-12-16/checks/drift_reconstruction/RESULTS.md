# Certified residual reconstruction: finite drift and quotient results

## Scope and status

Theorems below are proved for the stated classes. The Rust programs are controls, not implementations of the full PNP operator portfolio or Schapire–Sellie. No learning portfolio, approximate counter, PNP baseline benchmark, or general sparse reconstruction has been completed here. The checked Lean artifact proves the abstract quotient criterion and the two-bit identities, not the general drift theorem or the runtime of the Rust program.

## Exact reconstruction on an affine drift space

Let A x=b be consistent, x0 a solution and K have independent columns spanning ker A. Write x=x0+Kz with z in F2^k. For F(z), let d_i(z)=F(z+e_i)+F(z). The derivative tables and F(0) uniquely determine F. Indeed, the basis edges connect the Boolean cube, so integrate the derivatives along any path from 0. If two functions have identical derivatives, their difference is constant on every cube edge and hence everywhere.

A proposed family d_i is integrable if and only if, for every z and i,j,

d_i(z)=d_i(z+e_i), and d_i(z)+d_j(z+e_i)=d_j(z)+d_i(z+e_j).

Necessity follows by cancellation. For sufficiency, any two paths on the cube differ by deleting adjacent repeated steps and swapping adjacent different steps; the two equations preserve path sums. Thus integration is path independent. This also supplies a precise contradiction witness when a proposed derivative family is inconsistent. For k=0 the only datum is F(0).

The explicit-table Rust verifier constructs a candidate along a fixed path and checks every edge; it takes O(k 2^k) table accesses and O(2^k) output bits, in addition to the O(k 2^k) input bits. It proves neither efficient acquisition of derivatives nor succinct representation. With fewer drift directions, the undetermined boundary contains one bit per coset of their span. Directions in ker A preserve A x=b, but need not preserve nonlinear constraints.

For Boolean polynomials, D_h has degree at most d-1 for d>=1 (zero polynomial has degree minus infinity). This does not imply a smaller feasible set or affine-hull defect. Example: E(x)=x1*x2, h=e1 gives D_h E=x2, but differentiation alone has not ruled out any model of E=0. The number of tables required to identify an arbitrary function on k bits is exponential: even with all derivatives, there are 2^(2^k-1) possibilities after fixing F(0). Queries yielding one bit each must in the worst case distinguish those possibilities.

## Constructive quotient for explicitly supplied local fibers

Let V=product_i V_i, each V_i finite. A global elementary move changes one block i within a supplied local fiber F in a family F_i and fixes all other blocks. Local fibers need not be disjoint or connected. Form the undirected graph on V_i by connecting members of each F. Let C_i(v) be its component, rep_i its least element. Then

y ~ z iff C_i(y_i)=C_i(z_i) for every i.

Necessity: a single move cannot leave its local component. Sufficiency: choose a local path in each block and execute these paths sequentially while holding the others fixed. Therefore N(y)=(rep_i(y_i)) is a sound, complete normal form. Its component-label tuple is an exact information quotient. If c_i is the local component count, the total number of classes is product_i c_i; class size is the product of its local component sizes. This proves symbolic class counting without global state enumeration. It assumes the product domain and complete local fiber lists are supplied and certified; constructing those lists from arbitrary Boolean constraints is not included.

The Rust implementation constructs local components by union-find, with O((sum |V_i| + sum |F|) alpha) operations using balanced union or O(total size squared) as a safe worst-case bound for the actual unbalanced implementation; the present program processes one supplied local family at a time. Full independently checkable proof traces, recognition of product structure, implicit fibers and PNP integration are not implemented. The checked program uses explicit local states and thus may itself be exponential in local block width.

For local F={{00,01,10},{11}}, C is exactly the product bit ab, N(a,b)=(ab,ab). For k copies the number of classes is 2^k, class g has size 3^(k-wt(g)), and the sum of all class sizes is (3+1)^k=4^k. The 128-block figures are mathematical deductions from this family, not a run over 2^256 states. There are no nonconstant linear invariants on each local domain: constancy on 00,01,10 forces both linear coefficients to zero.

On any reachable finite domain with c>=1 equivalence classes, implicitly determined Boolean functions are exactly class-constant functions. They form F2^c. Their minimum number of unital Boolean algebra generators is ceil(log2 c): r generators give at most 2^r distinct class labels; conversely choose distinct r-bit labels and their coordinate functions. Compactness of these generators does not follow. In the 128-block example the k products a_i b_i are compact and achieve the lower bound.

## Existing PNP and information preservation

PNP-001 manuscript Theorem 5.5g describes polar contraction and certificate transport; the surrounding development charges residual solving separately. For a pivot direction d with D_d q*=1 and a chosen complementary slice Y (one representative per pair {x,x+d}), q_j'(y)=q_j(y)+q*(y) D_d q_j(y) has reverse lift x=y+q*(y)d. This is a bijection of solution sets: it preserves their counts, while the quotient normal form above intentionally merges equivalent states and changes represented cardinality. A learned candidate is not an applicability or completeness certificate.

A consensus of predictors also does not by itself certify a correct answer: identical predictors may share exactly the same error set. Even if the intersection of error sets is empty, selecting a correct predictor requires a separate verifiable rule. Sampling accuracy does not establish exact membership or worst-case correctness.

## Evidence and limits

- `rustc --edition 2021 -O --test .../drift_reconstruction/main.rs`: 256 truth tables on three variables, each with a deliberately corrupted derivative, passed; k=0 and malformed input checked. `/tmp/pnp_drift` reports a single k=10 table run, not a comparison or benchmark conclusion.
- `rustc --edition 2021 -O --test .../normalform_blocks/main.rs`: independently enumerates global reachability for 256 local two-fiber patterns on three blocks; all checks passed. This is small-instance evidence, not proof of arbitrary implicit-fiber recognition.
- `lake env lean .../normalform_blocks/NormalForm.lean` under `/opt/lean-mathlib`, Lean 4.35.0: checked abstract chain invariant/exact quotient and two-bit normal-form identities.
- Scholarly sources: [Schapire–Sellie (1996)](https://www.sciencedirect.com/science/article/pii/S0022000096900173) proves polynomial query/time bounds in number of variables and nonzero terms with both membership and equivalence queries; these bounds do not pay for implementing an equivalence oracle. [SATzilla (2008)](https://www.cs.ubc.ca/~kevinlb/papers/SATzilla-full.pdf) studies empirical algorithm selection. [Formally Certified Approximate Model Counting (2024)](https://link.springer.com/chapter/10.1007/978-3-031-65627-9_8) presents a randomized approximate counter with formal certification; it has not been integrated here.

Unresolved: certified synthesis of these local fiber families from implicit nonlinear PNP systems; learned operator selection and independent equivalence oracle; compact symbolic drift certificates; fair end-to-end comparisons; Lean proof of the complete product theorem and drift integration; other requested scientific literature and approximate counting implementation.
