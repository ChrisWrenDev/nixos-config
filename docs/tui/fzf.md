# fzf

Config: `home/programs/tui/shell/fzf.nix`.

## Configured behavior

- Default finder: `fd --type f --hidden --strip-cwd-prefix`
- Preview command: `bat --color=always --style=plain,numbers --line-range=:500 {}`
- Default layout: 60% height, reverse order, no border, preview on right at 65%
- Zsh integration enabled

## Shortcut bindings

| Key | Action |
| --- | ------ |
| `Ctrl-F` | Custom `_fzf_file_no_hidden`: pick a non-hidden file from the current directory with preview and insert the path at the prompt |
| `Ctrl-T` | fzf shell integration: pick files and paste them into the command line |
| `Ctrl-R` | fzf shell integration: search command history |
| `Alt-C` | fzf shell integration: choose a directory and `cd` into it |

## fzf UI defaults

| Key | Action |
| --- | ------ |
| Type | Filter results |
| `Up` / `Down` or `Ctrl-K` / `Ctrl-J` | Move selection |
| `Enter` | Accept selection |
| `Tab` | Toggle multi-selection |
| `Ctrl-/` | Toggle preview window |
| `?` | Show help |
| `Esc` / `Ctrl-C` | Abort |
