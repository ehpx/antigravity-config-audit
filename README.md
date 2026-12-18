# Antigravity Configuration Audit Kit

A small, reusable setup for auditing and tidying Antigravity customizations across multiple independent repositories. It includes a detailed audit procedure, starter global customizations, a project list, and timestamped audit reports and backups.

## Quick start

1. Install Antigravity separately and make sure its CLI command, `agy`, is available.
2. Install the starter global customizations:

   ```sh
   ./install.sh
   ```

3. Edit [`projects.txt`](projects.txt) so each non-comment line points to a repository root. Use absolute paths or `~` paths; do not list individual source folders.
4. Start Antigravity CLI from this directory:

   ```sh
   agy
   ```

5. Ask it to run the audit:

   ```text
   Read MASTER-AUDIT.md and execute the complete audit using projects.txt. Follow the backup, isolation, and validation requirements.
   ```

The full procedure is in [`MASTER-AUDIT.md`](MASTER-AUDIT.md). Review it before running an audit: the procedure can modify Antigravity customization files in your global config and listed repositories.

## Installer

`install.sh` installs these templates into your home directory:

| Template | Destination |
| --- | --- |
| `template/AGENTS.md` | `~/.gemini/AGENTS.md` |
| `template/deliver-feature/SKILL.md` | `~/.gemini/config/skills/deliver-feature/SKILL.md` |
| `template/slice-to-progress/SKILL.md` | `~/.gemini/config/skills/slice-to-progress/SKILL.md` |

The installer uses Bash and standard system utilities; it does not install Antigravity or the optional audit tools, and it does not run an audit.

- Existing files with identical contents are left untouched.
- By default, conflicting existing files are **not overwritten**. The installer reports the skipped paths and exits with a non-zero status.
- To replace conflicting files, pass `--force`. Their previous contents are backed up under `backups/install-<timestamp>/`, preserving the paths relative to your home directory.
- Use `--dry-run` to preview changes, or `--help` to see all options.

Examples:

```sh
./install.sh --dry-run
./install.sh --force
```

## Audit inputs and outputs

- [`projects.txt`](projects.txt): one repository root per line; blank lines and lines beginning with `#` are ignored.
- [`MASTER-AUDIT.md`](MASTER-AUDIT.md): audit scope, safety requirements, validation, and report format.
- [`template/`](template/): starter global `AGENTS.md` and on-demand `deliver-feature` and `slice-to-progress` skills.
- `backups/<timestamp>/`: reversible copies made during an audit or by the installer. Ignored by Git.
- `reports/<timestamp>/`: global and per-repository audit reports. Ignored by Git.

The audit treats each repository independently, preserves pre-existing changes, avoids application source and dependency changes, and does not execute scripts found in existing customizations. It should report inaccessible repositories or checks that could not be verified rather than claiming success.

## Requirements

No additional tools are required by the installer. To perform the audit, install Antigravity and use its `agy` CLI.

These optional tools improve repository inspection when available:

```sh
brew install repomix rtk ripgrep fd jq
```

- `ripgrep` (`rg`) and `fd`: search and file discovery.
- `jq`: inspect and validate JSON.
- `repomix`: structural summaries for large modules.
- `rtk`: reduce noise in supported shell commands.

Make sure to have `rtk` enabled for Antigravity:

```sh
rtk init -g --agent antigravity # Option 1: System Wide
rtk init --agent antigravity    # Option 2: Per Workspace
```

The audit instructions tell the agent to fall back when a preferred tool is unavailable.

## License

This project is released under the [MIT License](LICENSE). You may use, modify, and redistribute it; include the copyright and license notice with copies or substantial portions.
