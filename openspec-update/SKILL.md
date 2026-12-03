---
name: openspec-update
description: Update the Homebrew OpenSpec CLI and refresh the installed skills.
disable-model-invocation: true
---

# Update OpenSpec

1. Pick the refresh location. For skills kept in a project, use that project's root. For shared skills in `~/.agents/skills/`, use the home directory. Check where the OpenSpec skills are installed and ask if the intended scope is unclear. If the CLI or setup is missing, point to `/skill:openspec-init` and stop.
2. For `--dry-run`, run only `openspec update --dry-run` from that location. Report the plan and stop.
3. For a real update, run `brew upgrade openspec` only if the active `openspec` executable is from Homebrew and the user did not pass `--no-cli`. Before upgrading, say that it changes the CLI for every project. Leave other installation methods alone.
4. Check `openspec --version`. For a project-local refresh, stop if the version is older than 2.3: it can also modify shared skills. Run `OPENSPEC_NO_UPDATE_CHECK=1 openspec update` from the chosen location and keep the current scope.
5. Report the CLI version, what OpenSpec refreshed, and any failures. Ask the user to run `/reload` in Pi.
