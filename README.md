# Dotfiles

Personal macOS workstation configuration managed with `mise` and stock Zsh.

## Quick start

1. Install Xcode Command Line Tools and `mise`.
	```sh
	xcode-select --install
	curl https://mise.run | sh
	```
2. Bootstrap the machine from this repository.
	```sh
	sudo -v
	mise bootstrap --raw --from https://github.com/sndrgrdn/.dotfiles.git --from-dir ~/.dotfiles
	```
3. Disable Spotlight indexing, set the display sleep timeout, and open a new terminal.
	```sh
	sudo mdutil -a -i off
	sudo pmset -a displaysleep 30
	```

## Repository layout

Regenerate with `find ~/.dotfiles -maxdepth 3 -not -path '*/.git/*' | sort`.

```text
.dotfiles/
├── AGENTS.md
├── README.md
├── mise.toml                  # Bootstrap packages, macOS defaults, dotfile group, tasks
└── home/                      # Symlinked into ~ with symlink-each
    ├── .hushlogin
    ├── .zshrc
    ├── .agents/               # Shared agent instructions
    ├── .config/
    │   ├── gh/                # GitHub CLI config
    │   ├── git/               # Git config with delta pager and global ignore
    │   ├── mise/config.toml   # Global runtimes, CLI tools, skills sync, mise-history
    │   ├── opencode/          # OpenCode config, agents, AGENTS.md
    │   ├── starship.toml      # Prompt
    │   └── switchblade/       # Switchblade launcher settings
    ├── .gemini/               # Linked to .agents/AGENTS.md
    ├── .pi/                   # Pi extensions, models, prompts, skills, themes, AGENTS.md
    ├── .ssh/config            # OrbStack SSH include and 1Password SSH agent
    └── Developer/.mise.toml   # Adds ./bin to PATH inside ~/Developer
```

## CLI commands

`home/.zshrc` defines a `dot` function that forwards to `mise -C ~/.dotfiles run`. Run `dot` with no arguments to list every command.

| Command | Action |
|---|---|
| `dot` | List all dotfiles tasks |
| `dot apply` | Apply dotfiles, packages, macOS defaults, services, and tools |
| `dot status` | Show drift across packages, dotfiles, defaults, services, and tools |
| `dot plan` | Preview what `dot apply` would change |
| `dot update` | Pull repo changes, upgrade `mise` tools and Brew formulae, and re-apply symlinks |
| `dot defaults` | Apply macOS defaults and restart Dock, Finder, WindowManager, and ControlCenter |
| `dot prune` | Preview unused `mise` tools, Brew formulae, and casks (pass `--apply` to remove them) |
| `dot gc` | Trim `mr-boxington` (`--mbx-max 10GiB`), `mise`, and `blood` caches |
| `dot edit` | Open `~/.dotfiles` in `$VISUAL` or `$EDITOR` |
| `dot ssh-key <email>` | Generate an ed25519 SSH key and copy the public key to the clipboard |

## Package ownership

- **`home/.config/mise/config.toml` (`[tools]`)**: Runtimes (`ruby`, `node`, `bun`, `pnpm`, `rust`, `mr-boxington`, `blood`, `just`, `usage`, `opencode`, `pi`) and standalone CLI tools (`1password-cli`, `bat`, `bloodshot`, `delta`, `eza`, `fd`, `fnox`, `fzf`, `gh`, `git-lfs`, `jq`, `oxipng`, `resvg`, `ripgrep`, `starship`, `yt-dlp`, `zoxide`).
- **`mise.toml` (`[bootstrap.packages]`)**: Native libraries and formulae (`btop`, `ffmpeg`, `ghostscript`, `gifsicle`, `git`, `gnupg`, `imagemagick`, `libpq`, `libyaml`, `poppler`, `vips`, `zsh-autosuggestions`, `zsh-syntax-highlighting`), fonts, and self-updating macOS casks installed once on bootstrap (`1password`, `cleanshot`, `cuadriver`, `github`, `grok-build-app`, `helium-browser`, `hex`, `orbstack`, `rex-app`, `spaceman`, `switchblade`, `tailscale-app`).

## Tracking live configs

`home/.config/mise/config.toml` enables the built-in `mise-history` watcher service. To snapshot a live app configuration in place without moving it into `home/`, run:

```sh
mise dot track ~/.config/spaceman
```

Browse or restore checkpoints with `mise dot history` and `mise dot rollback`.
