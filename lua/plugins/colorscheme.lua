-- Ejemplo de cómo podrías organizar tus temas en un archivo 'lua/plugins/colorschemes.lua'
return {
    -- Catppuccin
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        lazy = false,
        opts = {
            flavour = "mocha",
            integrations = { cmp = true, gitsigns = true, neotree=true, nvimtree = true, treesitter = true, telescope = true, notify = true, mini = { enabled = true } },
        },
        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme "catppuccin"

            -- Solo hacemos transparentes los fondos del editor de código
            vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
            vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" }) -- NC = Ventana no enfocada
        end,
    },
}
