# Persistence and Mapping Boundaries Playbook

## Summary

- Keep domain representations distinct from storage and wire representations.
- Make mapping logic visible and local to the boundary where it belongs.
- Let bounded contexts own their data and persistence rules explicitly.
- Keep transactions aligned with invariant ownership, not convenience alone.

## Use this when

- adding persistence to a domain model
- defining DTO or storage mappings
- reviewing whether a database shape is distorting the model

## Inputs

- aggregate or context definitions
- workflow descriptions
- storage or transport constraints
- read and write use cases

## Steps

### 1. Identify owned data by bounded context

For each context, name the data whose meaning it owns. Which data should its neighbors not edit directly?

### 2. Separate domain shapes from persistence shapes

List these separately:
- domain entities, value objects, and aggregates
- storage records or documents
- DTOs or wire payloads

### 3. Define mapping points

Locate both mappings: inbound from a storage or wire shape to the domain model, and outbound from the model to a storage or wire shape.

### 4. Align transactions with invariants

Which updates must stay consistent together? Which operations allow eventual consistency or can run asynchronously?

### 5. Decide whether read models should diverge

If read convenience is distorting the write model, note the need for projections, views, or separate read shapes.

### 6. Record ownership and contract notes

Record ownership, mapping boundaries, and storage independence expectations in the [output table](#output-shape) or a short note.

## Output shape

| Context | Owned data meaning | Mapping boundaries | Notes |
|---|---|---|---|
| Ordering | order state and fulfillment meaning | API payload ↔ order command; aggregate ↔ order record | no direct payment-owned updates |
| Payment | authorizations and provider outcomes | provider payload ↔ payment outcome; authorization ↔ payment record | provider detail stays local |

## Review questions

- Is persistence adapting to the model or reshaping it?
- Are mapping points easy to find?
- Which bounded context owns this data's meaning?
- Are read-side conveniences distorting write-side invariants?

## Related docs

- [Cross-context contracts and anti-corruption](10-cross-context-contract-and-anti-corruption-playbook.md)
- [Serialization, persistence, and data ownership](../principles/10-serialization-persistence-and-data-ownership.md)
- [Bounded contexts and boundaries](../principles/03-bounded-contexts-and-boundaries.md)
