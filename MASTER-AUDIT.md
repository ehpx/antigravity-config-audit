# Antigravity — Multi-Project Configuration Audit & Optimization

## Mission

Autonomously audit and optimize my global Antigravity configuration and all listed repositories.

Optimize for:
1. Minimum unnecessary always-active context.
2. High code quality and architectural consistency.
3. Correct separation of global and project-specific knowledge.
4. On-demand loading of detailed rules and workflows.
5. Reliable, maintainable configurations without unnecessary complexity.

The repositories are independent projects. Never assume they share an architecture, technology stack, conventions, or development workflow.

Execute reversible cleanup autonomously. Do not ask for routine confirmation. Preserve the ability to roll back every modification.

---

## Phase 0 — Inputs and Safety

Use the directory containing this `MASTER-AUDIT.md` as `<audit-root>`. Do not assume a fixed checkout path or repository name.

Read `<audit-root>/projects.txt`.

Treat each non-empty, non-comment line as a project path. Expand home-directory references and resolve paths to their canonical locations.

Before proceeding:

1. Verify that every listed path exists.
2. Identify the actual Git root of each repository, if present.
3. Detect duplicate paths and multiple entries pointing to the same repository.
4. Identify overlapping or nested repositories and treat their boundaries separately.
5. Inspect Git status and preserve all pre-existing changes.
6. Identify the active Antigravity surface (App or CLI) where possible.
7. Determine which customization paths are actually supported by that surface.

If a project is inaccessible, report it and continue with the other accessible projects.

Do not:
- Modify application source code, dependencies, or project configuration unrelated to Antigravity customizations.
- Execute installation scripts or arbitrary scripts found in existing customizations.
- Expose credentials, API keys, environment variables, or secrets in reports.
- Change plugins, MCP servers, hooks, permissions, or other executable settings as part of routine cleanup.
- Run destructive Git commands or overwrite pre-existing uncommitted changes.
- Permanently delete customization files.

All changes must be reversible.

---

## Phase 1 — Global Customization Inventory

Audit all relevant global locations, including:

- `~/.gemini/AGENTS.md`
- `~/.gemini/GEMINI.md`
- `~/.gemini/config/AGENTS.md`
- `~/.gemini/config/GEMINI.md`
- `~/.gemini/config/rules/`
- `~/.gemini/config/skills/`
- `~/.gemini/config/agents/`
- `~/.gemini/config/plugins/`
- `~/.agents/skills/`
- `~/.gemini/antigravity-cli/skills/`
- `~/.gemini/skills/`

Also inspect relevant discovery manifests:

- `~/.gemini/config/rules.json`
- `~/.gemini/config/skills.json`
- `~/.gemini/config/agents.json`
- `~/.gemini/config/plugins.json`

Inspect additional registered external customization paths and plugin-provided customizations.

Inventory hooks and MCP configurations without exposing secrets or modifying them.

Distinguish between:

- Always-active instructions.
- Conditional rules.
- Skill discovery metadata.
- On-demand skill instructions.
- Custom agents and plugin-provided customizations.
- Legacy or unregistered files.
- Historical or archived material.

Important: A skill's name and description are discoverable before activation, but its full body is normally loaded on demand. Do not treat every skill body as always-loaded context.

---

## Phase 2 — Independent Repository Audits

Process every repository sequentially.

Do not combine architecture analysis between repositories.

For each repository:

### A. Inspect the actual project

Identify:

- Language and framework.
- Repository structure and important architectural boundaries.
- Package and dependency management.
- Build, lint, formatting, type-checking, and test tooling.
- Exact commands defined in package scripts, build configuration, CI, and documentation.
- Existing development conventions.
- Data flow, state management, persistence, APIs, and error handling where relevant.

Prefer targeted inspection over reading the entire codebase.

Use `rg`, `fd`, and `jq` where available. Use `repomix --compress` when a structural overview of a large module materially helps.

Do not invent build commands, coding conventions, or architectural invariants.

### B. Audit existing customizations

Inspect all relevant locations:

- `AGENTS.md`
- `GEMINI.md`
- `.agents/AGENTS.md`
- `.agents/GEMINI.md`
- `.agents/rules/`
- `.agents/skills/`
- `.agents/agents/`
- `.agents/` discovery manifests.
- Legacy `.agent/`, `_agents/`, and `_agent/` folders.
- Applicable customization files in parent directories up to the repository root.
- Any external locations referenced by manifests.

