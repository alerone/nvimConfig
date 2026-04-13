vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" } )
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" } )

vim.keymap.set("n", "J", "mzJ`z", { desc = "join current line with next one and preserve cursor position" } )

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move down" } )
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move up" } )

vim.keymap.set("n", "n", "nzzzv", { desc = "Search next" } )
vim.keymap.set("n", "N", "Nzzzv", { desc = "Search prev" } )

vim.keymap.set("x", "<leader>p", "\"_dP")

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

vim.keymap.set("n", "<leader>zig", "<cmd>LspRestart<cr>", { desc = "Restart LSP server" } )
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "move to left window" } )
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "move to bottom window" } )
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "move to top window" } )
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "move to right window" } )
vim.keymap.set("n", "<leader>j", "<cmd>cnext<CR>", { desc = "Go to next in quickfix list" } )
vim.keymap.set("n", "<leader>k", "<cmd>cprev<CR>", { desc = "Go to previous in quickfix list" } )
vim.keymap.set("v", "<leader>f", "y/<C-R>\"<CR>", {silent = true, desc = "Search for the selected text in file" } )
vim.api.nvim_set_keymap("v", "<leader>r", "y:let @/ = '\\V<C-R>\"'<CR>cgn", { silent = true, desc = "Replace the selected text"})

vim.keymap.set({"n","v"}, "<leader>y", [["+y]], {desc = "Copy to clipboard"})
vim.keymap.set("n", "<leader>v", '"+p', {desc = "Paste from clipboard"})

vim.keymap.set("n", "<leader>cp", function()
  local filepath = vim.fn.expand("%:p:h")
  vim.fn.setreg("+", filepath)
end, { silent = true, desc = "Copiar la ruta del archivo actual al portapapeles" })

vim.keymap.set({"n", "i"}, "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")
vim.keymap.set("n", "<M-h>", "<cmd>silent !tmux neww tmux-sessionizer -s 0<CR>")
