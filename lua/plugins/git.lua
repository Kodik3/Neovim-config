vim.pack.add({
  'https://github.com/tpope/vim-fugitive',
  'https://github.com/lewis6991/gitsigns.nvim',
})

require("gitsigns").setup({
  on_attach = function(buf)
    local gs = require("gitsigns")
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    -- hunk navigation (falls back to normal diff-mode behavior)
    map("n", "]h", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gs.nav_hunk("next")
      end
    end, "Next hunk")
    map("n", "[h", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gs.nav_hunk("prev")
      end
    end, "Prev hunk")

    map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
    map("n", "<leader>hP", gs.preview_hunk_inline, "Preview hunk inline")
    map("n", "<leader>hs", gs.stage_hunk, "Stage/unstage hunk")
    map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
    map("n", "<leader>hb", function()
      gs.blame_line({ full = true })
    end, "Blame line")
    map("n", "<leader>hd", gs.diffthis, "Diff against index")
    map("n", "<leader>hq", function()
      gs.setqflist("all")
    end, "All hunks to quickfix")
  end,
})
