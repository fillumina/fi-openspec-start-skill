---
name: openspec-update
description: Upgrade the OpenSpec CLI and regenerate a project's skill and command files.
disable-model-invocation: true
---

# Update an OpenSpec project

Run this skill's script by absolute path from the skill directory:

```bash
<skill-dir>/scripts/update.sh [project-dir] [--dry-run] [--force] [--no-cli]
```

## Steps

1. Confirm the target has an `openspec/` folder and name it. This skill refreshes an existing setup; it never creates one.
2. Run the script. `--no-cli` skips the CLI upgrade, `--dry-run` reports without writing.
3. Report the CLI version before and after, the update output, and any tool whose files were skipped.
4. Remind them to restart pi in that folder, or `/reload`, so the refreshed files load, and that a CLI upgrade means every other project needs its own `openspec update`.

## Stops

- Exit 5 means no `openspec/` folder exists. Offer `openspec-init` instead; do not hand-create the folder.
- Exit 3 means the CLI is not on PATH. Point at `openspec-init`.
- When the CLI was not installed by brew, the script prints `openspec version --check` and does not upgrade. Relay the command it suggests and let the user run it.
- A brew upgrade replaces the CLI for every project on this machine. Say so before running it when the user asked only about one project.
