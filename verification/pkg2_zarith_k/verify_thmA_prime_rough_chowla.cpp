#include <iostream>
#include <vector>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <algorithm>
#include <string>
#include <omp.h>

// 24-core C++20 verification of Theorem A (Pure-Z Single-Fixed-H Prime-Rough Bilinear Reflected Goldbach-Chowla):
//   S_PR(H; M1, M2) = sum_{m in (M1, 2*M1], P^-(m) > z} sum_{p in (M2, 2*M2] prime, m*p < H} mu(m) * lam(H - m*p)
// where z = exp(L^{3/4}) (and also test z_mild = exp(0.5 * L^{3/4}) since at H <= 2^24, exp(16.6^{0.75}) = exp(8.23) = 3750!).
// Wait: at H = 2^24 = 16,777,216, sqrt(H) = 4096, and exp(L^{3/4}) = 3761 < 4096!
// So for M1 = 4096..8192, P^-(m) > z STILL HAS PRIMES IN (4096, 8192] (and for z = H^{1/8} or exp(0.65*L^{3/4}) it has both primes & composites)!
// Let's test BOTH:
//   (a) exact z = floor(exp(L^{3/4})) on (M1, 2*M1] x (M2, 2*M2] with M1 ~ H^{0.60}, M2 ~ H^{0.38} (so m can have 1, 2, or 3 prime factors > z!),
//   (b) balanced M1 = M2 ~ 0.6 * H^{1/2} with z_bal = floor(exp(0.6 * L^{3/4})),
//   (c) compare against:
//       - Count of terms N_terms ~ H / L^{7/4},
//       - Ratio |S_PR| / (H / L^2)  (Theorem A predicts -> 0 as L^{-1/4 + eps}!),
//       - Ratio |S_PR| / N_terms    (Theorem A predicts << L^{-1/2 + eps}!),
//       - Bilinear Parity Adversary (sets lam(H - mp) = mu(m)): ratio = 1.000!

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

    std::cout << "=== Theorem A (Exact z = exp(L^{3/4}), M1 ~ H^{0.60}, M2 ~ 0.45*H^{0.38}) ===\n";
    std::cout << std::setw(14) << "Target" << " | "
              << std::setw(6) << "z" << " "
              << std::setw(10) << "N_terms" << " | "
              << std::setw(11) << "S_PR(lam)" << " "
              << std::setw(11) << "S_PR(mu)" << " | "
              << std::setw(10) << "|S|/(H/L2)" << " "
              << std::setw(10) << "|S|/N*L^.5" << " | "
              << std::setw(8) << "CompFrac" << "\n";
    std::cout << std::string(100, '-') << "\n";

    for (auto &[name, H] : targets) {
        double L = std::log((double)H);
        int z = (int)std::floor(std::exp(std::pow(L, 0.75)));
        // Choose M1 = floor(H^0.62), M2 = floor(0.45 * H^0.36) so M1*M2*4 < H and M1 > z^1.1
        int M1 = (int)std::floor(std::pow((double)H, 0.62));
        int M2 = (int)std::floor(0.45 * std::pow((double)H, 0.36));
        if (M2 < 4) M2 = 4;

        // Collect z-rough m in (M1, 2*M1] and primes p in (M2, 2*M2]
        std::vector<int> ms, ps;
        long long comp_m = 0;
        for (int m = M1 + 1; m <= 2 * M1 && m < H; ++m) {
            if (spf[m] > z && mu[m] != 0) {
                ms.push_back(m);
                if (spf[m] != m) comp_m++;
            }
        }
        auto it1 = std::upper_bound(primes.begin(), primes.end(), M2);
        auto it2 = std::upper_bound(primes.begin(), primes.end(), 2 * M2);
        for (auto it = it1; it != it2; ++it) ps.push_back(*it);

        long long n_terms = 0;
        long long s_lam = 0, s_mu = 0;
        #pragma omp parallel for reduction(+:n_terms,s_lam,s_mu) schedule(static)
        for (size_t i = 0; i < ms.size(); ++i) {
            int m = ms[i];
            int8_t mm = mu[m];
            for (int p : ps) {
                long long prod = (long long)m * p;
                if (prod >= H) break;
                int r = H - (int)prod;
                n_terms++;
                s_lam += (int)mm * (int)lam[r];
                s_mu  += (int)mm * (int)mu[r];
            }
        }
        double h_over_l2 = (double)H / (L * L);
        double comp_frac = ms.empty() ? 0.0 : (double)comp_m / (double)ms.size();
        std::cout << std::setw(14) << name << " | "
                  << std::setw(6) << z << " "
                  << std::setw(10) << n_terms << " | "
                  << std::setw(11) << s_lam << " "
                  << std::setw(11) << s_mu << " | "
                  << std::setw(10) << std::setprecision(4) << std::abs((double)s_lam) / h_over_l2 << " "
                  << std::setw(10) << (n_terms > 0 ? std::abs((double)s_lam) / n_terms * std::sqrt(L) : 0.0) << " | "
                  << std::setw(8) << comp_frac << "\n";
    }

    std::cout << "\n=== Theorem A (Balanced Box M1 = M2 ~ 0.65 * H^{1/2}, z_bal = floor(H^{1/8})) ===\n";
    std::cout << std::setw(14) << "Target" << " | "
              << std::setw(6) << "z_bal" << " "
              << std::setw(10) << "N_terms" << " | "
              << std::setw(11) << "S_PR(lam)" << " "
              << std::setw(11) << "S_PR(mu)" << " | "
              << std::setw(10) << "|S|/(H/L2)" << " "
              << std::setw(10) << "|S|/N*L^.5" << " | "
              << std::setw(8) << "CompFrac" << "\n";
    std::cout << std::string(100, '-') << "\n";

    for (auto &[name, H] : targets) {
        double L = std::log((double)H);
        int z = (int)std::floor(std::pow((double)H, 0.125));
        int M1 = (int)std::floor(0.65 * std::sqrt((double)H));
        int M2 = M1;
        std::vector<int> ms, ps;
        long long comp_m = 0;
        for (int m = M1 + 1; m <= 2 * M1 && m < H; ++m) {
            if (spf[m] > z && mu[m] != 0) {
                ms.push_back(m);
                if (spf[m] != m) comp_m++;
            }
        }
        auto it1 = std::upper_bound(primes.begin(), primes.end(), M2);
        auto it2 = std::upper_bound(primes.begin(), primes.end(), 2 * M2);
        for (auto it = it1; it != it2; ++it) ps.push_back(*it);

        long long n_terms = 0;
        long long s_lam = 0, s_mu = 0;
        #pragma omp parallel for reduction(+:n_terms,s_lam,s_mu) schedule(static)
        for (size_t i = 0; i < ms.size(); ++i) {
            int m = ms[i];
            int8_t mm = mu[m];
            for (int p : ps) {
                long long prod = (long long)m * p;
                if (prod >= H) break;
                int r = H - (int)prod;
                n_terms++;
                s_lam += (int)mm * (int)lam[r];
                s_mu  += (int)mm * (int)mu[r];
            }
        }
        double h_over_l2 = (double)H / (L * L);
        double comp_frac = ms.empty() ? 0.0 : (double)comp_m / (double)ms.size();
        std::cout << std::setw(14) << name << " | "
                  << std::setw(6) << z << " "
                  << std::setw(10) << n_terms << " | "
                  << std::setw(11) << s_lam << " "
                  << std::setw(11) << s_mu << " | "
                  << std::setw(10) << std::setprecision(4) << std::abs((double)s_lam) / h_over_l2 << " "
                  << std::setw(10) << (n_terms > 0 ? std::abs((double)s_lam) / n_terms * std::sqrt(L) : 0.0) << " | "
                  << std::setw(8) << comp_frac << "\n";
    }
    return 0;
}
