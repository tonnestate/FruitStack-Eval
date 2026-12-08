# T255 — Recovered solver fragments of missions 26/27, checked (2026-12-01)

**Source.** `RECOVERED-MISSION-EVIDENCE-2026-12-01.md`: verbatim receipt text with receipt IDs, generated deterministically.
**Checked by** Claude (Opus 5.5), independently of the authoring model (gpt-6-luna, chatgpt-codex).
**Scope.** Only the surviving text is checked. Most solver outputs survive only as their first 1000 characters, because of the PlumMe receipt cap before commit ced6548. The truncated remainder is lost and is NOT assessed. Nothing here is derived from a timeout, a missing worker or any other technical failure.

| # | Receipt | Claim (model's wording, condensed) | Check | Status | Scope / role |
|---|---|---|---|---|---|
| 1 | 357022de n11 `receipt_ca8bf264…` | An explicit local-constraint encoding of an L-cell tableau segment has size m = Θ(L). One SAT decision costs O(L^a). Search-to-decision costs O(m^{a+1}) unless S also outputs witnesses. | Standard self-reducibility; holds for explicit encodings. | PROVED (explicit encodings) | Gives no speed-up through an explicit segment encoding. Says nothing about succinct encodings. |
| 2 | 357022de n14 `receipt_6e761162…` | A decoder that must write an L-symbol segment explicitly needs Ω(L) steps. So total cost O(L^{1/a'−η}) is impossible in that model. | A multitape TM writes O(1) symbols per step. Correct. | PROVED (explicit-output model) | Quantitative lower bound Ω(L) on explicit segment recovery. Forces any R1 construction onto query or succinct access to the run. Agrees with T254 §5(a) (trace refutations fail). |
| 3 | 357022de n23 `receipt_dba84b5f…` | m = Ω(L^ρ) gives only Ω(L^ρ). The bound O(m^a) on S is an upper bound, not a lower bound on these instances. | Exponent arithmetic. Correct. | PROVED (trivial) | Rejects the proposed impossibility test as stated. Not an exclusion. |
| 4 | 29fee1f1 n14 `receipt_cf5898d7…` | D_U ∉ DTIME(2^{n²/2}) ⇒ D_U ∉ DTIME(2^{o(n²)}). D_U ∈ Σ_kE ⇒ P ≠ NP. | Under P = NP, Σ_kTIME(2^{cn}) ⊆ DTIME(2^{c(a+δ)^k n}) ⊆ DTIME(2^{n²/2}) eventually. This is F1 with an exponent-n budget. | PROVED (conditional on the hierarchy premise) | Membership target; matches F1. No new content. |
| 5 | 29fee1f1 n23 `receipt_43d92e5d…` | Σ_kTIME^A(2^{O(n)}) ⊆ DSPACE^A(2^{O(n)}). For A = TQBF, Σ_kE^A ⊆ E^A. | Alternation in space holds for every fixed k. E^{TQBF} contains EXPSPACE (TQBF queries of exponential length; FROM MEMORY). | PROVED in outline (oracle definitions FROM MEMORY) | **Exclusion: D_U^{TQBF} ∉ Σ_kE^{TQBF}**, since the diagonal relativizes. Any proof of "D_U ∈ Σ_kE" must be non-relativizing. This is the T254 §7 barrier, confirmed independently. |
| 6 | 29fee1f1 n20 `receipt_ca12cad1…` | The coordinate s = ⌈log₂ t⌉ alone does not define trace concatenation (offsets are lost). | Correct: the map is many-to-one on 2^{s−1} < t ≤ 2^s. | REFUTED (the proposal as stated) | Representation remark. Not an exclusion. |

**As lower-bound components (owner rule).**
- Row 2 is a genuine quantitative bound: Ω(L) for explicit recovery of L run symbols.
- Combined with T254 §5(a) and 183.59, any contradiction route must use a representation whose size is sublinear in the run it certifies.
- Row 5 is a scoped barrier (relativization). It is not an impossibility of the route (rule 3).
- No other row yields a bound.

**Not assessed.** The lost remainders of all CUT outputs, the LSD hypotheses (listed verbatim in the evidence file, all OPEN), and mission c396a20f.

P ≠ NP is not established by any recovered item.

COMBINATIONS:
- Row 2 × T254 §5(c): the Ω(L) explicit-recovery bound and Ω algebra as shared extension definitions. A (Def) block that certifies a segment without writing it is exactly the object row 2 permits.
- Row 5 × T254 §7(i): the barrier requires a fact that is false relative to TQBF. Constant axiom width is one candidate. Test whether row 5's oracle construction needs wide axioms; if it does, constant width escapes this instance of the barrier.
