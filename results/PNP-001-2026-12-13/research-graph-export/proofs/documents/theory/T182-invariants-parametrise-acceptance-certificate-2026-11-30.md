# T182 - Inductive invariants parametrise the acceptance certificate space Z(x) (Opus 5.5, 2026-11-30)

Author: Claude (Opus 5.5), on the owner's instruction (2026-11-30): "return to the acceptance certificate 1 − o = Σ(h_g−c_g)λ_g and its syzygy space; use T176–T181 as compression tools; no new invariant, no new certificate language". NOT independently reviewed. P != NP is NOT claimed.
Base: T175 (identity, Lemma 175.2, Prop 175.4), T177 Lemma 177.2, T180 Remarks 180.1/180.4, T181 (affine checks, Remark 181.6).

## 0. The question
- Z(x) = {λ : 1 − o = Σ_g (h_g−c_g)λ_g} = −L + Syz (T175 Prop 175.4 b).
- OBL-Ω asks for λ* ∈ Z(x) whose membership in Z(x) is *verified* deterministically within τ1. By T175 Lemma 175.2, pointwise checks off c* need a global constraint Φ.
- This note shows that the tools of T177–T181 *are* such constraints Φ. They select structured points of Z(x).

## 1. Theorem 182.1 (invariant multipliers; PROVED; checked)
- Setting:
  - Layered circuit: z_0 = x, and layer t+1 gates c_g read only layer t, so h_g = U_{t,g}(z_t).
  - (χ_t)_{t≤T}: 0/1 functions on layer configurations with χ_0(x) = 1;
    - (inductiveness) χ_t(z) = 1 ⇒ χ_{t+1}(U_t(z)) = 1 for *all* z;
    - χ_T(z) = 1 ⇒ o(z) = 1.
  - Π_t = ∏_{s≤t} χ_s(z_s).
  - For gate g = coordinate i of layer t+1:
    - D_gχ_{t+1} = χ_{t+1}(h_{<i}, 1, c_{>i}) − χ_{t+1}(h_{<i}, 0, c_{>i}), where h_{<i} are the computed values at positions < i of layer t+1 and c_{>i} the free variables;
    - λ^χ_g = (1 − o)·Π_t·D_gχ_{t+1}.
- Statement: on the whole Boolean cube of gate variables,
  - 1 − o = Σ_g (h_g − c_g)λ^χ_g, so λ^χ ∈ Z(x).
- Proof:
  - Telescoping gives 1 − Π_T = (1 − χ_0(x)) + Σ_t Π_t(1 − χ_{t+1}(z_{t+1})), and the first term is 0.
  - Split Π_t(1 − χ_{t+1}(z_{t+1})) = Π_t(1 − χ_{t+1}(U_t z_t)) + Π_t(χ_{t+1}(U_t z_t) − χ_{t+1}(z_{t+1})).
    - The first part vanishes identically by inductiveness.
    - The second part is Σ_{g∈layer t+1} (h_g−c_g)·Π_t·D_gχ_{t+1}, by coordinate telescoping on Boolean arguments.
  - Finally 1 − o = (1−Π_T)(1−o) + Π_T(1−o), and Π_T(1−o) ≡ 0 because χ_T ⇒ o.
  - The identity holds over ℤ on Boolean points, hence over F_2 and F_3.
- Check: script `T182/invariant_multipliers.py` covers 300 random layered circuits of width 2 and depth 3 with AND/XOR/OR/NOT gates, restricted to accepted inputs.
  - Invariants tested: the trace invariant {z*_t}, the exact backward invariant Q_t, and random inductive chains between them.
  - Every Boolean assignment of the gate variables is checked.
  - Output: "invariant-multiplier identity checks 166144 bad 0".

## 2. Consequences (PROVED)
- **182.2 (the extremes of Z(x)).**
  - χ_t = [z = z*_t], the trace invariant, gives the LFC/trace certificate (T174).
  - χ_t = [z ∈ Q_t] = F_t, the partial contraction of T175 §1, gives a certificate built from the same functions as the canonical −L. The two differ by an element of Syz.
  - Every inductive invariant between these extremes gives a point of Z(x). T177–T181 (deterministic, witnessed, coordinate, affine invariants) are thus parametrisations of subsets of Z(x), not detours from it.
- **182.3 (verification).**
  - The identity of Theorem 182.1 never has to be expanded. Its validity follows from local checks:
    - χ_0(x) = 1;
    - inductiveness per (t, z), or per (t, z, w) for witnessed invariants (T180 §5), or by the O(s²) coefficient test for affine invariants (T181);
    - χ_T ⇒ o.
  - These checks are exactly the global constraint Φ that T175 Lemma 175.2 requires. They are deterministic and unconditional.
- **182.4 (OBL-Ω restated on the certificate).**
  - Within invariant-induced certificates, OBL-Ω asks for λ^χ ∈ Z(x) for D_U with χ evaluable (or witness-checkable) in 2^{O(n)}.
  - The multipliers λ^χ are then evaluable at any point at cost O(t)·T_χ. That cost is *not* needed for verification (182.3).
- **Not proved:** that every λ ∈ Z(x) arises from an invariant, i.e. whether Syz contains compact certificates beyond invariant-induced ones. NOT_EXAMINED.

## 3. Status
- Theorem 182.1, Consequences 182.2–182.4: PROVED (166144/166144).
- Converse (every certificate is invariant-induced): NOT_EXAMINED.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS: T175-Z(x) + T177-invariants -> RESULT (Thm 182.1 invariant multipliers λ^χ ∈ Z(x)); trace/backward extremes -> RESULT (182.2 LFC and partial-contraction certificates as endpoints); invariant checks + T175-Lemma175.2 -> RESULT (182.3 checks = global constraint Φ); compact χ for D_U -> OPEN (OBL-Ω); Syz beyond invariant-induced certificates -> NOT_EXAMINED

## Correction 2026-11-30 (T183 §0)
- §0 and 182.2: Z(x) = +L + Syz, not −L + Syz (sign corrected in T175). Theorem 182.1 is unaffected.
