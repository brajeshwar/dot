#!/usr/bin/env sh
# Edited: Nov 14, 2026
set -eu

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link() {
  src="$DOTFILES_DIR/$1"
  dest="$2"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "Skipping $dest (already exists)"
    return
  fi

  ln -sf "$src" "$dest"
  echo "Linked $dest → $src"
}

echo "Bootstrapping dotfiles..."

mkdir -p "$HOME/.ssh"
mkdir -p "$HOME/.config/ghostty"
mkdir -p "$HOME/.config/mise"
mkdir -p "$HOME/.config/emacs"
mkdir -p "$HOME/Library/Application Support/iTerm2/DynamicProfiles"

link "env/paths.sh"          "$HOME/.paths"
link "env/hushlogin"         "$HOME/.hushlogin"
link "zsh/zprofile"          "$HOME/.zprofile"
link "zsh/zshenv"            "$HOME/.zshenv"
link "zsh/zshrc"             "$HOME/.zshrc"
link "bash/bash_profile"     "$HOME/.bash_profile"
link "bash/bashrc"           "$HOME/.bashrc"
link "git/gitconfig"         "$HOME/.gitconfig"
link "git/gitignore_global"  "$HOME/.gitignore_global"
link "ssh/config"            "$HOME/.ssh/config"
link "ghostty/config"        "$HOME/.config/ghostty/config"
link "mise/config.toml"      "$HOME/.config/mise/config.toml"
link "emacs/early-init.el"   "$HOME/.config/emacs/early-init.el"
link "emacs/init.el"         "$HOME/.config/emacs/init.el"
link "iterm/Ghostty-like.json" "$HOME/Library/Application Support/iTerm2/DynamicProfiles/Ghostty-like.json"

echo "Done."
echo "Restart your shell or run: exec zsh -l"
