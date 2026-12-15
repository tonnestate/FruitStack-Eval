# JSP-001 — Justin Sun Prize eligibility evaluation

Snapshot: 2026-12-15. Status: INITIALIZED; no research run or prize claim authorized by this record.

## Objective

Evaluate the official problem catalogue against individually advertised awards, existing scientific results and reproducible evidence. Minimum target: USD 50,000 per problem across still-eligible contribution categories. Do not equate catalogue membership, an empty claim cell, a claimed proof, or a tier maximum with an available payment.

## Verified initial register

The organizer explicitly identifies these seven Pinnacle problems at USD 1,000,000 each. Advertised category allocations per problem: solution 500,000; Lean 300,000; exposition 200,000. Each is conditional on qualification. In the pilot register checked on the snapshot date, all three claim cells for these seven were empty (no public record, not proof of availability).

| JSP ID | Problem | MathDB ID | Total USD | Screening status |
|---|---|---:|---:|---|
| JSP-000001 | Riemann hypothesis | 315854 | 1000000 | MathDB marks solved; independent validation and category priority required |
| JSP-000002 | P versus NP | 315853 | 1000000 | Open on MathDB; assess existing proof coverage |
| JSP-000003 | Birch–Swinnerton-Dyer | 315850 | 1000000 | Progress reported; assess exact scope |
| JSP-000004 | Hodge conjecture | 315851 | 1000000 | Progress reported |
| JSP-000005 | 3D Navier–Stokes existence and smoothness | 315852 | 1000000 | Open on MathDB; check reported external results independently |
| JSP-000006 | Yang–Mills existence and mass gap | 315855 | 1000000 | Claim cells empty; scientific status to be independently checked |
| JSP-001023 | Global Langlands functoriality | 405775 | 1000000 | Claim cells empty; scientific status to be independently checked |

## Financial screening

The pilot has 50 entries: seven Pinnacle, eight Tier 1 (up to USD 65,537 each), nine Tier 2 (up to USD 5,040 each), and 26 Tier 3 (up to USD 1,729 each). Tier 2 and Tier 3 fail the per-problem threshold. Tier 1 remains HOLD until exact individual amount and eligible categories are documented: solution plus Lean is 80%, requiring a total of at least USD 62,500; all three require at least USD 50,000. No single Tier 1 category meets the threshold. No unspecified legacy prize is included in the qualified pool.

## Specific watch items

- JSP-001033, matrix multiplication exponent two, MathDB #346080: HOLD — individual award not verified. MathDB reports a competing November 2026 claim of omega = 9/4, with independent confirmation of the lower bound outstanding. Verify exact arithmetic model, proof and formalization before considering any duplicate research.
- JSP-000007, Poincare conjecture: HOLD — exact individual amount not verified here; the current public pilot register already marks Lean as Awarded. Blank solution/exposition cells do not establish eligibility.

## Evaluation tasks and acceptance gates

1. Import all 50 pilot IDs and category claim states, plus source revision/time; retain the broader catalogue for screening only. Record each individual advertised dollar amount or UNKNOWN. Do not infer price tier from row order.
2. Check original theorem statements and independent literature; distinguish OPEN, PARTIAL, REPORTED, ACCEPTED and FORMALLY_VERIFIED. Keep scientific status independent of award status.
3. For each category, check original contribution, priority, post-2026-01-01 requirement where applicable, Lean gate, and exact scope. Treat competing claims as risk, not automatic disqualification.
4. Calculate eligible amount using only verified individual amounts and categories; mark unknown inputs HOLD. Never report expected or secured revenue from advertised maximums.
5. Before any new research, compare against existing authorized proof ledgers and implementations; document exact theorem, assumptions, field, quantifiers, proof gaps, and prior negative results. No duplicate work. Do not publish private materials or initiate existing projects' agents.
6. Independent adversarial verification and kernel checking for formal proofs. No cost-incurring run, public submission, or disclosure of proprietary methods without owner authorization. Local/free-only evaluation; new experimental implementations in Rust, Lean for formal verification.

Record format for subsequent evaluations: jsp_id, mathdb_id, statement_url, source_revision, checked_at_utc, advertised_total_usd, solution_usd, lean_usd, exposition_usd, category_claim_status, scientific_status, competing_claims, priority_evidence, exact_scope, remaining_obligations, decision, reason. Unknown values remain null, not zero.

## Public primary sources

- https://www.hejustinsun.com/prize/mathdb — individual Pinnacle identification, tiers and category shares
- https://github.com/TheJustinSunPrize/awards/blob/main/problems/mathdb-pilot.md — category-specific public register
- https://github.com/TheJustinSunPrize/awards/blob/main/docs/award-process-mathdb.md — rules and verification gates
- https://github.com/TheJustinSunPrize/awards/blob/main/problems/README.md — broader catalogue
- https://mathdb.com/database?prize_program=justin_sun — scientific status labels
- https://mathdb.com/p/i6365ff3de7c/the-matrix-multiplication-exponent-equals-two — exact matrix multiplication statement and reported competition

This is a public-source evaluation specification, not a proof, claim, or certification of eligibility. Source revisions and the full row-level financial register are still pending. No private research is included.
