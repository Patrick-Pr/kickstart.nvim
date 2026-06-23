vim.pack.add { 'https://github.com/folke/snacks.nvim' }

local snacks = require 'snacks'

local function count_packages()
  local pack_root = vim.fs.joinpath(vim.fn.stdpath 'data', 'site', 'pack')
  local count = 0

  local function count_dir(path)
    local ok, entries = pcall(vim.fs.dir, path)
    if not ok then
      return
    end

    for name, type in entries do
      if type == 'directory' and not name:match '^%.' then
        count = count + 1
      end
    end
  end

  local ok, pack_groups = pcall(vim.fs.dir, pack_root)
  if not ok then
    return count
  end

  for name, type in pack_groups do
    if type == 'directory' then
      count_dir(vim.fs.joinpath(pack_root, name, 'start'))
      count_dir(vim.fs.joinpath(pack_root, name, 'opt'))
    end
  end

  return count
end

local function startup_footer()
  local started_ns = vim.g.dashboard_start_ns or 0
  local elapsed_ms = started_ns > 0 and ((vim.uv or vim.loop).hrtime() - started_ns) / 1e6 or 0
  local packages = count_packages()

  return {
    pane = 2,
    align = 'center',
    padding = { 0, 1 },
    text = {
      { 'Startup ', hl = 'footer' },
      { string.format('%.2fms', elapsed_ms), hl = 'special' },
      { ' with ', hl = 'footer' },
      { tostring(packages), hl = 'special' },
      { packages == 1 and ' package' or ' packages', hl = 'footer' },
    },
  }
end

local image_path = vim.fs.joinpath(vim.fn.stdpath 'config', 'files', 'corgi.JPG')
local chafa_cmd = table.concat({
  'chafa',
  vim.fn.shellescape(image_path),
  '--format symbols',
  '--symbols vhalf',
  '--size 60x17',
  '--stretch; sleep .1',
}, ' ')

snacks.setup {
  terminal = {
    enabled = true,
    win = {
      position = 'float',
      border = 'rounded',
    },
  },
  dashboard = {
    enabled = true,
    width = 60,
    sections = {
      {
        section = 'terminal',
        cmd = chafa_cmd,
        height = 17,
        padding = 1,
      },
      {
        pane = 2,
        title = 'Projects',
        section = 'projects',
        limit = 8,
        action = function(dir)
          vim.cmd.edit(vim.fn.fnameescape(dir))
        end,
        indent = 2,
        padding = 1,
      },
      {
        pane = 2,
        title = 'Recent Files',
        section = 'recent_files',
        limit = 8,
        indent = 2,
        padding = 1,
      },
      {
        pane = 2,
        title = 'Git Status',
        section = 'terminal',
        enabled = function()
          return snacks.git.get_root() ~= nil
        end,
        cmd = 'git status --short --branch --renames',
        ttl = 60,
        height = 5,
        indent = 3,
        padding = 1,
      },
      startup_footer,
    },
  },
}

local function terminal_opts()
  return {
    cwd = vim.fn.getcwd(),
    win = {
      position = 'float',
      border = 'rounded',
      keys = {
        term_normal = false,
        hide_terminal = {
          '<Esc>',
          function(self)
            self:hide()
          end,
          mode = 't',
          desc = 'Hide terminal',
        },
      },
    },
  }
end

local function focus_terminal()
  local terminal, created = snacks.terminal.get(vim.o.shell, terminal_opts())
  if created or not terminal:valid() then
    terminal:show():focus()
    return
  end

  terminal:focus()
end

vim.keymap.set({ 'n', 't' }, '<leader>tt', focus_terminal, { desc = '[T]erminal' })
