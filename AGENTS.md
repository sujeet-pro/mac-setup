# AGENTS.md — mac-setup Development Guide

Personal home macOS development environment setup and dotfile management toolkit without Ansible.

## Architecture

- **Homebrew Bundle**:
  - `Brewfile` — single minimal bundle for personal home Mac (CLI tools, Warp, JetBrains Toolbox + IntelliJ/WebStorm/DataGrip, Zed, Docker Desktop, NordVPN, NordPass, Brave, Chrome, Rectangle, Maccy, JetBrainsMono Nerd Font).
  - `Brewfile.local` — optional machine-specific local overrides (gitignored).
- **Junie CLI & Claude Code**: Installed via official install scripts inside `setup.sh`.
- **agents-devkit & repos**: `scripts/helpers/setup-agents-devkit.sh` clones `agents-devkit` and runs its installer; `scripts/helpers/clone-repos.sh` clones `repos.txt` (SSH URLs only). Both skip with a warning until GitHub SSH is authenticated.
- **Dotfiles & Configurations** (`home/`):
  - Directly mirrored to `$HOME` via safe symlinks created by `./setup.sh --link`.
  - App configs: `.config/starship.toml`, `.config/mise/config.toml`, `.config/zed/`, `.config/gh/`, `.config/btop/`, etc.
  - Zsh modular setup: `.config/zsh/zshenv.zsh` (public env), `.config/zsh/aliases.zsh`, `.config/zsh/functions/`.
- **Environment Separation**:
  - Public environment variables live in `home/.config/zsh/zshenv.zsh`.
  - `~/.zshenv` remains untracked and automatically sources `~/.config/zsh/zshenv.zsh` without overwriting private tokens.
- **Manual Setup (`MANUAL-SETUP.md`)**:
  - Documents manual prerequisites (Xcode CLT, Homebrew), macOS system commands (Mac hostname, Firewall, Touch ID for `sudo`), always-on NordVPN + NordPass setup, and app configurations.

- **Wacom (`WACOM-SETUP.md`)**: Agent-executable notes for the manually installed Wacom driver (verify commands, reinstall, manual steps). Not in the `Brewfile`.

## Common Commands

```sh
./setup.sh                  # Full setup (Brewfile, Junie CLI, dotfiles, mise, macOS defaults)
./setup.sh --link           # Symlink dotfiles into $HOME only
./setup.sh --macos-defaults # Apply macOS system defaults
./setup.sh --agents         # Install agents-devkit (needs GitHub SSH)
./setup.sh --repos          # Clone repos from repos.txt (needs GitHub SSH)
./setup.sh --validate       # Run environment validation
./setup.sh --dump           # Dump local Homebrew state to Brewfile.local
./setup.sh --dry-run        # Preview actions without executing
```

## Conventions

- No secrets in the repository — keep tokens in `~/.zshenv` or local `.env` files.
- Keep `Brewfile` minimal and focused on tools actually used on a personal home Mac.
- All symlinking must be non-destructive (back up existing non-symlink files with timestamp).
