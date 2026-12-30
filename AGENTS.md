# Dotfiles

macOS workstation managed solely by `mise` with stock Zsh.

## Ownership split

- `mise.toml`: machine bootstrap config (`[bootstrap.packages]`, `[bootstrap.settings.macos]`, `[bootstrap.hooks]`, `[dotfile_groups.home]`, and `[tasks.*]`).
- `home/.config/mise/config.toml`: global runtime and CLI `[tools]`, `skills.auto_sync`, and the `mise-history` watcher service.
- `home/`: files symlinked into `~` by `mise dot apply` (`symlink-each` mode).

## Where to edit

| Change | File |
|---|---|
| Runtimes and standalone CLI tools | `home/.config/mise/config.toml` |
| Native C libraries, Brew formulae, and GUI casks | `mise.toml` (`[bootstrap.packages]`) |
| macOS defaults and Dock pins | `mise.toml` (`[bootstrap.settings.macos]`, `post-defaults`) |
| Shell config, aliases, and `dot` wrapper | `home/.zshrc` |
| Git config and global ignores | `home/.config/git/config`, `home/.config/git/gitignore_global` |
| Prompt | `home/.config/starship.toml` |
| Repo tasks | `mise.toml` (`[tasks.*]`) |

## Rules

- Prefer `mise` `[tools]` for runtimes and standalone binaries; put only native libraries, macOS casks, and tools without a macOS `mise` binary in `[bootstrap.packages]`.
- Keep `[bootstrap.brew]` `adopt = true` so `mise` does not overwrite self-updating `/Applications` bundles.
- Do not add `python` or `uv` to `[tools]`; rely on macOS system Python only when a transitive tool requires it.
- Keep `mise.toml` hooks free of raw `{#` sequences because `mise` parses hook strings with Tera templates.
- Edit files inside `home/`, not their symlinked targets in `~`.
- Move retired files with `trash`, never `rm -rf` on user data.
- Keep lists in `mise.toml` and `home/.config/mise/config.toml` alphabetized and formatted with `mise fmt --all`.

## Verification

Run `dot status` (or `mise -C ~/.dotfiles bootstrap status && mise dot status`) after changes and confirm no unexpected drift.
