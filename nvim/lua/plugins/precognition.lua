-- Shows where w, b, e, ^, $ and other motions would take you, in grey under the cursor line.
return {
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    keys = { { "<leader>uv", "<cmd>Precognition toggle<cr>", desc = "Toggle Motion Hints" } },
    opts = {
      highlightColor = { link = "Comment" },
      -- Otherwise it prints an f or t over almost every letter
      targetedMotionHints = { enabled = false },
      -- Start with the basics. Raise these to show W, B and E as well.
      hints = { W = { prio = 0 }, B = { prio = 0 }, E = { prio = 0 } },
    },
  },
}
