# zsh_shell_setup

Shared zsh setup scripts with machine-specific settings kept out of the repo.

## Installation

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/huebleruwm/zsh_shell_setup/main/zsh_setup.sh)"
```

## Uninstall

```bash
sh ~/.zsh_shell_setup/uninstall.sh
```

## Local Customization

Put personal aliases, SSH hosts, local paths, and other machine-specific settings in
`~/.zsh_aliasrc_local`. That file is sourced automatically if it exists and is ignored
by git.

## Updates

`init.sh` runs `git -C "$HOME/.zsh_shell_setup" pull -q --ff-only` when a shell starts, so
the repo does auto-update on new shell startup by default.
