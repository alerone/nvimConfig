return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  keys = {
    -- Modo 1: cursores en las ocurrencias de la palabra/selección
    { "<C-n>", function() require("multicursor-nvim").matchAddCursor(1) end, mode = { "n", "x" }, desc = "Multicursor: add next match" },
    { "<leader>mp", function() require("multicursor-nvim").matchAddCursor(-1) end, mode = { "n", "x" }, desc = "Multicursor: add previous match" },
    { "<leader>ms", function() require("multicursor-nvim").matchSkipCursor(1) end, mode = { "n", "x" }, desc = "Multicursor: skip to next match" },
    { "<leader>ma", function() require("multicursor-nvim").matchAllAddCursors() end, mode = { "n", "x" }, desc = "Multicursor: add all matches" },

    -- Modo 2: poner/quitar un cursor donde está el actual.
    -- Los cursores quedan en pausa para poder moverse; <Esc> los activa.
    { "<leader>i", function() require("multicursor-nvim").toggleCursor() end, mode = { "n", "x" }, desc = "Multicursor: toggle cursor here" },

    -- Modo 3: un cursor por cada línea seleccionada (sustituye a I/A nativos en visual)
    { "I", function() require("multicursor-nvim").insertVisual() end, mode = "x", desc = "Multicursor: insert at start of each line" },
    { "A", function() require("multicursor-nvim").appendVisual() end, mode = "x", desc = "Multicursor: append at end of each line" },

    { "<leader>mr", function() require("multicursor-nvim").restoreCursors() end, desc = "Multicursor: restore cleared cursors" },
  },
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    -- Estos atajos solo existen mientras hay varios cursores
    mc.addKeymapLayer(function(layerSet)
      layerSet({ "n", "x" }, "<leader>mx", mc.deleteCursor, { desc = "Multicursor: delete main cursor" })

      -- En pausa: activa los cursores. Activos: vuelve a un solo cursor.
      layerSet("n", "<Esc>", function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end)
    end)
  end,
}
