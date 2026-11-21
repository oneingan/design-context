#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."

root_max=200
map_max=150
leaf_max=220
research_max=350
exit_code=0

check_file() {
  local file=$1 budget=$2 lines
  lines=$(wc -l < "$file")
  if (( lines > budget )); then
    printf 'WARN %s (%d lines > budget %d)\n' "$file" "$lines" "$budget"
    exit_code=1
  else
    printf 'OK   %s (%d/%d)\n' "$file" "$lines" "$budget"
  fi
}

for file in README.md AGENTS.md VENDORING.md vision.md; do
  check_file "$file" "$root_max"
done

while IFS= read -r -d '' file; do
  check_file "$file" "$map_max"
done < <(find context -type f \( -name '00-map.md' -o -name 'README.md' \) -print0)

while IFS= read -r -d '' file; do
  case "$file" in
    docs/research/*) check_file "$file" "$research_max" ;;
    *) check_file "$file" "$leaf_max" ;;
  esac
done < <(find context docs -type f -name '*.md' ! -name 'README.md' ! -name '00-map.md' -print0)

exit "$exit_code"
