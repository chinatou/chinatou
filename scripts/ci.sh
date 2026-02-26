#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "[CI] Step 1/3: markdown existence check"
for f in README.md CONTRIBUTING.md docs/architecture.md; do
  if [[ ! -f "$f" ]]; then
    echo "[CI][ERROR] missing required file: $f"
    exit 1
  fi
done

echo "[CI] Step 2/3: shell syntax check"
bash -n scripts/ci.sh

echo "[CI] Step 3/3: placeholder project structure check"
for d in src tests docs scripts; do
  if [[ ! -d "$d" ]]; then
    echo "[CI][ERROR] missing required directory: $d"
    exit 1
  fi
done

echo "[CI] All checks passed."
