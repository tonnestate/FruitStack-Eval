# JSP-001 — PR reuse audit (2026-12-15)

Scope: initial five PRs, from the 555-open-PR screening. No external code imported, no private methods published, no independent Lean build or Rust test executed.

## Rules

The organizer's legacy process compares the earliest valid original complete proof commit and independently checkable history, not PR opening dates. A later successful build is not sufficient to replace an earlier valid proof. The pilot has separate Solution, Lean and Exposition categories; each must satisfy its own authorship and qualification conditions. An external proof may support independent verification or a genuinely original eligible exposition, not a false authorship claim. A partial contribution is not itself a complete eligible Lean submission.

Sources: https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process.md ; https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md ; https://github.com/TheJustinSunPrize/awards/blob/main/CONTRIBUTING.md .

Organizer first-party documentation and record data are CC BY 4.0; scripts MIT. Third-party material retains its own terms. See https://github.com/TheJustinSunPrize/awards/blob/main/LICENSE-CONTENT . Verify each original source and any dependency before copying; preserve license notices and attribution.

## Pinned sources and proposed uses

| PR | Problem | Source revision / repository | License at revision | Proposed technical reuse | Award implication |
|---|---|---|---|---|---|
| 2192 | JSP-000653 | x2515102083/jsp-000653-lean @ b9e8a4e3f6bacc6f3ef76b7a2a97b2a104f0b663 | MIT | Exact subset-product collision test; coprime-block composition; finite certificate benchmark | Partial finite result only; main asymptotic theorem remains worth auditing |
| 1038 | JSP-000513 | yqian215-arch/jsp-000513-lean @ b547bf865b1943a3a21050e98a18265a8ae98019 | Apache-2.0 | Constraint-solving and graph-list-coloring benchmark; counterexample certificate | Complete formalization claimed; hold duplicate prize work |
| 1466 | JSP-000399 | hongjin-he/erdos-lean @ 131cefff65ca0e0627a1fde75ff62e4f2758b6a9 | Apache-2.0 | Fixed-order sum reconstruction and uniqueness lemmas as reference for moments and reconstruction | General theorem claimed; hold duplicate prize work |
| 5070 | JSP-000266 | rsturg/erdos-320-lean @ 93e88e53935c8a18c421425efa797576d895fd85 | Apache-2.0 | Exact rational subset-sum representation; asymptotic proof evaluation | Prior complete proofs disclosed; hold duplicate prize work |
| 5508 | JSP-000632 | jimmy00415/LeanOFCode_SYC @ b556e9bc6f16fe86b4dc4de3b2f4b0cc8e1719f0 | UNKNOWN: LICENSE at revision returned 404 | Read publicly described LCM-cutoff technique; do not copy code without license clearance | Complete theorem claimed; scope mismatch requires review |

PR URLs: https://github.com/TheJustinSunPrize/awards/pull/2192 ; https://github.com/TheJustinSunPrize/awards/pull/1038 ; https://github.com/TheJustinSunPrize/awards/pull/1466 ; https://github.com/TheJustinSunPrize/awards/pull/5070 ; https://github.com/TheJustinSunPrize/awards/pull/5508 .

## Concrete reuse candidate: compositional exact verifier

PR 2192 documents the core A={5,25,6,16,27,32,36,48}. It has eight elements and reportedly 256 distinct subset products. Let B be the twelve primes from 7 to 47 inclusive (all primes <=48 other than 2,3,5). Their prime supports are disjoint from A and one another. The union has 20 elements and 2^20=1,048,576 distinct products if the core is injective. This is a regression fixture with published provenance, not a new prize result.

General theorem: if positive integer blocks A_i each have injective subset products and mutually disjoint prime supports, the union has injective subset products. Unique factorization restricts any equality of products to each block; its injectivity then forces equality of the selected subsets. A verifier may check the blocks separately, without enumerating the full Cartesian product. This checks a given witness, not extremality or the asymptotic bound. A Rust implementation would need exact arithmetic or valuation vectors, support checks, bounded resource handling and tests; no implementation is claimed here.

Source: https://github.com/x2515102083/jsp-000653-lean/blob/b9e8a4e3f6bacc6f3ef76b7a2a97b2a104f0b663/STATEMENT.md (MIT; original author credited in repository).

## Evaluation treatment

Use public proofs as reference labels only after statement, scope, axiom and reproducibility audits. Separate proof-visible tasks (verification/repair) from blind tasks (independent solving). Public benchmark data may have been used in model training; never interpret success on it as proof of novel research capacity. Unaccepted PRs are not gold labels. Record author, commit, source date, license and independent check results. No paid runs or claims authorized by this document.
