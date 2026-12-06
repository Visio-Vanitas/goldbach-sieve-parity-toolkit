#!/usr/bin/env python3
"""
Operation Z-ARITH-K — Verification Suite 1:
Exact algebraic identities (Theorems 2A/2B/2C) and Lean-ready Brun pure sieve
verification for Theorem 1A (including p | H and gcd(m, H) > 1 edge cases).
Zero external dependencies (pure stdlib Python).
"""

import math
from itertools import combinations


def sieve_arith(N: int):
    spf = list(range(N + 1))
    for i in range(2, int(N ** 0.5) + 1):
        if spf[i] == i:
            for j in range(i * i, N + 1, i):
                if spf[j] == j:
                    spf[j] = i
    mu = [0] * (N + 1)
    lam = [0] * (N + 1)
    omega = [0] * (N + 1)
    Omega = [0] * (N + 1)
    mu[1] = 1
    lam[1] = 1
    for n in range(2, N + 1):
        p = spf[n]
        m = n // p
        Omega[n] = Omega[m] + 1
        lam[n] = -lam[m]
        if m % p == 0:
            mu[n] = 0
            omega[n] = omega[m]
        else:
            mu[n] = -mu[m]
            omega[n] = omega[m] + 1
    primes = [i for i in range(2, N + 1) if spf[i] == i]
    return spf, mu, lam, omega, Omega, primes


