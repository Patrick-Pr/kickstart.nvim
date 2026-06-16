-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

local function focus_neotree()
  vim.cmd 'Neotree focus filesystem left'
end

local function close_neotree()
  require('neo-tree.command').execute {
    action = 'close',
    source = 'filesystem',
    position = 'left',
  }
end

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })
vim.keymap.set('n', '<D-S-e>', function()
  if vim.bo.filetype == 'neo-tree' then
    vim.cmd.wincmd 'p'
    return
  end

  focus_neotree()
end, { desc = 'NeoTree focus', silent = true })
vim.keymap.set('n', '<D-b>', close_neotree, { desc = 'NeoTree close', silent = true })

require('neo-tree').setup {
  close_if_last_window = true,
  filesystem = {
    hijack_netrw_behavior = 'open_default',
    window = {
      mappings = {
        ['\\'] = 'close_window',
        ['n'] = {
          'add',
          config = {
            show_path = 'none',
          },
        },
        ['d'] = 'add_directory',
        ['D'] = 'delete',
      },
    },
  },
}
