# Neovim Configuration Summary

**Leader Key:** `<Space>`

---

## General

| Key | Description |
|-----|-------------|
| `<Esc>` | Clear search highlights |
| `<C-h/j/k/l>` | Move focus between windows |
| `<Esc><Esc>` (terminal) | Exit terminal mode |
| Arrow keys | Disabled (encourages hjkl) |

---

## Windows & Buffers

| Key / Command | Description |
|---------------|-------------|
| `:vsplit` (`:vs`) | Vertical split |
| `:split` (`:sp`) | Horizontal split |
| `<C-w>o` / `:only` | Close all other windows (keep buffers) |
| `<C-w>q` / `:q` | Close current window |
| `<C-w>=` | Equalize window sizes |
| `<C-w>_` | Maximize window height |
| `<C-w>\|` | Maximize window width |
| `<C-w>r` | Rotate windows |
| `<C-w>T` | Move window to new tab |
| `:bn` / `:bp` | Next / previous buffer |
| `:b <name>` | Switch to buffer by name (tab-complete) |
| `<leader><leader>` | Telescope buffer picker (fuzzy search open buffers) |
| `:ls` | List open buffers |
| `:bd` | Delete (close) current buffer |
| `:bd!` | Force close buffer (discard unsaved changes) |
| `:bw` | Wipeout buffer (fully remove from buffer list) |
| `:%bd \| e#` | Close all buffers except current |
| `:%bd` | Close all buffers |
| `:bd 3 5 7` | Close specific buffers by number (see `:ls`) |

---

## Terminal Buffers (Claude, shells)

A terminal buffer has two modes, and this is the thing that trips people up:
in **terminal mode** every keypress is forwarded to the program running inside
(Claude, bash, ...), so nvim's own scroll and navigation keys never fire. To read
back through output you have to leave terminal mode first.

| Key | Mode | Action |
|-----|------|--------|
| `<PageUp>` | terminal | **Leave terminal mode and scroll back one page** — the one to remember |
| `jk` | terminal | Leave terminal mode (cursor stays put) |
| `<Esc><Esc>` | terminal | Leave terminal mode |
| `<C-\><C-n>` | terminal | Leave terminal mode (the built-in, always works) |
| `<C-\><C-t>` | terminal | Leave terminal mode and jump to the last-accessed tab |
| `i` / `a` | normal | Resume terminal mode (jumps back to the bottom) |

Once you are out of terminal mode the buffer is just text, so everything works:

| Key | Action |
|-----|--------|
| `<C-b>` / `<C-f>` | Page up / down |
| `<C-u>` / `<C-d>` | Half page up / down |
| `k` / `j`, `gg` / `G` | Line up / down, top / bottom |
| `/pattern` , `?pattern` | Search the output — far faster than scrolling to find something |
| `n` / `N` | Next / previous match |
| `yy`, `v` + `y` | Yank output to a register |
| `:w /tmp/out.txt` | Dump the whole buffer, scrollback included, to a file |

**Scrollback length:** `scrollback` is set to 100000 lines, the maximum nvim allows
(the default is 10000). Lines beyond that are dropped from the top.

**Caveat:** scrollback lines that are off-screen are not reflowed when the terminal
is resized horizontally, so resizing the split mid-session can leave older output
looking ragged.

---

## Tabs

| Key / Command | Description |
|---------------|-------------|
| `:tabnew` | Open a new empty tab |
| `:tabnew <file>` | Open file in a new tab |
| `:tabedit <file>` | Same as `:tabnew <file>` |
| `gt` / `gT` | Next / previous tab |
| `g<Tab>` | Go to the **last-accessed** tab (toggle back and forth) |
| `{N}gt` | Go to tab number N (1-indexed) |
| `:tabclose` (`:tabc`) | Close current tab |
| `:tabonly` (`:tabo`) | Close all other tabs |
| `:tabmove +1` / `-1` | Move tab right / left |
| `:tabmove 0` | Move tab to the beginning |
| `:tabmove` | Move tab to the end |
| `<C-w>T` | Move current window to a new tab |
| `:tabs` | List all tabs and their windows |

**Terminal mode:** `gt` and `g<Tab>` are normal-mode keys, so they do not work while the cursor is in a terminal buffer. Either press `jk` / `<Esc><Esc>` first, or use `<C-\><C-t>`, which leaves terminal mode and jumps to the last-accessed tab in one step.

