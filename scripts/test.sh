#!/usr/bin/env bash
#
# Runs the root app's tests.
# Usage: scripts/test.sh [--concurrency N] [--no-bundle] [-- <flutter test args>] [paths...]
#
# With no paths the whole suite runs bundled: tool/test_shard.dart groups the
# test files into one generated entrypoint per worker, so a `flutter_tester`
# starts once per bundle instead of once per file. With paths, or with
# --no-bundle, the files run one process each, as plain `flutter test` does.
#
# One file that does not compile fails every test in its bundle. Rerun with
# --no-bundle to see which tests still pass.
#
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# Above this, more workers stop paying for themselves: each one is a
# flutter_tester holding a few hundred MB, next to a compiler of several GB.
MAX_CONCURRENCY=8

cores="$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)"
concurrency="${CC_TEST_CONCURRENCY:-$((cores / 2))}"
bundle=1
extra=()
paths=()
while [ $# -gt 0 ]; do
  case "$1" in
    --concurrency) concurrency="${2:?--concurrency needs a value}"; shift 2 ;;
    --concurrency=*) concurrency="${1#--concurrency=}"; shift ;;
    --no-bundle) bundle=0; shift ;;
    -h|--help) sed -n '2,14p' "$0"; exit 0 ;;
    --) shift; while [ $# -gt 0 ] && [[ "$1" == -* ]]; do extra+=("$1"); shift; done ;;
    *) paths+=("$1"); shift ;;
  esac
done

# The worker count has one door, so the ceiling below cannot be passed around.
for arg in ${extra[@]+"${extra[@]}"}; do
  case "$arg" in
    -j*|--concurrency*)
      echo "test.sh: set the worker count with --concurrency before the --" >&2
      exit 64 ;;
  esac
done

case "$concurrency" in
  ''|*[!0-9]*) echo "test.sh: --concurrency must be a number" >&2; exit 64 ;;
esac
[ "$concurrency" -ge 1 ] || concurrency=1
[ "$concurrency" -le "$MAX_CONCURRENCY" ] || concurrency="$MAX_CONCURRENCY"

flutter_cmd=(flutter)
dart_cmd=(dart)
if command -v fvm >/dev/null 2>&1; then
  flutter_cmd=(fvm flutter)
  dart_cmd=(fvm dart)
fi

if [ "${#paths[@]}" -gt 0 ] || [ "$bundle" -eq 0 ]; then
  exec "${flutter_cmd[@]}" test "--concurrency=$concurrency" ${extra[@]+"${extra[@]}"} ${paths[@]+"${paths[@]}"}
fi

bundle_dir=test/.bundles
list="$(mktemp)"
trap 'rm -rf -- "$bundle_dir" "$list"' EXIT

# Plain `dart <script>`, not `dart run`: the tool only needs dart:io, and
# `dart run` would build the native-asset hooks first.
"${dart_cmd[@]}" tool/test_shard.dart --index 0 --total 1 --output "$list" \
  --bundles "$concurrency" --bundle-dir "$bundle_dir"

targets=()
while IFS= read -r line; do
  [ -n "$line" ] && targets+=("$line")
done < "$list"

"${flutter_cmd[@]}" test "--concurrency=$concurrency" ${extra[@]+"${extra[@]}"} "${targets[@]}"
