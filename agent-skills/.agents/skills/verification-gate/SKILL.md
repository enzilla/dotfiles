---
name: verification-gate
description: Verify implementation work with proportionate evidence before handoff. Use after feature work, bug fixes, client-server changes, migrations, refactors, or when someone asks whether a change is actually complete.
---

# Verification gate

Use this skill at the end of implementation work. The goal is a compact evidence trail that matches the risk of the change, not a ritual checklist detached from the code.

## Gate

1. Inspect the diff and identify changed behavior, interfaces, data, and deployment assumptions.
2. Select the smallest meaningful checks: formatter/lint, typecheck, unit tests, integration or contract tests, migration checks, and a focused manual flow where automation cannot cover the risk.
3. Run the repository's documented commands. If a check cannot run, state why and what remains unverified.
4. For client-server work, verify one success path and one meaningful rejection or failure path end-to-end.
5. Re-read the diff for accidental scope expansion, debug output, secrets, generated-file drift, and missing error states.
6. Report commands, outcomes, relevant warnings, and residual risk. Never convert an unrun check into a claim of success.

## Risk guidance

- UI-only change: typecheck/lint plus focused component or flow verification.
- Business logic change: behavior tests covering boundary cases and regressions.
- API or auth change: contract tests, allowed/denied authorization cases, validation, and error-shape checks.
- Database or migration change: migration validation, invariant checks, rollback/compatibility review, and representative integration tests.
- Dependency or build change: clean install/build or the closest reproducible CI command.

## Completion gate

A change is ready only when the implementation is in scope, the critical behavior is tested, failures are intentional, and the handoff distinguishes verified facts from assumptions or remaining risk.
