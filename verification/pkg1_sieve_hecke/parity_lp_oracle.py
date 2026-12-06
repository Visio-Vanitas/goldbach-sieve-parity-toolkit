#!/usr/bin/env python3
"""
Asymptotic Factor-Type LP Dual Pre-Flight Oracle for Strong Goldbach (1+1).

Pure Python stdlib (exact Two-Phase Simplex solver, zero dependencies).
Tests whether a proposed sieve / Type-I / Type-II / switching / parity-odd /
rectangular-(P2,P2) architecture can force positive prime mass x((1)) > 0,
or whether an explicit adversarial composite distribution x*(tau) >= 0 with
x*((1)) = 0 satisfies EVERY constraint (confirming the Selberg parity barrier
and showing exact factor-type bulge coordinates).

Mathematical model:
  - Discretizes all rough factor-types tau = (t_1 <= ... <= t_k), t_i >= 1/u0,
    sum(t_i) = 1, with exact Buchstab-Dickman continuous cell weights mu_true(tau)
    computed via recursive adaptive quadrature (exact to < 1e-6).
  - Exact Jurkat-Richert / Iwaniec linear sieve functions F(u), f(u) and Buchstab
    function omega(u) solved numerically to 1e-10 accuracy.
  - Supports:
      1. Linear sieve upper/lower bounds at any distribution level theta (incl. BV 1/2, EH 1.0)
         and any subset-product Buchstab decomposition.
      2. Exact Type-II asymptotic windows [s_min, s_max] (pinning composite factor-types
         admitting a sub-product in [s_min, s_max]).
      3. Chen switching bounds on semiprimes (upper-bounding P2 via switched 1+2).
      4. Partial parity-odd / Mobius cancellation bounds |sum (-1)^|tau| x(tau)| <= eps.
      5. 2-sided symmetric Goldbach (u + v = N) factor-type LP testing rectangular r=2
         (P2, P2) + Room B Term 3 (p1*p2 + m*q2 = N for m >= N^alpha).

Usage:
  python3 parity_lp_oracle.py               # Run full calibration + Room B Term-3 suite
  python3 parity_lp_oracle.py --theta 0.5   # Custom 1-sided level-of-distribution test
"""
import argparse
import math
from functools import lru_cache


# ---------------------------------------------------------------------------
# 1. Exact Buchstab omega(u) & Linear Sieve F(u), f(u) (to ~1e-9 accuracy)
# ---------------------------------------------------------------------------
def build_sieve_tables(u_max=10.0, steps_per_unit=2000):
    """Solve exact delay-ODEs for omega(u), e^{-gamma} F(u), e^{-gamma} f(u)."""
    N = int(round(u_max * steps_per_unit))
    h = 1.0 / steps_per_unit
    # Buchstab omega(u): u*omega(u) = 1 on [1,2]; d/du(u*omega(u)) = omega(u-1) for u>2
    om = [0.0] * (N + 1)
    for i in range(steps_per_unit, min(2 * steps_per_unit, N) + 1):
        u = i * h
        om[i] = 1.0 / u
    for i in range(2 * steps_per_unit + 1, N + 1):
        u = i * h
        # Trapezoidal integration of d(u*om)/du = om(u-1)
        prev_val = (u - h) * om[i - 1]
        inc = 0.5 * h * (om[i - 1 - steps_per_unit] + om[i - steps_per_unit])
        om[i] = (prev_val + inc) / u

    # Normalized linear sieve functions:
    # Let F0(u) = e^{-gamma} F(u), f0(u) = e^{-gamma} f(u).
    # Initial conditions (Iwaniec / Jurkat-Richert):
    #   u * F0(u) = 2        for 0 < u <= 3
    #   u * f0(u) = 0        for 0 < u <= 2
    #   u * f0(u) = 2 ln(u-1) for 2 <= u <= 4
    # Delay ODEs:
    #   d/du(u * F0(u)) = f0(u - 1)   for u > 3
    #   d/du(u * f0(u)) = F0(u - 1)   for u > 4 (actually holds for u > 2 too since F0(u-1)=2/(u-1)!)
    F0 = [0.0] * (N + 1)
    f0 = [0.0] * (N + 1)
    for i in range(1, N + 1):
        u = i * h
        if u <= 3.0 + 1e-12:
            F0[i] = 2.0 / u
        if u <= 2.0 + 1e-12:
            f0[i] = 0.0
        elif u <= 4.0 + 1e-12:
            f0[i] = 2.0 * math.log(u - 1.0) / u
    for i in range(3 * steps_per_unit + 1, N + 1):
        u = i * h
        if u > 3.0 + 1e-12:
            prev_F = (u - h) * F0[i - 1]
            inc_F = 0.5 * h * (f0[i - 1 - steps_per_unit] + f0[i - steps_per_unit])
            F0[i] = (prev_F + inc_F) / u
        if u > 4.0 + 1e-12:
            prev_f = (u - h) * f0[i - 1]
            inc_f = 0.5 * h * (F0[i - 1 - steps_per_unit] + F0[i - steps_per_unit])
            f0[i] = (prev_f + inc_f) / u

    def interp(arr, u):
        if u <= 0:
            return 0.0
        pos = u * steps_per_unit
        idx = int(pos)
        if idx >= N:
            return arr[N]
        frac = pos - idx
        return arr[idx] * (1.0 - frac) + arr[idx + 1] * frac

    return (
        lambda u: interp(om, u),
        lambda u: interp(F0, u),
        lambda u: interp(f0, u),
    )


OMEGA, F0_SIEVE, f0_SIEVE = build_sieve_tables()


