#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run] [--force] [--help]

Install the starter Antigravity customizations into ~/.gemini.
Existing files are preserved unless --force is given. Replaced files are
backed up under backups/install-<timestamp>/.

Options:
  --dry-run  Show the actions without changing files
  --force    Back up and replace conflicting existing files
  --help     Show this help
EOF
}

DRY_RUN=0
FORCE=0
SKIPPED=0
BACKUP_ROOT=""

while (($#)); do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    --force) FORCE=1 ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

if [[ -z "${HOME:-}" ]]; then
  printf 'Error: HOME is not set.\n' >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ensure_backup_root() {
  if [[ -n "$BACKUP_ROOT" ]]; then
    return
  fi

  local timestamp
  local suffix
  timestamp="$(date '+%Y%m%d-%H%M%S')"
  BACKUP_ROOT="$SCRIPT_DIR/backups/install-$timestamp"
  if [[ -e "$BACKUP_ROOT" ]]; then
    suffix=1
    while [[ -e "$BACKUP_ROOT-$suffix" ]]; do
      suffix=$((suffix + 1))
    done
    BACKUP_ROOT="$BACKUP_ROOT-$suffix"
  fi
  mkdir -p "$SCRIPT_DIR/backups"
  mkdir "$BACKUP_ROOT"
}

install_file() {
  local source="$1"
  local destination="$2"
  local home_relative_path="$3"
  local temporary_file

  if [[ ! -f "$source" ]]; then
    printf 'Error: template not found: %s\n' "$source" >&2
    return 1
  fi

  if [[ -L "$destination" ]]; then
    printf 'Error: refusing to replace symlink: %s\n' "$destination" >&2
    return 1
  fi

  if [[ -e "$destination" && ! -f "$destination" ]]; then
    printf 'Error: destination exists and is not a regular file: %s\n' "$destination" >&2
    return 1
  fi

  if [[ -f "$destination" ]] && cmp -s "$source" "$destination"; then
    printf 'Unchanged: %s\n' "$destination"
    return
  fi

  if [[ "$DRY_RUN" -eq 1 ]]; then
    if [[ -f "$destination" && "$FORCE" -eq 0 ]]; then
      printf 'Would skip existing file (use --force to replace): %s\n' "$destination"
    elif [[ -f "$destination" ]]; then
      printf 'Would back up and replace: %s\n' "$destination"
    else
      printf 'Would install: %s\n' "$destination"
    fi
    return
  fi

  if [[ -f "$destination" && "$FORCE" -eq 0 ]]; then
    printf 'Skipped existing file (use --force to replace): %s\n' "$destination"
    SKIPPED=$((SKIPPED + 1))
    return
  fi

  if [[ -f "$destination" ]]; then
    ensure_backup_root
    mkdir -p "$BACKUP_ROOT/$(dirname "$home_relative_path")"
    cp -p "$destination" "$BACKUP_ROOT/$home_relative_path"
    printf 'Backed up: %s\n' "$destination"
  fi

  mkdir -p "$(dirname "$destination")"
  temporary_file="$(mktemp "${destination}.tmp.XXXXXX")"
  if ! cp -p "$source" "$temporary_file"; then
    rm -f "$temporary_file"
    return 1
  fi
  if ! mv -f "$temporary_file" "$destination"; then
    rm -f "$temporary_file"
    return 1
  fi
  printf 'Installed: %s\n' "$destination"
}

install_file \
  "$SCRIPT_DIR/template/AGENTS.md" \
  "$HOME/.gemini/AGENTS.md" \
  ".gemini/AGENTS.md"
install_file \
  "$SCRIPT_DIR/template/deliver-feature/SKILL.md" \
  "$HOME/.gemini/config/skills/deliver-feature/SKILL.md" \
  ".gemini/config/skills/deliver-feature/SKILL.md"
install_file \
  "$SCRIPT_DIR/template/slice-to-progress/SKILL.md" \
  "$HOME/.gemini/config/skills/slice-to-progress/SKILL.md" \
  ".gemini/config/skills/slice-to-progress/SKILL.md"

if [[ "$DRY_RUN" -eq 1 ]]; then
  printf 'Dry run complete.\n'
elif [[ "$SKIPPED" -gt 0 ]]; then
  printf 'No files were overwritten; %s conflicting file(s) were skipped. Re-run with --force to back them up and replace them.\n' "$SKIPPED" >&2
  exit 1
else
  printf 'Installation complete.\n'
  if [[ -n "$BACKUP_ROOT" ]]; then
    printf 'Backups: %s\n' "$BACKUP_ROOT"
  fi
fi
