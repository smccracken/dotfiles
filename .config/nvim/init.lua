require("core")
require("config.lazy")

vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.backspace = "indent,eol,start"
opt.clipboard:append("unnamedplus")
opt.expandtab = true
opt.number = true
opt.relativenumber = true

-- tabs & indentation
opt.autoindent = true
opt.expandtab = true
opt.shiftwidth = 2
opt.softtabstop = 2
opt.tabstop = 2

opt.wrap = false

-- search settings
opt.ignorecase = true
opt.smartcase = true

-- gui and window management
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"
opt.splitright = true
opt.splitbelow = true
