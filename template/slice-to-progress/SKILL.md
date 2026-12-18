---
name: slice-to-progress
description: Break a large feature, refactor, or project idea into small, independent PR-sized slices and write them to PROGRESS.md. Use when the user asks to slice, scope, break down, or plan a big idea across multiple sessions or fresh agent runs.
---

# Slice To Progress

Break a large idea into independent, PR-sized execution slices saved to `PROGRESS.md` so each slice runs cleanly in one fresh agent session.

## When to Use

- The user presents a large feature, refactor, or multi-step idea that will span multiple sessions.
- The user asks to break work into PR-sized tasks, slices, or `PROGRESS.md`.

## Steps

1. Inspect only the relevant repository entry points, `AGENTS.md`, and test configuration to ground file paths and verification commands.
2. Split the idea into vertical, independently mergeable slices ordered by dependency.
   - Cap each slice at roughly 1 to 5 files.
   - Assign one exact, fast verification command per slice (under ~2 minutes).
   - Keep each slice focused on one concrete outcome with a clear pass/fail check.
   - Do not invent file paths, commands, or architectural constraints that are not confirmed in the repo.
3. Write `PROGRESS.md` at the repository root using this compact format:

```markdown
# Progress: <Feature/Goal>

## Constraints
- <Fixed constraint or boundary, max 3-5 bullets>

## Slices
- [ ] **S1: <Short imperative title>**
  - Files: `<path1>`, `<path2>`
  - Verify: `<exact test/lint/build command>`
  - Done when: <concrete pass/fail criteria>
- [ ] **S2: <Short imperative title>**
  - Files: `<path1>`, `<path2>`
  - Verify: `<exact test/lint/build command>`
  - Done when: <concrete pass/fail criteria>
```

4. Report the slice count, file written (`PROGRESS.md`), and the exact handoff prompt to run slice 1 in a fresh session, referencing `deliver-feature` once:
   - "Read `PROGRESS.md` and execute S1 using `deliver-feature`. Update `PROGRESS.md` when verified."

## Gotchas

- Never start implementing slices in the planning session. Keep the session strictly read-only aside from writing `PROGRESS.md`.
- Avoid vague slices like "Build backend" or "Add tests later." Every slice must include its own verification check.
- Delete or archive `PROGRESS.md` once the final slice is merged so it does not become stale context.
