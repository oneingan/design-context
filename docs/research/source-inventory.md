# Source Inventory

## Summary

- This inventory tracks external sources that inform `design-context`.
- Sources are source-only inputs; they do not define canonical framework behavior by themselves.
- Source material should be paraphrased into claims and reviewed before changing `context/**`.
- The DDD Europe 2026 bundle is partially canonicalized in v0.6.0; unavailable recordings remain explicitly pending rather than reconstructed from abstracts.
- Local EPUB files are ignored inputs and should not be copied into the vendored core pack.

## Source status meanings

| Status | Meaning |
|---|---|
| source-only | May inform research and gap analysis; not part of the core context pack. |
| canonicalized | One or more reviewed ideas have been incorporated into canonical docs. |
| deferred | Useful background, but not currently driving framework changes. |

## Sources

### `tenets-upstream`

| Field | Value |
|---|---|
| Title | `bardiakhosravi/tenets` upstream repository |
| Author/origin | bardiakhosravi / GitHub |
| Type | Repository |
| Local input | Public GitHub repository inspected over the network only |
| Status | source-only; partially canonicalized through progressive disclosure, context maps, manifests, and review artifacts |
| Primary framework role | Initial inspiration for modular, path-aware agent guidance and architecture review mindset. |

High-level relevance:
- context-aware loading for agent tools
- focused rule files instead of monolithic prompts
- architecture review as a first-class agent activity
- multi-tool distribution concerns
- recent spec-driven development additions reviewed in `docs/research/source-review-tenets-upstream-v0.6.md`

Do not import:
- full templates, installer behavior, CLI flags, or npm packaging details
- Spec-Kit as a required interface
- Python- or hexagonal-architecture-specific rules as universal core policy
- upstream examples as hidden specifications

### `mattpocock-skills`

| Field | Value |
|---|---|
| Title | `mattpocock/skills` |
| Author/origin | Matt Pocock / GitHub |
| Type | Repository |
| Local input | Public GitHub repository inspected over the network only |
| Status | source-only; partially canonicalized in `docs/research/source-review-mattpocock-skills.md` |
| Primary framework role | Calibrate task-focused agent workflows, architecture-deepening review, durable agent briefs, and setup-boundary discipline. |

High-level relevance:
- small composable agent skills instead of monolithic process ownership
- glossary- and ADR-aware planning conversations
- deep-module review using deletion tests, interface-as-test-surface, and locality/leverage language
- debugging and TDD guidance built around fast feedback loops and behavior-facing tests
- issue/work-item briefs that are durable, behavioral, scoped, and independently verifiable
- explicit split between portable guidance and tool-specific setup dependencies

Do not import:
- slash-command packaging, `.claude-plugin`, Claude Code hooks, or plugin manifests
- `skills/**` directories as vendored pack content
- GitHub/GitLab/Linear/local-issue-tracker mechanics as core workflow policy
- npm, Husky, pre-commit, or setup scripts as framework requirements
- personal, deprecated, or in-progress skills as canonical guidance

### `aposd`

| Field | Value |
|---|---|
| Title | _A Philosophy of Software Design, 2nd Edition_ |
| Author/origin | John K. Ousterhout |
| Type | Book |
| Local input | `dokumen.pub_a-philosophy-of-software-design-2nd-edition-2nbsped-173210221x-9781732102217.epub` |
| Status | source-only; partially canonicalized through existing principles and review docs |
| Primary framework role | Repository and document design discipline. |

High-level relevance:
- complexity management
- strategic design
- deep modules and information hiding
- layering and abstraction discipline
- naming precision
- comments, ADRs, and rationale as design tools
- change discipline and maintenance quality

Do not import:
- chapter prose
- book examples as framework examples
- code-specific advice unless translated into language-neutral guidance

### `dmmf`

| Field | Value |
|---|---|
| Title | _Domain Modeling Made Functional: Tackle Software Complexity With Domain-Driven Design and F#_ |
| Author/origin | Scott Wlaschin |
| Type | Book |
| Local input | `dokumen.pub_domain-modeling-made-functional-tackle-software-complexity-with-domain-driven-design-and-f-9781680502541.epub` |
| Status | source-only; partially canonicalized through existing principles and playbooks |
| Primary framework role | Domain modeling and workflow design discipline. |

High-level relevance:
- shared model and ubiquitous language
- business event discovery
- subdomains and bounded contexts
- context contracts
- type-shaped modeling and invalid-state prevention
- entities, value objects, and aggregates
- workflow pipelines, effects, and dependencies
- explicit error modeling
- serialization, persistence, and data ownership

Do not import:
- F#-specific implementation detail unless it teaches a language-neutral modeling distinction
- order-taking domain examples as hidden specifications
- chapter structure as repository structure

### `dmmf-external-ecosystem`

