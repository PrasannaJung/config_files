vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- splitting buffers
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>")
vim.keymap.set("n", "<leader>sh", ":split<CR>")

-- TRIGGERING CODE ACTION
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action)

-- moving between windows
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")

-- CONFIG FOR NEOTREE
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>")
vim.keymap.set("n", "<leader>ft", ":Neotree focus<CR>")

-- CONFIG FOR GIT
vim.keymap.set("n", "<leader>hs", ":Gitsigns stage_hunk<CR>")
vim.keymap.set("n", "<leader>hus", ":Gitsigns undo_stage_hunk<CR>")
vim.keymap.set("n", "<leader>ph", ":Gitsigns preview_hunk<CR>")

-- blame for the entire file using fugitive
vim.keymap.set("n", "<leader>gb", ":Git blame<CR>")
vim.keymap.set("n", "<leader>gs", ":vertical Git<CR>")
vim.keymap.set("n", "<leader>gcm", function()
	vim.cmd("Git commit")
end)
vim.keymap.set("n", "<leader>df", ":Gvdiffsplit<CR>")

-- Normal mode
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move line up" })

-- Visual mode
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "fugitive",
	callback = function()
		vim.keymap.set("n", "<leader>pd", function()
			print("Merging dev into the current branch...")
			vim.cmd("Git fetch origin")
			vim.cmd("Git merge origin/dev")
			print("DONE!!!")
		end, { buffer = true })
	end,
})
