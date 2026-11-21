# design-context

> Reusable, language-agnostic AI agent context framework for DDD, workflows, patterns, and review checklists.

> Previously developed under a temporary working name. The canonical public repository name is now **`design-context`**.

## Why this repository exists

This repository is meant to be a personal, reusable alternative to [bardiakhosravi/tenets](https://github.com/bardiakhosravi/tenets): a place to store opinionated context that AI agents can load when designing, reviewing, and evolving software systems.

The goal is broader than the original project:

- **language agnostic first**
- focused on **architecture, domain modeling, workflows, and quality**
- optimized for **agent consumption under limited context windows**
- reusable across **multiple languages, stacks, and project types**

`design-context` distinguishes the domain model from the conversations, documents, schemas, tests, code, and data that express it. Versioned artifacts can govern agent action without claiming to contain all tacit or situated knowledge; unresolved meaning still requires collaboration with people who know the domain and are accountable for its decisions.

## Repo identity at a glance

- **Canonical repository:** [`design-context`](https://github.com/oneingan/design-context)
- **Default agent load order:** `README.md` → [context map](context/00-map.md) → [project manifest](context/manifests/project-manifest.yaml)
- **Preferred vendored path in consumer repos with a `docs/` knowledge store:** `docs/vendor/design-context/`
- **Do not load by default:** source-repo tooling, research notes, publication notes, or other source-only maintenance material

## How to consume this repo

Use **progressive disclosure**: follow the load order above, then choose the nearest area map or manifest and the smallest relevant leaf docs. Do not load the whole corpus unless explicitly asked.

For third-party vendoring, copy the [core context pack](VENDORING.md#default-vendored-core-pack): `LICENSE`, `README.md`, `AGENTS.md`, `VENDORING.md`, `context/**`, and `docs/adr/**`. By default, leave CI, tooling, the local backlog, research, and publication notes in the source repo. Keep the consumer's `AGENTS.md` short and point it at the pack.

## Main design inputs

This repo is being designed from three main sources:

1. **Upstream inspiration: `tenets`**
   - layered context packs
   - task-specific guidance
   - path-aware loading for agents
   - architecture review mindset

2. **Scott Wlaschin — _Domain Modeling Made Functional_**
   - ubiquitous language
   - bounded contexts
   - explicit invariants and state transitions
   - workflow/pipeline thinking
   - domain events, contracts, and edge-bound persistence

3. **John Ousterhout — _A Philosophy of Software Design_**
   - strategic programming
   - deep modules
   - information hiding
   - error prevention over error handling
   - comments, naming, and ADRs as design tools

## Agent enablement stance

Agent-operability guidance is an enabling layer for the design core, not a second independent core. It exists to help agents and teams apply the framework to domain models, ubiquitous language, bounded contexts, workflows, invariants, events, contracts, persistence boundaries, and review.

Agents may surface hypotheses, compare alternatives, apply accepted decisions, and gather evidence. They do not replace domain experts or accountable decision makers: strategic model choices need human acceptance, and outputs should remain traceable and contestable.

Recent sources such as Fowler agentic patterns, Thoughtworks Radar, and Lattice are calibration evidence. They may refine existing guidance, but tool-specific skills, prompts, protocols, plugins, and workflow fashions stay at the edge unless promoted by ADR.

## Repository stance

Favor prose guidance in the [canonical layers](#canonical-layers), alongside maps, manifests, schemas, and [architecture decision records](#architecture-decisions). Keep any illustrative material small, local to the canonical document that needs it, and subordinate to the rule or playbook it clarifies.

## Canonical layers

- [Principles](context/principles/00-map.md) — canonical design rules drawn from the source books
- [Patterns](context/patterns/00-map.md) — reusable shapes for boundaries, workflows, errors, and agent work orchestration
- [Glossary](context/glossary/00-map.md) — vocabulary and naming governance
- [Playbooks](context/playbooks/00-map.md) — procedures for domain modeling, boundaries, workflows, trusted data, aggregate design, persistence boundaries, business event discovery, failure taxonomy, cross-context contracts, and agent-ready repositories
- [Review](context/review/00-map.md) — repository quality gates and checklists, including reviews of event, contract, and agent-operability artifacts
- [Project manifest](context/manifests/project-manifest.yaml) — machine-readable retrieval map

## Architecture decisions

- [0001: Information architecture and manifest shape](docs/adr/0001-information-architecture-and-manifests.md)
- [0002: Lightweight validation before agent exports](docs/adr/0002-lightweight-validation-before-agent-exports.md)
- [0003: v0 name and publication baseline](docs/adr/0003-v0-name-and-publication-baseline.md)
- [0004: MIT license for v0](docs/adr/0004-license-choice.md)
- [0005: Core context pack and vendoring boundary](docs/adr/0005-core-context-pack-and-vendoring-boundary.md)
- [0006: Agent operability boundary](docs/adr/0006-agent-operability-boundary.md)
- [0007: Agent enablement serves domain design](docs/adr/0007-agent-enable-domain-design.md)

## Success criteria

A good release should let an agent:

1. understand the framework without loading the whole repo
2. find the right context by topic and task
3. reason about domains, boundaries, events, contracts, workflows, and failures in a language-neutral way
4. apply the framework to a new project with minimal adaptation
5. evolve over time through ADRs, manifests, and small focused documents

## Current status

The [canonical layers](#canonical-layers) and [accepted architecture decisions](#architecture-decisions) are in place. Lightweight scripts in the source repository validate manifests and document size budgets.

## Recommended next steps

- apply the agent-ready repository playbook to an external project and watch for missing guidance
- revisit export automation later if manual vendoring becomes painful
- keep the core compact and canonical before adding new distribution formats

## Release status

- current release, making proportionate verification the default while preserving required gates and accountable acceptance: **v0.6.2 — Proportionate Agent Verification**
- prior release tags: `v0.3.0`, `v0.4.0`, `v0.5.0`, `v0.6.0`, `v0.6.1`
- earlier changelog milestones: `v0.1.0`, `v0.2.0`
- changelog: `CHANGELOG.md`
