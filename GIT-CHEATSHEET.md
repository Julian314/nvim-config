# Git – Essentials Cheat Sheet

The git commands you'll actually use, plus how to undo things when they go wrong.
Inside nvim, most of this is also available through **lazygit** (`<leader>gg`). See
the end of this file.

---

## 0. The mental model

Your changes move through four places:

```
 working dir ──git add──▶ staging area ──git commit──▶ local repo ──git push──▶ remote (GitHub)
 (your files)             (next commit)                (history)               (shared copy)
      ◀──git restore──         ◀──git restore --staged                ◀──git pull / fetch──
```

- **Working directory**: the files as they are on disk right now.
- **Staging area (index)**: what will go into the next commit. You pick it with `git add`.
- **Local repo**: your commit history, on your machine only.
- **Remote**: the copy on GitHub/GitLab (usually called `origin`).

Nothing leaves your machine until you `git push`.

### Names you'll see
| Name | Means |
|------|-------|
| `HEAD` | The commit you're on right now |
| `HEAD~1` | One commit before HEAD (`HEAD~3` = three before) |
| `main` | The default branch |
| `origin` | The default name of the remote |
| `origin/main` | Your local snapshot of `main` on the remote (updated by `fetch`/`pull`) |
| `a1b2c3d` | A commit hash. The first 7 characters are enough. |

---

