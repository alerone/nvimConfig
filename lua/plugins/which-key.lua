return {
    "folke/which-key.nvim",
    dependencies = { "echasnovski/mini.icons" },
    event = "VeryLazy",
    opts = {
        -- Don't open the popup just for entering a visual mode (v, V, <C-v>)
        defer = function(ctx)
            return ctx.mode == "v" or ctx.mode == "V" or ctx.mode == "<C-V>"
        end,
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = false })
            end,
            desc = "Buffer Local Keymaps (which-key)",
        },
    },
    config = function(_, opts)
        local wk = require("which-key")
        wk.setup(opts)

        wk.add({
            { "ys",   group = "Surround (add)" },
            { "ysw",  desc = "Surround word" },
            { "ysi",  desc = "Surround inside" },

            { "ds",   group = "Surround (delete)" },
            { "ds(",  desc = "Delete parentheses" },
            { "ds{",  desc = "Delete braces" },
            { "ds[",  desc = "Delete brackets" },
            { "ds'",  desc = "Delete single quotes" },
            { 'ds"',  desc = "Delete double quotes" },

            { "cs",   group = "Surround (change)" },
            { "cs)(", desc = "Change parentheses to others" },
            { "cs'{", desc = "Change quotes to braces" },
        }, { mode = "n" })

        wk.add({
            { "S", desc = "Add surround" },
        }, { mode = "v" })
    end,
}
