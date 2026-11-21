# Framework Glossary

## Summary

- This glossary stabilizes the core language of the repository.
- Use these terms consistently across maps, manifests, principles, playbooks, and review docs.
- If a term needs a new meaning, update the glossary before propagating the change.
- Local domain glossaries may extend this one, but should not silently contradict it.

## Load this when

- a term seems ambiguous
- you are authoring new canonical docs
- you want to align naming across artifacts
- you need a shared vocabulary for review

## Core terms

| Term | Meaning | Notes |
|---|---|---|
| agent context framework | A repository of reusable guidance that agents can load progressively to design, review, and evolve systems. | This repository's overall role. |
| agent-operable repository | A repository whose context, work contracts, checks, isolation, and evidence surfaces let agents apply framework guidance with bounded human supervision. | Tool-agnostic; does not imply full autonomy. |
| agent enablement layer | Agent-operability guidance that helps agents apply the domain-design core rather than becoming an independent AI-workflow core. | Defined by ADR 0007. |
| harnessability | The degree to which a repository's structure, docs, checks, and evidence make framework-guided agent work steerable, observable, and correctable. | Prefer improving code, docs, schemas, and checks before adding prompt instructions. |
| canonical | The primary operational authority for a topic within this framework. | Canonical docs outrank downstream summaries or ad hoc guidance; authority does not imply complete domain knowledge. |
| design deviation | A scoped, justified departure from canonical guidance. | The [ADR playbook](../playbooks/04-adr-writing-playbook.md#adr-vs-design-deviation) lists what to record and when to prefer an ADR. |
| map | A navigation document that says what exists and what to read next. | Usually `00-map.md` or a local `README.md`. |
| manifest | Machine-readable retrieval metadata for an area. | Used for discovery and automation. |
| principle | A stable rule or design constraint. | Explains what is true or required. |
| pattern | A reusable solution shape with trade-offs. | Explains what tends to work. |
| playbook | A task-oriented procedure. | Explains what to do now. |
| glossary | A set of stable term definitions. | Keeps language aligned. |
| review artifact | A checklist, rubric, or gate used to evaluate proposed changes. | Review docs are evaluative, not explanatory. |
| ADR | Architecture Decision Record: a durable note of a structural decision, trade-offs, and consequences. | Use the [ADR decision test](../playbooks/04-adr-writing-playbook.md#adr-decision-test) for meaningful design choices. |
| domain model | A purposeful system of abstractions chosen to understand a domain and make decisions about it. | Not identical to any one artifact or implementation. |
| model expression | A partial representation of a domain model in conversation, a document, diagram, UI, contract, schema, test, code, or data. | Different expressions may serve different audiences; unexplained drift between them is a modeling signal. |
| bounded context | The semantic scope within which a model and vocabulary are valid. | Boundary of meaning before technology. |
| strategic role | A context classification that guides modeling investment, such as core differentiator, supporting capability, or generic capability. | Optional; does not replace semantic boundaries. |
| workflow | A meaningful sequence of business steps that transforms one situation into another. | Should expose states, decisions, and outputs. |
| invariant | A condition that must remain true within a given scope. | Often tied to states or workflows. |
| edge concern | A transport, persistence, integration, serialization, or vendor-specific concern. | Keep these at the edges. |
| seam | A place where behavior can vary without rewriting the caller or core decision. | Not the same as a bounded context; use for implementation or adapter variation. |
| vocabulary drift | The gradual divergence of terms, meanings, or aliases across artifacts. | Review for this explicitly. |

## Scope rule

This glossary defines framework-level vocabulary. A future domain-specific glossary may add terms such as order, claim, renewal, or entitlement, but should not redefine framework terms casually.

## Alias rule

Aliases are allowed only when:
- the canonical term is explicit
- the alias exists for discovery or translation
- the alias does not silently replace the canonical term in the same scope

## Review questions

- Is the term already defined here?
- Is the same word being used with a different meaning elsewhere?
- Does the new term belong in the framework glossary or a domain-specific glossary?
- Is the canonical term obvious to both humans and agents?

## Related docs

- `context/glossary/02-naming-and-term-introduction.md`
- `context/principles/01-information-architecture-and-manifests.md`
- `context/principles/02-ubiquitous-language-and-naming.md`
- `context/review/04-vocabulary-drift-checklist.md`
- `docs/adr/0007-agent-enable-domain-design.md`
