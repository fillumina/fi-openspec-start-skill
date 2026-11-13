---
name: openspec-init
description: Set OpenSpec up in a project: install the CLI with Homebrew when missing, then run openspec init.
disable-model-invocation: true
---

# Initialize an OpenSpec project

Run this skill's script by absolute path from the skill directory:

```bash
<skill-dir>/scripts/setup.sh [project-dir] [--tools <ids>] [--force] [--confirm]
```

## Steps

1. Pick the project directory: the repository root the user is working in, not the current folder when they differ. Name your choice in one line and let them correct it.
2. Run the script. Tools default to `pi`; pass `--tools claude,cursor` when the user works with other assistants as well.
3. Relay what the script actually printed: CLI version, the init output, and how many skill and prompt files were created and where.
4. Tell them how to invoke it: `/skill:openspec-propose <idea>` for skills, `/opsx-propose <idea>` for the prompt commands, and that pi must start in that folder (or `/reload`) with the project-trust prompt accepted.

## Stops

- Exit 4 means OpenSpec 1.x leftovers exist and `openspec init` deletes them without asking. Show the list, wait for the user's go-ahead, then re-run with `--force`.
- Exit 2 on a folder with no project files means the target is wrong. Confirm the folder with the user; re-run with `--confirm` only when they say it is the right one.
- Exit 3 means the CLI is missing and brew is unavailable, or that brew install failed. Report it and point at https://openspec.dev/docs/installation. Do not improvise another install method.
- Never switch an existing install to a different method on your own; that leaves two copies competing on PATH.

## If the script cannot run

Do it by hand in the same order: `openspec --version`, then `brew install openspec` only after the user agrees, then `openspec init <dir> --tools <ids>`, then report what init printed.
