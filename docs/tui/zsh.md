# zsh

Config: `home/programs/tui/shell/zsh.nix`.

## Configured keybindings

| Key | Mode | Action |
| --- | ---- | ------ |
| `Ctrl-F` | Insert | `_fzf_file_no_hidden`: pick a file with fzf and insert it |
| `Ctrl-Left` | Insert | Move backward one word |
| `Ctrl-Right` | Insert | Move forward one word |
| `Up` | Insert | History substring search up |
| `Down` | Insert | History substring search down |

`zsh-vi-mode` is enabled: insert mode uses a beam cursor, normal/visual modes use a block cursor. Standard vi motions and mode switches (`Esc`, `i`, `a`, `v`, `/`) apply.

fzf shell integration also provides `Ctrl-T`, `Ctrl-R`, and `Alt-C`; see [fzf](fzf.md).

## Shell aliases

| Alias | Expands to |
| ----- | ---------- |
| `ls` / `tree` | `eza` with icons |
| `cat` | `bat` |
| `cd` | `z` |
| `grep` | `rg --color=auto` |
| `g` | `lazygit` |
| `spt` | `spotatui` |
| `notes` | Open notes in Neovim with Snacks picker |
| `ga` / `gc` / `gp` / `gpl` | `git add` / `commit` / `push` / `pull` |
| `gs` / `gd` | `git status` / `git diff` |
| `gco` / `gcb` / `gbr` | `git checkout` / `checkout -b` / `branch` |
| `gaa` / `gcm` | `git add .` / `git commit -m` |
| `grs` / `grh` | `git reset HEAD~1` / `reset --hard HEAD~1` |

Original binaries are available as `ols`, `ocat`, and `ocd`.

## Global aliases

| Alias | Pipe/redirect |
| ----- | ------------- |
| `G` | `\| rg` |
| `L` | `\| less` |
| `V` | `\| nvim` |
| `H` | `\| head` |
| `T` | `\| tail` |
| `JQ` | `\| jq` |
| `C` | `\| wl-copy` |
| `NE` | `2>/dev/null` |
| `ND` | `>/dev/null` |
| `NUL` | `>/dev/null 2>&1` |

## Suffix aliases

| Extension | Opens with |
| --------- | ---------- |
| `nix`, `md`, `txt`, `yml`, `yaml`, `go` | `nvim` |
| `json`, `jsonl` | `jless` |
| `csv`, `tsv`, `parquet`, `pqt`, `arrow`, `db`, `sqlite`, `xls`, `xlsx`, `xlsm`, `xlsb`, `fwf` | `tw` (`tabiew`) |
| `png`, `jpg`, `jpeg`, `gif`, `pdf` | `xdg-open` |
