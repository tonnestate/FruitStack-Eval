PROOF LEDGER of this problem (kept across missions; 86 entries from 17 missions). It records what is PROVED, what is only observed and what is open. RULE: a statement that is not PROVED or CITED here must never be used as an established premise. You may use it as an explicitly named OPEN ASSUMPTION - your result is then conditional on it.
HYPOTHESES on file, not proved:
  - Answer to "YM-001 Iter 01 OBL-SPACE. Y_i^(L) = tr Sigma_i^(L) depends on the two neighbour paths on [-L,L]. In space the full paths form a nearest-neighbour Markov chain. TASK: prove or refute |Cov(Y_i^(L),Y_j^(L))| <= C exp(aL - b d/L^p) for |i-j|=d, uniforml
  - Rare configurations with very large conditional covariance \(s_i\) can make the averaged spatial transfer contraction arbitrarily weak as \(n\) grows, violating every bound with fixed \(a,b,p\).
  - The covariance bound holds only if the maximum eigenvalue s_i of the local covariance matrices satisfies sup_i s_i ≤ S0 for some fixed S0 independent of n; otherwise the bound fails.
  - No constants C,a,b,p exist that satisfy the bound |Cov(Y_i^(L),Y_j^(L))| ≤ C exp(aL−b d/L^p) for all i,j with |i−j|=d, uniformly in n, because the Gaussian mixture structure allows a global soft mode that decays only algebraically with d.
  - The covariance bound |Cov(Y_i^(L),Y_j^(L))| ≤ C exp(−c d/L) holds for all i,j with |i−j|=d, uniformly in n, when the chain is in the SU(2) model with g=1 and the local Gaussian variances s_i are uniformly bounded.
  - A bound with \(p=1\) may hold even when no such bound holds for \(p<1\), because the spatial Markov property can produce exponential decay in the number of intervening sites while temporal localization only contributes an \(L\)-dependent prefactor.
REFUTED:
  - OPEN: Es ist offen, ob sup_n λ_max(M(t) auf even mean‑zero L²) ≤ 1‑η gilt.
  - Im Abelianfall (ohne Kommutator) ist das Modell gapless; die Phononen haben Dispersion ω(q) = 2 g √(2 κ) |sin(q/2)|.
  - sup_{n,i} Σ_j E‖P^{-1}_{ij}(0,0)‖ < ∞.
  - Wesentlich fehlen die Behandlung nichtlinearer Observablen, die Daten-Augmentation-Kontraktion und der Übergang von Mittelwertkarte zu bedingten Gesetzen sowie die Ablehnung von Maxwell-Kontrol A=0; ohne diese Quenchungen bleibt der Beweis offen.
NUMERICAL EVIDENCE on file: 3 entries (finite cases; they prove nothing about all cases). Latest: executed check (PROGRAM_CHECK: 2 independent programs written without the claimed number, executed by the host) -> all hold
OPEN RESEARCH QUESTIONS (derived from this ledger; questions, not facts):
  - Q-aa47af9952 [UNEXPLAINED, OPEN] Objection by openai/gpt-oss-120b against "Based on the provided evidence and analysis, the matrix-valued, time-dependent composed mean map contracts exponentially, dominated by the scalar Green function, with the remaini
  - Q-1e06b30da4 [UNEXPLAINED, OPEN] Objection by gpt-6-luna against "UNRESOLVED — first missing inequality: a uniform bound on the renormalized disorder‑event probability (equivalently a moment certificate) that would imply the block transfer‑operator cont
  - Q-be4be4e1a7 [UNEXPLAINED, OPEN] Objection by gpt-6-luna against "OPEN": ISSUES: FOUND - **Missing required outcome detail:** “ANSWER: OPEN” gives a classification but does not identify the first unproved inequality, as the task requires. - **No evidenc
NEXT PROOF GAP: Prove or refute this hypothesis (or sharpen it until it can be proved): The fully locked chain has a gap proportional to \(g^{2/3}n^{-1/3}\), with a positive dimensionless constant set by the single-block quartic Hamiltonian.  (formulated, neither proved nor refuted)