#include <iostream>
#include <vector>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <algorithm>
#include <string>
#include <omp.h>

int main() {
    const int MAXN = 1 << 24;
    double t0 = omp_get_wtime();
    std::vector<int> spf(MAXN + 1, 0);
    std::vector<int8_t> mu(MAXN + 1, 0);
    std::vector<uint8_t> omega(MAXN + 1, 0);
    std::vector<int> primes;
    primes.reserve(1100000);
    mu[1] = 1;
    for (int i = 2; i <= MAXN; ++i) {
        if (spf[i] == 0) {
            spf[i] = i;
            primes.push_back(i);
            mu[i] = -1;
            omega[i] = 1;
        }
        for (int p : primes) {
            long long v = (long long)i * p;
            if (v > MAXN) break;
            spf[v] = p;
            if (p == spf[i]) {
                mu[v] = 0;
                omega[v] = omega[i];
                break;
            } else {
                mu[v] = -mu[i];
                omega[v] = omega[i] + 1;
            }
        }
    }
    double t1 = omp_get_wtime();
    std::cout << "Sieve up to 2^24 (" << MAXN << ") done in " << std::fixed << std::setprecision(2)
              << (t1 - t0) << "s; #primes=" << primes.size() << "\n\n";

    std::vector<std::pair<std::string, int>> targets = {
        {"2^14", 1 << 14}, {"2^16", 1 << 16}, {"2^18", 1 << 18},
        {"2^20", 1 << 20}, {"2^22", 1 << 22}, {"2^24", 1 << 24},
        {"P#6(30030)", 30030}, {"P#7(510510)", 510510}, {"P#8(9699690)", 9699690}
    };

    std::cout << "=== (1) Signed k-Fold Goldbach-Titchmarsh: R_k = S_k/U_k, scaled by (ln N)^{k/2} ===\n";
    std::cout << std::setw(14) << "Target" << " | "
              << std::setw(10) << "R1*L^0.5" << " "
              << std::setw(10) << "R2*L^1.0" << " "
              << std::setw(10) << "R3*L^1.5" << " "
              << std::setw(10) << "R4*L^2.0" << " | "
              << std::setw(10) << "Ford_dens" << " "
              << std::setw(11) << "Ford_R*L" << " | "
              << std::setw(10) << "Selb_R2" << "\n";
    std::cout << std::string(106, '-') << "\n";

    for (auto &[name, N] : targets) {
        double L = std::log((double)N);
        int lo = (int)std::ceil(std::sqrt((double)N));
        int hi = (int)std::floor(2.0 * std::sqrt((double)N));

        double s1=0, u1=0, s2=0, u2=0, s3=0, u3=0, s4=0, u4=0;
        double s_ford=0, u_ford=0;
        int npr = (int)(std::lower_bound(primes.begin(), primes.end(), N) - primes.begin());

        #pragma omp parallel for reduction(+:s1,u1,s2,u2,s3,u3,s4,u4,s_ford,u_ford) schedule(static)
        for (int idx = 0; idx < npr; ++idx) {
            int p = primes[idx];
            int r = N - p;
            int8_t m = mu[r];
            if (m == 0) continue;
            int w = omega[r];
            double t1v = 1.0;
            double t2v = (double)(1ULL << w);
            double t3v = std::pow(3.0, w);
            double t4v = (double)(1ULL << (2 * w));
            s1 += m * t1v; u1 += t1v;
            s2 += m * t2v; u2 += t2v;
            s3 += m * t3v; u3 += t3v;
            s4 += m * t4v; u4 += t4v;

            int pfac[10];
            int cnt = 0, tmp = r;
            while (tmp > 1) {
                int q = spf[tmp];
                pfac[cnt++] = q;
                tmp /= q;
            }
            int divs[256];
            int nd = 1;
            divs[0] = 1;
            bool hit = false;
            for (int j = 0; j < cnt && !hit; ++j) {
                int q = pfac[j];
                int cur_nd = nd;
                for (int k = 0; k < cur_nd; ++k) {
                    long long nv = (long long)divs[k] * q;
                    if (nv >= lo && nv <= hi) { hit = true; break; }
                    if (nv < lo) divs[nd++] = (int)nv;
                }
            }
            if (hit) {
                u_ford += 1.0;
                s_ford += m;
            }
        }
        double r1 = s1 / u1, r2 = s2 / u2, r3 = s3 / u3, r4 = s4 / u4;
        double ford_dens = u_ford / (double)npr;
        double ford_r = s_ford / (double)npr;
        double selb_r2 = (s2 + u2) / u2;

        std::cout << std::setw(14) << name << " | "
                  << std::setw(10) << std::setprecision(4) << r1 * std::pow(L, 0.5) << " "
                  << std::setw(10) << r2 * std::pow(L, 1.0) << " "
                  << std::setw(10) << r3 * std::pow(L, 1.5) << " "
                  << std::setw(10) << r4 * std::pow(L, 2.0) << " | "
                  << std::setw(10) << ford_dens << " "
                  << std::setw(11) << ford_r * L << " | "
                  << std::setw(10) << selb_r2 << "\n";
    }
    std::cout << "\nTotal runtime: " << std::setprecision(2) << (omp_get_wtime() - t0) << "s\n";
    return 0;
}
