# MISSION-PNP-RECON-001 — Universal Constructive Certificate Reconstruction (Cook)

**Established:** 2026-12-04 (owner directive, MAXIMUM priority). PI: Claude (Opus 4.8). Executed via FruitStack
(AnanasMe mission control → CherryMe/PeachMe → PlumMe neurons; proof tool `physalis_verify_claim`;
proofbook `/var/lib/cherryme/knowledge/proofs/p_vs_np.jsonl`). This page is the authoritative mission
overview; it does not replace ACTIVE-MISSION.md (algebraic-separation line), it is the reconstruction line.

## Objective (sole acceptance criterion = Cook's original statement)

Decide whether an unknown certificate can be reconstructed constructively from the known verification
relation in deterministic polynomial time. Target an explicit deterministic operator `D` with

    ∃y ( |y| ≤ |w|^k ∧ R(w,y)=1 )   ⇔   R(w, D(w)) = 1

(certificate-length restricted; output outside the admissible range = rejection), with a **proven uniform
deterministic polynomial bound on the TOTAL computation** including preprocessing and intermediate
representations. No original certificate, no hidden advice, no decision oracle.

## Binding rules (owner, verbatim intent)

- Do NOT substitute compression, enumeration, model counting, mere verification, or conditional/experimental
  reconstruction for constructive certificate generation. Lab success on fixed instances ≠ general proof.
- Distinguish RESTRICTED reconstruction theorems from UNIVERSAL results. T361 (pessimistic-estimator /
  T269) and T360 (affine propagation) are accepted as verified RESTRICTED methods, not the mission answer.
- The selection vector `s` (T362) is a CANDIDATE representation of the open problem, NOT a predetermined
  universal mechanism. Cook–Levin gives reducibility only; it does NOT establish that structurally
  different certificate families share one reconstruction mechanism. Audit each family on its own terms
  BEFORE selecting any common representation.
- Asymptotics use SCALABLE problem families, not fixed cryptographic key sizes. Crypto (AES-256, RSA-2048,
  secp256k1) are structural references with EXCLUSIVELY self-generated synthetic laboratory instances.
- **Non-affinity does NOT imply hardness.** Do not treat a non-affine Boolean residual as a time lower
  bound; the native algebra of a family may reconstruct directly.
- **Ambiguity is NOT runtime.** Multiple valid certificates / admissible side vectors bound a COUNT, not
  the cost of producing one. Earlier β-framing (T360/T362) measures a Boolean-side branch, not a proven cost.
- Compilation into the universal Boolean form may OBSCURE direct native reconstruction. Audit each family's
  original mathematical structure first; compare direct native reconstruction against the selection-vector route.
- **Three distinct tasks, never conflated:** (i) invert a known operation, (ii) reconstruct an unknown
  parameter, (iii) construct a valid certificate. Cook requires (iii); any valid certificate suffices
  (uniqueness NOT required — AES: 2²⁵⁶ keys / 2¹²⁸ outputs ⇒ ~2¹²⁸ preimages per block is information
  loss, NOT a runtime bound).
- **Local invertibility does NOT imply efficient global inversion** (new, binding). Each operation being
  invertible (even SubBytes) does not give efficient joint reconstruction across coupled operations.
- The concrete new lever: **dependency ORDER** (triangular form), not linearity, is what enables
  back-substitution. WP7 investigates whether arbitrary satisfiable `R` admits poly triangularization.
- All new programming in Rust. CMP-001 frozen. No P=NP claim without a complete unconditional proof.

## Work packages (delegated to FruitStack; ≤1 Aurora slot ⇒ launched sequentially, PI consolidates each)

| WP | Title | Deliverable | Verification |
|---|---|---|---|
| WP1 | Certificate-family generation audit | per family: forward construction; independent vs dependent info; invariants; reversible transforms; which info is recoverable / freely selectable / must still be constructed. Common mechanisms across representations WITHOUT premature reduction. | FALSIFY + physalis_verify_claim on each stated mechanism |
| WP2 | Partially-known-certificate reconstruction | per family, progressive concealment; which PNP-001 theorem reconstructs which concealed part; exact point of failure | FALSIFY, counterexamples |
| WP3 | No-prior-information reconstruction | per family, isolate the exact missing mathematical mechanism when nothing is supplied | FALSIFY |
| WP4 | Universal principle test | test the `s`-candidate (and alternatives) ACROSS families; seek a counterexample family where no common principle holds; or a proven common principle | adversarial, physalis_verify_claim |
| WP5 | Complexity per Cook | for any proposed `D`, uniform deterministic poly bound incl. preprocessing/intermediate repr. | formal (Lean/physalis) |
| WP7 | **Constructive triangularization / dependency ordering** (priority next; subsumes WP6) | does an ORDER of variable dependencies make a satisfiable `R` constructively solvable by back-substitution even when non-affine (owner example `a=x₁, b=x₂⊕x₁x₃, c=x₃`)? Can our operators transform arbitrary satisfiable `R` into triangular form with free-but-consistent coordinate choice? Native algebra (GF(2⁸), ℤ_N, EC, mod-q) vs Boolean. Compare vs SAUNF (Shah–Bansal–Akshay–Chakraborty 2021) and selection-vector `s`. Separate the THREE tasks: invert an operation ≠ reconstruct a parameter ≠ construct a certificate. | FALSIFY, counterexamples, physalis_verify_claim |

Families in scope (synthetic only): Boolean / Positive-Exact-One, symmetric (AES-256 FIPS 197), RSA-2048,
elliptic curve / secp256k1, discrete logarithm, hash (SHA-2/3), lattice (LWE/SIS).

## Preserved verified results (candidate inputs, not the answer)

- T360 `lean/T360_WitnessFreeInversion.lean` — affine propagation core; forcing-complete ⇒ O(n³) inversion; β wall.
- T361 `lean/T361_PessimisticWitnessDecoder.lean` — T269 pessimistic estimator; poly on `Σ2^{−c_j}<1`; measured gap.
- T362 `lean/T362_SelectionVectorReconstruction.lean` — selection-vector reduction (CANDIDATE); `local_not_global`.

## Contracts A–E (owner spec 2026-12-04) — authoritative breakdown in `/root/contracts/PNP-RECON-001/CONTRACTS-A-E.md`

Central refinement: reconstruct ONE valid witness — transform `R` so at least one certificate is directly
constructible; do NOT reconstruct all/the-original witnesses. Launch order (≤1 Aurora slot, sequential):
- **A** anatomy/audit = WP1 (running, mission `39899495-a307-5c5e-92cf-689fd9c0247f`).
- **B** constructive affine repair `P_J(t)=t+ℓ(t)v` — PRIORITY NEXT (`req-contractB-repair.json`).
- **C** global composition + lifting `Lᵢ` + progress invariant (subsumes WP7 triangularization).
- **D** independent verification / counterexamples (against B, C).
- **E** literature comparison (Cook, Akshay 2018, SAUNF 2021, Arvind–Guruswami 2021, Järvisalo–Biere 2010,
  Rabe–Seshia 2016, Kullmann autarkies).

## Status

- 2026-12-04: mission opened; contracts `/root/contracts/PNP-RECON-001/` (CHARTER + CONTRACTS-A-E).
  Contract A (WP1) launched and running via `accept.sh`. Contract B staged. Earlier WP6 (native) folded
  into A/B; WP7 (triangularization) folded into C. PI consolidates each result (FALSIFY + physalis) before
  the next launch.
