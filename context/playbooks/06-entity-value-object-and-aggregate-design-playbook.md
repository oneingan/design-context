# Entity, Value Object, and Aggregate Design Playbook

## Summary

- Use identity only where the domain truly cares about continuity over time.
- Use value objects where meaning and validity matter more than identity.
- Choose aggregates based on invariant ownership, not file structure or ORM habits.
- Make cross-aggregate coordination explicit.

## Use this when

- classifying key concepts in a model
- deciding whether something needs its own identity
- defining aggregate boundaries and responsibilities

## Inputs

- glossary terms
- workflow descriptions
- invariant list
- consistency requirements

## Steps

### 1. List the important concepts

Start from the glossary and workflows, not from implementation classes.

### 2. Ask whether continuity matters

Does the domain need to recognize the same thing over time? Look for a lifecycle of its own or a stable identity that others refer to. If continuity matters, consider an entity; otherwise, consider a value object.

### 3. Identify the value objects

Look for concepts defined mainly by their attributes, meaning, and validation rules. Can one value replace another without tracking identity?

### 4. Identify aggregate boundaries

Which invariants must hold together, and what needs to stay consistent during an update? Where would a split allow an unsafe partial update?

### 5. Define cross-aggregate coordination explicitly

If multiple aggregates must interact, note the workflow, event, or orchestration step that coordinates them.

### 6. Record the design decision

Record each classification, its reason, and the aggregate in the [output table](#output-shape) or a short note.

## Output shape

| Concept | Entity or VO | Why | Aggregate |
|---|---|---|---|
| order | entity | continuity and lifecycle matter | Order aggregate |
| shipping address | value object | semantic rule set without independent identity | Order aggregate |
| payment authorization | entity | authorization identity and status history matter | Payment aggregate |

## Review questions

- Did we add identity only where the domain needs it?
- Which invariants define the aggregate boundary?
- Are cross-aggregate interactions explicit?
- Did we avoid a one-aggregate-per-context default?

## Related docs

- `context/principles/08-entities-value-objects-and-aggregates.md`
- `context/principles/03-bounded-contexts-and-boundaries.md`
- `context/playbooks/02-bounded-context-definition-playbook.md`
