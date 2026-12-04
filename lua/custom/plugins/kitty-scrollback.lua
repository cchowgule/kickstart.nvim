-- Opens kitty's scrollback in nvim (colours, search, yank). Started from kitty:
-- Ctrl+Shift+H (scrollback), Ctrl+Shift+G (last command output). See ~/.config/kitty/kitty.conf.
return {
  'mikesmithgh/kitty-scrollback.nvim',
  lazy = true,
  cmd = { 'KittyScrollbackGenerateKittens', 'KittyScrollbackCheckHealth', 'KittyScrollbackGenerateCommandLineEditing' },
  event = { 'User KittyScrollbackLaunch' },
  config = function() require('kitty-scrollback').setup() end,
}
