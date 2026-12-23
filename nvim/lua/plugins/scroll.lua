-- Smooth scrolling for Ctrl-d, Ctrl-u, Ctrl-f, Ctrl-b, gg and G.
-- LazyVim's default is 200 ms at a constant speed. This is longer and slows
-- down at the end, so you can see where you land. `Space u S` toggles it.
return {
  {
    "folke/snacks.nvim",
    opts = {
      scroll = {
        animate = { duration = { step = 15, total = 320 }, easing = "outCubic" },
        -- Used when you scroll again straight away, so holding a key stays quick
        animate_repeat = { delay = 100, duration = { step = 5, total = 80 }, easing = "outCubic" },
      },
    },
  },
}
