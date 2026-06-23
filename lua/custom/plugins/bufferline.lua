vim.pack.add {
  { src = 'https://github.com/akinsho/bufferline.nvim', version = vim.version.range '*' },
}

vim.opt.termguicolors = true

require('bufferline').setup {
  options = {
    diagnostics = 'nvim_lsp',
    always_show_bufferline = true,
    separator_style = 'slant',
    show_buffer_icons = vim.g.have_nerd_font,
    show_buffer_close_icons = vim.g.have_nerd_font,
    offsets = {
      {
        filetype = 'neo-tree',
        text = 'Explorer',
        text_align = 'left',
        separator = true,
      },
    },
  },
}

local function close_current_buffer()
  local current = vim.api.nvim_get_current_buf()
  local listed = vim.tbl_filter(function(buf)
    return vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted
  end, vim.api.nvim_list_bufs())

  if #listed > 1 then
    vim.cmd 'bnext'
    vim.cmd('bdelete ' .. current)
    return
  end

  vim.cmd 'bdelete'
end

vim.keymap.set('n', '<S-h>', '<Cmd>BufferLineCyclePrev<CR>', { desc = 'Previous buffer', silent = true })
vim.keymap.set('n', '<S-l>', '<Cmd>BufferLineCycleNext<CR>', { desc = 'Next buffer', silent = true })
vim.keymap.set('n', '<leader>bp', '<Cmd>BufferLinePick<CR>', { desc = '[B]uffer [P]ick', silent = true })
vim.keymap.set('n', '<leader>bd', '<Cmd>bdelete<CR>', { desc = '[B]uffer [D]elete', silent = true })
vim.keymap.set('n', '<leader>bq', close_current_buffer, { desc = '[B]uffer [Q]uit', silent = true })
