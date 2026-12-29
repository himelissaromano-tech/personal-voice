#!/bin/bash
# Local replacement for .github/workflows/personal-voice-checks.yml ("personal-voice checks").
# GitHub Actions checks don't run because Melissa set her Actions budget to zero, so run this on the
# Mac mini before merging. Read-only: no secrets, no build signing, no release.
#
# Mirrors:
#   Import files match generate_config.py   python3 PersonalVoice/generate_config.py --check
#   Regression tests                        swift test
set -u
cd "$(dirname "$0")/.."
FAILED=()
step() { local name="$1"; shift; echo "=== $name"; if "$@"; then echo "--- PASS $name"; else echo "--- FAIL $name"; FAILED+=("$name"); fi; }
step "Import files match generate_config.py" python3 PersonalVoice/generate_config.py --check
step "Regression tests" swift test
echo
if [ ${#FAILED[@]} -eq 0 ]; then echo "LOCAL CI: PASS"; exit 0; fi
echo "LOCAL CI: FAIL (${FAILED[*]})"; exit 1
