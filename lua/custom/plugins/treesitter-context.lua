-- Sticky header showing the function/class you're in while scrolling.
return {
  'nvim-treesitter/nvim-treesitter-context',
  event = 'BufReadPost',
  opts = { max_lines = 3, multiline_threshold = 1 },
  keys = {
    { '[x', function() require('treesitter-context').go_to_context(vim.v.count1) end, desc = 'Jump to conte[x]t' },
  },
}
