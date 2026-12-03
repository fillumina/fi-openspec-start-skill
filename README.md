# openspec-start-skill

Two manual-only Pi skills for working with OpenSpec. They run the official commands directly.

- `/skill:openspec-init` installs OpenSpec through Homebrew if needed and sets up Pi from the project root. New setups share workflow skills in `~/.agents/skills/` by default. Ask for `--scope project` to keep them in the project's `.agents/skills/` instead.
- `/skill:openspec-update` upgrades the Homebrew CLI, then refreshes shared skills once or project-local skills in the selected project. Use `--dry-run` to preview without upgrading, or `--no-cli` to refresh only the skills. Project-local refreshes require OpenSpec 2.3 or later.

Pi does not invoke either helper automatically. The OpenSpec workflow skills they install, such as `/skill:openspec-propose`, are separate.

## Registration

From this repository's root:

```sh
mkdir -p "$HOME/.agents/skills"
ln -s "$PWD/openspec-init" "$HOME/.agents/skills/openspec-init"
ln -s "$PWD/openspec-update" "$HOME/.agents/skills/openspec-update"
```

Run `/reload` in Pi. Removing these two symlinks unregisters the helpers without removing the OpenSpec CLI, its workflow skills, or your project files.

See the [OpenSpec CLI reference](https://openspec.dev/docs/cli) for the commands and skill locations.
