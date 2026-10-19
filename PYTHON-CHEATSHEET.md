# Neovim (LazyVim) – Python Cheat Sheet

`<leader>` = **Space**. Press `<leader>` and wait ~500ms to get a **which-key** popup
listing every key you can press next, grouped and labeled. This is the single best way
to discover keys in this config — when in doubt, press Space and read the popup. Nested
prefixes (e.g. `<leader>g` for git, `<leader>x` for diagnostics) pop up their own
sub-menu the same way.

This document has two halves:
- **Part A** is general Vim/Neovim knowledge — true in *any* Neovim config, not just
  this one. Read it top to bottom once; it's the part that makes everything else click.
- **Part B** is specific to *this* config (LazyVim + the Python setup added here).

---

# Part A — Vim/Neovim Basics

If you've never used Vim before, the single biggest mental shift is: **you are almost
always in Normal mode**, and Normal mode keys are *commands*, not characters. Typing
`dw` doesn't insert the letters d and w — it deletes a word. Typing is reserved for
Insert mode, which you enter on purpose and leave immediately after.

## A1. Modes

| Mode | How to enter | What it's for | How to leave |
|------|--------------|----------------|---------------|
| **Normal** | `Esc` (default/start mode) | Moving around, running commands | *(you're already here)* |
| **Insert** | `i`, `a`, `o`, etc. (below) | Typing text | `Esc` |
| **Visual** | `v` | Selecting characters | `Esc` |
| **Visual Line** | `V` | Selecting whole lines | `Esc` |
| **Visual Block** | `Ctrl-v` | Selecting a rectangular block (columns) | `Esc` |
| **Command-line** | `:` | Running `:` commands like `:w`, `:%s/.../.../g` | `Enter` to run, `Esc` to cancel |
| **Terminal** | opening a terminal (`Ctrl-/`) | A real shell inside a buffer | `Esc` or `Ctrl-\ Ctrl-n` to go back to Normal |

`Esc` is the universal "go back to Normal mode" key. If you're ever unsure what mode
you're in or what's about to happen, hit `Esc` first.

## A2. Entering Insert mode

These all drop you into Insert mode at a different spot — which one you use matters:

| Key | Inserts... |
|-----|------------|
| `i` | before the cursor |
| `a` | after the cursor |
| `I` | at the start of the line (first non-blank char) |
| `A` | at the end of the line |
| `o` | on a **new line below**, auto-indented |
| `O` | on a **new line above**, auto-indented |
| `cc` / `S` | clears the current line and inserts |
| `C` | clears from cursor to end of line and inserts |

## A3. Moving around (Normal mode)

### Character / line
| Key | Moves |
|-----|-------|
| `h` `j` `k` `l` | left / down / up / right (arrow keys also work) |
| `0` | start of line (column 0) |
| `^` | start of line (first non-blank char) |
| `$` | end of line |
| `gg` | top of file |
| `G` | bottom of file |
| `{count}G` or `:{count}` | go to line `{count}`, e.g. `42G` |

### Words
| Key | Moves |
|-----|-------|
| `w` | next word start |
| `b` | previous word start |
| `e` | next word end |
| `W` `B` `E` | same, but by WORD (whitespace-separated, ignores punctuation) |

### Screen / paragraphs
| Key | Moves |
|-----|-------|
| `Ctrl-d` / `Ctrl-u` | half page down / up |
| `Ctrl-f` / `Ctrl-b` | full page down / up |
| `}` / `{` | next / previous blank-line paragraph break |
| `zz` | center the cursor line on screen |
| `H` / `M` / `L` | top / middle / bottom of visible screen |

### Find on the current line
| Key | Moves |
|-----|-------|
| `f{char}` | jump to next `{char}` on the line |
| `F{char}` | jump to previous `{char}` on the line |
| `t{char}` | jump to just before next `{char}` |
| `;` / `,` | repeat the last `f`/`t`/`F`/`T` forward / backward |
| `%` | jump to matching `(`/`{`/`[` |

### Search (moves across the whole file)
| Key | Action |
|-----|--------|
| `/pattern` then `Enter` | search forward |
| `?pattern` then `Enter` | search backward |
| `n` / `N` | next / previous match (direction-aware in this config) |
| `*` / `#` | search forward / backward for the word under the cursor |

> In this config, `Esc` also clears search highlighting (`:noh`) in addition to leaving
> whatever mode you're in.

## A4. Counts — the universal multiplier

Almost any motion or command can be prefixed with a number to repeat it:
- `5j` → down 5 lines
- `3w` → forward 3 words
- `2dd` → delete 2 lines
- `10x` → delete 10 characters

## A5. Editing

| Key | Action |
|-----|--------|
| `x` | delete character under cursor |
| `X` | delete character before cursor |
| `dd` | delete (cut) current line |
| `yy` | yank (copy) current line |
| `p` | paste after cursor / below line |
| `P` | paste before cursor / above line |
| `u` | undo |
| `Ctrl-r` | redo |
| `.` | repeat the last change — extremely useful, e.g. `x` then `.....` |
| `J` | join current line with the next |
| `~` | toggle case of character under cursor |

### Operator + motion = the real power of Vim

Most edit commands are an **operator** followed by a **motion** or **text object**.
The operator tells Vim *what to do*, the motion/text-object tells it *where*:

| Operator | Meaning |
|----------|---------|
| `d` | delete |
| `c` | change (delete, then enter Insert mode) |
| `y` | yank (copy) |
| `>` / `<` | indent / outdent |
| `gu` / `gU` | lowercase / uppercase |

Combine with any motion from A3, e.g.:
- `dw` — delete to next word
- `d$` or `D` — delete to end of line
- `c$` or `C` — change to end of line
- `dG` — delete to end of file
- `d}` — delete to next paragraph break
- `cf)` — change up to and including the next `)`
- `yy` then `3p` — copy a line, paste it 3 times
- `ciw` — see text objects below, this is the one you'll use constantly

### Text objects — operate on a "thing", not just a motion

Text objects come in `i` (inner, excludes the delimiters) and `a` (around, includes
them) flavors. Combine with an operator:

| Text object | Selects |
|-------------|---------|
| `iw` / `aw` | inner / around word |
| `is` / `as` | inner / around sentence |
| `ip` / `ap` | inner / around paragraph |
| `i"` / `a"` | inside / around double quotes |
| `i'` / `a'` | inside / around single quotes |
| `i(` `ib` / `a(` `ab` | inside / around `( )` |
| `i{` `iB` / `a{` `aB` | inside / around `{ }` |
| `i[` / `a[` | inside / around `[ ]` |

So `ciw` = "change inner word" (change whatever word the cursor is on, regardless of
cursor position within it), `di"` = "delete inside quotes", `ya(` = "yank around
parens including the parens themselves". This is one of the most useful habits to
build early.

This config adds extra text objects on top of the stock ones (via `mini.ai`), very
relevant for Python:

| Text object | Selects |
|-------------|---------|
| `if` / `af` | inner / around **function** (treesitter-aware) |
| `ic` / `ac` | inner / around **class** |
| `io` / `ao` | inner / around a code **block** (if/for/while/function body) |
| `iu` / `au` | inner / around a function **call**, e.g. cursor inside `foo(1, 2)` |
| `id` | a number (digits) under/after the cursor |
| `ig` | the whole buffer |

Example: cursor anywhere inside a Python function → `daf` deletes the entire function;
`vac` visually selects the whole class including its `class` line.

## A6. Visual mode

1. Press `v` (char-wise), `V` (line-wise), or `Ctrl-v` (block-wise) to start a selection.
2. Move the cursor with any motion from A3 to extend it.
3. Apply an operator: `d` delete, `y` yank, `c` change, `>`/`<` indent, `gu`/`gU` case,
   `J` join, or `:` to run a command on the selected lines (e.g. `:s/old/new/g`).
4. `gv` reselects the last visual selection.

Block mode (`Ctrl-v`) is handy for editing a column across multiple lines, e.g.
select a block then `I` to insert text at the start of every line in the block, or `A`
to append at the end of each.

## A7. Registers, marks, and macros

- **Registers** store yanked/deleted text. `"ayy` yanks a line into register `a`;
  `"ap` pastes it. Unnamed `""` is used when you don't specify one. `"0` always holds
  the last **yank** (not delete), handy for pasting the same thing repeatedly even
  after deleting other things in between.
- **Marks**: `ma` sets mark `a` at the cursor; `` `a `` jumps back to it exactly,
  `'a` jumps to the start of its line. `` `` `` jumps back to your position before the
  last jump — great after searching or jumping far away.
- **Macros**: `qa` starts recording into register `a`, do some edits, `q` stops
  recording, `@a` replays it, `5@a` replays it 5 times, `@@` repeats the last macro
  played. Great for repetitive mechanical edits across many lines.

## A8. Command-line mode (`:`)

| Command | Action |
|---------|--------|
| `:w` | save (write) |
| `:q` | quit (fails if there are unsaved changes) |
| `:wq` or `:x` | save and quit |
| `:q!` | quit, discard changes |
| `:e {path}` | open/edit a file |
| `:%s/old/new/g` | replace all `old` with `new` in the file |
| `:%s/old/new/gc` | same, but confirm each replacement |
| `'<,'>s/old/new/g` | replace only in the visual selection (auto-filled after `v...:`) |
| `:help {topic}` | open Neovim's built-in help for anything, e.g. `:help gu` |

## A9. Folding

| Key | Action |
|-----|--------|
| `za` | toggle fold under cursor |
| `zo` / `zc` | open / close fold |
| `zR` | open all folds |
| `zM` | close all folds |

Useful for collapsing long functions/classes to see file structure at a glance.
In this config folds are treesitter-based, so they align with Python's
function/class/block structure.

---

# Part B — This config (LazyVim + Python)

## B1. What was changed

Backup of the original config: `~/.config/nvim.bak-2026-09-29/`

| File | Change |
|------|--------|
| `lazyvim.json` | Enabled LazyVim extras: `lang.python`, `lang.toml`, `dap.core`, `test.core` (kept `editor.neo-tree`) |
| `lua/plugins/python.lua` | **New.** Mason installs `pyright`, `ruff`, `debugpy`; treesitter parsers (`python`, `toml`, `requirements`, `rst`, `ninja`); pyright settings; ruff as formatter (fix → sort imports → format); neotest uses pytest; `<leader>r…` run keymaps |
| `after/ftplugin/python.lua` | **New.** 4-space indent, spaces not tabs, ruler at column 88 |

### What each part does
- **pyright** (LSP): types, go-to-definition, hover docs, completion, rename.
- **ruff** (LSP + formatter): fast linting, import sorting, formatting (Black-compatible).
- **venv-selector**: pick the virtualenv / conda env so pyright and the debugger use the right interpreter.
- **nvim-dap + dap-ui + debugpy**: breakpoints, stepping, variables view.
- **neotest + neotest-python**: run/debug pytest tests from the editor.
- **taplo** (via `lang.toml`): completion and validation for `pyproject.toml`.

### Worth knowing
- **Format on save is OFF** in your config (`vim.g.autoformat = false` in `lua/config/options.lua`).
  Format by hand with `<leader>cf`, or turn it on with `<leader>uf` (current buffer: `<leader>uF`).
- The interpreter used by the run keys, the tests and the debugger is picked in this order:
  the venv you selected with `<leader>cv` (`$VIRTUAL_ENV`), then a `.venv/` or `venv/` folder
  in or above the file's folder, then system `python3`.
- To run tests and debug, install **pytest** (for tests) and **debugpy** (for debugging tests) inside the
  project's venv: `pip install pytest debugpy`.
- Optional: install `uv` (`sudo pacman -S uv`) to manage venvs. venv-selector finds `.venv` folders made by uv.
- To use **basedpyright** instead of pyright, add `vim.g.lazyvim_python_lsp = "basedpyright"` to `lua/config/options.lua`.
- To see or install tools: `:Mason`. Plugins: `:Lazy`. Extras: `:LazyExtras`. Health check: `:checkhealth`.

---

## B2. Python-specific keys

| Key | Action |
|-----|--------|
| `<leader>cv` | Select virtualenv (VenvSelect) — run this first when opening a new project |
| `<leader>rr` | Run current file (saves first, output in a terminal split) |
| `<leader>ra` | Run current file, prompts for CLI arguments first |
| `<leader>rp` | Open a Python REPL using the active venv's interpreter |
| `<leader>dPt` | Debug the pytest **test method** under the cursor |
| `<leader>dPc` | Debug the pytest **test class** under the cursor |

> `<leader>dP` alone is **"Pause"** in the debugger (see B5), so after `<leader>dP`
> quickly press `t` or `c` — don't pause between them or it'll fire as plain Pause.

A typical first-time-in-a-project flow:
1. `<leader>cv` → pick the project's venv (or create one externally and point at it).
2. Open a `.py` file, write some code.
3. `<leader>rr` to run it, or `<leader>tr` (B6) to run the nearest test.
4. `<leader>cf` to format when you're ready to clean it up.

---

## B3. Code / LSP

These work in any file with an active language server (Python via pyright/ruff here).

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | References (everywhere a symbol is used) |
| `gI` | Go to implementation |
| `gy` | Go to type definition |
| `gD` | Go to declaration |
| `K` | Hover docs (docstring, type signature) |
| `gK` / `Ctrl-k` (insert mode) | Signature help (argument hints while typing a call) |
| `<leader>ca` | Code action (quick fixes — e.g. add missing import, apply a ruff fix) |
| `<leader>cr` | Rename symbol (renames every usage, project-wide) |
| `<leader>cR` | Rename the current file (and updates imports where supported) |
| `<leader>cf` | Format file / selection (ruff: fix → sort imports → format) |
| `<leader>cd` | Show diagnostics for the current line in a floating window |
| `]d` / `[d` | Next / previous diagnostic (any severity) |
| `]e` / `[e` | Next / previous **error** specifically |
| `]w` / `[w` | Next / previous **warning** specifically |
| `<leader>ss` | Symbols in current file (functions, classes — fuzzy searchable) |
| `<leader>sS` | Symbols across the whole workspace |
| `<leader>cs` | Symbols outline sidebar (Trouble) |
| `<leader>cS` | LSP references/definitions list (Trouble) |
| `<leader>xx` | All diagnostics in the project (Trouble) |
| `<leader>xX` | Diagnostics for the current buffer only (Trouble) |
| `<leader>cl` | LSP info for the current buffer (which servers are attached) |
| `<leader>uh` | Toggle inlay hints (inferred types shown inline, e.g. after `=`) |

### Completion (blink.cmp, Insert mode)
| Key | Action |
|-----|--------|
| `Ctrl-n` / `Ctrl-p` | Next / previous completion item |
| `Ctrl-y` / `Enter` | Accept selected item |
| `Ctrl-Space` | Open completion menu / show docs for current item |
| `Ctrl-e` | Close completion menu |
| `Tab` / `Shift-Tab` | Jump forward / backward through snippet placeholders (after accepting a snippet, e.g. a function signature) |

---

## B4. File navigation & diagnostics lists

- **`]d`/`[d` etc.** (B3) jump between diagnostics one at a time, in the current buffer.
- **Trouble** (`<leader>xx`, `<leader>cs`, …) opens a persistent sidebar list you can
  browse and jump from — better when there are many issues across many files.
- **Quickfix** (`<leader>xq` to toggle, `]q`/`[q` to navigate) is Vim's built-in results
  list, populated by things like project-wide search-and-replace or `:vimgrep`.

---

## B5. Debugging (nvim-dap)

1. Put a breakpoint on a line: `<leader>db`
2. Start: `<leader>dc`, then choose **"file"** (or "file:args")
3. Step through the code with the keys below. The DAP UI (variables, call stack,
   breakpoints, REPL) opens automatically when a session starts.

| Key | Action |
|-----|--------|
| `<leader>db` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint (prompts for a condition expression) |
| `<leader>dc` | Start / continue |
| `<leader>da` | Run with args (prompts for CLI arguments) |
| `<leader>dC` | Run to cursor |
| `<leader>dg` | Go to line, without executing anything in between |
| `<leader>dO` | Step over |
| `<leader>di` | Step into |
| `<leader>do` | Step out |
| `<leader>dj` / `<leader>dk` | Move down / up the call stack frame |
| `<leader>dl` | Run last (repeat the previous debug session config) |
| `<leader>dP` | Pause |
| `<leader>dt` | Terminate |
| `<leader>ds` | Show session info |
| `<leader>du` | Toggle DAP UI |
| `<leader>de` | Evaluate expression under cursor (also works on a visual selection) |
| `<leader>dr` | Toggle the DAP REPL (type expressions interactively) |
| `<leader>dw` | Hover widgets (inspect the variable under the cursor) |

While stopped at a breakpoint, hovering a variable with `<leader>dw` or opening the
DAP UI's "Scopes" panel is usually faster than typing expressions into the REPL.

---

## B6. Testing (neotest + pytest)

| Key | Action |
|-----|--------|
| `<leader>tr` | Run nearest test (cursor inside a test function or class) |
| `<leader>tt` | Run all tests in the current file |
| `<leader>tT` | Run all test files in the project |
| `<leader>tl` | Re-run the last test |
| `<leader>td` | Debug nearest test (opens the DAP UI, breakpoints work) |
| `<leader>ta` | Attach to a currently running test |
| `<leader>ts` | Toggle the test summary tree (pass/fail overview, navigate & jump) |
| `<leader>to` | Show output of the test under the cursor |
| `<leader>tO` | Toggle the persistent output panel |
| `<leader>tw` | Watch the current file (re-run its tests automatically on save) |
| `<leader>tS` | Stop a running test |

Results show up as inline virtual text (✓/✗ next to each test) and in the quickfix
list / Trouble on failure.

---

## B7. Files & search (Snacks picker)

All pickers open a fuzzy-searchable floating window. Type to filter, the list updates live.

| Key | Action |
|-----|--------|
| `<leader><space>` / `<leader>ff` | Find files (from project root) |
| `<leader>fF` | Find files (from current working directory) |
| `<leader>fr` / `<leader>fR` | Recent files (project / cwd) |
| `<leader>fg` | Find files tracked by git |
| `<leader>fb` | Switch buffer (open files) |
| `<leader>fB` | Switch buffer, including hidden/no-file buffers |
| `<leader>fc` | Find a Neovim config file to edit |
| `<leader>fp` | Switch between recent projects |
| `<leader>fn` | New (empty) file |
| `<leader>/` / `<leader>sg` | Live grep text in project |
| `<leader>sG` | Live grep text in current working directory |
| `<leader>sw` | Grep the word under the cursor (or current visual selection) |
| `<leader>sb` | Fuzzy-search lines in the current buffer |
| `<leader>sB` | Grep across all open buffers |
| `<leader>sr` | Project-wide search & replace (grug-far) |
| `<leader>sd` / `<leader>sD` | All diagnostics / current-buffer diagnostics |
| `<leader>sh` | Help pages |
| `<leader>sk` | All keymaps (search what a key does, or find a key for an action) |
| `<leader>sm` | Jump to a mark |
| `<leader>sj` | Jumplist |
| `<leader>sq` | Quickfix list |
| `<leader>su` | Undo history tree |
| `<leader>sR` | Resume the last picker where you left off |
| `<leader>sC` / `<leader>sc` | Ex commands / command-line history |
| `<leader>st` / `<leader>sT` | TODO/FIXME comments in the project |

### Inside any picker window
| Key | Action |
|-----|--------|
| `Ctrl-j` / `Ctrl-k` (or `Ctrl-n`/`Ctrl-p`) | Move selection down / up |
| `Enter` | Open selected item |
| `Ctrl-v` | Open in a vertical split |
| `Ctrl-s` | Open in a horizontal split |
| `Ctrl-t` | Open in a new tab |
| `Tab` | Multi-select item, move to next |
| `Ctrl-q` | Send all results to the quickfix list |
| `Alt-p` | Toggle a preview pane |
| `Esc` (twice) | Close the picker |

---

## B8. Buffers, windows, tabs

**Buffer** = an open file in memory. **Window** = a viewport showing a buffer (you can
split the screen into several). **Tab** = a collection of windows (rarely needed in
this workflow — most people just use buffers + splits).

### Buffers
| Key | Action |
|-----|--------|
| `Shift-h` / `Shift-l` (or `[b`/`]b`) | Previous / next buffer |
| `<leader>bb` | Switch to the previously used buffer |
| `<leader>bd` | Close (delete) current buffer |
| `<leader>bo` | Close all **other** buffers |
| `<leader>bD` | Close buffer and its window |
| `<leader>be` | Buffer explorer sidebar (neo-tree, lists open buffers) |

### Windows (splits)
| Key | Action |
|-----|--------|
| `<leader>-` | Split window below |
| `<leader>\|` | Split window right |
| `Ctrl-h/j/k/l` | Move focus between windows |
| `Ctrl-Up/Down/Left/Right` | Resize the current window |
| `<leader>wd` | Close current window |
| `<leader>wm` | Toggle zoom (maximize current window, same key toggles back) |
| `<leader>uz` | Toggle zen mode (distraction-free, hides UI chrome) |

### Tabs
| Key | Action |
|-----|--------|
| `<leader><tab><tab>` | New tab |
| `<leader><tab>]` / `<leader><tab>[` | Next / previous tab |
| `<leader><tab>d` | Close tab |
| `<leader><tab>o` | Close all other tabs |

---

## B9. File explorer (neo-tree)

Opened with `<leader>e` (project root) or `<leader>E` (current working dir). This
config explicitly kept **neo-tree** rather than the newer Snacks explorer.

| Key | Action (inside the tree, cursor on a node) |
|-----|---------------------------------------------|
| `l` or `Enter` | Open file / expand folder |
| `h` | Close (collapse) folder, or go to parent |
| `a` | Add a new file/folder |
| `d` | Delete |
| `r` | Rename |
| `m` | Move |
| `y` / `x` / `p` | Copy / cut / paste |
| `Y` | Copy the file's full path to the clipboard |
| `O` | Open with the system's default application |
| `P` | Toggle a preview of the file under the cursor |
| `R` | Refresh the tree |
| `?` | Show all neo-tree keymaps |

| Key | Opens... |
|-----|----------|
| `<leader>e` / `<leader>fe` | File explorer (project root) |
| `<leader>E` / `<leader>fE` | File explorer (current working directory) |
| `<leader>ge` | Git status explorer (changed files) |
| `<leader>be` | Buffer explorer (open files) |

---

## B10. Git (gitsigns + lazygit)

Gitsigns shows change markers in the gutter (added/changed/deleted lines vs. the last
commit) for any file in a git repo, and lets you stage/reset hunks without leaving the
buffer.

| Key | Action |
|-----|--------|
| `]h` / `[h` | Next / previous changed hunk |
| `]H` / `[H` | Last / first changed hunk in the file |
| `<leader>ghs` | Stage hunk under cursor (or selection) |
| `<leader>ghr` | Reset (discard) hunk under cursor |
| `<leader>ghS` | Stage entire buffer |
| `<leader>ghR` | Reset entire buffer |
| `<leader>ghu` | Undo last stage |
| `<leader>ghp` | Preview hunk diff inline |
| `<leader>ghb` | Blame current line (full commit info) |
| `<leader>ghB` | Blame whole buffer |
| `<leader>ghd` | Diff current file against the index |
| `ih` (text object) | Select the hunk under cursor, e.g. `dih` |

### Project-level git
| Key | Action |
|-----|--------|
| `<leader>gg` | Open **lazygit** (full terminal git UI) at the project root |
| `<leader>gG` | Open lazygit at the current working directory |
| `<leader>gl` / `<leader>gL` | Git log (project / cwd) |
| `<leader>gf` | File history for the current file |
| `<leader>gb` | Git blame for the current line (as a picker) |
| `<leader>gB` | Open the current line on the remote (GitHub/GitLab) in a browser |
| `<leader>ge` | Git status explorer (see B9) |

Most day-to-day git work (staging, committing, branching, diffing, pushing) is easiest
inside **lazygit** (`<leader>gg`) — it's a full standalone TUI; `?` inside it shows its
own help.

---

## B11. Editing helpers

| Key | Action |
|-----|--------|
| `gcc` | Toggle comment on current line |
| `gc` (visual) | Toggle comment on selection |
| `gc{motion}` | Comment the target of a motion, e.g. `gcap` comments a paragraph |
| `gco` / `gcO` | Insert a new commented line below / above and start typing |
| `Alt-j` / `Alt-k` | Move current line/selection down / up |
| `s{char}{char}` | **Flash** jump: shows labels on matching 2-char positions anywhere visible on screen; type the label to jump instantly |
| `S` | Flash jump by treesitter node (jump to a whole expression/block) |
| `]f` / `[f` | Next / previous function |
| `]c` / `[c` | Next / previous class |
| `vaf` / `vif` | Select around / inside function (see A5 for the full text-object list) |
| `vac` / `vic` | Select around / inside class |
| `u` / `Ctrl-r` | Undo / redo |
| `<leader>uf` | Toggle format-on-save (current buffer only) |
| `<leader>uF` | Toggle format-on-save (globally) |
| `<leader>us` | Toggle spell checking |
| `<leader>ul` | Toggle line numbers |
| `<leader>uL` | Toggle relative line numbers |
| `<leader>uw` | Toggle line wrap |
| `<leader>ud` | Toggle diagnostics display |
| `<leader>ug` | Toggle indent guides |
| `<leader>uc` | Toggle conceal (e.g. markdown rendering) |

`s` is worth practicing early — it's often faster than `/search` + `n` for jumping
anywhere currently visible on screen.

---

## B12. Terminal

| Key | Action |
|-----|--------|
| `Ctrl-/` | Toggle a floating terminal (project root) and focus it |
| `<leader>ft` | Open a terminal at the project root |
| `<leader>fT` | Open a terminal at the current working directory |
| `Esc` or `Ctrl-\ Ctrl-n` (in terminal mode) | Leave terminal mode back to Normal mode, without closing it |

---

## B13. Help & discovery

| Key | Action |
|-----|--------|
| `<leader>sk` | Search all keymaps (fuzzy — type what you think it's called) |
| `<leader>?` | Show keymaps local to the current buffer/filetype |
| `<leader>l` | Open Lazy (plugin manager — update/install/clean plugins) |
| `<leader>cm` | Open Mason (LSP/formatter/debugger installer) |
| `<leader>L` | LazyVim changelog |
| `:LazyExtras` | Browse/toggle official LazyVim extras (what added `lang.python` etc.) |
| `:checkhealth` | Diagnose config/plugin problems |
| `:help {topic}` | Neovim's built-in manual, e.g. `:help motion.txt` |

---

## B14. Glossary

- **LSP (Language Server Protocol)** — a background process (here: `pyright`, `ruff`)
  that understands your code's types/structure and powers go-to-definition, hover,
  rename, diagnostics, and completion.
- **Treesitter** — a parser that builds a real syntax tree of your code (not just
  regex), used for accurate syntax highlighting, text objects (`if`/`af`), folding,
  and context-aware jumps (`]f`, `]c`).
- **Mason** — installs and manages LSP servers, formatters, linters, and debug adapters
  (pyright, ruff, debugpy) without needing system package managers.
- **Lazy / `lazy.nvim`** — the plugin manager. "LazyVim" is a pre-built config
  distribution on top of it; `:Lazy` manages the actual plugins.
- **DAP (Debug Adapter Protocol)** — the generic protocol `nvim-dap` uses to talk to
  debuggers; `debugpy` is the Python-specific adapter behind it.
- **Buffer vs window vs tab** — see B8.
- **venv** — a Python virtual environment; an isolated set of installed packages +
  interpreter for one project. `<leader>cv` tells this config which one to use.
- **Formatter vs linter** — a *formatter* (ruff's formatting step) rewrites code style
  (spacing, line length); a *linter* (ruff's lint step) flags likely bugs/style issues
  without necessarily fixing them automatically.
