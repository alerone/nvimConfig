return {
    "lewis6991/gitsigns.nvim",
    config = function()
        require("gitsigns").setup()
        vim.keymap.set(
            "n",
            "<leader>gp",
            ":Gitsigns preview_hunk <CR>",
            { silent = true, desc = "Ver los cambios en la linea actual" }
        )
        vim.keymap.set(
            "n",
            "<leader>gt",
            ":Gitsigns toggle_current_line_blame <CR>",
            { silent = true, desc = "Ver quién ha hecho los cambios en la línea actual" }
        )
    end,
}
