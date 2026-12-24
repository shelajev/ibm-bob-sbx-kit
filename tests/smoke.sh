#!/bin/sh
# Run with sbx exec NAME sh tests/smoke.sh from a mounted checkout.
set -eu

test "$(id -u)" != 0
test "${BOB_API_KEY:-}" = sbx-ibm-bob-placeholder
test "$(node --version)" = v24.24.0
test "$(bob --version | head -n 1)" = 2.1.0
command -v rg
bob chat --help | grep -F -- '--workspace'
bob run --help | grep -F -- '--max-turns'
bob run --help | grep -F -- '--team-id'
