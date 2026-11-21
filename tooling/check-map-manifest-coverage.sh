#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools 'map/manifest coverage' yq rg

fail=0
project_manifest="context/manifests/project-manifest.yaml"

fail_msg() {
  echo "FAIL $*" >&2
  fail=1
}

require_path() {
  local path="$1"
  local label="$2"
  # Optional paths from yq can be empty or the literal "null".
  if [ -n "$path" ] && [ "$path" != "null" ] && [ ! -e "$path" ]; then
    fail_msg "$label references missing path: $path"
  fi
}

if [ ! -f "$project_manifest" ]; then
  fail_msg "missing project manifest: $project_manifest"
  exit 1
fi

project_docs=$(yq -r '.canonical_documents[]?.path' "$project_manifest" | sort -u)

# Project areas should expose existing paths, maps, and manifests.
if ! project_areas=$(yq -r '.areas[]? | [.path, (.map // ""), (.manifest // "")] | @tsv' "$project_manifest"); then
  fail_msg "cannot read areas from $project_manifest"
  exit 1
fi
while IFS=$'\t' read -r area_path map manifest; do
  require_path "$area_path" "project area"
  require_path "$map" "project area map"
  require_path "$manifest" "project area manifest"
  if [ -n "$map" ] && [ "$map" != "null" ] && ! rg -F "$map" context/00-map.md >/dev/null; then
    fail_msg "context/00-map.md does not mention area map: $map"
  fi
done <<< "$project_areas"

# Project-level canonical paths should exist.
while IFS= read -r path; do
  require_path "$path" "project canonical_documents"
done <<< "$project_docs"

# Area manifests should point at existing maps, entries, and next reads.
while IFS= read -r -d '' manifest; do
  map=$(yq -r '.map // ""' "$manifest")
  require_path "$map" "$manifest map"

  while IFS= read -r path; do
    [ -z "$path" ] && continue
    require_path "$path" "$manifest entry"

    if ! grep -Fqx -- "$path" <<< "$project_docs"; then
      fail_msg "$manifest entry is missing from project canonical_documents: $path"
    fi

    if [ -n "$map" ] && [ "$map" != "null" ] && [ -f "$map" ]; then
      base=$(basename "$path")
      if ! rg -n --fixed-strings "$path" "$map" >/dev/null && ! rg -n --fixed-strings "$base" "$map" >/dev/null; then
        fail_msg "$map does not mention manifest entry: $path"
      fi
    fi
  done < <(yq -r '.entries[]?.path' "$manifest")

  while IFS= read -r next; do
    require_path "$next" "$manifest next_reads"
  done < <(yq -r '.entries[]?.next_reads[]?' "$manifest")
done < <(find context/manifests -maxdepth 1 -type f -name '*-manifest.yaml' ! -name 'project-manifest.yaml' -print0 | sort -z)

# Every canonical context leaf should be represented by its area manifest.
for area in principles patterns glossary playbooks review; do
  area_manifest="context/manifests/${area}-manifest.yaml"
  if [ ! -f "$area_manifest" ]; then
    fail_msg "missing area manifest for context/$area: $area_manifest"
    continue
  fi
  area_entries=$(yq -r '.entries[]?.path' "$area_manifest")
  while IFS= read -r -d '' file; do
    if ! grep -Fqx -- "$file" <<< "$area_entries"; then
      fail_msg "canonical context leaf is not listed in $area_manifest: $file"
    fi
  done < <(find "context/$area" -maxdepth 1 -type f -name '*.md' ! -name '00-map.md' ! -name 'README.md' -print0 | sort -z)
done

if [ "$fail" -ne 0 ]; then
  exit "$fail"
fi

echo "OK   map/manifest coverage validates"
