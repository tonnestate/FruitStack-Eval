# JSP-001025 — PNP-001 transfer audit and next proof obligation

Date: 2026-12-16  
Mission: JSP-001025-RECON-001  
Status: OPEN — reuse first; no independent duplicate development  
Companion: ASSIGNMENT.md

## 1. Decision

Continue JSP-001025 as a transfer problem from the existing PNP-001 research, not as a second implementation of PNP-001. The recent T367–T371 discussions were reviewed at the level of their reported results and outstanding obligations. Their complete proofs have not been independently reverified in this audit. No unconditional solution of JSP-001025 or P versus NP follows from the currently available evidence.

The numbered PNP results remain in their authorized research location. This public record intentionally does not reproduce unpublished proofs, algorithmic details or private research files.

## 2. Exact logical target

For every deterministic polynomial-time computable function f, show that there exist a uniform probabilistic polynomial-time algorithm A and a positive integer c such that, for infinitely many n,

    Pr[ |A(1^n,f(X_n))| = n
        and f(A(1^n,f(X_n))) = f(X_n) ] >= n^(-c),

where X_n is uniform over {0,1}^n and the probability also includes the randomness of A. The expression uses one sampled output of A per experiment. This is the negation of the standard strong one-way function definition with same-length preimages.

A universal deterministic polynomial-time witness reconstruction theorem for NP relations would imply this statement with probability one on every input length. Conversely, an average-case inversion theorem of the stated form does not establish P = NP. The distinction is essential.

## 3. Transfer status

- T367–T368: reported structural reconstruction and certificate results. General polynomial-time coverage is not established by the available chat records.
- T369: reported structural equivalence and conditional work bound; unconditional general coverage remains open. The existing Lean material does not formalize a complete P versus NP conclusion.
- T370: exact standalone theorem statement and proof not recovered in this audit; do not rely on an inferred result or claim it is proved.
- T371: reported further conditional witness-reconstruction results. General polynomial construction of the required witness representation and unrestricted coverage remain open.

These are audit dispositions, not fresh certifications. The chat label BEWIESEN denotes derivation-level status where used; it does not imply a successful Lean kernel check or independent validation.

## 4. Next mathematical obligation: distributional coverage

For an arbitrary fixed polynomial-time f, define a uniform polynomial-size encoding C_{f,n,y} of the relation f(x) = y, |x| = n. Require an effective polynomial-time witness map from a satisfying assignment back to x.

Let R be a candidate reconstruction procedure operating on these encodings. For any fixed polynomial bound p, define the good-output event G_{f,n,p} as the event that R produces a valid witness within p(n) steps on the encoding of y = f(X_n). Count all encoding, preprocessing, arithmetic, reconstruction and verification costs, in the bit model. If R uses randomness, include its random coins in the event.

Construct A by computing the encoding, running R with a hard polynomial time limit and verifying its reconstructed witness. On failure return an arbitrary n-bit string. Then

    Pr[A successfully inverts f(X_n)] >= Pr[G_{f,n,p}].

Proof: every good-output event yields a correctly mapped and verified n-bit preimage within the prescribed budget. Other outcomes can only add to the success probability.

It is sufficient to prove:

    for every polynomial-time f,
    there exist a uniform reconstruction procedure R,
    a polynomial p and a positive integer c
    such that Pr[G_{f,n,p}] >= n^(-c)
    for infinitely many n.

This transfer lemma is elementary and unconditional; its distributional coverage premise is NOT established. No cryptographic hardness or universal efficiency follows merely from it.

The induced distribution must be used exactly: an output y has probability |f^{-1}(y) intersect {0,1}^n| / 2^n. Uniform sampling of encodings, selected satisfiable instances, finite experiments and empirical speedups cannot substitute for the quantified theorem.

## 5. Execution order

1. Recover and pin the exact T367–T371 statements in the authorized PNP proof ledger, including T370. Recheck assumptions, witness maps, uniformity, actual bit costs and unresolved obligations.
2. Identify the existing certified reconstruction domain. Do not write a competing solver or start a separate PNP research line.
3. Prove a distributional coverage bound for the induced encodings, or identify a rigorous obstruction to that particular transfer. Distinguish sufficient logarithmic parameter bounds from established distributional bounds.
4. Compose the witness map, capped reconstruction and verification. Prove the full quantifier order in Section 4, or retain OPEN status.
5. Seek independent adversarial review before any claim. Use Rust for any necessary synthetic mathematical checks; no real-world key recovery, no paid runs, no CI initiation and no subagent orchestration.

## 6. Acceptance and award gates

Accept a full negative resolution only after the general distributional coverage obligation or a stronger unconditional theorem is proved. A rigorous negative result about a specific reconstruction strategy is useful but does not establish OWF existence.

The official MathDB pilot includes JSP-001025. The individual tier and award amount remain unconfirmed; the USD 10,000 minimum has not yet been verified. No prize claim, external submission, or cost-incurring run is authorized by this transfer audit.

Public sources:
- https://mathdb.com/p/405776/existence-of-one-way-functions
- https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md
- https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md

PNP-001 remains unchanged. This record is a research transfer specification, not a proof of the open problem.
