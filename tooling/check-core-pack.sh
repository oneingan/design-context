#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools 'core pack' yq rg

fail=0

root_files=(LICENSE README.md AGENTS.md VENDORING.md)
for path in "${root_files[@]}" context docs/adr; do
  if [ -e "$path" ]; then
    echo "OK   core path exists: $path"
  else
    echo "FAIL missing core path: $path" >&2
    fail=1
  fi
done

project_manifest=context/manifests/project-manifest.yaml
required_includes=$(printf '%s\n' "${root_files[@]}" 'context/**' 'docs/adr/**')
if ! include_errors=$(yq -er --arg required "$required_includes" '
  ($required | split("\n")) as $expected
  | .consumption.default_pack.include | (arrays // error("expected an include list"))
  | [(($expected - .)[] | "is missing: \(.)"),
     ((. - $expected)[] | "unexpected entry: \(tojson)")]
  | join("; ")
' "$project_manifest"); then
  echo "FAIL $project_manifest: consumption.default_pack.include must be a readable list" >&2
  fail=1
elif [ -n "$include_errors" ]; then
  echo "FAIL $project_manifest: consumption.default_pack.include $include_errors" >&2
  fail=1
fi

preferred_location=docs/vendor/design-context
boundary_docs=(
  VENDORING.md
  docs/adr/0005-core-context-pack-and-vendoring-boundary.md
  "$project_manifest"
)
for file in README.md "${boundary_docs[@]}"; do
  if grep -Fq -- "$preferred_location" "$file"; then
    echo "OK   $file mentions: $preferred_location"
  else
    echo "FAIL $file does not mention: $preferred_location" >&2
    fail=1
  fi
done

# Only the boundary documents may refer to source-only maintenance material.
source_only_pattern='(^|[^[:alnum:]_./-])(tooling/|CONTRIBUTING\.md|vision\.md|docs/research/|docs/repository-plan\.md|docs/publication-and-maintenance\.md)'
while IFS=: read -r file line rest; do
  for doc in "${boundary_docs[@]}"; do
    if [[ $file == "$doc" ]]; then
      continue 2  # Skip this match.
    fi
  done
  echo "FAIL source-only reference in core doc: $file:$line:$rest" >&2
  fail=1
done < <(rg -n "$source_only_pattern" README.md AGENTS.md VENDORING.md context docs/adr -g '*.md' -g '*.yaml' || true)

# Build the preferred consumer layout in a temp directory and verify that the copied
# pack remains internally navigable.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pack="$tmp/consumer-repo/$preferred_location"
mkdir -p "$pack/docs"
cp "${root_files[@]}" "$pack/"
cp -a context "$pack/context"
cp -a docs/adr "$pack/docs/adr"

(
  cd "$pack"
  for manifest in context/manifests/*-manifest.yaml; do
    if ! paths=$(yq -r '.. | select(has("path")?) | .path' "$manifest"); then
      echo "FAIL cannot read copied pack manifest: $manifest" >&2
      fail=1
      continue
    fi
    while IFS= read -r path; do
      if [ -n "$path" ] && [ ! -e "$path" ]; then
        echo "FAIL copied pack manifest references missing path: $manifest -> $path" >&2
        fail=1
      fi
    done <<< "$paths"
  done
  # This status includes failures inherited from the source checks above.
  exit "$fail"
) || exit 1

echo "OK   core pack validates in $preferred_location/ layout"
