#!/bin/sh
# OpenSpec refresh: upgrade the CLI where Homebrew owns it, then regenerate a project's files.
#
# Usage: update.sh [project-dir] [--dry-run] [--force] [--no-cli]
#   project-dir  Folder already initialized with openspec init. Default: current directory.
#   --dry-run    Report what openspec update would change; write nothing.
#   --force      Pass --force to openspec update: regenerate even when files are current.
#   --no-cli     Skip the CLI upgrade; refresh this project's files only.
set -eu

path=.
dry_run=0
force=0
cli=1

usage() {
  sed -n '2,8p' "$0" | sed -e 's/^#//' -e 's/^ //'
}

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) dry_run=1 ;;
    --force) force=1 ;;
    --no-cli) cli=0 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'update: unknown option: %s\n' "$1" >&2; exit 2 ;;
    *) path="$1" ;;
  esac
  shift
done

target=$(CDPATH= cd -- "$path" 2>/dev/null && pwd) || {
  printf 'update: no such directory: %s\n' "$path" >&2
  exit 2
}

if [ ! -d "$target/openspec" ]; then
  printf 'update: %s has no openspec/ folder: not an OpenSpec project.\n' "$target" >&2
  printf 'Set it up with the openspec-init skill instead.\n' >&2
  exit 5
fi

if ! command -v openspec >/dev/null 2>&1; then
  printf 'update: openspec is not on PATH. Install it with the openspec-init skill.\n' >&2
  exit 3
fi

before=$(openspec --version 2>&1 | head -1)
printf 'CLI before: %s (%s)\n' "$before" "$(command -v openspec)"

if [ "$cli" = 1 ]; then
  if brew list --formula --versions openspec >/dev/null 2>&1; then
    printf 'Upgrading with brew...\n'
    brew upgrade openspec || printf 'update: brew upgrade failed; continuing with the installed CLI\n' >&2
  else
    printf 'CLI is not installed by brew, so this script leaves it alone.\n'
    openspec version --check 2>&1 | head -5 || true
  fi
fi

printf 'CLI after: %s\n' "$(openspec --version 2>&1 | head -1)"

args=""
if [ "$dry_run" = 1 ]; then args="$args --dry-run"; fi
if [ "$force" = 1 ]; then args="$args --force"; fi

printf 'Regenerating instruction files for %s\n' "$target"
# shellcheck disable=SC2086
openspec update "$target" $args

printf '\n--- what is in place now ---\n'
for d in "$target/.pi/skills" "$target/.pi/prompts"; do
  if [ -d "$d" ]; then
    printf '%s: %s file(s)\n' "$d" "$(find "$d" -type f | wc -l | tr -d ' ')"
  fi
done
if [ ! -d "$target/.pi/skills" ] && [ ! -d "$target/.pi/prompts" ]; then
  printf 'No pi skill or prompt files in %s: this project is configured for other tools.\n' "$target"
fi
printf '\nNext: restart pi in %s, or run /reload there, so the refreshed files load.\n' "$target"
printf 'A CLI upgrade affects every project: run openspec update in the others too.\n'
