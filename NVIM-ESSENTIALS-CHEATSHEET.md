# Neovim (LazyVim) – Essentials Cheat Sheet

The short list: the ~80 keys that cover most of your day-to-day work. Learn these
first. Once they're second nature, go to `PYTHON-CHEATSHEET.md` for the full reference
(debugging, tests, every picker, and so on).

`<leader>` = **Space**. Press it and wait: **which-key** pops up and shows every key you
can press next. When you forget something, press Space and read the popup.

---

## 0. How to learn this

1. Do the built-in tutorial once: `:Tutor` (about 30 min). It teaches the Vim basics hands-on.
2. Learn **one section per day** from this sheet. Use only those keys, even if it feels slow.
3. **Don't use the arrow keys or the mouse** for the first two weeks. It hurts at first and then it clicks.
4. If you notice yourself doing something tedious (pressing `j` 20 times, deleting
   characters one by one), there's a better key for it. Look it up in this sheet.

| Week | Focus |
|------|-------|
| 1 | Sections 1–4: modes, moving, editing. This is the core of Vim. |
| 2 | Sections 5–7: jumping, files, buffers/windows. This is how you move around the project. |
| 3 | Sections 8–10: code navigation, git, help. This is where nvim starts beating a GUI editor. |

---

## 1. Survival kit

| Key | Action |
|-----|--------|
| `Esc` | Back to Normal mode (also clears search highlight). **When in doubt, press Esc.** |
| `i` | Insert before cursor |
| `a` | Insert after cursor |
| `o` / `O` | New line below / above, and insert |
| `A` / `I` | Insert at end / start of line |
| `Ctrl-s` | Save (works in any mode) |
| `:w` / `:q` / `:wq` | Save / quit / save and quit |
| `:q!` | Quit, throw away changes |
| `<leader>qq` | Quit Neovim completely (all windows) |
| `u` / `Ctrl-r` | Undo / redo |

**Normal mode is the default.** In Normal mode keys are commands, not text. Enter
Insert mode to type, then press `Esc` right away when you're done.

---

## 2. Moving around

### The basics
| Key | Moves |
|-----|-------|
| `h` `j` `k` `l` | ← ↓ ↑ → |
| `w` / `b` | Next / previous word |
| `e` | End of word |
| `0` / `^` / `$` | Start of line / first character / end of line |
| `gg` / `G` | Top / bottom of file |
| `42G` | Go to line 42 |
| `Ctrl-d` / `Ctrl-u` | Half page down / up |
| `{` / `}` | Previous / next blank line (paragraph / code block) |
| `%` | Jump to the matching bracket `( ) [ ] { }` |
| `zz` | Center the screen on the cursor |

### On the current line
| Key | Moves |
|-----|-------|
| `f{char}` / `F{char}` | Jump to next / previous `{char}` |
| `t{char}` | Jump to just *before* next `{char}` |
| `;` / `,` | Repeat last `f`/`t` forward / backward |

### Counts
Put a number before a motion to repeat it: `5j` = down 5 lines, `3w` = 3 words forward.

> Tip: relative line numbers are **off** in your config. Turn them on with `<leader>uL`.
> They show you the exact count to type for `5j` / `12k`.

---

## 3. Editing: operator + motion

This is the most important idea in Vim. An edit is an **operator** (what to do)
followed by a **motion** or **text object** (where to do it).

| Operator | Meaning |
|----------|---------|
| `d` | delete (also cuts the text) |
| `c` | change (delete, then go into Insert mode) |
| `y` | yank (copy) |
| `>` / `<` | indent / outdent |

| Text object | Means |
|-------------|-------|
| `iw` / `aw` | inner / around word |
| `i"` / `i'` | inside quotes |
| `i(` / `i{` / `i[` | inside brackets |
| `if` / `af` | inside / around **function** |
| `ic` / `ac` | inside / around **class** |
| `ip` | inner paragraph |

**Learn these combos by heart:**

| Keys | Does |
|------|------|
| `ciw` | Change the word under the cursor |
| `ci"` | Change everything inside the quotes |
| `ci(` | Change the function arguments |
| `diw` | Delete word |
| `dd` | Delete line |
| `D` / `C` | Delete / change to end of line |
| `yy` | Copy line |
| `yiw` | Copy word |
| `daf` | Delete the whole function |
| `vaf` | Select the whole function |
| `>ip` | Indent the paragraph/block |

### Other editing keys
| Key | Action |
|-----|--------|
| `x` | Delete one character |
| `p` / `P` | Paste after / before |
| `.` | **Repeat the last change.** One of the most powerful keys there is. |
| `J` | Join the next line onto this one |
| `gcc` | Toggle comment on line (`gc` in visual mode) |
| `Alt-j` / `Alt-k` | Move line (or selection) down / up |
| `~` | Toggle upper/lowercase |

> On your local machine the clipboard is shared with your system: `y` copies to it and
> `p` pastes from it.

---

## 4. Visual mode (selecting)

| Key | Action |
|-----|--------|
| `v` | Select characters |
| `V` | Select whole lines |
| `Ctrl-v` | Select a block (columns) |
| `gv` | Reselect the last selection |

