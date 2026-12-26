-- Statusline "Filo con Harpoon":
--   ━━━━━━ normal      …/nvim/lua/plugins/statusline.lua (gatito)      2 errores  q w e d  8:14
-- Los avisos (macro, selección, búsqueda, errores, Python) solo salen cuando hacen falta.

local palette = {
    text = "#d3d8ee",
    muted = "#8790b5",
    indigo = "#8f91fa",
    blue = "#5fb0ff",
    orange = "#ff9e57",
    green = "#6fd69a",
}

-- Degradado del filo en cada modo; el primer color es también el del nombre del modo
local gradients = {
    Normal = { palette.indigo, palette.blue },
    Insert = { palette.green, palette.blue },
    Visual = { palette.orange, palette.indigo },
    VLine = { "#ffc96b", palette.orange },
    VBlock = { "#f7b7a3", palette.orange },
    Select = { "#b5e07a", palette.green },
    Replace = { "#ff6161", palette.orange },
    Command = { palette.blue, palette.indigo },
    Terminal = { "#4fd1c5", palette.green },
    Pending = { "#c9a8ff", palette.indigo }, -- Tras d, y, c... esperando el movimiento
    Prompt = { "#a9d8ff", palette.blue }, -- "Pulsa Enter", confirmaciones
}

local mode_groups = {
    i = "Insert",
    v = "Visual", V = "VLine", ["\22"] = "VBlock",
    s = "Select", S = "Select", ["\19"] = "Select",
    R = "Replace",
    c = "Command",
    r = "Prompt",
    t = "Terminal", ["!"] = "Terminal",
}

-- Neovim no avisa cuando `r` espera su carácter, así que se apunta aquí
local replacing_char = false

local function current_mode()
    if replacing_char then
        return "Replace", "replace char"
    end
    local label = require("lualine.utils.mode").get_mode():lower()
    if vim.fn.mode(1):sub(1, 2) == "no" then
        return "Pending", label
    end
    return mode_groups[vim.fn.mode()] or "Normal", label
end

local function redraw_now()
    require("lualine").refresh({ force = true })
    vim.cmd.redrawstatus()
end

local EDGE_WIDTH = 5
local PATH_FOLDERS = 4 -- Carpetas que se ven delante del archivo
local harpoon_keys = { "q", "w", "e", "d" } -- Las mismas teclas que en harpoon.lua

local function mix(from, to, ratio)
    local result = "#"
    for i = 2, 6, 2 do
        local a, b = tonumber(from:sub(i, i + 1), 16), tonumber(to:sub(i, i + 1), 16)
        result = result .. string.format("%02x", math.floor(a + (b - a) * ratio + 0.5))
    end
    return result
end

-- Al cambiar de modo el filo vibra como una onda de voz y se va calmando
local WAVE_FRAMES = 9
local WAVE_INTERVAL = 45 -- Milisegundos entre fotogramas
local wave = {} -- Un carácter por celda; vacío = línea plana
local wave_timer = assert(vim.uv.new_timer())
local wave_id = 0
local wave_mode = nil

-- Puntos braille de cada media celda, de menos a más altura, siempre sobre el centro
local wave_left = { 0x06, 0x07, 0x46, 0x47 }
local wave_right = { 0x30, 0x38, 0xB0, 0xB8 }

local function wave_cell(strength)
    local function level()
        local height = math.random() * strength
        if height < 0.2 then
            return 1
        end
        return height < 0.45 and math.random(2, 3) or 4
    end
    local left, right = level(), level()
    if left == 1 and right == 1 then
        return "━"
    end
    return vim.fn.nr2char(0x2800 + wave_left[left] + wave_right[right])
end

local function start_wave()
    local frame = 0
    wave_id = wave_id + 1
    local id = wave_id
    wave_timer:start(0, WAVE_INTERVAL, vim.schedule_wrap(function()
        -- Fotogramas atrasados de una onda anterior o ya terminada
        if id ~= wave_id or frame > WAVE_FRAMES then
            return
        end
        frame = frame + 1
        if frame > WAVE_FRAMES then
            wave_timer:stop()
            wave = {}
        else
            local strength = 1 - (frame - 1) / WAVE_FRAMES
            for i = 1, EDGE_WIDTH do
                wave[i] = wave_cell(strength)
            end
        end
        -- Redibujar encima de un "Press ENTER" borraría el mensaje
        if vim.fn.mode():sub(1, 1) ~= "r" then
            vim.cmd.redrawstatus()
        end
    end))
