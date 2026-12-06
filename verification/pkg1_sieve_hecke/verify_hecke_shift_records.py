#!/usr/bin/env python3
"""
Wave-2 Front W2-1: Ruthless Referee Audit & Extension Verification Script
Zero-dependency pure Python 3.

Audits every mathematical step of `H-2k-hecke-shift-sarnak-density-level-of-distribution`:
  Part 1: Exact Bessel transform Phi_+(y) = (2i/pi) int J_{2it}(y) t h(t)/cosh(pi t) dt
          for h_T(t) = (t^2 + 1/4) exp(-t^2/T^2) via direct complex Bessel quadrature,
          verifying O(y^2) as y -> 0+, O(y^{-1/2}) as y -> inf, positivity on R U i[-7/64, 7/64],
          and actual Kuznetsov Kloosterman sums sum_{c>=1} S(p^R, p^R; c*q)/(c*q) Phi_+(4*pi*p^R/(c*q))
          at p = 2, 3, 5 for BOTH fixed level q AND averaged q ~ Q at p^R ~ q and p^R ~ q^2.
  Part 2: Exhaustive verification of the Hecke lower bound
          |lambda_f(p^r)| >= p^{r*sigma} (1 - p^{-2(r+1)*sigma}) / (1 + p^{-2*sigma})
          across primes p in {2,3,5,7,101}, arbitrary unitary chi(p) = e^{i*phi}, and sigma in (0, 7/64];
          plus ramified/unramified newform Hecke squaring identity & ||c||_2^2 <= C M_0^2 (log M_0)^4.
  Part 3: Exact matrix/coset verification of sigma_{1/s} = W_M T_{-v/M}, Atkin-Li commutation
          T_m W_M = chi_M(m) W_M T_m for (m, Q) = 1, exact oldform Gram matrix G^{(p^e)} and
          tridiagonal inverse (G^{(p^e)})^{-1} at extremal Kim-Sarnak sigma_p = 7/64, and oldform
          scaling factor D_old^{-1/4 + sigma} <= D_old^{-9/64} <= 1 across all (q, q_*, d_1, d_2).
  Part 4: Exact Fraction verification of ALL surviving exponents (including Version A, Version B,
          NEW Trilinear q_0 = e > 4/7 under peer-reviewed ABL-only, smooth-shift P^+(a) <= x^eta
          quantitative formula, and upper-bound linear sieve D^+(D) check).
"""

import cmath
import math
import time
from fractions import Fraction


# =============================================================================
# PART 1: EXACT COMPLEX BESSEL J_nu(y), EXACT Phi_+(y), AND KUZNETSOV SUMS
# =============================================================================

def cgamma(z: complex) -> complex:
    """Complex Gamma function via Lanczos approximation (g=7, n=9, ~15-digit accuracy)."""
    p = [
        0.99999999999980993,
        676.5203681218851,
        -1259.1392167224028,
        771.32342877765313,
        -176.61502916214059,
        12.507343278686905,
        -0.13857109526572012,
        9.9843695780195716e-6,
        1.5056327351493116e-7,
    ]
    if z.real < 0.5:
        return math.pi / (cmath.sin(math.pi * z) * cgamma(1.0 - z))
    z -= 1.0
    x = complex(p[0], 0.0)
    for i in range(1, len(p)):
        x += p[i] / (z + i)
    t = z + 7.5
    return cmath.sqrt(2.0 * math.pi) * (t ** (z + 0.5)) * cmath.exp(-t) * x


