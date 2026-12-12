# T200 — Kernel-direction elimination over F_3: unification with T191 §9 and T199 (2026-12-01)

**Source.** Owner message of 2026-12-01: kernel-direction elimination, the "battleship" principle, consolidation of D-018, the XOR cancellation, Universal Blow-up, the δ-contraction and T138–T198.

**Worked by** Claude (Opus 5.5). Evidence for the counts: `checks/T191/fillin.out` (T191 §9).

**Scope.** No new branch; this is consolidation only. D_U, Ω and the clocks are unchanged; 40A is untouched.

**Setting.** Az = 1 over F_3 with the condition z_i ≠ 0 for all i (T199 §1, the D-018 form).

## 1. The owner's rule (PROVED)

- Let b ∈ ker A, and let z' be a point of the solution coset, modulo b.
- The fibre {z' + tb : t ∈ F_3} contains a point with every coordinate nonzero ⟺ (a) and (b) hold:
  - (a) z'_i ≠ 0 for every i ∉ supp(b);
  - (b) the forbidden values t_i = −z'_i / b_i (i ∈ supp b) do not cover F_3.
- The condition is invariant under z' ↦ z' + sb, so it is well defined on the quotient.
- **Elimination of b:** replace the condition z_i ≠ 0 on supp(b) by the fibre condition (b), then pass to the quotient by ⟨b⟩.

## 2. Unification (PROVED)

Write w_i = z'_i / b_i. Then (b) says that the values (w_i)_{i ∈ supp b} **do not exhaust F_3**. This is a k-ary relation, k = |supp b|, with 3^k − 3!·S(k,3) = 3·2^k − 3 admissible tuples.

| k = weight of b | admissible tuples | meaning |
|---|---|---|
| 1 | 3/3 | zero column: free variable |
| 2 | 9/9 | proportional columns: exactly T199 contraction (b = e_j ∓ e_i) |
| 3 | 21/27 | "not all distinct" = owner's t_1=t_2 ∨ t_1=t_3 ∨ t_2=t_3 |
| 4, 5 | 45/81, 93/243 | |

- **Weight ≤ 2:** kernel vectors of weight ≤ 2 are exactly zero columns and proportional column pairs. So the owner's rows 1–2 are the T199 contraction, recursive version included; nothing new.
- **Weight ≥ 3:** the relation "uses ≤ 2 of the 3 values" with counts 21/27, 45/81, 93/243 is **identical** to the fill-in of degree-k vertex elimination in 3COL (T191 §9). Kernel-direction elimination and vertex elimination are the same operation.
- **Fill-in.** From weight 3 on, elimination creates a genuine non-linear k-ary constraint. The problem then stops being of the form "Az = 1, z ≠ 0" and becomes a general CSP over F_3.
  - Every further elimination has to compose these relations (owner, correct).
  - This is bucket elimination: its cost is the size of the composed relations (T191 §9; RustedDuck bounded_width.rs). The relation's size, not the number of linear conditions, is what grows.
- **On the 3COL encoding:** b = e_{x_{v,c}} − e_{x_{v,c'}} − Σ_u e_{s_{uv,c}} + Σ_u e_{s_{uv,c'}} lies in ker A and has weight 2 + 2·deg(v). This is a construction only; minimality is not claimed.
  - Weight ≤ 2 does not occur (T199 R3, §5).
  - So every elimination on the original matrix immediately creates fill-in.

## 3. Cost classification (PROVED; as T199 §3)

- The owner's bound T ≤ K + S^{O(1)} under P = NP holds: the residual existence problem of size S is an NP question.
- The condition K + S^{O(1)} = 2^{o(n²)} with K computed without an oracle is (B) with k = 1, i.e. D_U ∈ NTIME(2^{o(n²)}). Under P = NP it is false (hierarchy); unconditionally it is OPEN and non-relativising (T190 Cor 190.3).
- S includes the composed fill-in relations. No law in the corpus keeps them compact on Ω (owner §7, correct).

## 4. Verdict

- The owner's elimination rule is CONFIRMED.
- It unifies T199 (weight ≤ 2) and T191 §9 (weight ≥ 3) into **one** operation. Its non-linear part is exactly the fill-in relation "≤ 2 values", of size 3·2^k − 3.
- What remains open is the same as before: compact access to the composed relations on Ω, i.e. (B).
- No contradiction; P ≠ NP not claimed.

## 5. Independent review (Codex, 2026-12-01)

**CONFIRMED:** the fibre rule, the count 3·2^k − 3, the weight ≤ 2 characterisation, the identity with T191 §9, and the 3COL kernel vector.

**Corrections accepted:**
- **"General F_3 CSP": GAP.** Narrowed to "a CSP over F_3 with non-linear fill-in relations". That arbitrary F_3 relations arise is not shown.
- **3COL kernel vector.** The weight 2 + 2·deg(v), and the statement that every elimination creates fill-in, assume no isolated vertices.
- **"No corpus law keeps fill-in compact".** This is an observation about the scope of the corpus, not a theorem.
