vim.pack.add({
  'https://github.com/ibhagwan/fzf-lua'
})

require('fzf-lua').setup({ 'telescope' })
local fzf = require('fzf-lua')
vim.keymap.set('n', '<leader>ff', fzf.files, { desc = "Find Files" })
vim.keymap.set('n', '<leader>fb', fzf.buffers, { desc = "Find Buffers" })
vim.keymap.set('n', '<leader>fg', fzf.live_grep, { desc = "Live Grep" })
