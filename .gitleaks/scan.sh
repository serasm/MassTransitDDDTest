#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

for f in .gitleaks/base.toml .gitleaks/rules/*.toml; do
  cat "$f"
  echo
done > .gitleaks/merged.toml

docker run --rm -v "$PWD:/repo" ghcr.io/gitleaks/gitleaks:v8.24.3 \
  git /repo -c /repo/.gitleaks/merged.toml --redact -v