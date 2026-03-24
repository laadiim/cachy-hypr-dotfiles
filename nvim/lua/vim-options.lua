vim.g.mapleader = " "

vim.opt.winbar = ""
-- Numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Tabs
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- Indent
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Wrap
vim.opt.wrap = false

-- Cursor
vim.opt.cursorline = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- UI
vim.opt.termguicolors = true

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		vim.cmd([[
highlight DiagnosticUnderlineError guibg=#5f0000 gui=underline guisp=#ff0000
highlight DiagnosticUnderlineWarn  guibg=#5f3a00 gui=underline guisp=#ffaa00
highlight DiagnosticUnderlineInfo  guibg=#003a5f gui=underline guisp=#00aaff
highlight DiagnosticUnderlineHint  guibg=#005f3a gui=underline guisp=#00ffaa
]])
	end,
})
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Files
vim.opt.autoread = true
vim.opt.confirm = true

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Tabs
vim.opt.switchbuf = "useopen"

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Performance
vim.opt.updatetime = 300
vim.opt.timeoutlen = 500
vim.opt.lazyredraw = true

-- Completion
vim.opt.completeopt = { "menuone", "noinsert", "noselect" }

-- Undo
vim.opt.undofile = true
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")

-- Diff
vim.opt.diffopt:append("vertical")

-- Whitespace
vim.opt.list = true
vim.opt.listchars = {
	tab = "» ",
	trail = "·",
	extends = "›",
	precedes = "‹",
}

-- Splits
vim.keymap.set("n", "<M-\\>", "<cmd>split<CR>", { desc = "Horizontal split" })
vim.keymap.set("n", "<leader><M-\\>", "<cmd>vsplit<CR>", { desc = "Vertical split" })

-- Navigation
vim.keymap.set("n", "<leader><M-h>", "<C-w>h", { desc = "Switch buffer left" })
vim.keymap.set("n", "<leader><M-j>", "<C-w>j", { desc = "Switch buffer down" })
vim.keymap.set("n", "<leader><M-k>", "<C-w>k", { desc = "Switch buffer up" })
vim.keymap.set("n", "<leader><M-l>", "<C-w>l", { desc = "Switch buffer right" })

-- Clear search
vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Unhighlight search" })

vim.opt.termguicolors = true

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	severity_sort = true,
	float = {
		border = "rounded",
	},
})