**Tabs vs buffers vs windows:** A *buffer* is a file loaded in memory. A *window* is a viewport into a buffer (splits create multiple windows). A *tab* is a collection of windows — think of it as a workspace/layout, not a file. You can have the same buffer visible in multiple tabs.

---

## Search (`<leader>s`)

| Key | Description |
|-----|-------------|
| `<leader>sf` | Search files |
| `<leader>sg` | Search by grep (live grep) |
| `<leader>sw` | Search current word |
| `<leader>sh` | Search help tags |
| `<leader>sk` | Search keymaps |
| `<leader>ss` | Search Telescope builtins |
| `<leader>sd` | Search diagnostics |
| `<leader>sr` | Resume last search |
| `<leader>s.` | Search recent files |
| `<leader>s/` | Search in open files |
| `<leader>sn` | Search Neovim config files |
| `<leader>/` | Fuzzy find in current buffer |
| `<leader><leader>` | Find open buffers |

---

## LSP (`gr` prefix)

| Key | Description |
|-----|-------------|
| `grn` | Rename symbol |
| `gra` | Code action (normal + visual) |
| `grr` | Go to references |
| `gri` | Go to implementation |
| `grd` | Go to definition |
| `grD` | Go to declaration |
| `grt` | Go to type definition |
| `gO` | Document symbols |
| `gW` | Workspace symbols |
| `<leader>th` | Toggle inlay hints |
| `<leader>q` | Diagnostic quickfix list |

---

## Git Hunks (`<leader>h`)

| Key | Description |
|-----|-------------|
| `]c` / `[c` | Next / previous git change |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |
| `<leader>hS` | Stage entire buffer |
| `<leader>hu` | Undo stage hunk |
| `<leader>hR` | Reset entire buffer |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame line |
| `<leader>hd` | Diff against index |
| `<leader>hD` | Diff against last commit |
| `<leader>tb` | Toggle line blame |
| `<leader>tD` | Toggle deleted inline |

---

## Debugging (DAP)

| Key | Description |
|-----|-------------|
| `<F5>` | Start / Continue |
| `<F1>` | Step into |
| `<F2>` | Step over |
| `<F3>` | Step out |
| `<F7>` | Toggle debug UI |
| `<leader>b` | Toggle breakpoint |
| `<leader>B` | Set conditional breakpoint |

---

## File Tree (NvimTree)

Toggle the tree with `<leader>n`. Press `?` inside the tree to see all keybindings.

### Opening Files

| Key | Description |
|-----|-------------|
| `<leader>n` | Toggle NvimTree |
| `<CR>` or `o` | Open file / toggle folder |
| `<C-v>` | Open in vertical split |
| `<C-x>` | Open in horizontal split |
| `<C-t>` | Open in new tab |
| `<Tab>` | Preview (keep cursor in tree) |

### Navigation

| Key | Description |
|-----|-------------|
| `j` / `k` | Move down / up |
| `h` | Collapse folder / go to parent |
| `l` | Expand folder / open file |
| `J` / `K` | Jump to last / first sibling |
| `P` | Go to parent directory |
| `-` | Navigate up one directory |

### File Operations

| Key | Description |
|-----|-------------|
| `a` | Create file or directory (trailing `/` = dir) |
| `d` | Delete file or directory |
| `r` | Rename |
| `e` | Basename-only rename |
| `c` | Copy to clipboard |
| `x` | Cut to clipboard |
| `p` | Paste from clipboard |
| `y` | Yank filename |
| `Y` | Yank absolute path |
| `gy` | Yank relative path |

### Tree Controls

| Key | Description |
|-----|-------------|
| `R` | Refresh tree |
| `E` | Expand all |
| `W` | Collapse all |
| `g.` | Toggle hidden / dotfiles |
| `S` | Search file (opens system finder) |
| `f` | Filter files (live filter) |
| `F` | Clear filter |
| `q` | Close tree |
| `?` | Show all keybindings (help) |

---

## Formatting

| Key | Description |
|-----|-------------|
| `<leader>f` | Format buffer (async, LSP fallback) |

---

## Theme

| Key / Command | Description |
|---------------|-------------|
| `<leader>tl` | Toggle dark/light mode |
| `:colorscheme vscode` | Set VS Code theme |
| `:Telescope colorscheme` | Browse all installed themes |

To permanently change the default mode, edit `vim.o.background` (set to `'dark'` or `'light'`) in `init.lua` under the vscode.nvim plugin config.

---

## Completion (blink.cmp)