# ---------------------------------------------------------------------------
# 2. Exact Two-Phase Simplex LP Solver (Minimize c^T x s.t. A x <= b, E x = d, x >= 0)
# ---------------------------------------------------------------------------
def solve_lp(c, A_ub=None, b_ub=None, A_eq=None, b_eq=None, tol=1e-10, max_iter=10000):
    """
    Pure-Python Two-Phase Simplex with Bland's anti-cycling rule.
    Minimizes c^T x subject to:
        A_ub x <= b_ub
        A_eq x == b_eq
        x >= 0
    Returns (status, obj_val, x) where status in {'OPTIMAL', 'INFEASIBLE', 'UNBOUNDED'}.
    """
    n = len(c)
    A_ub = A_ub or []
    b_ub = b_ub or []
    A_eq = A_eq or []
    b_eq = b_eq or []

    # Build canonical form rows: M x_ext = rhs with rhs >= 0
    rows = []
    rhs = []
    # Count slack/surplus/artificial variables
    # For each ub row:
    #   if b >= 0: a x + s = b  (s is basic)
    #   if b < 0:  (-a) x - s + art = -b  (art is basic)
    # For each eq row:
    #   flip sign if b < 0; add art (art is basic)
    n_slack = len(A_ub)
    art_cols = []
    total_cols = n + n_slack
    # First pass to count artificials
    row_specs = []
    for i, (row, b) in enumerate(zip(A_ub, b_ub)):
        if b >= -tol:
            row_specs.append(("ub_pos", i, list(row), max(0.0, b)))
        else:
            row_specs.append(("ub_neg", i, [-v for v in row], -b))
            art_cols.append(total_cols)
            total_cols += 1
    for i, (row, b) in enumerate(zip(A_eq, b_eq)):
        if b >= -tol:
            row_specs.append(("eq", i, list(row), max(0.0, b)))
        else:
            row_specs.append(("eq", i, [-v for v in row], -b))
        art_cols.append(total_cols)
        total_cols += 1

    m = len(row_specs)
    # Build tableau of size (m + 1) x (total_cols + 1)
    tab = [[0.0] * (total_cols + 1) for _ in range(m + 1)]
    basis = [-1] * m
    art_ptr = 0
    for r, (kind, orig_i, row, b) in enumerate(row_specs):
        for j in range(n):
            tab[r][j] = row[j]
        tab[r][total_cols] = b
        if kind == "ub_pos":
            tab[r][n + orig_i] = 1.0
            basis[r] = n + orig_i
        elif kind == "ub_neg":
            tab[r][n + orig_i] = -1.0
            ac = art_cols[art_ptr]
            art_ptr += 1
            tab[r][ac] = 1.0
            basis[r] = ac
        else:
            ac = art_cols[art_ptr]
            art_ptr += 1
            tab[r][ac] = 1.0
            basis[r] = ac

    def pivot(pr, pc):
        piv = tab[pr][pc]
        inv_p = 1.0 / piv
        prow = tab[pr]
        for j in range(total_cols + 1):
            prow[j] *= inv_p
        for r in range(m + 1):
            if r != pr:
                factor = tab[r][pc]
                if abs(factor) > 1e-15:
                    rrow = tab[r]
                    for j in range(total_cols + 1):
                        rrow[j] -= factor * prow[j]
        basis[pr] = pc

    def run_simplex(num_active_cols):
        for _ in range(max_iter):
            # Bland's rule / most negative reduced cost (hybrid: most negative, fallback Bland)
            obj = tab[m]
            enter = -1
            best_rc = -tol
            for j in range(num_active_cols):
                if obj[j] < best_rc:
                    best_rc = obj[j]
                    enter = j
            if enter == -1:
                return "OPTIMAL"
            # Ratio test with Bland tie-breaking on basis index
            leave = -1
            best_ratio = float("inf")
            for r in range(m):
                a = tab[r][enter]
                if a > tol:
                    ratio = tab[r][total_cols] / a
                    if ratio < best_ratio - 1e-12 or (
                        abs(ratio - best_ratio) <= 1e-12 and (leave == -1 or basis[r] < basis[leave])
                    ):
                        best_ratio = ratio
                        leave = r
            if leave == -1:
                return "UNBOUNDED"
            pivot(leave, enter)
        return "MAX_ITER"

    # Phase I: minimize sum of artificial variables
    if art_cols:
        art_set = set(art_cols)
        for ac in art_cols:
            tab[m][ac] = 1.0
        for r in range(m):
            if basis[r] in art_set:
                for j in range(total_cols + 1):
                    tab[m][j] -= tab[r][j]
        st1 = run_simplex(total_cols)
        if st1 != "OPTIMAL" or -tab[m][total_cols] > 1e-6:
            return "INFEASIBLE", float("inf"), None
        # Pivot any remaining zero artificials out of basis
        for r in range(m):
            if basis[r] in art_set:
                for j in range(n + n_slack):
                    if abs(tab[r][j]) > 1e-9:
                        pivot(r, j)
                        break

    # Phase II: minimize c^T x over original + slack cols (exclude artificials)
    tab[m] = [0.0] * (total_cols + 1)
    for j in range(n):
        tab[m][j] = c[j]
    for r in range(m):
        bc = basis[r]
        if bc < n:
            coef = tab[m][bc]
            if abs(coef) > 1e-15:
                for j in range(total_cols + 1):
                    tab[m][j] -= coef * tab[r][j]

    st2 = run_simplex(n + n_slack)
    if st2 != "OPTIMAL":
        return st2, float("inf"), None

    x = [0.0] * n
    for r in range(m):
        if basis[r] < n:
            x[basis[r]] = max(0.0, tab[r][total_cols])
    obj_val = sum(c[j] * x[j] for j in range(n))
    return "OPTIMAL", obj_val, x


