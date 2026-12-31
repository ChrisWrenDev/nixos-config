# Ghostty

Config: `home/programs/tui/ghostty/default.nix`.
`super` refers to the Super/Windows key.

## Configured bindings

| Key | Action |
| --- | ------ |
| `shift+ctrl+tab` | New tab (overrides Ghostty's default previous-tab binding) |

## Configured behavior

- Custom cursor shader: `cursor_warp.glsl` with animation
- Window padding 10px, `gtk-single-instance`
- Clipboard read/write allowed, copy-on-select to clipboard
- `confirm-close-surface = false`, notifications off, zsh integration

## Default bindings

### Tabs & windows

| Key | Action |
| --- | ------ |
| `ctrl+shift+t` | New tab |
| `ctrl+shift+n` | New window |
| `ctrl+shift+w` | Close current tab |
| `ctrl+shift+q` | Quit |
| `ctrl+tab` / `ctrl+shift+tab` | Next / previous tab (previous overridden above) |
| `ctrl+page_down` / `ctrl+page_up` | Next / previous tab |
| `ctrl+shift+arrow_right` / `ctrl+shift+arrow_left` | Next / previous tab |
| `alt+1`..`alt+8` | Go to tab 1-8 |
| `alt+9` | Last tab |
| `alt+F4` | Close window |

### Splits

| Key | Action |
| --- | ------ |
| `ctrl+shift+o` | New split to the right |
| `ctrl+shift+e` | New split below |
| `ctrl+alt+arrows` | Go to split in direction |
| `super+ctrl+[` / `super+ctrl+]` | Previous / next split |
| `super+ctrl+shift+arrows` | Resize split |
| `ctrl+shift+enter` | Toggle split zoom |

### Font, search & clipboard

| Key | Action |
| --- | ------ |
| `ctrl+=` / `ctrl++` | Increase font size |
| `ctrl+-` | Decrease font size |
| `ctrl+0` | Reset font size |
| `ctrl+shift+f` | Start search |
| `Esc` | End search |
| `ctrl+shift+c` / `ctrl+shift+v` | Copy / paste |
| `ctrl+insert` / `shift+insert` | Copy / paste selection |
| `ctrl+shift+page_up` / `ctrl+shift+page_down` | Jump to previous / next prompt |
| `shift+page_up` / `shift+page_down` | Scroll page up / down |
| `shift+home` / `shift+end` | Scroll to top / bottom |

### Misc

| Key | Action |
| --- | ------ |
| `ctrl+shift+p` | Toggle command palette |
| `ctrl+shift+i` | Toggle inspector |
| `ctrl+,` | Open config |
| `ctrl+shift+,` | Reload config |
| `ctrl+enter` | Toggle fullscreen |
| `ctrl+shift+a` | Select all |
