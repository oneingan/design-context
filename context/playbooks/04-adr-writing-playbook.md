# ADR Writing Playbook

## Summary

- Write ADRs for structural decisions that should not be rediscovered later.
- Keep them small, explicit, and consequence-oriented.
- Record alternatives and trade-offs, not just conclusions.
- Use a smaller design deviation record for narrow local exceptions.
- Link ADRs to the maps, manifests, and canonical docs they affect.

## Use this when

- making a meaningful architecture or repository-structure decision
- renaming an important concept with broad impact
- defining a review policy or distribution boundary
- resolving a recurring ambiguity that should stay resolved

## Triggers that justify an ADR

Write an ADR when a decision changes:
- repository structure
- canonical vocabulary or boundaries
- retrieval behavior
- review policy
- distribution or packaging policy
- integration strategy with other agent tools

## ADR decision test

Before writing an ADR, ask:

- Is the decision hard to reverse and costly to rediscover?
- Without the context, might a future reader find it surprising and try to undo it?
- Was there a real trade-off between meaningful alternatives?

If not, prefer a smaller note, design deviation, issue comment, or no durable record.

## Advice and lifecycle

For decisions that affect other teams, contexts, security, operations, data ownership, or public contracts:

- record who was consulted or what advice was sought
- summarize important dissent or rejected advice
- record confidence and revisit triggers when uncertainty is material
- move accepted ADRs forward by superseding them, not by rewriting history

## ADR vs design deviation

Not every exception needs an ADR. Use the smallest durable record that preserves future understanding.

| Situation | Prefer |
|---|---|
| narrow local exception to canonical guidance, or temporary exception with a known revisit trigger | design deviation record |
| one of the [ADR triggers](#triggers-that-justify-an-adr) applies, or the decision affects many future contributors | ADR |
| same deviation repeats across scopes | ADR or canonical guidance update |

A design deviation should record:
- canonical guidance affected
- scope
- why the deviation is needed
- simpler or canonical alternative rejected
- risk
- revisit trigger or expiry condition

## Steps

### 1. State the context

Describe the problem, pressure, or ambiguity.

### 2. Record the decision

Write the chosen approach plainly.

### 3. Record rationale and alternatives

Note what options were considered and why the chosen one won.

### 4. Record consequences

Capture both benefits and costs.

### 5. Link impacted artifacts

Update or link the affected maps, manifests, principles, playbooks, and review docs.

## Minimum ADR outline

```text
# ADR 000X: <Decision>
- Status: Accepted
- Date: YYYY-MM-DD

## Context
## Decision
## Rationale
## Consequences
```

## Good ADR qualities

- easy to scan
- specific about what changed
- explicit about consequences
- linked to affected artifacts
- not used for temporary status updates

## Review questions

- Will future contributors need this decision explained again?
- Does the decision meet the [ADR decision test](#adr-decision-test)?
- Does this change affect multiple artifacts or future direction?
- Are alternatives and consequences explicit?
- Have the impacted maps/manifests been updated?

## Related docs

- [ADR 0001: Information architecture and manifest shape](../../docs/adr/0001-information-architecture-and-manifests.md)
- [ADR 0002: Lightweight validation before agent exports](../../docs/adr/0002-lightweight-validation-before-agent-exports.md)
- [ADR 0005: Core context pack and vendoring boundary](../../docs/adr/0005-core-context-pack-and-vendoring-boundary.md)
- [Quality gates](../review/01-quality-gates.md)
