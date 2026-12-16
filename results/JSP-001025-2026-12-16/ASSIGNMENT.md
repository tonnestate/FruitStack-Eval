# JSP-001025 — Existence of One-Way Functions

**Mission:** JSP-001025-RECON-001  
**Date:** 2026-12-16  
**Status:** OPEN — research assignment authorized; no solution claimed  
**Scope:** Independent mathematical research; negative resolution through uniform reconstruction.  
**Award:** MathDB pilot, individual tier and amount unconfirmed. USD 10,000 minimum award target; financial eligibility remains HOLD. No paid runs or prize submission authorized.

## 1. Exact problem

Determine whether a deterministic polynomial-time computable function f: {0,1}* → {0,1}* exists such that for every uniform probabilistic polynomial-time algorithm A, the function

    s_A(n) = Pr[f(A(1^n, f(X_n))) = f(X_n)]

is negligible, where X_n is uniform on {0,1}^n and the probability includes A's random coins. Require the returned preimage to have length n in the length-preserving inversion convention. Verify the precise official convention before any submission; record any equivalent formulation and its reduction.

Negligibility means: for every positive integer c, there exists N such that for every n ≥ N, s_A(n) < n^(-c).

The negative target, with matching length convention, is:

    For every deterministic polynomial-time f, there exist uniform PPT A
    and an integer c ≥ 1 such that s_A(n) ≥ n^(-c) for infinitely many n.

A uniform deterministic polynomial-time algorithm reconstructing a valid n-bit preimage for every output in the image is a stronger sufficient result, not a necessary condition for the negative target.

## 2. P versus NP relationship

For each fixed f, define the prefix-existence language

    L_f = {(1^n, y, p): |p| ≤ n and
             ∃z ∈ {0,1}^{n-|p|}, f(p || z) = y}.

L_f is in NP: the witness z has length at most n and forward evaluation is polynomial. If P = NP, decide L_f in polynomial time and construct a preimage by testing the next prefix bit, using at most n prefix queries after the initial existence test. This gives success probability 1 for outputs sampled from f(X_n).

Consequently P = NP implies nonexistence of OWFs. Existence of OWFs implies P ≠ NP. The converse from P ≠ NP to OWF existence is not established. Worst-case NP-hardness, sparse hard instances, finite experiments, and conditional reconstruction do not establish average-case one-wayness.

## 3. Research assignment

1. Pin the official statement, current competition rules, claim categories and relevant primary literature. Check existing work and competing submissions; distinguish exposition, partial results and complete solutions.
2. Perform a read-only audit of existing authorized PNP research before developing any new operator. Compare exact assumptions, quantifiers, witness reconstruction, uniformity, actual bit complexity, and unresolved coverage. Reuse validated results rather than duplicate them. Keep nonpublic proof materials in their authorized location.
3. Derive a mathematically exact reduction from general polynomial-time forward computation to a polynomial-size Boolean or algebraic constraint system with explicit witness maps. Count encoding and arithmetic costs; account for auxiliary variables. Establish precisely which reconstruction results apply and which assumptions remain unproved.
4. Attempt to establish uniform polynomial-time reconstruction or the weaker, distributional non-negligible success theorem in Section 1. Analyze the induced distribution f(X_n), not an arbitrary or uniform distribution over encoded constraint systems. Prove coverage, termination, polynomial bit complexity and success probability separately. Never assume a decision oracle or the desired conclusion.
5. Where a step fails, give a rigorous counterexample, obstruction or exact missing lemma. Do not equate failure of one algorithm with OWF existence. Audit the recent time-bounded randomized Kolmogorov-complexity characterization against its primary paper before using it; preserve its exact parameters and infinitely-often quantifiers.

## 4. Acceptance criteria

- A complete unconditional proof of either polarity matching the official problem, or a clearly delimited proved theorem or rigorous obstruction with outstanding obligations.
- All quantifiers, uniformity, success probabilities, input distributions, reductions and bit-complexity bounds explicit.
- Independent adversarial mathematical review. Lean verification where required by the organizer; no unsupported claim of formal verification.
- Research experiments, if necessary, use Rust only, synthetic functions and public mathematical fixtures. No real-world credential, key, wallet or system targets.
- No paid cloud, no CI initiation, no subagent orchestration, no public disclosure of unpublished PNP results, no external contest submission without separate authorization.
- Return proof results and exact remaining obligations in this independent project directory. Keep PNP research unchanged. Stop on a rigorous obstruction rather than manufacturing progress.

## 5. Public references

- Official pilot register: https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md
- Official award process: https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md
- MathDB problem #405776: https://mathdb.com/p/405776/existence-of-one-way-functions
- Organizer program: https://www.hejustinsun.com/prize/mathdb

No private research content is included in this public assignment. The award amount and current category eligibility must be verified before an award claim or cost-incurring research. This document is a research specification, not a proof or prize claim.
