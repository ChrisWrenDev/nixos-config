# Neovim

The Neovim configuration is built with [nvf](https://github.com/notashelf/nvf) and exposed as a standalone flake output.
It can be used in three ways: run it directly, import it into another flake's home-manager setup, or use it as part of this config.

## Run directly

No installation needed:

```sh
nix run github:ChrisWrenDev/nixos-config#nvim
```

## Use in another flake

Add this repo as an input:

```nix
inputs.nixy.url = "github:ChrisWrenDev/nixos-config";
```

Then import the home-manager module in your home configuration:

```nix
{ inputs, ... }: {
  imports = [ inputs.nixy.homeManagerModules.nvim ];
}
```

## What's included

| File            | Description                                                                 |
| --------------- | --------------------------------------------------------------------------- |
| `options.nix`   | Core settings: theme (catppuccin mocha), clipboard, indentation, folds      |
| `languages.nix` | LSP, treesitter, formatters, diagnostics, and per-language config           |
| `keymaps.nix`   | General key mappings (leader: `space`)                                      |
| `picker.nix`    | Telescope pickers + oil.nvim                                                |
| `snacks.nix`    | Snacks extras: image preview, zen mode, git signs, statuscolumn             |
| `utils.nix`     | Autocomplete, snippets, noice, colorizer, rainbow delimiters                |
| `mini.nix`      | Mini.nvim suite: ai, clue, comment, diff, git, icons, indentscope, jump2d, starter, statusline, surround |
| `harpoon.nix`   | Harpoon file navigation                                                     |
| `flash.nix`     | Flash motion jumping                                                        |
| `diffview.nix`  | Diffview git diff/history                                                   |
| `undotree.nix`  | Undotree undo history                                                       |
| `oil.nix`       | Oil file explorer                                                           |
| `gitsigns.nix`  | Git signs                                                                   |
| `autopairs.nix` | Autopairs                                                                    |

## Shortcuts

Leader is `space`. `leader` in the tables below refers to that key.
Some mappings come from nvf/plugin defaults rather than this repo; those are grouped separately where useful.

### General & Editing

| Key           | Mode   | Action                                                                 |
| ------------- | ------ | ---------------------------------------------------------------------- |
| `<leader>!`   | `n`    | Prompt for a shell command and insert its output                       |
| `<leader>!`   | `v`    | Run a shell command with the selected text as stdin, replacing selection |
| `<leader>lf`  | `n`    | Format file (Conform, LSP fallback)                                    |
| `<C-s>`       | n/i/v  | Save file                                                              |
| `>`           | `v`    | Indent and keep selection                                              |
| `<`           | `v`    | Dedent and keep selection                                              |
| `<C-tab>`     | `n`    | Next buffer                                                            |
| `<leader>uu`  | `n`    | Toggle Undotree                                                        |
| `<C-s>`       | `c`    | Toggle Flash search in command mode                                    |

#### Disabled keys

| Key                | Mode  | Behaviour              |
| ------------------ | ----- | ---------------------- |
| `<Esc>`            | n/i/v | Disabled (use `<C-[>`) |
| `<Up>` `<Down>`    | `n`   | Disabled               |
| `<Left>` `<Right>` | `n`   | Disabled               |
| `<MiddleMouse>`    | n/i/v | Disabled               |

### Windows & Navigation

| Key          | Mode    | Action                        |
| ------------ | ------- | ----------------------------- |
| `<C-h>`      | `n`     | Move to left window           |
| `<C-j>`      | `n`     | Move to bottom window         |
| `<C-k>`      | `n`     | Move to top window            |
| `<C-l>`      | `n`     | Move to right window          |
| `s`          | `n`     | Jump2d (jump to character)    |
| `<leader>j`  | n/v     | Flash jump                    |
| `S`          | n/v/x   | Flash Treesitter              |
| `R`          | v/x     | Treesitter search             |
| `K`          | `n`     | LSP hover                     |

### Files, Search & Pickers

| Key               | Mode | Action                                |
| ----------------- | ---- | ------------------------------------- |
| `<leader> `       | `n`  | Find files (Telescope)                |
| `<leader>ff`      | `n`  | Find files                            |
| `<leader>fp`      | `n`  | Find projects (project.nvim)          |
| `<leader>e`       | `n`  | File explorer (Oil)                   |
| `<leader>/`       | `n`  | Search lines in current buffer        |
| `<leader>fr`      | `n`  | Recent files                          |
| `<leader>f:`      | `n`  | Command history                       |
| `<leader>fc`      | `n`  | Commands                              |
| `<leader>fh`      | `n`  | Help tags                             |
| `<leader>ft`      | `n`  | Telescope open                        |
| `<leader>fR`      | `n`  | Resume last Telescope picker          |
| `<leader>fb`      | `n`  | Buffers                               |
| `<leader>fs`      | `n`  | Treesitter symbols                    |
| `<leader>fn`      | `n`  | Notification history (Snacks)         |
| `<leader>sg`      | `n`  | Live grep                             |
| `<leader>sw`      | `n`  | Grep word under cursor                |
| `<leader>sw`      | `v`  | Grep visual selection                 |
| `<leader>sr`      | `n`  | Reset search highlight                |
| `<leader>ss`      | `n`  | LSP document symbols                  |
| `<leader>sS`      | `n`  | LSP workspace symbols                 |
| `<leader>sd`      | `n`  | Diagnostics (Telescope)               |
| `<leader>st`      | `n`  | Todos (Telescope)                     |

#### Harpoon

| Key                      | Mode | Action                 |
| ------------------------ | ---- | ---------------------- |
| `<leader>a`              | `n`  | Mark current file      |
| `<leader>A`              | `n`  | List marked files      |
| `<leader>1`..`<leader>4` | `n`  | Jump to marked file 1-4 |

#### Bracket navigation

| Key                | Mode | Action                        |
| ------------------ | ---- | ----------------------------- |
| `[b` / `]b`        | `n`  | Previous / next buffer        |
| `[B` / `]B`        | `n`  | First / last buffer           |
| `[q` / `]q`        | `n`  | Previous / next quickfix item |
| `[Q` / `]Q`        | `n`  | First / last quickfix item    |
| `[l` / `]l`        | `n`  | Previous / next location item |
| `[L` / `]L`        | `n`  | First / last location item    |
| `[a` / `]a`        | `n`  | Previous / next argument      |
| `[A` / `]A`        | `n`  | First / last argument         |
| `[ ` / `] `        | `n`  | Add empty line above / below  |

### LSP

| Key           | Mode | Action                                |
| ------------- | ---- | ------------------------------------- |
| `K`           | `n`  | Hover documentation                   |
| `gd`          | `n`  | Go to definition (Telescope)          |
| `gD`          | `n`  | Go to declaration (Telescope)         |
| `gI`          | `n`  | Go to implementation (Telescope)      |
| `gy`          | `n`  | Go to type definition (Telescope)     |
| `gr`          | `n`  | References (Telescope)                |
| `gra`         | n/v/x | Code action                          |
| `grn`         | `n`  | Rename symbol                         |
| `grr`         | `n`  | LSP references                        |
| `gri`         | `n`  | LSP implementation                    |
| `grt`         | `n`  | LSP type definition                   |
| `grx`         | `n`  | Run code lens                         |
| `gO`          | `n`  | Document symbols                      |
| `<leader>lo`  | `n`  | Activate LSP at cursor (otter.nvim)   |

#### Diagnostics & Trouble

| Key            | Mode | Action                                  |
| -------------- | ---- | --------------------------------------- |
| `[d` / `]d`    | `n`  | Previous / next diagnostic              |
| `[D` / `]D`    | `n`  | First / last diagnostic in buffer       |
| `<C-w>d`       | `n`  | Show diagnostics under cursor           |
| `<leader>ld`   | `n`  | Document diagnostics (Trouble)          |
| `<leader>lwd`  | `n`  | Workspace diagnostics (Trouble)         |
| `<leader>lr`   | `n`  | LSP references (Trouble)                |
| `<leader>xl`   | `n`  | Location list (Trouble)                 |
| `<leader>xq`   | `n`  | Quickfix list (Trouble)                 |
| `<leader>xs`   | `n`  | Symbols (Trouble)                       |
| `<leader>xt`   | `n`  | Todos (Trouble)                         |

### Git & Diffs

| Key            | Mode | Action                                |
| -------------- | ---- | ------------------------------------- |
| `<leader>gd`   | `n`  | Diffview open                         |
| `<leader>gh`   | `n`  | Diffview file history                 |
| `<leader>gq`   | `n`  | Diffview close                        |
| `<leader>fvf`  | `n`  | Git files                             |
| `<leader>fvcw` | `n`  | Git commits (workspace)               |
| `<leader>fvcb` | `n`  | Git commits (buffer)                  |
| `<leader>fvb`  | `n`  | Git branches                          |
| `<leader>fvs`  | `n`  | Git status                            |
| `<leader>fvx`  | `n`  | Git stash                             |

#### Gitsigns

| Key           | Mode | Action                         |
| ------------- | ---- | ------------------------------ |
| `]c` / `[c`   | `n`  | Next / previous git hunk       |
| `<leader>hs`  | n/v  | Stage hunk                     |
| `<leader>hr`  | n/v  | Reset hunk                     |
| `<leader>hu`  | `n`  | Undo stage hunk                |
| `<leader>hS`  | `n`  | Stage buffer                   |
| `<leader>hR`  | `n`  | Reset buffer                   |
| `<leader>hP`  | `n`  | Preview hunk                   |
| `<leader>hb`  | `n`  | Blame line                     |
| `<leader>tb`  | `n`  | Toggle inline line blame       |
| `<leader>hd`  | `n`  | Diff this buffer               |
| `<leader>hD`  | `n`  | Diff against project root      |
| `<leader>td`  | `n`  | Toggle deleted lines           |

#### Mini.diff

| Key           | Mode  | Action                       |
| ------------- | ----- | ---------------------------- |
| `]h` / `[h`   | n/v/x | Next / previous hunk         |
| `]H` / `[H`   | n/v/x | Last / first hunk            |
| `gh`          | n/v/x | Apply hunk                   |
| `gH`          | n/v/x | Reset hunk                   |

### Terminal & UI Toggles

| Key          | Mode | Action                       |
| ------------ | ---- | ---------------------------- |
| `<leader>tt` | `n`  | Toggle terminal              |
| `<leader>tf` | `n`  | Toggle floating terminal     |
| `<leader>uz` | `n`  | Toggle Zen mode              |
| `<leader>uw` | `n`  | Toggle word wrap             |
| `<leader>ul` | `n`  | Toggle linebreak             |
| `<leader>us` | `n`  | Toggle spell check           |
| `<leader>uc` | `n`  | Toggle cursorline            |
| `<leader>un` | `n`  | Toggle line numbers          |
| `<leader>ur` | `n`  | Toggle relative line numbers |
| `<leader>ut` | `n`  | Show tabline                 |
| `<leader>uT` | `n`  | Hide tabline                 |

### Text Objects & Surround

#### mini.surround

| Key            | Mode  | Action                                   |
| -------------- | ----- | ---------------------------------------- |
| `sa`           | `n`   | Add surrounding                          |
| `sa`           | `v`   | Add surrounding to selection             |
| `sd`           | `n`   | Delete surrounding                       |
| `sr`           | `n`   | Replace surrounding                      |
| `sf` / `sF`    | `n`   | Find right / left surrounding            |
| `sh`           | `n`   | Highlight surrounding                    |
| `sdn` / `sdl`  | `n`   | Delete next / previous surrounding       |
| `srn` / `srl`  | `n`   | Replace next / previous surrounding      |
| `sfn` / `sfl`  | n/v/x | Find next / previous right surrounding   |
| `sFn` / `sFl`  | n/v/x | Find next / previous left surrounding    |
| `shn` / `shl`  | `n`   | Highlight next / previous surrounding    |

#### Text objects & indentscope

| Key          | Mode  | Action                         |
| ------------ | ----- | ------------------------------ |
| `a` / `i`    | v/x   | Around / inside text object    |
| `an` / `in`  | v/x   | Around / inside next text object |
| `al` / `il`  | v/x   | Around / inside last text object |
| `]n` / `[n`  | v/x   | Select next / previous node    |
| `]N` / `[N`  | v/x   | Select next / previous sibling |
| `]i` / `[i`  | n/v/x | Go to indent scope bottom / top |
| `ai` / `ii`  | v/x   | Object scope with / without border |

### Plugin Defaults Worth Knowing

| Key / Mapping     | Action                                               |
| ----------------- | ---------------------------------------------------- |
| `gc`              | Toggle comment (v/operator, mini.comment)            |
| `gcc`             | Toggle line comment                                  |
| `<C-n>` / `<C-p>` | Next / previous completion item (nvim-cmp)           |
| `<C-y>` / `<C-e>` | Confirm / cancel completion (nvim-cmp)               |
| `<C-n>` / `<C-p>` | Next / previous picker result (Telescope)            |
| `<CR>`            | Open picker result                                   |
| `<C-c>`           | Close picker                                         |
| `-`               | Open file explorer (Oil)                             |

Leader prefix hints are provided by mini.clue after a short delay.
