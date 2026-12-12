# T132 — UCRPML: structure vs projection vs materialization (2026-11-29)

Status: **PROVED (known) for L01–L12 in the linear model; information bound L06 holds for arbitrary (nonlinear) decoders over F₂.** No transfer to general algorithms. T127.B(b) OPEN.

| Lean | Statement | Status |
|---|---|---|
| L01 `projection_law` | rank of a projection ≤ rank of the structure | PROVED |
| L02 `factor_lower` / `factor_exists` | rank factorization is minimal | PROVED |
| L03/L04 `delta_eq_quot`, `delta_grassmann` | δ(Q\|H) = rank[H;Q] − rank H = dim quotient = rank Q − dim(∩) | PROVED |
| L05 `delta_eq_ker_image` | δ = dim Q(ker H) | PROVED |
| L06 `info_lower_bound` | any decoder seeing Hx and b extra bits recovers Qx only if b ≥ δ | PROVED |
| L07 `info_achievable` | b = δ linear bits suffice | PROVED |
| L09 `projection_change`, `innovation_eq_quot` | observation innovation = quotient dimension | PROVED |
| L10/L11 `join_rank`, `join_insert` | JOIN-matrix rank = # common non-NULL keys; insert rule | PROVED (equality must be an equivalence on non-NULL keys; NaN/collation caveat) |
| L12 `Lcut_rank` | ρ(L) = 2^k − 1 | PROVED |
| UCRPML-7 | projection change with I = L = 1 invisible to net rank | REFUTES completeness of UCGRL-6 |

Caveat: information need δ is not a computation-time bound (L06 counts bits, not operations). DuckDB source (v1.5.5 = d8cdaa33) fetched; mechanism check not done — no claim that DuckDB uses cut rank.
