---
name: client-engineering
description: Build and review client applications with explicit UI states, typed data boundaries, resilient networking, accessible interactions, and platform-appropriate behavior. Use for React, React Native, Expo, mobile, or browser client features that consume a backend.
---

# Client engineering

Use this skill when implementing or reviewing a client feature that talks to a server. Optimize for an honest user experience: every async operation has a visible state, every server failure is actionable, and client code does not silently invent backend behavior.

## Before editing

- Inspect the existing navigation, data-fetching, authentication, storage, and error-reporting patterns.
- Identify the public user flow and the server operations it needs.
- Reuse the project's components, tokens, and platform conventions before introducing new abstractions.
- If the server contract is unclear or changing, use `contract-first` before wiring the client.

## Implementation rules

- Model loading, success, empty, partial, offline, unauthorized, validation, conflict, and unexpected-error states where they can occur.
- Keep transport concerns at a boundary. Screens and components should consume domain-shaped data and explicit errors, not parse raw responses repeatedly.
- Treat authentication and authorization separately: a logged-in client is not proof that an operation is allowed.
- Make retries deliberate. Retry safe, transient operations only; never blindly retry mutations without an idempotency strategy.
- Prevent stale responses from overwriting newer state. Cancel requests or compare request identity when the platform supports it.
- Keep secrets out of the client bundle and local logs. Public configuration is not a secret, but service-role credentials are.
- For mobile, consider interrupted connectivity, app backgrounding, keyboard/input behavior, safe areas, permissions, and platform back navigation.
- Preserve accessibility: labels, focus order, touch targets, contrast, dynamic text, and meaningful error announcements.

## Verification

Test the public flow through its boundary, not only component snapshots. Cover at least one happy path and the highest-risk failure path for each new server operation. Run the repository's typecheck, lint, and tests before handoff and report what was actually run.

## Completion gate

Before declaring the feature done, confirm:

- the UI has no unhandled async state;
- unauthorized, validation, conflict, and offline behavior are intentional;
- request/response types match the current contract;
- sensitive values are not persisted or logged accidentally;
- the main flow works after a cold start and after a failed request;
- tests exercise behavior through public interfaces.
