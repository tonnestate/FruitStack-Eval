# Certified quadratic fiber intersection kernel

## Theorem

Let `q_j(x,y)` be Boolean polynomials of total degree at most two, and let `x = x0 + Ht`, with `t in GF(2)^k`. Define `F_t = {y : q_j(x0+Ht,y)=0 for all j}`. Let `T` consist of `0`, all unit vectors, and all sums of two distinct unit vectors. Then

    intersection_{t in GF(2)^k} F_t = intersection_{t in T} F_t.

No feasibility assumption is needed: the formula includes empty fibers. If only feasible fibers are intended, one must separately certify that every input in the parameter cube is feasible; otherwise including infeasible fibers can incorrectly empty the intersection.

**Proof.** Fix `y` and `j`. The function `p(t) = q_j(x0+Ht,y)` has degree at most two. Its multilinear coefficients are the value at zero, the differences between unit-vector and zero values, and the second differences at pairs of unit vectors. If `p` vanishes on `T`, every coefficient is zero, so it vanishes everywhere. The converse is immediate. Apply this to all `j` and `y`. ∎

An affine witness `y(t)=y0+Dt` proves feasibility of the entire cube if all equations hold at `T`: each `q_j(x0+Ht,y0+Dt)` is again a polynomial of degree at most two, so the same argument applies. The Rust prototype searches such witnesses but a failed search does not show they do not exist.

## Further rank extraction

Fix `x0`. Every transition `q_j(x,y)+q_j(x0,y)` is affine in `y`, hence represented by a vector in `GF(2)^(n_y+1)`. Let `W` be the span of all these vectors for inputs in `T`. Greedily select a fiber whenever any of its transition vectors increases the current span. Let `K` include `x0` and the selected fibers. Then

    intersection_{t in GF(2)^k} F_t = intersection_{t in K} F_t,
    |K| <= 1 + min(n_y+1, k + k(k-1)/2).

**Proof.** The selected transition vectors span the transition vectors of every fiber in `T`. If a point satisfies the base and selected fibers, every selected transition evaluates to zero at `(y,1)`, hence every linear combination does too. Therefore it satisfies all fibers in `T`; the first theorem gives the result. Each selected non-base fiber increases rank at least once. The general Boolean version of the implication from a supplied spanning representation is checked in `FiberKernel.lean`; its hypotheses include the representation explicitly. ∎

Given the affine region and polynomial coefficients, this extraction is polynomial in `k`, `m`, and `n_y`; dense streaming elimination takes at most `O(m k² (n_y+1)²)` field operations plus coefficient construction, with `O((n_y+1)²)` storage for the basis. Finding a feasible region and proving completeness of a region covering the intended input projection are separate costs and are not solved by this bound.

## Explicit family

For `q(x,y) = Σ_i x_i y_i` with `k=n_y`, every input is feasible because `y=0`. All `2^k` fibers have intersection `{0}`. The `k` fibers at `x=e_i` already impose `y_i=0`, so the reference fiber at `0` and these `k` fibers suffice. At least `k` nonzero input fibers are needed, since fewer than `k` homogeneous linear equations cannot isolate zero. For `k=128`, this replaces `2^128` fiber factors with 129 including the reference. This is a proved structural example, not a measured runtime advantage or a statement about SHA-256.

## Checks and boundaries

`/opt/lean/lean-4.35.0-linux/bin/lean FiberKernel.lean` checks the generic transition-span implication. From `checks/t316`, `cargo test --offline --bin fiber_kernel` includes an exhaustive small control comparing selected versus all fibers. The current program does not export the spanning coefficients as an independently checked Lean proof; the complete quadratic and rank bounds above are mathematical proofs, not Lean-verified claims. No end-to-end solver speedup is established.

## Quadratic witness sections

Let `w(t)` be a Boolean polynomial map of degree at most two and let `x(t)` be affine. For quadratic Boolean constraints `q_j`, put `p_j(t)=q_j(x(t),w(t))`. Boolean multilinear reduction cannot increase degree, so `deg(p_j) <= 4`. If every `p_j` vanishes on all inputs of Hamming weight at most four, then it vanishes everywhere: by induction on support size, each ANF coefficient equals its evaluation on the corresponding support plus coefficients already shown to vanish. Applying the same argument to each coordinate of `x(w(t))+x(t)` proves the prescribed input section, if not already guaranteed by construction.

The Rust implementation obtains solutions on inputs of weight at most two and applies subset Möbius inversion to construct `w`. It checks the original integer Exact-One clauses on all inputs of weight at most four. The checker uses at most `sum_{i=0}^4 binom(k,i)` evaluations and the construction makes `sum_{i=0}^2 binom(k,i)` bounded witness searches, in addition to the affine attempt. Witness searches are not guaranteed polynomial time; arbitrary choices can make this section fail even if another quadratic section exists. Failure or search-budget exhaustion is not an infeasibility certificate. For `k <= 4` this check covers the entire input cube; therefore it does not demonstrate compression of feasibility checking there.

With `rustc -O`, the existing `../t316/z4-k4-sat.cnf` and input indices `5,11`, the combined prototype returned 3 selected fibers, transition rank 10, 4 transition points and 49 search nodes (14 ms in one run). This is an Exact-One synthetic instance, not a PNP solver integration or a benchmark against the reference solver. The prototype reports counts; it does not yet export a standalone witness/linear-combination certificate. Seven Rust tests pass, including the direct quadratic-section control with six inputs and 57 of 64 cube points checked. Neither the new section theorem nor this run has been certified in Lean.
