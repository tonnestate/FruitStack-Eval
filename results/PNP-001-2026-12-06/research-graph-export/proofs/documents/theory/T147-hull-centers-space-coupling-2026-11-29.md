# T147 — Hull centers and space coupling (2026-11-29)

Status: **PROVED** (rules), **CONFIRMED** (measurements, checks/T147_hull_centers.py, T147b_controls_families.py). Not FruitStack-verified. T127.B(b), (40a), (8) remain OPEN.

## Objects
- Z_L: echelon basis in F2^{d+2}; (f,v) ∈ Z_L means h_L(f+v) = 0. Z_L ∋ (0,l) for l ∈ L.
- Hull L̂ = {v : (0,v) ∈ Z_L}; h_L = h_{L̂}.
- (1,0) ∈ Z_L ⇔ h_L = 0.
- Owner identity Σ_odd h_{L+⟨a_i⟩} = h_{L+⟨Σa_i⟩} is the linearity of Z_L.

## Space coupling (one rule, PROVED)
M ⊆ L̂ ⇒ Z_M ⊆ Z_L.

Proof: h_L h_M = h_{L̂+M} = h_L; for (f,v) ∈ Z_M, h_L(f+v) = h_L·h_M(f+v) = 0.

## Zero registration
h_L = 0 ⇒ for each hyperplane H of L and l ∈ L∖H: (1,l) ∈ Z_H.

## Measurements
- owner28: REFUTED, with 88 basis extensions, 28 space couplings, 688 containment tests, 0.007 s.
- owner12: REFUTED, with 13 basis extensions.
- Gadgets n3/4/6/7/8: REFUTED.
- Gadget n5 (satisfiable): TIME_CAP, caused by the R2 stall centers (blow-up).
- Planted satisfiable instances: 0/36 refuted.

## Defect found in T150 (2026-11-29)
START omits the degenerate clause space W = {0}, i.e. x_a = x_b = 1 as forms, h_W = 1 = 0.

On such instances the closure reports a false "fixpoint". Refutations are unaffected; only fixpoint claims are. Fixed in checks/T150a_counting_family.py (`Fix.run_fix`).
