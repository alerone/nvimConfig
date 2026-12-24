return {
	"tpope/vim-fugitive",
	config = function()
		vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Open git status" })

		local ThePrimeagen_Fugitive = vim.api.nvim_create_augroup("ThePrimeagen_Fugitive", {})

		local autocmd = vim.api.nvim_create_autocmd
		autocmd("BufWinEnter", {
			group = ThePrimeagen_Fugitive,
			pattern = "*",
			callback = function()
				if vim.bo.ft ~= "fugitive" then
					return
				end

				local bufnr = vim.api.nvim_get_current_buf()
				vim.keymap.set("n", "<leader>p", function()
					vim.cmd.Git("push")
				end, { buffer = bufnr, remap = false, desc = "git push" })

				vim.keymap.set(
					"n",
					"<leader>u",
					"<cmd> Git pull --rebase <CR>",
					{ buffer = bufnr, remap = false, desc = "git pull --rebase" }
				)

				vim.keymap.set(
					"n",
					"<leader>R",
					"<cmd> Git restore . <CR>",
					{ buffer = bufnr, remap = false, desc = "git restore all changes" }
				)

				-- NOTE: It allows me to easily set the branch i am pushing and any tracking
				-- needed if i did not set the branch up correctly
				vim.keymap.set(
					"n",
					"<leader>t",
					":Git push -u origin ",
					{ buffer = bufnr, remap = false, desc = "git push to the given branch" }
				)

				vim.keymap.set(
					"n",
					"<leader>a",
					":Git add -A <CR>",
					{ buffer = bufnr, remap = false, desc = "git add all files" }
				)

				vim.keymap.set(
					"n",
					"<leader>c",
					":Git commit <CR>",
					{ buffer = bufnr, remap = false, desc = "git commit" }
				)
				vim.keymap.set(
					"n",
					"<leader>m",
					":Git merge ",
					{ desc = "Merge another branch <type branch>" }
				)
			end,
		})

		vim.keymap.set("n", "<leader>grc", ":Git checkout ", { desc = "Switch to branch <type branch>" })
		vim.keymap.set("n", "<leader>gb", ":Git blame<CR>", { desc = "Show git blame for current file" })
		vim.keymap.set(
			"n",
			"<leader>gna",
			":Git checkout -b alvarolopez-",
			{ desc = "Create and switch to new branch (alvarolopez-)" }
		)
		vim.keymap.set(
			"n",
			"<leader>gnb",
			":Git checkout -b ",
			{ desc = "Create and switch to new branch" }
		)
		vim.keymap.set("n", "<leader>ga", ":Git add %<CR>", { desc = "Stage current file" })
		vim.keymap.set("n", "<leader>jd", ":Gdiff<CR>", { silent = true, desc = "Diff current file" })
		vim.keymap.set("n", "gf", "<cmd>diffget //2<CR>")
		vim.keymap.set("n", "gj", "<cmd>diffget //3<CR>")
	end,
}
