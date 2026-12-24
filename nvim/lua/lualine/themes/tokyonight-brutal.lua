-- Status line colours: red in normal mode, grey while typing.
local c = require("tokyonight.colors").setup({ style = "brutal" })

local function mode(bg)
  return { a = { bg = bg, fg = c.bg_dark1, gui = "bold" }, b = { bg = c.bg_highlight, fg = c.fg } }
end

local normal = mode(c.red)
normal.c = { bg = c.bg_dark, fg = c.fg_dark }

return {
  normal = normal,
  insert = mode(c.fg),
  visual = mode(c.orange),
  replace = mode(c.red1),
  command = mode(c.yellow),
  terminal = mode(c.teal),
  inactive = {
    a = { bg = c.bg_dark, fg = c.dark5 },
    b = { bg = c.bg_dark, fg = c.dark5 },
    c = { bg = c.bg_dark, fg = c.dark5 },
  },
}
