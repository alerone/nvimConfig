local languages = {
    "lua",
    "vim",
    "vimdoc",
    "bash",
    "markdown",
    "markdown_inline",
    "gitignore",
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        lazy = false,

        config = function()
            local treesitter = require("nvim-treesitter")

            treesitter.setup({})

            -- Replaces `ensure_installed` from the old API.
            treesitter.install(languages)

            -- Replaces `highlight.enable = true`.
            vim.api.nvim_create_autocmd("FileType", {
                pattern = languages,
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })

            -- Replaces `indent.enable = true`.
            vim.api.nvim_create_autocmd("FileType", {
                pattern = languages,
                callback = function(args)
                    vim.bo[args.buf].indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"
                end,
            })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-context",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
        },
        event = "BufReadPost",

        opts = {},

        config = function(_, opts)
            local context = require("treesitter-context")

            context.setup(opts)

            vim.keymap.set("n", "[c", function()
                context.go_to_context(vim.v.count1)
            end, {
                silent = true,
                desc = "Go to Treesitter context",
            })
        end,
    },
}
