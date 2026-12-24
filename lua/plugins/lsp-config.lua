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

        -- mason-lspconfig v2 ya no usa `handlers`: activa los servidores con
        -- vim.lsp.enable() y la configuración se define con vim.lsp.config().
        -- Capacidades de nvim-cmp (incluye snippetSupport, necesario para cssls/html/jsonls)
        vim.lsp.config("*", { capabilities = capabilities })

        vim.lsp.config("pyright", { filetypes = { "python" } })
        vim.lsp.config("clangd", { filetypes = { "c", "cpp" } })
        -- Neovim detecta las plantillas de Angular como `htmlangular`, no como `html`
        vim.lsp.config("html", { filetypes = { "html", "htmlangular" } })
        vim.lsp.config("cssls", {
            settings = {
                css = { validate = true, lint = { unknownAtRules = "ignore" } },
                scss = { validate = true, lint = { unknownAtRules = "ignore" } },
                less = { validate = true, lint = { unknownAtRules = "ignore" } },
            },
        })

        mason.setup()
        mason_lspconfig.setup({
            ensure_installed = { "lua_ls", "ts_ls", "gopls", "tailwindcss", "clangd", "pyright", "cssls", "css_variables", "html", "angularls" },
            automatic_enable = { exclude = { "jdtls" } },
        })

        -- css_variables solo relee un archivo si recibe didChangeWatchedFiles, pero no
        -- pide a Neovim que se lo envíe: se le avisa al guardar para que las variables
        -- nuevas aparezcan en los demás archivos sin reiniciar
        vim.api.nvim_create_autocmd("BufWritePost", {
            group = vim.api.nvim_create_augroup("CssVariablesRefresh", { clear = true }),
            pattern = { "*.css", "*.scss", "*.sass", "*.less" },
            callback = function(args)
                local uri = vim.uri_from_bufnr(args.buf)
                for _, client in ipairs(vim.lsp.get_clients({ name = "css_variables" })) do
                    client:notify("workspace/didChangeWatchedFiles", {
                        changes = { { uri = uri, type = vim.lsp.protocol.FileChangeType.Changed } },
                    })
                end
            end,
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
