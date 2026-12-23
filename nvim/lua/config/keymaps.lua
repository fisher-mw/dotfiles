-- Your key bindings. LazyVim's defaults load first.
-- Press Space and wait to see every binding, or Space s k to search them.
local map = vim.keymap.set

map("i", "jk", "<Esc>", { desc = "Leave insert mode" })

-- Neovim 0.13 has multiple cursors: Q adds one, and Ctrl-l normally clears them.
-- Ctrl-l moves between panes here, so clearing gets its own key.
map("n", "<leader>uq", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear extra cursors" })
