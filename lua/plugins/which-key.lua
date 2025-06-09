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
            { "ys",   group = "Surround (añadir)" },
            { "ysw",  desc = "Rodear palabra" },
            { "ysi",  desc = "Rodear dentro" },

            { "ds",   group = "Surround (eliminar)" },
            { "ds(",  desc = "Eliminar paréntesis" },
            { "ds{",  desc = "Eliminar llaves" },
            { "ds[",  desc = "Eliminar corchetes" },
            { "ds'",  desc = "Eliminar comillas simples" },
            { 'ds"',  desc = "Eliminar comillas dobles" },

            { "cs",   group = "Surround (cambiar)" },
            { "cs)(", desc = "Cambiar paréntesis a otros" },
            { "cs'{", desc = "Cambiar comillas a llaves" },
        }, { mode = "n" })

        wk.add({
            { "S", desc = "Añadir Surround" },
        }, { mode = "v" })
    end,
}
