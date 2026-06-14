vim.pack.add { { src = 'https://github.com/nvimdev/dashboard-nvim' } }

local header = {
  [[⠀⠀⠀⠀⢠⠚⠲⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⢠⡬⢆⢈⡀⠀⠀⠀⠀⢤⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⢘⡢⠔⠙⠁⠉⣥⡚⣹⡶⣹⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⢈⢆⡄⠆⢀⡲⠋⢻⡟⠭⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⠸⠘⠉⠀⣽⣧⡁⠈⡻⠁⣀⢂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⡆⣶⣦⠀⠘⢉⠀⣀⣴⡟⢿⣟⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⢀⠀⣀⠀⡈⠻⠖⠀⢹⣶⣿⠵⠟⢿⣿⢿⡯⠳⠠⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠰⡀⠀⠀⠀⠀⠀⣴⣾⢯⠉⠀⠨⡝⢩⢯⣾⣿⣤⠈⠢⡀⠀⠀⠀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠁⠀⠒⠢⠤⢻⣿⡄⠠⠀⠖⠜⡙⠍⡾⣿⣿⣿⣿⣞⢧⡤⢀⠀⠀⠀⠀⠀]],
  [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⠀⠄⢔⡘⠀⠙⠹⠿⣉⢌⣦⣹⢉⢉⣍⡑⡄⠀⠀⠀]],
  [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢓⣌⣎⢀⢶⡰⠼⢂⣷⠛⣾⢕⢫⡷⠡⠹⢣⡆⠀⠀]],
  [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢳⡋⣿⣿⠞⠁⠘⢿⣿⣵⣯⣿⣿⣅⠀⠀⠑⢄⠀]],
  [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣋⣄⡀⠀⢈⡻⡛⠉⠉⠉⠉⠱⡠⢪⣿⡆]],
  [[⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡄⣩⣽⣱⠀⠀⠀⠀⠀⠀⠉⠑⠁]],
  [[]],
}

local ok, dashboard = pcall(require, 'dashboard')
if not ok then
  vim.schedule(function()
    vim.notify('dashboard-nvim is not available yet. Run :lua vim.pack.update() and restart Neovim.', vim.log.levels.WARN)
  end)
  return
end

dashboard.setup {
  theme = 'hyper',
  config = {
    header = header,
    week_header = {
      enable = false,
    },
    shortcut = {
      {
        icon = '󰱼 ',
        icon_hl = 'DashboardShortCutIcon',
        desc = 'Files',
        group = 'Label',
        action = 'Telescope find_files',
        key = 'f',
      },
      {
        icon = '󰺮 ',
        icon_hl = 'DashboardShortCutIcon',
        desc = 'Recent',
        group = 'Special',
        action = 'Telescope oldfiles',
        key = 'r',
      },
      {
        icon = '󰱼 ',
        icon_hl = 'DashboardShortCutIcon',
        desc = 'Grep',
        group = 'DiagnosticHint',
        action = 'Telescope live_grep',
        key = 'g',
      },
      {
        icon = ' ',
        icon_hl = 'DashboardShortCutIcon',
        desc = 'Config',
        group = 'Number',
        action = 'edit ~/.config/nvim/init.lua',
        key = 'c',
      },
    },
    packages = { enable = true },
    project = {
      enable = true,
      limit = 8,
      icon = ' ',
      label = ' Last opened workspaces / folders',
      action = 'Telescope find_files cwd=',
    },
    mru = {
      enable = true,
      limit = 8,
      icon = '󰈙 ',
      label = ' Most recent files',
      cwd_only = false,
    },
    footer = {
      '',
      "loafi'n around",
    },
  },
}
