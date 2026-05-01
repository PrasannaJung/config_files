local textGroup = vim.api.nvim_create_augroup("TextRelated", {clear = true})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = textGroup,
  callback = function()
    vim.highlight.on_yank()
  end
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local opts = { buffer = args.buf }
    -- Jump to definition
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    -- Show documentation (Hover)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    -- Format the file
    vim.keymap.set('n', '<leader>f', vim.lsp.buf.format, opts)
    -- Smart rename
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
  end,
})
