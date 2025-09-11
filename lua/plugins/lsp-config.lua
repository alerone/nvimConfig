return {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "vale1410/vim-minizinc",
    },
    config = function()
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = { "lua_ls", "ts_ls", "gopls", "tailwindcss", "clangd", "pyright"},
        })

        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        local lspconfig = require("lspconfig")
        lspconfig.lua_ls.setup({
            capabilities = capabilities,
        })
        lspconfig.ts_ls.setup({
            capabilities = capabilities,
        })
        lspconfig.gopls.setup({
            capabilities = capabilities,
        })
        lspconfig.pyright.setup({
            capabilities = capabilities,
            filetypes = { "python" },
            before_init = function(_, config)
                local path = {}
                function path.join(...)
                    local args = { ... }
                    return table.concat(args, "\\")
                end

                if vim.env.PYENV_PATH == nil then
                    error("La variable de entorno PYENV_PATH no está definida :(. Define una variable de entorno de nombre PYENVS donde se guarden los entornos de python")
                end
                local default_venv_path = path.join(vim.env.PYENV_PATH, "lockedin", "bin", "python")
                config.settings.python.pythonPath = default_venv_path
            end,
        })
        lspconfig.tailwindcss.setup({
            capabilities = capabilities,
        })
        lspconfig.clangd.setup({
            capabilities = capabilities,
            filetypes = {"c", "cpp"},
        })

        vim.keymap.set("n", "<leader>gd", function()
            vim.lsp.buf.definition()
        end, { desc = "LSP go to definition" })
        vim.keymap.set("n", "K", function()
            vim.lsp.buf.hover()
        end, { desc = "LSP show info from current symbol" })
        vim.keymap.set("n", "<leader>vws", function()
            vim.lsp.buf.workspace_symbol()
        end, { desc = "LSP search symbol in workspace" })
        vim.keymap.set("n", "<leader>vd", function()
            vim.lsp.buf.open_float()
        end, { desc = "LSP open floating window with info from symbol" })
        vim.keymap.set("n", "[d", vim.diagnostic.goto_next, { desc = "LSP go to next diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_prev, { desc = "LSP go to previous diagnostic" })
        vim.keymap.set("n", "<leader>ca", function()
            vim.lsp.buf.code_action()
        end, { desc = "LSP show code actions" })
        vim.keymap.set("n", "<leader>rr", function()
            vim.lsp.buf.references()
        end, { desc = "LSP search for references of symbol" })
        vim.keymap.set("n", "<leader>rn", function()
            vim.lsp.buf.rename()
        end, { desc = "LSP rename current symbol" })
        vim.keymap.set("i", "<C-h>", function()
            vim.lsp.buf.signature_help()
        end, { desc = "LSP show signature help (function/arguments)" })
    end,
    opts = {
        servers = {
            tailwindcss = {}
        }
    }
}
