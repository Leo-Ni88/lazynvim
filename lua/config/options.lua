-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.timeoutlen = 300 -- 0 means wait forever for mapping prefixes (<leader>w / <leader>e never fire)

-- opt.number = true
opt.relativenumber = false

-- opt.autoindent = true
-- opt.hidden = true
-- opt.showcmd = true
-- opt.wildmenu = true
-- opt.showmatch = true
-- opt.syntax = "on"
-- opt.encoding = "UTF-8"
-- opt.ruler = true
-- opt.title = true
-- opt.ttimeoutlen = 0
-- opt.autoread = true

vim.g.autoformat = false

-- To force Nvim to use the OSC 52 provider
opt.clipboard = "unnamedplus"
-- vim.g.oscyank_term = "default"
-- vim.g.clipboard = {
--   name = "OSC 52",
--   copy = {
--     ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
--     ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
--   },
--   paste = {
--     ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
--     ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
--   },
-- }
