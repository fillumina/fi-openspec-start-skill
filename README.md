# openspec-start-skill

Two user-callable skills for setting up OpenSpec, plus the scripts they run.

- `openspec-init` — installs the CLI with Homebrew when missing, then `openspec init`.
- `openspec-update` — `brew upgrade openspec` when brew owns the CLI, then `openspec update` in the project.

Both set `disable-model-invocation: true`, so the model never picks them up on its own. Invoke them by name:

```text
/skill:openspec-init
/skill:openspec-update
```

## Layout

```text
openspec-init/SKILL.md
openspec-init/scripts/setup.sh
openspec-update/SKILL.md
openspec-update/scripts/update.sh
```

## Registration

Pi discovers skills from `~/.agents/skills/`. Symlink each skill directory there:

```bash
ln -s ~/Code/Skills/openspec-start-skill/openspec-init   ~/.agents/skills/openspec-init
ln -s ~/Code/Skills/openspec-start-skill/openspec-update ~/.agents/skills/openspec-update
```

Restart pi, or run `/reload`, after adding or editing a skill.

## Requirements

`brew` on PATH for the install and upgrade paths, and `openspec` for `openspec init` and `openspec update`. The scripts fail with a message instead of guessing when either is missing.

## Removing it

Delete the two symlinks from `~/.agents/skills/` and this directory. Nothing else is written outside the project the scripts were pointed at.