| Field | Value |
|---|---|
| Title | DMMF external source ecosystem |
| Author/origin | Publisher pages, Scott Wlaschin public material, reviews, talks, related blogs, and supporting references |
| Type | Source bundle |
| Local input | Public web pages fetched to temporary files only |
| Status | source-only; reviewed in `docs/research/source-review-dmmf-external-sources.md` |
| Primary framework role | Triangulate the portable DMMF core without rereading the local EPUB. |

High-level relevance:
- DMMF's language-neutral value beyond F# syntax
- collaborative event discovery and cross-silo modeling
- type-first and trusted-representation design
- workflow pipelines, explicit errors, and edge effects
- persistence as mapping rather than domain truth
- reviewer-noted limits such as single-example overfitting

Do not import:
- review prose as canonical evidence
- aggregate ratings as proof of correctness
- author examples or F# mechanics as framework examples
- second-order summaries without mapping them to claims and current canonical homes

### `agent-harness-and-orchestration`

| Field | Value |
|---|---|
| Title | Agent harness and orchestration source bundle |
| Author/origin | OpenAI blogs/docs/repos plus community ports and AGENTS.md format material |
| Type | Source bundle |
| Local input | Public web pages and repositories fetched to temporary files only |
| Status | source-only; reviewed in `docs/research/source-review-agent-harness-and-orchestration.md` |
| Primary framework role | Calibrate agent-operability guidance for consumer repositories. |

High-level relevance:
- short agent entrypoints as maps
- repo-local knowledge stores as source of truth
- work contracts for issue, PR, validation, and handoff workflows
- isolated workspaces for concurrent agent work
- observable proof of work and operator-visible logs
- mechanical guardrails, actionable checks, and continuous cleanup
- runner/tracker/tool protocols as edge adapters

Do not import:
- Codex-, Symphony-, Linear-, Claude-, GitHub-, or app-server-specific behavior as core policy
- long prompts, workflow specs, or protocol transcripts as canonical docs
- vendor claims without mapping them to portable review claims
- community implementation choices as required architecture

### `ddd-europe-2026`

| Field | Value |
|---|---|
| Title | DDD Europe 2026 direct and adjacent source bundle |
| Author/origin | DDD Europe speakers, conference program, official playlist, speaker material, and clearly separated adjacent publications |
| Type | Conference source bundle |
| Local input | Public pages, decks, videos, and subtitles in temporary files only; reviewed 2026-09-04 and reopened for four recordings on 2026-12-03 |
| Status | source-only; partially canonicalized for v0.6.0 through existing glossary, principles, patterns, playbooks, and review docs |
| Primary framework role | Calibrate living domain modeling, knowledge provenance, honest context maps, probabilistic seams, interaction pivots, distributed uncertainty, and evidence by responsibility and risk. |

High-level relevance:
- domain models as purposeful systems of abstractions and artifacts as partial model expressions
- collaborative discovery with provenance, missing perspectives, contrasting scenarios, and accountable acceptance
- separate `as-is`, proposed `to-be`, and transition views without inventing ownership or sequence
- Published Language and provider-neutral probabilistic boundaries
- interaction modes and carry-only-conclusions handoffs that remain subordinate to DDD
- unknown outcomes, idempotent business intention, authority, reconciliation, and claim-shaped evidence