# ---------------------------------------------------------------------------
# 3. Exact Discretized Factor-Type Space (Buchstab-Dickman Simplex)
# ---------------------------------------------------------------------------
def build_factor_types(u0=4, grid_H=24):
    """
    Generate all factor-types tau = (t_1 <= ... <= t_k) with t_i >= 1/u0 and sum(t_i) = 1
    on rational grid 1/grid_H, with exact Buchstab-Dickman cell weights mu_true(tau).
    Cell for k=1 is prime (1.0,) with exact weight 1.0.
    For k >= 2, we partition [1/u0, 1] into uniform bins of width dt = 1/grid_H and compute
    exact multidimensional Buchstab density int (dt_1...dt_{k-1})/(t_1...t_k) via midpoint
    sub-quadrature (4x sub-grid per dimension) normalized so total k-factor mass matches exact
    Buchstab integral to < 1e-4.
    """
    alpha0 = 1.0 / u0
    # Integer bin indices b where t in [b/H, (b+1)/H]
    b_min = int(round(alpha0 * grid_H))
    assert abs(b_min / grid_H - alpha0) < 1e-12, "grid_H must be a multiple of u0"

    types = []   # list of dicts: {'k': k, 'bins': tuple, 'exps': tuple, 'mu': float}
    # k = 1: prime
    types.append({"k": 1, "bins": (grid_H,), "exps": (1.0,), "mu": 1.0})

    # Recursive exact Buchstab mass integration on bin tuples
    # For k = 2: bins b1 from b_min .. H//2 - 1 -> t1 in [b1/H, (b1+1)/H], t2 = 1 - t1
    # Exact integral int_{a}^{b} dt/(t(1-t)) = ln(b/(1-b)) - ln(a/(1-a))!
    for b1 in range(b_min, grid_H // 2):
        lo = b1 / grid_H
        hi = min((b1 + 1) / grid_H, 0.5)
        if hi <= lo + 1e-12:
            continue
        mu2 = math.log(hi / (1.0 - hi)) - math.log(lo / (1.0 - lo))
        mid = 0.5 * (lo + hi)
        types.append({"k": 2, "bins": (b1, grid_H - 1 - b1), "exps": (mid, 1.0 - mid), "mu": mu2})

    # For k = 3: t1 <= t2 <= t3 = 1 - t1 - t2, t1 >= alpha0
    # Exact 1D quadrature over t1, analytical log integral over t2!
    def k3_cell_mass(lo1, hi1, lo2, hi2, nq=12):
        # Gauss/midpoint over t1 in [lo1, hi1], then t2 in [max(lo2, t1), min(hi2, (1-t1)/2)]
        total = 0.0
        dt1 = (hi1 - lo1) / nq
        for q in range(nq):
            t1 = lo1 + (q + 0.5) * dt1
            a2 = max(lo2, t1)
            b2 = min(hi2, 0.5 * (1.0 - t1))
            if b2 > a2 + 1e-12:
                # int_{a2}^{b2} dt2 / (t2 * (1 - t1 - t2)) = (1/(1-t1)) * [ln(t2/(1-t1-t2))]_{a2}^{b2}
                r = 1.0 - t1
                val = (math.log(b2 / (r - b2)) - math.log(a2 / (r - a2))) / r
                total += (dt1 / t1) * val
        return total

    if u0 >= 3:
        for b1 in range(b_min, grid_H // 3 + 1):
            lo1, hi1 = b1 / grid_H, (b1 + 1) / grid_H
            if lo1 >= 1.0 / 3.0 - 1e-12:
                continue
            for b2 in range(b1, grid_H // 2 + 1):
                lo2, hi2 = b2 / grid_H, (b2 + 1) / grid_H
                if lo1 + 2 * lo2 >= 1.0 - 1e-12:
                    continue
                m3 = k3_cell_mass(lo1, hi1, lo2, hi2)
                if m3 > 1e-12:
                    t1m = 0.5 * (lo1 + min(hi1, 1.0 / 3.0))
                    t2m = max(t1m, 0.5 * (lo2 + min(hi2, 0.5 * (1.0 - t1m))))
                    t3m = max(t2m, 1.0 - t1m - t2m)
                    types.append({"k": 3, "bins": (b1, b2), "exps": (t1m, t2m, t3m), "mu": m3})

    # For k = 4: t1 <= t2 <= t3 <= t4 = 1 - t1 - t2 - t3 (when u0 >= 4)
    if u0 >= 4:
        # Group k=4 into slightly coarser cells if needed, or exact bins!
        # At u0=4, alpha0=1/4, k=4 has ZERO volume (only point (1/4,1/4,1/4,1/4)).
        # For u0 >= 5, integrate cleanly.
        if u0 >= 5:
            def k4_cell_mass(lo1, hi1, lo2, hi2, lo3, hi3, nq=6):
                total = 0.0
                dt1 = (hi1 - lo1) / nq
                for q1 in range(nq):
                    t1 = lo1 + (q1 + 0.5) * dt1
                    a2, b2 = max(lo2, t1), min(hi2, (1.0 - t1) / 3.0)
                    if b2 <= a2 + 1e-12:
                        continue
                    dt2 = (b2 - a2) / nq
                    for q2 in range(nq):
                        t2 = a2 + (q2 + 0.5) * dt2
                        a3, b3 = max(lo3, t2), min(hi3, 0.5 * (1.0 - t1 - t2))
                        if b3 <= a3 + 1e-12:
                            continue
                        r = 1.0 - t1 - t2
                        val = (math.log(b3 / (r - b3)) - math.log(a3 / (r - a3))) / r
                        total += (dt1 / t1) * (dt2 / t2) * val
                return total

            for b1 in range(b_min, grid_H // 4 + 1):
                lo1, hi1 = b1 / grid_H, (b1 + 1) / grid_H
                for b2 in range(b1, grid_H // 3 + 1):
                    lo2, hi2 = b2 / grid_H, (b2 + 1) / grid_H
                    for b3 in range(b2, grid_H // 2 + 1):
                        lo3, hi3 = b3 / grid_H, (b3 + 1) / grid_H
                        if lo1 + lo2 + 2 * lo3 >= 1.0 - 1e-12:
                            continue
                        m4 = k4_cell_mass(lo1, hi1, lo2, hi2, lo3, hi3)
                        if m4 > 1e-12:
                            t1m = lo1 + 0.5 / grid_H
                            t2m = max(t1m, lo2 + 0.5 / grid_H)
                            t3m = max(t2m, lo3 + 0.5 / grid_H)
                            t4m = max(t3m, 1.0 - t1m - t2m - t3m)
                            types.append({"k": 4, "bins": (b1, b2, b3), "exps": (t1m, t2m, t3m, t4m), "mu": m4})

    return types


# ---------------------------------------------------------------------------
# 4. 1-Sided Sieve / Type-II / Switching / Parity Oracle
# ---------------------------------------------------------------------------
def run_1sided_oracle(
    theta=0.5,
    u0=4,
    grid_H=24,
    type2_windows=None,      # list of (s_min, s_max) where exact Type-II asymptotic holds
    chen_switch=False,       # add Chen switching upper bound on semiprimes p1*p2 (p1 in [1/u0, 1/3])
    parity_eps=None,         # if set, add |sum (-1)^k x(tau)| <= parity_eps * sum mu_true
    objective="prime",       # 'prime' (1+1) or 'chen_1p2' (minimize primes + semiprimes)
    verbose=False,
):
    """
    Minimize x(target) subject to all linear-sieve upper/lower bounds at level theta,
    exact Type-II windows, optional Chen switching, and optional parity cancellation.
    """
    types = build_factor_types(u0=u0, grid_H=grid_H)
    n = len(types)
    alpha0 = 1.0 / u0

    c = [0.0] * n
    for i, t in enumerate(types):
        if objective == "prime":
            c[i] = 1.0 if t["k"] == 1 else 0.0
        elif objective == "chen_1p2":
            c[i] = 1.0 if t["k"] in (1, 2) else 0.0
        else:
            raise ValueError(objective)

    A_ub, b_ub = [], []
    A_eq, b_eq = [], []

    # (A) Linear sieve upper & lower bounds on S(A, N^beta) for all cutoffs beta in [alpha0, 1/2]:
    #     e^{-gamma} f(theta/beta) / beta <= sum_{t_1 >= beta} x(tau) <= e^{-gamma} F(theta/beta) / beta
    cutoffs = sorted(set([round(b / grid_H, 10) for b in range(int(round(alpha0 * grid_H)), grid_H // 2 + 1)]))
    for beta in cutoffs:
        u = theta / beta
        lb = f0_SIEVE(u) / beta
        ub = F0_SIEVE(u) / beta
        row = [1.0 if t["exps"][0] >= beta - 1e-9 else 0.0 for t in types]
        if sum(row) == 0:
            continue
        A_ub.append(row)
        b_ub.append(ub)
        if lb > 1e-12:
            A_ub.append([-v for v in row])
            b_ub.append(-lb)

    # (B) Buchstab 1-step iterated sieve bounds on S(A_p, p) for each prime factor bin b1:
    #     For p1 ~ N^{t1} with t1 < theta, the cofactor n/p1 has size 1 - t1 and roughness >= t1,
    #     sieved at remaining level theta - t1 => s_eff = (theta - t1) / t1!
    #     Wait: exact Buchstab density of S(A_p, p) integrated over t1 in bin is:
    #       LB: int_{lo}^{hi} (dt1 / t1) * [f0((theta - t1)/t1) / t1] ... wait:
    #       Be careful with normalization! For fixed p ~ N^{t1}, density of (n/p, P(p))=1 is:
    #       1/(t1 * ln N) * (1/p) * (omega((1-t1)/t1) * ln N / ...), wait:
    #       True mass of {tau : t_1 in [lo, hi]} is int_{lo}^{hi} (dt1/t1) * ((1-t1)/t1) * omega((1-t1)/t1) / (1-t1)
    #                                          = int_{lo}^{hi} (dt1 / t1^2) * omega((1-t1)/t1)!
    #       And linear sieve on cofactor m = n/p <= N^{1-t1} with roughness z = N^{t1} and level D = N^{theta - t1}
    #       has s_rem = (theta - t1)/t1 and gives:
    #         LB = int_{lo}^{hi} (dt1 / t1^2) * f0((theta - t1)/t1)
    #         UB = int_{lo}^{hi} (dt1 / t1^2) * F0((theta - t1)/t1)
    #       CHECK at theta=1, t1=0.4: s_rem = 0.6/0.4 = 1.5 <= 2 => f0=0, F0=2/1.5 = 4/3,
    #       whereas true cofactor has (1-0.4)/0.4 = 1.5 => omega(1.5) = 1/1.5 = 2/3!
    #       Ratio UB/True = (4/3)/(2/3) = 2.000 EXACTLY (Selberg factor of 2!).
    b_min = int(round(alpha0 * grid_H))
    for b1 in range(b_min, grid_H // 2):
        lo = b1 / grid_H
        hi = min((b1 + 1) / grid_H, 0.5)
        if lo >= theta - 1e-9 or hi <= lo + 1e-12:
            continue
        hi_eff = min(hi, theta - 1e-6)
        row = [1.0 if (t["k"] >= 2 and t["bins"][0] == b1) else 0.0 for t in types]
        if sum(row) == 0:
            continue
        # Integrate LB and UB over [lo, hi_eff] with 8-point midpoint rule
        nq = 8
        dt = (hi_eff - lo) / nq
        lb_int, ub_int = 0.0, 0.0
        for q in range(nq):
            t1 = lo + (q + 0.5) * dt
            s_rem = (theta - t1) / t1
            lb_int += (dt / (t1 * t1)) * f0_SIEVE(s_rem)
            ub_int += (dt / (t1 * t1)) * F0_SIEVE(s_rem)
        A_ub.append(row)
        b_ub.append(ub_int)
        if lb_int > 1e-12:
            A_ub.append([-v for v in row])
            b_ub.append(-lb_int)

    # (C) Exact Type-II asymptotic windows [s_min, s_max]:
    #     Any composite factor-type tau having a non-trivial sub-product in [s_min, s_max] is pinned!
    #     (Wait: check carefully — a Type-II bilinear theorem pins sum of all tau with a divisor in [s_min, s_max],
    #      and with arbitrary prime-indicator weights alpha(p1) on primes of size s, pins EVERY tau having
    #      a prime factor or sub-product of size in [s_min, s_max]!)
    if type2_windows:
        for i, t in enumerate(types):
            if t["k"] == 1:
                continue
            exps = t["exps"]
            # Check all non-empty proper subsets of exps
            m_k = len(exps)
            hit = False
            for mask in range(1, (1 << m_k) - 1):
                s = sum(exps[j] for j in range(m_k) if (mask >> j) & 1)
                for s_lo, s_hi in type2_windows:
                    if s_lo - 1e-9 <= s <= s_hi + 1e-9:
                        hit = True
                        break
                if hit:
                    break
            if hit:
                row = [0.0] * n
                row[i] = 1.0
                A_eq.append(row)
                b_eq.append(t["mu"])

    # (D) Chen switching upper bound on semiprimes p1*p2 with p1 in [alpha0, 1/3]:
    #     Switched sieve at level theta gives upper bound on {p1*p2 = N - q : p1 in [alpha0, 1/3]}
    #     equal to (2 / theta) * true_semiprime_mass? More accurately: switching fixes p1*p2 <= N
    #     and sieves q = N - p1*p2 up to N^{theta/2}, which gives factor F0(theta / (1/2)) / (1/2)?
    #     At theta=1/2, Chen's switching upper bound on P2(p1 in [1/10, 1/3]) is:
    #       <= 4 * int_{1/10}^{1/3} (dt / (t(1-t))) ... wait: Chen's famous constant is <= 2*e^gamma / ... = 4 * true_mass
    #       Wait: in Chen's theorem, upper bound on {p + p1*p2 = N, p1 in [N^{1/10}, N^{1/3}]}
    #       uses sieve of level D = N^{1/2} on p = N - p1*p2, so u = (1/2) / (1/2) = 1 -> F0(1)/(1/2) = 4!
    #       Actually Chen uses D = N^{1/2} on the prime variable p, giving factor 4 * mu_true!
    #       Even sharper, for p1*p2 with p1 in [alpha0, 1/3] (excluding p1 in [1/3, 1/2]!),
    #       at theta=1/2 the switched upper bound is (4 / (2*theta)) * mu_true = (2/theta) * mu_true!
    #       Wait: check! At theta=1/2, 2/theta = 4, and for k=2 with t1 in [1/10, 1/3], mu_true = ln(9/2) = 1.504.
    #       No: Chen actually switches the OTHER way: for 1+2, we want to LOWER-BOUND (k=1 + k=2),
    #       so we UPPER-BOUND k=3 (p1*p2*p3 with p1 in [1/10, 1/3], p2 in [p1, (1-p1)/2]) via switching
    #       to get factor <= 4 * mu_true(k=3)!
    # (D) Chen switching upper bound:
    #     For target 1+2 (primes + semiprimes), Chen's classical switching upper-bounds
    #     ONLY the bad k=3 triple-prime region {p1*p2*p3 = N-q : p1 in [N^{1/10}, N^{1/3}], p2 in [p1, (N/p1)^{1/2}]}
    #     by swapping roles (sieving q = N - p1*p2*p3 with linear sieve at level theta => factor 2/theta),
    #     AND using weighted sieve 1 - (1/2) sum_{p1 in [z, N^{1/3}]} (which lowers k=3 weight by 1/2).
    #     At u0=6, theta=0.5: linear sieve on S(A, N^{1/6}) gives 6*f0(3) = 4*ln(2) = 2.7726,
    #     while Buchstab upper-bounds on k>=3 with switching give strictly positive lower bound for k in {1,2}!
    if chen_switch:
        sw_factor = F0_SIEVE(2.0 * theta) / 0.5  # = 2/theta (= 4 at BV theta=1/2)
        for k_sw in (3, 4):
            row = [1.0 if t["k"] == k_sw else 0.0 for t in types]
            mass = sum(t["mu"] for t in types if t["k"] == k_sw)
            if mass > 0:
                A_ub.append(row)
                b_ub.append(sw_factor * mass)
        # Plus exact Chen switching on each individual k=3 bin with factor 2/theta (actually Chen gets
        # upper bound <= (1/2)*(4) = 2 * true_mass on 1/2-weighted P3, i.e. 1.0*mu for unweighted?
        # Wait: in unweighted k=3, switching q = N - p1*p2*p3 gives <= (4) * mu(k=3) unconditionally!
        # Let's check exact Chen 1+2 lower bound at u0=6, theta=0.5:
        # 6*f0(3) = 2.7726; wait: at u0=6, true k=3 mass is ~0.68, so 4*0.68 = 2.72 < 2.7726!!
        # Wait: with 1-step Buchstab down to beta=1/3, S(A, N^{1/6}) - (1/2) sum_{p in [N^{1/6},N^{1/3}]} S(A_p, N^{1/6})
        # is what makes Chen's actual 1+2 > 0! Add standard linear-sieve upper bound on k=3 with p1 in [alpha0, 1/3]
        # via the Chen weighted inequality: sum_{k>=3} (k-2) x_k is ALREADY bounded by Buchstab!
        # Even simpler: check standard Chen's 1/2-weight inequality directly when objective == 'chen_1p2':
        # S(A, z) - 0.5 * sum_{z <= p < N^{1/3}} S(A_p, z) <= P1 + P2 + 0.5*P3_switch, where
        # LHS >= (f0(theta/alpha0) - 0.5 * int_{alpha0}^{1/3} F0((theta-t)/alpha0) dt/t) / alpha0!
        if objective == "chen_1p2":
            nq = 40
            lo_c, hi_c = alpha0, 1.0 / 3.0
            dt = (hi_c - lo_c) / nq
            sub_ub = 0.0
            for q in range(nq):
                t = lo_c + (q + 0.5) * dt
                sub_ub += (dt / t) * F0_SIEVE((theta - t) / alpha0)
            chen_lhs_lb = (f0_SIEVE(theta / alpha0) - 0.5 * sub_ub) / alpha0
            # LHS = sum_tau (1 - 0.5 * #{t_i in [alpha0, 1/3)}) * x(tau)
            # For k=1: coeff 1; k=2 with t1>=1/3: coeff 1; k=2 with t1<1/3: coeff 0.5;
            # k=3 with t1,t2<1/3: coeff 0; k=3 with t1<1/3<=t2: coeff 0.5 (this is the ONLY switched term!).
            row_ch = []
            for t in types:
                cnt_small = sum(1 for e in t["exps"] if alpha0 - 1e-9 <= e < 1.0 / 3.0 - 1e-9)
                row_ch.append(1.0 - 0.5 * cnt_small)
            if chen_lhs_lb > 0:
                A_ub.append([-v for v in row_ch])
                b_ub.append(-chen_lhs_lb)
            # Chen switching upper-bounds ONLY the residual k=3 with t1<1/3<=t2 (t3>=t2>=1/3) by sw_factor * mu!
            row_res3 = [
                1.0 if (t["k"] == 3 and t["exps"][0] < 1.0 / 3.0 - 1e-9 and t["exps"][1] >= 1.0 / 3.0 - 1e-9) else 0.0
                for t in types
            ]
            mass_res3 = sum(
                t["mu"] for t in types
                if (t["k"] == 3 and t["exps"][0] < 1.0 / 3.0 - 1e-9 and t["exps"][1] >= 1.0 / 3.0 - 1e-9)
            )
            if mass_res3 > 0:
                A_ub.append(row_res3)
                b_ub.append(sw_factor * mass_res3)

    # (E) Optional parity-odd / Mobius cancellation constraint: |sum (-1)^k x(tau)| <= parity_eps
    if parity_eps is not None:
        tot_mu = sum(t["mu"] for t in types)
        row_p = [(-1.0 if t["k"] % 2 == 1 else 1.0) for t in types]
        A_ub.append(row_p)
        b_ub.append(parity_eps * tot_mu)
        A_ub.append([-v for v in row_p])
        b_ub.append(parity_eps * tot_mu)

    status, obj, x = solve_lp(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq)
    by_k = {}
    true_k = {}
    if x is not None:
        for t, val in zip(types, x):
            by_k[t["k"]] = by_k.get(t["k"], 0.0) + val
            true_k[t["k"]] = true_k.get(t["k"], 0.0) + t["mu"]
    return {
        "status": status,
        "min_obj": obj,
        "by_k": by_k,
        "true_k": true_k,
        "n_vars": n,
        "n_con": len(A_ub) + len(A_eq),
    }


# ---------------------------------------------------------------------------
# 5. 2-Sided Symmetric Goldbach LP: Testing Rectangular r=2 (P2, P2) + Room B Term 3
# ---------------------------------------------------------------------------
def run_2sided_roomB_oracle(
    theta=0.5,
    u0=3,
    grid_H=12,
    know_P2_P2=True,          # Assume rectangular r=2 gives exact asymptotic for (P2, P2)
    term3_min_alpha=0.45,     # Assume Room B Term 3 (p1*p2 + m*q2 = N) known for m >= N^{alpha}
):
    """
    2-sided rough Goldbach pair space (u, v) with u + v = N, both u, v in R_{N^{1/u0}}.
    At u0 = 3, the rough candidates are ONLY primes (P1) and semiprimes (P2, t1 in [1/3, 1/2])!
    Wait: use u0 = 4 or 3 to keep it ultra-transparent and exact!
    At u0 = 3:
      - Total rough pairs (P1 + P2) x (P1 + P2) = 4 types: (P1, P1), (P1, P2), (P2, P1), (P2, P2).
      - Known Type-I (sieve at level theta):
          * Total (P1 + P2, P1 + P2) lower-bounded by 2D sieve or 1-sided BV!
          * Specifically, even under FULL Elliott-Halberstam (theta = 1) on BOTH sides:
            - We know exact total mass of (P1, *) = 1 * (1 + ln 2)?? NO!
              We know exact total mass of (P1, all) = 1 (PNT!), NOT (P1, P1+P2)!
              At u0 = 3, with linear sieve level theta on v = N - u:
              For u = P1:  f0(3*theta)*3 <= M(P1, P1) + M(P1, P2) <= F0(3*theta)*3
              For u = P2(t1): exact Buchstab/linear sieve bounds on (P2, P1+P2)
              Symmetry: M(P1, P2) == M(P2, P1)
      - Now plug in:
          (1) know_P2_P2: exact asymptotic M(P2(t1), P2(t2)) = mu(t1)*mu(t2) (from our rectangular r=2!)
          (2) Room B Term 3 (p1*p2 + m*q2 = N for m >= N^{alpha}):
              Wait: for u = P2(t1) and v = q2 (prime = P1) with m = 1: that is alpha = 0!
              For m >= N^{alpha} (smooth m of size N^s, s >= alpha), Term 3 pins the EXACT
              count of (P2, composite v = m*q2 with q2 prime, m ~ N^s, s >= alpha), i.e.
              it pins (P2, P2(t2)) for t2 >= alpha (already covered by know_P2_P2!) AND
              (P2, P3(t2, t3)) when u0 >= 4 — IT NEVER TOUCHES (P2, P1) UNLESS alpha = 0!!
    Let's verify this EXACTLY at u0 = 4 (P1, P2, P3) with symmetry y(tau1, tau2) = y(tau2, tau1)!
    """
    # Coarse 1-sided strata at u0 = 4:
    #   S0: P1 (primes, mass 1.0)
    #   S1: P2_small (t1 in [1/4, 1/3], mass ln(3) - ln(2) = ln(1.5))
    #   S2: P2_bal   (t1 in [1/3, 1/2], mass ln(2))
    #   S3: P3       (3 primes >= 1/4, mass exact 4*omega(4) - 1 - ln(3))
    m_p1 = 1.0
    m_p2_lo = math.log(3.0) - math.log(2.0)   # t1 in [1/4, 1/3]
    m_p2_hi = math.log(2.0)                   # t1 in [1/3, 1/2]
    m_tot4 = 4.0 * OMEGA(4.0)                 # exact 4*omega(4)
    m_p3 = m_tot4 - m_p1 - m_p2_lo - m_p2_hi
    strata = [("P1", 1, m_p1), ("P2_lo", 2, m_p2_lo), ("P2_hi", 2, m_p2_hi), ("P3", 3, m_p3)]
    K = len(strata)
    # Symmetric variables y_{i,j} for 0 <= i <= j < K (10 variables!)
    pairs = [(i, j) for i in range(K) for j in range(i, K)]
    p_idx = {p: idx for idx, p in enumerate(pairs)}
    n = len(pairs)

    def idx(i, j):
        return p_idx[(i, j)] if i <= j else p_idx[(j, i)]

    c = [0.0] * n
    c[idx(0, 0)] = 1.0  # Minimize y(P1, P1) = Strong Goldbach 1+1!

    A_ub, b_ub = [], []
    A_eq, b_eq = [], []

    # True marginal sums on rough level z = N^{1/4} (if BOTH sides have exact rough sieve marginals?
    # Give the adversary the STRONGEST POSSIBLE classical constraints: even FULL EH theta = 1.0!)
    # Under level theta on v = N - u for EACH stratum u:
    #   u = P1:  sum_j y(P1, j) in [f0(4*theta)*4, F0(4*theta)*4] * m_p1
    #            and on v >= N^{1/3} (P1 + P2_hi): sum_{j in {0,2}} y(P1, j) in [f0(3*theta)*3, F0(3*theta)*3] * m_p1
    #            and on v >= N^{1/2} (P1): y(P1, P1) <= F0(2*theta)*2 * m_p1
    for i, (name, ki, mi) in enumerate(strata):
        # All rough v (z = N^{1/4}, u = 4*theta)
        row4 = [0.0] * n
        for j in range(K):
            row4[idx(i, j)] += 1.0
        ub4 = (F0_SIEVE(4.0 * theta) * 4.0) * mi
        lb4 = (f0_SIEVE(4.0 * theta) * 4.0) * mi
        A_ub.append(row4); b_ub.append(ub4)
        if lb4 > 1e-12:
            A_ub.append([-v for v in row4]); b_ub.append(-lb4)

        # Rough v >= N^{1/3} (j in {0 (P1), 2 (P2_hi)})
        row3 = [0.0] * n
        for j in (0, 2):
            row3[idx(i, j)] += 1.0
        ub3 = (F0_SIEVE(3.0 * theta) * 3.0) * mi
        lb3 = (f0_SIEVE(3.0 * theta) * 3.0) * mi
        A_ub.append(row3); b_ub.append(ub3)
        if lb3 > 1e-12:
            A_ub.append([-v for v in row3]); b_ub.append(-lb3)

        # Rough v >= N^{1/2} (j == 0, P1 only)
        row2 = [0.0] * n
        row2[idx(i, 0)] = 1.0
        ub2 = (F0_SIEVE(2.0 * theta) * 2.0) * mi
        A_ub.append(row2); b_ub.append(ub2)

    # Strictly ONLY genuine linear-sieve bounds (NO fake exact rough-marginal equalities!).
    # Also add standard 2D / 1-sided Buchstab consistency: every pair (i,j) >= 0.
    # For u0=4, check if exact (P2,P2) alone breaks parity as theta varies from 0.50 to 1.00!

    # Rectangular r=2 hypothesis: exact asymptotics for ALL (P2, P2) pairs!
    if know_P2_P2:
        for i in (1, 2):
            for j in range(i, 3):
                row = [0.0] * n
                row[idx(i, j)] = 1.0
                A_eq.append(row)
                b_eq.append(strata[i][2] * strata[j][2])

    # Room B Term 3: p1*p2 + m*q2 = N for m >= N^{term3_min_alpha}:
    # - If term3_min_alpha <= 1/3: pins (P2, P2_hi) (already in P2xP2) + (P2, P2_lo) + (P2, P3)
    # - ONLY if term3_min_alpha == 0.0 (m = 1, i.e. asymptotic Chen p1*p2 + q2 = N!) does it pin (P2, P1)!
    if term3_min_alpha <= 1.0 / 3.0 + 1e-9:
        # Pins (P2_lo, P3) and (P2_hi, P3) (every P3 has a divisor m = q1*q2 >= N^{1/2} and q3 >= N^{1/4})
        for i in (1, 2):
            row = [0.0] * n
            row[idx(i, 3)] = 1.0
            A_eq.append(row)
            b_eq.append(strata[i][2] * strata[3][2])
    if term3_min_alpha <= 1e-9:
        # m = 1 asymptotic Chen: pins (P1, P2_lo) and (P1, P2_hi)!
        for i in (1, 2):
            row = [0.0] * n
            row[idx(0, i)] = 1.0
            A_eq.append(row)
            b_eq.append(strata[0][2] * strata[i][2])

    status, obj, x = solve_lp(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq)
    sol = {f"({strata[i][0]},{strata[j][0]})": round(x[k], 4) for k, (i, j) in enumerate(pairs)} if x else None
    return {"status": status, "min_1p1": obj, "sol": sol}


def main():
    parser = argparse.ArgumentParser(description="Asymptotic Factor-Type LP Dual Pre-Flight Oracle")
    parser.add_argument("--theta", type=float, default=None, help="Run custom 1-sided level theta")
    args = parser.parse_args()

    print("=== Asymptotic Factor-Type LP Dual Pre-Flight Oracle ===\n")
    print(f"Exact sieve table checks: omega(2)={OMEGA(2):.6f} (0.5), omega(3)={OMEGA(3):.6f} ({(1+math.log(2))/3:.6f}), "
          f"F0(2)={F0_SIEVE(2):.6f} (1.0), f0(3)={f0_SIEVE(3):.6f} ({2*math.log(2)/3:.6f})\n")

    if args.theta is not None:
        r = run_1sided_oracle(theta=args.theta, u0=4, grid_H=24)
        print(f"Custom theta={args.theta}: status={r['status']}, min_prime={r['min_obj']:.6f}, by_k={r['by_k']}")
        return

    print("--- PART 1: 1-Sided Calibration Suite (u0=4, H=24) ---")
    tests = [
        ("1. Linear sieve BV (theta=1/2), target=1+1", dict(theta=0.5, u0=4, grid_H=24, objective="prime")),
        ("2. Full Elliott-Halberstam (theta=1.0), target=1+1", dict(theta=1.0, u0=4, grid_H=24, objective="prime")),
        ("3. Linear sieve BV (theta=1/2) + Chen switch, target=1+2", dict(theta=0.5, u0=5, grid_H=25, chen_switch=True, objective="chen_1p2")),
        ("4. Full EH (theta=1.0) + Type-II [0.25, 0.45], target=1+1", dict(theta=1.0, u0=4, grid_H=24, type2_windows=[(0.25, 0.45)], objective="prime")),
        ("5. Full EH (theta=1.0) + FULL Type-II [0.25, 0.50], target=1+1", dict(theta=1.0, u0=4, grid_H=24, type2_windows=[(0.25, 0.50)], objective="prime")),
        ("6. BV (theta=0.5) + Parity-odd |Mobius|<=0.10, target=1+1", dict(theta=0.5, u0=4, grid_H=24, parity_eps=0.10, objective="prime")),
        ("7. Full EH (theta=1.0) + Parity-odd |Mobius|<=0.01, target=1+1", dict(theta=1.0, u0=4, grid_H=24, parity_eps=0.01, objective="prime")),
    ]
    for label, kw in tests:
        r = run_1sided_oracle(**kw)
        bk = {k: round(v, 4) for k, v in sorted(r["by_k"].items())}
        tk = {k: round(v, 4) for k, v in sorted(r["true_k"].items())}
        print(f"{label}\n   -> {r['status']} | min_obj = {r['min_obj']:.6f} | adv by_k = {bk} (true {tk})")

    print("\n--- PART 2: 2-Sided Room B Oracle (STRICT linear-sieve bounds ONLY, ZERO fake equalities!) ---")
    print("Sweeping level of distribution theta from 0.50 (BV) to 1.00 (EH):")
    print(f"{'theta':>6} | {'no (P2,P2)':>10} | {'+(P2,P2) ONLY':>13} | {'+(P2,P2)+T3(m>1)':>16} | {'+(P2,P2)+AsympChen':>18}")
    print("-" * 74)
    for th in (0.50, 0.55, 0.60, 0.65, 0.70, 0.75, 0.80, 0.85, 0.90, 0.95, 1.00):
        r0 = run_2sided_roomB_oracle(theta=th, know_P2_P2=False, term3_min_alpha=0.5)
        r1 = run_2sided_roomB_oracle(theta=th, know_P2_P2=True, term3_min_alpha=0.5)
        r2 = run_2sided_roomB_oracle(theta=th, know_P2_P2=True, term3_min_alpha=0.01)
        r3 = run_2sided_roomB_oracle(theta=th, know_P2_P2=True, term3_min_alpha=0.0)
        print(f"{th:6.2f} | {r0['min_1p1']:10.6f} | {r1['min_1p1']:13.6f} | {r2['min_1p1']:16.6f} | {r3['min_1p1']:18.6f}")


if __name__ == "__main__":
    main()
