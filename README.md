# nvim-config

My Neovim setup, based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Install (Arch Linux)

```bash
# dependencies
sudo pacman -S --needed neovim git gcc make unzip ripgrep fd fzf lazygit nodejs npm python wl-clipboard

# back up any existing config
mv ~/.config/nvim{,.bak} 2>/dev/null
mv ~/.local/share/nvim{,.bak} 2>/dev/null
mv ~/.local/state/nvim{,.bak} 2>/dev/null
mv ~/.cache/nvim{,.bak} 2>/dev/null

# clone (private repo: run `gh auth login` first, or use SSH)
gh repo clone Julian314/nvim-config ~/.config/nvim

# first launch installs plugins pinned in lazy-lock.json
nvim
```

Run `:Lazy restore` to sync plugins to the versions in `lazy-lock.json`, and `:checkhealth` to verify everything.

Cheatsheets: [Neovim](NVIM-ESSENTIALS-CHEATSHEET.md) · [Git](GIT-CHEATSHEET.md) · [Python](PYTHON-CHEATSHEET.md)
