# Tooling

## Local validation

From the repository root, run the same lightweight checks as CI:

```bash
nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh
```

If `yq`, `rg`, and `python3` are already on `PATH`, run `./tooling/run-checks.sh` directly.

## Individual checks

| What it checks | Command from the repository root |
|---|---|
| Document size budgets (looser for research notes; exceeding a limit prints `WARN` and fails the check) | `./tooling/check-doc-budgets.sh` |
| YAML manifest syntax | `nix shell nixpkgs#yq -c ./tooling/validate-manifests.sh` |
| Map and manifest coverage of canonical docs | `nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/check-map-manifest-coverage.sh` |
| Internal Markdown links and heading anchors | `nix shell nixpkgs#python3 -c ./tooling/check-internal-links.sh` |
| The core pack in the preferred `docs/vendor/design-context/` layout | `nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/check-core-pack.sh` |
| Regression cases for reordered, missing, and unexpected pack entries | `nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/test-core-pack-includes.sh` |
| Boundaries for ignored source inputs and source-only research | `nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/check-source-ingestion.sh` |

The [tooling evaluation](tooling-evaluation.md) explains why export automation is deferred until the corpus stabilizes and why CI avoids optional cache steps that add warning noise without enough payoff.
