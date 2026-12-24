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
            transparent_background = true,
            integrations = { cmp = true, gitsigns = true, nvimtree = true, treesitter = true, telescope = true, notify = true, mini = { enabled = true } },
        },
        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme "catppuccin"
            vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
            vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
            -- Línea vertical (colorcolumn) más visible sobre el fondo transparente
            vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#585b70" })
        end,
    },
}
-- return {
--     "bluz71/vim-nightfly-colors",
--     name = "nightfly",
--     lazy = false,
--     priority = 1000,
--     config = function ()
--         vim.cmd.colorscheme("nightfly")
--         vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
--         vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--     end,
-- }

-- return {
--     "folke/tokyonight.nvim",
--     name = "tokyonight",
--     lazy = false,
--     priority = 1000,
--     config = function()
--         vim.cmd.colorscheme("tokyonight-moon")
--         vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
--         vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--     end,
-- }
