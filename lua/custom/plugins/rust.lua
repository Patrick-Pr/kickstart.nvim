local function cargo_root(bufnr)
  return vim.fs.root(bufnr or 0, { 'Cargo.toml', '.git' }) or vim.fn.getcwd()
end

local function resolve_lldb_dap()
  local xcrun = vim.fn.exepath 'xcrun'
  if xcrun ~= '' then
    local result = vim.system({ xcrun, '--find', 'lldb-dap' }, { text = true }):wait()
    if result.code == 0 then
      local path = vim.trim(result.stdout or '')
      if path ~= '' then
        return {
          type = 'executable',
          command = path,
          name = 'lldb',
        }
      end
    end
  end

  local mason_codelldb = vim.fs.joinpath(vim.fn.stdpath 'data', 'mason', 'bin', 'codelldb')
  if vim.fn.executable(mason_codelldb) == 1 then
    return {
      type = 'server',
      port = '${port}',
      executable = {
        command = mason_codelldb,
        args = { '--port', '${port}' },
      },
    }
  end
end

local rust_dap_adapter = resolve_lldb_dap()

vim.g.rustaceanvim = {
  tools = {
    test_executor = 'background',
  },
  server = {
    default_settings = {
      ['rust-analyzer'] = {
        cargo = {
          allFeatures = true,
        },
        check = {
          command = 'clippy',
          extraArgs = { '--all-targets' },
        },
        procMacro = {
          enable = true,
        },
      },
    },
  },
}

if rust_dap_adapter then
  vim.g.rustaceanvim.dap = {
    adapter = rust_dap_adapter,
  }
end

vim.pack.add {
  'https://github.com/mrcjkb/rustaceanvim',
  'https://github.com/Saecki/crates.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio',
}

require('crates').setup {}

local dap = require 'dap'
local dapui = require 'dapui'

dapui.setup {
  icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
  controls = {
    icons = {
      pause = '||',
      play = '>',
      step_into = '>',
      step_over = '>>',
      step_out = '<<',
      step_back = 'b',
      run_last = '>>',
      terminate = '[]',
      disconnect = '<>',
    },
  },
}

dap.listeners.after.event_initialized.rust_dapui = dapui.open
dap.listeners.before.event_terminated.rust_dapui = dapui.close
dap.listeners.before.event_exited.rust_dapui = dapui.close

vim.keymap.set('n', '<F5>', function() dap.continue() end, { desc = 'Debug: Start/Continue' })
vim.keymap.set('n', '<F7>', function() dap.step_into() end, { desc = 'Debug: Step Into' })
vim.keymap.set('n', '<F8>', function() dap.step_over() end, { desc = 'Debug: Step Over' })
vim.keymap.set('n', '<F9>', function() dap.step_out() end, { desc = 'Debug: Step Out' })
vim.keymap.set('n', '<leader>du', function() dapui.toggle() end, { desc = 'Debug: Toggle UI' })
vim.keymap.set('n', '<leader>b', function() dap.toggle_breakpoint() end, { desc = 'Debug: Toggle Breakpoint' })
vim.keymap.set('n', '<leader>B', function() dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, { desc = 'Debug: Set Breakpoint' })

local function open_term(cmd, cwd)
  vim.cmd 'botright 12new'
  vim.bo.bufhidden = 'wipe'
  vim.fn.termopen(cmd, { cwd = cwd })
  vim.cmd 'startinsert'
end

local function run_bacon(args)
  if vim.fn.executable 'bacon' == 0 then
    vim.notify('bacon is not installed. Run `cargo install bacon` first.', vim.log.levels.WARN)
    return
  end

  local command = 'bacon'
  if args ~= '' then command = command .. ' ' .. args end

  open_term(command, cargo_root(0))
end

vim.api.nvim_create_user_command('RustBacon', function(opts) run_bacon(opts.args) end, {
  nargs = '*',
  complete = function()
    return { 'clippy', 'build', 'check', 'test' }
  end,
})

vim.keymap.set('n', '<leader>rb', function() run_bacon '' end, { desc = '[R]ust [B]acon' })

vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  pattern = 'Cargo.toml',
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }
    vim.keymap.set('n', '<leader>cv', function() require('crates').show_versions_popup() end, vim.tbl_extend('force', opts, { desc = '[C]rates [V]ersions' }))
    vim.keymap.set('n', '<leader>cf', function() require('crates').show_features_popup() end, vim.tbl_extend('force', opts, { desc = '[C]rates [F]eatures' }))
    vim.keymap.set('n', '<leader>cu', function() require('crates').upgrade_crate() end, vim.tbl_extend('force', opts, { desc = '[C]rates [U]pgrade' }))
    vim.keymap.set('n', '<leader>ca', function() require('crates').upgrade_all_crates() end, vim.tbl_extend('force', opts, { desc = '[C]rates Upgrade [A]ll' }))
  end,
})
