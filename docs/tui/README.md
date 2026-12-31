# TUI Shortcuts

Shortcut references for the terminal applications configured in this repo.
Each page separates bindings configured here from application defaults.

| Page | Config | Notes |
| ---- | ------ | ----- |
| [Neovim](neovim.md) | `home/programs/tui/nvf/` | Configured keymaps, plugin defaults, LSP, pickers |
| [Spotatui](spotatui.md) | `home/programs/tui/spotatui/default.nix` | Fully custom keybindings |
| [tmux](tmux.md) | `home/programs/tui/tmux.nix` | vi copy mode, mouse, 1-based windows/panes, resurrect |
| [sesh](sesh.md) | `home/programs/tui/shell/sesh.nix` | tmux project picker (`prefix T`), configured projects, CLI commands |
| [fzf](fzf.md) | `home/programs/tui/shell/fzf.nix` | Shell integration + custom Ctrl-F picker |
| [Lazygit](lazygit.md) | `home/programs/tui/git/lazygit.nix` | Default keybindings with themed UI |
| [Ghostty](ghostty.md) | `home/programs/tui/ghostty/default.nix` | Custom tab binding + terminal defaults |
| [zsh](zsh.md) | `home/programs/tui/shell/zsh.nix` | vi mode, custom bindings, aliases |

Other TUIs installed in `home/programs/tui/pkgs.nix` (for example `jless`, `tabiew`, `dua`, `lazygit` helpers, `slides`, `lazyjournal`) have no repo-defined shortcuts; use their built-in help screens.

