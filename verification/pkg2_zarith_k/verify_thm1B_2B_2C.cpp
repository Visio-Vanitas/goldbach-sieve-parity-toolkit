#include <iostream>
#include <vector>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <algorithm>
#include <string>
#include <omp.h>

// 24-core C++20 verification on multicore CPU up to H = 2^24 (16,777,216) + primorials:
// (1) Theorem 1B: Rough x Rough 3-factor reflected Goldbach-Chowla:
//     S_RR(H) = sum_{m in (M1, 2M1] z-rough} sum_{r in (M2, 2M2] z-rough, mr < H} mu(m) mu(r) lam(H - mr)
//     (and mu(H - mr)) at balanced M1 = M2 ~ 0.65 * sqrt(H), z_bal = floor(H^{1/8}).
// (2) Theorem 2B (Ford Multiplicity-Weighted vs Indicator):
//     S_Ford_mult(H) = sum_{p < H} mu(H - p) * tau_{[sqrt(H), 2*sqrt(H)]}(H - p)
//     vs S_Ford_ind(H) = sum_{p < H} mu(H - p) * 1_{tau_{[sqrt(H), 2*sqrt(H)]}(H - p) >= 1}
//     vs U_Ford_mult(H) and U_Ford_ind(H) (checking both! And checking tau_I >= 2 fraction!).
// (3) Theorem 2C: (k+1)-fold Multiplicative Goldbach-Chowla (k = 2: m1, m2 ~ 0.65 * H^{1/2}):
//     C_3(H) = sum_{m1 in (M, 2M]} sum_{m2 in (M, 2M], m1*m2 < H} mu(m1) mu(m2) mu(H - m1*m2)
//     Theoretical prediction: |C_3(H)| / H << (log H)^{-3/2 + eps}!

