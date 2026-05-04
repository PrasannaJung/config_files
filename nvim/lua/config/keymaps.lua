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
vim.keymap.set("n", "<leader>gs", ":vertical Git<CR>")
vim.keymap.set("n", "<leader>gcm", function()
	vim.cmd("Git commit")
end)
vim.keymap.set("n", "<leader>df", ":Gvdiffsplit<CR>")
