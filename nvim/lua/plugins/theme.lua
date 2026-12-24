-- The colours are in colors/tokyonight-brutal.lua.
return {
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight-brutal" } },
  {
    "folke/tokyonight.nvim",
    opts = {
      styles = { keywords = { italic = false } },
      on_highlights = function(hl, c)
        hl.LineNr = { fg = c.dark3 }
        hl.LineNrAbove = hl.LineNr
        hl.LineNrBelow = hl.LineNr
        hl.CursorLineNr = { fg = c.red, bold = true }
        hl.WinSeparator = { fg = c.fg_gutter, bold = true }
        hl.FloatBorder = { fg = c.dark3, bg = c.bg_float }
        hl.FloatTitle = { fg = c.red, bg = c.bg_float, bold = true }
        hl.NoiceCmdlinePopupBorder = { fg = c.red }
        hl.SnacksPickerInputBorder = { fg = c.red, bg = c.bg_float }
      end,
    },
  },
}