| Key | Description |
|-----|-------------|
| `<C-space>` | Toggle completion menu |
| `<C-y>` | Accept completion |
| `<C-n>` / `<C-p>` | Next / previous item |
| `<C-e>` | Close menu |
| `<C-k>` | Toggle signature help |
| `<Tab>` / `<S-Tab>` | Navigate snippet stops |

---

## Mini.nvim (Surround & Textobjects)

| Key | Description |
|-----|-------------|
| `saiw)` | Add surround around word |
| `sd'` | Delete surrounding quotes |
| `sr)'` | Replace surround `)` with `'` |
| `va)` / `vi)` | Select around/inside parens |

---

## tmux

tmux is the **outer** layer: nvim runs in one pane, Claude and shells in sibling
panes. Config lives in `~/.config/tmux/tmux.conf`. The point of the setup is that
one set of keys works regardless of whether nvim or tmux owns what you are looking
at.

### Shared keys — these cross the nvim/tmux boundary

| Key | Action |
|-----|--------|
| `<C-h>` / `<C-l>` | Move focus left / right — nvim split *or* tmux pane, whichever applies |
| `<C-j>` / `<C-k>` | Move focus down / up, same |
| `<C-\>` | Jump to the previously focused split / pane |
| `<M-h>` / `<M-l>` | Shrink / grow width (nvim window if focused, else tmux pane) |
| `<M-j>` / `<M-k>` | Grow / shrink height, same |

Navigation is seamless: tmux checks whether the focused pane is running vim/nvim
and either forwards the keystroke or switches panes itself. Resize uses the same
keys but does *not* cross the boundary — it resizes whichever thing has focus.

`<M-...>` needs the left Option key to act as Meta, which is why
`send_composed_key_when_left_alt_is_pressed = false` is set in `~/.wezterm.lua`.
The right Option key still types accented characters. If Option ever misbehaves,
`<prefix> H/J/K/L` resizes too and is repeatable (hold the last key).

### The prefix is `C-x`

`C-x` is a prefix key in a lot of places, and tmux takes it globally. **`C-x C-x`
sends one literal `C-x`** to the focused pane, which recovers every one of these:

| Lost to tmux | Get it back with |
|--------------|------------------|
| nvim `<C-x>` — decrement number | `C-x C-x` |
| nvim insert `<C-x>` — completion sub-mode | `C-x C-x` then `<C-f>` / `<C-l>` / `<C-o>` |
| NvimTree `<C-x>` — open in horizontal split | `C-x C-x` |
| Neogit `<C-x>` — open in horizontal split | `C-x C-x` |
| Diffview `g<C-x>` — cycle layouts | `g` then `C-x C-x` |
| bash `C-x C-e` (edit command in `$EDITOR`), `C-x C-x`, macros, glob | `C-x C-x` then the second key |

Navigation also claims `C-l`, so the shell loses clear-screen. `<prefix> C-l`
clears instead.

### tmux keys

