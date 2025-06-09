return {
    "harpoon",
    dir = vim.fn.stdpath("data") .. "/lazy/harpoon",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function ()
        local harpoon = require("harpoon")

        harpoon:setup()

        vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, {desc = "add current file to harpoon list"})
        vim.keymap.set("n", "<leader>A", function() harpoon:list():prepend() end, {desc = "prepend current file to harpoon list"})
        vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, {desc = "toggle harpoon quick menu"})

        vim.keymap.set("n", "<leader>q", function() harpoon:list():select(1) end, {desc = "harpoon select 1"})
        vim.keymap.set("n", "<leader>w", function() harpoon:list():select(2) end, {desc = "harpoon select 2"})
        vim.keymap.set("n", "<leader>e", function() harpoon:list():select(3) end, {desc = "harpoon select 3"})
        vim.keymap.set("n", "<leader>d", function() harpoon:list():select(4) end, {desc = "harpoon select 4"})

        vim.keymap.set("n", "<leader><C-q>", function() harpoon:list():replace_at(1) end, {desc = "harpoon replace at 1"})
        vim.keymap.set("n", "<leader><C-w>", function() harpoon:list():replace_at(2) end, {desc = "harpoon replace at 2"})
        vim.keymap.set("n", "<leader><C-e>", function() harpoon:list():replace_at(3) end, {desc = "harpoon replace at 3"})
        vim.keymap.set("n", "<leader><C-d>", function() harpoon:list():replace_at(4) end, {desc = "harpoon replace at 4"})
    end

    }
