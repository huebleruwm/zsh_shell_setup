#!/bin/bash
set -euo pipefail

repo_dir="$HOME/.zsh_shell_setup"
oh_my_zsh_dir="${ZSH:-$HOME/.oh-my-zsh}"
zsh_custom="${ZSH_CUSTOM:-$oh_my_zsh_dir/custom}"
zshrc="$HOME/.zshrc"

clone_if_missing() {
  local repo_url="$1"
  local dest="$2"
  shift 2

  if [ -e "$dest" ]; then
    return
  fi

  git clone "$@" "$repo_url" "$dest"
}

update_zshrc_setting() {
  local key="$1"
  local value="$2"
  local file="$3"
  local tmp

  tmp="$(mktemp "${file}.XXXXXX")"
  awk -v key="$key" -v value="$value" '
    $0 ~ "^" key "=" {
      print key "=" value
      found = 1
      next
    }
    { print }
    END {
      if (!found) {
        print key "=" value
      }
    }
  ' "$file" > "$tmp"
  mv "$tmp" "$file"
}

# Install oh-my-zsh unattended if it is not already present.
if [ ! -d "$oh_my_zsh_dir" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Install common plugins and theme.
mkdir -p "$zsh_custom/plugins" "$zsh_custom/themes"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting.git "$zsh_custom/plugins/zsh-syntax-highlighting"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions "$zsh_custom/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/romkatv/powerlevel10k.git "$zsh_custom/themes/powerlevel10k" --depth=1

# Install this repo locally.
clone_if_missing https://github.com/huebleruwm/zsh_shell_setup.git "$repo_dir"

# Update the default zsh config to use the installed plugins and local init.
touch "$zshrc"
update_zshrc_setting "plugins" "( git zsh-autosuggestions zsh-syntax-highlighting )" "$zshrc"
update_zshrc_setting "ZSH_THEME" '"powerlevel10k/powerlevel10k"' "$zshrc"
grep -qxF 'source $HOME/.zsh_shell_setup/init.sh' "$zshrc" || printf '%s\n' 'source $HOME/.zsh_shell_setup/init.sh' >> "$zshrc"

# Install the amix vim config.
clone_if_missing https://github.com/amix/vimrc.git "$HOME/.vim_runtime" --depth=1
if [ -x "$HOME/.vim_runtime/install_awesome_vimrc.sh" ]; then
  sh "$HOME/.vim_runtime/install_awesome_vimrc.sh"
fi

if command -v chsh >/dev/null 2>&1; then
  chsh -s "$(command -v zsh)"
fi

exec zsh
