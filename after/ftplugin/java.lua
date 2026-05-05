require("jdtls.jdtls_setup").setup()

-- local ok, jdtls = pcall(require, "jdtls")
-- if not ok then return end
--
-- vim.keymap.set("n", "<leader>jo", jdtls.organize_imports, { buffer = true, desc = "Java organize imports" })
-- vim.keymap.set("n", "<leader>jv", jdtls.extract_variable, { buffer = true, desc = "Java extract variable" })
-- vim.keymap.set("v", "<leader>jv", function() jdtls.extract_variable(true) end, { buffer = true, desc = "Java extract variable" })
-- vim.keymap.set("n", "<leader>jc", jdtls.extract_constant, { buffer = true, desc = "Java extract constant" })
-- vim.keymap.set("v", "<leader>jc", function() jdtls.extract_constant(true) end, { buffer = true, desc = "Java extract constant" })
-- vim.keymap.set("v", "<leader>jm", function() jdtls.extract_method(true) end, { buffer = true, desc = "Java extract method" })
--
-- vim.keymap.set("n", "<leader>jt", jdtls.test_class, { buffer = true, desc = "Java test class" })
-- vim.keymap.set("n", "<leader>jn", jdtls.test_nearest_method, { buffer = true, desc = "Java test nearest method" })
