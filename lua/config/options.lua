vim.g.mapleader = ' '
vim.g.maplocalleader = ','
vim.g.netrw_banner = 0

vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 3      -- number of columns used for the line number
vim.o.signcolumn = 'yes:1' -- Reserves 1 sign slot (git bar)
vim.o.statuscolumn = '%=%{v:virtnum==0?(v:relnum==0?v:lnum:v:relnum):""} %s'

vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.guicursor = 'n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t:block-TermCursor'

vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.lsp.foldexpr()'
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldtext = ''

vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.smartindent = true

vim.o.confirm = true

vim.o.undofile = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.wrap = false
vim.o.colorcolumn = '80'
vim.o.cmdheight = 0 -- hide the command line display

vim.o.background = 'dark'

vim.o.pumheight = 10
vim.o.fixendofline = false
vim.o.wildignore = '*node_modules/**'
vim.o.completeopt = 'menu,menuone,noselect'
vim.o.writebackup = false
vim.o.emoji = false
