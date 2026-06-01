###############################################
# Commands to be run at shell launch
###############################################

repo_dir="$HOME/.zsh_shell_setup"

if [ -d "$repo_dir/.git" ]; then
  git -C "$repo_dir" pull -q --ff-only 2>/dev/null || true
fi

source "$repo_dir/aliasrc"

if [ -f "$HOME/.zsh_aliasrc_local" ]; then
  source "$HOME/.zsh_aliasrc_local"
fi

source /etc/profile
