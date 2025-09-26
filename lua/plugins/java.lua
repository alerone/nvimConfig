return {
	"mfussenegger/nvim-jdtls",
	ft = "java", -- carga automática solo para archivos Java
	config = function()
		local jdtls_setup = {}

		function jdtls_setup.setup()
			local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
			local workspace_dir = "/home/aler/development/jdtls-data/" .. project_name

			local config = {
				cmd = {
					"/usr/bin/java",
					"-Declipse.application=org.eclipse.jdt.ls.core.id1",
					"-Dosgi.bundles.defaultStartLevel=4",
					"-Declipse.product=org.eclipse.jdt.ls.core.product",
					"-Dlog.protocol=true",
					"-Dlog.level=ALL",
					"-Xmx1g",
					"--add-modules=ALL-SYSTEM",
					"--add-opens",
					"java.base/java.util=ALL-UNNAMED",
					"--add-opens",
					"java.base/java.lang=ALL-UNNAMED",

					"-jar",
					vim.fn.glob(
						"/home/aler/.local/share/nvim/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_*.jar"
					),
					"-configuration",
					"/home/aler/.local/share/nvim/mason/packages/jdtls/config_linux",

					"-data",
					workspace_dir,
				},
				root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew" }),

				settings = {
					java = {},
				},

				init_options = {
					bundles = {},
				},
			}

			require("jdtls").start_or_attach(config)
		end

		jdtls_setup.setup()
	end,
}
