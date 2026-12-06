#!/usr/bin/env python3
"""
Operation Z-ARITH-K — Verification Suite 2:
Finite-scale numerical audit of Theorems 1A, 1B, 2A, 2B, 2C across powers of two
(H = 2^12..2^18) and primorials (H = 2310, 30030, 510510), PLUS direct empirical
verification of the Ford multiplication-table multiplicity vs indicator distinction
and super-exponential Bonferroni moment explosion.
Zero external dependencies (pure stdlib Python).
"""

import math


def sieve_all(N: int):
    spf = list(range(N + 1))
    for i in range(2, int(N ** 0.5) + 1):
        if spf[i] == i:
            for j in range(i * i, N + 1, i):
                if spf[j] == j:
                    spf[j] = i
    mu = [0] * (N + 1)
    lam = [0] * (N + 1)
    tau2 = [0] * (N + 1)
    mu[1] = 1
    lam[1] = 1
    tau2[1] = 1
    for n in range(2, N + 1):
        p = spf[n]
        m = n // p
        lam[n] = -lam[m]
        if m % p == 0:
            mu[n] = 0
        else:
            mu[n] = -mu[m]
    # Compute tau2 and tau3 fast via sieve
    tau2 = [1] * (N + 1)
    tau2[0] = 0
    for d in range(2, N + 1):
        for m in range(d, N + 1, d):
            tau2[m] += 1
    tau3 = [0] * (N + 1)
    for d in range(1, N + 1):
        val = tau2[d]
        for m in range(d, N + 1, d):
            tau3[m] += val
    primes = [i for i in range(2, N + 1) if spf[i] == i]
    is_prime = bytearray(N + 1)
    for p in primes:
        is_prime[p] = 1
    return spf, mu, lam, tau2, tau3, primes, is_prime