Select something, then press an operator: `d`, `y`, `c`, `>`, `<`, `gc` (comment).
In block mode (`Ctrl-v`), use `I` or `A` to type on every selected line at once.

---

## 5. Jumping and searching

| Key | Action |
|-----|--------|
| `s{char}{char}` | **Flash**: labels appear at every match on screen. Type the label to jump. Fastest way to move anywhere you can see. |
| `/text` `Enter` | Search forward (`?text` searches backward) |
| `n` / `N` | Next / previous match |
| `*` | Search for the word under the cursor |
| `Ctrl-o` | **Jump back** to where you were (after `gd`, search, `G`, …) |
| `Ctrl-i` / `Tab` | Jump forward again |
| `` `. `` | Jump to the last place you edited |
| `]f` / `[f` | Next / previous function |
| `]c` / `[c` | Next / previous class |

`Ctrl-o` is like a browser's back button. Use it a lot: jump somewhere to look at
something, then `Ctrl-o` to come back.

---

## 6. Files and project search

| Key | Action |
|-----|--------|
| `<leader><space>` | **Find file** by name (fuzzy) |
| `<leader>/` | **Search text** in the whole project (live grep) |
| `<leader>fr` | Recent files |
| `<leader>fb` | Open buffers |
| `<leader>sw` | Search the word under the cursor across the project |
| `<leader>sr` | Search & replace across the project |
| `<leader>e` | Toggle the file tree (neo-tree) |
| `<leader>sR` | Reopen the last picker where you left off |

**In a picker:** type to filter, `Ctrl-j`/`Ctrl-k` to move, `Enter` to open,
`Ctrl-v` to open in a vertical split, `Esc` to close.

**In the file tree:** `l`/`Enter` open, `h` close folder, `a` add file (end with `/`
for a folder), `r` rename, `d` delete, `m` move, `?` show all keys.

---

## 7. Buffers and windows

A **buffer** is an open file. A **window** is a view on screen (a split).

| Key | Action |
|-----|--------|
| `Shift-h` / `Shift-l` | Previous / next buffer (the tabs at the top) |
| `<leader>bb` | Switch to the last buffer you were in (toggle between two files) |
| `<leader>bd` | Close the current buffer |
| `<leader>bo` | Close all other buffers |
| `<leader>\|` | Split right |
| `<leader>-` | Split below |
| `Ctrl-h/j/k/l` | Move between windows |
| `<leader>wd` | Close the window |
| `<leader>wm` | Maximize / restore the window |
| `Ctrl-/` | Toggle a floating terminal |

---

## 8. Code navigation (LSP)

| Key | Action |
|-----|--------|
| `gd` | Go to definition (`Ctrl-o` to come back) |
| `gr` | Show all references |
| `K` | Show docs / type for the symbol under the cursor |
| `<leader>ca` | Code action (quick fix, add import, …) |
| `<leader>cr` | Rename symbol everywhere |
| `<leader>cf` | Format file (format-on-save is **off** in your config) |
| `]d` / `[d` | Next / previous problem (diagnostic) |
| `<leader>cd` | Show the full error message for this line |
| `<leader>xx` | List all problems in the project |
| `<leader>ss` | Jump to a function/class in this file |

**Completion (Insert mode):** `Ctrl-n`/`Ctrl-p` to move through suggestions,
`Enter` or `Ctrl-y` to accept, `Ctrl-e` to close the menu.

---

## 9. Git inside nvim

| Key | Action |
|-----|--------|
| `<leader>gg` | Open **lazygit** (stage, commit, push, branches: everything) |
| `]h` / `[h` | Next / previous changed chunk (hunk) |
| `<leader>ghp` | Preview what changed in this hunk |
| `<leader>ghs` | Stage this hunk |
| `<leader>ghr` | Discard this hunk |
| `<leader>ghb` | Who changed this line (blame) |

See `GIT-CHEATSHEET.md` for git itself.

---

## 10. When you're stuck

| Key | Action |
|-----|--------|
| `<leader>` (and wait) | which-key popup: what can I press next? |
| `<leader>sk` | Search all keymaps by name ("what's the key for…") |
| `<leader>sh` | Search Neovim help |
| `:Tutor` | The built-in Vim tutorial |
| `:checkhealth` | Something's broken? Start here. |
| `<leader>l` | Plugin manager (update plugins) |

---

## Practice drills

Open any Python file and do these until you don't have to think about them:

1. Jump to the top (`gg`), the bottom (`G`), then line 20 (`20G`).
2. Put your cursor in the middle of a word and change it with `ciw`.
3. Change a string's contents with `ci"` and a call's arguments with `ci(`.
4. Delete a line (`dd`), move down 3 (`3j`), paste it (`p`). Undo it all (`u u u`).
5. Change one word with `ciw`, then move to another word and press `.` to repeat it.
6. Use `s` + two letters to jump to a word on screen without touching `j`/`k`.
7. `gd` on a function call, read the definition, `Ctrl-o` back.
8. Open a file with `<leader><space>`, find some text with `<leader>/`, swap between
   the two files with `<leader>bb`.
9. Split right (`<leader>|`), move between the windows (`Ctrl-h`/`Ctrl-l`), close one (`<leader>wd`).
10. Select a function with `vaf` and comment it out with `gc`.
