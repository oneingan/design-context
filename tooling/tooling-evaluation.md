# Tooling Evaluation

## Summary

- Lightweight validation is worth doing now.
- Heavy export automation should be deferred until the corpus stabilizes further.
- Retrieval helpers are useful, but should stay simple until real usage patterns emerge.
- Map/manifest coverage and internal links are useful computational sensors for this repo's own harnessability.
- Tooling must reduce maintenance cost, not create a parallel system that is harder than the docs themselves.

## Evaluation outcomes

### 1. Manifest validation

**Implemented:** [`validate-manifests.sh`](validate-manifests.sh)

Reason:
- manifests are central to retrieval
- broken YAML or drift between manifests is easy to introduce
- validation is cheap and high leverage

### 2. Markdown and document-size linting

**Implemented:** [`check-doc-budgets.sh`](check-doc-budgets.sh)

Reason:
- size budgets are part of the repo's context-window strategy
- a simple warning-oriented check is enough for early phases
- heavier markdown linting can wait until style conventions stabilize further

Budget stance:
- core, ADR, and process docs keep tight limits because they may be loaded during normal work
- `docs/research/**` has a looser limit because it is source-only and excluded from the default core pack

Deferred:
- full markdown style linting
- full link graph or retrieval-effectiveness enforcement
- duplicate-content detection

### 3. Core-pack boundary validation

**Implemented:** [`check-core-pack.sh`](check-core-pack.sh)

The [manual vendoring guide](../VENDORING.md#default-vendored-core-pack) defines what consumers copy and where. The project manifest's `consumption.default_pack.include` must contain all and only the core entries, in any order. The check also looks for references to source-only material and verifies that the manifest `path` entries resolve from the copied pack.

### 4. Source-ingestion boundary validation

**Implemented:** [`check-source-ingestion.sh`](check-source-ingestion.sh)

Reason:
- source EPUBs are ignored local inputs and should not leak into core docs by filename
- source-only research must remain outside the default core pack
- the new source-ingestion workflow should stay discoverable from related research notes

### 5. Map/manifest coverage validation

**Implemented:** [`check-map-manifest-coverage.sh`](check-map-manifest-coverage.sh)

Reason:
- maps and manifests are the primary retrieval interface
- broken coverage can make canonical docs hard to find even when YAML syntax is valid
- the check is cheap and produces deterministic feedback

### 6. Internal markdown link validation

**Implemented:** [`check-internal-links.sh`](check-internal-links.sh)

Reason:
- source-only and process docs can drift during refactors
- broken internal links are cheap to detect and easy for agents to fix
- heading-anchor checks reduce fragile documentation references

### 7. Retrieval helper scripts

**Decision:** partially defer.

Reason:
- retrieval is important, but the current map + manifest structure already does most of the work
- premature automation could hard-code assumptions before the corpus matures

Current stance:
- rely on maps, manifests, and the coverage sensor first
- consider a future `read-next` helper only after repeated manual patterns appear

### 8. Agent-specific export paths

**Decision:** defer automatic export generation.

Reason:
- the framework is still evolving quickly
- exported packs for Claude, Cursor, Copilot, or AGENTS formats would add maintenance burden
- it is better to stabilize canonical docs first, then export smaller curated subsets later

Recommended future export targets:
- `AGENTS.md` subset export
- Claude-oriented context pack export
- Copilot instruction export
- Cursor rule export

### 9. CI warning and noise management

CI should stay aligned with the local checks and avoid optional steps that create noisy external-service warnings without enough value for a small repository.

Current stance:
- keep checkout current
- pin action versions instead of following floating `@main`
- avoid cache steps that add warning noise or external auth requirements unless the speedup clearly matters

### 10. Complexity management rule

If a tool does not clearly reduce retrieval cost, validation risk, or maintenance burden, defer it.

## Recommended near-term tooling boundary

Keep one [local and CI command](README.md#local-validation) for the [lightweight checks](README.md#individual-checks).

Good to defer:
- full export generators
- smart retrieval recommendation engine
- advanced lint rules that add noise before the corpus stabilizes

## Related docs

- [Context-window strategy](../docs/research/context-window-strategy.md)
- [ADR 0002: Lightweight validation before agent exports](../docs/adr/0002-lightweight-validation-before-agent-exports.md)
- [ADR 0005: Core context pack and vendoring boundary](../docs/adr/0005-core-context-pack-and-vendoring-boundary.md)
