---
name: deliver-feature
description: Plan, implement, and verify a feature using the current project's architecture and conventions. Use when asked to build, extend, or modify product functionality.
---

# Deliver Feature

## Workflow

1. Understand the requirements and inspect the relevant implementation, tests, and project AGENTS.md.

2. Form a concise implementation plan covering:
   - Files and components likely to change.
   - Architectural fit and important design decisions.
   - Relevant edge cases and failure modes.

3. Proceed autonomously when requirements and implementation are clear.

   Obtain approval before unresolved high-impact decisions, breaking API or data contracts, security-sensitive changes, destructive data operations, or major architectural changes.

4. Implement using existing project patterns. Avoid unrelated refactoring and unnecessary dependencies.

5. Verify proportionally:
   - Start with targeted tests.
   - Run applicable lint and type checks.
   - Run broader tests and builds when warranted by scope or risk.
   - Use the exact project commands from AGENTS.md.
   - Fix failures caused by the implementation.

6. Review the final diff for correctness, unintended changes, and consistency.

## Final Report

Provide exactly five concise lines:

1. Changes: what was implemented.
2. Architecture: important decisions.
3. Files: main files affected.
4. Verification: commands and actual results.
5. Follow-up: remaining manual steps or known limitations.

Never claim a test, build, or check succeeded unless its result confirms success.