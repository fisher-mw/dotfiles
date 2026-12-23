return {
  -- Ctrl-h/j/k/l moves between Neovim splits and tmux panes as if they were one.
  {
    "christoomey/vim-tmux-navigator",
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go to Left Pane" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go to Lower Pane" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go to Upper Pane" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to Right Pane" },
    },
  },

  -- Show hidden files in the sidebar, as VS Code does.
  {
    "folke/snacks.nvim",
    opts = { picker = { sources = { explorer = { hidden = true } } } },
  },

  -- Always show in the status line whether AI is on.
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          return vim.g.ai_enabled and "AI on" or "AI off"
        end,
        color = function()
          return { fg = Snacks.util.color(vim.g.ai_enabled and "DiagnosticInfo" or "DiagnosticOk") }
        end,
      })
    end,
  },

  -- Theme. Swap in any other colorscheme plugin here.
  { "folke/tokyonight.nvim", opts = { style = "moon" } },
}
