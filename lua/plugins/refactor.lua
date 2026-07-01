return {
  "ThePrimeagen/refactoring.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "lewis6991/async.nvim",
  },
  config = function()
    require("refactoring").setup({})

    vim.keymap.set({ "n", "x" }, "<leader>pr", function()
      require("refactoring").select_refactor()
    end, { desc = "Refactoring actions" })
  end,
}
