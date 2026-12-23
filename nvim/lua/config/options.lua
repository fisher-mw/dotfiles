-- Your editor options. LazyVim's defaults load first, so list only changes.
-- Defaults: https://www.lazyvim.org/configuration/general
local opt = vim.opt

opt.relativenumber = true -- line numbers count from the cursor, handy for 5j / 3k
opt.scrolloff = 6
opt.wrap = false

-- Set this to false if a course has its own style rules and format on save gets in the way.
vim.g.autoformat = true
