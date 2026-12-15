# YM-001 — mass gap: exact open obligations

Snapshot checked 2026-12-15 against public YM-001-research main at commit 37f259d57684d80fede09472578eafa1a506bc25. The research log reaches D270 on 2026-12-14; README and CHATGPT.md still summarize D259. This snapshot follows the later log and does not change the authoritative ledger. Status: OPEN. Neither Theorem A nor the continuum mass gap is established by the current inventory.

## Proof frontier

R1-a / UV bound and R2 are closed only relative to the named external manuscript lemmas and assumptions; R2 frozen. The main R3 objective on the physical trajectory remains

limsup_(a→0) D4(a) < log(450/449),
D4=16 log Z_L−log Z_(2L).

The D263 weighted recursion and residual criteria are conditional entry-to-contraction tools, not proof of entry. The current strong-coupling result (D265 and 2026-12-14 consolidation, Satz C) controls finite Wilson tori with G in {SU(2),SU(3),G2}, bare beta ≤ 4.3e−4, L≥8, rho=424 e (exp(beta)−1)≤1/2. Under the external KP and standard moment inequalities, the log records

D4 ≤ 1728 L^4 rho^(4L) < 1/320,
m_lat,k ≥ 4 log(1/rho) − (log 1728+4 log L)/L ≥ 0.80.

These are lattice-unit, restricted-regime statements. The dyadic recursion also uses a cited external step. The numerical endpoint at rho=1/2 and L=8 is 1728*8^4*2^−32=0.00164794921875. No continuum conclusion follows. The UV trajectory uses beta_hat_0≥2^224, disjoint from the bare strong-coupling domain; these are not interchangeable couplings.

## OPEN 1 — M1′ (D268 §3): exact bridge

A finite sequence of exact RG steps must transport the stage-0 theory into a regime where the actual effective action satisfies the following documented sufficient conditions:

a. Gauge invariance and polymer Haar-vanishing property.
b. KP activity bound with decay factor at most 1/2, using the actual effective polymer shapes.
c. Reflection positivity in each direction for the effective measure.
d. Absolute torus-defect bookkeeping, with available error budget 1/320−B_UV.
e. Negative control: at weak coupling in compact U(1), at least one of (a)–(d) must fail.

None of (a)–(d) has been established for the produced effective action in the ledger. Approximate MK flow is not the required exact RG, and a Wilson one-plaquette bound cannot simply be assigned to a multibody effective action. O-cross is the missing controlled intermediate-coupling window; R3-X and OBL-1ab are distinct sufficient routes, NOT proved equivalent (D268 §2). M1′ is a sufficient bridge to the current certificate, not an asserted necessary condition for every possible proof of the Clay problem.

## OPEN 2 — B-COMPAT(ii) / D155-T1ALPHA

Separate uniformity obligation in the subsequent continuum transfer: fixed bare coupling along the relevant subsequence; see D269. Closing M1′ alone does not close this obligation. No direct implication from the existing strong-coupling certificate to the full continuum theorem.

## Stop and verification state

D269 says the existing inventory cannot finish A or the continuum mass gap. D270 reports no mathematical advance; it is not an independent impossibility theorem. No new research cycle initiated. Previous Lean checks are reported in the source repo, not reproduced in SEP; finite and abstract certificates do not certify the missing physical bridge. Do not equate reported external existence results with an accepted solution of the Clay mass-gap problem.

Primary source links:
- [Latest research log](https://github.com/tonnestate/YM-001-research/blob/37f259d57684d80fede09472578eafa1a506bc25/protocol/RESEARCH-LOG.md) (D263–D270 and 2026-12-14 consolidation).
- [Register](https://github.com/tonnestate/YM-001-research/blob/37f259d57684d80fede09472578eafa1a506bc25/REGISTER.md).
- [R3 exclusions](https://github.com/tonnestate/YM-001-research/blob/37f259d57684d80fede09472578eafa1a506bc25/protocol/R3-EXCLUSIONS.md) (earlier dated snapshot; failed implementations not universal impossibility).
- [Residual certificate](https://github.com/tonnestate/YM-001-research/blob/37f259d57684d80fede09472578eafa1a506bc25/formal/YM001/ResidualCert.lean).
- [Clay official problem](https://www.claymath.org/millennium/yang-mills-the-maths-gap/).

This is a summary of already public research, not a copy of private computations or a new proof.
