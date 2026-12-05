#!/usr/bin/env sh
# iTerm2 as a backup terminal, set up to match Ghostty (ghostty/config).
# Edited: Dec 5, 2026
# Run with iTerm2 quit: it overwrites its preferences when it quits.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
PROFILES="$HOME/Library/Application Support/iTerm2/DynamicProfiles"

# Link the profile (bootstrap.sh does this too)
mkdir -p "$PROFILES"
ln -sf "$DIR/Ghostty-like.json" "$PROFILES/Ghostty-like.json"

# Make it the default profile for new windows and tabs
defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "6F1C2B3A-0D7E-4B8C-9A1F-0A11CE6E0571"

# Ghostty copy-on-select = clipboard
defaults write com.googlecode.iterm2 CopySelection -bool true

# Ghostty mouse-hide-while-typing = false (iTerm2's default, stated here)
defaults write com.googlecode.iterm2 HideMouseWhenTyping -bool false

# --- Window and theme, to look like Ghostty ---
# Theme "Minimal": the title and tab bar take the terminal's background color,
# like Ghostty's default transparent title bar
defaults write com.googlecode.iterm2 TabStyleWithAutomaticOption -int 5
# Tab bar on top, hidden when there is only one tab (Ghostty's default)
defaults write com.googlecode.iterm2 TabViewType -int 0
defaults write com.googlecode.iterm2 HideTab -bool true
# No visible scroll bar, no window number in the title, no per-pane title bars
defaults write com.googlecode.iterm2 HideScrollbar -bool true
defaults write com.googlecode.iterm2 WindowNumber -bool false
defaults write com.googlecode.iterm2 ShowPaneTitles -bool false
# Dim unfocused split panes (Ghostty unfocused-split-opacity)
defaults write com.googlecode.iterm2 DimInactiveSplitPanes -bool true
# Let programs copy to the clipboard with OSC 52 (tmux on the Mac minis), as Ghostty allows
defaults write com.googlecode.iterm2 AllowClipboardAccess -bool true
# Native macOS full screen, like Ghostty
defaults write com.googlecode.iterm2 UseLionStyleFullscreen -bool true

echo "iTerm2 set up. Open it; new windows use the Ghostty-like profile."
