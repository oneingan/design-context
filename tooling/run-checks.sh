#!/usr/bin/env bash
set -euo pipefail

CDPATH= cd -- "$(dirname -- "$0")/.."
source ./tooling/require-tools.bash
require_tools repository yq rg python3

./tooling/check-doc-budgets.sh
./tooling/validate-manifests.sh
./tooling/check-map-manifest-coverage.sh
./tooling/check-internal-links.sh
./tooling/check-core-pack.sh
./tooling/test-core-pack-includes.sh
./tooling/check-source-ingestion.sh
