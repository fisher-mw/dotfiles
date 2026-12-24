-- Tokyo Night rebuilt in warm greys and near-black, with soft red accents.
-- Change a colour here and restart Neovim. Ghostty and tmux keep their own copies.
local palette = {
  -- Greys, dark to light
  bg = "#1c1b1d",
  bg_dark = "#161517",
  bg_dark1 = "#100f11",
  bg_highlight = "#272527",
  terminal_black = "#565153",
  fg_gutter = "#4a4648",
  dark3 = "#635d5f",
  dark5 = "#857e80",
  comment = "#857e80",
  fg_dark = "#a8a2a3",
  fg = "#cdc8c8",

  -- Reds
  red = "#d9666c", -- main accent
  red1 = "#e5534b", -- errors only, a little brighter
  magenta = "#d9777b", -- statements, variables
  magenta2 = "#e5534b",
  purple = "#c98a94", -- control flow
  cyan = "#d0777c", -- keywords
  blue = "#e0a3a0", -- functions, pale rose
  blue0 = "#6b3036", -- selection and search background
  blue7 = "#43292c",
  orange = "#d39a7c", -- constants, clay

  -- Muted neutrals, so code is not all one colour
  yellow = "#cdb58f",
  green = "#a9b096", -- strings
  green1 = "#a8b0ab",
  green2 = "#7f918a",
  teal = "#95a8a2",
  blue1 = "#a7adb5", -- types, steel
  blue2 = "#929ca6",
  blue5 = "#b3adae", -- punctuation and operators
  blue6 = "#c4bdbb",

  git = { add = "#8a9c84", change = "#929ca6", delete = "#b8545a" },
}

require("tokyonight.colors").styles.brutal = function()
  return vim.deepcopy(palette)
end
require("tokyonight").load({ style = "brutal" })
