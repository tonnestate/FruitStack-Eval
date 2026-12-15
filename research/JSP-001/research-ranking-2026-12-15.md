# JSP-001 technical ranking — 2026-12-15

Preliminary source-based shortlist, not a financial eligibility ranking. The 293-row candidate pool was screened at catalog metadata level; 21 entries receive individual dispositions here, 272 remain pending independent assessment. All individual prize amounts and Middle Tier assignments are unknown. No research run or kernel verification was performed; no internal complete proof is asserted.

Scores (0–5, expert ordinal estimates): method reuse 30%, remaining mathematical work 25%, ease of Lean 20%, competition position 15%, published proof availability 10%. Higher is better; sum divided by five. Not probabilities or percentages complete.

| Rank | JSP | Criteria | Score /100 | Work and blocker |
|---|---|---|---:|---|
| 1 | JSP-000653 | 4/3/3/3/5 | 70 | Distinct subset products; exact valuation-vector encoding, published asymptotic upper bound remains |
| 2 | JSP-000513 | 4/3/2/3/5 | 66 | List multicoloring counterexample; universal list-colorability and finite obstruction must both be verified |
| 3 | JSP-000632 | 4/2/2/2/5 | 58 | Subset-sum avoidance; exact source statement and asymptotic lower/upper bounds |
| 4 | JSP-000266 | 4/2/2/1/4 | 53 | Distinct reciprocal subset sums; existing conditional formal work, scope and axioms unresolved |
| 5 | JSP-000399 | 4/2/2/1/3 | 51 | Recovery from k-sums; many special cases already formalized; general theorem scope must be confirmed |
| 6 | JSP-001019 | 2/1/1/1/5 | 34 | Prime support of powers minus one; published deep number-theoretic proof |

## Evidence and concrete obligations

- JSP-000653: https://arxiv.org/abs/2501.02695 . Let A consist of primes <= N and their squares <= N. Unique factorization makes all subset products distinct (each prime exponent 0,1,2,3); lower bound pi(N)+pi(sqrt(N)). General collision equivalence: integer valuation matrix V has Vd=0 for nonzero d in {-1,0,1}^k. GF(2) alone does not preserve this property. Published upper bound still needs formalization. Exact statement: https://www.erdosproblems.com/795 .
- JSP-000513: https://doi.org/10.19086/aic.10811 . Need exact published graph, universal 4-list colorability and existence of an 8-list assignment obstructing disjoint 2-color choices. Palette renaming makes first obligation finite, not necessarily small. https://www.erdosproblems.com/632 .
- JSP-000632: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/771.lean . Formal statements have proof holes; lower bound and upper bound require their own asymptotic arguments. Check catalog wording against exact theorem.
- JSP-000266: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/320.lean . Main theorem has a proof hole. Scale finite reciprocal sums by lcm(1,...,N) for exact integer collisions; does not establish asymptotic theorem. Related conditional formalization requires scope and axiom audit.
- JSP-000399: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/494.lean . Several special cases link external proofs, general eventual uniqueness remains a proof hole in this source. Verify award scope and priority.
- JSP-001019: Corrales-Rodriganez and Schoof, 1997, https://doi.org/10.1006/jnth.1997.2114 . Finite prime factor tests do not establish the universal support theorem; external proof check incomplete.

## Do not start overlapping formalizations

Corresponding core statements already have external formal evidence; exact award scope and kernel/axiom checks still required before any final claim:
- JSP-000301: [Erdos 365](https://www.erdosproblems.com/365); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/365.lean).
- JSP-000385: [Erdos 473](https://www.erdosproblems.com/473); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/473.lean).
- JSP-000598: [Erdos 730](https://www.erdosproblems.com/730); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/730.lean).
- JSP-000673: [Erdos 816](https://www.erdosproblems.com/816); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/816.lean).
- JSP-000690: [Erdos 834](https://www.erdosproblems.com/834); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/834.lean).
- JSP-001018: [Erdos 1213](https://www.erdosproblems.com/1213); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/1213.lean).
- JSP-000698: [Erdos 842](https://www.erdosproblems.com/842); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/842.lean).
- JSP-000393: [Erdos 485](https://www.erdosproblems.com/485); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/485.lean).
- JSP-000252: [Erdos 297](https://www.erdosproblems.com/297); [formal statement register](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/297.lean).

## Hold and defer

- JSP-000179: related formal lower and upper bound evidence; scope/axioms check before duplicate work. https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/186.lean
- JSP-000267: source labels exact asymptotic problem open despite JSP solved tag; do not treat existing bounds as complete. https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/321.lean
- JSP-000035 (Catalan), JSP-000036 (modularity), JSP-000018 (moving sofa), JSP-000085 (discrepancy): defer due to large mathematical/library dependency burden; this is not a determination that no external Lean proof exists.

Priority: 653 then 513 for zero-cost statement, proof-source and eligibility audit. All prize eligibility remains HOLD. No proprietary work published. The 272 remaining entries have no individual assessment in this ranking.
