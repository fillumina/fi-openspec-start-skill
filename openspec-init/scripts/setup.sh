#!/bin/sh
# OpenSpec project setup: make sure the CLI exists, then initialize a project.
#
# Usage: setup.sh [project-dir] [--tools <ids>] [--force] [--confirm] [--no-install]
#   project-dir  Folder to set up. Default: current directory.
#   --tools      Comma-separated tool ids for openspec init. Default: pi
#   --force      Pass --force to openspec init: remove 1.x leftovers without asking.
#   --confirm    Proceed even when the folder holds no recognizable project files.
#   --no-install Fail instead of installing a missing CLI with brew.
set -eu

path=.
tools=pi
force=0
confirm=0
install=1

usage() {
  sed -n '2,9p' "$0" | sed -e 's/^#//' -e 's/^ //'
}

while [ $# -gt 0 ]; do
  case "$1" in
    --tools) shift; tools="${1:-}" ;;
    --force) force=1 ;;
    --confirm) confirm=1 ;;
    --no-install) install=0 ;;
    -h|--help) usage; exit 0 ;;
    -*) printf 'setup: unknown option: %s\n' "$1" >&2; exit 2 ;;
    *) path="$1" ;;
  esac
  shift
done

target=$(CDPATH= cd -- "$path" 2>/dev/null && pwd) || {
  printf 'setup: no such directory: %s\n' "$path" >&2
  exit 2
}

case "$target" in
  "$HOME" | /tmp | /var/tmp | /)
    printf 'setup: refusing to initialize in %s: not a project directory\n' "$target" >&2
    exit 2
    ;;
esac

if [ "$confirm" != 1 ]; then
  found=0
  for marker in .git package.json pyproject.toml go.mod Cargo.toml composer.json Makefile build.gradle pom.xml src; do
    if [ -e "$target/$marker" ]; then
      found=1
      break
    fi
  done
  if [ "$found" = 0 ]; then
    printf 'setup: no project files in %s. Confirm the folder with the user, then re-run with --confirm.\n' "$target" >&2
    exit 2
  fi
fi

if command -v openspec >/dev/null 2>&1; then
  printf 'CLI already present: %s (%s)\n' "$(openspec --version 2>&1 | head -1)" "$(command -v openspec)"
elif [ "$install" = 1 ]; then
  if ! command -v brew >/dev/null 2>&1; then
    printf 'setup: openspec is not installed and brew is not on PATH.\n' >&2
    printf 'Install the CLI another way: https://openspec.dev/docs/installation\n' >&2
    exit 3
  fi
  printf 'Installing openspec with brew...\n'
  brew install openspec || {
    printf 'setup: brew install openspec failed\n' >&2
    exit 3
  }
else
  printf 'setup: openspec is not installed and --no-install was given.\n' >&2
  exit 3
fi

if ! command -v openspec >/dev/null 2>&1; then
  printf 'setup: openspec is still not on PATH after installing. Add its bin folder to PATH, then re-run.\n' >&2
  exit 3
fi

legacy=$(
  {
    for dir in "$HOME/.pi/agent/prompts" "$HOME/.pi/prompts" "$HOME/.codex/prompts"; do
      for f in "$dir"/opsx-*.md; do
        if [ -e "$f" ]; then printf '%s\n' "$f"; fi
      done
    done
    for d in "$target"/*/commands/openspec "$target"/.*/commands/openspec; do
      if [ -d "$d" ]; then printf '%s\n' "$d"; fi
    done
    for f in "$target"/AGENTS.md "$target"/CLAUDE.md; do
      if [ -f "$f" ] && grep -q -e 'opsx:' -e 'openspec-propose' "$f"; then
        printf '%s\n' "$f"
      fi
    done
    true
  } 2>/dev/null
)

if [ -n "$legacy" ] && [ "$force" != 1 ]; then
  printf 'setup: possible OpenSpec 1.x leftovers found. openspec init deletes them without asking:\n' >&2
  printf '%s\n' "$legacy" >&2
  printf 'Ask the user, then re-run with --force.\n' >&2
  exit 4
fi

printf 'Initializing OpenSpec in %s for tools: %s\n' "$target" "$tools"
if [ "$force" = 1 ]; then
  openspec init "$target" --tools "$tools" --force --no-animation
else
  openspec init "$target" --tools "$tools" --no-animation
fi

printf '\n--- what is in place now ---\n'
printf 'CLI: %s (%s)\n' "$(openspec --version 2>&1 | head -1)" "$(command -v openspec)"
if [ -d "$target/openspec" ]; then
  printf 'OpenSpec root: %s\n' "$target/openspec"
fi
for d in "$target/.pi/skills" "$target/.pi/prompts"; do
  if [ -d "$d" ]; then
    printf '%s: %s file(s)\n' "$d" "$(find "$d" -type f | wc -l | tr -d ' ')"
  fi
done
if [ ! -d "$target/.pi/skills" ] && [ ! -d "$target/.pi/prompts" ]; then
  printf 'No pi skill or prompt files in %s: init configured the tools you passed, so read the list above.\n' "$target"
fi
printf '\nNext: start pi in %s, or run /reload there, then accept the project-trust prompt.\n' "$target"
printf 'Invoke OpenSpec as /skill:openspec-propose <idea> or /opsx-propose <idea>.\n'
