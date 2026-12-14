#!/usr/bin/env bash
#
# Checks the repository's import boundaries: the rules in
# .dependency-cruiser.json, minus .dependency-cruiser-known-violations.json.
#
# Usage: scripts/dependency_cruiser.sh [dependency-cruiser options]
#
#   scripts/dependency_cruiser.sh
#       The check CI runs. Fails on a new violation, on a known violation that
#       no longer occurs and on a rule whose `from` matches no file.
#   scripts/dependency_cruiser.sh --baseline --baseline-mode shrink-only
#       Drops fixed entries from the known violations. Never adds one.
#   scripts/dependency_cruiser.sh --no-ignore-known -T err .
#       Lists every violation, the known ones included.
#   scripts/dependency_cruiser.sh --help
#
# Builds packages/dependency-cruiser on first use and whenever its source is
# newer than the binary. DEPENDENCY_CRUISER_BIN names a prebuilt binary to use
# instead (CI caches one).
#
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

crate=packages/dependency-cruiser
bin="${DEPENDENCY_CRUISER_BIN:-}"
if [ -z "$bin" ]; then
  export CARGO_TARGET_DIR="$REPO_ROOT/build/cargo/dependency-cruiser"
  bin="$CARGO_TARGET_DIR/release/dependency-cruiser"
  case "$(uname -s)" in MINGW* | MSYS* | CYGWIN*) bin="$bin.exe" ;; esac
  if [ ! -x "$bin" ] ||
    [ -n "$(find "$crate/src" "$crate/Cargo.toml" "$crate/Cargo.lock" -newer "$bin" -print -quit)" ]; then
    command -v cargo >/dev/null || {
      echo "dependency_cruiser.sh: cargo is not on PATH (install Rust: https://rustup.rs)" >&2
      exit 2
    }
    cargo build --release --locked --quiet --manifest-path "$crate/Cargo.toml"
  fi
fi

if [ $# -eq 0 ]; then
  output=err-long
  [ "${GITHUB_ACTIONS:-}" = "true" ] && output=github
  set -- --ignore-known --output-type "$output" .
fi
exec "$bin" "$@"
