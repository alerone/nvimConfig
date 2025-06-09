return {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
        require("catppuccin").setup()
        vim.cmd.colorscheme("catppuccin-mocha")
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    end,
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
