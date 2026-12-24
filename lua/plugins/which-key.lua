return {
    "folke/which-key.nvim",
    dependencies = { "echasnovski/mini.icons" },
    event = "VeryLazy",
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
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
    config = function()
        local wk = require("which-key")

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
