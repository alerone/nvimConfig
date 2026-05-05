return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
        "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
    keys = {
        { "<leader>n", ":Neotree filesystem toggle right<CR>", desc = "Toggle Neotree" },
    },
    config = function()
        require("neo-tree").setup({
            filesystem = {
                filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = true,
                },
            },
            event_handlers = {
                {
                    event = "file_open_requested",
                    handler = function()
                        require("neo-tree.command").execute({ action = "close" })
                    end
                }
            }

        })
        local neotree_visuals = vim.api.nvim_create_augroup("NeoTreeVisuals", { clear = true })

        vim.api.nvim_create_autocmd("FileType", {
            group = neotree_visuals,
            pattern = "neo-tree",
            callback = function()
                -- 1. Activamos la línea de cursor solo en esta ventana
                vim.opt_local.cursorline = true

                -- 2. Creamos un color específico para la línea de Neo-tree
                -- Usamos un gris oscuro (Surface0 de Catppuccin)
                vim.api.nvim_set_hl(0, "NeoTreeCursorLine", { bg = "#313244", bold = true })

                -- 3. Aplicamos ese estilo SOLO a esta ventana mediante winhighlight
                vim.opt_local.winhighlight = "CursorLine:NeoTreeCursorLine"
            end,
        })

        vim.keymap.set("n", "<leader>n", ":Neotree filesystem toggle right<CR>", { silent = true })
    end,
}
