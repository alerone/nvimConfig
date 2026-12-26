vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.cursorline = true

-- Define un grupo de autocomandos para aplicar los estilos
local cursorLineGroup = vim.api.nvim_create_augroup("CursorLineSettings", { clear = true })

-- Aplica los cambios de resaltado cuando entres a un buffer o el esquema de colores cambie
vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
	group = cursorLineGroup,
	pattern = "*",
	callback = function()
		vim.api.nvim_set_hl(0, "CursorLine", { link = "Normal" })
	end,
})

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.cursorline = true

-- Define un grupo de autocomandos para aplicar los estilos
local cursorLineGroup = vim.api.nvim_create_augroup('CursorLineSettings', { clear = true })

vim.api.nvim_create_autocmd({ 'VimEnter', 'ColorScheme' }, {
  group = cursorLineGroup,
  pattern = '*',
  callback = function()
    vim.api.nvim_set_hl(0, 'CursorLine', { link = 'Normal' })
  end,
})

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.mouse = ""

vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
vim.opt.colorcolumn = "100"

-- Clear the save message from the command line after 2 seconds
vim.api.nvim_create_autocmd("BufWritePost", {
  group = vim.api.nvim_create_augroup("ClearSaveMessage", { clear = true }),
  desc = "Clear the save message after a delay",
  callback = function()
    vim.defer_fn(function()
      -- Don't touch the command line while the user is typing in it
      if vim.fn.mode() ~= "c" then
        vim.cmd('echo ""')
      end
    end, 2000)
  end,
})
