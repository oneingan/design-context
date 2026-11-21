#!/usr/bin/env bash
set -euo pipefail

missing=0
for cmd in yq rg; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "error: $cmd is required on PATH for core pack validation" >&2
    missing=1
  fi
done
if [ "$missing" -ne 0 ]; then
  echo "hint: nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/check-core-pack.sh" >&2
  exit 1
fi

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo_root"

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

preferred_location=docs/vendor/design-context
for file in README.md VENDORING.md docs/adr/0005-core-context-pack-and-vendoring-boundary.md context/manifests/project-manifest.yaml; do
  if grep -Fq -- "$preferred_location" "$file"; then
    echo "OK   $file mentions: $preferred_location"
  else
    echo "FAIL $file does not mention: $preferred_location" >&2
    fail=1
  fi
done

# The default core pack should not rely on source-only maintenance material.
# These references are allowed only where the vendoring boundary itself explains exclusions.
source_only_pattern='(^|[^[:alnum:]_./-])(tooling/|CONTRIBUTING\.md|vision\.md|docs/research/|docs/repository-plan\.md|docs/publication-and-maintenance\.md)'
while IFS=: read -r file line rest; do
  case "$file" in
    VENDORING.md|docs/adr/0005-core-context-pack-and-vendoring-boundary.md|context/manifests/project-manifest.yaml)
      ;;
    *)
      echo "FAIL source-only reference in core doc: $file:$line:$rest" >&2
      fail=1
      ;;
  esac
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
