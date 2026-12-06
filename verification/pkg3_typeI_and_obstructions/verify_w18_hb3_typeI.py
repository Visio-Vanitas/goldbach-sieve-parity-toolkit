#!/usr/bin/env python3
"""Wave-18 finite replay. Analytic asymptotics and GRH are not numerical tests."""

import cmath
import itertools
import math
import re
from collections import Counter
from pathlib import Path


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def close(actual, expected, tolerance=1e-10):
    require(abs(actual - expected) <= tolerance, f"{actual} vs {expected} (tol {tolerance})")


def e(x):
    return cmath.exp(2j * math.pi * x)


def tables(H):
    prime = bytearray(b'\x01') * (H + 1)
    prime[:2] = b'\x00\x00'
    for p in range(2, math.isqrt(H) + 1):
        if prime[p]:
            prime[p*p::p] = bytes((H-p*p)//p + 1)
    parity = bytearray(H + 1)
    flip = bytes.maketrans(bytes((0, 1)), bytes((1, 0)))
    for p in range(2, H + 1):
        if prime[p]:
            power = p
            while power <= H:
                parity[power::power] = parity[power::power].translate(flip)
                power *= p
    return prime, parity


def mobius(n):
    result = 1
    p = 2
    while p*p <= n:
        if n % p == 0:
            n //= p
            result = -result
            if n % p == 0:
                return 0
        p += 1
    return -result if n > 1 else result


def integers_primes(n):
    return [p for p in range(2, n + 1) if PRIME[p]]


def sharp_endpoints():
    size = 10
    rows = []
    for bits in itertools.product((-1, 1), repeat=size):
        row = []
        active = True
        for bit in bits:
            row.append(bit if active else 0)
            active = active and bit == 1
        rows.append(row)
    for i, j in itertools.product(range(size), repeat=2):
        require(sum(row[i]*row[j] for row in rows) ==
                (2**(size-i) if i == j else 0), "endpoint Gram")
    values = Counter(map(sum, rows))
    expected = Counter({size: 1})
    for j in range(1, size+1):
        expected[j-2] += 2**(size-j)
    require(values == expected, "first negative sign")
    # Lower bound from the exact event first minus = 2r+1.
    for r in range(1, 5):
        require(sum(count*x**(2*r) for x, count in values.items()) >=
                (2*r-1)**(2*r)*2**(size-2*r-1), "moment witness")
    for ell in (100, 300, 1000, 5000):
        w = math.sqrt(ell)
        log_v = ell - math.log(w)
        log_ratio = ell/2 + math.log(ell)
        J = math.ceil(log_ratio - math.log(log_ratio) + 3)
        require(log_v - 2*J < -math.log(w), "Z5 terminal deficit")
        require(abs(J-ell/2) < 5, "Z5 effective degree")
    print("PASS A1  exact endpoint Gram and stopped-sign distribution; Z5 budget samples")


def chars(q, odd, primitive=False):
    order = q//4
    out = []
    for v in range(order):
        if primitive and v % 2 == 0:
            continue
        values = [0j]*q
        for j in range(order):
            x = pow(5, j, q)
            values[x] = e(v*j/order)
            values[-x] = (-1 if odd else 1)*values[x]
        out.append(values)
    return out


def kernel(mode, N, x):
    if mode == "plus":
        u = x % (2*N)
        return int(u == 1) - int(u == 2*N-1) - int(u == N+1) + int(u == N-1)
    return int(x % N == 1) + (-1 if mode == "minus" else 1)*int(x % N == N-1)


def gauss_signature(v):
    coeff = [0]*32
    for s in range(2):
        for j in range(16):
            exponent = ((-1)**s * pow(5, j, 64) + 4*v*j + 32*s) % 64
            coeff[exponent % 32] += 1 if exponent < 32 else -1
    return coeff


def equations():
    require(gauss_signature(5) == gauss_signature(13) == [0, 8] + [0]*30,
            "equal exact Gauss sums")
    N = 128
    q = 2*N
    plus = chars(q, True, True)
    for p in (3, 5, 19):
        phases = []
        inverse_phases = []
        for chi in plus:
            root = sum(chi[x]*e(x/q) for x in range(1, q, 2))/(1j*math.sqrt(q))
            transform = sum(chi[y]*e(p*y/q) for y in range(1, q, 2))/(1j*math.sqrt(q))
            close(root * chi[p].conjugate(), transform)
            phases.append(root*chi[p].conjugate())
            inverse_phases.append(root*chi[p])
        def projected(v):
            return 2*(e(v/q)-e(-v/q))/(1j*math.sqrt(q))
        close(sum(phases)/len(plus), projected(p))
        close(sum(inverse_phases)/len(plus), projected(pow(p, -1, q)))
    print("PASS A2  exact equal-signature pair mod 64; direct and inverse Gauss phases")
    J = [p for p in integers_primes(N) if p > N//2]
    energy = sum(1/p for p in J)
    for t in (0, 0.75, -3.125):
        coef = {p: LAM(N-p)*p**(-0.5-1j*t) for p in J}
        masses = []
        for mode, family in (("plus", plus), ("minus", chars(N, True)),
                             ("even", chars(N, False))):
            mod = len(family[0])
            for x in range(1, mod, 2):
                close(sum(chi[x] for chi in family)/len(family), kernel(mode, N, x))
            vals = [sum(z*chi[p] for p, z in coef.items()) for chi in family]
            close(sum(abs(z)**2 for z in vals)/len(vals), energy)
            pseudo = sum(z*w*kernel(mode, N, p*r)
                         for p, z in coef.items() for r, w in coef.items())
            close(sum(abs(z-z.conjugate())**2 for z in vals)/len(vals),
                  2*energy-2*pseudo.real)
            for chi, P in zip(family, vals):
                for B in (P, -sum(LAM(N-p)*cmath.log(1-chi[p]*p**(-0.5-1j*t))
                                  for p in J)):
                    d = B-B.conjugate()
                    close(abs(cmath.exp(d)-1), 2*abs(math.sin(B.imag)))
                    close(abs(cmath.exp(d)-1), abs(cmath.exp(-d)-1))
            if mode != "even":
                masses.append(sum(abs(sum((1+x%7)*chi[x] for x in range(1, N, 2)))**2
                                  for chi in family)/len(family))
        close(masses[0]-masses[1], 2*sum((1+x%7)*(1+(N-x)%7)
                                         for x in range(1, N, 2)), 2e-9)
    for H in (16, 64, 128, 256):
        pairs = [(p, H-p) for p in integers_primes(H-1) if PRIME[H-p]]
        for sign, factor in ((1, 0), (-1, 2)):
            actual = sum(math.prod(1+sign*LAM(H-p) if 2*p > H else 1 for p in pair)
                         for pair in pairs)
            require(actual == factor*len(pairs) and pairs, "prime pair sign flip")
    print("PASS A2  family RMS and chord identities, conductor difference and pairing flip")


def box_identities():
    H = 1024
    pairs = list(itertools.product(range(4, 8), repeat=2))
    columns = range(3, 9)
    r = Counter(a*b for a, b in pairs)
    for mode in ("bare", "signed", "reflected"):
        def h(u, c):
            if mode == "bare":
                return LAM(H-u*c)
            if mode == "signed":
                return LAM(H-u*c)*(1-3*int((H-u*c) % 3 == 0))
            return LAM(u*c)
        def gram(u, v):
            return sum(h(u, c)*h(v, c) for c in columns)
        masked = sum(r[u]*r[v]*gram(u, v)**2 for u in r for v in r if u != v)
        frob = sum(gram(a*j, i*b)**2 for a, b in pairs for i, j in pairs if a*j != i*b)
        collision = sum(ru**2*gram(u, u)**2 for u, ru in r.items())
        flipped = sum(sum(ru*h(u, i)*h(u, j) for u, ru in r.items())**2
                      for i in columns for j in columns)
        require(frob == masked == flipped-collision, "partial transpose and flipped trace")
        if mode == "reflected":
            require(masked == len(columns)**2*(len(pairs)**2-sum(v*v for v in r.values())),
                    "rank-one red team")
        for u, i, j in itertools.product(r, columns, columns):
            x = j*(H-i*u)
            require(LAM(H-i*u)*LAM(H-j*u) == LAM(i*j)*LAM(x)*LAM(x-H*(j-i)),
                    "scaled shifted pair")
    a = range(33, 43)
    r = Counter(x*y for x in a for y in a)
    actual = sum(m*n*(LAM(16384-2*u)*LAM(16384-2*v))**2
                 for u, m in r.items() for v, n in r.items() if u != v)
    require(actual == len(a)**4-sum(v*v for v in r.values()), "short column")
    print("PASS B1  both Gram expansions, weighted entries, shift and rank-one/short-column examples")


def replay_gpu():
    # Each column is a Python integer bitset on *ordered* (a,b) rows.
    # Popcounts therefore compute column inner products with product multiplicities.
    log = Path(__file__).with_name("w18_asym_hb3_reference.log").read_text()
    lines = re.findall(r"^TRUE_LAM\s+(\d+)\s+(\d+)\s+(\d+)\s*\|\s*([\d.]+)\s+([\d.]+)",
                       log, re.MULTILINE)
    require([int(row[0]) for row in lines] == [2**k for k in (16,18,20,22)], "GPU rows")
    for raw_H, raw_s, raw_n, tr_txt, root_txt in lines:
        H, s, n = map(int, (raw_H, raw_s, raw_n))
        z = 1
        while z**3 < H:
            z += 1
        aa = range(z+1, z+s+1)
        us = [a*b for a in aa for b in aa]
        require((n+1)*max(us) < H, "positive reflection")
        multiplicities = Counter(us)
        cols = []
        for c in range(2, n+2):
            data = bytearray((s*s+7)//8)
            for j, u in enumerate(us):
                data[j//8] |= PARITY[H-u*c] << (j%8)
            cols.append(int.from_bytes(data, "little"))
        col_trace = sum((s*s-2*(i^j).bit_count())**2 for i in cols for j in cols)
        trace = col_trace - n*n*sum(count*count for count in multiplicities.values())
        norm = trace/(s*s*n)**2
        root = trace**0.25 / math.sqrt(H)
        close(norm, float(tr_txt), 0.50001e-6)
        close(root, float(root_txt), 0.50001e-5)
        print(f"PASS RTX TRUE_LAM H={H}  tr2={trace}  tr2/V^2={norm:.6f}  fourth-root/sqrtH={root:.5f}")


def replay_gpu_hb():
    log = Path(__file__).with_name("w18_asym_hb3_reference.log").read_text()
    pattern = (r"^  (TRUE lam|ADV  z35) : Total=([+-][\d.]+) = TypeI\(([+-][\d.]+)\)"
               r" \+ Bilin\(([+-][\d.]+)\) \+ Trilin\(([+-][\d.]+)\)")
    rows = re.findall(pattern, log, re.MULTILINE)
    parameters = re.findall(r"H=2\^(\d+) \(z=\s*(\d+), HB3", log)
    require(len(rows) == 6 and len(parameters) == 3, "HB rows")
    flip = bytes.maketrans(bytes((0, 1)), bytes((1, 0)))
    for row_id, (exp, threshold) in enumerate(parameters):
        H, z = 2**int(exp), int(threshold)
        rough = bytearray(b'\x01')*H
        rough[:2] = bytes(2)  # The logged split omits m=1.
        truncated = bytearray(H)
        # Nearest integer to H^.35, using only integer comparisons.
        z35 = 0
        while (2*z35+1)**20 < 2**20*H**7:
            z35 += 1
        for p in integers_primes(z35):
            if p**5 <= H:
                rough[p::p] = bytes((H-1)//p)
            power = p
            while power < H:
                truncated[power::power] = truncated[power::power].translate(flip)
                power *= p
        logs = [0.] + [math.log(n) for n in range(1,H)]
        alpha, gamma, mangoldt = [0]*H, [0.]*H, [0.]*H
        for d in range(1,z+1):
            md = mobius(d)
            if md:
                for k in range(1,(H-1)//d+1):
                    alpha[k*d] += md
                    gamma[k*d] += md*logs[k]
        for p in integers_primes(H-1):
            power = p
            while power < H:
                mangoldt[power] = logs[p]
                power *= p
        def convolve_alpha(b):
            out = [0.]*H
            for a in range(1,H):
                if alpha[a]:
                    for k in range(1,(H-1)//a+1):
                        out[k*a] += alpha[a]*b[k]
            return out
        ag = convolve_alpha(gamma)
        aag = convolve_alpha(ag)
        err = max(abs(m-3*g+3*b-c) for m,g,b,c in zip(mangoldt,gamma,ag,aag))
        require(err < 1e-10, "pointwise HB3 split")
        for idx, signs in enumerate((PARITY, truncated)):
            name, *wanted = rows[2*row_id+idx]
            weight = [rough[m]*(1-2*signs[m]) for m in range(H-1,0,-1)]
            scale = math.log(H)/H
            def target(values):
                return scale*math.fsum(t*value for t,value in zip(weight,values[1:]))
            actual = (target(mangoldt),3*target(gamma),-3*target(ag),target(aag))
            for got, archived in zip(actual, wanted):
                close(got, float(archived), 0.50001e-4)
            print(f"PASS RTX HB3 H={H} {name:8} all four entries; max identity error={err:.2g}")


def replay_log_defects():
    rows = [(1024, .31837, .41916, .42590), (4096, .29433, .40887, .42355),
            (16384, .27219, .38109, .38147), (65536, .25379, .35875, .35903)]
    for N, rms, at_zero, at_one in rows:
        J = [p for p in range(N//2+1,N,2) if PRIME[p]]
        energy = math.fsum(1/p for p in J)
        close(math.sqrt(energy), rms, 0.50001e-5)
        ker = ((1,1),(-1,-1),(1+N,-1),(N-1,1))
        for t, wanted in ((0, at_zero), (1, at_one)):
            z = {p:LAM(N-p)*p**(-.5-1j*t) for p in J}
            pseudo = sum(sign*z[p]*z.get(h*pow(p,-1,2*N)%(2*N), 0)
                         for p in J for h,sign in ker)
            close(math.sqrt(2*(energy-pseudo.real)), wanted, 0.50001e-5)
    print("PASS A2  four independent F+ log-defect RMS rows at t=0,1")


def hb_and_progressions():
    H, z = 270, 7
    mu = [0] + [mobius(d) for d in range(1, z+1)]
    alpha = [0]*H
    # Encode each log(n) by its prime exponent vector, so the HB3 check is exact.
    for d in range(1, z+1):
        for i in range(d, H, d):
            alpha[i] += mu[d]
    def conv(a, b):
        out = [0]*H
        for i in range(1, H):
            if a[i]:
                for j in range(1, (H-1)//i+1):
                    out[i*j] += a[i]*b[j]
        return out
    for p in integers_primes(H-1):
        vals = [0]*H
        mang = [0]*H
        power = p
        while power < H:
            mang[power] = 1
            for n in range(power, H, power):
                vals[n] += 1
            power *= p
        gamma = conv(mu+[0]*(H-1-z), vals)
        ag = conv(alpha, gamma)
        aag = conv(alpha, ag)
        require([3*a-3*b+c for a,b,c in zip(gamma, ag, aag)] == mang, "HB3 identity")
    for H in (60, 72, 128, 210, 256):
        for d in range(1, 15):
            for r in range(1, 36):
                g, u = math.gcd(d, H), math.gcd(d, r)
                orig = [v for v in range(1, (H-1)//r+1) if (H-r*v) % d == 0]
                switched = []
                if g % u == 0:
                    w, j, e0, h = g//u, r//u, d//g, H//g
                    if math.gcd(w, j) == 1:
                        for l in range(1, (H-1)//(r*w)+1):
                            if (j*l-h) % e0 == 0:
                                switched.append(w*l)
                                require(LAM(r*w*l) == LAM(g)*LAM(j)*LAM(l), "extracted sign")
                require(switched == orig, "nonunit conductor switch")
        endpoint = {H-p: LAM(H-p) for p in integers_primes(H)
                    if H < 4*p and 2*p < H}
        support = [n for n in range(1,H) if any(n%r == 0 for r in endpoint)]
        require(set(support) == set(endpoint), "endpoint divider has no other multiples")
    print("PASS B2  exact HB3 log coefficients, nonunit switching and D=H adversary")


def chen_coeff(H):
    primes = integers_primes(math.isqrt(H)+1)
    small = [p for p in primes if p > 2 and p**9 < H**2]
    medium = [p for p in primes if p**9 >= H**2 and p**3 < H]
    # Integer twice-weight coefficients; generate the actual upper/lower trees.
    coeff = Counter()
    def tree(scale, bound, prod, depth, upper, weight):
        coeff[scale*prod] += weight
        j = depth+1
        for i, p in enumerate(small[:bound]):
            restricted = j%2 == int(upper)
            candidate = scale*prod*p**(3 if restricted else 1)
            if candidate**5 < H**3:
                tree(scale, i, prod*p, j, upper, -weight)
    tree(1, len(small), 1, 0, False, 2)
    for p in medium:
        if p**5 < H**3:
            tree(p, len(small), 1, 0, True, -1)
    return {d:v for d,v in coeff.items() if v}


def square_tree_replay():
    # Restrict the actual sieve tree to divisors of t, allowing large exact H.
    H = 2**100
    small = [3, 5, 7, 31, 127, 509, 8191, 65537]
    medium = 6700417
    require(medium**9 >= H**2 and medium**3 < H, "medium divisor")
    for scale, upper in ((1,False),(medium,True)):
        for mask in range(1 << len(small)):
            selected = sorted((p for i,p in enumerate(small) if mask >> i & 1),
                              reverse=True)
            if (scale*math.prod(selected))**2 >= H:
                continue
            def recurse(start, prod, depth):
                total = (-1)**depth
                for index in range(start, len(selected)):
                    p = selected[index]
                    power = 3 if (depth+1) % 2 == int(upper) else 1
                    if (scale*prod*p**power)**5 < H**3:
                        total += recurse(index+1,prod*p,depth+1)
                return total
            weight = recurse(0,1,0)
            if any(p**21 < H for p in selected):
                require(weight == 0, "free small-prime toggle")
            else:
                require(abs(weight) <= 2**10, "large-prime prefixes")


def coupling():
    for H in (16, 32, 64, 256, 2048, 8192):
        beta = chen_coeff(H)
        W = [0]*H
        for d, c in beta.items():
            for n in range(d, H, 2*d):
                W[n] += c
        b = [int(PRIME[H-n] and H-n != 2) for n in range(H)]
        divsum = [0]*H
        internal = 0
        for d in range(1,H):
            for n in range(d,H,d):
                divsum[n] += LAM(d)
                if d > 1 and n > d:
                    internal += W[n]*LAM(d)*b[n]
        for n in range(1,H):
            require(divsum[n] == (math.isqrt(n)**2 == n), "square convolution")
        base = sum(W[n]*b[n]*(1+LAM(n)) for n in range(1,H))
        square = sum(W[t*t]*b[t*t] for t in range(1,math.isqrt(H-1)+1))
        require(base+internal == square + W[1]*b[1], "weighted coupling, n=1")
        switched = [q for q in range(H//2+1,H) if PRIME[q] and PRIME[H-q]]
        require(all(W[q] == 2 for q in switched), "twice Chen weight at large primes")
        require(sum(W[q]*b[q]*2 for q in switched) == 4*len(switched), "f_H delta")
        require(all(abs(W[t*t]) <= 2*(2**11) for t in range(1,math.isqrt(H-1)+1)),
                "square weight")
        # A one-coordinate change can survive the aggregate while failing inversion.
        require(sum(W[n]*b[n] for n in range(1,H) if n % (H-1) == 0) == 0, "blind boundary")
    H = 4096
    counts = Counter(a*b*c for a,b,c in itertools.product(range(5,10), repeat=3))
    u = 5**3
    v = next(v for v in counts if v != u and (u-v) % 6 == 0)
    h = {u:counts[v], v:-counts[u]}
    for m in (2,3,6):
        for a in range(m):
            require(sum(r*h.get(x,0) for x,r in counts.items() if x%m == a) == 0,
                    "balanced interior")
    p = max(integers_primes(H))
    require(H-p < min(counts) and H-1 not in counts, "default boundary")
    # The Wave-17 completion assigns +1 at both external points, 1 and p.
    require(1+1 != int(math.isqrt(p)**2 == p), "g_H fails pointwise inversion")
    square_tree_replay()
    print("PASS B2  actual Rosser coefficients, exact square convolution, endpoint and f_H increment")
    print("PASS B2  balanced g_H boundary, blind aggregate and large-H square-sieve toggles")


if __name__ == "__main__":
    PRIME, PARITY = tables(2**22)
    def LAM(n):
        if not 1 <= n < len(PARITY):
            raise ValueError(f"Liouville outside verification table: {n}")
        return 1-2*PARITY[n]
    sharp_endpoints()
    equations()
    box_identities()
    hb_and_progressions()
    coupling()
    replay_log_defects()
    replay_gpu()
    replay_gpu_hb()
    print("PASS all Wave-18 finite checks")
