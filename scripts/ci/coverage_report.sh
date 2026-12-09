#!/usr/bin/env bash
#
# CI coverage report helper.
# Usage: scripts/ci/coverage_report.sh [out_dir] [selection]
#        scripts/ci/coverage_report.sh --total <lcov_dir>
#
# selection picks what one job measures, so coverage.yml can spread the
# suites over several jobs (one job no longer fits its time limit):
#   all            every package, every app and the root app (the default)
#   root           the root app only
#   rest           every package and app that has no job of its own
#   <package dir>  that package only, e.g. packages/cc_infra
#
# --total measures nothing: it adds up the lcov files those jobs uploaded.
#
set -uo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/../.." || exit 1

# The packages coverage.yml gives a job of their own; `rest` leaves them out.
own_job=(packages/cc_infra packages/cc_server_core)

total_only=0
if [ "${1:-}" = "--total" ]; then
  total_only=1
  shift
fi
out_dir="${1:-build/coverage}"
selection="${2:-all}"
mkdir -p "$out_dir"

# Whether $1 (a package dir, or `.` for the root app) is in the selection.
selected() {
  case "$selection" in
    all) return 0 ;;
    root) [ "$1" = "." ] ;;
    rest)
      [ "$1" = "." ] && return 1
      local own
      for own in "${own_job[@]}"; do
        [ "$1" = "$own" ] && return 1
      done
      return 0
      ;;
    *) [ "$1" = "${selection%/}" ] ;;
  esac
}

# The file name a package's lcov is uploaded under.
lcov_name() {
  echo "$1" | tr '/ ()' '____'
}

have_format_coverage=0
if command -v format_coverage >/dev/null 2>&1; then
  have_format_coverage=1
fi

# `lines found` / `lines hit` out of an lcov file, as "hit found".
lcov_totals() {
  awk -F: '
    /^LF:/ { found += $2 }
    /^LH:/ { hit   += $2 }
    END    { printf "%d %d\n", hit + 0, found + 0 }
  ' "$1"
}

rows=()
total_hit=0
total_found=0

for dir in packages/*/ apps/*/ .; do
  pkg="${dir%/}"
  [ "$pkg" = "." ] && pkg="(root app)"
  src="${dir%/}"
  [ -d "$src/test" ] || continue
  [ -f "$src/pubspec.yaml" ] || continue

  if [ "$total_only" = 1 ]; then
    # Not measured here: read what the measuring job uploaded.
    lcov="$out_dir/$(lcov_name "$pkg").lcov"
    if [ ! -f "$lcov" ]; then
      rows+=("$pkg|—|no coverage produced")
      continue
    fi
    read -r hit found <<<"$(lcov_totals "$lcov")"
    if [ "$found" -eq 0 ]; then
      rows+=("$pkg|—|no instrumented lines")
      continue
    fi
    pct=$(awk -v h="$hit" -v f="$found" 'BEGIN { printf "%.1f", (h * 100.0) / f }')
    total_hit=$((total_hit + hit))
    total_found=$((total_found + found))
    rows+=("$pkg|${pct}%|$hit / $found lines")
    continue
  fi
  selected "$src" || continue

  if sed 's/#.*//' "$src/pubspec.yaml" | grep -qE '^[[:space:]]+flutter_test:'; then
    kind=flutter
  else
    kind=dart
  fi

  echo "::group::coverage $pkg ($kind)"
  lcov="$src/coverage/lcov.info"
  rm -f "$lcov"

  if [ "$kind" = flutter ]; then
    (cd "$src" && flutter test --concurrency=2 --coverage) || true
  else
    (cd "$src" && dart test --concurrency=2 --coverage=coverage) || true
    if [ "$have_format_coverage" = 1 ] && [ -d "$src/coverage" ]; then
      (cd "$src" && format_coverage \
        --lcov --in=coverage --out=coverage/lcov.info \
        --report-on=lib --packages=.dart_tool/package_config.json) || true
    fi
  fi
  echo "::endgroup::"

  if [ ! -f "$lcov" ]; then
    rows+=("$pkg|—|no coverage produced")
    continue
  fi
  read -r hit found <<<"$(lcov_totals "$lcov")"
  cp "$lcov" "$out_dir/$(lcov_name "$pkg").lcov"
  if [ "$found" -eq 0 ]; then
    rows+=("$pkg|—|no instrumented lines")
    continue
  fi
  pct=$(awk -v h="$hit" -v f="$found" 'BEGIN { printf "%.1f", (h * 100.0) / f }')
  total_hit=$((total_hit + hit))
  total_found=$((total_found + found))
  rows+=("$pkg|${pct}%|$hit / $found lines")
done

if [ "${#rows[@]}" -eq 0 ]; then
  echo "Nothing to measure for selection '$selection'." >&2
  exit 1
fi

if [ "$total_only" = 1 ] || [ "$selection" = all ]; then
  title="Line coverage"
  total_label="Workspace total"
else
  title="Line coverage ($selection)"
  total_label="Total of this job"
fi

summary="${GITHUB_STEP_SUMMARY:-/dev/stdout}"
{
  echo "## $title"
  echo
  echo "Informational only — nothing here gates a merge."
  echo
  echo "| Package | Coverage | Lines |"
  echo "| --- | ---: | ---: |"
  for row in "${rows[@]}"; do
    IFS='|' read -r a b c <<<"$row"
    echo "| \`$a\` | $b | $c |"
  done
  if [ "$total_found" -gt 0 ]; then
    overall=$(awk -v h="$total_hit" -v f="$total_found" \
      'BEGIN { printf "%.1f", (h * 100.0) / f }')
    echo
    echo "**$total_label: ${overall}%** ($total_hit / $total_found lines)"
  fi
} >>"$summary"

[ "$total_only" = 1 ] || echo "Wrote lcov files to $out_dir"