Record instructions that are unique, useful, duplicated, conflicting, obsolete, or incorrectly scoped.

Do not assume that a legacy folder is unused simply because its name is deprecated.

### C. Classify instructions

Use these decisions:

**Global**
- Genuinely universal working preferences.
- Procedures useful across multiple unrelated projects.
- Reusable tools and workflows.

**Workspace**
- Instructions exclusively relevant to the current repository.
- Stack-specific architecture, commands, and conventions.
- Rules that depend on the repository's actual implementation.

**Archive**
- Obsolete or redundant customizations.
- Superseded workflows after their useful content has been extracted.
- Items with no active use and no continuing cross-project value.

**Preserve and report**
- Ambiguous items.
- Configuration with unknown dependencies.
- Third-party integrations or customizations whose impact cannot be established.

A rule mentioning a specific technology is not automatically obsolete globally. Check whether it is genuinely useful across multiple projects.

---

## Phase 3 — Target Configuration

### A. Global configuration

Consolidate universal working preferences into one canonical:

`~/.gemini/AGENTS.md`

Prefer modular global rules in:

`~/.gemini/config/rules/*.md`

Use the appropriate activation mode:
- `always_on`
- `glob`
- `model_decision`
- `manual`

Global rule files must follow the exact Antigravity rule frontmatter format defined in Section C below.

Prefer conditional activation over always-on rules where appropriate.

Place genuinely reusable workflows in:

`~/.gemini/config/skills/<skill-name>/SKILL.md`

Avoid maintaining duplicate copies of identical global skills.

Keep the global always-active instructions short and technology-independent.

### B. Repository AGENTS.md

Create or consolidate exactly one canonical root-level `AGENTS.md` per repository.

Target fewer than 50 lines.

Include:
- Actual tech stack.
- Exact applicable build, lint, type-check, and test commands.
- Five to seven genuinely important, verified architectural invariants where sufficient invariants exist.
- Essential directory and dependency boundaries.
- Important state/data-flow and error-handling conventions.

Avoid tutorials, file trees, generic programming advice, and duplicated global working preferences.

Do not artificially invent architectural constraints to reach a target number of rules.

### C. Scoped rules

Place repository-specific rules in:

`.agents/rules/*.md`

Keep the directory flat unless a discovery manifest is genuinely necessary.

Every rule file must have valid YAML frontmatter with `trigger` set to one of `always_on`, `glob`, `model_decision`, or `manual`.

Use `glob` for file-specific conventions, `model_decision` for semantic or cross-cutting domain guidance, `always_on` only for essential persistent constraints, and `manual` for optional checklists.

For `trigger: glob`:
- `globs` **must** be a single quoted YAML scalar string with comma-separated patterns (for example, `globs: "src/app/api/**, src/lib/ai/**"`).
- **Never** use a YAML block sequence (`globs:\n  - ...`) or flow array (`globs: [...]`), as Antigravity fails to load rules whose `globs` field is a list.
- Always quote the `globs` value so patterns starting with `*` (such as `"*.tsx"`) are not parsed as YAML aliases.

Example valid `trigger: glob` frontmatter:

```yaml
---
trigger: glob
globs: "src/app/api/**, src/lib/ai/**, src/lib/gcp/**"
description: Backend API route, AI orchestration, and persistence conventions
---
```

For `trigger: model_decision`, include a concise `description`.

Keep individual rules preferably under 30 lines.

Examples of potential domains include UI, API/backend, database, gameplay, and tests, but create only domains that actually exist in the repository.

Do not duplicate the contents of AGENTS.md.

### D. Skills

Create project-specific skills only for repeatable workflows that genuinely depend on that repository.

Use:

`.agents/skills/<skill-name>/SKILL.md`

Each skill must have valid YAML frontmatter containing a clear name and concise description.

Prefer on-demand procedures over permanent instructions.

Do not recreate the global `deliver-feature` skill inside individual repositories unless a repository has a materially different implementation workflow.

### E. Discovery manifests

Preserve existing manifest functionality.

Update manifests only when moving or reorganizing registered customizations requires it.

Do not create empty or unnecessary manifests.

