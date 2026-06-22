local bufnr = vim.api.nvim_get_current_buf()

local function rust_lsp(command)
  return function() vim.cmd.RustLsp(command) end
end

vim.keymap.set('n', 'K', rust_lsp { 'hover', 'actions' }, { buffer = bufnr, silent = true, desc = 'Rust hover actions' })
vim.keymap.set('n', '<leader>ra', rust_lsp 'codeAction', { buffer = bufnr, silent = true, desc = 'Rust code actions' })
vim.keymap.set('n', '<leader>rr', rust_lsp 'runnables', { buffer = bufnr, silent = true, desc = 'Rust runnables' })
vim.keymap.set('n', '<leader>rt', rust_lsp 'testables', { buffer = bufnr, silent = true, desc = 'Rust testables' })
vim.keymap.set('n', '<leader>rd', rust_lsp 'debuggables', { buffer = bufnr, silent = true, desc = 'Rust debuggables' })
vim.keymap.set('n', '<leader>re', rust_lsp 'explainError', { buffer = bufnr, silent = true, desc = 'Rust explain error' })
vim.keymap.set('n', '<leader>rm', rust_lsp 'expandMacro', { buffer = bufnr, silent = true, desc = 'Rust expand macro' })
