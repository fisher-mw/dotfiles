-- Settings for the AI side. Nothing here loads when AI is off (see config/ai.lua).
if not vim.g.ai_enabled then
  return {}
end

-- Send text to the agent already running in this project. If none is running,
-- offer the agents that are installed.
local function send(msg)
  return function()
    local running = { started = true, cwd = true }
    local found = #require("sidekick.cli.state").get(running) > 0
    require("sidekick.cli").send({ msg = msg, filter = found and running or { installed = true } })
  end
end

return {
  {
    "folke/sidekick.nvim",
    opts = {
      -- Inline "next edit" suggestions need a GitHub Copilot plan. Off by default.
      nes = { enabled = false },
      cli = {
        -- Use the agent running in the tmux pane next to Neovim.
        mux = { enabled = true, backend = "tmux", create = "split", split = { size = 0.35 } },
      },
    },
    config = function(_, opts)
      require("sidekick").setup(opts)
      -- OpenCode 2 no longer has the web address that sidekick sends text to, so
      -- the text is lost. Without that route, sidekick pastes into the tmux pane.
      local session = require("sidekick.cli.session")
      session.setup()
      session.backends.opencode = nil
    end,
    keys = {
      { "<leader>at", send("{this}"), mode = { "n", "x" }, desc = "Send This" },
      { "<leader>af", send("{file}"), desc = "Send File" },
      { "<leader>av", send("{selection}"), mode = "x", desc = "Send Visual Selection" },
    },
  },
}
