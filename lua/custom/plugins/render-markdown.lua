-- Renders markdown (headings, tables, code blocks, checkboxes) inside the buffer.
-- See `:help render-markdown`
vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

require('render-markdown').setup {}

vim.keymap.set('n', '<leader>mp', '<cmd>RenderMarkdown toggle<CR>', { desc = '[M]arkdown [P]review toggle' })