def divisors(n: int):
    divs = []
    d = 1
    while d * d <= n:
        if n % d == 0:
            divs.append(d)
            if d * d != n:
                divs.append(n // d)
        d += 1
    return sorted(divs)


def tau_k_table(N: int, k: int):
    t = [1] * (N + 1)
    t[0] = 0
    for _ in range(k - 1):
        nt = [0] * (N + 1)
        for d in range(1, N + 1):
            val = t[d]
            if val:
                for m in range(d, N + 1, d):
                    nt[m] += val
        t = nt
    return t


def k_factorizations(n: int, k: int):
    if k == 1:
        yield (n,)
        return
    for d in divisors(n):
        for rest in k_factorizations(n // d, k - 1):
            yield (d,) + rest


def pairwise_coprime(tup) -> bool:
    for i in range(len(tup)):
        for j in range(i + 1, len(tup)):
            if math.gcd(tup[i], tup[j]) != 1:
                return False
    return True


def test_1_coprime_mu_tau_k(mu):
    print("=== Test 1: Exact Coprime Factorization of mu(r) * tau_k(r) ===")
    for k, N in [(2, 1500), (3, 600), (4, 250)]:
        tk = tau_k_table(N, k)
        mismatches = 0
        for r in range(1, N + 1):
            lhs = mu[r] * tk[r]
            rhs = 0
            for fac in k_factorizations(r, k):
                if pairwise_coprime(fac):
                    prod_mu = 1
                    for x in fac:
                        prod_mu *= mu[x]
                    rhs += prod_mu
            if lhs != rhs:
                mismatches += 1
        print(f"  k={k}, 1<=r<={N}: mismatches={mismatches}")
        assert mismatches == 0


def test_2_typeI_collapse_identity(mu, omega):
    print("=== Test 2: Exact Theorem 2A Type-I Collapse Identity ===")
    cases = [
        (2, (0,), (3,), 600),
        (2, (0, 1), (2, 5), 600),
        (3, (0,), (3,), 360),
        (3, (0, 1), (2, 3), 360),
        (3, (0, 1, 2), (2, 3, 5), 360),
        (4, (1, 3), (3, 5), 240),
    ]
    for k, U, e_vals, N in cases:
        tk = tau_k_table(N, k)
        E = 1
        for ev in e_vals:
            E *= ev
        mismatches = 0
        for v in range(1, N + 1):
            lhs = 0
            for fac in k_factorizations(v, k):
                if not pairwise_coprime(fac):
                    continue
                ok = True
                for idx, ev in zip(U, e_vals):
                    if fac[idx] % ev != 0:
                        ok = False
                        break
                if ok:
                    prod_mu = 1
                    for x in fac:
                        prod_mu *= mu[x]
                    lhs += prod_mu
            if v % E == 0:
                # k^{-omega(E)} * mu(v) * tau_k(v) is exact integer
                num = mu[v] * tk[v]
                den = k ** omega[E]
                assert num % den == 0
                rhs = num // den
            else:
                rhs = 0
            if lhs != rhs:
                mismatches += 1
        print(f"  k={k}, U={U}, e={e_vals}, E={E}, 1<=v<={N}: mismatches={mismatches}")
        assert mismatches == 0


def test_3_smooth_euler_inverse(mu, Omega, spf):
    print("=== Test 3: Exact Smooth Euler-Inverse Identity for f_k(v)*1_{(v,g)=1} ===")
    N = 2500
    def rad_divides(m0: int, g: int) -> bool:
        x = m0
        while x > 1:
            p = spf[x]
            if g % p != 0:
                return False
            while x % p == 0:
                x //= p
        return True

    for k in (1, 2, 3):
        tk = tau_k_table(N, k)
        for g in (6, 30, 42, 210):
            mismatches = 0
            for v in range(1, N + 1):
                lhs = (mu[v] * tk[v]) if math.gcd(v, g) == 1 else 0
                rhs = 0
                for m0 in divisors(v):
                    if rad_divides(m0, g):
                        v2 = v // m0
                        rhs += (k ** Omega[m0]) * mu[v2] * tk[v2]
                if lhs != rhs:
                    mismatches += 1
            print(f"  k={k}, g={g}, 1<=v<={N}: mismatches={mismatches}")
            assert mismatches == 0


def test_4_ramare_decoupling_2A(mu):
    print("=== Test 4: Exact Ramare Decoupling Identity for F_{U,J}(v) ===")
    # Toy ambient intervals P_0, P_1, P_2 (disjoint prime sets not dividing H)
    H = 2 ** 12
    P_sets = [{3, 5}, {7, 11}, {13, 17}]
    all_P = set().union(*P_sets)
    # Active subset J^+ = {0, 2}, passive constraint: hits P_1 (index 1)
    J_plus = [0, 2]
    A_J = [p0 * p2 for p0 in P_sets[0] for p2 in P_sets[2]]

    def omega_j(j: int, n: int) -> int:
        return sum(1 for p in P_sets[j] if n % p == 0)

    def phi_J_minus(n: int) -> int:
        return 1 if omega_j(1, n) >= 1 else 0

    def phi_J(n: int) -> int:
        return 1 if (omega_j(0, n) >= 1 and omega_j(1, n) >= 1 and omega_j(2, n) >= 1) else 0

    def T_other(n: int) -> int:
        return 1 if sum(1 for j in range(3) if omega_j(j, n) >= 1) >= 2 else 0

    k = 3
    N = 1000
    mismatches = 0
    checked = 0
    for v in range(1, N + 1):
        # Skip v divisible by p^2 for p in all_P (the negligible O(H exp(-L^alpha)) set)
        if any(v % (p * p) == 0 for p in all_P):
            continue
        checked += 1
        # LHS: F_{U,J}(v) with U = {0, 1}, i_0 = 0
        lhs = 0.0
        for m1, m2, m3 in k_factorizations(v, k):
            if pairwise_coprime((m1, m2, m3)) and phi_J(m1) and T_other(m2):
                lhs += mu[m1] * mu[m2] * mu[m3]

        # RHS: (-1)^|J^+| * sum_{a in A_J, a | v} G_{U,J}(v / a)
        rhs = 0.0
        for a in A_J:
            if v % a != 0:
                continue
            q = v // a
            g_q = 0.0
            for m1p, m2p, m3p in k_factorizations(q, k):
                if pairwise_coprime((m1p, m2p, m3p)) and phi_J_minus(m1p) and T_other(m2p):
                    denom = (1 + omega_j(0, m1p)) * (1 + omega_j(2, m1p))
                    g_q += (mu[m1p] * mu[m2p] * mu[m3p]) / denom
            rhs += ((-1) ** len(J_plus)) * g_q

        if abs(lhs - rhs) > 1e-12:
            mismatches += 1
    print(f"  H={H}, k={k}, checked={checked} squarefree-at-P_0 integers in [1,{N}]: mismatches={mismatches}")
    assert mismatches == 0


def test_5_theorem1A_brun_sieve_blueprint(primes):
    print("=== Test 5: Theorem 1A Lean-Ready Brun Pure Sieve Blueprint Checks ===")
    # (5a) Bonferroni even upper bound: 1_{t=0} <= sum_{j=0}^{2r} (-1)^j C(t, j)
    for r in range(0, 8):
        for t in range(0, 35):
            lhs = 1 if t == 0 else 0
            rhs = sum(((-1) ** j) * math.comb(t, j) for j in range(min(2 * r, t) + 1))
            assert lhs <= rhs
    print("  (5a) Bonferroni even upper bound verified for r=0..7, t=0..34: PASS")

    # (5b) Exact CRT residue count and edge cases (including p | H and gcd(m, H) > 1!)
    # Take H = 2*3*5*7*11*13 = 30030 (primorial!), test BOTH p = 13 (p | H!) and p = 29 (p nmid H)
    # Wait: in Thm 1A, p > z >= max(A_S), so choose z = 11, A_S = {q <= 11 : q nmid H} or use H = 2*3*5*19 = 570
    # with z = 11, A_S = {7, 11} (none divide H=570), and test p = 19 (p | H!) and p = 23 (p nmid H).
    H = 2 * 3 * 5 * 19  # 570
    P_le_z = [2, 3, 5, 7, 11]
    A_S = {7, 11}  # q nmid H, q <= z < p
    for p in [19, 23]:  # p = 19 divides H! p = 23 does not!
        X_p = (H - 1) // p
        # Test exact CRT count for EVERY subset D of P_le_z
        max_err_ratio = 0.0
        for j in range(len(P_le_z) + 1):
            for D in combinations(P_le_z, j):
                d = 1
                nu_D = 1
                for q in D:
                    d *= q
                    nu_D *= (2 if q in A_S else 1)
                cnt = 0
                for m in range(1, X_p + 1):
                    ok = True
                    for q in D:
                        bad = (m % q == 0) or ((q in A_S) and ((H - m * p) % q == 0))
                        if not bad:
                            ok = False
                            break
                    if ok:
                        cnt += 1
                err = abs(cnt - X_p * nu_D / d)
                assert err <= nu_D + 1e-12, f"CRT bound failed for p={p}, D={D}: err={err}, nu_D={nu_D}"
                max_err_ratio = max(max_err_ratio, err / nu_D)
        # Check Brun pure sieve upper bound at r = 1, 2
        actual = sum(
            1 for m in range(1, X_p + 1)
            if all(m % q != 0 for q in P_le_z) and all((H - m * p) % q != 0 for q in A_S)
        )
        for r in (1, 2):
            brun_main = 0.0
            brun_rem = 0.0
            for j in range(min(2 * r, len(P_le_z)) + 1):
                for D in combinations(P_le_z, j):
                    d = 1
                    nu_D = 1
                    for q in D:
                        d *= q
                        nu_D *= (2 if q in A_S else 1)
                    brun_main += ((-1) ** j) * X_p * nu_D / d
                    brun_rem += nu_D
            assert actual <= brun_main + brun_rem + 1e-12
        print(f"  (5b) H={H}, p={p} ({'p|H' if H % p == 0 else 'p nmid H'}), X_p={X_p}: "
              f"all 32 subsets D pass |cnt - X_p*nu(D)/d| <= nu(D) (max err/nu={max_err_ratio:.3f}), actual={actual}")

    # (5c) Asymptotic Brun remainder vs X_p = H^{1/50} across huge log scales L = log H
    print("  (5c) Asymptotic Brun remainder log((3z)^(6*Lambda+2)) vs log(X_p) >= L/50:")
    for log10_H in [100, 1000, 10000, 100000, 1000000]:
        L = log10_H * math.log(10.0)
        Lambda_ub = 2.0 * math.log(L) + 10.0
        two_r = 2 * math.ceil(3.0 * Lambda_ub)
        log_rem = two_r * (math.log(3.0) + L ** 0.75)
        log_Xp = L / 50.0
        ratio = log_rem / log_Xp
        print(f"    H=10^{log10_H:<7d} (L={L:10.1f}): 2r={two_r:3d}, log(Rem)={log_rem:10.1f}, "
              f"log(X_p)={log_Xp:10.1f}, log(Rem)/log(X_p)={ratio:.5f}")


def main():
    spf, mu, lam, omega, Omega, primes = sieve_arith(5000)
    test_1_coprime_mu_tau_k(mu)
    test_2_typeI_collapse_identity(mu, omega)
    test_3_smooth_euler_inverse(mu, Omega, spf)
    test_4_ramare_decoupling_2A(mu)
    test_5_theorem1A_brun_sieve_blueprint(primes)
    print("\nALL SUITE 1 TESTS PASSED (0 ERRORS).")


if __name__ == "__main__":
    main()
