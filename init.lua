--- ========================= ---
--- === Super Basic Stuff === ---
--- ========================= ---
vim.opt.number = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.wrap = false
vim.opt.relativenumber = true

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

--- ========================= ---
--- === Importing   Files === ---
--- ========================= ---

require("config.lazy")
