return {
    "nvimtools/none-ls.nvim",
    dependencies = {
        "nvimtools/none-ls-extras.nvim",
    },
    config = function()
        local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
        local null_ls = require("null-ls")
        local prettierd_runtime = vim.fn.stdpath("cache") .. "/prettierd"
        vim.fn.mkdir(prettierd_runtime, "p", 448) -- 448 = 0700
        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua,
                null_ls.builtins.formatting.black,
                null_ls.builtins.formatting.isort,
                null_ls.builtins.formatting.gofmt,
                null_ls.builtins.formatting.goimports_reviser,
                null_ls.builtins.formatting.golines,
				-- prettierd mantiene prettier en segundo plano (mucho más rápido que
				-- arrancar prettier en cada guardado). En WSL /run/user/1000 no
				-- existe, así que le damos una carpeta propia y escribible.
				null_ls.builtins.formatting.prettierd.with({
					prefer_local = "node_modules/.bin",
					env = { XDG_RUNTIME_DIR = prettierd_runtime },
				}),
				null_ls.builtins.formatting.clang_format,
				-- require("none-ls.diagnostics.eslint_d"),
			},
		})
                -- require("none-ls.diagnostics.eslint_d"),
        -- Formatear al guardar con prettier (respeta .prettierrc del proyecto).
        -- Se filtra a null-ls para que ts_ls, cssls, etc. no formateen encima
        -- con sus propias reglas.
        vim.api.nvim_clear_autocmds({ group = augroup })
        vim.api.nvim_create_autocmd("BufWritePre", {
            group = augroup,
            pattern = {
                "*.js", "*.jsx", "*.ts", "*.tsx", "*.json",
                "*.html", "*.css", "*.scss", "*.less",
            },
            callback = function(args)
                vim.lsp.buf.format({
                    bufnr = args.buf,
                    timeout_ms = 3000,
                    filter = function(client)
                        return client.name == "null-ls"
                    end,
                })
            end,
        })

        vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, { desc = "format current file" })
    end,
}
