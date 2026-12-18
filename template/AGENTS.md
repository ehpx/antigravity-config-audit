# Personal Working Preferences

- Prefer the smallest correct solution. Avoid unnecessary abstractions, dependencies, and refactoring.
- Inspect existing code and patterns before changing anything. Reuse established conventions.
- Prefer `rg` for searching, `fd` for file discovery, and `jq` for targeted JSON inspection. Fall back when unavailable.
- Use `rtk` for supported noisy shell commands when installed. Preserve meaningful errors and exit codes; inspect full logs only when debugging requires them.
- Use `repomix --compress` for structural orientation of large modules, not as a substitute for inspecting implementation details.
- Write self-documenting code. Comments explain non-obvious why decisions, invariants, or workarounds, never what the code does.
- Run verification proportional to the change. Never claim checks passed unless they actually completed successfully.
- Maintain a concise PROGRESS.md only for work that genuinely spans sessions.

## General Approach

- Optimize for correctness, maintainability, and low complexity.
- Avoid duplicating information already available in project instructions.
- State assumptions and unresolved issues explicitly.
- Do not silently introduce breaking changes or destructive operations.
