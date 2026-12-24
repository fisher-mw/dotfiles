-- Hard edges: square heavy borders, flat blocks, no rounded or slanted shapes.
vim.o.winborder = "bold"

local bold = { border = { style = "bold" } }

return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Set here because LazyVim resets fillchars during startup
      vim.opt.fillchars:append({ vert = "┃", horiz = "━", vertleft = "┫", vertright = "┣", verthoriz = "╋", horizup = "┻", horizdown = "┳" })
      opts.options.section_separators = ""
      opts.options.component_separators = ""
      opts.sections.lualine_a = {
        { "mode", fmt = string.upper },
      }
    end,
  },
  {
    "akinsho/bufferline.nvim",
    opts = { options = { separator_style = { "", "" }, indicator = { style = "icon", icon = "▌" } } },
  },
  {
    "folke/noice.nvim",
    opts = { views = { popup = bold, cmdline_popup = bold, cmdline_input = bold, confirm = bold } },
  },
  {
    "folke/snacks.nvim",
    opts = {
      win = { wo = { fillchars = "eob: ,lastline:…,vert:┃" } }, -- the file tree sets its own
      indent = { indent = { char = "│" }, scope = { char = "┃" }, chunk = { enabled = false } },
    },
  },
}
