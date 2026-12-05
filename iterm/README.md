# iTerm2

Backup terminal. Ghostty is the main one; this keeps iTerm2 looking and behaving the same.

| File | What it does |
|------|--------------|
| `Ghostty-like.json` | An iTerm2 Dynamic Profile, linked into `~/Library/Application Support/iTerm2/DynamicProfiles/`. iTerm2 reloads it on save. |
| `setup.sh` | Links the profile, makes it the default, and sets the few global preferences. Run once per Mac, with iTerm2 quit. |

## What matches `ghostty/config`

| Ghostty | iTerm2 |
|---------|--------|
| `theme = Flexoki Dark` | All 16 colors, background, foreground, cursor, and selection, copied from Ghostty's theme file |
| `font-family = JetBrains Mono`, `font-size = 16` | `JetBrainsMono-Regular 16`, ligatures on |
| `window-width = 120`, `window-height = 42` | 120 columns, 42 rows |
| `scrollback-limit = 10000` | 10,000 lines (iTerm2 counts lines; Ghostty's limit is in bytes, so close enough) |
| `cursor-style = bar`, blinking | Vertical bar, blinking |
| `tab-inherit-working-directory = true` | New tabs reuse the previous session's directory |
| `keybind = shift+enter=text:\x1b\r` | Shift-Return sends `ESC` + `CR` (for Claude Code's newline) |
| `copy-on-select = clipboard` | Copy to clipboard on selection |
| bold is not bright (Ghostty default) | "Use bright colors for bold text" off |

## Window and theme (global, set by `setup.sh`)

| Ghostty | iTerm2 |
|---------|--------|
| Title bar takes the terminal's color | Theme "Minimal" |
| Tab bar hidden with one tab | Tabs on top, hidden with one tab |
| No visible scroll bar | Scroll bar hidden |
| `window-padding-x`/`y` = 2 | Side and top margins 2 |
| Unfocused splits dimmed | Inactive split panes dimmed |
| Programs may copy to the clipboard (OSC 52) | Clipboard access allowed, so tmux copy works over SSH |
| No audible bell | Bell silenced, visual bell on |
| Native full screen | Native full screen |

Not carried over: Ghostty's shell integration (iTerm2 has its own; not installed), and `window-save-state` (iTerm2 follows macOS window restoration).

## Changing it

Edit `Ghostty-like.json` here. Changes made in iTerm2's Settings window to a Dynamic Profile are not saved back to the file, so make lasting changes in the JSON. If you change `ghostty/config`, update this file to match.
