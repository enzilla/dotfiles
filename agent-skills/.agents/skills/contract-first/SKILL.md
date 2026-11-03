---
name: contract-first
description: Define, change, and verify client-server contracts before implementation. Use for new endpoints, server actions, shared types, API response changes, database-backed features, or bugs caused by client/server drift.
---

# Contract first

Use this skill when a feature crosses a client/server boundary. The contract is the smallest useful agreement about inputs, outputs, errors, authorization expectations, side effects, and compatibility—not a full implementation plan.

## Contract workflow

1. Identify the user-visible operation and its caller(s).
2. Write the request shape, response shape, error categories, authentication requirement, authorization rule, pagination/filter semantics, and idempotency behavior.
3. Decide the source of truth used by the repository: OpenAPI, generated schema, shared TypeScript types, validator schemas, or an equivalent existing convention. Do not introduce a second source casually.
4. Add or update contract tests at the public boundary before wiring UI details.
5. Implement server behavior, then client integration, keeping adapters at each boundary.
6. Run type generation/validation and test an incompatible or malformed request deliberately.

## Rules

- Prefer explicit, stable domain names over leaking database table names or transport-specific quirks.
- Distinguish omitted, null, empty, and default values when they have different meaning.
- Model errors as a small stable vocabulary with field-level details where useful; do not make clients parse prose.
- Mark breaking changes and provide a compatibility or migration plan before implementation.
- Keep authorization requirements in the contract, but enforce them only on the server.
- Do not claim a contract is verified when only TypeScript compilation passed; runtime validation and behavior still matter.

## Handoff checklist

- caller and operation are named;
- request and response examples cover normal and edge cases;
- auth, authorization, and ownership rules are explicit;
- error categories and retry/idempotency behavior are explicit;
- contract tests cover success and rejection;
- client and server use the same versioned source of truth;
- generated artifacts, if any, are reproducible and not hand-edited.
