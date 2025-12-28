return {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp", -- Added to ensure capabilities work
        "vale1410/vim-minizinc",
    },
    config = function()
        local mason = require("mason")
        local mason_lspconfig = require("mason-lspconfig")
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        mason.setup()
        mason_lspconfig.setup({
            ensure_installed = { "lua_ls", "ts_ls", "gopls", "tailwindcss", "clangd", "pyright" },
            -- This is the modern way to set up servers with Mason
            handlers = {
                -- Default handler for all servers not specifically defined below
                function(server_name)
                    require("lspconfig")[server_name].setup({
                        capabilities = capabilities,
                    })
                end,

                -- Custom handler for Pyright (to keep your special path logic)
                ["pyright"] = function()
                    require("lspconfig").pyright.setup({
                        capabilities = capabilities,
                        filetypes = { "python" },
                        before_init = function(_, config)
                            local path = {}
                            function path.join(...)
                                local args = { ... }
                                -- Using package.config:sub(1,1) is more portable than "\\"
                                local sep = package.config:sub(1,1)
                                return table.concat(args, sep)
                            end

                            if vim.env.PYENV_PATH == nil then
                                -- Warning instead of error to prevent Neovim from crashing on startup
                                vim.notify("PYENV_PATH not defined!", vim.log.levels.WARN)
                                return
                            end
                            local default_venv_path = path.join(vim.env.PYENV_PATH, "lockedin", "bin", "python")
                            config.settings.python.pythonPath = default_venv_path
                        end,
                    })
                end,

                -- Custom handler for clangd
                ["clangd"] = function()
                    require("lspconfig").clangd.setup({
                        capabilities = capabilities,
                        filetypes = { "c", "cpp" },
                    })
                end,
            },
        })

        -- Keep your keymaps as they were
        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "LSP go to definition" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP show info" })
        vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol, { desc = "LSP search workspace" })
        vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, { desc = "LSP open info" })
        vim.keymap.set("n", "[d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
        vim.keymap.set("n", "<leader>rr", vim.lsp.buf.references, { desc = "References" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
        vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, { desc = "Signature Help" })
    end,
}