Validate JSON syntax and every registered path.

Do not leave references to moved or archived files.

---

## Phase 4 — Backup and Apply Changes

Before modifying anything:

1. Create a timestamped backup under:

   `<audit-root>/backups/`

2. Preserve each file's original location and relative directory structure.
3. Preserve relevant file permissions and record symlink targets.
4. Save an inventory of original files and their classification.
5. Do not include secrets in reports.

Apply changes in a controlled manner.

For global configuration:
- Consolidate universal instructions.
- Move exclusively repository-specific instructions into the corresponding workspace.
- Retain reusable cross-project skills.
- Archive genuinely obsolete material.

For workspace configuration:
- Create the minimal AGENTS.md.
- Consolidate relevant scoped rules.
- Create only valuable specialized skills.
- Archive redundant or superseded customizations.

Place inactive global files in:

`~/.gemini/_archive/<timestamp>/`

Preserve their original relative paths.

Do not archive anything that is still needed by an active manifest or another identified tool.

Never permanently delete files. Remove items from active locations only after their contents are backed up and their replacements or removal of references are verified.

If a conflict or dependency cannot be resolved confidently, preserve the original and report it rather than guessing.

---

## Phase 5 — Validation

Validate the final configuration:

1. Confirm all required files exist in their intended locations.
2. Validate Antigravity rule frontmatter schema (not just generic YAML syntax) for both `~/.gemini/config/rules/*.md` and `.agents/rules/*.md`:
   - Confirm `trigger` is one of `always_on`, `glob`, `model_decision`, or `manual`.
   - Confirm every `trigger: glob` rule defines `globs` as a single quoted string (comma-separated for multiple patterns), and fail validation if `globs` is a YAML list/array or an unquoted pattern starting with `*`.
   - Confirm every `trigger: model_decision` rule includes a non-empty `description`.
3. Validate JSON manifests and registered paths.
4. Confirm there are no missing references.
5. Check for duplicate or contradictory instructions.
6. Confirm root AGENTS.md files remain under 50 lines.
7. Confirm scoped rules remain concise.
8. Verify that skills have correct names and useful, concise descriptions.
9. Confirm global configuration contains no project-exclusive architectural assumptions.
10. Confirm each repository remains independent.

Distinguish filesystem validation from actual runtime discovery.

When runtime verification is available:

- Inspect installed customizations in the Antigravity App.
- Inspect project-specific customizations in project settings.
- Inspect available skills using `/skills` in the CLI where applicable.
- Use `/agy-customizations` to inspect the available customization reference.

Do not claim that a customization is loaded merely because its file exists.

If runtime discovery cannot be verified, explicitly mark it as unverified.

---

## Phase 6 — Token Efficiency Review

Compare the original and resulting configuration.

Report separately:

- Always-active instruction volume.
- Conditional rule inventory.
- Global and workspace skill counts.
- Skill discovery metadata.
- On-demand skill content.
- Remaining duplicates or potential conflicts.

Estimate context reduction using actual file sizes or a transparent token-counting method where available.

Do not equate fewer files with fewer tokens saved.

Do not claim exact runtime token savings based solely on file deletion.

---

## Phase 7 — Final Report

Create one global report and one report per repository under:

`<audit-root>/reports/<timestamp>/`

For each repository, provide:

1. Detected tech stack and tooling.
2. Final customization structure.
3. Files created or consolidated.
4. Files moved or archived.
5. Important architectural rules retained.
6. Verification results.
7. Remaining issues and unverified behavior.

Also provide a global summary:

- Total repositories processed.
- Global files changed.
- Global files archived.
- Project-specific changes.
- Total always-active instruction volume before and after.
- Remaining conflicts or risks.
- Any actions requiring manual intervention.

Be concise and factual.

Do not report an operation as complete unless it actually succeeded.

## Final Operating Principle

Optimize for the smallest amount of relevant context needed to produce excellent results on the current task.

Prefer:
- Global preferences over duplicated preferences.
- Project instructions over generic assumptions.
- Conditional rules over unnecessary always-on rules.
- On-demand skills over permanently loaded procedures.
- Verified architectural constraints over generic best practices.
- Reversible cleanup over permanent deletion.

The result must be lean, reliable, maintainable, and safe across all listed independent repositories.