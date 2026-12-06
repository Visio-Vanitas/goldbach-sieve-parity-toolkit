#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../lean"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
mkdir -p .lake/tmp
export TMPDIR="$PWD/.lake/tmp"

TIMEOUT_BIN="timeout"
if ! command -v "$TIMEOUT_BIN" >/dev/null 2>&1; then
  TIMEOUT_BIN="gtimeout"
fi

echo "Lean build (goldbach-sieve-parity-toolkit); sequential local modules."
"$TIMEOUT_BIN" 600 lake --version

python3 ../verification/local_modules.py --pending > .lake/local_modules.list
while IFS= read -r module; do
  [[ -n "$module" ]] || continue
  echo "BUILD $module"
  "$TIMEOUT_BIN" 600 lake --no-cache --wfail build "+$module"
done < .lake/local_modules.list

echo "COMMAND: lake --no-cache --wfail build Toolkit"
"$TIMEOUT_BIN" 600 lake --no-cache --wfail build Toolkit
echo "COMMAND: lake --no-cache --wfail build AxiomsAudit"
"$TIMEOUT_BIN" 600 lake --no-cache --wfail build AxiomsAudit
echo "COMMAND: lake env lean AxiomsAudit.lean"
"$TIMEOUT_BIN" 600 lake env lean AxiomsAudit.lean
echo "SUMMARY: Lean builds and axiom audit PASS."
