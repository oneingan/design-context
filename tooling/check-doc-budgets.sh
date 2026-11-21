#!/usr/bin/env bash
set -euo pipefail

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

root_max=200
map_max=150
leaf_max=220
research_max=350
exit_code=0

check_file() {
  local file="$1"
  local budget="$2"
  local lines
  lines=$(wc -l < "$file" | tr -d ' ')
  if [ "$lines" -gt "$budget" ]; then
    echo "WARN $file ($lines lines > budget $budget)"
    exit_code=1
  else
    echo "OK   $file ($lines/$budget)"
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
