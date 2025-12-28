return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        -- or                              , branch = '0.1.x',
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<C-p>", function()
                builtin.find_files({ hidden = true })
            end, { desc = "telescope find files" })
            vim.keymap.set("n", "<leader>p", function()
                builtin.git_files({ hidden = true })
            end, { desc = "telescope find git files" })
            vim.keymap.set("n", "<leader>pws", builtin.grep_string, { desc = "telescope search a string in project" })
            vim.keymap.set("n", "<leader>ps", function()
                builtin.grep_string({ search = vim.fn.input("Grep > ") })
            end, { desc = "telescope search string" })
            vim.keymap.set("n", "<leader>vh", builtin.help_tags, { desc = "telescope search for help tags" })

            vim.keymap.set(
                "n",
                "<leader>gc",
                ":Telescope git_commits<CR>",
                { silent = true, desc = "Buscar git commits" }
            )

            vim.keymap.set(
                "n",
                "<leader>gr",
                ":Telescope git_branches<CR>",
                { silent = true, desc = "Buscar ramas de git" }
            )
        end,
    },
    {
        "nvim-telescope/telescope-ui-select.nvim",
        dependencies = {"nvim-telescope/telescope.nvim"},
        config = function()
            require("telescope").setup({
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown({}),
                    },
                },
            })
            require("telescope").load_extension("ui-select")
        end,
    },
}
