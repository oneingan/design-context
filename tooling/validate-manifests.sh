#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools manifest yq

while IFS= read -r -d '' file; do
  yq . "$file" >/dev/null
  echo "OK  $file"
done < <(find context -type f -name '*manifest.yaml' -print0 | sort -z)
