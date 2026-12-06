# goldbach-sieve-parity-toolkit

**Author**: Anon. · **License**: Apache License 2.0 · **Lean Toolchain**: `leanprover/lean4:v4.36.0` (Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`)

A self-contained, reproducible Lean 4 + zero-dependency Python/C++20 research toolkit consolidating three tightly coupled lines of work on Chen-type sieves, smooth-moving dispersion bounds, reflected bilinear Chowla sums, single-target Type-I elimination, and parity-barrier capacity obstructions around binary Goldbach representations $H = p + m$.

> **Honest Scope & Strong Goldbach Boundary**
>
> Every theorem and certificate in this repository is standalone and verified strictly within its stated hypotheses. **Net distance advanced toward Strong Goldbach (`1+1`) is `0`**: the parity barrier remains open, and this repository does **not** claim a proof of Strong Goldbach.
>
> All `49` Lean 4 modules compile with `--wfail` (`18,350` Lake jobs, zero warnings), `autoImplicit false`, `relaxedAutoImplicit false`, zero `sorry`, zero `admit`, zero `native_decide`, zero `Float`, and zero custom `axiom` declarations. Every one of the **`6,645` local theorem declarations** across `SieveParity`, `ZArith`, and `GoldbachChowla*` passes an automated `#print axioms` gate (`lean/AxiomsAudit.lean`) restricting dependencies strictly to `[propext, Classical.choice, Quot.sound]`, and all **`14/14`** Python/C++20 verification programs pass. Classical analytic inputs not proved from scratch in Lean (such as Kuznetsov/Weil spectral bounds, Assing–Blomer–Li / Lichtman dispersion estimates, or `DirichletGRH : Prop` matching `DirichletLNonvanishingRightOfHalf`) are exposed transparently as explicit hypotheses or typed structures (see `lean/SieveParity/AutomorphicInterfaces.lean` and `lean/ZArith/`).

---

## Repository Layout

```text
goldbach-sieve-parity-toolkit/
├── LICENSE                                         # Apache License 2.0
├── README.md                                       # Self-contained mathematical & engineering guide
├── lean/
│   ├── lean-toolchain                              # leanprover/lean4:v4.36.0
│   ├── lakefile.toml                               # Unified Lake project (SieveParity + ZArith + Toolkit + AxiomsAudit)
│   ├── lake-manifest.json                          # Pinned Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842
│   ├── Toolkit.lean                                # Master root importing SieveParity + ZArith
│   ├── AxiomsAudit.lean                            # Programmatic standard-axiom TCB audit over all local theorems
│   ├── SieveParity.lean                            # Part I root library (7 modules)
│   ├── SieveParity/
│   │   ├── AlgebraicIdentities.lean                # Liouville parity helpers, CRT/Cramer & mimic identities
│   │   ├── UniversalDivisorHeckeSquaring.lean      # 5-line universal divisor Hecke-squaring fourth moment
│   │   ├── SmoothMovingHeckeShift.lean             # Smooth-moving dispersion polytopes (107/189, 3092/5409, 139/228)
│   │   ├── DPlusSevenTwelfths.lean                 # Arbitrary-length D^+(7/12) theorem & sharp 6-prime obstruction
│   │   ├── ZeroZ0ChenWeightedLiouville.lean        # Zero-z0 signed Chen sieve W~_Chen & nonneg theta*=2/3 wall
│   │   ├── WeightedSieveDualsAndRoughChowla.lean   # Sharp 4P1 & zero-slack 6P1 duals + rough Ramare absorption
│   │   └── AutomorphicInterfaces.lean              # Kloosterman sums, parameterized spectral interfaces & end-to-end bridges
│   ├── ZArith.lean                                 # Part II root library (40 modules incl. GoldbachChowla*)
│   ├── ZArith/                                     # Single-fixed-H bilinear Chowla & Titchmarsh/Ford reductions
│   ├── GoldbachChowla/                             # Reflected Type-II bilinear bridge modules
│   └── GoldbachChowlaUpstream/                     # Minimal pinned upstream dependency closure
└── verification/
    ├── build_lean.sh                               # Sequential topological Lean 4 build + full AxiomsAudit
    ├── run_all.sh                                  # Master runner for all 14 Python/C++ verification programs
    ├── audit_repo.py                               # Toolchain, forbidden-token, and hygiene audit
    ├── local_modules.py                            # Dependency-ordered local Lean module enumerator
    ├── pkg1_sieve_hecke/                           # Part I zero-dependency Python verifiers (4 scripts)
    ├── pkg2_zarith_k/                              # Part II Python + C++20 verifiers (7 programs)
    └── pkg3_typeI_and_obstructions/                # Part III exact rational/finite verifiers (3 suites + 2 ref logs)
```

---

## Part I — Smooth-Moving Dispersion Records, $D^+(7/12)$, Zero-$z_0$ Signed Chen Sieve $\widetilde{W}_{\mathrm{Chen}}$, and Sharp Weighted-Sieve Duals

**Lean 4 library**: `lean/SieveParity/` (`6` modules, zero `sorry`, standard axioms only)  
**Verification suite**: `verification/pkg1_sieve_hecke/` (`4/4` zero-dependency Python stdlib scripts PASS)

### 1. Universal 5-Line Divisor Hecke-Squaring Fourth Moment (`UniversalDivisorHeckeSquaring.lean`, `SmoothMovingHeckeShift.lean`)

For arbitrary $x^{o(1)}$-smooth moving shifts $0 < |a| \le x^{1+o(1)}$ with $P^+(a) \le x^{o(1)}$ (covering powers of two $2^k$, prime powers, bounded-radical integers, and squarefree primorials $P(y)$ uniformly without Sarnak density binning or single-prime Satake escape):

* Partition shifts into **Case 1** ($a' \ge q_*^2$) and **Case 2** ($q_* \le a' < q_*^2$), use the exact Möbius–Hecke splitting
  $$\lambda_f(b D_2) = \sum_{g \mid (b, D_2)} \mu(g)\chi(g)\lambda_f(b/g)\lambda_f(D_2/g)$$
  and Hecke squaring to force every second-moment index into $m \le q_*^2$, and invoke fixed-level Kuznetsov + Weil directly.
* Key Lean 4 theorems: `universal_hecke_fourth_moment_case1`, `universal_hecke_fourth_moment_case2`, `general_nonsqfree_mobius_fourth_moment_case1`, `oldform_fourth_moment_contraction`, `smooth_moving_2factor_107_189_glued`, `smooth_moving_trilinear_3092_5409_beats_4_7`, `smooth_moving_twf_139_228_q1`.
* **Four unconditional smooth-moving level-of-distribution records** (verified in `verify_hecke_shift_records.py` and `verify_primorial_divisor_squaring.py`):

| Setting ($0 < \lvert a \rvert \le x^{1+o(1)},\ P^+(a) \le x^{o(1)}$) | Level of Distribution | Base Analytic Input | Highlights / $2^k$ Corollaries |
| :--- | :--- | :--- | :--- |
| 2-factor well-factorable primes | $\theta_{\mathrm{Gold}} = 107/189 \approx 0.566138$ | Peer-reviewed ABL (2021) only | Quantitative $107/189 - \eta/36$ for $P^+(a) \le x^\eta$ |
| 3-factor trilinear ($q_0 = e$) | $\theta_{\mathrm{Tri}} = 3092/5409 \approx 0.571640$ | Peer-reviewed ABL (2021) only | Exceeds BFI fixed-residue barrier $4/7$ (`+8/37863`) |
| Upper-bound linear sieve $D^+(D)$ | $D^+_{\max} = 7/12 \approx 0.583333$ | Smooth Version-B polytope ($\theta_L = 7/32$) | Exact sharp limit; $r_2(2^k) \le 3.42857\,\mathrm{HL}$ (plain) |
| Triply well-factorable primes ($q_0 = 1$) | $\theta_{\mathrm{twf}} = 139/228 \approx 0.609649$ | Lichtman Prop 5.2 + Thm 1.8 | $r_2(2^k) \le 3.28732\,\mathrm{HL}$, $C_{\mathrm{Chen}} = 1.6742$, $P^-(P_2) = 0.2717$ |

### 2. Arbitrary-Length $D^+(7/12)$ Theorem & Sharp 6-Prime Obstruction (`DPlusSevenTwelfths.lean`)

* `dplus_7_12_full_arbitrary_length_theorem`: Proves for **every** finite list $t : \mathrm{List}\ \mathbb{R}$ in the $D^+(7/12)$ upper-bound linear-sieve domain and **every** $\nu \in [0, 1/3]$ that the explicit two-box greedy partition $(\beta_2, \gamma_2, \beta_3, \gamma_3) = (1/6, 37/150, 101/300, 5/12)$ satisfies all dispersion polytope inequalities (including Lichtman's Archimedean bound $\theta_L = 7/32$), matching Maynard's fixed-residue $7/12$ limit on smooth moving shifts.
* `dplus_7_12_sharp_six_prime_obstruction`: Proves exact sharpness — for every $\varepsilon > 0$, the 6-prime adversary $t_1 = \dots = t_6 = (7/12 + \varepsilon)/7$ at $\nu = 1/3$ violates the diagonal or regular-B constraint (`257/128 > 2`), even if $\theta_L = 0$.

### 3. Zero-$z_0$ Signed Chen-Weighted Parity Reduction $\widetilde{W}_{\mathrm{Chen}}$ (`ZeroZ0ChenWeightedLiouville.lean`)

* **Breaking the $W \ge 0$ obstruction**: `nonneg_smooth_weight_theta_two_thirds_obstruction` proves that non-negative smooth divisor weights face the barrier $2\theta + \theta_{\mathrm{sw}} > 2$ (forcing $\theta > 2/3$ at $\theta_{\mathrm{sw}} = \theta$).
* Because all even-$\Omega$ composites cancel identically in $W(n)(1 - \lambda(n))$, non-negativity of $W$ is unnecessary. Defining the finite-level **signed** Chen divisor weight
  $$\widetilde{W}_{\mathrm{Chen}}(n) = W^-(n; D, z_0) - \frac{1}{2} \sum_{\substack{z_0 \le q < z_1 \\ q \mid n}} W^+(n/q; D/q, z_0)$$
  gives the universal pointwise bound (`zero_z0_chen_weighted_pointwise_inequality`) and finite-sum lift (`zero_z0_chen_weighted_goldbach_sum`) for every $1 \le n < z_1^3$ (covering prime powers and non-squarefree integers):
  $$2 P_1 + P_3^* + E_{\mathrm{sqful}} \;\ge\; \sum_{p < H} \widetilde{W}_{\mathrm{Chen}}(H - p) \;-\; \sum_{p < H} \widetilde{W}_{\mathrm{Chen}}(H - p)\,\lambda(H - p).$$
* **Impact on the `1+1` reduction** (verified in `verify_dplus_7_12_and_wchen.py`):
  * Compresses the required main-term sieve level $\theta^*$ down to **`0.51895`** (`0.52063` with pure Bombieri–Vinogradov switching) — **unconditionally positive even for all general even $H$** under peer-reviewed ABL `249/448` (`+0.01798 HL`), and `+0.97827 HL` on $2^k$. Thus sieve Type-I distribution is no longer a bottleneck in the reduction.
  * Achieves the theoretically optimal finite-level $\ell^1$ exponent $\alpha_{\ell^1} = 1$ (`chen_divisor_coeff_uniform_bound`, `lower_bound_sieve_L1_norm_sum`), cutting the required cancellation on shifted-prime Liouville sums by two full powers of $\log H$ from $(\log H)^{-4-\varepsilon}$ (Selberg $\Lambda^2$) down to $(\log H)^{-2-\varepsilon}$, and removing the hard roughness cutoff $z_0$ from $\lambda$.

### 4. Sharp Weighted-Sieve Duals (`4 P_1`, Zero-Slack `6 P_1`) & Parity LP Oracle (`WeightedSieveDualsAndRoughChowla.lean`, `parity_lp_oracle.py`)

* Formalizes `weighted_sieve_4P1_inequality` ($4 P_1 \ge 3 M - 2 S_1 - L$) and the exact zero-slack dual `weighted_sieve_6P1_sharp_dual` ($6 P_1 \ge 5 M - 4 S_1(1/2) + 2 S_2(\Delta_{0.60}) - L$, tight simultaneously on Selberg's even adversary $P_2$ and $P_4$), along with `selberg_even_adversary_obstruction` and exact $z$-rough Ramaré–Liouville absorption.
* `verification/pkg1_sieve_hecke/parity_lp_oracle.py` provides a zero-dependency pure-Python two-phase simplex LP parity pre-flight oracle (with exact Buchstab $\omega(u)$ and linear-sieve $F_0(u)/f_0(u)$ solvers) calibrating classical parity barriers and scanning exact distribution thresholds.

---

## Part II — Single-Fixed-$H$ Bilinear Reflected Chowla Below $H/(\log H)^2$ & Signed Goldbach–Titchmarsh (`ZArith`)

**Lean 4 library**: `lean/ZArith/`, `lean/GoldbachChowla/`, `lean/GoldbachChowlaUpstream/` (`40` modules, zero `sorry`, standard axioms only)  
**Verification suite**: `verification/pkg2_zarith_k/` (`3` Python stdlib + `4` C++20 programs, `7/7 PASS`)

Let $L = \log H$ for sufficiently large even $H$, $z = \exp(L^{3/4})$, $W = \lfloor H^{1/100} \rfloor$, and $g \in \{\mu, \lambda\}$. `DirichletGRH : Prop` is passed explicitly (matching `DirichletLNonvanishingRightOfHalf` in `grh-lean`).

| Result | Lean 4 Declaration (`ZArith.` prefix) | Estimate & Explicit Hypotheses |
| :--- | :--- | :--- |
| **1A** | `prime_rough_reflected_chowla_of_grh` | Prime $\times$ rough: $C H / L^{9/4 - \varepsilon}$ ($o(H/L^2)$ for $0 < \varepsilon < 1/4$, active rough $m \in (W^2, H)$); explicit `DirichletGRH` |
| **1B** | `rough_rough_reflected_chowla_of_grh` | Rough $\times$ rough: $C H / L^{2 - \varepsilon}$; explicit `DirichletGRH` |
| **2A** | `signed_titchmarsh_of_inputs` | $\sum_{p < H} g(H - p)\,\tau_k(H - p)$: $C H L^{k/2 - 2 + \varepsilon}$; `DirichletGRH` + `TitchmarshAnalyticInput` |
| **2B** | `narrow_window_shifted_primes_of_inputs` | $\sum_{H - \prod m_i\ \mathrm{prime}} \prod \mu(m_i)$: $C H \max(1, \log \Delta)^{k-1} / L^{1 + k/2 - \varepsilon}$; `DirichletGRH` + `NarrowWindowAnalyticInput` |
| **Cor 2B.1** | `ford_multiplicity_parity_of_inputs` | $\sum_{p < H} \mu(H - p)\,\tau_{[\sqrt{H}, 2\sqrt{H}]}(H - p)$: $C \pi_<(H) / L^{1 - \varepsilon}$; `DirichletGRH` + `FordAnalyticInput` |
| **2C** | `multilinear_reflected_chowla_of_inputs` | $\sum \prod \mu(m_i)\, g(H - \prod m_i)$: $C H / L^{(k+1)/2 - \varepsilon}$; `DirichletGRH` + `MultilinearAnalyticInput` |

* **Explicit formalization boundaries**:
  * For 1A/1B, the local dependency chain derives the concrete sum bounds from `DirichletGRH` through `ReflectedTypeIIBilinear`.
  * For 2A–2C, the Lean modules verify the exact arithmetic targets, finite exceptional/three-way splits, and threshold assembly, exposing unformalized analytic obligations (coprime Bombieri–Vinogradov, Selberg/Brun multivariate exceptional estimates, Vaughan/Ramaré/Mellin smoothing, and divisor-weighted Ford extensions) explicitly inside `SplitAnalyticInput` / `FordAnalyticInput`.
  * **Parity boundary**: Under $2\beta < 1$, Goldbach prime pairs reside inside the untouched $L^{-1/2+\varepsilon}$ exceptional set; the 0–1 balanced semiprime adversary $f_0$ survives, and Theorem 1A's active rough multiplier $m > W^2$ excludes Strong Goldbach's $m = 1$. Ford's cancellation is multiplicity-weighted rather than unweighted $\mathbf{1}_{\tau_I \ge 1}$.

---

## Part III — Single-$N$ Type-I Clearance & Unconditional Capacity Obstructions

**Verification suite**: `verification/pkg3_typeI_and_obstructions/` (`3/3` zero-dependency pure-Python stdlib verifiers PASS, with embedded exact integer/rational primal–dual certificates)

### 1. Unconditional All-Even Double Large Sieve Type-I Clearance (`verify_z9_typeI_clearance.py`)

* On any fixed-power box $ML \asymp N$ ($M, L \ge N^\delta$) and **every** even $N$ (with exact non-coprime $\gcd(r, N) > 1$ stratification), clears **all** Type-I divisor sums up to $D \le \sqrt{ML}/(\log N)^B$, logarithm terms $T_1$, and rough models $R$ **unconditionally (zero GRH)** via Hölder + divisor truncation + double primitive large sieve + omitted-Euler uniform Siegel–Walfisz, isolating the sole open 6-variable signed Type-II core $n_2 p_1 v_1 - n_1 p_2 v_2 = N(n_2 - n_1)$.
* Certifies the sharp short-side Type-A counterexample on primorial $N = 30030$ (`329696/263169 >= 8192/29241`), proving why logarithmic short sides $L = (\log N)^{B+1}$ cannot clear Type-I unconditionally.

### 2. GRH Real-Chen `HB3` Type-I Closure & $O(\sqrt{H})$ Square-Sieve Bound (`verify_w18_hb3_typeI.py`)

* Under GRH, for every individual large even $H$, $z \asymp H^{1/3}$, and any $d$-independent divisor weight $|c_r| \le H^{o(1)}$ up to $D = H^\theta$ ($\forall \theta < 1$, covering actual Rosser–Iwaniec Chen level $D = H^{3/5}$), proves
  $$\left|\sum_{n < H} \gamma(n)\, W(H - n)\,\lambda(H - n)\right| \le H^{1/2 + o(1)}(z + \sqrt{D})$$
  ($H^{5/6+o(1)} \ll H/\log H$ at $D = H^{3/5}$), completely eliminating the entire `HB3` Type-I component $3\gamma$ (and certifying the exact Type-A failure at the endpoint $D = H$).
* Certifies exact $1 * \lambda = \mathbf{1}_\square$ coupling (including the $W(1)b(1)$ endpoint term) and the uniform bound $|W(t^2)| \le 2^{10}$ on actual Rosser–Iwaniec Chen weights ($y = H^{1/21}$), yielding an exact $O(\sqrt{H})$ right-hand side without $H^{o(1)}$ loss, alongside growing-$r$ single-modulus prime-block moments and Selberg functional-equation defect audits.

### 3. Single-$H$ Super-Adversary Capacity Obstructions & Pure-Prime Cap Split (`verify_w20_u4_capacity.py`)

* **Pure-prime reweighting cap split (`2` vs `4/3`)**: Exact finite duality and Selberg square-sieve bounds prove $M_{\min} \ge (1 - \theta/2)^{-1} \to 2$ under symmetric or half-window matching versus $M_{\min} \ge (1 - \theta/4)^{-1} \to 4/3$ under unconstrained full-window compensation (explicitly witnessed by $\frac{4}{3}\log p$ on the lower half and $\frac{2}{3}(1 + \lambda(H - p))\log p$ on the upper half). All `68` finite LP labels (`39` optima, `4` empty, `25` rays) and all `39` exact optimal face normals are certified with embedded rational/integer certificates.
* **Unconditional global Beurling sparse-swap capacity theorem `(B1)–(B3)`**: Although a sparse composite replacement $S = (\mathbb{P} \setminus D_H) \cup A_H$ preserves exact `0–1` support, an exact global Euler product, and 100% exact RH/GRH zeros in $\operatorname{Re}(s) > 0$, a 2D Selberg upper sieve proves unconditionally
  $$K \le U_y + \frac{\pi(y)(4B + L)}{\log(H/2)}, \qquad U_y \ll S'_H\, \frac{H(1 + \log(\sqrt{H}/y))}{L^3}.$$
  Consequently, any full-circle or $Q = \sqrt{H}$ square-root bound $B \ll \sqrt{H} L^C$ forces $K \ll_C H(\log\log H)^2 / L^3 = o(H/L^2)$ — the ultra-rough composite pool lacks a full factor of $\log H$.
* **Global Besicovitch FE floor & free-$b(1)$ refutation `(C3)`**: Certifies the unconditional Besicovitch functional-equation floor $\|d\|_{B^2}^2 \ge 2K/H$, finite-height cloaking, and exact symbolic rational primal=dual certificates (`H = 1000, 2310, 4096`, dual denominators `60, 1, 44120`) proving $\liminf N_1(D)/S_D = 0$ along primorial subsequences via nonnegative convex differences $b_d = (\mu * \log^k)(d)/(k L^{k-1})$ once $b(1) \ge 0$ is freed.

---

## Reproducing All Checks

### Requirements

* Lean `leanprover/lean4:v4.36.0` (`elan` / `lake`) with pinned Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
* Python 3.11+ (standard library only — zero third-party Python packages required)
* `clang++` with C++20 support (Part II C++ diagnostics include a serial OpenMP header shim `omp.h`, requiring no `libomp`)
* Bash and GNU `timeout` (`gtimeout` on macOS if `timeout` is absent)

### 1. Lean 4 Build & Full Programmatic Axioms Audit

```bash
cd lean
lake exe cache get
cd ..
./verification/build_lean.sh
```

`build_lean.sh` builds all `49` local Lean modules in topological dependency order with `--wfail`, compiles `Toolkit` and `AxiomsAudit`, and verifies that every local theorem declaration across `SieveParity`, `ZArith`, and `GoldbachChowla*` depends strictly on `[propext, Classical.choice, Quot.sound]`.

### 2. All 14 Python & C++20 Verification Suites

```bash
./verification/run_all.sh
```

Note: In Part I/II/III, integer/rational LP, sieve, and algebraic checks are exact assertions; finite-scale numerical tables (e.g., C++20 diagnostics in Part II and GPU reference cross-checks in Part III) are finite-scale diagnostics rather than asymptotic proofs.

### 3. Repository TCB & Hygiene Audit

```bash
python3 verification/audit_repo.py
```

---

## License

Licensed under the [Apache License 2.0](LICENSE).
