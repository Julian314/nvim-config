-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- LazyVim's default <leader>e always toggles (closes) Neo-tree if it's open,
-- even when focus is elsewhere. Override it to focus Neo-tree when it's open
-- but not focused, and only close it when we're already inside it.
vim.keymap.set("n", "<leader>e", function()
  local neo_tree_winid
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "neo-tree" then
      neo_tree_winid = win
      break
    end
  end

  if neo_tree_winid then
    if vim.api.nvim_get_current_win() == neo_tree_winid then
      require("neo-tree.command").execute({ action = "close" })
    else
      vim.api.nvim_set_current_win(neo_tree_winid)
    end
  else
    require("neo-tree.command").execute({ action = "focus", dir = LazyVim.root() })
  end
end, { desc = "Explorer NeoTree (Root Dir)" })