int main() {
    const int MAXN = 1 << 24;
    double t0 = omp_get_wtime();
    std::vector<int> spf(MAXN + 1, 0);
    std::vector<int8_t> mu(MAXN + 1, 0);
    std::vector<int8_t> lam(MAXN + 1, 0);
    std::vector<int> primes;
    primes.reserve(1100000);
    mu[1] = 1;
    lam[1] = 1;
    for (int i = 2; i <= MAXN; ++i) {
        if (spf[i] == 0) {
            spf[i] = i;
            primes.push_back(i);
            mu[i] = -1;
            lam[i] = -1;
        }
        for (int p : primes) {
            long long v = (long long)i * p;
            if (v > MAXN) break;
            spf[v] = p;
            lam[v] = -lam[i];
            if (p == spf[i]) {
                mu[v] = 0;
                break;
            } else {
                mu[v] = -mu[i];
            }
        }
    }
    std::cout << "Sieve to 2^24 done in " << std::fixed << std::setprecision(2) << (omp_get_wtime() - t0) << "s\n\n";

    std::vector<std::pair<std::string, int>> targets = {
        {"2^16", 1 << 16}, {"2^18", 1 << 18}, {"2^20", 1 << 20},
        {"2^22", 1 << 22}, {"2^24", 1 << 24},
        {"P#7(510510)", 510510}, {"P#8(9699690)", 9699690}
    };

    std::cout << "=== (1) Theorem 1B (Balanced z_bal=H^{1/8} Rough x Rough) & (3) Theorem 2C (3-Fold Mult Chowla) ===\n";
    std::cout << std::setw(14) << "Target" << " | "
              << std::setw(10) << "RR_terms" << " "
              << std::setw(10) << "S_RR(lam)" << " "
              << std::setw(10) << "|RR|/(H/L2)" << " | "
              << std::setw(11) << "C3_terms" << " "
              << std::setw(10) << "C3_val" << " "
              << std::setw(11) << "|C3|/H*L1.5" << "\n";
    std::cout << std::string(96, '-') << "\n";

    for (auto &[name, H] : targets) {
        double L = std::log((double)H);
        int z = (int)std::floor(std::pow((double)H, 0.125));
        int M = (int)std::floor(0.65 * std::sqrt((double)H));

        std::vector<int> roughs, sqfree_m;
        for (int m = M + 1; m <= 2 * M && m < H; ++m) {
            if (mu[m] != 0) {
                sqfree_m.push_back(m);
                if (spf[m] > z) roughs.push_back(m);
            }
        }

        long long rr_terms = 0, s_rr = 0;
        #pragma omp parallel for reduction(+:rr_terms,s_rr) schedule(static)
        for (size_t i = 0; i < roughs.size(); ++i) {
            int m = roughs[i];
            int8_t mm = mu[m];
            for (int r : roughs) {
                long long prod = (long long)m * r;
                if (prod >= H) break;
                rr_terms++;
                s_rr += (int)mm * (int)mu[r] * (int)lam[H - (int)prod];
            }
        }

        long long c3_terms = 0, c3_val = 0;
        #pragma omp parallel for reduction(+:c3_terms,c3_val) schedule(static)
        for (size_t i = 0; i < sqfree_m.size(); ++i) {
            int m1 = sqfree_m[i];
            int8_t mm1 = mu[m1];
            for (int m2 : sqfree_m) {
                long long prod = (long long)m1 * m2;
                if (prod >= H) break;
                c3_terms++;
                c3_val += (int)mm1 * (int)mu[m2] * (int)mu[H - (int)prod];
            }
        }

        double h_l2 = (double)H / (L * L);
        std::cout << std::setw(14) << name << " | "
                  << std::setw(10) << rr_terms << " "
                  << std::setw(10) << s_rr << " "
                  << std::setw(10) << std::setprecision(4) << std::abs((double)s_rr) / h_l2 << " | "
                  << std::setw(11) << c3_terms << " "
                  << std::setw(10) << c3_val << " "
                  << std::setw(11) << std::abs((double)c3_val) / (double)H * std::pow(L, 1.5) << "\n";
    }

    std::cout << "\n=== (2) Theorem 2B: Ford Multiplicity-Weighted tau_I(H-p) vs Indicator 1_{tau_I >= 1} ===\n";
    std::cout << std::setw(14) << "Target" << " | "
              << std::setw(10) << "U_mult/pi" << " "
              << std::setw(11) << "S_mult/pi*L" << " | "
              << std::setw(10) << "U_ind/pi" << " "
              << std::setw(11) << "S_ind/pi*L" << " | "
              << std::setw(10) << "Frac(>=2)" << "\n";
    std::cout << std::string(86, '-') << "\n";

    for (auto &[name, H] : targets) {
        double L = std::log((double)H);
        int lo = (int)std::ceil(std::sqrt((double)H));
        int hi = (int)std::floor(2.0 * std::sqrt((double)H));
        int npr = (int)(std::lower_bound(primes.begin(), primes.end(), H) - primes.begin());

        double s_mult = 0, u_mult = 0, s_ind = 0, u_ind = 0, u_ge2 = 0;
        #pragma omp parallel for reduction(+:s_mult,u_mult,s_ind,u_ind,u_ge2) schedule(static)
        for (int idx = 0; idx < npr; ++idx) {
            int r = H - primes[idx];
            int8_t m = mu[r];
            if (m == 0) continue;
            int pfac[10];
            int cnt = 0, tmp = r;
            while (tmp > 1) { int q = spf[tmp]; pfac[cnt++] = q; tmp /= q; }
            int divs[256];
            int nd = 1;
            divs[0] = 1;
            int hits = 0;
            for (int j = 0; j < cnt; ++j) {
                int q = pfac[j];
                int cur_nd = nd;
                for (int k = 0; k < cur_nd; ++k) {
                    long long nv = (long long)divs[k] * q;
                    if (nv >= lo && nv <= hi) hits++;
                    if (nv < lo) divs[nd++] = (int)nv;
                }
            }
            if (hits >= 1) {
                u_mult += hits;
                s_mult += m * hits;
                u_ind += 1.0;
                s_ind += m;
                if (hits >= 2) u_ge2 += 1.0;
            }
        }
        std::cout << std::setw(14) << name << " | "
                  << std::setw(10) << std::setprecision(4) << u_mult / npr << " "
                  << std::setw(11) << s_mult / npr * L << " | "
                  << std::setw(10) << u_ind / npr << " "
                  << std::setw(11) << s_ind / npr * L << " | "
                  << std::setw(10) << u_ge2 / std::max(u_ind, 1.0) << "\n";
    }
    return 0;
}
