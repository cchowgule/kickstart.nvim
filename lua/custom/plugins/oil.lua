-- Edit directories like a buffer: rename/move/delete files with normal vim motions, then :w.
-- Press - in any file to open its directory.
return {
  'stevearc/oil.nvim',
  lazy = false, -- so `nvim .` opens oil instead of netrw
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
    view_options = { show_hidden = true },
  },
  keys = {
    { '-', '<cmd>Oil<cr>', desc = 'Open parent directory (oil)' },
  },
}
