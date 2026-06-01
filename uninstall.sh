#!/bin/bash
set -euo pipefail

repo_dir="$HOME/.zsh_shell_setup"
zsh_custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
zshrc="$HOME/.zshrc"

remove_if_exists() {
  local path="$1"
  if [ -e "$path" ]; then
    rm -rf "$path"
  fi
}

if [ -f "$zshrc" ]; then
  python - "$zshrc" <<'PY'
from pathlib import Path
import sys

zshrc = Path(sys.argv[1])
text = zshrc.read_text()

lines = []
for line in text.splitlines():
    if line.strip() == 'source $HOME/.zsh_shell_setup/init.sh':
        continue
    lines.append(line)

text = "\n".join(lines) + ("\n" if text.endswith("\n") else "")
text = text.replace(
    'plugins=( git zsh-autosuggestions zsh-syntax-highlighting )',
    'plugins=(git)',
)
text = text.replace(
    'ZSH_THEME="powerlevel10k/powerlevel10k"',
    'ZSH_THEME="robbyrussell"',
)

zshrc.write_text(text)
PY
fi

remove_if_exists "$repo_dir"
remove_if_exists "$zsh_custom/plugins/zsh-syntax-highlighting"
remove_if_exists "$zsh_custom/plugins/zsh-autosuggestions"
remove_if_exists "$zsh_custom/themes/powerlevel10k"
remove_if_exists "$HOME/.vim_runtime"

echo "Removed zsh_shell_setup-installed files."
