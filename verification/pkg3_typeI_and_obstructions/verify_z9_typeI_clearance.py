#!/usr/bin/env python3
"""Exact finite checks for Track Z9 unconditional Type-I double large sieve clearance. Standard library, no file output."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import cache
from itertools import product
from math import gcd, lcm, prod


@cache
def factors(n):
    out = []
    p = 2
    while p * p <= n:
        exponent = 0
        while n % p == 0:
            n //= p
            exponent += 1
        if exponent:
            out.append((p, exponent))
        p += 1
    if n > 1:
        out.append((n, 1))
    return tuple(out)


@cache
def divisors(n):
    return tuple(prod(t) for t in product(*[
        [p**j for j in range(a + 1)] for p, a in factors(n)]))


def mu(n):
    fs = factors(n)
    return 0 if any(a > 1 for _, a in fs) else (-1)**len(fs)


def phi(n):
    return prod((p - 1) * p**(a - 1) for p, a in factors(n))


def divide_monic(poly, monic):
    p = list(poly)
    quotient = [0] * max(0, len(p) - len(monic) + 1)
    for i in reversed(range(len(quotient))):
        quotient[i] = p[i + len(monic) - 1]
        for j, c in enumerate(monic):
            p[i + j] -= quotient[i] * c
    return quotient, p[:len(monic) - 1]


@cache
def cyclotomic(n):
    poly = [-1] + [0] * (n - 1) + [1]
    for d in sorted(divisors(n)):
        if d < n:
            poly, rem = divide_monic(poly, cyclotomic(d))
            assert not any(rem)
    return poly


@cache
def local_logs(p, a):
    modulus = p**a
    order = phi(modulus)
    for g in range(2, modulus):
        logs = {pow(g, i, modulus): i for i in range(order)}
        if gcd(g, modulus) == 1 and len(logs) == order:
            return logs
    raise AssertionError("No generator of an odd prime-power unit group")


@cache
def char_sum(modulus, residue, primitive):
    """Enumerate CRT character phases; reduce exactly in Z[X]/Phi_order."""
    if gcd(residue, modulus) != 1:
        return 0
    local = factors(modulus)
    orders = [phi(p**a) for p, a in local]
    order = lcm(*orders)
    hist = [0] * order
    for labels in product(*(range(s) for s in orders)):
        if primitive and any(j == 0 if a == 1 else j % p == 0
                             for (p, a), j in zip(local, labels)):
            continue
        exponent = sum(j * local_logs(p, a)[residue % p**a] * (order // s)
                       for (p, a), j, s in zip(local, labels, orders))
        hist[exponent % order] += 1
    _, rem = divide_monic(hist, cyclotomic(order))
    assert not any(rem[1:])
    return rem[0]


def check_orthogonality():
    count = 0
    for r in range(1, 66, 2):
        for u in range(r):
            direct = char_sum(r, u, False)
            induced = sum(char_sum(q, u % q, True) for q in divisors(r)
                          if gcd(u, r // q) == 1)
            assert direct == induced == phi(r) * (u == 1 % r)
            count += 1
    return count


def scalar_blocks(N, coeff):
    """Build W by summing s first, with both imprimitive masks expanded."""
    W = defaultdict(Fraction)
    for r, c in coeff.items():
        for a in divisors(gcd(r, N)):
            rem = r // a
            b = gcd(N // a, rem)
            t = rem // b
            for q in divisors(t):
                s = t // q
                for d, e in product(divisors(s), repeat=2):
                    if mu(d) * mu(e):
                        W[a, b, q, d, e] += Fraction(c * mu(d) * mu(e), phi(t))
    return W


def check_rows():
    count = 0
    for N in (256, 324, 1260, 2310):
        coeff = {r: (r % 11) - 5 for r in range(1, 66, 2)}
        W = scalar_blocks(N, coeff)
        for m in range(1, 22, 2):
            for n in range(1, min(24, (N - 1) // m + 1), 2):
                total = Fraction()
                for (a, b, q, d, e), w in W.items():
                    if not w or m % (a * d) or n % (b * e) or gcd(m // a, b) != 1:
                        continue
                    residue = ((m // a) * (n // b) * pow(N // (a * b), -1, q)) % q
                    total += w * char_sum(q, residue, True)
                    assert mu(n) == mu(b * e) * mu(n // (b * e)) * (
                        gcd(b * e, n // (b * e)) == 1)
                assert total == sum(c for r, c in coeff.items() if (N - m * n) % r == 0)
                count += 1
    return count


def check_euler_mask():
    """Twisting both sides by any character preserves this coefficient identity."""
    count = 0
    for k in (1, 2, 6, 18, 30, 70, 105):
        for n in range(1, 501):
            total = sum(mu(n // v) for v in divisors(n)
                        if all(k % p == 0 for p, _ in factors(v)))
            assert total == mu(n) * (gcd(n, k) == 1)
            count += 1
    return count


def mangoldt_primes(x):
    """Coefficient of log p for each p in Lambda(x)."""
    fs = factors(x)
    return [fs[0][0]] if len(fs) == 1 else []


def check_vaughan():
    count = 0
    for U, V in ((1, 1), (2, 7), (8, 3), (9, 9)):
        for x in range(1, 501):
            result = Counter(mangoldt_primes(x) if x <= V else [])
            for d in divisors(x):
                if d <= U:
                    for p, a in factors(x // d):
                        result[p] += mu(d) * a
                    for k in divisors(x // d):
                        if k <= V:
                            for p in mangoldt_primes(k):
                                result[p] -= mu(d)
            for u in divisors(x):
                v = x // u
                if u > V and v > U:
                    bv = -sum(mu(d) for d in divisors(v) if d <= U)
                    for p in mangoldt_primes(u):
                        result[p] += bv
            assert {p: c for p, c in result.items() if c} == dict(Counter(mangoldt_primes(x)))
            count += 1
    return count


def check_primorial_mechanism():
    N = 2 * 3 * 5 * 7 * 11 * 13
    L = 11
    M = (N + 8 * L - 1) // (8 * L)
    rows = list(range(M | 1, 2 * M, 2))
    cols = list(range(L, 2 * L, 2))
    mean = Fraction(sum(map(mu, cols)), len(cols))
    actions = []
    special = [0, 0]
    for m in rows:
        entries = [sum((N - m * n) % (3 * p) == 0 for p in (11, 13)) for n in cols]
        value = sum(c * (mu(n) - mean) for n, c in zip(cols, entries))
        if gcd(m, 11 * 13) == 1:
            flag = int(m % 3 == 0)
            assert value == flag * 2 * (-1 - mean)
            special[flag] += 1
        actions.append(value)
    avg = sum(actions) / len(rows)
    variance = sum((v - avg)**2 for v in actions) / len(rows)
    lower = Fraction(prod(special), len(rows)**2) * (2 * (-1 - mean))**2
    assert variance >= lower > 0
    return N, M, special, variance, lower


if __name__ == "__main__":
    print("PASS character orthogonality and induction:", check_orthogonality(), "residues")
    print("PASS gcd strata, scalar weights, Mobius masks:", check_rows(), "cells")
    print("PASS omitted Euler factors:", check_euler_mask(), "coefficients")
    print("PASS Vaughan in the formal log-prime basis:", check_vaughan(), "identities")
    print("PASS centered primorial example (N, M, class sizes, variance, lower bound):",
          *check_primorial_mechanism())
