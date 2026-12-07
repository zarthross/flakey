#!/usr/bin/env bash
# Invoked by Renovate's postUpgradeTasks (see .github/renovate.jsonc) as the
# last step after every update, so whatever the earlier tasks (or Renovate
# itself) touched ends up formatted. Same environment as renovate-generate.sh.
# Works from any package working directory by moving to the repo root first.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."

nix \
  --accept-flake-config \
  --quiet --quiet \
  fmt
