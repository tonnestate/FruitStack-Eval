# T313/T314 — recursive F₃ state compression and Boolean absorption (Claude, 2026-12-04)

Owner directives (2026-12-04): F₃ compression via p_ab = a²b − ab²; four-point constraint for adjacent interior
vertices; owner's rank-3 channel decomposition M_j; Boolean relational composition D² = J, DJ = JD = J, J² = J.
Lean (rc=0, logs in `audits/lean-hashbound-2026-12-03/`): `lean/T313_F3StateCompression.lean`,
`lean/T314_BooleanAbsorption.lean`. Rust: `checks/t313/elim.rs`, log `checks/t313/elim-2026-12-04.out`.

## Proved (Lean)
- `cyclic_sum`: p_ab + p_bc + p_ca = −(a−b)(b−c)(c−a). Not an identity (`cyclic_not_identity`); `deg3_elim`: it is 0
  exactly when an interior vertex with boundary neighbours a,b,c is extendable (not rainbow). `deg2_free`.
- `span_quadratic`: dim span{p_ij} ≤ |B|²; `constraint_mem_span`: all independent degree-3 eliminations lie in it.
  `sum_loses_zeros`: the span is linear, the conjunction of constraints is not — the quadratic bound is on the
  linear span, not on the solution set.
- `four_point`: owner's q = (a−b)²(c−d)²[1−(a+b−c−d)²] = 0 ⇔ the adjacent pair u,v extends. `missing`: missing
  colour −(a+b). `four_point_sigma`: on proper edges q = 0 ⇔ a+b ≠ c+d.
- Owner's decomposition verified: `M_channel` (M_j = indicator "proper edge, missing colour j"), `rank3_decomp`
  q = Σ_j M_j(a,b)M_j(c,d) as functions on F₃⁴, `rank3_minor` identity 3×3 minor ⇒ rank of ab|cd exactly 3.
- `JI3_det`: J − I over F₃ has det 2 ≠ 0: after channel contraction the reduced relation σ ≠ σ' has full rank 3.
- T314: `DD, DJ, JD, JJ, DmJ, DmD, JmJ`; `sp_closed`: closure of D under ∘, ⊓ is {D, J}; `sp_nonempty`: never the
  empty relation ⇒ series/parallel contraction cannot certify non-colourability. `mid_ok`: series witness.
  `fooling`: Boolean rank of D is 3; J rank 1 — a k-fold product has rank 3^k with factorised size O(k).

## Rust (exact, decides and reconstructs; one run per family)
Phase 1 absorption (degree ≤ 2 peeling = D∘D = J). Phase 2 recursive F₃ relation elimination on the 3-core with
pre-contraction removal of non-dependent coordinates and absorption of constant tables; reverse reconstruction.
Results: cycle:1001 and planted:60 fully absorbed; K4, W7, Grötzsch, circ(13;1,5) infeasible; W8, Petersen,
gp(50,3) coloured and verified. Max arity 4→9 and matricisation rank 3→27 grow with the elimination width;
planted:300:40 exceeds arity 10 (undecided at cap).

## Recursive closure — what holds and what does not
- Closed: after channel contraction the reduced constraints are again disequalities over F₃ (`four_point_sigma`,
  `JI3_det`): the representation class is invariant. This is also why no compression occurs: it is 3-COL again.
- Local rank 3 is exact; ranks multiply across a matching cut (T312 `kron_det_ne`), and the Rust tables grow with
  elimination width (cost 3^width). A global rank bound remains open; for unbounded-width 3-cores no polynomial bound
  follows from T313/T314. No P = NP claim.
