-- A vim coach. It suggests a better key when you repeat h/j/k/l or take the long way.
-- It only gives hints. Set restriction_mode to "block" for strict mode.
return {
  {
    "m4xshen/hardtime.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    keys = { { "<leader>uk", "<cmd>Hardtime toggle<cr>", desc = "Toggle Vim Coach" } },
    opts = {
      restriction_mode = "hint",
      max_count = 4,
      disable_mouse = false,
      disabled_keys = { ["<Up>"] = false, ["<Down>"] = false, ["<Left>"] = false, ["<Right>"] = false },
      disabled_filetypes = { ["snacks_.*"] = true, ["dap.*"] = true, ["grug%-far"] = true, ["VimBeGood"] = true },
    },
  },
}
