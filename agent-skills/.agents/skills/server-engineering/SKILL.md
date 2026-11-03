---
name: server-engineering
description: Implement and review APIs, services, edge functions, and database-backed server features with explicit trust boundaries, validation, authorization, reliable errors, and observable behavior. Use when changing backend code consumed by a client.
---

# Server engineering

Use this skill for API endpoints, server actions, edge functions, background jobs, database access, or backend changes that support a client. Make the trust boundary explicit: all client input is untrusted, and every authorization decision is enforced server-side.

## Before editing

- Map the request path, authentication mechanism, authorization rule, data stores, external services, and failure modes.
- Read the existing schema, migrations, route conventions, error format, and observability setup.
- Define the operation's input, output, side effects, and compatibility expectations. Use `contract-first` when the boundary is new or changing.

## Implementation rules

- Validate at the boundary and normalize data once. Reject unknown or malformed input where the contract requires it.
- Authorize every resource access using server-side identity and ownership/role checks. Never trust user IDs, roles, or permissions supplied by the client.
- Use least-privilege credentials and keep administrative keys out of client-visible code and logs.
- Make mutations idempotent when retries, mobile reconnects, webhooks, or queues can duplicate them. Use a stable operation/event key where appropriate.
- Use transactions or equivalent atomic boundaries for related writes. Define behavior when external side effects succeed but persistence fails.
- Return stable, intentional error categories without leaking stack traces, secrets, internal identifiers, or database details.
- Bound resource use: pagination, payload size, query complexity, timeouts, concurrency, and retry budgets should be deliberate.
- Preserve backward compatibility for existing clients or document the migration path before changing a response or required field.
- Log enough context to diagnose a request, but redact tokens, passwords, personal data, and full request bodies by default.

## Verification

Test authorization with both allowed and denied identities, validation with malformed input, duplicate mutation behavior, and the most important persistence invariant. Prefer integration tests through the public boundary; use unit tests for pure domain rules. Run schema/type checks and the repository's standard test and lint commands.

## Completion gate

Before declaring the server change done, confirm:

- input validation and authorization are enforced at the server boundary;
- the response and error contract are documented or covered by contract tests;
- retries and duplicate requests cannot corrupt state;
- secrets and sensitive data are not exposed in responses or logs;
- migrations, indexes, limits, and rollback implications were considered;
- tests prove both the intended success path and the highest-risk denial/failure path.