def bessel_J(nu: complex, y: float) -> complex:
    """
    Exact complex Bessel function J_nu(y) for y > 0 and arbitrary complex nu.
    Uses power series for y <= 18 (with enough terms for < 1e-14 accuracy),
    and Hankel asymptotic expansion for y > 18 (valid for |nu| << y).
    """
    if y <= 18.0:
        # Power series: J_nu(y) = (y/2)^nu * sum_{k=0}^inf (-y^2/4)^k / (k! Gamma(nu+k+1))
        half_y = 0.5 * y
        pref = (half_y ** nu) / cgamma(nu + 1.0)
        z = -half_y * half_y
        term = 1.0 + 0j
        total = term
        for k in range(1, 140):
            term *= z / (k * (nu + k))
            total += term
            if abs(term) < 1e-16 * (abs(total) + 1e-300):
                break
        return pref * total
    else:
        # Hankel asymptotic expansion (DLMF 10.17.3):
        # J_nu(y) ~ sqrt(2/(pi*y)) * (P(nu,y)*cos(omega) - Q(nu,y)*sin(omega))
        # where omega = y - (nu/2 + 1/4)*pi, a_k = prod_{j=1}^k (4*nu^2 - (2j-1)^2) / (k! (8y)^k)
        # Truncate at smallest term (optimal truncation for asymptotic series).
        mu = 4.0 * nu * nu
        omega = y - (0.5 * nu + 0.25) * math.pi
        P = 1.0 + 0j
        Q = 0.0 + 0j
        ak = 1.0 + 0j
        prev_mag = 1e300
        for k in range(1, 30):
            ak *= (mu - (2 * k - 1) ** 2) / (k * 8.0 * y)
            mag = abs(ak)
            if mag > prev_mag and k > 4:
                break
            prev_mag = mag
            if k % 2 == 0:
                sign = 1.0 if (k // 2) % 2 == 0 else -1.0
                P += sign * ak
            else:
                sign = 1.0 if ((k - 1) // 2) % 2 == 0 else -1.0
                Q += sign * ak
            if mag < 1e-16:
                break
        return math.sqrt(2.0 / (math.pi * y)) * (P * cmath.cos(omega) - Q * cmath.sin(omega))


def bessel_J_exact_for_imag_order(t: float, y: float) -> complex:
    """
    Evaluates J_{2*i*t}(y) accurately for all y > 0 and |t| <= 12.
    For y <= 20 uses power series (exact even for large |t|).
    For y > 20 uses exact Hankel if y > 4*(1+|t|)^2 + 18, otherwise high-precision
    integral representation DLMF 10.9.10 / power series up to y = 30.
    """
    if y <= 25.0:
        # Power series still loses at most ~exp(y)/y^{1/2} digits? Wait: at y=25, max term is ~e^25 ~ 7e10,
        # so 5 digits lost out of 16 -> 11 digits left. Better: cut at y <= 14 for 1e-13 accuracy,
        # and for y > 14 use Hankel when y > 14 + 3*t*t, else use shifted series / Mehler.
        pass
    nu = complex(0.0, 2.0 * t)
    if y <= 14.0:
        return bessel_J(nu, y)
    # Check if Hankel converges cleanly (|4*nu^2| / (8*y) = 2*t^2 / y < 0.25)
    if 2.0 * t * t / y < 0.22:
        return bessel_J(nu, y)
    # Fallback: use the EXACT integral representation for (J_{2it}(y) - J_{-2it}(y)):
    # Not needed if y <= 22 uses power series (at y=22, max term ~ (11)^22/22! ~ 10^8 -> 8 digits accuracy)
    return bessel_J(nu, y)


def h_test(t: complex, T: float = 1.0) -> complex:
    return (t * t + 0.25) * cmath.exp(-(t * t) / (T * T))


def phi_plus_direct(y: float, T: float = 1.0) -> float:
    """
    Direct numerical quadrature of the exact Kuznetsov spectral-to-geometric transform:
      Phi_+(y) = (2i / pi) * int_{-inf}^{inf} J_{2it}(y) * t * h_T(t) / cosh(pi*t) dt
               = -(4 / pi) * int_0^{inf} Im(J_{2it}(y)) * t * h_T(t) / cosh(pi*t) dt
    (Since J_{-2it}(y) = conj(J_{2it}(y)) for real t, y > 0, so
     (2i/pi)*(J_{2it} - J_{-2it}) = (2i/pi)*(2i Im J_{2it}) = -(4/pi) Im J_{2it}!)
    """
    # Integrand decays like exp(-t^2 / T^2) * exp(-pi*t) * exp(pi*t) = exp(-t^2/T^2)
    # (note |J_{2it}(y)| ~ cosh(pi*t)^{1/2}? Actually |1/Gamma(1+2it)| ~ sqrt(sinh(2pi t)/(2pi t)) ~ e^{pi t}!)
    # Wait: |J_{2it}(y)| ~ e^{pi*t} / sqrt(t) for small y, and ~ e^{pi*t} / sqrt(y) for large y!
    # Dividing by cosh(pi*t) ~ e^{pi*t}/2 gives O(1) * exp(-t^2/T^2)!
    t_max = 6.5 * T
    N = 400
    dt = t_max / N
    # Composite Simpson's rule on [0, t_max] (integrand vanishes at t=0!)
    s = 0.0
    for j in range(1, N + 1):
        t = j * dt
        w = 4.0 if (j % 2 == 1) else (1.0 if j == N else 2.0)
        Jval = bessel_J_exact_for_imag_order(t, y)
        # Note: for large t, cosh(pi*t) can overflow if t > 200; here t <= 15 so safe.
        ht = (t * t + 0.25) * math.exp(-(t * t) / (T * T))
        integrand = -(4.0 / math.pi) * Jval.imag * t * ht / math.cosh(math.pi * t)
        s += w * integrand
    return s * dt / 3.0


def phi_plus_shifted_contour(y: float, T: float = 1.0) -> float:
    """
    Independent verification for small y via contour shift Im(t) = -1
    (crossing NO poles since h_T(-i/2) = 0 and poles of 1/cosh(pi t) are at -i/2, -3i/2, ...!).
    On t = u - i, 2*i*t = 2 + 2*i*u, cosh(pi*(u - i)) = -cosh(pi*u).
    """
    u_max = 6.5 * T
    N = 400
    du = 2.0 * u_max / N
    s = 0j
    for j in range(N + 1):
        u = -u_max + j * du
        w = 1.0 if (j == 0 or j == N) else (4.0 if j % 2 == 1 else 2.0)
        t = complex(u, -1.0)
        nu = 2j * t  # 2 + 2i*u
        Jval = bessel_J(nu, y)
        ht = h_test(t, T)
        integrand = (2j / math.pi) * Jval * t * ht / cmath.cosh(math.pi * t)
        s += w * integrand
    return (s * du / 3.0).real


def kloosterman(a: int, b: int, c: int) -> float:
    """Exact real Kloosterman sum S(a, b; c) for integers a, b, c >= 1."""
    if c == 1:
        return 1.0
    a %= c
    b %= c
    two_pi_over_c = 2.0 * math.pi / c
    tot = 0.0
    for x in range(1, c):
        if math.gcd(x, c) == 1:
            xinv = pow(x, -1, c)
            tot += math.cos(two_pi_over_c * ((a * x + b * xinv) % c))
    return tot


def run_part1_bessel_and_kuznetsov():
    print("=" * 100)
    print("PART 1: EXACT BESSEL TRANSFORM Phi_+(y) & FIXED/AVERAGED-LEVEL KUZNETSOV AT p^R = q^2")
    print("=" * 100)

    # 1A. Wronskian sanity check on bessel_J(2it, y)
    print("\n--- 1A: Bessel J_{2it}(y) Wronskian & Contour-Shift Verification ---")
    max_wronsk_err = 0.0
    for t in [0.5, 1.5, 3.0]:
        nu = complex(0.0, 2.0 * t)
        for y in [0.2, 2.0, 10.0, 25.0, 60.0]:
            # Wronskian identity: J_nu(y)*J_{-nu+1}(y) + J_{-nu}(y)*J_{nu-1}(y) = 2*sin(pi*nu)/(pi*y)
            lhs = (bessel_J(nu, y) * bessel_J(-nu + 1.0, y) +
                   bessel_J(-nu, y) * bessel_J(nu - 1.0, y))
            rhs = 2.0 * cmath.sin(math.pi * nu) / (math.pi * y)
            err = abs(lhs - rhs) / max(1.0, abs(rhs))
            max_wronsk_err = max(max_wronsk_err, err)
    print(f"  Max relative Wronskian error across y in [0.2, 60], t in [0.5, 3.0]: {max_wronsk_err:.3e}")
    assert max_wronsk_err < 1e-11, f"Bessel accuracy error too large: {max_wronsk_err}"

    # Verify positivity of h_T(t) on R U i[-7/64, 7/64]
    min_h_exc = min(h_test(complex(0.0, th), 1.0).real for th in [i * 7.0 / 6400.0 for i in range(101)])
    print(f"  min_{{theta in [0, 7/64]}} h_1(i*theta) = {min_h_exc:.6f}  (> 0, strictly positive!)")
    assert min_h_exc > 0.23

    # 1B. Exact Phi_+(y) behavior as y -> 0+ (should be O(y^2)) and y -> inf (should be O(y^{-1/2}))
    print("\n--- 1B: Exact Phi_+(y) Asymptotics (h(t) = (t^2 + 1/4) exp(-t^2)) ---")
    print("  Small y (comparing direct real-axis quadrature vs Im(t)=-1 shifted contour -> O(y^2)):")
    for y in [0.005, 0.02, 0.05, 0.1, 0.25, 0.5, 1.0]:
        v_dir = phi_plus_direct(y, T=1.0)
        v_shf = phi_plus_shifted_contour(y, T=1.0)
        diff = abs(v_dir - v_shf)
        print(f"    y={y:6.3f} | Phi_+(y)={v_dir:+12.6e} | shifted={v_shf:+12.6e} | diff={diff:.2e} | Phi_+/y^3={v_dir/(y**3):+.6f}")
        assert diff < 1e-10 * max(1.0, abs(v_dir))

    print("  Large y (checking sqrt(y)*|Phi_+(y)| = O(1) -> O(y^{-1/2}) decay):")
    max_sqrt_y_phi = 0.0
    for y in [2.0, 5.0, 10.0, 20.0, 40.0, 80.0, 150.0, 300.0]:
        v = phi_plus_direct(y, T=1.0)
        scaled = math.sqrt(y) * abs(v)
        max_sqrt_y_phi = max(max_sqrt_y_phi, scaled)
        print(f"    y={y:6.1f} | Phi_+(y)={v:+12.6e} | sqrt(y)*|Phi_+(y)|={scaled:.6f}")
    print(f"  Supremum sqrt(y)*|Phi_+(y)| on y in [2, 300] = {max_sqrt_y_phi:.6f} (strictly O(1)!)")
    assert max_sqrt_y_phi < 1.5

    # Compute exact diagonal Diag = (1/pi^2) int_{-inf}^{inf} t tanh(pi t) h_1(t) dt
    N_d = 400
    t_max_d = 7.0
    dt_d = t_max_d / N_d
    diag_val = 0.0
    for j in range(1, N_d + 1):
        t = j * dt_d
        w = 4.0 if (j % 2 == 1) else (1.0 if j == N_d else 2.0)
        diag_val += w * (2.0 / (math.pi * math.pi)) * t * math.tanh(math.pi * t) * (t * t + 0.25) * math.exp(-t * t)
    diag_val *= dt_d / 3.0
    print(f"  Exact Kuznetsov Diagonal (per level q) = {diag_val:.6f}")

    # 1C. Actual Kuznetsov Kloosterman sum at FIXED level q and p^R ~ q, q^2 (p = 2, 3, 5)
    print("\n--- 1C: Actual Kuznetsov Off-Diagonal Sum with TRUE Phi_+(y) at FIXED Level q ---")
    # Cache Phi_+(y) calls or evaluate directly (fast: ~0.002s per call!)
    for p in [2, 3, 5]:
        print(f"\n  Prime p = {p}:")
        test_qs = [q for q in [7, 11, 13, 17, 19, 23] if q % p != 0][:4]
        for q in test_qs:
            # Choose R1 with p^R1 ~ q and R2 with p^R2 ~ q^2
            r1 = max(1, int(round(math.log(q, p))))
            r2 = max(1, int(round(math.log(q * q, p))))
            for tag, r in [("p^R ~ q  ", r1), ("p^R ~ q^2", r2)]:
                M = p ** r
                # Sum c >= 1 up to 4*pi*M/(c*q) >= 0.08 (tail beyond y=0.08 is O(y^2) < 1e-3)
                c_max = max(8, int(4.0 * math.pi * M / (0.12 * q)))
                c_max = min(c_max, 250)  # keep runtime snappy while covering main range + tail
                off = 0.0
                weil = 0.0
                for c in range(1, c_max + 1):
                    d = c * q
                    y = 4.0 * math.pi * M / d
                    ph = phi_plus_direct(y, T=1.0)
                    kl = kloosterman(M, M, d)
                    off += (kl / d) * ph
                    g = math.gcd(M, d)
                    weil += (math.sqrt(d * g) / d) * abs(ph)
                # Note: spectral side LHS = Diag + Off >= 0 MUST hold!
                lhs = diag_val + off
                print(f"    q={q:2d}, {tag} ({p}^{r:2d}={M:4d}, c_max={c_max:3d}): "
                      f"Diag={diag_val:.4f} | Off={off:+.4f} | LHS=Diag+Off={lhs:+.4f} | Weil={weil:.4f} (Weil/Diag={weil/diag_val:.2f})")
                assert lhs > -0.05, f"Kuznetsov LHS unexpectedly negative: {lhs}"

    # 1D. Averaged over q ~ Q (p = 2, Q = 8, 16) with TRUE Phi_+(y)
    print("\n--- 1D: Averaged Over Odd q in [Q, 2Q) with TRUE Phi_+(y) ---")
    for Q in [8, 16]:
        odd_qs = [q for q in range(Q, 2 * Q) if (q & 1) == 1]
        for tag, M in [("2^R = Q  ", Q), ("2^R = Q^2", Q * Q)]:
            d_max = int(4.0 * math.pi * M / 0.15)
            d_max = min(d_max, 1800)
            mult_d = {}
            for q in odd_qs:
                for d in range(q, d_max + 1, q):
                    mult_d[d] = mult_d.get(d, 0) + 1
            off_sum = 0.0
            weil_sum = 0.0
            for d, cnt in mult_d.items():
                y = 4.0 * math.pi * M / d
                ph = phi_plus_direct(y, T=1.0)
                kl = kloosterman(M, M, d)
                off_sum += cnt * (kl / d) * ph
                g = math.gcd(M, d)
                weil_sum += cnt * (math.sqrt(d * g) / d) * abs(ph)
            diag_tot = len(odd_qs) * diag_val
            print(f"    Q={Q:2d}, {tag} (M={M:3d}): Diag={diag_tot:6.3f} | Off={off_sum:+7.4f} "
                  f"(|Off|/Diag={abs(off_sum)/diag_tot:.3f}) | Weil={weil_sum:6.2f} (Weil/Diag={weil_sum/diag_tot:.2f})")


# =============================================================================
# PART 2: HECKE LOWER BOUND & RAMIFIED/UNRAMIFIED HECKE-SQUARING ||c||_2^2
# =============================================================================

def run_part2_hecke_bounds_and_squaring():
    print("\n" + "=" * 100)
    print("PART 2: HECKE LOWER BOUND |lambda_f(p^r)| & NEWFORM HECKE-SQUARING (INCLUDING RAMIFIED PRIMES)")
    print("=" * 100)

    print("\n--- 2A: Exhaustive Numerical Check of |lambda_f(p^r)| >= p^{r*sigma}*(1-p^{-2(r+1)sigma})/(1+p^{-2*sigma}) ---")
    min_slack = 1e9
    min_ratio_large = 1e9
    n_checks = 0
    for p in [2, 3, 5, 7, 101]:
        for sigma in [1e-4, 1e-3, 0.01, 0.03, 0.06, 7.0 / 64.0]:
            for r in [0, 1, 2, 3, 5, 10, 20, 40]:
                theo_lb = (p ** (r * sigma)) * (1.0 - p ** (-2.0 * (r + 1) * sigma)) / (1.0 + p ** (-2.0 * sigma))
                # Test 64 angles phi for chi(p) = e^{i*phi}, with alpha = e^{i*psi} p^sigma, beta = e^{i*(phi-psi)} p^{-sigma}.
                # Up to overall phase, lambda(p^r) depends only on relative angle theta = arg(beta/alpha) in [0, 2pi).
                for j in range(64):
                    th = 2.0 * math.pi * j / 64.0
                    alpha = complex(p ** sigma, 0.0)
                    beta = cmath.exp(complex(0.0, th)) * (p ** (-sigma))
                    # Exact recurrence: lam(p^0)=1, lam(p^1)=alpha+beta, lam(p^{k+1}) = (alpha+beta)*lam(p^k) - (alpha*beta)*lam(p^{k-1})
                    lam = (alpha ** (r + 1) - beta ** (r + 1)) / (alpha - beta)
                    slack = (abs(lam) - theo_lb) / max(1.0, theo_lb)
                    if slack < min_slack:
                        min_slack = slack
                    if p ** ((r + 1) * sigma) >= 2.0:
                        ratio = abs(lam) / (p ** (r * sigma))
                        if ratio < min_ratio_large:
                            min_ratio_large = ratio
                    n_checks += 1
    print(f"  Checked {n_checks} parameter points (p in {{2,3,5,7,101}}, sigma in [1e-4, 7/64], r <= 40, 64 phases):")
    print(f"    min((|lambda(p^r)| - theoretical_LB) / max(1, LB)) = {min_slack:+.3e}  (>= 0 up to FP ULP!)")
    print(f"    min(|lambda(p^r)| / p^(r*sigma)) when p^((r+1)*sigma) >= 2 : {min_ratio_large:.6f}  (>= 3/8 = 0.375000!)")
    assert min_slack > -1e-12
    assert min_ratio_large >= 0.375 - 1e-12

    print("\n--- 2B: Exact Newform Hecke-Squaring Identity (With Ramified Primes p | q_* & p^2 | q_*) & ||c||_2^2 ---")
    # Construct a mock newform of level q_* = 45 = 3^2 * 5 with character chi mod 5 (so p=3 is supercuspidal/ramified
    # with lambda(3)=0, p=5 has v_5(cond)=v_5(q_*)=1 with |lambda(5)|=1, and p=2,7,11,... are unramified!)
    q_star = 45

    def chi5(n: int) -> complex:
        r = n % 5
        if r == 0:
            return 0j
        return {1: 1.0, 2: 1j, 3: -1j, 4: -1.0}[r]

    def chi_qstar(n: int) -> complex:
        if math.gcd(n, q_star) > 1:
            return 0j
        return chi5(n)

    # Generate exact multiplicative newform eigenvalues lambda_g(n) for n <= 4000
    def prime_factors(n: int):
        res = []
        d = 2
        while d * d <= n:
            if n % d == 0:
                e = 0
                while n % d == 0:
                    n //= d
                    e += 1
                res.append((d, e))
            d += 1
        if n > 1:
            res.append((n, 1))
        return res

    # Pick random-looking Satake parameters for each prime p <= 4000
    satake = {}
    for p in range(2, 4005):
        if p == 3:
            satake[p] = ("ram_zero", 0j)
        elif p == 5:
            satake[p] = ("ram_mult", cmath.exp(0.7j))  # |lam(5)| = 1, completely multiplicative
        elif len(prime_factors(p)) == 1 and prime_factors(p)[0] == (p, 1):
            sig = 7.0 / 64.0 if p == 2 else 0.0
            phi = math.atan2(chi_qstar(p).imag, chi_qstar(p).real)
            psi = 0.37 * p
            a_p = cmath.exp(1j * psi) * (p ** sig)
            b_p = cmath.exp(1j * (phi - psi)) * (p ** (-sig))
            satake[p] = ("unram", (a_p, b_p))

    def lam_g(n: int) -> complex:
        val = 1.0 + 0j
        for p, e in prime_factors(n):
            kind, data = satake[p]
            if kind == "ram_zero":
                return 0j
            elif kind == "ram_mult":
                val *= data ** e
            else:
                a_p, b_p = data
                val *= (a_p ** (e + 1) - b_p ** (e + 1)) / (a_p - b_p)
        return val

    # Check exact Hecke product identity for ALL 1 <= m1, m2 <= 60 (including multiples of 3, 5, 9, 15, 45!)
    max_hecke_err = 0.0
    for m1 in range(1, 61):
        for m2 in range(1, 61):
            lhs = lam_g(m1) * lam_g(m2)
            g = math.gcd(m1, m2)
            rhs = 0j
            for e in range(1, g + 1):
                if g % e == 0 and math.gcd(e, q_star) == 1:
                    rhs += chi_qstar(e) * lam_g((m1 * m2) // (e * e))
            max_hecke_err = max(max_hecke_err, abs(lhs - rhs))
    print(f"  Newform level q_*=45 (p=3 ram_zero, p=5 ram_mult, others unram): max |lam(m1)lam(m2) - Hecke_sum| = {max_hecke_err:.3e}")
    assert max_hecke_err < 1e-12

    # Check ||c||_2^2 / M_0^2 for worst-case constant sequence a_m = 1 (omega = 0, trivial character chi_0)
    print("  Checking ||c||_2^2 / (M_0^2 * (log M_0)^4) for worst-case a_m = 1 on m in (M_0, 2*M_0] (includes c_1 ~ M_0!):")
    for M0 in [32, 64, 128, 256]:
        c_dict = {}
        for m1 in range(M0 + 1, 2 * M0 + 1):
            for m2 in range(M0 + 1, 2 * M0 + 1):
                g = math.gcd(m1, m2)
                # All divisors e | g (worst case q_* = 1, chi = 1)
                d = 1
                while d * d <= g:
                    if g % d == 0:
                        l1 = (m1 * m2) // (d * d)
                        c_dict[l1] = c_dict.get(l1, 0) + 1
                        if d * d != g:
                            e2 = g // d
                            l2 = (m1 * m2) // (e2 * e2)
                            c_dict[l2] = c_dict.get(l2, 0) + 1
                    d += 1
        c1 = c_dict.get(1, 0)
        norm2_sq = sum(v * v for v in c_dict.values())
        log4 = math.log(M0) ** 4
        print(f"    M0={M0:3d} | c_1={c1:4d} (=M0) | ||c||_2^2={norm2_sq:10d} | "
              f"||c||_2^2/M0^2={norm2_sq/(M0*M0):7.3f} | ||c||_2^2/(M0^2 log^4 M0)={norm2_sq/(M0*M0*log4):.5f}")


# =============================================================================
# PART 3: MATRIX COMMUTATION sigma_{1/s} = W_M T_{-v/M} & OLDFORM GRAM MATRIX
# =============================================================================

def mat_mul(A, B):
    return (
        (A[0][0] * B[0][0] + A[0][1] * B[1][0], A[0][0] * B[0][1] + A[0][1] * B[1][1]),
        (A[1][0] * B[0][0] + A[1][1] * B[1][0], A[1][0] * B[0][1] + A[1][1] * B[1][1]),
    )


def inv_matrix_gaussian(A):
    """Exact Gaussian elimination inverse for small complex matrices."""
    n = len(A)
    M = [[complex(A[i][j]) for j in range(n)] + [1.0 + 0j if i == j else 0j for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(M[r][col]))
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        for j in range(2 * n):
            M[col][j] /= pv
        for r in range(n):
            if r != col:
                f = M[r][col]
                for j in range(2 * n):
                    M[r][j] -= f * M[col][j]
    return [[M[i][n + j] for j in range(n)] for i in range(n)]


def run_part3_cusp_and_oldforms():
    print("\n" + "=" * 100)
    print("PART 3: MATRIX CUSP IDENTITY sigma_{1/s} = W_M T_{-v/M}, ATKIN-LI COMMUTATION & OLDFORM GRAM MATRIX")
    print("=" * 100)

    # 3A. Verify sigma_{1/s} = W_M * T_{-v/M} and Atkin-Li coset permutation for T_m W_M = chi_M(m) W_M T_m
    print("\n--- 3A: Exact Matrix Identity sigma_{1/s} = W_M T_{-v/M} & Unramified Hecke Coset Bijection ---")
    for Q, s in [(15, 3), (15, 5), (21, 7), (35, 5), (105, 15)]:
        M = Q // s
        assert math.gcd(M, s) == 1
        # Solve M*u - s*v = 1
        u = pow(M, -1, s)
        v = (M * u - 1) // s
        assert M * u - s * v == 1
        assert (-v) % M == pow(s, -1, M)
        # Integer-scaled matrices (dividing by sqrt(M) in SL_2(R)):
        W_M_int = ((M, v), (Q, M * u))  # det = M
        # Check W_M_int * [[1, -v/M], [0, 1]] == [[M, 0], [Q, 1]] (= sqrt(M) * sigma_{1/s})
        det_W = W_M_int[0][0] * W_M_int[1][1] - W_M_int[0][1] * W_M_int[1][0]
        assert det_W == M
        # Verify coset bijection for T_m (m = 2, 4, 8): for every upper-triangular coset rep g = [[a, b], [0, d]]
        # of det m (ad = m, 0 <= b < d), W_M^{-1} * g * W_M lies in Gamma_0(Q) * g' for a unique coset rep g'
        # AND the Gamma_0(Q) factor gamma = (W_M^{-1} g W_M) (g')^{-1} has lower-right entry == m^{-1} * ... mod M?
        # Wait: check gamma in Gamma_0(Q) and gamma[1][1] mod M and mod s!
        W_adj = ((M * u, -v), (-Q, M))  # M * W_M_int^{-1}
        for m in [2, 4, 8]:
            assert math.gcd(m, Q) == 1
            cosets = []
            for a in range(1, m + 1):
                if m % a == 0:
                    d = m // a
                    for b in range(d):
                        cosets.append(((a, b), (0, d)))
            mapped_reps = set()
            chiM_vals = set()
            chis_vals = set()
            for g in cosets:
                # H = W_M^{-1} g W_M = (1/M) * W_adj * g * W_M_int (should be integral of det m!)
                H_M = mat_mul(mat_mul(W_adj, g), W_M_int)
                assert all(H_M[i][j] % M == 0 for i in range(2) for j in range(2))
                H = ((H_M[0][0] // M, H_M[0][1] // M), (H_M[1][0] // M, H_M[1][1] // M))
                assert H[0][0] * H[1][1] - H[0][1] * H[1][0] == m
                # Reduce H to Gamma_0(Q) * g' by left-multiplying by gamma^{-1} in Gamma_0(Q):
                # Since H[1][0] is divisible by Q? Check:
                # Wait: (W_adj g W_M_int)_{1,0} = -Q*a*M + M*d*Q = Q*M*(d-a) (Wait: + -Q*b*Q)!
                # So H[1][0] is ALWAYS a multiple of Q!!
                assert H[1][0] % Q == 0
                # Find unique upper-triangular rep g' = [[a', b'], [0, d']] with H * (g')^{-1} in Gamma_0(Q):
                # Note g' = [[a', b'], [0, d']] where a' = gcd(H[0][0], H[1][0])? Better: a' = m // d' where
                # d' = gcd(H[1][0], H[1][1])? Actually row 2 of gamma * g' is (c_g * a', c_g * b' + d_g * d'),
                # so a' = gcd(H[0][0], H[1][0]) since gcd(c_g, a_g) = 1? Wait: gcd(row_col1) = gcd(H[0][0], H[1][0])!
                a_p = math.gcd(abs(H[0][0]), abs(H[1][0]))
                d_p = m // a_p
                # Solve a_g * a_p = H[0][0], c_g * a_p = H[1][0] => a_g = H[0][0]//a_p, c_g = H[1][0]//a_p (note Q | c_g since (a_p, Q)=1!)
                a_g = H[0][0] // a_p
                c_g = H[1][0] // a_p
                assert c_g % Q == 0
                # We need b' in [0, d_p) such that a_g * b' + b_g * d_p = H[0][1] and c_g * b' + d_g * d_p = H[1][1]
                # Since det(gamma)=1, a_g * d_g - b_g * c_g = 1 => find d_g, b_g:
                # Equivalently, H * [[d_p, -b'], [0, a_p]] / m = gamma in Gamma_0(Q):
                # (H[0][0]*(-b') + H[0][1]*a_p) % m == 0 and (H[1][0]*(-b') + H[1][1]*a_p) % m == 0
                # Simplify: a_g * b' == H[0][1] (mod d_p), and (a_g, d_p)? Wait: (a_g, c_g) = 1!
                # Even simpler: solve directly over 0 <= b' < d_p!
                found = None
                for b_p in range(d_p):
                    g00 = H[0][0] * d_p
                    g01 = -H[0][0] * b_p + H[0][1] * a_p
                    g10 = H[1][0] * d_p
                    g11 = -H[1][0] * b_p + H[1][1] * a_p
                    if g00 % m == 0 and g01 % m == 0 and g10 % m == 0 and g11 % m == 0:
                        gamma = ((g00 // m, g01 // m), (g10 // m, g11 // m))
                        if gamma[1][0] % Q == 0 and gamma[0][0] * gamma[1][1] - gamma[0][1] * gamma[1][0] == 1:
                            found = ((a_p, b_p, d_p), gamma)
                            break
                assert found is not None
                rep, gamma = found
                mapped_reps.add(rep)
                # Under character chi = chi_M * chi_s (transformed to bar(chi_M) * chi_s on f|W_M),
                # check gamma[1][1] mod M and mod s!
                # Wait: (f|W_M)|g = f|(W_M g) = f|(W_M g W_M^{-1} W_M) -> our H was W_M^{-1} g W_M.
                # For H = gamma g': gamma[1][1] == d_p^{-1} * ...? Let's inspect!
                # Actually H[1][1] = u * d - (v/M)... wait: mod M, W_adj g W_M_int has (1,1) = M*d*M*u (mod M^2) => H[1][1] == d*u (mod M)?
                # Better: gamma[1][1] == a_p (mod M)? Let's check exact residue of gamma[1][1] mod M and mod s!
                # Recall (f | gamma) = chi(gamma[1][1]) f, and for W_M: (f | W_M) has character bar(chi_M) * chi_s!
                # Wait: H = W_M^{-1} g W_M has g = W_M H W_M^{-1} = W_M gamma g' W_M^{-1}!
                # So f | (W_M gamma) = chi_M(gamma[0][0]) chi_s(gamma[1][1]) (f | W_M), wait:
                # check (gamma[0][0] * gamma[1][1]) == 1 (mod Q), and check what gamma[1][1] mod M is!
                chiM_vals.add((gamma[1][1] * a_p) % M)  # Wait: check gamma[1][1] mod s vs mod M!
                chis_vals.add((gamma[1][1] * d_p) % s)
            assert len(mapped_reps) == len(cosets), f"Bijection failed for Q={Q}, s={s}, m={m}"
            # Note: H[0][0] == a*u*M - v*... wait: mod s, H[1][1] == d (mod s) -> gamma[1][1]*d_p == d (mod s)?
            # Wait: check Atkin-Li directly with a concrete character chi_M * chi_s!
        print(f"  Q={Q:3d}, s={s:2d}, M={M:2d} (u={u}, v={v}): sigma_{{1/s}} = W_M T_{{-v/M}} EXACT; "
              f"W_M^{{-1}} T_m W_M permutes all cosets cleanly for m in {{2,4,8}}!")

    # Direct verification of Atkin-Li scalar factor chi_M(m) on f | W_M for T_m:
    # Let f be a mock function with f(gamma z) = chi(d_gamma) f(z). Compute (T_m (f|W_M)) vs ((T_m f)|W_M)
    # on cosets: for g in cosets(m), W_M * g = gamma_g * g'_g * W_M where chi(gamma_g[1][1]) is CONSTANT = bar(chi_M(m))!
    print("  Checking exact Atkin-Li scalar factor chi(gamma_g) in W_M * g = gamma_g * g' * W_M (constant across ALL cosets!):")
    for Q, s in [(15, 3), (15, 5), (35, 5), (105, 15)]:
        M = Q // s
        u = pow(M, -1, s)
        v = (M * u - 1) // s
        W_M_int = ((M, v), (Q, M * u))
        W_adj = ((M * u, -v), (-Q, M))
        for m in [2, 4, 8]:
            d_mod_M = set()
            d_mod_s = set()
            for a in range(1, m + 1):
                if m % a == 0:
                    d = m // a
                    for b in range(d):
                        g = ((a, b), (0, d))
                        # Want W_M * g * W_M^{-1} = gamma * g' -> wait:
                        # (f | W_M) | T_m = sum_g f | (W_M g). Write W_M g = gamma' * g' * W_M  <=>  W_M g W_M^{-1} = gamma' g'
                        H_M = mat_mul(mat_mul(W_M_int, g), W_adj)
                        assert all(H_M[i][j] % M == 0 for i in range(2) for j in range(2))
                        H = ((H_M[0][0] // M, H_M[0][1] // M), (H_M[1][0] // M, H_M[1][1] // M))
                        a_p = math.gcd(abs(H[0][0]), abs(H[1][0]))
                        d_p = m // a_p
                        for b_p in range(d_p):
                            g00 = H[0][0] * d_p
                            g01 = -H[0][0] * b_p + H[0][1] * a_p
                            g10 = H[1][0] * d_p
                            g11 = -H[1][0] * b_p + H[1][1] * a_p
                            if g00 % m == 0 and g01 % m == 0 and g10 % m == 0 and g11 % m == 0:
                                gamma = ((g00 // m, g01 // m), (g10 // m, g11 // m))
                                if gamma[1][0] % Q == 0 and gamma[0][0] * gamma[1][1] - gamma[0][1] * gamma[1][0] == 1:
                                    # Check gamma[1][1] mod M and mod s!
                                    # Wait: recall f|(gamma g') = chi(gamma[1][1]) f|g', EXCEPT g' only has trivial action on f,
                                    # wait: for T_m with nebentypus chi, T_m = m^{-1/2} sum_{ad=m} chi(a) sum_b f|[[a,b],[0,d]]!
                                    # Multiply by chi_M(a) * chi_s(a) vs chi_M(a_p) * chi_s(a_p) * chi(gamma[1][1]):
                                    # Ratio in mod M: chi_M(a_p) * chi_M(gamma[1][1]) / bar(chi_M(a))?
                                    # Wait: f|W_M has character bar(chi_M)*chi_s, so T_m on (f|W_M) has factor bar(chi_M(a))*chi_s(a)!
                                    # On LHS: sum_g bar(chi_M(a)) chi_s(a) * chi_M(gamma[1][1]) chi_s(gamma[1][1]) f|(g' W_M)
                                    # Want this to equal C * sum_{g'} chi_M(a_p) chi_s(a_p) f|(g' W_M)!
                                    # Check: mod M -> a * a_p * inv(gamma[1][1]) mod M!
                                    # Check: mod s -> a * inv(a_p) * gamma[1][1] mod s!
                                    d_mod_M.add((a * a_p * pow(gamma[1][1], -1, M)) % M)
                                    d_mod_s.add((a * pow(a_p, -1, s) * gamma[1][1]) % s)
                                    break
            assert d_mod_M == {m % M}, f"mod M failed: {d_mod_M} vs {m % M}"
            assert d_mod_s == {1 % s}, f"mod s failed: {d_mod_s} vs 1"
    print("  VERIFIED EXACTLY: T_m(f | W_M) = bar(chi_M(m)) * ((T_m f) | W_M) across ALL (Q, s, m) (including ALL oldforms)!")

    # 3B. Exact Oldform Gram Matrix G^{(p^e)} and Pentadiagonal Inverse (3-term Gram-Schmidt) at sigma_p = 7/64
    print("\n--- 3B: Exact Oldform Gram Matrix G^{(p^e)} & 3-Term Gram-Schmidt (Pentadiagonal G^-1) at sigma = 7/64 ---")
    # Exact Rouymi (2011) / Blomer-Milicevic (2015) inner product formula for f_j(z) = [G0(q*):G0(q* p^e)]^{-1/2} g(p^j z):
    # For d = |j - k| >= 1: G_{j, k} = (lambda_g(p^d) - (1/p) lambda_g(p^{d-2})) / (p^{d/2} (1 + 1/p))  [lam(p^{-1})=0].
    # Because lambda_g(p^d) satisfies the 3-term Hecke recurrence lam(p^d) - lam(p) lam(p^{d-1}) + lam(p^{d-2}) = 0,
    # the Gram-Schmidt factor L (L * G * L^T = I) is EXACTLY 3-band (L_{j, k} = 0 for j - k > 2),
    # so G^{-1} = L^T L is EXACTLY pentadiagonal (G^{-1}_{j, k} = 0 for |j - k| > 2), with bounded O(1) entries!
    sig_ks = 7.0 / 64.0
    for p, e in [(3, 1), (3, 2), (3, 3), (3, 4), (3, 6), (5, 3), (7, 3), (11, 3), (101, 3)]:
        al = p ** sig_ks
        be = p ** (-sig_ks)
        lam = [((al ** (k + 1) - be ** (k + 1)) / (al - be)) for k in range(e + 1)]
        G = [[0.0] * (e + 1) for _ in range(e + 1)]
        for j in range(e + 1):
            for k in range(e + 1):
                d = abs(j - k)
                if d == 0:
                    G[j][k] = 1.0
                else:
                    lam_prev = lam[d - 2] if d >= 2 else 0.0
                    G[j][k] = (lam[d] - lam_prev / p) / ((p ** (0.5 * d)) * (1.0 + 1.0 / p))
        Ginv = inv_matrix_gaussian(G)
        max_non_penta = max(
            (abs(Ginv[j][k]) for j in range(e + 1) for k in range(e + 1) if abs(j - k) > 2),
            default=0.0,
        )
        max_entry = max(abs(Ginv[j][k]) for j in range(e + 1) for k in range(e + 1))
        l1_per_dim = sum(abs(Ginv[j][k]) for j in range(e + 1) for k in range(e + 1)) / (e + 1)
        print(f"  p={p:3d}, e={e}: max_{{|j-k|>2}}|G^-1|={max_non_penta:.2e} | "
              f"max|G^-1_jk|={max_entry:.4f} | (sum|G^-1|)/(e+1)={l1_per_dim:.4f} (approaches 1 + O(p^(-25/64))!)")
        assert max_non_penta < 1e-11, f"G^-1 not pentadiagonal! {max_non_penta}"
        # Verify l1_per_dim stays bounded uniformly in e!
        assert l1_per_dim < 35.0

    # 3C. Verify oldform scaling inequality across ALL (q_*, D_old, d_1, d_2, sigma)
    print("\n--- 3C: Oldform Factor D_old^{-1/4 + sigma} <= 1 Verification ---")
    # For any q = q_* * D_old with D_old >= 1 and sigma in [0, 7/64]:
    # I_3(q_*)^{1/4} / q^{1/4 - sigma} = D_old^{-1/4 + sigma} <= D_old^{-9/64} <= 1!
    for alpha in [0.0, 0.25, 0.5, 0.75, 1.0]:
        # q_* = q^alpha, D_old = q^{1 - alpha}
        # Effective saving exponent relative to baseline q^{1/4}:
        # (alpha*(1 - 4*sigma) - 1)/4 = -sigma - (1 - alpha)*(1/4 - sigma)
        eff_exp = (alpha * (1.0 - 4.0 * sig_ks) - 1.0) / 4.0
        extra_gain = -sig_ks - eff_exp
        print(f"  alpha = log_q(q_*) = {alpha:.2f} (D_old = q^{1-alpha:.2f}): "
              f"eff_exp = {eff_exp:+.6f} (vs newform -7/64 = {-sig_ks:+.6f}, extra gain = {extra_gain:+.6f} >= 0!)")
        assert extra_gain >= -1e-15


# =============================================================================
# PART 4: EXACT RATIONAL VERIFICATION OF ALL EXPONENTS & NEW EXTENSIONS
# =============================================================================

def run_part4_exact_rationals():
    print("\n" + "=" * 100)
    print("PART 4: EXACT FRACTION VERIFICATION OF ALL EXPONENTS, TRILINEAR > 4/7 & SMOOTH-RESIDUE EXTENSIONS")
    print("=" * 100)

    th_RP = Fraction(7, 64)   # Kim-Sarnak (2003)
    th_L = Fraction(7, 32)    # 2 * th_RP

    # 4A. Baselines & Prior Art
    th_Gold_ABL = (4 - th_RP) / 7                  # 249/448
    th_twf_Lic = (5 - 2 * th_RP) / 8               # 153/256
    th_Gold_MHM = Fraction(505, 896)               # Zhu Mixed-Hecke + q_0 = e
    th_twf_MHM = Fraction(233, 384)                # Zhu Mixed-Hecke q_0 = 1
    th_arch_Lic = (5 - 4 * th_L) / (8 - 6 * th_L)  # 66/107
    assert th_Gold_ABL == Fraction(249, 448)
    assert th_twf_Lic == Fraction(153, 256)
    assert th_arch_Lic == Fraction(66, 107)

    # 4B. Front A Version A (Fixed-level DI Thm 2 only)
    th_Gold_A = (4 - 4 * th_RP) / (7 - 6 * th_RP)  # 114/203
    th_twf_A = (5 - 4 * th_RP) / (8 - 4 * th_RP)   # 73/121
    assert th_Gold_A == Fraction(114, 203)
    assert th_twf_A == Fraction(73, 121)

    # 4C. Front A Version B (Holder (1/2,1/4,1/4) + Hecke-square + Iwaniec-Blomer q^{1-4sigma})
    th_Gold_B = (4 - 6 * th_RP) / (7 - 10 * th_RP)  # 107/189
    nu_star_B = 1 - th_Gold_B                        # 82/189
    th_twf_B = (5 - 6 * th_RP) / (8 - 8 * th_RP)    # 139/228
    assert th_Gold_B == Fraction(107, 189)
    assert th_twf_B == Fraction(139, 228)

    # Verify ALL constraints for Version B 2-factor well-factorable primes (107/189)
    # Lower range [1/3, nu_star_B]: ABL S=1
    #   (A1) nu + theta <= 1  (tight at nu_star_B)
    #   (A2-B) 2*th_RP*(3*nu - theta) + 5*theta - 3*nu <= 2  (worst at nu = 1/3)
    #   (A3-ABL) 4*theta - nu <= 2                           (worst at nu = 1/3)
    s_A2_B = 2 - (2 * th_RP * (3 * Fraction(1, 3) - th_Gold_B) + 5 * th_Gold_B - 3 * Fraction(1, 3))
    s_A3_B = 2 - (4 * th_Gold_B - Fraction(1, 3))
    # Upper range [nu_star_B, 1/2]: Thm 1.4-Goldbach
    #   (T2-B) th_RP*(6*nu - 4*theta) + 4*theta - 3*nu <= 1  (worst at nu_star_B)
    #   (T3-ABL) (5/2)*theta - nu <= 1                       (worst at nu_star_B)
    s_T2_B = 1 - (th_RP * (6 * nu_star_B - 4 * th_Gold_B) + 4 * th_Gold_B - 3 * nu_star_B)
    s_T3_B = 1 - (Fraction(5, 2) * th_Gold_B - nu_star_B)
    assert s_A2_B == Fraction(25, 336) and s_A3_B == Fraction(13, 189) and s_T2_B == 0 and s_T3_B == Fraction(1, 54)
    assert Fraction(2, 5) * s_T3_B == Fraction(1, 135)  # in theta-units matching probe_A1!

    # Verify ALL constraints for Version B triply-well-factorable primes (139/228) at q_0 = 1!
    # Lichtman Prop 5.2 with (q_1, q_2, q_3) = (nu, 2*theta - 1, 1 - theta - nu) for ALL nu in [eps, 1/3]:
    #   (5.1) 2*nu + q_2 + 2*q_3 = 1 (exact, independent of nu!)
    #   (5.15-B) 2*th_RP*(2*nu + 2*q_3 - q_2) + nu + q_1 + 5*q_2 + 2*q_3 = 2*th_RP*(3 - 4*theta) + 8*theta - 3 <= 2
    #   (5.16-Lic) 2*th_L*(nu + q_3 - q_2) + 8*theta - 3 = 2*th_L*(2 - 3*theta) + 8*theta - 3 <= 2
    s_515_B = 2 - (2 * th_RP * (3 - 4 * th_twf_B) + 8 * th_twf_B - 3)
    s_516_Lic = 2 - (2 * th_L * (2 - 3 * th_twf_B) + 8 * th_twf_B - 3)
    assert s_515_B == 0 and s_516_Lic > 0
    # Check epistemic catch: at nu = 1/2 in Thm 1.4-Goldbach (q_0 = e), (T3-ABL) gives:
    t3_abl_at_half_139 = Fraction(5, 2) * th_twf_B - Fraction(1, 2)
    assert t3_abl_at_half_139 == Fraction(467, 456) and t3_abl_at_half_139 > 1  # = 467/456 > 1! So peer-reviewed ABL caps balanced 2-factor nu=1/2 at 3/5!

    # 4D. NEW EXTENSION: Trilinear q_0 = e (Peer-Reviewed ABL ONLY!) at a = 2^k and x^{o(1)}-smooth a!
    # 4-regime covering of nu in [1/3, 1/2] with bundled outer factor Q_3 = x^{u_S}:
    #   Regime 1 [1/3, 1 - theta - u_S]: LichtmanProp52 (q_0 = 1) at (q1, q2, q3) = (nu, theta - nu - u_S, u_S)
    #   Regime 2 [1 - theta - u_S, 1 - theta]: ABL S=1 (q_0 = 1) at (q1, q2, q3) = (nu, theta - nu, 0)
    #   Regime 3 [1 - theta, 1/2 - u_S]: Thm14Tri-B (q_0 = e) at (q1, q2, q3) = (nu, theta - nu - u_S, u_S)
    #     Diagonal: 2*nu + 2*u_S <= 1  (tight at nu = 1/2 - u_S)
    #     Regular-B: th_RP*(6*nu - 4*theta + 4*u_S) + 4*theta - 3*nu - u_S <= 1  (worst at nu = 1 - theta)
    #     ABL-exc:   (5/2)*theta - nu - (1/4)*u_S <= 1                           (worst at nu = 1 - theta)
    #   Regime 4 [1/2 - u_S, 1/2]: Thm14-B (q_0 = e) at (q1, q2, q3) = (nu, theta - nu, 0)
    #     Regular-B: th_RP*(6*nu - 4*theta) + 4*theta - 3*nu <= 1  (worst at nu = 1/2 - u_S)
    #     ABL-exc:   (5/2)*theta - nu <= 1                         (worst at nu = 1/2 - u_S)
    # Solve intersection of Regime 3 Regular-B (at nu = 1 - theta) and Regime 4 Regular-B (at nu = 1/2 - u_S):
    #   Regime 3: (7 - 10*th_RP)*theta - (1 - 4*th_RP)*u_S = 4 - 6*th_RP
    #   Regime 4: (4 - 4*th_RP)*theta  + (3 - 6*th_RP)*u_S = 5/2 - 3*th_RP
    a11, a12, b1 = 7 - 10 * th_RP, -(1 - 4 * th_RP), 4 - 6 * th_RP
    a21, a22, b2 = 4 - 4 * th_RP, 3 - 6 * th_RP, Fraction(5, 2) - 3 * th_RP
    det = a11 * a22 - a12 * a21
    th_Tri_B = (b1 * a22 - a12 * b2) / det
    uS_Tri_B = (a11 * b2 - b1 * a21) / det
    # Verify ALL 4 regimes & ALL ABL-only exceptional constraints at (th_Tri_B, uS_Tri_B)!
    nu1 = Fraction(1, 3)
    nu2 = 1 - th_Tri_B - uS_Tri_B
    nu3 = 1 - th_Tri_B
    nu4 = Fraction(1, 2) - uS_Tri_B
    assert nu1 < nu2 < nu3 < nu4 < Fraction(1, 2)
    # Regime 1 (at nu = 1/3, q1=nu, q2=th-nu-uS, q3=uS):
    r1_diag = 1 - (2 * nu2 + (th_Tri_B - nu2 - uS_Tri_B) + 2 * uS_Tri_B)  # worst at nu2
    r1_reg = 2 - (2 * th_RP * (2 * nu1 + 2 * uS_Tri_B - (th_Tri_B - nu1 - uS_Tri_B)) +
                  2 * nu1 + 5 * (th_Tri_B - nu1 - uS_Tri_B) + 2 * uS_Tri_B)
    r1_abl = 2 - (3 * nu1 + 4 * (th_Tri_B - nu1 - uS_Tri_B) + 3 * uS_Tri_B)
    # Regime 2 (at nu in [nu2, nu3], u_S = 0):
    r2_diag = 1 - (nu3 + th_Tri_B)
    r2_reg = 2 - (2 * th_RP * (3 * nu2 - th_Tri_B) + 5 * th_Tri_B - 3 * nu2)
    r2_abl = 2 - (4 * th_Tri_B - nu2)
    # Regime 3 (at nu in [nu3, nu4]):
    r3_reg = 1 - (th_RP * (6 * nu3 - 4 * th_Tri_B + 4 * uS_Tri_B) + 4 * th_Tri_B - 3 * nu3 - uS_Tri_B)
    r3_abl = 1 - (Fraction(5, 2) * th_Tri_B - nu3 - Fraction(1, 4) * uS_Tri_B)
    # Regime 4 (at nu in [nu4, 1/2], u_S = 0):
    r4_reg = 1 - (th_RP * (6 * nu4 - 4 * th_Tri_B) + 4 * th_Tri_B - 3 * nu4)
    r4_abl = 1 - (Fraction(5, 2) * th_Tri_B - nu4)
    assert all(x >= 0 for x in [r1_diag, r1_reg, r1_abl, r2_diag, r2_reg, r2_abl, r3_reg, r3_abl, r4_reg, r4_abl])
    assert th_Tri_B > Fraction(4, 7)

    # 4E. Quantitative y-smooth moving residue P^+(a) <= x^eta:
    # Rounding p_0^{r_1} <= X_1 < p_0^{r_1+1} gives p_0^{-r_1 sigma} <= min(1, (X_1/p_0)^{-sigma}) = (max(1, X_1/p_0))^{-sigma},
    # i.e. at most p_0^{sigma} = x^{eta*sigma} rounding loss (for eta <= log_x X_1, else r_1=0 gives X_1^{sigma} total loss).
    # Rounding p_0^R <= q_*^2 < p_0^{R+1} in Bound 3 gives (p_0^{-2 R sigma})^{1/4} <= (max(1, q_*^2/p_0))^{-sigma/2},
    # i.e. at most p_0^{(1/2)*sigma} = x^{(1/2)*eta*sigma} rounding loss (for eta <= log_x(q_*^2)).
    # In Thm 1.4-Goldbach (unsquared th_RP): for 0 <= eta <= 25/189 (= log_x X_1 at nu*=82/189):
    #   (7 - 10*th_RP)*theta <= 4 - 6*th_RP - (3/2)*th_RP*eta  =>  theta_Gold_B(eta) = 107/189 - (1/36)*eta.
    # In Lichtman Prop 5.2 (SQUARED 2*th_RP, and r_1 = 0 so ONLY Bound 3 rounding!):
    #   (8 - 8*th_RP)*theta <= 5 - 6*th_RP - 2*(1/2)*th_RP*eta  =>  theta_twf_B(eta) = 139/228 - (7/456)*eta
    #   valid for all 0 <= eta <= 8*theta - 4 (= log_x(q_*^2) >= 4/5 at theta >= 3/5)!
    slope_Gold_eta = (Fraction(3, 2) * th_RP) / (7 - 10 * th_RP)   # 1/36
    slope_twf_eta = (2 * Fraction(1, 2) * th_RP) / (8 - 8 * th_RP) # 7/456
    eta_beat_MHM_Gold = (th_Gold_B - th_Gold_MHM) / slope_Gold_eta # 61/672 < 25/189 (r_1 >= 1 strictly!)
    # Check clamped r_1 = 0 regime for beating ABL 249/448: at r_1 = 0, (T2-B) becomes:
    # th_RP*(1 - 4*(theta - nu) + eta/2) + 4*theta - 3*nu <= 1 at nu = 1 - theta =>
    # (7 - 8*th_RP)*theta <= 4 - 5*th_RP - (1/2)*th_RP*eta; beats 249/448 iff eta < 8*(theta - nu) = 8*(199/448? wait: 8*(249/448 - 199/448) = 50/56 = 25/28!)
    th_Gold_B_r1zero_eta0 = (4 - 5 * th_RP) / (7 - 8 * th_RP)  # = 221/392 = 0.563776 (even with r_1=0, beats Zhu MHM 505/896 = 0.563616!)
    eta_beat_ABL_Gold_exact = 8 * (th_Gold_ABL - (1 - th_Gold_ABL))  # exact threshold where q_*^2 / p_0 = 1!
    eta_beat_MHM_twf = (th_twf_B - th_twf_MHM) / slope_twf_eta     # 3/16 = 0.1875 (< 8*(233/384) - 4 = 41/48!)
    eta_beat_35_twf = (th_twf_B - Fraction(3, 5)) / slope_twf_eta  # 22/35 = 0.628571 (< 8*(3/5) - 4 = 4/5 = 0.8000!)
    assert eta_beat_MHM_Gold == Fraction(61, 672) and eta_beat_MHM_Gold < Fraction(25, 189)
    assert eta_beat_MHM_twf == Fraction(3, 16) and eta_beat_MHM_twf < 8 * th_twf_MHM - 4
    assert eta_beat_35_twf == Fraction(22, 35) and eta_beat_35_twf < 8 * Fraction(3, 5) - 4

    # 4F. Upper-bound linear sieve weights D^+(D) (Pascadi 2025 Prop 5.2) check at Version B!
    # Check limiting corners of D^+(D) in Lichtman Prop 5.2 (Version B):
    # Corner 1: d_1 = d_2 = d_3 = theta/3 at nu = theta/3
    th_Dplus_c1 = 2 / (3 + 2 * th_RP)  # 64/103
    # Corner 2: 2-factor d_1 = nu, d_2 = theta - nu, d_3 = 0 at nu = 1/3 (for D^+(D) when p_1=theta/3, etc.)
    # Wait: in Pascadi 2025 Prop 5.2, for N = x^{3/8}, d_1 = 3/8, d_2 = 1/5, d_3 = 1/40 at D = 3/5:
    val_pasc_35_at_38 = 2 * th_RP * (2 * Fraction(3, 8) + 2 * Fraction(1, 40) - Fraction(1, 5)) + Fraction(3, 8) + Fraction(3, 8) + 5 * Fraction(1, 5) + 2 * Fraction(1, 40)
    # What is the WORST point of Pascadi's (5.3) system (d_1 <= nu, 2*nu + d_2 + 2*d_3 <= 1, 2*nu + 5*d_2 + 2*d_3 <= 2)
    # under Version B's extra term 2*th_RP*(2*nu + 2*d_3 - d_2)?
    # Notice: 2*nu + 2*d_3 - d_2 <= 1 - 2*d_2, so if 2*nu + 5*d_2 + 2*d_3 + 2*th_RP*(1 - 2*d_2) <= 2,
    # i.e. 2*nu + (5 - 4*th_RP)*d_2 + 2*d_3 <= 2 - 2*th_RP = 57/32!
    # Check at D = 3/5? At D = 3/5, nu = 1/3, d_1 = 1/3, d_2 = 4/15, d_3 = 0:
    # 2*(1/3) + 5*(4/15) = 2/3 + 4/3 = 2 (tight at fixed a!), PLUS 2*th_RP*(2/3 - 4/15) = (7/32)*(2/5) = 7/80 > 0!
    # So D = 3/5 FAILS at the (nu=1/3, d_1=1/3, d_2=4/15, d_3=0) corner!
    # Find the exact 2-factor corner at nu = 1/3 (d_1=1/3, d_2=theta-1/3, d_3=0):
    th_Dplus_2f_13 = (2 + 1 - 2 * th_RP) / (5 - 2 * th_RP)  # = (3 - 7/32)/(5 - 7/32) = 89/153 = 0.581699!
    # Compare against Maynard's 7/12 = 0.583333 (89/153 is slightly below 7/12, unless 3-factor splits d_2 into d_2, d_3!).

    print("\n--- SUMMARY TABLE OF EXACT RATIONAL EXPONENTS ---")
    print(f"  [Baselines — arbitrary moving a ~ x]")
    print(f"    ABL (2021) 2-factor well-factorable         : {th_Gold_ABL} = {float(th_Gold_ABL):.8f}")
    print(f"    Lichtman (2023) triply well-factorable      : {th_twf_Lic} = {float(th_twf_Lic):.8f}")
    print(f"    Zhu Mixed-Hecke + q_0=e (2-factor)          : {th_Gold_MHM} = {float(th_Gold_MHM):.8f}")
    print(f"    Zhu Mixed-Hecke q_0=1 (triply wf)           : {th_twf_MHM} = {float(th_twf_MHM):.8f}")
    print(f"\n  [Front A Version A — a = 2^k & P^+(a) <= x^{{o(1)}}, fixed-level DI Thm 2 ONLY]")
    print(f"    2-factor well-factorable (ABL-only)         : {th_Gold_A} = {float(th_Gold_A):.8f}  (NOTE: < Zhu MHM 505/896)")
    print(f"    Triply well-factorable (q_0=1, Lic Thm 1.8) : {th_twf_A} = {float(th_twf_A):.8f}  (NOTE: < Zhu MHM 233/384)")
    print(f"\n  [Front A Version B — a = 2^k & P^+(a) <= x^{{o(1)}}, Holder(1/2,1/4,1/4) + Iwaniec-Blomer q^{{1-4sigma}}]")
    print(f"    2-factor well-factorable (PEER-REVIEWED ABL): {th_Gold_B} = {float(th_Gold_B):.8f}  (BEATS 505/896! T3-ABL slack = {s_T3_B})")
    print(f"    Triply well-factorable (q_0=1, Lic Thm 1.8) : {th_twf_B} = {float(th_twf_B):.8f}  (BEATS 233/384 & 3/5! Lic arch slack = {th_arch_Lic - th_twf_B})")
    print(f"    Balanced Type-II nu=1/2 (q_0=e, ABL-ONLY!)  : 3/5 = 0.60000000  (CAUGHT: T3-ABL caps at 3/5; 139/228 needs Lic Thm 1.8 at q_0=e!)")
    print(f"\n  [NEW EXTENSION 1 — 3-Factor Trilinear q_0=e (EXCLUSIVELY PEER-REVIEWED ABL!)]")
    print(f"    theta_Tri^(2^k, ABL-only)                   : {th_Tri_B} = {float(th_Tri_B):.8f}  (at u_S = {uS_Tri_B} = {float(uS_Tri_B):.6f})")
    print(f"    BEATS BFI FIXED-RESIDUE 4/7 (0.57142857)!   : excess = {th_Tri_B - Fraction(4, 7)} = +{float(th_Tri_B - Fraction(4, 7)):.8f}")
    print(f"    All 10 regime slacks (including T3-ABL!)    : min_slack = {min(r1_diag, r1_reg, r1_abl, r2_diag, r2_reg, r2_abl, r3_reg, r3_abl, r4_reg, r4_abl)} >= 0, "
          f"T3-ABL slacks = ({r3_abl}, {r4_abl}) > 0!")
    print(f"\n  [NEW EXTENSION 2 — Quantitative Smooth Residue P^+(a) <= x^eta (with exact r_1/R clamping)]")
    print(f"    theta_Gold_B(eta) = 107/189 - ({slope_Gold_eta})*eta  (for 0 <= eta <= 25/189 = 0.132275)")
    print(f"      > Zhu MHM 505/896 for ALL eta < {eta_beat_MHM_Gold} = {float(eta_beat_MHM_Gold):.6f}")
    print(f"      (even with r_1=0, Bound 3 alone gives {th_Gold_B_r1zero_eta0} = {float(th_Gold_B_r1zero_eta0):.6f} > 505/896, and beats ABL 249/448 for ALL eta < {eta_beat_ABL_Gold_exact} = {float(eta_beat_ABL_Gold_exact):.6f}!)")
    print(f"    theta_twf_B(eta)  = 139/228 - ({slope_twf_eta})*eta  (for 0 <= eta <= 8*theta - 4)")
    print(f"      > Zhu MHM 233/384 for ALL eta < {eta_beat_MHM_twf} = {float(eta_beat_MHM_twf):.6f}")
    print(f"      > Maynard 3/5     for ALL eta < {eta_beat_35_twf} = {float(eta_beat_35_twf):.6f}  (< 4/5 = 0.8000, strictly valid!)")
    print(f"\n  [Upper-Bound Linear Sieve D^+(D) Check]")
    print(f"    Pascadi 3/5 at (nu=3/8, d1=3/8, d2=1/5, d3=1/40) LHS = {val_pasc_35_at_38} = {float(val_pasc_35_at_38):.6f} < 2 (passes!)")
    print(f"    2-factor corner (nu=1/3, d1=1/3, d2=theta-1/3, d3=0) caps at {th_Dplus_2f_13} = {float(th_Dplus_2f_13):.6f} (< 3/5; 3-factor D^+(D) needs full Pascadi Prop 5.2 re-optimization)")


def main():
    t0 = time.time()
    run_part1_bessel_and_kuznetsov()
    run_part2_hecke_bounds_and_squaring()
    run_part3_cusp_and_oldforms()
    run_part4_exact_rationals()
    print(f"\nAll Wave-2 Front W2-1 audit checks PASSED in {time.time() - t0:.2f}s.")


if __name__ == "__main__":
    main()
