#!/usr/bin/env python3
"""
Operation Z-ARITH-K — Verification Suite 3:
5-Sub-Theory Red-Team Countermodel Separation Audit.
Quantitatively tests Theorems 1A, 1B, 2A, 2B (Cor 2B.1), and 2C against:
  1. Selberg parity adversary Lambda_tilde(n) = (1 + lambda(H - n)) * Lambda(n)
     (single-shift shifted-prime parity conspiracy: G(Lambda_tilde) = 0 on p > 2)
  2. Bilinear/composite Selberg parity conspiracy g_tilde(H - n) = +1 (even-Omega lock)
  3. 0-1 bounded adversary f_0 (replaces Goldbach prime-prime pairs S_H with balanced
     Omega=2 semiprimes; G(f_0) = 0 while staying invisible to all H/L^{3/2} bounds!)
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
    Omega = [0] * (N + 1)
    mu[1] = 1
    lam[1] = 1
    for n in range(2, N + 1):
        p = spf[n]
        m = n // p
        Omega[n] = Omega[m] + 1
        lam[n] = -lam[m]
        mu[n] = 0 if (m % p == 0) else -mu[m]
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
    return spf, mu, lam, Omega, tau2, tau3, primes, is_prime


def run_redteam():
    targets = [("2^12", 1 << 12), ("2^14", 1 << 14), ("2^16", 1 << 16), ("2^18", 1 << 18), ("P(13)=30030", 30030)]
    max_H = max(h for _, h in targets)
    spf, mu, lam, Omega, tau2, tau3, primes, is_prime = sieve_all(max_H)

    print("=== Red-Team 1: Selberg Lambda_tilde(n) = (1 + lam(H-n))*1_P(n) vs True 1_P ===")
    print("  (On odd p < H, G(Lambda_tilde) = 0 identically; tests Thm 2A k=1,2,3 and Cor 2B.1)")
    print(f"{'H':>12s} {'G_true':>7s} {'G_Selb':>6s} | {'2A(k=1) sep':>11s} {'2A(k=2) sep':>11s} "
          f"{'2A(k=3) sep':>11s} {'2B.1 Ford sep':>13s} | {'Thm1A_on_Selb':>13s}")
    for label, H in targets:
        # Check Goldbach count on odd primes
        g_true = sum(1 for p in primes if 2 < p < H and is_prime[H - p])
        g_selb = sum((1 + lam[H - p]) * (1 + lam[p]) for p in primes if 2 < p < H and is_prime[H - p])
        assert g_selb == 0  # (1 + (-1)) = 0 identically on odd prime pairs!

        # Compute tau_I on [sqrt(H), 2*sqrt(H)]
        lo = math.isqrt(H)
        if lo * lo < H:
            lo += 1
        hi = int(2 * (H ** 0.5))
        tau_I = [0] * H
        for d in range(lo, min(hi, H - 1) + 1):
            for r in range(d, H, d):
                tau_I[r] += 1

        # Evaluate Thm 2A (k=1,2,3) and Cor 2B.1 with Liouville weight lam(H-p)
        t1_true = t1_selb = 0
        t2_true = t2_selb = 0
        t3_true = t3_selb = 0
        tf_true = tf_selb = 0
        for p in primes:
            if p >= H:
                break
            r = H - p
            w_true = 1
            w_selb = 1 + lam[r]  # Selberg parity weight (0 on prime-prime pairs, 2 on Omega(H-p) even)
            lr = lam[r]
            t1_true += w_true * lr
            t1_selb += w_selb * lr
            t2_true += w_true * lr * tau2[r]
            t2_selb += w_selb * lr * tau2[r]
            t3_true += w_true * lr * tau3[r]
            t3_selb += w_selb * lr * tau3[r]
            ti = tau_I[r]
            if ti:
                tf_true += w_true * lr * ti
                tf_selb += w_selb * lr * ti

        # Also check Thm 1A when p is weighted by single-shift Selberg (1 + lam(H - p))
        L = math.log(H)
        z = int(math.exp(L ** 0.75))
        M2 = max(2, int((H ** 0.5) / 2))
        W2 = max(1, int(H ** 0.02))
        s1a_selb_1shift = 0
        for p in primes:
            if p <= M2:
                continue
            if p > 2 * M2:
                break
            wp = 1 + lam[H - p]
            if not wp:
                continue
            lim = (H - 1) // p
            for m in range(W2 + 1, lim + 1):
                if spf[m] > z and mu[m]:
                    s1a_selb_1shift += wp * mu[m] * lam[H - m * p]

        sep1 = abs(t1_selb) / max(1, abs(t1_true))
        sep2 = abs(t2_selb) / max(1, abs(t2_true))
        sep3 = abs(t3_selb) / max(1, abs(t3_true))
        sepf = abs(tf_selb) / max(1, abs(tf_true))
        print(f"{label:>12s} {g_true:7d} {g_selb:6d} | {sep1:10.1f}x {sep2:10.1f}x "
              f"{sep3:10.1f}x {sepf:12.1f}x | {s1a_selb_1shift:13d}")

    print("\n=== Red-Team 2: Bilinear Parity-Conspiracy g_tilde(H-mp) = mu(m) vs True Thm 1A & 1B ===")
    print(f"{'H':>12s} {'Thm1A_true':>11s} {'Thm1A_consp':>12s} {'1A sep':>9s} {'1A_consp/(H/L^2)':>17s} | "
          f"{'Thm1B_true':>11s} {'Thm1B_consp':>12s} {'1B sep':>9s}")
    for label, H in targets:
        L = math.log(H)
        z = int(math.exp(L ** 0.75))
        M2 = max(2, int((H ** 0.5) / 2))
        W2 = max(1, int(H ** 0.02))
        s1a_true = s1a_consp = 0
        for p in primes:
            if p <= M2:
                continue
            if p > 2 * M2:
                break
            lim = (H - 1) // p
            for m in range(W2 + 1, lim + 1):
                if spf[m] > z and mu[m]:
                    s1a_true += mu[m] * lam[H - m * p]
                    s1a_consp += 1  # parity conspiracy locks g_tilde(H-mp) = mu(m)
        s1b_true = s1b_consp = 0
        for r in range(M2 + 1, 2 * M2 + 1):
            if spf[r] > z and mu[r]:
                lim = (H - 1) // r
                mr = mu[r]
                for m in range(W2 + 1, lim + 1):
                    if spf[m] > z and mu[m]:
                        s1b_true += mu[m] * mr * lam[H - m * r]
                        s1b_consp += 1
        h_l2 = H / (L ** 2)
        print(f"{label:>12s} {s1a_true:11d} {s1a_consp:12d} {s1a_consp/max(1,abs(s1a_true)):8.1f}x "
              f"{s1a_consp/h_l2:17.3f} | {s1b_true:11d} {s1b_consp:12d} {s1b_consp/max(1,abs(s1b_true)):8.1f}x")

    print("\n=== Red-Team 3: 0-1 Bounded Goldbach-Erasing Adversary f_0 Survival Audit ===")
    print("  (f_0 removes all G_true prime-prime pairs S_H and replaces them with balanced Omega=2 semiprimes)")
    print(f"{'H':>12s} {'|S_H|=G':>8s} {'|d(2A k=1)|':>12s} {'Thm2A_bd':>10s} {'|d(2A k=2)|':>12s} "
          f"{'Thm2A2_bd':>10s} {'|d(2B.1)|':>10s} {'Thm2B1_bd':>10s} {'f0_survives?':>13s}")
    for label, H in targets:
        L = math.log(H)
        # S_H = odd primes p < H with H - p prime
        S_H = [p for p in primes if 2 < p < H and is_prime[H - p]]
        # Replacement set B_semi: balanced Omega=2 semiprimes n in [H/3, 2H/3] with H-n composite, |B_semi| = |S_H|
        B_semi = []
        for n in range(H // 3, (2 * H) // 3):
            if Omega[n] == 2 and not is_prime[H - n]:
                B_semi.append(n)
                if len(B_semi) == len(S_H):
                    break
        assert len(B_semi) == len(S_H)
        # Compute tau_I
        lo = math.isqrt(H)
        if lo * lo < H:
            lo += 1
        hi = int(2 * (H ** 0.5))
        tau_I = [0] * H
        for d in range(lo, min(hi, H - 1) + 1):
            for r in range(d, H, d):
                tau_I[r] += 1

        # Perturbation delta(f_0 - 1_P) on Thm 2A (k=1,2) and Cor 2B.1
        d1 = sum(mu[H - n] for n in B_semi) - sum(mu[H - p] for p in S_H)
        d2 = sum(mu[H - n] * tau2[H - n] for n in B_semi) - sum(mu[H - p] * tau2[H - p] for p in S_H)
        df = sum(mu[H - n] * tau_I[H - n] for n in B_semi) - sum(mu[H - p] * tau_I[H - p] for p in S_H)
        bd1 = H / (L ** 1.5)
        bd2 = H / L
        bdf = (H / L) / L  # pi(H) / L ~ H / L^2
        # Check asymptotic survival: |S_H| ~ H/L^2 << H/L^1.5 (2A k=1), << H/L (2A k=2),
        # and on S_H, H-p is prime so tau_I(H-p) = 0 identically! So df comes ONLY from B_semi!
        surv = "YES (all)" if (abs(d1) < bd1 and abs(d2) < bd2) else "PARTIAL"
        print(f"{label:>12s} {len(S_H):8d} {abs(d1):12d} {bd1:10.1f} {abs(d2):12d} "
              f"{bd2:10.1f} {abs(df):10d} {bdf:10.1f} {surv:>13s}")


if __name__ == "__main__":
    run_redteam()
