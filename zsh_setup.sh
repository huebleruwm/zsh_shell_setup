#!/bin/bash
set -euo pipefail

repo_dir="$HOME/.zsh_shell_setup"

# Install oh-my-zsh unattended.
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# Install common plugins and theme.
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

# Install this repo locally.
git clone https://github.com/huebleruwm/zsh_shell_setup.git "$repo_dir"

# Update the default zsh config to use the installed plugins and local init.
sed -i 's:plugins=.*:plugins=( git zsh-autosuggestions zsh-syntax-highlighting ):g' "$HOME/.zshrc"
sed -i 's:ZSH_THEME=.*:ZSH_THEME="powerlevel10k/powerlevel10k":g' "$HOME/.zshrc"
grep -qxF 'source $HOME/.zsh_shell_setup/init.sh' "$HOME/.zshrc" || echo 'source $HOME/.zsh_shell_setup/init.sh' >> "$HOME/.zshrc"

# Install the amix vim config.
git clone --depth=1 https://github.com/amix/vimrc.git "$HOME/.vim_runtime"
sh "$HOME/.vim_runtime/install_awesome_vimrc.sh"

if command -v chsh >/dev/null 2>&1; then
  chsh -s "$(command -v zsh)"
fi

exec zsh
