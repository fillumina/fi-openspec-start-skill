---
name: openspec-init
description: "Set OpenSpec up in a project: install the CLI with Homebrew when missing, then run openspec init."
disable-model-invocation: true
---

# Initialize an OpenSpec project

1. Name the project root. If the target is unclear or does not look like a project, confirm it with the user before continuing.
2. Check for legacy `opsx-*.md` prompts in `~/.pi/agent/prompts/`, `~/.pi/prompts/`, and `~/.codex/prompts/`, and for old `commands/openspec/` directories or OpenSpec marker blocks in the project's `AGENTS.md` or `CLAUDE.md`. If you find any, list them and get approval first. Non-interactive `openspec init` can remove legacy files even without `--force`.
3. If `openspec` is not on `PATH`, run `brew install openspec`. If Homebrew is unavailable or the install fails, stop and report it. Run `openspec --version` to verify the CLI before initializing.
4. From the project root, run `openspec init --tools pi`. Add other tool IDs if the user requests them. For a new setup, use the default shared skills unless the user asks for `--scope project`. Leave an existing scope in place.
5. Report what OpenSpec actually installed and where. Ask the user to run `/reload` in Pi and use `/skill:openspec-propose <idea>` if that skill was installed.
