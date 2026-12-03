#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools 'core pack regression' yq rg

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/docs" "$tmp/tooling"
cp -R LICENSE README.md AGENTS.md VENDORING.md context "$tmp/"
cp -R docs/adr "$tmp/docs/"
cp tooling/{check-core-pack.sh,require-tools.bash} "$tmp/tooling/"
manifest=context/manifests/project-manifest.yaml

check_case() {
  local name=$1 transform=$2 expected_status=$3 diagnostic=${4:-}
  local status=0 output
  # Generate each case from the untouched project manifest, not from the previous case.
  yq -y ".consumption.default_pack.include |= ($transform)" "$manifest" > "$tmp/$manifest"
  output=$("$tmp/tooling/check-core-pack.sh" 2>&1) || status=$?
  if (( status != expected_status )) || [[ $output != *"$diagnostic"* ]]; then
    printf 'FAIL %s: expected exit %s and text %q, got exit %s\n%s\n' \
      "$name" "$expected_status" "$diagnostic" "$status" "$output" >&2
    exit 1
  fi
  printf 'OK   %s\n' "$name"
}

check_case 'same entries in reverse order' 'reverse' 0
check_case 'missing LICENSE' 'map(select(. != "LICENSE"))' 1 'is missing: LICENSE'
check_case 'unexpected tooling/**' '. + ["tooling/**"]' 1 'unexpected entry: "tooling/**"'
