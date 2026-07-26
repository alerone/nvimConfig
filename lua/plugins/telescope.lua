return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")

            telescope.setup({
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown({}),
                    },
                },
            })

            telescope.load_extension("ui-select")

            vim.keymap.set("n", "<C-p>", function()
                builtin.find_files({ hidden = true })
            end, { desc = "Telescope: buscar archivos" })

            vim.keymap.set("n", "<leader>pf", function()
                builtin.git_files({
                    show_untracked = true,
                })
            end, { desc = "Telescope: buscar archivos Git" })

            vim.keymap.set(
                "n",
                "<leader>pws",
                builtin.grep_string,
                { desc = "Telescope: buscar palabra bajo el cursor" }
            )

            vim.keymap.set("n", "<leader>ps", function()
                builtin.grep_string({
                    search = vim.fn.input("Grep > "),
                })
            end, { desc = "Telescope: buscar texto" })

            vim.keymap.set(
                "n",
                "<leader>vh",
                builtin.help_tags,
                { desc = "Telescope: buscar ayuda" }
            )

            vim.keymap.set(
                "n",
                "<leader>gc",
                builtin.git_commits,
                { desc = "Telescope: buscar commits" }
            )

            vim.keymap.set(
                "n",
                "<leader>gr",
                builtin.git_branches,
                { desc = "Telescope: buscar ramas" }
            )
        end,
    },
    {
        "nvim-telescope/telescope-ui-select.nvim",
        dependencies = {
            "nvim-telescope/telescope.nvim",
        },
    },
}
