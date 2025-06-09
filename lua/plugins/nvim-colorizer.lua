return {
	"catgoose/nvim-colorizer.lua",
	event = "BufReadPre",
	config = function()
		-- Asegúrate de usar la ruta correcta para el módulo
		local status, colorizer = pcall(require, "colorizer")
		if status then
			colorizer.setup({
                user_default_options = {
                    tailwind = true,
                }
            })
		else
			print("Error al cargar colorizer: " .. colorizer)
		end
	end,
}
