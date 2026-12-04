return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true }, -- turn off heavy features (LSP, treesitter) on huge files
    notifier = { enabled = true }, -- nicer vim.notify popups, with history
    lazygit = { enabled = true },
    picker = { enabled = true, ui_select = false }, -- telescope-ui-select keeps vim.ui.select
    scratch = {
      enabled = true,
      -- optional overrides:
      -- root = vim.fn.stdpath('data') .. '/scratch',
      -- ft = 'markdown',
    },
  },
  keys = {
    { '<leader>gg', function() Snacks.lazygit() end, desc = 'Lazy[g]it' },
    { '<leader>gl', function() Snacks.lazygit.log() end, desc = 'Lazygit [l]og' },
    { '<leader>n', function() Snacks.notifier.show_history() end, desc = '[N]otification history' },
    {
      '<leader>.',
      function() Snacks.scratch() end,
      desc = 'Toggle Scratch Buffer',
    },
    {
      '<leader>S',
      function() Snacks.scratch.select() end,
      desc = 'Select Scratch Buffer',
    },
  },
}
