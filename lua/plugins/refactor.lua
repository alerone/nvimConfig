return {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "nvim-telescope/telescope.nvim",
        "lewis6991/async.nvim",
    },
    config = function()
        require("refactoring").setup({})
        vim.keymap.set({ "n", "x" }, "<leader>pr", function()
            require('telescope').extensions.refactoring.refactors()
        end)
    end,
}
