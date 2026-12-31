# tmux

Config: `home/programs/tui/tmux.nix`.
Prefix is not overridden, so it remains `Ctrl-b`.

## Configured settings

| Setting | Value |
| ------- | ----- |
| `keyMode` | `vi` (vi keybindings in copy mode) |
| `mouse` | enabled |
| `base-index` | `1` |
| `pane-base-index` | `1` |
| `renumber-windows` | on |
| `set-clipboard` | on |
| `escape-time` | `0` |
| `focus-events` | on |
| `history-limit` | `50000` |
| `terminal` | `tmux-256color` |

No custom `bind` overrides are defined; the shortcuts below are tmux defaults adapted to the settings above.

## Project picker

Sesh is bound to `prefix T`. It opens an fzf popup combining active tmux sessions, configured projects, and zoxide directories; see [sesh](sesh.md).

## tmux-resurrect

Plugin: `tmuxPlugins.resurrect` (saved state persists in `~/.local/share/tmux/resurrect`).

| Key | Action |
| --- | ------ |
| `prefix Ctrl-s` | Save current tmux state |
| `prefix Ctrl-r` | Restore saved tmux state |

## Sessions

| Key | Action |
| --- | ------ |
| `prefix d` | Detach from session |
| `prefix s` | Choose session |
| `prefix $` | Rename session |
| `prefix (` / `prefix )` | Previous / next session |
| `prefix L` | Switch to last session |
| `prefix :` | Command prompt |

## Windows

| Key | Action |
| --- | ------ |
| `prefix c` | New window |
| `prefix ,` | Rename window |
| `prefix w` | Choose window |
| `prefix n` / `prefix p` | Next / previous window |
| `prefix l` | Last window |
| `prefix 1`..`prefix 9` | Select window by index (1-based) |
| `prefix &` | Kill window |
| `prefix .` | Move window |

## Panes

| Key | Action |
| --- | ------ |
| `prefix %` | Split vertically |
| `prefix "` | Split horizontally |
| `prefix` + arrows | Select pane |
| `prefix o` | Select next pane |
| `prefix q` | Show pane numbers |
| `prefix x` | Kill pane |
| `prefix z` | Zoom / unzoom pane |
| `prefix {` / `prefix }` | Swap pane up / down |
| `prefix space` | Next layout |
| `prefix !` | Break pane into its own window |
| `prefix m` | Mark / unmark pane |

## Copy mode (vi)

Enter with `prefix [`. Quit with `q` or `Esc`.

| Key | Action |
| --- | ------ |
| `h j k l` | Move cursor |
| `w` / `b` | Next / previous word |
| `0` / `$` | Start / end of line |
| `g` / `G` | Top / bottom of history |
| `/` / `?` | Search down / up |
| `n` / `N` | Next / previous search match |
| `space` | Begin selection |
| `v` | Toggle rectangle selection |
| `enter` | Copy selection and exit copy mode |
| `ctrl-u` / `ctrl-d` | Half-page up / down |
| `ctrl-b` / `ctrl-f` | Page up / down |
| Mouse drag | Select and copy |
