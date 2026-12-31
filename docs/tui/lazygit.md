# Lazygit

Config: `home/programs/tui/git/lazygit.nix`.
Invoked with `g` from zsh. No keybindings are overridden, so the shortcuts below are Lazygit defaults.

## Configured behavior

- `notARepository: skip`, no startup popups, no subprocess return prompt
- `git.commit.signOff = true`, `git.overrideGpg = true`, `git.parseEmoji = true`
- Update checks disabled (`update.method = never`)
- Themed borders, nerd font icons, compact status panels

## Global

| Key | Action |
| --- | ------ |
| `q` / `Ctrl-C` | Quit |
| `?` | Option / help menu |
| `<Tab>` | Toggle focused panel |
| `h` / `l` | Previous / next panel |
| `1`..`5` | Jump to panel (Status, Files, Branches, Commits, Stash) |
| `0` | Focus main view |
| `j` / `k` or arrows | Next / previous item |
| `v` | Range select |
| `space` | Select item |
| `Enter` | Open / confirm |
| `Esc` | Return |
| `/` | Search |
| `n` / `N` | Next / previous match |
| `z` / `Z` | Undo / redo |
| `R` | Refresh |
| `P` / `p` | Push / pull |
| `:` | Run shell command |
| `Ctrl-O` | Copy to clipboard |
| `Ctrl-R` | Recent repositories |
| `[` / `]` | Previous / next tab |
| `+` / `_` | Next / previous screen mode |
| `W` / `Ctrl-E` | Diffing menu |
| `Ctrl-T` | Open diff tool |
| `@` | Extras menu |

## Files panel

| Key | Action |
| --- | ------ |
| `space` | Stage / unstage selected file |
| `a` | Stage / unstage all |
| `c` | Commit changes |
| `C` | Commit with editor |
| `A` | Amend last commit |
| `s` / `S` | Stash all / stash options |
| `D` | Reset options |
| `d` | Discard / remove |
| `r` | Refresh files |
| `f` | Fetch |
| `e` / `o` | Edit / open file |
| `i` | Add file to `.gitignore` |
| `M` | Merge options |
| `` ` `` | Toggle tree view |
| `-` / `=` | Collapse / expand all |

## Branches panel

| Key | Action |
| --- | ------ |
| `space` | Checkout branch |
| `n` | New branch |
| `d` | Delete branch |
| `r` / `R` | Rebase / rename branch |
| `M` | Merge into current branch |
| `f` | Fast-forward |
| `u` | Set upstream |
| `c` | Checkout branch by name |
| `-` | Checkout previous branch |
| `T` / `P` | Create / push tag |
| `G` / `O` | Open PR in browser / PR options |

## Commits panel

| Key | Action |
| --- | ------ |
| `space` | Checkout commit |
| `r` / `R` | Rename commit (inline / editor) |
| `s` | Squash down |
| `f` | Mark as fixup |
| `F` | Create fixup commit |
| `g` | View reset options |
| `p` | Pick commit |
| `t` | Revert commit |
| `C` / `V` | Copy / paste commits (cherry-pick) |
| `A` | Amend to commit |
| `T` | Tag commit |
| `i` | Interactive rebase |
| `b` | Bisect options |
| `o` / `G` | Open commit / PR in browser |

## Stash & main view

| Key | Action |
| --- | ------ |
| `g` (stash panel) | Pop stash |
| `r` (stash panel) | Rename stash |
| `a` (main view) | Toggle select hunk |
| `b` (main view) | Pick both hunks |
| `E` (main view) | Edit selected hunk |
