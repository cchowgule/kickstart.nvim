-- Jump anywhere on screen: press S, type 1-2 characters, then the label.
-- Mapped to S rather than flash's usual s, which mini.surround uses (sa/sd/sr).
-- f/t/F/T also get labels and work across lines.
return {
  'folke/flash.nvim',
  event = 'VeryLazy',
  ---@type Flash.Config
  opts = {},
  keys = {
    { 'S', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash jump' },
    { 'r', mode = 'o', function() require('flash').remote() end, desc = 'Remote flash' },
    { '<c-s>', mode = 'c', function() require('flash').toggle() end, desc = 'Toggle flash in / search' },
  },
}
