return {
    "nvimtools/none-ls.nvim",
    dependencies = {
        "nvimtools/none-ls-extras.nvim",
    },
    config = function()
        local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
        local null_ls = require("null-ls")
        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua,
                null_ls.builtins.formatting.black,
                null_ls.builtins.formatting.isort,
                null_ls.builtins.formatting.gofmt,
                null_ls.builtins.formatting.goimports_reviser,
                null_ls.builtins.formatting.golines,
				null_ls.builtins.formatting.prettierd.with({
					prefer_local = "node_modules/.bin",
				}),
				null_ls.builtins.formatting.clang_format,
				-- require("none-ls.diagnostics.eslint_d"),
			},
		})
                -- require("none-ls.diagnostics.eslint_d"),
        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = { "*.js", "*.ts", "*.jsx", "*.tsx", "*.json", "*.html", "*.css" },
            callback = function()
                vim.lsp.buf.format()
            end,
        })
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
            callback = function()
                vim.lsp.buf.format({
                    filter = function(client)
                        print(client.name)
                        return client.name == "null-ls"
                    end,
                })
            end,
        })

        vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, { desc = "format current file" })
    end,
}