end

-- Lo evalúa Neovim en cada redibujado, sin recalcular el resto de la barra
function _G.filo_edge(mode)
    local out = {}
    for i = 1, EDGE_WIDTH do
        out[i] = "%#Filo_" .. mode .. i .. "#" .. (wave[i] or "━")
    end
    return table.concat(out)
end

local function set_highlights()
    for _, name in ipairs({ "text", "muted", "blue", "orange", "green" }) do
        vim.api.nvim_set_hl(0, "Filo_" .. name, { fg = palette[name] })
    end
    for mode, colors in pairs(gradients) do
        vim.api.nvim_set_hl(0, "Filo_" .. mode, { fg = colors[1], bold = true })
        for i = 1, EDGE_WIDTH do
            local color = mix(colors[1], colors[2], (i - 1) / (EDGE_WIDTH - 1))
            vim.api.nvim_set_hl(0, "Filo_" .. mode .. i, { fg = color })
        end
    end
end

-- Cada bloque es una lista de trozos { texto, highlight }
local function render(chunks)
    local out, width = {}, 0
    for _, chunk in ipairs(chunks) do
        width = width + vim.fn.strdisplaywidth(chunk[1])
        out[#out + 1] = "%#Filo_" .. chunk[2] .. "#" .. chunk[1]:gsub("%%", "%%%%")
    end
    return table.concat(out), width
end

local python_version_cache = nil

local function python_venv()
    local env_name = "GLOBAL"
    if (vim.env.CONDA_DEFAULT_ENV or "") ~= "" then
        env_name = vim.env.CONDA_DEFAULT_ENV
    elseif (vim.env.VIRTUAL_ENV or "") ~= "" then
        env_name = vim.fn.fnamemodify(vim.env.VIRTUAL_ENV, ":t")
    end

    -- Cachear versión para evitar llamadas repetidas
    if not python_version_cache then
        local output = vim.fn.system("python --version 2>&1 || python3 --version 2>&1")
        python_version_cache = output:match("Python%s+([%d%.]+)") or "?"
    end

    return string.format("%s (%s)", env_name, python_version_cache)
end

local function selection()
    local mode = vim.fn.mode()
    if not mode:match("[vV\22]") then
        return nil
    end
    local lines = math.abs(vim.fn.line("v") - vim.fn.line(".")) + 1
    if mode == "v" and lines == 1 then
        local chars = math.abs(vim.fn.charcol("v") - vim.fn.charcol(".")) + 1
        return chars .. (chars == 1 and " char" or " chars")
    end
    return lines .. (lines == 1 and " line" or " lines")
end

-- Solo con el cursor sobre un resultado, para que no se quede fijo tras buscar
local function search_count()
    if vim.fn.getreg("/") == "" then
        return nil
    end
    local ok, count = pcall(vim.fn.searchcount, { maxcount = 999, timeout = 20 })
    if not ok or count.exact_match ~= 1 or count.incomplete == 1 then
        return nil
    end
    return count.current .. "/" .. (count.incomplete == 2 and "999+" or count.total)
end

local function harpoon_slots(mode)
    local harpoon = package.loaded["harpoon"]
    if not harpoon then
        return {}
    end
    local ok, list = pcall(function() return harpoon:list() end)
    if not ok then
        return {}
    end
    local current = vim.api.nvim_buf_get_name(0)
    local chunks = {}
    for i, key in ipairs(harpoon_keys) do
        local item = list.items[i]
        if item and item.value and item.value ~= "" then
            local active = current ~= "" and vim.fn.fnamemodify(item.value, ":p") == current
            if #chunks > 0 then
                chunks[#chunks + 1] = { " ", "muted" }
            end
            chunks[#chunks + 1] = { key, active and mode or "muted" }
        end
    end
    return chunks
end

-- Últimas `count` carpetas del archivo actual, p. ej. "…/nvim/lua/plugins/"
local function folders(count)
    local path = vim.api.nvim_buf_get_name(0)
    if count == 0 or path == "" or vim.bo.buftype ~= "" then
        return ""
    end
    local dir = vim.fn.fnamemodify(path, ":p:~:h")
    local parts = vim.split(dir, "/", { trimempty = true })
    if #parts <= count then
        return dir:sub(-1) == "/" and dir or dir .. "/"
    end
    return "…/" .. table.concat(parts, "/", #parts - count + 1) .. "/"
end

local function statusline()
    local mode, mode_label = current_mode()

    if wave_mode and wave_mode ~= mode and mode ~= "Prompt" then
        start_wave()
    end
    wave_mode = mode

    local name = vim.fn.expand("%:t")
    local center = { { "", "muted" }, { name ~= "" and name or "[no name]", "text" } }
    if vim.bo.modified then
        center[#center + 1] = { " \u{10ca70}\u{10ca71}", "orange" } -- Gatito: fuente en terminal/kitty-font
    end
    if vim.bo.readonly then
        center[#center + 1] = { " read-only", "muted" }
    end

    local right = {}
    local function add(chunks)
        if #chunks == 0 then
            return
        end
        if #right > 0 then
            right[#right + 1] = { "  ", "muted" }
        end
        vim.list_extend(right, chunks)
    end
    local function notice(text, hl)
        if text then
            add({ { text, hl } })
        end
    end

    local register = vim.fn.reg_recording()
    notice(register ~= "" and "recording @" .. register or nil, "orange")
    notice(selection(), "muted")
    notice(search_count(), "blue")
    local errors = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
    notice(errors > 0 and errors .. (errors == 1 and " error" or " errors") or nil, "orange")
    notice(vim.bo.filetype == "python" and python_venv() or nil, "green")
    add(harpoon_slots(mode))
    notice(vim.fn.line(".") .. ":" .. vim.fn.charcol("."), "muted")

    -- Los huecos se calculan a mano: con "%=" el archivo se movería al salir un aviso.
    -- Se centra solo la ruta, para que tampoco lo mueva el gato de modificado.
    local left_text, left_width = render({ { "  " .. mode_label, mode } })
    left_text = "%{%v:lua.filo_edge('" .. mode .. "')%}" .. left_text
    left_width = left_width + EDGE_WIDTH
    local right_text, right_width = render(right)
    local columns = vim.o.columns

    -- Si no cabe la ruta, se van quitando carpetas
    local center_text, center_width
    for count = PATH_FOLDERS, 0, -1 do
        center[1][1] = folders(count)
        center_text, center_width = render(center)
        if left_width + center_width + right_width + 6 <= columns then
            break
        end
    end

    local _, name_width = render({ center[1], center[2] })
    local gap = math.floor((columns - name_width) / 2) - left_width - 1
    gap = math.max(2, math.min(gap, columns - left_width - center_width - right_width - 4))
    local rest = math.max(2, columns - left_width - gap - center_width - right_width - 2)

    return " " .. left_text .. (" "):rep(gap) .. center_text .. (" "):rep(rest) .. right_text .. " "
end

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        vim.opt.showmode = false -- El modo ya sale en la barra

        local group = vim.api.nvim_create_augroup("FiloStatusline", { clear = true })
        vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_highlights })
        set_highlights()

        -- Fondo transparente, como el resto del editor
        local theme = {}
        for mode, name in pairs({ normal = "Normal", insert = "Insert", visual = "Visual", command = "Command" }) do
            theme[mode] = {
                a = { fg = gradients[name][1], bg = "NONE", gui = "bold" },
                b = { fg = palette.text, bg = "NONE" },
                c = { fg = palette.muted, bg = "NONE" },
            }
        end
        theme.inactive = theme.normal

        require("lualine").setup({
            options = {
                theme = theme,
                component_separators = "",
                section_separators = "",
                globalstatus = true,
            },
            sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { { statusline, padding = 0 } },
                lualine_x = {},
                lualine_y = {},
                lualine_z = {},
            },
            extensions = { "neo-tree", "quickfix" },
        })

        vim.keymap.set({ "n", "x" }, "r", function()
            if vim.fn.reg_executing() == "" then
                replacing_char = true
                pcall(redraw_now)
                -- La primera tecla que llega es la propia `r`; la siguiente termina el modo
                local seen_r = false
                local ns = vim.api.nvim_create_namespace("filo_replace_char")
                vim.on_key(function()
                    if not seen_r then
                        seen_r = true
                        return
                    end
                    vim.on_key(nil, ns)
                    replacing_char = false
                    vim.schedule(redraw_now)
                end, ns)
            end
            return "r"
        end, { expr = true, desc = "Replace character" })

        vim.api.nvim_create_autocmd("ModeChanged", {
            group = group,
            pattern = "*:no*",
            callback = redraw_now,
        })

        -- Que el aviso de macro salga y se vaya al momento
        vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
            group = group,
            callback = function()
                vim.schedule(function() require("lualine").refresh() end)
            end,
        })
    end,
}
