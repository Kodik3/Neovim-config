vim.pack.add({
  'https://github.com/nvim-mini/mini.completion',
  -- to automatically end starting parenthesis with ending one
  'https://github.com/nvim-mini/mini.pairs',
  -- to add surrounding brackets when needed
  'https://github.com/nvim-mini/mini.surround',
})

require('mini.pairs').setup({})
require('mini.surround').setup({})
require('mini.completion').setup({})
