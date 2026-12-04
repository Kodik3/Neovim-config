vim.pack.add({
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/neovim/nvim-lspconfig',
})

-- To easy install
-- :MasonInstall lua_ls rust_analyzer ts_ls cssls eslint pyright ruff prettier tree-sitter-cli

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim' } },
      workspace = { library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      check = { command = 'clippy' },
      inlayHints = {
        typeHints = { enable = true },
        parameterHints = { enable = true },
        chainingHints = { enable = true },
        closingBraceHints = { enable = true },
      },
    }
  },
})

vim.lsp.enable({
  'lua_ls',
  'rust_analyzer',
  'ts_ls',
  'cssls',
  'eslint',
  'pyright',
  'ruff',
})

vim.diagnostic.config({ virtual_text = true, severity_sort = true })

require('mason').setup()
