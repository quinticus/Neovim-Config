--- ========================= ---
--- === TELESCOPE KEYMAPS === ---
--- ========================= ---

vim.keymap.set("n", "<leader>ff", function()
	require("telescope.builtin").find_files()
end, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>fg", function()
	require("telescope.builtin").live_grep()
end, { desc = "Telescope live grep" })

vim.keymap.set("n", "<leader>fb", function()
	require("telescope.builtin").buffers()
end, { desc = "Telescope buffers" })

vim.keymap.set("n", "<leader>fh", function()
	require("telescope.builtin").help_tags()
end, { desc = "Telescope help tags" })


--- =================== ---
--- === LSP KEYMAPS === ---
--- =================== ---

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local opts = function(desc)
			return { buffer = ev.buf, desc = desc }
		end

  	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Goto Definition"))
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Goto Declaration"))
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts("Code Action"))
		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts("Rename"))
	end,
})

--- ======================== ---
--- === NEO-TREE KEYMAPS === ---
--- ======================== ---

vim.keymap.set("n", "<leader>e", function()
	require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
end, { desc = "Explorer NeoTree (cwd)" })

vim.keymap.set("n", "<leader>fe", function()
	require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
end, { desc = "Explorer NeoTree (cwd)" })

vim.keymap.set("n", "<leader>ge", function()
	require("neo-tree.command").execute({ source = "git_status", toggle = true })
end, { desc = "Git Explorer" })

vim.keymap.set("n", "<leader>be", function()
	require("neo-tree.command").execute({ source = "buffers", toggle = true })
end, { desc = "Buffer Explorer" })
