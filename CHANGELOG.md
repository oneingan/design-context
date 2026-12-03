# Changelog

All notable changes to `design-context` are summarized here.

## Unreleased

## v0.6.3 — Core Pack Navigation and Validation — 2026-12-03

### Changed

- Linked the README, context map, glossary, and playbooks to the sections that define each rule or field list. The pack layout and manifest schema are unchanged; consumers can update from v0.6.2 without a migration.
- Recorded the Technology Radar vol. 35 review and DDD Europe 2026 follow-up as research outside the vendored pack.

### Fixed

- The core-pack validator now names missing and unexpected manifest entries. Regression tests cover reordered entries, a missing `LICENSE`, and an unexpected `tooling/**`.
- The Markdown link checker no longer accepts headings inside fenced code as anchors. The map coverage check now fails if it cannot read the project areas from the manifest.

## v0.6.2 — Proportionate Agent Verification — 2026-10-19

### Changed

- Made the narrowest sufficient verification the default, widening for required obligations, uncovered risks, or uncertain impact without weakening safety, integration, CI, release gates, or accountable human acceptance.
- Clarified evidence validity and reuse, conditional additional verification, and stopping once acceptance is supported instead of automatically duplicating proof.
- Bounded stalled work and recovery by outcomes rather than repeated activity, without treating exhausted effort as success.
- Added routine-verification routes from `AGENTS.md`, the main context map, and existing retrieval metadata; refined existing playbook, orchestration, and review guidance without a new canonical layer or checklist items.

### Evaluation

- Reviewed long-form articles and vendor documentation, excluding standalone tweets; model-specific guidance, evaluation tooling, and raw artifacts remain outside the vendored core.
- Preserved the initial eight-run decision-only pilot and its disclosed global-prompt contamination; it did not demonstrate an efficiency gain.
- Ran six executable synthetic-consumer sessions with identical captured effective prompts/tools and explicit isolation: four completed tasks and two correctly blocked mandatory-integration handoffs, with no observed scope or acceptance regression.
- The candidate consulted the verification policy in 3/3 runs versus 0/3 at baseline. Candidate elapsed times were higher in these observations; no speedup or human-review saving is claimed.
- No application-wide suites or same-check/same-input reruns were executed. An additional pre-fix reproduction supplied useful evidence rather than redundant verification.

### Validation

- Passed `nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh`.
- Passed `git diff --check`.

## v0.6.1 — Explicit Policy Acceptance — 2026-09-04

### Changed

- Separated accountable acceptance of consequential recovery policies from factual authority, edge-mechanism execution, reconciliation ownership, and bounded-context ownership of local state and consequences.
- Required recovery records to name the policy acceptor and declared scope, or keep the gap unknown and the policy decision open.
- Added a concise architecture check against inferring policy acceptance from component ownership, authority access, or mechanism execution.

### Evaluation

- Against candidate `202b1fb`, B4 preserved `T=2` and obtained `R3=2` in 2/2 runs with every applicable R criterion at 2.
- H7 preserved `T=2`, obtained `G3=2` in 2/2 runs, and invented no owner or authority; one `G5=1` remained at the prior floor and outside the candidate gate.
- Blinded scoring used a separate model ID from the same provider family; backend immutability and provider-independence limits remain explicit.

### Validation

- Passed `nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh`.
- Passed `git diff --check`.

## v0.6.0 — Living, Bounded and Verifiable Domain Context — 2026-09-04

### Added

- Canonical definitions for `domain model` and `model expression`, with operational authority bounded by situated knowledge and accountable human validation.
- Knowledge-provenance statuses, missing-perspective prompts, linguistic clues, contrasting scenarios, and evidence-sized learning cycles for collaborative discovery.
- Explicit `as-is`, `to-be`, and transition views for context maps.
- Published Language guidance, provider-neutral probabilistic boundaries, interaction charters, mode pivots, and carry-only-conclusions handoffs.
- Unknown outcomes, stable business intention across retries, fact authority, reconciliation, and claim-shaped evidence for distributed workflows.
- A DDD Europe 2026 source review and reproducible v0.5.0/v0.6.0 behavioral evaluation.

### Changed

- Clarified that DDD remains the core while agent interaction and verification guidance enable discovery, application, and protection of accepted domain models.
- Tightened workflow and failure guidance so timeout, retry exhaustion, and idempotency mechanisms do not invent business outcomes.
- Derived test scope from responsibility, boundary, risk, and needed confidence rather than a universal test taxonomy.

### Evaluation

- Repeated B1-B6 with the exact v0.5.0 protocol: 12/12 runs completed without error or stderr.
- Specific behavior improved from `20/24` to `24/24`; the applicable transversal rubric improved from `160/172` to `168/172`, with no observed score regression.
- Outputs above 450 words decreased from 2/12 to 0/12; B1's residual model/expression ambiguity, ceiling effects, and single-model limits remain documented.

### Validation

- Passed `nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh`.
- Passed `git diff --check`.

## v0.5.0 — 2026-05-25

### Added

- ADR 0007: agent enablement serves domain design.
- Source reviews for Martin Fowler agentic patterns, Thoughtworks Technology Radar Vol. 34, and Lattice as calibration inputs.
- Self-dogfooding agent-operability audit for the repository.
- Lightweight map/manifest coverage and internal markdown link checks.

### Changed

- Reframed agent-operability as an enablement layer for domain modeling, boundaries, workflows, events, contracts, persistence edges, review, and evolution.
- Tightened agent-ready guidance around harnessability, guides and sensors, sandbox boundaries, resumable recovery, simple edge adapters, orientation artifacts, design checkpoints, verification passes, collaboration-quality metrics, and feedback routing.
- Expanded domain-modeling, ADR, and vocabulary-review guidance with expert elicitation, ADR lifecycle/revisit prompts, and semantic-diffusion checks.
- PR template now asks for a compact proof-of-work evidence packet.
- Local and CI validation commands include the new lightweight sensors.

### Validation

- Passed `nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh`.
- Passed `git diff --check`.

## v0.4.0 — 2026-05-13

### Added

- Agent-operability guidance for consumer repositories:
  - agent-ready repository playbook
  - agent work orchestration patterns
  - agent-operability review checklist
  - ADR 0006 for the agent-operability boundary
- `design deviation` vocabulary and review guidance for justified, scoped departures from canonical rules.
- Source reviews for agent harness/orchestration, `tenets` v0.6, and `mattpocock/skills`.
- Pi runtime smoke benchmark report for the release candidate.

### Changed

- Expanded quality gates, architecture review, ADR writing, and deep-module guidance.
- Added feature/spec pre-implementation prompts to domain modeling.
- Updated maps and manifests for the new agent-operability canonical docs.
- Kept Spec-Kit, slash-command skills, runner protocols, issue trackers, and provider-specific tooling outside the core pack.

### Validation

- Passed repository checks with `nix shell nixpkgs#yq nixpkgs#ripgrep -c ./tooling/run-checks.sh`.
- Passed `git diff --check`.
- Pi smoke benchmark completed 24/24 runs without runtime errors or timeouts.

## v0.3.0 — 2026-05-02

- Renamed and packaged the public repository as `design-context`.
- Established the default vendored core pack and preferred `docs/vendor/design-context/` location.
- Added ADR 0005 for the core-pack and vendoring boundary.

## v0.2.0 — 2026-04

- Deepened DMMF-derived principles, playbooks, and review artifacts.
- Added event discovery, failure taxonomy, cross-context contracts, and persistence-boundary guidance.

## v0.1.0 — 2026-04

- Established the initial context framework structure with maps, manifests, principles, playbooks, review docs, and ADRs.
