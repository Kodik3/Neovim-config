local map = vim.keymap.set

map({ 'i', 's' }, '<S-Tab>', '<C-d>', { desc = 'Shift-Tab action' })
map('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
map('n', ';', ':', { desc = 'Open command-line (alternative to :)' })

map({ 'n', 'v' }, 'H', '^', { desc = 'Move cursor to start of line' })
map({ 'n', 'v' }, 'L', '$', { desc = 'Move cursor to end of line' })

map('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
map('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
map('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
map('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Clipboard
map('v', '<C-c>', '"+y', { desc = 'Copy to clipboard' })
map('n', '<C-v>', '"+p', { desc = 'Paste from clipboard' })
map('i', '<C-v>', '<C-r>+', { desc = 'Paste in insert mode' })
map('c', '<C-v>', '<C-r>+', { desc = 'Paste in command line' })

-- File editing
map('n', '<C-a>', 'ggVG', { desc = 'Select all' })
map('n', { '<C-s>', '<leader>w' }, '<cmd>write<CR>', { desc = 'Save file' })

-- Tabs
map('n', 'te', '<cmd>tabedit<CR>', { desc = 'New tab' })

-- Exit / Quit
map('n', '<leader>qq', '<cmd>qa<CR>', { desc = 'Exit Neovim' })

-- Switch windows
map('n', '<left>', '<C-w>h')
map('n', '<Right>', '<C-w>l')
map('n', '<Up>', '<C-w>k')
map('n', '<Down>', '<C-w>j')

-- LSP
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic' })

if vim.lsp.inlay_hint then
  map('n', '<leader>L', function()
    local bufnr = vim.api.nvim_get_current_buf()
    local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
    vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
  end, { desc = 'Enable/Disable Inlay Hints' })
end
