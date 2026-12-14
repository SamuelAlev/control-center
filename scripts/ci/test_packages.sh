#!/usr/bin/env bash
#
# Run package test suites with capped concurrency, in CI and locally.
# Usage: scripts/ci/test_packages.sh <dart|flutter> [all|rest|<package dir>] [<index>/<total>]
#
# Workers per suite: CC_TEST_CONCURRENCY, else half the cores, never under 2
# or over 8 (the ceiling scripts/test.sh and the PreToolUse hook use). A CI
# runner's four cores give 2; a developer machine usually gets 8.
#
# The shard picks which packages of that kind run:
#   all (default)  every package
#   <package dir>  one of the packages in own_job below, alone
#   rest           every package NOT in own_job, so a new package always runs
#
# <index>/<total> (0/2, 1/2, ...) runs one share of a single package's test
# files, so a long suite can be several CI jobs. Files are dealt out in sorted
# order, one to each share in turn; every file is in exactly one share.
#
set -uo pipefail

kind="${1:?usage: test_packages.sh <dart|flutter> [all|rest|<package dir>] [<index>/<total>]}"
shard="${2:-all}"
part="${3:-}"
case "$kind" in
dart | flutter) ;;
*)
  echo "unknown runner kind: $kind" >&2
  exit 64
  ;;
esac

# Suites slow enough to get a CI job each (about 4 min apiece on Linux, as
# long as every other dart package together). ci.yml lists the same dirs.
own_job=(packages/cc_infra packages/cc_server_core)

in_own_job() {
  local candidate
  for candidate in "${own_job[@]}"; do
    [ "$candidate" = "$1" ] && return 0
  done
  return 1
}

case "$shard" in
all | rest) ;;
*)
  if ! in_own_job "$shard"; then
    echo "unknown shard: $shard (expected all, rest or one of: ${own_job[*]})" >&2
    exit 64
  fi
  ;;
esac

part_index=0
part_total=1
if [ -n "$part" ]; then
  if ! [[ "$part" =~ ^[0-9]+/[0-9]+$ ]]; then
    echo "bad share: $part (expected <index>/<total>, such as 0/2)" >&2
    exit 64
  fi
  part_index="${part%/*}"
  part_total="${part#*/}"
  if [ "$part_total" -lt 1 ] || [ "$part_index" -ge "$part_total" ]; then
    echo "bad share: $part (index runs from 0 to total - 1)" >&2
    exit 64
  fi
  case "$shard" in
  all | rest)
    echo "a share needs one package, not '$shard'" >&2
    exit 64
    ;;
  esac
fi

# The repo root, so the script works from anywhere.
cd "$(dirname "${BASH_SOURCE[0]}")/../.." || exit 1

# Git Bash on windows-latest otherwise hands Flutter GNU tar, which treats
# C:\ as a remote host when unpacking SDK zips. No-op on Linux/macOS.
# shellcheck source=prefer_windows_tar.sh
. "$(dirname "${BASH_SOURCE[0]}")/prefer_windows_tar.sh"

MAX_CONCURRENCY=8
cores="$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 4)"
concurrency="${CC_TEST_CONCURRENCY:-$((cores / 2))}"
case "$concurrency" in
'' | *[!0-9]*)
  echo "CC_TEST_CONCURRENCY must be a number" >&2
  exit 64
  ;;
esac
[ "$concurrency" -ge 2 ] || concurrency=2
[ "$concurrency" -le "$MAX_CONCURRENCY" ] || concurrency="$MAX_CONCURRENCY"

# The pinned SDK where the checkout uses fvm; CI has it on PATH already.
runner=("$kind")
if [ -f .fvmrc ] && command -v fvm >/dev/null 2>&1; then
  runner=(fvm "$kind")
fi

# The code mode suites fail without a real runner. CI names one; locally the
# one build_codemode.sh leaves in the repo's cargo output is used when present.
local_runner="$PWD/build/cargo/codemode/release/cc_codemode"
if [ -z "${CC_CODEMODE_RUNNER:-}" ] && [ -x "$local_runner" ]; then
  export CC_CODEMODE_RUNNER="$local_runner"
  echo "CC_CODEMODE_RUNNER not set, using $local_runner"
fi

failed=()
ran=0
for dir in packages/*/ apps/*/; do
  pkg="${dir%/}"
  [ -d "$pkg/test" ] || continue
  [ -f "$pkg/pubspec.yaml" ] || continue
  if sed 's/#.*//' "$pkg/pubspec.yaml" | grep -qE '^[[:space:]]+flutter_test:'; then
    pkg_kind=flutter
  else
    pkg_kind=dart
  fi
  [ "$pkg_kind" = "$kind" ] || continue
  case "$shard" in
  all) ;;
  rest) in_own_job "$pkg" && continue ;;
  *) [ "$pkg" = "$shard" ] || continue ;;
  esac
  ran=$((ran + 1))
  # This job's share of the package's test files; all of them without one.
  files=()
  if [ "$part_total" -gt 1 ]; then
    n=0
    while IFS= read -r file; do
      [ $((n % part_total)) -eq "$part_index" ] && files+=("$file")
      n=$((n + 1))
    done < <(cd "$pkg" && find test -name '*_test.dart' -type f | LC_ALL=C sort)
    if [ ${#files[@]} -eq 0 ]; then
      echo "share $part of $pkg is empty: $n test files found" >&2
      exit 1
    fi
    echo "$pkg: share $part, ${#files[@]} of $n test files"
  fi
  echo "::group::$pkg"
  if (cd "$pkg" && "${runner[@]}" test "--concurrency=$concurrency" ${files[@]+"${files[@]}"}); then
    echo "PASS $pkg"
  else
    echo "FAIL $pkg"
    failed+=("$pkg")
  fi
  echo "::endgroup::"
done

# A discovery bug would otherwise pass as a silently empty green job.
if [ "$ran" -eq 0 ]; then
  echo "No $kind packages discovered for shard $shard — discovery is broken."
  exit 1
fi
echo "Ran $ran $kind package(s) (shard $shard)."
if [ ${#failed[@]} -gt 0 ]; then
  echo "Failed: ${failed[*]}"
  exit 1
fi