def run_suite():
    targets = [
        ("2^12", 1 << 12),
        ("2^14", 1 << 14),
        ("2^16", 1 << 16),
        ("2^18", 1 << 18),
        ("P(11)=2310", 2310),
        ("P(13)=30030", 30030),
        ("P(17)=510510", 510510),
    ]
    max_H = max(h for _, h in targets)
    spf, mu, lam, tau2, tau3, primes, is_prime = sieve_all(max_H)

    print("=== Theorem 1A (Dyadic Prime-Band x z-Rough Reflected Goldbach-Chowla) ===")
    print(f"{'H':>14s} {'z':>5s} {'M2':>5s} {'triv':>8s} {'S_mu':>8s} {'S_lam':>8s} "
          f"{'H/L^2':>9s} {'H/L^2.25':>9s} {'|S_mu|/(H/L^2)':>14s}")
    for label, H in targets:
        L = math.log(H)
        z = int(math.exp(L ** 0.75))
        M2 = max(2, int((H ** 0.5) / 2))
        W2 = max(1, int(H ** 0.02))
        band_p = [p for p in primes if M2 < p <= 2 * M2]
        triv = 0
        s_mu = 0
        s_lam = 0
        for p in band_p:
            lim = (H - 1) // p
            for m in range(W2 + 1, lim + 1):
                if spf[m] > z:
                    triv += 1
                    mm = mu[m]
                    if mm:
                        r = H - m * p
                        s_mu += mm * mu[r]
                        s_lam += mm * lam[r]
        h_l2 = H / (L ** 2)
        h_l225 = H / (L ** 2.25)
        print(f"{label:>14s} {z:5d} {M2:5d} {triv:8d} {s_mu:8d} {s_lam:8d} "
              f"{h_l2:9.1f} {h_l225:9.1f} {abs(s_mu)/h_l2:14.4f}")

    print("\n=== Theorem 1B (Dyadic z-Rough x z-Rough Reflected Goldbach-Chowla) ===")
    print(f"{'H':>14s} {'z':>5s} {'M2':>5s} {'triv':>8s} {'S(mu,mu)':>9s} {'S(1,mu)':>9s} "
          f"{'H/L^1.5':>9s} {'H/L^2':>9s} {'|S(mu,mu)|/(H/L^2)':>18s}")
    for label, H in targets:
        L = math.log(H)
        z = int(math.exp(L ** 0.75))
        M2 = max(2, int((H ** 0.5) / 2))
        W2 = max(1, int(H ** 0.02))
        band_r = [r for r in range(M2 + 1, 2 * M2 + 1) if spf[r] > z]
        triv = 0
        s_mumu = 0
        s_1mu = 0
        for r in band_r:
            lim = (H - 1) // r
            mr = mu[r]
            for m in range(W2 + 1, lim + 1):
                if spf[m] > z:
                    triv += 1
                    mm = mu[m]
                    if mm:
                        val = mm * mu[H - m * r]
                        s_mumu += val * mr
                        s_1mu += val
        h_l15 = H / (L ** 1.5)
        h_l2 = H / (L ** 2)
        print(f"{label:>14s} {z:5d} {M2:5d} {triv:8d} {s_mumu:9d} {s_1mu:9d} "
              f"{h_l15:9.1f} {h_l2:9.1f} {abs(s_mumu)/h_l2:18.4f}")

    print("\n=== Theorem 2A (Signed k-Fold Goldbach-Titchmarsh, k=1,2,3) ===")
    print(f"{'H':>14s} {'k=1 S_mu':>9s} {'H/L^1.5':>9s} {'k=2 S_mu':>10s} {'triv2':>10s} "
          f"{'H/L':>9s} {'k=3 S_mu':>11s} {'triv3':>11s} {'H/L^0.5':>10s}")
    for label, H in targets:
        L = math.log(H)
        s1 = s2 = s3 = 0
        tr2 = tr3 = 0
        s2_lam = s3_lam = 0
        for p in primes:
            if p >= H:
                break
            r = H - p
            mr = mu[r]
            lr = lam[r]
            t2 = tau2[r]
            t3 = tau3[r]
            tr2 += t2
            tr3 += t3
            if mr:
                s1 += mr
                s2 += mr * t2
                s3 += mr * t3
            s2_lam += lr * t2
            s3_lam += lr * t3
        print(f"{label:>14s} {s1:9d} {H/(L**1.5):9.1f} {s2:10d} {tr2:10d} "
              f"{H/L:9.1f} {s3:11d} {tr3:11d} {H/(L**0.5):10.1f}")

    print("\n=== Theorem 2B Ford Audit: Multiplicity tau_I vs Indicator 1_{tau_I>=1} & Bonferroni Explosion ===")
    print(f"{'H':>14s} {'pi(H)':>7s} {'sum_tauI':>9s} {'sum_indI':>9s} {'E[tauI|>=1]':>11s} "
          f"{'S_mu*tauI':>10s} {'S_mu*indI':>10s} {'C(tau,2)':>10s} {'C(tau,3)':>11s} {'C(tau,4)':>12s}")
    for label, H in targets:
        lo = math.isqrt(H)
        if lo * lo < H:
            lo += 1
        hi = int(2 * (H ** 0.5))
        # Sieve tau_I(r) for 1 <= r < H directly in O(H log 2)
        tau_I = [0] * H
        for d in range(lo, min(hi, H - 1) + 1):
            for r in range(d, H, d):
                tau_I[r] += 1
        pi_H = 0
        sum_tau = 0
        sum_ind = 0
        s_mu_tau = 0
        s_mu_ind = 0
        c2 = c3 = c4 = 0
        for p in primes:
            if p >= H:
                break
            pi_H += 1
            t = tau_I[H - p]
            if t > 0:
                sum_tau += t
                sum_ind += 1
                mr = mu[H - p]
                if mr:
                    s_mu_tau += mr * t
                    s_mu_ind += mr
                if t >= 2:
                    c2 += t * (t - 1) // 2
                if t >= 3:
                    c3 += t * (t - 1) * (t - 2) // 6
                if t >= 4:
                    c4 += t * (t - 1) * (t - 2) * (t - 3) // 24
        cond_mean = sum_tau / sum_ind if sum_ind else 0.0
        print(f"{label:>14s} {pi_H:7d} {sum_tau:9d} {sum_ind:9d} {cond_mean:11.4f} "
              f"{s_mu_tau:10d} {s_mu_ind:10d} {c2:10d} {c3:11d} {c4:12d}")

    print("\n=== Theorem 2C ((k+1)-Fold Multiplicative Goldbach-Chowla, k=2 & k=3) ===")
    print(f"{'H':>14s} {'k=2 triv':>9s} {'k=2 S_mu':>9s} {'H/L^1.5':>9s} {'k=3 triv':>9s} {'k=3 S_mu':>9s} {'H/L^2':>9s}")
    for label, H in targets:
        L = math.log(H)
        # k = 2: M1 = M2 = floor(sqrt(H)/2)
        M = max(2, int((H ** 0.5) / 2))
        tr2 = s2 = 0
        for m1 in range(M + 1, 2 * M + 1):
            mu1 = mu[m1]
            lim = min(2 * M, (H - 1) // m1)
            for m2 in range(M + 1, lim + 1):
                tr2 += 1
                if mu1 and mu[m2]:
                    s2 += mu1 * mu[m2] * mu[H - m1 * m2]
        # k = 3: M1 = M2 = M3 = floor(H^(1/3)/2)
        M3 = max(2, int((H ** (1.0 / 3.0)) / 2))
        tr3 = s3 = 0
        for m1 in range(M3 + 1, 2 * M3 + 1):
            mu1 = mu[m1]
            for m2 in range(M3 + 1, 2 * M3 + 1):
                m12 = m1 * m2
                if m12 * (M3 + 1) >= H:
                    break
                mu12 = mu1 * mu[m2]
                lim3 = min(2 * M3, (H - 1) // m12)
                for m3 in range(M3 + 1, lim3 + 1):
                    tr3 += 1
                    if mu12 and mu[m3]:
                        s3 += mu12 * mu[m3] * mu[H - m12 * m3]
        print(f"{label:>14s} {tr2:9d} {s2:9d} {H/(L**1.5):9.1f} {tr3:9d} {s3:9d} {H/(L**2):9.1f}")


if __name__ == "__main__":
    run_suite()