Availability:
- the [September review](source-review-ddd-europe-2026.md#auditoría-de-disponibilidad) records which materials were available when v0.6.0 was prepared
- the [December follow-up](source-review-ddd-europe-2026.md#reapertura-2026-12-03) reviews the Evans keynote, Evans/Fowler interview, and recordings of Troy and Bartlett; no canonical changes
- recordings from Pidvolotska, Milewski, Prakash, and De Wolf were not located in the official channel check; their session content is not inferred from that absence

Do not import:
- every LLM conversation as a DDD bounded context
- an AI system as domain authority or as a substitute for accountable participants
- provider, prompt, taxonomy, test pyramid, or session-length prescriptions as universal core policy
- abstracts or adjacent material as if they were recordings of unpublished sessions

### `martinfowler-agentic-patterns-2026`

| Field | Value |
|---|---|
| Title | Martin Fowler / Thoughtworks agentic programming pattern sources, 2026 |
| Author/origin | Martin Fowler site posts by Martin Fowler, Thoughtworks authors, and cited practitioners |
| Type | Source bundle |
| Local input | Public web pages fetched to temporary files only from `recent-changes.html` on 2026-05-24 |
| Status | source-only; reviewed in `docs/research/source-review-martinfowler-agentic-patterns-2026.md` |
| Primary framework role | Calibrate agent harness, sensor, intent, elicitation, vocabulary, and ADR-lifecycle guidance. |

High-level relevance:
- guides and sensors as a control-system model for agent work
- computational vs inferential feedback sensors
- harnessability through repo structure, checks, examples, and vocabulary
- interrogatory LLMs for eliciting or validating context
- semantic diffusion risks for fashionable AI terms
- ADR advice, confidence, revisit, and superseding practices

Do not import:
- SPDD or REASONS Canvas as required core workflow
- Lattice skills, command names, or tool-specific packaging as core policy
- long article prose, prompts, or examples as canonical text
- speculative autonomous-harness claims without local validation evidence

### `lattice-framework`

| Field | Value |
|---|---|
| Title | Lattice |
| Author/origin | Rahul Garg / GitHub |
| Type | Repository / AI skill framework |
| Local input | Public GitHub repository cloned temporarily; reviewed at commit `9a0ac3e` |
| Status | source-only; reviewed in `docs/research/source-review-lattice-framework.md` |
| Primary framework role | Calibrate artifact-backed AI collaboration workflows, standards elicitation, feature context persistence, pre-code design checkpoints, and feedback learning loops. |

High-level relevance:
- composable guardrails, workflows, and standards-calibration interviews
- compact project orientation artifacts and feature-level decision context
- pre-code design checkpoints before implementation
- separate generation and verification passes
- learning loops that route repeated failures back into shared artifacts

Do not import:
- Claude/Cursor plugin metadata, slash commands, marketplace packaging, or installer behavior
- `.lattice/` as a required consumer directory convention
- skill files, long templates, or opinionated Clean Architecture/DDD defaults as canonical docs
- Lattice's artifact names as hidden specifications for consumer repositories

### `thoughtworks-tech-radar-vol34`

| Field | Value |
|---|---|
| Title | Thoughtworks Technology Radar, Volume 34, April 2026 |
| Author/origin | Thoughtworks Technology Advisory Board |
| Type | Radar / source bundle |
| Status | source-only; reviewed in `docs/research/source-review-thoughtworks-tech-radar-vol34.md` |
| Primary framework role | Calibrate context engineering, agent-operability, feedback sensors, sandboxing, durability, tooling-edge discipline, and AI cognitive-debt guidance. |
| Do not import | Radar ring placement as proof, vendor/tool choices as core policy, source prose, screenshots, or fashionable terms without vocabulary review. |

### `thoughtworks-tech-radar-vol35`

| Field | Value |
|---|---|
| Title | Thoughtworks Technology Radar, Volume 35, November 2026 |
| Author/origin | Thoughtworks Technology Advisory Board |
| Type | Radar / source bundle |
| Status | source-only; [full-edition review and local checks](source-review-thoughtworks-tech-radar-vol35.md), 2026-12-03 |
| Primary framework role | Test the vendoring boundary; calibrate review of model changes, agent permissions and data contracts. |
| Do not import | Ring positions as policy, a mandatory agent runtime, prose-review tools or a data contract format. |

### `agent-work-proportionality`

| Field | Value |
|---|---|
| Title | Proportionate agent work and verification source bundle |
| Author/origin | Anthropic documentation; Naresh Jain and Birgitta Böckeler on martinfowler.com; Armin Ronacher; Earendil; Peter Steinberger's blog |
| Type | Vendor documentation, practitioner articles, and a small comparative experiment |
| Local input | Public pages read on 2026-10-19; individual URLs, dates, locators, evidence types and limitations in `docs/research/source-review-agent-work-proportionality.md` |
| Status | source-only; portable claims partially canonicalized through existing agent-operability docs; model-specific guidance remains research-only |
| Primary framework role | Calibrate validation cadence, evidence reuse, outcome-based completion and time to acceptance without weakening design or acceptance guarantees. |

High-level relevance:
- distinguish construction feedback from acceptance evidence
- investigate redundant verification without removing mandatory gates
- stop completed or stalled work without speculative scope expansion
- preserve structural quality as a separate concern from passing tests
- assess latency together with acceptance, rework and review burden

Do not import:
- standalone tweets, private conversations, raw articles or vendor marketing claims as canonical policy
- model names, reasoning presets, tool bans, fixed budgets or test-count/LOC targets
- exploratory measurements as universal speedups or proof that newer models are worse
- fewer checks as permission to weaken acceptance criteria, safety controls or human judgment

### `talwrn-edwards-alexander`

| Field | Value |
|---|---|
| Title | *An accidental blackboard* and *Talwrn: Laying the foundation* |
| Author/origin | Giles Edwards-Alexander / overwatering.org |
| Type | Workshop account and follow-up design article |
| Status | source-only; [exploration closed against v0.6.3](source-review-talwrn.md) without a canonical change |
| Primary framework role | Calibrate handoffs for cross-context contract changes and distinguish current decisions from evidence for a specific contract version. |
| Do not import | A mandatory blackboard, transport or tracker; a decision ID scheme in place of ADR history. |

## Use rules

- Use source ids in research notes and gap analyses.
- Prefer source locators such as `aposd ch.14`, `dmmf ch.7`, or `radar-vol34/<blip>` over copied excerpts.
- Convert source material into paraphrased claims before proposing canonical changes.
- Treat existing `context/**` docs as the current source of truth until a reviewed change updates them.

## Related docs

- `docs/research/source-ingestion-workflow.md`
- `docs/research/source-synthesis.md`
- `context/review/01-quality-gates.md`