## 1. One-time setup

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor nvim
git config --global pull.rebase true      # optional: pull keeps history linear (see §6)
git config --list                         # check your settings
```

---

## 2. Starting a repo

| Command | Does |
|---------|------|
| `git init` | Turn the current folder into a git repo |
| `git clone <url>` | Download an existing repo (into a new folder) |
| `git clone <url> myname` | Same, into a folder called `myname` |

---

## 3. The daily loop

| Command | Does |
|---------|------|
| `git status` | **What's changed? What's staged?** Run this all the time. |
| `git diff` | Show unstaged changes (line by line) |
| `git diff --staged` | Show what's staged, i.e. what you're about to commit |
| `git add <file>` | Stage a file |
| `git add .` | Stage everything in the current folder |
| `git add -p` | Stage **piece by piece**: git asks about each change (`y`/`n`/`s` split/`q`) |
| `git commit -m "message"` | Commit what's staged |
| `git commit` | Commit and write the message in nvim |
| `git commit -am "message"` | Stage all *already tracked* files and commit (skips new files) |
| `git push` | Send your commits to the remote |
| `git pull` | Get new commits from the remote and merge them in |

**Typical cycle:**
```bash
git status                     # what did I change?
git diff                       # look at it
git add -p                     # stage the parts that belong together
git commit -m "Add CSV export"
git push
```

**Commit messages:** write a short summary in the imperative, as if completing
"this commit will…": `Fix crash on empty input`, `Add login page`. One logical change per commit.

---

## 4. Looking at history

| Command | Does |
|---------|------|
| `git log --oneline` | Compact history, one line per commit |
| `git log --oneline --graph --all` | History of all branches as a graph |
| `git log -p <file>` | Every change ever made to a file |
| `git log -S "text"` | Find commits that added or removed `text` |
| `git show <hash>` | Show one commit (message + diff) |
| `git show <hash>:<file>` | Show a file as it was in that commit |
| `git diff <hash>` | Compare your working dir to an old commit |
| `git diff main..feature` | Compare two branches |
| `git blame <file>` | Who last changed each line, and in which commit |

Press `q` to leave the log/diff viewer, `/` to search in it.

---

## 5. Branches

A branch is a separate line of work. Make one for every feature or fix, and keep `main` clean.

| Command | Does |
|---------|------|
| `git branch` | List local branches (`*` = current) |
| `git branch -a` | List local + remote branches |
| `git switch -c <name>` | **Create** a branch and switch to it |
| `git switch <name>` | Switch to an existing branch |
| `git switch -` | Switch back to the previous branch |
| `git merge <name>` | Merge `<name>` into the current branch |
| `git branch -d <name>` | Delete a branch (only if it's merged) |
| `git branch -D <name>` | Force-delete a branch (even if not merged) |
| `git branch -m <new>` | Rename the current branch |

**Feature-branch workflow:**
```bash
git switch main
git pull                          # start from the latest main
git switch -c fix-login           # new branch
# ...edit, add, commit (repeat)...
git push -u origin fix-login      # first push: -u links it to the remote
# open a Pull Request on GitHub, or merge locally:
git switch main
git merge fix-login
git push
git branch -d fix-login
```

> Older guides use `git checkout <branch>` and `git checkout -b <branch>`. These still
> work and do the same as `switch`.

---

## 6. Remotes: syncing with GitHub

| Command | Does |
|---------|------|
| `git remote -v` | Show remotes and their URLs |
| `git remote add origin <url>` | Connect a local repo to a remote |
| `git push -u origin <branch>` | First push of a branch (sets upstream). After that, plain `git push`. |
| `git fetch` | Download new commits but **don't change** your files |
| `git pull` | `fetch` + merge into your branch |
| `git pull --rebase` | `fetch` + put your local commits on top (linear history, no merge commit) |
| `git push origin --delete <branch>` | Delete a branch on the remote |

**Push rejected** ("updates were rejected", "fetch first")? Someone pushed before you.
Run `git pull` (or `git pull --rebase`), fix any conflicts, then `git push` again.

---

## 7. Merge conflicts

A conflict happens when two branches changed the same lines. Git marks it in the file:

```
<<<<<<< HEAD
your version
=======
their version
>>>>>>> feature
```

1. `git status` shows the conflicted files ("both modified").
2. Open each one, keep what you want, and **delete the marker lines** (`<<<<<<<`, `=======`, `>>>>>>>`).
3. `git add <file>` for each file you've fixed.
4. Finish:
   - After a merge: `git commit`
   - After a rebase: `git rebase --continue`

**Changed your mind?** `git merge --abort` or `git rebase --abort` puts everything back the way it was.

> In lazygit, open a conflicted file and pick a side for each conflict with `space`.
> In nvim, `/<<<<<<<` jumps to the next conflict marker.

---

## 8. Undoing things ⚠️

The most useful part of this sheet. **⚠️ = deletes work permanently.**

| I want to… | Command |
|------------|---------|
| Unstage a file (keep the changes) | `git restore --staged <file>` |
| ⚠️ Throw away my changes to a file | `git restore <file>` |
| ⚠️ Throw away **all** uncommitted changes | `git restore .` |
| Fix the last commit's message | `git commit --amend -m "new message"` |
| Add a forgotten file to the last commit | `git add <file>` then `git commit --amend --no-edit` |
| Undo the last commit, **keep** the changes | `git reset --soft HEAD~1` |
| ⚠️ Undo the last commit and **delete** its changes | `git reset --hard HEAD~1` |
| Undo a commit that's **already pushed** | `git revert <hash>` (makes a new commit that reverses it) |
| See which untracked files would be deleted | `git clean -n` |
| ⚠️ Delete untracked files | `git clean -fd` |
| **Get back something I "lost"** | `git reflog`, find the hash, then `git reset --hard <hash>` or `git switch -c rescue <hash>` |

**Golden rule:** don't `--amend` or `reset` commits you've **already pushed**. Others may
have them. Use `git revert` for those.

`git reflog` records every place HEAD has been, so a commit you made is almost
never truly gone. It just looks that way.

---

## 9. Stash: put work aside

When you need to switch branches but aren't ready to commit:

| Command | Does |
|---------|------|
| `git stash` | Put uncommitted changes aside (working dir is clean again) |
| `git stash -u` | Same, including untracked (new) files |
| `git stash push -m "wip login"` | Stash with a name |
| `git stash list` | List stashes |
| `git stash pop` | Bring back the latest stash and remove it from the list |
| `git stash apply stash@{1}` | Bring back a specific stash (and keep it in the list) |
| `git stash drop stash@{1}` | Delete a stash |

---

## 10. Tags (releases)

| Command | Does |
|---------|------|
| `git tag` | List tags |
| `git tag -a v1.0 -m "First release"` | Tag the current commit |
| `git push --tags` | Push tags to the remote (`git push` alone doesn't) |

---

## 11. .gitignore

A `.gitignore` file in the repo root lists files git should never track. For Python:

```gitignore
.venv/
venv/
__pycache__/
*.pyc
.pytest_cache/
.ruff_cache/
.env
*.egg-info/
dist/
build/
```

Already committed a file that should be ignored? Add it to `.gitignore`, then
`git rm --cached <file>` (keeps the file on disk) and commit.

> Never commit secrets (`.env`, API keys, passwords). If you push one, treat it as
> leaked and rotate it. Deleting it in a later commit doesn't remove it from history.

---

## 12. Git in nvim

### Gitsigns (in the current file)
| Key | Action |
|-----|--------|
| `]h` / `[h` | Next / previous change (hunk) |
| `<leader>ghp` | Preview the hunk's diff |
| `<leader>ghs` / `<leader>ghr` | Stage / discard the hunk (works on a visual selection too) |
| `<leader>ghS` | Stage the whole file |
| `<leader>ghu` | Undo the last stage |
| `<leader>ghb` | Blame the current line |
| `<leader>ghd` | Diff the file against the index |
| `<leader>gf` | History of the current file |
| `<leader>gl` | Git log |
| `<leader>gB` | Open the current line on GitHub in the browser |

### lazygit (`<leader>gg`)
A full git UI in the terminal. It has panels for status, files, branches, commits
and stash. Press `?` in any panel for all its keys.

| Key | Action |
|-----|--------|
| `1`–`5` / `Tab` | Jump between panels |
| `j` / `k` | Move up / down |
| `space` | Stage / unstage the file (or check out the branch, in the branches panel) |
| `a` | Stage / unstage all |
| `Enter` | Open a file to stage single lines/hunks (`space` on a line) |
| `c` | Commit |
| `A` | Amend the last commit |
| `P` / `p` | Push / pull |
| `n` | New branch (in the branches panel) |
| `d` | Discard changes ⚠️ |
| `s` | Stash changes |
| `z` / `Z` | Undo / redo (uses the reflog) |
| `q` | Quit lazygit |

---

## Quick reference: the 15 commands that cover 90% of the work

```bash
git status                    # what's going on?
git diff                      # what did I change?
git add -p                    # stage piece by piece
git commit -m "message"       # save a snapshot
git push                      # upload
git pull                      # download + merge
git log --oneline --graph     # history
git switch -c <branch>        # new branch
git switch <branch>           # change branch
git merge <branch>            # combine branches
git stash / git stash pop     # put work aside / bring it back
git restore --staged <file>   # unstage
git restore <file>            # ⚠️ discard changes
git reset --soft HEAD~1       # undo last commit, keep changes
git reflog                    # rescue lost work
```
