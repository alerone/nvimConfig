return {
    {
        "catgoose/nvim-colorizer.lua",
        event = "BufReadPre",
        config = function()
            -- Asegúrate de usar la ruta correcta para el módulo
            local status, colorizer = pcall(require, "colorizer")
            if status then
                colorizer.setup({
                    user_default_options = {
                        tailwind = true,
                    },
                })
            else
                print("Error al cargar colorizer: " .. colorizer)
            end
        end,
    },
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "rafamadriz/friendly-snippets",
            { "roobert/tailwindcss-colorizer-cmp.nvim", config = true },
        },
        config = function()
            local cmp = require("cmp")

            require("luasnip.loaders.from_vscode").lazy_load()
            cmp.setup({
                snippet = {
                    -- REQUIRED - you must specify a snippet engine
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body) -- For `luasnip` users.
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-j>"] = cmp.mapping.select_next_item(),
                    ["<C-k>"] = cmp.mapping.select_prev_item(),
                    ["<C-a>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" }, -- For luasnip users.
                }, {
                    { name = "buffer" },
                }),
            })

            -- cmp.config.formatting = {
            --     format = require("tailwindcss-colorizer-cmp").formatter,
            -- }
        end,
        opts = function(_, opts)
            opts.formatting = opts.formatting or {}
            local format_kinds = opts.formatting.format or function(_, item)
                return item
            end

            opts.formatting.format = function(entry, item)
                item = format_kinds(entry, item)
                return require("tailwindcss-colorizer-cmp").formatter(entry, item)
            end
        end,
    },
}
