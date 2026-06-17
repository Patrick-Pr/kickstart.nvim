vim.pack.add { 'https://github.com/folke/snacks.nvim' }

local snacks = require 'snacks'

snacks.setup {
  terminal = {
    enabled = true,
    win = {
      position = 'float',
      border = 'rounded',
    },
  },
}

local function toggle_terminal()
  snacks.terminal.toggle(vim.o.shell, {
    cwd = vim.fn.getcwd(),
    win = {
      position = 'float',
      border = 'rounded',
    },
  })
end

vim.keymap.set({ 'n', 't' }, '<leader>tt', toggle_terminal, { desc = '[T]oggle [T]erminal' })
