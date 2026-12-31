# sesh

Config: `home/programs/tui/shell/sesh.nix` (`~/.config/sesh/sesh.toml`).
Sesh manages tmux sessions using zoxide directory history. Configured projects, active tmux sessions, and zoxide results are combined in one picker.

## Shortcut

Press `prefix T` (`Ctrl-b T`) inside tmux to open the fzf-powered project picker.

- Existing tmux session selected: resumes it, preserving running processes and editor state
- Directory or configured project selected: creates a new session at that path
- Configured projects: `nixos-config`, `notes`, `cyber`, `projects`

## Picker keys

| Key | Action |
| --- | ------ |
| Type | Fuzzy filter sessions |
| `Tab` / `Shift-Tab` | Move down / up |
| `Ctrl-A` | Show all sources (tmux, configured projects, zoxide) |
| `Ctrl-T` | Show tmux sessions |
| `Ctrl-G` | Show configured projects |
| `Ctrl-X` | Show zoxide directories |
| `Ctrl-F` | Find directories with `fd` |
| `Ctrl-D` | Kill selected tmux session |
| `Enter` | Connect to selected session |
| `Esc` / `Ctrl-C` | Cancel |

## Commands

| Command | Alias | Action |
| ------- | ----- | ------ |
| `sesh list` | `sesh l` | List sessions from tmux, config, and zoxide |
| `sesh connect <session>` | `sesh cn <session>` | Connect to or create a session |
| `sesh picker` | `sesh pick`, `sesh pk` | Open the built-in picker TUI |
| `sesh last` | `sesh L` | Connect to the last tmux session |
| `sesh window` | `sesh w` | List, switch, or create tmux windows |
| `sesh root` | `sesh r` | Show the root of the active session |
| `sesh preview` | `sesh p` | Preview a session or directory |
| `sesh clone <url>` | `sesh cl <url>` | Clone a repo and connect to it |

## Built-in picker keys

Launch with `sesh picker`.

| Key | Action |
| --- | ------ |
| Type | Fuzzy filter sessions |
| `Up` / `Ctrl-K` | Move selection up |
| `Down` / `Ctrl-J` | Move selection down |
| `Ctrl-U` / `Ctrl-D` | Move half a page up / down |
| `Enter` | Connect to selected session |
| `Esc` / `Ctrl-C` | Cancel |

## List flags

| Flag | Action |
| ---- | ------ |
| `-t` / `--tmux` | Show tmux sessions |
| `-z` / `--zoxide` | Show zoxide results |
| `-c` / `--config` | Show configured sessions |
| `-i` / `--icons` | Show icons |
| `-d` / `--hide-duplicates` | Hide duplicate entries |
| `-H` / `--hide-attached` | Hide currently attached sessions |
| `-p` / `--panes` | Show panes in current session |
