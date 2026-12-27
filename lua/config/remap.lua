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

vim.keymap.set("n", "<C-f>", function()
  if not vim.env.TMUX then
    vim.notify("Not inside a tmux session", vim.log.levels.WARN)
    return
  end
  vim.system({ "tmux", "neww", vim.fn.expand("~/.local/bin/tmux-sessionizer") })
end, { desc = "Open tmux-sessionizer" })

vim.keymap.set("n", "<leader>j", "<cmd>cnext<CR>", { desc = "Go to next in quickfix list" } )
vim.keymap.set("n", "<leader>k", "<cmd>cprev<CR>", { desc = "Go to previous in quickfix list" } )
vim.keymap.set("v", "<leader>f", "y/<C-R>\"<CR>", {silent = true, desc = "Search for the selected text in file" } )
vim.api.nvim_set_keymap("v", "<leader>r", "y:let @/ = '\\V<C-R>\"'<CR>cgn", { silent = true, desc = "Replace the selected text"})

vim.keymap.set({"n","v"}, "<leader>y", [["+y]], {desc = "Copy to clipboard"})
vim.keymap.set("n", "<leader>v", '"+p', {desc = "Paste from clipboard"})

vim.keymap.set("n", "<leader>cp", function()
  local filepath = vim.fn.expand("%:p:h")
  vim.fn.setreg("+", filepath)
end, { silent = true, desc = "Copy current file's directory to clipboard" })

-- Files: create, rename and delete
vim.keymap.set("n", "<leader>fn", [[:e <C-r>=fnameescape(expand("%:p:h"))<CR>/]], { desc = "New file in current directory" })

local function current_file()
  local path = vim.fn.expand("%:p")
  if vim.bo.buftype ~= "" or vim.fn.filereadable(path) == 0 then
    vim.notify("Current buffer is not a file on disk", vim.log.levels.WARN)
    return nil
  end
  return path
end

vim.keymap.set("n", "<leader>fr", function()
  local old = current_file()
  if not old then return end
  local buf = vim.api.nvim_get_current_buf()

  vim.ui.input({ prompt = "Rename to: ", default = vim.fn.fnamemodify(old, ":t") }, function(name)
    if not name or name == "" then return end
    local new = vim.fs.normalize(name)
    if not vim.startswith(new, "/") then
      new = vim.fs.normalize(vim.fs.dirname(old) .. "/" .. new)
    end
    if new == old then return end
    if vim.uv.fs_lstat(new) then
      vim.notify("Already exists: " .. new, vim.log.levels.ERROR)
      return
    end

    vim.api.nvim_buf_call(buf, function()
      vim.cmd("update")
      vim.fn.mkdir(vim.fs.dirname(new), "p")
      local ok, err = vim.uv.fs_rename(old, new)
      if not ok then
        vim.notify("Could not rename: " .. err, vim.log.levels.ERROR)
        return
      end
      vim.api.nvim_buf_set_name(buf, new)
      vim.cmd("silent write!")
      vim.cmd("edit") -- re-detect the filetype and reattach the LSP
    end)
  end)
end, { desc = "Rename current file" })

vim.keymap.set("n", "<leader>fd", function()
  local path = current_file()
  if not path then return end
  local buf = vim.api.nvim_get_current_buf()

  if vim.fn.confirm("Delete " .. vim.fn.fnamemodify(path, ":~:.") .. "?", "&Yes\n&No", 2) ~= 1 then return end
  local ok, err = vim.uv.fs_unlink(path)
  if not ok then
    vim.notify("Could not delete: " .. err, vim.log.levels.ERROR)
    return
  end
  vim.api.nvim_buf_delete(buf, { force = true })
end, { desc = "Delete current file" })

-- Common typo: :W should save, not open :WhichKey
vim.api.nvim_create_user_command("W", function(o)
  vim.cmd.write({ args = o.fargs, bang = o.bang })
end, { nargs = "?", bang = true, complete = "file", desc = "Save file" })
