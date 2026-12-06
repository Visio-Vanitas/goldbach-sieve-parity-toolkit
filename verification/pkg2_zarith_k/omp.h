#pragma once
// Serial portability shim. OpenMP pragmas are ignored by the serial compiler.
#include <chrono>
inline double omp_get_wtime() {
    using clock = std::chrono::steady_clock;
    return std::chrono::duration<double>(clock::now().time_since_epoch()).count();
}
