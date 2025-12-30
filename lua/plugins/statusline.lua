local python_version_cache = nil

local function lsp_show_clients()
    local clients = vim.lsp.get_clients({ bufnr = 0 })    -- Obtén los clientes activos para el buffer actual
    if next(clients) == nil then
        return "No LSP"
    end
    local client_names = {}
    for _, client in pairs(clients) do
        table.insert(client_names, client.name)
    end
    return "LSP: " .. table.concat(client_names, ", ")    -- Combina los nombres de los clientes
end

local function python_venv()
    local env_name = nil

	if vim.env.CONDA_DEFAULT_ENV and vim.env.CONDA_DEFAULT_ENV ~= "" then
		env_name = vim.env.CONDA_DEFAULT_ENV
	elseif vim.env.VIRTUAL_ENV and vim.env.VIRTUAL_ENV ~= "" then
		env_name = vim.fn.fnamemodify(vim.env.VIRTUAL_ENV, ":t")
	else
		env_name = "GLOBAL"
	end

	-- Cachear versión para evitar llamadas repetidas
	if not python_version_cache then
		local output = vim.fn.system("python --version 2>&1")
		local version = output:match("Python%s+([%d%.]+)")
		python_version_cache = version or "?"
	end

	return string.format("🐍 %s (%s)", env_name, python_version_cache)
end
return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("lualine").setup({
            options = {
                icons_enabled = true,
                theme = "auto",
                component_separators = { left = "", right = "" },
                section_separators = { left = "", right = "" },
                disabled_filetypes = {},
                always_divide_middle = true,
                globalstatus = true,
            },
            sections = {
                -- Izquierda: Modo y archivo
                lualine_a = {
                    {
                        "mode",
                        fmt = function(str)
                            return str:sub(1, 1):upper() .. str:sub(2):lower()
                        end,
                        icon = "", -- Icono de Neovim
                    },
                },
                lualine_b = {
                    {
                        "filename",
                        file_status = true, -- Muestra si está modificado
                        path = 1, -- Muestra ruta relativa
                        symbols = { modified = " ", readonly = " ", unnamed = "[No Name]" },
                    },
                },
                -- Centro: Git y diagnósticos
                lualine_c = {
                    {
                        "branch",
                        icon = "", -- Icono de rama de Git
                    },
                    {
                        "diff",
                        symbols = { added = " ", modified = " ", removed = " " },
                    },
                    {
                        "diagnostics",
                        sources = { "nvim_diagnostic" },
                        sections = { "error", "warn", "info", "hint" },
                        symbols = { error = " ", warn = " ", info = " ", hint = " " },
                        diagnostics_color = {
                            error = { fg = "#e86671" },
                            warn = { fg = "#e5c07b" },
                            info = { fg = "#61afef" },
                            hint = { fg = "#56b6c2" },
                        },
                    },
                },
                -- Derecha: LSP, tipo de archivo, progreso
                lualine_x = {
                    {
                        python_venv,
                        cond = function ()
                            return vim.bo.filetype == "python"
                        end,
                    },
                    {
                        lsp_show_clients,
                        icon = " ", -- Icono para LSP
                    },
                    "filetype",
                },
                lualine_y = {
                    {
                        "progress",
                        icon = "",
                    },
                },
                lualine_z = {
                    {
                        "location",
                        icon = "",
                    },
                },
            },
            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { "filename" },
                lualine_x = { "location" },
                lualine_y = {},
                lualine_z = {},
            },
            extensions = { "nvim-tree", "quickfix" }, -- Extensiones útiles
        })
    end,
}
