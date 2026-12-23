-- The AI switch.
--
-- AI is OFF when either of these is true:
--   1. The folder, or any folder above it, contains a file named `.noai`.
--   2. Neovim was started with NVIM_AI=0 (`dev --no-ai` does this).
--
-- The choice is made once, when Neovim starts. When AI is off, the AI plugin
-- is never loaded, so its keys and commands do not exist.
local M = {}

---@param path string a file or folder
---@return string? marker the `.noai` file that applies to it
function M.marker(path)
  return vim.fs.find(".noai", { path = path, upward = true, limit = 1 })[1]
end

function M.setup()
  local paths = { vim.fn.getcwd() }
  for _, arg in ipairs(vim.fn.argv()) do
    paths[#paths + 1] = vim.fn.fnamemodify(arg, ":p")
  end

  vim.g.ai_enabled = vim.env.NVIM_AI ~= "0"
  for _, path in ipairs(paths) do
    if M.marker(path) then
      vim.g.ai_enabled = false
    end
  end

  vim.api.nvim_create_user_command("AiStatus", function()
    vim.notify("AI is " .. (vim.g.ai_enabled and "ON" or "OFF") .. " in this Neovim")
  end, { desc = "Show whether AI is on" })

  -- Warn if a course file is opened from a Neovim that started with AI on.
  if vim.g.ai_enabled then
    vim.api.nvim_create_autocmd("BufReadPost", {
      group = vim.api.nvim_create_augroup("noai_warning", { clear = true }),
      callback = function(ev)
        if vim.bo[ev.buf].buftype == "" and M.marker(vim.api.nvim_buf_get_name(ev.buf)) then
          vim.notify("This file is in a .noai folder, but AI is ON here. Open it with `dev` instead.", vim.log.levels.WARN)
        end
      end,
    })
  end
end

return M
