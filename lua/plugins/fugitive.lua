return {
    "tpope/vim-fugitive",
    config = function()
        vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Ver git status" })

        local ThePrimeagen_Fugitive = vim.api.nvim_create_augroup("ThePrimeagen_Fugitive", {})

        local autocmd = vim.api.nvim_create_autocmd
        autocmd("BufWinEnter", {
            group = ThePrimeagen_Fugitive,
            pattern = "*",
            callback = function()
                if vim.bo.ft ~= "fugitive" then
                    return
                end

                local bufnr = vim.api.nvim_get_current_buf()
                vim.keymap.set("n", "<leader>p", function()
                    vim.cmd.Git("push")
                end, { buffer = bufnr, remap = false, desc = "git push" })

                vim.keymap.set(
                    "n",
                    "<leader>u",
                    "<cmd> Git pull --rebase <CR>",
                    { buffer = bufnr, remap = false, desc = "git pull --rebase" }
                )

                vim.keymap.set(
                    "n",
                    "<leader>R",
                    "<cmd> Git restore . <CR>",
                    { buffer = bufnr, remap = false, desc = "git restore todos los cambios" }
                )

                -- NOTE: It allows me to easily set the branch i am pushing and any tracking
                -- needed if i did not set the branch up correctly
                vim.keymap.set(
                    "n",
                    "<leader>t",
                    ":Git push -u origin ",
                    { buffer = bufnr, remap = false, desc = "git push a la rama que especifiques" }
                )

                vim.keymap.set(
                    "n",
                    "<leader>a",
                    ":Git add . <CR>",
                    { buffer = bufnr, remap = false, desc = "git add todos los ficheros" }
                )

                vim.keymap.set(
                    "n",
                    "<leader>c",
                    ":Git commit <CR>",
                    { buffer = bufnr, remap = false, desc = "git commit" }
                )
                vim.keymap.set(
                    "n",
                    "<leader>m",
                    ":Git merge ",
                    { desc = "Fusionar cambios con otra rama <escribir la otra rama>" }
                )
            end,
        })

        vim.keymap.set("n", "<leader>gb", ":Git blame<CR>", { desc = "Muestra el blame del archivo actual" })
        vim.keymap.set(
            "n",
            "<leader>gna",
            ":Git checkout -b alvarolopez-",
            { desc = "Crear nueva rama (alvarolopez-) en git y moverse a dicha rama" }
        )
        vim.keymap.set(
            "n",
            "<leader>gnb",
            ":Git checkout -b ",
            { desc = "Crear una nueva rama de git y moverse a dicha rama" }
        )
        vim.keymap.set("n", "<leader>ga", ":Git add %<CR>", { desc = "Añade el archivo actual al staging area" })
        vim.keymap.set("n", "<leader>jd", ":Gdiff<CR>", { desc = "Ver cambios del archivo actual" })
        vim.keymap.set("n", "gu", "<cmd>diffget //2<CR>")
        vim.keymap.set("n", "gh", "<cmd>diffget //3<CR>")
    end,
}