| Key | Action |
|-----|--------|
| `<prefix> \|` | Split side by side (like `:vsplit`) |
| `<prefix> -` | Split stacked (like `:split`) |
| `<prefix> c` | New window (opens in the current pane's directory) |
| `<prefix> z` | Zoom / unzoom the focused pane — the tmux answer to `<C-w>o` |
| `<prefix> d` | Detach (session keeps running) |
| `<prefix> r` | Reload `tmux.conf` |
| `<prefix> [` | Enter copy mode |
| `<prefix> ?` | List all key bindings |

Splits and new windows inherit the current pane's directory.

### Copy mode (vi keys)

`<prefix> [` enters copy mode, where motions are vi-style:

| Key | Action |
|-----|--------|
| `k` / `j`, `<C-b>` / `<C-f>`, `g` / `G` | Move, page, top / bottom |
| `/pattern` , `?pattern` | Search forward / backward, `n` / `N` to repeat |
| `v` | Start selection (`<C-v>` toggles block select) |
| `y` | Yank to the **macOS clipboard** and exit |
| `<Esc>` or `q` | Leave copy mode |

This is now how you read back through Claude's output — scroll history is 100000
lines, and searching with `/` beats scrolling. The nvim `<PageUp>` trick in
**Terminal Buffers** above still applies to terminal buffers opened *inside* nvim,
which under tmux you mostly will not need.

Yanking in nvim also reaches the macOS clipboard: `allow-passthrough on` plus
`set-clipboard on` let nvim's OSC 52 escapes travel out through tmux to WezTerm.
tmux's own copy-mode selections go through `pbcopy` instead. Two separate paths,
both configured.

### Why nvim does not map `<C-h/j/k/l>`

`init.lua` deliberately does *not* set those keys. `vim-tmux-navigator` claims
them and loads after `init.lua`, so anything set there is silently overridden —
which was in fact the case for a long time. Use `:TmuxNavigateLeft` and friends
if you need them from a command.

Also: nvim no longer opens a terminal buffer on startup when `$TMUX` is set,
since shells live in sibling panes. Outside tmux the old behaviour stands.

---

## Git Workflow (CLI + Diffview)

Staging, committing and pushing happen on the **command line**. Neovim's job is to
*show* you the repo. Three tools, three altitudes:

| Tool | Question it answers | Scope |
|------|---------------------|-------|
| gitsigns | "what did I just change on this line?" | current buffer, inline |
| Diffview | "what does this whole change look like?" | repo-wide, side-by-side |
| Neogit | "what's the state of the repo?" | overview + launcher |

### Keybindings (`<leader>g`)

| Key | Action |
|-----|--------|
| `<leader>gg` | Neogit status dashboard |
| `<leader>gd` | Diff uncommitted (working tree vs index) |
| `<leader>gD` | Diff everything uncommitted vs last commit |
| `<leader>gb` | Review current branch, PR-style (`origin/master...HEAD`) |
| `<leader>gh` | History of the current file |
| `<leader>gH` | History of the current branch |
| `<leader>gq` | Close Diffview |

### The loop

1. `<leader>gg` — open Neogit in its own tab and leave it there.
2. Read the inline diff with `<Tab>` to expand, or press `d` for a Diffview
   side-by-side. Use `1`/`2`/`3`/`4` to set fold depth for a quick overview.
3. `g<Tab>` back to your code, fix things.
4. In a terminal split: `git add -p`, `git commit`, `git push`.
5. `g<Tab>` to Neogit — it has already refreshed.

Step 5 works because the `filewatcher` integration is enabled at a 1s interval, so
the status buffer repaints itself after any command-line git operation. You get a
live view of staged/unstaged without ever using Neogit's own staging keys.

### Diffview with revisions

This is where Diffview earns its place — `:DiffviewOpen` takes any git revision:

```vim
:DiffviewOpen                      " uncommitted: working tree vs index, with a
                                   " separate 'Staged changes' section in the panel
:DiffviewOpen HEAD                 " all uncommitted work as one diff vs last commit
:DiffviewOpen origin/master...HEAD " review a whole branch, PR-style (merge-base)
:DiffviewOpen master..other-branch " compare two branches
:DiffviewOpen HEAD~3               " the last three commits
:DiffviewOpen -- lua/custom        " scope to paths
:DiffviewFileHistory %             " this file's history, commit by commit
:DiffviewFileHistory               " whole branch history
:DiffviewClose
```

### Inside Diffview

| Key | Action |
|-----|--------|
| `<Tab>` / `<S-Tab>` | Next / previous file — works in the panel *and* in the diff |
| `[F` / `]F` | First / last file |
| `<leader>e` / `<leader>b` | Focus / toggle the file panel |
| `gf` | Open the real file in the previous tab |
| `<C-w>gf` | Open the real file in a new tab |
| `<C-w><C-f>` | Open the real file in a split |
| `g<C-x>` | Cycle layouts (side-by-side and others) |
| `L` | Commit log for the selected entry |
| `i` | Toggle list / tree view in the panel |
| `zR` / `zM` | Expand / collapse all folds |
| `[x` / `]x` | Previous / next merge conflict |
| `<leader>co` / `<leader>ct` / `<leader>cb` | Choose OURS / THEIRS / BASE for a conflict |
| `-` or `s` | Stage / unstage — ignore these, staging happens on the CLI |

Note: `<leader>b` is the DAP breakpoint toggle globally, but inside Diffview buffers
it is remapped buffer-locally to toggle the file panel.

### Inline, while editing

No need to leave the buffer for small checks — see **Git Hunks** above:
`]c` / `[c` to jump between changes, `<leader>hp` to preview a hunk,
`<leader>hd` to diff against the index, `<leader>hD` against the last commit,
`<leader>tb` for inline blame.

---

## Neogit (Git Interface)

Open Neogit with `:Neogit` (or bind it to a key of your choice).

### Status Buffer

| Key | Action |
|-----|--------|
| `j` / `k` | Move down / up |
| `<Tab>` / `za` | Toggle fold |
| `zo` | Open fold |
| `1` / `2` / `3` / `4` | Set fold depth |
| `s` | Stage hunk/file |
| `S` | Stage all unstaged |
| `<C-s>` | Stage everything |
| `u` | Unstage |
| `U` | Unstage all staged |
| `K` | Untrack file |
| `x` | Discard changes |
| `<CR>` | Go to file |
| `<S-CR>` | Peek file |
| `<C-v>` | Open in vertical split |
| `<C-x>` | Open in horizontal split |
| `<C-t>` | Open in new tab |
| `o` | Open tree |
| `{` / `}` | Previous / next hunk header |
| `<C-k>` / `<C-j>` | Peek up / down |
| `<C-n>` / `<C-p>` | Next / previous section |
| `[c` / `]c` | Scroll diff up / down |
| `y` | Show refs |
| `Y` | Yank selected |
| `$` | Command history |
| `Q` | Run command |
| `<C-r>` | Refresh buffer |
| `I` | Init repo |
| `q` | Close |

### Popup Menus (from Status Buffer)

| Key | Popup |
|-----|-------|
| `?` | Help |
| `c` | Commit |
| `b` | Branch |
| `B` | Bisect |
| `p` | Pull |
| `P` | Push |
| `f` | Fetch |
| `l` | Log |
| `r` | Rebase |
| `m` | Merge |
| `v` | Revert |
| `A` | Cherry Pick |
| `Z` | Stash |
| `X` | Reset |
| `d` | Diff |
| `M` | Remote |
| `t` | Tag |
| `i` | Ignore |
| `w` | Worktree |

### Commit Editor

| Key | Action |
|-----|--------|
| `<C-c><C-c>` | Submit commit (normal + insert) |
| `<C-c><C-k>` | Abort commit (normal + insert) |
| `q` | Close (normal only) |
| `<M-p>` / `<M-n>` | Previous / next message |
| `<M-r>` | Reset message |

### Rebase Editor

| Key | Action |
|-----|--------|
| `p` | Pick |
| `r` | Reword |
| `e` | Edit |
| `s` | Squash |
| `f` | Fixup |
| `x` | Execute |
| `d` | Drop |
| `b` | Break |
| `gk` / `gj` | Move entry up / down |
| `<CR>` | Open commit |
| `<C-c><C-c>` | Submit (normal + insert) |
| `<C-c><C-k>` | Abort (normal + insert) |
| `[c` / `]c` | Scroll diff up / down |
| `q` | Close |

### Finder

| Key | Action |
|-----|--------|
| `<CR>` | Select |
| `<C-c>` / `<Esc>` | Close |
| `<C-n>` / `<Down>` | Next |
| `<C-p>` / `<Up>` | Previous |
| `<Tab>` | Insert completion |
| `<C-y>` | Copy selection |
| `<Space>` | Toggle multiselect next |
| `<S-Space>` | Toggle multiselect previous |

### Typical Workflow

**1. Open the status buffer**
Run `:Neogit` to open the status view in a new tab. You'll see sections for unstaged changes, staged changes, recent commits, etc.

**2. Review changes**
Navigate with `j`/`k`. Press `<Tab>` to expand/collapse files and hunks. Use `<CR>` to jump to a file, or `d` to open the Diffview popup for a side-by-side diff.

**3. Stage changes**
Move the cursor to a file or individual hunk and press `s` to stage it. Use `S` to stage all unstaged files at once, or `<C-s>` to stage everything. If you staged too much, press `u` to unstage.

**4. Commit**
Press `c` to open the Commit popup. Choose an option (e.g. `c` again for a normal commit). The commit editor opens in a new tab — write your message, then press `<C-c><C-c>` to submit or `<C-c><C-k>` to abort.

**5. Pull and push**
Press `p` to open the Pull popup and pull from upstream. Press `P` to open the Push popup and push your commits. Each popup shows available flags (force, rebase, etc.) that you can toggle before confirming.

**6. Branching**
Press `b` for the Branch popup. From there you can checkout, create, rename, or delete branches. Neogit uses Telescope for branch selection.

**7. View history**
Press `l` for the Log popup. Choose `l` again for the current branch log, or `a` for all branches. The log opens in a new tab with an ASCII commit graph.

**8. Stash work in progress**
Press `Z` for the Stash popup. Use `z` to stash, `p` to pop, `a` to apply, or `d` to drop a stash.

**9. Interactive rebase**
Press `r` for the Rebase popup. Choose `i` for interactive rebase. In the rebase editor, reorder commits with `gk`/`gj`, mark them with `p` (pick), `s` (squash), `f` (fixup), `r` (reword), or `d` (drop), then `<C-c><C-c>` to execute.

**10. Resolve conflicts**
After a merge or rebase conflict, the status buffer shows unmerged files. Open them with `<CR>`, fix the conflicts in the editor, then return to Neogit and stage the resolved files with `s`. Continue the rebase with `r` → continue, or complete the merge with `c` → commit.

### Amend a Commit

1. Stage your changes as usual (`s` on files/hunks)
2. Press `c` to open the Commit popup
3. Press `a` to **amend** — this opens the editor with the previous commit message pre-filled
4. Edit the message (or leave it as-is), then `<C-c><C-c>` to submit

To amend without changing the message: `c` → `e` (extend, amends without opening the editor).

### Push to Gerrit

Neogit's Push popup doesn't support arbitrary refspecs like `HEAD:refs/for/master` directly. Use the command runner instead:

1. From the status buffer, press `Q` to open the command prompt
2. Type: `push gerrit HEAD:refs/for/master`
3. Press `<CR>` to execute

This runs `git push gerrit HEAD:refs/for/master` under the hood.

### Configuration Notes

- **Open style:** `kind = "tab"` (status, log, stash, refs, commit select open in new tab; commit view in vsplit)
- **Graph style:** ASCII
- **Integrations:** Telescope (with fzf sorter), Diffview
- **Auto-refresh:** Enabled with filewatcher (1s interval)

---

## Treesitter Text Objects

| Key | Description |
|-----|-------------|
| `vaf` / `vif` | Select outer/inner function |
| `vac` / `vic` | Select outer/inner class |
| `vaa` / `via` | Select outer/inner argument/parameter |
| `daf`, `cif`, etc. | Works with any operator (delete, change, yank...) |
| `]m` / `[m` | Jump to next / previous function start |
| `]]` / `[[` | Jump to next / previous class start |
| `<leader>a` | Swap parameter with next |
| `<leader>A` | Swap parameter with previous |

**Treesitter context:** the enclosing function/class is pinned at the top of the window (max 3 lines) when scrolling inside long blocks.

---

## Python-Specific

- **LSP:** pyright (type checking, go-to-definition) + ruff (linting, formatting, import sorting)
- **Formatter:** ruff (fix + format, replaces black/isort)
- **Debugger:** debugpy (Launch file, FastAPI, FastAPI+SSL configs)

### Verifying the Setup

| Command | What it shows |
|---------|---------------|
| `:LspInfo` | Active LSP clients — should show `pyright` and `ruff` attached |
| `:Mason` | Mason package manager — `pyright`, `ruff`, `debugpy` should be installed |
| `:lua vim.diagnostic.setloclist()` | All diagnostics in a location list |
| `:lua print(vim.inspect(vim.lsp.get_clients()))` | Full details of all active LSP clients |

### LSP Keybindings (in a Python buffer)

| Key | Action |
|-----|--------|
| `grd` | Go to definition |
| `grD` | Go to declaration |
| `grr` | Find all references |
| `gri` | Go to implementation |
| `grt` | Go to type definition |
| `gra` | Code actions (organize imports, quick fixes) |
| `grn` | Rename symbol across project |
| `K` | Hover docs for symbol under cursor |
| `gO` | Document symbols (outline of current file) |
| `gW` | Workspace symbols (search across project) |
| `<leader>th` | Toggle inlay hints |
| `<leader>q` | Open diagnostics quickfix list |

### Formatting

| Key / Command | Action |
|---------------|--------|
| `<leader>f` | Format buffer (runs ruff fix + ruff format) |
| `:lua require("conform").format()` | Same, explicit call |

### Debugging

| Key | Action |
|-----|--------|
| `<F5>` | Start / continue debugging |
| `<F1>` | Step into |
| `<F2>` | Step over |
| `<F3>` | Step out |
| `<F7>` | Toggle DAP UI |
| `<leader>b` | Toggle breakpoint |
| `<leader>B` | Set conditional breakpoint |

Three debug configurations are available (select with `<F5>`):
1. **Launch file** — runs the current Python file
2. **FastAPI (Poetry)** — runs uvicorn with SSL on port 8001
3. **FastAPI (No SSL)** — runs uvicorn on port 8000
