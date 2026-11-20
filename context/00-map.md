# Context Map

This file is the main navigation entrypoint for the framework.

## Default load order

1. `README.md`
2. `context/00-map.md`
3. `context/manifests/project-manifest.yaml`
4. the nearest area map or manifest
5. the smallest relevant leaf docs
6. ADRs if trade-offs are needed

## Quick start by task

### Shape or refactor the repository
Read:
1. `context/principles/01-information-architecture-and-manifests.md`
2. `context/principles/06-deep-modules-and-information-hiding.md`
3. `docs/adr/0001-information-architecture-and-manifests.md`

### Vendor or consume this framework in another repo
Read:
1. `VENDORING.md`
2. `context/manifests/project-manifest.yaml`
3. `docs/adr/0005-core-context-pack-and-vendoring-boundary.md`

### Make a consumer repo agent-ready
Read:
1. `context/playbooks/11-agent-ready-repository-playbook.md`
2. `context/patterns/04-agent-work-orchestration-patterns.md`
3. `context/review/06-agent-operability-checklist.md`
4. `docs/adr/0006-agent-operability-boundary.md` if scope or tool boundary trade-offs matter
5. `docs/adr/0007-agent-enable-domain-design.md` if agent guidance risks becoming disconnected from domain design

### Choose verification for a change
Read:
1. [Agent-ready playbook §7](playbooks/11-agent-ready-repository-playbook.md#7-calibrate-validation-without-weakening-acceptance) for sufficient checks, widening, reuse, and stopping
2. [Workflow playbook §10](playbooks/03-workflow-and-state-modeling-playbook.md#10-choose-evidence-scope-by-claim) if the evidence claim itself is unclear

Load the relevant section, not the whole repository-setup workflow, for routine check selection.

### Compare reusable design shapes
Read:
1. `context/patterns/00-map.md`
2. the smallest relevant pattern doc for boundaries, workflows, or errors

### Model a domain deeply
Read:
1. `context/playbooks/01-domain-modeling-playbook.md`
2. `context/playbooks/08-business-event-discovery-and-event-catalog-playbook.md`
3. `context/principles/07-type-shaped-models-and-illegal-states.md`
4. `context/principles/08-entities-value-objects-and-aggregates.md`
5. `context/principles/03-bounded-contexts-and-boundaries.md`

### Discover business events or build an event catalog
Read:
1. `context/playbooks/08-business-event-discovery-and-event-catalog-playbook.md`
2. `context/principles/04-workflows-invariants-and-state.md`
3. `context/playbooks/10-cross-context-contract-and-anti-corruption-playbook.md` if events cross context boundaries

### Model workflow behavior, effects, or state changes
Read:
1. `context/principles/04-workflows-invariants-and-state.md`
2. `context/principles/09-workflow-pipelines-effects-and-dependencies.md`
3. `context/playbooks/03-workflow-and-state-modeling-playbook.md`
4. `context/playbooks/09-domain-error-and-failure-taxonomy-playbook.md`

### Define cross-context contracts or translation seams
Read:
1. `context/playbooks/10-cross-context-contract-and-anti-corruption-playbook.md`
2. `context/principles/03-bounded-contexts-and-boundaries.md`
3. `context/principles/10-serialization-persistence-and-data-ownership.md`

### Integrate persistence or revisit data ownership
Read:
1. `context/principles/10-serialization-persistence-and-data-ownership.md`
2. `context/playbooks/07-persistence-and-mapping-boundaries-playbook.md`
3. `context/patterns/03-error-and-edge-translation-patterns.md`

### Evolve the model after requirement changes
Read:
1. `context/principles/11-evolving-models-through-change.md`
2. `context/playbooks/04-adr-writing-playbook.md`
3. the nearest affected principle, playbook, or review checklist

### Review docs or designs
Read:
1. `context/review/01-quality-gates.md`
2. `context/review/03-documentation-quality-checklist.md`
3. `context/review/04-vocabulary-drift-checklist.md`
4. `context/review/05-event-and-contract-artifact-checklist.md`

For reviews, start with the review checklist layer. Load principle or playbook docs only when a finding needs canonical grounding.

## Areas

### `principles/`
Canonical design rules: [`context/principles/00-map.md`](principles/00-map.md) and [principles manifest](manifests/principles-manifest.yaml).

### `patterns/`
Reusable structures and trade-offs: [`context/patterns/00-map.md`](patterns/00-map.md) and [patterns manifest](manifests/patterns-manifest.yaml).

### `glossary/`
Vocabulary and naming: [`context/glossary/00-map.md`](glossary/00-map.md) and [glossary manifest](manifests/glossary-manifest.yaml).

### `playbooks/`
Task procedures: [`context/playbooks/00-map.md`](playbooks/00-map.md) and [playbooks manifest](manifests/playbooks-manifest.yaml).

### `review/`
Checklists and quality gates: [`context/review/00-map.md`](review/00-map.md) and [review manifest](manifests/review-manifest.yaml).

### `manifests/`
Machine-readable retrieval metadata: [manifest guide](manifests/README.md) and [project manifest](manifests/project-manifest.yaml).

## Authoring rules for this directory

- one file, one abstraction level
- summary first
- link instead of duplicating
- prefer tables, checklists, and state descriptions over long prose
- update maps and manifests when adding, removing, or renaming canonical docs
