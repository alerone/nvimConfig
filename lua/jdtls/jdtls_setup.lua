local M = {}

function M.setup()
    local ok_jdtls, jdtls = pcall(require, "jdtls")
    if not ok_jdtls then
        vim.notify("nvim-jdtls no está cargado", vim.log.levels.ERROR)
        return
    end

    local ok_setup, jdtls_setup = pcall(require, "jdtls.setup")
    if not ok_setup then
        vim.notify("jdtls.setup no está disponible", vim.log.levels.ERROR)
        return
    end

    local root_markers = {
    "settings.gradle",
    "settings.gradle.kts",
    "gradlew",
    "mvnw",
    "pom.xml",
    ".git",
    }
    local root_dir = jdtls_setup.find_root(root_markers)

    if root_dir == nil then
        vim.notify("No se encontró root de proyecto Java/Gradle/Maven", vim.log.levels.WARN)
        return
    end

    local project_name = vim.fn.fnamemodify(root_dir, ":t")
    local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

    local launcher = vim.fn.glob(
        vim.fn.stdpath("data") .. "/mason/packages/jdtls/plugins/org.eclipse.equinox.launcher_*.jar"
    )

    if launcher == "" then
        vim.notify("No se encontró el launcher de jdtls en Mason", vim.log.levels.ERROR)
        return
    end

    local bundles = {}

    vim.list_extend(
        bundles,
        vim.split(vim.fn.glob(vim.fn.stdpath("data") .. "/java-debug/com.microsoft.java.debug.plugin-*.jar"), "\n")
    )

    local java_test_jars = vim.split(
        vim.fn.glob(vim.fn.stdpath("data") .. "/java-test/server/*.jar"),
        "\n"
    )

    local excluded = {
        ["com.microsoft.java.test.runner-jar-with-dependencies.jar"] = true,
        ["jacocoagent.jar"] = true,
    }

    for _, jar in ipairs(java_test_jars) do
        local name = vim.fn.fnamemodify(jar, ":t")
        if jar ~= "" and not excluded[name] then
            table.insert(bundles, jar)
        end
    end

    local home = os.getenv("HOME")
    local lombok = home .. "/.local/share/nvim/mason/packages/jdtls/lombok.jar"

    local config = {
        cmd = {
            "/usr/lib/jvm/java-21-openjdk-amd64/bin/java",
            "-Declipse.application=org.eclipse.jdt.ls.core.id1",
            "-Dosgi.bundles.defaultStartLevel=4",
            "-Declipse.product=org.eclipse.jdt.ls.core.product",
            "-Dlog.protocol=true",
            "-Dlog.level=WARN",
            "-Xms1g",
            "--add-modules=ALL-SYSTEM",
            "--add-opens", "java.base/java.util=ALL-UNNAMED",
            "--add-opens", "java.base/java.lang=ALL-UNNAMED",
            "-javaagent:" .. lombok .. "=ECJ",
            -- "-Xbootclasspath/a:" .. lombok,
            "-jar", launcher,
            "-configuration", vim.fn.stdpath("data") .. "/mason/packages/jdtls/config_linux",
            "-data", workspace_dir,
        },

        root_dir = root_dir,
        init_options = { bundles = bundles },
        capabilities = require("cmp_nvim_lsp").default_capabilities(),

        settings = {
            java = {
                eclipse = { downloadSources = true },
                configuration = { updateBuildConfiguration = "interactive" },
                maven = { downloadSources = true },
                implementationsCodeLens = { enabled = true },
                referencesCodeLens = { enabled = true },
            },
        },
    }

    jdtls.start_or_attach(config)
    pcall(jdtls.setup_dap, { hotcodereplace = "auto" })
end

return M
