vim.pack.add({
  -- Wakatime
  'https://github.com/wakatime/vim-wakatime',
  -- Themes
  'https://github.com/Aejkatappaja/cendre',
  -- highlight colors
  'https://github.com/brenoprata10/nvim-highlight-colors',
})

require('plugins.finder')
require('plugins.lsp')
require('plugins.completion')
require('plugins.git')
require('plugins.lualine')
require('nvim-highlight-colors').setup({})
