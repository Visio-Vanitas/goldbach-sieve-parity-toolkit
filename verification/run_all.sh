#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE

echo "=== [Package 1] Smooth-Moving Hecke-Squaring, D^+(7/12), Zero-z0 Chen Sieve & Parity LP ==="
(
  cd pkg1_sieve_hecke
  for src in parity_lp_oracle.py verify_hecke_shift_records.py verify_primorial_divisor_squaring.py verify_dplus_7_12_and_wchen.py; do
    echo "RUN pkg1/$src"
    python3 -u "$src"
    echo "PASS pkg1/$src"
  done
)

echo "=== [Package 2] Operation Z-ARITH-K (Python + C++20 Diagnostics) ==="
(
  cd pkg2_zarith_k
  mkdir -p bin/tmp
  export TMPDIR="$PWD/bin/tmp"
  for src in verify_identities_and_sieve.py verify_theorems_and_ford_trap.py verify_redteam_5subtheories.py; do
    echo "RUN pkg2/$src"
    python3 -u "$src"
    echo "PASS pkg2/$src"
  done
  for src in verify_large_scale.cpp verify_thmA_prime_rough_chowla.cpp verify_thm1B_2B_2C.cpp recon1b_titchmarsh_ford.cpp; do
    exe="bin/${src%.cpp}"
    echo "COMPILE pkg2/$src"
    clang++ -O3 -std=c++20 -Wno-unknown-pragmas -I . "$src" -o "$exe"
    echo "RUN pkg2/$exe"
    "$exe"
    echo "PASS pkg2/$src"
  done
)

echo "=== [Package 3] Single-N Type-I Clearance & Capacity Obstructions ==="
(
  cd pkg3_typeI_and_obstructions
  for src in verify_z9_typeI_clearance.py verify_w18_hb3_typeI.py verify_w20_u4_capacity.py; do
    echo "RUN pkg3/$src"
    python3 -u "$src"
    echo "PASS pkg3/$src"
  done
)

echo "SUMMARY: ALL 14 numerical/certificate verification programs PASS."
