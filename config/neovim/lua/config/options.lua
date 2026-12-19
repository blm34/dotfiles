-- Set leader and local leader
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Turn on line numbers
vim.opt.number = true

-- Highlight the line the cursor is on
vim.opt.cursorline = true

-- Indentation options
vim.opt.tabstop = 4 -- How many spaces to use to visualise a tab character
vim.opt.softtabstop = 4 -- How many spaces to insert when pressing tab
vim.opt.shiftwidth = 4 -- How much indentation changes when using indent commands e.g. << and >>
vim.opt.expandtab = true -- Use spaces instead of tab
vim.opt.smartindent = true -- Automatically adjust indentation for code-like structures

-- Only show the fold column when there are folds
vim.opt.foldcolumn = "auto"

-- Characters to use to show folds in fold column
vim.opt.fillchars = {
    fold = " ",
    foldclose = require("icons").folding.closed,
    foldopen = require("icons").folding.open,
    foldsep = " ",
    foldinner = " ",
}

-- Disable line wrapping for lines longer than the window width
vim.opt.wrap = false

-- Search options
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.keymap.set(
    "n",
    "<ESC>",
    "<cmd>nohlsearch<CR>",
    { silent = true, noremap = true, desc = "Turn off search highlights" }
)
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.o.winborder = "rounded"

-- Show whitespace
vim.opt.list = true
vim.opt.listchars = { trail = "⋅", nbsp = "␣" }

-- Enable 24-bit RGB colours in the terminal
vim.opt.termguicolors = true

-- Keep at least 8 lines visible above and below the cursor when scrolling
vim.opt.scrolloff = 8

-- Set the sign column to always be visible
vim.opt.signcolumn = "yes:1"

-- Set how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Treat the @ symbol as valid in a filename
vim.opt.isfname:append("@-@")

-- Update times/timeouts
vim.opt.updatetime = 300
vim.opt.timeoutlen = 1000

-- Define directory for undo files
vim.opt.undofile = true
vim.opt.undodir = { vim.fs.joinpath(vim.fn.stdpath("data"), "undo") }

-- Create directory for undo files if it doesn't exist
if vim.fn.isdirectory(vim.opt.undodir:get()[1]) == 0 then
    vim.fn.mkdir(vim.opt.undodir:get()[1], "p")
end

-- Only show cmd line when required
vim.o.cmdheight = 0

-- Ignore files matching patterns in wildcards
vim.opt.wildignore:append({
    "*.pyc",
    ".git/**",
})
