# Review Map

This directory contains evaluation artifacts for the framework.

## How to use this directory

### For repo-wide acceptance checks
Read:
1. `01-quality-gates.md`

### For design and architecture review
Read:
1. `context/review/02-architecture-review-checklist.md`
2. `context/principles/00-map.md`

### For documentation quality review
Read:
1. `03-documentation-quality-checklist.md`

### For naming and vocabulary drift review
Read:
1. `context/review/04-vocabulary-drift-checklist.md`
2. `context/glossary/01-framework-glossary.md`

### For event, trust-boundary, and contract artifact review
Read:
1. `context/review/05-event-and-contract-artifact-checklist.md`
2. `context/playbooks/08-business-event-discovery-and-event-catalog-playbook.md`
3. `context/playbooks/10-cross-context-contract-and-anti-corruption-playbook.md`

### For agent-operability or validation-overhead review
Read:
1. `context/review/06-agent-operability-checklist.md`
2. `context/playbooks/11-agent-ready-repository-playbook.md`
3. `context/patterns/04-agent-work-orchestration-patterns.md`

## Documents

- `01-quality-gates.md`
  - repo-level acceptance criteria for canonical changes
- `02-architecture-review-checklist.md`
  - evaluates boundaries, workflows, errors, contracts, and retrieval structure
- `03-documentation-quality-checklist.md`
  - evaluates clarity, abstraction, discoverability, and maintenance quality
- `04-vocabulary-drift-checklist.md`
  - evaluates naming consistency and term stability
- `05-event-and-contract-artifact-checklist.md`
  - evaluates event catalogs, trust-boundary notes, and cross-context contract artifacts
- `06-agent-operability-checklist.md`
  - evaluates safe, observable agent work with proportionate validation and explicit acceptance

## Directory rules

- review artifacts should be actionable and scannable
- use checklists and pass/fail questions over long essays
- align checks with canonical principles and ADRs
- update the review manifest when adding or renaming docs

## Related docs

- `context/manifests/review-manifest.yaml`
- `context/glossary/00-map.md`
- `context/playbooks/04-adr-writing-playbook.md`
