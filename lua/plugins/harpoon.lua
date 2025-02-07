return {
    "harpoon",
    dir = "C:/Users/lopez/AppData/Local/nvim-data/lazy/harpoon",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function ()
        local harpoon = require("harpoon")

        harpoon:setup()

        vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
        vim.keymap.set("n", "<leader>A", function() harpoon:list():prepend() end)
        vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

        vim.keymap.set("n", "<leader>q", function() harpoon:list():select(1) end)
        vim.keymap.set("n", "<leader>w", function() harpoon:list():select(2) end)
        vim.keymap.set("n", "<leader>e", function() harpoon:list():select(3) end)
        vim.keymap.set("n", "<leader>d", function() harpoon:list():select(4) end)

        vim.keymap.set("n", "<leader><C-q>", function() harpoon:list():replace_at(1) end)
        vim.keymap.set("n", "<leader><C-w>", function() harpoon:list():replace_at(2) end)
        vim.keymap.set("n", "<leader><C-e>", function() harpoon:list():replace_at(3) end)
        vim.keymap.set("n", "<leader><C-d>", function() harpoon:list():replace_at(4) end)
    end

    }
