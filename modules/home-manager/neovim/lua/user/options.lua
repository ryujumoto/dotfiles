vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local o = vim.opt

-- UI
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 12
o.winborder = "rounded"
o.title = true

-- Wrapping
o.wrap = true
o.linebreak = true
o.breakindent = true

-- Search
o.ignorecase = true
o.smartcase = true

-- Indent
o.tabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.smartindent = true

-- Windows
o.splitright = true
o.splitbelow = true

-- Command line
o.wildoptions:append("fuzzy")

-- Files and history
o.undofile = true
o.swapfile = false
o.confirm = true
o.sessionoptions = { "buffers", "curdir", "folds", "help", "tabpages", "winsize", "terminal", "globals" }

-- Behavior
o.clipboard = "unnamedplus"
o.updatetime = 500
