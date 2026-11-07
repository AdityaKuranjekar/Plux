#!/usr/bin/env bash
# Keeps this repo free of the leads' earlier private product draft until the team writes its own.
# The denylist lives in gitignored .bias-local (line 1: terms regex, line 2: allowlist regex), so the
# words themselves don't hint at the draft. Without it the check is skipped. docs/PS.md is exempt.
# Once the team agrees a concept, drop its word from .bias-local.
set -uo pipefail
cd "$(dirname "$0")/.."
[[ -f .bias-local ]] || { echo "bias check skipped: no .bias-local (the PS leads hold it)"; exit 0; }
TERMS=$(grep -v '^#' .bias-local | sed -n 1p)
ALLOW=$(grep -v '^#' .bias-local | sed -n 2p)
hits=$(grep -rnIE "$TERMS" --exclude-dir=.git --exclude=PS.md --exclude=bias-check.sh --exclude=.bias-local . | grep -vE "${ALLOW:-^$}" || true)
if [[ -n "$hits" ]]; then echo "$hits"; echo "bias check FAILED: $(wc -l <<<"$hits" | tr -d ' ') hit(s)"; exit 1; fi
echo "bias check ok"
