# T146 — Linear triple rule: owner counts reproduced, complete demand-driven generator (2026-11-29)

Status:
- **CONFIRMED (independent re-computation):** 18 → 57 (+39) → 375 (+318) two-dimensional zero subspaces, 36 one-dimensional, 56 contradiction triples. No variable assignments were used.
- **PROVED:** the rule and the completeness of the demand generator.
- Not FruitStack-verified. T127.B(b), (40a), (8) remain OPEN.
- Check: checks/T146_linear_triple_rule.py → T146_linear_triple_rule_results.json.

## Rule L(k), linear
A target K of dim k is zero if there are three existing zero subspaces A, B, C with:
- K+A, K+B, K+C pairwise distinct,
- each of dim k+1,
- together spanning dim k+2.

Proof: in V/K the three lines are the three nonzero points of a plane, so K+C = K+⟨a+b⟩. Then h_K = h_{K+A} + h_{K+B} + h_{K+C} by R3, and this equals h_K h_A + h_K h_B + h_K h_C = 0 by R2.

Subspaces containing the constant 1 are neither used as A, B, C nor counted.

## Difference from T145 (53 / 80): explained, no rule is wrong
The T145 "linear rule" used the trivially zero subspace U+⟨1⟩ as a third member. That makes it an **affine** rule, giving the conclusion U+⟨1+a+b⟩. The owner rule uses only existing zeros, giving the conclusion U+⟨a+b⟩ type. These are two different, individually correct rules on the same objects; the different counts come from that.

The coupling (T144 / T145 §2) is a third rule: affine, through complementary conditions c and 1+c.

## Demand-driven generation: PROVED complete
Case analysis on the lines K∩A, K∩B, K∩C:
- (i) two distinct lines a ≠ b from different zeros give K = ⟨a,b⟩;
- (ii) one common line a, with A = ⟨a,a'⟩, B = ⟨a,b'⟩, C = ⟨a,c'⟩: the plane condition says a'+b'+c' ∈ K, so K = ⟨a, a'+b'+c'⟩.

No other case exists, so (i) ∪ (ii) contains every derivable K.

Checked: the candidates are 231 (round 1) and 1223 (round 2) instead of 10,668. The derived sets are identical to the full scan (39 and 318).

An earlier generator with only case (i) missed some zeros.

## Cost (full scan, for comparison)
21,515 candidates, 42,313 pair checks, 9.1 s.
